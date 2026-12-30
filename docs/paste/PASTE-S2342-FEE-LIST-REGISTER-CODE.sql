-- PASTE-S2342-FEE-LIST-REGISTER-CODE.sql · CF-247 s2342 FeeSchedule-RegisterWithoutCricos, part (a) (name: COORD-S1 release 573 section 5). Prepared by S1-Build-2, 31 Dec 2026.
-- Run by the Platform Admin once, after Pilot migration 20261217230995 (s2342) is live.
-- What it does, in one transaction: a fee list registration may hold the provider code of another country's register. A list of the Australian register keeps today's check exactly.
-- A constraint replace is refused by the deploy, so it is pasted. No row, column or object is removed; every registration held today stays valid.
-- Guarded: stops unless s2342 is live and the current check is exactly today's.
-- Rolled back in Pilot test supabase/tests/s2342_fee_list_other_registers.sql: the same statement, then a list registered, read back and written.
begin;
do $g$
begin
  if not exists (select 1 from information_schema.columns where table_schema = 'pipeline' and table_name = 'fee_schedule_registrations' and column_name = 'provider_register') then
    raise exception 'stop: Pilot migration 20261217230995 (s2342) is not live'; end if;
  if (select pg_get_constraintdef(c.oid) from pg_constraint c where c.conrelid = 'pipeline.fee_schedule_registrations'::regclass and c.conname = 'fee_schedule_registrations_provider_cricos_check')
     is distinct from 'CHECK ((provider_cricos ~ ''^[0-9]{5}[A-Z]$''::text))' then
    raise exception 'stop: the provider code check is not the expected definition'; end if;
end $g$;
alter table pipeline.fee_schedule_registrations drop constraint fee_schedule_registrations_provider_cricos_check, add constraint fee_schedule_registrations_provider_cricos_check check (case when provider_register = 'cricos' then provider_cricos ~ '^[0-9]{5}[A-Z]$' else provider_cricos ~ '^[0-9A-Z]{2,40}$' end);
-- read back: the new check, and the registrations by register (all cricos)
select pg_get_constraintdef(c.oid) provider_code_check from pg_constraint c where c.conrelid = 'pipeline.fee_schedule_registrations'::regclass and c.conname = 'fee_schedule_registrations_provider_cricos_check';
select provider_register, count(*) lists from pipeline.fee_schedule_registrations group by provider_register order by provider_register;
commit;
