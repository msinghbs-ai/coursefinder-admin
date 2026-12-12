select date_trunc('minute',now() at time zone 'Australia/Melbourne') as at_local,count(*) runs,sum(considered) as considered,sum(skipped_unchanged) as skipped,sum(resolved) as resolved,sum(closed) as closed,sum((actions->>'queue_read')::int) as queue_read,coalesce(sum((select sum((x->>'items')::int) from jsonb_array_elements(submissions) x)),0) as items from pipeline.gap_controller_runs where run_at>=now()-interval '24 hours';

-- Platform-wide, rolling 24 hours. Same SHA does not mean the same enrolment scope.
with jobs as materialized (
 select j.id,j.reader_build,j.state,j.items_total,j.items_done,j.items_reused,j.items_failed,j.items_repeated,j.reader_version,j.settings_sha256
 from pipeline.reader_jobs j where j.created_at>=now()-interval '24 hours' and j.route='fields_v1' and j.reason like 'PR-A A10 gap controller:%'
), counts as (
 select count(*) as total_jobs,count(*)filter(where state='done') as done_jobs, sum(items_total) as total,sum(items_done) as done,sum(items_failed) failed,sum(items_reused) as reused,sum(items_repeated) as repeat_counter from jobs
), reads as (
 select r.evidence_id,r.evidence_sha256,r.reader_build,r.reader_version,r.settings_sha256,m.fee_year
 from jobs j join pipeline.reader_job_results r on r.job_id=j.id join pipeline.reader_job_manifests m on m.job_id=j.id where r.status='ok' and r.route='fields_v1'
)
select *, (select count(*) from reads) as successful_results,(select count(distinct evidence_id) from reads) as distinct_ids,
(select count(*)-count(distinct (evidence_id,evidence_sha256,reader_build,reader_version,settings_sha256,fee_year)) from reads) as exact_extra_results from counts;

select field,state,count(*),count(*)filter(where claimed_at<now()-interval '1 hour') age_gt_1h,count(*)filter(where seen_at<now()-interval '1 hour') as unseen1h,count(*)filter(where last_attempt_at is null) as untried, min(claimed_at) at time zone 'Australia/Melbourne' as first, max(attempts) max_tries from pipeline.d74_proof_claims where finished_at is null group by 1,2;
