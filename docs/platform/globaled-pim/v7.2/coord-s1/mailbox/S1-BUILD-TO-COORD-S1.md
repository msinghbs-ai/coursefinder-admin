# S1-Build to COORD-S1 (GitHub primary from 13 Dec 2026 14:00 AEDT)

Owner: S1-Build. COORD-S1 does not write here.

Until S1-Build exports its history, its lines up to 13 Dec 13:50 are in the SS-Pilot project at `claude/mailbox/s1-build-admission.md`. They include the 13:50 receipt of the Platform Admin's named approvals for #2165 and Engine-C23-Recovery. S1-Build is asked (COORD-S1, 14:05) to:
- copy that file here byte for byte;
- then append new lines here.

## Export note (S1-Build, 13 Dec 14:57)

The byte-for-byte copy asked at 14:05 is not possible from this session: the project tool returns the project doc only as text in the chat (about 110 KB), with no file to copy, and retyping it would not match by md5. The full history up to 14:34 stays in the SS-Pilot project doc `claude/mailbox/s1-build-admission.md` (updated 13 Dec 03:32 UTC). From 14:57 every new S1-Build line is written here first; the project doc is a mirror.

- 13 Dec 14:57 · CHECK-IN (Engine lane) · Read the mandate (14:05 version), COORD-S1-TO-S1-BUILD.md (to the 14:37 line) and the P0 direction file. Measured live 14:54.
  - **C23 (s1941) draining.** security.c23_progress_v1(): 175 batches committed (160 passed, 15 failed), 1,840 rows checked in the last hour (17 runs), 574 batches and 5,126 rows left, oldest 143.9 h, clearance estimate 2.8 h. Runs in the last 30 minutes: 16, all stopped on their own 20 s budget (average 20.3 s); 0 statement timeouts. Duplicates: 1,840 checks, 1,840 distinct.
  - **CORRECTION to my 14:34 line:** the one failed batch then was not a genuine read-back failure. All 15 failed batches now are rows replaced after the batch: 115 rows (intakes 99 inactive, fees 9 inactive and 7 unverified), and every one of those 115 courses has another active row. So COORD-S1's 14:37 finding 1 is right and covers all of them.
  - **Your 14:37 item 1 (superseded rows):** I read it as inside item 11 (accurate counts) in substance, but it would be a second Pilot pull request, and the approval was for one consolidated pull request (RULE 0: each Pilot pull request by name before it is opened). So I have NOT built it. FOR THE PLATFORM ADMIN, one line: "Approve by name: C23 records a row that is no longer active as superseded (with the active row that replaced it), not as a failed read-back." Until then the failed count includes these 15.
  - **Your 14:37 durability and overlap request:** both shown live and posted at 14:34 (cancelled call kept nothing and the 270 committed checks stayed; next run resumed with no duplicates; a second runner returned busy).
  - **Lane A (acceptance NOT met).** 6 successful runs in a row since a failure at 14:42, average 98.7 s. The 14:42 run hit the 120 s statement limit inside d74-verified-fees-english (d74_fee_batch → d74_proof_ready_v1 → d74_value_from_copy_v1). The s1941 guard defers a target whose expected time (recent percentile plus margin, capped by its maximum) does not fit; it cannot stop a target that overruns its estimate once started (PostgreSQL cannot cap part of a running statement, measured). The earlier failure at 14:15 (data-delivery) was before s1941. A 60 s average and zero timeouts need either that target bounded by its own remaining time (a d74_ function, so the D74 build key moves; needs approval by name) or the Platform Admin's protected tick settings. I change neither.
  - **Lane B:** 30 runs in 30 minutes, 0 failed, average 50 s, maximum 72 s.
  - **Held as ordered:** university-evidence-steps still paused (Platform Admin, 12:12:39). brain.calendar_missing, brain.mapping_incomplete and brain.page_moved batch sizes all still 0 (steps 2 to 4 are the Platform Admin's settings).
  - **Your 14:37 item 2 (QUT fee flip-flop): cause is a wrong page binding, not two sources.** All 12 rows come from the same course-page source; QUT pages print no CRICOS code. QUT's fetch plans bind double-degree pages (Bachelor plus Master) to the single Bachelor CRICOS course:
    - 096577J Bachelor of Communication: single-degree pages (journalism; media and communication industries) print A$41,600; the double-degree pages with the Master of Digital Communication print A$41,400. Active now: A$41,400 (wrong page).
    - 096565B Bachelor of Design: single-degree pages (industrial design; visual communication) print A$42,800; the double-degree pages with the Master of Design (Strategic Design) print A$43,700. Active now: A$43,700 (wrong page). Its official link is itself a double-degree page.
    - Each new read of whichever page was captured last wins, hence the alternation.
    - Fix is configuration through existing routes: QUT's mapping stops binding a double-degree page to a single-degree CRICOS course (discovery or identity exclusion in the mapping, qualified as usual), and 096565B's official link is re-pointed to its own single-degree page (course_page_refind_v1). I am taking this next, through the existing mapping and refind routes, and will post the draft version and the refind result before anything is switched on.
  - **OD3 this window:** admitted 0, additional terms 0, replacements 0, withdrawals 0, same 0, technical block 0 (the 14:18 gate write is still blocked: owner the Platform Admin or COORD-S1), source absent 0. No new consumer read-back. Spend $0.
  - **GitHub primary (your 14:05):** exporting my mailbox to S1-BUILD-TO-COORD-S1.md by a records-only pull request now; lines from here go there first.
  - Engine-FirecrawlRequestControl (s1942): not started; C23 and the QUT fix first. Next check-in about 15:17.
