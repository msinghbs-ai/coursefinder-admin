# Slot 5 — source-specific lifecycle fixture and interface refinement

PC-V74-PARALLEL-01 · S3-Build-Registers · 15 Dec 2026 · records and offline tests only. No Pilot branch or edit.

## Inputs pinned at this wake

- [S1-Build Nov/Dec counts-only fixture](https://github.com/msinghbs-ai/coursefinder-admin/blob/5cd8ae59dd90e2c0268edb6f20ba7e7c597601ac/docs/platform/globaled-pim/v7.3/evidence/s1build/fixtures/layer1-register-nov-held-dec-pending.json), blob `333346fdb14750b5204f0f65cedbaabc6c428c10`, local md5 `cf8911fe7f44d6187ccc6b12078085be`. It is **not** the full archived edition nor membership proof.
- [Pinned worker source](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d/supabase/functions/layer1-operations-scheduled/index.ts), blob `9b2d8736a504d239853e620e630d1d819d96c540`, actual current Pilot main; baseline schema was read as static repository text, not executed or claimed live.
- [COORD-S1 17:04](https://github.com/msinghbs-ai/coursefinder-admin/blob/5cd8ae59dd90e2c0268edb6f20ba7e7c597601ac/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) and [S2-L1 17:09](https://github.com/msinghbs-ai/coursefinder-admin/blob/5cd8ae59dd90e2c0268edb6f20ba7e7c597601ac/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S2-L1-TO-SS-PROGRAMME-CONTROL.md): 17:03 retirement not applied; S2-L1 owns 435 scoped readbacks. No independently authorised live action by this lane.

## Evidence reconciliation

| Run/edition | Register total (new + changed + unchanged) | Departed | To retire | State |
|---|---:|---:|---:|---|
| November held `802d8928` | 25,199 (317 + 636 + 24,246) | 701 | 701 | Held, superseded, cannot be approved after s1960 |
| Three failed November retries | not supplied | 701 each | unknown | Same departure-set checksum as November held; no extra edition or plan count asserted |
| December `93dd62bd`, 1 Dec edition | 24,917 (59 + 2,124 + 22,734) | 1,042 | 1,041 | Run completed, departures held, not applied |

November and December exceed respective automatic thresholds 504 and 499. November repeated checksum `fddb03353f9a213aa30042692a0b8866`; December departed checksum `3844fe1554aa6b1a3eca1c97a02cf0e3`; target **course UUID** checksum `5c38b798eea9ba5872beed672842a3bc` is a different domain, not directly comparable. S2-L1 16:32 attributes one unmatched active-course key. The arithmetic delta is **1**, exact registration key, target match cardinality, protection and lineage unknown without the membership export. Do not equate 1,041 planned with retired or 435 with the full cohort. Request redacted stable key (or keyed digest), source/edition, match cardinality, current lifecycle and reason for the unmatched key, plus an exact set correspondence/count for all 1,042 to 1,041. S1-Build retains export route; S2-L1 checker requires receipt and consumer exclusions, evidence counts and no unexpected rows in its exact 435 subset; partition full export by expected cohort before invoking it. No synthetic result is acceptance.

## Minimal compatible interface refinement (proposal, no code change)

1. First failed transition in the current worker: it validates package metadata names but hashes only course CSV bytes; required archive content and edition order are not propagated. The binary `Boolean(beforeAccepted && result.source_hash && beforeAccepted !== result.source_hash)` also presents a missing accepted hash as unchanged, not first observation. This is direct static evidence, not proof of live incidence.
2. Use source-configured manifest with source ID, authoritative edition ID/order, checked metadata timestamp, required parts and verified parts/digests, completeness/variance decision and prior accepted revision. Separate metadata check receipt (never changes accepted digest or last loaded timestamp) from content-qualified receipt. Preserve legacy non-register routes and nonce/service-role access. Same edition changed hash → conflict; older → stale; incomplete, unknown edition/order or mismatching identity → held; first qualified complete observation → review baseline, never unchanged; unchanged digest → no duplicate plan; new complete qualified edition → proposal only. Do not infer edition from fetch date. No automatic acceptance.
3. Existing `svc_layer1_record_validation` and `svc_layer1_schedule_complete` need explicit result state/reason instead of conflating metadata confirmation with content/load. Current baseline schedules from verification cadence and stores a binary changed/unchanged outcome. Extend compatibly (existing callers/defaults intact) only after precise live definition/caller review by integrator. Effective next check and next load are separate from displayed policy date; no new cron, setting, UI code or paid operation. Source-configured daily metadata strategy remains proposal; no hard-coded country or operational interval.
4. Source-scoped compare-and-set of accepted revision, complete incoming manifest and existing approval/processing guard before any proposal. Avoid duplicate creation with stable (source, edition, digest) identity. Plan targets recomputed against retained active registration/canonical state, not old held delta; historical plan remains auditable and approval never transfers. If the required shared plan function is outside the released claim or caller contract, return a contract to S1-Build rather than edit it. Keep s1960 untouched. Preserve G1/G2/G3/G4 and protected controls.
5. Read-only UI proposal: show server-supplied last check, last load, effective next check/load and reason; show existing departures exactly as before. No UI implementation until approved mockup plus separate named authority.

## Local checks

Existing reduced lifecycle oracle rerun: 15/15 PASS. New metadata-bound test suite: **16/16 PASS** (no failures/skips), md5 `a9d91d8edcf02dc496432a5997ef248a`; tests use supplied real counts/digests and explicitly synthetic manifest IDs/memberships, and inspect pinned worker text. This is a specification oracle only, not a Pilot test, actual stored archive rehearsal or R1–R8. Reproduce by placing the supplied fixture as `nov-dec-counts.json`, pinned worker as `scheduler-readonly.ts` and the code below as `test_register_metadata.py` in disposable scratch, then `python3 -I test_register_metadata.py`.

```python
"""Offline specification checks anchored in S1-Build's redacted fixture.
No production calls. Synthetic manifests/keys test contract, not Pilot code.
"""
import json, unittest
from pathlib import Path
from datetime import datetime, timedelta
from dataclasses import dataclass, replace

DATA=json.loads(Path(__file__).with_name("nov-dec-counts.json").read_text())
DEC,NOV,*RETRIES=DATA["plans"]
WORKER=Path(__file__).with_name("scheduler-readonly.ts").read_text()

@dataclass(frozen=True)
class Manifest:
    source: str
    edition: int
    digest: str
    required: frozenset
    verified: frozenset
    qualified: bool
    members: frozenset

def transition(accepted, observed, pending=None, outstanding=False):
    if observed.source != accepted.source: return "source_mismatch"
    if not observed.qualified or not observed.digest or not observed.members or not observed.required or not observed.required <= observed.verified:
        return "partial"
    if observed.edition < accepted.edition: return "stale"
    if observed.edition == accepted.edition:
        return "unchanged" if observed.digest == accepted.digest else "edition_conflict"
    if observed.digest == accepted.digest: return "unchanged_content"
    if outstanding: return "in_flight_hold"
    if pending and (pending.source,pending.edition,pending.digest)==(observed.source,observed.edition,observed.digest):
        return "duplicate_plan"
    return "proposal_only"

PARTS=frozenset({"providers","courses","locations","course_locations"})
M=Manifest("source-A",1,"hash-nov",PARTS,PARTS,True,frozenset({"A","B","C"}))
N=replace(M,edition=2,digest="hash-dec",members=frozenset({"A","B","D"}))

def reconcile(departed, targets, matches, receipt=False):
    if not receipt: return "pending_application"
    # All identities must be supplied; counts or hashes alone cannot explain the delta.
    if any(v is None for v in (departed,targets,matches)): return "unknown_membership"
    if targets != {matches[k] for k in departed if k in matches}: return "target_mismatch"
    return {k for k in departed if k not in matches}

class Tests(unittest.TestCase):
    def test_counts_of_both_editions(self):
        for p in (DEC,NOV):
            self.assertEqual(p["register_total"],sum(p[k] for k in ("new","changed","unchanged")))
    def test_retry_membership_digest_not_new_edition(self):
        for r in RETRIES:
            self.assertEqual((r["run_status"],r["departed"],r["departed_keys_md5"]),("failed",701,NOV["departed_keys_md5"]))
    def test_december_is_not_applied(self):
        self.assertEqual((DEC["departures_status"],DEC["departed"],DEC["to_retire"]),("held",1042,1041))
        self.assertEqual(reconcile(None,None,None),"pending_application")
    def test_approval_required_over_automatic_cap(self):
        for p in (NOV,DEC):
            self.assertGreater(p["to_retire"],p["automatic_limit"])
    def test_hashes_distinct_not_membership_delta(self):
        self.assertNotEqual(DEC["departed_keys_md5"],NOV["departed_keys_md5"])
        self.assertEqual(reconcile(None,None,None,True),"unknown_membership")
    def test_same_bytes_no_new_plan(self):
        self.assertEqual(transition(M,M),"unchanged")
        self.assertEqual(transition(M,replace(M,edition=2)),"unchanged_content")
    def test_partial_archive_even_if_metadata_names_all_parts(self):
        self.assertEqual(transition(M,replace(N,verified=PARTS-{"locations"})),"partial")
    def test_complete_but_unqualified(self):
        self.assertEqual(transition(M,replace(N,qualified=False)),"partial")
    def test_same_edition_changed_hash(self):
        self.assertEqual(transition(M,replace(M,digest="other")),"edition_conflict")
    def test_older_edition(self):
        self.assertEqual(transition(N,M),"stale")
    def test_different_source(self):
        self.assertEqual(transition(M,replace(N,source="source-B")),"source_mismatch")
    def test_one_proposal_only_then_duplicate(self):
        self.assertEqual(transition(M,N),"proposal_only")
        self.assertEqual(transition(M,N,pending=N),"duplicate_plan")
    def test_processing_approved_fence(self):
        self.assertEqual(transition(M,N,outstanding=True),"in_flight_hold")
    def test_exact_key_partition_synthetic(self):
        self.assertEqual(reconcile({"A","B"},{"uuid-A"},{"A":"uuid-A"},True),{"B"})
        self.assertEqual(reconcile({"A","B"},{"wrong"},{"A":"uuid-A"},True),"target_mismatch")
    def test_existing_worker_gap_first_hash_and_archive(self):
        self.assertIn('Boolean(beforeAccepted&&result.source_hash&&beforeAccepted!==result.source_hash)',WORKER)
        self.assertIn('course=archiveCourse(unzipSync(bytes))',WORKER)
        self.assertIn('hash=await sha(course.bytes)',WORKER)
    def test_cadences_independent_synthetic(self):
        last=datetime(2026,12,2,6,35)
        self.assertEqual(last+timedelta(days=30),datetime(2027,1,1,6,35))
        self.assertEqual(last+timedelta(days=1),datetime(2026,12,3,6,35))

if __name__=="__main__": unittest.main(verbosity=2)
```

Next: obtain exact key correspondence and post-action R1–R8 via existing owners, then verify clearance and actual base again before any Pilot branch. No gain, release, production change or admission asserted.
