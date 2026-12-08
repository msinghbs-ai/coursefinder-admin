-- PASTE-20261208-feedback-campus-unlink.sql
-- Platform Admin paste file (COORD-20261208-475; FB-FIX-B-1634 / FB-FIX-B-1653; Platform Admin approval of COORD-467 about 15:30 on 8 Dec 2026).
-- Prepared by S2-Dev-B, 8 Dec 2026. Run once, on the Pilot project fxcwkweaxjtknorudmwp, in one go.
--
-- What it does: removes 9 course-to-campus links that the universities' own pages say are not offered. A link has no state column
-- (catalogue.course_campuses), so removing it is a row delete; this is why it comes as a paste file and not through the governed route.
--   UNE 008620G (0d22c849-b599-4f04-a9bc-278cbc123eb4): off 28 George Street, Parramatta; Church Street, Parramatta campus; Level 4, 100 George Street,
--     Parramatta campus. Keeps University of New England (Armidale). Evidence 552e1669 ("Armidale Campus Offered ... Sydney Campus Not Offered"). FB-10A.C06-02.
--   UNE 113710H (12bd63f1-0989-4509-9c2c-30fc2991ae37): off 28 George Street, Parramatta; Level 4, 100 George Street, Parramatta campus. Keeps Armidale.
--     Evidence 43f9c695. FB-10A.C12-02.
--   UNE 047297A (9aaf6e1a-06f6-4110-9655-b9be1c17ca78): off the same three Parramatta campuses as 008620G. Keeps Armidale. Evidence be5d1333. FB-10A.C14-02.
--   VU 042907J (dd03b008-4c49-43e1-b905-c9cf752d2ed1): off Victoria University Footscray Nicholson. Keeps City Campus (City Tower).
--     Evidence eb6b3bd2 ("CRICOS: 042907J ... Location City Campus"). FB-10D.C13-01.
--
-- Safety:
--   * It stops unless exactly these 9 rows exist, and unless every course keeps at least one campus.
--   * Each row is copied into backup table pipeline.paste_20261208_campus_unlink_backup first, so the undo at the bottom puts them back.
--   * A before and after count is printed.

begin;

create table if not exists pipeline.paste_20261208_campus_unlink_backup (
  course_id uuid not null, campus_id uuid not null, delivery_mode text not null, is_primary boolean not null, source_id uuid, evidence_id uuid,
  backed_up_at timestamptz not null default now(), note text
);
comment on table pipeline.paste_20261208_campus_unlink_backup is 'Backup of the 9 catalogue.course_campuses rows removed by PASTE-20261208-feedback-campus-unlink.sql (COORD-20261208-475); used by its undo.';

create temp table paste_campus_unlink(course_id uuid, campus_id uuid, note text) on commit drop;
insert into paste_campus_unlink values
  ('0d22c849-b599-4f04-a9bc-278cbc123eb4', '0ff3cc6c-5acb-41fd-8431-765ec46a5076', 'UNE 008620G off 28 George Street, Parramatta (ev 552e1669, FB-10A.C06-02)'),
  ('0d22c849-b599-4f04-a9bc-278cbc123eb4', 'f8907daa-1da4-404c-aa1a-8d3af53478cb', 'UNE 008620G off Church Street, Parramatta campus (ev 552e1669, FB-10A.C06-02)'),
  ('0d22c849-b599-4f04-a9bc-278cbc123eb4', 'e65c450c-64bc-4e30-9dd1-12658f2b0ca9', 'UNE 008620G off Level 4, 100 George Street, Parramatta campus (ev 552e1669, FB-10A.C06-02)'),
  ('12bd63f1-0989-4509-9c2c-30fc2991ae37', '0ff3cc6c-5acb-41fd-8431-765ec46a5076', 'UNE 113710H off 28 George Street, Parramatta (ev 43f9c695, FB-10A.C12-02)'),
  ('12bd63f1-0989-4509-9c2c-30fc2991ae37', 'e65c450c-64bc-4e30-9dd1-12658f2b0ca9', 'UNE 113710H off Level 4, 100 George Street, Parramatta campus (ev 43f9c695, FB-10A.C12-02)'),
  ('9aaf6e1a-06f6-4110-9655-b9be1c17ca78', '0ff3cc6c-5acb-41fd-8431-765ec46a5076', 'UNE 047297A off 28 George Street, Parramatta (ev be5d1333, FB-10A.C14-02)'),
  ('9aaf6e1a-06f6-4110-9655-b9be1c17ca78', 'f8907daa-1da4-404c-aa1a-8d3af53478cb', 'UNE 047297A off Church Street, Parramatta campus (ev be5d1333, FB-10A.C14-02)'),
  ('9aaf6e1a-06f6-4110-9655-b9be1c17ca78', 'e65c450c-64bc-4e30-9dd1-12658f2b0ca9', 'UNE 047297A off Level 4, 100 George Street, Parramatta campus (ev be5d1333, FB-10A.C14-02)'),
  ('dd03b008-4c49-43e1-b905-c9cf752d2ed1', 'f6171ed7-22b2-4d3c-a68f-b2b9fb9f5806', 'VU 042907J off Victoria University Footscray Nicholson (ev eb6b3bd2, FB-10D.C13-01)');

