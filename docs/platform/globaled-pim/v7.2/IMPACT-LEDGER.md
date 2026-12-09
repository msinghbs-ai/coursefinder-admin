# v7.2 change impact ledger

**Last updated:** 9 Dec 2026 20:50 AEDT · Kept by COORD at every check-in. One row per change. "Records since" is counted from the live database (project fxcwkweaxjtknorudmwp) from the moment the change went live, inside its scope only. A change with 0 records names what still blocks it.

| # | When (AEDT) | Change | Scope | Records since (20:50) | What still blocks it |
|---|---|---|---|---|---|
| 1 | 9 Dec 17:40 | CQU 2027 international guide and CSU 2027 fee list switched on (registrations activated, CQU course-code rule 161) | CQU, CSU fees | 0 fees | The governed fee-list step opens work only for four providers written in engine code until PR-A A9 is live |
| 2 | 9 Dec 17:45 | CSU Graduate Diplomas restored to international from CSU's own 2027 fee list | 3 courses | 3 courses restored | — |
| 3 | 9 Dec 18:35 | 1,812 stored-but-unread course pages read ($0) | 41 universities, fees, intakes, English | 7 intake rows (Newcastle 6, UQ 1) | D74 refusals: page not bound to its course, no approved calendar, campus unproved (PR-A A2, A6) |
| 4 | 9 Dec 19:10 | CQU handbook addresses no longer read as Hebrew (rule 162) | CQU captures | 9 pages captured (data agent) | Binding to courses waits for PR-A A2 |
| 5 | 9 Dec 19:04, 19:19 | UniSQ fees and UniSC intakes switched on (D56 path) | 2 university fields | 0 yet | First cycle pending |
| 6 | 9 Dec 19:47 | English admitted without a reporting-year proof (rule 164) | All universities, English | 0 admitted; the year refusal is gone (0 since) | Next refusal: component band minimums not in reader output (IELTS_COMPONENT_MINIMUM_UNPROVED, IELTS_BLOCK_INCOMPLETE; 68 courses in 25 minutes) — PR-B B3, PR-C C8 |
| 7 | 9 Dec 19:55 | Four expansion gates opened (entry.providers +27, course reads +20, Firecrawl targets AU:1, scholarship minimum 1); university colleges targeted 19:50 | 45 of 53 universities for entry tables | 0 entry rows yet | Scheduled readers stay off (D82); on-demand entry-table reads started 20:10 |
| 8 | 9 Dec 20:16 | PR-A (A1 to A12) merged and deployed (live head 20261214012300) | All universities | 0 admitted in 34 minutes. Opened 17 fee-list gaps at 13 universities (1,342 courses lacking a 2027 fee) | Fee-list gaps: 3 stop at once with no list chosen (ACU, WSU); the rest wait on a year-context read. A fee-list agent is on it (20:50). Intakes: 384 refusals for page not bound to course, 306 already filled |
| 9 | 9 Dec 20:40 | Gap controller priorities: nursing and diploma courses; India and Nepal entry | Gap controller, all countries | Ordering only | — |
| 10 | 9 Dec 20:40 | Year refusals re-read instead of closed (TARGET_YEAR_UNPROVED, REPORTING_YEAR_PAGE_UNPROVED → queue_read); 70 closed rows reopened | 70 AU courses | Next controller run 20:46 | — |
| 11 | 9 Dec 20:40 | Fee ranges per semester, session and trimester (84 settings, annual range ÷ 2 or ÷ 3; fees kept as printed) | All universities, fees | 0 yet | Waits on rows 8 and 12 |
| 12 | 9 Dec 20:40 | VU and UOW 2027 international lists switched on (kept as printed, A5) | VU, UOW fees (about 340 courses) | 0 yet | Next fee-list cohort pass |
| 13 | 9 Dec 20:45 | CQU fee table read with named columns (PDF prints no header row, A3); reader container redeployed | CQU fees (106 courses lacking) | 0 yet | Same as row 8 |
| 14 | 9 Dec 20:46 | PR-B labelled for live dry run and auto-merge (all six migrations rehearsed one by one) | Fee amount forms, English bands, Layer 4 field map, fee-list sources, English test names | — | Merging |

Measure: `pipeline.d74_row_dispositions` (reason ADMITTED) by field and provider since each change; `catalogue.course_fees` created since; `pipeline.course_offering_holds`; `pipeline.enrichment_flags`.

**Where it stands at 20:50.** Live counts, active international courses at Australian universities with an adapter mapping: 5,743 courses hold a 2027 fee and 5,759 a 2027 intake with a start date. No value has been admitted since PR-A went live at 20:16. The biggest single lever is the fee lists (row 8): 1,342 courses at 13 universities, plus about 340 at VU and UOW.

**Controller scope note.** The gap controller also works Canadian and New Zealand courses (about 470 open rows). Australian rows come first by ordering only; no gate stops AU expansion.
