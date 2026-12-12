# COORD-S1 handover · Batch 03

No new mapping should be saved from this batch. The productive work is to admit qualified stored outcomes through the existing governed path and avoid duplicate or unsafe configuration.

## A. Governed fee manifest

Confirmed build: `8932310b5ecc`.

- 17 rows have `review_state=QUALIFIED_CONFIRMED_BUILD` and complete D74 proof: nine Southern Cross and eight Murdoch.
- Five rows have `review_state=REPLAY_ON_CONFIRMED_BUILD`: four Southern Cross and one Murdoch.
- At review time all 22 had no fee lock and no active 2027 canonical international tuition row.
- Re-run `checks.sql` immediately before any write and compare evidence hash, binding, active rules, mapping, build and canonical state.
- Use `security.reader_job_admit_fees_governed_v1(job_id, owner)` only from the authorised integration lane. Inspect every row in a job before admission because a job can contain non-manifest rows.

The CSV is a review manifest, not authority.

## B. Existing schedule work, not duplicate mappings

| Provider | Existing state | Required handling |
|---|---|---|
| UNE | Active `une_2027`; evidence `1dcf7af4-d1a2-44d4-9887-7b9585bda74d`, SHA `67b04874ca88642b5ea68874770ef2452bb711aba4bdb66104b569ca37187bec`; stored preview and admission exist | Reconcile the existing admission result; do not save another mapping. |
| Melbourne | Active `unimelb_intl_fee_tables_2027`; registration reports 278 preview rows, 276 CRICOS-bound and 13 new | Reconcile the existing schedule path; do not save another mapping. |
| Flinders | Active `flinders_2027_commencing`; evidence `b4ad6ab8-b251-4971-929c-591852eabc52`, SHA `882ebd79edacf400677f6dd39f480a1ffb45e0587428317e191682d1c9a200cf` | Hold: source proves 2027, international audience, CRICOS and amount, but not annual/year period. |

Rule 0 blocker for Platform Admin: **Flinders’ retained official 2027 international schedule labels the value only as `Commencing Fee`; configuration cannot prove or invent an annual period, so no provider delta or admission is proposed.**

## C. Report separately

- newly admitted canonical rows and receipts;
- replayed-but-held rows with exact reason;
- changed dependencies;
- unchanged holds.

Do not report a mapping improvement or admission without canonical readback and receipt.
