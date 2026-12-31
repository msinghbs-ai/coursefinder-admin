# NorthTec, New Zealand (d72e0120): record

S1-FieldConfig-NZCA, 31 Dec 2026, 10:32:20 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`NORTHTEC-SETTINGS-V1.csv`](../coord-s1/2026-12-31/NORTHTEC-SETTINGS-V1.csv) (42 rows, md5 02144a28fb2acbe111f387b0ea0f14c6).
English and entry wording first (release 606 §3). Fees and starts wait for the provider type setting.

## The fault first
**All 42 open courses show IELTS 5.** A NorthTec page carries every version of its standard blocks in its text, shown on the screen or not. The entry block stands four times ("All applicants must: be at least 16 years old ..."), once with IELTS 5 and once with 5.5. Our adapter of October took the first one, 5. The programme's own sentence stands below them.
The same holds for fees (2025, 2026 and 2027 amounts side by side) and for the line "This programme is not open to international students", which stands on every page. **None of these may be read as the page's own statement.**

## State by field (42 courses open to international students, 123 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| English | 42, all 5 | **23 to put right, all too low** | 16 pages print no sentence of their own; 1 agrees (3444); 2 are not for international students |
| Entry wording | 3 | **9: 8 today, 1 once its page proves the course** | 16 have no condition of their own; 7 begin with the same words as the standard block; 7 other |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v1 | first mapping: twenty-three English scores, each from the programme's own sentence | md5 c497e41990c4164a5a82c688a2faf4f3 |
| Rules 383, 384, 385 | entry: the programme's own opening sentences, fee lines, footnotes | read on every newest copy and every linked copy |

## English to put right (live 5 on every one)
| Page | Courses |
|---|---|
| **6.5, none below 6.5** | NT5007 Bachelor of Nursing, 5354 and 2889 Enrolled Nursing |
| 6.0, none below 5.5 | 2612 2966 2416 2420 3627 3628 |
| 5.5, none below 5.5 | 2594 2738 |
| 5.5, none below 5.0 | 2115 2455 2457 2964 1883 2992 2860 2456 2462 4356 2101 3450 |

**No sentence of their own, 16:** 3097 2452 2461 2454 2453 2834 2100 2699 2104 2862 2411 2715 2218 2863 2199 2204. Which standard block applies cannot be told from the text. Live 5 is therefore not proved.

## Not for international students, by the page's own words
- **3089** Heavy Vehicle Operator: "Due to NZTA licensing requirements, no international students will be enrolled."
- **2809** Maunga Kura Toi: "Be a New Zealand citizen (or citizen of Australia, Tokelau, Niue, Cook Islands) or permanent resident".
- **3450** and **2738** are for people already working in the trade under a training agreement: a person should look.

## All four fields, release 627 (31 Dec 2026, 15:53:53 AEDT)
Row by row: [`NORTHTEC-CLOSE-V4.csv`](../coord-s1/2026-12-31/NORTHTEC-CLOSE-V4.csv) (42 rows, md5 1ad96f3275cc3ec90214db30f2bfa283). It replaces `NORTHTEC-SETTINGS-V1.csv`.

### Why the pages seemed to contradict themselves
The site writes every version of a block into the page and hides those that do not apply. **A hidden block carries the class `w-condition-invisible` in the page's own markup.** Our text of the page keeps all of them. I read the 41 programme pages again today and looked only at what a visitor sees:
- **23 of the 42 courses show "This programme is not open to international students."** None of them shows an international fee for 2027.
- **On the other 19 that sentence is hidden.** 17 of them show an international fee marked (2027).
- The two signs agree on every page. **Draft 399 reads the second one** ("International Fees: $... (2027)") and matches none of the 23.

### Drafts
| Draft | What | Test |
|---|---|---|
| **Mapping v4** (md5 358585b5bd055ca1383c87cc75c223b6; v2 and v3 are earlier tries, do not review) | v1's English and four more courses, the 2027 fee from the page's own international fee block, the 2027 starts of intakes that print such a fee | job 704dfc61, at version 4: 222 copies, 0 failed; every check of every reading true |
| **399** (unchanged) | offering words | newest copy of all 42: matches 18, the 17 above and 3627, whose December copy still showed 2027 |

### Fees
- Read with their period: "(per academic year)" NT5007 30,000; 2416, 2420, 2612 19,000. "(First Year)" 2889 and 5354 27,000, an 18-month programme.
- **Held, 11 courses:** 3097 2115 2100 2101 2104 2992 2863 2860 2964 2966 3628. The page prints the 2027 amount, and the length ("40 Weeks", "19 Weeks") at the top of the page, outside the fee block. The reader needs both in one place.
- 1883 shows a fee for 2026 only. 3627 showed 2027 on 12 December and shows 2026 today, with no date.

### Starts: 17 courses
- The first date of an intake, never the end date. An intake without an international amount for 2027 is not read.
- Nursing: 15 February and 19 July. The second date stands in a line that the site's script writes in the visitor's own time zone; one copy of November shows 14 February and 18 July there. It is read only where the line's first date agrees with the date the page itself holds.
- 3097: the Whangarei class is marked full, Kaitaia and Ngawha are open; same date.

### Our record
- 3097 has a 2027 fee of 26,000; the page prints 26,572.
- 2100, 2863, 2860, 2416, 2420, 2964, 2966, 3628 still show fees of 2025; 3627 one of 2026.
- **Start months: "November", "June" and "December" at 23 courses are the months in which the course ends.**
