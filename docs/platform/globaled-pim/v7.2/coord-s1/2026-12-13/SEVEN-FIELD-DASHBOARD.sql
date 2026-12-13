-- PC-OD3-20261213-02. Run each statement separately in a read-only context on fxcwkweaxjtknorudmwp.
-- Melbourne time. Example reporting year 2027. Check the active reporting year before comparing.
-- See OD3-CANDIDATES-AND-C23.sql for the separate course identity and intake proof checks.

-- 1. Snapshot source. Keep the two overlapping scopes separate. Order for all arrays.
-- description, official_link, fees, intakes, academic_entry, english, scholarships.
-- Compare the seven indicators in the published dashboard query across two scopes.
-- Keep the dashboard presence definitions. These are not publication or evidence tests.
-- Run on the approved project as a read-only statement. Field names and scope are reporting parameters.
with params as (select security.d74_reporting_year_v1() as yr, (now() at time zone 'Australia/Melbourne')::date as today),
base as materialized (
  select c.id, c.provider_id, p.display_name, upper(split_part(p.stable_key,':',3)) as cricos, pt.code as kind, c.open_to_international, q.yr,
    nullif(btrim(c.description), '') is not null as descr,
    exists (select 1 from catalogue.course_links x where x.course_id=c.id and x.link_type='official_course'
       and x.status='active' and (x.audience='international' or x.audience is null) and x.url ~* '^https?://'
       and (x.valid_from is null or x.valid_from<=q.today) and (x.valid_to is null or x.valid_to>=q.today)) as link,
    exists (select 1 from catalogue.course_fees x where x.course_id=c.id and x.status='active' and x.fee_year=q.yr) as fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id=c.id and x.status='active' and x.intake_year=q.yr and x.start_date is not null) as intake,
    exists (select 1 from catalogue.course_entry_requirements x where x.course_id=c.id and x.status='active') as entry,
    exists (select 1 from catalogue.course_english_requirements x where x.course_id=c.id and x.status='active') as english,
    exists (select 1 from search.course_documents x where x.course_id=c.id and x.has_scholarship) as scholarship,
    cy.evidence_id is not null as cycle_copy,
    exists (select 1 from pipeline.reader_job_results rr where rr.route='fields_v1' and rr.evidence_id=cy.evidence_id) as cycle_read
  from catalogue.courses c
  join catalogue.providers p on p.id=c.provider_id
  join ref.provider_types pt on pt.id=p.provider_type_id
  join ref.countries co on co.id=p.country_id
  cross join params q
  left join pipeline.course_page_cycle_state cy on cy.course_id=c.id
  where co.iso_alpha2='AU' and pt.code in ('university','university_college')
    and c.lifecycle_status='active' and p.lifecycle_status='active'
), scoped as materialized (
  select b.*, g.scope, b.descr::int+b.link::int+b.fee::int+b.intake::int+b.entry::int+b.english::int+b.scholarship::int as present
  from base b cross join lateral (values ('dashboard',b.kind='university'),('international',b.open_to_international is true)) g(scope,keep)
  where g.keep
),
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
feedrule as (select distinct provider_id from pipeline.reader_rules
             where rule_key = 'feed_page_template' and scope = 'provider' and state = 'active' and retired_at is null),
dsc as (select provider_id, count(*) filter (where outcome = 'admitted' and withdrawn_at is null) n
        from pipeline.course_description_machine_admissions group by 1),
