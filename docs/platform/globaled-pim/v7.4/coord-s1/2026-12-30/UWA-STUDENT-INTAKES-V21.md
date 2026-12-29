# UWA student-page intake fallback, draft v21

30 Dec 2026, 04:36:29 AEDT. COORD-S1 04:00. The v20 handbook path remains active. The proposed fallback matches the course's `Intake` or `Starting dates` label and requires an explicit own-course year. It uses only Semester 1 and Semester 2 from the existing 2027 UWA calendar, recorded at evidence `7f158408`. It carries no automatic calendar defaults.

## Current source scope

All 69 signed student pages from the 41 earlier rebinds and the 28-course follow-up were checked. Four contain the literal year 2027. The occurrences concern trimester dates, an availability exclusion, course-wide Social Work availability, and a domestic application deadline, respectively. Do not assign 2027 to yearless intake wording or to a separate domestic deadline. A page saying “Throughout the year” cannot match either of the named semester or month patterns.

The read-only trial `2b6ad5cc-ab6e-4668-a0c7-52b67a9ab33d` finished 16/16 on `ab625ae58695` with matching evidence hashes. There was one date candidate, 114339C: 22 February 2027, Semester 1. The course itself prints “INTAKE February” and separately states the full course will be available from 2027. The candidate awaits S1-Acceptance's review of that exact course-wide year phrase. The validator holds the older signed copy `8b551ea2` as `OFFICIAL_COURSE_BINDING_MISSING`. The current bound student copy is `cacb33c5`, on the same address, but the active catalogue official link still points to Handbook BH017. No link, binding, date or active rule was changed.

| Course | Evidence | Signed intake wording | 2027 date candidate |
|---|---|---|---|
| 058921B | `17fef8a4` | Starting dates Semester 1, Semester 2 | None |
| 052111G | `2950a844` | Starting dates Semester 1, Semester 2 | None |
| 046894K | `3a9035eb` | Starting dates Trimester 1, 2, 3 | None |
| 089501K | `3bd043fe` | Starting dates Semester 1, Semester 2 | None |
| 102863D | `56f417ad` | Intake February and July | None |
| 064876G | `5eb69bb8` | Starting dates Semester 1 | None |
| 108371J | `7d7f6fd6` | Starting dates Semester 1 | None |
| 068916E | `8a9e24a6` | Intake February only | None |
| 114339C | `8b551ea2` | INTAKE February | 2027-02-22 |
| 102867M | `9e88385c` | Intake February and July | None |
| 119495F | `bb71b074` | Intake February | None |
| 089507D | `c614f18b` | Starting dates Semester 1, Semester 2 | None |
| 102864C | `d2153913` | Intake February and July | None |
| 102866A | `dccc8764` | Intake February and July | None |

A first trial with an unbounded lookbehind stalled at seven reads and was stopped through the reader stop route. The saved draft used the completed bounded-pattern trial. Rule draft 112 is outside this path.

Independent review is requested on the quoted first ten pages and controls before any attempt to activate. The 21 handbook rank-dependent rebinds and the two entry-clause-dependent records retain their existing holds under the COORD and S1-UniAdmit orders.

## Current bound copy retest

- 30 Dec 2026, 04:40:39 AEDT · UWA intakes · Saved v21 job 1ac605b8 read the current bound copy cacb33c5 (1/1) and reproduced the same 22 February 2027 candidate for 114339C. D74 still returns OFFICIAL_COURSE_BINDING_MISSING. Review the official source link and proof route before activation. Exact job `1ac605b8-54b3-4828-9c51-c7bb3fd4ed98`. Exact copy `cacb33c5-e1e3-4fdf-9781-175f414beb95`, build `ab625ae58695`, SHA-256 `d2accdd2e77f00235626508225fecb125173750fd9b16af2aa7666bc9e2ef284`. This reproduces the hold on the live binding itself.

## 30 Dec 2026, 04:59:02 AEDT · Keep v21 inactive: 114339C's year describes the curriculum rollout

In the exact [student page](https://www.uwa.edu.au/study/courses/bachelor-of-social-work-honours) (stored snapshot `8b551ea2`, signed page text `674d8e59`), the 2027 phrase is under **Important information for transfer students**. It follows Level 3 units commencing in 2026 and Level 4 units commencing from 2027. The calendar month under Intake is separately stated as February and carries no year. The [2027 Handbook BH017](https://handbooks.uwa.edu.au/coursedetails?code=BH017) directs students to the student page for intake periods and supplies no February or Semester 1 date. The saved v21's “Full Course Availability” year anchor is unsuitable. Excluding it leaves zero adequately proved candidates in the checked v21 cohort. Keep the existing undated February in both consumers. Continue only with a year explicitly scoped to the intake.

Receipt `480741` changed the stored bound copy to the exact student page `cacb33c5`. The shared identity check returns own CRICOS, but the active public official link remains Handbook BH017 and the prior student-page link is inactive. Leave the link decision separate from the intake-year hold.

## 30 Dec 2026, 05:02:12 AEDT · Two signed page-text gaps resolved

`b4538a43-916e-44f9-8603-8075d726accf` completed both bound copies on `ab625ae58695`, correct own CRICOS and matching SHA-256. 114377H (`302f521f`) and 116869E (`77a84d8f`) each print February and July under Intake without a year. Both feeds retain February and July as undated. This supplies evidence for separate rank-copy review without activating a start rule. The signed reading adds no evidence for a 2027 intake year.
