# Tested output — Batch 32

All tests used read-only calls in Supabase project `fxcwkweaxjtknorudmwp`. No writer or mutating service was invoked.

## Real pinned D74 proof

Provider `551383f9-7732-4588-a843-dd2b97c13f6f`, job `a32279e9-e048-415b-94bf-3703b71766b0`, build `8932310b5ecc`:

| Test | Expected | Actual | Result |
|---|---|---|---|
| 2027 positive | Exact active 2027 intake receives the printed deadline | One `ROW_VERIFIED`: course `c7d3b6d8-cb64-4328-9092-6accd1a073f6`, intake `a7c6afc5-2ddd-4607-8d2e-afd26ba87eda`, deadline `2026-09-14` | PASS |
| Evidence binding | Same official page, hash and printed quote | Evidence `2a08b101-fbbb-4a3d-8b4b-c01286e34d97`, SHA-256 `e5dfc94d...24bc`; `quote_on_page=true`; `date_in_quote=true` | PASS |
| International view | No domestic/default audience broadening | `international_view=true`, `domestic_view=false`; URL explicitly selects `studentType=international` | PASS |
| 2026 negative | No target-year intake after this deadline | One non-writing row, `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE` | PASS |
| 2028 negative | No target-year intake after this deadline | One non-writing row, `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE` | PASS |
| Existing deadline | Target intake is blank before write | `application_deadline is null` | PASS |
| Protection gates | No exact lock, review, disposition or receipt | All exact counts are zero | PASS |
| Mapping and rules | Current mapping and proof inputs remain pinned | Mapping v9/hash match; `mapping_qualified=true`; rules SHA fixed across 46 readings | PASS |

## Job and cohort result

- `fields_v1`: 46 total, 46 done, 0 failed, 0 missing, 0 reused.
- 2027 deadline proof: one positive row.
- Remaining successful items: no deadline proof for this exact route.
- Active overlap: zero provider-matching queued, claimed, running or requested reader jobs at review time.

## No-change checks

At 15 December 2026 17:58 AEDT, the read-only platform check returned 23 active cron rows, one manual lock and consumer API 75 functions / 48 relations with no drift. This review changed none of them.

