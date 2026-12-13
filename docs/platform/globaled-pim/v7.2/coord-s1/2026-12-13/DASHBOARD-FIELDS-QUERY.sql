with prov as (
  select p.id, p.display_name uni, upper(split_part(p.stable_key,':',3)) cricos
  from catalogue.providers p
  where p.country_id = 'e89cc13b-43b5-4255-8f26-45ef6d86141b'
    and p.provider_type_id = 'd8a6f343-86cb-4063-b2fa-c3df87ea75f4'
    and p.lifecycle_status = 'active'),
ry as (select security.d74_reporting_year_v1() y),
c as (select c.* from catalogue.courses c join prov on prov.id = c.provider_id where c.lifecycle_status = 'active'),
f as (
  select c.provider_id,
    count(*) n,
    count(*) filter (where c.display_title is not null) title,
    count(*) filter (where c.course_code is not null) code,
    count(*) filter (where c.study_level_id is not null) lvl,
    count(*) filter (where c.primary_field_id is not null) fld,
    count(*) filter (where c.duration_value is not null) dur,
    count(*) filter (where c.delivery_mode is not null) dlv,
    count(*) filter (where c.study_load is not null) load,
    count(*) filter (where c.open_to_international is not null) intl,
    count(*) filter (where exists (select 1 from catalogue.course_campuses x where x.course_id = c.id)) camp,
    count(*) filter (where nullif(btrim(c.description), '') is not null) descr,
    count(*) filter (where exists (select 1 from catalogue.course_links x where x.course_id = c.id and x.link_type = 'official_course' and x.status = 'active' and (x.audience = 'international' or x.audience is null) and x.url ~* '^https?://' and (x.valid_from is null or x.valid_from <= (now() at time zone 'Australia/Melbourne')::date) and (x.valid_to is null or x.valid_to >= (now() at time zone 'Australia/Melbourne')::date))) link,
    count(*) filter (where exists (select 1 from catalogue.course_fees x where x.course_id = c.id and x.status = 'active' and x.fee_year = (select y from ry))) fee,
    count(*) filter (where exists (select 1 from catalogue.course_intakes x where x.course_id = c.id and x.status = 'active' and x.intake_year = (select y from ry) and x.start_date is not null)) intake,
    count(*) filter (where exists (select 1 from catalogue.course_entry_requirements x where x.course_id = c.id and x.status = 'active')) entry,
    count(*) filter (where exists (select 1 from catalogue.course_english_requirements x where x.course_id = c.id and x.status = 'active')) eng,
    count(*) filter (where exists (select 1 from search.course_documents x where x.course_id = c.id and x.has_scholarship)) schol
  from c group by 1),
mods as (select provider_id, string_agg(module || ' v' || active_version, ', ') m,
           bool_or(module = 'fees') fees, bool_or(module = 'intakes') intakes,
           bool_or(module = 'english') english, bool_or(module = 'scholarships') schol
         from pipeline.mapping_module_state where active_version is not null group by 1),
fsr as (select provider_cricos, string_agg(distinct coalesce(format, 'pdf') || ' ' || fee_year, ', ') fmt, count(*) n,
          min(url) url from pipeline.fee_schedule_registrations where state = 'active' and not capture_only group by 1),
cal as (select distinct on (provider_id) provider_id, source_url, edition_year
        from pipeline.calendar_qualify_decisions
        where verdict = 'approved' and withdrawn_at is null
        order by provider_id, decided_at desc),
aer as (select provider_id, count(*) filter (where state in ('reviewed', 'active', 'qualified')) ok, count(*) n
        from pipeline.aer_table_mappings group by 1),
ems as (select provider_id,
          count(*) filter (where url !~* '\.(pdf|xlsx?|csv)(\?|$)') html,
          count(*) filter (where url ~* '\.pdf(\?|$)') pdf,
          count(*) filter (where url ~* '\.(xlsx?|csv)(\?|$)') xls,
          min(url) url
        from pipeline.entry_matrix_sources where status = 'read' group by 1),
feedrule as (select provider_id from pipeline.reader_rules
             where rule_key = 'feed_page_template' and scope = 'provider' and state = 'active' and retired_at is null),
dsc as (select provider_id, count(*) filter (where outcome = 'admitted' and withdrawn_at is null) n
        from pipeline.course_description_machine_admissions group by 1),
