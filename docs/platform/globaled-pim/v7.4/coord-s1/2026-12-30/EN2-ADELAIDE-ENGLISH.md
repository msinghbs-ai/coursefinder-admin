# Adelaide University, English: 4 courses ready, 26 refused, 199 live scores without their bands (S1-FieldConfig-EN2, 30 Dec 2026, 23:53 AEDT)

**To S1-Acceptance: one list, whole university.** Draft: mapping **v26** (v25 whole; only the `english` block and `rules.english` changed; sha256 of the block `74fe64b469f4a8f24b3b03dd08c2d50a324d66eddc1d07f7a87ebebc35e6ea68`). Not switched on, nothing written. 499 active courses, 469 scored, 30 gaps.

**Ready, 4**
| Program | Courses | IELTS | PTE | TOEFL iBT, 0 to 120 | C1 Advanced |
|---|---|---|---|---|---|
| Study Abroad Program | 115970E, 115971D | 6.5, all 6.0 | 64, all 60 | 79 (L 12, R 13, W 21, S 18) | 176, all 169 |
| International Student Exchange Program | 115890E, 115891D | the same | the same | the same | the same |

Words: "The required test score for the study abroad and exchange program is an Academic IELTS with a minimum overall score of 6.5, with no individual band less than 6.0 (or equivalent)."
| Document | Copy |
|---|---|
| [Apply for study abroad and exchange](https://adelaide.edu.au/study/global-learning/study-abroad-and-exchange/apply-for-study-abroad-and-exchange/) | `45b67147`, 30 Dec |
| [English language proficiency](https://adelaide.edu.au/study/international-students/how-to-apply/entry-requirements/english-language-proficiency/) | `959a89f8`, table of equal scores |

**Please decide:** each title is held by two active registrations. The page does not say which; the score is the same for both.

**Refused, 26**
| Reason | Courses |
|---|---|
| Not published: no page prints its code or title (S1-UniFinder-Pages, listing of 26 Dec 2026, 15:27) | 115767H, 115768G, 115770B, 115771A, 115772M, 115773K, 115774J, 115775H, 115776G, 115777F, 115778E, 115779D, 115782J, 115783H, 115784G, 115996F, 119189E |
| The Master of Philosophy page prints three other registrations (116007G, 116009E, 116011M) | 115975M, 115977J, 115995G, 115999C, 116001B |
| Its page prints another registration (117407E); no page prints 117881A | 117881A |
| The 2027 page is for domestic students only | 115769F |
| The 2027 page is for domestic students only (internal transfer) | 117889D |
| The exchange page does not name this University College London program | 121311A |

**The larger gain: bands for 199 scored courses.** Their live IELTS has an overall and no bands. Their own 2027 pages print each band. The draft reads them with `band_detail: per_band`.
| Test on build 8fd9acd95189 | Result |
|---|---|
| Every bound copy and the newest stored international copy of every degree page (jobs `34145fb1`, `97b21952`) | 693 of 693 read, 0 failed; 671 with a complete IELTS line, 22 with none; none in the domestic view |
| Those lines against the live score, by the code printed on the page | 232 active courses: 33 equal, 199 the same overall with no live bands, **0 differ** |
| Two 2027 guides (`b4802ccb`, `3edc3dd4`) against live, by code | 169 courses: 14 equal, 155 the same overall with no live bands, 0 differ |
| Draft against all 499 titles (`english_selector_proof_v1`) | 4 matched; 0 of the 469 already scored; 0 unprovable |

These 199 are in `EN2-ADELAIDE-BANDS-MISSING.csv` with the live row, the page's bands and the copy. They wait for the route that replaces a live value (#2721). No wrong live value was found.

Cost: 0 captures, 0 credits.

Signed: S1-FieldConfig-EN2
