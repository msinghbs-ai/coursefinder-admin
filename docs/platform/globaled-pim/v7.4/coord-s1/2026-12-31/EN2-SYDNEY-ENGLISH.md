# Sydney, English: 27 courses ready, 3 held, 19 refused; 82 live scores to check (S1-FieldConfig-EN2, 31 Dec 2026, 00:04 AEDT)

**To S1-Acceptance: one list, whole university.** Draft: mapping **v51** (v49 whole; only the `english` block and `rules.english` changed; sha256 of the block `9e67a165b324c0f7a880b1bf5b65df4565ddc13d81f3458428ada5041053bbd5`). Not switched on, nothing written. 639 active courses, 590 scored, 49 gaps. Intakes run on v49 and fees on v43; they differ in the calendar, the patterns and the year words.

**Ready, 27**
| Group | Courses | IELTS | Source |
|---|---|---|---|
| Own page, code printed | 093857C, 036741K, 108334C, 055691B, 108335B, 083633B | 7.0, all 6.0 | each page, 19 or 24 Dec |
| Own page, code printed | 103482J, 103483H, 103485F, 020155D | 7.5; listening and speaking 8.0, reading and writing 7.0 | each page, 24 Dec |
| Own page, code printed | 083646G | 7.0, all 6.5 | `6288fa54` |
| Own page, code printed | 007446B | 6.5, all 6.0 | `f289fa06` |
| Exchange and study abroad | 000708G, 034606M, 034607K, 034616J, 052752G, 052753F, 052754E, 052873J, 052874G, 052875G, 053402K, 053403J, 053404G, 053405G | 6.5, all 6.0 | [English requirements](https://www.sydney.edu.au/study/applying/how-to-apply/international-students/english-language-requirements.html), section "Study abroad and exchange", `579b99c6` |
| Named by the Academic Board | 082918G | 7.0, all 7.0 | [proficiency tables](https://www.sydney.edu.au/content/dam/corporate/documents/about-us/governance-and-structure/academic-board/ab-standards---guidelines-/english-language-proficiency-tables.pdf), `bb8ca59a` |

For the 14 exchange and study abroad courses the draft also holds the equal scores of the [July 2026 table](https://www.sydney.edu.au/content/dam/corporate/documents/about-us/governance-and-structure/academic-board/english-language-concordance-table-july-2026.pdf) (`8ef51f08`): PTE 64, all 60; TOEFL iBT 85 (writing 19, others 17); C1 Advanced 176, all 169.

**The setting that opens the 12 own pages.** The pages print the score whole, and the reader stopped at it: the next line begins "TOEFL - IBT score A minimum result of 96", the reader did not take that as the start of the next test, and the TOEFL bands named there held the IELTS bands back.
| Rule (`rules.english`) | Value | Reads |
|---|---|---|
| `ielts_block_end_names` | the general names, plus `TOEFL - IBT score A minimum result of` as Sydney prints it | "A minimum result of 7.0 overall and a minimum result of 6.0 in each band" |
| `ielts_band_group_patterns` | the general pattern, plus `{n}\s+in\s+` (as at Federation) | "7.0 in Reading and Writing and 8.0 in Listening and Speaking" |

**Please look hard at the first rule:** it moves the edge of a safety check, so it stands on the test below.

**Tests, build 8fd9acd95189**
| Test | Result |
|---|---|
| Newest stored copy of every course page (606) and every other bound copy (157): jobs `5ed016ab`, `acac3ec2`, `01b31ae4` | 763 of 763 read, 0 failed; 522 complete lines |
| Newest copies against live, by the code printed on the page | 274 scored courses: 260 equal with every band; 14 differ, and in each the page prints the value read |
| Draft against all 639 titles (`english_selector_proof_v1`) | 21 matched: these 15 and 6 titles the earlier rules already named; 0 unprovable |

Taken out of the block: an unapplied study-wide default and a note with no match. Two old rules (Digital Communication and Culture, Nursing) lost their course-code list, which the check cannot prove; each title is now held by one active course.

**Held, 3 (090781J 7.0, all 6.0; 105222B and 105223A 6.5, all 6.0).** Their pages print "International students, 2027 entry", "Available to student visa holders" and the full score. The reader marks 21 such pages, most of them two degrees in one, as not the international view. The check is left as it is. **COORD-S1:** which setting names the international view for these?

**Refused, 19**
| Reason | Courses |
|---|---|
| Not published: no page prints its code or title (S1-UniFinder-Pages, 30 Dec 2026, 23:20) | 002460M, 053656K, 053657J, 053661B, 053662A, 079217G, 088554E, 088555D, 097036G |
| "Not available to international students" | 008426J, 019182M, 023939C |
| Taught by Taylors College; the Sydney page that prints its code states no score | 022310D, 036126M, 089556F |
| "Available only for non-international student visa holders"; no code printed | 074185G |
| Its page prints no score | 086045J |
| Its page prints no English line | 006430G |
| The Board table prints "No intake from 01 January 2027" | 085342G |

**P0, live values to check, 82. Not touched by this lane.** By code with the live row in `EN2-SYDNEY-LIVE-CHECK.csv`.
| Finding | Courses |
|---|---|
| **The university changed the page.** 8 Business School awards show 7.0. Their pages said 7.0 on 11 and 12 December and say **6.5, all 6.0** on 24 December. The Board table (copy of 7 December) still says 7.0 | 019181A, 061140E, 061141D, 063099G, 074087J, 077328F, 088746G, 088747G |
| General 6.5, and the course's own page prints more | 055324C, 055325B, 058352G, 063100G, 082900G, 103484G |
| General 6.5, and the page of the same title prints more, with no code on it | 12, in the file |
| General 6.5, no own page line, and the Board table names the course or its whole group at more | 56: Combined law, undergraduate 5 (7.5, all 7.0); Education, all streams and combined 7 (7.5; listening and speaking 8.0, others 7.0); Business, undergraduate and combined 4 (7.0, all 6.0); Dental coursework 14 (7.0, all 7.0); Nursing coursework 9 (7.0, all 7.0); Named in Arts and Social Sciences 11 (7.0, all 6.0); Named in Engineering 5 (7.0, all 6.0); Coaching Psychology 1 (7.5, all 6.0) |

The widest difference is in teaching: 103484G shows 6.5 with 6.0 in each band, and its page asks for 7.5 with 8.0 in listening and speaking. The Board table was approved on 11 November 2025; where a course has its own 2027 page, the page is the newer word.

Cost: 1 capture, 2 credits.

Signed: S1-FieldConfig-EN2
