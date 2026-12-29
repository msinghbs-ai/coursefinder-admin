# Completeness and coverage, 53 Australian universities (COORD-S1, 29 Dec 2026, 21:00 to 21:15 AEDT, read only)
Asked by the Platform Admin at 21:01: show what is not at the source and what was not fetched, and state false positives.

11,128 active courses. Classes come from the newest stored reading of each course's bound page, not from `pipeline.course_field_absence` (last classified about 19 to 20 December, so out of date).

| Field | Shown | Ours to fix (page held, value not used) | Not found on the stored course page | No page fetched or matched |
|---|---:|---:|---:|---:|
| Course link | 8,849 | 368 | 0 | 1,911 |
| 2027 tuition fee | 6,447 | 699 | 2,040 | 1,942 |
| Dated 2027 start | 6,355 | 1,033 | 1,675 | 2,065 |
| Application deadline | 343 | 1,475 | 7,228 | 2,082 |
| English score | 9,837 | 108 | 539 | 644 |
| Entry requirement | 5,510 | 2,604 | 941 | 2,073 |
| Description | 6,951 | 1,388 | 717 | 2,072 |

"Ours" = read but held by a check, never read, or read in a view not proved international. For entry it is a text test (the page prints an entry requirement heading and a qualification word), so it is an upper bound.

## False positives in "not found on the page"
- **Fee:** 576 of 2,040 pages print an amount and "2027". About 40 read: mostly domestic, "2026 Indicative" (Central Queensland), 2026 starts (Adelaide), no year (ANU, New England), or grants. **Likely real:** Swinburne (two blocks headed "2027 tuition fees", e.g. $18,025 and $46,300) and Flinders joint degrees ("2027 : $10,898 (CSP) 2027 : $45,600 (FFP)"). Which amount is international is not proved.
- **Start:** 149 of 1,675 pages print a full 2027 date: Curtin 82 (mostly event dates), Federation 18 ("Next intake: 01 Mar 2027", looks real, view to be proved). 377 more print a month only.
- **Deadline:** 241 of 8,694 pages without a deadline print a closing date near "applications close". Not read one by one.
- **English:** 108 pages print an IELTS score; they are already counted as ours.

## By university (fee and start; largest gaps first)
| University | Courses | No page (link gap) | Fee shown | Fee ours | Fee not on page | Fee no page | Start shown | Start ours | Start not on page | Start no page |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| University of Sydney | 639 | 225 | 309 | 43 | 17 | 270 | 308 | 48 | 13 | 270 |
| Adelaide University | 499 | 241 | 209 | 0 | 44 | 246 | 220 | 9 | 24 | 246 |
| UNSW Sydney | 610 | 146 | 281 | 1 | 181 | 147 | 416 | 3 | 44 | 147 |
| Flinders University | 477 | 41 | 306 | 26 | 100 | 45 | 176 | 77 | 176 | 48 |
| Swinburne University of Technology | 395 | 171 | 170 | 34 | 19 | 172 | 161 | 36 | 25 | 173 |
| Monash University | 530 | 40 | 336 | 42 | 101 | 51 | 304 | 42 | 133 | 51 |
| University of Melbourne | 438 | 61 | 309 | 60 | 18 | 51 | 161 | 210 | 0 | 67 |
| RMIT University | 468 | 92 | 330 | 15 | 25 | 98 | 238 | 39 | 93 | 98 |
| Macquarie University | 305 | 99 | 145 | 49 | 10 | 101 | 144 | 58 | 1 | 102 |
| University of Western Australia | 325 | 16 | 242 | 7 | 60 | 16 | 121 | 7 | 180 | 17 |
| Curtin University | 365 | 40 | 262 | 10 | 52 | 41 | 185 | 9 | 130 | 41 |
| Torrens University Australia | 191 | 59 | 0 | 0 | 131 | 60 | 107 | 12 | 13 | 59 |
| Victoria University | 236 | 69 | 94 | 7 | 66 | 69 | 114 | 14 | 39 | 69 |
| Western Sydney University | 302 | 27 | 171 | 3 | 95 | 33 | 181 | 7 | 82 | 32 |
| Bond University | 184 | 18 | 0 | 0 | 166 | 18 | 123 | 18 | 25 | 18 |
| University of Notre Dame Australia | 126 | 17 | 21 | 0 | 89 | 16 | 2 | 0 | 107 | 17 |
| Queensland University of Technology | 294 | 73 | 186 | 5 | 28 | 75 | 187 | 6 | 26 | 75 |
| University of Technology Sydney | 356 | 58 | 259 | 2 | 35 | 60 | 243 | 20 | 33 | 60 |
| La Trobe University | 238 | 5 | 143 | 77 | 12 | 6 | 127 | 92 | 13 | 6 |
| Edith Cowan University | 170 | 17 | 0 | 3 | 148 | 19 | 140 | 3 | 8 | 19 |
| Federation University Australia | 169 | 36 | 84 | 8 | 39 | 38 | 60 | 6 | 62 | 41 |
| University of Canberra | 182 | 34 | 74 | 57 | 10 | 41 | 105 | 25 | 11 | 41 |
| Australian National University | 377 | 2 | 285 | 23 | 62 | 7 | 293 | 1 | 76 | 7 |
| University of Queensland | 386 | 22 | 295 | 38 | 31 | 22 | 306 | 34 | 24 | 22 |
| University of Tasmania | 221 | 69 | 168 | 8 | 17 | 28 | 105 | 6 | 34 | 76 |
| Southern Cross University | 142 | 15 | 61 | 22 | 39 | 20 | 64 | 8 | 50 | 20 |
| James Cook University | 129 | 2 | 70 | 53 | 3 | 3 | 47 | 58 | 21 | 3 |
| Central Queensland University | 106 | 14 | 0 | 0 | 92 | 14 | 75 | 6 | 11 | 14 |
| Australian Catholic University | 149 | 4 | 112 | 0 | 33 | 4 | 77 | 15 | 48 | 9 |
| Alphacrucis College | 87 | 8 | 0 | 2 | 76 | 9 | 70 | 2 | 6 | 9 |
| Murdoch University | 189 | 15 | 130 | 10 | 34 | 15 | 152 | 9 | 13 | 15 |
| Deakin University | 236 | 17 | 205 | 13 | 6 | 12 | 183 | 8 | 28 | 17 |
| Australian University College of Divinity | 41 | 0 | 0 | 7 | 34 | 0 | 0 | 7 | 34 | 0 |
| University of Newcastle | 243 | 5 | 222 | 1 | 7 | 13 | 185 | 36 | 5 | 17 |
| University of New England | 130 | 22 | 92 | 0 | 20 | 18 | 90 | 2 | 15 | 23 |
| University of Wollongong | 249 | 0 | 211 | 36 | 1 | 1 | 209 | 38 | 1 | 1 |
| University of the Sunshine Coast | 148 | 36 | 125 | 1 | 5 | 17 | 101 | 1 | 7 | 39 |
| Charles Darwin University | 156 | 15 | 125 | 3 | 16 | 12 | 117 | 9 | 14 | 16 |
| Excelsia University College | 51 | 9 | 0 | 1 | 41 | 9 | 37 | 0 | 5 | 9 |
| Griffith University | 275 | 15 | 253 | 6 | 1 | 15 | 239 | 17 | 4 | 15 |
| SAE University College | 57 | 11 | 27 | 14 | 5 | 11 | 30 | 12 | 4 | 11 |
| Australian University of Theology | 28 | 15 | 0 | 0 | 13 | 15 | 0 | 11 | 2 | 15 |
| Charles Sturt University | 67 | 15 | 53 | 0 | 5 | 9 | 34 | 1 | 17 | 15 |
| Australian College of Applied Professions | 27 | 5 | 0 | 0 | 22 | 5 | 21 | 0 | 1 | 5 |
| Avondale University | 21 | 1 | 0 | 0 | 20 | 1 | 20 | 0 | 0 | 1 |
| USQ - Sydney Education Centre | 9 | 3 | 0 | 6 | 0 | 3 | 0 | 6 | 0 | 3 |
| University of Divinity | 17 | 1 | 16 | 0 | 0 | 1 | 0 | 1 | 15 | 1 |
| University of Southern Queensland | 65 | 5 | 58 | 2 | 0 | 5 | 60 | 0 | 0 | 5 |
| Moore College | 7 | 0 | 0 | 0 | 7 | 0 | 5 | 2 | 0 | 0 |
| National Institute of Dramatic Art | 10 | 0 | 6 | 0 | 4 | 0 | 9 | 0 | 1 | 0 |
| Australian Film Television and Radio School | 2 | 0 | 0 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |
| UQ College | 4 | 0 | 2 | 2 | 0 | 0 | 3 | 0 | 1 | 0 |

