# Portal feedback delivery tracker (S1-Portal-UX-Search)

**Status:** live working tracker. Created 1 Dec 2026 06:10 AEDT for SS-Programme-Control's 06:08 assignment ("complete Portal feedback delivery"). The feedback register itself (Google Sheet `1JSyVwTMXLUE5SHZj-a5Iza4mmo5ZhtDtfEuIcnjhLgQ`, reviewed 30 Nov 2026) stays owned by S1-Feedback-Closure. This tracker only records the Portal side of each item: what the Portal must do, how it is proved in production, and who owns the data half.

**Scope:** all 21 "Pilot UI/UX" items and all 101 "Both" items in the register (122 in all). The 144 "Admin data / values" items are outside this lane, except where a Portal read-back is needed after a data fix (row class DATA below).

## How each item is classed

| Class | Meaning | Who proves it |
|---|---|---|
| **BUILD** | The Portal screen must change. This lane builds it (`portal/src`, specs s1472–s1480) and S1-Build releases it. | This lane builds and tests at 1440 and 412 px. S1-Feedback-Closure closes the item independently. |
| **VERIFY** | The Portal behaviour is already built. What remains is authenticated production proof at 1440 and 412 px. | This lane's read-only deployed specs (s1409, s1473, s1478, s1479). S1-Feedback-Closure closes the item. |
| **V2** | It depends on search v2 being switched on. Blocked by the P0 `pg_safeupdate` defect (S2-Build) and the Platform Admin's switch. | s1478 after the fix and the switch. S1-Feedback-Closure closes the item. |
| **DATA** | The value is wrong or missing in the catalogue. It is routed to the named data owner, and the Portal shows only what is held (or "Not recorded"). | The data owner fixes the value. This lane re-reads it in the Portal (s1479 evidence capture). S1-Feedback-Closure closes the item. |
| **APPROVAL** | Held, or needs a Platform Admin decision before any build. | The Platform Admin decides. Nothing is built until then. |

An item can carry two classes (for example DATA + VERIFY). It closes only when every part is proved.

## A. Pilot UI/UX items (21)

