select fx.provider('SUP','supersede_if_differs') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','f'||i) from generate_series(1,6) i \g /dev/null
select fx.course('SUP','F1'), fx.level(fx.u('course-SUPF1')) \g /dev/null
\echo == F. fee changes A->B->A->B (one capture each)
select fx.fee('SUP','f1','F1','f-v1','40000') \g /dev/null
select security.d74_fee_batch_v1(:P,fx.u('job-f1'),fx.yr(),40)->>'written', fx.fees(fx.u('course-SUPF1'));
select fx.fee('SUP','f2','F1','f-v2','42000') \g /dev/null
select security.d74_fee_batch_v1(:P,fx.u('job-f2'),fx.yr(),40)->>'written', fx.fees(fx.u('course-SUPF1'));
select fx.fee('SUP','f3','F1','f-v3','40000') \g /dev/null
select security.d74_fee_batch_v1(:P,fx.u('job-f3'),fx.yr(),40)->>'written', fx.fees(fx.u('course-SUPF1'));
select fx.disp(fx.u('course-SUPF1'));
\echo == G. the same evidence is judged again by a later job
select fx.job('SUP','f7') \g /dev/null
\echo == H. fee key held by an unverified row, nothing live
select fx.course('SUP','H1'), fx.level(fx.u('course-SUPH1')) \g /dev/null
set session_replication_role=replica;
insert into catalogue.course_fees(course_id,fee_year,audience,fee_type,amount,currency_code,basis,source_id,source_fee_key,status) values (fx.u('course-SUPH1'),fx.yr(),'international','provider_current_tuition',39000,'AUD','annual',fx.u('source-SUP'),'H1:d74:'||fx.yr(),'unverified');
set session_replication_role=origin;
select fx.fee('SUP','f4','H1','h-v1','39500') \g /dev/null
select security.d74_fee_batch_v1(:P,fx.u('job-f4'),fx.yr(),40)->>'written', fx.fees(fx.u('course-SUPH1')), fx.disp(fx.u('course-SUPH1'));
