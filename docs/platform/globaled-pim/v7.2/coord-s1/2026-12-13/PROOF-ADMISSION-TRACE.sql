-- StudySearch | PC-OD3-20261213-03 | fxcwkweaxjtknorudmwp | 13 Dec 2026 AEDT
-- SELECT only. Each section is independent. Do not submit the entire file as one job.
-- No RPC that changes state. Report the timestamp and limits used. These checks are for this incident.
-- Production course, evidence and source keys stay inside the approved project.
-- Reference cohort https://github.com/msinghbs-ai/coursefinder-admin/blob/ce7b2882980027fa1676362dc74644c61ecbfbe0/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv
-- Release https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7efce4808e757cb269d0c3c32683e7dc6af1f93d/supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql

-- 1. Reconcile the frozen cohort at 18:00:35 AEDT. Compare each provider checksum to the frozen CSV, excluding header and newline. Concatenate each course UUID and its three bits with no separator. Join those tokens with commas in UUID order. Count membership changes separately.
with prov as (
  select p.id, p.display_name, pt.code ptype, upper(split_part(p.stable_key, ':', 3)) cricos
  from catalogue.providers p join ref.provider_types pt on pt.id = p.provider_type_id
  join ref.countries co on co.id = p.country_id
  where co.iso_alpha2 = 'AU' and pt.code in ('university', 'university_college') and p.lifecycle_status = 'active'),
c as (select c.id, c.provider_id, c.open_to_international, upper(split_part(c.stable_key, ':', 4)) own_code from catalogue.courses c join prov on prov.id = c.provider_id where c.lifecycle_status = 'active'),
f as materialized (
  select c.*,
    exists (select 1 from catalogue.course_links x where x.course_id = c.id and x.link_type = 'official_course' and x.status = 'active'
            and (x.audience = 'international' or x.audience is null) and x.url ~* '^https?://'
            and (x.valid_from is null or x.valid_from <= current_date) and (x.valid_to is null or x.valid_to >= current_date)) has_link,
    exists (select 1 from catalogue.course_fees x where x.course_id = c.id and x.status = 'active' and x.fee_type = 'provider_current_tuition'
            and x.audience = 'international' and x.fee_year = 2027 and x.amount > 0 and x.currency_code = 'AUD'
            and x.basis is not null and x.evidence_id is not null) has_fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id = c.id and x.status = 'active' and x.intake_year = 2027
            and x.start_date >= date '2027-01-01' and x.start_date < date '2028-01-01' and x.evidence_id is not null) has_intake
  from c)
select now() at time zone 'Australia/Melbourne' ts, f.provider_id,p.display_name, count(*) courses,count(*) filter(where has_link) links,count(*)filter(where has_fee) fees,count(*)filter(where has_intake) intakes,count(*)filter(where has_link and has_fee and has_intake) complete, count(*)filter(where has_link::int+has_fee::int+has_intake::int=2) one_short,md5(string_agg(f.id::text||f.has_link::int::text||f.has_fee::int::text||f.has_intake::int::text,',' order by f.id)) signature
from f join prov p on p.id=f.provider_id where open_to_international is true group by 1,2,3;

-- 2. Observe the effective settings. No setting change.
select now() at time zone 'Australia/Melbourne' ts, jsonb_object_agg(k,security.toolset_setting('pipeline',k)) cfg from unnest(array['d74.rejudge_unchanged_after_hours','admit.unchanged_skip_hours','d74.field_jobs_per_tick','d74.intake_jobs_per_tick','d74.fields_tick_seconds','d74.intakes_tick_seconds','d74.intake_tick_seconds','d74.field_rows_per_batch','d74.intake_rows_per_batch','d74.intake_lookback_days','bulk_admit.enabled','bulk_admit.rows_per_tick','bulk_admit.reoffer_per_tick','admit.job_default_seconds','rollup.tick_budget_seconds','rollup.tick_finish_by_seconds','brain.calendar_missing.batch_size','brain.mapping_incomplete.batch_size','brain.page_moved.batch_size'])k;

-- 3. Writer runs and selected work since the release.
select tick,count(*) ticks,sum(ms) total_ms,round(avg(ms)) avg_ms,sum(jobs_taken) jobs,sum(candidates) considered,sum(deferred_time) deferred, count(*)filter(where jobs_taken=0) no_jobs, max(started_at) atime from pipeline.admit_tick_runs where started_at>=timestamptz '2026-12-13 17:05:00+11' group by 1;

-- 4. Scheduler outcomes. A deferral is a scheduling decision, not a failed statement.
select target_code,status,count(*) ct,round(sum(ms)/1000.0,1) elapsed,round(avg(ms)/1000.0,2) mean from pipeline.rollup_runs where tick_at>=timestamptz '2026-12-13 17:05:00+11' and target_code in ('bulk-admit','d74-verified-fees-english','d74-verified-intakes','d74-proof-chunks','data-delivery','proof-pending-rejudge') group by 1,2 order by 1,3 desc;

