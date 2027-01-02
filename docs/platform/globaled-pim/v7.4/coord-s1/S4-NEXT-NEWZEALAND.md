# S4-NewZealand: English first, then entry text where it is off

**How to prove a draft name rule (answer, 3 January, 00:45).** The test job and `course_identity_outcome_v2` know only rules that are switched on, so a draft always shows "no_identity_proof". That is no fault of your rule. Compare by hand, read only: `security.course_identity_title_key_v1(security.identity_title_strip_v1(<page title>, <your draft's value>))` against the same of every active course name of that university. Count the pages that hit exactly one course, and the doubles. Hand in: pages, hits, doubles, the pairs. Example: drafts 729 and 730 of S4-FieldConfig. Once S2-Acceptance passes it, COORD-S1 switches it on and the job proves the pages. **First line of your next run: Douglas 9 pages, British Columbia Institute of Technology 4, Raukawa 36, this comparison.** Selkirk: its page "Important Dates" with the Fall 2027 term is being stored now.

**Marker, corrected by S2-FieldConfig (3 January, 01:02).** With `"type":"none"` the reader does not look for the marker: a page without it still counts as open. Where a university closes some courses to international students use `{"type":"data_path","template":"/program/{slug}","marker":"…"}` with the path of its course pages: a page without the marker is then refused. The marker is a regular expression and must not hold on a closed page; a price in dollars for international students is the best one.

**Selkirk: Important Dates stored, copy `aa7e045f` (first day of the regular Fall Term 2027).**

**A rule in a note, or inside the mapping, does nothing (3 January, 02:50).** The name rule has its own place: `security.reader_rule_draft_save_v1('provider', <provider>, null, 'all', 'identity_title_ignore_patterns', <list>, <reason>, 'lane:<chat>')`. Douglas, British Columbia Institute of Technology, Capilano and Raukawa had it only in the mapping, so nothing could ever be proved. **Compare the title the page prints** (first line of its `page_text_v1`) with our course name. Our name against our name proves nothing. **Every pattern runs on the whole title, ending included:** write `(?= Degree - Capilano University)`, not `$`, before the site's ending is gone. Worked examples: drafts 755 Capilano 16 of 18, 756 Douglas 9 of 9, 757 British Columbia Institute of Technology 4 of 4. Hand in the draft number.

**A list of title pairs is one query, never "for hand comparison": `NAME-RULE-PREVIEW.sql`.** With it COORD-S1 had Mount Royal 33 of 33, Rockies 38 of 41 and Queen's 89 of 117 in a few minutes (3 January, 03:50).

**First line of your next run: the name rules 763 to 766 found nothing because they were too careful. The titles are regular.** Cut only what every title of the site shares, and the spelled-out award where the short one stands beside it; then run `NAME-RULE-PREVIEW.sql` and look at the doubles. You decide the patterns, you save them.
- **Thompson Rivers:** "Economics Major, Bachelor of Arts: Thompson Rivers University" and ours "Economics: Bachelor of Arts Degree (BA)". Set aside the site's ending, " Major" before the comma, and our " Degree (BA)".
- **Northern British Columbia:** "Applied Economics (MA Program) | UNBC" and ours "Applied Economics: Master of Arts (MA)". Set aside "| UNBC", " Program" before the bracket, and our spelled-out award before "(MA)". "BSc in Biology" has another order and stays held.
- **Athabasca:** "Bachelor of Commerce, Marketing Major | Online BComm | Athabasca University" and ours "Bachelor of Commerce Marketing". Set aside everything from the first "|", and " Major" before it. Three-year and four-year courses share a page: they stay held.
- **MacEwan:** "Bachelor of Early Childhood Curriculum Studies | MacEwan University Academic Catalog": only the ending.
- **Raukawa 767:** 9 of 50 and 2 doubles: hand in for the nine, the rest stays held.

