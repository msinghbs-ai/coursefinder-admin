# Mockup v3: annotated screenshot legend

Captured 30 Nov 2026 with headless Chrome from the v3 boards. All data is sample data; provider names are fictional.
Desktop boards: 1440 × 900 window, full-page capture. Phone boards: 412 × 915 window at device pixel ratio 2, full-page capture. PDF pages: A4 at 96 dpi (1123 × 794 landscape, 794 × 1123 portrait).
Updated 30 Nov 2026 20:17 AEDT (V3-06 and V3-10 to V3-16 revised, V3-17 added). Measured widths, device pixel ratio and horizontal overflow (none) are in `MEASUREMENTS.json`. Blue numbered boxes mark the points below.

## V3-01 Courses, desktop: Prompt F with a typo (`V3-01-CoursesExact.png`)

1. The reporter's words, kept as typed ("Sydne", "40k").
2. "Must match" chips: every recognised hard constraint, each removable. The corrected city reads "Sydney (you typed "Sydne")" with Undo.
3. Compact profile strip (no profile): replaces the permanent side bar; "+ Add student profile" opens the drawer (V3-3c).
4. One count sentence naming every constraint applied.
5. Sort: Best match, Study level then fee, Fee low to high, Fee high to low, Next intake (default per D-PUX-2).
6. Report on the whole result set ("Results don't look right?").
7. Exact match card with green "Meets" lines, one per constraint, checked against the values shown.
8. Intakes in date order with year.
9. Report on a single result.
10. Not exact matches: a separate section, collapsed by default (shown open here), grouped by what each course misses.
11. Red "Does not meet" line naming the unmet constraint and the actual values.
12. Active branch (switchable when the counsellor belongs to several).
13. Local time in the branch timezone with its label (Feedback 8A.01).

## V3-02 Courses, desktop: Prompt E, no exact match (`V3-02-CoursesNoExact.png`)

1. Four hard constraints, including the programme.
2. Plain statement: "No Master of Data Science courses in Hobart under A$60,000 a year."
3. Removal choices, each with the number of courses it would show; nothing changes until chosen.
4. Alternatives grouped: same programme outside Hobart; related programmes in Hobart.
5. "Not in Hobart (Launceston, TAS: same state)".
6. "Related programme (not Master of Data Science)": meaning similarity never makes an exact match.

## V3-03 Courses, desktop, personalised: Prompt D (`V3-03-CoursesPersonalised.png`)

1. Fee year (2027) and length (1.5 years = 18 months) are constraints, not topic words.
2. Compact student profile strip with Edit and Remove.
3. The one exact match, with its 2027 fee labelled and an "Appears to meet the published academic minimum" line.
4. Alternatives grouped by what they miss.
5. "Length 2 years (you asked for 1.5 years)".
6. "No 2027 fee published (2026 fee A$36,000)": a course without the requested fee year is never exact.

## V3-03b Courses, desktop: unclear place (`V3-03b-CoursesUnresolved.png`)

1. "Kensingtn" is close to two places: the chip asks which one (or ignore the word).
2. Nothing is listed as a match until the counsellor chooses; the search never guesses.

## V3-03c Student profile drawer, desktop (`V3-03c-ProfileDrawer.png`)

1. Drawer, opened from the strip; every field optional; Remove keeps the search and proposal.
2. Country quick-select: branch country first (Nepal for Kathmandu), then the configured priority countries, then Show all (Feedback 8A.02).

## V3-04 Courses at 412 px: Prompt F (`V3-04-CoursesMobile.png`)

1. Active branch, short form.
2. Local time with UTC offset.
3. Constraint chips in one scrolling row.
4. Profile strip as one row.
5. Count sentence.
6. Alternatives collapsed.
7. Report on the result set.

## V3-05 Student profile sheet at 412 px (`V3-05-ProfileSheetMobile.png`)

1. Bottom sheet, not a side bar.
2. Branch-ordered country quick-select.
3. Remove profile keeps the search and proposal.

