# Batch 18 tested output

All checks were read-only against Supabase project `fxcwkweaxjtknorudmwp`. No writer or mutating service was invoked.

## Real pinned reader replay

`security.d74_english_proofs_v2` was replayed for RMIT job `594674fc-c900-49ec-a672-64ddbb1658aa`, target year 2027.

| Proof result | Rows | Expected behaviour |
|---|---:|---|
| `ROW_SUPERSEDES` | 1 | Keep IELTS overall 6.5; replace the empty component object with R6/W6/S6/L6. |
| `FIELD_ALREADY_FILLED` | 50 | Refuse an update where the complete IELTS block is already active. |

Positive case `RMIT-EN-P1` and two representative negative cases are in `cases.csv`. The positive output is bound to the exact active CRICOS course, official stored evidence and international view. No default, domestic value, alternative English test or inferred score is introduced.

## Before and projected after

| Target | Current | Projected after authorised writer | This batch |
|---|---|---|---|
| Active IELTS row count | 1 | 1 | unchanged |
| Overall score | 6.5 | 6.5 | unchanged |
| Complete four-component block | 0 | 1 | review route only |
| Canonical admissions | — | — | 0 |

The active IELTS row is `588e2b08-6f51-476b-bef7-551db8b24b76`. PTE and TOEFL rows on the same course are outside the candidate and remain untouched.

## Guards

- one active RMIT mapping: v20, exact mapping hash matched the job manifest;
- active rules hash matched the pinned result;
- active CRICOS registration `110996B` and `open_to_international=true`;
- zero matching manual locks, open locked updates, open Layer 4 items or same-job English receipts;
- batches 01–17 contain no prior RMIT English route;
- the current evidence and candidate evidence IDs/hashes differ and are recorded in `config-deltas.json`.

## Priority and cohort screen

- **ANU tuition:** eight new jobs on qualified mapping v17 returned 276 `FIELD_ALREADY_FILLED` and one `ROW_VERIFIED`; zero `ROW_SUPERSEDES`.
- **Wollongong tuition:** three jobs on active mapping v27 returned 15 `FIELD_ALREADY_FILLED` and 46 `FEE_BASIS_CONFLICT`; no fee delta is proposed.
- **Other active fee reads checked:** no ready `ROW_SUPERSEDES` result was found.
- **Adelaide English:** fresh output was excluded because Batch 16 already delivered this provider-field pair; reconcile integration receipts and the previous candidate set before considering the expansion.

## No mutation

No deployment, activation, canonical write, Layer 4 action, paid acquisition, schedule change, CI run or external message was performed.
