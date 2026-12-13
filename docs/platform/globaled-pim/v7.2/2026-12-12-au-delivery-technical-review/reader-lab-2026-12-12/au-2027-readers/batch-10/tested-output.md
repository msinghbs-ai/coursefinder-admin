# Tested output · Batch 10

## Pinned contracts

- Admin review baseline: `7f4d0e1630a2a4d6de36f37df0b7a99717a7a700`.
- Pilot main: `7efce4808e757cb269d0c3c32683e7dc6af1f93d`.
- Pilot Rule 0 blob: `651165885680c13c0042b337d9e115d9319139df`.
- Course-code consumer migration: `supabase/migrations/20261213249000_cf247_s1818_provider_course_codes.sql`, blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`.
- Live service definitions: rule check `6307184be3e46da4a215ecf6ad2f9747`; rule writer `66c2fd7bbcc48be983441d09d3093bd2`; pattern resolver `ad7951af9de6a96583c285664cba4a10`; identifier refresh `6f3459123299b850e1d216fad34e005e`.

The Macquarie rule is consumed by the Pilot SQL identity-refresh contract, not by the edge field reader. Testing used the live validator, actual database regex and exact uniqueness logic from the pinned Pilot migration. The mutating writer and refresh functions were not called.

## Macquarie results

Snapshot: 13 Dec 2026 18:00 AEDT.

| Check | Result |
|---|---:|
| Validator | PASS |
| Positive stored-evidence cases | 9/9 |
| Negative field/double-degree paths | 2/2 excluded |
| Active official handbook links/courses matched | 113 / 113 |
| 2027 / 2026 matched links | 58 / 55 |
| Unique course/code pairs | 107 |
| Reused codes held | 3 |
| Courses held by code conflict | 6 |
| Existing provider-course-code identifiers | 0 |
| Manual locks on unique pairs | 0 |
| Unique pairs currently missing `course_url` | 16 |
| Pending Layer 4 items retained | 3 course link; 4 tuition |
| Live writes / admissions | 0 |

`C000030`, `C000037` and `C000133` each identify one 2026 course and a different 2027 course. The regex reads the code, then the existing engine guard holds both courses. This is the required behaviour for an edition transition; no code is moved or guessed.

The current field-page preference remains `www.mq.edu.au/study/find-a-course/courses/...`. Those pages and the 2024 double-degree path are negative identity controls for this rule. URL edition remains identity context only, never another field's applicability proof.

## Deakin deadline result

The current-bound proof remains portable and exact: course CRICOS `088320A`, date 7 February 2027, reader build `8932310b5ecc`, rules SHA `fe464061a2ecca702e324a6aedcb42477995f2cc8789f2850f30f43fb2c27020`. The course has one 2027 intake and no canonical deadline.

Receipt `124863` is attached to completed intake batch `6922ce36-ccac-46b8-81c5-eadd9aa8ce8c`; it inserted the 1 March 2027 Trimester 1 start date. It is not a deadline admission. The provider currently has two active mappings, v17 and v19, with different mapping and settings hashes. Result: `HELD_MULTIPLE_ACTIVE_MAPPINGS`, zero deadline deltas and admissions.

## JCU control

The candidate handbook pattern validates, but all seven stored edition-2027 handbook links are inactive. The active set contains only 18 edition-2025 and 23 edition-2026 links. Result: `HELD_2027_LINKS_INACTIVE`; no configuration draft.

