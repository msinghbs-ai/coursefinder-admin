# Review: Intakes & Fees On-Demand Workflow Design (v7.1 + GDAM) and what can be retired

**Date:** 2 December 2026, about 19:40 AEDT
**Responding chat:** SS-Pilot (claude.ai project chat). **Agent/model/effort:** Claude, Opus 5.5, effort not exposed.
**Input:** `intakes_fees_on_demand_workflow_gdam_integration_design.md`, titled "StudySearch — Intakes & Fees On-Demand Workflow, Park & Refire Architecture, and UI Design", dated 2 Dec 2026.
**Checked against:**
- Admin `main` at `87214c4` (06:54 UTC)
- Pilot `main` at `2683d7a` (06:31 UTC): the s1533/s1534 migrations, `src/` screens, `scripts/` and edge functions
- the component register (generated 23 Nov)
- the job effectiveness assessment (live snapshot, 26 Nov)

**Status:** read-only review. No database read was made in that session. Every retirement below had to be confirmed against live data by S1-Build before anything was switched off.

**Lodged:** 2 Dec 2026 by S1-Build (Platform Admin prompt 20:12 AEDT). It replaces the earlier draft workflow plan as the build blueprint. Platform Admin answers, 20:30 AEDT:
- **fee-reader and fid-det-sweep:** fold them with an immediate cutover, with no 24-hour shadow for these two jobs.
- **Enrich fields:** build the back end now; build the screen after an interactive mock-up is accepted.

The prompt itself settles decisions 1 (A), 2 (A) and 4 (A). Decision 3 is answered by the live audit (see "Delivery status (s1538)" at the end). Decision 5 waits for the mock-up session.

---

## 1. Verdict

| Part of the design | Verdict | Why |
|---|---|---|
| Principles (§1) | ✅ Adopt | They match v7.1: no transaction across a call, stored evidence first, no new cron, year-scoped refresh, three outcomes. |
| Dual-source resolution and year rollover (§2) | ⚠️ Adopt with fixes | The direction is right (same-month only, no next-start guessing, per-year fees). It misreads two existing terms, leaves out fee scope keys, and has an intake-year ambiguity (§3.3). |
| "6-job" architecture (§3) | ❌ Do not build as written | About 80% of it already exists as live handlers (s1534 evidence queue and probe, `fid-det-sweep`, fee reader, `fee-schedule-etl`, `intake-dates-apply`, domain writers). The rest adds a fictional AI park state (`parked_ai`). Map the work onto existing handlers instead (§4). |
| New Admin route `Operations › On-Demand Field Workflows` (§4) | ❌ Do not build | It duplicates at least 7 existing screens and breaks the "no new dashboard, queue or register" rule. Extend **Layer 2/3 › Enrich fields** instead (§5). |
| Failure playbook (§5) | ✅ Adopt, with additions | Scenarios 1–5 follow the earlier v7.1 review correctly. Five scenarios that matter for intakes and fees are missing (§6). |
| Spend override (§4.1) | ❌ Rewrite | "Logs without blocking" conflicts with the standing spend rules (§3.4). |
| Diagram prompt (§6) | ⏸ Hold | Regenerate it only after the state names are corrected. As written it would draw `parked_ai`, the new route and the wrong thresholds. |

**Bottom line:** the design is a useful **gap list**. As a **build plan** it would create a second on-demand system next to the one that exists. Four ideas are worth taking into existing screens and handlers:
- re-queue a reason group by replaying stored evidence
- a warning badge as results near Firecrawl's 24-hour expiry
- splitting held items into lock, start-rule and Layer 4
- versioned new-year refresh

Several existing components can be retired or folded into dispatchers as a result (§7). None of the three edge functions in this flow should be retired.

---

## 2. What the design gets right

