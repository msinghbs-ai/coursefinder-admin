# C15 `admin_inbox_v1` and `admin_inbox_act_v1`: design note for the reported data gaps inbox (s1949)

**Status** · Draft for review, 14 Dec 2026 18:10 AEDT. Owner: S1-Build. Verifier: COORD-S1. Approval: UI-ReportedDataGapsInbox (Platform Admin by name, PC-V73-20261214-03). Specification: `reported-gaps-and-admin-parity.md` v7.3.1. No migration has been written from it yet.

## Deployment evidence (checked first, as the specification asks)

A rolled-back rehearsal probe on live (14 Dec 2026, Pilot branch `ui/admin-catalogue-c6`) listed every function named like the inbox or reported issues:

| Function on live | md5 (first 8) |
|---|---|
| `public.admin_reported_issues_v1(p_args jsonb)` | cc99b203 |
| `security.reported_issues_v1(p_args jsonb)` | ef6a539d |
| `security.reported_issue_rows_v1()` | dec7c989 |
| `security.reported_issue_evidence_v1(p_field, p_course, p_verification, p_status)` | 6794ebf7 |

- **`admin_inbox_v1` and `admin_inbox_act_v1` do not exist on live.** The new Admin's Requests screen therefore shows "missing" today.
- The two C15 functions are missing adapters, to be built over the existing store, not a new store.

## What already exists and is kept

| Piece | Where | Kept as is |
|---|---|---|
| Report store | `pipeline.counsellor_feedback` (s1025, extended by s1281): field, displayed value, audience, year, origin, idempotency key, stage | yes; report ids and history unchanged |
| Retry and open-report checks | `public.counsellor_feedback_submit_v1` (s1281): the same key returns the first report; a second open report by the same person on the same course and field returns the open one | yes |
| Reporter reads | `report_summary_v1`, `report_inbox_v1`, `report_detail_v1`, `report_ack_v1` (own reports only, rank 2 and up) | yes |
| Stages | received, investigating, awaiting_input, awaiting_verification, fixed, not_changed | yes, extended below |
| Verified resolution | `security.counsellor_feedback_verify_v1`: fixed only when the catalogue holds and verifies the field **and** the consumer read serves the corrected value | yes; the only way to close as fixed |
| Decisions | Layer 4 kind `counsellor_feedback` (inbox detail and decide) | yes; origin decision authority preserved |
| Timeline | `pipeline.admin_control_events`, target `counsellor_feedback:<id>` | yes; one event per transition |

## What C15 adds (additive only)

1. **`public.admin_inbox_v1(p_args)`** (read, Platform Admin, rank 6 on the server).
   - Filters: status, user, owner, origin, field and age.
   - Counts: reports, unique users, distinct cases and unread updates.
   - Rows use the screen's status words: Open = received; In progress = investigating; Hold = awaiting_input or a new hold with reason and review date; Closed = fixed, not_changed or declined, with the outcome.
   - Never shows another reporter's identity to a reporter (this read is admin-only), and never returns internal notes outside the admin view.
2. **`public.admin_inbox_act_v1(p_action, p_args)`** (write, Platform Admin, each with a reason). Actions: assign, reply (public), note (private), hold (reason and review date), release hold, decline, duplicate (link), split, merge, reopen, and verify (runs the existing verification).
   - Every action writes one `admin_control_events` row, and a fix moves through the existing verification only.
3. **Case linking.** A link table `pipeline.counsellor_feedback_cases` (report id to case id, linked by, reason, at). It does not replace any report.
   - Automatic linking only for identical issue, entity, field, campus, audience, year and fault within one visibility boundary. Conflicting corrections and unknown identities are never linked automatically.
   - Split and merge are audited actions. A changed revision unlinks for re-evaluation.
4. **Hold fields** on `pipeline.counsellor_feedback`: `hold_reason`, `hold_review_at`, `owner_id`. Nullable; existing rows unchanged.
5. **Notifications** through the existing reporter read state (`counsellor_feedback_reader_state`, unread per person) and the existing Portal notice path. One event per transition and recipient, so a reconnect reads the missed updates once. Email only under the existing preference setting.

## Not in C15

- No new ticket store, polling job or scheduled task (G1).
- No change to the Website or Zoho contracts (G3).
- No bulk closure of the feedback spreadsheet.
- Rows 52, 359 and 707 are test references only and are not edited.

## Tests (signed, as the specification lists)

Two reporters, an unrelated user and the Platform Admin, covering:
- concurrent repeats, and distinct years and campuses;
- a private note, a Hold, a reply and a reconnect;
- failed verification, a regression and a successful closure;
- row 52 as the card/detail mismatch case, and 359 and 707 as unsupported-source negatives.

## Order

C6 (Catalogue) merges first. C15 follows: the migration with md5 guards on the s1281 functions it calls, then the new Admin Requests screen, then the Portal and current Admin "My reports" entry points.
