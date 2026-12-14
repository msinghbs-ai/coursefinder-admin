create or replace function step3() returns void language plpgsql as $$ begin
  with n as (
    select i.id, i.evidence_id from pipeline.admit_ready_items i
     where i.state = 'ready' and i.course_id is null and not i.course_checked
     order by i.id limit security.pipeline_num_v1('admit.ready_course_reads_per_run', 500)::integer
     for update skip locked
  ), c as (
    select n.id, (select case when count(distinct p.course_id) = 1 then min(p.course_id::text)::uuid end
                    from pipeline.coverage_course_pages p where p.evidence_id = n.evidence_id and p.status = 'bound') course_id
      from n
  )
  update pipeline.admit_ready_items i set course_id = c.course_id, course_checked = true, updated_at = now() from c where i.id = c.id;
  
end $$;
