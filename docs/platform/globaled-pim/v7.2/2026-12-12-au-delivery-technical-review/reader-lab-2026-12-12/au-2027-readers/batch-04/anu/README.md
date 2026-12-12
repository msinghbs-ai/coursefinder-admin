# ANU international tuition • repeat admissions

All three 52-week courses were unpublished at the check. Each previously inactive 2027 annual row records COORD-20261205-016 / f1_per_unit_fee at 07:14 AEDT on 5 December. The new rows use the same amounts through different source keys.

| CRICOS | Programme | A$ admitted | CRICOS tuition total A$ | Bulk receipt | Melbourne admission |
|---|---|---:|---:|---:|---|
| 048422D | Graduate Non-Award Culture, History and Language | 1,200 | 53,110 | 141 | 12 Dec 09:52 |
| 048424B | Graduate Non-Award (Law) | 1,140 | 56,120 | 2151 | 13 Dec 07:07 |
| 048425A | Graduate Non-Award (Engineering, IT) | 1,200 | 56,120 | 2214 | 13 Dec 07:12 |

[Six fee rows, evidence, hashes and receipts](history.csv). Each current receipt joins through course, field, year, evidence and the exact fee ID. All three proofs are portable and match the stored hash. The old and replacement rows for 048422D even use the same evidence ID. For the other two the receipt evidence differs from the coverage binding. No fee lock or pending fee review was found on these three.

**Basis remains disputed.** Each prepared ANU page explicitly describes an indicative annual amount and a standard 48-unit annual load. The earlier decision described a per-unit price. The CRICOS tuition rows are registered course totals with no fee year. These facts justify review. None establishes a replacement amount. Do not multiply by 48, substitute a register amount or infer a minimum.

The bulk path checks active fees and uses a D74 key. The old page keys were inactive. The native writer keys conflicts by course, source and source fee key. The existing inactive records did not prevent re-entry. A withdrawal alone leaves recurrence possible. Preserve both histories and route any containment and subsequent correction through the authorised lane only.

## Rejected test

Tested an exclusion limited to these registrations, amounts and the Academic Year 2027 heading on active fees v14 and latest qualified v17. Both mapping checks passed. [Offline comparison](rejected-test.csv) covers five distinct old/current copies plus ten fee controls and six empty controls, each on both versions. Per version, 15 reads fell to 10. All 16 controls were unchanged. All five excluded copies became `no_match` and incorrectly returned `year_presence.fees_absent=true`. The pinned reader sorts the printed years then keeps the first 12. In these cases 2014–2025 fill the list before 2027. No exclusion pattern is supplied.

**Rule 0 blocker** — The current fee path can re-admit a previously withdrawn amount under a different key. A page-pattern exclusion also reports false absence. An exact prior-decision check and an explicit unresolved outcome need generic engine review outside this batch.
