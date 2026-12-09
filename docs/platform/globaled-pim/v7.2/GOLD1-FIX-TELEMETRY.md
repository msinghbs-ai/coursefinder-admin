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

| University | Fields filled before → after | Steps done | Minutes | Engine blockers |
|---|---|---|---|---|
