-- VERIFY-CURTIN-P0-INTAKE-RECOVERY.sql: read-only post-execution verification of PASTE-CURTIN-P0-INTAKE-RECOVERY.sql (S1-Build, 15 Dec 2026).
-- The governed withdrawal handles each row in its own sub-transaction, so scope is proven by exact id checksums and the whole-provider fingerprint, not by xmin.
-- Run by S1-Build or COORD-S1 straight after the Platform Admin's execution. It changes nothing. Every check returns pass = true.
-- :pre_md5 is the Curtin intake (id:status) fingerprint taken before execution (15 Dec 11:23 AEDT live: 5df457be9b50ea63a5a1d79357e21021).
with ev as (
  select e.id, e.action, e.target
    from pipeline.admin_control_events e
   where e.action in ('d74_receipt_withdraw', 'd74_supersede_restore') and e.detail->>'actor' = 'Platform Admin (PASTE-CURTIN-P0-INTAKE-RECOVERY)'),
cur as (select i.id, i.status, i.intake_year from catalogue.course_intakes i join catalogue.courses c on c.id = i.course_id
         where c.provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd'),
checks(k, val, expect) as (values
  ('V01 restored rows are exactly the reviewed restore set (id md5)',
     (select md5(string_agg(target, ',' order by target)) from ev where action = 'd74_supersede_restore'), '08788077ec3c46f70d07e7023e254eb3'),
  ('V02 withdrawal events', (select count(*) from ev where action = 'd74_receipt_withdraw')::text, '485'),
  ('V03 restore events', (select count(*) from ev where action = 'd74_supersede_restore')::text, '104'),
  ('V04 audit events in total, one per row', (select count(distinct target) from ev)::text, '589'),
  ('V05 withdrawn rows are exactly the reviewed manifest (id md5)',
     (select md5(string_agg(target, ',' order by target)) from ev where action = 'd74_receipt_withdraw'), '455f064f2b0fb7ebe3815f9a9e083a0e'),
  ('V06 manifest rows now withdrawn', (select count(*) from cur where status = 'withdrawn' and id::text in (select target from ev where action = 'd74_receipt_withdraw'))::text, '485'),
  ('V07 restored rows now active', (select count(*) from cur where status = 'active' and id::text in (select target from ev where action = 'd74_supersede_restore'))::text, '104'),
  ('V08 Curtin active 2027 intakes', (select count(*) from cur where status = 'active' and intake_year = 2027)::text, '250'),
  ('V13 no Curtin row outside the paste changed: reversing the paste reproduces the pre-execution fingerprint',
     (select md5(string_agg(id::text || ':' || case when id::text in (select target from ev where action = 'd74_receipt_withdraw') then 'active'
                                                       when id::text in (select target from ev where action = 'd74_supersede_restore') then 'inactive'
                                                       else status end, ',' order by id::text)) from cur), :'pre_md5'),
  ('V14 Curtin still paused', (select paused::text from pipeline.engine_provider_controls where provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd'), 'true'),
  ('V15 no Curtin D74 write after the paste', (select count(*) from pipeline.admin_control_events e where e.action = 'pilot_write_v1'
       and e.detail->>'provider_id' = '982fb12f-41ed-4358-9d1b-d7422b3089dd' and e.id > (select max(id) from ev))::text, '0'),
  ('V16 search heads advanced for every affected course', (select count(*) from (select distinct i.course_id from catalogue.course_intakes i where i.id::text in (select target from ev)) a
       where exists (select 1 from pipeline.refresh_heads h where h.course_id = a.course_id and h.scope_key = 'intakes'
                       and h.updated_at >= (select min(e.created_at) from pipeline.admin_control_events e where e.id in (select id from ev))))::text,
     (select count(distinct i.course_id)::text from catalogue.course_intakes i where i.id::text in (select target from ev))))
select k check_, val actual, expect expected, val = expect pass from checks order by k;
