# Unitec, New Zealand (66f6fcc9): record

S1-FieldConfig-NZCA, 31 Dec 2026, 10:25:57 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`UNITEC-SETTINGS-V1.csv`](../coord-s1/2026-12-31/UNITEC-SETTINGS-V1.csv) (46 rows, md5 69f492a64a57f4f4983bec4e1e7c8194).
English and entry wording first (release 606 §3). Fees and starts wait for the provider type setting.

## State by field (46 courses open to international students, 81 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| English | 41 | **4: 2 too low, 1 lacks its skills, 1 has nothing** | 37 agree with their page; 3 pages say the course is not open to international students; 2 have none |
| Entry wording | 0 | **18: 16 today, 2 once their newest copy is linked** | 16 only point to a table by country; 4 by strand; 8 other |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v1 | first mapping: four English scores | md5 23b68bfefd00cac30e0ae1aa1a378f25 |
| Rules 377, 373, 374 | entry: headings, fee lines, footnotes. **377 replaces 372, 375 and 376: do not review those** | read on every newest copy and every linked copy |

## Where the values are
- **Course page**, `unitec.ac.nz/career-and-study-options/<area>/<name>`: under "Admission requirements" a block **Domestic students** and a block **International students**, each with "Academic requirements" and "English entry requirements". Both stand on one copy, so the audience is proved.
- **The heading is part of the entry text on purpose.** Eight master's and postgraduate courses print the same words in both blocks. Without the heading the reader cannot tell which one it took and holds the page. With it, the text begins "International students".
- **By country:** `/international/study-with-us/country-specific-criteria` (copy of 27 November) gives diploma and degree entry for each country. India: 55% and 70% in four academic subjects of the 10+2. Nepal is there too. Sixteen courses name only this table. It is a table by country, for the entry table route, not for the wording rule.
- **Fee:** the page prints "International students $27,207.20 (approximate fees for 120 credits)", with no year beside it. **Semester dates** stand below it, 2027 on most pages and still 2026 on some.

## English to put right
| Course | Live | Page, International students |
|---|---|---|
| 5744 Bachelor of Social Work | 6.0, 5.5 in each | 6.5, none below 6.5 |
| CA2381 Bachelor of Engineering Technology | 6.0, 5.5 in each | 6.0; Writing and Speaking 6.0, Reading and Listening 5.5 (civil and electrical alike) |
| 3777 Bachelor of Nursing | 6.5, no skills | 6.5 in each |
| CA2109 Bachelor of Business | nothing | 6.0, none below 5.5 (management and marketing alike) |

## Entry, held
- **The pages are by strand and their conditions differ, 4:** CA2320 CA2381 CA2222 CA2109.
- **Not open to international students, by their own page, 3:** 2489, 2660, 2589.
- **2742 Bachelor of Social Practice:** its address now shows Bachelor of Social Work.
- **English inside the academic list, 2:** 3777, 2959. **No academic condition, 2:** 3097, 2860.

## All four fields, release 627 (31 Dec 2026, 14:32:54 AEDT)
Row by row: [`UNITEC-CLOSE-V5.csv`](../coord-s1/2026-12-31/UNITEC-CLOSE-V5.csv) (46 rows, md5 3bfba6b9d757a14a8d777a06b8c80315).

### Drafts
| Draft | What | Test |
|---|---|---|
| **Mapping v5** (md5 df558c42ef6fb48cba1e20be2cbbfee8; v2 to v4 are earlier tries, do not review) | v1's English, the 2027 starts, the 2027 fee where the reader can prove its year | job 7f2f80c5: 232 copies with a page text, 0 failed; 157 dates, all as printed; 15 fee readings on 5 courses, all as printed; every check true |
| **Rule 411** | second condition: CV and portfolio of CA2302, CA2358, CA2304, beside the entry text or neither | read on all 9 stored copies of the three pages, on no other page |
| **Rule 413** | the university's table by country as entry source (`/international/study-with-us/country-specific-criteria`) | address only; a draft cannot be read |
| **Rule 420** (replaces 377) | entry of the four English language certificates | with the pages' own headings: 12 copies change, all of these certificates, no other text changes |
| Rules 414 to 419 | not needed: the same values stand in mapping v5, which was tested with them | do not review |

**Slip of this morning:** I tested 377 without the pages' own headings. With them, 3667, 1882 and 1884 were held by the live rule on every copy, so three of the nine passed texts could not be written. 420 mends that. Their text now begins behind "For this programme, you will need the following:".

### Starts
Rule B on the page's own words: "Start dates: February or July" and, further down, "Sem 1 2027: 22 Feb". The first day is taken only when the stated month is the month in which a semester begins.
- **36 courses.** Architecture (CA2302, CA2358, CA2304) says February, its semester begins on 1 March: only July is read. CA2190 says February with the same semester: nothing is read.
- "The July intake is only open to domestic students" (CA2357, CA2190): July is not read.

### Fees
- **"International fees 2027"** (`/international/study-with-us/international-fees`, copy fce24a3f, 25 October) says "International tuition fees for 2027 intakes are as per the following table". 37 of the 38 course pages with a price print the same amount; Social Work (5744) is not in the table.
- **The course page's own line cannot be read for 32 courses:** "$27,207.20 (NZD) (approximate fees for 120 credits only). Save up to $2,000 (NZD) with Unitec International Study Grant 2027." The reader takes 2027 for the year of the second amount and holds the line. That is a safety check of the engine; no setting changes it.
- **Five pages have no such offer** (3777, CA2311, 4208, 4209, 2590); there the 2027 semester dates directly below prove the year.
- 120 credits is one year. 60 credits (4208 and the certificates) is the whole programme.

## Correction (31 Dec 2026, 15:02:36 AEDT): the fee of all 37 open courses can be read
Row by row: [`UNITEC-CLOSE-V7.csv`](../coord-s1/2026-12-31/UNITEC-CLOSE-V7.csv) (46 rows, md5 b836b8ad5a39336337f8115b828ddcb4). It replaces V5.
- **Mapping v7** (md5 226f929a27e12ae1080cdaa8010f0ff8) replaces v5 and v6. The fee takes the one year its own block prints (`fee.year_from_page`): the Study Grant 2027 on the fee's own line or, where there is none, "Sem 1 2027" directly below.
- Job c1c22e79: 232 copies, 0 failed, 166 fee readings and 157 dates; every check of the reader true. Ten older copies that still show 2026 dates beside it are held.
- **I was wrong twice at 14:32.** "No setting changes it" is not true, this one does. And "every check true" was not true for v5: its currency check failed on all 15 fee readings, because NZD stands on the platform's list of foreign currencies. v7 names NZD as the home currency.
- 36 courses have a fee and a start. CA2190 has a fee and no start.
