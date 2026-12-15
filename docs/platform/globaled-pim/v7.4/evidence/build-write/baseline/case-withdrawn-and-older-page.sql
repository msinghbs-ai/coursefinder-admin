select fx.provider('SUP','supersede_if_differs') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','w'||i) from generate_series(1,9) i \g /dev/null
select fx.course('SUP',c), fx.level(fx.u('course-SUP'||c)) from unnest(array['W1','W2','W3','W4','J1','J2']) c \g /dev/null
\echo == M1. intake withdrawn, then the same date read again from a NEW page
select fx.intake('SUP','w1','W1','w-v1',1,'2027-08-30','August') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-w1'),fx.yr(),40)->>'written';
select security.d74_receipt_withdraw_v1(array(select receipt_id from pipeline.d74_row_dispositions where course_id=fx.u('course-SUPW1') and receipt_id is not null),'offshore date, fixture','fixture')->>'withdrawn';
select fx.intake('SUP','w2','W1','w-v2',1,'2027-08-30','August') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-w2'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPW1')), fx.disp(fx.u('course-SUPW1'));
\echo == M2. withdrawn intake, another date live for the same label, withdrawn date read again (supersede route)
select fx.intake('SUP','w3','W1','w-v3',1,'2027-08-23','August') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-w3'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPW1'));
select fx.intake('SUP','w4','W1','w-v4',1,'2027-08-30','August') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-w4'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPW1')), fx.disp(fx.u('course-SUPW1'));
\echo == M3. fee withdrawn, another fee live, the SAME withdrawn page read again
select fx.fee('SUP','w1','W2','wf-v1','20000') \g /dev/null
select security.d74_fee_batch_v1(:P,fx.u('job-w1'),fx.yr(),40)->>'written';
select security.d74_receipt_withdraw_v1(array(select receipt_id from pipeline.d74_row_dispositions where course_id=fx.u('course-SUPW2') and receipt_id is not null),'wrong audience, fixture','fixture')->>'withdrawn';
insert into catalogue.course_fees(course_id,fee_year,audience,fee_type,amount,currency_code,basis,source_id,source_fee_key,status,evidence_id) values (fx.u('course-SUPW2'),fx.yr(),'international','provider_current_tuition',39000,'AUD','annual',fx.u('source-SUP'),'other-writer','active',fx.page('SUP','wf-other'));
select fx.fees(fx.u('course-SUPW2'));
insert into pipeline.d74_proved_candidates(evidence_id,route,reader_version,stored_by_job,provider_id,field,reporting_year,evidence_sha256,portable,value,quote,checks,year_source,reader_build)
 select evidence_id,route,'w5',fx.u('job-w5'),provider_id,field,reporting_year,evidence_sha256,portable,value,quote,checks,year_source,reader_build from pipeline.d74_proved_candidates where id=(select max(id) from fx.binding where kind='c');
insert into fx.binding select (select max(id) from pipeline.d74_proved_candidates),'c',fx.u('course-SUPW2');
select security.d74_fee_batch_v1(:P,fx.u('job-w5'),fx.yr(),40)->>'written', fx.fees(fx.u('course-SUPW2')), fx.disp(fx.u('course-SUPW2'));
\echo == J. an OLDER stored page re-read after a newer page set the value (intake, fee)
select fx.intake('SUP','w6','J1','j-new',1,'2027-03-08','March'), fx.fee('SUP','w6','J1','j-new','42000') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-w6'),fx.yr(),40)->>'written', security.d74_fee_batch_v1(:P,fx.u('job-w6'),fx.yr(),40)->>'written';
select fx.intake('SUP','w7','J1','j-old',1,'2027-03-01','March'), fx.fee('SUP','w7','J1','j-old','40000') \g /dev/null
update pipeline.evidence_artifacts set captured_at=now()-interval '20 days' where id=fx.u('page-SUPj-old');
select security.d74_intake_batch_v1(:P,fx.u('job-w7'),fx.yr(),40)->>'written', security.d74_fee_batch_v1(:P,fx.u('job-w7'),fx.yr(),40)->>'written';
select fx.live(fx.u('course-SUPJ1')), fx.fees(fx.u('course-SUPJ1')), fx.disp(fx.u('course-SUPJ1'));
