
-- ===================================================================================================================================
-- CF-247 s1939 CORRECTED RELEASE CHECKS (prepared 13 Dec 2026; NOT RUN: these call the tick and so hold the live tick lock while they run;
-- they run only inside the release dry run that the Platform Admin approves by name). Appended after the patched candidate in one
-- rolled-back transaction. Outbound effects are stubbed; svc_ondemand_submit_v1 is stubbed per case so no reader job is created.
--   C1 empty submission  : the submit answers with no job for the page   -> not_attached, attempt 1, 2, 3 -> parked (capped)
--   C2 refused submission: the submit raises                            -> failed_backoff, attempt 1, 2, 3 -> parked (capped)
--   C3 shared page, owner complete: read_needed says already filled     -> receipt skipped_filled, every target skipped_unresolved,
--                                                                          never read or filled; reopens when the page needs a read
--   (C3 runs as mode 'skip': a page whose owner already passes the fee, intake and English test)
--   C4 waiter rotation (run by the SS-Programme-Control boundary fixture, which passed 13 Dec 11:36, run 49046558313): settlement takes the least recently checked receipt first and keeps the attempt clock (updated_at)
-- ===================================================================================================================================
set local statement_timeout = '90s';
create temp table s1939c_out (r text);
create or replace function security.reader_dispatch_tick_v1(p_batch integer) returns jsonb language sql as $$ select '{"stub":true}'::jsonb $$;
create or replace function pipeline.svc_pilot_submit_nonce(p_function text, p_body jsonb default '{}'::jsonb) returns bigint language sql as $$ select 0::bigint $$;
create or replace function security.declared_view_capture_v1(p_provider uuid, p_course uuid, p_link text, p_year integer, p_by text) returns jsonb language sql as $$ select '{"skipped":"stub"}'::jsonb $$;
create table pg_temp.s1939c_mode (m text);
insert into pg_temp.s1939c_mode values ('empty');
-- the submit stub: 'empty' answers with no job; 'refuse' raises (same signature as the live service)
create or replace function public.svc_ondemand_submit_v1(p_provider uuid, p_route text, p_evidence uuid[] default null, p_pilot_tag text default null,
  p_mapping jsonb default null, p_fee_year integer default null, p_reason text default null, p_reader_version text default null, p_providers uuid[] default null)
returns jsonb language plpgsql as $$
begin
  if (select m from pg_temp.s1939c_mode) = 'refuse' then raise exception 's1939 release check: submit refused'; end if;
  return jsonb_build_object('jobs', '[]'::jsonb, 'items', cardinality(p_evidence), 'reuse_jobs', '[]'::jsonb, 'already_queued_jobs', '[]'::jsonb);
end $$;

do $c$
declare o jsonb := '{}'::jsonb; p record; k text; i int; v_mode text;
begin
  -- isolation (rolled back): nothing else due; one queue_read pair whose page still needs a read
  update pipeline.gap_controller_state set checked_at = now() where reporting_year = 2027 and checked_at < now() - interval '24 hours';
  update pipeline.gap_controller_state set fingerprint = 'held-by-check' where reporting_year = 2027 and fingerprint = 'retry';
  foreach v_mode in array array['empty', 'refuse', 'skip'] loop
    update pg_temp.s1939c_mode set m = case when v_mode = 'refuse' then 'refuse' else 'empty' end;
    select g.course_id, g.attribute, (g.executed->>'queued')::uuid ev into p from pipeline.gap_controller_state g
     where g.reporting_year = 2027 and g.action = 'queue_read' and g.executed ? 'queued'
       and ((security.read_needed_v1((g.executed->>'queued')::uuid, 'fields_v1')->>'decision') = 'already_filled_skip') = (v_mode = 'skip')
       and not exists (select 1 from pipeline.gap_read_receipts rr where rr.evidence_id = (g.executed->>'queued')::uuid)
     order by g.provider_id, g.course_id limit 1;
    for i in 1..case when v_mode = 'skip' then 1 else 3 end loop
      update pipeline.gap_controller_state set fingerprint = 'retry' where course_id = p.course_id and attribute = p.attribute and reporting_year = 2027;
      perform security.gap_controller_tick_v2(50, 40, 300);
      select contract_key into k from pipeline.gap_read_receipts where evidence_id = p.ev order by updated_at desc limit 1;
      o := o || jsonb_build_object(v_mode || '_' || i, (select jsonb_build_object('state', state, 'attempts', attempts, 'reason', reason)
                                                     from pipeline.gap_read_receipts where contract_key = k));
      update pipeline.gap_read_receipts set next_eligible_at = clock_timestamp() - interval '1 minute' where contract_key = k and state <> 'parked';
      perform security.gap_read_settle_v1(5000);
    end loop;
    o := o || jsonb_build_object(v_mode || '_pair', (select jsonb_build_object('fingerprint', fingerprint, 'executed', executed) from pipeline.gap_controller_state where course_id = p.course_id and attribute = p.attribute and reporting_year = 2027));
    o := o || jsonb_build_object(v_mode || '_targets', (select jsonb_object_agg(outcome, c) from (select outcome, count(*) c from pipeline.gap_read_targets where contract_key = k group by 1) z));
  end loop;
  insert into pg_temp.s1939c_out values (o::text);
end $c$;
