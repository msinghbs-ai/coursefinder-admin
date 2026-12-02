# StudySearch — P0 intake recovery and measurable delivery UI

**Handover:** S3-Data-Gaps → Atlas / SS-Programme-Control / S1-Build / Platform Admin  
**Document:** v1.0 · 2 December 2026 · 22:58 AEDT  
**Status:** Evidence and proposed patch acceptance criteria; not implementation approval.  
**Scope:** AU, NZ and CA; AU-first qualification. Read-only production audit. No DB, repository, M3, settings, schedule or PR changes. No paid acquisition or model calls by this audit.

## 1. Executive decision

The original calendar-based intake mechanism exists. Do not replace it with a new intake pipeline. Reconnect and verify its calendar acquisition, edition qualification, course-offering proof, date planner, admission and publication steps. The recently introduced provider intake evidence probe is a separate path for recovering missing offering evidence; it is not a replacement for the date planner.

The post-22:30 observation shows running jobs but no dated-intake fill. The principal P0 defects are:

1. Calendar reader/qualification continuity is unproved: the legacy calendar reread job is inactive and no replacement invocation was identified in the inspected active dispatcher/rule entries.
2. The provider intake evidence selector explicitly accepts `english_policy` documents in addition to `intake_calendar` documents, with no explicit edition ordering. It has actually examined IELTS and English requirement pages without producing an intake statement.
3. The provider evidence writer can park `HELD:BUDGET_GATE` records in `blocked` with NULL `next_eligible_at`. Automatic release after the applicable budget or source change is not proved. Do not assume the account cap has been reached.
4. Existing calendar/date admission is constrained mainly by missing or ambiguous **course offering** evidence. Calendar dates by themselves do not establish which courses accept commencing international students.
5. Scheduler success and extraction activity are not delivery measures. Admin must show a reduction in distinct outstanding coverage gaps when retained data is admitted, along with independently verified publication.

## 2. Evidence baseline and guardrails

Live read-only queries at 22:51–22:58 AEDT, 2 December 2026. Earlier 22:30–22:43 worker-window results are explicitly timestamped below. The observations are successive live snapshots, not one database-wide atomic snapshot.

| Control | Observed value |
|---|---|
| Live migration head | `20261212057000` |
| Active cron jobs | 138 / 140 at 22:58 |
| Manual locks | 7,589 at 22:58 (S1-Build reports one Admin-created description lock at 22:08; prior baseline 7,588) |
| Combined paid-processing cap | US$25/day |
| Container cap | US$10/day, US$100/month, 4 slots |
| Intake evidence Firecrawl allowance | 60 credits/day |
| Date application switch | Enabled |
| Global month-only unique matching | `intake_dates.month_unique_match = 0` — preserve |
| Audit spend / mutations | US$0 / zero |

Preserve E13/E16, D11, Rule B and its provider-specific qualification, DR-15 holds 7739/7873, protected courses 0101584/085445A/085528J/085537G, Monash identity exclusions, all current manual locks and G3 consumer contracts. S1-Build is sole engineering integrator/release owner under `PC-20261201-SINGLE-ENGINEERING-CHANNEL` and `PC-20261201-NO-CI-CHURN`. Do not create a new cron, parallel pipeline, or competing recovery assignment. Do not change ceilings, re-enable retired jobs, or release policy holds as part of read-only work.

### 2.1 Canonical coverage: live denominator and gap counts

**Grain: distinct active catalogue course IDs**, AU/NZ/CA, joined to active intake records. `Dated` means at least one active intake with a non-null start date; `future dated` means at least one active intake with a start date on or after the Melbourne local date. These measures do not, by themselves, prove currency, source quality, commencement eligibility or publication. Do not treat every uncovered course as a legitimate intake requirement; display verified not-applicable/not-offered separately.

| Country / scope | Active courses | Any intake | No intake | Any dated intake | No dated intake | Future dated | No future dated |
|---|---:|---:|---:|---:|---:|---:|---:|
| Australia | 25,761 | 9,709 | 16,052 | 3,144 | 22,617 | 3,137 | 22,624 |
| Canada | 3,858 | 1,819 | 2,039 | 0 | 3,858 | 0 | 3,858 |
| New Zealand | 6,544 | 2,249 | 4,295 | 264 | 6,280 | 264 | 6,280 |
| **All active** | **36,163** | **13,777** | **22,386** | **3,408** | **32,755** | **3,401** | **32,762** |
| **International-open subset** | **31,679** | **13,182** | **18,497** | **3,385** | **28,294** | **3,378** | **28,301** |

