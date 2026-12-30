# University of Waikato, New Zealand (00e5f26c): record

S1-FieldConfig-NZCA, 31 Dec 2026, 03:37:26 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`WAIKATO-SETTINGS-V3.csv`](../coord-s1/2026-12-31/WAIKATO-SETTINGS-V3.csv) (89 rows, md5 05551cc45ee0bc33358d4a5e5861066b).

## State by field (89 courses open to international students, 279 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Start dates 2027 | 26 courses | **49 courses, 84 dates**; 25 the same as live | 8 name no term the calendar dates (February, January, "any month"); 4 share a page with a course of the same name; 3 have no official page |
| English | 69 | **78 courses, 14 of them empty today**; 7 live scores differ | 11 not named (see below) |
| Fee 2027 | 0 (57 hold a 2026 label) | **0** | The course page prints no year beside its amount. The university's fee list prints 2026 and 2027 side by side, but a fee list can only be registered for a university with a CRICOS code |
| Entry wording | 0 | **0** | Every stored page shows the domestic tab only |
| India and Nepal | Live, one minimum each for the whole university | Nothing to add | |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v3 | starts and English; replaces v1 and v2 | md5 6a5d0703f7549d3663e63594d1751a9e |
| Rule 262 | `intakes.period_aliases`: "A Trimester" is "Trimester A", and the same for B. Needed for WI0983 WI0967 WI0915 | sha256 c2f7f942e1ca24002b865b48e7c96ef6b929283efab464394ea789a20152643e |

## How it reads, and why
- **Starts.** The page names the trimester and its month ("Trimester A (March) and Trimester B (July)"); the university's 2027 teaching calendar, approved since 10 November, gives the day: 1 March and 12 July (Rule B). The page needs no year of its own for this. The proof function was run on each wording: Trimester A and Trimester B pass; "A Trimester (March)" passes only with rule 262.
- **A month that does not agree is not read.** "Trimester A (February)" is left out, because the calendar says 1 March.
- **Three social and community services programmes** say "The first intake for this programme is Trimester B (July) 2027", so March is not read for them.
- **English.** One page of the 2027 Academic Calendar names each kind of programme and its score. A fresh copy was taken tonight (5c0537b6), because the stored one of October was already out of date: law went from PTE 56 to 58, and nursing and pharmacy no longer list PTE.
- **Not named for English (11):** one-year honours WI0948 WI0143 (the page does not say which section covers them); WI0814 (a higher score, not printed); WI0120 WIAA03 and WI0051 WI0805 (one title held twice); foundation, preparation and English courses WI0194 WI0195 WI0290; WI0982 (no page).

## Test
- `fields_v1` on **every stored qualification copy: 2,766 copies**, reader 8fd9acd95189, 0 failed (jobs 45c661c3, f1d84b64, 78c2c3c8, e3c8d4c1, 3f1c4a22, c1f1b6ef, 1b43e195, 35335c2d). 784 start rows. The container marks them "date not in quote", as it does for every calendar start; the calendar proof decides, and it passes.
- All 25 courses that already hold their starts read the same dates.
- Capture: 1 page, 1 credit, window closed.

## Fees: what is ready for the day the list can be registered
The list (1be6f057, 6 December) prints one 2027 amount for 30 of these courses by their exact name. S1-Acceptance passed 14 of the live amounts as 2027 on 27 December. Most course pages print the same prices 1 to 10 dollars apart, so page and list agree to the dollar on only 5 of the 30; a few differ by much more (WI0102, WI0120, WI0253, WI1008). The CSV holds both, side by side.

## Tried and closed, do not repeat
- A start pattern of kind `session` reads nothing here: it asks for a year on the page. Kind `row` reads it and leaves the year to the calendar.
- The dates planner skips 102 undated rows of these courses: each cites the domestic address of the page (`/study/...`), while the official link is `/int/study/...`. The two do not count as one page.
