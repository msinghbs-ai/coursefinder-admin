# PR-C: self-sustaining controls

**Last updated:** 9 Dec 2026 18:40 AEDT · S2-Build
**Orders:** COORD-20261209-020 and -023 · **Approval:** PR-C approved by name by the Platform Admin, 9 Dec 2026 17:45 AEDT
**Pilot branch:** `s2-build-pr-c-self-sustaining` · **Migrations:** `20261214030000` to `039900` · **Merge order on main:** PR-A, then PR-B, then PR-C

| Item | State | Migration | Guard spec |
|---|---|---|---|
| C2 Crawl cooldown check from a setting (closes P9) | Built, rehearsed (rolled back) | `20261214030000` | `cf-247-prc-c2-crawl-cooldown-contract` |
| C1 Site fingerprints for recipe reuse (closes C4, P7) | Built, rehearsed (rolled back) | `20261214030100` | `cf-247-prc-c1-site-fingerprints-contract` |
| C3 Country chain as template rows (D1, PA-016) | Design sent to COORD (relay S2BUILD-20261209-1845); waiting on 2 answers | — | — |
| C4 Yearly rollover runbook as stage kinds (D6, PA-017) | Design sent with C3 | — | — |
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

## C3 and C4 (proposed)

Today every run is a `university_runs` row, and the stage kinds `register_load` and `discover_sources` are not built. The proposed design adds:
- a `pipeline.country_runs` table, advanced by the existing dispatcher;
- a `country.chain` template: register_load, discover_sources, start_runs, report, with a gate that holds a country that has no fee profile;
- a `country.rollover` template: rollover_links, rollover_calendars, rollover_fee_lists, report, started once a year from settings.

The New Zealand pilot is then configuration rows. Details are in relay S2BUILD-20261209-1845. Building starts when COORD answers.
