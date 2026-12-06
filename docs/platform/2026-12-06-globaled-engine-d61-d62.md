# GlobalED v7.2: engine once, configuration everywhere else (D61); a self-sufficient, resilient, self-improving platform (D62); the self-piloting engine (D63)

**Owner:** S1-Pilot-coordination (COORD).
**Issued:** 6 Dec 2026, 10:32 AEDT (database clock).
**Decided by:** the Platform Admin, 10:26 and 10:31.
**Supersedes:** how item 5 of `2026-12-05-automation-plan.md` (the university run) is built. Its goals stand.

## 1. The direction (Platform Admin, 6 Dec)

- 10:26: v7.2 is a pluggable engine. Readers, workers and scheduled tasks are configured and changed in the platform, not released as code.
- When a new country is onboarded, the whole chain starts by itself: finding its registers and regulator, its universities, their courses and every related field.
- People control only how soon and at what scale, through the toolset.
- 10:31: make GlobalED self-sufficient, resilient and self-improving, and keep every version and document up to date.

## 2. D61: engine once, everything else is configuration

| Part | Configuration (rows, changed in the platform) | Engine (code, released once) |
|---|---|---|
| Workflows | A template per scope (country, university). Its stage rows each hold a kind, config, toolset, cadence and an on/off switch. A run is an instance of a template. | One dispatcher that advances every open run by reading its template. A fixed set of stage kinds: discover_sources, register_load, site_map, plan, fetch, read, admit, validate, publish, report. |
| Readers | A module list, one row per field (link, fees, intakes, english, entry, description, scholarships). Each row holds the fields, compare kind, admit target and qualify thresholds. Mapping versions are specs per university or country. | One general reader route that interprets specs, plus a small set of compare kinds. |
| Schedules | Rows run by the existing dispatcher pattern (`pipeline.rollup_targets`, `rollup-scheduler`). | The dispatcher. The cron job count stays fixed. |
| Scale and speed | `pipeline.platform_toolsets`, `pipeline.platform_toolset_settings`, and the per-country, lane and tier buckets in `pipeline.country_lane_runtime`. | Nothing else throttles. |
| A new country | A country pack row, then the Layer 1 induction (`layer1_source_inductions`, the declarative runner, an AI-built parser spec), then provider registration, then a university workflow per provider. | The same engine. |

**A release (pull request) is for the engine only:** a new general-purpose stage kind, a new compare kind, or an engine fault. It is never for one university, one country, one field rule or one schedule.

**Only three things stay with a person:**
- a new source class;
- batch activation;
- deletions.

## 3. D62: self-sufficient, resilient, self-improving

| Goal | Mechanism (all configuration under D61) | Measure (baseline) |
|---|---|---|
| Self-sufficient | D61 workflows, cadence and the country chain. Lanes write spec rows and clear Layer 4 items, nothing else. | Engine share of field writes. Baseline, 24 h to 10:31: 1,213 engine-read items against 5,061 pilot receipts, about 19%. Person-touches per 100 courses and per university onboarded. |
| Resilient | A dead-man row per workflow stage, job and cycle (expected interval, maximum age). One reconciler applying recovery rules from a table, or raising a hard flag with the cause. A deploy verifier (migration head, edge versions and md5s against the release record). A time budget on every heavy tick. Error budgets per country and lane that pause new activations (PA-019). | Stalls found by the platform against stalls found by a chat. Target: zero by chat. Six were found by a chat on 6 Dec (§4). |
| Self-improving | `lessons-hold` turns hold reasons above 5% into rule candidates. A fix applied N times becomes a versioned rule after batch approval (PA-013, PA-015). A weekly drift canary on golden pages per active module. A recipe library keyed by site fingerprint. Model and prompt re-qualification through the registry (s553). | Rules promoted per week, recipe reuse rate, share of holds closed by rules. |

**Existing pieces reused:**
- `platform-health`, `health-hourly`, `reader-silent-sweep`, `ondemand-crawl-stale-close`, `lessons-hold`, `rollup-scheduler`;
- `country_lane_capability` and `country_lane_runtime`;
- `mapping_module_state`, `mapping_module_qualifications` and the uni_adapter mapping versions;
- `university_runs` and their steps;
- `fee_schedule_registrations` and `prompt_templates`.

## 4. Why: the stalls of 5 to 6 December that a chat had to find

| Stall | Found by | Fix (release) | Under D62 |
|---|---|---|---|
| Daily-cycle burst members that were clean never settled, so the batch waited 4 h | COORD | s1671 | Dead-man on burst age; reconciler rule "settle clean members" |
| Validator ticks went over the 2-minute cron limit | S2-Dev-C | setting, then s1666 | Time budget on every heavy tick |
| Missing receipt index made the recheck time out | S2-Dev-C | s1665 | Dead-man on validator outcomes |
| Layer 1 Register read took 3.7 s and the deployed spec timed out | Deployed UAT | s1676 | Already caught by the deployed UAT (main green) |
| Deploy refused by a stale md5 pre-check (s1673 merged, not live) | COORD | s1677 and a pre-merge check | Deploy verifier |
| University run stuck at 'planned' | COORD | D61 engine | Dead-man per workflow stage |