by_provider as (
select s.scope, s.yr, s.provider_id, s.display_name, s.cricos,s.kind, count(*) as courses, count(*) filter(where s.present=7) complete,
       array[count(*) filter(where s.descr),
             count(*) filter(where s.link),
             count(*) filter(where s.fee),
             count(*) filter(where s.intake),
             count(*) filter(where s.entry),
             count(*) filter(where s.english),
             count(*) filter(where s.scholarship)] as filled,
       array[count(*) filter(where s.present=6 and not s.descr),
             count(*) filter(where s.present=6 and not s.link),
             count(*) filter(where s.present=6 and not s.fee),
             count(*) filter(where s.present=6 and not s.intake),
             count(*) filter(where s.present=6 and not s.entry),
             count(*) filter(where s.present=6 and not s.english),
             count(*) filter(where s.present=6 and not s.scholarship)] as last_gaps,
       count(*) filter(where s.cycle_copy) as cycle_copies, count(*) filter(where s.cycle_read) as fields_results,
       count(*) filter(where a.outcome='admitted_provider' and not s.entry) as matrix_signal,
       count(*) filter(where a.outcome='admitted_provider' and not s.entry and s.present=6) as matrix_last
from scoped s left join pipeline.aer_course_outcomes a on a.course_id=s.id
group by 1,2,3,4,5,6
)
select now() at time zone 'Australia/Melbourne' as measured_at, b.*, 
       array[case when dsc.n>0 then 'Yes' else 'Built, not run' end,
             case when fr.provider_id is not null then 'Yes' else 'Partial' end,
             case when coalesce(mods.fees,false) or fsr.n>0 then 'Yes' else 'No' end,
             case when coalesce(mods.intakes,false) and cal.provider_id is not null then 'Yes'
                  when coalesce(mods.intakes,false) or cal.provider_id is not null then 'Partial' else 'No' end,
             case when aer.ok>0 then 'Yes' when ems.html+ems.pdf+ems.xls>0 then 'Source only' else 'No' end,
             case when coalesce(mods.english,false) then 'Yes' else 'Partial' end,
             case when coalesce(mods.schol,false) then 'Yes' else 'Partial' end] as readers,
       coalesce(mods.fees,false) as fee_rule,coalesce(fsr.n,0) as schedules,
       coalesce(mods.intakes,false) as intake_rule,cal.edition_year as calendar_year,
       coalesce(ems.html+ems.pdf+ems.xls,0) as entry_sources
from by_provider b
left join mods on mods.provider_id=b.provider_id
left join fsr on fsr.provider_cricos=b.cricos
left join cal on cal.provider_id=b.provider_id
left join aer on aer.provider_id=b.provider_id
left join ems on ems.provider_id=b.provider_id
left join feedrule fr on fr.provider_id=b.provider_id
left join dsc on dsc.provider_id=b.provider_id
order by scope,display_name,provider_id;

-- 2. Status of provider-level academic entry for the course-row gaps in 45 universities.
with missing_entry as materialized (select c.id,p.display_name, c.course_code, c.provider_id from catalogue.courses c join catalogue.providers p on p.id=c.provider_id join ref.provider_types pt on pt.id=p.provider_type_id join ref.countries co on co.id=p.country_id
  where co.iso_alpha2='AU' and pt.code='university' and c.lifecycle_status='active' and p.lifecycle_status='active'
   and not exists (select 1 from catalogue.course_entry_requirements x where x.course_id=c.id and x.status='active'))
select coalesce(a.outcome,'NO_OUTCOME') outcome, count(*) gaps, count(distinct c.provider_id) providers,min(a.built_at) oldest,max(a.built_at) latest from missing_entry c left join pipeline.aer_course_outcomes a on a.course_id=c.id group by 1 order by 2 desc;

