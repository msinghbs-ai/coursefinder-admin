-- PASTE-20261208-COORD-494-legacy-retirement.sql
-- CF-247 COORD-494 (Platform Admin 8 Dec 2026 19:43, "start retiring legacy jobs"; prepared by S2-Build 8 Dec 2026 21:00 AEDT).
-- RUN BY THE PLATFORM ADMIN ONLY, in the Supabase SQL editor of project fxcwkweaxjtknorudmwp (never coursefinder-demo). Prepared, not run.
--
-- WHAT IT DOES (one transaction; it stops and changes nothing if any proof no longer holds when it runs):
--   1. cron.unschedule for 84 inactive legacy cron rows (each row is kept in retired.cron_jobs_20261208 first).
--   2. drops 31 functions (each definition is kept in retired.function_defs_20261208 first); 1 more is already gone and is only marked.
--   3. deletes 27 settings rows from pipeline.platform_toolset_settings (kept in retired.platform_toolset_settings_20261208 first).
--   4. drops 3 tables after copying each, with its rows, to retired.<table>_20261208 (50 + 1 + 0 rows).
--   5. sets the 142 entry-matrix runs that are queued and were never run to failed, error "superseded (COORD-494): queued, never run";
--      their ids are kept in retired.entry_matrix_runs_reset_20261208. (The run states are queued/leased/done/failed; there is no "superseded"
--      state, so failed with that error is used. The 15 other queued runs are re-reads queued again, CQU's of tonight among them: untouched.)
--   6. marks the 149 retired parts 'retired' in pipeline.component_register.
--   Edge functions (3) cannot be deleted from SQL: the commands are listed at the end, for the Platform Admin to run after the commit.
--
-- THE PROOF (read only, 8 Dec 2026 20:30-21:00 AEDT), for each of the 194 retiring parts past retire_after:
--   - no caller in live code: no live database function, view, trigger or cron command names it, other than parts retired in this same file;
--     no front-end, edge-function, script, workflow or reader-container source names it (Pilot main, migrations excluded);
--   - no cron row active (the job rows are all inactive; each was switched off when marked retiring, 14 days or more before retire_after,
--     and none ran in the kept cron history, 29 Nov to now);
--   - no reference from a dispatcher target (pipeline.rollup_targets, pipeline.field_execution_registry, pipeline.admission_rules);
--   - none is in the consumer API baseline (pipeline.consumer_api_baseline), so G3 is not touched.
--   Function call counts are not tracked here (track_functions = none), so "no read" rests on the caller proof above.
--   RESULT: RETIRE 149 (84 jobs, 32 functions, 27 settings, 3 tables, 3 edge functions); KEEP 45, each with its reason below.
--
-- KEEP (fails the proof; not touched):
--   job           provider-fee-ranges-refresh: its cron row (jobid 117) is ACTIVE and ran today (8 Dec 08:57 UTC)
--   function      public.svc_cf245_capture_coverage_snapshot: named by pipeline.rollup_targets target coursefinder-cf245-enrichment-coverage-snapshot (disabled 18 Nov); retire that target row first
--   function      public.svc_cf245_refresh_hourly_admin_cache: named by pipeline.rollup_targets target coursefinder-cf245-enrichment-hourly-admin-cache (disabled 18 Nov); retire that target row first
--   function      security.admin_enrichment_operations_read: called by public.admin_read (live)
--   function      security.aer_uniwide_partial_shadow_v1: named by pipeline.admission_rules rule aer-uniwide-partial-shadow (disabled 21 Nov); retire that rule row first
--   table         pipeline.enrichment_coverage_snapshots: read and written by the two kept svc_cf245 functions and security.admin_enrichment_operations_read
--   table         pipeline.layer2_enrichment_hourly_admin_cache_v1: read and written by the kept svc_cf245 function and security.admin_enrichment_operations_read
--   table         pipeline.toolset_sample_items: used by functions not marked retiring: public.svc_toolset_sample_left, _next, _record, _release
--   table         pipeline.toolset_sample_runs: used by functions not marked retiring: public.svc_toolset_sample_close, _next, _record, security.toolset_sample_notices_v1
--   edge_function layer1-ca-cna-programs: named by pipeline.svc_pilot_invoke_edge (live)
--   setting       firecrawl.builder_model: read by public.admin_ai_config_read, security.adapter_builder_budget, security.ai_settings_not_read_v1
--   setting       pipeline.entry.matrix_model: read by the coverage-sweep edge function (index.ts, entry.ts) and security.ai_settings_not_read_v1
--   setting       pipeline.ops.ai_diagnosis_model: read by security.ai_settings_not_read_v1
--   setting       pipeline.worker.outcome_failed_runs: read by security.worker_outcome_check_v1 (not marked retiring)
--   setting       scrapingbee.plan_counted_from: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       scrapingbee.plan_credits: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       scrapingbee.plan_max_concurrency: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       scrapingbee.plan_name: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       scrapingbee.plan_renews_monthly: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       scrapingbee.plan_reserve: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       serper.plan_counted_from: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       serper.plan_credits: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       serper.plan_max_concurrency: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       serper.plan_name: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       serper.plan_renews_monthly: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       serper.plan_reserve: read by security.toolset_plan_status (and Firecrawl/Toolsets reads); the key name is shared with live toolsets
--   setting       scrapingbee.sample_credits_per_run: read by public.svc_toolset_sample_next and _record (not marked retiring)
--   setting       serper.sample_credits_per_run: read by public.svc_toolset_sample_next and _record (not marked retiring)
--   setting       scrapingbee.wait_ms: read by public.admin_uni_adapter_write (live)
--   screen        (16 screens marked retiring): front-end code: removal is the UI clean-up (COORD-495), held for the Platform Admin's yes by name
--
-- Nothing here is an admitted record (escalation (e) does not apply). Nothing in the consumer API. The undo section is at the end.

begin;

create schema if not exists retired;
revoke all on schema retired from public, anon, authenticated;
comment on schema retired is 'CF-247 COORD-494 (8 Dec 2026): copies of the legacy parts retired by PASTE-20261208-COORD-494, kept for the undo.';

-- 0. the proof again, at run time; any failure stops the whole file
do $proof$
declare v_jobs text[] := array['adapter-build-readiness', 'adapter-overwrite', 'admin-read-snapshots', 'admin-summary-snapshots-refresh', 'aer-outcome-register', 'aer-v2-identity-settle', 'aer-v2-shadow', 'api-usage-rollup', 'boost-benchmark', 'central-find', 'companion-read', 'course-completeness-build', 'course-coverage-build', 'course-coverage-snapshot', 'course-description-stale-retire', 'course-field-source-build', 'course-link-reverse', 'course-link-search-worker', 'course-list-read', 'course-url-fill', 'coursefinder-cf245-enrichment-coverage-snapshot', 'coursefinder-cf245-enrichment-hourly-admin-cache', 'coursefinder-data-quality-overview-refresh', 'coverage-admit', 'coverage-admit-intakes', 'coverage-ai-match', 'coverage-discover', 'coverage-discover-2', 'coverage-find-site', 'coverage-reextract', 'coverage-reidentify', 'credential-read', 'cron-history-retention', 'cron-history-trim', 'data-delivery', 'destination-abs-load', 'destination-climate-load', 'destination-page-facts-load', 'enrich-coverage-snapshot', 'evidence-filter-options-refresh', 'exit-awards-apply', 'fee-period-settle', 'fee-wording-rules', 'firecrawl-panel-figures', 'host-pages-apply', 'intake-dates-apply', 'intake-rule-b-qualify', 'l4-rule-fee-year-align', 'l4-rule-low-agreement', 'l4-rule-unofficial-source', 'lane-funnel', 'layer4-auto-admit', 'lean-qualify', 'lean-sections-eval', 'logo-find', 'onboarding-pilot-snapshot', 'ops-diagnose', 'ops-scorecard', 'page-text', 'policy-add-tests', 'policy-auto-approve', 'process-results', 'programme-discover', 'programme-read', 'progress-snapshot', 'provider-basis-rule-admit', 'provider-calendar-defaults', 'provider-calendar-intakes', 'provider-contact-page', 'provider-english-defaults', 'provider-facts', 'provider-fee-profiles-apply', 'provider-field-daily', 'provider-priority-refresh', 'provider-rule-admit', 'reread-pilot', 'scholarship-discovery-settle', 'scholarship-listing', 'settings-backup-daily', 'source-find', 'stats-15m', 'storage-size-daily', 'toolset-use-daily', 'worker-outcome-check'];
        v_fns text[] := array['public.admin_ai_config(text,jsonb)', 'public.admin_search_pass_read()', 'public.admin_search_pass_start(text)', 'public.admin_toolset_sample_write(text,jsonb)', 'public.admin_toolset_samples_read(uuid)', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview(integer)', 'public.scheduler_policies_list_v1(integer,integer,text)', 'public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text)', 'public.scheduler_policy_run_now_v1(uuid,text)', 'public.svc_nz_cop_record(text,jsonb,text)', 'public.svc_search_pass_bind(uuid)', 'public.svc_toolset_sample_continue(uuid)', 'public.zoho_v2_export(text)', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text)', 'security.aer_uniwide_partial_shadow_report_v1()', 'security.calendar_default_intakes_apply_v1()', 'security.course_recognition_item_v1(jsonb)', 'security.intake_dates_plan_v1(uuid[],integer)', 'security.intake_dates_plan_v2(uuid[],integer)', 'security.l4_rule_low_agreement_v1()', 'security.link_rollover_claim_v1(integer)', 'security.platform_alerts_confirm_v1(bigint[],boolean,text)', 'security.platform_alerts_take_v1(text)', 'security.queue_watch_alerts_take_v1(text,text)', 'security.refresh_intelligence_overview_impl(integer)', 'security.scheduler_policies_list_v1_browser_bridge(integer,integer,text)', 'security.semester_intake_apply_v1(uuid)', 'security.toolset_pass_backlog(text)'];
        v_settings text[] := array['pipeline.batch.course_link_reverse', 'pipeline.batch.evidence_purge_check', 'pipeline.calendar.university_levels', 'scrapingbee.premium_proxy', 'scrapingbee.render_js', 'scrapingbee.sample_cases_per_country', 'scrapingbee.sample_concurrency', 'scrapingbee.sample_countries', 'scrapingbee.sample_seconds_per_call', 'scrapingbee.title_match_min', 'scrapingbee.usd_per_1k_credits', 'serper.course_like_url', 'serper.course_query', 'serper.course_site_filter', 'serper.directory_hosts', 'serper.pass_auto_continue', 'serper.pass_cases_per_country', 'serper.pass_credits_per_run', 'serper.pass_refind_unreadable', 'serper.provider_query', 'serper.results_per_query', 'serper.sample_cases_per_country', 'serper.sample_concurrency', 'serper.sample_countries', 'serper.sample_seconds_per_call', 'serper.title_match_min', 'serper.usd_per_1k_credits'];
        v_tables text[] := array['pipeline.aer_v2_eval_cases', 'pipeline.aer_v2_eval_plans', 'pipeline.layer4_rule_run_items'];
        v_short text[]; v_bad text; n int;
