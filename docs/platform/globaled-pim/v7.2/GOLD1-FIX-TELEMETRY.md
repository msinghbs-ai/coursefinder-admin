# GOLD1-FIX telemetry: what each university needed (2027 intake year)

**Started:** 9 Dec 2026 22:05 AEDT · Kept by COORD.

**Why (Platform Admin, 9 Dec 21:46):** "Keep record of this telemetry data, next year we know exactly what needs to be done, engine will itself do it within 2 days."

## What is recorded

For every Australian university configured under GOLD1-FIX (D83, configuration only), one JSON file in `telemetry/<provider_id>.json`, holding:

- **Baseline and after:** active international courses, and how many hold a fee and an intake for the year, academic entry, English and a scholarship.
- **Top refusal reasons:** the D74 refusals in the 72 hours before the work.
- **Steps:** each configuration step (identity, pages, links, calendar, entry, fees, scholarships, reads), with the route used, the `admin_control_events` ids, the minutes taken, the rows admitted and the result.
- **Site facts:** the university's own course-code pattern, how its international view is shown (query, hash, none), its calendar page, its fee source (course page or fee list), its entry table, its scholarship page and its site software.
- **Blockers:** each one marked configuration or engine, with where it sits and the rows it affects.
- **Next-year recipe:** the exact steps, in order, that would configure the university from nothing, so the engine can repeat them for the next intake year.

## Where else it lives

- Every change is also an `admin_control_events` row whose reason starts `gold1-fix:`. That is the source of truth for what was changed and how to reverse it:

  ```sql
  select created_at, area, action, target, detail
  from pipeline.admin_control_events
  where detail::text ilike '%gold1-fix:%'
  order by created_at;
  ```

- The per-university live coverage is the dashboard "StudySearch: universities with stored pages but missing data".

## How it is used next year

1. Before the next intake year opens, the engine (or a lane) replays each university's `next_year_recipe` with the year rolled forward. It reuses the site facts: patterns, views and source pages.
2. Where a site fact has changed (a site redesign, a new fingerprint), only that step is redone.
3. The engine blockers listed here are the change list for the engine before then. Each one that is fixed shortens next year's recipe.

## Summary table

Filled at each COORD check-in from the JSON files, then once more at 08:00 on 10 Dec.

Fields are shown as fee 2027 / intake 2027 / entry / English. "pending" means the after count waits on D74 judging tonight's reads.

**As at 9 Dec 22:30 AEDT (23 universities recorded):**

