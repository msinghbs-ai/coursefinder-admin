# Tested output — Batch 20

All tests were read-only against Supabase project `fxcwkweaxjtknorudmwp`. No service writer was invoked.

## Positive proof

`security.d74_english_proofs_v2(de2201a1-69ee-40ff-b6aa-0e54e535e6c0, b8f23ccd-35a6-4094-a9ac-4f439b09c142, 2027)` returned:

| Reason | Rows |
|---|---:|
| `ROW_SUPERSEDES` | 30 |
| `FIELD_ALREADY_FILLED` | 2 |

The 30 positive rows are distinct from Batch 16's 27 course IDs. The job used reader build `8932310b5ecc`, sole active mapping v19 (`1db588e5...e7a0a2`) and rules SHA `313af6ae...7f866`.

## Negative controls

The two already-complete rows were refused as `FIELD_ALREADY_FILLED`:

| CRICOS | Course | Evidence | SHA-256 |
|---|---|---|---|
| 115954E | Master of Psychology (Health) | `db4915e7-485f-4a1a-bca2-6d9a0c7e77f0` | `3f21fdd2bd57056edd777db4fe4ba2f47353eaf150167458a41ee1a48318ed2d` |
| 115962E | Master of Teaching (Primary) | `763174b3-dc70-40ec-b500-3987194b7a69` | `1fb279944f6ad38beccc294a25c9b2718691c4c991765e036f49988a00e0af54` |

Fresh UTS, Sydney, UNSW, Western Sydney, Griffith, Alphacrucis, Canberra and Bond results also remained refused or filled under the existing D74 gates. Newcastle fee output still failed target-year/basis proof. ECU results used a draft mapping.

## Before and proposed after

| Measure | Before | Proposed after authorised integration |
|---|---:|---:|
| Active IELTS rows for the bounded cohort | 30 | 30 |
| Rows with the existing overall score preserved | 30 | 30 |
| Rows with an empty component object | 30 | 0 |
| Rows with all four exact printed components | 0 | 30 |
| New admissions in this review | 0 | 0 |

The special course values are not normalised into a provider policy. CRICOS `115794E` is overall 7.0/components 6.0; `115927H` is overall 7.0/components 6.5; seven other courses are overall/components 7.0; the remaining 21 are overall 6.5/components 6.0.

## Safety checks

- Active CRICOS registrations: 30/30.
- Current active IELTS rows: 30/30.
- Candidate evidence ID/hash parity: 30/30.
- Official `adelaide.edu.au` URLs: 30/30.
- Stored reader result `international_view=true`: 30/30.
- Manual locks, open locked updates, open Layer 4 and same-job receipts: 0/0/0/0.
- No Batch 16 course-ID overlap.
- Writer invocation, deployment and canonical verification: not run; authorised integration lane only.
