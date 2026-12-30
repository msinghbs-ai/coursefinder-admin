# Lincoln University, New Zealand (248374d1): record

S1-FieldConfig-NZCA, 31 Dec 2026, 05:33:25 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`LINCOLN-SETTINGS-V5.csv`](../coord-s1/2026-12-31/LINCOLN-SETTINGS-V5.csv) (81 rows, md5 6aaa9e51cf1a709014d55613e2303daa).

## State by field (81 courses open to international students, 202 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 72 courses | **No gap to fill.** 40 the same as live. **28 live rows can be put in the page's own words** (see below) | 4 closed; 4 live with no page we can tie; 3 no page; 2 print a domestic price only |
| Start dates 2027 | 60 | **6 courses, 11 dates** (4 of them need rule 275); 59 the same as live | 7 print no 2027 date; 4 closed; 2 whose page title is shortened; 2 domestic price only |
| English | 72 | **73 courses, 9 of them empty today**; 2 live scores differ | 8 not named (see below) |
| Entry wording | 3 | **0 now. 66 are prepared and wait for one engine change** | Every page prints the wording twice, word for word |
| India and Nepal | 0 | None on any stored page | |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v5 | fee, starts and English; replaces drafts v3 and v4, and the active v2 when switched on (v2's starts and identity are kept) | md5 19f110a28c48151540c5f0ef44e0cda7 |
| Rule 275 | `all.identity_title_ignore_patterns`: the page title adds (Research), (R), (PhD) or "- Individual Major" | sha256 ae2ad7d33f7f583dda35c7f888c3713f76f5ad54e30cb49959592209341f1afd |
| Rule 276 | entry: headings | sha256 e928db085b3fd0ddfd5ea992a8b31ca57da3f4116ab38bbeec190d9e0f7778c4 |
| Rule 277 | entry: fee lines | sha256 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 278 | entry: footnotes | sha256 fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |

## How it reads, and why
- **Fee.** The programme page prints "Fee estimate 2027 … International: $59,000 (180 credits)". 120 credits is one full-time year: a yearly fee. 60, 180 or 240 credits, when that is the programme's own size, is the price of the whole programme. A 10-credit price (Academic Practice) is not read.
- **28 live rows are not what the page prints.** 23 hold the page's price recalculated to 120 credits (39,333.33 for 59,000; 39,000 for a half-year certificate that costs 19,500). Four hold 66,000 as a yearly fee where the page gives it for 180 credits. LI1018 Pathway Certificate shows 35,000; the page prints 15,000 for the whole programme.
- **The university's own 2027 fee list** (copy 21213906, captured tonight; the stored copies still showed 2026) agrees with the pages, for example 19,500 for the Graduate Certificate in Applied Science. It cannot be registered: no CRICOS code.
- **English.** The university's page (copy 7d590682, tonight) names each kind of programme. The Graduate Certificate and Graduate Diploma in Commerce stand with the bachelor degrees: 6.0 / 5.5, while live shows 6.5 / 6.0.

## Held, and why
- **Closed on their own page, shown as open, 4:** LI5075 "discontinued and will not be open for enrolments from 2026"; LI7665 "will not be open for new enrolments from 2026"; LI0110 "No new applications will be accepted"; LI6625 "currently not being offered".
- **Domestic price only, 2:** LI0682 and LI1002. Whether an international student can enter is not said.
- **English not named (8):** the four closed; LI0511 (its own page asks 6.0, the English page 6.5); LI7403 (one title held twice); LI7640 and CN0297 (one programme held twice).
- **Title shortened on the page ("Rec", "Hons"), 2:** LI6541 and LI4570. The page is their official link, but the identity check goes by title.
- LI7577: its November intake is for domestic students only, on its page. Semesters 1 and 2 are read, November never.

## Test
- `fields_v1` with draft v4 on **every stored programme copy: 691 copies**, reader 8fd9acd95189, 0 failed (jobs a0ac40dc, 97b18693, e5b7972c). v5 differs from v4 only in one English name.
- Every amount and start on the 95 programme pages was compared with the page: all agree.
- Older estimates differ: the October copies of the Pathway Certificate print 17,500, those since November 15,000. One copy of 4 October (5a61e378, Graduate Certificate in Recreation Management) prints 37,000 for 120 credits; the other six print 18,500 for 60. The newest copy decides.
- Captures: 2 pages, 2 credits, window closed.

## Tried and closed, do not repeat
- A look-behind to words before the match reads nothing in a fee pattern: the reader runs the pattern a second time on the text from the match on. Start the match at those words and name the amount `(?<amount>…)`.
- `total=[(](60|180|240)…` in `fees.period_patterns` proves nothing. One plain pattern for each number does.
