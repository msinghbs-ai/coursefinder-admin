# COORD-S1 handover — Batch 24

## Exact ready route

UNSW has 19 exact `rebind / ROW_VERIFIED` rows at positions 4–22 of `security.d74_link_proofs_v1(provider, 2027, 34)`. Each course has active CRICOS identity, a blank canonical course URL, an existing active official link at the candidate URL and a changed current official evidence hash. The exact rows, link IDs, evidence IDs/hashes, jobs and settings are in `cases.csv`.

The authorised integration lane may recheck and invoke:

```sql
select *
from security.d74_link_batch_v1(
  '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,
  2027,
  34
);
```

SS-Programme-Control did not invoke it. Before use, replay the proof and require the same positions/reasons/course IDs, the same evidence hashes, null write stop, zero protections and zero prior positive dispositions. Confirm the dual-active v14/v23 mappings do not represent a material dependency change.

Expected successful outcome is 19 existing link evidence rebindings and 19 blank `course_url` fills, with no new link rows. Record receipts and perform readback before reporting admission.

## Controls that must remain unchanged

- positions 1–3: `LINK_NEEDS_PAGE_OF_RECORD`;
- ten rows: `IDENTITY_UNPROVED`;
- one 2026 handbook row: `LINK_OLD_YEAR`;
- one row: `PAGE_REJECTED`.

Do not broaden `p_limit`, infer identity, carry 2026 forward, create provider defaults, admit negative controls or count projected rows as live admissions.

## Wider screen

No separate fee, intake, English or deadline reader delta was admitted in the post-Batch 23 fields screen through `2026-12-14 16:50:57.829917+00`. The UNE deadline result was an unchanged Batch 8 repeat. Resume after that watermark and exclude this exact UNSW 34-position route until integration or receipts materially change it.
