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

## Status, 1 Dec 2026 22:40 AEDT

The user's 21:31 direction says Mockup v2 "is what needs to be achieved and implemented as UI". So the v2 app shell items held under G6 and G20 are now built, apart from branch and local time, which are V3 rather than v2.

**Built on Pilot #1845, head `754be64`, not yet released (S1-Build releases):**
- s1480 base;
- G1, G4, G7, G9, G10, G11, G13, G15, G16, G17 and G21;
- **G6 (v2 part)**: the Study Square logo in the menu and phone header, and the Study Square colour theme by default, with the other five kept behind one Theme control;
- **G20**: the menu in v2 order, with Course Comparison (the saved-courses screen) and its count;
- **board 9**: the Dashboard task cards.

**Local verification:**

| Check | Result |
|---|---|
| Portal contract and browser specs plus governance guards | 161 of 161 |
| Mocked-browser checks at 1440, 1280 and 412 px | 66 of 66 and 36 of 36 |

**Still not built:**

| Item | Why |
|---|---|
| G2: profile fields beyond country | Privacy gate; no profile store |
| G5 and G18: Report buttons; v2 menu items My reports and Guide | R1 is not active, and no Guide screen exists |
| G6: branch and local time in the header | V3 item, not v2; held slice |
| G22: similar programmes | Backend |
| Boards 3b and 1b: personalised assessments ("Appears to meet …") | Need a profile and assessment read |
| **Boards 4 to 8G: Edit proposal and PDF templates** | Needs a Platform Admin decision; see below |

**Boards 4 to 8G** cover: proposal type General or Personalised, the template picker with thumbnails, the disclaimer on every page, "Before you export", and the brand-bar PDF templates A and B.

They need:
- the chosen template saved on the proposal version (`pdf_template`), which is a database change (S1-Build);
- the counsellor contact fields in the footer (v2 open point; D-PUX-3 recommends name and email always, phone from the branch).

S2-Portal-UI can build the screens and the print templates in Portal code once the template field exists. The recommended order is S1-Build's `pdf_template` column and contract first, then the Portal slice as one PR.

## Decisions, 1 Dec 2026 22:13 AEDT (Platform Admin via Gemini Coordination: MOCKUP v2 BUILD ACCEPTED & BOARDS 4–8G SEQUENCE)

- **Mockup v2 build accepted:** Pilot #1845, head `754be64` (s1480 plus the Mockup v2 alignment).
- **Boards 4 to 8G (Edit proposal and PDF templates).** The approved sequence:
  1. S1-Build adds the `pdf_template` field on proposal versions.
  2. Then S2-Portal-UI builds boards 4 to 8G as one consolidated PR ($0, Portal code only).
- **PDF footer (D-PUX-3, confirmed):** counsellor name and email always, plus the branch phone.
- **Held until their backend contracts or screens are ready:**
  - G2 profile fields beyond country (privacy rule);
  - Report and My reports (waiting on the DW-33.5 schema and the per-user and bulk switch);
  - the Guide menu item;
  - branch and local time in the header;
  - "Compare similar programmes".
- **Post-release check (queued):** once S1-Build releases #1845, check as a Counsellor at 1440 and 412 px:
  1. logo and theme;
  2. country strip → India → Course details shows India → Remove;
  3. compare ticks kept across screens;
  4. Course Comparison entry and English rows.

## Check and staging, 1 Dec 2026 23:15 AEDT (Platform Admin via Gemini Coordination: PORTAL UI CHECK & BOARD 4–8G PREP)

**Status at 23:15:**
- #1845 is not released: open, no `automerge` label.
- `TEST-REGISTER.md` was last changed by S1-Build at 22:49 (#1510), not for #1845.
- `pdf_template` is not on Pilot main (head `24ea6df`).
- S1-Build's 04:00 AEDT task (`trig_016etPHUCJw8NruXfLmU5d8A`) covers `pdf_template`, #1845 and DW-33.5.

**Fixed on #1845 before release (`21be1f2`).** Commit `754be64` put the theme list in code and kept the choice in the browser. The platform already has both:
- the G2 setting `portal.themes` (s1210, `["indigo","ocean","forest","plum","graphite"]`; the first is the default);
- each person's saved theme (`portal_prefs_save_v1`; read back by `portal_context_v1`).

The Portal now reads the list from the setting and saves the choice on the server. The Study Square theme's code is `studysquare`, because s1210 allows letters only.

**Setting change needed for the Study Square default.** S1-Build, through the governed configuration route, or the Platform Admin on Settings, with a reason:

`portal.themes` = `["studysquare","indigo","ocean","forest","plum","graphite"]`

- With the setting changed, Study Square is the default for anyone who has not chosen a theme, as in Mockup v2.
- Without it, #1845 is still safe to release: the Portal stays on Indigo and the other themes work.

**Boards 4 to 8G: what already exists.**
- Proposal editor (`ProposalEditor.jsx`).
- One browser-print student sheet (`ProposalSheet.jsx`, from the v1 boards 13 and 14).
- Versions with save and refresh (s1210).
- Counsellor details from `portal_counsellor_json_v1`: name, title, email, work phone, office.

**What the one Portal PR will add:**
- proposal type General or Personalised;
- template picker A (landscape, side by side) and B (portrait, detailed), with thumbnails;
- brand header and footer bars in fixed Study Square colours;
- the standard disclaimer on every page, with the general or personalised sentence;
- the footer per D-PUX-3: counsellor name and email, and the branch phone;
- "Before you export": a closed intake must be switched or acknowledged;
- Preview and Download through the browser print window, as today.

**Backend the Portal needs first (S1-Build):**
1. **`pdf_template`** on proposal versions, in `portal_proposal_save_v1` and `portal_proposal_get_v1`. Suggested values: `landscape` and `portrait`.
2. **General proposals with no student.** `portal.proposals.given_name` is `not null` with a length of 1 to 40 (s1210), so a proposal cannot be saved without a student today. Mockup v2 needs a general proposal that names no student, with a profile attached or removed later. That needs an additive change, such as a proposal type, or a nullable given name when the type is general.
3. **Branch phone.** No branch record exists. The branch slice is held, and `portal_counsellor_json_v1` has only the counsellor's own work phone. D-PUX-3's "branch phone" needs a branch phone source, or an interim decision to print the counsellor's work phone.
