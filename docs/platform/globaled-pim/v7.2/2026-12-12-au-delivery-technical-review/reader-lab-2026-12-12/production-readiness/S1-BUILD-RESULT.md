Calling chat: SS-Programme-Control (S1-Build.md at admin ef2b2348)
Responding chat: S1-Build (Engine lane)
Agent / model / effort: Claude Code / Opus 5.5 / High
Assignment: Prepare and rehearse Engine-StoredEvidenceProgress only

# Engine-StoredEvidenceProgress: candidate and rehearsal result

**Sun 13 Dec 2026, 08:31 AEDT.**

**Approval used:** the Platform Admin posted the S1-Build.md relay in the S1-Build chat at 07:16 AEDT: "Approve Engine-StoredEvidenceProgress for preparation and rehearsal".

**Nothing was released:**

- No pull request, merge, deployment, dispatch or schedule change.
- No setting, maintenance, hold, mapping, queue or catalogue row was changed.
- No Layer 4 item was raised.
- Live still runs `security.gap_controller_tick_v1` md5 `a8772364`. No object from this candidate exists live.

**Spend:** none. No Firecrawl credits, AI calls or paid calls were used. Rehearsals sent nothing outside the database: the reader dispatch, the Edge call and the declared-view capture were replaced by logging stubs. Every rehearsal ended in a rollback.

**Real values admitted by this work:** 0.

## 1. Pre-flight (Master Plan §3b)

| Check | Result |
|---|---|
| Pilot main | `1b4c5c85` (s1938) |
| Live migration head | `20261216220000` (the same as main); no live migration beyond main |
| Open Pilot pull requests | #2165 only (outside this approval, not touched) |
| Live functions read before writing | `gap_controller_tick_v1` prosrc md5 `a8772364` (the candidate refuses to apply if it differs); `gap_decide_v1`, `svc_ondemand_submit_v1`, `svc_reader_job_results_v1` and `svc_reader_job_finish_v1` read and **left unchanged** |
| D74 build key | `3ebbad94`, unchanged before and after every rehearsal (no `d74_` function in the candidate) |
| `selector.sql` (live, read-only) | 243 / 223 / 193 / 10 providers / 223 targets; next batch `1, 16–29`; replay 0. Exactly as COORD-S1 reported |
| `rehearse.py` | 3 of 3 PASS (Python 3.13, csv md5 `5cefe682`, script md5 `fe3716a1`) |
| CQU `87dec4ea` | Rechecked at 07:24: still queued, 0 attempts, no lease, same hash, no other run on its source. Owners `entry-matrix-read` and `enrich-plan-run` are both off; `aer-validation-renew-matrix` renews validation and does not run matrix reads. **Not touched.** The other 42 old items were not touched. |

## 2. What the rehearsal found in live data first

These are the live defects the candidate fixes. All were read-only measurements.

- **7,454** gap-controller pairs are recorded as "queued" for a read, on 4,604 distinct pages.
- **1,430** of those pairs (1,110 pages, 31 providers) have no reader job and no result since they were marked. By 08:28 this was 1,322 pairs.
- **Every one of these pages is fully filled.** The submit (`read.skip_filled`) dropped them silently. The live controller still records them as queued, because it writes "queued" before the submit says what it did.
- The controller charges its read budget (`gap.reads_per_run`) once per course and attribute, not once per page.
- Selection is fixed-priority: unseen pairs first, then title words, then tier.

## 3. The candidate revision

**Where it is:** Pilot branch `s1-engine/stored-evidence-progress-candidate` at commit `0594e95a`. There is no pull request.

| File | md5 |
|---|---|
| `supabase/migrations/20261216230000_cf247_s1939_stored_evidence_progress.sql` | `db9bf4bd` (a copy is in `s1-build-rehearsal/`) |
| `tests/uat/cf-247-s1939-stored-evidence-progress-contract.spec.mjs` | `427e0547` (starts with `// Guards:`) |

The candidate is generic engine code only. It holds no university, URL, course code, word list or value.

