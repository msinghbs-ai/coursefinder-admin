# University of Auckland, New Zealand (e096aba7): record

S1-FieldConfig-NZCA, 31 Dec 2026, 02:36:04 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row, with copies, quotes and entry wording: [`AUCKLAND-SETTINGS-V5.csv`](../coord-s1/2026-12-31/AUCKLAND-SETTINGS-V5.csv) (289 rows, md5 90d54127e34c4bad2f9de5b07b52048f).

## State by field (289 courses open to international students, 458 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 40 | **92 new**; 37 more once their page is linked; 17 the same as live | 40 print a range; 27 are 60-point certificates; 63 have no catalogue page that proves the course (13 of them hold a fee already); 9 print no fee; 3 print only 2026; medicine prints one figure for a price that changes by year |
| Start dates 2027 | 0 | **189** (149 catalogue, 40 programme page); 50 more once linked | 50 print none |
| English | 201 | **215 courses, 42 of them empty today** | 56 have no page of their own that prints a score; 13 are at 7.0 or above or an unusual pair; 5 print two scores |
| Entry wording | 10 | **10 courses today.** For 122 more the wording is found on the catalogue page | The entry writer reads only the page filed under the course, and that is the short form for most (see below) |
| India | 34 rows proposed, none live | See below | Not a settings question |
| Nepal | 0 | none | Not listed by the university |

## Where the values are
- **Curriculum Catalogue**, `study.auckland.ac.nz/ords/r/uoa/catalogue/Program?p5_code=<code>`: 270 programmes, 623 stored copies, mostly 26 December. It prints the start dates, the fee, the IELTS score, the entry rules and a table by country. **It is the main source.**
- **Programme page**, `auckland.ac.nz/.../find-a-study-option/<name>.html`: our official link. Copies since November are a short form without the entry and fee tabs.
- The catalogue heading prints the programme code before the title ("MArch - Master of Architecture"), so no catalogue page proves its course today. With rule 250, **252 of 270 pages prove one course by exact title, and on all 252 the NZQA number printed on the page is the number we hold.** None proves a wrong course.

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v5 | fees, starts, English; replaces v1, v3 and v4 | md5 8f507948378acc4a7a20ce97e3ce3041 |
| Rule 250 | names: rule 1799 with the code prefix, "Conjoint:" and "Conjoint" at the end | sha256 3691c155d24e98dc4c4ded63608f845cb087c627c43174ad111a7bbead3c09b4 |
| Rule 251 | date forms: rule 538 without its two quoted forms, which stop the date proof on every programme page | sha256 770e849af04f7ac94e3f199f290e9c72bedc3efc45b7aadf25f851c891dbb00f |
| Rule 252 | the catalogue page counts for the fee (certificates, medicine, BC/LLB and DMedSc left out) | sha256 148219b47ab77e1af9fb3874083ba4d18d2d3842c992beb864ddf53a565c27b2 |
| Rule 253 | the catalogue page counts for the start dates | sha256 6cb5e0293a80a23967ab90efeab3949a4eb68e37425a447b98202dbad7741aa7 |
| Rule 255 | entry: headings, applicants from outside only | sha256 cc15983f7d14c6111c91b0e6c6b52349a8e6e831761bfdb359546ba516dd03c5 |
| Rule 256 | entry: fee lines | sha256 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 257 | entry: footnotes | sha256 fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |

**Rule 254 (the catalogue page for English) is not needed: leave it off.** The reader finds the score on 3 of 270 pages only; English goes through mapping v5.
Order: 250 and 251 first, then the pages read again, then 252 and 253, then mapping v5.

## Test
- `fields_v1` on every stored copy, 2,031 copies, reader 8fd9acd95189, **0 failed** (mapping v4: jobs d29ca383, 71038b55, b921797d, 1bff72de, 10bd0541, 6164e8b5; v5 again on the 138 programme-page copies that print 2027 fees: 9386c779).
- Fees: every check true under v5. Under v4 the basis check failed on programme pages, because the quote did not hold the words "per year"; v5 takes them in. Mapping v5 gives the same result as v4 on all 270 catalogue pages.
- **All 136 fees of the 27 December review agree**, to the dollar.
- Starts: 551 dates on catalogue copies, every check true. On programme pages the container cannot prove a date until rule 251 is on, so those 40 are to be tested once more after it.
- No capture was made: 0 credits.