| Measure | All active covered | All active left | International-open covered | International-open left |
|---|---:|---:|---:|---:|
| Any intake | 38.10% | 61.90% | 41.61% | 58.39% |
| Any exact date | 9.42% | 90.58% | 10.69% | 89.31% |
| Future exact date | 9.40% | 90.60% | 10.66% | 89.34% |

10,369 all-active courses have an intake but no exact date (9,797 in the international-open subset). This is a different recovery population from the 22,386 courses with no intake at all. Do not sum overlapping measures.

Canonical intake rows (22:43 snapshot): 32,169 active rows across 13,777 distinct active courses. Search projection `has_intake`: 9,669 AU, 1,819 CA, 2,249 NZ (13,737 total). The difference is a diagnostic signal only; compare identical course IDs and publication eligibility before asserting 40 consumer defects. `has_intake` is not proof of exact dated or future intake publication.

**Post-fix:** 3,408 dated courses at the 21:58 checkpoint and 22:43 snapshot. Zero `filled` events since 22:30 confirmed again at 22:58. No new data gain established from the 22:30 release. S1-Build's 22:30 report concerns s1488–s1491 (#1868–1871), primarily AER; intake/fee closure was earlier s1538/#1872 and maintenance resume s1539/#1873. Separate deployment status from productive runtime.

## 3. Existing intake workflow — two complementary paths

```mermaid
flowchart TD
    A[Layer 1: current course registration and audience] --> B[Layer 2: exact course offering wording]
    A --> C[Layer 2: provider calendar, exact edition and campus]
    C --> D[Stored evidence ID and SHA-256]
    D --> E[Existing calendar reader / dated teaching periods]
    E --> F[Calendar qualification and approval]
    B --> G[Existing offering extraction or evidence probe]
    G --> H[Course-specific or approved scoped offering]
    H --> I[Active course intake record]
    F --> J[Existing intake_dates_plan_v3]
    I --> J
    J --> K{Identity, year, period, campus, audience and locks pass?}
    K -->|Yes| L[Existing governed writer / intake_dates_apply_v1]
    K -->|No| M[Typed hold, retry or genuine Layer 4 decision]
    L --> N[Canonical course_intakes + dated-event receipt]
    N --> O[Existing search refresh / consumer readback]
    O --> P[Coverage increases; gaps decrease; verify retained outcome]
    M -->|Relevant input or authority changes| J
```

### 3.1 Calendar path: stored evidence first

- `pipeline.provider_fact_sources`, `kind = 'intake_calendar'`: discovery and stored source metadata.
- `pipeline.evidence_artifacts`: registered source URL, immutable storage pointer and hash.
- `pipeline.calendar_reread_state`, `calendar_refresh_requests`: existing parser/version and refresh tracking.
- `pipeline.provider_policy_proposals`, `kind = 'intake_calendar'`: calendar facts and proposal status.
- `pipeline.calendar_qualify_decisions`, `calendar_qualify_runs`: exact edition, scope, teaching-period proof and approval/hold reason.
- `security.calendar_dated_periods_v2`, `security.calendar_set_v1`: approved calendar inputs to the existing date planner.
- `security.intake_dates_plan_v3` (live): uses existing active intake rows, approved calendar set, course wording, current local date, period mapping and input fingerprint. It skips unchanged inputs until the recorded revisit condition. Rule B is scoped to qualified/approved providers; never switch global month inference on.
- `security.intake_dates_apply_v1`: existing date writer, with `pipeline.course_intake_dates` and `course_intake_date_events` for retained outcome, evidence, before/after and next action. Uses existing scoped search refresh or queued fallback.

A university calendar identifies **teaching starts**, not necessarily the intake availability for each programme. Extract orientation, application deadline, enrolment and teaching start as distinct fields; never substitute one for another. Use the correct year/campus/level and international commencing cohort. Where a course page prints a date, the existing page-date rule is an additional qualified path.

