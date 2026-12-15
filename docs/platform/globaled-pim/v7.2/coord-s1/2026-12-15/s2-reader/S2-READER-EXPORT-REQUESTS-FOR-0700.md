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
