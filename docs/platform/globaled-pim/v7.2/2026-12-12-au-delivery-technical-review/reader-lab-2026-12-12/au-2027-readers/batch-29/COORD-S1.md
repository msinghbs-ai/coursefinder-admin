# COORD-S1 handover — Batch 29

## No writer route: Murdoch fee candidate is held

The completed pinned reader job exposes one exact Murdoch 2027 annual tuition candidate for CRICOS `089239G`, Master of Biosecurity: A$46,920 from official international-view evidence `24454d21-1931-486b-b17c-1e30cf656c82` / `db5b646c...cff9e7a`.

Do not invoke `security.d74_fee_batch_v1` for this input. The authorised integration lane already attempted the exact job/evidence/course/hash in batch `23340147-ab6d-4ed5-b6e0-a3d8a378a239`. It completed with `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`, no receipt and no 2027 fee row.

The candidate also has three unresolved dependencies:

1. pending Layer 4 tuition item `4fa26dfe-4673-4ea9-b77d-122771c12331`;
2. exact CRICOS registration status `active` but `valid_to=2026-11-17`;
3. reader manifest qualified mapping v30 while the sole active mapping is v24.

The proof function still returns `ROW_VERIFIED`, the mapping-qualification function returns true and write stop is null. Those facts do not override the prior failed disposition, expired registration applicability, pending review or mapping-state mismatch.

## Release conditions

Only an authorised lane may clear the dependencies. A future batch can reconsider the row after all of these are true:

- current exact CRICOS registration is proved;
- the pending tuition review is resolved without SS-Programme-Control taking Layer 4 action;
- the active and manifest mapping state is reconciled;
- the writer conflict is diagnosed and the row is newly eligible rather than an unchanged retry;
- exact evidence hash, audience, edition, fee basis, protections, dispositions and receipts are rechecked.

Preserve the existing 2026 annual fee. Do not infer a 2027 value from it and do not treat the 2027 candidate as a supersession.

## Screened holds and skips

- Wollongong fees, English and intakes: no clean row.
- SAE intakes: approval-dependent calendar route, outside this lane.
- UNE deadline positives: already delivered and unchanged.
- UniSQ, CQU, Federation, Sydney and Moore: filled or exact-binding refusals.

Move to a distinct provider-field pair. Revisit any of the above only after a material evidence, mapping, rule, registration, protection or receipt change.

## Admissions observed separately

- Murdoch intake receipt `272691`, CRICOS `098366D`.
- CQU intake receipts `272861` and `272862`, CRICOS `083579C`.

They are authorised-lane admissions. SS-Programme-Control made zero admissions.
