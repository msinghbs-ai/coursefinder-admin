-- Batch 24 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter or state-changing function is invoked.

select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_link_proofs_v1','d74_link_batch_v1','d74_rules_sha_v1','d74_write_stop_v1')
order by 1;

-- Exact 34-position replay; raw quote is deliberately omitted.
with proofs as (
 select x.*
 from security.d74_link_proofs_v1(
  '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,34
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select ord,kind,reason,course_id,url,basis,evidence_id,sha256,from_evidence,job_id
from proofs order by ord;

with proofs as (
 select x.*
 from security.d74_link_proofs_v1(
  '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,34
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select kind,reason,count(*) rows,min(ord) first_position,max(ord) last_position
from proofs group by kind,reason order by first_position;

-- Positive cohort metadata, current link evidence and reader pins.
with proofs as (
 select x.*
 from security.d74_link_proofs_v1(
  '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,34
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select p.ord,p.course_id,c.display_title,cr.registration_code,p.url,p.basis,
       p.evidence_id,p.sha256 evidence_sha256,p.from_evidence,p.job_id,j.reader_build,
       m.settings_json_sha256 manifest_settings_sha256,
       rr.settings_sha256 result_settings_sha256,c.course_url current_course_url,
       l.id current_link_id,l.link_type current_link_type,l.audience current_link_audience,
       l.locale current_link_locale,l.evidence_id current_link_evidence_id,
       le.content_hash current_link_evidence_sha256
from proofs p
join catalogue.courses c on c.id=p.course_id
left join lateral (
 select registration_code from catalogue.course_registrations
 where course_id=p.course_id and scheme='cricos' and status='active'
 order by valid_from desc nulls last limit 1
) cr on true
left join pipeline.reader_jobs j on j.id=p.job_id
left join pipeline.reader_job_manifests m on m.job_id=p.job_id
left join pipeline.reader_job_results rr on rr.job_id=p.job_id and rr.evidence_id=p.evidence_id
left join lateral (
 select id,link_type,audience,locale,evidence_id from catalogue.course_links
 where course_id=p.course_id and url=p.url and status='active'
 order by updated_at desc limit 1
) l on true
left join pipeline.evidence_artifacts le on le.id=l.evidence_id
where p.ord between 4 and 22 order by p.ord;

-- Provider registration, active mappings, rules and write-stop pins.
select pr.registration_scheme,pr.registration_code,pr.status,pr.evidence_id,
       e.content_hash evidence_sha256
from catalogue.provider_registrations pr
left join pipeline.evidence_artifacts e on e.id=pr.evidence_id
where pr.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and pr.status='active';

select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and state='active'
order by version;

select security.d74_rules_sha_v1('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027) rules_sha256,
       security.d74_write_stop_v1('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,'official_link',2027) write_stop;

-- Aggregate protection checks for the exact positive course set.
with proofs as (
 select x.* from security.d74_link_proofs_v1(
  '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,34
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
), ready as (select * from proofs where ord between 4 and 22)
select
 (select count(*) from ready) ready_rows,
 (select count(*) from ready r join catalogue.course_registrations cr on cr.course_id=r.course_id and cr.scheme='cricos' and cr.status='active') active_cricos,
 (select count(*) from ready r join catalogue.courses c on c.id=r.course_id where nullif(btrim(c.course_url),'') is null) blank_course_urls,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active') matching_active_links,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active' join pipeline.evidence_artifacts e on e.id=l.evidence_id where e.content_hash<>r.sha256) changed_evidence,
 (select count(*) from ready r join pipeline.manual_locks l on l.entity_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url') manual_locks,
 (select count(*) from ready r join pipeline.locked_field_updates l on l.course_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from ready r join pipeline.layer4_review_items q on q.entity_id=r.course_id and lower(coalesce(q.field_code,'')) ~ 'link|url' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from ready r join pipeline.d74_row_dispositions d on d.course_id=r.course_id where d.proof_ok and d.receipt_id is not null) prior_positive_dispositions;

-- Before counts only. Projected counts are arithmetic in the review artefact, not live state.
select
 count(*) filter (where nullif(btrim(c.course_url),'') is not null) courses_with_url,
 (select count(*) from catalogue.course_links l join catalogue.courses c2 on c2.id=l.course_id where c2.provider_id=c.provider_id and l.status='active' and l.link_type='official_course') active_official_links
from catalogue.courses c
where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b'
group by c.provider_id;

select (select count(*) from cron.job where active) active_cron,
       (select count(*) from pipeline.manual_locks) manual_locks,
       security.consumer_api_check_v1() consumer_api;
