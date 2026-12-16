"""S2-Fee: step 1 period pattern, staged v1 vs narrowed v2, under QA #2272 F10.
F10: period proof checks that the phrase is on the page, not on the amount's row.
So any page phrase matching first_year counts. Made-up text only; no page text.
Run: python3 -I STEP1-NARROWING-TEST.py"""
import re
V1 = r"\m(first[- ]year|1st[- ]year|year (?:1|one))\M"
V2 = r"\m(first[- ]year|1st[- ]year)\M"
def pg(p):  # Postgres word bounds -> Python
    return re.compile(p.replace(r"\m", r"\b").replace(r"\M", r"\b"), re.I)
# (text, is a fee basis statement?) - text that a course page commonly prints
CASES = [
    ("Indicative first-year tuition fee AUD 57,870", True),
    ("First year fee A$25,000", True),
    ("1st year tuition A$30,000", True),
    ("Year 1 core units include Biology and Chemistry", False),
    ("In year one you will study foundation units", False),
    ("Year 1 entry; Year 2 entry with credit", False),
    ("Students complete a placement in year one", False),
    ("The first-year experience program supports new students", False),
]
ok = True
for name, p in (("v1", V1), ("v2", V2)):
    rx = pg(p)
    fp = [t for t, b in CASES if rx.search(t) and not b]
    tp = sum(1 for t, b in CASES if rx.search(t) and b)
    fn = [t for t, b in CASES if b and not rx.search(t)]
    print(f"{name}: basis hits {tp}/3, non-fee page hits {len(fp)}, missed {len(fn)}")
    for t in fp: print("   non-fee:", t)
    if name == "v2": ok = tp == 3 and len(fp) == 1  # 'first-year experience' remains: needs row-scoped proof (F10 fix)
print("PASS" if ok else "FAIL")
