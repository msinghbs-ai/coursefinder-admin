# Slot 5 — existing register scheduling, status and lifecycle boundary map

PC-V74-PARALLEL-01 · S3-Build-Registers · 15 Dec 2026 · **offline design and fixtures only**. No Pilot edit, branch, SQL, deployment, live refresh, production or UI change.

## Verified repository anchors and limits

- Pilot main inspected at `c0267ba15d0729b2eb13433c994371510561968b` (s1961). Exact source blobs: [scheduled worker](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/supabase/functions/layer1-operations-scheduled/index.ts) `9b2d8736a504d239853e620e630d1d819d96c540`; [manual control](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/supabase/functions/layer1-operations-control/index.ts), fetched at same main; [register view](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/ui-v1/Layer1RegisterView.jsx) `15a5669fefcd236c828d613dad7a98f1adcc47a6`.
- Static [baseline schema at last verified main](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d/supabase/live-capture/baseline/schema.sql), blob `7a11b6c86a84f1e9f98a5614186813a406647749`, local MD5 `40cf02f4e8f5a6c2cb53bf351c55eccc`. It is repository text, NOT a live definition or an executed migration.
- Targeted current-main forward inspection: 20261119085100 health/CA cleanup, 20261119085200 destination sources, 20261126023000 AER source acquisition, 20261130091500 paused jobs, 20261202050000 L1 GDAM, 20261213118000 gap register, 20261215170000 s1907. None of those seven re-declare the named scheduler/read/validation/complete functions when checking CREATE FUNCTION declarations; s1907 is a separate existing rollup lane. s1961 changes the retirement/search refresh path, not this scope. Comprehensive forward override scan remains **not certified**: lazy clone content grep failed certificate validation, no bypass. Recheck exact effective definitions with integrator after clearance, including other migrations and any dynamic function rewrites. No SQL call to determine definitions.
- Programme Control 19:12 asks full-stack map, COORD-S1 19:04 explicitly holds slot 5. Prior records #2548 merged; fixtures on earlier wakes cover manifest completeness, exact target membership and release gate, without rerunning those tests as new work.

## Read and write route map (existing implementation)

