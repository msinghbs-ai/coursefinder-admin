select fx.provider('SUP','hold') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','e1'), fx.course('SUP','E1'), fx.course('SUP','E2'), fx.course('SUP','E3'), fx.level(fx.u('course-SUPE1')), fx.level(fx.u('course-SUPE2')), fx.level(fx.u('course-SUPE3')) \g /dev/null
\echo == E. three courses; E2 is leased by another owner when the batch runs
select fx.intake('SUP','e1','E1','e1',1,'2027-03-01','March'), fx.intake('SUP','e1','E2','e2',1,'2027-03-01','March'), fx.intake('SUP','e1','E3','e3',1,'2027-03-01','March') \g /dev/null
select fx.fee('SUP','e1','E1','e1','30000'), fx.fee('SUP','e1','E2','e2','31000'), fx.fee('SUP','e1','E3','e3','32000') \g /dev/null
insert into pipeline.work_resource_claims(resource_key,resource_kind,state,claim_id,generation,owner,claimed_at,lease_until,physical_state,updated_at)
 select 'course:'||fx.u('course-SUPE2')||':'||d,'canonical_field','active',gen_random_uuid(),7,'other-owner',now(),now()+interval '10 minutes','none',now() from unnest(array['intakes','fees']) d;
\echo -- intake batch
select security.d74_intake_batch_v1(:P,fx.u('job-e1'),fx.yr(),40);
\echo -- fee batch
select security.d74_fee_batch_v1(:P,fx.u('job-e1'),fx.yr(),40);
select n, fx.live(fx.u('course-SUP'||n)), fx.fees(fx.u('course-SUP'||n)), fx.disp(fx.u('course-SUP'||n)) from unnest(array['E1','E2','E3']) n;
