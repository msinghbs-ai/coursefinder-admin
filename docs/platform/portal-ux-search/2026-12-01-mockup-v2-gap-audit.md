# Portal UI against Mockup v2: gap audit (S2-Portal-UI, 1 Dec 2026)

**Instruction:** Platform Admin via Gemini Coordination, 1 Dec 2026 21:20 AEDT, MOCKUP v2 GAP AUDIT & PROFILE STRIP APPROVAL. Pilot #1845 (s1480) is held until this gap is closed. The student-country profile strip (V3-03/V3-03c) is **approved**. Spend: US$0. Portal code only (`PC-20261201-NO-CI-CHURN`).

**Reference read:**
- *StudySearch Portal - Phase 1 Mockup Design Document v2 (annotated screenshots)*, Drive M3 > Portal, canvas version `1796016796-2c93`: boards 1, 1b, 2, 2b, 3 and 3b, board by board.
- The v2 page of the canvas is not served to this session, so the board pictures were not opened. The committed v3 and Phase 2A boards (`mockup-v3/`, `screenshots/`) were used as the visual reference. They are v2 with the profile strip in place of the side panel (design §1.6: "everything else from v2 is preserved").

**Current Portal:** Pilot #1845 head `409da47`. The Portal bundle was run in Chrome with synthetic data at 1440 px and 412 px.

**Action key:**

| Action | Meaning |
|---|---|
| **BUILD** | In this consolidated batch |
| **KEEP** | A later approved decision overrides v2 |
| **HELD** | Needs a Platform Admin decision; not built |
| **BACKEND** | Needs a read the Portal does not have (S1-Build) |

## Courses: search header, filter bar and student-country strip

| # | Screen / component | Mockup v2 spec | Current Pilot #1845 | Action |
|---|---|---|---|---|
| G1 | Student-country strip | Board 1: one banner, "General search: published requirements only, no individual assessment", with "Attach student profile". Board 1b: profile chips with Edit and Remove. V3-03/V3-03c: a compact strip, not a side bar; a drawer on desktop and a sheet on phone; country quick-select with the priority countries first, then Show all. | No strip on Courses. The student's country is set only inside Course details and on Entry Requirements, and it is not visible on the results (audit: "India visible on Courses: false"). | **BUILD** (approved). The strip shows the active country of education with Change and Remove, or the general-search line with "+ Add student country". It opens a drawer at 1440 px and a bottom sheet at 412 px. Quick-select chips follow `portal_context_v1` order (pins, then the priority countries, so India and Nepal by default), then Show all (A to Z, nothing removed). Same `market` value as Course details and Entry Requirements. |
| G2 | Strip profile fields | 1b/2b: qualification, result, English test and score, given name and family initial; "Appears to meet" assessments, counts and an "Only courses that appear to meet the minimum" switch. | None. | **HELD.** No profile store or assessment read exists. The privacy gate forbids student names in the Portal (synthetic and privacy fixtures). Needs a profile and assessment contract and a privacy decision. |
| G3 | Search panel | "Your search bar, Study in and Study level pills and More filters kept." | Study in pills; one plain-English search box; "Understood as" chips (Phase 2A P2A-01); no Study level pills or More filters. | **KEEP.** Phase 2A (D-PUX-5, P2A-01) replaced pills and dropdowns with removable chips read from the words. Adding level pills would change the search contract. |
| G4 | Result header | One count sentence, then Sort (V3-01: sentence, Sort and "Results don't look right?" on one band). | Two count lines: the statement ("6 Bachelor of Nursing courses in Sydney.") with Sort, then "6 courses match every filter, ranked by meaning" with Cards/List. | **BUILD.** One band: statement, Sort and Cards/List. The match count stays as a short line under it only when it adds something (more matches than shown). |
| G5 | Report on the result set | V3: "Results don't look right? Report". | None. | **HELD.** R1 reporting is not activated (Phase 2A holds reporting). |
| G6 | Branch, local time, logo, Study Square theme | v2: Study Square logo in the menu and phone header; Study Square theme by default. V3: branch switch and local time in the header. | "StudySearch" text, indigo theme, no branch or time in the header. | **HELD.** The branch, branding and reporting slices remain held (PC-20261130-PORTAL-PHASE2A-AUTHORISED). Not in this instruction's scope. |

## Course card: hierarchy, badges, fee and intake layout, and action density

