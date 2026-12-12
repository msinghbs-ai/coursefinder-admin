# COORD-S1 handover · Batch 02

No new mapping should be saved from this batch. The productive work is to admit already-qualified stored outcomes and avoid false fixes.

## A. Existing governed fee path

Confirmed build: `8932310b5ecc`.

- Ten ANU outcomes and Swinburne 063370G have `review_state=QUALIFIED_CONFIRMED_BUILD`.
- Six ANU outcomes have `review_state=REPLAY_ON_CONFIRMED_BUILD`; re-read the same evidence first.
- All 17 passed the D74 fee-proof checks in their stored result and had no fee lock at review time.
- Re-run `checks.sql` immediately before any write.
- Use `security.reader_job_admit_fees_governed_v1(job_id, owner)` only from the authorised integration lane. A job can contain other rows: inspect the full job cohort first.

The CSV is a review manifest, not authority.

## B. Holds

| Pair | Hold |
|---|---|
| Newcastle / tuition | Five outputs say 2027 but their D74 fee proof has `target_year=false` and `basis_proved=false`. |
| UNSW / tuition | 298 older-only rows; no stored course-applicable 2027 fee. |
| ECU / tuition | 144 older-only rows; no stored course-applicable 2027 fee. |
| CQU / tuition | Guide degree rows use provider course codes; pinned schedule reader hard-codes CRICOS-shaped row cells. |
| CSU / intakes | Both pages explicitly report no international offering. |
| Deakin / intakes | Exact-title page has no course-applicable 2027 start date. |
| Moore / tuition | 2027 unit amounts do not prove a 2027 annual total. |

Rule 0 blocker for Platform Admin: **CQU’s retained 2027 fee guide cannot be consumed by the current generic fee-schedule parser because its degree rows are keyed by provider course code, while the parser accepts CRICOS-shaped codes only; configuration cannot express this and no provider-specific code is proposed.**

## C. Report separately

- newly admitted canonical rows and receipts;
- replayed-but-held rows with exact reason;
- changed dependencies;
- unchanged holds.

Do not report a mapping improvement or admission without canonical readback and receipt.
