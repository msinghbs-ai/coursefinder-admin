# Portal presentation: 16 open IDs, UI-7 rows 22 and 23, and three held IDs

Build-UI, 15 Dec 2026. Offline review of Pilot main `c0267ba15`. For S1-Build, or the builder COORD-S1 names. No Pilot change is made or authorised here.

**How it was tested.** The Portal's own source ran locally in a browser, with synthetic data in place of every server reply. Each case states what should happen, so a failure is a reproduced defect. Each correction was then proved in a disposable copy.

| | Pilot main | Corrected copy |
|---|---|---|
| 17 new cases ([spec](portal-presentation.spec.mjs), [result](portal-presentation.result.csv)) | 2 pass, 15 fail | 16 pass, 1 fail (U13, not built: approval needed) |
| Existing Portal suite (desktop, not deployed) | 257 of 257 | 257 of 257 |

**Not tested:** the live Portal, real iOS and Android devices, and Safari's engine.

## A. Verdict for each ID

| ID (row) | Verdict | Group | Next owner |
|---|---|---|---|
| FB-4A.3-01 (11) | Defect reproduced, plus a worse one beside it | P1 | Builder |
| FB-4A.11-01 (21) | Part done. Cards explain the match; List view does not | P3 | Builder |
| FB-4A.6-01 (14) | Part done. English, entry and other fee lines show a checked date; the main fee, intakes and scholarships do not | P4 | Builder; server read for intakes and scholarships |
| FB-4A.9-01 (19) | Part done. All six screens fit 412 px and campus lists open. The two-course comparison needs sideways scrolling | P5 | Builder; then a real-device check |
| FB-8A.01 (170) | **Already corrected in source.** The picker reads "Use the branch default (Melbourne)" (s1855, released 8 Dec 18:35). The register's last check was at 16:55, before that release | none | **S1-Feedback-Closure: re-test now** |
| FB-8A.03 (172) | **Not a presentation fault.** The stored Nepal row is for pre-degree entry; the degree row was never captured | none | **COORD-S1: re-route to S2-AER** |
| FB-4B.3-04, FB-4B.3-09, FB-5.3-04, FB-5.3-17, FB-5.3-20, FB-5.3-24, FB-5.3-47, FB-5.3-52 (29, 34, 48, 61, 64, 68, 91, 96) | Defect confirmed: the Portal reads never send the academic result, and the card has no place for it | P6 | S2-Scholarship first, then builder |
| FB-4A.6-02 (15) | Missing control. The server side and the Admin form exist; the Portal has no entry point | P7 | Platform Admin approval |
| FB-4A.10-01 (20) | Missing workflow. One defect found beside it: the printed proposal has no course code | P8 | Platform Admin approval; code line can go with P2 |

**Totals for the 16:** 1 ready for re-test, 1 re-routed, 12 with a correction specified, 2 waiting on approval. **Zero closures are claimed.**

## B. Corrections

### P1. Filters (row 11) · cases U1, U2, U3 · highest priority

**Defect 1.** Provider type, route and state reset when the counsellor leaves the screen. They are held in the screen itself, which is removed on navigation (`screens/Providers.jsx` 59 to 61). Scholarships and Entry Requirements do the same.

**Defect 2, not in the register: an empty search with no visible reason.** Choose Victoria, then switch to New Zealand. The State control reads "Any state", but the request still sends `AU-VIC`, so the screen says no providers match. The check at line 66 corrects only what the control displays, not what line 63 sends. "Eligible intake" on Scholarships has the same fault (lines 49 and 52).

**Correction.**
1. Hold these filters in the existing `PortalProvider` (`lib/portal.jsx`), which stays in place across screens.
2. When a loaded list no longer offers the chosen value, clear the value itself.

No server change. Do not save filters to the server or the browser.

**Keep:** Study in, student market and view choice as they are.

### P2. Fee year beside the fee · cases U6, U7, U8

| Where | Now | Correction |
|---|---|---|
| Entry Requirements, List view (`EntryRequirements.jsx` 145) | "A$40,000" | Add `feeYearText`, as the Courses list does |
| Course Comparison, List view (`Saved.jsx` 119) | "A$40,000" | Same |
| "Lowest per year" (`courseDetailFormat.js` 27 to 31) | Awarded to a 2026 fee over a 2027 fee | Award only when every compared fee has the same year, beside the existing currency rule |
| Printed proposal (`proposals.js` 198) | A fee with no year prints with no warning | Print "year not stated", as every other screen does |

The search card's own year fault is separate: see [`FEE-YEAR-CARD-SPEC.md`](FEE-YEAR-CARD-SPEC.md).

### P3. Match explanation in List view (row 21) · case U14

Cards list the filters a course meets. List view drops them. Add the existing "Matches" list to the row's lead (`Courses.jsx`, `Results`).

**Uncertain requirements:** the chosen country's entry badge already says "check with provider". The database also labels the group "Over budget or fee not recorded". No further change is proposed.

### P4. Last checked and source (row 14) · case U12

- **Main fee:** the read already sends a source and a checked date with the matching fee line. Show them under the main fee. Screen change only (`CourseDetails.jsx` 82).
- **Intakes:** the read sends neither, and `catalogue.course_intakes` has **no checked-date column**. It has `evidence_id`, so `portal.course_detail_v1` can send the stored page's capture date and address (`pipeline.evidence_artifacts.captured_at`, `source_url`). Label it "Page captured", not "Checked". An intake with no evidence shows no date. No new column.
- **Scholarships:** the link is shown; no date is sent. Use the same evidence capture date through `scholarship.scholarships.evidence_id`. `updated_at` changes for other reasons and is not proof of a check.
- A missing date reads "Not recorded". Never use today's date.

