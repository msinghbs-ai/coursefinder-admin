# StudySearch v7.4.3 — Simplified Architecture and delivery plan

PC-V74-PARALLEL-01 • Programme Control • 15–20 December 2026 • Australia/Melbourne  
[Copy a role brief](./V74-ROLE-BRIEFS.md) · [Live mailbox](../../../../v7.2/coord-s1/mailbox/README.md) · [Provider board](./Provider-board.csv)

**Outcome.** A valid first-party value goes from an active registration to the correct course, survives the next validation and appears correctly to students. One bad record cannot stall the batch. Use the existing implementation and established PostgreSQL fields. This plan assigns outcomes and review work. Existing authorisations govern every edit and release.

## Current delivery · PC-V743-AU53-01

[Reader and gate maintenance](../../../README.md) governs interpretation, eligibility, rollback and MAINT-01–08 in addition to T01–20 and GATE-01–06. Use the two current briefs above. Prior staffing, dates and named branches below are historical. No new teams or rebooking. The active design takes precedence.

## Original implementation baseline · v7.4.1

The Platform Admin adopted **v7.4.1 — Simplified Architecture** on 15 December 2026. Keep the v7.4 release target, current paths, assignment ID, nine capabilities, migration sequence, teams and deadlines. This is a design revision. Live versions, deployed code and database state are tracked separately. Read the current design first for handovers. No rebrief or branch restart is required.

### Four processing layers

| Responsibility | Reuse and boundary | Handoff |
|---|---|---|
| Management and configuration | UniControl schedules eligible registrations and enforces pause, capacity and cost limits. UniScout and UniFinder share one university configuration workflow. | Pass course identity, target fields, audience, campus, year, applicable sources and the active mapping for each module. Testing a draft never activates it. |
| Acquisition and evidence | UniScout checks for an applicable stored copy. Where permitted, use the existing direct route, then targeted Firecrawl only if necessary and authorised. Do not bypass audience, robots, host, privacy or spend rules. | Persist the source once with identity, variant, capture time and content hash. Share central calendars, schedules and policies across applicable courses without assuming every course offers every period. |
| Container processing | UniRead executes the existing shared reader inside the container. Extract, refine, resolve scoped resources, normalise and prepare evidence-backed candidates. UniAdmit uses the existing signed callback and ready queue. | Submit bounded results through the existing claim-checked route. A reader proposes values. It has no direct catalogue write authority. An invalid item gets a reason and cannot stop its siblings. |
| PostgreSQL and delivery | UniAdmit checks eligibility. UniGovern checks identity, proof, precedence and protection. UniWrite applies the field through its existing writer with a receipt. UniValidate checks retention. UniPublish projects to search, Website and Zoho. | Observe both consumers and recover failed publication from the committed revision. No second ingestion for a publication failure. |

UniTrace spans all four and owns the diagnostic view. The four boundaries are a way to organise existing code. They require no new service or directory. Keep the existing business names Layer 1 registers and Layer 4 human review. Use pgvector for retrieval where already appropriate. A similarity score cannot establish an official value.

### University configuration and operator experience

Prefer one provider context across existing screens. Operators need sources and approved domains, direct and Firecrawl policy, international view, refresh conditions, costs and pause state, per-field readers, calendars, fee schedules, entry rules, sample preview, admission outcomes and history. Show the source quote beside the normalised value, year, scope, expected destination and first failed check. Distinguish tested, active and rolled-back versions. Make stale or unavailable data explicit. Use current controls and enforce permissions on the server. A missing control is a scoped gap to evaluate, never implicit approval for a new screen or setting.

### Twelve rules for every change

1. Use existing configuration for university and country differences.
2. Find and reuse the owning function before creating one.
3. The established database types, constraints and field meanings govern the contract.
4. Keep one implementation of each conversion across edge and container callers.
5. Run extraction and computational processing in the existing container where supported.
6. Prepare typed, evidence-backed values before admission. Hold missing context without guessing.
7. PostgreSQL owns integrity, concurrency, atomic changes and receipts.
8. Isolate a bad record and allow healthy siblings to progress.
9. Skip unchanged work when evidence, active rules, scope and prior result remain valid. A failed attempt is not success.
10. Trace the operator control to the service and back to the rendered result.
11. Trace every decision to source, mapping, build, receipt where applicable and retained outcome.
12. Add a repeatable regression case for each corrected defect, including a healthy control.