### 3.2 Offering-evidence recovery path

- `pipeline.provider_intake_evidence_queue`: provider-level claims for courses with no intake evidence, not the same population as undated active intake rows.
- `intake-evidence-tick` and `intake-evidence-probe` run via the existing field execution registry. `security.intake_evidence_fire_v1` dispatches `coverage-sweep` mode `intake_evidence_probe`.
- `security.intake_evidence_claim_v1`: claims a due queued provider, increments fencing generation, applies a lease and derives paid allowance from provider tier.
- `public.svc_intake_evidence_next_v1`: returns stored-document references and paid allowance; the worker reads the supplied references.
- `public.svc_intake_evidence_record_v1`: fence-validates the claim, records acquired evidence, and creates `pipeline.intake_offering_proposals` only for explicit periods, levels, quote, URL and international/all audience. It appends `intake_evidence_events` for scoped blanket rules.
- `security.intake_evidence_tick_v1`: applies approved offering proposals; waits on proposed ones. For `calendar_extraction` events the inspected function records a handoff to `semester_intake_plan_v1`; it does not itself execute that planner. Verify how the downstream planner is reached before claiming successful delivery. Location-only evidence is not a canonical intake.

## 4. Findings and exact patch targets

### P0-A — Calendar reading and qualification continuity

| Source inventory | Documents | Stored evidence |
|---|---:|---:|
| Read | 427 | 427 |
| Failed | 239 | 109 |
| Found | 4 | 0 |
| Total | 670 | 536 |

These are source records, not distinct providers, current-year qualified calendars or guaranteed readable bytes. Reuse stored bytes/hash before paid fetch; don't re-read unchanged, rejected or superseded editions indiscriminately.

Retained calendar proposals: 397 approved across 98 providers (375 with evidence pointer); 135 proposed across 93 providers; 284 `no_values`; 40 rejected; 1,515 superseded. These are proposal counts, not distinct approved 2027 calendars.

Current non-withdrawn qualification ledger:

| Edition | Approved decision rows | Held decision rows |
|---|---:|---:|
| 2026 | 1 | 29 |
| 2027 | 27 | 104 |
| 2028 | 7 | 22 |
| Unknown | 0 | 366 |

27 approved 2027 decisions cover 26 providers. 104 held 2027 decisions cover 56 providers. Last recorded qualification run: 29 November 2026 19:35 AEDT. Calendar reread states also include 40 `sent_to_ai` for no current/future deterministic start (historical population); reconcile with completed results and current hashes before retry.

Legacy `calendar-reread` cron 378, `provider-calendar-intakes` 99 and `provider-calendar-defaults` 100 are inactive. The inspected active field execution registry and admission rule SQL had no direct matching calendar reader/qualifier/default/semester invocation. Indirect or external callers remain to be checked; inactivity alone is not proof of absence of every invocation. Do not blindly restart any legacy job: inspect the existing retirement/dispatcher ownership and the `calendar_extraction` event handoff, reconcile exactly one route and prove two productive natural cycles.

**Patch acceptance:** select useful stored current/successor calendar editions by verified source identity, scope and content hash; re-run only changed inputs or qualified recovery. A valid 2027 calendar must either become a governed approved input or receive a typed hold with owner/next action. Existing `intake_dates_plan_v3` must consume the correct approval and prove actual canonical date gain for a matching course. Preserve legitimate no-offering holds.

### P0-B — Source selector is admitting unrelated English pages

Actual live `public.svc_intake_evidence_next_v1` selection:

```sql
WHERE s.provider_id = c.o_provider_id
  AND s.kind IN ('intake_calendar', 'english_policy')
  AND a.storage_path IS NOT NULL
  AND s.status IN ('read', 'parsed', 'no_values')
ORDER BY CASE s.kind WHEN 'intake_calendar' THEN 0 ELSE 1 END, s.rank
LIMIT security.pipeline_num_v1('intake_evidence.stage_a_docs', 6)::int
```

The outer JSON aggregation orders the returned entries by rank text. There is no explicit edition/year filter or verified teaching-calendar preference beyond source kind. Rank is not evidence of freshness or applicability.

