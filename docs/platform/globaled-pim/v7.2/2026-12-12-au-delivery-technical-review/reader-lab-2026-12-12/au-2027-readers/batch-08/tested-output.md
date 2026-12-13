# Tested output · Batch 08

## Pinned contracts

- Admin review baseline: `66d687690ae1e6348a86149af2979c6eed9aef20`.
- Pilot main: `0ead37a8253c6c5a8c3b734b64ff5144fc561d46`.
- Course-code consumer migration: `supabase/migrations/20261213249000_cf247_s1818_provider_course_codes.sql`, blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`.
- Live service definitions: rule check `6307184be3e46da4a215ecf6ad2f9747`; rule writer `66c2fd7bbcc48be983441d09d3093bd2`; pattern resolver `ad7951af9de6a96583c285664cba4a10`; identifier refresh `6f3459123299b850e1d216fad34e005e`.

This rule is consumed by the Pilot SQL identity-refresh contract, not by the edge field reader. Testing therefore used the actual read-only database regex, validator and the exact conflict logic from the pinned Pilot migration. The mutating writer and refresh functions were not called.

## RMIT results

Snapshot: 13 Dec 2026 14:06 AEDT.

| Check | Result |
|---|---:|
| Validator | PASS |
| Positive stored-evidence cases | 5/5 |
| Negative child-page cases | 2/2 excluded |
| Active official links matched | 355 |
| Active courses matched | 349 |
| Unique course/code pairs | 221 |
| Reused codes held | 58 |
| Courses held by code conflict | 128 |
| Existing provider-course-code identifiers | 0 |
| Manual locks on unique pairs | 0 |
| Live writes / admissions | 0 |

`BH012` is the strongest negative identity control: the regex correctly reads the code, then the existing engine guard holds all nine courses sharing it. Child plan/major URLs after the base code do not match at all.

## Scholarship controls

UWA: 24 active / 14 published scholarships; UTS: 37 active / 15 published. All 61 active rows lack `academic_year`; none lacks its source URL, evidence or audience. The current scholarship extraction answer keys do not include `academic_year`, and the registered provider reader-rule catalogue has no scholarship-year key. Result: `HELD_CONFIG_KEY_ABSENT`, zero proposed deltas.

UTS additionally has active mapping versions 28 and 29. No configuration was drafted while that state is ambiguous.

## UNE deadline controls

The current active rules snapshot proves 25 current bound course pages with exact CRICOS identity and a printed 2027 closing date: 23 × 12 February, 1 × 15 February and 1 × 19 February. Evidence hash equals the stored current hash for each selected result. Existing provider configuration is sufficient; 0 matching canonical deadlines, locks, open deadline Layer 4 items and admission receipts were found. Result: `READY_FOR_AUTHORISED_INTEGRATION_REVIEW`, not a reader delta and not an admission.

