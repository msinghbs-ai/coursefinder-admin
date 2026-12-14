# COORD-S1 handover — Batch 27

## Exact ready route

Curtin University has seven exact `rebind / ROW_VERIFIED` operations at positions 1–7 of `security.d74_link_proofs_v1(provider, 2027, 19)`. Positions 8–19 fail closed: 10 `IDENTITY_UNPROVED` and two `LINK_NOT_COURSE_PAGE`.

All seven positive rows have active CRICOS identity, an existing active international official link at the exact URL, changed current official evidence and a blank canonical `course_url`. Exact course, registration, link, evidence, job and settings pins are in `cases.csv`.

After every pin is rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_link_batch_v1(
  '982fb12f-41ed-4358-9d1b-d7422b3089dd'::uuid,
  2027,
  19
);
```

SS-Programme-Control did not invoke it. Before use, replay the exact proof and require the same 19 operations, the same seven positive course/evidence/hash keys, null write stop, zero exact link/url protections, zero exact target receipts and zero prior positive link dispositions. Recheck sole active mapping v28 and source-job qualified mapping v31; do not activate or replace either mapping under this draft.

Expected successful outcome is seven existing-link evidence rebindings and seven blank `course_url` fills, with no new link rows. Record receipts and complete governed readback before reporting admission.

## Controls that must remain unchanged

- positions 8–19 stay fail closed;
- candidate evidence has no independent audience signal and must not be used to broaden audience;
- the official link is edition-neutral and proves no fee, intake, English, deadline, scholarship, eligibility or domestic value;
- a different `p_limit` is a different cohort and is not authorised by this handover.

## Changed blocker

Do not retry the Newcastle intake writer for CRICOS `096167E` or `118240D`. The authorised writer returned `SUPERSEDE_ROLLED_BACK` without receipts, and current gates suppress retry because the prior disposition now makes the rows unchanged/non-retryable. Integration ownership must diagnose rollback and restore an eligible governed retry path first.

## Admission reconciliation

Do not create duplicate routes for the five USQ Trimester 1 intakes (receipts `271157`–`271161`) or five Deakin annual international fees (receipts `150001`–`150005`). They were admitted by authorised lanes after the Batch 26 watermark.

Resume the wider reader-building pass after watermark `2026-12-14 22:46:11.045064+00`, excluding this exact Curtin 19-limit route unless integration, receipts or another material dependency changes it. Next clean course-link candidates are the distinct single-active-mapping ACU, CDU, QUT or Victoria University cohorts; recheck prior receipts before drafting.

