# Tested output · Batch 09

## Pinned contracts

- Admin review baseline: `4d11634de50aaba6e66a1c8af6a3813faf2889f3`.
- Pilot main: `693866f3c75385a9bf460190443efef0c2e357dd`.
- Course-code consumer migration: `supabase/migrations/20261213249000_cf247_s1818_provider_course_codes.sql`, blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`.
- Live service definitions: rule check `6307184be3e46da4a215ecf6ad2f9747`; rule writer `66c2fd7bbcc48be983441d09d3093bd2`; pattern resolver `ad7951af9de6a96583c285664cba4a10`; identifier refresh `6f3459123299b850e1d216fad34e005e`.

The Flinders rule is consumed by the Pilot SQL identity-refresh contract, not by the edge field reader. Testing used the live validator, the actual database regex and the exact conflict logic from the pinned Pilot migration. The mutating writer and refresh functions were not called.

## Flinders results

Snapshot: 13 Dec 2026 15:53 AEDT.

| Check | Result |
|---|---:|
| Validator | PASS |
| Positive stored-evidence cases | 7/7 |
| Negative non-handbook cases | 2/2 excluded |
| Active official handbook links/courses matched | 108 / 108 |
| Unique course/code pairs | 100 |
| Reused codes held | 2 |
| Courses held by code conflict | 8 |
| Existing provider-course-code identifiers | 0 |
| Manual locks on unique pairs | 0 |
| Unique pairs currently missing `course_url` | 73 |
| Live writes / admissions | 0 |

`MA` and `PHD` each identify four courses. The regex correctly reads the code, then the existing engine guard holds every affected course. Three other matched links lack evidence and were excluded from positive controls. All 108 handbook links are registered as international-audience official links.

The seven positive 2027 links are identity tests only. The year path segment is preserved by the pattern but is not used as applicability proof for fees, intakes, English, deadlines, scholarships or any other field.

## Victoria University deadline controls

The current active D74 rules snapshot proves eight exact CRICOS course pages with portable 2027 deadlines under rules SHA `e3fa4a4f933fd7113206e07dd2a7d0118427107baa3bc164405c752484a167cd`. Seven were read by build `8932310b5ecc`; the Master of Artificial Intelligence case was read by build `d844fd813447`. Every selected result has `read_date`, `date_in_quote`, `quote_on_page` and `international_view` true.

Two dates already match canonical intake rows. Six have no matching canonical deadline, manual lock, open deadline Layer 4 item or admission receipt. Existing configuration is sufficient; result `READY_FOR_AUTHORISED_INTEGRATION_REVIEW`. No provider rule, default deadline or admission is proposed. Per-intake applicability remains mandatory.

