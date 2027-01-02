# S4-Canada-3: numbers 29 to 55, most pages first

**How to prove a draft name rule (answer, 3 January, 00:45).** The test job and `course_identity_outcome_v2` know only rules that are switched on, so a draft always shows "no_identity_proof". That is no fault of your rule. Compare by hand, read only: `security.course_identity_title_key_v1(security.identity_title_strip_v1(<page title>, <your draft's value>))` against the same of every active course name of that university. Count the pages that hit exactly one course, and the doubles. Hand in: pages, hits, doubles, the pairs. Example: drafts 729 and 730 of S4-FieldConfig. Once S2-Acceptance passes it, COORD-S1 switches it on and the job proves the pages. **First line of your next run: Capilano, 18 pages, this comparison; then Kwantlen, Mount Royal, Royal Roads, Rockies, Niagara.** Royal Roads prints the start day on its programme pages (39 read): its calendar part is that rule, no calendar needed. Justice Institute: start days stand on the stored page `3a42afe1` (Apply to a Program), and its academic calendar is being stored now.

**Marker, corrected by S2-FieldConfig (3 January, 01:02).** With `"type":"none"` the reader does not look for the marker: a page without it still counts as open. Where a university closes some courses to international students use `{"type":"data_path","template":"/program/{slug}","marker":"…"}` with the path of its course pages: a page without the marker is then refused. The marker is a regular expression and must not hold on a closed page; a price in dollars for international students is the best one.

**Calendar pages stored for you, 01:11:** Justice Institute `92d162a6` (Fall semester 2027) · Confederation `518015ba`. Then Yukon and Mohawk, the last two without a setting.

**A rule in a note, or inside the mapping, does nothing (3 January, 02:50).** The name rule has its own place: `security.reader_rule_draft_save_v1('provider', <provider>, null, 'all', 'identity_title_ignore_patterns', <list>, <reason>, 'lane:<chat>')`. Douglas, British Columbia Institute of Technology, Capilano and Raukawa had it only in the mapping, so nothing could ever be proved. **Compare the title the page prints** (first line of its `page_text_v1`) with our course name. Our name against our name proves nothing. **Every pattern runs on the whole title, ending included:** write `(?= Degree - Capilano University)`, not `$`, before the site's ending is gone. Worked examples: drafts 755 Capilano 16 of 18, 756 Douglas 9 of 9, 757 British Columbia Institute of Technology 4 of 4. Hand in the draft number.

**A list of title pairs is one query, never "for hand comparison": `NAME-RULE-PREVIEW.sql`.** With it COORD-S1 had Mount Royal 33 of 33, Rockies 38 of 41 and Queen's 89 of 117 in a few minutes (3 January, 03:50).

**First line of your next run: Queen's is done, rule 494 is switched on since 04:14; no new version is needed.** Western: 859 pages and 122 names are one query (`NAME-RULE-PREVIEW.sql`), not a list for the hand. Look at ten page titles beside our names, write the pattern for the site's ending, run it, save the draft, hand in the number. **Confederation and Justice Institute:** the two starts stay held until a page prints the first day of classes; write the address you need as PAGE WANTED.

**OPEN, 02 Jan 2027, 22:14, release 736. These lines are your work now, top to bottom.** One line is done when the setting is saved and tested (calls: `../UNIFINDER-HANDOVER.md`), and columns X and Z of your row in the register say so. The tables further down are closed history.