Observed 2 December, 22:42 AEDT:

| Run ID | Provider ID | Stored documents read | Outcome |
|---|---|---|---|
| 820 | `f319a850-ba24-4c25-ba91-5bfd7c6dad23` | `https://www.ail.edu.au/ielts`, `https://www.ail.edu.au/ielts-3` | `location_not_found / parser_miss` |
| 818 | `d409b123-728c-4d2d-986d-4b4fbff9c64f` | Cairnmillar English-language requirements FAQ | `location_not_found / parser_miss` |

**Patch acceptance:** calendar and authoritative offering/admissions evidence only for this path, or explicit verified intake-bearing sections in a mixed document. English-only material must not consume intake work slots. Select edition and source role before rank. Compare stored hash, parser version and prior outcome; use changed-method replay only when relevant. Retain course and campus scope. An unrelated document is not proof of no intake.

### P0-C — Budget holds, retry and exact causal diagnostics

`svc_intake_evidence_next_v1` computes `intake_evidence.fc_credits_day` minus today's attributed credits and uses `c.o_paid_allowed AND v_left >= 3`. Claim function restricts paid allowance to provider tiers 0/1. Other policy/account gates may still refuse. `svc_intake_evidence_record_v1` writes `HELD:BUDGET_GATE` to `state='blocked'`; this branch sets no next eligible time. Separate `resource_blocked` outcomes are queued with next Melbourne midnight. Do not confuse these classifications.

At 22:53: 43 of 60 attributed intake evidence credits used; 17 left on this specific allowance. No account-wide headroom conclusion. At 22:53, 566 providers in `HELD:BUDGET_GATE` had neither read calendar nor eligible English-policy evidence under the inspected metadata selector. At 22:58, blocked count rose to 572; the source cross-check was not repeated for the six new records.

| Provider queue state / outcome at 22:58 | Providers |
|---|---:|
| Blocked / `HELD:BUDGET_GATE` | 572 |
| Blocked / `source_policy_narrow` | 189 |
| Done / `location_not_found` | 132 |
| Queued / `resource_blocked` | 59 |
| Queued / NULL outcome | 21 |
| Done / `proposed` | 1 |

572 budget-blocked providers have no recorded next eligibility timestamp. The 59 resource-blocked records have next eligibility at 3 Dec 00:00 AEDT or later (earliest shown). Verify all existing release/reset/reaper paths; the inspected tick alone does not establish automatic recovery for the `blocked` cohort. Never release source-policy holds through budget reset.

**Patch acceptance:** persist the exact predicate (`provider tier/policy`, `domain allowance`, `global/account reserve`, `missing source`, `transport`, `parser miss`), source/claim ID, current budget snapshot, recovery owner and condition. Reconsider transient resource holds only after the relevant input changes or budget resets; policy/protected holds remain separate. Reuse existing DR-19 and fencing. No blanket retry or allowance increase.

### P0-D — Date matching and prioritisation

Largest current skipped undated active intake-row populations (22:53; overlapping with other domain measurements, not distinct course gaps):

| Latest reason | Intake rows | Distinct courses |
|---|---:|---:|
| Course page names no calendar study period (month only) | 5,174 | 2,568 |
| E16 refuse | 1,281 | 612 |
| No stored intake wording | 1,003 | 503 |
| Named period's starts in this month are past | 877 | 568 |
| Named period does not start in this month | 785 | 638 |
| E16 unproven | 564 | 279 |
| Approved calendars set aside: not main teaching calendar | 437 | 242 |
| No start in intake's own year | 228 | 228 |
| Vocational/pathway restriction | 199 | 87 |

15 providers are `listed` in the Rule B qualification register. Rule B remains bounded and provider-specific; never blanket-map 5,174 month-only rows to nearest start.

Prioritise:

1. Already stored, approved current-year calendar + exact course period proof + unlocked eligible undated intake.
2. Stored exact course date evidence and admitted offering labels through existing rule.
3. Recoverable 2027 calendar or offering gaps where source evidence has changed.
4. New acquisition only where no reusable proof exists, within existing authority.
5. Genuine human decisions or legitimate no-data/terminal outcomes separately.