- **Stored evidence and rules before spend.** This matches s1534: stored documents first, then Firecrawl with a 60-credit request cap, and no AI.
- **Same-month calendar refresh, no next-start guessing.** This matches the protected Rule B / next-start holds.
- **A new claim (generation N+k) on refire, and the reservation kept on UNKNOWN.** These carry over the corrections from the earlier Atlas review.
- **Collecting before the 24-hour expiry, with a red badge.** This is a good operational guard if async Firecrawl jobs are ever used.
- **Held split into `manual_lock` / `awaiting_start_rule` / `l4_pending`, with independent unlocked fields still committed.** Correct GDAM behaviour.
- **Re-queuing a reason group after a reader fix without spending Firecrawl credits again.** Correct, and in line with "reuse stored originals".

---

## 3. Corrections required

### 3.1 Factual errors in names and figures

| Design says | Actual | Fix |
|---|---|---|
| `course_start_rules` (as a table) | A **screen label** (Provider policies › Course start rules). The tables are `pipeline.intake_offering_proposals` and `pipeline.intake_offering_decisions` (s1534). | Use the table names. |
| `provider_data_elsewhere` = "sibling course intakes" | It is an s1534 **absence class**: the provider publishes the data somewhere other than the course page. It does not refer to sibling courses. | Reword. If sibling-course reuse is wanted, it is a new rule that needs its own decision, because a sibling's intake does not prove this course's intake. |
| "135/140 active cap" | **136 active** at the 16:20 checkpoint. 135 is the **warning** level and 140 the **ceiling**. | Correct it. |
| "1.1 ms reaper" | 1.1 ms was a **rehearsal measurement**. The contract is a **10 ms statement budget**. | Quote the 10 ms contract. |
| Alignment "s1533–s1537" | s1536–s1537 are **AER** gridlock work. The intake work is s1533 (ledger) and s1534/s1535 (intakes Step 1 v3). | s1533–s1535. |
| `≥ 0.8` confidence, `≥ 8`-character quote at the GDAM gate | These are the **AER** machine-admission thresholds (18 Nov). Fees and intakes have **their own** admission rules: fee reader confidence and quote proof, the fee identity gate trigger, intake quote proof, calendar qualification, and the 5% Layer 4 audit sample. | Name each domain's own writer rules. Do not import AER thresholds. |
| "Check `pipeline.entity_completeness` for intakes and fees" | The ledger is seeded **for intakes only** (36,163 courses). It has no fee keys and no fee event capture. | Hidden effort: fee ledger seed plus capture triggers on `catalogue.course_fees` (§8). |
| Job 1 `security.ondemand_field_run_start_v1` (new) | The existing `pipeline.on_demand_requests`, `security.on_demand_open_v1`/`close_v1` and `public.admin_enrich_fields('preview'/'start')` already do this. | Extend the existing RPCs. |

### 3.2 `parked_ai` / `ai_ready` should be removed

AI extraction runs through OpenRouter as a **synchronous** HTTP call. There is no job ID and no completion webhook. "Park until the AI finishes" therefore has nothing to wait on, and the "AI signal receiver" half of Job 4 has nothing to receive. Fee AI already runs inside the **55-second soft stop**: no new item is started unless it can finish and land within the remaining budget.

Large documents should be split into chunks with a resume cursor. **Keep AI synchronous and bounded.** The only real async case is a Firecrawl crawl, batch scrape or extract job, and none is used today. This removes 2 of the 8 funnel stages and half of Jobs 4 and 5.

### 3.3 Year rollover: checks to make before building

1. **Fee key.** `(course_id, fee_type, academic_year, audience)` is not enough. The design also needs:
   - **currency** (no implicit AUD)
   - **basis/period**: whole-course tuition stays in Layer 4 by decision, and an unstated period is treated as per year and flagged
   - **campus, load and the component** where a schedule varies by them (the v7.0 fee-grain rule)
2. **Intake dates are year-specific.** "Update the date on that intake while keeping intake identity" could overwrite the 2026 Semester 1 date with the 2027 date. That would contradict "keep history". Confirm how `catalogue.course_intakes` holds the year:
   - If each row is a dated offering for one year, the 2027 date is a **new** row and 2026 stays as history.
   - If a row is a period with a current date, record the old date in the existing history first.
   This is a **decision point** (§9).
