
-- ===================================================================================================================================
-- CF-247 s1939 REHEARSAL HARNESS (never a migration of its own; appended after the candidate inside one rolled-back dry run)
-- Outbound effects are disabled for the whole transaction: the reader dispatch, the Edge nonce call and the declared-view capture are
-- replaced by stubs that only log; the run is then rolled back by the dry run (CF-DRYRUN-ROLLED-BACK). Results go to a temp table the
-- probe reads.
-- ===================================================================================================================================
set local statement_timeout = '280s';
create temp table s1939_out (n serial, r text);
create temp table s1939_outbound (fn text, at timestamptz default clock_timestamp());
create function pg_temp.s1939_mine(x xid) returns boolean language sql as $$ select txid_status(((txid_current() >> 32) << 32) + x::text::bigint) = 'in progress' $$;

create or replace function security.reader_dispatch_tick_v1(p_batch integer) returns jsonb language plpgsql security definer set search_path to '' as $$
begin insert into pg_temp.s1939_outbound(fn) values ('reader_dispatch_tick_v1'); return jsonb_build_object('ok', true, 'stub', 's1939 rehearsal'); end $$;
create or replace function pipeline.svc_pilot_submit_nonce(p_function text, p_body jsonb default '{}'::jsonb) returns bigint language plpgsql security definer set search_path to '' as $$
begin insert into pg_temp.s1939_outbound(fn) values ('svc_pilot_submit_nonce:' || p_function); return 0; end $$;
create or replace function security.declared_view_capture_v1(p_provider uuid, p_course uuid, p_link text, p_year integer, p_by text) returns jsonb language plpgsql security definer set search_path to '' as $$
begin insert into pg_temp.s1939_outbound(fn) values ('declared_view_capture_v1'); return jsonb_build_object('skipped', 's1939_rehearsal_stub'); end $$;

do $h$
declare
  o jsonb := '{}'::jsonb; t jsonb; s jsonb; v_net0 bigint; v_net1 bigint; v_build text; v_x text;
  r1 record; r2 record; r5 record; r6 record; v_j1 uuid; v_j2 uuid; v_settings text; v_n int; v_m int; v_k int; v_b int; v_cur record;
  v_before int; v_after int; v_tok bigint; v_msg text; v_late jsonb := '[]'::jsonb; v_pick_ev uuid[];
