# S4: the next steps, run one at a time

**How to prove a draft name rule (answer, 3 January, 00:45).** The test job and `course_identity_outcome_v2` know only rules that are switched on, so a draft always shows "no_identity_proof". That is no fault of your rule. Compare by hand, read only: `security.course_identity_title_key_v1(security.identity_title_strip_v1(<page title>, <your draft's value>))` against the same of every active course name of that university. Count the pages that hit exactly one course, and the doubles. Hand in: pages, hits, doubles, the pairs. Example: drafts 729 and 730 of S4-FieldConfig. Once S2-Acceptance passes it, COORD-S1 switches it on and the job proves the pages. **Your way of doing it is now the way for all. Next: Carleton, Alberta, Lethbridge, Calgary.**

**Marker, corrected by S2-FieldConfig (3 January, 01:02).** With `"type":"none"` the reader does not look for the marker: a page without it still counts as open. Where a university closes some courses to international students use `{"type":"data_path","template":"/program/{slug}","marker":"…"}` with the path of its course pages: a page without the marker is then refused. The marker is a regular expression and must not hold on a closed page; a price in dollars for international students is the best one.

**Most of the "courses with no page" are in the store, only not tied (counted 01:20).** Different addresses of programme and degree pages stored and not tied to a course: British Columbia 949, Alberta 708, Simon Fraser 536, Calgary 526, Victoria 387, Lethbridge 255, Manitoba 227 (Western 859 with S4-Canada-2). For each of your universities, in this order of missing courses: **Alberta 298, British Columbia 231, Calgary 150, Victoria 91, Manitoba 82, Lethbridge 63, Simon Fraser 54.** One comparison, read only: every stored page title of the university against the names of its courses without a page, with the draft name rule. Hand in the list course, address, copy, title; one course one page, doubles out. S2-Acceptance reads it, S2-UniAdmit ties it. Nothing is fetched for a course before this comparison.

**A rule in a note, or inside the mapping, does nothing (3 January, 02:50).** The name rule has its own place: `security.reader_rule_draft_save_v1('provider', <provider>, null, 'all', 'identity_title_ignore_patterns', <list>, <reason>, 'lane:<chat>')`. Douglas, British Columbia Institute of Technology, Capilano and Raukawa had it only in the mapping, so nothing could ever be proved. **Compare the title the page prints** (first line of its `page_text_v1`) with our course name. Our name against our name proves nothing. **Every pattern runs on the whole title, ending included:** write `(?= Degree - Capilano University)`, not `$`, before the site's ending is gone. Worked examples: drafts 755 Capilano 16 of 18, 756 Douglas 9 of 9, 757 British Columbia Institute of Technology 4 of 4. Hand in the draft number.

**A list of title pairs is one query, never "for hand comparison": `NAME-RULE-PREVIEW.sql`.** With it COORD-S1 had Mount Royal 33 of 33, Rockies 38 of 41 and Queen's 89 of 117 in a few minutes (3 January, 03:50).

**First line of your next run: Lethbridge 774 is on HOLD (S2-Acceptance, w6).** It cuts the award away, so 43 names stand for two to four courses. Save a new draft that cuts only the site's ending (" | University of Lethbridge") and nothing else: the award and the words in brackets stay. Count the doubles over all 199 active courses; the last column of `NAME-RULE-PREVIEW.sql` must be 0. Simon Fraser 716 is on since 00:20: nothing more to do. Then **Carleton** and **Manitoba**: compare the title of the stored pages with our names in the same way.

**OPEN, 02 Jan 2027, 22:14, release 736. These lines are your work now, top to bottom.** One line is done when the setting is saved and tested (calls: `../UNIFINDER-HANDOVER.md`), and columns X and Z of your row in the register say so. The tables further down are closed history.

