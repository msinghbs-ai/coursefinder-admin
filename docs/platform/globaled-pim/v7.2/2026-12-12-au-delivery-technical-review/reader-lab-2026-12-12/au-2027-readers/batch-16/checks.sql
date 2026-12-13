-- Batch 16 reproducibility checks. READ ONLY. Project: fxcwkweaxjtknorudmwp.

-- Exact positive and negative proof counts.
select reason, count(*)
from security.d74_english_proofs_v2(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '0a91763f-48fc-418c-ae16-24e138576f87'::uuid,
  2027
)
group by reason
order by reason;

-- Candidate identity, values and evidence hashes. Deliberately omits quotes/page bodies.
select p.course_id, c.course_code, c.canonical_title,
       p.overall, p.minimum_band, p.components,
       p.evidence_id, p.sha256, p.reason
from security.d74_english_proofs_v2(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '0a91763f-48fc-418c-ae16-24e138576f87'::uuid,
  2027
) p
join catalogue.courses c on c.id = p.course_id
where p.reason in ('ROW_SUPERSEDES', 'FIELD_ALREADY_FILLED')
order by p.reason, c.course_code;

-- Same-job receipt gate.
select batch_id, batch_state, all_pass, outcome, recorded_at
from pipeline.d74_c23_receipts
where provider_id = 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid
  and field = 'english'
  and reporting_year = 2027
  and job_id = '0a91763f-48fc-418c-ae16-24e138576f87'::uuid;

-- Current mapping and active rules pin.
select version, state, encode(digest(mapping::text, 'sha256'), 'hex') as mapping_sha256
from pipeline.uni_adapter_mapping_versions
where provider_id = 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid
  and state = 'active';

select security.d74_rules_sha_v1(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  2027
);

