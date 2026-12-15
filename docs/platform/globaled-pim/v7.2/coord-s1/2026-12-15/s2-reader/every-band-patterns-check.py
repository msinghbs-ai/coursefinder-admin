#!/usr/bin/env python3
"""S2-Reader offline check of S2-English's staged english.every_band_patterns (config-values.json, section B)
against S2-Reader's #2665/#2693 lost wordings and overall-score negatives. Python re stands in for PostgreSQL ARE;
{n} is replaced by a score group. Synthetic generic sentences only. Run: python3 -I every-band-patterns-check.py config-values.json"""
import json, re, sys
j = json.load(open(sys.argv[1]))
pats = j["B_after_engine_change"]["english.every_band_patterns"] if "B_after_engine_change" in j else j["english.every_band_patterns"]
N = r'([0-9]{1,3}(?:\.[05])?)(?!\.?[0-9])'
rx = [re.compile(p.replace("{n}", N).replace("\\m", "\\b").replace("\\M", "\\b"), re.I) for p in pats]  # ARE \m and \M are word boundaries
def uniform(t):
    for r in rx:
        m = r.search(t)
        if m: return float(m.group(1))
    return None
cases = [  # (name, sentence, expected uniform band or None)
 ("W4 IELTS no sub-band below", "IELTS Academic: overall 6.5; no sub-band below 6.0", 6.0),
 ("W10 IELTS sub-scores of no less than", "IELTS overall 6.5 with sub-scores of no less than 6.0", 6.0),
 ("W13 IELTS minimum sub-band score of", "IELTS overall 6.5 and a minimum sub-band score of 6.0", 6.0),
 ("P4 PTE no sub-band below", "PTE Academic 58 with no sub-band below 50", 50),
 ("P5 PTE sub-scores of no less than", "PTE Academic 58 with sub-scores of no less than 50", 50),
 ("P6 PTE minimum sub-band score of", "PTE Academic 58 and a minimum sub-band score of 50", 50),
 ("P7 PTE minimum communicative skills score of", "PTE Academic 58 with a minimum communicative skills score of 50", 50),
 ("T3 TOEFL sub-scores of no less than", "TOEFL iBT 79 with sub-scores of no less than 13", 13),
 ("T4 TOEFL minimum section score of", "TOEFL iBT 79 and a minimum section score of 13", 13),
 # negatives: the overall score must never become the every-band value
 ("N1 overall band score of no less than", "IELTS Academic with an overall band score of no less than 6.5", None),
 ("N2 overall only", "IELTS overall 6.5", None),
 ("N3 overall score of not less than, then bands", "IELTS overall band score of not less than 7.0 and no sub-band below 6.5", 6.5),
 ("N4 minimum overall band score of", "a minimum overall band score of 6.5", None),
 ("N5 minimum band score of N overall", "IELTS minimum band score of 6.5 overall", None),
 ("P8 each band score of no less than", "IELTS overall 7.0 with each band score of no less than 6.5", 6.5),
 ("N6 PTE overall score of no less than", "PTE Academic overall score of no less than 58", None),
]
ok = 0
for name, t, exp in cases:
    got = uniform(t)
    good = got == exp
    ok += good
    print(f"{'PASS' if good else 'FAIL'} {name}: uniform={got} expected={exp}")
print(f"RESULT {ok}/{len(cases)}")
