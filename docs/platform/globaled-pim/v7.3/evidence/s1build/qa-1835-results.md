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
