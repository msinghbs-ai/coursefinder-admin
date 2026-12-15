-- Batch 38 read-only close-out checks. Project fxcwkweaxjtknorudmwp.
-- No writer, validator, capture, rule setter, Layer 4 or other state-changing function.

-- Contract pins.
select p.oid::regprocedure::text signature,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security' and p.proname in (
 'd74_field_candidates_v1','d74_extra_candidates_v1','d74_fee_proofs_v2',
 'd74_intake_candidates_v1','d74_intake_proofs_from_candidates_v1',
 'd74_job_mapping_active_v1','d74_job_mapping_qualified_v1')
order by 1;

-- Current field pairs and mapping gates.
with x as (select * from security.d74_field_candidates_v1(2027,100))
select field,count(*) pairs,
 count(*) filter(where security.d74_job_mapping_active_v1(provider_id,job_id,field)
                   and security.d74_job_mapping_qualified_v1(provider_id,job_id,field)) active_qualified
from x group by field order by field;

-- Fee proof dispositions; raw quotes deliberately omitted.
with x as (
 select * from security.d74_field_candidates_v1(2027,100)
 where field='fees'
   and security.d74_job_mapping_active_v1(provider_id,job_id,field)
   and security.d74_job_mapping_qualified_v1(provider_id,job_id,field)
), proofs as (
 select x.provider_id,x.job_id,p.reason
 from x cross join lateral security.d74_fee_proofs_v2(x.provider_id,x.job_id,2027) p
)
select provider_id,job_id,reason,count(*) rows
from proofs group by provider_id,job_id,reason order by provider_id,reason;

-- Intake proof dispositions and zero-row candidates; raw quotes omitted.
with x as (select * from security.d74_intake_candidates_v1(2027,100)), proofs as (
 select x.provider_id,x.job_id,p.reason
 from x cross join lateral security.d74_intake_proofs_from_candidates_v1(x.provider_id,x.job_id,2027) p
)
select provider_id,job_id,reason,count(*) rows
from proofs group by provider_id,job_id,reason order by provider_id,reason;

with x as (select * from security.d74_intake_candidates_v1(2027,100))
select x.* from x
where not exists (
 select 1 from security.d74_intake_proofs_from_candidates_v1(x.provider_id,x.job_id,2027));

-- Deadline mapping gates.
with x as (select * from security.d74_extra_candidates_v1(2027,100))
select count(*) pairs,
 count(*) filter(where security.d74_job_mapping_active_v1(provider_id,job_id,field)
                   and security.d74_job_mapping_qualified_v1(provider_id,job_id,field)) active_qualified
from x where field='deadline';

-- External receipts after Batch 37, reported separately.
select p.canonical_name,b.field,d.receipt_id,c.course_code,b.created_at
from pipeline.d74_row_dispositions d
join pipeline.d74_field_batches b on b.id=d.batch_id
join catalogue.providers p on p.id=b.provider_id
join catalogue.courses c on c.id=d.course_id
where d.receipt_id is not null and d.proof_ok
  and b.created_at>'2026-12-15T17:10:00Z'::timestamptz
order by b.created_at,d.receipt_id;
