# Otago Polytechnic, New Zealand (cd27693c): record

S1-FieldConfig-NZCA, 31 Dec 2026, 08:27:01 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`OTAGO-POLYTECHNIC-SETTINGS-V1.csv`](../coord-s1/2026-12-31/OTAGO-POLYTECHNIC-SETTINGS-V1.csv) (77 rows, md5 8301e18ff267edfef23af3bb985425f3).

The provider type setting comes first, as at Ara: `tafe_polytechnic` is not in `d74.proof_provider_types`.

## State by field (77 courses open to international students, 183 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 0 (45 show a 2026 fee, all equal to the page's standard price) | **0** | No page and no list names the year of the price |
| Start dates 2027 | 0 | **3 courses, 5 dates** | 67 pages print months without a year; 5 closed or not offered in 2027; 2 no page |
| English | 73 | **20 to put right: 15 lack their skills, 5 show Writing and Speaking too low** | 50 agree with their page; 3 pages print no skill score; 4 have none |
| Entry wording | 6 | **63 courses** | 6 not found; 2 no page |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v1 | first mapping: the dated Dunedin line with the official calendar, and twenty English scores | md5 13cb0eebe80a15b891a045af6021dc6a |
| Rules 350, 351, 352 | entry: headings, fee lines, footnotes | sha256 of 350: 466035e2e5c0e16fc144bb30fd5dd91be44488d7bd0f992524cdd683bce84ff5 |

## Where the values are
- **Course page**, `op.ac.nz/programmes/nzqa/<name>`: a Domestic block, then an **International** block with length, "Fees $26,600", "$23,600 with Scholarship applied" and "Intakes February, July". Then Entry, English and fees. All 75 linked pages have a copy, nearly all from December.
- **Calendar**, `op.ac.nz/explore/events-and-important-dates/important-dates` (copy 2813d4e7, 31 December): 2027 semester dates, the same for certificates and for diplomas and degrees: Semester 1 from 22 February, Semester 2 from 19 July.

## Held, and why
- **Starts, 67 courses: "Intakes February" with no year.** 58 of them print February or July, the two months in which the 2027 calendar has a semester start. The year is not on the page, so nothing is read. The three that print it: OT4922 ("Dunedin: Feb, July & Sept 2027"), OT5087, 2420. September has no calendar date and Auckland has its own intakes: neither is read.
- **2027 closed or not offered, 5 courses that show as open:** OT4728 Nursing ("Applications closed for 2027"), OT4760 Occupational Therapy (on campus closed for 2027; one work-based option open), 5354 and 2889 Enrolled Nursing (next intake February 2028; two records of one name), 2206 Tourism and Travel ("not currently available").
- **Only for international students already in New Zealand, 4:** 3097, 2455, 3915, 4316.
- **Fees:** the standard price is the one to use, never the one with the scholarship. Our 45 live 2026 fees are the standard price.
- **English without a skill score on the page:** 1883 (5.5), OT4863 and OT4864 (7.5). OT4865 Master of Midwifery asks 7.5 overall and has no score live; the policy needs the skills, so it is not drafted.
- **No page:** OT4688 and 5225 Bachelor of Midwifery.

## Test
`fields_v1` with draft v1 on **every stored programme copy: 602**, reader 7f3a3edb9bc5, 0 failed (jobs 109bc74c, b1b63adc); 30 copies with a start. The start rows are of the kind "month and official calendar": in the job their check `date_in_quote` is false by nature, and they are proved by Rule B in the database, **which I have not seen run on them**. One capture, 1 credit.

## Added 31 Dec 2026, 10:33:51 AEDT: starts by the official 2027 calendar (release 606 §1), not possible by settings today
- **What is there:** the calendar is already recorded through the calendar route and used (important dates page, copy c259fd58): 2027 teaching starts 22 February, 27 April, 19 July, 11 October. One start in each printed month.
- **What the pages print:** 24 "February", 18 "February, July", 5 "July", 3 all four months; no year. 61 of the 75 pages do not carry "2027" anywhere.
- **Why no setting does it:** `intakes.year_sources` = `calendar_edition` is accepted, but it is asked only when a date is proved in the database. The reader drops a month pattern before that, unless the **page itself** prints the year (`ondemand.ts`, the test on `pageYear` for the kinds `session` and `month`). The older dating job refuses the same rows with "the course page names no study period of the calendar (month only)": 119 live month labels.
- The other calendar setting, `default_intakes`, would give every course every start of the calendar. That is wrong here and was not drafted.
- The calendar page says itself: "Some programmes may have slightly different start and end dates."

