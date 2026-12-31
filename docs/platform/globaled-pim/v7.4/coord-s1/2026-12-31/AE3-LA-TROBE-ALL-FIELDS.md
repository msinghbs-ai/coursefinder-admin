# La Trobe, all four fields: progress (S1-FieldConfig-AE3, 31 Dec 2026, 14:01 AEDT)
**Not closed.** Read live 13:51 to 13:57. No value written, no page moved, no setting saved.

## 1. Count
| Active courses | On sale (2027 fee and start) | Complete now | Without entry | Without English |
|---:|---:|---:|---:|---:|
| 238 | 122 | 40 | 82 | 1 (0100798, also without entry) |

## 2. The 82, by what opens them
| What | Courses | Codes |
|---|---:|---|
| **Entry marks by country, page ready** (2027 international view bound, own code, the page's country tool) | 35 | 002915G 0100796 0100797 0100799 0101262 0101263 025959E 049940G 062549E 062598G 066343J 069561G 084539C 086278C 089313C 089314B 092917D 093259C 095691D 096350F 096351E 099396A 106398C 106404K 106768D 106838F 107090D 107091C 110457G 110999K 113593H 116914E 118149K 121172G 121271D |
| Same, but the guide shows different ranks by campus: the reader should hold them | 7 | 0101261 0101264 095558J 106400C 106403M 113570D 113662M |
| Same, after the page is moved to its stored 2027 international copy (no capture needed; no lock, no open Layer 4 item) | 12 | 002080A 006171K 0100732 0100860 0100861 019479E 022039C (ranks differ by campus) 071901G 084537E 107092B 115616A 116675D |
| Same, but a Layer 4 item on the course link is open: a person decides first | 9 | 0100735 060348G 078469G 085379F 103743D 106466G 106772H 106773G 117169C |
| Text proved today (ROW_VERIFIED), waits for S1-Acceptance | 2 | 037928B 121338A |
| Text proved today, on S1-Acceptance's hold (the 2027 file adds a sentence) | 1 | 107440J |
| Draft 365, waits for S1-Acceptance | 1 | 063461E |
| English line in the middle of the text; no setting leaves it out | 2 | 111393K 111395H |
| No stored international copy that prints the code: capture | 7 | 0100037 0100798 084540K 106465H 106755J 106835J 114827J |
| International page has no country tool and no entry wording found | 3 | 104807G 113571C 113572B |
| Bound to an old Handbook year (2023, 2026) | 2 | 083528C 106774F |
| Page does not prove this course | 1 | 120528C |

## 3. The country marks need no build
Release 624 calls these a gap no rule key can express. That is right for the PDF guide, not for the course page. The page's own script holds the marks and names the course's own column. The reader has had the setting for it since #2673 (`pick=`, in the confirmed build); no university has the rule.

Table mapping, address `https://www.latrobe.edu.au/courses/%`:
```json
{
 "shape": "json_rows",
 "study_level": "Bachelor",
 "audience": "international",
 "records": {
  "fields": [
   "property=internationalQualifications",
   "list=*",
   "country=country",
   "qualification=qualification_full_name",
   "note=assessment_rules_display",
   "pick=atarEquToolCampusScores:scoreRange",
   "mark=range_{pick}"
  ],
  "marks": [
   "percentage=^[[:space:]]*([0-9]{1,3}([.][0-9]{1,2})?)[[:space:]]*%[[:space:]]*$"
  ]
 }
}
```
Reader rule `aer.course_country_rows`: `["data=json_rows", "year=Selected course year[[:space:]]+(20[0-9]{2})"]`

**Tested:** the database's own format check accepts the rule. The mapping ran in the reader's own code on a made-up page of the shape COORD-S1 recorded from copy d7dbff00: one column for all campuses gives the marks with their notes; two different columns are refused; a range, "N/A" and a bare number are held.
**Not tested:** a real La Trobe page. The page script cannot be read before the rule is on. Switching it on writes nothing; the first reading is the real test, and S1-Acceptance reads its rows before anything is sent.
**Limit:** percentages only at first. IB, A levels and other point scores stay held until the first reading shows how they are printed.

## 4. The 116 not on sale (grouped by page only; each still needs its reason)
| Page | Courses |
|---|---:|
| Handbook 2021 to 2026 | 53 |
| Handbook 2027 | 17 (1 has a fee) |
| Course page, neither fee nor start | 16 |
| Course page, fee but no start (mostly research and professional doctorates) | 19 |
| Course page, start but no fee | 5 (079546B 102426C 103841B 106771J 107148B) |
| No page | 6 |


---

# Second part, 31 Dec 2026, 16:40 AEDT
Sections 1, 2 and 4 above are as read at 13:57. This part replaces them.

## 5. Count now
| Active | On sale | Complete | Without entry | Without English |
|---:|---:|---:|---:|---:|
| 238 | 122 | 41 (121338A is live, receipt 496927) | 81 | 1 (0100798) |

## 6. Done
- **23 pages moved, one page renewed.** Each course is now bound to a 2027 international copy that prints its own code. None had a lock or an open link item. Every move keeps its old address and copy in its record.
  - Stored copies (13): 002080A 006171K 0100732 0100860 0100861 019479E 022039C 063461E 071901G 084537E 107092B 115616A 116675D
  - New copies (10): 0100037 0100798 084540K 106465H 106755J 106774F 106835J 114827J 119510A 120528C
  - Same address, newer copy: 037928B (event 497384)
- **30 captures, 30 credits.** The pages load their course data late. A wait of 10 seconds was enough for most, 20 seconds for 120528C.
- **Settings:** table mapping version 1 saved (does nothing until 445 is on); draft 445 (country marks) and draft 446 (second section on honours pages) saved.

## 7. Draft 445 can go on now
S1-Acceptance asked for 037928B to be written first, because a changed setting ends its reading. Rolled-back trial at 16:41 with 445 on: the entry texts of 119510A and 084540K stay ROW_VERIFIED. The entry reading is tied to three settings (heading_sections, clause_fee_line_patterns, clause_footnote_mark_patterns), and 445 is none of them.

Same trial, all 81 courses: 70 pass every check of the country marks writer up to the reading itself; 11 stop at "international view not proved" (083528C, 111393K and the nine in section 8 with an open link item).

## 8. The 81 without entry
| Reason | Courses | Codes |
|---|---:|---|
| Country marks, page ready, waits for 445 | 35 | the 35 of section 2 |
| Same, ranks differ by campus: must be refused | 8 | 0101261 0101264 022039C 095558J 106400C 106403M 113570D 113662M |
| Same, page moved today | 18 | 002080A 006171K 0100037 0100732 0100798 0100860 0100861 019479E 071901G 084537E 106465H 106755J 106774F 106835J 107092B 114827J 115616A 116675D |
| Same, but a person must decide the course's link item first | 9 | 0100735 060348G 078469G 085379F 103743D 106466G 106772H 106773G 117169C |
| Text ROW_VERIFIED, new, for S1-Acceptance | 1 | 084540K |
| Text passed, waits for a person: Layer 4 item bafbb7a0 | 1 | 037928B |
| Text on S1-Acceptance's hold | 1 | 107440J |
| Honours pages: drafts 365 and 446 together | 2 | 063461E 120528C |
| An English condition stands inside the text; no setting leaves out one paragraph | 2 | 111393K 111395H |
| The page says it has "no international entry requirements" and names none | 3 | 104807G 113571C 113572B |
| Bound to the 2023 Handbook; its own 2027 file (Sydney) prints no marks | 1 | 083528C |

**English, 0100798:** the page prints "IELTS (Academic) score of 7.0 with no individual band score less than 6.5". The reader takes no number after "score of", and no setting changes that (S3-FieldConfig-EN, 01:05). RULE 0 §4 gap.

## 9. The 116 not on sale, one reason each
| Reason | Courses | Codes |
|---|---:|---|
| Only a Handbook page of 2021 to 2026. Not in the list, no 2027 international file | 51 | 006274C 0100696 0100697 0100698 0100699 0100862 043153E 045898C 061684F 062473J 067404D 074418F 075177K 075223J 077460B 078690B 079183B 079184A 079189G 080515K 080518G 083316D 087776K 092397A 093383K 093397D 095713C 098511M 102427B 102576M 102911A 104541F 104736F 104806H 104937H 104952J 106399B 106468E 106469D 106757G 106840A 106841M 107087K 107089H 107437D 107718F 107719E 110602C 111474J 113441B 113592J |
| Only a 2027 Handbook page. Not in the 2027 International Course List, no 2027 international file | 17 | 0101682 079545C 083317C 096858M 104542E 104805J 104953H 106309J 106759E 106834K 107086M 110603B 110604A 111392M 119321F 121171H 121337B |
| Research and doctoral: the page prints "Start dates Anytime (2027)", no date. Fee live | 14 | 002093G 0101141 017544F 024379M 029305M 054041M 055085B 055088K 055091D 055101G 071896M 071897K 112553B 117332H |
| The page for 2027 shows no course (an error line or an empty page) | 8 | 049582B 075422B 091422B 102578J 106770K 113897C 119013G 119325B |
| Whole-course fee printed; the two limits for a graduate certificate are empty (protected setting) | 5 | 079546B 102426C 103841B 106771J 107148B |
| Own page says "not available to international students" for 2027 | 5 | 062804F 075423A 104936J 106754K 106837G |
| Study abroad and exchange programmes, no fee page | 4 | 028919M 028920G 048207M 048208K |
| Online only in 2027, the page prints "CRICOS code:" with nothing behind it | 3 | 104800C 106836H 116915D |
| The address leads to the renamed "… and AI" course | 2 | 087774A 107088J |
| Master of Philosophy: in the 2027 course list, but the list names no international audience | 2 | 0100700 0100701 |
| No page. Not in the list, no 2027 international file | 2 | 121170J 121336C |
| Ready: own page now bound, prints 1 March and 12 July 2027 | 1 | 119510A |
| The 2027 list prints this code for a double degree (019986G/069741D, A$46,000), not for this title | 1 | 069741D |
| Old registration: the page prints the newer code 120528C | 1 | 062906M |

"The list" is La Trobe's own International Course List 2027 (copy 8a8ef486). "2027 international file" is the course data La Trobe publishes at `/courses/data/2027/international/`. Not being in either is no proof that a course is closed; the offering route and a person decide that.
