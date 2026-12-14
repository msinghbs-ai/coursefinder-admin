# Tested output — Batch 21

The test surface is the read-only production proof contract on project `fxcwkweaxjtknorudmwp`, pinned to fields reader `8932310b5ecc`. No writer, qualification, activation, capture, CI or paid call was invoked.

## CSU intake proof

Candidate job `fb5a7170-4c41-4627-a306-d0dbff4f0e93` on qualified mapping v15 returned:

| Proof reason | Count | Interpretation |
|---|---:|---|
| `ROW_SUPERSEDES` | 1 | Session 1, 28 February 2027, from the 3 December evidence artefact |
| `FIELD_ALREADY_FILLED` | 1 | Same dated value under the date label; negative control |
| `TARGET_YEAR_UNPROVED` | 1 | Unscoped session-number fragment; correctly refused |

The positive proof is not eligible for integration. The active canonical Session 1 row is 1 March 2027 and cites a newer capture of the same official course URL.

## Evidence-order control

| Evidence | Captured AEDT | Start date read | Proof on current state |
|---|---|---|---|
| Candidate `ea1aec98...49e8` / `5b8c2071...65b` | 3 Dec 2026 09:54 | 28 Feb 2027 | `ROW_SUPERSEDES` |
| Current `2b981679...880b` / `6dd14896...8f5` | 12 Dec 2026 02:13 | 1 Mar 2027 | `FIELD_ALREADY_FILLED` |

The candidate capture precedes the current evidence by 8 days 16 hours. A capture year or a proof reason cannot override evidence succession. The later official evidence and active row remain authoritative for this bounded review.

## Mapping and rule controls

| Control | Result |
|---|---|
| Candidate job mapping | qualified v15, `be56e2ec...d20646` |
| Qualification build | current intended build `8932310b5ecc` |
| Qualification sample | 73/73 rows; 17/17 intake pages; fees and intakes named passed |
| Active intake mapping | v11, `0dfd11b5...78b6d6` |
| Job/current rules SHA | equal, `cad68c91...32b39e` |
| Registration / international-open | pass / pass |
| Locks / open updates / open Layer 4 / candidate receipts | 0 / 0 / 0 / 0 |

These controls show that stale evidence, not missing identity or a rules mismatch, is the decisive blocker. Qualification and an otherwise callable activation service do not authorise regression to an older artefact.

## Before and after

| Measure | Before | After this review | Delta |
|---|---:|---:|---:|
| Active 2027 dated intakes for `120702E` | 1 | 1 | 0 |
| Active Session 1 date | 1 Mar 2027 | 1 Mar 2027 | unchanged |
| Mapping-module activation | v11 | v11 | 0 |
| Candidate rows admitted | 0 | 0 | 0 |
| New canonical admissions | 0 | 0 | 0 |

## Bounded negative screen

- Active mapping: RMIT, Federation, Western Sydney, UWA, Wollongong, Canberra and Alphacrucis produced no `ROW_SUPERSEDES` route suitable for integration.
- Qualified mapping: ANU, CQU, Curtin, Sydney, Flinders and Murdoch produced filled rows or existing proof refusals only.
- SAE repeated the already-recorded Batch 17 fee hold; no material dependency changed.

The writer and mapping activation functions were deliberately not called.
