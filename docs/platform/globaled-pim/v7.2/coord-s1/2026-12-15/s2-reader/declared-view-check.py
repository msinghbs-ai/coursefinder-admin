# S2-Reader shared fixture for query-type international page views (PC-AU-S2-20261215-S2-READER; COORD-S1 12:43 makes it the shared fixture).
# Local emulation of security.page_view_declared_v1, 'query' branch (Pilot migration 20261214110400): every declared pair must be in the address,
# and a declared pair written "name=" matches any value. No production access; it reads a worklist CSV only.
# Usage: python3 -I declared-view-check.py <worklist.csv> "<University exactly as in the worklist>" "<page_view query>" [--link-fault=CRICOS ...] [extra-negative-url ...]
#   --link-fault=CRICOS: a bound link that is not the course's view address at all (a binding fault for the link owner); listed, not counted.
#   Positives: the rows' bound links ("Link sample") that carry a query string. Negatives: the evidence addresses actually read ("Fee source URL",
#   else "Intake source URL") that lack the view, plus any extra negative URLs given. Exit code 1 when any positive fails or any negative passes.
import csv, sys
def declared(url, query):
    pairs = [p.strip().lower() for p in (url.split('#')[0].split('?', 1)[1] if '?' in url else '').split('&') if p.strip()]
    want = [d.strip() for d in query.lstrip('?').lower().split('&') if d.strip()]
    return bool(url) and all(any(p == d or (d.endswith('=') and p.startswith(d)) for p in pairs) for d in want)
path, uni, query = sys.argv[1], sys.argv[2], sys.argv[3]
faults = {a.split('=', 1)[1] for a in sys.argv[4:] if a.startswith('--link-fault=')}
extra = [a for a in sys.argv[4:] if not a.startswith('--link-fault=')]
rows = [r for r in csv.DictReader(open(path, encoding='utf-8-sig')) if r['University'] == uni]
fail = 0
pos = [(r['CRICOS course code'], r['Link sample']) for r in rows if '?' in (r['Link sample'] or '') and r['CRICOS course code'] not in faults]
for r in rows:
    if r['CRICOS course code'] in faults: print('LINK FAULT (excluded, for the link owner)', r['CRICOS course code'], r['Link sample'])
read = [(r['CRICOS course code'], r['Fee source URL'] or r['Intake source URL']) for r in rows if (r['Fee source URL'] or r['Intake source URL'])]
neg = [(c, u) for c, u in read if not declared(u, query)] + [('extra', u) for u in extra]
print(f'{uni} | query "{query}" | rows {len(rows)} | positives (bound links with a query) {len(pos)} | copies read {len(read)}, of which declared {len(read) - len(neg) + len(extra)}')
for c, u in pos:
    ok = declared(u, query); fail += not ok
    if not ok: print('FAIL positive', c, u)
for c, u in neg:
    ok = not declared(u, query); fail += not ok
    if not ok: print('FAIL negative', c, u)
print(f'positives pass {sum(declared(u, query) for _, u in pos)}/{len(pos)} | negatives rejected {sum(not declared(u, query) for _, u in neg)}/{len(neg)} | {"PASS" if not fail else "FAIL"}')
sys.exit(1 if fail else 0)