-- 5. Post-release receipts and the first job that supplied each fee or intake. Timestamps on a batch use transaction time. They are estimates of the start of work, not commit times. A null match is not evidence of an absent underlying page.
select now() at time zone 'Australia/Melbourne' as measured,p.display_name,b.field,b.job_id,count(*) as receipts,count(distinct d.course_id) courses,min(d.receipt_id) first_receipt,max(d.receipt_id) last_receipt,min(j.finished_at) finished_at, min(b.created_at) admitted_at,min(coalesce(c.created_at,f.created_at)) proof_stored,min(coalesce(c.stored_by_job,f.stored_by_job)::text) proof_job,min(coalesce(c.reader_build,f.reader_build)) reader
from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id join catalogue.providers p on p.id=b.provider_id left join pipeline.reader_jobs j on j.id=b.job_id left join pipeline.reader_job_item_results r on r.job_id=b.job_id and r.evidence_id=d.evidence_id
left join pipeline.d74_proved_candidates c on b.field='fees' and c.field=b.field and c.evidence_id=d.evidence_id and c.reader_version=r.reader_version and c.route=r.route
left join pipeline.d74_proved_rows f on b.field='intakes' and f.field=b.field and f.evidence_id=d.evidence_id and f.ordinal=d.row_number and f.reader_version=r.reader_version and f.route=r.route
where b.created_at>=timestamptz '2026-12-13 17:05:00+11' and b.field in ('fees','intakes','english') and d.receipt_id is not null group by 1,2,3,4;

-- 6. Compare bulk and D74 for identical job, course, evidence and field. Current binding predicates can change over time.
select p.display_name, count(distinct x.course_id) courses, min(c.created_at) first_proof,min(j.finished_at) job_finished, min(b.received_at) bulk_held, min(x.created_at) d74_written,round(percentile_cont(0.5) within group(order by extract(epoch from x.created_at-c.created_at))::numeric) proof_to_batch_median_s,
 count(distinct x.course_id) filter(where exists(select from pipeline.coverage_course_pages cc where cc.course_id=x.course_id and cc.evidence_id=c.evidence_id and cc.status='bound')) ranked_bound_now,
 count(distinct x.course_id)filter(where exists(select from pipeline.coverage_course_pages cc where cc.course_id=x.course_id and cc.status='bound' and cc.read_status='read' and cc.url=e.source_url)) bulk_bound_now, 
 count(distinct x.course_id) filter(where exists(select from catalogue.course_links l where l.course_id=x.course_id and l.status='active' and l.link_type in ('official_course','official') and security.d74_same_course_page_v1(x.provider_id,l.url,e.source_url))) d74_link_now
 from pipeline.bulk_admission_receipts b join pipeline.d74_proved_candidates c on c.id=b.candidate_id join pipeline.evidence_artifacts e on e.id=b.evidence_id join pipeline.reader_jobs j on j.id=c.stored_by_job join catalogue.providers p on p.id=c.provider_id 
 join lateral(select d.course_id,f.created_at,f.provider_id from pipeline.d74_field_batches f join pipeline.d74_row_dispositions d on d.batch_id=f.id where f.job_id=c.stored_by_job and f.provider_id=b.provider_id and f.field=b.field and d.evidence_id=b.evidence_id and d.course_id=b.course_id and d.receipt_id is not null and f.created_at>=timestamptz '2026-12-13 17:05:00+11')x on true
 where b.received_at>=timestamptz '2026-12-13 17:05:00+11' and b.field='fees' and b.outcome='held' group by 1;

-- 7. Current holdings by bulk reason. The D74 count here uses course and field only. Use the preceding same-evidence query for the causal check.
select b.field,b.outcome,b.reasons, count(*) n, count(distinct b.course_id) courses,count(distinct b.course_id)filter(where security.admit_course_lacks_v1(b.course_id,b.field,2027)) current_gaps, count(distinct b.course_id)filter(where exists(select 1 from pipeline.d74_row_dispositions d join pipeline.d74_field_batches x on x.id=d.batch_id where d.receipt_id is not null and x.field=b.field and d.course_id=b.course_id and x.created_at>=timestamptz '2026-12-13 17:05:00+11')) d74_wrote from pipeline.bulk_admission_receipts b where b.received_at>=timestamptz '2026-12-13 17:05:00+11' group by 1,2,3 order by 4 desc limit 12;

-- 8. Reader work since release. Reader jobs, items and receipts have different denominators.
select now() at time zone 'Australia/Melbourne' ts, route,state,count(*) as num_jobs,sum(items_done) as num_done,sum(items_reused) as num_reused,max(created_at) as recent_job,max(finished_at) as latest_finished from pipeline.reader_jobs where created_at>=timestamptz '2026-12-13 17:05:00+11' group by route,state order by count(*) desc limit 10;

-- 9. Proof store and how much the job ranking sees. A non-empty amount or date is only a shape test. The binding table is a ranking hint.
with raw as materialized (
select 'fees' field, provider_id,stored_by_job job_id, evidence_id, created_at,portable,why,1 ordinal, value->>'amount' v from pipeline.d74_proved_candidates where reporting_year=2027 and field='fees' and created_at>=timestamptz '2026-12-13 17:05:00+11'
union all
select 'intakes',provider_id,stored_by_job,evidence_id,created_at,portable,why,ordinal, value->>'date' from pipeline.d74_proved_rows where reporting_year=2027 and field='intakes' and created_at>=timestamptz '2026-12-13 17:05:00+11'
), facts as materialized (
select x.* from raw x where x.portable and x.why is null and x.ordinal>0 and nullif(x.v,'') is not null),
bound as materialized (
select f.*,b.course_id, security.admit_course_lacks_v1(b.course_id,f.field,2027) missing from facts f join pipeline.coverage_course_pages b on b.evidence_id=f.evidence_id and b.status='bound' and b.provider_id=f.provider_id)
select now() at time zone 'Australia/Melbourne' measured, r.field,count(*) facts,count(*)filter(where r.why is null) kept,count(distinct r.job_id) jobs, min(r.created_at) oldest,max(r.created_at) newest,
(select count(*) from facts b where b.field=r.field) usable_shape,
(select count(distinct (b.evidence_id,b.job_id,b.ordinal)) from bound b where b.field=r.field) bound_shape,
(select count(distinct course_id) from bound b where b.field=r.field) bound_courses,
(select count(distinct course_id) from bound b where b.field=r.field and missing) missing_bound
 from raw r group by 1,2;

