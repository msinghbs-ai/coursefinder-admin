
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

  -- only pages that still need a read (the submit would attach them), ranked per provider
  create temp table s1939_need on commit drop as
    select z.*, row_number() over (partition by z.provider_id order by z.course_id, z.attribute) nk
      from (select g.course_id, g.attribute, g.provider_id, (g.executed->>'queued')::uuid ev
              from pipeline.gap_controller_state g
             where g.reporting_year = 2027 and g.action = 'queue_read' and g.executed ? 'queued'
               and (security.read_needed_v1((g.executed->>'queued')::uuid, 'fields_v1')->>'decision') is distinct from 'already_filled_skip'
             order by g.provider_id, g.course_id, g.attribute limit 800) z;
  o := o || jsonb_build_object('need_sample', (select count(*) from s1939_need), 'need_providers', (select count(distinct provider_id) from s1939_need));
  -- isolation (rolled back): nothing else is due in these runs, so each run decides only the pairs under test
  update pipeline.gap_controller_state set checked_at = now() where reporting_year = 2027 and checked_at < now() - interval '24 hours';
  update pipeline.gap_controller_state set fingerprint = 'held-by-rehearsal' where reporting_year = 2027 and fingerprint = 'retry';

  -- T1: hot provider (cap 3 a provider), contracts and receipts ------------------------------------------------------------------------
  create temp table s1939_pick on commit drop as select * from s1939_need where nk <= 6 order by nk, provider_id limit 60;
  select array_agg(distinct ev) into v_pick_ev from s1939_pick;
  update pipeline.gap_controller_state g set fingerprint = 'retry' from s1939_pick p where (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027);
  t := security.gap_controller_tick_v2(600, 35, 3);
  o := o || jsonb_build_object('T1', (t->'progress') - 'settle' || jsonb_build_object('considered', t->'considered', 'actions', t->'actions'),
          'T1_checks', jsonb_build_object('picked', (select count(*) from s1939_pick), 'picked_pages', cardinality(v_pick_ev),
            'picked_providers', (select count(distinct provider_id) from s1939_pick),
            'decided', (select count(*) from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) where g.fingerprint is distinct from 'retry'),
            'max_decided_one_provider', (select max(c) from (select p.provider_id, count(*) c from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) where g.fingerprint is distinct from 'retry' group by 1) z),
            'carried_to_next_run', (select count(*) from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) where g.fingerprint = 'retry'),
            'queued_without_attached_job', (select count(*) from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027)
                left join pipeline.gap_read_receipts rr on rr.contract_key = g.executed->>'receipt'
               where g.fingerprint is distinct from 'retry' and g.executed ? 'queued' and coalesce(rr.state, '') not in ('attached', 'already_queued', 'reused')),
            'left_planned_unresolved', (select count(*) from s1939_pick p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) where g.executed ? 'planned'),
            'receipts_by_state', (select jsonb_object_agg(state, c) from (select state, count(*) c from pipeline.gap_read_receipts group by 1) z),
            'pages_with_2plus_new_manifests', (select count(*) from (select x->>'evidence_id' ev from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x
                                                                      where pg_temp.s1939_mine(m.xmin) and m.route = 'fields_v1' group by 1 having count(*) > 1) z)));
  -- T2: zero-duplicate replay of the pairs just decided --------------------------------------------------------------------------------
  create temp table s1939_tok on commit drop as select contract_key, token, state, job_id from pipeline.gap_read_receipts;
  select count(*) into v_before from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x where m.route = 'fields_v1' and (x->>'evidence_id')::uuid = any (v_pick_ev);
  update pipeline.gap_controller_state g set fingerprint = 'retry' from s1939_pick p
   where (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) and g.executed ? 'receipt';
  get diagnostics v_n = row_count;
  t := security.gap_controller_tick_v2(600, 35, 300);
  select count(*) into v_after from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x where m.route = 'fields_v1' and (x->>'evidence_id')::uuid = any (v_pick_ev);
  o := o || jsonb_build_object('T2', (t->'progress') - 'settle' || jsonb_build_object('considered', t->'considered', 'actions', t->'actions'),
          'T2_checks', jsonb_build_object('replayed_pairs', v_n, 'new_manifests_for_replayed_pages', v_after - v_before,
            'earlier_receipts_changed', (select count(*) from s1939_tok k join pipeline.gap_read_receipts rr using (contract_key)
                                          where rr.token <> k.token or rr.state <> k.state or rr.job_id is distinct from k.job_id)));
  -- outbound effects and invariants ----------------------------------------------------------------------------------------------------
  o := o || jsonb_build_object('stub_calls', (select jsonb_object_agg(fn, c) from (select fn, count(*) c from pg_temp.s1939_outbound group by 1) z),
          'receipts_final', (select jsonb_object_agg(state, c) from (select state, count(*) c from pipeline.gap_read_receipts group by 1) z),
          'targets_final', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets group by 1) z),
          'build_key_after', security.d74_build_key_v1());
  insert into pg_temp.s1939_out(r) values (o::text);
end $h$;
