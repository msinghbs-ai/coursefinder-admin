# N6 · Canada · international academic entry text

S4-FieldConfig · 02 Jan 2027 16:22:16 AEDT · claim #9114 verified on main before work · release 708/713

## Outcome

All four provider cells are **blocked**. No setting draft was saved because no safe, identity-backed international entry section passed the stored-page diagnostics. All four settings remain OFF. The named course cases are handed to **COORD-S1 → S2-Acceptance** in [S4-CANADA-ENTRY-N6-CASES.csv](S4-CANADA-ENTRY-N6-CASES.csv).

| Provider | Active courses | Active open to international | Stored page reads | Successful | Locator result | Outcome |
|---|---:|---:|---:|---:|---|---|
| Durham College | 144 | 144 | 138 | 138/138 | 134 block over max, 4 heading inside block, 6 without tested copy | blocked |
| Simon Fraser University (SFU) | 208 | 208 | 154 | 154/154 | 96 heading inside block, 45 no start, 7 audience unmarked, 3 non-unique starts, 1 block not closed, 1 no clause, 1 clause with refused identity, 54 without tested copy | blocked |
| University of Calgary | 179 | 179 | 29 | 29/29 | 15 heading inside block, 13 no start, 1 block over max, 150 without tested copy | blocked |
| Carleton University | 131 | 0 | 0 | no job | 131 active rows have `open_to_international IS NULL` | blocked |
| **Total** | **662** | **531** | **221** | **221/221** | **0 usable clauses** | **4 blocked** |

The three stored-page jobs used reader build `24c8a16be9c8`, one provider at a time, with no failures. Estimated reader cost was US$0.1605. No paid capture, values, links, deletions, activation or admission changes occurred.

## Provider findings

### Durham College

Job `c5591937-edbb-41c7-872c-de314df4fe5e` read 138/138 bound stored copies. A provider-level rule beginning at the repeated `Admission Requirements` heading reached navigation and later headings. 134 pages exceeded the safe block and four encountered a heading inside the block. Six active international rows had no tested copy. The course-specific headings differ by title, so this does not support a safe provider-wide setting.

### Simon Fraser University

Job `860c6aae-47af-4171-9dfd-e2f5114c4cb0` read 154/154 stored copies. One diagnostic clause appeared for **Engineering Science: Master of Engineering (MEng)**, course code `bc56613d-0bc4-482d-90e8-a96470bea2d6`, evidence `e1a3a85a-cfb1-4454-9dc7-f286722f447d`. The course identity check refused it as `copy_of_another_university`, so it cannot be used. The remaining pages lacked a unique, course-matched international block or had unsafe section boundaries.

### University of Calgary

Job `75bd57df-5ad5-4386-aee2-24b0e28030ce` read 29/29 stored copies. The pages had mixed programme layouts and no safe provider-level international entry section. 150 active international rows had no tested copy.

### Carleton University

The catalogue has 131 active rows, but none is marked `open_to_international=true`. Bound pages exist for some rows, though the entry setting cannot be tested or drafted without an eligible international audience scope.

## Saved records and limits

The [662-row case register](S4-CANADA-ENTRY-N6-CASES.csv) records the course code, title, audience scope, bound evidence where present, reader job and locator reason. It includes no inferred admission values. The main register’s four entry cells now say `blocked`. No draft was created, so there are **0 with the reviewer**, **0 ready to switch on** and **4 blocked**.

Independent review is still required if COORD-S1 later routes a named course with a valid identity and a unique international section. A fresh source is required for the 54 SFU, 6 Durham and 150 Calgary rows without a tested copy.