| Boundary | Current input/output / constraints | Compatible slot-5 design, not authorised implementation |
|---|---|---|
| policy ownership | `pipeline.refresh_policies`: id UUID, layer NOT NULL 1–4, source_id nullable UUID but bounded target required, enabled & hash_sensitive bool NOT NULL, freshness_class bounded enum, cadence_interval nullable interval, next_due_at nullable timestamptz, updated_at NOT NULL. Policy schedule only for enabled non-event-driven timed row. | Preserve policy identity, avoid duplicate scoped rows; absent policy differs from disabled or missing cadence. Read null rather than substitute ingestion date. Do not add a cron or another policy store. |
| source operation | `pipeline.layer1_source_operations`: source_id UUID NOT NULL, active/paused/auto_ingest bool NOT NULL, verification_cadence_days NOT NULL 1–365, ingestion_cadence_days nullable 1–365, next_verification_at/next_ingestion_at/last_verified_at nullable timestamptz, hashes and counts nullable, counts nonnegative, verification_status and variance_decision constrained, consecutive_failures nonnegative. | Distinguish metadata check, verified content, accepted load, policy due, legacy verification due, outstanding request, and last failure. Never treat a null hash as unchanged or a nullable timestamp as a fabricated date. |
| browser read | `admin_read(p_operation:text,p_args:jsonb)` operation layer1_operations → `security.admin_layer1_operations_read(p_args jsonb default {}) RETURNS jsonb`; auth rank ≥3, JSON sources[], left join L1 policy, schedule_enabled, cadence_interval, schedule_next_due_at, next_verification_at, next_ingestion_at, auto_ingest, last_schedule_status/error, latest_run, source_health. | Additive projection only after owner approves exact field names; existing keys must remain; schedule authority inferred via explicit policy presence (left joined enabled non-null; confirm one policy). Project state/reason separately from due times. No new RPC or UI edit proposed at this gate. |
| governed schedule edit | `public.admin_layer1_schedule(uuid,text,text) RETURNS jsonb`: daily/weekly/monthly/quarterly/yearly/manual, rank ≥4; policy branch reason ≥5, rank ≥6 for manual, `scheduler_policy_edit_v1_browser_bridge(policy_id, expected_updated_at, cadence_days, next_due_at, enabled, reason)`, preserves policy enabled; legacy path rank ≥6 reason ≥4, changes verification cadence, next verification, automatic ingest. Returns ok, schedule, after fields; audits admin_control_events and policy action. | Reuse concurrency check, rank gates and audit. Do not silently write verification cadence when a policy exists. A manual policy can still check but auto-ingestion off; disabled policy is not manual. No schedule mutation at all in this wake. |
| governed on-demand | `admin_layer1_policy_run_v1(uuid,text) RETURNS jsonb` rank ≥4 → existing policy run-now bridge; no policy requires Platform Admin Run now; existing duplicate/audit logic. | Preserve action, reason, role, status and existing-active outcome; on-demand does not alter schedule; no run invoked. |
| policy tick | `security.refresh_scheduler_tick_impl(p_now timestamptz default now(),p_limit int default 100) RETURNS jsonb`; bounded due selection lock, dedup against queued/running target, queues refresh request, advances policy date for due rows even if duplicate prevented insertion. | Do not duplicate or change cross-layer shared scheduler here. Separate scheduling date advancement from actual attempt status; show already-active with actual request ID. Owner to verify scheduling ownership and handover before any change. |
| legacy check tick | `security.layer1_regulatory_scheduler_tick_impl(p_now timestamptz,p_limit int,p_dispatch bool) RETURNS jsonb`; stale running request recovery at 30 minutes; active/unpaused due verification; queued/running guard, source row lock, nonce dispatch. Baseline due query does not exclude L1 policy rows. | **Potential dual ownership** with policy tick, not proven live. Confirm actual effective body and single route per source. Prefer existing locks, source ID and one existing request. Paused/disabled and null-due semantics remain distinct. |
| dispatch context | `public.svc_layer1_scheduled_context(uuid) RETURNS jsonb` running request only; refresh_request_id, source_id, status, reason, trigger, dispatched_at, source metadata, source profile. `refresh_requests.status` enum queued/running/completed/cancelled/blocked/failed; nonce consumption on worker before context. | Use existing request UUID as attempt identity, no new nonce path. Read actual state; a scheduler booking/date ≠ dispatch/finish. Preserve manual and legacy readers. |
| verification | `public.svc_layer1_record_validation(uuid,boolean,bigint,text,text default null) RETURNS jsonb`; locks source, validates count, calculates variance, updates last_verified, last_source_hash coalesced, next_verification from cadence, failure counter; status returned along with count, variance and due. Manual and scheduled workers both call it. | No breaking signature/type change. First observation/metadata-only/partial/unknown is not unchanged, keep accepted digest untouched; shared validation contract, avoid a fork for manual. Check status/variance, qualified receipt and exact source identity before proposing any ingestion. |
| completion & ingest | `svc_layer1_schedule_complete(uuid,boolean,boolean,text default null) RETURNS jsonb` running-only receipt, writes completed/failed, last_schedule_status changed/unchanged/failed and failure count. `security.layer1_auto_ingest_tick_v1() RETURNS jsonb` active/unpaused auto_ingest, changed hash, passed/warning verification within date, pass variance, no open run, no failed automatic same-hash retry; delegates existing queue. | Keep existing gates, serialisation and same-hash retry hold; distinguish first qualified observation from replay; complete attempt by same ID once, conflict if different terminal status. No auto-apply authority added. |
| UI and downstream | `Layer1RegisterView.jsx` readLayer1 → admin_read; scheduleDays parses policy interval or verification cadence, scheduleOf labels auto_ingest false manual, healthOfOne checks active run/paused/error before due; due/display fallback is schedule_next_due_at OR next_ingestion_at; rank-bound schedule/run controls use existing governed RPCs. Downstream work must use actual ingested registration lifecycle, not UI schedule. | Interface proposal only: separate Scheduled check (authority, due/status), Verification (actual timestamp/result), Ingestion (last accepted/next possible; null means unknown/not scheduled), Current request/error. Existing schedule control untouched. Mockup gate + separate named approval needed before any UI changes. Preserve R1–R8 and s1960. |

## First divergence and bounded verification

