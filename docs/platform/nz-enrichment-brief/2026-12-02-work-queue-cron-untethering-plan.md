# StudySearch — lane work queues, job control and script untethering
Version 1.0 — 2 December 2026
Instruction reference: PC-20261202-WORK-QUEUE-CRON-UNTETHERING
Status: actionable design and read-only investigation; implementation and activation are not claimed.
Existing scope: F-OPS.10–12 / s768 and existing domain subtasks; this is an evidence/decision note, not another runtime queue or task register.
Author: SS-Programme-Control / ChatGPT (Codex); model and effort not exposed.

## Decision

Extend the existing work-control model and native domain queues. Build a private logical queue projection and close demonstrated claim/entrypoint gaps. Keep existing cron rows as thin triggers. Do not create another broker, task register, dispatcher, host timer, development schedule or cron job.

The active cron ceiling is a count of enabled definitions, not an allowance to launch that many concurrent workers. Runtime execution and data ingestion must continue independently of GitHub CI; software/interface changes remain versioned and governed.

## Grounding and material corrections

The supplied 04:41 AEDT snapshot remains a dated baseline. Selected live reads on 2 Dec 2026 at approximately 06:00–06:05 AEDT established:

| Evidence | Observed | Implication |
|---|---|---|
| cron.job | 137 active / 226 stored; 0 active unregistered; 0 active retiring | 3 slots remain, but none is needed or authorised by this plan. Registration kind is `job`, not `cron`. |
| Planner | 38 running automatic plans, no queued plans at the sampled time; `plans.auto_open_max=40` | The earlier 40/40 figure has changed. A slot currently means a queued/running automatic plan, not a worker process. |
| Shared work state | pipeline.work_items exists: 8,908 rows; 2,696 raw eligible; 232 of those have human-review/authority/ambiguity/identity/manual-lock failure classes or a review reference | Raw eligible is not executable. Reconcile the current native record and current gate; historical failure classes alone also do not prove a continuing hold. |
| Manual locks | 7,588 | Preserve the actual entity/field locks at selection and immediately before canonical writes. |
| Layer 4 | 1,980 pending | Preserve genuine human authority; do not turn pending items into automatic admissions. |
| AER readiness cache, 06:00:22 AEDT | 1,146 pending: 159 judgement_ready; 987 technical_blocked | Do not call all 1,146 human-ready. Repair technical cases in their existing route. judgement_ready is not approval. |
| Provider-description cache, 05:59:06 AEDT | 0 queued / 3,675 held | Audit source, identity, unchanged evidence, policy and budget reasons before declaring this lane idle. |
| Fee reader native queue | 6,439 done / 16 failed; no queued or leased rows | Source supply/eligibility and recovery are the next questions; extra reader invocations cannot create evidence. Page counts differ from extracted fee-row counts. |
| Embedding jobs | 1,100 failed at the sampled time | Inspect errors and accounting; do not retry them all unchanged. |
| Existing generic Run Now | public.admin_job_run_now_v1 checks signed-in identity/rank and delegates to security.job_run_now_v1 | Its ordinary bounded runner currently accepts intake-dates-apply; destination jobs have a separate branch. Other job names are refused. A generic trigger for every job does not exist. |

Provider-description held examples from native reads: 1,277 institutional-identity failures, 893 no About/Overview link, 472 insufficient verified facts, 195 unchanged failed evidence, 140 home-page fetch_failed, 55 copied passages, and 16 AI-reservation refusals. These are read rows, not distinct providers or newly executable items. Timer-due rows include admitted and held records; a due timestamp is not a retry authorisation.

Selected completed cron runs in the preceding hour:

| Job | Completed / failed | p95 seconds | Maximum seconds |
|---|---:|---:|---:|
| Course-description machine | 23 / 0 | 69.97 | 90.82 |
| Fee reader | 60 / 0 | 29.90 | 90.71 |
| Provider-description reader | 12 / 0 | 82.33 | 90.80 |
| Rollup scheduler | 59 / 0 | 55.86 | 90.80 |
| Admission runner B | 60 / 0 | 37.50 | 48.41 |

No 57014/statement-timeout match occurred in that selected completed-run sample. One instantaneous activity sample showed five active pg_cron backends and no blockers; this does not exclude intermittent waits. A near-90-second maximum does not establish CPU consumption, a deliberate soft limit, or useful worker output. Correlate stage and worker results.

Live infrastructure settings: cron.max_running_jobs=32, max_connections=120, cron.timezone=GMT. These are separate from the 140 active-definition ceiling and are not tuning targets. Browser/API roles have 3s/8s statement limits; backend execution has its own envelope. The prompt's 120s job limit must be verified for the actual execution path before capacity tuning. rollup.tick_budget_seconds is 60; planner auto budget is 75 seconds.

## 1. Queue probe queries and classification matrix

Run a focused cache/metadata pass first. Use the native queries only for stale, missing or contradictory lane readings, and page source records in cohorts of up to 15. Do not run the whole probe pack every minute or create a polling schedule.