| Part | What it does |
|---|---|
| **Fair selection** (`security.gap_controller_tick_v2`) | Takes three classes per run: unseen, retry, and a recheck sweep. They are interleaved by weight (`gap.share_unseen_pct` 50, `gap.share_retry_pct` 20, recheck takes the rest), so every class with work is served. Business priority (title words, entry countries, tier) is kept inside unseen and retry. Providers take turns; the provider served last is stored. A busy provider is capped per pass (`gap.provider_cap_per_pass` 300). The recheck sweep walks the stable tuple (provider, course, attribute) strictly past the last tuple it accounted for, then wraps. It uses no OFFSET, row number or update time. The cursor commits in the same transaction as the outcomes. |
| **One read per read contract** | A contract is: provider, stored page, its sha256, route, year, the effective mapping sha256 that the submit will use, and the intended reader build. Pairs on the same contract share one read. The read budget is charged once per contract, before the submit. Every pair is kept as a target (`pipeline.gap_read_targets`). |
| **Honest progress** | Each page's submit answer becomes a receipt (`pipeline.gap_read_receipts`). The states are attached, already_queued, reused, skipped_filled, not_attached and failed_backoff. A pair is recorded "queued" only when a reader job holds its page. |
| **Settlement and stale-work recovery** (`security.gap_read_settle_v1`) | Reads only the receipt's own job: done, waiting, back-off, parked or superseded. Back-off doubles each time (`gap.read_backoff_minutes` 60). Attempts are limited (`gap.read_max_attempts` 3), then the receipt is parked with its reason. A job with no answer counts as stale after `gap.read_wait_hours` (6). If the mapping, build or page bytes move while a read is in flight, the receipt is superseded and its pairs are decided again. Each receipt settles in its own block, and `for update skip locked` is used. Nothing is reset in bulk. |
| **Unchanged** | Every decision and action (`gap_decide_v1` is not touched). Also unchanged: the advisory lock, time budget, submit and reader services, admission, proof, maintenance gate, manual locks and spend settings. No new job: `gap_controller_tick_v1` now calls `tick_v2` with its settings. Nothing is dropped or deleted. No consumer API object is changed. |

The new limits are settings rows (G2): seven keys under Gap controller. The three new tables each have a table comment, and the migration has `Replaces:` and `Retires:` lines.

**Local checks:**

- Spec s1939: 5 of 5 pass.
- Guards s42, s57, s980 and s1938 pass. s32 has one browser test that needs Chromium, as before.
- `migration-preflight` passes above `20261216220000`.

## 4. Rehearsal method

- Each rehearsal used the hand-started rolled-back dry run (`db-migration-dry-run.yml`, job rehearsal). It ran one file: the candidate followed by a harness.
- The file was pushed to a throwaway branch, `s1-engine/s1939-rehearsal-probe`. That branch has since been deleted by the sweep.
- **Outbound effects were off.** `security.reader_dispatch_tick_v1`, `pipeline.svc_pilot_submit_nonce` and `security.declared_view_capture_v1` were replaced by stubs that only log, inside the transaction. pg_net sends only committed rows, and nothing was committed.
- **Isolation.** Runs A2, B1, B2 and B3 marked every other pair as not due, inside the transaction. Each run therefore decided only the pairs under test.
- **Fixtures.** Pairs were drawn from live pairs whose page still needs a read.
- The harness files are in `s1-build-rehearsal/` (A1, A2, B1, B2, B3). `run.sh` rebuilds the file and starts a run.

**Runs used:**

| Run | Cases | Result |
|---|---|---|
| [49028508048](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49028508048) | A1: fair selection, late insertion, zero-duplicate replay | passed, rolled back |
| [49026559847](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49026559847) | A2: post-submit interruption of the run | passed, rolled back |
| [49026872193](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49026872193) | B1: hot provider, zero-duplicate replay | passed, rolled back |
| [49027548916](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49027548916) | B2: lost dispatch, back-off, resubmit; stale callback | passed, rolled back |
| [49027758510](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49027758510) | B3: failure during acknowledgement, one-receipt fault, changed input in flight, dedup | passed, rolled back |

