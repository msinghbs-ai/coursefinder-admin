-- S2-Build-Reader, 16 Dec 2026. Are container results being lost? READ ONLY: it writes nothing and needs no new object. Counts only.
-- pipeline.edge_invocations holds the calls the PLATFORM makes to ondemand-reader-callback (dispatch, probe, restart, field extract). The container's own callbacks with results are not
-- in it: they are in pipeline.reader_job_items and reader_job_results. "failed" there also means a polite answer with "ok": false, such as no free reader slot.
with w(since) as (values (now() - interval '24 hours')),
call as (
  select i.request_id, i.retry_of, i.state, i.http_status, coalesce(i.body->>'action', 'body not kept') action, i.body->>'job_id' job,
         coalesce('refused ' || substring(i.detail from '"refused"\s*:\s*"([^"]+)"'), 'error ' || substring(i.detail from '"error"\s*:\s*"([^"]+)"'), 'gateway ' || substring(i.detail from '"gateway"\s*:\s*([0-9]+)'),
                  case when i.state = 'completed' then 'ok' when i.state = 'sent' then 'no answer yet' when i.http_status is null then 'no answer' else 'http ' || i.http_status end) answer
    from pipeline.edge_invocations i, w where i.function_name = 'ondemand-reader-callback' and i.sent_at >= w.since
), gone as (select distinct c.job from call c where c.action = 'dispatch' and c.answer <> 'ok' and c.job is not null),
item as (  -- from the items, not the results: an item that never came back has a row here (receipt 'missing') and no stored result
  select i.receipt, i.status, i.callbacks, r.error, j.state from pipeline.reader_job_items i join pipeline.reader_jobs j on j.id = i.job_id
    left join pipeline.reader_job_results r on r.evidence_id = i.evidence_id and r.route = i.route and r.reader_version = i.result_reader_version, w where i.recorded_at >= w.since
)
select '1 platform calls: ' || action part, answer || ' [' || state || ']' item, count(*) count from call group by action, answer, state
union all select '2 the jobs whose dispatch was not ok: where they are now', coalesce('reader job ' || j.state, 'queue ' || q.state, 'NO JOB AND NOT IN THE QUEUE'), count(*)
  from gone g left join pipeline.reader_jobs j on j.id::text = g.job left join pipeline.reader_dispatch_queue q on q.job_id::text = g.job group by 2
union all select '3 dispatch calls for each job', 'calls', count(*) from call where action = 'dispatch'
union all select '3 dispatch calls for each job', 'different jobs', count(distinct job) from call where action = 'dispatch'
union all select '3 dispatch calls for each job', 'resent by the edge retry (the queue resends too)', count(*) from call where action = 'dispatch' and retry_of is not null
union all select '4 container results: each item', case when receipt = 'missing' then 'NO RESULT: the job was ' || state when error = 'DELIVERY_LOST' then 'LOST: not delivered in 20 tries' when status = 'ok' then 'stored' else 'read failed and recorded' end, count(*) from item group by 2
union all select '4 container results: each item', 'stored, but sent more than once', count(*) from item where status = 'ok' and callbacks > 1
union all select '5 dispatch queue', 'given up after the send limit', count(*) from pipeline.reader_dispatch_queue q, w where q.state = 'failed' and q.queued_at >= w.since
order by 1, 3 desc, 2;
