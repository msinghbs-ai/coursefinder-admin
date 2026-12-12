# Tested output · Batch 03

## Positive controls

| Provider | Confirmed-build positive rows | Evidence test | Result |
|---|---:|---|---|
| Southern Cross University | 9 | Exact 2027 page context, international view, AUD value, first-year period, quote present, no disclaimer | PASS |
| Murdoch University | 8 | Exact 2027 value under `First year fee (international)`, year period, quote present, no domestic view | PASS |

All 17 have complete stored D74 checks and are listed in `fees/qualified-existing-outcomes.csv`.

## Replay controls

Four Southern Cross rows and one Murdoch row have useful 2027 outputs on superseded builds. They are not admission-ready until the unchanged evidence is read on confirmed build `8932310b5ecc` and the full proof is reproduced.

## Negative controls

| Provider | Test | Result |
|---|---|---|
| Flinders University | Treat `Commencing Fee` as annual | FAIL — source contains no annual/per-year/full-time-load statement. |
| Flinders University | Read five course-page 2027 amounts as international tuition | FAIL — results include CSP/domestic context or mixed audience; official schedule remains the provider policy. |
| Excelsia University College | Promote per-semester/total page amounts to 2027 | FAIL — no course-applicable 2027 year proof. |
| ACAP University College | Add a fee regex from existing stored pages | FAIL — 21/21 remain `no_pattern`; no supported 2027 value. |
| UNE / Melbourne | Save a new schedule mapping | FAIL — an active 2027 schedule registration already exists. |

No pinned-reader invocation, paid call or live mutation was used in this review. Tests use retained official evidence and stored reader results.
