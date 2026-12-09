# Platform-wide items (v7.2)

**Last updated:** 9 Dec 2026 16:45 AEDT. Findings that affect every university. Engine work needs the Platform Admin's approval by name (Rule 0); configuration items are done by the lanes.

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
