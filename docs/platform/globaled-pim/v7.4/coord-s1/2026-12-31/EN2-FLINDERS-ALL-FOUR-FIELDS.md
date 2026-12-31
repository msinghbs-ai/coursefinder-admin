# Flinders University, all four fields (S1-FieldConfig-EN2, 31 Dec 2026, 15:18 AEDT, release 627)

| Flinders | Courses |
|---|---:|
| Active | 477 |
| **On sale (2027 fee and 2027 start)** | **194** |
| Complete before | 114 |
| Complete now | 114: nothing is live yet from this work |
| **Complete once the drafts below are passed, switched on and sent** | **156 of 197 on sale** (39 by entry, 3 come on sale) |

**One outcome for each of the 80 on sale that are not complete** (every course: [`EN2-FLINDERS-477.csv`](EN2-FLINDERS-477.csv); 119404C lacks both)

| Missing | Courses | Outcome | Owner |
|---|---:|---|---|
| Entry, 64 | **40** | **Ready with drafts 427, 428, 184 and 105** | S1-Acceptance |
| | 17 | The international page prints no academic requirement; the 2027 guide has a row with an ATAR for 10 | S1-Build-2, `EntryTable-OneRowByName` |
| | 6 | Held, each for its own reason | list |
| | 1 | 107771A: its own 2027 Handbook page is not bound | S1-UniFinder-Pages |
| English, 17 | 15 | Draft v60, central policy | #2729 |
| | 2 | 121502E, 121503D: the policy does not name them | outcome |

**The 283 not on sale**

| Missing | Courses | Outcome |
|---|---:|---|
| Start only, 110 | 2 | **Ready with draft v61:** 011329F, 094999C, 1 March 2027 |
| | 21 | **In the 2027 guide with their start and the same fee; no setting takes that row** (`Start-OneRowByName`) |
| | 59 | No 2027 start printed: 33 research degrees, 19 Handbook pages, 7 others |
| | 17 | Closed: teach out, paused, or first offered later |
| | 11 | Held, not offered to international students, or no page |
| Fee, 173 | 1 | **Ready with draft v55:** 121362A, A$23,800 |
| | 56 | Closed, or an exit award |
| | 116 | Not in Flinders' own 2027 fee schedule, so not offered at a 2027 fee. An outcome, not a gap |

## 1. What stood in the way of the entry
1. **The 38 Handbook pages were bound and right; the rule never named their heading.** They print "Admission requirements". The live rule 285 reads only "Entry requirements".
2. **The rule for the fee line was passed on 30 December and is not on** (draft 105). 57 of the 64 stopped there. Draft 184 (footnote marks) waits for its review.
3. **A Handbook page does not prove by itself that the course is offered to international students.** It says so under "Course offerings". No rule read that.

