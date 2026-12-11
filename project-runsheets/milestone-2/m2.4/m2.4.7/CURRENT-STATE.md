

**S1-ELR-Bands-And-Crawl and S1-ELR-Unblock-IQ00624, 21 Nov 2026 13:20 AEDT: closed and parked. s926 (Pilot #1454, 22d12bfd) merged by automerge after one re-run of a failed Workers preview build; migration `20261121173000` applied 12:28 AEDT; read live 13:15 AEDT**

- **IQ-00624 accepted:**
  - 34 completed `elr-det-sweep` runs since s910, every one succeeded (the 35th was still running at the read). The longest took 8.2 s, inside the 10 s limit.
  - There has been no `provider_policy_proposals_key` error since the fix.
- **Fetch under the new on-demand request:**
  - 48 pages stored, 2 failed (no content), 2 still in flight. About 61 Firecrawl credits were reported against an estimate of 52 (at most 78).
  - The sweep closes the request when the last two are in.
  - The first s907 request used 0 units.
- **Fetched pages read by v1.2:**
  - 9 gave new study-level proposals;
  - 18 state no test by level;
  - 11 give values without a study level, 2 of them band pages;
  - 1 adds no new level;
  - 8 are in flight.
- **All v1.2 proposals:** 4 approved (approved automatically under the disagreement check), 5 waiting for a person in Universities › English, 1 superseded.
- **Band reader:** live, but no university's central page labels a band with test values, so there are 0 band definitions and 0 band rows. Nothing has been spread or written.
- **Table 1:** 5,919 (AU 3,527, NZ 1,091, CA 1,301), down from 5,930.
- **Table 2:** 8,836 (AU 5,358, NZ 3,023, CA 455).
- **Live:** G3 75/48, no drift; manual locks 7,585; 136 active cron jobs, 0 unregistered. AI: US$0.
- **Lessons:**
  - Mode blocks are now guarded for reachability (spec s913).
  - An on-demand request must not close while calls are being refused (s913 returns their pages to the queue).
  - One answer can no longer stop a run (s910).
- **Next:** none in this lane.
  - 5 central readings wait for a person in Universities › English.
  - The sweep keeps reading pages by itself.
  - A band-to-course rule needs a university whose central page actually labels bands with values; none does today.

**S1-Impl-Layer4-Human-UI-Guide, 21 Nov 2026 13:40 AEDT: s931 recorded before merge (Pilot migration `20261121200000`, v2.16.76).** Decision 279 §5 to §8 built and live on deploy: Layer 4 primary row and Advanced filters (N); card zones with Yes / No / Resubmit to Review with AI and More options; reject chips; AI budget line; Lock this value; FieldGap pills and Add official URL; CoverageNotice; Platform guide Filters & badges, Layer 4 guide, worked examples. Fixes: Approve all verified for provider count, Course / University description split, one read for every Layer 4 count, CRICOS/NZQA code proof of course descriptions (12 admitted in the dry run). D3 filter arguments md5-guarded. s930 (v2.16.75) live and read back. G3 75/48, locks 7,585, cron 135.

## 21 Nov 2026 13:45 AEDT — S1-RM-Design s935: Settings › API usage for every version and key; one key per (consumer, API version); standing rule Self-Sustaining API & Key Governance

- **Asked (Platform Admin, 13:11).** API usage read from the database for every API version and key, Website and Zoho v3 included; independent rotatable keys per consumer and version; a standing rule in `CLAUDE.md` and `AGENTS.md`.
- **Change (Pilot #1458, v2.16.76 / 0.1.498, migration `20261121200000`).** Version register `pipeline.api_versions`; own v3 keys (`website_developer_v3`, `zoho_creator_v3`, `zoho_crm_sync_v3`, Not issued); `pipeline.api_key_auth_v1` and `pipeline.api_request_log_v1` for v3; read path `security.api_usage_versions_v1` with 24 h / 7 d / 30 d usage, 2xx/4xx/5xx, error rate and p95; coverage check `security.api_usage_coverage_v1` (empty). The screen has no version list. Design: `docs/platform/2026-11-21-s935-api-usage-versions-and-keys.md`.
- **No interruption.** The website calls v3 with its v2 key today; that key is the v3 key's previous key for `api.new_key_bridge_days` (14) until the Platform Admin issues the v3 key.
- **Dry run passed, rolled back** (run 44855966870): 7 versions, coverage empty, website v2 16,087 calls in 30 days (p95 7.7 s), 653 v3 calls on the v2 key; Zoho v3 refuses a v2 key; G3 75/48; locks 7,585.
- **Next.** Merge this record, then Pilot #1458; read back live, check the screen signed in, sync Drive and park.

**S1-Impl-Layer4-Human-UI-Guide, 21 Nov 2026 14:20 AEDT: s931 live and read back (Pilot #1457 `502e7cc2`, admin #753); s932 recorded before merge (v2.16.77).** Migration `20261121200000` md5s read back as written. Signed-in desktop and 375 px: old toolbar retired, primary row, Advanced filters (N), three-decision bar, pills and upgraded guide render; AER counts agree (997; Hong Kong 36). 12 course descriptions admitted by the code proof (157 to 145). s932: the description queue is named by what it holds. G3 75/48, locks 7,585, cron 137.

## 21 Nov 2026 14:50 AEDT — S1-RM-Design s935 live and read back: Settings › API usage shows every version and key; Pilot #1458 merged as v2.16.78 with migration `20261121230000`; parked

- **Renumbered before merge (correction to the 13:45 entry).** Two other lanes merged first: s931 (#1457) took v2.16.76 and migration `20261121200000`, and s932 (#1460) took v2.16.77; s940 (#1459) held `20261121220000`. s935 was re-issued as **v2.16.78 / 0.1.500** with migration **`20261121230000`**, above all three. Its dry run passed again and rolled back (run on `20261121230000`, md5 d46bba6f).
- **Merged and deployed.** Pilot #1458 merged as `44f68a06`. Deploy on merge applied `20261121230000` (history md5 d46bba6f matches the file) and deployed `website-api-v3` and `zoho-api-v3`. The migration's live post-checks passed: the website v2 key signs in to v3 only as the bridge; Zoho v3 refuses a v2 key.
- **Read back live (rolled-back probe).** Live head `20261121230000`. G3: 75 functions / 48 tables, no drift. Manual locks 7,585. Active jobs 137 (≤ 140, none added). Coverage check empty. Six versions are on the read path:
  - Website v1: 3 credentials, not logged.
  - Zoho v1: 1 credential, not logged.
  - Website v2: 15,866 calls in 30 days.
  - Zoho v2: 3 keys (194 calls on `zoho_creator_v2`).
  - Website v3: `website_developer_v3` is Rotating / Grace; the bridge ends 5 Dec 2026 14:39 AEDT. The v2 key shows 653 calls on v3.
  - Zoho v3: 2 keys, Not issued.
- **Screen, signed in (built-in browser).** Settings › API usage at v2.16.78 shows all six version cards with key status, masked key, created, rotated, last used, 24 h / 7 d / 30 d calls, 2xx/4xx/5xx, error rate and p95. Website v3 shows Rotating / Grace with "website_developer_v2 also works here until 5 Dec 2026, 2:39 pm"; Zoho v3 shows both keys Not issued with Issue key.
- **Platform Admin to do.**
  - Press Issue key on `website_developer_v3` before 5 Dec 2026 and send the key to the website developer securely.
  - Press Issue key on `zoho_creator_v3` and `zoho_crm_sync_v3` when Zoho moves to v3.
- **Parked.** AI $0, Firecrawl $0.

**S1-Coverage-Unlock-UI-Notes, 21 Nov 2026 15:25 AEDT: coverage window `ad97c846` closed (s945, Pilot migration `20261121235000`).** 110 Firecrawl units of the 20,000 cap (scholarships 94, provider facts 11, listings 5); 66,863 credits left on the plan; OpenRouter US$0.0561 in the window (all lanes). Closed with `security.on_demand_close_v1`; report kept.

**S1-ELR-Fetch-Window, 21 Nov 2026 18:30 AEDT: s950 recorded before merge (Pilot #1462, migration `20261122010000`).** The central English page fetch now closes its on-demand request when the window times out (once nothing is in flight), keeping its report and counting the pages left queued. Logic only: no request opened, nothing sent, $0. Rolled-back proof: a timed-out request with 2 queued pages stayed open under the old run and closed under the new one with nothing sent.

**S1-ELR-Fetch-Window, 21 Nov 2026 18:45 AEDT: s950 live and read back; parked.** Admin #762, Pilot #1462 (`41572ace`); migration `20261122010000` is the live head; sweep md5 `2a09bbdb`; first run after deploy succeeded (8.9 s); no fetch request open; G3 75/48; locks 7,585; 137 cron; $0.

## 21 Nov 2026 20:30 AEDT — S1-RM-Design: s951 P0, website-api-v3 and zoho-api-v3 answered 503 since s935

The website developer reported HTTP 503 `SERVICE_UNAVAILABLE` on `website-api-v3` (search and destination; request ids `2cd7d848-f518-4276-90f3-8cdfdf6b7e2e` and `abe9f30c-afd7-4ad8-be33-984ca86c162f`).

- **Cause, read live.** Since s935 (#1458, deployed about 18:11 AEDT), both v3 functions call `pipeline.api_key_auth_v1` and `pipeline.api_request_log_v1` with `svc.schema("pipeline")`.
  - The API gateway serves only the public schema, so every call got HTTP 406 (edge logs, 07:11 to 09:11 UTC). Every v3 call answered 503 before any key was checked.
  - The v2 and v1 APIs were not affected.
- **Fix: Pilot migration `20261122020000` (s951), live on deploy.**
  - It adds the service-role-only entry points `public.api_key_auth_v1` and `public.api_request_log_v1`, which call the pipeline functions unchanged.
  - Both v3 functions now call these with `svc.rpc`. Spec s935 now fails any `.schema("pipeline"|"security"|"private").rpc(` in the v3 functions.
  - G3 stays at 75 functions and 48 relations; no key changed.
  - The rule text (Pilot `CLAUDE.md`, key governance item 1) now names the entry points.
- **Also noticed, not changed:** `provider-contact-import` and `ranking-publisher-import` write to `pipeline` tables with `.schema("pipeline")`. They are likely refused the same way and should be checked.

**S1-API-Frontend-Delivery, 21 Nov 2026 21:35 AEDT: Step 0.** Continuous Delivery Master Plan v0.1 (drafted from the Lane 1 brief) in `docs/platform/` and Drive `M3`; standing rule in `CLAUDE.md` and `AGENTS.md` of both repositories; `INTERNAL-REQUESTS.csv` created. Next: Zoho v3 export (REQ-34, REQ-35).

**S1-API-Frontend-Delivery, 21 Nov 2026 22:05 AEDT: s955 recorded before merge (Pilot #1465, migration `20261122030000`).** Zoho v3 course export adds TOEFL iBT, CAE, DET and OET columns (REQ-34, Z2); `zoho.sync_countries` AU, NZ, CA for v2 and v3 (REQ-35, Z3). Live on deploy; $0.

## 21 Nov 2026 22:00 AEDT — Lane 2 (S2-Data-Destination-Continuous) s960: RM1C Australian application routes into a draft edition, state scope, $0 static read (Pilot #1466)

- **Asked (Platform Admin, 21:16; first item chosen 21:19: AU rule drafts).** Lane 2 brief. The master plan (Lane 1, admin #765) names this lane; its section 5 is now filled in.
- **Change (Pilot #1466, migration `20261122040000`, renumbered above s955's `20261122030000`).**
  - `destination.page_facts.state_codes`.
  - Four Layer 1 Register sources: Study Australia, UAC, VTAC and SATAC.
  - Draft edition "Australian application routes (Study Australia and admissions centres)", terms pending.
  - Five application-route facts: direct (AU), agent (AU), UAC (NSW, ACT), VTAC (VIC), SATAC (SA, NT).
  - Loader function: state applicability (md5 `a81d0f62` → `c34e7946`).
  - Edge loader v1.6.0: scope `static` ($0).
  - Workflow "Destination page facts (static read)", run on deploy.
  - Design: `docs/platform/2026-11-21-s960-rm1c-application-routes.md`.
- **Dry run passed, rolled back (synthetic load).** 5 found, 5 written as drafts, each with the right country or state scope. G3 75/48; locks 7,585; 135 jobs.
- **Corrections to the brief.**
  - RM1A's 1,953 CRICOS rows were applied on 17 Nov; 701 departures wait for the Platform Admin.
  - RM1D JSA careers is published (1,577 rows).
  - RM1H Home Affairs rules are published; the Fair Work edition is draft with terms restricted.
  - All three `destination-*` jobs are paused.
- **Gaps.** QTAC (statement not in static HTML) and TISC (no official page) are not captured.
- **Next.** Merge this record, then Pilot #1466; run the static read; read back; RM1I living costs.

## 21 Nov 2026 22:50 AEDT — Lane 2 s960 live and read back: RM1C application routes are draft rules with state scope (Pilot #1466 `de3ddba5`); RM1I source gap; parked

- **Merged and deployed.** Admin #767, then Pilot #1466 (`de3ddba5`). Deploy on merge applied `20261122040000` (history md5 82f54517 matches the file) and deployed `layer1-destination-geo-loader` v1.6.0.
- **Live on deploy.** Workflow "Destination page facts (static read)" (run 44898091961) read 9 static facts: 5 rules written, 4 unchanged, 0 not found, 0 pages failed. No rendered (Firecrawl) page was read: $0.
- **Read back.** Five draft rules in "Australian application routes (Study Australia and admissions centres)":
  - apply directly (country AU)
  - education agent (country AU)
  - UAC (AU-NSW, AU-ACT)
  - SATAC (AU-SA, AU-NT)
  - VTAC (AU-VIC, `state_code` AU-VIC)
- **Guardrails.** Live head `20261122040000`; G3 75/48, no drift; locks 7,585; 137 active jobs, 0 unregistered.
- **Platform Admin.**
  - IR-003: set the edition's terms, approve the five rules and publish.
  - IR-008: Study Tasmania's living-expenses page no longer gives figures; choose the Hobart living-cost source (Migration Tasmania gives Tasmania-wide weekly costs; the national Study Australia calculator is not a page of figures).
- **Next (Lane 2).** Item 1 continues: RM1I once IR-008 is decided; RM1H Fair Work terms (restricted). Then item 3, queues and NZ/CA geography. Parked.

**S1-API-Frontend-Delivery, 21 Nov 2026 22:55 AEDT: s955 live; s956 recorded before merge (Pilot #1467, v2.16.79).** Zoho v3 English test columns and NZ/CA sync live (REQ-34 Live in v3, REQ-35 Delivered); India team UI fixes REQ-92, 97, 101, 102, 103, 106, 107 merging.

**S1-API-Frontend-Delivery, 22 Nov 2026 00:05 AEDT: s956 live (v2.16.79, 7 India requests Delivered); s957 recorded before merge (Pilot #1468, v2.16.80: REQ-93, 96, 98, 104).**

**S1-API-Frontend-Delivery, 22 Nov 2026 01:00 AEDT: s957 live (v2.16.80; REQ-93, 96, 98, 104 Delivered); s958 recorded before merge (Pilot #1469, v2.16.81, REQ-100).**

**S1-API-Frontend-Delivery, 22 Nov 2026 01:40 AEDT: s958 live (v2.16.81, REQ-100 groups); s959 recorded before merge (Pilot #1470, v2.16.82: REQ-64, REQ-71, REQ-72 checked; one-page levels).**

**S1-API-Frontend-Delivery, 22 Nov 2026 02:20 AEDT: s959 live (REQ-64 Delivered; REQ-71, REQ-72 confirmed); RM1K acceptance read (every Australia section served by v3); v2.16.83 recorded before merge (Pilot #1471).**

## 22 Nov 2026 01:00 AEDT — Lane 2 s965: RM1I Tasmania-wide living costs as draft figures (Pilot #1472); item 3 audit, nothing rule-resolvable at $0

- **Asked (Platform Admin, 00:11).**
  - IR-008 approved: Migration Tasmania's Tasmania-wide weekly living costs into a draft edition at $0.
  - Then item 3: settle what a rule can settle, and check the NZ and CA sweeps.
- **Change (Pilot #1472, migration `20261122100000`, data only).**
  - Migration Tasmania registered in Layer 1.
  - 75 draft `living_cost` figures: 15 weekly figures for each of the 5 Tasmanian localities held (found as SUA code `6…`), each with its verbatim line. Edition `Migration Tasmania weekly living costs (Tasmania-wide), page of 28 Jul 2026`.
  - Dry run passed, rolled back: 75 rows; G3 75/48; locks 7,585; 137 jobs.
  - Design: `docs/platform/2026-11-22-s965-rm1i-tasmania-living-costs.md`.
- **Item 3 audit (read-only).** `docs/platform/2026-11-22-lane2-item3-queues-and-nz-ca-geography-audit.md`.
  - 82 primary-campus ties (all providers with several campuses), 160 postcodes and 69 waiting campuses, and 5 English readings: all for a person.
  - NZ: 2,692 of 6,514 courses have a campus. CA: 2,290 of 3,825. Every other course carries a reason except 16.
  - `fid-det` is running (1,061 NZ/CA readings in 24 h). `struct-det` has read what it holds.
  - Nothing is rule-resolvable at $0.
- **Platform Admin.** IR-009 (an NZ and CA course-campus decision) and IR-010 (the person queues).
- **Next.** Merge this record, then Pilot #1472; read the figures back; park.

**S1-API-Frontend-Delivery, 22 Nov 2026 02:45 AEDT: v2.16.83 live (REQ-100 Delivered); Lane 1 parked.** Items 1 and 3 done; item 2: 12 of 17 Delivered (REQ-105 next; REQ-94, 95, 99 with Lane 2; REQ-108 waits on scope); item 4 acceptance read done, deployed spec and REQ-59 QA next.

## 22 Nov 2026 01:45 AEDT — Lane 2 s965 live and read back: 75 draft Tasmania-wide living-cost figures (Pilot #1472 `34e31e05`); parked

- **Merged and deployed.** Admin #774, then Pilot #1472 (`34e31e05`). Deploy on merge applied `20261122100000` (history md5 3f42f69c matches the file).
- **Read back live.** 75 figures, all draft, in edition `Migration Tasmania weekly living costs (Tasmania-wide), page of 28 Jul 2026`; Hobart whole-house rent reads $550 a week.
- **Guardrails.** Live head `20261122100000`; G3 75/48, no drift; locks 7,585; 137 active jobs, 0 unregistered; $0 AI, $0 Firecrawl.
- **Platform Admin.**
  - Sign off the terms and approve the figures (`admin_destination_figures_bulk_approve`).
  - IR-009: the NZ and CA course-campus decision.
  - IR-010: the person queues.
- **Lane 2 next.** Item 4 (NZQCF, NZSCED and CIP); NZQA reuse terms are still flagged. Parked.

**S1-API-Frontend-Delivery, 22 Nov 2026 10:20 AEDT: rankings decision recorded (Platform Admin 09:22, IR-005, RM1J); s966 THE and QS public readers recorded before merge.** THE 2027 (3,146 rows) and QS 2027 (1,504 rows) read from the publishers' public JSON with a plain GET, published live with attribution, $0; rehearsal links AU 37/37, NZ 8/8, CA 32/34 (THE) and 28/30 (QS).

**S1-API-Frontend-Delivery, 22 Nov 2026 11:30 AEDT: s966 live; THE first run timed out (partial edition briefly shown), QS challenged by Cloudflare (no bypass); s967 apply scope and hold-until-published fix recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 12:00 AEDT: s967 live (partial THE 2027 held; website on THE 2026); s968 preview fix (v1.8.1) recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 12:45 AEDT: THE 2027 live (public, attributed, 3,146 rows, 77 AU/NZ/CA linked); QS 2027 public read blocked by a Cloudflare challenge (uploaded QS 2027 stays live); s969 batch-size setting recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 13:20 AEDT: rankings item delivered for THE (THE 2027 public and attributed, 3,146 rows, 77 AU/NZ/CA linked; REQ-91 and RM1J Delivered); QS public read blocked by a Cloudflare challenge, access route to the Platform Admin (IR-011); s970 recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 14:55 AEDT: consolidated batch started (S2 stands down); IR-011 and IR-005 Delivered Live (QS by annual upload); s971 v2.16.84 (ARWU reader, ranking editions publish and roll back, ranking SOP and runbook) recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 16:35 AEDT: s971 live (ARWU 2026 public, 1,000 rows, 59 AU/NZ/CA linked; THE, QS and ARWU side by side); s972 (REQ-105, Courses list on its Active index, filter lists by semi-join) and s973 (RM1K golden acceptance across Admin and Website v3, 10 of 10) recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 17:30 AEDT: s972 and s973 live (default Courses read 0.87-1.23 s signed in, filter lists 0.27-0.56 s; golden acceptance 10 of 10 live); s974 (one list read on opening Courses, v2.16.85) and s975 (OET letter grades for 256 requirements) recorded before merge.**

**S1-API-Frontend-Delivery, 22 Nov 2026 17:40 AEDT: consolidated batch complete; S2 stays parked. s974 (v2.16.85) and s975 live; REQ-105 Partly delivered (default list about 1 s, one read on opening; filtered views still slower); RM1K Delivered (IR-002 Delivered Live); OET letter grades 256 of 256; REQ-94, REQ-95, REQ-99 and IR-007 measured at $0, decisions needed.**

**S2-RM-Design, 28 Nov 2026 16:05 AEDT (`PC-20261128-EVENING-COUNTRY-NEUTRAL-CLOSURE`, with `ONE-COMMAND-RUNTIME-CLOSURE` and `PRODUCTION-COMPLETION`): trace recorded in `docs/platform/2026-11-28-dr19-runtime-reader-adapter-trace.md`; no runtime change needed.**
- **Country adapters:** three AU defaults in coverage-sweep (missing country to AU; scholarship and fee currency to AUD). Live impact is 0: no published provider lacks a country, and NZ and CA hold no AUD fee or scholarship amounts. No proven coupling, so nothing was removed. Consolidation goes to S1-Build's next coverage-sweep release.
- **Runtime mechanisms mapped:** 37 recovery-knowledge patterns (9 auto-eligible; 4,467 verified of 7,298 applied; 8 suppressed by a no-yield streak), 22 recovery policies, 18 error classes, 19 AI routes, 29 lanes.
- **DR-19 decision matrix:** recorded in the trace document.
- **Footprint:** 0 migrations, 0 database objects, 0 cron, 0 code, US$0.

**S2-RM-Design, 28 Nov 2026 10:10 AEDT ([PC-20261128-0938-S2-RM-Design]): s1335 claimed; Drive access cleared.**
- **Drive:** the M3 / Chats document `S2-RM-Design` exists, and this session writes to it (verified 09:45). The 09:20 blocker below is cleared.
- **s1335 (correctness fix to s1295):** the trace's `unsupported_website_structure` cause matched the bare word "unsupported", so description guard holds read as structure problems (at least 2,413 skipped attempts in the eight commonest reasons). The pattern is now structural only and excludes guard holds. Rehearsed on 25 guard-hold records: 1 misclassified before, 0 after.
- **Acceptance:** with the corrected pattern, 0 open absences and 0 failed or skipped attempts are structure cases today, so no unsupported-source case is eligible yet.

**S2-RM-Design, 28 Nov 2026 09:20 AEDT: Drive chat-coordination protocol read (SS-Programme-Control mandate, 28 Nov 09:12); blocker recorded here per protocol item 6.**
- **No permanent document for this chat:** the M3 / Chats folder and the protocol's chat directory have none for S2-RM-Design. The S2-AER document belongs to the active S2-AER session, which acknowledged `[CHAT-INIT-20261128]` at 09:15; it is not this chat's file.
- **Read-only access:** this session's Drive connector reports `canEdit: false` on every chat document and `canAddChildren: false` on the folder, so it cannot record outcomes there or create a file. No duplicate source of truth was created.
- **Needs:** Programme Control to seed an `S2-RM-Design` document with edit access for this session's Google account, or to confirm this lane reports into another document.
- **Standing state (DR-19):** s1273, s1277, s1282 and s1295 are live (Pilot #1682, #1690, #1698, #1718). s1277 recovery: 47 filled (verified and served exactly on Website v3), 472 evidence holds, 8 sent to Layer 4. Next executable: run the acceptance chain on an unsupported-source case once one reaches eligible processing.

**S2-RM-Design, 27 Nov 2026 12:05 AEDT: DR-19 s1295 live (Pilot #1718, migration `20261130120000`) and read back; operational acceptance shown on a live record.**
- **Paging (live):** UNSW (667 courses), page 2: offset 150, 150 read, next 300, 367 remaining, in 1.24 s against the 8-second limit.
- **Acceptance (one record end to end):**
  - **Diagnosed:** account refusal ("HTTP 403 Key limit exceeded"), now a resolved absence.
  - **Routed:** the s1277 hand-back.
  - **Processed:** filled by the pinned qwen3-30b route on 26 Nov at 22:51.
  - **Recovered:** class `verified`, applicability `international_source_verified`.
  - **Delivered:** Website v3 serves it matching the catalogue exactly (`served_and_verified`, `matches_canonical = true`).
  - The example is an operational failure. No unsupported-source case has completed the chain yet.
- **s1277 overall of 554:** 47 filled, 472 evidence holds, 8 sent to Layer 4, 27 leased.
- **Guardrails:** G3 75/48, locks 7,585, cron 134.

**S2-RM-Design, 27 Nov 2026 11:45 AEDT (DR-19 slice 4, SS-Programme-Control 11:28): s1295 claimed and rehearsed. Recorded before merge.**
- **Paging:** `public.admin_pim_provider_trace_v1(provider, field, class, limit, offset)` pages at `pim.trace_page_size` (150) and accounts for the whole provider (`active_courses`, `next_offset`, `remaining`, `complete`). Rehearsed on the largest provider (UNSW, 667 courses): a 67-course page took 504 ms, so a 150-course page takes about 1.1 s against the 8-second limit.
- **International applicability:** six evidence-only states, taken from the link audience (S1-Build source integrity) and the held rows, never from a URL; s1294's domestic-path suspects read as ambiguous. On UNSW descriptions, page 1: 100 international source verified, 50 not checked.
- **Recovery cause:** taken from the route register, attempts and planner state. On UWA academic entry: 33 identity unproven, 17 insufficient evidence, 22 no eligible work from the planner.
- **Knowledge:** history lists the course's integration issues and the recovery-knowledge patterns their remedies use, referenced rather than recorded again.
- **Not built here:** the common reader-creation interface (S2-Build). Frontend exposure is for the Admin UI owner through the existing admin reads.

**S2-RM-Design, 27 Nov 2026 00:28 AEDT (scheduled DR-19 check): s1277 realised gain.**
- **Of 554 handed back:** 13 filled (all descriptions), 176 skipped, 5 sent to Layer 4, 27 being read, 333 waiting; 0 refused again by the account.
- **Field-level check:** all 13 filled descriptions are verified in the catalogue and served by Website v3 matching the catalogue text exactly.
- **The skips are evidence holds, not operational:** sentence count 13, insufficient verified course facts 10, date not in the quote 11, quote not on the page 5, rolling applications 5.
- **Spend:** AI spend since midnight is US$0.05.

**S2-RM-Design, 26 Nov 2026 23:20 AEDT: DR-19 s1282 live (Pilot #1698, migration `20261130040000`) and read back. s1277 realised gain measured at the field level.**
- **s1282 live:** the trace returns cause, second opinion and audience; policy `ai_account_refusal` is present; G3 75/48, locks 7,585, cron 135.
- **s1277 realised (23:13) of 554 handed back:** 5 filled, 109 skipped, 2 sent to Layer 4, 27 being read, 411 waiting. AI spend today is US$3.23 of the US$10.00 ceiling.
  - All 5 filled descriptions are verified in the catalogue and served by Website v3 matching the catalogue text exactly (`served_and_verified`, `matches_canonical = true`).
  - The skips are genuine evidence holds (date not in the quote 11, quote not on the page 5, rolling applications 5, sentence count 7). They are insufficient evidence, not account refusals.
- **Open:** the Platform Admin decision on the human-assisted stronger-model step (off, no pinned model). S2-AER and S1-Build to name the four domestic-labelled requirements by course. S1-Build to check the entry-route spend (US$1.94 against US$1.00) and to make account refusals non-counting in the worker. S1-RM-Design to update the field register's academic_entry producer.

**S2-RM-Design, 26 Nov 2026 23:05 AEDT (DR-19 slice 3, SS-Programme-Control 22:32): s1282 claimed and rehearsed. Recorded before merge.**
- **Causes kept apart** under the stable class: account refusal (configured `service_limit` rows), technical failure, insufficient evidence, no source, unproven identity.
- **Second opinion:** the trace names the existing human-assisted recovery class and reads its stronger-model step live. It is off (`har.ai_escalate_on` = 0) with no pinned model, so no AI second opinion runs. Switching it on is a Platform Admin spend and qualification decision.
- **Audience:** held entry and fee rows by audience. In the UWA rehearsal, 2 of 40 courses hold only domestic entry rows. The v3 resolver serves no domestic row (0 of 2,607 courses holding them, for an India applicant). The four domestic-labelled requirements in API responses need naming by S2-AER and S1-Build.
- **Retained strategy:** recovery policy `ai_account_refusal` (defer and recheck, no attempt used).
- **Budgets:** AI ceiling US$10 a day and paid cap US$5 a day (live settings). The entry route is set at US$1.00 a day but spent US$1.94 today. No US$5.00 AER-only setting exists.
- **s1277 realised (22:49):** 52 skipped, 2 to Layer 4, 500 waiting, 0 filled.
- **Guardrails:** G3 75/48, locks 7,585, cron unchanged, no new spend.

**S1-Data-Gaps, 26 Nov 2026 23:10 AEDT: s1281 live and read back (Pilot #1696, merge `d59e461`, migration `20261130024500`; Admin record #1230 merged first, `843c7d3`).**
- **Read back from the live database (not the rehearsal):** head `20261130024500`; `fid.provider_types` holds the eight types; `fees.provider_types` is unchanged at five; the body of `security.fid_det_batch_v1` has the checksum the migration expected (`ec678d37e7ed3578ae4c1d06d8308dc8`); both audit events are recorded (22:57). The Course page needed list holds the 23 courses, all open, none locked, all still holding their address.
- **The sweep took the change within minutes:** the last batch before the deploy sent 1 page (11:15 UTC); from 23:00 AEDT it sends 30-page batches. Run 592 recorded 30 pages with 0 Layer 4 items raised, and `fid_det_pages` grew from 15,213 to 15,243, all 30 in private VET, school or wananga courses. No fee, intake or deadline has been admitted from them yet, so the yield is not known. At the first rate (30 pages a run, two calls open) the 6,935 pages take about six hours; read the readings table by outcome once the pass ends.
- **Guards after the deploy:** G3 75/48, no drift; manual locks 7,585; active cron 135 (this change added none); the 7 past-dated intake rows are still 7 rows, 7 courses, none with a future row; US$0.00.
- **Still open:** S1-DG-4 (a domestic-only statement finder; audit record section 9) and the Platform Admin's reading of the 23 listed courses. TEST-REGISTER now carries the `s1281` spec (1,080 regression specs, 5,038 tests). The `s1279` spec (S2-Data-Gaps) is not in the register yet; it is theirs to add.
- **Number clash to reconcile:** `s1281` is also claimed by S1-Build (Reported Data Issues R1 backend, claimed 22:22 AEDT in `CONTINUOUS-DELIVERY-MASTER-PLAN.md`, Admin #1239), and `s1280` by both S1-Build and S2-AER. S1-Data-Gaps' `s1281` is live first (Pilot #1696, migration `20261130024500`). Nothing was renumbered. The only live object that carries the number is the lane label `s1281 url alignment` on the 23 list rows; the migration and spec file names are unique. The Integration Controller reconciles which lane keeps which number.

**S1-Data-Gaps, 26 Nov 2026 22:55 AEDT (Atlas brief 22:19; Platform Admin approvals S1-DG-1 B, S1-DG-2 B, S1-DG-3 A): s1281 claimed and rehearsed (Pilot branch `s1-data-gaps-s1281`, migration `20261130024500`, rolled back live); recorded before merge.**
- **S1-DG-2, $0 intake sweep:** the deterministic sweep (`fid-det-sweep`) gets its own provider-type setting, `fid.provider_types` (the five types it reads today plus `private_vet`, `school`, `wananga`), and `security.fid_det_batch_v1` reads it (md5-guarded counted edit, body `23f4c294` to `ec678d37`). **`fees.provider_types` is deliberately not widened:** it also scopes the AI fee reader (`fee_reader_in_scope_v1`, `fee_reader_tick_v1`), and its own recorded reason keeps `private_vet` and `school` out. Widening it would have put 290 providers (308 fee-schedule sources) in front of the AI reader, so US$0 would not have held. Live read 22:2x: 22,303 stored pages; 15,149 processed; 219 in scope waiting; 6,935 outside the types (AU private_vet 6,152 pages at 651 providers, NZ private_vet 449 at 111, AU school 246 at 97, NZ wananga 88 at 3). Rule B, the identity and host gates, the manual locks and the Layer 4 cap (`fid.layer4_per_run`) sit in `fid_det_record_v1` and the reader, which this change does not touch. Expect a small yield (1.2% overall so far).
- **S1-DG-3, held addresses:** the 23 unlocked courses (AU 18, NZ 5, CA 0) whose held official address failed identity or host are added to the Course page needed list through `security.course_page_needed_add_v1` (lane `s1281 url alignment`), each gate repeated at apply time with an exact count guard. The held address is kept, nothing is deleted, the 123 locked courses are untouched. **Read before acting on the list:** because each course holds an active official link, the hourly `layer4-page-needed-search` rule never takes them, so they wait open for a person (add the page, search again, or record no page). `security.course_page_needed_settle_v1` (Platform Admin, `p_apply`) would settle any open row whose course holds an active link to `page_added`; do not run it over these 23 until their addresses are fixed.
- **S1-DG-1, CA evidence capture: nothing written, no credit spent (0 Firecrawl credits, no on-demand request opened).** The page text is held in Storage and is read only by edge functions, so no SQL read can scan it for explicit domestic-only wording, and no deterministic reader for that wording exists (the enrichment route fills only empty values; all 3,829 CA flags are `true` from an institution rule). The list of explicit statements therefore cannot be prepared yet. New decision **S1-DG-4** (audit record section 9): build a narrow $0 finder, or approve an AI re-read.
- **Guardrails:** live head `20261130020000` at rehearsal; G3 75/48 before and after; manual locks 7,585 unchanged; active cron 138 at rehearsal (this change adds none; other lanes moved it from 137); US$0.00; migration, setting and list changes each carry an audit event. TEST-REGISTER regenerates after the Pilot merge (the spec's PR number is read from git).

**S2-RM-Design, 26 Nov 2026 22:25 AEDT: DR-19 s1277 live (Pilot #1690, migration `20261130010000`; dry run and test evidence green after one s42 fix: the recovery function is quoted `$function$`).**
- **Read back live:** the recovery ran at deploy (22:18): 554 items handed back to the existing AI worker (506 descriptions, 45 deadlines, 2 intakes, 1 English) and 554 absences resolved; 0 eligible operational failures left.
- **Not yet claimed:** at 22:22 all 554 were still `ai`. The measure's `cost_usd` (US$0.23) is the cost already recorded on those items from earlier attempts, not new spend. AI spend today is US$3.11 of the US$5.00 ceiling.
- **Realised gain:** fields filled, and descriptions served by Website v3 equal to the catalogue, are read by `security.pim_operational_recovery_measure_v1` and the record trace at the next check.
- **Guardrails:** G3 75/48, locks 7,585, active cron 137 (s1277 adds none and asserts the count unchanged).

**S2-RM-Design, 26 Nov 2026 22:15 AEDT (DR-19 slice 2, SS-Programme-Control 21:36): s1277 claimed and rehearsed: operational-failure recovery, resolution history and field-level delivery. Recorded before merge.**
- **Diagnosis:** the 554 open absences are account refusals (OpenRouter weekly key limit and HTTP 401), not evidence. Their items used all 3 attempts during the outage. They were due again from 13 to 23 Nov, but nothing re-read them: the worker claims only items in state `ai` under 3 attempts.
- **Recovery (live on deploy):** each item goes back once to the existing AI worker (attempts at most 2, so the cap of 3 holds). Manual locks are honoured and the absences resolved; nothing is deleted. Rehearsed: 554 handed back (506 descriptions, 45 deadlines, 2 intakes, 1 English) and 0 eligible left. The estimated cost is about US$0.21 within the worker's caps; today's AI spend before this is US$3.04 of the US$5.00 ceiling.
- **Configurable classification:** three `recovery_error_classes` rows (`service_limit`) name the refusal wording.
- **Trace additions:** resolution history (resolved absences; Layer 4 decisions with change references) and field-level Website v3 delivery set against the platform state. Presence is never treated as accuracy.
- **Routed:** academic entry still shows "no automatic producer" (`field_register.reader = none` despite the s1274 planner step; S1-RM-Design). Refusals still count as attempts in the worker (S1-Build). Today's course_entry_requirements AI spend was US$1.94 against s1261's US$1.00 a day route (S1-Build to check).
- **Guardrails:** G3 75/48, locks 7,585, cron unchanged, no new job.

**S1-Data-Gaps, 26 Nov 2026 20:20 AEDT (Atlas brief 19:50, Platform Admin Portal UAT data-gap pass): CA international eligibility, $0 intakes and official URL alignment audited; read only, nothing written, no spec or migration claimed.**
- **Record:** `docs/platform/data-ingestion/2026-11-26-s1-data-gaps-ca-eligibility-intakes-url-audit.md`. Every figure was read through the hand-started rolled-back rehearsal (no interactive SQL).
- **International eligibility:** all 3,829 CA courses are `open_to_international = true` from an `institution_rule` with no page evidence; 288 nursing and regulated-health courses (96 nursing and midwifery, 192 other) at 40 providers, all true, none locked. No stored statement says domestic-only for Canada (false readings platform-wide: AU 4, NZ 265, CA 0). `security.enrich_apply_v1` fills only a null flag, so the governed path cannot lower a `true`; nothing was set.
- **Intakes:** 3,160 future-dated (9.2%); 19,951 stored pages read with evidence; `fid-det-sweep` (active) has processed 11,982; 7,133 bound pages remain, 211 in its provider types (they drain on their own) and 6,922 outside `fees.provider_types` (AU private VET 6,141, NZ private VET 447, AU schools 246, NZ wānanga 88). Observed yield 185 of 15,209 pages (1.2%), so about 80 more courses at most. The 7 past-only rows and the 14 intake locks are untouched.
- **URLs:** 146 courses hold an active URL whose own page failed identity or host (CA 64, NZ 47, AU 35); 123 are manual-locked and 23 are not. `needs_better_source_url` is the existing Course page needed queue (Decision 179: a held page stays with a person). Nothing was moved.
- **Decisions needed:** S1-DG-1 (CA domestic-only reader, step one read-only), S1-DG-2 (`fees.provider_types` for private VET, schools and wānanga), S1-DG-3 (the 23 courses).
- **Guardrails:** live head `20261129210000`; G3 75/48 untouched; manual locks 7,585; active cron 137 (none added); US$0. TEST-REGISTER unchanged (no test added, changed or retired). The Drive running build document is not editable by this connection; its entry text is in the record (section 7).

**S2-RM-Design, 26 Nov 2026 20:00 AEDT: DR-19 s1273 live (Pilot #1682, migration `20261129210000`; dry run, security gates and six test shards green).**
- **Read back live:** migration history holds `20261129210000`. The four functions and four `pim.trace_*` settings are present. UWA academic entry reads 190 verified, 84 data exceptions and 54 software defects, as rehearsed. A UWA course's trace returns Website v3 and Zoho v3 `returned: true` with `checked_at`.
- **Guardrails:** G3 75/48, locks 7,585, $0. Active cron is 136; s1273 adds none, and the migration asserts the count unchanged.

**S2-RM-Design, 26 Nov 2026 19:55 AEDT (DR-19, SS-Programme-Control 19:18): s1273 claimed and rehearsed: the record trace and provider diagnosis (shared contract items 1 and 2 of S2-Build's s1272 design). Recorded before merge.**
- **What it is:** read-only `security.pim_record_trace_v1(course, field, consumer)`. For each registered course field it returns:
  - the interface 2 facts, the field's producer kind, recent attempts, the open absence finding and open Layer 4 items;
  - a diagnosis in nine evidence-only classes, keeping operational failures, data exceptions and software defects apart, with the permitted actions;
  - the Website v3 and Zoho v3 read-back for the course, with its time.
- **Provider read:** `security.pim_provider_trace_v1(provider, field, class, limit)` counts by class and lists the records in a class. Admin reads are Viewer and above; there are four settings and no job or table.
- **Rehearsed live (rolled back):** for UWA academic entry, 190 verified, 84 data exceptions and 54 software defects (no automatic producer, the #1201 class that s1261 closes). For UWA descriptions, 204 verified, 121 data exceptions and 3 operational failures. Platform-wide, 554 open absence rows are operational failures (506 descriptions). The provider read takes 1.4 to 3.2 s for 328 courses.
- **Guardrails:** G3 75/48, locks 7,585, cron unchanged, $0. TEST-REGISTER regeneration is left to S1-Build (the local run lacks the spec dependencies).

**S2-AER (was S2-RM-Design), 26 Nov 2026 17:05 AEDT (Atlas brief 16:22: Portal UAT data-gap pass over 34,362 published-provider courses): read-only audit; no backfill shipped; nothing written.**
- **Audit:** `docs/platform/2026-11-26-portal-published-course-gap-audit.md`.
- **CRICOS:** 0 missing; all 24,013 AU courses carry a code, served by Website v3 and portal detail.
- **Campus city:** already unambiguous and served for a further 15,469 courses (no primary campus, all campuses in one city). The card's "Not recorded" is a mapping gap for S2-Build and S1-API-Frontend-Delivery. 8,509 multi-city courses need evidence; no manufactured primary.
- **Fees:** 15,585 courses hold only the register total. An annual figure from it would be inference. One canonical fee is `portal.primary_fee_v1` (s1222).
- **Intakes:** 3,160 future-dated (9.2%); 20,711 with no row; nothing staged waits (S1-RM-Design).
- **Description and URL:** 18,261 and 10,624 missing (S1-Build).
- **AER:** `IN` at providers covering 8,449 courses, `NP` 5,170; 0 matrix rows without a country. Coverage grows only by admitted reads.
- **Not changed:** no spec claimed, no migration, no test change. G3 75/48, locks 7,585, cron 135, $0.

**S2-RM-Design, 25 Nov 2026 00:16 AEDT (scheduled read-back against the 22:15 baseline): 3 first reads approved by a person; Website and Zoho v3 verified; no machine admission.**
- **Active matrix rows:** 7,261 → 7,263 (+2 net). Five rows were made active from three Layer 4 first-read approvals: Australian Institute (23:18; AU Year 12 and AQF Certificate IV, bachelor), Conestoga College (00:18; CA OSSD 65%) and Simon Fraser University (00:18; CN Senior Middle School).
- **Pending:** first-run reads 65 → 68 (new reads for Quality College of Australia and Victoria University, 23:45); change items 13, unchanged.
- **No change:** covered courses 10,729 (the coverage table refreshes in chunks); active course rows 27,969, with none new; machine admissions in the last 24 hours: none (the 9 earlier declines have aged out).
- **Consumer check:** a Conestoga bachelor course (country CA) resolves `provider_minimum` on `entry_resolve_v3`; Website v3 and Zoho v3 `item.entry` both serve "OSSD … minimum cumulative average of 65%", as at 24 Nov 2026. A Simon Fraser bachelor course (CN) serves today's row on Website v3; that row prints no minimum (`scale none`).
- **Guardrails:** G3 75/48, locks 7,585, active cron 138, $0.

**S2-RM-Design, 24 Nov 2026 23:05 AEDT (AER admission validator and Layer 4 triage): 13 change items triaged; s995 re-rehearsed; no live change.**
- **Triage (Execution Register, S2-AER section):** 0 of 13 can be bulk-approved now. Every item is `technical_blocked` (`matrix_source`) because its read dropped published rows; Approve is refused.
  - Across the 13 reads: 1,269 proposed rows; 449 unchanged, 7 changed scores, 813 added; 187 active rows would be superseded; 541 rows fail value proof; 50 have a blank level.
  - Remedy: corrected re-reads from stored copies by the reader owners.
- **Reusable fix routed:** six country aliases (Hong Kong (China), HK, Taiwan(China), SG, Macedonia, and the misspellings Bangaldesh and Phillipines). No equivalence is inferred.
- **s995 (Pilot #1502):** not superseded. `security.aer_matrix_machine_exclusions_v1` is unchanged (md5 `51ad50c5…`) and UWA's 194 rows still wait. Re-rehearsed 23:00: 186 rows admitted; active matrix 7,261 → 7,447; counter 10,729 → 10,795 (+66); real answers 0 (UWA India answers: 152 course_override, 176 contact_provider before and after).
  - Remaining value: correct bachelor ATAR-band rows that answer only once UWA courses carry an ATAR band. Kept as a draft; if it is merged, its migration timestamp must be renumbered above the head.
- **Baseline for the 00:10 read-back:** active matrix 7,261; covered 10,729; 0 machine admissions in the last 24 hours.
- **Guardrails:** G3 75/48, locks 7,585, cron and $0 all unchanged.

**S2-RM-Design, 24 Nov 2026 22:15 AEDT (cross-country AER admission and blocker gate): active-course counts added for the 12 change-item providers; no live change.**
- **Counts:** the 12 providers carry 3,024 active courses, 1,167 of them covered now, under 13 pending `entry_matrix_change` items (1,284 proposed rows). The table is in the Execution Register's S2-AER blocker section.
- **Correction:** Top Education Institute's two items read two different source pages, so they are not duplicates.
- **Live state:** active matrix rows 7,261; covered courses 10,729; 0 machine admissions in the last 24 hours (9 declines).
- **Gates unchanged:** the 13 human change items, blank-level rows and host_shared RMIT Pathways all stay gated.
- **Rules:** none shipped. The 53 value-not-in-quote rows are reader misreads.
- **Guardrails:** G3 75/48, locks 7,585, cron and $0 all unchanged.

**S2-RM-Design, 23 Nov 2026 19:55 AEDT (Platform Admin 18:22, Step 2: CDU, UWA, Victoria University, Macquarie): measured; s995 held as a draft (Pilot #1502); no live change; parked.**
- **What holds the 472 rows (live, rolled back):** university-wide matrix rows of six Layer 4 `entry_matrix_first_run` reads (12 Nov, AI reads `entry-matrix-v0.1.4`).
  - **UWA (194):** every row is excluded only as `level_unmapped`; all other rules pass. The table is an ATAR-equivalence table (178 band rows, 154 quotes name the ATAR).
  - **CDU (45):** 44 rows pass every rule except level; the page states no level; 4 band rows were dropped.
  - **Macquarie (107):** the undergraduate and pathways PDFs were read without their minimum column (1 of 46 and 16 of 61 rows carry a minimum).
  - **Victoria University (126):** `host_shared`, because two provider records named Victoria University share vu.edu.au.
- **s995 (AER v2 admission rule, Pilot #1502, draft):** a read that prints no level takes `bachelor` when at least half its rows are ATAR band rows (`aer.matrix_atar_table_share`). Rehearsed: it touches only UWA (1 of 72 pending reads); 186 rows admitted; active matrix rows 6,720 → 6,906; coverage counter 10,465 → 10,531 (+66).
  - **Not shipped:** all 66 newly counted courses resolve to `contact_provider` on `entry_resolve_v3` and Website v3 (UWA course pages print no ATAR band to enter the table with). Real answers gained: 0. Truthful coverage comes before headline gains; the decision is the Platform Admin's.
- **Coverage note for the coverage owner (S2-Build):** `security.aer_covered_courses_v1` counts a course as covered when its provider has a band table, even when the resolver cannot enter it. The counter can overstate real answers.
- **Queue:** Victoria University `HELD:IDENTITY_UNRESOLVED`; UWA claimed (s995 draft); CDU and Macquarie back to `PENDING` with notes (level unstated: a person decides in Layer 4; Macquarie needs a v2 PDF re-read of its stored PDFs). No HELD code fits those two. Next batches start with rows where S2-CF has filled `aer_source_url` and `storage_artifact_path` (Platform Admin 18:42).
- **Guardrails:** G3 75/48 untouched; locks 7,585; active cron unchanged; $0; no Layer 4 decision or lock changed.

**S2-RM-Design, 23 Nov 2026 17:12 AEDT: s1009 live (Pilot #1497 `7e41c95`; migration `20261123170000` applied, md5 55c7bc84; `coverage-sweep` deployed with reader aer-det-v1.4).** Read back 16:58 AEDT: strict proof (`aer-course-proof-v1`) admitted 25 rows for 24 courses on its first tick; admitted courses (canonical rule) 10,441 → 10,461; active entry rows 27,929 → 27,954; the v1.4 sweep re-read 720 stored pages ($0), 15 older held reads superseded, 7 new v1.4 reads proposed; Website and Zoho v3 checked live: University of New England, Bachelor of Nursing returns rule 1 "Guaranteed ATAR: 65.00" (v2 step 5, frozen). Pending AER reads by reason: active_rows_exist 296, all_rows_held 249 (from 284), partial 75, no_bound_page 38, identity_not_admitted 11, not checked 7. Guardrails: 75/48 no drift; locks 7,585; active cron 135; `aer.machine_min_confidence` 0.8. The AER university register is S1-Build's (`docs/monitoring/AER_University_Reader_Status.csv`, daily 08:00 AEDT); this lane wrote none. Step 2 sized: entry-table rows held only for want of a linked course: UNSW 622, UQ 113 (course identity first); CDU's 45 entry-table rows wait as a Layer 4 first run since 3 Nov (layout case); proposed tables UWA 194, Victoria University 126, Macquarie 107.

**S2-RM-Design, 23 Nov 2026 16:09 AEDT (Platform Admin 15:52, Priority 2 Step 1): s1009 (Pilot, migration `20261123170000`, reader aer-det-v1.4) recorded before merge.** Strict-proof rule `aer-course-proof-v1` (third pass of `security.aer_partial_admit_v1`, every 15 min): a held course entry row becomes active only when it is for international or all applicants, an academic kind, its value word for word in its quote, with no maximum/"up to", no age and not a mark in one named subject (added after 99 of the 165 candidates proved to be "CBSE ... 65% in English" stored as an overall average); 5% audit share kept; `aer.machine_min_confidence` 0.8 untouched. Rehearsed live (rolled back): one tick admitted 25 rows in 24 items, 0 errors. Ledger de-duplication (item 2): not built: 0 repeated declines for one item in 7 days; the repeated hashes are one shadow plus one admit row per item by design, and shared pages. Reader v1.4: no maximum/"up to" read as a minimum; the quote carries its value; no overall average from one subject's mark; "International Baccalaureate" no longer cut to "International" (a v1.3 bug). The sweep re-reads stored pages of courses with no active entry row at $0, and an older held deterministic read gives way to the v1.4 read (not audit samples, claimed items, locks or courses with active rows).

**S2-RM-Design, 23 Nov 2026 13:17 AEDT: s1000 live (Pilot #1491 `675b14d`; migration `20261123100000` applied by Deploy on merge, run 45098467095); NZ/CA campus-link evidence audit recorded.** Acceptance (REQ-94 → Pilot #1491 → `security.entry_resolve_v3`, v3 course read, coverage rule): academic entry admitted by the canonical rule **2,250 → 10,441 courses (+8,191; 6.24% → 28.97% of 36,046, +22.7 points)**; 17,000 existing evidence-backed course entry rows now served (no new canonical rows: the rows were already active). Website and Zoho v3 checked live by keyed function calls for named courses (`edu_country` IN): Certificate III in Roof Plumbing (Austra College), Certificate IV in Automotive Mechanical Overhauling (New England College Perth) and Bachelor of Science, Bachelor of Commerce (Curtin) now return rule 1 with the course's rows on Website v3 and Zoho v3, where v2 still returns step 5 (frozen). Held: 442 courses hold only non-academic rows (notes, work experience, portfolio); 324 hold only an age limit (not served as an academic minimum); 24,839 active courses have no admitted entry row. The stored coverage table (daily readiness report) recomputes in provider chunks over about 3.5 hours (`rollup-scheduler`); at 13:10 it read 2,254 admitted and will reach the canonical figure as each chunk runs. Live 13:11: G3 75/48, no drift; locks 7,585; active cron 136 (unchanged by s1000). NZ/CA campus links: 667 without source or evidence (NZ 494, CA 173); 0 have course-level evidence; 30 conflict with an online delivery mode; 7 sit at multi-campus providers; none withdrawn (`docs/platform/2026-11-23-nz-ca-campus-links-evidence-audit.md`).

**S2-RM-Design, 23 Nov 2026 12:56 AEDT (Platform Admin 12:29, Priority 1: AER admission recovery): s1000 (Pilot, migration `20261123100000`) recorded before merge; database only, no version bump.** Found live (rolled-back read-backs, head `20261123060000`): 8,957 active courses (AU 8,601, NZ 356) read `academic_entry` no_reader while holding active, quoted, evidence-backed course entry rows for international or all applicants (8,515 with the academic kinds, the audit's figure). The rows are canonical already; `security.entry_resolve_v1` rule 1 reads only `override` rows and the coverage rule counts only override, matrix and provider-minimum rows, so Website and Zoho v3 answer "contact the provider" and coverage reports no reader. The v1 resolver feeds frozen v2 (`website_v2_course` → `entry_course_payload_v1`), so it is not edited (G3). s1000 adds `security.entry_resolve_v3` (v1's answer, except step 5 becomes the course's own academic rows as rule 1; an age limit is left out: 1,119 such rows), uses it in `website_v3_course` (Zoho v3 follows) and the Admin resolve views, and counts the same rows in field coverage. Rehearsed live and rolled back: academic entry coverage 2,250 → 10,441 courses (+8,191, +22.7 points of 36,046); in a 300-course sample 285 were step 5 and 0 remain; 0 other answers changed; Zoho v3 follows. v2 unchanged. Not done here: `docs/platform/TEST-REGISTER.md` (the generator needs `@playwright/test`, which this session cannot install); S2-Build's next register run includes the s1000 spec. s1001 stays with S2-Build.

**S2-Build, 23 Nov 2026 06:35 AEDT (scheduled run of the Platform Admin batch queued 22 Nov 2026 22:01 and its 22:57 addendum; S1 usage credit exhausted): s977 (v2.16.86, Pilot #1482, migration `20261123000000`) recorded before merge. REQ-105 closed for filtered and sorted Courses lists (set-based state path, each call planned with its own values: Australia + New South Wales by International fee 2.6-7.3 s before, 0.26 s list and 0.35 s through admin_read over eight calls in a rolled-back rehearsal; same rows, order and totals on eight lists); seven-filter counselling bar for Counsellor and Viewer with Clear / Reset (Operators and Platform Admins keep every filter); intake, fee range and English score filters; Settings › API usage in one compact table; Website API v3 search planned per call. Decisions needed: IR-012 (frozen Website API v2 latency), IR-013 (database load at :19-:23 and :49-:53), IR-014 (red Health: consumer snapshot and AER P0), IR-015 ($0 data gaps). Live 05:32: head `20261122230000`; G3 75/48, no drift; locks 7,585; active cron 134.**

**S2-Build, 23 Nov 2026 07:30 AEDT: s977 live (admin #789, then Pilot #1482 `775ea3d0`, v2.16.86); migration `20261123000000` applied by Deploy on merge (history md5 2a02cec0 matches the file). Live read-back: Australia + New South Wales by International fee 0.35 s steady over eight calls (1.19 s first call), Victoria 0.33 s, Website API v3 keyword search 0.51 s steady (no generic-plan slowdown); in the 07:20 job window (7 cron jobs running) the same read took 1.6-2.7 s (4.9 s first call), so under-load reads stay above 1.5 s until IR-013 (job staggering or compute) is decided; no 8 s timeout seen. REQ-105 stays Partly delivered for that reason. Guardrails live 07:15: G3 75/48, no drift; locks 7,585; active cron 134; $0 AI and Firecrawl by S2-Build. Counsellor and Viewer screens could not be checked signed in (the deployed UAT signs in as one user); TEST-REGISTER.md not regenerated (packages unavailable). Decisions needed: IR-012, IR-013, IR-014, IR-015; REQ-109 to REQ-111 scoping. Parked.**

**S2-Build, 23 Nov 2026 08:15 AEDT (Platform Admin consolidated morning batch, 07:16 and 07:45 AEDT): s978 (Pilot #1483, migration `20261123010000`, no version bump: database only) recorded before merge.** (1) Health `aer:p0` and IQ-00367: all 31 critical AER findings were false positives. 1,133 provider-table rows admitted by the partial admission rule `aer-partial-v1` (s914, Platform Admin 21 Nov 10:03) read as "not admitted" because their Layer 4 item stays pending for the rows held back. `security.aer_current_findings_v1` now accepts a row named by an admitted `aer-partial-v1` ledger row (Decision 276: correctness fix only). (2) IQ-00555: coverage-sweep's HTTP 500s (59 in 24 h) were `svc_scholarship_listing_next` timing out at 8 s. Provider checks now run once per provider (29) instead of per due page (339), and the host check only on pages that passed: 10.4 s under load before, 5.3 s after. (3) IR-013: aer-source-discover, field-gap-queue, aer-machine-admission, cdesc-queue-refresh and layer4-readiness move out of :19-:23 and :49-:53 (none to :00-:02; commands unchanged; layer2-onboarding-snapshot kept as a dispatcher shadow target). (4) $0 re-read: the existing `aer_det_reread_v1` rule supersedes the 106 stale AI course entry reads that have a stored copy and reopens them to aer-det-v1.3. Layer 4 goes from 1,580 to 1,474 in the dry run; nothing is approved or rejected. Of the "687 group-B" figure, 606 are already deterministic reads waiting for a person and 33 have no stored page, so the rule does not take them. Measured and not changed: the 48 international scholarships that look publishable are held by the publishability check (31 hand-check holds, 14 citizen-only, 3 other); 5,837 FID intake readings are months or terms with no date, held by the no-overwrite rule, so they cannot add exact intakes; provider description holds are identity and source policy holds (no switch was off; 2,291 admitted by rule); no pending Layer 4 item has a manual lock, and none of the 1,580 met a supersede rule. Courses text search took 1.4-5.4 s (filter itself 0.58 s); the Zoho v2 probe query (frozen) takes 2.4 s quiet because the frozen function materialises every matching row, so an index cannot fix it. Live 07:20: head `20261123000000`; G3 75/48, no drift; locks 7,585; active cron 136 (above the 134 asked; no job paused, decision needed); canonical AER 26,995, exact intakes 4,896, scholarships 1,074, provider descriptions 2,216.

**S2-Build, 23 Nov 2026 08:40 AEDT: s978 live (admin #791, then Pilot #1483 `b5dea68e`); migration `20261123010000` applied by Deploy on merge; s979 (Pilot #1484, migration `20261123020000`, data only) recorded before merge.** Live read-back 08:25-08:31: head `20261123010000`; both function edits present; five job schedules moved as planned; 106 stale AI course entry reads superseded and reopened to aer-det-v1.3 ($0); Layer 4 pending 1,484 (was 1,580). The 08:27 aer-reconcile run left **0 open AER P0 findings**, and Health check `aer:p0` resolved. The one critical check left is `consumer_snapshot:failing` (search_master_page2, the frozen Zoho v2 search; IR-012 keeps v2 frozen). The listing claim took 2.8 s at :28 (10.4 s under load before), with 0 HTTP 5xx since deploy. Job scholarship-listing, and coverage-read and coverage-read-2 (at 08:29), were switched off outside S2-Build, so active cron is now **134** (IR-016) and IQ-00555 and IQ-00029 have no fresh run to verify and stay open. s979 closes IQ-00367 and IQ-00239 (0 classify failures in 24 h). G3 75/48, no drift; locks 7,585; canonical AER 26,995 (unchanged: no new admission at $0); $0 AI and Firecrawl by S2-Build.

**S2-Build, 23 Nov 2026 09:10 AEDT: s979 live (Pilot #1484 `584754cd`; IQ-00367 and IQ-00239 closed, read back 08:54); s980 (Pilot #1486, no migration) and s981 (Pilot #1487, migration `20261123030000`) recorded before merge.** s980 (Platform Admin 08:47: stop failed dry-run notices; make migration pre-flight permanent). No push or pull-request run had failed. The four failed `Database migration dry run (rolled back)` runs were hand-started rehearsals and read-back probes: three probe typos and one real catch (run 45068758936, the s978 post-check timeout, fixed before its PR). The workflow now has two jobs. `dry-run` is the gate: pull requests to `main` that add a migration and carry `live-dry-run`, with no push trigger. It runs `scripts/ci/migration-preflight.mjs` against main and the live head before the dry run and fails hard. `rehearsal` is for hand-started runs: it reports failures as warnings and cannot satisfy the gate. A probe error prints `PROBE-ERROR` instead of failing. `.githooks/pre-push` runs the pre-flight locally. Standing rule "Migration Pre-flight Before Any Push (s980)" is in CLAUDE.md and AGENTS.md in both repositories. Verified live before merge: gate self-test PR #1485 green (pre-flight against live head 20261123020000, closed unmerged); rehearsal of an applied file reported a pre-flight failure as a warning, run green; probe typo printed PROBE-ERROR, run green; the s980 PR started no dry run. s981 (IQ-00555): after s978 the listing claim still timed out twice under load (21:37 and 21:52 UTC). `security.fc_sch_held_v1` now checks the cap before the eligibility rule (same rule and answers; parity checked in the migration), with a covering index. Rehearsed: hold check for 31 providers 58 ms (was about 1.6 s quiet), claim 1.7 s. Under load at 08:46 (22 jobs running) the Courses NSW-by-fee read took 5.3 s, text search 5.1 s and the Zoho v2 probe 4.8 s, so REQ-105 stays Partly delivered under load. Health: only `consumer_snapshot:failing` is left (frozen Zoho v2, IR-012). Branches `s2-build-reads` and `s2-build-am-reads` could not be deleted from this session (proxy refuses ref deletes); the `…-probe` branch is swept by Auto-merge. Live 08:54: head `20261123020000`; G3 75/48; locks 7,585; active cron 135; Layer 4 pending 1,483.

**S2-Build, 23 Nov 2026 10:00 AEDT: s980 live (Pilot #1486; dry-run gate and rehearsal job in use: the s982 rehearsal ran its pre-flight against live head 20261123030000) and s981 live (Pilot #1487, migration `20261123030000` applied; hold check 0.8 s for 34 providers at :52); s982 (Pilot #1488, migration `20261123040000`) recorded before merge.** After s981 the listing claim still took 5.5-7.6 s. EXPLAIN ANALYZE showed the planner running the host check on all 348 due pages before the provider filter. s982 puts the passing providers' pages in their own materialised step first: the claim takes 537 ms rehearsed at 09:54, against 7.6 s at 09:52. The last coverage-sweep 5xx was at 22:37 UTC (before s981); 4 since s978 in all. **Health has no critical check open at 09:51** (`consumer_snapshot:failing` resolved after the job stagger). Live 09:51: G3 75/48, no drift; locks 7,585; active cron 135; Layer 4 pending 1,483; AER 26,996, exact intakes 4,896, scholarships 1,074, provider descriptions 2,216.

**S2-RM-Design, 23 Nov 2026 11:25 AEDT (Platform Admin brief 11:11 AEDT): frozen design and governance contracts recorded; documents only.** `docs/Roadmap/2026-01/DESTINATION-DATA-DESIGN.md` v1.11, section "Frozen design and governance contracts": (A) AER admission: the brief's precedence mapped onto the unchanged resolver, a step-5 reason (`source_blocked`, `domestic_only`, `pathway_only`, `not_published_by_provider`) as a new v3 field beside `resolution.note` (the course `empty_reason_code` list is not widened), table rules N1 to N9 with CDU as the fixture, test and grade mappings, and the partial-admission rule that keeps `aer:p0` at 0; (B) scholarship publishability P1 to P10 with the Melbourne-date round state on the live values `open`, `closed`, `opening_soon`, `check_provider`; (C) Layer 4 close-by-rule predicates and five sign-off batches (82 primary-campus ties, 160 postcodes, 69 campuses, 5 English readings, 701 CRICOS departures); (D) QTAC and TISC: plain reads on 23 Nov found no official international route on either centre's own pages, so no state rule is written and the national rules cover QLD and WA; RM1C and RM1I publish checklists; JSA attribution; a QILT gate setting; RM1G teaching-language and NZ and CA study-load rules; (E) API v3 freeze audit, 13 items, all additive (ARWU and `primary_basis` values are missing from dictionary issue 1); (F) NZQCF, NZSCED and CIP native codes, one level mapping, and the campus-link reason contract; (G) UK, Ireland and USA adapter contracts and an AI Auto-Map ceiling of US$14.75; (H) one Platform Admin checklist, H-01 to H-12. **Nothing was built, deployed, approved or published; no live read was made (figures are the latest recorded ones); no Pilot file changed.** New requests IR-017 to IR-020. Build works from the section's order table under specs `s1000` to `s1008`. Open for the Platform Admin: sign H-01 to H-12.

**S2-Build, 23 Nov 2026 10:10 AEDT: s982 live (Pilot #1488, migration `20261123040000` applied by Deploy on merge); parked.** Listing claim 557 ms live at 10:08 (7.6 s at 09:52 before s982; 10.4 s under load before s978). No coverage-sweep 5xx since 22:37 UTC (before s981). Health has no critical check. IQ-00555 and IQ-00029 stay open until a day of clean listing runs. Live 10:08: head `20261123040000`; G3 75/48, no drift; locks 7,585; active cron 134. Open for the Platform Admin: non-AER Layer 4 rule-group settlement needs an approve or reject choice per group (not run); 606 deterministic AER reads stay for a person, one by one; under-load Courses reads (5.1-5.3 s at 08:46 with 22 jobs running) keep REQ-105 Partly delivered; branches `s2-build-reads` and `s2-build-am-reads` need deleting by someone with write access.

**S2-RM-Design, 23 Nov 2026 12:19 AEDT (Platform Admin review of admin #797, 12:10): design v1.12, targeted reconciliation; documents only.** The contracts in `docs/Roadmap/2026-01/DESTINATION-DATA-DESIGN.md` are the **implementation baseline**, not production-verified. Seven corrections, checked against the live system by three rolled-back probes (Pilot `db-migration-dry-run` rehearsals 45093300850, 45093450408, 45093457903; head `20261123060000`): (1) no NZ or CA `register_rule` study load (NZ 4,172 and CA 2,362 courses have none; none register-sourced); (2) no course-campus link without course evidence; the 257 s818 links of 20 Nov (NZ 177, CA 80) stay as the accepted decision, withdrawal optional (H-09); (3) primary-campus tie-breaks and the below-90% postcode batch withdrawn (95 providers without a primary campus stay unresolved); (4) P8: provider-wide scholarships pass with a stated scope (0 of 1,140 unpublished are held by the course-link checks); (5) TISC recorded as unreachable, not as absence of guidance; IR-007 open for TISC; (6) QILT is served live in v3 (3,164 rows, 118 providers), so any gate needs approval and a developer notice (H-12); (7) `[D]` names corrected (`status`, `pipeline.aer_machine_admissions`, `catalogue.provider_entry_matrix`). Approvals reconciled row by row: decisions left are H-01 and H-02 (publish) and the optional H-03, H-06, H-08, H-09 and H-12; IR-017 and IR-019 closed. Build order handed to S2-Build: `s1001`, `s1000`, `s1002`, `s1007`, then `s1004`–`s1006` and `s1008`; each completes only with the production acceptance record (design section I). No Pilot or live change; the probe branch was deleted by the Auto-merge workflow.

**S2-Build, 23 Nov 2026 12:05 AEDT (Platform Admin batch 11:10, "Data Admissions unblock, AER and scholarship coverage"): s983 (Pilot #1489, migration `20261123050000`) and s984 (Pilot #1490, migration `20261123060000`) recorded before merge.** Measured first (rolled-back read-backs 11:11-11:55; head `20261123040000`):
- **AER, 615 deterministic course reads in Layer 4:** 284 have every row at confidence 0.70, and the samples are genuinely wrong ("Units 3 and 4" read as a score of 4), so they stay held. 347 are held whole by the completeness gate, which flags a printed "other requirement" the reader skipped; 933 of their rows pass every machine row rule, and none of those courses had an active entry row.
- **Scholarships:** of the unpublished active records, 193 are held only by "no stated award value". 13 of them state the value in their stored note. The rest of the 48 international candidates are held by a person's hand check (31) or are citizens-only (14); those holds stand.
- **s983:** `security.aer_partial_admit_v1` gains rule `aer-course-partial-v1`, row-level partial admission for course reads stopped only by the gate. It applies the same policy as s914, with no lock, no overwrite and every row rule kept; the item stays in Layer 4 for the rest. `security.aer_current_findings_v1` counts these rows as admitted. Rehearsed over two ticks: **933 rows on 347 courses, active AER 26,996 → 27,929**, 0 false P0.
- **s984:** the hourly `scholarship_auto_publish_v1` reads the award value from the stored note of a text-only record before its publishability check: tuition percentage, tiers taken as the upper figure marked "up to" (REQ-64), and explicit amounts in the provider country's currency. Rehearsed over one tick: 16 values read, **12 now publish**.
- **Not changed:** the 0.70-confidence reads and the hand-checked or citizens-only scholarships (a person's holds and genuine rules); FID intake readings (months, no dates); Firecrawl fetches ($0 rule).

Live 11:11: G3 75/48; locks 7,585; active cron 134; Layer 4 pending 1,483.

**S2-Build, 23 Nov 2026 12:40 AEDT: s983 and s984 live (Pilot #1489 and #1490; migrations `20261123050000` and `20261123060000` applied by Deploy on merge); parked.** Read back live at 12:31:
- **AER:** active course entry rows rose from **26,996 to 27,929** (+933). All are from rule `aer-course-partial-v1`, on 347 courses, with 0 open P0 findings.
- **Scholarships:** the 12:29 publishing tick read values from 16 stored notes and **published 12**, so published is now **1,078**. Before the change the count was 1,066, because 8 scholarships whose closing date had passed (Melbourne date) were withdrawn automatically at 11:29 (REQ-72).
- **Unchanged at $0:** exact intakes 4,896 (FID readings carry months, not dates) and provider descriptions 2,216 (identity and source policy holds).
- **Health:** one critical check is open, `alerts:not_collected`. Five platform alerts have waited since 08:30 because the alert destination (the "Work queue alerts" scheduled task, not owned by this account) is not collecting them. It is unrelated to these releases and needs its owner to restart it.
- **Coverage-sweep:** no 5xx since 22:37 UTC. The one 5xx in the last hour came from the Boost bulk-ingest worker, a different lane.
- **Guardrails:** G3 75/48, no drift; locks 7,585; active cron 136 (coverage-read and coverage-read-2 switched back on outside S2-Build; cap 140); Layer 4 pending 1,483 (the 347 course items stay for their held rows); $0 Firecrawl and AI by S2-Build.
- **Left for a person:** 284 deterministic course reads at confidence 0.70 (unreliable reads; a better reader is AER v2 work); 31 hand-checked and 14 citizens-only scholarships; the CDU two-column pathway layout (REQ-99) needs a new layout reader, which Decision 276 sends to AER v2.

**S2-Build, 23 Nov 2026 13:10 AEDT (Platform Admin 13:00: parallel data-admission lane registration): ownership recorded in `docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md` section 3a; documents only.**
- **Single-writer domains:** S2-CF (official course URL, course description), S2-INT (exact intake dates, application deadlines), S2-GEO (campus locality, city statistics; read-only until the Platform Admin confirms `destination.*` passes from parked Lane 2), the AER/ELR owner (English requirements; the Platform Admin names the next writing chat), AER (`s1000` preserved with S2-RM-Design, Pilot #1491), S2-Build (scholarships, `s1001`) and S3 (spend gate, Firecrawl containment, Layer 4 hygiene).
- **Integration owner:** S2-Build, for dispatchers and schedules, `course_coverage_build_v1`, health and consumer checks, v3 serving and the developer hold, migration numbering at merge, versions, spec claims and shared registers.
- **Specs:** claimed centrally in the plan; next free `s985`; `s1003` unassigned. No migration timestamp or version is held in advance.
- **Checked live 13:05:** every scheduled job is mapped to one owner; the only open pull request is #1491.
- **Duplicate avoided:** S2-Build had measured the same AER resolver gap 12:47-12:58 and stopped before writing any file, because `s1000` covers it.

**S2-Build, 23 Nov 2026 13:20 AEDT: Platform Admin ownership decisions of 13:13 recorded in plan section 3a; documents only.**
- **City statistics:** `destination.*` passes from parked Lane 2 to S2-GEO. S2-GEO stays read-only until it reports its discovery findings and the Platform Admin unlocks writes.
- **English requirements** (`enrich:english`): stays with S1-ELR, or a dedicated S2-ELR session when one opens, and is parked. None of the five active lanes writes ELR code.
- **Rest of the 12:47 AER brief:** the CDU two-column layout, the 284 reads at confidence 0.70, the high-yield universities and ingress hash de-duplication go to S2-RM-Design as Priority 2, strictly after Pilot #1491 (`s1000`) merges on green.
- **Next:** S2-Build starts `s1001` (scholarship coverage for Charles Darwin, Lincoln and Torrens, plus the guardrail against scholarship extraction answers being cut off).

**S2-Build, 23 Nov 2026 14:00 AEDT (Platform Admin 13:13: s1001 scholarship coverage for Charles Darwin, Lincoln and Torrens, plus the M3 extraction cut-off guardrail): s985 (Pilot #1492, migration `20261123110000`) recorded before merge.** Measured first (rolled-back read-backs 13:25-13:50):
- **Cut-offs:** in 48 hours 68 of 430 scholarship extraction calls (15.8%) stopped at the 4,500-token limit. All were candidate pages listing many awards (school pages); successful answers are 1,518 tokens at p90. A cut answer went to the next model as the same whole-page request and cut again (21 items). s985 sends it as the existing two-part read (`sectioned-v1`). The limit is not raised, because that would make runaway answers dearer, not complete.
- **Torrens:** its 3 international pages were refused as "not a university provider" because its joined trading names include "Language Centre". s985 switches on the IQ-00215 legal-name test (shipped off on 4 Nov; it brings only Torrens into scope) and re-admits the 3 candidates through the canonical admission function. Rehearsed: Family scholarship (35%) and Motivational scholarship (25%) pass every check and publish on the next hourly tick.
- **Charles Darwin and Lincoln:** refused by their own pages (domestic only, international not stated, not a scholarship page); no refusal came from a cut answer. Their international awards sit on listing pages that need the listing reader (job `scholarship-listing` has been off since 08:29), which is the discovery gap for slice 2.
- **Not built:** a nationality rule. The readings mix code formats (AUS against the host code AU), so domestic awards would publish.
- **Spec claim:** `s985` taken (central table); `s1001` stays for the P1-P10 reconciliation fixture.

**S2-Build, 23 Nov 2026 14:45 AEDT: s985 live (Pilot #1492 merged 13:58; admin #804).** Live read-backs 14:05 to 14:40:
- **Deployed:** migration head `20261123110000`. The legal-name switch is on. `svc_scholarship_ai_record` now sends a cut answer to the next model as the two-part read (`sectioned-v1`).
- **Torrens University Australia:** 3 candidates admitted. The 14:29 auto-publish tick published **Family scholarship** and **Motivational scholarship**, so Torrens went from 0 to 2 published. Published scholarships overall went from 1,078 to 1,080.
- **Cut-off guardrail not yet seen live:** no extraction has run since 03:21 AEDT. All 39 queued items are `admit` items with no stored page copy. Stored-first is on and the scholarship Firecrawl lane is on budget hold ("no room left in today's Firecrawl share for scholarships"; $0 Firecrawl, S3 containment), so the picker takes nothing. The fire job still calls the worker about 255 times an hour, and each call returns 0 items after 16 to 32 seconds, because its "due" count includes items the picker cannot take. Both the guardrail check and that wasted-call fix are S2-Build scholarship work.
- **Guards:** locks 7,585; active cron 133; $0 Firecrawl; no new AI use.
- **Charles Darwin and Lincoln:** unchanged at 0 published. Their international awards are on listing pages; slice 2 is a $0 listing read.

**S2-Build, 23 Nov 2026 16:20 AEDT (Platform Admin 15:39, 15:40 and 15:54): s989 (Pilot #1496, migration `20261123160000`) recorded before merge; TEST-REGISTER regenerated; AER University Reader Status register handed to S1-Build.**
- **s989 empty-call fix:** `security.scholarship_ai_fire_v1` counted every queued item as due, but the picker takes only items whose provider is not hidden and that either the Firecrawl lane may fetch or that have a stored copy. While the scholarship Firecrawl lane was on budget hold, the 39 queued admit items (none with a stored copy) produced about 255 worker calls an hour, each returning 0 items after 16 to 32 seconds. The fire job now counts only items the picker can take, bounded by what the send loop uses (worst case 182 ms). Rehearsed, rolled back: 1 call a minute instead of about 4 empty ones, now the existing idle fill from stored official pages (3 detail items; stored copies only, $0 Firecrawl, scholarship AI $0.10 today).
- **TEST-REGISTER:** regenerated with `node scripts/test-register.mjs` (Pilot main plus s989). It adds `s1000` (S2-RM-Design), `s986` and `s987` (S2-INT) and `s989` (958 specs, 4,389 tests), and replaces the hand-added rows of `s974` to `s985` with the generator's own text. A local stub stood in for the missing `lucide-react` package so that the 4 UI specs importing it could be listed; nothing about the stub is committed.
- **Hand-off (Platform Admin 15:54):** the AER University Reader Status register (`docs/monitoring/AER_University_Reader_Status.csv`, the Drive sheet `Monitoring / AER_University_Reader_Status` and its daily sync) is owned by `S1-Build`. S2-Build stopped work on it (read-only discovery only; nothing written) and records the transfer in plan section 3a.
- **Next (S2-Build):** merge s989; slice 2, the $0 direct read of the Charles Darwin and Lincoln listing pages, with live verification of the two-part cut-off read.

**S2-Build, 23 Nov 2026 18:30 AEDT (Platform Admin 15:39, 17:45 and 17:49): s989 live; s992 (Pilot #1500, migration `20261123190000`, worker v1.0.35) recorded before merge; TEST-REGISTER regenerated.**
- **s989 live (Pilot #1496, merged 16:35):** scholarship worker calls fell from 65 to 2 a quarter-hour; extraction restarted (4 in the first 30 minutes).
- **Why Charles Darwin and Lincoln were at 0 (measured):** Charles Darwin's finder is an APEX app that lists nothing without a browser session. Its international awards are on official pages (`/international/how-apply/scholarships`, `/international/scholarships`) that were never listing sources, and its Vice-Chancellor's High Achievers record is held for want of a stated value. Lincoln holds only the closed CSC award; its international page (listing source #10) prints the Flagship and master's awards in sections, but its next read was 15 Dec. Listing pages were read through the scraper first, S3 s976 holds Firecrawl at a zero daily total, and while the lane was held the picker took only pages with a stored copy (39 admit items had waited since 03:21).
- **s992:** (1) Listing pages are read directly first; the direct copy is used only when it gives items, and otherwise the scraper is tried as before (refused at the zero total). (2) `lanes.stored_first_on` 1 to 0 (used only by the three scholarship lanes). Copy-less pages are read directly; a page that cannot be read directly waits 30 minutes. The migration requires the zero total, so the change is $0. (3) The two Charles Darwin pages are registered as listing sources and, with Lincoln #10, read first (367 sources are due). Rehearsed: the picker takes 12 items (was 0); the next listing call takes those three pages.
- **Firecrawl window (Platform Admin 17:49):** not opened. s976's zero total refuses on-demand spend too, so a window needs `firecrawl.daily_budget_total` raised. That is S3's setting and a Platform Admin decision.
- **TEST-REGISTER** regenerated (961 specs, 4,400 tests): s985 to s989, s992 and s1000; s990 joins when Pilot #1498 merges.
- **Queue:** Charles Darwin and Lincoln stay `CLAIMED:S2-Build` (s992) until the live read-back after deploy.

**S2-Build, 23 Nov 2026 19:35 AEDT: s992 live (Pilot #1500, merged 19:13, deployed 19:15; migration renumbered to `20261123200000` after S2-INT s994 took `20261123190000`); parked.**
- **Live read-back 19:25:** `lanes.stored_first_on` is 0. Worker v1.0.35 read both new Charles Darwin listing sources directly ($0, 2 items each). The only linked award is Australia Awards, already held; the Global Merit and International College awards are printed in sections with no per-award link. Lincoln #10's direct copy gave no items, fell back to the scraper and was refused (`waiting_scraper`); an earlier scraper read found only 2 items, so Firecrawl would not fix it. The next S2-Build step is a heading-based award splitter that feeds each section to the two-part read.
- **Cut-off escalation live:** 3 cut answers since 14:30 and 1 next-model item queued as `sectioned-v1`.
- **Stuck items:** the 39 admit items were tried directly, did not open, and wait 30 minutes ($0).
- **Published:** 1,081 (1,078 this morning; Torrens +2). G3 75/48 with no drift; locks 7,585; active cron 136; scholarship AI $0.01 in 12 hours; Firecrawl $0.
- **Firecrawl window (Charles Darwin and Lincoln):** not opened. S3 s976's zero total refuses on-demand spend, and the blocker is the page layout, not fetching.
- **Queue:** both rows stay `CLAIMED:S2-Build` (s992) with notes, because the section splitter continues them.
- **Docs:** design doc section 10 mirrors Drive blueprint Section 6 (Platform Admin 18:48). TEST-REGISTER regenerated from Pilot main (965 specs, 4,419 tests; adds s990 and s994).

- **24 Nov 2026 15:55 AEDT, S1-AER-Claude (s1042):** ACU official by-country PDF registered (`entry_matrix_sources` 224bc22d), fetched direct and archived, run c7e1586e `held_unparsed` (no ruled table, no aligned grid). UOW, RMIT, Monash, Newcastle, Macquarie, QUT, Murdoch, La Trobe, SCU, JCU and UniSC recorded HELD with reasons in the queue. Adelaide alias already delivered by s1038. AI $0, Firecrawl 0 credits. No Pilot change.

- **24 Nov 2026 16:30 AEDT, S1-AER-Claude (s1045):** entry_matrices route enabled with a provisional lean-model cascade (Mistral Small 3.2, Qwen3 30B, GPT-4.1 mini on escalation), recorded as Platform Admin decisions, not benchmark passes (Qwen 2/50 on record). ACU and UOW claimed for re-queue after the Pilot merge. RMIT ladder reader and 45-provider wave are separate slices.

- **24 Nov 2026 17:00 AEDT, S1-AER-Claude (s1045 live, Pilot #1549, Admin #920):** entry_matrices route live with the provisional cascade (route resolves to Mistral Small 3.2). ACU re-queued and held again: the worker never sends a PDF to a model, so it needs a Tier 1 layout reader. UOW not re-queued (already read 12 Nov, same hash). RMIT ladder reader and the 45-provider wave not done in this session.

- 24 Nov 2026 19:45 AEDT, S1-AER-Claude (s1071 live: Pilot #1565, #1568, #1569; Admin #948): ACU unruled-PDF column reader `pdf-columns-v1` (no model, $0) runs before the unproven-PDF hold and drops cells with no printed number as `no_minimum_published`. Live result: ACU run c7e1586e read 454 rows from the 23-page stored PDF (350 with a printed minimum, 114 countries); ACU `catalogue.provider_entry_matrix` went from 0 to 377 active rows (providers with an active matrix 60 to 61; rows 6,882 to 7,259), and a second `entry_matrix_change` item (370 rows) is pending machine admission. In-code comment labels `s1072`/`s1073` in the reader hook are change labels under s1071, not spec numbers (those numbers belong to other lanes). Live checks: active crons 136 (limit 140); no G3, lock or shared admission function touched. Resume point: (1) confirm the pending ACU `entry_matrix_change` item is admitted by `aer_matrix_machine_admit_v1` and read ACU back through the consumer API; (2) UOW run 0ff79fe4 dropped 27 band-ladder rows (TH/TW `band_not_in_quote`; BR/LK/SA/SE/KR `quote_not_on_page`) from the 28 Oct model read; the stored page (source c9a5c1d5) has thead/th tables that the s1029 HTML reader should read at $0, so test the reader on the stored HTML offline against the 222 admitted rows before any re-read, because `admin_entry_matrix_reread` supersedes older rows; (3) RMIT country-band ladder (merged qualification cells, Australian-standard bands, ambiguity to Layer 4, no cross-country mapping); (4) the remaining AU sourced providers in batches of 15 (QUT, La Trobe, Murdoch, SCU, JCU, UniSC, Monash, Newcastle first). Spend: no Firecrawl, no model call, $0 for ACU. S1-Build: please regenerate TEST-REGISTER.md after Pilot main carries the s1071 spec.
- 24 Nov 2026 20:25 AEDT, S1-AER-Claude (450-wave mandate 19:40, checkpoint 1): live AU baseline 1,543 active providers; 43 with active matrix rows (6,702 rows); 99 have a registered source and no active rows, 1,401 have no source (discovery is an S1-Build hand-off), so the cohort is 99, not 450 (no cohort manufactured). Of the 99: 74 were read and their pages hold no table with an Australian-standard column (parked: nothing to extract), 15 hold proposed rows declined by machine admission (D-R3 `gate_incomplete`: one to four dropped published rows make the whole read incomplete; UWA `all_rows_held` level_unmapped 194 and RMIT UP `host_shared` belong to S2-AER and are not touched). Batch 1 (13 AU providers with gate_incomplete and no active rows: ALG EDU English, APSI, CIT, CDU, Curtin, Edvantage, Elite, Gateway, Griffith, Innoverse, SIHE, TAFE SA, AIM) re-read from stored evidence through `admin_entry_matrix_reread` (378 proposed rows and 13 first-run items superseded; no active row touched). The deterministic HTML reader did not prove these pages, so they fell to the Mistral Small route, which is timing out (TimeoutError, time budget); runs are queued with the platform's own retry. Griffith completed with 1 row. ACU retains 377 active rows; its pending 370-row change is recorded for controlled review and not counted. No new active rows from batch 1 yet. Spend: no Firecrawl; model spend small and unmeasured here (read it from the AI usage view). Resume point: (1) read the 13 batch-1 run outcomes and the machine admission result; if they still decline with one dropped row, write the common fix as a recovery of dropped rows by verbatim cell quote (no S2-AER function change) or hand the D-R3 rule question to S2-AER; (2) UOW 27 dropped rows and the RMIT band ladder only if the same fix unlocks them; (3) continue the other 86 source-backed providers in batches of 15; (4) record each exception through S1-BLOCKER-QUEUE.csv's authorised writer and ask S1-Build to mirror into M3.
- 24 Nov 2026 20:45 AEDT, S1-AER-Claude (AER-FU-01/04, checkpoint 2): baseline verified 44 AU providers with active matrix rows (6,703 rows; the 44 providers hold 8,498 active courses). Batch 1 outcome: Curtin and CDU failed three times on the Mistral Small route (TimeoutError); ten further batch-1 runs (ALG EDU English, APSI, CIT, Edvantage, Elite, Gateway, Innoverse, SIHE, TAFE SA, AIM; none with active rows) were held with a recorded reason so unchanged evidence is not resubmitted to the timing-out route (AER-FU-01); Griffith admitted 1 row. They need a deterministic reader or a different authorised tier (a spending/qualification decision for the Platform Admin or S2-AER, not changed here). 74 providers without an Australian-standard table: alternative official sources checked for the three largest: Newcastle (457 active courses) shows an interactive degree and qualification selector with no static table, Bond (184) and UNE (130) print only general equivalence text and send readers to the program finder, so all three are verified source gaps on the registered page; next candidates to check: Deakin, Torrens, ECU, CQU, UniSQ, Melbourne Polytechnic, SAE, JMC, Sydney Metro College, ICMS. Transfers: to S2-AER, the D-R3 completeness rule (one to four dropped published rows decline a whole read: Curtin, CIT, SIHE, CDU, Gateway), UWA level mapping (194 rows `level_unmapped`) and RMIT UP `host_shared`; to S1-Build, official-source discovery for the 1,401 AU providers with no source and the M3 mirror of these exceptions. Spend: no Firecrawl; no new model calls after the Curtin/CDU timeouts; per-model tokens and USD are on the AI usage view, not read here. Layer 4: first-run items for the 10 held providers were superseded by the re-read and are re-created when a read completes. Resume: continue the other source-backed providers in batches of 15, choosing structure-sharing groups the deterministic readers prove; check the next alternative-source candidates above.
- 24 Nov 2026 22:10 AEDT, S1-AER-Claude (AER-FU-01/07, checkpoint 3): baseline re-read: 44 AU providers, 6,703 active rows, 1,613 proposed AU rows (not counted), active crons 136; no new active rows this pass. S1-RM-Design's new sources inspected from stored copies, no unchanged resubmission to the Mistral route: JMC Academy by-country PDF (source eb8fb8de) is a two-column country and qualification list for "All Programs" with a printed minimum on only a few rows (for example a 60% pass) and no study level, so it fails the AER-FU-07 contract (no proved level, no printed minimum) and is held as a verified source gap, not read; Newcastle international prospectus PDF (source ff90a9ca, 457 courses) cannot be exported by the worker (HTTP 546 resource limit; runs failed 3 times on time budget) and is a marketing prospectus, held until S1-Build raises the PDF size limit or a country-level source is found; ECU secondary-school-results (model timeout), Deakin course-guide PDF (model timeout) and Bond foundation program page (no reply) are held for the same model-route reason; ICMS read gave 3 `unknown_country` cells (country-alias list is S2-AER's) and Melbourne Polytechnic has no Australian-standard table. Next executable action: when the Mistral timeout remediation lands, requeue the held runs once (batch 1 list in checkpoint 2, ECU, Deakin, Bond); until then continue only providers a deterministic reader proves; Layer 4 first-run items re-create when a read completes. Spend: no Firecrawl, no model call this pass.
- 24 Nov 2026 22:40 AEDT, S1-AER-Claude (overnight mandate 22:07, AER-FU-04 handoff to S1-RM-Design for Steps 1–2): live check: QUT (294 active courses, 0 active rows) holds 23 registered sources that are all individual course pages held inactive by the matrix-routing guard, so QUT has no usable matrix source yet. Public search finds two official by-country PDFs that look usable: https://www.qut.edu.au/__data/assets/pdf_file/0016/82033/International-entry-requirements-by-country-diploma.pdf and https://www.qut.edu.au/__data/assets/pdf_file/0018/82053/International-entry-requirements-by-country-foundation.pdf (country, qualification and a printed average or grade per row; study level is named only by the file, so S1-RM-Design confirms the level label before registration, and rows such as "good grades" with no number stay unvalued). La Trobe (248 active courses, 0 sources): no country table found; its entry guidance is per course page. Murdoch and UniSC runs are queued on the Mistral route (held by AER-FU-11); SCU (153 courses, run done, 0 active rows) and JCU/Monash (1 active row each) need a reader review next. Not done: UOW bare-point scale reader and RMIT band ladder (not built), Firecrawl discovery (no direct Firecrawl tool in this lane; on-demand opening and spend run through the platform workers, none used). Counts unchanged: 44 AU providers, 6,703 active rows, crons 136.
- 24 Nov 2026 23:00 AEDT, S1-AER-Claude (Steps 3-4 funnel mandate 22:30; no Pilot PR this session): live checks. QUT diploma and foundation by-country PDFs registered by this lane and fetched (sources fd198a4d-ac37-4910-8e4e-62be983653a0, 649d017d-a168-4bc5-a656-e176c499d150); the stored copy is a Firecrawl markdown of 1,482 characters holding only India rows, not the PDF, so the column reader cannot run; the model read repeated rows and all 10 were dropped as quote_not_on_page, nothing admitted; the PDF bytes are needed (S1-Build). Stored Batch 2 snapshots inspected without re-fetching: Southern Cross, James Cook and Sunshine Coast stored pages have 0 HTML tables (accordion or list layout, no table reader applies; Sunshine Coast and Murdoch model runs timed out, AER-FU-11 s1085 is on branch s1-build-s1085-aer-timeouts, not main); Murdoch's registered page holds credit and completion conditions, not score minima; TAFE NSW is a 3-page PDF with free-text cells in a Vocational and Higher Education column pair that needs a level-mapping decision from S2-AER. Seven AER rows added to docs/monitoring/S1-BLOCKER-QUEUE.csv (SCU, JCU, USC, Murdoch, TAFE NSW, QUT, Monash). UOW and RMIT readers not built; Batch-1, ECU, Deakin, Bond not requeued (AER-FU-11 not on main). No active-row change from this lane: canonical AU matrix read at 45 providers and 6,704 active rows.
- 24 Nov 2026 23:45 AEDT, S1-AER-Claude (overnight mandate 23:15; AER-FU-11 follow-up for S1-Build, no Pilot PR): s1085 is live (worker v1.0.39, entry.matrix_slice_chars 4,000, slice concurrency 6) but the cascade cannot fall through: security.ai_route_v1('entry_matrices') returns models = [mistral-small-3.2] only with migration_state routed_single, although the route's cascade lists three and all three models are qualified (provisional) in pipeline.ai_route_qualifications; in the 4 hours to 23:40 the worker v1.0.39 made 8 answered and 52 failed (empty) Mistral calls and 0 calls to Qwen3 30B or GPT-4.1 mini. This lane requeued 17 held runs once (ALG EDU English, APSI, CIT, Edvantage, Elite, Gateway, Innoverse, SIHE, TAFE SA, AIM, CDU, Curtin, Murdoch, UniSC, TAFE International WA, Southern Cross, James Cook; 2 proposed rows and 1 pending item superseded, no active row replaced); s1085 had requeued Bond, Deakin and ECU. Results so far: AIM done with 4 proposed rows; CDU, Curtin and TAFE SA failed again after 3 attempts on v1.0.39 (model time-out); the rest queued or leased; not resubmitted. Ask S1-Build: make the route resolver return the whole qualified cascade, then requeue CDU, Curtin and TAFE SA once. James Cook's public page names a country table inside an accordion that its stored 317,035-character copy does not hold as a table (0 tables), so a table reader cannot read it; Southern Cross and UniSC stored pages also have 0 tables. UOW (212 active rows) lacks only the South Korea and Taiwan matrices (27 dropped rows): a country-limited reader needs S2-AER's partial-admission design; RMIT not inspected. entry_matrices spend 24 Nov 15:40 to 23:40: 193 calls, USD 0.0438 on the route; no Firecrawl by this lane. Canonical AU matrix 45 providers, 6,704 active rows, 1,617 proposed (not counted), 38,021 course_entry_requirements rows, 136 active crons.
- 24 Nov 2026 23:58 AEDT, S1-AER-Claude (23:24 mandate; docs-only, no Pilot PR, no runtime change; follows Admin #1015): the 105-provider sourced-no-active cohort was read from stored evidence without Mistral. 66 providers read done with no table holding an Australian standard column; their stored pages (full size) were re-inspected: 41 have no tables and 25 only English-test, fee or course tables, so no country reader applies. 61 not already queued were added to docs/monitoring/S1-BLOCKER-QUEUE.csv as HELD:NO_SOURCE for S1-RM-Design (6 already had a row). RMIT University has 380 active rows; its 7 unread pages are three non-country pages (foundation equivalencies, GAC, IB), Nigeria (column left out), Norway (bare numbers with no printed scale, an existing source hold; UOW's CSAT matrix has the same shape and needs a justified scale decision from S2-AER), United Kingdom (2 of 31 minimums) and Vietnam (table context). Proposed-row holds stay with S2-AER: Melbourne Polytechnic 25 and John Paul 5 (level_unmapped, level labels are country-qualification names, no study level), Amtech (no_minimum), RMIT UP (host_shared), UWA 194 (D-R3). Canonical state unchanged (45 providers / 6,704 rows); no AI spend, no Firecrawl.
- 25 Nov 2026 AEDT, S1-AER-Claude (Admin #1028; Pilot s1105): CQUniversity (106 active courses) country table is a PDF served without a .pdf address, so the worker classified it not_html; a `#.pdf` source was registered and its pages stored. New $0 AER v2 proven-structure reader in `entry-pdf-columns.ts` (header Country | Qualification | Diploma | Undergraduate; country carried over its qualification rows; fails closed on any item off a column; UK awards SQA and BTEC printed under China are left out and listed, not placed by guesswork) and `entry-cells.ts` now reads "per cent" as a percentage. Fixture from the stored export, spec s1105 plus 102 related entry-reader specs pass locally. Pilot PR follows this Admin PR; after merge the CQU source is re-read, then rows, machine admission, canonical rows and course coverage are read back. Nothing admitted yet; canonical AU not claimed. Spend US$0 (Firecrawl 0). Proper fix for S1-Build: divert to the PDF path when an HTML read returns application/pdf or %PDF. Report to S1-Build: OpenRouter weekly key limit hit two runs earlier.
- 25 Nov 2026 AEDT, S1-AER-Claude (Admin #1028; Pilot s1106): CQU requeue after s1105 (merge 9647f1a3, deployed 15:31 UTC) was held again (held_unparsed, 0 rows, US$0). Cause found from a fresh stored-PDF export: the table runs over five pages with 14 or more of about 76 qualifications blank at one level, so the shared cell reader's 90 per cent every-level gate rejected the grid. s1106: a table proven by its printed Country header needs 50 per cent of rows with every level (other readers keep 90); spec s1105 gains the blank-cell case (fails without the change). Fixture now holds the real page 1 (introduction, global table and the first rows). Pilot PR follows this Admin PR; then the CQU source is re-read once and rows, machine admission, canonical rows and course coverage are read back. Nothing admitted yet.

**S2-Build, 25 Nov 2026 18:30 AEDT (Platform Admin 17:13, Portal Release 1 search activation): s1153 (Pilot #1616, migration `20261127020000`, edge function `portal-search-embed`) recorded before merge.** `public.portal_course_search_v1(p_args)` and `catalogue.portal_course_search_v1` are built to the as-built contract in the portal design doc. Stage 1 reads the words into filters from the live tables: country, state, campus city (with ABS urban-area postcodes so suburbs count), study level and budget. Stage 2 ranks with the existing `search.course_candidates_v1`. Fewer than 3 exact matches bring near misses and relaxations: third-cheapest fee + 5%, rounded up to A$1,000, within +30%. Vectors (`openai/text-embedding-3-small` via OpenRouter, data collection denied) live under a new profile `portal-default`, because the frozen `api.zoho_course_candidates_v1` uses the same ranker; Zoho and website results cannot change. The backfill runs on a new registry lane of the existing dispatcher (no cron job) in steps of 1,500; one statement for all 34,362 jobs timed out in rehearsal. A trigger re-queues a course when its semantic text changes. 1,690 active courses with no search document were sent to the existing refresh. The spec number moved to s1153 because S1-Build took s1152 and `20261127010000` first. Rehearsed on live data, rolled back: nursing under A$40,000 in Melbourne returns ACU Fitzroy and IHM North Melbourne first; data science masters in Sydney or Brisbane returns QUT, CDU, Sydney, UTS and Western Sydney. G3 75/48, 7,585 locks and active cron are unchanged (post-checks).

**S2-Build, 28 Nov 2026 14:23 AEDT: QUT on-demand request `272c1e34` closed out (s1332). Instruction PC-20261128-0931-S2-Build; read back rolled back at 14:21.**

- **Request:** 150 of 150 units used. It stopped covering spend at its cap (about 12:15) and its window ended at 14:14. `security.on_demand_request_for_v2` returns null for QUT, so the per-university cap applies again. No close call was available or needed.
- **QUT since 08:13:**
  - Candidates: 119 read, of which 12 admitted, 102 rejected, 2 duplicates of held awards, 3 waiting for AI admission.
  - Listing 1429: 68 items and 199 members. The first page after the cap was refused at 12:52; next try 29 Nov 12:52.
- **Canonical admissions since 08:13 (all providers):**
  - 16 new active records: QUT 12, RMIT 2, `22657140` 2.
  - 7 published, and all 7 are returned by the consumer API `public.website_v2_scholarship`.
  - 9 unpublished, held by the existing publication checks.
  - Corrections: 0.
- **UQ College:**
  - Listing 2412 was read once (08:22) and is next read 4 Dec.
  - Its 15 award candidates were read under worker v1.0.62:
    - the 14 false fee-table labels were rejected `section_missing`;
    - the Integrated English Scholarship was rejected, refused by the provider-type hold.
  - Candidate 22521 is unchanged (read, rejected `no_named_title`).
- **Costs:** Firecrawl 150 units (monthly plan, US$0 marginal); AI only through the existing admission queue; no containers.
- **Now:** the readable candidate pool is used up, so the remaining cap-blocked pages wait for one of the decisions in the S2-Build Drive document (cap headroom, container extraction of stored copies, or the recorded retry change). No PR or data change is made for routine work (PC-20261128-NO-ROUTINE-DATA-PR).

**S2-Build, 28 Nov 2026 11:57 AEDT: s1341 live (Pilot #1750, merged 10:13; picker md5 `f9cf2487`). Productive selector cycles verified. Instructions: PC-20261128-0931-S2-Build, addenda 1000 and 1018.**

- **Cycles:** ten `scholarship_discover` calls from 10:20 to 11:50, each 200 with 30 leased. From 10:40 every call read 29 and left 1 `waiting_scraper`; before s1341, 29 or 30 of every 30 were `waiting_scraper`.
- **Reads since 10:13:**

  | Provider | Read | Admitted | Rejected | Waiting for AI admission |
  |---|---|---|---|---|
  | RMIT | 158 | 2 | 95 | 61 |
  | QUT | 107 | 4 | 64 | 39 |
  | UQ College | 16 | 0 | 16 | 0 |

  - UQ College: the 14 false fee-table labels were rejected `section_missing` through the existing lifecycle after #1742. 1 was refused by the protected provider-type hold, and 1 was rejected as domestic only. Candidate 22521 is unchanged.
  - `864f2e01` (8 pages) and `1719c3ba` (1 page) came back `scrape_failed`; not yet traced.
- **Canonical admissions: 7 new active records** (candidates admitted from 10:43 to 11:46 AEDT):
  - 3 published, and each is returned by the consumer API `public.website_v2_scholarship(stable_key)`:
    - QUT `e2011942` "From virtual sites to real opportunities: using VR to inspire young women in construction";
    - `22657140` `7ce3be4d` "SQA Undergraduate Research Scholarship";
    - RMIT `ee91ea66` "PhD Scholarship in Generative AI for Intelligent Process Safety Management".
  - 4 unpublished, held by the existing publication checks: QUT `f5e96298`, `12c3d59b` and `d836f9bb`; RMIT `96ea2e03`.
  - Corrections: 0.
- **QUT:**
  - On-demand request `272c1e34` has used 137 of its 150 units; it stops at its cap or at 14:14.
  - Listing 1429: 68 items, partial; it continues hourly from its saved place (`next_url` page 19).
- **Costs:** Firecrawl 137 units (monthly plan, US$0 marginal). AI: the existing admission queue's own reads. No Cloudflare container run by S2-Build.
- **Register:** canonical register refresh is S1-Build's (no refresh by S2-Build). `retry.scholarship_waiting_scraper_hours` stays 1; no approval was requested.

**S2-Build, 28 Nov 2026 10:00 AEDT: s1333 (splitter) live (Pilot #1742, merged 09:01, worker v1.0.62); s1341 recorded before merge (Pilot branch `s2-s1341-candidate-window-free-first`, migration `20261201030000`). Instruction PC-20261128-0931-S2-Build.**

- **Number collision:** S1-Build also used `s1333`, for the Batch 07 scholarship value corrections (migration `20261201014000`). Both rows stay in the plan. This lane's next change takes `s1341`.
- **The 29 of 30 capped leases, traced live (rolled-back reads, 09:55 to 10:00 AEDT):**
  - 1,959 candidate pages are due.
  - Cap-blocked: 1,742 pages at 23 providers (AU 687, CA 1,055). Their paid read is refused by `security.fc_sch_held_v1`: 20 providers by the per-university cap, 3 by the spend rule.
  - Readable either way: 217 pages at 5 providers (RMIT 191, UQ College 16, three others 10).
  - In the last two hours, 0 candidates were read directly and 8 through Firecrawl (6 QUT, on demand).
  - Cause: the window takes each country's oldest pages first, and the cap-blocked pages are older. The one-hour waiting-for-scraper retry returns them every hour, so RMIT's 191 (attempts 0, due, no refusal, no Firecrawl call since 25 Nov) and UQ College's 16 never reach the 600-page window.
- **s1341 (the existing selector; no setting changed):**
  - The candidate picker puts the pages of providers readable either way first.
  - A provider whose paid read is refused, and which no open on-demand request covers, keeps its free direct read (DR-15) after them.
  - Rehearsed rolled back: 30 leased in 1.26 s, every one readable — QUT 7 (on demand), UQ College 7, RMIT 7, the provider `864f2e01` 7, and 2 more.
  - The picker contracts and the governance contracts pass locally.
- **Proposal, not needed for this fix:** `retry.scholarship_waiting_scraper_hours` stays 1. The proposal for raising it (1 to 24) is recorded in the S2-Build Drive document with its population and rollback. It is no longer required for throughput after s1341, and nothing is changed without approval.
- **UQ College's 14 false labels:** they leave through the existing lifecycle. When an award candidate is read, the v1.0.62 splitter no longer finds its section, so the read records `section_missing`, which the database rejects; no model is called. The next complete read of the hub marks those members as no longer present. Candidate 22521 and its holds are unchanged.

**S2-Build, 28 Nov 2026 08:45 AEDT: s1332 live (Pilot #1741, merged 08:13; migration `20261201010000` applied); s1333 recorded before merge (Pilot branch `s2-s1333-award-field-labels`, worker v1.0.62, no migration).**

- **s1332, read back live:**
  - Picker definition md5 `470411a9…`.
  - Every `scholarship_discover` call since 08:10 returns 200 and leases 30 candidates. Before the change, every call since 27 Nov 20:00 failed with a statement time-out.
  - Of each 30 leased, 29 wait for a paid read: those providers are held by their paid Firecrawl limits (1,655 `university_cap` refusals in two days). See the decision below.
- **QUT listing 1429, recovered:**
  - Read at 08:23 through the on-demand request `272c1e34` (open until 14:14 AEDT, cap 150 units).
  - 6 pages read, 63 items and 63 members (was 30), state partial; it continues at 09:23 by the existing partial retry.
  - 17 new QUT candidates.
  - First candidate reads through Firecrawl: 1 read and waiting in the AI queue, 1 duplicate of an admitted record.
  - Firecrawl used so far: 8 units of 150 (`sch_scrape`, within the monthly plan, US$0 marginal).
- **UQ College hub (listing 2412), read directly at 08:22 ($0), complete:**
  - 20 items. The real awards are Integrated English Scholarship (award section), UQ English Language Scholarship (link to UQ's award, already held under UQ as 09c117a6; the duplicate rule applies), and the 2027–2028 Integrated English block.
  - **Defect found:** the s1037 label splitter also read the "Scholarship value" fee tables as 14 "awards" named by their rows ("Scholarship value - $8,585.00").
  - 15 UQ College award candidates were created (1 real, 14 from the defect). None is read yet: UQ College is tier 3, and the window is filled by tier 0 and 1 candidates that wait for paid reads.
  - Candidate 22521, the provider type and the holds are unchanged; the migration checks 22521 byte for byte.
- **s1333 (fix for the defect above):**
  - `catalogue.ts labelSections`: a label that names a field of an award ("Scholarship value", "Award amount", "Scholarship eligibility" and the like) is part of the award above it, and a table cell is never a tier.
  - A regression case reconstructing UQ College is added to the s1037 spec (same guard). S1-Build: the test register needs regenerating (one test added).
  - The s1037, s1035 and s1051 splitter specs and the 181 specs that read the worker source pass locally (browser-only specs need the dev server, which this sandbox lacks; CI runs them).
  - Worker v1.0.62 (v1.0.61 was the latest). S1-Build is told of this shared runner change in this entry and in the handover.
  - The 14 defect candidates already created take the normal read and admission route; they cannot be admitted under UQ College while its provider-type hold stands. The next weekly read of the hub no longer lists them.
- **Decision for the Platform Admin (not changed here):** `retry.scholarship_waiting_scraper_hours` is 1.
  - About 1,500 candidates of providers held by their paid limits re-enter the 600-row window every hour. The free direct read fails for nearly all of them (29 of 30 per call), so readable lower-tier candidates (UQ College, tier 3) do not get a turn.
  - Raising the setting, for example to 24, would free the window. It is a platform-wide scheduling value, so it is left for a decision.

**S2-Build, 28 Nov 2026 08:05 AEDT: s1332 recorded before merge (Pilot branch `s2-s1332-scholarship-reader-recovery`, migration `20261201010000`, no worker change). Scholarship reader exceptions (SS-Programme-Control 28 Nov 2026 07:22 AEDT, P0).**

- **Found live (rolled-back reads, DR-19 and the worker ledger):**
  - Candidate reading is stalled for every provider, not only QUT. Every `scholarship_discover` call since 27 Nov 2026 20:00 AEDT failed with `svc_scholarship_candidate_next: canceling statement due to statement timeout` (`pipeline.mode_outcome_ledger`, HTTP 500). 2,073 candidates are due; QUT's 75 have not been leased since 24 Nov.
  - Cause: the directory-site rule `security.third_party_host_v1` is asked once per page of the 600-page window and takes 6.6 s of the 8 s limit. It reads only the page's site host, and the window holds about 40 hosts.
  - QUT listing 1429: read on 24 Nov through Firecrawl (pages 1 to 3, 30 items; the direct copy gives no items). Page 4, and every first page since, was refused `university_cap`. QUT has used its whole per-university scholarship allowance (150 units in the rolling 30-day window, spent 12 to 24 Nov), so paid reads wait until mid-December. Across providers, 1,655 `university_cap` refusals in two days.
  - UQ College candidate 22521 (`/scholarships`, now `/apply/scholarships`) is a hub of award blocks. It was read once as one page (8 Oct, direct, HTTP 200) and rejected `no_named_title`. It is not a listing source, so the existing award-section readers (s1035 headings, s1037 labels and tiers) never split it.
- **Change (existing mechanisms only):**
  1. `public.svc_scholarship_candidate_next` asks the directory-site rule once per distinct site host of its window. Every other rule, order and limit is unchanged.
  2. QUT gets one Claude-session on-demand Firecrawl request (`security.on_demand_open_v1`), scoped to the `scholarships` purpose group and capped at 150 units (s903), for the existing six-hour window. Listing 1429 is read again now. The scheduled listing and candidate lanes do the reads.
  3. UQ College's hub is registered as a manual listing source and read now, as s1043 registered the Charles Darwin hub.
     - Candidate 22521, the provider type and every admission and eligibility rule are untouched; the migration checks that 22521 is byte-for-byte unchanged.
     - Each award candidate takes the normal read and admission route, with its holds.
     - Decision 1 (provider type) stays with the Platform Admin.
- **Rehearsed (rolled back, live data):**
  - The picker returns 30 in 439 ms; before the change it took 4.8 s warm and timed out under load.
  - The same pages pass: 2,325 due rows, 0 differ, 2 on directory sites.
  - The on-demand request opens scoped and capped, with Firecrawl 59,133 left on the plan and OpenRouter US$81.63.
  - The listing picker leases 1429 and the UQ College hub first.
  - Spend: Firecrawl within the monthly plan (`ops_cost.fc_usd_per_credit` 0), at most 150 units; no model is called by this change.
- **Guards:** pre-flight passed; the scholarship picker contracts (s1199, s1054, s226, s29, s34, r4b) and the governance contracts (s42, s57, s980, s120, s616) pass locally. G1 to G3 unchanged; 7,585 locks and the active cron jobs are checked unchanged; nothing is dropped or deleted. No new reader, queue, job, setting or admission path.
- **Next:** merge, then verify recovered pages, extracted candidates and admission outcomes for QUT and UQ College, and record them here.

**S2-Build, 27 Nov 2026 14:20 AEDT: s1304 merged (Pilot #1725, migration `20261130160000`, worker v1.0.59). The reader lifecycle runs unattended in production for academic entry and scholarships; first results below. Acceptance is not complete.**
- **Academic entry, RMIT (production, read back 14:15 AEDT):**
  - **Detected and proposed:** the held template `country_page_generic_heading` at 13:49, by job 337's lifecycle step.
  - **Qualified at 13:49** on stored copies with deterministic readers only, $0. Of 8 samples, 6 positive pages passed the completeness guard with the country taken from the address. No deterministic reader proved the RMIT tables. The 2 negative pages (foundation, global assessment) stayed held. Mode: guard then routed model.
  - **Activated at 13:54** as a separate step, under the Charter item 1 authority recorded in the knowledge pattern. 35 held pages were re-queued.
  - **Re-reads:** they now go through the existing `entry_matrices` route (Mistral Small 3.2). At 14:15: 21 queued, 12 queued after `time budget`, 1 `held_incomplete` (a column left out), 1 with no model answer. No rows yet.
  - **Throughput:** job 337 called the worker 6 times in 30 minutes, and the model reads of RMIT pages exceed the call's time budget. This is the existing route's throughput, flagged to S2-AER. Admission, publication and consumer read-back for RMIT are pending these reads.
- **Academic entry, unsupported structures:** 7 PDF providers recorded as `HELD:READER_RELEASE_REQUIRED` (pattern `reader_config:aer_matrix:pdf_layout_unproven`). They are not proposed again until the stored copy changes.
- **Scholarships (production):**
  - 123 zero-item pages recorded as `HELD:NOT_A_LISTING` for the scholarship owner.
  - 2 provider proposals qualified at 13:52 on stored copies (link hosts). Neither gained an item, so both are `HELD:READER_RELEASE_REQUIRED` and prevented from repeating on the same copies.
  - No scholarship configuration has qualified yet, so activation (held for the Platform Admin) has not been exercised in production.
- **Knowledge (s1292 store):** 133 outcomes so far, 1 successful.
- **Guards:** G3 75/48, locks and cron unchanged (all migrations' post-checks passed). No new job; $0 at qualification.
- **Next for this lane:**
  - watch the RMIT re-reads to admission and consumer read-back, then the next proposals each cycle;
  - for scholarships, extend the qualified configuration options where stored copies show the reason (listing cards without award words), as a governed reader release.

**S2-Build, 27 Nov 2026 13:10 AEDT: s1303 merged and deployed (Pilot #1724, migration `20261130143000`, worker v1.0.57); live correction and s1304 (scholarships) recorded before merge.**
- **s1303 live read-back (12:58 AEDT):**
  - The functions are present.
  - No lifecycle step has run yet: the entry-matrix job (`security.entry_matrix_fire_v1`, job 337 every 5 minutes) calls the worker only while entry-matrix work is due. It made 0 entry_ai calls in 2 hours, so no proposal was made. RMIT's 36 pages are still held.
- **s1304 corrects this:** job 337 runs the lifecycle step itself and counts queued qualification samples as due work (anchored, md5-guarded).
  - Rehearsal (rolled back, on live s1303): the job's step proposed RMIT, with 8 samples due, and the worker call went out.
- **s1304, scholarships, on the same lifecycle:**
  - **0-item listing pages** (347 at 99 providers) are classed:
    - help, status or application pages, and one award's own page (for example UPEI `display?awardid=`, or Wintec award pages under its own scholarship finder), are recorded once each as `HELD:NOT_A_LISTING` for the scholarship owner;
    - other listings get a provider proposal. Rehearsal: 196 not a listing, 151 at 83 providers proposed.
  - **Configuration** (data only): hosts the listing links its awards to, from links whose own words name an award, at least two per host.
  - **Qualification:** on stored copies with the existing listing readers, before and after adding the hosts; no fetch, no model.
  - **Activation:** its own step, held as `HELD:ACTIVATION_AUTHORITY`. No standing authority covers scholarship reader configurations; the Platform Admin can grant one through `security.ops_learning_eligibility_set_v1`.
  - **No gain:** a listing that gains nothing is held as `HELD:READER_RELEASE_REQUIRED`.
  - **Rehearsal:** samples leased for Langara and Western Sydney.
- **Release:** migration `20261130150000`; worker v1.0.58.
- **Guards:** G3 75/48; locks and cron unchanged; no job; $0.
- **For S1-Scholarship-Claude:**
  - not-a-listing records are outcomes of `reader_config:sch_listing:not_a_listing` (Recovery knowledge);
  - an active configuration only adds hosts to the listing read; the listing record, candidates and admission are unchanged.

**S2-Build, 27 Nov 2026 12:45 AEDT: reader lifecycle renumbered s1303 (academic entry) and s1304 (scholarships).**
- **Why:** S2-AER merged Pilot #1719 as s1296, with migration `20261130123000` and worker v1.0.55, the numbers this lane had claimed at 12:10.
- **New numbers:** migration `20261130143000`, worker v1.0.57. v1.0.56 is left for S1-Build s1298 (#1722).
- **Rehearsed again** (rolled back, 12:44 AEDT), with the same result as before:
  - RMIT proposal: 8 samples;
  - a model-dependent pass from simulated sample reads;
  - the activation step re-queued 35 pages;
  - India was taken from the page address.
- **PRs:** Pilot #1720 closed; a new Pilot pull request follows.

**S2-Build, 27 Nov 2026 12:10 AEDT: Autonomous PIM reader lifecycle, academic entry (s1296), recorded before merge; s1297 (scholarships) claimed. SS-Programme-Control 11:27.**
- **What it does:**
  - **Detect:** held entry-matrix templates are detected on the existing entry-matrix read.
  - **Reuse or propose:** an active provider reader configuration is reused, or one is proposed as a versioned Layer 2 source profile. The configuration is data only: the address country and registered `reading.entry_*` overrides.
  - **Qualify:** each proposal is qualified on stored copies by the same worker code, with deterministic readers only (no model, no fetch, $0).
  - **Activate:** a separate, audited step, only under the standing authority the class's knowledge pattern records (Charter item 1). Otherwise `HELD:ACTIVATION_AUTHORITY`.
  - **Process:** held pages are read again through `admin_entry_matrix_reread`.
  - **Learn:** every outcome goes into the s1292 recovery knowledge, with prevention and no-yield blocks.
- **Structures the existing readers cannot prove** (14 PDFs) are held as `HELD:READER_RELEASE_REQUIRED`.
- **Release:** migration `20261130123000`; worker v1.0.55; implementation record `docs/platform/2026-11-27-autonomous-pim-reader-lifecycle.md`.
- **Live baseline:** 452 entry-matrix sources at 259 providers; 50 held_unparsed at 15 providers, including RMIT's 36 country pages.
- **Rehearsal (rolled back, 12:03 AEDT):**
  - RMIT proposal: 8 samples, 6 positive and 2 negative.
  - Simulated sample reads: a model-dependent pass.
  - Activation step: 35 pages re-queued; India resolved from the address.
  - 13 PDF providers classified.
- **Guards:** G3 75/48; locks and cron unchanged; no new job; $0 at qualification. Re-reads after activation use the existing entry_matrices route and its caps.
- **For S2-AER:** the entry-matrix loop now carries an optional `reader_config` (`svc_entry_matrix_next` one key; worker `reader-config.ts`). Nothing changes when none is active.
- **For S1-Build:**
  - regenerate the TEST-REGISTER for `cf-247-s1296-reader-lifecycle-contract` (6 tests), per §3b;
  - s1296 uses Layer 2 source profiles as the reader-configuration store, the store the #1271 design prefers. Please agree the shared interface before #1271's recipe replay uses the same profiles.

**S2-Build, 27 Nov 2026 00:35 AEDT: DR-19 increments 2 to 4 (s1282) and Reported data issues R3 (s1285) live and accepted on production, desktop and phone (Pilot #1701, #1704, #1705, #1708).**
- **Acceptance:** Deployed UAT run 45829529456 on production, both specs: desktop success, mobile success.
- **s1282:**
  - **Platform Admin, 1440 px and 412 px:** Data Delivery drill on Lincoln University by diagnosis class (Not read yet 86, Explained gap 65, Value held 41, Being read now 4, Protected or in review 3). A record's description trace opened.
  - **Course drawer fold:** 15 fields (Not read yet 6, Value held 3, Explained gap 5, Does not apply 1), each with the seven facts. No sideways scroll.
- **s1285:**
  - **Platform Admin and Pipeline Operator, 1440 px and 412 px:** the Layer 4 Reported data issues panel shows its figures (all 0 today) and Admin (0), Portal (0) and Zoho (0), with the Reported, Resolved and All states. No sideways scroll.
- **Observed on the shared Operations and Layer 4 pages, not these releases:** HTTP 500 from `admin_aer_delivery_progress` (13:11 UTC) and `admin_progress_read` (13:30 UTC) at 412 px. Each cleared on retry. They are flagged to the Data Delivery and Progress owners.
- **Branches:** the three `…-probe` branches used to rerun acceptance are left for the Auto-merge sweep (this session's proxy refuses branch deletion).
- **Guards:** G3 75/48, cron and locks unchanged; $0.

**S2-Build, 27 Nov 2026 00:15 AEDT: s1285 Reported data issues R3 live (Pilot #1705, migration `20261130060000` applied, history md5 `4bbc99b5`); s1282 drill fix merged (Pilot #1704); a field-list race fix recorded before merge.**
- **s1285 live and read back on production.** Deployed UAT run 45827096343, desktop:
  - **Platform Admin and Pipeline Operator:** the Layer 4 panel opens and shows its figures (Submitted 0, Reported (open) 0, Awaiting verification 0, Resolved 0, median time to resolve Not available, recurring 0 in 90 days).
  - **Origins:** Admin (0), Portal (0), Zoho (0). The Reported, Resolved and All states are shown. No sideways scroll at 1440 px.
  - **Live stores:** they hold 0 reports today. The items, evidence and flags paths were proven in the rolled-back rehearsal with R1 and five test reports.
  - **Phone acceptance:** it follows the next run, because that run's phone gate was skipped when the s1282 desktop test failed.
- **s1282, production UAT after the fix (run 45826521071, merge `ce1d8fd`):**
  - **Desktop passed:** drill classes on Lincoln University (Not read yet 86, Explained gap 65, Value held 41, Being read now 4, Protected or in review 3); a record's description trace opened; the course drawer fold listed 15 fields (Not read yet 5, Value held 3, Explained gap 5, Does not apply 1, Needs engineering 1) with the seven facts; 1440 px with no sideways scroll.
  - **Phone (412 px):** the drill and the drawer read and showed the same figures with no sideways scroll.
  - **Phone failures:**
    1. Data Delivery's own `admin_aer_delivery_progress` returned HTTP 500 on the Operations page. That read is not s1282's; it is flagged to the Data Delivery owner.
    2. The drill's field list sometimes arrived after the test tried to choose a field. Run 45827096343 hit the same race on desktop.
- **Fix recorded before merge (Pilot branch `s2-s1282-spec-option-wait`):**
  - A failed field-list read in the drill now says so, with Read again; it never shows an empty register.
  - The deployed spec waits for the register's field option, or for that error, which it reads again once.
- **For S1-API-Frontend-Delivery / Data Delivery owner:** `admin_aer_delivery_progress` returned 500 on the live Operations page at 412 px (26 Nov 2026 13:11 UTC).
- **Guards:** G3 75/48 (the s1285 pre-check and post-check passed on apply); cron and locks unchanged; $0.

**S2-Build, 26 Nov 2026 23:45 AEDT: s1282 merged (Pilot #1701); production UAT found a drill fault, fixed in the same lane and recorded before merge. Reported data issues R3 built as s1285 and recorded before merge. SS-Programme-Control 22:52.**
- **s1282 merged and deployed:**
  - Pilot #1701, merge `fc0dc1e`; Workers Builds `coursefinder-pilot` succeeded.
  - Before the merge, CI found that the drill's nested `<summary>` broke the Data Delivery and PIM folds' own controls. The drill now opens with a button, and its body (and every read) mounts only when opened.
- **Production UAT (Deployed UAT run 45821870207, Platform Admin, desktop):**
  - The drill opened, the provider search found Lincoln University, the diagnosis classes were shown, and a record was listed.
  - The opened record's field trace did not appear within 60 s. Cause: a class list mounted every listed record's trace at once, so the opened record's read queued behind them.
  - **Fix (s1282, Pilot branch `s2-s1282-drill-lazy-fix`):** a record reads its trace only when it is opened. The deployed spec now prints a trace error before failing on it. s1282 is not called live until this passes production UAT.
- **s1285, Reported data issues R3** (numbered s1285 because s1283 and s1284 were taken by other lanes; plan row s1283 renamed):
  - **Read:** `public.admin_reported_issues_v1` (Curator and above), migration `20261130060000`. It needs R1 (s1281, Pilot #1702) and joins both stores without changing either:
    - in-app reports (`pipeline.counsellor_feedback`, origin Admin or Portal from R1's `origin`);
    - Zoho reports (`pipeline.data_flags` `reported`, origin Zoho).
  - **List mode:** counts by origin and state, figures (submitted, open, awaiting verification, resolved, fixed, not changed, median time to resolve, recurring course fields) and one page of reports, each with origin, Layer 4 kind and reference, course, provider, register field, issue, value at report, stage, resolution and evidence.
  - **Course mode:** Reported and Resolved per field.
  - **Evidence-backed resolution:** R1's verification when held; otherwise the current field state, said to be current state and not a check made at closing. A report closed as fixed with no held value is flagged.
  - **New objects:** reference table `pipeline.report_origin_field_map` (which register field a Zoho field answers); settings `reports.l4_view_page_max` (50) and `reports.recurrence_days` (90).
  - **Rehearsal (rolled back, with R1 and five test reports across both stores, 26 Nov 2026 23:40 AEDT):** total 5; by origin Zoho 1 open and 1 resolved, Admin 1 and 1, Portal 0 and 1; the Zoho report closed as fixed with no held English value was flagged; the Portal report showed R1's verification; recurrence 1 (English on one course from Admin and Zoho); list 38 ms, course 3 ms. Live stores hold 0 reports today.
  - **UI:**
    - Layer 4 gains a closed **Reported data issues (Admin, Portal and Zoho)** panel, read only when opened. It has origin and state choices, the figures, and a page of reports. Each report opens the s1282 field trace and the existing Processing journey and diagnosis fold, and links to its existing card and the course record.
    - The course record's Field processing status fold shows Reported and Resolved beside each field and for the course.
    - Decisions stay on the existing cards (`counsellor_feedback`, `counsellor_report`).
  - **Coordination:**
    - S1-Build R1 (#1702) must merge first: the R3 migration's pre-check refuses to run without R1's columns.
    - S1-API-Frontend-Delivery R2 (the reporter UI) is untouched.
    - R4 (Zoho v3) stays held; the Zoho store is read, never altered (G3).
  - **Guards:** G3 75/48 unchanged; cron and manual locks unchanged; no job; $0.
  - **Tests:** `cf-247-s1285-reported-issues-r3-contract` (6) and `cf-247-s1285-reported-issues-r3-deployed` (3, desktop and phone, read only). The register also gains the two s1282 specs (5 and 3).

**S2-Build, 26 Nov 2026 23:05 AEDT: DR-19 increments 2 to 4 (s1282) built and recorded before merge (Pilot branch `s2-s1282-dr19-record-trace-ui-2`; no migration); SS-Programme-Control 22:52.**
- **Reuse only.** The UI reads S2-RM-Design's existing contract and creates no new diagnostic read or framework:
  - `admin_pim_record_trace_v1`, `admin_pim_provider_trace_v1` and `admin_pim_operational_recovery_measure_v1` (Pilot #1682 and #1690);
  - `admin_record_journey_v1`, through the existing Processing journey and diagnosis fold (s1272).
- **Increment 2, Data Delivery:**
  - a **Records** drill in every stream body and under the PIM matrix;
  - pick a field (from the field register) and a provider (through the existing admin search);
  - the provider's courses are counted by diagnosis class: value held, protected or in review, service failure (retry), explained gap, needs engineering, not read yet;
  - a class lists its records, and a record opens its trace and a link to the course record.
- **Increment 3, course record drawer:** a closed fold, **Field processing status and diagnosis**, listing every registered field, with the fields needing attention first. Each field shows:
  - its class and exact reason;
  - source evidence ids;
  - attempts;
  - recovery history (resolved findings, decided Layer 4 items with their change-control reference);
  - authorised actions;
  - open Layer 4 items with their journey fold and a link (Curator and above).
- **Increment 4, seven facts kept apart:**
  - record returned by consumer (Website v3 and Zoho v3; "a returned record says nothing about whether this field is right");
  - field populated;
  - field value verified: Not verified, because the backend's "verified" means a value is held. The Website text of the description equalling the catalogue is shown as delivery consistency, not as a source check;
  - international applicability verified: Not available, because the field trace holds no such evidence;
  - canonical admission;
  - consumer delivery (Website v3 per field; Zoho per field not measured);
  - actual recovery gain (per field, plus the platform-wide recovery measure).
- **Live read times** (rolled back, Platform Admin account):
  - record trace: 15 fields in 2.9 s;
  - provider trace: a 41-course provider in 0.7 s.
  - **Dependency for S2-RM-Design:** at that rate a 667-course provider takes about 11 s, past the 8 s statement limit for signed-in users, so its drill would time out. The screen shows the error plainly. The fix belongs in `pim_provider_trace_v1` (paging or a lower `pim.trace_max_courses`).
- **Section 3b:**
  - Cross-spec search: 122 specs read the changed files. Their static tests pass, and the colour-literal token check passes after one fix.
  - Browser and build specs need the dev server, which this session lacks; CI runs them.
  - Production acceptance: `cf-247-s1282-dr19-record-trace-deployed` (read only, desktop and phone) runs on merge through the Deployed UAT targeted rule.
- **Shared files** (S1-API-Frontend-Delivery informed through this plan line): one drill line each in `DataDelivery.jsx` and `PimDelivery.jsx`, and one line in the course drawer in `mature-main.jsx`. Page search is not touched.
- G3 untouched; no setting, job or spend.

**S2-Build, 26 Nov 2026 22:40 AEDT: DR-19 increment 1 (s1272) live and accepted on production (Pilot #1681, migration `20261129200000`, history md5 `06dda010`; acceptance spec through #1687, #1689, #1692, #1694; admin #1204, #1205, #1216, #1222).**
- **Live:** every Layer 4 card in the production Admin has the **Processing journey and diagnosis** fold, reading `public.admin_record_journey_v1`. Workers Builds coursefinder-pilot passed on the merge.
- **Production UAT, authenticated** (Deployed UAT run 45812223349, `cf-247-s1272-dr19-record-journey-deployed`, read only):
  - Signed in as the Platform Admin (rank 6) and as a Pipeline Operator (rank 4), with the existing UAT accounts in Actions secrets.
  - On the focused Layer 4 card, the fold opened with eight stages, the stopping stage and all thirteen diagnosis rows, with no error and no server error.
  - Measured viewport: desktop 1440 × 1100 (DPR 1); phone 412 × 839 (DPR 2.625, Pixel 7). scrollWidth equals clientWidth at both widths.
  - Live record shown: a course description held by machine rule cdesc-machine-v2 (identity_margin_thin). Discovery, acquisition, extraction and normalisation read done; validation held; admission and publication not reached; verification not verified.
  - Screenshots are attached to the run.
- **Method, and the limit met:**
  - Claude in Chrome reached the Admin sign-in page, but no session was open, and agents never type passwords.
  - So acceptance ran in the deployed Playwright suite.
  - Two spec fixes before it passed: the Admin routes by hash; the phone gate runs only `@responsive` tests.
  - Operator actions were not exercised. The fold adds none: its authorised actions are the card's existing decisions, whose own deployed and live-acting tests are unchanged.
- **Remaining genuine gaps:** the design's shared-contract items 1 to 4 (S2-RM-Design), and increments 2 to 4:
  - Data Delivery record drill;
  - Course record drawer;
  - per-record website and Zoho verification;
  - realised recovery gain.
- G3 75/48; locks 7,585; no cron added; US$0.

**S2-Build, 26 Nov 2026 19:40 AEDT: DR-19 increment 1 (s1272) built and recorded before merge (Pilot branch `s2-s1272-dr19-record-journey`, migration `20261129200000`).**
- **Admin UI:** every Layer 4 card has a closed fold, **Processing journey and diagnosis**. The focused view and the list views share the card, so both get it.
  - When opened, it reads the new `public.admin_record_journey_v1` and shows the eight stages as a strip that wraps on a phone.
  - It names where processing stopped ("Stopped at validation (held): Held by the course entry completeness gate"). Every later stage reads "Not reached: waits for …".
  - Its diagnosis lists:
    - failure reason;
    - stored evidence (page, time, type, hash);
    - attempts;
    - reader and model;
    - gate;
    - AI analysis (shown when an intervention made one; otherwise "Not run … nothing was spent");
    - similar resolved cases (same field and hold reason, last 90 days, with counts and the latest 5);
    - references;
    - recommended recovery;
    - cost (US$0.00 for a stored-copy re-read of an entry read; the recent average for an AI re-interpretation);
    - potential or realised gain;
    - the card's own decision buttons with the role each needs;
    - outcome.
  - Not available, Not verified and 0 are shown differently.
  - No new page, tab or navigation. The Layer 4 guide names the fold. UI-MAP is regenerated (233 folds) and mirrored here.
- **Read contract** (read only, Curator and above, no model call, no job, no spend):
  - Review items (course link, entry, matrix, description, no page, conjoint) get the full journey.
  - Interventions and other kinds show validation, admission and publication; the earlier stages read Not available.
  - Website and Zoho verification reads **Not verified**, because no per-record check is recorded yet (shared contract item 1, S2-RM-Design).
  - Two G2 settings: `layer4.journey_similar_days` (90) and `layer4.journey_similar_max` (5).
- **Rolled-back rehearsal**, as a Platform Admin account, one item of each kind:
  - entry read: stopped at validation, held by the completeness gate (149 ms);
  - course link: stopped at validation; 13 rejected and 8 superseded similar cases (64 ms);
  - provider description: stopped at validation by machine rule pdesc-machine-v1; 105 approved similar cases (42 ms);
  - intervention: held, "Whether international students may apply is not established" (29 ms);
  - fee check: held (28 ms).
  - G3 75/48; locks 7,585; cron unchanged.
- **Correction:** the portal read-backs recorded for s1222 and s1271 earlier today ran as account `25269f74…`. That account holds the **Counsellor** role, not the Platform Admin role as those entries say. The portal checks Viewer or Counsellor, so the results stand.
- **Specs:**
  - The new `cf-247-s1272-dr19-record-journey-contract` passes, with s931, s557, s42, s57, s120 and s980.
  - The s32 and s931 mocked-browser tests need the local dev server, which this session lacks; CI runs them.
  - TEST-REGISTER is updated.
- **Production UAT** follows the merge, on the signed-in browser.

**S2-Build, 26 Nov 2026 19:25 AEDT: DR-19 received and claimed (SS-Programme-Control 19:19, Platform Admin execution mandate "Intelligent monitoring and human-assisted resolution"); design adjustments recorded; increment 1 is `s1272`.**
- **Design:** `docs/platform/2026-11-26-dr19-record-journey-and-diagnosis-design.md`.
  - No new page, tab or navigation level.
  - Each Layer 4 card (the focused view and the list views share it) gets one more fold, **Processing journey and diagnosis**. It shows eight stages:
    1. discovery;
    2. acquisition;
    3. extraction;
    4. normalisation and mapping;
    5. validation;
    6. canonical admission;
    7. publication;
    8. website and Zoho verification.
  - The fold shows the stage where processing stopped, and why later stages are not reached.
  - The diagnosis covers:
    - failure reason;
    - stored evidence;
    - attempts;
    - reader and model;
    - gate;
    - the AI analysis where the platform already made one;
    - similar resolved cases;
    - references;
    - recommended recovery;
    - cost estimate;
    - potential gain;
    - the card's own authorised actions;
    - outcome.
- **Read contract:** read-only `public.admin_record_journey_v1` (Curator and above). It needs no AI call, no job and no spend, and leaves G3 untouched.
  - Unavailable, not verified and zero are kept apart.
  - S2-RM-Design is asked for the shared contract's next items: per-record website and Zoho verification, a record list behind Data Delivery's holds, resolution references, and measured recovery gain.
- **Increments:**
  1. Layer 4 card (s1272);
  2. Data Delivery record drill;
  3. Course record drawer;
  4. verification and realised gain.

**S2-Build, 26 Nov 2026 18:40 AEDT: s1271 portal sole-city place live (Pilot #1678, merge `9d6f6a4`; admin #1199; migration `20261129170000`, history md5 `700a0dd1` matches the file).**
- **Deploy:**
  - The `live-dry-run` gate passed; Deploy on merge applied the migration.
  - **Workers Builds: studysearch-portal did not run for this merge, and none was needed.** s1271 changes no file under `portal/`, so the portal build is not started (the same holds for the other non-portal merges since s1222). The portal keeps serving the s1222 build that passed on `290ca1d`. The change is in the database reads it calls, so it is live without a rebuild.
- **Read back live** (rolled back, signed in as the Platform Admin):
  - "Bachelor of Nursing" in Australia: 20 cards in 1.9 s (primary campus 7, one city 1, one state 6, several cities 3, provider 3). The one-city card is Notre Dame's, which reads Fremantle, WA. No multi-city card is given a city.
  - "business in Fremantle": 15 cards in 365 ms, each naming its matching Fremantle campus.
  - Entry Requirements for Nursing: 20 rows in 282 ms (one city 10, one state 5, several cities 5).
  - `portal.course_place_v1` cannot be called by `anon` or `authenticated`.
- G3 75/48 with no drift; locks 7,585; active cron 136 (s1271 adds none); live migration head `20261129170000`; US$0.

**S2-Build, 26 Nov 2026 18:25 AEDT: s1271 portal sole-city place claimed and recorded before merge (Pilot branch `s2-s1271-portal-sole-city`, migration `20261129170000`); Atlas brief 18:18, from the S2-AER gap audit (admin #1186).**
- **What changes:** portal cards now name the city of a course with no primary campus when all its active campuses are in one city and state.
  - A new `portal.course_place_v1(course)` decides one place from the course's active campuses, in this order:
    - the course's primary campus (`course_campuses.is_primary`);
    - else the one city and state every campus shares;
    - else the one state, with no city;
    - else nothing (no tie-break, no guess);
    - the provider's own place only when the course has no campus at all, as before.
  - The search cards (`catalogue.portal_course_cards_v1` behind `public.portal_course_search_v1`), Entry Requirements rows (`portal.aer_list_v1`) and saved courses (`public.portal_saved_list_v1`) read it, with `place_basis`.
  - A search that names a city or postcode still shows the matching campus first.
- **What it fixes beyond the brief:**
  - Before, a course with campuses in several cities showed the alphabetically first campus's city: a guess. It now shows only the state when there is one state, or no place.
  - Saved courses showed the provider's city; they now show the course's place.
- **Rolled-back rehearsal** (the migration and a probe in one transaction, as the Platform Admin):
  - Places for the searchable courses: primary campus 4,279; one city 15,466; one state 5,054; several cities 4,186; no campus (provider) 5,377.
  - The audit's 15,469 counted city alone; 3 courses have the same city name in two states, so they get no city here.
  - "Bachelor of Nursing" in Australia: 20 cards in 1.9 s; a sole-city card reads Fremantle, WA.
  - Entry Requirements for Nursing: 20 rows in 289 ms.
  - The migration's own post-check proves a sole-city card names its city and a multi-city card gets none.
  - G3 75/48 with no drift; active cron 135; locks 7,585; US$0.
- **Specs:** the new `cf-247-s1271-portal-sole-city-contract` passes, with the governance specs (s42, s57, s120, s980, s32 static checks). TEST-REGISTER updated.
- **Pre-flight** passed above main's `20261129150000`. Version `20261129160000` is held by the open s1261 (#1675), so this takes `20261129170000`.
- No screen change: the cards already show city and state when they are returned.

**S2-Build, 26 Nov 2026 16:40 AEDT: s1222 portal UAT fixes live (Pilot #1670, merge `290ca1d`; admin #1183; migration `20261129130000`, history md5 `129bcb6c` matches the file).**
- **Deploy:**
  - **Workers Builds: studysearch-portal** passed on the merge commit, so the portal at `studysearch-portal.techm.workers.dev` serves the s1222 screens: full-width card grids, Cards/List, the Course details drawer, concise cards with one annual fee and the course code badge, and India and Nepal first in the country lists.
  - Deploy on merge applied the migration.
  - The `live-dry-run` gate passed before the merge.
- **Read back live** (rolled back, signed in as the Platform Admin):
  - `portal_settings_v1` returns `priority_source_countries` `["IN","NP"]`.
  - Entry Requirements for Nursing in Australia: 205 courses in 281 ms. The first item carries one annual fee (2026, A$48,600, basis annual) and CRICOS 115738B.
  - On a course with India and Nepal rows, `portal_entry_matrix_v1` returned 4 India rows in 15 ms and 1 Nepal row in 3 ms. That course's detail carries NZQA LI1012.
  - On a course whose provider holds India rows only for other study levels, the read returns 0 country rows in 6 ms, and the screen shows the plain "no entry requirement recorded for India" fallback.
  - Of the 34,362 searchable courses, 2,637 have an India row that applies to them and 2,029 a Nepal row. Every other course shows the fallback until the data lanes admit rows (feedback 5 handoffs in the plan).
  - Anonymous callers cannot run `portal_entry_matrix_v1`.
- G3 75/48, no drift; locks 7,585; live migration head `20261129130000`; US$0; Admin Worker untouched.
- **Active cron jobs: 139.** s1222 adds none (the count was 135 to 138 earlier today). It is under the charter limit of 140 but above the 135 in the brief. Other lanes' work today raised it; for Atlas to note.
- **Not read from here:** the live bundle itself. The session's network refuses the workers.dev host, so the build result is the deploy evidence. The Platform Admin's UAT is the visual check on live data.

**S2-Build, 26 Nov 2026 16:20 AEDT: s1222 portal UAT fixes claimed and recorded before merge (Pilot branch `s2-s1222-portal-uat-fixes`, migration `20261129130000`); Atlas brief 15:59, from the Platform Admin's live UAT of `studysearch-portal.techm.workers.dev`.**
- **Layout:** the content area is fluid to 1,680 px (it was capped at 1,100 px), and results sit in a card grid: 3 columns at 1,440 px, 2 at 1,280 px, 1 at 412 px.
- **Cards or List:** a toggle on Courses, Saved courses and Entry Requirements. The choice is kept for the person across screens and visits.
- **Course details drawer:** Course details open in a right-hand drawer, or a full-height sheet on a phone, instead of inside the card.
  - Escape, the close button or the shaded area closes it.
  - Focus moves into the drawer and back to the button that opened it.
  - The list keeps its place.
- **Concise cards:**
  - no "Not recorded" boxes on a card ("Not recorded" is said only inside Course details);
  - one annual tuition fee with its year and "per year · provider", from the new `portal.primary_fee_v1`: the current Melbourne year first, then the nearest later year, then the latest earlier year (feedback 5: a 2027 fee showed beside a 2026 fee);
  - the national course code (CRICOS, NZQA or MTCU) as a badge beside the title;
  - "Course page ↗" (new tab, `noopener noreferrer`) directly beside Course details.
- **Student countries pinned:** every student-country list shows India and Nepal first, a divider, then every other country A to Z. This covers Entry Requirements, the Course details selector, Universities & Providers and Proposals. The pinned countries are the new G2 setting `portal.priority_source_countries` (`["IN","NP"]`), changed on Settings with a reason; none is written into a screen.
- **Course details entry requirements (blank-country fix):** one "Academic entry requirements" section.
  - Choosing a country reads that country's rows in full through the new `public.portal_entry_matrix_v1` (Viewer and above), so the detail read's row cap can no longer hide a country.
  - Rows are grouped as This course, This study level, and Every course at the provider, plus rows that apply to every country and the course's own requirement lines.
  - When the provider holds nothing for the country, the panel says so plainly.
  - Other fee lines fold under "Other recorded fee lines".
- **Migration** `20261129130000_cf247_s1222_portal_uat_data.sql` (additive):
  - the four replaced function bodies were checked by md5 before replacement;
  - G3, cron and lock guards run before and after;
  - nothing is dropped.
  - **Rolled-back rehearsal passed:** 20 of 20 sample cards carry a course code; the India matrix read for a sample course returned 3 rows in 39 ms; a multi-year fee picked 2026.
- **Checked in Chromium** at 1,440, 1,280 and 412 px, on an esbuild bundle of the portal with fixture data, across Courses (cards, list, drawer), Saved courses and Entry Requirements:
  - horizontal overflow 0 px;
  - no tap target under 44 px (the search-chip remove buttons were raised from 36 to 44 px);
  - every outside link opens in a new tab with `noopener noreferrer`;
  - no "Not recorded" on cards;
  - the drawer closes on Escape and the list position is kept;
  - no page errors.
- **Specs:** the new `cf-247-s1222-portal-uat-fixes-contract` passes. The s1145, s1148, s1215 and s1220 assertions were amended to the s1222 rule, with their guards amended. The 142 portal and governance specs run pass. TEST-REGISTER updated.
- **Drive Feedback folder scanned:** nothing newer than feedback 5 (25 Nov). Its data items go to the owning lanes in the plan (campuses, entry minimums, PTE/TOEFL bands, scholarships, intakes, fee year at source). The portal parts are fixed here: fee year, and Nepal pinned.
- **Revised mock-ups** (images of the built screens) are in Drive `M3 > Portal > Mockups`, numbers 25 to 28.
- G3 75/48; locks 7,585; no cron change; Admin Worker untouched; US$0.

**S2-Build, 26 Nov 2026 15:45 AEDT: s1220 portal screens live (Pilot #1666, merge `d00a416`; frontend only).**
- **Workers Builds: studysearch-portal** passed on the merge commit, so the portal at `studysearch-portal.techm.workers.dev` serves:
  - the provider website and the provider's entry matrix in Course details;
  - location, length and tuition per year on Entry Requirements cards.
- **Admin Worker:** its routine preview build ran; no Admin code was changed.
- **Not read from here:** the live bundle itself. The session's network refuses the workers.dev host, so the build result is the deploy evidence. The Platform Admin's UAT is the visual check on live data.
- **TEST-REGISTER** regenerated: s1220 added.
- G3 75/48; locks 7,585; no migration or cron change; US$0.

**S2-Build, 26 Nov 2026 15:40 AEDT: s1220 portal screens for the s1216 fields claimed and recorded before merge (Pilot branch `s2-s1220-portal-detail-wiring`, frontend only, no migration); Atlas brief 15:18, Platform Admin authority while S1-API-Frontend-Delivery is busy.**
- **Course details panel** (`portal/src/components/CourseDetails.jsx`):
  - "Open the provider website" opens in a new tab through ExtLink; "Provider website: Not recorded" when it is missing.
  - New section "Entry requirements by country (provider)", for each row:
    - country, qualification, grade, band, scale, level and course, and conditions;
    - checked date and a Source link (new tab).
  - When the student's country is chosen, the section shows that country's rows plus rows that apply to every country, with "Show all N rows".
  - "Showing X of Y rows" appears when the read was capped; "Not recorded" when empty.
- **Entry Requirements cards** (`portal/src/screens/EntryRequirements.jsx`): Location (city, state), Length (the existing `durationText`) and Tuition per year (provider); "Not recorded" for each when null.
- **Formatting:** pure helpers `matrixLine`, `matrixForMarket` and `conditionsText` in `courseDetailFormat.js`.
- **Checked in Chromium** at 1280 px and 412 px, on an esbuild bundle of the portal with fixture data:
  - horizontal overflow 0 px;
  - no tap target under 44 px;
  - every outside link has `target="_blank" rel="noopener noreferrer"`;
  - no page errors.
- **Specs:** portal specs (76) pass, including s1215 and the new s1220.
- G3 75/48; locks 7,585; no migration or cron change; Admin Worker untouched; US$0.

**S2-Build, 26 Nov 2026 13:28 AEDT: s1216 portal detail fields live (Pilot #1658, migration `20261129100000`, history md5 checked).**
- **Read back as the signed-in Platform Admin:**
  - `public.portal_course_detail_v1` for Advanced Diploma of Accounting (Gold Coast Learning Centre): `provider_website` https://www.goldcoaststudy.com and `entry_matrix` 2 of 2 rows (Australia, Certificate IV, international) in 112 ms.
  - `public.portal_aer_list_v1` for business in AU: 2,301 courses; rows carry `city`, `state_code`, `duration_value`, `duration_unit` and `annual_tuition_fee`, in 0.88 s under load.
  - anon is refused.
- G3 75/48, drift 0; locks 7,585; active cron 135; head `20261129100000`; US$0.
- TEST-REGISTER regenerated: s1215 x2 and s1216 added; the pending s1217 rows kept.
- **Stale branches:** the session proxy refuses branch deletion through both git and the REST API ("Write access to this GitHub API path is not permitted"). These Pilot branches remain for a session with delete rights: `s2-s1170-portal-hybrid-fix`, `s2-s1182-portal-proposals`, `s2-s1211-latency-diag`, `s2-s1152-portal-search`, `s2-build-reads`. `s2-build-am-reads` is the read-back helper branch.

**S2-Build, 26 Nov 2026 13:15 AEDT: s1216 portal detail fields claimed and recorded before merge (migration `20261129100000`, branch `s2-s1216-portal-detail-fields`); Atlas brief 13:07, from S1-API-Frontend-Delivery's plan item 13.**
- **`public.portal_course_detail_v1` adds:**
  - `provider_website` (`catalogue.providers.website`).
  - `entry_matrix`: the provider's active country-by-country entry rows from `catalogue.provider_entry_matrix`, for international or all applicants.
    - Order: rows naming the course first; then rows for its study level, or the level above or below it, that name no course; then provider-wide rows; by country within each.
    - Each row: `country_code`, `country_name`, `qualification`, `min_grade`, `min_value`, `grade_scale`, `benchmark_band`, `level_label`, `course_label`, `for_this_course`, `audience`, `edition`, `intake_year`, `conditions`, `as_at`, `source_url`.
    - Capped by the new setting `portal.entry_matrix_max_rows` (300).
  - `entry_matrix_total`: the number of matrix rows that matched before the cap.
- **`public.portal_aer_list_v1` items add:**
  - `city` and `state_code` (the primary campus, otherwise the provider);
  - `duration_value` and `duration_unit` (the keys the screens' `durationText` already reads);
  - `annual_tuition_fee` `{amount, currency}`.
- **Keys:** `portal/src` had no keys for these fields yet. These are additive keys on the same functions, documented in the design document for S1-API-Frontend-Delivery to wire.
- **Coverage today:** 12,573 portal courses are at providers holding an entry matrix; 4,129 match one by course or level, before provider-wide rows.
- **Rehearsed:** detail 11 to 16 ms; list 87 to 100 ms.
- G3 75/48; locks 7,585; active cron 138 when read (other lanes; s1216 adds none); US$0.

**S2-Build, 26 Nov 2026 12:35 AEDT: s1213 daytime quiet hours read back live; s1214 portal course detail and entry requirements reads live (Pilot #1656, migration `20261129080000`, history md5 checked).**
- **s1213 live** (cron run history):
  - The five held jobs average 0.07 to 0.10 s a run by day, against 10 to 40 s before.
  - All cron job-seconds per 10 minutes: 1,800 to 3,400 before 12:18, 1,002 in the 12:20 window, and 49 in the first minutes of 12:30.
  - A fixed CPU benchmark (counting 3 million generated rows) took 2.36 s at 12:26 and 1.28 s at 12:30.
- **Database finding:** the database is on Medium compute. Supabase documents sizes up to Medium as shared CPU, with Large and above on dedicated vCPUs. On shared CPU the same warm search took 0.15 s at one moment and over 2 s at another, with few blocks read. The quiet hours remove about 47,700 job-seconds by day. If searches still vary, the remaining lever is compute size, a Platform Admin cost decision.
- **s1214 live**, read back as the signed-in Platform Admin:
  - `public.portal_course_detail_v1`: Master of Nursing Practice in 60 ms, with 4 fees, 2 intakes, 1 campus, 2 entry requirements, 1 English requirement and 7 graduate outcome figures (PGC, full-time employment 84.6%).
  - `public.portal_aer_list_v1`: masters nursing in AU with both kinds of requirement found 20 courses in 147 ms, page size 20.
  - anon cannot execute either function.
- G3 75/48, drift 0; locks 7,585; active cron 136; head `20261129080000`; US$0.
- TEST-REGISTER regenerated: s1213, s1214 and three other lanes' specs now on main added.

**S2-Build, 26 Nov 2026 12:25 AEDT: s1213 live (Pilot #1654, migration renumbered to `20261129070000` above another lane's `20261129061000`; history md5 checked); s1214 portal course detail and entry requirements reads claimed and recorded before merge (migration `20261129080000`, branch `s2-s1214-portal-detail-aer`); Atlas brief 12:02 for S1-API-Frontend-Delivery.**
- **s1213:** the five background jobs carry the quiet-hours check live. The daytime read-back follows in the next entry.
- **s1214** adds read-only `portal` functions behind public wrappers. Each needs Viewer rank or above; anon is refused.
  - **`public.portal_course_detail_v1(p_course_id uuid)`:** one published-provider course in full. A course outside the portal scope answers not found (P0002). It returns:
    - the description and campuses;
    - every active fee row, plus the annual tuition;
    - upcoming intakes;
    - academic entry and English requirements;
    - the provider's QILT employment and salary figures for the course's cohort (UG, PGC or PGR);
    - the official page and when it was last checked.
  - **`public.portal_aer_list_v1(p_args jsonb)`:** pages of published-provider courses with their active academic and English requirements.
    - Filters: `q`, `country`, `source_country`, `level` (a code or its family, e.g. masters), `provider_id`, and `has` (academic, english, both or any). Malformed fields are ignored.
    - Page size: new setting `portal.aer_page_size` (20).
    - No active entry requirement records a qualification country yet, so `source_country` also returns requirements that name no country, since those apply to everyone.
- **Coverage today:** 22,286 of 34,362 portal courses carry a requirement (10,634 academic, 21,063 English).
- **Rehearsed:**
  - Master of Nursing Practice detail in 21 to 51 ms, with 2 entry requirements, 1 English requirement, 4 fees, 2 intakes and 7 outcome figures.
  - The list: masters nursing in AU found 55 courses in 78 ms; the unfiltered list took 0.37 s.
- G3 75/48; locks 7,585; active cron 138; no job; US$0.

**S2-Build, 26 Nov 2026 12:20 AEDT: s1213 daytime quiet hours claimed and recorded before merge (migration `20261129060000`, branch `s2-s1213-quiet-hours`); Atlas brief 11:59, Platform Admin approval.**
- **Measured** (cron run history, last 24 hours): 363,920 job-seconds a day, 177,899 of them between 08:00 and 20:00 Melbourne time. Database at CPU 78% and disk 79%.
- **The five heaviest direct background jobs**, 95,352 job-seconds a day (about 47,700 of them by day), serve no screen:
  - coverage-ai-match-prepare: 28,216 s
  - fee-reader: 27,581 s
  - scholarship-ai-extract: 14,203 s
  - course-description-machine: 13,498 s
  - provider-description-read: 11,854 s
- **Change:** each job's own command now checks `security.quiet_hours_open_v1(job)`.
  - The jobs do no work from 08:00 to 20:00 Melbourne time, so daylight saving needs no change, and run exactly as before at night.
  - The settings `pipeline.quiet_hours.enabled`, `start_hour`, `end_hour` and `jobs` are changed on Settings › Pipeline settings › Scheduling, with a reason.
  - No job is added, removed, activated or deactivated: active cron jobs stay at 138.
- **Kept all day:**
  - website-sync-check and zoho-sync-check, the change feeds the website and Zoho read;
  - admin-jobs (Task manager);
  - the rollup and admission-rule dispatchers;
  - every light handler.
- **Rehearsed:** the commands are gated, a held run returns in 1 ms, and the gate is closed at noon and open at 23:00.
- **Effect on owning lanes** (S2-CF, Scholarships, Descriptions): these jobs, and on-demand items queued for them, now work overnight only. The Platform Admin can lift the hold on Settings.
- G3 75/48; locks 7,585; US$0.

**S2-Build, 26 Nov 2026 11:45 AEDT: s1212 live (Pilot #1653, migration `20261129050000`, history md5 checked): the portal meaning step reads the full-vector index again; s1211's other speed-ups stay.**
- **Live read-back** (the live search and an s1181 copy run turn about, at the same moments): same totals, chips, near misses and top 20 on every phrase.
  - Bachelor of Nursing in Melbourne under $40,000: 0.18 to 0.24 s (s1181 0.44 to 1.12 s).
  - accounting in Brisbane: 0.54 to 0.87 s (s1181 0.74 to 1.27 s).
  - Master of Nursing in Victoria warm: 0.15 s (s1181 0.16 s).
  - nursing: within the load noise of s1181.
- `portal_search.meaning_index` = full. Five phrases are cached, and all four Dashboard examples rank by meaning.
- G3 75/48, drift 0; locks 7,585; active cron 138; head `20261129050000`.
- Portal embedding spend since 11:00 is US$0.00044. That covers the pre-warm requests and the queued course vectors that ride along with each request.
- TEST-REGISTER regenerated: s1211, s1212 and s3-witt-source-recovery added; s1195, from a pending branch, kept.
- The 11:50 timestamps in the 11:25 record were corrected to 11:25.

**S2-Build, 26 Nov 2026 11:25 AEDT: s1211 live (Pilot #1651, migration `20261129040000`, history md5 checked); s1212 claimed and recorded before merge (migration `20261129050000`, branch `s2-s1212-portal-meaning-full`).**
- **s1211 live read-back** (the live search and an s1181 copy run in turn, three times each, at the same moments):
  - City searches are faster: Bachelor of Nursing in Melbourne under $40,000 0.40 to 0.61 s (s1181 0.72 to 1.03 s); accounting in Brisbane 0.47 to 0.58 s (0.82 to 1.00 s).
  - The compact one-bit meaning index did not hold its gain. The scheduled pipeline runs about 13,500 job-seconds an hour, with 29 to 41 job runs overlapping each minute, and the 16 MB index was pushed out of memory within 15 minutes (a cold search read 3,146 blocks against 2,302).
  - Warm meaning searches were 60 to 110 ms slower, and one course moved across the meaning threshold (Master of Data Science: 60 against 61).
- **The four Dashboard example searches were pre-warmed live:** five typed phrases are now cached, and each example ranks by meaning.
- **s1212** puts the meaning step back on the full-vector index by default, through the new setting `portal_search.meaning_index` (full or compact). The compact index stays as the second choice; nothing is dropped. Every other s1211 change stays.
- **Rehearsed against s1181:** same totals, chips, near misses and top 20.
  - City searches 0.21 to 0.42 s (s1181 0.40 to 0.80 s).
  - Master of Nursing in Victoria 0.26 to 0.33 s warm (0.35 to 0.37 s).
  - "nursing" about 25 ms slower.
- **Search time on this database depends mostly on the scheduled pipeline's load:** the same warm search took 0.15 s at one moment and 6 s at another. Written into the plan as a Platform Admin decision: compute size, or keeping the heaviest per-minute jobs off UAT hours.
- G3 75/48, drift 0; locks 7,585; active cron 138 (s1211 and s1212 add none); US$0.00 for s1211 and s1212 (pre-warm about 20 tokens, under US$0.000001).

**S2-Build, 26 Nov 2026 11:00 AEDT: s1211 portal course search latency claimed and recorded before merge (migration `20261129040000`, branch `s2-s1211-portal-search-latency`); Atlas brief 09:30 (Platform Admin UAT: search slow).**
- **Measured live (rolled back), each step timed inside the search:**
  - UAT calls at 08:45 took 0.3 to 3.9 s.
  - A first search on a new database session took 1.96 s; the same search warm took 0.13 s.
  - 1.94 s of that was the meaning step reading the 255 MB full-vector index from disk (about 2,000 blocks; shared memory is 1 GB).
  - A city search read every course campus three times (55,922 rows each) and every course (44,743).
  - Only one typed phrase was cached, because meanings were kept for 24 hours.
  - A phrase not yet embedded never waits: its vector is fetched in the background (about 1 s), and that search ranks by words.
- **Fix:**
  - A 16 MB one-bit meaning index (`search.course_embeddings_bq_hnsw_idx`) gives 300 candidates, which are scored exactly (new setting `portal_search.topic_vector_candidates`).
  - City and filter steps read the topic's courses by key; countries and levels come through their indexes.
  - `portal_search.query_cache_hours` goes from 24 to 720, and each use renews a cached phrase.
  - The Dashboard example searches are a setting (`portal_search.prewarm_phrases`, held equal to EXAMPLE_PROMPTS by spec s1211) and are pre-warmed when the change is applied.
- **Rehearsed against s1181:** same totals, chips and near misses on every phrase.
  - Master of Nursing in Victoria: 0.16 s (s1181 1.52 s cold).
  - City searches: 0.2 to 0.48 s (s1181 0.38 to 1.05 s).
  - First search on a new session: 0.27 s.
  - The whole migration runs in 38 s.
- G3 75/48 untouched; locks 7,585; no cron added; spend is US$0.00 (pre-warm about 20 tokens, under US$0.000001). The full-vector index stays, because `search.course_candidates_v1` reads it.

**S2-Build, 26 Nov 2026 09:00 AEDT: s1210 Portal Release 2 proposals layer live (Pilot #1646, migration `20261129003000`); read back as signed-in Counsellors.**
- **Live read-back (through the deployed public functions, two real Counsellors, rolled back):**
  - `save` as Counsellor 1 created v1, `SS-000001`, with the server course snapshot (fee held).
  - `get` as Counsellor 2 showed Counsellor 1 in `others_recent`, limits 12 courses and a 15-minute window.
  - Counsellor 2 saved on base 1 to make v2.
  - Counsellor 1's save on the stale base 1 answered `saved_after_other_edit`: current 2, changes "Message to the student", nothing written.
  - `refresh` gave 0 changes, with `built_at` set.
  - `list` (mine, by reference) gave total 1, page size 20 and the facet counts.
  - `get` gave v2 with 2 versions and `expires_at` 12 months out.
- G3 75/48, drift 0; locks 7,585; active cron 136 (s1210 adds none); anon has no execute; US$0.
- The Release 2 screens (s1200 to s1202) now have their functions; the Platform Admin can run the proposal UAT.
- TEST-REGISTER regenerated: s1210 added, with s1172 and s1200 to s1202 now on Pilot main.
- Leftover: the superseded branch `s2-s1182-portal-proposals` (never merged); the session proxy refuses branch deletion (HTTP 403).

**S2-Build, 26 Nov 2026 08:25 AEDT: s1210 Portal Release 2 proposals layer recorded before merge (Pilot branch `s2-s1210-portal-proposals`, migration `20261129003000`).**
- **What:** the database layer the live Release 2 screens (Pilot #1645, s1200 to s1202) are waiting for.
  - Tables:
    - `pipeline.portal_proposals`: student_ref, given name and family initial, plus academic facts; statuses draft, ready, sent, accepted and archived; archived_at/by/reason; expires_at.
    - `pipeline.portal_proposal_versions`: append only, with last_editor_id and saved_after_other_edit.
    - `pipeline.portal_activity` and `pipeline.portal_user_prefs`.
  - Row level security is on, with no table privilege granted.
  - Contract functions with one `p_args jsonb`: `public.portal_proposal_list_v1`, `get_v1`, `save_v1` and `refresh_v1`, plus `portal_proposal_archive_v1`; all Counsellor and above.
  - `portal_activity_touch_v1`, `portal_activity_list_v1` and `portal_prefs_save_v1`: Viewer and above. Anon has no execute.
  - Eleven portal settings: course, message, note and "why" limits; soft-lock 15 minutes; page size 20; retention 12 months; resume items; themes; default steps and documents.
- **Platform Admin decisions (26 Nov 07:30, asked because the 07:01 brief and the screens' 07:15 contract differed):**
  - the contract's functions on the brief's tables;
  - the student record may hold academic facts (country of education, qualification, result, English result, destination, preferred intake, budget), with identity kept to reference, given name and initial;
  - a save on an older version writes nothing unless forced;
  - `ready` is a status.
  - The 07:37 brief confirmed the contract alignment and set 12-month retention.
- **Behaviour:**
  - The server builds every course snapshot from live rows: fee, length, delivery, place, next intake, entry, English and international scholarships.
  - An ordinary save keeps the snapshots already held. Only refresh `accept` (or a new or duplicated proposal) takes live values, and `keep` clears the notice until values move again.
  - `needs_refresh` watches fee, intake and availability.
  - Archive is a save with status archived (default reason) or `portal_proposal_archive_v1` with a reason; restore is a save with another status. Nothing is deleted. Removing expired or privacy-requested proposals is a Platform Admin paste file.
- **Rehearsed on live data, rolled back, acting as real users** (a temporary Viewer, two Counsellors, an unassigned sign-in): every contract path behaves as specified, including the clash with and without force, the kept snapshot, refresh keep and accept, duplicate, ready and sent, archive and restore, paging and facets, append-only enforcement and access refusals. G3 75/48; locks 7,585; cron 136 (s1210 adds none); US$0.
- **The superseded s1182 branch** (built to the 07:01 brief before the screens' contract was known) was never merged or claimed.

**S2-Build, 26 Nov 2026 05:45 AEDT: s1181 portal search hardening live (Pilot #1637, migration `20261128105000`); read back as a signed-in Counsellor.**
- **Live read-back (through `public.portal_course_search_v1` with a real rank-2 user's identity, rolled back):** every spelling of "Master of Nursing in Victoria" (extra, leading or trailing spaces, upper case, a tab, a non-breaking space, a comma and a full stop) returns the same 21 courses, ranked by meaning, chips Victoria / Master / Nursing.
  - Each took 0.54 to 0.59 s; the first, cold search took 2.7 s including the sign-in setup.
  - "  bachelor   of nursing   in   new  south  wales  " returns 52 in 0.75 s.
  - "grad dip education queensland" returns 75 (Graduate Diploma) in 1.4 s.
  - "Bachelor of Nursing in Melbourne under $40,000 per year" returns 6 in 1.3 s.
  - "Master of Data Science with internship in Sydney or Brisbane" returns 58 in 1.3 s.
  - A blank search and "!!!" return no courses in 0.1 s.
  - The three settings are live (200 / 8 / 100), and the function body is the new one.
- G3 75/48, drift 0; locks 7,585; active cron 138 (s1181 adds none); s1181 spends US$0 (US$0.31 across all lanes today at 05:40).
- TEST-REGISTER regenerated: the s1181 spec is added; S1-RM-Design's s1171 is listed now that it is on Pilot main; S1-Build's pending s1157 row is kept.

**S2-Build, 26 Nov 2026 05:10 AEDT: s1181 portal search hardening recorded before merge (Pilot branch `s2-s1181-search-hardening`, migration `20261128105000`).**
- **Bug (Platform Admin, live UAT 03:45):** "Master of  Nursing  in victoria" (extra spaces) showed "Something went wrong on our side". The request: make it idiot proof.
- **Root cause (Postgres log 03:41 to 03:43, SQLSTATE 57014, statement timeout, API limit 8 s):** the filter step of `catalogue.portal_course_search_v1` read every candidate course's stored vector one by one once the phrase's vector was cached (5,558 Master's courses; 10 to 15 s in a rolled-back run). The spaces were not the cause: every spelling understood Victoria / Master / Nursing, and all of them were slow. A failed search also rolls back its own request to embed a new phrase.
- **Fix:**
  1. Typed text and place names are folded one way (`security.portal_fold_v1`): case, accents, smart quotes, tabs, line breaks, non-breaking or zero-width spaces, punctuation and hyphens.
  2. Malformed request fields are ignored (countries, removed, relax, provider_id).
  3. The vector index is searched once (nearest `topic_vector_pool`). Topic words are matched through the text index once each. Filtering starts from the topic matches. Ranking is the shared ranker's fusion (k and weights from the `portal-default` profile) over the matches, and `search.course_candidates_v1` is no longer called.
  4. City names are matched in one query, and urban-area postcodes are treated as a set.
  5. A search with nothing to go on returns no courses at once.
  6. "grad dip", "grad cert", "adv dip" and "assoc degree" read as study levels.
  7. Each topic word is kept once.
  8. A typed country outside Study in matches nothing (it was read as every country).
  9. Three G2 settings: `portal_search.query_max_chars` 200, `topic_max_words` 8, `topic_vector_pool` 100.
- **Rehearsed on live data, rolled back:**
  - 30 messy inputs (extra and leading spaces, tabs, line breaks, invisible spaces, upper case, punctuation, hyphens, accents, emoji, SQL-like text, a 2,400-character query, empty and stopword-only) gave no error, in 0.03 to 1.55 s (the cold first search). Before the fix: 10 to 15 s.
  - 20 malformed request shapes gave no error.
  - "Master of  Nursing  in victoria" returns 21, ranked by meaning; "  bachelor   of nursing   in   new  south  wales  " returns 52; "grad dip education queensland" returns 75 (Graduate Diploma).
- **Numbering:** version `20261128105000` is between main (`20261128100000`) and S1-RM-Design's open s1171 (`20261128110000`). Guarded by the s1153 body checksum `2ab79d9e`. G3, locks and cron are checked in the migration; US$0.
- **Running build document:** created at the Platform Admin's request (03:59) as `docs/platform/STUDYSEARCH-PORTAL-BUILD-DOCUMENT.md`, mirrored to Drive `M3 > Portal`, and updated at every delivery checkpoint until acceptance.

**S2-Build, 26 Nov 2026 00:25 AEDT: s1180 portal search hotfix live (Pilot #1633, migration `20261128075000`, history md5 `e53c27e4`); read back as a signed-in Counsellor.**
- **Live read-back (00:17, through `public.portal_course_search_v1` with a real rank-2 user's identity, rolled back):** "Master of Nursing in Victoria" and "Master of Nursing  in Victoria" each return 20 exact (21 in total), ranked by meaning, chips Victoria / Master / Nursing. Federation University Master of Nursing, Monash Master of Nursing Practice and La Trobe Master of Nursing come first. "Master of Data Science in Sydney" returns 20 of 252, ranked by words (no cached vector), chips Sydney / Master / Data Science. The live ranker carries the qualified CTEs.
- **Postgres log:** the last real portal error was 22:51 (SQLSTATE 42702); there have been none since the deploy.
- **Numbering:** the version moved from `20261128055000` to `20261128065000` to `20261128075000` while S1-RM-Design merged s1167 (`060000`) and s1168 (`070000`). It stays below S1-RM-Design's pending s1169 (`080000`).
- G3 75/48, drift 0; locks 7,585; active cron 136 (two jobs switched off by another lane at 23:10; s1180 changes none); AI spend today US$0.00. TEST-REGISTER regenerated (s1180 spec added, 2 tests).

**S2-Build, 25 Nov 2026 23:35 AEDT: s1180 portal search hotfix recorded before merge (Pilot branch `s2-s1180-portal-hybrid-fix`; migration renumbered to `20261128075000` at merge).**
- **Bug (Platform Admin, live UAT 22:53):** "Master of Nursing in Victoria" on the portal Courses screen showed "Something went wrong on our side".
- **Root cause (Postgres log, SQLSTATE 42702):** `search.course_candidates_v1` raised `column reference "course_id" is ambiguous` at line 68. Its hybrid / vector branch selects a bare `course_id` in the `fts` and `vec` CTEs, which clashes with the function's own `course_id` output column, so that branch had never run. The portal search asks for hybrid only once a phrase's query vector is cached. The first search of this phrase cached it at 22:50, and every later search of it failed. Phrases with no cached vector (the s1153 smoke tests) run keyword only, which is why it was not seen. The state ("Victoria") and the double space are not involved, and the screen sends the right payload.
- **Fix:** the two CTEs qualify `course_id` with their source alias, as the keyword branch already does. Every other line is the live definition byte for byte, and the replace runs only if the live checksum is `cea85208`. Only the portal calls this function: `api.zoho_course_candidates_v1` ranks with its own query, and it is not in the 75/48 frozen baseline (both checked in the migration).
- **Numbering:** s1170 to s1179 and versions 20261128100000 to 20261128190000 were reserved by S1-RM-Design at 23:12, so this is s1180 with version 20261128055000: above main's head (20261128050000) and below S1-RM-Design's pending 20261128060000 onwards, so it blocks none of them.
- **Rehearsed on live data, rolled back:** both Victoria queries return 20 exact (21 in total) ranked by meaning, led by Federation, Monash and La Trobe Master of Nursing courses. "Master of Data Science in Sydney" returns 20 of 252, ranked by words. G3 75/48, locks and cron are checked by the migration (cron 138); US$0.

**S2-Build, 25 Nov 2026 22:45 AEDT: s1153 scope decided; Release 1 search ready for UAT.**
- **Platform Admin decision (25 Nov 2026 22:43):** portal search keeps the published-provider scope of the shared search documents: 34,362 courses. The document builder (`search.refresh_course_base_v3`, rule v2.15.236) and the 1,690 courses at the 261 unpublished (1,672) or archived (18) providers stay as they are. A provider's courses enter the index automatically when the provider is published. Website search and the frozen Zoho course matching are unaffected, and there is no added spend.
- No further migration or code change from S2-Build for s1153. Release 1 search is ready for live UAT on `studysearch-portal.techm.workers.dev`.

**S2-Build, 25 Nov 2026 20:45 AEDT: s1153 embed batch follow-up live (Pilot #1622, migration `20261127130000`); portal backfill complete.**
- **Embedded:** 34,362 of 34,362 search documents have a `portal-default` vector (`openai/text-embedding-3-small`, 1,536 dimensions), each matching its document's current semantic text. The website and Zoho profiles hold no portal vectors. With batches of 25, no write timed out after 20:20, and the queue emptied at 20:27.
- **Spend:** 508 answered calls, 2,577,857 tokens, US$0.051567. 36 calls failed (HTTP time-outs while writing at batch 150) at US$0. The 1,050 job rows marked failed were re-queued and are all embedded. Today's spend across all lanes was US$3.61 at 20:40, inside US$5.
- **Correction to the 20:15 entry:** the refresh processed all 1,690 requests (`rows 0, changed 0`) and built no documents. The document builder (`search.refresh_course_base_v3`) keeps only courses whose provider is published and active (v2.15.236, Feature 4: "an unpublished or archived provider's courses leave search"). The 1,690 courses belong to 261 such providers: 1,672 courses at active providers that are not published, and 18 at archived providers. The portal search reads the same documents, so it does not return these courses, and none has a vector. That gives 34,362 of 36,052 active courses. The design doc says Counsellors search all active courses. Reaching 36,052 would mean letting these providers' courses into `search.course_documents`, which the frozen `api.zoho_course_candidates_v1` and website search also read, or giving the portal its own document source. This is a Platform Admin decision; nothing was changed.
- **Ranking:** a phrase ranks by meaning once its vector is cached (`portal:` keys in `search.query_embedding_cache`, 24 h); none is cached yet, because the smoke tests were rolled back.
- G3 75/48, drift 0; locks 7,585; active cron 138 (s1153 added none; the lane runs on the existing dispatcher).

**S2-Build, 25 Nov 2026 20:15 AEDT: s1153 live (Pilot #1616, merged 18:51; migration history md5 `e7beb2be`); follow-up s1153 embed batch recorded before merge.**
- **Gateway rule:** during review the embedding call moved from a separate edge function into `coverage-sweep` as mode `portal_search_embed` (worker v1.0.46), because only the worker may call OpenRouter (Platform Admin 13 Nov 2026; spec `cf-247-ai-models-services-contract`). No edge function was added.
- **Live smoke (rolled back, 19:10):** "Master of Data Science with internship in Sydney or Brisbane" gives chips Brisbane / Sydney, Master, Data Science Internship, 58 exact matches, led by QUT, CDU and Sydney. "Bachelor of Nursing in Melbourne under $40,000 per year" gives 6 exact matches: ACU Fitzroy A$39,672 and IHM North Melbourne A$20,000 first. No errors. The public entry refuses a caller who is not signed in. Both rank by words until a phrase is searched for real and its vector is cached.
- **Backfill:** 21,004 of 34,362 search documents were embedded between 18:51 and 19:33 (1.6 million tokens, US$0.032; about 79 tokens a course), with no vectors on the website or Zoho profiles. Then every write of 150 vectors timed out as the HNSW index grew (29 calls). 900 jobs were marked failed after 3 tries; they are re-queued automatically. Follow-up migration `20261127130000` sets `portal_search.embed_batch` to 25 (rehearsed).
- **Not yet:** the 1,690 active courses without a search document wait on the existing refresh (`search-refresh-requested`) and are embedded by the trigger when built. "36,052 embedded" is reached only once the refresh builds them. G3 75/48; locks 7,585; active cron 136 (none added).

## 1 Dec 2026 20:10 AEDT — S1-RM-Design: s1513, v3 calls were not logged, so Settings › API usage showed v3 as unused

The Platform Admin reported that Settings › API usage shows `website_developer_v3` as "Active, 0 / 0, Never" while the website developer is using it.

- **Cause, read live.** The v3 calls succeed, but none is logged.
  - The rate windows hold 170 calls by `website_developer_v3` (and 24 by `website_developer_v2`) between 30 Nov 19:30 and 1 Dec 18:31 AEDT.
  - `pipeline.api_request_log_v1` (s935) writes its text request id into `pipeline.api_requests.request_id`, which is a uuid column. Every insert fails with 42804, and the v3 functions ignore log failures by design, so the calls answer normally.
  - `pipeline.api_requests` has never held a v3 row (website or Zoho). Before s951 the log was unreachable (406); since s951 it fails on the type.
- **Fix: Pilot migration `20261210140000` (s1513), live on deploy.**
  - The log casts the request id to uuid (a value that is not a uuid is kept as null instead of failing the row) and the byte count to the integer column. Nothing else in the function changes; the change is guarded by the md5 read live (`c9ac255d`).
  - The post-check makes the edge function's own call in a sub-transaction that is always rolled back; nothing is kept or deleted.
  - Rehearsed live (rolled back): both rows written, none left. G3 stays at 75 functions and 48 relations; no key changed.
  - Spec s1513 guards it.
- **Not recoverable:** past v3 calls were never written, so the usage figures start from the deploy. The rate windows hold only about a day.

**S1-RM-Design, 1 Dec 2026 20:40 AEDT: s1513 live and read back.** Pilot #1846 merged after admin #1500; Deploy on merge 46607799252 passed; live head `20261210140000`; `pipeline.api_request_log_v1` md5 `b82886f7` (as rehearsed, run 46606307781). The website's 20:30 AEDT sync was logged: 10 of 10 calls (`sync_delta` 1, `providers` 3, `scholarships` 3, `search` 3; all 200; every row has its request id), matching the rate window. Settings › API usage read (`security.api_usage_versions_v1`): `website_developer_v3` 10 calls in 24 h, 0 errors, p95 3,959 ms, last used 1 Dec 20:30:57 AEDT. G3 75/48.

- **S1-Build, 2 Dec 2026 23:10 AEDT: capture-once retrofit. Containment proof done; R1+R2 (s1540) in release (Pilot #1874)** (Platform Admin prompt run 22:35 AEDT; record `docs/platform/2026-12-02-capture-once-retrofit.md`).
  - **Baseline:** every job resumed at 21:58 (139 active cron jobs, 28 lanes). At 22:40 the Platform Admin chose to let the Firecrawl `find_page` task continue (1,757 of 5,215 pages done; 94 found).
  - **Spend since 21:19:**
    - Firecrawl: 1,625 calls, 1,716 credits (1,606 calls `find_page`). Today's total is 4,333 credits against the 4,000 daily budget.
    - OpenRouter: about US$0.005.
  - **Containment lever:** `svc_fc_spend` refuses every spend once `firecrawl.daily_budget_total = 0`, on-demand included, and Task manager runs stop at their next batch.
    - Not held by it: the 27 Firecrawl Monitors (weekly cap 160 credits; next run Monday 03:17), and Adapter Studio capture and probe (person-clicked).
    - The `course-link-search` database send is dormant (`send_via = worker`).
  - **Tasks:** cancel the stuck provider fill task (Australian National Education Institute, since 06:45). The other 11 are acquisition, kept by the Platform Admin's decision.
  - **R1+R2 (s1540, migration `20261212061000`, worker v1.0.87):**
    - `pipeline.evidence_audience_signals` holds the detected signal per stored capture. `audience_proof` stays `unknown`, guarded so only a qualified recipe can set it.
    - Lane `audience-stamp` runs on the existing dispatcher (no new cron): stored copies only, no fetch, no model, US$0.
    - It is a keyed table rather than columns on `pipeline.evidence_artifacts`, because the rollup-scheduler's back-to-back reads stopped three rehearsals on the lock.
    - Rolled-back rehearsal passed: 29,375 captures (AU 20,885, NZ 5,007, CA 3,483).
  - **R4 first cut:** 6,788 active courses with no stored page (AU 4,876, NZ 1,537, CA 375). The first slice proposed for approval is the 1,776 bound pages with no stored copy, about 1,776 credits.
  - **Blockers:**
    - `HELD:PLATFORM_ADMIN_DECISION` 1 (containment lever)
    - `HELD:BUDGET_GATE` 1 (R5 first slice)
    - `HELD:LANE_AGREEMENT` 1 (R6 with S2-Build)
    - `CANCEL_RECOMMENDED` 1 (stuck provider fill task)
  - **Consumer API:** 75/48, no drift (22:26). s1540 touches no G3 object.

- **S1-Build, 2 Dec 2026 23:15 AEDT: s1540 live (Pilot #1874, head `20261212061000`, worker v1.0.87). Capture-once R1+R2 acceptance: PASS.**
  - **Release:** admin #1538 merged first; #1874 merged at 23:08. Deploy on merge, Security gates and Deployed UAT passed.
  - **Acceptance run (23:10 to 23:13):** lane `audience-stamp` succeeded. 292 captures stamped, 0 unreadable. Detector `audience-signals-s1298-v1`.
  - **First report (23:12, 174 stamped):**
    - AU: toggle 53, international 31, none 29, mixed 14, domestic 1.
    - NZ: toggle 12, international 9, mixed 6, domestic 2.
    - CA: international 6, mixed 5, toggle 4, none 2.
    - Not yet stamped (counted as unknown): 29,198.
    - Proof: `unknown` for all 29,372.
  - **Rate:** about 120 copies a minute, so the 29,372 stored captures are stamped in about 4 hours. A run every 2 minutes overlaps the last one slightly; a repeat stamp writes the same result.
  - **Consumer API:** 75/48, no drift (23:12).
  - **Open:**
    - Containment lever (Platform Admin).
    - R5 first slice approval: 1,776 bound pages, about 1,776 credits.
    - R3 recipes (after the stamp counts settle).
    - R6 interface with S2-Build.
    - Cancel the stuck provider fill task.

- **S1-Build, 2 Dec 2026 23:45 AEDT: P0 intake recovery. WP0 live baseline done; s1541 (folded cron rows retiring) in release** (assignment issued 23:20 AEDT, lodged in `docs/platform/intakes-absence-ladder/`). Live reads were made through the rolled-back dry-run workflow (probe branch `s1-build-s1541-wp0-probe`, never merged).
  - **a. Baseline:**
    - Head `20261212061000`. G3 75/48, no drift. Manual locks 7,589. Layer 4 pending 1,976.
    - Cron: 139 active against the 136 checkpoint.
      - 2 are `fee-reader` and `fid-det-sweep`, folded into lanes by s1538 but switched on again by the Platform Admin's area resumes at about 21:58. `security.admin_automation_control_v1` skips only retiring or retired register rows (UR-07), and s1538 left both rows 'active'. They ran twice a minute (cron and lane).
      - 3 are the self-pausing idle jobs (`boost-extract`, `coverage-read`, `coverage-read-2`).
      - **s1541** marks both folded jobs retiring (replaced by their lanes) and switches them off: 139 to 137 (rehearsal md5 `efe68f0f`). Unschedule paste `PASTE-20261216-s1541-folded-cron-unschedule.sql`.
  - **b. Live-only objects (governance gap, no migration in git):**
    - `security.semester_intake_plan_v1(uuid)` (md5 `0941f2b7f4dc8a1ac3d6307159c16e1f`)
    - `public.admin_automation_control` and `security.admin_automation_control_v1` (md5 `116a1ed69647c05c05223c273cb96684`)
    - tables `pipeline.course_intake_date_events`, `pipeline.calendar_reread_state` and `pipeline.calendar_qualify_runs`
    - The `calendar_extraction` handoff therefore names a live function, but `pipeline.intake_evidence_events` has never held a `calendar_extraction` event (1 event in total, a `blanket_rule`).
  - **c. Fence effect (s1538):**
    - `pipeline.mdg_fence_events` holds 0 events; there is no STALE_CLAIM.
    - Filled date events stopped at 11:26 AEDT, ten hours before s1538. In the 48 hours to 23:30 AEDT: 187 filled, 3,576 skipped, 1,946 nothing new.
    - `intake-dates-apply` and `coverage-admit-intakes` run live from the admission-rule-runner (hourly at :26, and every 10 minutes).
    - Last 12 hours of skips: 113 "the course page names no study period of the calendar (month only)" and 35 "page not proved to be the course's own (E16)".
    - Filled by rule in 48 hours: `calendar-v3` 137, `calendar-v3-nearest-start` 37, `page-date-v1` 12.
  - **d. Calendar route:**
    - No cron (`calendar-reread` off) and no lane: the stored re-read runs on demand only.
    - Re-read states: read_by_ai 313, no_dates 146, sent_to_ai 40 (unchanged since 13 Nov, reader calendar-v2.4), dated_by_parser 29, waiting 1.
    - `central.calendar_qualify_main_teaching` = 1 (on). `calendar_qualify_runs`: 91 runs, the last on 29 Nov at 19:35.
    - `policy-auto-approve` runs live every 10 minutes (last: 12 refused, 0 approved).
  - **e. Blocked `HELD:BUDGET_GATE`: 588 providers** (the audit read 572):
    - 579 are tier 2 or 3 with no stored calendar or English source (tier 2: 175, tier 3: 404). This is tier policy, not budget.
    - 8 have a stored calendar (tier 2: 1, tier 3: 7) and should have been read: a defect for WP2 and WP3.
    - 1 has an English source only.
    - Source policy narrow: 189. Queued resource_blocked: 59.
  - **Coverage baseline (23:20):** 36,163 active courses and 3,408 dated, both matching the audit. Future-dated (3,401) and any intake (13,777) are the audit's figures; they were not re-read here.

- **S1-Build, 3 Dec 2026 01:35 AEDT: P0 intake recovery. s1541 live; s1542 (WP1 to WP3, WP5) in release** (decisions: `docs/platform/intakes-absence-ladder/2026-12-03-p0-intake-recovery-design-decisions.md`).
  - **s1541 live:** Pilot #1875 merged at 00:03 (head `20261212064000`); Deploy on merge, Security gates and Deployed UAT passed.
    - Read-back at 00:08: 137 active cron jobs. `fee-reader` and `fid-det-sweep` cron rows are off and marked retiring; their lanes ran at 00:07 and 00:08.
    - Locks 7,589. G3 75/48, no drift.
  - **WP0 correction:** the objects reported as live-only at 23:45 are defined in `supabase/migrations-archive/`. No live-only object was found. Their live definitions were not compared byte for byte with the archived files.
  - **WP0 root cause:**
    - The date planner is driven by each intake's inputs fingerprint. Over its next 2,000 candidates it returns 0 rows: no input has changed since 11:26 AEDT on 2 Dec.
    - The fence is not the cause (0 events).
    - Calendar qualification is on, with 135 intake calendar proposals (93 providers) held, each with a recorded reason.
    - The stored re-read had no recurring route, and 40 re-reads were stuck at `sent_to_ai` from 13 Nov.
  - **s1542 (migration `20261212066000`, rehearsal md5 `877ea83f`):**
    - Lane `calendar-reread`: the retiring cron command byte for byte, hourly, change-gated by `svc_calendar_reread_next_v2`. No new cron.
    - Stuck AI re-reads are read again from the stored copy.
    - Evidence selector: intake calendars only, verified edition first, unchanged input skipped.
    - `HELD:BUDGET_GATE` is typed: tier 2/3 becomes `HELD:TIER_POLICY`, released only when a stored calendar appears; tier 0/1 becomes a next-day retry. All 588 existing rows are reclassified with no state change.
    - Coverage read model `security.intake_coverage_v1` and `public.admin_intake_coverage_v1`, with checkpoint cohort `p0-2026-12-02`.
    - Self-tests INT-P0-03, 04, 06, 07, 08 and 10 passed in the rehearsal (rolled back).
  - **Baseline (checkpoint `p0-2026-12-02`, 36,163 active AU/NZ/CA courses):**
    - Any intake: 13,777 (38.10%).
    - Dated: 3,408 (9.42%).
    - Future-dated: 3,401 (9.40%).
    - Intake rows: 32,169 active, 26,344 with no date.
  - **DECISION REQUIRED:** the 135 held calendars. Recommended: review the 2027 and 2028 held calendars on Course start rules.
  - **Next:**
    - s1542 deploy and acceptance. Run now on an eligible cohort; BLOCKED if the planner still has no due work.
    - Delivered-slice mock-up of Data Delivery › Intakes.

- **S1-Build, 3 Dec 2026 01:10 AEDT: overnight build Stage 0. s1542 live (acceptance BLOCKED: no eligible cohort); s1543 (one route per folded job; bounded audience-stamp pick) in release.**
  - **s1542 live:** Pilot #1876 merged at 00:51 (head `20261212066000`). Deploy on merge, Security gates and Deployed UAT passed.
    - Read-back at 01:00: the tick runs the new code (40 stuck re-reads woken, 0 holds released). Holds are `HELD:TIER_POLICY` 588, source policy narrow 189, resource_blocked 50.
    - Re-reads waiting: 41, for lane `calendar-reread`'s first run at 01:41.
    - Coverage model live: dated 3,408 / 36,163 (9.42%); checkpoint cohort 36,163.
    - Cron 137. Locks 7,589. G3 75/48, no drift.
  - **s1542 acceptance verdict: BLOCKED.** The date planner has no due work (0 of its next 2,000 candidates at 00:20), so no eligible cohort exists for a governed Run now. Eligible work appears when the re-read lane produces new dated calendars that are approved, or when the Platform Admin approves held calendars (decision list).
  - **s1543 (migration `20261212068000`, rehearsal md5 `b27c3f26`):**
    - Automations area and single resume refuse a job a live lane or admission rule carries.
    - Lane `fold-guard` (every minute, existing dispatcher, no cron) switches off any such cron row from the other nine switch-on paths and records it. At rehearsal it would switch off none of the 137 active rows.
    - Negative resume-path proof: fee-reader switched on inside a rolled-back block is switched off by the guard.
    - `svc_audience_stamp_next_v1` takes its batch through an anti-join (three timeouts on the s1540 whole-set sort, M3 00:06).
    - `tmp-fc-probe-20261202` is on the fixed retired list, for deletion by the Deploy edge functions workflow (Platform Admin exception 2 Dec 23:55).
  - **Baseline (Stage 0, 00:45):**
    - Firecrawl: 46,625 of 100,000 left (period ends 8 Dec 12:04 AEDT); burn about 2,900 credits an hour from the find_page run (HELD: pause it).
    - AI: US$0.65 today against US$10.
    - Storage: evidence 24.3 GB, adapter captures 7.95 GB.
  - **Correction (assignment §4 I4):** `central.calendar_qualify_main_teaching` is 1, not 0. 135 calendar proposals (93 providers) are held by the rule with recorded reasons.

- **S1-Build, 3 Dec 2026 01:30 AEDT: overnight build. Stage 0 done; s1543 live; Track W F7 (s1544, fee scope v2) in release.**
  - **s1543 live:** Pilot #1877 merged at 01:14 (head `20261212068000`). Deploy on merge, Security gates and Deployed UAT passed.
    - Read-back at 01:19: lane `fold-guard` runs every minute (switched off none). The audience stamp runs with no timeout (13,721 stamped).
    - Cron 137. Locks 7,589. G3 75/48, no drift.
  - **Stage 0.2a:** admin #1519 (V7.1-GDAM integration design and the Master Delta design) merged. V7.1 §6 corrected: s1533 is live (Pilot #1861). The stale s1533 and s1532 master plan rows give way to main's LIVE rows.
  - **Stage 0.3:** `tmp-fc-probe-20261202` deleted by Deploy edge functions run 46901335612 (fixed retired list, Platform Admin exception 2 Dec 23:55). It is gone from the live function list.
  - **s1544 (F7, migration `20261212070000`, rehearsal md5 `2c1d2c56`):**
    - Fee completeness scope v2 = fee type x audience x fee year x currency x basis. The capture trigger writes v2.
    - Regulatory totals (tuition, non_tuition, estimated_total_course_cost) are their own scopes.
    - The missing scope "provider_current_tuition, international, next Melbourne year" is seeded for every international-open course without it.
    - v1 rows leave the evaluation schedule (kept). No canonical fee change (checked).
    - Rehearsal counts for next-year provider tuition: covered AU 3,470, NZ 738, CA 129 = **4,337** (the assignment's all-active 2027 baseline). Missing (international-open): AU 22,221, CA 3,729, NZ 1,422 = 27,372, so 27,372 + 4,307 = **31,679** (the international-open denominator).

- **S1-Build, 3 Dec 2026 02:10 AEDT: overnight build Track W. s1544 live (F7); s1544b (F7 step 3, next-year seed) and s1545 (F2 and F3, fee writer) in release.**
  - **s1544 live:** Pilot #1878 merged at 01:58 (head `20261212070000`). Deploy on merge, Security gates and Deployed UAT passed.
    - The gate's dry run first hit the 60 s statement limit (57014). The canonical-fee guard now reads count, sum and last change, and the next-year seed moved to its own migration (s1544b), so each runs inside the limit. Rehearsal md5 `9224b1d3`.
    - Read-back (rolled-back probe, 02:03): the capture trigger is the v2 definition (md5 `ab4da8fe…`, was `1e491937…`). Fee completeness rows at scope v2 after the seed: 115,927.
  - **s1544b (F7 step 3, migration `20261212070500`, rehearsal md5 `913905f1`, passed against live s1544):**
    - Seeds "provider_current_tuition, international, next Melbourne year" (scope v2) as missing for every active course open to international students without it. Rolling year, never a written year.
    - A course with a manual tuition lock is seeded locked (not scheduled). No canonical fee change; locks, cron rows and G3 75/48 checked.
  - **s1545 (F2 and F3, migration `20261212072000`, rehearsal md5 `c9d02ab1`; worker v1.0.88):**
    - F2: the fee reader returns `international`, `domestic` or `not_stated`, and never assumes international. The writer holds a row with no proven audience as `audience_unproven`; it never defaults to international.
    - F3: when a page carries more than one fee year, the writer keeps one edition per course: next year first, then the current year, then a dated year, then an undated row. Editions are never mixed.
    - Guard: `svc_fee_ai_record` md5 `90a9bfb5…` before the replace.
  - **Tests:** `s1544` (narrowed to scope v2), `s1544b` and `s1545` added. Register regenerated: 1,315 specs, 5,706 tests.
  - **Live checks at 02:03:** cron 137 (none added). Locks 7,589. G3 75/48, no drift.

- **S1-Build, 3 Dec 2026 02:25 AEDT: overnight build Track W. s1544b live; s1545 in release; s1546 (F8, year-aware fee enqueue) recorded.**
  - **s1544b live:** Pilot #1879 merged at 02:18 (head `20261212070500`). Deploy on merge, Security gates and Deployed UAT passed. The next-year provider tuition scope (international) is now seeded as missing for international-open courses without it.
  - **s1545:** Pilot #1880 opened at 02:24 (labels `live-dry-run`, `automerge`).
  - **s1546 (F8, migration `20261212074000`, rehearsal md5 `74d4784e`):**
    - Found (rolled-back probes, 02:11 and 02:20): the fee page scan skipped any course with an active provider_current_tuition row of any year, so a course with only an older-year fee was never read again. 6,553 courses hold only an older year. The reader queue holds no queued work (done 6,441, failed 16).
    - Fix: only a fee for the next Melbourne year or later (or an undated fee) satisfies the course. The queue's own course and content check still stops the same stored page being read twice.
    - Expected effect: 518 older-year courses have a bound page showing an international fee; 413 of those pages hold content not yet read, and are queued at up to `fees.course_pages_per_tick` (40) a tick once the change gate next rescans (within `fees.course_pages_recheck_minutes`, 30). The other 105 need a new capture (Track C).
    - Guard: `fee_course_pages_enqueue_v1` md5 `a55128ad…` before the edit. Holds, Layer 4 pending, hidden providers and identity rules unchanged.
  - **Tests:** `s1546` added.

- **S1-Build, 3 Dec 2026 02:50 AEDT: overnight build Track W. s1545 live; s1546 in release; s1547 (fee exposure re-checks) recorded.**
  - **s1545 live:** Pilot #1880 merged at 02:43 (head `20261212072000`). Deploy on merge, Security gates and Deployed UAT passed.
    - Read-back (rolled-back probe, 02:48): `svc_fee_ai_record` md5 `912a8e8b…` (the rehearsed definition). The live worker is `coverage-sweep-worker-v1.0.88` (edge function version 420) and its schema holds `not_stated`.
    - Cron active 136. Locks 7,589. G3 75/48, no drift.
  - **s1546:** Pilot #1881 opened at 02:35 (labels `live-dry-run`, `automerge`).
  - **s1547 (exposure, D12; migration `20261212076000`, rehearsal md5 `bc667be8`):**
    - Exposure (admitted provider tuition values): F2 (no stated audience) 0; F3 (the admitting read held more than one fee year) 205; F4 (an adapter value replaced an AI value of the same year with a different amount) 7. Total 212, by provider: Canterbury 102, Otago 58, Victoria University 11, Selkirk College 7, Flinders 7, the rest 27.
    - The Swinburne fixtures (092703G, 098002K, 111769E) are adapter values, which `fee_admitted_recheck_v1` refuses. `security.fee_admitted_recheck_v2` is an md5-guarded copy of v1 (`79e49f4b…`) that also takes an adapter value; it raises the same person re-check item, so the existing decision applies.
    - `pipeline.fee_exposure_cohort` orders the work: Swinburne fixtures, then Victoria University, then F4, then F3. Up to `fees.exposure_recheck_max` (200, new setting) are tried.
    - Rehearsal outcome: 84 raised (3 fixtures, 2 F4, 79 F3); 116 not raised (the course has a manual value, or already has a re-check item); 15 listed for the Platform Admin.
    - Nothing canonical changes: a re-check item only asks a person.
  - **Tests:** `s1547` added.

- **S1-Build, 3 Dec 2026 03:30 AEDT: overnight build Track W. s1546 and s1547 live; s1548 (F4) and s1549 (F6) recorded.**
  - **s1546 live:** Pilot #1881 merged at 02:58 (head `20261212074000`). Deploy on merge, Security gates and Deployed UAT passed.
    - Read-back (rolled-back probes, 03:24 and 03:26): `fee_course_pages_enqueue_v1` md5 `6a22aa57…` (edited). The fee reader queue went from 0 to 410 queued, then 370 as the reader works through it: courses with only an older-year fee are being read for the next year.
  - **s1547 live:** Pilot #1882 merged at 03:06 (head `20261212076000`). Deploy on merge passed.
    - Read-back: cohort fixture/raised 3, F4 raised 2 and not raised 5, F3 raised 79, not raised 111 and listed 15. Re-check items (field `fee_ai_recheck`): 89 (84 new). The Swinburne fixtures 092703G, 098002K and 111769E are with a person.
  - **s1548 (F4, migration `20261212078000`, rehearsal md5 `9de58ca6`, passed against live s1547):**
    - The university adapter's fee year is the page row's own year only (no adapter configuration, no run date). A row with no year is not written.
    - A held value for the same year with a different amount is never replaced: a person re-check item is raised through `fee_admitted_recheck_v2`, at most `fees.adapter_recheck_per_run` (20, new setting) a run. The adapter wrote 314 fee changes in the last 7 days.
    - Guard: `adapter_overwrite_v1` md5 `c7504120…` before the edit. Every other gate is unchanged.
  - **s1549 (F6, worker v1.0.89; no migration):** the fee page reader takes a row's year from the row's own note (for example "*2026 fees"), which overrides the page or document heading year. Worker pins, `ai-prompts.json` and AI call-path line numbers updated; 1,255 related tests pass locally.
  - **Live checks at 03:26:** cron active 135. Locks 7,589. G3 75/48, no drift.
  - **Tests:** `s1548` and `s1549` added.

- **S1-Build, 3 Dec 2026 04:45 AEDT: overnight build morning pack. §7 safety stop (active cron 137); s1548 and s1549 HELD.**
  - **Morning pack:** `docs/platform/intakes-absence-ladder/2026-12-03-overnight-morning-pack.md`. It covers what is live, the outcomes, held items, decisions required, and the HANDOVER.
  - **§7 stop:** active cron jobs read 137 at 04:23 and 04:33 (135 at 03:26, 136 at 02:48). This build added no cron job; none is double-routed, retiring or retired. Releases stopped.
  - **Held:** `automerge` removed, with a comment, from Pilot #1885 (s1548, F4; replaces #1883) and #1884 (s1549, F6, worker v1.0.89).
  - **GitHub fault from about 03:50:** pull request events were not delivered (no checks started on #1883 or #1885). Run lookups by commit returned 0, so #1884's evidence parity read failed ("parity outcome missing") although every check passed.
  - **Outcomes (01:20 to 04:05):**
    - Fee reader: 337 rows. Admitted 23, unchanged 67, review 35, domestic 150, audience_unproven 13. Rows for 2027: 79.
    - Fee exposure: 84 re-checks raised (Swinburne fixtures included), 15 listed.
    - Intakes: net dated 0.
    - Spend: AI US$0.31. Firecrawl 45,773 left; the `find_page` run is finished and the burn is down to about 150 credits an hour.
  - **Checks at 04:23:** locks 7,589. G3 75/48, no drift. Layer 4 pending 1,989.
  - **Not deleted:** `db-schema-dump/46901958036` (the proxy refuses deleting a workflow-made branch).

- **S1-Build, 3 Dec 2026 07:10 AEDT: intakes go-ahead. s1550 (calendar recovery and Rule B by rule) recorded.**
  - **Assignment:** `docs/platform/intakes-absence-ladder/2026-12-03-intakes-go-ahead-assignment.md` (Platform Admin 06:31; issued 06:45). Design decisions appended to `2026-12-03-p0-intake-recovery-design-decisions.md`.
  - **Found (rolled-back probes, 06:40 to 07:00):**
    - 507 universities have undated intake rows; 426 of them have no usable calendar.
    - The calendar search only covered universities with a course link recipe, and its query named no year.
    - Held calendars: excluded_by_calendar_scope 37, blocked_word 18, platform_admin_rejected_address 17, no_dated_starts 15, adds_no_new_value 14, edition_not_current 10, too_few_starts 5, not_a_calendar_page 5, host_not_provider_website 4.
    - Rule B: 3 universities qualified but were waiting for a person (Southern Cross 99 dates, Conestoga 11, Otago Polytechnic 5). The job tries one university a run.
  - **s1550 (migration `20261212080000`, rehearsal md5 `2943fc69`):**
    - Calendar search on the university's own host, naming the next Melbourne year.
    - Recovery queue: 453 calendar searches queued in rehearsal.
    - Seeded official pages: VU `student-experience/academic-calendar` (both VU records) and KPU `calendar.kpu.ca/academic-schedule/academic-schedule.pdf`. UQ's page is already held as a source.
    - Rule B listed by rule (`intake_dates.rule_b_auto_list` 1, new setting); 68 fresh Rule B tests requested.
    - Guards: `svc_provider_facts_search_next` `d933b4bc…`, `svc_provider_facts_search_record` `3b1965bd…`, `intake_rule_b_qualify_v1` `7576ee51…`.
    - No canonical change; `month_unique_match` 0.
  - **Tests:** `s1550` added.

- **S1-Build, 3 Dec 2026 07:40 AEDT: s1550 live; s1551 (calendar recovery as on-demand work) recorded.**
  - **s1550 live:** Pilot #1886 merged at 07:18 (head `20261212080000`). Deploy on merge, Security gates and Deployed UAT passed. Read-back: 453 calendar searches queued; 3 seeded official pages; Rule B: 15 listed, 3 qualified.
  - **Found (rolled-back probe, 07:37):**
    - The provider-facts lane ran at 07:20 and 07:30, but every calendar search and read was refused by the scheduled Firecrawl limits (central group: target_list_refused 123, day_total 82 today).
    - D1 was not applied as a setting, and a Claude-session run has to be opened as on-demand work (CLAUDE.md).
  - **s1551 (migration `20261212082000`, rehearsal md5 `168b1e7f`):**
    - `security.on_demand_open_v1('claude_session', …)` for the 458 universities in the recovery run, scoped to the purpose group `central`.
    - Estimate 3,000 Firecrawl credits, cap 4,000 (`cap_firecrawl_units`). Credit left before: 45,657. It expires after 6 hours and is closed with `on_demand_close_v1` when the run is done.
    - `batch.provider_facts_search` set to 40 (from 12) while the queue drains.
  - **Tests:** `s1551` added.

- **S1-Build, 3 Dec 2026 09:10 AEDT: consolidated checkpoint. s1548, s1549 and s1551 live; D1 and the calendar query applied at runtime; s1552 and s1553 recorded; no-wait rule recorded in the AOM.**
  - **Live:**
    - s1551 (Pilot #1887, 07:44): calendar recovery opened as on-demand work.
    - s1548 (Pilot #1888, migration renumbered `20261212084000`): adapter fee year from the page row, with a re-check instead of a silent replace.
    - s1549 (Pilot #1884): worker v1.0.89, a row's own year note wins.
    - #1883 and #1885 were closed, replaced by #1888.
  - **Runtime changes by direct SQL (Platform Admin allowed), each read back and logged in admin_control_events:**
    - **08:00, D1:** Firecrawl daily_budget_total 4,000 → 10,000; daily_share_central 1,000 → 3,000; daily_share_reads 1,200 → 3,000; daily_share_scholarships 1,500 → 2,000; ondemand_credits_per_day 2,000 → 4,000. Monitor verdict 08:30: PASS (calls resumed).
    - **09:05:** the calendar search wording is the new setting `central.calendar_search_query` = `("academic calendar {year}" OR "key dates {year}") site:{domain}`. `svc_provider_facts_search_next` md5 `4431a830…` → `26fd25dd…`. The yield had been 5 of 40.
  - **8 Dec revert:** the scheduled task that S1-Build created was deleted at the Platform Admin's direction (no hidden production automation). It is replaced by monitor ticket MT-20261203-0915-d1-end, due 8 Dec 12:04; the Platform Admin sets the pace after 8 Dec.
  - **First intake verdict (08:32):** 6 dated intakes on 5 Conestoga courses (Rule B listed by rule at 07:37). Monitor verdict 08:30: confirmed.
  - **s1552 (job productivity P1, P2 and P4; migration `20261212086000`, rehearsal md5 `d8699853`):**
    - Result contract `pipeline.process_run_outcomes`: examined, produced, kind, held by reason, refused, failed, credits and USD. It reads the worker's HTTP answer for runs that only record a request id.
    - Classes `pipeline.process_classes`: producer, guard or measurement.
    - DR-19 zero-output flag after `process.zero_output_cycles` (2) runs, shown on Health as `process:zero_output:<code>`.
    - Reader `admin_process_productivity_v1` and lane `process-outcomes` (every 5 minutes, dispatcher; no cron job).
    - Rehearsal chips: Producing 7, Running with no output 9, Idle 38, Guard 7, Awaiting outcome 2.
  - **s1553 (migration `20261212088000`, rehearsal md5 `1ebc2a1a`):** commits the 09:05 calendar query change so the repository matches the live system. It does nothing where the change is already live.
  - **Next:**
    - P3 screens (Produced, Examined, top held reason and the chip on Scheduled jobs, Lane funnels and Data Delivery). The annotated mock-up comes first, in M3.
    - Then "Push now".
  - **AOM:** "S1-Build never waits on runs" recorded in `docs/platform/AGENT-OPERATING-MODEL.md`.

- **S1-Build, 3 Dec 2026 09:30 AEDT: live-first change recorded and closed (s1553, in the s1552 PR #1889).**
  - **Live-first change (emergency; Platform Admin direction 08:44, accepted 09:18):**
    - At 09:05 `public.svc_provider_facts_search_next` was replaced by direct SQL. The calendar search wording came from a new setting `pipeline.central.calendar_search_query` = `("academic calendar {year}" OR "key dates {year}") site:{domain}`.
    - md5 `4431a830e327c66a5a4ac50a8f39523b` → `26fd25dddaa6c8f3bfa948564a279a47`, logged in admin_control_events (target `pipeline.central.calendar_search_query`).
    - The live md5 was read again at 09:16 and 09:22: `26fd25dd…`. This was a live-only drift.
  - **Closure (s1553, migration `20261212088000`, rehearsal md5 `15f26262`; rehearsed together with s1552):**
    - The wording is now the Firecrawl setting `calendar_search_query` (Settings › Toolsets & limits › Firecrawl › Find pages, beside `find_query`). It has a label and help text, and defaults to the wording live now.
    - The function reads that setting. The post-check requires the live md5 to equal the repository definition (`178b4fdb5e3b31fb32379906ee8bdff5`).
    - The direct-SQL pipeline setting is marked `retiring`, not deleted.
  - **Rule (Platform Admin 09:18):** direct SQL is for runtime settings only; any future function change goes repository first.
  - **Monitor ticket:** MT-20261203-0930-calendar-yield (pages read, real calendars, dated proposals; before 5 of 40; checked after two provider-facts runs).

- **S1-Build, 3 Dec 2026 10:00 AEDT: AU first (Platform Admin 09:39) and calendar recovery FAIL fix (s1555, Platform Admin 09:43).**
  - **Runtime settings 09:39 (direct SQL, read back, logged in admin_control_events):**
    - Firecrawl shares inside the 10,000 daily total: reads 3,000 → 5,000; course_search 2,000 → 2,500; central 3,000 → 1,500; scholarships 2,000 → 1,000. Other (200) and pdesc (300) are unchanged.
    - Note: the shares now add up to 10,500, above the 10,000 total; the total still caps the day.
    - `enrich.focus_countries` stays AU; `enrich.focus_top_n` 50 → 1,000 (all AU).
  - **Course links:**
    - 29 stopped AU universities that had queued searches were resumed once (`pipeline.firecrawl_search_resumes`). The stop rule is unchanged.
    - `course_link_search_eligible_v1()` = 434.
    - Correction: the 1,187 reported earlier was queued searches, not universities.
  - **Page re-capture (started today through an existing route, no release, no new cron):**
    - The existing university re-read route (`pipeline.university_reread_requests`, processed every minute by `security.university_reread_process_v1`, 10 universities at a time) marks bound pages due for re-read now. Request `9b61be0f`: 1,050 AU universities, highest gap first, 14,572 pages.
    - Scope is bound AU pages of active international courses with no fee for next year (15,561) or past intake dates (7); 15,564 in all.
    - Reads use the scheduled reads share (5,000 a day).
    - Held, needs audience recipe: UTS (73 pages), Swinburne (203) and Newcastle (252, domestic-only fee rows).
  - **Calendar recovery FAIL (MT-20261203-0840-calendar-recovery, 09:40): 16 calendars approved by rule since 07:18, 0 calendar-v3 dates at 09:26.**
    - Cause 1: a Rule B qualification row was made only after the apply had given a university calendar rows, and the queue takes one university every 10 minutes.
    - Cause 2: the apply's 200 rows went to rows with a page date, the pilot share and focus-ranked universities first. Seven newly approved universities were never examined.
    - **s1555 (migration `20261212090000`, rehearsal md5 `5e2a3b6d`):**
      - an approval trigger asks Rule B at once, by any route, with a catch-up for earlier approvals;
      - the Rule B queue takes asked universities first, focus countries (`enrich.focus_countries`) first;
      - the plan takes the first round of every newly approved university before anything else, focus countries first;
      - the apply returns `by_provider` (examined, produced, held by reason); the intake-dates-apply rule is one statement (`security.intake_dates_apply_run_v1`) so its result is kept in `admission_rule_runs`.
    - Guard: `tests/uat/cf-247-s1555-new-calendar-first-contract.spec.mjs`.

- **S1-Build, 3 Dec 2026 10:20 AEDT: s1555 live; s1556 calendar search yield; s1557 chain on completion; admission map committed.**
  - **s1555 live 10:00** (Pilot #1890; head `20261212090000`; trigger on, apply command one statement). Runtime: `batch.intake_rule_b_qualify` 1 → 2 (82 Rule B qualifications asked by the catch-up; logged).
  - **s1556 (migration `20261212092000`, rehearsal md5 `12a9e8aa`):** S1-Monitor FAIL MT-20261203-0930-calendar-yield.
    - A calendar search that finds nothing tries once more with the Firecrawl setting `calendar_search_query_second` (intake, term, course start and important dates).
    - After that it is held as `no_published_calendar` (trigger `new_season`, `calendar.no_published_revisit_days` 90).
    - Searches are taken AU first. The 177 "none" searches are re-queued once.
  - **s1557 (migration `20261212094000`, rehearsal md5 `07d30a0b`):** Platform Admin 09:50, value admitted within 30 minutes of capture. A course page read now runs, for that course:
    - its page admission (the same plan, guards and extractor as coverage-admit and coverage-admit-intakes, for a one-course window);
    - its bounded intake dates apply (unless the scheduled apply holds the lock);
    - a fee reader request, only when the page shows an international fee and there is no next-year fee.
    - Settings `chain.on_completion`, `chain.focus_countries_only`, `chain.admit_rows_per_course`.
    - `pipeline.course_chain_runs` and `security.time_to_admit_v1(since, n)`. Sweeps stay. No new cron.
  - **Admission map** committed: `docs/platform/admission-map/AU-FIELD-ADMISSION-MAP.md` (from the Platform Admin's Drive copy; kept current).
  - **Guards:** `cf-247-s1556-calendar-search-second-wording-contract`, `cf-247-s1557-course-chain-on-completion-contract`.

- **S1-Build, 3 Dec 2026 11:45 AEDT: AU5 OnDemand direct-write override and Macquarie tuition source approval recorded (doc-only; maintenance pause 2d8fc3ee active).**
  - **AU5 direct-write override (Platform Admin, 3 Dec 2026, approved in chat):** the SS-Pilot chat ran a direct-write pilot on Sydney, Adelaide University, Macquarie, UTS and Swinburne outside the release pipeline.
    - It captured 1,475 international course pages and wrote through the normal catalogue tables and triggers: the identity gate, field locks, the writer fence, one-current-fee and the same-month intake guard.
    - Admitted: 721 new 2027 international fee rows (1,006 courses with a 2027 international fee, up from about 425), 1,153 official links and 264 intake dates. 127 fees were held to Layer 4 (title-only identity).
    - All 721 fees were verified in the Website API at 11:45 AEDT.
    - One miss: the first admission wrote rows with no `source_id`, which the consumer projection dropped, so the API showed the CRICOS register total for 342 courses for about an hour. It was fixed by attaching each university's approved official course-page source.
    - Temporary functions used: `tmp-au5-capture-20261203`, `tmp-au5-report-20261203` (and `tmp-fc-probe-20261202`). They are on the delete list (Pilot `deploy-edge-functions.yml` retired list, Pilot #1894). **Delete run held (Platform Admin 3 Dec 2026 11:51):** the delete is not run until the Platform Admin confirms the AU OnDemand sweep (AU5 and the next 10) is finished. `tmp-au5-capture-20261203` is in active use (v6: fee-schedule reading by CRICOS code and title matching) and self-expires 8 Dec 2026 01:00 UTC.
    - Design and lessons: "StudySearch – OnDemand Rapid Admission Workflow v1.0" (M3 folder; project doc `claude/ondemand-rapid-admission-workflow-2026-12-03.md`). Row-by-row report: storage `evidence/pilot-au5/report/` (link valid until 10 Dec).
  - **Macquarie tuition source-gate approval (Platform Admin, 3 Dec 2026, in chat):** source `6a930024-9ba4-4e6c-bd3b-3a4dda517bd7` ("Macquarie University course pages (coverage sweep)", `https://www.mq.edu.au`, provider `188103a5`) is approved for `provider_current_tuition`, so Macquarie fees written with this source are projected to consumers.
  - **Governance:** this was a Platform Admin override of the repository-first route for data writes. It was not a release; no migration or function change came from it. Repository records follow when S1 resumes: the OnDemand plugin design PR, after restart approval.
  - **Same change set:** the v7.1/GDAM §10 amendment (OnDemand as an Admin-initiated producer lane) is added to `docs/platform/globaled-pim/V7.1-GDAM-INTEGRATION-DESIGN.md` and `MASTER-DELTA-GAP-CONTROLLER-DESIGN.md`, and lessons 25 to 34 to `docs/platform/ENRICHMENT-LESSONS.md`.

- **S1-Build, 3 Dec 2026 12:30 AEDT: OnDemand engine design recorded and governance gaps logged (doc-only; maintenance pause 2d8fc3ee active).**
  - **Design:** `docs/platform/ondemand/ONDEMAND-ENGINE-DESIGN.md` v0.1 (Platform Admin 12:17).
    - OnDemand calls `fee-schedule-etl` for schedule PDFs; there is no second reader, and schedule registration moves from code to data.
    - The Cloudflare reader container gets an `ondemand` domain and a `fields-v1` "re-read stored evidence for fields" route, gated through `svc_cloudflare_reader_v1` (slots, caps and breaker unchanged).
    - Mapping Builder: per-university mappings are stored as `uni_adapters` settings (the `page_view` recipe, year-anchored patterns, discovery, schedule, calendar, identity rule, yearly windows), with a 9-step qualify flow. AI may suggest, never activate.
    - Every OnDemand Firecrawl call goes through the platform budget.
  - **Governance gaps:**
    - `tmp-au5-capture-20261203` is live at version 9 (adds schedule, reparse and title matching), deployed outside the repository and without JWT checks (token-protected; self-expires 8 Dec 01:00 UTC). `tmp-au5-report-20261203` is version 1, also without JWT checks. The delete run stays held until the Platform Admin confirms the sweep is finished.
    - The evidence bucket refuses `text/markdown`: all 1,480 markdown uploads were refused without being flagged (HTML copies were stored). Decision needed: allow `text/markdown`, or store markdown as `text/plain`.
    - About 1,700 Firecrawl credits used directly by the pilot on 3 Dec are not in the platform's daily meter. To be reconciled against vendor usage.

- **S1-Build, 3 Dec 2026 12:40 AEDT: markdown storage decision recorded (Platform Admin, 3 Dec 2026 12:26; doc-only, maintenance pause 2d8fc3ee active).**
  - Markdown copies of captured pages are stored with content type `text/plain`, keeping the `.md` file name.
  - `text/markdown` is not added to the evidence bucket's allowed types.
  - Every storage write result is checked; a refusal fails the step.
  - Recorded in `docs/platform/ondemand/ONDEMAND-ENGINE-DESIGN.md` §7 (v0.2).
  - SS-Pilot verified #1556 (runsheet appends identical across the four files; design content as reported) and #1894 (hand-started delete only, named functions, hold comment present) from the PR refs, read-only.

- **S1-Build, 3 Dec 2026 13:05 AEDT: v7.1/GDAM design updated with the AU OnDemand pilot lessons 35 to 42 (doc-only; maintenance pause 2d8fc3ee active; no deploys, merges or migrations).**
  - **Lessons:** L35 to L42 added to `docs/platform/ENRICHMENT-LESSONS.md` (v1.6) and to the v7.1 §8 OnDemand amendment, with a pointer from `MASTER-DELTA-GAP-CONTROLLER-DESIGN.md` §15:
    - fee period part of the mapping;
    - VET rows in university fee lists skipped;
    - identity proof from the source (DW-19.N1 proof by source authority);
    - no Layer 4 closure as a side effect;
    - all on-demand spend metered (about 1,800 pilot credits outside `security.fc_billed_today_v1`);
    - read-back separates "not published" from "not showing";
    - every storage write checked (markdown stored as `text/plain`, Platform Admin 12:26);
    - year-anchored patterns and the course-length rule.
  - **GDAM field compatibility matrix:** new section "OnDemand additions": fee period, fee-list identity (CRICOS row), VET-row skip, calendar step for dated intakes, no Layer 4 side-effect closure, read-back classification.
  - **Mapping Builder:** `docs/platform/ondemand/ONDEMAND-ENGINE-DESIGN.md` v0.3.
    - `uni_adapters` settings gain fee period and VET-row skip; the mapping versions table is unchanged.
    - 9-step qualify flow; AI may suggest, never activates; the yearly re-test runs July to October.
  - **Qualification mapping (§8):** C10 (L39); existing anchors C12, C06, C24, C16/C21, C11. Proposed new cases C26 to C32: fee period, VET rows, proof by source authority, Layer 4 closure, read-back classification, refused storage write, two years on one page.
    - Executed today: 0 of 25 cases against an integrated build (2 Dec audit; no later run). Pilot spec s1533 asserts the code shape for 8 (C03, C04, C06, C09, C13, C14, C15, C17).
  - **Pilot #1894:** hold comment names `tmp-au5-capture-20261203` v9 (corrected 12:40; confirmed on the branch and in the PR body).
  - **Decisions:**
    - Markdown copies as `text/plain`: decided by the Platform Admin at 12:26.
    - How identity records are corrected: open.

- **S1-Build, 3 Dec 2026 13:40 AEDT: v7.1 + native GDAM build, Stage 0 preflight (Platform Admin direction 13:15; maintenance pause 2d8fc3ee stays on; activation not approved).**
  - **Decisions recorded (Platform Admin 13:15):**
    - identity option (a): tuition admission accepts the source's own proof (official fee-list row keyed by CRICOS code); identity records are never changed by admission; option (b), a Layer 4 re-bind with a reason, is kept for genuine identity corrections;
    - cases C26 to C32 accepted into the qualification set (C01 to C32);
    - markdown stored as `text/plain` (12:26);
    - release authority: merge on green and deploy serially under S1 authority;
    - activation not approved: no job, cron, dispatcher route or unattended cycle is switched on.
  - **Live, read-only (13:20):**
    - migration head `20261212090000`; active cron 10 (maintenance pause).
    - s1533 controller objects all live: completeness ledger `pipeline.entity_completeness` 199,134 rows (fees 162,971, of which 45,545 legacy scope v1; intakes 36,163; dirty 3,352; ready 60,063; never evaluated 1,499), with the dirty-due, ready-due and freshness-due indexes.
    - Capture triggers on `catalogue.course_fees` and `course_intakes`, plus the s1538 write fence on both. 0 active claims; 0 fence events.
    - Live but unwired:
      - `mdg_completeness_settle_v1`, `mdg_freshness_due_v1`, `work_queue_v1`, `mdg_resource_heartbeat_v1`, `mdg_token_admit_v1` and `mdg_capability_check_v1` have no callers;
      - `pipeline.country_lane_capability` has 0 rows;
      - `mdg_fence_claim_many_v1` is called only by `job_run_now_v1`.
  - **Legacy selector still in use:**
    - `work_fair_pick_v1` (callers `aer_fair_courses_v1`, `work_claim_v1`);
    - `work_item_report_v1` (13 callers);
    - `work_claims_release_v1` (`work_continuity_tick_v1`, `work_remedy_release_claims_v1`);
    - `work_items_due_v1` and `work_claim_v1` have no callers.
  - **Gaps found:**
    1. `mdg_completeness_settle_v1` never recomputes `ready_mask`, `locked_mask` or `l4_pending_mask`, and nothing calls it.
    2. The capture triggers mark on every update (no material-column filter), so a no-op write dirties the row (design §3.3.4).
    3. Fee scope v2 carries currency and basis in the scope although they are field bits. A missing next-year fee therefore has no ledger row, and gaps cannot be found from the ledger.
    4. The write fence skips a fenced row silently (recorded in `mdg_fence_events`, not in any run report).
  - **Main versus live:**
    - s1556 (`20261212092000`) and s1557 (`20261212094000`) are on main but not applied (the 10:15 deploy failed at its first read).
    - Decision (S1): s1557 is reverted from main, because it admits inside the page read without the v7.1 claim and fence, which Stage 2 forbids. s1556 is applied as the first serial release.
    - #1556 (design docs) and #1894 (workflow comment only) merge on green.
    - s1558 and s1559 stay held until Stage 3 is integrated. #1892 and #1893 (restart controls) stay held with the maintenance pause.
  - **md5 of every live function this build will replace:**
    - Stage 1: `mdg_completeness_settle_v1` `4eb9b4dd878a6dd0b74269528fbe1d3d`; `mdg_fees_capture_trg_v1` `ab4da8fedadf338114274a8f410f8cbb`; `mdg_intakes_capture_trg_v1` `2526da43d4a751337e1e72d1b4e123b5`; `mdg_freshness_due_v1` `f1c8113711e3a0f41ffa662b079140c9`.
    - Stage 2: `work_claim_v1` `cb26a1ab8991a081a808f229222a18df`; `work_item_report_v1` `6a15318c0ecd6644b32f1883463c542e`; `work_fair_pick_v1` `c1e63976b1ff6be67f5a4477baa09588`; `work_claims_release_v1` `430630c0975c2b4812fe7bc1c1992e71`; `manual_lock_set` `04e0b078be1bac2d87e21db2bf3ca44e`; `work_queue_v1` `0223786741a8fd3287be9b1a7e638638`; `mdg_resource_claim_v1` `62067ce724bced7bace16c4732718396`; `mdg_resource_heartbeat_v1` `8414a329968d9d75b72628fb1b64236f`; `mdg_resource_settle_v1` `77089130be5c8cf55319f4ad685885c6`; `mdg_token_admit_v1` `294f8780f55fd763b62363cdb695f193`; `mdg_capability_check_v1` `05908fa2c50b13b999e05af4c3f06819`; `enrich_plan_auto_v1` `5f2209dde1fa963a69f398b0f46d88e0`.
    - Stage 3: `fid_det_record_v1` `5acc65934204882b4ce228343a5a4f73`; `structured_intake_field_admit_v1` `3aeb01e46ce8ceb4556de284bb14e728`; `structured_intake_submit_v1` `7ff12253ca9c24422aa49ebaef22083e`; `native_intake_submit_v1` `315818237e4982219e4689d977fbc98b`; `gdam_proof_v1` `431a8be3db59c6bbe5ca4a163ff8ba82`; `mdg_write_fence_trg_v1` `ec303d3d21b04bf30e0107dee8a0706d`.
  - **Versions:** S1 band for this build is day prefix `20261213`, suffix `03xxxx` (above every migration on main and branches).

- **S1-Build, 3 Dec 2026 14:45 AEDT: v7.1 Stage 1 (capture before cutover) live and read back; Stage 2 (wiring) and Stage 3 (native GDAM fee admission) rehearsed and in release; job productivity P5 list and P3 mock-up in M3; s1566 corrects the P1 result words (maintenance pause 2d8fc3ee stays on; activation not approved).**
  - **Stage 1 live:** s1562 and s1563 as one migration `20261213030000` (the pull request gate dry-runs each file on its own), Pilot #1896, admin #1557 (MDG design §16). Live head `20261213030000`.
    - Read back: fees capture md5 `55d71c083b45eeefe8a4e686b0a60ae2`, intakes capture md5 `7409b1c59e9bea0ff36f07feebcfb3d4`; ledger fees 115,588 keys (25,754 ready), intakes 36,163 (27,272 ready), `fees_v2_retired` 162,971 (nothing deleted); source trigger `coverage_course_pages_mdg_source` and `security.mdg_evaluate_v1` present.
    - Fixtures on live data (rolled back): a no-op write marks nothing; a material change marks and bumps the revision; the evaluator settles it; source events mark both domains; a stale settle loses to a newer event (C04); set-based backfill equals the per-key computation (0 mismatches in 2,000 fee and 2,000 intake keys); the ready page read uses `entity_completeness_ready_due_idx` in custom and generic plans (about 15 ms). The legacy selector is unchanged.
    - Data review item: 30 active courses carry an active international tuition fee but are not flagged open to international students.
  - **Stage 2 in release (Pilot PR to follow this record):** s1564 `20261213032000` (governed fence: capability check, claim, heartbeat, `UNFENCED_GOVERNED_WRITE` in governed work; entity mutex in 256 stripes, writers take it shared, `all` and the `fees` alias hold; governed reports only with the current claim; Run now governed) and s1565 `20261213033000` (spend reservations: worst case reserved before the call, on-demand request cap and daily on-demand allowance, root lock in `svc_fc_spend`, settle once, unknown charge kept as uncertain; dispatcher handshake with one live launch per job). Fixtures G1 to G9 pass on live data; the AU5 pilot's plain writes behave as before.
  - **Stage 3 in release:** s1567 `20261213037000` (native GDAM fee admission: C28 proof by source authority in the identity gate, C26, C27, C29, C30, C31, C32, approved source before any write, the atomic writer). Wollongong check (rehearsal): 89 rows re-admitted under C28, 89 Layer 4 items closed by their own live value, the 29 bound by title or search still held, identity records unchanged.
  - **Job productivity:** P5 zero-producer list (M3 14:05) and P3 annotated mock-up (M3 14:25). s1566 `20261213036000` adds a per-process key map so page-text, calendar-reread and source-find no longer raise false DR-19 flags; the raised flags are then course-list-read, coverage-admit, coverage-reidentify, intake-rule-b-qualify, layer4-auto-admit and provider-basis-rule-admit.
  - **Main kept green:** the deployed UAT of main failed at 10:16 AEDT during the database outage (sign-in timed out); a targeted re-run passed at 14:30, so queued merges could proceed. #1895 (s1557 revert) merged; #1894 waiting.
  - **Main versus live:** s1556 (`20261212092000`, Pilot #1891) is on main but not applied live (its deploy failed at 10:16). It stays under the 10:47 incident hold until the Platform Admin decides.

- **S1-Build, 3 Dec 2026 15:40 AEDT: v7.1 Stage 2 (wiring) and Stage 3 (native GDAM fee admission) live and read back; s1566 live; Stage 4 (OnDemand engine) rehearsed and in release (maintenance pause 2d8fc3ee stays on; activation not approved).**
  - **Live:** Pilot #1897 (admin #1558), migrations `20261213032000` (s1564), `20261213033000` (s1565), `20261213036000` (s1566), `20261213037000` (s1567). Live head `20261213037000`.
  - **Read back (new md5):** `mdg_write_fence_trg_v1` `65c595fe…`, `manual_fact_guard` `6645684…`, `mdg_entity_mutex_v1` `df9b3009…`, `work_item_report_v1` `8e947562…`, `job_run_now_v1` `a3fee64e…`, `svc_fc_spend` `9a34c347…`, `process_outcomes_collect_v1` `7f8c628c…`, `course_fee_identity_gate_tg` `bdeaf970…`; `pipeline.spend_reservations` and `pipeline.mdg_dispatch_receipts` present.
  - **Wollongong check (live):** 89 rows admitted under C28 (118 active rows on pages that print their CRICOS code); 89 Layer 4 items closed by their own live value (C29); the 29 bound by title or search still held (20 `cricos_search`, 6 `title_search`, 1 `title_match`, 1 `url_list_variant`, 1 `ai_match`; 29 items pending). Identity records unchanged (pages still `exact_title`). Read-back (C30): all 89 are `not_published` (the University of Wollongong's courses are unpublished), not "admitted but not showing".
  - **DR-19 (live, after s1566):** raised flags are the real zero producers: course-list-read, coverage-admit, coverage-reidentify, intake-rule-b-qualify, layer4-auto-admit, provider-basis-rule-admit (false flags on page-text, calendar-reread, source-find released).
  - **Stage 4 in release (Pilot PR to follow):** s1568 `20261213038000` (one migration: mapping versions for Murdoch (qualified) and Wollongong, Victoria University, Sydney, Adelaide University, Macquarie, UTS, Swinburne (draft), none active; the governed, bounded, metered, self-chaining engine runs that park the university until its next window; crawl discovery behind `ondemand.crawl_on` = 0; the Murdoch trial certificate, DETERMINISTIC_ONLY, admit_fee only, six hours), s1570 `20261213039500` (fee-schedule-etl reads its ten schedules from data; Wollongong and VU registered with their pilot URLs and held until the apply path converts periods), s1571 `20261213039700` (reader container domain `ondemand`, route `/fields-v1`, switch off). Worker coverage-sweep v1.0.91 (mode `ondemand_engine`), fee-schedule-etl v0.9.7, new function `ondemand-crawl` v1.0.0 (webhook signature checked first; pages stored before they are recorded). Rehearsal: engine start refused without a certificate, crawl refused `HELD:CRAWL_OFF`, next window 1 Jul 2027.

- **S1-Build, 3 Dec 2026 16:25 AEDT: Platform Admin decisions of 14:28 recorded (direction 14:36 AEDT; maintenance pause 2d8fc3ee stays on).**
  - D1: the AU OnDemand pilot keeps running and writing during maintenance window 2d8fc3ee under the Platform Admin direct-write override (10:01, reconfirmed 14:28). Pilot writes are "authorised pilot delivery", reported separately from autonomous admissions.
  - D2: pilot Firecrawl spend is entered in pipeline.coverage_vendor_usage (purpose ondemand_pilot_scrape): 1,847 page reads, 1,847 credits.
  - D3: calendar pages used to date intakes are stored as evidence (pipeline.evidence_artifacts, metadata.source_kind = 'academic_calendar', evidence_group_key 'calendar:<provider>:2027', metadata.intake_ids). 7 universities, 2,049 intake rows.
  - D8: extend the Cloudflare reader container (cloudflare/reader-burst) so it can take all on-demand parsing work in bursts and for extended runs, inside the approved v7.1 + GDAM build as Stage 4d, widened. Same release authority: merge on green and deploy. Activation of jobs or unattended cycles stays with the Platform Admin; the maintenance pause stays on.
  - Full register: OnDemand workflow v1.2 §20–23 (Google Doc 1r5hzVMt0YqbkwRQm8cXGR9E7dnxBEWxE_ZGaXlON2F8; project doc claude/ondemand-rapid-admission-workflow-2026-12-03.md). Incident 20261203-1014 addendum in the S1 M3 document.
  - Lessons L43 to L46 added to `docs/platform/ENRICHMENT-LESSONS.md` v1.7 with proposed cases C33 to C36.
- **S1-Build, 3 Dec 2026 17:20 AEDT: Stage 4 (OnDemand engine) and D8 (reader container jobs) live; Stage 4b Murdoch trial run; s1575 fix live; Stage 5 qualified (maintenance pause 2d8fc3ee stays on; nothing switched on).**
  - Stage 4 live (Pilot #1898; migrations 20261213038000, 20261213039500, 20261213039700): 8 mapping versions (Murdoch qualified, 7 drafts), 10 active fee schedules and 2 held (UOW, VU), crawl off, Murdoch certificate (ondemand, admit_fee only, valid to 10:12Z), worker v1.0.91.
  - D8 live (Pilot #1899; migration 20261213040000): pipeline.reader_jobs and reader_job_results, gate functions, edge function ondemand-reader-callback v1.0.0, container released (Worker version f9d64b1b-8cb7-4374-af57-8959df7170bf, image sha256:b173d16e…). All five route switches cloudflare_reader.route_ondemand_* are 0.
  - Stage 4b Murdoch trial (run 21dc3253, request 6e715595): 8 calls, 134 of 267 courses examined, 40 credits reserved and settled once (cap 300), 0 admitted, parked until 1 Jul 2027. Holds: no CRICOS read 80, no fee block 39, no stored copy 13, no page 2.
  - s1575 live (Pilot #1900, admin #1562; migration 20261213041000; worker v1.0.92): the engine fetches only the mapping's course pages; a course's own CRICOS code read on its own bound page is recorded (pipeline.page_identity_reads) and accepted by C28. Identity records unchanged. Read back: head 20261213041000, proof md5 36779854, next md5 a731fe2f, admit md5 08eeea4d.
  - Stage 5 (rolled-back probe on live, run 47038194337): C01 to C32: 26 PASS, 3 PARTIAL (C01 scale 1x only, C07 planner cap under concurrency not exercised, C19 30-day probe not exercised), 3 NOT BUILT (C21, C22, C24), 0 FAIL.
  - Waiting on the Platform Admin: re-running the Murdoch trial needs its park lifted (refused to S1 as an override); the D8 acceptance runs need the ondemand route switches on for the test jobs.
- **S1-Build, 3 Dec 2026 17:50 AEDT: DR-1 execution substrate (Platform Admin direction 16:21 AEDT) Steps 1 to 3 live; maintenance pause 2d8fc3ee stays on for scheduled enrichment.**
  - Time correction: the S1-Build entries above stamped "16:25 AEDT" and "17:20 AEDT" were written at about 15:00 and 16:00 AEDT. Their content stands.
  - Step 1 (s1577, Pilot #1902, admin #1565; migration 20261213042000):
    - The ondemand container domain has no route switch, budget gate, yield breaker or activation step. A soft spend alert warns at US$10 a day. Kept: the kill switch, the job size limit, the slot, and all audit.
    - Submit is `public.svc_ondemand_submit_v1`; status is `public.svc_ondemand_jobs_v1`. Slots: 16.
    - Container releases: Worker version cc219e86 (16:58 AEDT; signature check answered 16:58:01) and 286f2319 (17:40 AEDT, restart route).
  - Step 1 parity (job d261d1fe, 453 items, Monash au20 and Murdoch au10, $0 Firecrawl):
    - 0 failures; wall time 26.7 minutes; US$0.23 (about US$0.50 per 1,000 items).
    - Murdoch: 164 of 164 agree with the pilot's read and 125 of 125 with its admitted fees.
    - Monash: 230 of 230 agree where both read a fee, 0 disagree, and 23 were left unread on purpose (no year beside the figure, lists of several specialisations, short-course equivalents, one pilot scholarship misread).
  - Step 1 restart (s1580, Pilot #1905; migration 20261213044000; job 0c72d3a2, 265 items): forced restart at item 91 (container destroyed, instance reset). The job resumed within 5 seconds and finished 265 of 265 with 0 failures and 265 distinct results; one item was sent again and recorded once (items_repeated 1).
  - Release fix (s1578, Pilot #1903, admin #1566): reader releases keep their keys unless rotation is asked for. A rotating release had stranded job f444dfc8 at 844 of 1,600.
  - Step 2 (s1579, Pilot #1904, admin #1567; migration 20261213043000):
    - Durable leased rows `pipeline.edge_invocations`; x-run-id on every nonce call, logged first (read back in the function logs).
    - Job `edge-response-harvest` every minute (catalogued; active jobs 11); runtime-kill alert per function; ops pulse `edge_runtime`; `pipeline.edge_runtime_kills_v1`.
    - Retries only for functions marked `retry_on_kill` (coverage-sweep). Guard spec bans DOM parsers on Edge and new self-invocation; `layer1-operations-control` is recorded as debt.
  - Finding (e), 10:07:57: the 24 idle time-outs were waiting on the database. In the same minutes there were 23 statement time-outs and two deadlocks on `svc_coverage_read_next`'s page-claim query, plus 38 to 90 second scheduled ticks. This is lock contention, not CPU, and it came 7 minutes before incident 20261203-1014.
  - Finding (f), version 11: each hand-started reader deploy wrote Supabase project secrets, and a secrets write moves every edge function's version with no code change. s1578 stops it.
  - Step 3: DR-1 recorded in V7.1-GDAM-INTEGRATION-DESIGN.md, MASTER-DELTA-GAP-CONTROLLER-DESIGN.md and ONDEMAND-ENGINE-DESIGN.md. Lessons L47 to L50 and cases C33 to C36 added (ENRICHMENT-LESSONS v1.8). The cases first proposed for L43 to L46 are renumbered C37 to C40.
  - Open: a D8 extended re-run (jobs bda9e97d and 6117df8d, 2,166 items) is running with a forced restart to follow. Murdoch is parked until 1 July 2027 (trial: 119 admitted, 66 credits). Two-cycle activation is approved and not yet run.

- **S1-Build, 3 Dec 2026 19:30 AEDT: SS-Pilot finding (17:55) items 1 to 5 done; s1581 to s1585 live; five AU mappings qualified against the pilot's evidence; maintenance pause 2d8fc3ee stays on.**
  - Live head 20261213048000. Reader container version 246ff100 (text-prep-v3). Each change was read back live.
  - Item 1: one text preparation, `prepareText` in `ondemand.ts`, for the edge engine and the container. A table row is one line, its cells joined by single spaces, and row breaks are kept. s1584 (text-prep-v3) also turns non-breaking and other Unicode spaces into a space, removes zero-width marks and decodes hex entities. Parity spec s1581 uses `tests/fixtures/ondemand/murdoch-start-dates-table.html`, a fixture modelled on the stored Murdoch page.
  - Item 2: `readFields` says why nothing was read. Fee status: `read`, `no_fee_pattern`, `bad_pattern`, `fee_range`, `not_international_view` or `no_match`. Intake status: `read`, `no_intake_pattern`, `bad_pattern` or `no_match`.
  - Item 3: mappings carry `patterns.fee` and `patterns.intakes` with kinds dated, row and named. A month-only kind is refused (C32 / Rule B). `security.uni_adapter_mapping_qualify_v1` compares a finished job with the pilot's parsed evidence: fee coverage at least 0.9, no fee disagreement, intake agreement at least 0.9 (all settings). A passing draft is saved as qualified. Qualified is not active, and nothing was switched on.
    | University | Fees agree / pilot read | Intakes agree / pages | Result |
    |---|---|---|---|
    | Murdoch | 164 / 164 | 181 / 186 | Qualified (v1) |
    | Monash | 230 / 252 | month-only, waits | Qualified (v2) |
    | Sydney | 317 / 329 | month-only, waits | Qualified (v3). Open: the period is recorded as annual and should be confirmed before admission |
    | Macquarie | 123 / 133 | 133 / 133 | Qualified (v5): Session and Term rows, spaces tolerant |
    | UTS | 311 / 320 | 241 / 246 | Qualified (v5): "fee : $" form, cents kept |
    | Curtin | 21 / 60, 39 disagree | month-only, waits | Not qualified. The 39 are the pilot's 2026 figure recorded as 2027; the mapping read the 2027 figure |
    | Swinburne | 0 / 143 | 67 mapping-only, no pilot intakes | Held. The stored page has the domestic block, then the international block, and no text marks which is which, so the view check refuses it |
  - Item 4: month-only intakes wait for the Platform Admin's decision (C32 / Rule B). The rule is unchanged.
  - Item 5: d261d1fe's single repeat was an interrupted Durable Object alarm resending one item; the database recorded it once. f444dfc8 stopped at 844 because the key-rotating release left the busy Durable Object on the old key, every callback got 401, and the 120-second claim lapsed (fixed by s1578).
  - Fixes found by the qualification runs:
    - s1582: a long job renews its capped claim.
    - s1583: a mapping pattern that does not compile reports `bad_pattern`; the view check uses the whole fee pattern (it broke three mappings); the slot choice is serialised (two jobs took reader-02).
    - s1584: text-prep-v3, and a campus is read only by name.
    - s1585: submit refuses an empty mapping.
  - Open: Curtin pilot evidence, Swinburne's international-view capture, and Sydney's fee period go to SS-Pilot. Month-only intakes wait for the Platform Admin. Activation is held: DR-1 keeps the pause on for scheduled enrichment.

- **S1-Build, 3 Dec 2026 22:10 AEDT: evidence carried from stale Admin PRs before closing them (consolidated handover 21:10, Part A1).** Each block below is the PR's own added text, unchanged.

#### From Admin #1429 (S2-Intakes s1450, 30 Nov 2026)

**S2-Intakes, 30 Nov 2026 13:55 AEDT (PC-20261130-1235-ALL-LANES): s1450 recorded before merge (Pilot #1804, migration `20261202070000`).** The intake planner had written calendar dates that are not application closes into `course_intakes.application_deadline`: 36 active rows, 32 courses (UniSC 26: "On-time course enrolment closes | Sunday 25 April 2027 | For continuing students only"; SCU 10: "Enrolment opens | 9 November 2026"), none published, none locked. s1450 admits a calendar deadline only when its own quote names an application close for admission (`security.intake_deadline_is_application_v1`, applied in `security.calendar_dated_periods_v2`), adds the deadline-only correction writer `security.intake_deadline_withdraw_v1` (no lock; start, year and Rule B untouched) and corrects the 36 rows once. Rehearsal 46337842299: 36 corrected, 0 left, locks 7,588, SCU Rule B 0/1, UniSC starts kept. Noon +9 dated reconciled (UniSC 2027 calendar via the DW-13 recovery); 110651E 31 May 2027 lineage valid (UNSW evidence `28f89941`).


#### From Admin #1311 (AU launch feedback evidence, 27 Nov 2026)

### 27 Nov 2026 16:35 AEDT: AU launch feedback, read-only handover (Dot)

Calling chat: Mandeep in Dot. Return: **SS-Programme-Control**. No new production claims, writes, reads that incur spend, or canonical/consumer closure. The [master Feedback register](https://docs.google.com/spreadsheets/d/1JSyVwTMXLUE5SHZj-a5Iza4mmo5ZhtDtfEuIcnjhLgQ/edit#gid=1284342950) has owner notes verified by stable tracking ID; workflow statuses were not changed. Use existing assigned lanes and reuse their claims; this is supporting evidence, not a new release or work queue.

- **FB-6.C06-05 | S1-RM-Design / S1-Data-Gaps:** CC43 / 084516K: active AUD 36,720 annual (2026) agrees with the international course page; production has no 2027 international fee. Official CQUniversity 2027 International Courses and Fees PDF, p. 4, lists Rockhampton T1/T2 and AUD 15,000 first term / AUD 30,000 first year. Admit the 2027 first-year amount separately through the existing fees lane; retain 2026 and verify both consumer years. No 2027 intake rows found; refer published terms to the existing F-INT lane without inventing dates. [Official evidence](https://delivery-cqucontenthub.stylelabs.cloud/api/public/content/international-courses-and-fees-2027-1284947).
- **FB-4B.3-04 | S1-Scholarship-Claude:** EBCL 105139H: VU's 2027 Melbourne award terms cap tuition discount at 30%; 50%/70%/80% WAM are continuation thresholds for 10%/20%/30% discounts, not award values. Two active published records show 80% (891d08f5-0980-543b-a38a-8bd1e4df997a / db7492d6-e97c-5216-adeb-1afb196613ec); three other published main award rows show 30%. Reconcile editions/duplicates and verify the course association and both consumers via the existing scholarship lane; do not add a new award. [Official evidence](https://www.vu.edu.au/apply-to-study/scholarships/international-scholarships/vu-block-model-international-scholarship).
- **FB-4B.3-01 | S1-RM-Design / S1-Data-Gaps:** Official 2027 VU international course summary lists EBCL 105139H at AUD 17,750 per semester. Active canonical 2027 indicative annual fee AUD 35,500 agrees (two semesters); preserve fee and verify the year/basis on both consumers. Do not copy to 115486F: no active 2026/27 international fee or exact 2027 guide line found for that CRICOS code. [Official evidence](https://content.vu.edu.au/sites/default/files/documents/2026-08/2027-international-course-summary.pdf).
- **FB-4B.3-02 | S1-ELR / S1-Build:** For EBCL 105139H and 115486F, canonical IELTS 6.5 has empty components and no active PTE/TOEFL. Official VU course and current policy establish 6.5 overall / 6.0 each for EBCL. Confirm code-specific applicability and any explicit equivalent thresholds in the current policy before existing ELR admission; no inference from general undergraduate values. [Official evidence](https://policy.vu.edu.au/document/view.php?id=435).
- **FB-6.C03-01 | S1-Data-Gaps / S1-Build:** 064020M exists; no canonical specialisations. WSU handbook explicitly maps programme 4698 / 064020M to Health Services Management (T019); public WSU course page still names the stream. Reuse the claimed specialisation/relink work and stored snapshot; prove current international campus applicability before linking T019. Do not create another CRICOS course. Retest title/alias and stream on Website and Creator. [Official evidence](https://handbook.westernsydney.edu.au/2024-2025/programs/master-health-science/).
- **FB-6.C05-01 | S1-API-Frontend-Delivery / S1-Build:** Official 2027 CDU page directly pairs SPHA01 with Casuarina 111117H. Production catalogue contains 111117H; retain prior Portal title-search proof but the provider-code search is not verified fixed. Use the existing search/index alias route; no new course, no consumer contract change. [Official evidence](https://www.cdu.edu.au/study/course/doctor-pharmacy-spha01).
- **FB-6.C11+12-01 | S2-AER / S1-AER-Claude:** 113570D still has zero active AER at read-back. New admissible identity evidence to test, not scores: 2026 official HB003 handbook explicitly states 113570D and International onshore; the international health guide pairs the code with the offering. Use the existing identity gate to re-prove the current international evidence; no unchanged reread of the domestic-title tie, no inferred India/Nepal minimum, no lock bypass. [Official evidence](https://handbook.latrobe.edu.au/courses/2026/HB003).
- **FB-6.C01-02 | S1-ELR / S1-Build:** BP343 / 106623K: active IELTS 6.5, PTE 58 and TOEFL 79 still have no component scores. Official international section states IELTS 6.0 each, PTE 50 each, TOEFL iBT Australia R13/L12/S18/W21 and Cambridge 176/169 each. Use existing ELR path, preserve variant/effective edition and retest both consumers. [Official evidence](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bp343).
- **FB-6.C10-02 | S1-ELR / S1-Build:** MC197 / 077512F: same missing component pattern confirmed separately. Official international section states IELTS 6.5/6.0 each, PTE 58/50 each, TOEFL iBT Australia 79 (R13/L12/S18/W21), Cambridge 176/169 each. Use existing ELR path and verify exact course in both consumers. [Official evidence](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/masters-by-coursework/master-of-marketing-mc197).
- **FB-5.3-31 | S2-AER / S1-AER-Claude:** Carry forward existing Dot batch as provider-level sample, not confirmed original screenshot identity: MIT NSW 072669C, 072668D, 106235M have no active course AER; international bachelor policy India CBSE/CISCE average 60%, Nepal Grade 12 CGPA 3.0. Keep original course unspecified; reconcile claimed lane, use exact NSW evidence and existing reader qualification. Do not copy to VIC or postgraduate records. [Official evidence](https://www.mit.edu.au/study-with-us/international-students/entry-requirements).
- **FB-6.C06-03 | S1-ELR / S1-Build:** CC43 / 084516K: IELTS 6.0/5.5 each already complete; current course handbook states PTE Academic 54/46 each and TOEFL iBT 75/17 each; production holds the two matching overall scores with empty component objects. Reuse exact CC43 handbook evidence, preserve test edition and verify the existing ELR admission and Website/Creator read-back. [Official evidence](https://handbook.cqu.edu.au/he/courses/view/Cc43).
- **FB-6.C04-01 | S1-Data-Gaps / S1-RM-Design:** BBNS / 092944A (Melbourne City): no canonical 2027 intake rows; official 2027 VU international guide lists February, April, July and September. Use the verified international dates in the refinement below; this replaces the month-only instruction. Do not copy domestic start/close dates or carry Melbourne months to distinct CRICOS 092820B (no 2027 production intake rows; verify separately). Retest both consumers. [Official evidence](https://content.vu.edu.au/sites/default/files/documents/2026-08/2027-international-course-summary.pdf).

**27 Nov 2026 Dot evidence refinement: VU (supersedes interim evidence wording).**

- **FB-6.C04-01:** Evidence supersedes the earlier month-only instruction. For BBNS 092944A Melbourne City on-campus international starts, use day precision: 15 February, 26 April, 26 July and 27 September 2027. The official course page gives the dates and the 2027 guide binds Melbourne City to 092944A. The domestic January start and deadlines do not apply on this evidence; retain separate CRICOS 092820B. Sources: [Official source](https://www.vu.edu.au/courses/bachelor-of-business-bbns/international) and [Official source](https://content.vu.edu.au/sites/default/files/documents/2026-08/2027-international-course-summary.pdf)
- **FB-4B.3-02:** For exact EBCL 115486F, VU Sydney and Brisbane specify IELTS Academic overall 6.5 / each 6.0; TOEFL iBT overall 79 / L19 R18 W22 S19; PTE overall published as 58–64 / each 50 (preserve range wording; do not choose an unsupported single threshold); Cambridge Advanced overall 176 / each 169. Do not carry these campus-specific equivalents to 105139H. Sources: [Official source](https://www.vu.edu.au/vu-sydney/courses-at-vu-sydney/undergraduate-courses-vu-sydney/bachelor-of-early-childhood-education-and-leadership-vu-sydney) and [Official source](https://www.vu.edu.au/vu-brisbane/courses-at-vu-brisbane/bachelor-of-early-childhood-education-and-leadership-vu-brisbane)
- **FB-4B.3-01:** Exact EBCL 115486F Sydney and Brisbane 2026 fee now verified as AUD 16,900 per semester in the campus pages and 2026 campus guide. Keep year/campus/semester basis explicit; do not extrapolate to 2027 or copy the Melbourne 105139H fee. Campus-specific 2027 amount remains unverified. Sources: [Official source](https://www.vu.edu.au/vu-sydney/courses-at-vu-sydney/undergraduate-courses-vu-sydney/bachelor-of-early-childhood-education-and-leadership-vu-sydney) and [Official source](https://www.vu.edu.au/vu-brisbane/courses-at-vu-brisbane/bachelor-of-early-childhood-education-and-leadership-vu-brisbane) and [Official source](https://www.vu.edu.au/sites/default/files/documents/2025-10/2026-course-guide-sydney-brisbane.pdf)

Parked without an unchanged retry: Kaplan **FB-5.3-30** (34 previously confirmed in matching Portal scope; exact missing course/entity still unidentified); Adelaide College **FB-6.C07-01/02/03/04** (no authoritative match for the reported college and course code; 115770B and 115659A exist separately under Adelaide University and are not evidence of the reported identity). Do not merge the separate CDU combined Occupational Therapy registrations or reopen the existing WSU/CDU/Kaplan/Swinburne relink batch. Next target after these handoffs: exact Swinburne Business link identity using the existing relink evidence and other exact-code feedback (VU Business intake was checked above). An internal sync row or a previous Portal title hit does not prove Website/Creator data delivery. Closure requires exact identity, source-backed correctness and actual consumer read-back.

#### From Admin #1293 (configuration-first institute readers mandate, 27 Nov 2026)


## Standing mandate — configuration-first institute readers (Platform Admin, 27 Nov 2026)

AER and scholarship readers are plugin-like, versioned operational configurations executed by the existing PIM reader engine. Do not create a separate plugin runtime or executable code per institute. Reuse the s1303/s1304 lifecycle, Layer 2 source profiles/versions, registered reading settings, evidence, source recipes, qualified parser primitives and recovery knowledge. A provider can have multiple configurations by domain, source format, template/level and year; reusable format templates may be fitted to multiple institutes.

**Release boundary:** creating, fitting, updating, qualifying or requalifying a data-only configuration within an already deployed supported contract is routine governed operation, not a Pilot code change. No per-institute GitHub PR, migration, full CI or deployment. Use existing audited configuration writers, scoped claims, schema validation, stored evidence and targeted positive/negative qualification, then activate only under recorded applicable authority and existing gates. No arbitrary scripts/SQL/prompts, new parser primitive, permission/model/policy change, unqualified admission or consumer contract change under this exemption. Actual code, schema, parser engine or control changes retain Master Plan §3b and S1-Build release/CI. The documentation PR recording this rule is not a per-reader release.

**Configuration content:** provider/domain/source IDs and verified host/path/edition; format (HTML country table, country page, course section, PDF grid/columns, scholarship listing/detail/tier/accordion etc.); supported navigation and selection rules, exact identity and international audience anchors, field/column mapping, qualification/country scope, positive/negative sample evidence/hash and expected outputs, version, qualification status, activation authority, freshness/drift/retry limits, last successful outcomes, previous version and rollback. Keep raw evidence immutable. AI may propose structured settings, never executable code or authority. A configuration for one course or provider is not automatically qualified elsewhere.

**Lifecycle:** discover/reuse → propose/version → qualify on stored copies → audited activation where authorised → process existing queues → canonical admission/publication → Website/Creator readback → learn. Detect yearly edition rollover, moved source/verified host, changed headings/structure, missing expected markers, stale evidence or repeated no-yield. If within supported settings, propose next version, requalify and switch only under authority; retain previous known-good version for recovery only while still applicable, never serve stale values as current. Pause/hold only affected template/record when evidence fails; preserve exact failure and continue others. Unsupported structure requiring new code goes to the existing shared engine owner as a deduplicated issue, not a reader-specific CI habit.

**Parallel operation:** S2-Build owns shared lifecycle, S2-AER shared AER mapping/qualification, S1-AER-Claude AU, S3-AER-ChatGPT NZ/CA, S1-Scholarship-Claude AU, S3-Scholarship-ChatGPT NZ, S2-Scholarship-Readers CA after claim reconciliation; S1-Build sole shared engineering release owner. All lanes fit/configure/qualify existing reader types within their authorised scope; reuse stored evidence first; existing budgets/locks/qualification/publication/D9 controls remain. Prioritise feedback institutes and course-weighted gaps; report configurations proposed/qualified/activated, actual canonical gains and consumer readback separately. No new queue, scheduler, dashboard or spend. Scholarship activation remains protected where not covered by recorded scoped standing authority; qualify and prepare exact approval cohort, do not equate a no-CI direction with authorisation to activate all readers. Claude compacts and continues.

Implementation record: [Autonomous PIM institute reader lifecycle](2026-11-27-autonomous-pim-reader-lifecycle.md).

#### From Admin #1386 (s1358 main-green record)

The record is kept as `docs/platform/2026-11-28-s1358-main-green-trace-move.md`.

Pilot #1664 (WITT programme-table draft) is kept as `docs/platform/evidence/2026-11-26-pilot-1664-witt-programme-table.md` (description and full diff); the PR is closed unmerged.

#### S1-Build overnight release, 4 Dec 2026 01:00 AEDT (s1591 to s1596; overnight brief 3 Dec 23:40)

- **Live:** Pilot #1917 (s1591 WP0), #1918 (s1592), #1919 (s1593 to s1595); Admin #1582, #1583, #1584, #1585. Live migration head `20261213061000`. Migrations and md5 (each equal to its rehearsal): `20261213055000` D24 parity (14e9776f), `20261213056000` s1590 (2105bb5b), `20261213057000` s1591 (44ca4f9e), `20261213058000` s1592 (da40a176), `20261213059000` s1593 (16bc57c7), `20261213060000` s1594 (05800d71), `20261213061000` s1595 (e360be9e). Reader container redeployed once (version 9aeddf47, build f04bad379a1b).
- **WP0 PASS:** D24 migration in the repo byte for byte; `on_demand_requests.chat` (fi, aer, desc, s1); 0 adapters with fee, intakes or host_pages in admit_fields (828 cleared, before-state recorded); #1916 taken in and closed; #1894 kept.
- **WP1.4 PASS:** job 335b0741: three answers discarded on purpose, each item retried and recorded once (10 results, items_repeated 3). Pilot jobs may go above 500 items (WP1.1 bd6707c8, 93.7 min, 3 renewals).
- **WP2 page_meta_v1 and WP3 description_v1:** built, tested and deployed; jobs are refused at open by `pipeline.reader_jobs_route_check` until the Platform Admin runs `docs/paste/PASTE-20261204-s1596-reader-jobs-routes.sql` (md5 fab4592f; also opens entry_tables_v1; supersedes SS-Pilot C10). Nothing admitted.
- **WP4:** C1 manifest per job, C2 per item, one allocator view. Proven on fees and intakes (job e637b5a8, Curtin v2, 10 C2 rows) and scholarships (job 39a79446, 2 C2 rows); AER and descriptions wait for the same paste file.
- **WP5:** Stage 5 qualified on live in rolled-back probes: C01 to C32 all PASS (C01 at 1x, 2x and 10x; C07 control-row lock; C19 due once at 31 days; C21, C22, C24 built). Governed writes (fees, intakes) and the D19 backend PASS; nothing activated.
- **WP6:** Adelaide v3 qualified (fees 201/201, intakes 219/233; saved as v4). Swinburne v4 FAIL (fees 116/143, intakes 0/160). WSU fee lists re-read (2027 UG 72/73, PG 66/66; one same-year disagreement, 041109C). The other fee-list drafts need their schedules registered.
- **WP7:** Stage 6 plan `docs/platform/2026-12-04-gdam-stage6-two-cycle-plan.md` (plan only).
- **Pending paste:** `PASTE-20261204-s1596-reader-jobs-routes.sql` (run now).
- **Unchanged:** maintenance pause 2d8fc3ee; no Stage 6 run; no mapping activated; Admin UI parked; consumer APIs unchanged; Firecrawl 0 credits; container about US$0.011.

#### S1-Build, 4 Dec 2026 08:00 AEDT (Platform Admin instruction 07:15; s1597 to s1599; D33 cycle 1)

- **Live:** Pilot #1920 (s1597-s1599), Admin #1587. Live head `20261213064000`; md5 equal to rehearsal: 062000 56ed7730, 063000 f72354c4, 064000 b8dab4c6. Reader container build 5dd3c90bb595 (version 2100422e).
- **PASS:** WP2 page_meta_v1 (job 8a02c03a, 60 pages, titles 60, no CRICOS code on any Canadian page; SVG false codes fixed); WP3 description_v1 reading (20 of 20 same as DESC 166ab7e3 under the same mapping); WP0.2b crawl spend settled at pages stored (rows 271925-271929: 148, 200, 200, 1, 1); WP0.6 rebind from stored evidence; D34 write fences for AER, scholarships and descriptions; D35 Victoria University 02475D display name.
- **BLOCKED:** description admission: no qualification record for qwen3-30b with cdesc-source-grounded-v4 (1,739 descriptions were admitted under v4).
- **FAIL:** Swinburne v4 (html_scope already present): fees 116/143, intakes 0/160 equal sets (pilot lists more months).
- **D33 Stage 6 cycle 1 (PARTIAL):** fees and intakes activated for Curtin v2, Sydney v5, ANU v3, Adelaide v4, Murdoch v1; pause released only for provider-fee-ranges-refresh and fee-plausibility-guard (13 active cron). Fees admitted through the governed fence: 735 rows; ANU 106 to 262 courses with a 2027 fee; Sydney and Adelaide re-admitted identical values (349 rows). Intakes: 15 dates filled; reader-read intakes have no writer yet. Website v3 shows 32 of 32 sampled. Container about US$1.20; Firecrawl 0. Cycle 2 due 5 Dec 08:45 AEDT.
- **Results and 90-day lane output:** SS-Pilot project `claude/mailbox/s1-build.md` (S1-20261204-001 to 006).

### S1-Build record, 4 Dec 2026 12:05 AEDT (s1600, s1601; Platform Admin 10:51 items 0 to 2)

- **Released:** Pilot #1921 (s1600, no migration) and #1922 (s1601); Admin #1589, #1590. Live head `20261213065000`, md5 0a43b9b8, the same live as in rehearsal. Reader container build 7a9bd4f0d40a; callback v1.4.0.
- **Item 0, PASS:** the 2-minute pauses on build 5dd3c90bb595 were 20 refused result callbacks per La Trobe item, because the page text carries a NUL character. 59 items were lost, 1,180 callbacks refused. Results are now cleaned, and an unstorable or lost item is recorded as failed. Jobs can pin a build (`<route>@<build>`). Job d0848dd1: 59 of 59 read, longest gap 1.2 s. A job pinned to f04bad379a1b was refused.
- **Item 1, (a)-(e) built and live:** an unchanged fee is not re-admitted (Sydney rehearsal: 203 unchanged); read-back is judged by Website v3 and Zoho v3; refresh revisions are wired to the publisher; there is a governed writer for container intakes (Murdoch rehearsal: 28 admitted, 218 unchanged, 28 of 28 shown); the controller cycle runs through `mdg_cycle_start_v1`, `mdg_cycle_admit_v1` and `mdg_cycle_step_v1`. No cycle has run live. Cycle 2 waits for PA-008.
- **Item 2:** UTS v5 PASS (fees 97.2%, intakes 96.4%). Macquarie v5 FAIL (fees 92.5%). Monash v2 FAIL (fees 91.3%, intakes 0 of 241). All on build 7a9bd4f0d40a.
- **Not taken:** item 5 (PA-009), item 17 (PA-029), item 11 (held). Item 3 started.
- **Results:** SS-Pilot project `claude/mailbox/s1-build.md` (S1-20261204-007 to 010).

### S1-Build record, 4 Dec 2026 13:40 AEDT (s1602; Platform Admin 10:51 items 3 and 4)

- **Released:** Pilot #1923 and Admin #1592. Live head `20261213066000`, md5 a60e80a6, the same live as in rehearsal. fee-schedule-etl v0.9.8.
- **Item 3:** held fee schedules can now be dry-run but never applied. Per-session fees are annualised. Ranges, and codes with differing fees, are skipped.
  - PASS and made active: ACU, CDU, Flinders, Newcastle UG and Newcastle PGCW (each at least 99% the same as the live 2027 fees). Nothing was applied.
  - FAIL and still held: UoW v2 (94.9%) and VU v2 (93.1%). Their v1 rows are not retired.
  - BLOCKED: QUT and Federation (HTTP 403 on the direct read).
- **Item 4:** Swinburne v5 (draft), with "tuition" optional in the fee pattern. Fees 141 of 143. Intakes like with like 73 of 74. Saving it as qualified waits for the Platform Admin to accept the like-with-like basis.
- **Results:** SS-Pilot project `claude/mailbox/s1-build.md` (S1-20261204-008 ack, 011, 012).

### S1-Build record, 4 Dec 2026 17:35 AEDT (s1603 to s1606; Platform Admin 13:38 item 6, 14:17 (3), 16:02 P0 and 16:46)

- **Released:** Pilot #1924 (s1603), #1925 (s1604) and #1926 (s1605); Admin #1594, #1595 and #1596. The s1606 fix follows in this release.
- **Live head:** `20261213067000` md5 cfc5bcf3 and `20261213068000` md5 cfff9414, both the same live as in rehearsal. `20261213069000` (s1606) md5 72db7cec, rehearsed and rolled back.
- **Item 6 readers (s1603):** description-v1 and page-meta-v1 changes (defaults off, one heading list, the NUL heading-marker fix, symmetric title similarity, the open "Why" default dropped). Deployed in reader container build 972ead8e8182 (version 9921dbe5).
- **Cycle guard (s1604):** a cycle never overwrites a fee a pilot wrote after the cycle's read; it counts `unchanged:newer_value_kept`. Cycle 2 stays held for PA-008.
- **P0 (s1605):** route `description_summary_v1`, the model gateway Worker `studysearch-model-gateway` (version 3f0be570; key written from `OPENROUTER_MODEL_GATEWAY_KEY`; no public route), and the provisional qualification record (cdesc-source-grounded-v4, "Platform Admin D40, 4 Dec 2026"). The paste file (md5 e13c3043) was run by the Platform Admin.
- **s1606 fix:** the job-open gate `security.reader_job_open_v2` kept its own route list, so the first proof job (`b4b31d37`) was refused `HELD:UNKNOWN_ROUTE` before anything ran. s1606 adds the route there and maps its manifest domain to `descriptions`.
- **Spec change:** s1320 now names the one allowed https call in the reader gateway (the service binding to the model gateway).
- **Results:** SS-Pilot project `claude/mailbox/s1-build.md` (S1-20261204-016, 019, 020 and the proof result).

### S1-Build record, 4 Dec 2026 18:40 AEDT (s1607; Platform Admin 18:10 (3), PA-020 (b))

- **Release:** migration `20261213070000` (md5 32c4ccb6, rehearsed and rolled back). It changes `security.uni_adapter_mapping_qualify_v1` (pre-check db27234c).
- **What changes:** intakes are compared like with like when a mapping declares its teaching periods. The comparison uses the mapping's own campus and its teaching-period months or names, measured over the pages where the pilot holds a value in those periods. Mappings without declared periods are compared as before. The thresholds are unchanged. Qualifying never activates a mapping.
- **Rehearsal:**
  - Swinburne v5: fees 141/143, intakes 73/75. Passes and saves a qualified version (not active).
  - UTS v5: intakes 237/245. Passes.
  - Macquarie v5 and Monash v2: unchanged (whole set).
- **After merge:** Swinburne v5 is qualified on the live system and saved as a qualified version, not active. The result is in the outbox.
- **D42 (Platform Admin 18:01):** pilots do data fixes and set-up themselves. S1 keeps lane 3 (functions, triggers, migrations, container, Workers).
- **Cycle A (PA-008):** runs 5 Dec 08:45 AEDT through the controller path with Curtin, Sydney, ANU, Adelaide, Murdoch and UTS. Cycle B runs 24 hours later if A passes.
- **Results:** SS-Pilot project `claude/mailbox/s1-build.md` (S1-20261204-022 ack and the s1607 result).

### S1-Build record, 4 Dec 2026 19:05 AEDT (s1608; Platform Admin 16:46 (3), FI-20261204-019 (4))

- **Release:** migration `20261213071000` (md5 96b616b6, rehearsed and rolled back), fee-schedule-etl v0.9.9, and the Fee schedule run input `storage_path`.
- **What changes:** when the site refuses the direct read and the run names a stored capture, the schedule is read from that capture before any paid route.
  - The capture must be an evidence row taken from the registration's own address, and it must match its recorded sha-256.
  - Markdown captures (`.md`, `.md.gz`) are read as their table rows.
  - Apply records the capture itself as the evidence, labelled `text/markdown` for Markdown.
  - Apply stays per row when the run names codes, and a held registration is dry-run only.
- **Captures for the three universities:**
  - Deakin: `layer2/AU/entry-matrix/.../7cd02c21….md.gz` (evidence c8e701c8).
  - QUT: `pilot-au5/schedules/2c4f515c…/36c0a9f0….md` (evidence 0c90b41a).
  - Federation: `pilot-au5/schedules/9cc8ef21…/a973895b….md` (evidence 3c3092e7).
- **Results:** SS-Pilot project `claude/mailbox/s1-build.md` (the s1608 result with the dry runs).

### S1-Build record, 4 Dec 2026 19:40 AEDT (s1609; Platform Admin 18:16 (1))

- **Release:** migration `20261213072000` (md5 06cd595f, rehearsed and rolled back) and the reader gateway (cloudflare/reader-burst).
- **What changes:** description_summary_v1 cuts its spans from the course's whole bound stored page, as the legacy writer did (`courseTextPage` with `enrich.page_chars`, then `cdescSpans` with `enrich.course_description_min_quote_chars`), instead of the short description_v1 passage. The prompt, model, gateway and checks are unchanged, and there is no v5.
- **After merge:** the container is deployed, the 20 Sydney courses (job 8cdfcec1's list) are re-run, and the copied_sentence count is posted in the outbox.
- **Order:** s1607 (#1928) and s1608 (#1929) merge first; the test register here carries all three specs.

### S1-Build record, 4 Dec 2026 20:05 AEDT (s1610; Platform Admin 18:40 (1))

- **Release:** migration `20261213073000` (md5 dd77cdd8, rehearsed and rolled back) and the reader gateway.
- **What changes:** description summary items whose evidence has no `entity_id` take their course from the one course bound to that evidence in `coverage_course_pages`. Otherwise the item is refused with its reason. This affects 1,128 of the 1,215 ready courses.
- **After merge:** the container is deployed, the 20 UNSW courses (job b6cc0537's list) are re-run, and the result is posted in the outbox.
- **D43 (Platform Admin 18:33):** queued after this. Service identities (permission list to the outbox first), production preparation phases 1 to 3, and a self-improvement design note.

### S1-Build record, 4 Dec 2026 20:55 AEDT (s1611; Platform Admin 18:40 (3))

- **Release:** page-meta-v1 returns the page's named meta tags with offsets; a mapping may keep only the names it lists (`meta.names`). The reader container is redeployed. No migration.
- **For:** English reads UNSW's `meta-degree-faculty` from the 394 stored degree pages in one job (ENG-011 (4)).
- **Next:** D44 (the automatic validator), the first of the D43 items.

### S1-Build record, 4 Dec 2026 19:50 AEDT, database clock (s1612; Platform Admin 19:40 (1))

- **Release:** migration `20261213074000` (md5 f79dadb4, rehearsed and rolled back).
- **What changes:** fee identity accepts a digit check character, and a row of a qualified, gated official list keyed by CRICOS counts as identity on its own (D5, C17).
- **Rehearsal:** Flinders 483, ACU 149 and Newcastle 457 (list 081cff35) all prove; Newcastle list f38c83ad needs a qualification first (Fees & Intakes, D42). 7 stored unverified fees now prove.
- **Next:** Fees & Intakes re-applies its lists through its own path. D44 write contract `pilot_write_v1` posted (S1-030).

### S1-Build record, 4 Dec 2026 20:05 AEDT, database clock (s1613; Platform Admin 19:40 (4))

- **Release:** fee-schedule-etl v0.9.10. "AUD $x" cells are read as the amount (the Deakin guide, capture c8e701c8, read 0 of 236 rows before). The trailing IELTS column is not read. No migration.
- **Next:** Fees & Intakes dry-runs `deakin_2027_course_guide` from the capture (`storage_path` input).

### S2-Build record, 4 Dec 2026 21:05 AEDT, database clock (s1614; Platform Admin 19:40 queue (3); COORD-20261204-080 (5a), 087, 088; ruling C35)

- **Release (held before merge, ruling C35):** Pilot #1938 (head `aa330d7d`), migration `20261213075000` (md5 e923b1b1, rehearsed and rolled back: runs 47308428147, 47312206774 and 47322129042), edge function `ondemand-crawl` v1.1.0 (new `page.ts`).
- **What changes:** `security.ondemand_page_capture_v1(provider, url, reason, via, read)` captures exactly one address on the provider's own site or a subdomain, query string kept as given (only a #fragment is dropped). It reserves `ondemand.scrape_worst_credits` first (page limit 1), reads directly first ($0, robots.txt), then one Firecrawl scrape (read `firecrawl` goes straight to it), follows no links, stores the page with its sha-256, registers the evidence row and settles at the credits used. A redirect to another address, or a page whose `<html lang>` is not English, is not stored. `public.svc_ondemand_crawl_page_v1` records a capture only at its requested address.
- **D41 (COORD-087, 088):** an address with a language query parameter (language=, lang=, hl=, locale=) or a language path segment (the first segment, or one with a region such as zh-cn, whose language is in `ref.languages` and is not English) is recorded refused `HELD:NOT_ENGLISH` before anything is reserved or fetched. `ref.languages` (created if it does not exist; live it was empty and read by nothing) gains 191 codes (ISO 639-1 plus legacy widget codes).
- **Rehearsal:** UWA `…/BrowseCourses?year=2027&type=I#top` became `…/BrowseCourses?year=2027&type=I`, starting, 5 reserved. Bond `?language=zh-CN` and `/zh-cn/…` were refused with nothing reserved. Bond's English requirements page was accepted. Capture function md5 c36eb457, page writer md5 221f9e75. ref.languages: 191 rows, row level security on, 0 policies, grants postgres and service_role only (as live).
- **Not built:** a cancel route for a running crawl (not needed for one-page mode, COORD-088 (5)). Firecrawl's `DELETE /v2/crawl/{id}` makes it cheap; recorded as a follow-up with the D41 crawl change. Bond: two crawls on 4 Dec each spent 240 credits on `?language=` copies of one page.
- **Governance gap closed in this release:** `ref.languages` existed live with no creating migration (D43, PA-029); s1614 now creates it if it does not exist, before the seed, with row level security on and grants to service_role only as live, so a production build makes it (COORD-092 (4), 097).
- **Spec:** `cf-247-s1614-ondemand-page-capture-contract` (9 tests).
- **Next:** after merge, live read-back (migration md5, function md5s, edge version), then Fees & Intakes and English captures through it.

### S2-Build record, 4 Dec 2026 22:44 AEDT, database clock (s1616; COORD-20261204-109 (1), lesson T2)

- **Release (held before merge, ruling C35; merges after s1614):** Pilot #1939 (head `13d20695`), migration `20261213076000` (md5 86dc7e89, rehearsed and rolled back after s1614: run 47326705680).
- **What changes:** `pipeline.evidence_provider_v1(entity_id, metadata, evidence_id)` gives a stored page's university from the `entity_id` course, then `metadata.provider_id` (both as before, first), then `metadata.course_id`, then its bound courses when they are one university. `public.svc_reader_job_items_v1` and `public.svc_ondemand_submit_v1` use it, so the reader attaches each university's mapping without the caller passing it.
- **Backfill:** `entity_id` is set only where `metadata.course_id` is the page's only bound course: 22,727 pages, each recorded in `pipeline.evidence_entity_backfills` (before null, after the course). 1,039 bound pages keep `entity_id` null (several bound courses, or the binding names another course) and still find their university.
- **Why:** 23,766 of 24,124 bound course pages had `entity_id` null and only `metadata.course_id`, so fields_v1 read them with no mapping (4 Dec: 1 fee in 1,099 pages without the mapping, 128 with it).
- **Rehearsal:** 500 backfilled pages and 500 still-null pages: 0 without a university. md5s after: items 3625e58f, submit 24176f20, resolver 28f401aa.
- **Spec:** `cf-247-s1616-evidence-provider-resolve-contract` (4 tests).
- **Next:** after merge, live read-back (md5s, 22,727 backfill rows), then a fields_v1 yield check on a stored batch with no mapping passed.

### S2-Build record, 4 Dec 2026 22:44 AEDT, database clock (s1617; COORD-20261204-103, C37 (c))

- **Release (held before merge, ruling C35):** Pilot #1940 (head `bdfa36bc`). No migration. page-meta-v1 in the reader container; the container is redeployed after merge.
- **What changes:** with `body.on` in the mapping (off by default, so current answers are unchanged), page-meta-v1 returns `body`: the main-content heading (the first h1, else h2, that is not the site's own name, the page title's last part, nor a heading in `body.skip_headings`) and the first degree line. That is the heading itself when it holds a degree, else the first body line after it that does, with the most preferred match: Bachelor/Master/Doctor of …, an abbreviation in brackets or before Program, degree or Honours, PhD, then Honours. Offsets point into the stored page. Deterministic, no model.
- **Why:** description_v1 gave the degree on 6 of 20 Carleton programme pages and 0 of 20 Western calendar module pages; page_meta_v1 returned no heading on 187 Western module pages (their programme heading is an h2; Carleton's first h1 is the site banner).
- **Spec:** `cf-247-s1617-page-meta-body-contract` (5 tests).
- **Next:** after merge and the container redeploy, page_meta_v1 jobs with `{"body":{"on":true}}` on the stored Carleton (131) and Western (187) pages, measured against 6/20 and 0/20.

### S2-Build record, 5 Dec 2026 07:02 AEDT, database clock (s1618; COORD-20261204-119 item (3), PR-A; ruling C43, COORD-20261205-011 (3))

- **Release (ready to merge, ruling C35; merges after s1614 and s1616, which are live):** Pilot #1941 (head `c3c52b2f`), migration `20261213077000` (md5 b8c9e3b5; gate dry-run passed; stacked rehearsal with s1619 and the executed cases passed and rolled back, run 47413699421).
- **What changes:** `svc_reader_job_results_v1` refuses evidence outside the job's input manifest and counts a reused failure as a failure. `svc_reader_job_finish_v1` records every dispatched item without a result as failed (`receipt` missing) and takes `items_done`, `items_failed` and the new `items_missing` from the item rows, so results plus recorded failures equal `items_total`; a job closes done only when that holds, otherwise failed; a closed job keeps its state, time and single run row, so a repeated finish changes nothing. `pipeline.reader_job_receipts_v1` states each job's receipt.
- **Claim fencing (C43):** the dispatch puts the job's claim (claim_id, generation) in the manifest; the container sends its current claim with every callback and takes the renewed claim from each heartbeat answer (`svc_reader_job_heartbeat_v1` names it; pre-checked md5 3af68537); `ondemand-reader-callback` v1.5.0 puts the callback's claim on each result. A result whose claim is not the job's current claim is refused with a typed reason (CLAIM_STALE, CLAIM_WRONG_GENERATION, CLAIM_RECLAIMED, CLAIM_MALFORMED): not recorded, not acknowledged, no heartbeat credit, logged in the new `pipeline.reader_job_fence_refusals`. A result with no claim is recorded as before and counted as unfenced (`reader_job_items.fenced` false, `reader_job_receipts_v1.results_unfenced`), never as fenced, until a container build that sends the claim is the intended build (PR-F).
- **Why:** a job could close done with items that had no receipt (3 Dec: 4 jobs short by 252 items: fields_v1 6a96f851 and da7dd840, 191; description_v1 be13cf0f and 8f77d6c2, 61); and a late or replayed callback was accepted whatever claim it was sent under.
- **Executed cases (plan section 5, `tests/fixtures/s1618/c43-fence-tests.sql`, run 47413699421): 18 of 18 passed.** Valid fenced result; evidence outside the manifest refused; wrong generation refused; heartbeat renewal names the current claim; the superseded claim refused as stale; the current claim lands; earlier results unchanged; a repeated callback recorded once and not overwritten; the same item twice in one batch (one record, one repeat) and unfenced; reclaimed claim refused with no heartbeat credit; malformed claim refused; the receipt names 4 refusals and 1 unfenced; finish records the missing item and closes done, the repeat identical; a short job closes failed. Regression: 6a96f851 and da7dd840 (no manifest) incomplete with 191 unaccounted; be13cf0f and 8f77d6c2 complete with 61 recorded missing; their closed state stays done. md5s after: results f023ca61, finish c65a7e2d, heartbeat 45d11975.
- **Concurrency:** callbacks for one job serialise on the job row lock (`for update`); the cases run them in sequence inside one transaction, so true parallel delivery rests on that lock, not on a parallel test.
- **Spec:** `cf-247-s1618-reader-job-integrity-contract` (7 tests); `cf-247-s1600-reader-nul-gap-build-pin-contract` reads the callback's cleaning through v1.5.0.
- **Known unresolved:** finish and heartbeat callbacks are not fenced (their functions take no claim); the container half ships only with a new container build (candidate for PR-F).
- **Next:** deploy only when no reader job is open or running, then a 5-item canary judged on `reader_job_receipts_v1.complete`; read back migration and function md5s. No cycle.

### S2-Build record, 5 Dec 2026 07:02 AEDT, database clock (s1619; COORD-20261204-119 item (4), PR-B; C23)

- **Release (stacked on s1618; ruling C35; merges after #1941 is live):** Pilot #1945 (head `71401633`, rebased onto #1941 `c3c52b2f`), migration `20261213078000` (md5 7e0009e7; stacked rehearsals with s1618 passed and rolled back: runs 47343589001 and 47346115444, and with the C43 version of s1618, run 47413699421).
- **What changes:** `security.mdg_cycle_admit_v1` judges a cycle by the four C23 criteria and records their counts in `report.c23`. An incomplete receipt (or a job id with no job) holds the cycle `HELD:INCOMPLETE_RECEIPT` before anything is admitted. A cohort key without a source outcome, an admitted course without an acknowledged revision, or a value the consumers do not show holds it after admission. `security.reader_job_stop_v1` stops one reader job and completes its receipt at once (s1618 finish; the claim is kept until the stop proof). `security.reader_job_silent_sweep_v1` (job `reader-silent-sweep`, every 5 minutes, catalogued; settings `reader.silent_sweep_on`, `reader.silent_minutes`, `reader.silent_restarts_max`, `reader.stop_probe_batch`) restarts a silent job at most twice, then reports it for a person (it never stops a job), and probes stop proofs for closed jobs still holding a claim.
- **Rehearsal:** sweep restarted 0, exhausted none, probed 3; stopping a closed job answers JOB_NOT_LIVE; active schedules 14 (13 live plus this one). md5s after (unchanged on the C43 s1618): admit ddb4a806, stop 0881a347, sweep 445b2db6.
- **Review (5 Dec, bounded):** a container stopped by a results answer, or a dead one, never calls finish, so stop completes the receipt itself; the sweep does not stop jobs.
- **Spec:** `cf-247-s1619-controller-completion-contract` (5 tests).
- **Open questions for a ruling:** a cycle held REVISION_UNACKNOWLEDGED is not re-checked by itself; a refused job holds its cycle as an incomplete receipt.
- **Next:** after #1941 is live and its canary complete: rebase onto main, dry-run gate, merge when no reader job is open or running, then a 5-item canary. No cycle.

### S2-Build record, 5 Dec 2026 07:10 AEDT, database clock (s1624; COORD-20261205-011 (6), COORD-20261205-003; portal only)

- **Release (ready to merge, ruling C35; version 076500 sits between the live head 076000 and PR-A 077000, so it merges first):** Pilot #1947 (head `0ff554a1`), migration `20261213076500` (md5 f1ae8778; rehearsed and rolled back, runs 47415234738 and 47415548801).
- **What changes:** `portal.primary_fee_v1` (pre-checked md5 deaac05f, same signature) shows the latest fee year among a course's annual and indicative-annual options (the older label "current indicative annual international tuition" read as indicative, as the website reads it); within one year an exact yearly fee comes before an indicative one, then the most recently checked. An earlier year shows only when no later one is held, and the card names its year. Whole-course totals stay out of the yearly card.
- **Why:** the UOW 120535D card showed "A$45,954 per year · 2026 fee" while a 2027 fee was held: the function took only basis annual and preferred the current calendar year over a later one.
- **Rehearsal (11,290 courses with fee options):** 120535D shows 2027, A$49,194; 0 courses show a year older than their latest yearly option; the year now matches the website and Zoho choice (`api.website_v2_latest_fee`) for every course except 212 whose latest option is a whole-course total (before: 1,594 differed). md5 after f186be4d.
- **Spec:** `cf-247-s1624-portal-latest-fee-year-contract` (3 tests).
- **Next:** merge on green; read back the function md5 and the 120535D card.

### S2-Dev-B record, 5 Dec 2026 06:05 AEDT, database clock (s1620; COORD-20261204-120 PR-C; ruling C35)

- **Release (held before merge, ruling C35):** Pilot #1943 (head `e8a8b2b4`), migration `20261213080000` (md5 ff5b2ef6, rehearsed and rolled back: runs 47338921775 to 47339772197, then 47401988364 on the 2,571 receipts of 05:47). No edge function. Merges only after 20261213077000 and 20261213078000 (Chat A) are merged and deployed, and once its object names are checked against plan §2/§3.
- **What changes:** pilot write receipts (`pipeline.admin_control_events` with `detail.contract = 'pilot_write_v1'`, or the older `action = 'pilot_write_v1'` rows; 1,246 on 4 Dec) get validator outcomes. `security.pilot_write_validate_v1(event)` finds the live row the receipt names (`pipeline.pilot_write_validator_targets`, 12 tables, and `pipeline.pilot_write_validator_routes`, 13 routes for receipts that do not name their table, matched on the stable action code (C36) or the write label) and records one of five states in `pipeline.pilot_write_outcomes` (append-only): `valid`, `invalid`, `cannot_validate`, `recovered`, `superseded_by_newer_valid`, with a reason, the compared and mismatched keys, the evidence check and, for a sample of fees and intakes, the consumer read-back (`security.fee_readback_v2`, `security.intake_readback_v1`, read only). `security.pilot_write_validate_batch_v1(limit)` works newest first; `security.pilot_write_outcomes_report_v1(since)` counts receipts with no outcome as not validated, never as an outcome.
- **Not changed:** the receipts table (no trigger, no index), readers, controllers, pilot write paths and every existing function. Validation only reads live rows: no coupling to the writer, no quarantine, no suspension. No cron or job; execute is owner-only until s1622. Six `validator.*` settings (G2).
- **Rehearsal:** at 00:00, 1,240 receipts in 7.8 s, 0 errors. By 05:47 lanes had written 2,571 receipts, and 1,106 of the newest used write labels the routes did not know (`c44_*` fee writes, `course_url_set`), so routes now also match the stable action code; the manual-lock check also covers the compared columns (course_url carries 3,016 locks). After the fix, the newest 2,000 in 2.4 s: valid 1,825; cannot_validate 175 (projection refresh requests 165, summaries with no row 9, table not registered 1); 0 without a route. The first run timed out because every fee and intake was read back (about 0.6 s each), so read-back is now a per-run sample (`validator.consumer_readbacks_per_run`, 10).
- **Finding for S2-AER (no change made):** event 75144 (`d40_entry_row_value_from_quote`, entry row 1566448e) records `status` proposed in its after value; the live row has been active since 18:34 AEDT, before the receipt was written at 21:05. The values match; the receipt's after describes the original proposal.
- **Spec:** `cf-247-s1620-pilot-write-validator-outcomes-contract` (9 tests).
- **Next:** after merge, live read-back (migration md5, function md5s, settings), then the first live validation run through an authorised route and its report.

### S2-Dev-B record, 5 Dec 2026 06:55 AEDT, database clock (s1621; COORD-20261204-120 PR-D; ruling C35)

- **Release (held before merge, ruling C35):** Pilot #1944 (head `4c7784a4`), migration `20261213081000` (md5 6359be51, rehearsed with s1620 in one rolled-back transaction: runs 47341641974, 47402184765 and 47412735097). Merges after Pilot #1943 (s1620) is merged, deployed and read back, and after the plan §2/§3 check.
- **What changes:** the s1620 validator gets recorded runs (`security.pilot_write_validator_run_v1(kind, limit)`, kinds batch, recheck and qualify, in `pipeline.pilot_write_validator_runs`, refusals included) with recovery invariants: R1 one run at a time, a second refused at once (`RUN_IN_PROGRESS`) and never queued; R2 a run and its outcomes commit together; R3 every outcome written in a run carries its run id; R4 reconciled from the outcome rows (no receipt twice; batch outcomes equal validated plus errors), else kept unreconciled; R5 batch and recheck need a passing qualification of the validator as it is now (md5 of its functions, targets, routes and `validator.*` settings, per ruling C45, the s1622 switch excepted; `validator.require_qualification` 1). A pass permits runs and switches nothing on. Recheck validates invalid outcomes again after `validator.recheck_minutes` (60), so a lane's own repair shows as recovered; it writes no data table.
- **Qualification:** `security.pilot_write_validator_qualify_v1()` runs 23 fixture cases (every state and reason, evidence checks, refusals, append-only) in a sub-transaction that is always rolled back; it writes only synthetic receipts (area `validator_qualification`) and its own fixture table, never a catalogue row, manual lock, review item or evidence row. Results are kept in `pipeline.pilot_write_validator_qualifications`. The manual-lock case has no fixture (this lane does not write `manual_locks`).
- **Concurrency:** `scripts/ci/validator-concurrency.sh`, started by hand from `.github/workflows/pilot-write-validator-harness.yml` after deploy, in rolled-back sessions only: a second run is refused without waiting; two validations of one receipt serialise.
- **Rehearsal (05:59, 2,571 receipts):** batch with no qualification refused (NOT_QUALIFIED); qualify 23 of 23 passed (validator md5 6fb80cf6), nothing kept; batch 2,000 reconciled (valid 1,825, cannot_validate 175); recheck 0, reconciled; the next batch took the other 571 and reconciled (valid 475, cannot_validate 91, superseded 4, invalid 1: event 75144).
- **Not changed:** no s1620 function is replaced (three md5 pre-checks); no cron or job; execute owner-only; nothing dropped or deleted; G3 untouched.
- **Spec:** `cf-247-s1621-validator-recovery-qualification-harness-contract` (9 tests).
- **Next:** after merge, live read-back; run the harness workflow (concurrency and rolled-back qualification); a recorded qualification and any schedule are separate, deliberate steps.

### S2-Dev-B record, 5 Dec 2026 06:55 AEDT, database clock (s1622; COORD-20261204-120 PR-E; rulings C25, C45, D43; C35)

- **Release (held before merge, ruling C35):** Pilot #1946 (head `87656cba`), migration `20261213082000` (md5 7d68a181, rehearsed with s1620 and s1621 in one rolled-back transaction: run 47413088188). Merges after #1943 and #1944 are merged, deployed and read back (COORD-20261205-007 (5)), with the switch off.
- **What changes:** service identities as hashed-token capabilities in `pipeline.service_capabilities` (token sha-256 only; lane; kind `pilot_lane` or `build`; operations and tables in scope; expiry, rotation with an overlap, revocation; one current identity per lane, D43). `security.pilot_write_service_entry_v1(token, operation, limit)` finds the identity by the token's hash and applies the C25 gate (`security.pilot_write_service_gate_v1`): unknown identity, revoked, expired, unknown operation, operation or tables out of scope, `validator.unattended_writes` off, or no passed live qualification of the validator as it is now (s1621 md5 of functions, configuration and settings) are each refused; only then does it start the s1621 run. Operations are a registered list (`pipeline.service_operations`: validator batch and recheck). Every call is logged in `pipeline.service_entry_log` (append-only, no token). Issue, rotate and revoke are the Platform Admin's tools (token shown once).
- **Shipped off:** `validator.unattended_writes` 0, no token issued, no grant to any role (execute owner-only: s1620/s1621 and the entry are reachable by no service role), no cron or job. Attended use is unchanged. Deploying activates nothing.
- **Rehearsal:** self-test 24 of 24 (missing, unknown, revoked, expired and out-of-scope capabilities refused; permission boundary per identity and operation; switch off refuses everything unattended; no or unbound qualification refused; a bound qualification allows a reconciled run; rotation and its overlap; one identity per lane; attended run unchanged; every call logged without a token). After the migration: switch 0, 0 capabilities, 0 log rows, 0 non-owner execute grants.
- **Spec:** `cf-247-s1622-service-identities-c25-contract` (8 tests).
- **Next:** after merge, live read-back and `select security.pilot_write_service_selftest_v1()`. Turning anything on is the Platform Admin's: a recorded live qualification (s1621), a token per lane (`security.service_capability_issue_v1`, stored as a secret), a grant to the calling role, then the switch.

### S2-Build record, 5 Dec 2026 07:29 AEDT, database clock (s1625; COORD-20261205-024, Platform Admin 07:13)

- **Release (ready to merge, ruling C35; independent of s1618 and s1619):** Pilot #1948 (head `a9621e86`), migration `20261213076700` (md5 bf8611b8; rehearsed and rolled back with its executed cases, run 47418713648).
- **What changes:** a course is queued (`pipeline.sync_priority_events`) on every pilot_write_v1 receipt that names it (lane 0, served first) and on any real change to its `catalogue.courses` or `search.course_documents` row (lane 1; timestamps alone are not a change). The existing `website-sync-check` and `zoho-sync-check` runs rebuild queued courses first (`security.sync_priority_drain_v1`, at most `batch.sync_priority` a run, same build, hash and store rules as the scans), Zoho only after the website (it reuses the website item); the rolling scan uses the rest of each run and stays as the safety net. Lag from change to stored item is logged per run (`pipeline.sync_priority_runs`). `security.sync_item_readback_v1(course ids)` compares each stored Website v2 and Zoho item with a build made now: showing, stale, missing, not published or not in scope, and whether a change is queued. Settings `sync.priority_on`, `batch.sync_priority` (200), `sync.priority_keep_hours` (24). Pre-checked: website_sync_check_v1 f8095625, zoho_sync_check_v1 ea89266f (replaced in place), website_sync_item_v1 cd15a2cb, zoho_sync_item_v1 a4dce41e.
- **Why:** a pilot change reached Zoho one to two hours late (UOW 120535D's Zoho item at 07:15 still had the old link stored at 01:31); Zoho calls v2 only.
- **Rehearsal (13 of 13 cases):** of 32 courses pilots changed in the last day, the stored website and Zoho items were 32 of 32 stale; after the drains 32 of 32 showing on both, lag under 0.5 s in the run; 120535D showing on both; timestamp-only and identical-value updates queue nothing; Zoho waits for the website; both checks drain first inside their own run. md5s after: website_sync_check_v1 1d5f5bbd, zoho_sync_check_v1 cb42441f, drain 08b69c66, read-back 79a4ccdf.
- **Note:** the drain removes events both consumers have served once older than `sync.priority_keep_hours` (a consumed queue; the migration deletes nothing). The read-back is a function for Coordination; folding it into fee_readback_v2, intake_readback_v1 and the C23 admit is a separate decision.
- **Spec:** `cf-247-s1625-changed-courses-sync-first-contract` (5 tests).
- **Next:** merge on green; read back the md5s, then the first `pipeline.sync_priority_runs` rows and `security.sync_item_readback_v1` on 120535D.

### S2-Build record, 5 Dec 2026 08:02 AEDT, database clock (s1619 addendum, C46 and C47; s1626; corrections)

- **s1619 addendum (rulings C46, C47; COORD-20261205-030 (4)):** PR-B is Pilot #1949 (replaces #1945, closed when its base branch was deleted; head `7dbbae9d`), migration `20261213078000` (md5 9632eb4e). C46: a cycle held HELD:REVISION_UNACKNOWLEDGED is re-checked by every `mdg_cycle_step_v1` call and the silent-job sweep (`security.mdg_cycle_revision_recheck_v1`), its unacknowledged courses published again, admitted once acknowledged, ended with result failed after `mdg.revision_recheck_hours` (24). C47: a job refused at submit gets a terminal receipt (`security.reader_job_refused_receipt_v1`, from `reader_job_open_v2` and the admit; items recorded refused, `reader_job_receipts_v1.recorded_refused`); the admit reports its keys as `refused:<reason>`. Also pre-checked: step 17e01f5b, open_v2 259e96ff. Rehearsal 47424354903: 8 of 8 cases; md5s after: admit 8f425294, step 633ab278, open_v2 1d88ab2d, stop 0881a347, sweep 1bec0844; active schedules 14. Found: `reader_job_open_v2` cannot store HELD:UNKNOWN_ROUTE (reader_jobs_route_check rejects the unknown route), so an unknown route raises instead of being refused; not changed here.
- **s1625 renumbered:** migration `20261213077500` (was 076700; PR-A's 077000 went live first); content and md5 bf8611b8 unchanged; Pilot #1948 head `2bc6340c`.
- **s1626 (PA-046, Platform Admin D48, 5 Dec 07:42):** Pilot #1950 (head `f4b994c6`) adds the six tmp-* functions of 3 Dec to the fixed retired list of the Deploy edge functions workflow; their live source is archived on `s2-overnight-2026-12-05` under `docs/archive/tmp-functions-20261203/` (commit `7e024c1`, manifest of versions and file sha256). After merge: Deploy edge functions with `delete_functions` for the six, then a read-back of the function list. Spec `cf-247-s1626-retire-tmp-functions-contract` (2 tests).

### S2-Dev-C record, 5 Dec 2026 07:50 AEDT, database clock (s1623; COORD-20261204-121, PR-F)

- **Release (ready to merge, ruling C35; merges after PR-E):** Pilot #1942 (head `903bb1ab`, rebased on main `e7aad5b` after s1618 merged), migration `20261213083000` (md5 f848dac2, rehearsed and rolled back on the live head 20261213077000: run 47421352802; earlier heads: runs 47339314632, 47346010559). Branch `s2/pr-f-cycle-a-readiness`.
- **What changes:** (1) setting `cycle.intended_reader_build` (empty), set only by `security.reader_build_confirm_v1(build, reason)`: Platform Admin, with a reason, for a build a finished reader job ran; each confirmation is a row of `pipeline.reader_build_confirmations`. `security.reader_build_intended_v1()` returns the build only while the setting equals the latest confirmation and never reads jobs. (2) Trigger `mapping_qualification_bind` adds `reader_build`, `settings_sha256`, `bound_at` and `version_tested` to a new qualification whose tested job recorded its build; `pipeline.mapping_qualification_binding_v1` reports earlier ones as "not bound to a build". (3) Read-only C23 evidence: `pipeline.mdg_cycle_c23_receipts_v1` (reads the merged s1618 `reader_job_receipts_v1`, with `results_unfenced` and `claim_refused`), `mdg_cycle_c23_sources_v1`, `mdg_cycle_c23_refresh_v1`, `mdg_cycle_admitted_rows_v1`, `security.mdg_cycle_c23_readback_v1` (Website v3 IN and Zoho v3) and `security.mdg_cycle_c23_evidence_v1` (with the s1619 controller's own report.c23 verdict beside it and `agrees_with_controller`); the cycle guard apart in `security.mdg_cycle_guard_evidence_v1`. (4) `pipeline.mdg_cycle_proposals` (cycle-a: Curtin v2, Sydney v5, ANU v3, Adelaide v4, Murdoch v1; UTS v5 held out) and `security.mdg_cycle_a_evidence_pack_v1(cycle, label, save)` with sha256, kept in `pipeline.mdg_evidence_packs`. Settings `cycle.evidence_readback_max` (2000) and `cycle.evidence_detail_max` (25). Integration fixture `supabase/tests/s1623_cycle_a_readiness.sql`, runner `scripts/ci/db-test.sh`, hand-started workflow `db-integration-test.yml`.
- **Why:** a cycle's build was only ever the latest observed one (d1e088d9900c is a candidate, not a decision), qualifications did not record the build they were tested on, and the C23 criteria had no read-only evidence.
- **Measured:** no build confirmed; all nine qualified or active mappings not bound to a build. None of the five proposed qualifications ran on d1e088d9900c (Sydney, ANU and Adelaide on 9ceffa9b193d; Curtin's job recorded no build; Murdoch has no tested job). Cycle A ready: false, blockers per university: not bound; no intended build confirmed.
- **Spec:** `cf-247-s1623-cycle-a-readiness-evidence-contract` (7 tests).
- **Next:** Platform Admin confirms the intended build (`security.reader_build_confirm_v1`), the five are requalified on it, then the pack is regenerated. Nothing in s1623 starts, admits or steps a cycle.

### S2-Build record, 5 Dec 2026 08:44 AEDT, database clock (s1627 relay mailbox; PR-B and s1626 live)

- **Live since the last record:** PR-B Pilot #1949 merged `244e812e` (08:31, quiet window); read back head `20261213078000`, admit 8f425294, step 633ab278, open_v2 1d88ab2d, stop 0881a347, sweep 1bec0844, recheck a95ab467, refused receipt b4804207 (all = rehearsal 47424354903), job `reader-silent-sweep` active, schedules 14. PR-B canary (C51): job 9b165dc6, 55 items, complete, 55 results, 0 claim refusals. s1626 Pilot #1950 merged `aa836f3c` (08:32); Deploy edge functions run 47430928970 deleted the six tmp-* functions; the live function list holds none.
- **s1625 lag (first rows):** website median 16 s (largest 58 s), Zoho median 77 s (largest 117 s) from change to stored item; a batch of 117 changed courses was rebuilt in one run each.
- **s1627 (ready to merge after PR-C to PR-F, ruling C35):** Pilot #1951 (head `e7c743b5`), migration `20261213084000` (md5 73acf3ea; rehearsed and rolled back, run 47431313705: 8 of 8 cases). `pipeline.chat_relays` (one row per message id, never overwritten) and `pipeline.chat_relay_reads` (each recipient's own read); `security.relay_post_v1(from, to, msg_id, re, type, body)` stores once and says whether a repeat's body matches; `security.relay_inbox_v1(code)` returns the unread relays to that code, several codes or ALL, oldest first, and marks them read for that code only. Row level security on, service role only, no catalogue effect. Spec `cf-247-s1627-relay-mailbox-contract` (3 tests).
- **Next:** merge after S2-Dev-B's PR-C to PR-E and S2-Dev-C's PR-F; then each chat posts with relay_post_v1 and reads relay_inbox_v1 at the start of each turn.

### S2-Dev-B record addendum, 5 Dec 2026 09:37 AEDT, database clock (s1620, s1621, s1622; rulings C58, C61, C22, D44; COORD-20261205-062, -075, -076; C35)

- **New heads (supersede the heads in the S2-Dev-B records of 06:05 and 06:55):** Pilot #1943 s1620 head `a3f425a5`, migration `20261213080000` md5 58ed024e; #1944 s1621 head `6c24b4d2`, migration `20261213081000` md5 82e55d39; #1946 s1622 head `27364aaf`, migration `20261213082000` md5 04ca77cb. All rebased above s1627 (078500). Merge order: 080000, 081000, 082000, each above main at its own merge (s980).
- **s1620 rebuilt to C58/C61:** a write is valid only if the cited evidence exists with its sha256, the source exists, the row belongs to the receipt's course, the stored value equals the after value, the field's machine check passes (fees and intakes: v3 read-back; scholarships: publishability; descriptions and AER: the receipt's Layer 4 item approved or edited_approved, read, never re-run, C61), and for a consumer-facing course field an acknowledged refresh revision after the receipt plus the stored Website v2 and Zoho items showing (security.sync_item_readback_v1, C49). Missing receipt parts give cannot_validate naming each part, never invalid. Read-back beyond a run's allowance is deferred to the next run, never skipped. Latency recorded. Fee plausibility: security.fee_plausibility_row_v1, a read-only copy of the four rules of security.fee_plausibility_check_v1 (md5 113fadd4642c4053578a4213038793b9); parity with the raised flags 52/52 (option (a), no stopgap).
- **States:** C58 adds needs_review (layer 1 plausibility flag) and would_restore (recovery switched off) to the five locked states of plan section 3 (COORD-20261205-075).
- **s1621 rebuilt to C22/D44:** security.pilot_write_recover_v1 locks the row and re-checks in the same transaction that the bad write is still current (a newer write is validated first; superseded_by_newer_valid if valid), that the row still holds its value, and that no manual lock or pending Layer 4 item applies. It goes back over invalid writes to the last valid one, never past a newer valid correction and never over an unsettled one; with no previous valid value it restores nothing. The restore is the same row update with the full row before and after in its own pilot_write_v1 receipt (area validator, by 'validator'). validator.recovery_writes ships 0: off, it records would_restore with the row and the values. Run kind recover added; R1 to R5 kept. The qualification pack runs 24 validator cases and the seven C22 cases plus the switched-off case, rolled back, with the switch set to 1 inside the block, and records the live missing parts by area.
- **s1622:** unchanged apart from its pre-checks of the rebuilt s1621 functions. validator.unattended_writes 0, no token, no grant.
- **Rehearsals (rolled back):** s1620 run 47436287927 (1,967 receipts in 4.0 s, 0 errors; valid 3, invalid 6, cannot_validate 1,958; missing parts: source 725, evidence 655, refresh_acknowledged 238, evidence_sha256 94, consumer_showing 37). s1620 + s1621 run 47438484543 (qualification 32/32; batch 1,967 reconciled; recover run on 6 invalid writes: 0 restored, reconciled). s1620 + s1621 + s1622 run 47439316655 (s1622 self-test 24/24; qualification 32/32; both switches 0, 0 capabilities, 0 non-owner execute grants).
- **Specs:** s1620 11 tests, s1621 9, s1622 8.

### S2-Build record, 5 Dec 2026 10:07 AEDT, database clock (s1628 page_text_v1; s1627 renumbered and live)

- **s1627 live:** renumbered 084000 → `20261213078500` (COORD-20261205-061 (3); content and md5 73acf3ea unchanged), Pilot #1951 merged `5e5c8349` (09:11); read back relay_post_v1 b528a707, relay_inbox_v1 0f8e5982, row level security on, no anon or authenticated grant.
- **s1628 (ready to merge on green, ruling C35):** Pilot #1952 (head `55e5bc4d`), migration `20261213078600` (md5 51e7c7d8; rehearsed and rolled back with the paste file's constraint change and the executed cases, run 47443975084: 4 of 4). A reader route `page_text_v1`, no AI, for any stored page: the prepared page text (text-prep-v3, capped by the new setting `page_text.max_chars`, 100,000, full length reported), the title, the h1 to h3 headings, every same-host link with its anchor text (at most 500, total reported) and the printed CRICOS codes, for HTML (page-meta-v1's readers) and markdown captures. New module `supabase/functions/coverage-sweep/page-text.ts`, container route `/page-text-v1`, gateway mapping. `svc_ondemand_submit_v1` (pre-checked 24176f20; after 9ef95a72) accepts the route for any stored evidence and passes the options; `reader_job_open_v2` (pre-checked 1d88ab2d; after 2f542f1c) accepts it. It replaces the fields_v1 link-extraction ask (COORD-20261205-061 (4)).
- **Before the route can run:** (1) the Platform Admin runs `docs/paste/PASTE-20261205-s1628-page-text-route.sql` (widens `reader_jobs_route_check`; it checks the current list first); (2) the next reader container build is deployed, which changes the reader build hash Cycle A pins: a decision for Coordination (PR-F, intended build). That build also carries s1617 (page-meta body option) and the C43 claim sending.
- **Acceptance on stored pages (COORD-20261205-088 (2); read-only probe workflow run 47444380232, the module on the stored copies, SHA-256 checked):** Queen's admission-requirements pages (saskatchewan: 21 headings, 55 links, 11,276 characters; university-transfer: 12 headings, 58 links), Carleton programme pages (environmental-studies: 8 headings, 51 links; undeclared: 3 headings, 40 links), Western Modules.cfm (ModuleID 21123: 2 headings incl. the programme h2, 55 links; 21262: 5 headings, 47 links) and the Flinders scholarship page 851f1160 (3 headings, 131 links, 7,768 characters): all read, all SHA-256 equal, no CRICOS code printed on these pages. HTML comments are now left out of the text (one remained on the Flinders page).
- **Spec:** `cf-247-s1628-page-text-route-contract` (4 tests, including unit cases on HTML and markdown pages).

### S2-Build record, 5 Dec 2026 11:45 AEDT, database clock (s1628 merged and live; s1629 discovery crawl page limit)

- **s1628 merged and live (COORD-20261205-091, 092):** Pilot #1952 merged `f31a883d` (00:34:55 UTC), ahead of S2-Dev-B's #1943. Deploy on merge 47455410953 succeeded. Read back: live head `20261213078600`; `svc_ondemand_submit_v1` 9ef95a72, `reader_job_open_v2` 2f542f1c (both equal to the rehearsal); setting `page_text.max_chars` 100000; `reader_jobs_route_check` still the nine-route list until the paste file `PASTE-20261205-s1628-page-text-route.sql` is run; 14 active cron jobs. Container deploy: GO from COORD-092, after the paste file, in a quiet window, then the seven-page canary. That build also carries s1617 (page-meta body option) and C43 claim sending (s1618).
- **s1629 (ready to merge on green, ruling C35; COORD-20261205-067 (2b)):** Pilot #1953 (head `65ffa8d5`), migration `20261213080500` (md5 c46f35e7; pre-check `ondemand_discovery_crawl_v1` md5 3a76fce6). New `security.ondemand_discovery_crawl_v2(…, p_page_limit)`: a given page limit (1 to the new setting `ondemand.crawl_page_limit_max`, 1000, range 10 to 5000) is the crawl's page limit, credit cap, spend reservation and dispatch limit, and the result says `limit_source`. Without one, v2 is the live v1 body byte for byte (the D24 limit). `ondemand_discovery_crawl_v1` keeps its five arguments, role check and grants and runs v2 with no limit; `ondemand_crawl_start_v1` and other callers are unchanged. It is a new function rather than a sixth argument on v1, because that would need the five-argument function dropped or would leave ambiguous overloads.
- **Rehearsal (rolled back) 47456454126:** 7 of 7. Given limit 100 recorded; default 628 for Flinders (483 × 1.3); v1 equals the default; 0 and max+1 refused; grants equal (owner only); started with 100 inside the rolled-back run: limit, reservation and dispatch 100, `limit_source` argument. md5 after: v1 15eb89ae, v2 e9b9aba8, `ondemand_crawl_start_v1` unchanged 0aa07e11. No crawl row kept.
- **Spec:** `cf-247-s1629-discovery-crawl-page-limit-contract` (5 tests; fixture `tests/fixtures/s1629/`).

### S2-Dev-B record addendum, 5 Dec 2026 11:53 AEDT, database clock (s1620 merged and live; new heads for s1621 and s1622)

- **s1620 merged and live (COORD-20261205-090):** Pilot #1943 merged `4cf1bcf` (11:36:34 AEDT), after s1628's #1952. Deploy on merge 47455614162 succeeded. Read back 11:51:57: schema_migrations holds 078500, 078600, 080000; statements md5 for 080000 58ed024e (= the record); fee_plausibility_row_v1 bcde7387 and fee_plausibility_parity_v1 55f2f640 present, fee_plausibility_check_v1 113fadd4 unchanged (checked by Coordination); 0 outcomes; 0 non-owner execute grants. The switches `validator.recovery_writes` and `validator.unattended_writes` arrive with s1621 and s1622 and ship at 0.
- **New heads (rebased after #1943's squash merge; migration files byte-identical):** #1944 s1621 head `ca80ecbc` (081000, md5 82e55d39); #1946 s1622 head `b7bfbdf2` (082000, md5 04ca77cb). These replace the heads in the 09:37 addendum (a3f425a5 was #1943).
- **Merge order (COORD-20261205-094):** S2-Build's #1953 s1629 (080500) merges before #1944 (081000), then #1946 (082000), then S2-Dev-C's #1942 (083000) last.

### S2-Dev-B record addendum, 5 Dec 2026 12:25 AEDT, database clock (s1621 merged and live; new head for s1622)

- **s1621 merged and live (COORD-20261205-094):** Pilot #1944 merged 12:19:46 AEDT by auto-merge (after #1953 passed its 20-minute wait unmerged); Deploy on merge succeeded. Read back 12:21: head `20261213081000`; statements md5 82e55d39 (= the record); `validator.recovery_writes` 0; 0 qualifications, runs, fixtures and outcomes; no grants to anon, authenticated, service_role or PUBLIC on the new objects. Coordination read back the head and the switch at 12:24.
- **New head for s1622 (rebased onto main after #1944's squash merge):** #1946 head `6ec75fcf` (replaces b7bfbdf2). Git tree identical (11d7baef); migration 082000 md5 04ca77cb and spec md5 0a52e8c9 unchanged.
- **s1629 (S2-Build #1953, 080500):** now below main (081000); S2-Build renumbers it above main and posts a record note before merging (COORD-20261205-094 (4)).

### Coordination record note, 5 Dec 2026 12:45 AEDT, database clock (s1629 renumbered; merge order)

- **s1629 renumbered 080500 → `20261213082500`** (COORD-20261205-094 (4)): S2-Dev-B's #1944 (081000) merged first, so 080500 fell below main (s980). On the Platform Admin's instruction to speed up merging (12:34), Coordination pushed one commit to #1953 (head `0b43d8d6`, fast-forward from 65ffa8d5): the file renamed, content unchanged (statements md5 c46f35e7), and the spec and fixture name the new file. Local pre-flight: "1 new migration passes (above 20261213081000)".
- **Merge order:** #1946 s1622 (082000), then #1953 s1629 (082500), then #1942 s1623 (083000).

### S2-Build record, 5 Dec 2026 12:45 AEDT, database clock (s1630: reader jobs stopped closing; cause and fix)

- **Issue (COORD-20261205-096):** from 11:40, 15 `fields_v1` jobs (S2-FI link pass group A) held every result (results = items_total, 0 failed) but stayed `running`, with fresh heartbeats and their slots held. S2-FI's Monash read (71e574dd) waited at submitted.
- **Cause:** `public.svc_reader_job_finish_v1` (s1618, PR-A) joins the job manifest to `pipeline.evidence_artifacts` on `ev.id::text = e->>'evidence_id'`. The cast keeps the primary key index out, so every finish read the whole table (262,082 rows, 607 MB). A finish took 26.7 s (rolled-back probe as service_role). The gateway's `authenticator` role cancels a statement after 8 s, so each finish answered HTTP 500 (the PostgREST log shows `POST /rpc/svc_reader_job_finish_v1 500` on every retry). Not the s1628 gateway, submit or open change, not the container; `reader_job_fence_refusals` is empty. The callback answers any database error with a bare 500, which hid the cause.
- **Fix, s1630:** Pilot #1954 (head `2ed9c93`), migration `20261213082200` (md5 c0c84e10; pre-checks finish c65a7e2d and `reader_job_refused_receipt_v1` b4804207, both live). The join compares uuids (`ev.id = (case when … ~ '<lowercase canonical uuid>' then (…)::uuid end)`). `ev.id::text` is always the lowercase canonical form, so the same entries match as before, and a malformed entry matches nothing. `security.reader_job_refused_receipt_v1` (C47) gets the same fix. md5 after: finish 4018dde0, refused_receipt 9f8ba80b.
- **Rehearsal (rolled back) 47462310140:** 5 of 5. Stuck job cfbb9de8 finished as service_role under the 8 s time-out (1.9 s while live retries held the row; 362 ms in run 47462171393), complete, state done; index nested-loop plan; malformed and upper-case ids match nothing; the refused receipt ran on a refused job in 269 ms.
- **The 15 jobs:** no data change. Their Durable Objects keep sending finish; once s1630 is live each closes with its complete receipt and frees its slot. Read back after merge.
- **Merge order:** #1954 (082200) before #1953 (082500), then #1942 (083000).
- **Spec:** `cf-247-s1630-reader-finish-uuid-join-contract` (3 tests; fixture `tests/fixtures/s1630/`).

### Coordination record note, 5 Dec 2026 12:52 AEDT, database clock (s1630 renumbered)

- **s1630 renumbered 082200 → `20261213083500`**: s1629 (#1953, 082500) merged first, so 082200 fell below main (s980). Coordination pushed one commit to #1954 (head `bb382ab`, fast-forward from 2ed9c93): the file renamed, content unchanged (md5 c0c84e10); the spec and fixture name the new file. Local pre-flight passes above 082500. 083500 also sits above PR-F's 083000, so #1954 and #1942 can merge in either order.

### S2-Dev-B records, 5 Dec 2026 13:20 AEDT, database clock (validator follow-ups s1631, s1632, s1633; ruling C35; committed by Coordination from DEVB-20261205-021, -022, -023)

- **s1631 (ready to merge on green):** Pilot #1955 (head `a4473bc7`), migration `20261213084500` (md5 d357566b), spec `cf-247-s1631-validator-receipt-source-correction-contract` (5 tests, md5 22c8cc7d). `security.pilot_write_validate_v1` reads the newest `receipt_source_correction` completing event for a receipt and uses the corrected source only when the cited source, the evidence and the evidence artifact's own source all match and the corrected source exists; otherwise the cited source stands (recorded in `checks.source_correction`). New partial index `admin_control_events_receipt_correction_idx` (detail->>'completes_event', id desc) where action = 'receipt_source_correction' (approved by Coordination: additive, 331 ms → 0.034 ms). Pre-checks validate_v1 4937a8ea, md5_v1 7628fbe5; after validate_v1 a8162258. Rehearsal 47464262735 (rolled back).
- **s1632 (ready to merge on green after #1955; C54 under C58):** Pilot #1956 (head `e5a33630`, stacked on #1955; rebased after #1955 merges, the two s1632 files unchanged), migration `20261213085500` (md5 35ab9278), spec `cf-247-s1632-validator-row-absent-contract` (6 tests, md5 0d636c2f). Removals validate as row absent by the target's key; `pipeline.manual_locks` registered (entity, entity_id, field) with decision and reverse required. Rehearsal 47465664818: 300 ordinary receipts unchanged; the 7,589 `manual_lock_release_all` receipts valid / row_absent. After: target_v1 c5d7177a, validate_v1 227a63d5.
- **s1633 (ready to merge on green after #1956):** Pilot #1957 (head `bd289c90`, on main), migration `20261213090000` (md5 99808f08), spec `cf-247-s1633-validator-route-locked-field-update-close-contract` (3 tests, md5 2d8009fd). Configuration rows only: `pipeline.locked_field_updates` registered as a target keyed by id, routes for `locked_field_update_close` in fees and fees_intakes. Rehearsal 47466053980: the 37 receipts resolve (were no_route).
- **Rulings (Coordination, COORD-20261205-109):** C62: a machine description withdrawal validates on its own proof (the field withdrawn as recorded, with evidence and source), not on a Layer 4 decision. C63: a control-row target (queue closures such as `locked_field_updates`, `page_rejections`) takes evidence and source from the target row; its receipt requires decision and reverse. Built as the next Dev-B release, with `page_rejections` registered and removal cases added to the s1621 qualification pack.
- **Merge order:** #1955 (084500), #1956 (085500), #1957 (090000). Register lines (s1631, s1632, s1633) are added by the next `scripts/test-register.mjs` sync.

### S2-Build record, 5 Dec 2026 13:50 AEDT, database clock (s1636: reader dispatch queue; why 12 jobs were stopped)

- **Issue (COORD-20261205-113, lesson T6):** twelve submissions (six of 11:39; 71e574dd, 6ff7231c, d10921e7, 6abab7de, 15287847, b4c2f9f2 of 12:04 to 12:51) sat `submitted` with no reader job. Submit sent its dispatch once. While the 15 jobs of 11:40 held the slots, the open took the no-slot refusal path; its refused receipt read the whole evidence table (fixed by s1630), ran past the gateway's 8 s time-out and rolled back, and the gateway answered `GATE` (`pipeline.edge_invocations` shows each answer). Nothing sent the dispatch again.
- **Fix, s1636 (effective on deploy, no shadow):** Pilot #1958 (head `111e4e3`), migration `20261213084000` (md5 4886d36b; pre-checks submit 9ef95a72, open_v2 2f542f1c, heartbeat 45d11975).
  - New table `pipeline.reader_dispatch_queue`: each submission's dispatch, kept until its reader job opens. Submit queues it and runs the dispatcher at once.
  - New `security.reader_dispatch_tick_v1(p_batch)` and job `reader-dispatch` (every minute, catalogued; command `security.reader_dispatch_tick_v1(security.pipeline_num_v1('batch.reader_dispatch', 16))`). Oldest first while slots are free (slots less busy slots and dispatches awaiting their open), at most the batch. It settles opened or refused once the job row exists, re-sends after `reader.dispatch_wait_seconds` (120), and marks failed after `reader.dispatch_max_attempts` (30). Kill switch off: nothing sent, the work waits.
  - `security.reader_job_open_v2`: no free slot writes nothing and answers `queued`, `HELD:NO_SLOT`, so the job can still be opened. Other refusals unchanged (C47).
  - `public.svc_reader_job_heartbeat_v1` writes `stopped_reason` when it stops a job.
  - Settings `batch.reader_dispatch` (16), `reader.dispatch_wait_seconds` (120), `reader.dispatch_max_attempts` (30). Active cron jobs 14 → 15.
  - md5 after: submit 79ffd2fa, open_v2 68a03b20, heartbeat 709e845b, tick 9b99d857.
- **Rehearsal (rolled back) 47469185434:** 7 of 7 (submit queues and sends one request; no slot: queued, nothing written; no slot or kill switch: nothing sent; settle; re-send and give up; heartbeat reason; job catalogued and scheduled).
- **The 12 stopped jobs (COORD-20261205-109 (4)):** neither Coordination nor the silent sweep stopped them; the sweep never stops a job. `public.svc_reader_job_heartbeat_v1` stops a job when its claim renewal is refused (the claim's lifetime), and wrote no reason. That is what happened from 12:54:58 to 12:57:59, about 75 minutes after they opened. s1636 records the reason from now on.
- **Not re-sent:** submissions orphaned before s1636 (their dispatch was never kept). The pilots resubmit them (COORD-20261205-112).
- **Spec:** `cf-247-s1636-reader-dispatch-queue-contract` (6 tests; fixture `tests/fixtures/s1636/`).

### S2-Dev-B record, 5 Dec 2026 14:00 AEDT, database clock (s1635: rulings C62 and C63; committed by Coordination from DEVB-20261205-026)

- **s1635 (ready to merge on green after #1955, #1956, #1957):** Pilot #1959 (head `fcac869e`, stacked on #1955, #1956, #1957; rebased once those are live, new head posted for a one-line addendum), migration `20261213092000` (md5 0058ced0), spec `cf-247-s1635-validator-c62-c63-contract` (6 tests, md5 afc701c6). C62: `catalogue.courses.own_proof_actions` = {course_description_machine_withdraw_v1}, so such a withdrawal passes the machine check on its own proof. C63: proof-from-row targets take evidence and source from the row; receipts require decision and reverse; `locked_field_updates` becomes one; `page_rejections` registered (removals by course_id and url). Removal cases added to the s1621 qualification pack.

### Coordination record note, 5 Dec 2026 14:33 AEDT, database clock (s1636 renumbered)

- **s1636 renumbered 084000 → `20261213085000`**: S2-Dev-B's #1955 (s1631, 084500) merged at 14:17, so 084000 fell below main (s980). Coordination pushed one commit to #1958 (head `901185d`, fast-forward from 111e4e3): the file renamed, content unchanged (md5 4886d36b); spec and fixture name the new file. Pre-flight passes above 084500. The order is now #1958 (085000), #1956 (085500), #1957 (090000), #1959 (092000).
- **Main green again:** the deployed UAT of main after #1954 failed at 12:58 on `layer1-operations-deployed` (two Layer 1 screen checks). Coordination re-ran it at 14:2x and it passed (run 47464679012, attempt 2): a flaky run, not a regression.

### S2-Build record, 5 Dec 2026 14:55 AEDT, database clock (s1636 live; s1637 callback error codes)

- **s1636 live:** Pilot #1958 merged `75a4ee5a` (renumbered 085000 by Coordination, admin #1616). Read back: head `20261213085000`; submit 79ffd2fa, open_v2 68a03b20, heartbeat 709e845b, tick 9b99d857 (all equal to the rehearsal); job `reader-dispatch` active every minute, its runs succeeding (14:46, 14:47, 14:48); 15 submissions queued since the deploy, all opened; 15 active cron jobs.
- **s1637 (ready to merge on green, ruling C35; COORD-20261205-106 (1)):** Pilot #1960 (head `0e7f2f5`). Edge function `ondemand-reader-callback` v1.5.1: a database error on results, heartbeat or finish goes through `dbFail`, which logs code, job, message (300 characters) and hint to the function log and answers 500 with the fixed code only, never the message. No migration; the edge function deploys on merge; the reader container build is unaffected.
- **Spec:** `cf-247-s1637-callback-error-codes-contract` (2 tests). `cf-247-s1618-reader-job-integrity-contract` accepts v1.5.x for its version line (claim sending unchanged).

### S2-Dev-B addendum, 5 Dec 2026 15:24 AEDT, database clock (s1632 new head)

- **s1632:** #1956 rebased onto main 75a4ee5a after #1958 (s1636). New head `b99d40d3` (was e5a33630). Files unchanged: migration 20261213085500 md5 35ab9278, spec md5 0d636c2f. Pre-flight passes above 085000; dry run green against live. s1631 (#1955) is live at 084500 (read back by S2-Dev-B at 14:43: statements md5 d357566b).

### S2-Dev-B addendum, 5 Dec 2026 16:27 AEDT, database clock (s1632 and s1633 live; s1635 new head)

- **s1632 live:** #1956 merged 15:26 (main cafc5f1d); read back 15:45, 085500 statements md5 35ab9278 (= record). **s1633 live:** #1957 merged 15:46 (main 42de1a29); read back 15:47, 090000 statements md5 99808f08 (= record). Both write switches 0.
- **s1635:** #1959 rebased onto main 42de1a29. New head `32634d87` (was fcac869e). Files unchanged: migration 20261213092000 md5 0058ced0, spec afc701c6. Pre-flight passes above 090000.
- **Reader container redeployed (S2-Build, S2-20261205-017/018):** build 42de1a295f8d at 15:58 (run 47481333438), with no job open; page_text_v1 canary 3d85d6f0 7 of 7 ok. s1637 live (#1960 merged 05e15742; callback v1.5.1).

### S2-Build record, 5 Dec 2026 17:15 AEDT, database clock (reader redeployed; s1638 scholarship read-back)

- **Reader redeployed (COORD-20261205-117):** build `42de1a295f8d` (Worker version bb2baea7, run 47481333438, 15:58) with no reader job open or running, no key rotation. Seven-page `page_text_v1` canary 3d85d6f0: 7 of 7 ok, receipt complete. Callback v1.5.1 (s1637) confirmed live. Build hash posted to ALL (S2-20261205-017).
- **s1638 (ready to merge on green, ruling C35; C61):** Pilot #1961 (head `bea94fe`), migration `20261213092500` (md5 8ad1f49e). New read-only `security.scholarship_readback_v1(uuid[])`:
  - `website`: the Website v2 stored item against the live builder, hashed as the sync check hashes it (showing, stale, missing, not_published);
  - `website_v3`: the live read (showing, not_published);
  - `zoho`: Zoho v3's live top five over the courses that list the scholarship (showing, linked_not_top, not_linked, not_published), with linked and showing course counts.
  - One containment read of the course documents and one top-five call for all the ids asked about. Grants as `security.sync_item_readback_v1` (owner, service_role).
- **Rehearsal (rolled back) 47487669996:** 5 of 5. Published, stored and linked: all showing (Zoho 6 of 6); not published and unknown: not_published; 20 in one call 5.9 s (v2 20, v3 20; Zoho showing 12, linked_not_top 3, not_linked 5); grants equal.
- **For the validator (S2-Dev-B):** a scholarship receipt can read back with `security.scholarship_readback_v1(array[<scholarship id>])` in place of `cannot_validate` (missing consumer read-back).
- **Spec:** `cf-247-s1638-scholarship-readback-contract` (4 tests; fixture `tests/fixtures/s1638/`).

### 2026-12-05 17:35 AEDT — Coordination addendum (C35): s1635 live; validator qualified; s1638 record

- **s1635** (Pilot #1959, migration 20261213092000) merged 16:28 (main 6d54fd4). Live read-back by S2-Dev-B 16:50 (DEVB-20261205-030): statements md5 0058ced0 matches the record; validate_v1 af883f5b, qualify_v1 829640dc, target_v1 c5d7177a; 17 targets; both validator switches 0; no grants.
- **Validator live qualification (close-out step 5):** `security.pilot_write_validator_run_v1('qualify')` 16:50, qualification id 2, verdict PASS 37/37, validator_md5 e64f35f126468738e56cea6790a05fd7 (equals the rehearsal 47469341986). No fixture rows, receipts, outcomes or capabilities left; nothing switched on.
- **s1638** (Pilot #1961, migration 20261213092500, md5 8ad1f49e): scholarship consumer read-back `security.scholarship_readback_v1(uuid[])`, record committed in this change; #1961 merges on green after this record.
- **Reader:** build 42de1a295f8d runs page_text_v1 cleanly (39 jobs, 9,016 items in 90 min). description_summary_v1 jobs longer than about 3 minutes stop STALE_CLAIM with claim_renewals 0 (6 jobs, 16:09 and 17:13 sweeps); sent to S2-Build (COORD-20261205-121). Cycle A build confirmation waits on that fix and a fields_v1 canary.

### S2-Dev-C record, 5 Dec 2026 18:05 AEDT, database clock (s1639; ruling C64, COORD-20261205-122)

- **Release (ready to merge, ruling C35):** Pilot #1962 (head `c88a3861`), migration `20261213093000` (md5 e5c7c26e, rehearsed and rolled back: run 47491059927; integration fixture with the migration in one rolled-back transaction: run 47491062156 passed). Branch `s2/pr-f-s1639-cycle-proposal-set`.
- **What changes:** `security.mdg_cycle_proposal_set_v1(label, provider, version, included, reason)`, Platform Admin only, with a reason. The version must exist for the university and be qualified or active (never a draft or a retired version). The proposal row in `pipeline.mdg_cycle_proposals` is updated or added. Each call writes one row of the new append-only `pipeline.mdg_cycle_proposal_changes` (version and included before and after, who, why, when).
- **Why:** `uni_adapter_mapping_qualify_v1` saves a qualified version only from a draft. Binding a Cycle A mapping to the intended reader build therefore needs a new version, and the cycle-a proposals (s1623) had no way to name it (DEVC-20261205-019). Binding path (C64): draft copy of the active mapping, fields_v1 job pinned to `fields-v1@42de1a295f8d` on its pilot evidence, qualify the draft (bound by the s1623 trigger), the Platform Admin activates it (`mapping_module_activate_v1`), then the proposal is set to the new version with this function.
- **Unchanged:** readiness never follows the active version by itself. Nothing is activated, qualified or started.
- **Spec:** `cf-247-s1639-cycle-proposal-set-contract` (4 tests). Fixture `supabase/tests/s1639_cycle_proposal_set.sql`.
- **Next:** after merge, live read-back and the fixture on main. The build confirmation still waits on the fields_v1 canary on 42de1a295f8d and the STALE_CLAIM fix (COORD-122).

### S2-Build record, 5 Dec 2026 18:25 AEDT, database clock (s1638 live; s1640 reader claim keep-alive and model time-out)

- **s1638 live:** Pilot #1961 merged `90667527`. Read back: head `20261213092500`; `security.scholarship_readback_v1` md5 5a83e4e0 (equal to the rehearsal); grants owner and service_role.
- **Issue (COORD-20261205-121 (2)):** on build 42de1a295f8d, description jobs past about 190 s stopped "heartbeat: the worker claim is no longer held (STALE_CLAIM)", with 51 of 71 items unread. The Durable Object sent its heartbeat only at the start of each chunk, and a chunk runs every item it starts to the end. From 17:08 to 17:18 the model provider stalled: answers came back after 50 to 191 s with 1 to 24 completion tokens, unparseable (`UNREADABLE_ANSWER`, 18 results, average 93 s). One such item let the 120 s lease lapse. The summary code and the model gateway are unchanged since s1607/s1610; the build exposed the gap and did not cause the stall. Since 18:06 description jobs finish normally.
- **s1640 (ready to merge on green, ruling C35):** Pilot #1963 (head `80f941e`). Reader container only, no migration.
  - Keep-alive (`cloudflare/reader-burst/src/keepalive.ts`): a heartbeat every 30 s while items run; a renewed claim is adopted before the next result; a platform stop ends the job after the item in hand.
  - A model call not answered in 60 s is abandoned as `MODEL_TIMEOUT` (no retry).
  - An unreadable answer is asked for once more; tokens and cost of both attempts are kept; `attempts`, `finish_reason` and `content_chars` are recorded.
  - Live on the next reader deploy (quiet window), then a description canary; new build hash to ALL.
- **Spec:** `cf-247-s1640-reader-keepalive-model-timeout-contract` (5 tests, including a fixture job longer than the lease).

### S2-Build record, 5 Dec 2026 18:30 AEDT, database clock (s1641: stale discovery crawls closed)

- **Issue (COORD-20261205-121 (3)):** nine discovery crawls (f069b88c, 08a424a8, d59f5551, 71515155, 5af5e17c, 8be53541, 08a9c52f, 1fde8371, de022e0c) stopped storing pages between 13:09 and 13:11 on 5 Dec, short of their page limits; no completion reached `svc_ondemand_crawl_finish_v1`, so they held their on-demand requests and reservations.
- **s1641 (ready to merge on green, ruling C35):** Pilot #1964 (head `0167b2e`), migration `20261213093000` (md5 88f88092). New `security.ondemand_crawl_stale_close_v1()` and job `ondemand-crawl-stale-close` (every 10 minutes, catalogued): a running crawl whose newest stored page is older than `ondemand.crawl_stale_minutes` (new setting, 90) is closed through its own finish path (spend settled at pages stored, request closed, failed with a STALE reason). Effective on deploy; its first run closes the nine. Active cron jobs 15 → 16.
- **Rehearsal (rolled back) 47493853527:** 4 of 4 (nine of nine closed, credits = pages stored, 2,900 in all; a second run closes nothing; the setting is read; job catalogued and scheduled; function md5 86c0090b).
- **Spec:** `cf-247-s1641-crawl-stale-close-contract` (3 tests; fixture `tests/fixtures/s1641/`).

### 2026-12-05 18:31 AEDT — Coordination addendum (C35): s1641 renumbered; first validator batch

- **s1641 renumbered:** S2-Build's #1964 and S2-Dev-C's #1962 (s1639) both used migration `20261213093000`. #1962 keeps 093000 and merges first; Coordination renumbered s1641 to `20261213093500` by a fast-forward commit `3899914` on `s1641-crawl-stale-close` (file name, fixture comment and spec path only; pre-flight passes above 092500). The s1641 record above names 093000; read 093500.
- **s1638 live** (Pilot #1961, merged 90667527): `security.scholarship_readback_v1` read back by S2-Build (md5 5a83e4e0) and used by Coordination on today's two 18:00 publishes.
- **First validator batch (S2-Dev-B, DEVB-20261205-031):** validator md5 e64f35f1 (qualification id 2), batch size from the setting; 13,441 outcome rows, every receipt in the 14-day lookback has one: valid 8,079, invalid 474, cannot_validate 4,878, superseded 9, needs_review 1. No data changed; both write switches 0; no capabilities; recovery off. The 442 invalid UOW link receipts are values a later, receipt-less write changed (`&year=2027`), not wrong writes.

### 2026-12-05 20:17 AEDT — Coordination: automation plan and decisions D53 to D55

- **D53 (20:08):** Coordination runs the Platform Admin's Cycle A steps, each gated. Reader build `8a2ea87ea80b` was confirmed at 20:12 (confirmation 3), after the independent review returned CONFIRM WITH CONDITIONS. Next: requalify the five, activate each at 95%+, start Cycle A.
- **D54 (20:08):** about 2,250 courses no longer advertised go to Layer 1 review; no more crawl spend on them; nothing withdrawn.
- **D55 (20:17):** standing approval for the automation loop. Any mapping that qualifies at 95%+ on the confirmed build is activated by Coordination, and a daily cycle runs every active mapping.
- **Plan:** `docs/platform/2026-12-05-automation-plan.md`, every university on a mapping by 11 Dec. Today 5 of 53 universities are automated, 32 have no mapping, and 2,246 of 9,072 linked courses are complete.
- **Validator backlog** cleared at 20:12 (0 of 12,969 receipts today without an outcome). Rule gaps go to validator v6 (C70) with the standing job (s1642).
- **Setting:** `pipeline.cloudflare_reader.job_items_max` 2000 → 600 (event 92666).

### S2-Build record, 5 Dec 2026 20:42 AEDT, database clock (s1640 deployed; s1641 live; s1643 dispatch signing)

- **Reader build 8a2ea87ea80b deployed** (run 47499542728, Worker version dfae4fce, 19:32) with s1640; canaries e1dc30b7 (description, done) and 504f26e4 (fields_v1 pinned, Curtin, 5 of 5 ok). Confirmed by Coordination under D53 (COORD-20261205-144). **s1641 live** (#1964, 093500): the nine stale crawls closed.
- **Cause (COORD-20261205-147 (2)):** seven fields_v1 items missing on 8a2ea87ea80b (c0838bf9 4 of 311, e51d25c3 2 of 242, 64743389 1 of 427). The gateway signed one object at a time and skipped any it could not sign; the dispatch answers show 307, 240 and 426 sent. The same per-item loop ran the 1,168- and 1,351-item dispatches of 16:51 out of compute (`WORKER_RESOURCE_LIMIT`) after the jobs opened (75979f3d, 0ff7f6fe: open with no worker; FI stops them).
- **s1643 (ready to merge on green, ruling C35):** Pilot #1966 (head `035a093`). Edge function `ondemand-reader-callback` v1.5.2: `sign.ts` signs in batches of 200 with one retry per path, **before** the job opens; nothing signed opens nothing (`SIGN_FAILED`, the dispatch queue resends); an unsigned item is logged and counted, recorded missing by finish. No migration; the container is unchanged.
- **Spec:** `cf-247-s1643-dispatch-signing-contract` (4 tests). `s1637` accepts v1.5.x; `s1574` checks the batch signing.

### S2-Build record, 5 Dec 2026 20:50 AEDT, database clock (s1644 daily scheduled cycle)

- **s1644 (ready to merge on green, ruling C35; D55, COORD-20261205-150 (1)):** Pilot #1967 (head `42b22ad`), migration `20261213094000` (md5 a466a794). Off until Coordination switches it on (`mdg.daily_cycle_on` = 0).
  - `security.mdg_daily_cycle_due_v1()` (read-only): switch on, Melbourne hour at or past `mdg.daily_cycle_hour` (2), no daily cycle yet today, a 12-hex `cycle.intended_reader_build`; candidates are every university with fees and intakes active at one version in no open cycle, largest first, at most `mdg.daily_cycle_max_universities` (60).
  - `security.mdg_daily_cycle_tick_v1()`, job `mdg-daily-cycle` every 15 minutes (catalogued): admits and steps the daily cycles through the controller's own functions (C23 stop rules), starts the day's cycle when due (pinned `fields-v1@<intended build>`), and posts each state change to COORD (C23, from CYCLE). A refused start is recorded as an ended cycle with stop START_REFUSED, not retried that day.
  - Active cron jobs 16 → 17.
- **Rehearsal (rolled back) 47505865832:** 6 of 6, with no cycle started, admitted or stepped (off by default with the five active-mapping universities as candidates; off tick does nothing; due from the hour; once a day; one C23 relay per state; job catalogued). md5 due 40e2830e, tick 9afed917.
- **Spec:** `cf-247-s1644-daily-scheduled-cycle-contract` (4 tests; fixture `tests/fixtures/s1644/`).

### 2026-12-05 20:57 AEDT — Coordination addendum (C35): s1643, s1644; lease setting

- **Records:** s1643 and s1644 (S2-Build) are committed here: patches 48e9a5dd and 28f026c2, applied with git am -3 on d7af61e. Both added one spec and 4 tests, so the register totals are now 1390 / 6030 / 5895.
- **Merge order:** #1967 (s1644, migration 094000) merges before Dev-B's #1965 (s1642, 095000), keeping versions in order. #1966 (s1643) is edge only.
- **Daily cycle switch:** `mdg.daily_cycle_on` is switched on under D55 once the five Cycle A mappings are requalified and bound to 8a2ea87ea80b. Until then a cycle would run mappings never qualified on this build (independent review, finding 1).
- **Setting:** `pipeline.mdg.lease_max_lifetime_seconds` raised from 1800 to 14400 (event 93204), so long reader jobs can keep renewing their claim (S2-20261205-024).

### S2-Build record, 5 Dec 2026 21:22 AEDT, database clock (s1643, s1644 live; s1645 qualification against admitted values)

- **s1643 live:** #1966 merged 24250fae; the callback answers v1.5.2 with `unsigned: 0`. **s1644 live:** #1967 merged 4c692209; head `20261213094000`; due 40e2830e and tick 9afed917 (as rehearsed); `mdg.daily_cycle_on` = 0; job `mdg-daily-cycle` active; 17 active cron jobs.
- **s1645 (ready to merge on green, ruling C35; FIB-015, COORD-20261205-160 (4)):** Pilot #1968 (head `53e4bb2`), migration `20261213094500` (md5 1e5cf997; pre-check v1 39c453a5).
  - `security.uni_adapter_mapping_qualify_v2(…, p_baseline)`: `'pilot'` is v1 exactly; `'admitted'` compares each page with the course's admitted values written from it, independent of the mapping under test (one course through an active fee row written from the page; fee: active international provider tuition, never the CRICOS registered total, created before the tested version and outside any cycle of the university; intakes: active dated intakes for the year by start month, off for a university that has ever had a cycle admitted). Same thresholds and save; a passing draft is saved under `against_admitted`.
  - Built from the live v1 by five exact replacements; `uni_adapter_mapping_qualify_v1` becomes the pilot wrapper (callers unchanged).
  - `security.mapping_qualify_pages_v1(provider)` lists the usable pages (at most `mapping.qualify_pages_max`, 300).
- **Rehearsal (rolled back) 47508795341:** 5 of 5 on live job b75c0b3a (v1 = v2 pilot; admitted: 265 pages, 259 with a baseline fee, 18 with intakes, nothing saved for an active version; unknown baseline refused; page helper 300 for that university, 96 for UTas; grants).
- **Pilot use:** pages from `mapping_qualify_pages_v1`, a fields_v1 job on them with the draft, then `uni_adapter_mapping_qualify_v2(…, 'admitted')`.
- **Spec:** `cf-247-s1645-qualify-against-admitted-contract` (4 tests; fixture `tests/fixtures/s1645/`).

### 2026-12-05 21:44 AEDT — Coordination record (C35) for S2-Dev-B s1642: the write validator runs on its own

- **Release:** Pilot #1965 (head `e407e6aa`, S2-Dev-B), migration `20261213095000`. CI is green, including the dry run and the rehearsal (run 47503379886, rolled back). Dev-B has posted no record since 18:08, so Coordination writes this one from the PR and the migration (C72: no stalls).
- **What changes:**
  - `security.pilot_write_validator_tick_v1(kind)` runs `pilot_write_validator_run_v1` up to `validator_jobs.runs_per_tick` times (setting, default 3). It stops at a refused run (R1 run in progress; R5 not qualified) or when nothing is left.
  - Job `validator-batch` runs every 15 minutes (`7,22,37,52`) and calls tick('batch').
  - Job `validator-recheck` runs hourly (`41`) and calls tick('recheck').
  - Both jobs are catalogued (G1), and their commands carry no number (G2).
  - The setting sits outside `validator.*`, so the validator md5 still equals the passing qualification (id 2, `e64f35f1`).
- **Unchanged:** outcome rows only; `validator.recovery_writes` and `validator.unattended_writes` stay 0; no table; nothing dropped. Active cron jobs go up by 2.
- **Spec:** `cf-247-s1642-validator-standing-batch-contract` (4 tests).
- **Test register:** this change also adds the four Dev-B specs earlier records left out: s1631, s1632, s1633 and s1635 (rows from `node scripts/test-register.mjs` on main plus #1965). Totals are now 1396 / 6057 / 5922.
- **Next:** the validator v6 rules (C70) follow as a separate release with a new qualification.

### S2-Build record, 5 Dec 2026 21:58 AEDT, database clock (s1645 live; s1646 teaching periods on both sides)

- **s1645 live:** Pilot #1968 merged `a975e11e`. Read back: `uni_adapter_mapping_qualify_v1` 12c22217, `_v2` 32d73687, `mapping_qualify_pages_v1` b56b4f1f (as rehearsed); UTas 96 usable pages.
- **s1646 (ready to merge on green, ruling C35; COORD-20261205-165 (2), DEVC-20261205-030):** Pilot #1969 (head `ef9f04d`), migration `20261213095500` (md5 8b96de24; pre-check v2 32d73687). When a mapping declares its teaching periods, the mapping side of the intake comparison is now filtered by the same periods as the pilot or baseline side (months for month comparisons, period names for label comparisons); two exact replacements. Without declared periods both sides compare whole sets.
- **Rehearsal (rolled back) 47511792570:** 3 of 3. Adelaide v5 on job 90bbabab: intakes 41/220 before, 208/220 after (94.5%), fees 201/210, passes; a mapping without periods unchanged; v2 md5 after 858b6ab3. Dev-C re-runs Adelaide once live.
- **Spec:** `cf-247-s1646-qualify-periods-both-sides-contract` (3 tests; fixture `tests/fixtures/s1646/`).

### S2-Build record, 5 Dec 2026 22:03 AEDT, database clock (s1647 page capture challenge markers and refusal reasons)

- **Issue (COORD-20261205-165 (3)):** four JCU page captures (70cd8230, 3c632aeb, 9d1c18b0, dfed758d) failed with pages_refused 1 and no reason. Firecrawl read every page (HTTP 200, outcome read); edge `ondemand-crawl` refused each as `FIRECRAWL_NOT_READABLE_200`, most likely because its challenge pattern matched the word captcha on ordinary pages with a reCAPTCHA form; its failure path recorded no reason.
- **s1647 (ready to merge on green, ruling C35):** Pilot #1970 (head `5b02c2b`), migration `20261213096000` (md5 163bc7f2). Edge `ondemand-crawl` v1.2.0: `page.ts` `challengeMarker` (a challenge title always; a platform or captcha marker only on a page with under 1,500 characters of visible text); reasons name what failed (direct first). New `public.svc_ondemand_crawl_reason_v1` keeps the first refusal reason on the crawl. A challenge is still refused, never bypassed. `fee-schedule-etl` carries the same broad pattern (follow-up).
- **Rehearsal (rolled back) 47512201605:** 2 of 2. **Spec:** `cf-247-s1647-capture-challenge-reason-contract` (3 tests); `s1614` accepts v1.x.

### S2-Build record, 5 Dec 2026 22:41 AEDT, database clock (s1646, s1647 live; s1648 service activation, D56)

- **s1646 live:** #1969 merged d1158876; qualify_v2 858b6ab3. **s1647 live:** #1970 merged 7837ed3d; `svc_ondemand_crawl_reason_v1` 9d9abed7; edge `ondemand-crawl` answers v1.2.0.
- **s1648 (ready to merge on green, ruling C35; D56, COORD-20261205-171):** Pilot #1971 (head `93837f4`), migration `20261213096500` (md5 71a72bb3). New `security.mapping_module_activate_service_v1(provider, module, version, reason)`, service role and postgres only: activates one module (fees or intakes) when the version is qualified and bound to the confirmed intended build after its confirmation, the module's agreement ≥ `mapping.activate_min_agree` (0.95) and coverage ≥ `mapping.activate_min_coverage` (0.9), not already active, with a reason; legacy adapter off for the field (D18); logged in `mapping_module_activations` (new column `actor_label` = coordination) and `admin_control_events` with the figures. Refusals are logged too. Rollback stays with `mapping_module_rollback_v1`.
- **Rehearsal (rolled back) 47515344545:** 5 of 5 (Adelaide v6 intakes 0.9455 refused; unbound version refused; Adelaide v6 fees activated v4 → v6; repeat refused; inputs and grants).
- **Known follow-up:** a one-module activation leaves fees and intakes at different versions, which the cycle start and the daily cycle (s1644) do not take yet; s1649 makes the cycle run each active module on its own.
- **Spec:** `cf-247-s1648-mapping-activate-service-contract` (4 tests; fixture `tests/fixtures/s1648/`).

### COORD addendum, 2026-12-05 22:53 AEDT (database clock): s1648 record and new rules
- s1648 (Pilot #1971, head 93837f4, migration 20261213096500): record committed before merge (C35). Every check green on the head, including the live dry-run. COORD activates modules through security.mapping_module_activate_service_v1 once live (D56), one module at a time, never under a person's identity.
- C73 (COORD-20261205-173): discovery is map first: one Firecrawl map per university, filtered by course code or exact title, only new addresses captured, read with the mapping, linked by C53; a crawl only when the map is empty.
- D58 (COORD-20261205-175): fetch once, extract many, admit once. Measured over 7 days: 6,888 of 32,122 captures were repeats of an address already stored, 3,961 identical. Build spec COORD-20261205-176 (university fetch plan, batch fetch, one reader pass per mapping version cached by content hash, admit on the page proof) follows s1648.

### S2-Dev-C record, 5 Dec 2026 23:00 AEDT, database clock (s1649; COORD-20261205-169, ruling C70)

- **Release (ready to merge, ruling C35):** Pilot #1972 (head `11343e7c`), migration `20261213097000` (md5 311d03bb). Rehearsal 47516973975 passed and was rolled back. Rolled-back integration test 47516916093 passed (`supabase/tests/s1649_validator_c70.sql`, md5 f286e2e3). Branch `s2/devc-s1649-validator-c70`. S2-Dev-C took this over from S2-Dev-B.
- **What changes (write validator v6, C70 under C58):**
  - (a) A pilot course write with no refresh revision for its course since the receipt proves delivery by the stored Website v2 and Zoho items: each must equal the live builders and be stored at or after the write (or the course is not published there, or not in Zoho's countries). v3 must also show the row where the target has a read-back. A revision requested and not yet acknowledged still waits; an acknowledged one is proven as before.
  - (b) A receipt whose `after.status` is one of its target's new `status_off_values` validates when v3 does not admit the row and the stored items equal the live builders. The values: fees inactive or superseded; intakes inactive or withdrawn; English withdrawn; links inactive or deprecated. Otherwise the reason is `consumer_still_carries`.
  - (c) A compared key in the target's new `status_keys` is released from an earlier receipt when a newer receipted write on the same row carries the row's current value. The receipt's own field is never released. Recorded in `checks.owned`.
  - The qualification pack gains `owned_status_released` and `owned_status_not_released`, 39 cases in all.
- **Unchanged:** no job, setting or table is added. `validator.recovery_writes` and `validator.unattended_writes` stay 0, and recovery is unchanged. The validator md5 changes, so qualification 2 (e64f35f1) stops counting and the standing jobs pause (R5) until the post-deploy qualification run passes. A full re-validation run follows that.
- **Scope note:** (b) also covers intakes withdrawn, English withdrawn and links deprecated, beside "inactive or superseded". These are the same "taken out of the consumers" meaning for those tables, and each is a row of `pipeline.pilot_write_validator_targets` that can be narrowed on request.
- **Test:** `cf-247-s1649-validator-v6-c70-contract` (6 tests).

### S2-Dev-C record, 5 Dec 2026 23:30 AEDT, database clock (s1650; COORD-20261205-180)

- **Release (ready to merge, ruling C35; merges after #1972):** Pilot #1974 (head `4cfc3dcf`), migration `20261213097500` (md5 60672d74). Rehearsal 47519166239 passed and was rolled back. Branch `s2/devc-s1650-bind-admitted`.
- **What changes:**
  - The s1623 binding trigger `security.mapping_qualification_bind_trg_v1` and view `pipeline.mapping_qualification_binding_v1` now read a qualification saved against admitted values (s1645 `against_admitted`) as well as one against the pilot. They add the same keys (`reader_build`, `settings_sha256`, `bound_at`, `version_tested`) from the tested job's recorded build.
  - Earlier admitted-baseline qualifications with a built job are bound once, with `bound_via: 's1650'`. On the live system that is Sydney v8 only (job 5995265d on 8a2ea87ea80b), which the s1648 service activation refused as unbound.
  - Nothing is activated.
- **Test:** `cf-247-s1650-bind-admitted-qualification-contract` (4 tests).

### COORD addendum, 2026-12-05 23:24 AEDT (database clock): first activations, first automated cycle, D59, C74
- s1648 live 22:57. Through mapping_module_activate_service_v1 (D56), one module at a time: Murdoch v3 fees and intakes, Swinburne v8 fees and intakes, UTS v7 fees and intakes, Curtin v4 fees, Adelaide v6 fees, Macquarie v7 intakes. Refused: Curtin intakes (no figures); Sydney v8 (not bound; s1650 fixes the binding).
- Cycle 55b5cb89 (Swinburne, UTS, Murdoch; fields-v1@8a2ea87ea80b), started 22:59 by Coordination as the service, admitted 23:22, C23 passed: 477 of 477 pages read; 24 fee changes published and read back 24 of 24; 199 fees and 414 intakes unchanged; 1 intake held (no_date); 394 courses with no page (map plan, D58).
- mdg.daily_cycle_on is still 0 (events 95902/95903). The candidates included Sydney v5 and ANU v3, which are active from before the build confirmation. It is switched on when S2-Build's per-module cycle and filter is live.
- D59 (COORD-20261205-177): the university run is the platform; a pilot's deliverable is a mapping version. C74 (COORD-20261205-179): university-wide country credentials go to provider_entry_matrix; faculty prerequisites are written once per course.
- Records committed here: s1649 (validator v6, Pilot #1972) and s1650 (admitted-baseline binding, Pilot #1974), both S2-Dev-C. S2-Build's per-module cycle release is renumbered to s1651 (numbering clash, COORD-20261205-182).

### S2-Build record, 5 Dec 2026 23:54 AEDT, database clock (s1651 cycle per module; renumbered from s1649, COORD-20261205-182)

- **s1651 (ready to merge on green, ruling C35; COORD-20261205-180 top item, -170 (4); renumbered from s1649 after DEVC #1972 and #1974):** Pilot #1973 (head `b6edae1`), migration `20261213098000` (md5 d3fe0350). New read-only `security.mdg_cycle_module_plan_v1(provider, build)`: the fees and intakes versions a cycle runs (with a build named, only versions bound to it after its confirmation; otherwise skipped with a reason). `mdg_cycle_start_v1` runs a burst per module and groups reader jobs both / fees / intakes (new column `mdg_cycles.job_domains`); `mdg_cycle_admit_v1` admits from each job only its module (a job not named admits both, so cycles started before are unchanged); `mdg_daily_cycle_due_v1` takes universities with at least one module on `cycle.intended_reader_build` and lists the excluded ones with reasons. Retires the rule that a cycle needs fees and intakes at one version. No conflict with DEVC s1650 (the binding trigger only).
- **Rehearsal (rolled back) 47521888977 (after the renumber; first 47518669928):** 6 of 6. Daily candidates on the build: Adelaide (fees v6), Macquarie (intakes v7), Curtin (fees v4); excluded as not bound: 68022bdf v5 and e47a940d v3. The start case ran in the NZ scope (empty cohort) because cycle 55b5cb89's AU bursts are still draining, so the job grouping runs with pages first in the next live cycle.
- **Spec:** `cf-247-s1651-cycle-per-module-contract` (5 tests; fixture `tests/fixtures/s1651/`).

### S2-Build record, 5 Dec 2026 23:57 AEDT, database clock (s1652 completeness evaluator job; burst check)

- **s1652 (ready to merge on green, ruling C35; COORD-20261205-184 burst check):** Pilot #1976 (head `2b941bf`), migration `20261213098500` (md5 2bc0f0b0). Nothing ran `security.mdg_evaluate_v1` since s1562 (3 Dec, no job), so burst keys never reached delivered (cycle 55b5cb89: fees 547 and intakes 298 pending, delivered 0), and the daily tick stepped only its own cycles. New `security.mdg_evaluate_tick_v1()` (service role only, one run at a time) evaluates up to `batch.mdg_evaluate` (200) dirty keys of fees and of intakes and steps every admitted cycle whoever started it; job `mdg-evaluate` every 5 minutes (catalogued). Completeness masks and burst states only; no catalogue value. Live on deploy.
- **Rehearsal (rolled back) 47522294215:** 3 of 3 (one run settled 200 fee and 200 intake keys, dirty 4,246 → 3,846; 55b5cb89 stepped, pending 845 → 839; job scheduled and catalogued, grants).
- **Spec:** `cf-247-s1652-mdg-evaluate-job-contract` (3 tests; fixture `tests/fixtures/s1652/`).

### COORD addendum, 2026-12-06 00:11 AEDT (database clock): s1650 live, Sydney activated, C75, evaluator gap
- s1649 (validator v6) and s1650 (admitted-baseline binding) are live (head 20261213097500). Sydney v8 fees (253/0, coverage 95.8%) and intakes (98.9%) were activated through the D56 service path; they replace v5.
- validator.revalidate_hours 24 → 1 (event 97083, DEVC-034), so tonight's cannot_validate outcomes are re-checked each hour. S2-Dev-C re-runs the validator qualification for the new settings.
- C75 (COORD-20261205-184): intakes qualify as admitted ⊆ mapping at 0.95, with 10 mapping-only rows checked against the stored page before activation. Fees stay exact match.
- Found by S2-Build: the completeness evaluator security.mdg_evaluate_v1 has never run (it shipped on 3 Dec without a job), so 4,246 dirty keys never settled and cycle bursts never deliver. s1652 adds job mdg-evaluate (every 5 minutes), live on deploy.
- Records committed here: s1651 (cycle per module, renumbered from s1649) and s1652 (completeness evaluator job), both S2-Build. Release numbers from here on: S2-Build s1653–s1659, S2-Dev-C s1660–s1669 (COORD-20261206-185).

### S2-Dev-C record, 6 Dec 2026 00:30 AEDT, database clock (s1660; COORD-20261205-181)

- **Release (ready to merge, ruling C35; merges after S2-Build's s1652 (098500, merged)):** Pilot #1975 (head `e6b683ea`), migration `20261213099000` (md5 ff5c1732; renumbered from s1652 at 098500, COORD-20261206-185). Rehearsal 47524655351 passed and was rolled back. Rolled-back integration test 47524647956 passed (`supabase/tests/s1660_validator_quote_on_page.sql`, md5 96ff66a2). Branch `s2/devc-s1652-aer-quote-check`.
- **What changes (write validator v7):**
  - New targets column `quote_proof_actions`. `catalogue.course_entry_requirements` names `aer_policy_row_write` and `d40_entry_row_value_from_quote`.
  - For those receipts the machine check reads the latest `page_text_v1` reading of the row's own evidence and looks for the row's quote in it, with whitespace and case normalised:
    - found: passes (`quote_on_stored_page`);
    - the row has no quote, or there is no page text: cannot_validate;
    - not found in a truncated text: cannot_validate (`page_text_truncated`);
    - not found in the whole text: invalid `machine_check_failed` (`quote_not_on_page`).
  - Every other C58 check is unchanged.
  - Measured before release: all 977 AER receipt rows' quotes are found on their own evidence pages (6 pages).
- **Validator state:** v6 (s1649) has been live since 23:40, with qualification 9 (39/39, md5 5e226422, after validator.revalidate_hours 24 → 1, event 97083). s1660 changes the md5, so the standing jobs pause (R5) until the post-deploy qualification run passes. Write switches stay 0.
- **Test:** `cf-247-s1660-validator-v7-quote-on-page-contract` (4 tests).

### COORD addendum, 2026-12-06 00:31 AEDT (database clock): s1651/s1652 live, daily cycle on, UTas fees
- s1651 (per-module cycle, build filter) and s1652 (completeness evaluator job mdg-evaluate) are live (head 20261213098500). The bursts of cycle 55b5cb89 now deliver: 172 keys delivered by 00:30.
- mdg.daily_cycle_on 0 → 1 (event 97084). The first daily cycle starts at 02:00 Melbourne over the modules on 8a2ea87ea80b: Sydney v8, Adelaide fees v6, Macquarie intakes v7, Curtin fees v4 (UTas fees v5 from now). ANU is excluded (not bound).
- UTas v5 fees activated (91/0, coverage 94.8%; FIB-022). UTas intakes were refused at 94.7%. They are expected to pass under C75 once s1653 ships.
- Record committed here: s1660 validator v7 (AER quote on the stored page), S2-Dev-C, Pilot #1975, renumbered from its clashing s1652.

### S2-Build record, 6 Dec 2026 00:38 AEDT, database clock (s1651, s1652 live; s1653 admitted-subset intake qualification, C75)

- **s1651 live:** #1973 merged; `mdg_cycle_start_v1` 7724765b, `mdg_cycle_admit_v1` d253da6f, `mdg_daily_cycle_due_v1` 789bed67, `mdg_cycle_module_plan_v1` ae6b77be; column `mdg_cycles.job_domains`.
- **s1652 live:** #1976 merged; `mdg_evaluate_tick_v1` 1419f7ee; job `mdg-evaluate` running every 5 minutes: dirty completeness keys 4,246 → 2,646 by 00:38; cycle 55b5cb89's bursts now delivering (fees 119 delivered, 428 pending; intakes 53 delivered, 245 pending).
- **s1653 (ready to merge on green, ruling C35; C75, COORD-20261205-184):** Pilot #1977 (head `0477b5e`), migration `20261213099500` (md5 4cec68d4). `uni_adapter_mapping_qualify_v2` baseline `admitted_subset`: intakes by start date (admitted rows read by the mapping with the same date ÷ admitted rows), mapping-only rows sampled (`mapping.qualify_subset_sample`, 10) and checked against the stored page text (verdicts ok, ok_calendar, quote_not_on_page, date_not_in_quote, no_page_text); fees exact; saved under against_admitted with baseline admitted_subset. `mapping_module_activate_service_v1` reads the subset figures for intakes and refuses SAMPLE_PENDING or SAMPLE_CHECK_FAILED.
- **Rehearsal (rolled back) 47525968834:** 5 of 5. Monash v5 job 6a7ba7b0: 364 of 385 admitted rows matched (0.9455), 88 mapping-only; sample 1 ok_calendar, 9 no_page_text (a page_text_v1 job over those pages settles them).
- **Spec:** `cf-247-s1653-qualify-admitted-subset-contract` (4 tests; fixture `tests/fixtures/s1653/`).

### COORD addendum, 2026-12-06 00:59 AEDT (database clock): s1653 record, C77, C78
- s1660 (validator v7) is live (head 20261213099000). Record committed here: s1653, admitted-subset intake qualification (C75), S2-Build, Pilot #1977. It merges before S2-Dev-C's s1661 (#1978), which takes the next migration version (third clash, COORD-20261206-187).
- C77: for a course shorter than one full-time year whose page "annual" amount equals the CRICOS whole-course total, the amount is the whole-course fee (basis total). C78: Canberra 2027 links become the primary where the 2027 page prints the course's own code. The old-year or redirecting links are set inactive with receipts; the 3 Nov batch had no receipt and does not bind.

### S2-Build record, 6 Dec 2026 01:18 AEDT, database clock (s1653 live; s1654 university run part 1)

- **s1653 live:** #1977 merged; `uni_adapter_mapping_qualify_v2` 87062d59 (subset block, sample with ok_calendar, course found by admitted intakes), `mapping_module_activate_service_v1` 220c2576 (SAMPLE_PENDING, SAMPLE_CHECK_FAILED), setting `mapping.qualify_subset_sample` 10.
- **Evaluator (s1652):** dirty completeness keys 4,246 → 1,016 by 01:18 (intakes all settled; fees at 200 a run, oldest first). Cycle 55b5cb89: the 245 pending intake keys are ready (applicable, no 2027 value), so they hand over at max_until, not deliver; the 418 dirty fee keys settle within about 25 minutes.
- **s1654 (ready to merge on green, ruling C35; D59, C73, D58; COORD-174/176/178, COORD-186 (3)):** Pilot #1979 (head `6a14445`), migration `20261213100000` (md5 7d9d2769), edge `ondemand-crawl` v1.3.0 (md5 91cf7aca). Tables `university_runs`, `university_run_steps`, `university_site_maps`, `university_fetch_plans`; `security.ondemand_site_map_v1` (own site, one credit, at most every `fetch.remap_days`) and the edge action map; `public.svc_ondemand_site_map_store_v1` fills the download plan (course by code or exact title slug, fee list, calendar, English policy; stored addresses never fetched again); `security.university_run_start_v1` records each module's mapping or 'no mapping'; hourly job `lessons-hold` (`lessons.hold_share_trigger` 0.05, `lessons.hold_min_count` 5).
- **Rehearsal (rolled back) 47529648881:** 6 of 6 (Monash map reserved; plan by code 001447E, title slug, fee list, calendar, off-site left out; map reused; Adelaide run with fees v6, intakes v4, others 'no mapping'; failed map fails the run; lessons job and grants).
- **Spec:** `cf-247-s1654-university-run-part1-contract` (4 tests; fixture `tests/fixtures/s1654/`); `cf-247-s1647-capture-challenge-reason-contract` version check widened to v1.2.0 or later (guard unchanged).

### COORD addendum, 2026-12-06 01:24 AEDT (database clock): s1653 live, s1654 record
- s1653 (C75 admitted-subset intake qualification) is live (head 20261213099500).
- Record committed here: s1654, university run part 1 (S2-Build, Pilot #1979). It adds the run record and steps, the site map entry security.ondemand_site_map_v1 (open to every lane; one credit, reused for fetch.remap_days), the fetch plan built from the map, security.university_run_start_v1, and the hourly lessons-hold job. It implements D58 and D59 steps map and plan, and C73.
- Waiting on per-module qualification: Adelaide v7 intakes (339/351, 96.6%, C75) is held as a draft because its combined result fails on fee periods. S2-Build ships per-module save next.

### S2-Dev-C record, 6 Dec 2026 01:30 AEDT, database clock (s1661; COORD-20261206-186)

- **Release (ready to merge, ruling C35):** Pilot #1978 (head `e684ab1a`), migration `20261213099700` (md5 9af4d54b; renumbered from 099500 after s1653, COORD-20261206-188). Rehearsal 47530463668 passed and was rolled back. Rolled-back integration test 47530468395 passed (`supabase/tests/s1661_validator_corrected_receipts.sql`, md5 82ae4f4c). Branch `s2/devc-s1661-corrected-receipts`.
- **What changes (write validator v8):**
  - (a) A receipt cited by the newest later pilot write receipt on the same row (`corrects_event`, `follow_up_of` or `original_write_event`) is judged with that correction applied. The correction's after keys are used, plus its `source_id`, `evidence` and `evidence_id` where it carries them. Recorded in `checks.correction`; the receipts themselves are never changed. Live: 319 invalid receipts are cited this way (COORD-186 counted 126: English 93810 to 93869, AER 95904 to 95969).
  - (b) (approved in COORD-187) A receipt's source is `detail.source_id`, or else the `source_id` its own after writes, and it must still exist in `pipeline.sources`. Live: 531 `receipt_incomplete (source)` receipts carry a registered source in their after (the English fixes).
  - (c) The qualification pack gains `corrected_receipt` and `source_from_after`, 41 cases in all.
- **Validator state:** s1660 (v7) has been live since 00:45, with qualification 11 (39/39, md5 cb8e7004). The first v7 batch passed 66 AER rows on `quote_on_stored_page`. s1661 changes the md5, so the standing jobs pause (R5) until the post-deploy qualification run passes. Write switches stay 0.
- **Test:** `cf-247-s1661-validator-v8-corrected-receipts-contract` (5 tests).

### COORD addendum, 2026-12-06 01:37 AEDT (database clock): s1654 live, s1661 record, C79
- s1654 (university run part 1: site map entry, fetch plan, run start, lessons-hold job) is live (head 20261213100000).
- Record committed here: s1661, write validator v8 (S2-Dev-C, Pilot #1978, migration 20261213099700). A receipt that a later receipt corrects is judged with the correction applied, and a receipt's source may come from its own after.source_id when that source is registered. This clears the false invalids on the English and AER rows.
- C78 done: 95 Canberra courses now have the 2027 page as their primary link (FIB-026, receipts from event 97399).
- C79 (ECU fee year): an official site page on the university's own domain that states which year the course pages' displayed fee is for (ECU international hub: "Semester 1, 2027", "estimated first year indicative fee") is year context for those pages. It is stored with its sha256 and quoted in each receipt. The 2026 rows that came from the same unlabelled figure are superseded in the same step.

### S2-Dev-C record, 6 Dec 2026 02:00 AEDT, database clock (s1662; validator lane, COORD-20261205-169)

- **Release (ready to merge, ruling C35):** Pilot #1981 (head `ad8484d1`), migration `20261213100200` (md5 41eda7ab). Rehearsal 47533326527 passed and was rolled back. Rolled-back integration test 47533321093 passed (`supabase/tests/s1662_validator_recheck_readback.sql`, md5 f39fd999). Branch `s2/devc-s1662-recheck-readback`.
- **Why:**
  - The recheck kind of `security.pilot_write_validator_run_v1` (s1621) called the validator with the consumer read-back turned off. So every course receipt came back deferred and wrote no outcome, but was counted as validated.
  - The first recheck runs (6 Dec 01:54, runs 160 to 162) each validated 200, wrote 0 outcomes and were marked unreconciled.
  - The same 200 invalid receipts were picked every hour, so the corrected receipts (s1661) were never re-judged.
- **What changes:**
  - A recheck reads back while `validator.consumer_readbacks_per_run` (the batch's budget) lasts.
  - A deferred answer counts as deferred, not validated, and the recheck result reports it.
  - Reconciliation (R4) is unchanged.
  - `run_v1` is outside the validator md5, so qualification 15 still counts. Recover is unchanged; write switches stay 0.
- **Validator state:** s1661 (v8) has been live since 01:45, with qualification 15 (41/41, md5 40e47702).
- **Test:** `cf-247-s1662-validator-recheck-readback-contract` (4 tests).

### S2-Build record, 6 Dec 2026 01:54 AEDT, database clock (s1654 live; s1655 site map answer fix)

- **s1654 live:** #1979 merged; four tables; `ondemand_site_map_v1` a0a8ae03, `svc_ondemand_site_map_store_v1` 9e1d09b3, `university_run_start_v1` cfb795d1, `lessons_hold_tick_v1` 8b0afd3b; cron `lessons-hold` active.
- **Evaluator (s1652):** dirty completeness keys 0 at 01:51; burst 699656d1 143 delivered, 404 pending (ready: work for the next read), 394 held; 4bbd83c0 53 delivered, 245 pending (ready). Both hand over at max_until.
- **Fault in s1654 (COORD-20261206-191):** run ec0eb37f (Monash) stayed 'mapping': Firecrawl's map succeeded at 01:38:08, but the store was cancelled by the statement time-out at 01:38:16 (the plan matched every address against every course by regular expression), so the edge answered 422 and map baaa624a stayed 'starting' with its credit reserved.
- **s1655 (ready to merge on green, ruling C35):** Pilot #1980 (head `b855cc4`), migration `20261213100500` (md5 903eced5). The store plans by equality joins (path tokens against course codes, path segments against exact title slugs); `ondemand_site_map_v1` closes a map with no answer after `site_map.stale_minutes` (10) as failed STALE (credit settled, run failed) before a new one. Rehearsal 47533010980: 3 of 3 (stale map closed; 4,589 addresses stored in 412 ms with 586 course pages by code, one by slug, a fee list and a calendar). Re-drive: a new Monash run after merge closes baaa624a and maps again (one credit).
- **Spec:** `cf-247-s1655-site-map-answer-fix-contract` (4 tests; fixture `tests/fixtures/s1655/`).

### COORD addendum, 2026-12-06 02:10 AEDT (database clock): s1661 live, Monash and QUT on, first daily cycle held
- s1661 (validator v8) is live. Records committed here: s1662, the validator recheck reads back (S2-Dev-C, Pilot #1981, migration 20261213100200), and s1655, the site map answer fix (S2-Build, Pilot #1980, migration 20261213100500). The register totals are recomputed for both (1409 / 6110 / 5975).
- D56 activations: Monash v7 fees (288/0) and intakes (95.3% admitted subset, sample 10/10). QUT v4 fees (159/0). QUT intakes are held until QUT's official 2027 calendar is registered: v4 dates its months from live intake rows, not from a calendar (Rule B).
- The first daily cycle, 60b9f9e6 at 02:00, was refused at start: "a burst of this domain and country is draining" (cycle 55b5cb89's bursts, which end at 02:59). It is marked started for the day, so it will not retry. Coordination starts a cycle for the same universities as the service once the bursts end. S2-Build will make a refused start retry rather than count as the day's run.

### S2-Build record, 6 Dec 2026 02:31 AEDT, database clock (s1655 live; s1656 per-module qualification)

- **s1655 live:** #1980 merged; `svc_ondemand_site_map_store_v1` 943fc29e, `ondemand_site_map_v1` 940b7e94 (both as rehearsed), setting `site_map.stale_minutes` 10. Monash run ec0eb37f awaits COORD's re-drive (map baaa624a still 'starting'; the next start closes it STALE).
- **s1656 (ready to merge on green, ruling C35; COORD-189, -192; C44, C77):** Pilot #1982 (head `8026279`), migration `20261213101000` (md5 45473719). `uni_adapter_mapping_qualify_v2` judges fees and intakes on their own (`modules_passed`; a draft is saved when either passes) with the basis-aware fee compare (total = annual × full-time years from the registered duration; below one full-time year annual and total are the whole-course fee; `fee_basis_agree`); `mapping_module_activate_service_v1` refuses MODULE_NOT_PASSED; new `security.provider_extra_domain_service_v1` (Coordination's logged extra-domain path, third-party hosts refused); a refused daily start is not the day's run.
- **Rehearsal (rolled back) 47536491787:** 5 of 5 (Adelaide v7 on job 87bfd05e: fees 195/195, intakes 339/351, both passed, saved as v8; MODULE_NOT_PASSED; CQU content hub approved, topuniversities.com refused; daily retry; grants).
- **Spec:** `cf-247-s1656-per-module-qualify-contract` (4 tests; fixture `tests/fixtures/s1656/`).

### COORD addendum, 2026-12-06 02:39 AEDT (database clock): s1655 live, s1656 record, C79 not applied at ECU
- s1655 (site map answer fix) and s1662 (validator recheck reads back) are live (head 20261213100500). The Monash run ec0eb37f was re-driven: map 9a66d44a replaces the stale baaa624a.
- UTas v7 intakes activated (D56): 96.2% on the admitted subset.
- Record committed here: s1656, per-module qualification (S2-Build, Pilot #1982). It adds a per-module pass, the basis-aware fee compare (C44, C77), MODULE_NOT_PASSED in the service activation, security.provider_extra_domain_service_v1 (third-party hosts refused), and a refused daily start no longer counting as the day's run.
- C79 is not applied at ECU. FIB found that the year line it quoted came from a web-search snippet, not from the stored hub page, which names no year. ECU stays at 2026 until a stored page on ECU's own site names the year. The rule stands; its use at ECU waits for stored evidence.

### S2-Build record, 6 Dec 2026 03:08 AEDT, database clock (s1656 live; s1657 run map depth)

- **s1656 live:** #1982 merged; `uni_adapter_mapping_qualify_v2` 01848b21, `mapping_module_activate_service_v1` 4aa7c4a2, `mdg_daily_cycle_due_v1` 3746715f, `provider_extra_domain_service_v1` 191fe55a (all as rehearsed). Daily cycle: refused starts at 02:45 and 03:00 (bursts draining) now retry; cycle 55b5cb89's bursts ended at 03:00 (max_minutes), so the 03:15 tick starts the day's cycle.
- **Monash run ec0eb37f (re-driven by COORD at 02:39):** map baaa624a closed STALE by s1655; map 9a66d44a done (1,097 addresses, 32 planned, 7 course pages) — too shallow (COORD-20261206-194).
- **s1657 (ready to merge on green, ruling C35; COORD-194):** Pilot #1983 (head `08492c6`), migration `20261213101500` (md5 75e3847a). New `security.ondemand_site_map_v2` (any host of the provider: website or approved extra domain, from its root or a course-area path); `university_run_start_v1` maps every host and the website's course area from the active mapping (discovery.include_paths, else the literal prefix of url_pattern; Monash /study/); the store matches a course by the university's own code learned from its bound page address (Monash m3709; course_code holds the CRICOS code) and keeps course pages inside the mapping's pattern; new `security.university_run_plan_gate_v1` plans a run only when its plan holds `university_run.min_plan_coverage` (0.9) of the linked courses, else failed PLAN_COVERAGE_BELOW.
- **Rehearsal (rolled back) 47540126055:** Monash run maps root (reused) and /study/; 384 bound addresses planned 312 course pages by own code, no study-abroad page; gate 314 of 503 (0.62) failed as it should for a partial list; foreign host refused; v1 unchanged. The first rehearsal (47539988681) planned 0 from the same addresses, which found the own-code gap.
- **Spec:** `cf-247-s1657-run-map-depth-contract` (4 tests; fixture `tests/fixtures/s1657/`).

### COORD addendum, 2026-12-06 03:25 AEDT (database clock): s1656 live, first daily cycle running, s1657 record
- s1656 is live (head 20261213101000). Activated (D56): Adelaide v8 fees and intakes; QUT v6 intakes (registered 2027 calendar bf89554b); Deakin v8 fees (36/0) and intakes (35/35, without the 7 Layer 4 pages). CQU's content hub was added through the extra-domain service path.
- First daily cycle 44517841 started at 03:15 (the starts at 02:00, 02:45 and 03:00 were refused while cycle 55b5cb89's bursts were draining). It covers 10 universities on 8a2ea87ea80b, with 3 reader jobs of 736 pages, all read.
- Record committed here: s1657, run map depth (S2-Build, Pilot #1983). The run maps every listed host and each course-area path, matches courses by the university's own code, and fails with PLAN_COVERAGE_BELOW unless the plan holds 90% of linked courses.
- WSU and Flinders fees stay on their official 2027 schedules, because their course pages print no year or no international view.

### S2-Build record, 6 Dec 2026 03:46 AEDT, database clock (s1657 live; s1658 sample-only intakes and fixes)

- **s1657 live:** #1983 merged; `svc_ondemand_site_map_store_v1` 8c2fd867, `ondemand_site_map_v2` 86304e07, `university_run_start_v1` d9555921, `university_run_plan_gate_v1` d7f2e6d3 (as rehearsed); `ondemand_site_map_v1` fe88e326. Daily cycle 44517841 started 03:15 over 10 universities (3 reader jobs), admitted with no stop.
- **Monash run ec0eb37f (course-area map 17b2d9e9, 630 addresses, 305 course pages):** gate failed, 290 of 503 linked courses planned (0.58). Of the 213 missing, 87 are bound to /study/course/<code>?international=true addresses the map does not list, 29 to find-a-course pages the map did not list, and most of the rest to stale pages on other hosts (monash.edu.au coursefinder, www3 handbooks 2014–2016, handbook.monash.edu 2021–2026).
- **s1658 (ready to merge on green, ruling C35; COORD-196; C81):** Pilot #1984 (head `44226be`), migration `20261213102000` (md5 c2013030). `uni_adapter_mapping_qualify_v2` baseline `sample_only` (first-write intakes on a checked sample of `mapping.qualify_sample_pages` pages; every row ok or ok_calendar; pages with rows ≥ `mapping.activate_min_coverage`), read by `mapping_module_activate_service_v1`; `mapping_qualify_pages_v1` lists stored HTML only; fee_agree for the target year and every coverage capped at 1; a new run supersedes an open run that fetched nothing.
- **Rehearsal (rolled back) 47543833147:** 5 of 5 (Monash sample_only: 8 rows all ok_calendar, 4 of 6 pages with rows, not passed; Flinders pages all HTML; service reads sample_only and caps coverage; supersede; md5s).
- **Spec:** `cf-247-s1658-sample-only-and-fixes-contract` (4 tests; fixture `tests/fixtures/s1658/`).

### COORD addendum, 2026-12-06 03:49 AEDT (database clock): first daily cycle admitted, s1658 record
- The first daily cycle, 44517841, was admitted at 03:30 with C23 passed: 736 of 736 pages read and 53 course revisions acknowledged, with read-back not_showing 0. Since 02:40 the catalogue gained 13 courses with a 2027 fee and 50 with a dated 2027 intake.
- s1657 is live. The Monash run ec0eb37f mapped /study/ (630 addresses, 305 planned), but the plan gate failed at 290 of 503 linked courses (0.58 against the 0.9 bar). It is sent to S2-Build: the plan should also take each linked course's bound official address.
- Record committed here: s1658, sample-only intake qualification (C81) and fixes (S2-Build, Pilot #1984). The qualify page set is stored HTML only, fee_agree counts the target year, coverage is capped at 1, and a new run supersedes an open run.
- C82: a follow-up receipt is judged against the time of the write it cites (S2-Dev-C, s1663).

### S2-Dev-C record, 6 Dec 2026 04:15 AEDT, database clock (s1663; ruling C82, COORD-20261206-197)

- **Release (ready to merge, ruling C35):** Pilot #1985 (head `398520a9`), migration `20261213102500` (md5 69339139). Rehearsal 47546206109 passed and was rolled back. Rolled-back integration test 47546200031 passed (`supabase/tests/s1663_validator_followup_rebuilt.sql`, md5 148cac70). Branch `s2/devc-s1663-followup-rebuilt`.
- **What changes (write validator v9, C82):**
  - For the C70 (a) no-revision delivery proof, the stored Website v2 and Zoho items must be rebuilt at or after the latest earlier write the receipt cites (`original_write_event`, `follow_up_of` or `corrects_event`). A receipt that cites none is judged against its own time, as before. Recorded in `checks.rebuilt_against`.
  - Both consumers must still show the row; every other check is unchanged.
  - This closes the 160 English `eng_receipt_fix` follow-ups that were `consumer_not_showing` only because they are receipt-only (stored 11:48 to 11:49Z; cited writes 11:47:16Z; receipts 12:24Z). All 160 pass against the latest write they cite.
- **Validator state:** v8 (s1661) is live, and s1662 recheck has been live since 02:20. s1663 changes the md5, so the standing jobs pause (R5) until the post-deploy qualification run passes. Write switches stay 0.
- **Test:** `cf-247-s1663-validator-v9-followup-rebuilt-contract` (4 tests).

### COORD addendum, 2026-12-06 04:12 AEDT (database clock): s1658 live, s1663 record, C83, C84
- s1658 (sample-only intakes and fixes) is live (head 20261213102000). Flinders' 2027 calendar periods were registered from stored page aaa54453 (proposal de43c809, receipt 98218).
- Record committed here: s1663, write validator v9 (C82: a follow-up receipt is judged against the write it cites), S2-Dev-C, Pilot #1985.
- C83 (SCU year anchor): a year-view address (/2027/) together with a page title naming the same year anchors the year for the values on that page. Both are required.
- C84 (Flinders start dates): an "International Course Guide <year>" label on the same stored course page is the year context for that page's start months (Rule B dates from the registered calendar). A page without it is held.

### S2-Build record, 6 Dec 2026 04:24 AEDT, database clock (s1658 live; s1659 host list and bound links)

- **s1658 live:** #1984 merged; `uni_adapter_mapping_qualify_v2` f7537ae5, `mapping_module_activate_service_v1` 9ce24764, `mapping_qualify_pages_v1` a6d6bf54, `university_run_start_v1` 29e70df4 (as rehearsed); setting `mapping.qualify_sample_pages` 20.
- **s1659 (ready to merge on green, ruling C35; COORD-20261206-197 fault, -198; D58):** Pilot #1986 (head `2a1f8b5`), migration `20261213103000` (md5 806f6f8c; renumbered above DEVC s1663). Capture, discovery crawl and site map test the host against `security.provider_hosts_v1` (website, host aliases, approved extra domains) with the subdomain rule (read-back: CQU's content hub capture accepted); a run's plan includes each linked course's own bound address on the provider's hosts and inside the mapping pattern; the plan gate reports the remainder by reason.
- **Rehearsal (rolled back) 47547565221:** 5 of 5. Monash with bound links: 387 of 485 linked courses planned (0.80); unplanned 29 bound off-host, 51 outside the pattern, 18 on-host in pattern; 81 active courses with no bound link.
- **Spec:** `cf-247-s1659-hosts-and-bound-links-contract` (4 tests; fixture `tests/fixtures/s1659/`).

### COORD addendum, 2026-12-06 04:36 AEDT (database clock): s1663 live, UQ intakes on, s1659 record
- s1663 (validator v9, C82) is live (head 20261213102500). UQ v5 intakes activated (D56): 492 of 498 admitted rows (98.8%), sample 10/10. UQ fees wait on the duration-aware compare.
- Record committed here: s1659, the host list and bound links (S2-Build, Pilot #1986). Capture, discovery crawl and site map read security.provider_hosts_v1, so CQU's content hub is accepted. A run's plan takes each linked course's bound address, and the gate reports unplanned courses by reason. Rehearsal: Monash 387 of 485 (0.80); 80 stale links (off-host or outside the pattern) go to relinking under C53, and 81 courses have no link at all.

### S2-Dev-C record, 6 Dec 2026 05:20 AEDT, database clock (s1664; COORD-20261206-201)

- **Release (ready to merge, ruling C35):** Pilot #1988 (head `613951b6`), migration `20261213103500` (md5 95f29ab1). Rehearsal 47552483257 passed and was rolled back. Rolled-back integration test 47552477960 passed (`supabase/tests/s1664_validator_oldest_superseded.sql`, md5 b8f2fc0e). Branch `s2/devc-s1664-batch-oldest-superseded`.
- **What changes (write validator v10):**
  - (a) Each batch takes `validator.batch_oldest_share` (new setting, default 0.5, G2) of its receipts from the oldest unjudged within the lookback and the rest from the newest, worked through in turn. Older receipts are no longer starved by new ones (5 Dec: 12,969 receipts against about 480 read-backs an hour).
  - (b) A value write is `cannot_validate` with reason `superseded_by_newer_write` (the newer receipt named; missing `newer_receipt_valid`) when the newest later pilot write receipt on the same row carries every differing field with the row's current value and is not invalid. It becomes `superseded_by_newer_valid` once that receipt is valid; otherwise it stays invalid.
  - No outcome state is added: an applied migration may not drop the check constraint.
  - Live: 105 value_differs invalids (FI course_url_set 54, course_link_update 36; S2 scholarship value sets 15) each have such a newer receipt. The 6 scholarship machine_check_failed stay invalid (ISSUES for S4-SCH).
- **Validator state:** v9 (s1663) has been live since 04:35, with qualification 17 (41/41). `validator_jobs.runs_per_tick` was raised to 6 (event 98516). s1664 changes the md5, so the standing jobs pause (R5) until the post-deploy qualification run passes. Write switches stay 0.
- **Test:** `cf-247-s1664-validator-v10-oldest-superseded-contract` (6 tests).

**COORD addendum (2026-12-06 05:27 AEDT), s1664:** recorded before Pilot #1988 merges (C35). Validator v10: each batch takes `validator.batch_oldest_share` (0.5) from the oldest unjudged receipts; a value write overwritten by a newer pilot write on the same row is `cannot_validate / superseded_by_newer_write`, turning `superseded_by_newer_valid` once that write is valid. No new outcome state (that would need a constraint drop by paste file). Migration version is taken at rebase above main; S2-Build s1670 (#1987) renumbers above it. Daily-cycle burst stall cause found (clean cohort members never settle; COORD-202); fix in s1671. D60 recorded (one reader build, automatic requalify before the switch).

### S2-Build record, 6 Dec 2026 05:01 AEDT, database clock (s1659 live; s1670 duration fees, pattern pages, page_label)

- **s1659 live:** #1986 merged; `ondemand_page_capture_v1` a19c81aa, `ondemand_discovery_crawl_v2` b5e693e2, `ondemand_site_map_v2` c19128cc, `university_run_start_v1` 938f7cee, `university_run_plan_gate_v1` a9ff0d97 (as rehearsed).
- **Daily cycle bursts (COORD-200):** not stuck. No dirty completeness keys; every pending key of 0d5672d5 (870) and 154ae8fe (763) is ready (applicable, no 2027 value read), so none can deliver; they hand over at max_until 07:15.
- **s1670 (ready to merge on green, ruling C35; COORD-199, -201):** Pilot #1987 (head `ce688a7`), migration `20261213104000` (md5 14603fd1; renumbered above DEVC s1664). `uni_adapter_mapping_qualify_v2` takes the course duration from the page's course (evidence entity_id is null or the provider), so sub-year totals and annual rates agree by duration (UQ v5 290/290, 37 by duration); sample_only reads on-demand captures naming the provider; new `security.mapping_qualify_pages_v2` (stored HTML fitting a version's url_pattern and view); the mapping checker accepts year_context page_label with its quoted label (C84; the reader reads it from the page text on build 8a2ea87ea80b).
- **Needs a reader container build (COORD decision; D53 requalification):** year_context url with a title naming the same year (C83), site_page (C79), empty table cells (FIB-028).
- **Rehearsal (rolled back) 47554522543 (after the renumber; first 47551120659):** 4 of 4. **Spec:** `cf-247-s1670-duration-fees-pattern-pages-contract` (4 tests; fixture `tests/fixtures/s1670/`).

### S2-Build record, 6 Dec 2026 05:40 AEDT, database clock (s1671 burst settle)

- **s1671 (ready to merge on green after #1987, ruling C35; COORD-20261206-202 (1)):** Pilot #1989 (head `77d769f`), migration `20261213104500` (md5 966eb38c). Daily cycle 44517841's bursts sat with 1,633 clean, ready members until max_until 07:15, blocking new starts. Once a cycle is admitted, `mdg_cycle_step_v1` hands over each burst member still pending whose completeness row is clean and evaluated since its start (counted unchanged or ready, `settled_clean` in the report) and steps the burst again, so it ends drained. A dirty member waits for mdg-evaluate as before.
- **Rehearsal (rolled back) 47554939940:** 2 of 2 (cycle 44517841: fees 404 unchanged + 466 ready, intakes 245 unchanged + 518 ready settled; both bursts drained; cycle ended).
- **Spec:** `cf-247-s1671-burst-settle-clean-contract` (3 tests; fixture `tests/fixtures/s1671/`).

**COORD addendum (2026-12-06 05:47 AEDT), s1670 and s1671:** recorded together before Pilot #1987 (s1670, migration 20261213104000) and #1989 (s1671, 20261213104500) merge, in that order (C35). s1664 is live (head 20261213103500). s1671 settles clean daily-cycle burst members and ends the burst drained (COORD-202). Rulings since the last record: C85 (Notre Dame fees: coursework typed hold; research award-type rate) and C86 (retired or moved courses go to the Layer 1 lifecycle list as `admin_control_events` area `layer1`, action `course_lifecycle_proposal`; nothing withdrawn by a lane). Register totals 1417 / 6143 / 6008.

### S2-Dev-C record, 6 Dec 2026 06:00 AEDT, database clock (s1665; validator lane)

- **Release (ready to merge, ruling C35):** Pilot #1990 (head `b1f803f3`), migration `20261213105000` (md5 4d17a82f; renumbered from 104500 after S2-Build's s1671). Rehearsal 47556242950 passed and was rolled back. Rolled-back integration test 47556532465 passed (`supabase/tests/s1665_validator_receipt_indexes.sql`, md5 3c7d7a9c). Branch `s2/devc-s1665-receipt-indexes`.
- **Why:**
  - The validator looks up later pilot write receipts by row (superseded loop, s1664) and by cited receipt (s1661), with no index on `pipeline.admin_control_events` (83,000 rows, 161 MB).
  - One validate call on a 4 Dec receipt took 546 ms, and a recheck tick ran past the statement time-out at 05:44. So the 105 overwritten receipts (C70, s1664) were not re-judged, and since s1664 the batch's oldest share is slow too.
- **What changes:**
  - Six partial indexes, all only on pilot write receipts or on rows where the key is present: `row_id` and `entity_id` (btree, with the validator's exact receipt predicate), `superseded_row_ids` (GIN), and `corrects_event`, `follow_up_of`, `original_write_event` (btree).
  - Nothing else changes; the validator md5 is unchanged (qualification 19 still counts).
  - The test shows the planner uses the row index, and an old receipt validates in under 200 ms.
- **Validator state:**
  - s1664 (v10) has been live since 05:42, with qualification 19 (41/41, md5 6da95c48).
  - The 160 C82 follow-ups are all valid.
  - The 105 overwritten receipts are re-judged after s1665.
  - Batch runs 234 to 239 done; 6 scholarship machine_check_failed remain ISSUES for S4-SCH.
- **Test:** `cf-247-s1665-validator-receipt-indexes-contract` (3 tests).

**COORD addendum (2026-12-06 06:13 AEDT), s1665:** recorded before Pilot #1990 (migration 20261213105000) merges (C35). Six partial indexes on `pipeline.admin_control_events` for the validator receipt lookups; the validator md5 is unchanged. The recheck tick had hit the statement time-out, and no outcome was written for 25 minutes. s1670 and s1671 are live (head 20261213104500); the daily-cycle bursts were handed over and cycle 44517841 ended, with C23 passed. CQU v6 intakes were activated through the D56 service path (sample_only C81, 42 of 42 rows). Register totals 1418 / 6146 / 6011.

### S2-Build record, 6 Dec 2026 06:18 AEDT, database clock (s1670, s1671 live; s1672 requalification kept, lifecycle list, intake block, refusal reason)

- **s1670 live:** #1987 merged; `uni_adapter_mapping_qualify_v2` 9ea3349a, `uni_adapter_mapping_check_v1` 3321a896, `mapping_qualify_pages_v2` e0aecdf9 (as rehearsed). **s1671 live:** #1989 merged; `mdg_cycle_step_v1` 7868419c; daily cycle 44517841's bursts 0d5672d5 and 154ae8fe ended drained.
- **s1672 (ready to merge on green, ruling C35; COORD-204, -205; C86):** Pilot #1991 (head `2e4a8a8`), migration `20261213105500` (md5 b65ec183; renumbered above DEVC s1665). New table `pipeline.mapping_module_qualifications`: a requalified (qualified or active) version keeps its passing modules and `mapping_module_activate_service_v1` reads the newest; new `security.layer1_course_lifecycle_list_v1` (admin_control_events area layer1, course_lifecycle_proposal without a later course_lifecycle_decided), left out of `university_run_plan_gate_v1` (on_lifecycle_list) and carried in `admin_layer1_operations_read` (course_lifecycle_proposals); sample_only coverage over pages matching `intake_block_re` (checker validates it); a refused capture always names its reason (placeholder replaced by the edge's code). CSU's refusals were REDIRECTED (recorded since s1647).
- **Rehearsal (rolled back) 47558676313:** 5 of 5 (UQ v5 requalified, fees and intakes kept, service read them, agreement 1.0; Monash gate 380 of 478 with 82 on the lifecycle list; intake_block_re checked; reason replaced; md5s).
- **Spec:** `cf-247-s1672-requal-lifecycle-block-refusal-contract` (4 tests; fixture `tests/fixtures/s1672/`).

### S2-Dev-C record, 6 Dec 2026 06:25 AEDT, database clock (s1666; validator lane)

- **Release (ready to merge, ruling C35; merges after S2-Build's #1991 at 105500):** Pilot #1992 (head `89ee81f4`), migration `20261213106000` (md5 88aa6a3a). Rehearsal 47559013752 passed and was rolled back. Rolled-back integration test 47559007785 passed (`supabase/tests/s1666_validator_tick_time_budget.sql`, md5 7e4bf85e). Branch `s2/devc-s1666-tick-time-budget`.
- **Why:**
  - A validator tick makes up to `validator_jobs.runs_per_tick` runs inside one cron statement, which times out at two minutes.
  - When `runs_per_tick` went from 3 to 6 (event 98516, on DEVC-043 (b)), the validator-batch ticks of 05:52 and 06:07 were cancelled and rolled back. No receipt was judged for 25 minutes (cron.job_run_details).
- **What changes:**
  - The tick starts another run only while the firing has spent less than `validator_jobs.tick_seconds_max` (new setting, default 75, range 10 to 110 seconds), and reports `elapsed_ms` and `stopped_for`.
  - The tick is outside the validator md5 (no re-qualify).
- **Meanwhile:**
  - DEVC-046 asked COORD to set `runs_per_tick` back to 3 until this is live.
  - s1665 (receipt indexes) has been live since 06:10.
  - A hand recheck (run 250, reconciled) took 30 of the 105 overwritten receipts to `superseded_by_newer_write`; the rest follow.
- **Test:** `cf-247-s1666-validator-tick-time-budget-contract` (4 tests).

**COORD addendum (2026-12-06 06:37 AEDT), s1672 and s1666:** recorded together before Pilot #1991 (s1672, migration 20261213105500) and #1992 (s1666, 20261213106000) merge, in that order (C35). Both records were kept on conflict. s1665 is live (head 20261213105000). `validator_jobs.runs_per_tick` is back from 6 to 3 (event 98899): at 6, every batch tick passed the 2-minute cron limit and rolled back. s1666 adds a tick time budget. UQ v7 fees and intakes were activated through the D56 service path. Register totals are recomputed as the base plus each release: 1420 / 6154 / 6019.

### S2-Build record, 6 Dec 2026 06:54 AEDT, database clock (s1672 live; s1673 page_scripts, lifecycle withdrawal)

- **s1672 live:** #1991 merged; `uni_adapter_mapping_qualify_v2` 9b0b2c62, `mapping_module_activate_service_v1` 4c159c5f, `university_run_plan_gate_v1` 2c0cc8c5, `layer1_course_lifecycle_list_v1` c1af61f7, `svc_ondemand_crawl_finish_v1` b3781eb8, `svc_ondemand_crawl_reason_v1` 5cd22f30 (as rehearsed); table `pipeline.mapping_module_qualifications`.
- **s1673 (ready to merge on green, ruling C35; AER-049, COORD-204, -206):** Pilot #1993 (head `84d9f8f`), migration `20261213106500` (md5 639ae34f), edge `ondemand-crawl` v1.4.0 (index.ts md5 9ca57861; new scripts.ts). New table `pipeline.page_script_reads`, `security.page_scripts_read_v1` and `public.svc_page_scripts_store_v1`: a stored HTML page's script src values and inline-script URL strings, read from storage with no fetch (D58) and no credit, with the sha256 check (AER finds Carleton's requirement endpoint for route 4). `layer1_course_lifecycle_list_v1` treats `course_lifecycle_proposal_withdrawn` as closing a proposal (C86).
- **Rehearsal (rolled back) 47562108944:** 4 of 4. **Spec:** `cf-247-s1673-page-scripts-withdrawn-contract` (4 tests; fixture `tests/fixtures/s1673/`); `cf-247-s1654-university-run-part1-contract` version check widened to v1.3 or later (guard unchanged).
- **D60 bundle (next):** C83 url+title, C79 site_page, FIB-028 empty cells, and FIB-037 page_text_v1 keeping links on any provider host; all are reader container changes.

**COORD addendum (2026-12-06 07:12 AEDT), s1673:** recorded before Pilot #1993 merges (migration 20261213106500, edge ondemand-crawl v1.4.0) (C35). s1672 and s1666 are live (head 20261213106000). `validator_jobs.runs_per_tick` is at 6 behind the 75 s tick budget (event 98907), and the batch ticks succeed. Newcastle v4 intakes were activated through the D56 service path (sample_only C81, 39 of 39 rows, coverage 230 of 231). Provider-host links in page_text_v1 go with the D60 reader build (s1674). Register totals 1421 / 6158 / 6023.

### S2-Build record, 6 Dec 2026 07:31 AEDT, database clock (s1675 shared addresses, redirects, sample size)

- **s1675 (ready to merge on green after #1993, ruling C35; COORD-208, -209; ENG-012):** Pilot #1994 (head `ec5b584`), migration `20261213107000` (md5 31cc32a9), edge `ondemand-crawl` v1.5.0 (md5 150a95e9). The run gate counts a course planned when its own bound address is in the plan (shared addresses); a page capture follows a redirect to an https address on the provider's hosts (new column `ondemand_crawls.redirected_to`, `public.svc_ondemand_crawl_redirect_v1`; stored at the final address) and otherwise refuses `REDIRECTED: <target>`; a sample_only pass on fewer pages than min(`mapping.qualify_sample_pages`, the pattern's listed pages) says sample_too_small.
- **Rehearsal (rolled back) 47565672038:** 5 of 5. Monash gate 393 of 431 = 0.912, passed (26 off-host and 12 outside the pattern left for FI's relinks; 129 on the lifecycle list); CSU on-host redirect recorded and stored; sample_too_small at 6 of 20 pages.
- **Spec:** `cf-247-s1675-shared-redirect-sample-contract` (3 tests; fixture `tests/fixtures/s1675/`); s1614 and s1673 specs' redirect and version checks updated (guards unchanged).

**COORD addendum (2026-12-06 07:36 AEDT), s1675:** recorded before Pilot #1994 (migration 20261213107000, edge ondemand-crawl v1.5.0). That PR merges after #1993 (s1673), on which it is stacked (C35). Flinders v8 intakes were activated through the D56 service path: sample_only C81, 17 of 17 rows, coverage 120 of 120 pages that carry the C84 course-guide label. The 29 pages without the label stay held under C84. 16 of 53 universities are on automated admission. Register totals 1422 / 6161 / 6026.

- **s1676 (main-green-fix, COORD-211; live on deploy):** Pilot #1995 (head `bde9449`, labels `main-green-fix`, `live-dry-run`), migration `20261213106200` (md5 98d61999). Main went red after s1672: deployed UAT 47561582867 failed `layer1-operations-deployed.spec.mjs:46` (no Layer 1 source row within the 6 s screen wait). Cause: s1672's `security.layer1_course_lifecycle_list_v1` joined every course to `admin_control_events` by a text cast (3.2 s), and `security.admin_layer1_operations_read` carries it, so the read took 3.7 s for a rank-4 user (77 sources, no error). The list now reads the layer1 events by the area index and courses by primary key; a proposal closes on a later decision or withdrawal. Not s1673's code: #1993 then #1994 merge in order once main is green.
- **Rehearsal (rolled back) 47569314761:** 3 of 3. List 82 ms (was 3,177 ms), 139 courses; a withdrawal closes a proposal; list md5 7d059e6b.
- **Spec:** `cf-247-s1676-lifecycle-list-fast-contract` (2 tests; fixture `tests/fixtures/s1676/`).

**COORD addendum (2026-12-06 08:14 AEDT), s1676 (main-green-fix):** recorded before Pilot #1995 merges (migration 20261213106200) (C35). Main has been red since deployed UAT 47561582867 (19:47Z): the Layer 1 Register source rows timed out at 6 s. The cause is that s1672's lifecycle list joined admin_control_events by a text cast (3,177 ms). s1676 reads the list by index (82 ms). Once the deployed UAT of main passes, #1993 (s1673) and #1994 (s1675) merge in that order. Flinders v8 and Newcastle v4 intakes are active: 16 of 53 universities, 28 modules. Register totals 1423 / 6163 / 6028.

- **s1677 (COORD-213; live on deploy):** Pilot #1996 (head `b6ea2a2`), migration `20261213106700` (md5 2b17a9e5), edge `ondemand-crawl` v1.4.0 (index.ts md5 6645d531). s1673 (#1993) merged after s1676 had replaced the lifecycle list, so its md5 pre-check refused at Deploy on merge 47570611434: nothing of s1673 went live and no edge deployed (`ondemand-crawl` still v1.3.0). Its file `20261213106500` stays on main as merged, with no history row. s1677 applies s1673's `pipeline.page_script_reads`, `security.page_scripts_read_v1` and `public.svc_page_scripts_store_v1` byte for byte (the withdrawal is already in s1676) and redeploys the edge.
- **Guard against a repeat:** migration pre-flight check 7 refuses a migration whose md5 pre-check targets a function that main replaced after the branch split (create or replace, or a `pg_get_functiondef` patch run by execute). `scripts/ci/auto-merge.sh` runs `PRE_MERGE_CHECK` just before merging a pull request that adds a migration; Pilot sets it to `scripts/ci/pre-merge-migration-check.sh` (pre-flight against main as it is then); admin leaves it empty (its auto-merge.sh is updated byte for byte in this record). Incident replay: s1673's head against main with s1676 is refused; against main before s1676 it passes.
- **Rehearsal (rolled back) 47572905486:** 4 of 4. Objects live, list unchanged (7d059e6b), service-role grants; page_scripts_read_v1 e490c719, store fe7e6537.
- **Spec:** `cf-247-s1677-apply-s1673-pre-merge-check-contract` (3 tests; fixture `tests/fixtures/s1677/`; check 7 executed in a scratch git repository).

### S2-Dev-C record, 6 Dec 2026 08:50 AEDT, database clock (s1667; validator lane)

- **Release (ready to merge, ruling C35; merges once `main` is green again, after S2-Build's fix):** Pilot #1997 (head `f76778fc`), migration `20261213107500` (md5 76393b38). Rehearsal 47571546706 passed and was rolled back. Rolled-back integration test 47573144285 passed (`supabase/tests/s1667_validator_receipt_classes.sql`, md5 84557a01). Branch `s2/devc-s1667-receipt-classes`. Approved by COORD-20261206-211 and -212.
- **Why:**
  - Of the 202 `no_row_named` receipts on 6 Dec, 196 were not row writes: lifecycle proposals, decisions and withdrawals, English holds and mapping drafts.
  - FI summaries 75600 and 75616 report counts but list no rows. FI 75617 holds only.
  - Of 37 AER `receipt_incomplete` receipts, 26 point at entry rows that are now inactive.
- **What changes (write validator v11):**
  - `not_a_row_write`: the receipt names no row and its action is in the new list setting `validator_lists.non_write_actions`, or its counts are holds only.
  - `summary_without_rows`: the receipt names no row, has counts and lists no rows. Nothing is reconstructed from timestamps.
  - `row_retired_later`: an incomplete receipt whose row's status is in the new list setting `validator_lists.retired_row_statuses` (inactive, superseded), where a later pilot write receipt names the row; that receipt is named. With no later receipt the outcome stays `receipt_incomplete`.
  - All three are `cannot_validate`. No outcome state is added and no constraint is touched. Both lists are outside the validator md5. The targets' `status_off_values` are unchanged.
  - Qualification pack: 44 cases.
  - The validator md5 changes, so the standing jobs pause (R5) until the post-deploy qualification run passes.
- **Since the analysis:** AER follow-ups (for example 99182 for 74691) have completed the 9 retired-row receipts that had a later receipt. The 17 rows made inactive with no receipt stay `receipt_incomplete`, and were reported to Coordination.
- **Test:** `cf-247-s1667-validator-v11-receipt-classes-contract` (7 tests).

**COORD addendum (2026-12-06 08:56 AEDT), s1677 and s1667:** recorded together (C35), both entries kept on conflict.
- s1677 (Pilot #1996, migration 20261213106700): applies the parts of s1673 that never went live. The s1673 deploy failed because its pre-check expected the lifecycle list s1676 had already replaced. s1677 also adds a pre-merge check for stale md5 pre-checks.
- s1667 (Pilot #1997, 20261213107500): write validator v11 adds the receipt classes not_a_row_write, summary_without_rows and row_retired_later.
- Merge order: #1996, then #1994 (s1675, rebased, 20261213107000; recorded in #1644), then #1997.
- Register totals are recomputed as the base plus each release: 1425 / 6173 / 6038.

- **s1675 renumbered (COORD-215):** Pilot #1994 now head `563e1f1`, rebased on main after s1667 (#1997): migration renamed `20261213107000` → `20261213108000`, content unchanged (md5 31cc32a9); its pre-checks still match live (gate 2c0cc8c5, capture a19c81aa, crawl page 221f9e75, qualify_v2 9b0b2c62). Fixture and spec follow the new name. Pre-flight and the s1677 pre-merge check pass against main `ebdc52b`. Edge `ondemand-crawl` v1.5.0 index.ts md5 66d15a6f.

**COORD addendum (2026-12-06 09:42 AEDT), s1675 renumbered:** Pilot #1994 now carries migration 20261213108000, above s1667. The file content is unchanged (md5 31cc32a9). It is recorded before merging (C35). s1677 and s1667 are live (head 20261213107500), and Deploy on merge and the deployed UAT both succeeded. UOW v6 intakes were activated through the D56 service path: 17 of 53 universities, 29 modules.

- **s1678 (COORD-215, -216; AER-055; live on deploy):** Pilot #1998 (head `9f07037`), migration `20261213108500` (md5 6a053c94), edge `ondemand-crawl` v1.6.0 (index.ts md5 9f7ace22). Carleton's program form redirects to `/applicant-type/<background>/`, whose program lines render from the form's cookies (`apply_type`, `apply_program`, `apply_type_intl`), so pages are captured by GET with a Cookie header. `security.ondemand_page_capture_v2` adds one Cookie (name=value pairs, direct read only; v1 calls it with none; kept on `ondemand_crawls.request_cookie`); the edge sends it only on the direct read, follows redirects by hand on the provider's hosts and never falls back to Firecrawl. New `pipeline.university_api_sources`, `pipeline.university_api_requests`, `security.university_api_source_register_v1`, `security.university_api_capture_next_v1` (setting `ondemand.api_capture_batch`, 5) and `security.university_api_requests_v1`. Carleton registered: 131 programs × 12 international backgrounds = 1,572 requests; nothing captured by the migration.
- **Rehearsal (rolled back) 47580422952:** 9 of 9; md5 v1 4af63332, v2 a7a05a5d, register ef8a81a2, next cf864f22, read c4455a20. Probes (throwaway workflows): 47576706314, 47576779180, 47579882590, 47580019364.
- **Spec:** `cf-247-s1678-api-source-cookie-capture-contract` (4 tests; fixture `tests/fixtures/s1678/`); s1614 and s1675 specs' redirect-host line follows the shared `ownHost` test (guards unchanged).

**COORD addendum (2026-12-06 10:20 AEDT), s1678:** recorded before Pilot #1998 merges (migration 20261213108500, edge ondemand-crawl v1.6.0) (C35). It adds university API sources read by GET with a Cookie header, on provider hosts only and direct reads only, and registers Carleton. s1675 is live (head 20261213108000) and the Monash run passed its plan gate (0.911). The university run has no fetch, read or admit stage yet; that is BUILD's top item (COORD-220). S4-SCH and S4-DESC have restarted in new chats. Register totals 1426 / 6177 / 6042.

**COORD addendum (2026-12-06 10:32 AEDT), D61 and D62 (Platform Admin 10:26 and 10:31):**
- D61: the engine is built once, and everything else is configuration. Workflows, readers (a module list plus mapping specs), schedules and country onboarding are held as rows. Scale and speed are set through the toolset. Releases are for engine capabilities and faults only.
- D62: the platform is to be self-sufficient, resilient and self-improving. The mechanisms are dead-man rows, one reconciler, a deploy verifier, rule promotion, a drift canary and a recipe library. The measures start from today: engine share of writes is about 19%, and 6 stalls were found by a chat on 6 Dec.
- Design document: `docs/platform/2026-12-06-globaled-engine-d61-d62.md`. S2-Build's engine design is due about 11:30. s1674 (the D60 reader build) and the English and entry code are held until they fit D61.
- The flow page "StudySearch v7.2 flow" is at version 3.0 and is updated each hour.
- 17 of 53 universities are on automated admission, with 29 modules.

**COORD addendum (2026-12-06 10:41 AEDT), D63 "Self-piloting engine" (Platform Admin 10:39):**
- When configuration or readers can't solve something, the engine opens a gap row.
- An AI plan follows: what is needed, the steps, the cost, the time and the acceptance criteria.
- The Platform Admin approves it as a job. It then runs as an engine pilot in a sandbox, and its output is adopted as spec or rule rows through the D56 gate.
- Data-gap inbox reports, freshness-driven refresh and intelligence jobs feed it.
- Design: section 7 of `docs/platform/2026-12-06-globaled-engine-d61-d62.md`. The flow page is at version 3.2.

### S2-Dev-C record, 6 Dec 2026 10:45 AEDT, database clock (s1668; validator lane)

- **Release (ready to merge, ruling C35; COORD-20261206-219 option (b), live on deploy):** Pilot #1999 (head `72f6bca1`), migration `20261213109500` (md5 e8585068). Rehearsal 47582749381 passed against live head 20261213108500 and was rolled back. Rolled-back integration test 47582751736 passed (`supabase/tests/s1668_validator_followup_review_item.sql`, md5 57ffcc0f). Branch `s2/devc-s1668-followup-review-item`.
- **Why:** 36 AER follow-ups (AER-053 and AER-054, events 98922 to 99207) carried evidence but no review item. The Layer 4 machine check could not run on them (`machine_check_unavailable` / `no_review_item`), although each original receipt names its review item.
- **What changes (write validator v12):**
  - A follow-up or correction receipt that names no review item takes it from the earlier receipt it cites on the same row (`follow_up_of`, `corrects_event` or `original_write_event`), recorded in `checks.review_item_from`.
  - A receipt's own review item always wins. The decision is still read from the Layer 4 review item's status.
  - No state, setting, target or constraint changes. The validator md5 changes, so the standing jobs pause (R5) until the post-deploy qualification passes.
- **s1667 since deploy:** qualification 25 passed 44 of 44. Under v11 so far: `not_a_row_write` 199 and `receipt_incomplete` 3. The FI summaries 75600, 75616 and 75617 have not come round yet.
- **Test:** `cf-247-s1668-validator-v12-followup-review-item-contract` (4 tests).

### COORD addendum, 6 Dec 2026 10:50 AEDT (s1668 record; engine design v0.1)
- s1668 (S2-Dev-C, Pilot #1999, migration 20261213109500): write validator v12. A follow-up or correction with no review item takes the item from the receipt it cites. Register totals are now 1427 specs, 6181 tests and 6046 local.
- S2-Build engine design v0.1 (`docs/platform/2026-12-06-D61-D62-ENGINE-DESIGN.md`) recorded for D61 "Engine once, configuration everywhere else" and D62 "Self-sufficient, resilient, self-improving". COORD's rulings are in relay COORD-20261206-226:
  - generalise `university_runs`;
  - 7-day default cadence and 3 open runs per country, both as settings;
  - retire `mdg-daily-cycle` automatically once two universities have run end to end.
- The design does not yet cover D63 "Self-piloting engine" (6 Dec, 10:40): the gap register, AI plan stage, approval job, sandbox pilot and adoption. BUILD adds it as stage E3b. E1 starts now.
- s1678 is live: head 20261213108500, ondemand-crawl v1.6.0.

- **s1679 engine E1 (D61; COORD-220, -222, -226; live on deploy):** Pilot #2001 (branch `s2-build-e1-wip`, head `71c70a1`), migration `20261213110000` (md5 9b53b987). Workflows are data: `pipeline.workflow_templates`, `pipeline.workflow_stages`, `pipeline.module_registry` (fees, intakes) and `pipeline.recovery_rules` (rows in E2); `university_runs` generalised (template, scope, stage_seq, next_at, lease, attempts, sandbox, stage_state); `university_fetch_plans.crawl_id`. Stage kinds in `security.workflow_stage_v1`: plan, fetch (direct read first; day's Firecrawl credit cap `fetch.daily_firecrawl_credits_max`), read (one controller cycle on the run's build), admit, validate, publish, report. Rollup targets `workflow-dispatch` (every 2 minutes, `workflow.dispatch_tick_seconds_max`) and `workflow-start` (hourly; cadence 7 days, 3 open runs per country), catalogued; no cron job. `security.workflow_attach_v1` attaches an open run. `mdg-daily-cycle` retires in the E2 change.
- **Rehearsal (rolled back) 47587146271 on Monash run ded2c7b7:** 9 of 9. Plan gate passed 391 of 429 (dispatcher firing 3.1 s); fetch started 10 captures of 21 planned rows and waits; read started a cycle on `fields-v1@8a2ea87ea80b` (fees, intakes); admit admitting; the starter opened 2 runs (3 open in AU, the limit). md5: stage 4eb79d2c, advance 741e5753, dispatch 66de614c, start 8eb46be5, attach dcc9eda2.
- **Spec:** `cf-247-s1679-engine-e1-workflows-contract` (4 tests; fixture `tests/fixtures/s1679/`).

### S2-Dev-C record, 6 Dec 2026 11:30 AEDT, database clock (s1669; validator lane)

- **Release (ready to merge, ruling C35; COORD-20261206-227, live on deploy):** Pilot #2000 (head `951e6e15`), migration `20261213110500` (md5 c781739a). Rehearsal 47586414519 passed against live head 20261213109500 and was rolled back. Rolled-back integration test 47586203931 passed (`supabase/tests/s1669_validator_scholarship_classes.sql`, md5 399c51b8). Branch `s2/devc-s1669-validator-v13-scholarships`.
- **Why (S4-SCH, SCH-20261206-006 and -007):**
  - Held value writes were graded on publishability.
  - Row-named hold reconciliations that write nothing could not reach not_a_row_write.
  - Scholarship consumers were never read back (readback_unavailable).
  - The holds table was not a registered target.
- **What changes (write validator v13):**
  - (a) `held_value_only`: an open publication hold and an unpublished award mean value and evidence are proven, not publishability.
  - (b) `not_a_row_write` for writes_row false with before equal to after.
  - (c) Stable-key read-back through `public.website_v3_scholarship` and `api.zoho_scholarship_lookup_v1` (read only). Published shows on both; unpublished shows on neither.
  - (d) `pipeline.scholarship_publication_holds` registered (key scholarship_id, no consumer).
  - No state or constraint changes. The validator md5 changes, so the standing jobs pause until the post-deploy qualification passes.
- **s1668 since deploy:** qualification 27 passed 44 of 44 (md5 328cd1c9). The 36 AER follow-ups are re-judged as their recheck comes round. Refresh lists went to FI, AER and S4-DESC (DEVC-060 to 062). The E2 reconciler rule spec went to BUILD (DEVC-063).
- **Test:** `cf-247-s1669-validator-v13-scholarship-classes-contract` (7 tests).

### COORD addendum, 6 Dec 2026 11:35 AEDT (E1 engine; validator v13; design v0.2)
- s1679 (S2-Build, Pilot #2001, migration 20261213110000): engine E1 for D61 "Engine once, configuration everywhere else". It adds workflow templates and stages (`university.standard`: plan, fetch, read, admit, validate, publish, report), the module registry (fees, intakes), the recovery_rules table, generalised `university_runs`, and the `workflow-dispatch` and `workflow-start` rollup targets (no new cron job). Rolled-back rehearsal on Monash ded2c7b7 passed 9 of 9.
- s1669 (S2-Dev-C, Pilot #2000, migration 20261213110500): write validator v13. Adds held value-only writes, row-named reconciliation classed as not_a_row_write, stable-key scholarship read-back, and the publication holds table as a target.
- Engine design v0.2 adds D63 "Self-piloting engine" as E3b.
- Register totals: 1429 specs, 6192 tests, 6057 local.
- Merge order: #2001, then #2000. After deploy, COORD attaches Monash with `security.workflow_attach_v1`.
- Next release ranges: Build s1680 to s1689; Dev-C s1690 to s1699.

### S2-Dev-C record, 6 Dec 2026 12:00 AEDT, database clock (s1690; validator lane)

- **Release (ready to merge, ruling C35; fixes s1669):** Pilot #2002 (head `b37db54e`), migration `20261213111500` (md5 9c4c9939). Rehearsal 47589540134 passed against live head 20261213110500 and was rolled back. Rolled-back integration test 47589538223 passed (`supabase/tests/s1690_holds_target_unkeyed.sql`, md5 ee851e89). Branch `s2/devc-s1690-holds-target-unkeyed`.
- **Why:** s1669 registered `pipeline.scholarship_publication_holds` as a keyed target, and keyed targets are read only for removals (s1632). S4-SCH's hold corrections 99645 and 99646 came out `key_target_not_removal`.
- **What changes:** the target is read by its primary key `scholarship_id` (key_columns null). Only that row changes; no function changes. The validator md5 changes, so re-qualify after deploy.
- **s1669 since deploy:** qualification 29 passed 44 of 44 (md5 66738ead). Read-back:
  - 99624 to 99639: not_a_row_write.
  - 99642 and 99643: valid, shown on Website and Zoho.
  - 99644 and 99647: recovered, held_value_only, withheld on both.
- **Test:** `cf-247-s1690-holds-target-unkeyed-contract` (2 tests).

### COORD addendum, 6 Dec 2026 11:58 AEDT (s1690; E1 running; D64)
- s1690 (S2-Dev-C, Pilot #2002, migration 20261213111500): the scholarship publication holds target is read by primary key, not key columns. The fix is to a slip in s1669. Totals are now 1430/6194/6059.
- s1679 and s1669 are live (head 20261213110500). Monash run ded2c7b7 runs on the `university.standard` workflow and is at stage 2 (fetching).
- D64 "Dot writes directly" (Platform Admin, 6 Dec 2026 11:52) applies until Monday 8 Dec 09:00 AEDT. The ChatGPT dot S3-PILOTS runs lanes FI, FIB, ENG and AER through the Supabase connector under D40 "Pilots write directly" and D57, as the S4 ChatGPT chats do. Every write carries a pilot_write_v1 receipt and is checked by the validator. It may not delete, change the schema or settings, activate modules, or use Platform Admin functions.
- C87 (UWA intakes): a UWA 2027 handbook entry titled "<course> [<code>] : Handbook 2027" anchors the year.
  - "Beginning of year" maps to Semester 1 and "mid-year" to Semester 2 of the registered 2027 calendar f0a300cf. No day is inferred; the date comes from the calendar.
  - "Throughout the year", and a mid-year intake for part-time study only, stay held.
  - Delivered as a UWA intakes mapping version and switched on by COORD (D61).

- **s1680 engine E2 (D62; COORD-226, -229; DEVC-063; live on deploy):** Pilot #2003 (branch `s2-build-e2-wip`, head `3dca902`), migration `20261213112000` (md5 92bd3cbd). One reconciler (rollup target `reconciler`, every 5 minutes, `reconciler.tick_seconds_max`) applies `pipeline.recovery_rules`: `validator_consumer_stale_refresh` (DEVC-063; settings `reconciler.consumer_refresh_max_per_tick` 50, `reconciler.consumer_refresh_min_age_minutes` 30), `rollup_target_overdue` (new `rollup_targets.max_age`), `workflow_run_overdue`, `workflow_stage_too_old`, `release_record_mismatch` (`pipeline.release_records`, `security.release_verify_v1`, seeded for s1679); every action in `pipeline.recovery_actions`. `mdg-daily-cycle` is switched off and marked retiring once `workflow.retire_daily_cycle_after_universities` (2) universities have run end to end.
- **Rehearsal (rolled back) 47590615367, 47590683915:** 8 of 8. First firing requested 43 course refreshes in 175 ms, the second none again; s1679's record matches live; a wrong record raises the flag; retirement by condition. md5: reconciler d410b6e7, verify 8ba0b074, retire 90a0dfd8.
- **Spec:** `cf-247-s1680-engine-e2-reconciler-contract` (3 tests; fixture `tests/fixtures/s1680/`).

### COORD addendum, 6 Dec 2026 12:25 AEDT (s1680 E2; S2 parked; Firecrawl cap)
- s1680 (S2-Build, Pilot #2003, migration 20261213112000): engine E2 for D62 "Self-sufficient, resilient, self-improving". It adds:
  - one reconciler as a rollup target, running every 5 minutes, with recovery_rules and the recovery_actions log;
  - five rules: consumer stale refresh (DEVC-063), rollup target overdue, workflow run overdue, workflow stage too old, and release record mismatch;
  - `pipeline.release_records` and `security.release_verify_v1`;
  - mdg-daily-cycle retiring by condition once 2 universities finish a workflow run.
  Rolled-back rehearsals passed 8 of 8. Totals are now 1431/6197/6062.
- Monash ded2c7b7 ran on the engine workflow:
  - plan: 391 of 429;
  - fetch: 20 of 21 rows by direct read, 1 refused with HTTP 403;
  - read: cycle 8dffbc3d;
  - now admitting.
- `fetch.daily_firecrawl_credits_max` changed from 1000 to 2000 credits. That is US$5.00 a day at the worst marginal top-up price (US$5 for 2,000 credits; firecrawl.dev pricing, read 6 Dec), within the Gate Upgrades charter's US$5.00 daily cap. The Platform Admin can raise it once the plan price is confirmed (Standard plan: 5,050 credits).
- The S2 lanes are parked (Platform Admin, 12:19). See the master plan status log.

### S3-BUILD, 6 December 2026, s1681 release record

Pilot #2004, commit `0d69d150`, adds migration `20261213113000`. The live head at rehearsal was `20261213112000`. The rolled-back rehearsal passed (run 47598679963, file MD5 prefix `436b73d8`). COORD records this before Pilot merges. After deployment the reconciler verifies s1680 against its recorded migration and three function definitions. It also verifies the migration-only s1681 record.

The failed university run was `962b8292` for provider `f02d9d9b`. The plan included 70 of 92 linked courses (76.09%, threshold 90%). All 22 unplanned links fell outside the configured URL pattern. Another 12 active courses lacked a bound link and were outside the denominator. The mapping owner has the evidence via COORD (BUILD-20261206-1331).

### S3-BUILD, 6 December 2026, s1682 rule candidates

Pilot #2005 (`5a6fb21d`, migration `20261213114000`) extends the hourly lessons-hold detector. A qualifying cohort records one candidate per original hold with its source receipt, action, reason, evidence, before and after. Reviewers can trace each proposed method to its evidenced follow-ups. The configurable threshold `rules.promote_after` defaults to three distinct resolved holds per method. Repeated observations and unchanged follow-ups do not count towards promotion. Recorded for deployment after s1681 and the C35 admin merge.

The release migration passed rolled-back rehearsal 47599155014 (MD5 prefix `402397b3`). Run 47599160526 passed the rolled-back behavioural cases. The job uses its existing schedule. Batch approval, drift canaries and recipe reuse are still open.

### COORD addendum, 6 Dec 2026 13:50 AEDT (s1681, s1682; S3 channel; date correction)
- s1681 (S3-Build, Pilot #2004, migration 20261213113000): adds the E2 (s1680) release record, so the deploy verifier checks it.
- s1682 (S3-Build, Pilot #2005, migration 20261213114000): E3 rule candidates. A proposal needs distinct resolved holds, not repeated receipts; live detector md5 8b0afd3b. Both releases were rehearsed and rolled back. No new spec, so the register totals stay at 1431/6197/6062.
- The S3 channel started at 13:30, after the S2 chats closed cleanly at 12:28:
  - S3-BUILD and S3-DEVC run in Codex cloud (environment SS-Codex, read-only Supabase access);
  - S3-PILOTS runs as a ChatGPT dot (lanes FI, FIB, ENG, AER).
  Prompts are in SS-Pilot project doc `claude/s3-ready-prompts-2026-12-06.md`.
- C88 (6 Dec 13:36): Codex lanes keep read-only database access. They send relays as files on Pilot branch s2-overnight-2026-12-05 under `docs/dev/2026-12-05-overnight/relays/`, and COORD posts them to the mailbox.
- Date correction to the addenda of #1654 and #1655: in 2026, Monday is 7 December. D64 "Dot writes directly" ends Monday 7 Dec 2026 at 05:00 AEDT, as the Platform Admin confirmed to the dot at 13:31; this replaces "Mon 8 Dec 09:00". The S2 reset is Monday 7 Dec 05:00 AEDT.

6 December 2026, S3-BUILD. Pilot #2006, s1683. The release verifier checks each recorded migration and the latest applied owner of each function. Superseded hashes remain in the audit history. Rollback rehearsal 47601401026 passed on 762a9171. The behavioural cases passed in 47599637660. The s1682 and s1683 guards passed with s1682 on main. COORD owns the admin-first merge.

6 December 2026, S3-BUILD. Pilot #2007, s1684. The Platform Admin can review evidenced lessons in batches under rules.review_batch_max. Each approved decision uses a mapping activation through D56, an existing E2 recovery rule or a governed setting change with a reason. Rehearsal 47601369313 passed on df3b38d1. Rolled-back cases in 47600495143 and three local guards cover the decision boundary. COORD owns the admin-first merge.

6 December 2026, S3-BUILD. Pilot #2008, s1685. The weekly sandbox template checks reviewed golden pages against fresh, fenced reader output. Drift holds the affected university and module at the catalogue write fence and opens a flag. A passing reread releases its hold. The plan stage tries accepted first-party site recipes on stored, checksummed text and saves compatible patterns in a draft. No institution-specific fixtures or mappings accompany this release. Rollback rehearsal 47602448898 passed (1e3a18da), behavioural cases 47602471238 passed and 31 local guards passed. COORD owns the admin-first merge after s1684.

6 December 2026, S3-BUILD. Pilot #2009, s1686. The hourly rollup registers evidenced gaps for E3b. The deterministic URL-pattern candidate accepts a plan-gate failure only when every missing linked course falls outside the pattern. It reads the current mapping and owned bound links, then tests the entire observed delta. The approval, draft qualification and D56 adoption workflow is still in BUILD. Migration rehearsal 47602919388 passed (7f9f40a1) and behavioural cases in 47603001250 passed. Thirty-three local guards passed. COORD owns the admin-first merge after s1685.

### COORD addendum, 6 Dec 2026 15:10 AEDT (s1683 to s1686; 30 of 53; D65)
- Recorded from S3-Build:
  - s1683 (#2006): the verifier checks the current release owner of each function.
  - s1684 (#2007): evidenced lesson rules go to the Platform Admin for approval in batches.
  - s1685 (#2008): weekly golden reads, and accepted site recipes are tried first.
  - s1686 (#2009): a gap register for engine pilot gaps, with bound url_pattern candidates derived from links (D63).
  Register totals are now 1436/6207/6072. Merge order: #2006, #2007, #2008, #2009.
- s1682 is live (head 20261213114000).
- At 15:01, COORD switched on 13 modules from the S3 lanes' qualifications, through the D56 service path:
  - VU Sydney and Brisbane intakes, UNSW intakes, Griffith fees and intakes, Sunshine Coast fees, UQ College fees, Charles Darwin intakes, RMIT fees, UWA intakes, Federation intakes, Divinity fees, New England intakes and Torrens intakes.
  - The function refused every module that had not passed.
  - Universities on automated admission: 30 of 53 (43 modules).
- D65 "Use the Firecrawl allotment before it refreshes" (Platform Admin, 6 Dec 14:28): 16,335 Standard-plan credits refresh on 8 Dec 2026.
  - fetch.daily_firecrawl_credits_max 2000 → 8000; workflow.max_open_runs_per_country 3 → 8; ops_cost.fc_usd_per_credit 0 → 0.00099.
  - The S3 lanes capture sources for their own universities through the existing routes (14:32: no release needed).
- New S3 lanes MAP1, MAP2, MAP3 and LINK started 14:15, under the D64 extension.

### COORD addendum, 6 Dec 2026 17:05 AEDT (D65, D66; design version 1.1)
- `docs/platform/2026-12-06-globaled-engine-d61-d62.md` is now at version 1.1, with a new section 8:
  - what is built and live (E1 to E3b), with 31 of 53 universities on automated admission;
  - decisions D64, D65 and D66;
  - the D66 "Monitor-driven refresh" design;
  - the lessons of 6 Dec.
- D66 "Monitor-driven refresh" (Platform Admin, 6 Dec 16:52): adapters list their sources; Firecrawl Monitor watches them; a change alert drives the engine. firecrawl.monitor_weekly_credits 160 → 2000. One engine piece for S3-BUILD, after band_compare.
- Federation registration federation_2027_commencing now points at the current 2027 PDF and is active (fee-schedule reader configuration, 16:45).
- Fee schedule source audit given to LINK (COORD-254).

6 Dec 2026, S3-BUILD, s1687, Pilot #2010. D63 adds a capped, pinned plan through the private gateway, a deterministic zero-cost URL-pattern plan, signed Platform Admin review and a stored-evidence sandbox. Adoption checks D56. Exact rollback 47611935136 passed at bb2b5ece with migration MD5 prefix 76d31126. Behavioural rollback 47611940372 passed (de8b7144). After the s553 guard identified a registry read in the first candidate, the gateway took exclusive ownership of the runtime prompt and the registry retained one versioned audit copy. The revised s553, s1687, UI and SOP checks passed (19 tests). Platform Admin SOP 2.84 and the UI map record the review step. Verify the callback, private model gateway and dedicated planning bridge on deployment.

6 December 2026, S3-BUILD. Pilot #2011, s1688. English qualification now compares each admitted course/test receipt with a fresh read on the reviewed mapping and build. The service calls svc_module_compare_submit_v1 with module english, then uni_adapter_mapping_qualify_v2 with baseline english on the completed job. D56 verifies the current cohort and thresholds before activation. Unproved or mixed-test passages remain held. The exact rollback 47615969134 (4fe6f007) and behavioural rollback 47615975817 (0f3b77ed) passed at e65086dc. Twenty-five local guards passed. COORD records and merges s1687 before s1688. Entry and scholarships follow the D66 sequencing in COORD-252.

### COORD addendum, 6 Dec 2026 18:05 AEDT (s1687, s1688; D65 crawls)
- Recorded from S3-Build:
  - s1687 (#2010): capped engine pilot plans, sandbox reads and the D56 gate for engine pilots (D63 governance);
  - s1688 (#2011): English band qualification against admitted course and test rows (E4 band_compare).
  Register totals are now 1437/6209/6074. Merge order: #2010, then #2011.
- D65: COORD's on-demand window 2457fa51 is closed.
  - Done: Sydney crawl, 711 pages and credits; UTS, 450; Curtin, 212.
  - Failed on bad start configuration (sent to FI, COORD-256): Adelaide (a regex url with an unfilled {year}) and UQ (url "https://").
  - Firecrawl used since 14:28: 2,115 credits.
- Headline 31 of 53 (46 modules). Gains this hour: 2027 fees +10, dated intakes +34, from the engine.

6 December 2026, S3-BUILD. D66, s1689, Pilot #2012. The adapter source watchlist reconciles remote subscriptions against the weekly Firecrawl credit allowance. Each signed, archived change starts the applicable scoped university workflow. Fee apply checks the preview hash. Intake requalification uses the registered calendar. A directory change starts a fresh map and plan. A changed course page uses D57 on its own bound evidence. English, entry and scholarship module pages hold at admission until their governed writers exist. Platform Admin SOP 2.85 covers silent watches. Exact rehearsal 47622851019 passed at b3306a6e (56b47aa0). Behavioural rollback 47622856905 passed (b3dc1d18), and 37 local guards passed. The two preceding releases are live and verified. COORD records this release before authorising Pilot automerge. After deployment read back the webhook, fee reader, source counts, active watches and budget.

### COORD addendum, 6 Dec 2026 19:10 AEDT (s1689; D67 to D70)
- **s1689 (Pilot #2012): D66 monitor-driven refresh.** Adapter sources, monitor watch planning, change-alert routes to the engine, with a webhook check and dead-man. Recorded from S3-Build. Register totals 1439/6218/6083.
- **Decisions (Platform Admin, 18:45 and 18:54):**
  - D67: the engine finds and validates missing websites with no person. Hard signals: the register id on the site, a second register, the course map. Only exhausted searches become exceptions.
  - D68: GlobalED brain (roadblock classes and playbooks, learning, an hourly digest; exceptions only).
  - D69: S3 lanes and D64 direct writes run to Sat 12 Dec 23:00 AEDT.
  - D70: Autonomy screens built by a new S3-UI lane.
  - Engine design v1.3 (§8.5, §8.6); plan and prompts in `docs/platform/2026-12-06-s3-week-plan-to-12-dec.md`.
- **Release numbers:**
  - BUILD: s1710 to s1719 (s1700 is the Admin UI scaffold spec). D67 is s1710; E4 remainder (matrix_compare, scholarship compare) is s1711, next.
  - DEVC: s1691 to s1699 (D68).
  - UI: s1720 to s1729.
- **Live 19:00:** 31 of 53 universities on automated admission (46 modules; RMIT intakes v9 switched on). Live head 20261213120000.

6 December 2026, S3-DEVC. s1691, D68 first release (Pilot commit `73f4b919`, migration `20261213125000`). The class catalogue seeds eleven roadblock classes. The first active playbook observes E2 dispatcher stalls through their existing E3b gap, records attempts in the E2 recovery ledger, and reports proven progress or an exhausted playbook. The rollup publishes an hourly digest and five signed Platform Admin read RPCs. Migration rehearsal [47626303211](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47626303211) passed rolled back (977d6c4d), and integration test [47626303266](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47626303266) passed rolled back (ee2e6ee3). Seven local contract and migration guards passed. This record precedes Pilot deployment.

6 December 2026, S3-DEVC. s1692, D68 learning (Pilot candidate `114727cb`, migration `20261213127000`). Each completed Sydney week produces cost-adjusted playbook recommendations from settled attempts. Sampled actions reorder within their observed positions, and existing versions remain pinned pending governed adoption. The Admin Learning read links exact D68 reason codes to the existing E3 repeat-and-evidence cohorts. COORD-272 added the fee-schedule-source and qualification-dispatch roadblock classes. The standalone migration rehearsal [47627546098](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47627546098) passed rolled back (5613d49e), the integration [47627617147](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47627617147) passed rolled back (8fee5d1f), and both local guards passed. This record precedes Pilot deployment.

6 December 2026, S3-BUILD. Pilot #2013, s1711, D69 and COORD-274. Entry and scholarship mappings qualify through D56 against fresh fenced reads of independently admitted matrix rows and reviewed award receipts. The comparisons preserve course headings, credential columns, award components, editions and publication holds. Fee schedule registration uses the nonce-authorised fee reader in register_source mode with the complete configured schedule and a retained evidence path. It checks matching provider and SHA-256, compares same-year international tuition, applies C77 to sub-year courses, and requires at least 95% agreement before recording a source, qualification and audit event. A retry reuses the existing decision. The release writes no course fees or module activations. Migration 20261213127500 at aa4aae13 follows deployed s1692. Exact rollback 47630599996 (e88974ae) and behavioural rollback 47630617980 (8b8a3f5f) cover the C77 conversion, wrong amount, duplicate code, first registration and retry. All 70 targeted tests passed, including the s1691 and s1692 guards. Under C90, BUILD merges this record before authorising Pilot automerge. After deploy, read back the s1711 verifier and fee-schedule-etl, then hand the qualification paths to the domain lanes. D67 s1710 follows.

6 December 2026, S3-DEVC. s1693, governed D68 adoption (Pilot candidate `b60a2a74`, migration `20261213129000`). The existing signed E3 batch decision can approve the latest recommendation for the active playbook with matching roadblock evidence and a reason. Approval creates a new version and preserves every existing version and pinned open roadblock. The E3 audit stores the reviewed candidate, actor, reason, previous version, new version and ranking period. Standalone rehearsal [47628745697](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47628745697) passed rolled back (729554bb), integration [47628745831](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47628745831) passed rolled back (1ba692bb), and 11 local guards passed. This record precedes Pilot deployment.

6 December 2026, BUILD. COORD-279, Pilot #2018. A fresh public page_text_v1 submission in rollback 47631487654 preserved all 16 Divinity sample items and the exact provider, mapping version and SHA-256. The original job a9ca9390-55ac-47a9-b21b-495ef7d241bf already held that evidence. The response lists by-provider mapping keys. Single explicit mappings are recorded in reader_job_manifests. The regression introduces no schema or worker change. C90 admin first.

6 December 2026, S3-DEVC. s1694, governed D68 action routes (migration `20261213132000`). The playbook catalog links action and toolset to the existing service signature and gate. Stored-read proof requires a matching course binding, current first-party artifact, SHA-256 and a successful reader result. It returns receipt metadata. C77 registration uses the service from s1711. Plain HTTP needs a plain-only route, D67 search needs the governed discovery service, and requalification needs the engine dispatch stage. The existing stall action remains live. At `c3692c67`, migration rehearsal [47632604603](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47632604603) passed rolled back (`c1be4a13`). Integration [47632604959](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47632604959) passed rolled back (`ff559c40`), and both local guards passed. This record precedes Pilot deployment.

6 December 2026, S3-DEVC. s1695, D68 playbook catalog (migration `20261213133000`). Seeds 12 versioned draft playbooks and 25 steps for the remaining roadblock classes. The C77 sequence records preview, basis-aware agreement of at least 0.95, registration and application. Challenge paths use stored receipts or separately approved official sources. The D56 handoff follows an exact module qualification. Draft steps stay inactive until their detector, dispatcher and evidence gates are ready. This version precedes BUILD D67 at 20261213133500. At `ab272566`, [migration rehearsal 47633887825](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47633887825) passed rolled back (`3855ec58`). [Integration 47633887808](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47633887808) passed rolled back (`759582d4`), and both local guards passed. This record precedes Pilot deployment.

6 December 2026, S3-DEVC. s1696, D68 on-demand crawl detector (migration `20261213135750`). Completed crawl receipts open scoped E3b gaps for exact challenges, recorded redirects or missing pages, and on-demand spend refusals. Each roadblock keeps its crawl receipt and soft detector flag. Its evidence excludes raw URLs and cookies. The existing brain schedule shares one bounded intake limit. D63 automatic planning skips these D68-only gap identities. The new playbook versions wait for their action gates. The C90 order places this migration after the s1698 and s1699 qualification work and BUILD s1714. Pilot #2022 head `250282ec` carries the `// Guards:` header. [Exact dry run 47640447916](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47640447916) passed rolled back (`c3875584`). [Integration 47640461539](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47640461539) passed rolled back (`d73bd19b`). This amended Admin record precedes Pilot deployment.

6 December 2026, S3-BUILD. Pilot #2021, s1712 (COORD-285). The workflow validates the persisted C23 decision of its own ended cycle. A missing or negative decision holds. All seven eligible held runs become due on deployment. The existing dispatcher raises a hard flag and opens one D68 stall roadblock per stage error held over the configured ten minutes. Exact rehearsal 47635472615 (2b654c67) and behavioural rehearsal 47635479544 (334b7fae) passed in rollback, including a failed decision, normal dispatch and idempotent roadblocks. Twenty targeted tests passed. C35 record before the Pilot merge, under C90. No additional cron or paid calls.

6 December 2026, S3-DEVC. COORD-285 and COORD-286 P0, s1698 (Pilot candidate `cd9dfa98`, migration `20261213135000`). The university requalify stage queues the latest eligible AU draft per provider and module, runs an owned reader sample, pins the exact mapping version and hash, and sends a passing qualification to D56. A changed draft, changed active base, missing reviewed evidence or refused D56 gate produces a typed outcome. The existing reader queue retains its slot controls. A missed 15-minute target is recorded so a late valid result can still be evaluated. The Divinity rollback proves all 16 items for the COORD-279 manifest, and the normal workflow dispatch and hold. [Migration rehearsal 47636579043](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47636579043) passed rolled back (`bc446eba`). [Behavioural integration 47636579114](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47636579114) passed rolled back (`d7371400`). Three local guards passed. This Admin record precedes Pilot deployment.

6 December 2026, S3-DEVC. COORD-282 and COORD-283, s1699 (Pilot candidate `07176eb5`, migration `20261213135250`). The hourly AU Streams snapshot groups active course denominators by registered provider type and reads international reporting-year fees, exact intake dates and admitted entries, links, English and descriptions. Signed Platform Admin reads expose Streams and Onboarding. Stream B can hand its exact D57 event IDs to `small_provider_validate_receipts` using `stage_state.d57_receipts` after admission. The stage verifies the latest validator outcome and the canonical active course's provider before publish. The daily executive status generator reads the latest Sydney brain digest. This candidate also recovers the live s1698 manifest hold by requiring the exact queued mapping, reviewed evidence hash and owned host before it restores a missing slot. It records the original hold and re-queues only that class of failed submission. The actual Sydney English case passed through the normal workflow dispatcher in rollback. Charles Sturt English reaches D56 on its existing completed reader job after the compared-copy variable was disambiguated. Fees and intakes tickets held for proven reader reuse get one fresh job label, with their original job IDs retained and no retry for a newer draft. [Migration rehearsal 47638889971](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47638889971) passed rolled back (`8ef7bcac`). [Integration 47638892687](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47638892687) passed rolled back (`643a5dec`). Three local guards and the digest formatter smoke test passed. This Admin record precedes Pilot deployment.

6 December 2026, S3-DEVC. s1697, D68 and COORD-291 (Pilot candidate `56c96278`, migration `20261213138000`). Bounded detection covers exact D63 plan gaps, overdue module drafts and E3 hold cohorts. The existing brain tick now records observations against matching D63 adoption and D60/D56 qualification receipts, with each step, outcome, elapsed time and cost in the existing recovery ledger. Pending paid routes remain held by their existing proof and spend gates. The signed Platform Admin overview adds AU Streams, run states, spend and engine activity. Three signed controls record exception decisions, publish versioned step switches through E3, and save the caller’s push or email preference. [Exact SQL dry run 47641342408](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47641342408) passed rolled back (`db907802`). [Signed integration 47641599669](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/47641599669) passed rolled back (`898c47a6`). Four local guards passed. This record precedes Pilot deployment.

6 December 2026, S3-BUILD. Pilot #2025, s1714, from the COORD-285 stage-error detector. UQ College's standard run stopped on five HTTP addresses at fetch. The engine records each invalid-address refusal on the plan, retains the original address and continues to the next item. Unrelated errors keep their normal handling. Rollback on run 7698d644 recorded five typed refusals, preserved its four stored pages and advanced the workflow. Exact rehearsal 47638658183 (d295c4c9) and behavioural rehearsal 47638681167 (e8a54dc9) passed. The combined local run passed 26 tests. C35 record before the Pilot merge under C90. No new cron or vendor spend.

6 December 2026, S3-UI. s1720, amended D70, Pilot #2023 at d63fffb5. The rebased `studysearch-admin` scaffold now has Home and signed Platform Admin reads for Roadblocks, Playbooks, Exceptions, Learning and Digest. Exceptions are grouped by opening day. Onboarding shows “Not available yet” pending its read. The Worker build and 51 UI checks passed, including Home and Exceptions at phone width. Cloudflare setup, authenticated Worker read-back, expanded Overview figures, governed controls and the catalogue carry-over remain open. Pilot #2015 is the superseded current-Admin proposal.

6 December 2026, S3-BUILD, s1713 (Pilot #2030, COORD-282/286). The provider.small workflow ranks active Australian non-university providers, classifies retained policy pages, and processes fees, dated intakes, English and native entry through registered admission, D57 validation and provider/field publication batches. The pinned, fenced fallback has a one-use claim, cost ceiling and independently checked quotes. Startup requires both deployed runtime acknowledgements. Unpublished courses receive typed holds. Entry publication requires a registered matrix target and missing hosts await D67. The exact rollback 47644775605 passed at 504c5f43 (ef07c0bf). Behavioural rollback 47644644073 passed (e4892de4), and 20 local guards passed. Existing rollup capacity is used. No new cron job.

6 December 2026, S3-BUILD, s1713 release addendum for Pilot #2030. Rollback 47645579266 (ce1ae9b7) verified a served fee through admission, D57, an acknowledged publisher revision and both v3 consumers. With unchanged snapshot hashes, the workflow requests a revision only after all receipts in the field pass their canonical checks and both consumers already show the values. It then runs the D57 validator again. Pilot f1550bda passed the exact SQL rehearsal 47645674971 (bb546de3). The earlier unpublished-course hold remains covered.

6 December 2026, S3-BUILD, s1715, Pilot #2031 (COORD-294). The monitor webhook retries a delivery when the database does not return a durable receipt for every in-scope event. A bounded, read-only inventory compares the remote registration with the expected URLs, callback, event types, active state and UTC schedule. At the first investigation, 20 acknowledged monitors covered 51 URLs. The latest of 55 historical receipts was 29 November at 16:21:29 UTC. The first weekly cycle following registration is due Monday 7 December at 03:17 AEDT. Fourteen local guards passed. Exact forced rollback 47647772845 (1a9a70b6) and inventory cases 47647779216 (e360c76f) passed after s1713 deployed. The existing dispatcher handles the inventory. No new cron or crawl was added. C90 requires this admin record to merge before Pilot automerge.

6 December 2026, S3-BUILD, s1710, Pilot #2032 (D67, COORD-262). The engine validates a missing provider website from retained register, institutional and course evidence. Hard conflicts trigger further checks. The soft route requires two independent sources and the configured acceptance score. Budget or service refusals remain operational holds. Cases that exhaust both English search forms and register checks are grouped into a daily exception digest. The resolver proposes a course-directory source and saves a mapping draft under the existing activation gate. Weekly precision uses fresh downstream course evidence. The logged service bounds weight revisions to one point inside the configured baseline. Exact rollback 47649094862 (e83e93c0) and scenario rollback 47649097023 (c3485175) passed after s1715 deployed. Eleven local guards passed and worker type check 47648660704 passed. Verify accepted hosts, evidence, spend and crawl roots in production after C90.

6 December 2026, BUILD, s1717, Pilot #2033. Two successful one-credit Firecrawl maps stalled in provider policy classification with SQLSTATE 57014. The engine retains each returned URL list before classification, checks ownership once per distinct host and retries the original stored result through the catalogued site-map-store-retry rollup. It also upgrades registered HTTP website addresses to HTTPS crawl transport under the existing ownership rule. The 5,000-URL behavioural rollback 47651863200 passed (7eee9968), including refusal of an alternative URL list, off-site exclusion and settlement idempotence. Exact rollback 47651856556 passed (8b18858e). The earlier two map bodies were not retained locally. Six of eight map reservations had settled at the read-back. The deployment and first production recovery remain to be verified.

7 December 2026, S3-DEVC, s1730 (D74 D-1, COORD-304, COORD-306, COORD-307 and COORD-20261207-309). The existing rollup dispatcher starts bounded intake batches from seven days of retained reader results. Melbourne, Western Sydney and La Trobe lead the nineteen-provider priority order. An intake requires an active official course link, distinct CRICOS identity, the exact stored page hash and an international date quoted for the reporting year. The native fence fills blank course-year fields and each admitted row carries a row_verified D57 receipt. The checker stops the provider field over the approved 2% invalid share. Qualification uses the first-write baseline for small admitted cohorts and the configured sample agreement. The target is live on deploy and reuses the existing cron. Pilot head da7e9903 passed sixteen local source guards and exact rolled-back migration and behavioural integration 47653266705 (test MD5 1e72146c), including three Canberra intake receipts and the receipt-driven field stop. The production tick and consumer visibility remain to be checked after deployment. The C90 record precedes Pilot rollout and live read-back. Fees and English follow in D-2.

7 December 2026, S3-DEVC, s1731 (D74 D-2, COORD-307, COORD-20261207-309 and -311). The existing dispatcher reads retained official course pages and admits blank 2027 international fee and IELTS rows through their native writers, independent of the provider module baseline. Fees need the printed year, annual unit and AUD amount inside the national range for its study level. The starting bands are observed national 2027 annual fee ranges per study level across AU universities and university colleges, recorded as individual pipeline settings. IELTS needs the printed overall score and a minimum for every component, alongside the native same-evidence course binding. Every admission retains the original quote and SHA-256. The next batch for the same university and field waits for D57. The signed Admin overview now includes the per-university and field funnel with stored, read, proved, admitted, already filled, held by reason and D57-valid counts. The new target is live on deploy and shares the existing cron. Pilot head 8e0a4c06 passed the exact rolled-back integration 47655667569 (30d17790) and four D-1/D-2 source guards. The rehearsal admitted Sunshine Coast Bachelor of Arts at A$30,500 annual and exercised Canberra IELTS 7 in each band after a temporary exact native binding. D57 recorded outcomes for both receipts in rollback. The UniSQ query view remains held until its URL is the exact active official link. C90 deploy follows the D-1 live head. Check the first field counts and D57 outcomes before marking D-2 complete.

7 December 2026 AEDT, BUILD s1718, Pilot #2036, migration 20261213144600. The eight mapping_incomplete actions build university drafts from retained or directly fetched official pages. Onboarding and a daily rollup use the same provider-scoped completeness read. The native D74 row verifier owns admissions and D56 owns activation. Nine signed page fixtures covered ECU, La Trobe and Melbourne. The exact rollback passed in 47656418872 and the behavioural rollback passed in 47656425650. Twelve local guards passed. Production counts follow deployment. C90 records this release before the Pilot merge.

7 December 2026, S3-DEVC, s1732 (D74 D-3, COORD-20261207-309). Two consecutive refusals at the same stage and reason for the same workflow scope park the run and open its typed D68 gap. The gap keeps both step and run receipts with the reason, relevant draft, job and held evidence. The requalify starter skips matching parked inputs while the roadblock is open. Changed relevant module inputs and solved roadblocks can return through the existing qualification gates. The existing dispatcher takes the change live on deploy. Pilot d49e268e passed rolled-back integration 47656941517 (test MD5 1736416f), showing one refusal does not park, another scope does not count, the matching second refusal parks, and a repeated read-back reuses the gap. Six D74 source guards passed. C90 deploy follows s1731 and the lower-numbered s1718 migration. Read back the first production park and brain transition.

7 December 2026, BUILD, D73 (s1716), Pilot #2038. COORD-317 carries Platform Admin approval for a sample and then coverage across Australian universities. The first field reader works on 2027 international fees with a printed unit, dated intakes and English requirements. It prioritises the eleven named universities, then the fees-off cohort. Each course uses retained official evidence and signed page text. Each field needs independent sample agreement before wider coverage. D74 owns row admission. At release preparation the dedicated pin had no individual qualification and D73 had spent US$0. C35 requires this record before Pilot deployment.

7 December 2026, BUILD. B-3a s1719, Pilot #2039. Four calendar_missing steps look up the owned calendar, read its retained bytes, extract edition-specific teaching starts and verify the native Rule B decision. The receipt must match provider, year, approved proposal, source URL and hash. Gaps wait for native approval. Daily discovery and a five-minute mapping and calendar work target share the existing rollup dispatchers. Rehearsal 47658544250 rolled back the migration, and behavioural rehearsal 47658826709 recorded the source lookup and refused conflicting dates and scope. Two local guards passed. Production decisions and costs require a live read-back after deployment.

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

7 December 2026, BUILD s1740, Pilot #2045. D73 reserves the 19 named universities within the 200-page sample. A missing reference keeps its provider's position open. Per-field expansion requires completed independent measurement. The Platform Admin qualification binds the exact model, deployed prompt version and verified digest. The corrected release issues no approval on the Admin's behalf. C90 allocation is recorded in admin #1702.

7 December 2026, BUILD s1741, Pilot #2046. The page_moved playbook enables map, course_code_filter and course_relink on deploy. La Trobe and Western Sydney share the first wave. A retained, mapped, owned international course URL must prove the target edition and a unique course CRICOS. Existing maps and signed reader requests are reused. The native official-link writer publishes and validates a D57 receipt. DEVC s1737 owns the subsequent D74 row reconsideration. Unproved and domestic pages stay held.

7 December 2026, S3-DEVC, s1744 (COORD-20261207-323 and COORD-20261206-293). The assigned s1744 release carries the refusal routing rehearsed in Admin #1698 under a provisional number. Exact refusing cases become one pinned provider and module owner item, with the reviewed C88 delivery path. An unchanged refusal fingerprint prevents another reader call for the same or a later version. Pilot c61195f8 passed the exact assigned rollback 47667721110, test MD5 4eb13ca5, and two source contracts. C90 Pilot deployment follows the existing s1742 and s1743 candidates.

7 December 2026, S3-DEVC, s1745 (COORD-20261207-323 and D72). The assigned s1745 release carries the native fee and intake auto-switch rehearsed in Admin #1699. It now checks for a passing qualification of the live validator before taking its 15-minute slot. The narrower English, Entry and Scholarships first-cycle producer hold remains visible, with the existing manual D56 service preserved. Pilot 129ca53e passed assigned rollback 47667815266, test MD5 2a1d46b2, and two source contracts. The existing s1743 post-deploy qualification is a dependency for D72's first production slot.

7 December 2026, S3-DEVC, s1746 (D74 international view, COORD-20261207-322). An exact official course URL with a domestic studentType query remains held as DOMESTIC_VIEW_SELECTED in the fee, intake and English proof routes, even when a signed reader marks the document international. A fragment or a similar substring does not establish a domestic selection. Three Murdoch intake observations had the conflicting reader flag and had made zero admissions at preflight. Pilot 54579472 passed exact rollback 47667973131, test MD5 c80edc62, using the retained Murdoch evidence and a matching reader flag. One source contract passed. This is an upstream field proof change and does not alter the validator fingerprint.

7 December 2026, BUILD s1750, Pilot #2045. COORD-322 supersedes COORD-320 and the provisional BUILD s1740 record. D73 reserves the full 19-provider sample, binds the Platform Admin decision to the single deployed gateway model and prompt version, and records its source-verified digest. The shadow registry is audit-only. A signed individual qualification and independent field measurement remain required. Numbered rehearsal 47668523154 passed (19b09fef).

7 December 2026, BUILD s1751, Pilot #2046. COORD-322 supersedes COORD-320 and the provisional BUILD s1741 record. The page_moved playbook enables all three registered steps at deploy. The exact stored URL, signed course CRICOS, target edition and international status precede the native writer and D57. The D74 consumer owns row rechecks. Earlier behavioural rollback passed (6c979ee9). Numbered rehearsal 47668532026 passed (2b451c4a).

### s1747 — D74 downstream intents from native official-link receipts (COORD-321, Charter 10.3)

The native `course_link_update` action now queues Descriptions, Academic entry, Intakes and Scholarships from the same transaction as an active official link receipt. It requires the `pilot_write_v1` contract, exact course and current link URL, and the stored artifact whose SHA, source URL and identifier match the active link and receipt. One set of four intents is retained for each link and SHA. The same private trigger retains the existing D74 field-admission behaviour and recovers previous active D74 admissions. The existing planner consumes the intents. Canonical fields, validator fingerprint, validator switches and the dispatcher schedule are unchanged.

Read-back before release: 224 native official-link receipts in seven days, with zero matching downstream intents since D-8 at the 02:46 AEDT check. Rolled-back CI 47669565345 (test MD5 `2896c88b`) used QUT receipt 110850 to prove four atomic, deduplicated SHA-bound intents, three refusals for malformed proof, and recovery from Canberra intake receipt 112047. Both source guards passed on `6a955832`. Rollout checks the private trigger, historical active D74 intents and the first new native link receipt after deployment.

7 December 2026, S2-Dev-C, s1739 release (D74 D-10, COORD-20261207-327). S2-Dev-C took over the lane from S3-DEVC and continued the staged branch `s3-devc-s1739`, brought up to date with main. Pilot #2048 (head `10efcd32`), migration `20261213148500` (md5 ad8f16c6). Fresh rehearsal 47688310984 passed against live head 20261213148002 and was rolled back. Rolled-back integration test 47688313341 passed. The writer register, the shared provider fee lock and the legacy-writer retirement are as recorded for s1739 above. Read back after deploy in the S2-Dev-C relay.

7 December 2026, S2-Dev-C, s1742 release (DEVC refresh cohort, COORD-20261207-327). Continued staged branch `s3-devc-s1742`, brought up to date with main. Pilot #2049 (head `ec17e3ae`), migration `20261213150000` (md5 58ac3029). The validator recheck selector also takes stale consumer outcomes once an E2 request_refresh action exists for the course and its refresh revision is acknowledged after the last validation; resumed rechecks go first within the consumer read-back budget. Validator md5, outcomes and switches unchanged. Fresh rehearsal 47689655342 passed against live head 20261213148500. Rolled-back integration test 47689657681 passed.
7 December 2026, S2-Dev-B (taking over S3-UI, COORD-20261207-327). s1721, Pilot #2029 at 86c4e7a7, rebased onto main 909a7350 with no conflicts. Home reads signed Australian course coverage by provider type (`admin_brain_streams_v1`) beside the engine overview. Onboarding is built: due, held and finished workflow runs by template, provider onboarding stages and register-source inductions by country (`admin_brain_onboarding_v1`). Both reads are live, require a signed Platform Admin (rank 6), are executable by signed-in users only and not by anon. Live data at 06:04 AEDT: the latest coverage snapshot is 07 Dec 05:00 (8 hourly snapshots, 8 provider types, reporting year 2027); 4 active workflow templates; 1,607 open provider onboardings. UI map regenerated (`ui-map --check` passes) and mirrored; the s1720 Autonomy spec grows from 4 to 6 browser tests (register regenerated on the merged source with the Dev-C s1739 to s1747 records; only that row and the totals change); Platform Admin SOP 2.87 mirrored. No migration. C90: this record merges before Pilot #2029.

7 December 2026, S2-Build, s1752 release (COORD-20261207-324, -327; ENG-20261207-110). Pilot #2050 (branch `s2-build-s1752-wip`, head `07e62a8`), migration `20261213150600` (renumbered above s1742 and s1743 at merge; content unchanged) (md5 94c8a542), live on deploy. Why the seven auto-built drafts read zero rows (live census): fees, no fee pattern in the drafts and no printed 2027 international fee on the stored pages (ECU domestic "Commonwealth supported" fees, Melbourne a 2026 indicative fee, Bond, Notre Dame and Avondale none; JCU 1 no_match, 1 not international); intakes, no pattern or no match, except Canberra (26 dated rows, 22 already filled, 4 without an exact official link); English, the pages print IELTS but fields_v1 missed common wording and cut one-score-per-line tables (ENG-110). Fix: `security.ielts_named_block_v1` (the complete named IELTS block of the retained page; a cut or partly labelled block is `IELTS_BLOCK_INCOMPLETE`; no default), `security.d74_english_proofs_v1` prefers it (gates unchanged, s1746 anchor kept), `security.mapping_build_census_v1` and `security.mapping_build_module_census_v1` (pages, international view, CRICOS, pattern hits, reader statuses, D74 reasons), and `security.mapping_build_qualify_v1` attaches the census and re-checks a stored answer without one. Rehearsal (rolled back) 47690728728, 5 of 5: ENG-110 Adelaide 115658B complete (6.5, four 6s); ECU English 18 `REPORTING_YEAR_PAGE_UNPROVED` (no year in the URL) and 1 binding missing; Canberra English 6 already filled, 1 binding missing; no new admitted row. md5: block 14d72961, english 2d8a0847, qualify d33e5581, census 94c0cc06, module census a609d31f. Spec `cf-247-s1752-draft-row-census-ielts-block-contract` (3 tests).

7 December 2026, S2-Dev-C, s1743 release (C74 provider matrix receipts, COORD-20261207-327). Continued staged branch `s3-devc-s1743`, brought up to date with main. Pilot #2051 (head `8f6f45fa`), migration `20261213150500` (md5 5709a1ac). catalogue.provider_entry_matrix is a validator target; native provider.small C74 receipts are validated against an active entry-matrix source of the same provider and the native run proof. The validator fingerprint changes, so the post-deploy qualification is run straight after the deploy. Fresh rehearsal 47691377911 passed against live head 20261213150000. Rolled-back integration test 47691380264 passed.

7 December 2026, S2-Dev-B (for S3-UI). s1728 and the staged Autonomy screens s1722 to s1727, Pilot #2052 at e0b6f6d6 (gap closure plan v1.0 U-1, COORD-20261207-310; G6; s930). New signed read `public.admin_brain_roadblock_classes_v1()` (migration `20261213160000`): every roadblock class from the four brain tables, never cut by a limit, with its live queued, solved and exception gap counts and every playbook step. A step's executor counts as existing only when its route in `brain_action_routes` is registered (service or observation) and its target function still exists; no route, a pending gate, no target or a missing target reads "Not built". Signed Platform Admin only (rank 6); signed-in users may execute it, anon may not; read only. Roadblocks reads it before the playbooks fallback, which stays cut at `brain.admin_page_size`. Also released: governed exception decisions and digest preferences (s1722), eligible playbook step switches (s1723), daily Digest totals (s1724), roadblock elapsed time and provider scope (s1725), Playbooks and weekly review refreshed together (s1726), the signed exception decision receipt (s1727). Rehearsal 47691263075 (rolled back, signed as a Platform Admin): 19 of 19 classes and 61 of 61 steps; counts 74 queued, 19 solved, 172 exception, equal to `brain_gap_progress`; executors 46 registered and 15 not built (pending gate); no switched-on step lacks an executor; an unsigned call is refused (42501). CI green with the dry run. Test register: the new s1728 spec (5 tests) and the s1720 Autonomy spec (6 to 16 browser tests); totals +1 spec, +15 tests. UI map, SOP and UI catalogue updated. C90: this record merges before Pilot #2052.

7 December 2026, S2-Build, s1753 release (COORD-20261207-324 AUT, -327 item 4). Pilot #2054 (branch `s2-build-s1753-wip`, head `db783a5`), migration `20261213153000` (md5 e2c78ffa), edge `ondemand-crawl` v1.9.0 (index.ts md5 8babae75), live on deploy. `security.first_party_sitemap_v1(provider, host, reason, via)` reads a university's own sitemap by plain HTTP (Tier 1, $0): own hosts only, one read per `fetch.remap_days`, a $0 on-demand window and a `university_site_maps` row (`requested_via first_party_sitemap`, no spend reservation). The edge action `sitemap` reads robots.txt (its `Sitemap:` lines, otherwise `/sitemap.xml`), follows an index only on the provider's hosts within `sitemap.child_max` (50) and `sitemap.url_max` (50,000), stores each file with its sha256 and records it in `pipeline.site_map_sources` (exact address) before the existing store fills the plan; no Firecrawl; a challenge is recorded, never bypassed. Rehearsal (rolled back) 47693091329, 4 of 4; md5 fn ec9564dc, svc d41f9ec9. Spec `cf-247-s1753-first-party-sitemap-contract` (2 tests). B-2 (FIB-111): La Trobe and WSU gaps are enqueued (10 each, 3198 to 3217) but end in exception: La Trobe 6 domestic views, 3 retained URLs not in a map, 1 with no printed course CRICOS; WSU 10 retained URLs not in a map; both sites print only the provider CRICOS, so binding waits for the Platform Admin's title-binding decision (COORD-322 item 3).

7 December 2026, S2-Dev-C, s1749 (production readiness gate 2, phase 1). A read-only inventory script, `scripts/live-only-inventory.mjs` in Pilot, compares a live snapshot with every migration folder and the baseline. Report: `docs/platform/2026-12-07-live-only-inventory.md`. 5,017 live objects and 2,726 applied migrations checked. 0 applied migrations without text in the repository. 2 live functions with no create statement in any file (`security.fee_admitted_recheck_v2`, `security.ondemand_page_capture_v2`). 2 migration files never applied (s1556; s1673, superseded by s1677). Tracker gate 2 updated. Spec `cf-247-s1749-live-only-inventory-contract` (2 tests). No database change.

7 December 2026, S2-Dev-C, s1744 release (refusal routing, COORD-20261207-327). Continued staged branch `s3-devc-s1744`, brought up to date with main; it supersedes the provisional s3-devc-s1740 branch with the same content. Pilot #2055 (head `ddeb59ee`), migration `20261213151000` (md5 29967552). Exact requalification refusals become one owner item per provider and module through the D68 dispatcher. An unchanged refusal fingerprint stops a repeat reader call. Fresh rehearsal 47692693240 passed against live head 20261213150500. Rolled-back integration test 47692695111 passed.

7 December 2026, S2-Dev-B (for S3-UI). s1729, Pilot #2056 at 3085f211 (gap closure plan v1.0 U-2, COORD-20261207-310; s930). New signed read `public.admin_university_funnel_v1()` (migration `20261213160500`) lists every priority university in `pipeline.d74_intake_priority` in rank order, then every other university with a D74 result or a refused run; nothing is cut by a limit. For each university it gives:
- the D74 rows by field from `security.d74_funnel_v1` for the reporting year (Melbourne year plus `d74.intake_reporting_year_ahead`; no typed year): pages stored and read, rows verified, admitted, already filled, D57 checks passed, and holds by reason;
- `has_results`, so "No D74 results yet" is never shown as zero;
- live runs by state;
- refused runs, live and sandbox, by run template, stage and recorded reason, with the last time. Sandbox runs are counted because requalification (`university.requalify`) runs as sandbox, and its refusals are the admission gate's main blocker (G1).

Only a signed Platform Admin (rank 6) can call it. Signed-in users may execute it, anon may not, and it is read only. University funnel reads it, with a search box.

Rehearsal 47694791118 (rolled back, signed as a Platform Admin):
- reporting year 2027;
- 53 universities, including all 19 priority ones in rank order (Melbourne, Western Sydney, La Trobe first), 9 of them with D74 results;
- D74 rows 97 and admitted 6, both equal to `d74_funnel_v1`;
- refused runs 246, equal to `university_runs` (11 live, 235 sandbox; MODULE_DID_NOT_QUALIFY 163, READER_SUBMISSION_REFUSED 37, PINNED_READER_EVIDENCE_INCOMPLETE 16, NO_COURSE_PAGE_PATTERN 14);
- an unsigned call is refused (42501).

Test register: the new s1729 spec (5 tests) and the s1720 Autonomy spec (16 to 17 browser tests); totals +1 spec and +6 tests. UI map, SOP 2.95 and UI catalogue updated. C90: this record merges before Pilot #2056. U-3: old-Admin #2015 (Autonomy in `src/`) is superseded by #2023 (s1720 in the new Admin) and stays open, pending a decision to close it.

7 December 2026, S2-Build, s1754 release (COORD-20261207-330, -329). Pilot #2057 (branch `s2-build-s1754-wip`, merge `592f247`), migration `20261213164000` (renumbered above s1729 at merge; md5 ace983c3), live on deploy. D74's official-link test recognises the declared international view of the same page: held evidence addresses compared with active official links showed UniSQ 54 of 54 and CQU 28 of 30 differing only by the international-view query their mappings declare (`studentType=international`, `?audience=INTERNATIONAL`); ACU 44 of 45 only by an undeclared `?type=International` (held); SCU 42 by a `/2027/` path segment and Griffith 27 by a numeric short address (different addresses, B-2 relinking). `security.d74_same_course_page_v1` compares canonical addresses (scheme, www, trailing slash, fragment, case and query order set aside; the provider's declared international-view query removed from the evidence address; path identical); `security.d74_course_pages_v1` uses it for `bound` (one exact replacement, pre-checked 073a3b4d). Rehearsal (rolled back) 47695454963, 4 of 4: UniSQ fees 52 ROW_VERIFIED (were binding holds); CQU intakes 103 move to RULE_B_APPROVED_CALENDAR_REQUIRED. md5 same 9a7bc053, pages 341fe5fe. Spec `cf-247-s1754-d74-same-course-page-contract` (2 tests). s1753 merged as migration `20261213160100` (renumbered above s1728; head `dd4b90c`).

7 December 2026, S2-Dev-C, s1744 correction before merge. The live head moved to 20261213160100 (S2-Build s1728 and s1753), so the s1744 migration is renumbered to `20261213161000` (md5 2ab0f362). It now states a purpose for each of its four new tables (s42 housekeeping). Pilot #2055 (head `9c75edec`). Fresh rehearsal 47695636495 passed against live head 20261213160100; rolled-back integration test 47695633580 passed. Version slots agreed with S2-Build: S2-Dev-C 161000 to 163000, S2-Build 1640xx and above.

7 December 2026, S2-Dev-C, s1745 release (D72 scheduled switch-on, COORD-20261207-327). Continued staged branch `s3-devc-s1745`, brought up to date with main, renumbered to `20261213161500` (md5 8c03fab3) with a purpose for each new table; it supersedes provisional s1741. Pilot #2058 (head `05bd8196`). The dispatcher runs the D72 switch-on on a durable 15-minute clock only while the live validator is qualified. Scoped activation records; first-cycle rollback above five per cent invalid. Fresh rehearsal 47697532403 passed against live head 20261213161000. Rolled-back integration test 47697534716 passed.

7 December 2026, S2-Build, s1755 release (COORD-20261207-330 item 2, -324). Pilot #2059 (branch `s2-build-s1755`, merge `7899a38`), migration `20261213164100` (md5 18ce8b25), live on deploy (read back: derive 3788e33a, intake proofs ccd302ca). WSU intakes held 100% TARGET_YEAR_UNPROVED: the WSU reads ran with no intake pattern (build 2039 mined NO_PROVEN_BLOCK; draft v5 has no intakes), so the reader returned the page title as a named session with no date. The pages print a summary block, "Next Start Date" then "01 March 2027" and "19 July 2027" on the following lines (166 of 168 bound courses; 71 with no 2027 intake). `security.mapping_build_derive_v1` (mine_patterns) now mines a start-date label followed by one or more printed dates of the edition, on its line or the next lines, proven on at least `mapping.pattern_min_hits` distinct courses, and writes one label-anchored dated pattern per position (at most the new setting `mapping.intake_block_max_dates`, 4); it fills only a mapping with no intake patterns. `security.d74_intake_proofs_v1` DATE_NOT_IN_QUOTE also accepts the short month form ("22 Feb, 2027": day, month and year printed): UQ held 480 rows on it, all for courses that already have their 2027 intake. Both changes are exact insertions, pre-checked (67fbecaa, ec5a3f78). VU (binding), Deakin (named trimesters, Rule B calendar) and Adelaide (binding) hold for other reasons. Rehearsal (rolled back) 47698600238, 4 of 4: WSU build mines 2 dated patterns from 8 courses; UQ FIELD_ALREADY_FILLED 480, DATE_NOT_IN_QUOTE 0; md5 derive 3788e33a, intake proofs ccd302ca. Spec `cf-247-s1755-intake-start-block-contract` (3 tests). s1754 merged as migration `20261213164000` (renumbered above s1729; Pilot merge `592f247`); read back live: md5 same 9a7bc053, pages 341fe5fe; UniSQ fees 52 ROW_VERIFIED, CQU intakes 103 at RULE_B_APPROVED_CALENDAR_REQUIRED. AUT first-party sitemap: www.aut.ac.nz/sitemap.xml answered HTTP 403 (robots.txt names none); recorded, not bypassed, HELD:AUT_SITEMAP_REFUSED.

7 December 2026, S2-Dev-C, s1745 correction before merge. Main moved to 20261213164000 (S2-Build) while #2058 waited, so the s1745 migration is renumbered to `20261213165000` (md5 8c03fab3 unchanged). Pilot #2058 (head `0e6a2dcc`). Fresh rehearsal 47699830918 passed against live head 20261213164000; rolled-back integration test 47699826282 passed. Proposed version slots: S2-Dev-C 165000 to 169999, S2-Build 170000 and above, one labelled release at a time.

7 December 2026, S2-Dev-C, s1746 release (D74 international view, COORD-20261207-327). Continued staged branch `s3-devc-s1746`, brought up to date with main, renumbered to `20261213165500` (md5 630e3ac8) in the slot agreed with S2-Build (S2-Dev-C 165000 to 169999, S2-Build 170000 and up, one labelled release at a time). Pilot #2060 (head `6328ce2c`). An exact official URL selecting the domestic view is held DOMESTIC_VIEW_SELECTED in the fee, intake and English proofs. Fresh rehearsal 47701169274 passed against live head 20261213165000. Rolled-back integration test 47701172609 passed.

7 December 2026, S2-Dev-C, s1761 release (engine defect 1, COORD-20261207-335). Pilot #2061 (head `9def7b76`), migration `20261213165700` (md5 da1f4e01). A requalification uses an admitted baseline only when the admitted rows sit on at least mapping.qualify_sample_pages of the draft's qualifying stored pages (security.d74_baseline_v2); otherwise sample_only. The requalify stage passes the draft version, and the requalification fingerprint includes the baseline rule, so drafts refused under the old rule (WSU v6: 0 fee and 9 intake pages shared with 247 qualifying pages) are judged once more. Nothing is switched on. Fresh rehearsal 47704159055 passed against live head 20261213165500. Rolled-back integration test 47704160924 passed.

7 December 2026, S2-Build, s1762 release (engine defect 5; COORD-20261207-336, -340). Pilot #2062 (branch `s2-build-s1762`), migration `20261213170000` (md5 77ef8576), live on deploy. The stage 5 discovery crawls stored 5,100+ pages against the provider (metadata kind `ondemand_crawl_page`), never against a fetch plan: planned addresses the crawls stored stayed planned (ACAP 21 of 21, Excelsia 30 of 30, JCU 10 of 10; 2,731 course plans platform-wide); the builder's fetch step skips a plan whose address already has stored evidence, its sample took only state stored while the fetch stage writes fetched (773 course plans), and no crawl page had a page_text_v1 read. `security.fetch_plan_attach_crawl_v1(provider)` (new): a planned row takes the stored crawl page of its own address (trailing slash set aside, own host, sha256), state fetched; it binds no course. `security.mapping_build_fetch_v1` attaches first and asks $0 page_text_v1 reads for stored course pages (new setting `mapping.build_text_reads_max`, 300); `security.mapping_build_pages_v1` samples fetched plans too; `security.workflow_stage_v1` (fetch) attaches before it captures. Exact insertions, pre-checked (b1026637, bb67fafa, a0992daa). Rehearsal (rolled back) 47708938148, 3 of 3: attach ACAP 25, Excelsia 31, again 0, mismatched 0; md5 attach 694ab54f, fetch 84550992, pages 82664067, stage a112f6d8. Spec `cf-247-s1762-crawl-pages-reach-plans-contract` (3 tests). C92 (COORD-334) noted: per-university reader and mapping changes are mapping drafts, not code.

7 December 2026, S2-Dev-C, s1763 release (engine defect 5, COORD-20261207-339 and -341; Platform Admin 6 Dec 23:55, row-level admission). Pilot #2063 (head `e0af1e43`), migration `20261213170100` (md5 43a450e8). In a sample_only qualification, each module (fees, intakes) now passes on its own rows from the sampled stored pages: at least mapping.qualify_min_ok_rows proven rows (new G2 setting, default 5) and no proven row that contradicts an admitted value of the same course and year (security.mapping_sample_row_rule_v1). Before this, 90% of the sample had to prove out, and fees never passed. Rows that are not proven stay held one by one in D74. The page-count floor stays. The activation service (D56/D72) reads the same row figures, and the requalification fingerprint includes the rule. Nothing is switched on. Fresh rehearsal 47710267520 passed against live head 20261213170000. Rolled-back integration test 47710269743 passed: WSU v7 intakes pass (20 proven of 43, 0 contradictions); WSU fees do not (no fee on its course pages); Bond v5 intakes pass (31 proven, 0 contradictions); a contradicting row refuses; fee rows prove out.

7 December 2026, S2-Dev-C, s1764 release (P0, COORD-20261207-342, Platform Admin 07 Dec 09:32: previous-year fees still marked current). Pilot #2064 (head `43dfc7d1`), migration `20261213180000` (md5 ec7f181f). An earlier-year fee is superseded, and an earlier-year intake made inactive, when the course holds an active row of the reporting year (fees: same type and audience). The row is kept as history and never deleted. The reporting year is security.d74_reporting_year_v1(): the Melbourne year plus d74.intake_reporting_year_ahead. Triggers apply the rule whenever a reporting-year row becomes active, and the migration applies it once: 161 fees, 0 intakes. Where no reporting-year row exists (5,171 fees, 10 intakes), the row stays and is labelled: the Admin fee summary and course detail say "<year> fee, <reporting year> not yet published", and Website v3 and Zoho v3 items carry tuition.year_status, year_label and reporting_year, plus intakes[].year_status. Website v2 and Zoho v2 are unchanged (G3). They already carry the year; the extra flag is HELD:G3 for the Platform Admin (fields relayed in S2DEVC-20261207-026). Fresh rehearsal 47712397822 passed against live head 20261213170100. Rolled-back integration test 47712399951 passed.

7 December 2026, S2-Dev-C, s1765 release (engine defect 8, COORD-20261207-348). Pilot #2065 (head `ed768a46`), migration `20261213180200` (md5 07b26243). A workflow run whose stage is held (a time limit, budget, stage error or any other hold) and is still open after the park step now closes itself as failed. The stage and reason stay on the run's report (closed_held), and the run opens one typed stall gap per university, template, stage and reason, with a flag and a brain progress row (security.workflow_close_held_v1, called from security.workflow_advance_v1). A run that is already closed is left as it is. Before this, a first hold left the run open with no next step, and that open run blocked every new run of the university: 45 runs at 23 universities from 03:20 to 10:27 on 7 Dec. Fresh rehearsal 47719412724 passed against live head 20261213180000. Rolled-back integration test 47719251678 passed.

7 December 2026, S2-Build, s1771 release (engine defect 9; COORD-20261207-349). Pilot #2066 (branch `s2-build-s1771`), migration `20261213190000` (md5 a8e5b8d7), live on deploy. Of the 48 university runs started at 10:27, 16 failed at the plan stage with PLAN_COVERAGE_BELOW (ANU 0 of 367, UWA 0 of 295, Wollongong 0 of 247, SCU 3 of 120, Macquarie 95 of 251, UNSW 325 of 499 and others): the gate counts a bound course page as planned only when a course fetch plan exists, and plans came only from old site maps. `security.university_run_plan_links_v1(provider)` (new) plans each active official course link and bound course page of the university's active courses at its exact address (fragment removed), on the provider's own host (a stored copy of that exact address makes the plan stored; an existing plan only takes a missing course), then attaches stored crawl pages (s1762); `security.university_run_plan_gate_v1` runs it before the coverage check (one exact insertion, pre-checked 1da83eb7); the 0.9 gate is unchanged. Rehearsal (rolled back) 47719782512, 3 of 3: ANU 367 of 367 planned, share 1.0, passed; a second pass plans 0; 0 off-host; md5 links 49d116da, gate d41ba9e4. Spec `cf-247-s1771-plan-official-links-contract` (2 tests). s1762 merged as `051eb28` and read back live (attach 694ab54f, fetch 84550992, pages 82664067, stage a112f6d8). Version slot: S2-Build 20261213190000 to 20261213199999 (S2-Dev-C below 190000).

7 December 2026, S2-Dev-B (for S3-UI). s1780, Pilot #2067 at 8ee3bb49 (next-wave plan v1.0 W3-3, U-4, COORD-20261207-313; s930; G2; s121). The new Admin's Control plane › Layer 4 inbox, a placeholder until now (contract C4), is built on a new signed read, `public.admin_layer4_causes_v1()` (migration `20261213190000`).
- **Grouping:** every waiting Layer 4 item is grouped by entity type, field and reason, with numbers in the reason read as N. Counts are full counts; nothing is cut by a limit.
- **Per cause:** waiting, late, due soon and newer counts, the oldest wait and an alert. Late causes come first.
- **Evidence:** the oldest items with their course or provider, the proposed and current value in short form, the page quote, the stored page, when it was captured and its SHA-256.
- **Batch preview:** follows `layer4_batch_decide_v1`: Pipeline Operator only; entry requirement items (A2) and university descriptions one at a time; approve only for course facts; never items claimed by someone else; the oldest items up to `layer4.group_decide_max`.
- **Settings (G2):** new `layer4.age_warn_days` (3 days) and `layer4.cause_samples` (3). It also reads `layer4.target_days` (7) and `layer4.group_decide_max` (50), whose `used_by` now names it.
- **Access:** signed Curator or higher; read only.

The screen decides a whole cause through control `layer4.batch.decide` (`public.layer4_batch_decide_v1`, unchanged): a reason of at least 8 characters and the typed confirmation, one decision per item. It works at phone width (no sideways scroll; 44 px targets).

Rehearsal 47719961459 (rolled back, signed as a Platform Admin):
- 1,529 items in 127 causes, equal to the pending items;
- 1,133 late, equal to the database; 306 due soon; 90 newer; oldest 42 days;
- 41 causes batchable;
- 0.47 s per read and 258 KB (the first rehearsal, 47719761727, measured 659 KB before values went to short form);
- an anon call is refused (42501).

Test register: two new specs, s1780 contract (6) and s1780 new Admin Layer 4 (3 desktop and 1 phone); totals +2 specs and +10 tests, phone-width +1. UI map, SOP 2.96 and UI catalogue updated. C90: this record merges before Pilot #2067.

7 December 2026, S2-Build, s1770 release (engine defect 7; COORD-20261207-345). Pilot #2068 (branch `s2-build-s1770`), migration `20261213200000` (md5 18be8641), live on deploy. `security.mapping_qualify_pages_v2(Melbourne, v12)` returned 2 pages although v12's url_pattern matches 569 crawled pages: v12 declares its international view as `?residency=international` and every crawled page is the default domestic view, so the page set is right to leave them out; nothing planned or fetched the declared view. `security.university_run_plan_links_v1` (s1771) now also plans, for each own-host course plan inside the declaring version's url_pattern, the same address with the declared international-view query added (original case, at the same course; an existing plan is never changed). Every address lookup in it and in `security.fetch_plan_attach_crawl_v1` (s1762) goes through the `lower(source_url)` index (the only other address index leads with source_id: 536 Melbourne lookups took 17 s, now 23 ms). `security.pg_regex_valid_v1` (new) skips a mapping pattern PostgreSQL cannot compile. `mapping_qualify_pages_v2` is unchanged. Rehearsal (rolled back) 47721885029, 3 of 3: Melbourne 304 view plans, all inside v12's pattern; a second pass plans 0; page count 2 until fetched; md5 links cb992dad. Spec `cf-247-s1770-plan-international-view-contract` (2 tests). s1771 merged as `dd0b6dd` and read back live (links 49d116da, gate d41ba9e4). Version slot: S2-Build 20261213200000 to 20261213209999 (S2-Dev-B 190000 to 199999, S2-Dev-C 180000 to 189999).

7 December 2026, S2-Dev-C, s1760 release (Rule B calendar step in D74; COORD-20261207-332 go, -346 order; Standing Charter 4). Pilot #2069 (head `84d0816d`), migration `20261213191100` (md5 615ae474). A D74 intake row for a named period or month is proven against the university's approved, not-withdrawn calendar decisions of the reporting year (security.d74_rule_b_v1). The period (or month) must be printed whole in the quote, exactly one approved start must match, and its date, taken from the calendar's own quote, must equal the row's date. No day is inferred. Otherwise the row is held with a typed reason: RULE_B_APPROVED_CALENDAR_REQUIRED, RULE_B_PERIOD_NOT_IN_QUOTE, RULE_B_NO_MATCHING_START, RULE_B_AMBIGUOUS_START or RULE_B_DATE_CONFLICT. Dated rows keep DATE_NOT_IN_QUOTE. Receipts carry the calendar proof. Held rows at universities with an approved calendar are queued once on the recheck path. A rolled-back preview of the 719 held rows proves 606: Wollongong 314, QUT 209, Sydney 36, Griffith 32, Deakin 15. Deakin 129 and Bond 31 stay held RULE_B_PERIOD_NOT_IN_QUOTE (the quote lists "Trimesters 1, 2"). The universities without an approved 2027 calendar stay held: CDU, Flinders, UNSW, UTAS, Monash, Adelaide, CQU, Murdoch, UWA, UTS. Fresh rehearsal 47722563258 passed against live head 20261213191000. Rolled-back integration test 47722565564 passed.

7 December 2026, S2-Dev-B. Correction and read-back for the s1780 entry above: the migration is `20261213191000`, not `20261213190000`. It was renumbered because #2066 (s1771) merged first with `20261213190000`; the SQL is unchanged. Pilot #2067 merged from head 9f953f42 as 7eb6d573; Deploy on merge and Security gates succeeded. Live head `20261213191000`; `public.admin_layer4_causes_v1` function md5 c731655b; anon cannot execute, authenticated can; component register row present. Live read, signed as a Platform Admin: 1,529 waiting items in 127 causes, equal to the database; 1,133 late, equal to the database; 41 causes batchable; 0.47 s and 258 KB.

7 December 2026, S2-Dev-C, s1766 release (D79, COORD-20261207-355; approved consumer API change, Platform Admin 07 Dec 2026 11:19 AEDT). Pilot #2070 (head `5a32a695`), migration `20261213200200` (md5 e5b25000). Website v2 and Zoho v2 now add the previous-year label beside the existing fields: tuition.year_status ("previous_year" or "current"), year_label ("2026 fee, 2027 not yet published") and reporting_year, and intakes[].year_status where the intake has a year. In Zoho v1-style lookups, fee_used and intakes carry the same. The change is additive only: nothing is renamed, retyped or removed, and no value changes. The migration carries the G3 approval line and re-takes the consumer API baseline. The edge functions are unchanged, so tests/uat/consumer-api-baseline.json is unchanged. Developer packs are reissued in admin #1738: Website API v2 issue 8 and Zoho API v2 issue 5. Correction: s1760 (Rule B, Pilot #2069) was released as migration 20261213200100, not 20261213191100 as recorded in #1736. Fresh rehearsal 47741996202 passed against live head 20261213200100. Rolled-back integration test 47741998874 passed.

7 December 2026, S1-Build, s1790 release (S1 currency validator plan section 3, COORD-20261207-374; D82). Pilot #2074 (branch `s1-build-s1790-currency-validator`), migration `20261213210000` (md5 07dcc49e at the time of this record), live on deploy; version slot S1-Build 20261213210000 to 20261213219999 (above S2-Build 200000 to 209999). `security.currency_validate_v1(provider, trigger)` checks every active course open to international students (31,662) or one university against nine codes (LINK_MISSING, LINK_OLD_YEAR, LINK_NOT_INTERNATIONAL, LINK_BROKEN, FEE_PREVIOUS_YEAR, FEE_MISSING, INTAKE_PREVIOUS_YEAR, INTAKE_MISSING, and the university note ENGINE_NOT_UPDATING) from stored evidence only, and opens, updates and closes notes in `pipeline.currency_notes`. `security.currency_dispatch_v1` sends open notes to their engine step: it plans link captures and declared international views for the fetcher, and starts a `university.standard` run on demand (no open run, none in 72 h, country under its limit, at most 5 a run). Relink notes queue for S2-Links, and universities with no module wait for an adapter. `security.currency_tick_v1` runs inside the existing `workflow-dispatch` tick: a full run daily, and a run per university after each admission batch. There is no new cron lane (D82). The change to `workflow_dispatch_tick_v1` is one exact insertion after the run loop, inside its budget, pre-checked against 3760d890. Reads: `public.admin_currency_summary_v1(p_country, p_provider, p_code, p_page)` is contract C16 for the new Admin Maintenance & freshness screen (signed Curator and above), and `public.portal_course_notes_v1(course_ids uuid[])` returns wording only (Portal Viewer and above; Portal s1791 already calls it). Website v2 and Zoho v2 are untouched (G3). There are 10 `currency.*` settings (G2), catalogue row `currency-validator` (G1), and 3 tables with RLS on. Rolled-back rehearsals: 47751795351 ran a full run in 13.4 s (open notes: FEE_MISSING 20,057; INTAKE_MISSING 26,732; LINK_MISSING 8,627; FEE_PREVIOUS_YEAR 4,983; LINK_NOT_INTERNATIONAL 1,882; LINK_OLD_YEAR 893; LINK_BROKEN 97; ENGINE_NOT_UPDATING 12; INTAKE_PREVIOUS_YEAR 7), and 47752210649 ran all three reads signed in as the UAT Pipeline Operator. Spec `cf-247-s1790-currency-validator-contract` (7 tests). Design: `docs/platform/2026-12-07-currency-validator.md`. Acceptance (the AU counts by code and university) is relayed to COORD after deploy. C90: this record merges before Pilot #2074.

7 December 2026, S1-Build for S1-Portal (admin writer, COORD-20261207-376). s1791 Portal counsellor notes: Pilot #2071, merged as `ae00bfe` (no migration); Portal Workers build succeeded. The course row, course details and proposal sheet show a short caution line under the fee, the start dates and the course link from `public.portal_course_notes_v1` (s1790, live 16:08), using the plan section 3 wording. The notes are read only and never go into a search request. Spec `cf-247-s1791-portal-course-notes-contract` (7 tests; guard COORD-20261207-374, plan section 3) is in TEST-REGISTER (regenerated in admin #1741). The read returns course_id, field, code and message, with the years in the message; the Portal formatter uses the message as given, so no Portal change is needed.

7 December 2026, S1-Build, s1792 release (COORD-20261207-376, S1ADMINUI-20261207-001). Pilot #2075 (branch `s1-build-s1792-c16-shape`), migration `20261213210100`, live on deploy. `public.admin_currency_summary_v1` now carries contract C16 exactly as the Maintenance & freshness screen (Pilot #2072) reads it. Every s1790 field is kept. Added without a university: last_run_at, codes[].step, totals.open as a number, totals.by_code. Added with a university: provider.id, total, notes[].year, and evidence.international_url: the address at the declared international view (active mapping page_view), unset when not proven. The arguments and result type are unchanged (pre-check f7c0f011). Rolled-back rehearsal 47754482839, signed in as the UAT Pipeline Operator: totals.open 63,279 across 31,662 courses and 1,681 providers; the drill-in returned a USQ note at its declared view. Spec `cf-247-s1792-currency-c16-contract` (3 tests). s1790 read back live: head 20261213210000, release record md5s equal live; first daily run at 16:08, 26.3 s; AU acceptance relayed to COORD as S1BUILD-20261207-001. C90: this record merges before Pilot #2075.

7 December 2026 19:10 AEDT (database clock), S1-Build, s1795 release (on-demand flow section 6, `docs/platform/2026-12-07-ondemand-flow.md`; COORD-20261207-382, -383, -386). Pilot #2078 (branch `s1-build-s1795-ondemand`), migration `20261213210200`, live on deploy. The release has seven parts:
(1) 6.1 Table `pipeline.ondemand_requests` (RLS on, closed to the app) and catalogue row `ondemand-runs`.
(2) 6.2 `public.admin_ondemand_run_v1(p_scope, p_steps, p_mode)`. Preview (Pipeline Operator and above) records nothing and warns about scope, estimates, settings gone past, the open run it joins and what it never does. Run (Platform Admin only) records the request, opens the on-demand window (via admin_screen), and joins the open run or starts one (university_run_start_v1, trigger on_demand, workflow_attach_v1 university.standard) with the override flag and the chosen steps.
(3) 6.3 The controller advances on-demand runs first. Their fetch takes ondemand.fetch_batch_per_tick (50) pages a tick, and the daily page-capture limit reports them instead of holding them (D51, D52). Step subsets live on the run (stage_state.ondemand.steps), with no new template.
(4) 6.4 `security.ondemand_settle_v1` runs inside workflow-dispatch. When every run has ended it records rows admitted and held (cycle bursts, D74 by reason), notes closed (validator when chosen), container items and minutes, and the window actual spend against the preview, then closes the window.
(5) 6.5 New Admin: a shared Run now (preview, then one Confirm) on University funnel and Maintenance & freshness (per university and per note code), and on-demand runs on Jobs (`public.admin_ondemand_requests_v1`).
(6) Defects. Defect 14: the cadence counts only non-sandbox university.standard runs (the rehearsal started 13 blocked universities). Defect 15: a stage with no recorded progress for workflow.stage_stuck_minutes (new, 360) is held as STAGE_STUCK, closed by s1765 with a stall gap (UTS in mapping since 6 Dec 20:42; also Swinburne, TAFE Queensland and Le Cordon Bleu).
(7) COORD-386. (a) A read refused by a draining burst waits and retries and never closes. (b) Bursts record their universities (`pipeline.mdg_bursts.provider_ids`) and block only overlapping ones. Parallel reads in a country start after the Platform Admin runs `docs/paste/PASTE-20261207-s1795-mdg-bursts-parallel.sql` (drops mdg_bursts_one_draining; md5 e1d46813).
Seven settings (G2). Rehearsals 47776934206 and 47777768850. Spec `cf-247-s1795-ondemand-runs-contract` (9 tests). C90: this record merges before Pilot #2078.

7 December 2026, S2-Dev-C, s1767 release (COORD-20261207-387 items 1, 2 and 4; Decision D80; engine defects 16 and 12). Pilot #2079 (head `b2a99cf8`), migration `20261213220000` (md5 dd0984f4).
(1) D80, calendar.default_intakes. When a course page prints no intake of the reporting year and the active intakes mapping sets calendar.default_intakes, the calendar block gives one dated intake per period of that year (security.d74_calendar_intakes_v1). Each row is proven on the stored calendar evidence, not the course page (security.d74_calendar_default_v1): the evidence belongs to the university, its page text prints the quote, and the quote prints the day and month in the reporting year. Otherwise the row is held with a typed CALENDAR_* reason. The same rows are used by the D74 proof, its job candidates, its receipt (calendar proof) and the sample_only qualification (verdict ok_calendar). No reader build changes.
(2) Defect 16. security.mapping_qualify_pages_v2 replaces {year} in a url_pattern with the reporting year before matching; ANU v8 now selects its stored 2027 program pages.
(3) Defect 12. A page_text_v1 result (trigger on pipeline.reader_job_results) queues the page's latest QUOTE_NOT_ON_PAGE rows on the D74 recheck path, and the migration queues the held rows whose page already has text.
Fresh rehearsal 47780674420 passed against live head 20261213210200. Rolled-back integration test 47780678589 passed: ANU v8 calendar facts, typed holds, {year} pages, D74 calendar rows no longer judged on the course page, and the recheck queue. Not in this release (next): D81 fee_bands and the fee-cents defect.

7 December 2026, S2-Dev-B. s1781, Pilot #2080 (COORD-20261207-360 item 3, COORD-20261207-361 (c); C92; D56). Each university's mapping is visible and editable in the new Admin: Universities & mappings › a university › Configuration.
- **What it shows:** the mapping by version, with `uni_adapter_mapping_check_v1`'s result.
- **What can be edited,** on the latest version only, one section at a time:
  - Calendar: year; periods with start dates and quotes; months named on course pages; evidence id and source; the default intakes switch (D80);
  - Fee bands (D81);
  - Intake and fee patterns;
  - Page view, and any other section, as JSON.
- **Saving:** each save makes a new draft version with a reason, through the existing `security.uni_adapter_mapping_save_v1`. It never qualifies or activates; the person is recorded as `created_by`. A save on an outdated version is refused with "reload".

New signed reads (migration `20261213220100`), PIM Admin or higher, not anon: `public.admin_mapping_config_v1` and `public.admin_mapping_config_save_v1`. Control `mapping.config.save`.

Rehearsal 47781927441 (rolled back, signed, on SAE):
- the read took 13 ms and returned 7 KB (v6 active, checker passes);
- saving `fee_bands` made v7 a draft with the calendar and patterns unchanged, `created_by` the person's email and `source_ref` `admin-ui:fee_bands`;
- a stale save was refused, and anon was refused (42501).

Test register: new s1781 contract spec (5 tests); totals +1 spec and +5 tests. UI map, SOP 2.98 and UI catalogue updated. C90: this record merges before Pilot #2080. The `fee_bands` reader key (D81) is still S2-Dev-C's; until it ships, saved fee bands are configuration only.

7 December 2026 20:03 AEDT (database clock), S1-Build, s1796 release (LINK-20261207-146 item 2). Pilot #2083 (branch `s1-build-s1796-view-rule`), migration `20261213220500`, live on deploy. The currency validator now applies a university's declared page view (click, cookie, local storage, or a query or suffix missing from the address) only to links that match the mapping's url_pattern ({year} read as the reporting year), or to every link when the mapping names no pattern. Handbook links (Macquarie, UNSW, ANU) therefore no longer carry LINK_NOT_INTERNATIONAL. The evidence rules (a stored page read as the local view, or a missing marker) are unchanged. Rehearsal 47785813736 (Macquarie): 107 wrong notes close; 126 stay open on find-a-course pages that need the International choice. After deploy, S1-Build runs the validator for the universities with view-rule notes. Spec `cf-247-s1796-currency-view-rule-contract` (2 tests). Also live since 19:24: s1795 (Pilot #2078). Defect 15 closed the UTS, Swinburne, TAFE Queensland and Le Cordon Bleu runs. The Platform Admin ran PASTE-20261207-s1795-mdg-bursts-parallel.sql at 19:44 (index mdg_bursts_one_draining gone), so universities read in parallel. The s1795 acceptance waits for the studysearch-admin Workers Build (root admin/) and a Platform Admin click. The S1-Build mailbox check-in runs every 20 minutes from this chat (Platform Admin, 19:58). C90: this record merges before Pilot #2083.

7 December 2026, S2-Dev-B. s1782, Pilot #2084 (COORD-20261207-313 U-5 and U-6; next-wave plan W2-5, W3-2, W3-4; s930; G2; G3). The new Admin Home reads `public.admin_served_and_cost_v1(page)` (migration `20261213220200`; signed Platform Admin; read only). It has three cards:
- **Admitted but not served:** current valid write-validator outcomes on catalogue tables and scholarships, with the website state the validator saw (showing, not published, not found, not checked), by university and field. It reads the validator's own record, never the consumer API.
- **Cost per admitted row:**
  - window: the last `cost.window_days` (new setting, 7);
  - Firecrawl credits by university at `ops_cost.fc_usd_per_credit`; AI US$ platform-wide; distinct rows admitted;
  - credits spent where nothing was admitted, and Tier 1 rows;
  - paged by credits, `cost.page_size` (new setting, 50) a page.
- **Accuracy audit:** "Not measured yet" until W3-2's independent sample exists (S2-Build B-8).

Rehearsal 47786058256 (rolled back; every total equals the database):
- 30,109 admitted rows at 47 universities, 29,171 showing; 938 not served (629 Western University, not published; 309 not found);
- 7 days: 50,622 credits (US$50.12) plus US$3.94 AI for 5,017 rows, US$0.0108 a row;
- 16,509 credits went to 1,094 universities and providers that admitted nothing;
- anon refused; 2.1 s per read and 27 KB.

U-5's accuracy half stays held (no source). Test register: two new s1782 specs (5 contract tests and 1 browser test); totals +2 specs and +6 tests. UI map, SOP 2.99 and UI catalogue updated. C90: this record merges before Pilot #2084.

7 December 2026, S2-Build, s1774 release (AER v2 country heading panels; COORD-20261207-399, item 1 of 2). Pilot branch `s2-build-s1774-aer-panels`, migration `20261213230000` (renumbered from s1773, which COORD-388 gives to D78), live on deploy. Charles Sturt prints its international undergraduate entry requirements as one panel per country under "Undergraduate entry requirements", each headed "<Country> Entry Requirements" with one or more requirement lines (India, Nepal and 20 more). The container's html-table-v1 reader proves no table and the AER v1 country-section reader (frozen) needs two printed levels per country, so the page gave no row for India or Nepal. The AER v2 mapping reader (`supabase/functions/coverage-sweep/aer-table-map.ts`, proven-structure source, pre-authorised by the Gate Upgrades charter item 1) gains the shape `heading_panels`: inside each mapped section (heading words and study level) every panel heading ending in the mapping's `panel_heading` names a country or an international qualification through the country index; each printed line under it is one row at the section's study level, quoted exactly as printed; an unknown heading, a section not found and a contact-only line are named drops; the next heading of the same or higher rank ends the section. Rows still pass `entryMatrixParsed` and the admission row rules (Layer 4); nothing is admitted straight. `security.aer_table_mapping_save_v1` accepts the shape only with sections and `panel_heading` (one exact insertion, pre-checked 958cb498). The reader reaches the container on its next build (Cloudflare reader deploy), then the CSU mapping is saved as data and requalified on the CSU fixture (page crawl 7b6d6408). Rehearsal (rolled back) 47785916671, 3 of 3: a heading_panels mapping saves as data (version 1), an incomplete one is refused, save md5 73af3ee8. Spec `cf-247-s1774-aer-heading-panels-contract` (2 tests; the reader run on a CSU-shaped page: India 60, Nepal 65, contact line and unknown heading dropped, the postgraduate section not read); `cf-247-s1590-aer-container-entry-tables-contract` reads the new shape message. The PDF_TABLE entry route (VU, Federation) is the next change on the same reader build.

7 December 2026, S2-Build, s1774 release (AER v2 country heading panels; COORD-20261207-399, item 1 of 2). Pilot branch `s2-build-s1774-aer-panels`, migration `20261213230000` (renumbered from s1773, which COORD-388 gives to D78), live on deploy. Charles Sturt prints its international undergraduate entry requirements as one panel per country under "Undergraduate entry requirements", each headed "<Country> Entry Requirements" with one or more requirement lines (India, Nepal and 20 more). The container's html-table-v1 reader proves no table and the AER v1 country-section reader (frozen) needs two printed levels per country, so the page gave no row for India or Nepal. The AER v2 mapping reader (`supabase/functions/coverage-sweep/aer-table-map.ts`, proven-structure source, pre-authorised by the Gate Upgrades charter item 1) gains the shape `heading_panels`: inside each mapped section (heading words and study level) every panel heading ending in the mapping's `panel_heading` names a country or an international qualification through the country index; each printed line under it is one row at the section's study level, quoted exactly as printed; an unknown heading, a section not found and a contact-only line are named drops; the next heading of the same or higher rank ends the section. Rows still pass `entryMatrixParsed` and the admission row rules (Layer 4); nothing is admitted straight. `security.aer_table_mapping_save_v1` accepts the shape only with sections and `panel_heading` (one exact insertion, pre-checked 958cb498). The reader reaches the container on its next build (Cloudflare reader deploy), then the CSU mapping is saved as data and requalified on the CSU fixture (page crawl 7b6d6408). Rehearsal (rolled back) 47785916671, 3 of 3: a heading_panels mapping saves as data (version 1), an incomplete one is refused, save md5 73af3ee8. Spec `cf-247-s1774-aer-heading-panels-contract` (2 tests; the reader run on a CSU-shaped page: India 60, Nepal 65, contact line and unknown heading dropped, the postgraduate section not read); `cf-247-s1590-aer-container-entry-tables-contract` reads the new shape message. The PDF_TABLE entry route (VU, Federation) is the next change on the same reader build.

7 December 2026, S2-Build, s1774 release (AER v2 country heading panels; COORD-20261207-399, item 1 of 2). Pilot branch `s2-build-s1774-aer-panels`, migration `20261213230000` (renumbered from s1773, which COORD-388 gives to D78), live on deploy. Charles Sturt prints its international undergraduate entry requirements as one panel per country under "Undergraduate entry requirements", each headed "<Country> Entry Requirements" with one or more requirement lines (India, Nepal and 20 more). The container's html-table-v1 reader proves no table and the AER v1 country-section reader (frozen) needs two printed levels per country, so the page gave no row for India or Nepal. The AER v2 mapping reader (`supabase/functions/coverage-sweep/aer-table-map.ts`, proven-structure source, pre-authorised by the Gate Upgrades charter item 1) gains the shape `heading_panels`: inside each mapped section (heading words and study level) every panel heading ending in the mapping's `panel_heading` names a country or an international qualification through the country index; each printed line under it is one row at the section's study level, quoted exactly as printed; an unknown heading, a section not found and a contact-only line are named drops; the next heading of the same or higher rank ends the section. Rows still pass `entryMatrixParsed` and the admission row rules (Layer 4); nothing is admitted straight. `security.aer_table_mapping_save_v1` accepts the shape only with sections and `panel_heading` (one exact insertion, pre-checked 958cb498). The reader reaches the container on its next build (Cloudflare reader deploy), then the CSU mapping is saved as data and requalified on the CSU fixture (page crawl 7b6d6408). Rehearsal (rolled back) 47785916671, 3 of 3: a heading_panels mapping saves as data (version 1), an incomplete one is refused, save md5 73af3ee8. Spec `cf-247-s1774-aer-heading-panels-contract` (2 tests; the reader run on a CSU-shaped page: India 60, Nepal 65, contact line and unknown heading dropped, the postgraduate section not read); `cf-247-s1590-aer-container-entry-tables-contract` reads the new shape message. The PDF_TABLE entry route (VU, Federation) is the next change on the same reader build.

7 December 2026, S2-Dev-B. Correction, read-back and follow-up for s1782.
- **Correction:** s1782's migration is `20261213231000`, not `20261213220200`. It was renumbered after s1774 merged `20261213230000` first; the SQL is unchanged.
- **s1782 merged:** Pilot #2084 merged as 2e3a6628; Deploy on merge succeeded; live head `20261213231000`; `admin_served_and_cost_v1` md5 aed404d9; anon refused.
- **Live read-back, signed:** 30,270 admitted, 29,328 showing, 942 not served (629 not published, 313 not found) at 47 universities. Over 7 days, 50,964 credits (US$50.45) plus US$3.91 AI for 5,018 rows, US$0.0108 a row; 16,554 credits went to 1,095 places that admitted nothing. Accuracy not measured.
- **Defect:** that live read took 5.5 s, close to the 8 s statement time-out.
- **Fix, s1783, Pilot #2088** (migration `20261213232000`): the function is replaced in place. Each id is checked and cast once (`pg_input_is_valid`) in a materialized step, then rows are placed by plain keys, with one join to courses. The signature, access and output are the same.
- **Rehearsal 47792420490:** 2.3 s cold and 1.1 s warm; totals equal the database (30,430 admitted, 942 not served, 50,925 credits).

Test register: new s1783 spec (2 tests); totals +1 spec and +2 tests. C90: this record merges before Pilot #2088.

7 December 2026, S2-Build, s1774 release (AER v2 country heading panels; COORD-20261207-399, item 1 of 2). Pilot branch `s2-build-s1774-aer-panels`, migration `20261213230000` (renumbered from s1773, which COORD-388 gives to D78), live on deploy. Charles Sturt prints its international undergraduate entry requirements as one panel per country under "Undergraduate entry requirements", each headed "<Country> Entry Requirements" with one or more requirement lines (India, Nepal and 20 more). The container's html-table-v1 reader proves no table and the AER v1 country-section reader (frozen) needs two printed levels per country, so the page gave no row for India or Nepal. The AER v2 mapping reader (`supabase/functions/coverage-sweep/aer-table-map.ts`, proven-structure source, pre-authorised by the Gate Upgrades charter item 1) gains the shape `heading_panels`: inside each mapped section (heading words and study level) every panel heading ending in the mapping's `panel_heading` names a country or an international qualification through the country index; each printed line under it is one row at the section's study level, quoted exactly as printed; an unknown heading, a section not found and a contact-only line are named drops; the next heading of the same or higher rank ends the section. Rows still pass `entryMatrixParsed` and the admission row rules (Layer 4); nothing is admitted straight. `security.aer_table_mapping_save_v1` accepts the shape only with sections and `panel_heading` (one exact insertion, pre-checked 958cb498). The reader reaches the container on its next build (Cloudflare reader deploy), then the CSU mapping is saved as data and requalified on the CSU fixture (page crawl 7b6d6408). Rehearsal (rolled back) 47785916671, 3 of 3: a heading_panels mapping saves as data (version 1), an incomplete one is refused, save md5 73af3ee8. Spec `cf-247-s1774-aer-heading-panels-contract` (2 tests; the reader run on a CSU-shaped page: India 60, Nepal 65, contact line and unknown heading dropped, the postgraduate section not read); `cf-247-s1590-aer-container-entry-tables-contract` reads the new shape message. The PDF_TABLE entry route (VU, Federation) is the next change on the same reader build.

7 December 2026, S2-Build, s1774 release (AER v2 country heading panels; COORD-20261207-399, item 1 of 2). Pilot branch `s2-build-s1774-aer-panels`, migration `20261213230000` (renumbered from s1773, which COORD-388 gives to D78), live on deploy. Charles Sturt prints its international undergraduate entry requirements as one panel per country under "Undergraduate entry requirements", each headed "<Country> Entry Requirements" with one or more requirement lines (India, Nepal and 20 more). The container's html-table-v1 reader proves no table and the AER v1 country-section reader (frozen) needs two printed levels per country, so the page gave no row for India or Nepal. The AER v2 mapping reader (`supabase/functions/coverage-sweep/aer-table-map.ts`, proven-structure source, pre-authorised by the Gate Upgrades charter item 1) gains the shape `heading_panels`: inside each mapped section (heading words and study level) every panel heading ending in the mapping's `panel_heading` names a country or an international qualification through the country index; each printed line under it is one row at the section's study level, quoted exactly as printed; an unknown heading, a section not found and a contact-only line are named drops; the next heading of the same or higher rank ends the section. Rows still pass `entryMatrixParsed` and the admission row rules (Layer 4); nothing is admitted straight. `security.aer_table_mapping_save_v1` accepts the shape only with sections and `panel_heading` (one exact insertion, pre-checked 958cb498). The reader reaches the container on its next build (Cloudflare reader deploy), then the CSU mapping is saved as data and requalified on the CSU fixture (page crawl 7b6d6408). Rehearsal (rolled back) 47785916671, 3 of 3: a heading_panels mapping saves as data (version 1), an incomplete one is refused, save md5 73af3ee8. Spec `cf-247-s1774-aer-heading-panels-contract` (2 tests; the reader run on a CSU-shaped page: India 60, Nepal 65, contact line and unknown heading dropped, the postgraduate section not read); `cf-247-s1590-aer-container-entry-tables-contract` reads the new shape message. The PDF_TABLE entry route (VU, Federation) is the next change on the same reader build.

7 December 2026, S2-Build: s1778 live, s1779 and s1784 ready. (1) s1778 (Pilot #2091) merged 21:43 and read back (decide_impl b66f5f99, adapter 96cd461b, 7 rules, module enabled); an earlier reading's kept proposal (reread_missing_country) is held for a person by the adapter. The adapter ran over all 121 pending provider entry-matrix items after stored text was read for 100 sources (page_text_v1 job 1bae6d58, pdf_tables job 3181dbca): 9 decided as Approve except, 403 rows admitted and 359 held (VU 8c93f82c 86/13 with India and Nepal across Bachelor, Diploma, Masters and PhD; UWS College 237/224; UTas 26/1; CDU 23/42; Gateway 13/4; APSI 8/36; UniMelb 7/0; Empyrean 2/35; VU Sydney and Brisbane 1/4); 58 left by the engine's own checks (newer item 26, dropped rows 18, rows changed since the read 9, not the current copy 3, gate-flagged rows 2); 43 every row held; 10 no waiting rows; 1 no run; 371 course_entry_first_read items left for a person. AER v2 mappings saved as configuration: CSU heading_panels v1, VU pdf_rows v2 (every level), Federation pdf_rows v1; reader builds cc5e408 and 9399c52. (2) s1779 (Pilot #2093, no migration; COORD-20261207-411): a cell listing several qualifications each with its own minimum ("X: ... OR, Y: ...", or "or" opening a sentence) is read as one row per qualification (label_by_level, pdf_rows), and with a mapping the reader container hands the job's international qualifications to entryMatrixParsed (country-less IB and GCE rows kept as qualification rows); spec `cf-247-s1779-mapping-qualification-rows-contract` (3 tests). (3) s1784 (Pilot #2092, migration `20261213232500`; COORD-20261207-410, Platform Admin 21:27): attaching an entry source becomes a reader step with configured rules (`pipeline.aer_source_rules`, 6 rules; 10 settings; `security.aer_source_reader_v1` and `_run_v1`, as the system automation account through the same records admin_aer_source writes; outcomes in `pipeline.aer_source_decisions`); rehearsal 47804802288 decided every COORD-410 candidate with a reason (PDFs stored only as text conversions held until the original file is stored; a third-party host refused); spec `cf-247-s1784-aer-source-reader-contract` (2 tests).

7 December 2026 22:50 AEDT (database clock), S1-Build, s1796 correction: the migration is renumbered from 20261213220500 to 20261213234000, to take its place in the COORD-409 merge order (after #2082 at 233000, before #2089 at 235000). The release record now carries 20261213234000. COORD agreed the change under GOLD1 (COORD-408). It is database-only and builds no reader, so the COORD-417 freeze does not apply. Pilot #2083 is labelled after this record merges.

8 December 2026, S2-Dev-B. Correction and read-back for the s1783 entry above.
- **Correction:** the migration is `20261213238000`, not `20261213232000`. It was renumbered twice to stay above the migrations queued ahead of it (COORD-409); the SQL is unchanged.
- **Merged:** Pilot #2088 merged as abef87b6 at 01:00 AEDT; Deploy on merge and Security gates succeeded. Live head `20261213238000`; `admin_served_and_cost_v1` md5 0675273d (the s1783 body, with `pg_input_is_valid`); anon cannot execute it.
- **Live read, signed:** 2.8 s on the first call and 1.4 s on the next, against 5.5 s before. Admitted rows meant to be served: 33,239, equal to the database; 32,269 showing; 970 not served (629 not published, 341 not found) at 50 universities. Cost per admitted row US$0.0095.

8 December 2026, S2-Build: s1784 live and two renumbers. s1784 (AER source reader, Pilot #2092) was renumbered to migration `20261213239000` (main had reached 20261213237000), merged 01:14 AEDT and read back (6 rules; reader md5 40a8435b). Candidate run (COORD-20261207-410, outcomes in `pipeline.aer_source_decisions`): attached ANU PG Nepal (source 49d6594a) and UNE India (source f0346484); held, PDF stored only as a text conversion: CSU matrix, Deakin 2027 guide, Monash 2027 UG guide, UTS summary, Canberra 2025; held, no stored copy: UNE Nepal, UQ College; held, no stored text: Newcastle 2027 prospectus (pdf_tables unparsed, job 87a6d211). s1785 (engine defect 13, Pilot #2096, database only) is renumbered to `20261213239500` and waits for the Platform Admin (COORD-20261207-419). The reader build freeze (COORD-20261207-417) holds until 08:00: the three reader builds of 7 Dec (cc5e408, 9399c52, ac3969b) were S2-Build's, and each unbound 41 universities' qualifications (NOT_BOUND_TO_BUILD); from now on no reader or container deploy without a COORD relay first.

8 December 2026, S2-Build: s1785 approved. The Platform Admin approved s1785 (engine defect 13, database only) at about 06:45 AEDT (COORD-20261208-421). Pilot #2096, migration `20261213239500` (above the live head 20261213239000), is labelled `live-dry-run` and `automerge`. A reader dispatch refused only because no reader slot was free (`HELD:NO_SLOT`) is now scheduled again with the backoff, up to `edge.retry_no_slot_max` (6) attempts; dispatch bodies up to `edge.retry_body_max_bytes` (now 131072) are kept. The test register adds the s1784 and s1785 contract specs, which were left out of the earlier records. Also received: s1801, engine rules to reader settings (COORD-20261208-420), owned by S2-Build. The reader build freeze was ended early by the Platform Admin; a global qualifications reader build is approved, with no other reader or container deploy until COORD confirms.

8 December 2026, S2-Build: s1801, engine rules to reader settings (Platform Admin 8 Dec 2026 06:36: "We need to remove any hard coded rules from engine and make it the reader settings and rules"; COORD-20261208-420, -422, -423). Pilot #2098, migration `20261213241000` and edge function fee-schedule-etl v0.9.13. The reader's vocabularies are now reader rules in `pipeline.reader_rules`: a provider's own row comes first, then its active mapping's rules block (`mapping->'rules'->field->key`), then the global row. `security.reader_rule_set_v1` sets a value with a reason and logs it in `pipeline.admin_control_events` (area `reader_rules`, with the reverse). Global values also show on Settings › Toolsets & limits › Reader rules, where a change is checked and applied the same way. 25 keys: R1 to R11 (fee periods, basis wording, AUD markers, foreign codes, year sources, domestic addresses, date formats, campus aliases, calendar sources, on_filled, schedule route order), R12 (`aer.layer4_decider`) and E1 to E5 (English year sources, on_filled, tests, band detail, quote length, score range, pathway and non-academic wording, score wording, sources). The seeds equal today's values, so nothing changed at deploy; the rehearsal compared the 10 most recent batches of each field before and after. `fees.on_filled`, `intakes.on_filled` and `english.on_filled` accept only `hold` until the Platform Admin approves a supersede write (its own change). The proof checks themselves (stored copy and hash, official page, international view, quote on the page, value in the quote, level band) cannot be switched off.

8 December 2026, S2-Build: s1801 live and s1802. s1801 (Pilot #2098) merged 07:40:52 AEDT and was read back: migration head 20261213241000, 25 reader rule keys with their global values, 24 shown on Settings › Toolsets & limits › Reader rules, and fee-schedule-etl v0.9.13 deployed. s1802, the Firecrawl original file to storage (COORD-20261208-425, engine decision 16; Platform Admin 8 Dec 2026 07:39), is Pilot #2100, migration `20261213242000`, ondemand-crawl v1.10.0. A format profile may now ask for `rawBase64` alone, with `parsers: []`. A capture with read `original_file` reads directly first, then makes one Firecrawl rawBase64 scrape through the format profiles; a challenge page is never accepted. The decoded bytes are the evidence: a PDF is stored as `application/pdf`, hashed on the original bytes, and its `pdf_tables` and `page_text_v1` reads are queued. `pipeline.ondemand_crawls.page_format` records the request. The university run does not capture mapping `sources` entries; COORD decides how those plan rows arrive.

8 December 2026, S2-Build: s1802 live, and s1803 (part three, global qualifications). s1802 (Pilot #2100) merged 08:26 AEDT and was read back: migration head 20261213242000, column `ondemand_crawls.page_format`, ondemand-crawl v1.10.0 and coverage-sweep deployed. s1803 (COORD-20261207-412, -414; Platform Admin 7 Dec 2026 21:52 and 21:53) is Pilot #2101, migration `20261213243000`, with reader code in aer-table-map.ts and entry.ts.
- Reader: a mapped column may name an international qualification (`levels[].qualification_code`). With `international_in_country`, a qualification printed under a country becomes that qualification's row for that country. Qualification rows carry `applicability countries` and `applicable_countries` as printed.
- Recorder: keeps the countries. The item's waiting rows include its qualification rows, and a qualification row replaces an earlier one only for the same countries.
- Adapter: the AER decision adapter decides qualification rows with the row rules plus a scale rule per qualification, held as data in `pipeline.aer_qualification_scales`.
- Statements: a university's own "no minimum published" statement goes in `catalogue.provider_entry_statements`, recorded by `security.aer_entry_statement_v1`. It is active only when on the university's own page with the quote in the stored text, and an active statement counts as covered.
The reader build deploys only after COORD confirms. Nothing is added to the consumer API (G3).

8 December 2026, S2-Dev-B: s1810 records a Platform Admin calendar approval where Rule B reads it (COORD-20261208-431). Pilot #2102, migration `20261213246100`.
- Gap: `security.d74_rule_b_v1` reads only approved `pipeline.calendar_qualify_decisions` rows, and there was no route to record the Platform Admin's 2027 CQU and CSU approvals as such a row.
- New: `security.calendar_decision_record_v1(p_provider, p_edition, p_url, p_quotes [{period, date, quote}], p_reason, p_approved_by)`. It is callable only by the service role or the database owner (a COORD direct session).
- Checks:
  - The address is one of the provider's own intake-calendar sources.
  - The evidence is the latest capture of that address that has a `page_text_v1` reading.
  - Every quote is printed on that page text, and its period is printed in the quote.
  - The date is a full date in the edition year, with its day and month printed in the quote and the year printed in the quote or in a heading of the page. No day is inferred from a month.
  - A period that another live calendar of the edition dates differently is refused.
- Writes: an approved reading (parser `platform-admin-recorded-v1`) and its approved decision row (rule `platform_admin_recorded`, with the edition year and dated quotes). Both are logged in `pipeline.admin_control_events` with the reverse `security.calendar_qualify_withdraw_v1`.
- Rehearsal (rolled back):
  - CQU 2027 (8 Mar, 12 Jul, 8 Nov) and CSU 2027 (1 Mar, 12 Jul, 15 Nov) recorded; Rule B then matches them.
  - Seven refusals behaved as expected: duplicate record, wrong day, month-only date, quote not printed, period not in quote, year not printed, wrong address.
  - Withdrawing a decision returns Rule B to `RULE_B_APPROVED_CALENDAR_REQUIRED`.
- Nothing is dropped or deleted. No table, job, setting or screen is added. The consumer API is untouched (G3).
- Test register: regenerated from main plus s1810 (new spec, 4 tests). It also picks up rows earlier records missed (s1783, s1797, s1798, s1800, s1802 portal). Totals are now 1,527 specs and 6,529 tests.
- C90: this record merges before Pilot #2102.

8 December 2026, S2-Dev-B: s1810 live, and s1811 (COORD-20261208-427 item 9 and COORD-20261208-430).
- s1810 (Pilot #2102) merged at about 10:38 AEDT and was read back: migration head 20261213246100; the live body md5 cca9371e matches the file byte for byte; only the service role can execute it; the register row is present. COORD records the CQU and CSU 2027 calendars with `security.calendar_decision_record_v1`.
- s1811 is Pilot #2103, migration `20261213246200`.
  - Gate: `security.d74_job_mapping_qualified_v1(provider, job)` is true when the reader job's manifest version for that university is now qualified or active, or is a module's active version.
    - The D74 candidate lists (intakes, fields) leave other jobs out.
    - The intake, fee and English batches hold with `MAPPING_VERSION_NOT_QUALIFIED` when called directly for such a job.
    - These are guarded in-place edits; the live body md5 is checked first.
    - Live finding: 544 D74 receipts in the last 7 days came from jobs on draft versions (12 universities). They are not withdrawn by this change; COORD decides.
  - Withdraw: `security.d74_receipt_withdraw_v1(receipt_ids, reason, actor)`, service role only.
    - It takes D74 insert receipts on intakes, fees or English whose row is still active as admitted.
    - Intake and English rows are set withdrawn, fee rows inactive. Nothing is deleted.
    - Intake and fee rows are changed under the governed fence. Each receipt gets a `d74_receipt_withdraw` event, and search is refreshed.
    - At most `d74.withdraw_max_receipts` (new setting, 50) receipts a call. No manual lock is set.
  - COORD-430: the sample_only fee check (`security.mapping_sample_row_rule_v1`) now applies the fee reader rules that admission applies: allowed periods, basis wording (new verdict `fee_basis_unproved`), AUD markers and foreign currency codes.
  - Rehearsal (rolled back):
    - CSU draft job held in all three batches.
    - Receipts 124722 to 124724 withdrawn with events; a repeat call and a 51-receipt call were refused.
    - VU sample fees went from ok 15 (12 contradicting) to `fee_basis_unproved` 15.
  - Nothing is dropped or deleted. The consumer API is untouched (G3).
- Test register: new s1811 spec (4 tests); totals now 1,528 specs and 6,533 tests.
- C90: this record merges before Pilot #2103.

### 8 Dec 2026, S2-Build: s1804 fee schedules by CRICOS or the university's own course code (COORD-20261208-426 item 5, -429)

- **What changed:**
  - A fee schedule row binds to a course in two ways: first by its CRICOS code, otherwise by the university's own course code. That code is read from the course's bound official page address, using the mapping's `identity.course_code_pattern` (new function `security.fee_schedule_bind_v1`).
  - `svc_fee_schedule_preview`, `svc_fee_schedule_apply` and `fee_schedule_source_register_v1` all bind through it.
  - A row whose identity conflicts is never bound. It goes to Layer 4 in the new table `pipeline.course_identity_conflicts`. A conflict is any of:
    - a CRICOS code the course page does not carry;
    - a code printed on two course pages;
    - a code whose title names a different course.
  - A university whose fees are only on a schedule now gets its schedule registered when enough of its rows bind. The bound rows are read from the retained, hash-checked schedule.
  - Three new settings control this: `mapping.schedule_only_on`, `mapping.schedule_only_min_rows` (5) and `mapping.schedule_only_min_share` (0.3).
  - A schedule that contradicts same-year fees is still refused.
  - `uni_adapter_mapping_qualify_v2` gains a fee schedule route (`security.mapping_schedule_route_v1`).
  - The mapping check now accepts `identity.rule = course_code`, which needs a pattern with one capture group.
- **Release:** migration `20261213244000`.
- **Rehearsal (rolled back): 6 of 6 cases pass.**
  - CQU: CL87 and CF36 bind by course code.
  - CQU: CL91 is printed on two course pages, so it is a conflict.
  - CSU: 120702B against Master of Nursing (Pre-Registration), whose page carries 120702E, is a conflict.
  - CSU: 120702E binds by CRICOS.
- **Guards:**
  - spec `cf-247-s1804-schedule-course-code-contract` (2 tests);
  - fixture `tests/fixtures/s1804/s1804-tests.sql`.
- **Not touched:** the consumer API (G3). Nothing is dropped.
- **Next:**
  1. The CQU and CSU fee mappings name `identity.course_code_pattern` (configuration, GOLD1).
  2. Their schedules are registered.
  3. Each university is qualified on the schedule route.

8 December 2026, S2-Dev-B: s1811 live; s1812, s1813 and s1814 (COORD-20261208-427 items 15, 11 and 13).
- s1811 (Pilot #2103) merged at about 11:10 AEDT and was read back: migration head 20261213246200; the gate is in both candidate lists and all three batches; the sample fee rules are in `mapping_sample_row_rule_v1`; the `d74_receipt_withdraw_v1` body md5 da0cd394 matches the file; `d74.withdraw_max_receipts` is 50; the function is service-role only.
- s1812, item 15, Pilot #2105, migration `20261213246300`: mapping saves record the real writer in `created_by` through `security.session_actor_v1()`. That is `cf.actor` set in the same transaction, else the signed-in email, else `service_role`, else the database role and client (for example `postgres (mgmt-api)`); never the column default 'S1-Build'. A lane names itself with `select set_config('cf.actor','S2-Build',true), security.uni_adapter_mapping_save_v1(...)`.
- s1813, item 11, Pilot #2106, migration `20261213246400`: `security.calendar_edition_correct_v1(proposal, edition, reason, actor)`, service-role only.
  - It sets a decision's edition year to the year most of its dated starts are in, or back to an earlier correction's before value. It is logged with the reverse.
  - The migration corrects USC's approved 2027 calendar (f5681c7c, filed as 2028; 8 of 9 starts in 2027) and checks that Rule B then reads USC Session 1 2027.
  - Cause reported to COORD, not changed: `calendar_qualify_check_v1` files a calendar under the latest year in its window. 16 approved and 26 held decisions are filed under a year that holds fewer than half of their dated starts (most 2027 calendars filed as 2028, Monash among them).
- s1814, item 13, Pilot #2107, migration `20261213246500`: new reader rule `all.path_year_segment` (exact, ignored; global exact).
  - With ignored, a last path segment that is a year is set aside on both the official link and the page before binding. The rest of the path and the query still match exactly.
  - SCU is set to ignored through `reader_rule_apply_v1`. In the rehearsal, 67 of SCU's 77 stored 2027 handbook pages bind, against 0 before.
- All three were rehearsed rolled back. Nothing is dropped or deleted, and the consumer API is untouched (G3).
- Test register: three new specs (8 tests); totals now 1,531 specs and 6,541 tests.
- C90: this record merges before Pilot #2105, #2106 and #2107. Those merge one at a time in that order.

8 December 2026, S2-Dev-B: s1812 live; s1813 and s1814 renumbered; s1815 (COORD-20261208-427 item 8).
- s1812 (Pilot #2105) merged at about 11:30 AEDT and was read back: migration 20261213246300 is applied; `uni_adapter_mapping_save_v1` writes `security.session_actor_v1()`; that function's body md5 f0befa6b matches the file; a COORD session with no actor named reads as `postgres (mgmt-api)`.
- Correction to the entry above: S2-Build's s1804 (Pilot #2104) took migration 20261213247000 first. s1813 is renumbered `20261213247200` (Pilot #2106) and s1814 `20261213247300` (Pilot #2107). Their content is unchanged.
- s1815, item 8, Pilot #2108, migration `20261213247400`: a Cloudflare reader domain is exempt from the yield breaker when its setting `cloudflare_reader.breaker_exempt.<domain>` is 1. A domain with no setting is not exempt.
  - Seeded: `cloudflare_reader.breaker_exempt.ondemand = 1` (Settings › Services & limits). The day and month budget gates, the slots and the route switches still apply.
  - The edit to `svc_cloudflare_reader_v1` is guarded (live body md5 checked first).
  - Live: 373 on-demand runs and US$6.08 since the last credited admission, against breaker limits of 500 runs and US$10. On-demand readings are admitted by D74 and the course runs, which do not credit Cloudflare runs.
  - Rehearsed rolled back.
- Test register: new s1815 spec (2 tests); with S2-Build's s1804 spec the totals are now 1,533 specs and 6,545 tests.
- C90: this record merges before Pilot #2106, #2107 and #2108. Those merge one at a time in that order.

### 8 Dec 2026, S2-Build: s1805 supersede_if_differs for fees, intakes and English (COORD-20261208-426 item 6)

- **Correction to the s1804 record:** s1804 shipped as migration `20261213247000` (Pilot #2104, merged and live), not `20261213244000`. It was renumbered above s1810 and s1811.
- **What changed:** `fees.on_filled`, `intakes.on_filled` and `english.on_filled` accept `supersede_if_differs` beside `hold`. The default stays `hold`; a provider is set as configuration with `security.reader_rule_set_v1`.
  - A proven value equal to the live value is still held FIELD_ALREADY_FILLED.
  - A different value proven on the course page supersedes the live one. For each field:

    | Field | When a proven value supersedes | What happens to the live row |
    |---|---|---|
    | Fees | A different annual international tuition for the year | The new row is admitted under its own key, then the old row becomes `superseded`. |
    | Intakes | The same intake (same year and campus, and the same label or the same start month) with a different start date printed on the course page. Calendar-default and Rule B rows never supersede. | The new row is inserted and the old row becomes `inactive`. |
    | English | A different IELTS overall or band | The IELTS row is updated in place: one row per course and test; the consumer table's key is not changed (G3). |

- **Safety:**
  - Each supersede runs in its own subtransaction. If the new value is not stored, or the old row is not retired, both are rolled back and the row is held SUPERSEDE_ROLLED_BACK. The causes include a manual lock, the write fence or a gate.
  - A live value is never removed without its replacement.
  - The old rows, or the old values for English, are kept with their evidence in `pipeline.field_supersessions` (new) and in the receipt (`write` = `supersede`, `before`).
- **Release:** migration `20261213248000`.
- **Rehearsal (rolled back): 6 of 6 cases pass.** The first case is Newcastle 60b9f937:
  - The page row "Semester 1 — 15 Feb 2027" is ROW_SUPERSEDES against the live February row (22 Feb 2027).
  - The batch inserted 15 Feb as active, made 22 Feb inactive, and wrote the supersession record and the supersede receipt.
  - The reader job that read that page ran on draft mapping version 10. s1811 admits only from a qualified or active version, so the live supersede needs a read on the active version 12.
- **Guards:**
  - spec `cf-247-s1805-supersede-if-differs-contract` (2 tests);
  - fixture `tests/fixtures/s1805/s1805-tests.sql`.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1802 fix, original_file falls through to Firecrawl when robots.txt cannot be fetched (COORD-20261208-437)

- **Fault:** read `original_file` (s1802, ondemand-crawl v1.10.0) stopped before Firecrawl with ROBOTS_UNAVAILABLE when the platform could not fetch the host's robots.txt (403).
  - Hosts affected: CSU cdn.csu.edu.au, Monash and Deakin.
  - Crawls: f0237549, ca1ff60e and d6ed57ee.
- **Fix:** ondemand-crawl v1.10.1. ROBOTS_UNAVAILABLE now falls through to the Firecrawl rawBase64 scrape, which applies robots.txt itself (RFC 9309 treats an unavailable robots.txt as unavailable, not as a refusal).
  - These stay final: a robots.txt that disallows the path (ROBOTS_DISALLOWED), a robots.txt that answers with a challenge (ROBOTS_CHALLENGE), an address off the provider's hosts, another language, and a document over the size cap.
  - A challenge page is never bypassed.
- **Guard:** spec `cf-247-s1802-firecrawl-original-file-contract`, same guard and the same 3 tests. Its assertions now check the final-refusal pattern by behaviour.
- **Release:** edge function only; no migration. Deployed on merge.

8 December 2026, S2-Dev-B: s1813 and s1814 live; s1816 (COORD-20261208-435 items 1 and 2) and s1817 (COORD-20261208-433).
- s1813 (Pilot #2106) and s1814 (Pilot #2107) merged and were read back.
  - s1813: migration 20261213247200; USC f5681c7c is edition 2027 and Rule B reads USC Session 1 2027; the body md5 e2d4a14c matches the file; one `calendar_edition_correct` event.
  - s1814: migration 20261213247300; the SCU rule reads ignored and the global rule exact; SCU's 2024 link binds its 2027 handbook page.
- s1816, Pilot #2109, migration `20261213247500`:
  - New reader rule `all.cricos_code_patterns` (six digits and a letter, or seven digits) with `security.cricos_code_ok_v1`. It replaces the literal in `course_page_rebind_v1`, `d74_official_link_recheck_identity_v1`, `svc_ondemand_admit_v1`, `admin_course_page_fast` and `mapping_build_derive_v1`. 1,067 courses and 917 registrations use seven-digit codes. The fields_v1 reader still reads six digits and a letter; that is a reader build, referred to COORD.
  - New reader rule `all.language_path_segments` (global `when_site_uses_them`) with `security.language_segment_counts_v1`. A bare first path segment such as /he/ counts as a language only when the provider's bound pages on that host show /en/ segments. Region segments and language query parameters still refuse. Rehearsed: the CQU handbook /he/ capture now starts.
- s1817, Pilot #2111, migration `20261213247600`:
  - A scholarship page's named courses now add to its stated levels and fields; a named exclusion still removes. Each link keeps its own basis.
  - Level codes are reader rule `all.scholarship_level_codes`.
  - The higher-education/VET split is reader rule `all.scholarship_vet_levels` (global vet): a VET-sector course, one with a current CRICOS observation that has a VET national code, links by level only through a VET level.
  - VET or TAFE exclusion wording is reader rule `all.scholarship_vet_exclusion_patterns`.
  - `security.scholarship_level_codes` is retiring.
  - The sweep is run again for VU, VU Sydney/Brisbane and Federation. Rehearsed: VU Block Model 891d08f5 goes from 13 to 219 links, with 0 VET; links at the three universities go from 4,587 to 5,685.
- 435.3 finding, not built: no job owns official-link admission. The smallest fix, `security.official_link_admit_v1`, is proposed to COORD in DEVB-20261208-035.
- Test register: the s1815, s1816 and s1817 specs (2, 3 and 4 tests).
- C90: this record merges before Pilot #2109 and #2111. Each is labelled after the previous Pilot merge.

8 December 2026, S2-Dev-B: s1815 live; s1818 (COORD-20261208-436).
- s1815 (Pilot #2108) merged and was read back: migration 20261213247400; the `svc_cloudflare_reader_v1` edit is in place; `cloudflare_reader.breaker_exempt.ondemand` reads 1.
- COORD-438 (drop item 11): s1813 was already live, and it is why USC f5681c7c reads as edition 2027. COORD was told, with the reverse call.
- s1818, Pilot #2113, migration `20261213247700`: courses can be held as "not currently offered" (Platform Admin approved; charter 5(e) answered).
  - `security.course_offering_hold_v1(course_ids, {"course_lists": [...]}, reason, approved_by)`, service role only.
  - A course is held only when it is active, has no active official link and no bound page, and its university's stored current course list (with page text) prints neither its code nor its title.
  - A held course is set lifecycle `suspended`; search and the website already leave out a course that is not active, so the consumer API is unchanged. The hold is kept in the new table `pipeline.course_offering_holds` with the course's previous lifecycle, and each hold is logged with the reverse.
  - At most `courses.offering_hold_max` (100) courses a call.
  - `security.course_offering_release_v1` reverses a hold.
  - A trigger on `pipeline.coverage_course_pages` releases a held course automatically when its page is bound again on a basis in reader rule `all.offering_release_bases` (cricos_code, adapter_code, exact_title).
  - Rehearsed rolled back on three VU courses against the VU A to Z list: held, refused where they should be, released automatically and by hand.
- Test register: new s1818 spec (3 tests).
- C90: this record merges before Pilot #2113. Merge order: #2109, then #2111, then #2113, one at a time.

### 8 Dec 2026, S1-Build: s1807 rebinds fees quarantined by the identity gate to their own official course page (COORD-20261208-426 item 12; COORD-20261208-439)

- **Handover:** COORD-439 (Platform Admin, 8 Dec 2026 10:50) passed items 6, 10 and 12 from S2-Build to S1-Build. Item 6 is S2-Build's Pilot #2110 (s1805), already rehearsed. S1-Build adopts it unchanged and owns its merge and live read-back.
- **What was held:** the AU tuition identity gate quarantined 2027 D74 fees as `unverified`:

  | University | Fees held |
  |---|---|
  | UniSQ | 43 |
  | JCU | 4 |
  | Sydney | 10 |

  Each fee came from its course's active official course page, and that page prints the course's own CRICOS code. The gate reads the course's older `coverage_course_pages` record instead: a different address, bound by title.
- **Decision: rebind, not accept.** Putting a title basis into the AU tuition identities would widen the gate for every university. Rebinding is identity by CRICOS (GOLD2 tier 1; D29).
- **The engine fault:** `security.course_page_rebind_v1` proves identity from a stored copy of the address. It never found on-demand captures, because their evidence names the provider as its entity. It now also takes those copies when the metadata names the same provider. This is one guarded in-place edit; the live body is accepted before or after s1816.
- **Applied once, through the governed routes:**
  - `course_page_rebind_v1` (basis `cricos_code_on_page`, one control event each, with the old address).
  - Then `native_fee_readmit_v1`: the gate decides again, and the Layer 4 item closes.
  - Only for fees whose own page meets all of these:
    - it is on the provider's own host;
    - it is the course's active official link;
    - its container reading prints the course's own CRICOS code;
    - no other course is bound to it;
    - the course has no other active fee for that year and type.
- **Release:** migration `20261213248100`.
- **Rehearsal (rolled back):**
  - 54 fees rebound with identity `cricos_code` and re-admitted; 0 skipped.
  - 3 Sydney D74 fees stay unverified: they do not meet the conditions.
  - 0 Layer 4 items left pending for the re-admitted fees.
  - All 54 courses are unpublished at course level (`not_published`), so the website shows them only once the courses are published.
- **Guard:** spec `cf-247-s1807-rebind-own-cricos-page-fees-contract` (2 tests). Test register regenerated with the open PRs' specs present: 1,538 specs and 6,559 tests.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.
- **C90:** this record merges first.
  - Then the Pilot merge order is #2109, #2111, #2113, #2110 (s1805), then s1807, one at a time. Each migration version must be above the one before it.
  - s1807 is labelled only after COORD answers S1BUILD-20261208-020.

8 December 2026, S2-Dev-B: renumbering, and s1819 (COORD-20261208-427 item 7).
- Correction to the entries above: S1-Build's s1805 took migration 20261213248000. The pending releases are renumbered, with no change to their content:
  - s1816 is now `20261213248100` (Pilot #2109);
  - s1817 is now `20261213248200` (#2111);
  - s1818 is now `20261213248300` (#2113).
- s1819, Pilot #2115, migration `20261213248400`: `security.mapping_qualification_carry_forward_v1` carries a mapping qualification to the confirmed intended reader build. It does so only when every item the qualifying job read has an identical result on that build, for the same stored evidence, university and mapping version.
  - The carried `mapping_module_qualifications` row is bound to that build, saved after its confirmation, holds the proof, and is logged. Anything else is reported, not carried.
  - It runs from the rollup target `mapping-carry-forward` (catalogued, twice an hour) with the setting `batch.mapping_carry_forward` (20).
  - Live: 33 of the latest qualified or active versions are bound to earlier builds.
  - Rehearsed rolled back: 7 versions carried, 53 have items not yet read on the build; activation then passes the build checks.
  - Reading the missing items on the new build needs reader runs, so it is left to COORD.
- Test register: new s1819 spec (3 tests).
- C90: this record merges before Pilot #2115. Merge order: #2109, #2111, #2113, #2115.

### 8 Dec 2026, S1-Build: s1807 amended. A fee figure that bundles other charges is held (S2-Adapters-20261208-053)

- **Finding (S2-Adapters):** the 4 JCU figures are labelled "2027 estimated annual tuition and student services and amenities fee". They include SSAF, so they are not the tuition fee. JCU already has 1 such figure live (admitted earlier), and 80 more are held only by page binding.
- **Added to s1807 (Pilot #2114, same migration `20261213248100`):**
  - New reader rule `fees.bundled_charge_patterns` on Settings › Toolsets & limits › Reader rules.
    - Global value: tuition followed by "and", "plus" or "including", then the student services and amenities fee or SSAF.
    - An empty list switches it off.
  - `security.d74_fee_proofs_v1` holds a matching quote as FEE_BUNDLES_OTHER_CHARGES (guarded edit; post-s1805 md5 checked).
  - The one-off re-admit skips such fees.
- **Rehearsal 47951693920 (rolled back), replacing the earlier figures:**
  - 50 fees rebound and re-admitted: UniSQ 43 and Sydney 7.
  - 7 stay unverified: JCU 4 (bundled) and Sydney 3.
- **For COORD:** the one live JCU bundled figure stays as it is until COORD decides. The withdrawal route is `security.d74_receipt_withdraw_v1`. JCU's tuition comes from its 2027 fee PDF once it is stored.
- **Guard:** spec `cf-247-s1807-rebind-own-cricos-page-fees-contract`, now 3 tests. Test register regenerated with every open PR's specs present: 1,540 specs and 6,570 tests.

### 8 Dec 2026, S2-Build: s1818 the university's own course codes stored as course identifiers (COORD-20261208-434, follow-on to item 5)

- **What changed:** the university's own course codes are stored in `catalogue.course_identifiers` (scheme `provider_course_code`), read from each course's bound official page address. One store now serves fees, scholarships and intakes.
- **The pattern:**
  - Taken from the provider's fees or intakes mapping, `identity.course_code_pattern` (s1804).
  - Otherwise from the provider's reader rule `all.course_code_patterns` (new key, set per provider; the first pattern is used).
  - It must have one capture group: the code.
- **Refresh:** `security.provider_course_codes_refresh_v1(provider)`, called through `public.svc_provider_course_codes_refresh_v1`, for the service only.
  - It stores, or re-verifies, a code only when the course's pages give exactly one code and no other course of the provider gives it.
  - A code on two courses, two codes for one course, or a code already held by another course is never stored or moved. It is kept for a person in `pipeline.course_identity_conflicts`.
  - Nothing is deleted.
- **Release:** migration `20261213249000`.
- **Rehearsal (rolled back): 6 of 6 cases pass.**
  - VU, pattern `/courses/[a-z0-9-]+-([a-z]{4})(?:/|$)`: 103 codes stored, 14 conflicts kept. AGID, NGPM and LGML map to 085260K, 084871B and 096290B. A second run stored nothing new and re-verified 103.
  - The fee schedule binder binds VU NGPM by course code.
  - CQU: 76 codes stored, 6 conflicts. CL91, which is on two course pages, is kept as a conflict and never stored.
- **Guards:**
  - spec `cf-247-s1818-provider-course-codes-contract` (2 tests);
  - fixture `tests/fixtures/s1818/s1818-tests.sql`.
- **Not touched:** the consumer API (G3); the website reads only scheme `studysearch`. Nothing is dropped.
- **Configuration (COORD, GOLD1):** set a provider's pattern, then call the refresh.

### 8 Dec 2026, S2-Build: s1819 one read order for every capture, Firecrawl first and configurable (COORD-20261208-440; Platform Admin 10:52)

- **The request:** the Platform Admin, 10:52: "I have asked multiple times to use firecrawl as first choice; leave this a configurable order in the UI."
- **What changed:**
  - A new reader rule, `all.read_order`, sets the order. The global default is `["firecrawl", "stored_capture", "direct"]`. It is editable per provider and shown on Settings › Toolsets & limits › Reader rules.
  - **ondemand-crawl v1.11.0.** Every page capture and every `original_file` capture reads in that order. Page captures include `ondemand_page_capture_v2` "direct_first", the university-run fetch stages and entry reads.
    - Firecrawl is asked for rawHtml and markdown, or for rawBase64 with parsers [] when the original file is wanted.
    - "direct_first" now means "use the order" and is kept for every caller.
    - An explicit "firecrawl" read reads only Firecrawl.
    - A cookie capture stays direct; a cookie is never sent to Firecrawl.
  - **robots.txt** is read first. A path it disallows, or a challenge in its place, stops every route. A robots.txt the platform cannot read stops none.
  - **fee-schedule-etl v0.9.14.** The fee schedule's own order, `fees.schedule_routes`, was set to Firecrawl first by COORD at 10:55. It now runs Firecrawl wherever the order puts it, and reads a PDF schedule as rawBase64.
    - Before this change, Firecrawl ran only after a refused direct read, so that setting had no effect.
    - Firecrawl still goes through the one client and the spend gate, with `proxy: "basic"`.
    - A challenge is never accepted; the next route is tried.
- **Spend:** each capture now spends Firecrawl credits first where it used to read directly at $0. On-demand work is held only by the account's own limits.
- **Release:** migration `20261213250000`; edge functions ondemand-crawl and fee-schedule-etl.
- **Rehearsal (rolled back): 4 of 4 cases pass.**
  - The global order is read by `svc_reader_rule_v1`.
  - The rule is on Settings.
  - An unknown route is refused.
  - A provider's own order wins over the global one.
- **Tests:**
  - New spec `cf-247-s1819-read-order-contract` (3 tests).
  - The first test of `cf-247-s1334-fee-schedule-firecrawl-fallback-contract` ("the direct read comes first…") is retired with the rule it guarded, and recorded in the retirement log. What stays valid of it is guarded by s1819.
  - Assertions are updated, with guards unchanged, in d162, s1647, s1801 and s1802.
- **Not touched:** the consumer API (G3). Nothing is dropped.

- 8 Dec 2026 11:40 AEDT, S1-Build: s1807 (Pilot #2114) renumbered from `20261213248100` to `20261213248500`. s1816 took 248100, and S2-Dev-B reserved 248200 to 248400 for s1817 to s1819. Rehearsal 47954576301 ran on the post-s1816 body (course_page_rebind_v1 md5 4be33fd5) and passed with the same result: 50 re-admitted, 7 stay unverified. Merge order: after #2111, #2113 and #2115.

8 December 2026, S2-Dev-B: s1816 and s1817 live; a second renumbering.
- s1816 (Pilot #2109) merged and was read back: migration 20261213248100; `cricos_code_ok_v1` accepts 0101340 and 085260K and refuses 12345; the CQU handbook /he/ no longer counts as a language. New live body md5s, relayed to S1-Build and S2-Build: `course_page_rebind_v1` 4be33fd5, `ondemand_page_capture_v2` b2276be8.
- s1817 (Pilot #2111) merged and was read back: migration 20261213248200; the sweep edits are live; VU Block Model 891d08f5 has 219 links; the three universities have 5,685, as rehearsed.
- Correction to the entries above: S2-Build's provider course codes (also numbered s1818) took migration 20261213249000. s1819 is renumbered `20261213249100` (Pilot #2115) and s1818, the course offering hold, `20261213249200` (#2113). Their content is unchanged. At COORD-441, #2115 merges before #2113.

### 8 Dec 2026, S2-Build: s1808 calendar reader for 2027 calendars, and schema.org course data (COORD-20261208-426 item 4a, COORD-20261208-428)

- **Calendar reader, calendar-v1.2.0.** It now reads two calendar shapes it missed. Both yield the dates the Platform Admin approved:

  | Shape | Example | Dates read |
  |---|---|---|
  | Date first, then the period and the word that starts it | CSU principal dates: "1 March 2027 2027 SESSION 1 Begins …" | Session 1, 2 and 3: 1 Mar, 12 Jul and 15 Nov 2027 |
  | The year once at the start of the line, then several periods | CQU international key dates: "2027 Start Dates Term 1 - 8 March Term 2 - 12 July Term 3 - 8 November" | Term 1, 2 and 3: 8 Mar, 12 Jul and 8 Nov 2027 |

  - For CQU, the quote is the whole printed line, which carries the year and every date.
  - Never read as a start: a date range, an orientation, census, exam, break or withdrawal line, a proposed or tentative line, or another year.
  - The existing shapes read as before.
- **schema.org course data (page-text-v1 and fields-v1).**
  - The page's `<script type="application/ld+json">` CourseInstance entries (course, name, startDate, audience) follow the page text as a marked section, "[schema.org course data from the page source]", one line each.
  - An instance whose audience is domestic only is never returned.
  - The text is untrusted: angle brackets, back ticks and the column bar are removed, each value is cut to 200 characters, and at most 60 instances are kept.
  - fields-v1 reads these lines only when a mapping sets `json_ld.course_instances`.
  - A dated intake pattern accepts a month written as a number (2027-03-08).
  - Proving such a date needs `YYYY-MM-DD` in `intakes.date_formats`, which COORD adds by configuration.
- **Release:** reader code only, with no migration.
  - The modules are copied into the reader container.
  - The container build deploys only after COORD confirms, in one build with s1803 and S2-Dev-B's 7-digit CRICOS reader change.
- **Guards:**
  - spec `cf-247-s1808-calendar-and-json-ld-contract` (2 tests);
  - the s1576 version assertion is updated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1819 live, and s1820 reads a qualified mapping's missing sampled items on the confirmed reader build (COORD-20261208-441 items 1 and 2)

- **s1819 (Pilot #2115): LIVE.** Merged 00:46Z. Read-back:
  - live head `20261213249100`;
  - `security.mapping_qualification_carry_forward_v1` is live;
  - rollup target `mapping-carry-forward` is live and enabled (`17,47 * * * *`), and catalogued;
  - `batch.mapping_carry_forward` = 20.
  - One run by hand at about 00:58Z carried 3 versions. 31 qualified or active versions are now on build ac3969b4bb6c; 113 are not (46 active).
- **s1820 (Pilot #2119), migration `20261213249300`:** the "re-qualify automatically" half of item 7.
  - `security.mapping_requalify_reads_v1(p_limit)` takes each qualified or active field mapping version not yet bound to the confirmed intended build.
  - It finds the qualifying job's items with no result on that build (from a job on the same university and version, as s1819 compares).
  - It submits them through `public.svc_ondemand_submit_v1`, one job per route, with the version's own mapping and the qualifying job's fee year.
  - The reader reads the same stored pages, so no fetch is made and the read order does not apply. s1819 then carries the version when every item reads the same, or reports it for a new qualification. The row rule is unchanged.
  - `pipeline.mapping_requalify_reads` (new table) keeps each submission and each refusal, so a version waits `mapping.requalify_resubmit_hours` (24) before it is sent again. One `admin_control_events` row a run.
  - Rollup target `mapping-requalify-reads` (hourly at :07, catalogued).
  - Settings: `batch.mapping_requalify_reads` (20 versions a run) and `mapping.requalify_run_seconds` (40; a run stops sending and leaves the rest for the next run).
  - Page-text-only versions (no `patterns`, 4 of them) are skipped. The field reader has nothing to compare for them, so they need a new qualification.
  - Spend: reader container time on stored pages, reported in the reader job record (D51/D52).
- **Rehearsal 47956666477 (rolled back):**
  - 20 versions, 16 submissions, 16 jobs;
  - 1,161 fields_v1 items on ac3969b4bb6c;
  - 0 refused;
  - 15.7 s in all, at most 1.4 s a submission.
  - An earlier rehearsal with no time budget timed out at 60 versions (about 0.7 s a submission, mostly the calendar-references scan in the submit function), hence the run-seconds setting.
- **Merge order:** #2113 (s1818 offering hold, rebased on `20261213249100`, labelled), then S1-Build's #2114, then #2119.
- **Guards:** spec `cf-247-s1820-mapping-requalify-reads-contract` (4 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

- 8 Dec 2026 12:05 AEDT, S1-Build: s1807 (Pilot #2114) renumbered again, to `20261213250100`. Live head is now 249100, and 249200, 249300 and 250000 are open. Rehearsal 47957825243 passed: 50 re-admitted, 7 stay unverified. Merge order: after #2113, #2119 and #2117, and after COORD answers REBIND.

### 8 Dec 2026, S2-Dev-B: renumbered above the 250000 head; reserved range

- S2-Dev-B reserves migrations `20261213270000` to `20261213279999` (S2-Build holds 260000 to 269999).
- s1818 offering hold, Pilot #2113: `20261213249200` is now `20261213270100`.
- s1820 requalification reads, Pilot #2119: `20261213249300` is now `20261213270200`.
- The content is unchanged. The pre-flight passes above `20261213250000`, and both specs pass. The test register only names the spec files, so it does not change.

### 8 Dec 2026, S2-Dev-B: s1821 seven-digit CRICOS codes in the readers (COORD-20261208-435 item 1, reader side; COORD-20261208-441 item 4)

- **Pilot #2121, reader code only, no migration.** It is not labelled on its own. It goes into one reader build with S2-Build's part three (s1803, s1808). The container deploys only after COORD confirms.
- **fields-v1 (`ondemand.ts`, the edge engine and the container):**
  - A CRICOS course code is six digits and a letter, or seven digits, as reader rule `all.cricos_code_patterns` says. The database side (`security.cricos_code_ok_v1`) has used this since s1816.
  - The mapping's pattern, the cricos meta tag and the label window all use those forms.
  - A mapping may carry the rule's forms in `identity.cricos_code_forms`. Without them, the rule's seed is used.
- **page-text-v1 and page-meta-v1 default codes (`page-meta.ts`):**
  - A seven-digit code is read only next to a CRICOS label, because a bare seven-digit number is often a phone number or an ID.
  - Six digits and a letter are read anywhere, as before. A CRICOS provider code is never read.
- **Guards:** spec `cf-247-s1821-cricos-seven-digit-reader-contract` (3 tests). The 16 specs that import these modules pass (88 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1830 index for the academic-calendar lookup of job submission (DEVB-20261208-042)

- **Problem:** `public.svc_ondemand_submit_v1` looks up a job's academic calendars by `metadata->>'source_kind' = 'academic_calendar'` and the provider. No index served that lookup, so every submission scanned all of `pipeline.evidence_artifacts`: 296,646 rows to find 7, about 1.05 s a call.
- **Fix:** a partial index `pipeline.evidence_artifacts_calendar_provider_idx` on `metadata->>'provider_id'`, where the evidence is an academic calendar with a stored copy. Nothing else changes.
- **Release:** migration `20261213260000`, in S2-Build's reserved range 260000 to 269999.
- **Rehearsal (rolled back): 2 of 2 cases pass.** The lookup uses the index, and takes 1 ms instead of 1,050 ms.
- **Guard:** spec `cf-247-s1830-calendar-evidence-index-contract` (1 test).
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1830 renumbered; reader build e4963441dda6; s1831 page text of a stored PDF (COORD-20261208-446)

- **Reader build `e4963441dda6`:** deployed 8 Dec 2026 12:15 AEDT on COORD-20261208-446 ("GO: build and deploy the reader with s1803 + s1808 now").
  - Run 47960785750, Worker version 5a245236; keys not rotated.
  - Checks after deploy: an unsigned call 401, a wrong signature 401, another route 404.
  - It carries s1803 and s1808. S2-Dev-B's 7-digit CRICOS reader change (#2121) rides the next build.
- **s1830 correction:** s1830 was renumbered to migration `20261213280000` (Pilot #2122), above the 270100 head. Its record names 260000.
- **s1831, the fault:** page-text-v1 returned a stored PDF's raw bytes as text, for example an `original_file` capture. COORD found it through SPRINT-CAL on VU, Newcastle, Notre Dame, SCU and Federation.
- **s1831, the fix:** the reader container's `/page-text-v1` now reads a PDF as its text.
  - It reads page by page in reading order, after the hash check, at most 400 pages.
  - The text then goes through the same text preparation, codes and limits as any page, with format `pdf`.
  - Tables are proven only by pdf_tables, not here.
- **Verified in a real container build:** the reader preflight's smoke test now posts a generated PDF ("Session 1 commences 1 March 2027") and requires its text back. It passed on the branch.
- **Release:** reader code only, with no migration. It rides the next reader build, after COORD confirms.
- **Guard:** spec `cf-247-s1831-page-text-pdf-contract` (2 tests).
- **Not touched:** the consumer API (G3).

### 8 Dec 2026, S2-Dev-B: s1822 autoswitch settles attempts that cannot run on the confirmed build (COORD-20261208-445); s1818 offering hold live

- **The fault (found by S2-Adapters-2):**
  - Autoswitch skips every newer version of a module while the active version's attempt is open.
  - Active versions bound to the old reader build never finish a first cycle, because their runs refuse NOT_BOUND_TO_BUILD. So their attempts never settle, and versions qualified on the confirmed build never switch on.
- **s1822 (Pilot #2124), migration `20261213280100`:**
  - `security.mapping_autoswitch_unrunnable_v1(attempt)` gives the reason an open attempt settles as `superseded_unrunnable`. All four must hold:
    - its version is not bound to the confirmed intended reader build;
    - it wrote nothing since it was switched on (no `pilot_write_v1` receipt for its table and mapping version);
    - its first cycle is not measured;
    - a newer qualified or active version exists.
  - `security.mapping_autoswitch_tick_v1` settles such an attempt (guarded in-place edit), so the newer version is a candidate in the same tick.
  - The rollback guard is unchanged for a version that wrote anything.
- **Rehearsal 47962154697 (rolled back, the tick run by hand):**
  - 40 open attempts; 14 settled as superseded_unrunnable.
  - The tick then switched on 13 versions, refused 1 (Adelaide fees v19) and rolled back 0.
  - Switched on: Swinburne fees and intakes v24, Federation fees and intakes v17, JCU fees and intakes v16, USC fees v15, UTas fees v12, Bond intakes v10, CQU intakes v13, UOW intakes v20, VU intakes v19, VU Sydney intakes v12.
- **s1818 offering hold (Pilot #2113): LIVE.** Merged 01:10Z. Read-back: head `20261213270100`; `pipeline.course_offering_holds`, its three functions and the auto-release trigger are live; `courses.offering_hold_max` = 100; reader rule `all.offering_release_bases` is active.
- **Migration numbers:** the earlier entry's reserved range (270000 to 279999) is withdrawn. COORD agreed (COORD-20261208-445) that each lane takes the number just above the live head when it labels, with one migration PR labelled at a time. s1820 (#2119) is renumbered when it is labelled.
- **Guards:** spec `cf-247-s1822-autoswitch-superseded-unrunnable-contract` (2 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Dev-B: s1822 live (12 versions switched on); s1820 renumbered for labelling

- **s1822 (Pilot #2124): LIVE.** Merged 01:34Z.
  - Read-back: head `20261213280100`; `security.mapping_autoswitch_unrunnable_v1` is live, and the tick edit is in place.
  - The first live tick settled 14 attempts as superseded_unrunnable and switched on 12 versions:
    - Swinburne fees and intakes v24;
    - Federation fees and intakes v17;
    - JCU fees and intakes v16;
    - USC fees v15 and UTas fees v12;
    - Bond intakes v10 and CQU intakes v13;
    - VU intakes v19 and VU Sydney intakes v12.
  - 2 were refused `BOUND_TO_OTHER_BUILD: e4963441dda6`: Adelaide fees v19 and UOW intakes v22. Those versions were qualified on S2-Build's new reader build, which waits for COORD's confirmation, and they switch on once it is confirmed.
- **s1821 (Pilot #2121): merged** 01:37Z, rebased over s1808. It rides the next reader build with S2-Build's #2123.
- **s1820 (Pilot #2119):** renumbered `20261213270200` to `20261213280200`, just above the head, for labelling. The content is unchanged.

### 8 Dec 2026, S2-Build: reader build 938882a64e28 deployed (COORD-20261208-449)

- **Deployed:** 8 Dec 2026 about 12:52 AEDT, run 47965016038, Worker version b0e63712, keys not rotated. Checks after deploy: an unsigned call 401, a wrong signature 401, another route 404.
- **Contents:** main at 938882a. That is build e4963441dda6 (s1803 global qualifications; s1808 calendar-v1.2.0 and schema.org course data) plus:
  - s1831: page-text-v1 reads a stored PDF as its text (Pilot #2123);
  - s1821: fields-v1 and page-text-v1 read seven-digit CRICOS codes (S2-Dev-B, Pilot #2121).
- **Confirmation:** COORD to confirm 938882a64e28 in place of e4963441dda6, after S2-Dev-B's autoswitch (s1822, #2124) has run its first tick. `cycle.intended_reader_build` was still ac3969b4bb6c at deploy.

### 8 Dec 2026, S2-Dev-B: s1820 live; s1823 governed fee year relabel and fees year-disclaimer rule (COORD-20261208-448 item 1)

- **s1820 (Pilot #2119): LIVE.** Merged 01:54Z. Read-back:
  - head `20261213280200`;
  - `pipeline.mapping_requalify_reads` and `security.mapping_requalify_reads_v1` are live;
  - rollup target `mapping-requalify-reads` is live and catalogued.
- **s1823 (Pilot #2125), migration `20261213280300`.** Platform Admin decision, 8 Dec 2026 about 12:35 AEDT: "Relabel as 2026". UQ's 2027-labelled international fees are 2026 figures.
  - `security.course_fee_year_relabel_v1(fee_ids, to_year, evidence, reason, approved_by, apply)` previews or applies.
    - Each row must be active, carry another year, and have the evidence quote on its own stored page, with an AUD amount within `fees.year_relabel_quote_window` (700) characters after it.
    - Apply keeps the amount and evidence. It sets the year (and the year in `source_fee_key`), logs each row with its reverse, and records it in `pipeline.course_fee_year_relabels`.
    - At most `fees.year_relabel_max` (100) rows a call.
  - `security.course_fee_year_relabel_reverse_v1` puts the year back.
  - New fees reader rule `year_disclaimer_patterns`: a page whose printed text says its fee is not for the target year never proves that year, and the D74 fee read holds the row TARGET_YEAR_UNPROVED. Global value: none. UQ: "Fee information for {year} is not yet available".
- **Rehearsal 47966168046 (rolled back):**
  - 242 UQ rows in scope; all 242 eligible and relabelled to 2026; the reverse worked.
  - 5 rows became unverified through the existing identity gate: their page is bound on `exact_title`, which is not an allowed identity for UQ tuition. The live apply leaves them out, and COORD is told.
  - Separate finding: 35 of the 242 hold an amount that is half the printed annual figure. For example, 113389A holds 13,132 where the page prints AUD $26,264. The relabel changes only the year. The amounts are reported to COORD, and nothing is doubled.
- **Guards:** spec `cf-247-s1823-fee-year-relabel-contract` (2 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S1-Build: s1806 captures course pages in their international view (COORD-20261208-426 item 10; COORD-20261208-439)

- **Gap:** four universities declare how their international view is reached (mapping `page_view`). The capture could not use any of the four:

  | University | Declared view | Why it failed before |
  |---|---|---|
  | La Trobe | fragment `#/overview?studentType=int` (a client-side route) | `ondemand_page_capture_v2` dropped the fragment, and a plain read gets the domestic view |
  | UTS | cookie `student-type=international` | cookie names with "-" were refused |
  | Sydney | local storage `page-course-search.personalisation` | there was no way to set it |
  | Melbourne | query `residency=international` | the page shows the domestic view until it is rendered |

  The university-run fetch stage also captured every course page with no view at all.
- **What changed:**
  - `security.page_view_capture_v1(provider)` turns the declared view into a checked capture view. It uses the active mapping first, then qualified, then the newest draft. An unknown or malformed view gives none.
  - `security.ondemand_page_capture_view_v1` is `ondemand_page_capture_v2` plus the view. The view is kept on `pipeline.ondemand_crawls.request_view` (new column).
  - `workflow_stage_v1` (fetch) applies the view to course pages only. Guarded edit, md5 checked.
  - New setting `ondemand.view_wait_ms` (3,000 ms, range 0 to 30,000) on Settings › Pipeline settings.
- **ondemand-crawl v1.12.0:**
  - A cookie view is a direct read only, as before.
  - A fragment, local storage or query view is one rendered Firecrawl read. Local storage is set by one fixed script built from the checked key and value; no other script is ever sent.
  - A page that does not show the declared marker is refused INTERNATIONAL_VIEW_NOT_SHOWN and never stored.
  - robots.txt is read first, and a challenge is never accepted.
- **Release:** Pilot #2120, migration `20261213250200`.
- **Rehearsal 47958899480 (rolled back):** passed. The four views come out as declared; Newcastle, which declares none, gets none.
- **Guard:** spec `cf-247-s1806-international-view-capture-contract` (3 tests). Test register regenerated with every open PR's specs present: 1,545 specs and 6,583 tests.
- **Not touched:** the consumer API (G3). Nothing is dropped.
- **Deploy:** the edge function deploys on merge, so #2120 is labelled only after COORD confirms. It merges after s1807 (#2114, migration 250100).

### 8 Dec 2026, S1-Build: s1832 intake period aliases for Rule B (COORD-20261208-451, -453)

- **Gap:**
  - 40 UWA intake rows are refused RULE_B_PERIOD_NOT_IN_QUOTE (job 553ea1d5). The course page prints "Beginning of year" and "mid-year"; the approved 2027 calendar records "semester 1" and "semester 2".
  - Federation's approved calendar records "semester one" where course pages print "Semester 1".
  - Murdoch's teaching-periods page prints codes ("S1").
- **What changed:**
  - New provider reader rule `intakes.period_aliases` on Settings › Toolsets & limits › Reader rules.
    - Pairs are written "page phrase=calendar label" and matched both ways, exactly (case and repeated spaces ignored).
    - Empty by default, so nothing changes until a university's pairs are set as configuration.
    - `reader_rule_check_v1` refuses a pair without exactly one "=".
  - `d74_rule_b_v1` accepts a period when it, or one of its aliases, is printed in the quote. It then finds the start in the approved calendar under the period or its aliases.
    - The year still comes from the approved calendar and the date from Rule B: one start, the same date.
    - Guarded edits, md5 checked.
- **Release:** Pilot #2126, migration `20261213280300`, renumbered just above the head when labelled.
- **Rehearsal (rolled back, aliases set in the transaction):**

  | Case | Result |
  |---|---|
  | UWA Semester 1, "Beginning of year" | refused before; now OK, 22 Feb 2027 |
  | UWA Semester 2, "...mid-year" | OK, 19 Jul 2027 |
  | Semester 2 with only "Beginning of year" printed | still refused |
  | Federation Semester 1 against calendar "semester one" | OK, 1 Mar 2027 |
  | A wrong date | RULE_B_DATE_CONFLICT |

  Workflow rehearsal 47967047673 passed with the default (no aliases), which changes nothing.
- **Configuration once live (COORD):**
  - UWA `["beginning of year=semester 1","mid-year=semester 2"]`;
  - Federation `["semester 1=semester one"]`;
  - Murdoch, the pairs its calendar codes need (for example `"semester 1=s1"`).
- **Guard:** spec `cf-247-s1832-intake-period-aliases-contract` (2 tests). Test register regenerated with every open PR's specs present: 1,551 specs and 6,595 tests.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1823 live (UQ apply held); s1824 calendar recorder shapes and own-host calendar sources (COORD-20261208-448 item 2)

- **s1823 (Pilot #2125): LIVE.** Read-back:
  - head `20261213280300`;
  - the relabel and reverse functions and `pipeline.course_fee_year_relabels` are live;
  - the D74 fee read checks `fees.year_disclaimer_patterns`, with the UQ rule active.
  - **The UQ apply is HELD (0 rows applied).** SPRINT-D (SPRINT-D-1300) found that 113 of the 242 rows are proven for 2027 on pages recaptured today, and 31 are stale. S2-Dev-B waits for COORD and the Platform Admin to choose: relabel all, or relabel only the rows not re-proven after UQ v14 qualifies.
- **s1824 (Pilot #2127), migration `20261213280400`:** `security.calendar_decision_record_v1` gets a guarded edit (md5 `cca9371e…`, seven anchors).
  - **a. The start date:**
    - the first date after a start word that follows the label (reader rule `intakes.calendar_start_words`);
    - else the first date after the label that is not an orientation, enrolment, census or deadline date (reader rule `intakes.calendar_skip_words`);
    - else, for dates printed before the label as a range, the range's first date;
    - else the last date before the label.
  - **b. The year** may come from the stored page's title or the document's title (`page_title`).
  - **d. dd/mm/yyyy** dates are read as day, month, year.
  - **c.** New `security.calendar_fact_source_register_v1` registers a university's own calendar address as an `intake_calendar` fact source, on its own host only, logged (standing approval).
- **Rehearsals (rolled back):**
  - UWA "5 January – 26 March 2027 Trimester 1" is read as 5 January, and the range end is refused.
  - RMIT and UNSW quotes parse and then stop at the existing guards (a conflicting live calendar; no printed year).
  - Registration refuses a foreign host.
- **Guards:** spec `cf-247-s1824-calendar-recorder-contract` (2 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Build: s1832 a D74 read-back retries a value the website did not show yet (COORD-20261208-452 item 2)

- **Fault:** a D74 batch could wait in awaiting_readback for good.
  - A receipt validated before the website showed the new value is recorded as cannot_validate (consumer_not_showing).
  - `security.d74_validate_pending_v1` retried it only after a newer refresh acknowledgement.
  - When the acknowledgement came before the check, no newer one ever came. The batch, and the next batch of that field, stayed blocked.
  - Example: UOW intake batch 3ab98f80 was acknowledged at 01:17:14 and validated at 01:18:42. By 13:00 the website showed Spring 2027-07-26.
  - All 6 batches awaiting read-back were stuck this way.
- **Fix:** such a receipt is also validated again once `readback.consumer_retry_minutes` (10) have passed, up to `readback.consumer_retry_max` (6) validations.
  - The settings are new. They are named readback.*, so the validator and its qualified checksum are unchanged.
- **Release:** migration `20261213290000`.
- **Rehearsal (rolled back): 3 of 3 cases pass.**
  - UOW batch 3ab98f80 went to done, with 14 of 14 receipts valid.
  - The batches awaiting read-back went from 6 to 1.
- **Guard:** spec `cf-247-s1832-readback-consumer-retry-contract` (1 test).
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S1-Build: s1833 fee schedule route reads every qualified schedule source (COORD-20261208-455)

- **Defect (found by SPRINT-A):** `security.mapping_schedule_route_v1` returned passed false for every provider.
  - It read only `metadata.preview`, and none of the 13 qualified schedule sources has one: they were qualified before s1804.
  - Re-registering an existing source wrote nothing.
- **What changed:**
  - The route reads every qualified schedule source of the provider and takes the one with the most bound rows:
    - the source's preview, where it has one;
    - otherwise the reporting-year courses holding an active international tuition fee from that source (rows the schedule bound and admitted).
    - It passes at `mapping.schedule_only_min_rows`, and `bound_from` says which count was used.
  - `fee_schedule_source_register_v1` keeps the preview it computed on an existing qualification, logged as `fee_schedule_preview_refresh` with what it replaced.
- **Release:** Pilot #2130, migration `20261213280500`, renumbered just above the head when labelled.
- **Rolled-back read on live:**
  - 9 providers now pass:

    | Provider | Bound rows |
    |---|---|
    | CDU | 13 |
    | Deakin | 163 |
    | Federation | 34 |
    | Flinders | 18 |
    | QUT | 6 |
    | Swinburne | 31 |
    | Newcastle (2 sources) | 20 |
    | UNE | 90 |
    | WSU | 28 |

  - Melbourne (0), ACU (0) and TAFE Qld (2) pass once their schedule is re-registered and the preview is written.
  - CQU and CSU have no qualified schedule source yet: registering them writes the preview.
- **Guard:** spec `cf-247-s1833-schedule-route-bound-rows-contract` (2 tests). Test register regenerated with every open PR's specs present.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1833 fix to s1803, a global or unresolved qualification row records with an empty country list

- **Fault in s1803:** `public.svc_entry_matrix_record` wrote an explicit NULL into `catalogue.provider_qualification_requirements.applicable_countries` for every global or unresolved qualification row. That column is NOT NULL, with default `{}`.
  - So since s1803 went live (8 Dec 2026, 09:06 AEDT), recording an entry page that has such a row failed and rolled back whole.
  - Found on the CSU and Federation re-reads on build 938882a64e28 (COORD-20261208-450 item 6): CSU job 88c2408d had an unresolved IB row, and Federation job 39d64629 a "COUNTRY: Global" GCE row.
- **Fix:** those rows get an empty country list. Rows with printed countries are unchanged.
- **Release:** migration `20261213290100`.
- **Rehearsal (rolled back): 3 of 3 cases pass.** Both jobs record (recorded:layer4), and the new global and unresolved rows carry `{}`.
- **Guard:** spec `cf-247-s1833-qualification-countries-not-null-contract` (1 test).
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1824 live; s1825 sample check proves the fee year as admission does (COORD-20261208-430); s1826 fee identity from the row's own official page (COORD-20261208-452 item 1)

- **s1824 (Pilot #2127): LIVE.** Read-back:
  - head `20261213280400`;
  - the recorder edit is in place;
  - `security.calendar_fact_source_register_v1` is live;
  - both calendar reader rules are active.
- **s1825 (Pilot #2129), migration `20261213280500`:**
  - `security.mapping_sample_row_rule_v1` now proves a fee's year through `security.d74_year_source_v1` over `fees.year_sources`, as admission does. Before, it accepted only a year printed in the fee quote. Guarded edit.
  - Rehearsal: Adelaide job 96f77512 fees went from 0/20 to 20/20, passed.
  - UTS (`first_year` not in `fees.allowed_periods`) and Macquarie (its year is in the page-selector text) are rule values for COORD.
- **s1826 (Pilot #2131), migration `20261213280600`:**
  - Four JCU D74 rows (081132F, 074894M, 076291M, 085458G) were quarantined at the write by the table identity gate. Their pages are bound on `exact_title`, and the gate's proof never looked at the row's own evidence, the course's official page, where fields_v1 read the course's own CRICOS code.
  - New `security.fee_own_page_identity_v1`; the gate accepts that proof (guarded edit).
  - New `security.fee_identity_reverify_v1` puts unverified tuition rows back through the gates, logged with the reverse, at most `fees.identity_reverify_max` (100) a call. Nothing is deleted.
  - Rehearsal: the 4 JCU rows go active. Platform-wide, 155 of 438 unverified tuition rows carry the same proof; they wait for COORD's word.
- **Guards:** specs `cf-247-s1825-sample-rule-year-sources-contract` and `cf-247-s1826-fee-own-page-identity-contract` (2 tests each). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Dev-B: s1825 live; s1826 renumbered; s1827 withdrawn in favour of S2-Build's s1832

- **s1825 (Pilot #2129): LIVE.** Head `20261213280500` at merge. The sample check calls `security.d74_year_source_v1`.
- **s1826 (Pilot #2131):** renumbered from `20261213280600` to `20261213290300`, above the new head `20261213290100`. The content is unchanged.
  - It re-verifies no row by itself.
  - The 4 JCU rows stay unverified. Their quotes include the student services and amenities fee (S1BUILD-20261208-029/030), so they wait for S1-Build's `fees.bundled_charge_patterns` rule.
- **s1827 (Pilot #2133): closed, never merged.** S2-Build's s1832 (Pilot #2128) fixes the same stuck read-back and came first, so the readback fix is recorded under s1832.
  - The branch `s2-devb-s1827-readback-retry` could not be deleted from this session: the proxy refuses branch deletion (HTTP 403). It needs deleting by someone with repository access.
- **Lesson for every lane:** a new pipeline setting named `validator.*` changes `security.pilot_write_validator_md5_v1`. That makes the validator qualification stale and stops every D74 read-back and the autoswitch.

### 8 Dec 2026, S2-Dev-B: s1826 live; s1829 (P0) short-course fees keep the annual basis (COORD-20261208-460); s1828 course-code identity (COORD-20261208-452 item 3)

- **s1826 (Pilot #2131): LIVE.** `security.fee_own_page_identity_v1` and `security.fee_identity_reverify_v1` are live, and the gate edit is in place. No row has been re-verified: the JCU rows wait for the bundled-charge rule, and the 155 wait for COORD.
- **s1829 (Pilot #2137), migration `20261213290500`, P0** (found by SPRINT-D):
  - `security.fee_annualise_v1` no longer stores an annual or first-year fee on a course shorter than a year as basis `total`. The printed annual amount keeps its annual basis, never multiplied.
  - `security.d74_fee_proofs_v1`: a supersede across bases (a live course total against an annual reading) is `FEE_BASIS_CONFLICT`, held for a person.
  - New `security.fee_short_course_basis_correct_v1` (preview and apply, logged with the reverse, at most `fees.basis_correct_max` (50) a call):
    - it puts back the row a wrong supersede replaced and retires the wrong row;
    - it holds a new wrong row as unverified.
  - Rehearsal 47976494450 (rolled back), on the 18 live rows: 9 UQ put back (037400A back to $14,200 total) and 9 held (ANU 1, Curtin 6, QUT 1, USC 1); 0 remain active.
- **s1828 (Pilot #2134):** renumbered to `20261213290600` (S2-Build's s1832 took `20261213290400`).
  - `security.d74_course_pages_v1` also identifies a page with no printed CRICOS by the university's own course code. This applies only where the job's mapping declares `identity.rule = course_code`, and only on an exact code shared with one active course's official link.
  - Rehearsal, CQU job 87b79679: 57/57 unchanged with CRICOS printed; 52/57 with the CRICOS readings removed.
- **s1832 (S2-Build, Pilot #2128)** is live at `20261213290400`, and the stuck read-back fix is recorded there.
- **Guards:** specs `cf-247-s1829-short-course-fee-basis-contract` and `cf-247-s1828-d74-course-code-identity-contract` (2 tests each). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Build: s1834, the 40 VU 2027 fees worked out from a per-session fee are labelled derived in website v2 and v3 (G3 approved change)

- **Approval:** Platform Admin, 08 Dec 2026 12:58 and 13:45 AEDT (COORD chat; COORD-20261208-454/458). The migration carries the approval line and re-takes the consumer API baseline (`security.consumer_api_rebaseline_v1`).
- **What changes:** the 40 VU 2027 fees loaded on 3 Dec 2026 from the university's 2027 international schedule were worked out from a printed per-session fee. Their amounts are unchanged; they now return `annual_is_derived = true`.
  - 36 are "per-session fee x 2 sessions = indicative annual fee" (for example Master 042907J: A$18,500 x 2 = A$37,000).
  - 4 are one-session courses, "per-session fee = whole-course fee" (fee ids 6d2b96d7, 6973cf28, 6057f34c, baf12763). Their basis stays `course_total` and `annual_amount` stays null; the flag is true because the amount was worked out from a per-session fee.
- **How:**
  - New table `catalogue.course_fee_derivations`: the approved list of derived fees, each with its rule, the printed per-session amount, the number of sessions, its evidence and the approval. The migration stops unless exactly the 40 VU rows load, each amount = per-session amount x sessions.
  - New function `security.fee_is_derived_v1(course, amount, year)`.
  - `api.website_v2_tuition` and `public.website_edge_course_search_v1`: `annual_is_derived` = the existing course_total rule OR a derivation row. Value logic only: no field is added, renamed, retyped or removed. Website v3 reads both through v2, so it carries the same value. Edge functions unchanged.
- **No other provider is labelled.** Semester-only fees elsewhere (VU Sydney/Brisbane, Avondale) are not touched.
- **Release:** migration `20261213290500`.
- **Rehearsal (rolled back): 5 of 5 cases pass.** 40 rows (36 x 2, 4 x 1); v2 and v3 course and the search item labelled; a UOW fee not labelled; the tuition keys unchanged.
- **Developer guides:** Website API v2 reissued as issue 9 (section 7.8 and section 13); Website API v3 section 13 line.
- **Guard:** spec `cf-247-s1834-vu-derived-fee-label-contract` (4 tests). s57, the website v2 contract and the institution-type contract pass.
- **Correction to the s1832 record:** s1832 (D74 read-back consumer retry) was renumbered to migration `20261213290400` (above the head 20261213290300) before it entered the gate; the earlier record said `20261213290000`.

### 8 Dec 2026, S1-Build: s1840 qualification sample check reads the rules of the version under test (COORD-20261208-459)

- **Defect:** the qualification sample check (`security.mapping_sample_row_rule_v1`) read the fees reader rules of the **active** fees mapping, not of the version being qualified.
  - `security.reader_rule_v1` takes its middle step from the active mapping's rules block.
  - So a version that brings its own rules was checked against the global rules. SCU v9 to v14 and Adelaide University v17 to v19 carry `rules.fees.year_sources = ["quote", "url_path"]`, and were held `target_year_unproved`.
  - Admission reads the same rules once the version is active, so the two disagreed.
- **What changed (live on deploy):**
  - New `security.reader_rule_in_mapping_v1(provider, mapping, field, key, default)`: the same order as `reader_rule_v1` (provider row, then that mapping's rules block, then the global row, then the default). With no mapping it is exactly `reader_rule_v1`.
  - New `security.mapping_sample_row_rule_v2(..., mapping)`: built from v1's live definition. It reads all five fees rules for the version under test, and applies `fees.year_disclaimer_patterns` as admission does.
  - `uni_adapter_mapping_qualify_v2` calls it with the version's own mapping; the requalification fingerprint compares v2.
  - v1 is marked retiring in the component register; no caller is left.
- **Release:** Pilot #2136, migration `20261213290500`, renumbered just above the head when labelled. Rehearsal run 47976542736 passed.
- **Rolled-back read on live (fees sample rows):**

  | Version | Before | After |
  |---|---|---|
  | Adelaide University v19 | held | Passes, 20 of 20 |
  | SCU v14 | 0 of 18, year unproved | Year proved. Still held 18 `aud_value_not_in_quote`: the mapping's fee quote is the "International snapshot" block with no dollar figure (a mapping fix) |
  | UTS v7 | 5 `fee_basis_unproved` | Unchanged; a rule value. With `rules.fees.allowed_periods` = year, annual, first_year on the version: passes, 5 of 5 |
  | Macquarie v17 | 7 year unproved | Unchanged. The year is printed only in the international view picker ("looking to start my course in 2027", about character 2,230), so no current year source proves it. COORD to decide |

- **Guard:** spec `cf-247-s1840-sample-rule-version-under-test-contract` (3 tests). Test register regenerated with every open PR's specs present.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1836, two opt-in entry-table mapping keys (CDU joined qualifications, CSU link label); s1834 number correction

- **Why:** the CDU re-read of 7 Dec gave India's State Boards (Punjab & Haryana 75, Other State Boards 65) and Nepal's NEB Year 12 (GPA 2.6) and pre-2018 HSC (65%) as two joined rows. The AER decision adapter rightly held them (joined_qualifications). Meanwhile the four clean 24 Nov rows had been superseded, so CDU has had no active Nepal row since 7 Dec 21:29. CSU's panel has a link label ("View comprehensive entry requirements table") that is not a qualification.
- **What:** two keys for `aer-table-map-v1` mappings. They are off unless a mapping sets them; a mapping without them reads exactly as before.
  - `split_labelled_sentences`: a cell is also split where a sentence ends and the next opens "Label:", only when each part prints its own minimum. A sentence with no minimum stays with the part before it. Each part is the page's own words.
  - `skip_text_contains`: a row label, cell, piece or panel line holding a listed phrase is dropped as `label_not_qualification`, never a row.
- **Release:** reader code only (`supabase/functions/coverage-sweep/aer-table-map.ts`, used by the reader container). It deploys only with COORD's reader-build confirmation. No migration, nothing in the consumer API.
- **Next:** CDU and CSU mapping versions as drafts for S1-English-Entry's review; re-reads on the new build after COORD's go.
- **Guard:** spec `cf-247-s1836-aer-split-skip-contract` (5 tests): the CDU table gives five rows that pass the page check, and reads as before without the key; CSU's link label is dropped.
- **Correction to the s1834 record:** s1834 (VU derived fee label) went live as migration `20261213290600`, not 290500 (s1829 took 290500).

### 8 Dec 2026, S2-Dev-B: s1829 live and the 18 short-course rows corrected; s1830 carry-forward re-qualifies changed versions (COORD-20261208-463)

- **s1829 (Pilot #2137): LIVE.** Read-back:
  - head `20261213290500`;
  - `security.fee_annualise_v1(28400, 'year', null, 0.5)` gives `{annual, 28400}`;
  - `d74_fee_proofs_v1` returns `FEE_BASIS_CONFLICT`.
  - **Correction applied (COORD-20261208-460, after the preview in DEVB-20261208-055):** 18 rows, 18 events logged with the reverse.
    - 9 UQ rows put back: the earlier course totals are active again (037400A $14,200 total), and the wrong rows are inactive.
    - 9 new wrong rows held as unverified: ANU 118565E; Curtin 014167F, 018030B, 051616A, 074652G, 107665C, 114119D; QUT 0101555; USC 081795M.
    - 0 such rows remain active.
- **s1830 (Pilot #2138), migration `20261213290700`:** at 14:07 only 2 of 27 universities' active versions were on build 938882a64e28.
  - Cause (a): 145 versions had items not yet read on the new build. Requalify reads takes 20 an hour; a run by hand at 14:30 submitted the rest (135 jobs, 12,606 items).
  - Cause (b): 15 versions read differently on the new build and were only reported.
  - The carry-forward now re-qualifies such a version on the one job that read every sampled item, with the same row rule (`sample_only`). It runs once per version and job, at most `batch.mapping_auto_requalify` (3) a run, logged. Guarded edit.
  - Rehearsal: 14 carried, and 3 re-qualified with intakes saved.
- **s1828 (Pilot #2134):** renumbered to `20261213290800` (S2-Build's s1834 took `20261213290600`).
- **Guards:** spec `cf-247-s1830-carry-forward-auto-requalify-contract` (2 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Dev-B: s1830 and s1828 renumbered

- s1830 (Pilot #2138): `20261213290700` is now `20261213290900`. S1-Build's s1840 (#2136) took `20261213290700`.
- s1828 (Pilot #2134): `20261213290800` is now `20261213291000`.
- The content is unchanged. Both pass the pre-flight above `20261213290700`, and the md5 guards still match the live functions.

### 8 Dec 2026, S2-Dev-B: s1830 live; UQ fee relabel applied (93 rows)

- **s1830 (Pilot #2138): LIVE.** Head `20261213290900`; the carry-forward re-qualification is in place. With the reads submitted at 14:30, 28 universities now hold a module qualification for their active version on build 938882a64e28 (2 at 14:07).
- **UQ relabel applied** (COORD-20261208-457/460; Platform Admin 8 Dec 2026 about 12:35, "relabel as 2026"):
  - 93 rows moved from 2027 to 2026 with amounts unchanged. Each was proved by the stored page's sentence ("Fee information for 2027 is not yet available. Fee information displayed is for 2026.") with the AUD amount within 700 characters after it.
  - 93 rows were recorded in `pipeline.course_fee_year_relabels` and 93 events logged, each with its reverse. All 93 are active as 2026.
  - Excluded:
    - the 144 rows re-proven for 2027 on job a4eec3cc (SPRINT-D);
    - 5 rows the identity gate would quarantine (bound on `exact_title`, with no own-page proof).
- **s1828 (Pilot #2134), `20261213291000`:** labelled.

### 8 Dec 2026, S1-Build: s1843 English minimums kept per band (S1ENG-20261208-057 E1)

- **Defect:**
  - The named IELTS block already reads each band from the words naming it. For VU 080229E it gives overall 7.0; reading, listening and speaking 7.0; writing 6.5.
  - But the D74 English proof answered only the overall and the lowest band, and the D74 batch wrote that lowest band into all four bands. VU would have been written as 7.0 with every band 6.5.
  - The "already filled" comparison also used the lowest band. So a live row with per-band values looked different, and was marked to be replaced (in place) by the collapsed values.
  - No such replacement has been written yet. Adelaide's 223 rows marked that way were held, because their evidence is not bound.
- **What changed (live on deploy):**
  - The reader rule `english.band_detail` accepts `per_band` beside `lowest_only`.
  - New `security.d74_english_proofs_v2`, built from v1's live definition. It carries the four bands as printed.
    - `lowest_only` now holds a block whose bands differ (`IELTS_BANDS_DIFFER`) and writes nothing.
    - `per_band` writes the bands as printed.
  - New `security.d74_english_on_filled_v2` compares the four bands; v1 is retiring.
  - `d74_english_proofs_v1` answers from v2 with the same columns. `d74_english_batch_v1` reads v2 and writes the proved bands.
- **Release:** Pilot #2141, migration `20261213291400`, renumbered just above the head when labelled.
- **Rolled-back rehearsal on live:** the migration ran to the end.
  - Adelaide's current job: 221 rows still differ from the live row in the overall or the bands; 2 are now held `IELTS_BANDS_DIFFER`; 3 are already filled; 9 are not bound to their course.
  - No live row is changed by the migration itself.
- **Next (E1 part two):** PTE, TOEFL and OET per band.
- **Renumbered:** my intake period aliases and fee schedule route changes are now s1841 (`20261213291200`, Pilot #2126) and s1842 (`20261213291300`, Pilot #2130). S2-Build's live s1832 and s1833 took the earlier numbers.
- **Guard:** spec `cf-247-s1843-english-per-band-contract` (3 tests). Test register regenerated with every open PR's specs present, including S1-Portal's s1845.
- **Not touched:** the consumer API (G3); `catalogue.course_english_requirements` keeps its shape. Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1828 live; s1831 official course link admission (COORD-20261208-441 item 3, GOLD2)

- **s1828 (Pilot #2134): LIVE.** Head `20261213291000`. `security.d74_course_pages_v1` identifies by the university's own course code where the mapping declares it.
- **s1831 (Pilot #2142), migration `20261213291500`:** `security.official_link_admit_v1` admits a course's official link from a stored page of the university's own site captured for that course.
  - **Proofs** come from new reader rule `all.official_link_bases`: printed CRICOS naming only this course; the university's own course code held only by this course; or an exact unique title.
  - **Never admitted:** a domestic view, another host, or a previously used address.
  - **Partial titles** go to Layer 4 (`official_course_link`).
  - **Receipts:** each link carries a `pilot_write_v1` receipt, so downstream work is queued.
  - **Scheduling:** rollup target `official-link-admit` (hourly, catalogued); `batch.official_link_admit` (100).
- **Rehearsal (rolled back):** 0 admitted, 3 to Layer 4.
  - 519 linkless courses have a stored page of their own.
  - The 39 that print their own CRICOS are at addresses already retired by S2-Links.
  - The remaining link gaps (Newcastle, Monash, Melbourne, RMIT, Curtin) need newly captured pages, which this job then admits automatically.
- **Guards:** spec `cf-247-s1831-official-link-admit-contract` (2 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Dev-B: s1831 live; carry-forward status

- **s1831 (Pilot #2142): LIVE.** Read-back:
  - head `20261213291500`;
  - `security.official_link_admit_v1` is live;
  - rollup target `official-link-admit` is live and catalogued (`37 * * * *`);
  - the global bases are `cricos_code`, `adapter_code`, `exact_title`.
- **Carry-forward (s1819 and s1830):** 33 universities now hold a module qualification for their active version on build 938882a64e28 (2 at 14:07). 6 versions have been re-qualified automatically.

### 8 Dec 2026, S1-Build: s1844 PTE, TOEFL iBT and OET minimums per band (S1ENG-20261208-057 E1 part two)

- **Gap:** no reader read PTE, TOEFL iBT or OET minimums, so D74 proved and wrote IELTS only.
- **What changed (live on deploy; a university opts in through its `english.tests` reader rule, which is IELTS only today):**
  - New reader `security.english_test_named_block_v1`. It reads each band from the words naming it, or from a rule stated for every band. OET has no overall score, so its four bands make it complete. Wording such as "PTE preparation course" is ignored.
  - Each test's score range is a reader rule:
    - `english.pte_range` 10 to 90;
    - `english.toefl_ibt_range` 0 to 120;
    - `english.toefl_ibt_band_range` 0 to 30;
    - `english.oet_range` 0 to 500.
  - D74 proves each named test with the same checks as IELTS, plus the score range. Under `lowest_only`, bands that differ are held.
  - D74 writes one row per course and test (an insert, or an in-place update with the old values kept), each with a receipt. It runs in the same tick when no IELTS row is pending.
  - The register now marks `d74_english_on_filled_v1` as retiring.
- **Release:** Pilot #2143, migration `20261213292100`. Rehearsal run 47993125168 passed.
  - On VU's 166-page job the reader found complete blocks for PTE 7, TOEFL iBT 5 and OET 2.
  - Partial blocks (held, nothing guessed): PTE 1, TOEFL iBT 3.
- **Correction:** s1843 went live as `20261213291600`, not `20261213291400`.
- **Guard:** spec `cf-247-s1844-english-other-tests-per-band-contract` (4 tests). Test register regenerated with every open PR's specs present.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S1-Build: s1844 live; s1846 English year source "not_required" (S1ENG-20261208-057 E2)

- **s1844 is live** (Pilot #2143, merged 16:29, head `20261213292100`). Read back:
  - the reader, the proof and the writer for PTE, TOEFL iBT and OET exist;
  - the four score-range rules are seeded;
  - the IELTS batch runs the other tests when no IELTS row is pending;
  - `d74_english_on_filled_v1` is retiring.
- **s1846 gap:** English requirements carry no edition year. The year is proven on 0 of 166 VU, 0 of 100 UNE and 0 of 20 USyd pages, so every English proof stopped at "year unproved".
- **What changed (live on deploy; a university opts in through `english.year_sources`, which is `url_path` today):**
  - `english.year_sources` accepts `not_required`, for English only. Fees, intakes and the shared year-source function are unchanged.
  - The IELTS proof and the PTE, TOEFL iBT and OET proof then skip only the year check.
  - `english.tests` accepts "TOEFL" as well as "TOEFL_IBT".
- **Release:** Pilot #2144, migration `20261213292200`. Rehearsal run 47995514822 passed.
- **Guard:** spec `cf-247-s1846-english-year-not-required-contract` (2 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: 91 unverified tuition rows re-verified; s1850 service correction route and undated intake retirement (COORD-20261208-467)

- **Re-verify (COORD-20261208-467 a: yes):** `security.fee_identity_reverify_v1` was run on the unverified tuition rows with own-page CRICOS proof.
  - 116 were eligible. Skipped:
    - 46 rows whose page shows a bundled-charge wording (amenities or SSAF) within 300 characters of the amount;
    - the 4 JCU rows;
    - the 10 s1829-held or basis-total rows.
  - 91 went active through the gates; 25 stayed unverified (refused by the year or identity gates). Each was logged with its reverse.
- **s1850 (Pilot #2143), migration `20261213292200`:**
  - `security.course_fact_correct_v1` (with a reverse) corrects `open_to_international`, `stale_twin_hold` and `not_accepting` from a stored own-site page that prints the quote, recording the pilot actor and the approval.
  - `campus_off` is refused because it would delete rows in `catalogue.course_campuses` (it needs a paste file).
  - `security.intake_undated_retire_v1` retires an undated intake only beside a dated same-month intake in the reporting year. Preview first, logged, at most 500 a call.
  - Rehearsal: 2,611 undated intakes are eligible for 2027, with 0 courses left without an intake; the stale twin and not-accepting holds worked, and their reverses worked.
- **Guards:** spec `cf-247-s1850-service-corrections-contract` (3 tests). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Dev-B: paste file for the campus unlinks (COORD-20261208-475)

- **Pending paste file:** `docs/paste/PASTE-20261208-feedback-campus-unlink.sql`, md5 `bd29656137c895da39f2cbc1e606ca78`. It is listed in `docs/paste/README.md`.
- **What it does:** removes 9 `catalogue.course_campuses` rows that the universities' own pages say are not offered:
  - UNE 008620G, 113710H and 047297A lose the Parramatta campuses and keep Armidale;
  - VU 042907J loses Footscray Nicholson and keeps City Tower.
- **Safety:**
  - It stops unless exactly those 9 rows exist and every course keeps a campus.
  - Each row is backed up into `pipeline.paste_20261208_campus_unlink_backup` first, and the file has an undo block.
  - It prints a before and after count.
- **Who runs it:** the Platform Admin. It is a delete, so the governed route `security.course_fact_correct_v1` refuses it (`HELD:NEEDS_DELETE`).
- **Correction:** the previous S2-Dev-B entry names s1850 as Pilot #2143; it is Pilot #2145.

### 8 Dec 2026, S1-Build: s1846 live; s1847 entry statement "pathway not offered" (COORD-20261208-472 item 3, S1ENG-057 E7)

- **s1846 is live** (Pilot #2144, merged 16:46, head `20261213292200`). Read back:
  - `english.year_sources` accepts `not_required`; fees is unchanged;
  - both English proofs skip only the year check when it is named;
  - the shared year-source function is unchanged.
- **s1847 need:** Federation's own country guide prints, for India and Nepal, "Higher Education Diploma Entry: Diploma pathway is not available." For its 6 Diplomas and 1 Advanced Diploma that is a true answer, but it could only be recorded as a missing minimum.
- **What changed (live on deploy):**
  - New table `catalogue.provider_entry_scope_statements`: a university's statement scoped to a student country and study levels (kind `pathway_not_offered`). It sits beside s1803's statements, which are unchanged.
  - `security.aer_entry_scope_statement_v1` records one from a stored copy. It is active only when:
    - the copy is on the university's own page;
    - the quote is in the stored text;
    - the quote holds a statement word (new setting `aer.pathway_statement_words`);
    - the quote names the country.
    Otherwise it is proposed. An earlier one is superseded, never deleted.
  - `security.course_entry_statement_v1(course, country)` reads it per course: "Not offered to students from India", with the quote and source.
  - Federation India and Nepal are recorded for Diploma and Advanced Diploma. No other level reads them.
- **Release:** Pilot #2146, migration `20261213292300`. Rehearsal run 47998417741 passed.
- **Guard:** spec `cf-247-s1847-entry-pathway-not-offered-contract` (3 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1847, the s1836 entry-table keys corrected after the first live re-reads (CDU, CSU)

- **Build ab1854077cc9 deployed** (COORD go 16:46), carrying s1836. CDU v2 (split_labelled_sentences) and CSU v2 (skip_text_contains) mappings saved as trial drafts. CDU re-read after the governed re-queue (admin_entry_matrix_reread; the approved run is never re-recorded).
- **What the re-reads showed:**
  - CDU: the split worked (India Punjab & Haryana 75 and Other State Boards 65; Nepal NEB 2.6 and pre-2018 HSC 65 each a row), but each row's qualification name was the whole printed piece (over 90 characters), so the AER decision adapter's one-qualification rule held them.
  - CSU: the skipped link line was named label_not_qualification, which both the reader's completeness check and D-R3 count as a lost row; and Hong Kong, IB, Malaysia and Singapore, whose panels print only that link, became panel_without_lines. D-R3 refused the read.
- **Fix (still opt-in, only under the s1836 keys):**
  - A split piece printed "Label: Minimum ..." is named by its label, as the 24 Nov reading named these rows.
  - A skipped line is no_minimum_published (it prints no minimum; both gates already treat that as nothing lost), marked skip: skip_text_contains, and still counts as a line of its panel.
- **Release:** reader code only; deploys with the next reader build (COORD confirmation).
- **Guard:** spec `cf-247-s1847-aer-skip-name-contract` (3 tests); `cf-247-s1836-aer-split-skip-contract` updated to the new names and reason (still 5 tests).

### 8 Dec 2026, S2-Dev-B: s1850 renumbered

- s1850 (Pilot #2145): `20261213292200` is now `20261213292500`. S1-Build's s1846 took `20261213292200`, and s1847 holds `20261213292300`.
- The content is unchanged. It passes the pre-flight and stays labelled.

### 8 Dec 2026, S2-Dev-B: changes not shown on the website (FBC-20261208-051); s1851 republish

- **Cause:** Federation 121141C's re-verified fee was active but not shown. The governed tools (fee re-verify, UQ relabel, short-course correction) changed catalogue rows without asking for a republish.
- **Fixed now:** the 226 courses those tools touched today were republished at 17:25 AEDT (requested, acknowledged and head advanced for all 226).
- **s1851 (Pilot #2149), migration `20261213292600`:** guarded edits, so that fee re-verify, relabel (and its reverse), short-course correction and official link admission each republish the courses they change.
- **s1850 (Pilot #2145):** also republishes after every correction and every undated-intake batch.
- **Guards:** spec `cf-247-s1851-governed-tools-republish-contract` (1 test). The test register is regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped or deleted.

### 8 Dec 2026, S2-Dev-B: s1850 live and applied (COORD-20261208-467/475)

- **s1850 (Pilot #2145): LIVE.** Head `20261213292500`. The correction route, the undated intake retirement and the republish are in place.
- **Undated intakes retired:**
  - 2,667 rows at 1,612 courses, in six batches. Each row has a dated 2027 intake in the same month.
  - 0 courses were left without an active intake; 0 remain eligible. Each row is logged with its reverse, and the courses were republished.
- **Corrections** (actor `claude_session`, approved_ref "Platform Admin 08 Dec 2026 (COORD-467)"), each logged with its reverse and republished:
  - **9 stale twins:** the official link was retired and the course suspended. RMIT 079795G (FB-10B.C13-01); UQ 001960K (FB-11A.C08-03); USyd 074088G, 087981E, 057888F, 000674B, 064107D, 031911D (FB-11C); Swinburne 088405G.
  - **3 not accepting applications:** the offering is held. VU 105070B (FB-10D.C12-01), 103278B (FB-10D.C14-01), 105071A (FB-10D.C11-02).
  - **1 open to international students set to false:** Swinburne 063365E (FB-10E.C04-01).
- **Campus unlinks:** pending the Platform Admin's paste file `PASTE-20261208-feedback-campus-unlink.sql`.
- **s1851 (Pilot #2149):** labelled.

### 8 Dec 2026, S2-Dev-B: s1851 renumbered

- s1851 (Pilot #2149): `20261213292600` is now `20261213292800`, above S1-Build's `20261213292700`.
- The first run failed test-evidence because a production-parity run was missing; the suite itself passed 6495 of 6495. The content is unchanged.

### 8 Dec 2026, S1-Build: s1847 live; s1856 English source "provider_document" (S1ENG-20261208-057 E3)

- **s1847 is live** (Pilot #2146, merged 17:58, head `20261213292700`). Read back:
  - 2 active Federation statements, for India and Nepal;
  - `course_entry_statement_v1` answers for exactly 6 Diploma courses and 1 Advanced Diploma course, and no other level.
  - S2-Build's entry-table key corrections (Pilot #2147) also used the number s1847; they are recorded as s1847b.
- **s1846 confirmed on live data:** VU 080229E and 105376F now hold IELTS 7.0 (R/L/S 7.0, W 6.5), PTE 63 (58/59/60/76), TOEFL iBT 91 (22/22/23/24) and OET (L/W 350, R/S 360). Read back by S1-English-Entry.
- **s1856 gap:** some universities print English requirements in their own document, not on each course page. USyd's English language proficiency tables print the course title(s), then "IELTS: ...".
- **What changed (live on deploy; a university opts in through `english.sources`):**
  - `english.sources` accepts `provider_document`.
  - New reader rule `english.document_title_starts` splits titles the document prints run together.
  - Each title is matched to a course by exact unique title only. A title that matches no course, or more than one, is held.
  - The same checks apply as for a course page (bands as printed, year rule, "already filled").
  - On request, `security.english_document_admit_v1` writes one IELTS row per course, each with a receipt, in a D74 batch.
  - USyd's live document: 32 title rows, 30 complete IELTS blocks, 18 titles matched to exactly one course.
  - UNE's annex groups courses under headings, so a person must confirm its scope; this change does not read it.
- **Release:** Pilot #2150, migration `20261213292900`. Rehearsal run 48007215378 passed.
- **Guard:** spec `cf-247-s1856-english-provider-document-contract` (3 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### S1-Build s1859, 8 Dec 2026 19:45 AEDT: cents amounts read the same in the qualification sample and the fee schedule apply (Pilot PR #2156, open)

- With S2-Build s1861 (#2154): an amount printed with cents ("$34,432.50" for 34432.5) is accepted by `security.mapping_sample_row_rule_v2` (md5 guard 9e82b47e) and `public.svc_fee_schedule_apply_verified_v1` (md5 guard 3320ad55), as admission accepts it. A whole amount keeps "34432" or "34432.00"; "34432.55" stays refused.
- Migration `20261213293400_cf247_s1859_cents_in_sample_and_schedule.sql`; spec `tests/uat/cf-247-s1859-cents-in-sample-and-schedule-contract.spec.mjs`. Rehearsal 48019431958 passed (rolled back).
- Queue: labelled after #2153 (s1858), #2151 (s1857) and #2150 (s1856), renumbered above main at labelling. Blocked with them on the admin Worker check (studysearch-admin).

### 8 Dec 2026, S1-Build: s1857 a re-read keeps unmatched proposals; a plain Approve keeps countries the reading leaves out (S1ENG-057 E8, COORD-20261208-481)

- **Found:** CDU's four clean proposals from 24 Nov were superseded on 7 Dec by a re-read, because it "gives this country again":
  - Punjab & Haryana 75;
  - Other State Boards 65;
  - NEB Year 12 GPA 2.6;
  - Nepal HSC pre-2018 65%.
  The re-read gave each pair as one joined row, which the AER decision adapter then held. The four were proposals, never active.
- **What changed (COORD: "both"; live on deploy):**
  - **(a)** A re-read supersedes an earlier proposal only when the new reading carries the same qualification for that country (the same identity, or the same qualification name). Otherwise the proposal is kept on the new item as an earlier reading's row.
  - **(b)** A plain Approve supersedes active rows only in countries the approved reading carries. A country it leaves out keeps its active rows, as Approve except already did.
- **Release:** Pilot #2151, migration `20261213293000`. Rehearsal run 48009873759 passed. No row is changed by the migration.
- **CDU's four rows:** S2-Build's s1847b names the split rows by their labels. The next CDU re-read on its v2 mapping should therefore carry the four as clean rows. If any is held for a person, it goes on the Platform Admin's Layer 4 list with its quote (COORD-481).
- **Guard:** spec `cf-247-s1857-reread-keeps-unmatched-contract` (3 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S1-Build: s1858 English band lists read band by band (S1ENG-20261208-078)

- **Defect (found in S1-English-Entry's preview; nothing wrong was written):**
  - VU 042907J prints "Overall score of 7.0 (with no band less than 6.5 in Reading & Writing and 7.5 in Speaking & Listening)".
  - The IELTS reader did not read a value given for a list of bands joined by "&". The rule "no band less than 6.5" then filled all four bands with 6.5.
  - The page says R 6.5, W 6.5, S 7.5, L 7.5.
- **Fix (live on deploy):**
  - "N in <band> & <band>" and "N in <band>, <band> and <band>" give N to each band listed, before the every-band rule fills what is missing.
  - The PTE, TOEFL and OET reader accepts "&" in its band lists too.
  - The read-back checks 042907J's wording, and checks that VU 080229E is unchanged.
- **Release:** Pilot #2153, migration `20261213293300`. Rehearsal run 48016006087 passed.
- **Guard:** spec `cf-247-s1858-band-lists-contract` (2 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Build: s1861, the D74 fee proof accepts cents printed with a trailing zero (and s1847b naming)

- **Cause:** `security.d74_fee_proofs_v1` held the amount as 34432.5 (trim_scale), so its pattern was "34432[.]5([.]00)?(?![0-9.])". The printed "$34,432.50" failed on its trailing 0, and the row was refused as AUD_VALUE_NOT_IN_QUOTE (Swinburne 061755G, evidence e9d439e5; FB-FIX-A-1505 B1, COORD 8 Dec 16:46 item 4).
- **Fix:** an amount with cents also accepts a trailing zero; a whole amount keeps "34432" or "34432.00". A guarded one-place edit (md5 0cf302f0 pre-check). The function is not part of the read-back validator fingerprint.
- **Not edited (other lanes, flagged to COORD):** the same pattern is in `security.mapping_sample_row_rule_v2` (sample check), the retiring v1, and `public.svc_fee_schedule_apply_verified_v1`.
- **Release:** migration `20261213293500` (renumbered above the head at labelling if needed).
- **Rehearsal (rolled back): 3 of 3 cases pass.** 061755G now proves (ROW_SUPERSEDES); no whole amount in the job is newly refused; pattern cases.
- **Guard:** spec `cf-247-s1861-fee-proof-cents-contract` (1 test).
- **Naming:** the entry-table key corrections merged as #2147 are recorded as s1847b (S1-Build's #2146 also took s1847).

### 8 Dec 2026, S2-Dev-B: s1851 live; decisions sent back to COORD

- **s1851 (Pilot #2149, migration `20261213292800`):** merged and live. Read back: `fee_identity_reverify_v1`, `course_fee_year_relabel_v1`, `course_fee_year_relabel_reverse_v1`, `fee_short_course_basis_correct_v1` and `official_link_admit_v1` each now republish the changed courses through `security.gdam_publish_v1`.
- **Federation 106613A and 114518M (COORD-482):** not held.
  - All three Bachelor of Business codes are active on the CRICOS register (1 Dec 2026).
  - 106613A and 114518M are listed for Melbourne, Brisbane and IIBIT Adelaide; 121141C is not. They look like partner-delivery registrations (FB-7.C04-02), not stale twins.
  - Sent back to COORD in DEVB-20261208-066.
- **UQ 082609K (COORD-482):** not changed.
  - The stored page says the program is 32 units and gives the fee as the yearly cost of 24 units. "Per year" is correct.
  - The `fee_basis` kind is not built until COORD answers.
- **FBC-054 undated intakes:** counted, not retired.
  - 1,725 rows on 1,327 courses.
  - Some are real starts the readers did not date (082609K "January" is the page's Summer Semester, 3 Jan 2028).
  - Proposed replace-with-dated, not retire (escalation e).
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1858b calendar recorder reads a start printed before its description

- **Gap (COORD-482 item 3):** `security.calendar_decision_record_v1` read a start as the first date after a start word that follows the period label.
  - Adelaide University's official calendar prints the date before its description: "Mon 8 Feb / Orientation / Mon 22 Feb / Start of Teaching".
  - So the recorder read the orientation day, and Adelaide's 1,620 intake rows on 199 courses waited on `RULE_B_APPROVED_CALENDAR_REQUIRED`.
- **Change (live on deploy):** when the quote has a start word but no date after it, the start is the last date between the label and the start word. Only line or table marks may separate them. Every other check is unchanged.
- **Proof (rolled back):**
  - Adelaide 2027, before: "given as 2027-02-22 but its quote prints 8 feb". After: Semester 1 22 Feb, Semester 2 2 Aug.
  - UTS (2027 principal dates: Autumn Session 15 Feb, Spring Session 26 Jul) passes before and after.
- **Records nothing.** Recording the two calendars is a separate step under the Platform Admin's standing calendar approval of 8 Dec 11:43.
- **Release:** Pilot #2152, migration `20261213293100`. Rehearsal run 48012046541 passed.
- **Guard:** spec `cf-247-s1858-calendar-date-before-start-contract` (2 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1859b university cycle health check (COORD-485 item 1)

- **What it does (live on deploy):** a daily job, `university-cycle-health` (rollup target, 20:23 UTC, catalogued), runs `security.university_cycle_health_v1()`.
  - For every university with an active mapping version, it records in `pipeline.university_cycle_health` when each stage last completed: stored capture of its course pages, page text, fields, D74 batch, and the read-back of every batch that wrote rows.
  - A stage older than `health.university_cycle_days` (7), or a written batch unread after `health.university_cycle_readback_hours` (24), flags the university.
- **Shown with no screen change:** Platform health gets the check row `university_cycle` and one issue for each stalled university. An issue resolves by itself once the university moves again.
- **Rehearsal (rolled back):** 46 universities, 7 flagged.
  - Page text: Charles Darwin, NIDA, Southern Cross, Newcastle.
  - Capture, page text and fields: Moore College, University of Divinity.
  - Capture: UQ College.
- **Found while sizing it:**
  - Pages captured on request get no page-text reading until one is asked for.
  - 157 entry-matrix runs have been queued since 24 Nov behind the retiring `entry-matrix-read` job, including CQU's (S1ENG-077).
- **Release:** Pilot #2155, migration `20261213293300`. Rehearsal run 48016980763 passed.
- **Guard:** spec `cf-247-s1859-university-cycle-health-contract` (3 tests). Test register regenerated.
- **Not touched:** the consumer API (G3). Nothing is dropped.

### 8 Dec 2026, S2-Dev-B: s1860 course gap register (COORD-486 items 1 and 3)

- **What it does (live on deploy):** a daily job, `course-gap-register` (rollup target, 20:13 UTC, catalogued), runs `security.course_gap_register_v1()`.
  - It writes `pipeline.course_field_gaps`: one row for each course and field with no value (fee, intake, English, entry, duration), for active international courses at universities with an active mapping version. Each such university with no published scholarship also gets one row.
  - Each row gets one reason, taken in this order: layer4_waiting, no_official_link, not_captured, no_calendar, no_country_source, not_published, reader_refused (with the D74 code). It also gets the action that reason calls for.
  - A gap with no reason is unexplained; the target is 0.
  - Filled gaps are closed, never deleted.
- **Scope after COORD-488:** reporting only. Actions use existing routes; no new discovery code.
- **Shown with no screen change:** the Platform health row `course_gaps`.
- **Rehearsal (rolled back):** 16,555 open gaps.
  - no_official_link 9,071; not_captured 713; reader_refused 552; no_country_source 490; layer4_waiting 227; no_calendar 20.
  - Unexplained 5,476 (linked and captured, but no D74 result for the field).
- **Release:** Pilot #2157, migration `20261213293400`. Rehearsal run 48020143010 passed.
- **Guard:** spec `cf-247-s1860-course-gap-register-contract` (3 tests). Test register regenerated.
- **Names:** s1858b and s1859b are this lane's #2152 and #2155. S1-Build's #2153 and #2156 also use s1858 and s1859; the spec names differ.
- **Not touched:** the consumer API (G3). Nothing is dropped.

9 December 2026 19:40 AEDT, S2-Build, PR-A items A3, A5, A9 and A11 (COORD-20261209-022; PR-A approved by name by the Platform Admin 9 Dec 17:45). Pilot branch `s2-build-pr-a-fees`, which COORD merges into `coord/pr-a` before the gate. Detail: `docs/platform/globaled-pim/v7.2/PR-A-S2-BUILD-ITEMS.md`.
- **A9 built and rehearsed (rolled back).** Migration `20261214004000`: the governed fee-list cohort is every active provider with an active, applying fee schedule registration for the reporting year and courses without that year's fee. It replaces four provider ids written into `security.brain_fee_schedule_cohort_v1`, and opens one gap per (provider, schedule). Rehearsal: 17 gaps for 13 providers; a second call opened 0. Guard `cf-247-pra-a9-fee-list-cohort-contract`; the s1733 database test is updated (the missing-registration path is not reachable from the cohort).
- **A11 built and rehearsed (rolled back).** Migration `20261214005000`: each D74 disposition records a judgement key in `pipeline.d74_row_judgements`. The four batches skip a row whose key is unchanged until the new pipeline setting `d74.rejudge_unchanged_after_hours` (24) passes; a pending official-link re-check is still judged at once. Guard `cf-247-pra-a11-d74-skip-unchanged-contract`.
- **A5 and A3 wait on COORD:** decision 1 (what v2 holds for a per-period fee) and the stored copy of CQU's Nepal table.

9 December 2026 18:35 AEDT, S2-Build, PR-B untethering (COORD-20261209-020 and -023; PR-B approved by name by the Platform Admin 9 Dec 17:45). Pilot branch `s2-build-pr-b-untethering`, migrations `20261214020000` to `020500`. Detail: `docs/platform/globaled-pim/v7.2/PR-B-UNTETHERING.md`.
- **Built and rehearsed (rolled back):** B1 (fee-schedule-etl v0.9.15: own-site check, English tables as registration rows, amount cells, range and excluded titles from fees rules), B2 (fee amount forms), B3 (English band groups), B4 (Layer 4 field map) and B7 (English test vocabulary in the D74 English readers). 21 rule keys are registered without values; COORD sets today's values as global rows.
- **Guard specs:** cf-247-prb-rule-keys, -prb-b1 to -prb-b4 and -prb-b7 (14 tests). Specs d162, s1396, s1608 and s1613 now assert the rule values.
- **B5 to B7 inventory:** nothing on the D74 path beyond PR-A A5 and B7. coverage-sweep (146 / 36 / 136 words) and the fee-schedule-etl table parsers are recorded for COORD to schedule.

9 December 2026 18:40 AEDT, S2-Build, PR-C self-sustaining (COORD-20261209-020 and -023; PR-C approved by name by the Platform Admin 9 Dec 17:45). Pilot branch `s2-build-pr-c-self-sustaining`. Detail: `docs/platform/globaled-pim/v7.2/PR-C-SELF-SUSTAINING.md`.
- **C2 built and rehearsed (rolled back):** migration `20261214030000`. Both whole-site crawl routes refuse HELD:CRAWL_COOLDOWN inside `firecrawl.central_refresh_days` (30). Whole-site crawls only; 0 turns the check off. Guard `cf-247-prc-c2-crawl-cooldown-contract`.
- **C1 built and rehearsed (rolled back):** migration `20261214030100`. Per-provider site fingerprints (`pipeline.provider_site_fingerprints`), recorded by trigger from verified script reads of own pages; markers as reader rules; the recipe trial matches by provider fingerprint; `page_site_fingerprint_v1` retiring. Guard `cf-247-prc-c1-site-fingerprints-contract`.
- **C3 and C4:** design sent to COORD (country runs, `country.chain` and `country.rollover` templates); building starts on COORD's answer.
- **PR-B:** Pilot #2161 open, unlabelled until PR-A merges and COORD's rule rows are set.

9 December 2026 19:20 AEDT, S2-Build, PR-C C3 and C4 (COORD-20261209-025). Migration `20261214030200` on Pilot #2162 (branch `s2-build-pr-c-self-sustaining`, head dfd7b2a). Detail: `docs/platform/globaled-pim/v7.2/PR-C-SELF-SUSTAINING.md`.
- **Country runs:** `pipeline.country_runs`, `country_run_steps`, `country_template_stages` and `country_workflow_schedules` (empty; configuration). They are advanced by the existing workflow dispatcher; no new cron job.
- **Templates:** `country.chain` (register_load via `layer1_queue_system_run_v1`, discover_sources, start_runs, report) and `country.rollover` (rollover_links via `link_rollover_tick_v1`, rollover_calendars, rollover_fee_lists, report).
- **Settings and checks:** six pipeline settings. Rehearsed rolled back. Guards `cf-247-prc-c3-country-chain-contract` and `cf-247-prc-c4-rollover-runbook-contract`.

9 December 2026 20:15 AEDT, S2-Build, PR-C C7 to C9 (COORD-20261209-026). Migrations `20261214030300` to `030500` on Pilot #2162 (branch `s2-build-pr-c-self-sustaining`). Detail: `docs/platform/globaled-pim/v7.2/PR-C-SELF-SUSTAINING.md`.
- **C7:** the requalify input key includes the confirmed reader build. A logged park release has two routes, Platform Admin and service. In the migration, 11 current-build parks are kept and 166 earlier parks are released, each with a receipt.
- **C8:** the English module observation reads quoted table rows by their header line and takes its overall and minimum wording from english reader rules.
- **C9:** the scholarships observer compares like with like (award named by title or heading, no-year rows, maximum with maximum). Its maximum and range wording are rules.
- **Checks:** each file was rehearsed rolled back on its own and its notice read. Guards `cf-247-prc-c7`, `-c8` and `-c9` were added.

9 December 2026 20:50 AEDT, S2-Build, PR-B labelled (COORD-20261209-027). Pilot #2161, rebased on PR-A (head 695088c). Labels: `live-dry-run` and `automerge`.
- **Rebase:** fee-schedule-etl goes to v0.9.16 on top of PR-A's v0.9.15. B2 is re-pointed to `security.d74_fee_proofs_v2` (md5 d5f5330d; PR-A A5 moved the D74 fee proof there) and to the post-A5 `svc_fee_schedule_apply_verified_v1` (md5 cb96201c).
- **Rehearsal:** all 6 files rehearsed rolled back, each alone (run 48270949948), and every notice read.
- **Rule values:** COORD sets the global values of the 21 keys as soon as the PR merges; they were relayed at labelling.

9 December 2026 20:58 AEDT, S2-Build: PR-B is live and PR-C is labelled (COORD-20261209-027).
- **PR-B #2161:** merged at 20:43 and deployed. Read back live: migrations 20261214020000 to 020500 applied, 21 keys registered, and every edit in place (`d74_fee_proofs_v2`, `mapping_sample_row_rule_v2`, `svc_fee_schedule_apply_verified_v1`, the two named-block readers, `elr_det_quote_ok_v1`, `layer4_adapter_field_v1`, `reader_rule_set_v1`, plus the three new routes). fee-schedule-etl v0.9.16 is deployed with no host list and no English table map. The global rule rows are COORD's to set; none were set at read-back.
- **PR-C #2162:** rebased on main (head 6882bdc), pre-flight passes above 20261214020500, and the 49 PR-B, PR-C and governance specs pass. Labelled `live-dry-run` and `automerge`. Its 9 keys were relayed to COORD.

9 December 2026 21:05 AEDT, S2-Build: PR-C #2162 is live (COORD-20261209-027).
- **Deploy:** merged and deployed by Deploy on merge 48276780937. Files 20261214030000 to 030500 applied, history md5s matching.
- **Read back live:** 7 keys, the nine edited functions, 2 country templates, 6 `country.*` settings and the `provider_site_fingerprint_tg` trigger are in place. C7 wrote 166 park release receipts; 11 requalify parks remain open under build ab1854077cc9.
- **Still with COORD:** the global rule rows for PR-B (21 keys) and PR-C (7 keys) were unset at read-back. With no rows, those readers hold rather than write.

10 December 2026 11:05 AEDT, S2-Build: D74 one judgement per job (Pilot PR A) built and rehearsed.
- **Approval:** Platform Admin by name, 10 Dec 2026 10:42 AEDT (RULE 0), relayed in COORD-20261210-1045-BUILD. Record: `docs/platform/globaled-pim/v7.2/D74-ONE-JUDGEMENT-PER-JOB.md`.
- **Cause, measured live on a 589-page job:**
  - The fee proofs took 63.1 s, of which `d74_course_pages_v1` took 49.8 s.
  - Inside that, `d74_shared_hosts_v1` ran once per page (37.0 s), and the printed-CRICOS lookup scanned every course of the university for each page (6.8 s).
  - Each 40-row batch then proved the whole job again.
- **Pilot migration `20261214120000`:**
  - The shared hosts are read once per call (scalar subquery); the result is identical.
  - A partial index on `course_registrations (upper(btrim(registration_code)))` for the CRICOS scheme.
  - `d74.field_rows_per_batch`: range 1 to 2000, value 400. `d74.field_readbacks_per_batch`: range 1 to 500. The intake twins get the same ranges with their values unchanged.
  - Admission rules are unchanged.
- **Checks:**
  - Pre-flight passed above live head `20261214110500`.
  - Rolled-back rehearsal 48436010436 passed: the same 589 rows, all bound, with the same fingerprint `cb855fcd…`.
  - Spec `cf-247-d74-one-judgement-contract` (4 tests) and the guards s42, s57 and s980 pass.
- **Before:** fees and English batches per hour (last 6 h) were 28/35, 20/25, 8/7, 11/13 and 1/1. Of the 1,984 `fields_v1` jobs in the look-back, 647 had no batch. "After" figures follow at read-back.

### 10 Dec 2026 11:55 AEDT, S2-Build: Pilot PR B "Scholarship award read on the reader container" (approved by name, Platform Admin 10 Dec 2026 10:42 AEDT, COORD-20261210-1045-BUILD)

- Migration `20261214131000_cf247_scholarship_award_read.sql` is built and rehearsed (rolled-back run 48442106423). It also adds a gateway lane `POST /v1/scholarship-award` and the reader-burst route `scholarship_award_v1`.
- **Model and prompt:** the model is the first of `ai_route_v1('scholarship_extraction')` (qwen3-30b, the gateway's pinned model). The prompt is the active governed `scholarship_ai_prompts` version (v3, sha `1e507e1a…`), checked by its SHA-256 in the gateway. The shadow prompt registry is not read (s553).
- **Model request:** provider data collection is denied, with zdr and no fallbacks. Page text is fenced. Each call is reserved against `scholarship.award_cap_usd` and the gateway's daily cap.
- **Input:** each item's stored `page_text_v1` text travels in its chunk's signed settings. Nothing is fetched.
- **Checks:** the `all.scholarship_*` reader rules, plus the university's own `scholarships.rules` from its active mapping. A rule not set proves nothing.
- **Recording:** each result is recorded through `scholarship_ai_queue` (run kind `reread`) and `svc_scholarship_ai_record`, with admission rules unchanged. A partial answer is a failed read and is never applied.
- **Settings (G2):** `scholarship.award_page_chars`, `award_max_tokens`, `award_cap_usd` and `award_items_per_job`.
- **Pending paste file:** `docs/paste/PASTE-20261210-scholarship-award-route.sql` widens `reader_jobs_route_check`. The Platform Admin runs it after the migration is live.
- **Then:** COORD deploys the gateway and reader-burst, and sets the four new rule keys.
- **Design:** `docs/platform/globaled-pim/v7.2/SCHOLARSHIP-AWARD-READ-CONTAINER.md`.
- **Spec:** `cf-247-scholarship-award-read-contract` (4 tests). `s1320` allows the one new binding call.

### 10 Dec 2026 12:55 AEDT, S2-Build: PR A after-hour measure, scheduler priority (COORD 12:40) and the 10 Dec exceptions recorded

- **PR A (Pilot #2171), first hour (00:27 to 01:27 UTC):**
  - Batches: fees 0 to 5, English 2 to 1, intakes 45 to 55.
  - Unjudged look-back jobs: 1,718 to 1,663.
  - The page view takes 5.1 s (was 49.8 s), and fee proofs 18.9 s (was 63.1 s).
  - The limit was the rollup scheduler: `d74-verified-fees-english` ran once in the hour and was deferred 30 times, on a 14-day run-time estimate (about 56.6 s) that still comes from runs before the change.
- **Scheduler changes:**
  - COORD approved option (a). S2-Build set the target's priority from 6 to 5 (`admin_control_events` 145116; reverse: set priority 6).
  - COORD raised `rollup.tick_finish_by_seconds` from 75 to 100 (event 145101).
  - A second measure follows one hour after the change.
- **PR B (Pilot #2173):**
  - COORD deployed the gateway (run 48449610596) and reader-burst (run 48449748911, build 8d9d64f8614b).
  - The route paste file was run at 12:45.
  - S2 COORD does the canary, the build confirmation, the four rule values and the first award job.
- **The six batch E exceptions** (Melbourne, ECU, Notre Dame, Excelsia, AUCD, AUT) are recorded under "Exceptions (10 Dec)" in `docs/platform/globaled-pim/v7.2/V72-CLOSE-READER-GAPS.md`, the repository copy of section 1c of the "StudySearch v7.2 flow" artifact.
- Design: `docs/platform/globaled-pim/v7.2/D74-ONE-JUDGEMENT-PER-JOB.md` (After section).

### 10 Dec 2026 15:40 AEDT, S2-Build: Pilot PR F "Entry module sample_only qualification" (E-1; approved by name, Platform Admin 10 Dec 2026 15:28 AEDT, COORD-20261210-1530-APPROVED-E1E3)

- Migration `20261214150000_cf247_entry_sample_only_qualification.sql` is built and rehearsed (rolled-back run 48472844379).
- **Submit:** entry with no reviewed cases now submits a sample of the university's own stored entry pages (`security.entry_sample_pages_v1`) as an `e4s-entry` job.
- **Judgement:** `security.engine_entry_sample_qualify_v1` checks the job's own rows. Values must be printed on the stored page, course rows match by exact unique title, and course policies need a literal section line. It needs `mapping.qualify_min_ok_rows` proven rows, none contradicting an admitted value, and enough pages. It qualifies a version only and admits nothing.
- **Sample rules (Platform Admin 15:29):**
  - recorded exceptions (not offered, a Layer 4 entry item, absent on page) are never sampled;
  - pages that failed before on unchanged bytes are not sampled again;
  - the sample is stratified by study level, with the new setting `mapping.sample_provider_level_share` (0.5);
  - the make-up is recorded in the result.
- **Still configuration:** most entry versions need an `entry.table_mapping` row before they can be sampled.
- **Design:** `docs/platform/globaled-pim/v7.2/ENTRY-SAMPLE-ONLY-QUALIFICATION.md`.
- **Spec:** `cf-247-entry-sample-only-contract` (4 tests).

### 10 Dec 2026 16:05 AEDT, S2-Build: Pilot PR G "Gap re-evaluation and feed-proven links" (E-3; approved by name, Platform Admin 10 Dec 2026 15:28 AEDT, COORD-20261210-1530-APPROVED-E1E3)

- Migration `20261214160000_cf247_gap_reevaluation_feed_links.sql` is built and rehearsed (rolled-back run 48476004856).
- **(a) Gap re-evaluation:** inside the hourly brain tick, open gaps whose playbook solved them are closed. Given-up brain items whose cause changed after they gave up (mapping, calendar, reader rules or confirmed build) are requeued, up to `brain.reevaluate_batch` (50) a run, each with a `gap_reevaluate` receipt. Playbook attempts, waits and advances count from the latest requeue.
- **(b) Feed-proven links (M2):** official links are also admitted from own-site stored copies captured for the university that print exactly one CRICOS code held by one active course. A data copy needs the university's `all.feed_page_template` rule. Each run checks `batch.feed_link_scan` (500) new readings.
- **Design:** `docs/platform/globaled-pim/v7.2/GAP-REEVALUATION-AND-FEED-LINKS.md`.
- **Spec:** `cf-247-gap-reevaluation-feed-links-contract` (3 tests).

### 10 Dec 2026 17:25 AEDT, S2-Build: Pilot PR I "UniFinder runner in the reader container" (approved by name, Platform Admin 10 Dec 2026 15:27 AEDT, COORD-20261210-1530-APPROVED-UFR; start confirmed COORD-20261210-1655-PR-I)

- Migration `20261214180000_cf247_unifinder_runner.sql` is built and rehearsed (rolled-back run 48485854901). It also adds the gateway lane `/v1/unifinder-author` and the reader route `unifinder_v1`.
- **What it does:** the governed prompt table `pipeline.unifinder_prompts` (no prompt set yet); the runner rollup target `unifinder-runner`; sample rules for every field; drafts only, with rules inside them; and the 15:29 sample rules on qualify_v2 `sample_only`.
- **Why it spends nothing yet:** the runner refuses until three things are done:
  - COORD sets the prompt;
  - qwen3-30b is qualified for the `engine_pilot` route (held today);
  - the Platform Admin runs `docs/paste/PASTE-20261210-unifinder-route.sql`.
  The gateway and reader-burst deploys are COORD's.
- **Design:** `docs/platform/globaled-pim/v7.2/UNIFINDER-RUNNER.md`.
- **Spec:** `cf-247-unifinder-runner-contract` (3 tests).

### 10 Dec 2026 20:20 AEDT, S2-Build: Pilot PR L "D74 checkpointed proofs" live (approved by name, Platform Admin 10 Dec 2026 19:24 AEDT, relay 2466); PR N "Write once proved" built (approved by name 19:35, relay 2476)

**PR L is live:** admin #1896, Pilot #2181, migration `20261214210000` (md5 f37d1f4f).
- **What changed:** D74 page proofs are now made in claimed chunks, stored per page in `pipeline.d74_proof_checkpoints` and resumed. They are proved by the rollup target `d74-proof-chunks` (priority 7). A chunk cut off 3 times parks its job (`PROOF_TIMEOUT_PARKED`, one alert). Telemetry is in `pipeline.d74_proof_runs`. The English block rules are read once per call.
- **Equivalence:** the whole-job proof was compared with the same proof made 25 pages at a time, on 5 jobs of 450 to 617 pages. Every comparison was equal: fees 568, 377, 174 and 20 rows; English 412, 519, 554 and 341; intakes 391, 966 and 489. The English hash also matched the hash taken before the migration.

**D74 admission is held, for a reason outside PR L:** since 19:20:57 AEDT, both D74 ticks answer `VALIDATOR_QUALIFICATION_REQUIRED` (relay 2488). Raising `validator.batch_size`, `validator.consumer_readbacks_per_run` and `validator.recheck_batch` to 2000 changed the validator md5. The fix is `security.pilot_write_validator_qualify_v1()`, which is COORD's call.

**PR N is built:** migration `20261214220000`, rehearsal 48512602789 passed (rolled back).
- **What changes:**
  - One proof per page: container rows where PR J's conditions hold for that page, the database proof for the rest.
  - The `PRIOR_D57_BATCH_PENDING_OR_STOPPED` gate is removed from the five D74 batches, the pickers and the promoter.
  - Writes stop only by a university's invalid share (`security.d74_write_stop_v1`, `d74.write_stop_window_hours`) or the existing row holds.
  - A job's batches are written back to back (`d74.batches_per_job_per_tick`).
  - Telemetry goes to `pipeline.d74_write_runs`.
- **Design:** `docs/platform/globaled-pim/v7.2/D74-WRITE-ONCE-PROVED.md`.
- **Spec:** `cf-247-d74-write-once-proved-contract` (4 tests).

### 10 Dec 2026 21:05 AEDT, S2-Build: PR N live (Pilot #2183, migration 20261214220000); La Trobe measured against the 20-minute target

- **PR N is live:** none of the five D74 batches holds the prior-batch gate any more. Since 20:28 AEDT: 21 write ticks, 79 batches, 75 rows admitted, 0 stops, 0% invalid share, validator lag at most 314 s (reported only). PR L: 728 chunks proved, 0 cut-offs, 0 parks.
- **La Trobe:** the target was **not met**. Job `163505bc` holds 104 `ROW_VERIFIED` intake rows that are still unwritten; the batch `e9758f13` at 19:10 wrote 40 of the job's rows.
- **Why:** no gate remains. The intake picker takes one job per university per round: recheck-ready jobs first, then jobs that have never batched (34 of La Trobe's 63 jobs in the look-back), then the newest. On top of that, the intakes tick has a fixed 15 s cutoff.
- **Proposed engine fix (relay 2506, copied to COORD-S1; needs approval by name; not built):**
  - order a university's jobs by the proved rows not yet written, counted from PR L's checkpoints;
  - make the intakes tick cutoff a setting, `d74.intakes_tick_seconds`.

### 10 Dec 2026 21:50 AEDT, S2-Build: Pilot PR O "Ready rows first" live (approved by name, Platform Admin 10 Dec 2026 21:13 AEDT, relay 2509); correction under the same approval

**PR O is live:** admin #1901, Pilot #2184, migration `20261214230000`.
- **What changed:**
  - The D74 pickers order each university's jobs by the proved rows not yet written, ahead of jobs that have never batched.
  - The intakes cutoff is now the setting `d74.intakes_tick_seconds` (30 s).
  - Validator size settings are left out of the validator md5, so changing them no longer voids its qualification.
- The migration ran the 44-case validator qualification under the new md5, which passed (qualification 37, 21:35:33 AEDT). Admission was not held across the release.

**Fault found live at 21:47 AEDT:**
- `security.d74_ready_rows_v1` counted only stored proofs of the *current* inputs key.
- Each D74 release re-keys the stored proofs, so La Trobe job `163505bc` (104 proved intake rows) counted 0 and was not picked first.
- The picker chose another La Trobe job instead (`e8c22244`).

**Correction (migration `20261214231000`, under the same approval):**
- The count reads the newest stored proof of each page, whatever its key.
- It is an ordering hint only: the batch still proves under the current key before it writes.

### 10 Dec 2026 22:45 AEDT, S2-Build: PR O rotation by last attempt (approved by name, Platform Admin 10 Dec 2026 22:22 AEDT, relay 2525)

- **Fault (found 22:08):** the D74 pickers rotated universities by their last *batch*. A university whose jobs end `NO_STRUCTURED_INTAKE_ROWS` writes no batch, so it kept its place at the front every tick. ACAP, NIDA and Griffith held the front with empty jobs, so La Trobe never reached the top 10.
- **Fix (Pilot migration `20261214232000`, shipped as part of PR O):** universities now rotate by their last *attempt*, which is the later of the last batch and the last judgement for that field. It applies to both pickers. Admission rules do not change.
- **La Trobe so far:** 124 intake rows admitted today, 79 of them at 21:51 from job `e8c22244`. Stored proofs for job `163505bc` still show 98 proved rows not yet written. Those rows are proved again under the current key before they are written, so some may now be already filled.

### 10 Dec 2026 23:13 AEDT, S2-Build: handback to COORD-S1 (Platform Admin 23:02); parked

- **Live head:** `20261214232000`. The PR O rotation by last attempt merged at 22:52, via Pilot #2186.
- **Nothing is mid-gate:** no S2-Build PRs are open and no S2-Build branches remain.
- **La Trobe job `163505bc`:** nothing is left to write. Proved again under the current key, its rows read `FIELD_ALREADY_FILLED` 260, `RULE_B_NO_MATCHING_START` 39, `OFFICIAL_COURSE_BINDING_MISSING` 7 and `ROW_VERIFIED` 0. The rows that were waiting were written by job `e8c22244` at 21:51 (79 admitted) and by earlier batches.
- **Counts:** La Trobe admitted 146 intake rows today. Across Australia since 21:35, the D74 ticks wrote 41 batches and admitted 90 rows, with 0 stops and 0 parks.
- **Still open, for COORD-S1:**
  - the paste file `PASTE-20261210-unifinder-route.sql`, which PR I waits on;
  - the binding-missing re-find for 85 courses proven by their CRICOS code, which my session's permission check denied;
  - a decision on Canberra's `all.course_page_preference`;
  - the Victoria University courses that hold none of the CRICOS codes its pages print.
- **Handback relay:** S2BUILD-20261210-2313.

### 11 Dec 2026 00:20 AEDT, S1-Build: Engine control screen (s1888; renumbered from s1887 and `20261214233000`, which S2-Dev-B's IELTS fix took first; approved by name, Platform Admin 10 Dec 2026 22:47 AEDT, build asked 23:08)

- **What:** a new screen, **Settings › Engine control** (`#environment?tab=engine`), Platform Admin only. Design: `docs/platform/2026-12-10-s1-engine-control-screen.md`.
- **Shows (read live):** one row per scheduler target (`pipeline.rollup_targets`) with:
  - group, priority, schedule and state;
  - last run and its status;
  - runs, deferrals and failures in the last 24 hours;
  - rows written in the last 24 hours where recorded (`pipeline.d74_write_runs`).

  It also shows the engine mode, the D74 universities with their pause and kick state, and the recent engine changes.
- **Controls:** each needs a reason and is logged in `pipeline.admin_control_events` (area `engine`).
  - Run now: the next scheduler minute runs the target once, through the same run path.
  - Pause / Resume.
  - Priority up / down: the protected band is kept.
  - Restart: stops only a run that has held its target for more than 150 s.
  - University Kick: a gap re-check plus the D74 ticks for that university, run by the new rollup target `engine-kick`.
  - Pause university: held out of the D74 pickers.
- **Engine mode:** setting `engine.mode`. Values: 0 Normal, 1 Catch-up (the gap controller and the D74 targets start first), 2 Yearly refresh (its targets start first; filled pages last read before the switch are read again). It starts at **Normal**, so nothing changes until the Platform Admin switches it.
- **Pilot migration `20261214234000`:**
  - md5-guarded edits of `rollup_tick_v1`, the three D74 pickers, `read_needed_v1` and `gap_reevaluate_v1` (it now calls the new provider-scoped `gap_reevaluate_v2`);
  - new table `pipeline.rollup_target_controls` (target pause and Run now);
  - new table `pipeline.engine_provider_controls`;
  - seven `engine.*` settings.
- **Unchanged:** no cron row (active cron jobs stay at 21), no consumer API object, no manual lock, nothing dropped.
- **Live migration head after the Pilot merge:** `20261214234000`.
- **Rehearsals (all rolled back):**
  - 48546179140 passed.
  - 48547144799 timed out, and 48547750892 gave up, waiting for the `pipeline.rollup_targets` lock: a scheduler run held it. Pause and Run now therefore moved from new columns to a side table, `pipeline.rollup_target_controls`.
  - Final rehearsal 48548797736 ran against live head `20261214233000`. The read gave 83 targets, 53 universities, mode 0 and the scheduler on. Every control passed as a signed-in Platform Admin, with 12 engine events logged.
- **Guard:** `cf-247-s1888-engine-control-contract` (7 tests). The test register and UI map are regenerated. The component register rows are in `pipeline.component_register`; the generated document refreshes daily.
- **Not in this change:**
  - The Scheduled jobs and Run Now screens still read only `enabled`, so a paused target shows there as scheduled.
  - There is no sweep that submits every filled page for the yearly refresh.

### 10 Dec 2026 23:58 AEDT, S1-Build-EN: universal English reader (approved by name, Platform Admin 10 Dec 2026 23:08 AEDT); recorded before merge

- **Change ("Update universal reader"):** the English readers now read a score printed *before* the test name, for every country and university ("6.5 IELTS", "79 TOEFL iBT", "58 PTE Academic").
  - The score is read only from the same line, and only when the words after the name give no overall score.
  - A score that belongs to what is printed just before it (another test, an ATAR or GPA, a band or a year) is refused.
- **Where:**
  - Pilot migration `20261214234000`: `security.ielts_named_block_v2`, `security.english_test_named_block_v1`, `security.ielts_block_rules_v1` and `security.d74_proof_snapshot_v1`. Each is md5-checked against the body after S2-DEV-B's whole-word fix (`20261214233000`), which stays in place.
  - Reader code: `ondemand.ts` (`readIelts`), `elr-det-reader.ts` and the container mirror `d74-proof.ts`.
- **New reader rule keys, registered with no values:** `english.score_lead_patterns` and `english.score_lead_owner_patterns`. With no rows, D74 answers exactly as before. Their global values, and one more `english.overall_patterns` form, are set as configuration once the change merges.
- **Tests:** spec `cf-247-universal-english-reader-contract` (6 tests) plus the English and governance guards pass. The rolled-back rehearsal (run 48550768827) passed.
- **Measured on stored page text (rolled-back copy):**
  - 782 pages print an IELTS score before the name. A complete D74 IELTS block goes from 54 to 74 pages (+20), and no existing reading changes value.
  - Of the five universities named (Melbourne, UNSW, Macquarie, Torrens, UWA), only one UWA page prints this form, so their English gaps have other causes.
- **Design:** `docs/platform/globaled-pim/v7.2/UNIVERSAL-ENGLISH-READER.md`.
- **Not in this change:**
  - A band followed by a full stop ("... less than 6.0.") is still refused by the block readers. This is the commonest form among the 179 pages that now give an incomplete block.
  - `english.minimum_patterns` has no "less than" form.
  - `d74-proof.ts` does not yet mirror the whole-word fix.

### 11 Dec 2026 00:32 AEDT, S1-Build-EN: universal English reader live (approved by name, Platform Admin 10 Dec 2026 23:08 AEDT)

- **Merged:** Pilot #2189 at 00:15 (squash `11945757`), after admin #1908.
- **Live head:** `20261214235000`. The migration was renumbered from `20261214234000` because S1-Build's open s1888 pull request (#2188) claims that version. #2188 now needs a version above `20261214235000`.
- **Read back:** all four functions carry the change. The keys `english.score_lead_patterns` and `english.score_lead_owner_patterns` are registered. The proof snapshot carries `lead` and `owner_rx`.
- **Configuration set** (global reader rules, `security.reader_rule_set_v1`):
  - rule 290: `english.score_lead_patterns`;
  - rule 291: `english.score_lead_owner_patterns`;
  - rule 292: `english.overall_patterns`, the two earlier forms plus a score directly before "IELTS".
- **Live check:**
  - "a minimum of 6.5 IELTS (Academic) with no band below 6.0" is now a complete block (6.5 / 6.0).
  - "58 PTE Academic with no communicative skill below 50" is complete (58 / 50).
  - "ATAR 7.0 IELTS ..." is refused.
  - "IELTS 6.5 overall (no band below 6.0)" is unchanged.
- **Reader container:**
  - Redeployed at 00:18 (run 48554659188, Worker version `e331a0d3`, build `11945757b9bd`, no key rotation).
  - Canary: fields_v1 jobs `9a41b0f0`, `96e72363` and `4f667959` read 242 items, all ok, each with its `d74_proof`; page_text_v1 is also ok.
  - Build confirmed by `security.reader_build_confirm_v1` (confirmation 17).
  - Two "Stream B retained documents" page_text/calendar jobs (13:20 and 13:25 UTC) failed with no build. The same route succeeds on the new build, so these look specific to those documents; they are left for that lane.
- **Still open:**
  - a band followed by a full stop is refused by the block readers;
  - `english.minimum_patterns` has no "less than" form;
  - `d74-proof.ts` does not mirror the every-band whole-word fix.

### 11 Dec 2026 00:50 AEDT, S1-Build: Engine control screen (s1888) live and read back (approved by name, Platform Admin 10 Dec 2026 22:47 AEDT)

- **Merged:** Pilot #2188 at 00:42 AEDT (merge `6fbd78745`). Deploy on merge (run 48559252764) passed.
- **Corrections to the 00:20 entry above:**
  - It was written at about 23:50 AEDT, not 00:20.
  - The migration is `20261215000000`, not `20261214234000`. It was renumbered again because the universal English reader (#2189) took `20261214235000`. The six edited bodies were checked live again (md5 unchanged), and rehearsal 48557251204 passed against that head.
- **Read back live (00:45 AEDT):**
  - Live migration head is **`20261215000000`**. Its recorded statement md5 `8bba0883` equals the merged file byte for byte.
  - Active cron jobs: 21, unchanged.
  - The seven `engine.*` settings are present; `engine.mode` = 0 (Normal).
  - `pipeline.rollup_target_controls` and `pipeline.engine_provider_controls` are empty: nothing is paused or queued.
  - The six new functions exist as SECURITY DEFINER. `anon` cannot call the read; `authenticated` cannot call `security.engine_control_v1` directly.
  - `public.admin_engine_control_v1()`, as a Platform Admin, returns 83 targets and 53 universities. Rows written in 24 h show for the D74 writers (for example `d74-verified-intakes` 155) and "not recorded" elsewhere.
  - Rollup target `engine-kick` runs idle every minute (10 to 13 ms) through the edited tick. The tick shows no failed or refused target.
- **Test register:** regenerated from Pilot main.
- **For the Platform Admin:** the screen is at Settings › Engine control.

### 11 Dec 2026 07:50 AEDT, S1-Build-D74: D74 fixes (11 Dec) (approved by name, Platform Admin 11 Dec 2026 07:10-07:20 AEDT); recorded before merge

- **Change:** four engine fixes, each approved by name:
  1. **Fee-year dedupe.** The one-current-tuition rule (Decision 132) now compares fees within the same fee year. The D74 fee disposition keeps the writer's own reason (new column `writer_reason`).
  2. **Full-stop band score.** A band score that ends a sentence ("no band less than 6.0.") is read, in SQL and in the container mirror. The mirror also gains the s1887 whole-word fix.
  3. **On-demand English reads are judged.** The English writers accept the proved capture of the course's bound page.
  4. **Automatic rebind.** A passing module requalification on the confirmed build binds the active version's module to that build. No hand copies are needed.
- **Where:** Pilot migration `20261215010000` (md5-guarded edits to 7 functions), `d74-proof.ts`, and spec `cf-247-s1895-d74-fixes-11dec-contract`. The rolled-back rehearsal passed (run 48643654386).
- **Measured against the overnight refusals (from 10 Dec 12:00 UTC):**
  - The full stop clears 121 of 1,015 `IELTS_BLOCK_INCOMPLETE`, 5 of 193 `IELTS_OVERALL_UNPROVED` and 3 of 314 `IELTS_COMPONENT_MINIMUM_UNPROVED`.
  - `NATIVE_FEE_ROW_REFUSED` (89 courses): the writer reason was always `GOLDEN_PAGE_HOLD`, so the fee-year fix clears 0 of them. The holds have since cleared at JCU, ANU and Sunshine Coast (63 courses). Sydney (26) is still held by its canary.
  - The on-demand fix binds 374 of 588 `ELR_NATIVE_EVIDENCE_UNBOUND` courses, including the 22 IELTS rows with copied bands.
  - Rebind: 0 of 50 unbound modules yet, because no requalification has been saved on `11945757b9bd` since its confirmation.
- **Design:** `docs/platform/globaled-pim/v7.2/D74-FIXES-11DEC.md`. It also lists the configuration causes, which are left as they are.

### 11 Dec 2026 09:55 AEDT, S1-Build-D74-Retry: D74 retry after a hold clears (approved by name, Platform Admin 11 Dec 2026 09:16); recorded before merge

- **Change:** D74 now judges a proved row again after the hold, lock, fence or binding that refused it at the write changes. This applies to fees, intakes and English:
  - write-side fingerprint `security.d74_write_block_fp_v1`;
  - the fingerprint is in the row judgement key;
  - `security.d74_row_retry_due_v1` re-judges the row in the same job too;
  - job settlement watches `d74_job_judgements.write_block_fp`.
- **Consolidated (COORD-S1 09:30):**
  - No re-proof of a value held from the same copy (approved by name 08:04).
  - The inputs key now holds the values of the settings a judgement reads. Before, any `d74.*` setting change superseded every in-flight proof.
- **Where:** Pilot migration `20261215030000` (md5-guarded edits to 9 functions) and spec `cf-247-s1896-d74-retry-after-hold-clears-contract`. The rolled-back rehearsal passed (run 48666046059).
- **Measured in a rolled-back run:**
  - 146 fee, 650 English and 11 intake rows refused at the write are due for one retry. These include the 132 `NATIVE_FEE_ROW_REFUSED` rows held by `GOLDEN_PAGE_HOLD`.
  - 73 jobs now watch the write-side state.
  - 312 busy-job pages already skip re-proof.
  - A change to a tick setting no longer changes the key.
  - Candidate picking rises from 2.85 s to 3.21 s (fields) and from 1.03 s to 1.09 s (intakes).
  - Like every D74 engine change, the build key unsettles all jobs once. The existing tick budgets take that work.
- **Design:** `docs/platform/globaled-pim/v7.2/D74-RETRY-AFTER-HOLD-CLEARS.md`. It lists what is left, one line each.

### 11 Dec 2026 11:10 AEDT, S1-Build-Writers: v7.2 UniFinder writers part 1, the official link writer, aligned with the v7.2 flow (approved by name 07:15; restart approved 10:46); recorded before merge

- **Approval:** Platform Admin, 11 Dec 2026 about 07:15 AEDT: "One PR: links, entry, descriptions". Restart, 10:46: "Make sure its aligned with v7.2 flow no old jobs, need converted if required".
- **Change:** Pilot #2191 was rebased onto main and renumbered `20261215040000`, above the live head `20261215030000`. It is the D74 official link writer `security.d74_link_batch_v1`, run by rollup target `d74-official-links`.
- **Alignment:** the writer follows the v7.2 flow: stored own-site copy, GOLD2 match, D74 proof, one writer with receipts, then the validator.
  - It calls no legacy job.
  - The logic v7.2 still needs is converted into it: candidate finding, binding and the `course_url` fill.
  - course-link-search, course-link-search-worker, course-relink and coverage-bind now name it as `replaced_by`.
  - `official-link-admit` is switched off; the `course_url` fill stays off.
- **Engine lapses fixed (generic):**
  - E5: every candidate is proven on the latest own-site copy that has page text. Links whose copy has no page text are bound again, and the course's bound page record moves with them.
  - E8: `security.page_text_ensure_v1` gets page text first, in the writer and before the workflow read stage.
  - E9: the read stage reads what it can and ends `NO_FIELD_MODULE_RAN`, instead of refusing the university.
  - `security.workflow_stage_v1` has two md5-guarded edits.
- **Rehearsed (rolled back), runs 48677627868, 48678386240 and 48678708276:**
  - UoN: 173 links proven for a rebind and 123 empty `course_url` values proven. One batch of 150 admitted 107 rebinds and moved 100 bound page records.
  - USyd: 19 links admitted in one batch of 100. One copy was sent for page text.
  - Proofs for 1,500 UoN candidates took about 8 s.
- **Guard:** `cf-247-v72-unifinder-link-writer-contract` (10 tests). The test register is regenerated. The UI map is unchanged (no screen change).
- **Design:** `docs/platform/globaled-pim/v7.2/V72-UNIFINDER-WRITERS-AMENDMENT.md`. Parts 2 (entry) and 3 (descriptions) follow as their own pull requests.

### 11 Dec 2026 11:45 AEDT, S1-Build-Writers: v7.2 UniFinder run engine (approved by name 11:19); recorded before merge

- **Approval:** Platform Admin, 11 Dec 2026 about 11:19 AEDT, relayed by COORD-S1 at 11:20: "Approve: UniFinder run engine PR".
- **Change:** Pilot migration `20261215050000`, the university run's fetch stage, with:
  - E19: course pages captured through the declared view;
  - pacing: `fetch.max_in_flight_per_university`, 15;
  - one later retry of a transient fault: `fetch.transient_retry_minutes`, 20;
  - every refusal reason kept on the fetch plan, including `INTL_MARKER_MISSING`;
  - the capture worker keeps the database's answer instead of a bare `NOT_RECORDED`.
- **Qualification:** the `admitted` baseline now sees a run's captures through its fetch plans.
- **E8 and E9** shipped in part 1.
- **Edits:** md5-guarded edits to `security.workflow_stage_v1` and `security.uni_adapter_mapping_qualify_v2`.
- **Rehearsed (rolled back), run 48681100007:**
  - 29 of 2,007 planned course pages have a declared view today;
  - 241 failed plans carried no reason before this change.
- **Guard:** `cf-247-v72-unifinder-run-engine-contract`. The test register is regenerated.
- **Design:** `docs/platform/globaled-pim/v7.2/UNIFINDER-RUN-ENGINE.md`.

### 11 Dec 2026 12:20 AEDT, S1-Build-Writers: v7.2 UniFinder writers part 3 (descriptions), with the fee-list route and "not published for the year"; recorded before merge

- **Approval:**
  - Platform Admin, 07:15: "One PR: links, entry, descriptions".
  - Restart, 10:46: "Make sure its aligned with v7.2 flow no old jobs, need converted if required".
  - Addition, 11:20, relayed by COORD-S1: "Keep 2026 labelled; add the route to the writers PR".
- **Change:** Pilot migration `20261215060000`.
  - **Description writer** (`security.d74_description_batch_v1`, rollup target `d74-descriptions`): the stored `description_summary_v1` readings on the course's proven link copy become D74 proofs. The checks are converted from course-description-machine: cited spans on the same copy's page text, wording, shape, duplicates, locks and pending items.
    - A proved reading is admitted under the 10 Nov 2026 machine-admission policy. The receipt names the decided Layer 4 item.
    - The rest goes to Layer 4, capped at 400 waiting.
  - **Fee-list route:** `security.fee_schedule_register_v1`, with the public entry `public.svc_fee_schedule_register_v1`.
  - **Not published for the year:** D74 fees reason `FEE_YEAR_NOT_PUBLISHED`, mapped to the absence class `not_published_for_year`. The earlier value stays.
- **Rehearsed (rolled back), run 48684207121:** 36 descriptions admitted (USyd 21, UNSW 12, UoN 3) and 152 readings sent to Layer 4. Most went for shape: they are longer than the `enrich.course_description_*` limits.
- **Part 2 (entry) is not built.** It needs:
  - a pinned-model entry lane and a qualified model;
  - AI work is held until the OpenRouter balance reading is fresh;
  - no deterministic entry reads are stored;
  - the Platform Admin's decision on machine admission of heading-section rows (PR-A A1 says a person decides).
- **Guard:** `cf-247-v72-unifinder-writers-descriptions-contract`. The test register is regenerated.
