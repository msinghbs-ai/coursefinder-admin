-- PASTE-S1391-GDAM-ATTRIBUTE-DOMAINS (CF-247 s1391, PC-20261130-0701-ACCELERATE): the one-time schema step for the GDAM attribute adapters.
-- It widens two closed lists so the structured intake can hold course_attribute candidates (duration, delivery, international, through the Enrich
-- fields writer) and reserves provider_attribute for the next adapter; capabilities may then name those domains. Run once in the Supabase SQL
-- editor (project fxcwkweaxjtknorudmwp). It changes no data. Admission of course_attribute still waits for its release on Settings
-- (structured_intake.released_domains) after its qualification.
begin;
-- stops unless Pilot s1391 is live and the two constraints are the definitions PASTE-S1388 left (a re-run after success stops here and changes nothing)
do $g$ begin
  if not ('course_attribute' = any (security.structured_intake_domains_v1())) then raise exception 'PASTE-S1391: Pilot migration 20261201230000 (s1391) is not live'; end if;
  if (select pg_get_constraintdef(oid) from pg_constraint where conname = 'structured_intake_items_domain_check') <> 'CHECK ((domain = ANY (ARRAY[''aer''::text, ''scholarship''::text, ''english''::text, ''fee''::text, ''intake''::text, ''deadline''::text])))'
     or (select pg_get_constraintdef(oid) from pg_constraint where conname = 'data_intake_capabilities_domains_check') <> 'CHECK ((((cardinality(domains) >= 1) AND (cardinality(domains) <= 6)) AND (domains <@ ARRAY[''aer''::text, ''scholarship''::text, ''english''::text, ''fee''::text, ''intake''::text, ''deadline''::text])))' then
    raise exception 'PASTE-S1391: a constraint is not the definition this file was written against (already run, or changed); nothing was changed';
  end if;
end $g$;
alter table pipeline.structured_intake_items drop constraint structured_intake_items_domain_check,
  add constraint structured_intake_items_domain_check check (domain = any (array['aer', 'scholarship', 'english', 'fee', 'intake', 'deadline', 'course_attribute', 'provider_attribute']::text[]));
alter table pipeline.data_intake_capabilities drop constraint data_intake_capabilities_domains_check,
  add constraint data_intake_capabilities_domains_check check (cardinality(domains) between 1 and 8 and domains <@ array['aer', 'scholarship', 'english', 'fee', 'intake', 'deadline', 'course_attribute', 'provider_attribute']::text[]);
commit;
