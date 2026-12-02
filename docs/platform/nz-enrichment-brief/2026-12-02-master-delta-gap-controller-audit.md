# Master Delta & Gap Controller — backend architectural audit outcome

**Instruction:** PC-20261202-MASTER-DELTA-GAP-AUDIT. **Date:** 2 December 2026 AEDT. **Role:** SS-Programme-Control. Backend only.

The proposed direction is viable after the five specified risk contracts are enforced. The [complete engineering addendum](../globaled-pim/MASTER-DELTA-GAP-CONTROLLER-DESIGN.md) defines schema, event/freshness mechanics, Controller/planner/dispatcher handshake, four priority tiers, country token/spend/concurrency limits, finite onboarding handover, capability and quarantine state machines, fenced lease recovery, field-lock transaction ordering and incremental v7 refresh. It preserves parent RFC-0001/s1530 and its original shared-checkout draft.

## Audit findings

1. The live due selector ranks before LIMIT and the fairness picker aggregates a whole lane. Ledger indexes alone are insufficient; the shared selection path must be bounded too. Point lookup is O(log N); K outputs require O(log N+K), with candidate examination separately capped.
2. Current claim/report lacks the required generation fence; logical expiry is not proof of physical stop or refundable spend. The 10 ms reaper is a bounded database slice, not a 100 Hz schedule or real-time recovery guarantee.
3. A plain manual-lock UPSERT and an earlier writer pre-check do not close a concurrent lock race. Lock mutations and admission need the same transaction mutex; capability revocation also shares canonical commit ordering. Existing unscoped locks protect all editions; unrelated unlocked attributes stay writable.
4. Country quotas require shared atomic allocation across cohorts/lanes; max spend alone does not provide probe service. Finite registry watermark, P3 service credits and independent uncertain-cost state prevent endless bursts and idle workers awaiting billing.
5. CHANGES_UNAVAILABLE is not proved unchanged evidence. Actual30-day availability obligations, monitor check reconciliation and missing-source discovery remain distinct. v7 heads use Supabase transaction/fence semantics; Edge KV is not assumed to provide CAS.

## Evidence and status

