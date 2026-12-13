-- PC-OD3-20261213-06 · S1-UniFinder-Recovery · 13 Dec 2026 21:16 AEDT
-- Project fxcwkweaxjtknorudmwp only. Read-only. Run each SELECT separately and once; do not loop them
-- (statement 2 reads stored page text for every course in the class).
-- Cohort: fast-path items judged NO_ROW_OFFERED whose same job, evidence, hash and position were
-- earlier decided for a DIFFERENT course (the "conflicting reader identity" class).

-- 1. Size of the class and its neighbours (unresolved identity; no earlier position)
with target as materialized (
  select i.id, i.course_id, i.provider_id, i.job_id, i.field, i.reporting_year, i.ordinal, i.evidence_id, pr.evidence_sha256
    from pipeline.admit_ready_items i
    join pipeline.d74_proved_rows pr on i.source = 'proved_row' and i.source_row_id = pr.id
   where i.reason = 'NO_ROW_OFFERED'),
dets as (
  select t.id, t.course_id,
         array_agg(distinct d.course_id) filter (where b.job_id = t.job_id and d.row_number = t.ordinal and d.course_id is not null and d.course_id <> t.course_id) other_courses,
         count(*) filter (where b.job_id = t.job_id and d.row_number = t.ordinal and d.course_id = t.course_id) same_pos,
         count(*) filter (where b.job_id = t.job_id and d.row_number = t.ordinal and d.course_id is null) null_pos,
         count(*) filter (where b.job_id = t.job_id and d.row_number = t.ordinal) seen_pos
    from target t
    left join pipeline.d74_row_dispositions d on d.evidence_id = t.evidence_id and d.sha256 = t.evidence_sha256
    left join pipeline.d74_field_batches b on b.id = d.batch_id and b.field = t.field and b.provider_id = t.provider_id and b.reporting_year = t.reporting_year
   group by 1, 2)
select now() at time zone 'Australia/Melbourne' ts, count(*) items, count(distinct course_id) courses,
       count(*) filter (where other_courses is not null) items_other_course,
       count(distinct course_id) filter (where other_courses is not null) courses_other_course,
       count(distinct course_id) filter (where other_courses is null and null_pos > 0) courses_null_identity,
       count(distinct course_id) filter (where seen_pos = 0) courses_no_position,
       count(*) filter (where same_pos > 0) items_same_course
  from dets;

-- 2. The class split by what the course's own bound page prints.
--    prints_own: the stored text of the bound page prints the course's own CRICOS code (the page is the course's own page, shared with siblings).
--    of_which_other_already_filled: the same proved position passed the write rules for the first-printed sibling.
--    would_complete: link and 2027 fee already present, so the dated intake completes the course.
with it as materialized (
  select i.course_id, i.id, i.field, i.evidence_id, i.job_id, i.ordinal, pr.evidence_sha256, pr.portable, pr.value->>'date' dt
    from pipeline.admit_ready_items i
    join pipeline.d74_proved_rows pr on i.source = 'proved_row' and i.source_row_id = pr.id
   where i.reason = 'NO_ROW_OFFERED'),
oth as (
  select t.course_id, count(distinct t.id) items,
         count(distinct t.id) filter (where t.portable and t.dt ~ '^2027-') dated_items,
         bool_or(d.reason = 'FIELD_ALREADY_FILLED') other_filled, string_agg(distinct d.reason, ',') other_reasons
    from it t
    join pipeline.d74_row_dispositions d on d.evidence_id = t.evidence_id and d.sha256 = t.evidence_sha256 and d.row_number = t.ordinal
         and d.course_id is not null and d.course_id <> t.course_id
    join pipeline.d74_field_batches b on b.id = d.batch_id and b.field = t.field and b.job_id = t.job_id
   group by 1),
