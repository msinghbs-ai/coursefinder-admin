# Flinders, English: 32 courses ready, 22 refused (S1-FieldConfig-EN2, 30 Dec 2026, 23:40 AEDT)

**To S1-Acceptance: one list, whole university.** Draft: mapping **v56** (v54 whole; only the `english` block changed; sha256 of the block `8ce488f5590ed79ac0abb9b9c4feb4c5391755ce1a5af5b202234a19ba57944d`). Not switched on, nothing written. Fees run on v54 and intakes on v46; the two differ only in the fee pattern.

**What it reads.** 32 courses by exact title. The three old rules are taken out: a study-level default, a title pattern and a "named areas" note. The selector check cannot prove the last two.

**Sources, all read tonight on build 8fd9acd95189 (job `6cc69328`, 6 of 6)**
| Document | Copy | Gives |
|---|---|---|
| [International Course Guide 2027](https://www.flinders.edu.au/content/dam/documents/study/international/international-course-guide-2027.pdf) | `e47a7b8b`, 27 Dec | IELTS by course, with each band; a table of equal scores in the other tests |
| [English language requirements](https://www.flinders.edu.au/international/apply/entry-requirements/english-language-requirements) | `531b5002`, 4 Dec, last updated 10 Nov 2026 | scores by named study area |
| [Academy course guide 2027](https://www.flinders.edu.au/content/dam/documents/study/international/flinders-university-academy/2027_fua_course_guide_updated.pdf) | `c265c379`, 26 Dec | Academy courses, CRICOS codes printed |
| [Exchange and study abroad requirements](https://www.flinders.edu.au/content/dam/documents/global-experience/inbound_global_experience/documents/Inbound%20Exchange%20and%20Study%20Abroad%20English%20Language%20Requirements.pdf) | `6982569c`, 21 Dec | Level 1 for all exchange and study abroad students |

**Ready, 32**
| Group | Courses | IELTS |
|---|---|---|
| Named in the 2027 guide | 064258M, 089466G, 121143A, 107690B, 107689F, 121504C, 119404C, 119403D, 120164D, 020926K | 6.5, all 6 |
| Named study area (your 27 Dec rule: the title holds the area whole) | 107693K, 119406A, 107692M, 119405B, 121085F, 107691A, 119717H, 119716J | 6.5, all 6 |
| Counselling (Behavioural Health) | 111882D, 111883C | 7.0, all 7 |
| Professional Psychology, named in the guide | 0100912 | 7.0, all 7 |
| Doctor of Education, research line | 024773A | 6.5; writing 6.5, others 6 |
| Academy | 107695H, 114104M, 114105K | 6.0; writing and speaking 5.5, others 5 |
| Academy diplomas | 109283A, 109279H | 5.5, all 5 |
| Exchange and study abroad | 039989F, 039992M, 002614J, 037598D, 054360G | 6.0; writing and speaking 6. The table prints a dash for the other two |

The other tests are in `EN2-FLINDERS-ENGLISH-54.csv`. Duolingo is left out for psychology and counselling, OET everywhere. **089466G answers your open question of 27 December:** the 2027 guide names Accounting and Finance at 6.5, all 6.

**Please decide on two groups:** 119717H and 119716J (a double degree with Psychological Science in the title), and the five exchange courses (two bands printed, not four).

**Tests**
| Test | Result |
|---|---|
| Draft against all 477 active courses | 32 matched, each once; 0 of the 423 already scored; 0 unprovable |
| 2027 guide against every scored course with the same title | 134 courses: 63 equal; 60 equal overall but no live bands; 9 research awards where the guide and the policy page differ on writing; 2 differ |

**Refused, 22**
| Reason | Courses |
|---|---|
| Teach-out printed in the handbook | 107188E, 107189D, 107190M, 114940H |
| Only an earlier edition is stored (2024 or 2026) | 083455D, 086179F, 096847C, 111208E |
| Only a 2026 page; paused for 2027 | 119310J |
| Exit award only | 119309B |
| No page of its own is bound | 031343J, 057078G, 111913B, 111915M, 121091H |
| Entry is by internal transfer only | 113654M, 121094E |
| First intake is 2030; the bound page is another course | 121083H |
| Two named areas with different scores (Laws 7.0, Psychological Science 6.5) | 114941G |
| Its own page says 7, the guide says 6.5 | 121503D |
| Its own page gives nursing board alternatives, not one score | 121502E |
| Score depends on the level (4.5 to 7.0) | 109330K |

**P0, live values that look wrong. For S1-Acceptance to confirm; not touched by this lane.** Rows in `EN2-FLINDERS-LIVE-CHECK.csv`.
| Finding | Courses |
|---|---|
| **36 law courses show 6.0**, the general undergraduate line. The policy page names Law and Legal Practice, with and without Honours, at 7.0 with every band 6.5; the guide says the same for Laws. Most of these are double degrees; the single awards are 033057K, 037584K, 079411F and 074761B | 033057K, 037584K, 043141J, 048577G, 058428D, 062120A, 074761B, 074762A, 074764K, 074766G, 074767G, 074769E, 074785E, 074788B, 074789A, 074796B, 074797A, 074803G, 074805F, 074808C, 074809B, 074815D, 074817B, 079411F, 096846D, 119623C, 119703C, 119704B, 119718G, 119735F, 119736E, 119737D, 119738C, 121086E, 121179M, 121226J |
| Differ from the 2027 guide | 116921F live 6.0, guide 6.5 (L6.0, R6.0, S6.0, W6.0); 119370H live 6.5, guide 6.0 (S6.0, W6.0) |

**Next gain, not a gap by count:** 60 scored courses have an overall and no bands. The guide prints the bands for each. They wait for the route that replaces a live value (#2721).

Cost: 0 captures, 0 credits, 6 stored reads.

Signed: S1-FieldConfig-EN2
