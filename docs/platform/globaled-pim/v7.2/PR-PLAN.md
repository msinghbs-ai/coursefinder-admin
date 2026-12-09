# v7.2 pull request plan (consolidated)

**Last updated:** 9 Dec 2026 19:05 AEDT · Kept by COORD. Every PR here is UI or generic engine work (Rule 0 item 1). **PR-A, PR-B, PR-C and PR-D were approved by name by the Platform Admin on 9 Dec 2026 at 17:45 AEDT** (consolidated from the 24-item plan of 17:10 at his direction: one PR per wave). PR-E waits for Website v3 go-live.

## Summary

| PR | Wave | Items | Approved | Builder | Order |
|---|---|---|---|---|---|
| **PR-A** | Admission and closure | 11 | **Yes, 9 Dec 17:45** | COORD (A1, A2, A4, A6 to A8, A10) and S2-Build (A3, A5, A9, A11; COORD-20261209-022) | 1 |
| **PR-B** | Untethering catalogue values from engine code | 7 | **Yes, 9 Dec 17:45** | S2-Build | 2 |
| **PR-C** | Self-sustaining controls | 4 (+2 if checks find faults) | **Yes, 9 Dec 17:45** | S2-Build / S2-Dev-C | 3 |
| **PR-D** | UI (Portal and Admin) | 6 | **Yes, 9 Dec 17:45** | S1-Admin-UI and S1-Portal | Alongside; the fee-period item after PR-A |
| PR-E | Service levels and change feed | 2 | After Website v3 go-live (Platform Admin, 9 Dec) | — | Later |

Four pull requests finish v7.2 now; a fifth follows Website v3 go-live.

**Trade-off of consolidating:** each PR is larger, so it is reviewed and rolled back as one piece, and one failing check holds the whole PR. To keep that safe, each item inside carries its own guard spec, the rehearsal runs the whole migration set, and COORD reads every item back on the live system after deploy.

## Build status (night of 9 Dec)

| PR | Branch | State |
|---|---|---|
| PR-A | Pilot `coord/pr-a-admission` (merged from `coord/pr-a-entry`, `coord/pr-a-fees`, `coord/pr-a-closure`) | All 12 items built (A1 to A12). 13 migrations 20261214010000 to 012300, pre-flight passes; 76 PR-A and governance specs pass on the combined branch; rolled-back rehearsals passed for the six fee-side migrations (run 48255307917). Pull request opened after this record. |
| PR-B | `s2-build-pr-b-untethering` (S2-Build) | B1 to B4 and B7 built; rehearsing |
| PR-C | `s2-build-pr-c-self-sustaining` (S2-Build) | Not started |
| PR-D | `coord/pr-d-ui` (COORD agent) | D5, D6 pushed; in progress |

PR-A items added tonight: A11 (D74 skips unchanged rows), A12 (reader reuses identical reads; validator tick paced). A10 is the gap controller on the completeness ledger (one next action per missing course field, never repeated until an input changes). Rule key for A1 is `aer.heading_sections` (text list of role=phrase pairs). Live effect of A3 needs a reader container deploy.

## How every PR runs

1. Admin record first (design note, test register, CURRENT-STATE, this file), then the Pilot branch.
2. One guard spec per item (`// Guards:`); G1 to G4, s42 housekeeping (`Replaces:` / `Retires:`), migration pre-flight, rolled-back rehearsal, `live-dry-run`, `automerge`. Admin PR merged before the Pilot PR.
3. **No catalogue value in code or a migration.** New rule keys are registered by the PR; today's values are set as rule rows through `security.reader_rule_set_v1` before the code that reads them deploys. A missing rule row means no value (a gap), never a built-in default.
4. Live on deploy (Immediate Live Activation); COORD reads each item back on the live system.
5. PR-D regenerates `docs/UI-MAP.md` and the screen help in the same change.

## PR-A — admission and closure

