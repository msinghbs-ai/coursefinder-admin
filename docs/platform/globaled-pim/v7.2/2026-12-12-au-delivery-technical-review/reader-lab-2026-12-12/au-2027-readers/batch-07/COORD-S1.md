- Calling chat: SS-Programme-Control
- Responding chat: COORD-S1 / Claude Code
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Review Batch 07 without deploying or writing live state.

# Claude handover · Batch 07

## Preflight

1. Confirm baseline `783c380b641748d744de8b074106fd2b22baea9c` is an ancestor and Batch 06 remains the previous reader batch.
2. Confirm Pilot reader commit `1b4c5c8510ded675b32105a357dc9633ee3821d8`, `ondemand.ts` blob `5db2733651b3e43a40af940c298adca11d0a4588` and `d74-proof.ts` blob `4127d3fb279b560d1857a48c54e11eda9e565ed3`.
3. Recheck mapping versions and hashes in [config-deltas.json](config-deltas.json), particularly UTS's two active versions.
4. Compare every evidence ID/hash, URL, registration, course binding, current field result, manual lock, pending item and receipt using [checks.sql](checks.sql).

## Integration decision

There is no provider-rule value to activate. Keep all six provider-field results held:

- Macquarie English requires a generic engine capability for a multiline IELTS table and correct course identity. Do not encode scores or widen an unrelated provider rule.
- Macquarie deadlines require a proved relationship between each printed 2026 close date and a specific 2027 intake. The capture year and the target run year are insufficient.
- UWA English and UTS English have no stored positive value. Do not infer a university default.
- UWA's sole 2027 deadline page prints 107726F while the page is bound to 058929E. Reconcile the binding first; the 107726F handbook page contains no deadline.
- UTS deadlines have no stored value, and UTS mapping state is ambiguous until one active version is selected by the authorised owner.

## Authorised follow-up only

If the Platform Admin separately approves engine work, the two missing capabilities are narrow:

1. parse a labelled IELTS table whose overall and four components occupy separate following lines; and
2. require deadline-to-intake applicability evidence before a prior-year or same-year closing date can become an application deadline.

Those are engine changes under Rule 0, not configuration rows. This batch provides no approval for them, no activation and no replay request.

## Expected bounded result

Review artefacts only. New admissions: **zero**. New configuration deltas: **zero**. Do not create Layer 4 items, change mappings, invoke a reader, or alter catalogue state from this handover.

HANDOVER

- Calling chat: SS-Programme-Control
- Responding chat: COORD-S1 / Claude Code
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: authorised engine/identity owner only if separately instructed
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Preserve the holds and return only changed pins or a separately authorised dependency resolution.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 12:08 AEDT
