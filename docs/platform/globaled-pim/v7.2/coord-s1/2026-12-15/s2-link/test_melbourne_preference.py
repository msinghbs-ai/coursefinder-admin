"""Offline check of the staged Melbourne all.course_page_preference pattern, revision 3 (repo root): python3 -I <this file>.
Python re stands in for PostgreSQL ~ here; the pattern uses only syntax both share (anchors, classes, groups, ?, +, escaped ?)."""
import json, re, sys
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
pat = re.compile(json.load(open(D + 'melbourne-course-page-preference-staged.json'))['value'][0])
R = 'https://study.unimelb.edu.au/find/courses/graduate/master-of-clinical-research/'
cases = [
    ('declared view, root page', R + '?residency=international', True),
    ('declared view, no trailing slash', 'https://study.unimelb.edu.au/find/courses/undergraduate/bachelor-of-arts?residency=international', True),
    ('declared view, honours (075490A form)', 'https://study.unimelb.edu.au/find/courses/honours/bachelor-of-fine-arts-degree-with-honours/?residency=international', True),
    ('A1 055848G root page WITHOUT the query', R, False),
    ('A1 055848G structure sub-page', R + 'structure/', False),
    ('A1 055848G 2026 handbook', 'https://handbook.unimelb.edu.au/2026/courses/n01aa', False),
    ('conflicting values', R + '?residency=international&residency=domestic', False),
    ('empty second value', R + '?residency=international&residency=', False),
    ('domestic', R + '?residency=domestic', False),
    ('another key beside it', R + '?a=1&residency=international', False),
    ('capitals (not the declared form)', R + '?Residency=INTERNATIONAL', False),
    ('2027 handbook', 'https://handbook.unimelb.edu.au/2027/courses/mc-commgmt', False),
    ('fees sub-page with the query', 'https://study.unimelb.edu.au/find/courses/graduate/master-of-commerce/fees/?residency=international', False),
    ('unknown level segment', 'https://study.unimelb.edu.au/find/courses/short-course/x/?residency=international', False),
    ('other host', 'https://www.example.edu.au/find/courses/graduate/x/?residency=international', False),
]
ok = 0
for name, u, want in cases:
    got = bool(pat.search(u)); good = got == want; ok += good
    print('ok  ' if good else 'FAIL', name, got)
a1 = [u for n, u, w in cases if n.startswith('A1') and pat.search(u)]
good = a1 == []; ok += good; print('ok  ' if good else 'FAIL', 'A1 055848G: no stored candidate is preferred today (binding stands)', a1)
print(f'{ok}/{len(cases) + 1} pass'); sys.exit(0 if ok == len(cases) + 1 else 1)
