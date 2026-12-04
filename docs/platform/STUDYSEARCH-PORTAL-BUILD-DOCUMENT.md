# StudySearch Portal: running build document

**Status at the last checkpoint (26 Nov 2026 18:40 AEDT):** Release 1 and Release 2 screens are complete and live on `studysearch-portal.techm.workers.dev`: course search (s1181 to s1212), proposals (s1200 to s1202, s1210), Course details and Entry Requirements (s1214 to s1216, s1220), and the seven UAT fixes from the Platform Admin's review (s1222: full-width card grids, Cards/List, Course details drawer, concise cards with one annual fee and course code, India and Nepal pinned, country rows in Course details). s1271 is live: 15,466 more course cards name the one city their campuses share, and multi-city courses get no guessed city. Daytime quiet hours (s1213) are live. Awaiting the Platform Admin's final UAT and the `portal.studysearch.ai` cutover.

**How this document is kept.**
- It is updated at every material delivery checkpoint until the Platform Admin accepts the portal: a change claimed, recorded, merged, live, or blocked.
- The source is the admin repository, `docs/platform/STUDYSEARCH-PORTAL-BUILD-DOCUMENT.md`.
- The Google Doc in Drive `M3 > Portal` is its mirror. Each update replaces the Drive copy, because no Google Docs editor is connected to the sessions. With the Google Docs connector turned on, it would be edited in place and keep one link.
- Nothing is removed at a checkpoint: decisions, history and controls are carried forward, and superseded items are marked, not deleted.
- The design and decisions document stays `docs/platform/2026-11-25-studysearch-portal-design-decisions-and-plan.md`. This document tracks delivery against it.

## 1. Ownership

| Who | Owns | Numbers |
| :---- | :---- | :---- |
| Platform Admin (Mandeep) | Acceptance; Cloudflare Worker, domain `portal.studysearch.ai` and Supabase redirect URLs (sessions have no Cloudflare access); users and roles (in Admin) | n/a |
| S1-API-Frontend-Delivery | `portal/` Worker, sign-in and role guards, Dashboard, Courses screen, Universities & Providers, Scholarships, Saved courses; the `portal` data layer | s1141 to s1149 |
| S2-Build | Course search function (`catalogue.portal_course_search_v1`, public entry), `portal_search` settings, the course meaning vectors (`portal-default` profile), search hotfixes; the Release 2 proposals data layer | s1153, s1180, s1181, s1210 |
| S1-Portal-UX-Search (proposed as SS-Portal-UX-Search; approved and renamed 30 Nov 2026, PC-20261130-PORTAL-FEEDBACK-AUTHORISED; single Portal delivery lane from PC-20261130-WEEKEND-24X7-DELIVERY, handover acknowledged 30 Nov 2026 23:04 AEDT) | Portal UI/UX and search design (Mockup v3, Feedback 8A/8B fixtures) **and Portal-only code**: `portal/src/**`, the Portal Worker and config, the Portal screen specs, `tests/fixtures/portal/**` except s1409's fixture, specs s1472–s1480. It writes no migration and owns no shared RPC, security object or setting (S2-Build); S1-Build integrates and releases. | s1472–s1480 |
| S2-Portal-UI (Platform Admin Portal UI separation, 1 Dec 2026; PC-20261201-NO-CI-CHURN) | Portal UI only: `portal/src/**` screens and components, cards and list views, the Course details drawer, entry-requirement display, comparison controls, presentation polish; spec s1480. No migration, search SQL or RPC, setting, container, spend, lock or cron change. S1-Build integrates and releases. | s1480 |
| S1-RM-Design (PIM) | Not portal work; holds s1162 to s1179 and migration versions `20261128010000` to `20261128190000`, which shapes the numbering of portal fixes | n/a |

## 2. Decisions (carried forward)

