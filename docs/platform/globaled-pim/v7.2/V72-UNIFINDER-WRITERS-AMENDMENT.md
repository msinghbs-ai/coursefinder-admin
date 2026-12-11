# v7.2 amendment: UniFinder writers (links, entry, descriptions)

- **Approved by name (Rule 0.1):** Platform Admin, 11 Dec 2026 about 07:15 AEDT: "One PR: links, entry, descriptions".
- **The Platform Admin's answers (same message):**
  - Course links "should be UniFinder job and admission. This is the bare foundation of everything that follows".
  - The UniFinder route paste file: "Fold it into the writers PR".
  - Entry layouts "go to AER, follow v7.2 design, this is configuration settings".
  - The capture and bind faults and the small-university sample size are "UniFinder GOLD1 v7.2 solution".
  - Fee lists: "Follow v7.2 design first, told you many times uni specific settings doesn't go to engine".
  - The 85 CRICOS-proven unbound courses: "Missing feature should be amended in v7.2 after review if not exists".
- **COORD-S1, 07:45:** keep links first and ship the link writer as soon as it is safe. Measure it against the D74 refusals `OFFICIAL_COURSE_BINDING_MISSING`.
- **Restart approved:** Platform Admin, 11 Dec 2026 10:46 AEDT, in the main chat: "Make sure its aligned with v7.2 flow no old jobs, need converted if required". All work had been stopped at 08:16 and auto-merge taken off Pilot #2191.
- **Owner:** S1-Build-UniFinder; from the 10:46 restart, S1-Build-Writers.
- **Status:** part 1 (links) built and rehearsed. Parts 2 and 3 (entry, descriptions) follow as their own pull requests, in that order. Each one is complete and live when it merges.

## Review: what v7.2 already has, and what is missing

| # | Need | Flow stage | Finding |
|---|---|---|---|
| 1 | Course link writer | prove (D74), write, validate | **Partly exists, not in D74.** `security.official_link_admit_v1` (s1831, hourly) admits links from copies captured for the course, by CRICOS, the university's code or the exact title; a partial title goes to Layer 4. `security.feed_link_admit_v1` (PR G) admits links from university data copies. `security.course_url_fill_v1` is off (`course_url.fill_enabled` = 0); its guard 3 emptied 1,818 course_url values when binding copies changed. **Missing:** D74 batches and dispositions with validator read-back; `courses.course_url`; refusal of search, query, old-year, not-found and non-course pages; the university's code is read from the full address including the query string; the pages D74 refused for a missing binding; one writer. **Built in part 1.** |
| 2 | Entry writer (AER v2) | read, prove (D74), write, validate | **Partly exists.** The `entry_tables_v1` route reads tables. `aer_section_sweep_v1` sends heading sections to Layer 4 only. The PR F sample-only qualification judges but writes nothing. The validator target `catalogue.course_entry_requirements` needs a decided Layer 4 item, except the quote-proof actions `aer_policy_row_write` and `d40_entry_row_value_from_quote`. **Missing:** the pinned AER prompt read in the container; the strict verifier write through D74; agreement and coverage figures for the entry switch-on gate. Adding a machine quote-proof action changes the validator md5, so the validator must qualify again in the same release. **Part 2.** |
| 3 | Description writer | read, prove (D74), write, validate, Layer 4 | **Partly exists.** The `description_v1` and `description_summary_v1` routes store readings: 1,860 overnight, 685 of them failed, and none has a writer (COORD-S1 07:45). `course-description-machine` is paused. The validator target `catalogue.courses` needs a decided Layer 4 item for `description`. **Missing:** a writer that takes the stored readings, so they are not read again, and checks quotes; Layer 4 for readings it cannot settle. **Part 3.** |
| 4 | UniFinder route as a migration | read | **Cannot ship as a migration.** Widening `reader_jobs_route_check` needs `alter table … drop constraint`. The deploy refuses it (`scripts/ci/apply-migration.sh`, pre-flight check 6), and CLAUDE.md says "Nothing is dropped or deleted by an applied migration". Earlier releases built beside such constraints (`20261214010000`, `110100`, `110500`), but a route value cannot be added beside a check constraint. It stays `PASTE-20261210-unifinder-route.sql`, which the Platform Admin runs (one line in the report). |
| 5 | Capture cookie hyphens; stored markup for declared steps | capture | Not reviewed in this release. Left for the "rest" pull request. |
| 6 | Sample size scaled to the university | qualify | **Partly exists.** `mapping.qualify_sample_pages` is a G2 setting (20), but it is not scaled to the university's size. Left for the "rest" pull request. |
| 7 | Generic fee-list hooks | read | Not built. Left for the "rest" pull request. |

