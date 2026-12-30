# Auckland University of Technology, New Zealand (39301fa8): record

S1-FieldConfig-NZCA, 31 Dec 2026, 06:32:51 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row: [`AUT-SETTINGS-V12.csv`](../coord-s1/2026-12-31/AUT-SETTINGS-V12.csv) (155 rows, md5 d212c99ae2b4e458150ebf40ac26c41d).

## State by field (155 courses open to international students, 257 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 99 courses | **45 courses: 26 empty today, 7 shown as 2026, 12 that hold the student levy too.** 64 the same as live | 31 not read (23 have a live fee); 10 closed; 5 no page |
| Start dates 2027 | 109 | **15 courses** (14 need rule 283); 109 the same as live | 25 held on the page's own words; 5 no page; 1 page gone |
| English | 154 | **13 courses to put right**; 128 already agree with their page | 5 depend on the major; 8 print no IELTS line or have no page; 1 empty (AK3724, no page) |
| Entry wording | 149 | **3 courses, the only gaps with a page** (AK3594, AK3680, AK3113) | 3 no page |
| India and Nepal | 0 | None on any stored page | The page asks for the country first |

## Drafts

| Draft | What | Check |
|---|---|---|
| Mapping v12 | fee and English added; the start patterns, identity and closed words of the active v10 are kept unchanged; replaces draft v11 | md5 6ce8cf222405f7c88139e89eff07e5bd |
| Rule 283 | `all.own_code_labels`: the page's "Programme code: AK1234" is the course's own NZQA code | sha256 1180787dcf595c734d22320120a2e06babd4ea2e947c2afeb2b3933f8d0d5528 |
| Rule 280 | entry: headings | sha256 914cb1643ca1a34f8a39443c60af3eddc207644155cd2e832b2f19cead311c28 |
| Rule 281 | entry: fee lines (as 277) | sha256 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 282 | entry: footnotes (as 278) | sha256 fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |

## How it reads, and why
- **Fee.** The page prints "International $40,659.67 (for 120 points) ($39,400 tuition fees + $1,259.67 student services levy)". The tuition figure is the fee; the levy is not tuition (COORD-S1, 27 Dec). 120 points is one full-time year; 60 or 180 points is the whole programme.
- **The year.** 13 pages print "2027 fee". The others print none. There the reader needs two things: a 2027 start date right above the fee block, **and** one of the four levy amounts the university's own list prints for 2027 (1,259.67; 629.84; 1,889.51; 1,574.59). The 2026 levy is 1,221.60, so a 2026 price cannot pass.
- **Check against the university's own list** (copy e5e4f25a, 21 Oct): 120 of 120 page amounts are the same; 2 are not in the list.
- **Two programmes** (AK3411, AK1065) print the domestic price for 120 points and the international one for 180. v12 lets the International line decide. In v11 these two were read as yearly.
- **Rule 283.** Every AUT programme page prints one programme code, and all 257 active courses are registered with theirs. With the code, 149 open courses prove themselves; by title alone 133 do (a title in other words, or one title on two courses, stops the rest). It is the wording of the engine's own test s2277. **After it is switched on, each copy must be read once more; until then every AUT copy answers `own_code_label_unread`.** So switch v12 and rule 283 on together, then read once.

## Held, and why
- **"Not offered to new students", shown as open, 8:** AK1007 AK1023 AK1067 AK1068 AK1074 AK2002 AK2016 AK2017.
- **"Not currently available to international students", shown as open, 2:** AK1027 AK1028.
- **"Full for 2027 and applications have closed", 7:** AK3113 AK3313 AK3410 AK3580 AK3714 AK3731 AK3830. No start is read.
- **Invited or named groups only, 3:** AK1232, AK4662 (invited), AK3246 (Wellington Phoenix and Auckland Rugby).
- **Part closed, 3:** AK1047 and AK1073 (primary full, early childhood open); AK3324 (February full, July open).
- **AK1011** start "TBC". **AK3515** one of three starts is for the school programme only.
- **Price by subject:** AK1038 AK1039 AK1040 AK1041 AK1042 AK1043 AK2037 (Computing and Science) and AK3680 (by major). Not read.
- **A long line or an "Apply by" block between the date and the fee:** AK1053 AK3484 AK3485 AK3487 AK3662 AK3720 AK3840 AK3920.
- **English by major:** AK3704 AK3002 AK3680 AK1288 AK1289.
- **Page gone:** AK2601 Certificate in Legal Studies, "Page not found" since 6 December. It shows as open.
- **No page:** AK4740, AK3724; AK1306 and AK3598 link to a 2020 brochure (PDF); AK3611 shares its title and link with AK3411, and the page prints AK3411.

## Test
- `fields_v1` with draft v12 on **every stored programme copy since October: 995 copies**, reader 7f3a3edb9bc5, 0 failed (jobs 4fb38c72, 3ccf5aa4). 657 fees read, every one with its period proved; never two amounts at one address; starts the same as with v11 on every copy.
- No capture was made at AUT. $0.

## Tried and closed, do not repeat
- `patterns.fee_page_year` beside `patterns.fee` reads nothing more: the page-year route runs only when no `patterns.fee` exists.
- `fee.period_by_label`: every label inside the quote counts as equally near, and the first rule wins. Put the most exact rule first.
