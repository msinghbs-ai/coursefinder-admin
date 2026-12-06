# StudySearch – OnDemand engine: reuse, reader route, Mapping Builder and metering (design)

**Version:** 0.3, 3 December 2026 13:00 AEDT (0.3: fee period, VET-row skip and July–October re-test in §4; qualification mapping in §8; 0.2: markdown decision in §7; 0.1 was 12:30). **Status:** design only. Nothing here is built; the maintenance pause (window 2d8fc3ee) is active. **Owner:** S1-Build (written at the Platform Admin's request, 12:17).
**Sources:** "StudySearch – OnDemand Rapid Admission Workflow" v1.1 §12–19 and "StudySearch – University Mapping Register" v1.0 (M3; project docs `claude/ondemand-rapid-admission-workflow-2026-12-03.md`, `claude/university-mapping-register.md`); v7.1/GDAM OnDemand amendment (`globaled-pim/V7.1-GDAM-INTEGRATION-DESIGN.md` §8, `MASTER-DELTA-GAP-CONTROLLER-DESIGN.md` §15).
**Read-only facts used (3 Dec 12:20):** `fee-schedule-etl` v0.9.6 (edge version 21); `svc_cloudflare_reader_v1(p_action, p_args, p_by)` with actions gate, record, credit, list, status, reset and six domains written into the function; `pipeline.uni_adapters` (1,197 rows) already has `page_view`, `patterns`, `reading`, `term_months`, `read_cycle_days`, `admit`, `admit_fields`; the evidence bucket allows text/html, text/plain, application/pdf and others, but not text/markdown.

## 1. Principles

- **One engine, data per university.** No per-university code. A new university is a settings row tested on samples.
- **Reuse before build.** Schedule PDFs go through `fee-schedule-etl`; heavy re-reads go through the Cloudflare reader container behind its gate; settings live on `pipeline.uni_adapters`.
- **Same gates.** Every write goes through the normal catalogue writers and triggers, with an approved `source_id`, and is read back through the consumer API (v7.1 amendment).
- **Bounded and metered.** Admin-initiated, no new cron, own allowance through the platform meter, subject to the database load gate (s1561).

## 2. Fee schedules: call `fee-schedule-etl`, no second reader

| Need | Use | Gap and change |
|---|---|---|
| Read a schedule PDF or HTML table | `fee-schedule-etl` modes `capture`, `dry_run` (preview against the catalogue) and `apply` (writes through `svc_fee_schedule_apply`, the governed course-facts path) | None for schedules already registered |
| Register a new schedule | Today a schedule is registered **in code** (the `SCHEDULES` table in the function), so each new university needs a function release | **Change (design):** the function reads registered schedules from data, `uni_adapters.reading.fee_schedule` = {url, edition_year, format pdf/html, basis rule, footnote rules, codes scope, captureOnly}. Code keeps only the parsers (row rule, split at CRICOS code, footnote reader). Until that release, OnDemand calls only registered schedules and lists the rest as "schedule not registered". |
| Match rows | By CRICOS code (strongest identity); title only as a fallback, held for review | As in the register |
| Footnotes | Swinburne "2026 fees, 2027 TBA"; Newcastle "teach-out"; Flinders "*" | Footnote rules in the registration exclude or relabel marked rows before apply |
| Disagreement with the course page | Same year, different amount | Held for review, never auto-chosen |

The pilot's own schedule mode (in `tmp-au5-capture`) is a stand-in and is retired when this is built.

## 3. Cloudflare reader container: an `ondemand` domain and a "re-read stored evidence for fields" route

| Item | Design |
|---|---|
| Gate | Unchanged: `svc_cloudflare_reader_v1` (4 slots, US$10 a day and US$100 a month caps, the yield circuit breaker). OnDemand calls `gate` before and `record` after each job, like the other domains. |
| Domain | Add `ondemand` to the approved domains. They are written into the function today (`v_domains`, six domains), so this is a migration (md5-guarded) with a spec; caps and breaker stay shared. |
| Route | New container route `fields-v1`: input = stored evidence IDs plus the university's field patterns (from `uni_adapters.patterns`, year-anchored) and the field list; output = per field {value, year, basis, quote, char offsets}. No fetch: stored copies only. The existing `ruled-cells-v1` contract is unchanged. |
| Change type | A container code change plus its contract spec, released like any container change. It is not wiring only. |
| Until then | The edge function's light text strip does the re-reads at no credit cost (1,480 pages on 3 Dec). |
| Re-read rule | Once a page is stored, every later field is read from the stored copy; a field already held from the same evidence is never re-read separately. |

## 4. Mapping Builder

### 4.1 Settings on `pipeline.uni_adapters` (no new registry table)

The `provider_view_recipes` registry named in the v7.1 amendment is implemented as `uni_adapters.page_view`. It is versioned through §4.3, not a second table.

| Setting | Column | Shape (design) |
|---|---|---|
| International view recipe | `page_view` | {type: url_segment, query, cookie, local_storage, click, actions or none; values; proof: selector plus label text that must be visible; domestic_marker that must be hidden} |
| Course page pattern and discovery | `reading.discovery` | {course_url_pattern (regex), method: map, map_search, construct_slug or stored_url, title_slug_rules, coverage_min 0.7} |
| Field patterns | `patterns` | Per field (fee, basis, year, intakes, English, CRICOS, delivery, closing date), each anchored to its label **and its year heading** (Curtin 2026 and 2027 blocks) |
| Fee schedule | `reading.fee_schedule` | As in §2 |
| Calendar | `reading.calendar` | {year: {period name: start date, quote, source URL, evidence id}}; month or session words on a page pick the period, the calendar gives the date; a day is never inferred from a month alone |
| Identity rule | `reading.identity` | Order: CRICOS code on the page, exact slug, slug variant, page title, stored URL; generic headings (ANU) need the code |
| Course-length rule | `reading.fee_basis` | A first-year or annual fee on a course under one year is a whole-course fee; with no duration held, the basis is held |
| Fee period | `reading.fee_period` | Per list or page: session, semester, year or course (Wollongong "Commencing Session Fee", VU "Fee per sem"). Annual conversion uses the course length: 1 year or longer = 2 sessions; a half-year course's one session is the whole-course fee; no recorded length = skipped and counted |
| VET rows | `reading.fee_list_skip` | Certificate and diploma (VET) rows in a university fee list are skipped and counted; they belong to the VET lane |
| Yearly windows | `reading.windows` | {schedule_check_from: 1 July, page_year_switch: August to October, calendar_on_publish, mid_year_sample: May to June 5%}; `parked_until` per university |
| Cadence | `read_cycle_days` | As today |

### 4.2 Qualify flow (9 steps, from the register §1)

| # | Step | Pass test | Who |
|---|---|---|---|
| 1 | Find the course area | 3 sample URLs match the pattern | Builder (AI may suggest the pattern) |
| 2 | Probe one page | 200, course title shown; list of international/domestic controls recorded | Builder |
| 3 | Find the international view | The sample's fee block reads as international (proof selector visible, domestic hidden) | Builder (AI may suggest the recipe) |
| 4 | Find each field | Pattern right on 3 samples, including one short course; anchored to its year | Builder (AI may suggest) |
| 5 | List all course pages | At least 70% of active catalogue courses get a candidate URL | Builder |
| 6 | Match pages to courses | Shared URLs flagged; no two courses on one page without a reason | Builder |
| 7 | Find side sources | Schedule rows matched by CRICOS; calendar dates quoted from the official page | Builder |
| 8 | Sample-run and qualify | 20 pages: at least 95% agreement where values exist; no year mix-ups | Builder; result saved as a qualification record |
| 9 | Run, admit, read back, park | API shows the admitted values | **Platform Admin activates** (sets `admit`); never automatic |

Rules: AI may **suggest** a recipe or a pattern; a suggestion is saved only after it passes its samples; a passing qualification never switches admission on (v7.1). The **yearly re-test runs July to October** (when next-year schedules and pages appear): the saved mapping is re-tested on 3 samples, and a failure flags "mapping needs attention" instead of running.

### 4.3 Versions

A new table beside the adapters, `pipeline.uni_adapter_mapping_versions` (design): provider, version, the settings snapshot, the qualification record (samples, agree %, conflicts, evidence IDs), qualified_at, activated_by and activated_at. The live adapter row always points at the active version, so a rollback means re-activating the previous version.

## 5. Metering: every OnDemand Firecrawl call through the platform budget

| Item | Design |
|---|---|
| Client | Only `fcClient` (the one Firecrawl client, logged in `pipeline.firecrawl_calls`); no direct vendor calls |
| Allowance | The OnDemand purpose group with its own daily allowance (`ondemand_credits_per_day`), opened with `security.on_demand_open_v1` and scoped with `on_demand_scope_v1`; checked by `svc_fc_spend` before each call |
| Shown | The run report and the daily meter show credits used, credits left and the estimate before Run |
| **Gap recorded** | On 3 Dec the pilot called Firecrawl directly from `tmp-au5-capture`: about 1,700 credits did not appear in the platform's daily meter. Reconcile them against the vendor usage before the next budget decision; until then the daily meter under-reports 3 Dec by about 1,700. |

## 6. Run safety

- Concurrency 2 scrapes; one admit transaction per batch; checkpoints; skip completed items; stop flag.
- Every run checks the database load gate (s1561) before each batch and holds on red.
- Every storage and database write result is checked; refusals are counted and fail the step (§7).
- Parking: `parked_until` / `next_eligible_at` on a work item picked up by the existing dispatcher tick. No new cron.

## 7. Governance gaps recorded (3 Dec 2026)

| Gap | Finding (read-only, 12:20) | Action |
|---|---|---|
| Temporary capture function outside the repository | `tmp-au5-capture-20261203` is live at **version 9**: v6 added fee-schedule reading by CRICOS code and title matching; v9 adds schedule, reparse and title matching. It runs without JWT checks (protected by a capture token) and self-expires 8 Dec 2026 01:00 UTC. `tmp-au5-report-20261203` is version 1, also without JWT checks. | On the retired list (Pilot #1894); **delete run held** until the Platform Admin confirms the AU OnDemand sweep is finished. Replaced by the OnDemand engine. |
| Silent storage refusal | The evidence bucket does not allow `text/markdown`; all 1,480 markdown uploads were refused and the code did not check the result. HTML copies were stored, so nothing was lost. | Rule: check every write. **Decided (Platform Admin, 3 Dec 2026 12:26):** markdown copies are stored with content type `text/plain`, keeping the `.md` file name. `text/markdown` is **not** added to the evidence bucket's allowed types. |
| Spend outside the meter | About 1,700 credits on 3 Dec not in the daily meter | §5 |
| Writes outside the release route | AU5 direct-write override (Platform Admin, 3 Dec) | Recorded in the m2.4.7 runsheet set (admin #1556) |

## 8. Qualification mapping (lessons 35 to 42 against the v7.1 cases C01–C25)

**Executed today:** 0 of the 25 cases have been run against an integrated Master Delta Controller build (audit disposition of 2 Dec 2026, `nz-enrichment-brief/2026-12-02-master-delta-gap-controller-audit.md`; no later run found). Pilot spec s1533 asserts the code shape for 8 of them (C03, C04, C06, C09, C13, C14, C15, C17); those are static contract checks, not executed cases.

| Lesson | Existing case | Proposed new case | Required proof |
|---|---|---|---|
| L35 fee period | — | **C26** fee period and course-length conversion | Session, semester, year and course lists convert correctly; a half-year course's session fee is stored as whole-course; a course with no recorded length is skipped and counted |
| L36 VET rows in university lists | — | **C27** VET rows in a university fee list | VET rows skipped and counted; never written to a higher-education course |
| L37 identity proof from the source | C12 (authority matrix) | **C28** proof by source authority | A CRICOS-matched fee-list row is accepted for the fee while the bound page stays `exact_title`; the identity record is unchanged after admission; a title-only row stays held |
| L38 no Layer 4 side-effect closure | C06 (one current claim; stale reports cannot clear the winner) | **C29** Layer 4 closure only by its own value or a reviewer | Releasing a value leaves every other Layer 4 item open; the item closes only when its value is live |
| L39 metered spend | **C10** (global reservation) | — | Every OnDemand fetch reserved first under `ondemand_credits_per_day`; parallel reservations never exceed the caps; the daily meter equals vendor usage |
| L40 not published vs not showing | C24 (consumer contract and refresh) | **C30** read-back classification | NOT_FOUND outside the published set is "not published"; an admitted, published course missing from the API is a failure |
| L41 checked storage writes | C16 (durable answer) and C21 (immutable proof) | **C31** refused storage write | A refused write fails the step and is counted; no evidence row without its stored object; markdown stored as `text/plain` |
| L42 year-anchored patterns and first-year fees | C11 (adapter change) | **C32** two years on one page | The pattern takes its own year on a page with two years (Curtin); a first-year fee on a course under 1 year is whole-course |

New cases C26 to C32 are proposals for the Platform Admin to accept into the v7.1 qualification set; none is executed.

## 9. Build order (after restart approval)

1. Settings shape on `uni_adapters` and the mapping version table (migration plus spec), with the AU5 universities' recipes moved in as data.
2. OnDemand engine mode (bounded, self-chaining, metered, gated), on one university first.
3. `fee-schedule-etl` reads registered schedules from data.
4. Reader container: the `ondemand` domain (migration) and the `fields-v1` route (container release).
5. Mapping Builder screen (steps 1–8; Platform Admin activation at step 9), with an annotated mock-up in M3 first.
6. Then the AU5 five, and retire `tmp-au5-*` once the Platform Admin confirms the sweep is finished.

## 10. Build record (3 December 2026, Stage 4 of the Platform Admin direction of 13:15 AEDT)

| Item | Built | Where |
|---|---|---|
| 4a Mapping as data | `pipeline.uni_adapter_mapping_versions` (state draft, qualified, active, retired); `security.uni_adapter_mapping_check_v1` (shape, year-anchored patterns C32, known fee period C26, VET skip C27); `security.uni_adapter_mapping_save_v1` (never active); `uni_adapters.mapping_version` stays empty until activation. Loaded: Murdoch (qualified), Wollongong, Victoria University, Sydney, Adelaide University, Macquarie, UTS, Swinburne (draft: patterns to transcribe from the pilot and qualify on samples). | s1568 |
| 4b Engine | `security.ondemand_run_start_v1` (qualified mapping, not parked, capability certificate, on-demand request with a credit cap, fee fence, dispatch receipt, one worker call); worker mode `ondemand_engine` reads stored captures first, reserves before any fetch and settles once, stores before reading (C31), heartbeats the fence, admits through `security.native_fee_admit_v1`, chains while calls and credits remain, then parks the university until its next window (`security.ondemand_next_window_v1`). Settings `ondemand.batch` (20) and `ondemand.scrape_worst_credits` (5). | s1568; coverage-sweep v1.0.91 (`ondemand.ts`) |
| 4c Schedules from data | `pipeline.fee_schedule_registrations` and `public.svc_fee_schedule_registrations_v1`; the worker's code list is retired. Wollongong and VU are held until the schedule apply path converts per-session fees. | s1570; fee-schedule-etl v0.9.7 |
| 4d Reader container | Domain `ondemand` in `svc_cloudflare_reader_v1`; signed route `/fields-v1` (stored capture plus mapping in the signed body); `cloudflare_reader.route_ondemand` = 0. The container image is deployed only through its own hand-started workflow. | s1571; cloudflare/reader-burst |
| 4e Crawl discovery | `security.ondemand_crawl_start_v1` (off: `ondemand.crawl_on` = 0; limit 1.3 x active courses, reserved in full first); function `ondemand-crawl` (Firecrawl crawl with include paths from the mapping; webhook `X-Firecrawl-Signature` checked first; each page stored through the capture-once path before it is recorded). | s1568; ondemand-crawl v1.0.0 |
| Trial gate | One capability certificate: AU, lane `ondemand`, adapter `mapping:v1`, Murdoch only, DETERMINISTIC_ONLY, `admit_fee`, six hours. | s1568 part T |

Murdoch was already captured by the AU OnDemand pilot (13:25: 188 pages, 93 new fees, 27 confirmed). The trial therefore reads stored captures first and spends only on courses with no stored copy or no fee block, within its 300-credit cap. Fees for Murdoch courses whose bound page is recorded `exact_title` stay held: the engine reading the code on the page does not change the page's identity record.

## 11. Reader container batch jobs (decision D8, Platform Admin 3 Dec 2026 14:36 AEDT: Stage 4d widened)

| Part | Built | Where |
|---|---|---|
| Gate | Domain `ondemand` with route switches `cloudflare_reader.route_ondemand_{pdf_tables, fields_v1, calendar_v1, crawl_page, reparse}`, all off, beside the parent `cloudflare_reader.route_ondemand` (off). `security.reader_job_open_v1`: container on, route switches, job size (`cloudflare_reader.job_items_max` 2,000), daily and monthly USD caps (jobs plus single reads), yield breaker (jobs since the domain's last credited admission), slot (`cloudflare_reader.slots`, now up to 16; the gateway lists reader-01 to reader-16), and the job's resource claim before any work. | s1574 `20261213040000` |
| Jobs | Gateway `POST /jobs` (signed manifest: job id, route, reader version, settings snapshot, items with evidence id, SHA-256 and one short-lived signed read-only URL) and `GET /jobs/<id>`. The slot's Durable Object runs the job on alarms in chunks (`JOB_CHUNK_MS` 25 s), checkpoints after every item, resumes after a restart and never repeats a done item; an item is done only when the callback accepted it (a lost callback leaves it due; three tries, then `lost`). | cloudflare/reader-burst `src/index.ts` |
| Callback | `ondemand-reader-callback` (new): dispatch (one-time nonce: opens the job through the gate, signs one URL per object, signs and posts the manifest) and signed container callbacks (HMAC with `READER_CALLBACK_KEY`): results once per (evidence, route, reader version) in `pipeline.reader_job_results`, heartbeat on the same claim generation (the kill switch, the route switch or a stale claim answer stop), finish (claim settled, cost charged: the larger of per-item and awake time, recorded in `cloudflare_reader_runs`, domain `ondemand`). | s1574; function v1.0.0 |
| Routes | `pdf_tables` (ruled-cells-v1, `/process`), `fields_v1`, `crawl_page` and `reparse` (`/fields-v1`: international view, year-anchored fee, fee period, range refusal L43, CRICOS, intake rows with campus, IELTS overall and lowest band, delivery, closing date, official link), `calendar_v1` (`/calendar-v1`: period start date per campus with its quote, kept only when the quote is in the stored copy, L44, L45). The readers are `ondemand.ts` and `ondemand-calendar.ts`, copied into the image byte for byte; the edge engine runs the same code. | container `server.ts`, Dockerfile |
| Admission | `security.reader_job_admit_fees_v1(job)`: readings whose CRICOS code is the course's own go through `security.native_fee_admit_v1` (Stage 3). The container never writes canonical data. | s1574 |
| Keys | The deploy workflow generates `READER_CALLBACK_KEY` with the signing key and places it in the Worker and the Supabase edge secrets; the callback address is a Worker variable. | `cloudflare-reader-deploy.yml`, `wrangler.jsonc` |

Rehearsal on live data (rolled back): with the switches off a job is refused `HELD:ROUTE_OFF`; with them on it opens on reader-01 with its claim; a result is recorded once and its repeat counted; the kill switch stops the heartbeat; the budget gate (`HELD:BUDGET_GATE`) and the yield breaker (`HELD:YIELD_BREAKER`) each refuse a job.
To turn the OnDemand routes on (Platform Admin): set `cloudflare_reader.route_ondemand` and the wanted `cloudflare_reader.route_ondemand_<route>` to 1 on Settings, with a reason. They are left off.

## 12. Stage 4b trial, Murdoch (3 December 2026, 15:15 to 15:24 AEDT) and the fix it led to (s1575)

**Trial run** `21dc3253` (request `6e715595`, Platform Admin direction 13:15, Stage 4b). Mapping version 1 (qualified), certificate `ondemand` scoped to Murdoch, `admit_fee` only.

| Measure | Result |
|---|---|
| Calls | 8 of 8 (stopped at the call limit) |
| Courses examined | 134 of 267 |
| Firecrawl credits | 40 reserved and settled once each (cap 300); request closed with 40 |
| Fee rows admitted | 0 |
| Held: no CRICOS code read on the page | 80 (a fee was read from the stored page each time) |
| Held: no fee block | 39 (fetched pages) |
| Held: no stored copy, or no page | 13 and 2 |
| Fence | 267 claims settled at the end |
| Parked until | 1 July 2027 (the mapping's next window) |

**What the trial showed.**

1. The engine fetched bound pages outside the mapping's `url_pattern` (Murdoch handbook pages and school pages). Those pages carry no fee block, so 39 of the 40 credits bought nothing.
2. On the university's own course pages the code is printed (the stored copies hold it), but the mapping's pattern allows only 40 characters between the "CRICOS code" label and the code, and the page puts help text between them.
3. C28 accepted only a page binding with basis `cricos_code_on_page`. No Murdoch binding has that basis, so even a correct read would have been held.

**Fix (s1575, worker v1.0.92).**

- `svc_ondemand_next_v1` says whether each bound page matches the mapping's `url_pattern`. The worker fetches only those pages; any other bound page is held as `url_outside_mapping`, with no spend.
- The worker reads every CRICOS code a page gives for itself: the mapping's pattern, the page's `cricos` meta tag, and any code within `ondemand.cricos_window_chars` (400) after a CRICOS label. The course's own code must be among them.
- Each row carries the code, the page address and the stored copy. `svc_ondemand_admit_v1` records the read in `pipeline.page_identity_reads` before the native writer runs.
- `fee_source_identity_proof_v1` (C28) also accepts a read of the course's own code on its own bound page, made within `ondemand.page_identity_max_age_days` (30). The reason it gives is `fee_row_by_cricos_read_on_page`.
- Identity records are not changed (identity option (a)). The pilot's admission path is unchanged: the gate only gains a second way to prove identity.

Rehearsed rolled back on live: a course with a recorded read is proved; a course without one is still held as `course_code_not_on_its_page`.

## 13. Murdoch trial completed and the readers aligned (3 December 2026, s1576)

**Trial completion** (run `621da295`, request `0fc49084`), approved by the Platform Admin after the s1575 fix. Murdoch's park was lifted for this run, and the run set it again.

| Measure | Result |
|---|---|
| Calls | 8; stopped after reading every course |
| Firecrawl credits | 26 (66 across both trial runs; cap 300) |
| Fee rows admitted | 119. Every one equals the pilot's earlier value for the same course; the pilot row was superseded, so one active row per course. |
| Identity reads recorded | 120 (`pipeline.page_identity_reads`) |
| Consumer read-back | 119 not published (Murdoch's courses are unpublished) |
| Held | 51 outside the mapping (no spend), 30 CRICOS differs, 26 no fee block (fetched), 26 no stored copy, 14 no CRICOS on the page, 2 no page, 1 refused by a lock or fence |
| Parked until | 1 July 2027 |

**Reader fixes (s1576).**

- `calendar-v1.1.0` now reads calendars laid out as a week grid, where the date comes first ("22-Feb-2027 Semester 1 Week 1"). The date belongs to the period followed directly by "Week 1". Murdoch's 2027 calendar now gives the five period starts that the mapping holds.
- `fields-v1` reads the CRICOS code the same way as the engine (`readCricosCodes`, using the page markup as well), so the container and the edge engine agree.

## 14. DR-1 Step 1: the container takes all on-demand parsing, no gate (s1577, Platform Admin 3 Dec 2026 16:21 AEDT)

- The ondemand domain has no route switch, budget gate, yield breaker or activation step. A soft alert (`pipeline.enrichment_flags` `reader_spend_alert`, threshold `cloudflare_reader.spend_alert_usd_day`) warns and never blocks. Cloudflare's idle shutdown after 5 minutes keeps the cost down.
- Kept, because they are audit and not gating: every job and item (`pipeline.reader_jobs`, `reader_job_results`); checkpointed Durable Object execution that resumes after a restart; per-item idempotency, with repeats now counted as `items_repeated`; signed callbacks; and spend recording.
- Kept for safety: the platform kill switch `cloudflare_reader.on`, the job size limit (`job_items_max`; a submission is split into chunks) and a free slot (16 slots).
- **Submit:** `public.svc_ondemand_submit_v1(p_provider, p_route, p_evidence, p_pilot_tag, p_mapping, p_fee_year, p_reason, p_reader_version, p_providers)`. It takes evidence ids or pilot tags (comma-separated) and returns the job ids at once. If no mapping is given, each university's latest mapping is used. A mapping given as `{"by_provider": {...}}` applies per university.
- **Status:** `pipeline.ondemand_job_status` and `public.svc_ondemand_jobs_v1(p_job, p_limit)`.
- Firecrawl fetching stays with the caller and is metered against D6. All parsing goes to the container.

## 15. Reader releases keep their keys (s1578)

- A container release used to rotate the gateway and callback keys every time. During the forced-restart test (job `f444dfc8`, 844 of 1,600 items done), a busy Durable Object kept the old callback key, and every callback was refused (401) from 05:43 UTC.
- Each rotation also rewrote the Supabase secrets, and every secrets write moves every edge function's version with no code change. That accounts for `tmp-au5-capture-20261203` moving from version 10 to 13 with the same bundle hash and update time (DR-1 Step 2 f).
- From s1578, a plain release keeps both keys. Rotation happens only when the release is started with `rotate_keys: yes`, and the Worker secret is then written before the release.

## 16. DR-1 Step 2: durable edge rows, run ids, response harvest (s1579), and forced restart (s1580)

- **(a) Durable work rows.** Every edge call made through `pipeline.svc_pilot_submit_nonce` now has a row in `pipeline.edge_invocations`. Each row holds the x-run-id, function, mode, the body (when it is small enough to retry), the attempt, a lease (the call's time-out plus `edge.lease_grace_seconds`) and the outcome.
  - A call with no answer past its lease is recorded as `killed_by_runtime` (C35).
  - Retries use backoff (`edge.retry_backoff_seconds`, doubling, up to `edge.retry_max`), and only for functions marked `retry_on_kill` (coverage-sweep). A pilot or temporary function is never retried, and neither is a body that carries a one-time token.
  - `public.svc_edge_heartbeat_v1` lets a long call extend its own lease.
- **(b) Run ids.** The x-run-id goes on every nonce call. coverage-sweep, fee-schedule-etl and ondemand-crawl log it as their first line. `pipeline.edge_runtime_kills_v1` joins each kill (546, CPU time exceeded, or no answer past the lease) to its lane or rule run by request id (C34).
- **(c) Harvest.** Job `edge-response-harvest` (every minute, catalogued; active jobs 11) records each answer before `net._http_response` drops it. The same job runs `security.process_outcomes_collect_v1`.
  - A per-function hard flag `edge_runtime_killed` is raised when a function has `edge.cpu_alert_count` kills in an hour, and released after a clean hour.
  - The ops pulse shows an `edge_runtime` section.
  - Edge outcomes stay on the durable rows. Widening `process_run_outcomes`' run_kind check is a drop and re-add, so that is left to a paste file.
- **(d) Edge is thin.** Spec s1579 bans DOM parsers on Edge and any new self-invocation fan-out. The one existing case, `layer1-operations-control`'s continuation fetch (its scheduled job is paused), is recorded as DR-1 debt.
- **(e) The 10:07:57 burst** (24 idle time-outs at 150 s: 23 coverage-sweep, 1 worker-boost-bulk-ingest).
  - Every one of the 24 requests started at about 10:05:27 and was waiting on the database.
  - Between 10:04:36 and 10:08:58 AEDT, Postgres cancelled 23 statements on statement time-out and detected two deadlocks (10:06:01 and 10:08:55). The deadlocks were on tuple locks in `pipeline.coverage_course_pages`, taken by `public.svc_coverage_read_next`'s claim query when concurrent callers claimed the same due pages.
  - `public.svc_audience_stamp_next_v1`'s anti-join also hit the statement time-out.
  - At the same time, scheduled ticks ran for 38 to 90 seconds: `coverage_ai_match_prepare_v1` 90 s, `course_relink_tick_v1` 62 s, `coverage_admission_gated_v1` (intakes) 38 s.
  - The slow call is the database (lock contention on the page-claim query), not an external fetch and not CPU. It sits 7 minutes before incident 20261203-1014 opened.
- **(f) Version 11 of `tmp-au5-capture-20261203`.**
  - No code change moved it. Each run of the hand-started Cloudflare reader deploy wrote Supabase project secrets (`READER_BURST_SIGNING_KEY`, `READER_CALLBACK_KEY`), and a secrets write moves every edge function's version with the same bundle hash and update time.
  - The function is now at version 13 after three reader releases (15:33, 16:20 and 16:42 AEDT); `ondemand-reader-callback` moved from 2 to 4 the same way.
  - s1578 stops plain releases from writing secrets.
- **Forced restart (s1580, C36).** A release does not restart a busy Durable Object, because its alarm keeps the instance alive. A real restart is therefore asked for explicitly: `public.svc_reader_job_restart_v1(job, reason)` calls the signed gateway route `POST /jobs/<id>/restart`, which destroys the slot's container and resets the instance. The checkpoint and the alarm survive in storage, and `reader_jobs.restarts` counts each forced restart.

## DR-1 Execution substrate: container for long-running and CPU-heavy work, no gate, idle shutdown 5 min; Edge thin dispatch; durable leased work rows; run-id correlation; response harvest

**Major design revision DR-1** to v7.1 and GDAM. Platform Admin direction, 3 December 2026 16:21 AEDT. Built the same day by S1-Build: Pilot s1577 to s1580; admin #1565 to #1567.

**Why.** In the 24 hours to 16:25 AEDT:
- 313 edge requests were killed by the per-worker CPU limit (HTTP 546, "CPU Time exceeded"). 236 of them were coverage-sweep, and 203 died together with others in one shared worker.
- process_run_outcomes recorded 25 of the 236 coverage-sweep kills.
- 24 requests hit the 150-second idle time-out at 10:07:57, just before incident 20261203-1014.

Supabase Edge enforces CPU per worker, so one heavy request kills every request and every waitUntil task in that worker. Self-chained jobs then vanish without a trace.

**What changes.**
1. **The container does the parsing.** The reader container (Cloudflare `studysearch-reader-burst`, a Durable Object per slot, 16 slots) runs all on-demand parsing: fields-v1, pdf-tables, calendar-v1, crawl-page and reparse.
   - The ondemand domain has no route switch, budget gate, yield breaker or activation step. Cloudflare stops an idle container after 5 minutes. A soft spend alert (`reader_spend_alert`) warns and never blocks.
   - Kept, because they are audit and not gating: every job and item (`pipeline.reader_jobs`, `reader_job_results`), checkpointed Durable Object execution, per-item idempotency (repeats counted), signed callbacks and spend recording.
   - Kept for safety: the platform kill switch `cloudflare_reader.on`.
   - Callers submit with `public.svc_ondemand_submit_v1` and follow progress with `public.svc_ondemand_jobs_v1`.
   - Firecrawl fetching stays with the caller and is metered against D6 (6,000 a day OnDemand, 2,000 platform).
2. **Edge is thin dispatch.** Edge claims, signs, dispatches and records. There is no new self-invocation fan-out and no full-DOM parsing on Edge (spec s1579). `layer1-operations-control`'s continuation fetch is recorded debt.
3. **Durable leased work rows.** Every edge call made through `svc_pilot_submit_nonce` gets a `pipeline.edge_invocations` row with its x-run-id, lease, attempt and outcome. A call with no answer past its lease is `killed_by_runtime`. A function marked `retry_on_kill` is retried with backoff.
4. **Run-id correlation.** The x-run-id goes on every nonce call and is logged as the first line. `pipeline.edge_runtime_kills_v1` joins kills to their lane or rule run.
5. **Response harvest.** Job `edge-response-harvest` runs every minute. It reads every answer before `net._http_response` drops it, runs the lane and rule outcome collector, raises a per-function `edge_runtime_killed` alert, and feeds the ops pulse's `edge_runtime` section.
6. **Releases keep keys.** A reader container release no longer rotates its keys unless asked (s1578). A forced restart is an explicit, signed action (s1580).

**Lessons** L47 to L50 and **cases** C33 to C36: see `docs/platform/ENRICHMENT-LESSONS.md` v1.8.

| Case | Test |
|---|---|
| C33 | A forced worker kill mid-chunk leaves a recorded failure and a retry |
| C34 | A 546 joins to its run |
| C35 | No item stays running past its lease |
| C36 | A container job resumes after a restart without repeats |

## 17. One text preparation, explicit "nothing read", intake kinds and mapping qualification (s1581, SS-Pilot finding 3 Dec 17:55)

- **Text preparation.** `prepareText` (text-prep-v2, in `coverage-sweep/ondemand.ts`) is the one text preparation for the edge engine and the reader container; the container copies the file byte for byte.
  - A table row becomes one line, with its cells joined by single spaces, whatever block tags sit inside a cell. Row breaks are kept.
  - A markdown table row becomes its cells joined by spaces, and the rule line is dropped.
  - `**` is removed and entities are decoded.
  - The pilot can use the same function: copy `prepareText`, or send its stored pages to the container.
- **Nothing read is never silent.** fields-v1 returns `fee_status` (read, no_fee_pattern, not_international_view, fee_range or no_match) and `intake_status` (read, no_intake_pattern or no_match). It also returns `intake_month_only_seen`.
- **Intake patterns by kind** (`patterns.intakes`), each anchored to its year (C32). These are the pilot's kinds:
  - **dated:** the page prints the day, month and year, so the date comes from the page.
  - **row:** a period, its year and a campus on one line.
  - **named:** a named session with its year.
  - Row and named intakes take a date only from the official calendar (Rule B).
  - A month-only kind is refused by the mapping check until the Platform Admin decides whether a month may be dated from the official calendar period. The rule is unchanged.
- **Qualification against the pilot.** `security.uni_adapter_mapping_qualify_v1(provider, version, job, reason)` compares a fields-v1 job run with a mapping over the pilot's stored pages with the pilot's parsed values.
  - Fee for the year: no disagreement allowed (`mapping.qualify_fee_disagree_max` 0) and coverage of at least `mapping.qualify_fee_coverage_min` (0.9).
  - Intake periods for the year, with skipped campuses left out: agreement of at least `mapping.qualify_intake_agree_min` (0.9).
  - A passing draft is saved again as a new qualified version, with the comparison attached. Only a qualified mapping is used for admission.

## 18. A long container job keeps its slot (s1582)

The extended run's job `bda9e97d` read 1,700 of 2,000 items. It had one forced restart at item 526, no failures and no repeats. It stopped at 18:18:57 AEDT because its resource claim reached `mdg.lease_max_lifetime_seconds` (30 minutes) while it was still heartbeating every chunk.

- From s1582, a heartbeat that finds the lease capped by the maximum lifetime hands the slot to a fresh claim in the same transaction: same holder, new generation, counted in `reader_jobs.claim_renewals`.
- A lease that lapsed because heartbeats stopped still stops the job, and so does the kill switch.

## 19. A mapping pattern that does not compile, and one slot per job (s1583)

The first qualification run (3 Dec, 18:20 AEDT) found two faults.

- **The view check broke three mappings.** `internationalView` found the fee block by cutting the fee pattern at its first `[`. For Macquarie, Swinburne and Sydney that left an unclosed group, so every item failed with "Invalid regular expression". From s1583 the check uses the whole year-filled fee pattern. Every mapping pattern is compiled safely: one that does not compile reports `bad_pattern` (fee or intake status) and the item still returns.
- **Two jobs took one slot.** Of seven jobs submitted together, two chose `reader-02`; the gateway refused the second (409) and UTS's job failed. From s1583 `security.reader_job_open_v2` takes a transaction lock around the free-slot choice.

Qualification results so far (`security.uni_adapter_mapping_qualify_v1`, thresholds from settings):

| University | Fee agree / pilot read | Fee disagree | Intakes agree / pages | Result |
|---|---|---|---|---|
| Murdoch | 164 / 164 | 0 | 181 / 186 | Passed (already qualified) |
| Monash | 230 / 252 | 0 | none held (month-only) | Passed; v2 saved as qualified |
| Curtin | 21 / 60 | 39 | none held (month-only) | Failed: the 39 are the pilot's 2026 figure labelled 2027; the mapping read the 2027 figure. Held until the pilot evidence is corrected. |
| Macquarie, Swinburne, Sydney, UTS | re-run after s1583 | | | |

### 19.1 Text preparation v3 (s1584)

The re-run after s1583 read every item (0 failed). Macquarie's dated `Session 1 (22 February 2027)` pattern still matched nothing on the stored pages, while the pilot's text read it. From s1584 (`text-prep-v3`) a non-breaking or other Unicode space becomes a space, zero-width marks are removed and hex entities are decoded. An intake pattern with named groups gives its campus only by name: before s1584 a dated pattern without a campus group took its third group (the day) as the campus.

### 19.2 A job is never opened with an empty mapping (s1585)

A mapping saved and submitted in one SQL statement reached `svc_ondemand_submit_v1` as `{"by_provider": {"<provider>": null}}`: a row written in a common table expression is not visible to the rest of the statement. The job ran 179 items with no patterns. From s1585 submit refuses any `by_provider` entry that is not a mapping object with `patterns` (`INVALID_INPUT`).

## 20. v7.2 P0 fixes for the reader container (s1586, consolidated handover 3 Dec 21:10, Part A3)

| Fix | What changed | Pass test |
|---|---|---|
| Atomic claim renewal | s1582 settled the old claim as `UNKNOWN_RUNNING` and then claimed again, which C15 refuses, so job 3f931dd0 stopped at 28.3 minutes with no renewal. `security.mdg_resource_renew_v1` now renews in one update under the row lock: new claim id and generation, worker stays `ACTIVE`. | One job runs past 30 minutes with renewals ≥ 1 and no repeats |
| One allocator | `security.reader_slot_choose_v1` (one advisory lock) serves `reader_job_open_v2` and the legacy burst-read gate. A slot is busy while a legacy read runs, a job is open or running, or a job's worker is `ACTIVE` or `UNKNOWN_RUNNING` (`security.reader_slot_busy_v1`). | A legacy read and a job can't hold the same slot |
| Stale claims | `public.svc_reader_job_stop_proof_v1` clears a stopped job's worker claim only on the gateway's signed status answer (stopped, done, or not held). The callback's `probe` action makes the signed `GET /jobs/<id>`. | f444dfc8, 844c177d, bda9e97d and 3f931dd0 cleared by gateway answers |
| Result identity | Identity is the evidence (its content sha256), the route, the reader build the container reports (`READER_BUILD`, the deployed commit) and the first 16 characters of the settings (mapping) sha256. Each job keeps its own items (`pipeline.reader_job_items`: new or reused), and qualification, fee admission and finish read through `pipeline.reader_job_item_results`. | Re-running da7dd840's 188 items gives 188 results for the new job |
| Durable acknowledgements | The results answer lists the items it holds (`acked`). The container checkpoints only those; a refused or lost callback leaves the item due and retries the chunk 5 s later, up to 20 times. | A lost callback is retried and recorded once |
| Qualification | Also compares the fee period (pilot basis annual / total / first_year). `security.uni_adapter_mapping_retire_v1` retires a version with a logged reason. | Sydney v3 (yearly) fails against the corrected evidence |

## 21. One reader version: D11, D13, html_scope, period_by_label and the AER entry tables (s1588)

Consolidated handover 3 Dec 21:10 (A1, B2 to B4, B8 F5); Platform Admin D11 (19:16) and D13 (20:22). One release of `ondemand.ts` (coverage-sweep worker v1.0.94) and the reader container.

| Addition | Mapping keys | Behaviour |
|---|---|---|
| D11 page-stated intake year | `year_context[]` (`source` text or url, `re` names `{year}`); intake kinds `session` and `month`; `calendar.months`, `calendar.scope` | A session or month takes the page's own year, never the fee year. A date comes only from `calendar.periods` (via `calendar.months` for a month; a month that maps to several periods stays undated). Rows carry `year_basis = page`, `year_quote` and `calendar_scope`; the writer dates a row only for a course inside the scope. Without a proven page year: `no_intake_pattern`. |
| D13 fee year from the page | `fee.year_from_page`, `patterns.fee_page_year` | Read only when the page proves exactly the target year and no other year sits within 160 characters before or 40 after the figure; otherwise `year_conflict` or `no_page_year`. |
| B2 international block by markup | `page_view.html_scope` (".class.class" or "tag.class") | The fee is read only from that element of the stored markup (text scanning, not a DOM parser); no such element: `not_international_view`. |
| B3 period from the label | `fee.period_by_label[]` (`re`, `period`) | The label nearest the figure decides the period; none: the fee is held (`no_period`). The edge engine honours it too. |
| F5 English | (reader) | `readIelts` reads overall-first, table-row and band-list layouts, and keeps named bands. |
| s1590 entry tables (Pilot #1911) | `pipeline.aer_table_mappings` | Route `entry_tables_v1` in the container; admission only through `public.svc_entry_matrix_record`. |

`security.uni_adapter_mapping_check_v1` accepts session and month kinds, `fee.year_from_page` and `calendar.months` only with a `year_context` entry naming `{year}`.

### 21.1 Qualifying against month-only pilot intakes (s1590)

Some pilot parses record intakes as months with no year (Swinburne, Adelaide). From s1590 a page whose pilot intakes all lack a year is compared by start month: the pilot's months against the reader's rows for the target year. A D11 month row is compared by the month the page names (a calendar period can start in a different month: Adelaide's July intake is Semester 2, 2 August); any other row by its date. Pages whose pilot intakes carry a year are compared by period and year as before. Rehearsed: Adelaide v3 passes (fees 201 of 201; intakes 219 of 233, the other 14 are research pages the pilot dated but the page says intake is open all year).

## 22. Two read-only routes: page-meta-v1 and description-v1 (s1592, overnight brief WP2 and WP3; D26, D21, D27)

- **page_meta_v1** (D26). From one stored page (evidence id and sha256, checked in the container): the title, every h1, the programme or course codes printed on the page and its same-host links, each with its character offset in the stored markup. Codes use the CRICOS pattern by default; a university's mapping can name its own patterns (`patterns.codes`, each with a kind). `codes_status` is `read`, `no_code` (the page prints none, said explicitly) or `bad_pattern`. Links are capped at 500 per page. It fetches nothing, writes nothing and uses no AI; results land in `pipeline.reader_job_results` like every route. Course creation from these results stays with the Layer 1 writer, after the Platform Admin approves each site as a source.
- **description_v1** (D21). `ondemand-description.ts`, word for word from the SS-Pilot-Descriptions package: the page's own overview passage, sentence by sentence with offsets, after an identity check (course title or code; provider name forms for an About page), with refused topics (fees, entry scores), calls to action and boilerplate dropped. Terminal statuses: `read`, `read_meta`, `not_course_page`, `identity_fail`, `no_section`, `too_short`, `too_long` (a long first sentence is held, never cut), `bad_pattern`.
- `svc_ondemand_submit_v1` selects course pages for `description_v1` as for `fields_v1`, and snapshots each item's context in `settings.ctx_by_evidence` (the course's title and code, or the provider's register name, first part before ";", display and short names). The gateway passes the item's university mapping (`description` block) and its context.
- **Nothing is admitted by this change.** Admission follows the D27 flow later, and only after the summary model's own qualification record exists (P7, D20). The kept description writers are unchanged (D22).
- Migration `20261213058000_cf247_s1592_page_meta_description_routes` (pre-checks: `reader_job_open_v2` 8d2cef46, `svc_ondemand_submit_v1` ad03621d). Spec `cf-247-s1592-page-meta-description-v1-contract` (the package's cases plus page-meta). One container release carries both routes.

## 23. The C1/C2 job contract and one allocator view (s1593, overnight brief WP4, handover Part C)

- **C1, the input manifest** (`pipeline.reader_job_manifests`, one row per job): written by `svc_ondemand_submit_v1` as it dispatches each job, never updated. Route, domains (`pipeline.reader_route_domains_v1`: fields_v1 serves fees, intakes, English, CRICOS, delivery and links; entry_tables_v1 AER; description_v1 descriptions; page_meta_v1 and crawl_page discovery; a pdf_tables job takes its domain from the pilot tag, so scholarship PDFs are tagged "schol…"), reader version label, fee year, per university the mapping version, state and sha256 of the mapping snapshot, `year_context`, the university's stored academic-calendar evidence ids, and per item the evidence id and its content sha256, plus the sha256 of the settings JSON.
- The reader build and text-prep version are set by the container, so `pipeline.reader_job_c1_v1` shows them as the job's results report them (`builds_seen`, `text_prep_seen`); more than one in a job is visible, never hidden.
- **C2, the output** (`pipeline.reader_job_c2_v1`, one row per item result): evidence id and sha256, provider, mapping version and hash, reader build, text-prep version, status and outcome, and `fields` from `pipeline.reader_c2_fields_v1`: per field (fee, intakes, CRICOS, English, delivery, closing date, link; description, page meta, AER, calendar, tables for their routes) the value, status (`read`, `no_match`, the reader's own status such as `no_fee_pattern` or `year_conflict`), quote and year basis.
- **One allocator** (`pipeline.reader_allocator_v1`, `pipeline.reader_slots_v1`): every container job of every domain through `security.reader_slot_choose_v1`, with its claim and physical state, items new, reused, failed and remaining, renewals, build, cost, and whether it carries C1; configured, busy, unknown and free slots and the day's estimate.
- Migration `20261213059000_cf247_s1593_c1_c2_job_contract` (pre-check: `svc_ondemand_submit_v1` as s1592 leaves it, md5 1f34fcad). Spec `cf-247-s1593-c1-c2-job-contract`.

## 24. Crawl spend settled at pages stored, rebind from stored evidence, page-meta visible text (s1597, 4 Dec 2026)

- **Crawl spend (WP0.2b).** A crawl reserves its page limit when it starts. `svc_ondemand_crawl_finish_v1` now settles at the credits the edge reports or, since it reports none for a crawl, at `pages_stored` (one credit a page), and records `credits_used`. The finished crawls left reserved were settled the same way (usage rows 271925-271929: 200, 200, 200, 28, 496 became 148, 200, 200, 1, 1).
- **Rebind (WP0.6).** `security.course_page_rebind_v1` no longer waits for the retired `coverage-read`. It looks for the latest stored copy of the new address with a container `fields_v1` reading; when that reading prints the course's own CRICOS code the binding ends on `identity_basis = cricos_code` with that evidence (D29 rule). Otherwise the identity stays empty and the answer says why; `next_read_at` stays empty.
- **page-meta-v1 codes.** Codes are read from the page's visible text only (scripts, styles, inline SVG and every tag blanked, offsets kept), and a code may not follow a decimal point: SVG path numbers such as "0.305288Z" were read as CRICOS codes on Carleton pages.

## 25. The "fixed 2 minute" gaps: a NUL in page text, results cleaned, lost items reported, build pinning (s1600, 4 Dec 2026)

- **Finding (Platform Admin 10:51, item 0).** Job be13cf0f (description_v1, build 5dd3c90bb595) had 51 gaps of 120 to 254 s in 391 recorded items. It was not a timeout and not the build. Every gap was one La Trobe page whose text carries a NUL character after "Learning mode". The jsonb store refuses `\u0000` ("unsupported Unicode escape sequence"), so `ondemand-reader-callback` answered 500 for that item. The gateway retried it 20 times, 5 s apart (about 2 minutes, 4 for two such pages in a row), then marked it lost and moved on. 59 La Trobe items were lost, 1,180 callbacks refused (59 × 20, the exact count in the database log). The job still finished `done` with 0 failed, so the loss was not visible.
- The f04bad379a1b jobs had no gaps because none read a La Trobe page through description_v1. Rolling back would not have helped.
- **Fix.**
  - The gateway cleans every string of a result before it sends it: NUL and unpaired UTF-16 surrogates are removed, nothing else changes.
  - The callback (v1.4.0) cleans results too, so an older container build is safe. A batch the store still refuses with a data error (class 22) is recorded item by item, and an item that still fails is recorded as failed (`UNSTORABLE_OUTPUT`, no output) instead of being retried.
  - When the gateway gives an item up after 20 tries, it reports it as failed (`DELIVERY_LOST`), so the job's failed count shows it.
- **Build pinning.** A job may pin the reader build it was qualified on: give `p_reader_version` as `<route>@<12-hex build>` (for example `fields-v1@f04bad379a1b`). A gateway running another build refuses the job with `BUILD_MISMATCH` before any item is read, and the dispatch closes the job as not run. Without a pin a job runs on the deployed build, as before. The pin is kept in the C1 manifest's reader version.
- Spec `cf-247-s1600-reader-nul-gap-build-pin-contract`. The callback ships by Deploy on merge; the gateway by `cloudflare-reader-deploy`.

## 26. Reader changes, item 6 (s1603, 4 Dec 2026; Platform Admin 10:51 item 6 and 13:38 additions)

| Change | Reader | What it does |
|---|---|---|
| `"defaults": false` | description-v1 | A mapping can turn off the default overview headings and read only its own `start` patterns. |
| Find a course | description-v1 | A "Find a course" search page is `not_course_page` (UTS and Sydney dead or search bindings). |
| Boilerplate | description-v1 | The same passage on more than two courses counts as boilerplate only across different canonical titles; the same degree listed twice counts once. |
| Lists | description-v1 | List items are marked in the prepared text. When an item of a list is dropped, the list's lead-in line goes too (`list_lead_in`), and so does a single surviving item (`single_list_item`). |
| Credit points | description-v1 | A passage starting "Credit points" is `refused`. |
| Headings | both | One heading list, h1 to h3 in page order (`headings: [{ text, level }]`), in description-v1 and page-meta-v1 output (Queen's programme names sit in h2 and h3). |
| (f) NUL marker | description-v1 | SS-Pilot-Descriptions' fix: a heading inside a table row loses its NUL marker, and a NUL in the page is dropped. The gateway and callback cleaning (§25) stays as the safety net. |
| (g) Title similarity | description-v1 | Symmetric (2 × shared ÷ (words in both)), so a short title inside a longer one is not a full match. |
| (h) Why heading | description-v1 | The open `^why .{3,120}\?$` default is dropped (it caught a policy paragraph on 45 UniSC pages). `^why (study|choose) …` stays. A university whose overview heading is "Why <degree>?" (Adelaide) names it in its mapping's `start`. |

Spec `cf-247-s1603-readers-item6-contract`. Ships with the next container build (`cloudflare-reader-deploy`).

## 27. Course description summaries: route description_summary_v1 and the model gateway (s1605, 4 Dec 2026; Platform Admin 16:02, P0)

- **Route.** `description_summary_v1` summarises a course's latest description_v1 passage (status read or read_meta). The submit (`svc_ondemand_submit_v1`) carries each item's course (id, title, code, provider) and passage in `settings.summary_by_evidence`. The reader gateway Worker handles the route itself: no page read and no container.
- **Model.** Only `qwen/qwen3-30b-a3b-instruct-2507`, with the released prompt `cdesc-source-grounded-v4` (sha-256 ae87713c…) and temperature 0. There is no fallback model.
- **Output.** `{about_course, text, sentences: [{text, quote, on_page}], model, served_model, prompt_version, tokens, cost}`. `on_page` is true only when every span a sentence cites appears word for word in the passage. An item outside 1 to 4 sentences or 80 to 700 characters, with a sentence not on the page, or with an answer the model marked insufficient, is recorded as failed with its reason, and its output is kept.
- **Model gateway (DR-1, the narrow first version of PA-012).** The Worker `studysearch-model-gateway` (cloudflare/model-gateway) holds the secret `OPENROUTER_API_KEY`.
  - It has no public route: only the reader gateway's service binding `MODEL_GATEWAY` reaches it.
  - It allows the one model and the one prompt (by sha-256) and refuses a fallback list.
  - It sends `provider: {data_collection: "deny", zdr: true, require_parameters: true, allow_fallbacks: false}`.
  - It keeps the day's spend in a Durable Object and refuses a call once the day reaches US$5.
  - Deployed by hand with `cloudflare-model-gateway-deploy.yml` (confirm "deploy studysearch-model-gateway"), before the reader gateway.
  - The key comes from the repository secret `OPENROUTER_MODEL_GATEWAY_KEY` when present. Otherwise it is set once on the Worker in the Cloudflare dashboard (Workers & Pages › studysearch-model-gateway › Settings › Variables and Secrets › add Secret `OPENROUTER_API_KEY`).
- **Qualification record.** `pipeline.ai_route_qualifications` (course_description, qwen3-30b) now names `cdesc-source-grounded-v4`: provisional, evidence "Platform Admin D40, 4 Dec 2026". It previously named v1. No other route changed.
- **Route list.** `reader_jobs_route_check` is widened by the paste file `PASTE-20261204-s1605-description-summary-route.sql`.
- **Hand-over.** S1-Pilot-descriptions writes the readings, Layer 4 items and admissions under D40 through `course_description_machine_check_v1` and `_admit_v1` (unchanged), with Website v3 and Zoho v3 read-back.
- Migration `20261213068000_cf247_s1605_description_summary_route` (md5 cfff9414, rehearsed). Spec `cf-247-s1605-description-summary-route-contract`.
- **Job-open gate (s1606).** `security.reader_job_open_v2` keeps its own route list, separate from the route check and the submit. s1605 did not widen it, so the first proof job (`b4b31d37`) was refused `HELD:UNKNOWN_ROUTE` before anything ran. Migration `20261213069000_cf247_s1606_summary_route_opens_jobs` (md5 72db7cec, rehearsed) adds the route to that list. It also records the route's domain in the job manifest as `descriptions` (`pipeline.reader_route_domains_v1`), the same as description_v1. Each live definition is checked by md5 first (c022d1f0 and 31a34410).
  - A new reader route is named in four places: `reader_jobs_route_check` (by paste file), `svc_ondemand_submit_v1`, `security.reader_job_open_v2` and `pipeline.reader_route_domains_v1`.

## 28. Qualification compares intakes like with like (s1607, 4 Dec 2026; Platform Admin 18:10 (3), PA-020 (b))

- **Rule.** When a mapping declares its teaching periods (`mapping.calendar.periods`), `security.uni_adapter_mapping_qualify_v1` compares intakes on the mapping's own campus, view and teaching periods:
  - Month-only pilot lists are compared only within the start months of those periods. Labelled pilot lists are compared only for those period names.
  - A pilot intake that names a location is compared only when the mapping read that campus on the page (when the mapping read a campus at all).
  - Agreement is measured over the pages where the pilot holds a value in those periods (`intake_compared`). A page where only the mapping read a date is reported (`intake_mapping_only`) and not counted against it.
- **Unchanged.** A mapping without `calendar.periods` is compared on the whole set as before (`intake_basis` `whole_set`). The thresholds stay the existing settings (`mapping.qualify_*`). Qualifying saves a qualified version and never activates one.
- **Rehearsal (rolled back, the same jobs as S1-010 and S1-012):**

  | Mapping | Basis | Fees | Intakes compared | Result |
  |---|---|---|---|---|
  | Swinburne v5 | teaching periods | 141/143 | 73/75 (71 mapping only) | pass |
  | UTS v5 | teaching periods | 311/320 | 237/245 | pass |
  | Macquarie v5 | whole set | 123/133 | 133/133 | pass at the 90% setting |
  | Monash v2 | whole set | 230/252 | 0/241 | fail |

- Migration `20261213070000_cf247_s1607_qualify_intakes_like_with_like` (md5 32c4ccb6, rehearsed; pre-check db27234c). Spec `cf-247-s1607-qualify-like-with-like-contract`.

## 29. Fee schedules read from a stored capture (s1608, 4 Dec 2026; Platform Admin 16:46 (3), FI-20261204-019 (4))

- **Rule.** fee-schedule-etl v0.9.9 reads a schedule from a stored capture when two things hold: the site refuses the direct read (401, 403, 406 or 429), and the request names the capture (`storage_path`; the Fee schedule run workflow input of the same name).
  - The stored copy is read before any paid route.
  - `public.svc_fee_schedule_stored_capture_v1(storage_path, url)` names the capture. It must be an evidence row at that path, taken from the registration's own address (query and fragment ignored), with a recorded sha-256.
  - The worker then checks the stored bytes (or, for `.gz`, the unzipped bytes) against that hash.
- **Formats.** A PDF capture is read as a PDF, and an HTML capture as HTML (for an HTML registration only). A Markdown capture (`.md`, or `.md.gz` unzipped) is read as its table rows (`md-rows.ts`). Each row's cells are joined with " | ", so the existing parser and schedule rules apply unchanged.
- **Apply.** Apply records the capture itself as the evidence (its own path and hash; no copy is made). `svc_fee_schedule_apply` labels a Markdown capture `text/markdown`. Apply is otherwise unchanged:
  - a qualified fee schedule source per provider;
  - a held registration is dry-run only;
  - with `codes`, rows are applied one by one.
- **Captures found:**
  - Deakin: evidence `c8e701c8` (Markdown, gzip).
  - QUT: evidence `0c90b41a`.
  - Federation: evidence `3c3092e7`.
  - All are pilot captures of the registered PDFs.
- Migration `20261213071000_cf247_s1608_fee_schedule_stored_capture` (md5 96b616b6, rehearsed; pre-check 2cd66eea). Spec `cf-247-s1608-fee-schedule-stored-capture-contract`.

## 30. Summary spans from the whole bound stored page (s1609, 4 Dec 2026; Platform Admin 18:16 (1))

- **Finding.** The legacy writer (1,739 descriptions admitted under cdesc-source-grounded-v4) cut the course's whole bound stored page into spans: `courseTextPage(page, enrich.page_chars)`, then `cdescSpans(text, enrich.course_description_min_quote_chars)`. The route cut only the short description_v1 passage, so the model copied it (13 of 20 Sydney courses held as `copied_sentence`).
- **Change.** `svc_ondemand_submit_v1` hands a description_summary_v1 job those two settings (`settings.summary_page`). The reader gateway reads each item's bound stored page through its signed address (gzip unzipped), builds the text with `courseTextPage`, and cuts the spans with `cdescSpans`, exactly as the legacy writer did. Quotes are checked against the same page text. The output says `span_source: bound_page`.
- **Unchanged.** The prompt (cdesc-source-grounded-v4), the model, the model gateway, the route's checks and the database checks. There is no new prompt. A job submitted before s1609 carries no page settings and keeps the passage.
- Migration `20261213072000_cf247_s1609_summary_spans_from_bound_page` (md5 06cd595f, rehearsed; pre-check 315014a1). Spec `cf-247-s1609-summary-spans-from-bound-page-contract`. The settings' `used_by` lines name the route.

## 31. Summary items find the course of platform evidence (s1610, 4 Dec 2026; Platform Admin 18:40 (1))

- **Finding.** The submit built `summary_by_evidence` from `catalogue.courses` joined on the evidence's own `entity_id`. 1,128 of the 1,215 ready courses use platform evidence whose `entity_id` is null; the course is bound only through `pipeline.coverage_course_pages`. Their items carried no course and failed `NO_PASSAGE` (UNSW job b6cc0537, 20 of 20).
- **Change.** When `entity_id` is null, the course is the one course bound to that evidence in `coverage_course_pages` (status `bound`), and only when exactly one course is bound. Otherwise the item is refused with its reason (`COURSE_NOT_BOUND`, `BOUND_TO_SEVERAL_COURSES` or `COURSE_NOT_FOUND`). The reader gateway records that reason as the item's failure, before any model call. Each item says how its course was found (`bound_via`).
- Migration `20261213073000_cf247_s1610_summary_course_from_bound_page` (md5 dd77cdd8, rehearsed; pre-check c22819c1). Spec `cf-247-s1610-summary-course-binding-contract`.

## 32. page-meta-v1 named meta tags (s1611, 4 Dec 2026; Platform Admin 18:40 (3), ENG-011 (4))

- page-meta-v1 now returns `meta`: every `<meta>` tag with a `name`, `property` or `itemprop` and a `content`, in page order, each with its offset in the stored page. Names are in lower case, and the content is as printed with entities decoded. A tag without a name or content is not returned. At most 200 are returned per page (fixed).
- A mapping may keep only the names it lists (`meta.names`), for example `["meta-degree-faculty"]` for UNSW's faculty on its stored degree pages. Everything else page-meta-v1 returns is unchanged. No migration.
- Spec `cf-247-s1611-page-meta-named-tags-contract`.

## 33. Fee identity: digit check characters and official list rows (s1612, 4 Dec 2026; Platform Admin 19:40 (1); D5, ruling C17)

- `security.fee_source_identity_proof_v1` is the course_fees identity gate's proof by source authority.
  - A CRICOS course code is now 6 digits and a check character that is a letter or a digit.
  - A row of a qualified, gated official fee list keyed by the course's own code proves identity on its own (`official_list_row_by_cricos`). The list must be the provider's own active `provider_fee_schedule` source, with an approved `provider_current_tuition` gate and a qualified `international_fee` qualification.
  - Every earlier check still runs first: the code equals the course's, and the source is the provider's, active and gated.
- **Rehearsal (rolled back):** every course of Flinders (483), ACU (149) and Newcastle (457, list 081cff35) proves identity by its list row. Newcastle's second list (f38c83ad) has no qualification yet: 32 of 457, those already proved on their page. 7 stored unverified fees now prove, and 1,067 courses carry a digit check character.
- Migration `20261213074000_cf247_s1612_fee_identity_digit_codes_and_list_rows` (md5 f79dadb4; pre-check 36779854). Spec `cf-247-s1612-fee-identity-list-rows-contract`.

## 34. fee-schedule-etl reads "AUD $x" (s1613, 4 Dec 2026; Platform Admin 19:40 (4))

- The Deakin international course guide (capture c8e701c8) prints its fees as "AUD $46,800", and the amount pattern did not take "AUD" with a space, so 0 of 236 rows were read. The pattern now takes A$, AU$, AUD$ and AUD $. The amount is still the first amount after the course code, so the trailing IELTS column ("6/6") is not read. fee-schedule-etl v0.9.10. No migration.
- Spec `cf-247-s1613-fee-schedule-aud-amounts-contract`. It reads the ETL's own parser and pattern from the source.

## 35. One-page capture keeps the query string (s1614, 4 Dec 2026; Platform Admin 19:40 queue (3); COORD-20261204-080, 087, 088)

- The discovery crawl keeps only the path of its root, so UWA's fee list (`https://www.fees.uwa.edu.au/Browse/BrowseCourses`, whose pages differ only by query string) was stored without the query that selects it. `security.ondemand_page_capture_v1` captures exactly one address on the provider's own site or a subdomain, with the query string kept as given. It reserves `ondemand.scrape_worst_credits` first (page limit 1) and records the capture as a `pipeline.ondemand_crawls` row (`page_url`, `page_read`). `ondemand-crawl` v1.1.0 action `page` reads directly first ($0, robots.txt), then one Firecrawl scrape through the shared client, and follows no links. A redirect to another address or a non-English page is not stored. The page is stored before it is recorded (C31), registered as an evidence row (`read_via` direct_read or firecrawl_scrape), and the reservation settles at the credits used.
- D41: an address with a language query parameter or a language path segment is refused (`HELD:NOT_ENGLISH`) before anything is reserved or fetched; languages are read from `ref.languages`, which the migration creates if it does not exist, with row level security on and grants to service_role only as live (it had no creating migration). Postgres only, like the two crawl starts. No cron, job or new setting.
- Spec `cf-247-s1614-ondemand-page-capture-contract`.

## 36. A stored page finds its university (s1616, 4 Dec 2026; COORD-20261204-109 (1), lesson T2)

- Most stored course pages carry their course only in `metadata.course_id` (`entity_id` null), so submit and the item list found no university and the reader attached no mapping. `pipeline.evidence_provider_v1` is the one rule for a page's university: the `entity_id` course, `metadata.provider_id`, `metadata.course_id`, then the bound courses when they are one university. Submit (pilot-tag selection, the default mapping lookup, the manifest) and `svc_reader_job_items_v1` use it.
- `entity_id` is backfilled only where `metadata.course_id` is the page's only bound course; each row is kept in `pipeline.evidence_entity_backfills`. Spec `cf-247-s1616-evidence-provider-resolve-contract`.

## 37. page-meta-v1 body: main heading and first degree line (s1617, 4 Dec 2026; COORD-20261204-103, C37 (c))

- A mapping option `body.on` (off by default). The main-content heading is the first h1, else h2, that is not the site's own name (the page title's last part) nor a heading listed in `body.skip_headings`. The degree line is read from that heading, else from the first body line after it that holds a degree, with patterns in order of preference (`body.degree_patterns` replaces them). Offsets point into the stored page. Deterministic, no model.
- For Carleton admissions programme pages (banner h1 first) and Western calendar module pages (programme heading in an h2). Spec `cf-247-s1617-page-meta-body-contract`.

## 38. Complete reader job receipts (s1618, 5 Dec 2026; COORD-20261204-119, PR-A)

- A job's results are recorded only for the evidence in its input manifest; a reused failure counts as a failure. At finish every dispatched item without a result is recorded as failed (`receipt` missing), and the job's counts are taken from its item rows, so results plus recorded failures equal `items_total`. A job closes done only when that holds, otherwise failed; a closed job keeps its state, time and run row. `pipeline.reader_job_receipts_v1` gives each job's receipt and whether it is complete. Spec `cf-247-s1618-reader-job-integrity-contract`.
- Claim fencing (ruling C43): each result carries the claim it was produced under. The manifest carries the job's claim; the container returns its current claim with every callback and takes the renewed claim from each heartbeat answer; the callback function puts it on each result. A result whose claim is not the job's current one is refused with a typed reason (CLAIM_STALE, CLAIM_WRONG_GENERATION, CLAIM_RECLAIMED, CLAIM_MALFORMED), changes nothing already recorded, earns no heartbeat credit and is logged in `pipeline.reader_job_fence_refusals`. A result with no claim (container builds before this one) is kept and counted as unfenced in the receipt.

## 39. Controller completion and recovery (s1619, 5 Dec 2026; COORD-20261204-119, PR-B; C23)

- A cycle is admitted only when every job has a complete receipt (otherwise held before anything is admitted), every cohort key has a source outcome, every admitted course's refresh revision is acknowledged, and read-back shows every value; the counts are in the cycle report. One reader job can be stopped (`security.reader_job_stop_v1`), which completes its receipt at once. Silent jobs are restarted a bounded number of times, then reported for a person, by the `reader-silent-sweep` job, which also probes stop proofs for closed jobs still holding a claim. Spec `cf-247-s1619-controller-completion-contract`.
- C46 (5 Dec 2026): a cycle held for an unacknowledged revision is re-checked by every step call and the silent-job sweep; its unacknowledged courses are published again; it continues once acknowledged and ends failed after `mdg.revision_recheck_hours`. C47: a job refused at submit gets a terminal receipt (its stored items recorded refused with the reason); the admit counts it complete and reports the keys behind it as `refused:<reason>`.

## 40. Page text reader (s1628, 5 Dec 2026; COORD-20261205-067)

- Route `page_text_v1` (container `/page-text-v1`, module `page-text.ts`), no AI: for any stored page, the prepared text (capped by `page_text.max_chars`, full length reported), title, h1 to h3 headings, same-host links with anchor text (at most 500, total reported) and printed CRICOS codes; HTML through page-meta-v1's readers, markdown captures read for `#` headings and `[text](address)` links. Submit accepts any stored evidence. Spec `cf-247-s1628-page-text-route-contract`.

## 41. Discovery crawl page limit (s1629, 5 Dec 2026; COORD-20261205-067 (2b))

- `security.ondemand_discovery_crawl_v2(p_provider, p_root_url, p_include_paths, p_reason, p_via, p_page_limit)`: a discovery crawl with an optional page limit, from 1 to the pipeline setting `ondemand.crawl_page_limit_max` (1000). The given limit is the crawl's page limit, credit cap, spend reservation and dispatch limit; the result says `limit_source` (`argument` or `default`). Without one, the limit is the D24 limit (the first-crawl limit for a university with no active course, otherwise active courses × `ondemand.crawl_limit_factor`). Used for the C57 page-limited tests.
- `security.ondemand_discovery_crawl_v1` (five arguments) is unchanged for its callers and runs v2 with no limit. Spec `cf-247-s1629-discovery-crawl-page-limit-contract`.

## 42. Reader finish reads evidence by primary key (s1630, 5 Dec 2026; COORD-20261205-096)

- The finish (`public.svc_reader_job_finish_v1`) and the refused receipt (`security.reader_job_refused_receipt_v1`) join the job manifest to `pipeline.evidence_artifacts` by uuid (`ev.id = (…)::uuid`, guarded by the canonical uuid pattern), never `ev.id::text = …`, so a finish stays inside the API gateway's 8 s statement time-out however large the evidence table grows. Spec `cf-247-s1630-reader-finish-uuid-join-contract`.

## 43. Operating controls are settings, never releases (D51, D52; Platform Admin 5 Dec 2026 12:32, 12:43, 12:53)

**Rule.** Every operating control of on-demand work, toolsets and the reader container is a setting in `pipeline.platform_toolset_settings`, shown and changed on Settings › Toolsets & limits (and Pipeline settings) with a reason. That covers each switch (on/off), daily credit and US$ limits, crawl size, job and batch sizes, and route switches. Changing one never needs a pull request, a release, a paste file or a wait. The Platform Admin's words: "make sure there are configurable settings in the UI to change toolset switch on off, change on demand settings and daily limits; I don't want to see more PRs regarding this, or for that matter any tools or container."

**No gate on pilot data admission (D51).** Pilot lanes never ask permission to use a tool or to spend. A setting that refuses work is raised at once by the Platform Admin or Coordination, with the before-value logged as a `setting_change` event, and the lane carries on meanwhile. Data-correctness rules are not gates and stay: evidence first, identity (code or exact title), reversible writes with receipts, and no pilot PRs.

**Range ceilings.** A setting's `max_value` is a typo guard, not a spend gate. On 5 Dec 2026 Coordination raised the ceilings of the spend and size limits so the screen can set higher values (events 90812 to 90817, `setting_range_change`, values unchanged):
- Firecrawl `ondemand_credits_per_day`: 20,000 → 100,000;
- `ondemand.crawl_limit_factor`: 3 → 10;
- `budgets.paid_daily_cap_usd`: 25 → 250;
- `cloudflare_reader.daily_usd_cap`: 10 → 100;
- `cloudflare_reader.monthly_usd_cap`: 100 → 1,000;
- OpenRouter `guard_enrich_fields`: 50 → 500.

Values set the same day:
- Firecrawl `ondemand_credits_per_day` 4,000 → 20,000 and `daily_budget_total` 10,000 → 20,000 (events 90778, 90779);
- `ondemand.crawl_limit_factor` 1.3 → 3 (event 90783).

**One last release closes the remaining gaps (S2-Build, s1631).** These controls still live outside the settings and must move in:
1. **Container routes.** The routes a reader job may carry are a database check constraint (`reader_jobs_route_check`), so each new route needed a paste file (s1605, s1628). s1631 replaces it with a settings-driven route list: a new route is switched on in Settings. The old constraint is retired by one final paste file.
2. **Ceilings on screen.** The Settings screen lets the Platform Admin change a setting's range (`max_value`) with a reason, so no ceiling ever needs a database change.
3. **Container capacity.** Reader slots (`cloudflare_reader.slots`, now 16) and any instance count in the container deployment become a setting that the deploy reads.
4. **Audit.** Any operational number still written into edge or container code (fetch sizes, page caps, timeouts that are not technical safety values) moves to a setting (G2, spec s32). Every toolset, on-demand and container control is listed in one Settings group, "On-demand, toolsets and container".
5. **Guard.** A spec fails any change that adds an on-demand, toolset or container limit outside the settings, or a check constraint on a route list.
6. **Charter text.** The Gate Upgrades charter in both repositories' CLAUDE.md drops the US$5.00-a-day gate and `HELD:BUDGET_GATE` (amended in admin here; Pilot's copy in s1631).

After s1631, no PR is ever raised to change a switch, a limit or a route.

**Data admission does not depend on development (Platform Admin 5 Dec 2026 12:54).** "Platform need not be dependent on GitHub or development on data admittance from here on; only feature or troubleshoot or tweaks." Admitting data (reads, crawls, captures, writes, validation, publishing) runs on the live platform through settings and the pilot and service lanes. It never waits for a pull request, a merge, a deploy or a paste file. GitHub and development are for new features, troubleshooting and tweaks only. When a release is in flight, data admission carries on around it.

## 44. Reader dispatch queue (s1636, 5 Dec 2026; COORD-20261205-113, lesson T6)

- A reader submission is never lost to a busy moment. Submit keeps its dispatch in `pipeline.reader_dispatch_queue`; `security.reader_dispatch_tick_v1` (job `reader-dispatch`, every minute, and straight after each submit) sends queued dispatches oldest first while reader slots are free, at most `batch.reader_dispatch` a run; re-sends after `reader.dispatch_wait_seconds`; leaves one for a person after `reader.dispatch_max_attempts`. The kill switch makes work wait, not refused.
- `security.reader_job_open_v2` answers `queued` (`HELD:NO_SLOT`) and writes nothing when no slot is free. `public.svc_reader_job_heartbeat_v1` writes `stopped_reason` when it stops a job. Spec `cf-247-s1636-reader-dispatch-queue-contract`.

## 45. Reader callback error codes (s1637, 5 Dec 2026; COORD-20261205-106 (1))

- `ondemand-reader-callback` v1.5.1: a database error on results, heartbeat or finish is logged (code, job, message, hint) and answered 500 with the fixed database code only. Spec `cf-247-s1637-callback-error-codes-contract`.

## 46. Scholarship consumer read-back (s1638, 5 Dec 2026; ruling C61)

- `security.scholarship_readback_v1(uuid[])`: Website v2 stored item against the live builder, Website v3 live read, Zoho v3 top five over the courses that list each scholarship. Read-only. Spec `cf-247-s1638-scholarship-readback-contract`.

## 47. Reader claim keep-alive and model time-out (s1640, 5 Dec 2026; COORD-20261205-121 (2))

- The reader's Durable Object sends a heartbeat every 30 s while items run (`keepalive.ts`), adopts a renewed claim before the next result, and ends the job after the item in hand when the platform asks for a stop. Model calls are abandoned after 60 s (`MODEL_TIMEOUT`); an unreadable answer is asked for once more. Spec `cf-247-s1640-reader-keepalive-model-timeout-contract`.

## 48. Stale discovery crawls are closed (s1641, 5 Dec 2026; COORD-20261205-121 (3))

- Job `ondemand-crawl-stale-close` (every 10 minutes) closes a running crawl with no new stored page for `ondemand.crawl_stale_minutes` through `svc_ondemand_crawl_finish_v1` (settled at pages stored, request closed, failed with a STALE reason). Spec `cf-247-s1641-crawl-stale-close-contract`.

## 49. Dispatch signs before it opens (s1643, 5 Dec 2026; COORD-20261205-147 (2))

- `ondemand-reader-callback` v1.5.2 signs every item's object in batches of 200 (one retry each) before the job opens; nothing signed opens nothing (`SIGN_FAILED`); an unsigned item is logged and counted, never dropped silently. Spec `cf-247-s1643-dispatch-signing-contract`.

## 50. Daily scheduled cycle (s1644, 5 Dec 2026; D55)

- Job `mdg-daily-cycle` (every 15 minutes) with `mdg.daily_cycle_on`: one controller cycle a day at `mdg.daily_cycle_hour` (Melbourne) over every university with an active mapping in no open cycle, pinned to `cycle.intended_reader_build`; admitted and stepped through the controller's functions; each state change reported to COORD (C23). Off by default. Spec `cf-247-s1644-daily-scheduled-cycle-contract`.

## 51. Mapping qualification against admitted values (s1645, 5 Dec 2026; FIB-015)

- `security.uni_adapter_mapping_qualify_v2(…, 'admitted')` qualifies a draft against the course's admitted values written from each page (created before the version, outside any cycle of the university; intakes only while no cycle has been admitted); `'pilot'` is the original comparison. `security.mapping_qualify_pages_v1` lists the usable pages. Spec `cf-247-s1645-qualify-against-admitted-contract`.

## 52. Teaching periods on both sides of the intake comparison (s1646, 5 Dec 2026)

- With declared teaching periods, qualification filters the mapping's intakes and the pilot's or baseline's intakes by the same periods. Spec `cf-247-s1646-qualify-periods-both-sides-contract`.

## 53. Page capture challenge markers and refusal reasons (s1647, 5 Dec 2026)

- `ondemand-crawl` v1.2.0 tells a challenge page (its title, or a marker on a near-empty page) from an ordinary page with a captcha form, refuses challenges without bypassing them, and keeps each refusal's reason on the crawl (`svc_ondemand_crawl_reason_v1`). Spec `cf-247-s1647-capture-challenge-reason-contract`.

## 54. Service activation of a mapping module (s1648, 5 Dec 2026; D56)

- `security.mapping_module_activate_service_v1` lets Coordination activate one module (fees or intakes) that qualified on the confirmed build at `mapping.activate_min_agree` and `mapping.activate_min_coverage`; logged as coordination with the figures; legacy adapter off for the field. Spec `cf-247-s1648-mapping-activate-service-contract`.

## 56. The cycle runs each active module on its own (s1651, 5 Dec 2026; renumbered from s1649)

- `security.mdg_cycle_module_plan_v1` gives the modules a university runs; with a build named, only versions bound to it after its confirmation (D53). The cycle start runs a burst per module and groups reader jobs both / fees / intakes (`mdg_cycles.job_domains`); the admit takes from each job only its module; the daily candidates use the plan on `cycle.intended_reader_build`. Spec `cf-247-s1651-cycle-per-module-contract`.

## 57. The completeness evaluator runs on a schedule (s1652, 5 Dec 2026)

- Job `mdg-evaluate` (every 5 minutes, `batch.mdg_evaluate`) runs `security.mdg_evaluate_tick_v1`: settles dirty completeness keys of fees and intakes and steps every admitted controller cycle, so burst keys deliver or hand over at their limit. Spec `cf-247-s1652-mdg-evaluate-job-contract`.

## 58. Intakes qualify as admitted ⊆ mapping (s1653, 6 Dec 2026; C75)

- `uni_adapter_mapping_qualify_v2` baseline `admitted_subset`: the share of admitted intake rows the mapping reads with the same start date, plus a checked sample of mapping-only rows against the stored page text (`mapping.qualify_subset_sample`); `mapping_module_activate_service_v1` reads it and refuses on a failed or pending sample. Spec `cf-247-s1653-qualify-admitted-subset-contract`.

## 59. The university run, part 1 (s1654, 6 Dec 2026; D59, C73, D58)

- Run record (`university_runs`, `university_run_steps`), one Firecrawl map of the university's own site (`security.ondemand_site_map_v1`, edge `ondemand-crawl` action map, one credit, at most every `fetch.remap_days`) filling the download plan (`university_fetch_plans`: course by code or exact title slug, fee list, calendar, English policy; stored addresses never fetched again), `security.university_run_start_v1`, and the hourly `lessons-hold` job. Fetch once (s1655) and read and admit (s1656) follow. Spec `cf-247-s1654-university-run-part1-contract`.

## 60. The site map's answer reaches the plan (s1655, 6 Dec 2026)

- The plan is built by equality joins (path tokens against course codes, path segments against exact title slugs), inside the statement time-out at university size; a map with no answer after `site_map.stale_minutes` is closed (credit settled, run failed) before a new one. Spec `cf-247-s1655-site-map-answer-fix-contract`.

## 61. Each module qualifies on its own (s1656, 6 Dec 2026; C44, C77)

- `uni_adapter_mapping_qualify_v2` lists `modules_passed` and saves a draft when either module passes; fees compare by basis (total = annual × full-time years; below one year annual and total are the whole-course fee). The service activation refuses MODULE_NOT_PASSED. `security.provider_extra_domain_service_v1` is Coordination's extra-domain path. Spec `cf-247-s1656-per-module-qualify-contract`.

## 62. The run maps deep enough (s1657, 6 Dec 2026)

- A run maps every host of the university and the website's course area from the active mapping (`security.ondemand_site_map_v2`); the plan matches the university's own code learned from the bound page address and keeps course pages inside the mapping's pattern; `security.university_run_plan_gate_v1` plans the run only at `university_run.min_plan_coverage` of the linked courses. Spec `cf-247-s1657-run-map-depth-contract`.

## 63. First-write intakes on a sample, and qualification fixes (s1658, 6 Dec 2026; C81)

- `uni_adapter_mapping_qualify_v2` baseline `sample_only` judges first-write intakes on a checked sample, read by the service activation; the qualification page list is stored HTML only; coverage never exceeds 1; a new university run supersedes an open run that fetched nothing. Spec `cf-247-s1658-sample-only-and-fixes-contract`.

## 64. Host list everywhere; bound links in the plan (s1659, 6 Dec 2026; D58)

- Capture, discovery crawl and site map test hosts against `security.provider_hosts_v1`; a run plans each linked course's bound address (on-host, inside the pattern); the gate reports unplanned courses by reason. Spec `cf-247-s1659-hosts-and-bound-links-contract`.

## 65. Duration fees find the course; pattern pages; page_label (s1670, 6 Dec 2026)

- `uni_adapter_mapping_qualify_v2` carries each page's course for the duration-aware fee compare; sample_only reads on-demand captures; `security.mapping_qualify_pages_v2` gives a new view's qualification pages; the mapping checker accepts year_context page_label (C84). Spec `cf-247-s1670-duration-fees-pattern-pages-contract`.

## 66. An admitted cycle's bursts settle their clean members (s1671, 6 Dec 2026)

- Once a cycle is admitted, its step hands over burst members whose completeness rows are clean and evaluated since their start (unchanged or ready), so the bursts end drained instead of waiting for max_until. Spec `cf-247-s1671-burst-settle-clean-contract`.

## 67. Requalification kept; Layer 1 lifecycle list; intake block; refusal reason (s1672, 6 Dec 2026; C86)

- `pipeline.mapping_module_qualifications` keeps a requalified version's module passes for the activation service; `security.layer1_course_lifecycle_list_v1` leaves listed courses out of the run gate and shows them in the Layer 1 read; sample_only coverage over pages matching `intake_block_re`; a refused capture always names its reason. Spec `cf-247-s1672-requal-lifecycle-block-refusal-contract`.

## 68. page_scripts; lifecycle withdrawal (s1673, 6 Dec 2026; D58, C86)

- `security.page_scripts_read_v1` lists a stored page's script src values and inline-script URL strings through edge `ondemand-crawl` action scripts (storage only, no fetch), kept in `pipeline.page_script_reads`; `course_lifecycle_proposal_withdrawn` closes a lifecycle proposal. Spec `cf-247-s1673-page-scripts-withdrawn-contract`.

## 69. Shared addresses; redirects on own hosts; sample size (s1675, 6 Dec 2026)

- The run gate counts a shared bound address for every course bound to it; page capture follows a redirect to an https address on the provider's hosts and otherwise names the target; a sample_only pass needs enough pages. Spec `cf-247-s1675-shared-redirect-sample-contract`.

## 70. Lifecycle list speed (s1676, 6 Dec 2026; main-green-fix)

- `security.layer1_course_lifecycle_list_v1` reads the layer1 events by `admin_control_events_area_created_idx` and joins courses by primary key (82 ms, was 3.2 s). The Layer 1 read that carries it stays inside the screen's wait. Spec `cf-247-s1676-lifecycle-list-fast-contract`.

## 71. Stale md5 pre-checks caught before merge (s1677, 6 Dec 2026)

- A migration pre-checks the md5 of each function it changes. When two open releases touch one function, the second's pre-check goes stale the moment the first merges. Pre-flight check 7 compares a migration's md5 pre-checks with the functions main replaced after the branch split, and auto-merge runs it just before merging (`PRE_MERGE_CHECK`). s1677 applied s1673's page_scripts objects after s1673's pre-check refused at deploy. Spec `cf-247-s1677-apply-s1673-pre-merge-check-contract`.

## 72. University API sources: GET with a Cookie header (s1678, 6 Dec 2026; route 4)

- Some sites render a program's requirements from cookies a form sets. A university API source lists the provider's programs × backgrounds, each one GET address and Cookie on the provider's own hosts, captured once (D58) through `security.ondemand_page_capture_v2`. The cookie goes on the direct read only, never to Firecrawl or another host. Carleton is the first (1,572 requests). Spec `cf-247-s1678-api-source-cookie-capture-contract`.

## 73. Engine E1: workflows as data (s1679, 6 Dec 2026; D61)

- A university run follows a template (`university.standard`: plan, fetch, read, admit, validate, publish, report). One dispatcher advances every open run by its template's stage kinds, and a starter opens runs on the cadence within the per-country limit; both are rollup targets. Design: `docs/platform/2026-12-06-D61-D62-ENGINE-DESIGN.md`. Spec `cf-247-s1679-engine-e1-workflows-contract`.

## 74. Engine E2: the reconciler (s1680, 6 Dec 2026; D62)

- One reconciler applies recovery rules as rows: stale consumer refresh, dead-man flags for jobs, runs and stages, and the release-record verifier; every action is kept. It retires mdg-daily-cycle once universities run end to end through workflows. Spec `cf-247-s1680-engine-e2-reconciler-contract`.
