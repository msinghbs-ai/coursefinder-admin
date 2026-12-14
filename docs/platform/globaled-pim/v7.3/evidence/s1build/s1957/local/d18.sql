-- D18 bulk and backlog (scenarios 18, 25, 31, 32, 33, 34, 35, 36, 39, 40): every queue key of the local university is offered again at once.
-- 20 courses lose their 2027 fee and 20 lose one dated 2027 intake (removed locally); one course carries a manual fee lock (partial failure).
-- Runs: tick, prove, then ticks until nothing is claimed. Every key is accounted for; every write has a receipt and an equal read-back.
\timing off
create temp table gone_fee as select f.* from catalogue.course_fees f join (select distinct i.course_id from pipeline.admit_ready_items i where i.field = 'fees' and i.course_id is not null order by 1 limit 20) c on c.course_id = f.course_id where f.fee_year = 2027 and f.status = 'active' and f.audience = 'international';
create temp table gone_intake as select distinct on (x.course_id) x.* from catalogue.course_intakes x join pipeline.admit_ready_items i on i.course_id = x.course_id and i.field = 'intakes'
  join pipeline.d74_proved_rows r on r.id = i.source_row_id and r.value->>'kind' = 'dated' and (r.value->>'date')::date = x.start_date
  where x.intake_year = 2027 and x.status = 'active' order by x.course_id, x.start_date desc limit 20;
set session_replication_role = replica;
delete from catalogue.course_fees where id in (select id from gone_fee);
delete from catalogue.course_intakes where id in (select id from gone_intake);
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, settle_detail = null, receipt_ids = null, receipt_id = null;
set session_replication_role = origin;
-- the partial failure: a manual lock on one course that lost its fee (the lock guard refuses it, the rest go on)
create temp table locked as select course_id from gone_fee order by course_id limit 1;
insert into pipeline.manual_locks (entity, entity_id, field, mode, set_by, set_at) select 'course', course_id, 'fees', 'value', '00000000-0000-0000-0000-000000000000', now() from locked;
select 'setup', (select count(*) from gone_fee), (select count(*) from gone_intake), (select count(*) from pipeline.admit_ready_items where state = 'ready');
create temp table t0 as select clock_timestamp() t, (select max(id) from pipeline.admin_control_events) ev;
create temp table ev0 as select id from pipeline.admin_control_events;
create temp table fee_ids0 as select id from catalogue.course_fees; create temp table intake_ids0 as select id from catalogue.course_intakes;
select 'tick1_ms', (security.admit_ready_tick_v1()->'ready'->>'claimed');
select 'prove', security.d74_proof_prove_v1()->>'pages_proved';
do $$ declare i int := 0; r jsonb; t timestamptz; begin
  loop i := i + 1; t := clock_timestamp(); r := security.admit_ready_tick_v1();
    raise notice 'run % claimed % written % woken % ms %', i, r->'ready'->>'claimed', r->'ready'->>'written', r->'ready'->>'woken', round(extract(epoch from clock_timestamp() - t) * 1000);
    t := clock_timestamp(); r := security.d74_proof_prove_v1();
    raise notice 'prove % pages % ms %', i, r->>'pages_proved', round(extract(epoch from clock_timestamp() - t) * 1000);
    exit when not exists (select from pipeline.admit_ready_items where state in ('ready', 'claimed', 'waiting_proof')) or i >= 30;
  end loop; end $$;
select 'elapsed_s', round(extract(epoch from clock_timestamp() - t) :: numeric, 1) from t0;
select 'states', field, state, coalesce(reason, '-'), count(*) from pipeline.admit_ready_items group by 2, 3, 4 order by 2, 5 desc;
select 'unaccounted', count(*) from pipeline.admit_ready_items where state in ('ready', 'claimed', 'waiting_proof') or reason is null;
-- the local configuration copy holds only part of the reason catalogue (production: every queue reason is catalogued)
select 'reasons_not_in_catalogue', string_agg(distinct i.reason, ' '), count(*) from pipeline.admit_ready_items i where i.reason is not null and not exists (select from pipeline.admission_reason_catalogue c where c.reason = i.reason);
select 'restored_fee', count(*) from gone_fee g where exists (select from catalogue.course_fees f where f.course_id = g.course_id and f.fee_year = 2027 and f.status = 'active');
select 'restored_intake', count(*) from gone_intake g where exists (select from catalogue.course_intakes x where x.course_id = g.course_id and x.intake_year = 2027 and x.start_date = g.start_date and x.status = 'active');
select 'locked_course_written', count(*) from locked l join catalogue.course_fees f on f.course_id = l.course_id and f.fee_year = 2027 and f.status = 'active';
-- every new write has its receipt, and the receipt equals the stored row (independent read-back of retained data)
select 'receipts_new', count(*), count(*) filter (where e.detail->>'table' = 'catalogue.course_fees'), count(*) filter (where e.detail->>'table' = 'catalogue.course_intakes') from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1';
select 'readback_mismatch', count(*) from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1' and not exists (
  select from catalogue.course_fees f where e.detail->>'table' = 'catalogue.course_fees' and f.id = (e.detail->>'row_id')::uuid and f.status = 'active' and f.fee_year = (e.detail->'after'->>'fee_year')::int and f.amount = (e.detail->'after'->>'amount')::numeric
  union all select from catalogue.course_intakes x where e.detail->>'table' = 'catalogue.course_intakes' and x.id = (e.detail->>'row_id')::uuid and x.status = 'active' and x.start_date = (e.detail->'after'->>'start_date')::date);
select 'writes_without_receipt', (select count(*) from catalogue.course_fees f where f.id not in (select id from fee_ids0) and not exists (select from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'row_id' = f.id::text))
  + (select count(*) from catalogue.course_intakes x where x.id not in (select id from intake_ids0) and not exists (select from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'row_id' = x.id::text));
select 'written_but_missing', count(*) from pipeline.admit_ready_items i where i.state = 'written' and i.course_id is not null and security.admit_key_missing_v1(i.course_id, i.field, i.reporting_year, i.source, i.source_row_id);
select 'validator', o.state, count(*) from pipeline.pilot_write_outcomes o join pipeline.admin_control_events e on e.id = o.receipt_event_id and e.id not in (select id from ev0) and e.action = 'pilot_write_v1' group by 2;
