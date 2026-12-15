# Fee schedule route stall: first failed transition and minimal reproduction

PC-V74-PARALLEL-01 · S2-Fee · 15 Dec 2026 · for S1-Build (engine owner), copy COORD-S1 and S3-Release-QA. Records only. Read-only inspection of msinghbs-ai/Coursefinder-Pilot `main` at `c0267ba15`. No SQL, no live data and no Pilot branch.

## What E5 reported

S1-Build export part 2b-1 (#2582) covers 91 fee-only keys at six universities. Each university has an **active, registered 2027 international schedule** on its own host. **0 of 91 have a 2027 fee.**

| Provider | Keys | Last stage in `pipeline.brain_fee_schedule_work` | Since |
|---|---:|---|---|
| CDU | 7 | `year_context_read` only, no preview | 10 Dec 19:28 |
| Flinders | 12 | `year_context_read` only, no preview | 9 Dec 20:18 |
| Newcastle | 20 | `year_context_read` only, no preview | 9 Dec 20:18 |
| VU | 23 | `year_context_read` only, no preview | 9 Dec 20:40 |
| Federation | 27 | read and bound, stopped at `registration_row` | 12 Dec 11:16 |
| ACU | 2 | read and bound, refused `VALIDATOR_QUALIFICATION_REQUIRED` | 11 Dec 08:44 |

## The code path

**1. The schedule step always waits once at a new step.** It is defined only in `supabase/migrations/20261213145500_cf247_s1733_brain_fee_schedules.sql`, `security.brain_fee_schedule_step_v1`, lines 286–293.

- When `work.request_action` differs from the action, the step submits a `fee-schedule-etl` request (`svc_pilot_submit_nonce`).
- It then returns `{"status":"wait","reason":"RETAINED_SCHEDULE_REQUESTED"}`.
- This happens for `year_context_read` (step 1) and again for `registration_row` (step 3) and `schedule_apply` (step 4).
- Only a later call reads `net._http_response` (line 294) and advances.

**2. The governed worker anchors a fee-class wait to the gap's opening time.** In `supabase/migrations/20261216225000_cf247_s1940_brain_class_isolation.sql`, `security.brain_governed_classes_v2`, line 346:

```
when 'wait' then case when now()<(case when item.class_key in ('mapping_incomplete','calendar_missing','page_moved')
  then coalesce(wait_since,now())
  else greatest(item.opened_at,security.brain_requeued_at_v1(item.gap_id)) end)
  +make_interval(mins=>wait_minutes) then 'wait' else 'exception' end
```

- `wait_minutes` is `brain.action_wait_minutes` (default 120).
- For `mapping_incomplete`, `calendar_missing` and `page_moved`, the wait window starts at that step's **first wait** (`wait_since`).
- For the fee classes (`fee_year_missing`, `fee_schedule_source_missing`, `fee_list_missing`), it starts at **the gap's `opened_at`** (or its last requeue).

**3. The consequence.** Any fee-schedule step that first runs more than `wait_minutes` after the gap opened is turned from `wait` into **`exception`** on its very first call.

- `exception` is terminal: `brain_gap_progress.state = 'exception'`, `finished_at` is set (lines 353–358).
- The worker's response is never read.
- The step's own request was valid; only the clock it is judged by is wrong.
- **For CDU, Flinders, Newcastle and VU:** step 1 ran, and its first wait became `exception`.
- **For Federation:** steps 1 and 2 advanced quickly. Step 3 (`registration_row`) started more than 120 minutes after the gap opened, and its first wait became `exception` on 12 Dec.

**4. Nothing brings the gaps back.**
- `security.gap_cause_changed_at_v1` (20261214160000, lines 60–70) requeues a gap when its mapping, calendar, reader rules or reader build change. It does not track fee schedule registrations or their stored copies.
- `security.brain_fee_schedule_cohort_v1` opens a new gap only when the registration marker changes (schedule key, `updated_at`, stored hash).
- So an `exception` fee gap stays closed while the same schedule stays registered.

**This explains 89 of the 91 keys** (CDU, Flinders, Newcastle, VU and Federation) with one generic defect. **ACU's 2 keys** are a different stop: `svc_fee_schedule_apply_verified_v1` (s1733, lines 53–56) refuses when the current validator md5 differs from the latest passing `pilot_write_validator_qualifications`. That is the existing validator qualification gate (C25/C45). It is protected and not addressed here.

## Confirmation needed (S1-Build, read-only, authorised access)

For each fee gap of the six providers, from `pipeline.recovery_actions` (`rule_key = 'brain_stall_observe'`, `scope_key = gap_id`), give the last row's:
- `result->>'position'`;
- `result->>'outcome'`;
- `result->'observation'->>'status'` and `->>'reason'`.

Also give the gap's `opened_at` and the row's `at`.

- **Expected if this is the cause:** outcome `exception`; observation status `wait` with reason `RETAINED_SCHEDULE_REQUESTED` (position 1, or 3 for Federation); `at − opened_at > brain.action_wait_minutes`.
- **If the observation is anything else**, the cause is elsewhere and this note is withdrawn.

## Smallest complete fix (engine; S1-Build; inside the Engine-V74 governed-worker scope only if COORD-S1 and S1-Build agree)

1. In `security.brain_governed_classes_v2`, line 346, measure the fee classes' wait from the step's own first wait. Add `'fee_year_missing','fee_schedule_source_missing','fee_list_missing'` to the class list that uses `coalesce(wait_since,now())`.
   - This is the rule the other three registered-service classes already follow.
   - No new setting, queue, table or function. G2: `brain.action_wait_minutes` is unchanged.
2. **Recovery:** requeue only the fee-class gaps whose last outcome is `exception` with an observation `wait`, through the existing re-evaluation route (`gap_reevaluate` → `brain_requeued_at_v1`). No bulk catalogue change. The schedules and their stored copies are unchanged, so each step re-reads the same pinned evidence (`retained_only`, exact sha256).
3. **Not changed:** the schedule step, the fee writer (`svc_fee_schedule_apply_verified_v1`), D57 read-back and the validator gate.

## Regression cases (offline, disposable copy)

| Case | Input | Expected |
|---|---|---|
| R1 late first wait (fee class) | gap opened at T0; step 1 first runs at T0 + wait_minutes + 1 and returns `wait` | outcome `wait`, `next_at` set; **not** `exception` |
| R2 genuine stall (fee class) | the same step keeps returning `wait` until wait_since + wait_minutes + 1 | outcome `exception` (the bound still holds) |
| R3 later step | step 3 first runs hours after opening, returns `wait`, then `advance` on the next call | advances; no exception |
| R4 healthy sibling | `mapping_incomplete`, `calendar_missing` and `page_moved` items in the same run | outcomes unchanged from current main |
| R5 replay | the response for a request is read twice | one `advance`, no second request, no duplicate fee row or receipt |
| R6 validator gate | ACU-shaped schedule with a stale validator qualification | still refused `VALIDATOR_QUALIFICATION_REQUIRED` (gate unchanged) |

## Expected effect

**Up to 89 courses** (CDU 7, Flinders 12, Newcastle 20, VU 23, Federation 27) become eligible to take their 2027 international fee from the university's own registered schedule. Each value is then subject to:
- CRICOS binding;
- the printed amount in the row quote;
- the registration basis (annual, or VU's declared per-semester × 2);
- manual locks;
- D57 read-back.

Gains are counted only after canonical read-back (see `E5-RESULT-TEMPLATES.json`). The 18 routed-in keys at Federation, CDU and VU and the 13 WSU keys (E5b) follow the same route.

## Owner

| Item | Owner |
|---|---|
| Engine fix and recovery | **S1-Build** |
| Acceptance | **S3-Release-QA** |
| Routing as one item | **COORD-S1** |
| Per-key outcome verification after the route moves | **S2-Fee** |
