# The 78 switched-off jobs: one line each

S1-Build-2 (hourly run), 31 December 2026. Answers release 532 §2 (due Friday 12:00). Read only: nothing was switched, marked or started.

**How to read it.** The list is every job that is off in `cron.job` and still `active` in the component register: 78, the same number as release 532. "Database time" is the average length of the runs of 29 November to 2 December multiplied by the runs a day. It does not include Firecrawl or AI cost. "Function read" means I read the job's live function, a long one in its opening part; every other line rests on the job's own catalogue description and is my reading, so its owner should confirm it before anything is marked `retiring`. "No start action found" means I searched the database functions only, not the screens or edge functions.

| Answer | Jobs | Database time a day before | Proposed |
|---|---:|---:|---:|
| Needed as upkeep | 17 | 0.3 hours | 2 minutes |
| Needed on demand | 18 | 7.8 hours | only when asked |
| Replaced | 43 | 33.3 hours | none |

## 1. Needed as upkeep

| Job | How often | Database time a day | What it does and why it is needed |
|---|---|---:|---|
| `coursefinder-layer1-regulatory-scheduler` | daily | under 1 s | **Function read.** Starts a register check when its date has come. 29 of 40 open register sources are past their date, the oldest since 3 December; CRICOS itself falls due today |
| `layer1-run-driver` | every 5 minutes, or only while a register run is open | 49 s | **Function read.** Sends a register run on when its worker has been quiet for 3 minutes. Without it a stalled run stays "running" |
| `layer1-auto-ingest` | daily, after the scheduler | under 1 s | **Function read.** Loads a register whose file changed and passed its count check. Skips a file that failed before |
| `layer1-register-end-dates` | daily, after the register load | 12 s | **Function read.** Gives an end date to registrations the newest CRICOS edition no longer lists; stops by itself if the edition looks too small. It changes live registrations: S1-Acceptance reads its first run |
| `coursefinder-layer1-housekeeping` | daily | under 1 s | Tidies old register runs |
| `housekeeping-daily` | daily | 32 s | **Function read. First to come back.** 187,118 used one-time codes and the job log since 29 November (471,962 rows; the setting says 3 days) are waiting. The same job trims the group runner log: 482,619 rows since 18 November; the setting says 14 days |
| `ledger-retention` | daily | under 1 s | **Function read.** Removes ledger rows older than 90 days. The oldest row is of 23 October, so nothing is due before 21 January |
| `hygiene-check` | weekly | not measured | Keeps the component register true. Without it the register does not show what is unused before the 16 January removals |
| `provider-document-check-weekly-q4` | weekly, all year | under 1 s | Looks for a new version of the registered fee lists (52) and English tables. `Cycle-UpdateAllFields` looks at course values, and nothing asks for a **list** again when a new copy arrives (S1-Build-3, 30 Dec 23:35) |
| `ranking-edition-check` | weekly | under 1 s | Says when a new ranking edition is out. Imports nothing |
| `statistics-edition-discovery` | monthly | not measured | Looks for new QILT and PRISMS editions. No run in the log that is kept |
| `ca-dli-flag` | weekly, after the Canadian list is loaded | under 1 s | Sets "enrols international students" from the Canadian government list |
| `nz-cop` | weekly, after the NZQA files are loaded | under 1 s | Sets the same flag for New Zealand. The NZQA organisations source failed its last check, so that comes first |
| `provider-type-classify` | weekly, after a register load | 1 s | Institution type from the register. A type set by a person stays |
| `studysearch-codes` | daily | 4 s | Gives a code to a course with none printed. No active course is without one today, so nothing is waiting |
| `country-scope-gate` | weekly, when Canada starts | 1 s | Hides Canadian courses outside the levels we show. **Changes what is shown:** not before the Canada chat has read its list |
| `platform-resource-observe` | daily | 7 s | Database size and connections |

## 2. Needed on demand

| Job | What starts it, and what to know |
|---|---|
| `admin-jobs` | Task manager. An Admin action queues a task and this job moves it. **Do not switch it on as it is: 413 old "Enrich fields" tasks and 10 page searches would start at once.** Old tasks closed first, by a person's yes |
| `coursefinder-m2-3-refresh-intelligence-tick` | **Function read.** Started by a policy's own "Run now" (`scheduler_policy_run_now_v1`). Only 3 policies are on, all for registers, and the register scheduler covers those |
| `layer1-parser-reinfer` | Started by the "Re-infer Parser Spec" request |
| `retention-worker` | **Function read.** Works only on a clean-up that a person has queued; none since 18 October. It **deletes files**: about 7.8 GB of adapter screenshots were ready on 2 December |
| `evidence-storage-dedupe-daily` | **Deletes files.** Only on the Platform Admin's yes, with a list first |
| `evidence-link-index` | Has a start function (`svc_invoke_evidence_link_index`) |
| `provider-website-check` | **The request starts the check itself** (`admin_provider_website_check`); the job only picked up requests left behind |
| `ranking-link` | Started from Admin (`admin_ranking_link`) after a new edition is loaded |
| `campus-regional-class-refresh` | Once after new campuses are loaded. No start action found |
| `cricos-peo` | **Costs Firecrawl credits.** Internal contact only, never shown. No start action found |
| `transition-recheck` | New Zealand polytechnic moves. Once, asked for by the New Zealand chat. No start action found |
| `programme-create` | Courses from a programme list a person approved. Canada will need it. No start action found |
| `provider-onboarding` | A new university. Its steps use the old readers, so it must be pointed at UniScout and UniFinder first |
| `provider-identity-check` | Once before a new country opens. No start action found |
| `layer4-groups` | Sorts the 2,161 waiting Layer 4 items; decides nothing. Once before a person sits down to them. No start action found |
| `layer4-readiness` | Says which waiting items can be judged. As above, just before `layer4-groups`. No start action found |
| `layer4-campus-locality` | Settles campus postcodes by rule, through the Layer 4 decision route. Once after new campuses. No start action found |
| `ai-eval` | Before a model is changed. No start action found |

