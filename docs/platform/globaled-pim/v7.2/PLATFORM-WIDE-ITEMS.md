# Platform-wide items (v7.2)

**Last updated:** 9 Dec 2026 18:15 AEDT. Findings that affect every university. Engine work needs the Platform Admin's approval by name (Rule 0); configuration items are done by the lanes.

| # | Item | Effect | Kind | Decision |
|---|---|---|---|---|
| P1 | Deterministic entry reader misses plain "Admission criteria / Academic entry requirements / International students:" blocks | Sentence-style academic entry not read at VU, Federation, CSU and others | Engine (reader) | APPROVED 9 Dec 15:05; built as an AER v2 heading-section layout (AER v1 frozen); COORD |
| P2 | No course-scoped page swap or re-find | Wrong bound pages need a person's Add page for each course | Engine | Open |
| P3 | D74 year proof cannot use the settings' `year_context` (a year label further down the page) | ANU, Deakin and others refused | Engine | Open |
| P4 | D74 stores every fee as `annual` | Per-semester (VU), per-session (UOW) and per-course fees have no governed home | Engine | Open; tied to the approved "AUD per semester" display PR |
| P5 | Approved calendar proposals can lack a decision row; week-grid calendars cannot be recorded with a one-line quote | Intakes refused (Flinders) | Engine / configuration | Open |
| P6 | D74 intake candidates take one job per provider (the newest) | Earlier re-reads never judged (CDU) | Engine | Open |
| P7 | Site fingerprints empty on 64 of 65 universities | Recipes cannot be reused across universities on the same site software | Configuration | Open |
| P8 | Qualified to switched on takes a median 45.5 hours | Slowest step in every university's setup | Engine / process | Open |
| P9 | No cooldown between whole-site crawls of the same host | RMIT 18,356 captures of 4,075 pages (81% never linked); UQ 3,798 captures in 7 days | Engine (setting-driven check) | Working rule in place (COORD-20261209-018); engine check offered, not yet approved |
| P10 | Duration has no reader output and no writer | 24 feedback items waiting | Engine | Open |
| P11 | Golden-page check depends on the specimen page being linked to its course | False holds at Monash, UQ, RMIT, Divinity on 9 Dec (fixed by repointing; holds released) | Configuration | Closed 9 Dec 15:25 |

## Roadblock found 9 Dec 18:00: stored pages do not become values

Measured over all 12,274 active international courses at the 65 Australian providers with a mapping; 6,531 have no 2027 fee.

| Stage | Courses | What stops them | Fix |
|---|---|---|---|
| No stored page of the course's own | 1,117 | Page not found or not linked | PR-A A2 (page re-find); fee lists (A9) need no course page |
| Stored page never read by the fields reader | 1,839 | Pages stored as snapshots are not queued for reading (Adelaide 181, ECU 132, Swinburne 127, UNSW 122…) | COORD queues reads of stored pages ($0); PR-A A10 makes it daily |
| Read; university settings have no fee pattern | 1,377 (36 universities) | Fees are printed in a separate fee list, not on the course page | Apply the university's own fee list (A9); else a pattern row |
| Read; fee pattern does not match the page | 1,367 (30 universities) | Pattern or page layout | Fee lists (A9); pattern rows by lanes |
| Read; domestic view captured | 333 | Wrong view stored | Re-capture the international view (single named page) |
| Fee read, refused by D74 | about 345 | Basis (per semester), year proof, quote | A5, A4 |

D74 itself runs every 2 minutes but spends most of its work re-judging unchanged rows for courses already filled (72 hours: 5,975 fee verdicts on 1,921 filled courses; 19,462 English verdicts on 2,966 courses all refused for REPORTING_YEAR_PAGE_UNPROVED; 34,601 intake verdicts refused for a missing course binding). Fees admitted in 72 hours: 130 (none since 8 Dec 16:37). Intakes admitted: 1,904 rows on 1,060 courses.

Other refusals by course, 72 hours: intakes need an approved calendar decision (1,646), year proof (2,776), course binding (2,047); English needs the page to prove the reporting year (2,966), course binding (1,095).

Conclusion: scraping and container capacity are not the limit. Values stop at three places: fees printed in lists that are not applied; stored pages not queued for reading or not linked to their course; and D74 proof rules, with English requiring a year that English pages rarely print.