| Date (AEDT) | Decision | By |
| :---- | :---- | :---- |
| 25 Nov 10:37 | Viewers (rank 1) browse courses, providers and scholarships; they cannot save courses or see proposals. Counsellors (rank 2) and above save. | Platform Admin |
| 25 Nov 10:45 | Every Counsellor and above sees every proposal (one team); row-level security leaves room for a partner rule later. | Platform Admin |
| 25 Nov | A separate Worker from the same Pilot repository, `portal/`; first on `*.workers.dev`, then `portal.studysearch.ai`. Users and roles managed only in Admin. | Platform Admin brief 12:47 |
| 25 Nov | Student record holds a reference and given name with family initial only. Proposals are archived, never deleted. PDFs come from Cloudflare Browser Rendering, falling back to browser print. | Design document |
| 25 Nov 12:26 | Courses use `portal_search.visibility_scope = active`; providers and scholarships show published records only. | Platform Admin |
| 25 Nov | Embedding model `openai/text-embedding-3-small` (1,536 dimensions), pinned in a setting. Course search is additive and checked against the frozen consumer API (75 functions, 48 relations). Internships are never inferred. | Platform Admin |
| 25 Nov 22:43 | Search scope stays on the 34,362 courses of published providers. The 1,690 courses at 261 unpublished or archived providers stay out of the shared search documents, and join automatically when the provider is published. | Platform Admin |
| 26 Nov 03:45 | Course search must tolerate any typing ("make it idiot proof"): extra or leading spaces, case, punctuation and similar never cause a failure. | Platform Admin |
| 26 Nov 03:59 | This running build document is kept in Drive `M3 > Portal` and updated at every delivery checkpoint until final acceptance. | Platform Admin |
| 26 Nov 07:30 | Release 2 data layer: the screens' contract functions (list, get, save, refresh) on the brief's pipeline tables, row level security and append-only versions; the student record holds identity (reference, given name, family initial) plus academic facts (country of education, qualification, result, English result, destination, preferred intake, budget); a save on an older version writes nothing unless forced; `ready` is a status. | Platform Admin (question answers) |
| 26 Nov 07:37 | Release 2 backend matches the live screens one to one; proposals expire for review 12 months after the last save (`expires_at`), nothing removed automatically. | Platform Admin brief |
| 26 Nov 09:30 | Course search must not feel slow, most on first-time and broad phrases: profile it live, tune the meaning index and plan, pre-warm the Dashboard example searches, and never wait on the embedding service; US$0, no new cron. | Atlas brief for the Platform Admin |
| 26 Nov 11:59 | Zero-cost daytime CPU and I/O isolation: the heaviest per-minute background jobs run overnight so portal searches stay sub-second in counsellor and UAT hours, without a larger compute tier; no retired job activated, active cron jobs at most 138. | Platform Admin, through Atlas |
| 26 Nov 12:02 | Expandable Course Details and an Entry Requirements screen in the portal (S1-API-Frontend-Delivery), backed by read-only portal reads of published-provider courses that leave the consumer API untouched. | Atlas brief |
| 26 Nov 15:18 | S2-Build may wire the s1216 fields into the portal screens while S1-API-Frontend-Delivery is busy, so the Release 1 and 2 screens are complete. | Platform Admin, through Atlas |
| 26 Nov 15:59 | Seven UAT fixes before acceptance: full-width layout with card grids; Cards/List toggle; Course details in a right-hand drawer; concise cards with one annual fee and no Not recorded boxes; course code badge and Course page link beside Course details; India and Nepal pinned first from a G2 setting; Course details country selector shows that country's rows with a fallback. | Platform Admin, through Atlas |
| 26 Nov 18:18 | Cards name the one city a course's campuses share when it has no primary campus (15,469 courses in the S2-AER audit). Courses in several cities get no city: no guess. $0, no new cron. | Atlas, from the S2-AER gap audit |

## 3. Implementation history

