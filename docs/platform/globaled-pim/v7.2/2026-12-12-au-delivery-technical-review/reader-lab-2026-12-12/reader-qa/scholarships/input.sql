-- Offline reader inputs. No writes. Latest complete hash-matched prepared text per source URL.
select s.id as scholarship_id, s.provider_id, s.name, s.source_url, s.publication_status, p.read_status, rs.state as round_state, p.evidence_id as linked_evidence_id,
       r.evidence_id, r.artifact_hash, r.result_hash, r.reader_build, r.captured_at, r.recorded_at, r.output->>'title' as title, r.output->>'text' as body, r.output->'text_truncated' as truncated,
       (select count(*) from scholarship.course_mappings cm where cm.scholarship_id=s.id) as mappings
from scholarship.scholarships s left join pipeline.scholarship_pages p on p.scholarship_id=s.id
left join pipeline.scholarship_round_states rs on rs.scholarship_id=s.id
left join lateral (select a.id as evidence_id, a.content_hash as artifact_hash,j.evidence_sha256 as result_hash, j.reader_build,a.captured_at,j.recorded_at,j.output
  from pipeline.evidence_artifacts a join pipeline.reader_job_results j on j.evidence_id=a.id and j.evidence_sha256=a.content_hash
  where a.source_url=s.source_url and a.storage_path is not null and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false' and nullif(trim(j.output->>'text'),'') is not null
  order by a.captured_at desc nulls last, j.recorded_at desc, a.id desc limit 1) r on true
where s.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and s.lifecycle_status='active'
order by s.id;
