# s1959 slot 1: S3-Release-QA 15 Dec 18:35 findings, local results

These were run on disposable local PostgreSQL 16 copies built from the live-equivalent template. They were never run on the live project. The stub submit route records manifests the way the real one does (each item carries `evidence_id` and `sha256`).

- **Head fixed:** `7a8ba7b39078407df864e6f8c1948a0cdb925566`.
- **Head compared:** `9c301d8cc` (previous).

Fixtures:
- [`qa-split-active-version-case.sql`](qa-split-active-version-case.sql): the stored pages are now pinned.
- [`qa-1835-findings.sql`](qa-1835-findings.sql).
- [`qa-1835-concurrent-settlement.sh`](qa-1835-concurrent-settlement.sh).

| Case | Previous head 9c301d8cc | Fixed head 7a8ba7b39 |
|---|---|---|
| Missing module pointer: a fee job on v902, intakes v902 active, no fees pointer | gate **t** (all-module fallback) | gate **f**; D holds the fee key `NO_ACTIVE_MAPPING`, intake key requeued |
| Unpinned page (no content hash), id-only ok result in an active-version job | covered **done** (fee key would be superseded) | covered **null**; key held `EVIDENCE_UNPINNED`; no job created |
| In-flight predecessor that **failed** | key stays `MAPPING_STALE_SUPERSEDED` / in_flight for ever | reopened and sent again: held `MAPPING_STALE_REPREPARED`, one new v902 job for that page |
| In-flight predecessor finished done with an ok result | stays in_flight | covered `done` (final); no job |
| Repeat run, same evidence | — | reprepared 0, superseded 0 (no replay) |
| One budget per run (setting 1; one inactive-course key, one requeueable key) | run 1: inactive 1 **and** requeued 1 (2×) | run 1: inactive 1, requeued 0; run 2: requeued 1 |
| Concurrent settlement: writer settles the key (written) while the sweep waits on its row lock | key overwritten **held / COURSE_INACTIVE** | sweep skips it; key stays **written / WRITTEN_BY_WRITER** |
| #2504 split-version, chronology, failed job, other year, dedupe, attempts | pass | pass (same expectations; counts include `in_flight_rechecked`) |

## Live read-only measures (15 Dec, about 19:22 AEDT)

- **Ready or judged keys whose page has no content hash:** 0.
- **Judged `NO_ROW_OFFERED` keys whose field module has no pointer while the provider has others:** 70. 68 of them belong to one provider whose only pointer is scholarships.
  - Under the previous head, D would have requeued them through the all-module fallback.
  - Under the fixed head, they are held `NO_ACTIVE_MAPPING` until a pointer for their module is made active (configuration).

## Round 2: S3-Release-QA 15 Dec 19:25 (T15, T16, T11), fixed head `ce2e485eefd1c8e3db1a6eceabc6dc6b2febfa90`

Run on the same disposable copies. Both fixtures and the two-session script were rerun in full on this head.

| Case | Head 7a8ba7b39 | Fixed head ce2e485ee |
|---|---|---|
| T15 bounded recovery: each replacement sent, then fails | new job every tick, attempts stay 0 | each page sent counts an attempt and records its job (`reprepare_jobs` lineage, `reprepare_sent_at`); the key waits `admit.reprepare_retry_minutes` after a send; after 3 sends it is **`REPREPARE_EXHAUSTED`**. A4th failure sends nothing; exactly 3 jobs were sent for the page |
| T16 fair selection (budget 3; 3 oldest stale keys with no module pointer, 4th valid) | 3 selected, all dropped by the pointer join; valid key never offered | pointer is part of selection before the limit: **same tick** the valid key is sent and 2 oldest no-pointer keys are held `NO_ACTIVE_MAPPING` with the rest of the budget; next tick the 3rd |
| T11 finished read on an older reader build | counted as covered | not covered (fail closed): a done job counts only on the route's current reader build, the same rule the submit route uses to reuse a result. Mapping is compared by module block; settings beyond the mapping block and year are not compared |
| Earlier cases (#2504, 18:35, concurrent settlement, one D budget) | pass | pass (unchanged expectations) |

Local guards: the s1959 spec and s32, s42, s57, s120 and s980 give 35 of 35 passed; the pre-flight passed.

### Disjoint D/A3 cohort at deployment (live, read-only, 15 Dec about 19:36 AEDT)

Each ready or judged key falls into exactly one cohort. The cohorts are counted before the pause and write-stop filters, which leave paused providers untouched. The gate is evaluated with the fixed head's rule (the module's own pointer: active version, or the same module block).

| Cohort | State | Keys | Providers |
|---|---|---|---|
| Inactive course: held `COURSE_INACTIVE` (D) | judged | 50 | 4 |
| `NO_ROW_OFFERED`, gate passes: back to ready (D) | judged | 2,799 | 38 |
| No pointer for the field's module: held `NO_ACTIVE_MAPPING` (D for judged `NO_ROW_OFFERED`, A3 otherwise) | judged | 70 | 3 |
| No pointer for the field's module (all English): held `NO_ACTIVE_MAPPING` (A3) | ready | 162 | 25 |
| Stale mapping: re-prepared from stored pages (A3) | judged | 1,237 | 9 |
| Stale mapping: re-prepared from stored pages (A3) | ready | 456 | 2 |
| Untouched | ready | 2 | 1 |

These figures replace the earlier 2,907, 565 and 1,811, which were measured on different snapshots and rules and should not be subtracted from these. The 162 ready English keys belong to providers with no English pointer. Once Engine-V74 is live they cannot be written under any rule; an English pointer for each is configuration.
