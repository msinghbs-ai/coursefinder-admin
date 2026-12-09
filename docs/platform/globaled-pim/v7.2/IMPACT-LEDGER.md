# v7.2 change impact ledger

**Last updated:** 9 Dec 2026 20:20 AEDT · Kept by COORD at every check-in. One row per change. "Records since" is counted from the live database (project fxcwkweaxjtknorudmwp) from the moment the change went live, inside its scope only. A change with 0 records names what still blocks it.

| # | When (AEDT) | Change | Scope | Records since (20:20) | What still blocks it |
|---|---|---|---|---|---|
| 1 | 9 Dec 17:40 | CQU 2027 international guide and CSU 2027 fee list switched on (registrations activated, CQU course-code rule 161) | CQU, CSU fees | 0 fees | The governed fee-list step opens work only for four providers written in engine code until PR-A A9 is live |
| 2 | 9 Dec 17:45 | CSU Graduate Diplomas restored to international from CSU's own 2027 fee list | 3 courses | 3 courses restored | — |
| 3 | 9 Dec 18:35 | 1,812 stored-but-unread course pages read ($0) | 41 universities, fees, intakes, English | 7 intake rows (Newcastle 6, UQ 1) | D74 refusals: page not bound to its course, no approved calendar, campus unproved (PR-A A2, A6) |
| 4 | 9 Dec 19:10 | CQU handbook addresses no longer read as Hebrew (rule 162) | CQU captures | 9 pages captured (data agent) | Binding to courses waits for PR-A A2 |
| 5 | 9 Dec 19:04, 19:19 | UniSQ fees and UniSC intakes switched on (D56 path) | 2 university fields | 0 yet | First cycle pending |
| 6 | 9 Dec 19:47 | English admitted without a reporting-year proof (rule 164) | All universities, English | 0 admitted; the year refusal is gone (0 since) | Next refusal: component band minimums not in reader output (IELTS_COMPONENT_MINIMUM_UNPROVED, IELTS_BLOCK_INCOMPLETE; 68 courses in 25 minutes) — PR-B B3, PR-C C8 |
| 7 | 9 Dec 19:55 | Four expansion gates opened (entry.providers +27, course reads +20, Firecrawl targets AU:1, scholarship minimum 1); university colleges targeted 19:50 | 45 of 53 universities for entry tables | 0 entry rows yet | Scheduled readers stay off (D82); on-demand entry-table reads started 20:10 |
| 8 | pending merge | PR-A (A1 to A12) | All universities | — | Merging: dry run passed 20:15; test run in progress. Potential: 1,342 courses without a 2027 fee at 13 providers whose own 2027 list is stored and active, plus 340 at VU, UOW and USC after fees kept as printed |

Measure: `pipeline.d74_row_dispositions` (reason ADMITTED) by field and provider since each change; `catalogue.course_fees` created since; `pipeline.course_offering_holds`; `pipeline.enrichment_flags`.