## 5. Order of work

| # | Item | Owner |
|---|---|---|
| 1 | D61 and D62 engine design against this document, reusing the pieces in §3 | S2-Build (asked 10:27, widened 10:31) |
| 2 | One engine release, proven on Monash: plan, fetch, read, admit, validate and publish with no university-specific code; dead-man rows and the reconciler | S2-Build |
| 3 | The three measures by day, country and lane, as one read | S2-Dev-C |
| 4 | Modules as configuration: english and entry first (held until they fit), then description, scholarships and links | S2-Build, then the lanes |
| 5 | The country chain, proven on New Zealand (PA-016) | S2-Build, then a country lane |
| 6 | Mapping specs for the universities with none switched on | The pilot lanes |

## 6. Versions and documents

COORD keeps these current:
- the flow page "StudySearch v7.2 flow", version 3.x, updated each hour with a real change;
- the decision register (`claude/v72-decision-register-2026-12-04.md` in the project; D61 and D62);
- the admin release records and `docs/CURRENT-STATE.md` for every release;
- this document.

## 7. D63: the self-piloting engine (Platform Admin, 6 Dec 2026 10:39; recorded 10:40)

The pilot chats were the way to teach the engine. From now on, the engine runs a pilot of its own whenever the existing configuration or readers can't solve something.

| Step | What happens | Built from |
|---|---|---|
| 1. Gap | A gap row is opened. Triggers:<ul><li>a coverage gap;</li><li>a hold reason above 5% with no rule;</li><li>a data-gap report from the user or admin inbox;</li><li>a new country or source class;</li><li>a drift-canary failure;</li><li>a stage the reconciler can't recover.</li></ul> | `pipeline.counsellor_feedback` and the Layer 4 kinds; the D62 dead-man rows and reconciler |
| 2. Plan by AI | A bounded AI inference over the stored evidence and a small sample, on a pinned model through the gateway, with page text fenced as untrusted. It writes what is needed, the steps, the estimated AI and Firecrawl cost, the time, the expected gain, an evaluation set and the acceptance criteria. | `pipeline.ai_improvement_proposals` and `ai_proposal_events` (19 rows on 6 Dec); the prompt registry |
| 3. Approval as a job | One item for the Platform Admin: approve, adjust or reject, with the cost and time shown. Nothing runs or spends before approval, except the planning inference, which is capped by a toolset setting. | `pipeline.admin_job_kinds`; the approvals inbox |
| 4. Engine pilot | The approved plan runs as a workflow in a sandbox, with no catalogue writes, and qualifies against its acceptance criteria. | D61 workflow templates |
| 5. Adoption | The output becomes spec or rule rows. Switch-on goes through the D56 gate, and the engine adopts it. Only a need for a new engine kind becomes a release request. | D61 module list and mapping specs |
| 6. Intelligence and cadence | Refresh and check times come from freshness rules (field windows, publishing windows, the rollover runbook PA-017). Intelligence jobs look for new sources, changed pages, new courses and regulator changes, and feed the gap table. | `rollup-scheduler` pattern; country packs |

**Chat lanes** become reviewers of engine-pilot output, then step back as each field's engine pilot qualifies.

**Measures** (added to D62):
- gaps opened and closed by engine pilots;
- days from gap to approved plan to adoption;
- estimated against actual plan cost.

## 8. Progress and later decisions (version 1.1, 6 Dec 2026, 17:05 AEDT; version 1.2 adds §8.5 at 18:55; version 1.3 adds §8.6 at 19:35)

### 8.1 What is built and live

| Part | Release | State |
|---|---|---|
| E1: workflow templates and stages, module registry, dispatcher and starter | s1679 | Live. QUT, Monash and UTas ran end to end with no chat involved. |
| E2: reconciler with recovery rules, release records and deploy verifier; mdg-daily-cycle retired by condition | s1680, s1681 | Live |
| E3: rule candidates, Platform Admin batch approval, golden pages and recipes | s1682, s1684, s1685 | Live |
| Verifier checks the current release owner of each function | s1683 | Live |
| E3b (D63): gap register with url_pattern candidates from bound links | s1686 | Live |
| E4: band_compare (English), matrix_compare (entry), scholarship compare, requalify stage | — | In progress (S3-BUILD) |

Universities on automated admission: 31 of 53 (46 modules) at 16:00 on 6 Dec, up from 17 at 13:00.

### 8.2 Decisions since D63