1. Exact source UI uses fallback `schedule_next_due_at||next_ingestion_at` for next run, not the legacy scheduler's `next_verification_at`. For a synthetic no-policy source with verification 1 Jan, ingestion 9 Dec, UI can imply overdue even though the legacy next check is 1 Jan; when a policy exists but due is null, UI can present ingestion date as policy date. For a real weekly-policy line, the previously reported 9 Dec display and 30-day verification are different clocks, not proof the scheduler ran or missed a particular window. Proposed read contract transparently reports policy vs legacy due, separate nullable ingestion, enabled/paused/inactive, in-flight and last terminal status.
2. Static baseline policy tick advances the due date even with a duplicate open request. The UI must not infer success from that new date; verify actual request ID and last result first. Potential dual route requires exact current definition/handover; do not edit either scheduler from this offline finding.
3. Exact worker catch calls validation-failed and completion-failed; **if both baseline procedures and both calls succeed**, both increment consecutive_failures for a single attempt. This is a potential double count, not proof of live incidence. Attempt identity is refresh_request_id; proposed idempotent projection preserves failure for one attempt, rejects conflicting terminal replay, accommodates manual validation without pretending it is scheduled completion. Confirm role/owner and live-effective definitions before proposing change. No new table/field/cron requested.
4. Valid sibling: complete qualified changed digest with fresh passed verification and pass variance, auto-ingest allowed, no in-flight or prior failed hash → proposal only. Replay digest unchanged; metadata-only not load; missing prior accepted digest review; warning/stale/null validation held; manual and failed hash require review. Existing previous accepted digest/retirement history untouched.

## Test evidence

21/21 disposable Python synthetic contract checks passed; file `test_schedule_boundary.py` MD5 `817b33351409ec0dd11e8f68f1976eca`. Executed in the local scratch workspace, not Pilot or production, no network or DB calls in tests. Source assertions target the static baseline only. This proves the proposed projection and boundary cases, not live engineering, regression pass or deployment. Verified production gain attributable to this lane: **none claimed**. Tests included below for independent replay on the local pinned baseline.

## Handover / gating

COORD-S1: explicit slot-5 release, verified base and exclusive reservation 20261217170700 after all conditions. S3-Release-QA: independent R2 and R5 sample; S1-Build: exact R8 two post-apply windows including retired-code reader jobs, plus exact membership export; no duplicate SQL/export here. S2-L1: complete key-exact 435 consumer proof in existing route. S1-Build owns shared scheduler/retirement integration and s1960 unchanged. Once all clearance is on main, re-pin exact current source, verify effective function definitions and reservation/claim, then proceed only within granted scope. Until then local fixture/interface review only. No UI implementation without mockup gate and separate named approval.


