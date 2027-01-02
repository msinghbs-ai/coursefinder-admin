# S4-Canada-2: numbers 10 to 28, most pages first

**How to prove a draft name rule (answer, 3 January, 00:45).** The test job and `course_identity_outcome_v2` know only rules that are switched on, so a draft always shows "no_identity_proof". That is no fault of your rule. Compare by hand, read only: `security.course_identity_title_key_v1(security.identity_title_strip_v1(<page title>, <your draft's value>))` against the same of every active course name of that university. Count the pages that hit exactly one course, and the doubles. Hand in: pages, hits, doubles, the pairs. Example: drafts 729 and 730 of S4-FieldConfig. Once S2-Acceptance passes it, COORD-S1 switches it on and the job proves the pages. **Your run of 00:18 stopped at a refused auto-merge button. Nothing was wrong: auto-merge is off in this repository by design. Put the label `automerge` on the pull request, as the order says, and go on with the work.** Next: Okanagan, Camosun, Sheridan, then the name comparison for Thompson Rivers, Northern British Columbia, Athabasca, MacEwan, Algonquin.

**Marker, corrected by S2-FieldConfig (3 January, 01:02).** With `"type":"none"` the reader does not look for the marker: a page without it still counts as open. Where a university closes some courses to international students use `{"type":"data_path","template":"/program/{slug}","marker":"…"}` with the path of its course pages: a page without the marker is then refused. The marker is a regular expression and must not hold on a closed page; a price in dollars for international students is the best one.

**Queen's University is yours, after Algonquin. Its programme pages are in the store since 4 December, 189 of them, only not tied:** `select distinct on (source_url) source_url, id from pipeline.evidence_artifacts where source_url ~ 'queensu.ca/academic-calendar/arts-science/schools-departments-programs/[^/]+/[^/]+' order by source_url, captured_at desc`. Name rule first (draft 494 exists; their form "Biology – Major (Science) – Bachelor of Science (Honours)"), by comparison. Nothing is fetched there again before 4 January, 22:27 (site pause).

**Canadore: the full dates list is stored, copy `8fb830cc`.**

**Western University is yours too, after Queen's:** 859 programme, module and undergraduate pages of its department sites are in the store, not tied; 122 courses have no page. Same comparison as Queen's: title against course name, list handed in.

**OPEN, 02 Jan 2027, 22:14, release 736. These lines are your work now, top to bottom.** One line is done when the setting is saved and tested (calls: `../UNIFINDER-HANDOVER.md`), and columns X and Z of your row in the register say so. The tables further down are closed history.

| # | University and step | State |
|---|---|---|
| D1 | **Loyalist College:** 25 of the 26 fresh copies are stored since 22:25 (fetched by COORD-S1; query: `select page_url, g.evidence_id from pipeline.ondemand_crawls o join pipeline.ondemand_crawl_pages g on g.crawl_id=o.id where o.reason like '%fresh copies of Loyalist%'`). Test version 1 on them, then add English and entry | **parked 02 Jan 2027 23:31:08 AEDT** · stored page_text completed; fields test stayed zero-value; entry heading rule 686 held (`HEADING_INSIDE_BLOCK`) |
| D2 | **Athabasca University:** turn the recipe of your row into a saved setting, test it on every stored course page | Parked 23:52:17 AEDT · v1 OFF · entry 690 · guards 693/694 · 01066f80 · Both BA variants lack identity proof. Entry held at INTERNATIONAL_NOT_MARKED inside the clause. |
| D3 | **Thompson Rivers University:** turn the recipe of your row into a saved setting, test it on every stored course page | Parked 23:56:13 AEDT · v1 OFF · entry 713 · guards 708/709 · ecafe034 · No sample identity proof. Repeated Admission Requirements (START_NOT_UNIQUE). Verify cohort year before dates. |
| D4 | **University of Northern British Columbia:** turn the recipe of your row into a saved setting, test it on every stored course page | Parked 00:01:37 AEDT · v1 OFF · entry 721 · guards 722/723 · afb2403b · No identity proof for either Geography degree. September 2027 day and tuition year unconfirmed. |
| D5 | **MacEwan University:** turn the recipe of your row into a saved setting, test it on every stored course page | Parked 00:15:29 AEDT · 3/5 · v1 OFF · entry 736 · guards 734/735 · 9c1c2655 · BA catalogue names do not prove the two course identities. International marker is on the tuition companion only. |
| D6 | **Algonquin College:** turn the recipe of your row into a saved setting, test it on every stored course page | Parked 00:20:53 AEDT · 4/5 · v1 OFF · entry 740 · guards 738/739 · db9dee21 · Accounting 6000X07PAO conflicts with Ottawa 1317X01FWO. |
| D7 | **Canadore College:** turn the recipe of your row into a saved setting, test it on every stored course page | Parked 00:23:06 AEDT · 4/5 · v1 OFF · entry 743 · guards 741/742 · cff36c9d · Stored dates index bf49ec86 ends at Spring 2027. No Fall class date. |
| D8 | **Okanagan College:** the setting is saved: test it on every stored course page | open |
| D9 | **Camosun College:** the setting is saved: test it on every stored course page | open |
| D10 | **Sheridan College:** the setting is saved: test it on every stored course page | open |
| D11 | **George Brown College:** the setting is saved: test it on every stored course page | open |
| D12 | **Cambrian College:** the setting is saved: test it on every stored course page | open |

