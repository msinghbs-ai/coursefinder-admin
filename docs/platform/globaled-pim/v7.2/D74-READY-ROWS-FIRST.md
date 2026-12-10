# D74 ready rows first (CF-247 PR O)

**Approval:** approved by name by the Platform Admin, 10 Dec 2026 21:13 AEDT ("correct your mistakes and admit the data asap"), relayed by COORD-S1 (relay 2509). Design note: relay 2511 (S2BUILD-20261210-2128).
**Lane:** S2-Build. **Pilot migration:** `20261214230000_cf247_d74_ready_rows_first.sql`. **Spec:** `tests/uat/cf-247-d74-ready-rows-first-contract.spec.mjs`. **Builds on:** PR L (stored page proofs) and PR N (no prior-batch gate).

## Problem

PR N removed the gate on read-backs, but La Trobe's 104 proved intake rows (job `163505bc`) still waited. Three things held them back:

- **Job order.** The intake picker takes one job per university per round. Within a university it puts never-batched jobs first: 34 of La Trobe's 63 jobs in the look-back. The job holding the 104 rows had batched once at 19:10, so it waited behind all of them.
- **Fixed cutoff.** The intakes tick stopped after a fixed 15 s, a G2 breach. That allowed only one or two jobs per tick.
- **Validator hold.** COORD raised the `validator.*` batch sizes at 19:20. That changed the validator md5 and held all D74 admission for 56 minutes, until the validator was qualified again.

Admission rules do not change.

## Design

1. **Ready rows first.** `security.d74_ready_rows_v1` counts a job's proved rows (`ROW_VERIFIED`, `ROW_SUPERSEDES`) that have no disposition yet. It reads PR L's stored page proofs for the current inputs key.
   - Both D74 pickers (`d74_field_candidates_v1`, `d74_intake_candidates_v1`) order a university's jobs by this count. It comes after an official-link recheck and ahead of never-batched jobs.
   - A job with no stored proofs counts 0 and keeps its old place.
2. **Intakes cutoff is a setting.** `d74_intakes_tick_v1` reads `d74.intakes_tick_seconds`, the same way the fees/English tick reads `d74.fields_tick_seconds`.
3. **Size changes never void the validator qualification.** `security.pilot_write_validator_md5_v1` now leaves out the validator settings measured in receipts or as a share: batch sizes, read-backs per run, and the oldest share. It already left out the two switches.
   - Still in the md5: the validator's code, targets, routes, and every other validator setting (look-back, recheck, revalidate, require qualification).
   - Changing the md5 formula changes the md5 itself. So the migration runs the existing 44-case qualification (`security.pilot_write_validator_qualify_v1`) only when the validator was qualified just before, and it fails unless that run passes. An unqualified validator stays unqualified.

## Settings (G2)

| Key | Default | Range | Used by |
|---|---|---|---|
| `d74.intakes_tick_seconds` | 30 | 5 to 100 s | `security.d74_intakes_tick_v1` |

## Governance

- G1: no new job.
- G3: untouched.
- Nothing is dropped.
- Every edited live body was md5-checked first, and each edit point is found exactly once.

## Status log

- 10 Dec 2026 21:28 AEDT: built; pre-flight passed. La Trobe job `163505bc` is left as it is: COORD started it at 21:14.
- 10 Dec 2026 21:30 AEDT: rehearsal 48524293170 passed and was rolled back (md5 89551713). The validator qualified under its new md5 inside the rehearsal. Note: this release changes the D74 build key, so stored page proofs are proved again once under the new key.
- 10 Dec 2026 21:35 AEDT: merged and live (admin #1901, Pilot #2184, migration `20261214230000`). The validator qualified under its new md5 in the release (qualification 37, 21:35:33 AEDT), and `d74.intakes_tick_seconds` is 30.
- 10 Dec 2026 21:47 AEDT: fault found. `d74_ready_rows_v1` counted only proofs of the current inputs key, so after the re-key La Trobe `163505bc` counted 0 and another La Trobe job was picked first. Correction (migration `20261214231000`, under the same approval): the count reads the newest stored proof of each page, whatever its key.
- 10 Dec 2026 22:45 AEDT: rotation fix approved by name (Platform Admin, 22:22, relay 2525) and shipped as part of PR O, migration `20261214232000`. Universities now rotate by their last attempt (batch or judgement), not their last batch, so universities with empty jobs no longer hold the front of the list.
- 10 Dec 2026 23:13 AEDT: La Trobe `163505bc` final. Proved again under the current key, it has nothing left to write: FIELD_ALREADY_FILLED 260, RULE_B_NO_MATCHING_START 39, binding missing 7, ROW_VERIFIED 0. Job `e8c22244` at 21:51 had already written the waiting rows. La Trobe admitted 146 intake rows today. Handback relay S2BUILD-20261210-2313.
