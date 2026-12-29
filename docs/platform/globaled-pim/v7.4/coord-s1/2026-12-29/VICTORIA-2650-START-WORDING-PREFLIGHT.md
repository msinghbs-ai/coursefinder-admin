# Victoria University #2650 · Course starts wording preflight

29 Dec 2026, 17:58:49 AEDT. Exact provider bac82321-ded7-4e10-a71d-b18f3ae4d1c7 (00124K). Active intakes mapping v35. The candidate is an in-job mapping only.

Remove these two naked-date entries from `patterns.intakes` by exact match, retaining all other v35 keys and pattern order.

```text
(?<day>\d{1,2})\s+(?<month>\w+)\s+(?<year>{year})
(?<month>\w+)\s+(?<day>\d{1,2})\s+(?<year>{year})
```

Baseline `a8ca3dda-1031-44af-8637-f7ef009cc2e0`, candidate `ecf7c5ad-6ea0-4247-8583-b92817d2b9ac`; both current build ab625ae58695 with 12/12 complete and no failures. The candidate is limited to the four held registrations and controls for review, not qualified for provider-wide switch. All 12 otherwise comparable payloads, including fee, IELTS, link and closing date fields, were unchanged.

| CRICOS | Evidence | Closing dates removed from intake reader | Printed starts retained |
|---|---|---|---|
| 075216G | `b13c5ae6-7048-422a-8afb-6eb6a65ed138` | 2027-02-07 | 2027-02-15 |
| 083311J | `37bb9a39-f435-428c-a5d0-cc382287538d` | 2027-02-07, 2027-04-18, 2027-07-18 | 2027-02-15, 2027-04-26, 2027-07-26 |
| 084834G | `41972a40-e72d-4316-ae3b-85823dc52f99` | — | — |
| 088597E | `9e0280d9-f6a6-4840-a9d8-cc90aeaa6f2e` | 2027-01-22, 2027-02-07, 2027-04-18, 2027-07-18 | 2027-02-15, 2027-04-26, 2027-07-26 |
| 089655C | `e62236b6-c61a-4928-8dc0-dc41ed921449` | 2027-03-18 | 2027-02-01 |
| 091513K | `0eca2a80-0983-46bd-bb4b-39db1db64dde` | 2027-02-07, 2027-04-18, 2027-07-18, 2027-09-19 | 2027-02-15, 2027-04-26, 2027-07-26, 2027-09-27 |
| 092493A | `ce77aa79-b6f1-4e26-b032-ce282f7db2f2` | 2027-02-07 | 2027-02-15 |
| 092496J | `d507d987-5ce6-46ef-bd92-8a43ff57f72b` | 2027-02-07 | 2027-02-15 |
| 092498G | `9a7706b0-c714-4ee1-b036-2db33d2179eb` | 2027-07-18 | 2027-07-26 |
| 103258F | `ecf71641-741a-4f19-b80d-1c97320040bc` | 2027-02-07, 2027-04-18, 2027-07-18, 2027-09-19 | 2027-02-15, 2027-04-26, 2027-07-26, 2027-09-27 |
| 111750E | `bcb6e2e7-933a-496d-ba47-69aa0f5a0514` | 2027-02-07, 2027-04-18, 2027-07-18, 2027-09-19 | 2027-02-15, 2027-04-26, 2027-07-26, 2027-09-27 |
| 116634B | `fea9ad53-91ae-47b2-b065-d9dd6b4ccbd4` | — | — |

`084834G` is the generic-page negative. `116634B` still prints sibling `116633C` and returns no start. The live typed candidate function returned 61 DOMESTIC_VIEW_SELECTED refusals on default-view facts. Do not treat the raw international flag or improved extraction as admission proof. Both feeds retain the baseline: none of the four has a dated start. 075216G's 7 February deadline is still displayed separately.

Follow-up baseline `110e60f8`, candidate `47b390c7`. Stored copies of the four held registrations and two positive controls at explicit /international URLs re-read as page-not-found. Signed text job `68162f6a`, reused by exact hash. Their readings return no dated facts with either mapping. English for Academic Purposes `082777E` uses a separate numbered table, checked with signed job `57595a26`; neither tested mapping emits dated facts for it, and its nine active starts are not a writer regression check. A whole-provider activation still needs independent qualification, a suitable selected international source for the four cases, and the existing separate EAP route preserved. No activation or admission.