| University | Fields filled before → after | Steps done | Minutes | Engine blockers (first two) |
|---|---|---|---|---|
| Australian Catholic University (149 courses) | 112/82/114/141 → pending | 6 | 33 | English policy observer compares a case only when the receipt quote na; Most OFFICIAL_COURSE_BINDING_MISSING rows in this provider's D74 batch |
| University of Canberra (182 courses) | 1/127/83/176 → pending | 1 | 10 | 775 of 1,733 refusals in 72 h are other universities' pages; stored pages tied to courses only by metadata.course_id (entity_id nul |
| Victoria University (Sydney/Brisbane) (32 courses) | 5/19/18/27 → pending | 1 | 5 | 1,116 of 1,248 refusals in 72 h are main-VU vu.edu.au/courses/ pages r |
| SAE University College (57 courses) | 0/30/31/42 → 0/30/31/42 | 6 | 36 | international fee is a client-side toggle; no stored copy prints it; English |
| Western Sydney University (306 courses) | 179/179/129/295 → 179/179/129/295 | 4 | 17 | fees and intakes v18 qualified 10:10 UTC, before build confirmation 10; English: engine-only |
| Macquarie University (381 courses) | 117/173/29/297 → pending | 0 | 0 | 2,280 of 2,593 refusals are pages with no course CRICOS in the reader ; stored pages tied to courses only by metadata.course_id (entity_id nul |
| UNSW Sydney (670 courses) | 0/445/309/422 → 0/445/309/422 | 8 | 56 | 2027 international fee not printed on stored course pages (2026 only);; calendar recorder needs the year in quote, heading or title; UNSW prin |
| University of the Sunshine Coast (UniSC) (148 courses) | 93/100/100/143 → pending | 8 | 43 | English policy observer compares a case only when the receipt quote na; OFFICIAL_COURSE_BINDING_MISSING on courses whose binding is already pr |
| La Trobe University (249 courses) | 169/192/49/234 → pending | 0 | 0 | stored copies are the domestic view (231 of 266 own pages in 24 h prin; stored pages tied to courses only by metadata.course_id (entity_id nul |
| The University of Western Australia (334 courses) | 252/75/172/266 → 252/75/172/266 | 3 | 12 | D74 stall (candidates 38 s vs 15 s cutoff); For about 29 courses the dated/printed intake comes from the handbook  |
| Federation University Australia (195 courses) | 105/72/39/174 → pending | 4 | 34 | course_page_refind_v1 exceeds the statement timeout for this provider; Most OFFICIAL_COURSE_BINDING_MISSING rows in this provider's D74 batch |
| University of Technology Sydney (530 courses) | 301/249/271/484 → pending | 8 | 44 | 172 active international courses have no active official link and no s; 44 bound pages print a CRICOS shared by several majors (engineering, s |
| Australian College of Applied Professions (ACAP University College) (27 courses) | 0/21/15/21 → 0/21/15/21 | 8 | 13 | International fee printed without a year (TARGET_YEAR_UNPROVED); fee s; English qualification |
| Victoria University (279 courses) | 95/121/191/243 → pending | 3 | 20 | 750 rows in 72 h are domestic-address copies of /courses/ pages read a; 235 rows are other universities' pages |
| Alphacrucis University College (87 courses) | 0/63/57/73 → 0/63/57/73 | 4 | 16 | D74 stall (candidates 38 s vs 15 s cutoff); No scholarship records discovered for AC (scholarship discovery), and  |
| National Institute of Dramatic Art (10 courses) | 0/9/7/9 → 0/9/7/9 | 9 | 30 | Newest stored copy wins, whatever its type: the fee step and the cohor; Fee-list wording, both schedules held by COORD (BFA put back to held a |
| Central Queensland University (106 courses) | 66/85/67/80 → pending | 3 | 20 | refind ranks CRICOS proof above the current proven-by-code link, so wo; most binding refusals came from an old job read on mapping v10 |
| Southern Cross University (153 courses) | 96/120/53/138 → pending | 2 | 20 | pages of other universities' sites included in this university's D74 b; stored pages tied to courses only by metadata.course_id (entity_id nul |
| Charles Sturt University (67 courses) | 43/5/4/57 → 43/5/4/57 | 4 | 15 | D74 stall: d74_intake_candidates_v1 takes 38 s against the tick's fixe; Session dates render client-side; only rendered (Firecrawl) captures p |
| University of New England (130 courses) | 93/83/94/114 → pending | 5 | 35 | English policy observer compares a case only when the receipt quote na; Most OFFICIAL_COURSE_BINDING_MISSING rows in this provider's D74 batch |
| Murdoch University (267 courses) | 163/196/106/261 → pending | 4 | 47 | calendar_decision_record_v1 reads only the latest capture with page te; English cannot qualify through configuration |
| Avondale University (21 courses) | 0/20/17/19 → 0/20/17/19 | 8 | 29 | Calendar approval: week-grid PDF prints the year only on its first lin; Scholarships draft cannot qualify: no reviewed baseline receipts for A |
| Torrens University Australia (191 courses) | 0/110/95/121 → 0/110/95/121 | 8 | 21 | English REPORTING_YEAR_PAGE_UNPROVED (600 rows, 104 courses); course_page_refind_v1 times out on this provider (scans all provider e |
