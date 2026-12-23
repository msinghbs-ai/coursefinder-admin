# Releases 149 and 150: coverage freshness and the reporting-year rule (S1-Build, 24 Dec 2026)

Releases: COORD-S1-TO-S1-BUILD.md release 149 (03:46:52 AEDT) and release 150 (04:10 AEDT). Approval: the Platform Admin's kick-start prompt (stored scheduled task, "every Pilot PR that COORD-S1's releases or the v7.4.3 untether programme need, is approved in writing"), read as for #2509 and #2510; COORD-S1's Needs PA (21) asks the Platform Admin to confirm or correct that reading.

## 1. Release 149 item 1 (setting, no PR): live 24 Dec 2026 04:23 AEDT

- `batch.course_coverage_courses` (pipeline): 400 to **6,000** courses a run, with a reason; logged in `pipeline.admin_control_events` (toolsets / setting, by S1-Build). Schedule unchanged (`2,32 * * * *`, release 83).
- Rolled-back run before the change: 5,908 courses, 423 providers, **20.6 s**, first target of its tick (priority 5, protected), inside the 100 s tick budget.
- Two runs an hour x 6,000 = 12,000 courses an hour against 34,922 active: the whole table about every 2.9 hours.
- Read back: the scheduled 04:32 run succeeded in 21.0 s (was 2.5 to 4.4 s for 400).

## 2. Release 149 item 2 and release 150 (Pilot PR Engine-CoverageFreshness, migration 20261217201600, s2168)

- `pipeline.course_coverage_marks`: an append-only mark per provider written since its last build, from statement triggers on `catalogue.course_fees`, `course_intakes`, `course_links`, `course_english_requirements` (insert, update, delete), a row trigger on `pipeline.course_archives` (archive applied or restored) and one on `pipeline.admit_now_units` (unit settles). No update of a mark, so writers never wait on each other.
- `security.course_coverage_build_v1` takes marked providers first, then the oldest; it settles exactly the marks it read before reading the chunk's values. A written provider shows within the hour (two runs an hour).
- The same build counts `provider_tuition` only for an active international provider tuition row of the reporting year (`security.d74_reporting_year_v1`, 2027 now), `intakes` only for a dated start in the reporting year, `deadline` only for a reporting-year deadline. A value held outside the rule is its own state: `other_year` (completeness map: stale) or `undated` (completeness map: ambiguous). Never admitted.
- Proof: rolled-back integration test (migration plus `supabase/tests/s2168_coverage_freshness.sql`) run 51394833403 passed; rehearsal 51395082858 passed (dry run rolled back); spec s2168 5/5 and governance guards s42, s57, s120, s980 green locally.

## 3. Before (24 Dec 2026 04:35 AEDT): coverage table now against the reporting-year rule

AU providers with 40 or more active courses open to international students. "now" is what the coverage table shows as admitted; "rule" is the same count under the reporting-year rule (what the screen shows after the rebuild).

