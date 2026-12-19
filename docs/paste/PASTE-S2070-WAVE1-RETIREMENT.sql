-- PASTE-S2070-WAVE1-RETIREMENT.sql
-- CF-247 Housekeeping-LegacyRetirement-Wave1 (Platform Admin instruction 19 Dec 2026 18:42 AEDT, admin #3876; COORD-S1 release 46). Prepared by S1-Build.
-- For the Platform Admin to run in the Supabase SQL editor of project fxcwkweaxjtknorudmwp (never coursefinder-demo), as one transaction,
-- AFTER Pilot s2070 is live and AFTER the five retired edge functions are deleted (Deploy edge functions, delete_functions).
-- Decision 260: drops happen only by paste file, after a usage check. The usage check (19 Dec 2026, recorded in the S1-Build outbox) is repeated
-- below at run time: if anything changed since, the whole file stops and nothing is removed.
--   * cron: unschedule 132 retiring jobs past retire_after (134 retiring less mdg-daily-cycle and course-url-fill, not yet past). None runs: each is
--     inactive (provider-fee-ranges-refresh switched off by s2070; its live rollup target keeps the work).
--   * functions: drop 33 retiring functions past retire_after with no reference from a live function, trigger, view, active cron command or the code.
--     Held (not dropped): course_url_fill_v1, admin_enrichment_operations_read, d74_batch_c23_v1, d74_english_on_filled_v1,
--     fee_identity_reverify_v1, official_link_admit_v1 (still referenced), svc_nz_cop_record (coverage-sweep calls it), zoho_v2_export
--     (consumer side), and those not yet past retire_after.
--   * tables: drop 3 retiring tables with no reference (aer_v2_eval_cases, aer_v2_eval_plans, layer4_rule_run_items). Held: d74_authorised_scopes and
--     monitor_watch_courses (not yet past retire_after), the two enrichment cache tables (read by admin_read through a held function) and the two
--     toolset_sample tables (read by functions not marked retiring).
--   * component register: what is removed is marked retired.
begin;

do $chk$
declare v text;
begin
  -- 1. the cron rows are still retiring and inactive
  select string_agg(j.jobname, ', ') into v from cron.job j where j.jobname = any (array['adapter-build-readiness', 'adapter-overwrite', 'admin-read-snapshots', 'admin-summary-snapshots-refresh', 'aer-det-sweep', 'aer-machine-admission', 'aer-outcome-register', 'aer-reconcile', 'aer-replay', 'aer-scheduled-read', 'aer-source-discover', 'aer-source-stored-find', 'aer-v2-identity-settle', 'aer-v2-shadow', 'api-usage-rollup', 'boost-benchmark', 'calendar-reread', 'central-find', 'companion-read', 'course-completeness-build', 'course-coverage-build', 'course-coverage-snapshot', 'course-description-machine', 'course-description-stale-retire', 'course-field-source-build', 'course-link-reverse', 'course-link-search', 'course-link-search-worker', 'course-list-read', 'course-relink', 'coursefinder-cf245-enrichment-coverage-snapshot', 'coursefinder-cf245-enrichment-hourly-admin-cache', 'coursefinder-data-quality-overview-refresh', 'coverage-admit', 'coverage-admit-intakes', 'coverage-ai-match', 'coverage-bind', 'coverage-discover', 'coverage-discover-2', 'coverage-find-site', 'coverage-read', 'coverage-read-2', 'coverage-reextract', 'coverage-reidentify', 'credential-read', 'cron-history-retention', 'cron-history-trim', 'data-delivery', 'destination-abs-load', 'destination-climate-load', 'destination-page-facts-load', 'enrich-coverage-snapshot', 'enrich-plan-auto', 'enrich-plan-run', 'entry-matrix-read', 'evidence-filter-options-refresh', 'exit-awards-apply', 'fee-period-settle', 'fee-reader', 'fee-wording-rules', 'fid-det-sweep', 'field-absence-recovery', 'firecrawl-panel-figures', 'host-pages-apply', 'intake-dates-apply', 'intake-rule-b-qualify', 'l4-rule-fee-year-align', 'l4-rule-low-agreement', 'l4-rule-unofficial-source', 'lane-funnel', 'layer2-onboarding-snapshot', 'layer4-auto-admit', 'layer4-link-accept', 'lean-qualify', 'lean-sections-eval', 'link-refresh', 'logo-find', 'onboarding-pilot-snapshot', 'ops-diagnose', 'ops-scorecard', 'page-text', 'policy-add-tests', 'policy-auto-approve', 'process-results', 'programme-discover', 'programme-read', 'progress-snapshot', 'provider-basis-rule-admit', 'provider-calendar-defaults', 'provider-calendar-intakes', 'provider-contact-page', 'provider-description-read', 'provider-description-self-heal', 'provider-english-defaults', 'provider-facts', 'provider-fee-profiles-apply', 'provider-fee-ranges-refresh', 'provider-field-daily', 'provider-priority-refresh', 'provider-rule-admit', 'reread-pilot', 'scholarship-ai-backfill', 'scholarship-ai-extract', 'scholarship-audience', 'scholarship-auto-publish', 'scholarship-course-attribute', 'scholarship-course-attribute-full', 'scholarship-coverage-classify', 'scholarship-coverage-recover', 'scholarship-discover', 'scholarship-discover-refill', 'scholarship-discovery-settle', 'scholarship-eligibility', 'scholarship-fee-alignment', 'scholarship-listing', 'scholarship-listing-accept', 'scholarship-nationality', 'scholarship-publication-review', 'scholarship-read', 'scholarship-recheck', 'scholarship-recheck-queue', 'scholarship-reread-cadence', 'scholarship-scope-auto', 'scholarship-transient-recover', 'settings-backup-daily', 'source-find', 'source-proof-feed', 'stats-15m', 'storage-size-daily', 'toolset-use-daily', 'university-reread-requests', 'worker-outcome-check']) and (j.active or not exists (select 1 from pipeline.component_register r where r.kind = 'job' and r.name = j.jobname and r.status = 'retiring'));
  if v is not null then raise exception 'Stopped: these jobs are active or no longer retiring: %', v; end if;
  -- 2. no live (non-retiring) function, trigger or view uses a function about to be dropped
  select string_agg(f.sig || ' <- ' || qn.nspname || '.' || q.proname, '; ') into v
    from (select s::regprocedure oid, s sig, split_part(split_part(s, '(', 1), '.', 2) fn from unnest(array['public.admin_ai_config(text,jsonb)', 'public.admin_search_pass_read()', 'public.admin_search_pass_start(text)', 'public.admin_toolset_sample_write(text,jsonb)', 'public.admin_toolset_samples_read(uuid)', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview(integer)', 'public.scheduler_policies_list_v1(integer,integer,text)', 'public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text)', 'public.scheduler_policy_run_now_v1(uuid,text)', 'public.svc_calendar_reread_next(integer)', 'public.svc_cf245_capture_coverage_snapshot()', 'public.svc_cf245_refresh_hourly_admin_cache()', 'public.svc_search_pass_bind(uuid)', 'public.svc_toolset_sample_continue(uuid)', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text)', 'security.aer_uniwide_partial_shadow_report_v1()', 'security.aer_uniwide_partial_shadow_v1()', 'security.calendar_default_intakes_apply_v1()', 'security.course_recognition_item_v1(jsonb)', 'security.intake_dates_plan_v1(uuid[],integer)', 'security.intake_dates_plan_v2(uuid[],integer)', 'security.l4_rule_low_agreement_v1()', 'security.link_rollover_claim_v1(integer)', 'security.platform_alerts_confirm_v1(bigint[],boolean,text)', 'security.platform_alerts_take_v1(text)', 'security.queue_watch_alerts_take_v1(text,text)', 'security.refresh_intelligence_overview_impl(integer)', 'security.scheduler_policies_list_v1_browser_bridge(integer,integer,text)', 'security.semester_intake_apply_v1(uuid)', 'security.toolset_pass_backlog(text)']) s where to_regprocedure(s) is not null) f
    join pg_proc q on q.prosrc ~ ('\m' || f.fn || '\M') and q.oid <> f.oid join pg_namespace qn on qn.oid = q.pronamespace
   where qn.nspname in ('public','security','pipeline','search','catalogue','api','ranking','private')
     and not exists (select 1 from pipeline.component_register r where r.kind = 'function' and r.status = 'retiring' and split_part(split_part(r.name, '(', 1), '.', 2) = q.proname);
  if v is not null then raise exception 'Stopped: a live function now uses one to be dropped: %', v; end if;
  select string_agg(s, ', ') into v from unnest(array['public.admin_ai_config(text,jsonb)', 'public.admin_search_pass_read()', 'public.admin_search_pass_start(text)', 'public.admin_toolset_sample_write(text,jsonb)', 'public.admin_toolset_samples_read(uuid)', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview(integer)', 'public.scheduler_policies_list_v1(integer,integer,text)', 'public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text)', 'public.scheduler_policy_run_now_v1(uuid,text)', 'public.svc_calendar_reread_next(integer)', 'public.svc_cf245_capture_coverage_snapshot()', 'public.svc_cf245_refresh_hourly_admin_cache()', 'public.svc_search_pass_bind(uuid)', 'public.svc_toolset_sample_continue(uuid)', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text)', 'security.aer_uniwide_partial_shadow_report_v1()', 'security.aer_uniwide_partial_shadow_v1()', 'security.calendar_default_intakes_apply_v1()', 'security.course_recognition_item_v1(jsonb)', 'security.intake_dates_plan_v1(uuid[],integer)', 'security.intake_dates_plan_v2(uuid[],integer)', 'security.l4_rule_low_agreement_v1()', 'security.link_rollover_claim_v1(integer)', 'security.platform_alerts_confirm_v1(bigint[],boolean,text)', 'security.platform_alerts_take_v1(text)', 'security.queue_watch_alerts_take_v1(text,text)', 'security.refresh_intelligence_overview_impl(integer)', 'security.scheduler_policies_list_v1_browser_bridge(integer,integer,text)', 'security.semester_intake_apply_v1(uuid)', 'security.toolset_pass_backlog(text)']) s
   where to_regprocedure(s) is not null and (exists (select 1 from pg_trigger t where t.tgfoid = to_regprocedure(s)) or exists (select 1 from pg_depend d where d.refobjid = to_regprocedure(s) and d.classid = 'pg_rewrite'::regclass)
     or exists (select 1 from cron.job j where j.active and j.command ~ ('\m' || split_part(split_part(s, '(', 1), '.', 2) || '\M')));
  if v is not null then raise exception 'Stopped: a trigger, view or active job uses: %', v; end if;
  -- 3. no live function, view or foreign key uses a table about to be dropped
  select string_agg(t || ' <- ' || qn.nspname || '.' || q.proname, '; ') into v from unnest(array['pipeline.aer_v2_eval_cases', 'pipeline.aer_v2_eval_plans', 'pipeline.layer4_rule_run_items']) t
    join pg_proc q on q.prosrc ~ ('\m' || split_part(t, '.', 2) || '\M') join pg_namespace qn on qn.oid = q.pronamespace where qn.nspname in ('public','security','pipeline','search','catalogue','api','ranking','private');
  if v is not null then raise exception 'Stopped: a function now uses a table to be dropped: %', v; end if;
  if exists (select 1 from unnest(array['pipeline.aer_v2_eval_cases', 'pipeline.aer_v2_eval_plans', 'pipeline.layer4_rule_run_items']) t join pg_constraint k on k.confrelid = to_regclass(t) and k.conrelid <> to_regclass(t)) then raise exception 'Stopped: a foreign key now points at a table to be dropped'; end if;
