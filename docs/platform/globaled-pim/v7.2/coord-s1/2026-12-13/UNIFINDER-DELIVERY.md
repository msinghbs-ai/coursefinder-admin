# UniFinder handover for JCU, Federation and Victoria University

**PC-OD3-20261213-05 · 13 December 2026, AEDT · RM0**  
Independent read-only checks on the approved project, 19:57–20:04. [Run the six SELECTs separately](UNIFINDER-STORED-EVIDENCE.sql). No production change, claim, fee, paid capture, new approval or feedback closure is implied.

## Ownership and priority

COORD-S1 confirms a single authorised UniFinder owner per provider and field in [the current mandate](../MANDATE.md). The Sydney assignment was unconfirmed at this review. A start requires an actual acknowledgement. Check the latest claim before touching a version. If Sydney is unavailable, COORD-S1 reassigns only unclaimed work and records the owner or a real capacity gap. Keep the three disputed Charles Sturt cases with human review.

[S1-Build has acknowledged the shared admission correction](https://github.com/msinghbs-ai/coursefinder-admin/blob/24d501fe8e00e2950a75f992b7e0af2c30f75be7/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md). Its coverage UI work is paused. No further engine approval is requested in this instruction. No provider code in Pilot. Calendar reader capability and qualification are separate from receipt settlement.

## 1. Federation University Australia · 085622M

**FB-12A.C22-01 / EX-GD-032 · Graduate Diploma of Mining.** [Bound source](https://www.federation.edu.au/courses/deq4-graduate-diploma-of-mining) · provider `9cc8ef21-52ec-4c18-849a-598ba1072459` · active mapping v25 at check time. The current matching text has the international eligibility sentence and an adjacent domestic alternative. No active academic entry row. The configured double-heading opener does not match this stored layout. This is a test against the stored pattern, not a claim that every entry path uses that setting.

- Reconfirm the official binding and provider course code EQ4. The stored text lacks the CRICOS code, so the existing identity check matters. Use the explicit international label and its bachelor degree requirements as the positive fixture. End before the domestic paragraph. Exclude the industry-experience alternative, generic domestic entry routes, fees and English scores. Require the official edition and coverage checks.
- Verify which selector the [existing course entry path](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9060c137e501181e0e453be52c3e4a86b4102fbf/supabase/functions/coverage-sweep/course-entry.ts#L329-L350) actually consumes. Qualify positive and negative cases with existing tools. Preserve every unrelated mapping block. No configuration change if it is not consumed. Record the actual stage and readback.

## 2. Victoria University · 0101340

**FB-12A.C38-01 / EX-GD-048 · Graduate Diploma in Early Childhood Education.** Provider `bac82321-ded7-4e10-a71d-b18f3ae4d1c7` · active mapping v26. Investigate identity first. No active academic entry row.

| Source | Read-only result | Action |
|---|---|---|
| [Current Sydney binding](https://www.vu.edu.au/vu-sydney/courses-at-vu-sydney/postgraduate-courses-vu-sydney/graduate-diploma-in-early-childhood-education) | Prints 113431D and lacks 0101340. The same URL is bound to 113431D under Victoria University (Sydney and Brisbane). | Negative fixture for 0101340. Do not use this page for a new 0101340 entry. |
| [International EGEC page](https://www.vu.edu.au/courses/graduate-diploma-in-early-childhood-education-egec/international) | Both course codes are printed. The entry opener matches and the page lists more than one campus. | Independently prove the registered provider, course and applicable campus before using the binding route. A shared title or a two-code page alone is insufficient. Hold unresolved identity. |

Three current English rows for 0101340 use the Sydney URL with an earlier evidence ID. Audit the original artifact, issuer, campus and consumer outputs separately. This does not establish wrong scores. No withdrawal or replacement on URL alone. Keep the valid 113431D record isolated.

## 3. James Cook University · 2027 international intakes

Provider `fe6af182-f5ca-4a3c-bfb4-b0773ff1b113`. Reconcile the source and reading before requesting more captures. The [official index](https://www.jcu.edu.au/students/academic-calendars/academic-calendars-2027/2027-calendars-and-important-dates) separates calendars and campuses. The active v19 calendar block covers Townsville and Cairns. Its capture note is stale and its filenames differ from the retained URLs. The current source selector returned the Brisbane dates page. All three held decisions referenced the older JCU Now source. None of the three retained 2027 sources matched a registered read or parsed calendar fact at its exact URL, evidence and hash. Approved 2027 proposal starts were zero.

| Stored source | Printed teaching begins in 2027 | Month heading → start line in stored text, one-based |
|---|---|---|
| [Trimesters, pages 1–3](https://www.jcu.edu.au/__data/assets/pdf_file/0006/2344803/Trimesters-2027-Academic-Calendars.pdf) | 15 February, 31 May, 13 September | 48 → 51, 158 → 166, 308 → 311 |
| [Semester 1](https://www.jcu.edu.au/__data/assets/pdf_file/0003/2344800/Semester-1-2027-Academic-Calendars.pdf) | 22 February | 9 → 16 |
| [Semester 2](https://www.jcu.edu.au/__data/assets/pdf_file/0004/2344801/Semester-2-2027-Academic-Calendars.pdf) | 26 July | 67 → 74 |

These are calendar references only. Do not infer a course intake from a calendar, a fee year, a standalone February, a deadline or an orientation date. Avoid online, research, Brisbane and Singapore scope leakage. The Semester 1 capture has HTML MIME despite its PDF URL. Inspect its stored text before reuse.

**What failed.** All three have complete, hash-matched, fenced page text and successful 2027 calendar jobs. [Reader calendar-v1.2.0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9060c137e501181e0e453be52c3e4a86b4102fbf/supabase/functions/coverage-sweep/ondemand-calendar.ts#L16-L53) processes lines separately. Each returned zero rows. The real qualification input returned `NO_PRINTED_TEACHING_START`. Testing each day-only event line separately returned `AMBIGUOUS_OR_ABSENT_PRINTED_DATE` five times. The month and year appear in a separate heading. There are two failures to address, source selection and reading the printed layout. Another identical read has no demonstrated benefit.

**Smallest action.** Resolve the official source association via an authorised existing route. Check for an existing governed reader that preserves both the printed heading and start line on the same page and within the same section. Prioritise the three-start trimester document. The minimum is two starts, so treat each single-start semester document separately and retain any qualification hold. Never splice quotes, fabricate a continuous date, lower the threshold or combine campuses. If configuration cannot express this layout, return one minimal shared capability example with negative tests to COORD-S1 for consolidation. No new Pilot branch or change to the live admission correction. Require a real calendar decision and a fresh course-specific proof before write or replay.

### Measured worklist at 20:03 AEDT

| Current scope | Courses | Next check |
|---|---:|---|
| All active international JCU courses | 128 | All lacked a dated 2027 intake |
| Missing only an intake | 69 | 43 calendar holds and 26 without an intake disposition |
| Calendar holds | 43 | 42 trimester and one semester. Four match the current bound evidence and hash, 39 require current evidence comparison. |
| Remaining 59 courses | 59 | Also missing another required field. Keep separate from one-gap gains. |

Of the 43 holds, **41 current pages returned 150 candidate readings**. All 150 cited tuition wording for the year. Four matching evidence cases are 086005F, 098159M, 102256E and 107244B. The other 39 have different evidence hashes. Of these, 37 have fresh candidate readings and 0101385 and 0102134 currently return none. Together with the 26 one-gap courses without a disposition, that gives 28 one-gap pages to examine for missing readings. These groups overlap the categories in the table. The [worklist query](UNIFINDER-STORED-EVIDENCE.sql) computes them from the current binding. No forecast of 43 admissions.

## Return evidence

Report under PC-OD3-20261213-05 via COORD-S1 in its [GitHub outbox](../../../v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). Keep claims separate from completed work. Return provider, field, verified identity, before and after version, effective reader build and settings digest, positive and negative outcomes, first failure, avoided work, reason for every hold, exact receipts and canonical changes. Check Website v3 and Zoho v3 separately, distinguish database from HTTP and UI. For the two entry cases include India and Nepal Website results and the Zoho route as supported. Keep the cases open pending independent acceptance. RM0 `ENG-PC-20261213-UNIFINDER-EVIDENCE-RM0` covers this shared review once.
