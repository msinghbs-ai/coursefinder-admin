-- PASTE-S1388-GDAM-DOMAINS (CF-247 s1388, PC-20261129-GDAM-FULL-FIELD-EXPANSION): the one-time schema step for governed data admission.
-- It widens two closed lists so the structured intake can hold English, fee, intake and deadline candidates and producer capabilities can name
-- those domains, and adds the item statuses admitted (written by the field's writer) and review (a genuine Layer 4 exception).
-- Run once in the Supabase SQL editor (project fxcwkweaxjtknorudmwp). It changes no data. Admission of each domain still waits for its release on
-- Settings > Pipeline settings (structured_intake.released_domains) after its qualification.
begin;
-- stops unless Pilot s1388 is live and the three constraints are the definitions read on 29 Nov 2026 (a re-run after success stops here and changes nothing)
do $g$ begin
  if to_regprocedure('security.structured_intake_field_admit_v1(uuid,jsonb)') is null then raise exception 'PASTE-S1388: Pilot migration 20261201220000 (s1388) is not live'; end if;
  if (select pg_get_constraintdef(oid) from pg_constraint where conname = 'structured_intake_items_domain_check') <> 'CHECK ((domain = ANY (ARRAY[''aer''::text, ''scholarship''::text])))'
     or (select pg_get_constraintdef(oid) from pg_constraint where conname = 'structured_intake_items_status_check') <> 'CHECK ((status = ANY (ARRAY[''received''::text, ''verifying''::text, ''proposed''::text, ''compared''::text, ''held''::text, ''rejected''::text])))'
     or (select pg_get_constraintdef(oid) from pg_constraint where conname = 'data_intake_capabilities_domains_check') <> 'CHECK ((((cardinality(domains) >= 1) AND (cardinality(domains) <= 2)) AND (domains <@ ARRAY[''aer''::text, ''scholarship''::text])))' then
    raise exception 'PASTE-S1388: a constraint is not the definition this file was written against (already run, or changed); nothing was changed';
  end if;
end $g$;
alter table pipeline.structured_intake_items drop constraint structured_intake_items_domain_check,
  add constraint structured_intake_items_domain_check check (domain = any (array['aer', 'scholarship', 'english', 'fee', 'intake', 'deadline']::text[]));
alter table pipeline.structured_intake_items drop constraint structured_intake_items_status_check,
  add constraint structured_intake_items_status_check check (status = any (array['received', 'verifying', 'proposed', 'compared', 'held', 'rejected', 'admitted', 'review']::text[]));
alter table pipeline.data_intake_capabilities drop constraint data_intake_capabilities_domains_check,
  add constraint data_intake_capabilities_domains_check check (cardinality(domains) between 1 and 6 and domains <@ array['aer', 'scholarship', 'english', 'fee', 'intake', 'deadline']::text[]);
commit;