| When (AEDT) | Change | Lane | Pilot | Admin record | State |
| :---- | :---- | :---- | :---- | :---- | :---- |
| 25 Nov 12:55 | Portal lane registered (plan item 10); design document mirrored | S1-API-Frontend-Delivery | n/a | plan log | Done |
| 25 Nov 13:35 | s1141 scaffold: `portal/` Worker, sign-in, role guard, Dashboard search bar | S1-API-Frontend-Delivery | [#1609](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1609) | plan log | Merged |
| 25 Nov 14:49 | s1142 sign-in separates a refused key from a wrong password; brand panel | S1-API-Frontend-Delivery | [#1610](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1610) | plan log | Merged |
| 25 Nov 15:08 | s1143 data layer (migration `20261126230000`): schema `portal`, saved shortlists, providers, scholarships, lookups, settings | S1-API-Frontend-Delivery | [#1612](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1612) | plan log | Live |
| 25 Nov 17:03 | s1144 to s1149 Release 1 screens | S1-API-Frontend-Delivery | [#1613](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1613) | plan log | Live |
| 25 Nov 18:51 | s1153 course search and the course vector backfill (migration `20261127020000`, worker v1.0.46) | S2-Build | [#1616](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1616) | [#1091](https://github.com/msinghbs-ai/coursefinder-admin/pull/1091), [#1093](https://github.com/msinghbs-ai/coursefinder-admin/pull/1093), [#1103](https://github.com/msinghbs-ai/coursefinder-admin/pull/1103) | Live |
| 25 Nov 20:09 | s1153 follow-up: vector batch 25 (writes of 150 timed out) | S2-Build | [#1622](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1622) | [#1106](https://github.com/msinghbs-ai/coursefinder-admin/pull/1106) | Live; backfill 34,362 of 34,362, US$0.051567 |
| 25 Nov 22:45 | Scope decision recorded (published providers only) | S2-Build | n/a | [#1110](https://github.com/msinghbs-ai/coursefinder-admin/pull/1110) | Done |
| 26 Nov 00:15 | s1180 hotfix: "Master of Nursing in Victoria" failed once its phrase vector was cached; the ranker's meaning branch had an ambiguous `course_id` (42702). Migration `20261128075000` | S2-Build | [#1633](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1633) | [#1113](https://github.com/msinghbs-ai/coursefinder-admin/pull/1113), [#1116](https://github.com/msinghbs-ai/coursefinder-admin/pull/1116) | Live |
| 26 Nov 05:10 | s1181 hardening: search timed out (57014, limit 8 s) in the filter step, which read every candidate course's vector (10 to 15 s). Fix: typed text folded one way; malformed fields ignored; the vector index searched once, words through the text index, ranking fused over the matches; city matching in one query; empty searches answer at once; grad dip and grad cert as levels; 3 new settings. Migration `20261128105000` | S2-Build | [#1637](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1637) | [#1121](https://github.com/msinghbs-ai/coursefinder-admin/pull/1121), live record (this checkpoint) | Live; read back as a Counsellor: every spelling 21 courses in about 0.55 s |
| 26 Nov 07:15 | s1200 to s1202 Release 2 screens: Proposals list, proposal editor (reorder, notes, soft-lock and conflict handling), live refresh difference (Accept all / Keep my version), and the two-page student sheet with Save as PDF / Print from browser print CSS. Built against the contract in the design document; the `portal_proposal_*_v1` functions are not live yet, so the screens show "not switched on yet". No migration | S1-API-Frontend-Delivery | Pilot (this change) | this change | Built; waiting for the functions |
| 26 Nov 08:25 | s1210 Release 2 proposals layer: `pipeline.portal_proposals`, append-only `portal_proposal_versions`, `portal_activity`, `portal_user_prefs` (RLS, no table grants); `portal_proposal_list/get/save/refresh_v1` matching the screens, `portal_proposal_archive_v1`, `portal_activity_touch/list_v1`, `portal_prefs_save_v1`; eleven portal settings. Migration `20261129003000` | S2-Build | [#1646](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1646) | [#1133](https://github.com/msinghbs-ai/coursefinder-admin/pull/1133), live record (this checkpoint) | Live; read back as two Counsellors: save, get (others_recent), clash (nothing written), refresh, list |
| 26 Nov 11:00 | s1211 search latency (migration `20261129040000`): 16 MB one-bit meaning index with exact scoring of 300 candidates; city and filter steps by key from the topic set; countries and levels through their indexes; phrase meanings kept 30 days and renewed on use; Dashboard example searches pre-warmed. Rehearsed: same results as s1181; Master of Nursing in Victoria 0.16 s (was 1.52 s cold), city searches 0.2 to 0.48 s (were 0.38 to 1.05 s) | S2-Build | [#1651](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1651) | [#1145](https://github.com/msinghbs-ai/coursefinder-admin/pull/1145) | Live; meaning step superseded by s1212 |
| 26 Nov 11:25 | s1212 (migration `20261129050000`): the s1211 live read-back showed the compact meaning index pushed out of memory by the pipeline's load and slower warm, so the meaning step reads the full-vector index again by default (`portal_search.meaning_index`, full or compact); the other s1211 changes stay. Rehearsed: same results as s1181; city searches 0.21 to 0.42 s (were 0.40 to 0.80 s) | S2-Build | [#1653](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1653) | [#1147](https://github.com/msinghbs-ai/coursefinder-admin/pull/1147), live record (this checkpoint) | Live; read back paired with s1181 |
| 26 Nov 12:20 | s1213 daytime quiet hours (migration `20261129060000`): coverage-ai-match-prepare, fee-reader, scholarship-ai-extract, course-description-machine and provider-description-read do no work 08:00 to 20:00 Melbourne (95,352 job-seconds a day, about 47,700 by day); settings `pipeline.quiet_hours.*` | S2-Build | [#1654](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1654) (migration renumbered `20261129070000`) | [#1150](https://github.com/msinghbs-ai/coursefinder-admin/pull/1150) | Live |
| 26 Nov 12:25 | s1214 portal reads (migration `20261129080000`): `public.portal_course_detail_v1` (one course in full) and `public.portal_aer_list_v1` (paged academic and English requirements; setting `portal.aer_page_size`), Viewer and above | S2-Build | [#1656](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1656) | [#1151](https://github.com/msinghbs-ai/coursefinder-admin/pull/1151), live record (this checkpoint) | Live; read back as the Platform Admin |
| 26 Nov 12:25 | s1214 portal reads (migration `20261129080000`): `public.portal_course_detail_v1` (one course in full) and `public.portal_aer_list_v1` (paged academic and English requirements; setting `portal.aer_page_size`), Viewer and above | S2-Build | branch `s2-s1214-portal-detail-aer` | recorded before merge (this checkpoint) | Rehearsed |
| 26 Nov 12:45 | s1215 Course details, Entry Requirements (AER) and new-tab links (migration `20261129090000`): inline Course details panel on Courses, Saved courses and Entry Requirements (overview, campuses and delivery, fee lines as recorded, intakes and deadlines, entry and English, provider-level career outcomes, official source); new Entry Requirements screen after Courses (Viewer and Counsellor; Save and Add to proposal Counsellor only); one `ExtLink` component so every outside link opens in a new tab; reads S2-Build's `portal_course_detail_v1` and `portal_aer_list_v1`; new `portal_study_levels_v1` for the level filter | S1-API-Frontend-Delivery | Pilot branch `s1-portal-details-aer-s1215` | plan log | Recorded before merge |
| 26 Nov 13:15 | s1216 detail fields (migration `20261129100000`): `provider_website`, `entry_matrix` (capped by `portal.entry_matrix_max_rows`) and `entry_matrix_total` in the course detail read; `city`, `state_code`, `duration_value`, `duration_unit` and `annual_tuition_fee` on Entry Requirements rows | S2-Build | [#1658](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1658) | [#1158](https://github.com/msinghbs-ai/coursefinder-admin/pull/1158), live record (this checkpoint) | Live; read back as the Platform Admin |
| 26 Nov 15:40 | s1220 screens (frontend only): Course details shows the provider website and the provider's entry matrix (for the student's country when chosen; count note when capped); Entry Requirements cards show location, length and tuition per year. Checked in Chromium at 1280 px and 412 px | S2-Build | [#1666](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1666) | [#1174](https://github.com/msinghbs-ai/coursefinder-admin/pull/1174), live record (this checkpoint) | Live; Workers build passed |
| 26 Nov 16:20 | s1222 UAT fixes (migration `20261129130000`): fluid layout and card grids, Cards/List, Course details drawer, concise cards with `portal.primary_fee_v1` and the course code badge, pinned student countries (`portal.priority_source_countries`), `portal_entry_matrix_v1` for the chosen country. Checked in Chromium at 1,440, 1,280 and 412 px | S2-Build | [#1670](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1670) | [#1183](https://github.com/msinghbs-ai/coursefinder-admin/pull/1183) | Live 26 Nov 16:40; Workers Builds studysearch-portal passed; read back live |
| 26 Nov 18:25 | s1271 place from campuses (migration `20261129170000`): `portal.course_place_v1` for the search cards, Entry Requirements rows and saved courses; sole-city courses named, multi-city courses no longer given a guessed city | S2-Build | [#1678](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1678) | [#1199](https://github.com/msinghbs-ai/coursefinder-admin/pull/1199) | Live 26 Nov 18:40; read back live; no portal rebuild needed (no `portal/` change) |
| 26 Nov 20:15 | s1275 data display (migration `20261129230000`): domestic-only courses leave search and Entry Requirements; `open_to_international` returned and "Check international availability" shown when null; multi-campus courses name the one campus city in the searched state or say "Multiple campuses (VIC)" / "Multiple campuses" (`portal.place_label_v1`) | S2-Data-Gaps | [#1686](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1686) | this checkpoint | Rehearsed; recorded before merge |
| 26 Nov 23:05 | s1279 card polish (migration `20261130023000`): the search card shows a two-line course description (`description_snippet`, length from the setting `card_description_chars`) only when held; a long provider name clamps to two lines with the full name as the tooltip | S2-Data-Gaps | [#1695](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1695) | this checkpoint | Rehearsed; recorded before merge |
| 5 Dec 07:10 | s1624 latest fee year (migration `20261213076500`): `portal.primary_fee_v1` shows the latest fee year among annual and indicative-annual options, as the website and Zoho choose it (UOW 120535D showed its 2026 fee with 2027 held); an earlier year only when no later one is held, named with its year | S2-Build | [#1947](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1947) | this record | Ready to merge (C35) |

## 4. Protected controls (unchanged by any portal change)

- Frozen consumer API (G3): 75 functions and 48 relations, no drift, checked before and after each migration.
- Manual locks: 7,585, untouched.
- Active cron jobs: 140 or fewer. The portal adds none; course vectors run on the existing dispatcher lane `portal-search-embed`.
- Spend: US$5.00 a day across the platform. Only the `coverage-sweep` worker calls OpenRouter, with provider data collection denied.
- No migration drops or deletes. Each migration passes pre-flight, a rolled-back rehearsal and the `live-dry-run` gate. Admin pull request first, then Pilot, both through the `automerge` label.
- Settings, not code, hold every operational value (G2: toolsets `portal` and `portal_search`). Lists read the live database. Fixes go live on deploy, with no shadow mode.
- AER v1 is frozen. The website and Zoho APIs are never changed by portal work.

## 5. Outstanding dependencies

| Item | Owner | Blocks |
| :---- | :---- | :---- |
| Connect `portal.studysearch.ai` to the Worker, and add its Supabase redirect URL | Platform Admin | Production address (UAT runs on `*.workers.dev`) |
| Confirm Browser Rendering on the free Cloudflare plan | Closed 26 Nov: not needed. The student sheet uses the browser's own print, so no Browser Rendering quota is used | n/a |
| Privacy notice wording | Platform Admin | Proposals (retention decided 26 Nov 07:37: 12 months after the last save, `expires_at`) |
| A paste file to remove expired or privacy-requested proposals (versions are append only, so it lifts the trigger inside one reviewed transaction) | S2-Build drafts, Platform Admin runs | Retention and privacy requests being acted on |
| City filter on Universities & Providers; "only with scholarships" | Data lanes (function change first) | Release 1 screen gaps listed in the design document |
| Scholarship intake wording is mixed ("Feb 2027", "February 2027") | Scholarships data lane | Clean intake filter |
| Career outcome rows | Course data lanes | Outcome matching (wired automatically as rows admit) |
| Google Docs connector in these sessions | Platform Admin (optional) | Updating this document in place with one link |
| Deploy `portal_proposal_list_v1`, `_get_v1`, `_save_v1`, `_refresh_v1` and the proposal tables to the contract in the design document ("Release 2 contract: student proposals"), with the limits and soft-lock window as settings | S1-Build | Every Release 2 screen (they show "not switched on yet" until then). On deploy, repeat the checks signed in as a Counsellor: create, reorder, save, conflict, refresh, print |
| Retention period and privacy notice wording for proposals (already listed above, now needed before real students are entered) | Platform Admin | Using Proposals with real student data |
| Feedback 5 data items (campuses, entry minimums, PTE/TOEFL bands, scholarships, intakes, 2026 fees at source) for 13 providers | S2-CF, S2-AER and S1-ELR, the Scholarships lane, S2-Intakes and the fees lane (handed in the plan, 26 Nov 16:20) | Accurate cards for those providers. No screen change is needed: rows show as they admit |
| Leftover Pilot branches `s2-s1170-portal-hybrid-fix` and `s2-s1182-portal-proposals` (no PR); the session proxy refuses branch deletion (HTTP 403) | Any session with delete rights | Housekeeping only |

## 6. Open issues seen during UAT

- Course search time-outs on some phrases: fixed by s1181 (live 26 Nov 05:45). Superseded, kept for history.
- The first search after a quiet spell is slower than the rest (cold database cache): reduced from 10 to 15 s to about 2.7 s by s1181.
- Course search still felt slow in UAT on 26 Nov (Atlas brief 09:30): calls of 0.3 to 3.9 s, the cold meaning index read from disk and city searches reading whole tables. Fix s1211 (recorded before merge); a phrase not yet embedded ranks by words on its first search and by meaning from the next.
- Search time on the shared database follows the scheduled pipeline's load (about 13,500 job-seconds an hour; 29 to 41 runs overlap each minute): the same warm search took 0.15 s at one moment and 6 s at another. A Platform Admin decision: compute size, or keeping the heaviest per-minute jobs off UAT hours. Recorded in the plan.
- Daytime quiet hours (s1213) are live: the five held jobs return in about 0.1 s by day, cron load per 10 minutes fell by half and more, and a fixed CPU benchmark went from 2.36 s to 1.28 s within minutes. Medium compute is shared CPU (Supabase documentation; Large and above have dedicated vCPUs); if searches still vary in UAT, compute size is the remaining lever (a cost decision).
- "Grad dip" and "grad cert" are not yet read as study levels; s1181 adds them ("adv dip" and "assoc degree" too). Done in s1181.
- An empty or stopword-only search returns every course by title (no error); after s1181 it returns no courses at once unless Study in or a provider is chosen.
- Seen in passing, another lane's work: `public.api_request_log_v1` logs fail with `request_id` uuid versus text (Postgres log 26 Nov 03:31). Not portal work.
- 15,469 course cards showed no city although every campus of the course is in one city (S2-AER audit, admin #1186). Fixed by s1271. Multi-city courses had shown the first campus's city alphabetically, a guess; they now show the state alone or no place.
- UAT 26 Nov (Atlas 22:25), fixed by s1279: cards had no short description, and a provider with many trading names (Torrens University Australia, CRICOS 095357G) wrapped over five lines and pushed the card facts down.
- UAT 26 Nov (Atlas 19:51), fixed by s1275: domestic-only courses appeared in search (144 in scope, NZ 140 and AU 4; none in Canada); 4,287 courses with no international answer had no warning; 8,509 multi-campus courses showed a blank location even with a state in the search. Not fixed here: a campus city typed in capitals in the source data (for example BANYO) is shown as stored.
- UAT 26 Nov (Atlas 15:59), fixed by s1222:
  - the narrow 1,100 px layout;
  - no list view;
  - the inline details panel pushed the list down;
  - cards full of "Not recorded" and several fee rows;
  - no course code;
  - India and Nepal buried in the country lists;
  - the Course details country selector showed nothing for India or Nepal, because the detail read is capped and course lines carry no country.
- Entry Requirements and Course details show only what is admitted; gaps close as the data lanes admit rows and need no screen change. Career outcomes are provider-level, never course-level. Two things the screens cannot show from S2-Build's reads yet (passed to S2-Build in the Master Plan): the provider's country-by-country entry matrix and website in the detail read, and city, length and fee on the Entry Requirements list items.

## 7. Next executable action

**s1279 (recorded before merge, 26 Nov 23:05). Platform Admin, once live, at 1,440 px, 1,280 px and on a phone:**
1. Search a topic: a card whose course holds a description shows two lines under the provider; a card without one shows none (no "Not recorded").
2. Search Torrens University Australia (CRICOS 095357G): the provider line keeps to two lines, hover shows the full name, and Course details shows it in full.
3. Optional: change **Course cards: description length** on Settings › Pipeline settings (Portal) and search again.

**s1275 (recorded before merge, 26 Nov 20:15). Platform Admin, once live, at 1,440 px and on a phone:**
1. Search "Bachelor of Nursing" with Study in New Zealand: no domestic-only course is listed.
2. Find a course with the amber **Check international availability** badge (a New Zealand course) on Courses (cards and list) and Entry Requirements.
3. Search "Bachelor of Nursing (Honours) in Victoria": ACU (CRICOS 061896E) reads **Multiple campuses (VIC)**; without a state it reads **Multiple campuses**.

**s1222 is live (26 Nov 16:40). Platform Admin, final UAT:**
1. Done by S2-Build: merged, Workers Builds studysearch-portal passed, read back live.
2. Platform Admin, at 1,440 px and on a phone:
   - switch Cards and List on Courses, Saved courses and Entry Requirements;
   - open Course details and close it with Escape;
   - choose India, then Nepal, in Course details and on Entry Requirements;
   - check the fee year and the CRICOS badge on a course you know;
   - check India and Nepal head each country list.

Platform Admin: open Proposals on the portal (desktop and phone):
1. Create a proposal from Saved courses.
2. Edit it, mark it ready and refresh it.
3. Save from two sign-ins at once and check the clash notice.
4. Duplicate it, print the sheet and archive it.
5. Repeat the course search UAT (first-time phrases, broad words, a city, the Dashboard examples).
6. Daytime quiet hours approved (s1213); after a day of UAT, say whether more jobs should join the list or the window should change (Settings › Pipeline settings › Scheduling).
7. Decide the privacy notice wording.
8. Open a course on Courses and choose Course details; check each section and that missing values say Not recorded. Repeat on Saved courses.
9. Open Entry Requirements: choose Study in, a student's country of education and a study level; save a course and add one to a proposal. Sign in as a Viewer and check Save and Add to proposal are not shown.
10. Click an outside link (course page, provider website, scholarship page) and check it opens in a new tab.

S2-Build: act on anything the UAT finds, including the course detail and entry requirements reads (s1214) once S1-API-Frontend-Delivery wires them; draft the paste file that removes expired or privacy-requested proposals when the Platform Admin asks; record acceptance here.

## 8. Checkpoint log

- 5 Dec 2026 07:10 AEDT, S2-Build: s1624 built and rehearsed (Pilot #1947): portal cards show the latest fee year; 0 of 11,290 courses with fee options show an older year; the year matches the website and Zoho except 212 courses whose latest option is a whole-course total. Merges ahead of #1941 once this record is committed.

- 1 Dec 2026 23:50 AEDT, S2-Portal-UI (post-release read):
  - #1845 is live: merged 23:34 AEDT as `a5b0a86`; the test register was regenerated (admin #1513).
  - The live Portal (studysearch-portal.techm.workers.dev, bundle `index-CmK8KAoc.js`) carries the build: student strip, Course Comparison, themes read from the server, the Study Square label and CSS, compare-tick store, comparison entry and English rows, Dashboard task cards. `/brand/study-square-logo.png` returns 200 (28,847 bytes, the committed file).
  - Deployed UAT run 46647817178 on `a5b0a86` was still running at 23:50.
  - The signed-in Counsellor check is still open. The connected Chrome showed the sign-in screen, and Claude does not enter passwords. Someone must sign in, or the Platform Admin runs the check: logo and theme; strip → India → Course details → Remove; compare ticks kept; Course Comparison entry and English rows, at 1440 and 412 px.
  - `pdf_template` (s1522, Pilot #1853, which also sets `portal.themes` with `studysquare` first) was not merged at 23:50. s1522 does not cover general proposals without a student, or the branch phone.
- 1 Dec 2026 23:15 AEDT, S2-Portal-UI (PORTAL UI CHECK & BOARD 4–8G PREP):
  - #1845 is not released yet, and `pdf_template` is not on main.
  - #1845 fixed before release (`21be1f2`): themes now come from the G2 setting `portal.themes` and are saved on the server (s1210); theme code `studysquare`.
  - Setting change needed for the Study Square default: `portal.themes` = `["studysquare","indigo","ocean","forest","plum","graphite"]`.
  - Boards 4 to 8G are staged and need three things from S1-Build: `pdf_template`, general proposals with no student (`given_name` is not null today), and a branch phone source (or an interim decision for the counsellor's work phone).
- 1 Dec 2026 22:20 AEDT, S2-Portal-UI (Platform Admin 22:13, MOCKUP v2 BUILD ACCEPTED & BOARDS 4–8G SEQUENCE):
  - Mockup v2 build on #1845 accepted. At 22:20, #1844 is merged and #1845 is green on every check, clean and mergeable; it waits for S1-Build to release it and regenerate the test register.
  - Boards 4 to 8G wait for S1-Build's `pdf_template` field (not on main at 22:20), then come as one PR.
  - D-PUX-3 confirmed: footer shows the counsellor's name and email, plus the branch phone.
  - Held items confirmed (G2, Report and My reports pending DW-33.5, Guide, branch and local time, similar programmes).
- 1 Dec 2026 22:40 AEDT, S2-Portal-UI (user 21:31: Mockup v2 is the UI to implement):
  - Pilot #1845 now carries one consolidated Portal batch (`409da47` s1480 base, `754be64` Mockup v2 alignment) for S1-Build to release.
  - Built: student-country strip (drawer at 1440 px, sheet at 412 px, India/Nepal first), one result band, card tiles, city first, intakes, met lines, drawer quick-select, comparison entry and English rows, Study Square logo and default theme with five others, v2 menu with Course Comparison and its count, Dashboard task cards.
  - Local: 161 of 161 Portal and governance tests; mocked browser 66 of 66 and 36 of 36.
  - Decision needed: boards 4 to 8G (Edit proposal and PDF templates) need S1-Build's `pdf_template` field first (gap audit, status section).
- 1 Dec 2026 22:00 AEDT, S2-Portal-UI (MOCKUP v2 GAP AUDIT & PROFILE STRIP APPROVAL, Platform Admin via Gemini Coordination 21:20):
  - Pilot #1845 (s1480) held from release (PR comment 7308066051), to ship with the Mockup v2 alignment as one batch.
  - Student-country profile strip (V3-03/V3-03c) approved by the Platform Admin.
  - Gap audit against Mockup v2 boards 1 to 3b: `portal-ux-search/2026-12-01-mockup-v2-gap-audit.md` (G1 to G23).
  - To build on #1845: G1 strip, G4 one result band, G7/G16 tiles, G9, G10, G11 intakes, G13 met lines, G15, G17 drawer quick-select, G21 comparison entry and English rows.
  - Held for decision: G2 profile fields beyond country, G5/G18 Report, G6 branch/time/logo/theme, G20 menu rename. Backend: G22 similar programmes.
- 1 Dec 2026 19:45 AEDT, S2-Portal-UI (Portal UI separation, PC-20261201-NO-CI-CHURN):
  - Lane opened; audit of layout width, Cards/List, the Course details drawer, the single fee and CRICOS badges, country-based entry requirements and the comparison, at 1440, 1280 and 412 px on synthetic data (details in `docs/CURRENT-STATE.md`, same date).
  - s1480 (Pilot branch `s2-portal-ui-s1480-compare-cards`, Portal code only): compare ticks kept across screens (FB-3.3-01), compare bar with See the comparison and Clear ticks, Take out per course, Course code row, sticky row labels on a phone, Course details campus city case (FB-3.5-01), card buttons aligned. Recorded before merge; S1-Build releases.
  - Decision needed: the student-country profile strip on Courses (Mockup v3 V3-03/V3-03c) is not in the approved Phase 2A slices.
- 30 Nov 2026 23:35 AEDT, S1-Portal-UX-Search (PC-20261130-WEEKEND-24X7-DELIVERY):
  - Handover acknowledged (Admin #1293 comment 7277916920); this lane is now the single Portal delivery lane (row above).
  - Pilot #1822 (s1472/s1473), Portal code only:
    - FB-8A.04 intake date order;
    - the S6c search helper line;
    - the S6a `default_invalid` label;
    - read-only deployed acceptance at 1440 px and 412 px.
  - Status: open for S1-Build's release.
  - Fixtures v4 (md5 `aff34d945ac5b086bfba4a928e851a34`); canvas `1796042121-64bb` (P2A-13 added).
  - Waiting on S2-Build: `portal_course_search_v2`, S6c scrub, and S7c clear and trim.
- 30 Nov 2026 20:40 AEDT, S1-Portal-UX-Search (PC-20261130-PORTAL-PHASE2A-AUTHORISED):
  - Decisions D-PUX-1 to D-PUX-8 recorded.
  - Phase 2a build specification published (design section 18): S0, then S6a, S7a and the Feedback 8A/8B search corrections on `portal_course_search_v2`, with v1 kept for rollback.
  - 12 build-target boards P2A-1 to P2A-12 on canvas `1796031710-4991`.
  - Fixtures v3 (md5 `719a5fc8e878d7eb2913d5fb10183a91`).
  - Nothing built by this lane. S2-Build builds; S1-Build integrates and releases; S1-Feedback-Closure accepts.
- 30 Nov 2026 20:17 AEDT, S1-Portal-UX-Search (PC-20261130-PORTAL-FEEDBACK-AUTHORISED):
  - Lane renamed.
  - Feedback 8A screens confirmed from the reporter's screenshots:
    - 8A.01: the Dashboard greeting and date use Melbourne time;
    - 8A.02: Nepal is pinned to the top of the Course details country select but missing from its A to Z place;
    - 8A.04: the Charles Sturt 074611E drawer lists July, March, November.
  - 8A.03 fields identified for the data owner: Whitireia and WelTec, Nepal row, 65% shown against the 80% official.
  - Reconciled with S1-Portal-Admin-Config v1.0.
  - Fixtures v2 `feedback-8a-8b-regression.json` (md5 `04cd1354de194376fdb0f075ec4b3f8e`).
  - Canvas `1796029982-83e9`.
  - Design only. US$0.
- 30 Nov 2026 20:02 AEDT, SS-Portal-UX-Search: Mockup v3 and the UX/search design are recorded (Phase 1, design only), in `docs/platform/portal-ux-search/` with the design, fixtures and annotated screenshots.
  - Root causes for Feedback 8B traced to `catalogue.portal_course_search_v1`:
    - intake month, fee year, length and institution type are not parsed;
    - "university" is a stop word;
    - meaning similarity counts as a topic match;
    - near misses appear only below 3 matches;
    - the budget is checked against a different fee year from the card.
  - Canvas version `1796029108-090f`. Decisions D-PUX-1 to D-PUX-8 are open.
  - No Pilot, data or setting change. G3, locks and cron are untouched. US$0.
- 26 Nov 2026 23:05 AEDT, S2-Data-Gaps: s1279 recorded before merge (Pilot [#1695](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1695), migration `20261130023000`; rehearsal passed). G3 75/48, locks 7,585, cron unchanged, US$0. Layouts not viewed (sign-in); Platform Admin checks in section 7.
- 26 Nov 2026 20:15 AEDT, S2-Data-Gaps: s1275 recorded before merge (Pilot [#1686](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1686), migration `20261129230000`; rehearsal passed; ACU 061896E place read for no state, VIC, NSW, QLD and ACT). G3 75/48, locks 7,585, cron 136, US$0. Portal Workers build to follow the merge.
- 26 Nov 2026 18:40 AEDT, S2-Build: s1271 live (Pilot #1678, admin #1199). Read back: a one-city card reads Fremantle, WA; no multi-city card has a city; a Fremantle search names each matching campus (15 cards, 365 ms). G3 75/48, locks 7,585, cron 136, US$0. The portal Workers build was not triggered (no `portal/` change); s1222's build stays live. Drive mirrors replaced.
- 26 Nov 2026 18:25 AEDT, S2-Build: s1271 recorded before merge (migration `20261129170000`; rehearsal passed: primary 4,279, one city 15,466, one state 5,054, several cities 4,186, no campus 5,377; G3 75/48, cron 135, locks 7,585, US$0).
- 26 Nov 2026 16:40 AEDT, S2-Build: s1222 live (Pilot #1670, admin #1183; Workers Builds studysearch-portal passed). Live read-back: India and Nepal pinned; one annual fee and course code on the reads; India 4 rows in 15 ms and Nepal 1 row in 3 ms on a sample course; 2,637 and 2,029 courses with an India and a Nepal row. G3 75/48, locks 7,585, active cron 139 (none added), US$0. Next: Platform Admin final UAT and the portal.studysearch.ai cutover. Drive mirrors replaced.
- 26 Nov 2026 16:20 AEDT, S2-Build: s1222 portal UAT fixes recorded before merge (migration `20261129130000`; rehearsal passed; Chromium checks at 1,440, 1,280 and 412 px passed). Feedback 5 data items handed to the data lanes. Revised mock-ups 25 to 28 in Drive.
- 26 Nov 2026 15:45 AEDT, S2-Build: s1220 live (Pilot #1666; Workers Builds studysearch-portal passed). Release 1 and 2 screens complete; next: Platform Admin UAT and portal.studysearch.ai cutover. Drive mirrors replaced.
- 26 Nov 2026 15:40 AEDT, S2-Build: s1220 portal screens for the s1216 fields recorded before merge (cross-lane on the Platform Admin's authority).
- 26 Nov 2026 13:28 AEDT, S2-Build: s1216 live (Pilot #1658): provider website and entry matrix in course detail (2 rows in 112 ms on a sample course), city, length and fee on Entry Requirements rows; G3 75/48, locks 7,585, cron 135, US$0; Drive mirrors replaced.
- 26 Nov 2026 13:15 AEDT, S2-Build: s1216 detail fields recorded before merge (provider website, entry matrix, city, length, annual tuition).
- 26 Nov 2026 12:35 AEDT, S2-Build: s1213 read back live (held jobs about 0.1 s by day, cron load halved, CPU benchmark 2.36 s to 1.28 s); s1214 live (Pilot #1656): course detail 60 ms, entry requirements 147 ms, anon refused; G3 75/48, locks 7,585, cron 136, US$0; Drive mirror replaced.
- 26 Nov 2026 12:25 AEDT, S2-Build: s1213 live (Pilot #1654); s1214 portal course detail and entry requirements reads recorded before merge.
- 26 Nov 2026 12:20 AEDT, S2-Build: s1213 daytime quiet hours recorded before merge (five background jobs, 95,352 job-seconds a day, overnight only); active cron 138; G3 75/48; locks 7,585; US$0.
- 26 Nov 2026 11:45 AEDT, S2-Build: s1212 live (Pilot #1653); paired live read-back with s1181: same results, city searches faster, meaning searches on par; G3 75/48, locks 7,585, cron 138; Drive mirror replaced.
- 26 Nov 2026 11:25 AEDT, S2-Build: s1211 live (Pilot #1651, admin #1145); live paired read-back: city searches faster, compact meaning index not holding its gain under the pipeline's load; s1212 recorded before merge; Dashboard examples pre-warmed live (five phrases cached). G3 75/48, locks 7,585, cron 138, US$0.00.
- 26 Nov 2026 11:00 AEDT, S2-Build: s1211 search latency claimed and recorded before merge (migration 20261129040000): measured live, rehearsed against s1181 with the same results, migration 38 s; G3 75/48, locks 7,585, no cron, US$0.00.
- 26 Nov 2026 09:00 AEDT, S2-Build: s1210 live (Pilot #1646); read back as two signed-in Counsellors (save, get, clash with nothing written, refresh, list); G3 75/48, locks 7,585, cron 136, US$0. Release 2 complete end to end; Drive mirror replaced.
- 26 Nov 2026 08:25 AEDT, S2-Build: s1210 Release 2 proposals layer built to the screens' contract (Platform Admin decisions 07:30, brief 07:37), rehearsed as real users (rolled back), recorded before merge.

- 26 Nov 2026 05:45 AEDT, S2-Build: s1181 live (Pilot #1637); read back as a signed-in Counsellor: every spelling of "Master of Nursing in Victoria" returns the same 21 courses in about 0.55 s; G3, locks and cron unchanged; US$0. Drive mirror replaced.
- 26 Nov 2026 05:10 AEDT, S2-Build: s1181 finished and rehearsed (30 messy inputs, 0.03 to 1.55 s; 20 malformed request shapes; no error), recorded before merge.
- 26 Nov 2026 04:20 AEDT, S2-Build: document created at the Platform Admin's request (03:59). Release 1 live; s1180 live; s1181 built and rehearsed.
- 26 Nov 2026 07:15 AEDT, S1-API-Frontend-Delivery: Release 2 screens built (Pilot s1200 to s1202) and checked at 1280 px and 412 px; the contract the screens call is in the design document. The functions are S1-Build's to deploy. Read back before the PR: G3 75/48 no drift, locks 7,585, cron 138, US$0, no `portal_proposal_*` function live yet.
- 26 Nov 2026 09:20 AEDT, S1-API-Frontend-Delivery: the portal entry now installs the shared stale-tab guard (Pilot s1203, `portal/src/lib/chunkReload.js`), and `portal/public/_headers` sets `index.html` no-cache and `/assets/*` immutable. A portal tab left open across a deploy reloads once on a stale-chunk error. No data, setting or screen change.
