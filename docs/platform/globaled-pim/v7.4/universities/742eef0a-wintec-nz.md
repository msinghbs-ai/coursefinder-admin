# Wintec (Waikato Institute of Technology), New Zealand (742eef0a): record

S1-FieldConfig-NZCA, 31 Dec 2026, 09:14:59 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`WINTEC-SETTINGS-V2.csv`](../coord-s1/2026-12-31/WINTEC-SETTINGS-V2.csv) (68 rows, md5 0d60fcfdba76fcf41f5306efcb838c30).

The provider type setting comes first, as at Ara: `tafe_polytechnic` is not in `d74.proof_provider_types`.

## State by field (68 courses open to international students, 145 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 0 | **0** | The page prints the domestic price only; the international list is one file, refused by the capture |
| Start dates 2027 | 0 | **14 courses, 27 dates** | 34 print an induction or first day, no class start; 10 pages are not marked for international students; 10 other |
| English | 65 | **4 to put right: 2 too low, 2 lack their skills** | 61 agree with their page; 3 have none |
| Entry wording | 5 | **59 courses: 18 today, 41 once their newest copy is linked** | 3 end in "or"; 1 no page |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v2 (v1 lacked the discovery method) | class starts and four English scores | md5 3d633f5071ecb219f4ced556b7bd19dd |
| Rules 357, 358, 359 | entry: headings, fee lines, footnotes | tested on every bound copy and every newest copy |

## Where the values are
- **Course page**, `wintec.ac.nz/study-at-wintec/courses/<subject>/<name>`: "Course details" with "Feb 2027, Jul 2027", a price, "Available for International Students". **That price is the domestic one** (fees free, youth guarantee): never read.
- **"Entry criteria"** further down holds the wording and the IELTS score.
- **"Your first day"** holds full dates for each semester of 2027.
- **No 2027 academic calendar** is stored or was found by a search of its site.

## Starts: what is a class start here
- **Read, two forms.** "Classes start the week of Monday 15 February 2027" (8 courses in information technology), and a semester date whose own programme for the day ends in the first class (6 in media arts). Dates: 15 February and 19 July.
- **Not read: "Induction", 26 courses.** Where Wintec prints both, induction comes first and classes start the Monday after (11 and 15 February), so an induction date is not a start.
- **Not read: a first day with no word on classes, 8 courses:** WK2422 WK2525 1879 1880 1881 1882 1883 1884.
- **Held, 3:** 2992 (page says Thursday 19 February 2027, a Friday), WK2609 (two days printed as one), 2533 Social Work ("Subject to Approval").

## Entry
- The rule finds the wording on **all 67 newest copies**. 18 of the ready courses are linked to a clean copy now. 38 are linked to an older plain copy whose empty lines hold a carriage return; the reader counts those as a repeated line and holds the page. 3 have no linked copy (2552, 3187, 3563).
- A setting to skip such lines was refused by the rule check (a phrase needs 4 characters). Left there. The newest copies need no such setting.
- **Held, 3:** 2715, 2889, 5354. Their text ends in "or", because the last way in stands under the next heading.

## English to put right
| Course | Live | Page |
|---|---|---|
| 3760 Graduate Diploma in Engineering Technology | 6.0, 5.5 in each | 6.0; Writing and Speaking 6.0, Reading and Listening 5.5 |
| WK2343 Bachelor of Midwifery | 7.0, 6.5 in each | 7.0; Speaking and Listening 7.0, Reading and Writing 6.5 |
| WK2539 Master of Nursing | 7.0, no skills | 7.0 in all |
| 2533 Bachelor of Social Work | 6.5, no skills | 6.5 in all |

## Test
`fields_v1` with draft v2 on **every stored course copy: 508**, reader 7f3a3edb9bc5, 0 failed (jobs b8b528ec, 9b8fe969). Starts on 45 copies of exactly the 14 pages, only the two dates above, every date in its quote. No fee read on any copy. Identity: 64 of the newest pages prove their course by title; 2889 and 5354 are two records of one name, 2669 is not proved. No credit used.