-- 10. Replay the fee and intake candidate checks in read-only mode for the same ordinals. Distinguish current eligible source and qualification. This does not execute the writer, the complete picker or the fallback. ROW_VERIFIED is prior to writer gates. Run one short interval at a time.
with raw as materialized (
select 'fees' field, provider_id,stored_by_job job_id, evidence_id, created_at,portable,why,1 ordinal, value->>'amount' v from pipeline.d74_proved_candidates where reporting_year=2027 and field='fees' and created_at>=timestamptz '2026-12-13 17:05:00+11'
union all
select 'intakes',provider_id,stored_by_job,evidence_id,created_at,portable,why,ordinal, value->>'date' from pipeline.d74_proved_rows where reporting_year=2027 and field='intakes' and created_at>=timestamptz '2026-12-13 17:05:00+11'
), j as materialized (
 select distinct provider_id,job_id,field from raw
), src as materialized (
 select j.*,security.d74_proof_source_v1(j.provider_id,j.job_id,j.field,2027) as path,security.d74_job_mapping_qualified_v1(j.provider_id,j.job_id) as qualified from j
), checked as materialized (
select j.*, a.course_id,a.evidence_id,a.row_number,a.reason from (select * from src where field='fees')j cross join lateral security.d74_fee_proofs_from_candidates_v1(j.provider_id,j.job_id,2027) a
union all
select j.*, a.course_id,a.evidence_id,a.row_number,a.reason from (select * from src where field='intakes')j cross join lateral security.d74_intake_proofs_from_candidates_v1(j.provider_id,j.job_id,2027) a
), scoped as materialized (
select k.*,security.admit_course_lacks_v1(k.course_id,k.field,2027) as missing from checked k join raw r on (k.provider_id,k.job_id,k.field,k.evidence_id,k.row_number)=(r.provider_id,r.job_id,r.field,r.evidence_id,r.ordinal)
)
select now() at time zone 'Australia/Melbourne' measured,field,path,qualified,reason,count(*) n,count(distinct course_id) courses, count(distinct course_id)filter(where missing) lacking, string_agg(distinct left(p.display_name,15),', ') filter(where missing) unis
from scoped s join catalogue.providers p on p.id=s.provider_id group by 1,2,3,4,5 order by n desc;

-- 11. Inspect missing course-fields with disposition and bulk reason. Bound the interval for larger runs. Remove the display limit only after checking workload.
with raw as materialized (
select 'fees' field, provider_id,stored_by_job job_id, evidence_id, created_at,portable,why,1 ordinal, value->>'amount' v from pipeline.d74_proved_candidates where reporting_year=2027 and field='fees' and created_at>=timestamptz '2026-12-13 17:05:00+11'
union all
select 'intakes',provider_id,stored_by_job,evidence_id,created_at,portable,why,ordinal, value->>'date' from pipeline.d74_proved_rows where reporting_year=2027 and field='intakes' and created_at>=timestamptz '2026-12-13 17:05:00+11'
), j as materialized (
 select distinct provider_id,job_id,field from raw
), src as materialized (
 select j.*,security.d74_proof_source_v1(j.provider_id,j.job_id,j.field,2027) as path,security.d74_job_mapping_qualified_v1(j.provider_id,j.job_id) as qualified from j
), checked as materialized (
select j.*, a.course_id,a.evidence_id,a.row_number,a.reason from (select * from src where field='fees')j cross join lateral security.d74_fee_proofs_from_candidates_v1(j.provider_id,j.job_id,2027) a
union all
select j.*, a.course_id,a.evidence_id,a.row_number,a.reason from (select * from src where field='intakes')j cross join lateral security.d74_intake_proofs_from_candidates_v1(j.provider_id,j.job_id,2027) a
), scoped as materialized (
select k.*,security.admit_course_lacks_v1(k.course_id,k.field,2027) as missing from checked k join raw r on (k.provider_id,k.job_id,k.field,k.evidence_id,k.row_number)=(r.provider_id,r.job_id,r.field,r.evidence_id,r.ordinal)
) select now() at time zone 'Australia/Melbourne' ts,p.display_name,c.course_code,s.field,s.reason,s.job_id,s.evidence_id,s.qualified,s.path,pc.id as fee_candidate,bc.outcome,bc.reasons, a.status_d74,a.writer_reason,a.last_judgement,a.receipt_id
 from scoped s join catalogue.providers p on p.id=s.provider_id join catalogue.courses c on c.id=s.course_id
 left join pipeline.d74_proved_candidates pc on pc.stored_by_job=s.job_id and pc.evidence_id=s.evidence_id and pc.field=s.field
 left join pipeline.bulk_admission_receipts bc on bc.candidate_id=pc.id and bc.course_id=s.course_id
 left join lateral(select d.reason as status_d74,d.writer_reason,b.created_at as last_judgement,d.receipt_id from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id where b.field=s.field and b.job_id=s.job_id and d.evidence_id=s.evidence_id and d.row_number=s.row_number and d.course_id=s.course_id order by b.created_at desc limit 1) a on true
 where s.missing order by s.reason,p.display_name,c.course_code limit 25;

