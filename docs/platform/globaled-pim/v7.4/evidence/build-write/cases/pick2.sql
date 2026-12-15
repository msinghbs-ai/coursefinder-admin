select fx.provider('SUP','supersede_if_differs'), fx.provider('PAU','supersede_if_differs') \g /dev/null
select fx.job(p,p||'q'), fx.course(p,'Q1'), fx.level(fx.u('course-'||p||'Q1')) from unnest(array['SUP','PAU']) p \g /dev/null
select fx.intake(p,p||'q','Q1','q1',1,'2027-03-01','March'), fx.fee(p,p||'q','Q1','q1','40000') from unnest(array['SUP','PAU']) p \g /dev/null
set session_replication_role=replica;
insert into pipeline.reader_job_results(evidence_id,route,reader_version,job_id,status,evidence_sha256,output) select fx.u('page-'||p||'q1'),'fields_v1',p||'q',fx.u('job-'||p||'q'),'ok',md5(p||'q1'),jsonb_build_object('intakes',jsonb_build_array(jsonb_build_object('date','2027-03-01')),'fee',40000,'cricos','x') from unnest(array['SUP','PAU']) p;
insert into pipeline.reader_job_items(job_id,evidence_id,route,result_reader_version,outcome,status) select fx.u('job-'||p||'q'),fx.u('page-'||p||'q1'),'fields_v1',p||'q','new','ok' from unnest(array['SUP','PAU']) p;
insert into catalogue.course_registrations(course_id,scheme,registration_code) select fx.u('course-'||p||'Q1'),'cricos','Q1'||p from unnest(array['SUP','PAU']) p;
insert into pipeline.d74_proof_checkpoints(job_id,kind,reporting_year,evidence_id,evidence_sha256,inputs_key,proof_rows,proved_at) select fx.u('job-'||p||'q'),k,fx.yr(),fx.u('page-'||p||'q1'),md5(p||'q1'),'k','[{"reason":"ROW_VERIFIED","row_number":1}]'::jsonb,now() from unnest(array['SUP','PAU']) p, unnest(array['intakes','fees']) k;
update pipeline.platform_toolset_settings set value='"container"' where key='d74.proof_source';
set session_replication_role=origin;
\echo == Z. the intake sweep picker: two providers with the same work
select 'neither paused: '||coalesce(string_agg((select stable_key from catalogue.providers p where p.id=c.provider_id),', ' order by 1),'none') from security.admit_intake_candidates_v1(fx.yr(),10) c;
insert into pipeline.engine_provider_controls(provider_id,paused) values (fx.u('provider-PAU'),true);
set session_replication_role=replica; insert into catalogue.course_fees(course_id,fee_year,audience,fee_type,amount,currency_code,basis,source_id,source_fee_key,status) values (fx.u('course-PAUQ1'),fx.yr(),'international','provider_current_tuition',39000,'AUD','annual',fx.u('source-PAU'),'old','active'); set session_replication_role=origin;
select 'one paused: '||coalesce(string_agg((select stable_key from catalogue.providers p where p.id=c.provider_id),', ' order by 1),'none') from security.admit_intake_candidates_v1(fx.yr(),10) c;
select 'sweep tick wrote: '||(security.admit_intakes_tick_v2()->>'jobs')||' job(s); active '||fx.live(fx.u('course-SUPQ1'))||'; paused '||fx.live(fx.u('course-PAUQ1'));
\echo == Z2. the fee route d74-promote (security.d74_promote_tick_v1), same two providers, one paused
select 'promote: '||coalesce(r->>'rows_admitted',r::text)||' admitted; active '||fx.fees(fx.u('course-SUPQ1'))||'; PAUSED '||fx.fees(fx.u('course-PAUQ1')) from security.d74_promote_tick_v1() r;
select 'PAUSED after: '||fx.fees(fx.u('course-PAUQ1'));
\echo -- the fee sweep picker
select 'fee sweep picks: '||coalesce(string_agg((select stable_key from catalogue.providers p where p.id=c.provider_id),', ' order by 1),'none') from security.admit_field_candidates_v1(fx.yr(),10) c;
