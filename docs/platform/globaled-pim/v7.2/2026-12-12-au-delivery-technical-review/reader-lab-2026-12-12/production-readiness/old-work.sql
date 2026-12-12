-- Read-only AER provider blockers. Do not use timestamps alone to reset or requeue anything.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) , backlog as (
 select 'matrix' kind,m.provider_id,m.id::text as work_id,null::text as course_code,m.source_id::text reference_id,m.content_hash as item_hash,s.content_hash as current_hash,
 m.state, m.attempts,m.leased_until,m.updated_at
 from pipeline.entry_matrix_runs m left join pipeline.entry_matrix_sources s on s.id=m.source_id where m.state in ('queued','leased')
 union all
 select 'course',f.provider_id,f.id::text, c.course_code,f.evidence_id::text,a.content_hash,b.content_hash,f.state,f.attempts,f.leased_until,f.updated_at
 from pipeline.field_enrich_items f left join catalogue.courses c on c.id=f.course_id left join pipeline.evidence_artifacts a on a.id=f.evidence_id
 left join pipeline.coverage_course_pages g on g.course_id=f.course_id left join pipeline.evidence_artifacts b on b.id=g.evidence_id
 where f.field='entry_requirements' and f.state in ('queued','waiting','ai','leased')
)
select u.name, q.kind,q.provider_id,q.work_id,q.course_code,q.reference_id,q.state,q.attempts,q.leased_until at time zone 'Australia/Melbourne' as lease_local,
q.updated_at at time zone 'Australia/Melbourne' as last_touch_local, (q.leased_until<now()) as expired, q.item_hash,q.current_hash,
case when q.current_hash is null or q.item_hash is null then 'VERIFY_SOURCE' when q.item_hash<>q.current_hash then 'SOURCE_CHANGED'
 when q.state='leased' and q.leased_until>=now() then 'ACTIVE_LEASE'
 when q.state='leased' and q.leased_until is null then 'CHECK_LEASE'
 when q.updated_at>now()-interval '24 hours' then 'CHECK_RECENT'
 else 'RECONCILE_OWNER_AND_OUTCOME' end as review
from backlog q join uni u on u.pid=q.provider_id order by 1,2,10,4;
