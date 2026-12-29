# India and Nepal marks: held but not shown, and marks missed on copies we hold (COORD-S1, look-ahead audit, 29 Dec 2026, 23:10 AEDT)
Read only, stored copies and the live Website v3 answer with the student's country set. No catalogue value written. Counts are bachelor and honours courses.

## 1. A table row in the database is not a mark a student sees
I had counted a university as "India live" when its table had active rows. The student's page resolves the table course by course (`security.entry_resolve_v1`). Six sampled bachelor courses a university, 21 universities:
- **Shown on the sample:** Central Queensland, Tasmania, Wollongong, Victoria, Western Sydney (both); UTS, ACU, Swinburne, Charles Darwin (India); Federation, Newcastle, Charles Sturt, Queensland, Sydney (some courses).
- **Not shown on the sample, table held:** Adelaide, Flinders, Macquarie (master's rows only), Western Australia, Canberra; RMIT and ANU one course of six for India.

| University | Courses | Why the held table does not show | What opens it |
|---|---|---|---|
| Western Australia | 122 | the course holds no rank to enter the ATAR table with | the page prints it on 97 of 121 stored pages ("an ATAR of at least 70, or equivalent as recognised by UWA") |
| ANU | 105 | the same | 102 of 102 stored pages print a rank near the words; which wording is the entry rank is still to be proved |
| Canberra | 106 | rows filed under "certificate" level, and the wrong column (section 3) | correct the rows; 52 of 84 stored pages print "Selection rank : 60" and the like |
| Adelaide | 202 | the rows have no study level | the document is its undergraduate table (4d15ff28); India 70% and 80% are complete, Nepal says only "See Note B" |
| Flinders | 224 | no rank held | 3 of 203 pages print one that may serve; 59 courses hold a guaranteed-entry ATAR for domestic students, not to be used without proof |
| RMIT | 204 | no band held | its pages print domestic ATARs only; not a proof for this table |

**The engine step was approved and never started:** Entry-CourseOwnAtar, release 365 §6, 28 Dec 20:50. No pull request exists. The page counts are text matches, not proved values.

## 2. Marks on copies we already hold, missed until now
| University | Copy | India | Nepal |
|---|---|---|---|
| Charles Darwin (49) | cf703482, the copy its India row came from; again on 9e20deac of 21 Dec | State Boards 65%, Punjab and Haryana 75% (not live) | **NEB Year 12 GPA 2.6; Higher Secondary before 2018, 65%** |
| Curtin (102) | 3eb25964, "Overseas qualifications recognised by Curtin University", 2026 edition, stored 28 Oct, **never read until 22:59** | CBSE 60%, ISC 60%, State Boards 65% | **Higher Secondary 68%** |
| Melbourne (38) | b0342d18 and b8748183, 28 Nov | CBSE and ISC for 2027: Agriculture 70, Arts 74, Biomedicine 89, Commerce 90, Design 80, Oral Health 94, Science 85. State Boards (three named boards, no year printed): 75, 75, 90, 93, 85, 95, 85 | not found |
| Canberra (106) | 2bdb4a60 | section 3 | Proficiency Certificate 70% at rank 60 and 65, not accepted above; Higher Secondary by rank, before 2018 by per cent |

- Curtin's file is served from a file host, not curtin.edu.au. Its own page `study/applying/overseas-qualifications` (e94db2c2, 8517efe3) must be shown to link it first. The marks are for courses that need ATAR 70 only.
- QUT's two "by country" PDFs (4ac8c62f and its pair) are stored copies of a sign-in page, not the documents. No route past the sign-in.

## 3. Canberra's nine live India rows hold the wrong column
The page prints: qualification, how it is worked out, **UC selection rank**, **score**. The rows hold the rank as the mark. Example: CBSE at rank 75 needs **78%**; the row says 75. CBSE and ISC: 75, 80, 85 should be 78, 83, 87. State Boards: 75, 80, 85 should be 83, 88, 92. The two lower ranks (60, 65) are missing. They were admitted 21 Nov (run f38a81a9, AI reader). **No Canberra course page shows them** (0 of 182 on Website v3 with India chosen), because the level is wrong too. Malaysia (6 rows) and Solomon Islands (8) of the same run need the same check.

Signed: COORD-S1