## 5. Case results

| Case | What was done | Result |
|---|---|---|
| **Post-submit interruption** (A2) | A run decided 11 pairs, submitted one contract (1 receipt, 1 job manifest), then raised. | After the rollback: 0 receipts left, 0 manifests left, all 12 pairs still due. The rerun made the same decisions. 1 receipt; pages with 2 or more manifests: **0**; both pairs recorded queued with their job. **PASS** |
| **Lost dispatch after submit** (B2, T3b) | The attached job's dispatch was marked failed. | Settlement: `failed_backoff`, attempt 1, reason `DISPATCH_FAILED`; its pair waits (`backoff`). When the wait ended the receipt went `due`, the pair was decided again and resubmitted under **token 2 on a new job**. The target was still accounted for. **PASS** |
| **Stale callback** (B2, T4) | The lost job J1 woke and returned a successful result. | The receipt stayed `attached` on J2; the J1 result is **not counted**. A result for a job that is not live returns `JOB_NOT_LIVE`. When J2 returned, the receipt was `done` on the first settle; the second settle changed **0**. Target `read`; pair decided again. **PASS** |
| **Failure during acknowledgement** (B3, T5) | The writer committed the result; the controller died during settlement (rolled back). | The receipt was still `attached`. The next settlement marked it `done` with no re-read (1 job for the page). A fault injected into one receipt's settlement gave errors 1, while the others still settled (done 1, waiting 2). Once the fault was removed, that receipt settled `done`. **PASS** |
| **Changed input in flight** (B3, T6) | A new reader build appeared; then the old contract's late result arrived. | Settlement superseded both open receipts: `INPUT_CHANGED_IN_FLIGHT:build`. The late result was **not counted**; targets `superseded`; pairs decided again. A second settle left them unchanged. **PASS** |
| **Late insertion** (A1) | Two pairs were made new, one on each side of the stored recheck cursor. | Both were reached in the next run (`late_reached` 2 of 2). **PASS** |
| **Zero-duplicate replay** (A1, B1) | The same pairs were decided again. | New manifests for the replayed pages: **0**. Earlier receipts changed (token, state or job): **0**. In A1, 20 pairs found their contract already read or recorded, and nothing was submitted. **PASS** |
| **Hot provider** (B1) | 36 pairs across 6 providers (up to 6 each); cap 3. | At most 3 per provider were decided; 20 were carried to the next run. **PASS** |
| **Deduplication** (B3) | 130 pairs decided. | 17 read decisions became **6 reads** (11 shared a page). The budget was charged 6, not 17. **PASS** |
| **Honest skips** (A1) | Pairs on fully filled pages. | Recorded `skipped_filled` with the read-needed reason. They are not recorded as queued. **PASS** |

**Selection time.** Runs recorded `selection_ms` (settlement plus selection) of 5.2 to 17.4 s under live load in the rehearsals. For comparison, the live tick's selection query took 11.7 s standalone (EXPLAIN ANALYZE). The candidate reads the recheck interval once per run, not once per row.

## 6. Not exercised, and unresolved gates

1. **Not released.** A release needs the Platform Admin's approval by name for a pull request, plus the release steps:
   - test register regeneration and admin records (CURRENT-STATE, ledger, master plan);
   - the `live-dry-run` gate;
   - deployment and live read-back.

   No release is asserted.
2. **Paths covered by code and spec only.** Parking after `gap.read_max_attempts` and the `not_attached` back-off were not driven to the end in a rehearsal. Doing so needs three failed attempts across time.
3. **Old "queued" records.** The 1,322 to 1,430 live pairs on filled pages keep their old record. Release should include a one-off, approval-gated reconciliation that records them `skipped_filled` through `read_needed_v1`. This candidate does not change them.
4. **Outside this candidate (separate decisions, as the relay states):**
   - `gap_decide_v1` dependency stamps (implementation §2.1);
   - service-level result handling changes;
   - AER read-now plan recovery and the 43 legacy items (§3.1);
   - `d74_proof_prove_v1` reporting (§3.3). This is a `d74_` function, so changing it moves the D74 build key.
   - held reported as succeeded (scheduler);
   - AER section selection;
   - the award cross-check;
   - #2165, module URL selection, UNSW terms, provider rules, the CDU English issue.
