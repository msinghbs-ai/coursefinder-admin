# PR M: Read only what is missing (design note)

- **Lane:** S2-Dev-B.
- **Approval:** APPROVED BY NAME, Platform Admin, 10 Dec 2026 19:24 AEDT (COORD-20261210-1925-APPROVED-M). It lifts the freeze for this pull request only.
- **Merge order:** after S2-Build's PR L if both are ready together.

## Problem

"Already filled" is only noticed at admission (FIELD_ALREADY_FILLED, 328 of 1,243 container proofs on 10 Dec), after the page has been read. That wastes reads, reader slots and proofs.

## Where reads are queued

Every read is queued by `public.svc_ondemand_submit_v1`. The only other route is `public.svc_module_compare_submit_v1`, which is for qualification. Every chat or job path reaches the reader through these two. The submit callers fall into two groups:

| Group | Callers | What PR M does |
|---|---|---|
| Fill | gap controller, calendar gap step, field-extract bind, cycle start (scheduled reads), monitor-scoped stage, page-moved steps, small-provider read stage, crawl-page follow-up | filtered |
| Prove | golden canary, mapping qualification (build, requalify, workflow requalify, module compare), engine pilot, UniFinder, course-monitor re-check | never filtered; they need the page whatever is filled |

## Design

1. **The rule.** `security.read_needed_v1(evidence, route)` answers one of three:
   - **needed**;
   - **already_filled_skip**: every field the route fills is already filled for the evidence's course;
   - **reread_due**: the fields are filled, but the stored copy has a sha this route never read successfully, or the last good read is older than the re-check window.

   The checks per field:

   | Field | Filled when |
   |---|---|
   | fee | 2027 international fee active |
   | intake | 2027 intake with a start date active |
   | English | active row |
   | entry | active academic entry row |
   | description | active description |

   Course pages only. A page with no single course (a fee list, a calendar, a provider page) is always needed.
2. **The submit.** `svc_ondemand_submit_v1` drops `already_filled_skip` items before the reuse check and queueing.
   - The answer gains `already_filled_skip` (a count) and `already_filled_by_field`.
   - Telemetry: one row per run in `pipeline.read_skip_runs` (route, university, skipped by field, kept, requested by).
   - The prove callers set the transaction flag `ondemand.skip_filled = off` (one guarded line each), so they are never filtered.
3. **The container proof.** The snapshot carries the university's filled (course, field) pairs, and d74-proof marks those rows `skipped_filled` instead of proving them.
   - This needs a reader redeploy. If it cannot be redeployed, the DB-side skip at submit already removes most of the waste.
4. **Settings (G2).** No field name or window is in code:
   - `read.skip_filled` (on/off);
   - `read.skip_filled_fields`, a map of route to fields: fields_v1 → fee, intake, English; description_v1 and description_summary_v1 → description; entry_tables_v1 → entry;
   - `read.skip_filled_recheck_days` (default 30, range 1 to 365).

## Guards

- Spec s1886: the prove callers are not filtered; filled courses are skipped; a new sha or a due re-check is kept; settings only.
- Rehearsal probe: one university's submit before and after, rolled back.
- G1: no job. G2: settings. G3: none. Locks untouched. Nothing dropped.
