# Untether phase 4: difference report (S1-Build; COORD-S1 release 154 D6 step 3)

For COORD-S1's review; SS-Programme-Control accepts gate C. Each difference is classed (a) configuration gap, (b) old code wrong (any live value change goes to Layer 4), (c) design cannot express it. The machine only pre-classes (`match`, `config_gap` = (a) candidate, `review` = (a) or (b), `run_fault` = the run itself is wrong; gate C cannot pass while one remains). Class (c) is the reviewer's call and goes to the Platform Admin as one line.

## Run 1: pin 19702b71…63af (every harness but fee_schedule_block), 24 Dec 2026

Untether equivalence run **51474204689** on Pilot main ac04a8cc, mode run, pin_run_id 51462485787 (pin `19702b7175592a7bc022532d6de95323e09a66cd7feab521f6a4e38c8ae263af`, set `d0ce090b…350b`: 15,228 pins, 10,610 copies, central term 1 of 1), drafted configuration 12, 13, 14, 21. Started 11:34, ended 12:35 AEDT (about 61 minutes). Read-only: nothing written, captured or spent. It passed every gate (set, overlay, month keys, every case set and manifest equal to the pin), so every row below was compared on the pinned bytes. Exit 1 because run faults remain (by design).

| Harness | Match | Config gap (a?) | Review (a or b) | Run fault |
|---|---:|---:|---:|---:|
| term_date_join | 397 | 0 | 0 | 0 |
| term_row_deadline | 763 | 0 | 13 | 0 |
| central_deadline_join | 1 | 0 | 0 | 0 |
| accordion | 0 | 1,896 | 0 | 0 |
| labelled_value | 0 configured cases | | | |
| list | 6,345 | 0 | 1,211 | 0 |
| table | 0 configured cases | | | |
| band_ladder.english | 7,723 | 0 | 1 | 3 |
| band_ladder.aer | 7,710 | 0 | 14 | 3 |
| official_link_identity | 1,426 | 0 | 33 | 0 |
| pdf_cell_grid | 9 | 0 | 0 | 0 |
| stored_bytes | 0 | 0 | 0 | 166 |
| **Total** | **24,374** | **1,896** | **1,272** | **172** |

Gate C on this run: partial (fee_schedule_block was not yet wired; 166 stored copies unreadable or not the signed bytes; 1,096 copies without a page text reading for the term harnesses).

**What can be read already, before the rows are classed:**
- **accordion: every one of its 1,896 cases (12 providers) is a configuration refusal.** The operation refuses for a rule key or value on every page, so this is one systematic (a) candidate, not 1,896 separate ones. Which key and refusal it is comes with the grouped rows (below).
- **list: 1,211 of 7,556 (16%) differ** from today's reader; review (a or b).
- term_row_deadline 13, band ladder 15, official_link_identity 33: small review sets.
- **Run faults: the 166 stored copies** (the 165 Markdown copies of record §17 and PDF copies) and 3 band ladder rows per field. The exact list goes to `PHASE4-BYTE-FAULTS.md` for COORD-S1 to capture again (D3).

**Why the rows are not classed here yet:** the run's row-level report (DIFFERENCE-REPORT.json) is in the run artifact, and the artifact host is not reachable from S1-Build's sessions (the run log is). The runner now prints the differences grouped by harness, class, refusal, the harness's own class and the note's kind, with counts and sample evidence ids, and no page text, values or addresses (Untether-Equivalence follow-up PR). Run 2 below, on the pin with fee_schedule_block, carries that table, and the classes (a), (b) and (c) are written against it.

## Run 2: pin eed8ff0b…faa4 (every harness wired), 24 Dec 2026

Untether equivalence run **51489306596** on Pilot main e3d7a4d4, mode run, pin_run_id 51484788748 (pin `eed8ff0b44fde2171d7a8d428bc02b3769b28b2670c481f06ad9273a2dafb4aa`, set `484a736a…f0cb`: 15,228 pins, 10,610 copies, central term 1 of 1, fee schedule 22 copies for 25 registrations), drafted configuration 1 to 14 and 21. Started 13:12, ended 13:52 AEDT (about 40 minutes). Read-only. Every gate passed. Run 1's rows are unchanged in run 2 (same pin content for those harnesses); fee_schedule_block is new.