## Alignment review after the restart (11 Dec 2026, S1-Build-Writers)

Part 1 was checked against the one admittance flow ([ADMITTANCE-FLOW.md](ADMITTANCE-FLOW.md)):

| Flow step | Part 1 |
|---|---|
| Capture | Reads stored own-site copies and their `page_text_v1` readings only. A page with no stored copy is a UniFinder capture first. |
| Bind and match (GOLD2) | CRICOS, then the university's own course code from the address path, then the exact unique title. A partial title goes to Layer 4. |
| Prove | D74 batches and row dispositions (field `official_link`). |
| Write | One writer, `security.d74_link_batch_v1`, with `pilot_write_v1` receipts. |
| Validate | The write validator reads every receipt back (`security.d74_validate_pending_v1`). |

**No legacy job is called or revived.** The writer calls none of:

- course-link-search;
- link-refresh;
- coverage-bind;
- `course_url_fill` or its guard 3;
- entry-matrix-read;
- aer-machine-admission;
- course-description-machine;
- enrich-plan-run.

**Legacy logic converted, and the old parts marked retiring with replaced_by:**

| Legacy part | What v7.2 still needs | Where it now lives |
|---|---|---|
| course-link-search, course-link-search-worker, course-relink | Finding candidate pages | The writer's candidates: the bound page, copies captured for the course, university copies printing the CRICOS, and data copies. A page with no stored copy is a UniFinder capture, then this writer. |
| coverage-bind | Binding the course's page copy | The course's bound page record follows its proven link to the latest own-site copy with page text (E5). |
| course-url-fill and its guard 3 | Filling `course_url` | The same writer fills it only when it is empty, and never takes it back. |
| official-link-admit | Admitting links | The same writer, through D74. |

## Engine lapses fixed in part 1

These come from the v7.2 flow section "11 Dec 2026: every action, lesson and engine lapse". Each fix is generic.

- **E5: the link's bound copy was an old copy with no page text.**
  - Every candidate is now proven on the latest own-site copy of its address that has a `page_text_v1` reading.
  - An active link whose copy has no reading is bound again to that copy when it proves (new kind `rebind`, receipt `official_course_link_rebind`).
  - The course's bound page record (`pipeline.coverage_course_pages`) moves to the same copy (event `bound_copy_follows_link`). Field readers take that copy.
  - Rebinds come second, after pages D74 refused.
- **E8: fresh captures need page text before reading.**
  - New `security.page_text_ensure_v1` sends stored copies with no reading to the page text reader ($0).
  - The writer calls it for copies it could not read.
  - The workflow read stage waits for the run's fresh captures to be read first.
  - A copy whose reading failed on the same bytes is reported, not sent again.
- **E9: the read stage refused the whole university when no field module could run.**
  - It now reads the page text and ends with `NO_FIELD_MODULE_RAN`.
  - Admit, validate and publish pass with nothing to do.
  - This was seen live on 10 Dec in 10 runs: "has no module to run", with fees not active and intakes not bound to the build.
- `security.workflow_stage_v1` is changed by two exact, md5-guarded edits (md5 `3bd4cc6cc504c75b6211ce7808cbeade`).

**New settings (G2):**

| Setting | Value |
|---|---|
| `d74.link_page_text_per_run` | 100 |
| `reader.page_text_ensure_max` | 500 |
| `reader.page_text_ensure_wait_minutes` | 30 |

## Part 1: the official link writer (Pilot migration `20261215040000`; first numbered `20261215020000`, renumbered above the live head `20261215030000`)

### One writer

`security.d74_link_batch_v1` writes:

- `catalogue.course_links` (official_course, international, never primary, its stored copy as evidence);
- `courses.course_url`, only when it is empty and not locked.

Each write has a `pilot_write_v1` receipt and a D74 row disposition (field `official_link`). The write validator reads it back. A link at the exact address of a refused D74 page starts D74's own re-check of that page, by the existing trigger. Nothing is taken back: a changed stored copy is proven again.

