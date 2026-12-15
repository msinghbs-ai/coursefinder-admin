select fx.provider('SUP','hold') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','t1') \g /dev/null
select fx.course('SUP','T'||i) from generate_series(1,5) i \g /dev/null
delete from pipeline.admit_ready_items;
select fx.intake('SUP','t1','T'||i,'t'||i,1,'2027-03-01','March') from generate_series(1,5) i \g /dev/null
delete from pipeline.admit_ready_items; select fx.item('SUP','t1','intakes',id) from pipeline.d74_proved_rows where stored_by_job=fx.u('job-t1') \g /dev/null
insert into pipeline.work_resource_claims(resource_key,resource_kind,state,claim_id,generation,owner,claimed_at,lease_until,physical_state,updated_at)
 values('course:'||fx.u('course-SUPT3')||':intakes','canonical_field','active',gen_random_uuid(),7,'other-owner',now(),now()+interval '10 minutes','none',now());
\echo == Q. the admission tick, five keys, one course leased by another owner
select security.admit_ready_tick_v1()->'ready'->'work'->0->>'reason' writer_says;
select state,left(reason,60),count(*),max(offers) from pipeline.admit_ready_items group by 1,2;
\echo -- five more offers, back-off waived
do $$ begin for i in 1..5 loop update pipeline.admit_ready_items set next_at=null where state='ready'; perform security.admit_ready_tick_v1(); end loop; end $$;
select state,left(reason,60),count(*),max(offers) from pipeline.admit_ready_items group by 1,2;
select count(*) written from catalogue.course_intakes;
