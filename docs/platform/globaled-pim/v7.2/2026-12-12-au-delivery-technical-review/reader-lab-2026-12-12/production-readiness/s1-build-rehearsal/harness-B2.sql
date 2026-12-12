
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

  -- setup: a run that attaches pages to reader jobs (the receipts T3b to T6 work on)
  create temp table s1939_pick on commit drop as select * from s1939_need where nk <= 4 order by nk, provider_id limit 40;
  update pipeline.gap_controller_state g set fingerprint = 'retry' from s1939_pick p where (g.course_id, g.attribute, g.reporting_year) = (p.course_id, p.attribute, 2027);
  t := security.gap_controller_tick_v2(600, 35, 300);
  o := o || jsonb_build_object('setup', (t->'progress') - 'settle' || jsonb_build_object('considered', t->'considered', 'actions', t->'actions'));
  -- T3b: the dispatch of an attached job is lost: back off, wait over, decided again, submitted again under a new token --------------------
  select * into r1 from pipeline.gap_read_receipts where state = 'attached' order by contract_key limit 1;
  if r1.contract_key is null then
    o := o || jsonb_build_object('T3b', 'NO ATTACHED RECEIPT');
  else
    v_j1 := r1.job_id;
    update pipeline.reader_dispatch_queue set state = 'failed' where job_id = v_j1;
    s := security.gap_read_settle_v1(5000);
    o := o || jsonb_build_object('T3b_settle1', s - 'error_samples' - 'intended_build',
            'T3b_after_loss', (select jsonb_build_object('state', state, 'attempts', attempts, 'reason', reason, 'token', token) from pipeline.gap_read_receipts where contract_key = r1.contract_key),
            'T3b_pairs_backoff', (select count(*) from pipeline.gap_read_targets tg join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (tg.course_id, tg.attribute, tg.reporting_year)
                                   where tg.contract_key = r1.contract_key and g.fingerprint = 'backoff'));
    update pipeline.gap_read_receipts set next_eligible_at = clock_timestamp() - interval '1 minute' where contract_key = r1.contract_key;
    s := security.gap_read_settle_v1(5000);
    t := security.gap_controller_tick_v2(600, 35, 300);
    select * into r2 from pipeline.gap_read_receipts where contract_key = r1.contract_key;
    v_j2 := r2.job_id;
    o := o || jsonb_build_object('T3b_resubmitted', jsonb_build_object('state', r2.state, 'token', r2.token, 'attempts', r2.attempts, 'new_job', v_j2 is distinct from v_j1,
            'targets', (select count(*) from pipeline.gap_read_targets where contract_key = r1.contract_key),
            'targets_pending', (select count(*) from pipeline.gap_read_targets where contract_key = r1.contract_key and outcome = 'pending')));

    -- T4: stale callback. The lost job J1 wakes up and returns a result: it is never counted for the receipt (now on J2) --------------
    select m.settings_json_sha256 into v_settings from pipeline.reader_job_manifests m where m.job_id = v_j2;
    insert into pipeline.reader_jobs(id, route, reader_version, settings_sha256, slot, items_total, state, requested_by, reason, reader_build)
    values (v_j1, 'fields_v1', 'fields-v1', v_settings, 'reader-01', 1, 'running', 's1939-rehearsal', 'stale job wakes', v_build);
    begin
      perform public.svc_reader_job_results_v1(v_j1, jsonb_build_array(jsonb_build_object('evidence_id', r1.evidence_id, 'status', 'ok', 'output', '{}'::jsonb,
                                                 'sha256', r1.evidence_sha256, 'reader_build', v_build, 'wall_ms', 1)));
    exception when others then o := o || jsonb_build_object('T4_stale_write_error', left(sqlerrm, 200)); end;
    s := security.gap_read_settle_v1(5000);
    o := o || jsonb_build_object('T4_after_stale', (select jsonb_build_object('state', state, 'job_is_j2', job_id = v_j2) from pipeline.gap_read_receipts where contract_key = r1.contract_key),
            'T4_not_live_job_answer', public.svc_reader_job_results_v1(gen_random_uuid(), '[]'::jsonb));
    insert into pipeline.reader_jobs(id, route, reader_version, settings_sha256, slot, items_total, state, requested_by, reason, reader_build)
    values (v_j2, 'fields_v1', 'fields-v1', v_settings, 'reader-02', 1, 'running', 's1939-rehearsal', 'current job returns', v_build)
    on conflict (id) do update set state = 'running';
    begin
      perform public.svc_reader_job_results_v1(v_j2, jsonb_build_array(jsonb_build_object('evidence_id', r1.evidence_id, 'status', 'ok', 'output', '{}'::jsonb,
                                                 'sha256', r1.evidence_sha256, 'reader_build', v_build, 'wall_ms', 1)));
    exception when others then o := o || jsonb_build_object('T4_current_write_error', left(sqlerrm, 200)); end;
    s := security.gap_read_settle_v1(5000);
    v_n := (s->>'done')::int;
    s := security.gap_read_settle_v1(5000);
    o := o || jsonb_build_object('T4_after_current', (select jsonb_build_object('state', state, 'token', token) from pipeline.gap_read_receipts where contract_key = r1.contract_key),
            'T4_done_first_settle', v_n, 'T4_done_second_settle', s->'done',
            'T4_targets', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets where contract_key = r1.contract_key group by 1) z),
            'T4_pairs_retry', (select count(*) from pipeline.gap_read_targets tg join pipeline.gap_controller_state g on (g.course_id, g.attribute, g.reporting_year) = (tg.course_id, tg.attribute, tg.reporting_year)
                                where tg.contract_key = r1.contract_key and g.fingerprint = 'retry'));
  end if;

  -- T5: failure during acknowledgement. The writer committed; the controller dies while settling; the next settle is done once ----------
  select * into r5 from pipeline.gap_read_receipts where state = 'attached' order by contract_key limit 1;
  if r5.contract_key is not null then
    select m.settings_json_sha256 into v_settings from pipeline.reader_job_manifests m where m.job_id = r5.job_id;
    insert into pipeline.reader_jobs(id, route, reader_version, settings_sha256, slot, items_total, state, requested_by, reason, reader_build)
    values (r5.job_id, 'fields_v1', 'fields-v1', v_settings, 'reader-03', 1, 'running', 's1939-rehearsal', 'writer commits', v_build) on conflict (id) do update set state = 'running';
    begin
      perform public.svc_reader_job_results_v1(r5.job_id, jsonb_build_array(jsonb_build_object('evidence_id', r5.evidence_id, 'status', 'ok', 'output', '{}'::jsonb,
                                                 'sha256', r5.evidence_sha256, 'reader_build', v_build, 'wall_ms', 1)));
    exception when others then o := o || jsonb_build_object('T5_write_error', left(sqlerrm, 200)); end;
    begin
      perform security.gap_read_settle_v1(5000);
      raise exception 's1939 rehearsal: controller died during acknowledgement';
    exception when others then v_msg := sqlerrm; end;
    o := o || jsonb_build_object('T5_after_crash', jsonb_build_object('error', v_msg, 'state', (select state from pipeline.gap_read_receipts where contract_key = r5.contract_key)));
    -- one receipt's settlement is made to fail; the others still settle
    select * into r6 from pipeline.gap_read_receipts where state = 'attached' and contract_key <> r5.contract_key order by contract_key limit 1;
    if r6.contract_key is not null then
      insert into pipeline.reader_jobs(id, route, reader_version, settings_sha256, slot, items_total, state, requested_by, reason, reader_build)
      values (r6.job_id, 'fields_v1', 'fields-v1', (select m.settings_json_sha256 from pipeline.reader_job_manifests m where m.job_id = r6.job_id), 'reader-04', 1, 'running', 's1939-rehearsal', 'writer commits', v_build)
      on conflict (id) do update set state = 'running';
      begin
        perform public.svc_reader_job_results_v1(r6.job_id, jsonb_build_array(jsonb_build_object('evidence_id', r6.evidence_id, 'status', 'ok', 'output', '{}'::jsonb,
                                                   'sha256', r6.evidence_sha256, 'reader_build', v_build, 'wall_ms', 1)));
      exception when others then o := o || jsonb_build_object('T5_write6_error', left(sqlerrm, 200)); end;
      execute format($f$create function security.s1939_fault_tg() returns trigger language plpgsql as $b$ begin
                       if new.contract_key = %L and new.state = 'done' then raise exception 's1939 injected fault'; end if; return new; end $b$$f$, r6.contract_key);
      create trigger s1939_fault before update on pipeline.gap_read_receipts for each row execute function security.s1939_fault_tg();
      s := security.gap_read_settle_v1(5000);
      o := o || jsonb_build_object('T5_fault_settle', s - 'intended_build',
              'T5_r5_state', (select state from pipeline.gap_read_receipts where contract_key = r5.contract_key),
              'T5_r6_state_with_fault', (select state from pipeline.gap_read_receipts where contract_key = r6.contract_key));
      drop trigger s1939_fault on pipeline.gap_read_receipts;
      s := security.gap_read_settle_v1(5000);
      o := o || jsonb_build_object('T5_r6_state_after_fault_removed', (select state from pipeline.gap_read_receipts where contract_key = r6.contract_key),
              'T5_r5_jobs_for_page', (select count(*) from pipeline.reader_job_manifests m cross join jsonb_array_elements(m.items) x where m.route = 'fields_v1' and pg_temp.s1939_mine(m.xmin) and (x->>'evidence_id')::uuid = r5.evidence_id));
    end if;
  end if;

  -- T6: input changed in flight. A new reader build appears; a late result for the old contract is not counted -----------------------
  select * into r6 from pipeline.gap_read_receipts where state = 'attached' order by contract_key limit 1;
  if r6.contract_key is not null then
    insert into pipeline.reader_jobs(id, route, reader_version, settings_sha256, slot, items_total, items_done, state, requested_by, reason, reader_build, created_at)
    values (gen_random_uuid(), 'fields_v1', 'fields-v1', 'x', 'reader-05', 1, 1, 'done', 's1939-rehearsal', 'a new build is in use', 's1939-new-build', clock_timestamp());
    insert into pipeline.reader_jobs(id, route, reader_version, settings_sha256, slot, items_total, state, requested_by, reason, reader_build)
    values (r6.job_id, 'fields_v1', 'fields-v1', (select m.settings_json_sha256 from pipeline.reader_job_manifests m where m.job_id = r6.job_id), 'reader-06', 1, 'running', 's1939-rehearsal', 'old contract returns late', v_build)
    on conflict (id) do update set state = 'running';
    begin
      perform public.svc_reader_job_results_v1(r6.job_id, jsonb_build_array(jsonb_build_object('evidence_id', r6.evidence_id, 'status', 'ok', 'output', '{}'::jsonb,
                                                 'sha256', r6.evidence_sha256, 'reader_build', v_build, 'wall_ms', 1)));
    exception when others then o := o || jsonb_build_object('T6_write_error', left(sqlerrm, 200)); end;
    s := security.gap_read_settle_v1(5000);
    o := o || jsonb_build_object('T6_settle', s - 'error_samples',
            'T6_receipt', (select jsonb_build_object('state', state, 'reason', reason) from pipeline.gap_read_receipts where contract_key = r6.contract_key),
            'T6_targets', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets where contract_key = r6.contract_key group by 1) z));
    s := security.gap_read_settle_v1(5000);
    o := o || jsonb_build_object('T6_second_settle_state', (select state from pipeline.gap_read_receipts where contract_key = r6.contract_key));
  end if;

  -- outbound effects and invariants ----------------------------------------------------------------------------------------------------
  o := o || jsonb_build_object('stub_calls', (select jsonb_object_agg(fn, c) from (select fn, count(*) c from pg_temp.s1939_outbound group by 1) z),
          'receipts_final', (select jsonb_object_agg(state, c) from (select state, count(*) c from pipeline.gap_read_receipts group by 1) z),
          'targets_final', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets group by 1) z),
          'build_key_after', security.d74_build_key_v1());
  insert into pg_temp.s1939_out(r) values (o::text);
end $h$;