begin
  -- jobs: every row exists and is inactive
  select count(*) into n from cron.job where jobname = any (v_jobs) and active = false;
  if n <> 84 then raise exception 'COORD-494 proof: % of 84 legacy cron rows found inactive', n; end if;
  -- functions: each exists, and no live function outside this list names it
  for v_bad in select s from unnest(v_fns) s where to_regprocedure(s) is null loop raise exception 'COORD-494 proof: % is missing', v_bad; end loop;
  select string_agg(distinct f.fq || ' names ' || x.short, '; ') into v_bad
    from (select regexp_replace(split_part(s, '(', 1), '^[a-z_]+\.', '') short from unnest(v_fns) s) x,
         (select p.oid, n.nspname || '.' || p.proname fq, p.proname, pg_get_functiondef(p.oid) d from pg_proc p join pg_namespace n on n.oid = p.pronamespace
           where n.nspname in ('public', 'security', 'pipeline', 'search', 'api', 'catalogue') and p.prokind = 'f'
             and p.oid <> all (select to_regprocedure(s)::oid from unnest(v_fns) s)) f
   where f.proname <> x.short and f.d ~ ('\m' || x.short || '\M');
  if v_bad is not null then raise exception 'COORD-494 proof: a live function names a function to drop: %', v_bad; end if;
  select string_agg(jobname, ', ') into v_bad from cron.job c, unnest(v_fns) s
   where c.active and c.command ~ ('\m' || regexp_replace(split_part(s, '(', 1), '^[a-z_]+\.', '') || '\M');
  if v_bad is not null then raise exception 'COORD-494 proof: an active cron row names a function to drop: %', v_bad; end if;
  -- settings: each row exists
  select count(*) into n from pipeline.platform_toolset_settings where toolset_key || '.' || key = any (v_settings);
  if n <> 27 then raise exception 'COORD-494 proof: % of 27 settings rows found', n; end if;
  -- tables: each exists and no live function, view or foreign key from another table names it
  for v_bad in select t from unnest(v_tables) t where to_regclass(t) is null loop raise exception 'COORD-494 proof: % is missing', v_bad; end loop;
  select string_agg(n.nspname || '.' || p.proname || ' names ' || t, '; ') into v_bad
    from pg_proc p join pg_namespace n on n.oid = p.pronamespace, unnest(v_tables) t
   where n.nspname not in ('pg_catalog', 'information_schema') and p.prokind = 'f' and pg_get_functiondef(p.oid) ~ ('\m' || split_part(t, '.', 2) || '\M');
  if v_bad is not null then raise exception 'COORD-494 proof: a live function names a table to drop: %', v_bad; end if;
  select string_agg(conrelid::regclass::text, ', ') into v_bad from pg_constraint
   where contype = 'f' and confrelid::regclass::text = any (v_tables) and conrelid::regclass::text <> all (v_tables);
  if v_bad is not null then raise exception 'COORD-494 proof: another table has a foreign key to a table to drop: %', v_bad; end if;
  raise notice 'COORD-494 proof holds at run time';
