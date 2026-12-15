"""Declared query-view proof in score_a1.py (repo root): python3 -I <this file>. Cases mirror S2-Build-Reader #3122."""
import sys
sys.dont_write_bytecode = True
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
src = open(D + 'score_a1.py').read().split('def main(')[0]
ns = {'__name__': 'a1_view_test'}; exec(compile(src, 'score_a1.py', 'exec'), ns)
f = ns['query_view_proved']; Q = 'residency=international'; U = 'https://study.unimelb.edu.au/find/courses/graduate/x/'
cases = [('declared', U + '?residency=international', True), ('twice same', U + '?residency=international&residency=international', True),
         ('capitals', U + '?Residency=INTERNATIONAL', True), ('with other key', U + '?a=1&residency=international', True),
         ('no query', U, False), ('domestic', U + '?residency=domestic', False),
         ('both, intl first', U + '?residency=international&residency=domestic', False), ('both, dom first', U + '?residency=domestic&residency=international', False),
         ('empty second', U + '?residency=international&residency=', False), ('only after #', U + '#residency=international', False)]
ok = 0
for n, u, w in cases:
    g = f(u, Q); good = g == w; ok += good; print('ok  ' if good else 'FAIL', n, g)
print(f'{ok}/{len(cases)} pass'); sys.exit(0 if ok == len(cases) else 1)