end $chk$;

-- cron
select cron.unschedule(jobid) from cron.job where jobname = 'adapter-build-readiness';
select cron.unschedule(jobid) from cron.job where jobname = 'adapter-overwrite';
select cron.unschedule(jobid) from cron.job where jobname = 'admin-read-snapshots';
select cron.unschedule(jobid) from cron.job where jobname = 'admin-summary-snapshots-refresh';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-det-sweep';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-machine-admission';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-outcome-register';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-reconcile';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-replay';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-scheduled-read';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-source-discover';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-source-stored-find';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-v2-identity-settle';
select cron.unschedule(jobid) from cron.job where jobname = 'aer-v2-shadow';
select cron.unschedule(jobid) from cron.job where jobname = 'api-usage-rollup';
select cron.unschedule(jobid) from cron.job where jobname = 'boost-benchmark';
select cron.unschedule(jobid) from cron.job where jobname = 'calendar-reread';
select cron.unschedule(jobid) from cron.job where jobname = 'central-find';
select cron.unschedule(jobid) from cron.job where jobname = 'companion-read';
select cron.unschedule(jobid) from cron.job where jobname = 'course-completeness-build';
select cron.unschedule(jobid) from cron.job where jobname = 'course-coverage-build';
select cron.unschedule(jobid) from cron.job where jobname = 'course-coverage-snapshot';
select cron.unschedule(jobid) from cron.job where jobname = 'course-description-machine';
select cron.unschedule(jobid) from cron.job where jobname = 'course-description-stale-retire';
select cron.unschedule(jobid) from cron.job where jobname = 'course-field-source-build';
select cron.unschedule(jobid) from cron.job where jobname = 'course-link-reverse';
select cron.unschedule(jobid) from cron.job where jobname = 'course-link-search';
select cron.unschedule(jobid) from cron.job where jobname = 'course-link-search-worker';
select cron.unschedule(jobid) from cron.job where jobname = 'course-list-read';
select cron.unschedule(jobid) from cron.job where jobname = 'course-relink';
select cron.unschedule(jobid) from cron.job where jobname = 'coursefinder-cf245-enrichment-coverage-snapshot';
select cron.unschedule(jobid) from cron.job where jobname = 'coursefinder-cf245-enrichment-hourly-admin-cache';
select cron.unschedule(jobid) from cron.job where jobname = 'coursefinder-data-quality-overview-refresh';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-admit';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-admit-intakes';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-ai-match';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-bind';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-discover';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-discover-2';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-find-site';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-read';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-read-2';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-reextract';
select cron.unschedule(jobid) from cron.job where jobname = 'coverage-reidentify';
select cron.unschedule(jobid) from cron.job where jobname = 'credential-read';
select cron.unschedule(jobid) from cron.job where jobname = 'cron-history-retention';
select cron.unschedule(jobid) from cron.job where jobname = 'cron-history-trim';
select cron.unschedule(jobid) from cron.job where jobname = 'data-delivery';
select cron.unschedule(jobid) from cron.job where jobname = 'destination-abs-load';
select cron.unschedule(jobid) from cron.job where jobname = 'destination-climate-load';
select cron.unschedule(jobid) from cron.job where jobname = 'destination-page-facts-load';
select cron.unschedule(jobid) from cron.job where jobname = 'enrich-coverage-snapshot';
select cron.unschedule(jobid) from cron.job where jobname = 'enrich-plan-auto';
select cron.unschedule(jobid) from cron.job where jobname = 'enrich-plan-run';
select cron.unschedule(jobid) from cron.job where jobname = 'entry-matrix-read';
select cron.unschedule(jobid) from cron.job where jobname = 'evidence-filter-options-refresh';
select cron.unschedule(jobid) from cron.job where jobname = 'exit-awards-apply';
select cron.unschedule(jobid) from cron.job where jobname = 'fee-period-settle';
select cron.unschedule(jobid) from cron.job where jobname = 'fee-reader';
select cron.unschedule(jobid) from cron.job where jobname = 'fee-wording-rules';
select cron.unschedule(jobid) from cron.job where jobname = 'fid-det-sweep';
select cron.unschedule(jobid) from cron.job where jobname = 'field-absence-recovery';
select cron.unschedule(jobid) from cron.job where jobname = 'firecrawl-panel-figures';
select cron.unschedule(jobid) from cron.job where jobname = 'host-pages-apply';
select cron.unschedule(jobid) from cron.job where jobname = 'intake-dates-apply';
select cron.unschedule(jobid) from cron.job where jobname = 'intake-rule-b-qualify';
select cron.unschedule(jobid) from cron.job where jobname = 'l4-rule-fee-year-align';
select cron.unschedule(jobid) from cron.job where jobname = 'l4-rule-low-agreement';
select cron.unschedule(jobid) from cron.job where jobname = 'l4-rule-unofficial-source';
select cron.unschedule(jobid) from cron.job where jobname = 'lane-funnel';
select cron.unschedule(jobid) from cron.job where jobname = 'layer2-onboarding-snapshot';
select cron.unschedule(jobid) from cron.job where jobname = 'layer4-auto-admit';
select cron.unschedule(jobid) from cron.job where jobname = 'layer4-link-accept';
select cron.unschedule(jobid) from cron.job where jobname = 'lean-qualify';
select cron.unschedule(jobid) from cron.job where jobname = 'lean-sections-eval';
select cron.unschedule(jobid) from cron.job where jobname = 'link-refresh';
select cron.unschedule(jobid) from cron.job where jobname = 'logo-find';
select cron.unschedule(jobid) from cron.job where jobname = 'onboarding-pilot-snapshot';
select cron.unschedule(jobid) from cron.job where jobname = 'ops-diagnose';
select cron.unschedule(jobid) from cron.job where jobname = 'ops-scorecard';
select cron.unschedule(jobid) from cron.job where jobname = 'page-text';
select cron.unschedule(jobid) from cron.job where jobname = 'policy-add-tests';
select cron.unschedule(jobid) from cron.job where jobname = 'policy-auto-approve';
select cron.unschedule(jobid) from cron.job where jobname = 'process-results';
select cron.unschedule(jobid) from cron.job where jobname = 'programme-discover';
select cron.unschedule(jobid) from cron.job where jobname = 'programme-read';
select cron.unschedule(jobid) from cron.job where jobname = 'progress-snapshot';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-basis-rule-admit';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-calendar-defaults';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-calendar-intakes';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-contact-page';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-description-read';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-description-self-heal';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-english-defaults';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-facts';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-fee-profiles-apply';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-fee-ranges-refresh';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-field-daily';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-priority-refresh';
select cron.unschedule(jobid) from cron.job where jobname = 'provider-rule-admit';
select cron.unschedule(jobid) from cron.job where jobname = 'reread-pilot';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-ai-backfill';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-ai-extract';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-audience';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-auto-publish';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-course-attribute';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-course-attribute-full';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-coverage-classify';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-coverage-recover';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-discover';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-discover-refill';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-discovery-settle';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-eligibility';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-fee-alignment';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-listing';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-listing-accept';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-nationality';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-publication-review';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-read';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-recheck';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-recheck-queue';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-reread-cadence';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-scope-auto';
select cron.unschedule(jobid) from cron.job where jobname = 'scholarship-transient-recover';
select cron.unschedule(jobid) from cron.job where jobname = 'settings-backup-daily';
select cron.unschedule(jobid) from cron.job where jobname = 'source-find';
select cron.unschedule(jobid) from cron.job where jobname = 'source-proof-feed';
select cron.unschedule(jobid) from cron.job where jobname = 'stats-15m';
select cron.unschedule(jobid) from cron.job where jobname = 'storage-size-daily';
select cron.unschedule(jobid) from cron.job where jobname = 'toolset-use-daily';
select cron.unschedule(jobid) from cron.job where jobname = 'university-reread-requests';
select cron.unschedule(jobid) from cron.job where jobname = 'worker-outcome-check';

