# Retired courses can still be dispatched to paid link search: minimal reproduction (v7.4.1 field map, "Identity and lifecycle")

**S2-L1, 15 Dec 2026, PC-V74-PARALLEL-01 / v7.4.1.** Records only. Read-only inspection of Pilot main `c0267ba` (`supabase/live-capture/baseline/schema.sql` plus `supabase/migrations/`); no SQL.
- This is a generic engine gap. **S2-L1 opens no Pilot branch.**
- The owner is to be named by COORD-S1. The nearest reservation is S3-Build-Links (Engine-V74-LinkStateReconciliation, Pilot #2264), but its reserved functions do **not** include the two below.

## Field-map row

"Identity and lifecycle: `catalogue.courses.id`, `lifecycle_status`, provider registration, `pipeline.course_link_search` and `course_no_page`. **No retired-course dispatch**." (V74-DELIVERY.md)

## First failed transition: acquisition dispatch

1. **`public.svc_course_link_search_next(p_limit)`** (caller: `supabase/functions/coverage-sweep/index.ts:1693`) picks rows with `s.state = 'queued'`.
   - Its `pick` CTE joins `catalogue.courses c` **but never tests `c.lifecycle_status`**.
   - It sets `state = 'sent'` and builds a Firecrawl search query (`"<course_code>" site:<domain>`).
2. **`security.search_stop_gate_v1(provider, course, …)`**, the one shared gate used by the picker and 6 other callers, checks:
   - university stop;
   - remediation hold;
   - no-page hold;
   - per-course rejection count.

   It **does not check lifecycle**.
3. **Retirement (`layer1_plan_finish_v1`, s1960 async apply)** sets `courses.lifecycle_status = 'inactive'` and the registration inactive. It does **not** touch `pipeline.course_link_search`.
4. **`course_link_search.state`** allows only `queued, sent, found, none, error, verified`. There is no retired or parked state, so a retired course's queued row stays `queued`.

**Other insert paths without a lifecycle test** (could re-queue a retired course): `security.course_page_needed_decide_v1`, `security.l4_rule6_apply_v1`. The main enqueue (`security.course_link_search_enqueue_v1`) and the ticks (`course_link_search_tick_v1`, `link_refresh_tick_v1`) do test lifecycle.

## Evidence of exposure

Programme Control's planning snapshot `au-dispatch/2026-12-15/S2-L1.csv` (09:50, before retirement), column "Link search", for the 435 university courses retired by run `93dd62bd`:

| State | Courses |
|---|---:|
| **queued** | **292** |
| sent | 2 |
| verified | 72 |
| none | 48 |
| found | 12 |
| blank | 9 |

**Queued by provider:** UTS 112, Macquarie 70, VU 53, Murdoch 23, UNSW 18, Federation 11, VU (Sydney and Brisbane) 3, AUT 1.

**Example keys:** Federation 001501D `8a571c1e-2dc3-43ec-b12e-b732a346efd3`; Federation 014682J `0e5a63e2-9ec9-4119-ad3e-63f2620d7b66`; AUT 097030C `1c72e085-5467-45e8-acdd-f92312d0e694`.

**Current exposure is masked, not removed.** Link search is gated off today (Firecrawl reserve reached, capture stopped; S1-Build 19:16; S2-Link "link routes off"). When link search resumes, the picker can send these as paid searches: **R8 "no spend on retired courses" would fail**. The other 606 non-university retirements are not measured here. **S1-Build:** current count of `course_link_search` rows in state `queued`/`sent` whose course is inactive (derived count only).

## Proposed correction (smallest; no new state, no data change)

In **`security.search_stop_gate_v1`**, before the other checks, add:

```sql
if p_course is not null and exists (select 1 from catalogue.courses c where c.id = p_course and c.lifecycle_status is distinct from 'active') then
  return 'course_inactive';
end if;
```

- **One gate covers the picker and its six other callers.** It reuses the existing reason text `course_inactive`, already used by the D74 classes at schema line ~61670.
- **Rows stay `queued`:** no destructive cleanup.
- **The existing reactivation** (`layer1_plan_finish_v1` "reactivate planned new records") makes them eligible again automatically.
- **Optional (owner's call):** guard the two un-tested insert paths with the same lifecycle test.

## Regression tests (fixtures; no live mutation)

| # | Case | Expected |
|---|---|---|
| P1 | Active course, queued, provider eligible | picked once (unchanged behaviour) |
| N1 | Inactive (retired) course, queued, same provider | not picked; gate returns `course_inactive`; row stays `queued`; no Firecrawl unit recorded |
| N2 | Healthy sibling: the provider has 1 retired and 1 active queued course | active one picked, retired one skipped (isolation) |
| R1 | Retired course reactivated by a later edition (code returns as `new`) | picked again with no manual step |
| R2 | Replay: picker called twice | no duplicate send, no credit for the skipped row |
| C1 | Person-requested search (`requested_at` set) on a retired course | still refused, with reason `course_inactive` (the lifecycle stop is not bypassed) |

## Expected effect

- **Not a data gain.** Prevents paid searches on retired courses: up to 292 known university keys, plus any of the other 606 retirements with queued rows.
- R8 can only pass with this in place, or with link search left off.

**Dependencies:**
- COORD-S1 names the owner and reservation (S3-Build-Links if it extends #2264, otherwise S1-Build).
- A Rule 0 named approval for the Pilot change.
- S1-Build: the derived count above.

## Addendum (19:50 AEDT): live picker version and the two re-queue paths

**Code location corrected.** The picker body quoted above comes from `supabase/live-capture/baseline/schema.sql`, which predates migration `20261119100000_cf247_s666_lazy_pick_time_budget.sql`.
- The current definition is the s666 lazy pick (`s666:73`), text-patched by `20261201234500_cf247_s1394_search_probe_first.sql` (probe-first pacing, guarded by a function md5).
- It still joins `catalogue.courses` with **no `lifecycle_status` test**.
- It calls `security.search_stop_gate_v1(provider, course, stopped)` once per row (`s666:157`) before choosing it, and its own guard (`s666:215`) requires the picker to keep calling the gate.
- **The finding stands.** A lifecycle check placed in the gate covers the live picker with no change to the picker's text. That leaves s1394's md5 guard and S3-Build-Links' reserved functions untouched.
- COORD-S1 (#2611) has routed the fix to slot 2 as a picker filter. Either placement passes tests N1–C1; the owner chooses.

**Gate callers** (all pass a course or provider):

| Caller | Gate use |
|---|---|
| `public.svc_course_link_search_next` | per row |
| `security.course_link_search_eligible_v1` | per row |
| `security.course_page_needed_search_rule_v1` | per row and its "why" text |
| `public.svc_fc_spend` | provider only, `search_stopped` |
| `security.link_search_block_v1` | provider only |

**The two insert paths that do not test lifecycle:**

| Path | Re-queues | Lifecycle test | Risk |
|---|---|---|---|
| `security.course_page_needed_decide_v1(…,'search_again',…)` | Yes, as `queued` with `requested_at = now()`, so it sorts first in the picker | None in the function. The automatic caller `course_page_needed_search_rule_v1` filters `c.lifecycle_status = 'active'`; the person route (Layer 4 decision, schema line ~10902) does not | Low: needs a person to act on an open Course page needed item for a course retired after the item opened. **Stopped by the gate fix**; picker-only fix also stops it |
| `security.l4_rule6_apply_v1()` | Yes, after unbinding a mismatched page | None; selects `rule6_page_checks` rows with `action is null` | Low: one-time Rule 6 (8 Oct 2026). Only rows still un-actioned could re-queue. **Stopped by either fix** at pick time |

**Added test** for the owner:

| # | Case | Expected |
|---|---|---|
| C2 | A person chooses "search again" on an open Course page needed item whose course was retired | Not dispatched: the row may be re-queued, but the picker refuses it (`course_inactive`) |

The page-needed decision itself could also refuse with a plain message; that is the owner's call and needs no new state.

## Addendum 2 (22:10 AEDT): the same gap on the capture path, and one shared fence

**Context:** S1-Build's keyed R8 (#2696) found 42 capture requests for URLs bound to retired courses. All came from `security.course_page_cycle_tick_v1` and all were refused by the spend rule. This is a read-only trace at Pilot main `c0267ba`.

| Step | Source | Lifecycle test |
|---|---|---|
| Seed `pipeline.course_page_cycle_state` | s1905 `20261215150000`, tick body lines ~27–32 | **Yes**: `lifecycle_status = 'active' and open_to_international` |
| Refind selection | same body ~45–47: `course_page_cycle_state t … where t.refind_due_at <= now()` | **No** |
| Capture selection | same body ~159–161: `t.link_url is not null and (t.capture_at is null or …)` | **No** |
| Retirement (s1960) | does not touch `course_page_cycle_state` | n/a |
| Later patches s1911–s1943 | text edits; none adds a lifecycle test to these selections | n/a |

**The pattern is the same as link search:** a work queue is seeded only for active courses, the retirement leaves the queue row in place, and the picker never checks lifecycle again. Two pickers now have the gap, and two lanes are drafting fences:
- S3-Build-Links, slot 2, for the link-search picker;
- S1-Build's "selection fences", for the cycle.

**Engineering-standard proposal: one predicate, reused.**
- An existing predicate already holds the rule. `security.admit_course_lacks_v1` (s1943, ~line 179) defines "course is dispatchable" as `lifecycle_status = 'active' and open_to_international is true`.
- Lift that test into one helper, for example `security.course_dispatchable_v1(course uuid) returns boolean`, with no literals beyond the lifecycle state.
- Call it from:
  1. `search_stop_gate_v1` (link search, returning `course_inactive`);
  2. the two cycle selections (refind and capture);
  3. `admit_course_lacks_v1` itself, with its behaviour unchanged.
- One rule then lives in one place, the two fences can't drift apart, and a reactivated course becomes eligible everywhere at once.
- Queue rows are kept, not deleted. Retirement and reactivation stay the only writers of lifecycle.

**Shared tests for both owners:**

| # | Case | Expected |
|---|---|---|
| D1 | Retired course with a due cycle row | no refind and no capture request; no spend ledger line |
| D2 | Same URL bound to a retired and an active course (S1-Build: 3 of the 42) | captured once, for the active course; no request attributed to the retired one |
| D3 | Healthy sibling: active course with the same provider and due time | selected |
| D4 | Retired course reactivated by a later edition | its existing cycle and link-search rows become eligible with no manual step |
| D5 | Replay (two ticks) | no duplicate request; no state change for retired rows |
| D6 | `admit_course_lacks_v1` before and after the refactor | identical outputs on a fixture of active, inactive and audience-unknown courses (regression) |

**Owner and authority:** COORD-S1 decides whether the two fences become one change. Each is a generic engine change under a Rule 0 named approval.
