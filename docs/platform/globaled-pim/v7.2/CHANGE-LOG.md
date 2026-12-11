# v7.2 change log

Newest first. Times AEDT.

## 11 Dec 2026

- 11:45 — v7.2 UniFinder run engine (approved by name 11:19): declared-view capture (E19), pacing, transient retry, refusal reasons, run captures in the admitted qualification. Record: [UNIFINDER-RUN-ENGINE.md](UNIFINDER-RUN-ENGINE.md).
- 11:10 — v7.2 UniFinder writers part 1 aligned with the v7.2 flow after the 10:46 restart: renumbered `20261215040000`; legacy link logic converted; E5, E8 and E9 fixed. Record: [V72-UNIFINDER-WRITERS-AMENDMENT.md](V72-UNIFINDER-WRITERS-AMENDMENT.md).
- 08:30 — v7.2 UniFinder writers (approved by name 07:15): review recorded; part 1, the D74 official link writer (Pilot migration `20261215020000`), built and rehearsed. Record: [V72-UNIFINDER-WRITERS-AMENDMENT.md](V72-UNIFINDER-WRITERS-AMENDMENT.md).

## 10 Dec 2026

- 09:10 — v7.2 close (Pilot #2169) takes COORD additions (i) to (iii) and (v); (iv) week-grid month headings and fee lists with code and amount on separate lines are left out (approval by name needed). See [V72-CLOSE-READER-GAPS.md](V72-CLOSE-READER-GAPS.md).
- 08:45 — v7.2 close (approved by name 07:52, "build today") built and rehearsed: Pilot #2169, migrations `20261214110000` to `110500` (all six passed rolled back, runs 48407422368 and 48409108954). Record: [V72-CLOSE-READER-GAPS.md](V72-CLOSE-READER-GAPS.md).
- 07:05 — gold1-fix engine live (Pilot #2167, migrations `20261214100000` to `100500`): bodies read back by md5; live pick 0.26 s (intakes) and 0.55 s (fees and English) at 10 jobs; `aer.minimum_patterns` and `aer.grade_scale_patterns` set (general wording). COORD: look-back to 7 days and reader container redeploy.
- 06:40 — Reader fix built (approved by name 06:00): space-separated fee amounts and `amount_unparsed`; a university's own course data address as `page_view` `data_path` (migrations 20261214090000 and 090100, numbered above the parallel gold1-fix PR). See READER-FIX-SPACE-AMOUNTS-DATA-PATH.md.
- 06:40 — gold1-fix engine pull request (Pilot #2167, approved by name 9 Dec about 22:00, re-confirmed 06:15) finished and rehearsed: all six migrations pass rolled back (run 48385461622); picking D74 work takes 0.13 s (intakes) and 0.37 s (fees and English) against about 5 s before. D74 country scope moved from code to the setting `d74.countries` (Rule 0 item 7). Alert delivery checked: settings are on; the "Work queue alerts" scheduled task that collects alerts is not running (104 pending, none sent since 26 Nov). Record: [GOLD1-FIX-ENGINE.md](GOLD1-FIX-ENGINE.md).

## 9 Dec 2026

- 20:15 — G3 approved speed change built (Pilot #2165): website_v2_course identifier lookup as a union of indexed lookups, 0 differences on 200 live identifiers, about 1.15 s → 8 ms; baseline re-taken in the migration. PR-A: A7 executor cast fixed; all 11 migrations pass alone against live. Expansion agent finished: fees 23, intakes 44, English 1, entry 0, scholarships 1 universities on; blockers B1, B2, B4 added to PR-C (C7 to C9); entry tables read on demand (scheduled readers stay off, D82). D75 recorded void.
- 19:50 — PR-D built (D1 to D6: fee as printed, scholarship year, fee year on cards, Admin clean-up of retiring parts, engine-start buttons and 33 old addresses, configuration home with live Rules screen, closure outcomes with their source). UI map and SOPs regenerated and mirrored here; test register regenerated. PR-A fix: A4, A5 and A11 combined into one migration (the live dry-run gate runs each migration alone). PR-B #2161 and PR-C #2162 green, waiting for PR-A. Settings gates found by the expansion agent (entry.providers 18 of 53; entry.course_read_providers missing 26; Firecrawl target rules exclude 9 universities; scholarship minimum 30) put to the Platform Admin, whose sign-in alone can change them.
- 19:05 — PR-A built by three COORD agents in about 45 minutes and combined: A1 to A12, 13 migrations, 76 specs passing; rehearsals of the fee side passed. Gates measured: field modules on at Australian universities — intakes 37, fees 20, English 1, scholarships 1, entry 0; an expansion agent is drafting, qualifying and switching on the rest through the D72 gate (quality bars unchanged). Repeat work measured: reader 56% repeats in 48 hours, D74 2.75 judgements per row (fixed by A11, A12). Platform Admin 18:15: executive decisions delegated to COORD from 23:00 within v7.2 rules (charter exceptions still held).
- 18:15 — Roadblock measured across all Australian courses (PLATFORM-WIDE-ITEMS): fees stop at unapplied fee lists, unread or unlinked stored pages and D74 proof rules; D74 re-judges filled courses every 2 minutes. PR-A gains A11; S2-Build takes A3, A5, A9, A11 (COORD-20261209-022). PR-A target: rehearsal Thu 10 Dec, live Fri 11 Dec.
- 17:55 — PR plan consolidated to one PR per wave; **PR-A to PR-D approved by name (Platform Admin 17:45)**; PR-E after Website v3 go-live. Fee diagnosis: 106 of 111 test courses without a 2027 fee were never judged; the universities' own 2027 lists are stored but were not applied; the governed fee-list step only covers four providers written into engine code (PR-A A9). CQU and CSU 2027 fee lists activated (17:40) with CQU's course-code rule (row 161). CSU: 117253G, 117250K, 107739A restored to international from CSU's own 2027 fee list (events 140846 to 140848); 107934J raised as not offered (flag 17668258). Test set 28 of 134.
- 17:20 — PR plan written: 24 pull requests to finish v7.2 (8 admission, 7 untethering, 4 self-sustaining, 5 UI), plus 2 conditional and 2 after Website v3 go-live; 4 approved by name. Decision register added (D0 to D82, standing rules, C1 to C91). Flow page reviewed and published as version 4.3: Rule 0 and 9 Dec decisions added, register extended from D45, 13 closed decisions replaced by 6 open items, version history extended; D78 and C44 marked superseded (no fee-period conversion); D75 found unrecorded; D80 flagged for a GOLD2 check.
- 16:45 — v7.2 implementation record created in this folder (alignment matrix, admittance flow, field register, test cases, platform-wide items). Alignment 22 live, 12 partial, 5 missing of 39. Test set 28 of 131.
- 15:30 — Capture discipline (COORD-20261209-018): stored copy first; no whole-site crawl of a host crawled in the last 30 days; single named pages; link before re-capture.
- 15:25 — Golden pages: 18 specimens repointed to course-linked stored pages (Monash, UQ, RMIT, UTas, CDU, Divinity); 7 removed (QUT 5, Divinity 2); drift check resumed (3 at a time).
- 15:05 — False golden-page holds at Monash, UQ, RMIT and Divinity released with reason; drift check paused (Platform Admin approval).
- 15:05 — Entry reader PR approved (P1). CQU page re-find approved, then found to be provider-wide only (G1/P2). 27 earlier "no longer offered" closures to go through Layer 4.
- 14:20 — 19 courses raised as Layer 4 `not_offered` items with the university's own evidence; sheets mirror "Held / decision".
- 14:05 — Rule 0 item 8: one admittance flow for every case (Platform Admin). Recorded in admin CLAUDE.md (#1841) and Pilot CLAUDE.md and AGENTS.md (#2160, merged).
- 14:05 — CSU 117253G, 117250K, 107739A marked not for international students from CSU's own international page (events 140643 to 140645).
- 13:15 — Fix & Acceptance Register Summary recounted from its rows (827 items).
- 12:56 — OpenRouter account privacy, data policies and data trading confirmed off (Platform Admin).
- 11:10 — Golden pages seeded for fees (approve on match). Daily link and year-rollover check scheduled as a dispatcher row (08:13 AEDT). 19 failed search-vector jobs re-queued.
- 08:41 — Graduate Diploma counting rule (university's own all-country quote counts for India and Nepal).
- 05:31 — Platform-alerts job on; search vector builder scheduled; Rule 0 for Pilot approved.
