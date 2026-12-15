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

**How S2-Fee reads Export B:**
- Rows with `year_line_is_whole_year_statement = true` and `lines_between = 0` are restorable by `patterns.fee_year_line` (#2837). S2-Fee then stages one row per provider with those pages as positives.
- Others stay held after slot 1 (a gap, not a wrong value).
- `notice_on_page` counts how often the scoped notice rows (#2821) would act.

## Owner and timing

- Export: S1-Build or Build-Validate (read-only), with the 07:00 export if possible.
- Judgement and staged configuration: S2-Fee.
- Acceptance: S3-Release-QA.
- No capture, paid call or write is needed.
