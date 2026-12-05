# GlobalED v7.2: engine once, configuration everywhere else (D61), and a self-sufficient, resilient, self-improving platform (D62)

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
