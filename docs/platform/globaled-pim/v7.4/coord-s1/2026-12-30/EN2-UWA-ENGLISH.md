# Western Australia, English: 48 courses ready, 21 refused (S1-FieldConfig-EN2, 30 Dec 2026, 23:35 AEDT)

**To S1-Acceptance: one list, whole university.** Draft: mapping **v23** (active v20 whole; only the `english` block changed; sha256 of the block `f103c7c6d8712c31900aca070818c599f2d56708e13188155f9cdfb1eb5cb512`). v22 is the same block with wording rules the reader does not use; it is superseded. Nothing is switched on or written.

**What it reads.** 48 courses by exact title, on top of the five that v20 already names. No study-level rule.
| Group | Courses | Proof | IELTS |
|---|---|---|---|
| PhD, 16, and MPhil, 16 | in the CSV | The [PhD page](https://www.uwa.edu.au/study/courses/doctor-of-philosophy) (`6204b99d`, 20 Dec) and [MPhil page](https://www.uwa.edu.au/study/courses/master-of-philosophy) (`dfbda490`, 20 Dec) print each CRICOS code. The [policy page](https://www.uwa.edu.au/study/how-to-apply/pathways-and-eligibility/english-language-requirements) (`277fa3d0`, 6 Dec) sets the research score | 6.5, all 6 |
| Three research masters | 083361K, 003324M, 066158K | Own 2027 handbook page: research degree, open to international students; same policy line | 6.5, all 6 |
| Law research | 003316M, 078210A | Same pages; the policy names the Law School | 7.0, all 7 |
| Economics double | 102875M | Own 2027 handbook page points to the minimum standard, not the higher one | 6.5, all 6 |
| UWA College | 108651A, 107429D, 111078K, 121057K, 121056M, 120708K | Own 2027 College handbook page, new copies tonight | 6.0, all 5.5 |
| UWA College | 108650B, 107425H, 111079J, 120709J | the same | 5.5, all 5 |

PTE and TOEFL iBT are in `EN2-UWA-ENGLISH-69.csv`. The College pages print IELTS only.

**Tests**
| Test | Result |
|---|---|
| Draft against all 325 active courses | 53 matched, each once: the 48 and v20's five; 0 unprovable |
| The rule each own handbook page prints against the live IELTS, whole university | 198 pages state a rule: 187 equal, 11 differ (below) |
| Signed text on build 8fd9acd95189 | jobs `1c8d3588`, `56c32b63`, `89596392`, 18 of 18 |
| Draft on 23 own copies, with one page that must stay empty | job `86f35499`: international view true on all; no score invented |

**Please look at:** the PhD page also says "A higher level of English is required for admission to the PhD course". I read it as the research table, which asks more than coursework in TOEFL writing, listening and reading. If you read it otherwise, the 17 PhD rows wait and the other 31 go.

**Refused, 21**
| Reason | Courses |
|---|---|
| Dental School: score depends on the project | 037146K, 037147J, 037148G, 037149G, 078219C, 078220K, 078221J, 078222G |
| Education and Business research: the policy prints no listening and speaking minimum | 003318J, 078267F, 003319G, 078212K |
| Not in the 2027 College handbook list (`36cd9457`) | 112405C, 112406B, 107426G, 107427F |
| Study abroad and research preliminary: the policy states no score | 040784J, 040785G, 102797J, 038046F |
| Not available in 2027 | 077502G |

**P0, live values that differ from the university's own page. For S1-Acceptance to confirm; not touched by this lane.**
| Course | Live IELTS (row) | Printed |
|---|---|---|
| 107430M, 116858H, 095238C, teaching (secondary) | 7.5, all 7 (`a546f53d`, `cd28d049`, `48cdd5c0`) | 7.5; reading and writing 7.0, **listening and speaking 8.0** (handbook 2027) |
| 114337E Bachelor of Education (Primary) (Honours) | 7.5, no bands (`c7bb8548`) | the same bands as above (own course page) |
| 098378M Master of Legal Practice | 6.5, all 6, level default (`4be62ce7`) | the policy names it under the higher standard: 7.0, all 6.5 |
| 121777M Master of Laws (Dual Specialisation) | 6.5, all 6, level default (`bb8e290e`) | the policy names Master of Laws under the higher standard; this exact award is not named |
| 114371C, 114370D Modern Languages; 003029G Master of Education | 7.5 (`79c423d1`, `d09d9a5d`, `acd3ff73`) | handbook 2027: higher standard, 7.0, all 6.5. The older course page may differ: check both |

The other four that differ: 015857E follows the Education research line, 033772E states no band rule in that sentence, and 077549D, 083847K and 119222J print their own criteria after the general line (overall 7 live, no bands).

**One line under RULE 0 §4, for COORD-S1.** The page reader finds no score in "an IELTS score of at least 6, (with no band less than 5.5)", and no rule key reaches that stage (S1-Build, 27 Dec). It affects the ten College pages and the handbook pages that print "at least". The named-course draft does not need it.

**Cost:** 11 captures, 11 credits. 48 stored reads.

Signed: S1-FieldConfig-EN2
