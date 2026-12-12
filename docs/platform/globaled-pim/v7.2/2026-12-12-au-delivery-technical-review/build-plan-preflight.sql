-- StudySearch RM0, 12 Dec 2026. Read-only checks. Run one statement at a time in an authorised session.
-- No scheduler calls, requests, writes, paid trials or admission. Recheck function volatility before rerunning after a release.
-- Snapshot times in companion report. All counts are diagnostics, never automatic authority.
-- Country totals and provider inventory below have the same CTE. Test row uniqueness before comparing.

-- 01 Release state. A merged trigger does not prove container deployment.
select now() at time zone 'Australia/Melbourne' checked_aedt,
  (select max(version) from supabase_migrations.schema_migrations) db_head,
  (select build from pipeline.reader_build_confirmations where superseded_at is null order by confirmed_at desc limit 1) confirmed,
  (select value from pipeline.platform_toolset_settings where key='gap.source_order_on' and toolset_key='pipeline') source_on,
  (select md5(prosrc) from pg_proc where oid='security.gap_decide_v1(uuid,text,integer,jsonb)'::regprocedure) decision_hash,
  (select jsonb_agg(jsonb_build_array(target_code,last_started_at at time zone 'Australia/Melbourne',last_status,left(last_error,130))) from pipeline.rollup_targets
    where target_code in ('course-page-cycle','platform-health-consolidated','gap-controller')) targets;

-- 02 Baseline. Hash the historical 2027 keys before remediation. Capture the exact key set privately through the existing governed job manifest.
-- Once state changes, this moving filter cannot reconstruct past keys. Never use a reason prefix as runtime logic.
-- 05 Cross-field negative decisions. Historical reason predicate only, never a runtime policy.
with x as materialized (
  select g.course_id, g.attribute, g.reporting_year, g.fingerprint, g.provider_id, g.inputs, g.executed, g.reason, exists(
    select 1 from catalogue.course_intakes i where i.status='active' and i.course_id=g.course_id
    and i.intake_year=g.reporting_year and i.start_date is not null) has_date
  from pipeline.gap_controller_state g
  join catalogue.providers p on p.id=g.provider_id and p.lifecycle_status='active'
  join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
  join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
  join catalogue.courses c on c.id=g.course_id and c.provider_id=g.provider_id and c.lifecycle_status='active' and c.open_to_international
  where g.reporting_year=2027 and g.action='closed' and g.outcome_class='not_published_for_year'
    and g.attribute='intakes' and g.reason like 'Not in the university%'
), neg as materialized (
  select distinct entity_key from pipeline.enrichment_flags
  where entity='course' and field='official_url' and state='raised' and reason_code='not_offered'
), y as materialized (
  select x.*, a.absence_class, a.reader_version, a.evidence_id, a.content_hash,
    a.reporting_year=x.reporting_year and a.reader_version='gap-controller-v1'
      and a.absence_class='not_published_for_year' and a.resolved_at is null and a.reason=x.reason same_negative,
    neg.entity_key is not null as offering_flag,
    security.field_closure_held_v1(x.course_id,x.attribute) intake_hold,
    exists(select from pipeline.manual_locks m where m.entity='course' and m.entity_id=x.course_id
      and m.field in ('all',x.attribute)) course_lock,
    exists(select from catalogue.course_links l where l.course_id=x.course_id and l.link_type='official_course'
      and l.status='active' and l.url is not null) live_link
  from x
  left join pipeline.course_field_absence a on a.course_id=x.course_id and a.field=x.attribute
  left join neg on neg.entity_key=x.course_id::text
)
select count(*) decisions, count(distinct provider_id) providers, count(*) filter(where not has_date) missing,
  encode(sha256(convert_to(string_agg(concat_ws('|',provider_id,course_id,attribute,reporting_year),
    E'\n' order by provider_id,course_id,attribute,reporting_year) filter(where not has_date),'UTF8')),'hex') as missing_key_sha256,
  count(*) filter(where same_negative and has_date) stale_against_date,
  count(*) filter(where not has_date and same_negative and not (offering_flag or intake_hold or course_lock)) as review_first,
  count(*) filter(where not has_date and (offering_flag or intake_hold or course_lock)) as check_conflict
