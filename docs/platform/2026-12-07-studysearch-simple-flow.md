# StudySearch simple flow v1.2: one engine, everything else is configuration

COORD, 07 Dec 2026 08:40 AEDT. Platform Admin, 08:22: "Read what university, find website, crawl website map, find courses and other documents, scrape and admit data. Blockers can be thousands: develop plugins, readers and adapters, not reprogramming or PRs." This document replaces every earlier per-university build plan. Live figures were read from the database at 08:25 to 08:35.

## 1. The rule you can hold COORD to

| # | Commitment | How you can check it |
|---|---|---|
| 1 | A university is never a code change. Everything that differs between universities lives in rows: its **adapter** (mapping version), the **readers** it uses (registered reader versions), its **sources** (site map, fee schedule, calendar) and its **settings**. | Any pull request, migration or release number that names one university breaks this rule |
| 2 | A blocker is solved by a **plugin**: a brain playbook row that reuses an existing action (fetch, map, find, read, relink, calendar, schedule, draft, qualify). A new blocker class is a new row, not code. | `pipeline.brain_roadblock_classes` and `pipeline.brain_playbook_steps` grow; the migration list does not |
| 3 | Engine code changes only for a **generic defect** that blocks every university's configuration. COORD names each one, with live evidence, one at a time. | Each one appears in section 5 with its evidence and owner |
| 4 | Every gate is listed in section 4, with its live count. A row is never held by a gate that isn't listed. | `pipeline.d74_row_dispositions.reason`, `workflow_requalifications.result->>'hold'`, `university_runs.report->'held'` |
| 5 | The pending-university table (section 3) is refreshed at every check, stage by stage, from live data. | The per-university funnel screen (U-2) shows the same figures |

## 2. The flow: 8 stages

| Stage | What happens | Driven by (configuration, not code) | Output | Plugin when it breaks |
|---|---|---|---|---|
| 1 University | Take the university from the official register (CRICOS, TEQSA) with its courses and CRICOS codes | Register import | Provider and course rows | `registration_row` |
| 2 Website | Find and validate the official website | Provider `website`; register; search | Verified https root | `missing_website`, `bad_crawl_root` |
| 3 Site map | List every URL on the site | `university_site_maps`, `site_map_sources` (first-party sitemap first, $0; paid map only if needed) | URL list with provenance | `map`, `first_party_sitemap` |
| 4 Find | Classify URLs: course pages (international view), fee schedules, academic calendar, English policy, entry, scholarships | Adapter `url_pattern`, `page_view`, `sources` | Planned fetch list per document kind | `derive_url_pattern`, `official_source_lookup`, `fee_schedule_lookup`, `calendar_lookup` |
| 5 Scrape | Fetch and store every planned page and document, fingerprinted | Fetch plans; Tier 1 HTTP first, Tier 2 paid within settings | Stored evidence (SHA-bound) | `fetch_planned`, `stored_read` |
| 6 Read | Turn stored pages into field values with exact quotes | Adapter `patterns`, `fee`, `calendar`, `english`, `entry` blocks; registered readers (HTML table, accordion, PDF cells, page text, AI quote reader) | Candidate rows with quote and page hash | `mine_patterns`, `reader_gap`, `save_draft` |
| 7 Prove and admit | Check each row on its own evidence and admit it | D74 row proof; settings for thresholds | Admitted row with receipt, or a held row with a reason | `qualify_by_row`, `course_relink`, `calendar_missing` |
| 8 Publish and monitor | Serve to Website and Zoho; watch the page; re-read on change | Provider Published switch; monitor cadence setting | Live data; change events | `page_moved`, source-change review |

## 2a. Where each step runs (added in v1.1, 07 Dec 14:45; decision D82)

v1.0 listed the stages but not where each job runs, had no page-text step, and did not record that the old Supabase lanes had been paused since 3 Dec. This section fixes that. Rule (Platform Admin 14:41, D82): **reading work never runs as a Supabase scheduled lane. The workflow controller and validator start each step on demand, and the heavy work runs in the containers.** Confirmed 14:44: the controller and validator, and the consumer APIs (Website v2, Zoho v2), run on Supabase.