end $proof$;

-- before counts
create temp table coord494_counts as
select 'before' at_, (select count(*) from cron.job) cron_rows, (select count(*) from cron.job where active) cron_active,
       (select count(*) from pipeline.platform_toolset_settings) settings_rows,
       (select count(*) from pipeline.component_register where status = 'retiring') register_retiring,
       (select count(*) from pipeline.entry_matrix_runs where state = 'queued') runs_queued;

-- 1. legacy cron rows: copy, then unschedule
create table retired.cron_jobs_20261208 as select * from cron.job where jobname = any (array['adapter-build-readiness', 'adapter-overwrite', 'admin-read-snapshots', 'admin-summary-snapshots-refresh', 'aer-outcome-register', 'aer-v2-identity-settle', 'aer-v2-shadow', 'api-usage-rollup', 'boost-benchmark', 'central-find', 'companion-read', 'course-completeness-build', 'course-coverage-build', 'course-coverage-snapshot', 'course-description-stale-retire', 'course-field-source-build', 'course-link-reverse', 'course-link-search-worker', 'course-list-read', 'course-url-fill', 'coursefinder-cf245-enrichment-coverage-snapshot', 'coursefinder-cf245-enrichment-hourly-admin-cache', 'coursefinder-data-quality-overview-refresh', 'coverage-admit', 'coverage-admit-intakes', 'coverage-ai-match', 'coverage-discover', 'coverage-discover-2', 'coverage-find-site', 'coverage-reextract', 'coverage-reidentify', 'credential-read', 'cron-history-retention', 'cron-history-trim', 'data-delivery', 'destination-abs-load', 'destination-climate-load', 'destination-page-facts-load', 'enrich-coverage-snapshot', 'evidence-filter-options-refresh', 'exit-awards-apply', 'fee-period-settle', 'fee-wording-rules', 'firecrawl-panel-figures', 'host-pages-apply', 'intake-dates-apply', 'intake-rule-b-qualify', 'l4-rule-fee-year-align', 'l4-rule-low-agreement', 'l4-rule-unofficial-source', 'lane-funnel', 'layer4-auto-admit', 'lean-qualify', 'lean-sections-eval', 'logo-find', 'onboarding-pilot-snapshot', 'ops-diagnose', 'ops-scorecard', 'page-text', 'policy-add-tests', 'policy-auto-approve', 'process-results', 'programme-discover', 'programme-read', 'progress-snapshot', 'provider-basis-rule-admit', 'provider-calendar-defaults', 'provider-calendar-intakes', 'provider-contact-page', 'provider-english-defaults', 'provider-facts', 'provider-fee-profiles-apply', 'provider-field-daily', 'provider-priority-refresh', 'provider-rule-admit', 'reread-pilot', 'scholarship-discovery-settle', 'scholarship-listing', 'settings-backup-daily', 'source-find', 'stats-15m', 'storage-size-daily', 'toolset-use-daily', 'worker-outcome-check']) and active = false;
select cron.unschedule(jobid) from retired.cron_jobs_20261208;

