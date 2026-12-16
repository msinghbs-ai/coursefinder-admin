-- ECB-1 (a) "slot busy" (S2-Build-Reader, offline, 16 Dec 2026). A fragment for S1-Build to place in the ECB migration; not a migration by itself.
-- 1. public.svc_reader_job_wait_v1: a job the gateway answered SLOT_BUSY keeps its slot and its claim and goes back to the existing dispatch queue. It
--    is not failed. A job that has started, has no queue row, or has used its sends is refused here, and the caller ends it as before.
-- 2. security.reader_dispatch_tick_v1: a waiting job is not settled as opened while it waits, and is sent again first, outside the free-slot count,
--    because it already holds its slot (otherwise sixteen waiting jobs would block each other for good).
-- No new job, setting, table, column or spend.
create or replace function public.svc_reader_job_wait_v1(p_job uuid, p_error text)
returns jsonb language plpgsql security definer set search_path = '' as $fn$
declare j pipeline.reader_jobs%rowtype; v_attempts int; v_max int := security.pipeline_num_v1('reader.dispatch_max_attempts', 30)::int;
begin
  if current_user <> 'postgres' and coalesce(auth.role(), '') <> 'service_role' then raise exception 'service_role required' using errcode = '42501'; end if;
  if p_error is distinct from 'SLOT_BUSY' then return jsonb_build_object('ok', false, 'code', 'NOT_A_WAIT'); end if;
  select * into j from pipeline.reader_jobs x where x.id = p_job for update;
  if j.id is null or j.state <> 'open' or j.items_done > 0 then return jsonb_build_object('ok', false, 'code', 'JOB_NOT_WAITING'); end if;
  select q.attempts into v_attempts from pipeline.reader_dispatch_queue q where q.job_id = p_job for update;
  if v_attempts is null then return jsonb_build_object('ok', false, 'code', 'NOT_QUEUED'); end if;
  if v_attempts >= v_max then return jsonb_build_object('ok', false, 'code', 'SENDS_USED'); end if;
  update pipeline.reader_dispatch_queue set state = 'queued', last_answer = coalesce(last_answer, '{}'::jsonb) || jsonb_build_object('slot_wait', true, 'waited_at', now())
   where job_id = p_job;
  update pipeline.reader_jobs set heartbeat_at = now() where id = p_job;  -- alive: the silent-job sweep restarts only a job nobody is sending
  return jsonb_build_object('ok', true, 'attempts', v_attempts);
end $fn$;
revoke all on function public.svc_reader_job_wait_v1(uuid, text) from public, anon, authenticated;
grant execute on function public.svc_reader_job_wait_v1(uuid, text) to service_role;
comment on function public.svc_reader_job_wait_v1(uuid, text) is 'ECB-1: a reader job the gateway answered SLOT_BUSY keeps its slot and returns to the dispatch queue instead of failing.';

do $edit$
declare v text := pg_get_functiondef('security.reader_dispatch_tick_v1(integer)'::regprocedure); e text[]; v_n int;
begin
  foreach e slice 1 in array array[
    [$a$    from pipeline.reader_jobs j where j.id = q.job_id and q.state in ('queued', 'dispatched');$a$,
     $b$    from pipeline.reader_jobs j where j.id = q.job_id and q.state in ('queued', 'dispatched')
     and not (j.state = 'open' and coalesce((q.last_answer->>'slot_wait')::boolean, false));  -- ECB-1: still waiting for its own slot$b$],
    [$a$  for r in select q.job_id, q.body from pipeline.reader_dispatch_queue q where q.state = 'queued'
$a$,
     $b$  -- ECB-1: a job waiting for the slot it already holds is sent again first; it needs no other slot
  for r in select q.job_id, q.body from pipeline.reader_dispatch_queue q join pipeline.reader_jobs j on j.id = q.job_id and j.state = 'open'
            where q.state = 'queued' and coalesce((q.last_answer->>'slot_wait')::boolean, false) order by q.queued_at, q.job_id for update of q skip locked loop
    perform pipeline.svc_pilot_submit_nonce('ondemand-reader-callback', r.body);
    update pipeline.reader_dispatch_queue set state = 'dispatched', attempts = attempts + 1, dispatched_at = now() where job_id = r.job_id;
    v_sent := v_sent + 1;
  end loop;
  for r in select q.job_id, q.body from pipeline.reader_dispatch_queue q where q.state = 'queued' and not coalesce((q.last_answer->>'slot_wait')::boolean, false)
$b$]] loop
    v_n := (length(v) - length(replace(v, e[1], ''))) / length(e[1]);
    if v_n <> 1 then raise exception 'ECB-1: an edit of security.reader_dispatch_tick_v1 is found % times, not once', v_n; end if;
    v := replace(v, e[1], e[2]);
  end loop;
  execute v;
end $edit$;
