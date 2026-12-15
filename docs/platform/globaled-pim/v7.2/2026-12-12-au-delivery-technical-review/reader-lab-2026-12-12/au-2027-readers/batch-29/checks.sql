-- Batch 29 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter, capture or state-changing function is invoked.

select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_fee_proofs_v2','d74_fee_batch_v1','d74_job_mapping_qualified_v1','d74_rules_sha_v1','d74_write_stop_v1')
order by 1;

-- Exact proof. Raw quote is deliberately omitted.
select p.evidence_id,p.row_number,p.course_id,p.amount,p.sha256,p.reason,p.period,
       c.course_code,c.canonical_title,c.open_to_international
from security.d74_fee_proofs_v2(
 'fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid,
 '4a5f994e-3d08-47c8-b942-4b9a48de5c13'::uuid,
 2027
) p
join catalogue.courses c on c.id=p.course_id
order by p.evidence_id,p.row_number;

-- Exact result signals without raw page content or quote.
select r.evidence_id,r.evidence_sha256,r.status,r.reader_build,r.settings_sha256,
       r.output->>'international_view' international_view,
       r.output->>'fee_status' fee_status,
       r.output->>'fee_period' fee_period,
       r.output->'year_presence' year_presence
from pipeline.reader_job_results r
where r.job_id='4a5f994e-3d08-47c8-b942-4b9a48de5c13'::uuid
  and r.evidence_id='24454d21-1931-486b-b17c-1e30cf656c82'::uuid;

-- Job, manifest mapping and active mapping pins.
select j.id,j.state,j.route,j.reader_build,j.settings_sha256,j.items_total,j.items_done,j.items_failed,
       j.created_at,j.finished_at,m.settings_json_sha256,m.reader_version,m.fee_year,m.mappings,m.year_context
from pipeline.reader_jobs j
join pipeline.reader_job_manifests m on m.job_id=j.id
where j.id='4a5f994e-3d08-47c8-b942-4b9a48de5c13'::uuid;

select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid and version in (24,30)
order by version;

select security.d74_job_mapping_qualified_v1(
 'fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid,
 '4a5f994e-3d08-47c8-b942-4b9a48de5c13'::uuid
) mapping_qualified,
security.d74_rules_sha_v1('fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid,2027) rules_sha256,
security.d74_write_stop_v1('fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid,'fees',2027) write_stop;

-- Current fee and registration state.
select f.id,f.amount,f.currency_code,f.basis,f.fee_type,f.audience,f.fee_year,f.status,
       f.source_id,f.evidence_id,f.source_fee_key,f.created_at,f.updated_at
from catalogue.course_fees f
where f.course_id='3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid and f.status='active'
order by f.fee_year nulls last,f.created_at;

select r.registration_code,r.scheme,r.status,r.valid_from,r.valid_to,r.evidence_id,
       e.content_hash evidence_sha256
from catalogue.course_registrations r
left join pipeline.evidence_artifacts e on e.id=r.evidence_id
where r.course_id='3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid
order by r.status,r.valid_from desc nulls last;

select r.registration_scheme,r.registration_code,r.status,r.valid_from,r.valid_to,r.evidence_id,
       e.content_hash evidence_sha256
from catalogue.provider_registrations r
left join pipeline.evidence_artifacts e on e.id=r.evidence_id
where r.provider_id='fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid
order by r.status,r.valid_from desc nulls last;

-- Pending review and the exact already-tried disposition. No action is taken.
select q.id,q.field_code,q.status,q.created_at,q.entity_id
from pipeline.layer4_review_items q
where q.entity_id='3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid
  and lower(coalesce(q.field_code,'')) ~ 'fee|tuition'
  and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved');

select b.id batch_id,b.state batch_state,b.created_at,b.completed_at,b.last_readback_at,
       d.reason,d.writer_reason,d.proof_ok,d.receipt_id,d.evidence_id,d.row_number,d.course_id,d.sha256,d.proposed_value
from pipeline.d74_row_dispositions d
join pipeline.d74_field_batches b on b.id=d.batch_id
where b.provider_id='fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid
  and b.job_id='4a5f994e-3d08-47c8-b942-4b9a48de5c13'::uuid
  and b.field='fees' and b.reporting_year=2027
  and d.evidence_id='24454d21-1931-486b-b17c-1e30cf656c82'::uuid
  and d.course_id='3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid
  and d.sha256='db5b646c02011c51ca28c47f92b9eeaa6a8b47be70ff9fea72e8e6c50cff9e7a';

-- Before counts only.
select
 count(*) filter(where c.lifecycle_status='active' and c.open_to_international) active_international_courses,
 count(*) filter(where c.lifecycle_status='active' and c.open_to_international and exists(
   select from catalogue.course_fees f where f.course_id=c.id and f.status='active'
     and f.audience='international' and f.fee_year=2027 and f.fee_type='provider_current_tuition')) active_with_2027_tuition,
 count(*) filter(where c.lifecycle_status='active' and c.open_to_international and not exists(
   select from catalogue.course_fees f where f.course_id=c.id and f.status='active'
     and f.audience='international' and f.fee_year=2027 and f.fee_type='provider_current_tuition')) active_missing_2027_tuition
from catalogue.courses c
where c.provider_id='fbe38fea-5f2c-4946-9097-1de27ea0940f'::uuid;

-- Admissions after the Batch 28 watermark. Keep external admissions separate.
select p.canonical_name,b.field,d.receipt_id,c.course_code,c.canonical_title,d.evidence_id,d.sha256,d.reason,
       coalesce(b.last_readback_at,b.completed_at,b.created_at) activity_at
from pipeline.d74_row_dispositions d
join pipeline.d74_field_batches b on b.id=d.batch_id
join catalogue.providers p on p.id=b.provider_id
join catalogue.courses c on c.id=d.course_id
where d.receipt_id is not null and d.proof_ok
  and coalesce(b.last_readback_at,b.completed_at,b.created_at)>'2026-12-15 00:00:00+00'::timestamptz
  and d.receipt_id not in (271157,271158,271159,271160,271161,150001,150002,150003,150004,150005)
order by activity_at,d.receipt_id;
