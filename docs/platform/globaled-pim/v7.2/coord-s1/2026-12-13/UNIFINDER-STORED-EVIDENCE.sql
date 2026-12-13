-- PC-OD3-20261213-05 | RM0 | 13 December 2026 | fxcwkweaxjtknorudmwp only
-- SELECT only. Run each numbered statement separately. Recheck changing facts on use.
-- Query 3 is a bounded test of known examples, not an extractor or authority to admit.
-- Per-course output and identifiers returned by these checks stay in the project.
-- Do not publish raw source text, secrets or unreviewed field values.

-- 1. Confirm job, evidence, hash, declared edition and zero-row results.
with j as (
  select id from catalogue.providers where id='fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid
), a as (
  select e.id,e.source_url,e.content_hash,e.mime_type, e.storage_path is not null as retained,
         e.valid_to is null or e.valid_to>now() as current_evidence,
         exists (select from pipeline.provider_fact_sources f, j where f.provider_id=j.id
             and f.kind='intake_calendar' and f.url=e.source_url and f.evidence_id=e.id
             and f.content_hash=e.content_hash and f.status in ('read','parsed')) as registered
    from pipeline.evidence_artifacts e
   where e.id in ('15af8427-91c6-433b-87a2-4330ba08034f',
                 '0d0cea7f-3255-4c53-9f40-d5c889af7ea5',
                 '83fa2990-a058-4b95-96b4-ad7819764537')
), r as (
  select distinct on (a.id,x.route) a.id,x.route,x.output,ri.fenced,m.fee_year
    from a join pipeline.reader_job_item_results x on x.evidence_id=a.id and x.evidence_sha256=a.content_hash
    join pipeline.reader_job_items ri using(job_id,evidence_id,route)
    join pipeline.reader_job_manifests m on m.job_id=x.job_id
   where x.status='ok' and x.route in ('page_text_v1','calendar_v1')
   order by a.id,x.route,x.recorded_at desc
)
select a.id,a.source_url,a.mime_type,a.retained,a.current_evidence,a.registered,
       p.fenced text_fenced,c.fenced calendar_fenced,c.fee_year as job_year,
       p.output->>'text_truncated' truncated, c.output->>'reader' reader,
       jsonb_array_length(c.output->'rows') as parsed_rows,
       security.calendar_gap_periods_v1(p.output->>'text',c.output->'rows',2027)->>'reason' as reason
  from a left join r p on p.id=a.id and p.route='page_text_v1'
         left join r c on c.id=a.id and c.route='calendar_v1'
 order by a.source_url;

