# P0 intake recovery: review of the S3-Data-Gaps audit and the S1-Build assignment prompt

**Date:** 2 December 2026, about 23:20 AEDT
**Responding chat:** SS-Pilot (claude.ai project chat). **Agent/model/effort:** Claude, Opus 5.5, effort not exposed.
**Input:** `StudySearch-P0-Intake-Recovery-and-Measurable-UI-2026-12-02.md`, v1.0 (S3-Data-Gaps, 22:58 AEDT).
**Basis for the mandate:** `intakes-fees-ondemand-workflow-review-2026-12-02.md` (Admin copy `docs/platform/2026-12-02-intakes-fees-ondemand-workflow-review.md`).
**Checked against:**
- Pilot `main` `7177dd1` (head migration `20261212057000`, which matches the audit)
- Admin `main` `4396144`
- The s1534, s1535, s1538 and s1539 migrations, and the `coverage-sweep` worker

No live database read was made in this session.

---

## Part A. Review

### A1. Verdict

**Accept as the P0 evidence base, with 6 corrections or additions (A3).**

The audit does several things well:
- It keeps the original calendar-to-date mechanism instead of inventing a new pipeline.
- It separates scheduler activity from data gain.
- It defines coverage arithmetic that can be tested.
- It separates direct evidence from hypotheses.
- Its stated limitations are honest.

I checked the arithmetic and it holds. For example, 3,408 / 36,163 = 9.42%, and the fixture's 3,508 / 36,163 = 9.70%. Covered plus left equals the denominator in every row.

### A2. Defect claims checked against git

| Audit claim | Git result | Comment |
|---|---|---|
| **P0-B:** the evidence selector takes `english_policy` documents | ✅ **Confirmed.** `svc_intake_evidence_next_v1` (s1534, not replaced since) has `s.kind in ('intake_calendar','english_policy')`, ordered by kind, then `rank`. There is no edition or year filter. | A direct defect. |
| **P0-C:** `HELD:BUDGET_GATE` goes to `blocked` with no `next_eligible_at` | ✅ **Confirmed.** s1535 moved only tier 0/1 rows back to the queue. Tier 2 and above stay `blocked` with NULL. | **The audit understates this.** See A3.1. |
| **P0-A:** the `calendar_extraction` handoff to the planner is unproven | ✅ **Confirmed, and worse.** The handoff names `security.semester_intake_plan_v1`. That name appears **nowhere** in git apart from this text string, and not in the component register. | Either a live-only object (a governance gap) or a dead end. See A3.2. |
| **P0-A:** the legacy `calendar-reread` cron is inactive with no replacement route | ✅ **Confirmed.** s1538 formally retired its cron row. Its replacement is "Re-queue reason group" plus worker mode `calendar_reread`, which is **on demand only**. The cron row was already off before 26 Nov, so s1538 did not cause this, but it also left no recurring route. | See A3.2. |
| Calendar qualification has been silent since 29 Nov | ✅ **Consistent.** `security.calendar_qualify_v1` returns at once unless `central.calendar_qualify_main_teaching = 1` (default 0), run by `policy-auto-approve`. | Switching it on is an **approval policy** decision, not engineering (A3.3). |
| The year model is not stated | ✅ **Resolved by s1538.** `catalogue.course_intakes` holds one row per dated offering. The writer fills only empty values and never overwrites. A new year's date is a new row. | INT-P0-02 can test against this directly. |

### A3. Corrections and additions

**A3.1 Most of the 572 `HELD:BUDGET_GATE` providers are not held for budget.**

The worker (`coverage-sweep/index.ts:2192`) records `HELD:BUDGET_GATE / no_source` whenever two things are true:
- `paid_allowed` is false
- there are no stored documents

`paid_allowed` is false for **every tier 2+ provider by design** (`intake_evidence_claim_v1`), whatever the day's credits. The audit found 566 of the 572 have no stored calendar or English source. So this group is really:

> **tier policy (no paid allowance) + no stored source**

That has two consequences:
- A budget reset or extra allowance will never release them, and must not.
- They need their own typed reason, an owner (discovery, or a Platform Admin tier decision) and a release condition (a stored source arrives).

Only a real `credits_refused` is a budget hold. That case is already `resource_blocked`, retried the next Melbourne day.

**A3.2 The calendar route needs one named, recurring owner.** At present:
- The stored re-read runs only on demand.
- Qualification is switched off by a setting.
- The `calendar_extraction` handoff names a function that git does not contain.

S1-Build should do three things:
1. Confirm whether `semester_intake_plan_v1` exists live (`pg_proc`).
2. If it does not, point the handoff at the live `intake_dates_plan_v3` input route.
3. Register the stored re-read as a **lane on the existing dispatcher**, triggered by a change (reader version or content hash). No cron row.

**A3.3 Calendar qualification by rule is a policy switch.** Turning `central.calendar_qualify_main_teaching` on lets the platform approve main teaching calendars without a person. That is the Platform Admin's decision.

Until then, the 104 held 2027 decisions (56 providers) should each carry a typed hold reason, an owner and a next action. They should be shown to the Platform Admin as one consolidated approval list.

**A3.4 The cron count does not reconcile.** s1538 folded `fee-reader` and `fid-det-sweep` into lanes, taking 2 active cron rows away from the 136 checkpoint. The audit nevertheless reads **138 active at 22:58**. That is above the 135 warning level and 4 more than expected.

Self-pausing idle jobs (`boost-extract`, `coverage-read`, `coverage-read-2`) explain up to 3. s1539 shows a maintenance resume nearly switched the folded rows back on. S1-Build must name every row before any P0 work adds load.

**A3.5 Manual locks are now 7,589, not 7,588.** One description lock was created in Admin at 22:08. The guardrail should read "no reduction in manual locks caused by this work; 7,589 at 22:58".

**A3.6 The fence added in s1538 could be the cause of zero fills.** s1538 added the `mdg_write_fence` trigger on `course_intakes` and `course_fees`. Fills have been zero since 22:30. Before blaming acquisition, check:
- `pipeline.mdg_fence_events` for skipped writes
- any `STALE_CLAIM`
- hourly filled events in `course_intake_date_events` for 24 hours before and after s1538

This is a hypothesis to verify, not a finding.

### A4. Consistency with the earlier Intakes & Fees review

| Point | Status |
|---|---|
| No new screen; no `parked_ai` / `ai_ready`; no spend override past the credit floor, account limits or hard ceiling | The audit is consistent with all three. |
| UI home | The audit puts the coverage scorecard in **Data Delivery → Intakes** and uses the existing Intake Run & Validate and Automation Progress drill-downs. This fits. The merge of those screens (review Decision 5) is still open, so **do not retire them in this P0**. |
| Enrich fields screen | Mock-up first, per the Platform Admin answer at 20:30. Not in this P0. |

---

## Part B. Prompt for S1-Build

The Part B prompt (issued 23:20 AEDT) is lodged verbatim beside this file: `2026-12-02-p0-intake-recovery-s1-build-assignment.md`. Source copy: SS-Pilot project document `claude/p0-intake-recovery-review-and-s1-build-prompt-2026-12-02.md`.

---

**HANDOVER**
- **Calling chat:** Platform Admin (Mandeep), SS-Pilot project
- **Responding chat:** SS-Pilot (claude.ai project chat)
- **Actual agent/model/effort:** Claude / Opus 5.5 / not exposed
- **Next destination:** S1-Build
- **Receiving agent:** Claude Code (S1-Build)
- **Recommended model/effort:** current approved configuration / High
- **Required action:** run the Part B assignment, WP0 first
- **Return response to:** SS-Pilot / SS-Programme-Control
- **Finished:** 02 Dec 2026, 23:20 AEDT