**Change control.** Fixes inside these boundaries continue under current approval. Before proposing an exception, show a reproducible failure, why configuration and the current owner cannot solve it, the smallest compatible change, affected callers, tests, rollback and approval owner. COORD records the decision in the same thread. Defer optional expansion to after Sunday. No broad refactor, speculative framework, duplicate queue, alternate writer, new cron or automatic data migration. Do not split files to meet a line quota. The earlier 24–35 touched files and 930–1,880 changed production lines were rough planning estimates only. Use the actual diff and caller impact for review.

### First integration proof

Take one international annual fee and one course term with an applicable university calendar through the actual path. Test the valid input, an ambiguous or malformed sibling, unchanged replay, a changed active mapping and a failed replacement. Verify exactly one retained change per eligible value, no credit for a replay, no loss to a protected row and correct values on both consumers. Use T05, T07 and T09–T14 below. Publish the first broken boundary and its owner. Reuse the same fixtures for all nine capabilities.

### Parallel work on existing branches

Keep the five engineering assignments separate. S1-Build alone owns the generic year rule and proof mirror in `ondemand.ts` and `d74-proof.ts` for #2266 under Programme Control #2589. Reader prepares the remaining typed candidate and calendar cases outside those files until explicit handover. Links, Acquisition and DataOps can code and test their existing draft scopes concurrently. No new Pilot permission follows from the revision. After the integration head changes, rebase only the affected branches and repeat the checks that protect their boundaries. COORD schedules integration in migration order. Independent QA reviews the exact candidate SHA.

Use established chats first. QA prioritises the current UniAdmit release and R2/R5. DataOps reviews validation and coverage UI. S2-Reader reviews English evidence. Feedback Closure groups UI and scholarship defects by stable ID for routing. This is triage only where there is no specialist. Do not open duplicate engineering lanes.

## Delivery clock

| Window, Melbourne | Work and dependency | Evidence at exit |
|---|---|---|
| Tue 15, now–20:00 | COORD reconcile live claims, PR heads, active owners and missing access. Reader owner resolve Admin #2496 or leave one precise blocker. QA review #2266 before any merge. | One owner per file, SQL function signature, migration number, UI route and provider/field. Unstaffed work visible. |
| Tue 20:00–Wed 07:00 | Night 1. Existing builders trace one fee and one intake from source to display. Reproduce first failures using current code and schema. Continue authorised fixes and part 2b handoff due 20:30. | Shared field map, failing cases, first code increment per unblocked package. |
| Wed 16, 07:00–20:00 | Review real interfaces, resolve collisions and authorisation gaps. Group 584 open feedback items by first failure. Run the 20 cases once to establish the baseline. | 100% assigned or explicitly blocked. Quantify how many cases each fix covers. |
| Wed 20:00–Thu 07:00 | Night 2. Complete existing engine work and configuration previews, test at module boundaries and against predecessor output. | Scoped reviewable diffs, schema checks and regression results. |
| Thu 17, 07:00–18:00 | Integrate approved changes in migration order, exercise UI controls, run representative course cohorts. Freeze new features at 18:00. | One candidate revision with dependencies, rollback and outstanding risks. |
| Thu 20:00–Fri 07:00 | Night 3. Replay affected cases and compare prior and current values across both consumers. | Stable IDs for closed, held, reopened and outstanding records. |
| Fri 18, 07:00–18:00 | Feedback and use-case deadline. Reconcile all 827 IDs and run all 20 scenarios on the integrated candidate. | Target all actionable gaps verified closed. Report every remaining item, owner and reason. A failed or blocked case is unfinished. Never relabel to meet the date. |
| Fri 20:00–Sat 07:00 | Night 4. Fix release blockers only. Rehearse failure recovery, healthy sibling progress and repeated input at realistic scale on a disposable copy. | Unrelated rows unchanged, no duplicate writes, measured time and resource bounds. |
| Sat 19, 07:00–20:00 | Reconcile the 53 providers, regression results and recovery evidence. Prepare the release decision. | Candidate pinned. No unresolved correctness or protection failure accepted. |
| Sat 20:00–Sun 07:00 | Night 5. Observe authorised unattended cycles. Use recorded execution times and measure real eligible work, retry exhaustion, retention, publication and spend. | At least two consecutive productive cycles with no unexplained losses, duplicate gains or stale publication. Idle cycles cannot prove delivery. |
| Sun 20, 07:00–18:00 | Independent retest, operational handover and go/no-go. | Release only approved, passing scopes. Unresolved P0, unsafe write or publication, unproved recovery or a missing mandatory check means hold the affected release. |

