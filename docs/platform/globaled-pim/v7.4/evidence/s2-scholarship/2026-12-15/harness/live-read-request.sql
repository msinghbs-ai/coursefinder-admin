-- S2-Scholarship read request for Build-Validate (Programme Control #2737: bounded read-only SELECTs for assigned IDs). NOT RUN by S2-Scholarship.
-- Reads only. One row per course for the 41 feedback courses with one exact code. No page text beyond short stored quotes.
with k(code, provider_id) as (values
  ('061316G','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'::uuid),('000380E','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),('061315J','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),('005909C','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),
  ('114669G','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),('000468G','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),('064581M','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),('114671B','fa0e0d13-838a-42ff-b6a3-9cea84bd80b2'),
  ('118468F','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('117352D','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('082877A','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('060904G','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),
  ('006441D','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('082914A','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('093855E','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('111866D','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),
  ('007448M','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('117617F','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('072495J','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('108764C','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),
  ('111671D','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('077470M','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),('079025E','68022bdf-43e8-44b3-ac14-e9eed9f71e83'),
  ('067604G','22657140-1cb0-4fa7-91df-90518ea8b35b'),('084284K','22657140-1cb0-4fa7-91df-90518ea8b35b'),('068778K','22657140-1cb0-4fa7-91df-90518ea8b35b'),('068782C','22657140-1cb0-4fa7-91df-90518ea8b35b'),('080466C','22657140-1cb0-4fa7-91df-90518ea8b35b'),
  ('084268K','9d22a19e-c3f7-4012-b738-17bc0b481e7f'),('084256C','9d22a19e-c3f7-4012-b738-17bc0b481e7f'),
  ('106623K','8e1adb6c-e069-43db-9584-bd054255e702'),('077512F','8e1adb6c-e069-43db-9584-bd054255e702'),('077516B','8e1adb6c-e069-43db-9584-bd054255e702'),
  ('116623E','1822b40a-8b13-44dc-8c37-106ae31bb447'),('084516K','f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6'),('089205G','1719c3ba-1ddf-483e-935e-c750124ba99c'),
  ('084823K','fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'),('010438J','fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'),('0101393','f30cd2cd-01fc-458e-a061-b7aa5faa8a00'),
  ('048930F','42ea5eb7-d243-4e4d-a780-22858a090377'),('109236H','42ea5eb7-d243-4e4d-a780-22858a090377')
), clock as (select (now() at time zone 'Australia/Melbourne')::date as today, extract(year from now() at time zone 'Australia/Melbourne')::int as t
), c as (
  select k.code, k.provider_id, co.id as course_id, sl.code as level_code,
         (select coalesce(array_agg(distinct y order by y) filter (where y >= cl.t), '{}') from
            (select extract(year from portal.intake_next_key_v1(i.intake_label, i.intake_year, i.start_date, cl.today))::int y
               from catalogue.course_intakes i where i.course_id = co.id and i.status = 'active') q) as intake_years, cl.t
    from k cross join clock cl
    left join catalogue.courses co on co.provider_id = k.provider_id and co.course_code = k.code and co.lifecycle_status = 'active'
    left join ref.study_levels sl on sl.id = co.study_level_id
), a as (
  select s.id, s.provider_id, s.name, s.publication_status, s.source_url, s.study_start_label, s.academic_year,
         coalesce(extract(year from s.study_start_date)::int, (regexp_match(coalesce(s.study_start_label, ''), '\m((19|20)[0-9]{2})\M'))[1]::int, s.academic_year) as year_used,
         coalesce((select array_agg(m[1]::int) from regexp_matches(coalesce(s.study_start_label, ''), '\m((?:19|20)[0-9]{2})\M', 'g') m), '{}') as label_years,
         coalesce(s.study_start_label, '') ~* '\m(19|20)[0-9]{2}\M.*\m(to|until|through)\M.*\m(19|20)[0-9]{2}\M' as label_is_range,
         p.facts->'levels' as levels, left(p.facts->>'levels_text', 200) as levels_text,
         coalesce(p.facts#>>'{ai,answer,detail,course_scope}' = 'provider_wide' and (p.facts#>>'{ai,checks,detail,course_scope}')::boolean, false) as scope_proved,
         d.decision as scope_decision, coalesce(d.decided_by = security.system_actor_id(), false) as decided_by_system,
         (select h.reason from pipeline.scholarship_publication_holds h where h.scholarship_id = s.id and h.released_at is null) as hold_reason
    from scholarship.scholarships s
    left join pipeline.scholarship_pages p on p.scholarship_id = s.id and p.read_status = 'read'
    left join pipeline.scholarship_scope_decisions d on d.scholarship_id = s.id
   where s.lifecycle_status = 'active' and s.provider_id in (select provider_id from k)
     and not exists (select 1 from security.layer4_search_blocked_scholarships b where b.scholarship_id = s.id)
), x as (
  select c.code, c.course_id, c.level_code, c.intake_years, a.*, m.mapping_basis,
         case
           when a.publication_status <> 'published' then 'NOT_PUBLISHED'
           when m.scholarship_id is null and a.scope_decision = 'none' and a.decided_by_system then 'NO_LINK_SYSTEM_NONE'
           when m.scholarship_id is null and a.scope_proved then 'NO_LINK_SCOPE_PROVED'
           when m.scholarship_id is null then 'NO_LINK_OTHER'
           when a.year_used is null or a.year_used = any (c.intake_years) or (cardinality(c.intake_years) = 0 and a.year_used >= c.t) then 'LISTED'
           when c.intake_years && a.label_years
             or (a.label_is_range and exists (select 1 from unnest(c.intake_years) y where y between a.label_years[1] and a.label_years[cardinality(a.label_years)])) then 'HIDDEN_SECOND_YEAR'
           when a.year_used = c.t and not exists (select 1 from a o where o.provider_id = a.provider_id and o.id <> a.id and o.publication_status = 'published'
                  and security.scholarship_series_key_v1(o.name) = security.scholarship_series_key_v1(a.name) and o.year_used > a.year_used) then 'HIDDEN_ONE_YEAR_BACK'
           else 'HIDDEN_OTHER_YEAR' end as outcome,
         m.scholarship_id is not null and a.publication_status = 'published' and c.level_code not in ('doctorate', 'masters_research')
           and (a.name || ' ' || coalesce(a.levels_text, '')) ~* '\m(phd|doctoral|doctorate|hdr|higher degree by research)\M' and (a.name || ' ' || coalesce(a.levels_text, '')) !~* '\m(coursework|undergraduate|bachelor)\M' as flag_research_only,
         m.scholarship_id is not null and a.publication_status = 'published' and m.mapping_basis = 'sweep_level_field_scope' and a.levels ? 'postgraduate_coursework'
           and c.level_code in ('masters', 'masters_coursework', 'masters_extended', 'graduate_certificate', 'graduate_diploma')
           and coalesce(a.levels_text, '') !~* '(postgrad|master|graduate (cert|dip)|coursework)' as flag_level_not_in_sentence,
         m.scholarship_id is not null and a.publication_status = 'published' and a.source_url ~* '/(blog|blogs|stories|articles?|news)/' as flag_article,
         m.scholarship_id is not null and a.publication_status = 'published' and a.name ~* '\m(exchange|mobility|study abroad)\M' as flag_exchange
    from c left join a on a.provider_id = c.provider_id
    left join scholarship.course_mappings m on m.scholarship_id = a.id and m.course_id = c.course_id and m.mapping_state = 'mapped'
)
select code, provider_id, course_id, level_code, intake_years,
       count(*) filter (where outcome = 'LISTED') as listed, count(*) filter (where outcome like 'HIDDEN%') as hidden_by_year, count(*) filter (where outcome like 'NO_LINK%') as not_linked, count(*) filter (where outcome = 'NOT_PUBLISHED') as not_published,
       jsonb_agg(jsonb_build_object('award', name, 'outcome', outcome, 'year', year_used, 'label', study_start_label, 'basis', mapping_basis, 'hold', hold_reason,
                 'flags', array_remove(array[case when flag_research_only then 'RESEARCH_ONLY' end, case when flag_level_not_in_sentence then 'LEVEL_NOT_IN_SENTENCE' end, case when flag_article then 'ARTICLE' end, case when flag_exchange then 'EXCHANGE' end], null)) order by outcome, name)
         filter (where outcome in ('LISTED', 'HIDDEN_ONE_YEAR_BACK', 'HIDDEN_SECOND_YEAR', 'NO_LINK_SYSTEM_NONE', 'NO_LINK_SCOPE_PROVED') or ((outcome like 'NO_LINK%' or outcome = 'NOT_PUBLISHED') and name ~* 'international|vice.chancellor|excellence|merit')) as awards
  from x group by code, provider_id, course_id, level_code, intake_years order by provider_id, code
 limit 60;