from y;

-- 03 Distinguish source conflict, binding and stored evidence. Snapshot flags are not a substitute for live locks.
-- 05 Cross-field negative decisions. Historical reason predicate only, never a runtime policy.
with x as materialized (
  select g.course_id, g.attribute, g.reporting_year, g.fingerprint, g.provider_id, g.inputs, g.executed, g.reason, exists(
    select 1 from catalogue.course_intakes i where i.status='active' and i.course_id=g.course_id
    and i.intake_year=g.reporting_year and i.start_date is not null) has_date
  from pipeline.gap_controller_state g
  join catalogue.providers p on p.id=g.provider_id and p.lifecycle_status='active'
  join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
  join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
  join catalogue.courses c on c.id=g.course_id and c.provider_id=g.provider_id and c.lifecycle_status='active' and c.open_to_international
  where g.reporting_year=2027 and g.action='closed' and g.outcome_class='not_published_for_year'
    and g.attribute='intakes' and g.reason like 'Not in the university%'
), neg as materialized (
  select distinct entity_key from pipeline.enrichment_flags
  where entity='course' and field='official_url' and state='raised' and reason_code='not_offered'
), y as materialized (
  select x.*, a.absence_class, a.reader_version, a.evidence_id, a.content_hash,
    a.reporting_year=x.reporting_year and a.reader_version='gap-controller-v1'
      and a.absence_class='not_published_for_year' and a.resolved_at is null and a.reason=x.reason same_negative,
    neg.entity_key is not null as offering_flag,
    security.field_closure_held_v1(x.course_id,x.attribute) intake_hold,
    exists(select from pipeline.manual_locks m where m.entity='course' and m.entity_id=x.course_id
      and m.field in ('all',x.attribute)) course_lock,
    exists(select from catalogue.course_links l where l.course_id=x.course_id and l.link_type='official_course'
      and l.status='active' and l.url is not null) live_link
  from x
  left join pipeline.course_field_absence a on a.course_id=x.course_id and a.field=x.attribute
  left join neg on neg.entity_key=x.course_id::text
), g as (
 select *,case when has_date then 'already dated' when not coalesce(same_negative,false) then 'changed'
   when offering_flag or intake_hold or course_lock then 'conflict review' else 'ordinary review' end cohort
 from y
)
select cohort,live_link, inputs->>'page_sha256' is not null recorded_hash,count(*) n,
 count(*) filter(where offering_flag) offering_flags,
 count(*) filter(where intake_hold or course_lock) intake_holds_or_course_locks,
 count(*) filter(where inputs->>'finder_state' is distinct from 'checked') unchecked_finder,
 count(*) filter(where provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2') melbourne
from g group by 1,2,3 order by 1,2,3;

-- 04 Real current Melbourne list and decision, bounded to this affected cohort. Zero test cases is inconclusive.
-- 05 Cross-field negative decisions. Historical reason predicate only, never a runtime policy.
with x as materialized (
  select g.course_id, g.attribute, g.reporting_year, g.fingerprint, g.provider_id, g.inputs, g.executed, g.reason, exists(
    select 1 from catalogue.course_intakes i where i.status='active' and i.course_id=g.course_id
    and i.intake_year=g.reporting_year and i.start_date is not null) has_date
  from pipeline.gap_controller_state g
  join catalogue.providers p on p.id=g.provider_id and p.lifecycle_status='active'
  join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
  join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
  join catalogue.courses c on c.id=g.course_id and c.provider_id=g.provider_id and c.lifecycle_status='active' and c.open_to_international
  where g.reporting_year=2027 and g.action='closed' and g.outcome_class='not_published_for_year'
    and g.attribute='intakes' and g.reason like 'Not in the university%'
), neg as materialized (
  select distinct entity_key from pipeline.enrichment_flags
  where entity='course' and field='official_url' and state='raised' and reason_code='not_offered'
), y as materialized (
  select x.*, a.absence_class, a.reader_version, a.evidence_id, a.content_hash,
    a.reporting_year=x.reporting_year and a.reader_version='gap-controller-v1'
      and a.absence_class='not_published_for_year' and a.resolved_at is null and a.reason=x.reason same_negative,
    neg.entity_key is not null as offering_flag,
    security.field_closure_held_v1(x.course_id,x.attribute) intake_hold,
    exists(select from pipeline.manual_locks m where m.entity='course' and m.entity_id=x.course_id
      and m.field in ('all',x.attribute)) course_lock,
    exists(select from catalogue.course_links l where l.course_id=x.course_id and l.link_type='official_course'
      and l.status='active' and l.url is not null) live_link
  from x
  left join pipeline.course_field_absence a on a.course_id=x.course_id and a.field=x.attribute
  left join neg on neg.entity_key=x.course_id::text
), cohort as materialized (
  select * from y where not has_date and same_negative and not (offering_flag or intake_hold or course_lock)
    and provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2'
  order by course_id
), lists as materialized (
  select p.provider_id,security.gap_provider_lists_v1(p.provider_id,2027) v from (select distinct provider_id from cohort) p
), trial as materialized (
  select c.course_id,c.live_link, c.fingerprint, l.v->>'list_state' list_state, 
    (l.v->'not_in_list') ? c.course_id::text missing_from_list,
    security.gap_decide_v1(c.course_id,c.attribute,c.reporting_year,l.v) as d
  from cohort c join lists l using(provider_id)
)
select live_link,list_state,missing_from_list,d->>'action' action,d->>'class' outcome,
  count(*) cases, count(*) filter(where d->>'reason' like 'Not in the university%') cross_field,
  count(*) filter(where d->>'page_evidence_id' is not null) with_evidence,
  count(*) filter(where d->>'fingerprint'=fingerprint) same_fingerprint
from trial group by 1,2,3,4,5 order by 1,2,3,4,5;

-- 05 A repeatable paired regression independent of the historical reason filter. Current facts may change.
-- Rehearse the three original states in fixtures as well. Require live, non-null input decisions.
-- Fixed-key counterfactual. Both variants use the same current university source facts.
-- Only fee-list exclusion is toggled in memory. Never pass either packet to a writer.
with sample(course_id) as (
  values ('01b2d737-cfd8-49a4-bd9e-e8077ea888e0'::uuid),
         ('1645cc03-7118-414d-a37c-3bbb1f20619d'::uuid),
         ('0257e629-9f60-4603-86c2-eebc59dbb8cc'::uuid)
), l as materialized (
  select security.gap_provider_lists_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2'::uuid,2027) as v
), t as materialized (
  select s.course_id, v.excluded, security.gap_decide_v1(s.course_id,'intakes',2027,
     l.v || jsonb_build_object('list_state','checked','not_in_list',
        case when v.excluded then jsonb_build_array(s.course_id::text) else '[]'::jsonb end)) d
  from sample s cross join l cross join (values(true),(false)) v(excluded)
)
select t.course_id,t.d->>'action' excluded_action,t.d->>'class' excluded_class,
  u.d->>'action' other_action,u.d->>'class' other_class,
  t.d->>'page_evidence_id' is not null page_evidence,
  t.d->>'reason' like 'Not in the university%' fee_based_decision,
  (t.d->>'action',t.d->>'class') is distinct from (u.d->>'action',u.d->>'class') decision_changed
from t join t u using(course_id) where t.excluded and not u.excluded order by t.course_id;

-- 06 API success versus outcome. No ID is unknown, never assumed unbilled.
select http,outcome,success,count(*) n,
 count(meta->>'header_x-request-id') request_ids,count(meta->>'header_cf-ray') rays,
 count(scrape_id) scrape_ids,count(*) filter(where duration_ms>=44900) near_client_limit,
 count(*) filter(where error ilike '%action%') action_msg
from pipeline.firecrawl_calls where use_case='ondemand_page_capture' and at>='2026-12-12 00:00+11' and at<'2026-12-12 11:19+11' group by 1,2,3 order by 4 desc;

-- 07 Vendor metadata versus client durations. Fixed half-open AEDT interval, all named captures.
select (meta->>'concurrencyLimited') as concurrency_limited, http is null as http_absent,
 count(*) as calls, count(*) filter(where success) succeeded,
 count(*) filter(where meta->>'cacheState'='hit') hits,
 count(*) filter(where request ? 'actions') has_actions,
 count(*) filter(where request ? 'maxAge') explicit_age, count(*) filter(where request ? 'timeout') server_timeout,
 count(*) filter(where request->'formats'='["rawHtml","markdown"]'::jsonb) both_formats,
 count(*) filter(where run_id is null and item_id is null and course_id is null) all_three_ids_missing,
 count(*) filter(where meta->>'cacheState'='hit' and meta->>'creditsUsed'='1') one_credit_hits,
 max(round(extract(epoch from (at-nullif(meta->>'cachedAt','')::timestamptz))/3600,2)) filter (where meta->>'cacheState'='hit') max_cache_age_hours,
 percentile_disc(0.5) within group (order by duration_ms) p50_ms,
 percentile_disc(0.95) within group (order by duration_ms) p95_ms
from pipeline.firecrawl_calls where use_case='ondemand_page_capture' and at>='2026-12-12 00:00+11' and at<'2026-12-12 11:19+11' group by 1,2 order by 1,2;

-- 08 Support samples, only for the private account support channel. Times are ledger timestamps.
with fc as materialized (
select at, scrape_id, http, (request ? 'actions') as has_actions,
    meta->>'cacheState' cache,meta->>'concurrencyLimited' limited,duration_ms,
    case when http is null then 'client timeout' when error ilike '%action%' then 'action failure'
      when http=500 then 'other server error' when meta->>'cacheState'='hit' then 'cache hit'
      when meta->>'concurrencyLimited'='true' then 'limited' else 'other success' end as sample
from pipeline.firecrawl_calls where use_case='ondemand_page_capture' and at>='2026-12-12 00:00+11' and at<'2026-12-12 11:19+11' and at >= '2026-12-12 10:34+11'), ranked as (
select *,row_number() over(partition by sample order by duration_ms desc, at desc) n from fc)
select sample,at at time zone 'UTC' as logged_utc, scrape_id, http, has_actions,cache,limited,duration_ms
from ranked where n=1 order by 1;

-- 09 Existing slot ledger union. Historical overlap proxy, not a CPU meter.
-- 12 Wall-clock union of named slot lifetimes. These are database occupancy proxies, not billed CPU.
-- Range merge prevents double counting one slot appearing in both ledgers. PostgreSQL 14+.
with bounds as (select '2026-12-12 10:34+11'::timestamptz lo,'2026-12-12 11:19+11'::timestamptz hi),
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

-- 10 Existing proof parity. Slice by rule fingerprint for release.
-- 09 Proof equality. Compare by confirmed build and field, then drill into each rules_sha before deciding.
select field, count(distinct job_id) jobs, count(*) comparisons, count(*) filter(where equal=false) unequal,
  count(*) filter(where equal=false and d74_reason is not distinct from candidate_reason
    and (d74_value-'quote') is not distinct from (candidate_value-'quote')) quote_or_metadata_review
from pipeline.d74_proof_equivalence
where reader_build='8932310b5ecc' and reporting_year=2027 group by 1 order by 1;

-- 11 Melbourne retained batch. Stored checks only.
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

-- 12 NZ university AER unresolved identities by recorded basis.
-- Comparative inventory. AU and NZ use the current university/type filter and active
-- international course test. CA keeps every active provider with such a course OR
-- a scholarship university signal. CA rows are a discovery crosswalk, not clearance.
with pc as materialized (
  select p.id, n.iso_alpha2 country, t.code provider_type, p.canonical_name,
    coalesce(v.classified_university,false) scholarship_university, v.disposition, v.refreshed_at
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  left join ref.provider_types t on t.id=p.provider_type_id
  left join pipeline.scholarship_provider_coverage v on v.provider_id=p.id
  where p.lifecycle_status='active' and (n.iso_alpha2='CA'
    or (n.iso_alpha2 in ('AU','NZ') and t.code in ('university','university_college')))
)
select pc.country,pc.canonical_name,o.identity_basis,o.page_status,o.outcome,count(*) courses
 from pc join catalogue.courses c on c.provider_id=pc.id and c.lifecycle_status='active' and c.open_to_international
 join pipeline.aer_course_outcomes o on o.course_id=c.id and o.provider_id=pc.id
 where pc.country='NZ' and o.outcome='identity_unresolved'
 group by 1,2,3,4,5 order by 1,2,6 desc;

-- 13 Scholarship lineage. A different hash is a checkpoint, not conclusive evidence of a wrong award.
-- Comparative inventory. AU and NZ use the current university/type filter and active
-- international course test. CA keeps every active provider with such a course OR
-- a scholarship university signal. CA rows are a discovery crosswalk, not clearance.
with pc as materialized (
  select p.id, n.iso_alpha2 country, t.code provider_type, p.canonical_name,
    coalesce(v.classified_university,false) scholarship_university, v.disposition, v.refreshed_at
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  left join ref.provider_types t on t.id=p.provider_type_id
  left join pipeline.scholarship_provider_coverage v on v.provider_id=p.id
  where p.lifecycle_status='active' and (n.iso_alpha2='CA'
    or (n.iso_alpha2 in ('AU','NZ') and t.code in ('university','university_college')))
) 
select pc.country, (a.evidence_id=sp.evidence_id) as same_id, (src.content_hash=linked.content_hash) same_bytes, count(*) as awards,
 count(*) filter(where sp.read_status='read') legacy_read, max(sp.read_at) legacy_latest_read
 from pc join scholarship.scholarships a on a.provider_id=pc.id and a.lifecycle_status='active' and a.publication_status='unpublished'
 left join pipeline.scholarship_pages sp on sp.scholarship_id=a.id
 left join pipeline.evidence_artifacts src on src.id=a.evidence_id
 left join pipeline.evidence_artifacts linked on linked.id=sp.evidence_id
 where (pc.country='CA' and pc.scholarship_university)
 or exists(select from catalogue.courses k where k.provider_id=pc.id and k.lifecycle_status='active' and k.open_to_international)
 group by 1,2,3 order by 1,2,3;

-- 14 Sanity check. Both must be zero or reconcile duplicates before using the next two reports.
select (select count(*) from (select course_id from pipeline.aer_course_outcomes group by course_id having count(*)>1) t) duplicate_outcomes,(select count(*) from (select provider_id from pipeline.scholarship_provider_coverage group by provider_id having count(*)>1) t) duplicate_provider_coverage,now() at time zone 'Australia/Melbourne' as t;

-- 15 Inventory summary. Interpret zero outcomes against aer_rows.
-- Comparative inventory. AU and NZ use the current university/type filter and active
-- international course test. CA keeps every active provider with such a course OR
-- a scholarship university signal. CA rows are a discovery crosswalk, not clearance.
with pc as materialized (
  select p.id, n.iso_alpha2 country, t.code provider_type, p.canonical_name,
    coalesce(v.classified_university,false) scholarship_university, v.disposition, v.refreshed_at
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  left join ref.provider_types t on t.id=p.provider_type_id
  left join pipeline.scholarship_provider_coverage v on v.provider_id=p.id
  where p.lifecycle_status='active' and (n.iso_alpha2='CA'
    or (n.iso_alpha2 in ('AU','NZ') and t.code in ('university','university_college')))
), c as materialized (
  select k.provider_id,count(*) courses,count(o.course_id) aer_rows,
    count(*) filter(where o.outcome='admitted_course') aer_course,
    count(*) filter(where o.outcome='admitted_provider') aer_provider,
    count(*) filter(where o.outcome='identity_unresolved') identity_unresolved,
    count(*) filter(where o.outcome='awaiting_review') awaiting_review,
    count(*) filter(where o.outcome='no_course_url') no_course_url,
    count(*) filter(where o.outcome='no_requirement_published') no_req_recorded,
    count(*) filter(where o.outcome='source_unreadable') source_unreadable,
    count(*) filter(where o.outcome='excluded') excluded,
    min(o.built_at) aer_oldest
  from catalogue.courses k join pc on pc.id=k.provider_id
  left join pipeline.aer_course_outcomes o on o.course_id=k.id and o.provider_id=k.provider_id
  where k.lifecycle_status='active' and k.open_to_international
  group by k.provider_id
), s as materialized (
  select a.provider_id,count(*) awards,
    count(*) filter(where a.publication_status='published') published,
    count(*) filter(where a.publication_status='unpublished') unpublished,
    count(*) filter(where a.publication_status='withdrawn') withdrawn,
    count(*) filter(where a.publication_status='unpublished' and e.storage_path is not null) unpub_storage_path,
    count(*) filter(where a.publication_status='unpublished' and exists(
      select from pipeline.scholarship_pages sp where sp.scholarship_id=a.id and sp.evidence_id=a.evidence_id)) unpub_same_page,
    count(*) filter(where a.publication_status='unpublished' and exists(
      select from pipeline.reader_job_results r where r.route='page_text_v1' and r.status='ok'
        and r.evidence_id=a.evidence_id and r.evidence_sha256=e.content_hash)) unpub_text_same_hash,
    count(*) filter(where a.publication_status='published' and a.evidence_id is null) pub_without_evidence_id,
    count(*) filter(where a.publication_status='published' and nullif(btrim(a.award_value_text),'') is null
                      and a.award_amount is null and a.award_percentage is null) pub_without_value_marker
  from scholarship.scholarships a join pc on pc.id=a.provider_id
  left join pipeline.evidence_artifacts e on e.id=a.evidence_id
  where a.lifecycle_status='active' group by a.provider_id
), inventory as (
  select pc.*,coalesce(c.courses,0) courses,coalesce(c.aer_rows,0) aer_rows,
    coalesce(c.courses,0)-coalesce(c.aer_rows,0) aer_unobserved,
    c.aer_course,c.aer_provider,c.identity_unresolved,c.awaiting_review,c.no_course_url,
    c.no_req_recorded,c.source_unreadable,c.excluded,c.aer_oldest,
    coalesce(s.awards,0) awards,coalesce(s.published,0) published,
    coalesce(s.unpublished,0) unpublished,coalesce(s.withdrawn,0) withdrawn,
    s.pub_without_evidence_id,s.pub_without_value_marker,
    coalesce(s.unpub_storage_path,0) unpub_storage_path,coalesce(s.unpub_same_page,0) unpub_same_page,
    coalesce(s.unpub_text_same_hash,0) unpub_text_same_hash
  from pc left join c on c.provider_id=pc.id left join s on s.provider_id=pc.id
  where c.courses>0 or (pc.country='CA' and pc.scholarship_university)
)
select country,count(*) providers, count(*) filter(where provider_type is null) untyped,
 count(*) filter(where scholarship_university) uni_signal,
 count(*) filter(where scholarship_university and courses>0) uni_signal_and_courses,
 sum(courses) courses,sum(aer_rows) aer_rows,sum(aer_course) course_outcomes,sum(aer_provider) provider_outcomes,
 sum(identity_unresolved) identity_unresolved,sum(awaiting_review) awaiting_review,sum(no_course_url) no_course_url,
 sum(no_req_recorded) no_req_recorded,sum(source_unreadable) source_unreadable,sum(excluded) excluded,
 min(aer_oldest) oldest_aer, sum(awards) active_awards,sum(published) published,
 count(*) filter(where published>0) providers_publishing,sum(unpublished) unpublished,sum(withdrawn) withdrawn,
 sum(unpub_storage_path) unpub_storage_path,sum(unpub_same_page) unpub_same_page,
 sum(unpub_text_same_hash) unpub_text_same_hash,sum(pub_without_evidence_id) pub_without_evidence_id,sum(pub_without_value_marker) pub_without_value_marker
from inventory group by country order by 1;

-- 16 Per provider. Export only the result of this query as CSV. NULL AER time or zero rows means no snapshot for the relevant current courses.
-- Comparative inventory. AU and NZ use the current university/type filter and active
-- international course test. CA keeps every active provider with such a course OR
-- a scholarship university signal. CA rows are a discovery crosswalk, not clearance.
with pc as materialized (
  select p.id, n.iso_alpha2 country, t.code provider_type, p.canonical_name,
    coalesce(v.classified_university,false) scholarship_university, v.disposition, v.refreshed_at
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  left join ref.provider_types t on t.id=p.provider_type_id
  left join pipeline.scholarship_provider_coverage v on v.provider_id=p.id
  where p.lifecycle_status='active' and (n.iso_alpha2='CA'
    or (n.iso_alpha2 in ('AU','NZ') and t.code in ('university','university_college')))
), c as materialized (
  select k.provider_id,count(*) courses,count(o.course_id) aer_rows,
    count(*) filter(where o.outcome='admitted_course') aer_course,
    count(*) filter(where o.outcome='admitted_provider') aer_provider,
    count(*) filter(where o.outcome='identity_unresolved') identity_unresolved,
    count(*) filter(where o.outcome='awaiting_review') awaiting_review,
    count(*) filter(where o.outcome='no_course_url') no_course_url,
    count(*) filter(where o.outcome='no_requirement_published') no_req_recorded,
    count(*) filter(where o.outcome='source_unreadable') source_unreadable,
    count(*) filter(where o.outcome='excluded') excluded,
    min(o.built_at) aer_oldest
  from catalogue.courses k join pc on pc.id=k.provider_id
  left join pipeline.aer_course_outcomes o on o.course_id=k.id and o.provider_id=k.provider_id
  where k.lifecycle_status='active' and k.open_to_international
  group by k.provider_id
), s as materialized (
  select a.provider_id,count(*) awards,
    count(*) filter(where a.publication_status='published') published,
    count(*) filter(where a.publication_status='unpublished') unpublished,
    count(*) filter(where a.publication_status='withdrawn') withdrawn,
    count(*) filter(where a.publication_status='unpublished' and e.storage_path is not null) unpub_storage_path,
    count(*) filter(where a.publication_status='unpublished' and exists(
      select from pipeline.scholarship_pages sp where sp.scholarship_id=a.id and sp.evidence_id=a.evidence_id)) unpub_same_page,
    count(*) filter(where a.publication_status='unpublished' and exists(
      select from pipeline.reader_job_results r where r.route='page_text_v1' and r.status='ok'
        and r.evidence_id=a.evidence_id and r.evidence_sha256=e.content_hash)) unpub_text_same_hash,
    count(*) filter(where a.publication_status='published' and a.evidence_id is null) pub_without_evidence_id,
    count(*) filter(where a.publication_status='published' and nullif(btrim(a.award_value_text),'') is null
                      and a.award_amount is null and a.award_percentage is null) pub_without_value_marker
  from scholarship.scholarships a join pc on pc.id=a.provider_id
  left join pipeline.evidence_artifacts e on e.id=a.evidence_id
  where a.lifecycle_status='active' group by a.provider_id
), inventory as (
  select pc.*,coalesce(c.courses,0) courses,coalesce(c.aer_rows,0) aer_rows,
    coalesce(c.courses,0)-coalesce(c.aer_rows,0) aer_unobserved,
    c.aer_course,c.aer_provider,c.identity_unresolved,c.awaiting_review,c.no_course_url,
    c.no_req_recorded,c.source_unreadable,c.excluded,c.aer_oldest,
    coalesce(s.awards,0) awards,coalesce(s.published,0) published,
    coalesce(s.unpublished,0) unpublished,coalesce(s.withdrawn,0) withdrawn,
    s.pub_without_evidence_id,s.pub_without_value_marker,
    coalesce(s.unpub_storage_path,0) unpub_storage_path,coalesce(s.unpub_same_page,0) unpub_same_page,
    coalesce(s.unpub_text_same_hash,0) unpub_text_same_hash
  from pc left join c on c.provider_id=pc.id left join s on s.provider_id=pc.id
  where c.courses>0 or (pc.country='CA' and pc.scholarship_university)
)
select country,id as provider_id,canonical_name,provider_type,scholarship_university,
  courses,aer_rows,aer_unobserved,aer_course,aer_provider,identity_unresolved,awaiting_review,no_course_url,
  no_req_recorded,source_unreadable,excluded,aer_oldest,awards,published,unpublished,withdrawn,unpub_storage_path,
  unpub_same_page,unpub_text_same_hash,disposition as scholarship_snapshot_disposition,refreshed_at as scholarship_snapshot_at
from inventory order by country,canonical_name,id;