-- 2. Compare the live source choice with the active mapping, facts and decisions.
-- Source routing, qualification and the held decisions. Read only.
with j(id) as (values ('fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid))
select v.version as active_mapping, v.mapping#>'{calendar,sources}' mapping_urls,
       v.mapping#>>'{calendar,pending}' mapping_note,
       (select s.url from security.calendar_gap_source_v1(j.id,2027) s) chosen_source,
       (select count(*) from security.calendar_approved_proposal_starts_v1(j.id,2027)) approved_proposal_starts,
       security.pipeline_num_v1('central.calendar_qualify_min_starts',2) min_starts,
       (select jsonb_agg(jsonb_build_object('verdict',d.verdict,'reason',d.reason,'edition',d.edition_year,'url',d.source_url)
                         order by d.decided_at desc) from pipeline.calendar_qualify_decisions d
         where d.provider_id=j.id and d.withdrawn_at is null) decisions
  from j join pipeline.uni_adapter_mapping_versions v on v.provider_id=j.id and v.state='active';

-- 3. Test five known reference dates against the protected quote requirement.
-- Read-only layout test. Pair each known event with its nearest preceding printed
-- month heading for review. Never join separate lines to invent a source quotation.
-- The final expression tests only the actual event line with the existing validator.
with fixtures(eid,period,dt) as (
  values ('15af8427-91c6-433b-87a2-4330ba08034f'::uuid,'Semester 1',date '2027-02-22'),
         ('0d0cea7f-3255-4c53-9f40-d5c889af7ea5','Semester 2','2027-07-26'),
         ('83fa2990-a058-4b95-96b4-ad7819764537','Trimester 1','2027-02-15'),
         ('83fa2990-a058-4b95-96b4-ad7819764537','Trimester 2','2027-05-31'),
         ('83fa2990-a058-4b95-96b4-ad7819764537','Trimester 3','2027-09-13')
), src as (
  select a.*,r.txt from fixtures a join pipeline.evidence_artifacts e on e.id=a.eid
    join lateral (select x.output->>'text' txt from pipeline.reader_job_item_results x
         where x.evidence_id=e.id and x.evidence_sha256=e.content_hash
           and x.route='page_text_v1' and x.status='ok' order by x.recorded_at desc limit 1) r on true
), lines as (
  select eid,period,dt,n,t from src cross join lateral
    regexp_split_to_table(txt,E'\n') with ordinality l(t,n)
), hits as (
  select l.*, (select max(n) from lines h where h.eid=l.eid and h.period=l.period and h.n<l.n
       and btrim(h.t) ~* '^[a-z]+ 20[0-9]{2}$') heading_n
  from lines l where btrim(l.t) = 'MON '||to_char(l.dt,'DD')||' '||l.period||' begins'
)
select h.period, h.dt as reference_date, h.heading_n, h.n as start_n,
       lower(btrim(m.t))=lower(to_char(h.dt,'FMMonth YYYY')) as month_year_matches,
       security.calendar_gap_periods_v1(s.txt,jsonb_build_array(jsonb_build_object(
         'period',h.period,'date',h.dt,'quote',h.t)),2027)->>'reason' as event_line_only
  from hits h join src s on s.eid=h.eid and s.period=h.period
  left join lines m on m.eid=h.eid and m.period=h.period and m.n=h.heading_n
 order by h.dt;

-- 4. Current 128-course scope, latest D74 intake job per course, then latest
-- outcome per page and position. Same_page means the evidence ID matches the
-- current binding. The subsequent field read must also match the current hash.
-- Count course_code once. A historical hold does not prove a current write.
with c as (select c.id,c.provider_id, c.course_code,c.canonical_title from catalogue.courses c where c.provider_id='fe6af182-f5ca-4a3c-bfb4-b0773ff1b113' and c.lifecycle_status='active' and c.open_to_international),f as materialized (
  select c.*,
    exists (select 1 from catalogue.course_links x where x.course_id = c.id and x.link_type = 'official_course' and x.status = 'active'
            and (x.audience = 'international' or x.audience is null) and x.url ~* '^https?://'
            and (x.valid_from is null or x.valid_from <= current_date) and (x.valid_to is null or x.valid_to >= current_date)) has_link,
    exists (select 1 from catalogue.course_fees x where x.course_id = c.id and x.status = 'active' and x.fee_type = 'provider_current_tuition'
            and x.audience = 'international' and x.fee_year = 2027 and x.amount > 0 and x.currency_code = 'AUD'
            and x.basis is not null and x.evidence_id is not null) has_fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id = c.id and x.status = 'active' and x.intake_year = 2027
            and x.start_date >= date '2027-01-01' and x.start_date < date '2028-01-01' and x.evidence_id is not null) has_intake
  from c), last_jobs as (
  select distinct on (d.course_id) d.course_id,b.job_id,b.created_at
    from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id
   where b.provider_id='fe6af182-f5ca-4a3c-bfb4-b0773ff1b113' and b.field='intakes' and b.reporting_year=2027
     and d.course_id is not null
   order by d.course_id,b.created_at desc,b.id desc
), latest as (
  select distinct on (d.course_id,d.evidence_id,d.row_number) d.course_id,d.evidence_id,d.reason,
         d.proposed_value->>'intake_label' as period, d.proposed_value->>'start_date' as day
    from last_jobs h join pipeline.d74_field_batches b on b.job_id=h.job_id
    join pipeline.d74_row_dispositions d on d.batch_id=b.id and d.course_id=h.course_id
   where b.field='intakes' and b.reporting_year=2027 and b.provider_id='fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'
   order by d.course_id,d.evidence_id,d.row_number,b.created_at desc,b.id desc
), by_course as (
  select f.id,f.has_link,f.has_fee,f.has_intake,
         case when bool_or(d.reason='RULE_B_APPROVED_CALENDAR_REQUIRED' and d.period like 'Trimester%') then 'Trimester hold'
              when bool_or(d.reason='RULE_B_APPROVED_CALENDAR_REQUIRED' and d.period like 'Semester%') then 'Semester hold'
              when count(d.course_id)=0 then 'No intake disposition' else 'Other' end as bucket,
         bool_or(d.evidence_id=p.evidence_id and d.reason='RULE_B_APPROVED_CALENDAR_REQUIRED') as current_page_hold
    from f left join latest d on d.course_id=f.id
    left join pipeline.coverage_course_pages p on p.course_id=f.id and p.status='bound'
   group by 1,2,3,4
)
 , work as (
  select g.bucket,f.course_code, f.has_link and f.has_fee and not f.has_intake as one_gap,
         coalesce(g.current_page_hold,false) as same_page, p.evidence_id, r.reader_build, r.recorded_at,
         jsonb_array_length(coalesce(r.output->'intakes','[]'::jsonb)) as readings,
         (select count(*) from jsonb_array_elements(r.output->'intakes') u
            where u->>'year'='2027' and u->>'year_quote' ilike '%tuition%') tuition_year,
         (select count(*) from jsonb_array_elements(r.output->'intakes') u
            where u->>'year'='2027' and u->>'kind'='month') month_readings
    from by_course g join f on g.id=f.id
    left join pipeline.coverage_course_pages p on p.course_id=g.id and p.status='bound'
    left join pipeline.evidence_artifacts e on e.id=p.evidence_id
    left join lateral (
      select x.reader_build,x.recorded_at,x.output from pipeline.reader_job_item_results x
       where x.evidence_id=e.id and x.evidence_sha256=e.content_hash and x.route='fields_v1' and x.status='ok'
       order by x.recorded_at desc limit 1
    ) r on true
)
select * from work order by one_gap desc, bucket, same_page desc, course_code;

-- 5. Check the entry selectors and identity before proposing any rule.
-- A pattern hit is not proof that the qualification runtime consumes the rule.
-- Exact course-page matches. The third row tests a separate, mixed-code candidate.
with target(code,origin,candidate) as (
  values ('0101340','bound',null::uuid),('085622M','bound',null::uuid),
         ('0101340','international candidate','781cbab7-eb4a-412a-b4f5-34c2e4bfeb74'::uuid)
)
select c.course_code,t.origin, v.version active_version, e.source_url, e.id as evidence_id, e.content_hash,
       e.id=p.evidence_id as is_current_binding, r.recorded_at as matched_text,
       strpos(r.txt,'0101340')>0 as printed_0101340, strpos(r.txt,'113431D')>0 as printed_113431D,
       strpos(r.txt,'085622M')>0 as printed_085622M,
       r.txt ~ (v.mapping#>>'{entry,exact_course,section_start_re}') as stored_start_pattern_matches,
       r.txt ~* 'International students[ ]*:[ ]*A three or four years bachelor' as fed_international,
       r.txt ~* 'Domestic students[ ]*:[ ]*[(]we generally' as fed_domestic_nearby,
       (select count(*) from catalogue.course_entry_requirements a
         where a.course_id=c.id and a.status='active') as active_entry,
       (select count(*) from catalogue.course_english_requirements a join pipeline.evidence_artifacts b on b.id=a.evidence_id
         where a.course_id=c.id and a.status='active' and b.source_url=e.source_url) as english_rows_same_url
  from target t join catalogue.courses c on c.course_code=t.code and c.lifecycle_status='active'
  join pipeline.uni_adapter_mapping_versions v on v.provider_id=c.provider_id and v.state='active'
  left join pipeline.coverage_course_pages p on p.course_id=c.id and p.status='bound'
  left join pipeline.evidence_artifacts e on e.id=coalesce(t.candidate,p.evidence_id)
  left join lateral (select x.output->>'text' as txt,x.recorded_at from pipeline.reader_job_item_results x
                     where x.evidence_id=e.id and x.evidence_sha256=e.content_hash and x.route='page_text_v1' and x.status='ok'
                     order by x.recorded_at desc limit 1) r on true
 order by 1,2;

-- 6. Check English source identity separately from the current course evidence.
-- A shared URL alone does not establish an error or authorise a withdrawal.
select e.id, e.source_url, count(*) rows, bool_and(e.id=cp.evidence_id) as same_binding from catalogue.course_english_requirements r join catalogue.courses c on c.id=r.course_id join pipeline.evidence_artifacts e on e.id=r.evidence_id left join pipeline.coverage_course_pages cp on cp.course_id=c.id where c.course_code='0101340' and r.status='active' group by 1,2;
