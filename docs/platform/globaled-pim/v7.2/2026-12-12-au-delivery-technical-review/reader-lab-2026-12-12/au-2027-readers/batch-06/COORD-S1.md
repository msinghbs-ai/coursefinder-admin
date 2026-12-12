- Calling chat: SS-Programme-Control
- Responding chat: COORD-S1 / Claude Code
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Review Batch 06 without deploying or writing live state.

# Claude handover · Batch 06

## Preflight

1. Confirm review baseline `bb078b7b5173159c8e03e62428b6225a7ee3604c` is an ancestor.
2. Confirm ACU mapping v23 SHA-256 `4d8b65a104db87e18d976a77a15a07b9fb62eee3c199e2b99887138d930922cc`, rule 277 and current value MD5 `682db0ba601f46522e2473723b05b42a`.
3. Confirm VU mapping v26 SHA-256 `0ba90abccf115090700ef663794ea7b7af2eaea7e05ea3915cbb3ebc02dd528f`, rule 174 and current value MD5 `dbb0486627854424b5e09fbbba82a274`.
4. Confirm the writer definition MD5 is still `66c2fd7bbcc48be983441d09d3093bd2` and both proposed values still pass `security.reader_rule_check_v1`.
5. Compare every evidence ID/hash, URL, course binding, audience, active row, pending item and manual lock in [cases.csv](cases.csv).

## Integrate narrowly

- Use `security.reader_rule_set_v1` through the authorised configuration lane only. The exact call shapes are in [config-deltas.json](config-deltas.json).
- ACU: add one kind phrase, `Graduate Certificate`; do not broaden the heading, audience or stop boundary.
- VU: add only the three skip phrases; do not remove the Entry requirements heading because 0101340 depends on it.
- Do not create or decide Layer 4 items as part of reviewing this batch.
- Exclude VU 064447F and 077582C from any replay because they already have pending items.
- Reconcile the shared evidence binding for 116633C/116634B before replay. A correct rule cannot repair wrong identity.

## Separate hold

Torrens English needs a current-build re-read of two exact hashes. Do not add a provider workaround for the already-corrected generic full-stop band-score defect.

## Expected bounded result

Two provider-rule values become eligible for authorised activation. ACU can expose one complete alternative to the existing human decision flow. VU stops proposing 24 generic rows in the tested cohort while preserving 23 course-rule rows. New admissions from this review: **zero**.

HANDOVER

- Calling chat: SS-Programme-Control
- Responding chat: COORD-S1 / Claude Code
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: authorised configuration lane after pin review
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Return changed pins, activation receipts and bounded replay results only; no code or new PR.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 10:05 AEDT
