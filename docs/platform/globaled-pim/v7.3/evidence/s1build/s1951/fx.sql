drop schema if exists pipeline, security cascade;
create schema pipeline; create schema security;
create table pipeline.settings (key text primary key, value numeric);
create function security.pipeline_num_v1(k text, d numeric) returns numeric language sql stable as $$ select coalesce((select value from pipeline.settings where key = k), d) $$;
create table pipeline.receipts (id bigint primary key);
create table pipeline.outcomes (receipt_id bigint primary key, run int, at timestamptz default clock_timestamp());
create sequence pipeline.runseq;
-- stub of the run: validates up to p_limit receipts with no outcome, newest first, at a fixed cost each (the qualified batch is not modelled)
create function security.pilot_write_validator_run_v1(p_kind text, p_limit integer default null) returns jsonb language plpgsql as $$
declare v_lim int := coalesce(p_limit, security.pipeline_num_v1('validator.batch_size', 200)::int); v_run int := nextval('pipeline.runseq'); n int := 0; r record;
begin
  for r in select x.id from pipeline.receipts x where not exists (select 1 from pipeline.outcomes o where o.receipt_id = x.id) order by x.id desc limit v_lim loop
    perform pg_sleep(security.pipeline_num_v1('fx.cost', 0.05)::float);
    insert into pipeline.outcomes(receipt_id, run) values (r.id, v_run); n := n + 1;
  end loop;
  return jsonb_build_object('ok', true, 'run', v_run, 'state', 'done', 'validated', n, 'errors', 0, 'result', jsonb_build_object('deferred', 0));
end $$;
insert into pipeline.receipts select generate_series(1, 300);
