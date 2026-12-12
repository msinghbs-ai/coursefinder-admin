-- Latest retained capture by exact requested URL, as at the UTC cut-off. Keep the international view distinct.
with pages as materialized (
 select distinct on (coalesce(o.page_url,p.url)) coalesce(o.page_url,p.url) requested,
 p.url as final_url,o.redirected_to as redirect, a.id as evidence_id, a.source_url,
 a.captured_at, a.content_hash, p.sha256 as page_sha, a.metadata->>'read_via' as via,
 a.metadata#>>'{firecrawl,page_status}' as page_status
 from pipeline.ondemand_crawls o join pipeline.ondemand_crawl_pages p on p.crawl_id=o.id
 join pipeline.evidence_artifacts a on a.id=p.evidence_id
 where o.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and a.storage_path is not null and a.captured_at < '2026-12-12 11:00Z'
 order by coalesce(o.page_url,p.url), a.captured_at desc, a.id desc
)
select pages.*, j.evidence_sha256 as read_sha, j.output->>'title' as title,
 j.output->>'text_truncated' as truncated, j.output->'codes' as parsed_codes,
 array(select distinct upper(x[1]) from regexp_matches(j.output->>'text','\mCRICOS\s+(?:course\s+)?code\s*:?\s*([0-9]{6}[A-Z0-9])\M','gi') as x) as labels,
 array(select distinct x[1] from regexp_matches(j.output->>'text','\mprogram(?:me)?\s+code\s*:?\s*([0-9]{4})\M','gi') as x) as programs
from pages
left join lateral (
 select output,evidence_sha256 from pipeline.reader_job_results j
 where j.evidence_id=pages.evidence_id and j.evidence_sha256=pages.content_hash
 and j.status='ok' and j.route='page_text_v1' and j.recorded_at < '2026-12-12 11:00Z'
 order by j.recorded_at desc,j.reader_version desc limit 1
) j on true
order by requested;
