Calling chat: Platform Admin
Responding chat: SS-Programme-Control
Actual agent / model / effort: Codex / GPT-5.6-sol / Not exposed
Assignment: Continue AU 2027 reader drafts from Batch 01 without live changes

# AU 2027 university readers · Batch 02

13 December 2026 AEDT · **Seven priority provider-field pairs plus one distinct next-pair check.** Review artefacts only. No service invocation, live write, activation, Layer 4 item, paid call, capture, deployment, schedule, setting, approval or external message occurred.

## Material result

This batch found **no safe new provider mapping delta**. That is a positive control, not an empty scan:

- **ANU fees:** 16 older-only courses already have exact 2027 reader outcomes with complete D74 fee proof. Ten are on confirmed build `8932310b5ecc`; six are on superseded build `d844fd813447` and must be replayed before any write.
- **Swinburne fees:** one additional older-only course, 063370G, has complete D74 proof on the confirmed build.
- **Newcastle fees:** five outputs labelled 2027 fail both `target_year` and `basis_proved`. They are held; a fee year cannot be borrowed from intake dates.
- **UNSW and ECU fees:** current stored course pages contain no course-applicable 2027 tuition value. A regex change would only make old data easier to mislabel.
- **CQU fees:** the official 2027 guide is useful but the pinned Pilot schedule reader accepts CRICOS-shaped row identifiers only. CQU degree rows use provider course codes: 90 degree rows contain a provider code, zero contain a CRICOS code. Configuration cannot express that parser change.
- **CSU and Deakin intakes:** the three older-only cases have no course-applicable 2027 start date. The two CSU pages explicitly report no international offering.
- **Moore College fees:** the next distinct pair prints 2027 unit prices, but not a 2027 annual total. The existing 2026 annual amount must not be re-dated or annualised.

## Integration order

1. Re-read the six ANU rows on confirmed build `8932310b5ecc`.
2. Recheck the ten confirmed-build ANU rows and Swinburne 063370G immediately before the governed writer.
3. Use the existing governed reader-job fee path. Do not create a new mapping or a Layer 4 item.
4. Keep Newcastle, CQU, UNSW, ECU, CSU, Deakin and Moore held for the recorded reasons.
5. Skip any row whose evidence, build, mapping, lock or canonical value changed.

[Claude handover](COORD-S1.md) · [tested outcomes](tested-output.md) · [fee candidates](fees/qualified-existing-outcomes.csv) · [priority status](fees/pre2027-priority-status.csv) · [intake cases](intakes/older-only-cases.csv) · [read-only recheck](checks.sql) · [checkpoint](CHECKPOINT.csv)

## Counts

| Measure | Before | After this review |
|---|---:|---:|
| Canonical admissions | 0 | 0 |
| Provider mappings saved or activated | 0 | 0 |
| Layer 4 items | 0 | 0 |
| Confirmed-build fee outcomes with complete D74 proof | 0 identified in Batch 01 | 11 |
| Superseded-build fee outcomes requiring replay | 0 identified in Batch 01 | 6 |
| Newcastle false-ready outputs held | 0 identified in Batch 01 | 5 |
| Older-only intake cases closed without inference | 0 | 3 |

No repeated empty scan is requested. Continue from the next unreviewed provider-field pair after Claude has reconciled this batch or a stored-evidence dependency changes.

HANDOVER
Calling chat: Platform Admin
Responding chat: SS-Programme-Control
Actual agent / model / effort: Codex / GPT-5.6-sol / Not exposed
Next destination: COORD-S1
Receiving agent: Claude Code
Recommended model / effort: Highest available / High
Required action: Apply the bounded integration sequence in COORD-S1.md under Master Plan §3b; keep all live actions in the authorised integration lane.
Return response to: Platform Admin and SS-Programme-Control
Finished: 13 Dec 2026, 04:09 AEDT
