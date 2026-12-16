# S2-Calendar 16 Dec 2026: offline test of the staged F8 rows through the emulated security.d74_rule_b_v1 (calendar-path-emulation.py,
# Pilot c0267ba/7ea1ef132 bodies) and the reader's exact-key calendar.periods lookup (ondemand.ts). No database, no page text.
import importlib.util, json, sys, datetime, os
here = os.path.dirname(os.path.abspath(__file__))
import types
src = open(os.path.join(here, 'calendar-path-emulation.py')).read().replace('raise SystemExit(1 if run() else 0)', '')  # import the routines without running the emulation's own 36 checks
emu = types.ModuleType('emu'); exec(compile(src, 'calendar-path-emulation.py', 'exec'), emu.__dict__)
S = json.load(open(os.path.join(here, 'F8-RULE-B-ROWS-STAGED.json')))
D = lambda s: datetime.date.fromisoformat(s)
def decision(rows): return [{'period': p, 'date': D(d)} for p, d in rows]
SCU = decision([('term 1','2027-03-08'),('term 2','2027-05-03'),('term 3','2027-07-05'),('term 4','2027-08-30'),('term 5','2027-10-25')])
FED = decision([('late summer semester','2027-01-04'),('semester one','2027-03-01'),('winter semester','2027-04-27'),('semester two','2027-07-26'),('spring semester','2027-09-01'),('summer semester','2027-11-22')])
def aliases(lst): return [tuple(x.split('=', 1)) for x in lst]
def reader_date(block, period): return D(block['periods'][period]) if period in block['periods'] else None  # exact key, as printed
bad = 0
def check(name, got, want):
    global bad; ok = got == want; bad += not ok; print(('ok  ' if ok else 'FAIL') + f' {name}: {got}' + ('' if ok else f' (want {want})'))
sb, sa = S['southern_cross']['intakes_calendar_merge'], aliases(S['southern_cross']['period_aliases'])
for p, q in [('Term 1', 'Term 1 March 2027'), ('Term 3', 'Term 3 July 2027'), ('Term 5', 'Term 5 October 2027')]:
    check(f'SCU {p}', emu.rule_b(SCU, 2027, 'period', p, q, reader_date(sb, p), sa), 'PASS')
check('SCU wrong date refused', emu.rule_b(SCU, 2027, 'period', 'Term 1', 'Term 1 March 2027', D('2027-03-01'), sa), 'RULE_B_DATE_CONFLICT')
check('SCU unprinted period refused', emu.rule_b(SCU, 2027, 'period', 'Term 2', 'Term 1 March 2027', reader_date(sb, 'Term 2'), sa), 'RULE_B_PERIOD_NOT_IN_QUOTE')
check('SCU label not in block -> no date', reader_date(sb, 'Trimester 1'), None)
fb, fa = S['federation']['intakes_calendar_merge'], aliases(S['federation']['period_aliases'])
for p, q in [('Semester 1', 'Semester 1 2027'), ('Semester 2', 'Semester 2 2027')]:
    check(f'Federation {p} with alias', emu.rule_b(FED, 2027, 'period', p, q, reader_date(fb, p), fa), 'PASS')
    check(f'Federation {p} without alias', emu.rule_b(FED, 2027, 'period', p, q, reader_date(fb, p), []), 'RULE_B_NO_MATCHING_START')
check('Federation dated intake 01 Mar 2027 (month)', emu.rule_b(FED, 2027, 'month', '', 'intake 01 Mar 2027', D('2027-03-01'), fa), 'PASS')
check('Federation dated wrong day refused', emu.rule_b(FED, 2027, 'month', '', 'intake 02 Mar 2027', D('2027-03-02'), fa), 'RULE_B_DATE_CONFLICT')
check('no decision -> calendar required (VU)', emu.rule_b([], 2027, 'month', '', 'starts 15 February 2027', D('2027-02-15'), []), 'RULE_B_APPROVED_CALENDAR_REQUIRED')
n = 13; print(f'{n - bad}/{n}'); sys.exit(1 if bad else 0)
