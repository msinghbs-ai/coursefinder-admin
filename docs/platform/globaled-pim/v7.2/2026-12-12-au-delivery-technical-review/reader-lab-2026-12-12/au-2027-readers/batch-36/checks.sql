-- Batch 36 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter, capture or state-changing function is invoked.

-- 1. Pin proof and writer contracts.
select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security' and p.proname in (
 'd74_link_proofs_v1','d74_link_batch_v1','d74_rules_sha_v1',
 'd74_write_stop_v1','d74_job_mapping_qualified_v1')
order by 1;

select position('ROW_VERIFIED' in pg_get_functiondef(p.oid))>0 checks_row_verified,
       position('d74_link_proofs_v1' in pg_get_functiondef(p.oid))>0 uses_link_proofs,
       md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security' and p.proname='d74_link_batch_v1';

-- 2. Exact bounded replay. Raw quote is deliberately omitted.
with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,2027,12
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select ord,kind,reason,course_id,url,basis,evidence_id,sha256,from_evidence,job_id
from proofs order by ord;

with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,2027,12
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select encode(digest(string_agg(ord||'|'||kind||'|'||reason||'|'||course_id||'|'||coalesce(url,'')||'|'||coalesce(basis,'')||'|'||evidence_id||'|'||sha256||'|'||job_id,E'\n' order by ord),'sha256'),'hex') cohort_sha256,
       encode(digest(string_agg(ord||'|'||kind||'|'||reason||'|'||course_id||'|'||coalesce(url,'')||'|'||coalesce(basis,'')||'|'||evidence_id||'|'||sha256||'|'||job_id,E'\n' order by ord) filter(where reason='ROW_VERIFIED'),'sha256'),'hex') positive_sha256,
       encode(digest(string_agg(ord||'|'||kind||'|'||reason||'|'||course_id||'|'||coalesce(url,'')||'|'||coalesce(basis,'')||'|'||evidence_id||'|'||sha256||'|'||job_id,E'\n' order by ord) filter(where reason<>'ROW_VERIFIED'),'sha256'),'hex') control_sha256,
       count(*) rows,count(*) filter(where reason='ROW_VERIFIED') positives,
       count(*) filter(where reason='IDENTITY_UNPROVED') controls
from proofs;

