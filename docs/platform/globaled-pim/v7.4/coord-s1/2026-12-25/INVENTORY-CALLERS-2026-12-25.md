# Inventory re-run: caller of each object COORD-S1 has not yet classed (release 204 §8 (iii) and (iv); S1-Build, 25 Dec 2026 16:5x AEDT)

Read-only. Live reads on `fxcwkweaxjtknorudmwp` at about 05:55Z (function bodies in `pg_proc`, non-internal triggers in `pg_trigger`, `cron.job`, `pipeline.automation_catalogue`) and `git grep` of Pilot main f6b5936d (`supabase/functions`, `src`, `scripts`, `.github`). "Schedule: none" means no `cron.job` command and no catalogue row names it. Classes here are **proposals**; COORD-S1 confirms, and the classes go into the reviewed `INVENTORY.csv` only inside the Untether-Cutover PR (§8).

## (iii) UNPLACED objects not classed in §8 (i) and (ii)

| Object | Caller (trigger, route, screen or none) | Proposed class |
|---|---|---|
| `public.svc_fee_schedule_same_copy_v1` | route: edge function `fee-schedule-etl` (service entry); no SQL caller; schedule none | CORE (fee schedule reader's same-copy check, service entry) |
| `security.fee_schedule_same_copy_v1` | route: `public.svc_fee_schedule_apply`, `public.svc_fee_schedule_same_copy_v1` | CORE (helper of the fee schedule writer) |
| `security.fee_schedule_copy_form_ok_v1` | route: `public.svc_fee_schedule_apply_verified_v1` (called by `fee-schedule-etl`), `security.brain_fee_schedule_step_v1` | CORE (helper of the fee schedule writer) |
| `security.course_coverage_mark_new_v1` | trigger: `course_coverage_mark_ins` and `course_coverage_mark_upd` on `course_fees`, `course_intakes`, `course_links`, `course_english_requirements` | CORE (coverage freshness, s2168) |
| `security.course_coverage_mark_old_v1` | trigger: `course_coverage_mark_del` on the same four tables | CORE |
| `security.course_coverage_mark_row_v1` | trigger: `course_coverage_mark` on `admit_now_units`, `course_archives` | CORE |
| `pipeline.course_coverage_marks` | written by the three triggers above and by `course_offering_read_v1`, `course_offering_outcome_release_v1`, `layer4_course_offering_inbox_decide_v1`; read by `course_coverage_build_v1` (its cron job `course-coverage-build` is **off**) | CORE (note: its reader's schedule is off) |
| `security.aer_rule_sources_sync_v1` | route: `security.admit_now_aer_v1` (Admit now field aer, via `admit_now_field_chunk_v1`) and `security.unifinder_run_v1` | CORE |
| `pipeline.course_offering_items` | `course_offering_absence_sync_v1`, `course_offering_outcome_release_v1`, `course_offering_read_v1` and the four `layer4_course_offering_inbox_*` functions (Layer 4 screen) | CORE (with the routes §8 (i) made CORE) |
| `pipeline.course_offering_readings` | `course_offering_read_v1`, `layer4_course_offering_inbox_detail_v1` | CORE |
| setting `pipeline.gap.pair_error_sample` | read by `security.gap_controller_tick_v2`, called by `security.gap_controller_tick_v1`; schedule none found | CORE if the gap controller is CORE (it is in the reviewed copy); the generator's RETIRE follows only from no static schedule |

The other UNPLACED rows of the re-run file are the s2185 helpers and `value_withdraw_v1`, which §8 (i) already classes CORE.

## (iv) The 37 class changes: old class → generator class, with the caller

| Object | Reviewed → now | Caller | Proposed class |
|---|---|---|---|
| `public.svc_entry_matrix_next` | UNPLACED → RETIRE | edge function `coverage-sweep`; `security.governed_aer_close_snapshot_v1` (via `public.admin_governed_action`); register: retiring (replaced by `admit_now_aer_v1`, s2174) | RETIRE (the model-as-value entry reader, release 168 (d)) |
| `security.aer_container_admit_v1` | RETIRE → CORE | `security.admit_now_aer_v1` | CORE |
| `security.aer_container_submit_v1` | RETIRE → CORE | `security.admit_now_aer_v1` | CORE |
| `security.aer_decision_adapter_v1` | RETIRE → UNPLACED | `security.admit_now_aer_v1` (native-rules decider), `security.aer_decision_adapter_run_v1` (no caller) | CORE (A3 registered adapter path) |
| `security.aer_letter_grade_ok_v1` | RETIRE → UNPLACED | `security.aer_decision_adapter_v1` | CORE (helper of the adapter) |
| `security.brain_fee_schedule_hold_v1` | RETIRE → UNPLACED | `security.brain_fee_schedule_step_v1` | follows `brain_fee_schedule_step_v1` |
| `security.brain_fee_schedule_step_v1` | RETIRE → UNPLACED | `security.brain_governed_classes_v2` (via `_v1`), `security.fee_schedule_copy_form_ok_v1` (name only); schedule none | COORD-S1 to decide: CORE if the governed brain classes stay, else RETIRE with them |
| `security.d74_course_pages_v1` | CONFIG-SOURCE → CORE | the D74 proof functions (intake, fee, English, duration, deadline), `admit_ready_tick_v1`, `admit_cricos_courses_v1`, mapping census and sample routes | CORE |
| `security.field_closure_admitted_v1` | RETIRE → CORE | `course_coverage_build_v1`, `gap_closure_course_v1`, `gap_closure_summary_v1`, `gap_controller_tick_v2`, `gap_decide_v1` | CORE |
| `security.gap_cause_changed_at_v1` | RETIRE → UNPLACED | `gap_reevaluate_v2`, `unifinder_candidates_v1`, `brain_fee_schedule_step_v1` | CORE |
| `security.mapping_module_rollback_v1` | CORE → RETIRE | none (no SQL, code or schedule caller); register: retiring, replaced by `_v2` (s2180 GATE-05) | RETIRE |
| settings `pipeline.aer.adapter_*` (13: gpa_max, label_words, percentage_min, qualification_max_chars, rule_english_on, rule_identity_on, rule_label_on, rule_numeric_on, rule_one_qualification_on, rule_plausible_on, rule_qualification_scale_on, rule_quote_on, scale_min_share) | RETIRE → CORE | read by `security.aer_decision_adapter_v1` | CORE (follow the adapter) |
| setting `pipeline.aer_container.job_items_max` | RETIRE → CORE | `security.aer_container_submit_v1` | CORE |
| settings `pipeline.entry.matrix_max_rows_per_page`, `entry.matrix_max_tokens`, `entry.matrix_slice_chars`, `entry.matrix_slice_concurrency`, `entry.pdf_max_pages` | CORE → RETIRE | `public.svc_entry_matrix_next` (and `matrix_max_rows_per_page` also `public.svc_reader_qualify_next`, edge function `coverage-sweep`) | RETIRE with `svc_entry_matrix_next`, except `entry.matrix_max_rows_per_page`, which stays CORE while `svc_reader_qualify_next` reads it |
| setting `pipeline.fee_schedule.lost_reply_after_minutes` | RETIRE → CORE | `security.brain_fee_schedule_step_v1` | follows `brain_fee_schedule_step_v1` |
| setting `pipeline.reading.entry_det_only_lease_on` | CORE → RETIRE | `public.svc_entry_matrix_next` | RETIRE |
| `pipeline.aer_adapter_decisions` | RETIRE → UNPLACED | `admit_now_aer_v1`, `aer_decision_adapter_v1` | CORE |
| `pipeline.aer_container_outcomes` | RETIRE → CORE | `admit_now_aer_v1`, `aer_container_admit_v1` | CORE |
| `pipeline.aer_qualification_scales` | RETIRE → CORE | `aer_decision_adapter_v1` | CORE |
| `pipeline.aer_row_rules` | RETIRE → UNPLACED | `aer_decision_adapter_v1` | CORE (note: a table of row rules read by engine code; COORD-S1 to confirm it holds no catalogue value) |
| `pipeline.brain_fee_schedule_course_holds` | RETIRE → UNPLACED | `security.brain_fee_schedule_hold_v1` | follows `brain_fee_schedule_step_v1` |

Counted: 11 functions, 21 settings (13 + 1 + 5 + 1 + 1), 5 tables = 37.
