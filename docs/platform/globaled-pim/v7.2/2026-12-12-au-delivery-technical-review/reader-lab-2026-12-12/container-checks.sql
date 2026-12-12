-- RM0 | SELECTs only. Recheck helper volatility before invocation. No replay of live jobs.
-- Elapsed time is recorded occupancy and does not establish CPU use or physical status.
-- Clipped job/run windows are merged by distinct slot. Do not sum burst and job wall times.

-- 1 Hourly reader work by ledger. Item totals for jobs overlapping the interval.
with bounds as (select '2026-12-12 12:07+11'::timestamptz a,'2026-12-12 13:07+11'::timestamptz b),
w as materialized (
select 'job' kind,j.slot,j.route,j.reader_build,j.state, greatest(a,j.created_at) lo,least(b,coalesce(finished_at,b)) hi, j.items_total,j.items_done,j.items_failed,j.restarts from pipeline.reader_jobs j cross join bounds
where j.created_at<b and coalesce(j.finished_at,b)>a and j.slot is not null
union all select 'burst',slot,domain,null,status,greatest(a,r.started_at),least(b,coalesce(r.finished_at,b)),null,null,null,null from pipeline.cloudflare_reader_runs r cross join bounds
where r.started_at<b and coalesce(r.finished_at,b)>a and r.slot is not null
), events as (select lo as t from w where hi>lo union select hi from w where hi>lo),
occupancy as (select t,(select count(distinct slot) from w where lo<=t and hi>t) n from events)
select kind,slot,route,reader_build,state,count(*) jobs,sum(items_total) items,sum(items_done) done,sum(items_failed) failed,sum(restarts) restarts,round(sum(extract(epoch from hi-lo))) elapsed_slot_s,
(select max(n) from occupancy) peak_slots from w group by 1,2,3,4,5 order by 2,3,4,5;

-- 2 Peak and mean distinct slot overlap in the fixed hour.
with bounds as (select '2026-12-12 12:07+11'::timestamptz a,'2026-12-12 13:07+11'::timestamptz b),
w as materialized (
select 'job' kind,j.slot,j.route,j.reader_build,j.state, greatest(a,j.created_at) lo,least(b,coalesce(finished_at,b)) hi, j.items_total,j.items_done,j.items_failed,j.restarts from pipeline.reader_jobs j cross join bounds
where j.created_at<b and coalesce(j.finished_at,b)>a and j.slot is not null
union all select 'burst',slot,domain,null,status,greatest(a,r.started_at),least(b,coalesce(r.finished_at,b)),null,null,null,null from pipeline.cloudflare_reader_runs r cross join bounds
where r.started_at<b and coalesce(r.finished_at,b)>a and r.slot is not null
), events as (select a as t from bounds union select b from bounds union select lo as t from w where hi>lo union select hi from w where hi>lo),
occupancy as (select t,(select count(distinct slot) from w where lo<=t and hi>t) n,(select count(distinct slot) from w where lo<=t and hi>t and kind='job') jobs,(select count(distinct slot) from w where lo<=t and hi>t and route='fields_v1') fields,lead(t) over(order by t)-t dt from events)

select max(n) peak_all,max(jobs) peak_jobs,max(fields) peak_fields,
 round(sum(extract(epoch from dt)*n)/3600,2) avg_active, round(sum(extract(epoch from dt)*jobs)/3600,2) avg_jobs,
 round(sum(extract(epoch from dt)) filter (where jobs>=2)) multi_job_seconds,
 round(sum(extract(epoch from dt)) filter (where fields>=2)) multi_field_seconds,
 round(sum(extract(epoch from dt)) filter (where n=0)) inactive_all_s from occupancy;

-- 3 Check whether a burst ran on the same slot during a job.
with bounds as (select '2026-12-12 12:07+11'::timestamptz a,'2026-12-12 13:07+11'::timestamptz b),
w as materialized (
select 'job' kind,j.slot,j.route,j.reader_build,j.state, greatest(a,j.created_at) lo,least(b,coalesce(finished_at,b)) hi, j.items_total,j.items_done,j.items_failed,j.restarts from pipeline.reader_jobs j cross join bounds
where j.created_at<b and coalesce(j.finished_at,b)>a and j.slot is not null
union all select 'burst',slot,domain,null,status,greatest(a,r.started_at),least(b,coalesce(r.finished_at,b)),null,null,null,null from pipeline.cloudflare_reader_runs r cross join bounds
where r.started_at<b and coalesce(r.finished_at,b)>a and r.slot is not null
), events as (select lo as t from w where hi>lo union select hi from w where hi>lo),
occupancy as (select t,(select count(distinct slot) from w where lo<=t and hi>t) n from events)
select count(*) filter(where exists(select 1 from w j where j.kind='job' and j.slot=r.slot and j.lo<r.hi and j.hi>r.lo)) simultaneous_same_slot,
count(*) burst_ledger from w r where r.kind='burst';

-- 4 Current physical claim mismatches. Internal states alone cannot prove a physical stop.
select now() at time zone 'Australia/Melbourne' aedt,j.slot,j.id,j.state,c.state as claim_state, c.generation, c.lease_until, c.physical_state,j.route,j.created_at at time zone 'Australia/Melbourne' created_aedt,
j.heartbeat_at at time zone 'Australia/Melbourne' heartbeat_aedt,j.finished_at at time zone 'Australia/Melbourne' closed_aedt,j.items_total,j.items_done,j.items_failed, j.restarts from pipeline.work_resource_claims c join pipeline.reader_jobs j on c.resource_key='reader_job:'||j.id::text where c.physical_state in ('ACTIVE','UNKNOWN_RUNNING') order by j.slot;

-- 5 Current allocator view. Inspect the helper before use.
select * from security.reader_slot_busy_v1();

-- 6 Proof follow-up from 12:52 to 13:07 AEDT. Same definition as proof-stall.sql, query 2.
with c as materialized (select * from pipeline.d74_proof_claims where job_id='c902abe7-e61d-4694-a121-ba8dc4a4b558' and field='intakes' and reporting_year=2027 and claimed_at>='2026-12-12 12:52+11' and claimed_at<'2026-12-12 13:07+11') select left(c.provider_id::text,8) as provider,count(*) n,count(distinct inputs_key) key_count,count(*) filter(where finished_at<'2026-12-12 13:07+11' and state='done') done, count(*) filter(where finished_at<'2026-12-12 13:07+11' and state='superseded') superseded, count(*) filter(where state='superseded' and exists(select from c c2 where c2.provider_id<>c.provider_id and c2.claimed_at=c.finished_at and c2.inputs_key<>c.inputs_key)) other_provider_claim_same_time, sum(cardinality(evidence_ids)) page_refs from c group by grouping sets ((c.provider_id),()) order by 2 desc;
