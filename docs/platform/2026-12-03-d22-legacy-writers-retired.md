# D22: legacy writers retired platform-wide (s1589)

**Decision:** Platform Admin, 3 Dec 2026 22:09 AEDT (D22, with D18 21:44). Source: SS-Pilot-Coordination log §9.
**Change:** Pilot s1589, migration `20261213052000_cf247_s1589_d22_legacy_writers_retired.sql`. One audited change; the before-state of every item is in `pipeline.admin_control_events` (actions `d22_retire` and `d18_admit_fields`).

## What the change does

For every retired item:
- its cron row stays inactive (`cron.alter_job(active => false)`); the `cron.unschedule` paste file follows the 14-day retention window;
- its `pipeline.maintenance_job_snapshot` row gets `restore_blocked` = "D22 …", and `pipeline.resume_from_maintenance()` never switches a blocked row on;
- its lane (`field_execution_registry`), rule (`admission_rules`) or rollup target is disabled with a D22 note;
- its `pipeline.component_register` row is `retiring` (replaced by the OnDemand container and mapping modules, retire after 14 days).

D18: of the 19 mapped university adapters, 18 change (Macquarie already admitted English only). The adapters (Adelaide, ACU, ANU, CDU, Curtin, Federation, Flinders, Macquarie, Monash, Murdoch, QUT, Swinburne, Newcastle, Sydney, UTS, Wollongong, VU bac82321, VU 0f5373c8, Western Sydney) no longer admit `fee`, `intakes` or `host_pages`; their other admit fields are unchanged; `admit_reason` = "D18 one writer per field, 3 Dec 2026".

## Retired (73)

| Group | Items |
|---|---|
| A. Adapter admission | adapter-overwrite (job and rule); D18 admit fields |
| B. Fees | fee-reader (job and lane), fee-period-settle, fee-wording-rules, l4-rule-fee-year-align, provider-fee-profiles-apply (jobs and rules) |
| C. Intakes and calendars | intake-dates-apply, intake-rule-b-qualify, coverage-admit-intakes (jobs and rules), provider-calendar-intakes, provider-calendar-defaults, calendar-reread (job and lane), intake-evidence-probe and intake-evidence-tick (lanes) |
| D. Links and identity | coverage-admit and host-pages-apply (jobs and rules), coverage-bind, coverage-reidentify and coverage-reextract (jobs and lanes), coverage-read, coverage-read-2, course-relink, course-link-search, course-link-search-worker (job and lane), link-refresh, layer4-link-accept, course-url-fill |
| E. Generic admission and enrichment | layer4-auto-admit, provider-basis-rule-admit, provider-rule-admit (jobs and rules), enrich-plan-run, enrich-plan-auto, field-absence-recovery, source-proof-feed, university-reread-requests |
| F. AER | aer-machine-admission, aer-partial-admit (rule; writes catalogue AER), aer-det-sweep, aer-reconcile, aer-replay, aer-scheduled-read, aer-v2-identity-settle (job and rule), aer-v2-shadow, entry-matrix-read, aer-source-discover, aer-source-stored-find |
| G. Scholarships | 23 scholarship jobs: ai-backfill, ai-extract, audience, auto-publish, course-attribute, course-attribute-full, coverage-classify, coverage-recover, discover, discover-refill, discovery-settle (job and rule), eligibility, fee-alignment, listing (job and lane), listing-accept, nationality, publication-review, read, recheck, recheck-queue, reread-cadence, scope-auto, transient-recover |
| H. Descriptions | course-description-machine, course-description-stale-retire, provider-description-read, provider-description-self-heal |
| I. Lane dispatch | The D22 lanes (fee-reader, calendar-reread, intake-evidence-probe, intake-evidence-tick, coverage-reextract, coverage-reidentify, course-link-search-worker, scholarship-listing) are disabled in the dispatcher |

## Kept, with the reason

| Item | Why kept |
|---|---|
| coverage-lane-dispatch a/b/c | Dispatchers only; every D22 lane in them is disabled. They also run lanes outside D22. |
| admission-rule-runner a/b/c | Dispatchers only; every D22 rule in them is disabled. They also run English policy, exit awards, unofficial-source and process-results rules. |
| fee-plausibility-guard | Raises enrichment flags only; writes no fee |
| provider-identity-check | Writes a findings report only |
| scholarship-flow-guard | Writes integration issues and flow checks only |
| scholarship-savings | Derived consumer calculations from current fees and scholarships (like provider_fee_ranges) |
| cdesc-queue-refresh | Writes a queue snapshot only |
| All rollup targets | Read, report or write pipeline working tables; provider-fee-ranges-refresh is derived from current fees |

## For the Platform Admin (not retired; they write pipeline tables that feed pilot fields)

Lanes `coverage-ai-match`, `coverage-discover`, `coverage-discover-2`, `coverage-find-site`, `central-find`, `course-list-read`, `companion-read`, `audience-stamp`, `page-text`, `programme-discover`, `programme-read`, `source-find`, `aer-identity-revalidation`, `aer-replacement-routing`. They discover or read pages and write pipeline candidates, not catalogue values. They run only when the pause lifts. Retire any of them on request.

## D35 follow-up (4 Dec 2026)

- **Victoria University:** separate CRICOS registrations. bac82321 is 00124K (Melbourne campuses, 280 courses); 0f5373c8 is 02475D (VU Sydney and VU Brisbane, 35 courses). 0f5373c8's display name is now "Victoria University (Sydney and Brisbane)" (Pilot s1599); register names unchanged; nothing deleted or merged.
- **90-day output** of the kept rule runner's live rules and the 14 lanes is in the S1-Build outbox (`claude/mailbox/s1-build.md`, SS-Pilot project). Run history starts 18 Nov 2026 (the dispatcher cutover). None retired until Coordination verifies.
