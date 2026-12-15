#!/usr/bin/env python3
"""PC-V74-FEEDBACK-SPRINT-01: read-only reconciliation against pinned mailbox CSVs.
Usage: python3 -I feedback-diagnostic-map.py ROUTING.csv PENDING.csv COORD.csv OUT.csv
The result is diagnostic traceability, NOT a register update or acceptance decision.
"""
import csv
import hashlib
import re
import sys
from collections import Counter
from pathlib import Path

if len(sys.argv) != 5:
    raise SystemExit(__doc__)
routing, pending, prior, output = map(Path, sys.argv[1:])
for path, digest in (
    (routing, "4add5e92cf100bb16ae68eaab23d7f19"),
    (pending, "0432a2233d372e36e601d2269e33ae9b"),
    (prior, "c8dc7c28c3fe8f6837be5f70cd9d1d83"),
):
    assert hashlib.md5(path.read_bytes()).hexdigest() == digest, f"unrecognised snapshot: {path}"
def records(path):
    with path.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))
rows, awaiting, earlier = map(records, (routing, pending, prior))
def index(items):
    keys = {r["tracking_id"]: r for r in items}
    assert len(keys) == len(items), "duplicate tracking ID"
    return keys
ridx, aidx, pidx = map(index, (rows, awaiting, earlier))
assert len(ridx) == 632 and Counter(r["held"] for r in rows) == {"False": 582, "True": 50}
assert len({r["register_row"] for r in rows}) == len(rows)
assert set(pidx) - set(ridx) == {"FB-3.3-01", "FB-3.5-01"} and not set(ridx)-set(pidx)
assert set(aidx) == {r["tracking_id"] for r in rows if r["first_failed_stage"] == "none on screen; acceptance evidence pending"}
assert len(aidx) == 53
assert all(aidx[k]["register_row"] == ridx[k]["register_row"] for k in aidx)
assert Counter(ridx[k]["route_to"] for k in aidx) == {
    "S1-Feedback-Closure":36, "S2-Fee":11, "S2-Calendar":4,
    "COORD-S1 (decision hold) → S1-Feedback-Closure":2}
assert sum(ridx[k]["held"] == "True" for k in aidx) == 2
retired = {int(r["register_row"]) for r in rows if r["first_failed_stage"] == "registration (retired)"}
assert retired == {802, *range(807, 818), *range(822, 826)}
assert all(r["cricos_code"] for r in rows if int(r["register_row"]) in retired)
assert sum(r["held"] == "True" for r in rows if int(r["register_row"]) in retired) == 15
mapping=[]
for r in rows:
    i, n, stage, owner = r["tracking_id"], int(r["register_row"]), r["first_failed_stage"], r["route_to"]
    code = r["cricos_code"]
    if n in (429,741):
        # S1-Build #2696 read-back supersedes routing stage for these two only.
        actual = {429:"121412G",741:"115684M"}[n]
        if code: assert code == actual
        code = actual
        group, stage = "publication_decision_boundary","publication (owner #2696)"
        evidence = "Active registration/search/Website v3; unpublished. Platform Admin publish decision; not an engine defect."
        test = "No admission or retained gain from publication-only; preserve scope and clocks"
        route = "COORD-S1 → Platform Admin; S1-Feedback-Closure register"
    elif stage == "admission":
        assert code and r["category"] == "Academic entry" and owner == "COORD-S1"
        group = "admission_trace"
        evidence = "India entry missing; owner notes await admission. Exact course/provider/country and proof or first failed step; receipt ID/clock, canonical row, subsequent cycle and consumer read-back."
        test = "receipt-clock-attribution.test.mjs: exact receipt, validation only != retained; #2263 scope/unknown counts"
        route = "COORD-S1 routes exact evidence; S1-Build authorised export; no DataOps write"
    elif i in aidx:
        group = "acceptance_trace"
        evidence = "Pending #2666 route; match tracking ID and course/country/field/year, stored evidence ID and rendered result; no closure by this mapping."
        test = "receipt-clock-attribution.test.mjs: canonical + both consumer revisions + next cycle if a new admission; existing correct value is not new gain"
        route = owner + "; S1-Feedback-Closure sole register writer"
        # No inference where binding is missing; use pending code solely as owner-supplied key.
        pcode = aidx[i]["cricos_code"]
        if code and pcode: assert code == pcode, (i,code,pcode)
        code = code or pcode
    elif n in retired:
        group = "retirement_scope"
        evidence = "R2 scoped QA accepted paired NOT_FOUND; R5 owner 435 OBSERVED; R8 42 refused capture requests not gains. Preserve retired identity, history and consumer status."
        test = "#2263 changed-population and mixed-clock controls; fallback fixture exact denominator membership"
        route = "S1-Feedback-Closure alone records retired-not-applicable, COORD/Registers own lifecycle; S1-Build capture selection"
    elif stage == "publishing":
        assert r["category"] == "Fees" and owner == "S1-Build"
        # Some rows have no route code but owner evidence names it explicitly.
        if not code:
            m=re.search(r"\b\d{6}[A-Z]\b",r["evidence_1915"]); assert m
            code=m.group(0)
        group = "projection_boundary"
        evidence = "Fee detail 2027 but card year not stated; exact code, canonical fee basis/year, generation and card/detail parity."
        test = "scope/clock diagnostics only; S1-Build consumer projection test, not #2263 fix"
        route = owner
    elif owner == "S1-Build" and "Kaplan" in r["evidence_1915"]:
        group = "binding_boundary"
        evidence = "Portal provider recognition unresolved; exact binding needed before counting fields."
        test = "Do not infer zero/missing admission without identity"
        route = owner
    elif "Build-UI" in owner:
        group = "ui_boundary"
        evidence = "Presentation/decision scope outside StudySearchCoverage; no transfer of UI ownership."
        test = "None in #2263; Build-UI/S1-Build"
        route = owner
    elif owner=="SS-Programme-Control":
        group = "programme_boundary"
        evidence = "Programme/UI-7, not DataOps implementation."
        test = "F-OPS.07 retained and comparable acceptance remains separate"
        route = owner
    else:
        continue
    mapping.append(dict(tracking_id=i,register_row=n,held_at_snapshot=r["held"],provider=r["provider"],
       field=r["category"],cricos_code_owner_snapshot=code,diagnostic_group=group,
       stage=stage,actual_routing_2110=owner,route_preserved=route,evidence_required=evidence,
       test_or_guard=test,verdict="TRACE_ONLY_NOT_CLOSURE"))
counts=Counter(x["diagnostic_group"] for x in mapping)
assert counts == dict(admission_trace=7,acceptance_trace=53,retirement_scope=16,
    projection_boundary=6,publication_decision_boundary=2,binding_boundary=5,
    ui_boundary=19,programme_boundary=2), counts
assert len({x["tracking_id"] for x in mapping}) == len(mapping) == 110
assert all(x["verdict"]=="TRACE_ONLY_NOT_CLOSURE" for x in mapping)
with output.open("w",newline="",encoding="utf-8") as f:
    w=csv.DictWriter(f,fieldnames=list(mapping[0]),lineterminator="\n")
    w.writeheader()
    w.writerows(sorted(mapping,key=lambda x:(x["diagnostic_group"],x["register_row"])))
print("Verified pinned 632 unresolved IDs (582 open + 50 held), 53 pending route IDs (51 open + 2 held); existing 195 verified from owner only.")
print("Earlier 634 → 632: only FB-3.3-01 and FB-3.5-01 absent; no independent attribution of closure.")
print("Mapped 110 unique IDs; no claim transfers, register changes, verified closures or gains.")
print(dict(counts))
