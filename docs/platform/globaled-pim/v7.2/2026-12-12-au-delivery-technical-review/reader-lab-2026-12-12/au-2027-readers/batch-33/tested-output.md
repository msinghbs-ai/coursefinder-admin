# Tested output — Batch 33

All tests used read-only calls in Supabase project `fxcwkweaxjtknorudmwp`. No writer or mutating service was invoked.

## Real governed link proof

Provider `2c4f515c-c146-4e90-ba8a-294130aa1f40`, reporting year 2027, exact limit 30:

| Test | Expected | Actual | Result |
|---|---|---|---|
| Repeatability | Same exact bounded cohort | Two replays returned 9 verified and 21 non-writing/unchanged rows | PASS |
| Positive identity | Exact active CRICOS code on each official page | 9/9 `basis=cricos_code`; 9/9 active CRICOS registrations | PASS |
| International course gate | No domestic-only course | 9/9 active and `open_to_international=true` | PASS |
| Existing exact links | Inputs are not already delivered | 0/9 matching active URL links; 0 exact dispositions | PASS |
| Blank URL gain | At least one genuine missing field | 1 blank `course_url`, CRICOS `080481D` | PASS |
| Existing URL preservation | Populated URLs are not overwritten | Writer contract fills only null/blank URLs; 8 existing URLs remain | PASS |
| Negative controls | Ambiguous, held and non-course pages fail closed | 5 identity-unproved, 1 held, 1 not-course-page | PASS |
| Unchanged controls | Already-filled exact links do not duplicate | 14 `FIELD_ALREADY_FILLED` | PASS |
| Protection gates | No lock, review or overlapping job | All exact counts zero | PASS |
| Mapping and rules | Current qualification gates remain satisfied | `job_mapping_qualified=true`; mapping v13 and rules SHA pinned; write stop null | PASS |

## Reader and service result

- Source job: 300 total, 300 done, 0 failed.
- Positive rows: positions 1–9, all from job `fbe4af55-5e30-4ba6-9dfa-e701906537eb`.
- Current proof/writer functions retain the same MD5s as the prior governed link batches.
- Projected bounded effect: nine link inserts and one null-only `course_url` update.
- The service writer itself was not invoked.

## No-change checks

At 15 December 2026 20:04 AEDT, the read-only platform check returned 23 active cron rows, one manual lock and consumer API 75 functions / 48 relations with no drift. This review changed none of them.
