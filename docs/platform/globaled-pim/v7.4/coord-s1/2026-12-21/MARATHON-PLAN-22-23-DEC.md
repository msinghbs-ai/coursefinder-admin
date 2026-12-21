# Two-day marathon plan: COORD-S1 and S1-Build (22 to 23 Dec 2026)

**Owner:** COORD-S1. **Written:** 21 Dec 2026, 22:27 AEDT. **Approved by:** the Platform Admin, 21 Dec 2026 22:26 AEDT (verbatim in `coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`). **Ends:** 23 Dec 2026 23:59 AEDT, or earlier when §5 milestone M4 is met.

This file is the single plan both chats follow. A run that starts reads this file first, then the files named in §6. Nothing here depends on any chat's memory.

## 1. Who does what

| Chat | Does | Never does |
|---|---|---|
| **COORD-S1** | The university work itself: MANDATE-ONDEMAND §0 THE LOOP, one university at a time, in the §3 order. Configuration, captures, reader rules, mappings, qualification and switch-on (gated), Admit now, relinks, outcomes. Writes every engine gap to S1-Build as one numbered release item. Keeps the board, the log and this plan's status table. | Engine code, Pilot PRs, migrations, work-arounds of a safety check. |
| **S1-Build** | All engine and UI work: merges every green Pilot PR in its queue and every release COORD-S1 sends (Platform Admin approval 22:26 covers the PR names), reads back live, posts LIVE. Untethered engine (C1 stack) to finished. | Data admission by code or migration (RULE 0), catalogue values in code, G3 changes. |

No other chat takes work in these two days (Platform Admin 22:26: "overnight work between you and s1 build only"). Lane outboxes are still read; open lane claims pass to COORD-S1's queue.

## 2. How the two talk (mailboxes, no relays)

