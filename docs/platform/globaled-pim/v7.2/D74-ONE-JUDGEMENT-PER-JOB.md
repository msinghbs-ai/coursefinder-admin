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

After: the same measures, read back after deploy and over the following hours, plus the proof time on the same job. These are recorded in the PR read-back and `IMPACT-LEDGER.md`.

## Guard

`tests/uat/cf-247-d74-one-judgement-contract.spec.mjs` (`// Guards: CF-247 D74 one judgement per job, Platform Admin approval 10 Dec 2026 10:42`) checks the following:

- the md5 pre-check;
- the scalar-subquery host scope;
- the partial index;
- the four setting ranges and the 400-row value;
- that nothing is dropped or deleted.

G1: no new job. G3: no consumer object. No spend.
