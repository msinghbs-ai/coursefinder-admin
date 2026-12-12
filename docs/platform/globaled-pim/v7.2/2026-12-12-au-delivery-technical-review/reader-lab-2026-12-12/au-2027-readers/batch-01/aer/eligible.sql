-- This is a worklist for review, never an execution command. A page must still pass all live acceptance checks.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) , rules as materialized (
 select u.pid, security.reader_rule_v1(u.pid,'aer','heading_sections',null) v from uni u
), cfg as materialized (
 select pid,case when jsonb_typeof(v)='array' and security.aer_heading_section_problem_v1(security.aer_heading_section_mapping_v1(v)) is null then md5(v::text) end as rule_md5 from rules
), covered as materialized (select course_id from security.aer_covered_courses_v1()), work as materialized (
 select c.pid,c.name,c.id as course_id,c.code,b.identity_basis,b.url as bound_url, e.source_url, coalesce(e.metadata->>'read_via',b.fetched_via) as acquired, e.captured_at, j.body_len,j.prepared,j.version as text_version,b.evidence_id,e.content_hash, j.reader_build, cfg.rule_md5,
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
 left join lateral(select t.reader_build, length(t.output->>'text') as body_len,t.recorded_at as prepared,t.reader_version as version from pipeline.reader_job_results t where t.evidence_id=e.id and t.evidence_sha256=e.content_hash and t.status='ok' and t.route='page_text_v1' and t.output->>'text_truncated'='false' and nullif(trim(t.output->>'text'),'') is not null order by t.recorded_at desc limit 1) j on true
 where not exists(select from covered cv where cv.course_id=c.id)
)
, details as (
 select w.*, 
 exists(select from pipeline.aer_section_reads s where s.course_id=w.course_id) as prior_section,
 exists(select from pipeline.field_enrich_items f join pipeline.evidence_artifacts d on d.id=f.evidence_id where f.field='entry_requirements' and f.course_id=w.course_id and d.content_hash=w.content_hash) as prior_enrich,
 exists(select from pipeline.field_enrich_items f where f.field='entry_requirements' and f.course_id=w.course_id and f.state='review') as prior_review,
 exists(select from pipeline.engine_provider_controls ep where ep.provider_id=w.pid and ep.paused) as paused,
 security.d74_same_course_page_v2(w.pid,w.bound_url,w.source_url) as same_page
 from work w where w.next_check='QUALIFY_SECTION_RULE_OR_USE_CENTRAL' and w.reader_build is not null
)
select pid,course_id,code,bound_url,source_url,identity_basis,evidence_id,content_hash,acquired,body_len,prepared,reader_build,text_version,prior_enrich from details where same_page and not paused and not prior_section and not prior_review and not prior_enrich order by pid,course_id;
