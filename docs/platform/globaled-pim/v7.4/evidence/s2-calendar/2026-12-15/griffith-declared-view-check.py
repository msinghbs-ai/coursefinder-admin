# S2-Calendar (PC-AU-S2-20261215-S2-CALENDAR): Griffith 00233E staged page_view check, query view 'location=intl'.
# Reuses S2-Reader's shared fixture function `declared` (emulation of security.page_view_declared_v1, query branch)
# byte for byte, by loading only that function's definition from S2-Reader's file (COORD-S1 12:43: one shared fixture).
# Usage: python3 -I griffith-declared-view-check.py <S2-Reader uow-declared-view-check.py> <S2-Calendar.csv>
import ast, csv, sys
src = open(sys.argv[1], encoding='utf-8').read()
fn = next(n for n in ast.parse(src).body if isinstance(n, ast.FunctionDef) and n.name == 'declared')
ns = {}; exec(compile(ast.Module(body=[fn], type_ignores=[]), sys.argv[1], 'exec'), ns); declared = ns['declared']
Q = 'location=intl'
R = [r for r in csv.DictReader(open(sys.argv[2], encoding='utf-8-sig')) if r['Provider code'] == '00233E']
print('rows', len(R), '| link samples declared', sum(declared(r['Link sample'] or '', Q) for r in R),
      '| intake copies read declared', sum(declared(r['Intake source URL'] or '', Q) for r in R))
named = {'076264C': True, '095623E': True, '029377F': False, '049312B': False, '062204G': False}
for r in R:
    if r['CRICOS course code'] in named:
        got = declared(r['Intake source URL'], Q)
        print('PASS' if got == named[r['CRICOS course code']] else 'FAIL', r['CRICOS course code'], named[r['CRICOS course code']], r['Intake source URL'])
for u, want in [('https://www.griffith.edu.au/study/degrees/x-1234?location=intl', True),
                ('https://www.griffith.edu.au/study/degrees/x-1234?location=dom', False),
                ('https://www.griffith.edu.au/study/degrees/x-1234', False),
                ('https://www.griffith.edu.au/study/degrees/x-1234?location=intl#fees', True),
                ('https://www.griffith.edu.au/study/degrees/x-1234?location=international', False),
                ('https://www.curtin.edu.au/study/offering/x/?region=int', False)]:
    print('PASS' if declared(u, Q) == want else 'FAIL', want, u)