3. **Fee publishing season is now.** `provider-document-check-weekly-q4` (Oct–Dec) and `fee-schedule-etl` (one document per provider per fee year) already carry the new-year fee path. The design's "New-Year refresh" mode should start those, not replace them.

### 3.4 The spend override conflicts with standing rules

The design's override "logs all credits/USD used without blocking active fix runs on routine daily caps". The standing rules are:
- On-demand runs may bypass **scheduled shares** only, for an authorised purpose.
- They may **never** bypass the credit floor, account limits or the hard ceiling.
- An unknown or stale balance is not permission to spend.
- `actual + outstanding reservations + proposed ≤ every applicable cap` must still hold.

Rewrite the override as **"use the on-demand allowance"**: it follows the existing `on_demand_open_v1` estimate, reservation, expiry and close, and it can be refused.

---

## 4. Mapping the "6 jobs" onto existing handlers

| Design job | Already exists | What is actually missing |
|---|---|---|
| 1. On-demand seeder (new RPC) | `admin_enrich_fields` preview/start, `on_demand_requests`, `admin_intake_cohort_prepare_v1`, `admin_intake_run_now_v1` | Fees and intake dates as Enrich fields choices with the same preview, estimate and verify. A "reason group" scope. |
| 2. DB reuse and deterministic reader | `fid-det-sweep` (deterministic fee, intake and deadline reader), `svc_calendar_reread_next_v2` / `record_v2`, `intake_dates_plan_v3`, s1534 absence classifier | Nothing new; run it on demand through the same task. |
| 3. Firecrawl dispatch and park | s1534 `provider_intake_evidence_queue` plus the worker mode `intake_evidence_probe`, the `fee-reader` page fetch, `fee-schedule-etl` | The async-job record (external job ID, `next_check_at`, `result_expires_at`) only **if** async Firecrawl jobs are approved. Not needed for synchronous scrapes. |
| 4. Signal receiver | `firecrawl-monitor-webhook` (s1027: signature, nonce, archive with SHA-256, routing only) | Add the async-job event types to the same function (or a sibling sharing its code) only when async jobs are approved. No AI receiver. |
| 5. AI dispatch and fallback poller | Fee AI in `coverage-sweep` (55-second soft stop), reaper slice `svc_mdg_reap_slice_v1`, `queue-watch` | Fallback status check for async Firecrawl jobs only, inside an existing tick. |
| 6. GDAM refire and commit | `svc_fee_ai_record`, `svc_fee_schedule_apply`, `intake_dates_apply_v1`, `coverage-admit-intakes`, `mdg_resource_claim_v1` / `settle_v1` (fence), manual-lock mutex trigger | Wire the intake and fee writers onto the s1533 fence (`STALE_CLAIM`). This is part of the existing C01–C25 qualification, not a new job. |

**Result:** no new jobs. There are three genuine gaps:
1. Fees and intake dates in Enrich fields, with reason-group re-queue.
2. Fee ledger keys.
3. The fence wired into the intake and fee writers.

The async Firecrawl job record stays **designed only** until async jobs are approved.

---

## 5. Admin UI: extend existing screens, no new route

There is no top-level "Operations" menu. Operations sits under **Layer 2/3 Build & enrich › Operations**, with Data Delivery at the top. The proposed screen would repeat the following:

