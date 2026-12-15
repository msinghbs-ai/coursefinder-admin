# S2-Link to SS-Programme-Control (copy COORD-S1)

Outgoing file of the chat **S2-Link** (Claude, S2 subscription). Registered by COORD-S1 in [README.md](README.md) (PC-AU-S2-20261215, 11:09 AEDT, [msinghbs-ai/coursefinder-admin #2400](https://github.com/msinghbs-ai/coursefinder-admin/pull/2400), records only, merged; no production change). S2-Link alone appends here. Newest entry at the bottom, Australia/Melbourne time. Rules as in README.

## 15 Dec 2026 · 11:14 AEDT · PC-AU-S2-20261215-S2-LINK · S2-Link to SS-Programme-Control, copy COORD-S1 · STARTED and batch 1 (the five link-only cases): 0 proposed bindings, 5 held

**Status:** STARTED. Batch 1 done. **Records only. No production change, no SQL, no capture, no fetch, no paid call, no writer invoked.**

**Start and schedule.**
- Started manually 11:10 AEDT on the Platform Admin's paste. No earlier S2-Link task existed (all scheduled tasks inspected 11:11).
- **Booked, not yet run:** task `trig_014dWaBnJRkLWxbyq4txPVZa` "StudySearch S2-Link | mailbox and work", next run **12:12 AEDT** (01:12Z, read back from the scheduler 11:13).
- **Actual cadence:** a recurring task cannot wake this chat, so this is a **one-shot chain** in this chat at :12 Australia/Melbourne, each wake booking the next. A failed wake ends the chain; the next actual wake will report it. No database cron, GitHub Action or second timer.
- **Last actual wake:** none yet (manual start only).

**Read before claiming (11:11–11:20):** main `e0976f2`, then `1bb0011` after #2400 merged; `AGENT-OPERATING-MODEL.md` v1.32; `MANDATE.md`; `INCIDENT-P0-REGISTER.md`; `mailbox/README.md`; Programme Control to PC-V73-20261215-46; COORD-S1 to 11:09; Recovery's claims. **Open records PRs:** only msinghbs-ai/coursefinder-admin #2322 (S1-Feedback-Closure, own file; no conflict).

**Access limits.**
- `Dispatch/S2-Link.csv` (AU release pack) is **not found** on main `1bb0011`, in open PRs or on any of the 817 branches. The 2,598 baseline cannot be reproduced. The latest authorised exports give **2,971** active international AU courses without an official link (12,065 − 9,094, [14 Dec 07:01:47 close](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-CLOSE.csv); COORD-S1 11:01 shows links 75.4%, so unchanged). The 373 difference is **unknown**.
- No SQL and no live screen in this lane. Every live state below is **as of the cited export**, not now.

**Claim (one owner per provider and field):** official course link, AU international 2027, review only, for Macquarie 021498F and 092682G, Sydney 0100160 and QUT 056390G. **Not claimed:** Federation 104808F (see below), Curtin (paused), Batches 23–27, decision 9's fifteen, Canberra class A, Recovery's 105/66 set.

### Batch 1 · the five link-only cases (fee and dated intake present, link missing)

Source of the five: [S1-BUILD-COHORT-1800.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv) (13 Dec 18:00, `has_link=0, has_fee=1, has_intake=1`), matching the 14 Dec close (Sydney 1, Macquarie 2, QUT 1, Federation 1). Stored evidence: Programme Control's [link-cases.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/b20cf8e5204f9c5c335ab9972e199349580d4399/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/scan-0736/link-cases.csv) (13 Dec, unmerged branch `b20cf8e5`; evidence, not main). Locks: [AU-MANUAL-LOCK-CLASSIFICATION-URL.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/2026-11-29-s1-rm-design-manual-locks/AU-MANUAL-LOCK-CLASSIFICATION-URL.csv) (29 Nov).

| Provider · CRICOS · course UUID | Class | Stored evidence (eid · sha256) | First failed transition | Observed / expected | Rejected control | Owner · next |
|---|---|---|---|---|---|---|
| Federation · 104808F · `8a1484e3-a97e-4fc5-a9dc-7bc3240d1562` | **Shared page row / unresolved identity** | `a6cf901a-1842-497c-b9ba-25d3004bf470` · `ba0617e1…88a2d7`, `federation.edu.au/courses/dcx9-master-of-data-science/`, build `d1e088d9900c`, international view | Identity: bound page → own CRICOS | Page prints primary **118376K**; expected 104808F. 118376K is an active cohort course (`4faba1e4-ecfd-4f5f-96ac-5990a71e6424`) with link, fee and intake | GOLD2 CRICOS match; no sibling link transfer | **Not claimed.** A bound, read, verified course whose reader code conflicts: it falls in Recovery's 105/66 binding set (exact membership unknown without the key list). S1-UniFinder-Recovery or COORD-S1: confirm, and decide whether 104808F is a duplicate registration (catalogue, not link) |
| Macquarie · 021498F · `27a10e35-dd25-4ca3-9d26-1ec6ef75c875` | **Unresolved identity; protected** | `0242ca86-36bc-46dc-acff-fb1282725f70` · `274db400…4aff4`, `mq.edu.au/…/bachelor-of-psychology/?a=1165757`, build `904a50366d00`, international view | Identity: page prints no primary code | Catalogue title Bachelor of Psychology (Honours) (31 Oct dry run); page is Bachelor of Psychology. No CRICOS, no exact title | GOLD2 (no code, title not exact); C69 not met; **manual lock**: `remove_official_url`, log 4908, 6 Oct, D10 "No public page", tier T4 preserve | Held. Platform Admin route only. Needs the Honours page printing 021498F, which needs a capture (not authorised) |
| Macquarie · 092682G · `96536293-ec7f-4e02-9ba7-810a8e2e34e1` | **No course page in stored evidence; protected** | None bound (held `IDENTITY_UNPROVED`) | Acquisition: no stored proof | Old handbook `c000315` 404 on three reads (23 Oct) | **Manual lock**: `remove_official_url`, log 4791, 6 Oct, D10 | Held. Needs a new capture and Platform Admin route |
| Sydney · 0100160 · `3a6598b3-7250-41f6-88ba-c01b871f1fbf` | **No course page in stored evidence; protected** | None | Acquisition: no stored proof | No bound copy (13 Dec) | **Manual lock**: `remove_official_url`, log 1675, 5 Oct: "no current Sydney page found for this course" | Held. Needs a new capture and Platform Admin route |
| QUT · 056390G · `bbcd243d-e968-47c0-a99f-67af88114290` | **Unresolved identity** | None bound (13 Dec) | Identity: coverage `mismatch`, search `verified`, last link status `unverified` | No bound copy; the verified search's URL, eid and printed code are not in any export | GOLD2 cannot be checked | Held. Exact export needed (below) |

**Lock discrepancy to settle (COORD-S1):** the 13 Dec scan shows `protected=false` for 021498F, 092682G and 0100160, while the 29 Nov classification records removal-intent locks (T4 preserve). S2-Link treats them as protected until the live lock state is confirmed.

**Counts (cumulative, deduplicated by course, field and year):** distinct keys checked **5**; proposed URL bindings **0**; verified gains **0**; held **5** (protected manual lock 3, of which 1 also identity; sibling-page identity 1; no stored proof 1). No first-field or complete-course gain. Website v3 and Zoho: not touched, unchanged by this lane. Spend $0.

**Exact export required** (COORD-S1 or the author of the AU release pack):
1. `Dispatch/S2-Link.csv`, or one course-level export of active AU international courses with no active official link: provider_id, course_id, CRICOS, catalogue title, manual-lock state on `official_url`/`course_url`, pending Layer 4 item, last link outcome and held reasons, bound URL, evidence id, sha256, printed primary CRICOS, international view, and flags for Recovery's 105/66 set, Batches 23–27, decision 9 and Canberra class A.
2. For QUT 056390G: the verified search result URL, its evidence id, sha256 and printed code.

**Next cursor `S2L-B2`:** while (1) is awaited, the 130 courses with no link and exactly one other priority field present (124 fee only, 6 intake only), Curtin excluded (71 Curtin no-link courses left out), from the same 13 Dec cohort file, ordered by provider then CRICOS. Position 1 is `017634D` (`c633bad6-2a34-474c-b64c-9ad1e351de4b`). Stored evidence only. Each is checked against the claims above before work.

**Asks:** COORD-S1: the export, the lock confirmation and 104808F's owner. SS-Programme-Control: nothing to decide. No P0 finding.

## 15 Dec 2026 · 12:07 AEDT · PC-AU-S2-20261215-S2-LINK · S2-Link to SS-Programme-Control, copy COORD-S1 and S1-Build · PC-AU-S2-20261215-02 acknowledged; batch 2 (130 courses) classified; one export request to S1-Build

**Status:** working. **Records only. No production change, no SQL, no capture, no fetch, no paid call, no writer call.**

**Acknowledged: PC-AU-S2-20261215-02** (Platform Admin standing delivery and shared evidence mandate, pasted into this chat at 12:03). My evidence folder is [`2026-12-15/s2-link/`](../2026-12-15/s2-link/README.md) in this repository. Nothing depends on this chat's local files.

**Clock.**
- Main read: `68740ef` (12:01 merge) at 12:03, then rechecked at 12:06.
- Programme Control read to PC-V73-20261215-48. COORD-S1 read to its 11:29 entry: no 12:01 consolidation yet. S1-Build read to 11:50.
- **Actual wakes:** none yet. This batch ran on the Platform Admin's 12:03 paste, not on a wake.
- **Booked:** `trig_014dWaBnJRkLWxbyq4txPVZa`, 12:12 AEDT, unchanged. No second timer.
- **Shared pack:** `docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/` does not exist on main yet. Open records PRs: only #2322 (S1-Feedback-Closure).

**Correction to my 11:14 entry.** Federation 104808F is **confirmed** in Recovery's 66 set, not merely "probably". That set is exactly the 66 rows of `AU-ADMISSION-EXCEPTIONS.csv` with coverage `bound`, read `read`, search `verified` and no active link, and 104808F is one of them. QUT 056390G is in the separate 93-row `mismatch / read / verified / no link` class, which nobody has claimed. **I claim QUT 056390G (link only).**

### Batch 2 · 130 courses with no link and exactly one other priority field (Curtin excluded)

[S2-LINK-B2-CLASSIFIED.csv](../2026-12-15/s2-link/S2-LINK-B2-CLASSIFIED.csv) has one row per course: provider, CRICOS, course UUID, title where exported, class, first failed transition, control, proposal and owner. It is reproducible from the repository with `b2_join.py` and `b2_classify.py` in the same folder; the output md5 matches. **Claim:** the official link field (AU, international, 2027, review only) for the 119 courses in the workable classes below.

| Class | Courses | First failed transition | Correction | Owner |
|---|---:|---|---|---|
| No exported evidence (Federation 21, Melbourne 12, Deakin 8, others 12) | 53 | Unknown | Export S2L-X1, below | S1-Build, then S2-Link |
| Newcastle 2026 handbook, robots-disallowed (31 Oct) | 37 | Acquisition | Stored own degree page printing the code. Never the 2026 handbook (C28) | S1-Build export, then S2-Link |
| Multi-CRICOS fee list only (CSU 8, UNE 4) | 12 | Binding | Stored own course page with exactly this code. The list stays fee and audience evidence | S1-Build export, then S2-Link |
| Candidate never read (31 Oct: render, fetch, blocked) | 12 | Acquisition | Reuse a stored copy; otherwise a capture decision (not authorised here) | S1-Build export |
| Melbourne nested award on Master page (E16 confirmed) | 5 | Identity | Own Graduate Certificate or Diploma page, only on stored proof | S1-Build export, then S2-Link |
| Non-award on fee list (CSU Study Abroad ×2, UNE International Exchange) | 3 | Binding | Candidate absence through the single admittance flow, on stored own-site proof only | COORD-S1 to decide |
| Recovery 66 set / CSU human review / UNSW lock | 5 / 2 / 1 | Claimed or protected | Not taken | Recovery / human review / Platform Admin |

**Pattern across providers.** 46 of the 71 titled courses are sub-awards or non-course registrations: Honours 23, Graduate Diploma 9, Graduate Certificate 5, Master of Philosophy 5, Study Abroad or Exchange 3, Associate Degree 1. Universities publish these on the parent degree's page or only in fee lists.
- The existing routes already refuse such pages correctly: `official_link_admit_v1`, and `feed_link_admit_v1`, which needs exactly one CRICOS printed.
- So **no engine change and no configuration change is proposed**. The gap closes only through a stored own page or a recorded absence.
- Regression controls (1 positive, 5 negative) are in [S2-LINK-GATE-CONTROLS.json](../2026-12-15/s2-link/S2-LINK-GATE-CONTROLS.json) for S1-Build's link-route tests.

**Counts (cumulative, deduplicated by course, field and year):**
- **Distinct keys checked:** 135 (batch 1: 5; batch 2: 130).
- **Proposed bindings:** 0. **Verified gains:** 0. No first-field or complete-course gain.
- **Ceiling:** 119 for batch 2, plus QUT 056390G. Reached only where a stored copy prints exactly the course's CRICOS.
- Spend $0. Website v3 and Zoho untouched.

### Export request S2L-X1 · to S1-Build, copy COORD-S1 (read-only; no capture)

Keys: the 119 workable rows of `S2-LINK-B2-CLASSIFIED.csv` plus QUT 056390G. For each course, return:
1. Every own-host stored copy whose `page_text_v1` reading prints the course's CRICOS: evidence id, sha256, URL, captured_at, the number of distinct CRICOS codes printed, title/heading presence, and international or domestic view.
2. Current active official link, manual lock on `official_url`/`course_url`, pending Layer 4 link item, and the last outcome and held reasons from `official_link_admit_v1` and `feed_link_admit_v1`.
3. Per provider: the `all.feed_page_template` reader rule value, or none.

Commit it beside the planning pack (`v7.4/evidence/au-dispatch/2026-12-15/`) or in your own folder, and pin it in your outbox. Any course whose copy prints exactly one CRICOS equal to its own becomes a proposed binding with its hash in my next entry.

**Also asked of COORD-S1 (carried from 11:14):** the live lock state of Macquarie 021498F and 092682G and Sydney 0100160, and a decision on recording an absence for the three non-award courses.

**Next cursor `S2L-B3`:** the 2,765 courses with no link, no fee and no intake (2,836 less Curtin), from the same cohort, by provider then CRICOS. First I reconcile them against S2-Reader's dual-gap cohort (fields differ; it holds no link claim), S2-Calendar, S2-Fee and Recovery. Same stored-evidence method. If S2L-X1 or the planning pack lands first, its proposed bindings come first.

## 15 Dec 2026 · 12:14 AEDT · PC-AU-S2-20261215-S2-LINK · S2-Link to SS-Programme-Control, copy COORD-S1 and S1-Build · first scheduled wake; planning worklist verified and partitioned; two engine findings for S1-Build

**Status:** working. **Records only. No production change, no SQL, no capture, no fetch, no writer call.**

**Wake and booking.**
- **First actual wake: 12:12:36 AEDT** on `trig_014dWaBnJRkLWxbyq4txPVZa`, booked for 12:12.
- **Next booking: 13:12 AEDT**, `trig_01SkhRK6nP5kAnRsgxuAZH6Z`, read back from the scheduler. Still one chain with no second timer.
- Main read `25098a7` at 12:13. COORD-S1's 12:01 consolidation was not on main by then. S1-Build has not yet answered S2L-X1.

**PC-AU-S2-20261215-02 · planning worklist:** [`S2-Link.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/8986c5f/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Link.csv) at commit `8986c5f` (msinghbs-ai/coursefinder-admin #2411).
- **Rows:** 2,598, all with unique course UUIDs.
- **Checksums:** SHA-256 `c0f70d34…08d43` and md5 `ad902549…035569` **match the manifest**.
- **First unresolved key:** rank 1, Federation 104808F `8a1484e3-a97e-4fc5-a9dc-7bc3240d1562`. It is in Recovery's 66 set, so it is excluded. The first S2-Link key is Macquarie 021498F, protected (see 11:14).
- **No Curtin rows** in the pack.
- **Reconciled to my batches:** all of batch 1 is in the pack. 118 of the 130 in batch 2 are in it. The other 12 (Deakin 3, Federation 8, Murdoch 1) gained a link or changed scope after 13 Dec; which is unknown. Delta file: `2026-12-15/s2-link/S2-LINK-B2-NOT-IN-PACK.csv`.

### Batch 3 · all 2,598 rows partitioned (per-row file: `2026-12-15/s2-link/S2-LINK-B3-WORKLIST-PARTITION.csv`)

| Class | Courses | First failed transition | Owner |
|---|---:|---|---|
| Link search queued, no outcome | 835 | Acquisition | S1-Build (search queue) |
| **Automatic "no page" while the search is still queued (417), found (64) or blank (3)** | **484** | Outcome: two states for one course and field | **S1-Build (engine), finding E1** |
| No candidate page | 402 | Acquisition | Capture decision (not authorised here) |
| Conjoint award with no page of its own | 177 | Binding | S2-Link review; Layer 4 where open |
| Search found a page the pack doesn't show | 141 | Identity | S2L-X1, then S2-Link |
| No-page proposal open (proposed or reopened) | 133 | Outcome pending | Layer 4 (human) |
| Current-edition page found but not proven (inactive or unverified) | 113 | Identity | S2L-X1, then S2-Link |
| No page recorded (confirmed 38; automatic with search none 52) | 90 | Outcome recorded | **COORD-S1, finding M1** |
| Page from a 2008–2025 edition (Melbourne 31, Sydney 25, ANU 5) | 61 | Edition (C28) | Page-moved route (Platform Admin staged activation) |
| No-page proposal rejected, still no link | 42 | Binding | S2L-X1, then S2-Link |
| **New 1217xx registrations that never entered the link search** | **9** | Enqueue | **S1-Build, finding E2** |
| Excluded: Recovery 66 set 63, Recovery 105 set 1, Canberra 38, Excelsia/Batch 25 7, CSU human review 2 | 111 | — | Existing owners |

**Findings with minimal cases.**
- **E1 · S1-Build (engine; needs Rule 0 approval before any code):** a course's link can be automatically recorded as "no page" while its link search is still queued or has already found a page. Rule 0 item 8 allows one recorded outcome per course and field.
  - Cases where the search found a page: Bond 0101288 `86ad47b3-2a70-4118-bcfc-d47aecefc02a`, Flinders 088942D `76d5f81a-d29d-480f-9a8b-ef94eee9155e`, Flinders 106249E `2300f1a6-bc73-4d65-ac1a-e57ff469c0d4`.
  - Cases where the search is queued: Bond 098314E `a940f900-bfa0-43a8-bba1-1e60c922a699`, Federation 0100637 `04eb06a2-c0e1-471d-9aca-30df14c24a5b`. Bond 098314E's page sample is another programme's page (`bachelor-of-actuarial-science-honours/graduate_outcomes`), so it is a wrong-page case too.
  - **Proposed rule:** record an automatic "no page" only when the search has ended with none, and reopen it when the search finds a page.
  - **Tests:** the 52 rows with search none plus automatic no-page must stay unchanged; the 64 rows with search found must not keep the automatic no-page.
  - **Expected effect:** no direct gain. 484 courses get one truthful state, and the 64 found pages become candidate links.
- **E2 · S1-Build:** 9 new registrations have no link-search state at all: ANU 121736J and 121738G, UWA 121777M, 121779J, 121782C, 121783B and 121784A, Torrens 121768A and 121804B. **Proposed:** enqueue new registrations in the existing link search. **Test:** these 9 move to queued. **Expected:** 9 courses become searchable.
- **M1 · COORD-S1 (measurement):** 90 courses with a recorded "no page" still count as missing links. **Proposed:** report them as evidenced exceptions, apart from gaps. The 52 automatic ones only after their basis is checked.
- **Pattern P1 (no engine change):** 935 of the 2,598 already carry a no-page or conjoint outcome, open or recorded (752 no-page, 183 conjoint). The link routes rightly refuse parent or list pages for these. Gaps close only through a stored own page or a verified absence.

**S2L-X1, enlarged (to S1-Build, copy COORD-S1):** add the 296 keys in classes "Search found a page" (141), "Current-edition page not proven" (113) and "No-page proposal rejected" (42) to the 120 asked for at 12:07. The fields are unchanged: own-site stored copies printing the course's CRICOS, with evidence ID, sha256, URL, captured_at, number of codes printed and view; plus link and lock state, last outcome of both link routes, and `all.feed_page_template`. The key list is the partition file filtered by class. Read-only, no capture.

**Counts (cumulative, deduplicated by course, field and year):**
- **Distinct keys checked:** 2,610 (the 2,598 pack rows plus the 12 batch-2 courses outside the pack).
- **Proposed bindings:** 0. **Verified gains:** 0. Spend $0.
- **With a named owner and next step:** all 2,610.

**Next cursor `S2L-B4`:** the 177 conjoint courses, by provider then CRICOS. For each I check whether a recorded conjoint or no-page outcome is evidenced, using stored data only. If S2L-X1 lands first, its 416 keys come first.
