-- PASTE-S1957-ROLLBACK (CF-247 s1957, UniPIM v7.4 Admission Completion). For the Platform Admin only; run in the SQL editor of fxcwkweaxjtknorudmwp.
-- Puts back the reviewed pre-s1957 text of every function s1957 edited in place (each edit reversed exactly once, comments kept):
--   security.native_fee_admit_v1, security.d74_fee_batch_v1, security.d74_intake_batch_v1, security.d74_write_refusal_reasons_v1, security.admit_ready_tick_v1, security.admit_no_decision_settle_v1.
-- The declared build key is kept, and the rolled-back bodies are declared under it, so the rollback does not judge every job again either.
-- Kept (unused once rolled back; nothing is dropped here): the s1957 helper functions, pipeline.d74_build_identity, its settings and reason rows.
-- Afterwards the s1956 rollback (PASTE-S1956-ROLLBACK.sql) may be run to return the tick to s1955.
begin;
set local lock_timeout = '5s';
create or replace function pg_temp.s1957_undo(p_fn regprocedure, p_pairs text[])
returns void language plpgsql as $fn$
declare d text := pg_get_functiondef(p_fn); i integer;
begin
  for i in 1 .. array_length(p_pairs, 1) / 2 loop
    if (length(d) - length(replace(d, p_pairs[2*i-1], ''))) / length(p_pairs[2*i-1]) <> 1 then
      raise exception 'S1957 rollback: text % of % not found exactly once (already rolled back?)', i, p_fn;
    end if;
    d := replace(d, p_pairs[2*i-1], p_pairs[2*i]);
  end loop;
  execute d;
end $fn$;

select pg_temp.s1957_undo('security.native_fee_admit_v1(jsonb,jsonb,text)'::regprocedure, array[
  $b$v_res := jsonb_build_object('outcome', 'failed', 'reason', left(sqlerrm, 200), 'sqlstate', sqlstate);  -- s1957 Engine-TransientWriteRetry$b$,
  $a$v_res := jsonb_build_object('outcome', 'failed', 'reason', left(sqlerrm, 200));$a$]);

select pg_temp.s1957_undo((select oid from pg_proc where oid = 'security.d74_fee_batch_v1'::regproc)::regprocedure, array[
  $b$'course_id',item.course_id,'source_id',source,'batch',batch,'reader_job_id',p_job,'write','insert','quote',item.quote,
            'restored',(select rf.created_at<now() from catalogue.course_fees rf where rf.id=(writer_row->>'fee_id')::uuid),  -- s1957$b$,
  $a$'course_id',item.course_id,'source_id',source,'batch',batch,'reader_job_id',p_job,'write','insert','quote',item.quote,$a$,
  $b$when writer_row->>'reason'='vet_row' then 'NATIVE_FEE_VET_ROW'
        when writer_row->>'outcome'='failed' and security.admit_write_transient_v1(writer_row->>'sqlstate')
          then security.admit_transient_reason_v1(p_provider,p_job,'fees',p_year,item.evidence_id,item.row_number)  -- s1957$b$,
  $a$when writer_row->>'reason'='vet_row' then 'NATIVE_FEE_VET_ROW'$a$,
  $b$or f.source_id=source and f.source_fee_key=upper(c.course_code)||':d74:'||p_year
            and not (f.status='superseded' and security.admit_fee_restorable_v1(p.course_id,p_year))));  -- s1957: the engine's own superseded row is restored$b$,
  $a$or f.source_id=source and f.source_fee_key=upper(c.course_code)||':d74:'||p_year));$a$,
  $b$or security.d74_row_retry_due_v1(p_provider,p_job,'fees',p_year,p.evidence_id,p.row_number,p.course_id,p.quote) or security.admit_row_rewrite_due_v1(p_provider,'fees',p_year,p.evidence_id,p.row_number,p.course_id) or$b$,
  $a$or security.d74_row_retry_due_v1(p_provider,p_job,'fees',p_year,p.evidence_id,p.row_number,p.course_id,p.quote) or$a$]);