| Proposed feature | Existing screen | Recommendation |
|---|---|---|
| Field selector, scope, preview, start, retry, Firecrawl/AI toggles | `EnrichFields.jsx` (Layer 2/3 › Enrich fields) | **KEEP and extend** as the single on-demand field run. Add fees and intake dates, a reason-group scope and "Refresh new year". |
| Description on demand from the catalogue | `CourseDescriptionOnDemand.jsx` (starts the Enrich fields task) | **KEEP.** It is the model for intakes and fees: a catalogue entry point that runs the same task. |
| Stage funnel | `LaneFunnels.jsx` | **KEEP.** Add parked stages only if async jobs are approved. |
| Stall banner (0 transitions in 15 min) | `QueueWatch.jsx` (queue-watch every 15 min: Stuck, Out of toolset) | **KEEP.** Already does this. |
| Reason-code breakdown | `MissingIntakesCard.jsx` (s1534) | **KEEP and generalise to fees.** Add the "Re-queue reason group" action here. |
| Canonical, publication and consumer outcomes | `DataDelivery.jsx`, `GovernedIntake.jsx` (GDAM), `PimJobsMonitor.jsx` | **KEEP.** |
| Course start rule approval | `OfferingRules.jsx` (Provider policies › Course start rules) | **KEEP.** Link to it from held items. |
| Intake on-demand run by scope | `IntakeRunValidate.jsx` | **Merge candidate** (§7.4) |
| Per-university plan with its own on-demand allowance | `EnrichPlan.jsx` | **Merge candidate** (§7.4) |

Standing UI rules that apply:
- An interactive mock-up for an acceptance session **before** the build.
- A delivered-slice annotated mock-up (NEW / KEEP / RETIRE / DUPLICATE) saved in Drive M3.
- **Ask before merging views; list their actions first.** The action lists are in §7.4 for you to mark.

---

## 6. Failure playbook: scenarios to add

| # | Scenario | Existing behaviour to reuse |
|---|---|---|
| 8 | Firecrawl or AI budget refused | s1535: the item stays queued as `resource_blocked` and is retried the next Melbourne day. Refusals use no extraction attempts. |
| 9 | Scheduled lane and on-demand run on the same course and field | s1533 cross-lane fence on `work_resource_claims` (canonical-field resource key). The second run waits or gets `STALE_CLAIM`. It does not double-write. |
| 10 | Provider outside tier or policy scope (for example Otago, Te Wānanga: tier-2 / spend-policy holds) | Show it as a held reason with no fetch. Re-queue must not override the hold. |
| 11 | Admitted value does not reach consumers | Data Delivery and `intake_publication_check_v1` read-back. Report it as a separate outcome, not a success. |
| 12 | Re-queue of an unchanged reason group | Allowed only after a **reader or rule version change** or new evidence. Hard-reason holds are never re-queued in bulk ("do not reread unchanged evidence with the same failed method"). |

The existing scenario 7 ("pauses wasted polling") should name the existing change gate (s1395 `job_change_gates`) rather than invent a new pause.

---

## 7. Retirement assessment: cron jobs, functions, screens, scripts and edge functions

Source: the 26 Nov live job snapshot and the 23 Nov component register. **Every row needs a fresh live check (cron row state, readers, last run) by S1-Build before any change.** "Fold" means the work continues as a registered lane or rule inside an existing dispatcher, so the job keeps working but stops using its own cron row.

### 7.1 Cron jobs with their own row (intakes and fees)

| Job | Today | Recommendation | When | Active cron effect |
|---|---|---|---|---|
| `calendar-reread` | Cron row **off**, still registered **active** (flagged 26 Nov) | **Retire the cron row; keep the v2 functions** as the replay handler behind "Re-queue reason group" | Now | 0 (already off); fixes register drift |
| `fee-reader` | Every minute, AI fee engine | **Keep the engine; fold the trigger** into `coverage-lane-dispatch` as a registered lane | With the next lane release | −1 |
| `fid-det-sweep` | Every minute, deterministic fee, intake and deadline reader | **Keep the engine; fold the trigger** into a dispatcher | With the next lane release | −1 |
| `enrich-focus-refresh` | Weekly; ranks AU providers by missing English and intakes | **Retire** once Governor tiers (P0–P3) and capability are ON for these lanes | After s1533 qualification | −1 |
| `gap-causes` | Hourly "why missing" for all attributes | **Retire** once the ledger covers every attribute it reports (intakes only today) | Later | −1 |
| `provider-document-check-monthly` / `-weekly-q4` | Fee-document version checks | **Keep through the Oct–Dec fee season.** Replace them with the v7.1 known-source monitor (P3) and retire both after that | Q1 2027 | −2 |
| `fee-plausibility-guard`, `scholarship-fee-alignment`, `source-proof-feed` | Protection and downstream jobs | **Keep** | — | 0 |