x as (
  select o.*, c.course_code code, p.display_name prov, cp.url,
         (select x.output->>'text' from pipeline.reader_job_item_results x
           where x.evidence_id = cp.evidence_id and x.route = 'page_text_v1' and x.status = 'ok'
           order by x.recorded_at desc limit 1) ~ ('(^|[^0-9A-Za-z])' || c.course_code || '($|[^0-9A-Za-z])') prints_own,
         exists (select 1 from catalogue.course_links l where l.course_id = c.id and l.link_type = 'official_course' and l.status = 'active') has_link,
         exists (select 1 from catalogue.course_fees f where f.course_id = c.id and f.status = 'active' and f.fee_type = 'provider_current_tuition'
                    and f.audience = 'international' and f.fee_year = 2027 and f.amount > 0 and f.evidence_id is not null) has_fee,
         exists (select 1 from catalogue.course_intakes n where n.course_id = c.id and n.status = 'active' and n.intake_year = 2027 and n.evidence_id is not null) has_intake
    from oth o
    join catalogue.courses c on c.id = o.course_id
    join catalogue.providers p on p.id = c.provider_id
    join pipeline.coverage_course_pages cp on cp.course_id = o.course_id)
select now() at time zone 'Australia/Melbourne' ts, count(*) courses,
       count(*) filter (where prints_own) prints_own,
       count(*) filter (where prints_own and not has_intake and dated_items > 0) own_page_missing_intake_with_dated_proof,
       count(*) filter (where prints_own and not has_intake and dated_items > 0 and other_filled) of_which_other_already_filled,
       count(*) filter (where prints_own and not has_intake and dated_items > 0 and has_link and has_fee) would_complete,
       sum(dated_items) filter (where prints_own and not has_intake and dated_items > 0) dated_rows,
       jsonb_agg(code || ' ' || prov order by prov, code) filter (where prints_own and not has_intake and dated_items > 0 and other_filled) list_other_already_filled
  from x;

-- 3. Three exact reproductions (queue item, evidence, hash, job, position, proof and selection times, earlier decision)
select c.course_code, i.id item_id, i.field, i.ordinal, i.state, i.reason, i.attempts, i.job_id, i.evidence_id, pr.evidence_sha256,
       pr.value->>'date' dt, pr.quote, pr.portable, pr.reader_build, pr.rules_sha,
       i.proof_at at time zone 'Australia/Melbourne' proof_aedt, i.queued_at at time zone 'Australia/Melbourne' queued_aedt,
       i.selected_at at time zone 'Australia/Melbourne' selected_aedt,
       (select string_agg(distinct c2.course_code || ':' || d.reason, ', ')
          from pipeline.d74_row_dispositions d
          join pipeline.d74_field_batches b on b.id = d.batch_id and b.job_id = i.job_id and b.field = i.field
          join catalogue.courses c2 on c2.id = d.course_id
         where d.evidence_id = i.evidence_id and d.sha256 = pr.evidence_sha256 and d.row_number = i.ordinal) earlier_decision,
       (select string_agg(x.start_date::text, ',') from catalogue.course_intakes x
         where x.course_id = i.course_id and x.intake_year = 2027 and x.status = 'active') own_2027_intakes
  from pipeline.admit_ready_items i
  join pipeline.d74_proved_rows pr on i.source = 'proved_row' and i.source_row_id = pr.id
  join catalogue.courses c on c.id = i.course_id
 where i.reason = 'NO_ROW_OFFERED' and c.course_code in ('110587H', '113062B', '113154J')
 order by c.course_code, i.ordinal;

-- 4. What each reader recorded for the same stored page (page text reader: every printed code; fields reader: the first only)
select c.course_code, cp.evidence_id,
       (select coalesce(r.output->'cricos_codes', to_jsonb(r.output->>'cricos')) from pipeline.reader_job_results r
         where r.evidence_id = cp.evidence_id and r.route = 'fields_v1' and r.status = 'ok' order by r.recorded_at desc limit 1) fields_codes,
       (select r.output->'codes' from pipeline.reader_job_results r
         where r.evidence_id = cp.evidence_id and r.route = 'page_text_v1' and r.status = 'ok' order by r.recorded_at desc limit 1) page_text_codes
  from catalogue.courses c join pipeline.coverage_course_pages cp on cp.course_id = c.id
 where c.course_code in ('110587H', '113062B', '113154J', '116863M', '105477A') and c.lifecycle_status = 'active';

-- 5. Governed page re-find, dry run only (p_apply = false writes nothing). One university per call; it is heavy.
-- select c.course_code, security.course_page_refind_v1(c.id, 'dry run: identity conflict check (no change)', false, '<chat name>') - 'conflicts'
--   from catalogue.courses c where c.course_code in ('<code>') and c.lifecycle_status = 'active';
