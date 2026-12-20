-- PASTE-S2080-ONDEMAND-KEY-PLATFORM.sql · CF-247 s2080 Engine-OnDemandRunAPI (named by the Platform Admin, 20 Dec 2026 12:48 AEDT; COORD-S1 releases 65
-- and 66 item 5). Prepared by S1-Build, 20 Dec 2026. Run by the Platform Admin once, after Pilot migration 20261217191100 (s2080) is live.
-- What it does, in one transaction: widens the API key platform check on private.api_keys by one platform, 'ondemand' (the same two platforms as
-- today, zoho and website, plus ondemand), so a chat lane's on-demand API key can be issued (s935: one key per consumer and version). A constraint
-- replace is refused by the deploy, so it is pasted. No row, column or object is removed; every existing key stays valid.
-- Guarded: stops unless s2080 is live (security.ondemand_api_key_issue_v1 exists) and the current check is exactly today's two platforms.
-- Rolled back in Pilot test supabase/tests/s2080_engine_ondemand_run_api.sql (run 50570571608 passed): the same statement, then a key issued.
begin;
do $g$
begin
  if to_regprocedure('security.ondemand_api_key_issue_v1(text,uuid)') is null then
    raise exception 'stop: Pilot migration 20261217191100 (s2080) is not live'; end if;
  if (select pg_get_constraintdef(c.oid) from pg_constraint c where c.conrelid = 'private.api_keys'::regclass and c.conname = 'api_keys_platform_check')
     <> 'CHECK ((platform = ANY (ARRAY[''zoho''::text, ''website''::text])))' then
    raise exception 'stop: the key platform check is not the expected definition'; end if;
end $g$;
alter table private.api_keys drop constraint api_keys_platform_check, add constraint api_keys_platform_check check (platform in ('zoho', 'website', 'ondemand'));
-- read back: the check lists ondemand; the key count is unchanged
select pg_get_constraintdef(c.oid) platform_check from pg_constraint c where c.conrelid = 'private.api_keys'::regclass and c.conname = 'api_keys_platform_check';
select platform, count(*) keys from private.api_keys group by platform order by platform;
commit;
