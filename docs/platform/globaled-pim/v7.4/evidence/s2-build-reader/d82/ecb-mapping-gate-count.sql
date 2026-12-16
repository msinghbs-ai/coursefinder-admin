-- Before releasing the field fingerprint gate: how many recent fee and English proofs read a mapping that is not the module's active one (READ ONLY).
-- These are the rows the gate would newly hold as mapping_not_active.
with jobs as (
  select c.provider_id, c.stored_by_job job_id, c.field, count(*) proofs
    from pipeline.d74_proved_candidates c
   where c.reporting_year = security.d74_reporting_year_v1() and c.portable and c.provider_id is not null
     and c.created_at >= now() - make_interval(days => security.pipeline_num_v1('d74.intake_lookback_days', 7)::int)
   group by 1, 2, 3)
select j.field, case when s.active_version is null then 'no active version (not held)' when security.d74_job_mapping_active_v1(j.provider_id, j.job_id, j.field) then 'active (not held)' else 'not active (held)' end outcome,
       count(distinct j.provider_id) universities, count(*) jobs, sum(j.proofs) proofs
  from jobs j left join pipeline.mapping_module_state s on s.provider_id = j.provider_id and s.module = j.field
 group by 1, 2 order by 1, 2;