## V3-06 Course details drawer (`V3-06-CourseDetails.png`)

1. "Report a problem with this value" beside each value (fee shown).
2. Intakes in date order with year; application deadlines as published.
3. Time label: times in the branch timezone; dates without a time are not shifted.
4. Student-country quick-select chips (resolved list), then Show all; in the full list priority countries also keep their A to Z place (Feedback 8A.02: Nepal was missing between Nauru and Netherlands).
5. Rows for the chosen country first; other countries' qualification rows (for example Australian Year 12 / ATAR) set apart under "Other qualifications (not for Nepal)" (Feedback 8A.06).
6. English: "Component bands not recorded" where only an overall score is held (Feedback 8A.05).

## V3-07 Report an issue, desktop (`V3-07-ReportIssue.png`)

1. Structured kind: data, search result, screen or layout, proposal or PDF.
2. Context sent automatically (search, constraints, course, position, screen size, Portal version).
3. Screenshot by paste or file (asked for screen problems).
4. Privacy line: no student personal details.

## V3-08 Report a screen problem at 412 px (`V3-08-ReportIssueMobile.png`)

1. Kind chosen: screen or layout problem.
2. Screenshot attached, with name, size and Remove.
3. Device context captured (412 × 915 at 2x, browser).

## V3-09 My reports (`V3-09-MyReports.png`)

1. Tabs: Active, Needs your input, Resolved, History, with counts; unread dots; stages per report (R1 stages); Reply and Acknowledge actions.
2. Times in the branch timezone.

## V3-10 and V3-11 Edit proposal, General and Personalised (`V3-10-EditProposalGeneral.png`, `V3-11-EditProposalPersonalised.png`)

1. Proposal type: General (no student needed) or Personalised; switchable at any stage.
2. Profile strip (none, or attached with Edit and Remove).
3. Active branch sets the proposal's branding.
4. An alternative added to the proposal keeps its "Does not meet" line (budget wording differs by mode).
5. Report on a proposal course.
6. Header and footer preview for the branch, with the branding version saved on the proposal version; branch selector; contact block per S1-Portal-Admin-Config D9 (no mobile number).
7. Both PDF templates kept (landscape side by side, portrait detailed list).

## V3-12 Edit proposal at 412 px (`V3-12-EditProposalMobile.png`)

1. General and Personalised switch.
2. Unmet line kept on an alternative.
3. Branch header and footer preview with branding version.

## V3-13 and V3-14 Template A, A4 landscape, page 1, General and Personalised (`V3-13-PdfA-General.png`, `V3-14-PdfA-Personalised.png`)

1. Study Square logo with the branch office line (address, phone, email from the branch).
2. "Prepared" in the branch's local time; General or student identity line.
3. Body: General note or "Assessed against this profile" strip; comparison grid.
4. Unmet line on an alternative ("Above the … budget").
5. Annual tuition with its fee year.
6. Intakes in date order with year.
7. Standard disclaimer plus the mode sentence, on every page.
8. Footer: counsellor and branch contact, branding version, page x of y.

## V3-15 and V3-16 Template B, A4 portrait, page 1, General and Personalised (`V3-15-PdfB-General.png`, `V3-16-PdfB-Personalised.png`)

1. Logo with the branch office line.
2. Branch local time and identity line.
3. Body: option blocks.
4. Unmet line on an alternative.
5. Intakes in date order with year.
6. Disclaimer with the mode sentence.
7. Footer: counsellor and branch contact, branding version, page number.

## V3-17 Dashboard in branch time (`V3-17-DashboardLocalTime.png`)

1. Greeting and date in the display time zone: "Good morning, Saroj" at 9:44 am in Kathmandu (Feedback 8A.01; the reporter saw "Good afternoon" and the Melbourne date).
2. "Times shown in Kathmandu time, UTC+05:45 · Change" (S1-Portal-Admin-Config 9.3).
3. Note on the reported behaviour and the resolution order of the display time zone.
