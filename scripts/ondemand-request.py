#!/usr/bin/env python3
"""On-demand GitHub request route (CF-247 s2080 Engine-OnDemandRunAPI; design 2026-12-20 Amendment A).

A lane without network access commits docs/ondemand/requests/<lane>-<YYYYMMDDTHHMM>.json, holding only
  {"universities": ["<provider id>", ...], "steps": ["read", "admit", "validate", "publish"]}   (steps optional; stored-only)
This script, run by .github/workflows/ondemand-request.yml, reads that lane's key from Supabase Vault (ondemand_api_key_<lane>),
calls the ondemand-run API with it, waits for the request to settle and writes the result file. The key is masked and never written.

usage: ondemand-request.py <request file> <result file>
env: SUPABASE_ACCESS_TOKEN, PROJECT_REF, POLL_SECONDS (default 30), WAIT_MINUTES (default 90)
"""
import json, os, re, sys, time, urllib.request, urllib.error
from datetime import datetime, timezone

NAME = re.compile(r'^([a-z][a-z0-9_]{1,40})-(\d{8}T\d{4,6})\.json$')
UUID = re.compile(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$')
STORED = {'read', 'admit', 'validate', 'publish', 'report'}


def now():
    return datetime.now(timezone.utc).isoformat(timespec='seconds')


def post(url, body, headers):
    req = urllib.request.Request(url, data=json.dumps(body).encode(), headers={'content-type': 'application/json', **headers}, method='POST')
    try:
        with urllib.request.urlopen(req, timeout=120) as r:
            return r.status, json.loads(r.read().decode() or '{}')
    except urllib.error.HTTPError as e:
        try:
            return e.code, json.loads(e.read().decode() or '{}')
        except Exception:
            return e.code, {}


def write(path, doc):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w') as f:
        json.dump(doc, f, indent=2, sort_keys=True)
        f.write('\n')


def main():
    src, out = sys.argv[1], sys.argv[2]
    name = os.path.basename(src)
    doc = {'request_file': name, 'received_at': now()}
    m = NAME.match(name)
    if not m:
        write(out, {**doc, 'state': 'refused', 'reason': 'file name must be <lane>-<YYYYMMDDTHHMM>.json'}); return
    lane = m.group(1); doc['lane'] = lane
    try:
        req = json.load(open(src))
    except Exception:
        write(out, {**doc, 'state': 'refused', 'reason': 'not valid JSON'}); return
    if not isinstance(req, dict) or set(req) - {'universities', 'steps'} or not isinstance(req.get('universities'), list) or not req['universities']:
        write(out, {**doc, 'state': 'refused', 'reason': 'the request holds universities (a list of provider ids) and optionally steps, nothing else'}); return
    if not all(isinstance(u, str) and UUID.match(u) for u in req['universities']):
        write(out, {**doc, 'state': 'refused', 'reason': 'each university is a provider id (uuid)'}); return
    steps = req.get('steps')
    if steps is not None and (not isinstance(steps, list) or not steps or not all(isinstance(s, str) and s in STORED for s in steps)):
        write(out, {**doc, 'state': 'refused', 'reason': 'steps are stored-only: read, admit, validate, publish, report'}); return

    ref, token = os.environ['PROJECT_REF'], os.environ['SUPABASE_ACCESS_TOKEN']
    # the lane's key from Supabase Vault; the lane name is checked above, so it is safe in the query
    code, rows = post(f'https://api.supabase.com/v1/projects/{ref}/database/query',
                      {'query': f"select decrypted_secret as k from vault.decrypted_secrets where name = 'ondemand_api_key_{lane}'"},
                      {'authorization': f'Bearer {token}'})
    key = rows[0].get('k') if code in (200, 201) and isinstance(rows, list) and rows else None
    if not key:
        write(out, {**doc, 'state': 'refused', 'reason': f'lane {lane} has no on-demand key'}); return
    print(f'::add-mask::{key}', flush=True)
    api = f'https://{ref}.supabase.co/functions/v1/ondemand-run'
    auth = {'authorization': f'Bearer {key}'}
    body = {'action': 'run', 'universities': req['universities'], **({'steps': steps} if steps else {})}
    code, run = post(api, body, auth)
    if code != 200 or not run.get('request'):
        write(out, {**doc, 'state': 'refused', 'http': code, 'error': run.get('error'), 'api_request_id': run.get('request_id')}); return
    doc.update({'request': run['request'], 'accepted_at': now(), 'refused_universities': run.get('refused'), 'state': 'running'})
    write(out, doc)
    poll, wait = int(os.environ.get('POLL_SECONDS', '30')), int(os.environ.get('WAIT_MINUTES', '90'))
    deadline = time.time() + wait * 60
    status = {}
    while time.time() < deadline:
        time.sleep(poll)
        code, status = post(api, {'action': 'status', 'request': run['request']}, auth)
        if code == 200 and status.get('settled'):
            break
    doc.update({'checked_at': now(), 'state': 'closed' if status.get('settled') else 'still_running', 'request_state': status.get('state'),
                'universities': status.get('universities'), 'runs': status.get('runs'), 'route': status.get('route')})
    write(out, doc)


if __name__ == '__main__':
    main()
