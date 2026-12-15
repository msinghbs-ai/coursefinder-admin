"""Fixture test for score_rebind.py, revision 2 (repo root):
  python3 -I docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/test_score_rebind.py
Synthetic provider rows (provider_id SYNTH) take their own domain from the row's page_host, except NEG-OTHER-HOST
(provider own domain scu.edu.au) and NEG-HOST-MASK (own domain uwa.edu.au while the URL is elsewhere).
Includes the S3-Build-Links #2975 counterexamples, the five Programme Control #2994 residuals (RES*), which must now FAIL or HOLD, and an X1 replay check."""
import csv, sys, subprocess, collections
sys.dont_write_bytecode = True
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
ns = {'__name__': 'score_rebind_test'}; exec(compile(open(D + 'score_rebind.py').read(), 'score_rebind.py', 'exec'), ns)
rows = list(csv.DictReader(open(D + 'scorer-fixture.csv'))); ok = 0
for r in rows:
    if r['provider_id'] == 'SYNTH':
        ns['OWN']['SYNTH'] = 'scu.edu.au' if r['case'] == 'NEG-OTHER-HOST' else (ns['regdom'](r['page_host']) if r['page_host'] else 'uwa.edu.au')
    res, why = ns['score'](r['course_id'], r['cricos'], r['provider_id'], r, r['active_lock'])
    good = res == r['expected']; ok += good; print(('ok  ' if good else 'FAIL'), r['case'], res, why)
# X1 replay (revision 3): AUT 054670D moves PASS -> HOLD (audience unproven in the X1 shape), 16 FAIL, 375 NO_STORED_PAGE
subprocess.run([sys.executable, '-I', '-B', D + 'score_rebind.py', 'docs/platform/globaled-pim/v7.3/evidence/s1build/s2l-x1/S2L-X1-EXPORT.csv', '/tmp/x1-replay.csv'], check=True, capture_output=True)
c = collections.Counter(x['result'] for x in csv.DictReader(open('/tmp/x1-replay.csv')))
passes = [x['cricos'] for x in csv.DictReader(open('/tmp/x1-replay.csv')) if x['result'] == 'HOLD']
x1 = c == collections.Counter({'NO_STORED_PAGE': 375, 'FAIL': 16, 'HOLD': 1}) and passes == ['054670D']
print(('ok  ' if x1 else 'FAIL'), 'X1-REPLAY', dict(c), passes); ok += x1
n = len(rows) + 1
print(f'{ok}/{n} pass'); sys.exit(0 if ok == n else 1)
