# COORD-S1 handover — Batch 25

## Exact ready route

Excelsia University College has nine exact courses represented twice in `security.d74_link_proofs_v1(provider, 2027, 50)`:

- positions 1–9: `rebind / ROW_VERIFIED`;
- positions 16–24: `course_url / ROW_VERIFIED`.

Each course has active CRICOS identity, a blank canonical course URL, an existing active international official link at the candidate URL and a changed current official evidence hash. The exact course, link, evidence, job and settings pins are in `cases.csv`.

After all pins are rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_link_batch_v1(
  'c537423d-028a-4b06-b135-003f2c6c393d'::uuid,
  2027,
  50
);
```

SS-Programme-Control did not invoke it. Before use, replay the proof and require the same 27 positions, the same nine positive course IDs and hashes, null write stop, zero link/url protections, zero link-specific receipts and zero prior positive link dispositions. Recheck active mapping v3; do not activate, replace or infer a mapping under this draft.

Expected successful outcome is nine existing-link evidence rebindings and nine blank `course_url` fills, with no new link rows. Record receipts and perform readback before reporting admission.

## Controls that must remain unchanged

- positions 10–14 and 25–27: eight `IDENTITY_UNPROVED` operations;
- position 15: one `PAGE_TEXT_NOT_READ` operation.

Do not infer identity, create a new link for position 14, trigger capture or reader work for position 15, create a provider default, broaden the limit or count projected rows as admissions.

## Wider screen

No separate fee, intake, English or deadline delta was admitted in the post-Batch-24 fields screen through `2026-12-14 18:55:52.893012+00`. NIDA deadlines repeat Batch 15 values; SAE fees retain the Batch 17 provider-level mapping hold. Resume after this watermark and exclude this exact Excelsia 50-limit route unless integration, receipts or another material dependency changes it.