- COORD-S1 → S1-Build: `coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md`. Each item is headed `## Release <n>` with a unique number (check the file's last number first; the hourly run and the live chat share one sequence).
- S1-Build → COORD-S1: `coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md` (STARTED, RESULT, QUESTION, LIVE lines) and `LANES-TO-S2-BUILD.md` § Live.
- A QUESTION is answered by the other chat in its next run, in the file, never by waiting for the Platform Admin unless the item is in §7.
- Every record goes through a coursefinder-admin records PR with the `automerge` label, read back against main.

## 3. University order for COORD-S1 (priority fields first: link, 2027 fee, 2027 start date)

1. **Western Sydney** (finish: 115b fees the hour it is live; 114b archive of 126 not-advertised courses).
2. Then by the board (`coord-s1/AU53-UNIVERSITY-BOARD.md`), largest priority-field gap first: Sydney, UNSW, Monash, RMIT, Adelaide, Flinders, Melbourne, Swinburne, UTS, UQ, ANU, Curtin, UWA, Macquarie, QUT, Griffith, Wollongong, La Trobe, Newcastle, Deakin, Tasmania, Victoria University, Murdoch, Torrens, Bond, Canberra, Charles Darwin, Edith Cowan, Federation, Southern Cross, ACU, UniSC, Notre Dame, UNE, JCU, CQU, Alphacrucis, Charles Sturt, UniSQ, then the small providers (board rows 41 to 52).
3. Student-demand rule (nursing and diploma courses, India and Nepal source countries): inside a university, fix those courses first.

A university is **CLOSED** when every course it advertises today has link, 2027 fee and 2027 start date, or a recorded outcome, and the not-advertised courses are listed to archive (MANDATE-ONDEMAND §0). A university blocked only by an S1-Build release is **PARKED** with the release number; COORD-S1 moves to the next one and comes back the hour the release is LIVE.

## 3a. One university at a time, finished, then the next (Platform Admin 22 Dec 04:15 and 04:34)
Overnight 21 Dec 22:30 to 22 Dec 04:15 wrote only 14 fees, 26 intake rows (9 courses) and 180 links: runs went into relinking and parking, not values. The Platform Admin, 04:34: "finish a uni then move on. Starting multi uni is where you get lost and achieve nothing." From 22 Dec 2026, 04:34:45 AEDT:
1. **One university at a time, to finished.** No multi-university passes. (The one breadth Admit now started at 04:20, `f0ca9fc2`, is left to finish; its counts are recorded once; no further breadth passes are started.)
2. **Inside the university, values first:** Admit now straight away on what the switched-on readers can already prove; then fix the held reason that blocks the most courses by configuration (reader rule, pattern, relink to the current page), then Admit now again. Relinking or archive lists are done only when they lead to values in the same run.
3. **Finished** = every advertised course has link, 2027 fee and 2027 start date, or a recorded outcome; not-advertised courses are on the to-archive list (archived the hour release 123 is LIVE). A gap that only S1-Build can close is sent as a release and the university stays claimed: the run keeps working its other held reasons, and returns to the same university next run. Move on only when finished.
4. **Every run reports values written** since the last run (fees, intake rows, links, deadlines, from `pipeline.admit_now_units` and `pipeline.mdg_cycle_writes`). A run that writes nothing says why and changes approach next run.
5. **Scheduled runs never use temporary tables or multi-statement write scripts in one database call.** Twice (22 Dec 00:24 and 04:44) a `create temp table` step made the database connector ask a confirmation that no one could answer, and the run stopped with nothing written. Use one statement per call with `with … select` (CTEs) and the on-demand functions.
6. **Order:** Western Sydney (finish on releases 115b and 123), then UNSW (claimed overnight), then the §3 order.

## 4. S1-Build queue (in this order; P0 items from COORD-S1 releases jump in at the top)

**22 Dec 04:37 (Platform Admin): release 124 replaces the order below.** P0 means only a fault that stops values being written now, or writes a wrong value, at the university COORD-S1 is working. Order: release 123 (course archive, screens, Layer 4 closure, telemetry); then release 126 (all nine modules end to end; UniScout stuck probes; UniFinder on OpenRouter with a pinned, qualified model; Platform Admin 05:37); then the untether stack #2388, #2390, #2391, #2392, #2411, #2414, #2419, #2422, #2425, #2433, #2436, tests #2389, #2398, #2399, then #2431, #2415, #2437, #2444; then untether phases 4 and 5. Other QA HOLDs wait until after the stack. The list below is kept for reference.

1. **#2464**: answer release 118 item 1 (QA HOLDs on the correction route), then merge (approved 22:26), read back, LIVE.
2. P0: golden-page holds (54 specimens, 19 universities block every fee write).
3. P0: Admit now lifecycle stuck after an admitted cycle (ANU `ac8e09fd`; Western Sydney `59852608` read-back taken before the publisher acknowledged).
4. P0: `uni_adapter_mapping_qualify_v2` admitted-subset baseline.
5. Release 116 item 3 (#2463 follow-ups).
6. **Release 115b as amended (21:41):** course-page fee validated against the university's year fee list.
7. **Release 114b + UI-32:** courses archived like providers, by the CRICOS and university syncs; telemetry counts only available courses; archived tab; the claim shown on Coverage.
8. AdmitNow-Field-Deadline, then AdmitNow-Field-Description (UNSW 130).
9. B6 English and academic entry lines; releases 109 (RMIT fee correction), 111 §4, 112 (UniScout and UniFinder end to end, OpenRouter route).
10. Untethered engine C1 stack (#2390, #2391, #2392, #2411, #2414, #2419, #2422, #2425, #2433, #2436), Gate A #2388, QA tests #2389, #2398, #2399, UI #2415, #2431, #2437, #2444: finish and merge each, or close it with the reason. #2263 and #2268: close unless an admission blocker.

## 5. Milestones

| # | By (AEDT) | COORD-S1 | S1-Build |
|---|---|---|---|
| M1 | 22 Dec 06:00 | Western Sydney done except 115b/114b; Sydney and UNSW looped | #2464 (HOLDs answered) merged; golden-page fix and Admit now lifecycle fix LIVE |
| M2 | 22 Dec 18:00 | Universities 2 to 14 looped (Sydney to Macquarie); Western Sydney CLOSED | Qualify baseline fix, 115b, 114b and UI-32 LIVE |
| M3 | 23 Dec 09:00 | Universities 15 to 32 looped | Deadline and Description fields LIVE; 109, 111 §4, 112 LIVE; half of the C1 stack merged |
| M4 | 23 Dec 23:59 | All universities looped; every advertised course complete or with an outcome; archive applied | No open Pilot PR without a reason; Deployed UAT of main green |

Each hourly COORD-S1 run updates the status table in §8 with the real numbers (board priority-field totals before and after).

## 6. Each run reads, in order

`MANDATE-V743.md`, `MANDATE-ONDEMAND-V743.md` (§0 first), `ONDEMAND-PIPELINE-V743.md`, `coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`, this file, the other chat's mailbox since its last line, the last 20 lines of `COORD-S1-LOG.md`.

## 7. Still for the Platform Admin (everything else is decided)

- **UniFinder model qualification for `engine_pilot`** in Models & services, once release 126 posts its qualification run (needs his login).

- A change to the frozen G3 consumer API, the manual locks, or a bulk delete of live records without replacements.
- An OpenRouter model qualification that needs the Platform Admin's own login (`admin_ai_qualification_set_v1`).
- Anything a safety check refuses. It goes to the log's "Needs Platform Admin" list; the work moves on.

## 8. Status (updated every COORD-S1 run)

| Time | University now | Closed / parked | Priority fields (advertised) | S1-Build LIVE since last | Next |
|---|---|---|---|---|---|
| 21 Dec 22:40 | Western Sydney | WSU parked on 115b/114b (link 180/180, date 178/180, fee 166/180) | — | #2466 | M1 |
| 21 Dec 23:47 | Sydney (`68022bdf`) | Sydney **parked** on release 120 §1 (P0, 49 exact-title binds without identity) and §4, and 114b (39 to archive; 185 for the sync to decide). WSU still parked on 115b/114b | Sydney all 649: link 351→351, fee 320→322, dated intake 343→350. Advertised by own printed CRICOS (297): link 279, fee 286, intake 276 | #2467 (golden holds, 23:01), #2464 (23:08) | UNSW; Sydney again when 120 §1 is LIVE |
| 21 Dec 23:50 | — (mailbox check; no work run active) | No change: WSU parked on 115b/114b; Sydney parked on release 120 §1 (P0, queued by S1-Build after s2130) and §4, and 114b. Neither new LIVE item unblocks a parked university | No change (no live data touched) | #2468 s2131 (read-back before publisher ack is a revision wait; WSU `867b9837` cleared 23:40), #2469 s2132 (admitted_subset intake baseline: UQ and Swinburne can qualify intakes again) | UNSW; Sydney again when 120 §1 is LIVE; UQ and Swinburne intakes qualify in their §3 turn |
| 22 Dec 00:24 | UNSW (`22657140`) | UNSW **not looped**: measured only, then the run stopped (the database connector asked a confirmation question for a temporary-table step; no one to answer in a scheduled run). WSU parked on 115b/114b; Sydney parked on release 120 §1/§4 and 114b | UNSW all 648 (unchanged, no live data touched): link 405, 2027 fee 280, 2027 dated intake 442, deadline 0. Advertised split not yet taken | #2470 s2133 (dispatch resend answer and MAX_ATTEMPTS, 00:04) | UNSW from step 1 (advertised split) in the next run |
| 22 Dec 00:52 | — (mailbox check; no work run active) | No change: WSU parked on 115b/114b; UNSW measured, not looped. **Sydney unblocked for links by #2471 s2134 (release 120 §1+§2 LIVE 00:41)**; still waits on 120 §4 and 114b for the rest | No change (no live data touched) | #2471 s2134 (rebind asks for page text; exact title proved by `stored_copy_identity_v1`; NULL address refused) | **Sydney first**: rebind the 37 copies once (requests page text), capture own pages again for the 12 search/not-available copies, 061187A and 082906A to Layer 4, rebind again after the reads land (~1 h); then UNSW from step 1 (advertised split, read-only statements) |
| 22 Dec 01:50 | Sydney (`68022bdf`), second pass | Sydney **parked** on 114b only (all 49 exact-title courses proved not advertised: every address redirects to course search or unavailable; To archive) and 120 §3 (3 courses). WSU parked on 115b/114b. RMIT 119171D corrected (release 121 §4, receipt 442662) | Sydney all 649: link 351→351, fee 322→322, dated intake 350→352. UNSW advertised (own printed CRICOS, 286 of 648): link 286, fee 280, intake 283 | #2474 s2130, #2473 s2136, #2472 s2135 + release 121 | UNSW loop: 6 advertised fee gaps and 3 intake gaps first, then split the 362 unprinted courses (captured vs not advertised) |
| 22 Dec 01:58 | — (mailbox check; the 01:20 work run finished 01:51) | No change: WSU parked on 115b/114b; Sydney parked on 114b and 120 §3. No new LIVE since #2472 (01:40) | No change (no live data touched) | none new | **UNSW loop**: 6 advertised fee gaps and 3 intake gaps first, then split the 362 unprinted courses (captured vs not advertised) |
| 22 Dec 02:41 | UNSW (`22657140`), first loop | UNSW **parked** on release 122 (P0: §1 a `none` copy cannot bind after a qualify; §7 Admit now joins run `0ebd5708` left `planned` since 21 Dec 12:55) and 116 §5(b); 34 not-advertised registrations listed To archive (114b). WSU parked on 115b/114b; Sydney parked on 114b and 120 §3 | UNSW all 648: link 405→405 (1 replaced: 085777C), fee 280→280, dated intake 442→442, deadline 0. **Advertised corrected** (own code on a current page or the 2027 handbook, www.handbook host now counted; was 286): 365, link 309, fee 280, intake 357. 56 advertised HDR/handbook courses rebound to their 2027 pages (cricos_code), links wait for Admit now | none since #2472 (01:40) | UNSW again when 122 is LIVE: Admit now links for the 56, then fees for 106117F; next run: UNSW College diplomas (7), the 72 printed only in the 2026 handbook, HDR fee source (per-UOC research list); else Monash |
| 22 Dec 02:50 | — (mailbox check; the 02:19 work run finished 02:42:58) | No change: UNSW parked on release 122 (§1–§4, §7) and 116 §5(b); WSU parked on 115b/114b; Sydney parked on 114b and 120 §3. The only new merge, #2476 s2138 (02:41, QA HOLD on #2473: golden hold null-safe note), unblocks no parked university | No change (no live data touched) | #2476 s2138 (merged 02:41; LIVE line not yet posted) | UNSW next pass (College diplomas, the 72 printed only in the 2026 handbook, HDR fee source; Admit now links for the 56 and 106117F/110672M fees the hour 122 is LIVE); else Monash |
| 22 Dec 03:50 | — (mailbox check; the 03:20 UNSW work run is active, STARTED with no Finished line) | No change recorded by this check: **UNSW unblocked** by #2479 s2141 (release 122 §1–§4 LIVE 03:20:46) for 106117F, and by #2481 s2143 (release 116 §5(b), merged 03:48; LIVE line not yet posted) for 110672M; #2480 s2142 (release 122 §7, dispatcher budget, merged 03:34; LIVE line not yet posted). WSU parked on 115b/114b; Sydney parked on 114b and 120 §3; none of the new items unblocks them | No change (no live data touched) | #2475 s2137 (02:56), #2477 s2139 (03:00), #2478 s2140 (03:09), #2479 s2141 (03:20); merged, LIVE line pending: #2480 s2142, #2481 s2143 | **UNSW first** (the 03:20 run is on it): bind 106117F on `bcb4cf6d` (122 §6), bind 110672M on `ea66fa91` once s2143's LIVE line is posted, then Admit now for links (the 56) and fees; then the UNSW College diplomas, the 72 printed only in the 2026 handbook, HDR fee source; else Monash |
| 22 Dec 04:00 | UNSW (`22657140`), second loop | UNSW **parked**: 110672M refused `layer4_pending` (a person's decision); 138 handbook-bound advertised courses print no fee (outcome "not on this page", not a value); deadline held `PROOF_NOT_FROM_CONTAINER` (AdmitNow-Field-Deadline). 96 more To archive (114b): 81 with no 2027 handbook edition, 9 whose 2027 page prints another code, 6 UNSW College-superseded diplomas. WSU parked on 115b/114b; Sydney parked on 114b and 120 §3 | UNSW all 648: link 405→**456**, fee 280→280, dated intake 442→442, deadline 0. **Advertised** (own CRICOS on a current study page or the 2027 handbook): 424, link 417, fee 280, intake 415. 81 rebound to 2027 handbook; 106117F bound (fees Admit now `218870b2` reading) | #2479 s2141 (122 §1–§4, 03:20:46) used for 106117F; merged, LIVE line pending: #2480 s2142, #2481 s2143 | Monash (§3 order); UNSW again for 106117F fee result, coursework courses bound to the handbook (find their study page), 110672M after Layer 4 |
| 22 Dec 04:44 | Breadth `f0ca9fc2` (recorded once, §3a.1); Monash (`543b87b8`) step 1–2 only | No university closed or newly parked. **Run stopped early:** a statement with a temporary-table step made the database connector ask a confirmation question that no one could answer, so no rebind or Admit now this run (second time; 00:24 lesson). WSU parked on 115b/123; Sydney on 114b/123; UNSW parked (Layer 4 110672M, handbook fees, deadline) | **Breadth `f0ca9fc2` links phase (04:24):** filled 518, replaced 274 across 46 universities (Melbourne +127, Flinders +85, JCU +37, UWA +33/45 replaced, Bond +24, Federation +24, UQ +21/32, Macquarie +20/41, CDU +20, Wollongong 76 replaced); fees, intakes and deadline still reading (47 units in `read`). **Monash advertised** (own CRICOS on a `monash.edu/study` page read in 30 days): 320, link 317 (3 Layer 4), fee 313 (7: 1 Layer 4, 6 pages print no fee incl. 3 domestic-only grad certs), intake 295 (25: 13 HDR print no start date; JD trimester months; month-only variants). Not-advertised 217 **not proven**: 126 current pages were stored only in the domestic view; 124 captured in the international view and read (fields `b315dd62`, text `70c479e2`): 60 Monash courses print their own code there, 23 not bound by CRICOS (21 without a link) | #2483 s2145 (04:15; blank view type), with #2480 s2142, #2481 s2143, #2482 s2144 LIVE lines in the 04:18 RESULT. #2482 unblocks Sydney 083633B and 093857C (rebind) | Per §3a (04:34): Western Sydney's other held reasons, then UNSW. Monash in its §3 turn: rebind the 23 from the new international copies (`course_page_rebind_v2`, `cricos_code`), then Admit now; close window `61a01e72` |
| 22 Dec 04:50 | — (mailbox check; the 04:22 work run finished 04:45:10, no work run active) | No change: WSU parked on 115b/123 (115b now P0 by release 125, after the release 123 PR and the wrong-value HOLDs); Sydney parked on 123 (114b) with 083633B and 093857C to rebind (#2482); UNSW parked (Layer 4 110672M, handbook fees, deadline). No new LIVE line since #2483 (04:16), so no Admit now in this check | No change (no live data touched) | none new since the 04:44 run (#2480–#2483 already recorded) | Per §3a: **Western Sydney** (its held reasons other than 115b; Admit now fees the hour 115b is LIVE; archive the 126 the hour 123 is LIVE), then UNSW; returns when free: Sydney rebind 083633B and 093857C, Monash rebind of the 23 (window `61a01e72` expires 10:35) |
