-- RM0 | Read-only evidence, 12 December 2026, times in AEDT unless otherwise shown.
-- Run SELECTs separately under the approved diagnostic role. Check live helper volatility and definitions first.
-- Stop if signatures, permissions or source versions differ. Dynamic results change with new jobs and rules.
-- No statement here activates settings, reoffers a candidate or admits data.

-- 1. Confirm function definitions before interpreting the issue or using stable helpers.
select p.proname,p.provolatile,md5(p.prosrc) as src_md5 from pg_proc p join pg_namespace n on n.oid=p.pronamespace where (n.nspname='security' and p.proname in ('d74_proof_account_v1','d74_proof_prove_v1','d74_proof_kind_pages_v1','d74_proof_claim_v1','proof_pending_rejudge_tick_v1','d74_proof_checkpoint_v1','d74_proof_source_v1','d74_container_pages_v1','d74_proof_pages_v1','bulk_admit_tick_v1','uni_adapter_mapping_check_v1')) or (n.nspname='pipeline' and p.proname='evidence_provider_v1') order by 1;

-- 2. Fixed hour. A null provider denotes the total. Compare completion with a different provider claiming at that same instant.
with c as materialized (select * from pipeline.d74_proof_claims where job_id='c902abe7-e61d-4694-a121-ba8dc4a4b558' and field='intakes' and reporting_year=2027 and claimed_at>='2026-12-12 11:52+11' and claimed_at<'2026-12-12 12:52+11') select left(c.provider_id::text,8) as provider,count(*) n,count(distinct inputs_key) key_count,count(*) filter(where finished_at<'2026-12-12 12:52+11' and state='done') done, count(*) filter(where finished_at<'2026-12-12 12:52+11' and state='superseded') superseded, count(*) filter(where state='superseded' and exists(select from c c2 where c2.provider_id<>c.provider_id and c2.claimed_at=c.finished_at and c2.inputs_key<>c.inputs_key)) other_provider_claim_same_time, sum(cardinality(evidence_ids)) page_refs from c group by grouping sets ((c.provider_id),()) order by 2 desc;

-- 3. Use the production provider resolver. Count references, not executions.
with k as materialized (select *,unnest(evidence_ids) eid from pipeline.d74_proof_claims where job_id='c902abe7-e61d-4694-a121-ba8dc4a4b558' and field='intakes' and reporting_year=2027 and claimed_at>='2026-12-12 11:52+11' and claimed_at<'2026-12-12 12:52+11'), owner_by_doc as materialized (
select e.id,pipeline.evidence_provider_v1(e.entity_id,e.metadata,e.id) as owner_id from (select distinct eid from k) x join pipeline.evidence_artifacts e on e.id=x.eid
), z as (select k.provider_id,k.eid,o.owner_id from k join owner_by_doc o on o.id=k.eid)
select count(*) refs,count(distinct eid) docs,count(distinct owner_id) as document_providers,count(*)filter(where owner_id=provider_id) aligned,
 count(*) filter(where owner_id<>provider_id) misaligned,count(*) filter(where owner_id is null) unresolved,
 (select count(*) from (select eid from z group by 1 having count(distinct provider_id)>1) f) as multiple_claimants from z;

-- 4. All ordered key pairs. Counterfactual cancellation under the corrected predicate.
with c as materialized (
 select distinct provider_id,inputs_key from pipeline.d74_proof_claims where job_id='c902abe7-e61d-4694-a121-ba8dc4a4b558' and field='intakes' and reporting_year=2027
 and claimed_at>='2026-12-12 11:52+11' and claimed_at<'2026-12-12 12:52+11'
), pairs as (
 select a.provider_id as existing,b.provider_id as incoming,a.inputs_key as prior,b.inputs_key as wanted from c a cross join c b
)
 , simulated as (select *,prior<>wanted as old_supersedes, existing=incoming and prior<>wanted as scoped_supersedes from pairs)
select count(*) comparisons,
 count(*) filter(where old_supersedes and existing<>incoming) as foreign_cancel_current,
 count(*) filter(where scoped_supersedes and existing<>incoming) as foreign_cancel_if_scoped,
 count(*) filter(where scoped_supersedes and existing=incoming) as same_provider_changed from simulated;