```python
"""Disposable interface contract: synthetic rows only; no Pilot or DB execution."""
from dataclasses import dataclass, replace
from datetime import datetime, timedelta, timezone
from pathlib import Path
import unittest

NOW=datetime(2026,12,15,8,15,tzinfo=timezone.utc)
PAST=NOW-timedelta(days=6)
FUTURE=NOW+timedelta(days=17)

@dataclass(frozen=True)
class Row:
    active: bool=True
    paused: bool=False
    schedule_enabled: bool|None=True  # NULL from LEFT JOIN means no policy
    cadence_interval_days: int|None=7
    schedule_next_due_at: datetime|None=PAST
    next_verification_at: datetime|None=FUTURE
    next_ingestion_at: datetime|None=None
    auto_ingest: bool=True
    verification_status: str="passed"
    variance_decision: str="pass"
    open_request: bool=False
    open_ingestion: bool=False

def projection(r):
    # Proposed read-only interface, not scheduler implementation.
    policy = r.schedule_enabled is not None
    due = r.schedule_next_due_at if policy else r.next_verification_at
    source = "policy" if policy else "legacy_verification"
    blocked = ("inactive" if not r.active else "paused" if r.paused else
               "policy_disabled" if policy and not r.schedule_enabled else
               "unset" if due is None or policy and r.cadence_interval_days is None else
               "in_flight" if r.open_request else None)
    return source, due, blocked or ("due" if due<=NOW else "not_due"), r.next_ingestion_at

def outcome(r, accepted, incoming, qualified, already_failed=False):
    if not r.active or r.paused: return "held"
    if not qualified or not incoming: return "check_only"
    if accepted is None: return "first_observation_review"
    if incoming==accepted: return "unchanged"
    if (r.verification_status!="passed" or r.variance_decision!="pass" or
        r.next_verification_at is None or r.next_verification_at<=NOW): return "held"
    if not r.auto_ingest: return "manual_review"
    if r.open_ingestion: return "existing_active"
    if already_failed: return "failed_hash_review"
    return "proposal_only"

def complete_attempt(events, attempt_id, result):
    """Proposed receipt projection: idempotent by refresh_request_id, no mutation."""
    if attempt_id in events:
        return events, "replay" if events[attempt_id]==result else "conflict"
    return {**events,attempt_id:result},"recorded"

class Boundary(unittest.TestCase):
    def test_weekly_policy_not_30_day_verification(self):
        self.assertEqual(projection(Row())[:3],("policy",PAST,"due"))
    def test_no_policy_uses_verification_not_ingestion(self):
        self.assertEqual(projection(replace(Row(),schedule_enabled=None,next_ingestion_at=PAST))[:3],("legacy_verification",FUTURE,"not_due"))
    def test_disabled_not_legacy_fallback(self):
        self.assertEqual(projection(replace(Row(),schedule_enabled=False,next_verification_at=PAST))[2],"policy_disabled")
    def test_null_policy_due_not_ingestion_fallback(self):
        self.assertEqual(projection(replace(Row(),schedule_next_due_at=None,next_ingestion_at=PAST))[2],"unset")
    def test_null_policy_cadence(self):
        self.assertEqual(projection(replace(Row(),cadence_interval_days=None))[2],"unset")
    def test_paused(self):
        self.assertEqual(projection(replace(Row(),paused=True))[2],"paused")
    def test_inactive(self):
        self.assertEqual(projection(replace(Row(),active=False))[2],"inactive")
    def test_manual_still_verifiable(self):
        self.assertEqual(projection(replace(Row(),auto_ingest=False))[2],"due")
    def test_duplicate_open(self):
        self.assertEqual(projection(replace(Row(),open_request=True))[2],"in_flight")
    def test_ingestion_separate_nullable(self):
        self.assertIsNone(projection(Row())[3])
        self.assertEqual(projection(replace(Row(),next_ingestion_at=FUTURE))[3],FUTURE)
    def test_qualified_sibling(self):
        self.assertEqual(outcome(Row(),"old","new",True),"proposal_only")
    def test_metadata_only_does_not_invent_receipt(self):
        self.assertEqual(outcome(Row(),"old","new",False),"check_only")
    def test_missing_accepted_digest(self):
        self.assertEqual(outcome(Row(),None,"new",True),"first_observation_review")
    def test_same_hash_replay(self):
        self.assertEqual(outcome(Row(),"old","old",True),"unchanged")
    def test_variance_warning(self):
        self.assertEqual(outcome(replace(Row(),verification_status="warning",variance_decision="warn"),"old","new",True),"held")
    def test_expired_or_missing_validation(self):
        for v in (PAST,None):
            self.assertEqual(outcome(replace(Row(),next_verification_at=v),"old","new",True),"held")
    def test_manual(self):
        self.assertEqual(outcome(replace(Row(),auto_ingest=False),"old","new",True),"manual_review")
    def test_duplicate_ingestion(self):
        self.assertEqual(outcome(replace(Row(),open_ingestion=True),"old","new",True),"existing_active")
    def test_failed_hash_not_retry(self):
        self.assertEqual(outcome(Row(),"old","new",True,True),"failed_hash_review")
    def test_static_baseline_advance_can_hide_open_request(self):
        # Both clauses are present in static baseline. This is a source assertion, not observed live.
        b=Path(__file__).with_name("baseline.sql").read_text()
        f=b.split('CREATE OR REPLACE FUNCTION "security"."refresh_scheduler_tick_impl"',1)[1].split('ALTER FUNCTION',1)[0]
        self.assertIn("where r.status in ('queued','running')",f)
        self.assertIn("where p.id in (select id from due)",f)
        self.assertIn("greatest(p.next_due_at,p_now) + p.cadence_interval",f)
        self.assertEqual(projection(replace(Row(),open_request=True,schedule_next_due_at=FUTURE))[2],"in_flight")
    def test_failed_transition_keeps_due_and_error_distinct(self):
        # Current catch calls both procedures which increment on failure (static baseline).
        b=Path(__file__).with_name("baseline.sql").read_text()
        for fn in ("svc_layer1_record_validation","svc_layer1_schedule_complete"):
            f=b.split(f'CREATE OR REPLACE FUNCTION "public"."{fn}"',1)[1].split("ALTER FUNCTION",1)[0]
            self.assertIn("consecutive_failures+1",f)
        # Distinct attempt IDs, not two procedure calls, are the unit for display.
        events,status=complete_attempt({},"attempt-A","failed")
        self.assertEqual((events,status),({"attempt-A":"failed"},"recorded"))
        same,status=complete_attempt(events,"attempt-A","failed")
        self.assertEqual((same,status),(events,"replay"))
        same,status=complete_attempt(events,"attempt-A","completed")
        self.assertEqual((same,status),(events,"conflict"))
        other,status=complete_attempt(events,"attempt-B","completed")
        self.assertEqual((len(other),status),(2,"recorded"))
        self.assertEqual(other["attempt-A"],"failed")

if __name__=="__main__": unittest.main(verbosity=2)
```

Finished: 15 Dec 2026, 19:23:42 AEDT
