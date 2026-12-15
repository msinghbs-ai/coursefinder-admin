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
