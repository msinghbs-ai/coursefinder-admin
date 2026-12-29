# Sydney, UQ and Curtin intake configuration — 29 December 2026

Scope is the 21:00 and 21:30 AEDT COORD-S1 assignments. Reader-status audit returned 28 exceptions. The all-field coverage audit returned 53 university rows.

| University | Live intake coverage at the start of this run | Change submitted for independent review | Evidence |
|---|---:|---|---|
| The University of Sydney | 308 of 639 | Rule 351 replacement draft **90** | `0272b0f1-eb92-4839-8e3e-abaf8f4d238a` |
| The University of Queensland | 306 of 386 | Mapping draft **v34** | `4f047462-7fac-4838-b127-f3373d5087bd` |
| Curtin University | 184 of 365 | Rule 1847 replacement draft **89** | `04dbe09f-f411-4b26-a293-ea0a847dd603`, signed text job `5fd20512` |

## Sydney

Draft 90 appends one `neutral` item. The anchored expression requires the four signed text lines in order and masks exactly that menu block.

```text
neutral=(?<![^\n])Change\nApply now\nEnquire\nOverview Course structure Fees & scholarships Entry requirements How to apply(?=\n|$)
```

The baseline fields job had 502 candidates across 280 courses with nonempty `proof.words`. A same-hash, fenced page-text result was available on 279 field-result items across 277 courses, representing 497 candidate rows. All 279 matched the exact menu. Local execution of the Pilot reader's actual `named` and `leftOver` functions removed all menu words on 14 signed menu excerpts. Adjacent student-visa and application-date wording remained in the output, as did partial-menu negatives. The baseline reports visa-holder words on 000703B, 0100244, 057895G, 061790D and 086400F. The nine application-word control codes are 000703B, 009061C, 0100244, 050922K, 057895G, 061790D, 068924E, 086400F and 105726M.

The signed container builds typed rules from the effective rule store. The draft received a scoped local masking check. S1-Acceptance still needs a signed proof run with draft 90 and the exact control set, including checks for venue, year and intake date. If the existing trial route cannot use the inactive rule, SIZE for S1-Build-3: supply one inactive date-role draft to the signed sample job while binding the same copy, field and configuration snapshot.

## UQ

v34 moves `Summer Semester` from the unscoped research/trimester expression into the own-CRICOS-scoped semester expression. The mapping checker returned success. The stored-copy preview on the signed build read nine results:

- 024647G and 116551E dropped 29 November and retained the February and July semesters.
- 039545A and 111199A retained the international 29 November control.
- 113389A kept 26 July alone. 0100690 kept both own-code semesters. 0100213 retained four research quarters. 001942A retained two semesters. 020137F retained February alone.

Website v3 and Zoho v3 confirm the three prior withdrawals and the retention of the valid dates. Independent qualification still needs the remaining unread v33 exceptions, 096592K (both starts) and 081756G (February), and a signed acceptance run. Keep starts out of Admit now until the corrected mapping is accepted and switched on.

## Curtin

Draft 89 preserves rule 1847 and adds only the full printed direct-entry closure for international onshore students studying in Australia on a student visa. It covers the two printed phrasings on 118500M. A read-only PostgreSQL check used the same matching semantics as `security.page_audience_outcome_v1`. It found eight matches for the current rule plus exactly one new match across 328 same-hash signed bound pages. One other bound page lacked a signed match. Preserve 118500M's withdrawal, receipt 476504.

The approved 2027 calendar decision `36217f39-8e2f-490b-9eac-2293e2299e12` and signed calendar copy `cf76e279-7801-44cb-afc1-33039ecf3283` are already recorded in active v46. The [official academic calendar](https://www.curtin.edu.au/students/essentials/academic-calendar/) distinguishes O-Week, payment and enrolment deadlines, and teaching starts. Semester 1 starts Monday 15 February and Semester 2 starts Monday 19 July 2027. Defaults are disabled. Any future draft must require a course's own 2027 international period and campus, preserve actual published course-specific dates, and omit O-Week, application dates, unsupported campuses and pathways, and direct-entry closures.

Of 328 signed bound copies with a fields result, 261 returned no intake. Of those, 135 show semester application rows and zero carry the active reader's international table anchor. Fifty-nine contain the domestic TISC cue. Examples 003868A and 0100574 show application open and close dates. The cue on 064464E and 064468A limits delivery modes and 099032G names both audiences in course notes. Those cues do not establish that the application dates or periods apply to international onshore students. The next configuration step is to establish a signed international course-specific period from the correct stored view. The calendar itself is ready.

No activation, admission or capture was performed in this run. Six spreadsheet notes updated and read back. Prior note and cell values were preserved.

## Follow-up at 29 Dec 2026, 21:49:04 AEDT

- The exact saved v34 replay `8fe3ade8-862c-46a7-8d9f-bd40d87d0c2f` read 9/9 and reproduced the first preview. Signed exception job `3ed53c7b-56ce-478f-ada6-6b97cbaefee0` finished 2/2. 096592K's copy `eae7e116` printed its code but yielded no dates. 081756G's copy `2b524f40` yielded no dates and no printed CRICOS. Keep all three dates held pending the correct international copy or an absence decision.
- Both output feeds show no intake on Curtin 118500M. At this check, both still showed 2 August for Sydney 115416J, 115417H and 117213D. That ordered withdrawal belongs to S1-UniAdmit. Valid 22 February dates also remained visible.

**Correction, 29 December 2026:** S1-Acceptance's 21:53 decision and COORD-S1's 22:10 order retain the August dates on 115416J, 115417H and 117213D. The ordered withdrawal cited above concerns different registrations. Both February and August were still present on Website and Zoho for these three when checked again.

## 30 Dec 2026, 02:42:23 AEDT · Queensland intake case correction and activation

Independent S1-Acceptance PASS on v34 and COORD-S1 02:02. The first attached case manifest `c9652779-04e3-4558-8a0c-5edcdb52c195` signed all 11, but three cases were out of scope because the selected copy was bound to another active registration.

| Entity with wrong binding | Copy there | CRICOS printed on that copy | Exact in-scope control used |
|---|---|---|---|
| 002057M | `356e84e9` | 111199A | `48bb28a4` |
| 060533G | `6f9feca6` | 116551E | `fc886575` |
| 102796K | `bc612fd7` | 039545A | `b2f41d32` |

The corrective draft v35 retained the exact v34 mapping SHA-256 (`52f92b44e568cb9e181b0ee61e1a892bba1e78a114a2e830a29a157c98a06c2e`). Both November positives and the MBA conflict control remain in the cohort on proved own-entity copies. Job `ba1a48f2-09d4-4ed5-87ba-0e454d3c30da` matched 11/11 (9 positives, 2 must-be-empty). Qualification 728 saved v36. Intakes-only activation `513` replaced v31 on confirmed build `ab625ae58695`. Both feeds agree: 111199A and 039545A retain 29 November, 116551E and 024647G retain February and July without November, and 050456J and 084715C still show only February. The bindings were reported to COORD-S1 and S1-UniAdmit separately with exact copy and CRICOS. No binding or intake value changed during the qualification or switch. The 528 re-proofs and two new July starts await the separate writer and release checks.
