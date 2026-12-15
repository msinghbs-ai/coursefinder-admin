\set ON_ERROR_STOP 1
-- disposable local copy only (canon_s1960)
insert into auth.users(id, email) values ('11111111-1111-1111-1111-111111111111','s1960-test@local.invalid');
insert into security.user_roles(user_id, role_code) select '11111111-1111-1111-1111-111111111111', code from security.roles where coalesce(access_rank,rank)>=6 and status='active' order by coalesce(access_rank,rank) limit 1;
insert into pipeline.layer1_run_queue(id, source_id, country_code, mode, idempotency_key, status)
values ('aaaaaaaa-0000-0000-0000-000000000001','993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf','AU','apply','t-old','completed'),
       ('aaaaaaaa-0000-0000-0000-000000000002','993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf','AU','apply','t-new','completed');
create temp table k as select upper(cr.registration_code) code from catalogue.course_registrations cr join catalogue.courses c on c.id=cr.course_id
  where lower(cr.scheme)='cricos' and c.lifecycle_status='active' order by cr.registration_code limit 120;
insert into pipeline.layer1_run_plans(run_id, source_id, register_total, new_count, changed_count, unchanged_count, departed_count, items, departed_keys, created_at, departures_status, departures_result)
select 'aaaaaaaa-0000-0000-0000-000000000001'::uuid,'993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf'::uuid,1000,0,0,0,60,'[]'::jsonb,(select array_agg(code) from (select code from k limit 60) x), now()-interval '28 days','held','{"status":"held"}'::jsonb
union all
select 'aaaaaaaa-0000-0000-0000-000000000002'::uuid,'993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf'::uuid,1000,0,0,0,120,'[]'::jsonb,(select array_agg(code) from k), now(),'held','{"status":"held"}'::jsonb;
select 'eligible', count(distinct c.id) from catalogue.course_registrations cr join catalogue.courses c on c.id=cr.course_id where lower(cr.scheme)='cricos' and upper(cr.registration_code) in (select code from k) and c.lifecycle_status='active';

-- T1 no session
do $t$ begin perform security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000002','test reason'); raise exception 'T1 FAIL'; exception when insufficient_privilege then raise notice 'T1 PASS no session refused: %', sqlerrm; end $t$;
select set_config('request.jwt.claim.sub','11111111-1111-1111-1111-111111111111', false);
-- T2 short reason
do $t$ begin perform security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000002','abc'); raise exception 'T2 FAIL'; exception when invalid_parameter_value then raise notice 'T2 PASS short reason refused'; end $t$;
-- T3 older held plan (the 17 Nov case) refused
do $t$ begin perform security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000001','approve old plan'); raise exception 'T3 FAIL'; exception when object_not_in_prerequisite_state then raise notice 'T3 PASS older plan refused: %', sqlerrm; end $t$;
-- T4 approve newest: returns at once
select 'T4', clock_timestamp(), security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000002','Retire departed courses, register 1 Dec') ->> 'status';
select 'T4 plan', departures_status from pipeline.layer1_run_plans where run_id='aaaaaaaa-0000-0000-0000-000000000002';
select 'T4 queue', result->'departures'->>'status' from pipeline.layer1_run_queue where id='aaaaaaaa-0000-0000-0000-000000000002';
select 'T4 inactive yet', count(*) from pipeline.layer1_course_retirements where run_id='aaaaaaaa-0000-0000-0000-000000000002';
-- T5 double approval refused
do $t$ begin perform security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000002','again please'); raise exception 'T5 FAIL'; exception when object_not_in_prerequisite_state then raise notice 'T5 PASS re-entry refused: %', sqlerrm; end $t$;
select set_config('request.jwt.claim.sub','', false);
-- T6 tick 1: processing, nothing retired
select 'T6', security.layer1_departures_worker_v1()->>'status';
select 'T6 plan', departures_status from pipeline.layer1_run_plans where run_id='aaaaaaaa-0000-0000-0000-000000000002';
-- T7 same minute: not executed yet
select 'T7', security.layer1_departures_worker_v1()->>'status';
update pipeline.layer1_departure_approvals set started_at = now()-interval '2 minutes';
-- T8 tick 2: applied
select 'T8', w->>'status', w->'result'->>'retired', w->>'ms' from (select security.layer1_departures_worker_v1() w) x;
select 'T8 plan', departures_status, departures_result->>'retired' from pipeline.layer1_run_plans where run_id='aaaaaaaa-0000-0000-0000-000000000002';
select 'T8 approval', status, attempts from pipeline.layer1_departure_approvals;
select 'T8 retirements', count(*) from pipeline.layer1_course_retirements where run_id='aaaaaaaa-0000-0000-0000-000000000002';
select 'T8 old plan untouched', departures_status from pipeline.layer1_run_plans where run_id='aaaaaaaa-0000-0000-0000-000000000001';
-- T9 idle and idempotent
select 'T9', security.layer1_departures_worker_v1()->>'status';
select 'T9 finish again', security.layer1_plan_finish_v1('aaaaaaaa-0000-0000-0000-000000000002', true, null)->>'retired';
select 'T9 retirements', count(*) from pipeline.layer1_course_retirements where run_id='aaaaaaaa-0000-0000-0000-000000000002';
select 'events', string_agg(action, ',' order by id) from pipeline.admin_control_events where target like 'aaaaaaaa%';

