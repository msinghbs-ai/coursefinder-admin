-- PC-OD3-20261213-02 | 13 Dec | Read only. One statement at a time.
-- Replaces the raw evidence-only shortlist in PC-OD3-20261213-01.
-- 1. Review possible fee/intake bindings BEFORE any admission. Latest fields_v1 result.
-- Match the same job, provider, evidence, target course, field and year or flag an
-- exact, non-truncated single-code index match for review. Exclude contrary signals.
-- A matched disposition may itself be a hold. Neither match is permission to write.
-- Revalidate the current official binding, hash, course identity, module, audience,
-- year, locks, proof and validator. A page alone does not establish scope.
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
  select g.*, reader.output as out, reader.job_id,reader.reader_build,reader.evidence_sha256,reader.status as read_status
  from current_gaps g
  join lateral (select r.output,r.job_id,r.reader_build,r.evidence_sha256,r.status
     from pipeline.reader_job_results r
     where r.evidence_id = g.evidence_id and r.route = 'fields_v1'
     order by r.recorded_at desc,r.job_id desc limit 1) reader on true
),
candidates as materialized (
  select id,provider_id,one_short,has_link,evidence_id,job_id,reader_build,evidence_sha256,read_status,'fees' as field from reads
   where not has_fee and out->'fee'->>'year' = '2027' and out->'fee'->>'amount' is not null
  union all
  select id,provider_id,one_short,has_link,evidence_id,job_id,reader_build,evidence_sha256,read_status,'intakes' as field from reads
   where not has_intake and exists (
    select 1 from jsonb_array_elements(case when jsonb_typeof(out->'intakes')='array' then out->'intakes' else '[]'::jsonb end) i
    where i->>'year'='2027' and i->>'date' is not null)
),
signals as materialized (
  select t.*,c.course_code,p.display_name,l.outcome,l.held_reasons[1] as first_hold,idx.single_code,idx.codes,
    coalesce(idx.not_truncated and idx.status='ok' and idx.evidence_sha256=t.evidence_sha256,false) as usable_index,
    coalesce(bind.same_id,false) as same_id,coalesce(bind.other_id,false) as other_id,
    coalesce(bind.binding_missing,false) as binding_missing
  from candidates t join catalogue.courses c on c.id=t.id
  join prov p on p.id=t.provider_id
  left join pipeline.field_check_ledger l on l.course_id=t.id and l.field=t.field and l.reporting_year=2027
  left join lateral (
   select i.* from pipeline.page_cricos_index i
   where i.evidence_id=t.evidence_id and i.evidence_sha256=t.evidence_sha256
   order by i.recorded_at desc,i.indexed_at desc,i.reader_version desc limit 1
  ) idx on true
  left join lateral (
   select bool_or(d.course_id=t.id and d.reason is distinct from 'OFFICIAL_COURSE_BINDING_MISSING') as same_id,
          bool_or(d.course_id<>t.id) as other_id,
          bool_or(d.reason='OFFICIAL_COURSE_BINDING_MISSING') as binding_missing
   from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id
   where b.job_id=t.job_id and b.field=t.field and b.reporting_year=2027 and b.provider_id=t.provider_id
     and d.evidence_id=t.evidence_id
  ) bind on true
),
classified as materialized (
 select s.*,
   case
    when s.read_status is distinct from 'ok' or s.reader_build is distinct from (select security.reader_build_intended_v1()->>'build') or s.evidence_sha256 is null then 'RECHECK_READER'
    when not s.has_link then 'NO_OFFICIAL_LINK'
    when s.other_id then 'OTHER_OR_MULTIPLE_COURSES'
    when s.binding_missing then 'UNBOUND_AT_JUDGEMENT'
    when s.usable_index and cardinality(s.codes)>1 then 'SHARED_PAGE'
    when s.usable_index and s.single_code is not null and upper(s.course_code) is distinct from upper(s.single_code) then 'OTHER_PRINTED_CODE'
    when s.same_id then 'MATCHED_DISPOSITION'
    when s.usable_index and cardinality(s.codes)=1 and upper(s.single_code)=upper(s.course_code) then 'SINGLE_INDEX_MATCH_REVIEW'
    else 'IDENTITY_UNRESOLVED' end as identity_check
 from signals s
)
select display_name as provider, provider_id, id as course_id, course_code, evidence_id, field, one_short as last_gap,
       job_id,reader_build, identity_check, outcome as recorded_outcome, first_hold
  from classified
 where identity_check in ('MATCHED_DISPOSITION','SINGLE_INDEX_MATCH_REVIEW')
 order by one_short desc, identity_check,display_name,id,field;

-- Diagnostic alternative in statement 1. Replace its final SELECT (from "select display_name as provider")
-- with this one to see the excluded raw overlaps as well. Never add to the one-gap bucket.
/*
select identity_check,field,count(*) as fields,count(distinct id) as courses,count(*) filter(where one_short) as last_gap,count(*) filter(where one_short and outcome is null) as last_gap_no_outcome from classified group by 1,2 order by 1,2;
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


-- 5. Intake proofs are stored in d74_proved_rows (one ordinal per fact).
-- The other proof table is not an inventory of intake output. Global, rolling 24 hours.
-- Dated means year label plus non-empty date only. Recheck date, scope and gates.
select now() at time zone 'Australia/Melbourne' as checked_at, p.reader_build, p.proof_version,p.field,
       count(*) as facts,
       count(*) filter(where p.ordinal>0 and p.portable and p.value<>'{}'::jsonb) as portable_populated,
       count(*) filter(where p.ordinal>0 and p.portable and p.value->>'year'='2027' and nullif(p.value->>'date','') is not null) as dated_2027,
       count(distinct p.evidence_id) as unique_pages,
       count(distinct p.stored_by_job) as distinct_jobs
 from pipeline.d74_proved_rows p
 where p.created_at>now()-interval '24 hours' and p.field='intakes'
 group by 1,2,3,4;

-- 6. Verify the raw container response independently of proof persistence.
with res as materialized (
  select reader_build, output->'d74_proof' as proof
  from pipeline.reader_job_results
  where route='fields_v1' and status='ok' and recorded_at >= now()-interval '24 hours'
)
select now() at time zone 'Australia/Melbourne' as measured_at,reader_build, proof->>'version' as proof_version, p.row->>'field' as proof_field, count(*) as n,
       count(*) filter(where p.row->>'portable'='true') as portable,
       count(*) filter(where jsonb_typeof(p.row->'rows')='array' and jsonb_array_length(p.row->'rows')>0) as with_rows
from res left join lateral jsonb_array_elements(case when jsonb_typeof(proof->'rows')='array' then proof->'rows' else '[]'::jsonb end) p(row) on true
group by 1,2,3,4 order by n desc;
