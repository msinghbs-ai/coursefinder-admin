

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

**S2-Build, 25 Nov 2026 18:30 AEDT (Platform Admin 17:13, Portal Release 1 search activation): s1153 (Pilot #1616, migration `20261127020000`, edge function `portal-search-embed`) recorded before merge.** `public.portal_course_search_v1(p_args)` and `catalogue.portal_course_search_v1` are built to the as-built contract in the portal design doc. Stage 1 reads the words into filters from the live tables: country, state, campus city (with ABS urban-area postcodes so suburbs count), study level and budget. Stage 2 ranks with the existing `search.course_candidates_v1`. Fewer than 3 exact matches bring near misses and relaxations: third-cheapest fee + 5%, rounded up to A$1,000, within +30%. Vectors (`openai/text-embedding-3-small` via OpenRouter, data collection denied) live under a new profile `portal-default`, because the frozen `api.zoho_course_candidates_v1` uses the same ranker; Zoho and website results cannot change. The backfill runs on a new registry lane of the existing dispatcher (no cron job) in steps of 1,500; one statement for all 34,362 jobs timed out in rehearsal. A trigger re-queues a course when its semantic text changes. 1,690 active courses with no search document were sent to the existing refresh. The spec number moved to s1153 because S1-Build took s1152 and `20261127010000` first. Rehearsed on live data, rolled back: nursing under A$40,000 in Melbourne returns ACU Fitzroy and IHM North Melbourne first; data science masters in Sydney or Brisbane returns QUT, CDU, Sydney, UTS and Western Sydney. G3 75/48, 7,585 locks and active cron are unchanged (post-checks).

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
