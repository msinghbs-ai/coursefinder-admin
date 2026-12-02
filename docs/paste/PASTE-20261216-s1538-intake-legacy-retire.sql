-- PASTE-20261216-s1538-intake-legacy-retire.sql (CF-247 s1538, S1-Build, 2 Dec 2026; retirement wave 1, Platform Admin prompt 20:12 AEDT)
-- Run on or after 16 Dec 2026 (the 14-day hold, hygiene.retire_after_days, from 2 Dec), after Pilot migration 20261212050000 (s1538) is live.
-- Live audit 2 Dec 2026 20:15 to 20:35 AEDT: none of the five functions has a caller in the database, an active cron job, a lane or the
-- repository; the four cron rows are off and have not run. public.svc_calendar_reread_record is NOT here: public.svc_calendar_reread_record_v2
-- calls it. The calendar_reread worker mode and public.svc_calendar_reread_next_v2 / record_v2 stay (the replay handler).
-- Step 1 checks and changes nothing; step 2 runs only if step 1 passed in the same transaction.
begin;

-- step 1: guard
do $$
declare v_fn text; v_caller text; v_job text;
begin
  if not exists (select 1 from supabase_migrations.schema_migrations where version = '20261212050000') then
    raise exception 'stop: Pilot migration 20261212050000 (s1538) is not live';
  end if;
  if current_date < date '2026-12-16' then raise exception 'stop: the 14-day hold ends on 16 Dec 2026'; end if;
  foreach v_fn in array array['intake_dates_plan_v1', 'intake_dates_plan_v2', 'svc_calendar_reread_next', 'calendar_default_intakes_apply_v1', 'semester_intake_apply_v1'] loop
    select string_agg(n.nspname || '.' || p.proname, ', ') into v_caller
      from pg_proc p join pg_namespace n on n.oid = p.pronamespace
     where n.nspname in ('security', 'public', 'pipeline', 'catalogue', 'api') and p.proname <> v_fn and p.prokind = 'f'
       and pg_get_functiondef(p.oid) ~ ('\m' || v_fn || '\M');
    if v_caller is not null then raise exception 'stop: % is called by %', v_fn, v_caller; end if;
    if exists (select 1 from cron.job j where j.active and j.command ~ ('\m' || v_fn || '\M'))
       or exists (select 1 from pipeline.field_execution_registry f where f.enabled and f.call_sql ~ ('\m' || v_fn || '\M')) then
      raise exception 'stop: % is called by an active job or lane', v_fn;
    end if;
  end loop;
  foreach v_job in array array['calendar-reread', 'provider-calendar-defaults', 'provider-calendar-intakes', 'lean-qualify'] loop
    if exists (select 1 from cron.job where jobname = v_job and active) then raise exception 'stop: cron job % is active', v_job; end if;
    if exists (select 1 from cron.job j join cron.job_run_details d on d.jobid = j.jobid where j.jobname = v_job and d.start_time > now() - interval '14 days') then
      raise exception 'stop: cron job % ran in the last 14 days', v_job;
    end if;
  end loop;
end $$;

-- step 2: retire
drop function if exists security.intake_dates_plan_v1(uuid[], integer);
drop function if exists security.intake_dates_plan_v2(uuid[], integer);
drop function if exists public.svc_calendar_reread_next(integer);
drop function if exists security.calendar_default_intakes_apply_v1();
drop function if exists security.semester_intake_apply_v1(uuid);

select cron.unschedule(jobid) from cron.job where jobname in ('calendar-reread', 'provider-calendar-defaults', 'provider-calendar-intakes', 'lean-qualify') and not active;
delete from pipeline.automation_catalogue where jobname in ('calendar-reread', 'provider-calendar-defaults', 'provider-calendar-intakes', 'lean-qualify');

update pipeline.component_register set status = 'retired', updated_at = now(),
       note = left(coalesce(note || ' ', '') || 'Retired by PASTE-20261216-s1538-intake-legacy-retire.sql.', 1000)
 where (kind = 'function' and name in ('security.intake_dates_plan_v1', 'security.intake_dates_plan_v2', 'public.svc_calendar_reread_next',
                                        'security.calendar_default_intakes_apply_v1', 'security.semester_intake_apply_v1'))
    or (kind = 'job' and name in ('calendar-reread', 'provider-calendar-defaults', 'provider-calendar-intakes', 'lean-qualify'));

commit;
