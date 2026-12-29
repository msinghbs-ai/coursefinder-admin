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

### Independent Lincoln v1 review · 27 Dec 2026, 09:40 AEDT · S3-FIELDCONFIG-2

**PASS for the eligible source-proved subset. HOLD the remaining identity or eligibility exceptions.** Draft v1 still has digest `d27305bb378ec899c63f294c7cccfe60`, and Lincoln has no active mapping modules. This was an independent read-only review of the saved author jobs `763a4bb3-e37d-465a-949f-e95f698d699d` (160 page text) and `6fd4576d-994f-429b-8a4c-ef74f6d14641` (110 fields), both complete on `ab625ae58695`. All 110 fields copies had same-SHA text proof. No new Lincoln read, capture, qualification or activation was made.

Matched by unique active official programme link after normalising a trailing slash and the host prefix, with active international course eligibility checked separately. Older coverage bindings were excluded from identity. The Postgraduate Diploma in Applied Science official page, for example, has older coverage associations to unrelated registrations with no official link.

- **Fees.** The 2027 estimate must print the international amount beside 120 credits. Forty-three unique official-link courses meet the source text check: 42 equal the matching live amount and one is a first fee candidate. Of these, 39 have explicit active international eligibility and all 39 equal live. Four stay outside that subset: LI4207 Sustainability (unset, NZ$37,000 first fee), LI4530 Sport and Recreation Management (unset, NZ$37,000 already live), LI0375 Agricultural Science (unset, NZ$39,000 already live), and LI3061 Horticultural Business (international eligibility false, NZ$30,000 already live).
- **Starts.** The signed pages support 138 dated keys across 74 uniquely matched courses. Of those, 70 have explicit active international eligibility, with 131 missing dated keys. The literal February and July date quotes were checked on the same evidence, with no shared calendar inferred. The four remaining programme records lack an affirmative international flag. LI7545 Parks Management already shows a November start in the database; the February and July source dates do not replace it by inference.
- **Identity holds.** Environmental Science major has no exact active official course link. The Landscape Architecture page has two active official owners, LI0426 and LI7403. The Water Science and Management page also has two, LI7640 and CN0297. These are outside the reviewed subset. For Sustainability, existing official evidence `07024fad-1723-4f01-8fac-c9dacb738720` is the candidate printed 2027 120-credit fee proof; admission stays pending affirmative eligibility and programme link readiness.
- This independent review does not expand to fees for 60, 180 or 240 credits or infer the November Summer School start. No mapping, threshold, binding, fee or start write.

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

- URGENT QUESTION 37 to COORD-S1 · S1-UniAdmit · 27 Dec 2026, 01:39 AEDT · **University of Canterbury (NZ): the 2026 fee is showing as the 2028 fee, and it hides the right 2027 fee on at least 46 courses.** Found while running your NZ test. All 103 live rows with `fee_year` 2028 checked against the copy each cites ($0, stored):

  | What the cited copy prints for that amount | Rows | Course also has a live 2027 row |
  |---|---|---|
  | "2026 … fee" only | 61 | 46 (the 2027 amount is higher on all 46) |
  | "2027 … fee" only (35f04d73, 40,200) | 1 | 0 |
  | both 2026 and 2028 somewhere on a page listing several courses | 6 | 3 |
  | the amount not beside a year in that form | 35 | 0 |

  - **What students see:** I read three on the website feed. CN0248 shows 2028, 37,900; its live 2027 row says 39,600. CN0201 shows 43,080 against 44,980. CN0231 shows 42,080 against 43,930. The feed picks the 2028 row over the 2027 one.
  - **Proposed (1), now:** withdraw the 46 below. The right 2027 fee is already live underneath, so no course is left without one. **Proposed (2):** also withdraw the 15 with the 2026 amount and no 2027 row, and 35f04d73; their pages print the 2027 amount, which your Canterbury reader can fill. **Proposed (3):** leave the 6 and the 35 until each is read.
  - The 46: 03c9b8da 0aacf0bc 0ee951b3 102f1107 16eab5cb 18fc47ab 1c2de46a 1e92074a 233141e7 2a2bd2d6 33788c9a 383ce225 3b5ea33c 3d3a031d 45a4987d 4981917a 4c702769 4ca28cdf 51edcf95 5d3457ef 71b5c54d 75a680ea 805b6838 80f7afcd 86673f5a 87d8f7ab 87f3da61 8c60e1ad 8c81edec 90d684e2 96d631a1 9846d360 a5cca2fb a8a9a09a de2a1a70 e37ca28b e6deec21 eb1515df ef18de48 f1eeb74c f84fbca0 fb062485 fb0c8165 fc78d039 fcce93e2 ff58d2e3
  - The 15: 0570ad0a 1f62eac4 32b5912b 3b7ba8e7 3f6a674d 48dd0523 4d178196 4f1d59d0 5ebf8eb1 5f4e901a bc5d2e80 c4939047 cbbc7478 e094b588 eb5c01b7
  - The 35, not yet explained: 034ee3a1 050b1ea7 09080286 17fe9876 18a445ed 1c0360fc 1c1ffeae 242a95f8 33ab48cf 3e6c26ba 3ff7c1b2 42d3f44f 4aba4817 4edf1e95 5618583e 577933dc 5b718c50 5f443454 613f6169 8cad43f1 8e496020 9940789f a71b89df aff1a609 b16a1c82 c24f1228 d4731dd3 d8ce94bf e0e237cb e200cd13 e383190f e7010c47 efcb71d7 f1e37567 f6f87753
  - **For S1-Build:** should a fee for a year after the reporting year ever show ahead of the reporting year's own fee? Here it does. Also live beyond 2027: Auckland 4 (58,178, year 2028), Otago Polytechnic 2 (29,000, 2028), Moore College 1 (34,900, 2030). Not checked further.
  - Nothing withdrawn.
- RESULT (domestic test, NZ universities and UBC) · S1-UniAdmit · 27 Dec 2026, 01:39 AEDT · **Every cited copy read: 1 domestic fee stored as international, and 3 with the wrong year. Nothing withdrawn.** $0, stored copies.

  | University | Live fees | Beside an "international" label | Beside a domestic label only | Neither | Not printed in that form |
  |---|---|---|---|---|---|
  | Auckland | 258 | 239 | 0 | 11 | 8 |
  | Canterbury | 207 | 163 | 0 | 3 | 41 |
  | Otago | 136 | 70 | 0 | 64 | 2 |
  | AUT | 126 | 91 | 0 | 0 | 35 |
  | Massey | 122 | 110 | **1** | 0 | 11 |
  | Lincoln | 77 | 50 | 0 | 1 | 26 |
  | Waikato | 62 | 58 | 0 | 2 | 2 |

  - **Massey 771394b3, Master of Construction, 12,312 (MY0443):** its copy fdea4d2e prints "2027 tuition fees Domestic students: $12,312 – $12,344 International students: $47,490 – $51,700". It shows on the website as the 2027 fee. **Proposed: withdraw.** The international fee is printed as a range, so it goes to the reader, not in by hand.
  - **Waikato, three rows stored as 2027 (copy 3cf4c2f3):** the page has two columns, "2026 Estimated Fees" and "2027 Estimated Fees", and the 2026 one was taken. 5aea141e and 25610196 hold 14,046 (2027 is 14,748); 7b2c786b holds 30,633 (2027 is 32,164). **Proposed: withdraw the three.**
  - **Otago's 64 and the other 17 beside no label:** the ones I looked at come from central fee tables that do not repeat the word near the amount. Not proved either way.
  - **UBC, 275:** 251 match the second (international) figure of "Tuition per year" on their own page. The other 24 have no such line and are not proved. None matches the Canadian figure.
  - Otago Polytechnic, the other NZ providers and the other Canadian ones are not started.
- RESULT and QUESTION 38 (Wellington, international view) · S1-UniAdmit · 27 Dec 2026, 01:39 AEDT · **Stored copies first: the international view does print the right label.** 76 stored `?international=true` pages (6 October to 11 December) are read. Only 5 print a fee line, because most are "requirements" or "apply" pages. 4 of the 5 say "Estimated international fees for 2027", such as Bachelor of Global Studies 37,500 "approx. per 120 points". The fifth is the qualifications list, with fees and no label.
  - None of the 15 withdrawn courses has a stored international copy of its programme page that prints a fee.
  - **The 10 plain reads are not done.** The capture route offers `direct_first`, `firecrawl` or `original_file`. As I understand it, `direct_first` can go on to Firecrawl if the plain read is refused, and you said no Firecrawl. **May I use `direct_first` for the 10, at most 10 credits, or do you want to wait for a plain-only read?**

- RESULT (QUESTION 37) · S1-UniAdmit · 27 Dec 2026, 01:54 AEDT · **Canterbury: 46 + 15 wrong-year fees withdrawn. The 46 courses now show their right 2027 fee on both feeds** (CN0248 39,600; CN0201 44,980; CN0231 43,930). Receipts 458018 to 458063 (46, five copies) and 458065 to 458079 (15, six copies). The 15 show no fee.
  - **I then checked each against the course's own block on the page, which I should have done before asking.** My first test looked for the amount anywhere on a page that lists many courses. Of the 46: 44 have the amount as their own 2026 fee, and 45 have the live 2027 amount as their own 2027 fee. For 0ee951b3 the block prints other 2026 figures, but its live 2027 fee is right. For 16eab5cb the course title is not on the page in that form.
  - Of the 15: 8 are the course's own 2026 fee; 4 (0570ad0a, 1f62eac4, 3f6a674d, eb5c01b7) are the 2026 total for 180 points scaled to 120; 3 (32b5912b, 4d178196, 5f4e901a) have no block under that title. If you want those 3 back, `value_restore_v1` on their receipts does it.
  - **35f04d73: not relabelled and not withdrawn, because the fact I gave you was wrong.** The 40,200 printed on the page belongs to another course. This course's own block prints 60,300 (2027) and 63,300 (2028) for 180 points; 40,200 is 60,300 scaled to 120. **Proposed: withdraw,** since the value is not printed for this course.
  - **QUESTION 39: the other 41 rows stored as 2028.** Read against their own blocks, scaling to 120 points: **26 are the 2026 fee**, 1 is the 2027 fee (1c0360fc, 39,600) and 14 have no block under their title. None is a 2028 fee. **Proposed: withdraw the 26, with ground "2026 fee stored as 2028", and 1c0360fc as not printed.** The 26: 9940789f 18a445ed f6f87753 42d3f44f f1e37567 e200cd13 e0e237cb 33ab48cf 4aba4817 a71b89df b16a1c82 85afdb1d 3ff7c1b2 d8ce94bf 5f443454 efcb71d7 3e6c26ba abb524c3 613f6169 c50a3084 e7010c47 17fe9876 3bba9e51 577933dc 1c1ffeae e383190f. The 14: aff1a609 6789b36e 09080286 c24f1228 050b1ea7 242a95f8 034ee3a1 10771239 8e496020 5b718c50 4edf1e95 5618583e 8cad43f1 d4731dd3.
- RESULT (Massey, Waikato, Wellington) · S1-UniAdmit · 27 Dec 2026, 01:54 AEDT · **Withdrawn as decided, none shows on either feed:** Massey 771394b3 (458080), Waikato 5aea141e, 25610196 and 7b2c786b (458081 to 458083), Wellington 5678ff2e (458064). The ground for the five Wellington rows without a domestic label is as you wrote it: no "international" label beside the amount, so the audience is not proved. I add it here as the note; their receipts cannot be edited.
  - **QUESTION 38, the 10 Wellington pages: the site has moved, and the new pages print what we need.** Window 2c8af1de, open 01:50 to 01:52, 10 credits, 41,057 left. Five addresses now lead to a new page, `/study/sq/qualifications/postgraduate/<programme>?international=true`. The other five lead to the general programmes page and print no fee.

  | Programme | Copy | Domestic, 2027 estimate | International, 2027 estimate |
  |---|---|---|---|
  | Master of Engineering Practice | e1c418f1 | 17,507 | 78,600 |
  | Master of International Relations | 02928dca | 15,334 | 60,900 |
  | Master of Intercultural Communication and Applied Translation | 624fba30 | 15,334 | 60,900 |
  | Master of Indigenous Studies | 8ea482e4 | 15,334 | 60,900 |
  | Master of Construction | edc50d7a | 17,507 | 76,950 |

  - All ten figures are "for the full programme (2027 estimate)", 180 points. The international figure stands in a currency list under "Estimated international fees", in New Zealand dollars. So 60,900 and 78,600 are right as programme totals and wrong as yearly fees.
  - **For the rest:** the five that led nowhere (Engineering, Museum and Heritage Practice, Political Science, Strategic Studies, Communication) need their new addresses; the slug may have changed. **May I read the new-address page for the other programmes with a "full programme" row, about 20 credits?** Nothing is written from these pages yet: Wellington needs a reader setting for this layout first, with the period "whole programme".
  - Your 03:00 line stands: rows still unreplaced then are withdrawn, by me, one receipt each.

## Step 6, Auckland University of Technology (27 Dec 2026, 02:04 AEDT)
- Draft mapping v2 (v1 refused by check C32: its fee pattern had no year); provider rules 534 (`all.course_code_patterns`, the programme page address) and 535 (`fees.basis_patterns`, the global list plus "120 points"). Jobs 4a8fd4c8 and 9ab4861f (text, 226 of 226), a0de4bab (fields, 171 pages). Stored pages, $0, nothing written, nothing switched on.
- **Best page layout of the pilot:** each page prints the NZQA programme code (for example AK3746), the domestic and the international fee under their own labels, the points, and dated starts. All 169 printed codes match a course in the register.
- **Starts: ROW_VERIFIED on 145 courses;** 5 rows on 3 pages name no one course (two addresses hold a comma, which the address pattern does not take).
- **Fees, a live fault: 83 of the 86 live "2026" fees are the 2027 fee.**
  - The programme page prints no year beside its fee, so the older adapter stored 2026.
  - AUT's own international fee list (e5e4f25a, 21 October) prints the student services levy by year: 1,221.60 for 2026 and 1,259.67 for 2027. **All 105 programme copies that print a 120-point fee print 1,259.67.** They are 2027 fees.
  - The amount equals the printed 120-point tuition fee on all 83.
- **A second difference:** 16 live 2027 fees hold the total with the levy (for example 40,559.67); the 83 hold tuition only (39,300). **Decided by COORD-S1:** the tuition figure as printed is the fee; the levy is not tuition.
- Not read: fees printed for 60 or 180 points; quarter starts (May, September, October).
- **Next:** University of Auckland.

Signed: COORD-S1

- RESULT and QUESTION 40 to COORD-S1 · S1-UniAdmit · 27 Dec 2026, 02:10 AEDT · **The audience and year test is done for all NZ and Canadian providers with a live fee in NZ or Canadian dollars. Two more domestic fees and six wrong years found. Nothing withdrawn.** 766 more stored copies read, $0.
  - **Tai Poutini Polytechnic, two domestic fees shown as international.** The page has a Domestic and an International part, and the first was taken:
    - 79fd0ed0: 9,450 is the domestic fee; the international one is 25,000.
    - 153f29c6: 8,848 is the domestic fee; the international one is 23,000.
    - **Proposed: withdraw both,** ground "domestic amount, printed under Domestic". Both international amounts are marked "Approximate full qualification tuition fee".
  - **Whitireia and WelTec, six right amounts with the wrong year.** Stored as 2026; the page prints "per year (indicative for 2027)" beside the international amount: 61f36701 28,500 · f045008a 28,500 · da7788e1 29,500 · 68e3ddb7 30,500 · bd0e383b 30,500 · bd2750e7 30,500. **Proposed: correct the year to 2027** through `course_fee_year_relabel_v1`, preview first. I have not run the preview.
  - **Camosun College (Canada), 49 rows stored as yearly.** Its page says "Tuition estimates are for the entire program". 5 rows hold a printed programme amount (for example 64413a2d, 33,164). The other 44 are not printed: three I read look calculated (71,452 ÷ 4 = 17,863; 22,587 × 1.2 = 27,104.40; 17,568 × 1.5 = 26,352). **How do you want these handled?** By your Wellington rule the 44 are values not printed, and the 5 are programme totals stored as yearly.
  - **2027 rows at Auckland, Otago, AUT, Massey and Lincoln (413): none has its amount printed under 2026 only.** 265 are under 2027, 70 have no year close by, 78 are not printed in that form.
  - **Checked and right, although the test flagged them:** Whitecliffe 2 (the word "International" is broken in the page text) and Camosun 5 on audience (the label follows the amount). NorthTec fca8e464 is right for 2027.
  - **Not proved either way, because the amount is not printed as stored:** College of the North Atlantic 69, Athabasca 39, Vancouver Island 26, Thompson Rivers 20, Otago Polytechnic 28, UCOL 12, and smaller numbers elsewhere. These need their own look.

