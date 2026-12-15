# S2-Reader companion to the shared fixture declared-view-check.py (which is left unchanged).
# The shared fixture emulates security.page_view_declared_v1, 'query' branch. Its negatives taken from a worklist are chosen by the
# same predicate they are scored with, so they are a shape test, not proof that a copy is domestic (S3-Build-Acquisition #3109).
# This file runs the SAME declared() function, read from the shared fixture's source, on synthetic addresses with an expected
# audience decided independently, and lists where the query predicate is broader than a strict reading. No production access.
# Usage: python3 -I declared-view-strict-cases.py
import ast, pathlib, sys
src = pathlib.Path(__file__).with_name('declared-view-check.py').read_text()
fn = next(n for n in ast.parse(src).body if isinstance(n, ast.FunctionDef) and n.name == 'declared')
ns = {}; exec(compile(ast.Module([fn], []), 'declared', 'exec'), ns); declared = ns['declared']
# (id, page_view query, address, strict expectation: True = proves the international view, False = must not)
CASES = [
  ('S1 intl query',            'location=intl', 'https://u.example/study/c?location=intl', True),
  ('S2 domestic query',        'location=intl', 'https://u.example/study/c?location=dom', False),
  ('S3 no query',              'location=intl', 'https://u.example/study/c', False),
  ('S4 conflicting duplicate', 'location=intl', 'https://u.example/study/c?location=intl&location=dom', False),
  ('S5 value prefix',          'location=intl', 'https://u.example/study/c?location=intl-dom', False),
  ('S6 any-value pair, empty', 'students=international&year=', 'https://u.example/c?students=international&year=', False),
  ('S7 any-value pair, other year (target 2027)', 'students=international&year=', 'https://u.example/c?students=international&year=2026', False),
  ('S8 any-value pair, target year', 'students=international&year=', 'https://u.example/c?students=international&year=2027', True),
  ('S9 query only in fragment','residency=international', 'https://u.example/c#residency=international', False),
  ('S10 case differs',         'residency=international', 'https://u.example/c?Residency=International', True),
]
broad = 0
for cid, q, u, want in CASES:
    got = declared(u, q)
    tag = 'ok' if got == want else ('BROADER than strict' if got else 'NARROWER than strict')
    broad += got and not want
    print(f'{cid:48} | {q:30} | shared={got!s:5} strict={want!s:5} | {tag}')
print(f'cases {len(CASES)} | agree {sum(declared(u, q) == w for _, q, u, w in CASES)} | broader {broad}')
print('Note: S6/S7 are year cases; the year is proved separately by english/fee/intake year_sources, so they matter only if a view pair is used as year proof.')
