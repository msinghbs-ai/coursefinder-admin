# F-LA1 (Newcastle lookahead) and year-line restoration: derived layout facts needed

PC-V74-PARALLEL-01 · S2-Fee · 16 Dec 2026. Records only. The public repository holds **derived values only**, no page text beyond one line of at most 300 characters.

## Why

| Item | Source | What S2-Fee must judge |
|---|---|---|
| **F-LA1** | COORD-S1 01:21 | Newcastle's fee pattern takes the target year from a following "Next start date" line, not from a year printed for the fee. Could a **current-year** fee beside a **next-year** start date be read as next year's fee? |
| **Year-line restoration** | COORD-S1 00:41 item 3; S2-Build-Reader #2837 (`patterns.fee_year_line`) | Which of the six providers' stored layouts put the year on its own line under the amount (restorable), and which put it elsewhere |

S2-Fee cannot read stored pages from this lane. The owner of read-only access exports the facts below.

## Export A: Newcastle (one row per sampled course, at least 20, spread across levels)

| Column | Meaning |
|---|---|
| `cricos`, `evidence_id`, `sha256` | identity of the stored own international page |
| `fee_line` | the line holding the amount (≤ 300 characters) |
| `fee_year_printed` | any year printed in or beside the fee line (empty if none) |
| `next_start_line` | the "Next start date" line used by the lookahead (≤ 300 characters) |
| `start_year` | the year in that line |
| `chars_between` | characters between the amount and the start line |
| `other_fee_years_on_page` | other fee years printed on the page (e.g. "2026 fees", "2027 fees"), as a list |

**How S2-Fee reads Export A:**
- `fee_year_printed` empty and `start_year` = target year, with no other fee year on the page, is consistent with the current mapping.
- **Risk:** any row where `fee_year_printed` or `other_fee_years_on_page` names a year other than `start_year`. That row is a current-year fee beside a next-year start. If any exist, S2-Fee stages a Newcastle mapping correction that names the fee's own year, with those rows as negatives. The save waits for slot 1 isolation and a named operator.

## Export B: the six later-line providers (RMIT, USC, Griffith, JCU, USQ, USQ Sydney)

Sample at least 10 stored own international pages per provider.

| Column | Meaning |
|---|---|
| `provider`, `cricos`, `evidence_id`, `sha256` | identity |
| `amount_line` | the line with the amount (≤ 300 characters) |
| `year_line` | the first line after it that prints the target year (≤ 300 characters) |
| `year_line_is_whole_year_statement` | true if that line only states the year of the fee above (e.g. "Indicative 2027"), false otherwise |
| `lines_between` | lines between the amount and the year line |
| `notice_on_page` | true if any "fees for {year} not yet published" style notice appears anywhere on the page |
| `held_now` | the reader's current result at #2266 `e745b5224` for this page (read or held, with reason) |
| `figures_in_fee_row` | number of money figures in the fee's own row |
| `figure_after_year_line` | true if another money figure (for example an amenities fee) follows the year line before `fee_block_end` |

**How S2-Fee reads Export B:**
- **Restorable by `patterns.fee_year_line` (#2837) only when all hold:** `held_now` is held, `year_line_is_whole_year_statement = true`, `figures_in_fee_row = 1`, `figure_after_year_line = false`, and the year line is not a notice (judged by a person). This is corrected per S2-Build-Reader #2844: a same-year heading is already read, a second figure in the row or after the year line is still held, and one plain line between can still be read. S2-Fee then stages one row per provider with those pages as positives.
- **Tool:** S2-Build-Reader's `year-line-layout-export.mjs` (md5 `e26c83a4…`) produces these columns from the reader itself and may be used by the export owner.
- Others stay held after slot 1 (a gap, not a wrong value).
- `notice_on_page` counts how often the scoped notice rows (#2821) would act.

## Update 16 Dec 01:43

- **Newcastle:** S1-Build #2848 found version 49 has one `year_context` rule, a dated start-date line. A "fees will be published later" notice cannot match either year source. F-LA1 is now only the semantic risk of a current-year fee beside a next-year start date, and Export A still decides it.
- **Export B:** three columns were added (above), per S2-Build-Reader #2844.

## Owner and timing

- Export: S1-Build or Build-Validate (read-only), with the 07:00 export if possible.
- Judgement and staged configuration: S2-Fee.
- Acceptance: S3-Release-QA.
- No capture, paid call or write is needed.