## 3. Replaced

| Job | Replaced by | Database time a day it used |
|---|---|---:|
| `admission-rule-runner` | Admit now | 138 min |
| `admission-rule-runner-b` | Admit now | 127 min |
| `admission-rule-runner-c` | Admit now | 159 min |
| `coverage-lane-dispatch` | `reader-dispatch` and Admit now | 146 min |
| `coverage-lane-dispatch-b` | `reader-dispatch` and Admit now | 145 min |
| `coverage-lane-dispatch-c` | `reader-dispatch` and Admit now | 143 min |
| `boost-extract` | the container reader and Admit now | 82 min |
| `boost-fields` | the container reader and Admit now | 63 min |
| `worker-boost-bulk-ingest` | the container reader and Admit now | 62 min |
| `layer4-boost-sl-settle` | nothing to settle once Boost is gone | 2 min |
| `elr-det-sweep` | the container reader and Admit now | 21 min |
| `struct-det-sweep` | the container reader and Admit now | 56 min |
| `central-ai` | the switched-on English and calendar settings | 2 min |
| `central-attach` | UniFinder and the page chats | 2 min |
| `coverage-ai-match-prepare` | UniScout (exact code or title) | 210 min |
| `no-page-propose` | the page chats' "not published" outcome with its proof | 7 min |
| `better-page-revert` | the page bind and rebind routes | 4 min |
| `layer4-page-needed-search` | UniScout | 14 min |
| `enrich-focus-refresh` | the coverage screen, largest gap first | under 1 s |
| `field-gap-queue` | the coverage screen and Admit now | 27 min |
| `gap-causes` | #2720, the coverage reads (READY) | 19 min |
| `coverage-reconcile` | `scholarship-coverage-snapshot` (group runner, on) and #2720, the coverage reads (READY) | 22 min |
| `scholarship-flow-guard` | `scholarship-coverage-snapshot` (group runner, on) | 9 min |
| `cdesc-queue-refresh` | Admit now for descriptions (#2717). The old queue screen counts live without it | 76 min |
| `firecrawl-runs` | edge function `ondemand-crawl` | 15 min |
| `firecrawl-targets` | edge function `ondemand-crawl` | 108 min |
| `provider-document-check-monthly` | the weekly check above, all year | under 1 s |
| `ai-model-health` | the model gateway with one pinned model | 35 s |
| `coursefinder-platform-capacity-observation` | `storage-size-daily` (group runner, on) and `platform-resource-observe` | 87 s |
| `coursefinder-layer2-housekeeping` | `ondemand-crawl-stale-close` (on) | under 1 s |
| `layer4-drain` | delegated Layer 4 decisions | 85 s |
| `layer4-interventions` | delegated Layer 4 decisions | 73 min |
| `first-run-verify` | `platform-health-consolidated` and `platform-alerts` (both on), for what v7.4.3 still runs | 17 min |
| `integration-validate` | `platform-health-consolidated` and `platform-alerts` (both on), for what v7.4.3 still runs | 11 min |
| `ops-controller` | `platform-health-consolidated` and `platform-alerts` (both on), for what v7.4.3 still runs | 13 min |
| `ops-pulse-refresh` | nothing needed: the old screen counts live without it | 31 min |
| `queue-watch` | `platform-health-consolidated` and `platform-alerts` (both on), for what v7.4.3 still runs | 58 min |
| `waste-guard` | `ops-cost-guard` (group runner, on) | 17 min |
| `ops-job-lifecycle` | `reconciler` (group runner, on) for runs that hang; the rest served the old task queue | 70 min |
| `flag-recheck` | nothing: it serves the old automatic lanes | 25 min |
| `work-continuity` | nothing: it serves the old automatic lanes | 10 min |
| `work-continuity-lanes` | nothing: it serves the old automatic lanes | 4 min |
| `zero-yield-detect` | nothing: it serves the old automatic lanes | 7 min |

## 4. Order I propose

1. **For the CRICOS refresh today (S1-Build):** `layer1-run-driver` is off. If the run's worker goes quiet, nothing sends it on. Look at the run every few minutes and send `layer1-operations-control` the action `continue` with the run id, which is what the job does.
2. **First upkeep job back, after the test cases: `housekeeping-daily`.** It only clears expired codes and old logs. Its staging clean-up is only a trial run (`retention.staging_prune_on` is 0).
3. **Then the four register jobs together,** because each needs the one before it: scheduler, run driver, auto-ingest, end dates.
4. **Then the weekly fee-list check,** before the update cycle covers more than one university.
5. **`admin-jobs` stays off** until its 413 queued tasks are closed.
