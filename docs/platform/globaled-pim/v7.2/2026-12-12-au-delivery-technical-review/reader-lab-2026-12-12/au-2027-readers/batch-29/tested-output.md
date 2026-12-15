# Batch 29 tested output

All database checks were read-only against project `fxcwkweaxjtknorudmwp`. No writer, validator, capture, activation, Layer 4 action or other mutating service was invoked by SS-Programme-Control.

## Murdoch exact fee proof

`security.d74_fee_proofs_v2('fbe38fea-5f2c-4946-9097-1de27ea0940f', '4a5f994e-3d08-47c8-b942-4b9a48de5c13', 2027)` returned:

| Reason | Rows |
|---|---:|
| `ROW_VERIFIED` | 1 |
| `FIELD_ALREADY_FILLED` | 4 |

The positive row is CRICOS `089239G`, Master of Biosecurity, A$46,920 per year for 2027. No raw quote or page body is included.

## Exact positive checks

| Check | Result |
|---|---|
| Evidence ID / SHA-256 | `24454d21-1931-486b-b17c-1e30cf656c82` / `db5b646c...cff9e7a` |
| Official URL | Murdoch course page with `studentType=international` |
| Stored reader signals | `international_view=true`; `fee_status=read`; `fee_period=year`; `fee_years` includes 2027 |
| Reader build | pinned `8932310b5ecc` |
| Job completion | 11/11, zero failures |
| Current active 2027 provider-current tuition | 0 |
| Existing 2026 annual international tuition | A$44,560; preserved |
| Write stop | null |
| Mapping qualification function | true |

## Mandatory negative controls

| Control | Result | Decision |
|---|---|---|
| Exact prior D74 disposition | `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`; no receipt | Do not repeat the already-tried row |
| Pending tuition Layer 4 item | `4fa26dfe-4673-4ea9-b77d-122771c12331` | Hold; no Layer 4 action in this lane |
| Exact CRICOS registration | status active, `valid_to=2026-11-17` | Hold; current registration applicability is unproved |
| Mapping alignment | manifest qualified v30; sole active v24 | Hold; do not silently substitute mappings |
| Manual fee locks / open locked updates | 0 / 0 | Pass, but insufficient to clear the other holds |
| Same-job Murdoch intake proof | 20 filled; 9 target-year unproved | No intake route |

## Other providers screened

| Provider | Field | Proof result | Decision |
|---|---|---|---|
| University of Wollongong | fees | 6 basis conflicts; 2 filled | Hold/skip |
| University of Wollongong | English | 8 overall scores unproved | Hold |
| University of Wollongong | intakes | 15 filled | Skip |
| SAE University College | fees / English | filled | Skip |
| SAE University College | intakes | 30 approved-calendar requirements | Hold; approval forbidden in this lane |
| University of New England | deadlines | 19 verified | Skip already delivered; no material dependency change |
| UniSQ, CQU, Federation, Sydney, Moore | current outputs | filled or exact-binding refusal | Move on |

## Before and after

- Murdoch active international courses with 2027 provider-current tuition: 133 before and 133 after.
- Murdoch active international courses missing 2027 provider-current tuition: 134 before and 134 after.
- Target course active 2027 tuition rows: zero before and zero after.
- Admissions by SS-Programme-Control: zero.

## External admissions after Batch 28

- Murdoch intake receipt `272691`, CRICOS `098366D`.
- CQU intake receipts `272861` and `272862`, CRICOS `083579C`.

They are reported separately and are not attributed to this review batch.

Deakin receipts `150001`–`150005` were excluded because only their readback timestamp advanced; the admissions were already reported in Batch 27.
