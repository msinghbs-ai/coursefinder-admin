# Batch 29 — Murdoch 2027 tuition candidate held after writer conflict

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `cb4458bf889f3f2ead8955828b4b81ae5ea422d1`  
**Pilot baseline:** `ad8825b803c9b626544231c7f3a4302e9debe05d`  
**Pinned reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The current official Murdoch University international course page for CRICOS `089239G`, Master of Biosecurity, produced one exact `ROW_VERIFIED` 2027 annual tuition candidate of A$46,920. The stored result says `international_view=true`, `fee_period=year`, and explicitly includes 2027 in `fee_years`. Evidence `24454d21-1931-486b-b17c-1e30cf656c82` has SHA-256 `db5b646c02011c51ca28c47f92b9eeaa6a8b47be70ff9fea72e8e6c50cff9e7a` and official URL `https://www.murdoch.edu.au/course/postgraduate/m1248?studentType=international`.

No writer route is released. An authorised integration-lane batch already attempted this exact job/evidence/course/hash at 00:11:42 UTC on 15 December and completed with `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`, no receipt and no 2027 fee. Repeating it would overlap an already-tried input.

Three additional controls independently keep the row held:

- pending Layer 4 item `4fa26dfe-4673-4ea9-b77d-122771c12331` for `provider_current_tuition`;
- the exact CRICOS registration row is marked active but has `valid_to=2026-11-17`, so it does not prove current registration on 15 December 2026;
- the reader manifest pins qualified mapping v30 (`fa753530...252f4c`), while the sole active mapping is v24 (`2b615d03...cb664`). `d74_job_mapping_qualified_v1` returns true, but the mapping states are not identical and must not be silently broadened.

SS-Programme-Control did not invoke `security.d74_fee_batch_v1` or any other mutating service.

## Positive and negative tests

`security.d74_fee_proofs_v2(provider, job, 2027)` returns five rows for the completed Murdoch job:

| Proof result | Rows | Treatment |
|---|---:|---|
| `ROW_VERIFIED` | 1 | Candidate retained as a held exact row; no writer handover |
| `FIELD_ALREADY_FILLED` | 4 | Negative controls; no replacement or duplicate |

The same job's intake proof returns 20 `FIELD_ALREADY_FILLED` rows and nine `TARGET_YEAR_UNPROVED` rows. No intake route is drafted.

The target course currently has a 2026 annual international tuition row of A$44,560 and no active 2027 `provider_current_tuition` row. The candidate does not supersede or alter the 2026 row.

## Before and after

| Measure | Before | After this docs-only review |
|---|---:|---:|
| Murdoch active international courses | 267 | 267 |
| Courses with active 2027 international provider-current tuition | 133 | 133 |
| Courses missing active 2027 international provider-current tuition | 134 | 134 |
| Master of Biosecurity active 2027 tuition rows | 0 | 0 |
| Live admissions made by SS-Programme-Control | 0 | 0 |

## Contract pins

- Provider: Murdoch University, `fbe38fea-5f2c-4946-9097-1de27ea0940f`; active provider CRICOS registration `00125J`.
- Provider-registration evidence: `2fb1aa42-171a-432b-b6aa-715083a2a5f2`; SHA-256 `110ecc9cfee5ae995156c617eb0956ab3dadba3a683181d08bf6cb4299e8dc8f`.
- Course: `3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d`; CRICOS `089239G`; exact registration evidence `34c854d4-832d-44db-b1fd-eb45a921086b`; SHA-256 `022074989379dd274c86ec396844c0220e603f15552e1f329f981ba2367bfe17`; `valid_to=2026-11-17`.
- Reader job: `4a5f994e-3d08-47c8-b942-4b9a48de5c13`, completed 11/11 with zero failures.
- Result settings SHA-256: `436ff0e23f046a1db31cde81007f8780a31b2df9b1bdf8d8e8e3dabebf2389cf`.
- Manifest settings SHA-256: `3e6e4373f2e0bf90c4eb73f569151bff908a853a67745e38294585fcfe5b4563`.
- Manifest qualified mapping v30 SHA-256: `fa753530afaef701d85dc0a9c8d5b0373a98d1d7a4d7d1e3fdc94e3695252f4c`.
- Sole active mapping v24 SHA-256: `2b615d031ec9595f490231f970a163eaa19188206576dc95483b23770efcb664`.
- Active rules SHA-256: `dc6de74ca2417f75b645f929b96b6716107748b14d097ae096c46d69979c86ff`.
- `d74_write_stop_v1(provider, 'fees', 2027)` returned null.
- Fee proof definition MD5: `9821774fc27288d3752f1f5072a3b3a5`.
- Fee writer definition MD5: `a7a146b8d41c3eb4338b3bc73b1d811f`.
- Exact prior disposition: batch `23340147-ab6d-4ed5-b6e0-a3d8a378a239`, `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`, no receipt.

## Other distinct pairs screened

- University of Wollongong: six fee rows failed `FEE_BASIS_CONFLICT`, two were already filled; all eight English rows failed `IELTS_OVERALL_UNPROVED`; all 15 intake rows were already filled.
- SAE University College: fees and English were already filled; 30 intake rows require `RULE_B_APPROVED_CALENDAR_REQUIRED`, which is outside this lane.
- University of Southern Queensland, CQU, Federation, Sydney and Moore: current proof outputs were filled or failed exact-binding controls.
- University of New England: 19 deadline positives repeat the already-delivered deadline route and are not redelivered.

## Admission reconciliation

Three new authorised-lane receipts in two course groups appeared after the Batch 28 watermark:

- Murdoch receipt `272691`: intake for CRICOS `098366D`, Master of Teaching (Secondary), at `2026-12-15 00:10:37.454824+00`;
- CQU receipts `272861` and `272862`: intakes for CRICOS `083579C`, Bachelor of Science (Psychology), at `2026-12-15 00:15:25.539638+00`.

These are external authorised-lane admissions, not admissions made by SS-Programme-Control.

Deakin receipts `150001`–`150005` acquired a later readback timestamp but are the same five admissions already reported in Batch 27, so they are excluded rather than double-counted.

## Claude handover

Do not replay the Murdoch fee writer from this batch. Preserve the exact candidate and wait for all of the following to change through authorised lanes: a current exact CRICOS registration proof, resolution of the pending tuition review, reconciliation of qualified mapping v30 with the active mapping, and a diagnosed writer conflict with a newly eligible retry. Then re-run the exact proof and protection/receipt checks before considering a new bounded handover.

Move next to a distinct provider-field pair. Do not reopen Wollongong, SAE, UNE deadlines or the already-filled cohorts unless an evidence hash, mapping, rules, registration, protection or receipt dependency changes.
