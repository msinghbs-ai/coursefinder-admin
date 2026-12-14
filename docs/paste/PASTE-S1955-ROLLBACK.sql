-- PASTE-S1955-ROLLBACK.sql · CF-247 s1955 rollback (prepared by S1-Build, 14 Dec 2026). Run only on a Platform Admin decision.
-- Restores the s1954 bodies of security.admit_ready_tick_v1 (prosrc md5 482f964846bc5776860e735c763bb2e4) and
-- security.admission_item_diagnose_v1 (3dde24b1d9fbd14ee46c340b82af5b73), byte for byte from Pilot migration 20261217130000.
-- Leaves in place (nothing calls them once the tick is restored): security.admit_cricos_courses_v1, security.admit_prior_decision_v1,
-- security.admit_no_decision_settle_v1, column pipeline.admit_ready_items.settle_detail, the two admit.no_decision_* settings and the reason rows.
-- Keys already settled by s1955 keep their state (held or ready with a wait); nothing is reopened or rewritten.
begin;
set local lock_timeout = '5s';
do $g$ begin
  if (select md5(prosrc) from pg_proc where oid = 'security.admit_ready_tick_v1()'::regprocedure) <> '513ba55a4c6a384e0a2007d117c74458' then
    raise exception 'rollback: the tick is not the s1955 body'; end if;
end $g$;
create or replace function security.admit_ready_tick_v1()
 returns jsonb language plpgsql security definer set search_path to ''
as $f$
-- CF-247 s1944, corrected in s1945. Runs after bulk admission in the bulk-admit target (lane B, every minute; no new schedule).
declare
  v_year integer := security.d74_reporting_year_v1();
  v_started timestamptz := clock_timestamp();
  v_cutoff timestamptz := clock_timestamp() + make_interval(secs => security.pipeline_num_v1('admit.ready_seconds', 20));
  v_margin numeric := security.pipeline_num_v1('rollup.timeout_margin_seconds', 10);
  v_rows integer := security.pipeline_num_v1('d74.field_rows_per_batch', 40)::integer;
  v_slots integer := greatest(1, security.pipeline_num_v1('admit.ready_jobs_per_run', 4)::integer);
  v_max_offers integer := greatest(1, security.pipeline_num_v1('admit.ready_max_continuations', 6)::integer);
  v_countries text[] := array(select jsonb_array_elements_text(coalesce(security.toolset_setting('pipeline', 'd74.countries'), '[]'::jsonb)));  -- Rule 0 item 7
  v_order text[]; v_run bigint; v_qualified text; g record; vb record; r jsonb; v_left numeric; v_exp numeric; v_ids uuid[];
  v_partial boolean; v_t0 timestamptz; v_ms integer; v_n integer; v_cj integer; v_taken jsonb := '{}'::jsonb;
  v_validated integer := 0; v_woken integer := 0; v_resolved integer := 0; v_parked integer := 0; v_jobs integer := 0; v_deferred integer := 0;
  v_claimed integer := 0; v_written integer := 0; v_waiting integer := 0; v_out jsonb := '[]'::jsonb;
