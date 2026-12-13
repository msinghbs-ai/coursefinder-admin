# Firecrawl Monitor manifest: five international course pages per provider (proposal, not active)

**Prepared by:** COORD-S1, 14 Dec 2026 07:15 to 07:40 AEDT, under Programme Control 05:36 (PC-OD3-20261213-06/-09/-11).
**Status: NOT ACTIVATED.** No watch was created or changed, nothing was captured, no setting, timer or spend was changed.
**Source:** Catalogue › Courses screen, filters Study destination Australia, International students "Open to international students", one provider at a time, "Export all columns" (no SQL). Counts match the 07:01 Coverage close for all 53 providers.
**File:** [`FIRECRAWL-MONITOR-MANIFEST.csv`](FIRECRAWL-MONITOR-MANIFEST.csv), 260 rows, sha256 `7c4823a590353ff8120bfe8a453194eeb8170d28a9076ca87f6d5e4a5b46584e`.

## How the five were chosen

- Only courses with an official link (`has_link`), open to international students, and a course URL on the provider's own site.
- Up to three bachelor and two master courses (more of one level when the other has too few), most recently verified first, then by course code.
- Each URL is then checked for problems that would make a poor watch. A pick with any flag is **not clean** and counts as a shortfall:
  - `HANDBOOK`: a handbook page, not the course page (12);
  - `YEAR_2026` and similar: the page is for another year (8);
  - `DOCTORATE_NOT_MASTER`: a doctorate classed as a master in the catalogue (4);
  - `DUPLICATE_URL`: two courses share one page (4);
  - `NOT_BACHELOR_OR_MASTER`: the provider offers too few bachelor or master courses (8);
  - `SUB_PAGE`, `LISTING_PAGE`, `ONLINE_SITE`, `LANGUAGE_VARIANT`: one each.
- Research degrees are kept but marked as advisory, because coursework pages carry more fee and intake detail.

## Result

- **260 URLs proposed, 228 clean.**
- **Universities (45):** 30 have five clean URLs; 15 fall short.
- **Colleges (8):** 5 have five clean URLs; 3 fall short.
- Structural shortfalls: UQ College (foundation and English programmes only), AFTRS (2 courses), USQ Sydney Education Centre (4 linked courses).

### Universities