-- 5. Current 2027 waiting judgements, distinct from ready writes.
with w as (select * from pipeline.d74_job_judgements where outcome='busy' and reason='PROOF_CHECKPOINT_PENDING' and reporting_year=2027),
s as (select j.provider_id,j.field,j.job_id,j.last_judged_at,
 bool_or(k.state='claimed') active,bool_or(k.state='done' and k.finished_at>j.last_judged_at) newer
 from w j left join pipeline.d74_proof_claims k using(provider_id,job_id,field,reporting_year)
 group by 1,2,3,4)
 select now() at time zone 'Australia/Melbourne' checked_aedt,field,count(*) as waiting,
 count(*) filter(where active) open_claim,count(*) filter(where not coalesce(active,false) and newer) needs_recheck,
 count(*) filter(where not coalesce(active,false) and not coalesce(newer,false)) no_newer_done
 from s group by grouping sets ((field),()) order by 3 desc;

-- 6. Overlaps are clues only. A lock graph is needed for attribution.
select target_code,started_at at time zone 'Australia/Melbourne' started,finished_at at time zone 'Australia/Melbourne' finished,status,left(error,100) issue
from pipeline.rollup_runs where started_at >= '2026-12-12 12:00+11' and started_at <'2026-12-12 12:52+11'
and (error ilike '%deadlock%' or target_code in ('d74-proof-chunks','d74-verified-intakes','bulk-admit') and
((started_at<='2026-12-12 12:09:13+11' and finished_at>='2026-12-12 12:08:42+11') or
 (started_at<='2026-12-12 12:43:25+11' and finished_at>='2026-12-12 12:43:09+11'))) order by started_at;

-- 7. Current first window and a diagnostic alternative.
-- Engineering comparison ONLY. This is a SELECT and does not offer or mark any row.
-- A bounded cursor should replace this audit sort. Keep source evaluation and actual D74 gates.
with limits as (select greatest(0,security.pipeline_num_v1('bulk_admit.reoffer_per_tick',400)::int) n),
oldest as materialized (
 select b.candidate_id from pipeline.bulk_admit_skipped b where b.offered_at is null
 order by b.skipped_at,b.candidate_id limit (select n from limits)
), rotated as materialized (
 select b.candidate_id from pipeline.bulk_admit_skipped b
 join pipeline.d74_proved_candidates c on c.id=b.candidate_id and c.reporting_year=2027
 where b.offered_at is null order by b.checks asc nulls first,b.skipped_at,b.candidate_id
 limit (select n from limits)
), chosen as (
 select 'current' kind,candidate_id from oldest union all select 'least_checked_demo',candidate_id from rotated
), f as materialized (
 select h.kind,c.id,c.provider_id,c.field,c.stored_by_job,c.reporting_year
 from chosen h join pipeline.d74_proved_candidates c on c.id=h.candidate_id
 where c.field='fees' and c.reporting_year=2027
), gate as materialized (
 select j.*,security.d74_proof_source_v1(provider_id,stored_by_job,field,reporting_year) verdict
 from (select distinct provider_id,stored_by_job,field,reporting_year from f) j
)
select kind,count(*) fees_reached,count(*) filter(where verdict='candidates') eligible_for_writer_checks
from f join gate using(provider_id,stored_by_job,field,reporting_year) group by kind order by kind;

-- 8. All 2027 skipped candidates by current gate and position.
-- 08 Re-offer starvation. Only call the STABLE proof-source classifier after checking volatility.
-- The result is a gate decision, not a promised write.
with s as materialized (
  select b.candidate_id,b.provider_id,b.job_id,b.field,b.reason,b.checks,
    row_number() over(order by b.skipped_at,b.candidate_id) rn
  from pipeline.bulk_admit_skipped b where b.offered_at is null
), scope as materialized (
  select s.*,c.reporting_year from s join pipeline.d74_proved_candidates c on c.id=s.candidate_id
  where c.reporting_year=2027
), jobs as materialized (select distinct provider_id,job_id,field,reporting_year from scope),
g as materialized (
  select j.*,security.d74_proof_source_v1(j.provider_id,j.job_id,j.field,j.reporting_year) gate from jobs j
)
select s.field,s.reason,g.gate,count(*) pending,
  count(*) filter(where s.rn>security.pipeline_num_v1('bulk_admit.reoffer_per_tick',400)) beyond_first_page,
  max(s.checks) max_checks,sum(s.checks) total_checks
from scope s join g using(provider_id,job_id,field,reporting_year)
group by 1,2,3 order by 4 desc;