Every probe below uses an independent READ ONLY transaction, a 100ms lock timeout and a 500ms–2s statement timeout. On timeout: ROLLBACK if the client keeps the transaction open; record UNKNOWN/PROBE_TIMEOUT, then use an existing reading or a narrower indexed/page query. Do not report zero, loop unchanged, or increase production timeouts to make an investigation pass. For connectors returning only the last result set, run one numbered block per call.

Cached readings retain measured_at/error and must display freshness. The native task queue, existing eligibility predicates and canonical writer guards are authoritative at claim time. Never execute queue_watch.pending_sql/retry_sql or registry call_sql from an unreviewed string; inspect definitions and use allowlisted handlers.

Classification precedence:
1. Determine the exact current native entity, field, source/version, scope and latest status. Keep all blockers as separate reason codes.
2. Canonical manual lock, protected policy, human pause, identity/ownership conflict or absent writer authority: held, human_review or quarantined as appropriate. A human-review row's current readiness distinguishes technical_blocked from judgement_ready.
3. Valid claim/lease: in_flight; future retry or rate/budget hold: retry_wait/resource_blocked. Do not force these into source_blocked.
4. Missing link, robots/403/unavailable official source: source_blocked, with exact cause. Verified no-value and terminal rejection are separate terminal outcomes.
5. Shadow/held work stays shadow/held unless its existing recovery predicate now passes. Unknown mapping or guard: unclassified and non-executable.
6. Ready requires native freshness/eligibility, usable exact-scope evidence, no conflicting owner/lease/manual lock, current qualified route, resource/budget capacity, and authorised writer. A consumer refresh also requires current consumer/publication eligibility.
7. A stale historical failure class can be reconciled by current proof; never erase it or assume it still blocks. No canonical changes occur in a probe.

| Lane | Native probes and grain | Ready/recovery proof | Keep held / human / source-blocked |
|---|---|---|---|
| AER | P04–05; entry_matrix_sources/runs; existing course_entry_eligible_v1 for course-level candidates | Verified stored evidence, exact country/qualification/course scope, current mapper and admission route | Split 987 technical_blocked from 159 judgement_ready; preserve country restrictions and locks. Matrix probes do not replace course-entry queues. |
| ELR | P04/P06; provider_fact_sources kind english_policy | Stored evidence and exact international test/score/band applicability through existing ELR reader | 577 read / 218 failed / 2 found among 797 sources; 25 pending human items; failed/source found is not automatically ready. |
| Course descriptions | P04/P07; field_enrich_items field description | Reusable paid answer or approved current-source recovery, course identity and existing machine rule | Native skipped/reason separates held_first_admission, held checks and other cases; 148 pending review. Count item rows and distinct courses separately. |
| Fees | P04/P08; fee sources, fee_reader_queue | Queue page/hash not already completed; exact international year/currency/basis/course scope | 229 pending review; domestic, not_yearly, no_course and value conflicts are not blanket requeue candidates. Do not infer annual fees. |
| Intakes | P09; latest course_intake_dates plus existing event lineage | Exact course/intake/campus/audience/edition evidence and approved Rule B route | Preserve IQ-00313, D11, month-only precision, stale calendars and course applicability; event counts are not unique intake rows. |
| Provider descriptions | P04/P10/P25; provider_description_reads | New approved identity/source evidence, authorised existing recovery or due transient retry; native open-row uniqueness | No-link/robots/403, identity conflicts, unchanged evidence, policy holds and 48 human reviews remain distinct; 771 no-website providers in supplied baseline need acquisition/verified registry basis, not fictitious About pages. |
| Scholarships | P11; scholarship_coverage_items and scholarship_ai_queue | Exact award/edition/benefit/nationality/course-scope and authorised lifecycle/publication path | Cases/tasks/awards have different grains. Preserve withdrawn, expired, domestic-only and international_unresolved outcomes; 676 unpublished is not an automatic publishing backlog. |
| Search / embeddings | P12–13; search.course_documents, course_embeddings, embedding_jobs | Current approved projection and profile-specific input hash; idempotent refresh, authorised model/cost guard | Supplied 1,690 missing documents have no published courses: do not change publication to improve coverage. Keep 8,378 stale documents distinct from failed embedding jobs. Resolve IQ-00676 accounting before bulk paid retries. |
| Discovery, destination and support | P02/P15; existing source queues; Layer 1 Register for destination data | Existing queue eligibility and registered Layer 1 source/edition route | No side-loader, new country/source authority or implicit restart of a protected source. |

### Read-only SQL pack