-- 3. Status recorded against the only missing indicator per course in 45 universities.
-- Compare the seven indicators in the published dashboard query across two scopes.
-- Keep the dashboard presence definitions. These are not publication or evidence tests.
-- Run on the approved project as a read-only statement. Field names and scope are reporting parameters.
with params as (select security.d74_reporting_year_v1() as yr, (now() at time zone 'Australia/Melbourne')::date as today),
base as materialized (
  select c.id, c.provider_id, p.display_name, pt.code as kind, c.open_to_international, q.yr,
    nullif(btrim(c.description), '') is not null as descr,
    exists (select 1 from catalogue.course_links x where x.course_id=c.id and x.link_type='official_course'
       and x.status='active' and (x.audience='international' or x.audience is null) and x.url ~* '^https?://'
       and (x.valid_from is null or x.valid_from<=q.today) and (x.valid_to is null or x.valid_to>=q.today)) as link,
    exists (select 1 from catalogue.course_fees x where x.course_id=c.id and x.status='active' and x.fee_year=q.yr) as fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id=c.id and x.status='active' and x.intake_year=q.yr and x.start_date is not null) as intake,
    exists (select 1 from catalogue.course_entry_requirements x where x.course_id=c.id and x.status='active') as entry,
    exists (select 1 from catalogue.course_english_requirements x where x.course_id=c.id and x.status='active') as english,
    exists (select 1 from search.course_documents x where x.course_id=c.id and x.has_scholarship) as scholarship,
    cy.evidence_id is not null as cycle_copy,
    exists (select 1 from pipeline.reader_job_results rr where rr.route='fields_v1' and rr.evidence_id=cy.evidence_id) as cycle_read
  from catalogue.courses c
  join catalogue.providers p on p.id=c.provider_id
  join ref.provider_types pt on pt.id=p.provider_type_id
  join ref.countries co on co.id=p.country_id
  cross join params q
  left join pipeline.course_page_cycle_state cy on cy.course_id=c.id
  where co.iso_alpha2='AU' and pt.code in ('university','university_college')
    and c.lifecycle_status='active' and p.lifecycle_status='active'
), scoped as materialized (
  select b.*, g.scope, b.descr::int+b.link::int+b.fee::int+b.intake::int+b.entry::int+b.english::int+b.scholarship::int as present
  from base b cross join lateral (values ('dashboard',b.kind='university'),('international',b.open_to_international is true)) g(scope,keep)
  where g.keep
)
, last_gap as materialized (
  select sc.*, case when not descr then 'description' when not link then 'official_link' when not fee then 'fees'
    when not intake then 'intakes' when not entry then 'entry' when not english then 'english'
    else 'scholarships' end as field
  from scoped sc where sc.scope='dashboard' and sc.present=6
), routed as materialized (
  select g.provider_id, g.display_name, g.id, g.field, g.open_to_international, g.cycle_copy, g.cycle_read,
    case when g.field='entry' then coalesce(a.outcome,'NO_AER_OUTCOME')
         when g.field='description' then coalesce(d.reason_code,d.outcome,'NO_DESCRIPTION_DECISION')
         when g.field='scholarships' then 'NO_SCHOLARSHIP_FLAG'
         else coalesce(nullif(split_part(l.held_reasons[1],':',1),''),l.outcome,'NO_FIELD_LEDGER_OUTCOME') end as recorded,
    case when g.field='entry' then a.built_at when g.field='description' then d.created_at else l.last_checked_at end as observed
  from last_gap g
  left join pipeline.aer_course_outcomes a on a.course_id=g.id and g.field='entry'
  left join lateral (select m.reason_code, m.outcome, m.created_at from pipeline.course_description_machine_admissions m
      where g.field='description' and m.course_id=g.id and m.withdrawn_at is null order by m.created_at desc, m.id desc limit 1) d on true
  left join pipeline.field_check_ledger l on g.id=l.course_id and l.field=g.field and l.reporting_year=g.yr
)
select field,recorded,count(*) as courses, count(*) filter(where open_to_international is true) as eligible, 
       count(*) filter(where cycle_copy) as with_cycle_copy, count(*) filter(where cycle_read) as with_fields_result,
       max(observed) as newest_record
 from routed group by 1,2 order by field, courses desc;

