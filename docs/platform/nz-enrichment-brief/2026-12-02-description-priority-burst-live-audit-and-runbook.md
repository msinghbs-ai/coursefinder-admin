# StudySearch — Production description priority burst
## Live audit, exact operating controls, historical execution path and S1-Build handover

**Checkpoint:** PC-20261202-DESCRIPTION-BURST-AUDIT | 2 December 2026 AEDT, live observations approximately 20:35–20:42.  
**Owner:** SS-Programme-Control (design, audit and acceptance); Platform Admin (operational decisions); S1-Build (sole engineering/integration owner).  
**Scope:** Course and provider descriptions only; assess a temporary, reversible priority window on existing Production DB before investing in Boost DB.  
**Status:** Read-only production assessment. No production job, setting, queue, lock, permission, spend, publication or canonical value changed. No paid model, Firecrawl or container request made. Documentation only.

## 1. Decision and executive findings

Do NOT use Pipeline maintenance / Pause & Drain for Migration as a description burst. It pauses every active scheduled job and refuses normal automation controls while maintenance is in effect. Its purpose is a safe schema-change drain; it stops the very task runner, evidence handling, settlement and refresh required for description delivery.

A governed, stored-evidence-first burst using existing bounded Fill controls is feasible without Boost DB engineering. It is NOT presently established that a blanket field-only automated burst can be achieved entirely via UI. The shared course AI worker and all-field standing gap queue are not description-exclusive. The live queue-watch RPC has list/report/run actions only, not the proposed pause_queue/resume_queue/release_leases actions. The live automation control supports individual cron and area controls; it does not implement the proposed pause_lane/resume_lane actions. Do not pretend the s768 design or v7.1 mockups are delivered UI controls. No new cron, parallel queue, alternative writer, or unqualified cap/policy change is needed for the initial bounded trial.

The dominant verified problems are:
1. Zero queued/AI/leased course description items and zero queued/due provider description reads at the later snapshot, despite both machine jobs being active.
2. Source identity, binding, unchanged failures and evidence quality; provider paid Firecrawl is OFF and automatic selection has a published-provider boundary.
3. The real standing course description selector timed out at the audit's six-second statement limit (SQLSTATE 57014). No retry at a higher limit was made. A long selector is not fixed merely by increasing parallel AI workers.
4. Course AI shares task-runner capacity with other fields. Provider Run Now has a separate live review-full check; 48 provider description reviews pending versus pdesc.pending_max=40, so the bounded Run Now action would meet that gate unless an earlier gate intervenes.
5. AI budget was NOT the immediate shared-gate blocker at inspection; both description routes were enabled and returned held=false. Do not increase caps simply because descriptions are missing.

**Decision requested:** approve a finite scoped priority trial, using current budgets and rules, with a stored-only pilot first. Any pause of competing ongoing production work requires Platform Admin approval and restoration plan, including explicit protection of current P0 work, GDAM, intake/fee/AER/scholarship cohorts and consumer delivery. No such operational approval is inferred by this report.

## 2. Evidence status and live baselines

Sources: production project coursefinder_Pilot (fxcwkweaxjtknorudmwp), read-only transactions with 5–8 second statement limits; live function definitions and md5; signed-in PIM Admin v2.17.0 Course Catalogue browser; repository UI code and dated design/release evidence. Other UI screens were not opened or action-tested in this session. The snapshots are not an atomic whole-platform transaction; active cron and Layer 4 counts move during normal operation. Latest observed migration head 20261212045000. Main Agent Operating Model was v1.28 at inspection; design PR #1519 remains open. The description ledger is NOT already seeded in v7.1 entity_completeness: the live table contained only the intakes domain (36,163 rows). Use the existing description selectors.

| Measure | Course | Provider |
|---|---:|---:|
| Active catalogue entities | 36,163 | 3,099 |
| Nonblank description (not proof of quality or publication) | 16,325 (45.14%) | 2,220 (71.64%) |
| Missing description | 19,838 | 879 |
| Missing where provider is published / published provider itself | 18,145 | 619 |
| Missing where provider is unpublished / unpublished provider itself | 1,693 | 260 |
| Existing page metadata with exact standing source predicate (bound/ambiguous, read, identity_basis nonnull, evidence_id nonnull) | 7,035 (6,683 under published providers + 352 under unpublished) | Not equivalent; see provider selector |
| Missing courses with linked page record / stored evidence path (published-provider cohort) | 16,458 / 12,501 | — |
| Missing courses with linked page record / stored evidence path (unpublished-provider cohort) | 782 / 585 | — |
| Missing with no prior description work item / latest provider read | 10,026 | 484 (only 224 published) |
| Current description Layer 4 pending | 166 | 48 |
| Current queued/AI/leased or due reads | 0 | 0 |

All 19,838 blank active courses themselves are unpublished in this snapshot. Do not conflate course publication_status with the provider visibility eligibility predicate; don't switch publication states to make throughput appear better. Page/evidence metadata is not proof the original object exists, the stored evidence matches current identity, or a fresh read would pass. The 6,683 source-predicate matches with published providers are an upper-bound candidate set, NOT 6,683 claimable or admissible descriptions. The production selector includes history/recheck rules, locks, hidden providers, holds, pending caps, and fair ordering. Exact full eligibility count could not be established within the six-second bound. Do not multiply a hypothetical rate by that count. Actual UI previews on a small named scope are the next bounded eligibility test.

Database size: 9,165,696,147 bytes (~9.17 GB decimal / 8.54 GiB). 137/226 active jobs at 20:35, later 136 active; 7,588 manual locks at 20:40. Latest global pending Layer 4 2,006, not the historical 1,989 snapshot; 214 pending description rows at the prior read. Frozen G3 baseline 75 functions / 48 relations is a standing contract; no fresh full G3 parity check was executed here. No runtime acceptance or new country capability is asserted.

### 2.1 Actual recent results, not scheduler wrappers

Rolling 24h ledger at approximately 20:35–20:40:
- enrich_ai: 202 successful result-bearing wrapper records, 942 items/ok, average 24,343 ms; 14 idle (nothing due). This mode covers multiple fields; a successful call or a landed course_text item is not canonical description admission. Last result-bearing 18:53:42 AEDT in the sampled ledger.
- provider_description: 3 result-bearing calls, 3 items/ok, average 20,204 ms, each recorded held; 1 idle. Last result-bearing 09:32:06 AEDT. None of those 3 wrapper readings is a successful canonical admission.
- boost_fields: 10 succeeded / 88 items, 31 idle / nothing due, 16 failed on svc_boost_fields_claim statement timeout (historical within 24h). Current boost_field_queue empty. This is not an alternative automatically qualified description writer.
- Course machine decisions: 12 admitted blank→text, 33 declined (16 identity_margin_thin, 15 evidence_moved, 2 binding_ambiguous). 12 distinct admitted courses still have the exact after_description in canonical data, all 12 stored consumer_check=matched. 12/45 = 26.7% machine decision pass rate, not an AI-call conversion rate.
- Provider machine decisions: 4 admitted blank→text, 48 declined (17 first sentence no name, 16 refused accredited, 11 refused topic, 2 excellence, 1 bursary, 1 innovative). All 4 retained exact canonical text; all 4 registry_factual tier, zero Website/Zoho publication timestamps on associated reads. Do not claim consumer verification. 4/52 = 7.7% machine decision pass rate.
- Rolling 7d blank→text machine admissions, distinct entities, not withdrawn: 227 courses, 4 providers. This is the machine-admission history, not an exhaustive audit of human changes, replacements or all source paths.
- AI ledger last 24h: course_description 419 calls / US$0.16286 (~$0.000389 per logged call); provider_description 2 calls / US$0.00216 (~$0.00108 per logged call); course_other_fields 465 / $0.11709; course_entry_requirements 56 / $0.24170; boost_fields_extract 44 / $0.00997; boost_extract 38 / $0.00324. Do not divide these cross-cohort spend figures by separate admission counts to claim cost per successful record.

