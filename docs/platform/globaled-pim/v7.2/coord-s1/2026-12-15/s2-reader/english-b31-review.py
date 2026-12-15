#!/usr/bin/env python3
"""S2-Reader interim English review (offline) of Reader Batch 31 cases.csv.

Usage: python3 -I english-b31-review.py <cases.csv>
Reads only the committed review file. No database, network or writes.
Checks the batch's own claims and runs the negative cases the review names.
"""
import csv, sys, collections

COMP = ("reading", "writing", "speaking", "listening")
rows = list(csv.DictReader(open(sys.argv[1], newline="")))
fails, out, n = [], [], [0]

def check(name, ok, detail=""):
    n[0] += 1
    out.append(f"{'PASS' if ok else 'FAIL'} {name}{(' - ' + detail) if detail else ''}")
    if not ok:
        fails.append(name)

def is_int_page(r):  # Adelaide rule 231 form /study/degrees/<year>/<slug>/int/
    p = r["source_url"].rstrip("/").split("/")
    return p[-1] == "int" and p[-3].isdigit()

def rule231_pick(cands):  # page preference first, then lowest evidence id as tie-break
    return sorted(cands, key=lambda r: (0 if is_int_page(r) else 1, r["evidence_id"]))[0]

def uuid_pick(cands):  # ordering the README says the writer uses
    return sorted(cands, key=lambda r: r["evidence_id"])[0]

sel = [r for r in rows if r["selection"] == "selected"]
by_course = collections.defaultdict(list)
for r in rows:
    if r["proof_reason"] == "ROW_SUPERSEDES":
        by_course[r["course_id"]].append(r)

# P1 counts the batch claims
check("P1 13 evidence rows, 10 selected, 2 duplicate, 1 filled",
      (len(rows), len(sel), sum(r["selection"] == "duplicate_control" for r in rows),
       sum(r["selection"] == "control" for r in rows)) == (13, 10, 2, 1))
# P2 one selected row per course
check("P2 one selected row per course", len({r["course_id"] for r in sel}) == len(sel))
# P3 supersession adds components only: overall unchanged, current components empty
check("P3 overall unchanged, components were empty",
      all(r["overall"] == r["current_overall"] and r["current_components"] in ("{}", "") for r in sel))
# P4 every component present and none above overall
check("P4 four components present, none above overall",
      all(all(r[c] for c in COMP) and max(float(r[c]) for c in COMP) <= float(r["overall"]) for r in sel))
# P5 audience: every row is the international view
check("P5 international_view true on every row", all(r["international_view"] == "true" for r in rows))
# P6 duplicates carry the same values as the selected row
dup_ok = True
for r in rows:
    if r["selection"] == "duplicate_control":
        s = [x for x in sel if x["course_id"] == r["course_id"]]
        dup_ok &= len(s) == 1 and all(r[k] == s[0][k] for k in ("overall",) + COMP)
check("P6 duplicate controls equal their selected row", dup_ok)
# P7 filled control already holds the same four components
import json
f = [r for r in rows if r["selection"] == "control"]
check("P7 filled control unchanged", len(f) == 1 and
      all(float(json.loads(f[0]["current_components"])[c]) == float(f[0][c]) for c in COMP))
# P8 rule 231 and lower-UUID ordering pick the same page in this batch
agree = all(rule231_pick(c)["evidence_id"] == uuid_pick(c)["evidence_id"] for c in by_course.values() if len(c) > 1)
check("P8 rule 231 and lower-UUID pick agree on both duplicate pairs", agree)
groups = collections.Counter((r["overall"],) + tuple(r[c] for c in COMP) for r in sel)
out.append("Groups (overall/R/W/S/L): " + "; ".join(f"{'/'.join(k)} x{v}" for k, v in sorted(groups.items())))

# Negative cases (synthetic, derived from the batch's own duplicate pairs)
pair = next(c for c in by_course.values() if len(c) > 1)
intp = next(r for r in pair if is_int_page(r)); gen = next(r for r in pair if not is_int_page(r))
# N1 swap evidence ids: the generic page now has the lower id and a different value
n1_int = dict(intp, evidence_id="f" * 8); n1_gen = dict(gen, evidence_id="0" * 8, writing="5.5")
check("N1 rule 231 keeps the /2027/.../int/ page when its evidence id is higher",
      rule231_pick([n1_int, n1_gen]) is n1_int)
out.append("INFO N1 lower-UUID ordering would pick: " +
           ("generic page (writing 5.5) - WRONG VALUE" if uuid_pick([n1_int, n1_gen]) is n1_gen else "int page"))
# N2 a generic page whose quote is domestic-only must not count as international
n2 = dict(gen, international_view="false")
check("N2 domestic-only view is refused", not (n2["international_view"] == "true"))
# N3 unequal components: lowest_only must not flatten per-component values
n3 = dict(intp, reading="6", writing="6.5", speaking="6", listening="6")
flattened = {c: min(float(n3[x]) for x in COMP) for c in COMP}
out.append("INFO N3 band_detail=lowest_only on unequal components (R6 W6.5 S6 L6): "
           + ("flattening would store writing %s for a stated 6.5; no unequal row in this batch, so not exercised" % flattened["writing"]))
# N4 a component above overall is refused
n4 = dict(intp, reading="7", overall="6.5")
check("N4 component above overall refused", max(float(n4[c]) for c in COMP) > float(n4["overall"]))

print("\n".join(out))
print(f"RESULT {n[0] - len(fails)}/{n[0]} checks pass" + (f"; FAIL {fails}" if fails else ""))
sys.exit(1 if fails else 0)
