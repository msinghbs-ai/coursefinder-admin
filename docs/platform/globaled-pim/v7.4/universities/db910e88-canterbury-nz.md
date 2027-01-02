# University of Canterbury, New Zealand (db910e88): record

S1-FieldConfig-NZCA, 30 Dec 2026, 23:49 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row, with evidence, quote and entry wording: [`CANTERBURY-SETTINGS-V4.csv`](../coord-s1/2026-12-30/CANTERBURY-SETTINGS-V4.csv) (md5 5ef17b0a2181bd792f83725ff3298bcb).

## State by field (209 courses open to international students, 291 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 96 | **68 new whole-award fees**; 75 more read the same as live | 9 more wait for a course link; 14 share an address; 9 print another year just above the fee; 16 are UC Online pages or old copies with no fee; the rest print a range, no 2027 amount, or are closed |
| Start dates 2027 | 163 | **10 courses, 20 dates** (4 of the 10 need the link first); 138 more read the same as live | The page prints a day with no year, a month that is no semester start, "First day of any month", or nothing |
| English | 13 | **150 courses** | 24 pages name no standard; 12 print their own score, already live; 14 share an address; closed courses left out |
| Entry wording | 0 | **105 courses** | 54 pages open with a sentence outside the 20 openings the setting allows; 12 print a further condition after the block; 14 share an address; others are held by the reader |
| India and Nepal | 0 | Not drafted yet | India: school-leaving marks for bachelor's degrees are printed in the 2027 International Prospectus (045e9808); a table setting is next. Nepal: not in its country list, read 30 Dec 2026, 23:49 AEDT |
| Description | 162 | Not drafted yet | Next |

## Drafts

| Draft | What | sha256 |
|---|---|---|
| Mapping v4 (md5 661227ac357bba1b2b2abf4bc2438304) | fees, starts, English; replaces drafts v2 and v3 | 9c32dc7b0d501cd035957057afb4da93b6039d6d74c7fcd29240d7bce5b9daa1 |
| Rule 217 | entry: headings | 1a7c86895e4c2ec98b585658c4a763499ae1119940117a3fb9f2a3ec1256ee10 |
| Rule 218 | entry: fee lines | 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 219 | entry: footnotes | fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |
| Rule 220 | words that close a course to international students | 6f2dca87756500c051a3ac9436bff7f5990b5aac56a9a189ec41838a4bdd6c0f |

## How it reads, and why
- **The page changed.** Newer copies print "per 120 points" and headings "International" or "International students"; draft v2 knew one form only.
- **60, 150 and 180 points are the whole award, stored as `total`, never scaled to a year.** 120 points stays a year. The university's own list says a Special Programme Fee is "for the whole qualification". A first-year rate is `first_year`.
- **Closed courses are refused**, for fees and starts: "not open to new enrolments", "not open to international enrolments", "Not available to international students", domestic-only programmes.
- **Starts:** the page prints the month, the approved calendar gives the day (22 February, 19 July 2027; Rule B). **For the reviewer to decide:** the year comes from the page's own 2027 fee line, as in the switched-on settings of Tasmania, James Cook and Queensland University of Technology; the start line itself prints no year. A start line that prints another year reads nothing.
- **English:** each course page prints which standard applies and links to one page (c246eeb3, dated 8 October 2026): undergraduate 6.0 / 5.5, postgraduate 6.5 / 6.0, teaching 7.0 / 7.0. Named courses only.

## Test
- `fields_v1` on **every stored copy: 1,722 copies of 252 pages**, reader 8fd9acd95189, 0 failed. Jobs b64099e9 (newest copies, v3), 0370f399, e61bc0ea, 9ccaab5e (all others, v4; v4 = v3 plus the English block).
- 1,339 fees read, every container check true on all of them. One page gives two answers over time: Master of Artificial Intelligence, 39,600 for 120 points in October, 59,400 for 180 points now.
- 185 fees on the newest copies with text were compared with the university's own international fee lists (21 October): 174 agree, 10 are not in the lists, and 1 is the same course printed for 180 points on its page and for 120 in the list. None contradicts.
- Address and page title name the same course on every page; 0 clashes.
- Entry wording: 697 stored copies with text; every clause found starts at the block's first sentence.
- The database's own fee proof timed out on the whole job (known since 27 Dec). It also reads the live rules, so it can prove the totals only after switch-on.

## Tried and closed, do not repeat
- 9 fees refused because a line above the fee block prints another year (CN0908 CN1246 CN0616 CN0156 CN0486 CN0287 CN0207 CN0134 CN0284). The reader looks up 40 lines; no setting changes that. The central lists print all of them: next route.
- The award's name is printed as a heading under "Entry requirements", so that heading cannot open the block; 20 opening sentences is the limit of the setting.

## 2 Jan 2027, 20:05 AEDT · S2-FieldConfig · English settings in the form the policy writer reads
Version 9 (qualified) and its rules, drafts 638, 639, wait for S2-Acceptance, then COORD-S1. Expected: 141 of 148 named courses. Held courses and reasons: [`S2-FIELDCONFIG-ENGLISH-MASSEY-CANTERBURY.md`](../coord-s1/2027-01-02/S2-FIELDCONFIG-ENGLISH-MASSEY-CANTERBURY.md).