-- 12. Separate repeated native-key collisions by original row, contract, basis, amount, hash, evidence and identity signal. Recheck the original source and any holds under existing authority. No row is automatic approval.
with attempts as materialized (
 select b.provider_id,b.job_id,b.created_at,b.reporting_year,d.course_id,d.evidence_id,d.sha256, d.proposed_value,d.receipt_id,d.reason
 from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id
 where b.created_at>=timestamptz '2026-12-13 17:05:00+11' and b.field='fees' and b.reporting_year=2027 and d.proof_ok and d.reason='NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING'),
head as materialized (
 select distinct on (x.course_id) x.*, count(*)over(partition by x.course_id) attempts from attempts x order by x.course_id,x.created_at desc,x.job_id,x.evidence_id),
trace as materialized (
 select now() at time zone 'Australia/Melbourne' as measured,p.display_name,c.course_code,h.course_id,h.attempts,h.job_id,h.evidence_id,h.created_at,
  f.id old_id,f.amount old_amount, f.basis old_basis,f.evidence_id=h.evidence_id same_evidence,f.status old_status, f.source_fee_key, 
  (h.proposed_value->>'amount')::numeric new_amount,h.proposed_value->>'basis' new_basis,
  f.audience=h.proposed_value->>'audience' and f.fee_type=h.proposed_value->>'fee_type' and f.currency_code=h.proposed_value->>'currency_code' and f.fee_year=h.reporting_year same_contract,
  exists(select from pipeline.evidence_artifacts e where e.id=h.evidence_id and e.content_hash=h.sha256 and e.storage_path is not null) hash_ok,
  exists(select from search.enrichment_source_gates g where g.source_id=f.source_id and g.projection_code='courses' and g.domain_code='provider_current_tuition' and g.gate_status='approved') approved_source,
  exists(select from pipeline.manual_locks l where l.entity_id=h.course_id and l.entity='course' and l.field in ('all','tuition','fees')) locked,
  security.fee_own_page_identity_v1(c.id,h.evidence_id) new_own_page,
  security.fee_own_page_identity_v1(c.id,f.evidence_id) old_own_page,
  security.fee_source_identity_proof_v1(c.id,f.source_id,f.source_fee_key,f.fee_type)->>'proved' as proved_source,
  not security.admit_course_lacks_v1(c.id,'official_link',2027) and not security.admit_course_lacks_v1(c.id,'intakes',2027) final_gap
 from head h join catalogue.courses c on c.id=h.course_id join catalogue.providers p on p.id=h.provider_id
 join pipeline.sources s on s.provider_id=c.provider_id and s.source_type='provider_course_page_sweep'
 join catalogue.course_fees f on f.course_id=c.id and f.source_id=s.id and f.source_fee_key=upper(c.course_code)||':d74:2027'
 where security.admit_course_lacks_v1(c.id,'fees',2027)
)
select *, case when locked then 'LOCKED' when old_status<>'unverified' or not same_contract or not approved_source or not hash_ok then 'GATE_REVIEW'
 when old_basis is distinct from new_basis or old_amount is distinct from new_amount then 'VALUE_OR_BASIS_CONFLICT'
 when same_evidence is not true then 'EVIDENCE_CHANGED' else 'SAME_TERMS_CHECK_ORIGINAL' end as action
 from trace order by action,course_code;

-- 13. Already-filled rows by time since the previous disposition on the same provider, field, year, evidence and ordinal. The 3–24 hour group is an upper bound within these observed dispositions, not an exact key comparison or a forecast.
with judged as materialized (
 select b.id, b.job_id,b.provider_id,b.reporting_year,b.field,b.created_at,d.evidence_id,d.course_id,d.row_number,d.sha256, md5(coalesce(d.quote,'')) q, d.reason,d.receipt_id
 from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id where b.field in ('fees','english','intakes') and b.created_at>=timestamptz '2026-12-13 17:05:00+11' - interval '24 hours'
), gaps as materialized (
 select j.*,lag(j.created_at) over w prev,lag(j.job_id) over w prevjob,lag(j.course_id) over w prevcourse,lag(j.sha256)over w prevsha,lag(j.q)over w prevq
 from judged j window w as (partition by provider_id,field,reporting_year,evidence_id,row_number order by created_at,id)
)
select now() at time zone 'Australia/Melbourne' as measured,field,count(*) filled, count(*)filter(where prev is null or prev<=created_at-interval '24 hours') no_prev_24h, count(*)filter(where prev>created_at-interval '3 hours') recent, count(*)filter(where prev<=created_at-interval '3 hours' and prev>created_at-interval '24 hours') age3_24, count(*)filter(where prev<=created_at-interval '3 hours' and prev>created_at-interval '24 hours' and prevjob<>job_id and prevcourse=course_id and prevsha=sha256 and prevq=q) same_evidence_and_quote_3_24 from gaps where created_at>=timestamptz '2026-12-13 17:05:00+11' and reason='FIELD_ALREADY_FILLED' group by 1,2;