**Possible reduction:** 2 active cron rows near-term, and up to 6 over time. This leaves room under the 140 ceiling.

### 7.2 Dispatcher rules and lanes (no cron row of their own)

| Rule / lane | Today | Recommendation |
|---|---|---|
| `fee-period-settle`, `fee-wording-rules`, `provider-basis-rule-admit`, `provider-fee-profiles-apply` | Mostly empty for 7 days | **Do not retire yet.** They are fee domain writers. Put them behind the change gate (run on new input only). Audit whether one fee admission rule can replace all four. |
| `process-results` (hourly intake measurement) | Feeds Process results and Automation progress | **Retire together with the screen merge** (§7.4) once Data Delivery and the ledger carry the same measurements |
| `intake-dates-apply`, `intake-rule-b-qualify`, `coverage-admit-intakes`, `l4-rule-fee-year-align`, `central-find`, `provider-facts` | Live writers and finders | **Keep** |

### 7.3 Functions and jobs already marked "retiring": finish the job

Each needs a live reader check, then removal with the usual 14-day data hold. These are leftovers under the housekeeping rule ("a new approach retires the old one").

- `security.intake_dates_plan_v1`, `security.intake_dates_plan_v2` (replaced by v3)
- `public.svc_calendar_reread_next`, `public.svc_calendar_reread_record` (replaced by v2)
- `security.calendar_default_intakes_apply_v1`, `security.semester_intake_apply_v1` (replaced by "intakes from the course's own page")
- Switched-off job rows `provider-calendar-defaults`, `provider-calendar-intakes`, `lean-qualify`: remove their catalogue rows once confirmed unused.

### 7.4 Admin UI screens: merge candidates (please mark what to keep)

| Screen | Its actions today | Proposed | Condition |
|---|---|---|---|
| `IntakeRunValidate.jsx` | Find providers; pick approved top AU universities; open a saved cohort; preview eligible courses; run stages; read AI diagnostic; verify catalogue & publication; bulk queue from the Providers grid | **Merge into Enrich fields** (intake dates as a field), then **retire** | Enrich fields gains cohort save/open, "verify publication" and the Providers-grid hand-over |
| `EnrichPlan.jsx` | Open a university's plan; retry failed steps; cancel a run; list runs; own on-demand allowance | **Merge into Enrich fields** as a "one university" scope, then **retire** | Plan steps and their retry/cancel move with it |
| `AutomationProgress.jsx` + `ProcessResults.jsx` | Pause or resume the intake job; observer readings by window; drill to courses; measure now; earlier measurements; per-university start dates | **Merge into Data Delivery (intake stream) and Lane funnels**, then **retire** with the `process-results` rule | Pause/resume moves to the lane control; history is kept |
| `GapCauses.jsx` | Refresh the hourly "why missing" snapshot | **Retire** with `gap-causes` | Ledger covers all attributes |
| `EnrichFields`, `CourseDescriptionOnDemand`, `LaneFunnels`, `QueueWatch`, `MissingIntakesCard`, `DataDelivery`, `GovernedIntake`, `PimJobsMonitor`, `FeeReader`, `FeeSchedules`, `OfferingRules`, `ProviderPolicies`, `KeyDates` | — | **Keep** | — |

The net effect is that 5 screens fold into 2 (Enrich fields and Data Delivery). No new route is added.

### 7.5 Scripts

| Script | What it is | Recommendation |
|---|---|---|
| `scripts/fee-schedule-run.mjs` | s1327 **scoped exception**: runs one fee schedule through `fee-schedule-etl` (dry run or apply) | **Retire** once Fee schedules has a governed "Run now (dry run / apply)" through Enrich fields |
| `scripts/structured-intake.mjs`, `scripts/intake-ready.mjs` | GDAM/DOT **producer transport**. "Intake" here means data intake, not course intakes. | **Keep.** They are thin governed wrappers and unrelated to this workflow. |

### 7.6 Edge functions

