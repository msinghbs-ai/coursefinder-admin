# Sydney 00026A, PC-V73-30 step 4: offline preparation (S2-Calendar)

**Authority.** [PC-V73-20261214-30](https://github.com/msinghbs-ai/coursefinder-admin/blob/9e8e45972787a9c3af5388fe7f9e5200a4d330a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-30) approves the decision: seven HDR courses, option (a). Programme Control 20:25, 15 Dec (Admin #2650, item 4), sets the roles:
- **S2-Calendar** owns the offline preparation. This file is that preparation.
- **S1-UniFinder-Recovery** keeps step 4, but runs it only **after Engine-V74 A1 is deployed and inactive-version isolation has been demonstrated**, and within its original authority.
- **No live save or qualification now.**

**16 Dec 03:25 update.** COORD-S1 (#2907) cleared saves in order, with **S1-Build as the named operator** (one save per step, each read back). This step is save 4. G0 is now met. **G1 to G4 still apply.** The operator can read them at save time, or take them from the 07:00 export items A1 to A3.

**What this file is not.** It is not a call, a save or a qualification. S2-Calendar made no SQL, capture or setting change to produce it.

**Sources:**
- Recovery's [approval pack](../../../../v7.2/coord-s1/2026-12-14/SYDNEY-RESEARCH-CALENDAR-2027-APPROVAL-PACK.md), with stored evidence `391233e0`;
- S2-Calendar's [field map](INTAKE-CALENDAR-FIELD-MAP.md) and [emulation](calendar-path-emulation.py), traced from Pilot `c0267ba`.

## 1. Gates before step 4 (all must be true; each has an owner)

| Gate | Check | Owner | Evidence expected |
|---|---|---|---|
| G0 | A1 deployed, and a qualified-but-not-active version shown not to be read as active | S1-Build; S3-Release-QA verifies | QA entry on main. **Status 16 Dec 02:45:** A1 is deployed (Pilot #2266 merged 02:34 as `8c01f29b6`, migration `20261217170300` live, `coverage-sweep` deployed; S1-Build #2884, COORD-S1 #2886). **16 Dec 03:10: isolation demonstrated live** on real jobs via `security.d74_job_mapping_active_v1` (S1-Build #2903; COORD-S1 #2907). **G0 is met.** The reader container was deployed at 02:54 |
| G1 | Live `pg_get_functiondef` md5 of `security.calendar_decision_record_v1` and `security.d74_rule_b_v1` equals the bodies the migrations produce (field map, section 3) | S1-Build | md5 pair |
| G2 | The Sydney intake mapping's active version and its `calendar` block, as derived values: `year`, the period keys and dates, the `months` keys, `scope`, `default_intakes` | S1-Build part 2b-2 (requested) | Derived values, no page text |
| G3 | No Sydney 2027 calendar source or decision equivalent to this one already exists (the recorder refuses a duplicate; register or record only what is missing) | Operator, read first | Source and decision IDs or "none" |
| G4 | No Sydney lock, pause or open claim on the seven courses | COORD-S1 | Register line |

## 2. The mapping delta: merge, never replace (engine-traced)

The approval pack's step-4 block is written as a whole block: `{"year": 2027, "periods": {RP1–RP3}, "scope": …}`. The reader holds **one** `calendar` block per version (`m.calendar` in `coverage-sweep/ondemand.ts`). If the active version already has one, writing the pack's block as it stands would **replace** it.

| Field | Rule for the new version | Why (code) |
|---|---|---|
| `year` | Must be 2027. If the active block's `year` is not 2027: **stop and report**. Changing it would stop the existing periods dating the other year's rows | A period is dated only when `m.calendar.year === y` |
| `periods` | Union of the active keys and `"Research Period 1": "2027-01-01"`, `"Research Period 2": "2027-03-01"`, `"Research Period 3": "2027-07-01"`. If a key already exists with a different date: **stop** | Exact-key lookup `periods[period]` |
| `months` | **Unchanged.** Add no January, March or July entries for research | A month entry dates every month-only row in that month |
| `default_intakes` | **Unchanged, and must not be "true"** | `calendarIntakes()` in `d74-proof.ts` would give every course every period |
| `scope` | Informational only. It is copied to rows as `calendar_scope` and **does not filter** | So option (a) holds: any Sydney page printing "Research Period N" is dated on later reads, with all gates |

No other mapping field changes. The new version is derived from the **active** version, not from `max(version)`.

## 3. Order of operations (operator: Recovery)

1. Read gates G0 to G4. Stop on any failure.
2. If missing, register the source: `security.calendar_fact_source_register_v1(provider, '<391233e0 address>', reason, approved_by)`. Record SS-Programme-Control as the delegated decider (PC-V73-30) and the actual authenticated operator.
3. If missing, record the decision: `security.calendar_decision_record_v1(provider, 2027, '<address>', quotes, reason, approved_by)`, with exactly the three quotes in the pack. The emulation predicts acceptance with `year_basis = quote` (checks "recorder P1 RP1–RP3").
4. Save one version that is the active version plus the section 2 merge, then qualify it through the existing route (after G0 only).
5. **First course end to end: 0100200** (Doctor of Philosophy, Arts and Social Sciences). It is chosen because Recovery read both rows (RP1 and RP2), so it also tests the RP1 "1 January" watch-point. Expected: two rows, 2027-01-01 and 2027-03-01, each `ROW_VERIFIED`. Then the receipt, canonical read-back, and v3 parity reported separately.
6. Only if step 5 is exact, the other six, from stored pages only. Expected values:

| Course | Rows read by Recovery | Expected |
|---|---|---|
| 000704A | RP2, RP3 | 2027-03-01, 2027-07-01 |
| 068924E | RP2, RP3 | 2027-03-01, 2027-07-01 |
| 008408M | RP2, and a second row not yet read | 2027-03-01, plus a second row only if it prints RP1 to RP3 |
| 009061C | RP2, and a second row | as 008408M |
| 050922K | RP2, and a second row | as 008408M |
| 061144A | RP2, and a second row | as 008408M |

   Do not assume a second period is offered. A row with no printed period is not written.

## 4. Controls (offline-proved; the operator re-checks live)

| Control | Expected | Offline proof |
|---|---|---|
| RP4 (2026 only) | `RULE_B_NO_MATCHING_START`; the recorder refuses a 2026 line | emulation P1 checks |
| Census date offered as a start | refused by the recorder | emulation P1 checks |
| Wrong date on a research row | `RULE_B_DATE_CONFLICT` | emulation P1 checks |
| Research period not printed in the course quote | `RULE_B_PERIOD_NOT_IN_QUOTE` | emulation P1 checks |
| Teaching row ("Semester 1") at Sydney | unaffected by the new keys; dated only by an existing key and an existing decision | emulation P1 checks |
| Row with no read date | `RULE_B_NO_MATCHING_START`: the decision alone dates nothing | emulation P1 checks |
| 2028 target | not dated (the year in the block is 2027) | year rule |

## 5. Rollback and stop rules

- **Stop on:** a scope leak (a non-HDR or other-provider row dated), a refused quote, an identity conflict, or any unexpected data change.
- **Roll back with:** the existing calendar-withdrawal control (`withdrawn_at`) and the existing mapping rollback to the previous active version. Keep the receipts and escalate the affected rows.
- **Report:** previous and new version IDs, source and decision references, each course's reader-to-writer result, the receipt, the canonical value, and cost (expected $0: stored copies only).

## 6. Requested inputs (S1-Build part 2b-2; derived values only)

- G1: the two live function md5s.
- G2: the Sydney intake mapping's active version ID and its `calendar` block, as derived values.
- G3: Sydney intake-calendar sources and decisions for edition 2027 (IDs, period labels, dates, verdict, withdrawn or not).
- For the six partly read courses: per stored copy, the printed research-period labels (label only) for row 2.