-- 14. Which skipped candidates are actually getting another chance. Checks includes the first evaluation.
with skipped as materialized(
 select s.field,s.candidate_id,s.reason,s.checks,s.job_id,s.provider_id,s.skipped_at, (c.identity->'course_ids'->>0)::uuid course_id, security.admit_course_lacks_v1((c.identity->'course_ids'->>0)::uuid,c.field,2027) missing
 from pipeline.bulk_admit_skipped s join pipeline.d74_proved_candidates c on c.id=s.candidate_id
 where s.offered_at is null and c.reporting_year=2027 and pg_input_is_valid(c.identity->'course_ids'->>0,'uuid')),
ranked as materialized(
select s.*,row_number() over(order by missing desc,skipped_at,candidate_id) pos from skipped s)select pos<=400 in_first_400,field,missing,reason,count(*) n,count(distinct course_id) courses,count(distinct job_id) jobs,min(checks),max(checks),count(*)filter(where checks=0) never_rechecked from ranked group by 1,2,3,4 order by 1 desc,2,3 desc;

-- 15. Read-only gate check by distinct skipped job-field. More expensive. Use only as a one-off diagnostic. The English measure here tests active course rows, not conditional English requirements.
with skipped as materialized(
 select s.field,s.candidate_id,s.reason,s.checks,s.job_id,s.provider_id,s.skipped_at, (c.identity->'course_ids'->>0)::uuid course_id, security.admit_course_lacks_v1((c.identity->'course_ids'->>0)::uuid,c.field,2027) missing
 from pipeline.bulk_admit_skipped s join pipeline.d74_proved_candidates c on c.id=s.candidate_id
 where s.offered_at is null and c.reporting_year=2027 and pg_input_is_valid(c.identity->'course_ids'->>0,'uuid')),
ranked as materialized(
select s.*,row_number() over(order by missing desc,skipped_at,candidate_id) pos from skipped s), g as materialized(select distinct provider_id,job_id,field from ranked),
path as materialized (select *,security.d74_proof_source_v1(provider_id,job_id,field,2027) actual from g)
select pos<=400 in_first_400,r.field,actual,count(*) waiting,count(distinct r.course_id) unique_courses, count(distinct r.course_id) filter(where r.field='english' and c.lifecycle_status='active' and c.open_to_international and not exists (select from catalogue.course_english_requirements e where e.course_id=r.course_id and e.status='active')) still_missing_english 
from ranked r join path p using(provider_id,job_id,field) join catalogue.courses c on c.id=r.course_id group by 1,2,3 order by 1 desc,2,3;

-- 16. Repeated selection by job-field. A job’s reason is its current state, not the history of every pass.
select p.display_name,t.field,t.job_id,t.runs,t.max_ms,t.last_at, j.reason,j.passes,string_agg(k.state||'='||k.n::text,',') as proof
from pipeline.admit_job_timings t join pipeline.d74_job_judgements j using (provider_id,job_id,field,reporting_year) join catalogue.providers p on p.id=j.provider_id
left join lateral(select state,count(*) n from pipeline.d74_proof_claims a where a.job_id=t.job_id and a.field=t.field group by state) k on true
where t.last_at>=timestamptz '2026-12-13 17:05:00+11' and t.runs>1 group by 1,2,3,4,5,6,7,8 order by t.runs desc limit 8;

-- 17. Separate pending versus complete checkpoints for the observed Bond and CQU examples. Re-evaluate before acting.
with j as materialized (select t.job_id,t.provider_id,t.field,t.reporting_year,t.runs, p.display_name,security.d74_proof_key_v1(t.provider_id,'intakes',2027) ky,security.d74_proof_source_v1(t.provider_id,t.job_id,t.field,2027) as source, security.pipeline_num_v1('d74.proof_checkpoint_max_age_minutes',120) as valid_minutes from pipeline.admit_job_timings t join catalogue.providers p on p.id=t.provider_id where t.job_id in ('566a0fca-aa95-4775-bdd7-b3e867ab4949','036586ad-fb0f-4bb2-8d51-2d9b99ca5513') and t.field='intakes'),
pages as materialized (select j.*,pg.evidence_id,pg.sha,security.d74_page_text_at_v1(pg.evidence_id,pg.sha) last_text from j cross join lateral security.d74_proof_kind_pages_v1(j.provider_id,j.job_id,'intakes',2027) pg)
select now() at time zone 'Australia/Melbourne' ts,j.display_name,j.runs,j.source,j.valid_minutes,count(*) as db_pages,
count(*)filter(where c.proved_at is null) no_matching_checkpoint,
count(*)filter(where c.proved_at<now()-make_interval(mins=>j.valid_minutes::int)) expired,
count(*)filter(where c.proved_at<j.last_text) text_newer,
count(*)filter(where c.proved_at>=now()-make_interval(mins=>j.valid_minutes::int) and c.proved_at>=j.last_text) fresh,
min(c.proved_at),max(c.proved_at) from pages j left join pipeline.d74_proof_checkpoints c on (c.job_id,c.kind,c.reporting_year,c.evidence_id,c.evidence_sha256,c.inputs_key)=(j.job_id,'intakes',2027,j.evidence_id,j.sha,j.ky)
group by 1,2,3,4,5;

-- 18. Seven-day version of statement 12. One latest conflict per key on still-missing courses. Do not sum the seven-day and post-release populations.
with attempts as materialized (
 select b.provider_id,b.job_id,b.created_at,b.reporting_year,d.course_id,d.evidence_id,d.sha256, d.proposed_value,d.receipt_id,d.reason
 from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id
 where b.created_at>=now() - interval '7 days' and b.field='fees' and b.reporting_year=2027 and d.proof_ok and d.reason='NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING'),
