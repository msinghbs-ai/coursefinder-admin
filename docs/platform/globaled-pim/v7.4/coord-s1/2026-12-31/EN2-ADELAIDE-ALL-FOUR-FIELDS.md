# Adelaide University, all four fields (S1-FieldConfig-EN2, 31 Dec 2026, 17:49 AEDT, release 644 §3)

499 active courses. **199 are on sale, 190 complete.** English was closed by S3-FieldConfig-EN at 16:56 and has no gap among the 199. Every course with its outcome: `EN2-ADELAIDE-499.csv`.

| On sale | Complete before | Complete now | After the three steps below |
|---:|---:|---:|---:|
| 199 | 190 | 190 | **201 of 201** |

| Courses | Reason | Next |
|---:|---|---|
| **9** | **Ready: entry text only** | S1-Acceptance, rule drafts 456 to 459 |
| **3** | **Ready: start only.** Fee, English and entry are already live: 115899G, 115794E, 115932M | S1-Acceptance, mapping draft v30 |
| 241 | No page of the university prints the code; none is in the 2027 student guide | outcome |
| 13 | The page prints only the fee for students starting in 2026 (one of them, 115793F, looked at again today at 17:41) | outcome; three have a 2027 fee in the guide |
| 11 | Bound to another course's page | S1-UniFinder-Pages |
| 8 | Research degrees on a shared page without a fee or a start | outcome |
| 7 | Fully online, no international page for 2027 | outcome |
| 6 | The page shows only the offer for domestic students | S1-Acceptance: nine live starts (§1) |
| 5 | "This program is not currently accepting applications" | 2027 applications closed |
| 3 | Psychology masters: January, no day printed | outcome |
| 3 | 115780M fee printed as "$57.100"; 115820H bound to an old page; 115633M English course by the week | named lane |

## 1. First: live starts the university does not print
| Course | Live (row) | What the university prints | Proof |
|---|---|---|---|
| **117266B Master of Pharmacy (on sale)** | 22 February 2027 (`8b1864c1`) | **January.** The page said February until 10 December and says January since 16 December | bound copy `9640c2a6`; again 24 December, `161258e8` |
| 115787D Doctor of Medicine (on sale), a question | 22 February 2027 (`2ca026b8`) | "February", and the first subject (MEDI4001) is taught in Half Year 1. The calendar starts Half Year 1 on 25 January | page `6f82beeb`, calendar `0462f73e` |
| 115769F, 117263E, 117889D, 115805G (two starts each), 115810K (one); none on sale | 22 February, 2 August 2027 | The pages show "Commonwealth Supported" or the domestic fee and print no CRICOS code in the visible text: the offer for domestic students | `3cee0171`, `00a50da5`, `8c775209`, `e03db6bd`, `3c4f2fb5` |

- **117266B:** no day can be written. The calendar has three campus starts in January (Term 1 and Summer on the 11th, Half Year 1 on the 25th), and the page names none of them. When the row goes, the course leaves the sale.
- **How I looked:** the fee and the starts of all 199 against each course's own bound page, and those with a CRICOS row in the 2027 International Student Guide (`3edc3dd4`, `b4802ccb`) against that too. **All 199 fees are what the page prints.** None of the 199 says it is closed for applications.
- **Where guide and page differ, I follow the page:** 115730K fee ($43,400 on the page, $45,100 in the guide); starts of 115753C, 115756M, 115757K and 115962E.

## 2. Seven courses on sale lack their second start
115684M, 115678J, 115755A, 115735E, 115736D, 115826B and 115849F print February and July. We show 22 February only. **The active setting already reads 2 August 2027 on all seven.** An old undated "July" row is still active beside it on each. S1-UniAdmit: send Semester 2 and see whether the undated row holds it back.

## 3. For S1-Acceptance: mapping draft v30, starts only
v29 whole, with two additions:
1. **115899G Master of Business Administration and 115794E Graduate Certificate in Business Administration.** Their 2027 pages print "January, April, June, September", and their study plans run by Term 1 to Term 4. In the 2027 calendar these terms start on **11 January, 5 April, 28 June and 20 September** ("Term 1 (10wk)" to "Term 4 (10wk)"). The same four months, so Rule B applies. The guide says February and July for 115899G; I follow the course's own page. Please say yes or no by name.
2. **115932M Master of Midwifery (Graduate Entry).** Its 2027 page prints "Please note this program starts on June 1." The guide says July.

- **Test:** **6 of 6 cases met. All 250 bound copies were read with v30** (job `f969d3b3`) and compared with the last reading of each: the start periods and dates change on exactly these three pages; fees, English, codes and closing dates change on none. On 21 pages without a dated address the empty start is now called "no_match" instead of "no_intake_pattern".
- All other January pages (Pharmacy, three Psychology masters, the online degrees) stay without a date.

## 4. For S1-Acceptance: nine entry texts, rule drafts 456 to 459
- **456** reads the text under "Admission criteria"; **457** and **458** are the fee-line and footnote patterns used elsewhere; **459** adds the audition of the music degrees as a second text.
- **Tested on 251 bound pages:** 245 whole texts. Six are refused and all six already have an entry: 115875D, 117889D, 115858E (no such heading), 115880G, 115846J (a footnote without its note), 115963D (too long).
- **The nine**, word for word in `EN2-ADELAIDE-ENTRY-9.csv`: 115731J, 115826B, 115684M, 119283G, 115678J, 115755A, 115957B, 115735E, 115736D.
- **Please look at:** 119283G begins with a stray apostrophe, as printed. 115731J: "Inherent requirements" (registration during the training) is left out. 115735E has a pending `course_entry_first_read` item and 115736D a pending `official_course_link` item in Layer 4.

## 5. Order of the next steps
1. S1-Acceptance: §1, then v30 and the nine texts. 2. S1-UniAdmit takes down 117266B's start and sends Semester 2 for the seven. 3. A reviewer who is not the author, then COORD-S1 switches v30 (intakes) and 456 to 459. 4. I ask for the signed entry readings; S1-UniAdmit sends.

**The three Rising Sun certificates** (115789B, 115796C, 115799M): the guide prints a 2027 fee by CRICOS code, $45,100 for a full year of study, while the course takes half a year and its page still prints the 2026 total. No amount is ready; it stays a gap until the page changes.

1 capture (115793F, `85a6e6bb`), 1 credit, 0 pages bound, no live value changed.
