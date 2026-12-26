# New Zealand and Canada pilot on the new modules (COORD-S1, 26 Dec 2026)

Platform Admin, 26 Dec 21:16: "can we start on nz and Canada coverage as well with new modules, to make sure the approach work on them as well and they get updates basic fields and other as required".

**Aim:** prove that a university in another country is configuration only (RULE 0 §7), then fill the basic fields: link, 2027 fee, start dates, English; then entry requirements for India and Nepal.
**Limits:** stored pages first; nothing switched on before a reviewer who is not the author passes it; the cutover work of S1-Build comes first.

## Where they stand (active courses open to international students, live count 26 Dec 21:18)
| Group | Providers | Courses | Official link | 2027 fee | Any intake row |
|---|---|---|---|---|---|
| NZ universities | 8 | 2,230 | 1,280 | 637 | 1,022 |
| NZ polytechnics | 17 | 2,236 | 741 | 141 | 787 |
| NZ private colleges | 261 | 1,733 | 406 | 18 | 256 |
| Canada (universities and colleges) | 55 | 4,228 | 1,565 | 82 | 1,819 |

No NZ or Canadian provider had a reader mapping before this pilot, and none had ever been read by `fields_v1`.

## Test 1: 60 stored pages, 15 each (page_text_v1, $0)
All 60 read. Own code printed: University of Canterbury 0 (NZQA number), Otago Polytechnic 0, UBC 0, Conestoga College 14.

## Test 2: University of Canterbury, end to end ($0, nothing written)
- Draft mapping v2; two provider rules (521 `all.course_code_patterns` = the qualification page address; 523 `fees.basis_patterns` = the global list plus "120 points"). 522 was a wrong form of 523 and is replaced.
- Job 493a73fc: 244 stored own pages, 244 read. 51 of the 52 pages printing a 120-point 2027 international fee were read; starts read on 159 pages.
- D74 proof (`d74_fee_proofs_v2`): **44 FIELD_ALREADY_FILLED, all equal to the live fee; 4 ROW_VERIFIED (new); 3 OFFICIAL_COURSE_BINDING_MISSING; 0 different.** Currency (NZD), year, international view and quote checks all pass, so T20's country row works.
- Address match: 229 of 244 pages name exactly one course, 6 are shared (refused), 9 none.

**Open at Canterbury**
1. 99 pages print the 2027 fee for 60 (43), 150 (5) or 180 (51) points. It is not a yearly fee; it needs its own printed period.
2. Starts are refused `TARGET_YEAR_UNPROVED`: the page prints the semester and month, the year comes from the calendar (Reader-CalendarYearContext, and an approved Canterbury 2027 calendar row).
3. "Master of Te Reo Maori": live 36,000 annual; its page prints 60,300 (180 points). Check, do not change yet.
4. An address part is not a course code. Before switch-on the reviewer checks that each bound page's heading is the course's title.

## Test 3: Conestoga College (Canada), reading only
- Dated months are read (for example "JAN 2027 | Waterloo", read on 5 of 15 pages); its program code is printed on 14 of 15.
- Fees are printed per one or two terms for the 2026-27 academic year; the page says terms from September 2027 come in spring 2027. **A 2026-27 fee is never stored as 2027.**

## Gaps found
| # | Gap | Kind |
|---|---|---|
| 1 | The D74 page and candidate functions accept only `university` and `university_college`; no Canadian provider has a type (1,130), and NZ polytechnics are excluded | Engine (release 259 §1) and configuration (Canada rules in `pipeline.provider_type_rules`) |
| 2 | With an address pattern, `d74_course_pages_v1` times out on 244 pages at once (the pattern is looked up per row); small batches pass | Engine, small (release 259 §2) |
| 3 | Canada has no national course register: match by the university's own program code, then exact unique title | Configuration |

## Order
1. NZ universities: Canterbury (review, then switch on fees), Otago, Massey, Lincoln, Victoria Wellington, AUT, Auckland, Waikato.
2. Canada: provider types; then UBC and Conestoga as the two pilots.
3. NZ polytechnics (nursing and diploma demand), then the other Canadian providers by student demand.

Signed: COORD-S1
