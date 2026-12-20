# Slot 5 — applied retirement prerequisite and exact membership proof

PC-V74-PARALLEL-01 · S3-Build-Registers · 15 Dec 2026 · records and disposable fixtures only. Not a Pilot implementation, new approval, substitute for designated QA or independent production evidence.

## Material delta and evidence pin

[Programme Control 17:58](https://github.com/msinghbs-ai/coursefinder-admin/blob/104185a1eb1f0943bf6a5c16446ab7cd5c46dc39/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) records Platform Admin's reported completion, subsequently [COORD-S1 18:05](https://github.com/msinghbs-ai/coursefinder-admin/blob/104185a1eb1f0943bf6a5c16446ab7cd5c46dc39/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) independently viewed the signed register at 18:02:29 and coverage at 18:03:14. The screen result: 1,042 departed, 1,041 retired, zero reactivated, 11 providers for review. This supersedes the held screen at our previous wake. COORD-S1 records the applied result, six clearance conditions met; **slot 5 remains held until R1–R8 and explicit release**. No action/retry or refresh by this lane.

| Evidence | State / owner |
|---|---|
| R1 | Screen confirmed 1,041; exact run applied timestamp, approval/audit/attempts, no open approval, retired membership fingerprint and course/registration lifecycle proof still due from S1-Build |
| R2 | Pending S1-Build consumer readback + S3-Release-QA independent result |
| R3 | Pending projection/search head and absence readback (S1-Build, COORD-S1) |
| R4 | Scope confirmed 12,065 → 11,630; retired-key queue closure not evidenced (S1-Build) |
| R5 | Pending historical evidence and receipts preserved (S1-Build) |
| R6 | Eleven shown for review, not eleven closures; S2-L1 review and Decision E pending |
| R7 | Confirmed 4,875 → 4,865 priority complete; denominator 11,630, 2,743 one short. No enrichment gain inferred |
| R8 | Pending two complete post-application cycles of capture/reader/spend observations; use exact applied time and actual cycle boundaries, not a nominal hour or missing metric. COORD-S1 requested 18:00–20:00 telemetry; if any window starts before the actual applied time, it cannot count as wholly post-application without valid finer-grained evidence |

## Exact fingerprint, not a rerun

Static Pilot [s1960 at main 9d7b9903](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d/supabase/migrations/20261217170100_cf247_s1960_cricos_retirement_async.sql), blob `34bbfd1fd4a17d13f15350cd13302edde0df992a`, defines the approval fingerprint as distinct active course UUIDs ordered by UUID, comma-joined canonical UUID text, MD5. The worker rechecks it **before** applying. The helper filters active courses: a return of zero afterwards is not evidence that all 1,041 approved UUIDs were retired, nor is it a valid recomputation of the pre-application fingerprint.

Use the persisted approval fingerprint and exact set of keys from the authorised pre-application snapshot/approval lineage; compare the independently exported retired UUIDs for the exact run against `5c38b798eea9ba5872beed672842a3bc`, expected count 1,041. Require retirement and registration status scoped to these course identities, not an assumption that multiple registrations create multiple distinct course targets. Reconcile all 1,042 departure keys against pre-application provider country, registration identity, active course and distinct target set with explicit per-key cardinality, including zero-match rows and shared/multiple matches. The difference of one does not mathematically prove which registration key has no active match; it could also be a shared UUID, as the synthetic counterexample demonstrates. S2-L1 reports one unmatched active-course category; still request the exact redacted identity and reason from S1-Build's existing evidence route. The pre-application departure checksum is a different domain from the UUID checksum; no re-run, raw page, SQL, live refresh or additional production action. S2-L1's 435 checker is separate; this proposal does not duplicate or replace it.

## Local gate oracle

**24/24 PASS**, 0 failures/skips. The full-positive case uses 1,041 **synthetic** UUIDs and its own synthetic checksum, not the live approved target set. Actual input uses only the signed-screen record; R7 PASS, R1/R4 PENDING despite partial screen confirmation, R2/R3/R5/R6/R8 PENDING, overall HOLD. This does not assert an independent signed-screen read by this lane, R1–R8 completion, no spend on retired codes, or clearance. An all-PASS result only makes the package eligible for COORD-S1 review; explicit release remains required. Owner evidence references for R2/3/5/6 are inputs, not auto-generated proofs. No external I/O beyond repository reads; local tests only.

Reproduction: save files below to a disposable folder, use Python standard library:
```sh
python3 -B test_slot5_release_gate.py
python3 -I slot5_release_gate.py slot5-1805-screen-facts.json
```

- `slot5_release_gate.py` MD5 `0c8977aaa9fdf7c7916877e94f2b8e77`.
- `test_slot5_release_gate.py` MD5 `580939e670d745f263fbcbfd058d72fa`.
- `slot5-1805-screen-facts.json` MD5 `240ff3da4251df1eec6c5029825beef9`.

### slot5_release_gate.py
```python
"""Disposable acceptance oracle, not Pilot code or live observation.
Input facts must be supplied by the existing designated evidence owners.
No network, DB, SQL, capture, configuration or action calls.
"""
import datetime as dt
import hashlib
import uuid
import json
from collections import Counter

RUN = "93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a"
EXPECTED_MD5 = "5c38b798eea9ba5872beed672842a3bc"
COUNT = 1041
DEPARTED = 1042

def fingerprint(ids):
    # s1960: distinct UUID ascending, canonical UUID text, comma separator.
    vals = [uuid.UUID(x) for x in ids]
    if len(set(vals)) != len(vals):
        raise ValueError("duplicate course ID")
    return hashlib.md5(",".join(str(x) for x in sorted(vals)).encode()).hexdigest()

def membership(departures, mapping, approved_ids, post_ids):
    # Mapping is the PRE-application result, from the approved source/country,
    # not today's active-only target helper (retired courses no longer match).
    # The per-key cardinality is explicit, including unmatched keys.
    if len(departures) != len(set(departures)) or set(mapping) != set(departures):
        return "FAIL", None
    try:
        expected = {str(uuid.UUID(x)) for x in approved_ids}
        actual = {str(uuid.UUID(x)) for x in post_ids}
        if len(expected) != len(approved_ids) or len(actual) != len(post_ids):
            return "FAIL", None
        if any(not isinstance(v, list) or len(v) != len(set(v)) for v in mapping.values()):
            return "FAIL", None
        by_key = {k: {str(uuid.UUID(x)) for x in v} for k,v in mapping.items()}
        if any(len(by_key[k]) != len(mapping[k]) for k in by_key):
            return "FAIL", None
        all_targets = set().union(*by_key.values()) if by_key else set()
        if all_targets != expected or actual != expected:
            return "FAIL", None
        multiplicity = Counter(x for group in by_key.values() for x in group)
        return "PASS", {"unmatched": [k for k,v in by_key.items() if not v],
                        "multiple_matches": [k for k,v in by_key.items() if len(v)>1],
                        "shared_target_count": sum(n>1 for n in multiplicity.values())}
    except (ValueError, TypeError, AttributeError):
        return "FAIL", None

def aware(s):
    if not s: return None
    try:
        t = dt.datetime.fromisoformat(s)
        return t if t.utcoffset() is not None else None
    except (ValueError, TypeError): return None

def zero_cycles(cycles, applied):
    if not applied or not cycles: return "PENDING"
    windows = []
    for c in cycles:
        start,end = aware(c.get("start")),aware(c.get("end"))
        if not start or not end or end <= start or start < applied:
            return "PENDING" # pre-apply or unbounded is not a qualifying cycle
        if c.get("complete") is not True or not c.get("ref"):
            return "PENDING"
        values = [c.get(x) for x in ("captures","reader_jobs","spend")]
        if None in values: return "PENDING"
        if any(type(v) not in (int,float) or v < 0 or v != v for v in values):
            return "FAIL"
        if any(v != 0 for v in values): return "FAIL"
        windows.append((start,end))
    windows.sort()
    if len(windows)<2 or any(x[1]>y[0] for x,y in zip(windows,windows[1:])):
        return "PENDING"
    return "PASS"

def check(f, expected_md5=EXPECTED_MD5):
    # Only an explicit owner evidence verdict with a reference can pass R2/R3/R5.
    def proven(name, qa=False):
        e=f.get(name,{})
        if e.get("status")=="FAIL" or (qa and e.get("qa_status")=="FAIL"):
            return "FAIL"
        if e.get("status")=="PASS" and e.get("ref") and (not qa or
           (e.get("qa_status")=="PASS" and e.get("qa_ref"))):
            return "PASS"
        return "PENDING"
    receipt=f.get("receipt",{})
    ids=f.get("retired_ids")
    applied=aware(receipt.get("applied_at"))
    r1="PENDING"
    if receipt.get("run") and receipt["run"]!=RUN: r1="FAIL"
    if receipt.get("status") in ("held","failed","approved","processing"): r1="PENDING" if r1!="FAIL" else r1
    if receipt.get("status")=="applied" and r1!="FAIL":
        if receipt.get("target_md5") not in (None,expected_md5) or receipt.get("count") not in (None,COUNT) or receipt.get("reactivated") not in (None,0) or receipt.get("retired_course_status_count") not in (None,COUNT) or receipt.get("retired_registration_status_count") not in (None,COUNT) or receipt.get("open_approval") is True:
            r1="FAIL"
        elif ids is not None:
            try:
                digest=fingerprint(ids)
                if len(ids)!=COUNT or digest!=expected_md5: r1="FAIL"
                elif (receipt.get("run")==RUN and receipt.get("target_md5")==expected_md5 and
                      receipt.get("count")==COUNT and receipt.get("reactivated")==0 and
                      applied and receipt.get("audit_ref") and receipt.get("attempts",0)>0 and
                      receipt.get("retired_course_status_count")==COUNT and
                      receipt.get("retired_registration_status_count")==COUNT and
                      receipt.get("open_approval") is False):
                    r1="PASS"
            except (ValueError,TypeError,AttributeError): r1="FAIL"
    scope=f.get("scope",{})
    scope_ok=scope.get("before")==12065 and scope.get("after")==11630 and bool(scope.get("ref"))
    r4="PASS" if scope_ok and scope.get("open_retired_queue")==0 and scope.get("queue_ref") else "PENDING"
    if scope.get("open_retired_queue") not in (None,0): r4="FAIL"
    r7="PASS" if scope_ok and scope.get("priority_before")==4875 and scope.get("priority_after")==4865 else "PENDING"
    r6=proven("r6")
    if f.get("r6",{}).get("reviewed")!=11 and r6=="PASS": r6="PENDING"
    statuses={"R1":r1,"R2":proven("r2",qa=True),"R3":proven("r3"),"R4":r4,
              "R5":proven("r5"),"R6":r6,"R7":r7,
              "R8":zero_cycles(f.get("cycles"),applied)}
    accepted=all(v=="PASS" for v in statuses.values())
    # Oracle always reports eligibility only. Never creates branch or confers authority.
    gate="ELIGIBLE_FOR_COORD_REVIEW" if accepted else "HOLD"
    return {"checks":statuses,"gate":gate,
            "explicit_coord_clearance_recorded":bool(f.get("coord_clearance_ref"))}

if __name__=="__main__":
    import sys
    data=json.load(open(sys.argv[1]))
    print(json.dumps(check(data),indent=2))
```

### test_slot5_release_gate.py
```python
import copy
import unittest
import uuid
from slot5_release_gate import *

IDS=[str(uuid.UUID(int=x+1)) for x in range(COUNT)]
DIGEST=fingerprint(IDS)
def fact():
    return {
        "receipt":{"run":RUN,"status":"applied","target_md5":DIGEST,"count":COUNT,
                   "reactivated":0,"applied_at":"2026-12-15T18:00:00+11:00",
                   "audit_ref":"synthetic-audit","attempts":1,"retired_course_status_count":COUNT,
                   "retired_registration_status_count":COUNT,"open_approval":False},
        "retired_ids":IDS[:],
        "scope":{"before":12065,"after":11630,"priority_before":4875,"priority_after":4865,
                 "ref":"synthetic-scope","open_retired_queue":0,"queue_ref":"synthetic-queue"},
        "r2":{"status":"PASS","ref":"synthetic-consumer","qa_status":"PASS","qa_ref":"synthetic-qa"},
        "r3":{"status":"PASS","ref":"synthetic-search"},
        "r5":{"status":"PASS","ref":"synthetic-history"},
        "r6":{"status":"PASS","ref":"synthetic-review","reviewed":11},
        "cycles":[{"start":f"2026-12-15T{h}:00:00+11:00","end":f"2026-12-15T{h+1}:00:00+11:00",
                   "complete":True,"ref":f"synthetic-{h}","captures":0,"reader_jobs":0,"spend":0} for h in (18,19)]
    }

class TestGate(unittest.TestCase):
    def test_actual_screen_only(self):
        self.assertEqual(check({"scope":{"before":12065,"after":11630,"priority_before":4875,"priority_after":4865,"ref":"record"}})["checks"],{
            "R1":"PENDING","R2":"PENDING","R3":"PENDING","R4":"PENDING","R5":"PENDING","R6":"PENDING","R7":"PASS","R8":"PENDING"})
    def test_full_synthetic_eligible_not_clearance(self):
        r=check(fact(),DIGEST)
        self.assertEqual(r["gate"],"ELIGIBLE_FOR_COORD_REVIEW")
        self.assertFalse(r["explicit_coord_clearance_recorded"])
    def test_wrong_run(self):
        f=fact();f["receipt"]["run"]="802d8928";self.assertEqual(check(f,DIGEST)["checks"]["R1"],"FAIL")
    def test_same_count_different_members(self):
        f=fact();f["retired_ids"][0]=str(uuid.UUID(int=909090));self.assertEqual(check(f,DIGEST)["checks"]["R1"],"FAIL")
    def test_duplicate_uuid(self):
        f=fact();f["retired_ids"][0]=f["retired_ids"][1];self.assertEqual(check(f,DIGEST)["checks"]["R1"],"FAIL")
    def test_order_independent(self):
        self.assertEqual(fingerprint(IDS[::-1]),DIGEST)
    def test_no_approval_or_audit_receipt(self):
        for k in ("audit_ref","applied_at","target_md5","attempts","open_approval"):
            f=fact();del f["receipt"][k];self.assertEqual(check(f,DIGEST)["checks"]["R1"],"PENDING")
    def test_registration_not_retired(self):
        f=fact();f["receipt"]["retired_registration_status_count"]=1040;self.assertEqual(check(f,DIGEST)["checks"]["R1"],"FAIL")
    def test_open_approval_blocks(self):
        f=fact();f["receipt"]["open_approval"]=True;self.assertEqual(check(f,DIGEST)["checks"]["R1"],"FAIL")
    def test_qa_missing(self):
        f=fact();del f["r2"]["qa_ref"];self.assertEqual(check(f,DIGEST)["checks"]["R2"],"PENDING")
    def test_qa_failure(self):
        f=fact();f["r2"]["qa_status"]="FAIL";self.assertEqual(check(f,DIGEST)["checks"]["R2"],"FAIL")
    def test_scope_only_no_queue(self):
        f=fact();del f["scope"]["queue_ref"];self.assertEqual(check(f,DIGEST)["checks"]["R4"],"PENDING")
    def test_queue_still_open(self):
        f=fact();f["scope"]["open_retired_queue"]=1;self.assertEqual(check(f,DIGEST)["checks"]["R4"],"FAIL")
    def test_provider_review_not_closure(self):
        f=fact();f["r6"]["reviewed"]=10;self.assertEqual(check(f,DIGEST)["checks"]["R6"],"PENDING")
    def test_unknown_zero_not_zero(self):
        f=fact();f["cycles"][1]["spend"]=None;self.assertEqual(check(f,DIGEST)["checks"]["R8"],"PENDING")
    def test_post_apply_window(self):
        f=fact();f["receipt"]["applied_at"]="2026-12-15T18:01:00+11:00";self.assertEqual(check(f,DIGEST)["checks"]["R8"],"PENDING")
    def test_single_window(self):
        f=fact();f["cycles"].pop();self.assertEqual(check(f,DIGEST)["checks"]["R8"],"PENDING")
    def test_duplicate_window(self):
        f=fact();f["cycles"][1]=f["cycles"][0];self.assertEqual(check(f,DIGEST)["checks"]["R8"],"PENDING")
    def test_nonzero_reader_job(self):
        f=fact();f["cycles"][1]["reader_jobs"]=1;self.assertEqual(check(f,DIGEST)["checks"]["R8"],"FAIL")
    def test_no_owner_ref(self):
        f=fact();del f["r5"]["ref"];self.assertEqual(check(f,DIGEST)["checks"]["R5"],"PENDING")
    def test_membership_explicit_unmatched(self):
        status,d=membership(["A","B","C"],{"A":[IDS[0]],"B":[IDS[1]],"C":[]},IDS[:2],IDS[:2])
        self.assertEqual(status,"PASS");self.assertEqual(d["unmatched"],["C"])
    def test_count_delta_does_not_prove_unmatched(self):
        status,d=membership(["A","B","C"],{"A":[IDS[0]],"B":[IDS[1]],"C":[IDS[1]]},IDS[:2],IDS[:2])
        self.assertEqual(status,"PASS");self.assertEqual(d["unmatched"],[]);self.assertEqual(d["shared_target_count"],1)
    def test_rejected_missing_departure(self):
        self.assertEqual(membership(["A","B"],{"A":[IDS[0]]},IDS[:1],IDS[:1])[0],"FAIL")
    def test_post_active_helper_empty_not_match(self):
        self.assertEqual(membership(["A"],{"A":[]},IDS[:1],IDS[:1])[0],"FAIL")

if __name__=="__main__": unittest.main(verbosity=2)
```

### slot5-1805-screen-facts.json
```json
{"scope":{"before":12065,"after":11630,"priority_before":4875,"priority_after":4865,"ref":"COORD-S1 18:03 signed coverage report, Admin main 104185a1eb1f0943bf6a5c16446ab7cd5c46dc39"}}
```

Next: check merged owner receipt, target membership/audit, R1–R8 and exact clearance/base. Do not open branch or edit Pilot, s1960, UI or any production object while gate is held. Retain existing generic lifecycle proposal; no new country-specific code or scheduler.



## 15 Dec 2026 19:43 AEDT — v7.4.1 direct continuation: R8 no-dispatch proof and productive control

**Scope:** update the existing offline acceptance oracle only, not a Pilot implementation, new requirement or repeated intake/retirement investigation. Slot 5 remains held. Frozen architecture #2598, Pilot main `c0267ba15d0729b2eb13433c994371510561968b`, [S2-L1 minimal repro](../../s2-l1/2026-12-15/RETIRED-COURSE-LINK-SEARCH-REPRO.md) (blob `4e4baf8adb4966127bb2edfa73313d413a9e4e27`), QA 19:25 and S1-Build 19:35.

**Material new evidence:** of 435 university departures, 292 had queued search and 2 sent in the pre-retirement 09:50 snapshot. This is historical exposure, not current dispatch or spend; other 606 not measured by that cohort. R8 first closed hour reported zero paid usage but retired-key reader-job evidence unknown, search disabled. Zero global spend and a 19:59/20:00 clock passing cannot evidence exclusion under eligible work.

**Additional consumer-side boundary, not a duplicate of S2-L1's picker diagnosis:** [actual coverage-sweep link_search caller at main](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/supabase/functions/coverage-sweep/index.ts#L1690-L1736) takes RPC results into an asynchronous pool. It has both grouped and per-item paid branches. The grouped branch can reuse prior results without a paid call, or charge via useFcWhy and call fcx.search tagged by a provider; the ungrouped branch tags a course ID. Neither visible branch revalidates course active status after selection. Static baseline picker joins catalogue.courses and locks the search row, not the course. A picker-only exclusion is necessary but does not by itself prove a pick → retirement → invocation race or an already-sent grouped item cannot commit a stale result. Effective gate/record function signatures and any existing fence need verification by the owner; no actual post-retirement invocation is claimed. Do not re-enable search or add a queue, state, new caller or settings to demonstrate it.

**Additional acceptance fixture for owner (disposable, not executed against production):** sequential timeline: course selected active by picker; course retires before worker invocation; other active sibling in same group stays eligible; cached answer or paid grouped/ungrouped result must not produce a mutation for retired member or a paid call solely for it; an already-started legitimate request is distinguished from new dispatch, with per-member receipt/fence outcome recorded. Recheck bounded/pre-limit eligibility (baseline gate is in WHERE before limit), existing writer fence, no duplicate spend or gain; later verified reactivation may resume through normal route. S1-Build/COORD to name owning reservation with S3-Build-Links: no slot-5 assumption or expansion.

**Oracle correction (local, not live):** existing `zero_cycles` omitted link dispatch and productive controls, so all-zero idle/mock windows could be mistaken for an acceptance pass. Preserve earlier 24 tests and insert the following replacement/guard around the per-window validation:

```python
values = [c.get(x) for x in ("captures", "reader_jobs", "spend", "link_dispatches")]
if None in values: return "PENDING"
if any(type(v) not in (int,float) or v < 0 or v != v for v in values): return "FAIL"
if any(v != 0 for v in values): return "FAIL"
if not c.get("eligible_control_ref") or not c.get("link_route_proof_ref"):
    return "PENDING"
```

`link_dispatches` means actual retired-key dispatch, distinct from bill, captured pages, canonical writes or a historical queued row; grouped ledger attribution requires membership evidence, not just provider tag. Proof references must be current, scoped owner evidence, not arbitrary text or a scheduled time. Keep zero observed with route off separate from zero with verified exclusion and productive active control. The oracle remains an acceptance aid; COORD and independent QA decide from actual evidence. If route remains disabled, retain hold/containment and route exact alternative fixture evidence for their decision.

| New synthetic case | Actual result |
|---|---|
| Missing retired-key link dispatch telemetry | PENDING (PASS assertion) |
| One retired-key dispatch, zero paid spend | FAIL (PASS assertion) |
| No productive eligible sibling reference | PENDING (PASS assertion) |
| Route off, no exclusion reference | PENDING (PASS assertion) |
| Split control references across two windows | PENDING (PASS assertion) |

**Executed:** `python -m unittest -v test_slot5_release_gate` — 29/29 local disposable checks pass, 0 failures; previous 24 retained. Oracle MD5 `a34a783f850f856107e81d3c6f4063df`, test MD5 `8640d77a1595ace27fa0cb2e3c0ac51a`, log MD5 `9d310338117a80ef5b647f158e6a6897`. No SQL, real API call, production code, Pilot branch, paid call or deployment. No verified data gain. Original UI schedule/history proof remains valid as a static boundary map only. R2 independent paired outputs and R5 sample still BLOCKED; R8 current dispatch/reader evidence unknown and productive second hour not yet closed. No setting change, no route activation.

**Next:** COORD-S1 assign the lifecycle/dispatch gate owner without duplicating Links or s1960; S1-Build provide existing current inactive queued/sent count, paired consumer/retention evidence and post-apply keyed job/dispatch/spend/active-control outcomes in part 2b-2 (latest integrator 21:30), using authorised evidence only. QA remains independent. Slot 5 migration reservation 20261217170700 must be rechecked against actual integration head/explicit release.