select pg_temp.s1957_undo((select oid from pg_proc where oid = 'security.d74_intake_batch_v1'::regproc)::regprocedure, array[
  $b$    if disposition='FIELD_ALREADY_FILLED' and item.start_date is not null and not item.filled_after_fence
       and not security.admit_intake_calendar_row_v1(p_provider,p_year,item.start_date,item.quote) then disposition:='ROW_VERIFIED'; end if;  -- s1957: an additional intake
    if disposition='ROW_VERIFIED' and item.filled_after_fence then disposition:='FIELD_ALREADY_FILLED'; end if;$b$,
  $a$    if disposition='ROW_VERIFIED' and item.filled_after_fence then disposition:='FIELD_ALREADY_FILLED'; end if;$a$,
  $b$security.admit_intake_held_v1(r.course_id,p_year,r.campus_id,r.intake_label,r.start_date) filled_after_fence  -- s1957 Engine-IntakePresenceByStart$b$,
  $a$exists(select from catalogue.course_intakes i where i.course_id=r.course_id
    and i.intake_year=p_year and i.status='active' and i.start_date is not null) filled_after_fence$a$,
  $b$array_agg(distinct x.course_id) filter(where x.reason in ('ROW_VERIFIED','ROW_SUPERSEDES') or x.reason='FIELD_ALREADY_FILLED' and x.start_date is not null
      and not security.admit_intake_held_v1(x.course_id,p_year,x.campus_id,x.intake_label,x.start_date))  -- s1957$b$,
  $a$array_agg(distinct x.course_id) filter(where x.reason in ('ROW_VERIFIED','ROW_SUPERSEDES'))$a$,
  $b$      where security.admit_intake_rewrite_due_v1(p_provider,p_job,p_year,v.evidence_id,v.row_number,v.course_id,v.campus_id,v.intake_label,v.start_date,v.quote) or  -- s1957: an additional intake
        security.admit_row_take_v1(p_provider,p_job,'intakes',p_year,v.evidence_id,v.row_number,v.course_id,v.quote)$b$,
  $a$      where security.admit_row_take_v1(p_provider,p_job,'intakes',p_year,v.evidence_id,v.row_number,v.course_id,v.quote)$a$]);

select pg_temp.s1957_undo('security.d74_write_refusal_reasons_v1()'::regprocedure, array[
  $b$'SUPERSEDE_ROLLED_BACK',
    -- s1957: a transient write failure held after its bounded tries
    'WRITE_TRANSIENT_AFTER_RETRIES']::text[]$b$,
  $a$'SUPERSEDE_ROLLED_BACK']::text[]$a$]);

