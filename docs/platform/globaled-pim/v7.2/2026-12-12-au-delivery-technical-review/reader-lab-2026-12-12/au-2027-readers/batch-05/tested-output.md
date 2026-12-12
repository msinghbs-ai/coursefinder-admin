# Tested output · Batch 05

Tests ran offline against the real Pilot `d74-proof.ts` blob SHA `4127d3fb279b560d1857a48c54e11eda9e565ed3`. Database observations used read-only SQL against project `fxcwkweaxjtknorudmwp`; no function that mutates state was called.

## UQ fee disclaimer

| Check | Current | Trial | Result |
|---|---:|---:|---|
| Active international UQ courses with a bound stored page and page-text result | 365 | 365 | Same cohort; sampled 13 Dec 2026, 08:02 AEDT. |
| Pages matching `Fee information for 2027 is not yet available` | 180 | 2 | 178 contain an explicit target-year international annual fee block and no longer match the trial disclaimer. |
| Explicit target-year block plus current disclaimer | 178 | 0 incorrectly retained | All 178 classified as intended by SQL and portable-reader tests. |
| Genuine disclaimer-only copies | 2 | 2 | Negative controls stay held. |
| False holds / false releases in the 365-page classification | 178 / 0 | 0 / 0 | Trial meets this bounded rule objective. |
| Older-only rows with every other tested fee check true | 5 | 5 | `year_disclaimer` changes true → false only. |
| Canonical admissions | 0 | 0 | Independent UQ hold remains active. |

The five positive cases preserve exact evidence IDs, content hashes, source URLs, registration codes, amounts, reader build and job IDs in [cases.csv](uq/cases.csv). Minimal offline fragments reproduce only the relevant stored phrases; they are not page dumps. The test asserts that all non-disclaimer `feeChecks` outcomes remain equal.

The two negative controls are:

- 121790C — evidence `c33e5b4d-f42d-47d6-acb2-c8fb0a2c0210`, SHA-256 `5092cbc694a72849d404e4176c4c701cb7864627c32cfa33de80d40e7c5cb8ed`.
- 121791B — evidence `1c6b92d8-ce60-4d19-aa02-b4b4abfa89bc`, SHA-256 `850fa47c4f150c9d3f0c5043c4751f3c490d26b3db41bc2da58818f806cb7dfe`.

## Distinct priority screen

| Provider | Older-only | Bound | Exact/later canonical | Outcome |
|---|---:|---:|---:|---|
| Deakin | 7 | 7 | 208 | Hold: page identity conflict/no identity/year conflict; schedule preview absent. |
| UQ | 7 | 7 | 309 | Five proof corrections; two unchanged holds. |
| Curtin | 5 | 5 | 267 | Hold: target registration not proved by the active reader. |
| Torrens | 3 | 3 | 0 | Hold: no target-year fee pattern. |
| ACU | 2 | 1 | 112 | Hold: schedule qualification required; bound page has no fee. |
| Griffith | 1 | 1 | 258 | Hold: domestic view. |
| Canberra | 1 | 1 | 42 | Hold: no fee pattern. |
| VU Sydney/Brisbane | 1 | 1 | 10 | Hold: no target-year match. |

There is no whole-cohort close-out. The next bounded pass should move to distinct unreviewed provider-field pairs for AER, English, intakes, explicit deadlines, scholarships and official course links, while reopening these tuition rows only after a material dependency change.