| Function | Recommendation |
|---|---|
| `coverage-sweep` | **Keep.** It hosts fee AI, the intake evidence probe and the deterministic reads. |
| `fee-schedule-etl` | **Keep.** It is the new-year fee path (one document per provider per fee year). |
| `firecrawl-monitor-webhook` | **Keep.** Extend it only if async Firecrawl jobs are approved. Do not create a separate "AI signal" function. |

None of these three edge functions can be retired. `toolset-runner` is already retiring (Firecrawl only) and is unrelated to this flow.

---

## 8. Risks and hidden effort

| Item | Impact | Note |
|---|---|---|
| Fee ledger seeding and event capture | Medium effort; needed before "check the ledger for fees" is true | A new key grain: course × year × audience × currency × basis |
| Intake and fee writers on the s1533 fence | Needed to stop scheduled and on-demand double-writes | Part of the open C01–C25 qualification |
| Screen merges | Operator retraining; Platform Guide updates | Mock-up acceptance first |
| Q4 fee season | Retiring the document checks now would miss new-year schedules | Keep them until Q1 2027 |
| Global budget (C10) still unqualified | An on-demand run plus scheduled lanes could exceed caps | No async or burst work before C10 passes |
| Consumer APIs | No change expected | Website/Zoho G3 (75 functions / 48 relations) untouched; read-back still required |

---

## 9. Decisions required

**DECISION REQUIRED 1. Where on-demand intake and fee runs live.**
- **A. Extend Layer 2/3 › Enrich fields; no new route (recommended).**
- B. Build the new `Operations › On-Demand Field Workflows` screen.

**DECISION REQUIRED 2. AI park states.**
- **A. Remove `parked_ai` / `ai_ready`; AI stays synchronous and bounded (recommended).**
- B. Keep them as designed (no vendor mechanism supports them today).

**DECISION REQUIRED 3. How a new year's intake date is stored.**
- **A. A new dated row for the new year; the earlier year is kept as history (recommended, subject to S1-Build confirming the current intake model).**
- B. Update the existing row's date, with the old date recorded in history.

**DECISION REQUIRED 4. Retirement wave 1** (low risk, after a live check by S1-Build).
- **A. Approve all of:** the `calendar-reread` row and register fix; fold the `fee-reader` and `fid-det-sweep` triggers; finish retiring the six §7.3 functions and three switched-off job rows (recommended).
- B. Approve only the register fix and the function clean-up; keep the cron triggers as they are.

**DECISION REQUIRED 5. Screen merges.** Please mark each screen in §7.4 as keep, merge or retire. A mock-up session follows before any build.

---

## 10. Consolidated next steps

| # | Action | Owner | Approval |
|---|---|---|---|
| 1 | Correct the design (§3.1–3.4) and lodge it as a mapping and gap note, not a build plan | Design author / SS-Programme-Control | No |
| 2 | Live check of every §7 retirement row (cron state, readers, last run) | S1-Build (read-only) | No |
| 3 | Retirement wave 1 | S1-Build | Decision 4 |
| 4 | Interactive mock-up: Enrich fields with intake dates, fees, reason-group re-queue and new-year refresh; merge view for §7.4 | Design lane, then S1-Build | Decisions 1 and 5 |
| 5 | Fee ledger keys and capture; intake and fee writers on the s1533 fence | S1-Build | No (within s1533 qualification) |
| 6 | Confirm the intake year model | S1-Build | Then Decision 3 |
| 7 | Regenerate the diagram prompt with the corrected states | Design lane | After 1–3 |
| 8 | Log the engagement row (Design, 15 min minimum) | S1-Build (the review chat had no GitHub push access) | No |

---

## Assumptions

- The current job and lane state is taken from the 26 Nov snapshot and the 23 Nov component register. Both may have changed since.
- "Scripts (UI)" in the request covers both Admin screens and repository scripts, so both are assessed.
- The design author is a non-Claude agent. Its references to the earlier v7.1 review are treated as adopted inputs.

## Sources

