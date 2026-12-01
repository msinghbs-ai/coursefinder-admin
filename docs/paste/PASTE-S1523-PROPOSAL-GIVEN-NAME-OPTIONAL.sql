-- PASTE-S1523-PROPOSAL-GIVEN-NAME-OPTIONAL.sql
-- Prepared by S1-Build, 2 Dec 2026 (Pilot migration 20261210220000, s1523, DW-33.5).
-- Why: a general proposal (no named student) is saved with a blank given name. s1523 stores a blank name as null and
--      every read returns coalesce(given_name, ''), but the column is still NOT NULL. Migration pre-flight refuses
--      "drop not null" in an applied migration, so this one relaxation is a paste file for the Platform Admin.
-- Run: any time after Pilot migration 20261210220000 (s1523) is live. The guard stops the file otherwise.
-- Effect: allows null in pipeline.portal_proposals.given_name. Drops no data, no table, no column.
-- Until it is run: a general proposal with a blank given name is refused by the NOT NULL constraint
--      (the save returns an error); proposals with a name are unaffected.

begin;

do $$
begin
  if not exists (select 1 from supabase_migrations.schema_migrations where version = '20261210220000') then
    raise exception 'stop: Pilot migration 20261210220000 (s1523) is not live yet';
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema = 'pipeline' and table_name = 'portal_proposals'
                   and column_name = 'given_name' and is_nullable = 'NO') then
    raise exception 'stop: pipeline.portal_proposals.given_name already allows null (nothing to do)';
  end if;
end $$;

alter table pipeline.portal_proposals alter column given_name drop not null;

insert into pipeline.admin_control_events (area, action, target, detail, actor)
values ('portal_profiles', 'given_name_optional', 'pipeline.portal_proposals.given_name',
        jsonb_build_object('paste', 'PASTE-S1523-PROPOSAL-GIVEN-NAME-OPTIONAL.sql', 'migration', '20261210220000'),
        security.system_actor_id());

-- Read-back: expect YES
select is_nullable from information_schema.columns
 where table_schema = 'pipeline' and table_name = 'portal_proposals' and column_name = 'given_name';

commit;
