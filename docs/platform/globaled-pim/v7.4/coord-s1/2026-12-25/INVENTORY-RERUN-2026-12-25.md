# Untether inventory re-run against the reviewed copy (release 154 D6 step 5; S1-Build, 25 Dec 2026)

Run: GitHub run 51723398579 (Untether inventory, check=false, main 69838326 after s2185), snapshot on branch `untether-inventory-snapshot` commit e8ec9d02 (2026-12-25T04:23Z). Compared with the reviewed copy `docs/platform/v743-untether/INVENTORY.csv` (unchanged here). Object names and classes only. The reviewed copy is **not** replaced: the classes below are the generator's, not reviewed.

**Summary:** 10679 rows now, 10605 reviewed; **74 new objects**, **0 gone**, **37 class changes**. So the live check (`check=true`) would fail until these are reviewed (gate A rules or explicit classes).

## New objects

| Kind | Object | Generator class | Reason (generator) |
|---|---|---|---|
| function | `public.svc_fee_schedule_same_copy_v1(text,integer,text,text,text)` | UNPLACED | no rule places it; gate A decides |
| function | `public.svc_untether_phase4_cases_store_v1(bigint,text,text,jsonb)` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.admit_now_aer_v1(uuid)` | CORE | UniAdmit/UniGovern |
| function | `security.aer_mapping_draft_decide_v1(uuid,text,text)` | CORE | UniFinder |
| function | `security.aer_rule_sources_sync_v1(uuid)` | UNPLACED | no rule places it; gate A decides |
| function | `security.course_coverage_mark_new_v1()` | UNPLACED | no rule places it; gate A decides |
| function | `security.course_coverage_mark_old_v1()` | UNPLACED | no rule places it; gate A decides |
| function | `security.course_coverage_mark_row_v1()` | UNPLACED | no rule places it; gate A decides |
| function | `security.course_offering_absence_sync_v1(bigint)` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.course_offering_outcome_release_v1(bigint[],text)` | RETIRE | no static caller, schedule, screen or call |
| function | `security.course_offering_read_v1(uuid)` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.course_under_a_year_v1(uuid)` | UNPLACED | no rule places it; gate A decides |
| function | `security.d74_binding_absent_reasons_v1()` | CORE | UniAdmit/UniGovern |
| function | `security.d74_inactive_course_reason_v1(uuid,uuid,text)` | CORE | UniAdmit/UniGovern |
| function | `security.evidence_close_v1(uuid[],text)` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.evidence_linked_v1(uuid[])` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.evidence_object_readback_v1(uuid)` | CORE | UniScout |
| function | `security.fee_headline_current_v1(uuid,integer,jsonb)` | UNPLACED | no rule places it; gate A decides |
| function | `security.fee_schedule_copy_form_ok_v1(text,text)` | UNPLACED | no rule places it; gate A decides |
| function | `security.fee_schedule_same_copy_v1(uuid,text,text)` | UNPLACED | no rule places it; gate A decides |
| function | `security.intake_named_campus_v1(uuid,text)` | UNPLACED | no rule places it; gate A decides |
| function | `security.layer4_course_offering_inbox_counts_v1()` | RETIRE | no static caller, schedule, screen or call |
| function | `security.layer4_course_offering_inbox_decide_v1(text,text,text,text)` | RETIRE | no static caller, schedule, screen or call |
| function | `security.layer4_course_offering_inbox_detail_v1(text)` | CONFIG-SOURCE | holds catalogue literals: institution_name |
| function | `security.layer4_course_offering_inbox_page_v1(jsonb)` | RETIRE | no static caller, schedule, screen or call |
| function | `security.layer4_course_offering_kind_v1()` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.mapping_module_rollback_v2(uuid,text,integer,text)` | CORE | Activation |
| function | `security.provider_country_currency_v1(uuid)` | UNPLACED | no rule places it; gate A decides |
| function | `security.provider_country_registers_v1(uuid)` | UNPLACED | no rule places it; gate A decides |
| function | `security.untether_phase4_run_cases_v1(bigint)` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.value_restore_v1(bigint[],text,text)` | RETIRE | no static caller, schedule, screen or call (named only by tests) |
| function | `security.value_withdraw_v1(text,uuid[],text,text,text,uuid)` | UNPLACED | no rule places it; gate A decides |
| setting | `pipeline.admit_now.aer_read_checks` | CORE | operational setting (G2) |
| setting | `pipeline.entry.scale_max` | RETIRE | used only by RETIRE objects (aer_matrix_machine_exclusions_v1) |
| setting | `pipeline.gap.pair_error_sample` | RETIRE | used only by RETIRE objects (gap_controller_tick_v2) |
| setting | `pipeline.govern.withdraw_max_rows` | CORE | operational setting (G2) |
| spec | `tests/uat/cf-247-s2168-coverage-freshness-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2169-evidence-refresh-fee-copies-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2170-capture-landing-host-robots-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2171-phase4-run-publishes-contract.spec.mjs` | RETIRE | names only RETIRE objects |
| spec | `tests/uat/cf-247-s2172-reslice-harness-tag-boundary-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2173-evidence-refresh-fixes-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2174-admit-now-field-aer-contract.spec.mjs` | CORE | test (G4); names 1 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2175-aer-sources-rule-key-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2176-unifinder-aer-mapping-drafts-contract.spec.mjs` | CORE | test (G4); names 1 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2177-evidence-close-contract.spec.mjs` | CORE | test (G4); names 2 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2178-offering-year-contract.spec.mjs` | CORE | test (G4); names 4 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2179-offering-absence-contract.spec.mjs` | CORE | test (G4); names 3 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2180-untether-equivalence-post-run4-contract.spec.mjs` | CORE | test (G4); names 4 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2181-value-withdraw-route-contract.spec.mjs` | CORE | test (G4); names 1 RETIRE object(s) |
| spec | `tests/uat/cf-247-s2182-untether-equivalence-t07-t09-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2183-untether-equivalence-t10-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2184-untether-equivalence-t12-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-s2185-untether-equivalence-post-run5-contract.spec.mjs` | CORE | test (G4); names 2 RETIRE object(s) |
| spec | `tests/uat/cf-247-untether-acceptance-gate-01-05-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-gate-03-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-gate-04-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-gate-cases-contract.spec.mjs` | CORE | test (G4); names 3 RETIRE object(s) |
| spec | `tests/uat/cf-247-untether-acceptance-identity-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-maint-06-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t04-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t06-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t07-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t08-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t09-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t10-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t12-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-acceptance-t13-contract.spec.mjs` | CORE | test (G4) |
| spec | `tests/uat/cf-247-untether-equivalence-contract.spec.mjs` | CORE | test (G4) |
| table | `pipeline.aer_mapping_drafts` | CORE | UniFinder |
| table | `pipeline.course_coverage_marks` | UNPLACED | no rule places it; gate A decides |
| table | `pipeline.course_offering_items` | UNPLACED | no rule places it; gate A decides |
| table | `pipeline.course_offering_readings` | UNPLACED | no rule places it; gate A decides |
| table | `pipeline.untether_phase4_run_cases` | RETIRE | no static caller, schedule, screen or call (named only by tests) |

## Class changes

| Kind | Object | Reviewed class | Generator class now | Reason (generator) |
|---|---|---|---|---|
| function | `public.svc_entry_matrix_next(integer)` | UNPLACED | RETIRE | component register: retiring, replaced by security.admit_now_aer_v1 (s2174): Admit now field aer on the contai |
| function | `security.aer_container_admit_v1(uuid)` | RETIRE | CORE | UniRead |
| function | `security.aer_container_submit_v1(uuid[],text,text)` | RETIRE | CORE | UniRead |
| function | `security.aer_decision_adapter_v1(uuid)` | RETIRE | UNPLACED | no rule places it; gate A decides |
| function | `security.aer_letter_grade_ok_v1(text,text[])` | RETIRE | UNPLACED | no rule places it; gate A decides |
| function | `security.brain_fee_schedule_hold_v1(bigint,uuid,integer,text)` | RETIRE | UNPLACED | no rule places it; gate A decides |
| function | `security.brain_fee_schedule_step_v1(bigint,text)` | RETIRE | UNPLACED | no rule places it; gate A decides |
| function | `security.d74_course_pages_v1(uuid,uuid)` | CONFIG-SOURCE | CORE | UniAdmit/UniGovern |
| function | `security.field_closure_admitted_v1(uuid,text,integer)` | RETIRE | CORE | UniAdmit/UniGovern |
| function | `security.gap_cause_changed_at_v1(uuid,text)` | RETIRE | UNPLACED | no rule places it; gate A decides |
| function | `security.mapping_module_rollback_v1(uuid,text,text)` | CORE | RETIRE | component register: retiring, replaced by security.mapping_module_rollback_v2 (s2180 GATE-05): the caller name |
| setting | `pipeline.aer.adapter_gpa_max` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_label_words` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_percentage_min` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_qualification_max_chars` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_english_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_identity_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_label_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_numeric_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_one_qualification_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_plausible_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_qualification_scale_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_rule_quote_on` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer.adapter_scale_min_share` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.aer_container.job_items_max` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.entry.matrix_max_rows_per_page` | CORE | RETIRE | used only by RETIRE objects (svc_entry_matrix_next) |
| setting | `pipeline.entry.matrix_max_tokens` | CORE | RETIRE | used only by RETIRE objects (svc_entry_matrix_next) |
| setting | `pipeline.entry.matrix_slice_chars` | CORE | RETIRE | used only by RETIRE objects (svc_entry_matrix_next) |
| setting | `pipeline.entry.matrix_slice_concurrency` | CORE | RETIRE | used only by RETIRE objects (svc_entry_matrix_next) |
| setting | `pipeline.entry.pdf_max_pages` | CORE | RETIRE | used only by RETIRE objects (svc_entry_matrix_next) |
| setting | `pipeline.fee_schedule.lost_reply_after_minutes` | RETIRE | CORE | operational setting (G2) |
| setting | `pipeline.reading.entry_det_only_lease_on` | CORE | RETIRE | used only by RETIRE objects (svc_entry_matrix_next) |
| table | `pipeline.aer_adapter_decisions` | RETIRE | UNPLACED | no rule places it; gate A decides |
| table | `pipeline.aer_container_outcomes` | RETIRE | CORE | UniRead |
| table | `pipeline.aer_qualification_scales` | RETIRE | CORE | Qualification |
| table | `pipeline.aer_row_rules` | RETIRE | UNPLACED | no rule places it; gate A decides |
| table | `pipeline.brain_fee_schedule_course_holds` | RETIRE | UNPLACED | no rule places it; gate A decides |

S1-Build does not set classes. The five s2185 helpers (`intake_named_campus_v1`, `fee_headline_current_v1`, `course_under_a_year_v1`, `provider_country_currency_v1`, `provider_country_registers_v1`) are generic engine helpers of CORE writers and D74 checks; proposed class CORE for COORD-S1's review.
