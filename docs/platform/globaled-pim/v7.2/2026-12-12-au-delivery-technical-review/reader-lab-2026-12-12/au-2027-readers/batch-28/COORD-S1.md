# COORD-S1 handover — Batch 28

## Exact ready route

Charles Darwin University has seven exact `rebind / ROW_VERIFIED` operations at positions 19–25 of `security.d74_link_proofs_v1(provider, 2027, 25)`. Positions 1–18 fail closed: three `LINK_NEEDS_PAGE_OF_RECORD` and 15 `LINK_QUERY_PAGE` read-page controls.

All seven positive rows have active CRICOS identity, an existing active international official link at the exact URL and changed official evidence. Three have blank `course_url` values; all three use pinned build `8932310b5ecc`. Four already have the exact URL and receive evidence rebinds only. Two of those four are from completed build `11945757b9bd`; the service cannot selectively omit them, so their job/settings/evidence pins must also remain exact.

After every pin is rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_link_batch_v1(
  '6f5cb7f7-7c70-4c06-970f-f368c3a786e2'::uuid,
  2027,
  25
);
```

SS-Programme-Control did not invoke it. Before use, replay the exact proof and require the same 25 operations, the same seven positive course/evidence/hash keys, null write stop, zero exact link/url protections, zero exact receipts and zero prior positive link dispositions. Recheck sole active mapping v11 and both source reader-build/settings pairs.

Expected successful outcome is seven existing-link evidence rebindings and three blank `course_url` fills, with no new link rows. Record receipts and complete governed readback before reporting admission.

## Controls that must remain unchanged

- positions 1–18 stay non-writing controls;
- candidate evidence has no independent audience signal; preserve each existing international link audience;
- all three missing-URL rows remain on pinned reader build `8932310b5ecc`;
- the official link proves no fee, intake, English requirement, deadline, scholarship, eligibility or domestic value;
- a different `p_limit` is a different cohort and is not authorised by this handover.

## Changed blocker

Do not invoke the ACU 20-limit writer. Positions 1 and 11 would fill blank canonical URLs from 2025 and 2026 handbook pages. The current service has no course exclusion parameter, so the otherwise-ready ACU rows remain held until a current exact URL replaces both rows or a governed selective route exists.

## Admission reconciliation and next work

There are no newly observed admissions beyond those already reported in Batch 27. Curtin Batch 27 had no new official-link batch or receipt at this checkpoint and was not overlapped. Resume after this checkpoint with a distinct provider-field pair, prioritising a QUT or other single-active-mapping course-link cohort or a genuinely changed fee/intake/English/deadline candidate. Skip CDU and ACU unless receipts or a material dependency change.

