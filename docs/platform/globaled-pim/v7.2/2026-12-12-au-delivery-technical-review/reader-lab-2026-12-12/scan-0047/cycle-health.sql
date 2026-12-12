-- Read-only. Use run_at for the backlog at the last tick. Zero captures cannot prove zero due.
with latest as (
 select r.run_at, r.ms, (r.counts->>'due')::int due, (r.counts->>'captures')::int as requests,
 (r.counts->>'reads')::int as reads,(r.counts->>'view_fails_on_host')::int as host_holds,
 (r.detail->>'gate_open')::boolean as credit_gate_open
 from pipeline.course_page_cycle_runs r order by run_at desc limit 1
), sched as (
 select count(*) filter(where status='deferred') deferred, count(*) filter(where status='succeeded') succeeded
 from pipeline.rollup_runs where target_code='course-page-cycle' and tick_at >= now()-interval '30 minutes'
), checks as (
 select count(*) filter(where outcome='changed') changed,
 count(*) filter(where outcome='changed' and (value_before is null or value_before::text='null')) blank_before_check,
 count(*) filter(where outcome='same') same, count(*) filter(where outcome='held') held
 from pipeline.field_check_ledger where last_checked_at>=now()-interval '15 minutes'
), admission as (
 select count(*) filter(where outcome='admitted') as bulk_admitted_rows,
 count(distinct course_id) filter(where outcome='admitted') as bulk_admitted_courses
 from pipeline.bulk_admission_receipts where received_at>=now()-interval '15 minutes'
)
select now() at time zone 'Australia/Melbourne' as as_at, latest.run_at at time zone 'Australia/Melbourne' as cycle_at,
 latest.ms,latest.due,latest.requests,latest.reads, latest.host_holds,latest.credit_gate_open, sched.*,checks.*,admission.*,
 case when latest.run_at is null or latest.due is null then 'UNKNOWN'
      when not latest.credit_gate_open then 'CREDIT_GATE_CLOSED'
      when latest.due>0 and latest.requests=0 then 'DUE_ZERO_REQUESTED'
      when latest.due>0 then 'BACKLOG'
      when latest.host_holds>0 then 'CHECK_HOST_HOLDS'
      else 'ZERO_DUE_AT_LAST_TICK' end as last_cycle
from sched cross join checks cross join admission left join latest on true;
