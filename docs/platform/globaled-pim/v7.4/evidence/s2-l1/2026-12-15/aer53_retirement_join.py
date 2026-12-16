#!/usr/bin/env python3
"""S2-L1: join the 435 retired university courses to the AER-53 baseline, per provider.

Offline, repository files only (no SQL, no live read). Run from the repository root:
  python3 -I docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/aer53_retirement_join.py OUT.csv

Inputs (pinned historical files):
  cohort   v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv   (12,065 courses, 53 providers)
  baseline v7.2/coord-s1/2026-12-14/AU-AER-COVERAGE-PC.csv     (per-provider AER counts, 809 only-AER-missing)
  retired  v7.4/evidence/s2-l1/2026-12-15/DECISION-E-EXPECTED-435.csv
  per-key  v7.4/evidence/au-dispatch/2026-12-15/S2-L1.csv      ('Seven missing', 15 Dec 09:50, pre-retirement)

"Only AER missing" = 'Seven missing' is exactly 'Academic entry'. "Missing course AER" = it contains 'Academic entry'.
Exits 1 if any reconciliation check fails.
"""
import collections
import csv
import sys

G = "docs/platform/globaled-pim/"
COHORT = G + "v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv"
BASE = G + "v7.2/coord-s1/2026-12-14/AU-AER-COVERAGE-PC.csv"
RET = G + "v7.4/evidence/s2-l1/2026-12-15/DECISION-E-EXPECTED-435.csv"
DISP = G + "v7.4/evidence/au-dispatch/2026-12-15/S2-L1.csv"


def main(out):
    cohort = list(csv.DictReader(open(COHORT)))
    base = {r["provider_id"]: r for r in csv.DictReader(open(BASE))}
    retired = list(csv.DictReader(open(RET)))
    disp = {r["Course UUID"]: r for r in csv.DictReader(open(DISP, encoding="utf-8-sig"))}

    cc = collections.Counter(r["provider_id"] for r in cohort)
    cohort_ids = {r["course_id"] for r in cohort}
    checks = {
        "53 providers in cohort and baseline": len(cc) == 53 and set(cc) == set(base),
        "12,065 cohort courses": len(cohort) == 12065,
        "435 retired, all in cohort": len(retired) == 435 and all(r["course_uuid"] in cohort_ids for r in retired),
        "every retired key in per-key dispatch": all(r["course_uuid"] in disp for r in retired),
        "baseline only-AER-missing totals 809": sum(int(b["only_AER_missing"]) for b in base.values()) == 809,
    }

    rc, dm, do, keys = (collections.Counter(), collections.Counter(), collections.Counter(),
                        collections.defaultdict(list))
    for r in retired:
        p = r["provider_uuid"]
        rc[p] += 1
        s = disp[r["course_uuid"]]["Seven missing"]
        parts = {x.strip() for x in s.split("+")} if s else set()
        if "Academic entry" in parts:
            dm[p] += 1
        if parts == {"Academic entry"}:
            do[p] += 1
            keys[p].append(r["cricos"] + " " + r["course_uuid"])
    checks["retired providers within the 53"] = set(rc) <= set(cc)

    rows = []
    for p in cc:
        b, r = base[p], rc.get(p, 0)
        checks["cohort count equals baseline count for " + b["provider_code"]] = cc[p] == int(b["courses"])
        rows.append({
            "provider_code": b["provider_code"], "provider": b["provider"], "provider_id": p,
            "cohort_courses_1213": cc[p], "retired_435": r, "active_after_retirement": cc[p] - r,
            "aer_baseline_courses_1214": b["courses"],
            "aer_baseline_only_AER_missing_1214": b["only_AER_missing"],
            "aer_baseline_missing_course_AER_1214": b["missing_course_AER"],
            "current_id_join": ("no retired courses" if not r else
                                "per-course join done (S2-L1 dispatch, 15 Dec 09:50, pre-retirement)"),
            "retired_missing_course_AER": dm[p], "retired_only_AER_missing": do[p],
            "missing_course_AER_after": int(b["missing_course_AER"]) - dm[p],
            "only_AER_missing_after": int(b["only_AER_missing"]) - do[p],
            "retired_only_AER_keys": "; ".join(sorted(keys[p])),
        })
    rows.sort(key=lambda x: (-x["retired_435"], x["provider"]))
    with open(out, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)

    tot = lambda k: sum(int(x[k]) for x in rows)
    print("active after retirement", tot("active_after_retirement"),
          "| only-AER 809 ->", tot("only_AER_missing_after"),
          "| missing course AER", tot("aer_baseline_missing_course_AER_1214"), "->", tot("missing_course_AER_after"))
    bad = [k for k, v in checks.items() if not v]
    for k in bad:
        print("FAIL:", k)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
