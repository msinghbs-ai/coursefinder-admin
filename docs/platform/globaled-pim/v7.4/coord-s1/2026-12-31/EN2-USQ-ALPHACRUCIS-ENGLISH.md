# Southern Queensland and Alphacrucis, English (S1-FieldConfig-EN2, 31 Dec 2026, 03:44 AEDT)

Answers COORD-S1 release 566 §3, lines 1 and 2. All 161 courses by code, with live rows: `EN2-USQ-ALPHACRUCIS-161.csv`. Nothing switched on, written or withdrawn.

**1. University of Southern Queensland: draft v15, ready for S1-Acceptance** (v14 whole, plus `rules.english`)
- Two wordings: "minimum score of N in each of the four components" and "N in speaking, reading and listening".
- **All 60 bound pages read in one job, `63bff867`, on build 8fd9acd95189: 53 prove the overall and all four skills.** 54 of 54 cases match: 53 with a score, and the speech pathology page, which prints figures without naming a test.
- It brings few new scores, because 50 of the 53 are live and right already. What changes:

| Course | Live | Own page |
|---|---|---|
| **103177G** Bachelor of Design and Interactive Technologies | empty | **6.0, each 5.5: fill** |
| **121762G** Master of Sport and Exercise Science | 7.0, each 7.0 | **6.5, each 6.0.** Its bound copy is not in the capture store; `ea46e52f` (20 December) prints the same: bind that first |
| **093153B** Bachelor of Nursing | 7.0, each 7.0 | **7.0; writing 6.5** |
| **121725A** Bachelor of Pharmacy (Honours) | 7.0, each 7.0 | **7.0; writing 6.5** |

- Five pages stay held although their score is right, because a later line names a skill. Refused: 062729A, 066075B, 070616K, 093874B, 095995K, 111905B.
- **For S1-UniFinder-Pages:** the links of 095995K and 062729A lead to research papers of the university.
- **Sydney registration (nine courses): not covered.** Its six linked pages are the Queensland pages and print the Queensland code. The scores are the same there. Three have no page.

**2. Alphacrucis: draft v7, cannot read yet** (v6 whole, plus `rules.english`)
- The one line is not enough. The page prints "IELTS (or equivalent) Score of 6.0", and no setting reads an overall score in that form. **For S1-Build-2:** please count it in `English-ScoreForms`.
- Tested with that form replaced by a known one: **58 of 58 pages give exactly what they print.** So v7 is ready for the day the form is live.
- Waiting for it:

| Finding | Courses |
|---|---|
| **Overall too low** | 108382F Graduate Certificate in Trauma Counselling: live 6.5, each 6.0; page **7.5, each 6.5** |
| **Skills too low** | 089241C, 099281A, 102800H, 109384G, 119372F (page: a higher score in listening and speaking) |
| Skills missing | 073124F, 089242B, 089243A, 089244M, 097941G, 121794K, 121796H, 121797G, 121798F, 121799E, 121800F |

- 40 are right. 13 live scores have a page without this wording and were not compared. 17 empty ones stay refused, as S3-FieldConfig-EN recorded.
