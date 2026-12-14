# Intake keys: business reconciliation of the 82 `NO_WRITER_ROW` keys and the 52 that followed

Read live at 09:24–09:33 AEDT on 15 Dec 2026, after the release of msinghbs-ai/Coursefinder-Pilot #2258 (s1956 and s1957, 08:30) and the `admit.presence_wake_per_run` change to 0 (09:08). Read only. Each value is from the canonical tables, the stored proof row (`pipeline.d74_proved_rows`) and the stored evidence. Nothing in this file was written by hand.

## How to read it

- **Before** is the course's active 2027 intake dates now, less every row inserted since the release (218 inserts, all `D74 row_verified`; no withdrawals by this route). **After** is the active 2027 dates now.
- **Label** is the proof row's kind and period, **Date** its commencement date (a dash means the row carries no date), **Quote** its evidence quotation.
- **Engine rule for a dated intake key** (`security.admit_key_missing_v1`): the key is eligible when the course has no 2027 intake, or (course active, `open_to_international` true, and the key's own start date not held). This applies only to proof rows of kind `dated`. Rows of kind `month`, `named`, `session`, `calendar_default` or `row` fall back to the course-level test: one active 2027 intake makes the course "present".
- **Receipt** is blank for every key: **none of the 134 keys has been admitted yet**.

### Classes

| Class | Meaning |
|---|---|
| DUP-PRE | Genuine duplicate: the course held this exact date before the release |
| DUP-POST | Duplicate of a date another key admitted after the release (receipt named) |
| ADD-READY | Additional valid date: the course holds other 2027 dates, this date is not held, the key is queued `ready` |
| FIRST-READY | First value: the course held no 2027 intake, the key is queued `ready` |
| FC | Possible false completeness: own date not held, parked by the course-level test because the row is not of kind `dated` |
| NO-DATE | The row carries no commencement date (a campus label, or a month without a day); not admissible as a dated intake |
| UNRESOLVED | No course resolved for the key (identity not proven) |

## Correction to the S1-Build entry of 08:12

The 08:12 entry said none of the 82 keys' courses held a 2027 intake. That check used each key's resolved course, and 54 of the 82 had no course resolved at 08:05, so for them it returned "none" without looking at a course. For the 28 keys resolved at 08:05 it holds: 115799M, the six JCU courses, 079592G, 104848J, 107883D, 119064G and 094389G have no 2027 intake. The courses resolved after the release (ANU, Curtin, Murdoch, RMIT 116818E, UQ, Canberra and WSU) held 2027 dates before the release, which is why 35 keys are parked `not_lacking`.

## Summary

| Set | Keys | Distinct courses | Keys with a date | Distinct course-dates | Held before release | Admitted after release by other keys | Admitted by these keys | Queued `ready` | Parked `not_lacking` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 82 | 82 | 28 (27 resolved, 1 unresolved) | 75 | 64 | 25 | 4 (107625M) | **0** | 47 | 35 |
| 52 | 52 | 23 | 34 | 34 | 33 | 0 | **0** | 13 | 39 |

| Class | of the 82 | of the 52 |
|---|---:|---:|
| DUP-PRE | 25 | 33 |
| DUP-POST | 4 | 0 |
| FC | 4 | 1 |
| NO-DATE | 7 (2 parked, 5 queued) | 18 (5 parked, 13 queued) |
| ADD-READY | 15 | 0 |
| FIRST-READY | 26 | 0 |
| UNRESOLVED | 1 | 0 |

- **Retained values:** none to retain yet (0 admitted).
- **Valid dates still to be decided by the writer (82 set):** 31 course-dates on `ready` keys (13 Curtin additional dates, 14 JCU first values over six courses, Griffith 1, Canberra 1, WSU 1, and 1 on the unresolved Curtin key).
- **Every course in both sets** is active with `open_to_international` true. No key is ineligible by course status.
- **The 52 additional keys:** you asked for 26. The release's `NO_WRITER_ROW` recheck woke 52 keys beyond the 82: everything held `NO_WRITER_ROW` between the 08:05 list and the release. The difference from 26 is not explained by any count S1-Build holds.

## The 35 `not_lacking` keys, one by one (why the engine treats the data as present)

| Key | Course | Own date | Held before | Engine decision | Class |
|---|---|---|---|---|---|
| 30668 | ANU 0101483 | 2027-02-22 | yes | course has 2027 dates; row kind `calendar_default` (course test) and own date held | DUP-PRE |
| 30669 | ANU 0101483 | 2027-07-26 | yes | as above | DUP-PRE |
| 30069 | ANU 113799E | 2027-02-22 | yes | as above | DUP-PRE |
| 30070 | ANU 113799E | 2027-07-26 | yes | as above | DUP-PRE |
| 31099 | Curtin 027213J | 2027-07-01 | yes | `dated`; own date held | DUP-PRE |
| 31101 | Curtin 027213J | 2027-02-15 | yes | `session`; own date held | DUP-PRE |
| 31102 | Curtin 027213J | 2027-07-19 | **no** | `session` (Semester 2); course test only; course holds 07-01 | FC |
| 30965 | Curtin 092977C | 2027-02-15 | yes | `session`; own date held | DUP-PRE |
| 30966 | Curtin 092977C | 2027-07-19 | **no** | `session` (Semester 2); course holds 02-15 | FC |
| 31542 | Curtin 107625M | 2027-01-21 | after release | `dated`; own date held since receipt 268967 | DUP-POST |
| 31543 | Curtin 107625M | 2027-01-28 | after release | held since receipt 268968 | DUP-POST |
| 31544 | Curtin 107625M | 2027-03-01 | after release | held since receipt 268969 | DUP-POST |
| 31545 | Curtin 107625M | 2027-07-01 | yes | own date held | DUP-PRE |
| 31546 | Curtin 107625M | 2027-04-30 | after release | held since receipt 268970 | DUP-POST |
| 31547 | Curtin 107625M | 2027-02-15 | yes | own date held | DUP-PRE |
| 31548 | Curtin 107625M | 2027-07-19 | **no** | `session` (Semester 2); course test only | FC |
| 31802 | Curtin 121213C | 2027-07-04 | yes | `dated`; own date held | DUP-PRE |
| 31804 | Curtin 121213C | 2027-02-15 | yes | `session`; own date held | DUP-PRE |
| 31805 | Curtin 121213C | 2027-07-19 | **no** | `session` (Semester 2); course holds 07-04 | FC |
| 23479 | Murdoch 114432F | none | — | `row` "Semester 1, 2027 Murdoch" carries no date; course present | NO-DATE |
| 23480 | Murdoch 114432F | 2027-02-22 | yes | own date held | DUP-PRE |
| 23481 | Murdoch 114432F | 2027-07-26 | yes | own date held | DUP-PRE |
| 28209 | RMIT 116818E | none | — | `month` "February", no day; course present (03-01, 07-19) | NO-DATE |
| 28210 | RMIT 116818E | 2027-07-19 | yes | own date held | DUP-PRE |
| 29028 | UQ 080723B | 2027-02-22 | yes | own date held | DUP-PRE |
| 29029 | UQ 080723B | 2027-07-26 | yes | own date held | DUP-PRE |
| 29319 | UQ 096362B | 2027-02-22 | yes | own date held | DUP-PRE |
| 29320 | UQ 096362B | 2027-07-26 | yes | own date held | DUP-PRE |
| 25344 | Canberra 095937J | 2027-02-15 | yes | own date held | DUP-PRE |
| 25345 | Canberra 095937J | 2027-08-09 | yes | own date held | DUP-PRE |
| 25334 | Canberra 099021K | 2027-08-09 | yes | own date held | DUP-PRE |
| 25342 | Canberra 106125F | 2027-02-15 | yes | own date held | DUP-PRE |
| 25337 | Canberra 110955M | 2027-02-15 | yes | own date held | DUP-PRE |
| 25338 | Canberra 110955M | 2027-08-09 | yes | own date held | DUP-PRE |
| 25047 | WSU 085665M | 2027-07-19 | yes | own date held | DUP-PRE |

The four FC keys are all Curtin "Semester 2, 2027" rows that resolve through the calendar to 19 Jul 2027. Each course's page also prints a dated 1 Jul (or 4 Jul) start, which is held. Whether 19 Jul is a separate intake or the same one is a person's decision. The engine did not admit it, and nothing was changed.

## The 82 keys by course

Columns: key | label (kind:period) | date | campus | quote | state:reason | class

### Adelaide University: Graduate Certificate in Creature Effects, CRICOS 115799M
Source: https://adelaide.edu.au/study/degrees/2027/graduate-certificate-in-creature-effects/int/ · before: none · after: none
- 24826 | month:June | — | — | "June" | ready | NO-DATE (first value course; no day given)

### Australian National University: Master of Science in Agricultural Innovation, CRICOS 0101483
Source: https://programsandcourses.anu.edu.au/2027/program/7670xnscai · before: 2027-02-22, 2027-07-26 · after: same
- 30668 | calendar_default:Semester 1 | 2027-02-22 | — | "22 Feb Semester 1 begins 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 30669 | calendar_default:Semester 2 | 2027-07-26 | — | "26 Jul Semester 2 begins 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE

### Australian National University: Master of Philosophy, School of Cybernetics, CRICOS 113799E
Source: https://programsandcourses.anu.edu.au/2027/program/8073xmphil · before: 2027-02-22, 2027-07-26 · after: same
- 30069 | calendar_default:Semester 1 | 2027-02-22 | — | "22 Feb Semester 1 begins 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 30070 | calendar_default:Semester 2 | 2027-07-26 | — | "26 Jul Semester 2 begins 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE

### Curtin University: Graduate Diploma in Project Management, CRICOS 027213J
Source: https://www.curtin.edu.au/study/offering/course-pg-graduate-diploma-in-project-management--gd-projm/ · before: 2027-02-15, 2027-07-01 · after: same
- 31096 | dated:21 January | 2027-01-21 | — | "21 January 2027" | ready | ADD-READY
- 31097 | dated:28 Jan | 2027-01-28 | — | "28 Jan 2027" | ready | ADD-READY
- 31098 | dated:1 Mar | 2027-03-01 | — | "1 Mar 2027" | ready | ADD-READY
- 31099 | dated:1 Jul | 2027-07-01 | — | "1 Jul 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 31100 | dated:30 Apr | 2027-04-30 | — | "30 Apr 2027" | ready | ADD-READY
- 31101 | session:Semester 1 | 2027-02-15 | — | "Semester 1, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 31102 | session:Semester 2 | 2027-07-19 | — | "Semester 2, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | FC

### Curtin University: Master of Predictive Analytics, CRICOS 092977C
Source: https://www.curtin.edu.au/study/offering/course-pg-master-of-predictive-analytics--mc-predan/?region=int · before: 2027-02-15 · after: same
- 30960 | dated:21 January | 2027-01-21 | — | "21 January 2027" | ready | ADD-READY
- 30961 | dated:28 Jan | 2027-01-28 | — | "28 Jan 2027" | ready | ADD-READY
- 30962 | dated:1 Mar | 2027-03-01 | — | "1 Mar 2027" | ready | ADD-READY
- 30963 | dated:1 Jul | 2027-07-01 | — | "1 Jul 2027" | ready | ADD-READY
- 30964 | dated:30 Apr | 2027-04-30 | — | "30 Apr 2027" | ready | ADD-READY
- 30965 | session:Semester 1 | 2027-02-15 | — | "Semester 1, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 30966 | session:Semester 2 | 2027-07-19 | — | "Semester 2, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | FC

### Curtin University: Master of Professional Accounting, CRICOS 107625M
Source: https://www.curtin.edu.au/study/offering/course-pg-master-of-professional-accounting--mc-prfacc/?region=int · before: 2027-02-15, 2027-07-01 · after: 2027-01-21, 01-28, 02-15, 03-01, 04-30, 07-01 (inserted after release by other keys: 01-21 receipt 268967, 01-28 268968, 03-01 268969, 04-30 268970)
- 31542 | dated:21 January | 2027-01-21 | — | "21 January 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-POST (268967)
- 31543 | dated:28 Jan | 2027-01-28 | — | "28 Jan 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-POST (268968)
- 31544 | dated:1 Mar | 2027-03-01 | — | "1 Mar 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-POST (268969)
- 31545 | dated:1 Jul | 2027-07-01 | — | "1 Jul 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 31546 | dated:30 Apr | 2027-04-30 | — | "30 Apr 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-POST (268970)
- 31547 | session:Semester 1 | 2027-02-15 | — | "Semester 1, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 31548 | session:Semester 2 | 2027-07-19 | — | "Semester 2, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | FC

### Curtin University: Graduate Diploma in Sustainability and Climate Leadership, CRICOS 121213C
Source: https://www.curtin.edu.au/study/offering/course-pg-graduate-diploma-in-sustainability-and-climate-leadership--gd-sclead/?region=int · before: 2027-02-15, 2027-07-04 · after: same
- 31799 | dated:21 January | 2027-01-21 | — | "21 January 2027" | ready | ADD-READY
- 31800 | dated:28 Jan | 2027-01-28 | — | "28 Jan 2027" | ready | ADD-READY
- 31801 | dated:1 Mar | 2027-03-01 | — | "1 Mar 2027" | ready | ADD-READY
- 31802 | dated:4 Jul | 2027-07-04 | — | "4 Jul 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 31803 | dated:30 Apr | 2027-04-30 | — | "30 Apr 2027" | ready | ADD-READY
- 31804 | session:Semester 1 | 2027-02-15 | — | "Semester 1, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 31805 | session:Semester 2 | 2027-07-19 | — | "Semester 2, 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | FC

### Curtin University: course not resolved
Source: https://www.curtin.edu.au/study/offering/course-rs-master-of-philosophy-agriculture-and-food-science--mr-arfod/ · before/after: no course
- 31045 | dated:21 January | 2027-01-21 | — | "21 January 2027" | ready | UNRESOLVED

### Griffith University: Master of Dentistry, CRICOS 094389G
Source: https://www.griffith.edu.au/study/degrees/master-of-dentistry-5703?location=dom · before: none · after: none
- 31946 | named:trimester 1 | 2027-03-01 | — | "Next intake Trimester 1 2027" | ready | FIRST-READY. Flag: the stored address carries `?location=dom`, although the proof records `international_view` true; for review before admission is relied on.

### James Cook University (before and after: none for every course; all FIRST-READY, `ready`)
- **017881M** Bachelor of Science - Bachelor of Laws, https://www.jcu.edu.au/courses/bachelor-of-science-bachelor-of-laws?international:
  - 25584 month:Trimester 3 | 2027-09-13 | Townsville | "Townsville: February, September"
  - 25585 month:Trimester 3 | 2027-09-13 | Cairns | "Cairns: February, September"
  - 25586 session:Trimester 1 | 2027-02-15 | Townsville | "Townsville: February, September"
  - 25587 session:Trimester 1 | 2027-02-15 | Cairns | "Cairns: February, September"
- **055156C** Master of Professional Accounting - Master of Business Administration, https://www.jcu.edu.au/courses/master-of-professional-accounting-master-of-business-administration?international:
  - 25626 month:Trimester 2 | 2027-05-31 | Cairns | "Cairns: February, May"
  - 25627 month:Trimester 3 | 2027-09-13 | Cairns | "Cairns: February, May, September"
  - 25628 session:Trimester 1 | 2027-02-15 | Cairns | "Cairns: February, May"
- **070091A** Master of Social Work (Professional Qualifying), https://www.jcu.edu.au/courses/master-of-social-work-professional-qualifying?international:
  - 25560 month:Trimester 3 | 2027-09-13 | Townsville
  - 25561 month:Trimester 3 | 2027-09-13 | Cairns
  - 25562 session:Trimester 1 | 2027-02-15 | Townsville
  - 25563 session:Trimester 1 | 2027-02-15 | Cairns
  - Quotes: "Townsville: February, September" / "Cairns: February, September"
- **085380B** Bachelor of Engineering (Honours) - Bachelor of Science, https://www.jcu.edu.au/courses/bachelor-of-engineering-honours-bachelor-of-science?international:
  - 25610 month:Trimester 3 | 2027-09-13 | Townsville
  - 25611 month:Trimester 3 | 2027-09-13 | Cairns
  - 25612 session:Trimester 1 | 2027-02-15 | Townsville
  - 25613 session:Trimester 1 | 2027-02-15 | Cairns
  - Quotes as 070091A.
- **092515M** Bachelor of Advanced Science, https://www.jcu.edu.au/courses/bachelor-of-advanced-science?international:
  - 25615 month:Trimester 3 | 2027-09-13 | Townsville
  - 25616 month:Trimester 3 | 2027-09-13 | Cairns
  - 25617 session:Trimester 1 | 2027-02-15 | Townsville
  - 25618 session:Trimester 1 | 2027-02-15 | Cairns
  - Quotes as 070091A.
- **121156G** Juris Doctor, https://www.jcu.edu.au/courses/juris-doctor?international:
  - 25571 month:Trimester 2 | 2027-05-31 | Townsville | "Townsville: February, May"
  - 25572 month:Trimester 2 | 2027-05-31 | Cairns | "Cairns: February, May"
  - 25573 month:Trimester 3 | 2027-09-13 | Townsville | "Townsville: February, May, September"
  - 25574 month:Trimester 3 | 2027-09-13 | Cairns | "Cairns: February, May, September"
  - 25575 session:Trimester 1 | 2027-02-15 | Townsville | "Townsville: February, May"
  - 25576 session:Trimester 1 | 2027-02-15 | Cairns | "Cairns: February, May"

### Murdoch University: Master of Food Science (Industry Practice and Innovation), CRICOS 114432F
Source: https://www.murdoch.edu.au/course/postgraduate/m1372?studentType=international · before: 2027-02-22, 2027-07-26 · after: same
- 23479 | row:Murdoch | — | — | "Semester 1, 2027 Murdoch" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | NO-DATE
- 23480 | row:Semester 1 | 2027-02-22 | Murdoch | "Semester 1, 2027 Murdoch Food Centre, Nambeelup Yes" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE
- 23481 | row:Semester 2 | 2027-07-26 | Murdoch | "Semester 2, 2027 Murdoch Food Centre, Nambeelup Yes" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE

### RMIT University
Quotes: "February" for every row below except 28210 ("July").

| Key | CRICOS | Course | Source | Before | Label | Date | State | Class |
|---|---|---|---|---|---|---|---|---|
| 27565 | 079592G | Bachelor of Social Work (Honours)/Bachelor of Social Science (Psychology) | …/bachelor-of-social-work-honoursbachelor-of-social-science-psychology-bh106 | none | month:February | — | ready | NO-DATE |
| 28268 | 104848J | Diploma of Conservation and Ecosystem Management | …/diploma-of-conservation-and-ecosystem-management-c5418 | none | month:February | — | ready | NO-DATE |
| 27975 | 107883D | Diploma of Screen and Media | …/diploma-of-screen-and-media-c5421 | none | month:February | — | ready | NO-DATE |
| 27591 | 119064G | Diploma of Photography and Digital Imaging | …/diploma-of-photography-and-digital-imaging-c5446 | none | month:February | — | ready | NO-DATE |
| 28209 | 116818E | Graduate Certificate in Dispute Resolution | …/graduate-certificate-in-dispute-resolution-gc218 | 2027-03-01, 2027-07-19 | month:February | — | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | NO-DATE |
| 28210 | 116818E | (same) | (same) | (same) | month:semester 2 | 2027-07-19 | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE |

All sources begin `https://www.rmit.edu.au/study-with-us/levels-of-study/`. After: same as before for every course.

### The University of Queensland (before and after: 2027-02-22, 2027-07-26; all DUP-PRE, `not_lacking:FIELD_HELD_LEFT_TO_SWEEP`)
- **080723B** Master of Information Technology, https://study.uq.edu.au/study-options/programs/master-information-technology-5581?studentType=international:
  - 29028 dated:Semester 1 | 2027-02-22 | "Semester 1 (22 Feb, 2027)"
  - 29029 dated:Semester 2 | 2027-07-26 | "Semester 2 (26 Jul, 2027)"
- **096362B** Bachelor of Engineering (Honours)/Bachelor of Computer Science, https://study.uq.edu.au/study-options/programs/bachelors-engineering-honours-computer-science-2569:
  - 29319 2027-02-22
  - 29320 2027-07-26
  - Quotes as 080723B.

### University of Canberra (sources are the official 2027 pages bound this morning; quote form: "2027 Bruce, Canberra Semester N <date> Open for domestic admissions Open for international admissions"; campus Bruce, Canberra)
- **095937J** Bachelor of Laws, https://www.canberra.edu.au/course/SCB101/2/2027, before and after 2027-02-15, 2027-08-09:
  - 25344 dated:Semester 1 | 2027-02-15 | not_lacking | DUP-PRE
  - 25345 dated:Semester 2 | 2027-08-09 | not_lacking | DUP-PRE
- **099021K** Bachelor of Arts/Bachelor of Communication & Media, https://www.canberra.edu.au/course/ARAR01/5/2027, before and after 2027-08-09:
  - 25333 dated:Semester 1 | 2027-02-15 | ready | ADD-READY
  - 25334 dated:Semester 2 | 2027-08-09 | not_lacking | DUP-PRE
- **106125F** Bachelor of Pharmacy, https://www.canberra.edu.au/course/HLB301/1/2027, before and after 2027-02-15:
  - 25342 dated:Semester 1 | 2027-02-15 | not_lacking | DUP-PRE
- **110955M** Bachelor of Film Production, https://www.canberra.edu.au/course/ARB006/1/2027, before and after 2027-02-15, 2027-08-09:
  - 25337 2027-02-15 | not_lacking | DUP-PRE
  - 25338 2027-08-09 | not_lacking | DUP-PRE

### Western Sydney University: Master of Nursing, CRICOS 085665M
Source: https://www.westernsydney.edu.au/future/study/courses/postgraduate/master-of-nursing · before: 2027-07-19 · after: same
- 25046 | dated:01 March | 2027-03-01 | — | "Next Start Date 01 March 2027" | ready | ADD-READY
- 25047 | dated:19 July | 2027-07-19 | — | "Next Start Date 01 March 2027 19 July 2027" | not_lacking:FIELD_HELD_LEFT_TO_SWEEP | DUP-PRE

## The 52 additional keys by course

### Australian Catholic University (before and after: none; every key `ready`, NO-DATE)
Every row carries a month and year but no day: "February 2027", "July 2027", "Start dates February 2027".

| Key | CRICOS | Course | Label | Quote |
|---|---|---|---|---|
| 33161 | 098379K | Bachelor of Psychological Science/Bachelor of Arts | dated:February 2027 | "February 2027" |
| 33162 | 098379K | (same) | row:February | "Start dates February 2027" |
| 33119 | 098381E | Bachelor of Psychological Science/Bachelor of Exercise and Sports Science | dated:February 2027 | "February 2027" |
| 33120 | 098381E | (same) | row:February | "Start dates February 2027" |
| 33137 | 108636M | Bachelor of Criminology and Criminal Justice/Bachelor of Laws | dated:February 2027 | "February 2027" |
| 33138 | 108636M | (same) | dated:July 2027 | "July 2027" |
| 33139 | 108636M | (same) | row:February | "Start dates February 2027" |
| 33147 | 120258J | Bachelor of Exercise and Sports Science/Bachelor of Business | dated:February 2027 | "February 2027" |
| 33148 | 120258J | (same) | dated:July 2027 | "July 2027" |
| 33149 | 120258J | (same) | row:February | "Start dates February 2027" |
| 33122 | 120259H | Bachelor of Education (Secondary)/Bachelor of Arts | dated:February 2027 | "February 2027" |
| 33123 | 120259H | (same) | dated:July 2027 | "July 2027" |
| 33124 | 120259H | (same) | row:February | "Start dates February 2027" |

Sources: `https://www.acu.edu.au/course/<course-slug>?type=International`.

### Murdoch University (before and after: 2027-02-22, 2027-07-26; all `not_lacking:FIELD_HELD_LEFT_TO_SWEEP`)
For each course: the `row:Murdoch` key has no date (NO-DATE); Semester 1 (2027-02-22) and Semester 2 (2027-07-26) are DUP-PRE. Quotes: "Semester 1, 2027 Murdoch" / "Semester 1, 2027 Murdoch Yes" / "Semester 2, 2027 Murdoch Yes".

| Course | CRICOS | Source | NO-DATE | Semester 1 | Semester 2 |
|---|---|---|---|---|---|
| Bachelor of Science (Honours) | 002985D | https://www.murdoch.edu.au/course/honours/h1257?studentType=international | 34784 | 34785 | 34786 |
| Bachelor of Information Technology and Business | 0101414 | https://www.murdoch.edu.au/course/undergraduate/b1375?studentType=international | 34780 | 34781 | 34782 |
| Master of Veterinary Clinical Studies | 099315G | https://www.murdoch.edu.au/course/postgraduate/m1223?studentType=international | 34772 | 34773 | 34774 |
| Bachelor of Information Technology | 102605M | https://www.murdoch.edu.au/course/undergraduate/b1390?studentType=international | 34788 | 34789 | 34790 |
| Bachelor of Education (Early Childhood and Primary Teaching) | 110544H | https://www.murdoch.edu.au/course/undergraduate/b1405?studentType=international | 34776 | 34777 | 34778 |

### Queensland University of Technology (all DUP-PRE, `not_lacking:FIELD_HELD_LEFT_TO_SWEEP`)
Labels: month:Semester 1 → 2027-02-22 (quote "February"); month:Semester 2 → 2027-07-19 (quote "July"). Sources: `https://www.qut.edu.au/courses/<slug>`.

| CRICOS | Course | Slug | Before and after | Semester 1 key | Semester 2 key |
|---|---|---|---|---|---|
| 080487J | Bachelor of Science (Honours) | bachelor-of-science-honours | 2027-02-22, 2027-07-19 | 34215 | 34216 |
| 083025D | Bachelor of Information Technology / Bachelor of Laws (Honours) | bachelor-of-information-technology-bachelor-of-laws-honours | 2027-02-22, 2027-07-19 | 34207 | 34208 |
| 084581A | Master of Teaching (Early Childhood) | master-of-teaching-early-childhood | 2027-02-22 | 34211 | — |
| 099300C | Graduate Certificate in Digital Communication | graduate-certificate-in-digital-communication | 2027-02-22, 2027-07-19 | 34221 | 34222 |
| 116309D | Bachelor of Behavioural Science (Psychology) / Bachelor of Design | bachelor-of-behavioural-science-psychology-bachelor-of-design-visual-communication | 2027-02-22, 2027-07-19 | 34231 | 34232 |
| 116754E | Master of Data Science | master-of-data-science | 2027-02-22, 2027-07-19 | 34226 | 34227 |

### University of Technology Sydney (all DUP-PRE, `not_lacking:FIELD_HELD_LEFT_TO_SWEEP`; before and after 2027-02-15, 2027-07-26)
Labels: named:Autumn Session → 2027-02-15 ("Autumn Session 2027"); named:Spring Session → 2027-07-26 ("Spring Session 2027"). Sources: `https://www.uts.edu.au/courses/<slug>`.

| CRICOS | Course | Slug | Autumn key | Spring key |
|---|---|---|---|---|
| 061284M | Graduate Certificate in Professional Accounting | graduate-certificate-in-professional-accounting | 32783 | 32784 |
| 088437K | Graduate Certificate in Project Management | graduate-certificate-in-project-management | 32775 | 32776 |
| 089509B | Master of Property Development and Planning | master-of-property-development-and-planning | 32779 | 32780 |

### University of Wollongong (`not_lacking:FIELD_HELD_LEFT_TO_SWEEP`)
Sources: `https://www.uow.edu.au/study/courses/<slug>/?students=international&year=2027`. Quotes: "<Session>, 2027 at UOW".

| Key | CRICOS | Course | Label | Date | Before and after | Class |
|---|---|---|---|---|---|---|
| 33411 | 006983G | Bachelor of Creative Arts (Honours) | session:Autumn Session | 2027-03-01 | 2027-03-01 | DUP-PRE |
| 33419 | 083844B | Master of Engineering | session:Autumn Session | 2027-03-01 | 2027-03-01, 2027-07-26 | DUP-PRE |
| 33420 | 083844B | (same) | session:Spring Session | 2027-07-26 | (same) | DUP-PRE |
| 33423 | 116820M | Bachelor of Criminology - Bachelor of Laws | session:Autumn Session | 2027-03-01 | 2027-03-01 | DUP-PRE |
| 33414 | 120570A | Master of Business Analytics - Master of Human Resource Management | session:Trimester 1 | 2027-02-08 | 2027-02-08, 2027-08-23 | DUP-PRE |
| 33415 | 120570A | (same) | session:Trimester 2 | 2027-05-17 | (same) | **FC** (own date not held; course test only) |
| 33416 | 120570A | (same) | session:Trimester 3 | 2027-08-23 | (same) | DUP-PRE |

## What happens next

- The `ready` keys are offered by the normal tick (no other route).
- S1-Build reports each outcome and receipt from live when it lands, including NO-DATE keys being held at write.
- The five FC keys (31102, 30966, 31548, 31805, 33415) are the Engine-BoundedIntakePresenceWake question in miniature. The presence check reads a key's own date only for rows of kind `dated`, so `session` rows whose own date is not held stay parked. This goes into that work item's requirements; nothing was changed for them.