### 2.2 Residual course reasons (latest work item per missing active course)

| State/reason | Courses |
|---|---:|
| No prior item | 10,026 |
| Skipped: no proven course page E16 | 3,795 |
| Insufficient verified course facts | 1,745 |
| Copied sentence (10 consecutive source words) | 1,426 |
| No allowed source had a value | 557 |
| Page belongs to another course | 311 |
| Reread marker for s822/v4 | 226 |
| Review | 166 |
| Failed: no answer recorded after 3 tries | 94 |
| Sentence count 3/4/5/6/7/8, outside range | 78 / 77 / 38 / 31 / 25 / 16 |
| Other reasons | Remaining balance; not itemised in this bounded top-15 read |

Historical item table totals: failed 5,127; filled 16,162; review 166; skipped 53,049. These are attempt/history rows, NOT unique missing courses. No active AI/leased items of any field at that snapshot. 587 description work items created in rolling day, 44 standing; standing day cap 8,000; all-path UI day room at that snapshot 7,413. No assumption the remaining room equals qualified work.

Page status for missing courses includes bound/read 6,344, ambiguous/read 691, mismatch/identity_mismatch 4,969, mismatch/page_refused 1,657, bound/fetch_failed 1,263, mismatch/no read status 518, mismatch/identity_refused 412, mismatch/refused_host 244, bound/no read status 203, mismatch/read 199, bound/needs_render 131, bound/robots_disallowed 129, mismatch/not_course_page 111, bound/blocked 101, ambiguous/fetch_failed 87. Other rows and absent bindings remain outside these top groups. Do not reclassify mismatched or blocked evidence to gain throughput. No source-check row in course_description_source_checks for the missing cohort is a missing audit row, NOT evidence of no stored source.

### 2.3 Provider reasons (latest provider read per missing active provider)

| Reason | All missing | Published missing where verified |
|---|---:|---:|
| No read | 484 | 224 |
| Page does not prove current full institutional identity | 207 | 207 |
| Another active provider holds source host | 53 | 53 |
| Proposed | 48 | 48 |
| Page does not describe institution | 23 | 23 |
| Redirected About page not approved source | 16 | 16 |
| Other | 48 | 48 |
| Total | 879 | 619 |

The 260 unpublished providers account for the difference in never-read count; exclude them from the ordinary published-provider trial. Provider read history states admitted 2,220; superseded 104; proposed 48; held 3,681; dead_letter 12; zero queued/reading and zero recorded reservations at 20:40. History states are not all unique providers. The provider_description_quality table had no matching quality row for the missing cohort; use live provider selection and read history, not the absent cache. No field lock whose name matched "desc" was returned at inspection; field-specific and all-field locks still apply, recheck on claim/admission.

## 3. Exact existing UI and server controls

Admin URL: https://coursefinder-pilot.techm.workers.dev/ . Hash routes below are from Pilot docs/UI-MAP.md and component code; the signed-in browser verified #courses and the recent task UI, not the other screens. Role checks are live definitions. No hypothetical v7.1 on-demand-field mockup control is treated as operational.

