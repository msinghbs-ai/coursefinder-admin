-- CF-247 s1795 (S1-Build, 7 Dec 2026; COORD-20261207-386 b). Platform Admin paste file: universities in one country read in parallel.
-- What it does: drops the partial unique index pipeline.mdg_bursts_one_draining (one draining burst per domain and country). After Pilot
-- migration 20261213210200 (s1795), security.mdg_burst_start_v2 records the universities each burst reads (pipeline.mdg_bursts.provider_ids)
-- and refuses a new burst only when a draining burst of the same domain and country reads one of the same universities (or has no list).
-- With this index in place, a second burst in a country is still refused and its workflow run waits (s1795 COORD-386 a); after it, different
-- universities read in parallel up to the reader slots (cloudflare_reader.slots).
-- Run on or after: now, once migration 20261213210200 is live (the guard below stops otherwise). Deletes no data.
begin;
do $guard$
begin
  if not exists (select 1 from supabase_migrations.schema_migrations where version = '20261213210200') then
    raise exception 'stop: Pilot migration 20261213210200 (s1795) is not live';
  end if;
  if not exists (select 1 from information_schema.columns where table_schema = 'pipeline' and table_name = 'mdg_bursts' and column_name = 'provider_ids') then
    raise exception 'stop: pipeline.mdg_bursts.provider_ids is missing';
  end if;
  if position('b.provider_ids && p_providers' in pg_get_functiondef('security.mdg_burst_start_v2(text,uuid,uuid[],text,timestamp with time zone)'::regprocedure)) = 0 then
    raise exception 'stop: security.mdg_burst_start_v2 does not check the universities of a draining burst';
  end if;
  if not exists (select 1 from pg_indexes where schemaname = 'pipeline' and indexname = 'mdg_bursts_one_draining') then
    raise notice 'mdg_bursts_one_draining is already gone; nothing to do';
  end if;
end $guard$;
drop index if exists pipeline.mdg_bursts_one_draining;
insert into pipeline.admin_control_events (area, action, target, detail, actor)
values ('pipeline', 'paste', 'pipeline.mdg_bursts', jsonb_build_object('paste', 'PASTE-20261207-s1795-mdg-bursts-parallel.sql', 'dropped_index', 'mdg_bursts_one_draining', 'reason', 'COORD-20261207-386 b: universities in one country read in parallel'), auth.uid());
commit;
-- Read back: select count(*) from pg_indexes where schemaname = 'pipeline' and indexname = 'mdg_bursts_one_draining';  -- expect 0