## Learned, do not repeat
- **Programme-page copies of 21 to 31 October print 2026 amounts under "2027 fees"**, not only those of 21 and 22 October (Master of Science, AU0408: 55,484 on 31 October, 58,258 on 2 November). A programme-page fee counts from 1 November. Catalogue copies are not affected.
- Three catalogue pages print the number of another course: BC/LLB (AU5712), BC/LLB(Hons) (AU5713) and DMedSc (AU4017). Left out of the fee rule.
- The entry writer reads one copy per address, the one filed under the course. A wording found on an older or another copy does not reach it.

## Entry wording and India
- Rules 255 to 257 find the wording on 125 catalogue pages of open courses, 122 of which have no entry requirement live. The writer cannot reach any of those 122. It does read the wording of 10 other courses, on their own programme page (AU5557 AU5503 AU5607 AU5652 AU5583 AU5610 AU5167 AU0031 AU0032 AU5659). The 122 need the catalogue page to count for entry, and there is no rule key for that.
- **35 catalogue pages of open courses print a table by country** (about 20 countries, with the board, the grade and the note). India: ISC, AISSC and the Karnataka, Maharashtra and West Bengal boards 82, all other boards 86 on most double degrees; 85 and 88 with mathematics and physics on engineering. Four courses are also in the university's 2027 PDF (AU0047 AU5703 AU4025 AU5557) and all four agree. The 34 India rows already proposed come from that PDF and wait for a person.

## 2 Jan 2027, 20:20 AEDT · S2-FieldConfig · the eight steps

| Step | State |
|---|---|
| 1 UniScout | Map of 21,063 addresses (S4-NewZealand); the catalogue page is the main source |
| 2 Capture | 276 catalogue addresses in the store, 177 of the 232 copies used are of 26 December |
| 3 Tie | 232 courses by their own NZQA number, draft 640; the tie itself after the switch |
| 4 Settings | 640 · 641, 642, 643 and version 17 · 255, 256, 257 |
| 5 Test and hand-in | [`S2-FIELDCONFIG-AUCKLAND-HANDIN.md`](../coord-s1/2027-01-02/S2-FIELDCONFIG-AUCKLAND-HANDIN.md): 76 fees, 21 English, 123 entry texts |
| 6 Check | S2-Acceptance, open |
| 7 Switch on and write | open |
| 8 Read back | open |

## 2 Jan 2027, 21:00 AEDT · S2-FieldConfig · the two holds of S2-Acceptance's check c4 answered
- **Correction:** I wrote that every stored catalogue copy of the 21 English courses prints 6.0 and 5.5. For AU0011, AU0065, AU0076 and AU0087 no stored copy did. Four fresh copies, fetched 20:51, do: `31f843c2-6faa-4c88-baa5-b70660c0b89f`, `9486db73-516b-4160-88f8-c87ce19a03fc`, `df30f319-7171-445c-b3a5-a37edcfd1dce`, `f123fe24-02b9-465f-9b54-642dceec6e4e`. Each prints "6.0 - IELTS Academic score required" and "No bands less than - 5.5".
- **The table by country:** draft 644, `aer.course_country_rows`, reads the two rows for India on the catalogue page, with the whole printed line: 27 open courses, [list](../coord-s1/2027-01-02/S2-FIELDCONFIG-AUCKLAND-INDIA-ROWS.csv), lines cut at 420 characters there. No page prints a row for Nepal. The whole table cannot stand inside the entry text: its heading stops the cut.
- **Seen on the fresh copies:** the live 2027 fees of AU0011 (42,236.40) and AU0087 (48,426) are the lowest of a printed range (42,236 to 51,020 and 48,426 to 60,910). The same question as Massey's 16.