-- 2. functions: keep each definition, then drop (no cascade: a dependent object stops the file)
create table retired.function_defs_20261208 as
select s signature, pg_get_functiondef(to_regprocedure(s)) definition from unnest(array['public.admin_ai_config(text,jsonb)', 'public.admin_search_pass_read()', 'public.admin_search_pass_start(text)', 'public.admin_toolset_sample_write(text,jsonb)', 'public.admin_toolset_samples_read(uuid)', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview(integer)', 'public.scheduler_policies_list_v1(integer,integer,text)', 'public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text)', 'public.scheduler_policy_run_now_v1(uuid,text)', 'public.svc_nz_cop_record(text,jsonb,text)', 'public.svc_search_pass_bind(uuid)', 'public.svc_toolset_sample_continue(uuid)', 'public.zoho_v2_export(text)', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text)', 'security.aer_uniwide_partial_shadow_report_v1()', 'security.calendar_default_intakes_apply_v1()', 'security.course_recognition_item_v1(jsonb)', 'security.intake_dates_plan_v1(uuid[],integer)', 'security.intake_dates_plan_v2(uuid[],integer)', 'security.l4_rule_low_agreement_v1()', 'security.link_rollover_claim_v1(integer)', 'security.platform_alerts_confirm_v1(bigint[],boolean,text)', 'security.platform_alerts_take_v1(text)', 'security.queue_watch_alerts_take_v1(text,text)', 'security.refresh_intelligence_overview_impl(integer)', 'security.scheduler_policies_list_v1_browser_bridge(integer,integer,text)', 'security.semester_intake_apply_v1(uuid)', 'security.toolset_pass_backlog(text)']) s;