- Read-only production: PG17.6; head20261211002000 at08:08:59;36 running automatic plans against configured 40 at08:12:45. Exact function signatures/md5s and existing/new object distinctions are in the addendum. These observations are not a benchmark or proof of a corruption incident.
- Reserved backend contract: **s1533 / 20261211007000**, after parent s1530/20261211003000 and S1 Portal s1531/20261211004000 (Pilot #1859, Admin #1518). The collision was caught before publication; the Portal claim is preserved. Proposed spec only; no executable migration/test implementation.
- Canonical updates in this change: Master Plan claim/section6.10, AOM v1.30, Execution Register, current-state/router links, parent RFC and architecture index; one RM0 human Review engagement 15min minimum (timestamp at logging, excludes agent/tool/wait time).
- Independent architecture QA: accepted for publication as a design package; all identified design blockers corrected. Git whitespace/reference/fence checks and the 25-case checklist passed documentation validation. The25 runtime cases were not executed; no timing or live acceptance claimed. Generated TEST-REGISTER remains untouched.
- No production DB mutation, migration application, deployment, worker/monitor/job start, new permission or paid acquisition. US$0 incremental paid work; no canonical/consumer gain claimed.

## Plane mapping and continuation

The user confirmed existing **SSCF** (the prompt's SSCPA was a naming ambiguity). Use SSCF-9 as primary, with existing SSCF-1 producer access, SSCF-2 G3 hold and SSCF-10 evidence fixtures. At access preflight the available browser required sign-in. The payload is ready; a ticket update is complete only after actual authenticated write/read-back. Preserve existing owners/states and create no duplicate architecture register.

S1-Build retains sole engineering integration/release. Consume the same existing F-OPS/RFC scope, reconcile exact live/main/open claims, implement the coupled contracts, qualify all 25 cases and protected central guards on the final head, perform the governed serial release and prove two unattended result-bearing cycles. A passing design review is not activation authority for country admission, paid monitoring or producer credentials.

References: [Master Plan](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#610-master-delta--gap-governor--backend-only-contract-2-dec-2026), [Operating Model](../AGENT-OPERATING-MODEL.md), [Execution Register](../STUDYSEARCH-EXECUTION-REGISTER.md), [parent RFC](../globaled-pim/RFC-0001-v7-gdam-onboarding-burst.md).

## Targeted research and live verification — 2 December 2026

**Instruction:** PC-20261202-BACKEND-RESEARCH-VERIFICATION. Observations11:09–11:15 AEDT (00:09–00:15 UTC), with final publication preflight recorded separately. Sources are primary PostgreSQL17, upstream pg_cron, Supabase and AWS engineering documentation. This is a read-only baseline and research addendum, not an integrated implementation acceptance run. [Evidence JSON](2026-12-02-master-delta-gap-controller-evidence.json) preserves queries, plans, signatures, counters and observation times.

### Integration and reservation gate

Admin main `937554c277da19af42680718d5868950f307a695`; Pilot main `67bbd33b8bbd8b074c37decfd6087ba8c5561458`; live PostgreSQL17.6 head `20261211004000`. Admin #1519 remained open at its prior design head. `pipeline.entity_completeness`, `pipeline.country_lane_capability` and every `security.work_queue_v1` overload were absent. The common claim/report/reaper/manual-lock signatures and md5s still match the earlier audit. No generation or claim ID is returned/enforced by that shared path; no heartbeat routine was found in the inspected security/pipeline namespaces. This is evidence of a contract gap, not a newly observed stale canonical overwrite.

Main now assigns **s1532 / 20261211005000 to IQ-00676** and records held D9 migration **20261211006000**. The unmerged backend s1532 claim is withdrawn. This same PR now proposes **s1533 / 20261211007000**, pending sole S1-Build integration and a fresh collision check. Do not steal the IQ fix's number or release a migration against a documentation reservation. Generated TEST-REGISTER and another session's shared checkout are preserved.

### Actual selector plans

Vetted pure SELECT paths used `BEGIN READ ONLY`, per-query3s statement/100 ms lock limits and `EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON)`. No claim, fair picker, report, dispatcher, worker, manual-lock mutation or vendor request was executed. One sample per query; separate calls/cache/load conditions mean the differences cannot be attributed entirely to wrapper overhead. Planning and execution are server-side measurements, not network timings or p95/p99.

| Query | Returned / visited | Planning ms | Execution ms | Observation |
|---|---:|---:|---:|---|
| Actual `work_items_due_v1('course_link_search','search',15)` |15 returned |0.093 |46.867 |Function Scan,1268 shared hit blocks; does not expose inner plan |
| Exact SELECT body of that live routine |15 returned,231 candidates ranked |2.386 |5.347 |Unique lane/entity/kind index; WindowAgg plus two sorts;233 index-node hit blocks |
| Retry/deferred-only index-compatible diagnostic |0 returned |1.517 |1.331 |Uses work_items_due_idx; empty result is not a populated-path performance pass |
| Expired-active SELECT without row locks or mutation |0 returned |5.502 |0.166 |Uses lane-leading active index plus sort; empty active set does not qualify10 ms recovery |

The observed actual selector fails the requested <2 ms sample target. It did **not** perform a sequential or LEFT JOIN scan in this sample, but it ranked every candidate in the chosen lane before LIMIT. The due partial index covers retry_wait/deferred; the actual query also includes eligible and wraps the due column in COALESCE. “Index Scan” therefore does not establish bounded O(log N+K) selection. The database held8,908 work rows; this is not a production-scale ledger benchmark. No actual completeness query exists yet to explain. Preserve the target as **unmet/unqualified**, not a pass inferred from an empty diagnostic.

### Worker leases, locks and timeout boundaries

The current report API serialises a row but accepts success/release/failure without an expected claim generation. Claim uses fair_pick then report and returns entity/provider/field/category/position. Reaper loops up to configured500 report calls with SKIP LOCKED; no new10 ms set-based contract is deployed. Manual_lock_set is a plain UPSERT with no common entity/field mutex. Current authoritative lock count is **7,588**. A count or unchanged setter checksum does not verify locked-write rejection or simultaneous unlocked-field admission.

Cron executes as postgres: configured default statement_timeout120s, lock_timeout0, idle-in-transaction timeout0, with no matching postgres role/database timeout override found. Authenticated has8s, anon3s, authenticator8s statement and lock limits. Platform-health declares60s and queue-watch120s in function configuration; those declarations are not proof that a previously started top-level statement was retroactively retimed. Shared queue routines set search_path but no individual timeout. No live role override, cancellation or lock-contention injection was performed.

Required worker contract is specified in design13.1: short claim transaction, separate bounded heartbeat requests, current generation on every side effect, no revival after expiry, wall-clock check after resource locking, durable checkpoint/answer before settlement and independent physical-running/cost obligations. Test a paused event loop and a stale answer after reclaim; heartbeat delivery alone never proves authority.

### Cron runtime, silence, capacity and retention

At the snapshot **134/226 schedules were active**, within the existing140 ceiling. `cron.launch_active_jobs`, run logging and statement logging were on; timezone GMT. pg_cron1.6.4 uses libpq connections, not background-worker execution. Limits:32 running jobs,120 database connections,3 superuser-reserved connections,6 max_worker_processes. Twenty-four client backends were observed at another snapshot; this is not a peak-capacity or pool-saturation test. No runtime setting was changed.

| Job | Runs / failures in24h | Maximum logged elapsed | Average logged elapsed |
|---|---:|---:|---:|
|417 rollup-scheduler |1440 /1 timeout |164.982s |33.194s |
|373 layer4-interventions |48 /1 timeout |120.053s |85.770s |
|105 scholarship-course-attribute |96 /0 |167.821s |6.963s |
|171 website-sync-check |1440 /0 |117.989s |20.509s |
|124 admin-jobs |1440 /0 |117.761s |3.637s |

These are cron start/end intervals, not CPU execution profiles. Two jobs had one statement-timeout failure each in the24h window. Similar long successful intervals across several jobs require their exact nested-stage/wait traces before attributing a CPU bottleneck. Current frequent active schedules checked had recent starts. Four weekly/monthly schedules had no24h row, which is expected from cadence alone and was not reported as failure. Jobs49/159 were inactive at the snapshot but had1773 successful24h run rows each and recent starts; preserve existing pause/dispatcher controls rather than reactivate them on that evidence.

Nested shared exclusion is present: coverage_lane_tick and rollup_tick call pg_try_advisory_lock, even though cron commands do not contain it directly. Their procedures COMMIT between chunks, so changing these to transaction locks without redesign would break exclusion. Session locks survive rollback and require balanced release or connection termination. No leaked-lock incident was established.

Existing platform health computes active-job staleness at3× interval+2min; it scans retained run history and cannot discover a deleted/inactive job solely from that active set. Queue watch has expected names and progress state but does not generally establish missing-job and monitor-self-liveness coverage;13 inactive registered job references were observed, no missing names in that bounded sample. Those are mapping/pause facts, not13 new outages. Extend the existing registry/health path with exact expected occurrence, last start/worker heartbeat/progress, pause reason, dispatcher mapping and monitor freshness. No new cron is needed.

Run history:152,520 exact rows;45,885 in24h;1,906 in1h;73,965,568 allocated bytes; oldest28 Nov16:47:10 UTC. Only runid is indexed. Existing housekeeping-daily job206 is active at16:47 UTC; its bounded path uses retention.job_log_keep_days=3. The manual retention catalogue still says7 days, and the old manually requested job_log run is stopped (8 Oct), but that is not the active automatic purger. Reconcile the displayed7day rule and preserve per-job last-run summaries before pruning. A daily3day sweep naturally retains slightly more than3 days immediately before the next sweep. No purge or index was run.

### US$10 and crash-safe external replay

Verified `budgets.ai_daily_ceiling_usd=10`, OpenRouter enforcement=stop; combined paid daily cap25; container daily10/monthly100. The11:15 UTC-day snapshot showed0 recorded AI spend and0 reserved provider-description reads. At11:15 AEDT this UTC day was only15 minutes old; it is not an all-day Melbourne or lifetime spend total. No paid request was made by this audit.

The existing provider-description reserve RPC locks its budget and read row, checks outstanding scoped reservations and refuses an uncertain previous reservation. However, global ai_use_refusal uses recorded spend and the embedding selector checks recorded ai_invocations before leasing work; neither inspected path atomically reserves a shared platform-wide worst-case total across all lanes. The common guard uses UTC while embedding selection uses Melbourne day boundaries. Therefore **the configured US$10 limit is confirmed; global concurrent actual+reserved hard enforcement is not certified**. No actual budget overspend was established.

Design13.4 defines pre-call atomic reservation, stable external request identity, separate attempt/fence identity, durable answer reuse, independent uncertain outcomes and exactly-once local settlement. Verify vendor idempotency/status lookup per actual endpoint; without it, crash after remote acceptance cannot be safely solved by blind replay. Retry only eligible transient failures, with bounded full jitter, Retry-After and one retry owner. Existing work_backoff_minutes_v1 is deterministic exponential backoff capped720 minutes, with no jitter in that helper. No SDK retry policy was changed.

### IQ-00676 exact read-back

The issue remains triaged/P1, verification_outcome regressed, remediation_status engineering_open. The live pure counter returned0 for `{"batches":1,"recorded":2,"failed":0}`,0 when explicit items0 accompanies recorded2, and2 for `{"candidates":{"items":2}}`. Thus the nested-candidates case works while the embedding recorded-only envelope still fails in this live version. Do not treat those envelope contracts as interchangeable or sum both and double-count.

Examples: mode ledger502033 at2 Dec10:30 AEDT records detail.recorded4 and cost0.000007 but items0/outcome idle/hold nothing due;502005 at10:10 records1 but items0/idle. Persisted search.course_embeddings had34,471 rows,251 written in the preceding6h, latest10:30:15 AEDT. The24h created embedding-job sample contained5,596 done, no failed bucket. These are real persisted embedding outcomes, not new canonical course admissions or proof that ledger reporting is fixed.

Main's IQ s1532 correction is **in release**, not observed deployed at head11004000. After that migration is live, verify the pure envelope fixtures, corrected history, fresh unattended positive and no-work cycles, source/result IDs and costs. Old compressed idle rows cannot be called separate calls without reconstructible evidence. Do not bulk replay paid embeddings to repair telemetry. Preserve IQ-00676 until the existing controller verifies the real outcome.

### C01–C25 execution disposition

**0/25 cases executed against an integrated Master Delta Controller build.** All remain NOT_RUN_NO_INTEGRATED_BUILD; the observations below are baseline findings or prerequisites, not case passes. Claim/lock/race tests require the coupled deployed build or its isolated authorised rehearsal, owned by S1-Build. Read-only evidence cannot manufacture those effects safely.

| Case | Available observation / missing proof |
|---|---|
|C01|Actual selector timings above; new ledger absent, no2×/10× benchmark or percentile qualification |
|C02|8,908 legacy rows; no populated ready-ledger refusal-scale test |
|C03|No new freshness-expiry path to exercise |
|C04|No integrated revision CAS; no concurrent event injected |
|C05|No event/backfill/profile fan-out race exercised |
|C06|Shared claim API has no resource generation fence; no cross-lane claim race run |
|C07|Planner cap40 confirmed; no39→41 concurrent creator test |
|C08|No country allocator/flood/steady-state concurrency test |
|C09|No integrated token refill/dedup/high-water race test |
|C10|US$10 setting and scoped0 reservation snapshot confirmed; global parallel reservation hard cap unproved |
|C11|No capability revoke-between-fetch-and-commit test |
|C12|Capability table absent; no country/profile/authority matrix exercised |
|C13|Expired SELECT was empty; no actual reaper, row lock, DDL contention or cancellation test |
|C14|No generation on current report path; no stale worker mutation injected |
|C15|No physical-unknown-running permit test |
|C16|No crash after paid acceptance/answer test; no paid calls made |
|C17|7,588 locks counted; setter lacks shared mutex; no locked/unlocked concurrent write fixture run |
|C18|No all/alias/cross-edition/coupled-value write fixture run |
|C19|No actual30day source probe initiated |
|C20|No monitor skip/cost/late-callback fault injected |
|C21|No source/redirect/no-URL routing runtime fixture run |
|C22|No finite burst with infinite-delta arrival exercise |
|C23|No physical-stop-with-uncertain-billing exercise |
|C24|No out-of-order refresh/withdrawal/crash test |
|C25|Absent new RPC confirmed; no integrated fail-closed/legacy-lane negative exercise |

### Ordered implementation and acceptance handover

S1-Build keeps the existing release ownership and F-OPS/RFC scope. First integrate the corrected backend claim (s1533/11007000) without stealing IQ s1532 or D9's timestamp. Finish and read back the existing IQ telemetry correction; keep consumer/G3 and producer restrictions. Implement one coherent shared selector/fence/heartbeat/manual-lock/budget transaction contract, preserving COMMIT-bearing dispatcher invocation and existing recovery/health paths. Qualify all25 exact cases on the actual final head, with the worker's role/timeouts, populated plan evidence and crash/concurrency tests; then release serially and collect two unattended result-bearing cycles. No new queue, scheduler, automatic activation or paid retries are authorised by this research. The absence of an integrated build remains an explicit acceptance dependency, not a request for another policy decision.

### Primary research references

- [PostgreSQL17 SELECT / SKIP LOCKED](https://www.postgresql.org/docs/17/sql-select.html), [explicit/advisory locking](https://www.postgresql.org/docs/17/explicit-locking.html), [wall-clock versus transaction time](https://www.postgresql.org/docs/17/functions-datetime.html).
- [Partial-index implication](https://www.postgresql.org/docs/17/indexes-partial.html), [immutable CREATE INDEX predicates](https://www.postgresql.org/docs/17/sql-createindex.html), [generic/custom prepared plans](https://www.postgresql.org/docs/17/sql-prepare.html), [EXPLAIN](https://www.postgresql.org/docs/17/using-explain.html), [timeout boundaries](https://www.postgresql.org/docs/17/runtime-config-client.html).
- [Upstream pg_cron README](https://github.com/citusdata/pg_cron): same-job serialisation, libpq/background-worker modes, capacity and manual history retention. Installed version1.6.4 verified independently in pg_extension; no claim that current upstream is the exact installed source.
- [Supabase background tasks](https://supabase.com/docs/guides/functions/background-tasks), [changelog](https://supabase.com/changelog.md): background work remains subject to host limits; no relevant SDK implementation change was introduced here.
- [AWS idempotent APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/), [timeouts/retries](https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter/), [full jitter](https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/). The StudySearch state-machine and budget requirements above are engineering inferences from these semantics plus the observed live contracts.

**Research QA receipt:** independent backend reviewer found no blocking inaccuracies in section 13 or the renumbered Claims header and approved publication as a research design addendum. This does not establish runtime acceptance, global reservation enforcement or performance qualification.