```sql
-- P01 — Cron registration and ceiling
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT count(*) FILTER (WHERE j.active) AS active_cron,
       count(*) FILTER (WHERE j.active AND r.name IS NULL) AS unregistered,
       count(*) FILTER (WHERE j.active AND r.status IN ('retiring','retired')) AS active_retiring
FROM cron.job j
LEFT JOIN pipeline.component_register r ON r.kind='job' AND r.name=j.jobname;
COMMIT;

-- P02 — All lane snapshots, raw reasons and freshness
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT lane,stage_key,n,measured_at,took_ms,error,reasons
FROM pipeline.lane_funnel_readings
WHERE lane IN ('aer','eng','cdesc','fee','int','pdesc','sch','disc')
ORDER BY lane,stage_key;
COMMIT;

-- P03 — Shared work state; candidate eligibility is not admission authority
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT lane,work_kind,stage,failure_class,count(*) AS items,
       count(*) FILTER (WHERE next_eligible_at>now()) AS retry_later,
       count(*) FILTER (WHERE lease_until>now()) AS live_leases,
       count(*) FILTER (WHERE review_ref IS NOT NULL) AS review_references
FROM pipeline.work_items
GROUP BY lane,work_kind,stage,failure_class
ORDER BY lane,work_kind,stage,failure_class;
COMMIT;

-- P04 — Layer 4: exact review status and technical readiness
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT field_code,readiness,count(*) AS items
FROM pipeline.layer4_item_readiness
WHERE item_status='pending'
GROUP BY field_code,readiness
ORDER BY field_code,readiness;
COMMIT;

-- P05 — AER source and matrix-reader states
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT 'source' AS stage,status AS raw_state,
       coalesce(http_status::text,error,'') AS reason,count(*) AS items
FROM pipeline.entry_matrix_sources
GROUP BY status,coalesce(http_status::text,error,'')
UNION ALL
SELECT 'matrix_reader',state,coalesce(error,''),count(*)
FROM pipeline.entry_matrix_runs
GROUP BY state,coalesce(error,'');
COMMIT;

-- P06 — ELR sources
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT status,http_status,count(*) AS items,
       count(*) FILTER (WHERE evidence_id IS NOT NULL AND content_hash IS NOT NULL) AS stored
FROM pipeline.provider_fact_sources
WHERE kind='english_policy'
GROUP BY status,http_status ORDER BY status,http_status;
COMMIT;

-- P07 — Course-description native work
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT state,reason,count(*) AS item_rows,count(DISTINCT course_id) AS courses
FROM pipeline.field_enrich_items
WHERE field='description'
GROUP BY state,reason ORDER BY item_rows DESC;
COMMIT;

-- P08 — Fees: source versus reader queue
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT 'sources' AS stage,status AS raw_state,count(*) AS items
FROM pipeline.provider_fact_sources WHERE kind='fee_schedule' GROUP BY status
UNION ALL
SELECT 'reader_pages',state,count(*) FROM pipeline.fee_reader_queue GROUP BY state;
COMMIT;

-- P09 — Intake latest state; keep edition and applicability holds
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT outcome,failure_class,reason,next_action,count(*) AS intake_rows,
       min(next_revisit_at) FILTER (WHERE next_revisit_at>now()) AS next_revisit
FROM pipeline.course_intake_dates
GROUP BY outcome,failure_class,reason,next_action ORDER BY intake_rows DESC;
COMMIT;

-- P10 — Provider descriptions: audit held work despite zero queued
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT state,rule,reason,count(*) AS read_rows,
       count(*) FILTER (WHERE next_try_at<=now()
         AND (leased_until IS NULL OR leased_until<now())) AS timer_due_only,
       count(*) FILTER (WHERE evidence_id IS NOT NULL AND content_hash IS NOT NULL) AS stored,
       min(next_try_at) AS next_try
FROM pipeline.provider_description_reads
GROUP BY state,rule,reason ORDER BY read_rows DESC;
COMMIT;

-- P11 — Scholarships: cases versus reader tasks
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT 'coverage_cases' AS stage,state AS raw_state,count(*) AS items
FROM pipeline.scholarship_coverage_items WHERE present GROUP BY state
UNION ALL
SELECT 'ai_tasks',state,count(*) FROM pipeline.scholarship_ai_queue GROUP BY state;
COMMIT;

-- P12 — Search gaps: preserve publication status
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT c.publication_status,count(*) AS active_courses_without_document
FROM catalogue.courses c LEFT JOIN search.course_documents d ON d.course_id=c.id
WHERE c.lifecycle_status='active' AND d.course_id IS NULL
GROUP BY c.publication_status;
COMMIT;

-- P13 — Embedding outcomes; no automatic retry of all failed jobs
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT status,error_text,count(*) AS jobs,min(created_at) AS oldest
FROM search.embedding_jobs GROUP BY status,error_text ORDER BY jobs DESC;
COMMIT;

-- P14 — Planner occupancy, using its actual definition of a slot
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT mode,state,count(*) AS plans,min(created_at) AS oldest,max(updated_at) AS latest_update
FROM pipeline.enrich_plan_runs WHERE state IN ('queued','running') GROUP BY mode,state;
COMMIT;

-- P15 — Registered queue watchdog freshness (no dynamic SQL execution)
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT q.key,q.label,q.jobnames,s.state,s.pending,s.exhausted,s.last_progress,
       s.checked_at,s.error
FROM pipeline.queue_watch q LEFT JOIN pipeline.queue_watch_state s USING(key)
WHERE q.enabled ORDER BY q.sort,q.key;
COMMIT;

-- P16 — Effective dispatcher state, not a retired cron row
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT * FROM security.job_effective_state_v1(now()-interval '1 hour',now()-interval '15 minutes');
COMMIT;

-- P17 — Actual execution and lock waits (do not expose raw queries)
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT a.pid,a.application_name,a.backend_type,a.state,a.wait_event_type,a.wait_event,
       clock_timestamp()-a.query_start AS elapsed,pg_blocking_pids(a.pid) AS blockers
FROM pg_stat_activity a
WHERE a.datname=current_database() AND a.pid<>pg_backend_pid()
  AND a.state<>'idle'
ORDER BY a.query_start LIMIT 25;
COMMIT;

-- P18 — Runtime headroom and timeout evidence
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT j.jobname,count(*) AS ended,
       count(*) FILTER (WHERE r.status='failed') AS failed,
       round((percentile_cont(0.95) WITHIN GROUP
         (ORDER BY extract(epoch FROM r.end_time-r.start_time)))::numeric,2) AS p95_s,
       round(max(extract(epoch FROM r.end_time-r.start_time))::numeric,2) AS max_s,
       count(*) FILTER (WHERE r.return_message ~ '(57014|statement timeout|canceling statement)') AS timeouts
FROM cron.job j JOIN cron.job_run_details r USING(jobid)
WHERE r.start_time>=now()-interval '1 hour' AND r.end_time IS NOT NULL
GROUP BY j.jobname ORDER BY max_s DESC LIMIT 25;
COMMIT;

-- P19 — Worker outcomes underneath successful cron ticks
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT mode,lane_outcome,hold_reason,gate_code,
       count(*) AS runs,sum(items) AS attempted,sum(ok) AS ok,sum(failed) AS failed,
       max(run_at) AS latest
FROM pipeline.mode_outcome_ledger WHERE run_at>=now()-interval '1 hour'
GROUP BY mode,lane_outcome,hold_reason,gate_code
ORDER BY failed DESC NULLS LAST,runs DESC LIMIT 50;
COMMIT;

-- P20 — Raw worker landing shape; landed is JSON, not an integer
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT id,run_at,mode,ms,failed,landed,hold_reason,detail
FROM pipeline.mode_outcome_ledger ORDER BY id DESC LIMIT 15;
COMMIT;

-- P21 — Actual cron concurrency, separately from the 140-definition ceiling
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT name,setting,unit FROM pg_settings
WHERE name IN ('cron.max_running_jobs','cron.use_background_workers','cron.log_run','cron.timezone','max_connections');
COMMIT;

-- P22 — Approved control ranges, no settings mutation
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT toolset_key,key,value,min_value,max_value,updated_at
FROM pipeline.platform_toolset_settings
WHERE toolset_key='pipeline' AND key IN (
 'plans.auto_open_max','plans.auto_per_run','plans.auto_time_budget_seconds','plans.retry_after_hours',
 'wc.on','wc.ai_recovery_on','fees.pages_per_run','fees.concurrency','wc.fee_live_leases_max',
 'rollup.tick_budget_seconds','rollup.tick_finish_by_seconds','rollup.scheduler_on',
 'coverage_lane.on','admission_runner.on','quiet_hours.enabled','pipeline.quiet_hours.enabled')
ORDER BY key;
COMMIT;

-- P23 — AI actual spend, Melbourne day; excludes outstanding reservations
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT lane,service_code,model,sum(cost_usd) AS actual_usd,sum(calls) AS calls
FROM pipeline.ai_spend_ledger
WHERE at >= (date_trunc('day',now() AT TIME ZONE 'Australia/Melbourne') AT TIME ZONE 'Australia/Melbourne')
GROUP BY lane,service_code,model ORDER BY actual_usd DESC;
COMMIT;

-- P24 — Cumulative SQL runtime leaders; compare two snapshots for a window
BEGIN READ ONLY;
SET LOCAL statement_timeout='2s';
SET LOCAL lock_timeout='100ms';
SELECT queryid,calls,total_exec_time,mean_exec_time,rows
FROM extensions.pg_stat_statements
WHERE dbid=(SELECT oid FROM pg_database WHERE datname=current_database())
ORDER BY total_exec_time DESC LIMIT 10;
COMMIT;

-- P25 — Bounded provider-description recovery sample (timer due is not permission)
BEGIN READ ONLY;
SET LOCAL statement_timeout='500ms';
SET LOCAL lock_timeout='100ms';
SELECT id,provider_id,state,rule,reason,evidence_id,content_hash,review_item_id,next_try_at
FROM pipeline.provider_description_reads
WHERE state='held'
ORDER BY next_try_at,id LIMIT 15;
COMMIT;
```

