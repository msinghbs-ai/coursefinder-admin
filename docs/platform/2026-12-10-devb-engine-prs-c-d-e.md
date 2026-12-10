# S2-Dev-B engine changes C, D and E (10 Dec 2026)

Approved by name: Platform Admin, 10 Dec 2026 10:42 AEDT, Rule 0 (COORD-20261210-1045-DEVB).
Lane: S2-Dev-B. There are three small Pilot changes, merged one at a time in the order C, D, E. S2-Build's A and B are a separate lane, and only one release is in flight at a time.
None of them writes a value for any particular university and none changes an admission rule. G3 (the consumer API) is not touched.

## C. Fee-list apply in chunks

**Problem.** A full apply of a registered fee list runs in one database call from the `fee-schedule-etl` worker. That call is `svc_fee_schedule_apply_verified_v1`, or `svc_fee_schedule_apply` when no stored copy is used. Every call through the API gateway runs under the 8-second statement limit. Melbourne's list (294 rows) hit that limit, so the apply had to be narrowed to the 143 courses with no 2027 fee.

**Design.**
- The worker sends the parsed rows in chunks. A chunk holds `reading.fee_schedule_apply_rows` rows, a new pipeline setting (G2) with a label, a range, a unit and a `used_by` line. It shows on Settings › Pipeline settings, in the Job sizes section, and the worker reads it through `svc_worker_settings_v1`.
- Rows are sorted by course code and cut only between codes. All the rows of one code stay in the same chunk, so the existing per-code checks still see every row of that code. One example is "listed twice with different fees".
- Each chunk is its own call to the same database function. The proofs per row are unchanged: registration, qualified source, retained bytes, quote, amount forms, the currency header, manual locks, and "no fee of this year or later". So are the outcomes per row: written with a receipt, skipped with a reason, or an identity conflict sent to Layer 4.
- A list of any size is written in one request to the worker. The answer adds up the chunks: applied, receipts, skipped, superseded. It also reports `chunks` and `chunk_rows`.
- **Resumable.** Each chunk commits on its own. A request that stops part way can simply be sent again: the rows already written are no longer eligible, because a fee of that year now exists, and the verified path skips them. Nothing is written twice.
- A chunk that comes back with a refusal for the whole list stops the request with that reason, exactly as a single call did before. Two such refusals are `EXACT_SCHEDULE_QUALIFICATION_MISSING` and `VALIDATOR_QUALIFICATION_REQUIRED`. A chunk with no eligible row (`NO_BLANK_OR_OLDER_VERIFIED_FEE_ROWS`) is counted, and the request goes on.
- The preview call and the "too few rows parsed" guard are unchanged and still run on the whole list.

**Migration.** The migration only inserts the setting row, with the usual G3, lock and cron guards before and after. No function changes.
**Measure.** Melbourne's full list applied in one request: chunks, rows applied, wall time per chunk (each well under 8 s).
**Spec.** `tests/uat/cf-247-s1880-fee-schedule-apply-chunks-contract.spec.mjs` (`// Guards:` this decision). It checks that:
- the setting exists with a range;
- the worker reads it and never uses a fixed number;
- a chunk never splits a course code;
- a refusal for the whole list stops the request.

## D. On-demand submit skips queued pages

**Problem.** `svc_ondemand_submit_v1` queued about 760 scholarship pages twice on 10 Dec (pilot tag `sch-text-20261210`). Evidence that was already waiting in an open job was not checked.

**Design.**
- Before the jobs are made, each fresh item is checked against the jobs still in flight on the same route and reader version. Fresh means no earlier result can be reused.
- A job is in flight when one of these holds:
  - its `reader_jobs` row is `open` or `running`;
  - it has no `reader_jobs` row yet, and its `reader_dispatch_queue` row is `queued` or `dispatched`.
- The items of a job come from its `reader_job_manifests.items`.
- An item that is in flight is not queued again. It is reported as `already_queued` (a count), and `already_queued_jobs` lists the jobs that hold it.
- Reuse (PR-A A12) stays exactly as it is. A request whose items are all in flight makes no job.

**Measure.** The duplicate count for `sch-text-20261210`, before the change. After it, a re-submit of the same tag reports every in-flight item as `already_queued`.

## E. Re-find speed with page preference

**Problem.** Since v7.2 close (#2169), `security.course_page_refind_v1` checks `all.course_page_preference` before a proven binding stands. For each proven course at a university with a preference rule, it rebuilds the university's whole set of own stored pages and their reads. That costs 6 to 9 seconds a course at JCU and UWA, for example.

**Design.**
- The university's own stored pages are judged once per university and run, and kept in a cache that lives only for the transaction. The cached work is:
  - the stored copies;
  - their latest `page_text_v1` read;
  - the own-host test and the domestic-view rule;
  - the CRICOS codes each page prints and the courses those codes name;
  - the code in the address;
  - the page key and the copy rank.
- The checks that depend on the course still run for each course: its CRICOS, its own codes, `page_refused_v1`, and the pages tied to it by `metadata.course_id`.
- A run that loops over a university's courses in one transaction pays for the university once. The report function and set-based calls are examples.
- The cache is keyed by university and by a fingerprint of its stored copies, hosts, domestic-view rule, code patterns and CRICOS registrations. A page stored within the same transaction changes the fingerprint and refills the cache. The re-find writes only bindings and links, and the cache holds neither. A page read that another transaction commits during a long run is picked up by the next run.
- Results are unchanged. Before the pull request, old and new were compared inside the rolled-back rehearsal (S2 COORD D-S2-05). Each ran with no writes on 25 proven courses at each of two universities that have a preference rule; both results are below.

**Comparison (10 Dec 2026, rolled-back rehearsals 48468375944 and 48468384339).**

| University | Courses | Identical | Time, old | Time, new | Outcomes |
|---|---|---|---|---|---|
| JCU | 25 | 25 | 63.3 s | 3.4 s | would_rebind 11, already_proven 11, current_page_proven 3 |
| Flinders | 25 | 25 | 72.5 s | 3.7 s | already_proven 24, current_page_proven 1 |

**Measure.** `course_page_refind_report_v1` wall time, and the average time a proven course takes, for JCU and UWA, before and after.

## For all three

- A design note (this page) comes first. Then for each change: build, run `migration-preflight`, run the rolled-back rehearsal, add the `live-dry-run` label, then `automerge`. The admin pull request is merged first, then Pilot. Every live body is read back by md5 after deploy.
- Records kept in the same release: the test register, `CURRENT-STATE.md`, and the master plan status line.
