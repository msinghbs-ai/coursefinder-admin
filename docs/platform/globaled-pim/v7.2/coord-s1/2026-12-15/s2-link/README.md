# S2-Link evidence · 15 Dec 2026 · PC-AU-S2-20261215-S2-LINK

Writer: S2-Link only. Records only. Every value here comes from authorised exports already on GitHub. No SQL, no capture, no fetch, no writer call. **These are planning and diagnostic records, not current production state.** Outbox: [`../../mailbox/S2-LINK-TO-SS-PROGRAMME-CONTROL.md`](../../../../v7.4/coord-s1/mailbox/S2-LINK-TO-SS-PROGRAMME-CONTROL.md).

| File | What it holds |
|---|---|
| `S2-LINK-B1-FIVE.csv` | Batch 1: the five link-only courses (fee and dated intake present). Stored eid, sha256, printed CRICOS and outcome per course |
| `S2-LINK-B2-CLASSIFIED.csv` | Batch 2: the 130 courses with no link and exactly one other priority field (124 fee only, 6 intake only), Curtin excluded. One class, first failed transition, control, proposal and owner per course |
| `S2-LINK-GATE-CONTROLS.json` | One positive and five negative regression controls for the official-link admission routes |
| `b2_join.py`, `b2_classify.py` | Rebuild batch 2 from the repository: `python3 -I b2_join.py /tmp/j.csv && python3 -I b2_classify.py /tmp/j.csv out.csv` (md5 of the output equals the committed CSV) |

## Inputs (all in this repository)

- Course set: `2026-12-13/S1-BUILD-COHORT-1800.csv` (13 Dec 18:00; `has_link`, `has_fee`, `has_intake`).
- Provider names: `2026-12-14/AU-OVERNIGHT-CLOSE.csv`.
- Claim and status columns: `2026-12-13/AU-ADMISSION-EXCEPTIONS.csv`. Recovery's 66 set = `coverage bound, read read, search verified, active_link 0` (exactly 66 rows). Recovery's 105 set = rows with a `reader_cricos`.
- Candidate pages: `docs/platform/ui-audit/2026-10-31-ss007-td1-binding-dry-run.csv`, `…-batch-a-official-links.csv`, `e16-sibling-variant-cohort-2026-11-02.csv`, `e16plan/e16-cohort-award-lane-verdicts.csv` (31 Oct to 2 Nov; historical).
- Locks: `docs/platform/2026-11-29-s1-rm-design-manual-locks/AU-MANUAL-LOCK-CLASSIFICATION-URL.csv`.
- Stored copies of the five: `scan-0736/link-cases.csv` on unmerged branch commit `b20cf8e5` (evidence, not main).

The planning pack `docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Link.csv` was **not on main** at 12:1x. When it lands, these keys are reconciled against it; this file does not replace it.

## Batch 2 classes (130 courses)

| Class | Courses | First failed transition | What would fix it | Owner |
|---|---:|---|---|---|
| NO_EXPORTED_EVIDENCE | 53 | Unknown: no stored page, binding or candidate in any export | Export S2L-X1 first | S1-Build (export), then S2-Link |
| ROBOTS_DISALLOWED_HANDBOOK (Newcastle) | 37 | Acquisition: only candidate is a 2026 handbook page that robots.txt disallowed | A stored own degree page printing the code. Never the 2026 handbook (C28) | S1-Build export, then S2-Link |
| SHARED_LIST_PAGE (CSU 8, UNE 4) | 12 | Binding: only a multi-CRICOS fee list is known | A stored own course page printing exactly this code; the list stays fee and audience evidence | S1-Build export, then S2-Link |
| UNREAD_CANDIDATE | 12 | Acquisition: the 31 Oct candidate was never read (needs render, fetch failed, blocked) | Reuse a stored copy if one exists; otherwise a capture decision | S1-Build export; capture is not authorised here |
| SIBLING_NESTED_AWARD (Melbourne) | 5 | Identity: shown page is the parent Master (E16 confirmed) | Own Graduate Certificate or Diploma page, only if a stored copy prints the code | S1-Build export, then S2-Link |
| SHARED_LIST_PAGE_NONAWARD (CSU Study Abroad ×2, UNE International Exchange) | 3 | Binding: non-award enrolment, list page only | Candidate absence ("no own course page"), recorded through the single admittance flow only on stored own-site proof | S2-Link proposal; COORD-S1 decides |
| EXCLUDED_CLAIM | 5 | Recovery's 66 set | Not taken | S1-UniFinder-Recovery |
| EXCLUDED_HUMAN_REVIEW (CSU 117250K, 117253G) | 2 | International availability under human review | Not taken | Human review (MANDATE) |
| PROTECTED_LOCK (UNSW) | 1 | Manual removal lock | Not taken | Platform Admin route |