| Provider | Courses | Fees now | Fees rule | Start dates now | Start dates rule |
|---|---:|---:|---:|---:|---:|
| Academy of Interactive Technology | 41 | 0 | 0 | 10 | 0 |
| Adelaide University | 499 | 217 | 209 | 256 | 224 |
| Alphacrucis College | 87 | 0 | 0 | 77 | 70 |
| Australia Institute of Business and Technology | 55 | 15 | 0 | 34 | 0 |
| Australian Catholic University | 149 | 114 | 112 | 109 | 82 |
| Australian National University | 377 | 348 | 285 | 327 | 322 |
| Australian Pacific College, Southern Cross High School, English Unlimited Sydney, English Unlimited Melbourne | 63 | 34 | 0 | 40 | 0 |
| Australian University College of Divinity | 41 | 0 | 0 | 0 | 0 |
| Bond University Limited | 184 | 0 | 0 | 151 | 131 |
| Central Queensland University | 106 | 66 | 0 | 85 | 76 |
| Charles Darwin University | 175 | 153 | 142 | 154 | 120 |
| Charles Sturt University | 67 | 55 | 48 | 38 | 31 |
| Collarts | 139 | 8 | 0 | 94 | 0 |
| Curtin University | 366 | 272 | 270 | 252 | 171 |
| Deakin University (Deakin) | 238 | 212 | 205 | 204 | 182 |
| Edith Cowan University | 172 | 144 | 0 | 151 | 149 |
| Excelsia University College | 49 | 36 | 0 | 37 | 37 |
| Federation University Australia | 171 | 105 | 97 | 108 | 72 |
| Flinders University | 478 | 328 | 303 | 259 | 178 |
| George Brown College | 43 | 0 | 0 | 0 | 0 |
| Greenwich English College, Greenwich Management College | 41 | 0 | 0 | 1 | 0 |
| Griffith University | 276 | 255 | 254 | 262 | 253 |
| Holmesglen, Holmesglen Institute | 40 | 15 | 0 | 6 | 0 |
| International College of Management, Sydney; Aspire English; Aspire Institute; International Sport College of Australia | 65 | 2 | 2 | 31 | 0 |
| James Cook University | 128 | 69 | 69 | 63 | 41 |
| La Trobe University | 190 | 157 | 158 | 179 | 126 |
| Le Cordon Bleu Australia Pty Limited | 69 | 14 | 0 | 14 | 0 |
| Macquarie University | 306 | 145 | 145 | 159 | 151 |
| Melbourne Polytechnic | 83 | 33 | 0 | 58 | 0 |
| Monash University | 528 | 342 | 342 | 337 | 312 |
| Murdoch University | 194 | 148 | 130 | 175 | 155 |
| Pacific College of Technology | 40 | 35 | 0 | 35 | 0 |
| Queensland University of Technology | 294 | 192 | 192 | 205 | 193 |
| RMIT University (RMIT) | 471 | 350 | 350 | 286 | 242 |
| SAE University College | 57 | 42 | 29 | 45 | 30 |
| Southern Cross University | 153 | 96 | 56 | 120 | 73 |
| Swinburne University of Technology | 407 | 217 | 177 | 218 | 186 |
| TAFE International Western Australia | 102 | 0 | 0 | 88 | 0 |
| TAFE NSW Technical and Further Education Commission; TAFE NSW Higher Education | 106 | 46 | 0 | 9 | 0 |
| TAFE Queensland | 95 | 62 | 25 | 76 | 45 |
| TAFE South Australia | 78 | 25 | 5 | 38 | 3 |
| The University of Melbourne (UniMelb) | 440 | 345 | 321 | 186 | 160 |
| The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | 247 | 227 | 225 | 199 | 192 |
| The University of Notre Dame Australia | 131 | 21 | 21 | 89 | 0 |
| The University of Queensland | 386 | 316 | 311 | 337 | 329 |
| The University of Sydney | 649 | 322 | 322 | 377 | 352 |
| The University of Western Australia | 325 | 245 | 245 | 249 | 123 |
| Top Education Institute, Australian National Institute of Management and Commerce | 45 | 0 | 0 | 1 | 0 |
| Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To | 191 | 3 | 0 | 121 | 114 |
| University of Canberra | 182 | 75 | 74 | 127 | 107 |
| University of New England | 130 | 116 | 93 | 99 | 91 |
| University of Southern Queensland | 65 | 56 | 56 | 59 | 59 |
| University of Tasmania (UTas) | 221 | 100 | 100 | 110 | 107 |
| University of Technology Sydney (UTS) | 356 | 264 | 264 | 290 | 247 |
| University of the Sunshine Coast | 148 | 134 | 126 | 105 | 102 |
| University of Wollongong | 254 | 229 | 212 | 246 | 206 |
| UNSW Sydney | 515 | 288 | 281 | 429 | 417 |
| Victoria University | 210 | 98 | 83 | 118 | 104 |
| Western Sydney University | 306 | 198 | 179 | 197 | 181 |
| **Total (59 providers)** | **12024** | **7389** | **6518** | **8130** | **6546** |

## 4. After

Posted after the merge and the full rebuild.