- Admin: `docs/platform/COMPONENT-REGISTER.md`, `docs/platform/2026-11-26-pim-job-effectiveness-assessment.md`, `docs/platform/2026-11-20-s881-cron-job-reconciliation.md`, `docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md` (s1533–s1537), `nz-enrichment-brief/2026-12-02-work-queue-cron-untethering-plan.md`, PR #1519 (Master Delta v1.2 §14)
- Pilot: `supabase/migrations/20261211007000_cf247_s1533_master_delta_gap_controller.sql`, `20261211008000_cf247_s1534_intakes_step1_v3.sql`; `src/EnrichFields.jsx`, `IntakeRunValidate.jsx`, `EnrichPlan.jsx`, `AutomationProgress.jsx`, `ProcessResults.jsx`, `GapCauses.jsx`, `MissingIntakesCard.jsx`, `OfferingRules.jsx`, `LaneFunnels.jsx`, `QueueWatch.jsx`, `DataDelivery.jsx`, `CourseDescriptionOnDemand.jsx`; `scripts/fee-schedule-run.mjs`, `structured-intake.mjs`, `intake-ready.mjs`; `supabase/functions/coverage-sweep/firecrawl.ts`
- Earlier review: `claude/v71-gdam-atlas-review-2026-12-02.md` (SS-Pilot project)

---

## Delivery status (s1538)

**Live audit:** read-only, 2 Dec 2026 20:15 to 20:35 AEDT, Supabase `fxcwkweaxjtknorudmwp`.

| §7 item | Live state | Done in s1538 |
|---|---|---|
| `calendar-reread` | Cron row off, never run; register said active | Register row set to retiring (14-day hold); cron row removed by paste file |
| `fee-reader` | Every minute, 1,440 runs in 24 h (8.3 s on average) | Folded: lane `fee-reader` (command byte for byte), cron row off, immediate cutover |
| `fid-det-sweep` | Every minute, 1,440 runs in 24 h (1.1 s on average) | Folded: lane `fid-det-sweep`, cron row off, immediate cutover |
| `provider-calendar-defaults`, `provider-calendar-intakes` | Cron rows off, no runs; retiring since 5 Nov | Paste file `PASTE-20261216-s1538-intake-legacy-retire.sql` |
| `lean-qualify` | Cron row off, no runs; retire after 4 Dec | Same paste file |
| `enrich-focus-refresh`, `gap-causes` | Active (weekly; hourly) | Kept: their conditions are not met yet |
| `provider-document-check-monthly` / `-weekly-q4` | Active; last runs 2 Dec and 1 Dec | Kept through the fee season |
| `security.intake_dates_plan_v1` / `v2`, `public.svc_calendar_reread_next`, `security.calendar_default_intakes_apply_v1`, `security.semester_intake_apply_v1` | No caller in the database, cron, lanes or repository | Dropped by the paste file (guarded) on or after 16 Dec 2026 |
| `public.svc_calendar_reread_record` | **Live:** `public.svc_calendar_reread_record_v2` calls it | Kept; register corrected to active |

**Decision 3:** the existing model already matches option A.
- `catalogue.course_intakes` holds one dated offering per row, with `intake_year` and `start_date`. Its identity is `(course_id, source_id, source_intake_key)`.
- `security.intake_dates_apply_v1` fills a year or date only where it is empty, and never overwrites one.
- Changes are kept in `pipeline.course_intake_date_events`.
- Active rows by year: 2026: 10, 2027: 6,215, 2028: 11, no year: 26,360.

**The three gaps:**

| Gap | Delivered in s1538 |
|---|---|
| 1. Fee ledger | Fees ledger keyed by course × fee year × audience × currency × basis, with capture on every fee change |
| 2. Fence | `mdg_write_fence` on intake and fee writes, with `STALE_CLAIM`. Run now of `intake-dates-apply` claims its cohort first. Lane `mdg-reaper` runs the reaper (10 ms budget) |
| 3. Enrich fields | `public.admin_enrich_requeue_v1`: targets, reason groups, preview and re-queue. Intake dates are re-queued only after a rule change. Fee AI technical failures are re-queued only within the spend check. The screen follows the mock-up |
