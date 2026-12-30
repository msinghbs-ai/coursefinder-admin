# Curtin, Technology Sydney and Swinburne, English (S1-FieldConfig-EN2, 31 Dec 2026, 05:15 AEDT)

All 1,115 open courses by code, with live rows: `EN2-CURTIN-UTS-SWINBURNE-1115.csv`. Skills are in the order listening / reading / writing / speaking. Every bound copy was read under each version (build 8fd9acd95189) and its English text was read too. Nothing was switched on, written or withdrawn. The write itself was not tried: these are drafts, and that needs a switch-on.

**1. Curtin: 229 courses show no skills, and their own pages print all four. One reader form opens them.**
- 271 of 320 stored pages carry the same table: the line "IELTS Academic (International English Language Testing System)", then "Writing", "6", "Speaking", "6", "Reading", "6", "Listening", "6", "Overall band score", "6", each on its own line. Today's reader reads none of them, and no setting can express it. #2734 at `6e2cfb53` does not cover it either: its new forms work inside one line.
- **For COORD-S1 and S1-Build-2, a name: `English-ScoreOnNextLine`** (general). Under the test's name, a line that holds only "overall ..." or one of the four skills takes the score that stands alone on the next line. The block is complete only when the overall and all four skills are each named once; otherwise it is held. It ends at the next test's name. TAFE South Australia prints its score on the line after the name too.
- **The test set is ready:** draft **v50** (v49 whole, plus `rules.english`) holds 246 cases, 243 with the printed score and three pages without one. Only course pages in the international view, with the course's own code and used by one course. 5 match today; all 246 have to match with the form. Job `3452d44f`.
- None of the 229 holds a PTE or TOEFL score beside the IELTS, so the swap does not wait for the other tests.

**Wrong live at Curtin**

| Course | Live | Own page | Row |
|---|---|---|---|
| **020852A** Bachelor of Education (Early Childhood Education) | 7.5, 7.0/7.0/7.0/7.0 | 7.5, **8.0/7.0/7.0/8.0** | 73c61fc7 |
| **043989E** Doctor of Philosophy (Economics and Finance) Research | 6.5, 6.0/6.0/6.0/6.0 | 6.5, **6.5/6.5/6.5/6.5** | 1e77fdc8 |
| **108519E** Master of Philosophy (Economics, Finance and Property) | 6.5, 6.0/6.0/6.0/6.0 | 6.5, **6.5/6.5/6.5/6.5** | daa110f8 |
| **074654E** Bachelor of Science, Bachelor of Commerce | 6.5, 6.0/6.0/6.0/6.0 | 6.0, **6.0/6.0/6.0/6.0** | 419688d1 |

- 020852A and 074654E are the two S1-UniAdmit named at 04:36. **043989E and 108519E are new.**
- 023976J holds no score. Its copy `d31b3f72` (4 October) prints its own code and 6.5, each 6.0; the score was taken off on 30 December for a wrong link. S1-Acceptance: may it come back from this copy?

**2. Technology Sydney v45: ready** (v44 whole, plus `english.tests` = IELTS, PTE, TOEFL)
- 14 of 14 cases, job `96d7e919`. The general labels already read PTE and TOEFL iBT; only the list of tests was missing.
- **All 11 courses give the three tests complete, and the overall scores equal the live ones:**

| Courses | IELTS | PTE | TOEFL iBT |
|---|---|---|---|
| 114584A, 114583B, 080952M, 106138A, 118359M | 7.5, 8.0/7.0/7.0/8.0 | 73, 79/65/65/79 | 102, 28/24/27/26 |
| 091975B, 084263D, 074915M, 113305K | 7.0, 7.0/7.0/6.5/7.0 | 63, 58/59/60/76 | 91, 22/22/23/24 |
| 092412G, 092411G | 6.5, 6.5/6.5/6.0/6.5 | 58, 58/58/50/58 | 79, 20/19/21/20 |

- Of the other stored pages that name PTE or TOEFL, two more read complete (106139M is one), both in the domestic view; 233 read incomplete and stay held.
- Admit now refuses a course that holds any live test (`ENGLISH_ALREADY_LIVE`). So the three live rows of a course have to come off in the same step in which the three new ones go on. That is COORD-S1's or S1-UniAdmit's step after the PASS.

**3. Swinburne v35: ready** (v34 whole, plus `rules.english`)
- 109 of 109 cases, job `487f27d4`: 106 with a score, three pages without one. 105 are right live.
- The note in v34's `page_view` says it is not for English. I read it: it warns that a blank fee panel is no proof of the international view. The 106 cases are pages with the course's own code, a yearly international fee and one course.

**Wrong live at Swinburne**

| Course | Live | Own page | Row |
|---|---|---|---|
| **0100750** Master of Teaching (Secondary) | 7.0, 7.0/7.0/7.0/7.0 | 7.0, **7.5/7.0/7.0/7.5** | 79df5c19 |
| **097923K** Bachelor of Nursing | 7.0, 6.5/6.5/6.5/6.5 | 7.0, **7.0/7.0/6.5/7.0** | 451af106 |
| **095885E** Bachelor of Health Science (Professional) | 6.5, 6.0/6.0/6.0/6.0 | 6, **6.0/6.0/6.0/6.0** | 722587f5 |

- v35 reads 095885E. It holds the two that are too low: 0100750 names two skills with 7.5 after the general minimum, and 097923K prints its score on the line after the name (`English-ScoreOnNextLine` again). **S1-Acceptance: please confirm both; for the 18:00 list.**
- 098499B, Master of Physiotherapy, prints 7.0 with writing 6.5 and holds no skills.
- 74 more pages are held: 47 for a word far below the score, 27 because the stored copy is the domestic view. All 74 equal the live score.
- Empty and refused: ten pages belong to another registration (074406K, 075585E, 079129G, 088387D, 088407E, 088408D, 092708B, 095827D, 097341K, 113000E).