Additional precise inspection when a decision depends on it:
- `SELECT * FROM security.course_entry_eligible_v1() LIMIT 15;` (STABLE, course AER candidates).
- `SELECT * FROM security.course_link_search_eligible_v1() LIMIT 15;` (STABLE, link-search candidates).
- Read current routine signatures/definitions/md5 through pg_proc before any RPC invocation. STABLE metadata alone is not proof that an unfamiliar call has no external effects.
- For planner retries inspect the terminal plan's exact step/ref/restart metadata and existing retry policy. The supplied 18 unresolved searches/two terminal plans and approximately 06:05 retry time are not a standing instruction to reopen plans. Validate source/account refusal, next eligibility, evidence/strategy version and absence of a successor.
- Inspect cron.job_run_details running/starting rows against job_pid in pg_stat_activity; a log row alone may be stale. Use pg_blocking_pids/pg_locks and native leases to establish the actual holder. Never cancel a backend from log age alone.
- P19/P20 expose worker failures hidden beneath successful cron calls. landed is JSONB: inspect typed domain fields, never compare the object to numeric 0 or count missing values as zero.
- P24 is cumulative elapsed execution time, not 24-hour CPU. Capture stats_reset and two bounded snapshots with matching database/user/queryid/toplevel before taking deltas; do not reset production statistics for this investigation.
- P23 is reported actual ledger spend only. Add reconciled outstanding reservations and account floors through existing budget handlers; IQ-00676 means summed ledger rows are not independent proof of correct nested-call accounting.