| # | Item | Closes | Effect on the test set |
|---|---|---|---|
| A1 | Entry reader reads plain sentence blocks under the page's own entry heading (AER v2 heading-section layout; heading words are per-university rule rows) | G2, P1 | Academic entry at VU, Federation, CSU |
| A2 | Course-scoped page re-find: bind the course's own page proven by CRICOS or own code; ambiguous to Layer 4 | G1, P2 | CQU (9 bound to the wrong page), and 67 test courses with no linked page |
| A3 | Table layout block for header-less PDF tables | CQU Nepal | Nepal at CQU (25) |
| A4 | D74 year proof reads the mapping's year source | P3 | ANU, Deakin (platform) |
| A5 | Fees kept as printed (per semester, session or course, with basis and period; no conversion), new columns beside v2 | G5, P4; retires D78, C44 | VU's 2027 list (held only for this) |
| A6 | D74 intake candidates per job; calendar decision rows; week-grid calendars | P5, P6 | Intakes at Flinders, CDU (platform) |
| A7 | Writer domains for closing date and duration | G4, P10 | Closing dates already read at VU |
| A8 | C23 receipts for D74 admissions | A6, F3 | Acceptance |
| A9 | **Fee lists applied for every university with an active registration.** The governed fee-list step only opens work for four providers written into engine code (`security.brain_fee_schedule_cohort_v1`: Edith Cowan, SAE, Excelsia, ACAP). It becomes configuration: every provider with an active registration whose courses lack the reporting year's fee | Rule 0 items 5 and 7; the main fee gap | CQU and CSU 2027 lists (activated 9 Dec 17:40), Federation, then VU after A5 |
| A11 | D74 stops re-judging unchanged rows for courses whose field is already filled (thousands of repeat verdicts every 2 minutes; see PLATFORM-WIDE-ITEMS roadblock) | Throughput | Frees D74 for the unfilled courses |
| A10 | **Closure: one outcome for every course and field.** Fees join the absence record; new outcome "not in the university's own list for the year" (shown as "2027 fee not yet published", with last year's fee labelled with its year); a course missing from both the university's year list and its course finder raises a Layer 4 not-offered item; an online-only course is recorded not for international students from its own page. A daily closure step on the dispatcher, so no in-scope course stays blank without a recorded reason | User request 9 Dec 16:50 | Every test course ends with an outcome per field |

## PR-B — untethering

| # | Item | Files (main, 9 Dec) |
|---|---|---|
| B1 | Fee schedule sources out of `fee-schedule-etl` (two UQ addresses, six university hosts) into registrations | 1 |
| B2 | Fee amount block (cents) | fee readers, D74 fee proof (was #2154, #2156) |
| B3 | English band-group block | English readers (was #2153) |
| B4 | Layer 4 field map as a block table | Layer 4 machinery |
| B5 | Term and period vocabulary into reader rules | 14 |
| B6 | Fee period phrases into reader rules | 10 |
| B7 | Catalogue-specific English test vocabulary into reader rules | up to 20 |

COORD writes the inventory (admin document) before B5 to B7 are built; it fixes their exact scope.

## PR-C — self-sustaining

| # | Item | Closes |
|---|---|---|
| C1 | Site fingerprints for recipe reuse | C4, P7 |
| C2 | Crawl cooldown check from a setting | P9 |
| C3 | Country chain as template rows (then the New Zealand pilot as configuration) | D1, PA-016 |
| C4 | Yearly rollover runbook as stage kinds | D6, PA-017 |
| C5 | *Only if the check finds the canary cannot compare intakes:* drift check for intakes | B2 |
| C6 | *Only if the check finds an engine fault:* hold reasons to rule candidates (stalled since 6 Dec) | C2 |

## PR-D — UI

| # | Item |
|---|---|
| D1 | Fee shown with its printed period ("AUD per semester"), after PR-A item A5 |
| D2 | 2026 scholarships shown with their year |
| D3 | Fee year on Portal search cards |
| D4 | Admin clean-up: 16 retiring screen parts, engine-start buttons, 39 old redirects |
| D5 | One home for configuration in the new Admin |
| D6 | Closure outcomes shown on Portal and Admin: "2027 fee not yet published", "not offered", "not for international students", each with its source document |

## PR-E — after Website v3 go-live

Service and data service levels with error-budget gates (E5, PA-019); change feed for consumers (E6, PA-018).

## Not a pull request

Configuration, Layer 4 decisions and paste files: adapters for the 7 universities without one; reader rule rows; fee list registrations and activations; India and Nepal tables from each university's own pages; English level tables; the 9 CQU Add page actions; Layer 4 decisions (20 not offered); the lesson-rule and AI-proposal decision card (10 Dec 08:00); the evidence purge and legacy retirement paste files.

## History

- 9 Dec 17:10 — first plan: 24 PRs (8 admission, 7 untethering, 4 self-sustaining, 5 UI), 4 approved individually (entry reader; three UI items).
- 9 Dec 17:45 — consolidated to one PR per wave at the Platform Admin's direction; PR-A to PR-D approved by name. Two items added to PR-A from the fee diagnosis (A9, A10) and one to PR-D (D6).
- 9 Dec 19:40 — S2-Build (COORD-20261209-022): A9 and A11 built and rehearsed (rolled back) on `s2-build-pr-a-fees`; A5 waits on COORD decision 1 (v2 amount for per-period rows), A3 on the stored CQU Nepal table. Detail: `PR-A-S2-BUILD-ITEMS.md`.
- 9 Dec 18:35 — S2-Build (COORD-20261209-023): PR-B B1 to B4 and B7 built and rehearsed on `s2-build-pr-b-untethering` (20261214020000 to 020500); B5 and B6 have nothing on the D74 path beyond A5; coverage-sweep inventory recorded. PR-A items A9 and A11 handed to COORD on `s2-build-pr-a-fees`. Detail: `PR-B-UNTETHERING.md`.
- 9 Dec 18:40 — S2-Build (COORD-20261209-023): PR-C C1 (site fingerprints) and C2 (crawl cooldown) built and rehearsed on `s2-build-pr-c-self-sustaining` (20261214030000, 030100); C3 and C4 design sent to COORD (S2BUILD-20261209-1845). PR-B open as Pilot #2161, unlabelled until PR-A merges. Detail: `PR-C-SELF-SUSTAINING.md`.
- 9 Dec 19:20 — S2-Build (COORD-20261209-025): PR-C C3 and C4 built and rehearsed (20261214030200, country runs and the country.chain and country.rollover templates) and pushed to Pilot #2162.
- 9 Dec 20:15 — S2-Build (COORD-20261209-026): PR-C C7 to C9 built and rehearsed (20261214030300 to 030500) and pushed to Pilot #2162.
