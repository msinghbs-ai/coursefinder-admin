-- PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql
-- Project: fxcwkweaxjtknorudmwp ONLY (never coursefinder-demo).
-- Prepared by COORD-S1, 21 Dec 2026 03:30 AEDT, for the Platform Admin to run in the SQL editor.
-- Revised by COORD-S1, 21 Dec 2026 04:30 AEDT, for PC-20261221-0416-R92: guard 2 now binds each row
-- to its exact fill event and the values that event wrote; the course-wide intakes hold is off unless
-- you switch it on (v_hold_courses); Zoho v3 is read back by S3-UniAdmit after commit.
-- Revised by COORD-S1, 21 Dec 2026 05:28 AEDT, for PC-20261221-0516-R93: the guards now run under a
-- fence. The file first locks the 23 rows in pipeline.course_intake_dates and then in
-- catalogue.course_intakes (the order the governed withdrawal uses), so a concurrent fill waits until
-- commit and cannot slip in between guard 2 and the withdrawal. pipeline.manual_locks holds only the
-- field kinds 'intakes' and 'fees' (live read 05:27), so guard 3 covers every lock that applies.
-- Revised by S2-COORD, 21 Dec 2026 09:55 AEDT: the Platform Admin's 09:48 run stopped at the read-back
-- (column pr.name does not exist; catalogue.providers has canonical_name). The transaction rolled back:
-- live read 09:50 shows all 23 rows active, each row's last event still its listed fill, no control event,
-- no lock. Only the read-back column changed. Every other table, column, the withdraw function
-- (definition md5 ab124ac766f291520b12155ff0b0df55) and the ON CONFLICT key were checked against the live
-- schema at 09:52, and the corrected read-back ran read-only at 09:53.
--
-- What it does
--   Withdraws the 23 intake values that the intake fill pass wrote without the identity and
--   audience checks (release 87 item 2, P0; flagged by S3-UniAdmit UA-4, 20 Dec 2026):
--   Curtin 1, Flinders 5, Southern Cross 8, Deakin 9.
--   It is the same governed withdrawal as Admin > intake date withdraw
--   (public.admin_intake_date_withdraw_v1). That screen function needs a signed-in session, so
--   here it is run step for step with you named as the actor:
--     1. security.intake_date_withdraw_v1 for each intake: clears only the year, start date and
--        deadline the intake-dates process admitted, keeps the row, logs a 'withdrawn' event and
--        refreshes the course on both consumers;
--     2. ONLY IF you set v_hold_courses := true below: locks each affected course's intakes
--        (manual lock, mode 'value'). It is off by default: the lock covers every intake of the
--        course, not just these rows, and since release 90 (s2100, live 21 Dec 04:00) the intake
--        fill path refuses these dates on its own (identity, audience and year checks);
--     3. records one admin control event with the reason and every result.
--   Nothing is deleted. One transaction: if any intake is not withdrawn, everything rolls back.
--
-- Guards (the file stops and changes nothing when any fails)
--   - exactly these 23 intake rows exist;
--   - each row's latest event is exactly the fill event listed beside it (20 Dec 23:47-23:57), and
--     the row still holds the year, start date and deadline that event wrote (no later change);
--   - none of their courses has a manual intakes lock yet;
--   - every withdrawal returns withdrawn = true.
--
-- Undo: (if you switched the hold on) lift the lock on the course (Admin > manual locks); re-run Admit now intakes for the
-- course; since release 90 the reader re-admits the value only if the course's own page
-- proves it.

begin;

create temp table _wd(intake_id uuid primary key, fill_event_id bigint not null) on commit drop;
insert into _wd values
  -- Curtin (1)
  ('ba3f11e0-396c-40c1-8d40-dff567ba181c', 88055),
  -- Flinders (5)
  ('22d59583-5e2a-4948-8fad-cdb9b9f85fcb', 88356), ('84a1ff3f-4c05-4622-baea-948a58c3a9a5', 88474),
  ('f20ffbdf-61d4-4778-b4e7-426dff3a5d17', 88495), ('4fcdcb83-8285-4253-a84c-f4e727eb1b7b', 88567),
  ('22879df7-ca5d-4d23-a97c-91256e2ca060', 88709),
  -- Southern Cross (8)
  ('ff7da9a5-3f31-4eab-887e-c08df7a0ce67', 88914), ('1f580c94-a5fe-4d70-879a-5bf9bab87d1e', 88924),
  ('7d7b6383-952c-4047-87da-5eee51e4a514', 88925), ('1eb49198-9f60-454c-98d3-68d0ce6e5eba', 88938),
  ('91895187-8ae4-4953-a078-64a8f3d9ee05', 88939), ('3a1fc0b3-54f2-4b98-bdfe-ff2e6c925778', 88963),
  ('9bc4233b-3794-4265-866d-ecfaddf36765', 88976), ('83e3370a-25b3-4f6d-9fd6-d6ec0fc5226a', 89009),
  -- Deakin (9)
  ('00788766-ee37-4978-a099-6883a624e4e5', 89010), ('2f4a1238-aa32-4e58-b56e-dc2fb825bf17', 89011),
  ('de4b57fa-b3f8-4488-94ab-51f58c2a30f9', 89012), ('811f0cf7-5110-4d7a-ae00-2351b146c77d', 89057),
  ('e543345d-3904-4127-99e8-916771112267', 89058), ('fe667bab-94b6-468a-b8f5-0e2af9e275a0', 89059),
  ('2179fd74-9466-4fcc-af7f-d57e0f1c4f40', 89064), ('4a0c171e-0044-442f-84d1-d5c15d09ef2d', 89065),
  ('61a2ac4b-564b-4fb6-bba0-583482288508', 89066);

