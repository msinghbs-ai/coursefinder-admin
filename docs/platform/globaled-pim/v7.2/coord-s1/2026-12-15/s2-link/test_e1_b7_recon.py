"""Fixture test for e1_b7_recon.classify (repo root): python3 -I <this file>. Synthetic rows only; own domain forced to uwa.edu.au."""
import sys
sys.dont_write_bytecode = True
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
ns = {'__name__': 'e1b7_test'}; exec(compile(open(D + 'e1_b7_recon.py').read(), 'e1_b7_recon.py', 'exec'), ns)
ns['ns']['OWN']['SYNTH'] = 'uwa.edu.au'
H = '0' * 63 + '1'
def row(**kw):
    r = dict(course_id='c', cricos='000001A', provider_id='SYNTH', evidence_id='ev', sha256=H, url='https://www.uwa.edu.au/study/courses/a',
             captured_at='2026-12-10', n_codes='1', page_host='uwa.edu.au', prints_own_cricos='y', view='international', audience='',
             active_lock='', search_outcome='', search_evidence_id='')
    r.update(kw); return r
cases = [('INTL', [row()], 'INTERNATIONAL_PROOF'),
         ('DOMESTIC', [row(view='domestic')], 'DOMESTIC_VIEW'),
         ('UNKNOWN-AUD', [row(view='')], 'UNKNOWN_AUDIENCE'),
         ('WRONG-ID-CODES', [row(n_codes='3')], 'WRONG_IDENTITY'),
         ('WRONG-ID-SIBLING', [row(prints_own_cricos='n')], 'WRONG_IDENTITY'),
         ('BEST-OF-TWO', [row(n_codes='3'), row(view='')], 'UNKNOWN_AUDIENCE'),
         ('MISSING-COPY', [row(evidence_id='', sha256='')], 'MISSING_STORED_COPY'),
         ('ABSENT', [row(evidence_id='', sha256='', search_outcome='absent', search_evidence_id='sev')], 'ABSENT_PAGE'),
         ('ABSENT-NO-EVIDENCE', [row(evidence_id='', sha256='', search_outcome='absent')], 'MISSING_STORED_COPY')]
ok = 0
for name, rows, want in cases:
    got = ns['classify'](rows)[0]; good = got == want; ok += good
    print('ok  ' if good else 'FAIL', name, got)
print(f'{ok}/{len(cases)} pass'); sys.exit(0 if ok == len(cases) else 1)
