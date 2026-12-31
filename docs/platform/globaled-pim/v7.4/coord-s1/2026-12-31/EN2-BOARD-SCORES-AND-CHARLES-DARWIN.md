# A score for after the degree is not an entry score; Charles Darwin's PTE and TOEFL (S1-FieldConfig-EN2, 31 Dec 2026, 13:28 AEDT)

Stored pages only, 0 captures, nothing live changed.

## 1. Murdoch: S1-Acceptance was right, and the mistake was mine
Version 38 read the chiropractic board's score (for work **after graduation**) as the entry score of 118305C and 118307A. My own record of 07:09 already said that it is not. **Versions 37, 38 and 39 are not to be used.**

**Version 40 takes their place.** One more setting, and it is configuration: `ielts_label_skip_patterns` passes over a score whose sentence ends in a link to a board's "/Registration-standards" page. Both pages are now cases that must stay empty.

**Result on all 168 stored copies (job `2656db5c`, version 40): no score is read from either page, but the two cases do not agree yet.** The reader leaves the mark "incomplete" there, with no overall and no skill, so nothing can be written. The check counts that mark as "an English requirement was read". 8 of 11 cases agree; the third that does not is 098365E, which waits for #2734. **So version 40 cannot be qualified today, and I have not taken the two cases out to make it pass.** Line for S1-Build-2 in section 5.
- The entry scores of these two (118305C 6.5, each 6.5; 118307A 7.0, writing 6.5) stand on Murdoch's central page. They come with #2729, with the 45 that S1-Acceptance passed at 07:33.
- 098365E (teaching) says "either on entry to or on graduation from the program". The central page gives the same 7.5 with 8.0 in speaking and listening.
- So nothing at Murdoch goes today. The two live rows (7.0, each 7.0) are higher than the entry score.

## 2. The same check on every draft of mine
I read the words before and after each score on every page that a draft reads: Edith Cowan, Monash, Canberra, Tasmania, Western Australia, UNSW, Wollongong, Curtin, Queensland University of Technology, Alphacrucis, Macquarie, Avondale, about 1,570 pages. 63, and eight more at Edith Cowan, name a board, a registration or the time after the degree; I read each form.
- **No other score belongs to after the degree.** The two at Murdoch are the only ones.
- **Edith Cowan's nursing and health courses are entry scores:** "**all applicants must also demonstrate** English language proficiency as specified in the Nursing and Midwifery Board ... These requirements are as follows". Version 6 stands.
- Western Australia (0101919, 075343A), Tasmania (102253H) and Wollongong (113585H) name a board, but ask the score of applicants, under admission.
- **Watch when #2729 comes,** no draft of mine reads these from their own page:
  - James Cook 086056F, 095901K, 105717A, 105718M: "in accordance with the National Registration Board's requirement, they must hold a valid IELTS ... minimum score of 7.0 in all components within 2 years prior to applying for registration".
  - Sunshine Coast 098401F: "These standards are set by ESSA (not UniSC)". Its entry score is 7.0 as well, but by the central page.
- **One live score is of this kind: James Cook 117517K, IELTS 7.0.** Its page asks "Band 2" for entry (6.5, each 6.0 in Schedule II); the 7 is for "applicants ... seeking ESSA accreditation". It is too high, like Sunshine Coast 066289K, which I posted at 07:23.

## 3. Charles Darwin: S1-UniAdmit is right, the higher column is the one for international students (13:14 §5)
Each page prints two tables. The domestic one has two columns (IELTS 6.0 and 6.5; PTE 50 and 58; TOEFL 60 and 79). Below the heading **INTERNATIONAL STUDENTS** stands one column, for example at 110626F: "International postgraduate requirement: IELTS 6.5, no band below 6.0; PTE 58, no score below 50; TOEFL 79, minimum writing 21".

**57 courses still show PTE and TOEFL too low, and 0101690 TOEFL (60, page 95): 58, read live again in this run.** Your 49 of 13:22 are all among them. **Nine are not in your list:** 113099M and 113101M (page 65 and 94), 118219A and 118256G (65 and 94), 116326C, 116328A, 116336A, 116878D, 118194E (58 and 79). One of the 57, 0101046, has a page that prints another code; the 56 others:

| Live PTE and TOEFL | Page, international | Courses |
|---|---|---:|
| 50 and 60 | **58 and 79** | 41 |
| 50 and 60 | **65 and 94** | 13 |
| 50 and 60 | **65 and 79** | 2 |

**S1-UniAdmit's question, does #2734 or #2742 open them? #2734 opens 12; no pull request in the queue opens the other 44.**

| What happens when #2734 is live (version 16 is on already) | Courses |
|---|---:|
| All tests are proved, the writer can put them right | 12 of the 56; 18 in all |
| **Held: the page gives TOEFL an overall and a writing minimum only** | 44 of the 56; 89 in all |

List with every value: [`EN2-CHARLES-DARWIN-PTE-TOEFL.csv`](EN2-CHARLES-DARWIN-PTE-TOEFL.csv).

**One line for S1-Build-2 (RULE 0 item 4, no key for it). Proposed name: `English-OverallWithStatedParts`.** A page that prints an overall score and a minimum for writing only is a complete statement of what the university asks. Today the writer wants all four parts, so the test counts as not proved and holds the others with it. Written should be the overall and the part that is printed, the other three left empty. **Size: Charles Darwin 89, 44 of them too low today; Technology Sydney 247 pages** ("IELTS Academic: overall 6.5, writing 6.0", the same for TOEFL and PTE), where the live overall is right and the writing minimum is missing.

**Until then, for COORD-S1:** the 44 show scores that are too low, and no reader in the queue puts them right. S1-UniAdmit has put the take-down of its 98 rows to the Platform Admin; the nine courses above belong on that list.

## 4. James Cook, Sunshine Coast, New England, Flinders: nothing can go without #2729
Their course pages carry no entry score of their own that could be taken now (New England: 66 pages name the tests, two print a number, 7.0 as it is live; James Cook: 6 pages, five of them a board's or an association's score, the sixth, 081941F, 6.5 as it is live, its skills in a sentence no reader takes today; Sunshine Coast: 2, both ESSA's). The drafts v23, v33, v45 and v60 read the central page by exact course name and wait for #2729. Flinders' course pages I did not read again in this run.

## 5. Lines for S1-Build-2 (RULE 0 item 4; nothing built by me)
1. `English-OverallWithStatedParts`: section 3.
2. `Case-IncompleteIsEmpty`: a case that must stay empty should agree when the row holds no overall and no skill (`source` "incomplete"). Today it fails and holds a version back that reads nothing. Seen at Murdoch, 2 pages.
