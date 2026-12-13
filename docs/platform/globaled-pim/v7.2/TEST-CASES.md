# Acceptance test cases (v7.2)

**Last updated:** 14 Dec 2026 09:44 AEDT by COORD-S1 (lost-country classes added under F1) (see "Update, 14 Dec" under F1, F2 and F3). Earlier figures: 9 Dec 17:55 AEDT, measured 17:50 with [sql/test-set-measure.sql](sql/test-set-measure.sql).

## F1 — Test set

Every active course open to international students whose title includes "nurs" or "diploma", at CQU, CSU, Federation, VU and VU Sydney/Brisbane (Victoria University of Wellington excluded). Five checks per course: English, academic entry, India, Nepal, scholarship.

Counting rules (Platform Admin decisions):
- **Graduate Diplomas (9 Dec 08:41):** where the university's own page states the entry for every country (for example "a bachelor degree or equivalent"), that quote counts for India and Nepal. A lead-in sentence with no requirement in it does not count; work experience alone does not count.
- **Not for international:** courses the university's own international page says have no offerings for international students leave the set.
- **CSU fee list (Platform Admin 9 Dec 17:45):** CSU's own 2027 international fee list is good evidence of an international offering. 117253G, 117250K and 107739A, which it prints with 2027 on-campus fees, are back in the set (events 140846 to 140848; this replaces the 13:59 record from CSU's course finder). 107934J is not in the list and is raised to Layer 4 as not offered (flag 17668258).
- **Not offered:** courses with a Layer 4 `not_offered` item stay in the set until the Platform Admin decides; approval removes them.

### Result, 9 Dec 17:50

| University | Courses | English | Academic | India | Nepal | Scholarship | All five | Awaiting Layer 4 "not offered" | 2027 fee | 2027 dated intake |
|---|---|---|---|---|---|---|---|---|---|---|
| CQU | 27 | 17 | 12 | 12 | 2 | 27 | 2 | 0 | 0 | 16 |
| CSU | 7 | 7 | 1 | 0 | 0 | 7 | 0 | 1 | 5 | 0 |
| Federation | 20 | 17 | 8 | 2 | 2 | 20 | 2 | 2 | 6 | 8 |
| VU | 70 | 42 | 52 | 49 | 49 | 70 | 21 | 14 | 12 | 18 |
| VU Sydney/Brisbane | 10 | 7 | 5 | 3 | 3 | 10 | 3 | 3 | 0 | 0 |
| **Total** | **134** | **90** | **78** | **66** | **56** | **134** | **28** | **20** | **23** | **42** |