head as materialized (
 select distinct on (x.course_id) x.*, count(*)over(partition by x.course_id) attempts from attempts x order by x.course_id,x.created_at desc,x.job_id,x.evidence_id),
trace as materialized (
 select now() at time zone 'Australia/Melbourne' as measured,p.display_name,c.course_code,h.course_id,h.attempts,h.job_id,h.evidence_id,h.created_at,
  f.id old_id,f.amount old_amount, f.basis old_basis,f.evidence_id=h.evidence_id same_evidence,f.status old_status, f.source_fee_key, 
  (h.proposed_value->>'amount')::numeric new_amount,h.proposed_value->>'basis' new_basis,
  f.audience=h.proposed_value->>'audience' and f.fee_type=h.proposed_value->>'fee_type' and f.currency_code=h.proposed_value->>'currency_code' and f.fee_year=h.reporting_year same_contract,
  exists(select from pipeline.evidence_artifacts e where e.id=h.evidence_id and e.content_hash=h.sha256 and e.storage_path is not null) hash_ok,
  exists(select from search.enrichment_source_gates g where g.source_id=f.source_id and g.projection_code='courses' and g.domain_code='provider_current_tuition' and g.gate_status='approved') approved_source,
  exists(select from pipeline.manual_locks l where l.entity_id=h.course_id and l.entity='course' and l.field in ('all','tuition','fees')) locked,
  security.fee_own_page_identity_v1(c.id,h.evidence_id) new_own_page,
  security.fee_own_page_identity_v1(c.id,f.evidence_id) old_own_page,
  security.fee_source_identity_proof_v1(c.id,f.source_id,f.source_fee_key,f.fee_type)->>'proved' as proved_source,
  not security.admit_course_lacks_v1(c.id,'official_link',2027) and not security.admit_course_lacks_v1(c.id,'intakes',2027) final_gap
 from head h join catalogue.courses c on c.id=h.course_id join catalogue.providers p on p.id=h.provider_id
 join pipeline.sources s on s.provider_id=c.provider_id and s.source_type='provider_course_page_sweep'
 join catalogue.course_fees f on f.course_id=c.id and f.source_id=s.id and f.source_fee_key=upper(c.course_code)||':d74:2027'
 where security.admit_course_lacks_v1(c.id,'fees',2027)
)
select *, case when locked then 'LOCKED' when old_status<>'unverified' or not same_contract or not approved_source or not hash_ok then 'GATE_REVIEW'
 when old_basis is distinct from new_basis or old_amount is distinct from new_amount then 'VALUE_OR_BASIS_CONFLICT'
 when same_evidence is not true then 'EVIDENCE_CHANGED' else 'SAME_TERMS_CHECK_ORIGINAL' end as action
 from trace order by action,course_code;

-- 19. James Cook, original held row versus subsequent D74 evidence. A historical positive or own-page signal never overrides an active hold. Verify current hash, year, audience, quote, permission and fees before any governed action.
select now() at time zone 'Australia/Melbourne' as observed,c.course_code,f.id,f.evidence_id,f.source_fee_key,f.amount,f.basis,f.status, 
 exists(select from pipeline.evidence_artifacts e where e.id=f.evidence_id and e.storage_path is not null and e.content_hash is not null) as stored,security.fee_own_page_identity_v1(c.id,f.evidence_id) original_identity, 
 count(*) filter(where d.proof_ok and d.evidence_id=f.evidence_id and d.proposed_value->>'basis'=f.basis and (d.proposed_value->>'amount')::numeric=f.amount) original_proven, 
 max(b.created_at) filter(where d.evidence_id=f.evidence_id) as latest_original, max(b.created_at) as latest, 
 count(distinct d.evidence_id) filter(where d.proof_ok and d.proposed_value->>'basis'=f.basis and (d.proposed_value->>'amount')::numeric=f.amount) as agreeing_evidence, 
 count(*) filter(where d.proof_ok and (d.proposed_value->>'basis' is distinct from f.basis or (d.proposed_value->>'amount')::numeric is distinct from f.amount)) as competing
 from catalogue.courses c join catalogue.course_fees f on f.course_id=c.id and f.source_fee_key=upper(c.course_code)||':d74:2027' and f.fee_year=2027
 join pipeline.d74_row_dispositions d on d.course_id=c.id join pipeline.d74_field_batches b on b.id=d.batch_id and b.field='fees' and b.reporting_year=2027 and b.created_at>=now()-interval '7 days' 
 where c.course_code in ('074894M','076291M','081132F','085458G') group by c.id,c.course_code,f.id order by 2;

-- 20. Read-only selection trial for 400 reoffers. A changed order can expose an open source gate without any new course-fields. Match the live row limit when comparing. Never call bulk_admit_v1 with this SELECT result.
with skipped as materialized(
 select s.field,s.candidate_id,s.reason,s.checks,s.job_id,s.provider_id,s.skipped_at, (c.identity->'course_ids'->>0)::uuid course_id, security.admit_course_lacks_v1((c.identity->'course_ids'->>0)::uuid,c.field,2027) missing
 from pipeline.bulk_admit_skipped s join pipeline.d74_proved_candidates c on c.id=s.candidate_id
 where s.offered_at is null and c.reporting_year=2027 and pg_input_is_valid(c.identity->'course_ids'->>0,'uuid')),