### The work, in order

1. **Refused D74 pages.** Pages that a D74 batch refused as `OFFICIAL_COURSE_BINDING_MISSING`.
2. **Courses with no active link.** The candidate pages are:
   - the bound page;
   - copies captured for the course;
   - university copies that print the course's CRICOS (the CRICOS-proven unbound courses);
   - data copies, through `all.feed_page_template`.
3. **An empty course_url with an active link.** The link's own page, proven again.

### GOLD2 identity

The proof uses the stored copy and its `page_text_v1` reading, in this order:

1. the course's CRICOS is printed, and no other active course owns any code printed on the page;
2. the university's own course code, read from the address path only (never the query string or a referrer);
3. the exact unique title.

A partial title goes to Layer 4 (`official_course_link`).

### Page checks (`security.d74_link_page_refusal_v1`)

A page is refused when:

- it is not on the university's own host;
- it is a domestic view;
- it is a not-found page (`all.link_not_found_patterns`);
- it is a site search or listing page (`all.link_refuse_url_patterns`);
- it has a query string that is not a declared view. Declared views are `all.link_query_allowed_patterns`, the mapping's page_view query, `course_link.international_views` and the page of record;
- it is an old-year page: a four-digit year path segment, or a year read by `all.link_year_url_patterns`, before the reporting year;
- it is not a course page: no title or first heading, or more than `d74.link_max_codes_on_page` CRICOS codes;
- the university's page of record rule (`all.course_page_preference`) does not match it.

### Found in the rehearsal

Some pages are found only through a D74 refusal of a course that already has its link, or only on a university-level copy. Such a page can be any page that prints the CRICOS. For example, RMIT's refused pages are `/apply-now` pages. These pages are accepted only where the university has a page of record rule; otherwise they are refused `LINK_NEEDS_PAGE_OF_RECORD`. That is a configuration item for each university, not code.

### Switched off in the same change

- The rollup target `official-link-admit` (`security.official_link_admit_v1`, `security.feed_link_admit_v1`).
- The course_url fill (`security.course_url_fill_v1`; `course-url-fill` was already off).

Each is marked retiring, replaced_by `security.d74_link_batch_v1`.

### New settings (G2)

| Setting | Value |
|---|---|
| `d74.link_enabled` | 1 |
| `d74.link_rows_per_batch` | 100 |
| `d74.link_providers_per_tick` | 6 |
| `d74.link_tick_seconds` | 25 |
| `d74.link_readback_batches` | 4 |
| `d74.link_readbacks_per_batch` | 60 |
| `d74.link_refusal_lookback_days` | 7 |
| `d74.link_retry_hours` | 24 |
| `d74.link_max_codes_on_page` | 3 |
| `d74.link_not_found_chars` | 1,500 |

### New reader rule keys

These are registered with no value, so each university's wording is configuration:

- `all.link_refuse_url_patterns`
- `all.link_not_found_patterns`
- `all.link_year_url_patterns`
- `all.link_query_allowed_patterns`

### Job and guards

- **Job (G1):** rollup target `d74-official-links`, every 5 minutes, catalogued. No cron job.
- **Guard (G4):** `tests/uat/cf-247-v72-unifinder-link-writer-contract.spec.mjs`.

### Rehearsal (rolled back, rehearsal runs 48644778927, 48645079399 and 48645333266)

- **UNSW:** 242 empty course_url values proven from their active links; 46 old-year links refused.
- **Flinders:** 134 course_url values and 20 refused D74 pages proven.
- **Macquarie:** 9 refused D74 pages proven (it has a page of record rule).
- **RMIT:** 96 `/apply-now` pages refused `LINK_NEEDS_PAGE_OF_RECORD`.
- **Monash:** 168 `?international=true` links held as `LINK_QUERY_PAGE` until its query view is configured.
- **Cost:** about 10 s of proofs a university. Each link insert costs about 0.3 s, through the existing D74 re-check trigger.

## Configuration for COORD (after deploy; reader rules, not code)

- **Monash:** `all.link_query_allowed_patterns`, its international query view.
- **RMIT, UNSW and every university whose refused pages show `LINK_NEEDS_PAGE_OF_RECORD`:** `all.course_page_preference` (the course page form).
- **Every university:** global `all.link_refuse_url_patterns` and `all.link_not_found_patterns` values, from the refusals the writer records.