| # | Plain name | Date | What it means |
|---|---|---|---|
| D64 | Dot writes directly | 6 Dec 11:52 | The S3 pilot lanes write under D40 and D57 until Mon 7 Dec 05:00 AEDT. Every write has a receipt and passes the validator. |
| D65 | Use the Firecrawl allotment before it refreshes | 6 Dec 14:28 | The lanes download every available university source through the existing capture routes before the plan refreshes on 8 Dec. No release. |
| D66 | Monitor-driven refresh | 6 Dec 16:52 | Each adapter lists its sources; Firecrawl Monitor watches them; a change alert drives the engine. |

### 8.3 D66 "Monitor-driven refresh"

| Step | What happens | Configuration or engine |
|---|---|---|
| 1. Sources | Each university's adapter (mapping block `sources`) lists its official sources: fee schedule, academic calendar, course directory and sitemap, entry, English and scholarships pages. Fee schedules link to `pipeline.fee_schedule_registrations` rows. | Configuration (the lanes) |
| 2. Watch | Firecrawl Monitor watches the adapter's sources. The watchlist is planned from the adapter within `firecrawl.monitor_weekly_credits` (2,000). | Configuration, planned by the engine |
| 3. Route | A change alert routes by source class through `monitor_routes` rows: fee_schedule goes to the fee-schedule reader; academic_calendar to an intake requalify; course_directory or sitemap to a re-map; a page goes to a university.standard run scoped to the changed pages. | Rows; one engine piece (alert to workflow, webhook check, dead-man) |
| 4. Update and release | Admit (D57), validator, publish and read back on the consumer APIs. | Existing engine |
| 5. New countries | Country pack, then register, universities, site map, a draft adapter (D63 plan approved by the Platform Admin), then monitoring. | Configuration plus D63 |

### 8.4 Lessons of 6 Dec

- A source or reader gap is configuration, never a release. Fee schedules are read by the existing fee-schedule reader through registration rows. Downloading sources uses the existing capture routes. Ask "is there a reader or a configuration row for this?" before asking BUILD.
- Check a lane's exact blocker against its own relay and the university's own site before ruling. Federation publishes its 2027 schedule; its registration row only pointed at an address the university had abandoned.

### 8.5 D67 Website discovery and the crawl root (6 Dec 2026 18:45, version 1.2; amended 18:54 in 8.6)

**Why.** 785 active providers have no website: Canada 653 of 1,130 (its register carries no website), AU private VET 91, NZ VET 15, other 26. Every new country whose register lacks websites hits the same gap. Separately, a crawl took its start address from the page pattern, so Adelaide and UQ failed even though both have websites.

**Stage 0: Identity and website** (in `university.standard` and the country onboarding template). Cheapest source first:

| Step | Source | Cost | Accepted when |
|---|---|---|---|
| a | The country register's own website field | $0 | Present |
| b | ROR affiliation match (api.ror.org) | $0, plain HTTP | ROR marks it chosen, same country |
| c | Firecrawl search: name, city, province or country | 2 credits per 10 results | A candidate host not on the directory-sites list |
| d | Website-check worker on each candidate (existing) | 1 credit per page | Verified: set automatically. Likely: Layer 4 with candidates. None: Layer 4 "no website found" |

The found website is written to the adapter `sources` (class `website`, D66). The run then maps the host and proposes `course_directory` and `url_pattern` from the path prefix holding the most matched course titles or codes.

**Crawl root.** The crawl start reads its root from the adapter sources (`course_directory`, then `website`). `url_pattern` only filters.

**Settings (G2):** `website.search_results`, `website.max_candidates`, `website.auto_accept_verdict` (verified), `website.monthly_recheck`.

**Order.** AU private VET 91 first, then Canada by international enrolment. Estimate about 2,300 Firecrawl credits, inside D65.

**Build.** One engine piece (s1700, after D66 s1689). Interim: FI sets sources for Adelaide and UQ as configuration, and COORD re-runs both crawls.

**New-country onboarding, end to end:**
1. Country template: register sources, levels, currency, calendar defaults, domain hints and directory hosts.
2. Layer 1 register load.
3. Stage 0, identity and website.
4. Provider type and international enrolment.
5. Site map, course directory and url_pattern proposal.
6. Course list.
7. Module mappings by reader, then qualification and D56 switch-on.
8. Monitor watches the sources (D66).

### 8.6 No person in the loop; the GlobalED brain (6 Dec 2026 18:54, version 1.3)

**D67 amended.** No person validates a website. Layer 4 "likely" is removed.
- **Hard signals.** Any one accepts:
  - the register identifier printed on the site (CRICOS provider code, RTO code, Canada DLI number, NZQA number, UKPRN);
  - a second register agreeing on the host (training.gov.au, TEQSA, provincial registers; ROR or Wikidata counts as one);
  - the host's map holding the provider's known courses.
