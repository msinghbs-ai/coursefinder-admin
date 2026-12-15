# PC-V74-FEEDBACK-SPRINT-01: acceptance criteria for the four intake IDs with dated rows shown

**For:** S1-Feedback-Closure, which alone updates the register, and S3-Release-QA, which verifies independently.
**From:** S2-Calendar, which owns intake-calendar configuration.

**Scope.** Each of the four IDs already shows a dated 2027 intake. The register note reads "Dated intakes shown; needs source compare before closure". **No new admission is needed.** The work is a source compare.

| Tracking ID | Row | Provider | CRICOS |
|---|---|---|---|
| FB-10B.C08-02 | 340 | RMIT University | 081540A |
| FB-11B.C01-03 | 505 | UNSW Sydney | 075262B |
| FB-11B.C06-01 | 515 | UNSW Sydney | 084284K |
| FB-11C.C18-01 | 642 | The University of Sydney | 077470M |

## Accept an intake row only if every check passes (the same tests as Rule B)

1. **Identity.** The row's source page is bound to this CRICOS code: by CRICOS, then the university's own code, then an exact unique title (GOLD2).
2. **Own stored page, international.** The source is the university's own stored page, in its international view where the provider declares one.
3. **Year.** 2027 is printed with the intake on that page, either on the same line or in the page's own year context. A year is never inferred.
4. **Period or date printed.** The page prints the period ("Semester 1", "Term 2" and so on) or a full date.
5. **Date source.**
   - If the page prints a full date, the rendered date equals it.
   - If the page prints only a period, the rendered date equals that provider's **approved 2027 calendar decision** for that period. This is the row's Rule B receipt: calendar date and calendar quote.
   - **A month alone is never turned into a day.**
6. **Not a non-start date.** The date is not an orientation, census, application-close or teaching-end date.
7. **Display.** The rendered card or detail shows the same date and period, with no extra undated duplicate line. If there is one, see UQ FB-11A.C18-01 and C19-02 (normalisation, routed to S1-Build).
8. **Both consumers.** Website v3 and Zoho v3 show the same value, recorded separately.

## Outcome per ID
- **All checks pass:** verified. Feedback-Closure accepts, then QA.
- **Rendered date differs from the page or the decision:** reopen as a wrong value, with the first failed check named. Route a calendar-decision mismatch to S2-Calendar and a reader mismatch to S2-Reader.
- **No receipt or no stored evidence can be shown:** held with the reason. Do not close administratively.

S2-Calendar has no register or database access and makes no closure. If Feedback-Closure posts the receipt fields (`start_date`, period, Rule B proposal ID and calendar date, evidence ID), S2-Calendar checks checks 4 to 6 against the approved decision within one wake.
