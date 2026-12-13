# Tested output · Batch 13

## Pins and live contract

| Check | Result |
|---|---|
| Admin review head at start | `eebe4f519c91ed6c5ba3be1f5cc370a147f6f730`; Batch 12 latest; no Batch 13 |
| Pilot head | `d9a35920ff1466c3ad179665cfe750a2d089dce0` |
| Pilot advance | s1947 admission observability only; Rule 0 and s1882 blobs unchanged |
| Rule 0 blob | `651165885680c13c0042b337d9e115d9319139df` |
| s1882 blob | `7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7` |
| `course_page_refind_v1` MD5 | `691e380128e3062763f7469d80bb13e7` |
| `course_page_refind_pages_v1` MD5 | `7ab4a30da75b8cc34f18f2ae05ff89c9` |
| Validator MD5 | `6307184be3e46da4a215ecf6ad2f9747` |
| Writer MD5 | `66c2fd7bbcc48be983441d09d3093bd2` |

## Positive replay: existing reader route

The replay used only current stored evidence whose latest `page_text_v1` result matched the evidence hash. CRICOS ownership was required to be unique among active courses.

| Course | Current binding | Target proof | Top proving page keys | Rule required |
|---|---|---|---:|---|
| Sydney 036741K | `...commerce-honours0.html`; fetch failed 404 | active official `...commerce-honours.html`; latest evidence `98c0ae76-6eef-4503-9329-a7b156de62c5`; SHA-256 `6ec3bc...df71c`; one latest 2027 row | 1 | No |
| Sydney 108335B | `...design-honours0.html`; fetch failed 404 | active official `...design-honours.html`; latest evidence `d6583037-4467-4388-9976-698000a06fdd`; SHA-256 `2d795b...fd1ba`; two latest 2027 rows | 1 | No |

The real pinned function's preference branch executes only when `v_keys > 1`. Both cases have `v_keys = 1`; therefore a provider rule cannot improve selection. Writer and re-find functions were not called.

## Negative and exclusion replay

| Provider | Strict candidates | Clean configuration candidates | Exclusion |
|---|---:|---:|---|
| Sydney | 7 | 0 | 5 pending official-link Layer 4 plus prior receipts; 2 are single-key existing-reader cases |
| Griffith | 8 | 0 | all 8 pending official-link Layer 4 plus prior ambiguity receipts |
| Western Sydney | 1 | 0 | pending plus prior receipt |
| University of New England | 2 | 0 | pending plus prior receipts |
| Torrens | 1 | 0 | pending plus prior receipt |
| RMIT | 0 | 0 | no current-hash exact 2027 page-preference case; earlier Batch 08 delta preserved |
| UTS | 0 | 0 | no current-hash exact case |
| Southern Cross | 0 | 0 | no current-hash exact case |
| Wollongong | 0 | 0 | no current-hash exact case |
| Murdoch | 0 | 0 | no current-hash exact case |

Negative boundaries also excluded manual bindings/locks, pages without a latest hash-matched reader result, non-unique CRICOS ownership, inactive links, pages lacking their own reporting-year 2027 proof, and any different field's date.

## Before and after

This batch made no live change.

| Measure | Before | After | Delta |
|---|---:|---:|---:|
| Sydney active `all.course_page_preference` rules | 0 | 0 | 0 |
| Sydney bindings re-pointed | 0 | 0 | 0 |
| Reader rules written | 0 | 0 | 0 |
| Layer 4 items changed | 0 | 0 | 0 |
| New admissions | 0 | 0 | 0 |
| Active cron jobs at final read | 22 | 22 | 0 |
| Manual locks at final read | 1 | 1 | 0 |
| G3 consumer surface | 75 functions / 48 relations / 0 drift | unchanged | 0 |

