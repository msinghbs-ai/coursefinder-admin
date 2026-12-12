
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

  -- T3: the run dies after its submit (the whole run rolls back), then runs again: each page submitted once ----------------------------
  create temp table s1939_t3 on commit drop as select * from s1939_need where nk <= 2 order by provider_id limit 16;
  update pipeline.gap_controller_state g set fingerprint = 'retry' from s1939_t3 p where (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027);
  select count(*) into v_before from pipeline.gap_read_receipts;
  select count(*) into v_m from pipeline.reader_job_manifests mm where pg_temp.s1939_mine(mm.xmin);
  begin
    t := security.gap_controller_tick_v2(600, 35, 300);
    select count(*) into v_k from pipeline.gap_read_receipts;
    select count(*) into v_n from pipeline.reader_job_manifests mm where pg_temp.s1939_mine(mm.xmin);
    o := o || jsonb_build_object('T3_inside_run', (t->'progress') - 'settle' || jsonb_build_object('considered', t->'considered', 'actions', t->'actions'));
    raise exception 's1939 rehearsal: run interrupted after its submit';
  exception when others then v_msg := sqlerrm; end;
  o := o || jsonb_build_object('T3_interrupt', jsonb_build_object('error', v_msg, 'receipts_inside_run', v_k - v_before, 'manifests_inside_run', v_n - v_m,
            'receipts_after_rollback_minus_before', (select count(*) from pipeline.gap_read_receipts) - v_before,
            'manifests_after_rollback_minus_before', (select count(*) from pipeline.reader_job_manifests mm where pg_temp.s1939_mine(mm.xmin)) - v_m,
            'pairs_still_retry', (select count(*) from s1939_t3 p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027) and g.fingerprint = 'retry')));
  t := security.gap_controller_tick_v2(600, 35, 300);
  o := o || jsonb_build_object('T3_rerun', (t->'progress') - 'settle' || jsonb_build_object('considered', t->'considered', 'actions', t->'actions'),
          'T3_rerun_checks', jsonb_build_object(
            't3_pairs', (select count(*) from s1939_t3), 't3_pages', (select count(distinct ev) from s1939_t3),
            't3_pages_with_receipt', (select count(distinct p.ev) from s1939_t3 p join pipeline.gap_read_receipts rr on rr.evidence_id = p.ev),
            't3_receipt_states', (select jsonb_object_agg(state, c) from (select rr.state, count(*) c from pipeline.gap_read_receipts rr where rr.evidence_id in (select ev from s1939_t3) group by 1) z),
            't3_pairs_queued_with_job', (select count(*) from s1939_t3 p join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027)
                                          where g.executed ? 'queued' and g.executed ? 'job'),
            't3_pages_with_2plus_manifests', (select count(*) from (select x->>'evidence_id' ev from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x
                    where m.route = 'fields_v1' and pg_temp.s1939_mine(m.xmin) and (x->>'evidence_id')::uuid in (select ev from s1939_t3) group by 1 having count(*) > 1) z)));
  -- outbound effects and invariants ----------------------------------------------------------------------------------------------------
  o := o || jsonb_build_object('stub_calls', (select jsonb_object_agg(fn, c) from (select fn, count(*) c from pg_temp.s1939_outbound group by 1) z),
          'receipts_final', (select jsonb_object_agg(state, c) from (select state, count(*) c from pipeline.gap_read_receipts group by 1) z),
          'targets_final', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets group by 1) z),
          'build_key_after', security.d74_build_key_v1());
  insert into pg_temp.s1939_out(r) values (o::text);
end $h$;
