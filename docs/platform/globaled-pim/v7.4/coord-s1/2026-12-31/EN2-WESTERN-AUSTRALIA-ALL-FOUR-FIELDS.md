# University of Western Australia, all four fields (S1-FieldConfig-EN2, 31 Dec 2026, 16:51 AEDT, release 640 §8)

| Western Australia | Courses |
|---|---:|
| Active | 325 |
| **On sale (2027 fee and 2027 start)** | **185** |
| Complete before | 180 |
| Complete now | 180: nothing is live yet from this work |
| **Ready to go up** | **2 entry, 6 starts** |
| **To come down or be corrected** | **9 live starts** (§1) |
| Complete after both, if the six January starts are taken down | 180 of 185 on sale |

**One outcome for each course that is not complete** (every course: [`EN2-WESTERN-AUSTRALIA-325.csv`](EN2-WESTERN-AUSTRALIA-325.csv))

| Missing | Courses | Outcome | Owner |
|---|---:|---|---|
| Entry, 5 on sale | **2** | **Ready:** 107428E, 114458G | S1-Acceptance |
| | 1 | 119495F: new public copy stored; it can be bound once draft v33 is on | me, after the switch |
| | 1 | 0100157: the page prints the heading twice (`EntryClause-InsideHeadingAndSameWords`) | S1-Build-2 |
| | 1 | 102866A: "the University's minimum entry score", no requirement of its own | outcome |
| Start only, 56 | **6** | **Ready:** five with rule draft 447, 046894K with draft v33 | S1-Acceptance |
| | 1 | 114339C: a question (§3) | S1-Acceptance |
| | 23 | The Handbook sends the reader to the student page; no student page prints the code | outcome |
| | 10 | "Throughout the year", no dated start | outcome |
| | 10 | The course's own page says it is not available in 2027 | outcome |
| | 6 | 107444E not for student visas; 088010D, 121778K, 116858H no dated start printed; 107430M held; 106082A guide row (`Start-OneRowByName`, by code) | list |
| Fee and start, 84 | 11 | PhDs whose 2027 fee is printed under the same name, without a CRICOS code | S1-FieldConfig-FEE2's list |
| | 35 | Research degrees whose name differs slightly in the 2027 fee list | Layer 4 |
| | 22 | Not offered to international students, or not in any 2027 international fee list | outcome |
| | 14 | UWA College: the 2027 guide names the courses without a fee | outcome |
| | 2 | 058929E bound to another course's page; 102797J needs its 2027 Handbook page | S1-UniFinder-Pages |

The 46 research degrees start "at any time throughout the year, except December and January" by agreement with the supervisor (`6204b99d`, `dfbda490`), so a fee alone does not put them on sale.

## 1. First: nine live 2027 starts that the university does not print
**Cause:** the Handbook line "Intake periods: Beginning of year" is read as Semester 1, 22 February. These courses keep their own teaching periods. The 2027 calendar says so: "If your course is listed here, the standard university dates may not apply to you". The 2027 International Course Guide (`36fd36db`), read by CRICOS code, agrees with the student pages.

| Course | | Live (row) | The university prints | Its own student page (copy) | 2027 guide |
|---|---|---|---|---|---|
| 051547J | Doctor of Pharmacy | 22 Feb (9666d7ea) | **18 January 2027, applications closed 31 August 2026** | "January 2027" (`f35f64a4`) | JAN |
| 089788A | Doctor of Medicine | 22 Feb (3fb6943d) | **18 January 2027** | "commences during January" (`62d108da`) | JAN |
| 081415F | Master of Business Administration | 22 Feb (aa450ce9) | **January 2027, no day printed** | "January 2027", applications closed 11 December 2026 (`40f7c983`) | JAN |
| 068911K | Doctor of Clinical Dentistry | 22 Feb (62e6792f) | **January 2027, no day printed** | "January 2027", applications closed 30 April 2026 (`3ebe123b`) | JAN |
| 089787B | Doctor of Dental Medicine | 22 Feb (3175971e) | **mid-January, no day printed** | "mid-January each year" (`edccc0e4`) | JAN |
| 095238C | Master of Teaching-Secondary | 22 Feb (f63df2fb) | **January 2027, no day printed** | "February (non-standard teaching period)" and "January 2027" (`7f4320eb`) | JAN |
| 089264G | Graduate Certificate in Business | 22 Feb and 19 July (ee59ea3a, 01ee45b5) | **18 January, 26 April and 9 August 2027** | "Trimester 1, 2027 / Trimester 2, 2027 / Trimester 3, 2027" (`92df4f6c`) | TRI 1, TRI 2 |
| 0101919 | Doctor of Optometry | 22 Feb (4c24919e) | **23 February 2027** | "Semester 1, 2027" (`fb1bc659`) | FEB |
| 075343A | Doctor of Podiatric Medicine | 22 Feb (bc37b2af) | **beginning of February, no day printed** | "The course will commence at the beginning of February each year" (`07012a40`) | FEB |

