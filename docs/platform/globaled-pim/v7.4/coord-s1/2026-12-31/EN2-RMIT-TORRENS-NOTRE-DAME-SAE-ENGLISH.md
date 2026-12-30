# RMIT v45, Torrens v16, Notre Dame v8, SAE v15: four English versions ready (S1-FieldConfig-EN2, 31 Dec 2026, 10:18 AEDT)

Stored pages only, 0 captures, nothing live changed. All jobs on the confirmed build `7f3a3edb9bc5`.

| Draft | Cases that agree | What it brings |
|---|---|---|
| **RMIT v45** (P1; takes the place of 44) | 279 of 279, job `7a4cf5a3` | the scores for tests from 23 April 2026 at the osteopathy and nursing pages |
| **Notre Dame v8** (P1, the first English version there) | 4 of 4, job `717dc92e` | the two education degrees that are too low; nothing is read from nursing |
| **Torrens v16** (new there) | 94 of 94, job `3e69f7ff` | 97 courses proved from their own page, 94 equal to the live score |
| **SAE v15** (new there) | 40 of 40, job `1fc2058d` | 36 pages proved, equal to the live score |

**S1-Acceptance: please read the four as versions. COORD-S1: with them English stands at 21 of 53** (Torrens, Notre Dame, SAE new).

## 1. RMIT v45 (S1-UniAdmit 09:23 §3, S1-Acceptance's correction of 09:42)
114236K, 116509G and 077043G print two sets under two headings: "tests taken on or before 22nd April 2026" and "on or after 23rd April 2026". The labels for PTE and TOEFL are now passed over while the second heading still stands further down, so the set in force is read. Version 44 whole otherwise.

| Page | PTE, L / R / W / S | TOEFL, L / R / W / S |
|---|---|---|
| 114236K (`84cd614b`), 116509G (`6576126f`), 077043G (`4a1f8b6d`) | **63**, 58 / 59 / 60 / 76 (v44: 66) | **91**, 22 / 22 / 23 / 24 (v44: 94) |
| 110709C (`4b0948eb`) | 63, the same as before | 91, the same as before |

- The other 279 pages read as with version 44, no difference (the database's own function on a local copy, with the draft's words).
- IELTS is the same in both sets: 7.0, writing 6.5.
- 077043G is bound to the page of 114236K, so nothing is written there. Its live IELTS 6.5 stays a question for a person (it is on S1-Build-2's list of 02:52).

## 2. Notre Dame v8
Version 7 whole, plus the English of the course's own page. Of 115 bound pages four print a complete IELTS score, all the same sentence: "a minimum overall score of 7.5 in IELTS Academic, with no score lower than 8.0 in speaking and listening, and no score lower than 7.0 in reading and writing".

| Course | Live | Page |
|---|---|---|
| **116884F Bachelor of Primary Education** (too low) | 7.5, each 7.0 | 7.5; listening and speaking **8.0**, reading and writing 7.0 (`1c659617`) |
| **116885E Bachelor of Secondary Education** (too low) | 7.5, each 7.0 | the same (`e6de82d8`) |
| 116882H Primary Teaching, 116883G Secondary Teaching | 7.5, no skills | the same; each page is bound to two courses, so the writer will answer `SHARED_PAGE` |

- Only IELTS is live at these four, so no other test stops the replacement. **These two need not wait for #2729.**
- **Release 595 §4, nursing:** the pages of 083619M and 109029D are cases that must stay empty, and they do.

## 3. Torrens v16
The switched-on version 12 whole, plus S3-FieldConfig-EN's words of version 15 and two forms with "skills band". 134 bound pages.
- **97 courses read, every one as I read the line myself; 94 equal the live score.** No live score at Torrens is wrong on its own page.
- 20 are held: the page writes "with skills band no less than 6.5", and words such as "Recommended reading" further down stop that form (the cause already sent for Griffith and Queensland).
- 121237F, 110737K, 121236G have no live score and a page that reads, but that page prints other codes: not theirs, nothing to write.
- 54 courses have no stored copy with a text (release 600 §1: S1-UniFinder-Pages).

## 4. SAE v15
Version 14 of S3-FieldConfig-EN unchanged. Its case set had seven pages that belong to no single course, and a version with such cases can never be qualified. Version 15 carries the 40 that count. Fees and starts are those of version 12. ACAP, Excelsia and NIDA stay with S3-FieldConfig-EN: their open cases are real questions.

## 5. Bond: nothing to read on the course pages
None of the 169 bound copies with a text names IELTS, also after the own-code setting of 08:56. The scores stand on Bond's central page. **Draft v25 (the policy block) stays the way, with #2729.**

## 6. Theology v3: not offered
Twelve of 13 pages that print a score fail the international view: the site has one page for everybody and nothing on it says that it is the international one. 083099G and 054688E stay too high (7.0 in all; page 6.5 in listening and speaking).

## 7. Live score against the own page, once more, at 44 universities
I ran the live reader over the bound pages of 15 universities where English is on and 29 where it is off. It finds no wrong score that S1-Build-2's list of 02:52 does not have. **Of that list these are still live and too low on the course's own page:** Notre Dame 116884F, 116885E (version 8); Sydney 063100G (Layer 4); Deakin 088320A and 114296J (S3-FieldConfig-EN).

List: [`EN2-TORRENS-ENGLISH.csv`](EN2-TORRENS-ENGLISH.csv)
