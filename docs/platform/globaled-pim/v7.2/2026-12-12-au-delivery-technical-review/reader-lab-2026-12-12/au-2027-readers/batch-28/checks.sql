-- Batch 28 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter, capture or state-changing function is invoked.

select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_link_proofs_v1','d74_link_batch_v1','d74_rules_sha_v1','d74_write_stop_v1')
order by 1;

-- Exact bounded replay. Raw quote is deliberately omitted.
with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,2027,25
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select ord,kind,reason,course_id,url,basis,evidence_id,sha256,from_evidence,job_id
from proofs order by ord;

with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,2027,25
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select kind,reason,count(*) rows,min(ord) first_position,max(ord) last_position
from proofs group by kind,reason order by first_position;

-- Positive cohort metadata and current link evidence.
with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,2027,25
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select p.ord,p.course_id,c.course_code,c.canonical_title,c.open_to_international,
       cr.registration_code,cr.evidence_id registration_evidence_id,cre.content_hash registration_evidence_sha256,
       p.url,p.basis,p.evidence_id,p.sha256,p.from_evidence,p.job_id,j.reader_build,
       m.settings_json_sha256 manifest_settings_sha256,j.settings_sha256 result_settings_sha256,
       c.course_url current_course_url,l.id current_link_id,l.audience current_link_audience,
       l.evidence_id current_link_evidence_id,le.content_hash current_link_evidence_sha256
from proofs p
join catalogue.courses c on c.id=p.course_id
left join lateral (
 select registration_code,evidence_id from catalogue.course_registrations
 where course_id=p.course_id and scheme='cricos' and status='active'
 order by valid_from desc nulls last limit 1
) cr on true
left join pipeline.evidence_artifacts cre on cre.id=cr.evidence_id
left join pipeline.reader_jobs j on j.id=p.job_id
left join pipeline.reader_job_manifests m on m.job_id=p.job_id
left join lateral (
 select id,audience,evidence_id from catalogue.course_links
 where course_id=p.course_id and url=p.url and status='active' and link_type='official_course'
 order by updated_at desc limit 1
) l on true
left join pipeline.evidence_artifacts le on le.id=l.evidence_id
where p.kind='rebind' and p.reason='ROW_VERIFIED'
order by p.ord;

-- Registration, mapping, rules and write-stop pins.
select pr.registration_scheme,pr.registration_code,pr.status,pr.evidence_id,e.content_hash evidence_sha256
from catalogue.provider_registrations pr
left join pipeline.evidence_artifacts e on e.id=pr.evidence_id
where pr.provider_id='6f5cb7f7-7c70-4c06-970f-f368c3a786e2' and pr.status='active';

select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='6f5cb7f7-7c70-4c06-970f-f368c3a786e2' and state='active';

select security.d74_rules_sha_v1('6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,2027) rules_sha256,
       security.d74_write_stop_v1('6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,'official_link',2027) write_stop;

-- Exact protection, evidence, receipt and disposition guards.
with proofs as (
 select * from security.d74_link_proofs_v1(
  '6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,2027,25
 ) where kind='rebind' and reason='ROW_VERIFIED'
), ready as (select distinct course_id,url,sha256,evidence_id,job_id from proofs), courses as (select distinct course_id from ready)
select
 (select count(*) from ready) ready_courses,
 (select count(*) from courses r join catalogue.course_registrations cr on cr.course_id=r.course_id and cr.scheme='cricos' and cr.status='active') active_cricos,
 (select count(*) from courses r join catalogue.courses c on c.id=r.course_id where c.open_to_international) open_to_international,
 (select count(*) from courses r join catalogue.courses c on c.id=r.course_id where nullif(btrim(c.course_url),'') is null) blank_course_urls,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active' and l.link_type='official_course' and l.audience='international') matching_active_links,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active' left join pipeline.evidence_artifacts e on e.id=l.evidence_id where e.content_hash is distinct from r.sha256) changed_evidence,
 (select count(*) from ready r join pipeline.evidence_artifacts e on e.id=r.evidence_id where e.source_url=r.url and e.content_hash=r.sha256) exact_evidence,
 (select count(*) from ready r join pipeline.reader_jobs j on j.id=r.job_id where j.reader_build='8932310b5ecc') pinned_reader_rows,
 (select count(*) from courses r join pipeline.manual_locks l on l.entity_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url') manual_locks,
 (select count(*) from courses r join pipeline.locked_field_updates l on l.course_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from courses r join pipeline.layer4_review_items q on q.entity_id=r.course_id and lower(coalesce(q.field_code,'')) ~ 'link|url' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from ready r join pipeline.d74_row_dispositions d on d.course_id=r.course_id and d.evidence_id=r.evidence_id and d.sha256=r.sha256 join pipeline.d74_field_batches b on b.id=d.batch_id where b.provider_id='6f5cb7f7-7c70-4c06-970f-f368c3a786e2' and b.reporting_year=2027 and lower(b.field) in ('official_link','link','course_url')) exact_dispositions;

-- Before counts only. Projected counts are arithmetic in the review artefact.
select
 count(*) filter (where c.lifecycle_status='active') active_courses,
 count(*) filter (where c.lifecycle_status='active' and nullif(btrim(c.course_url),'') is not null) active_courses_with_url,
 count(*) filter (where c.lifecycle_status='active' and nullif(btrim(c.course_url),'') is null) active_courses_without_url,
 (select count(*) from catalogue.course_links l join catalogue.courses c2 on c2.id=l.course_id where c2.provider_id=c.provider_id and l.status='active' and l.link_type='official_course') active_official_links
from catalogue.courses c
where c.provider_id='6f5cb7f7-7c70-4c06-970f-f368c3a786e2'
group by c.provider_id;

-- ACU changed blocker: older edition URLs in a non-selective writer cohort.
with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '030992c3-72c6-452d-8a3b-10ceb0fd77f2'::uuid,2027,20
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select p.ord,c.course_code,c.canonical_title,c.course_url,p.url,p.evidence_id,p.sha256,p.reason
from proofs p join catalogue.courses c on c.id=p.course_id
where p.ord in (1,11) order by p.ord;

-- Admissions after the Batch 27 watermark, excluding already-reported receipts.
select p.canonical_name,b.field,d.receipt_id,c.course_code,c.canonical_title,d.evidence_id,d.sha256,d.reason,
       coalesce(b.last_readback_at,b.completed_at,b.created_at) activity_at
from pipeline.d74_row_dispositions d
join pipeline.d74_field_batches b on b.id=d.batch_id
join catalogue.providers p on p.id=b.provider_id
join catalogue.courses c on c.id=d.course_id
where d.receipt_id is not null and d.proof_ok
  and coalesce(b.last_readback_at,b.completed_at,b.created_at)>'2026-12-14 23:10:00.530326+00'::timestamptz
  and d.receipt_id not in (271157,271158,271159,271160,271161,150001,150002,150003,150004,150005)
order by activity_at,d.receipt_id;