select pg_temp.s1957_undo('security.admit_ready_tick_v1()'::regprocedure, array[
  $b$    v_written := v_written + v_n;
    -- s1957 Engine-TransientWriteRetry: a row refused by a transient database failure is offered again after a back-off
    update pipeline.admit_ready_items i set state = case when i.offers >= v_max_offers then 'held' else 'ready' end,
           reason = case when i.offers >= v_max_offers then 'WRITE_TRANSIENT_AFTER_RETRIES' else i.reason end,
           next_at = now() + make_interval(secs => security.pipeline_num_v1('admit.transient_retry_backoff_seconds', 60)::integer),
           run_id = case when i.offers >= v_max_offers then i.run_id end, settled_by = 'transient_retry', updated_at = now()
     where i.run_id = v_run and i.state = 'held' and i.reason = 'WRITE_TRANSIENT_RETRY' and (i.provider_id, i.job_id, i.field) = (g.provider_id, g.job_id, g.field);$b$,
  $a$    v_written := v_written + v_n;$a$,
  $b$       and not security.admit_key_missing_v1(i.course_id, i.field, i.reporting_year, i.source, i.source_row_id)  -- s1957 Engine-IntakePresenceByStart$b$,
  $a$       and not security.admit_field_missing_v1(i.course_id, i.field, i.reporting_year)$a$,
  $b$  select count(*) filter (where changed) into v_woken from u;
  -- s1957 Engine-RestoreMissingAdmitted: a written fee key, or one held ADMITTED_VALUE_MISSING, whose engine row is superseded with no value left is offered again (bounded)
  with h as (
    select i.id from pipeline.admit_ready_items i
     where (i.state = 'held' and i.reason = 'ADMITTED_VALUE_MISSING' or i.state = 'written') and i.field = 'fees' and i.course_id is not null
       and coalesce((i.settle_detail->>'restore_offers')::integer, 0) < security.pipeline_num_v1('admit.restore_max_offers', 2)::integer
       and security.admit_fee_restorable_v1(i.course_id, i.reporting_year)
     order by i.id limit security.pipeline_num_v1('admit.restore_wake_per_run', 50)::integer
     for update skip locked
  ), u2 as (
    update pipeline.admit_ready_items i set state = 'ready', run_id = null, next_at = null, checked_at = now(), updated_at = now(),
           settle_detail = coalesce(i.settle_detail, '{}'::jsonb) || jsonb_build_object('restore_offers', coalesce((i.settle_detail->>'restore_offers')::integer, 0) + 1)
      from h where i.id = h.id returning i.id
  )
  select v_woken + count(*) into v_woken from u2;
  -- s1957 Engine-IntakePresenceByStart: a dated intake key parked or settled already filled while its own start is not held is offered once more
  with h as (
    select i.id from pipeline.admit_ready_items i
     where i.state in ('not_lacking', 'already_filled') and i.field = 'intakes' and i.reporting_year = v_year and i.course_id is not null
       and coalesce((i.settle_detail->>'presence_offers')::integer, 0) < 1
       and security.admit_key_missing_v1(i.course_id, i.field, i.reporting_year, i.source, i.source_row_id)
     order by i.id limit security.pipeline_num_v1('admit.presence_wake_per_run', 50)::integer
     for update skip locked
  ), u3 as (
    update pipeline.admit_ready_items i set state = 'ready', reason = null, run_id = null, next_at = null, offers = 0, checked_at = now(), updated_at = now(),
           settle_detail = coalesce(i.settle_detail, '{}'::jsonb) || jsonb_build_object('presence_offers', 1, 'earlier_reason', i.reason)
      from h where i.id = h.id returning i.id
  )
  select v_woken + count(*) into v_woken from u3;
  -- s1957 (scenario 35): a written key whose receipt event is gone is no longer reported admitted; it is held RECEIPT_MISSING for its owner
  with h as (
    select i.id from pipeline.admit_ready_items i
     where i.state = 'written'
       and exists (select from unnest(coalesce(i.receipt_ids, array[i.receipt_id])) r(id)
                    where r.id is null or not exists (select from pipeline.admin_control_events e where e.id = r.id))
     order by i.id limit security.pipeline_num_v1('admit.restore_wake_per_run', 50)::integer
     for update skip locked
  )
  update pipeline.admit_ready_items i set state = 'held', reason = 'RECEIPT_MISSING', settled_by = 'value_check', checked_at = now(), updated_at = now(),
         settle_detail = coalesce(i.settle_detail, '{}'::jsonb) || jsonb_build_object('earlier_reason', i.reason, 'receipt_ids', to_jsonb(i.receipt_ids))
    from h where i.id = h.id;
  -- s1957 (scenario 37): a written key whose value was then withdrawn or deleted on purpose is no longer reported admitted
  with h as (
    select i.id from pipeline.admit_ready_items i
     where i.state = 'written' and i.field in ('fees', 'intakes') and i.course_id is not null
       and security.admit_field_missing_v1(i.course_id, i.field, i.reporting_year)
       and not (i.field = 'fees' and security.admit_fee_restorable_v1(i.course_id, i.reporting_year))
     order by i.id limit security.pipeline_num_v1('admit.restore_wake_per_run', 50)::integer
     for update skip locked
  )
  update pipeline.admit_ready_items i set state = 'held', reason = 'ADMITTED_VALUE_REMOVED', settled_by = 'value_check', checked_at = now(), updated_at = now(),
         settle_detail = coalesce(i.settle_detail, '{}'::jsonb) || jsonb_build_object('earlier_reason', i.reason, 'value_missing_now', true)
    from h where i.id = h.id;$b$,
  $a$  select count(*) filter (where changed) into v_woken from u;$a$]);

select pg_temp.s1957_undo('security.admit_no_decision_settle_v1(bigint,uuid,uuid,text,integer,jsonb,timestamptz)'::regprocedure, array[
  $b$            and security.admit_key_missing_v1(i.course_id, i.field, i.reporting_year, i.source, i.source_row_id)) gone  -- s1957: a dated intake by its own start$b$,
  $a$            and security.admit_field_missing_v1(i.course_id, i.field, i.reporting_year)) gone$a$]);

select security.d74_build_declare_v1('PASTE-S1957-ROLLBACK: s1957 writer edits reversed; the build key is kept', false);
do $chk$ begin
  if exists (select from security.d74_build_drift_v1()) then raise exception 'S1957 rollback: build drift remains'; end if;
end $chk$;
commit;