-- functions
drop function if exists public.admin_ai_config(text,jsonb);
drop function if exists public.admin_search_pass_read();
drop function if exists public.admin_search_pass_start(text);
drop function if exists public.admin_toolset_sample_write(text,jsonb);
drop function if exists public.admin_toolset_samples_read(uuid);
drop function if exists public.layer2_provider_asset_fetch_routes();
drop function if exists public.refresh_intelligence_overview(integer);
drop function if exists public.scheduler_policies_list_v1(integer,integer,text);
drop function if exists public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text);
drop function if exists public.scheduler_policy_run_now_v1(uuid,text);
drop function if exists public.svc_calendar_reread_next(integer);
drop function if exists public.svc_cf245_capture_coverage_snapshot();
drop function if exists public.svc_cf245_refresh_hourly_admin_cache();
drop function if exists public.svc_search_pass_bind(uuid);
drop function if exists public.svc_toolset_sample_continue(uuid);
drop function if exists search.refresh_course_documents_v2(boolean);
drop function if exists security.admin_campus_page_fast(jsonb);
drop function if exists security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text);
drop function if exists security.aer_uniwide_partial_shadow_report_v1();
drop function if exists security.aer_uniwide_partial_shadow_v1();
drop function if exists security.calendar_default_intakes_apply_v1();
drop function if exists security.course_recognition_item_v1(jsonb);
drop function if exists security.intake_dates_plan_v1(uuid[],integer);
drop function if exists security.intake_dates_plan_v2(uuid[],integer);
drop function if exists security.l4_rule_low_agreement_v1();
drop function if exists security.link_rollover_claim_v1(integer);
drop function if exists security.platform_alerts_confirm_v1(bigint[],boolean,text);
drop function if exists security.platform_alerts_take_v1(text);
drop function if exists security.queue_watch_alerts_take_v1(text,text);
drop function if exists security.refresh_intelligence_overview_impl(integer);
drop function if exists security.scheduler_policies_list_v1_browser_bridge(integer,integer,text);
drop function if exists security.semester_intake_apply_v1(uuid);
drop function if exists security.toolset_pass_backlog(text);

