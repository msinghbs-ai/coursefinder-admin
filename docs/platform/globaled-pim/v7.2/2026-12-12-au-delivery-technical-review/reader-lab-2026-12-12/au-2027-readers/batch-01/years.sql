-- Read-only current coverage. Retain registration IDs when comparing snapshots. NULL active sources are not new coverage.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) ,
 fees as materialized (
 select c.id, max(f.fee_year) filter(where f.fee_year<2027) as older, bool_or(f.fee_year=2027) as exact, bool_or(f.fee_year>2027) as newer from courses c join catalogue.course_fees f on f.course_id=c.id where f.status='active' and f.audience='international' and f.fee_type='provider_current_tuition' group by c.id),
 dates as materialized (select c.id,max(i.intake_year) filter(where i.intake_year<2027 and i.start_date is not null) older, bool_or(i.intake_year=2027 and i.start_date is not null) as exact, bool_or(i.intake_year>2027 and i.start_date is not null) as newer,
 max(i.intake_year)filter(where i.intake_year<2027 and i.application_deadline is not null) old_close,bool_or(i.intake_year=2027 and i.application_deadline is not null) as exact_close, bool_or(i.intake_year>2027 and i.application_deadline is not null) as newer_close
 from courses c join catalogue.course_intakes i on i.course_id=c.id where i.status='active' group by c.id),
 mapping as materialized (select provider_id,string_agg(module||'@'||active_version::text,', ' order by module) active_versions from pipeline.mapping_module_state where active_version is not null group by 1)
 select c.name,c.pid,count(*) courses,
 count(*)filter(where f.exact) fee_2027,count(*)filter(where f.exact is not true and f.older is not null and f.newer is not true) fee_pre2027_only,count(*)filter(where f.exact is not true and f.newer) fee_later_without_2027,count(*)filter(where f.exact is not true and f.older is null and f.newer is not true) fee_no_dated_value,
 count(*)filter(where d.exact) intake_2027,count(*)filter(where d.exact is not true and d.older is not null and d.newer is not true) intake_pre2027_only,count(*)filter(where d.exact is not true and d.newer) intake_later_without_2027,count(*)filter(where d.exact is not true and d.older is null and d.newer is not true) intake_no_dated_value,
 count(*)filter(where d.exact_close) deadline_2027,count(*)filter(where d.exact_close is not true and d.old_close is not null and d.newer_close is not true) deadline_pre2027_only,count(*)filter(where d.exact_close is not true and d.newer_close) deadline_later_without_2027,count(*)filter(where d.exact_close is not true and d.old_close is null and d.newer_close is not true) deadline_no_dated_value,
 max(m.active_versions) as active_versions
 from courses c left join fees f on c.id=f.id left join dates d on c.id=d.id left join mapping m on m.provider_id=c.pid group by 1,2 order by 5 desc,9 desc,1;
