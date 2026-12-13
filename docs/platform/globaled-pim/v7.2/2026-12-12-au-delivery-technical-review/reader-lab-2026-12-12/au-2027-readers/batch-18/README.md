# AU 2027 readers — Batch 18

**Role:** SS-Programme-Control  
**Date:** 14 December 2026 (AEDT)  
**Target edition:** 2027  
**Baseline:** `bbdc57dce684f45f8dcf3ba206c176f67c64fd24`  
**Outcome:** one bounded RMIT English route is ready for the authorised integration lane; no live write was made.

## Material result

The latest current-mapping RMIT read exposes one service-compatible 2027 IELTS replacement through the real D74 proof function. CRICOS `110996B`, Bachelor of Engineering (Aerospace Engineering) (Honours), retains its active IELTS overall score of 6.5 and adds the four explicit component minima of 6.0 from the current official international course view.

The proof returns `ROW_SUPERSEDES`. Fifty other RMIT rows in the same job return `FIELD_ALREADY_FILLED` and are negative controls. The target has an active CRICOS registration, is open to international students, has no matching manual lock, locked update, open Layer 4 item or same-job English receipt, and uses the sole active RMIT mapping v20.

| Measure | Before | Projected after authorised route |
|---|---:|---:|
| Active IELTS rows for CRICOS `110996B` | 1 | 1 |
| Rows with all four component minima | 0 | 1 |
| Candidate overall score | 6.5 | 6.5 |
| Live rows changed by this batch | 0 | 0 |

## Pins

- Reader build: `8932310b5ecc`
- Job: `594674fc-c900-49ec-a672-64ddbb1658aa`
- Active mapping: v20, `c2f1410055b10b0a24cabef84024953acd0a3c0e16616c5e04108a4e5e2946b2`
- Active rules: `b542134cf33a9e4e750d40636000a14c204040281d70e6779d5f4f6412d0b30f`
- Evidence: `75ee0074-bced-469c-838d-7226a689e83d`, `099b1b9da13d93fb7ce21595441b931ee0ddf40c2bc08592fc94596e09d24df0`
- Official URL: `https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bh078`
- Audience proof: the pinned result records `international_view=true`; no domestic value or provider default is proposed.

## Priority recheck

The fresh ANU qualified mapping v17 fee reads were replayed because ANU was a priority pre-2027-only tuition provider. Across eight jobs the real fee proof returned 276 `FIELD_ALREADY_FILLED` controls and one `ROW_VERIFIED`; there is no fee replacement to draft. Wollongong's active v27 reads remain held: 46 fee rows return `FEE_BASIS_CONFLICT` and 15 are already filled.

Adelaide's fresh English job was not redelivered. Batch 16 already delivered that provider-field route; the new evidence expansion must first be reconciled against any integration receipts and the previously delivered set.

## Authorised lane only

Claude/S1-Build may recheck every pin and guard and, only if unchanged, invoke `security.d74_english_batch_v1` for the single RMIT row. This folder does not authorise activation, deployment or a canonical write. It contains no raw page, quote or secret.

New admissions: **0**.
