# Academic entry reader proposals

Five provider-scoped drafts for the existing AER heading section reader. No global edits. **Review only.** A section rule can find supporting text but cannot prove a whole pathway, its edition or a numeric minimum. The proposal route is human-decided. Do not apply these rules to all stored copies without provider-wide regression and edition checks.

## What passed

| Provider | Pages tested | At least one line | Check edition and pathway | Year unproved | Other holds | No matching line after initial checks |
|---|---:|---:|---:|---:|---:|---:|
| University of Sydney | 30 | 28 | 23 | 0 | 5 | 2 |
| University of Western Australia | 101 | 83 | 29 | 0 | 54 | 18 |
| University of Tasmania | 18 | 3 | 3 | 0 | 0 | 15 |
| University of Wollongong | 36 | 31 | 0 | 25 | 7 | 4 |
| University of Southern Queensland | 24 | 6 | 0 | 6 | 0 | 18 |

The line-hit column overlaps the other columns. The four rightmost outcomes partition all 209 inputs. Before the test, none of these five providers had an effective aer.heading_sections rule. The five proposed values passed both security.reader_rule_check_v1 and the mapping shape check. All 209 prepared-text hashes matched the source query. The exact Pilot function returned at least one matching line on 151 pages. Only 55 survived this preliminary edition screen with 96 lines. There were 26 Firecrawl and 29 direct-read records in that subset. This is a purposely selected sample of existing gaps. The old baseline concerns this one rule only. It does not measure all AER coverage.

- Sydney uses a Qualifications block on a page explicitly labelled international for 2027. Preserve OR pathways and prerequisites such as registration or professional experience. An entry line alone can omit a companion requirement.
- UWA uses the 2027 handbook. A general handbook clause does not prove international applicability. Compare admission, grade and exception clauses together. The 101-page sample deliberately includes older and unrelated layouts.
- Tasmania starts at the international heading. Check evidence against the 2027 course overview and verify the whole course-specific pathway. Reject references to another diploma or a domestic section.
- Wollongong and UniSQ have relevant qualifications. A year beside fees or an intake is insufficient for entry. Keep those pages held pending course edition proof.
- Murdoch trial quotes clipped long conditions, Canberra did not yield a reliable 2027 result and the CQU sample offered links instead of full entry text. Do not recycle those pages under identical rules. Seek the linked stored academic source or another supported layout.

## Replay without a live write

1. Inspect [drafts.json](drafts.json). Each entry contains the exact existing service argument names, an explanatory reason and the derived mapping. The arguments are configuration proposals. Sending them to the setter changes live rules. Nothing here calls that setter.
2. Run [validate.sql](validate.sql) read-only. Require five rows, null baselines, no exception, null problem, and matching mapping and rule_md5. Recheck current scope, approved rules, locks, official link, registration, active row, provider control, pending decision and source hash before any integration. Stop that provider on drift. Any section approval remains separate.
3. Run [prepared.sql](prepared.sql) in batches, keeping the JSON array of cid, pid, eid and body outside Git. This is a fixed historical sample for exact replay. Recheck the same live bindings separately with [eligible.sql](eligible.sql). A different result is possible as other lanes work.
4. With Node 24+ and [Pilot at the inspected commit](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep/aer-table-map.ts), run the following from this directory.

```sh
node replay.mjs /path/to/Pilot/supabase/functions/coverage-sweep/aer-table-map.ts /private/export.json
```

5. Compare with [results.json](results.json). The harness checks the whole input file against [manifest.json](manifest.json) and all quote locations, empty numeric fields, skipped test text, missing heading, stop boundary, duplicate line and line limit. Text preparation was replayed from stored page_text_v1 results. Production aer_section_read downloads the stored source and runs readPageText before aerHeadingSectionRead. Verify that step on original stored HTML in an authorised rehearsal. The offline edition and risk screens are not new engine features. They do not authorise activation.
6. [Priority records](review-55.csv) are a worklist only. A truncated quote, partial pathway, missing audience, incompatible year, manual lock, stale source or pending review blocks admission. Re-evaluate current central and course evidence first. Do not create another Layer 4 item for the same decision. A human decision must cover all conditions.

Diagnostic snapshot on 13 December 2026 AEDT. No live reader jobs, ingestion, catalogue writes or paid calls.