| UI path and action | Existing implementation / role | What is actually possible |
|---|---|---|
| Catalogue › Courses (#courses), select rows, **Fill or Recheck only** › Fill description | src/CourseDescriptionOnDemand.jsx; public.admin_enrich_fields preview/start → security.cdesc_on_demand_v1; view Curator rank 3+, start Pipeline Operator rank 4+; reason >=4 chars | Fill blank descriptions from proved stored course pages. Tick at most 20 courses per request; preview returns blocks, estimate, room and eligible count. Click Queue N courses. Save task ID. Recheck is for eligible existing attempts, not blanket overwrite. |
| Course detail, description block; Provider catalogue/detail › Course descriptions › Fill course descriptions | same component; one course or one provider scope; same writer | Single-provider preview can select up to remaining daily room, not necessarily just the 20 explicit IDs. Do NOT start an unbounded provider request initially. One-provider preview and cap verification first. |
| Recent Fill and Recheck description tasks | same component and admin_enrich_fields description_tasks; verify | Track state, exact outcomes, source and held reason; Verify reads consumer evidence, max 10 course readbacks per call. Browser refresh is 15s, not execution cadence. |
| Enrich fields (existing card layer2.enrich.start; use actual menu link) | src/EnrichFields.jsx; admin_enrich_fields fields/preview/start/jobs/items/retry/export; start rank 4+, reason >=4 | Choose country/university and only description. Preview estimates and excludes in-flight work. For controlled trial prefer narrower Fill UI. Avoid selecting all fields or all countries. Only use retry on terminal task's failed eligible items, not unchanged protected holds. CSV export of task results exists. |
| Provider catalogue/detail › Extract / refresh description now / Fill description | src/ProviderFillFields.jsx; admin_provider_description_fill_v1; rank 3+; one-click route no typed reason; cap 25 selected | With active provider prompt, simple Fill queues on demand and invokes worker. It is distinct from fixed Run Now and may have different allowance semantics; do not use it to evade a protected gate or cap. It excludes hand-written/current descriptions, inactive/unpublished, identity and in-flight conflicts. |
| Enrich fields › Provider descriptions › Run & Validate; also Provider Fill fields › Details | src/ProviderDescriptionRunValidate.jsx; ProviderFillFields.jsx; provider-description-run-api.js; admin_provider_description_run_v1 | Preview providers, select country/type/scope and mode Stored official evidence + approved AI (or Existing authorised acquisition + approved AI), Save previewed cohort with audit reason, Run Now, Verify publication, recover saved cohort by token/ID, inspect exclusions, evidence explanation. Preview expiry 10 min; prepare/run/verify authority rank 6 (job control_rank=6); reason >=5; effective fixed cohort cap 10. |
| Scheduled jobs › Automations (#scheduled-jobs) | src/ui-v1/AutomationsView.jsx; public.admin_automations_read / public.admin_automation_control; minimum rank 5 + job catalogue rank | Search exact job name or label; Pause, Resume, Run now once, Frequency, Batch where supported; area pause/resume exists but avoid. Retired jobs have no activation control. Requires audit reason where server/UI applicable; record explicit reason for every change and save old values. |
| Scheduled jobs › Task manager (#scheduled-jobs?tab=tasks) | pipeline.admin_jobs; runner security.admin_jobs_tick_v1 | Inspect queued/running/paused task IDs and progress. Runner consumes pause_requested at a provider boundary. Do not assume pausing a parent task stops already-dispatched AI work; inspect leases/HTTP responses and shared claimant. No bulk Task manager pause action was tested here. |
| Settings (#environment) › Settings / Pipeline settings | src/PipelineSettings.jsx, SettingsRegister.jsx; rank 6 | Human-control settings with logged reason, min/max values; do not edit technical thresholds, automatic controls or protected admission rules to raise yield. |
| Models & services › AI & OpenRouter | AiModelsServices.jsx; existing routes, AI health and prompt card; actual live ai_route_v1 | Review active model, provider prompt, route limits, account balance, daily ceiling, spend and held reason. Save provider prompt only on authorised versioned change; do not change in this trial. |
| Layer 4 › Inbox / Review; Enrich fields › Course descriptions; Coverage provider descriptions | existing review and diagnostic screens | Decide genuine human exceptions through permitted actions; review source, exact identity and quote. No bulk approval solely to drain queue, no withdrawal to force refill. |
| Platform health › Queues & yield; Scheduled jobs monitoring | public.admin_queue_watch list/report/run and queue_watch_state | Monitor idle/held/exhausted, throughput, jobs_paused, toolsets. Actual RPC list/report/run only; no proven queue/lane pause actions. |
| Pipeline maintenance › Pause & Drain for Migration | PipelineMaintenanceView.jsx, admin_pipeline_maintenance status/pause/resume; rank 6 | ALL jobs off, waits drain; resume restores jobs it paused, leaves settings unchanged. **Do not use for a description burst.** APIs continue answering stale data; no work refreshed. |

Important: live security.admin_automation_control_v1 has actions pause_area/resume_area, pause/resume, run_now, set_every, set_batch. It calls cron.alter_job on cron rows, rejects retired activation and rejects during maintenance. Existing security.job_switch_v1 can switch a folded worker_lane's enabled state internally, but the reviewed public admin_automation_control does NOT expose pause_lane/resume_lane. Never turn on retired legacy cron records to compensate. If a folded lane must be paused and no supported operator control is available, S1-Build must provide an authorised scoped containment route; otherwise leave it running. Do not edit registry/cron tables directly.

## 4. Exact process — course descriptions

### 4.1 Job chain and data path

1. Standing: job 243 field-gap-queue at minute 35 hourly invokes security.field_gap_queue_run_v1 when field_gap_queue_due_v1(). field_gap_queue_control.enabled=true. The standing task uses existing field registry (all fields), security.enrich_course_text_gaps_v1 for description and deadline; no second standing description-only queue. At most one open standing enrich_fields task. Existing selection checks current active missing field, bound/ambiguous successful read with identity_basis and evidence_id, history/recheck dates, manual locks (description/all), no active duplicates, hidden provider and first-description pending limit. It orders by priority and round-robin within provider. The full selector timed out in this assessment; s1533 completeness ledger is intakes only. Do not automatically requeue all blank courses.
2. On-demand: UI preview/start goes through admin_enrich_fields → cdesc_on_demand_v1. Explicit selected course IDs cap=20; one-university scope is bounded by remaining day allowance. Mode fill or recheck; server checks eligible source, prior work, live locks, rejected same evidence and unchanged absence, duplicate/in-flight, publication/scope and current caps. Start creates pipeline.admin_jobs(kind=enrich_fields) and field_enrich_items with durable task/item IDs and idempotency key; audit events. Exact preview state is not promise of admission.
3. Job 124 admin-jobs every minute → security.admin_jobs_tick_v1 → existing security.enrich_fields_slice_v1. The latter processes queued items and uses configured allowed source order, requests missing page only through permitted route, or assigns source=ai_stored with evidence_id/storage_path and state=ai. 6h waiting-page expiry. Existing evidence cache and prior not-stated evidence are reused. No title-only fabricated description. The runner is shared, not description-only.
4. security.enrich_ai_fire_v1() is called by enrich_fields_slice_v1, NOT a separate cron named course-description-reader. Counts due AI or expired lease, checks ai_use_allowed_v1('enrich_fields'), counts open coverage-sweep/enrich_ai HTTP requests in previous 3min via pipeline.edge_request_log/net._http_response. Dispatch loop bounded by configured concurrent calls and v_sent*10 < v_due. Nonce submit to coverage-sweep mode enrich_ai, limit 5, concurrency 12. svc_enrich_ai_next claims using SKIP LOCKED, leases 4min, attempts max 3; selects shared eligible fields from active jobs, excludes disabled/refused routes, not automatically a description-only selector. Multi-field expansion disabled. Keep admin-jobs running.
5. Worker code supabase/functions/coverage-sweep/course-text.ts, current route cdesc-source-grounded-v4. Stored page → lean preprocessing/section selection → course identity/source proof → factual claim extraction and original concise description (1–2 sentences). Pinned route qwen3-30b, mistral-small-3.2, mimo-v2.6-flash; current selected Qwen identifier qwen/qwen3-30b-a3b-instruct-2507. Use route-specific qualified models and record actual model/prompt; no assumption fallback was exercised. Current 55s stop-claiming cutoff in worker, not absolute HTTP/SQL deadline. Never hold a DB transaction across external HTTP.
6. Durable answer via public.svc_enrich_ai_stash_v1 / pipeline.enrich_ai_answers before public.svc_enrich_ai_record. Record calls, tokens/cost, evidence and actual results; existing recovery first on failed record. security.enrich_course_text_record_v1 validates and records; course_description_machine_check_v1 proves source/identity/current page, quote and content quality, original supported wording, lock/previous decisions; no generic provider prose. First descriptions follow existing review/machine rule cdesc-machine-v1 and protected human decisions. Technical holds, unchanged answers and genuine review are distinct.
7. Job 390 course-description-machine invokes security.course_description_machine_run_v1. Actual definition sequences cdesc_prompt_supersede_v1, cdesc_recheck_held_v1, cdesc_subset_recover_v1, course_description_machine_settle_v1, course_description_machine_consumer_recheck_v1; each catches errors separately, so wrapper success can hide inner failure. Machine admission through security.course_description_machine_admit_v1; current settlement loop 40s local / max 85s since statement start, recheck loop 15s / max 100s; 120s job limit in code comments. Preserve shared manual-lock guard and no overwrite; rejected or changed evidence not auto-admitted.
8. Canonical catalogue.courses.description, audit pipeline.course_description_machine_admissions and source_checks. Keep search-course-refresh job 414 and consumer checks. Machine consumer recheck records matched/not_in_feed/etc; separate Portal/Website/Zoho applicability and actual readback. Publication remains governed; do not change publication scope or count a queued item, AI answer, proposal, review or display-only snippet as retained gain.

### 4.2 Course settings (live values, ranges are not authority)

| Key (pipeline unless noted) | Value | Min–max / meaning |
|---|---:|---|
| batch.admin_jobs | 30 | 1–200, shared |
| jobs.per_lane_per_tick | 1000 | 1–2000, shared |
| batch.enrich_fields | 60 | 20–5000; slice factor p_items*60/10 |
| enrich.ai_calls_at_once | 16 | 1–40; shared outstanding dispatch limit |
| enrich.ai_items_per_call | 5 | 5–40 |
| enrich.ai_pages_at_once | 12 | 1–12; already at registered max |
| enrich.multi_field_on | 0 | Keep; no extra field expansion |
| enrich.course_text_items_per_day | 8000 | 0–20000; rolling day item allowance, not admission count |
| run_now.pilot_cap | 20 | 1–200 explicit course cohort |
| enrich.course_description_machine_on | 1 | Keep |
| enrich.course_description_identity_proof_on | 1 | Keep |
| enrich.course_description_first_hold_on | 0 | Keep current policy |
| enrich.course_description_promote_held_on | 1 | Keep |
| enrich.course_description_stale_supersede_on | 0 | Do not enable blanket stale retirement |
| enrich.course_description_pending_max / pending_global_max | 200 / 1500 | Per provider 1–200; global 0–20000 |
| enrich.course_description_review_first | 100000 | Protected policy, not throughput knob |
| enrich.course_description_reask_max | 0 | Keep |
| enrich.course_description_held_days | 7 | 1–30 |
| enrich.course_description_min/max_chars | 80 / 360 | Keep; policy bounds |
| enrich.course_description_min/max_sentences | 1 / 2 | Keep |
| enrich.course_description_min_quote_chars | 20 | Keep; not generic GDAM 8-char threshold |
| enrich.course_description_copy_run_words | 10 | Keep |
| enrich.page_chars | 24000 | Existing preprocessing input bound |
| reading.worker_soft_stop_ms | 55000 | Keep |
| gaps.advance_minutes / idle_rerun_minutes | 60 / 360 | Standing cadence/backoff |
| gaps.recheck_days / proof_recheck_days | 60 / 7 | Preserve evidence/change rules |
| gaps.page_proof_on | 1 | Keep |
| gaps.scan_courses_per_slice / scan_seconds / items_per_run | 500 / 45 / 30000 | Existing shared selector; do not raise to clear timeout |
| gaps.scraper_reads_per_day | 200 | Standing allowed acquisition cap; not additional entitlement |
| enrich.wait_page_hours | 6 | Bound pending reads |

## 5. Exact process — provider descriptions

Job 352 provider-description-read: every 5 minutes at :01/:06/:11/:16/:21/:26/:31/:36/:41/:46/:51/:56. Calls security.provider_description_fire_v1 gated by quiet_hours_open_v1; quiet_hours.enabled=0 so the old 08:00–20:00 quiet rule is disabled. No new cron.

Scheduled function first takes non-waiting advisory dispatch lock. If enabled, publication recheck, abandoned-cost settlement (unknown paid call counted, not assumed free), requeues eligible budget/identity/pricing holds only under existing conditions, validates fixed-cohort input against live current description/identity/manual lock/source snapshot, resumes/enqueues existing eligible cohort, runs provider_description_machine_step_v1 (settle pending + registry_factual tier). Only then checks AI allowance and due/try counts, four-minute open HTTP guard and minimum interval/jitter. Dispatches coverage-sweep provider_description with limit 10 and cohort_id. pdesc.dispatch_max=1, so one dispatch currently, not 30 independent workers. Run Now uses exact saved cohort and bypasses normal frequency only at fire layer.

Claim route public.svc_provider_description_lease_v1 / svc_provider_description_cohort_next / svc_provider_description_next. Live reservation protocol provider-description-reserve-v1 required for service caller, capacity advisory lock, SKIP LOCKED, country/scope ordering, no unchanged rejected evidence, no changed identity/current description, no human lock. Machine mode concurrency_max=30 across active reads; dispatch max1, batch10, frequency5min => theoretical 120 **offered** provider slots per hour if eligible, not actual. At audit no due rows. The fixed Run Now cap is least(queue_per_run=10, pending_max=40, pilot_cap=20, queue_cap=60)=10. Fixed Run Now explicitly checks pending reviews >= pending_max independent of automatic machine-mode concurrency; 48 >= 40, so test/diagnose that refusal. Do not raise pending_max, use one-click exemption, or bulk approve to circumvent; recover protected exceptions through existing owner.

Official institutional About/Overview page; stored first (evidence_artifacts/storage hash and age). If authorised acquisition mode and no usable stored copy, direct HTTP first (pdesc.acquire_direct=1), robots/source host/redirect rules apply. pdesc.acquire_firecrawl=0, so provider Firecrawl fallback not currently authorised by switch even though credit shares exist. Wrong source/shared host/current full institutional identity not proven stops before AI. Reader's existing deterministic registry_factual route can fill a short truthful profile using verified register facts (minimum 2) when approved; not equivalent to fully enriched About profile. Registry tier enabled, upgrades permitted, do not reclassify as enriched.

Before paid AI, public.svc_provider_description_reserve_v1 checks scoped provider advisory spend lock, approved route model, source hash, identity snapshot, existing reservation uncertainty, shared AI gate and provider lane caps. Provider prompt active version 6, gpt-4.1-mini selected; write 2–5 neutral sentences each grounded in exact source quotes, verify first sentence names institution, no unproved figures, refused topics, unsupported/historic claims, copied spans or promotional wording. public.svc_provider_description_record persists proposal, checks and usage; security.provider_description_machine_gate_v1 / provider_description_machine_admit_v1 decide, respecting source tiers and human locks. True exceptions go to Layer 4; technical holds stay held with reason. pipeline.provider_description_reads, provider_description_cohorts/members, provider_description_machine_admissions and provider_description_prompts are durable evidence.

Job 391 provider-description-self-heal at :03/:13/:23/:33/:43/:53; re-record permitted stored answer, release allowed credit-window holds, reoffer permitted older-prompt failures once when input/policy actually changes. No generic replay loop. Publication check is part of fire path; fixed cohort UI verify compares canonical, Website and Zoho. Consumer timestamps/readback and registry-vs-official tier reported separately.

### 5.1 Provider settings (live)

| Key | Current | Registered range / consequence |
|---|---:|---|
| pdesc.enabled | 1 | Keep |
| pdesc.countries | AU, NZ, CA | Scope; provider_types/provider_keys empty (no additional list filter) |
| pdesc.acquire_direct / acquire_firecrawl | 1 / 0 | Direct enabled, paid acquisition off |
| batch.provider_description | 10 | 1–10 (already max) |
| pdesc.every_minutes | 5 | 5–1440 (already min) |
| pdesc.dispatch_max | 1 | 1–10, not authority to raise |
| pdesc.concurrency_max | 30 | 1–100 |
| pdesc.queue_per_run / queue_cap | 10 / 60 | 1–100 / 1–500 |
| pdesc.pending_max / machine_pending_max | 40 / 200 | 1–100 / 0–5000; do not change review policy |
| pdesc.machine_settle_per_run | 10 | 1–200 |
| pdesc.self_heal_per_run / self_heal_requeue_per_run | 5 / 20 | 0–50 / 0–200 |
| pdesc.fill_max_per_click / on_demand_minutes | 25 / 15 | 1–200 / 1–1440 |
| pdesc.ui_preview_minutes / reason_min_chars | 10 / 5 | 1–60 / 1–200 |
| pdesc.tries / retry_minutes / recheck_days | 3 / 360 / 180 | Existing retry/refresh, keep |
| pdesc.source_max_age_days | 365 | 30–1095 |
| pdesc.ai_usd_max | 5 | 0–100; regular reader cumulative lane ledger cap |
| openrouter.guard_provider_description | 1 | 0–100 scheduled daily lane guard |
| pdesc.read_cost_floor_usd | 0.003 | Capacity estimate floor, not actual charge |
| pdesc.firecrawl_reads_max / window_hours / per_call | 300 / 24 / 10 | Separate quota; acquire_firecrawl=0 |
| pdesc.machine_admit_on / machine_numbers_allowed | 1 / 1 | Keep approved policy |
| pdesc.registry_factual_on / registry_upgrade_on | 1 / 1 | Keep, distinguish tiers |
| pdesc.registry_min_facts / registry_per_run | 2 / 60 | Keep, actual deterministic throughput measure |
| pdesc.prompt_on | 1 | Active prompt version 6 |
| pdesc.min/max_chars, min/max_sentences | 150/1200, 2/5 | Keep |
| pdesc.min_quote_chars / page_chars | 20 / 16000 | Keep |
| pdesc.verbatim_span_max_chars | 120 | Keep |
| pdesc.support_min_share / prompt_support_min_share | 0.6 / 0.5 | Keep |

## 6. Exact resource picture and limits

### 6.1 Live paid-service route controls

At latest sampled route read: selected course Qwen model, provider gpt-4.1-mini, enabled, mode stop, enforcing=true, held=false; shared gate returned NULL refusal for enrich_fields, provider_description and provider_description_on_demand. UTC-day AI ledger US$0.42558 (Melbourne-day $0.71922 at earlier read); reported shared room $9.5744; account balance observed 20:30 AEDT $73.65135, estimated $73.6486; key daily limit $50, estimated room $49.5553; floor $0.50. Account observations are aged; refresh through existing UI before start. No claim about concurrent platform-wide actual+reserved enforcement.

| Layer | Actual configured value |
|---|---|
| pipeline.budgets.ai_daily_ceiling_usd | US$10 UTC day (shared) |
| pipeline.budgets.paid_daily_cap_usd | US$25 configured paid cap; not additional AI budget |
| openrouter.guard_enrich_fields | US$50 lane guard; lower applicable ceiling still governs |
| Course description route | US$10/day, no separate call cap; spent route $0.1154 / 268 calls UTC-day at latest read |
| Provider description route | US$0.50/day, no separate call cap; spent route $0 / 0 calls UTC-day at latest read |
| Other course fields route | US$2/day |
| Course entry requirements route | US$5/day |
| Boost multi-field route | US$2/day / 6,000 calls; not a qualified description bypass |
| Firecrawl daily_budget_on / total | true / 4,000 credits |
| Firecrawl daily_share_reads / other / pdesc | 1200 / 200 / 300 |
| Firecrawl ondemand_credits_per_day | 2,000 setting, not authority to consume |
| Monthly reserve/account credit | Refresh actual Firecrawl account and active scoped request before any acquisition; not re-observed in this audit |
| Rollup tick | 45s budget / 75s finish-by |
| Worker soft stop | 55s, distinct from cron statement bound |
| Planner | plans.auto_open_max 40; auto_per_run 20; auto_time_budget_seconds 75 |
| Containers | No container use required by existing description path. No verified description container routing or slot entitlement in this audit. |

The provider Run Now gate differs from simple Fill and the scheduled claim; the AOM's 12 Nov on-demand exemption is not a generic permission to bypass a newer protected gate. Use exact current server verdict. Reserve conservatively and record actual, outstanding and proposed against every applicable cap. Global atomic C10 qualification remains open. No budget override, cap increase, new API key, or model route change authorised. Use existing OpenRouter route only, no independent Boost key. Firecrawl/Parse.bot are not mandatory for the stored evidence trial; Parse.bot invocation for these description modes not established.

### 6.2 Actual workload timing

Last 24h cron run duration sums, not CPU utilisation; includes wait/lock/HTTP-related wall time and overlap. pg_stat_statements values are cumulative since its reset (reset time not collected); not 24h, not CPU seconds.

| Cron | Runs | Total elapsed s | Max s |
|---|---:|---:|---:|
| rollup-scheduler | 1439 | 48450 | 165 |
| website-sync-check | 1439 | 30613 | 117.7 |
| zoho-sync-check | 1440 | 16627 | 117.4 |
| scholarship-ai-extract | 1440 | 15414 | 117.3 |
| fee-reader | 1440 | 11933 | 117.2 |
| course-description-machine | 576 | 11813 | 117.3 |
| provider-description-read | 288 | 10481 | 117.2 |
| coverage-ai-match-prepare | 720 | 9974 | 89.7 |
| admission-rule-runner-c | 1440 | 8876 | 117.3 |
| entry-matrix-read | 288 | 8670 | 48.3 |
| coverage-lane-dispatch-b | 1440 | 7818 | 117.3 |
| coverage-lane-dispatch | 1440 | 7718 | 117.3 |

Top cumulative pg_stat_statements: website_sync_check_v1 1,130,124s / mean16,038.55ms; coverage_ai_match_prepare_v1 1,062,284.6s / mean33,917.13ms; rollup_tick_v1 627,435.9s / mean25,799.17ms; fee_reader_tick_v1 622,141.3s / mean12,621.55ms; admin_jobs_tick_v1 450,814.9s / mean6,279.81ms; zoho_sync_check_v1 420,332.7s / mean6,159.89ms; admission_rule_tick_v1 400,559.3s / mean5,508.62ms; svc_coverage_firecrawl PostgREST 369,274.4s / mean352.47ms. These identify candidates for investigation, not a CPU attribution or a reason to pause consumer checks. Capture actual CPU, memory, disk IO, connection saturation and network usage from Supabase Dashboard Reports for same baseline/burst intervals; dashboard time series was not acquired in this read-only audit. Compare bounded EXPLAIN plans in rehearsal; do not run expensive EXPLAIN ANALYZE or selectors repeatedly on production.

## 7. What exactly to keep, pause or leave unchanged

### 7.1 Keep existing dependencies (verified live at snapshot)

| Job or component | ID, schedule, role where read | Reason |
|---|---|---|
| admin-jobs | 124, every minute, rank6 | Required for course Fill task, shared runner |
| field-gap-queue | 243, :35 hourly, rank6 | Standing source of all-field tasks. For strict description-only manual pilot only, consider pause *after* draining existing standing task and proving on-demand work independent; otherwise keep. Not a description-only switch. |
| course-description-machine | 390, 1,2-8/2,11,12-18/2,21,22-28/2,31,32,34,44,51,52-58/2 * * * *, rank6 | Machine settle/recovery/readback |
| provider-description-read | 352, every 5 min, rank6 | Scheduled provider fill + settlement/registry/readback |
| provider-description-self-heal | 391, every 10 min offset :03, rank5 | Recover permitted stored answers/holds |
| coverage-read / -2 | 49 /159, 30s, rank5 | Source page reading, preserve for acquisition/other dependencies |
| coverage-ai-match-prepare | 96, odd minutes, rank5 | Source binding preparation, expensive but don't disable before proving stored-only scope and other consumers safe |
| coverage-lane-dispatch / -b / -c | 427/428/429, every minute | Folded source acquisition, reidentify, page-text, intake/other lanes; preserve dispatcher |
| rollup-scheduler | 417, every minute, rank6 | Existing telemetry, cost guard, queue rollups; not safe to globally pause |
| admission-rule-runner / -b / -c | 424/425/426, every minute | Existing admission/settlement; preserve GDAM |
| layer4-drain | 416, :07/:37, rank6 | Existing safe admission/recovery, no blanket human approval |
| flag-recheck | 188, every 10 min, rank6 | Correct idle release and hold semantics |
| ai-model-health | 415, every 10 min, rank6 | Approved routes/availability |
| firecrawl-credit | 82, every 15 min, rank5 | Account monitoring |
| search-course-refresh | 414, every minute, rank5 | Existing search signal bridge and course refresh |
| search-refresh-requested | 39, 6-59/10 | Explicit search refresh |
| website-sync-check, zoho-sync-check, integration-validate, consumer guard, budget/lease/security/housekeeping | Keep existing schedules | Essential integrity and consumer checks. Selectively tune only after owner proves dependency. |
| enrich-plan-run / enrich-plan-auto | 248 every 5 min /249 :41 hourly, rank6 | Shared plan occupancy. Do not pause execution of existing protected plans. Only consider temporary auto-plan new-start containment after exact active plan/impact check. |
| course-description-stale-retire | 385 inactive | Do not resume; protected policy |

Do not set quiet_hours.enabled=1: the existing list includes course-description-machine and provider-description-read along with fee-reader, scholarship-ai-extract and coverage-ai-match-prepare; enabling would suppress target work too. Current jobs.held_off=[] is snapshot, not permission to undo later holds.

### 7.2 Candidate *optional* competing workload containment, not an approved pause list

- Job 152 scholarship-ai-extract (every minute, rank6) and 256 fee-reader (every minute, rank6) are actual standalone non-description AI competitors. Only pause specific **new** work after confirming no current P0 assignment requires it, checking exact lease/settlement behaviour and arranging owner-approved restoration. Their scheduled functions also settle/recover: pause of the whole cron may prevent settlement. A dedicated new-claim gate is preferable, if existing supported control is demonstrated.
- Job 337 entry-matrix-read (4-59/5, rank6) is a source reader, not purely AI; do not disable if existing AER delivery/feedback needs it.
- Jobs 439 boost-extract, 450 boost-fields (rank6 for 450), 431 worker-boost-bulk-ingest (rank6) consume shared resources. Queue empty for boost_fields at audit; do not kill existing results/ingest. Boost benchmark 442 already inactive, leave off. No reason to pause existing valid promotion/settlement to avoid hypothetical load.
- Folded lanes intake-evidence-probe/tick, scholarship-listing, portal-search-embed, etc. use live registry and shared dispatcher. No verified exposed pause_lane control. Leave them alone if an authorised lane-level containment control is not available. Legacy row inactive is NOT lane paused.
- Rollup and Website/Zoho checks are major elapsed-runtime consumers but retained; do not stop or alter consumer projection or budget verification. S1 can later qualify bounded nonessential targets with dependency map.
- Use existing UI individual pause/resume only for explicitly approved standalone job IDs, capture prestate and reason, never Pause area/Resume area. Live action set_every rewrites cadence to a supported interval (1,2,3,5,10,15,20,30,60,120,360,1440 minutes), not guaranteed to preserve irregular original cron expression. No frequency change for this trial. No setting change or scheduler action was performed.

The existing AOM 24x7 mandate and active P0 commitments mean an eight-hour suspension of other domains is not automatically authorised. Initial pilot does not require pausing anything. Run comparison before/after a specifically approved pause subset only if contention actually exists.

## 8. Historical artifacts and lessons (already exist)

| Repository artifact | What it establishes |
|---|---|
| [AGENT-OPERATING-MODEL.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md) | Source-grounded description replacement, DR-19, one integration owner, 24x7, guarded spend/review |
| [COURSE-DESCRIPTION-PRODUCTION-DESIGN.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/COURSE-DESCRIPTION-PRODUCTION-DESIGN.md) | Existing Fill, source→generation→validation→machine/human→consumer pipeline, F-CDESC.01–06. Design status not independent release proof. |
| [PROVIDER-DESCRIPTIONS-RUNBOOK.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/PROVIDER-DESCRIPTIONS-RUNBOOK.md) | Existing 5-min reader/10-min self-heal, Fill vs scheduled controls, role, source/quote, spend and recovery |
| [OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md) | s768 proposed controls; explicitly design not deployed proof. |
| [PIPELINE-LINEAGE.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/PIPELINE-LINEAGE.md) | Existing dependency and evidence objects |
| [S2-BOOST-COURSES-HANDOVER-2026-11-19.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/S2-BOOST-COURSES-HANDOVER-2026-11-19.md) | Pilot #1344 / s662-s664 / migration 20261119084000: 44 admitted 07:42–08:29, 650 superseded to v4 reread, 15 evidence moved in review; zero Firecrawl; 08:23 field-gap-queue timeout, earlier mean 80s versus 120s. Prior counts are historical. |
| [BOOST-SENTENCE-CUE-DESCRIPTIONS-AND-MULTI-FIELD-QUALIFICATION-2026-11-18.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/BOOST-SENTENCE-CUE-DESCRIPTIONS-AND-MULTI-FIELD-QUALIFICATION-2026-11-18.md) | 663 historical held descriptions: 448 thin identity margin, 143 ambiguous binding, 44 refused words, 15 moved evidence, 13 wrong page kind. Multi-field Qwen benchmark was not qualified on any field; do not assume Boost promotion. |
| [CF-WORKER-BOOST-AND-PROD-LAUNCH.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/CF-WORKER-BOOST-AND-PROD-LAUNCH.md) | Existing Storage/staging-boost/inbound/promotion and test harness, §14–15 supersede standalone worker with coverage-sweep central routing. Boost DB test environment not production description path. |
| [GDAM field compatibility matrix](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/2026-11-29-gdam-field-compatibility-matrix.md) | Course description and p_description Class C evidence only; current pinned domain writers retain value admission. |
| [Pilot UI-MAP.md](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/docs/UI-MAP.md) | Existing screens/route hashes, not mockups. |
| [CourseDescriptionOnDemand.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/CourseDescriptionOnDemand.jsx), [EnrichFields.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/EnrichFields.jsx) | Exact UI, preview/start/readback and task results. |
| [ProviderDescriptionRunValidate.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/ProviderDescriptionRunValidate.jsx), [ProviderFillFields.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/ProviderFillFields.jsx), [provider-description-run-api.js](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/provider-description-run-api.js) | Fixed cohort and simple Fill, distinct server routes. |
| [AutomationsView.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/ui-v1/AutomationsView.jsx), [PipelineMaintenanceView.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/ui-v1/PipelineMaintenanceView.jsx) | Exact existing controls; no maintenance-based selective burst. |
| [course-text.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/supabase/functions/coverage-sweep/course-text.ts), [AI-CALL-PATHS](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/docs/platform/AI-CALL-PATHS-2026-11-13.md) | Pinned prompt and AI route map. |
| [s662/s664 migration](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/supabase/migrations/20261119084000_cf247_s662_s664_cdesc_one_two_sentences_identity_proof.sql) and [contract spec](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/tests/uat/cf-247-s662-cdesc-one-two-sentences-identity-proof-contract.spec.mjs) | Historical prompt v4 and identity gate change. |
| Pilot held forward-recovery files (cdesc_source_grounded_forward_recovery.sql, cdesc_subset_recovery_forward_recovery.sql, provider_fill_fields_forward_recovery.sql) | Historical rollback artifacts, NOT approved to execute. |

Actual signed-in Course Catalogue recent tasks: 11 Nov 2026 14:44–14:46 AEDT, task prefixes 316a3eb4 (19 skipped, 16 currently described), ea78e248 (20 skipped, 16 currently described), 7a710f95 (20 skipped, 17 currently described), 05c22b72 (20 skipped, 14 currently described). All requested reread for old unrecorded reader. This demonstrates that a completed task/description present later is not equivalent to new admissions attributable to that task. The old 11 Nov batch should not be rerun. Prior research noted 3 Nov reader unrecorded and first-admission policy. The November 19 44-admission recovery proves value of existing admission/answer replay, not proof 44 per hour sustained.

## 9. Recommended exact operational run sequence (pending approval)

**Phase A — preflight, no settings change:** Platform Admin and S1-Build record start UTC/AEDT, exact live head, current job and effective lane states, active requests and protected P0 owners, settings/guardrails snapshot, CPU/RAM/IO/connections, credit and route status, active leases and reserved amounts, baseline catalogue and consumer records. Use Scheduled jobs/Automations search above and Task manager. Record every job ID, original active state, frequency, holds, reason and intended restoration; export settings via existing backup UI if authorised (no need to restore entire settings). Confirm no maintenance mode. Check shared source queues and current active tasks; at audit existing running course_page_find, firecrawl_run and provider_fill tasks exist. Do not interrupt them without owner. Recheck exact source rows, manual locks and current G3 guard before start.

**Phase B — no-vendor-acquisition bounded pilot:** select a named published provider cohort with active blank courses, bound/read identity-proved evidence and no existing active task. In Course Catalogue select up to 20 exact IDs (recommend first 20 or fewer, not arbitrary top search results), Fill only, review actual server preview, save source/evidence IDs and hashes, exclusions, estimated spend, day room, task ID. Start only if existing approved spend and source eligibility are confirmed. No scraper for this stored-first pilot. Choose IDs from actual preview; no IDs invented here. Do not blanket Recheck. S1 watches admin-jobs, field_enrich_items, durable answer and machine job. If exact selector stalls, test targeted provider/ID preview, preserve full-scan timeout evidence. Do not raise timeouts or worker parallelism.

Provider: first inspect existing 48 pending provider descriptions in Enrich fields/Layer 4, separate deterministic admissible registry/verified evidence and genuine protected exceptions. Reconcile stored proposed results through existing machine step; no approval by Programme Control. In Run & Validate choose published providers with missing descriptions, Stored official evidence + approved AI, preview at most 10, save previewed cohort with reason and capture token/cohort ID. Current Run Now review-full gate may block (48 >=40); if blocked record exact refusal and do not circumvent with simple Fill. S1/Platform Admin can qualify and resolve eligible genuine pending rows under existing policy; retry same saved cohort only when input changes. For simple Fill, note it is a distinct route and select only if governance confirms it is intended for these providers; do not use as cap override. No new acquisition/spend authority. Registry-factual outcomes separately measured.

**Phase C — complete a natural result-bearing cycle:** wait through actual existing job cadence as part of the approved operator run, not a new scheduler. Track unique cohort ID/item/read IDs. At each stage record queued, source-ready, requested, leased, AI answered, durably stashed, record succeeded, quality refusal, review, machine admitted, canonical exact match, publication applicability, actual consumer readback. Measure AI calls/tokens/cost, Firecrawl credits, elapsed timings, CPU and lock contention, open/expired leases, paid reservations and reason codes; avoid repeated full scans. Record wrappers and inner outcomes separately. Continue independent eligible records, stop only affected row on a hold. Ensure stored answers reused before a second paid read. Verify canonical and consumer separately; no forced publish.

**Phase D — compare with controlled contention relief:** only after baseline result-bearing batch and owner approval, pause a named competing standalone new-claim workload through supported existing audited control if it can safely finish in-flight work and keep settlement. Do NOT use Pause & Drain, Pause area, disable dispatchers, or broad settings switches. If strict field isolation is not possible with existing controls, record exact missing control and keep pilot scoped rather than bypass. If a competing task is truly unrelated and safely pausable, audit its old state, pause, verify actual effective state and no duplicate legacy jobs; run matched eligible batch of similar source quality and size. Preserve all current protected programme activities unless explicitly approved. Measure result-bearing admissions per hour and CPU delta; source mix, cost and time normalized. A no-work batch cannot establish performance gain.

**Phase E — scale only on evidence:** recommendation (not existing setting): start 20 courses + up to 10 providers; if verified useful and no unexplained hold, repeat a second similarly bounded cohort; expand to sequential named cohorts using existing allowed limits. At present 10 provider fixed-cohort cap, 20 explicit course selection; larger provider-wide course Fill preview only after bounded query performance and approved scope. Do not raise simultaneous calls or batch cap from observed defaults unless S1 proves exact resource limits, current route throttles and protected approvals. Stop scaling if no retained gains, unresolved source mismatch, paid reserve mismatch, repeated timeout/lease, increased Layer 4 technical holds, consumer drift or API latency/resource alarms. Escalate exact blocker under DR-19; never convert a hold to success.

**Phase F — rollback/restore operational settings:** stop taking new burst cohorts; let existing authorised work settle; verify reserved/unknown costs, expired claims, receipts and outstanding review. Restore only job/lane states actually changed by this trial, using individual audited Resume and original snapshot; do not resume initially idle/held/retired jobs or override new human hold. Do not use Resume area or restore all settings. Confirm effective dispatcher/lane state, exact cron count not above approved 140, unchanged manual locks except independent authorised human edits, G3 parity, original caps/settings, no duplicates. Verify new admitted data retained and consumer checks completed; operational restoration does not roll back valid canonical data. No code/DB rollback needed for a read-only review. Existing forward-recovery files require separate approval; never execute them as routine burst rollback.

**Proposed audit reason:** "PC-20261202-DESCRIPTION-BURST: bounded stored-evidence description cohort; existing models, budget and admission guards unchanged; no competing protected work paused."

## 10. Concrete blockers and smallest engineering work if pilot cannot proceed

| Priority | Verified condition | Next existing owner action / acceptance |
|---|---|---|
| P0 | Source-ready metadata candidate count 6,683 under published providers, zero active description work, full selector times out 57014 at 6s | S1 inspect field-gap-queue real run histories/inner errors, latest checkpoint and bounded selection plan. Use named scoped preview and current cdesc rules. If needed qualify indexed/dirty-key description selector in existing v7.1 work read model (intake ledger is live only); no new queue, no blanket scan/time limit increase. |
| P0 | 48 provider proposals vs Run Now pending_max40; no due reads | Inspect actual fixed Run Now preview/gate, replay eligible stored machine admissions and settle registry/true human exceptions; exact scope/identity. Do not automatically change pending_max. |
| P0 | Course declined 33 and provider declined 48 machine decisions | Group by exact reason, evidence version, policy stamp and current binding; re-read only after changed inputs or known durable-answer recovery. 15 moved course evidence and 16 thin identity must prove current scope. Do not weaken first sentence, quote or identity. |
| P1 | Shared enrich_ai mode selects other fields and standing queue is all-field | If strict priority required beyond scoped trial, qualify a field-specific finite cohort dispatch filter/priority in existing claimant and existing operator control, not second scheduler. Preserve shared settlement. |
| P1 | Proposed queue/lane pause controls absent from examined live RPCs | If approved selective pause cannot be achieved, implement audited bounded lane hold/resume under existing control, with prestate, protected job exceptions and exact rollback; no direct registry edits. |
| P1 | Provider Firecrawl switch off | Stored/direct and deterministic register first. Authorised source tier/entitlement decision only for specific acquisition gap; do not enable Firecrawl for all providers. |
| P1 | No cross-database external description admission contract; Boost DB test 69 courses/12 providers/0 evidence/0 active crons at preceding read | Keep Boost deferred until measured local burst outcome; existing GDAM Class C evidence-only constraint. No duplicated AI spending or direct canonical copy. |

No numeric overnight completion forecast is qualified. The current confirmed 16 blank-to-text machine admissions/24h and seven-day history are measured baselines only; a dedicated burst could improve throughput if actual eligible supply/claim and settlement are restored. CPU relief alone cannot clear wrong sources. Record success as retained blank→text gain per exact cohort and verified consumer delivery, not percentage of raw backlog alone. Two unattended result-bearing cycles and independent acceptance remain open. Suggested test gate: each path demonstrates at least one actual retained new description and a readback (or explicit policy-not-applicable), with zero regression and measured improvement before increasing volume. No claim all 20,717 missing records are fillable.

## 11. Read-only reproducibility / live definition anchors

Use the project's authorised read-only SQL connection, small scoped reads; do not invoke mutating admin RPCs merely to inspect them. Each transaction: BEGIN READ ONLY; SET LOCAL statement_timeout='5s'; SELECT …; ROLLBACK. The following are SELECT-only examples over verified objects; recheck exact schema and use named cohort filters during execution to avoid repeated full scans.

```sql
-- Baseline raw active catalogue counts; not eligibility.
select lifecycle_status, count(*) total,
       count(*) filter (where nullif(btrim(description),'') is not null) filled
from catalogue.courses group by lifecycle_status;

-- Actual pending review count used by provider fixed Run Now.
select field_code, count(*) n
from pipeline.layer4_review_items
where status='pending' and field_code in ('course_description_first_read','provider_description')
group by field_code;

-- No-work versus held: latest actual read state, pending and reservations.
select state,count(*) n,
       count(*) filter (where state='queued' and next_try_at<=now()) due,
       count(*) filter (where leased_until>now()) leased,
       sum(reserved_usd) reserved
from pipeline.provider_description_reads group by state;

-- Course task actual outcomes: replace with the real recorded task UUID (read-only).
select field,state,reason,count(*) n
from pipeline.field_enrich_items
where job_id = :recorded_task_uuid
group by field,state,reason;

-- Observe exact active registered jobs (do not modify).
select j.jobid,j.jobname,j.active,j.schedule,c.control_rank,c.label
from cron.job j join pipeline.automation_catalogue c using(jobname)
where j.jobname in ('admin-jobs','field-gap-queue','course-description-machine',
'provider-description-read','provider-description-self-heal','coverage-read','coverage-read-2',
'search-course-refresh','flag-recheck','rollup-scheduler','fee-reader','scholarship-ai-extract');

-- Canonical receipt check; scope to actual recorded cohort IDs and window.
select a.course_id,a.created_at,a.outcome,a.reason_code,a.consumer_check,
       (c.description=a.after_description) exact_retained
from pipeline.course_description_machine_admissions a
join catalogue.courses c on c.id=a.course_id
where a.course_id = any(:recorded_course_uuid_array)
  and a.created_at >= :burst_started_at;

-- Live definitions (inspect, do not execute control functions).
select n.nspname,p.proname,pg_get_function_identity_arguments(p.oid) args,
       md5(pg_get_functiondef(p.oid)) md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname in ('security','public') and p.proname in
('admin_automation_control_v1','admin_enrich_fields','cdesc_on_demand_v1',
 'enrich_course_text_gaps_v1','enrich_fields_slice_v1','enrich_ai_fire_v1',
 'course_description_machine_run_v1','provider_description_fire_v1',
 'svc_provider_description_next','svc_provider_description_reserve_v1',
 'admin_provider_description_run_v1','admin_queue_watch');
```

Parameters are placeholders, bind actual IDs/timestamp through an authorised client, not copy as literal SQL. Do not re-run the unbounded eligibility count in production; audit attempt timed out. A read-only exact bounded preview may require an authenticated UI preview (provider preview persists a short-lived preview), so do not simulate an authenticated role or call it in a read-only audit. Live function bodies must be compared again at exact execution head.

| Live function | md5 (2 Dec observation) |
|---|---|
| security.admin_automation_control_v1 | 116a1ed69647c05c05223c273cb96684 |
| public.admin_queue_watch | 3d30842b18d767dc6620713a93c0f2d2 |
| security.job_switch_v1 | a14bd7a8590a163adf3fbbaace85745e |
| public.admin_enrich_fields | f9cc383932373881bc50734fa2addfee |
| security.cdesc_on_demand_v1 | 1b22279444c3a818bf95bbd91def321b |
| security.cdesc_state_v1 | 25f8b80aaacf1331ed780b2dd11aeae0 |
| security.enrich_course_text_gaps_v1 | 33cc500ef773a0d20113480b503e7f97 |
| security.field_gap_queue_tick_v1 | 9bb80b419ee26a049b99a35fb278e272 |
| security.admin_jobs_tick_v1 | e889cd1c27d84d9e1604345b504997a7 |
| security.enrich_fields_slice_v1 | 6410c3109b7250a12cce8f7db7cd5bae |
| security.enrich_ai_fire_v1 | 453756659b0a009f889ceb858fcaf917 |
| public.svc_enrich_ai_next | 269a471a2a4736a50cbd382f0084edc3 |
| public.svc_enrich_ai_stash_v1 | 70a97d7a560571d2de2fecc68ea8ee64 |
| public.svc_enrich_ai_record | 3a5a35da349d3bf88b06efdcaa2bbb48 |
| security.enrich_course_text_record_v1 | 8d8d9b9a11522b42cc75eb40c92640c0 |
| security.course_description_machine_run_v1 | df252e1b9b2bbfdd41bd703821b44066 |
| security.course_description_machine_check_v1 | de1d932aaa90c1d5243ea4cc4473a046 |
| security.course_description_machine_admit_v1 | 189c406208b37da42f38af1b32176537 |
| security.course_description_machine_settle_v1 | f130c55a75a69a377b832a5e4d2ea668 |
| security.course_description_machine_consumer_recheck_v1 | d12cb56568a3888c0957689cb0eed71c |
| security.provider_description_fire_v1 | 980731d343274d1f5343056ec653c843 |
| security.provider_description_enqueue_v1 | 98f0cae52c64f6515394ed9a4c2cd714 |
| security.provider_description_machine_step_v1 | 1b328dd4f1e3ed448f940ea2c87335a0 |
| public.svc_provider_description_next | 40dc6b942ae83cc122c4c9f5cc2c2cb2 |
| public.svc_provider_description_reserve_v1 | df2ef6b8fc11e845525f2f49f7a145d9 |
| public.svc_provider_description_record | 1d94db36daa813d17ec04e95c3868608 |
| security.provider_description_machine_admit_v1 | 592c6bd480634862a495ccc6e20bee48 |
| public.admin_provider_description_run_v1 | 225892e00395b3c03a8532b47d4ccfbb |
| public.admin_provider_description_fill_v1 | 36e420f6c23fa4c8d0e97bf84247afc5 |
| security.provider_description_cohort_cap_v1 | 209334a50da8f7bf81def35f20819d13 |
| security.ai_use_refusal_v1 | 540afc8807edf8377bcfe91b79b9b5e4 |

## 12. Handover prompt

**CALLING CHAT:** SS-Programme-Control  
**PASSING TO CHAT:** S1-Build  
**REQUIRED AGENT:** Claude Code; recommended effort High  
**RETURN RESPONSE TO:** SS-Programme-Control

Read Agent Operating Model and this dated audit. Execute only the Platform Admin-approved scope. Start with no new jobs, no Boost rebuild, no budget increase, no broad pause and no new PR for normal data delivery. Recheck current head, live md5, role/UI paths, caps, current P0/cohort ownership, named eligible stored evidence, locks and request status. Run a bounded course Fill preview (up to 20 exact eligible courses) and provider stored-only fixed-cohort preview (up to 10; review-full gate 48 vs 40 must be diagnosed, not bypassed). Use existing domain writer and durable replay paths. Verify canonical before/after and consumer outcome, exact cohort costs, worker and DB resource metrics, two result-bearing cycles. Trace the 57014 selector failure and zero queue before considering a bounded existing-selector fix. Report exact reason-code counts and owner for holds. Present one scoped containment decision if verified contention warrants it; protect all other production obligations, original settings and publication rules. Do not change source/admission policy or protected authority. Record results in M3 and existing Execution Register; S1 owns implementation/test-register/release. Do not equate wrapper success, AI calls or proposal counts with data delivery. Restore only the changes the approved burst made.

**Disclosure:** No live authenticated preview/start/pausing was performed. Full eligible count timed out; non-course UI controls validated through deployed database signatures and repository components, not fresh interactive UAT. CPU time series and current Firecrawl monthly balance not captured; no throughput/cost-per-admitted forecast asserted. Status of all 226 jobs was not individually dependency-qualified; therefore there is no blanket safe-to-stop whitelist. This is a decision-ready scoped runbook, not evidence that isolation is already implemented or a release authorisation. No protected actions taken.
