# Fee reader switch-on evidence, 21 Dec 2026 07:23 AEDT (COORD-S1)

Four fee readers were switched on by COORD-S1 at 07:23 AEDT with `security.mapping_module_activate_service_v1(<provider>, 'fees', <version>, <reason>, 'coordination')`, after S1-Build's release 94 §1 (s2106, #2445) went live. Each switch-on re-checked every bound case against its own job with today's rules (`recheck_failed: null`). This file is the per-case packet SS-Programme-Control asked for (PC-20261221-0616-R94). Read-only queries; no catalogue value was written.

## 1. Switch-on results (live, read back 07:24)

| University | Version on | Was | Qualification row | Job | Tested version | Cases | Positives | Must be empty | Module digest |
|---|---|---|---|---|---|---|---|---|---|
| Charles Sturt | fees v19 | none | 501 | 24a16429 | v18 | 8/8 | 6 | 2 | 43260969156147bfa3da963dc02ae00a |
| UNSW Sydney | fees v26 | v23 | 506 | 2ac032b8 | v25 | 8/8 | 6 | 2 | 7b806b38d347409467620e5ee6e11e0b |
| Melbourne | fees v59 | v30 | 507 | 1cf4bae3 | v59 | 8/8 | 7 | 1 | 7b806b38d347409467620e5ee6e11e0b |
| RMIT | fees v22 | v20 | 508 | fa6e1d2a | v21 | 8/8 | 6 | 2 | 6215f13ade518d128a23c45a4cf70f4d |

All four: bound build c769bd8e2940, intended build c769bd8e2940, confirmation 20 (confirmed 16 Dec 2026 23:39 AEDT). `READER-STATUS.sql` logic for the four at 07:24: fees `current`, intakes `current` (CSU v15, UNSW v14, Melbourne v56, RMIT v20, all unchanged).

## 2. Case scope under the strict rule (release 95 §2(b))
For all 32 cases: raw bound courses = active bound courses (no inactive binding anywhere), at most one bound course, and at most one active course named by the stored identity. `security.case_evidence_in_scope_v1` is true for all 32. So none of the four depends on the two-binding exception S1-Build asked about (release 96 §2).

## 3. Per-case typed proof (from `pipeline.reader_job_item_results`, field `fees`)
Every positive below has all eight checks present as JSON booleans: `quote_on_page`, `aud_value`, `international_view`, `target_year`, `period_allowed`, `basis_proved` = true; `domestic_view`, `year_disclaimer` = false. Output amount, period and year equal the case's expected values. Every must-be-empty case has no fee object in the output.

| University | Evidence (first 8) | Kind | Expected | Output amount / period / year |
|---|---|---|---|---|
| CSU | 132ff725 | positive | 37,600 year 2027 | 37,600 / year / 2027 |
| CSU | 7568c9fc | positive | 41,920 year 2027 | 41,920 / year / 2027 |
| CSU | bbe44469 | positive | 37,840 year 2027 | 37,840 / year / 2027 |
| CSU | db07db9a | positive | 18,600 year 2027 | 18,600 / year / 2027 |
| CSU | ea1aec98 | positive | 34,992 year 2027 | 34,992 / year / 2027 |
| CSU | f3a9fd05 | positive (unchanged control) | 35,280 year 2027 | 35,280 / year / 2027 |
| CSU | 4dc8bb38 | must be empty | none | none |
| CSU | c620935c | must be empty | none | none |
| UNSW | 83a79133 | positive | 32,500 first year 2027 | 32,500 / first_year / 2027 |
| UNSW | 95a1ad46 | positive | 65,000 first year 2027 | 65,000 / first_year / 2027 |
| UNSW | bcb4cf6d | positive | 62,500 first year 2027 | 62,500 / first_year / 2027 |
| UNSW | c9df6fb1 | positive | 55,000 first year 2027 | 55,000 / first_year / 2027 |
| UNSW | f513aee1 | positive | 59,500 first year 2027 | 59,500 / first_year / 2027 |
| UNSW | fd8e1eb9 | positive | 63,500 first year 2027 | 63,500 / first_year / 2027 |
| UNSW | 25704694 | must be empty | none | none |
| UNSW | 9f91bd71 | must be empty | none | none |
| Melbourne | 2dfc24ca | positive | 64,640 first year 2027 | 64,640 / first_year / 2027 |
| Melbourne | 3d768046 | positive | 50,720 first year 2027 | 50,720 / first_year / 2027 |
| Melbourne | 4d54738f | positive | 64,640 first year 2027 | 64,640 / first_year / 2027 |
| Melbourne | 5e8677fb | positive | 64,640 first year 2027 | 64,640 / first_year / 2027 |
| Melbourne | 6d85c9b5 | positive | 68,480 first year 2027 | 68,480 / first_year / 2027 |
| Melbourne | ae5f2b0d | positive | 61,600 first year 2027 | 61,600 / first_year / 2027 |
| Melbourne | faddd9b7 | positive | 59,424 first year 2027 | 59,424 / first_year / 2027 |
| Melbourne | 08874256 | must be empty | none | none |
| RMIT | 489b99be | positive | 48,960 year 2027 | 48,960 / year / 2027 |
| RMIT | 5bbde4df | positive | 41,280 year 2027 | 41,280 / year / 2027 |
| RMIT | 5bdcc19c | positive | 47,040 year 2027 | 47,040 / year / 2027 |
| RMIT | 666131ea | positive | 41,280 total 2027 | 41,280 / total / 2027 |
| RMIT | ba98965c | positive | 37,440 total 2027 | 37,440 / total / 2027 |
| RMIT | e9419777 | positive | 43,200 total 2027 | 43,200 / total / 2027 |
| RMIT | 4dd90e83 | must be empty | none | none |
| RMIT | d2799b3b | must be empty | none | none |

Totals: 25 positives × 8 checks = 200 typed checks, all as required; 7 must-be-empty cases, all empty. Fee bases kept as printed (annual, first year, whole course); nothing converted.

## 4. Older versions retired (one version per university and field, MANDATE-V743 §5)
`security.uni_adapter_mapping_retire_v1`, 07:25 AEDT, 113 versions, all returned `retired`:

| University | Retired | Kept, and why |
|---|---|---|
| Charles Sturt | 15 (v1–v17 not kept) | v7 (English pointer), v15 (intakes pointer), v18 (tested version; owns the case set of row 501) |
| UNSW Sydney | 22 (v1–v24 not kept) | v14 (intakes pointer), v23 (named in v26's `base_versions`), v25 (tested version; owns the case set of row 506) |
| Melbourne | 57 (v1–v58 not kept) | v56 (intakes pointer) |
| RMIT | 19 (v1–v19) | v20 (intakes pointer), v21 (tested version; owns the case set of row 508) |

No version with a module pointer, a `base_versions` dependency or a case set behind the active qualification was retired. No version above the new active one exists at these four.

Finished: 21 Dec 2026, 07:26 AEDT
