# COORD-S1 handover · Batch 13

## Integrate no configuration from this batch

No `security.reader_rule_set_v1` call is supported. In particular, do not add a Sydney `all.course_page_preference` value for the two honours courses: each already has exactly one top proving page key, so the pinned consumer chooses it before consulting that rule.

## Two existing-route cases for the authorised lane

| Course | CRICOS | Current | Expected target |
|---|---|---|---|
| Bachelor of Commerce (Honours) | `036741K` | dead `...commerce-honours0.html` binding | active official `...commerce-honours.html` |
| Bachelor of Design (Honours) | `108335B` | dead `...design-honours0.html` binding | active official `...design-honours.html` |

Before any action, recheck the branch/Pilot/function pins, mapping v37, course registrations, active target links, latest evidence IDs/hashes, D74 2027 rows, locks, Layer 4 and receipts. The authorised lane may then invoke `security.course_page_refind_v1(..., false, ...)` as a read-only dry-run and require the exact expected target. Any live re-point remains separately authorised. This batch invoked neither function.

## Holds that must stand

- Sydney 5, Griffith 8, Western Sydney 1, UNE 2 and Torrens 1: pending official-link Layer 4 items and prior active ambiguity receipts.
- RMIT, UTS, Southern Cross, Wollongong and Murdoch: no clean current-hash exact page-preference candidate. Preserve RMIT Batch 08.
- Do not infer a page edition from capture time or another field's date.
- Do not alter Layer 4, links, schedules, Settings, maintenance or consumer APIs.

## Cursor decision

The distinct page-preference pass is closed until a recorded dependency changes. Continue with a different provider-field pair; do not run empty repeated page-preference scans.

New admissions in this batch: **0**.