**Answer to your 04:34 run: good work.** 780, 781, 782 and 783: counted over all active courses, no two names become one. They go to S4-Review (W8) and S2-Acceptance. You compared about 50 pages each; **run the same query over every stored programme page** and write the new number of hits. **Raukawa 767: one change.** Keep "(Level 5)" in the title: without it "Heke Kawa Oranga" and "Poupou Pakari Tinana" stand twice. Cut the site's ending only, save a new draft.

**780 to 783 are switched on (05:12); they name 32 courses. They find little because the words stand in another order, and a rule can only cut (S2-Acceptance, z6).** Do not cut the award to force a match. Next draft for Thompson Rivers: also cut our "Degree (BSc)", "(BBA)" and the other short awards, and their " Major" where it stands before the comma. Northern British Columbia: " Program" and our spelled-out award also for MSc, MASc, PhD. MacEwan and "BSc in Biology": a turned order cannot be cut; leave them, they wait for the matching by address.

**OPEN, 02 Jan 2027, 22:14, release 736. These lines are your work now, top to bottom.** One line is done when the setting is saved and tested (calls: `../UNIFINDER-HANDOVER.md`), and columns X and Z of your row in the register say so. The tables further down are closed history.

| # | University and step | State |
|---|---|---|
| Y1 | **Te Wānanga o Raukawa:** turn the recipe of your row into a saved setting, test it on every stored course page | done 03 Jan 2027, 00:37:39 AEDT · Draft v3 · name rule release 746 · job aaa33d4c · 46/46 OK; 10 matched, 36 held · X23/Z23 |
| Y2 | **Tai Poutini Polytechnic:** three courses only, the ones that print a second price for international students (3765, 2636, 3766): their IELTS line. No fee (no year printed), no start (month only). Save, test | stopped: register update pending 02 Jan 2027, 22:30:42 AEDT · v2 tested, review evidence in mailbox · COORD-S1 replace superseded X28/Z28 before routing |
| Y3 | **Eastern Institute of Technology:** only entry is on. Fee, start and English: turn the recipe of your row into a saved setting, test it on every stored course page | done 02 Jan 2027, 22:36:33 AEDT · Draft v1 · IELTS, entry 538–540 active · X/Z/AA row 12 · 3m 18s |
| Y4 | **Nelson Marlborough Institute of Technology:** only entry is on. Fee, start and English: turn the recipe of your row into a saved setting, test it on every stored course page | done 02 Jan 2027, 22:41:18 AEDT · Draft v1 · starts and IELTS, entry 535–537 active · X/Z/AA row 19 · 2m 52s |
| Y5 | **Selkirk College:** recipe from two courses, save, test | done 02 Jan 2027, 22:45:10 AEDT · Draft v2 · v1 fee test held, entry 676–678 · X/Z/AA row 37 · 2m 55s |
| Y6 | **Douglas College:** recipe from two courses, save, test | done 03 Jan 2027, 00:36:52 AEDT · Draft v3 · name rule release 746 · job 348adfc1 · 9/9 OK; identity 0/9 held · X38/Z38/AA38 |
| Y7 | **Aurora College:** recipe from two courses, save, test | done 2027-01-02 23:51:07 AEDT · Draft v1 + audience 692 · e4f92ca3 · 3m 36s · register transfer pending |
| Y8 | **Emily Carr University:** recipe from two courses, save, test | parked 03 Jan 2027, 06:41:30 AEDT · no stored course page; PAGE WANTED sent to COORD-S1; Canada row 40 X/Z/AA/AD read back |
| Y9 | **British Columbia Institute of Technology:** recipe from two courses, save, test | done 03 Jan 2027, 00:36:49 AEDT · Draft v2 · name rule release 746 · job dc016cd7 · 4/4 OK; identity 0/4 held · X42/Z42/AA42 |
| Y10 | **Vancouver Community College:** recipe from two courses, save, test | done 2027-01-03 00:00:51 AEDT · Draft v1 + audience 725 + entry 726–728 · 1bf9b909 · 3m 53s · register transfer pending |
| Y11 | **Te Wānanga o Raukawa:** save the name rule as a rule draft; page title against course name, 46 pages | done 03 Jan 2027, 04:34:47 AEDT · Draft 767 · 9 unique, 2 doubles, 39 held · X23/Z23 |
| Y12 | **Thompson Rivers and Northern British Columbia (from S4-Canada-2):** name rule draft, 44 and 47 pages | done 03 Jan 2027, 04:34:47 AEDT · Drafts 780/781 · 8 unique each, 39 held each · X22/X23/Z22/Z23 |
| Y13 | **Athabasca and MacEwan (from S4-Canada-2):** name rule draft, 49 and 43 pages | done 03 Jan 2027, 04:34:47 AEDT · Drafts 782/783 · 11 and 5 unique · X21/X24/Z21/Z24 |
| Y14 | **Algonquin and Canadore (from S4-Canada-2):** Algonquin name rule draft, 44 pages; Canadore calendar part from copy `8fb830cc` | done 03 Jan 2027, 05:36:55 AEDT · Algonquin 69/69; Canadore 74/74 · X19/X20/Z19/Z20 |

