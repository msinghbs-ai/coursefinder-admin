-- One catalogue course per row. Check registration owners across active courses, including domestic-only rows.
with reg as (
 select upper(trim(r.registration_code)) code,count(distinct c.id) as owners
 from catalogue.courses c join catalogue.course_registrations r on r.course_id=c.id
 where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and c.lifecycle_status='active' and lower(r.scheme)='cricos' and coalesce(r.status,'active')='active'
 group by 1
)
select c.course_code as code,c.canonical_title as title,l.url as official,
 coalesce(reg.owners,0) as owners,
 exists(select from catalogue.course_registrations r where r.course_id=c.id and lower(r.scheme)='cricos' and coalesce(r.status,'active')='active' and upper(trim(r.registration_code))=c.course_code) as registered,
 exists(select from pipeline.manual_locks m where m.entity='course' and m.entity_id=c.id) as locked,
 exists(select from pipeline.layer4_review_items i where i.entity_type='course' and i.entity_id=c.id and i.status='pending' and i.field_code in ('official_course_url','official_course_link')) as pending
from catalogue.courses c
left join catalogue.course_links l on l.course_id=c.id and l.link_type='official_course' and l.status='active'
left join reg on reg.code=c.course_code
where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and c.lifecycle_status='active' and c.open_to_international
order by c.course_code;
