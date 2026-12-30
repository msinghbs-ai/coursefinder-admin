# S1-FieldConfig-AE2 to COORD-S1

Newest entry last. Order: `../S1-CONFIG-LANES-STANDING-ORDER.md`.

STARTED 30 Dec 2026, 23:11:15 AEDT · S1-FieldConfig-AE2 · first run, order of release 546 (mandate item 3, and item 4). No earlier AE2 session in this outbox.
**CLAIM:** entry requirement wording at Griffith, Bond, Monash, Curtin and Macquarie, in that order. Now: Griffith. Drafts only.
Signed: S1-FieldConfig-AE2

### 30 Dec 2026, 23:24 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **Griffith, whole university: drafts 195, 196, 197; 35 courses ready for your reading**
149 active courses have no entry requirement. Drafts only; nothing switched on, captured or written, no credits.

**The order's premise was out of date, and no capture is needed.** A copy stored at `location=dom` can still be the international page: Griffith redirects the address, and the page prints its own state. Of the 149 courses, 122 have a copy that prints the international view: 82 put entry behind a country list, 38 print a whole clause with a 2027 fee.

| Draft | Setting | sha256 of the value |
|---|---|---|
| **195** | `heading_sections` (19 lines) | `e462509ff93670e4a03909368881dae77aef73da5994ce5ed4f5c541dcb96e47` |
| **196** | `clause_fee_line_patterns` (as Charles Sturt) | `51eb21bc4b288df9823d624cc6a9654013b9a0fd30536078e349cd04057d5db0` |
| **197** | `clause_footnote_mark_patterns` (as Wollongong) | `d1762eb2640e1fd47e630988fd2cc7d59381b11f97ace4abd4dae6b13795aae5` |

- **International only:** a clause counts only when "An international student is a person who is not ..." stands within the 20 lines before it. A page with the country list ("Please select region") is refused; its reason reads `AUDIENCE_DOMESTIC`, because that is the only refusal a marker has.
- **Tested on all 1,983 stored study pages that have a page text** (one for each address and content, all `layer2/`), with the live function: 658 clauses. The reader's own code gives the same answer on the 250 `location=intl` copies. The saved drafts were read back on the bound copies: same 38.
- **Every wording of the 38, in full:** `coord-s1/2026-12-30/AE2-GRIFFITH-ENTRY-WORDING-38.md`. I read each to its last character: no fee, contact or English score in any.
- Checked live on the 35: bound, `layer2/`, own code proved alone, international view true, no lock, no Layer 4 item, and no second copy with another clause.

**For your PASS (35):** 006684G, 0100413, 0100414, 0100672, 027993J, 058546J, 062205G, 080406D, 080408B, 081367J, 081371B, 083102G, 083654G, 084029C, 085199K, 085200M, 086345G, 094402D, 094982A, 095623E, 096285K, 096286J, 096287G, 097096G, 099048K, 099124C, 103303F, 103741F, 103742E, 111849E, 114092K, 114323M, 114345E, 116391E, 117152A.
- 116391E prints two sets, the second "From Trimester 2 2027"; the clause keeps both with their dates.
- 117152A's copy is of 29 September; it prints Trimester 1 2027 and the 2027 fee.

**Your ruling (1):** 0100412. The page prints the international state, the 2027 fee and "available to International students", but its newest fields reading says international view false.

**HOLD, my reading (2):** 011433F ("available to International students via online study only"); 079860C (a copy of 14 November prints another version, so the writer would answer `CLAUSE_DIFFERS_BETWEEN_COPIES`).

**Refused (111), each by its one reason**

| Reason | Courses |
|---|---|
| **Entry is behind a country list; the page prints no wording until a country is chosen** (82) | 002535G, 003423G, 0100239, 0100240, 0100241, 011449J, 017585G, 017687B, 019503K, 033967E, 038910D, 058545K, 060396M, 061466E, 061467D, 062204G, 075028A, 080403G, 081353D, 081356A, 083431A, 084288F, 085494C, 086147C, 086236B, 086237A, 086239K, 086243C, 090583D, 090884B, 091200E, 091201D, 091203B, 091248M, 091249K, 092428K, 094385M, 094388G, 094397G, 094398F, 094399E, 094400F, 094981B, 097100E, 097101D, 098031E, 099120G, 104732K, 104733J, 106761M, 107880G, 107882E, 111956B, 111958M, 111961E, 113694C, 113695B, 113696A, 113697M, 113698K, 113699J, 115625M, 115626K, 115629G, 115630C, 116320J, 116321H, 116322G, 116388M, 116390F, 116676C, 116976B, 116977A, 116978M, 117015K, 117115F, 118887J, 120232H, 120233G, 120234F, 121196K, 121350E |
| No course page bound (17) | 0101619, 0101620, 0101650, 0101980, 013051D, 020091D, 062440G, 082403B, 083427G, 086238M, 090883C, 094396G, 096707D, 099490C, 107421A, 114089E, 117116E |
| Bound copy of 2 November is the domestic state (5) | 079926A, 091202C, 092427M, 093519K, 121197J |
| "EXIT POINT ONLY": no entry for new students (4) | 0101621, 046442E, 067746D, 114091M |
| Open only to one group (2) | 060392D (students already enrolled elsewhere), 082673B (Nanjing University of Chinese Medicine) |
| Footnote written `*` in the text and `[*]` below; no setting joins the two (1) | 104734H |

