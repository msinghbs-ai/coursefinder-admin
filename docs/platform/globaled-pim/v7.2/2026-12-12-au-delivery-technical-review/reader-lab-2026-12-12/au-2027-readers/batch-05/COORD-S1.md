- Calling chat: SS-Programme-Control
- Responding chat: COORD-S1 / Claude Code
- Actual agent / model / effort: Codex / Not exposed / Not exposed
- Assignment: Review Batch 05 without deploying or writing live state.

# Claude handover · Batch 05

## Integrate only if all pins still match

1. Confirm review-branch baseline `ae648cb310f0357dc164eafdea275c435407a355` is an ancestor and that UQ mapping version 20 remains active with mapping SHA `2ba4cf07ebd387de94afe5409bd92bec2ffe2b3afe9546d0e676db53f377cb50`.
2. Confirm the current UQ D74 rules SHA is still `d4f114a74a171dac9d73b8d2eb977e0382370207b6c33ddeea4d3b7f1b70f39d` and provider rule 111 still contains exactly `["Fee information for {year} is not yet available"]`.
3. Inspect [provider-rule.json](uq/provider-rule.json) and the [offline replay](uq/replay.mjs). The trial rules SHA calculated from the existing snapshot is `d45efb15850d87c163ed2d861755275215cf908575aad6e536542f381dfece24`.
4. If authorised to activate, use the existing `security.reader_rule_set_v1` integration lane only. Do not paste a database writer into this review branch and do not change the mapping.
5. Replay only the five evidence IDs and hashes in [cases.csv](uq/cases.csv). Recheck page identity, audience, quote-on-page, annual basis, target year, existing canonical value, locks, pending items, receipts and the active `on_filled=hold` rule at replay time.

## Stop conditions

- Stop if any URL, evidence hash, mapping, rule value, rule SHA, active-rule set, reader build, registration identity or receipt disposition changed.
- Do not admit a value merely because `year_disclaimer` changes to false.
- Do not relax UQ's filled-value/26-week safeguard.
- Do not treat the two negative controls as fees; they must continue to match the scoped disclaimer.
- Do not act on Deakin or ACU until their schedule qualification/identity blockers change materially.

## Expected bounded result

Five UQ older-only rows become eligible for the *next proof step*, not for automatic admission. The other two UQ older-only rows and all 20 further priority rows remain held. New admissions from this review batch: **zero**.

HANDOVER

- Calling chat: SS-Programme-Control
- Responding chat: COORD-S1 / Claude Code
- Actual agent / model / effort: Codex / Not exposed / Not exposed
- Next destination: authorised integration lane only after review
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Review pins and the one provider-rule delta; return changed blockers or integration receipts only.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 08:09 AEDT
