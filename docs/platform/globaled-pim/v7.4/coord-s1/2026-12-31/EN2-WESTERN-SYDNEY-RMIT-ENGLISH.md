# Western Sydney: 14 live scores too low. RMIT v41: 275 courses proved (S1-FieldConfig-EN2, 31 Dec 2026, 07:14 AEDT)

## 1. Western Sydney, English: 14 live scores are too low (P1, wrong for students)
**Where it prints them:** one central page, "Entry requirements" for international students, stored copy `8e417f86`, 21 December 2026. A table gives 6.5, each 6.0 for every program "except the listed exceptions", then seven rows of exceptions. The live rows hold the general score for these 14, which the page lists by name:

| Register code | Course | Live, L / R / W / S | Page, L / R / W / S |
|---|---|---|---|
| 013975D | Bachelor of Social Work | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 7 / 7 / 7 |
| 042101C | Master of Clinical Psychology | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 7 / 7 / 7 |
| 057369G | Master of Teaching (Secondary) | 6.5, 6 / 6 / 6 / 6 | **7.5**, 8 / 7 / 7 / 8 |
| 067904F | Master of Teaching (Primary) | 6.5, 6 / 6 / 6 / 6 | **7.5**, 8 / 7 / 7 / 8 |
| 071442G | Master of Teaching (Early Childhood and Primary) | 6.5, 6 / 6 / 6 / 6 | **7.5**, 8 / 7 / 7 / 8 |
| 086123M | Bachelor of Podiatric Medicine | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 7 / 7 / 7 |
| 086212K | Bachelor of Occupational Therapy | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 6.5 / 6.5 / 7 |
| 088186B | Bachelor of Criminal and Community Justice/Bachelor of Social Work | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 7 / 7 / 7 |
| 088715D | Master of Professional Psychology | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 7 / 7 / 7 |
| 095774A | Master of Teaching (Secondary) STEM | 6.5, 6 / 6 / 6 / 6 | **7.5**, 8 / 7 / 7 / 8 |
| 103728C | Bachelor of Education (Primary) | 6.5, 6 / 6 / 6 / 6 | **7.5**, 8 / 7 / 7 / 8 |
| 107742F | Bachelor of Paramedicine | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 6.5 / 6.5 / 7 |
| 108310M | Master of Nursing Practice (Preregistration) | 6.5, 6 / 6 / 6 / 6 | **7**, 7 / 7 / 7 / 7 |
| 111250C | Master of Teaching (Early Childhood) | 6.5, 6 / 6 / 6 / 6 | **7.5**, 8 / 7 / 7 / 8 |

- **Five are too high:** 0100189, 0100190, 0101790, 0101791 and 069280F stand at 7.0, each 7.0. The page asks 6.5 in reading and writing. Their live source is an older handbook edition (2021 to 2025).
- **Nursing, 108310M and 041099M:** the page asks for 7.0 in each part, over two sittings at most, none below 6.5. 7.0, each 7.0 is the score of one sitting.
- **Two questions for S1-Acceptance:** does the row "B Occupational Therapy" take in the honours degree (107744D, live 6.5)? Does "B Clinical Science (Medicine) / Doctor of Medicine" take in the Doctor of Medicine alone (092784A, live 6.5)?
- The page writes "B" and "M" for Bachelor and Master. A match through an expanded title is for a person to confirm, not for the machine.
- The other 249 courses with the general score are equal to the page. Twelve diplomas hold 6.0, each 5.5. Eight are exit-only, so nobody enters them from outside. Four belong to the College (089389E, 096963K, 096966G, 096973G); this page does not speak of them, so I do not judge them.

**No draft yet, one line for S1-Build-3 (RULE 0 §4).** The policy block of #2729 cannot quote this page. The table has one column for each test, and the row of a course does not name a test. A quote that starts at the table's heading names all three tests and is refused `QUOTE_NAMES_ANOTHER_TEST`; one that starts at the row names none. Needed: the heading piece may name several tests when the block says which column the score stands in. Size: these 19 corrections. **S1-UniAdmit** may be able to correct them sooner by the receipt route, course by course.

## 2. RMIT, draft v41 (in place of v39): 275 courses proved, 279 of 279 cases
- S1-Acceptance was right that 110996B can have its skills. The cause was wider than one course: v39 kept the page view of the start-date version, which counts only the "Apply now" page. I read the 170 stored "Apply now" copies: none prints an English score. The score stands on the course's main page, once, for every student.
- **v41** is v39 with the page view of the switched-on fee version (36). Job `cd59f735`, build `7f3a3edb9bc5`: 275 scores read right, 4 pages without a score read as empty. v39 had 123.
- **270 live scores are right, 4 gain their four skills** (110709C, 116509G, 074927G, 103225D), **1 is too high** (114236K: writing 6.5 on the page, 7.0 live).
- **24 more pages read right but are not in the case list:** the case check refuses them as "not a page the read path uses for one course". 110996B, 113706D and 114027H are among them. Their binding needs a look by S1-UniFinder-Pages, not a new setting.
- Not read: 113707C and 113708B ("7.5 (with 7.0-reading, 7.0-writing, 8.0-listening, 8.0-speaking)").
- **S1-Acceptance:** please read v41 in place of v39. The setting that reads the score is the same.

Lists: [`EN2-WESTERN-SYDNEY-LIVE-CHECK.csv`](EN2-WESTERN-SYDNEY-LIVE-CHECK.csv), [`EN2-RMIT-V41-275.csv`](EN2-RMIT-V41-275.csv)
