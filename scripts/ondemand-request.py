#!/usr/bin/env python3
"""Throwaway-GitHubRequestRoute (temporary; retires at the UNTETHER-01 cutover; outside the engine: COORD-S1 release 74, design Amendment B).

A lane without network access commits docs/ondemand/requests/<lane>-<YYYYMMDDTHHMM>.json holding one of:
  {"universities": ["<provider id>", ...], "steps": ["read", "admit", "validate", "publish"]}            (on-demand run; steps optional, stored-only)
  {"action": "admit_now", "universities": ["<provider id or code>", ...] | "all", "fields": ["links", "fees", "intakes"]}   (Admit now; fields optional)
  {"action": "admit_now", "courses": ["<course id or code>", ...], "fields": [...]}
The workflow .github/workflows/ondemand-request.yml calls the ondemand-run API with that lane's own key (Supabase Vault ondemand_api_key_<lane>, masked,
never written) and writes the result file. Submit and return (COORD-S1 release 73): a request is posted and its result file written at once with
state running; every later run of the workflow refreshes each result file still running from the status action, and rewrites it when settled.

usage: ondemand-request.py submit <request file> <result file>
       ondemand-request.py refresh <results folder>
env:   SUPABASE_ACCESS_TOKEN, PROJECT_REF
"""
import glob, json, os, re, sys, urllib.request, urllib.error
from datetime import datetime, timezone

NAME = re.compile(r'^([a-z][a-z0-9_]{1,40})-(\d{8}T\d{4,6})\.json$')
UUID = re.compile(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$')
STORED = {'read', 'admit', 'validate', 'publish', 'report'}
FIELDS = {'links', 'fees', 'intakes'}
_keys = {}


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
    except Exception:
        return 0, {}


def write(path, doc):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w') as f:
        json.dump(doc, f, indent=2, sort_keys=True)
        f.write('\n')


def lane_api(lane):
    """The API address and the lane's key header, or (None, None) when the lane has no key. The lane name is checked before it reaches the query."""
    if lane in _keys:
        return _keys[lane]
    ref, token = os.environ['PROJECT_REF'], os.environ['SUPABASE_ACCESS_TOKEN']
    code, rows = post(f'https://api.supabase.com/v1/projects/{ref}/database/query',
                      {'query': f"select decrypted_secret as k from vault.decrypted_secrets where name = 'ondemand_api_key_{lane}'"},
                      {'authorization': f'Bearer {token}'})
    key = rows[0].get('k') if code in (200, 201) and isinstance(rows, list) and rows else None
    if key:
        print(f'::add-mask::{key}', flush=True)
        _keys[lane] = (f'https://{ref}.supabase.co/functions/v1/ondemand-run', {'authorization': f'Bearer {key}'})
    else:
        _keys[lane] = (None, None)
    return _keys[lane]


def request_body(req):
    """The API body for a request file, or a refusal reason. The schema is fixed."""
    if not isinstance(req, dict):
        return None, 'the request is a JSON object'
    if req.get('action') == 'admit_now':
        scope = [k for k in ('universities', 'courses') if k in req]
        if set(req) - {'action', 'universities', 'courses', 'fields'} or len(scope) != 1:
            return None, 'admit_now holds exactly one of universities or courses, and optionally fields'
        val = req[scope[0]]
        if not (val == 'all' and scope[0] == 'universities') and not (isinstance(val, list) and val and all(isinstance(x, str) and x.strip() for x in val)):
            return None, 'universities is a list of provider ids or codes, or "all"; courses is a list of course ids or codes'
        fields = req.get('fields')
        if fields is not None and (not isinstance(fields, list) or not fields or not all(f in FIELDS for f in fields)):
            return None, 'fields are links, fees and intakes'
        return {'action': 'admit_now', scope[0]: val, **({'fields': fields} if fields else {})}, None
    if set(req) - {'universities', 'steps'} or not isinstance(req.get('universities'), list) or not req['universities']:
        return None, 'the request holds universities (a list of provider ids) and optionally steps, nothing else'
    if not all(isinstance(u, str) and UUID.match(u) for u in req['universities']):
        return None, 'each university is a provider id (uuid)'
    steps = req.get('steps')
    if steps is not None and (not isinstance(steps, list) or not steps or not all(isinstance(s, str) and s in STORED for s in steps)):
        return None, 'steps are stored-only: read, admit, validate, publish, report'
    return {'action': 'run', 'universities': req['universities'], **({'steps': steps} if steps else {})}, None


def submit(src, out):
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
    body, why = request_body(req)
    if why:
        write(out, {**doc, 'state': 'refused', 'reason': why}); return
    api, auth = lane_api(lane)
    if not api:
        write(out, {**doc, 'state': 'refused', 'reason': f'lane {lane} has no on-demand key'}); return
    code, run = post(api, body, auth)
    if code != 200 or not run.get('request'):
        write(out, {**doc, 'state': 'refused', 'action': body['action'], 'http': code, 'error': run.get('error'), 'api_request_id': run.get('request_id')}); return
    write(out, {**doc, 'action': body['action'], 'request': run['request'], 'accepted_at': now(), 'state': 'running',
                'refused_universities': run.get('refused'), 'note': 'refreshed by the next run of the On-demand request workflow'})


def refresh(folder):
    """Rewrite every result file still running from the status action; settled ones become closed."""
    for path in sorted(glob.glob(os.path.join(folder, '*.json'))):
        try:
            doc = json.load(open(path))
        except Exception:
            continue
        if doc.get('state') not in ('running', 'still_running') or not doc.get('request') or not NAME.match(doc.get('request_file', '')):
            continue
        api, auth = lane_api(doc.get('lane', ''))
        if not api:
            continue
        code, status = post(api, {'action': 'status', 'request': doc['request']}, auth)
        if code != 200:
            continue
        doc['checked_at'] = now()
        if status.get('settled'):
            doc['state'] = 'closed'
        for k in ('state', 'universities', 'fields', 'runs', 'route', 'settled'):
            if k in status and k != 'state':
                doc[k] = status[k]
        doc['request_state'] = status.get('state')
        write(path, doc)


if __name__ == '__main__':
    if len(sys.argv) >= 4 and sys.argv[1] == 'submit':
        submit(sys.argv[2], sys.argv[3])
    elif len(sys.argv) >= 3 and sys.argv[1] == 'refresh':
        refresh(sys.argv[2])
    else:
        sys.exit('usage: ondemand-request.py submit <request file> <result file> | refresh <results folder>')
