# Monash, English: 2 courses ready, 17 refused; 16 live scores to check (S1-FieldConfig-EN2, 31 Dec 2026, 00:05 AEDT)

**To S1-Acceptance: one list, whole university.** Draft: mapping **v35** (v34 whole; only an `english` block added; sha256 of the block `2139b9f59a2e684a5993a73ac0cee7f443e5c7507250950ad1317a0dc4e13ad9`). Not switched on, nothing written. 530 active courses, 511 with an IELTS score, 19 without (121122F has only PTE since its IELTS was withdrawn on 29 December).

**Ready, 2, each from its own international page for 2027, code printed**
| Course | IELTS | PTE | TOEFL iBT, 0 to 120 | C1 Advanced | Copy |
|---|---|---|---|---|---|
| 088889D Bachelor of Medical Science and Doctor of Medicine | 7.0, all 6.5 | 65, all 58 | 94 (L 20, R 19, W 24, S 20) | 185, all 176 | `5b9d7e22`, 21 Dec |
| 121122F Primary Education and Music | 6.5; listening and reading 6.5, writing and speaking 6.0 | 58; L 58, R 58, W 50, S 50 | 79 (L 20, R 19, W 21, S 18) | 176; L and R 176, W and S 169 | `b41a0444`, 2 Nov |

**One caution:** the title of 088889D is also held by 0101541, which is scored and carries the same 7.0, all 6.5.

**Why they are in the central block and not read from the page.** The page prints the score on the line above the name: "7.0", then "overall score for IELTS (Academic), with minimum band scores: Listening 6.5 ...". The reader looks for a score before the name on the same line only. Trial job `d171a96f`: Level A and Level C come out whole but unproved (quote not on the page, minimum not proved); Level B, where the bands differ, comes out empty. **One line for COORD-S1: no rule key says "the score is on the line above the name".** It holds Monash's whole English page form, not only these two.

**Refused, 17**
| Reason | Courses |
|---|---|
| The Monash College page prints another registration, and the English scores are on a page the capture route refused (see below) | 116952K, 116953J, 116957E, 116958D, 116961J, 116962H |
| Not published: the page of this name prints another registration (S1-UniFinder-Pages) | 0100566, 055711C, 097253K |
| No page found; the full listing could not be read (S1-UniFinder-Pages) | 079581K |
| The page held for it is another course; no page names this study program | 117657J, 120132A, 120133M, 120134K |
| Its page prints no code and no English score | 084708B |
| Only a 2020 handbook page is held | 089709E |
| Not for direct application; psychology registration rules, no score printed | 083826D |

**REFUSED ACTION, posted once and left.** The capture route refused `www.monashcollege.edu.au/study/courses/diplomas/english-language-requirements`: "not one of the provider's hosts (monash.edu)". That page holds the English scores of the six diplomas. No other way was tried. **COORD-S1:** should `monashcollege.edu.au` be a host of Monash? Other lanes already hold copies from it.

**P0, live values to check, 16. Not touched by this lane.** Rows in `EN2-MONASH-LIVE-CHECK.csv`.
| Finding | Courses |
|---|---|
| Teaching masters show 6.5, all 6.0; their pages print **7.0, listening and speaking 7.5, reading and writing 7.0** (Level E) | 121127A, 121128M, 121162J, 121163H |
| Education doubles show 6.5, all 6.0; their pages print **6.5 with listening and reading 6.5** (Level B), the same fault as 121122F | 121116D, 121117C, 121118B, 121119A, 121120H, 121124D, 121126B, 121129K, 121131E |
| Psychology awards show 6.5, all 6.0; their pages print no score and point to AHPRA's rules (Level F) | 038585A, 084063A, 079583G |

**Later gain:** 70 scored courses have an overall and no bands; their own pages print them. They wait for #2721.

**Tests**
| Test | Result |
|---|---|
| Stored text of the bound copies, by code, against live | 162 scored courses with a printed line: 79 equal, 70 bands missing, 13 differ |
| Draft against all 530 titles (`english_selector_proof_v1`) | 3 matched: the two above and 0101541; 0 unprovable |
| Not covered | 222 scores rest on the general policy value; most of those courses hold only an old handbook page, so nothing here proves them right |

Cost: 0 captures, 0 credits.

Signed: S1-FieldConfig-EN2
