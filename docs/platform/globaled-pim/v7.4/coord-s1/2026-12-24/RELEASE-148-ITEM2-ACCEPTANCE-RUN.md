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

## Offline cases added, part 1 (S1-Build work run 15:14, 24 Dec 2026)

**Pilot #2524** (Untether-Equivalence): `supabase/tests/untether_acceptance_rule_drafts.sql`, a rolled-back database case on the existing reader rule draft route (`security.reader_rule_draft_save_v1`, `_review_v1`, `_activate_v1`, `_rollback_v1`), guarded by `tests/uat/cf-247-untether-acceptance-gate-cases-contract.spec.mjs`. One provider and three registered keys are picked at run time; no catalogue value. Live, rolled back: **12 of 12 PASS** (direct run 15:22, and Database integration test run 51508853936); read-back 0 drafts, 0 rule rows, 0 events kept.

| Case | Verdict now | What the case proves | Still missing (owner) |
|---|---|---|---|
| MAINT-02 | PASS (component) | One narrow draft and nothing live written; no write before an independent bound qualification (unreviewed activate, self review, unbound proof refused); unknown key, provider scope without provider, provider plus country, malformed value all fail closed | A supported wording change drafted from stored evidence end to end (QA, after the cutover) |
| GATE-01 | PASS (component), rule route | Active value wins over a newer qualified draft; a stale draft holds only its key; no registered key can switch off a protected check | Mapping-version pointer (`mapping_module_state`) precedence: next part |
| GATE-04 | Partial (component) | Malformed and stale children leave a healthy sibling eligible; unchanged replay writes zero | Lock and stale callback on the gap controller; active-rule change retries only affected keys (s2004 covers MAINT-04): next part |
| GATE-05 | PASS (component), rule route | Prior qualified value restored with receipts and retired rows kept; lost-response retries cannot write twice; a later hand change is never reversed | Mapping-version roll back (`security.mapping_module_rollback_v1`): next part |

Still NOT-EVIDENCED offline: GATE-02 (identity), GATE-03 (source join), MAINT-06 (lost apply, lease contention, partial publication), T04, T06 to T10, T12 to T14, T17 to T20. Next part: GATE-02 on the D74 identity routes, then GATE-03, MAINT-06 and the T cases.

## Offline cases added, part 2 (S1-Build work run 16:14, 24 Dec 2026)

**Pilot #2525** (Untether-Equivalence): `supabase/tests/untether_acceptance_identity.sql`, a rolled-back database case on the existing D74 identity routes (`security.stored_copy_identity_v1`, the stored-copy match; `security.d74_intake_title_identity_v1`, the intake title binding), guarded by `tests/uat/cf-247-untether-acceptance-identity-contract.spec.mjs`. Providers, fenced stored copies and courses are picked at run time; no catalogue value. Live, rolled back: **5 of 5 PASS** (Database integration test run 51517497779, test md5 82ef9eed); read-back: CRICOS registrations by status unchanged (nothing kept).

| Case | Verdict now | What the case proves | Still missing (owner) |
|---|---|---|---|
| GATE-02 | PASS (component) | A unique title without a code identifies and binds one course where the active mapping allows title identity, and does not bind where it does not; a shared title, a conflicting registration and an unmatched printed code each identify nothing, with no own-code or title fallback; the intake title binding refuses any page that prints a code | The same on the C1 identity operation after the cutover, and deployed receipts (QA) |

Still NOT-EVIDENCED or partial offline: GATE-03 (source join), MAINT-06 (lost apply, lease contention, partial publication), GATE-01 and GATE-05 on the mapping-version pointer, GATE-04 lock and stale callback, T04, T06 to T10, T12 to T14, T17 to T20. Next part: GATE-03.

**GATE-03 (source join), S1-Build's reading before building the case (read-only, live function sources, 24 Dec 16:45).** The required controls against the reasons today's routes give: domestic → `DOMESTIC_VIEW_SELECTED` (`d74_intake_proofs_v1` and `d74_deadline_central_proofs_v1`); wrong stream → `CENTRAL_ALTERNATE_DATES` (the course title matches `exclude_title_patterns`) or `CENTRAL_LEVEL_NOT_CONFIGURED` (level not in `include_levels`); edition-only → `TARGET_YEAR_UNPROVED`; deadline-only → `CENTRAL_TERM_MISMATCH` (terms not all matched, or not exactly one closing date). **Suspended has no specific reason**: a course with lifecycle `suspended` is not active, so the identity routes return no course and the row stops at the binding (`OFFICIAL_COURSE_BINDING_MISSING`) or is never formed. The next part builds the rolled-back case on these mappings and reports suspended as the one gap (a specific reason would be generic engine work under Untether-Equivalence, for COORD-S1 to confirm).