| # | University and step | State |
|---|---|---|
| F1 | **University of Calgary:** turn the recipe of your row into a saved setting, test it on every stored course page | done 02 Jan 2027 22:24:27 AEDT (v1 and entry 661–663 tested, Canada 2027 X28/Z28 verified, OFF) |
| F2 | **Carleton University:** turn the recipe of your row into a saved setting, test it on every stored course page | done 02 Jan 2027 22:37:49 AEDT (row 49, fe72392f-ee1c-411b-b604-386d3f8174ec, 3.9 min, OFF) |
| F3 | **University of British Columbia:** the setting is saved: test it on every stored course page | Parked 02 Jan 2027 22:36:32 AEDT · Canada 2027 X/Z/AA row 10 · 344 copies exceed 300, no new job |
| F4 | **University of Lethbridge:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:41:10 AEDT · Canada 2027 X/Z/AA row 12 · v2 · c3d1e562 + e5544953 · OFF |
| F5 | **Conestoga College:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:46:08 AEDT · Canada 2027 X/Z/AA row 4 · v5 · 2ab2aaf4 · OFF |
| F6 | **University of Alberta:** the setting is saved: test it on every stored course page | done 02 Jan 2027 22:41:33 AEDT (row 11, 231c57bb-7fad-4952-9fb1-2ed85a65fc2e, 3.3 min, OFF) |
| F7 | **Simon Fraser University:** the setting is saved: test it on every stored course page | Parked 02 Jan 2027 22:46:06 AEDT (row 13, 64290e13-302a-4e3e-b00f-974be7cdfcbd, 4.5 min, OFF) |
| F8 | **University of Victoria:** the setting is saved: test it on every stored course page | done 02 Jan 2027 23:02:16 AEDT · v4 tested · 143/143 hashes OK · 30 fresh + 113 reused · OFF |
| F9 | **Durham College:** the setting is saved: test it on every stored course page | done 02 Jan 2027 23:56:45 AEDT · R743 v4 · Canada 2027 row 15 · 4.9 min · OFF |
| F10 | **University of Manitoba:** recipe from two courses, save, test | done 02 Jan 2027 23:52:26 AEDT · v1 tested · 889c5907 · Canada 2027 X/Z/AA/AD row 41 · OFF |
| F11 | **University of the Fraser Valley:** recipe from two courses, save, test | stopped: Parked, 0/14 course identities proved · 02 Jan 2027 23:54:13 AEDT · v1 tested · c2b44333 · Canada 2027 X/Z/AA/AD row 27 · OFF |
| F12 | **Vancouver Island University:** recipe from two courses, save, test | stopped: Parked, 0/32 course identities proved · 02 Jan 2027 23:56:05 AEDT · v1 tested · e524b062 · Canada 2027 X/Z/AA/AD row 30 · OFF |
| F13 | **The King's University:** recipe from two courses, save, test | Parked 02 Jan 2027 23:51:51 AEDT · R743 v1 · Canada 2027 row 44 · 2.3 min · OFF |
| F13a | **Durham College, fee:** the latest published international fee of each course with its own year, from the college's own fee page; 102 courses get their start today and have no fee | open |
| F13b | **Conestoga, fee version 6:** the test refuses it with `aud_value_not_in_quote`: one quote has to hold the amount and the international column. Five courses wait: 1132, 1097, 0057, 1556, 1580 | open |
| F14 | **University of Alberta:** 298 courses without a page against 708 stored programme pages: name rule, comparison, list (course, address, copy, title) | open |
| F15 | **University of British Columbia:** 231 courses against 949 stored pages, with name draft 714; Okanagan and Vancouver never mixed | open |
| F16 | **University of Calgary:** 150 courses against 526 stored pages, with name draft 744 | open |
| F17 | **University of Victoria:** 91 against 387, with name draft 715 | open |
| F18 | **University of Manitoba:** 82 against 227 | open |
| F19 | **University of Lethbridge 63 against 255, Simon Fraser 54 against 536** (draft 716) | open |
| F5a | **Conestoga College** · R742/743 fee-year retest and marker | done 03 Jan 2027 00:02:29 AEDT · R743 v6 · Canada 2027 row 4 · 4.9 min · OFF |
| F20 | **University of Lethbridge:** a new name rule draft that cuts only " | University of Lethbridge"; award and brackets stay; doubles over all 199 courses must be 0 | open |
| F21 | **Carleton University:** `NAME-RULE-PREVIEW.sql` over every stored programme page; draft or hits, doubles 0 | open |
| F22 | **University of Manitoba:** the same | open |
| F23 | **University of British Columbia, Victoria, Simon Fraser, Calgary, Alberta:** the name rules are on. One list each: course, page id, page title, for every course without a page that now has exactly one. Hand it to S2-UniAdmit for the tie, as at Queen's (103 of 103) | open |