- **Soft signals.** Name in the title, og:site_name or schema.org data; register city, postcode, phone or email on the contact page; country or academic domain; same registrable domain after redirects; not a directory host.
- **Acceptance.** Without a hard signal, a soft score above `website.accept_score` with two independent sources agreeing.
- **Exceptions.** Only an exhausted search becomes an exception, batched into the daily digest.
- **Learning.** The deciding signal is recorded, and weights are re-tuned weekly from downstream proof.

**D68 GlobalED brain** (DEVC):

| Part | What it is |
|---|---|
| Roadblock classes | Data rows, each with a detector, scope and escalation rule. Seeded from the pilots: bad crawl root, page moved, challenge page (never bypassed), fee year missing, PDF schedule, missing website, reader gap, spend cap, stall, identity ambiguity, hold reason above 5% |
| Playbooks | Versioned steps of toolset actions, cheapest first: stored read, plain HTTP, scrape, map, search, crawl, registration row, mapping draft, requalify, D63 plan |
| Instances | Opened by detectors and worked by the dispatcher within toolset limits. Every attempt is logged with cost, time and outcome |
| Learning | Weekly re-rank by success and value over cost. A lane fix applied 3 or more times becomes a candidate step. Adoption goes through the logged service gate |
| Platform Admin in the loop | An hourly digest. Exceptions only: the charter list and exhausted playbooks |

**s1691 stall playbook.** A typed E2 scheduler or workflow stall links to its existing E3b gap and pins the active playbook version. A successful rollup completion or workflow advance after the flag supplies the proof of recovery. Each observation adds its attempt, timing, cost and outcome to the existing recovery action ledger. The playbook waits for the configured interval and raises an exception once its configured attempts are exhausted. Observations preserve the source flag and E3b state.

The Admin RPCs require a signed Platform Admin, rank 6. `admin_brain_overview_v1()` returns class, active playbook, queued, solved and exception counts. `admin_brain_roadblocks_v1()` and `admin_brain_exceptions_v1()` list bounded gap summaries with scope, detector, state and timestamps. `admin_brain_playbooks_v1()` lists class definitions, versions, actions and settled attempt totals. `admin_brain_digest_v1()` lists hourly UTC buckets with opened, solved, exceptions and settled USD totals. The UI can render those UTC timestamps in Sydney time.

**s1692 learning.** The weekly rollup publishes recommendations by multiplying observed success rate by step value and dividing by mean settled cost, with a positive cost floor for free actions. Only sampled steps change recommended position. The signed `admin_brain_learning_v1()` read exposes `rankings` and `candidates`. Candidate evidence comes from the existing E3 cohort and retains the original hold and fix receipts.

**s1693 adoption.** In the existing E3 batch review, an approved matching candidate can carry a `brain_playbook` configuration with `class_key`, the expected active `version` and the recommendation's `week_start`. The gate rechecks the existing E3 evidence, exact class reason, active version and latest ranking before publishing a new version. It logs the approval and result in the existing batch decision and Admin job event. Older versions remain available to pinned gaps.

**s1694 action routes.** Steps reference a typed action and its toolset. Service entries retain scoped input, authorisation, reservation, and settlement gates. The stored-read action verifies active bound course evidence and a successful reader receipt for the exact hash. It returns receipt metadata. C77 registration uses the s1711 service. The plain HTTP and D67 search entries remain pending their service gates.

**s1695 draft playbooks.** Each remaining class has a numbered playbook version, ordered route references, an evidence test and an attempt limit. A C77 source needs the basis-aware proof before registration and application. An existing challenge response is a refusal. The playbook uses verified stored evidence, a separate official source or an authorised structured feed. D56 continues to govern activation. The new versions and steps stay inactive until their detectors, dispatchers and evidence gates are ready.

**s1696 crawl intake.** The existing brain rollup recognises typed challenge, moved-page and on-demand spend evidence. Each completed crawl receipt opens one scoped E3b gap and an audited soft flag. The classifier requires recorded challenge markers and respects robots refusals. Receipt IDs and classifications are retained. Extra toolset dispatch waits for its approval and evidence checks.

**s1698 P0 requalify.** A bounded starter registers the newest eligible AU university draft for each module. The existing workflow dispatcher pins one owned reader job and sends a passing result through the existing D56 gate. A draft version and its hash are pinned independently, so identical mapping JSON keeps the requesting Divinity draft's identity. The workflow records deadline misses and typed refusals for missing evidence, changed versions and service holds.

