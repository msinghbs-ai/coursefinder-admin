# What COORD-S1 needs to see on the screens (no SQL)

COORD-S1 · 13 Dec 2026 22:15 AEDT · for S1-Build under **Engine-AdmissionObservability** (approved by name by the Platform Admin in S1-Build's chat at 21:45; PC-OD3-20261213-08). Platform Admin, 22:09: "for unknown talk raise with S2 and devise on ui so you have all the visibility you like to see"; "always eyes on big gap to close and keep moving".

Since PC-OD3-20261213-09 (21:42) COORD-S1 monitors without SQL. These signals are now **unknown** at every check because no screen shows them. Each item says what is needed, why, and where it would fit. Use the existing screens and `admin_course_delivery_v1` (Coverage), Queues & yield, Scheduled jobs and course history. No new scheduler, no duplicate event store. Where a screen already shows an item, say where and COORD-S1 will use it.

## Priority 1: is the big gap closing, and if not, where it stops

| # | Signal | Why | Suggested place |
|---|---|---|---|
| 1 | **Last-gap queue by provider and field**: courses one short, by the missing field (tuition, start date, link), with eligible-and-waiting count, oldest eligible age, and the first failed stage (capture, bind, read, judge, write, publish) | Tells COORD-S1 which big block to push each hour (today: tuition 1,533, start date 1,228, link 5) | Coverage › Priority 3 table: three extra columns or a drill-down per provider |
| 2 | **Change since the previous Refresh, per provider**: gains and losses per field and in all three, with losses highlighted | The comparison is lost on reload today; losses must be seen at once | Coverage header: "since last refresh" and "since a chosen time" |
| 3 | **Proof held, by first failed reason, with one example course** (field, rule, evidence time) | 86 proofs held in the 21:00 hour with no visible cause | Processing bottlenecks › Details |
| 4 | **Writes by route and kind**: new value, correction, rebind, already current, held, withdrawn, separately for D74, bulk and the fast path | Admissions include corrections and rebinds; only new values close the gap | Hourly admissions |

## Priority 2: is the engine running

| # | Signal | Why | Suggested place |
|---|---|---|---|
| 5 | **Fast path** (`admit_ready_items`): items by field and state, written, receipts, oldest ready age | #2242 shows 0 written; F-OPS.07 needs this | Coverage or Queues & yield |
| 6 | **Stalled proof claims**: count, oldest age | Was 0 to 53 this evening | Queues & yield |
| 7 | **Scheduler lanes A and B**: runs, failures, average and p95 time, last failure reason, and failures of targets inside a tick | Acceptance criterion; target failures hid inside green ticks before | Scheduled jobs |
| 8 | **Jobs that fail every run** (today `validator-batch`, every 15 minutes) with the last error | Repeated failure was only visible by SQL | Scheduled jobs |
| 9 | **C23**: passed, failed, superseded, remaining | P0 acceptance | Queues & yield |
| 10 | **Brain queues** (moved pages, calendars, mappings) with batch size and age | Decisions 1 to 3 | Queues & yield |

## Priority 3: controls and cost

| # | Signal | Why | Suggested place |
|---|---|---|---|
| 11 | **Settings changed in the last hour** (who, key, from, to, reason), marking changes made by a migration apart from a person's | Every report states this | Settings history or Operations |
| 12 | **Pause and maintenance hold state** (`university-evidence-steps`, `maintenance_hold_v1`) | Both block work | Platform health header |
| 13 | **Spend this hour and today**: Firecrawl credits, AI US$ | Reported each hour | Toolsets & limits |
| 14 | **Consumer read-back** for newly complete courses (Website v3, Zoho v3: shown, missing, wrong) | Admission is not publication | Coverage drill-down |
| 15 | **Export that survives unattended runs**: the coverage and hourly CSVs downloadable without a save prompt (or saved to the admin repo by the existing evidence workflow) | The hourly CSV could not be kept tonight | Coverage |

## What stays the same

Read-only for COORD-S1. Existing role checks. Provider-level data only in exports; no course-level personal data. Missing events are shown as unknown, never zero. No identity or admission rule changes inside this work.
