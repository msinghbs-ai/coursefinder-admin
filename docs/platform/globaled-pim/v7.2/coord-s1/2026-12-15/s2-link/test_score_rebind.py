"""Fixture test for score_rebind.py (repo root): python3 -I docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/test_score_rebind.py
Synthetic provider rows (provider_id SYNTH) take their own domain from the row, except NEG-OTHER-HOST whose provider is SCU."""
import csv,sys
D='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
ns={}; exec(compile(open(D+'score_rebind.py').read().split('out=[]')[0],'score_rebind.py','exec'),ns)
rows=list(csv.DictReader(open(D+'scorer-fixture.csv'))); ok=0
for r in rows:
    if r['provider_id']=='SYNTH': ns['OWN']['SYNTH']='scu.edu.au' if r['case']=='NEG-OTHER-HOST' else ns['regdom'](r['page_host'])
    res,why=ns['score'](r['course_id'],r['cricos'],r['provider_id'],r,r['active_lock'])
    good=res==r['expected']; ok+=good; print(('ok  ' if good else 'FAIL'),r['case'],res,why)
print(f'{ok}/{len(rows)} pass'); sys.exit(0 if ok==len(rows) else 1)