**s1699 Streams and reporting.** An hourly AU snapshot supplies course and provider denominators plus field counts by registered provider type. Signed Platform Admin reads expose the latest Streams snapshot and onboarding counts from the existing sources. Stream B validates the exact submitted D57 receipts against the canonical provider before publishing. The executive status renderer takes the latest recorded D68 hour and settled spend. The P0 manifest repair checks an exact queued mapping, reviewed evidence hash and owned host before restoring an absent provider slot. It resumes the original manifest-guard hold class, reuses an already completed job for the qualification-copy SQL hold and requests one fresh read for proven fees or intakes cache holds. Each retry retains the previous evidence or job identity.

**s1697 plan and module actions.** Module intake reuses a D63 gap or opens a typed E3b gap for a recent exact draft or a hold cohort above five per cent. The brain works through observations on the pinned version. The D60 step reads the exact provider, module and draft ticket. The next step requires activation of that ticket’s qualified version through D56. D63 needs qualified adoption on the same gap. The existing ledger records the action, attempt, elapsed time, outcome and settled cost. These observations initiate no reader jobs or paid calls; the existing governed engine owns those actions. Additional service routes still require their exact inputs and approval gates.

**COORD-291 signed Admin contracts.** All the controls below require a signed Platform Admin. The existing overview keys remain available. Its `coverage_au` uses the latest s1699 Streams snapshot. `runs_by_state` includes open runs and runs ended in the last 24 hours, excluding sandboxes. `spend_today` takes Firecrawl usage and cap from the vendor budget and gives the Sydney day’s AI ledger spend and the configured platform paid cap. `engine_writes` measures settled distinct engine fee and intake rows against those rows plus changed pilot receipt events, deduplicated where a receipt identifies an engine row. `stalls_found` separates automatic hard stall flags from typed stall reports sent by chats in the last 24 hours.

- `public.admin_brain_exception_decide_v1(p_gap_id,p_choice,p_reason)` accepts `acknowledge`, `escalate` or `dismiss`, with a reason. A duplicate signed decision returns the original audit result. A dismissal removes the item from the decision list while retaining the underlying gap and flag.
- `public.admin_brain_playbook_step_switch_v1(p_job,p_candidate_id,p_class,p_version,p_position,p_enabled,p_reason)` requires an existing evidenced E3 candidate. The E3 decision applies to the active version, records the signed reason, and publishes a new version. Existing gaps retain their pinned version. A pending or unwired action gate cannot be enabled.
- `public.admin_brain_digest_delivery_v1(p_channel)` saves the caller’s `push` or `email` preference, available as `digest_delivery` in the overview. An identical save does not create another audit event. The control records a preference and has no delivery side effect.
- `public.admin_brain_onboarding_v1()` was introduced in s1699 and provides the existing workflow, provider and source-induction counts.

**D69:** S3 runs to Sat 12 Dec 23:00 AEDT, with new lanes AER2 and SCH2.

**D70:** Autonomy screens in the Admin, built by S3-UI (s1720 to s1729).

**Build order:**
1. s1689 D66.
2. E4 remainder: matrix_compare and scholarship compare, so entry and scholarship modules can be switched on.
3. s1710 D67.
4. D68 (DEVC) and the Autonomy screens (S3-UI) in parallel.

Plan and prompts: `claude/s3-week-plan-2026-12-06.md`.

7 December 2026, S3-DEVC, s1730 (D74 D-1, COORD-304, COORD-306, COORD-307 and COORD-20261207-309). The existing rollup dispatcher starts bounded intake batches from seven days of retained reader results. Melbourne, Western Sydney and La Trobe lead the nineteen-provider priority order. An intake requires an active official course link, distinct CRICOS identity, the exact stored page hash and an international date quoted for the reporting year. The native fence fills blank course-year fields and each admitted row carries a row_verified D57 receipt. The checker stops the provider field over the approved 2% invalid share. Qualification uses the first-write baseline for small admitted cohorts and the configured sample agreement. The target is live on deploy and reuses the existing cron. Pilot head da7e9903 passed sixteen local source guards and exact rolled-back migration and behavioural integration 47653266705 (test MD5 1e72146c), including three Canberra intake receipts and the receipt-driven field stop. The production tick and consumer visibility remain to be checked after deployment. The C90 record precedes Pilot rollout and live read-back. Fees and English follow in D-2.

7 December 2026, S3-DEVC, s1731 (D74 D-2, COORD-307, COORD-20261207-309 and -311). The existing dispatcher reads retained official course pages and admits blank 2027 international fee and IELTS rows through their native writers, independent of the provider module baseline. Fees need the printed year, annual unit and AUD amount inside the national range for its study level. The starting bands are observed national 2027 annual fee ranges per study level across AU universities and university colleges, recorded as individual pipeline settings. IELTS needs the printed overall score and a minimum for every component, alongside the native same-evidence course binding. Every admission retains the original quote and SHA-256. The next batch for the same university and field waits for D57. The signed Admin overview now includes the per-university and field funnel with stored, read, proved, admitted, already filled, held by reason and D57-valid counts. The new target is live on deploy and shares the existing cron. Pilot head 8e0a4c06 passed the exact rolled-back integration 47655667569 (30d17790) and four D-1/D-2 source guards. The rehearsal admitted Sunshine Coast Bachelor of Arts at A$30,500 annual and exercised Canberra IELTS 7 in each band after a temporary exact native binding. D57 recorded outcomes for both receipts in rollback. The UniSQ query view remains held until its URL is the exact active official link. C90 deploy follows the D-1 live head. Check the first field counts and D57 outcomes before marking D-2 complete.

