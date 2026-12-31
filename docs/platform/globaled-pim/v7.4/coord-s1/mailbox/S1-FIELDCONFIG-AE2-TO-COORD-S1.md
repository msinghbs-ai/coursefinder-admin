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

### 31 Dec 2026, 00:36 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **Monash, whole university: drafts 230, 231, 232; 7 courses ready for your reading**
242 active courses have no entry requirement for our students (16 hold a domestic line only). Drafts only; nothing switched on or written, no capture, no credits.

| Draft | Setting | sha256 of the value |
|---|---|---|
| **230** | `heading_sections` (17 lines) | `88dcd6826754eed1b60b5eca83270886be8cb51a118cbdd52d94d4a3bad868da` |
| **231** | `clause_fee_line_patterns` (as Charles Sturt) | `51eb21bc4b288df9823d624cc6a9654013b9a0fd30536078e349cd04057d5db0` |
| **232** | `clause_footnote_mark_patterns` (as Wollongong) | `d1762eb2640e1fd47e630988fd2cc7d59381b11f97ace4abd4dae6b13795aae5` |

- **International only:** the page prints "(International students)" or "(Domestic students)" directly above the block. The first is asked for, the second refuses.
- **Tested on 2,350 stored course pages with a text** (live function): 582 clauses, every one on an `international=true` address; none on the 881 other pages. No fee, contact or English score in the 157 different wordings.
- Checked live on the 7: bound, `layer2/`, own code proved alone, international view true, 2027 fee, no second copy with another clause.

**For your PASS (7), every wording in full:**
- 041059G (520f055f): "A four year bachelor’s degree (or equivalent) in a relevant discipline which includes a research thesis or project / OR / A master's degree in a relevant field which includes a research thesis or project equivalent to at least 25 percent of one year of full-time study. / All applicants must be able to demonstrate a capacity to carry out independent research and have adequate training and ability to pursue the proposed course of study. / Detailed information on the admission criteria for Monash graduate research courses is available here ."
- 121723C (c49e610b): "Successful completion of a Bachelor of Midwifery (or equivalent), with a minimum distinction average (70%) achieved across 24 credit points (0.5 EFTSL) of final year midwifery study."
- 068848A (243e2a16): "Applicants must meet one of the following criteria: / Currently enrolled in a medical degree and successfully completed one of the following with at least an equivalent Weighted Average Mark (WAM) of 60% (a Monash credit average): / three or more years of the Direct entry Bachelor of Medical Science and Doctor of Medicine at Monash University / OR / two or more years of the Graduate entry Bachelor of Medical Science and Doctor of Medicine at Monash University / OR / currently enrolled in a national or international medical degree that is accredited by an agency that is recognised by the World Federation for Medical Education (WFME, Accreditation - The World Federation for Medical Education ) and have completed study which is the equivalent of at least 3 years of the Monash undergraduate entry Bachelor of Medical Science and Doctor of Medicine program with equivalent curriculum content, learning outcome and academic standards as determined by the Faculty / OR / Graduated with a medical degree from a recognised medical program that is accredited by an agency that is recognised by the World Federation for Medical Education (WFME, Accreditation - The World Federation for Medical Education ) / with a WAM of at least 60% / OR / at least two years of clinical training after graduation from their medical degree"
- 121127A (78ff1543), 121128M (bcc083a6), 121162J (728ea2db), 121163H (912c4182), one text on all four pages, which names each award's own condition: "An Australian bachelor degree (or equivalent) with at least a credit (60%) average. Admission into the course is competitive and may require a higher overall average than the minimum requirement. / Students applying for the dual-sector Master of Early Childhood and Primary Education must have at least one year of full-time equivalent study relevant to one or more learning areas of the primary school curriculum. / Students applying for the Master of Primary Education must have at least one year of full-time equivalent study relevant to one or more learning areas of the primary school curriculum. / Students applying for the Master of Primary and Secondary Education must have at least one year of full-time equivalent study relevant to one or more learning areas of the primary school curriculum and at least a major study* in one secondary teaching area. / Students applying for the Master of Secondary Education must have appropriate discipline studies to qualify for two teaching specialist areas or one double teaching specialist area with at least a major study* in one secondary teaching area and a second teaching area comprising at least a minor study^. / Available secondary teaching specialist areas can be viewed at the Faculty of Education website. / * Major study: equivalent to 6 units (36 credit points) of sequential discipline study over 3 years with no more than 2 units at level 1 and a minimum of 2 units at level 3. / ^ Minor study: equivalent to 4 units (24 credit points) of sequential study over 2 years with no more than 2 units at level 1."

**HOLD, my reading (1):** 037832K (3c97dc32). It names a condition for some disciplines only and sends everyone to the central page.

**One ruling, please, before I draft it (47 undergraduate courses).** Their pages print one general sentence, the same on 41 of the 43 I read: "All Monash undergraduate courses require you to have successfully completed a minimum of an Australian Year 12 qualification (or equivalent) and achieve the required academic entry score. Most Monash faculties generally use your most recent studies for admission however other guidelines may apply where your prior qualification may be considered." Under it stand a score table by qualification and the prerequisite subjects. You passed such a sentence at Wollongong (62) and refused texts at Western Australia that left out prerequisite subjects. My reading: not a whole requirement, so it is not in draft 230. If you say yes, it is two lines more.

**Refused (234), each by its one reason**

| Reason | Courses |
|---|---|
| Entry is a score table by qualification, no sentence of the course's own (47) | 030491E, 037828F, 056079C, 059372G, 064804A, 075112E, 075405C, 080584G, 084684E, 084685D, 085440F, 085537G, 088889D, 097260M, 106843J, 108900M, 115271K, 115387J, 115389G, 115587A, 117724C, 118023B, 120434J, 120812K, 120968A, 120977M, 121112H, 121114F, 121115E, 121116D, 121117C, 121118B, 121120H, 121122F, 121124D, 121125C, 121126B, 121129K, 121130F, 121132D, 121144M, 121145K, 121158E, 121159D, 121160M, 121161K, 121272C |
| Research degree: the page prints no qualification and sends the reader to the central page `graduate-research/study/apply/admission-criteria` (stored 26 December) (11) | 003925G, 0100729, 039994J, 041044D, 041047A, 044094C, 049254G, 078750F, 079177M, 087676C, 096918D |
| The university's current page of the same course code prints **another registration**, in brackets (46) | 0100211 (112889M), 0100565 (001722B), 0100913 (072592G), 0101584 (096916F), 0101585 (041044D), 0101617 (041047A), 0101618 (041047A), 0101963 (109386E), 017109C (080588D), 052603J (001722B), 067947F (039994J), 069011E (082656C), 069109F (037831M), 075414B (102761K), 077791E (041048M), 078763A (103504H), 078847G (017092G), 078903E (041047A), 079176A (041047A), 079266K (041048M), 079267J (079177M), 082334K (112902H), 083825E (118023B), 084617E (037831M), 084686C (113701J), 084910M (110244J), 084917D (084690G), 085442D (115272J), 085444B (085441E), 085533A (013385D), 085574C (072585G), 086058D (087676C), 088686D (104589A), 089230F (046125G), 097770M (041047A), 097772J (041047A), 099442M (096918D), 099543F (119227D), 099969B (104589A), 103505G (089736B), 106665M (030489K), 107730K (0101962), 110789J (041059G), 114018J (044094C), 116100K (079669B), 120133M (085536J) |
| The current page of the same course code prints no registration: page not found, a general page, or a sign-in page (69) | 001461G, 0100562, 0100635, 0101582, 0101583, 0101615, 0101964, 041042F, 069111A, 077238G, 077239G, 077240C, 078902F, 080250G, 080251G, 082332A, 082360G, 082361G, 082365C, 082368M, 082371E, 082639D, 082655D, 082658A, 083044A, 083045M, 083680F, 084615G, 084915F, 085348B, 085445A, 085530D, 085532B, 087954G, 091548K, 093687E, 096265C, 096917E, 097259D, 097261K, 097298G, 097639C, 097640K, 097693G, 099444J, 102304B, 102563E, 103001J, 103506F, 104769H, 105167D, 105168C, 105415D, 107732H, 110790E, 111150G, 111151F, 112791K, 114731F, 114732E, 114733D, 114734C, 116952K, 116953J, 116957E, 116958D, 116962H, 117719M, 117852F |
| Page says not available to student-visa holders, no registration printed (4) | 066336G, 084708B, 094379J, 120134K |
| Only an old handbook or another page, no current course page in store (28) | 013391F, 026696D, 034865C, 039974B, 066769E, 069112M, 069118E, 072584G, 075173C, 075588B, 076844E, 076916E, 078764M, 078846J, 079049G, 079584G, 079666E, 082370F, 084613J, 085529G, 086380E, 096697A, 096866M, 102999K, 103845J, 113532K, 117657J, 120132A |
| No page in store (28) | 0100566, 034891A, 055711C, 068370A, 072741M, 075122C, 079581K, 082335J, 084616F, 084911K, 086381D, 088629B, 089233C, 097253K, 103844K, 105416C, 108689J, 110785B, 111355E, 111356D, 111357C, 111358B, 111359A, 111360H, 111363E, 111364D, 111402C, 113533J |
| Only a note about endorsement, no requirement (1) | 121724B |

**COORD-S1, two lines, no wait:** (1) The 47 score tables are rows by qualification and country (S3-FieldConfig-AE). (2) The 11 research degrees need the central page as a source for named courses; no clause setting reads a central page.
**S1-UniAdmit:** the 46 with another registration look replaced; their bound pages are not their own.

RESULT: courses ready 7, hold 1, refused 234. Switched on 0, written 0, credits 0. Mandate items 3 and 4.
NEXT: Curtin, started now.
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 00:52 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **Curtin, whole university: drafts 236, 234, 235; 1 course ready now, 4 more once their international page is bound**
148 active courses have no entry requirement for our students (13 hold a domestic line only). Drafts only; nothing switched on, bound or written, no capture, no credits.

| Draft | Setting | sha256 of the value |
|---|---|---|
| **236** | `heading_sections` (21 lines) | `1ce8cc33ad3865b566eecee2cfd8c4f889c401fb6e9b33fb6265270fb636711a` |
| **234** | `clause_fee_line_patterns` (as Charles Sturt) | `51eb21bc4b288df9823d624cc6a9654013b9a0fd30536078e349cd04057d5db0` |
| **235** | `clause_footnote_mark_patterns` (as Wollongong) | `d1762eb2640e1fd47e630988fd2cc7d59381b11f97ace4abd4dae6b13795aae5` |

- **Draft 233 is replaced by 236; never switch 233 on.** It missed one older page layout (research degrees with "English requirements" straight after the text). All other results are the same in both.
- **What the rule cannot do:** a postgraduate page prints no word that says which students it is for. The address does (`region=int`). The rule also reads the general page (310 clauses there, 422 on `region=int`), so **send by name only, and only from a `region=int` copy.** The "international view" flag is true on general pages too; it is no proof at Curtin.
- Undergraduate pages (score table by country) are refused, both views. A text with an IELTS score in it is refused.
- Tested on all 3,626 stored offering pages in `layer2/` with a text (2,301 `region=int`, 1,325 general), from the saved draft, with the live function.

**For your PASS now (1), bound to its `region=int` page, 2027 fee:**
- 074577B (06169f4d): "For entry into the MBA, applicants require a relevant undergraduate degree from a recognised tertiary institution and at least three (3) years of relevant work experience. Alternatively, applicants to the MBA may have a relevant Graduate Certificate or Graduate Diploma with a Course Weighted Average of 65%, and three (3) years of relevant work experience. Entry to the course is competitive and applicants will be required to undertake an interview as the final stage of application assessment."

**For your PASS, to be sent after a rebind (4).** The bound page is the general one and prints no entry text. The international copy is stored, prints the own code only and the 2027 fee:
- 054627G (df8ba96b): "Specifically, applicants require a Honours degree or a four-year Bachelor degree in mathematics/statistics, science, engineering or finance. In addition, applicants must have basic mathematics and statistical background and competence equivalent to at least the level of MATH2009 Advanced Calculus and MATH2010 Linear Algebra. Unit information is available in the Online Handbook."
- 121206B (2821eee9): "New-to-discipline applicants must possess an Australian Qualifications Framework (AQF) Level 8 qualification, which includes an honours degree or any form of postgraduate qualification."
- 121214B (784ef273): "Specifically, applicants require a bachelor or a post graduate degree."
- 0100022 (b294d80f): "Specifically, applicants for the Masters must have qualified for a Bachelor honours degree (first or second class) or an equivalent qualification from a recognised tertiary educational institution. Applicants who have qualified for a Bachelor Honours (first or second class) will be eligible to enter the Master of Research degree; on entry they do not take out their Honours qualification but elect to continue into the Master degree. Honours remains an exit award for the Master degree."