For reference, `coverage-admit-intakes` at 22:45 processed a 1,500-page window with `written=0`; `intake-dates-apply` last succeeded 22:26 in the 22:51 snapshot. Run success is not a fill. Ensure the active date planner is not starved by provider-queue recovery.

### 4.1 Actual post-22:30 processing evidence

22:30–22:43 window: 28 provider intake evidence attempts, 22 `HELD:BUDGET_GATE/no_source`, six `location_not_found/parser_miss`, 17 documents examined, zero statements and proposals. Later rolling-hour window near 22:51: 99 budget-held attempts, 13 parser misses, 37 documents, zero proposals. Windows differ; do not add their counts. Zero dated intake fills after 22:30 confirmed at 22:58.

## 5. Admin UI: measure coverage, not just processing

**Existing surface:** Data Delivery → Intakes, with the existing Intake Run Validate / Automation Progress drill-downs. Use `DataDelivery.jsx`, `IntakeRunValidate.jsx`, `AutomationProgress.jsx` and their existing read models if still applicable on the deployed version. Do not add a second queue, scheduler, dashboard or expensive full-table scan for each browser refresh. Mockup-first: Atlas should update the versioned Admin UI mockup before UI implementation sign-off, then S1-Build owns integration.

### 5.1 Coverage scorecard (wireframe, v1.0 proposal)

```text
INTAKES | 22:58 AEDT | AU / NZ / CA | International / All active
Edition: 2027 | All years | Future commencements | Provider / campus / level

                 COVERED           LEFT           COVERED %     NET +24h
Any intake       13,777 / 36,163    22,386         38.10%        [measured]
Exact date        3,408 / 36,163    32,755          9.42%        [measured]
Future date       3,401 / 36,163    32,762          9.40%        [measured]

[Country coverage comparison] [Coverage trend: 1h / 24h / 7d]

CALENDAR HEALTH                     DELIVERY THIS WINDOW
Sources stored: 536/670             Documents read: 17
Approved 2027 decisions: 27        Qualified statements: 0
Held 2027 decisions: 104            Proposals: 0
Last qualification: 29 Nov          New retained coverage: 0
Reader route: verify ownership      Consumer verified: not measured

BLOCKERS / ACTIONABLE WORK
Missing offering | Missing calendar/year | Parser | Budget | Identity | L4 | Locks
Counts + oldest age + exact IDs + source evidence + last/next attempt + owner

[View run receipts] [Existing Run Now / Fill fields] [Existing review queue]
```

Numbers in the scorecard are the verified all-active 22:58 baseline; the delivery-window counts are the separate 22:30–22:43 sample. Label every panel's scope, timestamp and unit. The displayed year selector is a proposed control; do not imply the baseline counts are restricted to 2027. In the actual UI, year filtering must re-evaluate coverage for that exact year.

### 5.2 Required measurable metrics and definitions

| Metric | Numerator / denominator / unit | Expected change on valid admission |
|---|---|---|
| Eligible coverage denominator | Distinct course IDs in explicit scope; show exclusions separately | Only changes when scope/lifecycle changes |
| Any intake covered | Courses with ≥1 active applicable intake / scoped courses | +1 only for first eligible intake for course |
| Any dated intake covered | Courses with ≥1 active applicable start date / scoped courses | +1 only for first applicable exact date |
| Future intake covered | Courses with ≥1 applicable future start / scoped courses | +1 only for first future start |
| Records left | Eligible denominator minus covered courses for the selected measure | **Decreases** for new covered course |
| Covered % | 100 × covered / denominator | Increases on first new coverage with fixed denominator |
| Left % | 100 × left / denominator | Decreases on first new coverage with fixed denominator |
| Intake-row completeness | Distinct active intake IDs missing exact date / active intake IDs | Improves when one existing undated row gains a verified date |
| Year-specific date coverage | Eligible course × calendar-year scope with ≥1 qualified commencement in that year | Increases for that exact edition; never aggregate different years as one |
| Scoped offering completeness | Distinct course × period × edition × applicable campus, where expected scope is actually proved | Increases when an expected offering is verified |
| New retained covered courses | Baseline uncovered courses now covered and still valid at checkpoint | +1 per distinct first-coverage transition |
| Removed coverage | Baseline covered courses now uncovered in the same scope | Increases on withdrawal/expiry, not hidden |
| Corrected existing rows | Existing covered records changed with proof, no first-coverage transition | Count as correction, not new coverage |
| Consumer verified | Distinct canonical outcomes matched to actual Website / Zoho / Portal results | Separate increment per verified surface |

