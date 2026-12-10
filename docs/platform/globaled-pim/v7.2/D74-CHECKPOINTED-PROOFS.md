# D74 checkpointed proofs (CF-247 PR L)

**Approval:** approved by name by the Platform Admin, 10 Dec 2026 19:24 AEDT ("implement it straight away"; lifts the freeze for this PR only), relayed by COORD-S1 (relay 2466). Design note: S2BUILD-20261210-1935 (relay 2474).
**Lane:** S2-Build. **Pilot migration:** `20261214210000_cf247_d74_checkpointed_proofs.sql`. **Spec:** `tests/uat/cf-247-d74-checkpointed-proofs-contract.spec.mjs`.

## Problem

Each D74 batch (fees, English, intakes) computed its field's proof over the **whole reader job** before taking its 40 rows: `security.d74_<field>_proofs_pick_v1` calls the proof function, and the proof reads every page of the job through `security.d74_course_pages_v1`. On a large job (600 to 1,350 pages) that one query can pass the 120 s statement limit. It then rolls back with nothing recorded. The same job is picked first again at the next tick, so it blocks every job behind it. With every limit now at its maximum (COORD-20261210-1925-MAX), this happens more often.

## Design

No proof rule, reason or outcome changes. The change adds one seam and works around it.

1. **Page scope.** `security.d74_course_pages_v1` keeps only the pages a proof chunk names when the transaction setting `cf.d74_proof_pages` is set. When it is unset, the function is unchanged. Every page proof (fees, English IELTS, English tests, intakes) reads its pages only through this function and has no cross-page window. So a page's proof rows are the same whether it is proved alone or with the whole job.
2. **Stored page proofs.** `pipeline.d74_proof_checkpoints` holds each page's proof rows, or none. The key is (job, kind, year, page, page copy SHA-256, inputs key). The inputs key is the existing `security.d74_job_inputs_key_v1`, covering:
   - reader rules;
   - mapping state;
   - calendar decisions;
   - `d74.*` settings;
   - the D74 build.

   A change to any of these proves the page again, and so does a stored proof older than `d74.proof_checkpoint_max_age_minutes`.
3. **Claim, then prove, in separately committed steps.**
   - **Claim.** A batch whose job proofs are not ready calls `security.d74_proof_claim_v1`. It claims the next chunks of unproved pages: `d74.proof_chunk_pages` pages per chunk, at most `d74.proof_claims_per_job` open per job. It then answers **busy `PROOF_CHECKPOINT_PENDING`**. The job is judged *busy*, so it is picked again. It is never judged "no rows", so it can never be marked complete early.
   - **Prove.** The rollup target `d74-proof-chunks` (`security.d74_proof_prove_v1`, priority 7, after both D74 ticks) proves claimed chunks while its time used, plus 1.5 times its last chunk, stays under `d74.proof_call_seconds`. It stores every page of each chunk.
   - **Cut-off runs.** A run cut off by the statement limit loses only its own work. The claims were committed before it and stay open. The next claim step (`security.d74_proof_account_v1`) counts the attempt once, from the scheduler's committed due minute: the prover started after the claim and did not end normally (a normal end marks every open claim as seen).
   - **Poison chunk.** A claim already attempted is proved alone. After `d74.proof_park_after_timeouts` attempts its job is **parked**:
     - a row in `pipeline.d74_proof_parks`;
     - the answer **held `PROOF_TIMEOUT_PARKED`**, judged held, so the pickers skip the job until its inputs key changes;
     - one platform alert (`d74-proof-parked:<job>:<field>:<year>`).

     The queue moves on.
4. **Batches.** When a job's stored proofs are complete, the fee, English and intake picks read their rows from them (`security.d74_proof_rows_<kind>_v1`). The English test batch reads them through `security.d74_english_test_proofs_ck_v1`. The pick, duplicate, supersede and disposition logic after the read is unchanged. The candidates path (PR J) and the container promoter do not run the page proof, so they are unchanged.
5. **English block rules once per call.** `security.ielts_named_block_v2(text, rules)` is built from the live v1 text, with its four reader rule reads moved to a parameter. `security.ielts_block_rules_v1()` reads those four values, and the English proof reads them once per call (an uncorrelated sub-select). `security.ielts_named_block_v1` is now a wrapper with the same answers, used by the mapping census.
6. **Telemetry.** `pipeline.d74_proof_runs` records three kinds of row:
   - prove runs: claims, pages proved, pages already proved for the jobs touched (resumed from), time, and time per 100 pages;
   - counted cut-off runs;
   - parks.
7. **Equivalence.** `security.d74_proof_equivalence_v1(provider, job, field, year, chunk)` is read-only. It compares the whole-job proof with the same proof made chunk by chunk, per page and per row.

## Settings (G2)

| Key | Default | Range | Used by |
|---|---|---|---|
| `d74.proof_chunk_pages` | 25 | 1 to 500 pages | `security.d74_proof_claim_v1` |
| `d74.proof_claims_per_job` | 8 | 1 to 100 chunks | `security.d74_proof_claim_v1` |
| `d74.proof_call_seconds` | 30 | 5 to 90 s | `security.d74_proof_prove_v1` |
| `d74.proof_park_after_timeouts` | 3 | 1 to 20 runs | `security.d74_proof_account_v1` |
| `d74.proof_checkpoint_max_age_minutes` | 120 | 10 to 1440 min | `security.d74_proof_ready_v1` |

The only fixed values are the field-to-kind map and the 1.5 times safety margin. Both are marked `-- fixed:`.

## Governance

- **G1:** one catalogued rollup target, `d74-proof-chunks`. The cron count is unchanged.
- **G3:** no consumer object is touched.
- **Nothing dropped.** Every edited live body was md5-checked first, and each edit point is found exactly once.
- **Edited in place:** `d74_course_pages_v1`, the three pick functions, the four batch functions, `d74_english_proofs_v2` and `ielts_named_block_v1`.

## Release checks

- **Pre-flight:** passed.
- **Rehearsal:** a rolled-back live run with an equivalence probe on a 450-page job (English, chunk 25), plus the English whole-job proof hash against the same hash taken just before the migration.
- **After merge:** the equivalence on 5 large jobs (fees, English, intakes), the first prove runs, and telemetry are recorded in the status log below.

## Status log

- 10 Dec 2026 19:45 AEDT: design note posted (relay 2474); migration and spec written; pre-flight passed.
- 10 Dec 2026 19:45 AEDT: rehearsal (run 48507443572) passed and rolled back, migration md5 f37d1f4f. Probe on a 450-page job: English whole-job proof hash `c8eea08d9ec5a8b3170e5d8e4b94fe25` matches the hash taken just before the migration (so the block rules refactor gives the same answers). Chunked (25 pages) against whole-job: English 341 = 341 rows and English tests 0 = 0, with no differing page.
- 10 Dec 2026 19:58 AEDT: merged and live: admin #1896, Pilot #2181, migration `20261214210000` is the live head.
- 10 Dec 2026 20:08 AEDT: live equivalence on 5 jobs of 450 to 617 pages, whole-job against 25-page chunks; every comparison equal, with no differing page. Fees: 568, 377, 174 and 20 rows. English: 412, 519, 554 and 341 rows. English tests: 0 rows on every job. Intakes: 391, 966 and 489 rows. No claims yet, because both D74 ticks have been held `VALIDATOR_QUALIFICATION_REQUIRED` since 19:20:57 AEDT. That hold is outside PR L: the `validator.*` limits changed the validator md5 (relay 2488).