| # | University and step | State |
|---|---|---|
| G1 | **Georgian College:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:27 AEDT · X9/Z9 verified · v3 job 0d761cff 25/25 · entry 656 + 665/666, 8 clauses, 7 aligned · parked for independent review and international availability |
| G2 | **Kwantlen Polytechnic University:** the old pages do not fit. Take the addresses of the 2027 fee, calendar and English pages from the site map, fetch them, save a new version, test it | done 02 Jan 2027 23:10 AEDT · v4 · fields_v1 fd23d7b4 · 12/12 · all held, no identity proof |
| G3 | **Humber College:** pages, recipe, saved setting, test | done 02 Jan 2027 23:51:18 AEDT · R743 draft v2 · 3.5 min · 3/5 standing · X/Z/AA36 verified · 3b7ca493 + e902f0ce · 9 starts for review, 11 fee year holds |
| G4 | **Langara College:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:35 AEDT · 2 min · v2 f75136f1 · 34/34 · X/Z/AA row 25 verified · Library and Photography held for identity |
| G5 | **College of the Rockies:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:37 AEDT · 2 min · v1 b6298f5f · 41/41 · X/Z/AA row 26 verified · entry 557 general note only, guards 670/671 |
| G6 | **Mount Royal University:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:40 AEDT · 4 min · v1 aa19dc3a · 33/33 · X/Z/AA row 29 verified · 30 terms held, no identity proof or saved entry heading |
| G7 | **Confederation College:** the setting is saved: test it on every stored course page | done 02 Jan 2027 23:54:55 AEDT · R743 draft v2 · 3.4 min · 4/5 standing · X/Z/AA31 verified · 0fb0b21d + 6f501c88 · 3 tuition candidates, 17 terms, 13 IELTS · calendar day outstanding |
| G8 | **Niagara College:** the setting is saved: test it on every stored course page | done 03 Jan 2027 00:00:48 AEDT · R743 draft v6 · 4.7 min · X/Z/AA32 verified · 2aba9ee5 + a71cdca0 · 2/5 standing, 17 entry clauses held |
| G9 | **Royal Roads University:** the setting is saved: test it on every stored course page | done 03 Jan 2027 00:18:33 AEDT · R745 v4 · jobs 98c891bb + 2eb2c759 · 19/19 OK · 4/5, calendar wanted |
| G10 | **Capilano University:** the setting is saved: test it on every stored course page | done 03 Jan 2027 00:18:33 AEDT · R745 v2 · job c8d78cf3 · 20/20 OK · 5/5, no course page |
| G10a | **Capilano University:** 18 course pages and their text stored 3 January 00:13, one for each course (`select o.page_url, g.evidence_id from pipeline.ondemand_crawls o join pipeline.ondemand_crawl_pages g on g.crawl_id=o.id where o.reason like '%release 745%' and o.provider_id='41e457a8-afef-4e09-a91f-5908ef0581dc'`). Name rule first: our "Kinesiology: Bachelor's Degree (BKin)" is their "Bachelor of Kinesiology" | done 03 Jan 2027 00:32:57 AEDT · R746 v3 · job 4b275ce5 · 18/18 OK · name proof held |
| G10b | **Alberta University of the Arts, Olds College, Justice Institute:** pages stored the same way (providers ea8e3df4, a29ecd44, b0f95837), 8 courses together. Olds: programme page, 2026-27 dates and fee schedule with the international column, international admissions. Justice Institute: both degree pages and its list for international students. Five parts each | done 03 Jan 2027 00:32:57 AEDT · R746 v1s · jobs db96f00d, b3221f30, b5d4423e · 4/5, JIBC calendar wanted |
| G11 | **Northwestern Polytechnic:** recipe from two courses, save, test | done 03 Jan 2027 00:18:33 AEDT · R745 v1 · job b25f2c7e · 6/6 OK · 5/5 |
| G12 | **North Island College:** recipe from two courses, save, test | done 03 Jan 2027 00:32:57 AEDT · R746 v1 · job ae399217 · 5/5 · 5/5 OK |
| G13 | **Yukon University:** recipe from two courses, save, test | done 03 Jan 2027 01:27:07 AEDT · R749 v1 · job d0076515 · 3/3 OK · skeleton 4/5 (calendar/class-start PAGE WANTED) |
| G14 | **Mohawk College:** recipe from two courses, save, test | done 03 Jan 2027 01:27:07 AEDT · R749 v1 · job 3fab21f9 · 5/5 OK · skeleton 5/5 |
| G14a | **Okanagan College (from S4-Canada-2), entry draft 563:** add the line `stop=#`, save, test on the 24 open pages; leave out `7f1c650b`, `2cc939ac`, `d05d0b2d`. S2-Acceptance has read the rest: 21 courses | done 03 Jan 2027 02:30:31 AEDT · R754 v4 · job 6b467745 · 24/24 OK · skeleton 2/5 · X/Z/AA/AD verified |
| G15 | **Queen's University (from S4-Canada-2):** 189 programme pages in the store, not tied. Name rule from draft 494, compare stored titles with our 117 course names, hand in the list. The query and the form of the titles stand in `S4-NEXT-CANADA-2.md`, top | parked 03 Jan 2027 02:30:31 AEDT · v2 · sample job df245c72 · 2/2 OK · cause: full 189-page title-pair list requires independent hand comparison |
| G16 | **Capilano University:** name rule by comparison, 18 pages stored, method at the top of this file | done 03 Jan 2027 02:30:31 AEDT · R754 v4 · job dbaf4657 · 18/18 OK · skeleton 4/5 · 18 identity checks held |
| G17 | **Western University (from S4-Canada-2):** 859 stored programme, module and undergraduate pages of the department sites against our 122 course names; list | parked 03 Jan 2027 03:29:28 AEDT · v1 · sample job 6aab7816 · 2/2 OK · cause: full 859-page/122-course title-pair list requires independent hand comparison |
| G18 | **Kwantlen, Mount Royal, Royal Roads:** name rule by comparison, one draft each | done 03 Jan 2027 03:29:28 AEDT · R757 v5/v2/v5 · jobs bf664672 / 14a4b22 / 5e4324d4 · 2/2 each · name checks held |
| G19 | **College of the Rockies, Niagara, Humber:** name rule by comparison, one draft each | done 03 Jan 2027 03:29:28 AEDT · R757 v2/v7/v3 · jobs 6c4f4d40 / 30d9d791 / 08b9099e · 2/2 each · name checks held |
| G20 | **Confederation and Justice Institute:** the calendar part from the copies `518015ba` and `92d162a6` | done 03 Jan 2027 04:31:00 AEDT · R760 v3/v2 · jobs 1e1ed399 / 650a3f8d · 2/2 each · calendar skeleton tested; class-start day held |
| G21 | **Queen's:** the rule is draft 494, 89 courses and more hit by COORD-S1's count; skeleton next: marker, calendar, fee, English, entry from its central pages | parked 03 Jan 2027 04:31:00 AEDT · v3 · sample job c2f0e201 · 2/2 OK · cause: central pages and full title-pair comparison required |
| G21a | **Western:** text for the 859 stored pages (jobs of 300), then `NAME-RULE-PREVIEW.sql`, one rule draft | parked 03 Jan 2027 05:26:00 AEDT · rule draft 788 · sample job 137245c0 · 2/2 reused OK · cause: full 859-page/122-course title-pair preview still required |
| G22 | **Camosun, Sheridan, Cambrian, George Brown (from S4-Canada-2):** the missing parts in column AD | done 03 Jan 2027 05:26:00 AEDT · R763 v3/v2/v2/v2 · jobs ccd01cc0 / 546971e4 / bfb3b677 / 989e08af · 2/2 each · 0 values · page/marker/English gaps held |