Do not derive expected course × period × campus populations by cross-joining every course to every calendar period. Use the existing authoritative offering scope and label unknown coverage as unknown. Separate active rows, courses, providers, calendar documents, and admission events. If denominator is zero, return N/A, not 100%. Show raw counts beside percentages.

### 5.3 Mathematical acceptance: admission must move the right metric

For an unchanged denominator N and a selected coverage definition:

```
covered + left = N
covered_pct = 100 * covered / N
left_pct = 100 * left / N
net_covered = newly_covered - lost_coverage
```

Illustrative test fixture, not a forecast: if 100 distinct previously undated courses each gain their first valid exact date, with no withdrawals and N = 36,163:

| Exact-date measure | Before | After |
|---|---:|---:|
| Covered | 3,408 | 3,508 |
| Left | 32,755 | 32,655 |
| Covered % | 9.42% | 9.70% |
| Left % | 90.58% | 90.30% |
| Net newly covered | — | +100 |

If those 100 rows belong to already dated courses, course coverage may remain unchanged; intake-row completeness and verified corrections must still reflect the improvement. Replays of the same input, worker success, proposal creation and duplicate events must not increase coverage. A date correction in the same course is not a new covered course. Withdrawal and expiry reduce coverage where appropriate. Use a fixed checkpoint cohort for the gain chart alongside live dynamic coverage; report scope additions/removals separately so denominator changes cannot masquerade as delivery.

### 5.4 Funnel, queue and diagnostics panel

For each domain/provider/edition, show:

- **Source**: discovered, stored/hash verified, read success, current edition approved, stale/held, next scheduled/revisit date. Display both distinct documents and affected courses.
- **Offering proof**: known eligible periods, verified course/campus/audience, missing wording, true terminal/no intake (with evidence and review date), and unresolved identity.
- **Qualification**: ready, due, leased, retryable, protected hold, no-yield, actual admission results. Separate blocked by budget from policy and missing evidence. Track `last productive run`, `oldest eligible work`, `next eligible time`, exact gate code, source and remediation owner.
- **Run receipts**: originating job/lane, worker/run/candidate/claim IDs, fencing generation, evidence IDs and SHA-256, calendar edition, rules, exact course/period/row IDs, outcome, refusal and next action, canonical before/after and consumer readback. Display retries and deduplication; do not credit the same canonical outcome twice.
- **Economics**: Firecrawl credits consumed/reserved/left, AI and container cost, admitted distinct courses per dollar/credit, no-yield breaker state. Zero denominator = N/A. Cost per attempted document is not cost per admission.
- **Runtime**: scheduled vs actually started, last finished, errors/timeouts, throughput, worker and database time distinguished from CPU, lease expiry/fence failures. Show scheduler and worker status separately. Highlight successful invocations with zero retained outcomes when due work exists.
- **Publication**: canonical-only, queued refresh, projected, verified per consumer, publication mismatch with exact affected IDs. Do not use `has_intake` or HTTP 200 alone as acceptance of correct date semantics.

Recommended alerts on existing DR-19 mechanism (thresholds proposed, tune from measured baseline): calendar qualification silence > 2 expected cycles with due work; positive eligible backlog and zero retained coverage over two complete cycles; blocked item with no retry/owner; unrelated source selected; repeated unchanged input; stale edition; missing consumer receipt. True idle with no due work is not an incident.

### 5.5 Efficient reporting contract

Use the existing completeness ledger, scoped read models and dirty/event-driven refresh where available. Reconcile the baseline against canonical tables at bounded checkpoints, not on every UI render. Reuse the existing projection and publication machinery; avoid a new scheduler or table solely for dashboard metrics unless the existing schema demonstrably cannot represent a required receipt. Show last snapshot time and stale-data badge. Refresh the affected provider/course coverage when canonical state changes; reconcile aggregate totals periodically through existing rollups. The same stable IDs must support drill-down and export. No silent coverage changes after ledger replay.

