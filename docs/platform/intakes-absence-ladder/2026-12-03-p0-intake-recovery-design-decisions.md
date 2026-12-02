# P0 intake recovery: design decisions (S1-Build, s1541 and s1542)

**Date:** 3 December 2026, 01:30 AEDT. **Owner:** S1-Build.
**Assignment:** `2026-12-02-p0-intake-recovery-s1-build-assignment.md` (issued 2 Dec 2026, 23:20 AEDT).
**Evidence:** `StudySearch-P0-Intake-Recovery-and-Measurable-UI-2026-12-02.md` (S3-Data-Gaps v1.0) and `2026-12-02-p0-intake-recovery-review.md` (SS-Pilot).
**Live reads:** made only through the rolled-back dry-run workflow (probe branch `s1-build-s1541-wp0-probe`, never merged), 2 Dec 23:20 to 3 Dec 01:20 AEDT.

## 1. What the live system showed (WP0)

| Question | Answer |
|---|---|
| Why have no dates been filled since 11:26 AEDT, 2 Dec? | **No input has changed.** The date planner `security.intake_dates_plan_v3` looks at an intake again only when its inputs fingerprint changes: the approved calendar set, the evidence, the course address, the settings or the wording. Run over its next 2,000 candidates, it returns **0 rows**. `intake-dates-apply` runs hourly from the admission-rule-runner and is idle, not broken. |
| Did the s1538 fence stop writes? | **No.** `pipeline.mdg_fence_events` holds 0 events, and fills stopped ten hours before s1538. |
| Does the `calendar_extraction` handoff reach the planner? | **Yes, by design.** An approved calendar changes each intake's fingerprint, so the next apply plans it. The tick's text named `security.semester_intake_plan_v1`, which is an October read-only planner for pending Layer 4 items. The text is corrected. |
| Is calendar qualification switched off? | **No.** `central.calendar_qualify_main_teaching` is 1. `policy-auto-approve` runs it every 10 minutes. **135 intake calendar proposals across 93 providers are held**, each with a recorded reason and next check in `pipeline.calendar_qualify_decisions`. |
| Does the stored calendar re-read run? | **Only on demand.** Its cron row was off before 26 Nov, and nothing replaced it. 40 re-reads sat at `sent_to_ai` from 13 Nov, although every central AI queue row of their documents had finished (107 done, 43 failed). |
| What are the 588 `HELD:BUDGET_GATE` providers? | 579 are tier 2 or 3 with **no stored source** (tier policy). 8 hold a stored calendar whose source is not in a readable state. 1 holds English only. None is a budget hold. |
| Why 139 active cron jobs? | The Platform Admin's area resumes (about 21:58) switched the two folded cron rows (`fee-reader`, `fid-det-sweep`) on again, because s1538 had left them active in the component register. The other 3 above the checkpoint are the self-pausing idle jobs. **Fixed by s1541** (137). |
| Live-only objects (WP0b)? | **Correction:** none found. `semester_intake_plan_v1`, `admin_automation_control(_v1)`, `course_intake_date_events`, `calendar_reread_state` and `calendar_qualify_runs` are defined in `supabase/migrations-archive/`. The first WP0 record (2 Dec, 23:45 AEDT) called them live-only, which was wrong. Their live definitions were not compared byte for byte with the archived files. |

## 2. Decisions

