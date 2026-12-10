# D74 retry after a hold clears (11 Dec 2026)

**Approved by name, in writing, by the Platform Admin on 11 Dec 2026 at 09:16 AEDT (RULE 0.1):** "Why, engine needs to admit the data of missing fees, find out exactly the reason of it not accepting. We are running circles around engine rejecting the data admittance proved over and over again. Its should be for any field. Find and fix it right now".

Consolidated in the same change at the Platform Admin's request (relayed by COORD-S1 at 09:30):

- **No re-proof of held values.** This was approved by name by the Platform Admin at 08:04 on 11 Dec 2026, and is listed under "Fixes under way" in the v7.2 flow.
- **Inputs-key settings churn.**

Pilot migration `20261215030000_cf247_d74_retry_after_hold_clears.sql`, spec `cf-247-s1896-d74-retry-after-hold-clears-contract`.

## Why proved rows were never admitted

- **Jobs stayed settled.** D74 settles a job when its inputs key is unchanged and its outcome is complete or held. The key covers the mapping, the qualified versions, the calendar decisions, the reader rules, the `d74.*` settings and the build. It does not cover anything that refuses a proved row at the write and later clears:
  - a held golden page;
  - another owner's write fence;
  - a manual lock;
  - the identity gate;
  - the course's bound page.

  When such a hold cleared, the job stayed settled.
- **Rows were never judged again inside a job.** Each batch writer skips any row that already has a disposition in the same job. A row refused at the write was therefore never judged again in that job. The row's judgement key also left the write-side state out.
- **What this cost on 11 Dec.** 132 fee rows were last judged `NATIVE_FEE_ROW_REFUSED` with writer reason `GOLDEN_PAGE_HOLD`. They covered 5 universities and 11 jobs. Every golden page was clear by 09:10, and nothing judged these rows again.

## The fix (fees, intakes and English; no university value)

1. `security.d74_write_block_fp_v1(provider, field, course)` fingerprints the write-side state that can refuse a proved row and later clear:
   - the golden pages of the field's module (held or not);
   - the identity policy and the gate switches;
   - for a course: a manual lock on the field, another owner's live write fence, and the bound page.

   It only reads these values. It never changes them.
2. The row's judgement key (`security.d74_judgement_key_v1`) now includes this fingerprint. `security.d74_row_retry_due_v1` judges a row again when two things are true:
   - its last reason was a write-side refusal (`security.d74_write_refusal_reasons_v1`);
   - its judgement key has changed since.

   This applies in the same job too. All four batch writers take it: fees, intakes, IELTS and the other English tests.
3. `security.d74_job_judged_v1` records the fingerprint of the job's refused rows in the new column `pipeline.d74_job_judgements.write_block_fp`. `security.d74_job_settled_v1` settles a job only while that fingerprint is unchanged. A job with no write-side refusals settles exactly as before.
4. **No re-proof of held values.** `security.d74_proof_kind_pages_v1` leaves a stored page out of a job's proof when all of these are true:
   - every row D74 last judged on that page was `ADMITTED` or `FIELD_ALREADY_FILLED`;
   - each of those courses' active values came from a copy with the same sha256;
   - none of these has changed since: the reader build, the mapping version and sha, the field's reader rules, and the judgement settings.

   A page with a pending official-link re-check is still proved.
5. **Settings churn.** The inputs key used the latest change time of every `d74.*` setting. A change to a tick size therefore threw away every in-flight proof. The key now holds the values of the settings a judgement reads (`security.d74_judgement_settings_fp_v1`). Sizes and times are excluded by their unit, and fee levels count for fees only.

The fingerprint is kept beside the inputs key, not inside it. That key also keys the stored page proofs, and a change of hold is no reason to prove a page again.

## Measured in a rolled-back run (11 Dec 2026, about 09:35 AEDT)

| Measure | Before | After |
|---|---|---|
| Rows refused at the write, now due for one retry | 0 | fees 146, English 650, intakes 11 (all) |
| Jobs whose settlement now watches the write-side state | none | fees 23, English 47, intakes 3 |
| Job judgements settled (year 2027) | 395 of 2,059 | 0 of 2,063 |
| Busy jobs (`PROOF_CHECKPOINT_PENDING`) | 132, with 16,419 pages | 140, with 17,025 pages (live grew in between) |
| Field candidate pick | 2.85 s | 3.21 s |
| Intake candidate pick | 1.03 s | 1.09 s |

- **Why no judgement stays settled.** The D74 build key hashes every `security.d74_*` function. Any D74 engine change therefore unsettles every job once, as #2190 did this morning. The existing tick budgets take this work as they did then:
  - `d74.field_jobs_per_tick` 10 a field;
  - `d74.intake_jobs_per_tick` 10;
  - `d74.fields_tick_seconds` 100;
  - `d74.intakes_tick_seconds` 30.
- **Held-value skip.** 312 of the busy jobs' pages already qualify. Most pages fail on one of two things:
  - the reader build changed on 11 Dec (only 994 of 4,116 fully admitted or filled pages are on the current build);
  - the course's active value came from a different copy (640 of 994).

  The skip grows as pages are judged on the current build.
- **Settings churn.** In the run, changing `d74.fields_tick_seconds` and touching the fee levels left the English key unchanged. Changing a fee-level value changed the fees key.
- **Holds.** Toggling a golden page's hold changed the fingerprint.

## Left as they are (one line each)

- The D74 build key hashes every `security.d74_*` function, so every D74 engine change supersedes every in-flight proof once. Narrowing it to the functions that proofs read is a separate design.
- A global reader rule of a field is read for every university, so it stays in every university's key.
- `security.d74_intake_batch_v1` catches only integrity and no-data errors around its insert. A `GOLDEN_PAGE_HOLD` raised by the write fence on intakes would stop the whole batch rather than refuse one row. No intakes golden page exists today.
- `NATIVE_FEE_SOURCE_NOT_APPROVED` is not in the retry set, because a row does not carry its source gate.
