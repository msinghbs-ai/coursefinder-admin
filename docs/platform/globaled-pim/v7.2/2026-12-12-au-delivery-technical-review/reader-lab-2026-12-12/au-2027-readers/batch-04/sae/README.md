# SAE University College • 2027 international tuition

**One paired draft for offline review.** The live provider rule 248 accepts a fee quote or the mapping's year context. Qualified v12 gets that context from the intake start date. Only intakes v8 is active in the module table. Stored reads used several builds and rule hashes. Rehearsing v12 does not establish that a fee module is active.

| Input | Effect |
|---|---|
| [Provider rule](provider-rule.json) | Exact argument names for security.reader_rule_set_v1. Narrow fees.year_sources to quote for this provider only. This affects future fee proofs across editions. No intake rule or global change. |
| [Mapping patch](mapping.patch.json) | Overlay only patterns.fee_page_year and fee.year_rule on the exact latest v12 object. Keep all sibling keys. Require the observed international label, one or two unit-cost entries with grouped AUD prices and the labelled annual 1.0 EFTSL figure. Remove the unrestricted intervening text match. |
| [Validation](validation.json) | Separate hashes for the effective snapshot without an active fee mapping and the v12 rehearsal with mapping context. The two stable validators accepted the candidate. The proposed hashes are offline comparisons. |

The rule on its own still accepts an unrelated 2027 date inside the old fee capture. The mapping on its own still accepts the start date. Review them together. The service mapping shape is the complete object after the two path replacements. Never submit the partial object as a mapping.

## Evidence and scope

[Fee history](fee-history.csv) contains 62 stored 2027 tuition records, 29 active and 33 superseded, for 29 active courses open to international students. Twenty registrations have both A$27,960 and A$29,640 in this edition. Nine have one recorded figure. All 29 courses are unpublished. The stored year quote in all 62 records comes from the February 2027 start date. Only two active fee rows still use the exact coverage binding at review time. The receipts and prior rows are retained for review alone.

[Three stored schedule/index copies](schedule-index.csv) at the two SAE URLs had prepared text. The international payments page references a 2027 fee schedule. The stored schedule landing text does not provide a dated course-to-amount table. The 2027 student amenities fee is separate. Neither annual price can be selected on this basis.

## Pinned test

Pilot [1b4c5c85](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep), confirmed build `8932310b5ecc`. Verified both source blob IDs. Ran the actual readFields, printedIdentity and feeChecks functions offline with the TypeScript types removed by Node 26.15.0. The replay used stored, hash-matched prepared text with no HTML argument. No network job or raw HTML parity test.

| Measure | v12 and rule 248 | Paired trial |
|---|---:|---:|
| Distinct evidence IDs from the 62 rows | 58 | 58 |
| Exact primary code and same international fee amount | 58 | 58 |
| D74 target_year true | 58 | 0 |
| Previously read amounts changed | 0 | 0 |
| Actual writes | 0 | 0 |

[Results per copy](replay.csv) and [controls](controls.json). All 58 full reader outputs were unchanged. Only target_year changed in the fee checks. Seven synthetic proof tests include explicit target, wrong edition, no year, numeric substring, and separate valid 2026 and 2028 contexts. Five combined tests cover the original panel, embedded start date, domestic heading, mixed audience and price range. No synthetic value is evidence for an admission.

The current fee panel has **no printed fee year in the matched quote**. This draft prevents near-term unsafe proof. It cannot recover a dated fee from this template. It would also hold valid amounts without a dated quote in other editions. The raw field reader can still return 2027. A route bypassing proof or using cached prior candidates could still promote it. Preserve existing editions. Require fresh proof on the intended settings, with the year tied to the fee and exact registration. No changes to the current `supersede_if_differs` policy. No automatic withdrawal or application.

[Reproduction inputs](replay-input.sql) and [offline harness](replay.mjs). Run the first check in [checks.sql](../checks.sql) before replay. Verify the exact pins, assemble the single config object and append its copies array from the six read-only selects in memory. Pipe the JSON to `node --experimental-strip-types replay.mjs /path/to/Pilot/supabase/functions/coverage-sweep`. Keep source text private. The script checks the [index](test-index.json) and fails on drift. The in-memory test body passed 729 comparisons including all 12 controls. Node syntax was checked separately. No CLI end-to-end stdin run, live qualification, consumer test, CI or activation.
