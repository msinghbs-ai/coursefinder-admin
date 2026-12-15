"""Offline check of the staged Melbourne all.course_page_preference pattern (repo root): python3 -I <this file>.
Python re stands in for PostgreSQL ~ here; the pattern uses only syntax both share (anchors, classes, groups, ?, +)."""
import json, re, sys
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
pat = re.compile(json.load(open(D + 'melbourne-course-page-preference-staged.json'))['value'][0])
cases = [
    ('A1 055848G root page', 'https://study.unimelb.edu.au/find/courses/graduate/master-of-clinical-research/', True),
    ('A1 055848G structure sub-page', 'https://study.unimelb.edu.au/find/courses/graduate/master-of-clinical-research/structure/', False),
    ('A1 055848G 2026 handbook', 'https://handbook.unimelb.edu.au/2026/courses/n01aa', False),
    ('undergraduate, no trailing slash', 'https://study.unimelb.edu.au/find/courses/undergraduate/bachelor-of-arts', True),
    ('international view query', 'https://study.unimelb.edu.au/find/courses/graduate/master-of-data-science/?residency=international', True),
    ('2027 handbook', 'https://handbook.unimelb.edu.au/2027/courses/mc-commgmt', False),
    ('fees sub-page', 'https://study.unimelb.edu.au/find/courses/graduate/master-of-commerce/fees/', False),
    ('other host', 'https://www.example.edu.au/find/courses/graduate/x/', False),
    ('honours level (075490A form)', 'https://study.unimelb.edu.au/find/courses/honours/bachelor-of-fine-arts-degree-with-honours/', True),
    ('unknown level segment', 'https://study.unimelb.edu.au/find/courses/short-course/x/', False),
]
ok = 0
for name, u, want in cases:
    got = bool(pat.search(u)); good = got == want; ok += good
    print('ok  ' if good else 'FAIL', name, got)
a1 = [u for n, u, w in cases[:3] if pat.search(u)]
good = len(a1) == 1; ok += good; print('ok  ' if good else 'FAIL', 'exactly one A1 055848G candidate chosen', a1)
print(f'{ok}/{len(cases) + 1} pass'); sys.exit(0 if ok == len(cases) + 1 else 1)
