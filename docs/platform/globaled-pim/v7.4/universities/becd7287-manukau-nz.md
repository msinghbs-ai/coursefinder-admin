# Manukau Institute of Technology, New Zealand (becd7287): record

S1-FieldConfig-NZCA, 31 Dec 2026, 10:29:13 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`MANUKAU-SETTINGS-V1.csv`](../coord-s1/2026-12-31/MANUKAU-SETTINGS-V1.csv) (42 rows, md5 d9de5a0d0844525b9efac01c971fab89).
English and entry wording first (release 606 §3). Fees and starts wait for the provider type setting.

## State by field (42 courses open to international students, 144 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Which course a page is for | by title | **own code on the page: 32 of the 42** | 4 by title; 6 not proved |
| English | 36 | **11 to put right: 8 lack their skills, 1 too low, 1 too high, 1 has nothing** | 2 more are wrong and have no value to put in; the rest agree or have none |
| Entry wording | 7 | **18: 16 today, 2 once their page is linked** | 5 speak of domestic students; 4 are programmes held twice; 8 other |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v1 | first mapping: eleven English scores | md5 6dde4e114cbf3d8d3d9603d9f58fdb97 |
| Rules 378, 379, 380 | entry: headings with a domestic marker, fee lines, footnotes | read on every newest copy and every linked copy |
| Rule **382** | the course's own code on its page, "Programme code: NZ2461". **Replaces 381: do not review that one** | 112 newest pages print an NZ code, one each; 106 are ours |

Rule 382 comes first: most titles here carry extra words, so identity by title refuses 20-odd pages that print their code. After its switch every copy must be read once more, or it answers `own_code_label_unread`.
**MN4331 and 4331 are two courses** (engineering technology and Pasifika education). The rule keeps the letters.

## Where the values are
- **Programme page**, `manukau.ac.nz/programme/<name>`: programme code, "International fees NZD $ 26,913 (approx.) per 120 credits" (no year), "Start dates February, July" (no year), then "Entry requirements" with an English part that names international students.

## English to put right
| Course | Live | Page |
|---|---|---|
| 2851 Diploma in Early Childhood Education and Care | 7.0 | 5.5, none below 5.0. The 7.0 on the page is for the degree that follows |
| MN4331 Bachelor of Engineering Technology | 6.0, 5.5 in each | 6.0; Writing and Speaking 6.0, Reading and Listening 5.5 |
| 4331 Bachelor of Education (Primary, Pasifika) | nothing | 7.0 in each |
| 2461 3627 2673 2509 2505 | 5.5, no skills | 5.5, none below 5.0 |
| 2514 | 6.0, no skills | 6.0, none below 5.5 |
| 2672 2671 | 5.0, no skills | 5.0, none below 5.0 |

**Wrong, and no value to put in:** 1884 shows 6.5, which is what the course leads to; its page is Unitec's and asks 6.0, none below 5.5. 3667 shows 5.5; its page asks no score for entry.
The title of MN4331 is also that of OT5066, a record without a page and without an international mark.

## Entry, held
- **Speaks of domestic students, 5:** 1842 2101 2505 2513 2459. **Programmes held twice, 4:** MN4483 and 3471, MN4183 and 3832.
- **Other, 8:** 2889 (its page prints the code of 5354), 1882 (2026 and 2027 criteria on one page), 2594 (English inside the list), 4066 (long declarations), 2516 (no academic condition), 2672 (words printed twice), 4331 (a footnote mark), 1884 (Unitec's page).

## All four fields, release 627 (31 Dec 2026, 15:34:28 AEDT)
Row by row: [`MANUKAU-CLOSE-V5.csv`](../coord-s1/2026-12-31/MANUKAU-CLOSE-V5.csv) (42 rows, md5 da62657b999f009fd0bbb95657c3118f). It replaces `MANUKAU-SETTINGS-V1.csv`.

| Draft | What | Test |
|---|---|---|
| **Mapping v5** (md5 95d5b50074c137ed6009cee7c8b45566; v2 to v4 are earlier tries, do not review) | v1's English and four more scores, the 2027 fee, the 2027 starts by six school calendars | job fdc7e398, at version 5: 198 copies, 0 failed; 108 fee readings, all as printed, every check true; 118 start rows |

### Fees: the page names the year itself
- Every programme page says, further down: **"the approximate fees quoted in this publication are based on the indicative 2027 fee structure"**. The fee takes that year (`fee.year_from_page`). 23 copies that say 2026 there, or print 2026 beside the fee, are held.
- The university's own **International Programme Guide 2027** (copy 0e2bac9c, captured today) prints the same amounts by programme name. One difference: 3563 Exercise, page 13,500 (12 December), guide 13,390.
- Per 120 credits is one year. Per 60 credits is the whole programme, read only where the page prints "Credits 60".
- Not read: 2673 (per 60 credits, the programme has 90), 2516 (one amount for each strand), 2505 and 2509 (onshore students only).

### Starts: the page prints the month, the school's calendar the day
- Fresh copies of the 2027 school calendars were taken today. Digital technologies, baking and hospitality, floristry, hairdressing, sport and English language share one set of dates: **15 February and 19 July**, English language also 4 October.
- Under the heading "2027 intakes" five of them still say "have the same intakes for 2026". The weekdays settle it: 15 February is a Monday in 2027, not in 2026.
- **"Tuesday 3 May" is not read:** 3 May 2027 is a Monday.
- The start rows carry "date not in quote", as every calendar start does. The database proves them only once these calendars are recorded and approved; Manukau has none for 2027 today.
- Left out, because their calendars give several starts in one month: education (2851, 4331: 15 February and 19 July), business (2461: 15 February, 19 July, 4 October), engineering (MN4331: 22 February, 19 July), maritime (2514 and 2515: 28 June; 2513: 8 March). 2459 is on no line of the business calendar.

### Closed for 2027
MN4457, MN4512, 4066 and 5354 (and 2889 on the same page): "Due to high demand, we are unable to take any more applications for 2027." v5 reads neither fee nor start there.

### Our record
- **20 fees stand as 2026 and are the 2027 fee:** 3471 MN4483 3233 3610 4331 MN4331 MN4457 MN4512 1842 2101 2411 1844 2851 2889 5354 2596 2515 3627 3628 4066. The copies they were read from (October) already say "2027 fee structure". The 2026 rate, where a page printed both years, was 26,000 for 120 credits.
- Right as 2026: 2513 and 2514 (26,000), 2459 (26,415).
- **3471 and MN4483:** the page prints MN3471. **3832 and MN4183:** the page prints MN3832. MN4483 and MN4183 are the second records.

### English from the guide
1842, 2595, 2596: 5.5. 3610: 6.0. The guide prints the overall score only; the pages print none.