drop function public.admin_ai_config(text,jsonb);
drop function public.admin_search_pass_read();
drop function public.admin_search_pass_start(text);
drop function public.admin_toolset_sample_write(text,jsonb);
drop function public.admin_toolset_samples_read(uuid);
drop function public.layer2_provider_asset_fetch_routes();
drop function public.refresh_intelligence_overview(integer);
drop function public.scheduler_policies_list_v1(integer,integer,text);
drop function public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text);
drop function public.scheduler_policy_run_now_v1(uuid,text);
drop function public.svc_nz_cop_record(text,jsonb,text);
drop function public.svc_search_pass_bind(uuid);
drop function public.svc_toolset_sample_continue(uuid);
drop function public.zoho_v2_export(text);
drop function search.refresh_course_documents_v2(boolean);
drop function security.admin_campus_page_fast(jsonb);
drop function security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text);
drop function security.aer_uniwide_partial_shadow_report_v1();
drop function security.calendar_default_intakes_apply_v1();
drop function security.course_recognition_item_v1(jsonb);
drop function security.intake_dates_plan_v1(uuid[],integer);
drop function security.intake_dates_plan_v2(uuid[],integer);
drop function security.l4_rule_low_agreement_v1();
drop function security.link_rollover_claim_v1(integer);
drop function security.platform_alerts_confirm_v1(bigint[],boolean,text);
drop function security.platform_alerts_take_v1(text);
drop function security.queue_watch_alerts_take_v1(text,text);
drop function security.refresh_intelligence_overview_impl(integer);
drop function security.scheduler_policies_list_v1_browser_bridge(integer,integer,text);
drop function security.semester_intake_apply_v1(uuid);
drop function security.toolset_pass_backlog(text);

-- 3. settings rows: copy, then delete
create table retired.platform_toolset_settings_20261208 as
select * from pipeline.platform_toolset_settings where toolset_key || '.' || key = any (array['pipeline.batch.course_link_reverse', 'pipeline.batch.evidence_purge_check', 'pipeline.calendar.university_levels', 'scrapingbee.premium_proxy', 'scrapingbee.render_js', 'scrapingbee.sample_cases_per_country', 'scrapingbee.sample_concurrency', 'scrapingbee.sample_countries', 'scrapingbee.sample_seconds_per_call', 'scrapingbee.title_match_min', 'scrapingbee.usd_per_1k_credits', 'serper.course_like_url', 'serper.course_query', 'serper.course_site_filter', 'serper.directory_hosts', 'serper.pass_auto_continue', 'serper.pass_cases_per_country', 'serper.pass_credits_per_run', 'serper.pass_refind_unreadable', 'serper.provider_query', 'serper.results_per_query', 'serper.sample_cases_per_country', 'serper.sample_concurrency', 'serper.sample_countries', 'serper.sample_seconds_per_call', 'serper.title_match_min', 'serper.usd_per_1k_credits']);
delete from pipeline.platform_toolset_settings where toolset_key || '.' || key = any (array['pipeline.batch.course_link_reverse', 'pipeline.batch.evidence_purge_check', 'pipeline.calendar.university_levels', 'scrapingbee.premium_proxy', 'scrapingbee.render_js', 'scrapingbee.sample_cases_per_country', 'scrapingbee.sample_concurrency', 'scrapingbee.sample_countries', 'scrapingbee.sample_seconds_per_call', 'scrapingbee.title_match_min', 'scrapingbee.usd_per_1k_credits', 'serper.course_like_url', 'serper.course_query', 'serper.course_site_filter', 'serper.directory_hosts', 'serper.pass_auto_continue', 'serper.pass_cases_per_country', 'serper.pass_credits_per_run', 'serper.pass_refind_unreadable', 'serper.provider_query', 'serper.results_per_query', 'serper.sample_cases_per_country', 'serper.sample_concurrency', 'serper.sample_countries', 'serper.sample_seconds_per_call', 'serper.title_match_min', 'serper.usd_per_1k_credits']);

