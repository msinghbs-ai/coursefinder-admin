# PR-A: S2-Build items (A3, A5, A9, A11)

**Last updated:** 9 Dec 2026 19:40 AEDT · S2-Build · Order: COORD-20261209-022 · Approval: PR-A approved by name by the Platform Admin, 9 Dec 2026 17:45 AEDT.

S2-Build builds four PR-A items on Pilot branch `s2-build-pr-a-fees`. COORD merges the branch into `coord/pr-a` before the gate. The target is to have the items ready for rehearsal on Thu 10 Dec 14:00 AEDT. Every item carries its own guard spec, and none puts a catalogue value in code or a migration.

| Item | State | Migration | Guard spec |
|---|---|---|---|
| A9 Fee lists applied for every university with an active registration | Built, rehearsed (rolled back) | `20261214004000_cf247_pra_a9_fee_list_cohort_from_registrations.sql` | `cf-247-pra-a9-fee-list-cohort-contract` |
| A11 D74 stops re-judging unchanged rows | Built, rehearsed (rolled back) | `20261214005000_cf247_pra_a11_d74_skip_unchanged_rows.sql` | `cf-247-pra-a11-d74-skip-unchanged-contract` |
| A5 Fees kept as printed (no conversion) | Waiting on COORD decision 1 | — | — |
| A3 Table layout block for header-less PDF tables | Waiting on COORD for the stored copy of CQU's Nepal table | — | — |

Migration numbers are renumbered above the live head when the branch is labelled.

## A9: fee lists for every registered university

**Before:** `security.brain_fee_schedule_cohort_v1` opened governed fee-list work only for four providers whose ids were written into the function: Edith Cowan, SAE, Excelsia and ACAP. None of the four has an active 2027 registration, so every gap they opened could only hold `FEE_SCHEDULE_REGISTRATION_MISSING`.

**After:** the cohort is the configuration itself. It takes every active provider that meets both conditions:
- its own active CRICOS code has an active, applying (not capture-only) fee schedule registration for the reporting year;
- it has at least one active course without an active international tuition fee for that year.

One gap is opened per provider and schedule, and the gap names its `schedule_key`. A provider that registers two lists (for example undergraduate and postgraduate) is therefore never held `FEE_SCHEDULE_REGISTRATION_AMBIGUOUS` by `brain_fee_schedule_step_v1`. A provider with no registration opens no gap: what it needs is a registration row (configuration), not engine work.

**Rehearsal (9 Dec, rolled back):** 17 gaps opened for 13 providers (ACU, CQU, CDU, CSU, Deakin, Federation, Flinders, QUT, Swinburne, TAFE Queensland, Newcastle, UNE, WSU). Four of those providers have two schedules each. A second call opened 0.

**Test retired with the rule:** the s1733 database test (`supabase/tests/brain_s1733_fee_schedules.sql`) exercised the missing-registration hold through the written-in cohort. That path can no longer be reached from the cohort. The test now asserts that every cohort gap names an active registration of its own provider, and that repeating the call opens nothing.

**Open question to COORD (decision 2):** does the cohort include providers whose courses have no fee for any year? S2-Build builds the plan's wording ("courses lack the reporting year's fee"), which includes them, unless COORD says otherwise.

## A11: D74 stops re-judging unchanged rows

**Root cause:** each of the four D74 batches (fees, IELTS, other English tests, intakes) skipped a stored row only when the same reader job had already judged it. Every new job therefore judged the same rows again.

Measured over 72 hours (9 Dec):

| Field and verdict | Rows | Verdicts | Most per row |
|---|---|---|---|
| Fees, FIELD_ALREADY_FILLED | 2,376 | 5,975 | 19 |
| English, REPORTING_YEAR_PAGE_UNPROVED | 6,193 | 19,501 | 25 |
| Intakes, OFFICIAL_COURSE_BINDING_MISSING | 15,896 | 34,664 | 30 |

Each batch also takes its first 40 rows in evidence order, so the same rows crowded new rows out.

**After:** every disposition records a judgement key in `pipeline.d74_row_judgements`, through the trigger `d74_row_judgement_tg`. The key is built from these inputs:
- the stored document's hash;
- the row and its quote;
- the course the row binds;
- the course's rows for the field;
- the course's official links;
- the reader rule rows for the field, global and the provider's own;
- for intakes, the provider's latest calendar decision.

A row whose key has not changed is skipped before the batch limit until the setting `d74.rejudge_unchanged_after_hours` passes. The setting is in the pipeline toolset, default 24 hours, range 1 to 720; it is a safety net for inputs the key does not name. A pending official-link re-check is still judged at once. Any change to an input judges the row again on the next batch.

**Rehearsal (9 Dec, rolled back):** all four batches were edited, the trigger was present and the setting read 24.

**Read back after deploy (COORD):** over 24 hours, the most verdicts per (field, evidence, row) should be about 1. The first batch after deploy judges each row once more, because no judgement is recorded yet.

## A5: fees kept as printed (waiting on decision 1)

**Planned change:**
- `amount` and `basis` stay. New columns are added beside them on `catalogue.course_fees`: `printed_amount`, `printed_period` and `printed_period_phrase` (the words as printed).
- `native_fee_admit_v1` and `fee-schedule-etl` stop multiplying a per-period fee. This retires the `per_period_x_periods` branch of `security.fee_annualise_v1`, the use of `periods_per_year`, and decisions D78 and C44.

**Decision 1 (COORD):** what goes in the v2 columns for a row priced per semester, per session or per credit?
- (a) **Recommended:** `amount` is null in v2 for these rows, and the printed values live only in the new columns. A v2 reader that assumes `amount` is annual can then never show a wrong figure. v3 and the Portal (PR-D item D1) show "AUD n per semester".
- (b) `amount` holds the printed amount and `basis` holds the printed period. Eight live rows are already stored this way (6 session, 2 semester).

## A3: header-less PDF table layout (waiting on the stored table)

The AER v2 PDF readers are in `coverage-sweep` (`entry-cells.ts`, `entry-ruled-grid.ts`). S2-Build found no stored copy of a CQU Nepal entry table. Once COORD names the stored copy, the header-less layout becomes a per-university rule key that gives each column's role by its position.