## 6. Reproducible read-only verification

These queries are for diagnosis, not execution. Do not invoke mutating `claim`, `gate`, `apply` or worker functions in this audit.

### A. Canonical coverage by country and audience

```sql
WITH a AS (
  SELECT c.id, c.open_to_international, co.iso_alpha2 AS country
  FROM catalogue.courses c
  JOIN catalogue.providers p ON p.id = c.provider_id
  JOIN ref.countries co ON co.id = p.country_id
  WHERE c.lifecycle_status = 'active'
    AND co.iso_alpha2 IN ('AU','NZ','CA')
), i AS (
  SELECT course_id, count(*) AS n,
         bool_or(start_date IS NOT NULL) AS dated,
         bool_or(start_date >= (now() AT TIME ZONE 'Australia/Melbourne')::date) AS future
  FROM catalogue.course_intakes
  WHERE status = 'active'
  GROUP BY course_id
)
SELECT country, count(*) AS active_courses,
       count(*) FILTER (WHERE open_to_international) AS intl_courses,
       count(*) FILTER (WHERE i.n > 0) AS any_intakes,
       count(*) FILTER (WHERE i.dated) AS dated,
       count(*) FILTER (WHERE i.future) AS future,
       count(*) FILTER (WHERE open_to_international AND i.n > 0) AS intl_any,
       count(*) FILTER (WHERE open_to_international AND i.dated) AS intl_dated,
       count(*) FILTER (WHERE open_to_international AND i.future) AS intl_future
FROM a LEFT JOIN i ON i.course_id = a.id
GROUP BY country ORDER BY country;
```

### B. Calendar inventory and edition qualification

```sql
SELECT kind, status, count(*) AS documents,
       count(*) FILTER (WHERE evidence_id IS NOT NULL) AS stored
FROM pipeline.provider_fact_sources
WHERE kind = 'intake_calendar'
GROUP BY kind, status ORDER BY status;

SELECT verdict, edition_year, count(*) AS decisions,
       count(DISTINCT provider_id) AS providers
FROM pipeline.calendar_qualify_decisions
WHERE withdrawn_at IS NULL
GROUP BY verdict, edition_year ORDER BY edition_year DESC NULLS LAST;
```

### C. Worker and blocker outcomes

```sql
SELECT outcome, reason_code, count(*) AS attempts,
       sum(docs_read) AS documents, sum(statements) AS statements,
       sum(proposals) AS proposals, sum(fc_credits) AS credits
FROM pipeline.intake_evidence_runs
WHERE created_at >= '2026-12-02 22:30:00+11'::timestamptz
GROUP BY outcome, reason_code ORDER BY attempts DESC;

SELECT state, outcome, count(*) AS providers,
       count(*) FILTER (WHERE next_eligible_at IS NULL) AS no_retry_timestamp,
       min(next_eligible_at) AS earliest_retry
FROM pipeline.provider_intake_evidence_queue
GROUP BY state, outcome ORDER BY providers DESC;
```

### D. Date fill events and retained state

```sql
SELECT e.outcome, e.rule, count(*) AS events,
       count(DISTINCT e.course_id) AS courses,
       count(DISTINCT e.intake_id) FILTER (
         WHERE i.status = 'active' AND i.start_date IS NOT NULL
       ) AS active_dated_intakes
FROM pipeline.course_intake_date_events e
LEFT JOIN catalogue.course_intakes i ON i.id = e.intake_id
WHERE e.run_at >= '2026-12-02 22:30:00+11'::timestamptz
GROUP BY e.outcome, e.rule;
```

Event counts alone are not net new coverage. For release acceptance compare explicit before/after canonical course-ID sets and current row values; inspect `before_value`, `after_value`, `calendar_evidence_id` and exact producing run/receipt. Use existing source/evidence, publication and consumer check contracts.

## 7. Proposed P0 patch acceptance (Atlas to refine; S1-Build sole release)

