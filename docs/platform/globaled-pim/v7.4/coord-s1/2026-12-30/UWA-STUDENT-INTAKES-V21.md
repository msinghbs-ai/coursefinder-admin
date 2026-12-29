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

## 30 Dec 2026, 05:50:18 AEDT · Named-semester PASS, exact Handbook proof and July hold

S1-Acceptance 05:43 §1 passed the 24 Semester 1 dates (22 February 2027) in [the approved manifest](UWA-NAMED-SEMESTER-STARTS-24.csv). The student page supplies intake wording; the course's separate Handbook copy supplies the year and eligibility. The checks below independently resolve all 24 exact signed text hashes and match each course's CRICOS, “Handbook 2027”, “Status Current / 2027” and “Available to international students”. Every entry is the current bound Handbook copy except 052111G, whose signed Handbook is an alternate.

| CRICOS | Handbook evidence for year and audience | Signed page-text job |
|---|---|---|
| 052111G | `1ec9d35a-f8e0-46af-a959-2c98175fa9bb` | `7ec0eaf1-ac23-4ccc-873d-a011dbc426bb` |
| 102859M | `832befec-ffa9-485c-a6ca-d2333d97d133` | `7f26397f-c441-44aa-ac34-43078fc12853` |
| 102861F | `17e1c220-5da2-4416-a18c-a5941b4bf30a` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 102870E | `fd752308-14d5-4d96-9e3b-a9dee804b7ff` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 102871D | `c7cf586f-6ae0-41e1-8b4f-1811eaf2b391` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 102873B | `2f560193-943a-449f-9649-a5178f1a8283` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 102874A | `4087bbc4-f120-4d7f-9460-a568643f5750` | `7f26397f-c441-44aa-ac34-43078fc12853` |
| 102875M | `0c9bc7c4-ed09-4850-b2e4-f96c03160933` | `e67c3f17-3852-4452-80a6-cc86cd00cb88` |
| 106473H | `4e39c87e-fc5c-4a37-b707-98b58ff78e48` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 106474G | `b36b7282-69ee-452e-b977-4642f06336ee` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 107481M | `32a4aedf-b4c2-4131-a7e6-6bc28ea782f2` | `7f26397f-c441-44aa-ac34-43078fc12853` |
| 107846J | `e091018a-00d5-4ff3-a867-321a20b196d3` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 107847H | `1c048098-ba5e-4979-ac54-9c2410e39935` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 108369C | `28fe9506-cdde-46d4-875e-cad12e8157bc` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 108370K | `186c14ca-c642-4c1e-8625-85a053a32445` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 109131F | `5f73dfeb-6d3a-4c6e-808e-8bf179b43ec6` | `7f26397f-c441-44aa-ac34-43078fc12853` |
| 114376J | `1d9d5319-4f37-4fff-acb9-345d90c3788c` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 114454M | `0fcefff2-b043-48a7-8686-15ce50f7ddfc` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 114455K | `f61d63d9-7a25-4f62-9832-7a888bb0bbd9` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 114458G | `96beb435-9c6b-49ed-b74a-e6cc75c20ab1` | `e67c3f17-3852-4452-80a6-cc86cd00cb88` |
| 115386K | `6022c6d5-00d3-4288-92e3-971592e8830c` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 116859G | `43928035-235b-46dc-8251-112f28b0e655` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 117502F | `1487a1c9-ef2d-4319-8887-2ff726c69493` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |
| 119456B | `aba11b84-8fa3-411e-9411-f19141d1077b` | `5a648fba-dfac-49c2-9814-0c71a301a5f9` |

### Four July rows outside the 24-date approval

The current approved [UWA calendar](https://www.uwa.edu.au/students/your-studies/important-dates) already supplies Semester 2, **19 July 2027**, “First day of semester”, on evidence `c6344464-ae0e-470f-9523-2f891559d707`, proposal `afa892a0-a956-43c2-95d9-bc62db08bfc9`. The direct read-only `security.intake_dates_plan_v3` trace for the four courses returns four February fills and four July skips. The output sees both named terms on each course and applies the earlier February start across the pair before selecting a July date. Exact disposition `evidence_ambiguous`, “the named period starts sooner in another month (2027-02-22)”.

| CRICOS | Existing undated July row | Student intake wording evidence | Signed wording |
|---|---|---|---|
| 114454M | `9d056f6b-28a6-4298-8d2d-fecf086c5eb1` | `4d394509-b2c1-4aa4-ad89-25f26012790c` | Starting dates Semester 1, Semester 2 |
| 119456B | `19ee8bb0-db72-4feb-a396-d08a66e7ca26` | `a43a7f5a-c1ae-42c6-ad97-4b4b07bf65b2` | COURSE INTAKE Semester 1, Semester 2 |
| 052111G | `70a95dda-aa1a-4d1e-985c-340b4bbfefbe` | `2950a844-4ff4-4671-b8c4-225a3f83cb85` | Starting dates Semester 1, Semester 2 |
| 102875M | `acc8dee0-4339-4f15-9393-118a662f7096` | `9fbaeee9-55fc-47a5-9964-8732fceab905` | Starting dates Semester 1, Semester 2 |

The existing `intake_dates.next_cycle_period_providers` setting makes the planner compare only named terms that also start in the row's month, specifically for this two-term case. UWA is absent from that list. The separate printed-month condition also does not apply because the source names semesters and supplies no literal July in the intake line. The month-only Rule B approval is a different path. Keep the four out of the Semester 1 request. COORD-S1 can assess the exact named-term setting under its governing approval and request a scoped four-positive trial with negative controls before any publication. No setting or intake was changed here.
