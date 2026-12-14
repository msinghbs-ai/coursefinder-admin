create table if not exists pipeline.admit_stage_trace (
  id bigserial primary key,
  at timestamptz not null default clock_timestamp(),
  run_id bigint,
  kind text not null check (kind in ('offer', 'deferred_time')),
  provider_id uuid,
  job_id uuid,
  field text,
  reporting_year integer,
  detail jsonb not null default '{}'::jsonb);
comment on table pipeline.admit_stage_trace is 'CF-247 s1954 (Engine-AdmissionStageTrace): one row per job the fast-path admission run offered to the writer or passed over for time: what was claimed, what the writer returned and how the claimed proofs settled. Redacted (ids, states and counts only); kept trace.admission_keep_days.';
create index if not exists admit_stage_trace_at_idx on pipeline.admit_stage_trace (at);
create index if not exists admit_stage_trace_job_idx on pipeline.admit_stage_trace (job_id, field, at desc);
alter table pipeline.admit_stage_trace enable row level security;


create or replace function security.admit_stage_trace_v1(p_run bigint, p_kind text, p_provider uuid, p_job uuid, p_field text, p_year integer, p_detail jsonb)
returns void language plpgsql security definer set search_path = '' as $function$
-- s1954: a trace write never stops admission: any error here is swallowed (its own subtransaction).
begin
  insert into pipeline.admit_stage_trace (run_id, kind, provider_id, job_id, field, reporting_year, detail)
  values (p_run, p_kind, p_provider, p_job, p_field, p_year, coalesce(p_detail, '{}'::jsonb));
  delete from pipeline.admit_stage_trace t where t.id in (
    select x.id from pipeline.admit_stage_trace x where x.at < now() - make_interval(days => security.pipeline_num_v1('trace.admission_keep_days', 7)::integer)
     order by x.id limit 50);  -- fixed: removes a few old rows per new row, so retention never costs a run
exception when others then
  null;
end $function$;