Daily checkpoints at 07:00, 13:00 and 18:00 use existing mailbox runs. For the 20:00–07:00 block checkpoint work before each interruption. No duplicate timers or writers. These are targets, not promises of continuous runtime. COORD routes a missed milestone immediately and preserves unrelated progress.

## Engineering contract before editing

Use [Pilot baseline DDL](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/supabase/live-capture/baseline/schema.sql), **all applicable later migrations in order**, the caller, real callback, field proof, writer, consumer serializer and screen at the actual base SHA. Apply on an authorised disposable copy with real constraints and triggers. Compare with existing approved deployed-definition evidence. Treat missing evidence as unknown. The baseline alone cannot establish live types. Never manufacture a column or widen permissions to resolve uncertainty.

Put this compact block in the existing PR description or lane evidence. One shared record per changed boundary, referenced by both sides.

~~~text
User outcome and feedback IDs | current failure | expected result | unchanged behaviour
Base SHA and migration head | owner | readers and callers | downstream owners
UI control → request key → normaliser → RPC signature → schema.table.column → read-back key → UI
Per field: SQL type/precision | null/default | units | enum/check | FK and uniqueness | timezone | source of truth
Per operation: preconditions | role/RLS and fences | transaction | business identity | retry policy | terminal disposition
Current source and replacement | actual caller list | old-path removal or retained reason | rollback
Reproduction before → result after | healthy sibling | replay | prior row | next-cycle retention | both consumer outputs
Branch/head/CI | release approval | measured runtime | receipts | unique net gain | residual risk
~~~

**Design rules**

1. Follow a real request from the UI through the existing service route and back. Find the owning function before adding code. If existing configuration can express the case, use the configuration workflow only. An already passing function gets a test or evidence reference, no rewrite.
2. Reuse the module directory, current handler, validator, reader implementation, SQL writer and test harness. One place owns each conversion. Prefer a complete fix at the first failed transition. No second queue, alternate writer, generic wrapper without a caller, permanent fallback, copied component, shadow table or new scheduler by default. No speculative dependencies or broad refactor in a defect PR.
3. Keep old migrations immutable. For real DDL changes, prove the existing shape cannot meet the requirement, document consumers, compatibility, locks, index cost and rollback, and secure named scope first. Never loosen a constraint to make an input pass. Verify function overload, grants and search path. No destructive cleanup. Prove zero callers and follow separate retirement rules before removal.
4. Exercise UI load, empty, delayed, denied, stale, invalid, save, reload, concurrent edit and recovery states where applicable. Verify actual server-side authorisation. A draft or test cannot activate rules. Confirm activation and rollback only in allowed environments. No exposed credentials, raw pages or protected controls bypassed.
5. Compare meaningful changed rows and stable business keys, including updates, deletions where already supported, duplicates and unchanged input. Receipts and decisions are atomic with writes. A failed replacement preserves the old valid value. Trace loss is an observability defect, never evidence of data loss on its own.
6. Show why the proposed diff is the smallest complete solution. List every new persistent object, endpoint, toggle or dependency, its owner and why reuse fails. Remove dead code introduced by this change. No opportunistic formatting or overlapping edits. Rebase once on the integration head when ready. Run affected tests on changes, then required CI and independent acceptance on the final SHA.

## Field map to verify against the target revision

These are repository observations, **not a live schema certification**. [Pilot main at planning](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/c0267ba15d0729b2eb13433c994371510561968b) and candidate [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) must be distinguished.