7 December 2026, S3-DEVC, s1732 (D74 D-3, COORD-20261207-309). Two consecutive refusals at the same stage and reason for the same workflow scope park the run and open its typed D68 gap. The gap keeps both step and run receipts with the reason, relevant draft, job and held evidence. The requalify starter skips matching parked inputs while the roadblock is open. Changed relevant module inputs and solved roadblocks can return through the existing qualification gates. The existing dispatcher takes the change live on deploy. Pilot d49e268e passed rolled-back integration 47656941517 (test MD5 1736416f), showing one refusal does not park, another scope does not count, the matching second refusal parks, and a repeated read-back reuses the gap. Six D74 source guards passed. C90 deploy follows s1731 and the lower-numbered s1718 migration. Read back the first production park and brain transition.

7 December 2026, S3-DEVC, s1733 (D74 D-4, COORD-20261207-309 and C77). The four registered brain actions use the exact retained fee schedule for year proof, preview, source registration and application. The worker verifies the original SHA-256 and the printed international year and fee unit, then calls the existing C77 service and emits D57 receipts only for confirmed canonical writes. A dedicated target rides the existing dispatcher. Its scope is the three fee schedule roadblock classes and its request path reads stored evidence without a paid fetch. ECU, SAE, Excelsia and ACAP have 144, 42, 36 and 21 courses with older current international fees. The missing active registration produces a typed hold per course and leaves the recorded older fee intact pending a qualified replacement. Combined rollback 47659254771 on Pilot ae6605d9 passed against the calendar dispatcher, including the hold cohorts and the exact source qualification refusal. Eight D74 source guards passed. The worker type-checked with a local substitute for the unavailable JSR edge-runtime declaration, and the production worker’s positive schedule path remains to be verified with an approved source. The Pilot release follows this Admin record and the live s1719 calendar dispatcher.

7 December 2026, S3-DEVC, s1734 (D74 D-5, COORD-20261207-309). Melbourne, Western Sydney and La Trobe keep the first-pass sequence. After a university and field are served, the next eligible scope takes a turn before another batch of the same retained job. The fee queue also gives an initial turn to ready providers with active intakes and no active fee module. The existing D57 read-back fence continues to exclude scopes with an unsettled batch. Pilot fa22bbbd passed rollback 47659046378 (test MD5 19ad0db9). A real candidate in each queue moved behind another ready scope after a first batch was recorded in rollback. Nine D74 source guards passed. The change goes live with the existing dispatcher on deploy. Report the first production pass, typed holds and already-filled rows for the nineteen-provider cohort.

7 December 2026, S3-DEVC, s1735 (D74 D-6, COORD-20261207-311). The existing strict over-two-per-cent D57 cutoff stops the exact batch that crossed it. The read-back opens one hold_rate roadblock keyed to the batch, provider, field and year. The reader records individual held receipt IDs, reasons, hashes and original quotes. Later batches can proceed after the outstanding read-back fence clears. The existing dispatcher takes the change live on deploy. Pilot 76c6ddf8 passed combined rollback 47659879222, test MD5 8646517f, using one synthetic invalid outcome in the exact Canberra batch. The scope, full held source evidence and deduplicated gap read back correctly. Two D-6 source guards passed. C90 Pilot deployment follows s1734 and does not introduce a new cron job.

7 December 2026, S3-DEVC, s1736 (D74 D-7, COORD-20261207-311). A different newer official value for the exact course and field opens one Layer 4 change record. The record retains the incumbent value, its lock and both SHA-bound quotes when available. Older rows with no retained quote have a typed evidence gap. Fee comparisons retain their annual 2027 basis, intake changes use exact campus and printed intake identity, and English changes retain their existing test scope. Catalogue rows stay unchanged while Layer 4 reviews the difference. Pilot 374e3c82 passed rollback 47660344201 (test MD5 3fd7be88) against the production Canberra intake and a newer rehearsal source. One source contract passed. C90 Pilot deployment follows s1735.

