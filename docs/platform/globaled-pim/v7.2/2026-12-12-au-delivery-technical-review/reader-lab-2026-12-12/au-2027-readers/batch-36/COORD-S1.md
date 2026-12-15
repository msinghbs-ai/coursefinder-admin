# COORD-S1 handover — Batch 36

## Exact ready route

Western Sydney University has six current-page `rebind / ROW_VERIFIED` rows at positions 1–6 of the exact 12-row proof cohort. Three canonical `course_url` values are blank and three already contain the same URL. Six existing active official links would be rebound; no link row would be added.

- provider `1719c3ba-1ddf-483e-935e-c750124ba99c`, CRICOS `00917K`;
- positive jobs `cb5ceff1-fccf-4a51-8589-39081fe8f12c`, `42c492fe-ad44-4cfc-9815-c143b1f3b7fc`, `bf8d6a79-a070-4935-a0f3-9b94db301a0a`;
- build `8932310b5ecc`, exact proof arguments year 2027 and limit 12;
- active mapping v31 SHA-256 `aa53e64a053ca68af3c9bdf2acab53f2e6e3ee3b862b99a791059f392c2d9c1d`;
- rules SHA-256 `52e56fd44fbf978dcaa2d156343a9da9ca2fb549f90e1505c66a006c1eb64ae5`;
- all positive jobs `job_mapping_qualified=true`; write stop null.

Only the authorised integration lane may invoke, after every pin is rechecked:

```sql
select *
from security.d74_link_batch_v1(
  '1719c3ba-1ddf-483e-935e-c750124ba99c'::uuid,
  2027,
  12
);
```

SS-Programme-Control did not invoke it.

## Mandatory replay

1. Require exactly 12 rows: positions 1–6 `ROW_VERIFIED`, positions 7–12 `IDENTITY_UNPROVED`.
2. Require cohort SHA-256 `00f7034d3ef215d22068c193e24f12f636380b1a9517ebd326613907d2d6bafd` and every key in `cases.csv`.
3. Require six active international courses, six current active CRICOS registrations, three blank canonical URLs, three same URLs and six exact active links.
4. Recheck all three positive jobs, build/settings, mapping v31 and qualification, rules, write stop, locks, Layer 4, exact dispositions, prior receipts and overlap.
5. Preserve positions 7–12. Do not broaden identity.
6. Do not substitute another limit. Limit 14 already includes a verified 2024–2025 handbook row; limit 30 includes two.

## Admissions observed separately

No new authorised-lane receipt rows were observed after the Batch 35 branch checkpoint. SS-Programme-Control made zero admissions.

Resume with the distinct Murdoch current-link proof, then Torrens after its earlier Layer 4/prior-receipt hold is reconciled.