rows as (
  select prov.uni, prov.cricos, f.n::int courses, x.*
  from prov join f on f.provider_id = prov.id
  left join mods on mods.provider_id = prov.id
  left join fsr on fsr.provider_cricos = prov.cricos
  left join cal on cal.provider_id = prov.id
  left join aer on aer.provider_id = prov.id
  left join ems on ems.provider_id = prov.id
  left join feedrule fr on fr.provider_id = prov.id
  left join dsc on dsc.provider_id = prov.id
  cross join lateral (values
    (1,  'Course details', 'Course title',     f.title,  'Yes', 'Course register import', 'CRICOS register and own course pages'),
    (2,  'Course details', 'Course code',      f.code,   'Yes', 'Course register import and course-code patterns (all universities)', 'Own course pages'),
    (3,  'Course details', 'Study level',      f.lvl,    'Yes', 'Course register import', 'CRICOS register'),
    (4,  'Course details', 'Field of study',   f.fld,    'Yes', 'Course register import', 'CRICOS register'),
    (5,  'Course details', 'Duration',         f.dur,    'Yes', 'Course register import', 'CRICOS register'),
    (6,  'Course details', 'Delivery mode',    f.dlv,    'Yes', 'Course register import', 'CRICOS register'),
    (7,  'Course details', 'Study load',       f.load,   'Yes', 'Course register import', 'CRICOS register'),
    (8,  'Course details', 'Campus',           f.camp,   'Yes', 'Course register import', 'CRICOS register (course locations)'),
    (9,  'Course details', 'Open to international students', f.intl, 'Yes', 'Course register import', 'CRICOS register'),
    (10, 'Course details', 'Description',      f.descr,
         case when dsc.n > 0 then 'Yes' else 'Built, not run' end,
         'Description reader (AI, pinned model, quotes checked)' || case when dsc.n > 0 then ' · ' || dsc.n || ' admitted' else '' end,
         'Stored course page'),
    (11, 'Course details', 'Course page link', f.link,
         case when fr.provider_id is not null then 'Yes' else 'Partial' end,
         case when fr.provider_id is not null then 'Data-feed link template + official link check'
              else 'Official link check only (no data-feed template)' end,
         'Own course pages / own data feed'),
    (12, 'Admission data', 'Fees (international, reporting year)', f.fee,
         case when coalesce(mods.fees, false) or fsr.n > 0 then 'Yes' else 'No' end,
         concat_ws(' + ', case when mods.fees then 'Course-page fee reader (mapping)' end,
                          case when fsr.n > 0 then 'Fee-list reader (' || fsr.n || ' list' || case when fsr.n > 1 then 's' else '' end || ')' end),
         concat_ws(' · ', case when mods.fees then 'Course pages' end, case when fsr.n > 0 then 'Fee list ' || fsr.fmt || ': ' || fsr.url end)),
    (13, 'Admission data', 'Intakes (dated, reporting year)',          f.intake,
         case when coalesce(mods.intakes, false) and cal.provider_id is not null then 'Yes'
              when coalesce(mods.intakes, false) or cal.provider_id is not null then 'Partial' else 'No' end,
         concat_ws(' + ', case when mods.intakes then 'Course-page intake reader (mapping)' end,
                          case when cal.provider_id is not null then 'Calendar ' || coalesce(cal.edition_year::text, '') || ' (Rule B)' end),
         concat_ws(' · ', case when mods.intakes then 'Course pages' end, case when cal.provider_id is not null then 'Calendar: ' || cal.source_url end)),
    (14, 'Admission data', 'Academic entry (AER)', f.entry,
         case when aer.ok > 0 then 'Yes' when ems.html + ems.pdf + ems.xls > 0 then 'Source only' else 'No' end,
         case when aer.ok > 0 then 'Entry table layout (' || aer.ok || ' reviewed)'
              when aer.n > 0 then 'Entry table layout drafted, not reviewed'
              else 'No table layout yet' end,
         case when ems.provider_id is not null then 'Entry pages stored: ' || ems.html || ' HTML, ' || ems.pdf || ' PDF, ' || ems.xls || ' Excel · ' || ems.url
              else 'No entry page stored' end),
    (15, 'Admission data', 'English',          f.eng,
         case when coalesce(mods.english, false) then 'Yes' else 'Partial' end,
         case when mods.english then 'English reader (switched on for this university)'
              else 'Shared English reader (not switched on for this university)' end,
         'Course pages / English policy page'),
    (16, 'Admission data', 'Scholarships',     f.schol,
         case when coalesce(mods.schol, false) then 'Yes' else 'Partial' end,
         case when mods.schol then 'Scholarship reader (switched on)' else 'Scholarship register feed only' end,
         'Scholarship pages / national register')
  ) as x(ord, grp, field, filled, reader, reader_detail, source))
select uni, cricos, (select y from ry) reporting_year, ord, grp, field, courses, filled::int filled, (courses - filled)::int missing,
       round(100.0 * filled / nullif(courses, 0))::int pct, reader, reader_detail, source
from rows order by uni, ord