-- tables
drop table if exists pipeline.aer_v2_eval_cases;
drop table if exists pipeline.aer_v2_eval_plans;
drop table if exists pipeline.layer4_rule_run_items;

-- component register
update pipeline.component_register set status = 'retired', note = left(coalesce(nullif(note, '') || ' | ', '') || 'Removed by PASTE-S2070-WAVE1-RETIREMENT (Platform Admin, 19 Dec 2026).', 2000)
  where (kind = 'job' and name = any (array['adapter-build-readiness', 'adapter-overwrite', 'admin-read-snapshots', 'admin-summary-snapshots-refresh', 'aer-det-sweep', 'aer-machine-admission', 'aer-outcome-register', 'aer-reconcile', 'aer-replay', 'aer-scheduled-read', 'aer-source-discover', 'aer-source-stored-find', 'aer-v2-identity-settle', 'aer-v2-shadow', 'api-usage-rollup', 'boost-benchmark', 'calendar-reread', 'central-find', 'companion-read', 'course-completeness-build', 'course-coverage-build', 'course-coverage-snapshot', 'course-description-machine', 'course-description-stale-retire', 'course-field-source-build', 'course-link-reverse', 'course-link-search', 'course-link-search-worker', 'course-list-read', 'course-relink', 'coursefinder-cf245-enrichment-coverage-snapshot', 'coursefinder-cf245-enrichment-hourly-admin-cache', 'coursefinder-data-quality-overview-refresh', 'coverage-admit', 'coverage-admit-intakes', 'coverage-ai-match', 'coverage-bind', 'coverage-discover', 'coverage-discover-2', 'coverage-find-site', 'coverage-read', 'coverage-read-2', 'coverage-reextract', 'coverage-reidentify', 'credential-read', 'cron-history-retention', 'cron-history-trim', 'data-delivery', 'destination-abs-load', 'destination-climate-load', 'destination-page-facts-load', 'enrich-coverage-snapshot', 'enrich-plan-auto', 'enrich-plan-run', 'entry-matrix-read', 'evidence-filter-options-refresh', 'exit-awards-apply', 'fee-period-settle', 'fee-reader', 'fee-wording-rules', 'fid-det-sweep', 'field-absence-recovery', 'firecrawl-panel-figures', 'host-pages-apply', 'intake-dates-apply', 'intake-rule-b-qualify', 'l4-rule-fee-year-align', 'l4-rule-low-agreement', 'l4-rule-unofficial-source', 'lane-funnel', 'layer2-onboarding-snapshot', 'layer4-auto-admit', 'layer4-link-accept', 'lean-qualify', 'lean-sections-eval', 'link-refresh', 'logo-find', 'onboarding-pilot-snapshot', 'ops-diagnose', 'ops-scorecard', 'page-text', 'policy-add-tests', 'policy-auto-approve', 'process-results', 'programme-discover', 'programme-read', 'progress-snapshot', 'provider-basis-rule-admit', 'provider-calendar-defaults', 'provider-calendar-intakes', 'provider-contact-page', 'provider-description-read', 'provider-description-self-heal', 'provider-english-defaults', 'provider-facts', 'provider-fee-profiles-apply', 'provider-fee-ranges-refresh', 'provider-field-daily', 'provider-priority-refresh', 'provider-rule-admit', 'reread-pilot', 'scholarship-ai-backfill', 'scholarship-ai-extract', 'scholarship-audience', 'scholarship-auto-publish', 'scholarship-course-attribute', 'scholarship-course-attribute-full', 'scholarship-coverage-classify', 'scholarship-coverage-recover', 'scholarship-discover', 'scholarship-discover-refill', 'scholarship-discovery-settle', 'scholarship-eligibility', 'scholarship-fee-alignment', 'scholarship-listing', 'scholarship-listing-accept', 'scholarship-nationality', 'scholarship-publication-review', 'scholarship-read', 'scholarship-recheck', 'scholarship-recheck-queue', 'scholarship-reread-cadence', 'scholarship-scope-auto', 'scholarship-transient-recover', 'settings-backup-daily', 'source-find', 'source-proof-feed', 'stats-15m', 'storage-size-daily', 'toolset-use-daily', 'university-reread-requests', 'worker-outcome-check']))
     or (kind = 'function' and name = any (array['public.admin_ai_config', 'public.admin_search_pass_read', 'public.admin_search_pass_start', 'public.admin_toolset_sample_write', 'public.admin_toolset_samples_read', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview', 'public.scheduler_policies_list_v1', 'public.scheduler_policy_edit_v1', 'public.scheduler_policy_run_now_v1', 'public.svc_calendar_reread_next', 'public.svc_cf245_capture_coverage_snapshot', 'public.svc_cf245_refresh_hourly_admin_cache', 'public.svc_search_pass_bind', 'public.svc_toolset_sample_continue', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2', 'security.aer_uniwide_partial_shadow_report_v1', 'security.aer_uniwide_partial_shadow_v1', 'security.calendar_default_intakes_apply_v1', 'security.course_recognition_item_v1', 'security.intake_dates_plan_v1', 'security.intake_dates_plan_v2', 'security.l4_rule_low_agreement_v1', 'security.link_rollover_claim_v1', 'security.platform_alerts_confirm_v1', 'security.platform_alerts_take_v1', 'security.queue_watch_alerts_take_v1', 'security.refresh_intelligence_overview_impl', 'security.scheduler_policies_list_v1_browser_bridge', 'security.semester_intake_apply_v1', 'security.toolset_pass_backlog']))
     or (kind = 'table' and name = any (array['pipeline.aer_v2_eval_cases', 'pipeline.aer_v2_eval_plans', 'pipeline.layer4_rule_run_items']))
     or (kind = 'edge_function' and name = any (array['toolset-runner', 'layer1-ca-cna-programs', 'layer1-ca-confederation-programs', 'layer1-ca-loyalist-programs']));
