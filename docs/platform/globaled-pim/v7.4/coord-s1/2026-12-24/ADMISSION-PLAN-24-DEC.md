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

## Track 2: India and Nepal academic entry (AER), checked live 24 Dec 2026 19:55 (Platform Admin 19:45: "Test cases aer for india and Nepal are they sorted across all unis?")
**Not sorted.** Active country rows (catalogue.provider_entry_matrix, status active) across 42 Australian universities with 40 or more international courses:
- **No India and no Nepal rows (22):** AUC, Bond, Charles Sturt, Deakin, Edith Cowan, Excelsia, Griffith, James Cook, La Trobe, Monash, Murdoch, QUT, SAE, Southern Cross, Melbourne, Newcastle, Notre Dame, UWA, Torrens, UNE, UniSQ, Sunshine Coast.
- **India only, no Nepal (7):** ANU 22, Charles Darwin 1, Swinburne 3, UQ 91, Sydney 267, Canberra 9, UNSW 128.
- **Both, thin (13):** Adelaide, ACU, CQUniversity, Curtin, Federation, Flinders, Macquarie, RMIT, Tasmania, UTS, Wollongong, Victoria University, Western Sydney.

**Why, per cause:**
1. **Read and waiting for a person** (AER admission is the Platform Admin's, decision A3, unless a university's `aer.layer4_decider` rule is `native_rules`): proposed India/Nepal rows at ANU (20 IN), Charles Sturt (16 IN, 3 NP: the test-case university), ACU (14/3), UWA (8), Swinburne (7), Macquarie (6/3), Canberra (6/12), Adelaide (2). Machine check of all 112 pending table items: 45 "change to an admitted table" (person), 42 "read cannot be shown complete" (mostly colleges), 19 "every row fails a row rule", 1 Monash source on the wrong host (a research-degree handbook page on monash.edu.au; the official host is monash.edu). None passes the machine rule today.
2. **Source read, no India or Nepal rows:** the registered page is a general page that links to per-country pages or PDFs (Newcastle "the university in your country", UNE `/psc/yr12eq/india`, Melbourne "recognised VCE equivalents", Deakin and QUT PDFs, Monash course pages). The country pages themselves were never captured.
3. **No usable source:** Monash (wrong host), Murdoch and UWA (course pages only, inactive).

**What COORD-S1 does, one university at a time, test-case universities first (Charles Sturt, Victoria University, CQUniversity, Federation; then the Go8 and the rest of the 22):**
1. Find on the university's own site the page or PDF that states the India and the Nepal requirement (per-country page, country PDF, accordion entry).
2. Capture it through Firecrawl on demand (paced), register it as the university's matrix source (`entry_matrix_sources`, own host), and re-read it (`admin_entry_matrix_reread`), so the AER v2 readers (HTML_TABLE, HTML_ACCORDION, PDF_TABLE; pre-authorised) propose complete India and Nepal rows.
3. Check each proposed row against the page (board, minimum, scale, level) and fix row rules by configuration where a row fails.
4. List the complete tables waiting in Layer 4 for the Platform Admin, one line per university, with the exact choice.
