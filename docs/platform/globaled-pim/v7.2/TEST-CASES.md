# Acceptance test cases (v7.2)

**Last updated:** 9 Dec 2026 16:45 AEDT (measured 16:35 with [sql/test-set-measure.sql](sql/test-set-measure.sql)).

## F1 — Test set

Every active course open to international students whose title includes "nurs" or "diploma", at CQU, CSU, Federation, VU and VU Sydney/Brisbane (Victoria University of Wellington excluded). Five checks per course: English, academic entry, India, Nepal, scholarship.

Counting rules (Platform Admin decisions):
- **Graduate Diplomas (9 Dec 08:41):** where the university's own page states the entry for every country (for example "a bachelor degree or equivalent"), that quote counts for India and Nepal. A lead-in sentence with no requirement in it does not count; work experience alone does not count.
- **Not for international (9 Dec 13:59):** courses the university's own international page says have no offerings for international students leave the set (CSU 117253G, 117250K, 107739A).
- **Not offered:** courses with a Layer 4 `not_offered` item stay in the set until the Platform Admin decides; approval removes them.

### Result, 9 Dec 16:35

| University | Courses | English | Academic | India | Nepal | Scholarship | All five | Awaiting Layer 4 "not offered" |
|---|---|---|---|---|---|---|---|---|
| CQU | 27 | 17 | 12 | 12 | 2 | 27 | 2 | 0 |
| CSU | 4 | 4 | 1 | 0 | 0 | 4 | 0 | 0 |
| Federation | 20 | 17 | 8 | 2 | 2 | 20 | 2 | 2 |
| VU | 70 | 42 | 52 | 49 | 49 | 70 | 21 | 14 |
| VU Sydney/Brisbane | 10 | 7 | 5 | 3 | 3 | 10 | 3 | 3 |
| **Total** | **131** | **87** | **78** | **66** | **56** | **131** | **28** | **19** |

History: 8 Dec 08:40 18 of 134; 9 Dec 13:40 28 of 134 (Graduate Diploma rule); 9 Dec 16:35 28 of 131 (CSU not for international).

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

## F2 — Graduate Diploma entry exceptions

Entry Exceptions Register (Google Sheet `10cA_mFG7FOeengjP59tM6LkGHJAm7S6T-IuJ8IXfJ_c`, mirror only) and feedback rows FB-12A.C01-01 to C47-01. 57 Graduate Diplomas: 10 pass on the university's own quote; 3 not for international (CSU); 19 in Layer 4 as not offered; 25 waiting on G1, G2 or the English lane.

## F3 — C23 cycle acceptance

Recent GDAM admit cycles passed C23 (complete receipts, an outcome per key, revisions acknowledged, read-back showing). No admit cycle since 8 Dec 04:35; D74 admissions record no C23 receipt (alignment matrix A6).
