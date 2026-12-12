-- Read-only, internal replay only. Stream the single JSON scalar to replay.mjs --full.
select to_jsonb(r.output->>'text') as prepared_text
from catalogue.courses c
join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound'
join pipeline.evidence_artifacts e on e.id=cp.evidence_id
join pipeline.reader_job_results r on r.evidence_id=e.id and r.evidence_sha256=e.content_hash
where c.provider_id='719403bc-6957-4d21-af69-2b3b102df578' and c.course_code='0100808'
  and c.lifecycle_status='active' and c.open_to_international
  and e.id='32d81aaf-0210-4b23-a6d9-ba1346ea7a0e'
  and e.content_hash='e601f32b830befd1aecf4051854991d1ef8fce1840eef694100748ccf10907c8'
  and r.reader_build='8932310b5ecc' and r.route='page_text_v1'
  and r.status='ok' and r.output->>'text_truncated'='false'
order by r.recorded_at desc limit 1;
