# Dashboard fix: "Course link" measured the wrong field

COORD-S1 · 13 Dec 2026 12:20 AEDT · read-only on the catalogue; one change to the dashboard's own query.

## Question (Platform Admin, artifact comment 12:14)

> why not 100% we have all the courselinks, whose not filling this?

Asked about the UNSW row, Course link column, which showed "◐ 25%".

## Cause

- The dashboard counted the old field `catalogue.courses.course_url`.
- Official course links are kept in `catalogue.course_links` (`link_type = 'official_course'`, active, international or no audience, http address, in date). This is the measure the scans and the all-three figure use.

| Measure (45 universities) | Courses with it | of 11,794 |
|---|---:|---:|
| Old field `course_url` | 4,622 | 39% |
| Official link in `course_links` | 8,848 | 75% |
| Old field only, no official link | 52 | |
| Neither | 2,894 | |

| University | Courses | Old field | Official link |
|---|---:|---:|---:|
| UNSW Sydney | 670 | 169 (25%) | 470 (70%) |
| The University of Sydney | 649 | 295 (45%) | 423 (65%) |
| Monash University | 584 | 163 (28%) | 402 (69%) |
| UTS | 530 | 294 (55%) | 370 (70%) |
| RMIT University | 507 | 91 (18%) | 403 (79%) |
| Adelaide University | 499 | 242 (48%) | 257 (52%) |
| Flinders University | 483 | 137 (28%) | 412 (85%) |
| The University of Newcastle | 457 | 134 (29%) | 207 (45%) |

## Fix

- The dashboard's `fields` dataset now counts official links (dataset version 2, 12:20). The query is in `DASHBOARD-FIELDS-QUERY.sql` in this folder.
- Checked live before saving: 45 universities, every field row returned, UNSW link 70%.
- No catalogue data changed.

## Why it is still not 100%

- 2,894 courses have no official link yet. Most are courses the university does not list on its own site (UNSW, Newcastle and Adelaide have the most).
- **Who fills links:** the official link check in the course page cycle, the link rules UniFinder adds per university, and OD3 stream L through S1-Build.
- **Links do not fill fees or intakes.** Those need reader rules for each university's stored pages. Flinders, WSU, Torrens, UNE and CQU come first. Bond's fee panel needs the page to finish loading its JavaScript (see `FIRECRAWL-CAPTURE-AUDIT.md`).