| Step | Runs where | Started by | Tool |
|---|---|---|---|
| Controller and validator | Database (one controller tick) | Schedule (the only scheduled part) | `university_runs`, `workflow_advance_v1` |
| 1 University | Database | Controller, on demand | Register import |
| 2–3 Website and site map | Fetcher (plain HTTP first; Firecrawl when needed) | Controller, on demand | `ondemand_discovery_crawl_v2`, first-party sitemap |
| 4 Find | Database | Controller, on demand | Plan stage (s1771: every official link) |
| 5 Scrape | Fetcher (plain HTTP first; Firecrawl render for script-built pages) | Controller, on demand | `ondemand_page_capture_v2` |
| **5b Page text (new)** | **Reader container** | Controller, on demand, before every qualification and D74 batch | `page_text_v1` |
| 6 Read | Reader container | Controller, on demand | `fields_v1` with the university's mapping |
| 6b Qualify and switch on | Database | Controller, on demand | `uni_adapter_mapping_qualify_v2`, `mapping_module_activate_service_v1` (D56) |
| 7 Prove and admit | Database | Controller, on demand | D74 row proof |
| 8 Publish and monitor | Website v2 and Zoho v2 APIs (read only) | Consumer request; change watch on demand | G3 frozen surface |

## 2b. Old Supabase lanes being retired (D82)

| What | State | Replaced by |
|---|---|---|
| 136 enrichment cron jobs paused on 3 Dec 10:41 (window `2d8fc3ee`) | Off; never lifted (D82) | On-demand container steps above |
| `coverage-lane-dispatch` crons 427–429 and their lanes: page-text, coverage-discover, coverage-ai-match, provider-facts, central-find, logo-find, programme-read, credential-read and others | Off | Steps 2–6 above |

Retirement follows the housekeeping rule: switched off; marked `retiring` in `pipeline.component_register` with `replaced_by` and `retire_after` (14 days); shown on the Automations screen with state, reason and replacement; then the `cron.unschedule` and drop paste file for the Platform Admin once nothing has used them for 14 days.

## 2c. Two ways a run starts: scheduled and on demand (added in v1.2, 07 Dec 18:55)

Platform Admin, 18:46–18:48: one university can be updated without firing the whole system, and any regular controller or validator step can be run on demand, because the containers and toolset are there to do it. The Platform Admin asks; the platform warns, records and, once accepted, runs it. Full design: admin `docs/platform/2026-12-07-ondemand-flow.md` (OnDemand flow v1.0).

| | Scheduled | On demand |
|---|---|---|
| Who starts it | The controller tick (`workflow-start`) | The Platform Admin (Run now); read-only steps also Pipeline Operator |
| When | Each university once every `workflow.university.cadence_days` (1 day, D55 daily cycle; set 18:44) | Any time, outside the cadence |
| Scope | Whole workflow for each university with an active module | A country, a university, a list of courses or one module or field; the whole workflow or chosen steps |
| Before it runs | Nothing to confirm | **Warn:** pages, container items and minutes, Firecrawl credits, AI calls and US$, the schedules, caps or limits it goes past, an open run it joins. **Confirm** once (no reason box) |
| Record | The run row | The run row plus an on-demand request (who, when, scope, steps, preview, overrides) and an on-demand window for spend |
| Where it runs | Steps as in section 2a (database, fetcher, reader container) | The same steps, the same places |
| Result | Admitted and held rows; validator notes | The same, written back to the request with the actual cost against the preview |

**Steps that can be run on demand:** discover and map the site; plan the fetch list; capture pages (international view); page text; read fields; read a fee schedule or calendar; qualify a mapping draft; switch a mapping on (Platform Admin, D56); prove and admit (D74), including held rows; relink courses; currency validator; a brain playbook action for a stuck roadblock.

