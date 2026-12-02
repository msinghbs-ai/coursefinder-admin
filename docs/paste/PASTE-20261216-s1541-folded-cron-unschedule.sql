-- PASTE-20261216-s1541-folded-cron-unschedule.sql (CF-247 s1541, S1-Build, 2 Dec 2026; P0 intake recovery WP0a)
-- Run on or after 16 Dec 2026 (the 14-day hold, hygiene.retire_after_days, from 2 Dec), after Pilot migration 20261212064000 (s1541) is live.
-- fee-reader and fid-det-sweep were folded into lanes by s1538 (2 Dec 2026, 21:12 AEDT) and marked retiring by s1541. Their lanes on
-- coverage-lane-dispatch carry the same commands. This removes the two retired cron rows and marks them retired in the component register.
-- Step 1 checks and changes nothing; step 2 runs only if step 1 passed in the same transaction.
begin;

-- step 1: guard
do $$
declare v_job text;
begin
  if not exists (select 1 from supabase_migrations.schema_migrations where version = '20261212064000') then
    raise exception 'stop: Pilot migration 20261212064000 (s1541) is not live';
  end if;
  if current_date < date '2026-12-16' then raise exception 'stop: the 14-day hold ends on 16 Dec 2026'; end if;
  foreach v_job in array array['fee-reader', 'fid-det-sweep'] loop
    if exists (select 1 from cron.job where jobname = v_job and active) then raise exception 'stop: cron job % is active', v_job; end if;
    if exists (select 1 from cron.job j join cron.job_run_details d on d.jobid = j.jobid where j.jobname = v_job and d.start_time > now() - interval '14 days') then
      raise exception 'stop: cron job % ran in the last 14 days', v_job;
    end if;
    if not exists (select 1 from pipeline.field_execution_registry where lane_code = v_job and enabled and mode = 'live') then
      raise exception 'stop: lane % is not live', v_job;
    end if;
    if not exists (select 1 from pipeline.component_register where kind = 'job' and name = v_job and status = 'retiring') then
      raise exception 'stop: % is not marked retiring', v_job;
    end if;
  end loop;
end $$;

-- step 2: unschedule and mark retired
select cron.unschedule(jobname) from cron.job where jobname in ('fee-reader', 'fid-det-sweep') and not active;
update pipeline.component_register set status = 'retired', note = left(coalesce(note || ' ', '') || 'retired by PASTE-20261216-s1541 (cron rows removed)', 2000)
 where kind = 'job' and name in ('fee-reader', 'fid-det-sweep') and status = 'retiring';

commit;
