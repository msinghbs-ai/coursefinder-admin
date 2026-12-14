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
begin
  if p_kind is null or p_kind not in ('batch', 'recheck') then
    return jsonb_build_object('ok', false, 'code', 'UNKNOWN_KIND', 'kind', p_kind);
  end if;
  for i in 1 .. v_n loop
    -- s1666: start another run only while the firing is inside its time budget
    if i > 1 and extract(epoch from (clock_timestamp() - v_t0)) >= v_budget then v_stop := 'time_budget'; exit; end if;
    -- PR-A A12: and only when the longest run so far would still end inside it (a run cannot be stopped part way without changing what it validates)
    if i > 1 and extract(epoch from (clock_timestamp() - v_t0)) + v_longest >= v_budget then v_stop := 'predicted_overrun'; exit; end if;
    v_run_t0 := clock_timestamp();
    r := security.pilot_write_validator_run_v1(p_kind);
    v_longest := greatest(v_longest, extract(epoch from (clock_timestamp() - v_run_t0)));
    v_runs := v_runs || jsonb_build_object('run', r->'run', 'ok', r->'ok', 'code', r->>'code', 'state', r->>'state',
                                           'validated', r->'validated', 'deferred', r->'result'->'deferred', 'errors', r->'errors');
    exit when not coalesce((r->>'ok')::boolean, false);  -- refused (R1 RUN_IN_PROGRESS, R5 NOT_QUALIFIED): stop
    exit when coalesce((r->>'validated')::int, 0) = 0 and coalesce((r->'result'->>'deferred')::int, 0) = 0;  -- nothing left
  end loop;
  return jsonb_build_object('ok', true, 'kind', p_kind, 'runs', v_runs, 'elapsed_ms', round(extract(epoch from (clock_timestamp() - v_t0)) * 1000), 'stopped_for', v_stop,
                            'longest_run_ms', round(v_longest * 1000));
end $function$;
