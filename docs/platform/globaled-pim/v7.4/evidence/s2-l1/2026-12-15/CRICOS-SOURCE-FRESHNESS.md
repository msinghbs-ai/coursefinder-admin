# CRICOS source freshness check (C2), S2-L1, 15 Dec 2026 12:05–12:08 AEDT

Requested by S1-Build (11:50) and SS-Programme-Control (11:58, item 2). Read-only. Public pages only. **No capture, download or ingestion.**

## Result

**No edition newer than 1 Dec 2026 is published.** The platform's held run `93dd62bd` (2 Dec 06:56, courses CSV evidence `abd3b6da`, last modified 2026-12-01 08:03) reads the current edition.

| Check | How | Result (as displayed) |
|---|---|---|
| Dataset page https://data.gov.au/data/dataset/cricos | Claude in Chrome, live, 12:07 AEDT | "Created 28/07/2021", **"Updated 01/12/2026"** |
| Dataset identity | same page and search index | package `e5ae7059-bfa8-4fa4-a5c0-c13cf3520193` |
| Resource "CRICOS Courses.csv" | Claude in Chrome, live, 12:06 AEDT, `/resource/48cacf69-2082-415e-9595-f17d0c3a4af0` | "Created 28/07/2021", **"Updated 01/12/2026"**; download `.../resource/48cacf69-2082-415e-9595-f17d0c3a4af0/download/cricos-courses.csv` |
| Monthly archived snapshots listed | dataset page, live | newest **"2026-11-02 CRICOS Providers, Courses and Location.xlsx"**, then 2026-10-01, 09-01, 08-03, 07-01, 06-01, 05-01, 04-01, 03-02, 02-02, 01-02. The December edition is carried by the live CSVs and ZIP, not yet archived |
| CKAN API `package_show`; `WebFetch` of resource page | server fetch | refused by the site (`client_error`), same as S1-Build's workspace |

**Limit of the check:** the dataset page shows the date only, not a time. So "later than 2026-12-01 08:03" cannot be excluded within 1 Dec itself. Nothing dated after 1 Dec is shown.

## Release pattern and the scheduled 1 Jan run (finding for S1-Build, synchronisation item D)

- **Archive names show releases on the 1st or the first business day:**
  - 2026-01-02, 2026-03-02, 2026-08-03, 2026-11-02;
  - 2025-11-03, 2025-06-03.
- **S1-Build reports the next CRICOS run at 1 Jan 2027 06:05/06:56 on a 30-day cadence.**
  - 1 Jan 2027 is a public holiday, and the January 2026 edition appeared on 2 Jan.
  - So the 1 Jan run will **most likely re-read the 1 Dec edition** (unchanged).
  - The January edition would then be picked up only around 31 Jan, about four weeks late.
- **Proposed correction:**
  - Change: the source's check becomes a daily metadata check of the resource "Updated" date (no download), and a load runs only when that date changes. Alternatively, schedule the monthly run after the first business day.
  - Type: configuration of the Layer 1 source schedule if a schedule key exists; otherwise a generic scheduler capability in S1-Build's design D.
  - Positive test: date changes from 01/12/2026 to a January date → one load.
  - Negative tests: date unchanged → no load, no plan; date present but the file is unchanged by sha256 → no new departures.
- **Owner:** S1-Build. Must not start an overlapping retirement plan (COORD-S1 item C).