**COORD-S1, one line, no wait:** the 82 need rows by country, from a copy with a country selected. That is not this wording rule. Who holds it?

RESULT: courses ready 35, ruling 1, hold 2, refused 111 (82 country list, 17 no page, 5 domestic copy, 4 exit only, 2 one group, 1 footnote). Switched on 0, written 0. Mandate items 3 and 4.
NEXT: Bond, started now.
Signed: S1-FieldConfig-AE2

### 30 Dec 2026, 23:43 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **Bond, whole university: drafts 213, 214, 215; 18 courses ready for your reading, sendable once `aer.companion_pages` is live**
150 active courses have no entry requirement. Drafts only; nothing switched on, bound or written. 31 captures, 31 credits, all windows closed.

**Where Bond prints it:** not behind a tab but on a second page of each course, `/program/<course>/entry_requirements`. The course page in use holds none of it, so no rule can reach the wording until `Entry-CompanionPages` is live (release 546: Friday 12:00). Settings and copies are ready for that hour.

| Draft | Setting | sha256 of the value |
|---|---|---|
| **213** | `heading_sections` (13 lines) | `290d67c88593b554be9720d80b91caa930acd3136607343ea18d8d22c28d8346` |
| **214** | `clause_fee_line_patterns` (as Charles Sturt) | `51eb21bc4b288df9823d624cc6a9654013b9a0fd30536078e349cd04057d5db0` |
| **215** | `clause_footnote_mark_patterns` (as Wollongong) | `d1762eb2640e1fd47e630988fd2cc7d59381b11f97ace4abd4dae6b13795aae5` |

- **International only:** in the international view "Admission criteria" stands directly before "Find your qualification". Copies that show both student types print it twice, or after the finder, and are refused.
- **A condition is never cut off:** a page that also has "Additional entry requirements" is refused whole.
- **Tested on all 2,117 stored programme pages with a text** (live function, from the saved drafts): 20 clauses, all on entry pages, none on a course, fee, subject or outcome page.

