with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) ,covered as materialized (select course_id from security.aer_covered_courses_v1()),
q as materialized (select c.name,c.id,c.pid,b.status,b.identity_basis,b.evidence_id,a.content_hash,a.storage_path,g.action,g.reason,
g.executed->>'queued' as queued, o.outcome, b.read_status 
from courses c left join pipeline.coverage_course_pages b on b.course_id=c.id left join pipeline.evidence_artifacts a on a.id=b.evidence_id
left join pipeline.gap_controller_state g on g.course_id=c.id and g.attribute='academic_entry' and g.reporting_year=security.d74_reporting_year_v1()
left join pipeline.aer_course_outcomes o on o.course_id=c.id
where not exists(select 1 from covered v where v.course_id=c.id))
select q.name,q.pid,count(*) as aer_missing, count(*)filter(where status='bound' and storage_path is not null) as stored_bound,
 count(*)filter(where j.evidence_id is not null) as prepared_bound, count(*)filter(where j.evidence_id is not null and identity_basis in ('cricos_code','adapter_code')) as prepared_code,
count(*)filter(where action='queue_read') as queue_read,count(*)filter(where action='closed') as closed_uncovered,
count(*)filter(where action='resolve') as resolve_uncovered,count(*)filter(where action='refind_page') as refind_page,
count(*)filter(where outcome='admitted_provider') as provider_flag_only,count(*)filter(where outcome='admitted_course') as course_flag_only
from q left join lateral(select r.evidence_id from pipeline.reader_job_results r where q.status='bound' and q.storage_path is not null and r.evidence_id=q.evidence_id and r.evidence_sha256=q.content_hash and r.route='page_text_v1' and r.status='ok' and r.output->>'text_truncated'='false' and nullif(trim(r.output->>'text'),'') is not null order by r.recorded_at desc limit 1) j on true
group by 1,2 order by 6 desc,3 desc,1;
