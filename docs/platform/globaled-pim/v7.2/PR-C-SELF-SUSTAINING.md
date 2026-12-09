# PR-C: self-sustaining controls

**Last updated:** 9 Dec 2026 20:15 AEDT · S2-Build (C3 and C4 approved by COORD-20261209-025; C7 to C9 added by COORD-20261209-026)
**Orders:** COORD-20261209-020 and -023 · **Approval:** PR-C approved by name by the Platform Admin, 9 Dec 2026 17:45 AEDT
**Pilot branch:** `s2-build-pr-c-self-sustaining` · **Migrations:** `20261214030000` to `039900` · **Merge order on main:** PR-A, then PR-B, then PR-C

| Item | State | Migration | Guard spec |
|---|---|---|---|
| C2 Crawl cooldown check from a setting (closes P9) | Built, rehearsed (rolled back) | `20261214030000` | `cf-247-prc-c2-crawl-cooldown-contract` |
| C1 Site fingerprints for recipe reuse (closes C4, P7) | Built, rehearsed (rolled back) | `20261214030100` | `cf-247-prc-c1-site-fingerprints-contract` |
| C3 Country chain as template rows (D1, PA-016) | Built, rehearsed (rolled back) | `20261214030200` (with C4) | `cf-247-prc-c3-country-chain-contract` |
| C4 Yearly rollover runbook as stage kinds (D6, PA-017) | Built, rehearsed (rolled back) | `20261214030200` (with C3) | `cf-247-prc-c4-rollover-runbook-contract` |
| C7 Requalify parks keyed by the confirmed reader build (expansion B1) | Built, rehearsed (rolled back) | `20261214030300` | `cf-247-prc-c7-requalify-park-build-contract` |
| C8 English module observation: table rows and wording from rules (expansion B2) | Built, rehearsed (rolled back) | `20261214030400` | `cf-247-prc-c8-english-observation-rules-contract` |
| C9 Scholarships observer compares like with like (expansion B4) | Built, rehearsed (rolled back) | `20261214030500` | `cf-247-prc-c9-scholarship-observer-contract` |
| C5, C6 | Only if COORD's checks find engine faults | — | — |

## C2: whole-site crawl cooldown

**Before:** nothing stopped a whole-site crawl of a university that had been crawled days before. RMIT had 18,356 captures of 4,075 pages, 81% of them never linked to a course; UQ had 3,798 captures in 7 days. COORD-20261209-018 made a cooldown a working rule.

**After:** both whole-site routes, `ondemand_crawl_start_v1` and `ondemand_discovery_crawl_v2`, refuse with `HELD:CRAWL_COOLDOWN until <date>` while the provider has a whole-site crawl started within the existing setting `firecrawl.central_refresh_days` (30).
- Only whole-site crawls count. Single-page captures are not affected.
- A failed crawl that stored no page does not count.
- Setting the value to 0 turns the check off.
- The setting's `used_by` line now names the new check.

On 9 Dec, 55 providers would be inside the cooldown.

## C1: site fingerprints

**Before:** fingerprints were kept only on a mapping version, and only written during a recipe trial. Their markers (three site platforms) were written into code. The result was 2 fingerprints across 47 providers that had verified script reads.

**After:**
- **Storage:** fingerprints are kept per provider in `pipeline.provider_site_fingerprints`.
- **When they are written:** a trigger on `page_script_reads` records one when a verified read of a provider's own page finishes. `security.site_fingerprint_refresh_v1` can also be run on demand.
- **Markers:** they are reader rules, `all.site_fingerprint_markers` and `all.site_fingerprint_ignored_templates`.
- **Recipe reuse:** the recipe trial matches source universities by provider fingerprint. A match still only drafts a mapping for qualification.
- **Retiring:** `page_site_fingerprint_v1` is marked retiring in the component register.

**Read-only check against live:** with today's markers, v2 gives exactly v1's fingerprints on all 65 verified reads (5 fingerprints). Coverage grows when COORD adds markers for other site software as rows.

**Today's values (COORD):**
- `all.site_fingerprint_markers` = `["wordpress=^/wp-content/themes/([A-Za-z0-9_-]+)/", "drupal=^/(?:sites/[^/]+/)?themes/custom/([A-Za-z0-9_-]+)/", "next-pages=^/_next/static/chunks/pages/([a-zA-Z0-9/_-]+)\\-[a-f0-9]{8,}\\.js"]`
- `all.site_fingerprint_ignored_templates` = `["_app","_error","index"]`

After setting both, run `security.site_fingerprint_refresh_v1(null)`.

## C3 and C4: country runs

C3 and C4 are one migration, `20261214030200`, because the rolled-back dry run runs each file alone and C4's stages live in C3's runner.

**Runner:**
- `pipeline.country_runs` and `pipeline.country_run_steps` hold the runs and each answer their stages give.
- The existing dispatcher, `security.workflow_dispatch_tick_v1`, calls `security.country_run_tick_v1` with what is left of its time budget. No new cron job is added.
- **Templates:** they are `workflow_templates` rows with scope `country`. Their stages are in the new `pipeline.country_template_stages`, which has its own stage-kind set. `workflow_stages` is not widened, because changing its check would need a drop that the deploy refuses.
- **Schedules:** `pipeline.country_workflow_schedules` is configuration, set with `security.country_workflow_schedule_set_v1`, and is created empty. A schedule with a start month and day runs once a year from that date (Melbourne time); one without them follows the template's cadence setting. `security.country_run_start_v1` starts a run on demand.

