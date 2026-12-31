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
