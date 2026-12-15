-- PASTE-CURTIN-READY-HOLD-ROLLBACK.sql  (revision 2: S3-Release-QA 10:19 H3)
-- Reverses PASTE-CURTIN-READY-HOLD.sql exactly: each key gets back its prior state, reason (null kept as null), settle_detail and updated_at
-- from its own audit event, only if the key is exactly as the hold left it. Run only on the Platform Admin's instruction. One transaction;
-- any difference aborts it and changes nothing. Curtin must still be paused (its pause row is locked until commit).
begin;
set local statement_timeout = '10min';
set local lock_timeout = '30s';
create temp table h_rb on commit drop as
  select e.id event_id, e.target::bigint item_id, e.detail->>'hold_token' tok, e.detail->>'field' field, (e.detail->>'job_id')::uuid job_id,
         (e.detail->>'evidence_id')::uuid evidence_id, (e.detail->>'mapping_version')::int mapping_version, e.detail->'before' before
    from pipeline.admin_control_events e
   where e.action = 'admit_ready_hold' and e.detail->>'actor' = 'Platform Admin (PASTE-CURTIN-READY-HOLD)';
do $$
declare n int; nd int; ntok int; v_md5 text; v_bad text;
begin
  perform 1 from pipeline.engine_provider_controls c where c.provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd' and c.paused for update;
  if not found then raise exception 'HOLD_RB_ABORT: Curtin is not paused; nothing changed'; end if;
  perform 1 from pipeline.admit_ready_items a where a.id in (select item_id from h_rb) order by a.id for update;
  select count(*), count(distinct item_id), count(distinct tok), md5(string_agg(item_id::text, ',' order by item_id)) into n, nd, ntok, v_md5 from h_rb;
  if n <> 495 or nd <> 495 or ntok <> 1 or v_md5 <> '183ecfa5185c31a1694f6f9ac26c9e49' then
    raise exception 'HOLD_RB_ABORT: hold events are not the reviewed set (% events, % keys, % tokens, md5 %)', n, nd, ntok, v_md5; end if;
  if exists (select from pipeline.admin_control_events e where e.action = 'admit_ready_hold_reversed' and e.detail->>'actor' = 'Platform Admin (PASTE-CURTIN-READY-HOLD-ROLLBACK)') then
    raise exception 'HOLD_RB_ABORT: the rollback has already run'; end if;
  select string_agg(r.item_id::text, ',') into v_bad from h_rb r left join pipeline.admit_ready_items a on a.id = r.item_id
   where a.id is null or a.provider_id <> '982fb12f-41ed-4358-9d1b-d7422b3089dd' or a.state <> 'held' or a.reason is distinct from 'P0 Curtin: built from mapping v29–v31 (dated pattern)'
      or a.field <> r.field or a.job_id <> r.job_id or a.evidence_id is distinct from r.evidence_id
      or a.receipt_id is not null or coalesce(cardinality(a.receipt_ids), 0) > 0
      or a.settle_detail->>'hold_token' is distinct from r.tok
      or a.settle_detail is distinct from ((case when jsonb_typeof(r.before->'settle_detail') = 'null' then '{}'::jsonb else r.before->'settle_detail' end)
                                           || jsonb_build_object('hold_token', r.tok, 'held_at', a.settle_detail->'held_at', 'held_by', 'PASTE-CURTIN-READY-HOLD',
                                                                 'hold_mapping_version', r.mapping_version))
      or r.before->>'state' is distinct from 'ready';
  if v_bad is not null then raise exception 'HOLD_RB_ABORT: keys changed since the hold: %', left(v_bad, 400); end if;
end $$;
with upd as (
  update pipeline.admit_ready_items a
     set state = r.before->>'state',
         reason = case when jsonb_typeof(r.before->'reason') = 'null' then null else r.before->>'reason' end,
         settle_detail = case when jsonb_typeof(r.before->'settle_detail') = 'null' then null else r.before->'settle_detail' end,
         updated_at = (r.before->>'updated_at')::timestamptz
    from h_rb r
   where a.id = r.item_id and a.state = 'held' and a.reason = 'P0 Curtin: built from mapping v29–v31 (dated pattern)' and a.settle_detail->>'hold_token' = r.tok
     and a.receipt_id is null and coalesce(cardinality(a.receipt_ids), 0) = 0
  returning a.id, a.field, r.tok
)
insert into pipeline.admin_control_events(area, action, target, detail, actor)
select u.field, 'admit_ready_hold_reversed', u.id::text,
       jsonb_build_object('paste', 'PASTE-CURTIN-READY-HOLD-ROLLBACK', 'revision', 2, 'hold_token', u.tok, 'table', 'pipeline.admit_ready_items', 'item_id', u.id,
                          'before', jsonb_build_object('state', 'held'), 'after', jsonb_build_object('state', 'ready'), 'actor', 'Platform Admin (PASTE-CURTIN-READY-HOLD-ROLLBACK)'), null
  from upd u;
do $$
declare n int; nbad int;
begin
  select count(*) into n from pipeline.admin_control_events where action = 'admit_ready_hold_reversed' and detail->>'actor' = 'Platform Admin (PASTE-CURTIN-READY-HOLD-ROLLBACK)';
  select count(*) into nbad from h_rb r join pipeline.admit_ready_items a on a.id = r.item_id
   where a.state is distinct from r.before->>'state' or a.reason is distinct from (case when jsonb_typeof(r.before->'reason') = 'null' then null else r.before->>'reason' end)
      or a.settle_detail is distinct from (case when jsonb_typeof(r.before->'settle_detail') = 'null' then null else r.before->'settle_detail' end)
      or a.updated_at is distinct from (r.before->>'updated_at')::timestamptz;
  if n <> 495 or nbad <> 0 then raise exception 'HOLD_RB_ABORT: % keys returned, % not exactly restored', n, nbad; end if;
end $$;
commit;