**On demand may override** the cadence, per-tick batch sizes and open-run caps, daily toolset limits and spend alerts (D51, D52), and the queue order. **It never overrides** robots.txt or a challenge page, the frozen Website v2 and Zoho v2 (G3), the manual locks, the D74 row proof, Layer 4 for expanded titles and ambiguous matches, or the account limits (Firecrawl plan, OpenRouter credit floor).

**State today:** the Run now feature (request table, `admin_ondemand_run_v1` preview and run, controller override flag with step subsets, the button in the new Admin) is with S1-Build, with defect 14 (the scheduled start counts every kind of run in its window, so test and refused runs block the daily cycle) and defect 15 (runs stuck in one state with no hold). Until it ships, COORD uses the same path by hand: `university_run_start_v1`, then `workflow_attach_v1` with trigger `on_demand`. First use: 10 feedback universities at 18:46–18:50 (Sydney, UNSW, La Trobe, two VU providers, UNE, Monash, RMIT, Adelaide, ANU).

## 3. Pending universities on the flow (live, 08:30)

19 Australian universities and university colleges have no automated module. "Stored" is pages stored out of URLs found.

| University | International courses | Linked | 3 Site map (URLs / stored) | 6 Adapter draft | 7 D74 rows | Furthest stage | What stops it |
|---|---|---|---|---|---|---|---|
| Melbourne | 442 | 360 | 829 / 35 | v10 | 27 | 7 | Stage 5: 35 pages stored of 829; course page binding |
| Western Sydney | 306 | 279 | 5,000 (cap) / 21 | v6 | 378 | 7 | Engine defect 1 (qualification compares 0 pages); map capped at 5,000 |
| La Trobe | 249 | 233 | 503 / 135 | v1 | 761 | 7 | Course identity: pages print the provider code, not a course CRICOS; 380 domestic pages |
| Bond | 184 | 165 | 5,000 (cap) / 101 | v4 | 52 | 7 | No fee or intake on course pages; needs fee schedule and calendar sources; binding |
| Canberra | 182 | 141 | 5,000 (cap) / 23 | v3 | 202 | 7 | 137 already filled, 3 admitted; engine defect 1; binding 62 |
| ECU | 172 | 155 | 222 / 132 | v1 | 43 | 7 | Course pages show domestic fees only; needs the international fee schedule; year proof |
| Notre Dame | 131 | 110 | 190 / 63 | v4 | 32 | 7 | No fee printed on course pages; needs fee schedule and calendar; binding |
| JCU | 128 | 124 | 138 / 8 | v3 | 24 | 7 | Stage 5: 8 pages stored; wrong sample |
| Alphacrucis (ac.edu.au) | 87 | 79 | 1,306 / 2 | none | 0 | 3 | Stage 4 and 5: no adapter, 2 pages stored |
| SAE | 57 | 46 | 919 / 3 | v1 | 0 | 6 | Stage 5: 3 pages stored |
| Excelsia | 49 | 42 | 453 / 0 | none | 0 | 3 | Stage 4 and 5: no adapter, 0 pages stored |
| AUCD | 41 | 41 | 541 / 0 | v1 | 0 | 6 | Stage 5: 0 pages stored |
| Australian University of Theology | 29 | 11 | 656 / 1 | v1 | 0 | 6 | Stage 5: 1 page; fee registration missing |
| ACAP | 27 | 21 | 558 / 1 | none | 0 | 3 | Stage 4 and 5 |
| Avondale | 21 | 20 | 52 / 4 | v2 | 1 | 7 | Stage 5: 4 pages; fee registration missing |
| NIDA | 10 | 10 | 34 / 0 | none | 0 | 3 | Stage 4 and 5 |
| USQ Sydney | 9 | 6 | 37 / 1 | v1 | 0 | 6 | No course page pattern |
| Moore | 7 | 7 | 2,939 / 1 | none | 0 | 3 | Stage 4 and 5 |
| AFTRS | 2 | 2 | 2,599 / 1 | none | 0 | 3 | Stage 4 and 5 |

