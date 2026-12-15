select fx.provider('SUP','supersede_if_differs') \g /dev/null
select fx.job('SUP','m1'), fx.job('SUP','m2') \g /dev/null
select count(fx.course('SUP','M'||i)) from generate_series(1,500) i \g /dev/null
select count(fx.level(fx.u('course-SUPM'||i))) from generate_series(1,500) i \g /dev/null
select count(fx.intake('SUP','m1','M'||i,'m'||i,1,'2027-03-01','March')), count(fx.fee('SUP','m1','M'||i,'m'||i,(20000+i)::text)) from generate_series(1,500) i \g /dev/null
select security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-m1'),f,fx.yr(),40,clock_timestamp()+interval '9 minutes') from unnest(array['intakes','fees']) f \g /dev/null
select count(fx.intake('SUP','m2','M'||i,'n'||i,1,'2027-03-08','March')), count(fx.fee('SUP','m2','M'||i,'n'||i,(30000+i)::text)) from generate_series(1,500) i \g /dev/null
\echo == 500 replacements in one job
\timing on
select 'intakes',r->>'batches' from security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-m2'),'intakes',fx.yr(),40,clock_timestamp()+interval '9 minutes') r;
select 'fees',r->>'batches' from security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-m2'),'fees',fx.yr(),40,clock_timestamp()+interval '9 minutes') r;
\timing off
select (select count(*) from catalogue.course_intakes where status='active' and start_date='2027-03-08')||' new dates live, '||(select count(*) from catalogue.course_fees where status='active' and amount>30000)||' new fees live, '||(select count(*) from pipeline.field_supersessions)||' replacements recorded, '||(select count(*) from pipeline.admin_control_events where detail->>'write'='supersede')||' receipts';
