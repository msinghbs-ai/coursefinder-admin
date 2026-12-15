# Decision E, stage 2 (interim): run 93dd62bd, the 435 university courses

S2-L1, PC-V74-PARALLEL-01. Records only. **Not final.**

**Sources:**
- S1-Build CRICOS post-checks, 15 Dec 2026 18:27:57 AEDT (`S1-BUILD-TO-COORD-S1.md`, Admin #2562);
- COORD-S1 18:01–18:43 signed screens;
- S2-L1 stage 1 (#2550).

S2-L1 ran no SQL.

## Why aggregate evidence covers these 435

- The 435 are the university rows of S2-L1.csv: "Verify absence", "Departure held", plan `93dd62bd`.
- The fixed international cohort fell by exactly 435 (12,065 → 11,630) when the plan applied.
- The retired set is the plan's 1,041 (md5 `5c38b798…`).

**Limit:** S2-L1 has no per-UUID list of the 1,041. Subset membership is therefore shown by the exact count match, not by a key join. The `l1:decision-e-postcheck` export (#2539, sha256 `60324ed6…`) would make it key-exact.

## Results by check (updated 19:10 AEDT; first draft 18:48)

| Check (per `decision_e_check.py`) | Evidence | Result for the 435 |
|---|---|---|
| `lifecycle` = inactive | S1-Build (c): all 1,041 courses inactive | **PASS** (aggregate) |
| `cricos_registration` = inactive | S1-Build (c): all 1,041 registrations inactive | **PASS** (aggregate) |
| `retirement_run` = 93dd62bd | S1-Build (a): plan applied 17:48:50–17:50:52; audit 277550/277551; (b) md5 match | **PASS** (aggregate) |
| `evidence_rows` kept | S1-Build R5: 1,041 course rows kept, 1,220 evidence rows kept; active fee 3,292 and intake 590 rows kept as history | **PASS** (aggregate; per-key before/after counts not supplied) |
| `search` = removed | 18:48 draft: 928 search documents on retired courses. **19:0x: S1-Build #2574: 0 search documents on the 1,041** (first refresh after `s1961` finished in 183 s, 12 requests drained; no setting change). COORD-S1 19:01 signed Courses screen: retired 120231J and 083292G return 0 rows (083292G, VU, is one of the 435); control 029254F returns 1 | **PASS** (aggregate; screen-checked on 1 of the 435) |
| `website_v3`, `zoho_v3` = excluded | S1-Build #2574 R2: the 5-course sample returns `NOT_FOUND` from `public.website_v3_course` and `public.zoho_v3_course`; positive control CSU 029254F is returned by both. **2 of the sample are in the 435:** VU 083292G (`00c7834d-b728-4de1-8a12-82ce0ed63822`) and UTS 079556M (`01005b48-0c6a-4a76-bfea-4b285bb9f903`). Independent QA pending | **PASS on sample** (2 of 435). The other 433 are not individually read back |
| `open_enrichment_items` = 0 | S1-Build R4 across the 1,041: not_lacking 44, already_filled 2, judged 50, held 3. COORD-S1 19:01: R4 **pass**, with judged keys held `COURSE_INACTIVE` **by slot 1 on deployment** (Pilot PR #2266, not yet deployed) | **PENDING slot 1 deployment.** University subset not split |

**Interim verdict (19:10):**
- **6 of 7 checks pass:** 5 in aggregate, consumers on a sample that includes 2 of the 435.
- **Enrichment demand:** pending slot 1 deployment.
- **The search P0 is closed** (S1-Build #2574; COORD-S1 19:01).

Retirements stay reported apart from enrichment gains (0).

## What closes stage 2

1. ~~Search limit~~: **not needed**. R3 closed at 0.
2. **S1-Build:** the `l1:decision-e-postcheck` export (435 keys, #2539) for a per-key read-back of all 435 (consumers, search, open items, evidence counts).
3. **Slot 1 (Pilot #2266) deployed:** judged keys on retired courses held `COURSE_INACTIVE`. Then open items = 0 per key.
4. **S2-L1:** run `decision_e_check.py` on the export and publish PASS / FAIL / UNKNOWN per key.

## Update 21:30 AEDT: S1-Build R5 aggregate (#2676) reconciled by S2-L1

S1-Build's `PART-2B-2-R5-POSTCHECK.md` (read about 21:14) was checked against S2-L1's own files.

**Key set:**
- S2-L1 independently recomputes md5 `3e45e1dfbd3c59a3363634ca8fbb369f` of the sorted, comma-joined 435 UUIDs. It equals S1-Build's figure.
- `DECISION-E-EXPECTED-435.csv` holds exactly these 435 keys.
- QA's three samples (083292G, 079556M, 085208C) are in the set.

**Pass values:** S1-Build's pass value matches S2-L1's expected value on every column.

| Column | S2-L1 expected (all 435) | S1-Build aggregate |
|---|---|---|
| lifecycle | inactive | 435/435 |
| cricos_registration | inactive | 435/435 |
| retirement_run | 93dd62bd | 435/435 (applied: 1,041 retired, 1,042 departed, 0 reactivated) |
| search | removed after refresh | 435/435 |
| open enrichment items | none open | **435/435** (states ready, claimed or waiting_proof). **This was the open 7th check at 19:10; it now passes** |
| history | evidence kept (count unchanged) | 435/435, 427 → 427 rows |
| website_v3 / zoho_v3 | excluded | per code for 18 of the 435 (the 16 feedback codes plus 083292G and 079556M), all NOT_FOUND on both (#2653, QA PASS #2680). **The other 417 are not yet read** |

**Status:** all database checks pass for all 435, so **7 of 7 checks pass at aggregate.**

The consumer columns are per-key for 18 of 435 only. **The final per-key verdict waits on the 435-row OBSERVED file** (S1-Build, 16 Dec 07:00), run through `decision_e_check.py`. Until then Decision E is **aggregate PASS, per-key PENDING**, and no gain is counted.

**Note on the 7th check:** the open-items check now passes without slot 1 deployed. The `COURSE_INACTIVE` hold in slot 1 is still needed to stop **new** items for retired courses. That is a regression control, not a post-state check: QA's R8/T02 acceptance should include a retired key with no new ready item after the next demand tick.

## Final verdict (16 Dec 2026, 08:30 AEDT): Decision E PASS (post-state and regression)

| Part | Evidence | Verdict |
|---|---|---|
| Post-state, 435 keys | `decision_e_check.py` on S1-Build `R5-OBSERVED-435.csv` (md5 `140539f3…`): 435 PASS, 0 FAIL/UNKNOWN/MISSING, 0 extra; QA #2711 reproduced | **PASS** |
| Regression hold active | `COURSE_INACTIVE` intake holds 0 → 50 after slot 1 deploy `8c01f29b6` (S1-Build #2911) | **PASS** |
| No new demand on inactive courses (L1-c) | S1-Build #3068, read 08:13:51 AEDT over 9,716 non-active courses, since 02:34. D74 ready = 0; D74 admitted = 0; D74 ready now = 0; bulk writes = 0; write receipts naming an inactive course = 0 of 68 | **PASS** (0) |

**Decision E: PASS.**
- **Not a data gain.** The 435 retirements and the denominator change (12,065 → 11,630) are reported separately.
- **Outside Decision E, still open:**
  - R8 capture/link **selection** fence (39 retired-only + 3 shared refused requests at \$0; shared-fence proposal #2703; named approval);
  - historical fee/intake/evidence **retention lineage** for T02 (QA, S3-Build-Registers).
