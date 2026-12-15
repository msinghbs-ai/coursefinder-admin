# COORD-S1 handover — Batch 38

## Decision

Close out the current AU 2027 reader-building scan. There is no current non-overlapping service-compatible provider delta. `config-deltas.json` is intentionally empty.

## Why

- 20 current field pairs: no English mapping qualifies; aligned fee proofs are 131 filled and 17 held.
- 10 current intake pairs: 118 filled, 154 held, one candidate returns no proof row.
- 20 current deadline pairs: none has an active qualified deadline mapping.
- S2-Link already owns the 155 binding-missing link keys, so SS-Programme-Control did not overlap them.

## Holds to preserve

- Never infer annual international fees for University of Divinity or UQ College.
- Preserve University of Wollongong's session-basis conflict; do not annualise.
- Preserve SAE Rule B until an approved calendar is registered.
- Preserve Griffith and UniMelb course-binding holds until exact official-course identity is resolved.
- Preserve UQ College's zero-row intake candidate as no offer, not a negative fact.

## Wake conditions

Reopen only for a changed current evidence hash/key, active qualified mapping, registered exact fee-basis policy, approved calendar, resolved exact binding, changed reader/proof contract, or new official 2027 stored evidence.

No integration action is requested. External intake receipt `285216` is reported separately; SS-Programme-Control made zero admissions.
