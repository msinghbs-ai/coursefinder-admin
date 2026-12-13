-- PC-OD3-20261213-01 | 13 Dec 2026 | Read-only. Run each statement separately.
-- 1. Latest fields_v1 candidates for missing fees and intakes across every OD3 cohort.
-- Uses the eligibility and reader tests from OD3-ONE-FIELD-COHORTS.sql.
-- A candidate is not proof. Compare the course, source, view, version, year, basis,
-- evidence hash, lock and actual ledger event before acting through approved routes.
-- A null recorded_outcome only means the 2027 field ledger did not supply an outcome.
-- last_gap and both_candidates describe possible completions. Count distinct course IDs.
-- Never sum this list with bucket 1 of OD3-ONE-FIELD-COHORTS.sql.
with prov as (
  select p.id, p.display_name, pt.code ptype, upper(split_part(p.stable_key, ':', 3)) cricos
  from catalogue.providers p join ref.provider_types pt on pt.id = p.provider_type_id
  join ref.countries co on co.id = p.country_id
  where co.iso_alpha2 = 'AU' and pt.code in ('university', 'university_college') and p.lifecycle_status = 'active'),
c as (select c.id, c.provider_id, c.open_to_international from catalogue.courses c join prov on prov.id = c.provider_id where c.lifecycle_status = 'active'),
f as materialized (
  select c.*,
    exists (select 1 from catalogue.course_links x where x.course_id = c.id and x.link_type = 'official_course' and x.status = 'active'
            and (x.audience = 'international' or x.audience is null) and x.url ~* '^https?://'
            and (x.valid_from is null or x.valid_from <= current_date) and (x.valid_to is null or x.valid_to >= current_date)) has_link,
    exists (select 1 from catalogue.course_fees x where x.course_id = c.id and x.status = 'active' and x.fee_type = 'provider_current_tuition'
            and x.audience = 'international' and x.fee_year = 2027 and x.amount > 0 and x.currency_code = 'AUD'
            and x.basis is not null and x.evidence_id is not null) has_fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id = c.id and x.status = 'active' and x.intake_year = 2027
            and x.start_date >= date '2027-01-01' and x.start_date < date '2028-01-01' and x.evidence_id is not null) has_intake
  from c),
current_gaps as materialized (
  select f.id, f.provider_id, f.has_link, f.has_fee, f.has_intake,
         f.has_link::int + f.has_fee::int + f.has_intake::int = 2 one_short,
         s.evidence_id
    from f left join pipeline.course_page_cycle_state s on s.course_id = f.id
   where f.open_to_international is true and (not f.has_fee or not f.has_intake)
),
reads as materialized (
  select g.*,
    (select r.output from pipeline.reader_job_results r
     where r.evidence_id = g.evidence_id and r.route = 'fields_v1'
     order by r.recorded_at desc limit 1) out
  from current_gaps g
),
candidates as materialized (
  select id,provider_id,one_short, has_link,'fees' as field from reads
   where not has_fee and out->'fee'->>'year' = '2027' and out->'fee'->>'amount' is not null
  union all
  select id,provider_id,one_short, has_link,'intakes' as field from reads
   where not has_intake and exists (
    select 1 from jsonb_array_elements(case when jsonb_typeof(out->'intakes')='array' then out->'intakes' else '[]'::jsonb end) i
    where i->>'year'='2027' and i->>'date' is not null)
),
by_course as (
  select id, provider_id, bool_or(one_short) as one_short, bool_and(has_link) has_link,
         bool_or(field='fees') as fee_candidate,
         bool_or(field='intakes') as intake_candidate
    from candidates group by id, provider_id
)
select p.display_name as provider, b.provider_id, b.id as course_id, d.course_code,
       g.evidence_id, t.field, b.one_short as last_gap,
       b.fee_candidate and b.intake_candidate as both_candidates,
       l.outcome as recorded_outcome, l.held_reasons[1] as first_hold
  from by_course b
  join candidates t on t.id = b.id
  join current_gaps g on g.id = b.id
  join prov p on p.id = b.provider_id
  join catalogue.courses d on d.id = b.id
  left join pipeline.field_check_ledger l on l.course_id=b.id and l.field=t.field and l.reporting_year=2027
 order by b.one_short desc, (b.fee_candidate and b.intake_candidate) desc, p.display_name, b.id, t.field;

