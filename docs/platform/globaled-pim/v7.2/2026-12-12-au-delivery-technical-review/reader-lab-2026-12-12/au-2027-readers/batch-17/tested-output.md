# Tested output · Batch 17

The test is the read-only production proof surface on project `fxcwkweaxjtknorudmwp`, pinned to reader build `8932310b5ecc`. No writer, qualification, activation, capture, CI or paid call was invoked.

## SAE fee proof

`security.d74_fee_proofs_v2(provider, job, 2027)` returned:

| Result | Count | Meaning |
|---|---:|---|
| `ROW_SUPERSEDES` | 1 | Exact active CRICOS course; current 2027 international annual fee is A$27,960 and the current official course evidence reads A$29,640 for 2027. |
| `FIELD_ALREADY_FILLED` | 14 | The existing target row is already filled; no replacement is proposed. |

The positive row is CRICOS `105478M`. Its candidate evidence ID is `b8255b7c-41cd-482f-8e4e-bde041131438`, SHA-256 `24b9a39c...e868`. The exact source URL, current evidence ID/hash and service pins are in `cases.csv`. No quote or page body is copied.

## Configuration eligibility test

The proof result alone does not authorise a write:

| Precondition | Observed |
|---|---|
| Current intended reader build | `8932310b5ecc` |
| Job reader build | `8932310b5ecc` |
| Job mapping | v12, qualified |
| Active fee mapping | none |
| Fee-module writer | none |
| Fee-module qualification for v12 | none |
| Provider qualification build | `45a0b7eabcb9`, superseded |
| Job embedded rules SHA = current rules SHA | no |

The mapping activation service requires current-build, module-passed qualification. The read-only preconditions do not satisfy that contract, so neither activation nor the fee writer was invoked.

## Before / after

| Measure | Before | After this review | Net |
|---|---:|---:|---:|
| Active 2027 provider-current fee rows on the target course | 1 | 1 | 0 |
| Active amount | A$27,960 | A$27,960 | A$0 |
| Candidate amount held for requalification | A$29,640 | A$29,640 | A$0 |
| Canonical fee writes | 0 | 0 | 0 |
| New admissions | 0 | 0 | 0 |

## Negative controls

- Fourteen equal SAE rows returned `FIELD_ALREADY_FILLED`.
- Zero manual locks, open locked updates, open Layer 4 items and same-job fee receipts were found on the positive course.
- Those clear guards do not override the absent active fee mapping, absent fee-module qualification or rules drift.