(Victoria University's two registrations are one row.)

## India and Nepal entry, 40 universities
- **Both live (14):** Adelaide, Flinders, RMIT, UTS, Macquarie, Western Sydney, Wollongong, Newcastle, Tasmania, Victoria, Federation, ACU, Central Queensland, Charles Sturt. Nine from PDF files.
- **India only (8):** Sydney, UNSW, Queensland (all three from PDF), ANU, UWA, Swinburne, Canberra, Charles Darwin.
- **Neither, figures printed in a stored copy (5):** Notre Dame, New England, Sunshine Coast, La Trobe (India, PDF), QUT (diploma page).
- **Neither, no usable figure found yet (13):** Monash, Melbourne, Deakin, Murdoch, Curtin (domestic guide only), Griffith, Bond, Torrens, Edith Cowan, James Cook, Southern Cross, Southern Queensland, Alphacrucis.
- The PDF grid reader (#2651) is built and passed but not live; it goes in the one reader build after step 1.

### Values read by COORD-S1 for S1-Acceptance (not written; each needs her PASS and the delegated route)
| University | Copy | Country | Printed |
|---|---|---|---|
| New England | e19b9662 | India | CBSE or CISCE 60% best of 4; State Boards other than PSEB and HSEB 65%; PSEB and HSEB 70%; NIOS 70%; all with First Division (60%+) |
| New England | 038f1ed7 | Nepal | HSEB or NEB: equivalent of 65% best of 4 including English, or GPA 2.41 or 2.61 "equivalent to 60% or 65%+". Two GPAs for two percentages: hold the GPA unless the page says which course takes which |
| Sunshine Coast | 3508b9dd | India | CBSE 60%; CISCE 60%; State Boards other than PSEB and HSEB 65%; PSEB and HSEB 70%; best 4 academic subjects |
| Sunshine Coast | 3508b9dd | Nepal | Higher Secondary Certificate GPA 2.9 in the final year; or Proficiency or Intermediate Certificate Division I (over 70%) |
| Notre Dame | 5ebb2197 | India | CBSE, CISCE, NIOS 65 / 75 / 80%, best 4; State Boards except Punjab 70 / 80 / 85%, best 5 (three columns: the column headings must be bound first) |
| Notre Dame | 5ebb2197 | Nepal | Grade XII (National Examinations Board) GPA 2.8 in the first column; "No direct entry" in the other two |

Notre Dame's India and Nepal rows were read on 11 November and left out on 12 November by the automatic row rules (level not mapped, low confidence, or minimum not in the quote). They have waited since.
Signed: COORD-S1
