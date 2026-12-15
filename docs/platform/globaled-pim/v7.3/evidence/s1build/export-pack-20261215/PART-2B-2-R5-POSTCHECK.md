# Part 2b-2, R5: Decision E post-check for `l1:decision-e-postcheck` (435 keys)

Read-only, live project, 15 Dec 2026 about 21:14 AEDT. No capture, no spend, no change.

## Key set

- **Keys:** the 435 course UUIDs of `l1:decision-e-postcheck` in `v7.4/evidence/s2-l1/2026-12-15/S2-L1-PART2-REQUEST-MANIFEST.json`.
- **Manifest digest:** recomputed by S2-L1's key algorithm, sha256 `60324ed63a78f075791ee85a80b60166243bf663f7cb1d619862cf5817d9afbb`. This equals the manifest.
- **Transcription check:** md5 of the sorted, comma-joined UUIDs is `3e45e1dfbd3c59a3363634ca8fbb369f`. The database side and the file side give the same value.

## Results against the `decision_e_check.py` columns (#2518)

| Column | How it was read | Pass value | Keys passing |
|---|---|---|---|
| lifecycle | `catalogue.courses.lifecycle_status` | inactive | **435 / 435** |
| cricos_registration | `catalogue.course_registrations` (scheme cricos): any active row means active | inactive | **435 / 435** |
| retirement_run | the course's CRICOS code is in `pipeline.layer1_run_plans.departed_keys` of run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a` (status applied: retired 1,041, departed 1,042, reactivated 0) | 93dd62bd | **435 / 435** |
| search | no row in `search.course_documents` | removed | **435 / 435** |
| open_enrichment_items | `pipeline.admit_ready_items` in states ready, claimed or waiting_proof | 0 | **435 / 435** |
| evidence_rows_before → after | `pipeline.evidence_artifacts` rows for the course created before the approval (17:48:50 AEDT) → all rows now | after ≥ before | **435 / 435** (427 → 427; nothing removed) |
| website_v3 / zoho_v3 | consumer functions read by CRICOS code | excluded | 21 codes read per code in [`R2-CONSUMER-READBACK.csv`](R2-CONSUMER-READBACK.csv), all NOT_FOUND. **Not yet read for all 435** (see below) |

**Exceptions: none.** Every key passes every column read.

**Samples QA asked for:**

| Code | Course UUID | Evidence rows before → after |
|---|---|---|
| 083292G | `00c7834d-b728-4de1-8a12-82ce0ed63822` | 0 → 0 |
| 079556M | `01005b48-0c6a-4a76-bfea-4b285bb9f903` | 1 → 1 |
| 085208C | `0f38a693-02ea-4f7d-8c7f-52f829924565` | 0 → 0 |

All three are inactive, registration inactive, in run 93dd62bd, removed from search and have 0 open items.

## Not in this file

- **The per-key OBSERVED.csv** for `decision_e_check.py` (435 rows), including the per-key Website v3 and Zoho v3 columns.
  - The aggregate above is computed over the exact key set.
  - The per-key file needs an export path that writes rows directly to a file, not through this chat. The existing rolled-back probe run (workflow `db-migration-dry-run`, probe output) gives that.
  - Owner: S1-Build. Due: 16 Dec 07:00 AEDT.
- **Fee and intake history row counts per key** (the 3,292 active fee and 590 intake historical rows reported in #2562) are not re-counted here. They come with the same export.