**Proposed bindings 0. Verified gains 0.** The ceiling is 119 courses (130 less 5 claimed, 2 under review, 1 locked and 3 non-award). A course counts only where a stored own-site copy prints exactly its CRICOS.

## Common pattern across providers

46 of the 71 titled courses are a sub-award or non-course registration: Honours 23, Graduate Diploma 9, Graduate Certificate 5, Master of Philosophy 5, Study Abroad or Exchange 3, Associate Degree 1. The other 59 have no title in any export. Universities often publish these on the parent degree's page or only in fee lists. Under GOLD2 such a page can never be the link. The existing routes (`official_link_admit_v1`, `feed_link_admit_v1`: exactly one CRICOS printed) already refuse them correctly, so **no engine change is proposed**. The gap closes only through a stored own page per course, or a recorded absence through the single admittance flow.

## Batch 3 · planning worklist partition (added 15 Dec, 12:14, 12:12 wake)

Input: `docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Link.csv` at commit `8986c5f` (#2411). 2,598 rows, 2,598 unique course UUIDs. SHA-256 `c0f70d34…08d43` and md5 `ad902549…8035569` **match** `manifest.csv`. Snapshot: audit 09:50, partition 10:44 AEDT. It is a planning baseline, not current state.

- `S2-LINK-B3-WORKLIST-PARTITION.csv` gives each row one action class, first failed transition and owner. Rebuild: `python3 -I b3_partition.py <S2-Link.csv> <2026-12-13/AU-ADMISSION-EXCEPTIONS.csv> out.csv`.
- `S2-LINK-B2-NOT-IN-PACK.csv` lists 12 batch-2 courses (Deakin 3, Federation 8, Murdoch 1) that the 13 Dec cohort lists as having no link but the pack omits. Either they gained a link or their scope changed; which is unknown.

| Class | Courses | Owner |
|---|---:|---|
| SEARCH_QUEUED (link search queued, no outcome) | 835 | S1-Build, search queue |
| STATE_CONFLICT_AUTO_NOPAGE (automatic "no page" while the search is queued 417, found 64 or blank 3) | 484 | S1-Build, engine (one recorded outcome) |
| SEARCH_NONE (no candidate page) | 402 | Capture decision, not authorised here |
| CONJOINT_NO_OWN_PAGE | 177 | S2-Link review; Layer 4 where open |
| SEARCH_FOUND_NO_SAMPLE | 141 | S1-Build export S2L-X1, then S2-Link |
| LAYER4_NO_PAGE_OPEN (proposed or reopened) | 133 | Layer 4 (human) |
| CANDIDATE_SAMPLE_UNPROVED (current-edition sample, inactive or unverified) | 113 | S1-Build export S2L-X1, then S2-Link |
| RECORDED_NO_PAGE (confirmed 38; automatic with search none 52) | 90 | COORD-S1: count as exceptions |
| OLD_EDITION_SAMPLE (sample is a 2008–2025 edition page: Melbourne 31, Sydney 25, ANU 5) | 61 | Page-moved route, a Platform Admin staged activation |
| NO_PAGE_REJECTED_NEEDS_PAGE | 42 | S1-Build export S2L-X1, then S2-Link |
| NOT_QUEUED (new 1217xx registrations never entered the search: ANU 2, UWA 5, Torrens 2) | 9 | S1-Build, enqueue |
| Excluded: Recovery 66 set 63, Recovery 105 set 1, Canberra 38, Excelsia (Batch 25) 7, CSU human review 2 | 111 | Existing owners |
