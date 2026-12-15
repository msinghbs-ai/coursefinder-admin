# S2-Reader (PC-AU-S2-20261215-S2-READER): local emulation of security.page_view_declared_v1 (Pilot migration 20261214110400), page_view 'query'
# branch only. Every declared pair must be in the address; a declared pair written "name=" matches any value. Input: the S2-Reader dispatch worklist.
# Usage: python3 -I uow-declared-view-check.py <S2-Reader.csv>
import csv, sys
def declared(url, query):
    pairs = [p.strip().lower() for p in (url.split('#')[0].split('?', 1)[1] if '?' in url else '').split('&') if p.strip()]
    want = [d.strip() for d in query.lstrip('?').lower().split('&') if d.strip()]
    return bool(url) and all(any(p == d or (d.endswith('=') and p.startswith(d)) for p in pairs) for d in want)
Q = 'students=international&year='
R = [r for r in csv.DictReader(open(sys.argv[1], encoding='utf-8-sig')) if r['University'] == 'University of Wollongong']
print('rows', len(R), 'links declared', sum(declared(r['Link sample'] or '', Q) for r in R),
      'copies read declared', sum(declared(r['Fee source URL'] or r['Intake source URL'] or '', Q) for r in R))
for u, want in [('https://www.uow.edu.au/study/courses/x/?students=international&year=2027', True), ('https://www.uow.edu.au/study/courses/x/?students=international&year=2028', True),
                ('https://www.uow.edu.au/study/courses/x/?students=domestic&year=2027', False), ('https://www.uow.edu.au/study/courses/x/', False),
                ('https://www.uow.edu.au/study/courses/x/?year=2027', False)]:
    print('PASS' if declared(u, Q) == want else 'FAIL', want, u)
