ASSIGNMENT — P0 INTAKE RECOVERY AND MEASURABLE COVERAGE (CF-247, F-INT)

Calling chat: SS-Pilot (Platform Admin, Mandeep) · Calling agent: Claude / Opus 5.5 / effort not exposed
Passing to: S1-Build · Required agent: Claude Code (S1-Build, sole engineering, migration and release writer)
Recommended model/effort: current approved S1-Build configuration / High
Return to: SS-Pilot and SS-Programme-Control (record outcomes in your M3 Chats doc)
Issued: 02 Dec 2026, 23:20 AEDT

## 0. Basis and authority
- Basis: `docs/platform/2026-12-02-intakes-fees-ondemand-workflow-review.md` (supersedes the earlier draft workflow plan as a build blueprint) and your s1538/s1539 release entries.
- Evidence: S3-Data-Gaps "P0 intake recovery and measurable delivery UI" v1.0 (22:58 AEDT), plus the SS-Pilot review of it (Part A of this file; lodge both in admin `docs/platform/intakes-absence-ladder/`).
- Repos: msinghbs-ai/Coursefinder-Pilot and msinghbs-ai/coursefinder-admin. DB: Supabase fxcwkweaxjtknorudmwp only (never coursefinder-demo).
- Mode: Full-Go under PC-20261201-SINGLE-ENGINEERING-CHANNEL and PC-20261201-NO-CI-CHURN. Repo-first: PR → green CI → rolled-back live dry run → merge → deploy on merge. No interactive execute_sql; read live through the non-interactive live-dry-run workflow (rolled back).

## 1. Guardrails (hard; stop if any would be breached)
1. Manual locks: preserve every lock. Baseline 7,588; 7,589 at 22:58 after one Admin description lock. No reduction caused by this work.
2. Consumer contract G3: 75 functions / 48 relations, byte-for-byte. No Website/Zoho/Portal response change.
3. Layer 4: 1,989 pending items. No bulk settle, withdraw or re-route.
4. Cron: 0 new cron jobs. Checkpoint 136 active (warning 135, ceiling 140). The audit read 138 at 22:58 after s1538's −2 fold. Reconcile it first (WP0). This work must not raise the count, and must not switch on any retired or folded row (s1539 rule).
5. No separate on-demand UI screen or route. No `parked_ai` / `ai_ready` states. AI stays synchronous and bounded inside the 55 s soft stop.
6. Spend: no on-demand override may pass the credit floor, account limits, hard ceilings or `actual + open reservations + proposed ≤ cap`. An unknown or stale balance is not permission. No allowance or ceiling change. intake_evidence.fc_credits_day stays 60.
7. Preserve: E13/E16, D11, Rule B with per-provider qualification (`intake_dates.month_unique_match = 0` stays), DR-15 holds 7739/7873, protected courses 0101584 / 085445A / 085528J / 085537G, Monash identity exclusions, source-policy holds.
8. No new pipeline, queue, scheduler, register or dashboard. Reuse: completeness ledger (s1533), fence (s1538), Re-queue reason group (s1538), field execution registry lanes, admission rules, DR-19 alerts, Data Delivery.

## 2. Work packages (one Pilot PR + one Admin PR; bundle them)

WP0 — Live read-only baseline (no PR; record in the release entry)
a. Head, active cron rows by name (explain 138 against the expected ~134; list idle-pause toggles), manual lock count, G3 checksums, Layer 4 pending.
b. Does `security.semester_intake_plan_v1` exist live (`pg_proc`, definition md5)? If it does, it has no migration: log it as a governance gap. If it does not, the `calendar_extraction` handoff in `intake_evidence_tick_v1` is a dead end.
c. s1538 fence effect: `pipeline.mdg_fence_events` skips and STALE_CLAIM since deploy; filled events per hour in `pipeline.course_intake_date_events` for 24 h before and after s1538; `intake-dates-apply` and `coverage-admit-intakes` written counts.
d. Calendar route: callers of `calendar_reread` mode / `svc_calendar_reread_next_v2`; `central.calendar_qualify_main_teaching` value; last `calendar_qualify_runs`; the 40 `sent_to_ai` reread states against completed results and current hashes.
e. The 572 `blocked / HELD:BUDGET_GATE` providers, split by provider tier, stored calendar or source present, and paid_allowed.

WP1 — P0-A Calendar route continuity (one effective route)
- The stored calendar re-read runs as a registered lane on the existing coverage-lane dispatcher. It is triggered only by a changed input (calendar reader version, content hash, new stored edition) through the existing change gate. No cron row. No double route with the on-demand Re-queue reason group: both use the same handler and claim.
- `calendar_extraction` evidence events reach the live planner input (`intake_dates_plan_v3` via the approved calendar set), not a missing function.
- Reuse stored bytes and hashes before any paid fetch. Never re-read unchanged, rejected or superseded editions.
- Qualification: do NOT switch `central.calendar_qualify_main_teaching` on. For each held 2026/2027/2028 decision, persist a typed hold reason, owner and next action. Prepare one consolidated "calendar approvals" list (the 104 held 2027 decisions across 56 providers first) for the Platform Admin through the existing Course start rules / calendar approval surface. Return it as DECISION REQUIRED (§4).

