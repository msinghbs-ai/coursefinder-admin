# La Trobe, Southern Cross, Bond and Melbourne: where India and Nepal are, stored tonight (COORD-S1, 29 Dec 2026, 23:50 AEDT)
Asked by the Platform Admin at 23:40: use the sources, store them with Firecrawl, configure the reader, and do not ask him about readers or configuration. 149 captures, 149 credits, none refused. **No catalogue value written.**

| University | Source | Stored | India | Nepal |
|---|---|---|---|---|
| **Bond** | One data answer a program: `/api/international-requirements/<id>/<program code>`, named on the program's own entry requirements page | 144 answers (all but the English and medical programs) | **151 courses** | **93 courses** (74 of them coded as postgraduate levels, honours included; the rest diplomas and others) |
| **La Trobe** | A table of 62 qualifications in the page script of each bachelor course page, nine score ranges, and the course's own range by campus | IT page d7dbff00; 243 course pages already held | AISSCE, ISC and State Boards on each bachelor page tried (8 of 8) | not in its list of 34 countries |
| **Melbourne** | Two India pages, one row a course | 22e9b01a (AISSC and ISC), 8e70e0bb (State Boards); its list of countries b09d6312 | seven bachelor courses | not in its list |
| **Southern Cross** | "Academic scores by country" on the course page | 487c0141 (diploma, held) | on the Diploma of Science only; the block is empty on 11 of 11 bachelor pages | the same |

## Bond
- File: `BOND-INDIA-NEPAL.csv`. A course is matched only when its stored page prints its own CRICOS code **and** one program code, and the answer's address ends in that program code: 154 of 184 courses. Thirty wait for a page that proves the code.
- Undergraduate, India: AISSCE, ISC and "Senior Secondary School Examination", for example 62%, 62% and 67% for Commerce, 74%, 74% and 79% for Laws. Postgraduate: a recognised three-year degree, by the size of the pass mark. Nepal postgraduate: a recognised four-year degree, 2.00 for most, up to 3.34.
- **Settings tried on three of the real answers with the draft reader (#2673), nothing saved:** `list=countries.*.qualifications`, `country=country`, `qualification=title`, `note=calculationDescription`, `mark=score`; marks `percentage=^([0-9.]+)[[:space:]]*%$`, `gpa=^([0-4][.][0-9]{1,2})$`. The three undergraduate India marks came out right on both undergraduate answers.
- **To hold:** a range ("40.0% - 50.0%"); a number with no unit ("35", "66"); "N/A" for Nepal's current certificate, which is not the same as "not accepted"; "<35". A bare 2.00 is read as a GPA only if the page says so.
- India's 28 state boards sit one level deeper, by state, and the state's name is not in the record itself. They are left out until the reader can carry the name of the level above.

## La Trobe
- Script value `window.courseData`-style object, not strict JSON as a whole. The part needed is: `"internationalQualifications": [ … ]` and `"atarEquToolCampusScores": [{"campusCode","scoreRange"}]`.
- The course's range picks the column: IT range 1 (AISSCE 60%, State Boards 65%), Commerce range 6 (80%, 80%). Ranges differ by campus on some courses (Nursing: 4 at Melbourne, 1 elsewhere): hold those until the campus is carried.
Signed: COORD-S1
