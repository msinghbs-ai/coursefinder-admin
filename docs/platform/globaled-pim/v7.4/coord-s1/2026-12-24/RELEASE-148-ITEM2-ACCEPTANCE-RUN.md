# Release 148 item 2: MAINT-01 to MAINT-08, T01 to T20, GATE-01 to GATE-06 on main (S1-Build, 24 Dec 2026 02:24 AEDT)

**Head:** Pilot `main` 1987a214 (#2508). **Live migration head:** 20261217201500 (matches main). **Run by:** S1-Build work run 02:14.

## How each case was run

- **Automated evidence on main:** every spec on main that names a case in its header or body (27 specs, 79 tests), run locally with Playwright 1.63.0 (the pre-installed browser build), project `chromium-desktop`. Result: **79 passed, 0 failed**.
- **Rolled-back database tests on the live project:** the two SQL fixtures on main that carry case IDs (`tests/fixtures/s2002/maintenance-status-sql-test.sql`, `tests/fixtures/s2004/dependency-requalification-sql-test.sql`), each one transaction ending in `rollback`, with the PASS/FAIL notices read back as one row. Result: **s2002 5/5 PASS, s2004 3/3 PASS**. Read-back after both: 0 fixture gaps, 0 fixture rule rows, 0 `FX` cohort rows (nothing kept).
- **Verdict words:** PASS (component) = the automated or rolled-back evidence on main passes. It is not an integrated PASS: that needs deployed behaviour, live receipts and independent QA (S3-Release-QA; README "No green status from PRs, previews, absent receipts or zero work"). NOT-EVIDENCED = no automated or rolled-back case on main; the reason and the owner are given. FAIL = evidence on main that fails: **none**.

## Results

| Case | Verdict on main | Evidence | What is still missing (owner) |
|---|---|---|---|
| MAINT-01 | PASS (component) | s2002 spec; s2002 SQL 5/5 (15 course-level fields each with a state; unknown code shown missing; removed code retired) | Whole AU53 summary: PC saw a statement timeout; Melbourne-only read passed. Integrated HOLD (S1-Build summary path; QA) |
| MAINT-02 | NOT-EVIDENCED | No case on main | One narrow draft from a wording change; ambiguous operation fails closed (S1-Build: offline spec) |
| MAINT-03 | PASS (component) | s2037, s2041 | Live inherited switch with one failing descendant (QA) |
| MAINT-04 | PASS (component) | s2004 spec; s2004 SQL 3/3; s2051 | Fee-only change leaves intake fingerprints unchanged, live (QA) |
| MAINT-05 | PASS (component) | s2008, s2038, s2039, s2043, s2045, s2046, s2047, s2052, s2054, s2055, s2058 | Warm and cold slot attesting the actual image (container receipts; S1-Build, QA) |
| MAINT-06 | Partial (component) | s2051 bounded jobs | Lost apply, lease contention, partial publication (S1-Build: offline spec) |
| MAINT-07 | NOT-EVIDENCED | Needs two unattended result-bearing cycles | Exit criterion 3, after the cutover (S1-Build runs; PC accepts) |
| MAINT-08 | PASS (component) | s2003, s2032 (incl. service refuses the whole group, audited route), s2050, s2053 | Signed-in deployed check (QA) |
| GATE-01 to GATE-05 | NOT-EVIDENCED | No spec on main names them | Offline specs on the existing routes (S1-Build) |
| GATE-06 | NOT-EVIDENCED | Production case by definition | Independent QA on the deployed revision (S3-Release-QA) |
| T01, T02, T03 | PASS (component) | v74 link-state reconciliation spec ("T01/T02/T03 scoped offline") | Live receipts, both consumers (QA) |
| T05 | Partial (component) | s2108 (admit-now link exact address, rolled-back test s2105) | ANU 082290F two-source year proof (QA) |
| T11 | PASS (component) | s1995 lost-response retry on the fee route; s1959 | Live replay receipt (QA) |
| T15, T16 | PASS (component) | s1959 fixture rounds | Live lease recovery and load timing (QA) |
| T04, T06 to T10, T12 to T14, T17 to T20 | NOT-EVIDENCED | No case on main (T10/T12 hits in s244 are its own labels, not these cases) | Stored-evidence or disposable fixtures per case (S1-Build), then QA. Last independent status: 0/20 integrated |

## Fixes

No automated case fails on main, so there is no code fix to make. The gaps are missing evidence, not faults: offline specs for MAINT-02, MAINT-06, GATE-01 to GATE-05 and the NOT-EVIDENCED T cases on the existing routes are the remaining part of item 2 (Engine-UntetherGuards), after items 3 and 4.