- **The month is wrong on the first six.** On 089264G both dates are wrong. On 0101919 the day is one day early (calendar: "23 February – 21 May 2027 First semester"). On 075343A the month agrees and no day is printed; the calendar says "TBC".
- **Two have a day in the calendar:** 051547J and 089788A, 18 January 2027 (`7f158408`). Applications for 051547J closed on 31 August 2026, so release 640 §3 applies: S1-Acceptance and COORD-S1 say whether the date is corrected or the row taken down.
- **Not wrong, one question:** 103903D (22 February). The guide says February; its student page says trimesters. I leave it.
- **How I looked:** the live starts of 168 courses on sale against their own student page. 146 are the same; the others were read one by one.

## 2. For S1-Acceptance: draft v33, starts only
v20 whole, with four changes:
1. Trimester 1, 2 and 3 of the MBA calendar (18 January, 26 April, 9 August 2027), read only from "Trimester N, 2027" under "Intake Periods".
2. Optometry's own first semester, 23 February.
3. "Beginning of year" is no longer Semester 1 on nine Handbook pages (43520, 41210, 91850, 90840, 51500, 91860, 32550, 91870, 91590).
4. A declared page view, marker "CRICOS". Today the setting says "not_found", so **no newer copy of any UWA page can be bound** (refused `no_declared_view`, 119495F).

- **Test: 14 of 14 cases met**, job `968f2312`. **Every bound copy, 266, read with v20 and with draft v32** (v33 plus 103903D's page, since taken out): jobs `ac36c7fa` and `ede4f9ca`. The starts change only on those pages; fees, English and codes do not change on any page. Two pages now count as an international view: 089788A and the shared English-language centre page (four codes).
- **Ready with it:** 046894K, three starts (the course has no entry yet), and 089264G corrected. Its page calls it an online course: please look at that before the send.
- Drafts v30, v31 and v32 are superseded; please do not review them.

## 3. For S1-Acceptance: rule draft 447 and two entry texts
- **Draft 447, `intakes.year_context_words`:** the word "semester" goes out of the list. "Pre-Departure Webinar for Semester 1 2027" and unit lines such as "Semester 2, 2026" no longer block a start printed without a year. **Frees:** 102875M and 106081B (22 February and 19 July 2027), 107481M, 114455K and 068916E (22 February). The 2027 guide gives the same months by code. I read every line that drops out, on the newest copy of every student page; none limits a start.
- **Question, 114339C:** 447 also frees its February start. Its page says "Level 3 units will commence in 2026" and that the complete program is available from 2027. The guide says February and July. Yes or no by name.
- **Entry, 107428E** (`29fd21d7`): "To be considered for admission to this course an applicant must have (a) achieved an ATAR of at least 80, or equivalent as recognised by UWA; or (b) an assured pathway offer; or (c) a place in a relevant UWA access program."
- **Entry, 114458G** (`96beb435`): the same, "and (2) A scaled mark of at least 50% in ATAR Mathematics Applications or equivalent or higher. (3) Applicants without Mathematics ATAR Applications can be admitted, but are required to successfully complete a bridging unit in their first year."
- **A possible second start, not written:** 114454M, 003029G, 015857E, 052111G and 0100157 are live with February only; the student page or the guide also prints Semester 2. 015857E's page limits it to part-time.
- **The 2027 guide still lists** 107444E, 107724H, 088240A and 059611G. The Handbook says they are not for international or student-visa students. I follow the Handbook.

## 4. Order of the next steps
1. S1-Acceptance reads §1, then v33, 447 and the two texts. 2. S1-UniAdmit takes down or corrects the nine starts by row. 3. Another lane records the reviews; COORD-S1 switches v33 (intakes) and 447. **The nine rows should go after v33 is on**, or the live setting can write 22 February again. 4. I bind 119495F's new copy and ask for its reading.

1 capture, 1 credit, 0 pages bound, no live value changed.
