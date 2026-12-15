select fx.provider('SUP','hold') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','n1'), fx.course('SUP','N1') \g /dev/null
\echo == N. page prints two dated starts; the course holds the first from this page; the second row was never judged
select fx.intake('SUP','n1','N1','n-v1',1,'2027-03-01','Semester 1') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-n1'),fx.yr(),40)->>'written';
select fx.intake('SUP','n1','N1','n-v1',2,'2027-07-12','Block 5') as r2 \gset
\echo -- queue says the start is missing | proof step says the page is already held, so it is not proved again
select security.admit_key_missing_v1(fx.u('course-SUPN1'),'intakes',fx.yr(),'proved_row',:r2) queue_says_missing, security.d74_page_value_held_v1(:P,fx.u('job-n1'),'intakes',fx.yr(),fx.u('page-SUPn-v1'),md5('SUPn-v1')) page_held;
-- the writer's own page list rule (security.d74_proof_kind_pages_v1) applied to the stubbed page source
create or replace function security.d74_candidate_rows_pages_v1(p_provider uuid,p_job uuid,p_field text,p_year int)
 returns table(evidence_id uuid,content_hash text,source_url text,storage_path text,evidence_sha256 text,printed_exists boolean,course_id uuid,bound boolean,cand pipeline.d74_proved_rows) language sql stable as $$
 select e.id,e.content_hash,e.source_url,e.storage_path,r.evidence_sha256,true,b.course_id,true,r from pipeline.d74_proved_rows r join pipeline.evidence_artifacts e on e.id=r.evidence_id join fx.binding b on b.id=r.id and b.kind='r'
  where r.stored_by_job=p_job and r.field=p_field and r.reporting_year=p_year and not security.d74_page_value_held_v1(p_provider,p_job,'intakes',p_year,e.id,e.content_hash) $$;
\echo -- a later job reads the same stored page on the same build and mapping
select fx.job('SUP','n2') \g /dev/null
select fx.intake('SUP','n2','N1','n-v1',1,'2027-03-01','Semester 1') \g /dev/null
select fx.intake('SUP','n2','N1','n-v1',2,'2027-07-12','Block 5') as r3 \gset
delete from pipeline.admit_ready_items; select fx.item('SUP','n2','intakes',:r3) \g /dev/null
select security.d74_page_value_held_v1(:P,fx.u('job-n2'),'intakes',fx.yr(),fx.u('page-SUPn-v1'),md5('SUPn-v1')) page_held_for_new_job;
select security.admit_ready_tick_v1()->'ready'->'work'->0->>'reason' writer_says;
select state,reason,settle_detail->>'current_row' from pipeline.admit_ready_items;
