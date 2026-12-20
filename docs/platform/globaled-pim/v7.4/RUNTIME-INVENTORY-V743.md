# What runs on the database, and what v7.4.3 needs (runtime inventory)

COORD-S1, 20 Dec 2026, 20:10 AEDT. Platform Admin request (19:44): find which scheduled jobs and scripts are spiking database CPU, and record what v7.4.3 needs beyond the consumer APIs and the Admin/Portal API.

Measured live on Supabase `fxcwkweaxjtknorudmwp`, for the 24 hours to 20:00 AEDT, from `cron.job_run_details`, `pipeline.rollup_runs`, `pipeline.api_requests` and `pipeline.edge_invocations`.

## 1. Where the database time goes

| Source | Database time a day | Share |
|---|---:|---:|
| Scheduled jobs (24 cron jobs; 2 of them run the 95 rollup targets) | about 148,300 s (41 hours of work in 24 hours: about 1.7 CPU cores busy all the time) | 99% |
| Consumer APIs (Website v2/v3, Zoho v2), 275 calls | about 860 s | 0.6% |
| On-demand API, 35 calls | about 110 s | 0.1% |

**The CPU spikes come from the scheduled jobs, not from the APIs.** By design, v7.4.3 runs admission on demand ("On demand, not schedules", `MANDATE-V743.md` rule 6, and "No new schedules, competing queue, shadow writer or full rescan on each tick", `v7.4/README.md` step 8). Yet the automatic admission pipeline from v7.2 is still running every one to five minutes.

### The biggest jobs

| Job | Runs | Time a day | What it is |
|---|---|---:|---|
| `reconciler` (rollup A) | every 5 min | 21,104 s | Job recovery rules: refresh, dead-man flags, deploy verifier |
| `bulk-admit` (rollup B) | every minute | 17,640 s | Automatic admission of container candidates. It admitted 1 value in the 8 days before 20 Dec |
| `d74-verified-deadline-duration` | every 4 min | 12,157 s | Automatic deadline and duration admission |
| validator (`validator-batch`, `validator-recheck`) | every 15 min, hourly | 12,595 s | Full rescan of written values. The recheck timed out on 15 of 24 runs |
| `data-delivery` | every minute | 11,362 s | Admin screen snapshot |
| `course-page-cycle` | every 3 min | 10,618 s | Re-points links and starts UniScout captures on a schedule |
| `proof-compare-confirmed`, `d74-proof-compare` | every 4 min | 8,363 s | Automatic proof comparison |
| `d74-verified-intakes`, `d74-verified-fees-english` | every 2 and 6 min | 7,024 s | Automatic intake, fee and English admission |
| `workflow-dispatch` | every 2 min | 4,416 s | **On-demand engine.** Starts and advances on-demand runs |
| `platform-health` | every 10 min | 4,139 s | Health check (a second, consolidated check also runs) |
| `course-coverage-build` | every 2 min | 3,989 s | Admin coverage snapshot |
| `gap-controller` | every 10 min | 3,474 s | Automatic gap queue |

## 2. What v7.4.3 needs, and what it does not

I checked the on-demand path in the live database, five levels deep: `workflow-dispatch` → `workflow_advance_v1` → `mdg_cycle_*` → `reader_job_admit_*_governed_v1`, plus `admit_now_*`. **None of the automatic admission jobs below is called by that path.** Admit now and the on-demand run write through their own route.

### Keep: consumer APIs and their caches (about 6,100 s a day)
- `website-sync-check` and `zoho-sync-check` (every minute)
- `website-reference-cache`
- `consumer-reference-bundle-refresh`
- `search-course-refresh` and `search-refresh-requested`
- `portal-search-embed`
- `consumer-api-guard` (G3, daily)
- `website-exception-digest` and `website-weekly-precision`
- `destination-open-licence-publish`

### Keep: the on-demand engine (about 10,600 s a day)

| Job | Role |
|---|---|
| `workflow-dispatch` | Starts and advances runs; release 72 starts each university asynchronously |
| `reader-dispatch` | Sends reads to the container |
| `edge-response-harvest` | Collects container and crawl callbacks |
| `mdg-evaluate` | Closes run cycles |
| `reader-silent-sweep` | Reaps stuck container jobs |
| `ondemand-crawl-stale-close` | Closes stale on-demand crawls |
| `admit-now` | Admit now chunks |
| `mapping-carry-forward` | Carries rule checks to a new reader build. Needed after every build change; it did not carry UNSW or RMIT fees because those need a 2027 check, not a carry |

### Keep: platform safety (about 6,200 s a day)
- `platform-alerts`
- `platform-health` (merge with `platform-health-consolidated`, run hourly)
- `health-hourly`
- `firecrawl-credit` (spend meter)
- `ops-cost-guard` and `ops-scorecard`
- `fee-plausibility-guard`
- `settings-backup-daily` and `storage-size-daily`
- `api-usage-rollup` (s935)
- `toolset-use-daily` and `provider-field-daily`
- `reader-build-watch`
- `layer1-departures-worker`: check whether every minute is still needed

