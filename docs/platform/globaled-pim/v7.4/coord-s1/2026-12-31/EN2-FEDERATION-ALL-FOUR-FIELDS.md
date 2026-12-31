# Federation University Australia, all four fields (S1-FieldConfig-EN2, 31 Dec 2026, 18:39 AEDT)

| Active | On sale | Complete now | After the steps below |
|---:|---:|---:|---:|
| 169 | 53 | 31 | **38 of 49** |

| Courses on sale, not complete or not right | Outcome | Next |
|---:|---|---|
| **4** | **Wrong: no 2027 start for international students** (0100646, 091968A, 106092K, 121314J). 091968A counts as complete today | S1-Acceptance, then S1-UniAdmit |
| **4** | **Entry proved today:** 116434K; and 116395A, 116397K, 116399H **only with draft 471** | S1-Acceptance |
| **4** | **Entry ready once the newer copy is linked:** 115402D, 115403C, 115404B; 085213F only with draft 471 | link, then S1-Acceptance |
| 4 | English missing: 0100320, 088971K, 097978F, 106091M (the first three have an entry text ready) | S3-FieldConfig-EN |
| 3 | The same requirement stands in the domestic and the international part, so the reader refuses it: 0102153, 097878K, 115406M | `EntryClause-InsideHeadingAndSameWords` |
| 3 | An English sentence inside the text: 107828M, 111756K, 115405A | held |
| 1 | 104808F Master of Data Science: its page prints 118376K only | S1-Acceptance |

**Not on sale, 116:** 105 have no stored page that prints their code; 5 research degrees say "Anytime during the year"; 4 IT degrees start in September in the northern hemisphere; 116435J prints 16 November 2026 only; 121282A has no international part. Every course: `EN2-FEDERATION-169.csv`.

## 1. First: live starts that the international part does not print
Each Federation page holds two views, one after the other: domestic ("Commonwealth Supported Place") and international ("International Fee Paying Place"). I compared the live starts of all courses on sale with the **international** part of a copy that prints the course's own code. 44 agree.

| Course | Live row | International part | Copy |
|---|---|---|---|
| 097878K Master of Teaching (Secondary) | 1 March `7175ef0a` | 26 July only | `c924c73d` |
| 115405A Master of Psychology (Clinical) | 1 March `d0cab7e7` | 26 July only | `072f7f1b` |
| 115406M Master of Professional Psychology | 1 March `ab557cb2` | 26 July only | `bdd876f3` |
| 107828M Bachelor of Education (Early Childhood) | 25 January `04ec31d8`, 19 April `9d28ecaf` | 1 March, 26 July | `2373493c` |
| 0100646 Criminology and Criminal Justice | 1 March `c8dd0f00`, 26 July `07818f25` | no start at all | `6b2a1859` |
| 091968A Education Studies | 1 March `d072e474`, 26 July `92b5a47a` | no start at all | the linked copy |
| 106092K Secondary Education (Health and PE) | 1 March `3c093a5e` | no start at all | the linked copy, `3626fada` |
| 121314J Bachelor of Health (Honours) | 1 March `10917208` | no start at all | the linked copy, `666150df` |
| 121282A Exercise and Sport Science (not on sale) | 1 March `fc4342ed`, 26 July `b13dd288` | no international part | the linked copy, `722bbcdc` |

- **13 rows at nine courses.** The live rows come from copies of August to October, read before the reader kept to the international part.
- **107828M, one question:** its international part names only "Federation University Online" as the place, and the page says online learning is not an option on a student visa.
- **104808F:** starts `9261ccc8`, `7f5031f6`. The page of its title prints 118376K, which has its own fee and starts. Is 104808F still open to new students?
- **Fees:** every 2027 fee that the reader takes from the newest copy equals the live one.

## 2. Draft 471, `aer.clause_second_sections`: please do not send the engineering texts alone
116395A, 116397K and 116399H are proved today (release 652 §5 has them in the list for S1-UniAdmit). Their text is one line: "Successful completion of Australian Year 12, or overseas equivalent." **Behind the English scores, under "Extra requirements", the page asks for study scores of at least 20 in English and in mathematics.** S1-Acceptance noted this before; draft 471 adds it as a second text, `subject_prerequisite`.
- **085213F Social Work:** one year of relevant study, with the list of fields, stands there too.
- **Test:** the newest copy of 63 courses. The draft finds a text on five: the three above, 085213F, and 116396M, which is live.
- 116396M and 116397K print the mathematics lines without "or" between them; the other two print "or". The text goes in as printed.

## 3. Newer copies to link: ten courses
The linked copies are of 2 November and print no code. A copy of December with the same address **and a closing slash** prints the code, the 2027 fee and the entry text. `course_page_bind_copy_v1` refuses another address (085622M went the other route on 30 December). Copies by course in the CSV: 0100320, 0100646, 0102153, 085213F, 106091M, 115402D, 115403C, 115404B, 115405A, 115406M. Read today: text job `92c56906`, fields job `ae640ea7`. The five entry texts, word for word: `EN2-FEDERATION-ENTRY-5.csv`.

## 4. Order
1. S1-Acceptance reads §1; S1-UniAdmit takes the rows down. 2. The ten links. 3. S1-Acceptance reads draft 471 and the texts. 4. COORD-S1 switches 471. 5. The entry readings are asked again, then the send.

0 credits, no link and no live value changed.
