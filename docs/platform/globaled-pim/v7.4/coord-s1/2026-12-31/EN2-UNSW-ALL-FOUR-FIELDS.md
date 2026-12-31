# UNSW Sydney, all four fields (S1-FieldConfig-EN2, 31 Dec 2026, 14:37 AEDT, release 627)

| UNSW | Courses |
|---|---:|
| Active | 610 |
| **On sale (2027 fee and 2027 start)** | **280** |
| Complete before | 159 |
| Complete now | 159: nothing is live yet from this work |
| **Complete once S1-Acceptance has read the 72 texts and they are sent** | **221** |

**One outcome for each of the 121 on sale that are not complete** (every course: [`EN2-UNSW-610.csv`](EN2-UNSW-610.csv); 10 of the 72 lack English too)

| Missing | Courses | Outcome | Owner |
|---|---:|---|---|
| Entry, 111 | **66** | **Ready with drafts 421 and 422** | S1-Acceptance |
| | 6 | Proved under the rule that is on today | S1-Acceptance |
| | 8 | Ready, one question (§3) | S1-Acceptance |
| | 13 | "Pathway 1 to 3" as headings inside the text (9), the same text printed twice (4) | S1-Build-2, `EntryClause-InsideHeadingAndSameWords` |
| | 8 | The page prints no requirement of its own | outcome, no gap |
| | 10 | Held, each for its own reason | list |
| English, 21 | 9 | Central policy by faculty, draft 38 | #2729 (110654B also shares its page) |
| | 12 | 8 not named by the policy, 3 with an open Layer 4 item, 110686E on a shared page | S3-FieldConfig-EN's record of 14:19, not done twice |

## 1. What stood in the way of the entry
1. **Nobody had asked for the readings.** 109 of 111 said `NO_SIGNED_READING`. Asked at 14:23 (requests 1331091 to 1331094), 110 stored. 6 texts were proved at once.
2. **The undergraduate pages were bound to the wrong copy, not to the wrong page.** UNSW prints the international requirement under "Qualifications Direct entry requirement". Some captures have the block and some do not. **77 of 88 have a stored copy with it; 47 were bound to one without it.** No capture was needed.
3. **No rule named that block,** and the star in "A*=6" was taken for a footnote mark.

## 2. For S1-Acceptance: drafts 421 (`aer.heading_sections`) and 422 (`aer.clause_footnote_mark_patterns`)
Texts, all in full, with their copies: [`EN2-UNSW-ENTRY-TEXTS-80.csv`](EN2-UNSW-ENTRY-TEXTS-80.csv).
- **Example, 061903M Architectural Studies:** "International ATAR 87.0 / UNSW Foundation Studies GPA 7.6 / GCE A levels 12.0 ... / International Baccalaureate Diploma (IB) 33.0 ... / SAT 1230.0 ...".
- **Compared with UNSW's own table "Undergraduate entry requirements for 2027"** (copy `09adaedc`), four values a course (ATAR, Foundation, A level, IB) for the degrees the table names; for the other double degrees the ATAR against its rule "the higher entry requirement of the two programs". **76 of the 77 agree.** 008727G does not: the page says 90, the rule gives 89. It is held.
- **Please look at one sentence:** the IB line says "scores required for entry into UNSW in 2026". The values are those of the 2027 table; the table's own note still says 2025. It is the university's wording on its page today.
- **Test:** the reader's own operation, run on 357 stored texts. 76 of 77 blocks are read whole, word for word. Of the 40 texts the rule reads today 37 stay the same; **3 (000933K, 056227G, 106116G) turn into "repeated" and are held. They have a live entry already.** "Please contact us for direct entry requirements" is never taken as a requirement.
- **Group A, 66:** 001881J, 001916C, 001919M, 001920G, 005946J, 005947G, 009531M, 0101073, 0101081, 0101083, 015779C, 018567B, 038415G, 048749C, 056835E, 061903M, 068783B, 072206A, 074885A, 074886M, 074887K, 074890D, 075094B, 075263A, 077428B, 077430G, 077867A, 077869K, 080282M, 080468A, 080470G, 081121J, 082787C, 088764F, 088765E, 088833J, 088835G, 088837E, 088839C, 088840K, 088860F, 088861E, 088862D, 088863C, 088870D, 088871C, 088873A, 088874M, 089471M, 090701C, 093085J, 098376B, 099869F, 099873K, 110656M, 110660D, 110671A, 110679D, 110680M, 110685F, 110686E, 110753K, 113669D, 116901K, 116902J, 119744E.
- **Group C, 6, the rule that is on today:** 0101074, 015849E, 083233G, 084282A, 098000A, 110653C.

## 3. One question, group B, 8 courses
110652D, 110670B, 110674J, 110682J, 110683H, 110684G, 110687D, 110688C: the page adds, outside the block, "acceptance into the Music specialisation requires you to audition". It concerns one specialisation, not the degree. The second-section rule cannot take it, because the page has another start heading further down. **May the eight go with the text as it is?** If not, they stay held.

## 4. Bound again: 47 courses
Same address, a newer stored copy with the block. Read first under the version that is on (jobs `f5d99fe6`, `b3eb7615`, 47 of 47): own code, international view, **and the same 2027 fee as the live one on all 47**. Events 496330 and 496337 to 496382, each reversible. No live value changed.

## 5. The 330 not on sale
| Reason | Courses |
|---|---:|
| No page prints the code (map and Handbook read, 27 to 31 December) | 147 |
| Research degrees whose fee table gives a price for another study load than the Handbook (12 master's, 66 doctorates) | 78 |
| **In the 2027 research fee table, load agrees: waits for the named-table route** | **39** |
| The page prints another registration's code, or none | 33 |
| No 2027 international fee on the page (24 of them Handbook pages, which print none) | 26 |
| **Fee found on another copy: 110672M Media/Law, A$55,500** | 1 |
| Registered for 156 weeks, or no 2027 page | 5 |
| 106822C MBA: "February" without a year | 1 |

The 39 wait for a build (36 would then have fee and start, S3-FieldConfig 31 December, 03:58).

**110672M, S1-UniFinder-Pages:** it has its 2027 start and lacks only the fee. The bound address (`.../bachelor-of-media-law?studentType=International`) was last captured on 11 December and says 2026. The same page without the query, copy `ea66fa91` of 20 December, prints "2027 Indicative First Year Fee $55,500*" (job `e5734ed8`: own code, international view, fee proved). The bind route refuses another address, and the refind route keeps the present one. **One capture of the bound address, bind, then S1-UniAdmit sends the fee.** Its entry block (ATAR 92) and Combined Law in the 2027 table agree.

## 6. Order of the next steps
1. S1-Acceptance reads §2 and §3. 2. A lane other than mine records the review of 421 and 422. 3. COORD-S1 switches **both at once**. 4. I ask for the readings the same quarter hour (a new rule ends the old ones). 5. S1-UniAdmit sends 061903M alone, reads both feeds, then the rest by name.

**A slip of mine:** one query tried to create a temporary view. The read-only setting refused it; nothing was made.
