-- Batch 26 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter, capture or state-changing function is invoked.

select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_link_proofs_v1','d74_link_batch_v1','d74_rules_sha_v1','d74_write_stop_v1')
order by 1;

-- Exact 50-limit replay; raw quote is deliberately omitted.
with proofs as (
 select x.*
 from security.d74_link_proofs_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027,50
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select ord,kind,reason,course_id,url,basis,evidence_id,sha256,from_evidence,job_id
from proofs order by ord;

with proofs as (
 select x.*
 from security.d74_link_proofs_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027,50
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select kind,reason,count(*) rows,min(ord) first_position,max(ord) last_position
from proofs group by kind,reason order by first_position;

-- Positive cohort metadata and current link evidence.
with proofs as (
 select x.*
 from security.d74_link_proofs_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027,50
 ) with ordinality as x(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
)
select p.ord,p.course_id,c.display_title,c.open_to_international,cr.registration_code,
       p.url,p.basis,p.evidence_id,p.sha256 evidence_sha256,p.from_evidence,p.job_id,j.reader_build,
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
where p.kind='rebind' and p.reason='ROW_VERIFIED'
order by p.ord;

-- Provider/course registration, active mapping, rules and write-stop pins.
select pr.registration_scheme,pr.registration_code,pr.status,pr.evidence_id,
       e.content_hash evidence_sha256
from catalogue.provider_registrations pr
left join pipeline.evidence_artifacts e on e.id=pr.evidence_id
where pr.provider_id='ec5e44d4-33c9-4d0f-89b1-02fce066d591' and pr.status='active';

with ready as (
 select distinct course_id from security.d74_link_proofs_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027,50
 ) where kind='rebind' and reason='ROW_VERIFIED'
)
select cr.registration_code,cr.evidence_id,e.content_hash evidence_sha256
from ready r join catalogue.course_registrations cr on cr.course_id=r.course_id
left join pipeline.evidence_artifacts e on e.id=cr.evidence_id
where cr.scheme='cricos' and cr.status='active'
order by cr.registration_code;

select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='ec5e44d4-33c9-4d0f-89b1-02fce066d591' and state='active'
order by version;

select security.d74_rules_sha_v1('ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027) rules_sha256,
       security.d74_write_stop_v1('ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,'official_link',2027) write_stop;

-- Aggregate protection and field-specific receipt checks for the three exact courses.
with proofs as (
 select * from security.d74_link_proofs_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027,50
 ) where kind='rebind' and reason='ROW_VERIFIED'
), ready as (select distinct course_id,url,sha256 from proofs), courses as (select distinct course_id from ready)
select
 (select count(*) from ready) ready_courses,
 (select count(*) from courses r join catalogue.course_registrations cr on cr.course_id=r.course_id and cr.scheme='cricos' and cr.status='active') active_cricos,
 (select count(*) from courses r join catalogue.courses c on c.id=r.course_id where c.open_to_international and nullif(btrim(c.course_url),'') is null) blank_international_course_urls,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active' and l.link_type='official_course' and l.audience='international' and l.locale is null) matching_active_links,
 (select count(*) from ready r join catalogue.course_links l on l.course_id=r.course_id and l.url=r.url and l.status='active' join pipeline.evidence_artifacts e on e.id=l.evidence_id where e.content_hash<>r.sha256) changed_evidence,
 (select count(*) from courses r join pipeline.manual_locks l on l.entity_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url') manual_locks,
 (select count(*) from courses r join pipeline.locked_field_updates l on l.course_id=r.course_id and lower(coalesce(l.field,'')) ~ 'link|url' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from courses r join pipeline.layer4_review_items q on q.entity_id=r.course_id and lower(coalesce(q.field_code,'')) ~ 'link|url' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_c23_receipts rc where rc.provider_id='ec5e44d4-33c9-4d0f-89b1-02fce066d591' and rc.reporting_year=2027 and lower(rc.field) in ('official_link','link','course_url')) link_receipts,
 (select count(*) from courses r
   join pipeline.d74_row_dispositions d on d.course_id=r.course_id and d.receipt_id is not null and d.proof_ok
   join pipeline.d74_field_batches b on b.id=d.batch_id
   where b.provider_id='ec5e44d4-33c9-4d0f-89b1-02fce066d591' and b.reporting_year=2027
     and lower(b.field) in ('official_link','link','course_url')) prior_positive_link_dispositions;

-- Before counts only. Projected counts are arithmetic in the review artefact, not live state.
select
 count(*) filter (where nullif(btrim(c.course_url),'') is not null) courses_with_url,
 count(*) filter (where c.lifecycle_status='active') active_courses,
 (select count(*) from catalogue.course_links l join catalogue.courses c2 on c2.id=l.course_id where c2.provider_id=c.provider_id and l.status='active' and l.link_type='official_course') active_official_links
from catalogue.courses c
where c.provider_id='ec5e44d4-33c9-4d0f-89b1-02fce066d591'
group by c.provider_id;

-- Observed VU admission reconciliation; no quote or page body selected.
select b.id batch_id,b.job_id,b.state,b.last_readback_at,d.receipt_id,d.proof_ok,d.reason,d.sha256,
       f.fee_year,f.audience,f.fee_type,f.amount,f.currency_code,f.basis,f.evidence_id
from pipeline.d74_row_dispositions d
join pipeline.d74_field_batches b on b.id=d.batch_id
join catalogue.course_fees f on f.course_id=d.course_id and f.evidence_id=d.evidence_id and f.status='active'
where d.course_id='c65e83f9-4770-48b4-b4b4-99a55f515fae'::uuid
  and b.reporting_year=2027 and lower(b.field) in ('fee','fees','tuition');

-- Batch watermark for subsequent work.
with jobs as (
 select j.id,j.finished_at,p.id provider_id
 from pipeline.reader_jobs j
 join pipeline.reader_job_manifests m on m.job_id=j.id
 join catalogue.providers p on p.id=(m.mappings->0->>'provider_id')::uuid
 join ref.countries co on co.id=p.country_id
 where j.route='fields_v1' and j.state='done' and co.iso_alpha2='AU'
   and j.finished_at>'2026-12-14 18:55:52.893012+00'::timestamptz
   and j.finished_at<='2026-12-14 20:54:21.264451+00'::timestamptz
   and (p.canonical_name ilike '%university%'
        or p.canonical_name in ('Moore College','National Institute of Dramatic Art','USQ - Sydney Education Centre','Collarts'))
)
select count(*) jobs,count(distinct provider_id) providers,min(finished_at),max(finished_at) from jobs;