ranked as materialized(
select s.*,row_number() over(order by missing desc,skipped_at,candidate_id) pos from skipped s),
two_orders as materialized (
select *,row_number() over(order by missing desc,checks,skipped_at,candidate_id) trial_pos,
 (field='english' and exists(select from catalogue.courses c where c.id=r.course_id and c.lifecycle_status='active' and c.open_to_international)
 and not exists (select from catalogue.course_english_requirements e where e.course_id=r.course_id and e.status='active')) english_missing
 from ranked r
), stable as materialized (
 select *,row_number() over (order by missing desc,english_missing desc,checks,skipped_at,candidate_id) trial_english_pos from two_orders
), chosen as materialized (
select * from stable where pos<=400 or trial_pos<=400 or trial_english_pos<=400),
g as materialized(select distinct provider_id,job_id,field from chosen),
gate as materialized (select *,security.d74_proof_source_v1(provider_id,job_id,field,2027) actual from g)
select now() at time zone 'Australia/Melbourne' as tested,a.pick,count(*) candidates,min(checks) min_checks,max(checks) max_checks,count(*) filter(where actual='candidates') allowed_source, count(distinct course_id) filter(where missing or english_missing) field_gaps,count(distinct course_id) filter(where (missing or english_missing) and actual='candidates') gaps_at_open_gate
 from chosen c join gate using(provider_id,job_id,field)
 cross join lateral (values ('current',pos),('least attempted',trial_pos),('English plus least attempted',trial_english_pos)) a(pick,rnk)
 where rnk<=400 group by 1,2 order by 2;

-- 21. Separate delivery, repeat checks, proof failures and write refusals before routing a fault.
-- Set one bounded Melbourne interval and reporting year. These are D74 dispositions across the three fields,
-- not the new container arrivals in statement 10 or the separate bulk and audited routes.
-- A proof flag alone is not authority to write. A refusal needs investigation, not an unconditional retry.
-- Course and input counts can overlap across reasons. They measure work, not net coverage.
with window_args as (
  select timestamptz '2026-12-13 18:00+11' as t0, timestamptz '2026-12-13 19:15+11' as t1, 2027 as yr
), dispositions as (
  select b.provider_id, b.job_id, b.field, b.reporting_year, d.course_id, d.evidence_id, d.row_number,
         d.reason, d.writer_reason, d.receipt_id, d.proof_ok,
         case when d.receipt_id is not null then 'receipt: verify retained value and consumers'
              when d.reason = 'FIELD_ALREADY_FILLED' then 'already filled: compare change key'
              when d.proof_ok is not true then 'trace source, reader and proof'
              when d.reason = any (security.d74_write_refusal_reasons_v1()) then 'write refused: check current block and writer'
              else 'proof passed: inspect disposition before retry' end as step
    from window_args w
    join pipeline.d74_field_batches b on b.created_at >= w.t0 and b.created_at < w.t1
                                      and b.reporting_year = w.yr and b.field in ('fees','english','intakes')
    join pipeline.d74_row_dispositions d on d.batch_id = b.id
)
select step, field, reason, writer_reason, proof_ok, count(*) as checks,
       count(distinct provider_id) as providers, count(distinct course_id) as courses,
       count(distinct (provider_id,field,reporting_year,course_id,evidence_id,row_number))
          filter (where course_id is not null and evidence_id is not null and row_number is not null) as positions,
       count(distinct receipt_id) as receipts
  from dispositions
 group by step, field, reason, writer_reason, proof_ok order by checks desc, field, reason;

-- 22. Test English evidence binding on the same refused course/evidence pairs using today's state.
-- Roll these probes forward with statement 21. Equivalent links are a diagnostic signal only.
-- Retain the actual source, identity, test, score, supersession, lock and transaction checks in the writer.
with d as materialized (
  select distinct b.provider_id, d.course_id, d.evidence_id, d.sha256
    from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id = b.id
   where b.field = 'english' and b.reporting_year = 2027
     and b.created_at >= timestamptz '2026-12-13 18:00+11' and b.created_at < timestamptz '2026-12-13 19:15+11'
     and d.proof_ok and d.reason = 'ELR_NATIVE_EVIDENCE_UNBOUND' and d.receipt_id is null
)
select now() at time zone 'Australia/Melbourne' as measured, count(*) as cases,
       count(distinct d.course_id) as courses, count(distinct d.provider_id) as providers,
       count(*) filter (where e.storage_path is not null and e.content_hash = d.sha256) as retained_hash,
       count(*) filter (where security.provider_page_host_v1(d.provider_id,e.source_url) = 'own' and exists (
         select from catalogue.course_links l where l.course_id = d.course_id and l.status = 'active'
          and l.link_type in ('official_course','official')
          and security.d74_same_course_page_v1(d.provider_id,l.url,e.source_url))) as d74_link_now,
       count(*) filter (where exists (
         select from pipeline.coverage_course_pages p where p.course_id = d.course_id and p.provider_id = d.provider_id
          and p.status = 'bound' and p.read_status = 'read' and p.url = e.source_url
          and e.content_hash = d.sha256)) as native_page_now,
       count(*) filter (where exists (
         select from catalogue.course_english_requirements r
          where r.course_id = d.course_id and r.status = 'active')) as with_active_english_now
  from d left join pipeline.evidence_artifacts e on e.id = d.evidence_id;

