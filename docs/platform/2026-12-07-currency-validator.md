# Currency validator and counsellor notes (s1790)

S1-Build, 7 December 2026 (15:55 AEDT, database clock). Plan: project doc `claude/s1-currency-validator-plan-2026-12-07.md` section 3 (COORD-20261207-374). Pilot migration `20261213210000_cf247_s1790_currency_validator.sql`. Spec `cf-247-s1790-currency-validator-contract` (7 tests).

## 1. What it does

The validator checks every active course open to international students at an active provider (31,662 today), or one university. Each failed check holds one open note per course (or university) and code. A note closes by itself when a later run passes (`passed`), or when the course leaves scope (`out_of_scope`).

| Code | Rule (generic, no university-specific code) | Engine step |
|---|---|---|
| `LINK_MISSING` | No active official course link (`official_course`, `official`) | relink |
| `LINK_OLD_YEAR` | The shown link (primary first, then the latest) names a year from the reporting year less `currency.link_year_lookback` (12) to the year before, and no reporting-or-later year | relink |
| `LINK_NOT_INTERNATIONAL` | The active mapping declares a view the address lacks (`page_view` query or `intl_url` suffix); or the view needs a choice on the page (cookie, click, local storage); or the stored page of the link was read as the local view (`fields_v1` `international_view` false); or the stored page text lacks the mapping's marker | capture_view |
| `LINK_BROKEN` | The bound course page of the shown link last answered 404 or 410 | relink |
| `FEE_PREVIOUS_YEAR`, `FEE_MISSING` | Latest active international `provider_current_tuition` fee is for an earlier year, or there is none | read_fees |
| `INTAKE_PREVIOUS_YEAR`, `INTAKE_MISSING` | Latest dated active intake starts before the reporting year, or there is no dated intake | read_intakes |
| `ENGINE_NOT_UPDATING` (university) | Active module and no admission (fee row or admitted D74 batch) for `currency.max_days_since_admission` (14) days | run |

The reporting year is `security.d74_reporting_year_v1()` (2027 today). Only stored evidence is read. Page text is compared, never followed. A link with no stored copy opens no note; its capture is planned for the fetcher. Nothing is fetched in the database.

## 2. Where it runs (D82)

There is no new cron lane. The existing `workflow-dispatch` tick (`security.workflow_dispatch_tick_v1`, every 2 minutes) calls `security.currency_tick_v1()` after its run loop, only when its tick budget is not spent. A failure there never stops the dispatcher.

- **Daily:** a full run when the last full run is older than `currency.full_run_hours` (24).
- **After admission:** a run for each university whose D74 batch completed since its last check, at most `currency.after_batch_providers_per_tick` (5) a tick.
- **By hand:** `select security.currency_validate_v1(provider_or_null, 'on_demand')` (service only).

A full run took 13 to 21 s in the rolled-back rehearsals, including the first 61,000 notes.

## 3. Engine steps (enqueue only)

| Step | What the validator does | Who finishes it |
|---|---|---|
| capture_view | `university_run_plan_links_v1` plans the link and its declared international view as fetch plans (also for links with no stored copy) | Fetcher, through the university run |
| read_fees, read_intakes, run | Starts a `university.standard` workflow run on demand: only when no run is open for the university, none started in `currency.provider_rerun_hours` (72), and the country is under `workflow.max_open_runs_per_country`. At most `currency.dispatch_providers_per_run` (5) runs per validation | Workflow controller (plan, fetch, read, admit) |
| relink | Queued on the note. The old course-relink lane is off (D82) | S2-Links |
| adapter | No active module for the university: the note waits | S2-Adapters |

When the run a note was sent to ends and the note is still open, the step is queued again. The switch `currency.dispatch_on` stops all sending; notes are then only recorded.

## 4. Reads (contract C16 completed by s1792)

**`public.admin_currency_summary_v1(p_country, p_provider, p_code, p_page)`** is contract C16 for the new Admin's Maintenance & freshness screen. It needs a signed-in Curator or higher and is read only.

- **Without `p_provider`** it returns:
  - per university: `open` by code, `open_total`, `yesterday` by code (null until a full run is a day old), `opened_24h`, `closed_24h`;
  - `queued` by engine step, and `steps` by step and state;
  - `engine_not_updating`, `last_admission_at`, `module_active`, `courses` and `last_checked_at`;
  - `totals`, `codes` and `last_full_run`.
- **With `p_provider`** (and optionally one code) it returns that university's courses (`title`, `code`), paged on the server (`currency.admin_page_max`). Each course's notes carry `code`, `label`, `message`, `step`, `step_label`, `step_state`, `opened_at` and `evidence`:
  - `url`, `year`, `reason`, `http_status`;
  - the stored page's `page_url`, `captured_at` and `content_hash`.

**`public.portal_course_notes_v1(course_ids uuid[])`** returns `course_id`, `field`, `code` and `message` for the open course notes of the courses asked, at most `currency.portal_max_courses` (200) courses a request. The message is counsellor wording only; no evidence is returned. Any Portal role from Viewer up can call it.

Website v2 and Zoho v2 are untouched (G3). Notes can go into Website v3 and Zoho v3 later as an addition.

## 5. Data and settings

**Tables.** RLS is on and the tables are closed to anon and authenticated:
- `pipeline.currency_notes`: one open note per subject and code (partial unique index);
- `pipeline.currency_runs`;
- `pipeline.currency_note_codes`: codes, steps and wording as data.

**Settings** (toolset `pipeline`, section "Currency validator"; each has a label, range, unit and used_by):

| Setting | Default |
|---|---|
| `currency.on` | 1 |
| `currency.dispatch_on` | 1 |
| `currency.full_run_hours` | 24 |
| `currency.after_batch_providers_per_tick` | 5 |
| `currency.max_days_since_admission` | 14 |
| `currency.link_year_lookback` | 12 |
| `currency.dispatch_providers_per_run` | 5 |
| `currency.provider_rerun_hours` | 72 |
| `currency.portal_max_courses` | 200 |
| `currency.admin_page_max` | 200 |

**Catalogue (G1):** `currency-validator`, Platform upkeep. It runs inside workflow-dispatch.

## 6. Differences from the hand run (plan section 1)

- **Old-year links.** The hand run counted 888 for AU universities: any 2015 to 2026 token in the address. The validator counts year tokens that stand alone in the address and are not beside a current year. It reads the fragment-free shown link (primary, then latest). Any difference is listed by university in the acceptance relay.
- **International view.** The hand run had no rule for this. The validator now counts it from the mapping and stored evidence. The rehearsal found 1,882 courses across all countries: 1,268 need a choice on the page, 444 have an address without the declared view, 160 stored pages were read as the local view, and 10 lack the marker. 19 linked courses have no stored copy.
