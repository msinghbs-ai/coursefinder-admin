-- RM0. COORD response, 12 Dec 2026 AEDT. SELECT only. Run each block separately in an authorised read-only session.
-- Live tables change. Counts are diagnostic. No call to a controller, dispatch, service writer or paid vendor.
-- Blocks 08-12 use the current AU university and university college population with active international courses.
-- Verify the current function definitions and volatility in 01. The 's' functions checked at review were STABLE.
-- The 2027 example year is historical scope for this investigation, never a production default.
-- Run previous build-plan-preflight.sql 02-05 separately for the missing 815. They are a different cohort.

-- 01 Function identities, expected seven stable functions.
select p.proname,p.provolatile from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security' and p.proname in
 ('d74_calendar_intakes_v1','d74_active_mapping_v1','fc_vendor_estimate_v1',
  'fc_budget_status_v1','fc_billed_today_v1','gap_provider_lists_v1','gap_decide_v1')
order by 1;

-- 02 Setting history. A change of allowed range is not a change of spend authority.
select created_at at time zone 'Australia/Melbourne' as t, id,action,target,detail->>'before' prev,detail->>'after' new_value,left(detail->>'reason',180) as reason from pipeline.admin_control_events where target in ('pipeline.fetch.daily_firecrawl_credits_max','pipeline.budgets.paid_daily_cap_usd') and created_at>='2026-12-05 00:00+11' order by created_at desc limit 10;

-- 03 Distinct ceilings and expiry reason. Apply no setting from this file.
select key,value,reason,updated_at at time zone 'Australia/Melbourne' changed_aedt from pipeline.platform_toolset_settings where key in ('budgets.paid_daily_cap_usd','fetch.daily_firecrawl_credits_max');

-- 04 Fixed call ledger window. Includes maps and search. No assumption of vendor settlement.
select use_case,count(*) as calls,sum(credits_used) as credits_logged
 from pipeline.firecrawl_calls
 where at >= '2026-12-12 00:00+11' and at < '2026-12-12 11:34+11'
 group by 1 order by 3 desc;

-- 05 Current capture gate, logs and reservations. These measures overlap. Never add them together.
select current_timestamp at time zone 'Australia/Melbourne' as time_aedt,
 (select value from pipeline.platform_toolset_settings where toolset_key='pipeline' and key='fetch.daily_firecrawl_credits_max') as capture_ceiling,
 (select sum(credits_used) from pipeline.ondemand_crawls where page_url is not null and created_at >= date_trunc('day',now() at time zone 'Australia/Sydney') at time zone 'Australia/Sydney') as capture_meter,
 (select sum(credits_used) from pipeline.firecrawl_calls where at>=date_trunc('day',now() at time zone 'Australia/Melbourne') at time zone 'Australia/Melbourne') as all_logged,
 (select sum(units_actual) from pipeline.spend_reservations where day=(now() at time zone 'Australia/Melbourne')::date and vendor='firecrawl' and state='settled') as all_settled,
 (select coalesce(sum(units_reserved),0) from pipeline.spend_reservations where day=(now() at time zone 'Australia/Melbourne')::date and vendor='firecrawl' and state in ('uncertain','reserved')) as reserved_or_uncertain;

-- 06 No fresh balance means unknown even if the dashboard function returns zero. A fresh observation also needs an opening baseline.
with d as materialized (select security.fc_budget_status_v1() as b),
t as (select max(observed_at) t from pipeline.vendor_credit_observations o
  join pipeline.layer2_acquisition_providers a on a.id=o.provider_id and a.provider_key='firecrawl')
select now() at time zone 'Australia/Melbourne' as time_aedt, t.t at time zone 'Australia/Melbourne' as last_balance,
 security.fc_vendor_estimate_v1() as plan_estimate,
 d.b->>'used_today' as internal_usage, d.b->>'billed_today' as function_billed,
 case when t.t is null or t.t < now()-interval '2 hours' then 'UNKNOWN_STALE'
      else 'CHECK_SAME_PERIOD_BASELINE' end as reconciliation
from d cross join t;

-- 07 Current build results. Counts are stored successful results, not distinct courses. Fixed observation window.
select r.output->>'intake_status' as status, count(*) results, count(*) filter(where r.output->>'intake_month_only_seen'='true') as month_signal, count(*) filter(where r.output->>'fee_status'='no_page_year') fee_no_year from pipeline.reader_job_results r where r.route='fields_v1' and r.reader_build='8932310b5ecc' and r.status='ok' and r.recorded_at>='2026-12-12 00:00+11' and r.recorded_at<'2026-12-12 11:50+11' group by 1 order by 2 desc;

