# COORD-S1 handover — Batch 26

## Exact ready route

NIDA has three exact courses represented twice in `security.d74_link_proofs_v1(provider, 2027, 50)`:

- positions 1–3: `rebind / ROW_VERIFIED`;
- positions 5–7: `course_url / ROW_VERIFIED`.

Each course has active CRICOS identity, a blank canonical course URL, an existing active international official link at the candidate URL and a changed current official evidence hash. Exact course, registration, link, evidence, job and settings pins are in `cases.csv`.

After every pin is rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_link_batch_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,
  2027,
  50
);
```

SS-Programme-Control did not invoke it. Before use, replay the proof and require the same eight positions, the same three positive course IDs and hashes, null write stop, zero link/url protections, zero link-specific receipts and zero prior positive link dispositions. Recheck sole active mapping v8; do not activate, replace or infer a mapping under this draft.

Expected successful outcome is three existing-link evidence rebindings and three blank `course_url` fills, with no new link rows. Record receipts and complete readback before reporting admission.

## Controls that must remain unchanged

- position 4: `rebind / IDENTITY_UNPROVED`;
- position 8: `course_url / IDENTITY_UNPROVED`.

Do not infer identity, broaden the limit, create a provider default or count projected rows as admissions.

## Reconciliation note

Do not create a duplicate Victoria University Sydney/Brisbane fee route for CRICOS `083015F`. Receipt `266605` already records the A$20,250-per-semester 2027 admission; the governed field batch and readback completed at `2026-12-14 20:57:53.15429+00`.

Resume the wider reader-building pass after watermark `2026-12-14 20:54:21.264451+00`, excluding this exact NIDA 50-limit route unless integration, receipts or another material dependency changes it.

