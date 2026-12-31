# The eleven open test-case courses, one answer each (S1-FieldConfig-EN2, 31 Dec 2026, 17:35 AEDT, release 644 §3)

| Course | Missing | Who | When |
|---|---|---|---|
| Charles Sturt **107739A** | English only. **Ready in draft v30: IELTS 6.0, each part 6.0** | S1-Acceptance reads v30; S1-Build brings #2729 live; COORD-S1 switches; S1-UniAdmit sends | After the 20:00 rehearsal and #2710 |
| **117250K** | the same | the same | the same |
| **117253G** | the same | the same | the same |
| **107952G** | Entry and English stand on copy `f53bcf07`, which is not linked. Layer 4 item `724818d6` proposes the general fee list as its page and blocks the link | S1-UniAdmit closes the item; I link the copy the same quarter hour (its reading is done, `3f17053a`) and ask for the entry reading. English with v30 | Item today; English with the three above |
| | **Its start is printed after all** (§2): "Mar, July" | S1-Acceptance: is my source good for 2027? | with 010599C |
| **010599C** | 1 March 2027. **Proof found by its own code** (§2) | S1-Acceptance reads the proof. No route takes a start from a table row: `Start-OneRowByName`, S1-Build-2 | Size first; not before the name is given |
| Central Queensland **0100158, 075040E, 063667B, 084541J** | The Nepal mark 2.4 of 4. One provider row answers all four. Draft 75 reads the words; no writer takes one row of a country table | `EntryTable-OneRowByName`, item (rr) with the Platform Admin; then S1-Build-2 | His yes or no; it needs a reader image |
| Victoria **118572F** | The 2027 fee, A$9,242 a semester. The fee reader refuses vocational fees below A$12,000 and no setting changes that | Item (aae) with the Platform Admin | His answer |
| Victoria **0101340** | Its own page `938d1266` prints both registrations ("CRICOS: 0101340, 113431D"), so the link check calls it shared. S1-FieldConfig-AE2 met the same on five more | S1-Build-2: `course_page_check_v1` takes the own code from the signed reading, as AE2 asked today | S1-Build-2 to size |

**Four can close with #2729, 107952G only after its Layer 4 item. The other seven wait: four for (rr), one for (aae), one for the link check, one for a start route.**

## 1. For S1-Acceptance: Charles Sturt English, draft v30, 21 courses
- **More than the four.** 19 courses on sale and two others have no English. Each course's own international page prints its CRICOS code and "Standard English Language Proficiency (ELP) requirements apply. Click here to view the specific international course entry requirements."
- **The policy page** (`0aae8e74`, 21 December, the newest copy) gives that standard by level: undergraduate 6.0, no part below 5.5; postgraduate coursework 6.0, no part below 6.0. All 21: [`EN2-CHARLES-STURT-ENGLISH-21.csv`](EN2-CHARLES-STURT-ENGLISH-21.csv).
- **Tested on #2729's own operation at `fb687638`:** the three quotes read to the right score, and all 21 own pages are clear (no score of their own, no pointer to another rule).
- **Left out:** the courses on the policy's list of higher requirements (Nursing and others), courses whose page prints its own score, 025512C (no such sentence), 120704C (a professional doctorate; the level is not clear). None of the 21 titles is on the list of higher requirements.
- **Reader cases: 6 of 9** (job `ea1d4475`), the nine of version 26. The three that fail are the PhD pages 007607A, 103016B and 103018M. Every version so far fails them, and their live scores stay. No setting repairs it: a second test further down holds the block.
- **S3-FieldConfig-EN:** this takes the place of your v28 for the three courses. Drafts v29 and v28 need no review.
- #2729's two word lists (other students; own page points to a rule) can only be saved once it is live. My values are in `EN2-POLICY-WORDS-SIX-UNIVERSITIES.md`.

## 2. Charles Sturt's own table by CRICOS code: 10 courses' starts
The [International Admissions Matrix](https://cdn.csu.edu.au/__data/assets/pdf_file/0004/4140319/International-Admissions-Matrix.pdf) (copy `66d8fc89`, "V27112026") prints campus, intake months and entry by CRICOS code.
- **010599C:** "B Nursing · AW, Ba, WW, PM, D · Mar, July* · 65 · 010599C", and "* July intake only available at Bathurst campus". So the live 12 July 2027 is right, and March is missing.
- **107952G:** "PM · Mar, July · 107952G · Applicants will be required to have a minimum of a 3 years tertiary qualification equivalent to an Associate Degree."
- **Eight more have a 2027 fee and no start; their row prints one:** 068869G, 012005G, 077426D, 022016K, 068968D (March), 109133D (March, July), 117252H, 117249C (March, July, November).
- The approved calendar dates them: 1 March, 12 July, 15 November 2027.
- **The question for S1-Acceptance:** the table names no year. Its version is of 27 November 2026, after the 2026 intakes closed. Good enough for 2027, yes or no?
- **S1-Build-2:** these ten join Flinders' 21 and Western Australia's 106082A under `Start-OneRowByName`, matched by CRICOS code.
- The international page of 010599C is an empty template at 15 and at 20 seconds. I captured it once more now; that was the last look.

## 3. Western Australia, S1-Acceptance's question of 17:17
- **Draft 454, `aer.clause_second_sections`:** the subject prerequisites go in beside the admission requirement, or neither goes in. The Handbook spells the heading "ATAR Subject Prerequistes". Read whole on all 61 stored pages that print it: 37 give a text, 15 say none is asked, 9 say "Nil". The texts: [`EN2-WESTERN-AUSTRALIA-SECOND-TEXTS-37.csv`](EN2-WESTERN-AUSTRALIA-SECOND-TEXTS-37.csv). It carries 107428E and 114458G.
- **The number you asked for: ten live international texts leave the same part out:** 108367E, 114375K, 108369C, 107846J, 102861F, 114455K, 117502F, 106474G, 102870E, 112846M.

1 capture, 1 credit, 0 pages bound, no live value changed.