-- 4. tables: copy with rows, then drop (no cascade)
create table retired.aer_v2_eval_cases_20261208 (like pipeline.aer_v2_eval_cases including all excluding defaults);  -- defaults are restored by the undo (a copied serial default would block the drop)
insert into retired.aer_v2_eval_cases_20261208 select * from pipeline.aer_v2_eval_cases;
drop table pipeline.aer_v2_eval_cases;
create table retired.aer_v2_eval_plans_20261208 (like pipeline.aer_v2_eval_plans including all excluding defaults);  -- defaults are restored by the undo (a copied serial default would block the drop)
insert into retired.aer_v2_eval_plans_20261208 select * from pipeline.aer_v2_eval_plans;
drop table pipeline.aer_v2_eval_plans;
create table retired.layer4_rule_run_items_20261208 (like pipeline.layer4_rule_run_items including all excluding defaults);  -- defaults are restored by the undo (a copied serial default would block the drop)
insert into retired.layer4_rule_run_items_20261208 select * from pipeline.layer4_rule_run_items;
drop table pipeline.layer4_rule_run_items;

-- 5. entry-matrix runs queued and never run
create table retired.entry_matrix_runs_reset_20261208 as
select id, state, error, updated_at from pipeline.entry_matrix_runs
 where state = 'queued' and done_at is null and coalesce(attempts, 0) = 0 and jsonb_array_length(coalesce(previous_results, '[]'::jsonb)) = 0;
update pipeline.entry_matrix_runs r set state = 'failed', error = 'superseded (COORD-494): queued, never run', updated_at = now()
  from retired.entry_matrix_runs_reset_20261208 x where r.id = x.id;