## 2. Unified queue schema and claim/lease rules

### Reuse, then extend

Existing: pipeline.work_items, native lane queues, queue_watch, field_execution_registry, admission_rules, rollup_targets, manual_locks, work_recovery_policies, mode_outcome_ledger, admin_jobs and on_demand_requests.

Proposed, NOT deployed: a private `security.work_queue_v1` logical projection/parameterised read RPC over those objects. Reuse the existing Admin Data Delivery and queue controls. Prefer a view/read RPC with indexes on owning tables and keyset pagination. If a summary needs caching, refresh it through the existing registered rollup path; a cached/materialised reading never grants claims.

The current shared unique key is (lane, entity, work_kind). Preserve its textual entity encoding and derive typed identity from verified native joins. Do not blindly cast entity to UUID. Add columns to existing work state only for demonstrated missing guarantees; do not create a duplicate queue table.

| Contract field | Type / mapping |
|---|---|
| queue_item_key | Native queue identity plus domain/work_kind; stable across priority or retry changes |
| lane, domain, work_kind | Runtime execution lane, semantic field/domain and action; do not confuse shared ai_extraction with its domain owner |
| entity_type, entity_id, provider_id | Native typed IDs; preserve course/intake/campus/edition/audience grain |
| source_id, evidence_id, evidence_version | Exact source and stored hash; NULL explicitly means missing/unknown, not valid evidence |
| owner_chat, writer_entrypoint | Current assignment/claim scope and registered writer; a client-supplied string is not authorisation |
| priority_score | Derived comparable score from existing priorities, severity, consumer impact and bounded aging |
| eligibility_state, raw_state, reason_codes | Computed current eligibility plus original state/reasons; unknown fails closed |
| retry_after | Existing next_eligible_at / next_try_at / next_revisit_at as applicable |
| lock_status, lock_refs | Existing manual/entity-field locks, active owner and native lease |
| lease_until, lease_generation | Existing lease time; add fencing generation/token only where the native route lacks an equivalent |
| request_id, run_id, estimated_cost, actual_cost | Existing scoped request, worker run and reservation/ledger references |
| observed_at, source_updated_at | Explain cache freshness and stale classification |

Priority/retry/lease/eligibility are mutable attributes, not unique-key columns. Idempotency uses domain + exact entity/field/scope/edition + action + source hash + worker contract version. The competing-writer resource key excludes lane and alternative source ID: two sources or chats must not concurrently change the same canonical field/edition.

Priority order: P0 wrong-data/feedback and integrity recovery; authorised consumer-visible settlement; qualified stored-evidence/deterministic recovery and paid-answer replay; proven missing supply; new acquisition. Apply existing provider/field round-robin fairness, bounded aging and lane shares. A high score never overrides a lock, protected decision or budget. Keep review quotas category-scoped.

| Owner boundary | Scope to preserve |
|---|---|
| S1-API-Frontend-Delivery | API/frontend and approved consumer/search contracts. Existing portal-search-embed registry owner is S2-Build; reconcile the named current assignment before changing ownership. |
| S2-Data-Destination-Continuous | Registered Layer 1 destination acquisition/edition route; no side loads or published-edition overwrite. |
| S1-RM-Design | Claimed AU AER source acquisition, Steps 1–2, within current named cohorts. |
| S1-AER-Claude | Claimed AU AER Steps 3–5 under current authority; no duplicate acquisition/claim. |
| S2-AER | Shared mapper/normaliser/admission engineering ownership; no competing function writer. |
| S3-AER-ChatGPT | Claimed NZ/CA work, scoped source/data routes and CA restrictions. |
| S3-Backend-Pipeline | Owned backend queue adapters/runtime recovery and current explicitly assigned domain partitions; this plan does not transfer every domain to it. |
| S1-Build | Sole shared runner/settings/migration/release integration owner. Domain agents prepare isolated changes; production release/controlled mutations remain serial. |

Description/fee/intake/ELR/scholarship rows must retain the exact current domain writer and provider/field partition from existing assignments. If ownership is missing/conflicting, surface owner_unresolved and continue other work; do not invent an owner from this table.

### Claim and lease contract

