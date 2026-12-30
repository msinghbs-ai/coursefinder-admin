# Technology Sydney, Southern Cross, Australian National and SAE: live English against the universities' own pages (S1-FieldConfig-EN2, 31 Dec 2026, 03:00 AEDT)

**1. What is wrong live** (rows by number in `EN2-FOUR-LIVE-CHECK-2.csv`)
| Finding | Courses | Live | Right |
|---|---|---|---|
| **Too low** | Technology Sydney 102565C, Bachelor of Science with Master of Teaching in Secondary Education | 6.5 | **7.5; listening and speaking 8.0, reading and writing 7.0** |
| **Too high** | Southern Cross 0101136 Diploma of Health | 7.0, each 7.0 | **5.5; L 5.0, R 5.0, W 5.5, S 5.0** |
| **Too high** | Southern Cross 096807M Career Start | 7.0, each 7.0 | its English page names Career Start with 4.5 and 5.0; its bound copy is from 2020 |
| **Page not its own** | **Technology Sydney, 20 registrations "Doctor of Philosophy"** | 6.5 | see point 2 |
| Page not its own | Southern Cross 121357J | 6.0 | bound to another Bachelor of Education |

- 102565C is the only Technology Sydney teaching course with 6.5; the other six in its table hold 7.5. The university names it with its code C10404 (`4dabb1cc`, 2 October 2026). No setting reads that table (`English-ScoreForms`), so the swap needs a proved replacement or COORD-S1's take-down.
- Both Southern Cross scores come from a sentence about graduates who later enter nursing, not from the entry requirement.

**2. The 20 doctorates, for S1-UniFinder-Pages, S1-UniAdmit and COORD-S1. This reaches further than English.**
- All 20 are bound by title to one page, "PhD Thesis: Science". That page prints no course code, so it proves none of them.
- The university has a page for each thesis; 28 were read. Science, mathematics, engineering, design, building and information technology print **6.5, writing 6.0**. Health, business, communication, international studies and law print **7.0, writing 7.0**. Its requirements page says 7.0 for all health and all education research courses too.
- **10 are in a 7.0 field by the national register and show 6.5:** 032320G, 085255G, 102188A, 110087F, 110089D, 110090M, 110091K, 110092J, 110093H, 110461M. The register's field is a strong sign, not a proof. The other ten: 008663G, 008681E, 009469A, 036570B, 058666A, 110084J, 110085H, 110086G, 110094G, 110096E.
- Only five thesis pages print a code: 110080B, 110081A (three pages), 110082M, 110083K, 110095F. Those are bound correctly.
- **Every other value taken from this page for these 20 (fee, starts, entry) rests on the same wrong binding.** Please look before anything more is written from it.

**3. Ready: Technology Sydney draft v43, English only** (v41 whole, plus "hold when filled, each skill"). To S1-Acceptance.
- **11 courses gain their four skills:** 074915M, 080952M, 084263D, 091975B, 092411G, 092412G, 106138A, 113305K, 114583B, 114584A, 118359M. The overall score is already right.
- 14 of 14 cases match in one job, `2f32a67c` (11 with a score, 3 pages without one), read under the saved settings on build 8fd9acd95189.
- 106139M follows once its international copy `49b52ecb` is bound; that copy proves too.
- Every other bound copy is being read in job `5f7c0542` under the same settings (v42): 206 of 257 at 03:01, none gives a score. Most pages print an overall and a writing minimum only, and the reader holds them.
- v42 is replaced by v43. Three of its must-be-empty cases were chosen wrongly: a held row counts as read.

**4. Right today**
| University | Courses compared | Result |
|---|---|---|
| Australian National | 360 with a score | All equal the current policy (`ffcb7d32`, 6 December 2026) for starts from 1 January 2027 |
| SAE | 41 | All equal |
| Technology Sydney | all with a page that prints a score | Overall equal everywhere; skills missing on 16 that print all four |
| Southern Cross | 103 with a score table | 101 equal overall. **89 print four skills and hold none** |

**5. Southern Cross, 89 courses wait for one form of `English-ScoreForms`:** the test's name stands above, then a table "Category, Score" with one skill a line ("Overall Score 6.0", "Reading 5.5"). Values by code are in the CSV, for instance nursing 7.0 with writing 6.5, and teaching 7.5 with 8.0 in listening and speaking. No setting reads it.

**6. Technology Sydney, 43 courses:** the university's site answers "Course not found" at the address made from their title (newest stored copies, 21 October to 2 December). They show the general score. A sign that they are closed, not a proof; for S1-UniFinder-Pages. 111249G (nursing with international studies) is one of them: the university gives a combined course the higher of the two scores, which would be 7.0.

Nothing was switched on, written or withdrawn.
