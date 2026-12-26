# Untether-Cutover: inventory re-run and difference list (S1-Build, 26 Dec 2026, 15:47 AEDT)

COORD-S1 release 243 §3. Read-only. Live snapshot 2026-12-26T04:42Z (Untether inventory run 51898160276, Pilot branch `s1-build/untether-cutover` with the keep list of releases 243 and 244 and the named-document check), compared with the reviewed copy `docs/platform/v743-untether/INVENTORY.csv` on admin main. Object names only. The full re-run is on the Pilot branch `untether-inventory-snapshot` (commit 2d8a2436).

## Counts

| | Reviewed copy | This re-run |
|---|---:|---:|
| Objects | 10,605 | 10,696 |
| CORE | 5,661 | 6,087 |
| CONSUMER | 128 | 128 |
| ADMIN-READ | 387 | 389 |
| REGISTER | 96 | 96 |
| CONFIG-SOURCE | 215 | 210 |
| RETIRE | 2,062 | 1,521 |
| CORE-GAP | 6 | 6 |
| UNPLACED | 2,050 | 2,259 |

New objects: 91. Removed: 0. Class changes: 584.

Why a class changed:

- **keep list**: a reviewed disposition from CUTOVER-READINESS.md and its 15:45 addendum.
- **named-in-use**: named in the on-demand mandate, the pipeline guide, a lane mailbox of the last 30 days or Pilot CLAUDE.md, with no register replacement. These are UNPLACED, not RETIRE.
- **follows**: a knock-on of those two through callers and settings, or a change made by pull requests merged since the reviewed copy. This run does not separate the two.

| Why | From → to | Kind | Objects |
|---|---|---|---:|
| follows | RETIRE → CORE | setting | 203 |
| named-in-use | RETIRE → UNPLACED | function | 89 |
| follows | RETIRE → UNPLACED | function | 82 |
| follows | RETIRE → CORE | function | 58 |
| keep list | RETIRE → CORE | function | 48 |
| follows | RETIRE → UNPLACED | table | 27 |
| follows | RETIRE → CORE | table | 22 |
| keep list | UNPLACED → CORE | function | 13 |
| follows | RETIRE → CORE | spec | 12 |
| follows | CORE → RETIRE | setting | 6 |
| keep list | RETIRE → CORE | setting | 5 |
| follows | UNPLACED → CORE | job | 4 |
| keep list | CONFIG-SOURCE → CORE | edge_function | 3 |
| follows | RETIRE → ADMIN-READ | function | 2 |
| keep list | CONFIG-SOURCE → CORE | function | 2 |
| named-in-use | RETIRE → UNPLACED | table | 2 |
| keep list | RETIRE → CORE | edge_function | 1 |
| named-in-use | RETIRE → UNPLACED | edge_function | 1 |
| follows | UNPLACED → RETIRE | function | 1 |
| follows | CONFIG-SOURCE → CORE | function | 1 |
| follows | CORE → RETIRE | function | 1 |
| named-in-use | RETIRE → UNPLACED | view | 1 |

## Objects that moved towards RETIRE (review these first)

| Kind | Object | From → to | Rule |
|---|---|---|---|
| function | `public.svc_entry_matrix_next(integer)` | UNPLACED → RETIRE | register |
| function | `security.mapping_module_rollback_v1(uuid,text,text)` | CORE → RETIRE | register |
| setting | `pipeline.entry.matrix_max_rows_per_page` | CORE → RETIRE | used-by-retired |
| setting | `pipeline.entry.matrix_max_tokens` | CORE → RETIRE | used-by-retired |
| setting | `pipeline.entry.matrix_slice_chars` | CORE → RETIRE | used-by-retired |
| setting | `pipeline.entry.matrix_slice_concurrency` | CORE → RETIRE | used-by-retired |
| setting | `pipeline.entry.pdf_max_pages` | CORE → RETIRE | used-by-retired |
| setting | `pipeline.reading.entry_det_only_lease_on` | CORE → RETIRE | used-by-retired |
| function | `security.layer4_course_offering_inbox_counts_v1()` | new → RETIRE | unused |
| function | `security.layer4_course_offering_inbox_decide_v1(text,text,text,text)` | new → RETIRE | unused |
| function | `security.layer4_course_offering_inbox_page_v1(jsonb)` | new → RETIRE | unused |
| function | `security.layer4_course_offering_kind_v1()` | new → RETIRE | unused |

## New objects since the reviewed copy

| Kind | Object | Class | Rule |
|---|---|---|---|
| function | `public.svc_fee_schedule_same_copy_v1(text,integer,text,text,text)` | UNPLACED | none |
| function | `public.svc_untether_phase4_cases_store_v1(bigint,text,text,jsonb)` | UNPLACED | named-in-use |
| function | `security.admit_now_aer_v1(uuid)` | CORE | module |
| function | `security.aer_mapping_draft_decide_v1(uuid,text,text)` | CORE | module |
| function | `security.aer_rule_sources_sync_v1(uuid)` | UNPLACED | none |
| function | `security.course_coverage_mark_new_v1()` | UNPLACED | none |
| function | `security.course_coverage_mark_old_v1()` | UNPLACED | none |
| function | `security.course_coverage_mark_row_v1()` | UNPLACED | none |
| function | `security.course_offering_absence_sync_v1(bigint)` | UNPLACED | none |
| function | `security.course_offering_outcome_release_v1(bigint[],text)` | UNPLACED | named-in-use |
| function | `security.course_offering_read_v1(uuid)` | UNPLACED | named-in-use |
| function | `security.course_under_a_year_v1(uuid)` | UNPLACED | none |
| function | `security.d74_binding_absent_reasons_v1()` | CORE | module |
| function | `security.d74_inactive_course_reason_v1(uuid,uuid,text)` | CORE | module |
| function | `security.evidence_close_v1(uuid[],text)` | UNPLACED | named-in-use |
| function | `security.evidence_linked_v1(uuid[])` | CORE | module |
| function | `security.evidence_object_readback_v1(uuid)` | CORE | module |
| function | `security.fee_headline_current_v1(uuid,integer,jsonb)` | UNPLACED | none |
| function | `security.fee_schedule_copy_form_ok_v1(text,text)` | UNPLACED | none |
| function | `security.fee_schedule_same_copy_v1(uuid,text,text)` | UNPLACED | none |
| function | `security.intake_named_campus_v1(uuid,text)` | UNPLACED | none |
| function | `security.layer4_course_offering_inbox_counts_v1()` | RETIRE | unused |
| function | `security.layer4_course_offering_inbox_decide_v1(text,text,text,text)` | RETIRE | unused |
| function | `security.layer4_course_offering_inbox_detail_v1(text)` | CONFIG-SOURCE | literals |
| function | `security.layer4_course_offering_inbox_page_v1(jsonb)` | RETIRE | unused |
| function | `security.layer4_course_offering_kind_v1()` | RETIRE | unused |
| function | `security.mapping_module_rollback_v2(uuid,text,integer,text)` | CORE | module |
| function | `security.provider_country_currency_v1(uuid)` | UNPLACED | none |
| function | `security.provider_country_registers_v1(uuid)` | UNPLACED | none |
| function | `security.refresh_revision_hold_stale_v1(uuid,timestamp with time zone)` | UNPLACED | none |
| function | `security.refresh_revision_readback_v1(uuid)` | UNPLACED | none |
| function | `security.untether_phase4_run_cases_v1(bigint)` | UNPLACED | named-in-use |
| function | `security.value_restore_v1(bigint[],text,text)` | CORE | disposition |
| function | `security.value_withdraw_v1(text,uuid[],text,text,text,uuid)` | CORE | disposition |
| setting | `pipeline.admit_now.aer_read_checks` | CORE | settings |
| setting | `pipeline.entry.scale_max` | CORE | settings |
| setting | `pipeline.gap.pair_error_sample` | CORE | settings |
| setting | `pipeline.govern.withdraw_max_rows` | CORE | settings |
| setting | `pipeline.publish.revision_close_batch` | CORE | settings |
| spec | `tests/uat/cf-247-s2168-coverage-freshness-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2169-evidence-refresh-fee-copies-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2170-capture-landing-host-robots-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2171-phase4-run-publishes-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2172-reslice-harness-tag-boundary-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2173-evidence-refresh-fixes-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2174-admit-now-field-aer-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2175-aer-sources-rule-key-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2176-unifinder-aer-mapping-drafts-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2177-evidence-close-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2178-offering-year-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2179-offering-absence-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2180-untether-equivalence-post-run4-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2181-value-withdraw-route-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2182-untether-equivalence-t07-t09-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2183-untether-equivalence-t10-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2184-untether-equivalence-t12-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2185-untether-equivalence-post-run5-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2186-untether-equivalence-gate-c-proof-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2188-untether-equivalence-fee-boundary-proof-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2189-fee-not-fee-year-key-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2189-untether-core-header-block-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2191-untether-core-html-own-header-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2192-untether-core-english-ambiguous-overall-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2195-unifinder-gateway-cascade-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-s2197-untether-cutover-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-gate-01-05-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-gate-03-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-gate-04-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-gate-cases-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-identity-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-maint-06-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t04-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t06-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t07-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t08-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t09-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t10-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t12-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t13-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t14-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t17-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t18-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t19-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-acceptance-t20-contract.spec.mjs` | CORE | spec |
| spec | `tests/uat/cf-247-untether-equivalence-contract.spec.mjs` | CORE | spec |
| table | `pipeline.aer_mapping_drafts` | CORE | module |
| table | `pipeline.course_coverage_marks` | UNPLACED | none |
| table | `pipeline.course_offering_items` | UNPLACED | none |
| table | `pipeline.course_offering_readings` | UNPLACED | none |
| table | `pipeline.refresh_revision_holds` | UNPLACED | none |
| table | `pipeline.untether_phase4_run_cases` | UNPLACED | none |

## Every class change

