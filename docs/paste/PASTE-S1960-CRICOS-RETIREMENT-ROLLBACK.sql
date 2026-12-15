-- PASTE-S1960-CRICOS-RETIREMENT-ROLLBACK.sql: rollback of CF-247 s1960 (Engine-CRICOSRetirementTimeout). Platform Admin to run only if s1960 must be withdrawn.
-- Switches the layer1-departures-worker job off and restores the reviewed pre-s1960 bodies of security.admin_layer1_approve_departures_v1
-- (synchronous; md5 b60ee076…) and security.sync_priority_enqueue_v1 (md5 1108a434…). Nothing is dropped or deleted: pipeline.layer1_departure_approvals,
-- security.layer1_departure_targets_v1 and the audit events stay as history. Do not run while an approval is 'processing'.
begin;
do $chk$ begin
  if exists (select 1 from pipeline.layer1_departure_approvals where status = 'processing') then raise exception 'an approval is processing; wait for it to finish'; end if;
end $chk$;
select cron.alter_job((select jobid from cron.job where jobname = 'layer1-departures-worker'), active := false);
update pipeline.layer1_run_plans p set departures_status = 'held'
 where p.departures_status = 'approved' and exists (select 1 from pipeline.layer1_departure_approvals a where a.run_id = p.run_id and a.status = 'approved');
update pipeline.layer1_departure_approvals set status = 'failed', last_error = 'ROLLED_BACK: s1960 withdrawn before the apply', finished_at = now(), updated_at = now() where status = 'approved';
CREATE OR REPLACE FUNCTION security.admin_layer1_approve_departures_v1(p_run_id uuid, p_reason text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'security', 'pipeline'
AS $function$
declare v_rank int; v_result jsonb;
begin
  if auth.uid() is null then raise exception 'authentication required' using errcode='42501'; end if;
  select security.current_role_rank() into v_rank; if coalesce(v_rank,0)<6 then raise exception 'platform_admin role required' using errcode='42501'; end if;
  if length(trim(coalesce(p_reason,'')))<5 then raise exception 'reason required' using errcode='22023'; end if;
  if not exists (select 1 from pipeline.layer1_run_plans where run_id=p_run_id and departures_status='held') then raise exception 'no held departures for this run' using errcode='55000'; end if;
  v_result:=security.layer1_plan_finish_v1(p_run_id,true,auth.uid());
  update pipeline.layer1_run_queue set result=coalesce(result,'{}'::jsonb)||jsonb_build_object('departures',v_result||jsonb_build_object('reason',left(p_reason,300))),updated_at=now() where id=p_run_id;
  return v_result;
end $function$
;
CREATE OR REPLACE FUNCTION security.sync_priority_enqueue_v1()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
begin
  begin
    if tg_table_schema = 'pipeline' and tg_table_name = 'admin_control_events' then
      insert into pipeline.sync_priority_events (course_id, lane, reason)
      select distinct (n.detail->>'course_id')::uuid, 0, left('receipt:' || coalesce(n.action, ''), 120)
        from new_rows n
       where (n.detail->>'contract' = 'pilot_write_v1' or n.action = 'pilot_write_v1') and n.detail->>'course_id' ~ '^[0-9a-f-]{36}$';
    elsif tg_table_schema = 'catalogue' and tg_table_name = 'courses' then
      insert into pipeline.sync_priority_events (course_id, lane, reason)
      select n.id, 1, 'catalogue'
        from new_rows n join old_rows o on o.id = n.id
       where (to_jsonb(n) - 'updated_at' - 'last_verified_at') is distinct from (to_jsonb(o) - 'updated_at' - 'last_verified_at');
    elsif tg_table_schema = 'search' and tg_table_name = 'course_documents' and tg_op = 'INSERT' then
      insert into pipeline.sync_priority_events (course_id, lane, reason) select n.course_id, 1, 'projection_added' from new_rows n where n.course_id is not null;
    elsif tg_table_schema = 'search' and tg_table_name = 'course_documents' and tg_op = 'UPDATE' then
      insert into pipeline.sync_priority_events (course_id, lane, reason)
      select n.course_id, 1, 'projection_changed'
        from new_rows n join old_rows o on o.course_id = n.course_id
       where (to_jsonb(n) - 'updated_at' - 'generated_at' - 'source_updated_at' - 'catalogue_generation' - 'search_tsv')
             is distinct from (to_jsonb(o) - 'updated_at' - 'generated_at' - 'source_updated_at' - 'catalogue_generation' - 'search_tsv');
    elsif tg_table_schema = 'search' and tg_table_name = 'course_documents' and tg_op = 'DELETE' then
      insert into pipeline.sync_priority_events (course_id, lane, reason) select o.course_id, 1, 'projection_removed' from old_rows o where o.course_id is not null;
    end if;
  exception when others then
    raise warning 's1625 sync priority enqueue skipped (%): %', tg_table_name, sqlerrm;
  end;
  return null;
end $function$
;
do $rb$ begin
  if (select md5(regexp_replace(prosrc, '^--[^\n]*(\n|$)', '', 'gn')) from pg_proc where oid = 'security.admin_layer1_approve_departures_v1(uuid,text)'::regprocedure) <> 'b60ee0763bfcb1e2263ae3176334d4db'
     or (select md5(regexp_replace(prosrc, '^--[^\n]*(\n|$)', '', 'gn')) from pg_proc where oid = 'security.sync_priority_enqueue_v1()'::regprocedure) <> '1108a434712fb0fce113af89ccc5962a'
  then raise exception 'rollback read-back: bodies not restored'; end if;
end $rb$;
commit;
