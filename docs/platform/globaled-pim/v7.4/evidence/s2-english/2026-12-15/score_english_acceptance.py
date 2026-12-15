#!/usr/bin/env python3
"""Scores an English export against the 43 feedback cases. Offline; reads CSV only. It closes nothing: READY means "hand to S1-Feedback-Closure".
Usage: score_english_acceptance.py DISPOSITIONS.csv ROWS.csv [--self-test]
ROWS.csv: cricos,test_code,overall,listening,reading,writing,speaking,status,source_requirement_key,evidence_id,sha256,source_host,quote,override_checked
override_checked = 'yes' only when the stored source was read for a course-specific rule and the row carries it (or it states there is none)."""
import csv, re, sys
BANDS = ('listening', 'reading', 'writing', 'speaking')
OWN = {'University of New England': 'une.edu.au', 'The University of Sydney': 'sydney.edu.au', 'La Trobe University': 'latrobe.edu.au', 'Monash University': 'monash.edu',
       'University of the Sunshine Coast': ('unisc.edu.au', 'usc.edu.au'), 'UNSW Sydney': 'unsw.edu.au', 'The University of Melbourne': 'unimelb.edu.au'}
def num(v): return None if v in (None, '') else float(v)
def host_ok(h, own): return any(h == o or h.endswith('.' + o) for o in ((own,) if isinstance(own, str) else own))
def printed(q, v): return re.search(r'(?<![\d.])%s(?:\.0+)?(?![\d]|\.\d)' % re.escape('%g' % v), q or '') is not None
def row_fault(r, own):
    if not re.fullmatch(r'[0-9a-f]{64}', r['sha256'] or '') or not r['evidence_id']: return 'NO_STORED_EVIDENCE'
    if not host_ok(r['source_host'], own): return 'NOT_OWN_SITE'
    ov, bs = num(r['overall']), [num(r[b]) for b in BANDS]
    if ov is None: return 'NO_OVERALL'
    if r['test_code'] == 'TOEFL_IBT' and ov < 7: return 'TOEFL_SCALE_1_TO_6'
    if any(b is None for b in bs): return 'BANDS_MISSING'
    if not all(printed(r['quote'], v) for v in {ov, *bs}): return 'QUOTE_DOES_NOT_PRINT_VALUE'
def score(case, rows):
    rs = {r['test_code']: r for r in rows if r['cricos'] == case['cricos_code'] and r['status'] == 'active'}
    if case['class'] == 'C bind first' and not rs: return 'BIND_FIRST', ''
    if case['override_first'] == 'yes' and not any(r['override_checked'] == 'yes' for r in rs.values()): return 'OVERRIDE_UNPROVED', 'a default value alone never closes this case'
    need = [t for t in ('IELTS', 'PTE', 'TOEFL_IBT') if t in case['tests_to_show'].split('+')]
    bad = {t: ('MISSING' if t not in rs else row_fault(rs[t], OWN[case['provider']])) for t in need}
    bad = {t: f for t, f in bad.items() if f}
    return ('HOLD', '; '.join(f'{t} {f}' for t, f in bad.items())) if bad else ('READY_FOR_ACCEPTANCE', '+'.join(need))
def self_test():
    c = dict(cricos_code='X', provider='University of New England', override_first='no', tests_to_show='IELTS+PTE+TOEFL_IBT'); c['class'] = 'A'
    def r(t, ov, b, q, **k): return dict(dict(cricos='X', test_code=t, overall=str(ov), status='active', evidence_id='e', sha256='a' * 64, source_host='www.une.edu.au', quote=q, override_checked='', source_requirement_key='', **{x: str(b) if b else '' for x in BANDS}), **k)
    ie, pt, tf = r('IELTS', 6, 5.5, 'IELTS 6.0 overall, no band below 5.5'), r('PTE', 57, 50, 'PTE 57, no skill below 50'), r('TOEFL_IBT', 79, 13, 'TOEFL iBT 79, no section below 13')
    T = [('complete', c, [ie, pt, tf], 'READY_FOR_ACCEPTANCE'), ('TOEFL missing', c, [ie, pt], 'HOLD'), ('bands missing', c, [r('IELTS', 6, None, 'IELTS 6.0'), pt, tf], 'HOLD'),
         ('override not checked', dict(c, override_first='yes'), [ie, pt, tf], 'OVERRIDE_UNPROVED'), ('override checked', dict(c, override_first='yes'), [dict(ie, override_checked='yes'), pt, tf], 'READY_FOR_ACCEPTANCE'),
         ('1 to 6 scale TOEFL', c, [ie, pt, r('TOEFL_IBT', 4.5, 4, 'TOEFL iBT 4.5, no section below 4')], 'HOLD'), ('another site', c, [dict(ie, source_host='notune.edu.au'), pt, tf], 'HOLD'),
         ('value not in the quote', c, [ie, pt, dict(tf, quote='TOEFL iBT 90, no section below 13')], 'HOLD'), ('withdrawn row', c, [ie, pt, dict(tf, status='withdrawn')], 'HOLD'),
         ('digits inside a longer number', c, [ie, dict(pt, quote='PTE 157, no skill below 50'), tf], 'HOLD'), ('no hash', c, [dict(ie, sha256=''), pt, tf], 'HOLD'), ('no link', dict(c, **{'class': 'C bind first'}), [], 'BIND_FIRST')]
    n = 0
    for name, case, rows, want in T:
        got = score(case, rows)[0]; n += got == want; print('PASS' if got == want else 'FAIL', name, '->', got)
    print(f'{n}/{len(T)}'); sys.exit(n != len(T))
if '--self-test' in sys.argv: self_test()
cases, rows = (list(csv.DictReader(open(p, encoding='utf-8'))) for p in sys.argv[1:3])
w = csv.writer(sys.stdout, lineterminator='\n'); w.writerow(['tracking_id', 'cricos_code', 'verdict', 'detail'])
for c in cases: w.writerow([c['tracking_id'], c['cricos_code'], *score(c, rows)])
