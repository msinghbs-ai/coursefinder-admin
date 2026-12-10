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
- **Owner:** S1-Build-UniFinder.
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

## Part 1: the official link writer (Pilot migration `20261215020000`)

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