COORD-S1, 02 Jan 2027, 11:26 AEDT, release 708. Platform Admin, 2 January 2027, 11:24: he wants to start the next step himself after each answer, without waiting for the hourly task; the hourly task stays for when he is away. COORD-S1 keeps this list filled. Order and rules: `S4-FIELDCONFIG-STANDING-ORDER.md`.

## How a run works, by hand or by the hourly task
1. Read this file on main. Take the **first line whose state is `open`.**
2. **Claim it before any work:** set its state to `claimed <chat name> <time AEDT>`, merge, read back. A line claimed less than 45 minutes ago belongs to another run: take the next. Older than 45 minutes without a result: it may be taken over, and say so.
3. Do that one line to its end. Not two.
4. Set the state to `done <time>` or `stopped: <cause>`, and post one RESULT line in the mailbox.
5. **End every answer in the chat with exactly these lines:**

```
LIVE: <courses that went live since the last answer, by university>
NOW: <university> · step <1 to 8> · <result in one sentence>
STUCK: <cause, who removes it, by when> or nothing
NEXT: <the next step of the same university>
Reply 1 to run it now · 2 to check the mailbox only · 3 to see the step after it
```

- **1** runs the next open step at once. **2** reads `mailbox/COORD-S1-TO-LANES.md` and the newest verdicts, reports, runs nothing. **3** shows the following step, runs nothing and changes no state.
- The hourly task does the same as **1**, once. If a claim younger than 45 minutes stands for this chat, it stops and says so.
- No open step left: write "LIST EMPTY, COORD-S1 fills it at minute 40" and run nothing.
- 17:30 to 19:00 today: reading and writing of files only, no database job.