begin
  v_build := security.gap_read_intended_build_v1('fields_v1');
  o := o || jsonb_build_object('intended_build', v_build, 'build_key', security.d74_build_key_v1());

  -- the pairs the live controller recorded "queued" with no reader job and no result since (the measured defect), spread over providers
  create temp table s1939_stuck on commit drop as
    with q as (select g.course_id, g.attribute, g.provider_id, g.decided_at, (g.executed->>'queued')::uuid ev from pipeline.gap_controller_state g
                where g.reporting_year = 2027 and g.action = 'queue_read' and g.executed ? 'queued' and g.decided_at < now() - interval '2 hours'),
         n as (select q.* from q where not exists (select 1 from pipeline.reader_job_results r where r.evidence_id = q.ev and r.route = 'fields_v1' and r.recorded_at >= q.decided_at)
                 and not exists (select 1 from pipeline.reader_job_items i join pipeline.reader_jobs j on j.id = i.job_id where i.evidence_id = q.ev and i.route = 'fields_v1' and j.created_at >= q.decided_at))
    select n.*, row_number() over (partition by n.provider_id order by n.course_id, n.attribute) rk from n;
  o := o || jsonb_build_object('stuck_pairs_live', (select count(*) from s1939_stuck), 'stuck_pages_live', (select count(distinct ev) from s1939_stuck),
                               'stuck_providers', (select count(distinct provider_id) from s1939_stuck));
  create temp table s1939_pick on commit drop as select * from s1939_stuck where rk <= 5 order by rk, provider_id limit 60;
  select array_agg(distinct ev) into v_pick_ev from s1939_pick;
  update pipeline.gap_controller_state g set fingerprint = 'retry' from s1939_pick p
   where (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027);

  -- T1: a run with a provider cap of 5 (hot-provider check) ------------------------------------------------------------------------
  t := security.gap_controller_tick_v2(600, 30, 5);
  o := o || jsonb_build_object('T1', t->'progress' || jsonb_build_object('considered', t->'considered', 'actions', t->'actions'));
  select count(*) filter (where g.executed ? 'queued' and coalesce(rr.state, '') not in ('attached', 'already_queued', 'reused')),
         count(*) filter (where g.executed ? 'planned'),
         count(*) filter (where g.executed ? 'receipt'),
         count(*) filter (where g.action = 'queue_read')
    into v_n, v_m, v_k, v_b
    from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027)
    left join pipeline.gap_read_receipts rr on rr.contract_key = g.executed->>'receipt'
   where g.fingerprint is distinct from 'retry';  -- decided by this run
  o := o || jsonb_build_object('T1_checks', jsonb_build_object('picked', (select count(*) from s1939_pick), 'picked_pages', cardinality(v_pick_ev),
          'picked_decided_by_run', (select count(*) from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) where g.fingerprint is distinct from 'retry'),
          'decided_queue_read', v_b, 'decided_with_receipt', v_k,
          'queued_without_attached_job', v_n, 'left_planned_unresolved', v_m,
          'receipts_by_state', (select jsonb_object_agg(state, c) from (select state, count(*) c from pipeline.gap_read_receipts group by 1) z),
          'pages_with_2plus_new_manifests', (select count(*) from (select x->>'evidence_id' ev from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x
                                                                    where pg_temp.s1939_mine(m.xmin) and m.route = 'fields_v1' group by 1 having count(*) > 1) z),
          'cursor', (select jsonb_object_agg(name, jsonb_build_array(provider_id, course_id, attribute)) from pipeline.gap_controller_cursor)));

  -- T2: zero-duplicate replay of the same pairs, plus late insertions on both sides of the recheck cursor -------------------------------
  select * into v_cur from pipeline.gap_controller_cursor where name = 'recheck';
  if v_cur.provider_id is not null then
    with lo as (select g.course_id, g.attribute from pipeline.gap_controller_state g
                 where g.reporting_year = 2027 and (g.provider_id, g.course_id, g.attribute) < (v_cur.provider_id, v_cur.course_id, v_cur.attribute)
                   and g.checked_at > now() - interval '12 hours'
                   and not exists (select 1 from s1939_pick p where p.course_id = g.course_id) order by g.provider_id desc, g.course_id desc limit 1),
         hi as (select g.course_id, g.attribute from pipeline.gap_controller_state g
                 where g.reporting_year = 2027 and (g.provider_id, g.course_id, g.attribute) > (v_cur.provider_id, v_cur.course_id, v_cur.attribute)
                   and g.checked_at > now() - interval '12 hours'
                   and not exists (select 1 from s1939_pick p where p.course_id = g.course_id) order by g.provider_id, g.course_id limit 1)
    select coalesce(jsonb_agg(jsonb_build_array(z.course_id, z.attribute, z.side)), '[]'::jsonb) into v_late
      from (select lo.*, 'before_cursor' side from lo union all select hi.*, 'after_cursor' from hi) z;
    delete from pipeline.gap_controller_state g using jsonb_array_elements(v_late) x
     where g.reporting_year = 2027 and g.course_id = (x->>0)::uuid and g.attribute = x->>1;
  end if;
  update pipeline.gap_controller_state g set fingerprint = 'retry' from s1939_pick p
   where (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027);
  select count(*) into v_before from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x
   where m.route = 'fields_v1' and (x->>'evidence_id')::uuid = any (v_pick_ev);
  create temp table s1939_tok on commit drop as select contract_key, token, state, job_id from pipeline.gap_read_receipts;
  t := security.gap_controller_tick_v2(600, 30, 300);
  select count(*) into v_after from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x
   where m.route = 'fields_v1' and (x->>'evidence_id')::uuid = any (v_pick_ev);
  o := o || jsonb_build_object('T2', t->'progress' || jsonb_build_object('considered', t->'considered'),
          'T2_checks', jsonb_build_object('new_manifests_for_replayed_pages', v_after - v_before,
            'earlier_receipts_changed', (select count(*) from s1939_tok k join pipeline.gap_read_receipts rr using (contract_key)
                                          where rr.token <> k.token or rr.state <> k.state or rr.job_id is distinct from k.job_id),
            'late_inserted', jsonb_array_length(v_late),
            'late_reached', (select count(*) from jsonb_array_elements(v_late) x join pipeline.gap_controller_state g
                              on g.reporting_year = 2027 and g.course_id = (x->>0)::uuid and g.attribute = x->>1),
            'late_sides', (select jsonb_agg(x->>2) from jsonb_array_elements(v_late) x)));

  -- outbound effects and invariants ----------------------------------------------------------------------------------------------------
  o := o || jsonb_build_object('stub_calls', (select jsonb_object_agg(fn, c) from (select fn, count(*) c from pg_temp.s1939_outbound group by 1) z),
          'receipts_final', (select jsonb_object_agg(state, c) from (select state, count(*) c from pipeline.gap_read_receipts group by 1) z),
          'targets_final', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets group by 1) z),
          'build_key_after', security.d74_build_key_v1());
  insert into pg_temp.s1939_out(r) values (o::text);
end $h$;