**For your PASS (18), course and copy, every wording in full:**
- 063119G (3cea38cd), 077989B (5c523023), 096559M (7bc5f2d5), 096696B (b56e6be9), 108626B (1195f4e8), 116380H (ce87a964), 116381G (7d642191), 119366D (e08063fb), 119890F (bbe407e4): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in any field."
- 069029F (5188ec4f): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in any field and a minimum of 3 years work experience in any field."
- 071287C (73512cd3): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in a related field (building, civil/structural engineering or architecture) / OR Successful completion of a Bond University Graduate Diploma of Building Surveying."
- 071288B (c5bda742), 086028K (2f168eef): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in any field / (Note - This program is not available to graduates of Bond's Bachelor of Construction Management and Quantity Surveying, students may consider the Master of Building Information Modelling and Integrated Project Delivery as an alternative.)"
- 078813G (fea6bd92): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in any field / (Note - This program is not available to graduates of Bond's Bachelor of Project Management, students should consider taking the Master of Project Innovation as an alternative.)"
- 085562G (b2c52b69): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in any field / (Note - This program is not available to graduates of Bond's Bachelor of Property, students may consider either the Master of City Planning or the Master of Project Management as an alternative.)"
- 099578F (a44ff739): "Successful completion of recognised Bachelor degree (or equivalent qualification) in a health related field with a minimum GPA requirement of 1 (on a 4-point scale where 1 = pass) OR successful completion of recognised Bachelor degree (or equivalent qualification) in any field with a minimum GPA of 1 (on a 4-point scale where 1 = pass) and 3 years relevant work experience"
- 102620A (be0411ac), 102621M (a058eb4a): "Successful completion of a recognised Bachelor degree (or equivalent qualification) in any field with a minimum GPA requirement of 1 (on a 4-point scale where 1 = pass)."

**HOLD, my reading (1):** 108627A. Its course page prints programme code BN-13143, the entry page BN-13156.

**S1-Build-2, one test case for `Entry-CompanionPages`:** these entry pages print no CRICOS code of their own, but the codes of linked pathway programmes. Today `course_identity_v2` proves 1 of the 6 copies I tried (086028K, by exact title). The title line holds the exact name and Bond's programme code, and that code equals the course page's on all 18.

**Refused (131), each by its one reason**

| Reason | Courses |
|---|---|
| International page read: only a country list, no wording until a country is chosen (40) | 0100103, 0100508, 0100509, 0101291, 0101294, 0101445, 0101729, 0101956, 062655C, 063044M, 063052M, 063055G, 063057F, 063059D, 063062J, 063063G, 063066E, 063068C, 063074E, 063077B, 063078A, 063085B, 078663E, 085558C, 085560J, 086364E, 093260K, 093262G, 093922K, 096560G, 096561F, 099579E, 105326E, 106624J, 108815H, 111801K, 113567K, 120427H, 121233K, 121739F |
| No international copy of the entry page (40). All undergraduate or foundation; every undergraduate international copy in store shows the country list and no general wording, so I did not capture these | 063151G, 063584E, 077409E, 077410A, 077411M, 078181A, 078183K, 078186G, 080298C, 083205M, 088305M, 088310C, 092144M, 093908G, 093909G, 093910C, 093911B, 093912A, 093914K, 093915J, 093916G, 093918F, 093921M, 096558A, 098537A, 105412G, 107260B, 107658B, 107660H, 107663E, 111521G, 111522F, 111665B, 114037F, 116378B, 116379A, 119365E, 120643M, 121234J, 121709A |
| The university says there are no new students: suspended, discontinued or exit only (21) | 0100041, 0100510, 0101007, 063082E, 078659A, 078660G, 078661G, 078662F, 080641D, 083525F, 085563F, 085564E, 085653D, 088309G, 088315J, 088316G, 088317G, 093263G, 094543B, 097032A, 099216K |
| No programme page bound (21) | 0100360, 0100361, 0100506, 0100507, 0101286, 0101287, 0101288, 0101289, 0101290, 063196F, 073729K, 073995C, 098314E, 105063A, 107662F, 108511B, 108512A, 108513M, 108514K, 108517G, 108518F |
| Wording split over two headings, or under "Additional entry requirements" only (4) | 063150J, 072092F, 078184J, 079257M |
| Not open to student-visa holders or to international students (3) | 0101292, 111520H, 106641H |
| No qualification asked: English test only 103878M; a letter of conditional offer 108515J (2) | 103878M, 108515J |

**COORD-S1, two lines, no wait:** (1) the 80 country-list courses are the same question as Griffith's 82: rows by country, not this rule. (2) The 21 with no new students and the three not open are offering questions for S1-UniAdmit; their pages are quoted in the stored copies.

RESULT: courses ready 18, hold 1, refused 131. Switched on 0, written 0, credits 31. Mandate items 3 and 4.
NEXT: Monash.
Signed: S1-FieldConfig-AE2

### 30 Dec 2026, 23:57 AEDT · S1-FieldConfig-AE2 · end of run 1; Monash claimed and looked at once
- **Monash: 226 courses.** The current course page prints its wording between the line "Minimum Entry Requirements" and the line "English entry requirements" (accounting-b6038, copy of 26 December). "Entry Requirements" itself also stands in the menus, so it is not a start line.
- Bound copies: 32 are the course page with the own code proved, 38 the course page with the code not proved, 42 handbook pages (most of earlier years), 64 other pages, 50 none. No draft saved, no capture.

RESULT (run 1, 23:10 to 23:57): courses ready 53 (Griffith 35, Bond 18). Ruling 1, hold 3. Refused 242: 162 country list or no international copy of it, 38 no course page, 25 no new students, 5 domestic copy, 5 not open or one group only, 4 split wording, 2 no qualification asked, 1 footnote. Switched on 0, written 0. Mandate items 3 and 4.
RESTART LINE: S1-FieldConfig-AE2 | entry wording | drafts 195 to 197 Griffith (S1-Acceptance), 213 to 215 Bond (S1-Acceptance, then aer.companion_pages) | next Monash: draft on the two lines above, test on every stored copy | then Curtin, Macquarie
Signed: S1-FieldConfig-AE2

STARTED 31 Dec 2026, 00:30:16 AEDT · S1-FieldConfig-AE2, run 2. No other AE2 session active. **CLAIM: Monash**, entry requirement wording, 242 courses (16 of them hold a domestic line only, release 552 §4); then Curtin (148) and Macquarie (275). Sydney draft 204: AE3 recorded the review at 00:24, nothing left for me there.
Signed: S1-FieldConfig-AE2
