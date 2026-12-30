# Victoria University of Wellington, New Zealand (34616965): record

S1-FieldConfig-NZCA, 31 Dec 2026, 04:37:22 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`WELLINGTON-SETTINGS-V6.csv`](../coord-s1/2026-12-31/WELLINGTON-SETTINGS-V6.csv) (138 rows, md5 690f94ec62991c3e78bd20360c596b62).

## State by field (138 courses open to international students, 273 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 29 courses | **50 courses new (47 for the full programme, 3 per year)**; 14 the same as live; 4 more after a link | 46 print no amount we hold (35 are certificates and diplomas inside a master's page); 7 pages say "International applications are not available"; 4 doctorates are for New Zealand citizens and residents only; 4 amounts do not fit their page; 1 is not offered |
| Start dates 2027 | 4 | **72 courses, 143 dates**; 1 adds a date; 2 the same as live; 6 more after a link | 50 none read; 7 held as above |
| English | 115 | **130 courses, 18 of them empty today**; 10 live scores differ | 8 not named (see below) |
| Entry wording | 73 | **20 courses**, 1 more after a link | 39 print none that a setting can reach, or print it more than once; 2 run into other text; 3 held as above |
| India and Nepal | 0 | None on any stored page | The programme pages ask for the country first and print nothing until it is chosen |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v6 | fee, starts and English; replaces drafts v3, v4 and v5, and the active v2 when switched on (v2's start patterns are kept) | md5 61f6c36af8ef31ede90e5e649021f3f7 |
| Rule 273 | `fees.companion_pages`: the new programme page counts for the fee (replaces 267) | sha256 9f3f8e17739bae68b8a7042fac6a8d7f69acd8444cabc1ebf07ab7f0ec54bc36 |
| Rule 274 | `intakes.companion_pages`: the same for starts (replaces 268) | sha256 4ce277ae179868ad97ef7bed48931d284e4efa8bf47dd424828af5cb7a7729e4 |
| Rule 279 | entry: headings, at most three lines (replaces 269 and 272) | sha256 0a65d55605152bf73762489d853ff0e8f8d367fd16110e479c60b68071954a51 |
| Rule 270 | entry: fee lines | sha256 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 271 | entry: footnotes | sha256 fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |

Mapping v6 and rules 273 and 274 go together: without the two rules the new pages do not count.

## Where the values are
- **New programme pages**, `wgtn.ac.nz/study/sq/qualifications/(postgraduate|undergraduate)/<name>`: 128 stored copies, 11 to 31 December. **The main source.** All but two prove one course by exact title. Our official links still point to the older `/explore/` pages; they stay as they are.
- **The fee** stands under "Estimated international fees", after a long list of currencies: "$61,700.00 … All fees are invoiced in New Zealand dollars / for the full programme (2027 estimate)". Only that block is read, with its own words for the period: "for the full programme" is a total, "per year" is a year. The domestic amount stands above it and is never read. The page prints the same international amount in both views.
- **The starts** stand under "Important dates": "2027 – Trimester 1 / Apply by / 20 Jan 2027 / Start study / 22 Feb 2027".
- **English**: four pages for international students, captured tonight. The older central page is for domestic students and sends others to these. "Honour's year of Bachelor's degree and higher" is postgraduate: 6.5 / 6.0.

## Held, and why
- **"International applications are not available"** is printed on VI001P Applied Statistics, VI004N Artificial Intelligence, VI0050 Computer Science, VI005Z Construction Law, VI00U9 Engineering, VI004K Global Business, VI002A Software Development. The patterns read no fee and no start from such a page. The older `/explore/` copies of four of them still print starts; hold those with the pass.
- **"This doctorate is only available to New Zealand citizens or permanent residents"**: VI002S Education, VI003Q Health, VI003R Midwifery, VI003S Nursing.
- **"No intake for 2026 or 2027"**: VI00J1 Graduate Certificate in TESOL. Its page also asks for IELTS 7.5 with no score below 7.
- **Amount does not fit the page:** VI0032 Master of Arts (two pathways, 120 and 180 points, one amount); VI00V1 Information Studies ($25,000 for 180 points); VI001K Health Research (240 points in one year at the price of 120); VI0016 PGDip Clinical Psychology (330 points at the price of one year). Rule 273 leaves these four pages out.
- **English not named (8):** the four doctorates above; VI00J1; VI0090 Doctor of Philosophy (Law, Education and Linguistics have higher scores); VI0041 and VI006J (one title held twice).
- Doctorates print "Fees per year" with no year, so no amount is read from them.

## Test
- `fields_v1` with draft v4 on **every stored copy: 817 copies**, reader 8fd9acd95189, 0 failed (jobs 3836149a, 2f28bb17, 970e2fbf). v6 differs from v4 only in the English names. Every amount and start on the 119 programme-page copies was compared with the page: all agree.
- Of the 29 live 2027 fees, 14 agree to the dollar and 2 are $50 apart (the October estimate against December's).
- Entry wording was located with the writer's own function on the copies the writer reads.
- Captures: 17 pages asked, 12 stored, 12 credits, windows closed. Five were refused (HTTP 403, and no answer from the paid route): Laws, International Trade, Development Studies, Interior Architecture, Public Policy. Not tried again.

## Tried and closed, do not repeat
- **Corrected 31 Dec, 05:33:25 AEDT:** an entry line printed on the heading line itself can be read: `start_prefix=Entry Bachelor` keeps that line. It gives one course more (VI00W7). The other five (VI0041 VI00U9 VI005G VI004X VI0097) print the line for several awards on one page, so the writer rightly holds them.
- The entry text of the new programme pages stands under "Entry requirements for domestic students". It is not used.
