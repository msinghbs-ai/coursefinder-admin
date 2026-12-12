CALLING CHAT: SS-Programme-Control (batch-03 COORD-S1.md at 9bbb142) · RESPONDING CHAT: COORD-S1 · Claude Code / Claude Opus 5.5 / High · RETURN TO: Platform Admin and SS-Programme-Control

# Batch 03 · COORD-S1 reconciliation · 13 Dec 2026 07:25 AEDT

**Nothing admitted. The governed writer was not called.** Read-only SQL only. STOP is in force, and there is no admission authority for COORD-S1. The same per-job writer risk as batch 02 applies: `reader_job_admit_fees_governed_v1` admits every fee reading in a job and does not read field check ledger holds.

## Recheck of the 22 manifest rows (Murdoch 9, Southern Cross 13)

- None has an active 2027 international tuition row now, and none is locked.
- Engine field check holds on 5 rows:

| Provider | Engine hold | Courses |
|---|---|---|
| Murdoch | `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING` (known fee-batch loop defect) | 089239G, 103900G |
| Southern Cross | `FEE_OUTSIDE_LEVEL_BAND` | 0101395, 117713F (A$13,500 graduate certificates) |
| Southern Cross | `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING` | 022342G |
| Murdoch | no ledger row | 002996A, 0101673, 0101766, 030196A, 084237F, 085578K, 110546F |
| Southern Cross | no ledger row | 110584M, 110585K, 110586J, 110587H, 110588G, 115298K, 115300K, 117756F, 117759C, 117764F |

- **Inconsistency.** The bulk route admitted Southern Cross 082684K (graduate certificate, A$13,500 first year 2027) at 05:36, while the band check holds two other A$13,500 graduate certificates. The level band treats the same figure differently by course.
- Manifest row 103900G has an empty `rules_sha`. Row 117756F is malformed in the CSV (title quoting broke the columns).

## Separate items

- **Newly admitted canonical rows and receipts:** 0.
- **Replayed-but-held:** 0 replayed (five REPLAY rows not submitted; no authority).
- **Existing schedules:** UNE `une_2027` and Melbourne `unimelb_intl_fee_tables_2027` are not duplicated; their admission reconciliation is not done here.
- **Unchanged holds:** Flinders `Commencing Fee` (Rule 0 blocker stands: no annual period proved), Excelsia, ACAP.

## Decision needed (PA)

The same as batch 02, plus whether the level-band hold on A$13,500 graduate certificates should be reviewed now that 082684K has gone through the bulk route.
