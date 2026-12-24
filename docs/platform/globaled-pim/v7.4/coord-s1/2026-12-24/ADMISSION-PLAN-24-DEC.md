# Data admission plan from 24 Dec 2026 (COORD-S1)

Basis: MANDATE-V743.md, MANDATE-ONDEMAND-V743.md §0, RECIPE-ADMIT-NOW-FIELD-CONFIG.md "Field expectations" (A: yield first). Platform Admin 24 Dec 18:10: "deliver module and complete coverage … plan data admission … make your own decisions".

## Why Admit now says "unchanged"
Admit now re-reads what the switched-on readers already prove. "Unchanged" means the value was already written. New values come only from removing the reason a course is held: (1) no stored copy of the university's international page, (2) the course bound to the wrong page or by title only, (3) a reader rule that misses what the page prints, (4) an open Layer 4 item, (5) a course the university does not offer for 2027 still counted as a gap.

## The recipe for every university (proven on La Trobe, 24 Dec)
1. Measure (coverage build is now accurate and refreshed within 3 hours).
2. Offering list from the university's own international pages: every course page in its sitemap or course finder, rendered through Firecrawl on demand (on_demand_open_v1 … close), international view.
3. Read all copies in the container (page_text_v1, fields_v1).
4. Bind each course by the CRICOS code the page prints (course_page_rebind_v2 'cricos_code'); title-only bindings are replaced.
5. Admit now; poll to settled.
6. Superseded registrations (own page prints only the current code): stale_twin_hold. Never archive a course still on CRICOS.
7. Courses not in the 2027 offering: listed now; recorded as an outcome once release 162 item 2 is LIVE.
8. Reader-rule gaps: configuration (draft, qualify on page text, switch on), then Admit now again.
9. Layer 4 items that need a curator: listed for the Platform Admin with the exact choice.
10. CLOSED line, lessons, before and after.

## Order (largest gap first, one at a time; Newcastle finishes first as the current university)
| # | University | Active | All three | Fee gap | Start gap |
|---|---|---|---|---|---|
| 0 | Newcastle (in hand) | 247 | | | |
| 1 | Sydney | 649 | 301 | 327 | 297 |
| 2 | Flinders | 478 | 170 | 175 | 299 |
| 3 | Adelaide | 499 | 203 | 290 | 275 |
| 4 | Melbourne | 440 | 159 | 119 | 280 |
| 5 | Swinburne | 407 | 152 | 230 | 221 |
| 6 | UNSW | 515 | 280 | 234 | 98 |
| 7 | RMIT | 471 | 238 | 121 | 229 |
| 8 | Monash | 528 | 306 | 186 | 216 |
| 9 | Curtin | 366 | 160 | 96 | 195 |
| 10 | UWA | 325 | 123 | 80 | 202 |
Then Macquarie, Western Sydney (after the reader confirm), Victoria, Tasmania, Canberra, QUT, UTS, Federation, Southern Cross; then the providers with 0 complete (Torrens, Bond, Edith Cowan, CQUniversity, Notre Dame: fees missing because only 2026 fees are published, or undated intakes).
Figures: pipeline.course_attribute_coverage, 24 Dec 18:15.

## Build items that raise coverage (S1-Build)
- Release 160 (P0): robots check on cross-host redirects during capture.
- Release 162: phase 4 reports readable in the repo and database; "not in the 2027 offering" outcome.
- Reader build a54dd9609ff0 (page fees with the year fee list; Western Sydney and later universities): deploy and canary held for the Platform Admin's own line; confirm is his.