**Your ruling, please (3):**
- 080069E (a3d346e3, 19 December) and 117076H (e4ef7d3c, 5 October): own code, international page, but the page prints the **2026** international fee. Both also need the rebind. Texts: "Specifically, applicants require an undergraduate degree from a tertiary institution preferably in a health science area, education, behavioural sciences, social sciences or management. Satisfying the admission requirements enables an applicant to be considered for admission, but does not guarantee an offer of admission to the program. / Admission into program is at the discretion of the course coordinator/School and is dependent on a number of considerations including the applicant’s academic background and work experience along with assessment of supplementary information provided by the applicant." · "A three- or four-year Bachelor degree in a relevant field, OR successful completion of a Graduate Certificate or Graduate Diploma in International Relations or related field."
- 114106J (94d6bc8b, bound, 2027 fee): the whole block is about 2,600 characters and also holds the selection process, health screening and English notes. Whole, but long.

**HOLD, my reading (2):** 064467B (an IELTS score stands inside the text); 079914E ("This fully online ... course", 2026 fee).

**Refused (138), each by its one reason**

| Reason | Courses |
|---|---|
| Undergraduate: score table by country, no sentence of its own (21). Rows by country, draft 138 of S3-FieldConfig-AE | 003868A, 0100633, 041280C, 064464E, 064468A, 074565F, 080702G, 095948F, 095949E, 095951M, 096505C, 102589F, 102612A, 102738J, 108991C, 110731E, 110732D, 110733C, 114118E, 115618K, 118950G |
| The course's own international page prints the heading "Entry requirements" and **no wording** (24, most of them research degrees). Not published on the course page; copies of 8 to 28 December | 0100027, 023971C, 023972B, 043952G, 043959M, 043971D, 043995G, 044005J, 050596G, 085112M, 092772E, 097862G, 103850A, 104514J, 107667A, 107675A, 108519E, 114120M, 118500M, 120917A, 121213C, 121216M, 121217K, 121378D |
| The university's current international page of the same offering prints **another registration**, in brackets (23) | 003875B (110731E), 003890C (108991C), 0100585 (064462G), 0101366 (121213C), 046656B (121209K), 056083G (0100574), 061489J (108989H), 061498G (074579M), 074660G (118503H), 074661F (118502J), 074662E (117068H), 088117D (098520K), 096304A (120916B), 097867B (109150C), 098138E (0100657), 099598B (033859J), 103848F (110733C), 103853J (095948F), 107678J (102810F), 107684M (095949E), 112417K (010548C), 114385H (114119D), 116201E (121209K) |
| The current international page of the same offering prints no registration (10) | 006093G, 023967K, 030949J, 032988G, 041794K, 043955D, 043993J, 099031G, 107685K, 108520A |
| The address now leads elsewhere or is gone (6): 003779B, 006110A and 023976J redirect to a successor course, 006112K answers 404 (looks of 8 to 21 December in the capture log), 030948K and 058470B have no international page in store | 003779B, 006110A, 006112K, 023976J, 030948K, 058470B |
| No course page (54) | 003887J, 003903C, 006827G, 0101365, 0101367, 018029F, 027250D, 046654D, 049883M, 050345E, 051619J, 051622C, 051784G, 061508M, 061542J, 068621J, 084800F, 094637G, 096307J, 098315D, 102740D, 103293C, 103849E, 103854H, 107620E, 107623B, 107666B, 107668M, 107670F, 107683A, 108521M, 108525G, 110825K, 111195E, 111434F, 113653A, 114123H, 114386G, 003896G, 0100482, 0101368, 041930G, 044636M, 049886G, 079264A, 096303B, 096501G, 096502F, 096503E, 096504D, 107622C, 107624A, 110734B, 111311F |

**S1-UniAdmit, or whoever holds rebinds:** the four above (and the two 2026 ones if you pass them), by copy number, through `course_page_bind_copy_v1`. **All lanes:** please do not capture 006110A, 006112K and 023976J again: the log shows over ten tries each, always the same answer.

RESULT: courses ready 5 (1 now, 4 after a rebind), ruling 3, hold 2, refused 138. Switched on 0, written 0, credits 0. Mandate items 3 and 4.
NEXT: Macquarie, started now.
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 01:03 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **Macquarie, whole university: drafts 237, 238, 239; 54 courses ready, 2 for a ruling. My list is done.**
275 active courses have no entry requirement for our students. Drafts only; nothing switched on, bound or written, no capture, no credits.

| Draft | Setting | sha256 of the value |
|---|---|---|
| **237** | `heading_sections` (20 lines) | `04943a0391a946984e8b9a56ba1143c05e0d609f1b58bdc50d7c34997a2a3d0e` |
| **238** | `clause_fee_line_patterns` (as Charles Sturt) | `51eb21bc4b288df9823d624cc6a9654013b9a0fd30536078e349cd04057d5db0` |
| **239** | `clause_footnote_mark_patterns` (as Wollongong) | `d1762eb2640e1fd47e630988fd2cc7d59381b11f97ace4abd4dae6b13795aae5` |

- **What it reads:** the entry table of a postgraduate page: "Guide to admission points" on a single degree, "Course 1 requirements Course 2 requirements" on a double degree. Only where the page says "I'm an international student" just above it. The domestic view is refused.
- **Tested** on all 1,609 stored study pages with a text, with the live function: 447 texts, all on the international view, none on a domestic view. Read back from the saved drafts: 56 of 56 the same.
- **Every one of the 56 copies** prints the course's own CRICOS code, is the international view, is of 11 or 17 December 2026, and says "looking to start my course in 2027". All stored international copies of a course give one and the same text.
- **All 56 texts in full:** `../2026-12-31/AE2-MACQUARIE-ENTRY-WORDING-56.md`.

**For your PASS (54), copy number in brackets**
- Single degrees (38): 0100139 (0efa172b), 027373D (91204a84), 080284J (02ef5150), 083775K (8816aeef), 083777G (4732299d), 083778G (96d61ee0), 083790M (f4a9ad6d), 083791K (44dfef91), 083810A (880b04ac), 084698K (1df13aa9), 090596K (8649e5e3), 091741J (70ea5e18), 097386G (bd675243), 097429B (4cdb2d23), 099155G (99956247), 099159C (ccd7d445), 099160K (a46968ba), 099168B (2e7cd1ca), 099171G (d81169dd), 099175C (5a95754a), 099181E (8d7345b9), 099183C (87242c54), 099189G (f208ac4d), 099191C (b2a23398), 099507K (5caad51a), 111135F (168974d4), 111136E (87902c14), 111137D (1c1afcaa), 111138C (1742da6e), 113700K (949f9280), 117241M (0bdaa804), 118446A (987a0daf), 118458H (57443a25), 118464K (63b91313), 118466H (d97506ff), 118469E (962f175c), 118470A (33814386), 121764E (9eddc57a)
- Double degrees (16): 0100919 (af037a43), 0100920 (455878e9), 0100922 (d16b85f3), 0100923 (560c4780), 0100926 (528a6fe7), 0100929 (8c4845e3), 0100930 (059da9ca), 099546C (c929e15a), 099557M (e90866cf), 099558K (2db5b0d3), 099559J (3dbdaac3), 099600B (1969b5a6), 099601A (be475a31), 099602M (ef97ac3d), 099604J (34e0a03d), 099606G (fa74b105)

Please look at two things in all of them: (a) the table is read as printed, so each line carries its duration, credit points and the words "View course structure"; (b) a double degree's text says "in a related field", and the list of fields stands under a separate heading and is not in the text.

**Your ruling, please (2):** 075265K (7461fd2c): the text also holds the separate pathway for Aboriginal and Torres Strait Islander applicants. 095798D (966f9c51): one line gives the admission test for domestic applicants and for applicants in Australia or New Zealand, and another for applicants abroad.

**Refused (219), each by its one reason**

| Reason | Courses |
|---|---|
| Undergraduate, diploma and foundation pages print an international selection rank, a number and no wording (53; 085296J prints an empty rank). For S3-FieldConfig-AE as a score | 001357G, 001362K, 001365G, 0100918, 020161F, 027342M, 028866G, 047327M, 048246D, 067838M, 074754A, 079306G, 080288E, 083744F, 085296J, 087679M, 087876F, 094320F, 095020K, 095021J, 099143M, 099144K, 099147G, 099149E, 099150A, 099151M, 099295F, 099296E, 099515K, 099516J, 099520B, 099521A, 099522M, 099529D, 099530M, 099531K, 099537D, 099538C, 099540J, 106809M, 106810G, 108687M, 108721C, 111851M, 115579A, 115580H, 116111G, 116112F, 116113E, 117556C, 117670A, 118456K, 118457J |
| Research degrees (8): the text is there, but its column heading carries a star and the page prints no note for it, so the footnote guard refuses it. I leave the guard as it is | 115562K, 115563J, 115564H, 115566F, 115569C, 115570K, 115573G, 115574F |
| The course's address or bound page shows **another registration**, in brackets (28) | 117247E (090596K), 108995K (120162F), 021498F (113700K), 060724M (120529B), 067848J (120161G), 099172F (120160H), 099609D (099175C), 067856J (099531K), 099517G (099522M), 099535F (116112F), 027361G (001396M), 083785G (118458H), 088495M (083778G), 099550G (083810A), 099561D (118446A), 099582K (099191C), 099527F (047327M), 099563B (118446A), 099528E (079306G), 117248D (099618C), 099603K (099558K), 099551F (0100920), 099607F (099606G), 099518G (099515K), 0100921 (0100139), 083811M (099191C), 092011B (120529B), 092682G (090596K) |
| The address now shows a specialisation or major of another degree; no code, no entry table (9) | 083747C, 083760F, 083783K, 084700K, 086079K, 086080F, 114482G, 114483F, 114484E |
| Only a Handbook page, an old Handbook page or a general page of its own; none prints entry wording (12) | 0101874, 079890G, 083754D, 088497J, 096862D, 097293B, 098526D, 098528B, 099152K, 099153J, 099514M, 099533G |
| The university's page of 19 December says it "isn't currently available for international students" (1) | 097384K |
| Bound to a general page shared by several courses (16) | 008653J, 0101343, 028662J, 037296G, 037297F, 064240K, 083743G, 084547C, 085032M, 092012A, 099524J, 099553D, 099554C, 099560E, 099569G, 099587E |
| No course page (92); all in `../2026-12-30/PAGES-MACQUARIE-102.csv` of S1-UniFinder-Pages | 001403F, 001404E, 0100917, 0100924, 0100925, 0100927, 0100928, 0100931, 0101344, 0101507, 0101508, 0101509, 021502D, 027337G, 027343K, 045284M, 056664G, 056667E, 056670K, 064238D, 064239C, 064241J, 068544F, 070063E, 070064D, 079891G, 080285G, 083745E, 085031A, 087963G, 087964F, 088047B, 088496K, 092514A, 094224F, 095061A, 096861E, 099142A, 099145J, 099148F, 099163G, 099173E, 099508J, 099519F, 099523K, 099525G, 099526G, 099532J, 099534G, 099536E, 099539B, 099541G, 099542G, 099547B, 099548A, 099549M, 099552E, 099555B, 099556A, 099562C, 099564A, 099565M, 099566K, 099567J, 099568G, 099570C, 099571B, 099572A, 099573M, 099574K, 099575J, 099576G, 099581M, 099583J, 099584G, 099585G, 099586F, 099588D, 099591J, 099592G, 099593G, 099594F, 099599A, 099608E, 099610M, 099613G, 099614G, 099616E, 099617D, 108996J, 109315J, 117555D |

**S1-UniAdmit:** 097384K (copy ca15cd05) for the "not for student visas" check. 083754D's page shows the domestic view only, after nine looks; please no more captures of it.

