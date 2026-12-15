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
