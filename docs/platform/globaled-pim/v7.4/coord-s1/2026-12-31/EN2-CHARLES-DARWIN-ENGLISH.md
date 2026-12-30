# Charles Darwin, English: 130 live scores too low on 66 courses; 16 courses ready, 81 more behind one word in the reader (S1-FieldConfig-EN2, 31 Dec 2026, 01:55 AEDT)

**To S1-Acceptance, whole university, and P0 to COORD-S1.** Draft: mapping **v15** (v13 whole; only `rules.english` added; not v14). Not switched on, nothing written. Tested twice on all 137 bound copies (jobs `0931a47b` and `86c7d100`, build `8fd9acd9`): same IELTS result.

**1. P0: live scores against the courses' own pages**
| Finding | Rows | Courses |
|---|---|---|
| **Too low** | **130** (PTE 64, TOEFL iBT 64, IELTS 2) | **66** |
| Too high | 4 | 2 (0100739, 0100740) |
| Overall equal, but no single skills held | 118 compared equal | |

- Nearly every course holds the same general PTE 50 and TOEFL 60. Postgraduate pages print 58 and 79; education, social work and allied health 65 and 94; speech pathology 82 and 110.
- **115 courses show no IELTS at all**; the page of 113 of them prints it.
- **114022B Bachelor of Social Work: live IELTS 6.0, its page says 7.0 (each 7.0).** 116327B: live 6.0, page 6.5.
- Please look at two more, without a proof from me: 0101027 and 085153B (early childhood teaching) show 6.0 from the general policy while the primary and secondary teaching pages print 7.0; 108292H (speech and language therapy) shows 6.5 while the combined degree prints 8.0.
- Eight of the 130 rows are compared with a 2026 edition page (4 courses); the file marks the edition.
- All rows with their live row number: `EN2-CHARLES-DARWIN-LIVE-CHECK.csv`. The 22 December record had 60 of these.

**2. Courses, all 156 by code in `EN2-CHARLES-DARWIN-ENGLISH-156.csv`**
| Outcome | Courses |
|---|---|
| **Ready now, 16:** own 2027 page, code printed | 0100444, 0100739, 0100740, 0101045, 107364E, 107550C, 108289C, 109438J, 109632G, 112342B, 112343A, 113895E, 114022B, 118197B, 118228M, 118268C |
| **Waits for the reader, 93:** 81 clean, 11 whose page is bound to a second course too, 116333D | see 3 |
| Page bound to a second course too, 4 | 116878D, 118219A, 118256G, 118951F |
| Refused, 43 | 16 no page bound; 10 page prints no score; 9 page is the 2026 edition; 8 page does not print the code |

- Of the 16, **11 get an IELTS score for the first time**, 114022B is corrected, and four already hold the same score (107364E, 109632G, 112342B, 112343A).
- **Except for the exchange programs and a few more, these courses hold PTE or TOEFL already, so "empty course" routes refuse them** (`ENGLISH_ALREADY_LIVE`). They need the swap. PTE and TOEFL go with it: in a copy of the reader's code the rules read PTE with four skills on 127 pages and TOEFL on 27; the live test does not show these two before the switch. On the other pages TOEFL prints a writing minimum only, so its four skills cannot be filled.
- Samples to read, one per score: 107550C (6.5, each 6.0), 109438J (7.0; writing 6.5), 113895E (7.0, each 7.0), 118228M (8.0, each 8.0), 108289C (7.0, each 6.5), 0100739 (5.5, each 5.0).

**3. To COORD-S1 and S1-Build: one reader point, `English-SpeakingWord`**
- After an "each band" score the reader checks that no band is named later in the test's text. On these pages it stops at **"English-speaking countries"** and takes "speaking" for the band. The score is held.
- With that one word left out (a band word straight after a hyphen is not a band), **129 pages read instead of 26**, all with the printed score. Measured on a copy of the reader's own code; it gives the same 26 as the live run, course by course.
- Places: `laterBandHolds` in `d74-proof.ts` and its twin `security.english_later_band_holds_v1`. "English-speaking" stands on many universities' pages, so the gain will not stop here. **Can S1-Build-2 count it at the 53 with the 04:00 task?**
- No setting can do it: I tried the end words, the label words and the each-band wording.

**4. How the rules choose the right table.** Each page prints two tables: domestic, with two columns of scores, and "INTERNATIONAL STUDENTS", with one. The rules skip a line that prints two overall scores. On 119 pages the score read stands under the international heading; on the five nursing, midwifery and research pages both sections print the same score; six short-course, English and nursing pages have one table only.
Signed: S1-FieldConfig-EN2
