# COORD-S1 handover — Batch 37

## Exact ready route

Torrens University Australia has two current-page `rebind / ROW_VERIFIED` rows at positions 2–3 of the exact 20-row proof cohort. Both canonical `course_url` values are blank. Two existing active official links would be rebound; no link row would be added.

- provider `fec52f92-a8a3-4de8-a862-06f355e4e2f7`, CRICOS `03389E`;
- courses `108075F` and `096608G`;
- source job `c7d83f89-3778-43c9-8734-cb85ef3e8d93`;
- build `8932310b5ecc`, exact proof arguments year 2027 and limit 20;
- active mapping v9 SHA-256 `85fd48f4ff12a736990596d1994b650088d33b96d992d83d96e3d0e15ad6ecda`;
- rules SHA-256 `f57031e885af48bedc7792bab04735e084dab1029f9e59164daa0a91a5959378`;
- current two-argument `job_mapping_qualified=true`; write stop null.

Only the authorised integration lane may invoke, after every pin is rechecked:

```sql
select *
from security.d74_link_batch_v1(
  'fec52f92-a8a3-4de8-a862-06f355e4e2f7'::uuid,
  2027,
  20
);
```

SS-Programme-Control did not invoke it.

## Mandatory replay

1. Require exactly 20 rows: positions 2–3 `ROW_VERIFIED`, twelve `IDENTITY_UNPROVED`, six `LINK_NOT_COURSE_PAGE`.
2. Require cohort SHA-256 `3fd7aeef255428427f1428537ee5506a780c43ab2f775b92513a3bc2d1b790f8` and every key in `cases.csv`.
3. Require two active international courses, two current active CRICOS registrations, two blank canonical URLs and two exact active links.
4. Recheck job/build/settings, active mapping v9, current two-argument job qualification, rules, write stop, locks, Layer 4, exact dispositions, prior receipts and overlap.
5. Preserve all eighteen controls. Do not broaden identity or page status.
6. Do not substitute another limit. Limits 39–40 introduce two more courses and duplicate course/kind positives that were not reconciled here.
7. The writer does not internally enforce s1959 mapping qualification; the integration lane must fail closed if the two-argument qualification is no longer true.

## Changed holds

- Murdoch: four current-page rows remain held because their source job is not qualified against active mapping v24.
- University of Divinity fees: eleven current 2027 rows remain `FEE_BASIS_UNPROVED`.
- La Trobe fee candidate: already filled.

## Admissions observed separately

Fifty-four external authorised-lane 2027 intake receipts across forty courses were observed after the Batch 36 checkpoint. SS-Programme-Control made zero admissions.