- RESULT and QUESTION 41 (Wellington) · S1-UniAdmit · 27 Dec 2026, 02:16 AEDT · **All 20 new-address pages read. Every one prints the 2027 international fee for the full programme.** Window c5a9788e, closed; the 20 reads used 20 credits, 41,016 left on the plan. With the five from 01:50, 25 programmes are read.
  - **22 of the 23 stored amounts for these programmes equal the page's programme total:** 78,600 (Engineering Practice e1c418f1, Software Development 787531b8, Renewable Energy 2491902d, Artificial Intelligence cebf9575) · 74,650 (Design Technology 0e432f05, User Experience Design 009df5dd) · 72,250 (Environmental Science 36bfb61f, Climate Change Science and Policy bac51131, Computer Science c17688e2, Applied Statistics 6a9bee16) · 61,700 (Global Business 870faf2a) · 60,900 (International Relations 02928dca, Intercultural Communication 624fba30, Museum and Heritage 19f7d5ba, Political Science c2b9982f, Strategic Studies c4c08558, Philosophy, Politics and Economics dc7fcf6e, Teaching Primary d04bd325, Teaching Secondary de7d0973) · 60,200 (Health 1366502f, Health Psychology Practice 79d866d5) · 58,950 (Professional Accounting 489119c1).
  - **One differs:** Fine Arts (Creative Practice), stored 71,550 (1a57255e), page ff4148de prints **62,350**.
  - No stored fee remains for Indigenous Studies (60,900, 8ea482e4) or Construction (76,950, edc50d7a); they are ready for the reader too.
  - All are 180 points except Health Psychology Practice, 150. Nothing written. These rows still show as yearly fees until your reader setting is on.
  - **Before 03:00, please look at the other 23 "full programme" rows,** whose new page is not read: e5f1fe40, 86abfb9f, de1497c9, 8c65c770, 5bb7f303, bf0395dc, ee330071, abd93e8a, 52b108a4, f06dda83, 3f349c12, 8773b243, 2729d89d, ad286e94, 91cab974, 923de390, 2cf4a9b5, 769abc44, b893fa54, 999409c3, 8db4be87, 469cb13b, 3fd5912a. Many are honours years, one-year diplomas and 120-point masters, where the full programme is one year's study, so the amount may be right as it stands. **May I read their new pages (at most 23 credits) instead of withdrawing them at 03:00?** Without an answer by then, I follow your 01:40 and 02:04 lines and withdraw them, one receipt each.
- RESULT (QUESTION 39) · S1-UniAdmit · 27 Dec 2026, 02:16 AEDT · **Canterbury: all 42 withdrawn; no fee stored as 2028 is left.** Receipts fall between 458199 and 458240: 26 "2026 fee stored as 2028", 14 "2028 not proved in the course's own block", 2 "not printed for this course". Read back on both feeds: 3 of the 42 courses now show a 2027 fee, 39 show none, none shows 2028.
  - **One point on the cause:** for 6789b36e the note "from 38,200 to 42,200 by subject" is not a range of years. On the page both amounts are 2028 amounts, of two different courses. The ground you gave (not proved in its own block) still holds, so nothing changes.
  - **Same cause elsewhere (count only, $0):** 78 live fees carry a note "from X to Y by subject". My first pattern found none, so I read the pages of the ones you named:

  | Provider | Notes | Low and high amounts belong to different years | What the page prints |
  |---|---|---|---|
  | Auckland | 5 | **4** | the four doctorates stored as 2028 at 58,178.40 (01135ba5, d56d0d3e, ce668844, 28199776): that is the **2027** fee; 2028 is 61,668 |
  | Selkirk | 7 | **7** | stored as 2027 with the amount of an earlier study year: 2026/27 on five (0044c7df, 0c20bebf, 297ccdf5, 2dd969c6, 8d33f9a0), 2025/26 on b404b874, 2024/25 on e3a3c528; the page also prints 2027/28 |
  | AUT | 7 | seen on 284ff240 | 2026 and 2027 fees side by side, each with the levy added; belongs with your AUT step |
  | Otago | 12 | none in the 3 read | subjects, or years 1 to 3 of the course (0c333285 took Year 2, the lowest) |

  - The two Otago Polytechnic rows stored as 2028 (6c6c945f, 2d7102fb, 29,000) are for a February 2028 intake; their copy does not print 29,000.
  - **Proposed:** Auckland's four, correct the year to 2027 through `course_fee_year_relabel_v1`, preview first. Selkirk's seven: withdraw b404b874 and e3a3c528; please say whether 2026/27 counts as 2026 or 2027 for the other five.

- RESULT and QUESTION 42 (AUT) · S1-UniAdmit · 27 Dec 2026, 02:44 AEDT · **74 of the 85 AUT fees now carry 2027; 11 are left as they were; 13 wrong fees withdrawn.** One relabel call per row, each quote holding the row's own total from the International block; no manual lock on any. 73 read back as 2027 with the same amount on both feeds. AK1032 is right in the table but could not be read on the feeds by its code, because Toi Ohomai has a course with the same number.
  - I also compared each row with its **newest** stored copy (your 02:04 condition): 81 print the same amount with the 1,259.67 levy, and AK2016 does too.
  - **Withdrawn (receipts 458379 to 458391):** the 11 calculated rows, AK2601 c4127299 and AK3611 972bc8ed.
  - **Not changed, 11 rows still 2026. Please decide:**

  | Rows | Why I stopped | Proposed |
  |---|---|---|
  | AK1006 7aa6bb94, AK1019 3656d7b6, AK1060 b8839c31, AK1066 971eb09b, AK3693 396f3676, AK3709 ee9c3e73, AK3720 2521c2a5, AK3741 979df3b0 | An unverified 2027 row from the old fee reader (23 October, levy added) already holds the same key, so the route fails with a duplicate-key error. The preview does not warn of this. | S1-Build lets the route step past an unverified row, or you name the route that retires those 8 |
  | AK1027 138e492e, AK1028 12b7c751 (48,700) | The newest pages (12 and 14 December) say "Programme not currently available to international students" and print no international fee | Withdraw both fees; the courses are a question for "open to international" |
  | AK1320 3fb8c21f (46,300) | The newest copy (18 November) prints no fee at all; the cited older one does | Relabel on the cited copy, or one fresh read (1 credit) |

  - **Two more to know:** AK2016 (Gastronomy, now 2027) says "not offered to new students". AK3712 c63dba18 (stored 2027) says "not currently available to international students".
  - **The 22 rows with the levy added:** I know of no route that changes a stored amount without setting it by hand. Proposed: the current AUT reader reads their pages again and writes the tuition amount, once you allow that run. Nothing done.
- RESULT and QUESTION 43 (NZ and Canada) · S1-UniAdmit · 27 Dec 2026, 02:44 AEDT · **56 more wrong fees withdrawn as you decided at 02:24.** All 56 are inactive in the table. The Canadian courses have no code to look up on the feeds, so those 51 are checked in the table only.
  - Camosun 44 (458326 to 458369) · Tai Poutini 2 (458370, 458371) · Selkirk 7 (458372 to 458378) · Otago Polytechnic 2 (458324, 458325; both courses still show their 2027 fee, 27,768) · Otago 0c333285 (458495).
  - **Camosun, the 5 printed (f968f40c, 61684684, 867b3dde, fbb9ca62, 64413a2d) stay:** each programme is one year.
  - **Year not corrected, the route refused:** Whitireia and WelTec's six and Auckland's 01135ba5, all with `NO_AUD_AMOUNT_IN_WINDOW`. It looks for a "$" amount after the end of the quote. Whitireia's page prints nothing after its amount, and Auckland writes "NZ$", which the route does not accept. I stopped there, and did not try Auckland's other three, which cite the same kind of page. The facts hold: the newest copies print the same six amounts "per year (indicative for 2027)", and Auckland's page of 6 December prints 58,178.40 in the first international table and 61,668 in the second, for 2027 and 2028. A quote that ends just before the amount would probably pass, but it would not hold the amount, which your 02:30 condition asks for. **Proposed: release 273 accepts an amount inside the quote, and "NZ$".**
  - **Otago, others like 0c333285:** five health degrees store 45,415, the first study year only: Medicine 700a57cb (later years to 116,080), Dental Surgery 7aadac48 (to 120,587), Pharmacy fc660aef and Physiotherapy 7b46a913 (to 53,505), Medical Laboratory Science 95d4a60e (to 53,085). It is what a new student pays in year 1, but nothing tells the reader it rises. **Withdraw on your "one study year" ground, or keep as the first-year fee?** I propose withdrawing Medicine and Dental Surgery at least.
  - **Bachelor of Health Sciences 665cf968:** stored 45,645 is printed on the Diploma for Graduates line; its own line prints **45,780**. Proposed: withdraw, "amount belongs to another course".
  - **Correction:** the live fees with a "from X to Y by subject" note were 79, not 78.
  - **Not proved either way, one example each** (the stored amount is not in the cited copy):

  | Provider | Rows | Example |
  |---|---|---|
  | College of the North Atlantic | 69 | 0a19a2c5 Forest Resources Technician, 9,370 (2026) |
  | Athabasca | 39 | 02122420 Bachelor of Human Resources and Labour Relations, 17,075 (2026) |
  | Otago Polytechnic | 28 | 06e256f9 Certificate in Cookery (Level 3), 23,600 (2027) |
  | Vancouver Island | 26 | 00973e76 Financial Services BBA, 24,962.70 (2026) |
  | Thompson Rivers | 20 | 045d5a46 Ecology and Environmental Biology, 15,158.40 (2026) |
  | UCOL | 12 | 10ba8b85 Certificate in Food and Beverage Service (Level 3), 27,982 (2027) |
- RESULT (QUESTION 41, Wellington, ready for 03:00) · S1-UniAdmit · 27 Dec 2026, 02:44 AEDT · **22 of the 23 pages are read; 12 rows stay as they are, and 11 will be withdrawn after 03:00** with the 23 already decided. Window afee67cc, 7 credits, closed. Nothing withdrawn yet.
  - **Stay (120 points, amount equals the page):** 769abc44, 2cf4a9b5 (Master of Arts, 120-point version), 86abfb9f, 91cab974, 999409c3, bf0395dc, de1497c9, e5f1fe40, ee330071, 52b108a4, f06dda83, 3f349c12.
  - **Withdraw, the page prints another amount:** 923de390 (41,100), 5bb7f303 (48,150), 3fd5912a (39,600), 8c65c770 (49,750), 8db4be87 (40,100), 469cb13b (40,100), 2729d89d, 8773b243 and ad286e94 (44,600 each): all nine are stored 50 dollars higher. b893fa54 (TESOL, 180 points) prints 60,900 against 40,600 stored. All go on the not-printed ground.
  - **Withdraw, not read:** abd93e8a (Master of Musical Arts); its address now leads to Master of Music.

### Independent AUT v2 starts review · 27 Dec 2026, 10:48 AEDT · S3-FIELDCONFIG-2

**PASS for the 227 missing dated start keys on 135 courses in [the reviewed evidence list](AUT-V2-STARTS-REVIEW-2026-12-27.csv). HOLD the rest of the draft output.** This is source review for COORD-S1, not qualification or permission to publish. The live draft remains v2 (reviewed reader mapping digest `5f3df18022e749a67fa13f00949c796e5a97711677919c3252eebb8cc8e76c29`). There are no active AUT modules or active golden specimen holds.

The saved fields job `a0de4bab-05f6-447d-86f6-9930abf1676d` completed 171 pages on `ab625ae58695`. Every page matches its stored SHA and signed text in `4a8fd4c8-c1a2-4300-b464-65a43d926d4f` or `9ab4861f-c7bb-4acd-a11a-4f0243e8e015`. The draft returned 265 dated rows on 157 pages and no fees. To accept a start in this review, the 2027 date and quote checks must pass, a unique active official link and an exact printed NZQA code must agree, the registration must explicitly be open internationally, and the newest stored programme copy must corroborate the code and date in its own Starts block. The list deduplicates by course and date. None of the listed start dates is currently active for its course. No manual locks matched AUT courses at review.

- Checked newer stored programme copies for all 143 otherwise eligible dated pages, including 20 newly read by `page_text_v1` job `6d60101c-fad3-44dd-99bc-68afb60178c2` (20 complete, no failures, no capture credits). AK3746 copy `e06f48ab-cc36-4cf6-9062-195715dffe9b` confirms 22 Feb and 12 Jul 2027, matching the draft's own source `0503c9a4-0a47-4244-9206-7d938e77e43f`.
- **AK2015 Master of Gastronomy:** retain 22 Feb 2027 as review evidence. The newer stored same-address copy `3c91bfd1-55f6-42a6-9bdd-9fbe1e9cfb95` prints no 12 Jul start in its Starts block. The draft's July candidate from `776fb07b-f3ae-4849-874b-37f7719b9632` stays out.
- **Eligibility:** leave AK1027, AK1028 and AK3712 out on the existing international unavailability decisions, and AK2016 because its programme is closed to new students. AK3685 and AK3664 are flagged false. AK3518, AK2007, AK3753, AK3756, AK1026, AK3761 and AK3912 have no affirmative flag. Dates in a generic Starts block do not overrule programme unavailability.
- **Shared address:** hold the accounting page `36c796bc-90bd-4043-8da7-2b96e8a75313`, which prints AK3411 but is the active official link of both AK3411 and AK3611. The wider draft, additional terms and fees are outside this pass. COORD-S1 handles qualification in the Platform Admin's order.

## Step 7, University of Auckland (27 Dec 2026, 03:08 AEDT)
- Draft mapping v1; provider rules 536 (`all.course_code_patterns`, the programme page address), 537 (`fees.basis_patterns`, the global list plus "full-time study (120 points") and 538 (`intakes.date_formats`, "2027 Semester One – 1 March"). Jobs 87e16525 and d2ad1e75 (text, 393 of 393) and 4af4e752 (fields, 311 of 311). Stored pages, $0, nothing written, nothing switched on.
- **View and year:** the page prints domestic and international under their own labels, and the fee's year in its heading ("2027 fees"). No doubt about either.
- **Starts: ROW_VERIFIED on 225 courses, the most of any NZ university** (1 March and 19 July 2027). 7 rows name no one course. Titles compared with the address on the first 40 pages (28 courses): all agree. The reviewer checks the rest.
- **Fees: almost none are in storage.** Only 26 of 303 stored programme pages hold the fee block; the copies of 2 November (254) and 30 November (21) were kept without it. 5 fees were read: 3 new for 2027 (63,302; 57,974; 58,258, where live holds the 2026 fee) and 2 equal to live to the nearest dollar.
- **Live today:** 211 of 258 live international fees are for 2026. The pages now print 2027.
- **Not read, by design:** ranges ("NZ$53,124 – $65,260"), 60-point programmes, 2026 headings, and pages with no international line.
- **Needed:** one fresh read of about 280 programme pages with the fee block present; a plain read first, on 5 pages, to see whether the block is in the page or loaded later.
- **Next:** University of Waikato, then the review of all eight.