7 December 2026, S3-DEVC, s1737 (D74 D-8, COORD-20261207-311 and Charter 10.3). A governed course admission or exact official course capture records Description, Academic Entry, Intakes and Scholarships requests in the same transaction. The existing enrichment planner claims eligible matching scopes under its current ownership and capacity rules. The provider's daily read uses the latest retained Website and Zoho read-backs and counts both-visible courses, admitted courses with no matching visibility, and pending checks. Pilot 961faa7e passed rollback 47661231267 (test MD5 a779565f), including the three Canberra native intake receipts on both surfaces, four deduplicated requests, and a matching enrichment plan hand-off. Two source contracts passed. A plan hand-off records scheduling and still requires the domain reader and downstream read-back to complete. C90 Pilot deployment follows s1736.

7 December 2026, S3-DEVC, s1738 (D74 D-9, COORD-20261207-311). The existing dispatcher checks active official Australian course links on the 72-hour G2 cadence with bounded batches. It uses the owned-document direct reader, exact URL scope, robots rules and challenge detection. The first observation establishes a baseline. A changed observation retains the scoped HTML and SHA, queues the four D-8 native domain intents, then submits fenced text and field reads. The university row-level recipients keep their existing D57 and D-7 decision gates. Other AU scopes still receive the direct check and downstream intent and have a typed hold where the university writer is out of scope. Direct refusals and unproved HTTPS provider links also retain typed reasons. The pre-deploy census found 18,796 official links across 18,170 active courses before host checks, including 116 non-HTTPS links. Pilot 709fa2ce passed rollback 47662740316 (test MD5 c152b354) using an exact Canberra link and a rehearsal page change. Eleven targeted source contracts passed. The worker type-checked with a local substitute for the unavailable JSR runtime declaration. The existing dispatcher takes the change live after s1737.

7 December 2026, S3-DEVC, s1739 (D74 D-10, COORD-20261207-311). The register names the six governed owners and their exact native executors. The course-page fee and the verified and legacy C77 schedule entry points use one provider transaction lock. They retain their existing method, evidence and manual-lock checks. The workflow dispatcher replaces the old MDG daily cycle. All four old scheduled cycles were already ended, its switch was off, and 33 providers had completed a workflow at preflight. The migration deactivates the remaining MDG cron firing and records the exact existing D22 fee and intake retirements with before and after evidence. The schedules, historical records and retention dates remain available. Pilot b9471bad passed rollback 47663205890 (test MD5 c82a1723), including one scope for the three fee routes, disabled legacy scheduling, the live workflow replacement and both validator switches off. Two source contracts passed. C90 Pilot deployment follows s1738.

7 December 2026, S3-DEVC, s1740 (COORD-20261206-293, -295 and -268). D68 retains the exact expected and observed facts, reader and evidence IDs, stored SHA and typed reason for each refused module. The queue maintains one unresolved item per provider and module, resolves it on a passing newer qualification, and projects a stable message ID for the C88 relay consumer. The existing D60 route defers repeated identical refused evidence without another reader call. The 53 fee and intake owners use the COORD-295 overrides. AER2 receives its 14 signed universities, AER the other entry scopes, ENG the English scopes and SCH2 the Australian M–Z scholarships scopes. Pilot 78993d81 passed rollback 47663567361 (test MD5 4eb13ca5) with real Brisbane and Sydney comparison evidence and the UniSQ resolved queue. Two targeted source contracts passed. The owner read model stays private and COORD's existing Git relay import remains the delivery path. C90 Pilot deployment follows the D74 wave.

7 December 2026, S3-DEVC, s1741 (D72, COORD-20261206-296). The existing dispatcher consumes D56 qualifications on a durable 15-minute clock. Fee and intake switches receive a scoped activation record with the previous version, exact proof key and independently measured first-cycle receipts. A strict over-five-per-cent invalid share rolls back only that still-current activation and opens a D68 hold-rate gap. Qualification itself hands off its proof without switching. The manual activation path retains its existing service signature and actor. English, Entry and Scholarships have a typed FIRST_CYCLE_PRODUCER_NOT_DEPLOYED hold until their native writer proves exact receipt attribution. Pilot 74b2b7d1 passed rollback 47664056006 (test MD5 2a1d46b2), including the approved on state, explicit off control, the current-version fence, a first activation with no preceding active version, and the 15-minute repeat guard. Two source contracts passed. Neither validator write switch is part of D72. C90 Pilot deployment follows s1740.

7 December 2026, S3-DEVC, s1742 (DEVC refresh receipts and COORD-20261206-063). All 13 outstanding Deakin fees had post-write E2 actions, a newer acknowledged course refresh and matching amounts and years on both stored consumer projections. The hourly selector had excluded consumer_not_showing, so these outcomes had no scheduled retry. The existing reconciled runner now resumes blocked consumer receipts after an exact E2 request and a newer acknowledgement, within its read-back budget. It retains ordinary rechecks, recovery eligibility and qualification 31. Pilot a6616c3b passed rollback 47665295483 (test MD5 ecc97832). The real 13 receipts all validated on Website and Zoho in that rolled-back run, with no repeated outcomes on the next pass. Two source contracts passed. No production outcome changes are claimed until the scheduled run after deploy. Both validator write switches remain off and the validator fingerprint is unchanged.