| Harness | Match | Config gap (a?) | Review (a or b) | Run fault |
|---|---:|---:|---:|---:|
| term_date_join | 397 | 0 | 0 | 0 |
| term_row_deadline | 763 | 0 | 13 | 0 |
| central_deadline_join | 1 | 0 | 0 | 0 |
| accordion | 0 | 1,896 | 0 | 0 |
| labelled_value | 0 configured cases | | | |
| list | 6,345 | 0 | 1,211 | 0 |
| table | 0 configured cases | | | |
| band_ladder.english | 7,723 | 0 | 1 | 3 |
| band_ladder.aer | 7,710 | 0 | 14 | 3 |
| official_link_identity | 1,426 | 0 | 33 | 0 |
| pdf_cell_grid | 9 | 0 | 0 | 0 |
| fee_schedule_block | 14 | 0 | 5 | 6 |
| stored_bytes | 0 | 0 | 0 | 166 |
| **Total** | **24,388** | **1,896** | **1,277** | **178** |

### Classes, group by group (from the run's grouped table; no page text, values or addresses)

| Harness | Rows | What the run says | Class (S1-Build's reading; COORD-S1 decides) |
|---|---:|---|---|
| accordion | 1,896 (12 providers) | Every case `RULE_VALUE_INVALID` on `aer.heading_sections` | **Harness refusal, fixed by release 157** (one row, not split, per release 157 §4). Pilot PR open; classed on the re-pin after the recapture line |
| list | 1,124 (10 providers) | A difference with no harness note (the reading differs from today's without a typed reason) | **Not classed yet**: the grouped table cannot tell (a) from (b) for rows without a note. Next step: the group table also carries each row's equal, backed and re-sliced flags and the differing field, so the reviewer can split them |
| list | 84 (5 providers) | Harness note "award … is not this item's words" (an award the operation reads is not in the item it names) | (b) candidate: today's list reader attaches an award to the wrong item; the operation keeps it with its own item. No live write here; any live change goes to Layer 4 |
| list | 3 (3 providers) | Harness class **a**: `nested_item_today_merged` (today merges a nested item into its parent) | (a), as the harness already classes it |
| official_link_identity | 33 (8 providers) | A difference with no harness note | Not classed yet (as list 1,124) |
| term_row_deadline | 13 (2 providers) | A difference with no harness note | Not classed yet (as list 1,124) |
| band_ladder.aer | 14 (1 provider) | "unclassified difference at t#:#:#" (the cell positions that differ) | Not classed yet: one university's board tables; cell-by-cell differences without a typed reason |
| band_ladder.english | 1 | Harness class **b**: `number_with_words_today_unread` (a score written with words that today's reader leaves unread) | (b), as the harness classes it |
| band_ladder.english / .aer | 3 + 3 (1 provider) | `TOO_LARGE` (run fault) | Run fault: three stored pages of one university are larger than the operation's byte allowance. Gate C needs them resolved: the allowance is a setting the caller sends, or the pages are captured in a smaller form; COORD-S1 decides |
| fee_schedule_block | 4 (4 providers) | Qualifying with a typed class (`CLASSIFIED`: today keeps a row the operation excludes with a typed reason, or the operation keeps a row today held as differing) | (b) candidate per row, as the fee harness types them (EXCLUDED:<reason> or SCOPE_BEFORE_CONFLICT) |
| fee_schedule_block | 1 | `UNBACKED_VALUES` with the readings equal | (b)/(review): the answer has a value without its proof span; not qualifying until backed |
| fee_schedule_block | 2 | `FEE_SCHEDULE_COPY_MISSING` (run fault) | Recapture (release 156 item 2) |
| fee_schedule_block | 4 | `FEE_SCHEDULE_FORMAT_UNREADABLE` (run fault): 3 stored as HTML, 1 as JSON, all registered PDFs | Recapture of the files' own PDF bytes (`PHASE4-BYTE-FAULTS.md`, release 156 item 3) |
| stored_bytes | 166 | 165 Markdown rows with no stored object; 1 PDF the extraction cannot read | Recapture (release 156 item 2; `PHASE4-BYTE-FAULTS.md`) |

**Class (c) (design cannot express it): none proposed by S1-Build on this run.** Every refusal found so far is either the new operation being narrower than the registered configuration (accordion, fixed by release 157), a capture fault (stored bytes, fee copies), or a size allowance (TOO_LARGE).

**Gate C on run 2:** not ready (178 run faults; 1,896 accordion refusals until release 157 is in a pin). After COORD-S1's recapture line: move the cutoff once, re-pin once (with release 157), run phase 4 again; then the not-yet-classed groups are split with the row flags.

## Run 3: pin a027dbbd…d054 (every harness wired, release 157 accordion grammar, release 154 D6 difference shapes), 24 Dec 2026

Untether equivalence run **51528167685** on Pilot main b52129c0, mode run, pin_run_id 51525389301 (pin `a027dbbd1d97eb6d45ba52953e19f57c201012d224aca3254e9aa2c40f26d054`, set `6a0dbd1b…a177` at the unchanged cutoff `2026-12-24T04:25:00Z`: 15,228 pins, 10,610 copies, central term 1 of 1, fee schedule 22 copies for 25 registrations), drafted configuration 1 to 14 and 21. Started 17:37, ended 18:12 AEDT (about 35 minutes). Read-only. Release 159 item 1: the 166 stored-copy faults and the 6 fee faults are kept as run faults (not classed, excluded or filled).

| Harness | Match | Config gap (a?) | Review (a or b) | Run fault |
|---|---:|---:|---:|---:|
| term_date_join | 400 | 0 | 0 | 0 |
| term_row_deadline | 763 | 0 | 13 | 0 |
| central_deadline_join | 1 | 0 | 0 | 0 |
| accordion | 575 | 0 | 1,321 | 0 |
| labelled_value | 0 configured cases | | | |
| list | 6,344 | 0 | 1,212 | 0 |
| table | 0 configured cases | | | |
| band_ladder.english | 7,723 | 0 | 1 | 3 |
| band_ladder.aer | 7,710 | 0 | 14 | 3 |
| official_link_identity | 1,426 | 0 | 33 | 0 |
| pdf_cell_grid | 9 | 0 | 0 | 0 |
| fee_schedule_block | 14 | 0 | 5 | 6 |
| stored_bytes | 0 | 0 | 0 | 166 |
| **Total** | **24,965** | **0** | **2,599** | **178** |

Against run 2: the 1,896 accordion refusals are gone (release 157): 575 now match and 1,321 are differences the harness classes. Match +577. No configuration refusal remains anywhere.

### Classes, group by group (from the run's grouped table with the difference shapes; no page text, values or addresses)

"Flags" are the shape #2523 prints: whether the two readings are equal, whether the answer is backed (every value has its proof span), and whether every span re-slices from the stored bytes to its printed words. A row is a match only when all three hold.

| Harness | Rows (providers) | Shape and note | Class (S1-Build's reading; COORD-S1 decides) |
|---|---:|---|---|
| list | **1,125 (10)** | **equal yes, backed yes, re-sliced no**; no note | **Not a reading difference.** The values are the same as today's and every value has a span, but the spans do not re-slice from the stored bytes to their printed words. This is a proof-span fault in the list operation's answer or in the harness's slice of HTML (printed text against source offsets), not (a), (b) or (c). It is generic engine work under Untether-Equivalence: find why the offsets miss on these 10 universities' pages, fix the side that is wrong, re-run. Until then these rows cannot count as matches for gate C. These are the run 2 "noteless" list rows (1,124 then). |
| accordion | 1,287 (11) | harness class a `aria_panel_today_unread`; equal no, backed yes, re-sliced yes | The operation reads ARIA panels; today's reader reads only `<details>`. Harness class (a) (C1 reads a section today skips). Programme class: **(b) candidate** (today's reader misses those sections); a live value change from it goes to Layer 4 |
| accordion | 34 (1) | same note; **re-sliced no** | As above for the class, but the spans do not re-slice: the same proof-span item as the list rows |
| list | 84 (5) | award "…" is not this item's words (one to three per row) | (b) candidate (unchanged from run 2): today attaches an award to the wrong item |
| list | 3 (3) | harness class a `nested_item_today_merged` (one also with an award note) | (a)/(b) as run 2: today merges a nested item into its parent |
| official_link_identity | 19 (1) | fields: reason; today IDENTITY_UNPROVED, C1 LINK_NOT_COURSE_PAGE | Both refuse; only the reason differs. No value at stake: explained (C1 refuses earlier, at the page kind) |
| official_link_identity | 5 (3) | fields: reason, url; today LINK_DATA_COPY_NO_TEMPLATE, C1 LINK_NOT_COURSE_PAGE | Both refuse; reason only. Explained |
| official_link_identity | 1 (1) | fields: reason, url; today LINK_OLD_YEAR, C1 OWNERSHIP_FACTS_INCOMPLETE | Both refuse; reason only. Explained |
| official_link_identity | 5 (1) | fields: basis, reason, url; today admits LINK_QUERY_PAGE by exact title, C1 refuses OWNERSHIP_FACTS_INCOMPLETE | **(a) candidate**: the draft lacks the ownership facts that let C1 accept this university's query pages; today admits them. Fix the draft (or confirm C1's refusal as (b)) |
| official_link_identity | 2 (1 each) | fields: basis, reason; today ROW_VERIFIED by exact title, or IDENTITY_UNPROVED; C1 cricos_code | **(b) candidate**: C1 proves the page by its CRICOS code where today used the title or could not prove it; GOLD2 order prefers the code |
| official_link_identity | 1 (1) | fields: basis; both LINK_NOT_PAGE_OF_RECORD, today by exact title, C1 by cricos_code | Both refuse; only the identity basis of the refusal differs. Explained |
| term_row_deadline | 13 (1) | fields: hold; today no_scope (9) or no_rows (4), C1 term_label_unsupported | Both hold; no value written either way. The reason differs: C1 names a term label its draft does not cover. **(a) candidate** (a term label missing from the draft) |
| band_ladder.aer | 14 (1) | unclassified cell differences (t#:#:# positions) | Not classed: one university's board tables; cell-by-cell with no typed reason. Needs the row-level report or a typed note |
| band_ladder.english | 1 | harness class b `number_with_words_today_unread` | (b), as the harness classes it |
| band_ladder.english / .aer | 3 + 3 (1) | `TOO_LARGE` (run fault) | Unchanged from run 2: three stored pages above the operation's byte allowance. Gate C needs them resolved: the allowance as a setting the caller sends, or the pages captured smaller; COORD-S1 decides |
| fee_schedule_block | 4 (4) | `CLASSIFIED` | (b) candidates per row, as the fee harness types them |
| fee_schedule_block | 1 | `EQUAL` with `UNBACKED_VALUES` | Readings equal, a value without its span: not a match until backed |
| fee_schedule_block | 6 | 2 `FEE_SCHEDULE_COPY_MISSING`, 4 `FEE_SCHEDULE_FORMAT_UNREADABLE` (3 HTML, 1 JSON) | Kept as run faults (release 159 item 1) |
| stored_bytes | 166 | 165 `STORED_COPY_UNREADABLE`, 1 `PDF_PAGES_UNREADABLE` | Kept as run faults; Pilot #2526 (LIVE 17:47) lets the registered apply move them, then run 4 |

**Class (c): none proposed on this run.**

**Gate C on run 3: not ready.** It needs: (1) zero run faults: the 166 stored-copy faults move once COORD-S1 runs the registered lists through #2526 (25 `total` rows will not move, see `RELEASE-148-ITEM4-PHASE4-READY.md` §25), the 6 fee faults, and the 6 TOO_LARGE pages; (2) the 1,159 rows whose spans do not re-slice (1,125 list, 34 accordion) explained or fixed: S1-Build proposes it as the next Untether-Equivalence item; (3) COORD-S1's decision on the (a) candidates (5 link rows, 13 term rows) and acceptance of the (b) candidates.

## Run 4: pin 0f1ed449…4c3b (cutoff 07:30:00Z, after #2526 to #2536), 25 Dec 2026

Untether equivalence run **51626599121** on Pilot main 0a71a8b0, mode run, pin_run_id 51621491199 (pin `0f1ed4499ce079724ff419869d8bd63ab1263ce62d833be1b59304bcd2ec4c3b`, set `627c8821…6303` at the cutoff `2026-12-24T07:30:00Z` (release 163): 15,228 pins, **10,421 copies**, central term 1 of 1, fee schedule 22 copies for 25 registrations), drafted configuration 1 to 14 and 21. Started 03:38, ended 04:33 AEDT (about 55 minutes). Read-only; its 27,297 case rows are in `pipeline.untether_phase4_run_cases` and the full report is `PHASE4-RUN-51626599121.md`. A first run 4 (51617829881, pin `9c858cce…60d2` over set `711acd6a…a1d5`) stopped NOT_RUN: COORD-S1's Admit now `63a14ae8` rewrote 21 Adelaide course links at 15:30Z after the pin read the set (release 182 §1).

| Harness | Cases | Match | Config gap (a?) | Review (a or b) | Run fault |
|---|---:|---:|---:|---:|---:|
| term_date_join | 284 | 284 | 0 | 0 | 0 |
| term_row_deadline | 776 | 763 | 0 | 13 | 0 |
| central_deadline_join | 1 | 1 | 0 | 0 | 0 |
| accordion | 1,840 | 517 | 0 | 1,323 | 0 |
| labelled_value | 0 configured | | | | |
| list | 7,500 | 7,413 | 0 | 87 | 0 |
| table | 0 configured | | | | |
| band_ladder.english | 7,671 | 7,667 | 0 | 1 | 3 |
| band_ladder.aer | 7,671 | 7,654 | 0 | 14 | 3 |
| official_link_identity | 1,487 | 1,452 | 0 | 35 | 0 |
| pdf_cell_grid | 10 | 10 | 0 | 0 | 0 |
| fee_schedule_block | 19 cases + 6 registration faults | 14 | 0 | 5 | 6 |
| stored_bytes | 32 copies | 0 | 0 | 0 | 32 |
| **Total** | **27,297** | **25,775** | **0** | **1,478** | **44** |

Against run 3: match +810, review −1,121, run faults −134. The 1,120 list rows and the 34 accordion rows whose spans did not re-slice under the harness's old regex slice now re-slice under the operation's tag boundary (#2529, release 163 §3) and count as matches. The stored-copy faults fell from 166 to 32 (COORD-S1's registered fee list apply through #2526). Case counts moved with the set (10,610 to 10,421 copies at the later cutoff; term_date_join 400 to 284).

### Classes, group by group (no page text, values or addresses)

| Harness | Rows (providers) | Shape and note | Class (S1-Build's reading; COORD-S1 decides) |
|---|---:|---|---|
| accordion | 1,323 (11) | harness class a `aria_panel_today_unread`; equal no, backed yes, re-sliced yes | As run 3: **(b) candidate** (today's reader reads only `<details>`); a live value change from it goes to Layer 4 |
| list | 84 (5) | award "…" is not this item's words (one to three per row) | (b) candidate, unchanged |
| list | 3 (3) | `nested_item_today_merged` (one with an award note) | (a)/(b) as before |
| official_link_identity | 17 (1) | reason; today IDENTITY_UNPROVED, C1 LINK_NOT_COURSE_PAGE | Both refuse; reason only. Explained |
| official_link_identity | 9 (4) | reason, url; today LINK_DATA_COPY_NO_TEMPLATE, C1 LINK_NOT_COURSE_PAGE | Both refuse; reason only. Explained (was 5 on 3 providers) |
| official_link_identity | 1 (1) | reason, url; today LINK_OLD_YEAR, C1 OWNERSHIP_FACTS_INCOMPLETE | Both refuse; reason only. Explained |
| official_link_identity | 5 (1) | basis, reason, url; today admits LINK_QUERY_PAGE by exact title, C1 refuses OWNERSHIP_FACTS_INCOMPLETE | **(a) candidate**, unchanged |
| official_link_identity | 2 (1 each) | basis, reason; today ROW_VERIFIED by exact title or IDENTITY_UNPROVED, C1 cricos_code | **(b) candidate**, unchanged (GOLD2 order prefers the code) |
| official_link_identity | 1 (1) | basis; both LINK_NOT_PAGE_OF_RECORD | Explained |
| term_row_deadline | 13 (1) | hold; today no_scope (9) or no_rows (4), C1 term_label_unsupported | **(a) candidate**, unchanged |
| band_ladder.aer | 14 (1) | unclassified cell differences | Not classed, unchanged: one university's board tables |
| band_ladder.english | 1 | harness class b `number_with_words_today_unread` | (b) |
| band_ladder.english / .aer | 3 + 3 (1) | `TOO_LARGE` (run fault) | Unchanged: three stored pages above the operation's byte allowance; COORD-S1 decides (allowance as a caller setting, or smaller captures) |
| fee_schedule_block | 4 (4) | `CLASSIFIED` | (b) candidates per row |
| fee_schedule_block | 1 | `EQUAL` with `UNBACKED_VALUES` | Not a match until backed |
| fee_schedule_block | 6 | 2 `FEE_SCHEDULE_COPY_MISSING`, 4 `FEE_SCHEDULE_FORMAT_UNREADABLE` (3 HTML, 1 JSON) | Kept as run faults (release 159 item 1) |
| stored_bytes | 32 | 31 `STORED_COPY_UNREADABLE` (Markdown, no bucket object: Swinburne 19, Flinders 4, Newcastle 4, Western Sydney 4), 1 `PDF_PAGES_UNREADABLE` (Charles Sturt) | Kept as run faults; ids listed in `PHASE4-RUN-51626599121.md` for COORD-S1 to capture again (release 182 §5) |

C1 `marker_lines`: carried as a known difference open against gate C (release 173 §2); the grouped table names no row by it.

**Class (c): none proposed on this run.**

**Gate C on run 4: not ready.** It needs (1) zero run faults: the 32 stored-copy faults (COORD-S1 capture), the 6 fee faults, the 6 TOO_LARGE pages; (2) the 961 pinned copies with no page text reading (the run reports them; the pin does not compare them); (3) COORD-S1's decision on the (a) candidates (5 link rows, 13 term rows) and acceptance of the (b) candidates (1,323 accordion, 84 list award, 2 link, 1 band, 4 fee); (4) the 14 unclassified board rows and the 1 unbacked fee row explained. The re-slice item of run 3 is closed.
