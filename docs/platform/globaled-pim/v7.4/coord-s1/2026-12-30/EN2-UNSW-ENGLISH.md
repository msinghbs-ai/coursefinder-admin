# UNSW Sydney, English: 21 courses ready, 198 refused (S1-FieldConfig-EN2, 30 Dec 2026, 23:23 AEDT)

**To S1-Acceptance: one list, whole university.** Draft: mapping **v33** (v32 whole; only the `english` block changed; sha256 of the block `a0a4a422be135646c9ea3fe72aa94c6282b1add3b1b1271e6ebb79b53006652a`). Not switched on, nothing written.

**What it reads.** The university's English policy page gives one score for each faculty and level ([page](https://www.unsw.edu.au/study/how-to-apply/english-language-requirements), copy `e372da37`, sha `b4c98896936b`, 11 Dec 2026). Each course's own page prints its CRICOS code and its faculty. The draft names 21 courses by exact title. It has no study-level rule and no faculty default. For a double degree across faculties the page says: "the higher English requirements apply".

**Tests**
| Test | Result |
|---|---|
| Draft against all 610 active courses (`english_selector_proof_v1`) | 21 matched, each once; 0 of the 391 already scored; 0 unprovable |
| Same reading on the 391 scored courses (their bound copies) against the live scores, all tests | 363 equal. 24 differ, each for a printed reason: 17 named in the policy, 4 doubles with Commerce (higher applies), 2 with their own page's bands, 1 wrong live value (below). 4 have no faculty line |
| Faculty line on every stored copy of nine ready degree pages | the same on every copy whose text is read |
| Fresh signed text, build 8fd9acd95189 | job `ce44f8de`, 28 of 28 |
| Draft v33 on the 21 own copies and three must-be-empty copies | job `406f587e`, 24 of 24: international view true, one CRICOS code each, no score invented from the course page |

**Ready, 21**
| CRICOS | Course | Faculty printed | IELTS | L / R / W / S | PTE | TOEFL iBT (0 to 120) |
|---|---|---|---|---|---|---|
| 001058G | Doctor of Philosophy (Psychiatry) | Medicine & Health | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 008928J | Doctor of Philosophy - Chemical Engineering | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 008977M | Doctor of Philosophy - Electrical Engineering | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 009487K | Doctor of Philosophy - Computer Science and Engineering | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 085777C | Master of Engineering (Civil Engineering) | UNSW Canberra | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 085911B | Bachelor of Engineering (Honours)/Master of Biomedical Engineering | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 085916G | Bachelor of Engineering (Honours)/Bachelor of Computer Science | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 088840K | Bachelor of Engineering (Honours) in Materials Science and Engineering/Master of Biomedical Engineering | Science (with Engineering) | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 088841J | Bachelor of Engineering (Honours)/Master of Engineering (Electrical Engineering) | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 103149M | Bachelor of Engineering Science/Bachelor of Computer Science | Engineering | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 110654B | Master of Educational Leadership | Arts, Design & Architecture | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 114617H | Master of Cyber Security (Research) | UNSW Canberra | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 121801E | Master of Philosophy (Computer Science) | UNSW Canberra | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 121802D | Master of Philosophy (Systems Engineering) | UNSW Canberra | 6.5 | 6 / 6 / 6 / 6 | 64, all 54 | 90 (W 23, others 22) |
| 000913C | Master of Arts (All Specialisations) | Arts, Design & Architecture | 7.0 | 6 / 6 / 6 / 6 | 65, all 54 | 94 (W 25, others 23) |
| 028106D | Doctor of Philosophy / Master of Psychology (All Options) | Science, named exception | 7.0 | 7 / 7 / 6.5 / 7 | 63 (L 58, R 59, W 60, S 76) | 91 (W 23, L 22, R 22, S 24) |
| 059028A | Bachelor of Criminology and Criminal Justice/Bachelor of Laws | Law & Justice | 7.0 | 6 / 6 / 6 / 6 | 65, all 54 | 94 (W 25, others 23) |
| 080470G | Bachelor of Commerce/Bachelor of Aviation (Management) | Business (with Science) | 7.0 | 6 / 6 / 6 / 6 | 65, all 54 | 94 (W 25, others 23) |
| 088765E | Bachelor of Psychological Science/Bachelor of Laws | Law & Justice (with Science) | 7.0 | 6 / 6 / 6 / 6 | 65, all 54 | 94 (W 25, others 23) |
| 088835G | Bachelor of Psychology (Honours)/Bachelor of Laws | Law & Justice (with Science) | 7.0 | 6 / 6 / 6 / 6 | 65, all 54 | 94 (W 25, others 23) |
| 118353F | Bachelor of Engineering (Honours) / Bachelor of Laws (Honours) | Engineering and Law & Justice | 7.0 | 6 / 6 / 6 / 6 | 65, all 54 | 94 (W 25, others 23) |

C1 Advanced is in the CSV (`EN2-UNSW-ENGLISH-219.csv`). Eight of these held 6.0 from the India campus page until it was withdrawn; the draft does not bring that value back.

**Refused, 198, one reason each**
| Reason | Courses | Next owner |
|---|---|---|
| No page of its own is bound | 147 | S1-UniFinder-Pages |
| The bound copy does not show this course's code | 32 | S1-UniFinder-Pages |
| Education awards the policy does not name (it raises only Education (Secondary) and Education (Primary) (Honours)): 075262B, 075094B, 075263A, 077869K, 110686E, 110687D, 113668E | 7 | COORD-S1, Layer 4 |
| Own 2027 page: "not available for direct entry": 0100678, 0100683, 089845G, 000929F | 4 | none, answered |
| Criminology & Criminal Justice doubles and honours, 6.5 or 7.0 not stated: 116901K, 116902J, 082791G | 3 | COORD-S1, Layer 4 |
| Waiting in Layer 4: 074888J, 082207F, 110659H | 3 | COORD-S1 |
| The policy names Master of Pharmacy, not Doctor of Pharmacy: 121398M | 1 | COORD-S1, Layer 4 |
| Title shared with 008976A; both would read 6.5, all 6: 085793C | 1 | S1-Acceptance may add it by code |

**P0, one live value is wrong: 073442C Master of Teaching (Secondary).** Live row `b493631f`: IELTS 7.5, all bands 7.0. Its own page (copy `6af1c01b`, 20 Dec) prints "an overall IELTS score of 7.5, with a minimum of 8.0 in speaking and listening and a minimum of 7.0 in reading and writing". The policy page says the same. Owner: S1-Acceptance to confirm, COORD-S1 to correct. Not touched by this lane.

**What stops the write.** Admit now reads English only from a course's own page (`admit_now_english_proofs_v1`), and these 21 pages send the reader to the policy page. After a PASS, the named courses need the central route that COORD-S1 is to name (the same one Charles Sturt's v28 waits for).

Signed: S1-FieldConfig-EN2
