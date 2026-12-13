# AU 2027 readers · Batch 16

**Role:** SS-Programme-Control  
**Prepared:** 14 December 2026 04:00 AEDT  
**Review baseline:** `40c9ee00aac7eb9f3c9eeffb11ee0f5aefc18d8c`  
**Pilot pin:** `d9a35920ff1466c3ad179665cfe750a2d089dce0`; fields reader `8932310b5ecc`

## Material result

Adelaide University's latest current-mapping read exposes 27 bounded 2027 IELTS replacements through the real D74 proof function. Every target already has one active overall-score row with an empty component object. The candidate retains that overall score and adds all four university-printed component minima. All 27 return `ROW_SUPERSEDES`; three already-complete rows are negative controls returning `FIELD_ALREADY_FILLED`.

No provider rule or mapping change is required. The existing governed English batch route is the only proposed integration path. This review did not invoke it.

| Check | Result |
|---|---:|
| Exact active CRICOS registrations | 27/27 |
| Current active English rows | 27/27 |
| Candidate four-component blocks | 27/27 |
| Same-job English receipts | 0 |
| Manual locks / open locked updates / open Layer 4 | 0 / 0 / 0 |
| New admissions | 0 |

The complete IDs and hashes are in [cases.csv](cases.csv). No page body is included.

## Holds

- **Curtin intake:** one 2027 `ROW_SUPERSEDES` result exists, but job `f8de7728-2602-4589-a002-f1b18cd4d9e4` used qualified mapping v31 while v28 remains active. Do not route the value until the authorised lane reconciles the mapping dependency.
- **Deakin English:** one 2027 `ROW_SUPERSEDES` result exists, but mapping v18 and v19 are both active. This is the same unresolved active-mapping class recorded earlier; no row is proposed.
- Earlier tuition priorities and CSU/Deakin older-only intake cases have no changed evidence, rule, registration, receipt or protection dependency and were not repeated.

## Files

- [config-deltas.json](config-deltas.json) — service-compatible existing-reader route and exact holds.
- [tested-output.md](tested-output.md) — positive and negative proof results and before/after counts.
- [cases.csv](cases.csv) — 27 bounded replacements with current and candidate evidence identifiers/hashes.
- [checks.sql](checks.sql) — read-only reproducibility queries.
- [COORD-S1.md](COORD-S1.md) — concise Claude handover.
- [CHECKPOINT.csv](CHECKPOINT.csv) — tried, held and next cursors.
- [ENGAGEMENT.md](ENGAGEMENT.md) — scope and no-write record.

All live activation and canonical writes remain with the authorised integration lane.

