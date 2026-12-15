\set ON_ERROR_STOP 1
select fx.provider('SUP','supersede_if_differs') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job('SUP','s1'), fx.job('SUP','s2'), fx.job('SUP','s3'), fx.job('SUP','s4') \g /dev/null
\echo == B. one date changes A->B, then the page returns to A (three jobs, three captures)
select fx.course('SUP','B1') \g /dev/null
select fx.intake('SUP','s1','B1','b-v1',1,'2027-03-01','Semester 1') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-s1'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPB1'));
select fx.intake('SUP','s2','B1','b-v2',1,'2027-03-08','Semester 1') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-s2'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPB1'));
select fx.intake('SUP','s3','B1','b-v3',1,'2027-03-01','Semester 1') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-s3'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPB1')), fx.disp(fx.u('course-SUPB1'));
\echo == C. page prints two dates in one month under one label; one of them is live
select fx.course('SUP','C1'), fx.job('SUP','c1'), fx.job('SUP','c2'), fx.job('SUP','c3'), fx.job('SUP','c4') \g /dev/null
select fx.intake('SUP','c1','C1','c-v1',1,'2027-03-01','March') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-c1'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPC1'));
select fx.intake('SUP','c2','C1','c-v2',1,'2027-03-01','March'), fx.intake('SUP','c2','C1','c-v2',2,'2027-03-22','March') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-c2'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPC1'));
select fx.intake('SUP','c3','C1','c-v3',1,'2027-03-01','March'), fx.intake('SUP','c3','C1','c-v3',2,'2027-03-22','March') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-c3'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPC1')), fx.disp(fx.u('course-SUPC1'));
\echo == D. first fill with two dates in one month under one label
select fx.course('SUP','D1') \g /dev/null
select fx.intake('SUP','c4','D1','d-v1',1,'2027-03-01','March'), fx.intake('SUP','c4','D1','d-v1',2,'2027-03-22','March') \g /dev/null
select security.d74_intake_batch_v1(:P,fx.u('job-c4'),fx.yr(),40)->>'written', fx.live(fx.u('course-SUPD1')), fx.disp(fx.u('course-SUPD1'));