insert into pipeline.component_register (kind, name, layer, area, purpose, status, replaces, introduced_in, note)
values ('edge_function', 'fc-extract-trial-probe', 'L2 capture', 'Probes', 'One-off probe deployed outside the repository', 'retired', '{}'::text[], 'unknown', 'Deleted by Deploy edge functions under Housekeeping-LegacyRetirement-Wave1 (Platform Admin 19 Dec 2026 18:42)')
on conflict do nothing;

-- read-back (the transaction commits only if these hold)
do $rb$
begin
  if exists (select 1 from cron.job where jobname = any (array['adapter-build-readiness', 'adapter-overwrite', 'admin-read-snapshots', 'admin-summary-snapshots-refresh', 'aer-det-sweep', 'aer-machine-admission', 'aer-outcome-register', 'aer-reconcile', 'aer-replay', 'aer-scheduled-read', 'aer-source-discover', 'aer-source-stored-find', 'aer-v2-identity-settle', 'aer-v2-shadow', 'api-usage-rollup', 'boost-benchmark', 'calendar-reread', 'central-find', 'companion-read', 'course-completeness-build', 'course-coverage-build', 'course-coverage-snapshot', 'course-description-machine', 'course-description-stale-retire', 'course-field-source-build', 'course-link-reverse', 'course-link-search', 'course-link-search-worker', 'course-list-read', 'course-relink', 'coursefinder-cf245-enrichment-coverage-snapshot', 'coursefinder-cf245-enrichment-hourly-admin-cache', 'coursefinder-data-quality-overview-refresh', 'coverage-admit', 'coverage-admit-intakes', 'coverage-ai-match', 'coverage-bind', 'coverage-discover', 'coverage-discover-2', 'coverage-find-site', 'coverage-read', 'coverage-read-2', 'coverage-reextract', 'coverage-reidentify', 'credential-read', 'cron-history-retention', 'cron-history-trim', 'data-delivery', 'destination-abs-load', 'destination-climate-load', 'destination-page-facts-load', 'enrich-coverage-snapshot', 'enrich-plan-auto', 'enrich-plan-run', 'entry-matrix-read', 'evidence-filter-options-refresh', 'exit-awards-apply', 'fee-period-settle', 'fee-reader', 'fee-wording-rules', 'fid-det-sweep', 'field-absence-recovery', 'firecrawl-panel-figures', 'host-pages-apply', 'intake-dates-apply', 'intake-rule-b-qualify', 'l4-rule-fee-year-align', 'l4-rule-low-agreement', 'l4-rule-unofficial-source', 'lane-funnel', 'layer2-onboarding-snapshot', 'layer4-auto-admit', 'layer4-link-accept', 'lean-qualify', 'lean-sections-eval', 'link-refresh', 'logo-find', 'onboarding-pilot-snapshot', 'ops-diagnose', 'ops-scorecard', 'page-text', 'policy-add-tests', 'policy-auto-approve', 'process-results', 'programme-discover', 'programme-read', 'progress-snapshot', 'provider-basis-rule-admit', 'provider-calendar-defaults', 'provider-calendar-intakes', 'provider-contact-page', 'provider-description-read', 'provider-description-self-heal', 'provider-english-defaults', 'provider-facts', 'provider-fee-profiles-apply', 'provider-fee-ranges-refresh', 'provider-field-daily', 'provider-priority-refresh', 'provider-rule-admit', 'reread-pilot', 'scholarship-ai-backfill', 'scholarship-ai-extract', 'scholarship-audience', 'scholarship-auto-publish', 'scholarship-course-attribute', 'scholarship-course-attribute-full', 'scholarship-coverage-classify', 'scholarship-coverage-recover', 'scholarship-discover', 'scholarship-discover-refill', 'scholarship-discovery-settle', 'scholarship-eligibility', 'scholarship-fee-alignment', 'scholarship-listing', 'scholarship-listing-accept', 'scholarship-nationality', 'scholarship-publication-review', 'scholarship-read', 'scholarship-recheck', 'scholarship-recheck-queue', 'scholarship-reread-cadence', 'scholarship-scope-auto', 'scholarship-transient-recover', 'settings-backup-daily', 'source-find', 'source-proof-feed', 'stats-15m', 'storage-size-daily', 'toolset-use-daily', 'university-reread-requests', 'worker-outcome-check'])) then raise exception 'read-back: a cron row is still scheduled'; end if;
  if exists (select 1 from unnest(array['public.admin_ai_config(text,jsonb)', 'public.admin_search_pass_read()', 'public.admin_search_pass_start(text)', 'public.admin_toolset_sample_write(text,jsonb)', 'public.admin_toolset_samples_read(uuid)', 'public.layer2_provider_asset_fetch_routes()', 'public.refresh_intelligence_overview(integer)', 'public.scheduler_policies_list_v1(integer,integer,text)', 'public.scheduler_policy_edit_v1(uuid,timestamp with time zone,integer,timestamp with time zone,boolean,text)', 'public.scheduler_policy_run_now_v1(uuid,text)', 'public.svc_calendar_reread_next(integer)', 'public.svc_cf245_capture_coverage_snapshot()', 'public.svc_cf245_refresh_hourly_admin_cache()', 'public.svc_search_pass_bind(uuid)', 'public.svc_toolset_sample_continue(uuid)', 'search.refresh_course_documents_v2(boolean)', 'security.admin_campus_page_fast(jsonb)', 'security.admin_providers_page_v2(integer,integer,text,text,text,text,text,text,text,text,text)', 'security.aer_uniwide_partial_shadow_report_v1()', 'security.aer_uniwide_partial_shadow_v1()', 'security.calendar_default_intakes_apply_v1()', 'security.course_recognition_item_v1(jsonb)', 'security.intake_dates_plan_v1(uuid[],integer)', 'security.intake_dates_plan_v2(uuid[],integer)', 'security.l4_rule_low_agreement_v1()', 'security.link_rollover_claim_v1(integer)', 'security.platform_alerts_confirm_v1(bigint[],boolean,text)', 'security.platform_alerts_take_v1(text)', 'security.queue_watch_alerts_take_v1(text,text)', 'security.refresh_intelligence_overview_impl(integer)', 'security.scheduler_policies_list_v1_browser_bridge(integer,integer,text)', 'security.semester_intake_apply_v1(uuid)', 'security.toolset_pass_backlog(text)']) s where to_regprocedure(s) is not null) then raise exception 'read-back: a function is still present'; end if;
  if exists (select 1 from unnest(array['pipeline.aer_v2_eval_cases', 'pipeline.aer_v2_eval_plans', 'pipeline.layer4_rule_run_items']) t where to_regclass(t) is not null) then raise exception 'read-back: a table is still present'; end if;
  if exists (select 1 from cron.job where jobname in ('mdg-daily-cycle', 'course-url-fill')) is not true then raise exception 'read-back: a held job was removed'; end if;
end $rb$;

commit;