create temp table _wd_result(r jsonb) on commit drop;

do $$
declare
  v_actor  constant uuid := '63ba56cb-48d4-4169-98c2-7c4d1f72925b';  -- Platform Admin (msingh.bs+supabase)
  v_reason constant text := 'P0 release 87 item 2: intake fill pass wrote these dates without the identity and audience checks; not proved from the course''s own page (S3-UniAdmit UA-4, 20 Dec 2026). Governed withdrawal by the Platform Admin, 21 Dec 2026.';
  v_hold_courses constant boolean := false;  -- set to true only if you also want every intake of these courses held by hand
  v_n int; v_bad int; x uuid; r jsonb; v jsonb := '[]'::jsonb;
begin
  -- guard 1: exactly the 23 rows
  select count(*) into v_n from _wd w join catalogue.course_intakes i on i.id = w.intake_id;
  if v_n <> 23 then raise exception 'STOP: expected 23 intake rows, found %', v_n; end if;

  -- fence (revision 05:28): take the writer's own row locks first, in the same order as
  -- security.intake_date_withdraw_v1 (pipeline.course_intake_dates, then catalogue.course_intakes),
  -- so no fill can land between the guards below and the withdrawal. The locks are held until commit.
  perform 1 from pipeline.course_intake_dates d where d.intake_id in (select intake_id from _wd) order by d.intake_id for update;
  perform 1 from catalogue.course_intakes i where i.id in (select intake_id from _wd) order by i.id for update;

  -- guard 2 (checked under the fence): each row's latest event is its own listed fill event, and the row still holds what that event wrote
  select count(*) into v_bad from _wd w join catalogue.course_intakes i on i.id = w.intake_id
   where not exists (select 1 from pipeline.course_intake_date_events e
                      where e.id = w.fill_event_id and e.intake_id = w.intake_id and e.outcome = 'filled'
                        and e.id = (select max(e2.id) from pipeline.course_intake_date_events e2 where e2.intake_id = w.intake_id)
                        and (e.after_value->>'year')::int is not distinct from i.intake_year
                        and (e.after_value->>'start_date')::date is not distinct from i.start_date
                        and (e.after_value->>'application_deadline')::date is not distinct from i.application_deadline);
  if v_bad > 0 then raise exception 'STOP: % rows are no longer exactly the listed fill (a later event or a changed value)', v_bad; end if;

  -- guard 3: no manual intakes lock yet on their courses (existing locks are never touched)
  select count(*) into v_bad from _wd w join catalogue.course_intakes i on i.id = w.intake_id
   where exists (select 1 from pipeline.manual_locks k
                  where k.entity = 'course' and k.entity_id = i.course_id and k.field in ('intakes', 'intake'));
  if v_bad > 0 then raise exception 'STOP: % rows belong to a course whose intakes are already locked by hand', v_bad; end if;

  -- step 1: withdraw each value (no per-row hold; the hold is placed once per course below)
  for x in select intake_id from _wd order by intake_id loop
    r := security.intake_date_withdraw_v1(x, v_reason, v_actor::text, false);
    v := v || r;
    insert into _wd_result values (r);
  end loop;

  select count(*) into v_bad from jsonb_array_elements(v) e where not coalesce((e->>'withdrawn')::boolean, false);
  if v_bad > 0 then raise exception 'STOP: % of 23 not withdrawn: %', v_bad,
    (select jsonb_agg(e) from jsonb_array_elements(v) e where not coalesce((e->>'withdrawn')::boolean, false)); end if;

  -- step 2 (only when v_hold_courses): hold each affected course's intakes
  if v_hold_courses then
    insert into pipeline.manual_locks(entity, entity_id, field, mode, set_by, set_at)
    select distinct 'course', (e->>'course_id')::uuid, 'intakes', 'value', v_actor, now()
      from jsonb_array_elements(v) e
    on conflict (entity, entity_id, field) do nothing;
  end if;

  -- step 3: the admin control record
  insert into pipeline.admin_control_events(area, action, target, detail, actor)
  values ('intake_dates', 'withdraw', 'catalogue.course_intakes',
          jsonb_build_object('reason', v_reason, 'paste', 'PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql', 'revision', '2026-12-21 05:28', 'held_courses', v_hold_courses, 'results', v), v_actor);

  raise notice 'withdrawn 23 of 23; courses held: %', case when v_hold_courses then (select count(distinct e->>'course_id') from jsonb_array_elements(v) e) else 0 end;
end $$;

-- read-back (inside the transaction): every row cleared, the event recorded, and the website copy matches.
-- Zoho v3 is read back after commit by S3-UniAdmit with its normal consumer check (COORD-S1 UA-10).
select pr.canonical_name as university, w.intake_id, i.intake_year, i.start_date, i.application_deadline,
       (r.r->>'website_verified')::boolean as website_verified,
       (select e.outcome from pipeline.course_intake_date_events e where e.intake_id = w.intake_id order by e.id desc limit 1) as last_event,
       exists (select 1 from pipeline.manual_locks k where k.entity = 'course' and k.entity_id = i.course_id and k.field = 'intakes') as held
  from _wd w
  join catalogue.course_intakes i on i.id = w.intake_id
  join catalogue.courses c on c.id = i.course_id
  join catalogue.providers pr on pr.id = c.provider_id
  left join _wd_result r on (r.r->>'intake_id')::uuid = w.intake_id
 order by 1, 2;

commit;