| Kind | Object | From → to | Why |
|---|---|---|---|
| edge_function | `fee-schedule-etl` | CONFIG-SOURCE → CORE | keep list |
| edge_function | `ondemand-crawl` | CONFIG-SOURCE → CORE | keep list |
| edge_function | `ondemand-reader-callback` | CONFIG-SOURCE → CORE | keep list |
| edge_function | `ondemand-run` | RETIRE → CORE | keep list |
| edge_function | `provider-contact-discover-scheduled` | RETIRE → UNPLACED | named-in-use |
| function | `pipeline.svc_pilot_submit_nonce(text,jsonb)` | UNPLACED → CORE | keep list |
| function | `public.admin_coverage_telemetry_v1(jsonb)` | RETIRE → UNPLACED | named-in-use |
| function | `public.admin_enrich_requeue_v1(text,jsonb)` | RETIRE → UNPLACED | named-in-use |
| function | `public.admin_intake_date_withdraw_v1(uuid[],text)` | RETIRE → UNPLACED | named-in-use |
| function | `public.admin_link_refresh_read()` | RETIRE → UNPLACED | named-in-use |
| function | `public.admin_reader_rule_drafts_v1(text,jsonb)` | RETIRE → CORE | keep list |
| function | `public.ondemand_api_v1(text,text,jsonb)` | RETIRE → CORE | keep list |
| function | `public.provider_contact_acquisition_provider_service(text)` | RETIRE → UNPLACED | follows |
| function | `public.provider_contact_profile_finish_claim_service(uuid,uuid,text,text)` | RETIRE → UNPLACED | follows |
| function | `public.provider_contact_profiles_claim_service(uuid,integer,integer)` | RETIRE → UNPLACED | follows |
| function | `public.provider_contact_source_service(uuid,uuid,text,text)` | RETIRE → UNPLACED | follows |
| function | `public.svc_basic_admit_now_v1(text,jsonb)` | RETIRE → CORE | keep list |
| function | `public.svc_cf245_capture_coverage_snapshot()` | RETIRE → UNPLACED | named-in-use |
| function | `public.svc_cf245_refresh_hourly_admin_cache()` | RETIRE → UNPLACED | named-in-use |
| function | `public.svc_cf245_replay_observed_coursefacts(integer,boolean,uuid)` | RETIRE → UNPLACED | named-in-use |
| function | `public.svc_enrich_ai_next(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `public.svc_entry_matrix_next(integer)` | UNPLACED → RETIRE | follows |
| function | `public.svc_module_compare_submit_v1(uuid,integer,text,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `public.svc_sync_refresh_request_v1(text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `publishing.course_publication_readiness_v1(uuid,text)` | RETIRE → UNPLACED | follows |
| function | `publishing.set_course_publication_v1(uuid,text,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.admin_enrichment_operations_read(jsonb)` | RETIRE → UNPLACED | named-in-use |
| function | `security.admit_course_missing_v1(uuid,integer)` | RETIRE → CORE | follows |
| function | `security.admit_fees_english_tick_v2()` | RETIRE → UNPLACED | named-in-use |
| function | `security.admit_field_candidates_v1(integer,integer)` | RETIRE → CORE | follows |
| function | `security.admit_intake_candidates_v1(integer,integer)` | RETIRE → CORE | follows |
| function | `security.admit_intakes_tick_v2()` | RETIRE → UNPLACED | named-in-use |
| function | `security.admit_job_courses_v1(uuid,uuid,text)` | RETIRE → CORE | follows |
| function | `security.admit_job_fingerprint_v1(uuid,uuid,text,integer,text)` | RETIRE → CORE | follows |
| function | `security.admit_job_record_v1(uuid,uuid,text,integer,jsonb,integer,text)` | RETIRE → CORE | follows |
| function | `security.admit_job_resting_v1(uuid,uuid,text,integer,text)` | RETIRE → CORE | follows |
| function | `security.admit_jobs_missing_v1(uuid,uuid[],text,integer,text)` | RETIRE → CORE | follows |
| function | `security.admit_judged_requeue_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.admit_ready_backfill_v1(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.admit_reprepare_covered_v1(uuid,text,integer,integer,uuid)` | RETIRE → CORE | follows |
| function | `security.admit_reprepare_stale_mapping_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.aer_closure_evidence_v1(text,uuid,uuid,text,text,text)` | RETIRE → CORE | follows |
| function | `security.aer_container_admit_v1(uuid)` | RETIRE → CORE | follows |
| function | `security.aer_container_submit_v1(uuid[],text,text)` | RETIRE → CORE | keep list |
| function | `security.aer_current_findings_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_decision_adapter_caller_v1()` | UNPLACED → CORE | keep list |
| function | `security.aer_decision_adapter_run_v1(integer)` | RETIRE → CORE | keep list |
| function | `security.aer_decision_adapter_v1(uuid)` | RETIRE → CORE | keep list |
| function | `security.aer_fingerprint_v1(uuid,uuid,text,text,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.aer_letter_grade_ok_v1(text,text[])` | RETIRE → UNPLACED | follows |
| function | `security.aer_machine_admit_v1(uuid,text)` | RETIRE → CORE | follows |
| function | `security.aer_machine_check_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.aer_machine_history_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_machine_run_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.aer_machine_suspend_check_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_machine_validate_v1()` | RETIRE → CORE | follows |
| function | `security.aer_matrix_machine_admit_v1(uuid,text)` | RETIRE → CORE | follows |
| function | `security.aer_matrix_machine_check_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.aer_matrix_machine_effective_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_matrix_machine_exclusions_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.aer_matrix_machine_run_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_matrix_machine_validate_v1()` | RETIRE → CORE | follows |
| function | `security.aer_matrix_machine_withdraw_v1(uuid,text)` | RETIRE → CORE | keep list |
| function | `security.aer_measures_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_partial_admit_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.aer_provider_states_v1()` | RETIRE → UNPLACED | follows |
| function | `security.aer_quote_has_value_v1(text,text,numeric)` | RETIRE → UNPLACED | follows |
| function | `security.aer_reconcile_v1(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.aer_resolver_coverage_v1(text[])` | RETIRE → UNPLACED | named-in-use |
| function | `security.aer_run_cause_v1(text,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.aer_run_shape_v1(text,text,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.aer_table_mapping_save_v1(uuid,uuid,text,jsonb,text,text)` | UNPLACED → CORE | keep list |
| function | `security.aer_validation_renew_v1(text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.aer_weekly_text_v1(jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.ai_route_v1(text)` | UNPLACED → CORE | keep list |
| function | `security.api_usage_coverage_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.authorised_key_scope_set_v1(uuid,text,text,uuid[],text,timestamp with time zone,jsonb,text)` | RETIRE → CORE | follows |
| function | `security.binding_remediation_apply_v1(uuid,jsonb,integer,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.binding_remediation_lift_v1(uuid,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.brain_attempts_before_requeue_v1(bigint,integer)` | RETIRE → UNPLACED | follows |
| function | `security.brain_d63_adopted_v1(bigint)` | RETIRE → UNPLACED | follows |
| function | `security.brain_fee_schedule_cohort_v1()` | RETIRE → UNPLACED | follows |
| function | `security.brain_fee_schedule_hold_v1(bigint,uuid,integer,text)` | RETIRE → UNPLACED | follows |
| function | `security.brain_fee_schedule_step_v1(bigint,text)` | RETIRE → UNPLACED | follows |
| function | `security.brain_governed_classes_v2(integer,text[],integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.brain_qualification_receipt_v1(bigint,boolean)` | RETIRE → CORE | follows |
| function | `security.brain_requeued_at_v1(bigint)` | RETIRE → UNPLACED | follows |
| function | `security.brain_stored_read_v1(bigint)` | RETIRE → ADMIN-READ | follows |
| function | `security.bulk_admit_next_check_v1(timestamp with time zone,integer)` | RETIRE → CORE | follows |
| function | `security.bulk_admit_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.bulk_admit_v1(jsonb,text)` | RETIRE → CORE | follows |
| function | `security.bulk_bound_page_v1(uuid,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.bulk_view_query_v1(text,text)` | RETIRE → UNPLACED | follows |
| function | `security.c23_batch_check_v2(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.c23_progress_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.c23_record_v2(integer,numeric)` | RETIRE → UNPLACED | named-in-use |
| function | `security.c23_replacement_v1(text,uuid)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_date_form_rx_v1(text)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_date_forms_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_date_parts_v1(text,text[])` | RETIRE → UNPLACED | follows |
| function | `security.calendar_date_rx_v1(text[])` | RETIRE → UNPLACED | follows |
| function | `security.calendar_decision_record_evidence_v1(uuid,integer,text,jsonb,text,text,uuid)` | RETIRE → CORE | keep list |
| function | `security.calendar_decision_record_v1(uuid,integer,text,jsonb,text,text)` | RETIRE → CORE | keep list |
| function | `security.calendar_fact_source_register_v1(uuid,text,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.calendar_gap_decision_v1(uuid,integer)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_gap_open_v1(uuid,integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.calendar_gap_periods_v1(text,jsonb,integer)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_gap_source_v1(uuid,integer)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_gap_step_v1(bigint,text)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_qualify_withdraw_v1(uuid,text,uuid,boolean)` | RETIRE → CORE | follows |
| function | `security.calendar_quotes_printed_v1(text,jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_source_linked_from_own_v1(uuid,text)` | RETIRE → UNPLACED | follows |
| function | `security.calendar_year_heading_v1(uuid,text,integer)` | RETIRE → UNPLACED | follows |
| function | `security.companion_sync_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.consumer_api_rebaseline_v1(text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_archive_reconcile_v1(boolean)` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_archive_service_v1(uuid[],text,text,boolean,text)` | UNPLACED → CORE | keep list |
| function | `security.course_code_in_url_v1(text,text[])` | RETIRE → UNPLACED | follows |
| function | `security.course_code_patterns_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.course_coverage_build_v1()` | CONFIG-SOURCE → CORE | keep list |
| function | `security.course_fact_correct_reverse_v1(bigint,text)` | RETIRE → CORE | keep list |
| function | `security.course_fact_correct_v1(text,uuid,jsonb,uuid,text,text,text,text)` | RETIRE → CORE | keep list |
| function | `security.course_fee_year_relabel_reverse_v1(bigint[],text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_held_v1(uuid)` | UNPLACED → CORE | keep list |
| function | `security.course_link_reverse_tick_v1(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_link_search_enqueue_v1(uuid)` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_offering_hold_v1(uuid[],jsonb,text,text)` | RETIRE → CORE | keep list |
| function | `security.course_offering_release_v1(uuid[],text,text)` | RETIRE → UNPLACED | follows |
| function | `security.course_page_bind_copy_revert_v1(bigint,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_page_bind_copy_v1(uuid,uuid,text,text)` | RETIRE → CORE | keep list |
| function | `security.course_page_cycle_fc_at_v1(text)` | RETIRE → UNPLACED | follows |
| function | `security.course_page_cycle_hold_v1(uuid,uuid,integer,text,jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.course_page_cycle_link_v1(uuid)` | RETIRE → CORE | follows |
| function | `security.course_page_cycle_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.course_page_cycle_view_v1(uuid,text,integer)` | RETIRE → UNPLACED | follows |
| function | `security.course_page_link_matches_store_v1(uuid,uuid)` | RETIRE → CORE | follows |
| function | `security.course_page_rebind_v1(uuid,text,text,text)` | RETIRE → CORE | keep list |
| function | `security.course_page_rebind_v2(uuid,text,text,text)` | RETIRE → CORE | keep list |
| function | `security.course_page_refind_pages_v1(uuid,text[],jsonb,text[],boolean)` | RETIRE → UNPLACED | follows |
| function | `security.course_page_refind_report_v1(uuid)` | RETIRE → CORE | keep list |
| function | `security.course_page_refind_reverse_v1(bigint,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.course_page_refind_v1(uuid,text,boolean,text)` | RETIRE → CORE | keep list |
| function | `security.course_previous_year_supersede_v1(uuid[])` | UNPLACED → CORE | keep list |
| function | `security.course_restore_service_v1(uuid[],text,text)` | RETIRE → CORE | keep list |
| function | `security.course_term_row_proof_v1(text,jsonb,text[],integer,date)` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_authorised_scope_set_v1(uuid,text,uuid[],text,timestamp with time zone,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_build_declare_v1(text,boolean)` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_build_drift_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_build_manifest_v1()` | RETIRE → CORE | follows |
| function | `security.d74_course_monitor_recheck_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_course_pages_v1(uuid,uuid)` | CONFIG-SOURCE → CORE | follows |
| function | `security.d74_delivery_batch_v1(uuid,uuid,integer,integer)` | RETIRE → CORE | follows |
| function | `security.d74_descriptions_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_duration_batch_v1(uuid,uuid,integer,integer)` | RETIRE → CORE | follows |
| function | `security.d74_duration_proofs_from_candidates_v1(uuid,uuid,integer)` | RETIRE → CORE | follows |
| function | `security.d74_duration_proofs_pick_v1(uuid,uuid,integer)` | RETIRE → CORE | follows |
| function | `security.d74_english_proofs_v1(uuid,uuid,integer)` | RETIRE → CORE | follows |
| function | `security.d74_extra_candidates_v1(integer,integer)` | RETIRE → CORE | follows |
| function | `security.d74_extra_fields_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_field_candidates_v1(integer,integer)` | RETIRE → CORE | follows |
| function | `security.d74_fields_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_hold_cohort_read_v1(bigint)` | RETIRE → ADMIN-READ | follows |
| function | `security.d74_intake_candidates_v1(integer,integer)` | RETIRE → CORE | follows |
| function | `security.d74_intakes_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_job_judged_v1(uuid,uuid,text,integer,jsonb,text)` | RETIRE → CORE | follows |
| function | `security.d74_job_read_active_module_v1(uuid,uuid,text)` | RETIRE → CORE | follows |
| function | `security.d74_job_settled_v1(uuid,uuid,text,integer,text)` | RETIRE → CORE | follows |
| function | `security.d74_link_batch_v1(uuid,integer,integer)` | RETIRE → CORE | follows |
| function | `security.d74_links_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_promote_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_proof_compare_rows_v1(uuid,uuid,text,integer)` | RETIRE → CORE | follows |
| function | `security.d74_proof_compare_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_proof_compare_v1(uuid,uuid,text,integer)` | RETIRE → CORE | follows |
| function | `security.d74_proof_prove_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.d74_ready_rows_v1(uuid,uuid,text,integer,text)` | RETIRE → CORE | follows |
| function | `security.d74_receipt_withdraw_v1(bigint[],text,text)` | RETIRE → CORE | keep list |
| function | `security.d74_tick_stall_v1(text,integer,integer,integer,timestamp with time zone,jsonb)` | RETIRE → CORE | follows |
| function | `security.d74_write_refusals_fp_v1(uuid,uuid,text,integer)` | RETIRE → CORE | follows |
| function | `security.d74_write_run_record_v1(text,timestamp with time zone,jsonb)` | RETIRE → CORE | follows |
| function | `security.declared_view_capture_due_v1(uuid,text,integer)` | RETIRE → CORE | keep list |
| function | `security.declared_view_capture_v1(uuid,uuid,text,integer,text)` | RETIRE → CORE | keep list |
| function | `security.declared_view_prepare_v1(text,integer,jsonb)` | RETIRE → CORE | keep list |
| function | `security.declared_view_url_v1(uuid,text,integer)` | UNPLACED → CORE | keep list |
| function | `security.english_test_named_block_v1(text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.enrich_lease_dead_release_v1(uuid,text,text,uuid)` | RETIRE → UNPLACED | named-in-use |
| function | `security.enrich_unit_costs_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.fee_course_pages_enqueue_v1()` | RETIRE → UNPLACED | follows |
| function | `security.fee_course_pages_inputs_fp_v1()` | RETIRE → UNPLACED | follows |
| function | `security.fee_first_year_correct_v1(uuid,integer,integer,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.fee_readback_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.fee_reader_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.fee_schedule_register_v1(uuid,text,integer,text,text,text,text,text,text)` | RETIRE → CORE | keep list |
| function | `security.fee_schedule_register_v2(uuid,text,integer,text,text,text,text,text,text,text[])` | RETIRE → CORE | keep list |
| function | `security.fee_schedule_registration_amount_header_set_v1(text,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.fee_schedule_registration_period_set_v1(text,text,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.fee_short_course_basis_correct_v1(uuid[],text,boolean)` | RETIRE → UNPLACED | named-in-use |
| function | `security.feed_link_admit_v1(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.fid_det_status_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.field_absence_classify_v1(bigint)` | UNPLACED → CORE | keep list |
| function | `security.field_closure_admitted_v1(uuid,text,integer)` | RETIRE → CORE | follows |
| function | `security.field_closure_held_v1(uuid,text)` | RETIRE → UNPLACED | follows |
| function | `security.field_closure_year_lists_v1(uuid,integer)` | RETIRE → UNPLACED | follows |
| function | `security.field_partition_mapping_v1(uuid,text)` | RETIRE → UNPLACED | follows |
| function | `security.first_party_sitemap_v1(uuid,text,text,text)` | RETIRE → CORE | keep list |
| function | `security.gap_cause_changed_at_v1(uuid,text)` | RETIRE → UNPLACED | follows |
| function | `security.gap_closure_course_v1(uuid)` | RETIRE → UNPLACED | named-in-use |
| function | `security.gap_closure_summary_v1(uuid)` | RETIRE → CORE | keep list |
| function | `security.gap_controller_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.gap_controller_tick_v2(integer,numeric,integer)` | RETIRE → UNPLACED | follows |
| function | `security.gap_decide_v1(uuid,text,integer,jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.gap_provider_lists_v1(uuid,integer)` | RETIRE → UNPLACED | follows |
| function | `security.gap_read_contract_v1(uuid,uuid,text,text,integer,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.gap_read_failure_v1(text,text,text,integer,numeric)` | RETIRE → UNPLACED | follows |
| function | `security.gap_read_intended_build_v1(text)` | RETIRE → UNPLACED | follows |
| function | `security.gap_read_mapping_sha_v1(uuid)` | RETIRE → UNPLACED | follows |
| function | `security.gap_read_seed_v1(text,uuid,uuid,text,integer,text,jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.gap_read_settle_v1(integer)` | RETIRE → UNPLACED | follows |
| function | `security.gap_reevaluate_v2(integer,uuid)` | RETIRE → UNPLACED | named-in-use |
| function | `security.gap_source_pick_v1(uuid,text,integer,uuid,jsonb,boolean,text)` | RETIRE → UNPLACED | follows |
| function | `security.golden_specimen_recheck_held_v1(uuid,text,text,text)` | RETIRE → CORE | keep list |
| function | `security.golden_specimen_recheck_v1(uuid,text,text)` | RETIRE → UNPLACED | follows |
| function | `security.golden_specimen_refresh_v1(uuid,uuid,text,text)` | RETIRE → CORE | keep list |
| function | `security.golden_specimen_retire_v1(uuid,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.intake_correct_readback_v1(date,boolean,jsonb,jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.intake_date_day_withdraw_v1(uuid,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.intake_date_withdraw_v1(uuid,text,text,boolean)` | RETIRE → CORE | keep list |
| function | `security.intake_dates_apply_governed_v1(uuid[],text,integer)` | RETIRE → CORE | keep list |
| function | `security.intake_dates_plan_v3(uuid[],integer)` | UNPLACED → CORE | keep list |
| function | `security.intake_row_correct_v1(uuid,text,text)` | RETIRE → CORE | keep list |
| function | `security.intake_undated_retire_v1(integer,boolean,text)` | RETIRE → CORE | keep list |
| function | `security.intake_withdraw_by_read_month_v1(jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.intake_withdraw_by_read_v1(uuid,text,text)` | RETIRE → CORE | keep list |
| function | `security.l4_rule6_apply_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.layer3_tuition_admit_assumed_annual_v1(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.layer4_course_link_rule_execute_v1(text,integer,boolean)` | CONFIG-SOURCE → CORE | keep list |
| function | `security.mapping_autobuild_mine_v1(uuid,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.mapping_autobuild_pages_v1(uuid,text)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_autobuild_rx_v1(text)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_autoswitch_candidates_v1(integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.mapping_autoswitch_cycle_evidence_v1(bigint)` | RETIRE → CORE | follows |
| function | `security.mapping_autoswitch_rollback_v1(bigint)` | RETIRE → UNPLACED | named-in-use |
| function | `security.mapping_build_derive_v1(bigint,text)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_build_fetch_v1(bigint)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_build_module_census_v1(uuid,uuid,integer,text)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_build_qualify_v1(bigint)` | RETIRE → CORE | follows |
| function | `security.mapping_build_regex_literal_v1(text)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_build_save_v1(bigint)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_build_text_v1(bigint)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_case_verdict_v1(uuid,integer,text,uuid,uuid)` | UNPLACED → CORE | keep list |
| function | `security.mapping_fill_missing_v1(jsonb,jsonb)` | RETIRE → UNPLACED | follows |
| function | `security.mapping_module_rollback_v1(uuid,text,text)` | CORE → RETIRE | follows |
| function | `security.mapping_qualify_case_set_v1(uuid,integer,text,uuid,jsonb,boolean,text)` | RETIRE → CORE | keep list |
| function | `security.module_canary_start_v1()` | RETIRE → UNPLACED | follows |
| function | `security.native_fee_readmit_v1(uuid[])` | RETIRE → UNPLACED | named-in-use |
| function | `security.official_link_binding_drain_v1(uuid,boolean,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.official_link_binding_seed_v1(uuid,boolean)` | RETIRE → UNPLACED | named-in-use |
| function | `security.on_demand_scope_v1(uuid,text[])` | RETIRE → CORE | keep list |
| function | `security.ondemand_api_key_issue_v1(text,uuid)` | RETIRE → CORE | keep list |
| function | `security.ondemand_api_v1(text,text,jsonb)` | RETIRE → CORE | keep list |
| function | `security.ondemand_run_start_v1(uuid,text,text,numeric,integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.page_copy_rank_v1(uuid,uuid)` | RETIRE → CORE | follows |
| function | `security.page_cricos_index_fresh_v1()` | RETIRE → CORE | follows |
| function | `security.page_cricos_index_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.page_moved_courses_v1(uuid,text)` | RETIRE → CORE | follows |
| function | `security.page_moved_held_identity_v1(uuid,uuid,integer)` | RETIRE → CORE | follows |
| function | `security.page_moved_official_v1(bigint)` | RETIRE → CORE | follows |
| function | `security.page_moved_prepare_v1(bigint)` | RETIRE → CORE | follows |
| function | `security.page_moved_proof_v2(uuid,text,integer)` | RETIRE → CORE | follows |
| function | `security.page_moved_step_v1(bigint,text)` | RETIRE → CORE | follows |
| function | `security.page_view_kind_v1(jsonb)` | RETIRE → CORE | follows |
| function | `security.proof_compare_confirmed_tick_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.read_due_v1(uuid,uuid,text,text)` | UNPLACED → CORE | keep list |
| function | `security.read_needed_v1(uuid,text)` | UNPLACED → CORE | keep list |
| function | `security.reader_build_confirm_v1(text,text)` | RETIRE → CORE | keep list |
| function | `security.reader_build_release_check_v1(text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.reader_build_running_v1()` | RETIRE → CORE | follows |
| function | `security.reader_job_admit_fees_governed_v1(uuid,text)` | RETIRE → CORE | keep list |
| function | `security.reader_job_admit_intakes_governed_v1(uuid,text)` | RETIRE → CORE | keep list |
| function | `security.reader_rule_draft_activate_v1(bigint,text,text)` | RETIRE → CORE | keep list |
| function | `security.reader_rule_draft_review_v1(bigint,text,text,text,jsonb)` | RETIRE → CORE | keep list |
| function | `security.reader_rule_draft_save_v1(text,uuid,text,text,text,jsonb,text,text)` | RETIRE → CORE | keep list |
| function | `security.scholarship_auto_publish_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.scholarship_expire_v1()` | RETIRE → UNPLACED | follows |
| function | `security.scholarship_reread_cadence_v1()` | RETIRE → UNPLACED | named-in-use |
| function | `security.site_host(text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.small_provider_fetch_v1(uuid,text,jsonb)` | RETIRE → UNPLACED | named-in-use |
| function | `security.small_provider_quote_dispatch_v1(uuid)` | RETIRE → CORE | follows |
| function | `security.small_provider_read_stage_v1(uuid,text,jsonb)` | RETIRE → UNPLACED | named-in-use |
| function | `security.small_provider_structure_dispatch_v1(uuid,uuid,integer)` | RETIRE → CORE | follows |
| function | `security.typed_switch_set_v1(uuid,text,boolean,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.typed_switch_set_v2(uuid,text,boolean,text,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.uni_adapter_mapping_retire_v1(uuid,integer,text)` | RETIRE → CORE | keep list |
| function | `security.unifinder_candidates_v1(integer)` | RETIRE → CORE | keep list |
| function | `security.unifinder_prompt_set_v1(text,text)` | RETIRE → CORE | keep list |
| function | `security.unifinder_run_v1()` | RETIRE → CORE | keep list |
| function | `security.uniscout_field_verdict_v1(uuid,text)` | RETIRE → UNPLACED | named-in-use |
| function | `security.university_api_capture_next_v1(uuid,text,text,integer)` | RETIRE → UNPLACED | named-in-use |
| function | `security.v74_link_state_reconcile_v1(uuid,timestamp with time zone,text,timestamp with time zone,timestamp with time zone)` | RETIRE → UNPLACED | named-in-use |
| function | `security.workflow_requalify_pin_v1(uuid,uuid,integer,text)` | RETIRE → CORE | follows |
| function | `security.workflow_start_tick_v1()` | RETIRE → UNPLACED | follows |
| function | `security.write_receipt_reverse_readback_v1(text,text,boolean,text[],jsonb,jsonb)` | RETIRE → CORE | follows |
| function | `security.write_receipt_reverse_v1(bigint,text,text)` | RETIRE → CORE | keep list |
| job | `provider-document-check-monthly` | UNPLACED → CORE | follows |
| job | `provider-document-check-weekly-q4` | UNPLACED → CORE | follows |
| job | `statistics-edition-discovery` | UNPLACED → CORE | follows |
| job | `worker-boost-bulk-ingest` | UNPLACED → CORE | follows |
| setting | `pipeline.admit.judged_requeue_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.admit.ready_backfill_days` | RETIRE → CORE | follows |
| setting | `pipeline.admit.reprepare_max_attempts` | RETIRE → CORE | follows |
| setting | `pipeline.admit.reprepare_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.admit.reprepare_retry_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.admit.unchanged_skip_hours` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_batch_items` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_gpa_max` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_label_words` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_percentage_min` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_qualification_max_chars` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_english_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_identity_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_label_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_numeric_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_one_qualification_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_plausible_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_qualification_scale_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_rule_quote_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.adapter_scale_min_share` | RETIRE → CORE | follows |
| setting | `pipeline.aer.alerts_enabled` | RETIRE → CORE | follows |
| setting | `pipeline.aer.coverage_countries` | RETIRE → CORE | follows |
| setting | `pipeline.aer.grid_machine_admission_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.host_shared_primary_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_audit_pct` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_daily_max` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_except_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_min_confidence` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_min_quote_chars` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_mode` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_shadow_min_hours` | RETIRE → CORE | follows |
| setting | `pipeline.aer.machine_suspended` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_completion_clauses_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_completion_only_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_course_link_awards` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_course_link_rules_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_level_inherit_codes` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_level_inherit_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_machine_audit_pct` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_machine_daily_max` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_machine_except_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_machine_min_confidence` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_machine_min_shadow` | RETIRE → CORE | follows |
| setting | `pipeline.aer.matrix_machine_mode` | RETIRE → CORE | follows |
| setting | `pipeline.aer.not_applicable_provider_types` | RETIRE → CORE | follows |
| setting | `pipeline.aer.partial_admit_on` | RETIRE → CORE | follows |
| setting | `pipeline.aer.priority_provider_types` | RETIRE → CORE | follows |
| setting | `pipeline.aer.provider_host_aliases` | RETIRE → CORE | follows |
| setting | `pipeline.aer.regression_alert_providers` | RETIRE → CORE | follows |
| setting | `pipeline.aer.stale_source_days` | RETIRE → CORE | follows |
| setting | `pipeline.aer.weekly_email_enabled` | RETIRE → CORE | follows |
| setting | `pipeline.aer.weekly_send_hour` | RETIRE → CORE | follows |
| setting | `pipeline.aer_container.job_items_max` | RETIRE → CORE | follows |
| setting | `pipeline.autoswitch.first_cycle_invalid_pct` | RETIRE → CORE | follows |
| setting | `pipeline.batch.aer_machine` | RETIRE → CORE | follows |
| setting | `pipeline.batch.aer_matrix_machine` | RETIRE → CORE | follows |
| setting | `pipeline.batch.aer_partial_admit` | RETIRE → CORE | follows |
| setting | `pipeline.batch.aer_reconcile` | RETIRE → CORE | follows |
| setting | `pipeline.batch.calendar_qualify_withdraw` | RETIRE → CORE | follows |
| setting | `pipeline.batch.course_page_refind_report` | RETIRE → CORE | follows |
| setting | `pipeline.batch.feed_link_scan` | RETIRE → CORE | follows |
| setting | `pipeline.brain.calendar_missing.batch_size` | RETIRE → CORE | follows |
| setting | `pipeline.brain.calendar_missing.budget_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.brain.item_slow_ms` | RETIRE → CORE | follows |
| setting | `pipeline.brain.mapping_incomplete.batch_size` | RETIRE → CORE | follows |
| setting | `pipeline.brain.mapping_incomplete.budget_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.brain.page_moved.batch_size` | RETIRE → CORE | follows |
| setting | `pipeline.brain.page_moved.budget_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.bulk_admit.backoff_after_checks` | RETIRE → CORE | follows |
| setting | `pipeline.bulk_admit.enabled` | RETIRE → CORE | follows |
| setting | `pipeline.bulk_admit.recheck_max_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.bulk_admit.recheck_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.bulk_admit.reoffer_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.bulk_admit.rows_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.canary.cadence_days` | RETIRE → CORE | follows |
| setting | `pipeline.canary.max_open` | RETIRE → CORE | follows |
| setting | `pipeline.capture_vet.enabled` | RETIRE → CORE | follows |
| setting | `pipeline.capture_vet.retries` | RETIRE → CORE | follows |
| setting | `pipeline.capture_vet.text_wait_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.capture_share_percent` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.enabled` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.refind_after_capture_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.repoint_share_percent` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.retry_failed_hours` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.stall_ticks` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.uniscout_max_open_runs` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.uniscout_starts_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.view_fail_streak` | RETIRE → CORE | follows |
| setting | `pipeline.course_cycle.view_fail_window_hours` | RETIRE → CORE | follows |
| setting | `pipeline.courses.offering_hold_max` | RETIRE → CORE | follows |
| setting | `pipeline.coverage.spark_days` | RETIRE → CORE | follows |
| setting | `pipeline.coverage.velocity_days` | RETIRE → CORE | follows |
| setting | `pipeline.d74.c23_budget_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.c23_recheck_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.d74.c23_rows_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.d74.compare_confirmed_jobs_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.compare_jobs_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.compare_tick_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.countries` | RETIRE → CORE | follows |
| setting | `pipeline.d74.description_enabled` | RETIRE → CORE | follows |
| setting | `pipeline.d74.description_providers_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.description_readback_batches` | RETIRE → CORE | follows |
| setting | `pipeline.d74.description_tick_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.extra_jobs_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.extra_readback_batches` | RETIRE → CORE | follows |
| setting | `pipeline.d74.extra_readbacks_per_batch` | RETIRE → CORE | follows |
| setting | `pipeline.d74.field_jobs_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.field_readback_batches` | RETIRE → CORE | follows |
| setting | `pipeline.d74.field_readbacks_per_batch` | RETIRE → CORE | follows |
| setting | `pipeline.d74.fields_tick_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.intake_empty_rescan_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.d74.intake_jobs_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.intake_readback_batches` | RETIRE → CORE | follows |
| setting | `pipeline.d74.intake_readbacks_per_batch` | RETIRE → CORE | follows |
| setting | `pipeline.d74.intakes_tick_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_enabled` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_page_text_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_providers_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_readback_batches` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_readbacks_per_batch` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_rows_per_batch` | RETIRE → CORE | follows |
| setting | `pipeline.d74.link_tick_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.monitor_recheck_batch` | RETIRE → CORE | follows |
| setting | `pipeline.d74.promote_jobs_per_tick` | RETIRE → CORE | follows |
| setting | `pipeline.d74.promote_rows_per_job` | RETIRE → CORE | follows |
| setting | `pipeline.d74.promote_tick_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.proof_call_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.d74.withdraw_max_receipts` | RETIRE → CORE | follows |
| setting | `pipeline.enrich.lease_dead_after_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.entry.matrix_max_rows_per_page` | CORE → RETIRE | follows |
| setting | `pipeline.entry.matrix_max_tokens` | CORE → RETIRE | follows |
| setting | `pipeline.entry.matrix_slice_chars` | CORE → RETIRE | follows |
| setting | `pipeline.entry.matrix_slice_concurrency` | CORE → RETIRE | follows |
| setting | `pipeline.entry.pdf_max_pages` | CORE → RETIRE | follows |
| setting | `pipeline.fee_schedule.lost_reply_after_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.fees.basis_correct_max` | RETIRE → CORE | follows |
| setting | `pipeline.fees.course_pages_recheck_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.fees.min_suggest_score` | RETIRE → CORE | follows |
| setting | `pipeline.gap.fee_list_wait_hours` | RETIRE → CORE | follows |
| setting | `pipeline.gap.finder_max_age_days` | RETIRE → CORE | follows |
| setting | `pipeline.gap.finder_min_match_percent` | RETIRE → CORE | follows |
| setting | `pipeline.gap.finder_seen_slack_hours` | RETIRE → CORE | follows |
| setting | `pipeline.gap.layer4_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.gap.list_min_match_percent` | RETIRE → CORE | follows |
| setting | `pipeline.gap.own_code_min_chars` | RETIRE → CORE | follows |
| setting | `pipeline.gap.pairs_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.gap.priority_entry_countries` | RETIRE → CORE | follows |
| setting | `pipeline.gap.priority_tiers` | RETIRE → CORE | follows |
| setting | `pipeline.gap.priority_title_words` | RETIRE → CORE | follows |
| setting | `pipeline.gap.provider_cap_per_pass` | RETIRE → CORE | follows |
| setting | `pipeline.gap.read_backoff_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.gap.read_max_attempts` | RETIRE → CORE | follows |
| setting | `pipeline.gap.read_wait_hours` | RETIRE → CORE | follows |
| setting | `pipeline.gap.reads_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.gap.recapture_view_daily_per_provider` | RETIRE → CORE | follows |
| setting | `pipeline.gap.recapture_view_read` | RETIRE → CORE | follows |
| setting | `pipeline.gap.recapture_view_retry_hours` | RETIRE → CORE | follows |
| setting | `pipeline.gap.recheck_hours` | RETIRE → CORE | follows |
| setting | `pipeline.gap.run_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.gap.settle_per_run` | RETIRE → CORE | follows |
| setting | `pipeline.gap.share_retry_pct` | RETIRE → CORE | follows |
| setting | `pipeline.gap.share_unseen_pct` | RETIRE → CORE | follows |
| setting | `pipeline.gap.source_order_on` | RETIRE → CORE | follows |
| setting | `pipeline.intakes.undated_retire_batch` | RETIRE → CORE | follows |
| setting | `pipeline.intakes.undated_retire_year` | RETIRE → CORE | follows |
| setting | `pipeline.links.binding_signal_batch` | RETIRE → CORE | follows |
| setting | `pipeline.links.binding_signal_seed_max` | RETIRE → CORE | follows |
| setting | `pipeline.mapping.autobuild_pages_max` | RETIRE → CORE | follows |
| setting | `pipeline.mapping.build_sample` | RETIRE → CORE | follows |
| setting | `pipeline.mapping.build_text_reads_max` | RETIRE → CORE | follows |
| setting | `pipeline.mapping.intake_block_max_dates` | RETIRE → CORE | follows |
| setting | `pipeline.mapping.pattern_max_alternatives` | RETIRE → CORE | follows |
| setting | `pipeline.mapping.pattern_min_hits` | RETIRE → CORE | follows |
| setting | `pipeline.ondemand.api_capture_batch` | RETIRE → CORE | follows |
| setting | `pipeline.page_index.batch_readings` | RETIRE → CORE | follows |
| setting | `pipeline.page_index.budget_seconds` | RETIRE → CORE | follows |
| setting | `pipeline.page_index.max_lag_minutes` | RETIRE → CORE | follows |
| setting | `pipeline.pages.course_copy_mimes` | RETIRE → CORE | follows |
| setting | `pipeline.pages.course_copy_types` | RETIRE → CORE | follows |
| setting | `pipeline.provider.small_quote_cap_usd` | RETIRE → CORE | follows |
| setting | `pipeline.reader.release_check_hours` | RETIRE → CORE | follows |
| setting | `pipeline.reading.entry_det_only_lease_on` | CORE → RETIRE | follows |
| setting | `pipeline.receipt_reverse.actions` | RETIRE → CORE | follows |
| setting | `pipeline.remediation.max_batch_courses` | RETIRE → CORE | follows |
| setting | `pipeline.sitemap.child_max` | RETIRE → CORE | follows |
| setting | `pipeline.sitemap.url_max` | RETIRE → CORE | follows |
| setting | `pipeline.unifinder.calls_per_university` | RETIRE → CORE | keep list |
| setting | `pipeline.unifinder.daily_cap_usd` | RETIRE → CORE | keep list |
| setting | `pipeline.unifinder.retry_hours` | RETIRE → CORE | keep list |
| setting | `pipeline.unifinder.sample_pages` | RETIRE → CORE | keep list |
| setting | `pipeline.unifinder.universities_per_run` | RETIRE → CORE | keep list |
| setting | `pipeline.wc.fee_item_claims_on` | RETIRE → CORE | follows |
| setting | `pipeline.wc.fee_live_leases_max` | RETIRE → CORE | follows |
| setting | `pipeline.workflow.max_open_runs_per_country` | RETIRE → CORE | follows |
| setting | `pipeline.workflow.university.cadence_days` | RETIRE → CORE | follows |
| setting | `reader_rules.english.band_detail` | RETIRE → CORE | follows |
| setting | `reader_rules.english.block_label_patterns_oet` | RETIRE → CORE | follows |
| setting | `reader_rules.english.block_label_patterns_pte` | RETIRE → CORE | follows |
| setting | `reader_rules.english.block_label_patterns_toefl_ibt` | RETIRE → CORE | follows |
| setting | `reader_rules.english.exclude_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.english.minimum_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.english.non_academic_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.english.on_filled` | RETIRE → CORE | follows |
| setting | `reader_rules.english.overall_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.english.overall_range` | RETIRE → CORE | follows |
| setting | `reader_rules.english.quote_len` | RETIRE → CORE | follows |
| setting | `reader_rules.english.sources` | RETIRE → CORE | follows |
| setting | `reader_rules.english.test_band_group_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.english.test_block_end_names` | RETIRE → CORE | follows |
| setting | `reader_rules.english.test_label_skip_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.english.tests` | RETIRE → CORE | follows |
| setting | `reader_rules.fees.autobuild_exclude_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.fees.autobuild_label_patterns` | RETIRE → CORE | follows |
| setting | `reader_rules.intakes.autobuild_label_patterns` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-f-aer-04-matrix-machine-enable-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s1038-aer-provider-host-aliases-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s1325-course-partial-admission-own-budget-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s1823-fee-year-relabel-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s1847-entry-pathway-not-offered-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s1909-cycle-capture-lookup-index-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s1910-cycle-read-time-reserve-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s2130-bind-copy-view-kind-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s2137-bind-copy-explicit-view-type-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s2141-none-read-saved-copy-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-s2145-page-view-blank-type-contract.spec.mjs` | RETIRE → CORE | follows |
| spec | `tests/uat/cf-247-untether-config-extract-c1-contract.spec.mjs` | RETIRE → CORE | follows |
| table | `catalogue.provider_entry_scope_statements` | RETIRE → UNPLACED | named-in-use |
| table | `catalogue.provider_entry_statements` | RETIRE → UNPLACED | follows |
| table | `pipeline.admit_job_skips` | RETIRE → CORE | follows |
| table | `pipeline.admit_tick_runs` | RETIRE → CORE | follows |
| table | `pipeline.aer_adapter_decisions` | RETIRE → UNPLACED | follows |
| table | `pipeline.aer_container_outcomes` | RETIRE → CORE | follows |
| table | `pipeline.aer_machine_validations` | RETIRE → CORE | follows |
| table | `pipeline.aer_qualification_scales` | RETIRE → CORE | follows |
| table | `pipeline.aer_row_rules` | RETIRE → UNPLACED | follows |
| table | `pipeline.brain_fee_schedule_course_holds` | RETIRE → UNPLACED | follows |
| table | `pipeline.bulk_admit_proof_rules` | RETIRE → CORE | follows |
| table | `pipeline.bulk_admit_state` | RETIRE → CORE | follows |
| table | `pipeline.c23_batch_progress` | RETIRE → UNPLACED | follows |
| table | `pipeline.c23_recheck_queue` | RETIRE → UNPLACED | follows |
| table | `pipeline.c23_row_checks` | RETIRE → UNPLACED | follows |
| table | `pipeline.c23_runs` | RETIRE → UNPLACED | follows |
| table | `pipeline.calendar_gap_jobs` | RETIRE → UNPLACED | follows |
| table | `pipeline.closure_fields` | RETIRE → UNPLACED | follows |
| table | `pipeline.course_fee_year_relabels` | RETIRE → UNPLACED | follows |
| table | `pipeline.course_link_reverse` | RETIRE → CORE | follows |
| table | `pipeline.course_page_cycle_runs` | RETIRE → UNPLACED | follows |
| table | `pipeline.course_page_refinds` | RETIRE → UNPLACED | follows |
| table | `pipeline.d74_c23_receipts` | RETIRE → CORE | follows |
| table | `pipeline.d74_extra_job_completion` | RETIRE → CORE | follows |
| table | `pipeline.d74_field_job_completion` | RETIRE → CORE | follows |
| table | `pipeline.d74_intake_job_completion` | RETIRE → CORE | follows |
| table | `pipeline.d74_job_judgements` | RETIRE → CORE | follows |
| table | `pipeline.d74_promote_runs` | RETIRE → CORE | follows |
| table | `pipeline.d74_tick_stalls` | RETIRE → CORE | follows |
| table | `pipeline.enrich_focus_providers` | RETIRE → UNPLACED | follows |
| table | `pipeline.feed_link_scan_state` | RETIRE → CORE | follows |
| table | `pipeline.fid_det_runs` | RETIRE → UNPLACED | follows |
| table | `pipeline.field_source_order` | RETIRE → UNPLACED | follows |
| table | `pipeline.gap_controller_cursor` | RETIRE → UNPLACED | follows |
| table | `pipeline.gap_controller_runs` | RETIRE → UNPLACED | follows |
| table | `pipeline.gap_read_targets` | RETIRE → UNPLACED | follows |
| table | `pipeline.gap_reason_actions` | RETIRE → UNPLACED | follows |
| table | `pipeline.mapping_build_pages` | RETIRE → UNPLACED | follows |
| table | `pipeline.mapping_build_row_checks` | RETIRE → UNPLACED | follows |
| table | `pipeline.mapping_build_sample` | RETIRE → UNPLACED | follows |
| table | `pipeline.ondemand_api_actors` | RETIRE → CORE | follows |
| table | `pipeline.page_cricos_index` | RETIRE → CORE | follows |
| table | `pipeline.page_cricos_index_cursor` | RETIRE → CORE | follows |
| table | `pipeline.page_moved_jobs` | RETIRE → CORE | follows |
| table | `pipeline.rule6_page_checks` | RETIRE → UNPLACED | follows |
| table | `pipeline.small_provider_captures` | RETIRE → CORE | follows |
| table | `pipeline.small_provider_write_receipts` | RETIRE → UNPLACED | named-in-use |
| table | `pipeline.tracked_fields` | RETIRE → UNPLACED | follows |
| table | `pipeline.university_api_requests` | RETIRE → CORE | follows |
| table | `pipeline.university_api_sources` | RETIRE → UNPLACED | follows |
| table | `publishing.publication_profiles` | RETIRE → UNPLACED | follows |
| view | `pipeline.mdg_cycle_c23_receipts_v1` | RETIRE → UNPLACED | named-in-use |

## The switch manifest (1211 objects to mark retiring, 0 jobs to switch off)

Built by `scripts/untether/cutover-manifest.mjs` from this re-run. **It is for review and is not approved.** Before the switch it is built again from the last re-run. The objects left out, with the reason:

| Left out because | Objects |
|---|---:|
| already retiring or retired | 187 |
| hold named-object-held | 165 |
| CONFIG-SOURCE still called (only route; release 243 §5) | 111 |
| hold config-source-edge-caller | 42 |
| setting outside the pipeline toolset (register names pipeline keys) | 2 |
| hold g3-dependency | 1 |

| Kind | To mark retiring |
|---|---:|
| edge_function | 45 |
| function | 924 |
| job | 5 |
| setting | 111 |
| table | 104 |
| view | 22 |

| Kind | Name | replaced_by |
|---|---|---|
| edge_function | `admin-user-management` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `evidence-link-index` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `evidence-storage-dedupe` | UNTETHER-01 CORE (inventory rule: unused) |
| edge_function | `layer1-ca-ab-alis-degrees` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-algonquin-catalogue` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-bc-epbc-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-boreal-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-cambrian-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-centennial-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-conestoga-catalogue` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-durham-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-fanshawe-pgwp` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-fanshawe-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-firstparty-catalogues` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-fleming-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-georgian-catalogue` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-lambton-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-live` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-mb-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-mohawk-catalogue` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-niagara-catalogue` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-northern-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-ns-sk-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-on-college-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-provider-geography` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-qc-university-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-sault-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-seneca-catalogue` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-sheridan-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-sk-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-stclair-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-ca-stlawrence-programs` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-declarative-runner` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer1-register-etl` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer2-provider-control` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `layer3-provider-control` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `platform-environment-control` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `provider-contact-control` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `provider-contact-enrich-apollo` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `provider-contact-import` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `ranking-evidence-export` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `ranking-publisher-control` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `ranking-publisher-import` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `statcan-ca-psis-etl` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| edge_function | `statistics-edition-discovery` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `admin_api.platform_issue_acknowledge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `l4_api.block_decide` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `l4_api.course_scalar_resolve` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `l4_api.layer4_scope_rule_apply` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `l4_api.layer4_scope_rule_save` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `l4_api.layer4_scope_rule_set_state` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `l4_api.layer4_scope_rules_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `pipeline.layer2_carry_forward_discovery_candidates` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer2_course_decision_context_snapshot` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer2_course_factual_snapshot` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer3_cascade_test_spent_usd` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer3_holdout_digest` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer3_profile_activation_events_append_only` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer3_qualification_spent_usd` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.layer3_routed_profile` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.svc_invoke_evidence_link_index` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `pipeline.svc_layer2_provider_probe_result` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.svc_layer2_provider_probe_start` | UNTETHER-01 CORE (inventory rule: family) |
| function | `pipeline.svc_pilot_invoke_edge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `pipeline.svc_pilot_invoke_scholarship_edge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `pipeline.trg_submit_pilot_edge_execution` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_adapter_measures` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_adapter_shadow` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.admin_aer_gridlock_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_aer_identity_revalidation_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_aer_machine_withdraw_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_aer_qualification_lookup` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_ai_config_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_ai_model_health_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_calendar_qualify_withdraw_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_campus_create` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_coverage_fetch_area` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_currency_summary_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.admin_d74_c23_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_data_flag_resolve` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_data_flag_resolve_bulk` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_data_flags_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_data_intake_capability_issue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_english_gap_funnel` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_entry_matrix_seed` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_fc_extract_report` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_fee_rule_control` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_fee_rule_preview` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_fee_rules_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_gap_closure_course_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_gap_closure_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_golden_acceptance_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_governed_action` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.admin_intake_coverage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_intake_revisit_backfill_undo_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_intake_run_read_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.admin_integrations_status` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_layer3_control` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.admin_layer3_control_read` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.admin_layer4_drain_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_link_refresh_edit` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_mapping_completeness_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_monitor_status_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_partner_contact_save_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_partner_contacts_import_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_priority_control` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_process_productivity_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_programme_lists` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_credit_fee` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_description_funnel_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_description_run_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.admin_provider_domain_moved` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.admin_provider_english_propose` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_extra_domain` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_fee_newer_year` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_fee_schedule_refile` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_fee_year_relabel` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_identity` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_lifecycle` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_provider_representation_save_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_register_adapter_switch` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_requeue` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_requeue_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_countries` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_layer_read` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.admin_scholarship_links_decide` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_links_detail` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_links_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_publishing` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_publishing_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_register_institutions` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_scholarship_registers` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_source_comparison` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_staging_retention_preview` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_uni_adapter_fee_year` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_universities_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_user_profile_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_value_note_add` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.admin_waiting_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.course_decision_context` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.coursefinder_runtime_automation_key` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.engine_pilot_gateway_claim_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.field_extract_gateway_claim_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_date_queue_targeted_refresh` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_date_upsert` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_date_upsert_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_dates_ticker` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_link_upsert` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_link_verify` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.important_links_list` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer2_apply_course_candidate` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_attempt_normalisation_mark` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_attempt_runtime_set` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_automation_actor` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_config_control` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_course_candidate_record` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_course_extraction_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_create_profile_version` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_discovery_candidates_write` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_discovery_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_discovery_context_scope` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_evidence_capacity_status` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_evidence_capture` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_execution_policy_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_extraction_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_mark_extraction_blocked` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_normalized_evidence_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_prepare_job` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_provider_attempt_finish` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_provider_probe_record_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_provider_runtime_config_by_key` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_cancel` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_create` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_heartbeat` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_reconcile` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_recover_stale` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_recover_stuck` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_resume` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_start` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_batch_summary` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_item_mark` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_item_metrics_mark` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_run_item_resume_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_runtime_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_runtime_job_mark` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_scholarship_discovery_record` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_scholarship_extraction_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_scope_countries_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_scope_courses` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_scope_options_page_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_screenshot_backfill_attach` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_screenshot_backfill_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_shared_fetch_fanout_context` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_shared_fetch_lookup` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer2_shared_fetch_reused` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_authorize_corrective_retry_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_benchmark_profile_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_cascade_ladder_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_cascade_result_record_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_cascade_test_spent_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_cf245_tuition_benchmark_cases_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_cf245_tuition_benchmark_profile_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_complete_interpretation_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_contact_benchmark_evidence_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_contact_benchmark_profile_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_enqueue_from_layer2_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_evidence_candidates` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_execution_provenance_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fact_claim_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fact_complete_ladder_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fact_complete_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fact_release_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fact_route_profile_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fail_interpretation_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_fallback_profile_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_holdout_cases_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_holdout_result_record_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_holdout_results_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_housekeeping_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_intake_benchmark_pages_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_model_profile_upsert` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_openrouter_observation_record_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_recent_interpretations` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_reserve_interpretation_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_reserve_scoped_work_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_reserve_work_interpretation_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_reserve_work_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_route_credit_floor_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_route_work_item_layer4_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_routing_pages_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_routing_service_guard` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_source_pattern_benchmark_evidence_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_source_pattern_benchmark_profile_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_source_pattern_queue` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_source_pattern_request_context_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_source_pattern_request_error_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer3_work_item_transition_service` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.layer4_block_decide` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_block_state` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_course_scalar_resolve` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_course_scalar_resolve_service` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_review_queue` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_scope_rule_apply` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_scope_rule_save` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_scope_rule_set_state` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.layer4_scope_rules_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.platform_issue_acknowledge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.portal_activity_list_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.portal_activity_touch_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.portal_proposal_archive_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.provider_contact_profile_finish_service` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.provider_fee_rule_for_evidence_service` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.provider_identity_quality_summary` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.refresh_policy_upsert` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.refresh_policy_upsert_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.report_ack_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.report_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.report_inbox_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.report_summary_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_ai_control_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_ai_profile_service` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_candidate_mark_catalogue` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_course_fill_service` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_detail_extraction_context` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_scope_failed_job_requeue` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_scope_job_execution_context` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_selection_for_course` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.scholarship_selection_for_provider` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.small_provider_gateway_claim_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_adapter_shadow_claim` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.svc_adapter_shadow_complete` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.svc_ai_canary_answer_record_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ai_eval_run_next_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ai_instruction_pick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_cf245_run_tuition_benchmark` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_cf247_dispatch_layer3` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_coursefacts_resolve_source` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_edge_heartbeat_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_engine_gap_record_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_evidence_dedupe_mark` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_evidence_dedupe_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_evidence_dedupe_sample` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_fc_extract_cases` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_fee_schedule_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_layer1_apply_cricos_records` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.svc_layer2_housekeeping` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.svc_layer2_trial_provider_id` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.svc_layer3_credit_policy` | UNTETHER-01 CORE (inventory rule: family) |
| function | `public.svc_mdg_fence_heartbeat_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_mdg_reap_slice_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_module_golden_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_monitor_registered_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_pilot_automation_authorize` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_provider_course_codes_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_qs_official_compact_apply` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ranking_import_recovery_context` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ranking_import_storage_restore` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ranking_inline_evidence_payload_get` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ranking_inline_evidence_promote` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ranking_raw_evidence_register` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_ranking_reconciliation_preview` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_reader_configs_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_reference_institutions_load` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_register_replay_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_register_replay_next_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_register_replay_save` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_rule6_done` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_rule6_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_apply_records` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_fc_used` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_listing_record` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_prepare_source` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `public.svc_scholarship_register_detail_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_register_detail_save` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_register_evidence` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_register_match` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_register_record_profile` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_register_save` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_search_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_search_record` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_scholarship_source_record` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_site_hint_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_site_hint_record` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_statistics_candidate_record` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_statistics_edition_rules` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_toolset_sample_close` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_toolset_sample_left` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_toolset_sample_next` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_toolset_sample_record` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_toolset_sample_release` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.svc_workflow_park_release_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_categories_list` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_course_collections_list` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_course_field_states` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_course_filter_options` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_courses_list` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_courses_page` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_evidence_filter_options` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_evidence_page` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_international_student_observations` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_layer1_job` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_layer1_latest_job` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_provider_filter_options` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_provider_outcomes` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_review_filter_options` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_reviews_page` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_scholarships_page` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `public.ui_search_courses` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `publishing.refresh_course_publication_search_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `scholarship.assign_course_tiers_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `scholarship.decode_entities` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `scholarship.normalise_first_party_url` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `search.course_candidates_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `search.rebuild_course_documents` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.adapter_build_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.adapter_fee_year_setting` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.adapter_shadow_found_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.adapter_shadow_same_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.adapter_shadow_summary_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_a15_acceptance_status` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.admin_course_decision_context` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_course_rankings` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_course_state_summary` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_course_taxonomy_summary` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_data_flag_resolve_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_data_flags_read_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_evidence_page_default_fast` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_layer2_dispatcher_tuning_read_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_layer2_ops_overview_fast` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_layer2_parent_runs` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_layer2_provider_read` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_layer3_control_read_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_layer3_control_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.admin_priority_control_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_provider_identity_quality_summary` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_provider_scholarships` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_providers_page` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_requeue_read_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_requeue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_scholarship_publishing_read_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_scholarship_publishing_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admin_source_comparison_read_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admission_lifecycle_apply_l2_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admission_sheet_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.admit_claims_health_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_course_counts_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_course_outcomes_build_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_course_outcomes_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_coverage_verify_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.aer_det_record_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_discovery_campaign_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_e13_pilot_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_entry_reads_plan_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_entry_scope_statement_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_entry_statement_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_fair_projection_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_gridlock_report_snapshot_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_gridlock_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_identity_revalidate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_machine_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_machine_withdraw_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_matrix_rank_repair_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_matrix_route_activate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_matrix_route_attach_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_matrix_route_attach_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_matrix_route_candidates_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_matrix_route_candidates_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_progress_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_provider_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_recovery_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_replacement_route_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_replay_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_review_readiness_load_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_source_discover_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_source_inventory_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_source_reader_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_source_reader_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_v2_identity_fixture_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_v2_identity_settle_check_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_v2_identity_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_v2_sample_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_v2_shadow_candidates_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.aer_v2_shadow_fire_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.aer_v2_shadow_hold_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.aer_v2_shadow_report_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.aer_v2_title_names_course_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.aer_weekly_markdown_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_canary_pick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_eval_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_eval_run_open_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_eval_set_freeze_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_input_observation_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_input_selection_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_instruction_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_remedy_canary_rollback_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ai_remedy_canary_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.alert_delivery_output_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.alert_delivery_receipt_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.alert_delivery_status_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.alert_delivery_take_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.api_field_dictionary_drift_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.api_field_dictionary_sync_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.api_v3_daily_admittance_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.apply_provider_fee_profiles_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.au_publish_eligibility_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.audience_stamp_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.boost_benchmark_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.boost_extract_progress_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.boost_fields_missing_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.boost_fields_progress_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.boost_fields_queue_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_crawl_class_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_crawl_ingest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_dispatch_progress_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_exception_notify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_governed_classes_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_governed_work_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_module_ingest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_module_inputs_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_requalify_owner_items_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_requalify_refusal_evidence_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_requalify_refusal_ingest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_small_provider_validate_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_stall_superseded_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.brain_weekly_rank_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.calendar_dated_periods_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.calendar_default_months` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.calendar_edition_correct_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.calendar_gap_sweep_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.calendar_qualify_dry_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.campus_nz_region_fill_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.campus_primary_rule_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.campus_primary_tiebreak_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.cdesc_e16_reoffer_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.cdesc_prompt_supersede_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.cdesc_recheck_held_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.cf245_admit_official_url_record_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.cf245_admit_official_url_wave_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.component_register_ingest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.component_register_markdown_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.consumer_api_compare_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.counsellor_feedback_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.country_workflow_schedule_set_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_campus_sole_projection_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.course_code_from_url_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_description_machine_consumer_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_description_machine_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_description_machine_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_description_machine_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_description_machine_shadow_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.course_description_retire_stale_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_empty_reason_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_entry_statement_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_fee_year_relabel_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_field_lock_flags_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_field_readiness_tabs_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_field_source_build_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_field_source_prune_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_gpa_min_percent_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_last_admitted_at_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_link_backlog_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_link_reactivated_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_link_reconcile_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_link_reverse_enqueue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_page_needed_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_study_load_register_rule_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_study_load_stage1_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.course_url_retraction_30d_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_admit_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_admit_recheck_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_bind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_fetch_area_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_investigation_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_lane_shadow_report_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.coverage_scope_providers` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.coverage_scope_summary` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_baseline_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_baseline_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_course_monitor_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_domestic_course_url_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_promote_measures_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_proof_equivalence_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_provider_consumer_measure_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.d74_rules_sha_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.data_delivery_cdesc_stages_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.data_quality_course_base` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.destination_abs_load_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.destination_abs_shares_load_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.destination_climate_load_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.destination_import_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.destination_page_facts_load_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.elr_band_status_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.elr_det_status_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.engine_gap_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.engine_kick_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.engine_pattern_gap_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.engine_pilot_adopt_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.engine_pilot_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.engine_pilot_start_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.engine_url_pattern_candidate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.english_gap_funnel_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.english_table_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.english_title_overlap` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.enrich_ai_fire_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_campus_link_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_campus_list_apply_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_course_field_missing_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_deadline_missing_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_fallback_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_fields_estimate_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_item_in_flight_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_parse_duration_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_parse_english_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_parse_intake_periods_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_parse_intakes_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_parse_level_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_auto_note_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_auto_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_cancel_steps_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_inputs_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_needs_person_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_orphans_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_priority_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_start_step_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_tick_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_plan_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_provider_fields_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_requeue_spend_check_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_requeue_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_siblings_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrich_worker_health_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.enrichment_categories_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.entry_source_stored_find_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.evidence_storage_dedupe_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.exit_awards_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.exit_awards_detect_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_admitted_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_integrity_measure_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_integrity_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_integrity_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_period_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_plausibility_parity_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_reader_queue_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_row_course_match_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_rule_matches` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_rule_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_rules_run_active_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_schedule_header_set_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_schedule_scope_status_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fee_suggest_phrase` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.fid_det_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_d1_decision_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_recovery_action_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_recovery_classify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_recovery_measure_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_recovery_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_absence_recovery_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_extract_bind_missing_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_extract_coverage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_extract_frame_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_extract_sample_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_extract_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.field_gap_requests_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.firecrawl_upgrade_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.folded_cron_guard_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.gap_reevaluate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_admitted_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_generate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_item_generate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_item_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_item_resume_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_item_validate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_item_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_resume_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_validate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_aer_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_resume_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_validate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_value_generate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_value_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_value_resume_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_value_validate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_value_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_sch_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_value_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_value_resume_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_value_validate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_value_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.har_verify_issue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.health_latest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.host_pages_hourly_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_date_queue_targeted_refresh_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_date_upsert_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_date_upsert_v2_browser_bridge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_date_upsert_v2_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_dates_ticker_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_link_upsert_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_link_verify_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.important_links_list_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.institution_name_key` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_coverage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_dates_apply_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_deadline_withdraw_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_evidence_fire_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_fill_gate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_nearest_start_shadow_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.intake_negated_months_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_projection_reconcile_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_revisit_backfill_undo_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_rule_b_list_by_rule_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.intake_rule_b_qualify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.integration_deploy_check_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.integration_issue_severity_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.job_effective_state_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.job_outcomes_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.json_schema_problems_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.l4_rule_fee_year_align_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer2_assert_profile_executable` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_batch_lineage_stamp` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_catalogue_candidates_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_lineage_for_job` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_operational_alerts_read` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_provider_effective_cost_usd` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_provider_has_secret_keys` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_provider_sanitise_json` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_sanitise_config` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_scheduler_discovery_context_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer2_validate_profile_config` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_benchmark_profile_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_evidence_candidates_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_fact_admit_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_model_profile_upsert_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_model_profiles_admin_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_provider_credential_resolve_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_provider_credential_set_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_provider_validation_record_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_queue_status_read_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_recent_interpretations_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_renumber_tiers` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_rule_proposal_tick_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_source_pattern_queue_impl` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_task_job` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer3_tuition_admit_validated_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.layer4_aer_owner_claim_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_aer_recovery_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_aer_recovery_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_aer_review_detail_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.layer4_block_state_read` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_boost_study_load_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_boost_study_load_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_boost_study_load_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_boost_study_load_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_campus_locality_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_campus_locality_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_campus_locality_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_campus_locality_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_counsellor_feedback_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_counsellor_feedback_inbox_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_counsellor_feedback_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_counsellor_feedback_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_counsellor_feedback_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_course_link_refusal_rule_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.layer4_course_offering_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_course_offering_inbox_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_course_offering_inbox_detail_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.layer4_course_offering_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_course_offering_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_entity_blocked` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_evidence_backfill_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_gpa_scale_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_gpa_scale_inbox_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_gpa_scale_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_gpa_scale_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_gpa_scale_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_intervention_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_intervention_inbox_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_intervention_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_intervention_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_intervention_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_intervention_resolve_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_issue_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_locked_update_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_locked_update_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_locked_update_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_locked_update_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_readiness_items_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_refusal_search_cost_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_remedy_recheck_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_remedy_recheck_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_remedy_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_remedy_settle_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_reroute_parked_courses_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_review_order_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_review_queue_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_scholarship_links_inbox_counts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_scholarship_links_inbox_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_scholarship_links_inbox_detail_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_scholarship_links_inbox_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_scholarship_links_kind_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_supersession_reverse_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_throughput_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_tuition_publication_repair_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_tuition_publication_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.layer4_tuition_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lean_entry_qualify_start_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.lean_qualify_fire_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lean_qualify_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lean_qualify_seed_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lean_sections_eval_fire_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lean_sections_eval_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lean_sections_eval_seed_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.lesson_rule_batch_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.link_refresh_with_rollover_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.maintenance_cohort_set_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.maintenance_failure_category_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_autobuild_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_autoswitch_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_autoswitch_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_autoswitch_unrunnable_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_build_census_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_build_sweep_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_qualify_pages_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mapping_requalify_reads_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_backfill_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_burst_start_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_completeness_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_cursor_sign_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_cycle_a_evidence_pack_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_cycle_c23_evidence_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_cycle_guard_evidence_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_cycle_proposal_set_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_fee_scope_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_fee_scope_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_fence_claim_entities_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_freshness_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_governed_begin_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_mapping_readiness_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_reap_slice_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_reap_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_source_probe_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.mdg_token_admit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.native_l3_course_page_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.native_l3_entry_pdf_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.native_l4_decision_admit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.nz_resolution_measures_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.on_demand_request_for_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.onboarding_next_stage` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.onboarding_pilot_snapshot_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_answer_replay_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_cost_remedy_breaker_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_cost_remedy_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_cost_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_job_interrupted_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_lane_orphan_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_lease_orphan_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_outcome_reconcile_issue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_outcome_reconcile_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_remedy_capacity_profile_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_remedy_confirm_cleared_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_remedy_reclose_record_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_remedy_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_remedy_supersede_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_retry_cost_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_root_cause_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_step_value_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_task_dedupe_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_verify_owner_resolved_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.ops_verify_stale_reopen_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.page_refind_start_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.page_reread_pilot_run_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.page_reread_pilot_summary_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.partner_contact_upsert_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.pilot_write_service_entry_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.pilot_write_service_gate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.pilot_write_service_selftest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.pim_operational_recovery_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.pipeline_setting_cron_arg` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.plan_empty_cycles_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.plan_stalled_onboarding_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.plan_step_dependency_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.plan_step_restart_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.plan_step_work_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.platform_health_summary_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.platform_watchdog_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.pre_ai_admission_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.process_productivity_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.prompt_answer_check_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.prompt_render_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.proof_admission_measures_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.proof_pending_rejudge_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_basis_rule_admit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_contact_disposition_current` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_course_codes_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_credit_fee_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_description_machine_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_description_self_heal_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_english_inherit_tests_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_extra_domain_service_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_identity_remedy_investigate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_identity_remedy_investigate_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_lifecycle_execute_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_lifecycle_remedy_cascade_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_lifecycle_remedy_plan_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_lifecycle_remedy_plan_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_lifecycle_reverse_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_onboarding_remedy_stop_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_onboarding_remedy_stop_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.provider_rule_admit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.refind_wave_discovery_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.refresh_policy_upsert_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.refresh_policy_upsert_v2_browser_bridge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.refresh_policy_upsert_v2_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.refresh_public_head_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.refresh_withdraw_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.relay_inbox_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.release_first_run_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.report_view_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.review_reason_key` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.rule6_list_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.run_now_cohort_create_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.scheduler_actor_display` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scheduler_entity_display` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_ai_backfill_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_ai_lease_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_award_tiers_from_page_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.scholarship_coverage_classify_remedy_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_coverage_classify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_coverage_items_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_coverage_recover_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_coverage_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_coverage_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_discovery_hold_reason_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_discovery_settle_remedy_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_discovery_settle_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_discovery_settle_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_eligibility_enqueue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_eligibility_fire_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_fee_alignment_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_from_record_register` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_links_waiting_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_listing_accept_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_owner_check_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_owner_proposals_remedy_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_pilot_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_pilot_stop_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_publication_review_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_publish_batch_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_read_request_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_readback_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_recheck_fire_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scheduler_tick_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scope_apply_saved_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scope_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scope_auto_decide_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scope_auto_tick_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scope_suggest` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_scope_suggest_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_selection_for_course_browser_bridge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_selection_for_provider_browser_bridge` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_selection_for_provider_impl` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_sources_report_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_sources_verify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.scholarship_transient_recover_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.search_asked_by_person_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.search_projection_stale_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.service_capability_issue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.service_capability_revoke_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.service_capability_rotate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.service_token_sha256_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.site_fingerprint_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.site_map_store_retry_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_admit_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_calendar_submit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_collect_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_english_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_english_candidates_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_entry_submit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_fee_apply_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_fee_rows_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_intakes_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_matrix_receipts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_pages_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_policy_facts_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_printed_date_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_publish_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_receipt_showing_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_refresh_visible_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_report_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_runtime_ready_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_site_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.small_provider_start_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_validate_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.small_provider_visible_value_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.source_proof_feed_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.storage_prefix_audit_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.telemetry_layer_funnel_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.telemetry_model_tier_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.toolset_backlog` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.tuition_publication_check_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.tuition_publication_rows_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.uni_adapter_mapping_qualify_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.uni_adapter_view_requeue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.uniscout_stage_v1` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| function | `security.university_api_requests_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.university_api_source_register_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.university_reread_process_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_claim_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_issue_lane_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_items_due_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_queue_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_remedy_park_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_remedy_release_claims_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_remedy_retry_parked_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_verify_claims_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_verify_parked_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.work_verify_recovered_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.worker_lane_call_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.worker_outcome_check_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.workflow_park_release_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.workflow_recipe_trial_v1` | UNTETHER-01 CORE (inventory rule: family) |
| function | `security.workflow_requalify_hold_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.workflow_requalify_input_fingerprint_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.workflow_requalify_stage_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| function | `security.workflow_requalify_unchanged_refusal_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| job | `cdesc-queue-refresh` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| job | `elr-det-sweep` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| job | `layer1-auto-ingest` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| job | `ops-pulse-refresh` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| job | `provider-identity-check` | UNTETHER-01 CORE: configuration through the C4/C5 routes (gate B) |
| setting | `aer.matrix_route_grade_share` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.replay_daily_max` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.replay_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.replay_per_provider` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.replay_scan` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_min_entry_tokens` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_rule_document_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_rule_edition_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_rule_entry_content_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_rule_fetched_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_rule_official_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_rule_pdf_original_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_signin_max_chars` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.source_signin_words` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.uniwide_partial_shadow_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_identity_settle_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_sample_refresh_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_shadow_budget_usd` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_shadow_daily_usd` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_shadow_priority_providers` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_shadow_probe_courses` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_shadow_sample` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `aer.v2_shadow_tries` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `ai_eval.canary_max_items_per_day` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `ai_eval.canary_share_pct` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `ai_reader.call_cap_usd` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `ai_reader.coverage_scope` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `ai_reader.on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `ai_reader.sample_pages` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `autoswitch.batch_size` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `autoswitch.interval_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `autoswitch.on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.aer_replay` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.aer_uniwide_partial_shadow` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.aer_v2_identity_settle` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.aer_v2_shadow` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.cdesc_e16_reoffer` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.lean_qualify` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.lean_sections_eval` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.native_l3_course_page` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.native_l3_entry_pdf` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.official_link_admit` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.sch_coverage_classify` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.sch_coverage_recover` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.sch_eligibility_enqueue` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.sch_eligibility_read` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.scholarship_discovery_settle` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.scholarship_owner_check` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `batch.scholarship_transient_recover` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.action_wait_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.batch_size` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.crawl_lookback_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.draft_wait_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.exception_alert_after_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.exception_alert_batch` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.module_lookback_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.ranking_min_attempts` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.ranking_zero_cost_floor_usd` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.reevaluate_batch` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `brain.stall_retry_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `calendar.university_levels` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `coverage.link_search_retry_days` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `d74.monitor_cadence_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `d74.monitor_document_bytes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `d74.monitor_pages_per_tick` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `engine_pilot.gap_batch` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `engine_pilot.starts_per_tick` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.enabled` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.kept_pages` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.min_holds` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.per_tick` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.retry_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.text_wait_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `layer3_rules.window_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `mapping.autobuild_batch` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `mapping.autobuild_mine_batch` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `mapping.autobuild_retry_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `mapping.autobuild_text_asks` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `mapping.build_order` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `mdg.reaper_batch` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `plans.empty_cycles_quiet_days` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `plans.stalled_onboarding_quiet_days` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `proof_pending.jobs_per_run` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `proof_pending.run_seconds` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `provider.small_parallel` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `provider.small_revisit_days` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `reading.lean_sections_eval_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `recovery.cohort_refresh_per_run` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `recovery.read_tries` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `requeue.intake_dates_hard_holds` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `requeue.max_items` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `reread.max_queue_minutes` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `reread.pages_per_run` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `reread.reads_per_minute` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `retry.scholarship_transient_cycles_max` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `retry.scholarship_transient_park_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `retry.scholarship_transient_recover_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `rules.review_batch_max` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.classify_candidate_budget` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.escalate_after_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.max_age_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.recheck_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.reclassify_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.recover_listings_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.recover_per_provider_max` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.recover_register_pages_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.recover_stored_reads_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.scope_states_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_cov.verify_after_hours` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `sch_elig.policy_refused_too` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| setting | `scholarship.discovery_settle_on` | UNTETHER-01 CORE (inventory rule: used-by-retired) |
| table | `catalogue.outcome_benchmarks` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.acquisition_policies` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.adapter_shadow_reads` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.adapter_shadow_settings` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.aer_det_pages` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_det_readings` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_gridlock_reports` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_identity_revalidations` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_replacement_routes` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_row_repairs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_source_decisions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_source_rules` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_uniwide_partial_shadow` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.aer_v2_identity_fixture` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_v2_identity_settlements` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.aer_v2_sample` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.alert_delivery_attempts` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.alert_delivery_batches` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.brain_exception_notices` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.brain_requalify_owner_queue` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.brain_requalify_refusal_records` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.campus_region_cleared` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.cdesc_e16_reoffer_state` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.chat_relay_reads` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.controller_cohorts` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.counsellor_feedback_reader_state` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.country_lane_runtime` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.d74_provider_consumer_daily` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.d74_writer_domains` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.enrich_coverage_snapshots` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.enrich_plan_auto_runs` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.enrich_plan_control` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.enrich_plan_noop` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.enrich_requeue_events` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.enrich_value_retractions` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.evidence_entity_backfills` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.evidence_storage_dedupe_log` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.fee_exposure_cohort` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.fee_rule_admissions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.fee_wording_rules` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.fid_det_call_queue` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.field_absence_recovery` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.field_absence_recovery_runs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.field_extract_binding_jobs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.function_rollbacks` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.intake_coverage_checkpoints` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.intake_nearest_start_shadow` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.intake_revisit_backfill_batches` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.intake_revisit_backfill_log` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.l4_rule4_holds` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.layer2_country_completeness_profiles` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer2_execution_policies` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer2_execution_policy` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer2_provider_catalogue_submissions` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer2_provider_probe_requests` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer2_scholarship_discovery_candidates` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_fact_handoffs` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_holdout_cases` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_holdout_results` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_holdout_sets` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_provider_credential_audit` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_route_budget` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_route_events` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer3_tier_audits` | UNTETHER-01 CORE (inventory rule: family) |
| table | `pipeline.layer4_intervention_values` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mapping_autobuild_runs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mapping_autoswitch_clock` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mapping_requalify_reads` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mdg_cycle_proposal_changes` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mdg_cycle_proposals` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mdg_evidence_packs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.mdg_field_bits` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.ops_lane_priority_snapshots` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.partner_contact_events` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.paste_20261208_campus_unlink_backup` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.pilot_automation_keys` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.provider_contact_dispositions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.provider_credit_fees` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.provider_representation_events` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.provider_rule_admissions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.publication_control_settings` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.queue_watch_retries` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.recipe_trials` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.reference_institutions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.scholarship_coverage_classify_runs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.scholarship_owner_proposals` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.scholarship_page_searches` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.scholarship_read_retry_cycles` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.scholarship_scope_suggestions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.service_capabilities` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.service_operations` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.site_hint_checks` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.small_provider_consumer_results` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.small_provider_course_dispositions` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.small_provider_document_outcomes` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.small_provider_field_validation` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.small_provider_publications` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `pipeline.source_proof_feed_runs` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `private.mdg_cursor_secret` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `public._ff6_pages` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `ref.fee_periods` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `ref.ranking_sources` | UNTETHER-01 CORE (inventory rule: unused) |
| table | `security.layer3_aggregator_credentials` | UNTETHER-01 CORE (inventory rule: family) |
| table | `security.service_permissions` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.au_nz_enrichment_backlog_summary_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.cf245_layer3_fee_validation_backlog_v1` | UNTETHER-01 CORE (inventory rule: family) |
| view | `pipeline.course_title_siblings_v` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.engine_gap_inputs` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.evidence_acquisition_provenance_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.field_absence_recovery_providers` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.intakes_absence_classes` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.layer2_enrichment_hourly_v1` | UNTETHER-01 CORE (inventory rule: family) |
| view | `pipeline.layer2_enrichment_operational_ledger_v1` | UNTETHER-01 CORE (inventory rule: family) |
| view | `pipeline.mapping_qualification_binding_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.mdg_cycle_c23_refresh_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.mdg_cycle_c23_sources_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.reader_allocator_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.reader_job_c1_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.reader_slots_v1` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.scholarship_candidate_classification_stats` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `pipeline.scholarship_verified_detail_reconciliation_candidates` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `public.catalogue_stats` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `public.course_completeness_v2` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `public.ingest_jobs` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `public.pim_attribute_definitions` | UNTETHER-01 CORE (inventory rule: unused) |
| view | `public.scholarship_catalogue_v2` | UNTETHER-01 CORE (inventory rule: unused) |