**What this shows:** every pending university has a website and a site map. The flow breaks at **stage 5 (scrape)**: the pages found are mostly not fetched (for example Melbourne 35 of 829, JCU 8 of 138, the colleges 0 to 3). Without stored pages, no adapter can be proven and no row can be admitted. Stage 5 is a data job (fetch plans plus Tier 1 HTTP), not code.

## 4. Every gate (live counts)

Type: **C** correctness (keep; it protects the data), **M** mechanical fault (fix once in the engine or configuration), **P** policy (Platform Admin rule), **B** budget or limit (setting), **G** governance (fixed rule).

### Stage 2 to 5: website, map, find, scrape

| Gate | Where | Live count | Type | Note |
|---|---|---|---|---|
| robots.txt and crawl delay | Fetch | always on | G | Never overridden |
| Challenge or bot page (never bypassed) | Fetch | 2 brain gaps | G | Use another official source |
| `DIRECT_HTTP_403` | Site map | 1 | C | Site refused; use another official source |
| Site map stale (`site_map.stale_minutes`) | Site map | 2 | M | Retry or resume |
| Site map capped at 5,000 URLs | Site map | Bond, WSU, Canberra | B | Re-map scoped to course paths |
| `NO_COURSE_PAGE_PATTERN` | Find | 14 | M (config) | Adapter `url_pattern` missing |
| Calendar refresh credit budget | Fetch | 10 | B | Setting |
| Calendar has no registered reader version | Fetch | 1 | M (config) | Register the reader version |
| Address must be one https address | Fetch | 1 | C | Bad input |
| English-only Firecrawl; spend cap `budgets.paid_daily_cap_usd` (US$200 to 12 Dec) | Fetch | setting | B | |

### Stage 6: read and qualify the adapter

| Gate | Where | Live count (7 days) | Type | Note |
|---|---|---|---|---|
| `MODULE_DID_NOT_QUALIFY` | Requalify | 189 | M | Mostly engine defect 1 (pages=0, baseline with no overlap) |
| `READER_SUBMISSION_REFUSED` (no reviewed baseline receipts) | Requalify | 43 | M | Row-level proof replaces the reviewed baseline (approved 6 Dec 23:55) |
| `PINNED_READER_EVIDENCE_INCOMPLETE` | Requalify | 16 | M | Missing stored pages (stage 5) |
| `READER_MANIFEST_UNPROVEN` | Requalify | 3 | M | |
| `D56_BASE_OR_DRAFT_CHANGED` | Requalify | 2 | C | Draft changed mid-run; rerun |
| Changed module has no active D56 mapping | Read | 18 | M | |
| Missing or ambiguous fee registration for source and edition | Plan | 14 | M (config) | Register the fee source row |
| Missing or ambiguous registered academic calendar | Plan | 4 | M (config) | `calendar_missing` plugin |
| Active mapping changed or no URL pattern | AI plan | 5 | M (config) | |
| Unverified fee schedule response or rejected rows | Read | 2 | C | |
| `STAGE_ERROR: invalid input syntax for type json` | Validate | 7 | M | Engine defect (fixed s1712; re-check) |
| University has no module to run | Read | 2 | M | Stage order: qualify first |
| Coverage `mapping.qualify_fee_coverage_min` 0.5, `mapping.activate_min_coverage` 0.5, intake agreement 0.9, activation agreement 0.95, `mapping.qualify_sample_pages` 20 | Settings | — | B | Back to 0.9 on 12 Dec as approved |
| AI reader model not qualified (`no_qualified_model`) | Read | D73 held | P | Platform Admin qualifies with evidence |

### Stage 7: prove and admit (D74, 10,981 rows)