History: 8 Dec 08:40 18 of 134; 9 Dec 13:40 28 of 134 (Graduate Diploma rule); 9 Dec 16:35 28 of 131 (CSU not for international); 9 Dec 17:50 28 of 134 (three CSU courses restored from CSU's 2027 fee list).

### What closes the remaining gaps

| Gap | Courses | What closes it | Who | Blocker today |
|---|---|---|---|---|
| Not offered (19 courses, all in the set) | 19 | Platform Admin approves the Layer 4 `not_offered` items; the courses leave the set | Platform Admin | Waiting on decision |
| CQU academic, India, Nepal | 15 / 15 / 25 | Bind CQU's handbook pages (CC52, CC46, CC35, CV81, CL83, CC67, CM36, CM34, CM83), then the entry reader reads them and raises Layer 4 items; Nepal needs CQU's own table (no rule key for the header-less PDF) | Platform Admin (Add page) then S2-Dev-B | No course-scoped re-find (G1) |
| Plain entry blocks not read (VU, Federation, CSU) | 4 known, more likely | Approved entry reader PR (AER v2 heading-section layout), then re-read stored pages ($0) into Layer 4 | COORD | PR not yet built |
| Federation, VU Sydney/Brisbane India and Nepal | 18 / 7 | Federation diploma and postgraduate rows from its own table; VU Sydney/Brisbane from VU's own country table | S1-English-Entry | Lane silent since 05:40 |
| CSU India and Nepal | 4 | CSU International Admissions Matrix (own PDF) rows for these courses | S1-English-Entry | Lane silent since 05:40 |
| English | 44 | Course page English lines, or the university's own level tables where published (UNSW-style); otherwise an absence record | S1-English-Entry | Lane silent since 05:40 |
| VU Sydney 093392J academic | 1 | Reader run records ABSENT (no statement under "Entry requirements") | S2-Dev-B | — |

### Update, 14 Dec 2026 07:40 (COORD-S1)

**How it is measured now.** SQL monitoring stopped on 13 Dec (Programme Control PC-OD3-20261213-07 and -09). The 9 Dec table above is history. No screen yet shows the five F1 checks (English, academic entry, India, Nepal, scholarship) course by course, so the current F1 totals are **unknown**, not zero.

**Kept separate, as asked:**

| Group | Courses | Where it stands | Decision needed |
|---|---:|---|---|
| Earlier Layer 4 "not offered" reviews | 19 (Federation 2, VU 14, VU Sydney/Brisbane 3) | Raised 8 to 9 Dec with each university's own evidence; **no decision recorded** in GitHub (DECISIONS `L4-NO`) | Platform Admin, Layer 4 Review |
| CSU 107934J | 1 | Not in CSU's own 2027 international fee list; Layer 4 flag 17668258; **no decision recorded** | Platform Admin, Layer 4 Review |
| CSU 117253G, 117250K, 107739A | 3 | Back in the set (CSU's 2027 fee list, 9 Dec 17:45); also held for a human review of conflicting CSU sources (register, 13 Dec 19:50) | Human review |

**Holds kept:** Federation 085622M and VU 0101340 academic entry (no deterministic reading of the all-country sentence; VU 0101340 also waits on Layer 4 decision 10).

**Academic entry first, India and Nepal (Programme Control 05:36).** Courses whose only missing field (of seven) is academic entry, at the 22:01:52 opening, with no provider signal. The 07:01 close shows the same counts (no overnight change).

| University | Courses missing only academic entry | Provider signal | Source state | First step | UniFinder owner |
|---|---:|---:|---|---|---|
| Newcastle | 71 | 0 | Source recorded | Check table layout, mapping and decision | **Unclaimed** |
| Murdoch | 26 | 0 | Source recorded | Same | **Unclaimed** |
| UniSQ | 22 | 0 | Source recorded | Same | **Unclaimed** |
| Federation | 20 | 20 | | Verify country, qualification, level and course scope | **Unclaimed** (085622M stays held) |
| VU | 4 | 4 | | Same | **Unclaimed** (0101340 stays held) |

Country applicability is checked before any fallback counts. No reading was run and nothing was admitted in this update. Exact cases, evidence hashes and consumer checks are **unknown** until an owner runs the existing reader on stored evidence.

### Update, 14 Dec 2026 09:44 (COORD-S1): lost entry countries (PC-AER-20261214-01)

**What was counted:** 87 provider-country losses at 15 universities. A loss is an education country with superseded entry-matrix rows and no active row. Read from Entry requirements › Provider entry matrix, every row of each provider, 08:25 to 08:59 (screen only). Full table: COORD-S1 outbox, entry 09:00 (Admin #2144).

| Class | Count | Universities | Student impact for India and Nepal | Owner |
|---|---:|---|---|---|
| Superseded while the replacement waits in Layer 4 | 66 | CSU 17, UWA 14, CDU 14, Curtin 8, Canberra 6, ACU 5, Federation 1, Adelaide 1 | India lost at CSU and UWA; Nepal lost at CSU, CDU and Canberra | S1-Build (reproduce); Platform Admin (one generic correction by name, or Layer 4 row decisions) |
| Superseded with no replacement | 21 | Canberra 6, UTS 5, UWA 2, Wollongong 2, Federation 1, Melbourne 1, ANU 1, RMIT 1, Queensland 1, Sydney 1 | **India lost at Melbourne** (its replacements were withdrawn) | S1-Build (reproduce against `s1776`); UniFinder re-read (**unclaimed**) |
| Withdrawn "case by case" (no published minimum) | not a loss | CQU 6 countries; the Nepal Diploma route | Nepal undergraduate stays active; the Diploma route stays closed | Display only (`UI-EntryCoverageByQualification`, proposed) |

**Negative controls kept:**
- CQU's deliberate Diploma withdrawal.
- Federation 085622M and VU 0101340 (held).
- Macquarie and Notre Dame countries with waiting rows that were never active (never lost).

**Unknowns:**
- Course versus university-wide scope per row.
- Edition and evidence hashes.
- Retained gains, receipts, and Website and Zoho results.

None can be shown until a correction or a decision is applied.

## Fees and intakes: why they are missing, and how each course gets closure

Measured 9 Dec 17:00 on the 111 courses then without a 2027 fee.

| Finding | Count | Meaning |
|---|---|---|
| Fee shown has no year (legacy row) | all | Every test course shows some fee, but most carry no year or 2026 |
| 2026 fee only | 18 | Last year's figure, still shown |
| Never judged by D74 for 2027 | 106 of 111 | No 2027 fee value ever reached the admission check |
| No stored page linked to the course | 67 of 111 | Pages were captured, but not linked to these courses (see capture discipline, 15:30) |
| Course page read, no fee on it | 30 | These universities print fees in a separate fee list, not on the course page |
| Judged and held | 5 | VU per-semester fees (FEE_BASIS_UNPROVED) |

The universities' own 2027 fee lists are already stored and registered: CQU 2027 international guide, CSU 2027 international fee list, VU 2027 international course summary, and Federation's 2027 commencing schedule. They were not applied because:
- CQU and CSU were held for COORD to activate (since 8 Dec 12:01). **Activated 9 Dec 17:40**, with CQU's course-code rule (rule row 161).
- VU's list is per semester. Fees are never converted, so it waits for fees kept as printed (PR-A item A5).
- The governed fee-list step only opens work for four providers written into engine code. PR-A item A9 makes it configuration for every university with an active registration.

Re-scraping is not the gap: the documents are stored; applying them and linking pages to courses is.

**Closure (PR-A item A10):** every in-scope course ends each field with one recorded outcome: admitted for 2027; "2027 fee not yet published" where the course is not in the university's own 2027 list (last year's fee stays, labelled with its year); not offered (Layer 4) where it is missing from both the list and the course finder; not for international students where its own page says online only. Until PR-A is live, fee and intake gaps have no recorded reason; only 3 intake gaps have one today.

## F2 — Graduate Diploma entry exceptions

Entry Exceptions Register (Google Sheet `10cA_mFG7FOeengjP59tM6LkGHJAm7S6T-IuJ8IXfJ_c`, mirror only) and feedback rows FB-12A.C01-01 to C47-01. Graduate Diplomas: 10 pass on the university's own quote; 20 in Layer 4 as not offered (19 + CSU 107934J); the rest wait on PR-A or the English lane. CSU's three restored Graduate Diplomas count again.

### Update, 14 Dec 2026 07:40 (COORD-S1)

No change since 9 Dec: 10 pass on the university's own quote; 20 in Layer 4 as not offered (the 19 earlier reviews plus CSU 107934J, shown separately under F1), all undecided. Federation 085622M and VU 0101340 stay held.


## F3 — C23 cycle acceptance

Recent GDAM admit cycles passed C23 (complete receipts, an outcome per key, revisions acknowledged, read-back showing). No admit cycle since 8 Dec 04:35; D74 admissions record no C23 receipt (alignment matrix A6).

### Update, 14 Dec 2026 07:40 (COORD-S1)

- C23 now runs in lane B every 2 minutes (Engine-C23-Recovery, Pilot #2239, live 13 Dec 14:23). Re-evaluation after Pilot #2240 (13 Dec 17:18): 725 passed, 26 superseded, 14 failed of 765. Last count read by SQL (13 Dec 20:05): 741 of 781 committed.
- Since 21:50 on 13 Dec, monitoring uses screens only. No screen shows C23 batch totals, so the **current C23 figures are unknown**.
- F-OPS.07 engine release evidence: one productive unattended cycle overnight (Canberra, 5 fees, 02:00 hour). PENDING: a second cycle, a frozen eligible manifest, and authenticated Website and Zoho read-back.