## The list
| # | Step | Finished when | State |
|---|---|---|---|
| N1 | **Edith Cowan, English 6:** record its test on reader 24c8a16be9c8 (117 of 117 already match; 108 own-code courses, S2-Acceptance's exclusions of 11:01) | the version stands as `qualified`; one line to COORD-S1 | done 02 Jan 2027 11:33:18 AEDT (v6 → qualified v14, English 1366) |
| N2 | **Canada, Conestoga, starts:** save and test S2-Build-2's draft, `2027-01-02/CANADA-FIRST-FIVE-FEES-AND-STARTS.md` (22 starts at 17 courses). Never a start the page calls suspended | tested set, list to S2-Acceptance | done 02 Jan 2027 11:55:39 AEDT (v3/v4 tested, S2 review, switch held) |
| N3 | **Canada, six stored documents** named in the same file (Okanagan four, Victoria one, Conestoga one): what each prints for 2027, international | one table: document, amount, year, audience; or "not published" with the words | done 02 Jan 2027 12:13:17 AEDT (6/6 documents, see 2027-01-02/S4-CANADA-DOCUMENTS-N3.md) |
| N3a | **Canada, English:** British Columbia, Conestoga, Alberta, Lethbridge, Victoria. All accepted tests as printed, overall and each part; the university's own page, international applicants | draft with the reviewer, or blocked with the cause | done 02 Jan 2027 12:32:33 AEDT (5 blocked, 670 cases to S2-Acceptance, no switch) |
| N3c | **Canada, English, make the drafts that your N3a already proves.** One setting each for British Columbia (Vancouver undergraduate), Alberta (undergraduate, English-speaking), Lethbridge (undergraduate), Victoria (graduate): IELTS, TOEFL by its two scales, PTE, by study level. CAEL, Duolingo and Cambridge only where the register knows them; what it does not know is left out and named, it does not stop the rest. Programmes with their own higher score are named and excluded. Do this before N3b | four tested drafts with S2-Acceptance | done 2027-01-02 13:22:59 AEDT (four English drafts tested, S2-Acceptance, OFF) |
| N3b | **Canada, English:** Simon Fraser, Durham, North Atlantic, Camosun, Okanagan | the same | done 02 Jan 2027 12:55:30 AEDT (5 drafts for review, 41 named, SFU level only, all OFF) |
| N3d | **Canada, English, the first settings to switch on: Durham 3, Camosun 1, North Atlantic 1.** S2-Acceptance passed 22, 5 and 2 courses by name (13:07). Save each test as qualified, with the passed courses as cases and a page that must stay empty; leave out Music Technologies, Bookkeeping, Archaeological Field Assistant, 1B8, 2B1, 2B3, 3A5, 4A2, 573, 802, 869 | three versions stand as `qualified` | stopped: 02 Jan 2027 14:02:18 AEDT · North Atlantic qualified v3 (1380). Durham v3 and Camosun v1 need CaseTest-PolicySource, 27 missing course proofs. All OFF |
| N3e | **Canada, English, British Columbia, Alberta, Lethbridge, Victoria once more.** S2-Acceptance 13:26: the numbers are right, the proof is missing. Each quote is the printed sentence with its score, the audience in the page's own words, IELTS and PTE only, no course with a rule of its own (Victoria law, leadership, educational psychology; Lethbridge education; Alberta Juris Doctor), and one line for each course: code, title, page, live score, new score | four drafts, each with its list of courses | done 2027-01-02 14:25:45 AEDT (4 drafts OFF, 157 named, 51 controls. S2-Acceptance review pending) |
| N4 | **Canada, entry text:** British Columbia, Conestoga | draft with the reviewer, or blocked with the cause | done 02 Jan 2027 15:16:36 AEDT (UBC 272/344 found, Conestoga 0/265; S2 review, OFF) |
| N5 | **Canada, entry text:** Alberta, Lethbridge, Victoria | the same | done 02 Jan 2027 15:40:45 AEDT (Alberta and Lethbridge with S2-Acceptance via COORD-S1, Victoria blocked, all OFF) |
| N6 | **Canada, entry text:** Simon Fraser, Durham, Calgary, Carleton | the same | done 02 Jan 2027 16:22:16 AEDT (4 providers answered, all blocked, no safe identity-backed international clause, all OFF) |
| A1 | **Conestoga College (Canada), by the contract, before every other line here.** Steps 1 to 5, all four fields, one list. File: `../universities/7b35d38d-conestoga.md`. **Firecrawl captures of its own pages are allowed** (`S4-LANES.md`, step 0); a sentence "no paid capture" in an older text or in your stored task is no longer true | handed in to S2-Acceptance | done 02 Jan 2027 17:11:16 AEDT (map/source inventory, ties, settings and four-field draft/test handover; no activation) |
| N3f | **Step 0, UniScout: British Columbia, Alberta, Conestoga, Victoria, Simon Fraser, Lethbridge, Calgary, Durham, and Carleton (its first map is of today).** Map, pages by role, capture what is missing (calendar 2027, international fees, English, entry), then read again only what is new | each institution: map date, pages found by role, pages captured, and what that opens | stopped: 02 Jan 2027 18:03:50 AEDT · no database job permitted 17:30–19:00 AEDT; resume after 19:00 |
| A3 | **Conestoga, entry and English. The only open line.** The stop of 18:59 was the quiet window, which ended at 19:00. 183 fresh pages are stored, 170 of them course admissions pages with the heading "Admission requirements". File: `../universities/7b35d38d-conestoga.md` | handed in whole to S2-Acceptance | done 02 Jan 2027 21:05:44 AEDT (English-only per Delivery Contract §3; draft 648; 2/2 sample pages held for S2-Acceptance; entry untouched; no activation) |
| A2 | **Conestoga, steps 2 to 5 again. The only open line.** After 19:00. Capture is allowed: the twelve course pages, `<course address>/admissions` for every course, and the college's English page (S2-Acceptance 17:20 names them; COORD-S1 fetches the first ones). Then entry text and English, one list. File: `../universities/7b35d38d-conestoga.md` | handed in whole to S2-Acceptance | stopped: 02 Jan 2027 18:59:41 AEDT · no database job permitted 17:30–19:00 AEDT; resume after 19:00 |
| N7 | **Canada, fees and starts:** Alberta, Lethbridge, Simon Fraser. A 2026-27 fee is never 2027; the setting is made, the cell says "on, 2027 not published yet" | tested draft each | later |
| N8 | **Canada, fees and starts:** Durham, British Columbia, Victoria, Calgary, Carleton | the same | later |
| N9 | Canada 10 to 28 | now S4-Canada-2, `S4-NEXT-CANADA-2.md` | moved |
| N10 | Canada 29 to 55 | now S4-Canada-3, `S4-NEXT-CANADA-3.md` | moved |
| N11 | **Australia's 41 blocked cells:** for each, which one thing opens it, and who can do it (page, calendar, host, platform change, never). Most courses first | one table of 41 lines; what a setting can open is done at once | later |
