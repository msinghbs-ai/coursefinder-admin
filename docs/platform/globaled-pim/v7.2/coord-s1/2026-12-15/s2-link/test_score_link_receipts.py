"""Fixture test for score_link_receipts.py. Run from the admin repo root: python3 -I <this file>"""
import csv, subprocess, sys, os
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
out = '/tmp/receipts-out.csv'
subprocess.run([sys.executable, '-I', D + 'score_link_receipts.py', D + 'receipts-fixture.csv', out], check=True, capture_output=True)
exp = {r['receipt_id']: r for r in csv.DictReader(open(D + 'receipts-fixture.csv'))}
got = {r['receipt_id']: r for r in csv.DictReader(open(out))}
ok = 0
for rid, e in exp.items():
    g = got[rid]
    res = (g['url_verdict'] == e['expected_verdict'], g['register_effect'] == e['expected_effect'],
           g['read_state'] == e['expected_read'], g['revision_repeat'] == e['expected_repeat'])
    good = all(res); ok += good
    print('ok  ' if good else 'FAIL', e['case'], g['url_verdict'], g['register_effect'], g['read_state'], g['revision_repeat'])
# Direct url_verdict checks for the Programme Control #2994 residuals (revision 3 alignment)
sys.dont_write_bytecode = True
ns = {'__name__': 'slr_test'}
src = open(D + 'score_link_receipts.py').read().split('def main(')[0]
exec(compile(src, 'score_link_receipts.py', 'exec'), ns)
UNSW = '22657140-1cb0-4fa7-91df-90518ea8b35b'
direct = [('V-QUERY-YEAR-2026', 'https://www.unsw.edu.au/study/postgraduate/a?year=2026', 'FAIL_EDITION_2026'),
          ('V-AUDIENCE-DOMESTIC', 'https://www.unsw.edu.au/study/postgraduate/a?audience=domestic', 'FAIL_DOMESTIC_VIEW'),
          ('V-DOMESTIC-PATH', 'https://www.unsw.edu.au/domestic/postgraduate/a', 'FAIL_DOMESTIC_VIEW'),
          ('V-EDITION-2028', 'https://www.unsw.edu.au/study/postgraduate/2028/a', 'FAIL_EDITION_2028'),
          ('V-YEAR-2040', 'https://www.unsw.edu.au/study/postgraduate/2040/a', 'FAIL_EDITION_2040'),
          ('V-DASHED-KEY-DOMESTIC', 'https://www.unsw.edu.au/study/postgraduate/a?student-type=domestic', 'FAIL_DOMESTIC_VIEW'),
          ('V-ESCAPED-2026', 'https://www.unsw.edu.au/study/postgraduate/%32%30%32%36/a', 'FAIL_EDITION_2026')]
for case, u, want in direct:
    v = ns['url_verdict'](UNSW, u); good = want in v.split(';'); ok += good
    print('ok  ' if good else 'FAIL', case, v)
n_all = len(exp) + len(direct)
print('%d/%d pass' % (ok, n_all))
sys.exit(0 if ok == n_all else 1)