1. Both scheduled and explicit one-shot callers use the same approved native enqueue/claim/worker/settlement path.
2. Reuse security.work_claim_v1/work_fair_pick_v1/work_item_report_v1 and native queue claims. work_fair_pick is VOLATILE and can record review_full: it is not a read-only probe.
3. Select candidates with current eligibility and locked rows skipped. Claim under a short atomic transaction using the native unique key and row locks; use a common canonical resource guard across lanes. PostgreSQL FOR UPDATE SKIP LOCKED is for mutating worker claims, never the READ ONLY probe pack.
4. Current work_item_report serialises the work row and refuses a live claim. It has no returned fencing token; the work key also contains lane. Do not claim it already guarantees cross-lane exclusion or stale-worker fencing.
5. Where the native handler lacks fencing, extend existing claim/report state with a monotonic generation/token and authorised owner. Heartbeat, result acceptance and acknowledgment must match ID + owner + generation + unexpired lease. Repeat checks inside the existing canonical writer, not only in a caller.
6. Commit the claim before external HTTP/AI; do not hold a database transaction during vendor calls. Persist the paid answer/evidence durably before settlement/acknowledgment. Recover/replay it after a crash instead of paying again.
7. Use at-least-once delivery with idempotent recording/admission. Acknowledge after durable outcome. A stale lease becoming due does not release a manual lock or pending review. Current work_item_eligible even allows done/no-existing items: native freshness/idempotency is essential.
8. Expiry recovers only uncompleted work and rejects late stale-worker writes. Renew within bounded authorised execution; do not endlessly heartbeat a stalled task. Use existing error recovery and escalation.
9. Transient 429/timeout: bounded exponential backoff with jitter, honour Retry-After and account/host concurrency; use the existing policy/ranges. A timeout with uncertain vendor outcome is reconciled before another call. robots, 403, identity, domestic/withdrawn and unchanged hard failures need a legitimate new evidence/route/policy trigger, not blind retry.
10. Budget/account refusals do not consume extraction attempts. Reservations are atomic across concurrent callers. For this mandate, effective allowance is the minimum of the supplied US$10 ceiling and all applicable current financial, request, route and account limits, less reconciled actual spend and in-flight reservations. No increase is authorised by this document. Firecrawl must preserve current balance/reserve and authorised purpose/domain scopes.
11. Resolve IQ-00676 so nested embedding calls retain parent request/run linkage and each actual vendor call is counted once. Unknown accounting fails closed for additional paid work; eligible deterministic/stored work continues.
12. Private projection/RPC permissions must preserve current roles. Use security_invoker semantics for a view where suitable, with explicit privilege review. No direct anon/authenticated writes and no permissive SECURITY DEFINER shortcut.

## 3. Safe job control and untethering runbook

### Existing invocation paths

These examples are mutating operator actions, NOT probes and NOT executed in this engagement. Use the actual authorised S1 service/operator path with current capacity/ownership checks.

```sql
-- Existing dispatcher ticks: top-level CALL, dedicated backend connection.
-- They contain COMMIT and must NOT be wrapped in BEGIN/ROLLBACK or invoked from a function.
CALL security.rollup_tick_v1();
CALL security.coverage_lane_tick_v1('a');
CALL security.admission_rule_tick_v1('a');

-- Existing planner: advance one real open plan after its native preflight.
SELECT security.enrich_plan_tick_v1(p_run => '<existing-open-plan-uuid>'::uuid);

-- Existing signed-in, rank-checked bounded intake path:
SELECT public.admin_job_run_now_v1(
  'intake-dates-apply',
  'Approved scoped intake verification using existing evidence',
  jsonb_build_object(
    'cohort_id','<existing-cohort-uuid>',
    'idempotency_key','<stable-request-and-cohort-key>'
  )
);
```

Dispatcher a/b/c are existing scheduler shards, not domain names. Never invent a manual shard to bypass the lock. A tick selects due registered work; it does not force a not-due target or restrict itself to a single provider. Prefer the normal next minute tick when healthy and already scheduled. A manual tick is justified only by a current executable backlog and a verified need, with no equivalent in-flight invocation.

Verified dedicated Admin signatures include public.admin_provider_description_fill_v1(uuid[]), admin_provider_description_run_v1(text,jsonb), admin_course_read_now(uuid,text), admin_aer_read_now(jsonb), admin_intake_run_now_v1(uuid) and admin_layer1_policy_run_v1(uuid,text). Read their current action contract, scope/role checks and actual UI mapping before supplying payloads. Existence of a signature does not prove every action is implemented.

For vendor on-demand work use security.on_demand_open_v1 through its existing authorised handler: reason, exact scope, estimate/reservation, expiry and actual credit remaining before work; close with on_demand_close_v1 after in-flight work reconciles. Do not create an on-demand request as a workaround for scheduled limits or new spend authority. Respect this mandate's hard ceiling even where a historical on-demand policy exempts scheduled shares.

### Execution checklist

1. Verify active cron <=140, unregistered=0, no active retiring replacement; compare current register call_md5 with the registered routine/contract. Verify effective state and all protected pause/country/policy decisions.
2. Probe native ready work and selected scope. Review exact retry eligibility; at 38/40 planner occupancy do not raise the cap or duplicate existing plans. A terminal plan may still have live child jobs; do not reopen by setting state.
3. Check real active processes/locks/native leases, worker slots, account reserves and total reservations. cron.max_running_jobs=32 does not imply it is safe to fill 32 concurrent heavy jobs. Launch no extra invocation when the relevant existing run/lease is active.
4. Fire one supported existing scoped action or let its next tick pick it up. Do not use cron.schedule, create host timers, reactivate folded legacy cron rows, or EXECUTE arbitrary cron.command/call_sql text.
5. Verify request -> claim -> worker outcome -> stored evidence/answer -> admission -> publication -> Website/Zoho result by row lineage. Record no-work/refusal/held accurately. A successful scheduler tick with no admissions is not delivery.
6. Reconcile actual cost/reservations and close the request. Record outcome/next retry in existing ledgers, F-domain acceptance and M3; do not create a second tracker.