7 December 2026, S3-DEVC, s1743 (COORD-20261206-282 and C74). The D57 validator registers the native provider-minimum entry matrix receipt. It requires the exact provider.small workflow, active provider and matrix row, its native matrix run and qualified source, and the verbatim quote and SHA from the retained official page. A receipt with a foreign provider, altered hash or held input remains held. The native validator read-back and the separate scoped provider publication stage retain their roles. Pilot 0877957e passed rollback 47665547437 (test MD5 68a6cd20) through both the validator and the released provider.small validation entry point. Two source contracts passed. This release changes the validator fingerprint. COORD needs to run the existing governed qualification after deploy. Both validator write switches remain off.

7 December 2026, S3-DEVC, s1737 addendum (COORD-20261207-321). An active native official-link change reopens only the D74 disposition for the same retained URL and row. The existing provider rotation rechecks that signed source through the usual row admission and D57 gates. A missing reader identity can use only a unique active course CRICOS printed in fenced retained text, with the same captured SHA on the active link. Exact link revisions, the original hold and each replay result remain recorded per university. A changed query URL, a title alone and a mismatched SHA did not queue or prove a recheck. Pilot 6456d233 passed rollback 47666786680 (test MD5 7b068bac). The existing Canberra intake cleared its test binding hold as already filled without a duplicate write. Four source contracts passed. Native official-link binding remains with BUILD and LINK.

7 December 2026, C90 allocation correction (COORD-20261207-320). BUILD owns s1740 through s1744. DEVC remains allocated s1733 through s1739 for D-4 through D-10. Earlier DEVC planning records #1698, #1699, #1700 and #1701 used provisional identifiers now reserved for BUILD. The refusal-routing, D72, acknowledged-refresh and C74 candidates remain rehearsed on their isolated branches with no Pilot release pull requests or deployments under those identifiers. Apply the next assigned DEVC range before opening their Pilot release pull requests.

7 December 2026, S3-DEVC, s1744 (COORD-20261207-323 and COORD-20261206-293). The assigned s1744 release carries the refusal routing rehearsed in Admin #1698 under a provisional number. Exact refusing cases become one pinned provider and module owner item, with the reviewed C88 delivery path. An unchanged refusal fingerprint prevents another reader call for the same or a later version. Pilot c61195f8 passed the exact assigned rollback 47667721110, test MD5 4eb13ca5, and two source contracts. C90 Pilot deployment follows the existing s1742 and s1743 candidates.

7 December 2026, S3-DEVC, s1745 (COORD-20261207-323 and D72). The assigned s1745 release carries the native fee and intake auto-switch rehearsed in Admin #1699. It now checks for a passing qualification of the live validator before taking its 15-minute slot. The narrower English, Entry and Scholarships first-cycle producer hold remains visible, with the existing manual D56 service preserved. Pilot 129ca53e passed assigned rollback 47667815266, test MD5 2a1d46b2, and two source contracts. The existing s1743 post-deploy qualification is a dependency for D72's first production slot.

7 December 2026, S3-DEVC, s1746 (D74 international view, COORD-20261207-322). An exact official course URL with a domestic studentType query remains held as DOMESTIC_VIEW_SELECTED in the fee, intake and English proof routes, even when a signed reader marks the document international. A fragment or a similar substring does not establish a domestic selection. Three Murdoch intake observations had the conflicting reader flag and had made zero admissions at preflight. Pilot 54579472 passed exact rollback 47667973131, test MD5 c80edc62, using the retained Murdoch evidence and a matching reader flag. One source contract passed. This is an upstream field proof change and does not alter the validator fingerprint.

### s1747 — D74 downstream intents from native official-link receipts (COORD-321, Charter 10.3)

The native `course_link_update` action now queues Descriptions, Academic entry, Intakes and Scholarships from the same transaction as an active official link receipt. It requires the `pilot_write_v1` contract, exact course and current link URL, and the stored artifact whose SHA, source URL and identifier match the active link and receipt. One set of four intents is retained for each link and SHA. The same private trigger retains the existing D74 field-admission behaviour and recovers previous active D74 admissions. The existing planner consumes the intents. Canonical fields, validator fingerprint, validator switches and the dispatcher schedule are unchanged.

Read-back before release: 224 native official-link receipts in seven days, with zero matching downstream intents since D-8 at the 02:46 AEDT check. Rolled-back CI 47669565345 (test MD5 `2896c88b`) used QUT receipt 110850 to prove four atomic, deduplicated SHA-bound intents, three refusals for malformed proof, and recovery from Canberra intake receipt 112047. Both source guards passed on `6a955832`. Rollout checks the private trigger, historical active D74 intents and the first new native link receipt after deployment.
