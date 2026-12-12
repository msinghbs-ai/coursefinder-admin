-- Existing open awards without mappings and their linked prepared text. Read only.
select s.id as scholarship_id, s.provider_id, s.name, s.source_url, s.publication_status, p.read_status, rs.state as round_state, p.evidence_id as linked_evidence_id,
       linked.content_hash as linked_hash, linked.source_url as linked_url, r.evidence_id, r.artifact_hash, r.result_hash, r.reader_build, r.artifact_url, r.captured_at, r.output->>'title' as title, r.output->>'text' as body, r.output->'text_truncated' as truncated
from scholarship.scholarships s join pipeline.scholarship_pages p on p.scholarship_id=s.id
join pipeline.scholarship_round_states rs on rs.scholarship_id=s.id
join pipeline.evidence_artifacts linked on linked.id=p.evidence_id
left join lateral (
  select a.id as evidence_id, a.content_hash as artifact_hash, j.evidence_sha256 as result_hash, j.reader_build, a.source_url as artifact_url, a.captured_at, j.output
  from pipeline.evidence_artifacts a
  join pipeline.reader_job_results j on j.evidence_id=a.id and j.evidence_sha256=a.content_hash
  where a.source_url=linked.source_url and a.content_hash=linked.content_hash and linked.storage_path is not null and a.storage_path is not null and j.route='page_text_v1' and j.status='ok'
    and j.output->>'text_truncated'='false' and nullif(trim(j.output->>'text'),'') is not null
  order by (a.id=p.evidence_id) desc, j.recorded_at desc, a.id limit 1
) r on true
where s.provider_id='f34fae5e-b5b9-4c82-a6ca-44bf0803020e' and s.lifecycle_status='active'
and s.publication_status='published' and rs.state='open'
and not exists (select 1 from scholarship.course_mappings m where m.scholarship_id=s.id)
order by s.id;