-- 4. Sample only. First eligible code per provider. These are DB functions, not public HTTP checks.
-- Compare the seven indicators in the published dashboard query across two scopes.
-- Keep the dashboard presence definitions. These are not publication or evidence tests.
-- Run on the approved project as a read-only statement. Field names and scope are reporting parameters.
with params as (select security.d74_reporting_year_v1() as yr, (now() at time zone 'Australia/Melbourne')::date as today),
base as materialized (
  select c.id, c.provider_id, p.display_name, pt.code as kind, c.open_to_international, q.yr,
    nullif(btrim(c.description), '') is not null as descr,
    exists (select 1 from catalogue.course_links x where x.course_id=c.id and x.link_type='official_course'
       and x.status='active' and (x.audience='international' or x.audience is null) and x.url ~* '^https?://'
       and (x.valid_from is null or x.valid_from<=q.today) and (x.valid_to is null or x.valid_to>=q.today)) as link,
    exists (select 1 from catalogue.course_fees x where x.course_id=c.id and x.status='active' and x.fee_year=q.yr) as fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id=c.id and x.status='active' and x.intake_year=q.yr and x.start_date is not null) as intake,
    exists (select 1 from catalogue.course_entry_requirements x where x.course_id=c.id and x.status='active') as entry,
    exists (select 1 from catalogue.course_english_requirements x where x.course_id=c.id and x.status='active') as english,
    exists (select 1 from search.course_documents x where x.course_id=c.id and x.has_scholarship) as scholarship,
    cy.evidence_id is not null as cycle_copy,
    exists (select 1 from pipeline.reader_job_results rr where rr.route='fields_v1' and rr.evidence_id=cy.evidence_id) as cycle_read
  from catalogue.courses c
  join catalogue.providers p on p.id=c.provider_id
  join ref.provider_types pt on pt.id=p.provider_type_id
  join ref.countries co on co.id=p.country_id
  cross join params q
  left join pipeline.course_page_cycle_state cy on cy.course_id=c.id
  where co.iso_alpha2='AU' and pt.code in ('university','university_college')
    and c.lifecycle_status='active' and p.lifecycle_status='active'
), scoped as materialized (
  select b.*, g.scope, b.descr::int+b.link::int+b.fee::int+b.intake::int+b.entry::int+b.english::int+b.scholarship::int as present
  from base b cross join lateral (values ('dashboard',b.kind='university'),('international',b.open_to_international is true)) g(scope,keep)
  where g.keep
)
, candidates as materialized (
  select distinct on (b.provider_id) b.provider_id, b.display_name, c.course_code, b.id
    from scoped b join pipeline.aer_course_outcomes a on a.course_id=b.id
    join catalogue.courses c on c.id=b.id
   where b.scope='dashboard' and b.present=6 and not b.entry and a.outcome='admitted_provider'
     and b.open_to_international is true and c.course_code is not null
   order by b.provider_id,c.course_code,b.id
), checks as materialized (
  select u.*, k.country, public.website_v3_course(u.course_code,k.country) as w, public.zoho_v3_course(u.course_code,k.country) as z
  from candidates u cross join (values('IN'),('CN')) k(country)
)
select now() at time zone 'Australia/Melbourne' as checked_at, left(display_name,42) as provider, course_code, country,
       w#>>'{item,entry,resolution,outcome}' as website, z#>>'{item,entry,resolution,outcome}' as zoho,
       w#>>'{item,entry,resolution,rule}' as rule, 
       nullif(w#>>'{item,entry,resolution,rows,0,source_url}','') is not null as source,
       (w#>>'{item,course_id}'=z#>>'{item,course_id}') as same_course
  from checks order by provider, country;

-- 5. D74 judgements in the previous 24 hours across the 53 providers, all audiences.
with providers as (
select p.id from catalogue.providers p join ref.countries co on p.country_id=co.id join ref.provider_types t on t.id=p.provider_type_id
where co.iso_alpha2='AU' and t.code in ('university','university_college') and p.lifecycle_status='active')
select now() at time zone 'Australia/Melbourne' as at_time, b.field, count(*) rows_judged,
       count(*) filter(where d.reason='FIELD_ALREADY_FILLED' or d.writer_reason='FIELD_ALREADY_FILLED') as already_filled,
       count(*) filter(where d.receipt_id is not null) as receipted,
       count(distinct d.course_id) filter(where d.receipt_id is not null) as distinct_receipted_courses,
       count(distinct b.id) batches
  from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id join providers p on b.provider_id=p.id
 where b.created_at>=now()-interval '24 hours'
 group by 1,2 order by 3 desc;

-- 6. Reader version and settings used by jobs, system-wide.
select now() at time zone 'Australia/Melbourne' as observed,security.reader_build_intended_v1() ->> 'state' as confirmation,security.reader_build_intended_v1() ->> 'build' as intended,left(security.d74_build_key_v1(),8) as d74_key, (select jsonb_agg(y) from (select coalesce(reader_build,'missing') as build,state,count(*) as jobs,count(distinct settings_sha256) as settings,sum(items_done) as done,sum(items_failed) as failed,sum(items_reused) reused,max(created_at) last from pipeline.reader_jobs where created_at>now()-interval '24 hours' group by 1,2 order by 3 desc limit 10)y) as jobs,
(select jsonb_agg(y) from (select outcome, count(*) n, count(distinct provider_id) providers,count(*) filter(where saved_version is not null) saved,max(at) latest from pipeline.mapping_autobuild_runs where at>now()-interval '24 hours' group by 1 order by 2 desc limit 8)y) as autos,
(select jsonb_agg(y) from (select module, count(*) n,count(*) filter(where activation_id is not null) activated,count(*) filter(where rollback_id is not null) rolled_back,max(attempted_at) latest from pipeline.mapping_autoswitch_attempts where attempted_at>now()-interval '24 hours' group by 1)y) as switches;
