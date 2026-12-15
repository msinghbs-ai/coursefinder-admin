#!/usr/bin/env python3
"""S2-Reader offline emulation of the 'rule stated for every band' clause of security.english_test_named_block_v1
(PTE, TOEFL iBT, OET), as written in Pilot migration 20261213292100 lines 88-91, with the whole-word edit of 20261214233000
(\\m -> \\b here) and the (?!\\.?[0-9]) lookahead of 20261215010000. Python re stands in for PostgreSQL ARE: same constructs here.
Synthetic generic sentences only; no university text, no database. Run: python3 -I other-test-band-emulation.py"""
import re
N = r'([0-9]{1,3}(?:\.[05])?)(?!\.?[0-9])'
SK = r'(?:bands?|sections?|components?|skills?|sub-?scores?|communicative\s+skills?)'
R1 = re.compile(r'(?:no\s+(?:individual\s+)?(?:band|section|component|skill|sub-?score|score|communicative\s+skill)s?(?:\s+score)?\s+(?:less|lower|below)(?:\s+than)?'
                r'|\b(?:each|all|every)\s+(?:of\s+the\s+)?' + SK + r'(?:\s+(?:score|of|at|minimum|at\s+least))*\s*:?)\s*' + N, re.I)
R2 = re.compile(N + r'\s+in\s+(?:each|all|every)(?:\s+(?:four|4))?\s+' + SK + r'(?!\s+of)', re.I)
cases = [
 ("P1 no band below", "PTE Academic 58 with no band below 50", 50),
 ("P2 communicative skill", "PTE Academic overall 58, no communicative skill below 50", 50),
 ("P3 each communicative skill", "PTE Academic 58 and 50 in each communicative skill", 50),
 ("P4 no sub-band below", "PTE Academic 58 with no sub-band below 50", 50),
 ("P5 sub-scores of no less than", "PTE Academic 58 with sub-scores of no less than 50", 50),
 ("P6 minimum sub-band score of", "PTE Academic 58 and a minimum sub-band score of 50", 50),
 ("P7 minimum communicative skills score of", "PTE Academic 58 with a minimum communicative skills score of 50", 50),
 ("T1 each section", "TOEFL iBT 79 with a minimum of 13 in each section", 13),
 ("T2 no section below", "TOEFL iBT 79 (no section below 13)", 13),
 ("T3 sub-scores of no less than", "TOEFL iBT 79 with sub-scores of no less than 13", 13),
 ("T4 minimum section score of", "TOEFL iBT 79 and a minimum section score of 13", 13),
 ("N1 overall only", "PTE Academic 58", None),
]
ok = 0
for name, t, exp in cases:
    m = R1.search(t) or R2.search(t)
    got = float(m.group(1)) if m else None
    good = (got == exp) if exp is not None else got is None
    ok += good
    print(f"{'PASS' if good else 'FAIL'} {name}: uniform={got}")
print(f"RESULT {ok}/{len(cases)}")