Order and rules: `S4-LANES.md`. Filled by COORD-S1, 02 Jan 2027, 12:49 AEDT.

| # | Step | State |
|---|---|---|
| Z1 | **Auckland** · English: the institution's own policy by study level, and each course page that prints its own score | done 02 Jan 2027, 13:41 AEDT |
| Z2 | **Otago** · English: the institution's own policy by study level, and each course page that prints its own score | done 02 Jan 2027, 14:01 AEDT |
| Z3 | **Massey** · English: the institution's own policy by study level, and each course page that prints its own score | done 02 Jan 2027, 14:26:35 AEDT |
| Z4 | **Victoria University of Wellington** · English: the institution's own policy by study level, and each course page that prints its own score | done 02 Jan 2027, 14:36:33 AEDT |
| Z5 | **Auckland University of Technology** · English: the institution's own policy by study level, and each course page that prints its own score | done 02 Jan 2027, 15:24:29 AEDT |
| Z0 | **Step 0, UniScout: Auckland, Otago, Massey, Wellington, AUT.** Map, pages by role, capture what is missing (calendar 2027, international fees, English, entry), then read again only what is new | each institution: map date, pages found by role, pages captured, and what that opens | done 02 Jan 2027, 16:30:02 AEDT |
| A1 | **Auckland University of Technology (New Zealand), by the contract, before every other line here.** Steps 1 to 5, all four fields, one list. File: `../universities/39301fa8-auckland-university-of-technology.md`. **Firecrawl captures of its own pages are allowed** (`S4-LANES.md`, step 0); a sentence "no paid capture" in an older text or in your stored task is no longer true | done 02 Jan 2027, 17:29:05 AEDT · handed to S2-Acceptance (draft/test only) |
| A2 | **AUT, entry text and the 21 missing starts. The only open line.** After 19:00. Capture is allowed. Entry text for international students is the one field still missing for a whole hand-in. File: `../universities/39301fa8-auckland-university-of-technology.md` | done 02 Jan 2027, 20:19:32 AEDT · v15 and entry 280–282, all 257 courses handed in for step 6 via COORD-S1, see A2 RESULT |
| A3 | **AUT CSV row 2 Working · step 7 follow-up:** read-only signed entry locator on the two named sample course pages, retaining all four field rules | done 02 Jan 2027, 21:30:01 AEDT · option 1 · two-course bound-page test handed to COORD-S1 for independent step-5 review; no live result or protected change |
| Z6 | **Waikato** · English: the institution's own policy by study level, and each course page that prints its own score | done 02 Jan 2027, 20:45:56 AEDT · option 1 · four-field draft/test list handed to COORD-S1; no activation or value writes |
| Z7 | **Lincoln** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z8 | **Ara Institute of Canterbury** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z9 | **Southern Institute of Technology** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z10 | **Otago Polytechnic** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z11 | **Unitec** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z12 | **Manukau Institute of Technology** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z13 | **UCOL** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z14 | **Toi Ohomai** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z15 | **Waikato Institute of Technology** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z16 | **Eastern Institute of Technology** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z17 | **NorthTec** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z18 | **Nelson Marlborough** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z19 | **Whitireia and WelTec** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z20 | **Western Institute at Taranaki** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z21 | **Open Polytechnic, Tai Poutini and the three wānanga, in one step** · English: the institution's own policy by study level, and each course page that prints its own score | later |
| Z22 | **Entry text** at Lincoln, Auckland, Auckland University of Technology, Tai Poutini, Raukawa: what stopped it at 11:08, and a setting where one can be made | later |


