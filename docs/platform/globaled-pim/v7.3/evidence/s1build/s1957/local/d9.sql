-- D9 diagnostic reconciliation: every offer trace's items equal the keys whose queue transitions name that run; the diagnosis reads each key
\i d3.sql
insert into auth.users (id) values ('00000000-0000-0000-0000-0000000000aa') on conflict do nothing;
insert into security.user_roles (user_id, role_code, granted_at) values ('00000000-0000-0000-0000-0000000000aa', 'platform_admin', now()) on conflict do nothing;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000aa', false);
select 'offer', t.run_id, t.field, t.detail->'items', (select jsonb_agg(distinct e.item_id order by e.item_id) from pipeline.admission_trace_events e where e.run_id = t.run_id and e.state = 'claimed'
         and e.item_id in (select i.id from pipeline.admit_ready_items i where i.job_id = t.job_id and i.field = t.field)) claimed_events,
       t.detail->'settled' from pipeline.admit_stage_trace t where t.kind = 'offer' order by t.id;
select 'mismatches', count(*) from pipeline.admit_stage_trace t where t.kind = 'offer'
   and t.detail->'items' is distinct from (select coalesce(jsonb_agg(distinct e.item_id order by e.item_id), '[]'::jsonb) from pipeline.admission_trace_events e where e.run_id = t.run_id and e.state = 'claimed'
         and e.item_id in (select i.id from pipeline.admit_ready_items i where i.job_id = t.job_id and i.field = t.field));
select 'diagnose', k, security.admission_item_diagnose_v1(k)->>'first_failed', security.admission_item_diagnose_v1(k)#>>'{key,state}' from unnest(array[6888, 21807, 21808]) k;