| Code | Provider | Courses | International, linked | Bachelor / master linked | Clean picks (B / M) | Shortfall |
|---|---|---:|---:|---:|---:|---|
| 00098G | UNSW Sydney | 667 | 189 | 77 / 64 | 4 (3 / 1) | 1 more clean URL(s) |
| 00026A | The University of Sydney | 649 | 302 | 93 / 111 | 5 (3 / 2) | none |
| 00008C | Monash University | 582 | 161 | 69 / 68 | 3 (2 / 1) | 2 more clean URL(s) |
| 00099F | University of Technology Sydney (UTS) | 530 | 294 | 138 / 103 | 5 (3 / 2) | none |
| 00122A | RMIT University (RMIT) | 507 | 91 | 38 / 25 | 5 (3 / 2) | none |
| 04249J | Adelaide University | 499 | 242 | 89 / 90 | 3 (3 / 0) | 2 more clean URL(s); no clean master |
| 00114A | Flinders University | 481 | 138 | 78 / 37 | 2 (1 / 1) | 3 more clean URL(s) |
| 00109J | The University of Newcastle (UoN), The University of Newcast | 457 | 181 | 100 / 56 | 5 (3 / 2) | none |
| 00116K | The University of Melbourne (UniMelb) | 442 | 199 | 24 / 120 | 3 (3 / 0) | 2 more clean URL(s); no clean master |
| 00111D | Swinburne University of Technology | 409 | 146 | 99 / 27 | 5 (3 / 2) | none |
| 00025B | The University of Queensland | 387 | 101 | 53 / 28 | 5 (3 / 2) | none |
| 00002J | Macquarie University | 381 | 191 | 76 / 76 | 4 (3 / 1) | 1 more clean URL(s) |
| 00120C | Australian National University | 377 | 97 | 25 / 50 | 5 (3 / 2) | none |
| 00301J | Curtin University | 373 | 133 | 52 / 36 | 5 (3 / 2) | none |
| 00126G | The University of Western Australia | 334 | 83 | 27 / 42 | 3 (2 / 1) | 2 more clean URL(s) |
| 00917K | Western Sydney University | 306 | 172 | 91 / 39 | 5 (3 / 2) | none |
| 00233E | Griffith University | 298 | 86 | 40 / 32 | 5 (3 / 2) | none |
| 00213J | Queensland University of Technology | 294 | 109 | 72 / 20 | 3 (2 / 1) | 2 more clean URL(s) |
| 00124K | Victoria University | 279 | 130 | 57 / 28 | 5 (3 / 2) | none |
| 00125J | Murdoch University | 267 | 57 | 23 / 15 | 5 (3 / 2) | none |
| 00102E | University of Wollongong | 256 | 256 | 124 / 68 | 5 (3 / 2) | none |
| 00113B | Deakin University (Deakin) | 252 | 166 | 85 / 51 | 5 (3 / 2) | none |
| 00115M | La Trobe University | 249 | 149 | 49 / 55 | 5 (3 / 2) | none |
| 00586B | University of Tasmania (UTas) | 221 | 116 | 56 / 31 | 5 (3 / 2) | none |
| 00103D | Federation University Australia | 195 | 79 | 49 / 18 | 5 (3 / 2) | none |
| 03389E | Torrens University Australia; Torrens University Language Ce | 191 | 53 | 10 / 17 | 5 (3 / 2) | none |
| 00017B | Bond University Limited | 184 | 46 | 16 / 20 | 4 (3 / 1) | 1 more clean URL(s) |
| 00212K | University of Canberra | 182 | 113 | 65 / 25 | 5 (3 / 2) | none |
| 00300K | Charles Darwin University | 175 | 32 | 13 / 10 | 5 (3 / 2) | none |
| 00279B | Edith Cowan University | 172 | 32 | 17 / 11 | 5 (3 / 2) | none |
| 01241G | Southern Cross University | 153 | 83 | 37 / 14 | 5 (3 / 2) | none |
| 00004G | Australian Catholic University | 149 | 57 | 46 / 7 | 5 (3 / 2) | none |
| 01595D | University of the Sunshine Coast | 148 | 104 | 62 / 20 | 5 (3 / 2) | none |
| 01032F | The University of Notre Dame Australia | 131 | 63 | 44 / 14 | 4 (3 / 1) | 1 more clean URL(s) |
| 00003G | University of New England | 130 | 99 | 56 / 24 | 5 (3 / 2) | none |
| 00117J | James Cook University | 128 | 34 | 15 / 9 | 2 (1 / 1) | 3 more clean URL(s) |
| 00219C | Central Queensland University | 106 | 73 | 23 / 18 | 5 (3 / 2) | none |
| 00005F | Charles Sturt University | 67 | 11 | 5 / 5 | 4 (3 / 1) | 1 more clean URL(s) |
| 00244B | University of Southern Queensland | 65 | 59 | 31 / 14 | 5 (3 / 2) | none |
| 02475D | Victoria University (Sydney and Brisbane) | 32 | 22 | 6 / 6 | 5 (3 / 2) | none |
| 02650E | Australian University of Theology Limited | 29 | 8 | 3 / 1 | 3 (2 / 1) | 2 more clean URL(s) |
| 02731D | Avondale University | 21 | 10 | 4 / 4 | 5 (3 / 2) | none |
| 01037A | University of Divinity | 17 | 16 | 2 / 5 | 5 (2 / 3) | none |
| 02225M | USQ - Sydney Education Centre | 9 | 4 | 1 / 2 | 3 (1 / 2) | 2 more clean URL(s); only 4 international linked courses |
| 04039H | UQ College Limited | 4 | 4 | 0 / 0 | 0 (0 / 0) | 5 more clean URL(s); only 4 international linked courses |

### Colleges

| Code | Provider | Courses | International, linked | Bachelor / master linked | Clean picks (B / M) | Shortfall |
|---|---|---:|---:|---:|---:|---|
| 00958A | Alphacrucis College | 87 | 76 | 27 / 14 | 5 (3 / 2) | none |
| 00312F | SAE University College | 57 | 41 | 18 / 1 | 4 (3 / 1) | 1 more clean URL(s) |
| 02664K | Excelsia University College | 49 | 30 | 8 / 9 | 5 (3 / 2) | none |
| 02948J | Australian University College of Divinity | 41 | 29 | 6 / 7 | 5 (3 / 2) | none |
| 01328A | Australian College of Applied Professions, ACAP University C | 27 | 13 | 3 / 5 | 5 (3 / 2) | none |
| 00756M | National Institute of Dramatic Art | 10 | 6 | 4 / 1 | 5 (4 / 1) | none |
| 00682B | Moore College | 7 | 7 | 1 / 2 | 3 (1 / 2) | 2 more clean URL(s) |
| 03662D | Australian Film Television and Radio School | 2 | 2 | 0 / 2 | 1 (0 / 1) | 4 more clean URL(s); only 2 international linked courses |

## Before activation (open)

| Item | Status | Owner |
|---|---|---|
| Existing Monitor watches | **Unknown.** No Admin screen lists the Firecrawl Monitor's watches, so I could not reconcile or de-duplicate them. The capture audit records a weekly Monitor change watch on declared shared pages (Monday 03:17, 2,000 credits a week). | S1-Build: list current watches from Firecrawl or telemetry |
| Shortfall replacements | 32 flagged picks need a clean course page from the same provider | UniFinder (unclaimed) |
| Scope, cost, cadence, change notification | Not confirmed. 260 pages at the existing weekly cadence is the obvious basis; cost per check unknown | Platform Admin decides; S1-Build prices |
| Activation | Not requested here | Platform Admin |