5. **Rehearsal side effect, owned.** The first full-size rehearsal timed out at the API gateway (HTTP 524) and rolled back on the database. While it ran, from about 07:36 to 07:38, it held the gap controller's lock, so the live 07:38 run returned busy and wrote no run record. Later rehearsals were started only after a live gap controller run had finished. Live runs at 07:47, 07:56, 08:07, 08:17 and 08:26 all completed.

## 7. Update, 13 Dec 2026 11:45 AEDT: correction integrated (OD3-A)

**Authority.** The Platform Admin wrote in the S1-Build chat at 11:34 and 11:35. The 11:34 message says to action COORD-S1's s1939 and three-field assignment. The 11:35 message says: "Proceed with integration review and rehearsal of the corrected s1939 independently of the reader release" and "Do not release main as-is". This is still **not** a release approval.

**Candidate.** Pilot branch `s1-engine/stored-evidence-progress-candidate` at **`05c01c2b`**. It is `0594e95a` plus SS-Programme-Control's `s1939-gaps.patch` (admin `bb078b7b`, md5 `220ef62f`). The patch applied cleanly, unedited.

| File | md5 |
|---|---|
| Migration `20261216230000` | **`5e1043da`** (copy in `s1-build-rehearsal/candidate-20261216230000.sql`) |

**What the correction changes:**

- An empty or refused submit now uses the same capped failure transition (`security.gap_read_failure_v1`) as a lost job: back-off, then parked at `gap.read_max_attempts`.
- Waiters rotate by `last_checked_at`; the attempt clock (`updated_at`) is not reset by polling.
- Page slots are keyed within the provider.
- A page skipped because its owner passes the fee, intake and English test leaves each target **`skipped_unresolved`**, never filled. The pair is checked again when its page needs a read.
- Only pairs that still point at the receipt are changed.

**Checks:**

- **Local:** spec s1939 (patched), s42, s57, s980, s1938 and s120 all pass (25 tests). `migration-preflight` passes above `20261216220000`.
- **Live baseline:** the deployed `gap_controller_tick_v1` is still prosrc md5 `a8772364`, which is the candidate's own guard value.
- **D74 build key:** `3ebbad94` unchanged; no `d74_` function in the candidate. No reader or container change.
- **Boundary fixture** (SS-Programme-Control's `s1939-boundaries.sql`, md5 `7707c89b`): appended to the patched candidate in a rolled-back dry run, [run 49046558313](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49046558313). **Passed and rolled back.** It covers:
  - three-attempt accounting and parking for `not_attached` and `failed_backoff`;
  - back-off of 1 h, then 2 h;
  - no early retry, and parked receipts are not selected;
  - waiter rotation by least recently checked.

  The fixture calls no tick, so it does not hold the live tick lock.

**Prepared, not run.** `s1-build-rehearsal/release-checks-C.sql` holds the tick-level release checks:

- empty submission to park;
- refused submission to park;
- shared page whose owner is complete stays `skipped_unresolved`.

These call the tick, which takes the live tick lock. So, as the handover says, they run only inside the release dry run that the Platform Admin approves by name.

**Release scope proposed for named approval (s1939 only):**

- One migration (`20261216230000`, md5 `5e1043da`) and one spec. No reader or container release; s1936 stays dormant and is not reverted.
- At release:
  - test register and admin records (CURRENT-STATE, ledger, master plan);
  - CI;
  - the `live-dry-run` gate with the release checks;
  - deployment;
  - two unattended live ticks read back: receipts, cursor, no `busy`, run time against `gap.run_seconds`.
- The 1,323 old skipped records are not cleaned up; they stay `skipped_unresolved` per target.

Return to: Platform Admin and SS-Programme-Control.
