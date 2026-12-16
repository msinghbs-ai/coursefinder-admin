-- D82 container receipts (S2-Build-Reader, 16 Dec 2026). READ ONLY: one SELECT, no function call that writes, no page text, quote or value returned.
-- For S1-Build or COORD-S1 to run. Returns one JSON object. The window (24 hours) is set once, in w.
-- "rule history" is the active and retired rows of pipeline.reader_rules: the job does not store the rules it was read with, so a cause is told by time.
with w as (select now() - interval '24 hours' since),
setting as (
  select jsonb_object_agg(s.key, s.value) v from pipeline.platform_toolset_settings s
   where s.toolset_key = 'pipeline' and s.key in ('d74.proof_source', 'd74.equivalence_scope', 'd74.equivalence_min_jobs', 'd74.compare_confirmed_jobs_per_tick', 'reader.reread_after_days', 'd74.intake_lookback_days')),
build as (select (select c.build from pipeline.reader_build_confirmations c where c.superseded_at is null order by c.confirmed_at desc, c.id desc limit 1) b),
-- 1. what ran in the container (outcome new) and what was answered from an earlier result (outcome reused)
receipts as (
  select i.route, coalesce(j.reader_build, 'not given') reader_build, i.outcome, i.status, count(*) items, count(distinct i.evidence_id) evidence_copies, count(distinct i.job_id) jobs
    from pipeline.reader_job_items i join pipeline.reader_jobs j on j.id = i.job_id cross join w where i.recorded_at >= w.since group by 1, 2, 3, 4),
-- 2. what the database proved instead
db_proof as (select k.kind, count(*) page_proofs, count(distinct k.evidence_id) evidence_copies, count(distinct k.job_id) jobs
               from pipeline.d74_proof_checkpoints k cross join w where k.proved_at >= w.since group by 1),
-- 3. readings the container could not judge
not_portable as (
  select x.field, left(x.why, 120) why, count(*) row_count from (
    select c.field, c.why, c.created_at from pipeline.d74_proved_candidates c where not c.portable
    union all select r.field, r.why, r.created_at from pipeline.d74_proved_rows r where not r.portable) x cross join w
   where x.created_at >= w.since group by 1, 2),
-- 4. container against database, on each reader build
cmp as (
  select field, reader_build, job_id, equal, d74_reason, candidate_reason from pipeline.d74_proof_equivalence
  union all select field, reader_build, job_id, equal, d74_reason, candidate_reason from pipeline.d74_proof_equivalence_rows),
parity as (select field, reader_build, count(distinct job_id) jobs, count(*) row_count, count(*) filter (where not equal) different from cmp group by 1, 2),
differences as (select field, reader_build, d74_reason, candidate_reason, count(*) row_count from cmp where not equal group by 1, 2, 3, 4),
-- 5. the parked rows (fees and English), split by what changed since the container proved them
keys(field, rule_field, rule_key) as (
  select 'fees', 'fees', k from unnest(array['allowed_periods', 'basis_patterns', 'aud_markers', 'foreign_currency_codes', 'year_sources', 'year_disclaimer_patterns', 'amount_forms', 'period_patterns']) k
  union all select 'english', 'english', k from unnest(array['year_sources', 'tests', 'band_detail', 'quote_len', 'overall_range', 'exclude_patterns', 'non_academic_patterns', 'overall_patterns', 'minimum_patterns',
    'sources', 'ielts_band_group_patterns', 'band_list_connectors', 'ielts_label_skip_patterns', 'ielts_block_end_names', 'score_lead_patterns', 'score_lead_owner_patterns']) k
  union all select f, 'all', 'domestic_view_patterns' from unnest(array['fees', 'english']) f),
changes as materialized (
  select r.field, r.rule_key, r.provider_id, max(greatest(r.created_at, coalesce(r.retired_at, r.created_at))) at from pipeline.reader_rules r group by 1, 2, 3
  union all select r.field, r.rule_key, null::uuid, max(greatest(r.created_at, coalesce(r.retired_at, r.created_at))) from pipeline.reader_rules_country r group by 1, 2),
calendar as materialized (
  select d.provider_id, max(greatest(d.decided_at, coalesce(d.withdrawn_at, d.decided_at))) at from pipeline.calendar_qualify_decisions d
   where d.verdict = 'approved' and d.edition_year is not null group by 1),
ctx as materialized (
  select s.provider_id, case when jsonb_typeof(v.mapping -> 'year_context') = 'array' then v.mapping -> 'year_context' else '[]'::jsonb end yc
    from pipeline.mapping_module_state s join pipeline.uni_adapter_mapping_versions v on (v.provider_id, v.version) = (s.provider_id, s.active_version) where s.module = 'fees'),
grp as materialized (
  select k.reason, k.field, k.provider_id, c.stored_by_job job_id, c.reader_build, c.rules_sha, min(c.created_at) created_at, count(*) n
    from pipeline.bulk_admit_skipped k join pipeline.d74_proved_candidates c on c.id = k.candidate_id where k.offered_at is null group by 1, 2, 3, 4, 5, 6),
cause as (
  select g.*, g.reader_build is not distinct from (select b from build) on_current_build,
    exists (select from changes h join keys q on (q.rule_field, q.rule_key) = (h.field, h.rule_key) and q.field = g.field where h.at > g.created_at and (h.provider_id is null or h.provider_id = g.provider_id)) own_rule,
    exists (select from changes h where h.at > g.created_at and (h.provider_id is null or h.provider_id = g.provider_id)) any_rule,
    exists (select from calendar d where d.provider_id = g.provider_id and d.at > g.created_at) calendar_change,
    coalesce((select jsonb_typeof(m.year_context -> g.provider_id::text) = 'array' and (m.year_context -> g.provider_id::text) is distinct from coalesce(ctx.yc, '[]'::jsonb)
                from pipeline.reader_job_manifests m left join ctx on ctx.provider_id = g.provider_id where m.job_id = g.job_id), false) context_differs
    from grp g),
parked as (
  select reason, field, on_current_build,
    case when context_differs then '1 job and gate take the year context from different mappings'
         when own_rule then '2 a rule this field reads changed'
         when calendar_change then '3 only a calendar decision changed'
         when any_rule then '4 only another field''s rule changed'
         else '5 none of these' end cause,
    sum(n) row_count, count(distinct provider_id) universities, count(distinct job_id) jobs
    from cause group by 1, 2, 3, 4)
select jsonb_pretty(jsonb_build_object('run_at', now(), 'window_hours', 24, 'confirmed_build', (select b from build), 'settings', (select v from setting),
  'container_receipts', (select jsonb_agg(to_jsonb(r) order by r.route, r.items desc) from receipts r),
  'database_proofs', (select jsonb_agg(to_jsonb(r) order by r.kind) from db_proof r),
  'container_could_not_judge', (select jsonb_agg(to_jsonb(r) order by r.row_count desc) from not_portable r),
  'parity_by_build', (select jsonb_agg(to_jsonb(r) order by r.field, r.reader_build) from parity r),
  'differences', (select jsonb_agg(to_jsonb(r) order by r.row_count desc) from differences r),
  'parked_rows', (select jsonb_agg(to_jsonb(r) order by r.reason, r.field, r.cause) from parked r))) d82_receipts;