Order and rules: `S4-LANES.md`. Filled by COORD-S1, 02 Jan 2027, 12:49 AEDT.

| # | Step | State |
|---|---|---|
| B1 | **College of the North Atlantic** · 105 courses, 104 with a page · fees, starts, English, entry text · English draft 1 is made and tested, take the other three | done 02 Jan 2027 13:36:45 AEDT · starts v2 and entry 547–550 for review (44 cases) · fees v2 held for ambiguous year · English v1 unchanged |
| B2 | **Camosun College** · 91 courses, 91 with a page · fees, starts, English, entry text · English draft 1 is made and tested, take the other three | done 02 Jan 2027 14:02:17 AEDT · fees v2 ready, 2027 not published yet · starts v2 4 terms held for identity and date proof · entry 558–562 for review (33 cases) · English v1 unchanged, 3 No exclusions |
| B3 | **Okanagan College** · 80 courses, 80 with a page · fees, starts, English, entry text · English draft 2 is made and tested, take the other three. No 2027-28 fee is printed in its two fee sheets | done 02 Jan 2027 14:23:58 AEDT · fees v3 ready, 2027 not published yet · starts v3 66 read, 2 dated held · entry 563–567 hold trailing divider · English v2 domestic only |
| B4 | **Sheridan College** · 105 courses, 77 with a page · fees, starts, English, entry text | done 02 Jan 2027 14:26:47 AEDT · fees v1 ready, 2027 not published yet · starts v1 141 month/campus results, no dates · entry 569–572 for review (49 cases) · English blocked, no stored policy or overall |
| B5 | **George Brown College** · 78 courses, 76 with a page · fees, starts, English, entry text · the starts are read already: `2027-01-02/CANADA-GEORGE-BROWN.md`, 27 from the international column; no 2027 fee | done 02 Jan 2027 15:23:16 AEDT · v1 fees 0, starts 42 terms on 34 pages, no day · English 2 courses · entry 602–605 six cases for review · three live fees flagged |
| B6 | **Cambrian College** · 69 courses, 69 with a page · fees, starts, English, entry text | done 02 Jan 2027 15:35:45 AEDT · v1 zero fees, 75 month-only starts and 3 EAPP dates, English 42 · entry 606–609 for review (31 cases) · 14 international exclusions · 49 live fees need checks |
| B00 | **La Cité, from nothing to live, before anything else.** The first college in Canada read that prints a 2027-2028 price for international students (tuition is two lines for each of two terms; its pages are in French). Step 0 in full (`S4-LANES.md`), then all four fields, tested drafts, every course by name | S2-Acceptance can read it course by course; the first Canadian courses on sale | stopped: 02 Jan 2027 17:20 AEDT · step 0 map/evidence inventory recorded; fresh role-page capture not run under stored-evidence/no-paid-capture limits · next step 2 remains blocked until permitted |
| B0 | **Step 0, UniScout: North Atlantic, Camosun, Okanagan, Sheridan, George Brown, Cambrian.** Map, pages by role, capture what is missing (calendar 2027, international fees, English, entry), then read again only what is new | each institution: map date, pages found by role, pages captured, and what that opens | stopped: 02 Jan 2027 19:25 AEDT · current maps and stored role/page inventory recorded; no fresh capture under stored-evidence/no-paid-capture limits · next step 2 held |
| A3 | **Camosun College, steps 3 to 5. The only open line.** UniScout map of today (3,023 addresses), English policy, dates, fees and entry pages are stored; 34 entry texts are with S2-Acceptance. Take English and starts (calendar page of 2027), the fee page prints 2026/27 only. One list | handed in whole to S2-Acceptance | stopped: 02 Jan 2027 20:24 AEDT · stored-only English/starts draft and scoped-case check complete; no new permitted test result or fresh evidence · no next open line |
| A2 | **La Cité: skipped, pages in French (Platform Admin, 2 January 2027, 19:30).** After 19:00. Capture is allowed; COORD-S1 fetches the course pages, calendar and entry pages first. Then ties, settings, test, one list. File: `../universities/5675f806-la-cite.md` | handed in whole to S2-Acceptance | stopped: French |
| B7 | **La Cité collégiale** · 61 courses, 57 with a page · fees, starts, English, entry text | later |
| B8 | **Loyalist College** · 57 courses, 56 with a page · fees, starts, English, entry text | later |
| B9 | **Algonquin College** · 59 courses, 55 with a page · fees, starts, English, entry text | later |
| B10 | **Canadore College** · 52 courses, 51 with a page · fees, starts, English, entry text | later |
| B11 | **Athabasca University** · 50 courses, 50 with a page · fees, starts, English, entry text | later |
| B12 | **Thompson Rivers University** · 76 courses, 48 with a page · fees, starts, English, entry text | later |
| B13 | **University of Northern British Columbia** · 76 courses, 47 with a page · fees, starts, English, entry text | later |
| B14 | **MacEwan University** · 44 courses, 43 with a page · fees, starts, English, entry text | later |
| B15 | **University of the Fraser Valley** · 44 courses, 39 with a page · fees, starts, English, entry text | later |
| B16 | **Vancouver Island University** · 44 courses, 32 with a page · fees, starts, English, entry text | later |
| B17 | **University of Manitoba** · 88 courses, 8 with a page · fees, starts, English, entry text | later |
| B18 | **Western University** · 122 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
| B19 | **Queen's University** · 117 courses, 0 with a page · fees, starts, English, entry text | stopped: no page, S2-UniAdmit first |
