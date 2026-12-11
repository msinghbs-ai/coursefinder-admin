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
