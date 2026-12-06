# Engine once, everything else is configuration: D61, D62 and D63 design (v0.2)

S2-Build, 6 Dec 2026, 10:42 AEDT (database clock). In answer to COORD-20261206-222 (D61) and COORD-20261206-223 (D62), after COORD-20261206-220 (university run part 2).
Status: **v0.1 recorded (admin #1652). v0.2 (11:14 AEDT, database clock) adds D63 (COORD-20261206-224) as E3b and records the answers in COORD-20261206-226.** E1 is in build.

## 1. What the Platform Admin asked for

- Readers, workers and schedules are configured in the platform, not shipped in releases (D61).
- A new country or university starts its whole chain by itself. The toolset decides only how soon and at what scale.
- The platform is self-sufficient, resilient and self-improving, and each goal has a measure (D62).

## 2. What the platform has today (live figures, 6 Dec 2026 10:39)

| Piece | Today | Role in this design |
|---|---|---|
| `rollup-scheduler` + `pipeline.rollup_targets` | 41 targets run from 1 cron job; 21 active cron jobs in all | **The only scheduler.** Every new job is a target row, so the cron count stays fixed. |
| `pipeline.platform_toolsets`, `platform_toolset_settings` | 9 toolsets (firecrawl, openrouter, pipeline, …) | The scale and speed controls. |
| `pipeline.country_lane_capability`, `country_lane_runtime` | Token buckets per country and lane | Throttle on runs, pages and credits per hour. |
| `pipeline.uni_adapter_mapping_versions`, `mapping_module_state`, `mapping_module_qualifications` | 29 active modules (fees, intakes) across 17 universities | The reading rule per university = a spec row (already data). |
| `mdg_cycle_*` functions, `pipeline.mdg_cycles` | The daily cycle: start → bursts → evaluate → admit → step | The read, admit and validate machinery, reused as stage kinds. |
| `pipeline.university_runs`, `university_run_steps`, `university_site_maps`, `university_fetch_plans` | Runs stop at `planned` (no fetch, read or dispatcher) | Becomes the run table for every workflow. |
| `pipeline.university_api_sources`, `university_api_requests` (s1678) | Carleton: 1,572 requests | API plan rows: a second kind of plan row. |
| `pipeline.layer1_source_inductions` + declarative runner | Layer 1 onboarding | The country chain's first stages. |
| `pipeline.prompt_templates` | Registry with versions (s553) | AI prompts change only by registry version. |
| `pipeline.fee_schedule_registrations` | Fee lists as rows | Already configuration. |
| Health jobs: `platform-health`, `health-hourly`, `reader-silent-sweep`, `ondemand-crawl-stale-close`, `lessons-hold`, `mdg-evaluate` | Separate cron jobs | Detectors that feed the one reconciler (D62.2). |

## 3. D61: the engine

### 3.1 Four new tables, two widened

1. **`pipeline.workflow_templates`**: one row per template version: `template_key` (for example `university.standard`, `country.onboard`), `version`, `scope_kind` (country | university | source), `state` (draft | active | retired), `cadence_setting` (a G2 setting key, for example `workflow.university.cadence_days` = 7), `toolset_key`, `reason`.
2. **`pipeline.workflow_stages`**: the ordered stages of a template version: `template_key`, `version`, `seq`, `stage_kind` (a fixed set, §3.2), `config` jsonb (thresholds and options, for example `{"min_plan_coverage_setting":"university_run.min_plan_coverage"}`), `toolset_key`, `on`, `max_age` (the dead-man limit for D62), `time_budget_setting`.
3. **`pipeline.module_registry`**: one row per reader module: `module` (link, fees, intakes, english, entry, description, scholarships), `fields` jsonb, `compare_kind` (§3.3), `admit_target` (the table and columns a pass writes, and the receipt contract the validator judges by), `qualify` jsonb (agreement, coverage and sample thresholds, or the setting keys that hold them), `reader_route`, `state`.
4. **`pipeline.recovery_rules`**: D62.2, §4.
- **Widened `pipeline.university_runs`** (kept, not renamed): new columns `template_key`, `template_version`, `scope_kind`, `scope_id`, `stage_seq`, `next_at`, `lease_until`, `attempts`. A university run is a row with `scope_kind = 'university'`. Country and source runs use the same table, so one dispatcher reads one table. `provider_id` stays for the university scope.
- **Widened `pipeline.university_fetch_plans`**: `kind` adds `api`, with the API request id beside it, so s1678's requests and site-map rows are one plan.

### 3.2 Stage kinds: the fixed set of engine code

Each stage kind is one function `security.workflow_stage_<kind>_v1(run, config)`. It returns `done`, `wait` or `held`, with `n_in`, `n_out`, `n_unchanged`, `n_held`, `held_by_reason` and `credits`, written to `university_run_steps`. Each kind wraps what exists:

| Stage kind | Wraps |
|---|---|
| `discover_sources` | `layer1_source_inductions` (AI-built parser spec through the prompt registry) |
| `register_load` | the declarative Layer 1 runner |
| `site_map` | `ondemand_site_map_v2` (all hosts, course area) |
| `plan` | `svc_ondemand_site_map_store_v1`, bound links, university API requests, then `university_run_plan_gate_v1` |
| `fetch` | `ondemand_page_capture_v2` in batches. Tier 1 ($0 direct read, cookie where the plan row has one) first. Tier 2 only within the US$5 a day cap. An address captured within `fetch.skip_unchanged_days` (7) is skipped (D58). |
| `read` | one reader burst per active module in `mapping_module_state` ∩ `module_registry`, on the run's stored set, bound to the intended build |
| `admit` | the `mdg_cycle_admit_v1` path (D57) with C23 receipts; holds by reason |
| `validate` | validator v11 against `module_registry.admit_target` |
| `publish` | the existing publish and read-back (Website v3, additive) |
| `report` | rolls the steps into `university_runs.report` |

New kinds (for example `requalify`, §5) are engine releases. Everything per university, country or field is rows.

### 3.3 Compare kinds: also a fixed set of engine code, chosen per module row

`amount_basis` (fees: annual × full-time years, C44/C77), `date_calendar` (intakes: Rule B, calendar), `band_compare` (english, C80), `matrix_compare` (entry), `text_supported` (descriptions), `link_identity` (links). `qualify_v2`'s per-module branches move behind these kinds. Thresholds come from `module_registry.qualify`.

### 3.4 One dispatcher, one starter: both rollup targets, no new cron job

- **`workflow-dispatch`** (rollup target, every 2 minutes; time budget `workflow.dispatch_tick_seconds_max`, the s1666 pattern). It leases open runs whose `next_at` has passed, runs the current stage's kind with the template's config, and moves `stage_seq` on `done`. It sets `next_at` on `wait` and records the reason on `held`. It reads tokens from `country_lane_runtime` before each heavy stage, so the toolset is the only throttle.
- **`workflow-start`** (rollup target, hourly). For each active template and each scope with work, for example a university with an active module, it starts a run when the last one is older than the cadence setting. Starts are staggered by a hash of the scope id and capped by `workflow.max_open_runs`.
- `mdg-daily-cycle` becomes the `read → admit → validate` part of `university.standard`. It is switched off when Monash and one more university have run end to end (Decision 260: the old way is retired in the same change, `retiring` in the component register).

### 3.5 Tonight's hard-coded pieces that become rows

| Hard-coded today | Becomes |
|---|---|
| Module literals `'fees'`, `'intakes'` in `mdg_cycle_module_plan_v1`, `mdg_cycle_start_v1` `job_domains`, the admit gate | `module_registry` rows |
| `qualify_v2` per-module checks (fee basis, intake calendar, sample verdicts) | compare kinds + `module_registry.qualify` |
| `mdg-daily-cycle`, `mdg-evaluate`, `lessons-hold` cron schedules | template cadence and rollup target rows |
| Plan gate threshold, plan kinds | `workflow_stages.config` (the threshold stays the setting it already is) |
| Carleton in the s1678 migration | already rows (`university_api_sources`); future sources by the register function, no release |
| Validator non-write actions (s1667 setting) | derived from `module_registry.admit_target` |
| Lifecycle action names (C86) | a reason and action code table shared by receipts and rules |
| D60's "switch the build when all pass" | a `requalify` stage + setting `cycle.intended_reader_build` |
| Pre-merge and deploy checks done by hand tonight | release record rows + the verifier (§4) |

## 4. D62: resilient and self-improving

### 4.1 Resilient: every stall found and recovered without a chat

- **Dead-man rows.**
  - Jobs already carry `expected_ms` and `last_*` in `rollup_targets`. Add `max_age` and `stalls_24h`.
  - Stages carry `max_age` in `workflow_stages`.
  - Cycles and runs are judged from their own timestamps.
- **One reconciler** (rollup target `reconciler`, every 5 minutes; time budget):
  - It reads the dead-man state and the existing detectors' output (`platform-health`, `reader-silent-sweep`, `ondemand-crawl-stale-close`).
  - It applies `pipeline.recovery_rules`: symptom → action kind from a fixed set (`re_step`, `settle_clean`, `release_lease`, `cut_batch`, `retry_deploy_check`, `raise_flag`), with `max_attempts`.
  - Anything it can't recover raises a hard flag with the cause.
  - Tonight's six stalls each map to one rule.
- **Deploy verifier**: `pipeline.release_records` (version, migration head, function md5s, edge versions). After each Deploy on merge, a verify target compares live with the record; a mismatch is a hard flag (s1673). The admin record patch carries the release record, so the record is written once.
- **Time budgets**: every heavy tick reads a `*_tick_seconds_max` setting.
- **Error budget per country and lane**: columns on `country_lane_runtime`. A breach pauses new activations only, never fixes (PA-019).

### 4.2 Self-improving: lessons become configuration

- **Rule candidates**: `lessons-hold` writes holds above 5% per university into `pipeline.rule_candidates` (action code, reason code, evidence, before and after). A fix applied the same way `rules.promote_after` (N) times is proposed as a versioned rule. The Platform Admin approves the batch, and it then runs as configuration (PA-013, PA-015).
- **Drift canary**: `pipeline.module_golden_pages` (module, provider, evidence, expected). A weekly `canary` template re-reads them. A failure holds that module's writes for that university and opens a lane item.
- **Recipe library**: `uni_adapter_mapping_versions` gains `site_fingerprint` (platform and template markers from the stored pages). The `plan` stage tries an accepted mapping with the same fingerprint first, at no cost.
- **Prompt and model re-qualification**: a scheduled `requalify` run through the prompt registry only (s553).

### 4.3 Measures (DEVC owns the read)

- Self-sufficient: the engine's share of field writes (24 h baseline 1,213 engine-read against 5,061 hand receipts, about 19%), and person-touches per 100 courses and per university onboarded.
- Resilient: stalls found by the platform against stalls found by a chat (target: none by chat).
- Self-improving: rules promoted per week, recipe reuse rate, and the share of holds closed by rules.

## 4.4 D63: the self-piloting engine (E3b, on the same tables)

When no existing configuration or reader solves a gap, the engine runs a pilot of its own.

- **Gap register:** `pipeline.gap_register` (gap kind, scope, field or module, evidence, opened_by, state open | planned | approved | piloting | adopted | rejected | closed). Rows come from:
  - coverage gaps (a field missing for a university or country);
  - holds above 5% with no rule (`lessons-hold`);
  - `pipeline.counsellor_feedback` and the inbox data-gap kinds;
  - a new country or source class;
  - drift-canary failures;
  - reconciler give-ups.
- **Stage kind `ai_plan`:**
  - A pinned model goes through the gateway. Page text is fenced (`fenceUntrusted`), and the request sets `data_collection: deny` (s811).
  - It works over the stored evidence and a small sample, and writes one plan into `pipeline.ai_improvement_proposals` (with `ai_proposal_events`).
  - The plan holds: the need (spec version, rule, source, or a new engine kind), the steps, the estimated AI and Firecrawl cost, the time, the expected gain, the evaluation set and the acceptance criteria.
  - The planning call is capped by a setting (`engine_pilot.plan_cost_cap_usd`).
- **Approval as a job:**
  - `pipeline.admin_job_kinds` gains `engine_pilot_approval`, one item in the existing approvals inbox showing the cost and time. The Platform Admin approves, adjusts or rejects it.
  - Nothing runs or spends before approval, except the capped planning call.
- **Sandbox run:**
  - An approved plan starts a run with `university_runs.sandbox = true`: the same dispatcher and stage kinds, but `admit` and `publish` write nothing to the catalogue.
  - It qualifies against the plan's acceptance criteria.
- **Adoption:**
  - A passing plan's output is spec or rule rows (a mapping version, a rule, a source), switched on through the D56 gate.
  - Only a plan whose need is a new engine kind becomes a release request.
- **Freshness and intelligence:**
  - Cadence rows come from freshness rules: field windows, publishing windows, and the rollover runbook PA-017.
  - Intelligence templates (new sources, changed pages, new courses, regulator changes) feed the gap register.
- **Measures (DEVC):** gaps opened and closed by engine pilots; days from gap to plan to adoption; estimated against actual cost.

## 5. How the held items fit

- **D60 (s1674) reader build**: C83, C79, FIB-028 and FIB-037 stay container code. They are engine fixes, and their settings arrive through job settings, not code. The requalify-and-switch job becomes the `requalify` stage kind in a `reader.build` template.
- **English compare (C80)**: the `band_compare` kind. **Entry module (C76)**: a `module_registry` row using `matrix_compare`.
- **Scholarship component and edition compare** (S4-SCH, ACU v3 draft): a compare kind in E4, beside `band_compare` (ENG, 14 drafts waiting) and `matrix_compare` (AER).

## 6. Build order

Engine release E1, rehearsed on Monash run ded2c7b7 (fees and intakes v7):
1. The four tables, the two widenings, and seed rows: `university.standard` with stages plan → fetch → read → admit → validate → publish → report, and registry rows fees and intakes.
2. Stage kinds plan, fetch, read, admit, validate, publish and report, wrapping the existing functions. No per-university code.
3. Rollup targets `workflow-dispatch` and `workflow-start`, catalogued (G1), with settings for cadence, open runs and the tick budget (G2).
4. Rehearsal: run ded2c7b7 through the dispatcher, rolled back, with figures per step.

Then:
- **E2**: dead-man rows, recovery rules, the reconciler, release records and the verifier.
- **E3**: rule candidates, golden pages, fingerprints.
- **E3b (D63)**: gap register, `ai_plan`, `engine_pilot_approval`, sandbox runs, adoption, freshness cadence and intelligence templates.
- **E4**: compare kinds for english and entry, the requalify kind (D60), and moving the country chain onto `country.onboard`.

Cron stays at 21 active jobs: every new job is a rollup target.

## 7. Answers (COORD-20261206-226, 10:48 AEDT)

1. `university_runs` is generalised: one run table for every scope, no second table.
2. Cadence 7 days and 3 open runs per country, both settings (G2) with a label, range, unit and `used_by`.
3. `mdg-daily-cycle` retires automatically once two universities have run end to end and the reconciler is live: that change marks it `retiring` and switches it off (Decision 260).

s1681 (Pilot #2004) supplies the missing E2 release manifest and its own migration record. The reconciler checks both on its existing cadence after deployment.

s1682 (Pilot #2005) records qualifying holds in `pipeline.rule_candidates`. The `pipeline.lesson_rule_proposals` view counts distinct resolved holds with a linked, evidenced before-and-after change. The threshold comes from `rules.promote_after`.

6 December 2026, S3-BUILD. Pilot #2006, s1683. The release verifier checks each recorded migration and the latest applied owner of each function. Superseded hashes remain in the audit history. Rollback rehearsal 47601401026 passed on 762a9171. The behavioural cases passed in 47599637660. The s1682 and s1683 guards passed with s1682 on main. COORD owns the admin-first merge.

6 December 2026, S3-BUILD. Pilot #2007, s1684. The Platform Admin can review evidenced lessons in batches under rules.review_batch_max. Each approved decision uses a mapping activation through D56, an existing E2 recovery rule or a governed setting change with a reason. Rehearsal 47601369313 passed on df3b38d1. Rolled-back cases in 47600495143 and three local guards cover the decision boundary. COORD owns the admin-first merge.

6 December 2026, S3-BUILD. Pilot #2008, s1685. The weekly sandbox template checks reviewed golden pages against fresh, fenced reader output. Drift holds the affected university and module at the catalogue write fence and opens a flag. A passing reread releases its hold. The plan stage tries accepted first-party site recipes on stored, checksummed text and saves compatible patterns in a draft. No institution-specific fixtures or mappings accompany this release. Rollback rehearsal 47602448898 passed (1e3a18da), behavioural cases 47602471238 passed and 31 local guards passed. COORD owns the admin-first merge after s1684.

6 December 2026, S3-BUILD. Pilot #2009, s1686. The hourly rollup registers evidenced gaps for E3b. The deterministic URL-pattern candidate accepts a plan-gate failure only when every missing linked course falls outside the pattern. It reads the current mapping and owned bound links, then tests the entire observed delta. The approval, draft qualification and D56 adoption workflow is still in BUILD. Migration rehearsal 47602919388 passed (7f9f40a1) and behavioural cases in 47603001250 passed. Thirty-three local guards passed. COORD owns the admin-first merge after s1685.

6 Dec 2026, S3-BUILD, s1687, Pilot #2010. D63 adds a capped, pinned plan through the private gateway, a deterministic zero-cost URL-pattern plan, signed Platform Admin review and a stored-evidence sandbox. Adoption checks D56. Exact rollback 47611935136 passed at bb2b5ece with migration MD5 prefix 76d31126. Behavioural rollback 47611940372 passed (de8b7144). After the s553 guard identified a registry read in the first candidate, the gateway took exclusive ownership of the runtime prompt and the registry retained one versioned audit copy. The revised s553, s1687, UI and SOP checks passed (19 tests). Platform Admin SOP 2.84 and the UI map record the review step. Verify the callback, private model gateway and dedicated planning bridge on deployment.

6 December 2026, S3-BUILD. Pilot #2011, s1688. English qualification now compares each admitted course/test receipt with a fresh read on the reviewed mapping and build. The service calls svc_module_compare_submit_v1 with module english, then uni_adapter_mapping_qualify_v2 with baseline english on the completed job. D56 verifies the current cohort and thresholds before activation. Unproved or mixed-test passages remain held. The exact rollback 47615969134 (4fe6f007) and behavioural rollback 47615975817 (0f3b77ed) passed at e65086dc. Twenty-five local guards passed. COORD records and merges s1687 before s1688. Entry and scholarships follow the D66 sequencing in COORD-252.

6 December 2026, S3-BUILD. D66, s1689, Pilot #2012. The adapter source watchlist reconciles remote subscriptions against the weekly Firecrawl credit allowance. Each signed, archived change starts the applicable scoped university workflow. Fee apply checks the preview hash. Intake requalification uses the registered calendar. A directory change starts a fresh map and plan. A changed course page uses D57 on its own bound evidence. English, entry and scholarship module pages hold at admission until their governed writers exist. Platform Admin SOP 2.85 covers silent watches. Exact rehearsal 47622851019 passed at b3306a6e (56b47aa0). Behavioural rollback 47622856905 passed (b3dc1d18), and 37 local guards passed. The two preceding releases are live and verified. COORD records this release before authorising Pilot automerge. After deployment read back the webhook, fee reader, source counts, active watches and budget.

6 December 2026, S3-BUILD. Pilot #2013, s1711, D69 and COORD-274. Entry and scholarship mappings qualify through D56 against fresh fenced reads of independently admitted matrix rows and reviewed award receipts. The comparisons preserve course headings, credential columns, award components, editions and publication holds. Fee schedule registration uses the nonce-authorised fee reader in register_source mode with the complete configured schedule and a retained evidence path. It checks matching provider and SHA-256, compares same-year international tuition, applies C77 to sub-year courses, and requires at least 95% agreement before recording a source, qualification and audit event. A retry reuses the existing decision. The release writes no course fees or module activations. Migration 20261213127500 at aa4aae13 follows deployed s1692. Exact rollback 47630599996 (e88974ae) and behavioural rollback 47630617980 (8b8a3f5f) cover the C77 conversion, wrong amount, duplicate code, first registration and retry. All 70 targeted tests passed, including the s1691 and s1692 guards. Under C90, BUILD merges this record before authorising Pilot automerge. After deploy, read back the s1711 verifier and fee-schedule-etl, then hand the qualification paths to the domain lanes. D67 s1710 follows.

6 December 2026, S3-BUILD. Pilot #2021, s1712 (COORD-285). The workflow validates the persisted C23 decision of its own ended cycle. A missing or negative decision holds. All seven eligible held runs become due on deployment. The existing dispatcher raises a hard flag and opens one D68 stall roadblock per stage error held over the configured ten minutes. Exact rehearsal 47635472615 (2b654c67) and behavioural rehearsal 47635479544 (334b7fae) passed in rollback, including a failed decision, normal dispatch and idempotent roadblocks. Twenty targeted tests passed. C35 record before the Pilot merge, under C90. No additional cron or paid calls.

6 December 2026, S3-BUILD. Pilot #2025, s1714, from the COORD-285 stage-error detector. UQ College's standard run stopped on five HTTP addresses at fetch. The engine records each invalid-address refusal on the plan, retains the original address and continues to the next item. Unrelated errors keep their normal handling. Rollback on run 7698d644 recorded five typed refusals, preserved its four stored pages and advanced the workflow. Exact rehearsal 47638658183 (d295c4c9) and behavioural rehearsal 47638681167 (e8a54dc9) passed. The combined local run passed 26 tests. C35 record before the Pilot merge under C90. No new cron or vendor spend.

6 December 2026, S3-BUILD, s1713 (Pilot #2030, COORD-282/286). The provider.small workflow ranks active Australian non-university providers, classifies retained policy pages, and processes fees, dated intakes, English and native entry through registered admission, D57 validation and provider/field publication batches. The pinned, fenced fallback has a one-use claim, cost ceiling and independently checked quotes. Startup requires both deployed runtime acknowledgements. Unpublished courses receive typed holds. Entry publication requires a registered matrix target and missing hosts await D67. The exact rollback 47644775605 passed at 504c5f43 (ef07c0bf). Behavioural rollback 47644644073 passed (e4892de4), and 20 local guards passed. Existing rollup capacity is used. No new cron job.

6 December 2026, S3-BUILD, s1713 release addendum for Pilot #2030. Rollback 47645579266 (ce1ae9b7) verified a served fee through admission, D57, an acknowledged publisher revision and both v3 consumers. With unchanged snapshot hashes, the workflow requests a revision only after all receipts in the field pass their canonical checks and both consumers already show the values. It then runs the D57 validator again. Pilot f1550bda passed the exact SQL rehearsal 47645674971 (bb546de3). The earlier unpublished-course hold remains covered.

6 December 2026, S3-BUILD, s1715, Pilot #2031 (COORD-294). The monitor webhook retries a delivery when the database does not return a durable receipt for every in-scope event. A bounded, read-only inventory compares the remote registration with the expected URLs, callback, event types, active state and UTC schedule. At the first investigation, 20 acknowledged monitors covered 51 URLs. The latest of 55 historical receipts was 29 November at 16:21:29 UTC. The first weekly cycle following registration is due Monday 7 December at 03:17 AEDT. Fourteen local guards passed. Exact forced rollback 47647772845 (1a9a70b6) and inventory cases 47647779216 (e360c76f) passed after s1713 deployed. The existing dispatcher handles the inventory. No new cron or crawl was added. C90 requires this admin record to merge before Pilot automerge.

6 December 2026, S3-BUILD, s1710, Pilot #2032 (D67, COORD-262). The engine validates a missing provider website from retained register, institutional and course evidence. Hard conflicts trigger further checks. The soft route requires two independent sources and the configured acceptance score. Budget or service refusals remain operational holds. Cases that exhaust both English search forms and register checks are grouped into a daily exception digest. The resolver proposes a course-directory source and saves a mapping draft under the existing activation gate. Weekly precision uses fresh downstream course evidence. The logged service bounds weight revisions to one point inside the configured baseline. Exact rollback 47649094862 (e83e93c0) and scenario rollback 47649097023 (c3485175) passed after s1715 deployed. Eleven local guards passed and worker type check 47648660704 passed. Verify accepted hosts, evidence, spend and crawl roots in production after C90.

6 December 2026, BUILD, s1717, Pilot #2033. Two successful one-credit Firecrawl maps stalled in provider policy classification with SQLSTATE 57014. The engine retains each returned URL list before classification, checks ownership once per distinct host and retries the original stored result through the catalogued site-map-store-retry rollup. It also upgrades registered HTTP website addresses to HTTPS crawl transport under the existing ownership rule. The 5,000-URL behavioural rollback 47651863200 passed (7eee9968), including refusal of an alternative URL list, off-site exclusion and settlement idempotence. Exact rollback 47651856556 passed (8b18858e). The earlier two map bodies were not retained locally. Six of eight map reservations had settled at the read-back. The deployment and first production recovery remain to be verified.

7 December 2026 AEDT, BUILD s1718, Pilot #2036, migration 20261213144600. The eight mapping_incomplete actions build university drafts from retained or directly fetched official pages. Onboarding and a daily rollup use the same provider-scoped completeness read. The native D74 row verifier owns admissions and D56 owns activation. Nine signed page fixtures covered ECU, La Trobe and Melbourne. The exact rollback passed in 47656418872 and the behavioural rollback passed in 47656425650. Twelve local guards passed. Production counts follow deployment. C90 records this release before the Pilot merge.

7 December 2026, BUILD, D73 (s1716), Pilot #2038. COORD-317 carries Platform Admin approval for a sample and then coverage across Australian universities. The first field reader works on 2027 international fees with a printed unit, dated intakes and English requirements. It prioritises the eleven named universities, then the fees-off cohort. Each course uses retained official evidence and signed page text. Each field needs independent sample agreement before wider coverage. D74 owns row admission. At release preparation the dedicated pin had no individual qualification and D73 had spent US$0. C35 requires this record before Pilot deployment.

7 December 2026, BUILD. B-3a s1719, Pilot #2039. Four calendar_missing steps look up the owned calendar, read its retained bytes, extract edition-specific teaching starts and verify the native Rule B decision. The receipt must match provider, year, approved proposal, source URL and hash. Gaps wait for native approval. Daily discovery and a five-minute mapping and calendar work target share the existing rollup dispatchers. Rehearsal 47658544250 rolled back the migration, and behavioural rehearsal 47658826709 recorded the source lookup and refused conflicting dates and scope. Two local guards passed. Production decisions and costs require a live read-back after deployment.

7 December 2026, BUILD s1740, Pilot #2045. D73 reserves the 19 named universities within the 200-page sample. A missing reference keeps its provider's position open. Per-field expansion requires completed independent measurement. The Platform Admin qualification binds the exact model, deployed prompt version and verified digest. The corrected release issues no approval on the Admin's behalf. C90 allocation is recorded in admin #1702.

7 December 2026, BUILD s1741, Pilot #2046. The page_moved playbook enables map, course_code_filter and course_relink on deploy. La Trobe and Western Sydney share the first wave. A retained, mapped, owned international course URL must prove the target edition and a unique course CRICOS. Existing maps and signed reader requests are reused. The native official-link writer publishes and validates a D57 receipt. DEVC s1737 owns the subsequent D74 row reconsideration. Unproved and domestic pages stay held.

7 December 2026, BUILD s1750, Pilot #2045. COORD-322 supersedes COORD-320 and the provisional BUILD s1740 record. D73 reserves the full 19-provider sample, binds the Platform Admin decision to the single deployed gateway model and prompt version, and records its source-verified digest. The shadow registry is audit-only. A signed individual qualification and independent field measurement remain required. Numbered rehearsal 47668523154 passed (19b09fef).

7 December 2026, BUILD s1751, Pilot #2046. COORD-322 supersedes COORD-320 and the provisional BUILD s1741 record. The page_moved playbook enables all three registered steps at deploy. The exact stored URL, signed course CRICOS, target edition and international status precede the native writer and D57. The D74 consumer owns row rechecks. Earlier behavioural rollback passed (6c979ee9). Numbered rehearsal 47668532026 passed (2b451c4a).