| # | Screen / component | Mockup v2 spec | Current Pilot #1845 | Action |
|---|---|---|---|---|
| G7 | University tile | An amber initials tile left of the title (logo store later). | No tile on Courses (Saved courses has one). | **BUILD.** Initials tile, as on Saved courses. |
| G8 | Title and CRICOS badge | CRICOS badge beside the title, provider underneath. | Same. | No change. |
| G9 | International availability | Not shown as a badge. | The "Check international availability" pill is squeezed into a narrow column at the top right of the card and wraps to three lines. | **BUILD.** Moved into the tag row as a normal pill (same wording and rule, s1275). |
| G10 | Place chip | "Sydney, NSW" (city first). | "NSW · Sydney" (state first). | **BUILD.** City first (`placeText(c, ', ', true)`, as Entry Requirements already does). |
| G11 | Intake chip | "Intakes: Mar 2027 · Jul 2027 · Nov 2027" (every intake held, date order, with year). | "Next intake Jul 2026" (the earliest only). | **BUILD.** "Intakes: …" lists the card's intakes in date order (`orderIntakes`, s1472), at most the first three, then "+N". |
| G12 | Fee line | "A$36,900 a year · 2026 fee · tuition only". | "A$38,500 per year · 2026 fee · provider". | **KEEP.** One annual fee with its year (FB single fee, s1222). The note comes from `primaryFeeNote` and names the fee's source. |
| G13 | Met constraints | A green ✓ line per constraint. | "Matches: Bachelor of Nursing · Sydney" as one sentence. | **BUILD.** Green ✓ items in a list, one per chip met. The "Matches:" sentence stays for screen readers, and s1476 is updated. |
| G14 | Description | No description on the card. | A two-line description (s1279). | **KEEP.** Added on request (FB, s1279); clamped to two lines. |
| G15 | Actions | Course details · Course page · Save · + Add to proposal on one row; then Report. | Same four buttons. At 1440 px (3 columns) they wrap to two rows; s1480 puts them along the card bottom. | **BUILD.** Compact buttons on cards, so three of the four fit on one row at 1440 px and all four sit at the bottom. 3 columns at 1440 px stay (FB layout width, s1222). Report is **HELD** (R1). |

## Course details drawer and Saved courses comparison

| # | Screen / component | Mockup v2 spec | Current Pilot #1845 | Action |
|---|---|---|---|---|
| G16 | Drawer header | Tile, title, "Provider · CRICOS …". | Title and CRICOS badge, provider, Course page. | **BUILD.** Initials tile added. |
| G17 | Academic entry by country | V3-06/P2A-07: quick-select chips (Nepal, India, Show all), "For students educated in Nepal: …", other qualifications collapsed. | A country dropdown with the quick-select group first, then A to Z, and a Pin button; the country text and the other qualifications are already there. | **BUILD.** Quick-select chips above the dropdown (the same `market`, so the strip, the drawer and Entry Requirements stay in step). |
| G18 | Per-value Report flags | V3-06: a flag beside each value. | None. | **HELD** (R1). |
| G19 | Drawer body layout | Label and value rows (Tuition, Intakes, Length, Campus, Academic entry, English). | Sections: Overview, Campuses, Fees, Intakes, Entry, English. The same facts, more spaced out. | **KEEP.** Same content and order; the sections are guarded (s1220, s1222, s1472). |
| G20 | Comparison: place in the menu | "Course Comparison" menu item with a count badge. | Comparison inside "Saved courses"; s1480 adds a compare bar with the count. | **HELD.** A menu rename. |
| G21 | Comparison rows | Tuition, next intake, English and academic entry as published; "Not recorded" visible. | Course code, duration, fee, next intake, delivery, place and last checked (s1480 added the course code). No entry or English rows. | **BUILD.** "Academic entry (published)" and "English (published)" rows from the existing `portal_course_detail_v1` read for the ticked courses (at most `compare_courses_max`), "Not recorded" when empty. No new read. |
| G22 | Similar programmes, profile check | "Compare similar programmes across providers"; 3b adds the profile check per row. | None. | **BACKEND** (similar-programme read) and **HELD** (profile check, as G2). |
| G23 | Comparison basics (s1480) | Up to four courses side by side; ticks kept. | s1480: ticks kept across screens, compare bar, Take out, sticky labels on a phone. | Done in s1480 (held for this batch). |

## Batch plan

One consolidated Portal batch on the same Pilot PR (#1845, branch `s2-portal-ui-s1480-compare-cards`) for S1-Build to release once:
- s1480 as committed;
- plus G1, G4, G7, G9, G10, G11, G13, G15, G16, G17 and G21.

The guard is a new spec in the same block (s1480 extended; no new spec number is needed). s1476 is updated for G4 and G13.

No migration, RPC, setting, search, container, spend, lock or cron change. Held items G2, G5, G6, G18 and G20, and backend item G22, wait for a decision or an owner.