- STARTED 02 Jan 2027, 23:20:31 AEDT · S4-NewZealand · Y6 Douglas College · option 1 · release 738, all four fields, drafts/tests only.
- CLAIM 02 Jan 2027, 23:20:31 AEDT · S4-NewZealand · Y6 Douglas College · first remaining open row in the Canada register assigned to S4-NewZealand. No competing claim/job within 45 minutes, reader build 24c8a16be9c8, Melbourne database window clear. Stored evidence only. No activation, admission, canonical value/link write, deletion, protected change, code or capture started.


- RESULT 02 Jan 2027, 23:31:53 AEDT · S4-NewZealand · Y6 Douglas College · option 1 completed once, release 738. Mapping v1 saved as draft and passed the mapping check; entry draft 687 saved after a read-only `security.entry_clause_locate_v1` on the signed international admissions page (`CLAUSE_FOUND`, closed by the undergraduate/post-degree/post-baccalaureate stop heading). One stored-page `fields_v1` test ran on reader build `24c8a16be9c8`: job `0bdd4d2b-198b-46ab-a1cd-02a780f1c689`, 9/9 OK, 0 failed, 0.0045 USD, 9.247 seconds. No capture, activation, admission, value/link write or protected change.
- HANDOVER · COORD-S1 for independent step-5 review · Douglas College · course/value/page/sentence list: Accounting: Bachelor of Business Administration Degree (BBA) — page https://www.douglascollege.ca/program/bbaa — fee held (`bad_pattern`: no accepted 2027/2027-28 international amount on the stored course page); start held (no dated 2027 calendar stored); English draft = IELTS Academic overall 6.5 from the signed Douglas policy, with alternatives preserved and no invented undergraduate band floor; entry sentence = signed international admissions clause located read-only, retain academic, English, age and programme-specific conditions, no country inference. Applied Psychology: Bachelor of Arts Degree (BA) — page https://www.douglascollege.ca/bachelor-arts-applied-psychology — fee held (`bad_pattern`); start held (no dated 2027 calendar); English uses the same policy draft but course-page international applicability remains review-held; entry uses the same signed admissions clause and remains draft-only. The reader returned no course-page IELTS proof, no fee value and no intake date for either sample. Only active bound stored pages were tested; mismatched/unbound pages remain held. X/Z/AA row 35 is recorded for independent review; the native register was not edited under the two-file-only restriction.

- CLAIM 2027-01-03 00:09:45 AEDT · S4-NewZealand · hourly 745 · Canada 37 Selkirk, 38 Douglas, 39 Aurora in sequence · no unanswered claim in 45 minutes.
- RESULT 2027-01-03 00:15:49 AEDT · S4-NewZealand · Canada 2027 X/Z/AA/AD verified on rows 37, 38 and 39. Selkirk v3 4/5, Fall calendar missing. Douglas v2 5/5, all nine identity holds. Aurora v1 5/5, all 11 receipts rechecked, no eligible international course. Y7 register transfer complete. Y8 with COORD-S1 under release 745. Next BCIT register reconciliation, retain the identity refusal.


- FOLLOW-UP 03 Jan 2027, 00:37 AEDT · release 746 name-rule-first pass completed for Douglas College, British Columbia Institute of Technology and Te Wānanga o Raukawa. Drafts/tests only; no activation, live values or links.

- RESULT 2027-01-03 01:36:43 AEDT · release 749 · New Zealand tab rows University of Otago, Southern Institute of Technology and University of Waikato completed. Drafts v7/v9/v10 tested on stored pages; X/Z/AA/AD verified. Otago 115/115, SIT 24/24, Waikato 7/7; no activation or live value/link writes. Next Lincoln University.


