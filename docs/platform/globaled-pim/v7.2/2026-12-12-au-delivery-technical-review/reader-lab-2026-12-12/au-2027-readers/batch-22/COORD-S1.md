# COORD-S1 handover — Batch 22

## Admission-ready existing route

Macquarie University (`188103a5-1aba-4f99-bd3e-0416659086d3`) has two exact 2027 deadline cases on job `93d768de-b5e8-415c-95da-818df6aa42f4`:

- `116112F`, Bachelor of Education (Secondary), Session 1 starts 22 February 2027, deadline 13 November 2026.
- `118457J`, Bachelor of International Studies, Session 1 starts 22 February 2027, deadline 13 November 2026.

Both return `ROW_VERIFIED` from the real pinned `d74_deadline_proofs_v1` path. Both exact intake rows are active, unfilled, unlocked, have no open Layer 4 item and have no same-job or prior course deadline receipt.

## Do not integrate

`118458H`, Master of Education, returns `DEADLINE_TOO_FAR_BEFORE_START` for 5 July 2026 against the 22 February 2027 intake. Retain it as the negative control. Do not create a provider-wide deadline rule or propagate the positive date to other Macquarie courses.

## Integration conditions

1. Recheck branch, reader build `8932310b5ecc`, mapping v29/hash, manifest and result settings, active rules hash and all three evidence hashes.
2. Replay exactly two positives and one negative from `checks.sql`.
3. Use only the authorised integration/admission lane; SS-Programme-Control has not invoked a writer.
4. Require per-case receipts and canonical readback if an admission is made.
5. Preserve all other editions and current values. Do not infer audience, course applicability or deadlines beyond the exact rows.

No configuration activation is required. `config-deltas.json` intentionally contains no mapping delta and records the two service-compatible existing-reader cases.
