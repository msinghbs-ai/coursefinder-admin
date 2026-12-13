# Tested output · Batch 07

The offline replay imported the real Pilot `readIelts`, `readClosingDate` and `ieltsNamedBlock` implementations from commit `1b4c5c8510ded675b32105a357dc9633ee3821d8`. Inputs were concise field-value fixtures transcribed from the current stored results identified in [cases.csv](cases.csv) and [macquarie-deadline-cases.csv](macquarie-deadline-cases.csv). No page body was copied into the review repository.

## Macquarie English

Three separate current-hash results use the same six-line table shape. In each case:

- `readIelts` returns overall 6.5, Reading 6, no lowest band and no other component;
- `ieltsNamedBlock` returns null;
- the award-title negative control returns null in both readers.

This is not a safe partial English requirement. The generic named-block routine only expands following lines after finding a score on the same first line, while `readIelts` examines only a short window. No provider rule can supply the missing parser behaviour. The three bindings also have no identity basis and existing receipts repeatedly record `OFFICIAL_COURSE_BINDING_MISSING`; one also records `IDENTITY_UNPROVED`.

## Deadline reader

For target year 2027, the pinned reader passed six pure-function controls:

| Control | Expected | Result |
|---|---|---|
| printed 5 July 2026 close | 2026-07-05 | pass |
| printed 13 November 2026 close | 2026-11-13 | pass |
| printed 31 January 2027 close | 2027-01-31 | pass |
| application opens | null | pass |
| month without day | null | pass |
| printed 2028 close | null | pass |

The first two positives are deliberate reader behaviour: `readClosingDate(text, 2027)` accepts the target year or the preceding year. The later proof checks establish that the date is printed in the quote, but do not establish which intake it belongs to. The 30 Macquarie results therefore remain observations, not 2027 deadline candidates.

## UWA identity control

Evidence `a257a662-cc09-414d-8701-4a8efdba2ea9`, SHA-256 `6cc8b3ab89ca2bd9803ca94491da7b227606e6bc0715402f86a6be6dc1358570`, yields 31 January 2027 and prints CRICOS 107726F. It is bound to active course 058929E without an identity basis. Active course 107726F exists separately and is bound by CRICOS identity to handbook evidence `327dc61e-02cb-48ea-9de1-0d224a58a0f4`, SHA-256 `2f3d5a55ca54c30a17d4c7700f18d80155734e572cadd60412639777fb79636f`, whose field result has no deadline. There is no D74 candidate, receipt or deadline ledger decision for the first evidence.

## Counts

| Measure | Before | After review |
|---|---:|---:|
| Active canonical values | unchanged | unchanged |
| New admissions | 0 | 0 |
| New provider rules/mappings | 0 | 0 |
| Review configuration deltas | 0 | 0 |
| Read-only database queries | evidence checks only | evidence checks only |
| Paid calls / new captures | 0 | 0 |

The local runner was Node 24.24.0 with built-in TypeScript stripping. It was a pure-function replay, not CI, an authenticated service invocation or production UAT.
