# AU 2027 readers · Batch 13

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Role: documentation-only review under Master Plan §3b
- Target edition: 2027
- Result: **no provider configuration delta is supported in this bounded pass**

## Material result

The University of Sydney now has two unheld courses whose bound page is a failed `...honours0.html` address while an active official `...honours.html` page uniquely prints the course CRICOS code and carries hash-matched 2027 intake proof:

| Course | CRICOS | Bound page | Proved target | Latest 2027 proof rows |
|---|---|---|---|---:|
| Bachelor of Commerce (Honours) | `036741K` | `bachelor-of-commerce-honours0.html` (HTTP 404) | `bachelor-of-commerce-honours.html` | 1 |
| Bachelor of Design (Honours) | `108335B` | `bachelor-of-design-honours0.html` (HTTP 404) | `bachelor-of-design-honours.html` | 2 |

The pinned `security.course_page_refind_v1` ranks exactly one proving page key for each course. Its `all.course_page_preference` branch runs only when more than one top proving page key remains. A new Sydney preference value would therefore be a no-op. The two courses belong to the existing authorised re-find route; that route was not invoked here.

## Completed page-preference pass

- Sydney: 25 broad current bindings lacked exact target-page 2027 proof; seven survived current-hash CRICOS and distinct-key checks. Five already have pending official-link Layer 4 items and prior ambiguity receipts. The remaining two have one proving key each and need no rule.
- Griffith: eight exact CRICOS/2027 alternatives, all pending Layer 4 with prior ambiguity receipts.
- Western Sydney: one, held pending with a prior receipt.
- University of New England: two, both held pending with prior receipts.
- Torrens: one, held pending with a prior receipt.
- RMIT, UTS, Southern Cross, Wollongong and Murdoch: zero clean older-current/2027-target pairs after current-hash CRICOS replay. RMIT's earlier Batch 08 link rule remains a delivered input and was not reopened.

This closes the distinct `course_page_preference` cursor from Batch 12. Do not repeat it until a recorded link, evidence hash, page-key, Layer 4 or receipt dependency changes. Other provider-field gaps remain for later bounded batches.

## Boundaries

- No database row, rule, link, binding, Layer 4 item or catalogue value was written.
- No writer, re-find service, paid call, deployment, CI, Settings, maintenance or schedule action was invoked.
- No raw page text or secret is included.
- New admissions: **0**.

See [tested-output.md](tested-output.md), [config-deltas.json](config-deltas.json), [cases.csv](cases.csv), [CHECKPOINT.csv](CHECKPOINT.csv) and [COORD-S1.md](COORD-S1.md).

