-- Read-only current coverage. Retain registration IDs when comparing snapshots. NULL active sources are not new coverage.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) ,
covered as materialized (select course_id from security.aer_covered_courses_v1()),
year as (select security.d74_reporting_year_v1() yr),
intake as (select i.course_id, bool_or(i.start_date is not null) as dated, bool_or(i.application_deadline is not null) as deadline from catalogue.course_intakes i,year where i.status='active' and i.intake_year=yr group by 1),
fees as (select distinct f.course_id from catalogue.course_fees f,year where f.status='active' and f.fee_year=yr and f.audience='international' and f.fee_type='provider_current_tuition'),
links as (select distinct course_id from catalogue.course_links where link_type='official_course' and status='active'),
english as (select distinct course_id from catalogue.course_english_requirements where status='active'),
camp as (select course_id,bool_or(delivery_mode is not null) campus_delivery from catalogue.course_campuses group by 1),
obs as materialized (
 select c.pid,c.name,c.id,c.code, yr, array_remove(array[
 case when li.course_id is null then 'official_url' end,
 case when ae.course_id is null then 'academic_entry' end,
 case when fe.course_id is null then 'fees' end,
 case when not coalesce(it.dated,false) then 'intakes' end,
 case when not coalesce(it.deadline,false) then 'deadline' end,
 case when en.course_id is null then 'english' end,
 case when nullif(trim(k.description),'') is null then 'description' end,
 case when k.duration_value is null or k.duration_unit is null then 'duration' end,
 case when k.delivery_mode is null and not coalesce(cc.campus_delivery,false) then 'delivery' end,
 case when cc.course_id is null then 'campus' end,
 case when k.study_level_id is null then 'level' end,
 case when k.primary_field_id is null then 'field_of_study' end
 ],null) as gaps
 from courses c join catalogue.courses k on k.id=c.id cross join year
 left join covered ae on ae.course_id=c.id left join fees fe on fe.course_id=c.id left join intake it on it.course_id=c.id
 left join english en on en.course_id=c.id left join links li on li.course_id=c.id left join camp cc on cc.course_id=c.id
), awards as (
select s.provider_id,count(*) as published,count(*)filter(where not exists(select from scholarship.course_mappings sm where sm.scholarship_id=s.id and sm.mapping_state='mapped')) as unmapped
from scholarship.scholarships s where s.lifecycle_status='active' and s.publication_status='published' group by 1)
select name,pid,yr,count(*) as courses,count(*)filter(where cardinality(gaps)=0) as all_12_present,
 count(*)filter(where 'official_url'=any(gaps)) as missing_official_url,
 count(*)filter(where 'academic_entry'=any(gaps)) as missing_academic_entry,
 count(*)filter(where 'fees'=any(gaps)) as missing_fees,
 count(*)filter(where 'intakes'=any(gaps)) as missing_intakes,
 count(*)filter(where 'deadline'=any(gaps)) as missing_deadline,
 count(*)filter(where 'english'=any(gaps)) as missing_english,
 count(*)filter(where 'description'=any(gaps)) as missing_description,
 count(*)filter(where 'duration'=any(gaps)) as missing_duration,
 count(*)filter(where 'delivery'=any(gaps)) as missing_delivery,
 count(*)filter(where 'campus'=any(gaps)) as missing_campus,
 count(*)filter(where 'level'=any(gaps)) as missing_level,
 count(*)filter(where 'field_of_study'=any(gaps)) as missing_field_of_study,
sum(cardinality(gaps)) as missing_cells,coalesce(max(published),0) as published_awards,coalesce(max(unmapped),0) as unmapped_awards
from obs left join awards on provider_id=pid group by name,pid,yr order by missing_academic_entry desc, name,pid;