WP2 — P0-B Evidence selector (`svc_intake_evidence_next_v1`)
- Only `intake_calendar` and authoritative offering/admissions sources. `english_policy` is allowed only where a verified intake-bearing section is recorded. English-only material uses no intake work slot.
- Order by source role, then verified edition (current, then next, from the calendar decisions and proposals), then rank.
- Skip a document whose hash, parser version and prior outcome are unchanged, unless a changed-method replay applies.
- An unrelated document never produces `location_not_found` / no-intake. Keep course and campus scope.
- Check the definition md5 before replacing it.

WP3 — P0-C Typed holds and recovery
- Split the worker's `HELD:BUDGET_GATE / no_source` (coverage-sweep line ~2192: `!paid_allowed && !docsRead`) into:
  (i) tier policy, no paid allowance, no stored source. Stays blocked. Owner: discovery / Platform Admin tier policy. Release condition: a stored calendar or offering source appears for the provider (input change via the change gate). Never released by a budget reset.
  (ii) real spend refusal (`credits_refused`). Stays `resource_blocked`, retried from the next Melbourne day (existing s1535).
- Reclassify the existing blocked rows' reason metadata only. Do not change their state or release them.
- Persist the exact predicate, source and claim IDs, budget snapshot, owner and condition on each hold. No blanket retry, no allowance increase. Source-policy holds (189 `source_policy_narrow`) stay separate.

WP4 — P0-D Date planner priority and throughput
- The planner works in this order:
  (1) stored approved current-year calendar + exact course period proof + unlocked eligible undated intake
  (2) stored exact course date evidence and admitted offering labels through the existing rule
  (3) recoverable 2027 calendar or offering gaps with changed source evidence
  (4) new acquisition only where no reusable proof exists, within existing authority
  (5) genuine human or terminal outcomes reported separately
- Provider-queue recovery must not starve `intake-dates-apply`.
- If WP0c shows the fence skipping legitimate writes, fix the claim handover (scheduled writer claims or no live competing owner), not the fence rule.
- Never map the 5,174 month-only rows to nearest start. Rule B stays provider-specific.

WP5 — Measurable coverage (back end now; UI after mock-up)
- One read model for Data Delivery → Intakes, implementing the §5.2 metrics of the S3 audit:
  - denominator and exclusions
  - any / exact-date / future-date covered and left, with raw counts and %
  - intake-row completeness and year-specific coverage
  - new retained covered courses, removed coverage, corrections
  - consumer verified per surface
- Grain: distinct active course IDs (AU/NZ/CA, international-open and all).
- N = 0 shows N/A. Replays, duplicates, worker success and proposals never increase coverage. Withdrawal and expiry decrease it.
- A fixed checkpoint cohort for gains, alongside the live figure.
- Use the completeness ledger, scoped read models and existing rollups with a snapshot time and stale badge. No full-table scan per render, no new scheduler, no metrics-only table unless proven necessary.
- UI: mock-up first. Atlas updates the versioned Admin UI mock-up. You produce the delivered-slice annotated mock-up (NEW / KEEP / RETIRE / DUPLICATE) in Drive M3. The UI build waits for Platform Admin acceptance.
- Do not retire Intake Run & Validate, Automation Progress or Process results in this P0 (review Decision 5 still open).

## 3. Acceptance (all required; no green-only acceptance)
- S3 audit tests INT-P0-01 to INT-P0-12 with positive and negative fixtures, including:
  - IELTS-only source refused (03)
  - budget versus tier-policy hold recovery (04)
  - one effective calendar route (07)
  - lost lease and duplicate receipt (08)
  - coverage arithmetic (10)
  - consumer parity (11)
- Immediate production acceptance: within 5–10 min of deploy, a governed Run now on a small bounded cohort of known eligible courses (stored approved 2027 calendar + exact period proof). Verdict PASS / FAIL / BLOCKED from canonical before/after course-ID sets, producing run, evidence ID and SHA-256, and Website/Zoho/Portal read-back.
- Then two natural unattended cycles with retained eligible outcomes, or proof that no eligible work remains.
- Report deltas: dated courses (baseline 3,408 / 36,163), future-dated (3,401), any intake (13,777); hold populations by typed reason; actual spend (credits, US$); cron count; locks; G3 checksums.

## 4. Stop and ask (DECISION REQUIRED, multiple choice, recommended option first)
- Switching on calendar qualification by rule, or approving the consolidated calendar list.
- Any paid discovery for tier 2+ providers with no stored source.
- Any allowance, ceiling, tier or source-policy change; any consumer contract change; anything destructive; any cron count above 136 that this work causes.

## 5. Records
- Admin:
  - release entry
  - the four runsheet files appended identically (verify by fresh clone and diff)
  - TEST-REGISTER.md
  - design decisions doc (calendar route ownership; typed hold split)
  - component register regenerated (the calendar re-read lane, plus any live-only object found in WP0b)
  - CURRENT-STATE.md
- M3 Chats doc at checkpoints. One ROADMAP-ENGAGEMENTS.csv row (Development; human minutes only).
- Reply format: open with chat identification and the 10–15-line dashboard; end with the HANDOVER block and Next Actions.