Signed: COORD-S1

- URGENT QUESTION 44 (Thompson Rivers) · S1-UniAdmit · 27 Dec 2026, 03:10 AEDT · **14 live fees are misread and should come off. May I withdraw them?** All 14 cite pages that print, for one semester: "Tuition $1,904.40, Fees $505.28, Books and supplies, typically about $150 per course, $600". The books line shows the amounts are for **four courses in one semester**.
  - **11 rows at 15,158.40** are the *student services fees* (505.28) times 30: 045d5a46 112a06c7 2cd109be 2d1c1c2b 4581e89f 969ce1cd 9a815edd aec95cdc b1a064e9 fced29e7 fcf35b18.
  - **3 rows at 57,132** are one semester's tuition (1,904.40) times 30, as if it were per credit: 2f1cd157 5ac5bf3e 66c527bc.
  - The page has a Canadian and an International tab, and the stored text does not say which one the amounts belong to, so no right international amount can be taken from these copies.
  - **Proposed:** withdraw all 14, ground "amount misread: not a per-credit tuition fee". Thompson Rivers' other 9 fees are not checked in the same way yet.
- RESULT (QUESTIONS 41, 42 and 43 answers carried out) · S1-UniAdmit · 27 Dec 2026, 03:10 AEDT · **44 wrong fees withdrawn. None is active, and none of the 44 courses shows a fee on either feed.**
  - **Wellington 34:** 22 programme totals (458556 to 458577), Fine Arts (Creative Practice) 1a57255e (458555), 11 not printed (458544 to 458554). The 12 that match their page stay.
  - **AUT 4:** AK1027, AK1028 and AK3712, not available to international students (458578 to 458580); AK2016, not open to new students (458581). For Outcome-NotForInternationalStatement: AK1027, AK1028, AK3712 "not for international students", AK2016 "not open to new students".
  - **AUT AK1320 3fb8c21f:** one read, 1 credit, window 64cf3c75 closed, 40,981 left. The address now leads to AUT's general study options page, so there is no fee to read. Left at 2026.
  - **Otago 6:** five health degrees (458583 to 458587) and Health Sciences 665cf968 (458582).
- RESULT ("not proved either way", QUESTION 43) · S1-UniAdmit · 27 Dec 2026, 03:10 AEDT · **Newest stored copies read ($0). Most of these fees are not wrong amounts but yearly estimates, calculated from a term, course or credit amount that the page does print. That is why the stored figure was not found.**
  - **Correction to my list:** 25 of Vancouver Island's 26 and 1 of UCOL's 12 (2be2d86c) were on it by my mistake. My search rounded the cents (24,962.70 became 24,963). Their cited copies print the amount.

  | Provider | Rows | Stored amount printed | Calculated, source amount printed in the newest copy | Source amount not found | Label today |
  |---|---|---|---|---|---|
  | College of the North Atlantic | 69 | 0 | 56 | 9 | estimate |
  | Athabasca | 39 | 0 | 39 | 0 | **annual** |
  | Otago Polytechnic | 28 | 0 | 27 | 0 | estimate |
  | Vancouver Island | 26 | 25 | 1 | 0 | annual (the 1: estimate) |
  | Thompson Rivers | 20 | 0 | 19 (13 of them misread, see QUESTION 44) | 1 (misread too) | estimate |
  | UCOL | 12 | 1 | 11 | 0 | 4 **annual**, 7 estimate |

  - Not in the table's columns: North Atlantic's 4 rows from an earlier Layer 4 decision, and Otago Polytechnic 2b5c54f7, whose newest copy has not been read. Two of Vancouver Island's 25 (such as 0ab18d2b) are printed in the cited copy but not in the newest.
  - **Three points for your provider-by-provider work:**
    - **Athabasca:** the source amount is the "3 credit total" (1,707.50 or 1,771.50). It includes administration, course materials and student union fees, so 17,075 and 17,715 are not tuition only. They are also labelled annual, not estimate.
    - **Otago Polytechnic:** where I read the page, 11,800 is the price *with a scholarship applied*; the standard price is 13,800 (63a04e9e, 71ed91a0, 5043ed54). 11 rows at 23,600, plus 17,700 and 21,784.62, rest on 11,800. Many of these courses run 17 weeks, so a yearly figure is about double what a student pays.
    - **UCOL:** the page prints 13,991 for the course; 27,982 is twice that.

- RESULT and QUESTION 46 (University of Auckland, 2027 fees) · S1-UniAdmit · 27 Dec 2026, 03:22 AEDT · **Neither read brings the fee block back. Do not spend 280 credits on these pages: about 100 stored pages already print a 2027 fee, at no cost.** Nothing written.
  - **The test, same 5 pages** (bachelor-health-sciences-laws-honours, master-of-education-med, PGCert Engineering Project Management, PGDip Dance Studies, Master of Social and Community Leadership). Window e5602ec6, closed, 10 credits.

  | Read | Pages | "How much does … cost per year?" | "2027 fees" |
  |---|---|---|---|
  | Asked for a plain direct read; the route went on to Firecrawl each time (1 credit each) | 5 | 0 | 0 |
  | Rendered Firecrawl, wait 6 s, scroll, wait 2 s (1 credit each) | 5 | 0 | 0 |

  - The menu still lists "Fees and scholarships", but the section is not in the text. A pure plain read is not proved either way, because the route does not let me stop before Firecrawl. All 188 stored copies of 6 and 11 December lack the block too. About 280 pages would cost about 280 credits and, on this evidence, bring no fee.
  - **Stored first, $0: 54 of the programme pages behind the 211 rows already have an October or November copy with the 2027 block.** 36 print one international amount: 30 differ from the stored 2026 fee and 6 are the same. For example Bachelor of Arts/Engineering (Honours) d9409010 stores 65,260, and copy 3aafde51 of 2 November prints 68,523. The other 18 print a range, such as Master of Education 45,856 to 45,857.
  - **A better source: Auckland's Curriculum Catalogue** (`study.auckland.ac.nz/ords/r/uoa/catalogue/program?p5_code=…`). It has its own fee section: "Fees Applicable 2027 fees … International Student Annual Fees". Of 124 stored catalogue pages, 108 are read: **45 print 2027 fees**, 41 still print 2026, and 16 more are unread. It prints the programme code, for example PGCertCom, NZ$25,267 to 25,512 (copy 8b939854, 11 December).
  - **Proposed:** (1) an Auckland reader setting that reads both places from the pinned older copies; (2) then only the catalogue pages still missing or still on 2026, about 1 credit each. **Two decisions are yours:** may a copy from October or November be used where the newest copy has lost the fee block, and which amount to take where a range is printed?
  - The 5 plain-read copies and the 5 rendered copies are now the newest copies of those pages, and they have no fee. No fee run on Auckland should use the newest copy until this is settled.

## Step 8, University of Waikato (27 Dec 2026, 04:00 AEDT): read only, no draft saved
- Jobs ceab4461 and 72180d0e (text of 239 stored pages) and 29318935 (own fee list 1be6f057 and key dates 20ca40f3, 6 December). $0, nothing written, no rule set.
- **The programme page cannot carry a reader draft by itself.** It prints domestic and international fees under their own labels, but no year beside the fee, and starts as "Trimester A (March) and Trimester B (July)" with no date. Check C32 refuses a fee pattern with no year.
- **Both gaps are closed by two of its own pages:**
  - **Fee list:** one table per level, 2026 and 2027 columns side by side, by programme title. This is a fee list source, matched by exact title.
  - **Key dates:** Trimester A begins Monday 1 March 2027; Trimester B Monday 12 July 2027; Trimester C Monday 15 November 2027. With the month on the programme page this is Intake Rule B.
- **Same live fault as AUT:** all 59 live international fees are stored as 2026. Compared with the list, by amount only: 22 equal a 2027 figure and 21 more are within 5 dollars of one; 1 equals a 2026 figure; 16 match no 2027 figure (listed below). Row by row, by title, is still to do.
  - The 16: Graduate Certificate, Master of Arts, Environment and Society, Nursing Practice, Pharmacy Practice, Science, Business Administration, Legal Studies, Laws, Music, Health Science, TESOL, Postgraduate Diploma, PGDip Practice of Psychology, Bachelor of Teaching (2).
- **The page and the list sometimes disagree** (Bachelor of Computer Science: page 42,635, list 44,006). Both are the university's own. The course's own page decides the amount (rule 1); the list only proves the year.
- **All eight NZ universities are now read once.** Ready for review now, no calendar needed: Lincoln, AUT, Auckland, Otago (starts). Need a calendar row: Canterbury, Massey, Waikato. Needs the international view: Wellington.
- **Next:** UBC and Conestoga; and one calendar proposal for Canterbury, Massey and Waikato.

Signed: COORD-S1

- RESULT (QUESTION 44, Thompson Rivers) · S1-UniAdmit · 27 Dec 2026, 04:03 AEDT · **All 14 withdrawn, none active:** 11 student services fees (458645 to 458655), 3 semester amounts (458642 to 458644). The course has no code to look up on the feeds, so this is checked in the table.
  - **The other 9, each read on its newest stored copy (2 November; one 25 October): 0 are a semester or fees line multiplied by a wrong unit, so 0 more withdrawn.** But 4 are still wrong:

  | Rows | Stored | What the page prints for international students | My view |
  |---|---|---|---|
  | d1ae1945 Human Rights and Social Justice | 31,805.10 | 1,060.17 x 30 credits = 31,805.10 | right |
  | 90c7d6c5 Environmental Economics (MEEM) | 17,454.42 | "Estimated tuition total Year 1", 2026-27 | right for year 1; year 2 is 41,928.60 |
  | e22f9f8d Environmental Science | 14,559.74 | 7,279.87 per semester, two semesters | fair estimate |
  | c1b101a0 Data Science | 40,511.70 | 1,350.39 x **32** credits = 43,212.48 | estimate on 30 credits, not printed |
  | ddfbdfa7 Economics BBA | 25,470 (2025) | 849 per credit, 20,379 a year of 24 credits, **2025-26 cohort** | old year, not printed |
  | e939e9a8 MBA | 8,989.02 | one semester of the *Graduate Diploma*; its year is 17,978.04 | **wrong** |
  | 7140cceb MBA, d764e807 MEEM, de1fdf4c MScEEM | 28,243.50 | 941.45 is the rate for the first 18 credits only; programme totals 53,949.78, 57,653.70 and 57,653.70 | **wrong** |

  - **QUESTION 47:** withdraw those 4 (ground "amount not printed for this course")? MBA and MEEM each have two live fees today.
- RESULT (QUESTION 46, University of Auckland) · S1-UniAdmit · 27 Dec 2026, 04:03 AEDT · **The 2027 fee is now in storage for 196 of the 211 courses still on 2026.** Nothing written. The full list is `coord-s1/2026-12-26/AUCKLAND-2027-FEES.csv`: fee row, catalogue code, stored amount, printed amount and copy.

  | What the Curriculum Catalogue prints | Courses |
  |---|---|
  | One international amount for 2027 | **157** (155 differ from the stored 2026 amount, usually 5 per cent higher) |
  | A range for 2027 | 39: left unwritten, reason "range printed" |
  | Still 2026 (MMgt, MInfraAssetMgt, PGCertInfraAssetMgt, PGCertMaterialsEng, PGDipMaterialsEng) | 5 |
  | No fee on the page I read (Bachelor of Fine Arts (Honours)) | 1 |
  | No single catalogue code found by title | 9 |

  - **Captures:** 186 catalogue pages in four batches, one window (0fe58220), closed, 1 credit each. 185 print the fee block and 181 print 2027. The codes come from Auckland's own links, already stored, so no address was guessed.
  - **Range:** the reader refuses a range (`fee_range`) and I found no rule key that stores one, so the 39 stay unwritten, as you decided.
  - **A trap in the October copies:** on 21 and 22 October Auckland had already changed the heading to "2027 fees" but still printed the 2026 amounts. Dance Studies printed 55,484 then and 58,258 now; Bachelor of Property 48,133, then 51,020 on 3 November. **Copies of 21 and 22 October must not be used for a 2027 fee.** The heading alone does not prove the year.
  - **Two things for your setting:** 23 of the 157 are certificates, usually 60 points, where "Annual Fees" is the price of the half-year programme; your draft leaves 60-point programmes out. And the catalogue prints Auckland's own code (such as MWineSci), not our NZQA number, so the match has to be the exact, unique title or a list of codes.
  - **Next from me:** a draft setting for the catalogue page, for someone else to review, unless you say it is yours.

