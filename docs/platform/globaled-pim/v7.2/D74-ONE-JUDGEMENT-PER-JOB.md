# D74: one judgement per job (Pilot PR A)

Approved by name: Platform Admin, 10 Dec 2026 10:42 AEDT (RULE 0), relayed in COORD-20261210-1045-BUILD. Owner: S2-Build.

## Problem

`d74-verified-fees-english` runs about 9 to 18 batches an hour, against a target of ten times that. About 650 `fields_v1` jobs have no batch at all.

Measured live on 10 Dec 2026, 10:50 AEDT, on the largest recent job (589 pages, one university):

| Step | Time |
|---|---|
| `security.d74_fee_proofs_v2` (the fee proofs for the whole job) | 63.1 s |
| of which `security.d74_course_pages_v1` (the job's own-site pages, each with its course) | 49.8 s |
| of which `security.d74_shared_hosts_v1`, evaluated once **per page** instead of once per call | 37.0 s |
| of which the printed-CRICOS lookup, which scans all of the university's courses for each page | 6.8 s |

1. **Hosts computed per page.** The view writes `cross join (select security.d74_shared_hosts_v1(p_provider) hosts) scope` and says "read once per call". The planner pulls that subquery up, so the function runs on every page: 589 × about 63 ms. Adding `offset 0` does not help, because the Result node is rescanned on each loop. A scalar subquery, `(select security.d74_shared_hosts_v1(p_provider))`, becomes an InitPlan and runs once. Measured at 1.1 s instead of 37 s.
2. **CRICOS lookup by course.** `upper(btrim(registration_code))` has no index, so each page reads every active course of the university and then filters their registrations: 343,976 probes on this job. A partial expression index (CRICOS scheme only) turns that into one index probe per page. Measured at 31 ms instead of 6.8 s, in a rolled-back probe.
3. **The job is judged again for every 40 rows.** `d74_fee_batch_v1` and `d74_english_batch_v1` compute the proofs for the whole job and then keep 40 rows, because `d74.field_rows_per_batch` has a maximum of 40. A 589-row job therefore takes 15 batches, and each batch proves all 589 rows again: about 15 × 63 s.

## Change

All of it is generic engine work. Admission rules are unchanged: every row is proved by the same checks, and the writers, fences, receipts and read-back are untouched.

1. `security.d74_course_pages_v1`: the shared hosts are read once per call through a scalar subquery. The result is identical: same rows, same columns, same values.
2. A new partial index `catalogue.course_registrations_cricos_code_norm_idx` on `(upper(btrim(registration_code))) where lower(scheme) = 'cricos'`. It is index only: no table, column or consumer shape changes (G3). Nothing is dropped.
3. Batch sizes become real settings (G2):
   - `d74.field_rows_per_batch`: range 1 to 2000 rows, value 400 (COORD's figure of 10 Dec 09:55). A job of up to 400 rows is proved and disposed in one batch, so it is judged once; a larger job takes a few batches, not one per 40 rows. The value stays below the range maximum so that one batch does not hold rollup group A, which the D74 tick shares.
   - `d74.field_readbacks_per_batch`: range 1 to 500 receipts. The value stays at 20.
   - The intake twins `d74.intake_rows_per_batch` and `d74.intake_readbacks_per_batch` get the same ranges, with their values unchanged, so they can be tuned on Settings.
   Each keeps its label, unit and `used_by`, and the change is recorded with a reason. The look-back, per-tick job counts and the 15 s cut-off are unchanged.

Raising the batch size cannot change an admission. Within one batch, the duplicate and conflicting-amount checks see every row of a course in the job, which is exactly what the first batch sees today. Today a later batch can see a course's second row alone; that edge now disappears.

Rolled-back rehearsal 48436010436 passed. On the 589-page job the page view gave the same 589 rows, all bound, with the same fingerprint (`cb855fcd…`) before and after the change. Inside the rehearsal the ranges were 2000 and 500, `d74.field_rows_per_batch` was 400, and the index was present.

Changing the settings refreshes `d74_job_inputs_key_v1` (it includes the latest D74 settings change), so every job is judged once more on the new inputs. That is the intended effect.

## Measures

Before (10 Dec, about 10:50 AEDT; `pipeline.d74_field_batches`, last 6 hours):

| Field | Batches per hour |
|---|---|
| fees | 28, 20, 8, 11, 1 |
| English | 35, 25, 7, 13, 1 |
| intakes | 96, 68, 34, 38, 31 |

- `d74-verified-fees-english` takes 26 to 35 s per run on average, 117 s at worst.
- `fields_v1` jobs in the 7-day look-back: 1,984. Of these, 647 have no batch for any field, and 1,718 have never had a judgement recorded.

After: merged as Pilot #2171 (migration `20261214125000`), live from 10 Dec 2026 00:27 UTC.

**Read-back on the same 589-page job:**

| Step | Before | After |
|---|---|---|
| `d74_course_pages_v1` | 49.8 s | 5.1 s |
| `d74_fee_proofs_v2` | 63.1 s | 18.9 s |

No tick stall has been recorded since the change.

**First hour (00:27 to 01:27 UTC):**

| Field | Batches, hour before | Batches, hour after | Jobs judged for the first time |
|---|---|---|---|
| fees | 0 | 5 | 5 |
| English | 2 | 1 | 5 |
| intakes | 45 | 55 | 76 |

- In the look-back (2,035 jobs), 647 still have no batch, and 1,663 have never been judged (was 1,718).
- Most of these unjudged jobs have no structured fee or IELTS rows, so they are not candidates. Ten fee and ten English candidates were waiting.

**What still limited fees and English was the rollup scheduler:**

- `d74-verified-fees-english` (priority 6) ran once in the hour and was deferred 30 times.
- `security.rollup_tick_v1` estimates a target's run time from 14 days of runs (the 95th percentile plus 25%, capped by the maximum). For this target that was about 56.6 s, drawn almost entirely from runs before the change. With priority 6 the target ran after the protected targets, so the tick finish limit was reached first and the run was deferred until the target counted as starved (30 minutes).
- The two runs after the change averaged 31.9 s.

**Changes to the scheduler (COORD, 10 Dec 12:40 AEDT, COORD-20261210-1240-BUILD):**

- The target was made protected, like intakes: priority 6 → 5, with reason "COORD 12:40: PR A made each run fast; the 14-day estimate starves it". This is logged as `admin_control_events` 145116 (reverse: set priority 6).
- COORD also raised `rollup.tick_finish_by_seconds` from 75 to 100 (event 145101).
**Second measure, one hour after the priority change (01:46 to 02:46 UTC), against the hour before:**

| Measure | Hour before | Hour after |
|---|---|---|
| `d74-verified-fees-english` runs / deferred | 1 / 30 | 15 / 2 (average run 61.4 s) |
| `d74-verified-intakes` runs / deferred | about 30 / 1 | 9 / 15 |
| Batches: fees / English / intakes | 5 / 1 / 55 | 31 / 36 / 27 |
| Jobs judged for the first time: fees / English / intakes | 5 / 5 / 76 | 31 / 37 / 11 |
| All rollup deferrals | 436 | 595 |

- D74 tick stalls: none.
- Unjudged look-back jobs: 1,629 of 2,043.

**Side effect:** with both targets at priority 5, fees/English sorts ahead of intakes on the same due minute, because the tie is broken by name. Its run of about 61 s pushes intakes past the tick finish limit. The options were put to COORD on 10 Dec 13:48 AEDT (S2BUILD-20261210-1348):

- (a) intakes priority 5 → 4 (S2-Build's suggestion);
- (b) `d74.field_rows_per_batch` 400 → 200;
- (c) keep the current setting for an hour or two, then return fees/English to priority 6;
- (d) revert.

## Guard

`tests/uat/cf-247-d74-one-judgement-contract.spec.mjs` (`// Guards: CF-247 D74 one judgement per job, Platform Admin approval 10 Dec 2026 10:42`) checks the following:

- the md5 pre-check;
- the scalar-subquery host scope;
- the partial index;
- the four setting ranges and the 400-row value;
- that nothing is dropped or deleted.

G1: no new job. G3: no consumer object. No spend.

**Incident, reverted (10 Dec 2026, 02:46 to 03:13 UTC):**

- **What failed:** 12 of the 13 runs of `security.rollup_tick_v1` failed on the 120 s statement timeout. Each time it was inside `d74_english_proofs_v2` → `security.ielts_named_block_v1` → `reader_rule_v1`, while the fees/English target judged a large English job.
- **Why it spread:** at priority 5 that target runs early in the tick, so each timeout cancelled every later group A target. For about 27 minutes, D74 intakes, deadline-duration, gap-controller, stats-15m, data-delivery and others did not run. Each cancelled run was rolled back, so no data was written or lost.
- **Fix:** S2-Build reverted its own change at 03:12 UTC: priority 5 → 6 (`admin_control_events` 145316). Every tick since 03:13:41 has succeeded.
- **The options above are withdrawn.**
- **Root cause, for COORD and the Platform Admin:** `ielts_named_block_v1` looks up four reader rules on every call, which is once per page row. On a large English job the proofs therefore exceed the tick's statement timeout. `d74.fields_tick_seconds` cannot bound this, because it is checked only between jobs.
- **Proposed fix:** a small engine PR that reads the four rules once per proof call. It needs the Platform Admin's approval by name.
- **Until then:** fees/English stays at priority 6. At that priority it runs mainly when starved, so at most about one tick in 30 minutes is lost.
