# Production readiness tracker (living document)

COORD keeps this up to date at every check. It is the honest answer to "how far are we from a fully programmed production system?". Status values are **Live** (running and proven against the live system), **Partly** (some of it runs), **Designed** (written down, no code) and **Not started**. Only a live check can move a row to Live.

Sources: production launch plan v2.0 (gates §4, phases 0 to 10), gap plan v1.0, next-wave plan v1.0, mapping auto-builder v1.0.

## A. The engine: does the platform run itself?

| Capability | Status 00:18, 7 Dec | Evidence | What moves it next | Owner |
|---|---|---|---|---|
| Readers fetch and read pages | Live | About 11,500 reads in 24 h | — | — |
| University runs start by themselves | Live | 256 runs in 24 h | — | DEVC |
| Runs pass the gate and admit data | Partly | 200 of 256 refused at requalify | D74 row-level admission (D-1, D-2) | DEVC |
| Bounded retries (no re-running into the same wall) | Not started | Same universities refused 5 or more times | D-3 | DEVC |
| Mapping completeness and auto-build for any university | Designed | Spec COORD-314; 8 partial drafts, 3 with none | Auto-builder PR | BUILD |
| Brain fix steps (executors) | Partly | 5 step kinds with code, all observe or requalify; 28 off; 10 with no code | B-2 to B-5, then COORD-314 steps | BUILD |
| Brain learns (lesson promotion) | Designed | Lesson candidates collected, never promoted | B-9 | BUILD |
| Scheduled switch-on (D72) | Partly | First tick proved (DEVC-2340); hand switch-on still used | D72 fully live | DEVC |
| Change monitoring of every admitted page | Partly | 22 monitors, 55 URLs | D-9 | DEVC |
| Independent accuracy audit | Designed | None running | B-8 | BUILD |
| Calendar for month-only intakes | Partly | 5 of 15 target universities have a 2027 calendar | B-3a | BUILD |
| Downstream enqueue on admission | Partly | Descriptions failed 510 of 902 for lack of facts | D-8, B-6 | DEVC, BUILD |

## B. Data: is Australia complete and correct?

| Measure | 23:48, 6 Dec | Latest | Target |
|---|---|---|---|
| Universities on automated admission | 34 of 53 | 34 of 53 | 53 of 53 |
| Fee rows | 5,645 | 5,645 | Every AU course with a published 2027 international fee |
| Intake rows | 4,559 | 4,559 | Every AU course with a 2027 intake |
| English | 10,915 | 10,915 | All AU courses |
| Entry | 5,474 | 5,474 | All AU courses |
| Description | 6,292 | 6,292 | All AU courses |
| Official link (2027) | 9,063 | 9,063 | All AU courses, no old-year links |

## C. Production go-live gates (launch plan v2.0 §4)

| Gate | Status | Blocker | Plan-ahead |
|---|---|---|---|
| 1 Consumer API contracts pass in production | Not started | No production project yet (Phase 0 waits for P1 to P9) | Contract tests already exist in Pilot (s57, v3 guide); carry them to the new repo in Phase 2 |
| 2 No live-only objects | Phase 1 done (7 Dec, S2-Dev-C, s1749) | Inventory `docs/platform/2026-12-07-live-only-inventory.md`: 0 applied migrations without text; 2 live functions with no create statement (`security.fee_admitted_recheck_v2`, `security.ondemand_page_capture_v2`); 2 files not applied (s1556, s1673) | Back-fill migrations for the 2 functions (no-op on production, md5 pre-check); decide s1556 and s1673; phase 2 adds edge functions, storage, grants and body drift |
| 3 Write checker, D56 and D57 clean for 2 days | Partly | D57 admissions are blocked by the gate | Clean days start counting once D74 is live |
| 4 Brain live: roadblocks open and close themselves | Partly | Executors missing | The biggest engineering gap; tracked in section A |
| 5 p95 under 800 ms on Website v3 and Zoho | Not started | Not measured | Add a p95 read to api_request_log reporting (U-6 area) |
| 6 Backup restore drill | Not started | No production project | Rehearse point-in-time restore into a scratch project on Pilot first |
| 7 Security gates green | Partly | Gates run on Pilot (s810); ISM documents need updating for D68 to D74 | Update documents with each release |
| 8 7-day parallel run | Not started | Needs production | — |

## D. Decisions waiting for the Platform Admin

| Item | Needed for | Status |
|---|---|---|
| P1 to P9 (accounts, region, repository, domains, consumer cutover) | Production Phase 0 | Open since 6 Dec |
| Spend cap after 12 Dec | Throughput after S3 | Cost per admitted row due 11 Dec |
| Build lanes after 12 Dec | Continuity | Handover pack due 11 Dec |
| Coverage gate back to 0.9 on 12 Dec | Gate restore | No reminder set yet |

## E. Plan ahead (COORD updates at every check)

- **00:18:** First production-direction items that need no decision: (1) the read-only live-only-object inventory on Pilot (gate 2); (2) a p95 read for Website v3 and Zoho (gate 5); (3) a restore rehearsal design (gate 6). These are queued for whichever lane frees up first, after its gap-plan items.

## Log

| Time (DB clock) | Change |
|---|---|
| 07 Dec 00:18 | Tracker created; baseline from the 23:54 to 00:12 live checks |
