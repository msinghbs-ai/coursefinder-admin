# COORD-S1 handover — Batch 35

## Exact ready route

Charles Sturt University has fourteen exact official international course-page rebinds at positions 1–14 of the real bounded link proof cohort. The existing governed writer would rebind fourteen already-active official links and fill nine blank canonical `course_url` values. It would add no link row and replace no populated URL.

- provider `f34fae5e-b5b9-4c82-a6ca-44bf0803020e`, CRICOS `00005F`;
- source jobs `0241bfff-23b2-4e1e-bd14-5d2852197bbd` and `9563227c-8f53-448d-9a4c-1c1314767e23`, build `8932310b5ecc`;
- proof arguments: year 2027, exact limit 30;
- positive positions 1–14; exact rows in `cases.csv`;
- source mapping v15 qualified, SHA-256 `be56e2ecaa47fe88f18362e98e549c6cc2a87ed220c4cd4815d24c8d45d20646`;
- active mappings v7 and v11 remain present; this folder changes neither;
- rules SHA-256 `cad68c91e5e865252084a812f32d39eab251d72aa9dbdae546f70fb527f83276`;
- both jobs `job_mapping_qualified=true`; write stop null.

No provider rule delta is needed. After every pin is rechecked, only the authorised integration lane may invoke:

```sql
select *
from security.d74_link_batch_v1(
  'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid,
  2027,
  30
);
```

SS-Programme-Control did not invoke it.

## Mandatory replay

1. Require exactly 30 rows: 14 `ROW_VERIFIED`, 5 `LAYER4_PENDING`, 4 `LINK_OLD_YEAR`, 5 `IDENTITY_UNPROVED`, 2 `LINK_NOT_COURSE_PAGE`.
2. Require positive positions 1–14 to match every course, URL, evidence ID and SHA-256 in `cases.csv`.
3. Require 14/14 active international-open courses and current active CRICOS registrations, with the exact title or CRICOS identity recorded per row.
4. Require nine canonical URLs to remain blank, five to remain the same proved URL, fourteen exact active links to remain present, and zero exact dispositions.
5. Recheck both source jobs/build/settings, qualified mapping v15, the complete active mapping state, both job-qualification results, rules SHA, write stop, locks, Layer 4 and active overlap.
6. Preserve all sixteen fail-closed controls. Do not act on Layer 4, revive 2024/2026 handbook links, infer identity, or bind fee/archive/editorial pages.

The proof limit is selective. Do not substitute another limit or treat the link run scope as evidence for another field.

## Mapping caveat

The two source jobs pin qualified mapping v15 while active mapping versions 7 and 11 remain visible. The current service qualification gate returns true for both jobs and the exact proof route returns the fourteen rows. This review does not activate or reconcile mappings. Abort integration if the source-job qualification, active mapping set, rules hash or proof cohort changes.

## Admissions observed separately

Since the Batch 34 branch checkpoint, the authorised integration lane recorded Swinburne intake receipts `280167` and `280168` for CRICOS `098496E`, start dates 1 March and 2 August 2027. SS-Programme-Control made zero admissions.

Resume with the changed Western Sydney link cohort or the distinct Murdoch/Torrens link proofs after this checkpoint. Revisit held inputs only after evidence, mapping, rule, registration, protection or receipt state changes materially.