-- failure path: a newer plan, approved, cancelled by a very short time-out during the apply
insert into pipeline.layer1_run_queue(id, source_id, country_code, mode, idempotency_key, status) values ('aaaaaaaa-0000-0000-0000-000000000003','993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf','AU','apply','t-3','completed');
insert into pipeline.layer1_run_plans(run_id, source_id, register_total, new_count, changed_count, unchanged_count, departed_count, items, departed_keys, created_at, departures_status, departures_result)
select 'aaaaaaaa-0000-0000-0000-000000000003'::uuid,'993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf'::uuid,1000,0,0,0,200,'[]'::jsonb,
  (select array_agg(upper(cr.registration_code)) from catalogue.course_registrations cr join catalogue.courses c on c.id=cr.course_id where lower(cr.scheme)='cricos' and c.lifecycle_status='active'), now()+interval '1 second','held','{"status":"held"}'::jsonb;
select set_config('request.jwt.claim.sub','11111111-1111-1111-1111-111111111111', false);
select 'F1', security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000003','Retire departed courses test 3')->>'status';
select set_config('request.jwt.claim.sub','', false);
select 'F2', security.layer1_departures_worker_v1()->>'status';
update pipeline.layer1_departure_approvals set started_at = now()-interval '2 minutes' where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select 'F3 active before', count(*) from catalogue.courses where lifecycle_status='active';
set statement_timeout = '20ms';
select 'F3', w->>'status', w->>'error' from (select security.layer1_departures_worker_v1() w) x;
reset statement_timeout;
select 'F3 active after (unchanged)', count(*) from catalogue.courses where lifecycle_status='active';
select 'F3 plan', departures_status from pipeline.layer1_run_plans where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select 'F3 approval', status, attempts, left(last_error,60) from pipeline.layer1_departure_approvals where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select 'F3 retirements', count(*) from pipeline.layer1_course_retirements where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select 'F3 queue', result->'departures'->>'status' from pipeline.layer1_run_queue where id='aaaaaaaa-0000-0000-0000-000000000003';
select set_config('request.jwt.claim.sub','11111111-1111-1111-1111-111111111111', false);
select 'F4 re-approve after failure', security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000003','Retry after the failed apply')->>'status';
select set_config('request.jwt.claim.sub','', false);
select 'F4 approval', status, attempts, last_error is null from pipeline.layer1_departure_approvals where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select 'events', string_agg(action, ',' order by id) from pipeline.admin_control_events where target like 'aaaaaaaa%';

-- target-set and newer-plan checks at apply time
select set_config('request.jwt.claim.sub','11111111-1111-1111-1111-111111111111', false);
select set_config('request.jwt.claim.sub','', false);
select 'G1 claim', security.layer1_departures_worker_v1()->>'status';
update pipeline.layer1_departure_approvals set started_at = now()-interval '2 minutes' where run_id='aaaaaaaa-0000-0000-0000-000000000003';
update catalogue.courses set lifecycle_status='inactive' where id = (select (security.layer1_departure_targets_v1('aaaaaaaa-0000-0000-0000-000000000003'))[1]);
select 'G1 apply after a course changed', w->>'status', left(w->>'error',60) from (select security.layer1_departures_worker_v1() w) x;
select 'G1 retirements', count(*) from pipeline.layer1_course_retirements where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select set_config('request.jwt.claim.sub','11111111-1111-1111-1111-111111111111', false);
select 'G2 approve again', security.admin_layer1_approve_departures_v1('aaaaaaaa-0000-0000-0000-000000000003','Approve for superseded test')->>'status';
select set_config('request.jwt.claim.sub','', false);
select 'G2 claim', security.layer1_departures_worker_v1()->>'status';
update pipeline.layer1_departure_approvals set started_at = now()-interval '2 minutes' where run_id='aaaaaaaa-0000-0000-0000-000000000003';
insert into pipeline.layer1_run_queue(id, source_id, country_code, mode, idempotency_key, status) values ('aaaaaaaa-0000-0000-0000-000000000004','993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf','AU','apply','t-4','completed');
insert into pipeline.layer1_run_plans(run_id, source_id, register_total, new_count, changed_count, unchanged_count, departed_count, items, departed_keys, created_at, departures_status, departures_result)
values ('aaaaaaaa-0000-0000-0000-000000000004'::uuid,'993dd3b0-cfb7-4bf7-ae8d-5d27d3be50bf'::uuid,1000,0,0,0,0,'[]'::jsonb,'{}'::text[], now()+interval '5 seconds','applied','{"status":"applied"}'::jsonb);
select 'G2 apply after a newer plan', w->>'status', left(w->>'error',60) from (select security.layer1_departures_worker_v1() w) x;
select 'G2 retirements', count(*) from pipeline.layer1_course_retirements where run_id='aaaaaaaa-0000-0000-0000-000000000003';
select 'G2 plan', departures_status from pipeline.layer1_run_plans where run_id='aaaaaaaa-0000-0000-0000-000000000003';
