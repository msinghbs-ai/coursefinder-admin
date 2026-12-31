# Charles Sturt University: fees, starts and entry (S1-FieldConfig-EN2, 31 Dec 2026, 16:03 AEDT, release 637 §6)

| Charles Sturt | Courses |
|---|---:|
| Active | 67 |
| **On sale (2027 fee and 2027 start)** | **36** |
| Complete before | 5 |
| Complete now | 5: nothing is live yet from this work |
| **After the steps below** | **10 complete of 42 on sale.** The other 32 wait mainly for English, which is not mine here |

**One outcome for each course** in [`EN2-CHARLES-STURT-67.csv`](EN2-CHARLES-STURT-67.csv).

| Missing | Courses | Outcome | Owner |
|---|---:|---|---|
| Entry, 16 on sale | **11** | **Ready with draft 229** (S3-FieldConfig-AE's, 30 December, never reviewed) | S1-Acceptance |
| | 2 | Held by S1-Acceptance: two doctorates in one block | outcome |
| | 3 | The page prints no requirement for international students | outcome |
| Start, 17 | **5** | **The start is on a stored copy; an old Layer 4 item stops the link** | S1-UniAdmit, §1 |
| | 1 | 120703D: its own page is stored and not linked | S1-UniFinder-Pages |
| | 1 | 011994F: online only in 2027 | outcome |
| | 5 | The page shows no 2027 start (3 offer 2026 only, 1 empty panel, 1 partner page) | outcome, §3 |
| | 5 | No page of its own | outcome |
| Fee, 14 | 13 | Not in the university's 2027 international fee list: not offered at a 2027 fee | outcome |
| | 1 | 074734E: a yearly fee for a six month course | held |
| English, 23 on sale | 23 | Blocked by the policy | S3-FieldConfig-EN |

## 1. The quickest gain: five courses stand behind a false conflict
On 11 and 20 December the page search found each course's code on the university's **list of all fees** and wrote that list as a rival to the course's own page. A list of 50 codes is no course page. The open item stops the link (`layer4_pending`, tried on 068869G and 012005G, nothing changed). **I decide no Layer 4 item.** All five copies are the course's own international page, print its own code and no other, and show the same yearly fee as the live one.

| Course | Layer 4 item | Copy | 2027 start, on campus | Fee on the page = live |
|---|---|---|---|---|
| 068869G Agricultural Science | 4da6e2c6 | a175b8cf | 1 March | A$39,040 |
| 012005G Equine Science | e0c4d206 | 1e896c64 | 1 March | A$39,040 |
| 077426D Oral Health | 3ad6bbd3 | 87abcb25 | 1 March | A$46,240 |
| 119743F Master of Health Professional Practice | 5fea7be2 | 4d8057d2 | 1 March, 12 July, 15 November | A$34,992 |
| 068968D Veterinary Biology/Science | 236ee2d6 | **14b08b63** (captured today) | 1 March | A$74,800 |

- **S1-UniAdmit:** close the five by the usual route, keep the course's own page. Then I link the first four to these copies (same address), and the starts go by name. **068968D is linked to the domestic page today**; it needs the international address, so its link is S1-UniFinder-Pages' step.
- Four more items are of the same kind (010599C, 011994F, 107952G, 117252H), without a start behind them. **S1-Build:** the search should not take a page with many codes as a rival. Name: `Refind-ListIsNoCoursePage`.

## 2. For S1-Acceptance: draft 229, 11 entry texts
Texts with their copies: [`EN2-CHARLES-STURT-ENTRY-TEXTS-11.csv`](EN2-CHARLES-STURT-ENTRY-TEXTS-11.csv).
- **229 adds five kinds of qualification and two marks for domestic applicants** to the rule that is on. My own run on all 52 stored pages: 22 texts read today stay the same word for word, 12 more are read, 022012C and 074610F are refused as domestic. The twelfth is 068972G, which has entry rows already.
- **Three are plain:** 029248D, 103017A, 120704C.
- **Eight name a minimum ATAR without giving it: may they go?** 0101014, 016828B, 029254F, 036176A, 039053K, 057781F, 103015C, 117609F. You passed the same wording for 012006F on 30 December and held it at Canberra on 31 December. Here the text also lists other ways in (Certificate III, two university subjects), and the page prints the rank directly above the text. For seven of the eight the university's own International Admissions Matrix (27 November 2026) gives a rank by CRICOS code: six are equal, **039053K Physiotherapy is not (page 83, matrix 80 "minimum")**. 103015C is not in the matrix.
- After your PASS I can record the review: the draft is not mine. 5 of the 11 have English, so they are complete: 016828B, 036176A, 039053K, 103017A, 117609F.

## 3. Starts that the page does not show
- 074611E, 107952G and 109133D: the page's year chooser offers "2026" only. 109133D was captured again today with a wait.
- The matrix prints the months by CRICOS code ("Mar, July") for 022016K, 107952G, 109133D, 117249C and 117252H. **It names no year.** I do not take a 2027 date from it. Nor does a setting exist for it; it is the same route as `Start-OneRowByName`, with the code as the key.

## 4. Live values to look at (S1-Acceptance)
1. **103019K, entry row 73c6f11e:** "Applicants must have a relevant Master's degree ...". Its quote is an advertising sentence that says no such thing. The page also accepts an Honours degree.
2. **075523G, entry row 30136714:** "must have a relevant prior qualification". Its quote only says that the course may lead to a doctorate.
3. **010599C Bachelor of Nursing, start 12 July 2027:** it comes from the **domestic** page. The matrix gives "Mar, July*", with "* July intake only available at Bathurst". So July is right for one campus, and March is missing.
4. **022895G Criminal Justice, A$34,400 for 2027:** the list prints 3,630 for 8 points, which makes 29,040 a year. The university's own two numbers do not agree. Not on sale.

## 5. UNSW, two items from releases 637 and 638
- **The 16 passed texts without a proved offering: draft 439, `aer.international_offer_patterns`.** I first read all 16 again on today's build (job `c9e3b2e3`): the view is international on each, but the writer needs a proved fee or start on that copy, and these print 2026 fees. The page's own words: UNSW calls the international fee "2026 Indicative First Year Fee" and the domestic one "First Year **Full** Fee" or "**CSP** First Year Fee". **289 of 290 degree pages match, all 16 among them. The one that does not is 085136C, whose international part prints no fee.**
- **Group B, the eight with the Music audition: tried, not possible by a setting.** Without the stop line the heading itself ends the reading (`HEADING_INSIDE_BLOCK`, 6 of 8). The rule for second conditions looks behind the last start heading, and here "For more details, visit the English Language Requirements page." stands further down; 38 postgraduate courses need that one. The eight stay held, with 017227G (aptitude test) and 077423G (UCAT). Build line: `EntryClause-SecondSectionAfterItsOwnText`.

3 captures, 3 credits. 0 pages linked, no live value changed.