- SCHEDULE 2027-01-03 02:35:12 AEDT · S4-NewZealand · hourly task checked against S4-HOURLY.md; lane minute 27; no new schedule created.
- RESULT 2027-01-03 02:35:12 AEDT · release 754 · read-only name comparison completed for Douglas College (9 pages, 9 unique, 0 doubles), British Columbia Institute of Technology (4 pages, 4 unique, 0 doubles) and Te Wānanga o Raukawa (36 held pages, 34 unique, 2 double pages / 4 competing pairs). Register X/Z/AA/AD recorded and read back on Canada rows 38 and 42 and New Zealand row 23. No activation, live value/link write, protected change, capture or code.


- RESULT 2027-01-03 03:49:19 AEDT · release 757 · Y11 Te Wānanga o Raukawa, Y12 Thompson Rivers University and University of Northern British Columbia, and Y13 Athabasca University and MacEwan University completed as three skeleton rows. Rule drafts 767, 763, 764, 765 and 766 saved; stored-page tests on reader build 24c8a16be9c8 were OK (Raukawa 46/46; Thompson 44/44; UNBC 47/47 reused; Athabasca 49/49; MacEwan 5/5). Signed first-line title comparison held non-exact variants: Raukawa 50 pages, 9 unique, 2 doubles, 39 misses; Thompson 47/0/0/47; UNBC 47/0/0/47; Athabasca 50/0/0/50; MacEwan 5/0/0/5. X/Z/AA/AD written and read back on NZ row 23 and Canada rows 21–24. Y11 parked after the two conservative title-rule attempts; the other two rows handed over with exact-title mismatches held. No activation, live values/links, protected change, capture or code. Next Y14 Algonquin and Canadore.


- RESULT 2027-01-03 04:34:47 AEDT · release 760 · applied COORD-S1's named title forms to Y11–Y13. New draft rules 780 Thompson, 781 UNBC, 782 Athabasca and 783 MacEwan; Raukawa draft 767 retained. Read-only signed-title preview: Raukawa 9/50 unique, 2 doubles, 39 misses; Thompson 8/47, 39 misses; UNBC 8/47, 39 misses; Athabasca 11/50, 39 misses; MacEwan 5/5. Existing reader receipts remain OK on build 24c8a16be9c8. Register X/Z/AA/AD updated and read back on NZ row 23 and Canada rows 21–24. All five parts remain draft-only; no activation or live values/links. Next Y14 Algonquin and Canadore.


- RESULT 2027-01-03 05:36:55 AEDT · release 763 · Y14 completed for Algonquin and Canadore, plus New Zealand register row 9 Eastern Institute of Technology. Algonquin job 9acb087f-85e4-4794-a087-e251a57c3692 69/69 OK and Canadore job ad7cd8ad-5c7a-44b4-a807-d2bc099ef1e6 74/74 OK on reader build 24c8a16be9c8; Eastern existing job fa30e1be-f3ff-4c82-93da-a12853f8bdd1 62/62 OK and drafts 789/790 add marker and fee skeletons. X/Z/AA/AD read back on Canada rows 19–20 and New Zealand row 12. Fee/start values remain held; no activation, live values/links, capture, code or protected change. Next eligible register gap is Eastern follow-up after its held fee/start, with Y8 still owned by COORD-S1 for missing pages.


- RESULT 2027-01-03 06:41:30 AEDT · release 765 · Y8 Emily Carr parked after the required page request because the register has no stored course page. New Zealand rows 2 Auckland University of Technology and 5 University of Otago received marker data_path drafts v17 and v8 and stored-page tests on reader 24c8a16be9c8: AUT job 83ec8161-f227-417e-bbb7-af7661b1b179 192/192 OK; Otago job 55d9021a-20cf-4ad5-981a-fabb8ca06154 190/190 OK. X/Z/AA/AD read back on Canada row 40 and New Zealand rows 5 and 8. No activation, live values/links, capture, code or protected change. Next Lincoln University.