### Headroom protection

Use T=min(actual DB execution limit, worker/request deadline, dispatcher finish envelope). Reserve measured settlement/acknowledgment/network time. Stop claiming before the soft deadline. Estimate another chunk by its measured p95 plus the existing margin; if it will not fit, checkpoint and leave it due.

- Fees: live fees.pages_per_run=40, fees.concurrency=4 and wc.fee_live_leases_max=6. With a genuine queue, an initial audited 40 -> 8 page trial is a concrete reduction inside current ranges, followed by per-stage/per-hour yield measurement. Keep concurrency and six-lease ceiling unchanged initially. With zero queued, investigate supply first.
- Provider descriptions: p95 82.33s is sustained pressure. Split source validation, answer recording and settlement into resumable native stages; ensure checks/record RPCs fit the 8s API envelope. Preserve durable answer storage and current admission rules.
- Course descriptions: split prompt supersession, held recheck, subset recovery, settlement and consumer recheck by existing cursor/cohort. Each part must be bounded; exception when others does not catch query_canceled.
- Rollups: preserve current D10/s1290 p95+margin, conservative small-sample fallback and protected priorities. Chunk the slow target; do not indiscriminately reduce protected cost/readiness work or inflate global timeout/cadence. A single long first target still needs its own bound.
- Eliminate lock waits with short claims and native try-lock/skip-locked semantics. Do not hold locks over HTTP. Existing dispatcher procedures use session advisory locks across commits; error paths and pooled connections need explicit finally/disconnect cleanup. Never forcibly clear a lock without verifying its actual holder and authority.
- Tune one shared parameter at a time through audited Settings with exact old/new/reason. Compare all affected lanes for two meaningful unattended cycles and actual retained throughput. Revert the specific change if timeouts, orphaned claims, starvation, Portal latency or net delivery worsen.

24x7 means no time-of-day suspension. A record's retry_after, host rate limit or protected hold does not stop independent records or free authorised work.

### Diagnose script coupling before moving it

Run bounded repository searches for cron.job/cron.command, job IDs, cron.schedule/alter_job, crontab, schedule triggers, local cursor files and direct canonical DML in scripts, workflows and worker entrypoints. Inspect registered existing host/CI schedules only; create none. Map each executable script to its handler, claim key, settings, idempotency, evidence, run/cost ledger, timeout and rollback.

Some scripts legitimately read cron logs for diagnostics. For example scripts/aer-validation-renew.mjs appeared in code search reading AER cron history; that fact alone is not proof it executes cron commands. No blanket claim that all scripts are coupled is made by this investigation.

Actual coupling hazards are:
- treating the job row/job ID/schedule string as execution logic or durable progress;
- replaying stored cron.command from a script without the same claim/limits;
- independent host and DB schedules invoking the same unfenced operation;
- local-only cursors, secrets or retry budgets;
- returning success on dispatch without checking worker/landing/cost outcomes.

### Rollout: existing scope, one release owner

1. S1-Build reconciles the current F-OPS.10–12/s768 implementation, current v1.1 operations spec/mockup and open claims. Adopt this note as a refinement of existing Ops design; no new roadmap/register. Confirm current lane ownership for each touched function.
2. Capture exact deployed definitions/md5, current main/live/open migration claims, settings, native state samples, registry mapping and rollback definitions. Do not allocate a migration number from the dated prompt. Update the visual mockup/version in canonical Admin UI/Drive/repo locations before implementation sign-off where the UI or architecture changes; log its existing board reference.
3. Implement the private queue projection and smallest native adapter/claim gaps. Extend existing work_items only where fencing/source/run lineage is missing. Each lane exposes ready, blocked, held, human and unknown with reasons/freshness in existing Data Delivery/Operations.
4. Move any real script-owned execution into the existing versioned worker/RPC handler. Thin script CLI wrappers submit an explicit scoped one-shot request and print its run ID/status. They do not read cron to decide business behaviour, loop forever or own a second schedule.
5. Bind existing cron/dispatcher targets to those same allowlisted handlers. Keep existing cadence unless an audited in-range change is justified. If replacing a standalone trigger, atomically turn off the previous trigger as the replacement takes over; never have two canonical writers. Register byte-for-byte target/handler metadata and mark the superseded executable retiring; diagnostic scripts may remain.
6. Prove positive/negative and concurrent fixtures: scheduled+manual collision, cross-lane same field, stale lease completion, manual lock, human hold, source/403, no-queue/held recovery, uncertain vendor response, paid-answer replay, nested embedding accounting and planner full/due retry. Run migrations/pure DB operations in rolled-back rehearsal. Do not invoke COMMIT-containing dispatchers or vendor HTTP in a rollback rehearsal: external effects cannot be undone.
7. Independent exact-head QA, relevant governance/contract specs, migration preflight, one full zero-red/zero-skipped CI run at final release boundary, production md5 guards and sole S1 release. Current Immediate Live Activation rule forbids an unrequested 24-hour shadow soak for a qualified fix. Any explicitly required scoped shadow qualification must be reconciled with that later rule, not invented as delay.
8. After authorised deploy, run the smallest eligible real cohort through the shared path, then verify two unattended result-bearing cycles across affected lanes. Record canonical retained gain, publication/consumer result, holds, latency, costs and exact resume cursor. No extra cron, agent schedule or GitHub job is needed for ongoing data batches.