| # | Decision | Why |
|---|---|---|
| D1 | **Calendar route owner: lane `calendar-reread`** on `coverage-lane-dispatch`. It runs hourly with the retiring cron command byte for byte. | `svc_calendar_reread_next_v2` already is the change gate. A document is read again only when its stored content hash or the reader version changes, or its university needs dates again. The on-demand Re-queue reason group calls the same worker mode and claim, so there is one route. No cron row. |
| D2 | **Stuck AI re-reads are read again from the stored copy** (tick step, setting `intake_evidence.sent_to_ai_stale_days` = 7). | The AI queue finished without a recorded result. The stored bytes are reused, and nothing is fetched. |
| D3 | **Evidence selector: intake calendars only.** Approved edition first, then proposed, then the current and next edition year, then rank. A document the same worker already read with no proposal is skipped. | No source kind for offerings or admissions exists, and no verified intake-bearing English section is recorded, so English documents take no intake slot. The selector and the release gate share one function (`security.intake_evidence_docs_v1`). |
| D4 | **Typed holds.** The worker's `HELD:BUDGET_GATE` is typed by the record function. **Tier 0 or 1:** `resource_blocked` (`credits_refused`), retried from the next Melbourne day (s1535). **Tier 2 or 3:** `HELD:TIER_POLICY` with the predicate, claim, stored sources, budget snapshot, owner and release condition (column `hold`). | A budget reset never releases a tier-policy hold. Only a stored intake calendar that the selector would read releases it (the change gate in the tick). Existing rows were reclassified without a state change. |
| D5 | **No planner change (WP4).** | The planner already takes page-date-ready rows first and has no due work. Rule B stays provider-specific (`intake_dates.month_unique_match` = 0; `calendar-v3-nearest-start` applies only to the approved list `intake_dates.nearest_start_providers`). |
| D6 | **Coverage read model:** `security.intake_coverage_v1`, read by `public.admin_intake_coverage_v1` (Pipeline Operator and above). One table: `pipeline.intake_coverage_checkpoints`. | Gains, removals and corrections need a fixed cohort, and course membership at a past time cannot be rebuilt from the canonical tables. The model reads live in about 1.2 seconds, inside the signed-in limit, so no snapshot job is needed. |
| D7 | **The screen waits for a mock-up.** | Data Delivery › Intakes is built only after the Platform Admin accepts the delivered-slice mock-up. Intake Run & Validate, Automation Progress and Process results are not retired (review Decision 5 is open). |

## 3. Baseline (rehearsal, 3 Dec 2026 00:22 AEDT; checkpoint `p0-2026-12-02`)

| Scope: all active AU, NZ and CA courses (36,163) | Covered | Left | Covered % |
|---|---|---|---|
| Any intake | 13,777 | 22,386 | 38.10 |
| Dated intake | 3,408 | 32,755 | 9.42 |
| Future-dated intake | 3,401 | 32,762 | 9.40 |

- Courses with an intake starting this year: 7. Next year: 3,400.
- Intake rows: 32,169 active, of which 26,344 have no date (18.11% complete).

## 4. DECISION REQUIRED: the held calendars

135 intake calendar proposals (93 providers) are held by the qualification rule. Their held reasons:

| Edition year | Reason | Proposals |
|---|---|---|
| 2027 | adds no new value | 12 |
| 2027 | blocked word in the address | 7 |
| 2027 | Platform Admin rejected the address | 7 |
| 2027 | too few starts | 5 |
| 2027 | excluded by calendar scope | 3 |
| 2027 | scope check (series or families) | 4 |
| 2028 | Platform Admin rejected the address / excluded by scope | 10 |
| not recorded | excluded by calendar scope 28, no dated starts 15, blocked word 11, edition not current 10, not a calendar page 5, rejected address 5, host not the provider's website 3 | 77 |

The table shows the 16 largest groups (125 of the 135). The full list, one row per proposal, is on Course start rules (the existing approval surface).

Approving these calendars is the only input that would let the planner fill new dates now. The options are:
1. **Review the 2027 and 2028 held calendars on Course start rules** (recommended). It starts with the rule refusals that do not involve a rejected address.
2. Keep the rule as it is, and let new calendar re-reads produce fresh proposals.
3. Relax a qualification setting. That is a policy change, and is not proposed here.

## 3 Dec 2026 07:10 AEDT: intakes go-ahead (S1-Build, s1550)

- **Calendar holds are engineering work, not Platform Admin decisions.** A held calendar is recovered by finding, fetching, reading and qualifying another official source. Only a conflict with a person's decision goes to the Platform Admin: a contradiction with an approved or hand-set calendar, a rejected or withdrawn value, or a container (binary PDF) run.
- **D6 does not gate the existing lanes.** The v7.1 capability switches apply only to the new Governor admission path.
- **Calendar search runs on the university's own host.** Before, it ran only for universities with a course link recipe. The query names the next Melbourne year, and found addresses are kept only on that host (at most 3 a search).
- **Recovery queue.** These go into the existing provider-facts lane:
  - every university with undated intake rows and no usable calendar;
  - every university whose calendar is held for a recoverable reason.
- **Not queued:**
  - terminal holds (adds_no_new_value);
  - conflicts with a person's decision;
  - manual locks;
  - blocked_word, which is reviewed against its quotes.
- **Rule B by rule.** A university whose Rule B qualification test passes unchanged is listed by the job itself while `intake_dates.rule_b_auto_list` is 1. This is logged as a machine decision. A failed later check still takes it off. `intake_dates.month_unique_match` stays 0.
