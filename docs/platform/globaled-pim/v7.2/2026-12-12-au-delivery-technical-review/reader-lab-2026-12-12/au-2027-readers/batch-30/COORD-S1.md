# COORD-S1 handover — Batch 30

## Exact ready route

Swinburne University of Technology has one exact `rebind / ROW_VERIFIED` operation at position 43 of `security.d74_link_proofs_v1(provider, 2027, 43)`. Positions 1–42 fail closed: 35 `LINK_NOT_PAGE_OF_RECORD`, six `LINK_QUERY_PAGE` and one `PAGE_TEXT_NOT_READ`.

The positive row is CRICOS `102654B`, Master of Supply Chain Innovation. It has an active registration, an existing active international official link at the exact Swinburne course URL, changed official evidence and a blank canonical `course_url`. The writer is expected to rebind one link evidence reference and fill one URL, with no new link row.

The source job uses build `ac3969b4bb6c`, which is the build explicitly qualified by the sole active Swinburne mapping v24. Its manifest also records qualified mapping v24 with the same hash. Newer general fields jobs on pinned build `8932310b5ecc` did not contain this course and provide no conflicting link result.

After every pin is rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_link_batch_v1(
  '349da14b-66b1-4c57-9dfd-6f9c36412432'::uuid,
  2027,
  43
);
```

SS-Programme-Control did not invoke it. Before use, replay the exact proof and require the same 43 ordered operations, the same positive course/evidence/hash key, null write stop, blank target URL, zero exact protections, zero receipts and zero dispositions. Recheck active mapping v24 and the source job/build/settings.

## Controls that must remain unchanged

- positions 1–42 stay non-writing controls;
- preserve the existing international link audience because candidate metadata does not independently state audience;
- the stored evidence URL and canonical link differ only by a trailing slash;
- the official link proves no fee, intake, English, deadline, scholarship, eligibility or domestic value;
- a different `p_limit` is a different cohort and is not authorised by this handover.

## Held cohorts

- TAFE NSW: no active mapping; mixed bounded cohort.
- Western Sydney: older-edition handbook URL fills plus protected and unproved rows in a non-selective cohort.
- Canberra: no missing-field gain; protected and page-of-record rows remain.
- UTS and the fresh field jobs: filled or exact proof refusal only.

## Admissions observed separately

- CQU intake receipts `273977`–`273981`.
- RMIT official-link receipts `274754`, `274756`, `274758`, `274760`, `274762`, `274764`, `274766`.

They are authorised-lane admissions. SS-Programme-Control made zero admissions.

Resume with a distinct provider-field pair after this checkpoint. Revisit held inputs only after a material mapping, evidence, registration, rule, protection or receipt change.
