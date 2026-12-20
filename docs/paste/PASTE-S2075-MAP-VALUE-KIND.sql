-- PASTE-S2075-MAP-VALUE-KIND.sql · CF-247 s2075 Untether-Core C1 rule keys (COORD-S1 releases 57 and 61; Platform Admin named approval "column-role map
-- setting kind"). Prepared by S1-Build, 20 Dec 2026. Run by the Platform Admin once, after Pilot migration 20261217190700 (s2075) is live.
-- What it does, in one transaction:
--   1. widens the reader rule key value-kind check by one kind, 'map' (the same eight kinds as today plus 'map'). A constraint replace is refused by the
--      deploy, so it is pasted. No row, column or object is removed.
--   2. registers the key all.table_column_roles (kind map), with no value. The value is configuration, set per university through the usual rule route.
-- Guarded: stops unless s2075 is live (its map value check is in security.reader_rule_check_v1) and the current check is exactly today's seven kinds.
-- Rolled back in Pilot test supabase/tests/s2075_c1_rule_keys.sql (run 50558169349 passed): the same two statements, then the map value check.
begin;
do $g$
begin
  if pg_get_functiondef('security.reader_rule_check_v1(text,text,jsonb,uuid)'::regprocedure) !~ 'CF-247 s2075' then
    raise exception 'stop: Pilot migration 20261217190700 (s2075) is not live'; end if;
  if (select pg_get_constraintdef(c.oid) from pg_constraint c where c.conrelid = 'pipeline.reader_rule_keys'::regclass and c.conname = 'reader_rule_keys_value_kind_check')
     <> 'CHECK ((value_kind = ANY (ARRAY[''text_list''::text, ''regex_list''::text, ''pattern_list''::text, ''enum''::text, ''enum_list''::text, ''number_pair''::text, ''campus_map''::text])))' then
    raise exception 'stop: the value-kind check is not the expected definition'; end if;
end $g$;
alter table pipeline.reader_rule_keys drop constraint reader_rule_keys_value_kind_check, add constraint reader_rule_keys_value_kind_check
  check (value_kind in ('text_list', 'regex_list', 'pattern_list', 'enum', 'enum_list', 'number_pair', 'campus_map', 'map'));
insert into pipeline.reader_rule_keys (field, rule_key, label, help, value_kind, allowed, min_items, unit, used_by, shown, sort, change_ref)
select 'all', 'table_column_roles', 'Table column roles', 'A map of a header pattern to the role of that column (for example a deadline column). A column whose header matches no pattern has no role and is never read as one.', 'map', null, 0, 'header pattern: role', 'reader container op table (C1)', true, 639, 'CF-247 s2075 Untether-Core C1 rule keys (COORD-S1 releases 57 and 61), paste file'
where not exists (select 1 from pipeline.reader_rule_keys where field = 'all' and rule_key = 'table_column_roles');
-- read back: the check lists map, the key exists with kind map and no value
select pg_get_constraintdef(c.oid) value_kind_check from pg_constraint c where c.conrelid = 'pipeline.reader_rule_keys'::regclass and c.conname = 'reader_rule_keys_value_kind_check';
select field, rule_key, value_kind, (select count(*) from pipeline.reader_rules r where r.field = k.field and r.rule_key = k.rule_key) values_set
  from pipeline.reader_rule_keys k where field = 'all' and rule_key = 'table_column_roles';
commit;