### P5. Comparison on a phone (row 19) · cases U16, U17

The table has a fixed minimum width of 560 px inside a 384 px space, so the second course is off screen. At 640 px and below, size it by the number of courses: a 5.6rem label column and 8.6rem for each course. Two courses then fit exactly (384 of 384). Three or four still scroll, as now.

### P6. Scholarship eligibility (eight rows) · cases U4, U5

**First failed transition:** `scholarship.criteria` → `portal_scholarships_v1` and `portal_course_scholarships_v1`. Neither read selects criteria. The website read already does (`api.website_v2_scholarship_item`: `academic_minimum`, `eligibility_summary`), and so does the Admin record.

**Do not ship this on its own.** The reader stores the first GPA, WAM or ATAR on the page as `academic_minimum`. Run against synthetic sentences, the platform's own pattern gives:

| Sentence | Stored as a minimum |
|---|---|
| "must have a GPA of at least 5.0 … to be considered" | 5.0 (correct) |
| "To **keep** the scholarship, students must maintain a weighted average mark of 65" | 65 (**wrong meaning**) |
| "A WAM of 80 earns a 30% discount **in second year**" | 80 (**wrong meaning**) |

`CURRENT-STATE.md` already records this for Victoria University: its 50, 70 and 80 marks are for continuing the award, not winning it. Showing them as entry minimums would misadvise students.

**Order:**
1. **S2-Scholarship** checks the stored quote for the awards behind the eight rows: to win it, or to keep it.
2. Both Portal reads send the quote (`human_text`) for active criteria. Reuse the website's expression; leave the website unchanged.
3. The card and Course details show one line in the university's own words. No quote held: "Not recorded".
4. Never show the number without its sentence, and never label it "minimum to apply" unless the quote says so.

### P7. Report a data issue from the course (row 15) · case U13

Exists already: `counsellor_feedback_submit_v1`, `counsellor_feedback_list_v1` and the Admin form (`src/ui-v1/FeedbackReport.jsx`). The Portal has no button.

**Minimal scope if approved:** one button in Course details, opening the same form, plus "My reports". Counsellors only, as the server now requires. The wider design (Viewer reports, screenshots, routing) stays held.

### P8. Send a shortlist to a counsellor (row 20)

Saved courses and proposals belong to one person; there is no hand-over step. It needs a named workflow decision (who sends, who receives, what is shared). **Do not build from this row.**

**Beside it:** the student's printed proposal shows campus and intake but **no course code**. If approved, add the existing register code (CRICOS, NZQA, MTCU) to the sheet. Confirm the stored proposal holds it first.

### P9. Wrong or missing results after a slow or failed reply · cases U9, U10, U11 · not in the register

| Fault | What the counsellor sees | Correction |
|---|---|---|
| "Show more" is slow and the search changes | **A course from the old search appears in the new results** | Ignore a reply whose search is no longer on screen (`Courses.jsx` 222, `portal.jsx` 99, `EntryRequirements.jsx` 111) |
| The second page fails | Every provider already shown disappears | Keep the list; show the error beside "Show more" |
| Portal settings fail to load | Destinations vanish and the older search runs, with no message | Show one notice. The error is already held (`portal.jsx` 30) but never displayed |

Entry Requirements also hides a failed study-level list (line 88, empty `catch`).

## C. UI-7, reviewed separately

| Row | Request | Finding | Recommendation |
|---|---|---|---|
| **22** FB-4A.12-01 | Partner analytics: searches, zero results, shortlists, hand-overs | Not approved. Personal activity is stored for each person's own history and can be cleared by them; it was not designed for reporting. Hand-overs do not exist (row 20) | **Defer past 20 Dec.** If wanted, Programme Control first decides purpose, minimum group size and retention. No build now |
| **23** FB-4A.13-01 | Acceptance of the student phone journey and the counsellor desktop journey before external launch | An acceptance gate, not a feature. Four deployed Portal specs cover parts of the counsellor journey. **A student journey cannot be run: no student role exists** | Split it. **23a counsellor:** S3-Release-QA after P1, P2 and the fee-year release. **23b student:** blocked until a student account is approved |

## D. Held IDs (not in the 16; decisions stay with COORD-S1)

| ID | Note |
|---|---|
| FB-3.4-01 (6), FB-3.6-01 (8) | The screen is correct: it says "Status not recorded" because no representation rows are held. This is data plus decision D-FB-2. No screen change |
| FB-7.C10-02 (166) | The Masters filter is correct. The question is whether the course takes new students (D-FB-3). No screen change |

## E. Regression cases for the builder

1. All 257 existing Portal cases, plus `@responsive` at 412 px.
2. The 17 new cases, with `// Guards:` lines naming these IDs.
3. Healthy controls: one-currency, one-year "Lowest per year" still appears; a valid state filter still filters; a normal "Show more" still adds the next page.
4. Update on-screen help and `docs/UI-MAP.md` only if a control is added (P7).

**Suggested release:** one Portal change holding P1, P2, P3, P5, P9 and the fee part of P4. These touch screens only. P6 and the rest of P4 need server reads and follow separately.
