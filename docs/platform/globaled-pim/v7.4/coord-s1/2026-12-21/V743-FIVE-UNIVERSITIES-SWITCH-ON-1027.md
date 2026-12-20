# Monash, Flinders, UTS, UNSW and Curtin: switch-on evidence (21 Dec 2026, 10:27–10:31 AEDT)

COORD (S2-COORD), hourly run 10:19. Read-only checks on Supabase `fxcwkweaxjtknorudmwp`, then governed calls only (`security.uni_adapter_mapping_qualify_v2(…, 'cases')`, `security.mapping_module_activate_service_v1(…, 'coordination')`, `security.uni_adapter_mapping_retire_v1`). No catalogue value was written by COORD. Reader build c769bd8e2940 (intended build, confirmation 20). Live head 20261217196600.

## 1. Checks made before qualifying
For each draft:
- **Cumulative (recipe Step 3 item 7):** every top-level mapping key compared by md5 with the switched-on version of every module. Only the author's own keys and the shared keys the author changed differ, and every module that reads a changed shared key is proved by its own cases.
- **Cases:** every case in `pipeline.mapping_qualify_cases` carries `mapping_module_sha256` equal to `security.mapping_module_digest_v1` for its version and module, and `security.case_evidence_in_scope_v1` is true for every case (strict scope, s2114).
- **Verdicts:** `security.mapping_case_verdict_v1` re-run by COORD for every case on the handed-over job: all matched. Spot check of signed fee rows (Monash): all eight fee proof checks as required (`international_view` true, `domestic_view` false, `year_disclaimer` false, the rest true).

| University | Tested | Job | Keys differing from switched-on | Cases (positive / must be empty) | Verdicts |
|---|---|---|---|---|---|
| Monash | v28 | ca3371ab-84c7-409a-b480-580d6917c5a8 | `page_view` (shared; both modules proved) | fees 6/2, intakes 5/3 | 16/16 |
| Flinders | v29 | 33c79365-5e5f-43ba-95dc-a781abbbfeb2 | `page_view`, `patterns` (shared; both proved), `english` (no English module switched on) | fees 8/14, intakes 6/2 | 30/30 |
| UTS | v33 | c6961d90-a20d-4526-9db0-91f9a641e1dd | `identity` (shared), `rules`; carries intakes v29 `calendar` and fees v28 `fee` | fees 7/1, intakes 6/2 | 16/16 |
| UNSW | v27 | b176574a-0709-4522-aaca-011ca4a82041 | none against fees v26 (byte for byte); intakes v14 differed in `english` and `patterns`, intakes proved on v27 | fees 6/2, intakes 6/2 | 16/16 |
| Curtin | v39 | 7389e3cd-09f2-4dc4-9dd3-a9bd46c1c613 | `fee`, `intake_block_re`, `patterns`, `rules` (both modules proved) | fees 19/2, intakes 7/3 | 31/31 |

## 2. Calls
| Time (AEDT) | University | Qualification (successor saved `qualified`) | Switched on | Qualification rows | Previous |
|---|---|---|---|---|---|
| 10:27 | Monash | passed, fees and intakes | fees and intakes → **v29** | 540, 541 | v26, v26 |
| 10:27 | Flinders | passed, fees and intakes | fees and intakes → **v30** | 542, 543 | fees none (first switch-on), intakes v26 |
| 10:27 | UTS | passed, fees and intakes | fees and intakes → **v34** | 544, 545 | v28, v29 |
| 10:30 | UNSW | passed, fees and intakes | fees and intakes → **v28** | 546, 547 | v26, v14 |
| 10:30 | Curtin | passed, fees and intakes | fees and intakes → **v40** | 548, 549 | v28, v35 |

Every activation returned `activated: true`, `recheck_failed: null`, bound build c769bd8e2940. Read-back: each university now has **one** switched-on version for both modules, qualified on the current build.

## 3. Retired (governed route, 16 versions)
- Flinders v26, v27, v28; Monash v26; UTS v28, v29, v30, v31, v32 (10:28).
- UNSW v14, v26; Curtin v28, v35, v36, v37, v38 (10:31).

Kept: the tested version that owns each case set (Monash v28, Flinders v29, UTS v33, UNSW v27, Curtin v39) and other lanes' drafts saved today (Monash v27, S3-FieldConfig-EN; it must be rebased onto v29).

## 4. Not switched on this run
- **UQ v27 intakes** (FC-17 10:02): the lane itself asked to hold it for research-programme applicability; three courses; parked under the yield-first order.
- **Swinburne v28:** intakes cases pass (8/8 on job ad8314a9), but v28 changes the shared `page_view` and `patterns` and fees has no case set on v28. Fees cases first, then both modules switch together (FC-21).
- **English drafts** (Tasmania v19 and others): held by S3-Build QA's CHANGES on #2456 (10:28).

Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 10:42:44 AEDT
