# COORD-S1 handover — Batch 34

## Exact ready route

James Cook University has two exact official international course pages at positions 26–27 of the real bounded link proof cohort. The existing governed writer would fill two blank canonical `course_url` values from already-active official links. It would add no link rows and replace no populated URL.

- provider `fe6af182-f5ca-4a3c-bfb4-b0773ff1b113`, CRICOS `00117J`;
- source jobs `bc215428-7059-4d42-a08d-cb3952c5c8a8` and `dda62645-b2ec-4b5e-8e93-598b0c58ed18`, build `8932310b5ecc`;
- proof arguments: year 2027, exact limit 30;
- positive positions 26–27; exact rows in `cases.csv`;
- active mapping v19, SHA-256 `4807278373cd37ad17bf8545bb7fe34814edaa9aa401697a0546b9c96f4dc357`;
- rules SHA-256 `bb65df272414cda76464c1495d3570081610e39955527bed72ad61680e83326b`;
- both jobs `job_mapping_qualified=true`; write stop null.

No provider rule delta is needed. After every pin is rechecked, only the authorised integration lane may invoke:

```sql
select *
from security.d74_link_batch_v1(
  'fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid,
  2027,
  30
);
```

SS-Programme-Control did not invoke it.

## Mandatory replay

1. Require exactly 30 rows: 2 `ROW_VERIFIED`, 14 `LINK_OLD_YEAR`, 10 `LINK_NOT_COURSE_PAGE`, 4 `LINK_NOT_PAGE_OF_RECORD`.
2. Require positive positions 26–27 to match every course, URL, evidence ID and SHA-256 in `cases.csv`.
3. Require 2/2 active international-open courses and current active CRICOS registrations, with the exact code on each page.
4. Require the two canonical `course_url` values to remain blank, the two exact official links to remain active, and zero exact dispositions.
5. Recheck both source jobs/build/settings, active mapping v19/hash, job qualification, rules SHA, write stop, locks, Layer 4 and active overlap.
6. Preserve all 28 fail-closed controls. In particular, do not reactivate older handbook editions or generalise shared research-degree pages.

The proof limit is selective. Do not substitute another limit or treat the link run scope as evidence for another field.

## Changed blocker

Batch 10 held JCU links because 2027 handbook inputs were inactive while active handbook links were older editions. The two current positives are different, active official international course links with fresh retained page evidence and exact current CRICOS identity. The earlier hold remains valid for the 28 controls and is not broadened.

## Admissions observed separately

Since the Batch 33 watermark, the authorised integration lane recorded: SAE fee receipt `279367`; UNSW official-link receipts listed in `config-deltas.json` across 31 courses; Murdoch intake receipt `279527`; and La Trobe link receipts `279738`–`279739`. SS-Programme-Control made zero admissions.

Resume with a distinct provider-field pair after this checkpoint. Revisit held inputs only after evidence, mapping, rule, registration, protection or receipt state changes materially.
