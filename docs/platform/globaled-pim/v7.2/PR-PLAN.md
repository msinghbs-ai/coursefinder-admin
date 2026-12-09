# v7.2 pull request plan

**Last updated:** 9 Dec 2026 17:10 AEDT · Kept by COORD. Every item below is UI or generic engine work (Rule 0 item 1). **No branch is opened until the Platform Admin approves that item by name.** Everything about a university, course or field is configuration and is not in this plan (see "Not a pull request" below).

## Summary

| Wave | Purpose | PRs | Approved by name |
|---|---|---|---|
| A. Admission | Close the missing flow steps that stop values reaching the catalogue (and the test set) | 8 | 1 (EA-01) |
| B. Untethering | Move catalogue values out of engine code (Rule 0 items 5 and 7; mandate 8 Dec 21:39) | 7 | 0 |
| C. Self-sustaining | The v7.2 controls still missing or partial that need engine work | 4 firm, 2 conditional, 2 deferred | 0 |
| UI | Screens | 5 | 3 (UI-01 to UI-03) |
| **Total** | | **24 firm** (up to 28) | **4** |

To bring v7.2 to "every mechanism and control live", **24 pull requests** are needed, plus up to 2 more if two checks show engine faults, and 2 more after Website v3 goes live (service levels and the change feed, deferred by the Platform Admin on 9 Dec). The test set depends on only three of them: EA-01, EA-02 and EA-03. The rest of the test set is configuration and Layer 4 decisions.

## How every PR runs (unchanged rules)

1. Approved by name → admin record first (design note, test register, CURRENT-STATE) → Pilot branch.
2. Guard spec named in the PR (`// Guards:`); G1 to G4, s42 housekeeping (`Replaces:` / `Retires:`), migration pre-flight, rolled-back rehearsal, `live-dry-run` label, then `automerge`. Admin PR merged before the Pilot PR.
3. **No catalogue value in code or a migration.** An untethering PR registers its rule key, and the lane sets today's values as rule rows through `security.reader_rule_set_v1` *before* the code that reads them deploys. Where a rule row is missing, the reader writes nothing (a gap), never a built-in default.
4. One PR at a time per migration range; the change goes live on deploy (Immediate Live Activation), and COORD reads it back on the live system before the next one.
5. UI PRs regenerate `docs/UI-MAP.md` and the screen help in the same change.

## Wave A — admission (engine)

| ID | What it does | Closes | Why it is engine, not configuration | Unblocks | Status |
|---|---|---|---|---|---|
| EA-01 | Entry reader reads plain sentence blocks under the page's own entry heading, as an AER v2 heading-section layout. The heading words are per-university rule rows | Flow step G2; platform item P1 | No reader route reads a plain block today; AER v1 is frozen, so it is a new v2 layout | Test set academic (VU, Federation, CSU and others); every university with sentence-style entry | **Approved 9 Dec 15:05**; next to build |
| EA-02 | Course-scoped page re-find: bind a course's own page, proven by its CRICOS or own code, in place of a wrongly bound page; ambiguous cases go to Layer 4 | Flow step G1; P2 | Only a provider-wide re-find or a person's Add page exists | CQU (9 test courses, then the whole handbook); any university with wrong bound pages | Needs approval |
| EA-03 | Table layout block for header-less PDF tables (AER v2 table layout as rule rows) | Mandate item 5; CQU Nepal "no rule key" | No rule key can describe a table with no header row | CQU Nepal (25 courses); other country tables printed without headers | Needs approval |
| EA-04 | D74 year proof reads the year source the mapping names (`year_context`) | P3 | The D74 proof rule is engine code | ANU, Deakin and others refused with TARGET_YEAR_UNPROVED | Needs approval |
| EA-05 | Fees kept as printed: per semester, per session, per course stored with their own basis and period, no conversion. New columns beside v2 (G3 unchanged); Website v3 reads the basis | P4; retires D78 conversion | D74 stores every fee as annual | VU, UOW, short courses; UI-01 depends on it | Needs approval |
| EA-06 | D74 intake candidates judged per job (not only the newest per provider); an approved calendar proposal must carry its decision row; week-grid calendars recorded | P5, P6 | D74 queue order and calendar recording are engine code | Flinders, CDU and others with refused intakes | Needs approval |
| EA-07 | New writer domains: closing date and duration (reader output plus a D74 domain); delivery and campus writers confirmed, added here if missing | Flow step G4; P10 | No governed writer exists for these fields | 24 feedback items on duration; closing dates already read | Needs approval |
| EA-08 | C23 acceptance receipt recorded for D74 admissions | Alignment A6, F3 | Receipts are written by the admission machinery | v7.2 acceptance (C23) | Needs approval |

## Wave B — untethering catalogue values from engine code

