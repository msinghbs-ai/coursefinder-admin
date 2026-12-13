-- Batch 11 read-only reproduction. Do not add writer, refresh or admission calls.
-- Project: fxcwkweaxjtknorudmwp

-- 1. Validate the exact Federation provider rule value.
select security.reader_rule_check_v1(
  'all',
  'course_code_patterns',
  '["(?i)^https://(?:www[.])?federation[.]edu[.]au/courses/((?:dbk5[.]acc|dbk5[.]man|dbt9|dbu5[.]acc|dbu5[.]mm|dbx9|dcm4|dcq9|dcx9|den8[.]eie|deq4|dez9[.]civ|dez9[.]mec|dez9[.]min|dfq9|dgb1|dgc1|dgc4|dhc5|dhh8|dhk5|dhm5|dho5|dhs8[.]ca|dhs8[.]hu|dhs8[.]ss|dhw9|dhy5|dhy8|dit5[.]ads|dit5[.]cs|dit5[.]sad|dix5|dnp9|dot8|dpi5|dpm1|dpy5|dqm5|dre4|dsb5|dsi5[.]es|dsi5[.]vb|dsi8|dso5|dst8|dtc5|dtk5|dtn5|dtn5[.]hpe|dtx9|dty5|dty9|dtz5|dtz9|dyl9|dym9))-[a-z0-9-]+/?(?:[?][^#]*)?(?:#.*)?$"]'::jsonb,
  '9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid
);

-- 2. Emulate the pinned identifier refresh without calling it.
with params as (
  select '9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid provider_id,
  '(?i)^https://(?:www[.])?federation[.]edu[.]au/courses/((?:dbk5[.]acc|dbk5[.]man|dbt9|dbu5[.]acc|dbu5[.]mm|dbx9|dcm4|dcq9|dcx9|den8[.]eie|deq4|dez9[.]civ|dez9[.]mec|dez9[.]min|dfq9|dgb1|dgc1|dgc4|dhc5|dhh8|dhk5|dhm5|dho5|dhs8[.]ca|dhs8[.]hu|dhs8[.]ss|dhw9|dhy5|dhy8|dit5[.]ads|dit5[.]cs|dit5[.]sad|dix5|dnp9|dot8|dpi5|dpm1|dpy5|dqm5|dre4|dsb5|dsi5[.]es|dsi5[.]vb|dsi8|dso5|dst8|dtc5|dtk5|dtn5|dtn5[.]hpe|dtx9|dty5|dty9|dtz5|dtz9|dyl9|dym9))-[a-z0-9-]+/?(?:[?][^#]*)?(?:#.*)?$'::text pattern
), codes as (
  select distinct l.course_id, upper(substring(l.url from p.pattern)) code
  from params p join catalogue.courses c on c.provider_id=p.provider_id
  join catalogue.course_links l on l.course_id=c.id
  where c.lifecycle_status='active' and l.status='active'
    and l.link_type in ('official_course','official')
    and substring(l.url from p.pattern) is not null
), judged as (
  select k.*, count(*) over(partition by k.course_id) codes_for_course,
         count(*) over(partition by k.code) courses_for_code
  from codes k
), existing as (
  select j.*,i.course_id held_by from judged j
  left join catalogue.course_identifiers i
    on i.provider_id='9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid
   and i.scheme='provider_course_code' and i.identifier=j.code
)
select count(*) candidate_pairs,
       count(*) filter(where codes_for_course=1 and courses_for_code=1 and held_by is null) would_store,
       count(*) filter(where held_by=course_id) would_verify,
       count(*) filter(where courses_for_code>1 or codes_for_course>1 or (held_by is not null and held_by<>course_id)) would_conflict
from existing;

-- 3. Confirm current rule and identifier state.
select id,field,rule_key,state,md5(value::text) value_md5
from pipeline.reader_rules
where provider_id='9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid and state='active'
order by field,rule_key;

select count(*) provider_course_code_identifiers
from catalogue.course_identifiers
where provider_id='9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid
  and scheme='provider_course_code';

-- 4. Recheck the two evidence-binding holds.
select l.course_id,c.canonical_title,c.course_code,l.url,l.evidence_id,e.content_hash,
       e.entity_id,e.metadata->>'course_id' evidence_course_id
from catalogue.course_links l join catalogue.courses c on c.id=l.course_id
join pipeline.evidence_artifacts e on e.id=l.evidence_id
where l.evidence_id in (
  '13cea3ae-6972-48b9-a59b-218f47ef075a'::uuid,
  '1d94f360-98aa-46c3-9e71-977c563ab187'::uuid
)
order by l.url;

-- 5. Recheck mapping, registration and accepted-pair locks/conflicts before integration.
select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' reader_build
from pipeline.uni_adapter_mapping_versions
where provider_id='9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid and state='active';

select registration_scheme,registration_code,status,evidence_id
from catalogue.provider_registrations
where provider_id='9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid;