-- 08 Empty synthetic outputs with and without a month signal. One invocation per variant and active configuration. No writes.
with cohort as materialized (
 select p.id,p.canonical_name, s.active_version,
    security.d74_active_mapping_v1(p.id,'intakes') m
 from catalogue.providers p join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
 join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
 left join pipeline.mapping_module_state s on s.provider_id=p.id and s.module='intakes'
 where p.lifecycle_status='active' and exists(select 1 from catalogue.courses c
    where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), test as materialized (
 select *, security.d74_calendar_intakes_v1(m,2027,
    '{"intakes":[],"intake_status":"no_match","intake_month_only_seen":true}'::jsonb) out1,
    security.d74_calendar_intakes_v1(m,2027,
    '{"intakes":[],"intake_status":"no_match","intake_month_only_seen":false}'::jsonb) out2
 from cohort
)
select canonical_name,active_version, m#>>'{calendar,default_intakes}' flag,
 jsonb_array_length(out1) as month_signal_candidates, jsonb_array_length(out2) as no_signal_candidates
from test where m#>>'{calendar,default_intakes}'='true' or id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' order by 1;

-- 09 Same calculation, total. Counts candidates, not admitted values.
with cohort as materialized (
 select p.id,p.canonical_name, s.active_version,
    security.d74_active_mapping_v1(p.id,'intakes') m
 from catalogue.providers p join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
 join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
 left join pipeline.mapping_module_state s on s.provider_id=p.id and s.module='intakes'
 where p.lifecycle_status='active' and exists(select 1 from catalogue.courses c
    where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), test as materialized (
 select *, security.d74_calendar_intakes_v1(m,2027,
    '{"intakes":[],"intake_status":"no_match","intake_month_only_seen":true}'::jsonb) out1,
    security.d74_calendar_intakes_v1(m,2027,
    '{"intakes":[],"intake_status":"no_match","intake_month_only_seen":false}'::jsonb) out2
 from cohort
)
select count(*) providers,count(m) with_intake_mapping,count(*) filter(where m#>>'{calendar,default_intakes}'='true') as defaults,
 count(*) filter(where jsonb_array_length(out2)>0) as providers_yielding, sum(coalesce(jsonb_array_length(out2),0)) as no_signal_candidates from test;

-- 10 Historical D74 calendar objects matched to active intake identity/date and original job, evidence and hash. Not a validity verdict.
with cohort as materialized (
 select p.id,p.canonical_name, s.active_version,
    security.d74_active_mapping_v1(p.id,'intakes') m
 from catalogue.providers p join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
 join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
 left join pipeline.mapping_module_state s on s.provider_id=p.id and s.module='intakes'
 where p.lifecycle_status='active' and exists(select 1 from catalogue.courses c
    where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), marked as materialized (
 select x.canonical_name, x.id, b.job_id,b.reporting_year,d.receipt_id,d.course_id,d.evidence_id,d.sha256,i.id as live_row,
   e.detail->'calendar'->>'reason' as calendar_reason,
   jsonb_typeof(e.detail->'rule_b')='object' as also_rule_b,
   c.lifecycle_status='active' and c.open_to_international as eligible
 from cohort x join pipeline.d74_field_batches b on b.provider_id=x.id and b.field='intakes' and b.reporting_year=2027
 join pipeline.d74_row_dispositions d on d.batch_id=b.id and d.reason='ADMITTED'
 join pipeline.admin_control_events e on e.id=d.receipt_id and e.detail->>'by'='D74'
 join catalogue.courses c on c.id=d.course_id and c.provider_id=x.id
 left join catalogue.course_intakes i on i.id::text=e.detail->>'row_id' and i.course_id=d.course_id
     and i.status='active' and i.intake_year=b.reporting_year and i.evidence_id=d.evidence_id
     and i.start_date::text=d.proposed_value->>'start_date'
 where jsonb_typeof(e.detail->'calendar')='object'
), r as materialized (
 select a.*,j.status matched,
 j.output->>'intake_status' intake_status,j.output->>'intake_month_only_seen' as month_signal,
 case when jsonb_typeof(j.output->'intakes')='array' then jsonb_array_length(j.output->'intakes') end as read_count
 from marked a left join pipeline.reader_job_item_results j on j.job_id=a.job_id and j.evidence_id=a.evidence_id
    and j.route='fields_v1' and j.status='ok' and j.evidence_sha256=a.sha256
)
select canonical_name,count(*) joined_rows,count(distinct receipt_id) receipts, count(distinct live_row) retained,
 count(distinct live_row) filter(where eligible) current_scope,
 count(distinct course_id) filter(where live_row is not null and eligible) current_courses,
 count(distinct live_row) filter(where eligible and matched='ok') matched_read,
 count(distinct live_row) filter(where eligible and read_count=0) empty_read,
 count(distinct live_row) filter(where eligible and read_count=0 and month_signal='false') empty_no_month_signal,
 count(distinct live_row) filter(where eligible and also_rule_b) also_rule_b,
 count(distinct live_row) filter(where eligible and calendar_reason is not null) calendar_issue
from r group by 1 order by 1;

-- 11 Total and cross-check against current stale decisions. Count the retained rows only.
with cohort as materialized (
 select p.id,p.canonical_name, s.active_version,
    security.d74_active_mapping_v1(p.id,'intakes') m
 from catalogue.providers p join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
 join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
 left join pipeline.mapping_module_state s on s.provider_id=p.id and s.module='intakes'
 where p.lifecycle_status='active' and exists(select 1 from catalogue.courses c
    where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), marked as materialized (
 select x.canonical_name, x.id, b.job_id,b.reporting_year,d.receipt_id,d.course_id,d.evidence_id,d.sha256,i.id as live_row,
   e.detail->'calendar'->>'reason' as calendar_reason,
   jsonb_typeof(e.detail->'rule_b')='object' as also_rule_b,
   c.lifecycle_status='active' and c.open_to_international as eligible
 from cohort x join pipeline.d74_field_batches b on b.provider_id=x.id and b.field='intakes' and b.reporting_year=2027
 join pipeline.d74_row_dispositions d on d.batch_id=b.id and d.reason='ADMITTED'
 join pipeline.admin_control_events e on e.id=d.receipt_id and e.detail->>'by'='D74'
 join catalogue.courses c on c.id=d.course_id and c.provider_id=x.id
 left join catalogue.course_intakes i on i.id::text=e.detail->>'row_id' and i.course_id=d.course_id
     and i.status='active' and i.intake_year=b.reporting_year and i.evidence_id=d.evidence_id
     and i.start_date::text=d.proposed_value->>'start_date'
 where jsonb_typeof(e.detail->'calendar')='object'
), r as materialized (
 select a.*,j.status matched,
 j.output->>'intake_status' intake_status,j.output->>'intake_month_only_seen' as month_signal,
 case when jsonb_typeof(j.output->'intakes')='array' then jsonb_array_length(j.output->'intakes') end as read_count
 from marked a left join pipeline.reader_job_item_results j on j.job_id=a.job_id and j.evidence_id=a.evidence_id
    and j.route='fields_v1' and j.status='ok' and j.evidence_sha256=a.sha256
)
select count(distinct live_row) rows_kept,count(distinct r.course_id) courses,
count(distinct receipt_id) receipts, count(distinct id) providers,
 count(*) filter(where read_count=0) empty, count(*) filter(where month_signal='false') no_month,
 count(*) filter(where month_signal='true') month_seen,count(*) filter(where month_signal is null) unknown_month,
 count(*) filter(where also_rule_b) dual_mark,
 count(*) filter(where month_signal='false' and also_rule_b is not true) no_month_and_no_rule_b,
 count(distinct r.course_id) filter(where month_signal='false' and also_rule_b is not true) no_month_and_no_rule_b_courses,
 count(distinct live_row) filter(where g.outcome_class='not_published_for_year' and g.action='closed' and g.reason like 'Not in the university%') overlapping_stale_negatives
from r left join pipeline.gap_controller_state g on g.course_id=r.course_id and g.attribute='intakes' and g.reporting_year=r.reporting_year
where r.eligible and r.live_row is not null;

-- 12 Stored consumer observations, not fresh consumer requests. An object is not proof of applicability.
with cohort as materialized (
 select p.id,p.canonical_name, s.active_version,
    security.d74_active_mapping_v1(p.id,'intakes') m
 from catalogue.providers p join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
 join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
 left join pipeline.mapping_module_state s on s.provider_id=p.id and s.module='intakes'
 where p.lifecycle_status='active' and exists(select 1 from catalogue.courses c
    where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), marked as materialized (
 select x.canonical_name, x.id, b.job_id,b.reporting_year,d.receipt_id,d.course_id,d.evidence_id,d.sha256,i.id as live_row,
   e.detail->'calendar'->>'reason' as calendar_reason,
   jsonb_typeof(e.detail->'rule_b')='object' as also_rule_b,
   c.lifecycle_status='active' and c.open_to_international as eligible
 from cohort x join pipeline.d74_field_batches b on b.provider_id=x.id and b.field='intakes' and b.reporting_year=2027
 join pipeline.d74_row_dispositions d on d.batch_id=b.id and d.reason='ADMITTED'
 join pipeline.admin_control_events e on e.id=d.receipt_id and e.detail->>'by'='D74'
 join catalogue.courses c on c.id=d.course_id and c.provider_id=x.id
 left join catalogue.course_intakes i on i.id::text=e.detail->>'row_id' and i.course_id=d.course_id
     and i.status='active' and i.intake_year=b.reporting_year and i.evidence_id=d.evidence_id
     and i.start_date::text=d.proposed_value->>'start_date'
 where jsonb_typeof(e.detail->'calendar')='object'
), r as materialized (
 select a.*,j.status matched,
 j.output->>'intake_status' intake_status,j.output->>'intake_month_only_seen' as month_signal,
 case when jsonb_typeof(j.output->'intakes')='array' then jsonb_array_length(j.output->'intakes') end as read_count
 from marked a left join pipeline.reader_job_item_results j on j.job_id=a.job_id and j.evidence_id=a.evidence_id
    and j.route='fields_v1' and j.status='ok' and j.evidence_sha256=a.sha256
), seen as (
  select r.*,
    case when r.read_count=0 and r.month_signal='false' and r.also_rule_b is not true then 'A_no_signal_no_secondary_object'
      when r.read_count=0 and r.month_signal='false' then 'B_no_signal_secondary_object'
      when r.read_count=0 and r.month_signal='true' then 'C_signal_only_check_scope'
      else 'D_other_verify' end priority,
    v.state,v.consumer,v.validated_at
  from r left join lateral (
    select o.state,o.consumer,o.validated_at from pipeline.pilot_write_outcomes o
    where o.receipt_event_id=r.receipt_id order by o.validated_at desc nulls last,o.id desc limit 1
  ) v on true
  where r.live_row is not null and r.eligible
)
select priority, count(distinct live_row) as retained, count(distinct course_id) as courses,
  count(distinct live_row) filter(where state='valid' and consumer->>'website'='showing'
    and consumer->>'zoho'='showing' and consumer#>>'{v3,class}'='showing') as last_recorded_showing,
  min(validated_at) as oldest_check, max(validated_at) as newest_check
from seen group by 1 order by 1;

-- 13 Private first-pass evidence review keys. Keep in the governed review surface. Never treat this result as a withdrawal list.
with cohort as materialized (
 select p.id,p.canonical_name, s.active_version,
    security.d74_active_mapping_v1(p.id,'intakes') m
 from catalogue.providers p join ref.countries n on n.id=p.country_id and n.iso_alpha2='AU'
 join ref.provider_types t on t.id=p.provider_type_id and t.code in ('university','university_college')
 left join pipeline.mapping_module_state s on s.provider_id=p.id and s.module='intakes'
 where p.lifecycle_status='active' and exists(select 1 from catalogue.courses c
    where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), marked as materialized (
 select x.canonical_name, x.id, b.job_id,b.reporting_year,d.receipt_id,d.course_id,d.evidence_id,d.sha256,i.id as live_row,
   e.detail->'calendar'->>'reason' as calendar_reason,
   jsonb_typeof(e.detail->'rule_b')='object' as also_rule_b,
   c.lifecycle_status='active' and c.open_to_international as eligible
 from cohort x join pipeline.d74_field_batches b on b.provider_id=x.id and b.field='intakes' and b.reporting_year=2027
 join pipeline.d74_row_dispositions d on d.batch_id=b.id and d.reason='ADMITTED'
 join pipeline.admin_control_events e on e.id=d.receipt_id and e.detail->>'by'='D74'
 join catalogue.courses c on c.id=d.course_id and c.provider_id=x.id
 left join catalogue.course_intakes i on i.id::text=e.detail->>'row_id' and i.course_id=d.course_id
     and i.status='active' and i.intake_year=b.reporting_year and i.evidence_id=d.evidence_id
     and i.start_date::text=d.proposed_value->>'start_date'
 where jsonb_typeof(e.detail->'calendar')='object'
), r as materialized (
 select a.*,j.status matched,
 j.output->>'intake_status' intake_status,j.output->>'intake_month_only_seen' as month_signal,
 case when jsonb_typeof(j.output->'intakes')='array' then jsonb_array_length(j.output->'intakes') end as read_count
 from marked a left join pipeline.reader_job_item_results j on j.job_id=a.job_id and j.evidence_id=a.evidence_id
    and j.route='fields_v1' and j.status='ok' and j.evidence_sha256=a.sha256
)
select r.canonical_name, r.course_id, r.live_row as intake_id, r.receipt_id, r.job_id, r.evidence_id,
       r.sha256, r.intake_status, r.month_signal, r.read_count, r.also_rule_b,
       r.calendar_reason
from r where r.live_row is not null and r.eligible
and r.read_count=0 and r.month_signal='false' and r.also_rule_b is not true
order by r.canonical_name,r.course_id,r.live_row;