-- Optional provider summary. In statement 1 replace the final SELECT beginning
-- "select p.display_name as provider" with the following SELECT, leaving every CTE.
/*
select now() at time zone 'Australia/Melbourne' measured_at,
       coalesce(p.display_name,'ALL') provider, count(*) courses,
       count(*) filter (where fee_candidate) fees,
       count(*) filter (where intake_candidate) intakes,
       count(*) filter (where one_short and fee_candidate) fee_only_gap,
       count(*) filter (where one_short and intake_candidate) intake_only_gap,
       count(*) filter (where has_link and fee_candidate and intake_candidate) both_missing_both_candidates,
       count(*) filter (where not one_short and not (has_link and fee_candidate and intake_candidate)) still_incomplete,
       count(*) filter (where one_short or (has_link and fee_candidate and intake_candidate)) ceiling_if_all_proven
  from by_course b join prov p on p.id=b.provider_id
 group by grouping sets ((p.id,p.display_name),())
 order by courses desc, provider;
*/

-- 2. C23 batch-level failure reasons and the age boundary. This is the whole
-- C23 queue. These figures have a different denominator from the AU candidate list.
-- This selector follows the live v2 recheck age for done and stopped receipt batches.
select now() at time zone 'Australia/Melbourne' as measured_at,
       coalesce(c.field,'all') as field,
       count(*) as committed,
       count(*) filter (where c.all_pass) as passed,
       count(*) filter (where not c.all_pass) as failed,
       count(*) filter (where not c.all_pass and c.refresh->>'pass'='false' and c.readback->>'pass'='true') as refresh_failed_readback_passed,
       count(*) filter (where not c.all_pass and c.readback->>'pass'='false') as readback_failed,
       count(*) filter (where not c.all_pass and coalesce(b.completed_at,b.created_at) > now()-make_interval(hours => security.pipeline_num_v1('d74.c23_recheck_hours',48)::integer)) as failed_within_retry_window,
       count(*) filter (where not c.all_pass and coalesce(b.completed_at,b.created_at) <= now()-make_interval(hours => security.pipeline_num_v1('d74.c23_recheck_hours',48)::integer)) as failed_outside_retry_window,
       max(c.evaluations) as max_evaluations
  from pipeline.d74_c23_receipts c
  join pipeline.d74_field_batches b on b.id=c.batch_id
 group by grouping sets ((c.field),())
 order by 2;

-- 3. C23 row checks on fee and intake batches. An inactive row alone does
-- not establish which later record replaced it. Do not auto-pass the check.
select now() at time zone 'Australia/Melbourne' as observed,
    cc.field,
    count(*) as rows_failing_readback,
    count(*) filter (where coalesce(f.status::text,i.status::text) = 'active') as still_active,
    count(*) filter (where coalesce(f.status::text,i.status::text) is null) as no_longer_found
from pipeline.c23_row_checks k
join pipeline.d74_c23_receipts cc on cc.batch_id=k.batch_id
join pipeline.admin_control_events e on e.id=k.receipt_id
left join catalogue.course_fees f on cc.field='fees' and f.id=(e.detail->>'row_id')::uuid
left join catalogue.course_intakes i on cc.field='intakes' and i.id=(e.detail->>'row_id')::uuid
where not cc.all_pass and cc.field in ('fees','intakes') and k.read_back is distinct from 'showing'
group by cc.field;

-- 4. Separate first checks, evaluation attempts and actual passes.
-- batches_remaining includes retryable failures. batches_last_hour includes rechecks.
select now() at time zone 'Australia/Melbourne' as measured_at, security.c23_progress_v1() as progress;
