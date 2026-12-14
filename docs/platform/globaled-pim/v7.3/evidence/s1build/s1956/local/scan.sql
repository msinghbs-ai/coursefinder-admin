-- which slice rows would the canonical writers admit now? (prove every slice job, then read each writer's own pick, undecided rows only)
select count(*) from (select security.d74_proof_claim_v1(i.provider_id, i.job_id, f, 2027) from (select distinct provider_id, job_id from pipeline.admit_ready_items) i, unnest(array['fees','intakes','english']) f) x;
select 'prove', security.d74_proof_prove_v1()->>'pages_proved';
select 'prove', security.d74_proof_prove_v1()->>'pages_proved';
select 'prove', security.d74_proof_prove_v1()->>'pages_proved';
select 'fees', j.job_id, p.evidence_id, p.row_number, c.course_code, p.reason
  from (select distinct provider_id, job_id from pipeline.admit_ready_items) j cross join lateral security.d74_fee_proofs_pick_v1(j.provider_id, j.job_id, 2027) p
  join catalogue.courses c on c.id = p.course_id
 where p.reason in ('ROW_VERIFIED', 'ROW_SUPERSEDES');
select 'intakes', j.job_id, p.evidence_id, p.row_number, c.course_code, coalesce(p.reason, 'eligible')
  from (select distinct provider_id, job_id from pipeline.admit_ready_items) j cross join lateral security.d74_intake_proofs_v1(j.provider_id, j.job_id, 2027) p
  join catalogue.courses c on c.id = p.course_id
 where p.reason is null;
