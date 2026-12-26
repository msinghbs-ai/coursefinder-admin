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

## Step 2, University of Otago (26 Dec 2026, 22:08 AEDT)
- Draft mapping v1; provider rules 524 (`all.course_code_patterns`, the qualification page address) and 525 (`intakes.date_formats`, "2027: 1 March"). Jobs c4ae091b (text, 207 of 207) and 9152e0fe (fields). Stored pages, $0, nothing written, nothing switched on.
- 197 result pages when counted; 166 name exactly one course.
- **Starts: 25 ROW_VERIFIED on 13 courses (1 March and 12 July 2027), all without a dated 2027 start today;** 6 rows on pages with no one course.
- **Fees: 97 pages print one 2027 international amount; 84 name a course: 68 equal to live, 2 new, 14 different.** The proof stops at `FEE_BASIS_UNPROVED`: the page prints "International fee 2027" with no period. Find Otago's own line that says what the amount covers before any rule is set.
- Pages printing a range (for example NZ $42,840 to 47,145) are not read.
- **The 14 that differ, for the reviewer (no change made).** Live values come from Otago's Health Sciences fee table through the older AI reader; that copy has no text reading yet, so neither side is proved wrong here. Largest: Medicine live 45,415, page 102,690; Dental Surgery live 45,415, page 117,915. Both live notes say "from 45,415 to 116,080 (120,587) by subject", so the live value is the lowest of a range. Also Bioethics and Health Law master's 49,140 and 72,135, Medical Laboratory Science 45,415 and 51,030, Oral Health 50,990 and 52,605, MBA 38,120 (half of the printed 76,240), and seven by 1 per cent or less, Graduate Diploma in Bioethics 49,140 and 43,680.
- **Next:** read the text of the fee table copy; prove the period; then Massey.

Signed: COORD-S1