| Boundary | Existing references | Required check |
|---|---|---|
| Identity and lifecycle | catalogue.courses.id, lifecycle_status, provider registration, pipeline.course_link_search and course_no_page | Join course and provider to the configured register. No global title match, no retired-course dispatch, no contradictory state. |
| Mapping and evidence | pipeline.mapping_module_state(provider_id, module, active_version), uni_adapter_mapping_versions, reader_job_manifests.job_id, mappings, fee_year, evidence_artifacts.content_hash | Prove module pointer, digest, job/evidence identity, audience, page variant and year. Never choose the highest tested version. Missing proof holds the affected item. |
| Reader to callback | cloudflare/reader-burst/container/server.ts → /fields-v1 → shared coverage-sweep/ondemand.ts and d74-proof.ts → ondemand-reader-callback/index.ts → public.svc_reader_job_results_v1(p_job,p_results) | Pin the request, signed result, claim and reader build. Exercise real serialization and deserialization. A fixture bypassing the callback cannot prove round-trip compatibility. |
| Fee | readFee returns number. feeChecks converts to text and checks 1–9 digits with optional 1–2 decimals. Existing inputs include period and period_quote. #2496 proposes text amount and basis. | Prove lossless amount, actual DB precision, currency, annual/total basis, year and audience through the existing proof and canonical fee writer. Show how proposed basis maps to existing period. Do not silently round, default year or create another amount column. |
| Intake | IntakeRow period, campus, date (nullable), year, kind, quote, year_basis and year_quote. Candidate SQL uses catalogue.course_intakes.course_id, intake_year and status. | Trace precise date column and constraints from current DDL. Course term plus applicable central calendar proves start. Preserve precision. Never substitute Jan 1, an application date, event, offshore campus or unrelated calendar. |
| Admission | pipeline.admit_ready_items.id, provider_id, course_id, job_id, field, reporting_year, evidence_id, state, reason and settle_detail | Distinguish fee_year, reporting_year and intake_year. Preserve retry markers across re-holds. Verify success against matching evidence, job outcome and retained row. Include eligible peers, manual locks, pause, refusal and withdrawn-evidence controls. |
| Write and publish | Existing D74 fee/intake/English writers, current Layer 4 routing, receipts, search.course_documents.course_id, website_v3_course and zoho_v3_course | Verify exact canonical field and receipt lineage, next-cycle retention and publication generation. Replaying a refresh cannot trigger a second catalogue write. |

No university constants, country literals, calendar dates or fee values in generic code. User data belongs to authorised configuration. Semantic retrieval can suggest a source but cannot establish course identity or factual correctness.

## Nine capabilities, one integration queue

| Capability | Owner and reuse boundary | Acceptance including existing UI |
|---|---|---|
| UniControl | S3-Build-Registers for scheduling and lifecycle. S1 retains s1960. Slot 5 waits for COORD release on R2, R5 sample and R8. | Register health, due date, superseded plan and locks match scheduler. Repeating a signed action cannot retire twice. |
| UniScout / UniFinder | S3-Build-Links #2264 owns state. S3-Build-Acquisition #2262 owns view selection. S2 owns provider configuration by field. | View, link and status refer to the same course. Source preview and activation are distinct. Resolve link findings L1/L2, pinned identity and variant. |
| UniRead | S2-Build-Reader after #2496 and clearance. S1 keeps dispatcher, mapping SQL and SQL proof. | Same parser for container and edge. Preview matches callback and year proof, including failed siblings. |
| UniAdmit | S1-Build #2266. Keep existing ready queue, pause and write stops. | 2,907 potential rejudgements are a test cohort. Explain exclusions and each transition in queue UI. No inactive mapping, silent disappearance or retry loop. |
| UniGovern | S1 owns existing enforcement. Build-Govern reviews lock, scope, identity and Layer 4 boundaries. | Field-level denial, role enforcement and conflicting dates produce an explainable outcome. No rule change by review. |
| UniWrite | S1 owns current writers. Build-Write reviews transaction boundaries. | Healthy sibling commits once, protected values stay unchanged, replacement failure retains the old row. Receipt lookup resolves to the real mutation. |
| UniValidate | Build-Validate reviews existing post-commit checks. S3-Release-QA is independent. | Read after commit and after a later cycle. Separate missing telemetry from actual loss. Show failed stage and recovery path. |
| UniPublish | Build-Publish checks existing s1961, projection and consumers. No second fix for the closed P0. | Show current generation, lag and failure honestly. Active controls present and retired samples absent from both consumers. |
| UniTrace | S3-Build-DataOps #2263 retains coverage UI. Build-UI reviews cross-screen behaviour only. | Reconcile two clocks, stale/unknown versus zero, drill-down by provider, course, field and outcome. No second dashboard. |

