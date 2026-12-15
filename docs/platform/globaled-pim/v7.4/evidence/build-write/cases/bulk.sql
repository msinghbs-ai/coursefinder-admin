-- 500 courses, one job. 499 valid intakes and fees; course 250 is malformed in the way :BAD names
select fx.provider('SUP','hold') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','k1') \g /dev/null
select count(fx.course('SUP','K'||i)) from generate_series(1,500) i \g /dev/null
select count(fx.level(fx.u('course-SUPK'||i))) from generate_series(1,500) i \g /dev/null
select count(fx.intake('SUP','k1','K'||i,'k'||i,1,'2027-03-01','Semester 1')), count(fx.fee('SUP','k1','K'||i,'k'||i,(20000+i)::text)) from generate_series(1,500) i \g /dev/null
\echo == malformed kind: :BAD
select case :'BAD'
 when 'leased' then 'insert into pipeline.work_resource_claims(resource_key,resource_kind,state,claim_id,generation,owner,claimed_at,lease_until,physical_state,updated_at) select ''course:''||fx.u(''course-SUPK250'')||'':''||d,''canonical_field'',''active'',gen_random_uuid(),7,''other-owner'',now(),now()+interval ''1 hour'',''none'',now() from unnest(array[''intakes'',''fees'']) d'
 when 'raises' then 'create function fx.boom() returns trigger language plpgsql as $b$ begin if new.course_id=fx.u(''course-SUPK250'') then raise exception ''fixture: database refused this row''; end if; return new; end $b$; create trigger zz_boom before insert on catalogue.course_intakes for each row execute function fx.boom(); create trigger zz_boom before insert on catalogue.course_fees for each row execute function fx.boom()'
 when 'lock_timeout' then 'create function fx.boom() returns trigger language plpgsql as $b$ begin if new.course_id=fx.u(''course-SUPK250'') then raise exception ''fixture: lock wait'' using errcode=''55P03''; end if; return new; end $b$; create trigger zz_boom before insert on catalogue.course_intakes for each row execute function fx.boom(); create trigger zz_boom before insert on catalogue.course_fees for each row execute function fx.boom()'
 when 'bad_value' then 'update pipeline.d74_proved_rows set value=value||''{"date":"2027-02-30"}'' where evidence_id=fx.u(''page-SUPk250''); update pipeline.d74_proved_candidates set value=value||''{"amount":"n/a"}'' where evidence_id=fx.u(''page-SUPk250'')'
 when 'bad_hash' then 'update pipeline.d74_proved_rows set evidence_sha256=''x'' where evidence_id=fx.u(''page-SUPk250''); update pipeline.d74_proved_candidates set evidence_sha256=''x'' where evidence_id=fx.u(''page-SUPk250'')'
 end \gexec
\timing on
select 'intakes', r->>'batches' batches, r->>'state', r->>'reason' from security.d74_job_batches_v1(:P,fx.u('job-k1'),'intakes',fx.yr(),40,clock_timestamp()+interval '5 minutes') r;
select 'fees', r->>'batches' batches, r->>'state', r->>'reason' from security.d74_job_batches_v1(:P,fx.u('job-k1'),'fees',fx.yr(),40,clock_timestamp()+interval '5 minutes') r;
\timing off
create view fx.sum as select 'intakes written '||(select count(*) from catalogue.course_intakes where status='active')||', fees written '||(select count(*) from catalogue.course_fees where status='active')
 ||', receipts '||(select count(*) from pipeline.admin_control_events where action='pilot_write_v1')
 ||', receipts matching a live row '||(select count(*) from pipeline.admin_control_events e where action='pilot_write_v1' and (exists(select from catalogue.course_intakes i where i.id::text=e.detail->>'row_id' and i.status='active' and i.start_date::text=e.detail#>>'{after,start_date}') or exists(select from catalogue.course_fees f where f.id::text=e.detail->>'row_id' and f.status='active' and f.amount=(e.detail#>>'{after,amount}')::numeric)))
 ||', rows without a receipt '||(select count(*) from (select id::text from catalogue.course_intakes union all select id::text from catalogue.course_fees) r where not exists(select from pipeline.admin_control_events e where e.detail->>'row_id'=r.id)) s;
select s from fx.sum;
select 'course 250:', fx.live(fx.u('course-SUPK250')), fx.fees(fx.u('course-SUPK250')), fx.disp(fx.u('course-SUPK250'));
\echo -- replay: same job again, then a new job over the same evidence
select security.d74_job_batches_v1(:P,fx.u('job-k1'),f,fx.yr(),40,clock_timestamp()+interval '5 minutes')->>'batches' from unnest(array['intakes','fees']) f \g /dev/null
select fx.job('SUP','k2') \g /dev/null
insert into pipeline.d74_proved_rows(evidence_id,route,reader_version,stored_by_job,provider_id,field,ordinal,reporting_year,evidence_sha256,portable,value,quote,checks,reader_build) select evidence_id,route,'k2',fx.u('job-k2'),provider_id,field,ordinal,reporting_year,evidence_sha256,portable,value,quote,checks,reader_build from pipeline.d74_proved_rows where stored_by_job=fx.u('job-k1') \g /dev/null
insert into pipeline.d74_proved_candidates(evidence_id,route,reader_version,stored_by_job,provider_id,field,reporting_year,evidence_sha256,portable,value,quote,checks,year_source,reader_build) select evidence_id,route,'k2',fx.u('job-k2'),provider_id,field,reporting_year,evidence_sha256,portable,value,quote,checks,year_source,reader_build from pipeline.d74_proved_candidates where stored_by_job=fx.u('job-k1') \g /dev/null
insert into fx.binding select n.id,'r',b.course_id from pipeline.d74_proved_rows n join pipeline.d74_proved_rows o on o.evidence_id=n.evidence_id and o.stored_by_job=fx.u('job-k1') join fx.binding b on b.id=o.id and b.kind='r' where n.stored_by_job=fx.u('job-k2') \g /dev/null
insert into fx.binding select n.id,'c',b.course_id from pipeline.d74_proved_candidates n join pipeline.d74_proved_candidates o on o.evidence_id=n.evidence_id and o.stored_by_job=fx.u('job-k1') join fx.binding b on b.id=o.id and b.kind='c' where n.stored_by_job=fx.u('job-k2') \g /dev/null
select security.d74_job_batches_v1(:P,fx.u('job-k2'),f,fx.yr(),40,clock_timestamp()+interval '5 minutes')->>'batches' from unnest(array['intakes','fees']) f \g /dev/null
select 'after replay: '||s from fx.sum;