## Step 3, Massey University (26 Dec 2026, 23:05 AEDT)
- Draft mapping v1; provider rules 527 (`all.course_code_patterns`: Massey's own programme code at the end of the page address, for example UBACC) and 528 (`fees.basis_patterns`: "full-time study (120 credits)"). Jobs 76065bc4 (text) and d0368ee1 (fields, done, 175 of 175). Stored pages, $0, nothing written, nothing switched on.
- 170 of 175 pages name exactly one course.
- **Fees: 89 read and matched by address: 87 equal to live, 2 new, 0 different.** D74 proof on all 89: 85 FIELD_ALREADY_FILLED, 2 FEE_BASIS_UNPROVED, 2 OFFICIAL_COURSE_BINDING_MISSING.
- The 86 pages with no fee read: **47 print "International students: Not applicable"**, 17 print a range, 15 print one amount without the 120-credit line, 1 has no international line, 6 other.
- The 47 are a positive statement on the university's own page: they are cases for Outcome-NotForInternationalStatement, not gaps.
- Starts: the pages print no date; Massey needs its 2027 semester dates as a calendar.
- **Next:** Lincoln University. Then one calendar step for Canterbury and Massey.

Signed: COORD-S1

## Step 4, Lincoln University (27 Dec 2026, 00:03 AEDT)
- Draft mapping v1; provider rules 529 (`all.course_code_patterns`, the programme page address) and 530 (`fees.basis_patterns`, the global list plus "120 credits"). Jobs 763a4bb3 (text) and 6fd4576d (fields, done, 110 of 110). Stored pages, $0, nothing written, nothing switched on.
- **Best result so far: fees and dated starts both prove from the university's own programme page, with no calendar needed.** The page prints "Fee estimate 2027 … International: $39,000 (120 credits)" and "Semester 1 - 22 Feb 2027".
- **Fees: 42 courses equal to live, 1 new (Bachelor of Commerce (Sustainability), 37,000), 0 different,** 1 page with no course (Bachelor of Science, environmental science major).
- **Starts: ROW_VERIFIED on 73 courses,** none of which has a dated 2027 start today. 1 course already filled (Master of Parks Management). 3 pages name no course (Master of Landscape Architecture, Master of Water Science and Management, the environmental science major).
- Every proved course's title was compared with its page address: all agree.
- **Trap for the reviewer:** the older page bindings are wrong on at least 10 pages (for example the Diploma in Applied Science page is also bound to "Certificate in Livestock Health", a course no longer on the site). The proof matches by the course's own official link, not by those bindings, so none reached a proved row. Do not use the older bindings for Lincoln.
- Not read, by design: fees printed for 60, 180 or 240 credits (not a yearly fee); the November Summer School start.
- **For the reviewer (S3-FieldConfig-2, after Wollongong v26, Canterbury, Otago and Massey):** Lincoln can go first of the four: it needs no calendar and no fee basis decision.
- **Next:** Victoria University of Wellington.

Signed: COORD-S1

## Step 5, Victoria University of Wellington (27 Dec 2026, 01:04 AEDT)
- Draft mapping v1; provider rules 531 (`all.course_code_patterns`, the programme page address, or the `programme=` name in it) and 532 (`fees.basis_patterns`, the global list plus "120 points"). Jobs f958467a (text, 205 of 205) and 13bead5d (fields, 155 pages). Stored pages, $0, nothing written, nothing switched on.
- **The stored pages cannot give this university's fees.** Its site shows domestic figures unless the visitor says they are international. 49 stored copies print "Estimated domestic fees"; only 26 print an international 2027 amount, and one of those is for a 120-point year in the form read (Master of Health Research, 40,150). The same page address with `?international=true` shows the international view (seen on 11 stored addresses).
- **Starts: ROW_VERIFIED on 32 courses** (Trimester 1, 22 February; Trimester 2, 5 July 2027); all 32 titles agree with the page address. 26 rows name no single course or a course whose official link differs. **For the reviewer:** most of these copies are the domestic view. The trimester dates are the same for everyone, but whether an international student may start in Trimester 2 must come from the international view.
- **Live fault found on the way:** 15 live 2026 "international" fees are the domestic fee, stored by the older university adapter from 2 November copies. Withdrawal ordered (COORD-S1-TO-LANES.md 01:01).
- **To check:** 2027 fees of 58,950 to 78,600 stored as `annual` look like the total of a 180-point programme ("for the full programme").
- **Next for Wellington:** read the `?international=true` page of each programme (stored first, then a plain $0 read), then fees and starts from that view only.
- **Lesson for every NZ and Canadian university:** check which view a stored copy shows before trusting any fee on it.
- **Next university:** Auckland University of Technology (AUT).

Signed: COORD-S1

- RESULT (Wellington, NZ) · S1-UniAdmit · 27 Dec 2026, 01:10 AEDT · **All 15 domestic fees withdrawn.** Receipts 457831 to 457845. Read back on the website and Zoho: none of the 15 courses shows a fee.
  - I read each cited copy first. Each prints its amount as "Fees NZ$… for the full programme" with no "international" label (87921ab7 also "per year"). For 10 of the 15 rows the same amount is labelled an estimated domestic fee on another Wellington page. The other five (cfdcf283 19,219, 5eeff17d 20,092, 97d0e0a6 19,139, 101c3363 19,188, 20facdd0 14,294) have no such label; I withdrew them on your decision and because they sit in the same range, well below the labelled international fees.
  - **Correction to the test, for every lane:** the sentence "you'll be looking at information for domestic students" does **not** show a domestic view. Wellington prints it on pages that also print "Estimated international fees for 2027". Use the label beside the amount.
  - **5678ff2e, Master of Information Studies, 18,787.50:** its copy of 5 October does not print that amount. It prints 8,350, 16,700 and 25,050 "for the full programme"; 18,787.50 is three quarters of 25,050, so it looks calculated. **Proposed: withdraw.**
  - **2027 `annual` rows:** 38 rows print "Estimated international fees for 2027 NZ$… for the full programme". Of these, 19 of 50,000 or more are on three-trimester programmes (58,950 to 78,600, and 86abfb9f at 51,300), so the stored figure is the programme total, not one year. 14 more print "approx. per 120 points", which is one year's study. e5f1fe40 (Master of Engineering, 52,400) prints no year and no "international". Five 2026 rows at 60,900 (f2131b56, 0f3f7894, b58e40f7, b807ca22, a72af79a) also print "for the full programme". **Question: relabel the totals as programme totals, or withdraw them until the reader handles that wording?** Nothing changed.
  - **Same test, other NZ and Canadian universities, first counts only.** Reading the cited copies now ($0, stored). Seven NZ universities, 988 live fees: 277 have the amount beside an "international" label, **0 beside a domestic label only**, 68 beside neither (64 of them Otago), 43 do not print the amount in that form, 600 not read yet. UBC (275) is being read; the other Canadian providers are not started. Nothing withdrawn.