**Operating boundaries.** S1-Build is the sole deployment integrator. COORD-S1 owns the claim board and release ordering. Each builder keeps its own branch, tests and migration range. Use the existing six clearance conditions. At planning time #2266 was based on c0267ba15, the other three Pilot drafts used 9d7b9903d. Recheck main and each SHA. Existing review-only limits stand. Do not auto-label a Pilot draft. New review roles have no Pilot edit permission from this plan. Send one minimal named scope only if an uncovered defect requires code. No duplicate branch, worker, cron, live settings, bulk action, SQL, spend or capture authority.

## Twenty release cases

Report PASS, FAIL or BLOCKED with case ID, fixture, expected and actual result, head, first failed stage, owner and evidence. Historical controls must be retested for current acceptance. Use permitted stored evidence or disposable synthetic examples. No live mutations from the suite.

| ID | Scenario | Pass condition |
|---|---|---|
| T01 | Eligible registration added twice | One link-search registration, no duplicate or contradictory no-page state |
| T02 | Retirement, including Federation 085208C | No enrichment or stale projections, both consumers absent, active control present |
| T03 | Missing official link | Correct source bound once or explicit reason, no approximate cross-course binding |
| T04 | Multiple international views | Only matching provider, course, campus, audience, edition and pinned evidence used |
| T05 | Term to central calendar, ANU 082290F | Correct offered period and applicable year proven by two sources. Both starts retained |
| T06 | Curtin 018629D application/event dates | False starts excluded even if calendar dates coincide. Genuine extra term preserved |
| T07 | Macquarie 099606G fee | 2027 annual international AUD 43,300 proved and retained, both consumers match |
| T08 | Entry policy, India and Nepal | Correct qualification, scale and audience, no cross-country leakage or guessed threshold |
| T09 | Active fees v1 and intakes v2 | Each field uses its own active block. Missing pointer or evidence cannot authorise unrelated settings |
| T10 | One malformed sibling among 500 disposable inputs | All 499 otherwise valid inputs reach their expected outcomes, malformed input isolated once |
| T11 | Replay same evidence and retry after lost response | No duplicate row, side effect or new coverage credit |
| T12 | Supersession and rollback | Valid change applied once. Failed replacement preserves old value and audit lineage |
| T13 | Locked field, unrelated sibling and denied UI role | Protected values never change, eligible sibling progresses, server rejects forbidden action |
| T14 | CSU 029254F withdrawn offshore evidence | No unscoped return of withdrawn date. Valid sessions remain |
| T15 | Worker stops during processing | Lease recovered through existing route, retry bounded, no lost or double commitment |
| T16 | Timeout under representative load | No tick starvation. Pending work resumes. Compare elapsed time with actual configured limit |
| T17 | Publication unavailable and restored | One canonical receipt. Revision catches up and both consumers return correct results |
| T18 | UQ 082609K FB-11A.C19-01 | Annual fee, currency, year and basis agree on card, detail and source. Reopen on mismatch |
| T19 | No evidence, missing field and genuine absence | Distinct reason for each. No guessed date, fee or eligibility |
| T20 | Second country and configuration rollback | Same generic path with alternate register, currency and calendar. No provider branch. Rollback restores prior active digest |

## Business acceptance

19:02 Melbourne baseline for AU international 2027 across 53 providers: 11,630 courses, 4,865 complete on link + fee + intake, 2,743 one short, 2,722 complete on all seven. The last hour produced one intake receipt and zero verified newly complete courses. Prioritise each provider's one-short cases first. Isolate registration changes, refreshed values, first fills, losses and net gains using the same cohort and as-of time. Count distinct course/field/year keys, with offering identity for row-level checks. One course with several starts contributes one coverage gain. Record admitted, held, refused, pending and unknown as disjoint dispositions per input key. Reconcile totals and explain unknowns.

Feedback starting point 827 = 193 verified + 50 held + 584 open. Of those open, 576 involve data and eight are UI-only. Eight retests are statuses within the backlog. Group by stable tracking ID and shared cause. Prioritise the eight retests and five implemented cases, then entry, English, fees, intakes, scholarships and remaining gaps. Recheck 16 university retirement matches against the applied membership. No automatic closure or enrichment gain for retirement. S1-Feedback-Closure alone updates the register under its existing authority. Return counts and first failed step by category and provider. COORD compares release progress with actual admissions and losses every closed hour.

**Release report** — target and actual time, module, base and head, tests changed, migration and rollback proof, current CI, approvals, deployment SHA, observed revision, newly retained fields and courses, regressions, blocked IDs and owner. Do not claim deployment from green CI or proof from a matching pair of incorrect consumer values.