begin
  if security.pipeline_num_v1('admit.ready_enabled', 1) < 1 then return jsonb_build_object('ready', jsonb_build_object('off', true)); end if;
  if not pg_try_advisory_xact_lock(hashtext('admit-ready-tick')) then return jsonb_build_object('ready', jsonb_build_object('busy', true)); end if;
  select q.validator_md5 into v_qualified from pipeline.pilot_write_validator_qualifications q where q.verdict = 'pass' order by q.id desc limit 1;
  if v_qualified is distinct from security.pilot_write_validator_md5_v1() then
    return jsonb_build_object('ready', jsonb_build_object('status', 'held', 'reason', 'VALIDATOR_QUALIFICATION_REQUIRED'));
  end if;
  insert into pipeline.admit_ready_runs (started_at) values (v_started) returning id into v_run;
  v_order := (array['fees', 'english', 'intakes'])[(v_run % 3)::int + 1:3] || (array['fees', 'english', 'intakes'])[1:(v_run % 3)::int];  -- fixed: the three D74 fields, rotated each run

  -- 1. post-commit validation of new receipts (any D74 writer), first and bounded
  for vb in select x.id from pipeline.d74_field_batches x
            where x.state = 'awaiting_readback' and x.field in ('fees', 'english', 'intakes')
            order by (x.last_readback_at is null) desc, x.created_at
            limit security.pipeline_num_v1('admit.validate_batches_per_run', 6)::integer
            for update skip locked
  loop
    exit when clock_timestamp() >= v_cutoff;
    perform security.d74_validate_pending_v1(vb.id, security.pipeline_num_v1('d74.field_readbacks_per_batch', 20)::integer);
    v_validated := v_validated + 1;
  end loop;

  -- 2. proofs waiting for a page proof wake when their job has no open claim; offered too often, they are held with the reason
  update pipeline.admit_ready_items i
     set state = case when i.offers >= v_max_offers then 'held' else 'ready' end,
         reason = case when i.offers >= v_max_offers then 'PROOF_NOT_READY_AFTER_RETRIES' else i.reason end,
         settled_by = 'proof_wait', next_at = null, run_id = null, checked_at = now(), updated_at = now()
   where i.state = 'waiting_proof'
     and not exists (select from pipeline.d74_proof_claims k where (k.job_id, k.field, k.reporting_year) = (i.job_id, i.field, i.reporting_year) and k.state = 'claimed');
  -- refused proofs wake only when their D74 judgement key changed
  with h as (
    select i.id from pipeline.admit_ready_items i
     where i.state = 'held' and i.row_number is not null and i.reporting_year = v_year
       and i.reason = any (security.d74_write_refusal_reasons_v1())
       and coalesce(i.checked_at, i.updated_at) < now() - make_interval(mins => security.pipeline_num_v1('admit.held_recheck_minutes', 30)::integer)
     order by coalesce(i.checked_at, i.updated_at), i.id
     limit security.pipeline_num_v1('admit.held_checks_per_run', 50)::integer
     for update skip locked
  ), k as (
    select i.id, j.judgement_key is distinct from security.d74_judgement_key_v1(i.provider_id, i.job_id, i.field, i.reporting_year, i.evidence_id,
                                                                                i.row_number, i.course_id, i.quote) changed
      from h join pipeline.admit_ready_items i on i.id = h.id
      left join pipeline.d74_row_judgements j
        on (j.provider_id, j.field, j.reporting_year, j.evidence_id, j.row_number) = (i.provider_id, i.field, i.reporting_year, i.evidence_id, i.row_number)
  ), u as (
    update pipeline.admit_ready_items i set state = case when k.changed then 'ready' else 'held' end, checked_at = now(), updated_at = now(),
           next_at = null, run_id = case when k.changed then null else i.run_id end, offers = case when k.changed then 0 else i.offers end
      from k where i.id = k.id
    returning k.changed
  )
  select count(*) filter (where changed) into v_woken from u;

  -- 3. the course of a proof without one (the one course bound to its own stored page); proofs of courses holding the field are left to
  --    the sweeping writers (refresh and correction)
  with n as (
    select i.id, i.evidence_id, i.provider_id, i.job_id, i.field, i.source from pipeline.admit_ready_items i
     where i.state = 'ready' and i.course_id is null and not i.course_checked
     order by i.id limit security.pipeline_num_v1('admit.ready_course_reads_per_run', 500)::integer
     for update skip locked
  ), c as (
    -- s1952 Engine-IntakeRowIdentity: an intake proof ordinal takes the course the writer itself resolves for its page (the course code
    -- the job's own reading printed, matched to exactly one active course of the university, as security.d74_course_pages_v1 does),
    -- never the page's single bound course. No match, or a contradictory one, stays unresolved. Other proofs are unchanged.
    select n.id,
           case when n.field = 'intakes' and n.source = 'proved_row' then
             (select (array_agg(distinct cc.id))[1]
                from pipeline.reader_job_item_results x
                join catalogue.course_registrations cr on lower(cr.scheme) = 'cricos' and upper(btrim(cr.registration_code)) = upper(x.output->>'cricos')
                join catalogue.courses cc on cc.id = cr.course_id and cc.provider_id = n.provider_id and cc.lifecycle_status = 'active'
               where x.job_id = n.job_id and x.evidence_id = n.evidence_id and x.status = 'ok'
              having count(distinct cc.id) = 1)
           else (select case when count(distinct p.course_id) = 1 then min(p.course_id::text)::uuid end
                   from pipeline.coverage_course_pages p where p.evidence_id = n.evidence_id and p.status = 'bound') end course_id
      from n
  )
  update pipeline.admit_ready_items i set course_id = c.course_id, course_checked = true, updated_at = now() from c where i.id = c.id;
  get diagnostics v_resolved = row_count;
  with p as (
    select i.id from pipeline.admit_ready_items i
     where i.state = 'ready' and i.course_id is not null and i.reporting_year = v_year
       and not security.admit_field_missing_v1(i.course_id, i.field, i.reporting_year)
     order by i.id limit security.pipeline_num_v1('admit.ready_park_per_run', 2000)::integer
     for update skip locked
  )
  update pipeline.admit_ready_items i set state = 'not_lacking', reason = 'FIELD_HELD_LEFT_TO_SWEEP', settled_by = 'writer_state', checked_at = now(), updated_at = now()
    from p where i.id = p.id;
  get diagnostics v_parked = row_count;

  -- 4. jobs with an open page-proof claim are not offered: their proofs wait for the claim to close (no repeated request)
  with w as (
    update pipeline.admit_ready_items i set state = 'waiting_proof', reason = 'PROOF_CHECKPOINT_PENDING', settled_by = 'proof_wait', updated_at = now()
     where i.state = 'ready' and i.reporting_year = v_year
       and exists (select from pipeline.d74_proof_claims k where (k.job_id, k.field, k.reporting_year) = (i.job_id, i.field, i.reporting_year) and k.state = 'claimed')
    returning i.job_id, i.field
  )
  select count(distinct (job_id, field)) into v_waiting from w;

  -- 5. selection: round one gives each field with ready proofs one job (the order rotates each run); within a field newly proven proofs of
  --    courses lacking the field come first. Round two spends the spare slots on the backfill, oldest first, then anything else ready.
  for g in
  with grp as (
    select i.provider_id, i.job_id, i.field,
           count(*) filter (where i.course_id is not null) lacking, count(*) filter (where not i.backfilled) fresh,
           min(i.proof_at) filter (where not i.backfilled) fresh_oldest, min(i.proof_at) oldest
      from pipeline.admit_ready_items i
     where i.state = 'ready' and i.reporting_year = v_year and (i.next_at is null or i.next_at <= now())
     group by 1, 2, 3
  ), ok as (
    select gr.* from grp gr
      join catalogue.providers p on p.id = gr.provider_id and p.lifecycle_status = 'active'
      join ref.countries country on country.id = p.country_id and country.iso_alpha2 = any (v_countries)
      join ref.provider_types typ on typ.id = p.provider_type_id and typ.code in ('university', 'university_college')
     where security.d74_write_stop_v1(gr.provider_id, gr.field, v_year) is null and security.engine_pick_ok_v1(gr.provider_id)
  ), r1 as (
    select distinct on (ok.field) ok.*, array_position(v_order, ok.field) fo
      from ok order by ok.field, (ok.fresh > 0 and ok.lacking > 0) desc, (ok.fresh > 0) desc, (ok.lacking > 0) desc, ok.fresh_oldest nulls last, ok.oldest, ok.job_id
  ), r2 as (
    select ok.* from ok where (ok.job_id, ok.field) not in (select job_id, field from r1)
     order by (ok.fresh = 0) desc, ok.oldest, (ok.lacking > 0) desc, ok.job_id
     limit greatest(0, v_slots - (select count(*) from r1))
  )
  select row_number() over (order by k, fo)::integer ord, x.* from (
    select 1 k, r1.fo, r1.provider_id, r1.job_id, r1.field, r1.lacking::integer lacking, r1.fresh::integer fresh from r1 where r1.fo <= v_slots
    union all
    select 2, 99, r2.provider_id, r2.job_id, r2.field, r2.lacking::integer, r2.fresh::integer from r2) x
  order by 1
  loop
    exit when clock_timestamp() >= v_cutoff;
    v_left := security.run_remaining_seconds_v1();
    v_exp := coalesce((select t.max_ms / 1000.0 from pipeline.admit_ready_job_timings t where (t.job_id, t.field, t.reporting_year) = (g.job_id, g.field, v_year)),
                      security.admit_job_expected_seconds_v1(g.job_id, g.field, v_year));
    if v_left is not null and v_left - v_margin < v_exp then
      v_deferred := v_deferred + 1;
      perform security.admit_stage_trace_v1(v_run, 'deferred_time', g.provider_id, g.job_id, g.field, v_year,  -- s1954: why a selected job was passed over
        jsonb_build_object('rank', g.ord, 'left_s', round(v_left, 1), 'margin_s', v_margin, 'estimate_s', round(v_exp, 1), 'lacking', g.lacking, 'fresh', g.fresh));
      continue;
    end if;  -- the next field is served instead
    update pipeline.admit_ready_items i set state = 'claimed', run_id = v_run, selected_at = coalesce(i.selected_at, clock_timestamp()),
           attempts = i.attempts + 1, offers = i.offers + 1, updated_at = now()
     where i.state = 'ready' and (i.provider_id, i.job_id, i.field, i.reporting_year) = (g.provider_id, g.job_id, g.field, v_year)
       and (i.next_at is null or i.next_at <= now());
    get diagnostics v_cj = row_count;
    continue when v_cj = 0;
    v_claimed := v_claimed + v_cj;
    v_jobs := v_jobs + 1;
    v_taken := jsonb_set(v_taken, array[g.field], to_jsonb(coalesce((v_taken->>g.field)::int, 0) + 1));
    v_t0 := clock_timestamp();
    begin
      perform set_config('admit.scope', v_run::text, true);
      r := security.d74_job_batches_v1(g.provider_id, g.job_id, g.field, v_year, v_rows, v_cutoff);
      perform set_config('admit.scope', '', true);
    exception when others then
      perform set_config('admit.scope', '', true);
      r := jsonb_build_object('state', 'error', 'reason', 'WRITER_ERROR: ' || left(sqlerrm, 180));
    end;
    v_ms := round(extract(epoch from clock_timestamp() - v_t0) * 1000)::integer;
    insert into pipeline.admit_ready_job_timings as t (job_id, field, reporting_year, last_ms, max_ms)
    values (g.job_id, g.field, v_year, v_ms, v_ms)
    on conflict (job_id, field, reporting_year) do update set max_ms = greatest(excluded.last_ms, t.last_ms), last_ms = excluded.last_ms,
       runs = t.runs + 1, last_at = now();
    v_ids := array(select x::uuid from jsonb_array_elements_text(coalesce(r->'batch_ids', '[]'::jsonb)) x);
    v_partial := r ? 'batch';  -- the writer stopped at its batch count or time limit with rows still to judge

    -- 5a. exact settlement on the proof's own dispositions in this run's batches
    with own as (
      select i.id item_id, (i.field = 'intakes' and i.ordinal is not null) exact_row, d.batch_id, d.reason, d.receipt_id, d.row_number, d.quote, d.course_id
        from pipeline.admit_ready_items i
        join pipeline.d74_row_dispositions d on d.batch_id = any (v_ids) and d.evidence_id = i.evidence_id
                                            and (i.course_id is null or d.course_id = i.course_id)
                                            and (i.field <> 'intakes' or i.ordinal is null or d.row_number = i.ordinal)
       where i.run_id = v_run and i.state = 'claimed' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field)
    ), per as (
      select o.item_id, bool_and(o.exact_row) exact_row, count(*) n, count(distinct o.course_id) courses,
             array_agg(o.receipt_id order by o.receipt_id) filter (where o.receipt_id is not null) receipts,
             (array_agg(o.batch_id order by o.receipt_id nulls last, o.batch_id))[1] batch_id,
             (array_agg(o.reason order by o.receipt_id nulls last, o.reason))[1] reason,
             bool_and(o.reason = 'FIELD_ALREADY_FILLED') all_filled,
             (array_agg(o.row_number order by o.row_number))[1] row_number, (array_agg(o.quote order by o.row_number))[1] quote,
             (array_agg(o.course_id order by o.course_id))[1] course_id
        from own o group by o.item_id
    ), u as (
      update pipeline.admit_ready_items i set
             state = case when p.n > 1 and p.courses = 1 and not p.exact_row then 'held'
                          when p.receipts is not null then 'written' when p.all_filled then 'already_filled' else 'held' end,
             reason = case when p.n > 1 and p.courses = 1 and not p.exact_row then 'SETTLEMENT_AMBIGUOUS' else p.reason end,
             receipt_ids = case when p.n > 1 and p.courses = 1 and not p.exact_row then null else p.receipts end,
             receipt_id = case when p.n > 1 and p.courses = 1 and not p.exact_row then null else p.receipts[1] end,
             receipt_at = case when p.receipts is not null and not (p.n > 1 and p.courses = 1 and not p.exact_row) then clock_timestamp() end,
             batch_id = p.batch_id, row_number = p.row_number, quote = p.quote,
             course_id = coalesce(i.course_id, case when p.courses = 1 then p.course_id end),
             settled_by = 'own_disposition', checked_at = now(), updated_at = now()
        from per p where i.id = p.item_id
      returning cardinality(i.receipt_ids) w
    )
    select coalesce(sum(w), 0) into v_n from u;
    v_written := v_written + v_n;

    -- 5b. proofs with no disposition of their own in this run
    if r->>'reason' = 'PROOF_CHECKPOINT_PENDING' then
      update pipeline.admit_ready_items i set state = 'waiting_proof', reason = 'PROOF_CHECKPOINT_PENDING', settled_by = 'proof_wait', run_id = null,
             checked_at = now(), updated_at = now()
       where i.run_id = v_run and i.state = 'claimed' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field);
    elsif r->>'state' in ('busy', 'error') then
      update pipeline.admit_ready_items i set state = case when i.offers >= v_max_offers then 'held' else 'ready' end,
             reason = case when i.offers >= v_max_offers then 'WRITER_' || upper(r->>'state') || '_AFTER_RETRIES' else r->>'reason' end,
             next_at = now() + make_interval(secs => least(600, 30 * i.offers)), run_id = null, settled_by = 'writer_state', checked_at = now(), updated_at = now()
       where i.run_id = v_run and i.state = 'claimed' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field);
    elsif r->>'state' = 'held' then
      update pipeline.admit_ready_items i set state = 'held', reason = r->>'reason', settled_by = 'writer_state', checked_at = now(), updated_at = now()
       where i.run_id = v_run and i.state = 'claimed' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field);
    elsif v_partial then
      update pipeline.admit_ready_items i set state = case when i.offers >= v_max_offers then 'held' else 'ready' end,
             reason = case when i.offers >= v_max_offers then 'CONTINUATION_LIMIT' else 'CONTINUES_NEXT_RUN' end,
             run_id = null, settled_by = 'continuation', checked_at = now(), updated_at = now()
       where i.run_id = v_run and i.state = 'claimed' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field);
    else
      -- a complete pass left the proof untouched: its latest earlier judgement on the same page and course (and row, for an ordinal) decides
      with prior as (
        select i.id item_id, pj.reason, pj.row_number, pj.quote
          from pipeline.admit_ready_items i
          left join lateral (
            select d.reason, d.row_number, d.quote from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
             where d.evidence_id = i.evidence_id and b.field = i.field and b.reporting_year = i.reporting_year and b.provider_id = i.provider_id
               and (i.course_id is null or d.course_id = i.course_id) and (i.field <> 'intakes' or i.ordinal is null or d.row_number = i.ordinal)
             order by b.created_at desc limit 1) pj on true
         where i.run_id = v_run and i.state = 'claimed' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field)
      )
      update pipeline.admit_ready_items i set
             state = case when p.reason is null then 'judged' when p.reason = 'FIELD_ALREADY_FILLED' then 'already_filled' else 'held' end,
             reason = coalesce(p.reason, 'NO_ROW_OFFERED'), row_number = coalesce(i.row_number, p.row_number), quote = coalesce(i.quote, p.quote),
             settled_by = 'prior_judgement', checked_at = now(), updated_at = now()
        from prior p where i.id = p.item_id;
    end if;
    -- s1954 Engine-AdmissionStageTrace: what the writer was given and returned for this job, and how its claimed proofs were settled
    perform security.admit_stage_trace_v1(v_run, 'offer', g.provider_id, g.job_id, g.field, v_year,
      jsonb_build_object('rank', g.ord, 'left_s', round(v_left, 1), 'estimate_s', round(v_exp, 1), 'claimed', v_cj, 'rows_per_batch', v_rows,
        'writer_state', r->>'state', 'writer_reason', r->>'reason', 'batches', r->'batches', 'batch_ids', r->'batch_ids', 'partial', v_partial, 'ms', v_ms,
        'written', v_n,
        'settled', (select coalesce(jsonb_object_agg(k, n), '{}'::jsonb) from (
                      select coalesce(i.settled_by, 'unsettled') || ':' || coalesce(i.reason, '-') k, count(*) n from pipeline.admit_ready_items i
                       where i.run_id = v_run and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field) group by 1) x),
        'items', (select coalesce(jsonb_agg(i.id order by i.id), '[]'::jsonb) from (
                    select i.id from pipeline.admit_ready_items i where i.run_id = v_run and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field)
                     order by i.id limit security.pipeline_num_v1('trace.admission_items_per_offer', 50)::integer) i)));
    v_out := v_out || jsonb_build_array(jsonb_build_object('provider_id', g.provider_id, 'job_id', g.job_id, 'field', g.field, 'lacking', g.lacking,
                                                           'fresh', g.fresh, 'state', r->>'state', 'reason', r->>'reason', 'batches', r->'batches',
                                                           'partial', v_partial, 'ms', v_ms, 'claimed', v_cj, 'written', v_n));
  end loop;

  update pipeline.admit_ready_runs set ms = round(extract(epoch from clock_timestamp() - v_started) * 1000)::integer, validated = v_validated,
         woken = v_woken, resolved = v_resolved, parked = v_parked, jobs = v_jobs, deferred_time = v_deferred, claimed = v_claimed, written = v_written,
         waiting_passed = v_waiting, fields = jsonb_build_object('order', to_jsonb(v_order), 'taken', v_taken)
   where id = v_run;
  return jsonb_build_object('ready', jsonb_build_object('run', v_run, 'order', to_jsonb(v_order), 'validated', v_validated, 'woken', v_woken,
                                                        'resolved', v_resolved, 'parked', v_parked, 'waiting_passed', v_waiting, 'jobs', v_jobs,
                                                        'deferred_time', v_deferred, 'claimed', v_claimed, 'written', v_written, 'work', v_out));