### Rollback / forward recovery

1. Stop only the changed handler/target from taking new claims through its existing audited control; leave independent lanes and protected monitoring running. Preserve request and in-flight ownership.
2. Reconcile in-flight vendor calls/results and generation tokens. Let safe bounded work settle or use authorised cancellation; never release a still-running holder solely because a lease aged.
3. Restore the captured handler definition/registered call hash and exact old settings through S1's governed inverse migration/control. Keep additive columns, source evidence, run history and admitted data. No drops or blanket delete/withdrawal.
4. If a trigger was replaced, switch replacement off before restoring the original registered trigger, only if its previous authority remains valid. Update component status/mapping and preserve <=140/zero unregistered. An unrelated retiring job is never resumed.
5. Requeue only unacknowledged eligible native items, keeping paid-answer references, original idempotency key and current locks/review holds. Late results must fail fencing.
6. Re-run cron/registration/lock/G3 parity and the affected canonical/consumer sample. Confirm two natural recovery cycles and record failure/remedy in existing integration_issues/ops knowledge and the original F-subtask.

Acceptance: no duplicate canonical writes or paid calls for the same request/version; every pending item has a truthful current classification/owner/reason/next trigger; no expired claims are silently orphaned; zero unregistered/extra schedules; manual locks and protected review/lifecycle/consumer decisions unchanged; two unattended result-bearing cycles with attributable spend and consumer proof. Valid terminal no-evidence outcomes are recorded separately from delivery.

## Ordered continuation

1. SS-Programme-Control supplies this note and the existing Ops scope to S1-Build; it does not start additional chats/schedules.
2. S3-Backend-Pipeline produces the bounded native-adapter/ownership/fencing gap evidence for its already owned objects; domain owners contribute exact-source positive/negative cases without engineering collisions.
3. S1-API-Frontend-Delivery reconciles current search/embedding contract ownership and IQ-00676 with S1-Build. S2-Data-Destination-Continuous keeps the registered Layer 1 route.
4. S1-Build implements only demonstrated gaps, integrates once and verifies natural delivery; independent QA checks exact-head and live acceptance.

Copy-ready S1-Build assignment (manual routing only; no message sent):

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: ChatGPT (Codex) / Not exposed / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Current approved configuration
RECOMMENDED EFFORT: High
ASSIGNMENT: Reconcile the current M3 assignment, Agent Operating Model, Master Plan section 3b and existing F-OPS.10–12/s768. Use this note's live deltas and reuse work_items/native queues. Confirm domain ownership, private queue projection, current-source eligibility and cross-lane/fencing guarantees. Replace only demonstrated cron/script coupling with the same registered idempotent entrypoint for scheduled and scoped one-shot work. Preserve 24x7, <=140 active cron, zero unregistered jobs, no new schedules, 7588 manual locks and protected human/country/publication/G3 decisions. No generic cron.command replay; dispatcher CALLs contain COMMIT. Reconcile IQ-00676 before bulk paid embedding retries. Complete versioned mockup/spec preflight, rolled-back DB-only rehearsal, independent exact-head QA and one governed release for demonstrated gaps. Verify two unattended cycles, canonical and consumer gains and attributable spend. Update existing authoritative records and M3; continue independent eligible work.
Roadmap engagement: RM0. Planning engagement ENG-PC-20261202-WORKQUEUE-PLAN is recorded for this user request; do not count the same interaction again. A separate human implementation request gets its own Development entry.
RETURN RESPONSE TO: SS-Programme-Control
```

## References

- [Agent Operating Model, v1.28](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md), production baseline sections 2/5, permanent 24x7, DR-19, single controller and shared-runner rules. Read at SHA 806ebed7baa786db798a49f69fc4e3a5fa97741a.
- [Existing Ops design, s768](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md), sections 1–5; designed does not mean deployed.
- [Pilot CLAUDE.md](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md), dispatcher governance, Immediate Live Activation and migration preflight.
- [SS-Programme-Control M3](https://docs.google.com/document/d/1DajI2D_OImZ_45Eijcp27DLvYnL4-NCOz4LaEYW4XAk), current 05:05 outcome and existing protected holds.
- [PostgreSQL 17 SELECT](https://www.postgresql.org/docs/17/sql-select.html), locking/SKIP LOCKED semantics.
- [Supabase Cron](https://supabase.com/docs/guides/cron), schedule/run distinction; vendor concurrency guidance is not permission to raise project ceilings.

No production DDL/DML, job firing, budget change, vendor call or schedule creation was performed. Read-only production queries and documentation recording only.