| ID | Item | Class | Portal action and evidence | State (1 Dec 06:10) |
|---|---|---|---|---|
| FB-3.1-01 | Nursing search returned Accounting and Teaching | VERIFY; V2 | Search "Nursing": every exact card is a nursing course. v2 makes the programme a hard filter (D-PUX-1). | **Proved live** 1 Dec (s1479, runs 46495449989/46496634383): 10 of the first 10 are nursing courses. Ready for Closure. |
| FB-3.2-01 | Entry Requirements timed out for La Trobe and JCU Nursing | VERIFY | Entry Requirements loads La Trobe and JCU Nursing within the page timeout | **Proved live**: HTTP 200 in 0.8–0.9 s for both. Ready for Closure. |
| FB-3.3-01 | Compare selections not kept; heart and side-by-side table | VERIFY | Saved courses and Compare render (read-only). Saving is `@live-acting`, so it runs only with the switch on. | Render **proved live** at 1440 and 412 px. The save and compare round trip still needs the live-acting switch or Closure's manual check. |
| FB-3.5-01 | Show state and campus cities instead of regions | VERIFY; BUILD | Cards show "NSW · Sydney" or "Multiple campuses" (s1271, s1275) | **Proved live** (no "2/4"). Defect found: city names in capitals. Fix in Pilot #1833 (`cityText`). |
| FB-4A.1-01 | "Melbourne under $40,000/year" returned zero | VERIFY; V2 | The search returns results with Melbourne and budget chips | **Proved live**: 20 courses, with the Melbourne and "Under A$40,000 a year" chips. (The v1 parser also adds a "Year" topic chip; v2 replaces it.) |
| FB-4A.3-01 | Australia selection lost between tabs | VERIFY | Study in = Australia persists across Courses, Providers and Scholarships | **Proved live** on Providers, Scholarships, Entry Requirements and Courses. Ready for Closure. |
| FB-4A.5-01 | Shortlist and printable 2-page proposal | VERIFY | Proposal sheet renders and prints (A4). Creating a proposal is `@live-acting`. | Live-acting switch or S1-Feedback-Closure manual |
| FB-4A.9-01 | Mobile stacked cards, campus lists, two-course compare; student and partner accounts | VERIFY; APPROVAL | 412 px stacked cards and compare at 412 px. Student and partner accounts are not approved (APPROVAL). | **Proved live** at 412 px: one-column cards, and Saved fits. Accounts are APPROVAL. |
| FB-4A.11-01 | Explain the match (location, budget, level, intake) | BUILD; V2 | The v2 exact card shows "Matches: …" from `met[]`. Alternatives already show "Does not meet: …". | Built in Pilot #1833 (browser-proved in s1476). Live once v2 is on. |
| FB-5.1-01 | Prefer the 2026 fee where 2026 and 2027 exist; label the year | VERIFY | The card fee line shows "2026 fee" or "2027 fee" | **Proved live**: 13 of 13 fee lines say "per year" and give a year. Which year is chosen is the server rule (`primary_fee_v1`). |
| FB-5.2-01 | Nepal missing; pin India and Nepal | VERIFY | Live since #1818 (S7a): quick-select row plus A to Z place | S1-Feedback-Closure (A5–A8) |
| FB-7.C09-05 | La Trobe Master of Data Science study-level filter | VERIFY | Entry Requirements with level Master lists 092396B or 119511M | **Proved live**. Ready for Closure. |
| FB-7.C10-02 | CDU combined course 107256J level filter | APPROVAL | D-FB-3 decision pending | Held |
| FB-8A.01 | Australia time zone shown to a Nepal viewer | VERIFY | Live (S6a). s1473 proves the time zone line at 1440 and 412 px. | S1-Feedback-Closure (A3, A4); fixture U-8A01 weekday corrected (v5) |
| FB-8A.02 | Nepal missing from the quick-select row | VERIFY | Live (S7a) | S1-Feedback-Closure |
| FB-8A.04 | Intakes in ascending order | VERIFY | Live (#1822). s1473 proves date order at 1440 and 412 px. | S1-Feedback-Closure |
| FB-8A.07 | "Sydne" not understood | V2 | Spelling correction in v2 | Blocked by P0 |
| FB-8B.PC-01 | Courses over budget listed for an under-budget prompt | V2 | Exact matches and alternatives separated (D-PUX-6) | Blocked by P0 |
| FB-8B.PD-01 | Duration and fee year not applied | V2 | Fee year and duration filters | Blocked by P0 |
| FB-8B.PI-01 | Bachelor before Master, then lowest fee | V2 | Default sort level then fee (D-PUX-2) | Blocked by P0 |
| FB-8B.PJ-01 | No message that September is unavailable | V2 | Honest statement and alternatives | Blocked by P0 |

## B. Both items (101): Portal side and data owner

| Group | IDs | Data owner (route) | Portal class and action |
|---|---|---|---|
| Academic entry missing or unclear | FB-3.2-02; FB-7.C01-01, C02-01, C03-01, C04-01, C05-01, C06-01, C07-01, C08-01 (held, D-FB-3), C09-01, C11-01; FB-9.C01-04, C02-02, C03-03, C04-03, C05-02, C06-02, C07-02, C08-03, C09-02, C10-03, C11-02, C12-02, C13-02, C14-02, C15-01, C16-04, C17-03, C18-02, C19-03, C20-02 | S2-AER / S1-AER-Claude | DATA + VERIFY. Course details and Entry Requirements say "Not recorded" (never blank, never inferred), and a course with no requirement is never shown as an eligible match. s1479 captures what each course shows. |
| Nepal academic entry, not-accepted state | FB-8A.06 | S2-AER / S1-AER-Claude (Nepal rows) | **DATA + VERIFY** (reclassified 1 Dec 07:02): the read-back (run 46499386829) shows the Portal lists only the Nepal rows where they are held (4 of 26 courses) and otherwise states "no entry requirement recorded for Nepal" before what applies to every country. Grouping other countries' rows needs a qualification-country field the data does not hold, so the Portal-side work is verification once Nepal rows exist. |
| Entry minimum shown as Not Published despite the filter | FB-7.C07-03, C08-04 (held, D-FB-3), C09-04 | S2-AER / S1-AER-Claude (academic lines for 076109C and 081518K) | **VERIFY proved live** (run 46501760498, 1440/412, 1 Dec 07:12): under Requirement = Academic only, 0 of 25 listed cards lack an academic line and none shows "Not published". La Trobe College 076109C and SAIBT 081518K are excluded because they hold no academic line. Remaining: **DATA**. No server filter defect, so nothing for S2-Build. |
| Fees (year, amount, annual vs total) | FB-4A.2-01; FB-9.C01-03, C03-01, C04-02, C05-01, C06-01, C07-01, C08-02, C09-01, C10-02, C11-01, C13-01, C14-01, C16-02, C17-02, C18-01, C19-02, C20-01 | S1-RM-Design / S1-Data-Gaps | DATA + VERIFY. The card and Course details show one annual fee with its year and basis; other lines under "Other recorded fee lines". s1479 captures the fee and year per course. |
| Scholarships missing or link | FB-4A.4-01; FB-9.C01-06, C02-03, C04-05, C06-04, C07-04, C08-04, C09-03, C11-04, C14-03, C15-03, C17-04, C18-04, C19-05, C20-03 | S1-Scholarship-Claude | DATA + VERIFY (Scholarships list and link per course) |
| Campus locations | FB-9.C01-02, C02-04, C04-01, C10-01, C12-01, C19-01 | S1-Data-Gaps / S1-RM-Design | DATA + VERIFY (campus list in Course details) |
| Intakes missing or mismatched | FB-4A.8-01; FB-8B.PJ-02; FB-9.C08-01, C17-01 | S1-Data-Gaps / S1-RM-Design / S2-Intakes | DATA + VERIFY (intake list with year, in date order: s1472 is live) |
| Intake availability (open, limited, closed) | FB-4A.6-03 | S1-Data-Gaps / S1-RM-Design | DATA first (no availability field held). BUILD the display once the field exists. |
| Intake month filter | FB-8B.PF-01, PG-01 | S1-Data-Gaps (data half) | V2 (filter) + DATA |
| Specialisations | FB-9.C01-01, C16-01 | S1-Data-Gaps (specialisation model) / S1-Build | DATA first. BUILD the display once modelled. |
| Official link or offering | FB-6.C02-04; FB-7.C05-05, C07-02, C08-03 (held), C10-01 (held) | S1-Data-Gaps / S1-Build (binding) | VERIFY: the Course page link opens the exact course. Routed if it is bound wrong. |
| Programme absent from search | FB-5.3-30 (held, needs reporter clarification); FB-6.C03-01; FB-6.C05-01 | S1-Build / S1-Data-Gaps | VERIFY: FB-6.C05-01 already proved by s1409 (CDU 111117H found, 5/5 desktop and phone). C03-01 needs a re-search once the data is published. |
| Provider contacts and representation | FB-3.4-01, FB-3.6-01 | S1-Build (D-FB-2) | APPROVAL |
| Field freshness (last verified, source) | FB-4A.6-01 | S1-RM-Design (field-level timestamps) | BUILD partial: Course details already shows "Details last checked" and the official source. Field-level dates need the data first. |
| Report an issue | FB-4A.6-02 | S8–S10 held | APPROVAL (reporting is held; D-PUX-4 is design only) |
| Shortlist handoff to counsellor | FB-4A.10-01 | Programme | APPROVAL |
| Partner analytics | FB-4A.12-01 | SS-Programme-Control | APPROVAL |
| External launch journeys | FB-4A.13-01 | SS-Programme-Control / S1-Build | VERIFY (desktop counsellor and 412 px journeys) after the data gates |
| Nepal market data under Show all | FB-8A.03 | S1-Data-Gaps (the reporter to name the fields; the Whitireia Nepal row 65% vs official 80%) | DATA |
| Provider type from the prompt; Hobart honest empty state | FB-8B.PB-01, PE-01 | S2-Build | V2 |

**Count check:** section A has 21 rows. Section B lists all 101 Both IDs exactly once (31 academic entry, 1 FB-8A.06, 3 entry minimum, 18 fees, 15 scholarships, 6 campus, 4 intakes, 1 availability, 2 intake filter, 2 specialisations, 5 links, 3 catalogue, 2 providers, 1 freshness, 1 report, 1 handoff, 1 analytics, 1 launch, 1 Nepal market, 2 v2 = 101).

## Hourly log

- 1 Dec 2026 06:10 AEDT: tracker created. Open P0: search v2 fails for signed-in users (`pg_safeupdate`, s1483 lines 489 and 495; S2-Build). v2 is not switched on. Fixtures moved to v5 (U-8A01/U-8A01b weekday format corrected). Next: s1479 (BUILD FB-4A.11, FB-8A.06; VERIFY evidence capture).
- 1 Dec 2026 06:50 AEDT: live retest on branch s1479 (runs 46495449989 and 46496634383, green at 1440 and 412 px). 9 Pilot UI/UX items proved (FB-3.1, 3.2, 3.3 render, 3.5, 4A.1, 4A.3, 4A.9, 5.1, 7.C09-05). One Portal defect found and fixed in #1833 (city capitals). Course read-back: 26 of 30 courses found; all meet the Portal display rules. Data items routed per owner on #1293 (comment 7289978335): fees not recorded 8 courses; MIT 110650F fee without a year; intakes missing 3; no Nepal academic row on 19 courses, 7 re-capturing; SAIBT 081518K no link; JCU 010438J 2025 handbook link; 4 courses not found (catalogue or specialisation). Still to do: reproduce FB-7.C07-03/C08-04/C09-04 (entry minimum under the filter).
- 1 Dec 2026 07:02 AEDT: academic entry for Nepal re-captured on all 26 found courses (run 46499386829, green). Corrects "19 of 26": **22 of 26 have no Nepal row** (14 where the provider has no country-by-country table; 8 where the table has no Nepal row); 4 show a Nepal row (Adelaide 115904D, UTas 079195J, Federation 114518M and 088144A). Routed on #1293 (comment 7290322303). FB-8A.06 reclassified DATA + VERIFY. FB-7.C07-03/C08-04/C09-04 reproduction running (run 46501760498).
- 1 Dec 2026 07:12 AEDT: FB-7.C07-03/C08-04/C09-04 reproduced live (run 46501760498, green at 1440 and 412 px). The filter behaves correctly; 076109C and 081518K need academic lines (DATA, #1293 comment 7290570797). #1833 all checks green, release asked of S1-Build. P0 v2 fix s1495 is in Pilot #1832 (open, reviewed Portal side); #1831 stays HOLD until it is live.
- 1 Dec 2026 08:25 AEDT (S1-Build, adopted; S1-Portal-UX-Search parked 07:28): v2 cold-call timeout fix s1496 is in release (answers unchanged, Portal stays on v1). #1833 is next in the serial release. Queued: live-acting proofs for FB-3.3 (save round trip) and FB-4A.5 (proposal print). Data backlog, not blocking the v2 cutover: FB-8A.06 Nepal academic entry (22 of 26 without a Nepal row) and academic lines for 076109C (La Trobe College) and 081518K (SAIBT).
- 1 Dec 2026 19:45 AEDT (S2-Portal-UI, Portal UI separation): FB-3.3-01 reclassified **BUILD + VERIFY**: compare ticks were kept only while the page stayed open; s1480 keeps them in the browser tab across screens and reloads, adds a compare bar (See the comparison, Clear ticks), Take out per course and a Course code row. FB-3.5-01 residual: Course details campus cities in capitals now read in title case (s1480). Both recorded before merge; S1-Build releases; the save and compare round trip still needs the live-acting switch or Closure's manual check.
- 1 Dec 2026 22:00 AEDT (S2-Portal-UI): Mockup v2 gap audit recorded (`2026-12-01-mockup-v2-gap-audit.md`); student-country strip approved by the Platform Admin; #1845 held to release s1480 and the Mockup v2 alignment together.
- 1 Dec 2026 22:40 AEDT (S2-Portal-UI): Mockup v2 alignment built on Pilot #1845 (`754be64`) with s1480; ready for S1-Build release as one batch. FB-3.3-01 and FB-3.5-01 fixes ride in the same release.
- 1 Dec 2026 23:50 AEDT (S2-Portal-UI): #1845 live (`a5b0a86`, bundle `index-CmK8KAoc.js` checked). FB-3.3-01 (compare ticks kept) and FB-3.5-01 (drawer campus city case) are deployed and now **RETEST**: a signed-in Counsellor check is needed (Claude cannot sign in).