-- 6. component register
update pipeline.component_register set status = 'retired', updated_at = now(),
       note = coalesce(note || ' | ', '') || 'retired 8 Dec 2026 by PASTE-20261208-COORD-494 (proved unused; copies in schema retired)'
 where status = 'retiring' and (
       (kind = 'job' and name = any (array['adapter-build-readiness', 'adapter-overwrite', 'admin-read-snapshots', 'admin-summary-snapshots-refresh', 'aer-outcome-register', 'aer-v2-identity-settle', 'aer-v2-shadow', 'api-usage-rollup', 'boost-benchmark', 'central-find', 'companion-read', 'course-completeness-build', 'course-coverage-build', 'course-coverage-snapshot', 'course-description-stale-retire', 'course-field-source-build', 'course-link-reverse', 'course-link-search-worker', 'course-list-read', 'course-url-fill', 'coursefinder-cf245-enrichment-coverage-snapshot', 'coursefinder-cf245-enrichment-hourly-admin-cache', 'coursefinder-data-quality-overview-refresh', 'coverage-admit', 'coverage-admit-intakes', 'coverage-ai-match', 'coverage-discover', 'coverage-discover-2', 'coverage-find-site', 'coverage-reextract', 'coverage-reidentify', 'credential-read', 'cron-history-retention', 'cron-history-trim', 'data-delivery', 'destination-abs-load', 'destination-climate-load', 'destination-page-facts-load', 'enrich-coverage-snapshot', 'evidence-filter-options-refresh', 'exit-awards-apply', 'fee-period-settle', 'fee-wording-rules', 'firecrawl-panel-figures', 'host-pages-apply', 'intake-dates-apply', 'intake-rule-b-qualify', 'l4-rule-fee-year-align', 'l4-rule-low-agreement', 'l4-rule-unofficial-source', 'lane-funnel', 'layer4-auto-admit', 'lean-qualify', 'lean-sections-eval', 'logo-find', 'onboarding-pilot-snapshot', 'ops-diagnose', 'ops-scorecard', 'page-text', 'policy-add-tests', 'policy-auto-approve', 'process-results', 'programme-discover', 'programme-read', 'progress-snapshot', 'provider-basis-rule-admit', 'provider-calendar-defaults', 'provider-calendar-intakes', 'provider-contact-page', 'provider-english-defaults', 'provider-facts', 'provider-fee-profiles-apply', 'provider-field-daily', 'provider-priority-refresh', 'provider-rule-admit', 'reread-pilot', 'scholarship-discovery-settle', 'scholarship-listing', 'settings-backup-daily', 'source-find', 'stats-15m', 'storage-size-daily', 'toolset-use-daily', 'worker-outcome-check']))
    or (kind = 'function' and name = any (array['public.admin_ai_config(text,jsonb)', 'public.admin_search_pass_read', 'public.admin_search_pass_start', 'public.admin_toolset_sample_write', 'public.admin_toolset_samples_read', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview', 'public.scheduler_policies_list_v1', 'public.scheduler_policy_edit_v1', 'public.scheduler_policy_run_now_v1', 'public.svc_nz_cop_record', 'public.svc_search_pass_bind', 'public.svc_toolset_sample_continue', 'public.zoho_v2_export(text)', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2', 'security.aer_uniwide_partial_shadow_report_v1', 'security.calendar_default_intakes_apply_v1', 'security.course_recognition_item_v1', 'security.intake_dates_plan_v1', 'security.intake_dates_plan_v2', 'security.l4_rule_low_agreement_v1', 'security.link_rollover_claim_v1', 'security.platform_alerts_confirm_v1', 'security.platform_alerts_take_v1', 'security.queue_watch_alerts_take_v1', 'security.refresh_intelligence_overview_impl', 'security.scheduler_policies_list_v1_browser_bridge', 'security.semester_intake_apply_v1', 'security.toolset_pass_backlog', 'security.evidence_purge_prepare_v1']))
    or (kind = 'setting' and name = any (array['pipeline.batch.course_link_reverse', 'pipeline.batch.evidence_purge_check', 'pipeline.calendar.university_levels', 'scrapingbee.premium_proxy', 'scrapingbee.render_js', 'scrapingbee.sample_cases_per_country', 'scrapingbee.sample_concurrency', 'scrapingbee.sample_countries', 'scrapingbee.sample_seconds_per_call', 'scrapingbee.title_match_min', 'scrapingbee.usd_per_1k_credits', 'serper.course_like_url', 'serper.course_query', 'serper.course_site_filter', 'serper.directory_hosts', 'serper.pass_auto_continue', 'serper.pass_cases_per_country', 'serper.pass_credits_per_run', 'serper.pass_refind_unreadable', 'serper.provider_query', 'serper.results_per_query', 'serper.sample_cases_per_country', 'serper.sample_concurrency', 'serper.sample_countries', 'serper.sample_seconds_per_call', 'serper.title_match_min', 'serper.usd_per_1k_credits']))
    or (kind = 'table' and name = any (array['pipeline.aer_v2_eval_cases', 'pipeline.aer_v2_eval_plans', 'pipeline.layer4_rule_run_items']))
    or (kind = 'edge_function' and name = any (array['layer1-ca-confederation-programs', 'layer1-ca-loyalist-programs', 'toolset-runner'])));

insert into pipeline.admin_control_events(area, action, target, detail, actor)
values ('housekeeping', 'legacy_retired', 'pipeline.component_register',
        jsonb_build_object('paste', 'PASTE-20261208-COORD-494', 'jobs', 84, 'functions', 32, 'settings', 27, 'tables', 3, 'edge_functions', 3, 'kept', 45,
                           'entry_runs_failed', (select count(*) from retired.entry_matrix_runs_reset_20261208)), auth.uid());

-- after counts and the checks
insert into coord494_counts
select 'after', (select count(*) from cron.job), (select count(*) from cron.job where active), (select count(*) from pipeline.platform_toolset_settings),
       (select count(*) from pipeline.component_register where status = 'retiring'), (select count(*) from pipeline.entry_matrix_runs where state = 'queued');
