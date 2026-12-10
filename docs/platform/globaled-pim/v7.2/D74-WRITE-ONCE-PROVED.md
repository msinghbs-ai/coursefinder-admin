# D74 write once proved (CF-247 PR N)

**Approval:** approved by name by the Platform Admin, 10 Dec 2026 19:35 AEDT, relayed by COORD-S1 (relay 2476). Design note: S2BUILD-20261210-2015 (relay 2490).
**Lane:** S2-Build. **Pilot migration:** `20261214220000_cf247_d74_write_once_proved.sql`. **Spec:** `tests/uat/cf-247-d74-write-once-proved-contract.spec.mjs`. **Builds on:** PR L (`D74-CHECKPOINTED-PROOFS.md`).

## Problem

Seen live at La Trobe, 10 Dec 19:33:

- Batch `e9758f13` (15 intake rows, written 19:10) was still `awaiting_readback` 23 minutes later.
- Every later La Trobe batch was held `PRIOR_D57_BATCH_PENDING_OR_STOPPED`, although 108 rows were proved and ready.
- The read-back waits for the website and Zoho to show the value. So a check that is not a write was holding the next write.

A second problem: during the switch-over to container proofs (PR J), a page could be proved twice, once in the container and once in the database.

Admission rules do not change: GOLD2 identity, the quote, the year, the international view, manual locks, Layer 4 holds and golden-page holds.

## Design

1. **One proof per page.** `security.d74_container_pages_v1` names the pages whose container proof meets PR J's own conditions, page by page:
   - `d74.proof_source = container`;
   - the reading carries a `d74_proof` block for the year, on the current rules sha;
   - its candidates are portable;
   - equivalence is clean for the field, build and sha.

   The fee, English and intake picks take the container's rows for those pages and the database proof (PR L's stored chunks) for the other pages, never both. PR L's readiness, claims and prover cover only the database pages, through `security.d74_proof_kind_pages_v1`. English tests have no container proof, so they cover every page.
   - When every page is container-proved, the result is exactly J's candidates path.
   - When none is (as now, with `d74.proof_source = db`), the result is the database path as before.
2. **No prior-batch gate.**
   - The `PRIOR_D57_BATCH_PENDING_OR_STOPPED` check is removed from the fee, English, intake, closing-date and duration batches.
   - The awaiting-read-back exclusion is removed from the candidate pickers (`d74_field_candidates_v1`, `d74_intake_candidates_v1`, `d74_extra_candidates_v1`) and the promoter.
   - The fee/English and intake ticks write a job's batches back to back (`security.d74_job_batches_v1`) while the tick's time setting lasts, up to `d74.batches_per_job_per_tick`.
3. **Validation alongside writing.** The validator and the consumer read-back keep running in the ticks, bounded by their own settings, and hold nothing back. Every write keeps its receipt. Outcomes stay valid, invalid or cannot_validate.
4. **Stop rule.** `security.d74_write_stop_v1` stops a university's writes of a field when its invalid share of that field's receipts, written in the last `d74.write_stop_window_hours`, passes `d74.intake_max_invalid_pct`. This uses the existing test, `security.d74_batch_must_stop_v1`; there is no separate fee or English setting today. The existing row holds still apply.
   - The pickers skip a stopped university without judging it, so it resumes when the share recovers. A stopped batch answers busy `INVALID_SHARE_STOP`.
   - "Consumer not showing" is reported (validator lag) and never stops writing.
5. **Telemetry.** `pipeline.d74_write_runs` records each tick that wrote or saw a stop: rows written, batches, seconds per 1,000 rows, validator lag (the oldest D74 receipt in the window with no outcome), the invalid share, and the stops with their reasons.

## Settings (G2)

| Key | Default | Range | Used by |
|---|---|---|---|
| `d74.batches_per_job_per_tick` | 20 | 1 to 500 batches | `security.d74_job_batches_v1` |
| `d74.write_stop_window_hours` | 24 | 1 to 336 hours | `security.d74_write_stop_v1` |

Batch size stays `d74.field_rows_per_batch` / `d74.intake_rows_per_batch`, and time per call stays `d74.fields_tick_seconds` and the intakes tick's time.

## Governance

- **G1:** no new job.
- **G3:** no consumer object is touched.
- **Nothing dropped.**
- Every edited live body was md5-checked, and each edit point is found exactly once.
- PR L's own functions (the picks, readiness, claim and prover) are replaced whole after their md5 check.
- A final check refuses the migration if any D74 batch still holds the prior-batch gate.

## Target and test

- **Target:** proved data written within 20 minutes.
- **Test:** La Trobe first, hands-off, then all AU. The figures go in the status log below.
- **Dependency:** the D74 ticks are currently held `VALIDATOR_QUALIFICATION_REQUIRED` (relay 2488). Raising the `validator.*` settings changed the validator md5. Writing resumes when `security.pilot_write_validator_qualify_v1()` passes.

## Status log

- 10 Dec 2026 20:20 AEDT: design note posted (relay 2490); migration and spec written; pre-flight passed; rehearsal started.
- 10 Dec 2026 20:25 AEDT: rehearsal (run 48512602789) passed and was rolled back, migration md5 7035bd8f. Probe:
  - La Trobe intakes stop rule: none.
  - Container pages on a 600-page job: 0, as expected while `d74.proof_source = db`.
  - English test kind pages: 600.
  - Readiness: false, as no checkpoints exist yet.
  - Pickers: 4 fee/English and 2 intake candidates, where providers with a pending read-back used to be excluded.
- 10 Dec 2026 20:28 AEDT: merged and live (admin #1899, Pilot #2183, migration `20261214220000` is the live head). No D74 batch holds the prior-batch gate any more.
- 10 Dec 2026 21:05 AEDT: La Trobe measured, hands-off. The 20-minute target is not met. Job `163505bc` still holds 104 `ROW_VERIFIED` intake rows, unwritten. They wait behind 34 never-batched jobs in the intake picker's order (one job per university per round), and the intakes tick has a fixed 15 s cutoff. All AU since 20:28: 79 batches, 75 rows admitted, 0 stops, 0% invalid share, validator lag at most 314 s. Proposed engine fix (relay 2506), awaiting approval: order jobs by the proved rows not yet written, and make the intakes cutoff the setting `d74.intakes_tick_seconds`.
