# Engine-V74-WriterSupersession: correction and local results

Build-Write · 15 Dec 2026 · **Not on a Pilot branch. No PR. Nothing deployed.** Waiting for S1-Build's agreement and the Platform Admin's approval by name.

| Item | Value |
|---|---|
| Migration | [`20261217171100_cf247_s1963_writer_supersession.sql`](correction/20261217171100_cf247_s1963_writer_supersession.sql), md5 `b6d408198e85400b753fce8cb9ec7ecb` |
| Spec | [`cf-247-s1963-writer-supersession-contract.spec.mjs`](correction/cf-247-s1963-writer-supersession-contract.spec.mjs), md5 `eaece0e1964a11b60c117de8c9e94d81` |
| Tested on | #2266 `f5dc000f6`, on the disposable database described in the [trace](TRACE-2026-12-15.md) |
| Changes | Two writers edited in place, one new read-only check. No table, setting, schedule, catalogue value or consumer object. No row changed, no key requeued |
| Order | After #2266. The guard accepts only #2266's two writer bodies (COORD-S1 23:01) and refuses main without it. Edits are made inside those bodies, so #2266's module gate is kept |

## Results

| Required proof | Before | After |
|---|---|---|
| **500 records, one refused by the database, leased or on a lock wait** (three runs) | intakes **0** of 499; fees 499 | intakes **499**, fees **499** |
| 500 records, one with an impossible date and amount | 500 intakes, **one undated and wrong**; fees 499 | 499 and 499; the bad row refused with a reason |
| 500 records, one with a page-hash mismatch | 499 and 499 | 499 and 499 |
| Same job again, and a new job on the same evidence | no duplicate | no duplicate |
| Worker killed mid-job, then re-run | nothing half-written; all 120 written once | same |
| Reply lost after the commit, job sent again | no second write | same |
| Two workers on the same courses | **deadlocks in 4 of 5 runs**, up to 18 of 120 fees held for good | **0 in 18 runs**, 120 of 120 |
| Replacement refused at the insert, or when retiring the old row | old value kept | old value kept, **reason recorded** |
| Replacement meets a lock wait | held for good | retried, then written once; held after 3 tries if it never clears |
| Withdrawn intake read again | does not return | does not return |
| **Withdrawn fee read again, another fee live** | **returns** | does not return |
| **Older page read after a newer one** | **older value wins, and alternates** | newer value kept |
| **Two dates in one month on one page** | **the live date is lost** | both kept |
| Manual lock, with an unlocked sibling | lock kept, sibling written | same |
| Golden-page hold, then lifted | intake batch aborts; recovers | row held alone; recovers |
| Paused provider, replacing a live value | **replaced** | not replaced |
| Receipts | one per change; replacements carry the old row | same; every receipt matches a live row in the 500-record runs |

- **Speed:** 500 replacements take about 3 to 11% longer.
- **Repository checks, local copy:** migration preflight passes. 37 of 37 specs that mention the writers pass. In the wider set 76 pass and 3 browser tests could not start (no Chromium here).
- **Not shown:** live data, PostgreSQL 17, the real website and Zoho responses, GitHub CI, the rolled-back live dry run.

Outputs: [after](correction/results-after.txt), [hard cases before](correction/hard-cases-before.txt). Cases: [`cases/`](cases/), [`baseline/`](baseline/).

## Extra faults found while testing

- **W7:** a proof with no readable date is written as an undated intake. The current reader does not produce one, so this is a guard.
- **W8:** the fee and intake writers lock shared page rows in different orders and deadlock. Main holds the victim for good, as `SUPERSEDE_ROLLED_BACK` or `NATIVE_FEE_ROW_REFUSED`. **This is a third possible cause of the 8 live keys.** One `order by` removes it.

## Contract

~~~text
User outcome      | a correct, current fee or start date is written once and is not lost, reversed or blocked by another row
Request path      | dispatcher -> admit_ready_tick_v1 / admit_*_tick_v2 / d74_promote_tick_v1 -> d74_job_batches_v1 -> d74_fee_batch_v1 | d74_intake_batch_v1
Fee row           | catalogue.course_fees: amount numeric(14,2), currency_code char(3), basis text, fee_year int, audience, fee_type, status (active, inactive, superseded, unverified)
Fee identity      | unique (course_id, source_id, source_fee_key); key CODE:d74:YEAR, replacement adds :evidence
Intake row        | catalogue.course_intakes: start_date date, intake_year int, intake_label text not null, campus_id, status (no check constraint)
Intake identity   | unique (course_id, source_id, source_intake_key); key d74:DATE:CAMPUS, a returning date adds :evidence
Write guards      | manual_fact_guard, mdg_write_fence (lease and golden hold), same-month guard, fee year and identity gates, deferred fee successor check
Transaction       | one batch of up to 40 rows; one savepoint per row or replacement; receipt in the same savepoint as the write
Receipt           | pipeline.admin_control_events (pilot_write_v1), referenced once by pipeline.d74_row_dispositions.receipt_id
Retry             | existing s1957: admit.transient_retry_max (3), admit.transient_retry_backoff_seconds (60); other refusals wake on the existing judgement key
Rollback          | re-create the two bodies of #2266; the check can stay unused. No data to reverse
~~~

## Limits and decisions

1. **The 8 held keys stay held.** The new reason text applies to new attempts only. Re-offering them is a separate decision.
2. **"Withdrawn" for fees** means an inactive row with the same year and amount, because the fee table has no withdrawn status. S1-Build should count such rows read-only before release.
3. **"Newer page kept"** applies only when the live value was also written by D74. A course page can still replace a fee-schedule value, as now.
4. **Two live dates with one label:** the existing source-change trigger can label a later re-read `PREVIOUS_FIELD_VALUE_AMBIGUOUS`. Values are not affected. Not changed here.
5. **Plain first writes for a paused provider are not covered** (next section).

## Paused provider: which routes can write

| Route | Can it pick a paused provider? | How shown |
|---|---|---|
| `admit_ready_tick_v1` (the READY queue) | **No** | run: the paused key stayed ready with 0 offers |
| `d74-verified-intakes` | **No**: its picker `admit_intake_candidates_v1` checks the pause | run: both providers offered, then only the active one |
| `d74-verified-fees-english` | **No**: its picker `admit_field_candidates_v1` checks the pause | read from the code |
| **`d74-promote`** (fees and English) | **Yes: no pause check** | run: it wrote a fee for the paused provider, and reported "0 admitted" |

- This corrects part of S1-Build's 20:13 reading: the two sweep ticks have no check in their own body, but their pickers do.
- So the READY Curtin **intake** keys are not exposed through these routes. Curtin **fees and English** are, while `d74-promote` is on and the proof source is `container`.
- `d74-promote` counts by `batch_id`, but the writers return `batch`. Its "admitted" figure therefore reads 0 even when it writes.

## Stopping Curtin writes: what exists today

- **A per-provider "D74 write stop" is not a setting.** `security.d74_write_stop_v1` is calculated: it stops a provider only when too many of its recent writes fail validation. Nobody can switch it on for Curtin without code.
- **What can be switched off without code:** the dispatcher target `d74-promote`, the one route found without a pause check. It serves every provider. Fees and English also have `d74-verified-fees-english`, which respects the pause.
- The general fix stays with Engine-V741-ProviderPauseEnforcement (S1-Build, not approved).
