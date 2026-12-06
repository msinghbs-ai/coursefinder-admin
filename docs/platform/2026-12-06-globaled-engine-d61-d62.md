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

## 8. Progress and later decisions (version 1.1, 6 Dec 2026, 17:05 AEDT)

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

6 December 2026, BUILD. D66 release s1689 is in Pilot #2012. An authenticated, archived change attaches the matching source uses to the workflow dispatcher. The release tracks each remote acknowledgement, checks weekly Firecrawl credits and flags overdue deliveries. Courses use their own bound evidence and D57. Module-specific admission stays held for a missing governed writer. The exact and behavioural rehearsals passed in runs 47622851019 and 47622856905.
