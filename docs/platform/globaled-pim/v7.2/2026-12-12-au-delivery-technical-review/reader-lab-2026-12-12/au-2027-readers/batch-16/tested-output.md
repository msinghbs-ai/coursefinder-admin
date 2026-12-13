# Tested output · Batch 16

The test is the read-only production proof surface on project `fxcwkweaxjtknorudmwp`, pinned to reader build `8932310b5ecc`. No batch writer, service mutation, capture, CI or paid call was invoked.

## Adelaide English positive test

`security.d74_english_proofs_v2(provider, job, 2027)` returned:

| Result | Count | Meaning |
|---|---:|---|
| `ROW_SUPERSEDES` | 27 | Exact active CRICOS course; current row has the same overall score and no component scores; current official course evidence supplies all four component minima. |
| `FIELD_ALREADY_FILLED` | 3 | The current row already has the same overall and all four component scores. No replacement is proposed. |

All 27 positive rows passed the function's exact course binding, official audience, target-edition, evidence-hash and complete-block checks. Scores are distributed as 21 × 6.5/6.0, five × 7.0/7.0 and one × 8.0/8.0. Individual exceptions are preserved; no provider default is inferred.

## Before / after review projection

| Measure | Before | After authorised existing route | Net |
|---|---:|---:|---:|
| Target active English rows | 27 | 27 | 0 |
| Target rows with empty component object | 27 | 0 | -27 |
| Target rows with four explicit component scores | 0 | 27 | +27 |
| Explicit component score cells | 0 | 108 | +108 |
| Overall scores changed | 0 | 0 | 0 |
| New canonical admissions | 0 | 0 | 0 |

The database remains at the **Before** state because this review did not invoke the writer.

## Negative and held tests

- The three complete Adelaide rows returned `FIELD_ALREADY_FILLED`, proving the route does not replace equal complete blocks.
- Curtin's single intake candidate returned `ROW_SUPERSEDES`, but the job mapping is qualified v31 while active is v28. It is excluded from the ready route.
- Deakin's single English candidate returned `ROW_SUPERSEDES`, but two mapping versions remain active. It is excluded from the ready route.
- The same-job receipt check returned zero for all three inspected provider-field jobs. A final receipt recheck is still required immediately before integration.

