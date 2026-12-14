create or replace function security.pilot_write_validator_tick_v1(p_kind text)
 returns jsonb
 language plpgsql
 security definer
 set search_path to ''
as $function$
declare
  v_n integer := greatest(security.pipeline_num_v1('validator_jobs.runs_per_tick', 3)::int, 1);
  v_runs jsonb := '[]'::jsonb; r jsonb; i integer;
  v_t0 timestamptz := clock_timestamp(); v_budget numeric := security.pipeline_num_v1('validator_jobs.tick_seconds_max', 75); v_stop text;  -- s1666
  v_run_t0 timestamptz; v_longest numeric := 0;  -- PR-A A12: the longest run of this firing, in seconds
  -- s1951: each run is sized to the time left. The first run of a firing takes validator_jobs.receipts_first_run receipts; later runs take
  -- as many as the slowest measured seconds per receipt of this firing allow in validator_jobs.run_fill_percent of the time left, never more
  -- than validator_jobs.receipts_per_run_max. What each run validates, and how, is unchanged (the qualified set is not touched).
  v_first integer := greatest(security.pipeline_num_v1('validator_jobs.receipts_first_run', 20)::int, 1);
  v_cap integer := greatest(security.pipeline_num_v1('validator_jobs.receipts_per_run_max', 200)::int, 1);
  v_fill numeric := least(greatest(security.pipeline_num_v1('validator_jobs.run_fill_percent', 50), 1), 100) / 100.0;
  v_rate numeric; v_lim integer; v_secs numeric; v_did integer; v_left numeric;
begin
  if p_kind is null or p_kind not in ('batch', 'recheck') then
    return jsonb_build_object('ok', false, 'code', 'UNKNOWN_KIND', 'kind', p_kind);
  end if;
  for i in 1 .. v_n loop
    v_left := v_budget - extract(epoch from (clock_timestamp() - v_t0));
    -- s1666: start another run only while the firing is inside its time budget
    if i > 1 and v_left <= 0 then v_stop := 'time_budget'; exit; end if;
    -- s1951: the size of this run from the measured seconds per receipt
    v_lim := case when v_rate is null then least(v_first, v_cap)
                  else least(v_cap, floor(v_left * v_fill / greatest(v_rate, 0.001))::int) end;  -- fixed: a floor on the rate avoids a division by zero
    -- PR-A A12, sized: only a run predicted to end inside the budget starts
    if i > 1 and (v_lim < 1 or v_lim * coalesce(v_rate, 0) >= v_left) then v_stop := 'predicted_overrun'; exit; end if;
    v_run_t0 := clock_timestamp();
    r := security.pilot_write_validator_run_v1(p_kind, v_lim);
    v_secs := extract(epoch from (clock_timestamp() - v_run_t0));
    v_longest := greatest(v_longest, v_secs);
    v_did := coalesce((r->>'validated')::int, 0) + coalesce((r->>'errors')::int, 0) + coalesce((r->'result'->>'deferred')::int, 0);
    if v_did > 0 then v_rate := greatest(coalesce(v_rate, 0), v_secs / v_did); end if;  -- the slowest measured rate of this firing
    v_runs := v_runs || jsonb_build_object('run', r->'run', 'ok', r->'ok', 'code', r->>'code', 'state', r->>'state', 'limit', v_lim, 'seconds', round(v_secs, 2),
                                           'validated', r->'validated', 'deferred', r->'result'->'deferred', 'errors', r->'errors');
    exit when not coalesce((r->>'ok')::boolean, false);  -- refused (R1 RUN_IN_PROGRESS, R5 NOT_QUALIFIED): stop
    exit when coalesce((r->>'validated')::int, 0) = 0 and coalesce((r->'result'->>'deferred')::int, 0) = 0;  -- nothing left
  end loop;
  return jsonb_build_object('ok', true, 'kind', p_kind, 'runs', v_runs, 'elapsed_ms', round(extract(epoch from (clock_timestamp() - v_t0)) * 1000), 'stopped_for', v_stop,
                            'longest_run_ms', round(v_longest * 1000), 'seconds_per_receipt', round(v_rate, 3));
end$function$;
