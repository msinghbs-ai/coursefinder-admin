-- StudySearch RM0 | 12 Dec 2026 | READ ONLY. Run one numbered SELECT at a time on the approved read-only connection.
-- No mutation, dispatch, credentials or external requests. Historical intervals use AEDT. Other metrics move.
-- Review 11 before 08. 08 is the heaviest classifier query, run only as a bounded audit, never on each tick.
-- 15 returns internal evidence snippets. 19 returns SQL text for controller review only. Do not execute the returned definition.

-- 01 Current release, the two independent failure paths and receipt clock. Check before applying ANY design assumption.
select now() at time zone 'Australia/Melbourne' as observed_aedt,
  (select max(version) from supabase_migrations.schema_migrations) as migration_head,
  (select build from pipeline.reader_build_confirmations where superseded_at is null order by confirmed_at desc limit 1) as confirmed,
  target_code, enabled, last_started_at, last_status, left(last_error,160) as last_error
from pipeline.rollup_targets
where target_code in ('platform-health-consolidated','course-page-cycle','gap-controller','mapping-autobuild')
order by target_code;

-- 02 Effective request audit. Fixed half-open AEDT interval, named page captures only.
-- The repeat measure includes same-recipe retries. It is not a measure of waste.
with a as (
  select at,id,provider_id,url,request,meta->>'cacheState' cache,http,
         meta->>'concurrencyLimited'='true' limited,run_id,item_id,course_id,credits_used,
         row_number() over(partition by provider_id,url,request order by at,id) n
  from pipeline.firecrawl_calls
  where use_case='ondemand_page_capture' and at>='2026-12-12 00:00+11' and at<'2026-12-12 10:34+11'
)
select count(*) calls, count(*) filter(where request ? 'maxAge') explicit_age,
  count(*) filter(where cache='hit') cache_hit,count(*) filter(where cache='miss') cache_miss,
  count(*) filter(where cache is null) cache_unknown,count(*) filter(where limited) limited,
  count(*) filter(where n>1) repeats,count(*) filter(where n>1 and cache='hit') repeat_hits,
  count(*) filter(where http is null) no_answer,count(*) filter(where http=429) rate_rejections,
  count(*) filter(where run_id is null and item_id is null and course_id is null) no_correlation,
  sum(credits_used) filter(where cache='hit') logged_hit_credits
from a;

-- 03 Melbourne. Keep host, path family and action recipe distinct. No request secrets returned.
select split_part(url,'/',3) host, url like '%/how-to-apply%' as apply_path,
  case when request ? 'actions' then md5((request->'actions')::text) else 'plain' end recipe,
  count(*) calls,count(distinct url) urls,count(*) filter(where outcome='read') read,
  count(*) filter(where http=500) error_500,count(*) filter(where http is null) no_http,
  count(*) filter(where page_status=404 or http=404) missing_page,
  count(*) filter(where meta->>'cacheState'='hit') cache_hits
from pipeline.firecrawl_calls
where use_case='ondemand_page_capture' and provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2'
  and at>='2026-12-12 00:00+11' and at<'2026-12-12 10:34+11'
group by 1,2,3 order by 4 desc;

-- 04 Map attribution is historical from reason, not a reliable runtime contract.
select coalesce(t.code,'unclassified') provider_kind,count(*) done,count(distinct m.provider_id) providers,
  count(*) filter(where m.planned=0) planned_zero,count(*) filter(where m.urls_total=0) no_urls,
  sum(m.credits) credits,sum(m.urls_total) url_occurrences
from pipeline.university_site_maps m
left join catalogue.providers p on p.id=m.provider_id left join ref.provider_types t on t.id=p.provider_type_id
where m.started_at>='2026-12-12 00:00+11' and m.started_at<'2026-12-12 10:34+11'
  and m.reason ilike '%UniScout%' and m.state='done'
group by 1 order by 2 desc;

