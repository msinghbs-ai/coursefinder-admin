# Engine-V74-RegisterLifecycle — slot 5 preflight (records only)

PC-V74-PARALLEL-01 · S3-Build-Registers · 15 Dec 2026 · review preparation, no Pilot branch or edit.

## Evidence and reservation

Pilot main verified by Git remote and GitHub connector: `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`; read-only shallow clone (no checkout). [Pilot #2261](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2261) s1960 already merged/deployed according to COORD-S1, not this lane's release. S1-Build's scope release [Admin #2485](https://github.com/msinghbs-ai/coursefinder-admin/pull/2485) merged at `e0d269321c84d4e845b3c2ede68653cc64ce1449`, conditional on clearance. COORD-S1's 16:29 board reserves slot 5 `202612171707xx`, branch `engine-v74-register-lifecycle`; definitive individual migration number and release slot await S1-Build. Existing branch returned 404, not created. No open Pilot PRs in API read. The latest main read of Admin before creating the records branch was `b1d7205466766729e51324735e00a66361c91bb1`. Existing owner S1-Build until confirmed transfer; specifically no s1960 changes, no live action, no UI implementation.

First failing transition from recorded observations: effective verification and ingestion cadence to displayed schedule and eligibility; old held plans can be superseded by a newer created plan even if equivalent or incomplete. Static read of Pilot `supabase/functions/layer1-operations-scheduled/index.ts` shows `validate` and final `Deno.serve` classify the returned hash against `previous_accepted_hash`, with variance block and binary changed/unchanged outcomes. Baseline snapshot `supabase/live-capture/baseline/schema.sql` confirms the functions below: `public.svc_layer1_record_validation` sets next verification from verification cadence; regulatory tick selects that due field; `security.admin_layer1_operations_read` supplies both next-verification/ingestion and policy-next-due. UI `scheduleDays`, `scheduleOf`, `healthOfOne` prefer policy/display due fields. `public.svc_layer1_plan_changes` has conflict handling by run_id and updates created_at; duplicate acceptance across distinct runs and partial completeness require proof, not just presence of a hash. Baseline definitions are not live checksums; verify forward migration overrides and current function callers before changing. Source observations from S2-L1 [CRICOS-SOURCE-FRESHNESS](https://github.com/msinghbs-ai/coursefinder-admin/blob/b1d7205466766729e51324735e00a66361c91bb1/docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/CRICOS-SOURCE-FRESHNESS.md) and [LIVE-REGISTER-SAMPLE](https://github.com/msinghbs-ai/coursefinder-admin/blob/b1d7205466766729e51324735e00a66361c91bb1/docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/LIVE-REGISTER-SAMPLE.md) (not fresh measurements by this lane). November archive 2 Nov and earlier 17 Nov held plan; December edition 1 Dec, run 93dd62bd, 1,042 departed vs 1,041 planned, approval and R1–R8 outstanding per latest board. Distinguish source check and load; daily metadata check is proposal only, no setting edit.

| Exact file / object requested | Work / claim boundary |
|---|---|
| `supabase/functions/layer1-operations-scheduled/index.ts`: `validate`, `Deno.serve` | Generic source-proof classification; no new acquisition or country-specific rules. |
| One forward-only migration proposed within `202612171707xx` (exact sequence and filename pending S1-Build) | Candidate objects, confirmed in repo baseline: `public.svc_layer1_schedule_complete(uuid,boolean,boolean,text)`, `public.svc_layer1_record_validation(uuid,boolean,bigint,text,text)`, `security.layer1_regulatory_scheduler_tick_impl(timestamptz,integer,boolean)`, `security.layer1_auto_ingest_tick_v1()`, `public.svc_layer1_plan_changes(uuid,uuid,jsonb,uuid,uuid,text,boolean)`, `security.admin_layer1_operations_read(jsonb)`; inspect callers, shared scope, and exact definitions before locking object claims; choose smallest compatible subset. Existing scheduler/dispatcher only, no live migration, no change to s1960 approval worker/target/finish or sync trigger. |
| `src/ui-v1/Layer1RegisterView.jsx`: `healthOfOne`, `scheduleDays`, `scheduleOf`, schedule summary | Conditional exclusive file claim per COORD-S1; design only until separate UI approval and mockup gate. Departures component stays untouched; s1960 test remains guard. |
| Existing tests `tests/uat/cf-247-layer1-schedule-contract.spec.mjs`, `cf-247-layer1-background-runs-contract.spec.mjs`, `cf-247-layer1-closure-contract.spec.mjs`, `cf-247-s624-layer1-register-due-roll-reconcile-contract.spec.mjs`, `cf-247-s714-layer1-register-health-contract.spec.mjs`, `cf-247-s1960-cricos-retirement-async-contract.spec.mjs` | Read and run when cleared. Proposed one new focussed behavioural fixture/test family (path/spec no. to be reserved by integrator); G1/G2/G3/G4 s42/s32/s57/s120; build, full final-head CI, integrator generated test register. No changes to historical specs absent approval. |

## Proposed interface (not implemented)

Return check state, load state, effective due times and reasons from authoritative scheduler inputs, not UI arithmetic; distinguish success `unchanged`, `partial` (not loadable), `new_complete`, `edition_conflict`, `duplicate`, `in_flight_hold`. A complete edition needs authoritative edition ID/order, content digest, required parts, parser/schema and count/variance qualification. A same-date changed hash is review-only unless authoritative version order is proved. Empty/malformed required parts fail closed. A metadata-only check does not attest content or change accepted digest; use already registered source configuration. Unchanged bytes may not create a plan. New complete edition may create a proposal only after existing approved/processing work settles and source-level lock, digest/edition and current target set are rechecked atomically; compare with retained canonical/registration state (never previous incomplete delta). Prior held plan remains auditable and its approvals do not transfer. Recompute targets from the complete source-scoped set, excluding/rechecking protections through existing route; no historical edit rewrite. A returned exact same source registration with active row is eligible for existing reactivation route only; inactive/suspended/ambiguous/not verified stays held. Never transfer predecessor fields or retire provider automatically. Provider closure is Layer 4 separately. No new cron/queues/consumer shape. No actual plan or decision during fixture run. Subsequent reconciliation must explain 1,042 vs 1,041 from exact record IDs, not estimate. Ask S1-Build for source edition completeness and membership fixture/export, November held plan metadata, plus R1–R8; no SQL or live refresh by this lane.

## Reproducible local specification fixture

Executed locally using Python standard library: **15/15 PASS**, 0 failed, 0 skipped; no network/DB. November and December dates anchored to Admin evidence; course keys/hashes and future January edition are synthetic reduced fixtures, not the original stored CSVs or live-rehearsal proof. Actual full archived data not supplied by repository evidence read; ask S1-Build for redacted fixture (not raw pages). Code below is disposable specification oracle, not Pilot implementation, with md5 `21377d1144add5dd922c8dfa28419df0`.

```python
"""Disposable specification oracle. NOT Pilot code, no external I/O.
November/December dates and held plan context from Admin records; course keys,
content digests, later editions and lock cases are synthetic test values.
"""
import unittest
from dataclasses import dataclass, replace
from datetime import date, timedelta

@dataclass(frozen=True)
class Edition:
    published: date
    digest: str
    complete: bool
    active: frozenset

@dataclass(frozen=True)
class Plan:
    edition: Edition
    status: str = 'held'
    targets: frozenset = frozenset()

NOV = Edition(date(2026,11,2),'nov-fixture',True,frozenset({'A','B','C'}))
DEC = Edition(date(2026,12,1),'dec-fixture',True,frozenset({'A','B','D'}))
JAN = Edition(date(2027,1,4),'jan-fixture',True,frozenset({'A','C','D'}))

def classify(current, candidate, plan, canonical_active=None):
    if not candidate.complete or not candidate.digest or not candidate.active:
        return 'partial', plan
    if candidate.digest == current.digest:
        return 'unchanged', plan
    if candidate.published <= current.published:
        return 'edition_conflict', plan
    if plan and plan.status in ('approved','processing'):
        return 'in_flight_hold', plan
    if plan and plan.edition.digest == candidate.digest:
        return 'duplicate', plan
    return 'new_complete', Plan(candidate, targets=(current.active if canonical_active is None else canonical_active)-candidate.active)

def returned_registration(retired_key, candidate_key, edition, current_status, protected):
    # Only exact same registration and active row may be proposed for the existing route.
    return (retired_key==candidate_key and edition.complete and candidate_key in edition.active
            and current_status=='active' and not protected)

def due(last_check,last_load,check_days,load_days):
    return last_check+timedelta(days=check_days),last_load+timedelta(days=load_days)

class Lifecycle(unittest.TestCase):
    def test_unchanged_december_does_not_create_plan(self):
        p=Plan(DEC,targets=frozenset({'C'})); self.assertEqual(classify(DEC,DEC,p),('unchanged',p))
    def test_partial_newer_does_not_supersede(self):
        p=Plan(DEC); self.assertEqual(classify(DEC,replace(JAN,complete=False),p),('partial',p))
    def test_empty_even_if_declared_complete(self):
        self.assertEqual(classify(DEC,replace(JAN,active=frozenset()),Plan(DEC))[0],'partial')
    def test_older_november_does_not_supersede(self):
        p=Plan(DEC); self.assertEqual(classify(DEC,NOV,p),('edition_conflict',p))
    def test_same_date_different_hash_requires_review(self):
        self.assertEqual(classify(DEC,replace(DEC,digest='revised'),Plan(DEC))[0],'edition_conflict')
    def test_new_december_after_november_held(self):
        p=Plan(NOV,targets=frozenset({'X'})); outcome,new=classify(NOV,DEC,p)
        self.assertEqual(outcome,'new_complete'); self.assertEqual(new.targets,frozenset({'C'})); self.assertEqual(p.status,'held')
    def test_plan_rebuilt_from_retained_canonical_not_older_delta(self):
        p=Plan(DEC,targets=frozenset({'C','X'}))
        _, new=classify(DEC,JAN,p,canonical_active=frozenset({'A','B','C','X'}))
        self.assertEqual(new.targets,frozenset({'B','X'}))
    def test_duplicate_no_new_plan(self):
        p=Plan(DEC); self.assertEqual(classify(NOV,DEC,p),('duplicate',p))
    def test_processing_blocks_supersession(self):
        p=Plan(DEC,'processing'); self.assertEqual(classify(DEC,JAN,p),('in_flight_hold',p))
    def test_approved_blocks_supersession(self):
        p=Plan(DEC,'approved'); self.assertEqual(classify(DEC,JAN,p),('in_flight_hold',p))
    def test_returning_exact_active_registration(self):
        self.assertTrue(returned_registration('C','C',JAN,'active',False))
    def test_inactive_or_protected_return_is_held(self):
        for state, lock in [('inactive',False),('suspended',False),('active',True)]:
            self.assertFalse(returned_registration('C','C',JAN,state,lock))
    def test_no_automatic_successor_transfer(self):
        self.assertFalse(returned_registration('C','D',JAN,'active',False))
    def test_effective_cadence_not_stale_display(self):
        last=date(2026,12,2); self.assertEqual(due(last,last,30,30),(date(2027,1,1),date(2027,1,1)))
        self.assertEqual(due(last,last,7,30),(date(2026,12,9),date(2027,1,1)))
    def test_historical_fields_and_provider_status_immutable(self):
        history={'course':'C','historical_edit':True,'fee':100,'provider_status':'active'}; before=history.copy()
        classify(DEC,JAN,Plan(DEC)); self.assertEqual(history,before)

if __name__=='__main__': unittest.main(verbosity=2)

```

Acceptance still pending: reproduce against real existing local November/December stored fixtures and exact current functions; positive/negative duplicate and partial cases, retained historical row fields, two separate approval/processing guards, exact returning code, provider closure separately; focused tests plus required checks; COORD-S1 and S3-Release-QA verify actual application and retained outcomes separately. No gain measured or claimed.