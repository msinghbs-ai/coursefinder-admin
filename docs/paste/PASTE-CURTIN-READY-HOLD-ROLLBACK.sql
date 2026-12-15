-- PASTE-CURTIN-READY-HOLD-ROLLBACK.sql
-- Reverses PASTE-CURTIN-READY-HOLD.sql exactly, from that paste's own audit events, and only if nothing has changed those keys since.
-- Run only on the Platform Admin's instruction. One transaction; any difference aborts it and changes nothing. Curtin must still be paused.
begin;
set local statement_timeout = '10min';
create temp table h_rb on commit drop as
  select e.id event_id, e.target::bigint item_id, e.detail->>'before' before
    from pipeline.admin_control_events e
   where e.action = 'admit_ready_hold' and e.detail->>'actor' = 'Platform Admin (PASTE-CURTIN-READY-HOLD)';
do $$
declare n int; v_bad text;
begin
  if not exists (select from pipeline.engine_provider_controls c where c.provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd' and c.paused) then
    raise exception 'HOLD_RB_ABORT: Curtin is not paused; nothing changed'; end if;
  select count(*) into n from h_rb;
  if n <> 495 then raise exception 'HOLD_RB_ABORT: % hold events found (495 expected)', n; end if;
  if exists (select from pipeline.admin_control_events e where e.detail->>'actor' = 'Platform Admin (PASTE-CURTIN-READY-HOLD-ROLLBACK)') then
    raise exception 'HOLD_RB_ABORT: the rollback has already run'; end if;
  select string_agg(r.item_id::text, ',') into v_bad from h_rb r left join pipeline.admit_ready_items a on a.id = r.item_id
   where a.id is null or a.state <> 'held' or a.reason <> 'P0 Curtin: built from mapping v29–v31 (dated pattern)';
  if v_bad is not null then raise exception 'HOLD_RB_ABORT: keys changed since the hold: %', left(v_bad, 400); end if;
end $$;
with upd as (
  update pipeline.admit_ready_items a
     set state = 'ready', reason = nullif(split_part(a.settle_detail->>'previous', '/', 2), ''), updated_at = now(),
         settle_detail = a.settle_detail || jsonb_build_object('hold_reversed_at', now())
    from h_rb r where a.id = r.item_id and a.state = 'held' and a.reason = 'P0 Curtin: built from mapping v29–v31 (dated pattern)'
  returning a.id, a.field
)
insert into pipeline.admin_control_events(area, action, target, detail, actor)
select u.field, 'admit_ready_hold_reversed', u.id::text,
       jsonb_build_object('paste', 'PASTE-CURTIN-READY-HOLD-ROLLBACK', 'table', 'pipeline.admit_ready_items', 'item_id', u.id,
                          'before', jsonb_build_object('state', 'held'), 'after', jsonb_build_object('state', 'ready'),
                          'actor', 'Platform Admin (PASTE-CURTIN-READY-HOLD-ROLLBACK)'), null
  from upd u;
do $$
declare n int;
begin
  select count(*) into n from pipeline.admin_control_events where action = 'admit_ready_hold_reversed' and detail->>'actor' = 'Platform Admin (PASTE-CURTIN-READY-HOLD-ROLLBACK)';
  if n <> 495 then raise exception 'HOLD_RB_ABORT: % keys returned (495 expected)', n; end if;
end $$;
commit;
