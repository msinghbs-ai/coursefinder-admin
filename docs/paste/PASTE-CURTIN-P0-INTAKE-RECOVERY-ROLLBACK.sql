-- PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK.sql
-- Reverses PASTE-CURTIN-P0-INTAKE-RECOVERY.sql exactly, from that paste's own audit events, and only if nothing has changed those rows since.
-- Run only on the Platform Admin's instruction. One transaction; any difference aborts it and changes nothing. Curtin must still be paused.
begin;
set local statement_timeout = '20min';
create temp table p0_rb on commit drop as
  select e.id event_id, e.action, e.target::uuid row_id, (e.detail->>'course_id')::uuid course_id
    from pipeline.admin_control_events e
   where e.action in ('d74_receipt_withdraw', 'd74_supersede_restore') and e.detail->>'actor' = 'Platform Admin (PASTE-CURTIN-P0-INTAKE-RECOVERY)';
do $$
declare n_w int; n_r int; v_bad text;
begin
  if not exists (select 1 from pipeline.engine_provider_controls where provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd' and paused) then
    raise exception 'P0_RB_ABORT: Curtin is not paused'; end if;
  if exists (select 1 from pipeline.admin_control_events where action in ('d74_receipt_withdraw_rollback', 'd74_supersede_restore_rollback')
               and detail->>'paste' = 'PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK') then raise exception 'P0_RB_ALREADY_APPLIED: nothing changed'; end if;
  select count(*) filter (where action = 'd74_receipt_withdraw'), count(*) filter (where action = 'd74_supersede_restore') into n_w, n_r from p0_rb;
  if n_w <> 485 or n_r <> 104 or (select count(distinct row_id) from p0_rb) <> 589
     or (select md5(string_agg(row_id::text, ',' order by row_id::text)) from p0_rb where action = 'd74_receipt_withdraw') <> '455f064f2b0fb7ebe3815f9a9e083a0e' then
    raise exception 'P0_RB_ABORT: the recovery audit is not the expected 485 withdrawals and 104 restores (% / %)', n_w, n_r; end if;
  select string_agg(b.row_id::text, ', ') into v_bad from p0_rb b join catalogue.course_intakes i on i.id = b.row_id
   where i.status <> case b.action when 'd74_receipt_withdraw' then 'withdrawn' else 'active' end;
  if v_bad is not null then raise exception 'P0_RB_ABORT: rows changed since the recovery: %', left(v_bad, 900); end if;
  -- a row to reactivate must not collide with an active row written since (same label, date, year, campus)
  select string_agg(b.row_id::text, ', ') into v_bad from p0_rb b join catalogue.course_intakes r on r.id = b.row_id
   where b.action = 'd74_receipt_withdraw' and exists (select 1 from catalogue.course_intakes x where x.course_id = r.course_id and x.id <> r.id and x.status = 'active'
     and x.id not in (select row_id from p0_rb where action = 'd74_supersede_restore') and x.start_date = r.start_date
     and lower(btrim(x.intake_label)) = lower(btrim(r.intake_label)) and x.intake_year is not distinct from r.intake_year and x.campus_id is not distinct from r.campus_id);
  if v_bad is not null then raise exception 'P0_RB_ABORT: an identical active row now exists for: %', left(v_bad, 900); end if;
end $$;
do $$
declare v_courses uuid[]; v_claimed uuid[]; v_fence jsonb; s record; n int := 0;
        v_actor text := 'Platform Admin (PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK)';
begin
  select array_agg(distinct course_id) into v_courses from p0_rb;
  v_fence := security.mdg_governed_begin_v1('p0-curtin-rollback:' || txid_current(), v_courses, array['intakes'], null);
  v_claimed := array(select x::uuid from jsonb_array_elements_text(coalesce(v_fence->'claimed', '[]'::jsonb)) x);
  if exists (select unnest(v_courses) except select unnest(v_claimed)) then raise exception 'P0_RB_ABORT: courses held by another governed writer; run again later'; end if;
  perform security.mdg_present_v1(v_fence);
  -- restored rows go back to inactive first, then the withdrawn rows return to active
  for s in select * from p0_rb order by (action = 'd74_receipt_withdraw'), row_id loop
    if s.action = 'd74_supersede_restore' then
      update catalogue.course_intakes set status = 'inactive' where id = s.row_id and course_id = s.course_id and status = 'active';
    else
      update catalogue.course_intakes set status = 'active' where id = s.row_id and course_id = s.course_id and status = 'withdrawn';
    end if;
    if not found then raise exception 'P0_RB_ABORT: % did not change (a guard held it or it changed)', s.row_id; end if;
    insert into pipeline.admin_control_events(area, action, target, detail, actor)
    values ('intakes', s.action || '_rollback', s.row_id::text, jsonb_build_object('paste', 'PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK', 'reverses_event', s.event_id,
            'course_id', s.course_id, 'table', 'catalogue.course_intakes', 'actor', v_actor,
            'after', jsonb_build_object('status', case s.action when 'd74_receipt_withdraw' then 'active' else 'inactive' end)), null);
    n := n + 1;
  end loop;
  perform security.mdg_governed_end_v1(v_fence, 'p0_curtin_rollback');
  perform security.gdam_publish_v1(v_courses, 'courses', 'intakes');
  if n <> 589 then raise exception 'P0_RB_ABORT: % rows reversed, 589 expected', n; end if;
  raise notice 'P0 rollback applied: 485 rows active again, 104 restored rows inactive again';
end $$;
commit;
