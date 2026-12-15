#!/usr/bin/env python3
"""Decision E checker for CRICOS run 93dd62bd (S2-L1, PC-V74-PARALLEL-01).

Compares a post-retirement export (supplied by S1-Build or read from COORD-S1's
screens) against DECISION-E-EXPECTED-435.csv and writes a per-course result.
Reads files only: no database, network or production access.

Usage:
  python3 -I decision_e_check.py EXPECTED.csv OBSERVED.csv OUT.csv

OBSERVED.csv columns (header names; extra columns are ignored):
  course_uuid, lifecycle, cricos_registration, retirement_run,
  website_v3, zoho_v3, search, open_enrichment_items, evidence_rows_before,
  evidence_rows_after
Values: lifecycle/cricos_registration 'active'|'inactive'; website_v3/zoho_v3
'listed'|'excluded'; search 'present'|'removed'; open_enrichment_items integer;
evidence_rows_* integers. A missing value is reported as UNKNOWN, never as PASS.
"""
import csv
import sys

RUN = "93dd62bd"
CHECKS = [
    ("lifecycle", lambda o: o == "inactive"),
    ("cricos_registration", lambda o: o == "inactive"),
    ("retirement_run", lambda o: o.startswith(RUN)),
    ("website_v3", lambda o: o == "excluded"),
    ("zoho_v3", lambda o: o == "excluded"),
    ("search", lambda o: o == "removed"),
    ("open_enrichment_items", lambda o: o.isdigit() and int(o) == 0),
]


def check_row(obs):
    fails, unknown = [], []
    for col, ok in CHECKS:
        v = (obs.get(col) or "").strip()
        if not v:
            unknown.append(col)
        elif not ok(v):
            fails.append(f"{col}={v}")
    b, a = (obs.get("evidence_rows_before") or "").strip(), (obs.get("evidence_rows_after") or "").strip()
    if not b or not a:
        unknown.append("evidence_rows")
    elif not (b.isdigit() and a.isdigit()) or int(a) < int(b):
        fails.append(f"evidence_rows {b}->{a}")
    if fails:
        return "FAIL", "; ".join(fails)
    if unknown:
        return "UNKNOWN", "missing: " + ", ".join(unknown)
    return "PASS", ""


def main(expected_path, observed_path, out_path):
    exp = list(csv.DictReader(open(expected_path, encoding="utf-8-sig")))
    obs = {r["course_uuid"].strip(): r for r in csv.DictReader(open(observed_path, encoding="utf-8-sig"))}
    expected_ids = {r["course_uuid"] for r in exp}
    counts = {"PASS": 0, "FAIL": 0, "UNKNOWN": 0, "MISSING": 0}
    rows = []
    for r in exp:
        o = obs.get(r["course_uuid"])
        if o is None:
            res, why = "MISSING", "not in observed export"
        else:
            res, why = check_row(o)
        counts[res] += 1
        rows.append({**r, "observed": "" if o is None else "see export", "result": res, "detail": why})
    extra = sorted(set(obs) - expected_ids)
    with open(out_path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)
    print(f"expected {len(exp)}; PASS {counts['PASS']}; FAIL {counts['FAIL']}; "
          f"UNKNOWN {counts['UNKNOWN']}; MISSING {counts['MISSING']}; "
          f"unexpected rows in export {len(extra)}")
    return 0 if counts["PASS"] == len(exp) and not extra else 1


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:4]))
