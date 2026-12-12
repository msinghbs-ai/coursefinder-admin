-- Review-only fixture for an isolated empty disposable database with the patched s1939 applied.
-- No tick, job creation, network, or schedule. The transaction always rolls back.
-- Pre-age the wait times instead of waiting hours for the three-attempt boundary.
begin;
do $test$
declare
  k text; kind text; round_no int; n jsonb; st text; t timestamptz;
  r pipeline.gap_read_receipts%rowtype;
begin
  if exists (select from pipeline.gap_read_receipts) or exists (select from pipeline.gap_read_targets) then
    raise exception 'Use an isolated empty fixture database only';
  end if;
  foreach kind in array array['not_attached', 'failed_backoff'] loop
    k := 's1939-review-' || kind;
    insert into pipeline.gap_read_receipts(contract_key,provider_id,evidence_id,reporting_year,state)
      values(k,gen_random_uuid(),gen_random_uuid(),2027,kind);
    insert into pipeline.gap_read_targets(contract_key,course_id,attribute,reporting_year)
      values(k,gen_random_uuid(),'intakes',2027);
    for round_no in 1..3 loop
      -- Model exactly the receipt state after upsert and immediately before the shared transition.
      update pipeline.gap_read_receipts set state = kind, next_eligible_at = null where contract_key=k;
      st := security.gap_read_failure_v1(k,kind,'synthetic-' || kind,3,60);
      select * into strict r from pipeline.gap_read_receipts where contract_key=k;
      if r.attempts <> round_no or r.reason is distinct from 'synthetic-' || kind then
        raise exception 'Failure accounting error: % attempt %',kind,round_no;
      end if;
      if round_no < 3 then
        t := now() + make_interval(hours => round_no);
        if st <> kind or r.next_eligible_at is distinct from t then
          raise exception 'Wrong backoff at % attempt %',kind,round_no;
        end if;
        n := security.gap_read_settle_v1(1);
        if (n->>'checked')::int <> 0 then raise exception 'Early retry'; end if;
        update pipeline.gap_read_receipts set next_eligible_at=now()-interval '1 second' where contract_key=k;
        n := security.gap_read_settle_v1(1);
        if (n->>'due')::int <> 1 or not exists (select from pipeline.gap_read_receipts where contract_key=k and state='due') then
          raise exception 'Retry was not scheduled';
        end if;
      else
        if st <> 'parked' or r.settled_at is null or r.next_eligible_at is not null
          or not exists(select from pipeline.gap_read_targets where contract_key=k and outcome='parked') then
          raise exception 'Failure did not park receipt and targets';
        end if;
        n := security.gap_read_settle_v1(1);
        if (n->>'checked')::int <> 0 then raise exception 'Parked work selected'; end if;
      end if;
    end loop;
  end loop;
  -- Prioritise least recently checked, even if an older attempt was just checked.
  insert into pipeline.gap_read_receipts(contract_key,provider_id,evidence_id,reporting_year,state,next_eligible_at,updated_at,last_checked_at)
    values('old-checked',gen_random_uuid(),gen_random_uuid(),2027,'not_attached',now()-interval '2 hours',now()-interval '5 hours',now()),
          ('due-first',gen_random_uuid(),gen_random_uuid(),2027,'not_attached',now()-interval '1 hour',now()-interval '2 hours',now()-interval '1 hour');
  n := security.gap_read_settle_v1(1);
  if not exists(select from pipeline.gap_read_receipts where contract_key='due-first' and state='due') then
    raise exception 'Settlement starved a less recently checked receipt';
  end if;
end $test$;
rollback;
