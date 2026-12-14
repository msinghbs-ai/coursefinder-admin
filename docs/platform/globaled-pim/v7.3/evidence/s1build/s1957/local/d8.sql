-- D8 existing-year fee change goes to Layer 4 (item 8): 110955M holds a 2027 fee; its held amount is set to A$39,000 locally while the
-- stored page proves A$37,500. The proof (key 6888) is offered; the review is decided through the real Layer 4 decision route.
set session_replication_role = replica;
update catalogue.course_fees set amount = 39000 where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027 and status = 'active';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
set session_replication_role = origin;
insert into auth.users (id) values ('00000000-0000-0000-0000-0000000000aa') on conflict do nothing;
insert into security.user_roles (user_id, role_code, granted_at) values ('00000000-0000-0000-0000-0000000000aa', 'platform_admin', now()) on conflict do nothing;
select 'tick', left(security.admit_ready_tick_v1()::text, 160);
select 'key', id, state, reason, settled_by, settle_detail::text from pipeline.admit_ready_items where id = 6888;
select 'held_fee_unchanged', amount, status from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
select 'layer4', id, field_code, status, before_value->>'amount', proposed_value::text, escalation_reason from pipeline.layer4_review_items where entity_id = (select id from catalogue.courses where course_code = '110955M') and created_at > now() - interval '1 hour';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null where id = 6888;
select 'tick_repeat', left(security.admit_ready_tick_v1()::text, 80);
select 'layer4_items_after_repeat', count(*) from pipeline.layer4_review_items where entity_id = (select id from catalogue.courses where course_code = '110955M') and created_at > now() - interval '1 hour';
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000aa', false);
select 'decide', :'action', left(security.layer4_review_decide_impl((select id from pipeline.layer4_review_items where entity_id = (select id from catalogue.courses where course_code = '110955M') and created_at > now() - interval '1 hour' limit 1), :'action', 'local demonstration decision', null)::text, 300);
select 'item_after', status from pipeline.layer4_review_items where entity_id = (select id from catalogue.courses where course_code = '110955M') and created_at > now() - interval '1 hour';
select 'fees_after_decision', amount, status, left(coalesce(source_fee_key, '-'), 50) from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027 order by status;
