# Batch 19 tested output

All checks were read-only against Supabase project `fxcwkweaxjtknorudmwp`. No writer or mutating service was invoked.

## Real pinned reader replay

`security.d74_english_proofs_v2` was replayed for two Southern Cross jobs under the same active mapping and settings pins.

| Result | Job `17dae05b…` | Job `3f7310c6…` | Total |
|---|---:|---:|---:|
| `ROW_SUPERSEDES` | 1 | 4 | 5 |
| `FIELD_ALREADY_FILLED` | 2 | 0 | 2 |
| `IELTS_BLOCK_INCOMPLETE` | 15 | 45 | 60 |

The five positives and two complete negative controls are in `cases.csv`. The 60 incomplete blocks fail closed and contribute no inferred component or score.

## Before and projected after

| Measure | Current | Projected after authorised routes | This batch |
|---|---:|---:|---:|
| Active IELTS rows on the five courses | 5 | 5 | 0 live changes |
| Complete component blocks | 0 | 5 | review route only |
| Overall scores preserved | 4 | 4 | exact |
| Course-specific overall corrections | 0 | 1 | `120526E`: 5.5 to 7.0 |
| Canonical admissions | — | — | 0 |

The `120526E` change is bounded to its exact active CRICOS course and current official international page. No other course inherits it.

## Evidence and guards

- all current and candidate evidence IDs, hashes and URLs are recorded in `config-deltas.json`;
- each candidate result records `international_view=true`; the older active row evidence has no stored audience signal;
- all five courses are active, open to international students and have active exact CRICOS registrations;
- sole active mapping v23 matches both manifests and the live mapping hash;
- active rules and both settings hashes match the result contract;
- zero matching manual locks, open locked updates, open Layer 4 items or same-job receipts;
- batches 01–18 contain Southern Cross fee work but no Southern Cross English route.

## Priority screen

- **Newcastle fees:** 89 fresh qualified-v51 rows returned `TARGET_YEAR_UNPROVED`; zero replacement.
- **Deakin intakes:** five fresh active-v19 rows were already filled; zero replacement.
- **CSU intakes:** 12 rows were already filled and four had no proved 2027 applicability under qualified v15; zero replacement.

## No mutation

No deployment, activation, canonical write, Layer 4 action, paid acquisition, schedule change, CI run or external message was performed.
