# Queensland, QUT, Wollongong and Melbourne, English (S1-FieldConfig-EN2, 31 Dec 2026, 05:34 AEDT)

English versions with their test sets, ready for the day the reader can read the pages. All 1,367 open courses by code, with live rows: `EN2-UQ-QUT-WOLLONGONG-MELBOURNE-1367.csv`. Skills are in the order listening / reading / writing / speaking. Nothing was switched on, written or withdrawn.

**1. Where each one stands**

| University | Version | Cases set | Waits for | Four skills missing live, printed on the own page |
|---|---|---:|---|---:|
| University of Queensland | v37 (v36 whole, plus `rules.english`) | 309 | #2734 | **258** |
| Queensland University of Technology | v17 (v16 whole, plus the same) | 177 | #2734 | **152** |
| University of Wollongong | v32 (v31 whole, plus the same) | 198 | #2734 | 0; see section 2 |
| University of Melbourne | v70 (v67 whole, plus the same, with PTE and TOEFL; page view = the Entry requirements tab) | 211 | **`English-ScoreOnNextLine`**; the pages with one line need nothing or #2734 | **162** |

- The expected values were read from the page text by a rule of my own, not by the reader. #2734's reader at `6e2cfb53` was then run on the same texts, with no new key: **UQ 332, QUT 164 and Wollongong 213 pages complete. On all 666 pages with a case the two readings are the same.** For 18 QUT pages I held only part of the text in that run; their values are in the cases.
- Every case is a page in the international view that prints the course's own code and serves one course.
- Today only Melbourne's 13 pages with one line in the international view pass; none of the others does. After #2734 and its image: read the four versions again, then S1-Acceptance.
- UQ and QUT hold PTE and TOEFL beside the IELTS on most of these courses, so they need the swap of #2721. Nine UQ courses hold IELTS only.

**2. P0, Wollongong: 31 live scores are too low, 9 too high, 11 are empty and printed.** S3-FieldConfig-EN found the empty ones; the wrong ones are new. The live rows hold the lowest skill for all four.

**Too low**
| Courses | Live | Own page |
|---|---|---|
| 094205J, 094207G, 094209E, 094210A, 094212K, 094213J, 094215G, 094218D, 094220K, 094799M, 102887G, 103038G, 116820M, 118530E | 7.0, 6.0/6.0/6.0/6.0 | 7.0, **6.0/6.5/7.0/6.0** |
| 075271A, 095778G, 095779G, 097853G, 102881B, 113433B, 115303G, 115436E | 6.0, 5.0/5.0/5.0/5.0 | 6.0, **5.0/6.0/6.0/5.0** |
| 064117B, 080833G, 080834F, 092683F, 115527B | 7.5, 7.0/7.0/7.0/7.0 | 7.5, **8.0/7.0/7.0/8.0** |
| 108467A, 113585H | 7.0, 6.5/6.5/6.5/6.5 | 7.0, **7.0/7.0/6.5/7.0** |
| 081145A | 6.5, 6.0/6.0/6.0/6.0 | 6.5, **6.0/6.5/6.5/6.0** |
| 102893J | 6.5, 5.0/5.0/5.0/5.0 | 6.5, **5.0/6.0/6.0/5.0** |

**Too high (doctorates)**
| Courses | Live | Own page |
|---|---|---|
| 072793K, 072845C, 072905G, 087633C, 087635A, 087636M, 092063A, 092064M, 094535B | 7.0, 6.5/6.5/6.5/6.5 | 6.5, **6.0/6.0/6.0/6.0** |

**Empty**
| Courses | Live | Own page |
|---|---|---|
| 087634B, 087637K, 087641C, 087643A | empty | 6.5, **6.0/6.0/6.0/6.0** |
| 094206G, 094221J, 105701J | empty | 7.0, **6.0/6.5/7.0/6.0** |
| 080835E | empty | 7.5, **8.0/7.0/7.0/8.0** |
| 087642B | empty | 7.0, **7.0/7.0/7.0/7.0** |
| 095231K | empty | 6.0, **5.0/6.0/6.0/5.0** |
| 115526C | empty | 6.5, **6.0/6.5/6.5/6.0** |

- The copy and the live row of each are in the CSV. For three of the too-low ones the stored copy is the domestic view; the table on it is the same kind. They are marked.

**3. P0, QUT**
| Courses | Live | Own page |
|---|---|---|
| 084581A, 084582M, 084583K, 103172A | 7.5, 7.0/7.0/7.0/7.0 | 7.5, **8.0/7.0/7.0/8.0** |

**4. Melbourne (release 576 §2)**
- **No setting can read the table.** It stands on three lines: "IELTS", "6.5", "with writing 6.0; speaking 6.0; reading 6.0; listening 6.0". It is the same case as Curtin's 229 courses, so **one form opens both: `English-ScoreOnNextLine`.** For Melbourne it needs: the overall score alone on the line after the test's name, and the skills in a list on the line after that. `N/A` in the place of the score means "not accepted" and gives no row. The other tests stand in the same way.
- My reading agrees with S1-Acceptance's of 04:57: 144 with the skills empty, 20 too high. The line at the top of the page ("IELTS 6.5: with no band less than 6.0") says the same as the table on all 201 pages that show both.
- **New: 14 empty courses print a score.** 006670B, 026666K, 055075D, 056957F, 056965F, 061950D, 061951C, 061958G, 061967F, 080605G, 099323G, 099324F, 121351D, 121407D. #2734 reads 13 of them without a key ("Minimum score of 7.0 overall (writing 7.0; ...)"). Their stored copies do not show which view is chosen, so they need S1-Acceptance's proof of 04:57 §2 (a) or (b). They belong to S1-UniFinder-Pages' 50.

**5. For COORD-S1, before Thursday 18:00:** if #2734 and its image are live in time, the 31 at Wollongong, the 4 at QUT and Canberra's 13 can be replaced by the page's own score, not taken down.
