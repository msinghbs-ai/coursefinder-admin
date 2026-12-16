# S2-Reader export requests to S1-Build, consolidated for 16 Dec 2026 07:00

**Why this file exists.** S1-Build moved part 2b-2 to 16 Dec 07:00 (S1-BUILD-TO-COORD-S1, 15 Dec 21:15). Its list does **not** include S2-Reader's requests: X1–X4 (asked 18:55), English per-code facts (19:56, 20:14, 20:35) and the base check for the staged `english.tests` rows (21:14). They are gathered here once, with keys in [`S2-READER-EXPORT-REQUEST-KEYS-0700.csv`](S2-READER-EXPORT-REQUEST-KEYS-0700.csv).

**Rules for every item.**
- Derived structured values only. **No page text.** The repository is public.
- Read-only export through the existing rolled-back probe run. S2-Reader has no SQL access.
- **Priority:** A, then B. If 07:00 cannot cover everything, deliver A3 and A2 first, because they gate the `english.tests` save.

| # | Item | Keys | Fields wanted | Used for |
|---|---|---|---|---|
| A3 | `english.tests` base check | 10 staged provider UUIDs | Current `pipeline.reader_rules` rows for field `english` at provider scope (rule key, value, state); global values of the B7 label keys for PTE and TOEFL_IBT, and of `english.ielts_band_group_patterns`, `english.band_list_connectors` and `english.toefl_ibt_range` (S2-English settings A, 23:33) | Base check before S1-Build saves the staged rows (COORD-S1 21:41) |
| A2 | IELTS-band and other-test D74 proof reasons | 37 CRICOS | Latest `fields_v1` evidence ID per course; `d74_english_proofs_pick_v1` reason; for PTE and TOEFL, `d74_english_test_proofs_v1` reason if a provider row exists; `ielts_named_block_v2` `complete` / `reason` | Band-phrase incidence on real pages (#2665, #2693); Platform Admin decision |
| A1 | X1–X4 identity, marker, copy and college | 9 keys, already in [`S2-READER-EXPORT-REQUEST-X1-X4.csv`](S2-READER-EXPORT-REQUEST-X1-X4.csv) | As listed there | Capture-vet identity case (66), Wollongong marker, copy rank, Newcastle college |
| B1 | Stored-copy facts for released English cases | 32 CRICOS (group A of the 38) | Active official link ID; latest stored capture ID and date; whether it is the course page; English rows now (test, overall, bands) | Separate missing input, reader fault and source absent |
| B2 | English rows where nothing was recorded on 14 Dec | 10 CRICOS | Current English rows per test (overall, bands, source, updated) | Route the 10 "unknown" cases |

`121724B` has no course UUID in the GitHub files; please key it by CRICOS.

**Added 15 Dec 23:15 (routed to S2-Reader by Build-Validate and S2-Calendar at 23:05):**

| # | Item | Keys | Fields wanted | Used for |
|---|---|---|---|---|
| C1 | UNSW February intake never proved | 075262B | For each of its stored captures since 2 Dec: capture ID and date; `fields_v1` intake rows (label, date, year, status, reason); the D74 intake proof reason for the February / Term 1 row; the active intake mapping version and its `calendar.periods` keys; the provenance (writer, receipt) of the current "February" row | Separate missing input (page prints no Term 1), reader fault (Term 1 printed, not read) and calendar gap (Term 1 read, no 2027 date) |
| C2 | Monash English never read | 001722B | For each of its 4 stored captures since 9 Nov: capture ID and date; `fields_v1` `ielts` result or reason (`ielts_label_no_score` / `no_ielts_label`); whether the capture is the bound course page and the international view | Separate no English block on the page (source) from a reader miss |

**Added 16 Dec 06:55 (COORD-S1 06:45: CDU 108260E and about 12 more English value conflicts to S2-Reader):**

| # | Item | Keys | Fields wanted | Used for |
|---|---|---|---|---|
| D1 | English value conflicts from the bulk route, 06:21–06:22 | every row with reason "different from the value held" in that window (S1-Build #2991: `bk:5470` CDU 108260E plus at least 12 more, including Newcastle 001131C, 084069F, 001608D, 111380D); the five known codes are in the key CSV | Per row: bulk receipt or `bk` id, course, test; **held value** (overall, four bands, source, writer, date); **new reading** (overall, four bands); proof `source` (block or reader) and which rule supplied the band (global key or provider row); reader build of the held row | Keep, Layer 4 or rule-row decision per row |
| D2 | Newcastle provider English rule values | provider `1822b40a` | The **values** (not only the names) of its provider rows `english.minimum_patterns` and `english.overall_patterns`, with their state and set date | Check whether a provider copy predates the whole-word fix (`20261214233000`) and copies the overall into every band |

## A2b (added 16 Dec 07:57 after scoring A2): does the stored page print English at all?

- **Keys:** the 17 A2 courses whose first failure is `G_NO_ENGLISH_READ_INTL` (international page, reader reads no IELTS), rows `A2b` in `S2-READER-EXPORT-REQUEST-KEYS-0700.csv`. UNE 13, VU 3, La Trobe 1.
- **Per linked evidence ID (from A2), derived values only, no page text:**
  - whole-word counts in the stored text of `IELTS`, `PTE`, `TOEFL`, `OET`, and the phrase `English language`;
  - the count of links whose address contains `english` (a pointer to a central English page), and whether that address is on the university's own host (yes/no);
  - the stored text length in characters.
- **Why:** it separates "the page prints no English block" (source absent on this page; S2-Link or S2-English route to the central page) from "the page prints it and the reader misses it" (a reader case for S2-Build-Reader). VU already names PTE, TOEFL and OET, so the VU result also shows whether save D can help any provider whose page reads as empty.
- **Priority:** after D1 and D2.

## V55 (added 16 Dec 11:55): heading proof for S2-Fee's 55 "unstated audience" fee keys (S2-Fee #3194)

- **Keys:** the 55 CRICOS in `S2-READER-FE6-VIEW-55.csv`, and the evidence IDs and amount-line numbers already in `S1BUILD-EXPORT-FE6-E3-AMOUNT-LINES.csv`.
- **Per amount line (derived values only, no page text):** the nearest preceding marked-up heading on the stored page, classified as `international` / `domestic` / `other` / `none`, with its line number and level. Also whether a heading of the other audience sits between that heading and the line.
- **Per evidence ID:** whether a marked-up heading names international students, and whether one names domestic students.
- **Why:** all 55 pages name "international" somewhere, but no amount line states its audience and no address carries a view. A heading directly above the line is admissible audience proof. A word elsewhere on the page, or a navigation link, is not (#3056: no switch on control text alone).
- **Priority:** after D1 and D2, beside A2b.

## I26 (added 16 Dec 12:15): GOLD2 step 2 and 3 facts for the 26 FE6 identity keys (S2-Link #3199, S2-Fee #3203)

- **Keys:** the 24 step-2 or step-3 candidates in `S2-READER-IDENTITY-26.csv`. The two shared or other-provider pages, 000725G and 016887B, are excluded and stay with S2-Link.
- **Per key, derived values only:**
  - the course's own catalogue course code, and whether the stored text prints it as a whole word, yes or no;
  - the catalogue title, and whether the stored text prints it exactly as the page heading or title, yes or no;
  - how many of the provider's courses share that exact title;
  - whether the stored text prints any other CRICOS code.
- **Why:** none of these documents prints the CRICOS code. GOLD2 then allows the university's own course code (step 2), or an exact unique title (step 3); a partial title goes to Layer 4. A code in the address alone is not proof.