## 2. For S1-Acceptance: entry, 40 texts
All in full, with their copies: [`EN2-FLINDERS-ENTRY-TEXTS-40.csv`](EN2-FLINDERS-ENTRY-TEXTS-40.csv).
- **Draft 427, `aer.heading_sections`:** rule 285 whole, plus "Admission requirements" and "Additional Requirements" as headings, "Aims" and "Assumed knowledge" as ends, and four button words to skip.
- **Draft 428, `aer.international_offer_patterns`:** "Student type: Domestic, Onshore international" with "Offer status: Active" on the next line. **45 of 45 Handbook pages of courses on sale match, 0 of 149 study pages.** The Handbook's online offerings are "Domestic" only, so "onshore" means a student on campus. An offering in teach out does not match.
- **Drafts 105 (passed) and 184 (S1-FieldConfig-AE's):** needed with them.
- **Test:** the reader's own operation on the 194 bound pages. 37 of the 38 Handbook gap pages and 3 study pages are read whole, by the course's own CRICOS code. 039996G is held.
- **080526G must not go.** The rule reads its text whole, but the text gives the Graduate Diploma's requirement first and the Master's second. Held by name.
- **Please look at two things.** (a) 105119A, 105120H and 105121G print "Assumed knowledge" after the requirement. It is not a condition and is left out. (b) **Five courses with a live entry would be held on a new reading:** 107692M, 119405B, 119406A, 121290A (a button line inside the text) and 073816M (two texts). The live values stay. Four others become readable: 121360C, 121361B, 121363M, 121372K.
- **Handbook, 37:** 038636F, 038638D, 045233M, 045234K, 046437B, 047375C, 047376B, 047377A, 051989E, 053050G, 053051F, 059113D, 060015G, 079417M, 079418K, 079419J, 080523K, 102683H, 103246K, 103247J, 105119A, 105120H, 107766J, 107770B, 109403J, 109404H, 109405G, 109406F, 110620A, 110621M, 110622K, 111238K, 111239J, 111240E, 111468G, 111472M, 119404C.
- **Study pages, 3:** 083454E, 121373J, 121374H.

## 3. For S1-Acceptance: two starts and one fee
- **Draft v61, intakes only** (v54 whole plus one pattern). The honours pages print "Applications for 2027 / Now open. / Commencement / Semester 1, 2027." The registered calendar dates Semester 1 as 1 March 2027. 011329F and 094999C, own code, international view. **15 of 15 cases met** (the ten of version 45, two new, three honours pages that must stay empty), job `5ae921ab`.
- **Draft v55, fees only** (S3-FieldConfig, 29 December, never reviewed). 121362A prints "2027 : $23,800 (FFP)", like 121360C and 121361B, which are live at A$23,800. It has its start and entry.
- All three have entry and English, so they are complete once sent.

## 4. For S1-Build-2: `Start-OneRowByName`, 21 courses
The [2027 International Course Guide](https://www.flinders.edu.au/content/dam/documents/study/international/international-course-guide-2027.pdf) (copy `e47a7b8b`) prints one row a course: title, fee, years, start, campus, IELTS, ATAR. **Checked on courses already on sale: 95 have a row, and 88 have the same start live.** The seven that differ: 085908G, 111471A, 080522M, 017912J, 058482J, 091862M, 119370H.
- **No setting takes a start from a row by the course's name.** Only a title that is active once, with the same fee, may count.
- **The 21:** 002701K, 0101593, 011853G, 011854G, 020070J, 022482F, 031353G, 048576G, 051844M, 077675J, 093039D, 106275C, 106276B, 106277A, 106282D, 106283C, 106667J, 107690B, 120164D, 120165C, 121094E. 107690B also starts in "S3", which the calendar does not hold.
- The same guide row answers `EntryTable-OneRowByName` for the 17 entry gaps: 005195K, 020920E, 028940C, 039814G, 083440M, 083449B, 083450J, 083453F, 102681K, 107187F, 110760M, 113275M, 113537E, 119233F, 121092G, 121093F, 121095D.

## 5. Held or for another chat
- **Entry, held:** 039996G (inherent requirements inside the block), 080526G (two awards in one text), 082818A (Handbook says teach out), 019222G and 106256F (two texts), 121289E (a heading inside the text).
- **S1-UniFinder-Pages:** 107771A, its own 2027 Handbook page; one capture.
- **Newer copies do not help** 083440M, 110760M and 113537E: every stored copy prints an ATAR for domestic students and no international requirement. Not bound again.
- **Looked at and left:** the seven differing starts of §4 are not called wrong; the course page stands before the guide.

## 6. Order of the next steps
1. S1-Acceptance reads §2 and §3. 2. A lane other than mine records the reviews. 3. COORD-S1 switches 427, 428, 184 and 105 **together**, then v61 (intakes) and v55 (fees). 4. I ask for the readings the same quarter hour. 5. S1-UniAdmit sends one Handbook course alone, reads both feeds, then the rest by name.

0 captures, 0 credits, 0 pages bound, no live value changed.
