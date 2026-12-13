# Tested output · Batch 11

## Pinned contracts

- Admin review baseline: `181df1f2a1d4bc2efbec7ac3177fae1342df051d`.
- Pilot main: `9060c137e501181e0e453be52c3e4a86b4102fbf`.
- Pilot Rule 0 blob: `651165885680c13c0042b337d9e115d9319139df`.
- Consumer migration blob: `46041fcf2e9f7e4d53ed229ec6afc3a308817987`.
- Live definitions: rule check `6307184be3e46da4a215ecf6ad2f9747`; rule writer `66c2fd7bbcc48be983441d09d3093bd2`; pattern resolver `ad7951af9de6a96583c285664cba4a10`; identifier refresh `6f3459123299b850e1d216fad34e005e`.

Testing used the live validator, PostgreSQL capture semantics and the exact read-only equivalent of the pinned identifier-refresh uniqueness logic. Mutating writer and refresh functions were not called.

## Federation results

Snapshot: 13 Dec 2026 20:00 AEDT.

| Check | Result |
|---|---:|
| Validator | PASS |
| Positive stored-evidence controls | 8/8 |
| Negative/held controls | 6/6 excluded |
| Allowlisted official links/courses | 57 / 57 |
| Unique course/code pairs | 57 |
| Projected stores / verifies / conflicts | 57 / 0 / 0 |
| Existing provider-course-code identifiers | 0 |
| Manual locks on accepted pairs | 0 |
| Open identity conflicts on accepted codes | 0 |
| Accepted pairs currently missing `course_url` | 8 |
| Unrelated pending/claimed Layer 4 items retained | 13 |
| Live writes / new admissions | 0 / 0 |

The initially tested broad shape matched 111 links. It is rejected for integration: 16 reused codes affect 52 courses, `DSO0` has an evidence/course binding mismatch, and the only explicit 2027 handbook link `EY9.MEC` has a Civil-versus-Mechanical binding mismatch. The exact allowlist excludes all 54 rows before the refresh consumer evaluates them.

Federation course URLs in the accepted set are current and edition-neutral. The result is a provider-course identity draft only. It is not evidence for another field or for target-edition applicability.

## Before / projected after

| Measure | Live before | Live after this review | Projected only after separately authorised integration + refresh |
|---|---:|---:|---:|
| Active provider reader rules | 2 | 2 | 3 |
| `provider_course_code` identifiers | 0 | 0 | 57 |
| Active courses | 195 | 195 | 195 |
| Courses missing `course_url` | 117 | 117 | 117 |
| New admissions | 0 | 0 | 0 |

