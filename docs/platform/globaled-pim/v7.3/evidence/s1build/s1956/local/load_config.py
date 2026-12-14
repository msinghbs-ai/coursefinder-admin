# Engine-AdmissionSingleQueue: load the decrypted configuration baseline (JSON per table) into the local canonical database.
# Rows go in with session_replication_role = replica (no triggers or foreign keys fire while loading: these are rows production already holds),
# through jsonb_populate_recordset so every value keeps the live column type. Missing columns (dropped as personal) stay null.
import json
import os
import subprocess
import sys

DB, ROOT = sys.argv[1], sys.argv[2]
man = json.load(open(os.path.join(ROOT, 'MANIFEST.json')))
ok, bad = 0, []
for t in man['tables']:
    if t.get('kind') != 'ok':
        continue
    path = os.path.join(ROOT, t.get('file', t['table']) + '.json')
    data = json.load(open(path))
    if not data['rows']:
        continue
    s, n = t['table'].split('.')
    meta = subprocess.run(['psql', '-h', '/tmp', '-p', '55432', '-U', 'pgf', '-d', DB, '-Atq', '-c',
                           f"select attname, attgenerated, attidentity, attnotnull and not atthasdef, format_type(atttypid, atttypmod) from pg_attribute where attrelid = '\"{s}\".\"{n}\"'::regclass and attnum > 0 and not attisdropped"],
                          capture_output=True, text=True).stdout.splitlines()
    gen = {l.split('|')[0] for l in meta if l.split('|')[1] == 's'}
    always = any(l.split('|')[2] == 'a' for l in meta)
    live = {l.split('|')[0] for l in meta}
    keep = [c for c in data['columns'] if c in live and c not in gen]
    # a NOT NULL column dropped as personal gets a fixed placeholder (never a real value)
    fill = {l.split('|')[0]: l.split('|')[4] for l in meta if l.split('|')[3] == 't' and l.split('|')[0] not in data['columns'] and l.split('|')[1] != 's'}
    if fill:
        ph = {'uuid': '00000000-0000-0000-0000-000000000000', 'text': 'redacted', 'jsonb': {}, 'timestamp with time zone': '1970-01-01T00:00:00Z'}
        for r in data['rows']:
            for c, ty in fill.items():
                r[c] = ph.get(ty, 'redacted')
        keep += list(fill)
    cols = ', '.join('"%s"' % c for c in keep)
    payload = json.dumps(data['rows'])
    sql = ("set session_replication_role = replica;\n"
           f"insert into \"{s}\".\"{n}\" ({cols}) {'overriding system value ' if always else ''}select {cols} from jsonb_populate_recordset(null::\"{s}\".\"{n}\", $j${payload}$j$::jsonb) on conflict do nothing;\n")
    r = subprocess.run(['psql', '-h', '/tmp', '-p', '55432', '-U', 'pgf', '-d', DB, '-v', 'ON_ERROR_STOP=1', '-qX'], input=sql, text=True, capture_output=True)
    if r.returncode:
        bad.append((t['table'], r.stderr.strip()[:200]))
    else:
        ok += 1
print(json.dumps({'loaded_tables': ok, 'failed': len(bad)}))
for b in bad:
    print('FAILED', b[0], b[1])