do $after$
declare b record; a record; n int;
begin
  select * into b from coord494_counts where at_ = 'before'; select * into a from coord494_counts where at_ = 'after';
  if b.cron_rows - a.cron_rows <> 84 then raise exception 'COORD-494 after: % cron rows removed, expected 84', b.cron_rows - a.cron_rows; end if;
  if a.cron_active <> b.cron_active then raise exception 'COORD-494 after: active cron rows changed (% to %)', b.cron_active, a.cron_active; end if;
  if b.settings_rows - a.settings_rows <> 27 then raise exception 'COORD-494 after: % settings rows removed, expected 27', b.settings_rows - a.settings_rows; end if;
  select count(*) into n from pipeline.component_register where note like '%PASTE-20261208-COORD-494%' and status = 'retired';
  if n <> 149 then raise exception 'COORD-494 after: % parts marked retired, expected 149', n; end if;
  raise notice 'COORD-494 done: before %, after %', to_jsonb(b), to_jsonb(a);
end $after$;
select * from coord494_counts order by at_ desc;

commit;

-- EDGE FUNCTIONS (3), after the commit, by the Platform Admin (Supabase CLI or dashboard › Edge Functions › delete):
--   supabase functions delete layer1-ca-confederation-programs --project-ref fxcwkweaxjtknorudmwp
--   supabase functions delete layer1-ca-loyalist-programs --project-ref fxcwkweaxjtknorudmwp
--   supabase functions delete toolset-runner --project-ref fxcwkweaxjtknorudmwp
--   Their source folders stay in Pilot supabase/functions/ until a Pilot PR you approve by name removes them (Deploy on merge only deploys
--   functions whose files change, so they are not re-created meanwhile). Undo: redeploy from that folder.

-- UNDO (only if needed; run as one transaction):
-- begin;
--   -- settings
--   insert into pipeline.platform_toolset_settings select * from retired.platform_toolset_settings_20261208;
--   -- tables (structure, rows, then the foreign key and the defaults below)
--   create table pipeline.aer_v2_eval_cases (like retired.aer_v2_eval_cases_20261208 including all); insert into pipeline.aer_v2_eval_cases select * from retired.aer_v2_eval_cases_20261208;
--   create table pipeline.aer_v2_eval_plans (like retired.aer_v2_eval_plans_20261208 including all); insert into pipeline.aer_v2_eval_plans select * from retired.aer_v2_eval_plans_20261208;
--   create table pipeline.layer4_rule_run_items (like retired.layer4_rule_run_items_20261208 including all); insert into pipeline.layer4_rule_run_items select * from retired.layer4_rule_run_items_20261208;
--   alter table pipeline.layer4_rule_run_items add foreign key (run_id) references pipeline.layer4_rule_runs(id);
--   -- the column defaults as they were
--   alter table pipeline.aer_v2_eval_cases alter column selected_at set default now();
--   create sequence pipeline.aer_v2_eval_plans_id_seq owned by pipeline.aer_v2_eval_plans.id;
--   select setval('pipeline.aer_v2_eval_plans_id_seq', coalesce((select max(id) from pipeline.aer_v2_eval_plans), 0) + 1, false);
--   alter table pipeline.aer_v2_eval_plans alter column id set default nextval('pipeline.aer_v2_eval_plans_id_seq'), alter column created_at set default now(),
--     alter column status set default 'proposed';
--   alter table pipeline.layer4_rule_run_items alter column at set default now(), alter column reasons set default '{}'::text[];
--   -- functions (each definition as it was)
--   do $u$ declare r record; begin for r in select definition from retired.function_defs_20261208 loop execute r.definition; end loop; end $u$;
--   -- cron rows, scheduled again and left inactive as they were
--   select cron.schedule(jobname, schedule, command) from retired.cron_jobs_20261208;
--   update cron.job set active = false where jobname in (select jobname from retired.cron_jobs_20261208);
--   -- entry-matrix runs
--   update pipeline.entry_matrix_runs r set state = x.state, error = x.error from retired.entry_matrix_runs_reset_20261208 x where r.id = x.id;
--   -- register
--   update pipeline.component_register set status = 'retiring' where note like '%PASTE-20261208-COORD-494%';
-- commit;
-- (Function grants are restored by the definitions only in part: re-run any grant listed in the original migration if a caller needs it.)