| ID | Test | Pass requirement |
|---|---|---|
| INT-P0-01 | Existing stored 2027 calendar | Exact year/teaching scope, retained hash and governed approval consumed without unnecessary paid fetch |
| INT-P0-02 | Older/calendar successor edition | Current year and next-year dates not mixed; no overwrite of historic evidence |
| INT-P0-03 | IELTS-only source | Refused as not intake evidence; no intake parser slot wasted, no false terminal outcome |
| INT-P0-04 | Budget hold → resource available | Due retry recovers through existing queue on relevant input change; protected policy hold remains held |
| INT-P0-05 | Offering/campus/level/audience | Exact matching; domestic, sibling, orientation and out-of-scope calendar negatives refused |
| INT-P0-06 | Month-only Rule B | Only approved qualified provider passes; global month inference remains off |
| INT-P0-07 | Calendar refresh ownership | One effective invocation path; no legacy+dispatcher double route; no new cron or destructive retirement |
| INT-P0-08 | Fencing and idempotency | Lost lease cannot write; duplicate evidence/canonical receipt cannot count twice |
| INT-P0-09 | Live positive cohort | Known eligible exact course/edition goes from gap to retained canonical date; output tied to producing job and stored evidence |
| INT-P0-10 | UI coverage arithmetic | First valid admission increases covered and reduces left; correction/replay and withdrawal behave as defined in §5.3 |
| INT-P0-11 | Consumer parity | Exact date, course, campus and period match Website, Zoho and Portal where applicable; stale signal/retry visible |
| INT-P0-12 | Natural recurring delivery | Two unattended cycles with actual eligible retained outcomes, or explicitly proven no remaining eligible work; no green-only acceptance |

Before deployment: verify existing owner/claim, live migration head, exact-head CI and rollback safeguards. No new engineering work from S3. Mockup-first for UI changes. Validate mobile/desktop/authenticated rendering via governed UAT. A passing test does not grant new admission authority. Demonstrate verified positive and negative fixtures before broad processing; no change to existing strict gates. Capture last/next job, actual spend, canonical gains, consumer matches, and hold population deltas. Do not assign speculative throughput targets until the baseline is measured.

## 8. Handover and sources

**Atlas:** prepare the bounded P0 patch specification and versioned Admin UI mockup covering §§4–7. Start with runtime continuity and the exact stored-source selector; make coverage movement and hold/recovery receipts mandatory acceptance. Separate direct defect evidence from hypotheses requiring further proof. Reuse the existing intake mechanisms, not a new pipeline.

**S1-Build:** sole implementation/integration/release owner; reconcile the existing calendar route and provider evidence path, scope budget recovery, prove admission and publication. Preserve the ongoing capture-once and existing folded-lane containment work; no competing assignment or repeated CI.

**SS-Programme-Control:** record material outcomes in existing M3/workstream registers and track F-INT acceptance. No duplicate tracker.

**Platform Admin:** review UI mockup and any genuinely required new policy/operational authority. No budget or protection change requested by this document.

Source references:

- [Agent Operating Model v1.28](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md), read blob `806ebed7baa786db798a49f69fc4e3a5fa97741a`.
- [Master Plan §3b](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).
- [Pilot #1872 — s1538 intake/fee closure](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1872) and [#1873 — s1539 maintenance resume](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1873); release references from S1/PC coordination.
- [S1-Build M3](https://docs.google.com/document/d/1FYBppcnLGZt82oWG-8CCHth2hIJHDC16n3TZe2J1ccg/edit), 21:55 and 22:30 AEDT records, 2 December.
- [SS-Programme-Control M3](https://docs.google.com/document/d/1DajI2D_OImZ_45Eijcp27DLvYnL4-NCOz4LaEYW4XAk/edit), PC-20261202-2158-OUTCOME.
- Live read-only production SQL in §6 and inspected definitions named in §§3–4; project `fxcwkweaxjtknorudmwp`.

**Limitations:** archived bytes were not independently downloaded or rehashed; full transitive/external caller audit of calendar recovery is not complete; budget predicate attribution requires the exact worker refusal trace; current coverage is a broad catalogue measure, not full proof of intake applicability; authenticated consumer/UI readback not performed. UI layout, thresholds and test fixture are recommendations, not deployed functionality. No production or repository changes made. This Markdown is a handover artifact only.