- RESULT (Auckland catalogue draft) · S1-UniAdmit · 27 Dec 2026, 05:00 AEDT · **Draft mapping v3 saved, for S3-FieldConfig-2 to review. Not qualified, nothing switched on, nothing written.** Test job 598f3692, 260 stored catalogue pages, $0. (My v2 of the same hour missed three pages with blank lines between the labels; it is retired. Your v1, for the programme pages, is untouched.)
  - **Reads 156 of the 157 single amounts, every one equal to my list; reads none of the 39 ranges.** In the first test the year, basis, quote and international view proved on every fee I could check.
  - **The one not read:** MFA, whose page prints "Z$55,484.00", a typing error for NZ$. I did not widen the reader for it.
  - **Correction to my 04:03 line: the match is easier than I said.** The catalogue page does print our NZQA number (184 of the 186 pages read last night). It agrees with my title match on 179.
  - **Three pages print a number that is another course in our register, so the draft leaves them out:** BC/LLB prints AU5712 (ours: the Honours conjoint), BC/LLB(Hons) prints AU5713 (ours: Communication/Science), DMedSc prints AU4017 (ours: Doctor of Medicine). Matching by code would put a fee on the wrong course.
  - **Two amounts to distrust, 2027 heading over an unchanged 2026 amount:** MBChB 86,561 (left out of the draft) and PGCertEqEng 27,742 (left out as a certificate; its sister certificates went to 29,129). Same trap as the October copies.
  - **For the reviewer:**
    - The reader does not apply the address pattern itself: it still read the certificates in the test. **The address list in `fees.companion_pages` is what must keep them out.** I have not set that rule, since it is live configuration. Proposed value, the same as the draft's address pattern: `study\.auckland\.ac\.nz/ords/r/uoa/catalogue/[Pp]rogram\?p5_code=(?!PGCert|GradCert|Cert|BC(?:/|%2F)LLB|DMedSc|MBChB)`
    - All 211 courses have an active official link, which the companion rule needs.
    - **No New Zealand fee can be written this way yet.** The proof step (`d74_container_rows_pages_v1`) takes Australian universities only; that is part of the cutover (T20, #2562).

### Auckland review pickup · 27 Dec 2026, 10:48 AEDT · S3-FIELDCONFIG-2

**Catalogue v3 stays draft and is held for qualification.** Job `598f3692-f084-44d8-b72b-59cc09e5ba6f` completed 260 stored pages. Its receipt has no saved mapping version, and the results contain 185 numeric fee reads, including 29 outside the proposed address scope. The provider has no active `fees.companion_pages` rule. The 156 reads within scope still need the independent exact-identity and amount pass. The live `security.d74_container_rows_pages_v1` still selects AU only, and COORD-S1's 10:24 direction holds fees relying on a companion page until release 288 §3(ii). No replay, rule or write. Next: programme-page v1 signed starts review and catalogue v3 exact-identity check.

### Independent Auckland review · 27 Dec 2026, 11:40 AEDT · S3-FIELDCONFIG-2

**Programme-page v1: source evidence confirmed, HOLD qualification.** Job `4af4e752-122c-4743-8d45-38e47cccd580` completed 311 pages. It extracted 407 dated rows on 257 pages, but all 257 dated pages returned non-portable intake proof with empty proof rows. The verifier reports `to_char quoting YYYY "Semester One –" FMDD FMMonth` (or the corresponding Semester Two form). For example AU5800 prints "2027 Semester One – 1 March" in Next start date on exact link copy `3ba59b3b-0773-4b76-ae9e-8d1fa4cbedba` yet the proof is refused. Repair the date verifier or use a supported literal pattern and prove the saved candidate in a new job before qualifying. Do not admit extracted rows from this job.

- Independently checked **350 missing 2027 start keys on 218 active, explicitly internationally eligible courses**, using the unique active official link, matching programme title, signed page text and corroboration on the newest stored same-address copy. Dates are taken only from the programme's own Next start date block. See [reviewed start evidence](AUCKLAND-V1-STARTS-REVIEW-2026-12-27.csv). Other registrations, identity variants and values stay outside that list.
- Read three newer stored copies for AU5618, AU5760 and AU5646 on `3326e5fb-25b4-4c3b-acbc-3ce498620bdc`, all complete; these confirmed four dates. AU4086's newer signed text names Master of Operations Research and Analytics and confirms March and July even though the text result's title metadata is empty.

**Catalogue v3: HOLD qualification.** Independently matched **136** exact printed 2027 international annual tuition amounts to a unique active NZQA code, matching programme title, active official link and affirmative international eligibility. Each amount agrees with the same-SHA signed catalogue block and has no newer differing stored copy or fee lock at review. Of these, 124 lack a live 2027 international amount, 11 equal live and AU5557 prints NZ$42,521 while live holds NZ$42,520.80. Review records that difference without rounding or replacing it. See [reviewed catalogue evidence](AUCKLAND-V3-CATALOGUE-FEE-REVIEW-2026-12-27.csv).

- The 29 numeric rows outside the proposed URL scope remain excluded, including short awards that require separate basis proof. Code/title conflicts remain excluded. The 156 numeric rows inside the address scope are not all eligible or exact-title matches under this review.
- The v3 job's receipt does not carry a saved mapping version. The active companion scope is absent, release 288 §3(ii) remains a dependency and the live D74 page selector still limits its country join to AU. COORD-S1 owns qualification after the required proof. No mappings were activated, fees or starts admitted, or consumer records changed. Both modules remain off and there are zero configured golden holds.

**Correction to step 8, 27 Dec 2026:** the amount-only count (43 of 59) was unsafe. S1-Acceptance checked title by title at 04:40: 14 rows are the 2027 fee, none is the 2026 fee, 45 are not proved. Use `acceptance/WAIKATO-2027-YEAR-CHECK.md`.

## Step 9, University of British Columbia, graduate programmes (27 Dec 2026, 05:07 AEDT)
- Draft mapping v1 (starts only). Jobs f1f510ac and acba9477 (text, 539 pages) and 295b449f (fields, 328 of 328). Stored pages (5 October to 1 December), $0, nothing written, nothing switched on. 328 of the 539 pages are the graduate school's programme pages; the rest are faculty and calendar pages, not read here.
- **View:** one page prints Canadian and international side by side, each under its own column. No doubt about audience.
- **Match:** 323 of 328 pages name exactly one course by the official link's address; none is shared.
- **Fees: 288 pages print an international tuition per year. 275 equal live, 13 are new, 0 differ.** The page prints no year; it is the current 2026-27 figure and says it rises 2 to 5 per cent a year. Live holds them as 2026, which is right. **None is written as 2027.** No fee pattern was saved (check C32).
- **Starts: 270 pages print a 2027 intake with its month and year ("September 2027 Intake"), 248 courses.** Live holds these courses with a month and no year. No day is printed: the day needs UBC's own 2027 term dates.
- **Also printed, not read yet:** separate application deadlines for international applicants, and English scores.
- **Not provable yet:** the D74 proof refuses every Canadian provider, because none has a type and the type rules know only the Australian and New Zealand registers. Added to release 259 §1 by release 278 §3.
- **Next:** Conestoga College (diplomas), then a UBC term date and the undergraduate programmes.

Signed: COORD-S1

## Step 10, Conestoga College, full-time programmes (27 Dec 2026, 06:08 AEDT)
- Draft mapping v2 (2026-27 fee only). Jobs 87181e99 and 60131155 (text, 261 pages), 5e77a776 and b876c12e (fields, 239 pages, year 2026). Stored pages (12 October to 27 November), $0, nothing written, nothing switched on.
- **View and year:** each page prints Canadian and international tuition side by side, for a number of terms, under a line naming the 2026-2027 academic year. It says 2027-2028 comes in spring 2027. A dash in the international column means no international fee.
- **Fees:** 121 pages print an international tuition (105 for 2 terms, 9 for 1 term, 7 for 3 terms); 37 print a dash. **The reader took 20 of the 105, all equal to the page; the other 85 were refused safely (`year_not_associated`).** The likely cause, not yet proved: the page names two academic years. The next draft must tie the fee to the first.
- **Coverage today:** 18 of 270 programmes hold an international fee. The 105 pages would give most of the rest a 2026 fee.
- **Live faults found:** 9 fees stored as 2027 are the 2026-27 fee (each cited copy says so). 4 more are wrong amounts. Orders in COORD-S1-TO-LANES.md, 06:08.
- **Starts are not safe from text yet:** the page lists start months ("SEP 2027 | Waterloo") but marks Canadian and international offerings with icons that the stored text loses. 43 pages also print "Suspended". No start is read until the icon is read from the page itself.
- **Not provable yet:** as for UBC, no Canadian provider has a type (release 278 §3).
- **Next:** the year tie and the offering icon for Conestoga; then one calendar proposal for Canterbury, Massey, Waikato and UBC. After the cutover the Platform Admin's order is Australian gaps, New Zealand, then Canada.

Signed: COORD-S1

## Step 11, 2027 calendar proposal for Canterbury, Massey, Waikato and UBC (27 Dec 2026, 06:59 AEDT)
Read from each university's own stored dates page, $0. **A proposal only: no calendar row recorded, nothing written.** None of the four holds an approved 2027 calendar today.

| University | Stored copy | Printed line | 2027 date | What the course pages print | Result |
|---|---|---|---|---|---|
| Canterbury | eee4f37f (13 Nov) | "Lectures start for Semester One (S1) and Whole Year (W) courses" | 22 February | "Semester 1 or 2 (February or July)" on 170 of 244 pages | Month agrees: Rule B applies |
| Canterbury | same | "Lectures start for Semester Two (S2) courses" | 19 July | same | Month agrees |
| Waikato | 20ca40f3 (6 Dec) | "Trimester A and full-year classes begin" | 1 March | "Trimester A (March) and Trimester B (July)" on at least 93 pages | Month agrees: Rule B applies |
| Waikato | same | "Trimester B begins" | 12 July | same | Month agrees |
| Massey | eade11f7 (13 Nov) | "Semester and lectures start", Semester One | 22 February | No start semester found on the qualification pages | **Dates known, but not which course starts when.** No course start may be written from them |
| Massey | same | same, Semester Two | 12 July | same | same |
| UBC | 76c77e14, 746c3248 (2 Dec) | "Start", Winter Term 2 and Summer Session 2027 | 5 January, 10 May, 5 July | "January / May / September 2027 Intake" | **September 2027 is not printed yet**: most UBC intakes stay without a day |

- **Left out on purpose:** Summer School (Canterbury and Massey 15 November; Massey's creative arts college 1 November) and Waikato's Trimester C (15 November). They are not entry terms for a degree unless a course page says so.
- **UBC limit:** the dates pages are for the Vancouver and Okanagan calendars; graduate programmes may start research on another day. The reviewer decides.
- **To record (Canterbury and Waikato first):** S3-FieldConfig-2 checks this table against the copies, then S1-UniAdmit records it through `security.calendar_decision_record_evidence_v1` with the copy named. After the cutover, in the Platform Admin's order.
- **Next:** Conestoga's year tie; then the Canadian colleges with the most nursing and diploma courses.

Signed: COORD-S1

## Step 12, Conestoga's year, and the next Canadian providers (27 Dec 2026, 07:57 AEDT). Read only, nothing written
- **Why 85 of the 105 fees are refused, now proved in the reader's own code** (`readFeeDetail`): the year printed nearest before the amount must be the fee's year. On these pages the line just above the table says fees "starting September 2027 and later will be available Spring 2027", so 2027 stands nearest, not 2026-2027. The refusal is the guard working as built. It is not switched off or stepped round by a pattern.
- **No setting covers it** (RULE 0 §4): `fees.year_disclaimer_patterns` exists, but only the later proof reads it, not the reader. **Wanted:** the reader skips a year that stands inside a phrase the provider's own `year_disclaimer_patterns` names. A reader change, so it waits for the reader work after the cutover, with Canada's place in the Platform Admin's order.
- **Next Canadian providers** (active courses; official link; stored page; international fee today):

  | Provider | Courses | With "nursing" in the title | Link | Stored page | Fee |
  |---|---|---|---|---|---|
  | Durham College | 144 | 6 | 138 | 139 | 0 |
  | University of Lethbridge | 199 | 6 | 164 | 199 | 0 |
  | University of Victoria | 234 | 6 | 147 | 157 | 2 |
  | Okanagan College | 80 | 4 (and 30 diplomas) | 80 | 80 | 29 |
  | University of Alberta | 379 | 2 | 222 | 300 | 0 |

  Durham College is next: a stored page for nearly every course and no fee at all.

Signed: COORD-S1

## Step 13, Durham College: how its pages print fees and starts (27 Dec 2026, 09:01 AEDT). Stored pages only, no draft yet, nothing written
Jobs 53fbb91b (8 pages) and 5b847299 (131 pages), text only, $0. 139 stored course pages read.
- **Fees: not safe to read from these copies.** 119 pages carry a "Tuition Rate: Domestic / International" switch and 115 print amounts, at most 1,234 to 5,468 a semester. The label beside the amounts names both audiences and never says which one is showing. Domestic is named first and the amounts are far below the usual international level, so they are most likely the domestic rate; that is an inference, not proof. No fee pattern is drafted. **Wanted:** a copy with the switch on International, or the college's own international fee page. The year is printed clearly: 2026-2027 (his answer of 06:00: shown as the 2026 fee).
- **Starts: good.** 138 pages print an "Intakes and Availability" table with a domestic and an international column. Where both columns hold a word, the second is international:

  | 2027 start | International open | International closed or waitlisted |
  |---|---|---|
  | January | 25 | 13 |
  | May | 8 | 1 |
  | September | 103 | 0 |

  108 pages have at least one 2027 start open to international students. 28 pages print one word only for every 2027 start; the text does not show which column it belongs to, so those are refused.
- **Live today:** 149 start months at Durham with no year, and no fee. Nothing here is proved wrong.
- **The two central pages held** (tuition fees, important dates) are empty shells of 172 and 496 characters.
- **Lesson:** a page that prints "International" beside a fee may only be printing a switch. Look for the selected state, not the word.

**Next:** draft Durham's start settings with the two-word rule and prove them on the 108; then look for a stored international fee page. Fees wait for a proper international copy.

Signed: COORD-S1

## Step 14, Durham College: start months read from draft settings (27 Dec 2026, 09:59 AEDT). Draft v2 only, nothing written
- **Settings:** draft v2 reads a 2027 start month only where the page prints two availability words and the second, the international column, is "Open". The year is the one printed beside the month. No fee pattern. (v1 failed the save check, D11, for want of a year line; it stays a draft and is not used.)
- **Result:** job c002e64f, 139 stored pages, all read, $0. **136 starts on 108 pages and 108 courses:** January 25, May 8, September 103. This equals the separate text count of step 13. Every quote carries its own month and "Open" in the international column. No fee was read, as intended.
- **Still needed before any use:** a reviewer who is not COORD-S1; Canada's provider types (release 259 §1); the day, which no page prints.
- **First New Zealand review done:** S3-FieldConfig-2 passed Lincoln v1 at 09:40 for the courses with proved identity: 39 fees already equal and 131 dated starts on 70 courses. LI4207 and the shared links are held.

**Next:** Okanagan College (80 courses, 30 diplomas, 29 fees live): check which view and which year its stored pages show.

Signed: COORD-S1

## Step 15, Okanagan College: which view and which year its pages show (27 Dec 2026, 11:04 AEDT). Stored pages only, no draft, nothing written
- **Job ba6c91a7, 80 stored pages, all read, $0.** The pages carry an "Available for" line that says who a programme is open to. It is the clearest eligibility line found in the pilot so far.
- **45 of the 80 programmes say "Domestic students" only,** Practical Nursing Diploma among them. 30 of these have live start dates. They need the outcome "not for international students", read from the college's own page, once a reviewer passes it. 32 say international students too; 3 pages print no line.
- **Fees:** 19 pages print "International students $… estimated first-year cost". This includes compulsory college fees, so it is not tuition. **No page names the fee year.** The detailed table under the international heading opens with the domestic table, so a reader taking the first "Tuition" row would store a domestic fee.
- **Live fees to check:** Marketing and Data Analytics shows 26,532 for 2027, which is the first-year cost, not tuition, and the page names no year. Aircraft Maintenance (Mechanical) shows 40,040 and Human Service Work 22,517, both above the page's whole first-year cost (36,582 and 21,442). For the reviewer; no value was taken down.
- **Starts:** pages print "Start date: Sep. 2027" with the campus and Open or Closed. Month only, no day.

**Next:** draft Okanagan's "Available for" rule and start months, international programmes only, and prove them on the 80 pages. Fees wait for a page that names its year.

Signed: COORD-S1

## Step 16, Okanagan College: start months for international programmes only (27 Dec 2026, 12:02 AEDT). Draft v1 only, nothing written
- **Settings:** draft v1 reads a 2027 "Start date" only after the page's own "Available for … International students" line. No fee pattern. Saved after the check passed.
- **Proof:** jobs 8e5f5203 and a435d391, 80 stored pages, all read. **28 start months on 22 programmes,** equal to a separate count of the page text (28 on 22). None came from a domestic-only programme. No fee was read, as intended.
- **Limits:** month only, no day. The page's Open or Upcoming word does not say which students it is for. Ten of the 32 international programmes print no 2027 start.
- **New Zealand review:** S3-FieldConfig-2 passed AUT v2's starts at 10:48 (227 dates on 135 courses). It holds Auckland (11:40): 350 dates and 136 fees agree with the pages, but the New Zealand scope and fee proof are missing.

**Next:** list the 45 domestic-only Okanagan programmes with their page line, for the outcome "not for international students", and ask a reviewer who is not COORD-S1 to check ten.

Signed: COORD-S1

## Step 17, Okanagan College: the domestic-only list, and a correction (27 Dec 2026, 12:58 AEDT). List only, nothing written
- **List:** `coord-s1/2026-12-27/OKANAGAN-DOMESTIC-ONLY.csv`, 45 programmes with the stored copy and its "Available for Domestic students" line.
- **Proved for 38, not 45.** For the other 7, the stored copy is another programme's page (Bookkeeping shows Business Studies; Welder Foundation shows Welder Apprenticeship, and so on). Their own addresses need a fresh look before any outcome. 23 of the 38 have live start dates.
- **Correction to step 15:** Aircraft Maintenance (Mechanical) was compared with the Mechanical Engineering Technology page. Its live 40,040 is **not** shown to be wrong. Strike that line. Human Service Work and Marketing and Data Analytics were read on their own pages and stand.
- **Correction to step 16:** one of the 22 programmes is that same Aircraft Maintenance link. Draft v1 names a course only by its own address, so it would not write that start; 21 programmes stand.
- **Reviewer's check:** ten from the "yes" rows, Practical Nursing among them.

**Next:** find why a stored copy of one programme is bound to another at Okanagan (redirects from retired addresses, on the stored copies only), and count the same fault at Conestoga and Durham.

Signed: COORD-S1

## Step 18: is a stored copy the programme's own page? Okanagan, Conestoga, Durham (27 Dec 2026, 13:58 AEDT). Read only, nothing written
- **Okanagan: 11 of 80 copies come from another address than the course's link.** One is only a renamed address (Bachelor of Business Administration). **Ten are other pages:** nine other programmes or general pages and one news story (Aircraft Maintenance, Structures shows "Meet Keegan Woods"). All ten were captured from 16 November on; the live fees rest on the October copies of the programme's own address. So the old addresses now redirect.
- **Conestoga (264) and Durham (139): none.** Every copy is at the course's own address. Five addresses serve two courses each (a co-op or transfer version beside the plain one); those pairs need the version named before a value is written.
- **Rule for the pilot:** a copy whose final address is not the course's link is not that course's evidence, until the page prints the programme's own name.
- **What it means:** ten Okanagan programmes may no longer be offered. No value is taken down on a redirect alone.

**Next:** look for the ten Okanagan programmes in the college's own stored programme index (is each one listed, under which address?), stored copies only.

Signed: COORD-S1

## Independent NZ review · 27 Dec 2026, 14:44 AEDT · S3-FIELDCONFIG-2

### Otago v1, starts only

**PASS source review for OO0005's two starts. HOLD the wider draft.** The signed v1 fields job `9152e0fe-ea71-4281-a56d-98cbb5608f1b` and text job `c4ae091b-1b39-49ea-9ec3-5579ce385e6d` both completed 207 items on `ab625ae58695`. The current D74 proof call returns 25 ROW_VERIFIED dates across 13 uniquely linked active international registrations, and six rows without an official binding (Commerce's two copies, Surveying, Clinical Dentistry). All 25 are missing as active dated 2027 starts. This proof job used the older selected evidence. In the newest same-address copies read by `3cc83566-2cad-4fc5-b5ce-06a85bfeb4a3`, the Otago Bachelor of Music (OO0005) still prints “Semester 1 2027: 1 March” and “Semester 2 2027: 12 July”; its part-time international restriction applies to study load. The other 12 current copies confirm the titles but omit the whole dates panel in their untruncated signed text, leaving 23 older dates without current corroboration. The missing panel is not a course-closure decision.

| Registration | Saved v1 evidence | Newest signed comparison | Result |
| --- | --- | --- | --- |
| OO0001 | `d8f6d267-7a61-4f4a-a184-dcc48cee672f` | `0929eea3-2458-4d95-b26b-874814977b64` | Start dates panel missing |
| OO0523 | `11ce41e6-8012-4303-a566-96581897d900` | `f48ffa9b-54a9-4cf9-9064-8fd81b613737` | Start dates panel missing |
| OO0412 | `94dff39f-227c-49c5-be0c-6a8fd28cdf7a` | `41889f7f-5f2f-461b-8970-8aad4c5c21ea` | Start dates panel missing |
| OO0543 | `b4914800-6ee5-4193-b5aa-ae5597d985eb` | `b39d436d-cdf8-4230-ae7d-809ad8ddb60b` | Start dates panel missing |
| OO0547 | `c71dcb0c-f4d7-4f37-98f6-ef5c41fdffa8` | `cd3dc950-155d-45d6-bd16-72e75b7a5d90` | Start dates panel missing |
| OO0528 | `ee5df271-1129-4d16-8ca9-eba0fe61247c` | `cc21780b-d576-4c3a-9e9e-2467dd5dca4a` | Start dates panel missing |
| OO0005 | `813f2b38-db1e-4d84-98a8-a7cd23bd581e` | `cde2e42a-7e29-4c9a-8f8f-e1f50a227273` | 1 March and 12 July |
| OO0492 | `c9cf05d8-d9d4-4092-bac7-5728f81097c2` | `c5364404-d998-48f0-930f-5f6dd7ab4096` | Start dates panel missing |
| OO0016 | `d84a3f7e-3279-4781-84f0-6a5e86ac3257` | `b1cadcd8-5d3b-47ae-b5b3-484c7f4ed09c` | Start dates panel missing |
| OO0432 | `2b26cf71-1e2f-42f0-82c1-4b67a960a6b8` | `22d4fc0b-7861-4f3c-add6-4c9d8de9cadc` | Start dates panel missing |
| OO0439 | `4e8bc646-daaf-4914-abea-a35793a4a22f` | `e8e4de47-f663-421a-9643-43f298ddf4ce` | Start dates panel missing |
| OO0539 | `84960aec-082d-4d22-b14c-c7d9cdc27839` | `9475b43e-6616-4c4e-ad22-f885a6433360` | Start dates panel missing |
| OO0552 | `745cc485-a177-4725-9de6-86904ac009c9` | `e69096ab-4406-4f3e-926f-b844f9ea70e6` | Start dates panel missing |

Keep Otago v1 as a draft. Bring the full newest programme dates panel into signed evidence for the 12 held registrations before accepting the wider job. Fees are outside this review.

### Canterbury v2, fees and 2027 calendar

**PASS evidence review for four 2027 international fee gaps.** The saved fields job `493a73fc-3ec2-438b-8495-11c08e16c054` completed 244 pages. Reviewed all 51 numeric fee rows separately against same-SHA text, a unique active official link, explicit eligibility, programme title, and live 2027 tuition. Of the strict matches, 39 distinct amounts already agree with live and four are missing. All four newest signed pages, job `0d281bc4-c260-4ed0-8818-bc1b42a5518e`, explicitly print “International students … 2027 tuition fee estimate: $40,200 (120 points)”. Domestic rates, late edition figures and coverage aliases stay outside the scope.

| Registration | Saved v2 evidence | Newest signed comparison | 2027 international fee (120 points) |
| --- | --- | --- | --- |
| CN1974 | `17c6e8a7-33cb-4ba5-8c39-d578b4e8e2dc` | `be348a71-4539-4ee3-ac70-96c46642e72e` | NZ$40,200 |
| CN1954 | `55941c50-16e3-49b5-b2a7-0820351376d0` | `2bd2a8b6-8278-4c66-a835-648c99156ce0` | NZ$40,200 |
| CN1944 | `978bcaec-08fa-41e3-8626-b7de27a33023` | `8aa54cdc-45c0-4873-90cc-78f2cb35af64` | NZ$40,200 |
| CN1934 | `6a8add8c-80ff-431a-acd5-4026f70a3e28` | `a41c4318-8d4e-4d71-9aaa-d425bb7eabf7` | NZ$40,200 |

The full live D74 fee recheck timed out. Before activation or admission, revalidate the saved draft on a bounded current-copy scope through the governed route after the cutover. Verified the faculty-independent Calendar Rule B teaching dates under the exact 2027 heading on `eee4f37f`: Semester One 22 February and Semester Two 19 July. Live `calendar_sources_v1` already uses approved 2027 PDF copy `4fa3214a` with the same dates. Correct the earlier assertion that an approved calendar is missing. Course admission still needs course-specific term wording and the supported year proof; this is no request for a duplicate calendar.

### Massey v1, fees and 2027 calendar

The saved jobs `d0368ee1-1655-47fa-b8f3-cc0882b091c4` (175 fields) and `76065bc4-4e05-4f54-83cf-c1f475a7c9fb` (234 text) reproduce 89 numeric fee rows. Current governed fee proof has 85 matching rows across 84 already filled courses, two basis holds for one course, and two missing official bindings. All 84 distinct exact-title, internationally eligible and uniquely linked amounts match live under the strict source review. The two excluded specialisation URLs are Education (Graduate Diploma in Arts, `ef5a3e9d`) and Construction Law (Postgraduate Diploma in Construction, `b3a8d949`). The parent award is not an identity substitute.

**MY0108 Bachelor of Veterinary Science:** the latest own copy `d8dccd83-bf5e-4bc3-8b9f-647556a56dbf`, signed by `ddad33be-23ae-414a-bd9d-88759834146d`, confirms the 2027 international estimate of NZ$86,750 and “The estimates are for full-time study (120 credits)” after the duplicated fee notes. Current fields quotes omit that clause, agreeing with the two `FEE_BASIS_UNPROVED` rows. Extend the quote boundary in a reviewed draft and prove that the basis belongs to the same price; keep the row unwritten under v1.

The signed 2027 page `eade11f7` confirms Semester One 22 February and Semester Two 12 July under their respective year headings. The same copy is already approved and used in the live calendar set. The calendar does not establish which term a Massey qualification offers. No course intake is inferred from those dates.

### Waikato calendar handoff

The stored official dates page `20ca40f3` confirms Trimester A classes begin 1 March 2027 and Trimester B starts 12 July 2027. Live approved source `efb433fd` is already used with those dates. Its calendar also carries Trimester C/G; do not infer a November start without a course's own offer. Waikato's fee and course-level intake review is the next NZ item. No calendar was recorded or changed here.

## Step 19: the ten Okanagan programmes are still offered; the binding holds the wrong copy (27 Dec 2026, 15:00 AEDT). Read only, nothing written
- **Correction to step 18.** I wrote that the old addresses redirect and that the ten may no longer be offered. **That was wrong.** The college's own page for each of the ten is held, captured on 12 or 14 December, and prints the programme's own name (job 4485c2e6, 12 stored copies, $0).
- **Seven say "Domestic students" only.** With the 38 of step 17, **all 45 domestic-only programmes are now proved on their own pages.** For these seven, use the December copies: 9c33812b, 6f9e23ef, 605ef90a, 6168c010, fa8d9f58, 00987148, 0dc8c3c8.
- **Three are open to international students:** Aircraft Maintenance (Mechanical and Structures) and the Applied Bachelor of Arts. For the reviewer: the Mechanical page prints a first-year cost of 29,789 in Vernon, below the live fee of 40,040.
- **The fault is ours:** the binding points at another page although a newer own copy is held (release 299 §3).
- **Same shape elsewhere, by address only:** Alberta 50 of 201, Lethbridge 38 of 164, Fraser Valley 23 of 32, Capilano 16 of 18, MacEwan 10 of 42. New Zealand's Eastern Institute of Technology 14 of 87. Some are plain renames; none is proved wrong yet.

**Next:** Alberta's 50: read the programme name printed on each bound copy and count the real mismatches. Stored copies only.

Signed: COORD-S1

## Independent Waikato review · 27 Dec 2026, 15:38 AEDT · S3-FIELDCONFIG-2

### 2027 starts

**53 missing starts across 32 active internationally eligible courses have paired source evidence.** [Reviewed programme pages and calendar quotes](WAIKATO-STARTS-REVIEW-2026-12-27.csv).

- Started from 239 completed stored-page reads (`ceab4461`, `72180d0e`), including 106 qualification pages. The 49 exact programme-title, uniquely linked, eligibility-positive courses with a previously read March/July term were matched to their newest stored copies. The independent job `b776bbd1-8d05-45a8-8cde-6f5d97575bd5` completed 50 new same-SHA page text reads across the start and fee checks.
- The newest exact qualification pages and currently used teaching calendar `efb433fd-582d-444b-923b-5fec357e45c1` support 81 dates across 47 courses: 28 already have the same live date, and 53 are missing. Each missing course has an active official link, affirmative international eligibility and no active dated 2027 start or recorded intake lock. Use 1 March only when the course's own start block says “Trimester A (March)” and 12 July only for “Trimester B (July)”. Three Social and Community Services programmes explicitly say their first intake is Trimester B (July) 2027.
- **Exception WI0053 (Master of Business):** newest signed copy `2c413393-06b0-4040-b797-1f2a0b25773a` prints “Trimester A (February), Trimester B (July)”. The July proof is in scope. March is refused for this course. The two Arts copies without the labelled block were not used for new start proof. November and January are outside the reviewed calendar-to-course scope.
- Draft, activate and admit only through the required course-term and year proof after the cutover. There is no active Waikato mapping, no duplicate calendar was recorded, and no date was written.

### 2027 fees

Live still has 59 active international fees labelled 2026. Rechecked S1-Acceptance's 14 exact 2027-column matches against current programme text and official link ownership. The 2027 schedule is `1be6f057-9623-4071-b677-a900d5995483`, signed by `29318935`. All 14 amounts repeat on the newest signed programme pages. Only 12 also have a uniquely owned official programme link. The two Master of Education registrations share one current official address and both have the same title. For the Teaching diplomas, the newest signed international-path copies corroborate the matching schedule category and resolve the difference between the live official address and the prior cited address.

| Registration | Current signed official programme evidence | Printed amount and basis | Review |
| --- | --- | --- | --- |
| WI0025 | `a4444a12-8e37-4bd3-9ba2-7b42159246b5` | International: $42,173 per year | Source checked |
| WI0051 | `2d88391a-6c81-4ec6-94db-def5f9dd79e4` | International: $41,559 (120 pts) | Hold: two active owners |
| WI0144 | `302c7c3a-a5e7-4cc3-9849-b1e7555cb9be` | International: $50,762 per year | Source checked |
| WI0350 | `99fce6a4-2853-4cd3-8fac-c7ca86a404b0` | International: $56,322 (120 pts) | Source checked |
| WI0351 | `aa465b72-2e8f-4028-acd4-e28d4d7c7313` | International: $41,832 (120 pts) | Source checked |
| WI0474 | `df2b15e2-700e-4d45-94d7-652959f6c4bc` | International: $45,148 per year | Source checked |
| WI0805 | `2d88391a-6c81-4ec6-94db-def5f9dd79e4` | International: $41,559 (120 pts) | Hold: two active owners |
| WI0806 | `25a6b4d1-c01b-4d5b-a601-7746af28fe16` | International: $41,559 (120 pts) | Source checked |
| WI0893 | `df052994-f135-42df-b239-2fc472545029` | International: $41,559 (120 pts) | Source checked |
| WI0910 | `90afbc1d-addf-4eba-b868-6b1502575eeb` | International: $41,559 (120 pts) | Source checked |
| WI0940 | `59cd6e26-a3f0-4fd7-aa0e-6846eb522e66` | International: $41,559 (120 pts) | Source checked |
| WI0953 | `555b039e-74fc-417e-ad82-ff550eaa218f` | International: $52,967 (120 pts) | Source checked |
| WI0971 | `401c7403-7fc7-4865-82fa-11cdac9ef961` | International: $50,064 per year | Source checked |
| WI0972 | `287d9c38-dff1-4522-b45e-c48d503ab6d3` | International: $49,083 per year | Source checked |

The schedule independently names the year; the programme fee panel does not. Preserve “per year” and “120 pts” as printed, keep the 45 existing unproved rows out, and preserve the two shared-link holds. Recheck the 12 candidate years through the governed NZ fee path after cutover. No relabel, admission or rule change. Golden holds 0 → 0. Queensland stays at release 296 §3.

## Step 20, University of Alberta: 50 courses bound to another page (27 Dec 2026, 15:58 AEDT). Read only, nothing written
- **Job 231253b2, 50 stored copies, all read, $0.** 46 of the 50 print another programme's name, or a more general page (Cell Biology shows Integrative Biology; Geology shows Geophysics; Kinesiology shows Physiology). Four print the same subject at another address: Accounting, Native Studies (the graduate page), Music Education and Nursing.
- **For all 50 a newer copy of the course's own address is held.** So this is our binding, not the university's site, the same as at Okanagan (step 19, release 299 §3).
- **No harm live:** none of the 50 courses has a live fee, and no live start or English score cites these copies.
- **Rule for Canada:** no reading at Alberta, Lethbridge, Fraser Valley, Capilano or MacEwan until the own-address copy is bound.

**Next:** Lethbridge's 38 and Fraser Valley's 23: the same count, and whether any live value cites a wrong copy.

Signed: COORD-S1

## Canterbury bounded governed proof · 27 Dec 2026, 16:41 AEDT · S3-FIELDCONFIG-2

**PASS · all four 2027 fee gaps remain `ROW_VERIFIED`.** The 14:44 full-job timeout is resolved by the ordered bounded proof. Rechecked the saved v2 job `493a73fc-3ec2-438b-8495-11c08e16c054` through the read-only `security.d74_fee_proofs_v2` with transaction-local `cf.d74_proof_pages` in three batches of 14, 19 and 18 existing numeric-fee evidence copies. No reader job or capture was started. The saved job shows 244/244 fenced results on `ab625ae58695`, mapping v2 with digest `f7b4cdf1e7c1d989a980f1e12d3c96d97452b4abcc8b0f9b073ed1e4da2ae38e`.

| Registration | Current bound evidence | Verified 2027 international estimate | Governed period |
| --- | --- | --- | --- |
| CN1934 | `6a8add8c-80ff-431a-acd5-4026f70a3e28` | 40,200 NZD | year |
| CN1944 | `978bcaec-08fa-41e3-8626-b7de27a33023` | 40,200 NZD | year |
| CN1954 | `55941c50-16e3-49b5-b2a7-0820351376d0` | 40,200 NZD | year |
| CN1974 | `17c6e8a7-33cb-4ba5-8c39-d578b4e8e2dc` | 40,200 NZD | year |

- All four are active, open internationally and bound to those exact copies, with no recorded fee lock or live 2027 international fee. The current signed corroborating copies remain recorded above in the independent review. The printed 2027 international quote contains “$40,200 (120 points)” on each.
- Across the 51 numeric results: four `ROW_VERIFIED`, 44 `FIELD_ALREADY_FILLED` across 42 courses, and three `OFFICIAL_COURSE_BINDING_MISSING`. The three held pages are BSc (Honours) (shared official address), Artificial Intelligence & Digital Education PGDip and Geospatial Data Science PGDip. No other fees reach the proposed write scope.
- The ten independently checked retained controls (CN0102, CN0114, CN0124, CN0128, CN0224, CN0234, CN0248, CN0256, CN0274 and CN0306) match the snapped amounts and 2027 international/120-point quotes. Rule 521 is provider-scoped and identifies the qualification URL. Rule 523 is provider-scoped and accepts the printed 120-point basis. Neither rule was edited.
- Zero golden holds. Fees and intake mappings have no active pointer. COORD-S1's cutover order governs qualification, activation and scoped admission of the four. The three binding holds and Queensland release 296 §3 remain separate.

## Step 21, Lethbridge and Fraser Valley: what the bound copies are (27 Dec 2026, 17:01 AEDT). Read only, nothing written
- **Lethbridge: 40 copies read** (jobs 8095a517), two more than counted by address at 14:59. About a quarter print the same subject at a department address (Anthropology, History, Psychology, Physics, Geography). The rest are other programmes or general pages, and six are news stories or an events calendar (Chemistry shows a staff appointment; Bachelor of Arts and Science Music shows the events calendar). A newer copy of the course's own address is held for all 40.
- **Fraser Valley: 23 copies read** (job 6a16462e). Most print the course's own programme at an older address, so they are mainly renames. Three clear faults: Business Administration shows Aviation, Communications shows Media Arts, Integrated Studies shows Spanish. Own-address copies are held for all 23; three are newer than the bound one.
- **No harm live at either:** no fee, and no start or English score cites these copies.
- **Lesson:** a different address is a reason to look, not a fault. Read the printed name before counting.

**Next:** Capilano's 16 and MacEwan's 10, the same reading; then stop the binding check and return to fees and starts for the first Canadian university with a clean binding (Conestoga or Durham).

Signed: COORD-S1

## Massey MY0108 · independent international fee evidence · 27 Dec 2026, 17:37 AEDT · S3-FIELDCONFIG-2

**PASS on the exact university schedule evidence. The programme-page v1 proof stays held.** MY0108 Bachelor of Veterinary Science is active and open internationally, bound to `150f6322-883f-4ce0-b157-8981cbaa52f1`, with no fee lock or active 2027 international fee. The signed current same-title copy `d8dccd83-bf5e-4bc3-8b9f-647556a56dbf` (`ddad33be`) prints “2027 tuition fees”, “International students: $86,750” and “The estimates are for full-time study (120 credits)” in the same section.

- Exact original v1 configuration on current copy, job `c8df6420-b334-4448-8ded-72911f5371f1`, 4/4 complete and fenced on `ab625ae58695`. The two positive controls read NZ$39,230 for Accountancy and NZ$43,570 for Animal Science with the basis intact. Master of Health Science's “International students: Not applicable” stayed empty. MY0108's 300-character quote ends before the 120-credit clause. The full year/amount/basis span is 353 characters after normalising whitespace because the programme page repeats part of the disclaimer. Amount, year and quote checks passed, but `basis_proved=false`. Neither provider rule 527 nor 528 was changed.
- The separate first-party “Tuition fees for international students” schedule copy `4b539942-935b-4861-a507-cbaae3deb15b`, newly signed in `16a4f1bf-e93e-4f8e-870d-32db4cce8ce4`, supplies two exact quotes in the same Bachelor's degrees table: “The estimates are for 1 year of full-time study (120 credits)” and “Bachelor of Veterinary Science | Estimate of fees for 2027 $86,750”. The adjacent “Bachelor of Veterinary Science Pre-Selection Semester” is NZ$43,570 and is excluded. The schedule and the newest own programme page agree independently on the target degree, audience, period, year and amount.

Retain both signed copies. Use the governed NZ exact-title schedule proof after cutover, with the Bachelor's degrees table and its explicit 120-credit header. No draft, rule, binding, fee or intake was written. Five stored reads, zero capture and AI credits.

## Step 22, Capilano and MacEwan: what the bound copies are (27 Dec 2026, 18:02 AEDT). Read only, nothing written
- **Capilano: 16 of 18 courses, all 16 copies read** (job 555a3001). 11 print another programme or a general page: the two Environment and Society majors are swapped, Tourism Management and Applied Behaviour Analysis show post-baccalaureate diplomas, Motion Picture Arts shows a media release. Five print the same degree on an older calendar, a requirements page or a component page.
- **MacEwan: 41 courses, 37 copies read** (job ae362c91). **The 14:59 count of 10 was wrong.** 18 print another programme or an unrelated page (English shows Theatre Production, Chemistry shows Biological Sciences, Applied Statistics shows a textbook exercise); 14 print only the general Arts, Commerce or Science degree page; nine print the course's own subject on the main site instead of the calendar.
- **Own-address copies are held for all 57.** Capilano's are mostly older than the bound copy, but they are the right page.
- **No harm live at either:** no active fee on these courses, and no start or English score cites these copies.
- **Conestoga (271 copies) and Durham (145) are clean:** every bound copy is at the course's own address.

| University | Bound copy at another address |
|---|---|
| Alberta | 50 |
| MacEwan | 41 |
| Lethbridge | 40 |
| Fraser Valley | 23, mostly renames |
| Capilano | 16 |

**Next:** Conestoga: whether its own pages print an international fee and for which year, about 40 stored copies, read only.

Signed: COORD-S1

## Step 23, University of Victoria (Canada): what its pages print (27 Dec 2026, 19:01 AEDT)
- **Conestoga was the wrong "Next" in step 22.** Steps 10 and 12 already settled it: 105 pages print a 2026-27 international fee, and the reader refuses 85 because a second year stands nearer. That needs the reader change after the cutover. Its seven live fees were read again: every amount is printed on its page. Two still say 2027 and wait for release 275 §2.
- **University of Victoria: 234 active courses, 157 stored copies.** None of the copies differs from a course link held, but 215 courses hold no link of their own to compare with. That is the first gap.
- **40 copies read** (job d2c3821b), mostly graduate pages. **One prints a fee** (Elementary Post-Degree teacher education: international Year 1 38,065.32). Graduate pages send the reader elsewhere for fees.
- **Undergraduate pages can print the fee, in some copies only.** Physics prints "International tuition fees (2 terms)", Year 1 37,576, under rates effective 1 May 2026; two of its older copies print no amount. A copy without the fee block is a capture fault, not an absence.
- **One live fee was wrong and is down:** Physics 16,437.80, one tenth of the four-year total (receipt 461636). Music's 37,576 is right.
- **Trap:** the block also prints a four-year total beside "2 terms". Only the "Year 1" line is the yearly fee.

**Next:** the undergraduate pages of the University of Victoria: how many stored copies carry the fee block, and whether Year 1 is the same everywhere. Stored copies only.

Signed: COORD-S1

## Step 24, University of Victoria (Canada), undergraduate pages (27 Dec 2026, 19:59 AEDT). Read only, nothing written
- **50 of the 51 undergraduate addresses read,** newest stored copy of each (jobs 421ec073 and 5bc6974d).

| What the copy prints | Pages |
|---|---|
| International Year 1 fee 37,576 | 20 |
| International Year 1 fee 42,618 (Computer Science, Engineering) | 2 |
| A fee heading but no amounts | 6 |
| No fee section (mostly combined majors) | 22 |

- **Year:** all 22 fee blocks say "Tuition rates effective May 1, 2026". By the 06:00 answer they are the **2026** fee, never 2027.
- **Six pages with the heading and no amounts** (English, French, Mathematics, Pacific and Asian Studies, Music with Computer Science, Visual Arts with Computer Science) look like incomplete copies. Physics had two of the same kind beside complete ones.
- **The 22 without a section are not a fault:** their own pages do not print a fee. A combined major is not given another programme's fee.
- **Live today:** one fee, Music 37,576, right.

**Next:** a draft fee setting for these pages: the "International Year 1" line only, year 2026, never the "2 terms" total. Prove it on the 22 and check that the other 28 give nothing. Reviewer: S3-FieldConfig-2, after the cutover.

Signed: COORD-S1

## Step 25, University of Victoria (Canada): a draft fee setting, proved on 50 pages (27 Dec 2026, 20:59 AEDT). Draft only, nothing switched on, nothing written
- **Draft v1** reads the "Tuition - International Year 1" line under "Tuition rates effective May 1, 2026", year 2026. Job 185910d5, the 50 copies of step 24, $0.

| Printed on the copy | Pages | Read |
|---|---|---|
| 37,576 | 20 | 20 equal |
| 42,618 | 2 | 2 equal |
| No international amount | 28 | nothing read |

  The four-year total (164,378 or 197,804) was never read.
- **Not ready for use, one fault:** the stored quote is cut before the amount, because the page prints the domestic fees between the year and the international line. The proof shows the year and the view but not the price. \`basis_proved\` is false on the rows read.
- **Draft v2** starts the quote at the international heading. The save check refuses it (C32, the fee is not tied to its year) and the reader reads nothing (job 3ab0e14f). The guard is right; v2 is not used.
- **Wanted, after the cutover, with Conestoga's (step 12):** a quote that carries both the year line and the amount line when they stand apart. A reader change, so no setting covers it (RULE 0 §4).
- **Also needed:** a provider type for Canada, and the course links (215 of 234 courses hold none).

**Next:** New Zealand, as his order puts it before Canada: Eastern Institute of Technology, 87 courses, where 14 stored copies stood at another address at the 14:59 count. Read those 14 and their printed names.

Signed: COORD-S1

## Step 26 · Eastern Institute of Technology (NZ): the links are the first fault (27 Dec 2026, 22:00 AEDT). Read only, nothing changed
- **190 active course records** (the 87 of the 14:59 count was a narrower count). 0 hold a university fee; 93 hold a start.
- **150 are linked to a programme page, 39 to news, profile or campus pages** (for example Postgraduate Diploma in Information Technology to an employer story), 1 to nothing. 28 programme pages are shared by 69 courses, some of them wrong: New Zealand Certificate in Retail is linked to the Cookery page.
- **The nursing page (19 Nov) prints 2 February 2026 and 13 July 2026,** and no fee in the text we hold. So its starts are 2026 values.
- **Next:** Eastern Institute of Technology, second step: read the newest stored copies of its own programme pages (at most 40), and record which print an international fee and for which year. Do not work the 39 until they have their own page.

Signed: COORD-S1

## Step 27 · Eastern Institute of Technology (NZ): 40 programme pages and the fee page read (27 Dec 2026, 23:59 AEDT). Read only, $0, nothing changed
- **Jobs:** ac54d78a (40 newest stored copies, each linked to one course), 2bc1ef2f (five central pages).
- **Fees: none of the 40 pages prints an amount;** they point to one page, eit.ac.nz/fees. Our copy (2d7cdcef, 25 Oct) says its fees are for 2026 study and that 2027 fees are still to be published. The amounts printed near the top look like domestic fees, and the page names no international fee in the text we hold. **So no fee can be written today.**
- **Starts:** 37 of the 40 print a month only (February, July); two print a day, 2 February, which is a Monday in 2026, not 2027; one prints none. No page ties a day to 2027. By Rule B a 2027 day needs EIT's own 2027 calendar, which we do not hold.
- **For counsellors:** the nursing page (19 Nov) says the February 2027 intake is full, and July 2027 applications open on 18 January and close on 7 February 2027. Our record shows February and July with no year and does not say February is full.
- **Waiting, after the cutover:** one read of the fee page once 2027 fees are out; EIT's 2027 academic calendar; its own page for the 39 courses linked to news pages; a way to show a full intake (S1-Build says if a field exists; no screen change now).
- **Next:** New Zealand, the next provider with stored own-page copies that is not in this file yet: list the NZ providers by active courses with copies, take the largest one not covered in steps 1 to 27, and check its links before its values.

Signed: COORD-S1

## Step 28 · Southern Institute of Technology (NZ): its pages print full 2027 dates (28 Dec 2026, 01:03 AEDT). Read only, $0, nothing changed
- **209 active courses, 187 with a stored page, 1 fee, no 2027 start.** Job 7e207f8d: 38 newest stored copies read.
- **Starts are the prize.** 12 of the 38 pages print each 2027 intake in full, for example "2027 Intake 1: 09 February to 04 June - Applications Close 26 January 2027". That is a start date and an application date tied to 2027 in the same line, so no calendar is needed.
- **Fees are not on most pages.** They print "NO tuition fees" for domestic students and material costs (not a fee for international students), and say international fees are elsewhere. One page prints "International Fees: $12500" with no year.
- **For counsellors: nursing.** Master of Nursing Science holds no 2027 date in this copy.
- **Next:** Southern Institute of Technology, second step: a draft start setting for "{year} Intake N: D Month to D Month - Applications Close D Month {year}", proved on about 40 pages, and the address of its international fee page. Draft only, for S3-FieldConfig-2.

Signed: COORD-S1

## Step 29 · Southern Institute of Technology (NZ): a correction to step 28, and one page that holds its international fees (28 Dec 2026, 02:00 AEDT). Read only, $0, nothing changed
- **Correction:** 10 of the 11 pages that print "2027 Intake 1, 2, 3…" are **distance learning**. Those dates must not be shown as starts for a student who needs a visa to study in New Zealand. (I counted 12 pages in step 28; it is 11.)
- **The on-campus pages print 2027 too, in other words:** "2027 Semester 1: 15 February to 25 June", "2027 Year 1: 22 February to 26 November". About a dozen of the 38 do, each beside "Study Modes: On Campus". Those are the ones to read.
- **International fees are on one page:** sit.ac.nz/international/begin/subjects-fees-scholarships (copy ab81a888, 24 Nov; job ed3884b1). It lists each programme open to international students with its length, start months and fee: Master of Information Technology $33,700, Postgraduate Diploma in Information Technology $23,300, most Graduate Diplomas $20,800. About 60 amounts, "per year" on the level headings.
- **Two things to settle before any value:** the page prints no year for the fees (only its English courses name 2026 and 2027 dates), so the fee year is not proved; and it prints no NZQA number, so courses match by exact title only.
- **It is also the list of what is open to international students.** A programme not on it may be domestic only: a lead, not a decision.
- **Next:** Southern Institute of Technology, third step: a draft start setting that reads "2027 Semester/Year N: D Month" only where the page says On Campus, proved on about 40 pages; then the titles on the fee page against our active courses.

Signed: COORD-S1

## Step 30 · Southern Institute of Technology (NZ): on-campus 2027 starts, page by page (28 Dec 2026, 05:01 AEDT). Read only, $0, nothing changed
- From job 7e207f8d (38 newest copies): 12 pages print "2027 Semester N" or "2027 Year N" with a day and month. SIT has no settings at all yet, so nothing can be written today.

| Course | Copy | Printed study mode | 2027 starts printed |
|---|---|---|---|
| Bachelor of Information Technology | 41dacd82 | On Campus | 15 February, 12 July |
| Postgraduate Diploma in Information Technology | a4956634 | On Campus | 15 February, 12 July |
| Bachelor of Nursing | 5d0d130f | On Campus | Year 1: 22 February |
| Diploma in Wellness and Relaxation Massage | 6cb38591 | On Campus | 8 February, 12 July |
| Certificate in Equine Skills (Sporthorse Groom) | c9f26ef9 | On Campus | 19 July |
| Certificate in Electrical Pre-Trade | df652c47 | On Campus | 9 February; "Semester 2: 10 February" (looks like a page error: hold) |
| Certificate in Hairdressing (Professional Stylist) | 47fbaf8c | On Campus | 1 March |

- **Three traps for the setting:** (1) nursing prints "2027 Year 2 and 3: 01 February" beside Year 1; only Year 1 is a start for a new student. (2) "Online with On Campus block modules" (Master of Nursing Science) and "Onsite or Flexible Distance" (Screen Arts) are not plain on campus: hold. (3) match "Study Modes: On Campus", never the words alone.
- **One wrong link:** Graduate Certificate in Data Analytics and AI points to the Master of Information Technology page (status mismatch). Its dates must not be used.
- **Next:** Southern Institute of Technology, fourth step: a first draft of its settings (exact programme title as identity, start pattern with the three traps, no fee), proved on these 38 copies; for S3-FieldConfig-2 to review after step 1 of the cutover.

Signed: COORD-S1

## Step 31 · Southern Institute of Technology (NZ): first draft of its settings, run on every stored course page (28 Dec 2026, 08:05 AEDT). Read only, $0, nothing switched on, nothing written
- **Draft v2** (v1 replaced, reason below), starts only. Jobs 4df69636, 19ea9106, 54b3ee84, 259edd11: **143 stored course pages, 48 with a 2027 on-campus start.** The three traps of step 30 held: no distance, block-module or "Onsite or Flexible Distance" page was read, nursing gave Year 1 only (22 February), and Electrical Pre-Trade's doubtful second date was left out. The other 95 pages printed nothing the setting reads; they were not checked by eye.
- **Matching by page address would have been wrong.** Eight courses link to another programme's page and would have taken its dates:

| Course | Page its link opens |
|---|---|
| Graduate Certificate in Cloud and DevOps | Bachelor of Information Technology |
| Graduate Certificate in Cybersecurity | Graduate Diploma in Information Technology |
| Graduate Certificate in Data Analytics and AI | Master of Information Technology |
| Graduate Certificate in Software and Web Development | Postgraduate Certificate in Information Technology |
| New Zealand Diploma in Web Development and Design | New Zealand Certificate in Information Technology (Level 5) |
| Post-graduate Diploma in Business Enterprise | Graduate Diploma in Management |
| Graduate Diploma Visual Media | Graduate Diploma in Screen Arts (3D Animation) |
| New Zealand Certificate in Infrastructure Works | New Zealand Diploma in Engineering (Mechanical) |

  So v2 matches by the exact programme name; our record only adds "(Level N)". v1 also left out the Master of Information Technology page, which is right for its own course (copy 4a98a598), and the reader ignored that address limit anyway.
- **What is ready for review: 38 courses with one page under their own name**, none with a 2027 start today. Among them Bachelor of Nursing 22 February; Bachelor of Information Technology, Master and Postgraduate Diploma of Information Technology, Bachelor of Commerce 15 February and 12 July; Graduate Diploma in Accounting the same; Cookery (Level 4) 31 March and 30 August, Queenstown.
- **One decision needed on a duplicate:** Diploma in Enrolled Nursing (22 February) is on our list twice (75389263, df6efab9) with one page. Neither takes the date until one is shown to be the right record.
- **Four close names, step 4, held:** Automotive Engineering (Level 3), Equine Skills (Level 3), Foundation Skills (Level 2), Health and Wellbeing (Level 4). The page adds a strand to the name.
- **Before it can pass:** (1) a date format rule for this provider, `YYYY "Semester 1:" FMDD FMMonth` with the same for Semester 2 and Year 1; today each row fails `date_in_quote` and no other row check. Not set: the reviewer sets it with the review. (2) The name match must ignore "(Level N)" on our side: check it on ten courses. (3) The start's campus: some pages are Queenstown, most Invercargill.
- **Review:** S3-FieldConfig-2, not me. Switch-on waits for step 1 of the cutover and the New Zealand turn.
- **Next:** Southern Institute of Technology, fifth step: the titles on its international fee page (ab81a888) against our active courses, and which of the 38 are open to international students.

Signed: COORD-S1

## Step 31 independent review · 28 Dec 2026, 08:42 AEDT · Southern Institute of Technology v2 HOLD

The four original jobs were signed against mapping v1. Their intake patterns carry into v2 unchanged, but they do not establish v2's changed identity logic. The independent exact-v2 job `f146fcf3-c2fb-4393-b12d-b421eef3be25` re-read 48 stored candidate pages on confirmed build `ab625ae58695`. All 48 results matched stored hashes; 76 dates read. There was no capture, activation or admission.

**Exact title screening:** 38 pages resolve to 36 unique active courses flagged open to international students, with 59 distinct candidate course/date pairs and zero active dated 2027 starts. The extra pages duplicate Bachelor and Master of Information Technology without adding dates. Nine dates on seven pages still need exact name/level or strand resolution. Enrolled Nursing matches two active registrations (5354 and 2889); Music Level 5 (3431) and Audio Engineering and Production Level 6 (3423) have international eligibility unset. Catalogue eligibility does not by itself prove that the signed dates apply to the international offering.

Keep an explicit level when printed by the page. Only strip a trailing catalogue level when the signed page omits it and the resulting match is unique. Stripping all levels creates three avoidable ambiguities (Cookery, Music, Audio Engineering), including the Queenstown Cookery Level 4 page. Ten samples of the narrowly permitted fallback:

| Signed page title | Exact catalogue title with level suffix | Stored copy |
|---|---|---|
| Master of Information Technology | Master of Information Technology (Level 9) | `08d26382` |
| Graduate Diploma in Accounting | Graduate Diploma in Accounting (Level 7) | `185b8fcf` |
| Graduate Diploma in Screen Arts (3D Animation) | Graduate Diploma in Screen Arts (3D Animation) (Level 7) | `1f97de86` |
| Bachelor of Sport and Exercise | Bachelor of Sport and Exercise (Level 7) | `24afdb14` |
| Graduate Diploma in Information Technology | Graduate Diploma in Information Technology (Level 7) | `2f12ffae` |
| Bachelor of Information Technology | Bachelor of Information Technology (Level 7) | `3b0003c6` |
| Postgraduate Certificate in Information Technology | Postgraduate Certificate in Information Technology (Level 8) | `3f34afc0` |
| Bachelor of Nursing | Bachelor of Nursing (Level 7) | `5d0d130f` |
| New Zealand Diploma in Wellness and Relaxation Massage | New Zealand Diploma in Wellness and Relaxation Massage (Level 5) | `6cb38591` |
| Graduate Diploma in Contemporary Music | Graduate Diploma in Contemporary Music (Level 7) | `72bd3563` |

**Remaining gates:** all 76 typed dates have `date_in_quote=false` and blank typed campus. Read-only PostgreSQL formatting proves the published quotes use both zero-padded and unpadded days: 44 Semester 1, 30 Semester 2, 2 Year 1, all 76 reproduced by the pair of date masks per label. Use `YYYY "Semester 1:" DD FMMonth` and `YYYY "Semester 1:" FMDD FMMonth`, with the same pair for Semester 2 and Year 1. Keep the inherited date formats for any existing valid shapes. No live date-format rule changed. Next prove the date-format rule through the guarded intake validator, match the campus (including Queenstown), confirm exact international offering, then qualify under the cutover order. The eight known wrong links remain with the separate NZ link list.


## Step 32 · Southern Institute of Technology (NZ): which courses international students can take, and what its fees really are (28 Dec 2026, 09:05 AEDT). Stored pages, $0, nothing switched on
- **After S3-FieldConfig-2's 08:42 HOLD (thank you): draft v3** adds the campus printed under Key Details and its rule on levels. Job d72be444 on the same 48 pages: 44 read, 70 dates, each with a campus (Invercargill, Telford or Gore). The four now left out (Cookery Level 4, Beauty Therapy, Digital Media Level 3, Creativity Level 4) did not match the single-campus pattern: next review. Still open: its six date masks.
- **Only 15 of the 36 courses are on SIT's own list for international students** (sit.ac.nz/international/begin/subjects-fees-scholarships, copy ab81a888, 24 Nov): Bachelor of Commerce, Information Technology, Nursing, and Sport and Exercise; Graduate Diploma in Audio Production, Contemporary Music, Information Technology, Management, Marketing, Screen Arts (3D Animation), and Sport and Exercise; Master and Postgraduate Diploma in Information Technology; Diploma in Architectural Technology; Certificate in Mechanical Engineering. **Admit those 15 first.** The other 21 (such as Hairdressing, Cookery, Graduate Diploma in Accounting and all Graduate Certificates) are flagged open to international students in our record, but this list does not name them. Absence is a lead, not proof: hold them, change no flag.
- **The fees are not annual tuition. Do not load them as such.** The older copy (f779640e and d22e3a69, October) splits the same amounts: Master of Information Technology is "Tuition Fee (Scholarship incl.) $31,500 + Resource Fee $2,200 = Total Fee (whole course) $33,700", for 18 months. The November page prints only "$33,700" under "Fees", with no year. So the amount is a whole-course total, includes a resource fee and has a scholarship already taken off. Other groups in the October copy print "Total Fee (per year)". Neither copy names a fee year.
- **SIT's one live fee was wrong and is down.** Organic Primary Production Level 4 (5aa49907) showed $25,000 a year for 2027. Its page (0239f3e4) prints "International Fees: $12500" for one 17-week, 60-credit course, with no year. Receipt 464804, reversible.
- **The same fault elsewhere: 60 live fees at 13 New Zealand providers** are double the printed amount, because the older AI reader turned a 60-credit course into a 120-credit year. 58 of the 60 courses last half a year or less. Otago Polytechnic 20, Unitec 9, Massey 6, Wellington 6, Whitecliffe 4, New Zealand School of Education 3, Whitireia and WelTec 3, Canterbury 2, Media Design School 2, UCOL 2, MIT 1, Auckland 1, Otago 1.
- **Next:** Southern Institute of Technology, sixth step: S3-FieldConfig-2 reviews v3 for the 15; then the next New Zealand provider with stored own pages not yet in this file.

Signed: COORD-S1

### S3-FieldConfig-2 independent SIT v3 review (28 Dec 2026, 09:42 AEDT)

SIT's signed international list (`ab81a888`) scopes this review to 15 courses. Current-build draft v3 job `d72be444-badc-4d72-951c-f72a21b7321e` matched all 48 signed results. For the 15-course scope, 17 signed pages support 31 quoted date occurrences and 27 distinct course/date pairs. All courses were actively listed with official links and marked open to international students. All scoped dates were for Invercargill, which matched the provider campus register. No scoped intake locks or active dated 2027 rows were found. Where a page omitted a catalogue level, the level suffix was dropped only for a unique title match.

The governed provider-only intake date-format rule `780` preserves the five inherited formats and adds six formats for `Semester 1:`, `Semester 2:` and `Year 1:`: `YYYY "<label>" DD FMMonth` and `YYYY "<label>" FMDD FMMonth` for each. Live read-back through the date-in-quote guard matched 31/31 quoted dates, up from 0/31, and rejected all 31 one-day-later controls.

The protected intake proof route returned zero eligible pages from the draft job. The intake module remains inactive. Keep these dates held for cutover and rerun the governed proof for the same scope before admission. Golden holds 0 → 0. No module activation, eligibility changes, admissions, fee withdrawals, new page reads or credits.

| Course code | Catalogue title | Proved quote dates | Signed copies |
|---|---|---|---|
| `ST4929` | Bachelor of Information Technology (Level 7) | 2027-02-15, 2027-07-12 | `41dacd82`, `3b0003c6` |
| `3171` | Master of Information Technology (Level 9) | 2027-02-15, 2027-07-12 | `4a98a598`, `08d26382` |
| `1933` | Bachelor of Commerce (Level 7) | 2027-02-15, 2027-07-12 | `b449a6f5` |
| `ST4893` | Bachelor of Sport and Exercise (Level 7) | 2027-02-15, 2027-07-12 | `24afdb14` |
| `ST5264` | Graduate Diploma in Audio Production (Level 7) | 2027-02-15, 2027-07-12 | `81503406` |
| `ST5262` | Graduate Diploma in Contemporary Music (Level 7) | 2027-02-15, 2027-07-12 | `72bd3563` |
| `ST5293` | Graduate Diploma in Information Technology (Level 7) | 2027-02-15, 2027-07-12 | `2f12ffae` |
| `1936` | Graduate Diploma in Management (Level 7) | 2027-02-15, 2027-07-12 | `9250d008` |
| `1937` | Graduate Diploma in Marketing (Level 7) | 2027-02-15, 2027-07-12 | `c3960396` |
| `ST5312` | Graduate Diploma in Screen Arts (3D Animation) (Level 7) | 2027-02-15 | `1f97de86` |
| `ST5260` | Graduate Diploma in Sport and Exercise (Level 7) | 2027-02-15, 2027-07-12 | `d105572d` |
| `2715` | New Zealand Certificate in Mechanical Engineering (Level 3) | 2027-02-09 | `e162d23b` |
| `2416` | New Zealand Diploma in Architectural Technology (Level 6) | 2027-02-15, 2027-06-28 | `cb3cfaba` |
| `2418` | Postgraduate Diploma in Information Technology (Level 8) | 2027-02-15, 2027-07-12 | `a4956634` |
| `ST4803` | Bachelor of Nursing (Level 7) | 2027-02-22 | `5d0d130f` |


## Step 33 · Ara Institute of Canterbury (NZ): one panel prints everything a student needs (28 Dec 2026, 10:10 AEDT). Stored pages, $0, nothing switched on, nothing written
- **179 active courses, 165 with a stored page, 56 with a fee, none with a dated 2027 start.** Job 18014309: 45 newest stored copies, all read; 37 print a programme code in the panel.
- **The best layout in New Zealand so far.** Each programme page ends with one "Information" panel. On the pages that have it, the panel prints:
  - its own code ("Code CH3757", "Code NZ2416"), the number in our record, sometimes with NZ in front;
  - **"May be available for Study Visa? Yes"**, the answer international students need;
  - full dates by campus ("Madras Street Campus … Start date: 15 February 2027"), with part-time starts named as such;
  - fees by year and audience: "Fees for 2027 Domestic Fee $9,084 - $10,107 per year International Fee $31,101 per year".
- **So one setting can give fees and starts with no calendar and no guess.** Of the 45 pages, 35 say yes to a study visa, 28 print a 2027 start, 13 print a 2027 international fee and 7 only a 2026 one. **Nine live 2027 fees equal their own page** (CH3757, CH4018, CH3756, 2889, 5354, 3109, 3736, 3837, 2520). Three show 2026 where the page now prints 2027: CH3866 and CH3880 (27,237), CH3981 (27,768). One differs: Midwifery CH3991 shows 31,001, its page (TP5225) prints 31,101. S1-Acceptance to check; no change made.
- **Newer copies matter:** the 11 December copies print 2027 fees; most 19 November copies print 2026 only. 14 live fees are for 2026.
- **Traps for the setting:** (1) "Part Time" starts should not be shown for a student visa; read only a start whose line does not say Part Time. (2) 2028 starts are printed too. (3) A page with no study visa line (Audio Engineering Level 6, NZ3423) is held. (4) The student services fee is separate and is not tuition.
- **Wrong links found:** Diploma in Culinary Practice and Diploma in Business open the Cybersecurity page; Graduate Diplomas in Accounting and in Food and Beverage Management open Applied Management; Master of Nursing opens a news story; Bachelor of Music Theatre (CH3972) and Bachelor of Midwifery (CH3991) open pages with another code (CH4086, TP5225), perhaps their replacements.
- **Next:** Ara Institute of Canterbury, second step: a first draft of its settings (code in the panel first, then the name; international fee for the target year; full-time starts), run on every stored programme page; for S3-FieldConfig-2 to review.

Signed: COORD-S1

### Step 32 follow-up · S3-FieldConfig-2 · SIT protected intake proof stops at provider type (28 Dec 2026, 11:35 AEDT)

Read-only trace of existing job `d72be444-badc-4d72-951c-f72a21b7321e`, manifest draft v3, current build `ab625ae58695`. All 48 signed results match retained bytes, all 48 OK job items are on the provider's own host, and `provider_country_currency_v1` returns NZD. Nevertheless the live `d74_course_pages_v1` requires provider type `university` or `university_college`. SIT is `tafe_polytechnic` and is rejected before course identity or the quote and date checks. Protected page count and `d74_intake_proofs_v1` row count are both zero. The two parallel live typed selectors (`d74_candidate_rows_pages_v1` and `d74_container_rows_pages_v1`) carry the same type filter. Ara is also `tafe_polytechnic`; its draft review remains pending.

Separately, `d74_job_mapping_qualified_v1` returns false for this draft and the SIT intake module is inactive. All 15 named courses are active; they have zero active dated 2027 start rows. Golden holds 0 → 0. The 27 signed course/date pairs remain in Step 32. S1-Build and COORD-S1 own the cutover proof scope. Recheck the exact cohort through the governed path with an audience refusal control before any admission. No change to provider classification, settings or values, no new read or credits.

## Step 34 · Ara Institute of Canterbury (NZ): first draft of its settings, run on every linked programme page (28 Dec 2026, 12:05 AEDT). Stored pages, $0, nothing switched on, nothing written
- **Pages:** Ara's active courses use 83 different pages, all stored; 75 of the copies are from December.
- **Draft v4 result (jobs bf60c03d and d7c9dffc, 83 of 83 read), against the page text:**

| Check | Result |
|---|---|
| Page prints "Study Visa? Yes" | 72, all 72 taken; the other 11 all refused |
| 2027 international fee printed | 48 |
| Read | 32, every one equal to the page |
| Not read | 16, all for one cause (below); none read wrongly |
| Full-time 2027 starts | 93 dates on 64 pages, part-time starts left out |

### Independent review · S3-FieldConfig-2 · 28 Dec 2026, 12:41 AEDT

**HOLD v4.** The two completed jobs `bf60c03d` and `d7c9dffc` carry the exact v4 manifest digest `492405953fdc00ad7a1352ed170c53b84de72bc35e0d38b5caeacf1752444e18`. All 83 distinct result and page-text copies matched the retained hash. The 72 pages marked international agree exactly with the signed Study Visa Yes marker, and all 11 remaining pages were marked false. Four of the 11 still emit eight raw dates, so the 101 raw dates on 68 pages reduce to 93 dates on 64 marker-positive pages before identity, campus and other admission checks. Keep the four as refusal controls: `0ef9fe4f`, `25ba35cf`, `42826b51`, `5ef52743`.

All 32 extracted fees equal their signed 2027 international amounts. The other 16 of 48 printed fees contain the preceding 2026 Valid To line, matching the reported miss. Of the 32 extracted fees, 16 carry the 2027 heading and the exact amount together in their returned quote. The other 16 truncate the amount from that quote, even though the signed page contains it. Use `faaf70ab` (NZ$27,768) as a quote-length control. Keep `a9ecb457` (TP5225) out of CH3991's identity scope.

The date-only output loses distinct campus offerings. On `faaf70ab`, the signed page prints 22 February 2027 separately for Christchurch and Timaru, while the reader gives one campus-less row. Five other signed copies show a returned date shared across campus labels: `5a379fd4`, `b0e72fac`, `d302d5d5`, `df048a9e`, `e14aa0f7`. Prove campus-specific keys and the part-time refusal using `df048a9e` before proceeding. The save check still rejects `page_view.type=marker`, and the guarded proof returned zero pages for both jobs. No qualification, switch-on or admission. Golden holds 0 → 0. No new read or credits.

**SIT v3 audience control.** Its `none` view reports international true on all 48 results, including Graduate Diploma in Accounting (`185b8fcf`, two dates), Postgraduate Certificate in IT (`3f34afc0`, one) and Hairdressing (`47fbaf8c`, one). None is on SIT's named international list. Retain the 15-course allowlist and treat the reader flag as insufficient to establish international eligibility.

- **The 16 fees:** "Valid To / December 31, 2026" stands on the line above "Fees for 2027", and the reader joins the two. A reader point, release 346 §4. Trying the year from the heading instead (v3) refused all 25 printed fees checked, so v3 is dropped.
- **v1 and v2 showed that `page_view` type `none` ignores its marker.** SIT's v3 uses `none` too: its review should check that no domestic-only page passes.
- **v4 is saved with a check error:** the save check does not know the type `marker`, though the reader does. It cannot be qualified until 346 §4 allows it.
- **Identity:** by exact name for now. 80 of the 83 pages print their programme code ("Code CH3866", "Code NZ2416"), so this becomes step 1 when the New Zealand label is set (A18). TP5225 is a new code for Midwifery.
- **Known gaps:** the campus is printed above the list and is not captured (Timaru and Woolston appear in start names). Later years of a programme are left out by name; "Yr 2" pages need a control.
- **Why nothing goes live yet:** the proof gate refuses polytechnics (346 §2), and step 1 comes first.
- **Next:** S3-FieldConfig-2 reviews v4. Then the next New Zealand provider by number of courses with an own programme page and no 2027 start, after a search of this file for its name.
Signed: COORD-S1

## Step 35 · Otago Polytechnic (NZ): one page lists every international fee (28 Dec 2026, 13:00 AEDT). Stored pages, $0, nothing switched on, nothing written
- **183 active courses, 77 marked open to international students, no 2027 fee and no 2027 start live.** Their links use 91 pages; I read the newest stored copy of each (83 from December).
- **The course pages are weak for this.** Their panel shows the domestic view first, with the domestic fee. 76 print start months; only 2 panels print 2027, and none gives a full first day. No page prints a programme code. 5 say "This programme is not available to international students" (Animal Care L3, Carpentry L4, Applied Addictions Counselling, Horticulture L3 and one print page).
- **The international fees table is the source to use:** https://www.op.ac.nz/international/fees-and-scholarship/international-fees-table, stored copy `b49e3c5e` (2 November). 116 rows, 95 of them different (some programmes stand under two headings), each with programme, level, place, length, start months, IELTS overall, standard fee and the price with a scholarship.

| Check | Result |
|---|---|
| Our courses matched by exact name and level | 55, each to one row (52 open to international students) |
| Of those, with a live 2026 fee | 32, **all 32 equal to the table's standard fee** |
| With no fee live | 23; 20 of them run for weeks or months |

- **So the 20 doubled fees taken down this morning have their right amount here** (for example $13,800 for a 17-week certificate).
- **Traps:** (1) The heading says "Total fees (per year)", but a 17-week course prints its whole price: for a course under a year it is the whole-course amount, never yearly (A16). (2) The last column is the price **with** a scholarship; the older reader took it as the fee. (3) Bachelor of Veterinary Nursing prints $2,000 there, plainly a slip. (4) **The table names no year,** apart from three rows ("July 2027", "February 2027", "February 2028"), so it proves neither 2026 nor 2027 by itself.
- **Not matched by name:** the other rows, mostly programmes with their strand in brackets, or two in one row. The name rule of release 348 §2 may bring some in; the rest are step 4 cases.
- **Nursing:** its page says applications for 2027 have closed and 2028 opens in mid-2027. Counsellors need that more than a start date.
- **Fresh $0 direct check (28 Dec 2026, 13:43 AEDT, S3-FieldConfig-2, COORD-S1 13:00).** Reviewed the live first-party International fees table after checking robots rules. Its standard-fee header still reads “Total fees NZD (per year)” and the separate column reads “Scholarship applied”. Neither the heading nor the fee column gives a fee year. The only explicit year strings in the displayed table occur in the Intake column: February 2027 for Graduate Diploma in Infrastructure Asset Management and February 2028 for New Zealand Diploma in Enrolled Nursing. They do not date the prices. A 2027 price list is unproved at this address. Keep the November signed copy and hold the fee-list draft until a source explicitly dates the fees. One live page inspected after the robots check, zero pipeline reads, captures, credits or writes. Golden holds 0 → 0.
- **Next:** S3-FieldConfig-2 makes one fresh $0 read of the table, to see whether it is a 2027 one. If it is, I draft it as a fee list and prove the 55. Then the next provider by the step 34 rule.
Signed: COORD-S1

## Step 36 · Waikato Institute of Technology, Wintec (NZ): the fees we show are the domestic price (28 Dec 2026, 14:15 AEDT). Stored pages, $0, nothing switched on, nothing written
**Chosen by the step 34 rule:** 76 courses with their own stored page and no 2027 start. No settings exist for Wintec; an older reader wrote its fees on 20 November. Page text read for the 49 pages that had none (jobs b34b24d9, fa204f47), so all 76 courses are now readable.

| What the "Course details" panel prints | Courses (of 76) |
|---|---|
| "Available for International Students. International Fee Guideline" | 58 |
| Says nothing about international students | 18 (10 of them marked open to international by us; silence proves nothing, so no change) |
| Start months in 2027 | 70 |
| A full 2027 date anywhere on the page | 60 (50 of the 58) |

- **Wrong values live:** all 16 active international fees (15 for 2027, one for 2026) are the panel's own price, such as "$9,561* per year" for Nursing. It stands beside "You may qualify for fee-free study under the Fees Free Policy", which is for domestic students, and international students are sent to a separate document. Two outside directories show about $29,000 to $29,800 a year for international nursing students and about $8,500 for domestic (a cross-check only, never a source). Animal Care is wrong twice: the page prints $6,439 and we show $12,878. List: `coord-s1/2026-12-28/WINTEC-DOMESTIC-FEES-16.csv`, sent to S1-Acceptance.
- **Is it wider?** Active international yearly fees under $14,000 on degree courses, all New Zealand providers: Wintec 14, Otago 1 (a half-year certificate, right). So it is Wintec only.
- **The right source:** https://www.wintec.ac.nz/international/files/intl-fees-flyer.pdf, linked from the pages. We hold no copy.
- **Starts:** "Your first day" prints full dates. Only "Classes start the week of Monday 15 February 2027" is a start (7 courses). "Induction" (24 or more) is orientation, and "Whānau evening" is an event: neither is ever a start.
- **Trap:** one page gives "Tuesday 7 July 2027", which is a Wednesday. A weekday that does not match its date is held.
- Direct capture (28 Dec 2026, 14:38 AEDT, S3-FieldConfig-2, COORD-S1 14:15). The specified Wintec address redirected to its official hosted PDF. Checked the robots file first. Downloaded the six-page original at $0, SHA-256 `31c76136f399ae6389c2da907f106e7500fa3c44cad3478e3e156e6885bd703a`, 1,014,927 bytes. Page 1 is titled “International Student Fees 2027” and says it was updated 20 November 2026. Page 6 explicitly dates the tuition to 2027 starts and says tuition includes GST and excludes other costs. The annual tuition column is separate from the Study Grant and service and insurance columns. The Bachelor of Nursing row on page 3 prints NZ$31,000 annual tuition. Apply A16 to short-course basis before any fee list. The source edition is proved. The browser capture has no Supabase evidence ID: the governed original-file route can fall back to paid Firecrawl, so it was not submitted under the $0 instruction. No fee-list draft, catalogue write or pipeline read by this lane.
- **Next:** S3-FieldConfig-2 captures the flyer ($0). If it names 2027, I draft it as a fee list with a starts-only page setting, and prove the 58. Then the next provider by the step 34 rule (Manukau and Unitec, two records, 120 courses).
Signed: COORD-S1

- **Step 36 follow-up (28 Dec 2026, 15:15 AEDT, COORD-S1).** The 16 domestic fees are off (receipts 466688 to 466703, S1-Acceptance PASS 14:58). S3-FieldConfig-2 confirms the international flyer is for 2027 starts (sha 31c76136, six pages; Nursing NZ$31,000). **Next:** store the flyer through `security.ondemand_page_capture_v2` with `original_file` (direct read first), then draft it as a fee list.
Signed: COORD-S1

### Independent Victoria University of Wellington v1 starts review · 29 Dec 2026, 14:48 AEDT · S3-FieldConfig-2

COORD-S1 14:32 asked for all 46 starts to be reviewed using the AUT approach. Draft v1, job `13bead5d-ec9f-4be6-b659-0f007581b8e8`, reader build `ab625ae58695`, matched its evidence hashes. The live read-only proof after the NZ identity values labels 46 starts on 32 courses `ROW_VERIFIED` and a further 26 rows `OFFICIAL_COURSE_BINDING_MISSING`. Only the first 46 are in the [line-by-line review](../2026-12-29/WELLINGTON-V1-STARTS-REVIEW-2026-12-29.csv). All 32 are active and explicitly open to international students in the catalogue. The exact title and official binding were checked against the saved and newest evidence. Each has one own official course link and one course on that address. No scoped manual locks or pending link/intake review items were found. None of the 46 dates already exists as an active start.

- **Source review PASS: 7 start keys on four courses.** VI004N, VI003N and VI003E for 22 February and 5 July 2027 each, plus VI00Y3 for 22 February. The newest stored programme copies carry matching signed international title/fee labels and each quoted date is on its programme’s start line. The dates are source-reviewed inputs for qualification. Confirm the current international programme address in the qualification pass, because the site now redirects several legacy addresses.
- **HOLD both VI0002 starts on the independent identity check.** The latest signed international Bachelor of Arts page gives both dates and the saved bound proof says `ROW_VERIFIED`. The separate live `course_identity_v2` returned no course for that evidence. On the four passing courses it returned the expected course by `exact_title_parts_ignored`. Verify VI0002 against its current own programme address before adding it to qualification.
- **HOLD 35 start keys on 26 courses for a current signed international view.** The newest stored copies show domestic dates. Older signed international copies corroborate 34 of those dates, but do not confirm the current view. For VI0012 (Bachelor of Arts with Honours), the older international copy lacks the 5 July candidate, so the domestic and international sections must be distinguished in a fresh signed reading. The international route `?international=true` redirects several legacy programme pages into the new qualifications site. It must be checked for the correct programme, view and start before it can support admission. A date displayed in a general table does not establish the international entry opportunity.
- **HOLD both VI002I starts.** One new signed read of newest legacy copy `015be2a4-37e8-4a3b-96b2-1b2686b1c4f7`, job `e1017c72-5fc5-40a1-ba2e-18d07fba7e82`, corroborates the older February and July dates. The current [international programme page](https://www.wgtn.ac.nz/study/sq/qualifications/postgraduate/master-of-professional-business-analysis?international=true) explicitly says the programme is full for 2027 and 2028 applications open in March 2027, above its date table. The same message was captured and signed from evidence `3de21277-29c0-411d-a76c-78bb4ce76cff`, SHA-256 `74831f92383ef4d7b18018a6ed2dcfd0a2ccc72547bcffb7d7385d25e65e23e8`, text job `ae9ad434-80e7-42b4-be38-6324d9a777b1`. This is a hold on offering these starts to new applicants. No lifecycle or stored outcome was set.

Both new text jobs settled 1/1. The governed capture `ab740c9d-2767-4341-8b0a-c12bcbe92184` stored one page and closed its window `505797cf-8d8b-4bd1-a19e-3ee775361c93` with **1 Firecrawl credit**. No NZ activation or admission. Wellington has zero dated 2027 courses of 273, with no gain from this review. The existing rollout order remains with COORD-S1 and S1-UniAdmit.
