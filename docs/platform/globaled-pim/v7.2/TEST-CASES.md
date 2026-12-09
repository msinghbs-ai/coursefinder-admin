# Acceptance test cases (v7.2)

**Last updated:** 9 Dec 2026 17:55 AEDT (measured 17:50 with [sql/test-set-measure.sql](sql/test-set-measure.sql)).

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

## F3 — C23 cycle acceptance

Recent GDAM admit cycles passed C23 (complete receipts, an outcome per key, revisions acknowledged, read-back showing). No admit cycle since 8 Dec 04:35; D74 admissions record no C23 receipt (alignment matrix A6).
