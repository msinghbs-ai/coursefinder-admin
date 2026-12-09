# v7.2 change impact ledger

**Last updated:** 9 Dec 2026 21:10 AEDT · Kept by COORD at every check-in. One row per change. "Records since" is counted from the live database (project fxcwkweaxjtknorudmwp) from the moment the change went live, inside its scope only. A change with 0 records names what still blocks it.

| # | When (AEDT) | Change | Scope | Records since (21:10) | What still blocks it |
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
| 15 | 9 Dec 20:43 | PR-B merged; its 21 rule values set 21:05 (late: fee-list reads failed 20:43 to 21:05 without them) | Fees, English | 1 English row since PR-A | — |
| 16 | 9 Dec 21:01 | PR-C merged; its 7 rule values set 21:20 (site fingerprints, English observation wording and table headers, scholarship amounts) | All universities | 0 yet | — |
| 17 | 9 Dec 21:12 | 300 "not in the university's own 2027 list" closures reopened (of Flinders' 186: 23 held a 2026 international fee, 5 a 2027 intake) | 300 courses | Re-read after the reader fix | Fee-list reader fix (row 18) |
| 18 | building | One general fee-list reader fix: year and period words from rules, amount in range, stored PDF chosen by type, own course codes, database apply timeout fixed at source, failing rows skipped not fatal, automatic re-try after a rule change | 13 fee lists, 1,344 courses; VU and UOW about 285 | — | PR due about 22:15 |
| 19 | building | Reader fix (approved by name 10 Dec 06:00): fee amounts printed with a space or no-break space are read and proven (`amount_unparsed` when no form reads one); a university's own course data address binds to its course when its mapping declares `page_view` `data_path` | All universities (configuration per university; first: the one whose course pages are drawn in the browser) | 0 yet | Merge and deploy; then the university's mapping version (COORD) |
| 20 | 10 Dec 07:00 (live) | gold1-fix engine (Pilot #2167): D74 pick in under 0.4 s and judged once per inputs; own-site pages only; stuck brain items and timed-out D74 ticks raise alerts and a COORD relay; page re-find checks the link first; stale refusals ignored; calendar recorder takes a named or linked capture; held stages are stalls; entry minimum patterns are reader rules | All universities | First ticks: 14 jobs judged (10 batched, 4 finished), no stall | `d74.intake_lookback_days` back to 7 and reader container redeploy (COORD); `aer.*` rules set 07:05 |

Measure: `pipeline.d74_row_dispositions` (reason ADMITTED) by field and provider since each change; `catalogue.course_fees` created since; `pipeline.course_offering_holds`; `pipeline.enrichment_flags`.

**Where it stands at 20:50.** Live counts, active international courses at Australian universities with an adapter mapping: 5,743 courses hold a 2027 fee and 5,759 a 2027 intake with a start date. No value has been admitted since PR-A went live at 20:16. The biggest single lever is the fee lists (row 8): 1,342 courses at 13 universities, plus about 340 at VU and UOW.

**Controller scope note.** The gap controller also works Canadian and New Zealand courses (about 470 open rows). Australian rows come first by ordering only; no gate stops AU expansion.

**21:10 coverage (the headline from now on).** 11,199 active international courses at Australian universities with an active adapter: 2027 fee 5,413 (48%), 2027 intake with a start date 5,612 (50%), academic entry 5,263 (47%), English 10,205 (91%). Admitted since PR-A went live (20:16): intakes 3, English 1, fees 0.

**Silent exceptions found 21:05.** 1,219 brain work items in state exception since 6 Dec, never delivered to anyone: the brain writes counts into a table that nothing reads or sends. Page moved 371, stalled 334, qualification blocked 328, adapter incomplete 64, plan gate 47, calendar missing 44, fee list 22, hold rate 9. A helper is triaging them and drafting the delivery fix. Biggest single refusal since 20:40: page not bound to its course (419); a binding helper runs one pass per university.