Evidence (Pilot main, 9 Dec 16:55): `fee-schedule-etl` holds two UQ schedule addresses and a list of six university hosts; term and period words appear in 14 reader files; fee period phrases in 10; English test vocabulary in 20; entry heading words in 2. Each move is seeded with today's values as rule rows, so nothing changes on the day it merges.

| ID | What moves | Files (main, 9 Dec) | Status |
|---|---|---|---|
| EB-01 | Fee schedule sources: hardcoded schedule addresses and host list into fee schedule registrations and adapter sources | `fee-schedule-etl/index.ts` | Needs approval |
| EB-02 | Fee amount block (cents printed with a trailing zero, read the same everywhere) | fee readers and D74 fee proof (held #2154, #2156) | Needs approval |
| EB-03 | English band-group block ("6.5 in Reading & Writing and 7.5 in Speaking & Listening") | English readers (held #2153) | Needs approval |
| EB-04 | Layer 4 field map as a block table | Layer 4 machinery | Needs approval |
| EB-05 | Term and period vocabulary (Trimester, Semester, Study Period, Teaching Period…) into reader rules | 14 reader files | Needs approval; scope fixed by the inventory |
| EB-06 | Fee period phrases (per annum, per semester, per session…) into reader rules | 10 files | Needs approval; scope fixed by the inventory |
| EB-07 | English test vocabulary where it is catalogue-specific (generic test names may stay as domain words; the inventory decides) | 20 files | Needs approval; may shrink or merge after the inventory |

The inventory itself is an admin document (no PR): COORD writes it to this folder before EB-05 to EB-07 are put for approval. EB-05 to EB-07 could be merged into one PR if the Platform Admin prefers fewer, larger reviews.

## Wave C — self-sustaining controls

| ID | What it does | Closes | Status |
|---|---|---|---|
| EC-01 | Site fingerprints captured, so recipes can be reused across universities on the same site software | C4; P7 | Needs approval |
| EC-02 | Crawl cooldown check driven by a setting (no whole-site crawl of a host crawled within the window) | P9 (working rule in place since 15:30) | Offered; needs approval |
| EC-03 | Country chain as template rows: country pack → Layer 1 → providers → university workflows; New Zealand pilot then runs as configuration | D1; PA-016 | Needs approval |
| EC-04 | Yearly rollover runbook as stage kinds the controller runs | D6; PA-017 | Needs approval |
| EC-05 | *Conditional:* drift check compares intakes as well as fees, only if the canary cannot already do so (COORD checks first; if it can, intakes golden pages are configuration) | B2 | Check first |
| EC-06 | *Conditional:* hold reasons to rule candidates, only if the stall since 6 Dec is an engine fault (COORD checks the input first) | C2 | Check first |
| EC-07 | *Deferred:* consumer and data service levels with error-budget gates | E5; PA-019 | After Website v3 go-live |
| EC-08 | *Deferred:* change feed for consumers from refresh revisions | E6; PA-018 | After Website v3 go-live |

## UI

| ID | What it does | Status |
|---|---|---|
| UI-01 | Fee shown with its printed period ("AUD per semester") in Portal and Admin | **Approved 9 Dec**; after EA-05 |
| UI-02 | 2026 scholarships shown with their year | **Approved 9 Dec** |
| UI-03 | Fee year on Portal search cards | **Approved 9 Dec** |
| UI-04 | Admin clean-up: remove the 16 retiring screen parts, the buttons that start engine work, and the 39 old redirects (flow 4.0 §5 steps 1 to 3) | Needs approval (S1-Admin-UI) |
| UI-05 | One home for configuration in the new Admin: Universities & mappings, Rules, Sources & editions, Routes & builds (read only), Jobs, Workflow, Layer 4 (flow 4.0 §5 step 4) | Needs approval; may be split per screen |

## Recommended order

1. **EA-01** (approved), then **EA-02** and **EA-03**: these three plus configuration close most of the test set.
2. EA-04 to EA-08: every university's fees, intakes and acceptance.
3. UI-02, UI-03 now (independent); UI-01 after EA-05.
4. EB-01 to EB-04, then the inventory, then EB-05 to EB-07.
5. EC-01 to EC-04, with the two checks for EC-05 and EC-06; UI-04 and UI-05.
6. EC-07 and EC-08 after Website v3 go-live.

## Not a pull request (configuration, decisions or paste files)

Adapters for the 7 universities without one; intakes golden pages (if EC-05 is not needed); monitor subscriptions (D3); the first run of the link and year-rollover check (D4); reader rule rows for every university; India and Nepal country tables from each university's own pages; English level tables; Layer 4 decisions (19 not offered); the 9 CQU Add page actions; the lesson-rule and AI-proposal decision card (10 Dec 08:00); the evidence purge and legacy retirement paste files.