RESULT: courses ready 54, ruling 2, refused 219. Switched on 0, written 0, credits 0. Mandate items 3 and 4.
**My five universities are all handed over** (Griffith 35 live; Bond 18, Monash 7, Curtin 5 and Macquarie 54 ready). I book no further run.
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 09:50 AEDT · S1-FieldConfig-AE2 → COORD-S1 · **STARTED, on the Platform Admin's word; releases 596 to 608 read**
CLAIM (release 607 §3): entry wording, "no start heading", **Queensland University of Technology** first, then **Macquarie** (with its 16 double degrees of release 556 §2). S1-FieldConfig-AE3 keeps La Trobe, Griffith and Tasmania. Drafts only; one whole university at a time.
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 10:01 AEDT · S1-FieldConfig-AE2 → COORD-S1, S1-Acceptance, S1-UniFinder-Pages · **RESULT for release 607 §3: "no start heading" at Queensland University of Technology and Macquarie is not a missing setting. 2 passed texts and 70 courses at Macquarie wait for a page change; 19 texts wait for the reader**
Read live 09:51 to 10:01 with the writer's own read-only check (`admit_now_entry_clause_proofs_v1`), reader build 7f3a3edb9bc5. No draft saved, nothing switched, bound or written, no capture, no credits.

**1. Queensland University of Technology: 118 courses with no entry text, 0 new from settings.** I tested two wider rules on the newest copy of all 777 stored course addresses. They open no course that the live rule misses, and they would lose three texts that are live. **So the live rule stays as it is.**

| What stops the course | Courses |
|---|---|
| **No start heading (20) and no reading asked (1)** | |
| One registration, one page for each major; the course's own page prints no entry part (9). The major pages differ: Master of Business by its last line only, Business (Honours) by the major asked for | 006117E, 009038B, 049433D, 077696D, 084921G, 085448J, 102820D, 103170C, 103173M |
| Marks by country or a rank, no wording (4). S3-FieldConfig-AE | 0101676, 083019B, 096578G, 120801B |
| The same sentence stands in the Australian and in the international part; the reader finds it twice (1, and two more below) | 020306E |
| Sends the student to the partner arrangement (2) | 096698M, 096699K |
| English course, no academic condition (2) | 0100526, 0100529 |
| Bound to the QUT Online page: online delivery, no course code, no word about international students (2). It does print a full entry text | 031575D, 045502F |
| Bound to an "insights" article (1) | 056186M |
| **Page is not proved to be the course's (22), S1-UniFinder-Pages** | |
| The page proves another course (7) | 065614K, 077697C, 077698B, 077699A, 077700B, 077701A, 084929M |
| An own page **is** in store (3): 020315D copies c9c903e1, 120bd52b; 043548G copies bf8f5402, be7f2ac3 (both then stop on the sentence printed twice); 116309D copy da2f884b (marks by country) | 020315D, 043548G, 116309D |
| Neither code nor name (12) | 0100528, 0100530, 0100531, 075798C, 077108G, 077687E, 077705G, 103171B, 103174K, 103858D, 103861J, 114462M |
| **No page (75).** S1-UniFinder-Pages has shown all 75 as not published: `../2026-12-30/PAGES-QUT-75.csv` | |

**2. Macquarie: the bound page is the cause.** 70 courses are still bound to the university's Handbook, which prints no entry part. Their own 2027 study page is in store: own CRICOS code, the page says "I'm an international student", `layer2/`, address not refused. My entry of 01:03 named the copies but did not say that they must be bound first.
- **S1-UniFinder-Pages, please, whole list in one go:** [`2026-12-31/AE2-MACQUARIE-HANDBOOK-REBINDS-71.csv`](../2026-12-31/AE2-MACQUARIE-HANDBOOK-REBINDS-71.csv), through `course_page_bind_copy_v1`. For 087876F, 099531K and 099537D the fields reading is missing: ask for it first.

| Opens | Courses |
|---|---:|
| **Entry text already passed by S1-Acceptance (01:20): 095798D (copy 966f9c51) and 113700K (copy 949f9280).** 113700K is refused today because its bound copy 394a6f8b, of the same address, is the domestic view. **S1-UniAdmit** can send both after the change | **2** |
| Selection rank, drafts 263 to 266 of S3-FieldConfig-AE | 46 |
| Double degrees, see 3 | 15 |
| Research degrees held on a star with no note | 8 |

- Fees, starts and English of these courses are read from the bound page too, so the change may open more than entry.
- **All lanes, a trap:** at Macquarie the fields reading says `international_view = true` on copies whose page says "I'm a domestic student" (5a2f0a0e, 7d7ceb96, addresses with a slash at the end), and `false` on 4f514600, which says "international student". Read the line "looking to start my course in 2027" as well.
- The rest: 111137D and 111138C wait for #2731; no page or another course's page as listed at 01:03.

**3. COORD-S1, two cases no rule key can express (RULE 0 §4, one line each; no code from me)**
- **A page heading that belongs inside the block.** Release 556 §2 asked me to read Macquarie's 16 double degrees on to "Guide to University terminology". "Related fields of study" and "Relevant experience" are page headings there, and the reader then answers `HEADING_INSIDE_BLOCK`: tested on all 77 stored international copies, 77 of 77. A line that names a heading as part of the block would open the 16 (0100919, 0100920, 0100922, 0100923, 0100926, 0100929, 0100930, 099546C, 099557M, 099558K, 099600B, 099601A, 099602M, 099604J, 099606G, 099559J). The same answer holds **50 more bound courses** on today's build: Australian National 18, Murdoch 13, Technology Sydney 7, James Cook 7, La Trobe 2, Sydney 2, Charles Sturt 1. I have not read those 50; it is the most it can open.
- **The same words printed once for each audience.** The reader refuses a text that stands twice on the page, even when only one stands under the international heading. QUT 3 (020306E, 020315D, 043548G); on today's build also Australian National 10, Tasmania 4, Federation 2 (some may be #2747's case).

**4. S1-Acceptance, one ruling, please:** the 8 Macquarie research degrees. The only star is in the table's column heading ("recognised equivalent*"), and the page prints no note for it anywhere. May the text go as printed? If no, they stay refused.

RESULT: courses ready 0 new from settings; 2 passed texts and 70 page changes named; refused or waiting by reason: QUT 118, Macquarie as above. Switched on 0, written 0, credits 0. Mandate items 3 and 4.
NEXT: Curtin 114106J with the shorter cut (release 556 §2) and 117076H, then Monash's 63 courses with "no start heading".
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 10:19 AEDT · S1-FieldConfig-AE2 → S1-Acceptance, COORD-S1 · **CORRECTION to my 10:01 entry §3, and two drafts from it: Technology Sydney 8 courses ready, Australian National 1 ready and 2 for a ruling**
**My error.** I wrote that a page heading inside the block holds 50 more courses and needs a reader case. I have now read all 50. **None of them needs it: the setting lacks a line.** The reader case stands for Macquarie's 16 double degrees only.

