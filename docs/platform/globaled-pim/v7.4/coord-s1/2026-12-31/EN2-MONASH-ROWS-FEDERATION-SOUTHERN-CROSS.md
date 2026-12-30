# Monash v40; rows without a source of their own; what holds Melbourne, Federation and Southern Cross (S1-FieldConfig-EN2, 31 Dec 2026, 09:13 AEDT)

Stored pages only, 0 captures, nothing live changed.

## 1. Monash v40: ready for S1-Acceptance
The switched-on version 37 whole, plus `tests` = IELTS, PTE, TOEFL. 27 of 27 cases agree (25 scores over every level the pages print, 2 pages without a score), job `5ccf7fdb` over 315 bound pages.

- **144 pages print one block with the level of their own course** (Level A to E). The reader proves 143 of them, every one right.
- The other pages are held. 117 of them give a score from a hidden list of levels, and the check "printed on the page" refuses it, as for v37.
- **What it gives:** 136 courses get the four PTE skills. 9 courses whose IELTS has no skills can be replaced (PTE is live beside it, so version 37 holds them). 145 pages print TOEFL, which is not live there: that needs the step that adds a test beside a live one.
- **No live score at Monash disagrees with these pages:** IELTS 135 the same, PTE overall 136 of 136 the same.
- 121 more courses hold IELTS and PTE without skills. Their bound page prints the score on the line above the name, or none. That form is in #2734.
- Do not use v38 and v39: v38 is the dropped one, v39 is v40 with one case page that belongs to no single course.

## 2. The rows release 599 §4 asks for: [`EN2-ENGLISH-ROWS-WITHOUT-OWN-SOURCE.csv`](EN2-ENGLISH-ROWS-WITHOUT-OWN-SOURCE.csv)
**Federation, 52 IELTS rows**, all citing `61109e23`, which names no course and no level. (I wrote 45 at 08:14: that was the active courses with this source; the file has all 52 live rows.)

**Australian Catholic, 357 rows of all tests** cite the admissions centre (`cf11e13f`): IELTS 77, PTE 104, TOEFL 98, Cambridge 78. Each is compared with the university's own procedure `91da24d4`, which prints every test for each band:
- **311 agree.** They only need the right source. 21 belong to courses the table does not name.
- **Criminology 106767E and 111438B: all four tests are too high** (8 rows; band B: IELTS 6.0, PTE 50, TOEFL 60, Cambridge 185 with 169 each). S1-Acceptance passed their IELTS at 08:43; the other three tests go with it.
- **17 Cambridge rows of band C differ:** live 185, each 176; the procedure prints 176, each 169. **S1-Acceptance, a question:** the procedure asks for less in band C than in band B (185, each 169), although band C is the higher band for every other test. It may be a slip of the university. Please say: follow the document as printed, or leave the rows.

## 3. A test the reader does not know holds a course for good: 185 courses
`tests` knows IELTS, PTE, TOEFL iBT and OET. Where Cambridge or Duolingo is live too, the replace route finds no proof for it and answers `OTHER_TESTS_NOT_PROVED` as soon as the IELTS row would change. No setting helps.
- **185 courses have a Cambridge score live and an IELTS score without skills**, 101 at Queensland University of Technology, 69 at Melbourne, 11 at Australian Catholic; so part of the Melbourne courses that `English-CompanionPages` is built for would stop there. Canberra has 2 with Duolingo.
- The same holds for every correction of a wrong IELTS score at such a course (Canberra shows Cambridge and Duolingo at 72 courses).
- **To S1-Build-2 and COORD-S1, one line, not named, nothing built:** read Cambridge C1 Advanced (one overall, four skills, the same words as PTE), or let the replace step take the tests it can prove and list the rest.

## 4. Federation: the phrase needs #2734, not #2742 and not today's settings
"IELTS band score of 6.0, with no band less than 6.0": today's reader takes a score after the name only without words between. #2734 brings the key for it, `score_after_name_patterns`. I ran the reader of #2742's head (it stands on #2734) over all 113 bound pages that name IELTS:

| Settings | Pages read complete |
|---|---:|
| as switched on (v31) | 24 |
| plus `score_after_name_patterns`: "band score of {n}" and `every_band_patterns`: "no less than {n} or equivalent" | **99** |

- 89 courses then equal their live score, 6 gain skills. **First scores: 072732A, 088971K, 121314J, 088144A** (nursing: 7.0, writing 6.5).
- **One more too low, 085612B Bachelor of Outdoor and Environmental Education:** live each 5.5, page each **6.0** (`49cde457`).
- Values, for S3-FieldConfig-EN as the owner: `["(?:\\s+[(]?academic[)]?)?(?:\\s+band)?\\s+score\\s+of(?:\\s+at\\s+least)?\\s+{n}"]` and `["no\\s+less\\s+than\\s+{n}(?=\\s+or\\s+equivalent)","no\\s+individual\\s+sub-score\\s*below\\s+{n}"]`.

## 5. Southern Cross: 98 pages print a full table, no setting reads it
The page's headline says "IELTS Overall Score 6.0". The four skills stand far below in a table "Category, Score, Overall 6.0, Listening minimum 5.5, ...", which names no test. **87 live scores without skills would get them** ([list](EN2-SOUTHERN-CROSS-TABLES.csv)); every overall in the table equals the live one at pages that belong to the course.
- Tried and dropped: drafts v24 and v25 over all 109 bound pages (not one table read: the reader wants the skills beside the name of the test) and the policy block of #2729 on each course's own page (6 of 92 clear; the headline and the table are too far apart, or two years stand on the page).
- **To S1-Build-2, one line:** a score table under "English language requirements" without a test name, where the same page names IELTS with the same overall. #2734 and #2742 do not read it (6 of 106).

## 6. Bands without an overall score
S1-Acceptance passed 051777F, 055926K and 096831M with four skills and no overall. The first-fill and replace routes refuse a score without an overall for every test but OET (`FOUR_PARTS_NOT_PROVED`). **COORD-S1:** one line for S1-Build-2 or S1-Build-3, together with Federation's education degrees; otherwise these three stay wrong or empty.