-- 05 Cross-field negative decisions. Historical reason predicate only, never a runtime policy.
with x as (
  select g.provider_id, g.inputs, exists(
    select 1 from catalogue.course_intakes i where i.status='active' and i.course_id=g.course_id
    and i.intake_year=g.reporting_year and i.start_date is not null) has_date
  from pipeline.gap_controller_state g
  join catalogue.providers p on p.id=g.provider_id and p.lifecycle_status='active'
  join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
  join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
  join catalogue.courses c on c.id=g.course_id and c.lifecycle_status='active' and c.open_to_international
  where g.reporting_year=2027 and g.action='closed' and g.outcome_class='not_published_for_year'
    and g.attribute='intakes' and g.reason like 'Not in the university%'
)
select count(*) decisions,count(distinct provider_id) providers,count(*) filter(where not has_date) missing,
  count(*) filter(where not has_date and inputs->>'finder_state' is distinct from 'checked') missing_no_checked_finder,
  count(*) filter(where not has_date and provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2') mel_missing
from x;

-- 06 Check claimed reuse. Matching outputs alone never authorise reuse or admission.
with pair as (
  select a.evidence_id, a.evidence_sha256=b.evidence_sha256 same_sha, a.reader_build=b.reader_build same_build,
         a.output=b.output same_output,a.settings_sha256=b.settings_sha256 same_settings,b.outcome
  from pipeline.reader_job_item_results a join pipeline.reader_job_item_results b using(evidence_id,route)
  where a.job_id='57bfe663-c381-4adf-a5a2-3b69d12a156c' and b.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b'
    and a.route='fields_v1' and a.status='ok' and b.status='ok'
)
select count(*) pairs, count(*) filter(where same_sha and same_build and same_output) identical,
  count(*) filter(where same_settings) settings_equal,count(*) filter(where outcome='reused') reused
from pair;

-- 07 Admission, retained catalogue and stored validation. One exact batch, no API call.
with c as (
  select d.reason, d.course_id, i.id retained, v.state, v.consumer
  from pipeline.d74_row_dispositions d
  left join pipeline.admin_control_events e on e.id=d.receipt_id
  left join catalogue.course_intakes i on i.id::text=e.detail->>'row_id' and i.course_id=d.course_id
    and i.evidence_id=d.evidence_id and i.status='active' and i.intake_year=2027
    and i.start_date::text=d.proposed_value->>'start_date'
  left join lateral (select o.state,o.consumer from pipeline.pilot_write_outcomes o
    where o.receipt_event_id=d.receipt_id order by o.validated_at desc nulls last,o.id desc limit 1) v on true
  where d.batch_id='ceab7232-2733-47eb-a567-a0b008092548'
)
select reason,count(*) rows,count(distinct course_id) courses,count(retained) retained,
  count(*) filter(where state='valid' and consumer->>'website'='showing' and consumer->>'zoho'='showing'
    and consumer#>>'{v3,class}'='showing') stored_showing
from c group by 1;

-- 08 Re-offer starvation. Only call the STABLE proof-source classifier after checking volatility.
-- The result is a gate decision, not a promised write.
with s as materialized (
  select b.candidate_id,b.provider_id,b.job_id,b.field,b.reason,b.checks,
    row_number() over(order by b.skipped_at,b.candidate_id) rn
  from pipeline.bulk_admit_skipped b where b.offered_at is null
), scope as materialized (
  select s.*,c.reporting_year from s join pipeline.d74_proved_candidates c on c.id=s.candidate_id
  where c.reporting_year=2027
), jobs as materialized (select distinct provider_id,job_id,field,reporting_year from scope),
g as materialized (
  select j.*,security.d74_proof_source_v1(j.provider_id,j.job_id,j.field,j.reporting_year) gate from jobs j
)
select s.field,s.reason,g.gate,count(*) pending,
  count(*) filter(where s.rn>security.pipeline_num_v1('bulk_admit.reoffer_per_tick',400)) beyond_first_page,
  max(s.checks) max_checks,sum(s.checks) total_checks
from scope s join g using(provider_id,job_id,field,reporting_year)
group by 1,2,3 order by 4 desc;

-- 09 Proof equality. Compare by confirmed build and field, then drill into each rules_sha before deciding.
select field, count(distinct job_id) jobs, count(*) comparisons, count(*) filter(where equal=false) unequal,
  count(*) filter(where equal=false and d74_reason is not distinct from candidate_reason
    and (d74_value-'quote') is not distinct from (candidate_value-'quote')) quote_or_metadata_review
from pipeline.d74_proof_equivalence
where reader_build='8932310b5ecc' and reporting_year=2027 group by 1 order by 1;

-- 10 Cycle timestamps vs actual evidence. Check related paths before any replay.
select s.capture_outcome,count(*) states,count(s.evidence_id) cycle_bound,count(s.read_at) stamped,
  count(p.evidence_id) coverage_evidence,count(*) filter(where p.read_status='read') coverage_read
from pipeline.course_page_cycle_state s left join pipeline.coverage_course_pages p using(course_id)
where s.capture_outcome='captured_elsewhere' group by 1;

-- 11 Live source hashes for controlled change. A moved hash requires re-reading that definition.
select proname,provolatile,md5(prosrc) as source_md5
from pg_proc where pronamespace='security'::regnamespace and proname in
 ('course_page_cycle_tick_v1','d74_proof_source_v1','bulk_admit_tick_v1','gap_decide_v1',
  'field_closure_year_lists_v1','gap_provider_lists_v1','uniscout_stage_v1','uniscout_verdict_v1','unifinder_settings_v1')
order by 1;

-- 12 Wall-clock union of named slot lifetimes. These are database occupancy proxies, not billed CPU.
-- Range merge prevents double counting one slot appearing in both ledgers. PostgreSQL 14+.
with bounds as (select '2026-12-12 06:34+11'::timestamptz lo,'2026-12-12 10:34+11'::timestamptz hi),
j as (
 select slot,created_at st,finished_at en from pipeline.reader_jobs,bounds
 where slot like 'reader-%' and created_at<hi and coalesce(finished_at,hi)>lo
 union all
 select slot,started_at,finished_at from pipeline.cloudflare_reader_runs,bounds
 where slot like 'reader-%' and started_at<hi and coalesce(finished_at,hi)>lo
), unions as (
 select slot,range_agg(tstzrange(greatest(st,lo),least(coalesce(en,hi),hi),'[)')) spans
 from j,bounds where st is not null and (en is null or en>st) group by slot
), spans as (select unnest(spans) z from unions),
edges as (select lower(z) t,1 d from spans union all select upper(z),-1 from spans
          union all select lo,0 from bounds union all select hi,0 from bounds),
windows as (select t,sum(sum(d)) over(order by t) n,extract(epoch from lead(t) over(order by t)-t) secs from edges group by t)
select max(n) peak,round(sum(n*secs)/nullif(sum(secs),0),3) avg_slots,round(sum(secs) filter(where n=0)) idle_seconds,
 (select value from pipeline.platform_toolset_settings where toolset_key='pipeline' and key='cloudflare_reader.slots') slots_current
from windows;

-- 13 Capture recipe versus submitted mapping versus actual outcomes. Sizes are JSONB text representations.
select m.job_id,m.items_count,m.mappings->0->>'mapping_sha256' mapping_sha,
  j.reader_build,j.items_done,j.items_failed,j.items_reused,octet_length(q.body::text) dispatch_bytes,
  octet_length((q.body->'settings')::text) settings_bytes,octet_length((q.body->'settings'->'proof')::text) proof_bytes,
  round(extract(epoch from j.created_at-q.dispatched_at)::numeric,2) dispatch_to_job_seconds
from pipeline.reader_job_manifests m join pipeline.reader_jobs j on j.id=m.job_id
left join pipeline.reader_dispatch_queue q on q.job_id=m.job_id
where m.job_id in ('57bfe663-c381-4adf-a5a2-3b69d12a156c','0cb3fd80-fe73-43aa-ac73-64ddc157c75b');

-- 14 Retain all three dimensions instead of reporting an 'ok' job as delivered.
select i.status, i.output->>'international_view' international, i.output->>'intake_status' intake,
 count(*) evidence_items,sum(jsonb_array_length(case when jsonb_typeof(i.output->'intakes')='array'
 then i.output->'intakes' else '[]'::jsonb end)) structured_rows
from pipeline.reader_job_item_results i where i.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' group by 1,2,3;

-- 15 Same-evidence debug excerpts only. If multiple preparation versions exist, compare the prepared hash before promotion.
-- Returns a single local JSON object for the optional replay input. Keep these excerpts out of public commits.
with m as (select jsonb_build_object('patterns',jsonb_build_object('intakes',mapping#>'{patterns,intakes}'),
   'year_context',mapping->'year_context','calendar',mapping->'calendar') v
  from pipeline.uni_adapter_mapping_versions where provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' and version=52),
s as (
  select left(j.evidence_id::text,8) ev,j.output->>'intake_status' outcome,j.output->>'international_view' intl,
    t.output->>'text_truncated' cut,
    array(select left(line,240) from regexp_split_to_table(t.output->>'text',E'\\n') line
      where line ~* '(start|mid)[ -]year|[(](july|march|february) (intake|2027)[)]' limit 15) snippets
  from pipeline.reader_job_item_results j left join lateral (
    select r.output from pipeline.reader_job_results r
    where r.evidence_id=j.evidence_id and r.route='page_text_v1' and r.evidence_sha256=j.evidence_sha256
      and r.status='ok' order by r.recorded_at desc,r.reader_version limit 1) t on true
  where j.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b'
) select jsonb_build_object('m',(select v from m),'s',jsonb_agg(to_jsonb(s) order by ev)) replay_input from s;

-- 16 Bounded 2027 Melbourne coverage by course. Presence does not certify every scope.
select count(*) courses,count(*) filter(where security.field_closure_admitted_v1(c.id,'intakes',2027)) with_dated_intake,
  count(*) filter(where security.field_closure_admitted_v1(c.id,'fees',2027)) with_fee,
  count(*) filter(where security.field_closure_admitted_v1(c.id,'english',2027)) with_english,
  count(*) filter(where security.field_closure_admitted_v1(c.id,'official_url',2027)) with_link
from catalogue.courses c where c.provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' and c.lifecycle_status='active' and c.open_to_international;

-- 17 Engine self-improvement. Group actual outcomes rather than counting successful ticks.
select 'unifinder' lane,state,count(*) n from pipeline.unifinder_runs group by 2
union all select 'active_prompts','active',count(*) from pipeline.unifinder_prompts where active
union all select 'autobuild',outcome,count(*) from pipeline.mapping_autobuild_runs where at>='2026-12-11 00:00+11' group by 2
union all select 'layer3',state,count(*) from pipeline.layer3_rule_proposals where created_at>='2026-12-11 00:00+11' group by 2;

-- 18 Confirmed build intake parity has a separate, multi-row table.
select field,count(distinct job_id) jobs,count(*) comparisons,count(*) filter(where equal=false) unequal
from pipeline.d74_proof_equivalence_rows where reporting_year=2027 and reader_build='8932310b5ecc' group by 1;

-- 19 The cycle fix below is a text preview only. It does not execute generated DDL.
with f as (select md5(prosrc) h,pg_get_functiondef(oid) d,
  '(select s.vet_failures from pipeline.course_page_cycle_state s where s.course_id = c.course_id)' a,
  '(select retry_state.vet_failures from pipeline.course_page_cycle_state retry_state where retry_state.course_id = c.course_id)' b
 from pg_proc where oid='security.course_page_cycle_tick_v1()'::regprocedure)
select h as current_md5, (length(d)-length(replace(d,a,'')))/length(a) as matches,
  case when h='22c898c914a8ec4001f83e92c2254ba2' and length(d)-length(replace(d,a,''))=length(a)
       then replace(d,a,b) end as candidate_definition_for_review_only from f;