do $guard$
declare v_found integer; v_left integer;
begin
  select count(*) into v_found from catalogue.course_campuses cc join paste_campus_unlink p on p.course_id = cc.course_id and p.campus_id = cc.campus_id;
  if v_found <> 9 then raise exception 'STOP: expected exactly 9 course_campuses rows, found %', v_found; end if;
  select count(*) into v_left from (select distinct p.course_id from paste_campus_unlink p) c
   where not exists (select 1 from catalogue.course_campuses cc where cc.course_id = c.course_id
                      and not exists (select 1 from paste_campus_unlink p2 where p2.course_id = cc.course_id and p2.campus_id = cc.campus_id));
  if v_left <> 0 then raise exception 'STOP: % course(s) would be left with no campus', v_left; end if;
  raise notice 'BEFORE: % rows on the 4 courses', (select count(*) from catalogue.course_campuses where course_id in (select distinct course_id from paste_campus_unlink));
end $guard$;

insert into pipeline.paste_20261208_campus_unlink_backup (course_id, campus_id, delivery_mode, is_primary, source_id, evidence_id, note)
select cc.course_id, cc.campus_id, cc.delivery_mode, cc.is_primary, cc.source_id, cc.evidence_id, p.note
  from catalogue.course_campuses cc join paste_campus_unlink p on p.course_id = cc.course_id and p.campus_id = cc.campus_id;

delete from catalogue.course_campuses cc using paste_campus_unlink p where p.course_id = cc.course_id and p.campus_id = cc.campus_id;

insert into pipeline.admin_control_events(area, action, target, detail, actor)
select 'course_facts', 'campus_unlink_paste', p.course_id::text,
       jsonb_build_object('campus_id', p.campus_id, 'note', p.note, 'paste', 'PASTE-20261208-feedback-campus-unlink.sql', 'decision', 'COORD-20261208-475 (Platform Admin)',
                          'reverse', 'insert back from pipeline.paste_20261208_campus_unlink_backup'), null
  from paste_campus_unlink p;

do $after$
begin
  raise notice 'AFTER: % rows on the 4 courses (expect 4: Armidale x3 and City Tower)', (select count(*) from catalogue.course_campuses where course_id in ('0d22c849-b599-4f04-a9bc-278cbc123eb4','12bd63f1-0989-4509-9c2c-30fc2991ae37','9aaf6e1a-06f6-4110-9655-b9be1c17ca78','dd03b008-4c49-43e1-b905-c9cf752d2ed1'));
  raise notice 'BACKED UP: % rows', (select count(*) from pipeline.paste_20261208_campus_unlink_backup);
end $after$;

commit;

-- UNDO (only if needed; run on its own):
-- begin;
-- insert into catalogue.course_campuses (course_id, campus_id, delivery_mode, is_primary, source_id, evidence_id)
-- select b.course_id, b.campus_id, b.delivery_mode, b.is_primary, b.source_id, b.evidence_id from pipeline.paste_20261208_campus_unlink_backup b
-- on conflict do nothing;
-- commit;