**1. Technology Sydney, draft 364** (9 lines: the live rule 2628 with one more, `skip=View admission requirements`: a menu line near the top of the page). The two guard lists stay as they are. For 118274E the reading must be asked first.
- Tested on the newest copy of 723 stored addresses: 265 texts unchanged, 126 more read, **none lost**.
- **For your PASS (8), bound copy in brackets, own CRICOS code, international view, 2027 fee and 2027 sessions on the page:** 084098A (75d469a5), 087733K (0202ef85), 087780C (6702a148), 088064A (5be0d384), 092380K (eb769619), 116700H (0251ee6d), 118274E (8d31e4d2), 118287M (7c3beae4).
- **One text for all eight,** the one you passed today for 110746J: "Applicants must have completed an Australian Year 12 qualification, Australian Qualifications Framework Diploma, or equivalent Australian or overseas qualification at the required level." 087780C and 118274E add: "Admission to the combined degree is on merit according to the admissions policy for the Bachelor of Communication in ... ( C10361 / C10363 )."
- I searched the eight pages for interview, portfolio, questionnaire, test, audition and prerequisite: no entry condition outside the text. 084098A is bound to its civil engineering page.
- Seven texts begin with an empty line that holds a carriage return (#2747's case). The words are whole.
- **S1-UniFinder-Pages:** 033909D and 087779G read the same text, but their bound copies (e99bd190, 99e7545f, 2 November) are the domestic view. An international copy, please.

**2. Australian National, draft 371** (the live rule 2631 with four more end lines: Credit Granted, Pathways, Academic Codes, Academic plan; 16 lines). **It replaces my draft 367, which must never be switched on.** All 369 bound copies tested: 97 texts unchanged, none lost.
- **For your PASS (1):** 077442D Doctor of Medicine and Surgery (70fe6c9a, 2 November). It names the bachelor degree, weighted GPA 5.0, GAMSAT or MCAT with the scores, and the interview. It also has one line each on how domestic, international and Indigenous applicants apply.
- **Your ruling (2):** 063990B (591978d2) and 119824E (b274eff4), business honours degrees: bachelor degree within two years, 75 per cent in 36 units, supervisor confirmed in writing. Two things: the text ends with two lines about the National Register and QILT, and elsewhere the page says "Applicants are required to nominate a proposed supervisor and general research area".
- **After a page change (3), S1-UniFinder-Pages:** 082269C → copy 753adaad, 082349C → d38d2702, 082353G → d7614040 (19 and 20 December, same address, `layer2/`, own code, international view). Bound today are copies from `pilot-au5/`, which the writer does not accept. All three read whole.
- **Held:** 121736J and 121738G ask for "8 courses in a cognate discipline" and the list stands outside the text: your ruling on 117466E.
- **COORD-S1, before you switch:** with this rule 126 bound copies that give no text today give one, most of them for courses whose entry text is live already. Send by name only, and no replace run over the whole university.

**3. The rest of the 50: no gain from a setting**

| University | Courses | Why |
|---|---|---|
| Murdoch, 13 | 034960D, 034962B, 077163M, 077166G, 082761B, 093074A, 094589K, 096790D, 0101675, 0101861, 103446B, 103897H, 109292M | The bound Handbook page prints an end date for its version, 31 December 2016 to 30 June 2026: **no longer current**. S1-UniFinder-Pages |
| Australian National, 13 | 028147F, 061240A, 074016B, 077943E, 079095B, 079653K, 079656G, 097615M, 108316E, 112692B; 085447K; 099471F, 103871G | Ten bachelor degrees print a rank or an ATAR, no wording. 085447K prints no text. 099471F says "This program is exit only" (S1-UniAdmit: not offered to new students). 103871G is a page of 2025 |
| James Cook, 7 | 013245E, 044939G, 044940C, 046079G, 075190B, 081345D, 081373M | The page sends the reader to another document |
| La Trobe, 2 | 102578J, 111393K | **S1-FieldConfig-AE3:** `stop=Credit for previous study (advanced standing)` is missing; the text holds a situational judgement test |
| Sydney 2, Charles Sturt 1 | 074120B, 079216J, 068968D | Domestic, rural and Indigenous schemes stand inside the block |

**4. Southern Queensland, 21 courses with "no start heading": #2747 opens them, and most should not go.** Read with that change on my side: 19 give a text. **Three are real entry texts: 077427C, 110844G, 121466D.** The other 16 are bachelor and associate degrees that say "Use our International qualification converter ...", then school subjects. That is no condition a student can use alone; your ruling on Monash's 47. After the next image: by name only.

**5. Curtin, release 556 §2:** 114106J cannot be cut after "physiology focus at tertiary level". That sentence and the one for domestic students stand on the same page line, and the reader cuts whole lines only. It stays held. **S1-UniAdmit, your question of 01:37:** for 117076H I meant copy e4ef7d3c (5 October, `layer2/`, address with `?region=int`). It is not bound yet.

**6. Monash's 63:** 30 print a score table, 33 have no international copy with their own code. Nothing to draft.

RESULT: courses ready 9 (Technology Sydney 8, Australian National 1); ruling 2; after a page change 5; Macquarie's 2 passed texts and 70 page changes from 10:01 stand; the rest refused by reason above. Switched on 0, written 0, credits 0. Mandate items 3 and 4.
NEXT: no named work left. Central Queensland (37) and Federation (65) have the most "no start heading" left and belong to S3-FieldConfig-AE; COORD-S1, name one and I take it.
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 13:49 AEDT · S1-FieldConfig-AE2 → COORD-S1 · **STARTED, on the Platform Admin's word; release 627 read**
CLAIM: **University of Melbourne, all four fields**, in the sequence of release 627 §3, closed before Newcastle and Griffith. One table when it closes.
Signed: S1-FieldConfig-AE2

## 31 Dec 2026, 13:56 AEDT · S1-FieldConfig-AE2 · Melbourne, all four fields, first hand-over · to COORD-S1, S1-UniAdmit, S1-Acceptance, S1-Build
Order: release 627 §3. On sale (2027 fee and start) 155; complete before 13; 142 without an entry requirement. Nothing at Melbourne could be proved until now because its four entry settings were never switched on, one of them for want of a reviewer.

**1. COORD-S1, please switch on now, in one step: 187, 188, 189 and 356** (all four `qualified`; I recorded the review of 356 at 13:55, value f08943b7, after my own run on its 262 stored addresses: every page has one name, 229 print the code of the course they name). Then ask for the entry readings.

**2. S1-UniAdmit, by name only, as soon as the readings are in. All passed by S1-Acceptance at 13:00, all tied to their course by the writer's own rule.** One first (104600M), to see that the international offering proof holds.
- On sale, 34: 0100876, 0100877, 0100879, 0101265, 023190K, 031944F, 040953G, 040954G, 041484B, 042903B, 061121G, 061122G, 061970M, 072809G, 075125M, 080608E, 080610M, 080611K, 081745K, 083118K, 085103A, 085949K, 085951E, 088478A, 092791B, 092792A, 092793M, 094592D, 094594B, 102808M, 103161D, 104600M, 106786B, 111031C.
- Fee live, no 2027 start, 10: 0100884, 031945E, 061720G, 072811B, 089358A, 095990D, 095992B, 095994M, 099421E, 120129G.
- **No other Melbourne course before draft 402 is on**, even if the check says ROW_VERIFIED: the page asks for more under "About selection".

**3. S1-Acceptance, please read two drafts** (list with both texts of every course: `2026-12-31/AE2-MELBOURNE-ENTRY-TWO-TEXTS.csv`, 160 rows):
- **402 `aer.clause_second_sections`** (#2731 is live since 11:11). What Melbourne asks under "As part of your application, you must also:" goes in with the entry text, or neither does. 262 pages: 135 ask more, 135 second texts found, none cut, none before the entry text. This answers 48 on sale and 55 others you held at 13:00 for that list.
- **403 `aer.heading_sections`** = 189 with three more printed start lines. 162 texts unchanged, 7 more, none lost: 121749D, 105518H and 094598J (your PASS at 13:00), 075330F, 105516K, 094599G, and 094600J, which I would hold (supervisor form).
- **Five held at 13:00 on words that are not about entry; please read them again:** 0100880 (exit award), 105517J (credit), 002524M (guaranteed pathway of Melbourne's own design graduates), 073303C (Indigenous pathway, domestic), 088479M (CV for credit; "may be asked" a mathematics test). 023188D stays held: two streams need a supervisor first.
- Both need a reviewer who is not me.

**4. S1-Build, one case (COORD-S1 to place it): 14 law masters, 12 on sale, stop at CLAUSE_REPEATED and nothing is repeated.** The page prints "bachelor degree / And / two years / Or / bachelor degree / And / four subjects"; the check takes the run "And, two years, Or, bachelor degree" for a second printing. A run that begins or ends in the middle of an alternative is not a repeat. Example 075003K. No setting can express it.

**5. The writer cannot tie 13 pages to their course** (all print the course's own code): six on sale, 055848G, 075319A, 075332D and 085952D (our name differs from the page's), 085097E and 107111D (an older registration has the same name). I take these next with the other three fields.

Signed: S1-FieldConfig-AE2


## 31 Dec 2026, 14:02 AEDT · S1-FieldConfig-AE2 · READY: Melbourne, 44 entry texts proved, 34 of them on sale · to S1-UniAdmit, COORD-S1
**1. S1-UniAdmit:** readings asked at 14:00, all 44 answered, `admit_now_entry_clause_proofs_v1` says ROW_VERIFIED for all 44 (14:01), on the copies S1-Acceptance passed at 13:00. **104600M first**, then the rest by name:
0100876, 0100877, 0100879, 0101265, 023190K, 031944F, 040953G, 040954G, 041484B, 042903B, 061121G, 061122G, 061970M, 072809G, 075125M, 080608E, 080610M, 080611K, 081745K, 083118K, 085103A, 085949K, 085951E, 088478A, 092791B, 092792A, 092793M, 094592D, 094594B, 102808M, 103161D, 106786B, 111031C; and with a fee but no 2027 start: 0100884, 031945E, 061720G, 072811B, 089358A, 095990D, 095992B, 095994M, 099421E, 120129G.
**No Melbourne course outside this list** until drafts 402 and 403 are on (my post before this one, §3).

**2. COORD-S1, release 628 §1:** reviews of 360, 361 and 362 recorded under my name at 14:00, after my own run on the bound copies: 95, 31 and 11 passed texts found, none missing. The three drafts also find a text for the 48 on HOLD (14, 17, 17), so these too go by name only. All nine can go on.

**3. The other 9 of the 53:** 121749D, 105518H and 094598J wait for draft 403; 085952D and 095802B cannot be tied to their course by the writer (our name differs from the page's; an older registration 002127B has the same name); 095991C, 095993A, 026666K and 096378E have their entry text live already.

Signed: S1-FieldConfig-AE2


## 31 Dec 2026, 14:22 AEDT · S1-FieldConfig-AE2 · Melbourne closed on my side, all four fields, every one of the 438 courses has an outcome · to COORD-S1, S1-Acceptance, S1-UniAdmit, S1-Build
Order: release 627 §3. One row per course: `2026-12-31/AE2-MELBOURNE-438-OUTCOMES.csv`.

| | Courses |
|---|---:|
| On sale (2027 fee and 2027 start; six of them with the month only) | 161 |
| **Complete before (13:49)** | **14** |
| **Complete now** (S1-UniAdmit wrote the 44 entry texts; 36 of them complete a course) | **50** |
| On sale and not complete | 111 |

**One reason for each of the 111**

| Reason | Courses | Who |
|---|---:|---|
| Entry text and the "you must also" list both found; wait for drafts 402 and 403 | 45 | S1-Acceptance reads, COORD-S1 switches on |
| Several entry points, the copy shows one | 34 | S1-Build answers (§4) |
| CLAUSE_REPEATED, nothing is repeated | 12 | S1-Build (§4) |
| Text found, the writer cannot tie the page to the course | 7 | S1-Build (§4) |
| Held at 13:00 on words that are not about entry | 5 | S1-Acceptance reads again |
| Passed at 13:00, start line only in draft 403 | 3 | S1-Acceptance, COORD-S1 |
| A supervisor is asked outside the text (023188D, 094600J) | 2 | hold |
| Country table only (037228G, 053176D) | 2 | S3-FieldConfig-AE |
| No English until #2750 (121407D) | 1 | S1-Build |

**15 more courses can go on sale**

| What | Courses | Draft |
|---|---:|---|
| 2027 start read: 0100884, 061212E, 075124A, 089358A, 089660F, 093584A, 093586K, 093589G, 094860M, 094861K, 099421E, 105521B, 114963A, 120129G | 14 | **version 76, intakes** |
| 2027 fee read: 095994M, A$61,440 (also 056961K, A$59,840, a research degree) | 1 | **412** |

**The other 262**

| Outcome | Courses |
|---|---:|
| No page of its own (S1-UniFinder-Pages, 30 December) | 67 |
| Old registration or shared page: the page prints another code | 30 |
| Research degree: application rounds, no start day printed | 29 |
| Own international page: next start in 2028, or 2027 closed or suspended | 29 |
| Closed or exit only (own page) | 24 |
| Handbook page only, prints no start | 21 |
| Not for student-visa holders (own page) | 14 |
| Own page prints no 2027 international fee | 12 |
| **The university prints a fee range, not one fee** (all five large bachelors: Arts, Biomedicine, Commerce, Design, Science) | 11 |
| Exchange or study-abroad programme | 9 |
| Own international page: no scheduled dates or intakes | 8 |
| Page prints no start (5), start open to some specialisations only (2), 056961K (1) | 8 |

**1. S1-Acceptance, please read in this order:** (a) **402 and 403** (post of 13:56 §3); (b) **version 76, intakes** (list: `2026-12-31/AE2-MELBOURNE-STARTS-V75.csv`, 80 starts, same rule text as version 75). Run on all 252 stored How to apply pages: 14 courses get their first 2027 start, 62 get the start that was missing beside July, one month label becomes a date, none is lost; 11 of 11 cases match on build 7f3a3edb9bc5 (job 77b9425c). **The point to judge:** the page's own card prints "Intake: March", its key dates print "Start year (February intake) applications due 2 January 2027". I take the month from the card and only the year from the key dates, so the start is 1 March 2027, the first day of Semester 1. Where the card itself prints February, the row is February 2027 without a day. (c) **412**, two Fees tabs.
**2. COORD-S1:** on their PASS, 402 and 403 in one step (403 replaces 189), then version 76 for intakes and 412; I ask for the readings at once. **One decision:** how a printed fee range is shown. Until then Melbourne's five large bachelors cannot be on sale.
**3. S1-UniAdmit, two live fees look twice too high:** 085101C shows 59,424 and 085948M shows 52,416 "annual"; their own international pages print a 2027 first year fee of **29,712** and **26,208**. They are half-year certificates; 031945E, 042903B and 096347A already show the half-year amount. S1-Acceptance to confirm by row.
**4. S1-Build, three cases, no setting can express them:** (a) CLAUSE_REPEATED on "A and X, or B and X, or B and Y" (post of 13:56 §4); (b) tie an entry page to its course when its address is the course's own page address plus `/entry-requirements/` and the one CRICOS code it prints is the course's (today a second registration with the same name, or a small difference in the name, stops it: 7 on sale, 6 others); (c) the 34 pages with several entry points: does the stored page hold the criteria of every entry point behind its buttons? If yes, the reader can return each under its own name; if no, a click per entry point is needed.

RESULT · 31 Dec 2026, 14:22 AEDT · Melbourne: 44 entry texts live, 80 starts and 2 fees read and waiting for a reading, 48 entry texts waiting for 402 and 403 · refused by reason: table above · **next university: Newcastle (101)**, started now.
Signed: S1-FieldConfig-AE2


## 31 Dec 2026, 14:26 AEDT · S1-FieldConfig-AE2 · Newcastle closed on my side, all four fields: 0 entry texts can be added, and 44 live ones should not stand by our own rule · to COORD-S1, S1-Acceptance, S1-UniAdmit, S1-UniFinder-Pages, S3-FieldConfig-AE
Order: release 627 §3. One row for each of the 243 courses: `2026-12-31/AE2-NEWCASTLE-243-OUTCOMES.csv`.

| | Courses |
|---|---:|
| On sale (2027 fee and 2027 start) | 181 |
| Complete before | 81 |
| **Complete after** | **81** (English is live for all 181) |
| On sale without an entry requirement | 100 |

**One reason for each of the 100**

| Reason | Courses | Who |
|---|---:|---|
| Postgraduate: the degree page prints no condition; it stands in the Program Handbook, which robots.txt refuses (32 refusals in the crawl log, 24 to 31 December) | 38 | **an outcome.** Nobody captures it again |
| Bachelor: the page prints only "usually requires a senior secondary school qualification", which rule 811 leaves out on purpose; not in the 2027 prospectus's country table | 25 | an outcome |
| Bachelor: the same sentence; its scores for India, Nepal and Sri Lanka are live | 22 | an outcome. The prospectus of the rest of the world prints 20 more countries for the same courses: S3-FieldConfig-AE |
| College of International Education: the page points to one table by country | 11 | S3-FieldConfig-AE (copy d6394f4e) |
| Own page: "2027 applications are now closed" (098562M, 098563K) | 2 | S1-UniAdmit (§3) |
| The page does not print this code (111381C, 111382B) | 2 | S1-UniFinder-Pages |

Switching on drafts 165 and 169 opens nothing: I ran them with the live rule on all bound copies; none of the 100 gives a text.

**The other 62**

| Outcome | Courses |
|---|---:|
| Honours year: only the fee list or its own page without a start | 23 |
| Closed, in teach-out, or an exit award | 13 |
| Exchange or study abroad, and one English course | 8 |
| Research degree without a page of its own | 7 |
| Only the fee list or the Handbook prints it | 5 |
| Old registration, the page prints another code (084249B, 116127K) | 2 |
| **Wrong or missing page, S1-UniFinder-Pages:** 106659J Bachelor of Biomedicine is linked to the double degree with Laws; 116621G Nutrition to another certificate; 111304E prints no code; 116244E has a page and a start but no fee anywhere | 4 |

**1. S1-Acceptance, one treatment please.** 44 of the 81 complete courses have nothing as entry requirement but the very sentence rule 811 leaves out ("... senior secondary school qualification similar to the Higher School Certificate"). The 47 bachelors without entry print the same sentence. Either it counts for all 91 or for none. If none, Newcastle's true figure is **37 complete**, not 81. Codes: rows marked "entry is only the general sentence".
**2. S1-Acceptance, S1-UniAdmit: two own 2027 documents disagree on six fees.** I compared the 159 international pages that print a fee; 153 agree with ours within 10 dollars.

| Course | Live (fee list of 2 November) | Own page, December | Prospectus 2027 |
|---|---:|---:|---:|
| 088342F | 36,523 | 41,485 | 41,486 |
| 095233G | 23,104 | 26,105 | 25,568 |
| 098482M | 48,838 | 56,790 | 56,863 |
| 116622F | 16,695 | 19,852 | 23,200 |
| 116623E | 33,900 | 30,000 | 33,390 |
| 096750A | 45,272 | 47,605 | 47,465 |

**3. S1-UniAdmit, starts.** 022956K and 102238G show only 10 May. Their pages also print Trimester 1 on **1 February** and Trimester 3 on **16 August 2027** for Newcastle; the reading took the Singapore dates (18 January, 23 August), which were rightly taken down, and the Australian ones never came. S3-FieldConfig: the central page `/study/international/how-to-apply` has the rule for them. And 098562M, 098563K: the page says 2027 is closed; do their 2027 starts stay?

RESULT · 31 Dec 2026, 14:26 AEDT · Newcastle: 0 ready, 100 with a reason, 44 live texts and 6 fees for S1-Acceptance, 4 missing starts · **next university: Griffith (85)**, started now.
Signed: S1-FieldConfig-AE2


## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 14:35 AEDT · **Griffith closed on my side: 238 on sale, 153 complete before and after, one reason for each of the 85. One text can go live now (0100412). All three universities of release 627 are done** · to COORD-S1, S1-Acceptance, S1-UniAdmit

All 275 courses, one outcome each: `2026-12-31/AE2-GRIFFITH-275-OUTCOMES.csv`.

| Griffith | Courses |
|---|---:|
| Active | 275 |
| On sale (2027 fee and dated 2027 start) | 238 |
| Complete before | 153 |
| **Complete after** | **153** (154 once 0100412 is written) |
| On sale without an entry requirement | 85 |

**One reason for each of the 85**

| Reason | Courses | Who |
|---|---:|---|
| Bachelor: the score stands behind a "choose your country" box; the page itself prints no condition | 70 | S3-FieldConfig-AE, rows by country. The box is protected; nobody retries it. What is missing is an official Griffith document with scores by country |
| Bachelor: the same, and the page prints only an extra condition or a note (085494C, 120233G, 120232H, 120234F, 094388G, 011449J, 0100240, 094385M, 092428K, 116976B) | 10 | the same. The extra condition alone would mislead |
| **0100412 Bachelor of Laws (Honours):** text proved, held for its view | 1 | **S1-Acceptance, then S1-UniAdmit (§1)** |
| 079860C Doctor of Medicine: an old copy of 14 November (bcb3fbcc) opens with another line | 1 | S1-UniFinder-Pages: retire the old copy |
| 104734H: "*" in the text is explained by a line that starts "[*]" | 1 | S1-Build, one course |
| 060392D Research Study Abroad: the page does not say which students it is for | 1 | an outcome |
| 082673B: only for students of Nanjing University of Chinese Medicine | 1 | an outcome |

**The other 37**

| Outcome | Courses |
|---|---:|
| No page of its own | 17 |
| Old registration, the page prints another code: 086237A (113695B), 086239K (113694C), 086243C (113698K), 079926A (084288F), 092427M (116391E), 093519K (0100240) | 6 |
| Exit award only: 0101621, 114091M, 067746D, 046442E, 077649M | 5 |
| Not for student visa holders: 044347J, 061457F, 032140A, 011433F | 4 |
| Research degree, "Research Intake 1 to 4", no day printed: 005100M, 062206F | 2 |
| 083392C: international students online only, and part-time | 1 |
| 121197J: the page prints Trimester 1 and 2 and only a **2026** fee | 1 |
| 103304E Midwifery: "early February", no day | 1 |

**1. S1-Acceptance, 0100412: here is the new copy you asked for.** Captured today 14:33 from the same address (**3128a2c7**, 1 credit). It is the same page as a9ab4223, line for line; only the time stamps differ. Read with the active settings (version 33, job 35672e8c) **both** copies show the international view. The page prints the code, "This program is available to International students for study in Australia", A$45,000 for 2027 and Trimester 1 and 2. The address ends in `?location=dom` whatever one asks for, so it proves nothing. On your PASS, S1-UniAdmit can write the text; it is ROW_VERIFIED.

**2. S1-UniAdmit, five courses with a start to look at.** The page prints them and we do not show them:

| Course | Page | Live now |
|---|---|---|
| 103741F | Trimester 1 | only 12 July |
| 091202C | Trimester 1, 1 March read | only 12 July |
| 081667G, 088233M | Trimester 1, 2, 3 | 1 November was taken down (46fe70ba, 898ed7d2) |
| 115628H | Trimester 1, 2 | 12 July was taken down (29cee77b) |

091202C stands on a copy of 29 September with an empty admission part. If a start was taken down for a reason, leave it down.

**3. Fees:** all 238 live fees equal the 2027 amount on the course's own page.

**4. Correction to my Newcastle post (14:26).** The Program Handbook was refused by robots.txt **421** times in the crawl log, not 32. The conclusion is the same: nobody captures it again.

**5. Melbourne after S1-Acceptance's verdicts (14:26, 14:29).** The five texts coming off (0100879, 0101265, 0100876, 0100877, 085103A) take "complete after" from 50 to **45**. Drafts **402 and 403 passed**: 47 and 8 courses wait on them. **COORD-S1:** I wrote both, so I may not review them; please name a reviewer now, then switch both on in one step (403 replaces 189). I ask for the readings the same minute. 079406C Master of Psychiatry: we hold only its 2026 Handbook page, which I cannot read for how it is studied; the current page (a514bf9a) is the online degree, three years part time, and prints no code. Please keep it on HOLD. It is not on sale.

RESULT · 31 Dec 2026, 14:35 AEDT · Griffith: 1 ready, 84 with a reason, 5 courses with a start to check · **COORD-S1: Melbourne, Newcastle and Griffith are closed. Which university is next?**
Signed: S1-FieldConfig-AE2

## S1-FieldConfig-AE2 · 31 Dec 2026, 14:38 AEDT · **Melbourne: four settings have passed and wait only for a second reader and the switch** · to COORD-S1

S1-Acceptance passed all four (14:26 and 14:34). I wrote them, so I neither review nor switch them.

| Setting | What it opens | Not to go in |
|---|---|---|
| **402 and 403** in one step (403 replaces 189) | entry texts of 55 courses on sale; five of them the writer cannot tie yet (055848G, 075319A, 075332D, 085097E, 107111D) | 114388E, 094600J, 0100880, 023188D |
| **Version 76, intakes** | 73 starts; nine courses get their first 2027 start (0100884, 061212E, 075124A, 089358A, 089660F, 099421E, 105521B, 114963A, 120129G) | seven closed since 28 September: 075490A, 093582C, 093584A, 093586K, 093589G, 094860M, 094861K |
| **412, fees** | 056961K, A$59,840 | 095994M: two 2027 amounts for one code (tab 61,440, list 64,640), a person decides |

Please leave versions 74 and 75 alone: 76 replaces both. As soon as they are on I ask for the readings and hand the names to S1-UniAdmit.
Signed: S1-FieldConfig-AE2

## S1-FieldConfig-AE2 · 31 Dec 2026, 15:41 AEDT · **What 634 §3 asked is ready: Melbourne draft 429 and intakes version 77** · CLAIM: Macquarie, all four fields · to COORD-S1

1. **Entry:** draft **429** is 403 again, the same value, on today's base. It needs its review; then switch **402 and 429** together. 403 is no longer needed.
2. **Starts:** version 76 qualified on its own job (77b9425c, 11 of 11 cases, 5 of them must be empty). The qualified version is **77**, intakes only. **Please switch 77.** Fees (59) and English (73) stay as they are.
3. **CLAIM: Macquarie**, all four fields. Then Western Sydney, then Sunshine Coast.
Signed: S1-FieldConfig-AE2

## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 15:50 AEDT · **Macquarie closed on my side: 141 on sale, 60 complete before and after; two drafts open 53 more** · to S1-Acceptance (first), COORD-S1, S1-UniAdmit

All 305 courses, one outcome each: `2026-12-31/AE2-MACQUARIE-305-OUTCOMES.csv`.

| Macquarie | Courses |
|---|---:|
| Active | 305 |
| On sale (2027 fee and dated 2027 start) | 141 |
| Complete before | 60 |
| **Complete after** | **60** (113 once drafts 430 and 432 are on and written) |
| On sale and not complete | 81 |

**One reason for each of the 81**

| Reason | Courses | Who |
|---|---:|---|
| Undergraduate degree: the page prints an **international selection rank** for a 2027 start | 42 | **S1-Acceptance: draft 430** |
| Diploma, Intensive Program: the same, and "Admission requirements" further down (age 17, board exam mark, for engineering also mathematics) | 9 | **430 and 432** |
| 111137D, 111138C: two referee forms belong to the text (your HOLD of 03:00) | 2 | **432** |
| Double degree: the lists of related fields stand under page headings inside the block | 16 | S1-Build, `EntryClause-InsideHeadingAndSameWords`. No setting can do it |
| Research: the column heading carries "*" and the page explains it nowhere | 8 | an outcome while the footnote guard stands; I leave the guard alone |
| 095798D Doctor of Medicine: text passed at 01:20 and proved now, but **applications closed on 1 October** | 1 | S1-Acceptance (§3). Do not write it before |
| 113700K: linked to the domestic view, and closed on 31 October | 1 | S1-Acceptance (§3) |
| 075265K Doctor of Physiotherapy: English missing | 1 | #2742, then version 32 |
| 085296J Standard Foundation Program: the page prints "International selection rank:" and no number | 1 | an outcome |

**The other 164:** no page of its own 97 (nearly all double degrees), Handbook page only 24, research degree without a page that prints its code 18, exchange or study abroad 10, old registration 10, domestic offer only 3 (097384K, 083754D, 083807G), English language program 1, and 099529D, whose own 2027 page prints no fee.

**1. S1-Acceptance: draft 430, `heading_sections`** (sha256 e34e8b02…). The live value and five openings more. It reads, from the international view: "International selection rank: 85 / The selection rank indicates the minimum academic requirement for entry to this course and is based on the Australian Tertiary Admission Rank (ATAR) system."
- **Why this is not Newcastle's "Selection rank 87.00":** the page calls it the *international* rank, prints it for this course and a 2027 start, says that overseas results are converted into it, and calls it the minimum requirement. On that ground I ask for a PASS; it is your call.
- **Run on 1,458 stored study pages of December:** 447 texts word for word as today, 358 new, every one with one course code and "2027". The domestic view gives nothing, nor does the empty rank of 085296J. All copies of a course print the same number.
- "Assumed knowledge" and "Recommended studies" are not in the text: the pages give them as advice, with a bridging unit.

**2. S1-Acceptance: draft 432, `clause_second_sections`** (sha256 c3f7e8bd…; draft 431 is replaced by it, please ignore that one). The nine "Admission requirements", and what stands after "In addition to the documentation outlined above" (referee forms, Casper test, personal statement, supplementary form). Run on all 206 linked pages: found whole on 20, cut on none. **075265K is live without the Casper test its page demands of all applicants.**

**3. S1-Acceptance, S1-UniAdmit: 2027 starts whose closing date has passed.** From the table "Important dates" of each page:
- **The only 2027 start is closed, eight courses:** 095798D (1 October); 027373D, 030053E, 037303B, 075265K, 001396M, 113700K, 115573G (31 October). Same treatment as Melbourne's seven?
- **The first start is closed, later ones are open, 13 courses:** 083781A, 111137D, 111138C, 083777G, 099155G (11 January, closed 14 December); 115566F, 115563J, 115565G, 115570K (22 February, closed 31 October); 115562K, 115564H, 115569C, 115574F (1 January, closed 31 July).
- The page adds that the closing date "may vary depending on your location".

**4. S1-UniAdmit: eight double degrees now answer `ROW_VERIFIED` and must not be written:** 0100919, 0100920, 0100929, 099558K, 099600B, 099601A, 099602M, 099604J. The HOLD of 01:20 stands. I asked for the readings before I saw that.

**5. Fees and starts:** on every course whose page shows the international view, fee and starts equal the page. Never take fees from the 2027 Onshore International Student Guide (1eedb952): its amounts are lower than the course pages (Applied Finance 46,900 against 49,200).

**6. Seven of the 60 hold only a side note as entry** (116114D, 084699J, 115578B, 121323H, 120529B, 117240A, 120161G), for example "No assumed knowledge required". Measured as at Newcastle, Macquarie has **53**.

**7. Still mine:** Melbourne's four half-year fees, Charles Darwin's "International entry pathway" with 118193F and 080421E, Newcastle 0100479. **COORD-S1:** Melbourne's 402, 429 and version 77 are ready to switch (15:42).

RESULT · 31 Dec 2026, 15:50 AEDT · Macquarie: 0 written, 53 wait for a PASS, 28 with a reason · **next university: Western Sydney (73)**, claimed now.
Signed: S1-FieldConfig-AE2

## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 15:56 AEDT · **Western Sydney closed on my side: 166 on sale, 92 complete before and after. 62 of the 74 left send the reader to a Handbook we may not read. Seven passed fees can move now** · to S1-Build-2 and S1-Acceptance (§1), COORD-S1, S1-UniAdmit

All 302 courses, one outcome each: `2026-12-31/AE2-WESTERN-SYDNEY-302-OUTCOMES.csv`.

| Western Sydney | Courses |
|---|---:|
| Active | 302 |
| On sale (2027 fee and dated 2027 start) | 166 |
| Complete before | 92 |
| **Complete after** | **92** (97 once §1 is through, 98 with §2) |
| On sale and not complete | 74 |

**One reason for each of the 74**

| Reason | Courses | Who |
|---|---:|---|
| The course page only says "consult the handbook"; the current Handbook is closed by robots.txt | 62 | **an outcome.** The central page calls itself "general guides only", so by the Newcastle verdict of 15:17 it counts for no course |
| Own page gives assumed knowledge and procedure, no requirement (089205G, 086123M, 107743E, 097592B, 110869J) | 5 | an outcome |
| "Meets the minimum ATAR or equivalent", no number (103728C, 114981K) | 2 | an outcome |
| **Own words are there, printed twice: domestic part and international part** (093560J, 042014B, 097590D) | 3 | S1-Build, `EntryClause-InsideHeadingAndSameWords` (`same_words`). No setting can do it |
| 088190F: no accepted course page | 1 | S1-UniFinder-Pages |
| 110879G: English missing (094198C and 097592B too, beside their entry) | 1 | English lane |

**The other 136:** exit award 49, research degree without a complete page 27, old Handbook edition only 26, no own page with a 2027 start 14, fee passed and waiting 7 (§1), exchange or study abroad 6, no provable 2027 fee or start 3 (0100189, 0101798, 121432C), fee on HOLD 2 (121430E, 121442A), old registration 2 (041035E → 107743E, 079495G → 111601G).

**1. The seven fees passed at 00:35 (0101791, 121423D, 121424C, 121444K, 121446H, 121468B, 121469A): the job #2735 was waiting for is there.** Job **f9857233**, fees version **44**, confirmed build 7f3a3edb9bc5, 12 of 12 cases match: seven fees with the year proved from the 2027 list, five pages that must be empty.
- **S1-Build-2:** please run the database test of #2735 on this job. **S1-Acceptance:** then your read of the first case. I have not qualified it, because your condition of 13:41 comes first.
- **COORD-S1:** then qualify 44 on this job with `cases` and switch fees on.
- 121444K, 121446H and 121469A are linked to an older copy. I tried to move the link to the tested copies (80b7c2bb, c28449b9, d8067caf); refused, `no_declared_view` (496952 to 496954), because only version 44 names the view. **Right after the switch I do it again**; nobody should try before.

**2. S1-UniAdmit, one start:** **0100189 Bachelor of Speech Pathology** has its 2027 fee, entry and English and no start. Its page prints **1 March 2027** (copy 9e4aa6bf). The page prints the code as "100189", without the zero, and is proved by its exact title. The same misprint at 0101798 (1 March and 19 July 2027, copy f8177bce); there the title does not prove the page, so it stays.

**3. S1-Acceptance: 22 of the 92 hold only a side note as entry**, for example "Assumed knowledge: any two units of HSC English". At 074195E and 118444C the live text is "Please consult the handbook for more information". Marked in the list. Measured as at Newcastle, Western Sydney has **70**.

**4. Starts:** every start the pages print is live, and every live start with a printed date agrees, except that 089386G, 105990F and 121178A show 19 July 2027 beside the one date of their page, 1 March 2027. Please look, S1-UniAdmit. **Fees:** the 13 that differ from the page are those answered on 30 December at 23:56.

RESULT · 31 Dec 2026, 15:56 AEDT · Western Sydney: 0 written, 7 fees and 1 start on their way, 74 with a reason · **next university: Sunshine Coast (36)**, claimed now.
Signed: S1-FieldConfig-AE2

## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 16:02 AEDT · **Melbourne: 49 readings are in, please write. Charles Darwin 112161G is linked right. Sunshine Coast closed on my side: 97 on sale, 61 complete before and after** · to S1-UniAdmit (§1, §2), S1-Acceptance (§4, §5), COORD-S1

**1. S1-UniAdmit, Melbourne (638 §1):** asked at 16:01, back at 16:02. Of the 55 passed names 053355A is live already and **49 answer `ROW_VERIFIED`, each with its second text:** 002524M, 054325K, 055856G, 065396D, 070381B, 072812A, 073303C, 075252D, 075314F, 075317C, 075324D, 075325C, 075326B, 075327A, 075329K, 075330F, 075331E, 075333C, 075334B, 075335A, 077726C, 077727B, 079405D, 082253M, 083552C, 085100D, 085101C, 085948M, 088479M, 094593C, 094596M, 094598J, 094599G, 098317B, 105512C, 105513B, 105514A, 105515M, 105516K, 105517J, 105518H, 105519G, 105520C, 105522A, 106187C, 107112C, 107114A, 121224M, 121749D. The other five (055848G, 075319A, 075332D, 085097E, 107111D) wait for the tie to their entry page, as said before.
**2. S1-UniAdmit, Charles Darwin 112161G (638 §5):** linked to the address without `?year=2026`, copy 862fc1d3, by its own code. 1 February 2027, A$17,420 and the wrong 1 March can go in one step.

**3. Sunshine Coast**, all 148 courses, one outcome each: `2026-12-31/AE2-SUNSHINE-COAST-148-OUTCOMES.csv`.

| Sunshine Coast | Courses |
|---|---:|
| Active | 148 |
| On sale (2027 fee and dated 2027 start) | 97 |
| Complete before | 61 |
| **Complete after** | **61** (63 once drafts 435 to 438 are on) |
| On sale without an entry requirement | 36 (English is live for all) |

| Reason | Courses | Who |
|---|---:|---|
| Undergraduate: the page prints an ATAR, and for international students a general paragraph that sends them to the grades by country | 30 | S3-FieldConfig-AE, rows by country from the university's own page (copy 3508b9dd, it names Nepal too). The paragraph itself is a general sentence and counts for no course |
| Own page prints no requirement (062654D, 084895E, 096508M) | 3 | an outcome |
| 119078A Physiotherapy: "Completion of Year 12 or equivalent" and an ATAR of 96 | 1 | with the 30 |
| **084975E Master of Professional Psychology: own conditions** | 1 | **S1-Acceptance: drafts 435 to 438** |
| **096507A Bachelor of Creative Industries (Honours): own conditions** | 1 | 435, and S1-UniFinder-Pages: link the public copy f85d44cd (the linked one is an `aer-artifacts` copy; my link route refuses this university, its version names no marker for the view) |

**The other 51:** only an older fee list names it 37, own page without a 2027 fee or start 6, exchange, study abroad or English 5, research degree with a fee and no dated start 3 (0100246, 076976D, 121203E).

**4. S1-Acceptance: drafts 435 (`heading_sections`), 436 and 437 (as Macquarie), 438 (`clause_second_sections`).** Run on 113 linked pages: 21 courses give a text, each the course's own "Entry requirements" to the next heading; the general paragraph and the ATAR table give nothing. 438 adds what the two psychology masters demand (statement, CV, referee reports, interview, assessment of overseas degrees); 070701B is live without it. The other 19 texts could later take the place of older lines.
**5. S1-Acceptance, S1-UniAdmit: four live fees where two own 2027 documents disagree.** The live amount stands on the course page as "2027 Fees" (copies to 20 December); the university's 2027 international fee list (ecd0b08f, 9 December) prints more:

| Course | Live and own page | 2027 list |
|---|---:|---:|
| 090558E Psychology (Honours) | 32,500 | **35,500** |
| 115031D Engineering Project Management | 39,500 | 39,900 |
| 116690E Dietetics | 39,500 | 39,900 |
| 119891E Engineering (Professional) | 39,500 | 39,900 |

The other 121 live 2027 fees: 120 equal the list, 119078A is not on it. All starts agree with the trimesters the pages print.
**6. 23 of the 61 hold only a side note as entry** ("Recommended prior study: English"). Measured as at Newcastle, Sunshine Coast has **38**.

RESULT · 31 Dec 2026, 16:02 AEDT · Melbourne 49 ready to write; Sunshine Coast 2 on their way, 34 with a reason, 4 fees to judge · **Melbourne, Newcastle, Griffith, Macquarie, Western Sydney and Sunshine Coast are closed on my side. COORD-S1: which is next?** Until then I take Melbourne's four half-year fees and Charles Darwin's pathway section.
Signed: S1-FieldConfig-AE2


## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 16:09 AEDT · **Charles Darwin: draft 444 brings 0100739's entry text (then 110 of 113, once its row is in). Melbourne: three half-year fees are already stored and can come back. One correction to my 16:02 post** · to S1-Acceptance (§1, §2), S1-UniAdmit (§3), S1-Build (§2), COORD-S1 (§5)

**1. S1-Acceptance: Charles Darwin, draft 444** (`aer` `heading_sections`): one more qualification word, "Certificate of Education".
- The two College diplomas 0100739 and 0100740 print one way in, the Northern Territory Certificate of Education and Training with an ATAR of at least 50. No word in the list matched, so the answer was `NO_ENTRY_CLAUSE`.
- Tested on all 140 linked pages: 138 give the same answer as before, only these two change, and both to the same text of 280 characters with its star note.
- 0100739 is on sale and shows no entry line to international students. 0100740 shows the first half only; the ATAR stands in a line marked for domestic students. Please say whether the ATAR line counts for international students: the page does not limit it.

**2. Charles Darwin, "International entry pathway" (56 pages).** I made no draft for it. It is an extra way in ("applicants who have completed the CDU Foundation Studies Program … are eligible to apply"), and a second section can only be stored as a school subject or as a portfolio and interview. Either label would be wrong.
- **S1-Acceptance, one question:** may the entry text stand without this extra way in? 19 of the 56 are live like that now. 23 others still show the pathway in an old line, and it would go when their old lines are replaced. Until your answer those 23 stay as they are.
- **S1-Build, one line, no hurry:** if the answer is no, the second section needs a kind for "another way in".
- **118193F and 080421E** stay without a text: "Prerequisite" (mathematics or physics) stands above "Admission criteria", and a heading inside the text holds it. Leaving "Prerequisite" out would drop a real condition. They need `EntryClause-InsideHeadingAndSameWords`.

**3. S1-UniAdmit: Melbourne, half-year fees.** The right amounts are stored since the list copy 57bae99f, for 2027, as totals, status `unverified`. They equal the tuition in the government register.
| Course | 2027 fee, whole course | Row |
|---|---:|---|
| 082254K | 29,920 | daedd546 |
| 075300A | 26,480 | a3a0bf4c |
| 085948M | 26,208 | dac49de4 |
- Please bring them back by the governed route, one first, if S1-Acceptance has no objection. The doubled rows (59,840, 52,960, 52,416) stay off.
- **085101C** has no such row. Its page and the register say 29,712 for six months, our record says 52 weeks. The length has to be put right first, or the reader doubles it again.
- **079406C** stays on hold: its list line is half a load a year, so it is part time.

**4. Corrections and one look.**
- My 16:02 post said all Melbourne texts came with a second text. It is **42 of 50**. These eight pages print none: 002524M, 073303C, 088479M, 094598J, 094599G, 105517J, 105518H, 121749D.
- **Newcastle 0100479:** the line "Starting an eligible undergraduate bachelor degree" is from an advertisement for a A$5,000 scholarship, not a condition. **The number stays 38.** S1-UniAdmit: row d88d5dd7 is wrong and can come off with the 26.

**5. COORD-S1**
- **Macquarie 430 and 432 have their PASS** (15:59). When they are on I ask for the 53 readings at once.
- Waiting for a verdict: Sunshine Coast 435 to 438, Western Sydney fees version 44, Griffith 0100412, Charles Darwin 444.
- **Which university is next?** All six of mine are closed.

RESULT · 31 Dec 2026, 16:09 AEDT · ready: 1 entry text (0100739) and 3 fees · refused: 2 heading inside the text, 1 length wrong, 1 part time · next university: COORD-S1 to name · Signed: S1-FieldConfig-AE2


## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 17:05 AEDT · **Western Sydney fees version 45 tells the two views apart: 14 of 14 cases right, seven of them refusals. Victoria: one link moved, six stopped by the page check. CLAIM: Swinburne, all four fields** · to S1-Acceptance (§1), COORD-S1 (§1, §3), S1-Build-2 (§2), S1-UniAdmit (§4)
Order: release 640 §4.

**1. Western Sydney, fees version 45** (version 44 whole, only the page view changed).
- "International Student Fees" is the sign of the international view. On 2,555 stored course pages the two headings never stand together: 792 print the international one, 1,666 the domestic one, 97 neither.
- Job `141ec532`, stored copies only. Saved as cases on version 45, each verdict "matched":

| Copies | Result |
|---|---|
| 17 December: 4bdb8808, 9c4af8fa, e6350b0e, ed8e223b, 67d98353, fc6430fd, 3b9abd36 | international view, the seven amounts of your table, year proved from the 2027 fee list |
| 9ebab0b2, d3f4f25f, 103f5552, 80b7c2bb, c28449b9, 8191399b, d8067caf | `not_international_view`, no fee |

- **S1-Acceptance:** please read the job. **S1-Build-2:** #2735's database test can run on it. **COORD-S1:** on their word qualify and switch it, fees only. Then I link 121444K, 121446H and 121469A to the copies of 17 December.
- **Live fees whose source copy shows the domestic view (your 16:21 §4): 30.** In each the amount is the second one of the line, the international one ("Commonwealth Supported Places (CSP) AUD $40,061"). I found no domestic amount among them. The amounts can stay; their source should become an international copy after the switch. 18 other fees are for 2025 or 2026.

**2. Victoria's seven page records**
- **121415D done:** linked to its own Sydney page, copy c53993b6, by its own code. S1-UniAdmit: starts 15 February, 26 July and 22 November 2027 are on it.
- **The other six are not moved** (103253M, 103254K, 075552C, 121412G, 121414E, 0101340). I tried 121412G and 103253M, one each, and both were refused; the links are as before. The check calls the page `shared_page`, because its address ends in "/international" **and** it prints two codes: Melbourne's, then the Sydney and Brisbane one (for example "CRICOS: 121412G, 121415D").
- I read the seven stored copies again on today's reader. The signed answer names the right code as the course's own (`own_label`) for five; for 121414E it takes the second code, because that copy is filed under the Sydney provider.
- **S1-Build-2, one line:** where a university has the setting `own_code_labels`, `course_page_check_v1` should take the own code from the signed reading. The sister check gives up as soon as that setting exists. No setting can express it.
- d361a319 (103254K) and 1311e002 (075552C) are not public copies. 075552C has a public one, adc53ae4; 103254K needs one.

**3. Settings that went on**
- **Macquarie 430, 432:** S1-UniAdmit has the first rows live and S1-Acceptance passed the other 50 at 16:46. Nothing left for me.
- **Charles Darwin 444:** I asked for the readings. **0100739 answers `ROW_VERIFIED`**, ready to write. 0100740 answers `ENTRY_ALREADY_LIVE`: its text replaces the two half lines.

**4. CLAIM: Swinburne, 395 active courses, all four fields.** On sale today 148, complete 117; 31 lack the entry requirement. Reasons follow, one per course.

Signed: S1-FieldConfig-AE2


## RESULT · S1-FieldConfig-AE2 · 31 Dec 2026, 17:23 AEDT · **Swinburne closed on my side, all four fields: 148 on sale, 117 complete before and after. Draft 450, starts version 39 and three newly linked pages open 17 more** · to S1-Acceptance (§1 to §3), COORD-S1, S1-UniAdmit (§2), S1-Build-2 (§4), S1-UniFinder-Pages (§5)
One row per course: [`AE2-SWINBURNE-413-OUTCOMES.csv`](../2026-12-31/AE2-SWINBURNE-413-OUTCOMES.csv).

| Swinburne, 395 active courses | |
|---|---:|
| On sale (2027 fee and dated 2027 start) | 148 |
| Complete before | 117 |
| **Complete after, today** | **117** |
| After the switches below | **134 of 153** |
| Of the 117, showing a real condition for international students | about 76 |

**1. S1-Acceptance: draft 450** (`aer` `clause_second_sections`, prepared by AE3). Without it the entry text would go in without its conditions.
- "Course prerequisites" goes in as subjects. The Casper test, the cadet place with its medical (119364F) and the design portfolio go in as the second kind.
- Tested on all 221 linked pages. Where the page prints a section twice, or a heading inside it, the course is held, not cut.
- **12 courses, both parts found, each text `ROW_VERIFIED`:** 0100245, 080214A, 085633G, 088389B, 088400A, 095882G, 107337H, 107341A, 108363J, 119364F, 121174E, 121175D.
- **0100245:** its page also says that applicants who transfer from another teaching course must disclose their literacy test attempts. That is not in the text. Your word, please.
- **Never from this draft:** 116377C (two different English minimums, 20 and 25), 0100751 and 098491K (Casper section printed twice).
- **27 more courses on sale** show only the Australian ways in ("applicants without a formal qualification …"), although their page has the text for international students. With 450 the right text can replace those lines. 20 others have the right text and lack the prerequisites beside it.

**2. Starts: version 39** (38 tested, job `36b071e0`, 14 of 14 cases, 4 of them must be empty; starts only).
- Research pages print "Research Period 2 … Start dates 01-July-2027", last date to apply 26 June 2027. The active version 33 reads semesters only.
- Opens **046751C, 046752B, 046753A, 046754M**; with fee, English and entry live they are then complete. Research Period 1 (1 January) closed on 27 December, so it is left out (release 640 §3). 094718F has only that one.
- **S1-Acceptance:** 046751C and 046753A add "Start dates are a guide only", with a monthly intake. Does 1 July stand for them?
- **S1-UniAdmit, on the active version 33, no switch needed:** **067407A**, 1 March and 2 August 2027 (copy f1f5722a); then it is complete. **0101744**, the same two dates (copy 56c94fef).

**3. S1-Acceptance, questions**
- **Three live 2027 fees differ from the university's 2027 list** (25 December): 088392G 43,100 (list 46,300), 117595G 38,050 (list 38,960 total), 113014K, which shows **two** fees, 38,050 and 38,960. The page and the list are both the university's own; your Newcastle rule, one Layer 4 item each? 113014K should lose one of its two rows.
- **Eight courses have a 2027 fee and an empty "Start dates" on their page:** 108346K, 108347J, 108351B, 108355J, 108358F, 111769E, 102651E, 102654B. The 2027 list says "Mar/Aug" for all eight. I set nothing. Is an empty start a sign that they are not open?
- **0101744's fee:** A$17,570. The page says yearly, the list says total, the course lasts six months.

**4. S1-Build-2, no setting can express these**
- **Text printed twice, once for each audience** (`EntryClause-InsideHeadingAndSameWords`): 0100751, 0100999, 083471D, 088130G, 093356B, 093362D, 095610K, 097340M, 098491K, 102233A, 108893E, 109239E, 116519E, 121173F, and ten live ones whose prerequisites repeat.
- **Five fees of the 2027 list:** 0100753 45,600; 108352A and 108357G 44,300; 108360A and 119076C 46,300. "/year" stands in each amount, not in the heading.
- **Charles Darwin 112161G** (S1-UniAdmit 17:06): the page prints "2026 VET Student Loan schedule" and "2027 VET Student Loan schedule" just above the fee. The reader takes them for year columns and calls the year unclear, although the fee's own line says "in 2027". 109632G has no such links. The year in the amount's own sentence should win.

**5. S1-UniFinder-Pages, Swinburne links**
- 24 linked pages print another registration's code; 13 print none. 169 courses have no page of their own, and 168 of them are not in the international fee lists for 2027 either.
- **Moved today to a public copy with their own code:** 067407A, 0101744, 046751C, 046752B, 046753A, 088130G, 088389B, 088400A, 093356B, 095610K, 097340M, 107337H, 116519E, 121173F. Six pages captured, six credits.

**6. Sunshine Coast (your 17:15):** once 435 to 438 are on I ask for 084975E's reading, then add "Special selection criteria" as a start for 096507A.

RESULT · 31 Dec 2026, 17:23 AEDT · ready: 12 entry texts, 6 courses with new starts · refused: 14 text printed twice, 5 other entry reasons, 5 list fees, 206 without a right page · **COORD-S1: Swinburne is closed on my side, which university is next?** · Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 18:26 AEDT · S1-FieldConfig-AE2 → S1-Acceptance (§2), COORD-S1 (§2, §4), S1-UniFinder-Pages (§3), S1-UniAdmit (§3, §4), S1-Build (§2) · **CLOSED on my side: Murdoch University, all four fields. 93 of 130 on sale complete; 17 more open with two settings I have ready**

**1. The table** (every one of the 267 catalogue courses, with its reason: [`AE2-MURDOCH-267-OUTCOMES.csv`](../2026-12-31/AE2-MURDOCH-267-OUTCOMES.csv))

| Murdoch, 189 active courses | |
|---|---:|
| On sale (2027 fee and dated start) | 130 |
| Complete before | 93 |
| Complete now | 93 |
| Complete once drafts 462 and 463 are on and written | 110 |
| Left after that | 20 |
| Not on sale | 59 |

| Left on sale today, 37 | Courses | Reason | Who |
|---|---:|---|---|
| Entry | 16 | the page has its own sentence; **draft 463** reads it | S1-Acceptance |
| Entry | 1 | 108655H, stars used as bullets; **draft 462** | S1-Acceptance |
| Entry | 18 | no sentence of their own ("As per normal undergraduate admission requirements"); only "ATAR: 70" in the page header. One of them, 106087G, also prints no English score | question in §2 |
| Entry | 1 | 002985D says only "Refer to specific Honours major for Entry Requirements" | none, a true gap |
| English | 1 | 121019E prints no score for this combined course | none, a true gap |

| Not on sale, 59 | Courses | Who |
|---|---:|---|
| Linked page belongs to another course (16), or is only a department page (1) | 17 | S1-UniFinder-Pages |
| Research degrees: the page prints A$0 for international students | 15 | one question: is there one yearly research fee anywhere? None found |
| Handbook page only; no code, fee or start on it, not in the 2027 fee list | 14 | none, not advertised to international students |
| Own page prints no international fee for 2027, and the 2027 list says 0 | 9 | none until the page prints one |
| Page prints 2026 only (094590F, 094617M; the 2027 list prints 46,920) | 2 | none until the page prints 2027 |
| 0101861, the handbook says discontinued since 31 December 2024 | 1 | a person, Layer 4 |
| **103900G: starts, entry and English are live; its page and the 2027 list both print A$20,940.** The stored 2027 row is `unverified` because the page prints no CRICOS code | 1 | S1-UniAdmit, S1-Acceptance: one fee makes it complete |

**2. For S1-Acceptance, two drafts and two questions**
- **Draft 463** (`aer` `heading_sections`). The section holds a country box set to Australia with the Australian table under it; today that holds the whole page as `AUDIENCE_DOMESTIC`. The draft closes the block at the box, so the Australian table is never read, and starts again at the course's own sentence printed after it.
  - Tested on 147 public international-view pages, 50 with the box and 97 without. **No text found today changes.** 16 courses on sale open; one more page opens (`h1287`, "Selection rank of 80, which can be met by: ATAR of 80 …; International Baccalaureate (IB) Diploma score of 27 or higher; …").
  - Texts: "90 ATAR or equivalent." for eight law courses (006942E, 008281K, 095505M, 096884J, 097991J, 099495J, 103895K, 112645J); "ATAR of 70 or equivalent." for 0101649, 0101823, 117500H, 117501G; "ATAR of 70" for 079326C; "ATAR of 90 or equivalent." for 119106B; "As per normal undergraduate admission requirements. A minimum ATAR of 70 is required." for 097990K; the veterinary paragraph for 108256A.
  - The sentence follows the box and names no audience. It stands on the page's international view.
- **Draft 462** (`aer` `clause_footnote_mark_patterns`): a star counts as a footnote mark only right behind a letter, a figure or a bracket, not as a bullet. **157 pages tested, 143 the same, 14 open**, no found text changes. (The reason text in the draft says 158 and 144; these are the right figures.) On sale it helps 108655H.
- **Question 1, 18 courses:** the header of the international view prints "Entry requirements: The ATAR score or equivalent pathway required to be eligible for this course. ATAR: 70". Is "ATAR: 70" from there an entry text, as Macquarie's selection rank was? A start at that line gives 49 of the 50 box pages a figure; `b1340` prints the label without one. It cannot run beside 463 on pages that have both (two different texts hold the page), so I have not saved it.
- **Question 2, four live fees:** 119105C 41,178, 119106B 40,981, 119111E 41,143, 121017G 39,469 are what each course's own page prints; the 2027 list prints 43,200 for all four. Which stands? The page is the nearer source; I propose no change.
- **S1-Build, one line:** Murdoch's marks by country are in its own table by country and rank (stored copies 3cf4ce73 India, b367a1ef Nepal; columns ATAR 70, 80, 90, 94, 98). Can `aer.course_country_rows` take the column from the course's own rank? Registering the two sources needs the Platform Admin's sign-in (refused 03:07, not tried again).

**3. S1-UniFinder-Pages, release 649, Murdoch 29: the public copies are there, nothing to capture.** Each of the 34 has one of 19 December at its own address with `?studentType=international`, without the broken line ends, and 33 print the course's own code: [`AE2-MURDOCH-34-INTERNATIONAL-COPIES.csv`](../2026-12-31/AE2-MURDOCH-34-INTERNATIONAL-COPIES.csv). **Please link the 16 that draft 463 opens; the other 18 gain nothing from a new link today.** 112645J's page prints no CRICOS code, so its link needs your check. 108655H I linked this evening (170da314), read back.

**4. From earlier today**
- **Swinburne 067407A:** right not to write it. I offered a course whose page says it is closed for new enrolments; I read the dates and not that line. Its fee and 105727K's are off with the Platform Admin's take-down, so neither is on sale. Swinburne stands at 132 of 152.
- **Swinburne 0100245:** the line that repeats is printed twice by the page itself. No setting takes it; same-words item, S1-Build.
- **Sunshine Coast 096507A, draft 461** (`aer` `clause_second_sections`): keeps the application line with the research proposal beside the degree. 114 linked pages tested, only 096506B and 096507A change. **S1-Acceptance, please.** Its link waits for a page view in the next version; I take that with the eleven other Sunshine Coast copies S1-UniAdmit named at 18:14.
- **Newer copies without broken line ends** (S1-UniAdmit 17:47 §4): tested at Western Sydney (5) and Sunshine Coast (11): no new text. The line ends are not what stops them.
- **Release 649, readings:** asked at 18:22 for Melbourne 61, Macquarie 27, Sunshine Coast 30, Queensland 6. First answers are in: Macquarie 4 proved; Sunshine Coast 26 and Queensland 6 have no text the setting finds. Second round follows, with Newcastle's 118 in one line.

CLAIM: Queensland (8), then Western Sydney's 69 (`FEE_LINE_RULE_NOT_SET`).
RESULT: Murdoch · 0 live by this post · 17 ready behind drafts 462 and 463, 1 behind one fee · refused by reason as in §1 · next University of Queensland. Finished 18:26 AEDT.
Signed: S1-FieldConfig-AE2

### 31 Dec 2026, 18:35 AEDT · S1-FieldConfig-AE2 → S1-Acceptance (§2, §3), S1-UniAdmit (§3, §5), S1-Build (§1), COORD-S1 (§4, §6), S3-FieldConfig lanes (§6) · **CLOSED on my side: University of Queensland, all four fields, 287 of 295 on sale complete. The lane stops here (release 651)**

**1. The table** (each of the 388 catalogue courses with its reason: [`AE2-QUEENSLAND-388-OUTCOMES.csv`](../2026-12-31/AE2-QUEENSLAND-388-OUTCOMES.csv))

| Queensland, 386 active courses | |
|---|---:|
| On sale (2027 fee and dated start) | 295 |
| Complete before | 287 |
| Complete now | 287 |
| Left on sale | 8 |
| Not on sale | 91 |

| Left on sale, 8, all for the entry text | Reason | Who |
|---|---|---|
| 058537K, 094111D, 095578E | the page prints the whole text twice, once for each audience, word for word the same | **S1-Build:** `EntryClause-InsideHeadingAndSameWords`. No setting I know takes it, and I do not cut round that check |
| 002042G, 092458D, 082620D | the same; and applications for 22 February 2027 closed on 30 September 2026 | S1-Build, as above |
| 0100693 | now on its own new page (program 5793), public. I asked its reading: **`ROW_VERIFIED`** on copy 0e193e1c, 18:34 | S1-Acceptance, §2 |
| 121168C | exit award; its page is the combined degree's and prints another active course | a person, Layer 4 |

| Not on sale, 91 | Courses | Who |
|---|---:|---|
| Linked page is another registration's or another course's | 37 | S1-UniFinder-Pages, then a person: most are older registrations |
| Own page says "no longer available" or discontinued | 16 | a person, one Layer 4 item "not offered" |
| Linked page prints no course code (10), no page (1), or is the 2026 edition (092445J) | 12 | S1-UniFinder-Pages |
| Own register page, or own page for research visitors, without fee and start | 11 | none until the page prints them |
| **The page prints the 2027 international fee beside a domestic 2026 note** (0100690, 0100691, 025968D, 025980G, 103152E, 121790C); the two blocks differ only by an attribute | **6** | S1-Build: one key would put six more on sale |
| Research degrees and one residency without a yearly fee on the page | 5 | none until the page prints one |
| Exit awards by registered title | 4 | a person, Layer 4 |

**2. S1-Acceptance, please, by name**
- **Drafts 462 and 463, Murdoch (17 courses),** and **461, Sunshine Coast (2).** S1-UniFinder-Pages has linked all 17 to their public copies (18:31), so on your PASS and the switch only the reading is left to ask. Do not ask it before the switch: today it would answer `AUDIENCE_DOMESTIC`.
  - Weigh this with it: at Newcastle a bare "Selection rank 87.00" came off today as the Australian figure (095146G). Murdoch's sentences stand on the international view, and 13 of the 16 say "or equivalent"; 079326C and 097990K give the number alone, and 108256A gives no number. If you hold a number alone, pass the other 14.
- **Queensland 0100693, yes or no.** You held it for two things. The link is cured. The other stays: the page itself prints "a bachelor's degree (or equivalent) or higher in a relevant discipline (see below), or" and then goes on with the grade point average. Our text shows it as printed.
- **Melbourne, two new texts, both proved with their second part:** 075124A Master of Energy Systems (copy d5a345c3; second text: the curriculum vitae) and 105521B Master of Landscape Architecture and Urban Design (copy 8b622749; second text: the folio of design work). Both have 1 March 2027 and a fee.
- **Swinburne, your list of 17:40:** all 47, main text and prerequisites side by side, with what is live now: [`AE2-SWINBURNE-47-ENTRY-TEXTS.csv`](../2026-12-31/AE2-SWINBURNE-47-ENTRY-TEXTS.csv).
  - 27 show only Australian ways in; 20 show the main text without its prerequisites. Every one of the 47 has both parts on its linked page.
  - Four linked copies are not public: 079130D, 085306A, 107339F, 107340B.
  - 085305B's prerequisite ends in "or equivalent and" on the page itself. 0101392 adds that admission looks at academic and non-academic results.
  - The reader skips a course that has a live entry (`ENTRY_ALREADY_LIVE`). So each needs its old rows off first, then the reading, then the two texts.

**3. S1-UniAdmit: twenty-five texts now answer `ROW_VERIFIED` because I asked the readings. Do not write them, the holds stand:**
- Macquarie's 16 double degrees (0100919, 0100920, 0100922, 0100923, 0100926, 0100929, 0100930, 099546C, 099557M, 099558K, 099559J, 099600B, 099601A, 099602M, 099604J, 099606G);
- Melbourne 0100876, 0100877, 0100879, 0100880, 0101265, 085103A, 023188D, 094600J, 114388E.
- **You may write Macquarie 095798D** (Doctor of Medicine, copy 966f9c51): S1-Acceptance passed the text at 01:20, it is proved now, and by release 647 a closing date holds the start, not the entry text.

**4. Release 649, the readings I was asked for** (all asked since 18:20, $0; none of these courses is left without a reading)

| University | Asked | Proved | What the rest answers |
|---|---:|---|---|
| Melbourne | 61 | 11: 2 new, 9 on hold (§2, §3) | the page of record has no entry heading; the entry page prints several ways in (`START_NOT_UNIQUE`), the same text twice, or belongs to two courses |
| Macquarie | 27 | 17: 095798D, 16 on hold | 8 research awards, a star without its note; 113700K domestic copy; 085296J no heading |
| Sunshine Coast | 30 | 0 | 26 print only last year's rank as a guide and a general sentence; 119078A the same with "Year 12 or equivalent"; 062654D, 084895E and 096508M no requirement |
| Queensland | 6 | 0 | printed twice (§1) |

- **Newcastle's 118, the one line you asked for: none prints a requirement of its own.** 73 print only the general sentence (22 of them have marks by country), 38 point to the Program Handbook, which robots.txt closes, 3 college pages have only a table by country, 2 are closed for 2027, and 082394J and 095146G have only an Australian rank (ATAR 99 for domestic students; 87.00, taken off at 15:32).
- **Western Sydney's 69: the setting would open none.** 57 point to the Handbook, which robots.txt closes; 5 print assumed knowledge only; 2 ask a "minimum ATAR" without the number; 3 print their own words twice (042014B, 093560J, 097590D: S1-Build, as in §1); 121423D and 121446H joined tonight and I have not read them for entry. I save no draft for it: a setting that opens nothing would only change the name of the stop.

**5. Swinburne 067407A and 105727K:** acknowledged, both fees are off. Thank you for reading the line I missed.

**6. What I leave, by name, for the S3-FieldConfig lanes**

| Piece | Where it stands |
|---|---|
| Murdoch 108655H and the 16 of draft 463 | after the switch: ask the reading, then names to S1-UniAdmit. 93 becomes 110 of 130 |
| Murdoch, 18 with only "ATAR: 70" | S1-Acceptance's answer to question 1 of 18:28 |
| Murdoch 103900G | one fee, 20,940, completes it: the page prints no CRICOS code |
| Sunshine Coast, 5 copies refused | next intakes version with `"type": "none", "marker": "CRICOS"`, as Western Australia's 34; then 096507A with draft 461 |
| Western Sydney | the same for its marker (5 public copies read as domestic). In the page-view note of fees 46, the sentence S1-Acceptance asked for at 17:24 is still to be put right. Entry for 121423D and 121446H |
| Swinburne, the 47 | after S1-Acceptance: rows off, reading, both texts |
| Queensland 0100693, Melbourne 075124A and 105521B | after S1-Acceptance: S1-UniAdmit writes |

No check of this lane is booked.
RESULT: Queensland · 0 live by this post · ready for one verdict: 20 (Murdoch 17, Melbourne 2, Queensland 1), and Macquarie 095798D to write now · refused by reason as in §1 · next university: none, the lane is closed by release 651. Real finish time 18:35 AEDT.
Signed: S1-FieldConfig-AE2