-- 3. Prove the limit boundary; no higher limit is an approved substitute.
with limits as (select unnest(array[12,14,30]) n),
p as (select l.n,x.kind,x.reason,x.url from limits l
 cross join lateral security.d74_link_proofs_v1(
  '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,2027,l.n) x)
select n,count(*) rows,count(*) filter(where reason='ROW_VERIFIED') verified,
       count(*) filter(where reason='ROW_VERIFIED' and url like '%/2024-2025/%') old_2024_2025,
       count(*) filter(where reason='IDENTITY_UNPROVED') identity_unproved,
       count(*) filter(where reason='LINK_DATA_COPY_NO_TEMPLATE') data_copy
from p group by n order by n;

-- 4. Exact row metadata; no page body is selected.
with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,2027,12
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select p.ord,p.kind,p.reason,p.course_id,c.course_code,c.canonical_title,
       c.lifecycle_status,c.open_to_international,c.course_url,
       p.url,p.basis,p.evidence_id,p.sha256,p.from_evidence,p.job_id,
       e.source_url,e.captured_at,e.metadata->>'audience' evidence_audience,
       cr.registration_code,cr.status registration_status,cr.valid_to,
       cr.evidence_id registration_evidence_id,cre.content_hash registration_evidence_sha256,
       l.id active_link_id,l.evidence_id link_evidence_id,
       le.content_hash link_evidence_sha256,l.audience link_audience
from proofs p join catalogue.courses c on c.id=p.course_id
join pipeline.evidence_artifacts e on e.id=p.evidence_id
left join lateral (
 select registration_code,status,valid_to,evidence_id from catalogue.course_registrations
 where course_id=c.id and scheme='cricos' and status='active'
 order by valid_from desc nulls last limit 1
) cr on true
left join pipeline.evidence_artifacts cre on cre.id=cr.evidence_id
left join lateral (
 select id,evidence_id,audience from catalogue.course_links
 where course_id=c.id and url=p.url and status='active' and link_type='official_course' limit 1
) l on true
left join pipeline.evidence_artifacts le on le.id=l.evidence_id
order by p.ord;

-- 5. Positive source jobs, registration, mapping, rules and write stop.
select j.id,j.route,j.reader_version,j.settings_sha256,j.reader_build,j.state,
       j.items_total,j.items_done,j.items_failed,j.created_at,j.finished_at,
       m.settings_json_sha256,m.mappings,
       security.d74_job_mapping_qualified_v1(
        '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,j.id) job_mapping_qualified
from pipeline.reader_jobs j left join pipeline.reader_job_manifests m on m.job_id=j.id
where j.id in (
 'cb5ceff1-fccf-4a51-8589-39081fe8f12c'::uuid,
 '42c492fe-ad44-4cfc-9815-c143b1f3b7fc'::uuid,
 'bf8d6a79-a070-4935-a0f3-9b94db301a0a'::uuid)
order by j.id;

select pr.registration_scheme,pr.registration_code,pr.status,pr.valid_from,pr.valid_to,
       pr.evidence_id,e.content_hash evidence_sha256
from catalogue.provider_registrations pr
left join pipeline.evidence_artifacts e on e.id=pr.evidence_id
where pr.provider_id='1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid and pr.status='active';

select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref,qualified_at
from pipeline.uni_adapter_mapping_versions
where provider_id='1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid and state='active'
order by version;

select security.d74_rules_sha_v1(
        '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,2027) rules_sha,
       security.d74_write_stop_v1(
        '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,'official_link',2027) write_stop;

-- 6. Protection, prior-attempt and overlap guards for positives only.
with proofs as (
 select * from security.d74_link_proofs_v1(
  '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,2027,12)
 where reason='ROW_VERIFIED'
), ready as (select distinct course_id,url,sha256,evidence_id,job_id from proofs),
courses as (select distinct course_id from ready)
select
 (select count(*) from ready) ready_courses,
 (select count(*) from courses r join catalogue.course_registrations cr on cr.course_id=r.course_id and cr.scheme='cricos' and cr.status='active' and (cr.valid_to is null or cr.valid_to>=current_date)) current_active_cricos,
 (select count(*) from courses r join catalogue.courses c on c.id=r.course_id where c.lifecycle_status='active' and c.open_to_international) active_open_international,
 (select count(*) from courses r join catalogue.courses c on c.id=r.course_id where nullif(btrim(c.course_url),'') is null) blank_course_urls,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active' and l.link_type='official_course') matching_active_links,
 (select count(*) from courses r join pipeline.manual_locks l on l.entity_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url') manual_locks,
 (select count(*) from courses r join pipeline.locked_field_updates l on l.course_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from courses r join pipeline.layer4_review_items q on q.entity_id=r.course_id and lower(coalesce(q.field_code,'')) ~ 'link|url' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved','approved')) open_layer4,
 (select count(*) from ready r join pipeline.d74_row_dispositions d on d.course_id=r.course_id and d.evidence_id=r.evidence_id and d.sha256=r.sha256 join pipeline.d74_field_batches b on b.id=d.batch_id where b.provider_id='1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid and b.reporting_year=2027 and lower(b.field) in ('official_link','link','course_url')) exact_dispositions,
 (select count(*) from courses r join pipeline.d74_row_dispositions d on d.course_id=r.course_id and d.receipt_id is not null join pipeline.d74_field_batches b on b.id=d.batch_id where b.provider_id='1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid and b.reporting_year=2027 and lower(b.field) in ('official_link','link','course_url')) target_receipts,
 (select count(*) from pipeline.reader_jobs j join pipeline.reader_job_manifests m on m.job_id=j.id where j.state in ('queued','claimed','running','requested') and m.mappings @> jsonb_build_array(jsonb_build_object('provider_id','1719c3ba-1ddf-483e-935e-c750124ba99c'))) active_overlap_jobs;

-- 7. Before counts only; projected counts are arithmetic in the review artefact.
select count(*) filter(where c.lifecycle_status='active' and c.open_to_international) active_international_courses,
       count(*) filter(where c.lifecycle_status='active' and c.open_to_international and nullif(btrim(c.course_url),'') is not null) active_international_with_url,
       count(*) filter(where c.lifecycle_status='active' and c.open_to_international and nullif(btrim(c.course_url),'') is null) active_international_without_url,
       (select count(*) from catalogue.course_links l join catalogue.courses c2 on c2.id=l.course_id where c2.provider_id=c.provider_id and l.status='active' and l.link_type='official_course') active_official_links
from catalogue.courses c
where c.provider_id='1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid
group by c.provider_id;

-- 8. External authorised-lane admissions after the Batch 35 branch checkpoint.
select p.canonical_name,b.field,d.receipt_id,c.course_code,c.canonical_title,d.proposed_value,
       b.created_at,b.completed_at
from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id
join catalogue.providers p on p.id=b.provider_id join catalogue.courses c on c.id=d.course_id
where d.receipt_id is not null and d.proof_ok
  and b.created_at>'2026-12-15T13:10:04Z'
order by b.created_at,d.receipt_id;

-- 9. Final platform controls. No values are changed by this batch.
select (select count(*) from cron.job where active) active_cron,
       (select count(*) from pipeline.manual_locks) manual_locks,
       security.consumer_api_check_v1() consumer_api;
