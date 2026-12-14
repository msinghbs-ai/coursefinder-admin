# The 263 queued no-offer intake courses: current dated-2027 intake check

COORD-S1 · 14 Dec 2026 · PA-P0-ADMISSION-RECOVERY-01 · PC-V73-20261214-14 and -16.

**Source.** Signed Pilot Admin, Catalogue › Courses, each of the 263 distinct `queued_code` values in [`QUEUE-NO-OFFER-INTAKES-1407.csv`](QUEUE-NO-OFFER-INTAKES-1407.csv), searched one by one between 15:24 and 15:29 AEDT. Columns read: Intakes, Intake year, Exact commencement date, International fee. No SQL. The extra columns were switched off again afterwards (the list is back to 14 of 42 columns).

**Result.** All 263 were found, each exactly once.

| State on the course list | Courses |
|---|---:|
| **No dated 2027 intake** (intake year and exact date not held) | **263 of 263** |
| … months only (for example "Feb +1"), year and date "Not held" | 229 |
| … intakes "Missing" | 15 |
| … "Held by validation" (all ANU) | 9 |
| … "Pending extraction" | 8 |
| … "Waiting for review" | 2 |
| International fee shown for **2027** | 117 |
| International fee shown for 2026 only | 77 |
| No international fee | 69 |

**By provider** (courses; months-only; other states; fee 2027 / 2026 / none):

| Provider | Courses | Months only | Other | Fee 2027 | Fee 2026 | No fee |
|---|---:|---:|---:|---:|---:|---:|
| Flinders | 35 | 34 | 1 | 28 | 5 | 2 |
| RMIT | 34 | 31 | 3 | 30 | 0 | 4 |
| La Trobe | 22 | 22 | 0 | 17 | 0 | 5 |
| Wollongong | 20 | 20 | 0 | 3 | 11 | 6 |
| ANU | 17 | 3 | 14 | 0 | 16 | 1 |
| Curtin | 15 | 12 | 3 | 8 | 0 | 7 |
| Victoria University | 13 | 13 | 0 | 0 | 1 | 12 |
| Bond | 9 | 9 | 0 | 0 | 0 | 9 |
| Southern Cross | 9 | 9 | 0 | 0 | 9 | 0 |
| Murdoch | 8 | 8 | 0 | 1 | 7 | 0 |
| Western Sydney | 7 | 7 | 0 | 6 | 1 | 0 |
| Alphacrucis | 7 | 6 | 1 | 0 | 0 | 7 |
| UNE; USQ Sydney; CDU; Monash; Swinburne | 6 each | | | 1; 0; 6; 5; 0 | | |
| Excelsia; SAE | 5 each | | | 0; 0 | | |
| UNSW; Torrens | 4 each | | | 0; 0 | | |
| ACU; Federation | 3 each | | | 3; 1 | | |
| CSU; UQ; UTS; Newcastle; Moore | 2 each | | | 2; 2; 1; 2; 0 | | |
| NIDA; Deakin; CQU | 1 each | | | 0; 1; 0 | | |

**What this means.**
- The 263 queued courses are **real current gaps** for the dated 2027 intake. This confirms PC-V73-20261214-16; COORD-S1's 14:43 "already filled" reading stays withdrawn.
- They are **not proven eligible**. The queued proofs are mostly sibling-page or unsafe values (calendar default, month with no year). The target field missing and the candidate being unusable coexist.
- Highest potential gain: the **117 with a 2027 fee**. If such a course also holds its official link, a valid dated 2027 intake would complete it. Links are not read in this check.
- Not counted: the 3,401 queue keys with no resolved course.