| Gate | Rows / courses | Type | What clears it |
|---|---|---|---|
| `OFFICIAL_COURSE_BINDING_MISSING` | 4,393 / 362 | M and C | URL comparison (s1754, in review) plus relink; course identity |
| `QUOTE_NOT_ON_PAGE` | 1,074 / 255 | M or C | Sample under way: normalisation fault (fix) or real mismatch (keep) |
| `RULE_B_APPROVED_CALENDAR_REQUIRED` | 719 / 112 | M | Calendar decisions not wired to D74; Rule B step approved (Charter 4) |
| `REPORTING_YEAR_PAGE_UNPROVED` | 577 / 301 | M or P | WSU shows a reader fault; others being checked |
| `TARGET_YEAR_UNPROVED` | 522 / 349 | M or P | Same |
| `DATE_NOT_IN_QUOTE` | 360 / 144 | M | Date format fault (UQ "22 Feb, 2027") |
| `FIELD_ALREADY_FILLED` | 340 / 88 | C | Not a loss |
| `CAMPUS_UNPROVED` | 219 / 64 | P | Campus rule |
| `FEE_BASIS_UNPROVED` | 193 / 153 | P | Fee unit wording rule |
| `INTERNATIONAL_VIEW_UNPROVED` | 98 / 28 | C | Correct hold |
| `AUD_VALUE_NOT_IN_QUOTE` | 71 / 53 | M | Amount format fault |
| `IELTS_BAND_OUT_OF_RANGE` | 27 / 9 | M | Reader regression (fixed in s1752; re-check) |
| Domestic page variant | La Trobe 380 | C | Rejected |
| Course identity: no printed course CRICOS | 92 unique / 615 none / 2 ambiguous | P | Exact unique register-name match, or Layer 4 |
| Expanded-title match | — | G | Always Layer 4 |
| Manual locks (7,585) | — | G | Never overwritten |
| Newer official value for an admitted row | — | C | Held for source-change review (s1736) |
| 2% invalid stop, by batch | — | C | Pauses only the batch |
| Write checker: `valid`, `invalid`, `cannot_validate` | 8 hours: 268 valid, 1 invalid, 120 cannot validate | C | Cannot-validate is mostly scholarships |
| **Admitted** | **6** | | |

### Stage 8: publish and monitor

| Gate | Type | Note |
|---|---|---|
| Provider Published switch | P | Platform Admin |
| Consumer API frozen (G3) | G | v2 never changes |
| Admitted but not served | M | Daily count (D-8) |
| Page change, so re-read and re-check | C | s1738 live |

### Brain gaps today (by class)

stall 141, qualification_dispatch_blocked 85, page_moved 84, mapping_incomplete 24, calendar_missing 24, plan_gate_failure 16, fee_schedule_source_missing 4, challenge_page 2. 24 of 39 action kinds are switched on.

## 5. Engine defects (code allowed, one at a time, named by COORD)

| # | Defect | Evidence | Owner | Status |
|---|---|---|---|---|
| 1 | Qualification picks an admitted baseline with 0 overlapping pages, so good adapters fail | WSU v6, 08:06, pages 0 | S2-Dev-C | Sent (COORD-335) |
| 2 | Approved calendars are not used by D74 | 719 rows | S2-Dev-C | Approved under Charter 4 |
| 3 | Binding compares URLs too strictly | UniSQ 52 rows clear in rehearsal | S2-Build | #2057 in review |
| 4 | Date and amount format matching | 431 rows | S2-Dev-C | s1748 |

Everything else in section 4 is configuration (adapters, sources, readers) or a policy decision.

## 6. What happens next, by stage

1. **Stage 5 for all 19:** fetch every planned course page and document (Tier 1 HTTP, $0) for the pending universities, starting with Melbourne, Western Sydney, Bond, Canberra, JCU and the colleges. Data job, no code.
2. **Stage 4 for the 6 with no adapter** (Alphacrucis, Excelsia, ACAP, NIDA, Moore, AFTRS): the auto-builder drafts the adapter from stored pages.
3. **Stage 6:** each adapter qualifies by row once defect 1 is fixed.
4. **Stage 7:** defects 2 to 4, then your three policy rules.
