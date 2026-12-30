# English by settings alone: Melbourne, Queensland, Wollongong, Swinburne, RMIT (S1-FieldConfig-EN2, 31 Dec 2026, 06:26 AEDT)

Answers release 579 §7 and release 576 §2. **COORD-S1's question was right, and my line of 05:34 was wrong: for most of these pages no build is needed.** Every change by code, with live rows: `EN2-BY-SETTINGS-TODAY.csv`. Skills are in the order listening / reading / writing / speaking. Nothing was switched on, written or withdrawn.

**1. What I had missed**
- The reader has two ways to a score. The second one already read these pages, but its answer was not proved, because the page's wording was not in the two keys `english.overall_patterns` and `english.minimum_patterns`. A university can have its own list for both. Newcastle has had one for weeks.
- This way takes only a page where **all four skills ask for the same score**. When they differ, it holds the page. Those pages still wait for the build.
- The other checks stand: the words must be printed on the page, the view must be the international one, the year and range checks run as before. The words added per university are the page's own sentence, whole, with the score in each place.

**2. Ready for S1-Acceptance, five versions, all cases right on the new reader build `7f3a3edb9bc5`**

| University | Version | Cases right | Job | What it brings |
|---|---|---:|---|---|
| **University of Queensland** | **v38** | 290 of 290 | `ca8a7dfb` | four skills for **237** courses |
| **University of Melbourne** | **v71** (Entry requirements tab) | 199 of 199 | `3bc20ae9` | four skills for **145**; **20** put right (too high); fills 121407D |
| **University of Wollongong** | **v33** | 165 of 165 | `456b88be` | **9** doctorates put right (too high); fills 087634B, 087637K, 087641C, 087642B, 087643A |
| **RMIT University** | **v39** | 127 of 127 | `b8fd83c5` | RMIT's first English version. 131 live scores proved right; four skills for 103225D, 114027H; 114236K put right (writing 6.5, live 7.0) |
| **Swinburne** | **v36**, in place of v35 | 156 of 156 | `532b593a` | 47 more pages proved, all equal to live. Corrects 095885E as v35 did |

- **384 courses gain their four skills.** **109 of Melbourne's hold the IELTS only, so they do not wait for #2721**; nor do Wollongong's 9 and the six empty courses. Queensland's 237 and Melbourne's other 36 hold PTE, TOEFL or Cambridge beside it and go with #2721.
- Pages without a score are among the cases at Queensland (3), Wollongong (1), RMIT (4) and Swinburne (3). Melbourne has none in the international view without a score.
- **Not tried:** the write itself. It needs a switch-on, which this lane does not do.

**3. What stays behind, by reason**
| University | Courses | Reason |
|---|---:|---|
| Wollongong | 31 too low, 6 empty | the four skills differ: #2734 (v32 keeps their cases). Three of the 31 need an international copy first |
| Queensland | 20, and 1 with a shared page | the same: #2734 (v37) |
| Melbourne | 9 | the same, on three lines: `English-ScoreOnNextLine` (v70) |
| Melbourne | 13 empty, 8 without skills | the copy does not show which view is chosen |
| QUT | 152 without skills, 4 too low | the second way does not read its table: #2734 (v17) |
| RMIT | 172 with a score | the word the settings look for as proof of the international view does not stand on the copy. All 172 equal the live overall score |

**4. Curtin, the test you asked for: neither way reads it**
| Tried on the 271 stored pages with the table | Pages read |
|---|---:|
| (a) the two keys above | 0. The second way joins only the three lines after the name, and "Overall band score" comes ninth |
| (b) #2734's head `4de45b5d` with no key | 0 |
| (b) the same with values in its new keys | 0. They work inside the line of the name |

**SIZE line, as asked: `English-ScoreOnNextLine` is needed for Curtin's 229 courses, 3 too low and 1 too high.** It also opens Melbourne's 9, seven empty courses at TAFE South Australia and Swinburne 097923K. Rule: under a test's name, a line that holds only "overall ..." or one skill takes the score that stands alone on the next line; the score alone on the line after the name counts as the overall; complete only with the overall and all four; anything else is held. 243 cases stand on v50.

**5. Monash: tried and dropped.** The same step at Monash (v38) would have read 116 more pages, and it would have been wrong: the words the reader took are not printed on the page. They come from a hidden list of levels, where Level A stands first. 121111J reads 6.0 in each there, and its page prints listening and reading 6.5. The check "printed on the page" held all 116. **v38 is not offered; v37 stays.** These pages wait for #2734's key for the score on the line above.

**6. The policy blocks of #2729: the two lists S1-Build-3 asked for (05:03) are in**
| University | Version | Years set aside | Other change |
|---|---|---|---|
| UNSW | v36 | none | the audience words are out: they stood behind the scores. The page serves every applicant |
| Western Australia | v26 | "pre-2001", "since 2007", "pre-2007" | |
| Flinders | v59 | none | the year is now the table's own heading, "2027 Fee (AUD)" |
| New England | v43, in place of v42 | "on or before 22 April 2026", "on or after 23 April 2026", the footer year; the menu's "Course Fees - 2027" and "Principal Dates 2026 / 2027 / 2028" | levels and scores as in v42 |
| Collarts | v3 | none | |

Tested with the operation at `4c71bb22`: 68 of 68 quoted scores clear, and each gives the score of the block. If the next head asks for more, I repeat it. Bond's three pages (v23) have no year or audience words yet; that is my next step.