### Keep but change how it runs
- **Validator (12,595 s):** validate each on-demand write when it is made (the run's validate step), not by rescanning everything every 15 minutes.
- **`reconciler` (21,104 s):** run every 30 minutes, not every 5, and keep only the recovery rules the on-demand engine needs.
- **Admin and Portal screen snapshots (about 20,800 s):**
  - `data-delivery` (every minute) and `course-coverage-build` (every 2 minutes);
  - `course-field-readiness`, `admin-read-snapshots`, `admin-summary-snapshots-refresh`, `stats-15m`, `course-completeness-build`, `lane-funnel`, `monitor-refresh`, `course-coverage-snapshot`, `evidence-filter-options-refresh`, `layer2-onboarding-snapshot`, `firecrawl-panel-figures`, `progress-snapshot`, `scholarship-coverage-snapshot`, `enrich-coverage-snapshot`, `coursefinder-data-quality-overview-refresh`, `provider-fee-ranges-refresh`, `scholarship-round-state-refresh`, `scholarship-domestic-rule`.

  A screen reads on open, or refreshes every 30 minutes at most. An on-demand run refreshes the rows it changed.

### Switch off: automatic admission, replaced by on demand (about 70,900 s a day)
- **Admission:** `bulk-admit`, `d74-verified-deadline-duration`, `d74-verified-intakes`, `d74-verified-fees-english`, `d74-official-links`, `d74-fee-schedules`, `d74-descriptions`.
- **Proof and queues:** `proof-compare-confirmed`, `d74-proof-compare`, `d74-proof-chunks`, `proof-pending-rejudge`, `d74-c23-receipts`, `gap-controller`, `boost-fields-queue`, `admit-reprepare-stale`, `admit-judged-requeue`.
- **Scheduled reading and capture:** `course-page-cycle` (starts captures on a schedule), `d74-course-monitor`, `d74-course-monitor-recheck`, `course-field-reader`, `page-cricos-index`, `site-map-store-retry`, `aer-section-read`, `native-l3-entry-pdf`, `native-l3-course-page`.
- **Automatic configuration:** `mapping-autoswitch`, `mapping-autobuild`, `mapping-requalify-reads`, `mapping-build-daily`, `workflow-requalify-start`, `adapter-build-readiness`, `layer3-rule-proposal`, `lesson-rule-review`, `lessons-hold`.
- **Automatic starts:** `small-provider-start`, `workflow-start`, `engine-kick`, `engine-pilot-start`, `engine-pilot-adopt`, `engine-pilot-gaps`, `unifinder-runner`, `university-evidence-steps`.
- **Brain jobs and sweeps:** `brain-streams`, `brain-roadblocks`, `brain-calendar-missing`, `brain-mapping-incomplete`, `brain-page-moved`, `brain-weekly-ranking`, `page-moved-daily`, `link-refresh-daily`, `calendar-gap-daily`, `provider-priority-refresh`, `cdesc-e16-reoffer`, `layer1-next-due-roll`.
- **Registers fed by the above:** `aer-outcome-register`, `aer-validation-renew-course`, `aer-validation-renew-matrix`, `course-field-source-build`, `d74-provider-consumer-daily`.

Already off: `d74-promote`, `official-link-admit`, and the two `coursefinder-cf245-*` snapshots.

## 3. The v7.4.3 runtime, in one picture

| Layer | Runs when | Jobs |
|---|---|---|
| Consumer APIs (Website, Zoho, Portal) | On each call, plus cache refresh | Consumer list above |
| Admin and Portal screens | On open; refreshed at most every 30 min | Admin snapshots (slowed) |
| On-demand engine | When asked (Admin button, API) | Dispatch, container read, harvest, cycle close, Admit now, validator per write |
| Platform safety | Hourly or daily | Safety list above |
| Configuration (readers, mappings, calendars, fee lists) | When a chat or person changes it | No schedule |

**Expected effect:** about 70,900 s a day saved by switching off automatic admission, and about 35,000 s by slowing the snapshots, validator and reconciler. That takes database work from about 1.7 cores busy all the time to under 0.5.

## 4. Who does it
- **S1-Build (UNTETHER-01 retirement, release 83):**
  - set `enabled = false` on the rollup targets in "Switch off", and mark them `retiring` in `pipeline.component_register`;
  - change the "Keep but change how it runs" schedules;
  - record the change in the automation catalogue;
  - read back the next 24 hours of `pipeline.rollup_runs` and cron time against this baseline.
- Settings and schedules only: no drop, no code removal before the 14-day retention (housekeeping rule).
- Nothing in this list touches the frozen G3 consumer API.