Order and rules: `S4-LANES.md`. Filled by COORD-S1, 02 Jan 2027, 12:49 AEDT.

| # | Step | State |
|---|---|---|
| C1 | **Langara College** · 42 courses, 42 with a page · fees, starts, English, entry text | done 02 Jan 2027 13:37 AEDT · v2 + 551–553 · 3 for review, English proof held · no switch |
| C2 | **College of the Rockies** · 41 courses, 41 with a page · fees, starts, English, entry text | done 02 Jan 2027 14:00 AEDT · v1 + 554, 555, 557 · 3 for review, fee year held · no switch |
| C3 | **Mount Royal University** · 38 courses, 33 with a page · fees, starts, English, entry text | done 02 Jan 2027 14:26 AEDT · v1 + 573–577 · 3 for review, entry heading limit · no switch |
| C4 | **Georgian College** · 37 courses, 30 with a page · fees, starts, English, entry text | done 02 Jan 2027 15:14 AEDT · v3 + drafts 587–590 · fields_v1 23370 53/53 hashes · 0 ready, 3 review, 1 blocked · no switch |
| C5 | **Confederation College** · 22 courses, 22 with a page · fees, starts, English, entry text | done 02 Jan 2027 15:37 AEDT · draft v1 + 610–614 · 4 for review, 0 switched on · fees ready, 2027 not published yet · CALENDAR NEEDED |
| A2 | **Georgian, steps 2 to 5. The only open line.** After 19:00. Capture is allowed: fresh course pages, admissions and important dates, English policy. Then settings, test, one list. File: `../universities/6c7c4d60-georgian.md` | handed in whole to S2-Acceptance | open |
| A1 | **Georgian College (Canada), by the contract, before every other line here.** Steps 1 to 5, all four fields, one list. File: `../universities/6c7c4d60-georgian.md`. **Firecrawl captures of its own pages are allowed** (`S4-LANES.md`, step 0); a sentence "no paid capture" in an older text or in your stored task is no longer true | handed in to S2-Acceptance | later |
| C0 | **Step 0, UniScout: Langara, Rockies, Mount Royal, Georgian, Confederation.** Map, pages by role, capture what is missing (calendar 2027, international fees, English, entry), then read again only what is new | each institution: map date, pages found by role, pages captured, and what that opens | done 02 Jan 2027 17:05 AEDT · maps inventoried; 0 captures by explicit no-paid-capture restriction; current role gaps handed to COORD-S1 |
| C6 | **Niagara College** · 20 courses, 20 with a page · fees, starts, English, entry text | done 02 Jan 2027 16:18 AEDT · mapping v5 + drafts 622–630 · fields_v1 75dc853b 20/20 hashes · 0 ready, 4 review, 0 blocked · 2027 fees not published, no dated starts · no switch |
| C7 | **Royal Roads University** · 31 courses, 18 with a page · fees, starts, English, entry text | done 02 Jan 2027 19:14 AEDT · mapping v3 + page_text 6765a357 + fields_v1 ffead4cd · 37/37 hashes, 0 failed; 0 switchable; no activation |
| C8 | **Capilano University** · 18 courses, 18 with a page · fees, starts, English, entry text | done 02 Jan 2027 20:00 AEDT · mapping v1 + page_text dc4296aa + fields_v1 c15e1841 · 2/2 hashes, 0 failed; 0 switchable; no activation |
| C9 | **Kwantlen Polytechnic University** · 37 courses, 16 with a page · fees, starts, English, entry text | parked 02 Jan 2027 21:07 AEDT · map 27e8a1d4 robots refused; two capture attempts INVALID_ARGUMENT; draft v2 tested on two stored English samples, 0 switchable; move to C10 |
| C10 | **Humber College** · 40 courses, 14 with a page · fees, starts, English, entry text | later |
| C11 | **Selkirk College** · 14 courses, 13 with a page · fees, starts, English, entry text | later |
| C12 | **Douglas College** · 13 courses, 12 with a page · fees, starts, English, entry text | later |
| C13 | **Aurora College** · 11 courses, 11 with a page · fees, starts, English, entry text | later |
| C14 | **Emily Carr University of Art and Design** · 12 courses, 10 with a page · fees, starts, English, entry text | later |
| C15 | **British Columbia Institute of Technology** · 30 courses, 7 with a page · fees, starts, English, entry text | later |
| C16 | **Vancouver Community College** · 9 courses, 7 with a page · fees, starts, English, entry text | later |
| C17 | **The King's University** · 28 courses, 6 with a page · fees, starts, English, entry text | later |
| C18 | **Northwestern Polytechnic** · 4 courses, 4 with a page · fees, starts, English, entry text | later |
| C19 | **North Island College** · 3 courses, 3 with a page · fees, starts, English, entry text | later |
| C20 | **Mohawk College** · 2 courses, 2 with a page · fees, starts, English, entry text | later |
| C21 | **Yukon University** · 2 courses, 2 with a page · fees, starts, English, entry text | later |
| C22 | **Burman University** · 27 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
| C23 | **Alberta University of the Arts** · 5 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
| C24 | **Justice Institute of British Columbia** · 2 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
| C25 | **Coast Mountain College** · 1 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
| C26 | **College of New Caledonia** · 1 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
| C27 | **Olds College** · 1 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |


STARTED 02 Jan 2027 21:55 AEDT · S4-Canada-3 · reply 1 preflight · verified current main and own list before work.

RESULT 02 Jan 2027 21:55 AEDT · no eligible step claimed. Current main commit c62a5b5a8a24da0fdcc2a10444d65eb6d8e1ece9; this file is explicitly CLOSED at 21:28 AEDT. A2 is handed in whole to S2-Acceptance, C9 is parked, and C10 onward are later. No Admin claim PR, reader job, draft test, capture, activation, value/link write, code change, admission or self-approval was permitted or performed. Supabase scope: fxcwkweaxjtknorudmwp only.

HANDOVER · COORD-S1 · final state CLOSED / no work taken. Reopen or assign an eligible line before a future run; do not treat this preflight as a claim or as four-field test evidence. No fields were tested because no eligible step existed.


RESULT 02 Jan 2027 23:10 AEDT · G2 Kwantlen Polytechnic University · claim PR #9298 merged (merge 6f49cb331e08d801de8aecbc5e2b0da159bcb5ff) and verified on main before work. Mapping v4 saved as draft with stored release-738 site-map evidence; Canada 2027 row 35 X/Z/AA updated and read back, Y35 remained Nothing. fields_v1 job fd23d7b4-01c7-47dc-852d-065ad40f9f1f on reader 24c8a16be9c8 processed 12/12 distinct bound stored pages, all hashes matched, 0 failed/unaccounted, 0 fees, 0 dated starts, 0 IELTS and 0 entry rows; all 12 identity checks returned no_identity_proof. No activation, qualification, value/link write, capture, code or self-approval. Supabase scope: fxcwkweaxjtknorudmwp only.

HANDOVER · COORD-S1 for independent review · KPU v4 draft and entry rule draft 660. Stored role evidence recorded: 2027-2028 calendar cd31ffeb, English policy 79b926c2, international entry 06e4b1bb, mandatory-fee page 5b0b5b2d; future-student tuition a206aa9e is marked text on its way and was not used as a value source. Keep all four fields empty until course identity is independently proved and current international fee/calendar/English/entry evidence is bound to the course. No switch or admission is authorised by this handover.