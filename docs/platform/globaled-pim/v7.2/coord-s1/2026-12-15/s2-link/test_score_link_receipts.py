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
print('%d/%d pass' % (ok, len(exp)))
sys.exit(0 if ok == len(exp) else 1)