end $f$;

create or replace function security.admission_item_diagnose_v1(p_item bigint)
returns jsonb language plpgsql stable security definer set search_path = '' as $d$
-- s1954 Engine-AdmissionStageTrace: one queue key measured now against the writer, in the writer's own order. Read only; rank 6.
-- Codes are public course codes; no quote, page text or value is returned.
declare
  i record; v_code text; v_proofs jsonb; v_mine jsonb; v_prior jsonb; v_same jsonb; v_jud jsonb; v_verdict text; v_why text; v_owner text; v_next text;
  v_pages integer; v_cap integer := greatest(1, security.pipeline_num_v1('trace.admission_diagnose_rows', 50)::integer);
begin
  if auth.uid() is null or coalesce(security.current_role_rank(), 0) < 6 then
    raise exception using errcode = '42501', message = 'Access to admission diagnostics is not permitted';
  end if;
  select * into i from pipeline.admit_ready_items where id = p_item;
  if not found then return jsonb_build_object('kind', 'diagnose', 'trace', 'ar:' || p_item, 'found', false); end if;
  v_code := (select c.course_code from catalogue.courses c where c.id = i.course_id);
  -- the writer's pages for this job now, and its rows on this page (intakes: security.d74_intake_proofs_v1, the writer's own input)
  if i.field = 'intakes' then
    select count(*) into v_pages from security.d74_course_pages_v1(i.provider_id, i.job_id) p where p.evidence_id = i.evidence_id;
    select coalesce(jsonb_agg(jsonb_build_object('row', p.row_number, 'course', (select c.course_code from catalogue.courses c where c.id = p.course_id), 'reason', p.reason) order by p.row_number), '[]'::jsonb)
      into v_proofs from (select * from security.d74_intake_proofs_v1(i.provider_id, i.job_id, i.reporting_year) p where p.evidence_id = i.evidence_id order by p.row_number limit v_cap) p;
    v_mine := (select x from jsonb_array_elements(v_proofs) x where (x->>'row')::bigint = i.ordinal limit 1);
  end if;
  -- every earlier writer decision on this page for this university, field and year, newest first, and the row's last judgement (A11)
  select coalesce(jsonb_agg(jsonb_build_object('row', x.row_number, 'course', x.code, 'reason', x.reason, 'receipt', x.receipt_id is not null, 'same_job', x.job_id = i.job_id,
                                               'at', x.created_at) order by x.created_at desc), '[]'::jsonb)
    into v_prior from (select d.row_number, (select c.course_code from catalogue.courses c where c.id = d.course_id) code, d.reason, d.receipt_id, b.job_id, b.created_at
                         from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
                        where d.evidence_id = i.evidence_id and b.provider_id = i.provider_id and b.field = i.field and b.reporting_year = i.reporting_year
                        order by b.created_at desc limit v_cap) x;
  v_same := (select x from jsonb_array_elements(v_prior) x where (i.ordinal is null or (x->>'row')::bigint = i.ordinal) and (x->>'same_job')::boolean limit 1);
  select to_jsonb(j) - 'provider_id' - 'judgement_key' into v_jud from pipeline.d74_row_judgements j
   where (j.provider_id, j.field, j.reporting_year, j.evidence_id) = (i.provider_id, i.field, i.reporting_year, i.evidence_id) and (i.ordinal is null or j.row_number = i.ordinal);
  -- the first failed transition, in the writer's order
  if coalesce(i.offers, 0) = 0 then
    v_verdict := 'writer_never_called'; v_why := 'the key was never offered to the writer'; v_owner := 'S1-Build'; v_next := 'see the cohort read: never-picked conditions';
  elsif i.field <> 'intakes' then
    v_verdict := 'not_measured'; v_why := 'this read measures the intake writer only'; v_owner := 'S1-Build'; v_next := 'extend to this field';
  elsif v_pages = 0 then
    v_verdict := 'page_not_in_writer_scope'; v_why := 'the writer''s pages for this job (security.d74_course_pages_v1) do not include this page now, so it is never written';
    v_owner := 'S1-Build'; v_next := 'compare the writer''s page scope with the queue''s; a configuration gap goes to its UniFinder owner';
  elsif jsonb_array_length(v_proofs) = 0 then
    v_verdict := 'page_has_no_writer_rows'; v_why := 'the page is in scope but the writer reads no intake rows on it for this year';
    v_owner := 'S1-Build'; v_next := 'compare the reader''s proved rows with the writer''s calendar rows for the year';
  elsif v_mine is null then
    v_verdict := 'row_number_not_in_writer_rows'; v_why := 'the writer numbers the rows of this page differently: no writer row has the queued ordinal';
    v_owner := 'S1-Build'; v_next := 'named engine scope: settle intake proofs on the writer''s row identity';
  elsif v_mine->>'course' is distinct from v_code then
    v_verdict := 'writer_row_for_other_course'; v_why := 'the writer resolves this row to ' || coalesce(v_mine->>'course', 'no course');
    v_owner := 'S1-Build'; v_next := 'identity: queue and writer disagree on the course';
  elsif v_same is not null then
    v_verdict := 'row_already_decided_earlier'; v_why := 'the writer skips a row it decided in an earlier batch of this job (' || coalesce(v_same->>'reason', '-') || ' for ' || coalesce(v_same->>'course', 'no course') || ')';
    v_owner := 'S1-Build'; v_next := 'settlement should read that earlier decision; if it is for another course, identity';
  else
    v_verdict := 'row_eligible_not_yet_decided'; v_why := 'the writer would read this row (' || coalesce(v_mine->>'reason', '-') || ') and has not decided it yet';
    v_owner := 'S1-Build'; v_next := 'the next offer decides it; if it keeps failing, the batch stops before the row';
  end if;
  return jsonb_build_object('kind', 'diagnose', 'trace', 'ar:' || i.id, 'found', true, 'as_of', now(),
    'key', jsonb_build_object('field', i.field, 'year', i.reporting_year, 'course', v_code, 'ordinal', i.ordinal, 'state', i.state, 'reason', i.reason,
                              'settled_by', i.settled_by, 'offers', i.offers, 'attempts', i.attempts, 'run', i.run_id, 'source', i.source),
    'writer_pages_with_this_page', v_pages, 'writer_rows_on_page', v_proofs, 'writer_row_for_ordinal', v_mine,
    'earlier_decisions_on_page', v_prior, 'row_judgement', v_jud,
    'first_failed', v_verdict, 'why', v_why, 'owner', v_owner, 'next', v_next);
end $d$;
revoke all on function security.admission_item_diagnose_v1(bigint) from public, anon, authenticated, service_role;
do $r$ begin
  if (select md5(prosrc) from pg_proc where oid = 'security.admit_ready_tick_v1()'::regprocedure) <> '482f964846bc5776860e735c763bb2e4'
     or (select md5(prosrc) from pg_proc where oid = 'security.admission_item_diagnose_v1(bigint)'::regprocedure) <> '3dde24b1d9fbd14ee46c340b82af5b73' then
    raise exception 'rollback: read-back failed'; end if;
end $r$;
commit;