| Template | Stages |
|---|---|
| `country.chain` | register_load, discover_sources, start_runs, report |
| `country.rollover` | rollover_links, rollover_calendars, rollover_fee_lists, report |

**Stage kinds (`security.country_stage_v1`):**
- **register_load:** each of the country's active Layer 1 sources needs a completed run within its own ingestion cadence; a source with no cadence of its own uses `country.register_fresh_days`. A stale source is queued with `security.layer1_queue_system_run_v1`, the route the Layer 1 automatic ingestion calls (verified on live, 9 Dec), under the same conditions as automatic ingestion. The stage is done when every source is fresh and waits while runs are queued. Otherwise it holds `HELD:NO_REGISTER_SOURCE` or `HELD:REGISTER_NOT_LOADED`, with reasons.
- **discover_sources:** holds `HELD:SOURCE_FINDER_OFF` when the country is not enabled for the source finder. Otherwise it is done, with providers that have no active source counted.
- **start_runs:** holds `HELD:NO_FEE_PROFILE` when the country has no fee profile. Otherwise it starts `university.standard` runs, within the university cadence and the open-run cap per country.
- **rollover_links:** runs `security.link_rollover_tick_v1` ($0). It is done when nothing is sent and nothing is in flight.
- **rollover_calendars:** lists the providers with no approved calendar for the reporting year. The calendar re-read stays with its own budgeted job, `svc_calendar_refresh_v1`, which is Australia-only. This is a deliberate departure from the 18:45 design.
- **rollover_fee_lists:** lists the providers with no active fee list registration for the reporting year.
- **report:** returns the run's steps.

A stage older than `country.stage_max_age_hours` is held `STAGE_MAX_AGE`. A held stage ends the run.

**Settings (pipeline):**

| Setting | Value |
|---|---|
| `country.chain.cadence_days` | 7 |
| `country.stage_recheck_minutes` | 30 |
| `country.stage_max_age_hours` | 72 |
| `country.runs_per_tick` | 5 |
| `country.register_fresh_days` | 30 |
| `country.held_list_max` | 200 |

**Rehearsal (rolled back, 9 Dec):** an NZ `country.chain` run held `HELD:REGISTER_NOT_LOADED` at register_load. One NZQA source's verification is stale, and another's last completed run is older than its 7-day cadence. An AU `country.rollover` run waited at rollover_links, with link rollover calls sent. The dispatcher edit was confirmed.

**To switch on (configuration):**
- NZ pilot: `security.country_workflow_schedule_set_v1('NZ','country.chain',true,null,null,'<reason>')`.
- Yearly rollover for a country: `security.country_workflow_schedule_set_v1('<iso>','country.rollover',true,<month>,<day>,'<reason>')`.

## C7 to C9 (COORD-20261209-026)

### C7: requalify parks and the reader build

The requalify input key (`workflow_requalify_input_sha_v1`) now includes the confirmed reader build, so a change of build re-opens a parked cell.
- **Release routes:** `security.workflow_park_release_v1` (Platform Admin or a direct session) and `public.svc_workflow_park_release_v1` (the service). Each marks the park's brain gap solved and writes a `park_release_v1` receipt.
- **What the migration does:** the 11 requalify parks recorded after build ab1854077cc9 was confirmed are re-keyed and stay parked. The 166 recorded before it are released, each with a receipt. The `university.standard` parks are untouched.
- **Effect:** `workflow_requalify_start_v1` re-opens the released cells, at most 48 per tick (`workflow.requalify_starts_per_tick`).
- **Rehearsal:** 166 released, 11 open.

### C8: English module observation

`engine_english_policy_observation_v1` now takes its wording from reader rules: `english.observation_overall_patterns` and `english.observation_minimum_patterns`.
- **Table rows:** a quoted table row takes its cell roles from the header line above it, using `english.observation_table_headers`. The quote must still name the expected test, and every value must be a number.
- **Callers:** the signature is unchanged. The English requalify fingerprint changes, so the module requalifies once.

| Key | Today's value |
|---|---|
| `english.observation_overall_patterns` | `["(?:overall(?: score)?\|total score)[ :]*(?:of )?{n}"]` |
| `english.observation_minimum_patterns` | `["(?:no (?:individual )?(?:score\|band\|component) (?:below\|less than\|lower than)\|minimum(?: score)? in each (?:band\|component)(?: of)?)[ :]+{n}"]` |
| `english.observation_table_headers` | New behaviour; suggested values are in relay S2BUILD-20261209-2010 |

### C9: scholarships observer

- **Award name:** the award is named by the page title or by a heading equal to the award name.
- **Year:** a reviewed row with no year is compared without one.
- **Maximums:** an "up to" maximum agrees only with a reviewed maximum.
- **Ranges:** a range is never read as one amount.

| Key | Today's value |
|---|---|
| `all.scholarship_maximum_patterns` | `["up to","maximum"]` |
| `all.scholarship_range_patterns` | `["between .+ and","[0-9]\\s*[-–]\\s*[$0-9]"]` (with no row, no amount is read) |