-- 23. Pure SELECT fixture for Pilot #2241 at 32f2591. Same batch, evidence and
-- course. Two intake dispositions and one untouched ordinal. No catalogue reads.
with i(id, ordinal) as (values (1,1),(2,2),(3,3)),
d(row_number, receipt_id, reason) as (values (1,101,'ADMITTED'), (2,null,'HELD')),
ranked as (
  select distinct on (i.id) i.id, d.row_number, d.receipt_id, d.reason
  from i cross join d
  order by i.id, (d.receipt_id is not null) desc,
           (d.row_number = i.ordinal) desc nulls last, d.row_number
)
select i.ordinal, r.row_number as ranked_position, r.receipt_id as ranked_receipt,
       d.receipt_id as exact_receipt, coalesce(d.reason,'UNMATCHED') as exact_outcome
from i join ranked r on i.id = r.id
left join d on d.row_number = i.ordinal
order by i.ordinal;

-- 24. Intake input shape. Counts job/page groups, not courses or affected writes.
with groups as (
  select provider_id, stored_by_job, evidence_id, count(distinct ordinal) n
    from pipeline.d74_proved_rows
   where field = 'intakes' and reporting_year = 2027
     and created_at >= timestamptz '2026-12-13 00:00+11'
     and created_at <  timestamptz '2026-12-13 19:15+11'
   group by 1,2,3
)
select count(*) job_page_groups, count(*) filter (where n>1) multiple_positions,
       count(distinct provider_id) filter (where n>1) providers, max(n) most_positions
  from groups;

-- 25. s1944 fast path, since launch. These are scheduler attempts, not database admissions.
-- Live queue totals include historical backfill. The proof timestamp predates queue entry for backfill.
select now() at time zone 'Australia/Melbourne' measured,
       (select count(*) from pipeline.admit_ready_runs) runs,
       (select sum(jobs) from pipeline.admit_ready_runs) job_attempts,
       (select sum(claimed) from pipeline.admit_ready_runs) item_attempts,
       count(distinct (provider_id, job_id, field)) filter (where attempts > 0) distinct_job_fields,
       count(*) filter (where attempts > 0) distinct_tried,
       sum(greatest(attempts - 1, 0)) repeat_attempts,
       count(*) filter (where attempts > 0 and field <> 'intakes') non_intake_tried,
       count(*) filter (where attempts > 0 and not backfilled) attempted_new,
       count(*) filter (where state = 'ready' and not backfilled) fresh_ready,
       count(receipt_id) item_receipts, count(distinct receipt_id) unique_receipts,
       count(*) filter (where source = 'proved_row' and receipt_id is not null
                        and row_number is distinct from ordinal) wrong_ordinal
  from pipeline.admit_ready_items;

-- 26. Reproduce the s1944 pre-limit ranking and provider filters, before the runtime check.
-- Eligible here means eligible for selection only. No write, proof claim or scheduler call.
-- Compare this with the deployed picker after correction. Ties can move between samples.
with args as (
  select security.d74_reporting_year_v1() yr,
         array(select jsonb_array_elements_text(coalesce(security.toolset_setting('pipeline','d74.countries'),'[]'::jsonb))) countries,
         security.pipeline_num_v1('admit.ready_jobs_per_run',4)::integer slots
), grouped as (
  select i.provider_id, i.job_id, i.field, count(*) filter(where i.course_id is not null) lacking,
         min(i.proof_at) oldest, count(*) n, count(*) filter(where i.attempts=0) untried
    from pipeline.admit_ready_items i cross join args a
   where i.state='ready' and i.reporting_year=a.yr and (i.next_at is null or i.next_at<=now())
   group by 1,2,3
), eligible as (
  select x.*, a.slots, row_number() over (order by (x.lacking>0) desc,x.lacking desc,x.oldest,x.job_id) pick
    from grouped x
    join catalogue.providers p on p.id=x.provider_id and p.lifecycle_status='active'
    join ref.countries country on country.id=p.country_id
    join ref.provider_types typ on typ.id=p.provider_type_id and typ.code in ('university','university_college')
    cross join args a
   where country.iso_alpha2=any(a.countries)
     and security.d74_write_stop_v1(x.provider_id,x.field,a.yr) is null
     and security.engine_pick_ok_v1(x.provider_id)
)
select now() at time zone 'Australia/Melbourne' measured, field, count(*) as eligible_groups,
       sum(n) as items, sum(untried) as untried, min(pick) as first_pick, max(slots) as slots,
       count(*) filter (where pick<=slots) as in_first_window
  from eligible group by field order by first_pick;

-- 27. Classify previously attempted intake items against the latest same-position outcome
-- before enqueue. Recheck current rules and inputs before treating any old outcome as applicable.
with a as (
  select i.id, i.job_id, i.state, i.reason, i.attempts, j.reason prior_reason
    from pipeline.admit_ready_items i
    left join lateral (
      select d.reason from pipeline.d74_field_batches b
        join pipeline.d74_row_dispositions d on d.batch_id=b.id
       where (b.provider_id,b.job_id,b.field,b.reporting_year,d.course_id,d.evidence_id,d.row_number)
             =(i.provider_id,i.job_id,i.field,i.reporting_year,i.course_id,i.evidence_id,i.ordinal)
         and b.created_at<i.queued_at
       order by b.created_at desc limit 1
    ) j on true
   where i.field='intakes' and i.attempts>0
)
select now() at time zone 'Australia/Melbourne' measured,state,reason,count(*) n,
       sum(attempts) attempts,count(distinct job_id) jobs,
       count(*) filter(where prior_reason='RULE_B_APPROVED_CALENDAR_REQUIRED') calendar_same_key,
       count(*) filter(where prior_reason is not null) same_key_prior
  from a group by 1,2,3;
