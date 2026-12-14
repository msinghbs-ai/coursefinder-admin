create or replace function step3() returns void language plpgsql as $$ begin
  with n as (
    select i.id, i.evidence_id, i.provider_id, i.job_id, i.field, i.source from pipeline.admit_ready_items i
     where i.state = 'ready' and i.course_id is null and not i.course_checked
     order by i.id limit security.pipeline_num_v1('admit.ready_course_reads_per_run', 500)::integer
     for update skip locked
  ), c as (
    -- s1952 Engine-IntakeRowIdentity: an intake proof ordinal takes the course the writer itself resolves for its page (the course code
    -- the job's own reading printed, matched to exactly one active course of the university, as security.d74_course_pages_v1 does),
    -- never the page's single bound course. No match, or a contradictory one, stays unresolved. Other proofs are unchanged.
    select n.id,
           case when n.field = 'intakes' and n.source = 'proved_row' then
             (select (array_agg(distinct cc.id))[1]
                from pipeline.reader_job_item_results x
                join catalogue.course_registrations cr on lower(cr.scheme) = 'cricos' and upper(btrim(cr.registration_code)) = upper(x.output->>'cricos')
                join catalogue.courses cc on cc.id = cr.course_id and cc.provider_id = n.provider_id and cc.lifecycle_status = 'active'
               where x.job_id = n.job_id and x.evidence_id = n.evidence_id and x.status = 'ok'
              having count(distinct cc.id) = 1)
           else (select case when count(distinct p.course_id) = 1 then min(p.course_id::text)::uuid end
                   from pipeline.coverage_course_pages p where p.evidence_id = n.evidence_id and p.status = 'bound') end course_id
      from n
  )
  update pipeline.admit_ready_items i set course_id = c.course_id, course_checked = true, updated_at = now() from c where i.id = c.id;
  
end $$;
