# s1374: a cut two-part scholarship read is closed, not asked again with the same input

S2-Build, 29 Nov 2026 01:25 AEDT (hourly check; follow-up to s1371). Agent Operating Model: no unchanged retries; S2-Scholarship rule 2.

Pilot branch `s1374-scholarship-sectioned-cut-no-retry`, migration `20261201173700_cf247_s1374_scholarship_sectioned_cut_no_retry.sql`, spec `tests/uat/cf-247-s1374-scholarship-sectioned-cut-no-retry-contract.spec.mjs`.

## Observed after s1371 (live read 01:12 AEDT)

- 113 candidate recovery items (two-part read, `sectioned-v1`): 64 done, 6 leased, 43 queued. 41 candidates now have a decision, 6 of them admitted.
- 98 of the recovery calls were `recovery part a: held_partial: output_truncated ... (4500)`: a cut part is queued again with the same input and cut again, up to the attempt cap. Recovery AI spend so far US$0.26, most of it on these retries.

## Fix

One anchored edit on `public.svc_scholarship_ai_record` (live md5 `530249e4373ec9856218c764f5226989`, s1371 applied): an item whose part A or part B was cut at the answer limit is closed (`done`) at once. The extraction keeps the error; the candidate is not queued for recovery again (s1371 queues one item per candidate). Every other error, including an empty answer, keeps its retries. No table, job, setting or data change; G3 75/48, locks and cron asserted.

## Checks

- Pre-flight passes (above `20261201171000`). Specs s1374 2/2, s1371 3/3, s42, s57, s120, s1360 pass locally (minimal runner).
- Scratch PostgreSQL 16 on the live statement with s1371 applied: applies, a second run is a no-op. Cut part A and cut part B close; an empty part-A answer stays queued; a cut whole-page read moves to the two-part read (s1371) and stays queued.

## Still open

Why part A is still cut at 4,500 tokens on a 6,000-character section is not known: a cut answer's output tokens are not recorded. That is the next diagnosis, not part of this change.

## For S1-Build

Confirm `s1374` / `20261201173700` (s1372 and s1373 left to their claimants). Merge this record first, then the Pilot PR with the rolled-back rehearsal, `live-dry-run` and `automerge`; regenerate the test register. After deploy read back the record function md5 and that no recovery item is queued again after a cut part.
