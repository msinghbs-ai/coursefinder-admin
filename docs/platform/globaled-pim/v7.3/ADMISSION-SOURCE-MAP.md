# Data admission source map

[msinghbs-ai/Coursefinder-Pilot · d289a72ed](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/d289a72ed8f78be53925ec4766dd61837ecd21dd) · 14 Dec 2026 · [s1954 merge](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2256)

**Start with [the ready queue](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217130000_cf247_s1954_engine_admission_stage_trace.sql#L154), [batch dispatch](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261214220000_cf247_d74_write_once_proved.sql), [the row filter](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217000000_cf247_s1944_engine_proof_to_admission.sql) and [intake decisions](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261213144000_cf247_s1730_d74_verified_intakes.sql).** Compare a claim with the actual batch, row disposition and committed receipt. A diagnostic read today cannot establish page membership at the time of an earlier run.

## Consolidation audit

Reviewed all 25 original sources plus s1954. The four TypeScript files handle different jobs. The 21 original SQL migrations contain 123 explicit function declarations under 118 schema-qualified names. With s1954 there are 127 declarations under 120 names. Counts use line-leading CREATE FUNCTION and CREATE OR REPLACE FUNCTION. They exclude dynamic changes to stored definitions and do not measure live functions. Preserve migration order and historical checksums.

| Repeated name in this set | Definition to start with | Earlier definitions |
|---|---|---|
| admit_ready_tick_v1 | s1954 | s1944, s1945, s1952 |
| admission_cohort_v1 | s1954 | s1950 release 5 |
| proof_admission_measures_v1 | s1945 | s1944 |
| d74_fee_proofs_v1 and d74_fee_batch_v1 | PR-A year and basis update | s1731 |

**One approved change — Engine-AdmissionDecisionConsolidation.** Share the exact registration match where both paths use it. Preserve job/page scope, provider, active status and ambiguous-code holds. The [queue](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217130000_cf247_s1954_engine_admission_stage_trace.sql#L154) aggregates across reader results for an evidence ID. The [writer](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261213144000_cf247_s1730_d74_verified_intakes.sql) evaluates page results, with later changes including [s1828](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261213291000_cf247_s1828_d74_course_code_identity.sql) for configured university codes. A broader fallback in the queue could alter eligibility. Test this distinction before replacing either implementation.

**Separate row matching from reporting limits.** [Fallback settlement](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217130000_cf247_s1954_engine_admission_stage_trace.sql#L311-L325) checks course and ordinal but can use another job. It conflates no prior row with a matched row having a null reason. [Diagnosis](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217130000_cf247_s1954_engine_admission_stage_trace.sql#L367-L381) checks job and ordinal on a capped list without checking the prior course ID there. Check exact membership before clipping display rows. Report a same-job decision, permitted historical reuse and no match separately. Keep receipt and disposition identity even if the reason is null. No new write, retry or admission can follow from a missing decision alone.

### Eight reproducible intake cases

Offline model of the two lookup predicates, not a database replay. Assume the current proof matches. Fix provider, field, year, evidence, job J1, course C1 and ordinal 2. Change one dimension per case. The cap is 50. The diagnostic column covers the same-job prior lookup only. The synthetic cases do not identify the cause for any production key.

| Prior rows, newest first | Settlement match | Diagnostic match | Current fallback state and reason |
|---|---|---|---|
| no prior | no | no | judged / NO_ROW_OFFERED |
| same row with null reason | yes | yes | judged / NO_ROW_OFFERED |
| same row with hold | yes | yes | held / HOLD |
| other course | no | yes | judged / NO_ROW_OFFERED |
| other job | yes | no | held / HOLD |
| other ordinal | no | no | judged / NO_ROW_OFFERED |
| 50 other ordinals followed by the exact row | yes | no | held / HOLD |
| other year | no | no | judged / NO_ROW_OFFERED |

Also test the target proof at position 51, two conflicting codes, two results for the same page, a configured university code without CRICOS, and unchanged or locked values. Changes to writer eligibility, scheduling, backfill or field-proof policy are out of scope. Keep the independent reader, transaction and validator checks.

## Source inventory

Each file appears once below under its primary responsibility. Some migrations also edit earlier functions. Links point to repository source, not a production definition export.

### Read and prove

| Stage | Source | Responsibility |
|---|---|---|
| Worker | [index.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/functions/coverage-sweep/index.ts#L4870) | Coverage sweep orchestration and Layer 3 rule proposal handling. |
| Reader | [ondemand.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/functions/coverage-sweep/ondemand.ts#L438) | Extract intake and fee facts from prepared text. |
| Proof | [d74-proof.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/functions/coverage-sweep/d74-proof.ts#L392) | Check dates, quotations, year and identity. See also printedOn and feeChecks. |
| Layer 3 | [layer3-rules.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/functions/coverage-sweep/layer3-rules.ts#L3) | Propose mapping rules from stored text. This route does not commit catalogue values. |
| Proof key | [20261215070000_cf247_s1897_d74_proof_key_scoped.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261215070000_cf247_s1897_d74_proof_key_scoped.sql) | Scope the proof key. |
| Proof isolation | [20261216010000_cf247_s1915_proof_isolation_one_claim.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261216010000_cf247_s1915_proof_isolation_one_claim.sql) | Isolate one proof claim. |

### Select and settle

| Stage | Source | Responsibility |
|---|---|---|
| Queue and trace | [20261217130000_cf247_s1954_engine_admission_stage_trace.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217130000_cf247_s1954_engine_admission_stage_trace.sql) | Current ready tick, trace capture, intake diagnosis and cohort read in this revision. |
| Gap | [20261216233000_cf247_s1943_engine_admit_what_is_missing.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql#L175) | Check for a target-year fee, dated intake or official link. One intake can satisfy the year-level presence test. |
| Queue filter | [20261217000000_cf247_s1944_engine_proof_to_admission.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217000000_cf247_s1944_engine_proof_to_admission.sql#L26) | Capture proof rows. Restrict writer scope by run, job, field and evidence or course. Also modifies batch functions. |
| Correction | [20261217010000_cf247_s1945_engine_proof_to_admission_correction.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217010000_cf247_s1945_engine_proof_to_admission_correction.sql#L31) | Updated measurements and earlier ready-tick correction. The queue tick was replaced in s1952 and s1954. |
| Queue predecessor | [20261217080000_cf247_s1952_engine_intake_row_identity.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217080000_cf247_s1952_engine_intake_row_identity.sql#L32) | Intake identity change carried into s1954. Use s1954 for the latest queue body. |
| Batch dispatcher | [20261214220000_cf247_d74_write_once_proved.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261214220000_cf247_d74_write_once_proved.sql#L301) | Select proofs, dispatch field batches and record run outcomes. |
| Retry | [20261215030000_cf247_d74_retry_after_hold_clears.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261215030000_cf247_d74_retry_after_hold_clears.sql#L24) | Decide when an earlier refusal can be reconsidered. |
| Pending proof | [20261216120000_cf247_s1926_proof_pending_rejudge.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261216120000_cf247_s1926_proof_pending_rejudge.sql#L10) | Retry jobs after proof availability changes. |

### Write each field

| Stage | Source | Responsibility |
|---|---|---|
| Intakes | [20261213144000_cf247_s1730_d74_verified_intakes.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261213144000_cf247_s1730_d74_verified_intakes.sql#L246) | Original intake writer. Also defines page identity, batch read-back and pending validation. |
| English and fees | [20261213144500_cf247_s1731_d74_verified_fees_english.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261213144500_cf247_s1731_d74_verified_fees_english.sql#L254) | English batch and original fee implementation. |
| Tuition updates | [20261214011100_cf247_pra_a4_a5_a11_fees_year_basis_skip.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261214011100_cf247_pra_a4_a5_a11_fees_year_basis_skip.sql#L484) | Revised fee writer, year and basis checks and unchanged-row handling. |
| Links | [20261215040000_cf247_v72_unifinder_link_writer.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261215040000_cf247_v72_unifinder_link_writer.sql#L470) | Official course link admission and refusal checks. |
| Descriptions | [20261215060000_cf247_v72_unifinder_writers_descriptions.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261215060000_cf247_v72_unifinder_writers_descriptions.sql#L147) | Description proof and batch writer. |
| Dates and duration | [20261214012200_cf247_pra_a7_d74_deadline_duration_writers.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261214012200_cf247_pra_a7_d74_deadline_duration_writers.sql#L170) | Application deadline and duration batches. |
| Academic entry | [20261119052500_cf247_s741_aer_matrix_completion_clauses_course_link.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261119052500_cf247_s741_aer_matrix_completion_clauses_course_link.sql#L17) | Provider matrix processing and course linkage. |
| Entry retention | [20261217100000_cf247_s1953_engine_entry_row_persistence.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217100000_cf247_s1953_engine_entry_row_persistence.sql#L34) | Keep approved entries during replacement review. |
| Scholarships | [20261214131000_cf247_scholarship_award_read.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261214131000_cf247_scholarship_award_read.sql#L200) | Award extraction checks and result recording. |

### Validate and observe

| Stage | Source | Responsibility |
|---|---|---|
| Validator | [20261217050000_cf247_s1951_engine_validator_batch_bound.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217050000_cf247_s1951_engine_validator_batch_bound.sql#L10) | Bounded post-write validation tick. Separate from the reader. |
| Trace | [20261217030000_cf247_s1947_engine_admission_observability.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217030000_cf247_s1947_engine_admission_observability.sql#L79) | Admission events, redaction and diagnostic reads. |
| Cohort | [20261217110000_cf247_s1950_r5_admission_effects.sql](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d289a72ed8f78be53925ec4766dd61837ecd21dd/supabase/migrations/20261217110000_cf247_s1950_r5_admission_effects.sql#L8) | Earlier cohort read replaced by s1954. |

## Separate S2 preview

[Isolated branch](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/s2-admission-shadow/engine-admission-shadow-preview/tools/admission-shadow-preview) · [Direct S2 return](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/s2-admission-shadow/engine-admission-shadow-preview/tools/admission-shadow-preview/S2-ADMISSION-SHADOW-TO-SS-PROGRAMME-CONTROL.md). The preview compares a frozen snapshot in a local process. S1-Build owns integration. No production writer is connected.
