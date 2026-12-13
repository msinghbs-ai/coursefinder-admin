-- Batch 13 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer or re-find invocation is included.

-- Pin the live reader contract.
select p.oid::regprocedure::text as function_name, md5(pg_get_functiondef(p.oid)) as definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('course_page_refind_v1','course_page_refind_pages_v1','reader_rule_check_v1','reader_rule_set_v1')
order by 1;

-- Recheck the two exact courses, their live binding and active official target link.
select c.id,c.canonical_title,cr.registration_code,
       cp.url as current_url,cp.status,cp.read_status,cp.http_status,cp.basis,cp.identity_basis,
       cl.id as target_link_id,cl.url as target_url,cl.audience,cl.evidence_id as target_link_evidence_id
from catalogue.courses c
join catalogue.course_registrations cr on cr.course_id=c.id and lower(cr.scheme)='cricos' and cr.status='active'
join pipeline.coverage_course_pages cp on cp.course_id=c.id
join catalogue.course_links cl on cl.course_id=c.id and cl.status='active' and cl.link_type='official_course'
where c.id in ('ac2378af-eba1-4b50-ba8c-fe961e45989b','84f74d30-fb70-4b7d-8c56-338631cd3d39')
order by c.canonical_title,cl.url;

-- The target evidence must retain its exact hash and its own 2027 proof.
select e.id as evidence_id,e.source_url,e.content_hash,e.captured_at,
       d.ordinal,d.reporting_year,d.evidence_sha256,d.reader_build,d.rules_sha,d.value
from pipeline.evidence_artifacts e
join pipeline.d74_proved_rows d on d.evidence_id=e.id and d.evidence_sha256 is not distinct from e.content_hash
where e.id in ('98c0ae76-6eef-4503-9329-a7b156de62c5','d6583037-4467-4388-9976-698000a06fdd')
  and d.field='intakes' and d.reporting_year=2027
order by e.id,d.ordinal,d.created_at desc;

-- Guardrails: no lock, pending official-link Layer 4 item or active prior receipt may appear.
select c.id,
  exists(select 1 from pipeline.manual_locks l where l.entity='course' and l.entity_id=c.id and l.field in ('official_url','course_url','all')) as locked,
  exists(select 1 from pipeline.layer4_review_items i where i.entity_type='course' and i.entity_id=c.id and i.field_code='official_course_link' and i.status not in ('resolved','closed','rejected')) as pending_link_l4,
  exists(select 1 from pipeline.course_page_refinds f where f.course_id=c.id and f.reversed_at is null) as prior_active_refind
from catalogue.courses c
where c.id in ('ac2378af-eba1-4b50-ba8c-fe961e45989b','84f74d30-fb70-4b7d-8c56-338631cd3d39')
order by c.id;

-- Final protected controls. The batch makes no change, so before equals after.
select (select count(*) from cron.job where active) as active_cron,
       (select count(*) from pipeline.manual_locks) as manual_locks,
       security.consumer_api_check_v1() as consumer_api;

