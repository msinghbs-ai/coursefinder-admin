#!/usr/bin/env python3
"""S2-L1: reconcile COORD's AER53-CURRENT-MANIFEST.csv with S2-L1's AER-53-RETIREMENT-JOIN.csv, per provider.

Offline, repository files only. Run from the repository root:
  python3 -I docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/aer53_manifest_reconcile.py OUT.csv

Per provider:
  active_added       = COORD active_courses - (cohort - retired)    -> courses active now that were not in the 12,065 cohort
  expected_aer       = COORD base_course_aer - retired courses that had course AER
  aer_net_change     = COORD with_course_aer - expected_aer         -> negative = course AER lost on surviving or added courses
Provider-level only: it cannot say which course gained or lost. Exits 1 if the provider sets or base counts disagree.
"""
import csv
import sys

G = "docs/platform/globaled-pim/"
MAN = G + "v7.2/coord-s1/2026-12-16/coord-exports/AER53-CURRENT-MANIFEST.csv"
JOIN = G + "v7.4/evidence/s2-l1/2026-12-15/AER-53-RETIREMENT-JOIN.csv"


def main(out):
    m = {r["provider_id"]: r for r in csv.DictReader(open(MAN))}
    j = {r["provider_id"]: r for r in csv.DictReader(open(JOIN))}
    bad = []
    if set(m) != set(j) or len(j) != 53:
        bad.append("provider sets differ")
    rows = []
    for p, s in j.items():
        c = m.get(p)
        if c is None:
            continue
        if int(c["base_courses"]) != int(s["cohort_courses_1213"]):
            bad.append("base courses differ for " + s["provider_code"])
        retired_with_aer = int(s["retired_435"]) - int(s["retired_missing_course_AER"])
        expected_aer = int(c["base_course_aer"]) - retired_with_aer
        rows.append({
            "provider_code": s["provider_code"], "provider": s["provider"], "provider_id": p,
            "retired_435": s["retired_435"],
            "active_after_retirement": s["active_after_retirement"],
            "coord_active_courses": c["active_courses"],
            "active_added": int(c["active_courses"]) - int(s["active_after_retirement"]),
            "base_course_aer": c["base_course_aer"], "retired_with_course_aer": retired_with_aer,
            "expected_aer_after_retirement": expected_aer, "coord_with_course_aer": c["with_course_aer"],
            "aer_net_change": int(c["with_course_aer"]) - expected_aer,
        })
    rows.sort(key=lambda x: (x["aer_net_change"], x["provider"]))
    with open(out, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    lost = sum(-r["aer_net_change"] for r in rows if r["aer_net_change"] < 0)
    gained = sum(r["aer_net_change"] for r in rows if r["aer_net_change"] > 0)
    print("active added", sum(r["active_added"] for r in rows), "| AER net lost", lost,
          "on", sum(1 for r in rows if r["aer_net_change"] < 0), "providers | gained", gained)
    for b in bad:
        print("FAIL:", b)
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
