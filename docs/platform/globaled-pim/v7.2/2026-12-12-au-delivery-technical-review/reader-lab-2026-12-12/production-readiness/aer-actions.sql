-- This is a worklist for review, never an execution command. A page must still pass all live acceptance checks.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) , rules as materialized (
 select u.pid, security.reader_rule_v1(u.pid,'aer','heading_sections',null) v from uni u
), cfg as materialized (
 select pid,case when jsonb_typeof(v)='array' and security.aer_heading_section_problem_v1(security.aer_heading_section_mapping_v1(v)) is null then md5(v::text) end as rule_md5 from rules
), covered as materialized (select course_id from security.aer_covered_courses_v1()), work as materialized (
 select c.pid,c.name,c.id as course_id,c.code,b.identity_basis,b.evidence_id,e.content_hash, j.reader_build, cfg.rule_md5,
 case
 when exists(select from pipeline.manual_locks k where k.entity='course' and k.entity_id=c.id and k.field in ('entry_requirements','all')) then 'LOCKED'
 when exists(select from pipeline.layer4_review_items i where i.entity_type='course' and i.entity_id=c.id and i.field_code='course_entry_first_read' and i.status='pending') then 'HUMAN_REVIEW_PENDING'
 when exists(select from pipeline.field_enrich_items f where f.course_id=c.id and f.field='entry_requirements' and f.state in ('queued','waiting','ai','leased')) then 'RECONCILE_PRIOR_WORK'
 when exists(select from pipeline.aer_section_sweep_calls ca where ca.collected_at is null and ca.course_ids ? c.id::text) then 'IN_FLIGHT'
 when exists(select from catalogue.course_entry_requirements x where x.course_id=c.id and x.status='active') then 'RECONCILE_ACTIVE_ROW'
 when b.status is distinct from 'bound' then 'VERIFY_COURSE_BINDING'
 when e.storage_path is null or e.content_hash is null then 'LOOK_FOR_OTHER_STORED_EVIDENCE'
 when not coalesce(security.coverage_identity_allowed(c.pid,b.identity_basis,'entry_requirements'),false) then 'VERIFY_COURSE_IDENTITY'
 when cfg.rule_md5 is null then 'QUALIFY_SECTION_RULE_OR_USE_CENTRAL'
 when exists(select from pipeline.aer_section_reads r where r.course_id=c.id and r.rule_md5=cfg.rule_md5 and
 (r.evidence_id=e.id or exists(select from pipeline.evidence_artifacts old where old.id=r.evidence_id and old.content_hash=e.content_hash and old.source_url=e.source_url))) then 'DO_NOT_REPEAT_SECTION'
 when j.reader_build is null then 'CHECK_PREPARED_TEXT'
 else 'REVIEW_SECTION_INPUT' end as next_check
 from courses c left join pipeline.coverage_course_pages b on b.course_id=c.id left join pipeline.evidence_artifacts e on e.id=b.evidence_id
 join cfg on cfg.pid=c.pid
 left join lateral(select t.reader_build from pipeline.reader_job_results t where t.evidence_id=e.id and t.evidence_sha256=e.content_hash and t.status='ok' and t.route='page_text_v1' and t.output->>'text_truncated'='false' and nullif(trim(t.output->>'text'),'') is not null order by t.recorded_at desc limit 1) j on true
 where not exists(select from covered cv where cv.course_id=c.id)
)
select name,pid,next_check,count(*) as courses from work group by 1,2,3 order by 1,3;
