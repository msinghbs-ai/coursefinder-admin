-- Read-only proof of the effective Melbourne request, evidence, field result and writer relationship.
-- For an exact trace, do not substitute a URL/time join for a missing scrape ID.
-- One row per returned item. No signed URLs, raw browser state or page contents.
with r as (
 select i.job_id,i.evidence_id, i.evidence_sha256, i.reader_build, i.status,
   i.output->>'international_view' intl, i.output->>'intake_status' intake_status,
   e.metadata,e.source_url, e.content_hash=i.evidence_sha256 hash_ok
 from pipeline.reader_job_item_results i join pipeline.evidence_artifacts e on e.id=i.evidence_id
 where i.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' and i.route='fields_v1'
), d as (
 select evidence_id,count(*) filter(where reason='ADMITTED') admitted,
  count(*) filter(where reason is distinct from 'ADMITTED') held
 from pipeline.d74_row_dispositions where batch_id='ceab7232-2733-47eb-a567-a0b008092548' group by evidence_id
)
select r.evidence_id, r.job_id, k.id as crawl_id,k.request_id,k.mapping_version as capture_mapping,
 split_part(r.source_url,'/',3) host, f.id call_id, f.at, f.http, f.page_status,
 f.request->'formats' requested_formats, f.request->>'maxAge' max_age,
 md5((f.request->'actions')::text) action_hash, f.meta->>'cacheState' cache_state,
 f.meta->>'concurrencyLimited' vendor_limited, f.credits_used logged_credits,
 (r.metadata->'formats') ? 'stored' html_recorded,(r.metadata->'formats') ? 'markdown' markdown_recorded,
 r.hash_ok, r.reader_build,r.status,r.intl,r.intake_status, coalesce(d.admitted,0) admitted,coalesce(d.held,0) held
from r left join pipeline.ondemand_crawls k on k.id=(r.metadata->>'crawl_id')::uuid
left join pipeline.firecrawl_calls f on f.scrape_id=r.metadata#>>'{firecrawl,scrape_id}'
 and f.provider_id=k.provider_id and f.use_case='ondemand_page_capture'
 and f.at>='2026-12-12 00:00+11' and f.at<'2026-12-12 10:34+11'
left join d on d.evidence_id=r.evidence_id
order by r.evidence_id;
