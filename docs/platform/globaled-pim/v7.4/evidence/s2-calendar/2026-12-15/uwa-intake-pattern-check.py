# S2-Calendar (PC-AU-S2-20261215-S2-CALENDAR): UWA 00126G staged intake pattern, offline check.
# Pattern proposed for the UWA intake module (study-page addresses only), as reader-rule configuration with {year} as the target year.
# Cases are Recovery's recorded quotes (S1-UNIFINDER-RECOVERY-TO-COORD-S1.md, 13 Dec 22:23) plus two year controls.
# The "/" in Recovery's quote marks a label and value on separate lines; both layouts are tested. Not saved; no production access.
import re
PATTERN = r'INTAKE PERIOD\s*(?:/\s*)?Semester\s+([12]),\s*{year}(?![0-9])'
def read(text, year=2027):
    return [f'semester {m.group(1)}' for m in re.finditer(PATTERN.replace('{year}', str(year)), text, re.I)]
cases = [
    ('INTAKE PERIOD / Semester 1, 2027', ['semester 1']),            # 0101919 stored copy 22a31c57 (positive)
    ('INTAKE PERIOD\nSemester 1, 2027', ['semester 1']),              # same, label and value on separate lines
    ('INTAKE PERIOD\nSemester 2, 2027', ['semester 2']),
    ('INTAKE PERIOD / Semester 1', []),                               # no year (2 pages)
    ('Semester 1, Semester 2', []),                                   # no year (11 pages)
    ('January 2027', []),                                             # month only (4 pages)
    ('INTAKE PERIOD / Trimester 1, 2027', []),                        # no calendar period (4 pages)
    ('Not available in 2027', []),                                    # 3 pages
    ('INTAKE PERIOD / Semester 1, 2026', []),                         # earlier year
    ('INTAKE PERIOD / Semester 1, 20271', []),                        # digit run
    ('Applications close Semester 1, 2027 for INTAKE PERIOD', []),    # wrong order
]
fail = 0
for text, want in cases:
    got = read(text); ok = got == want; fail += not ok
    print('PASS' if ok else 'FAIL', repr(text), got)
print('cases', len(cases), 'fail', fail)
raise SystemExit(1 if fail else 0)
