# Avondale University (fd815678-46ec-49f1-bcc4-ac9b5880d76c)

Courses (active): 21 · Target year: 2027 · Board row: 49
Switched-on version: v13 serving intakes only · Older versions retired: yes for module pointer; shared mapping versions outside this lane were not changed.

## Claims
| Lane | Chat | Claimed | State | Closed |
|---|---|---|---|---|
| FieldConfig | S3-FieldConfig | 21 Dec 2026, 21:54:55 AEDT | closed with blockers | 21 Dec 2026, 22:02:17 AEDT |

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from UNIVERSITY-BOARD.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close: admitted / 2 / 3 / 4 / 5 / 6 | Gain (courses) |
|---|---|---|---|
| official link | 20 / 0 / 0 / 0 / 1 / 0 | unchanged | 0 |
| fees | 0 / 0 / 0 / 20 / 1 / 0 | unchanged | 0 |
| intakes | 20 / 0 / 0 / 0 / 1 / 0 | unchanged | 0 |

## Sources (stored evidence by role)
| Role | Address | Evidence id | Edition / year | Used for |
|---|---|---|---|---|
| Calendar | https://www.avondale.edu.au/calendars/ | 840d6a09-40c0-43d2-ae07-3fcf02feb9e5 | 2027 | Semester 1 central date: “All other classes start: February 23, 2027”. |
| Course family | https://www.avondale.edu.au/course/ | course-bound evidence retained per course | current stored pages | Exact course identity and unchanged-sibling checks. |
| VET family | https://www.avondale.edu.au/courses/vet/ | 81ad7f96-35a0-4068-82a3-12491537916e; 8cdf67cb-6288-4aad-bb08-96a2c3b12d8d | current stored pages | Proves VET Diploma/Certificate IV must not be treated as HE by a broad word label. |

## FieldConfig section
- Fields: intakes calendar level codes only, per FC-46 §6.
- Active v13 configuration uses non-code words `["undergraduate","postgraduate coursework"]`; the future gate in Pilot #2464 will hold these as `calendar_scope_level_unrecognised`.
- Exact live census: 20 active 2027 Semester 1 rows at 23 February 2027 across `associate_degree` (1), `bachelor` (8), `certificate_iv` (1), `diploma` (4), `doctorate` (1), `masters_coursework` (3), and `masters_research` (1). The sole gap is General English, `non_aqf_award`.
- No draft was saved. Exact level codes alone cannot safely represent the declared source scope:
  - `diploma` is shared by two HE Undergraduate Certificate registrations (111573F, 111574E) and two actual Diploma registrations, including VET 108945J; one level-code decision cannot separate them.
  - `bachelor` includes Nursing 057311C, while the existing mapping itself records the more specific Nursing levels 3 and 5 start of 16 February 2027. Applying the generic 23 February date to the whole code would retain a known conflict.
  - `doctorate`, `masters_research`, `certificate_iv` and the VET diplomas are outside the declared “undergraduate / postgraduate coursework” words but already have historical rows; a new scope must not silently ratify them.
- Stored-page test set prepared, not executed through the unavailable release:
  - positives: 057294K (bachelor), 059849G (associate_degree), 083267G, 083268G and 111572G (masters_coursework);
  - negative: 102843H General English (non_aqf_award);
  - conflict: 057311C Bachelor of Nursing (specific 16 February wording versus generic 23 February);
  - unchanged siblings: 059853A doctorate and 094236B masters_research.
- BLOCKER · Avondale University · intakes · 21 · no-route · Pilot #2464 is not merged/LIVE; `calendar_scope_level_unrecognised` enforcement and governed correction are unavailable · S1-Build / independent QA · retry after #2464 is LIVE.
- BLOCKER · Avondale University · intakes · 4-course level collision plus one Nursing conflict · inexpressible · `diploma` joins HE Undergraduate Certificate and VET Diploma courses; `bachelor` cannot exclude the specific Nursing calendar · COORD-S1 · choose an existing course-exception/registration-scoped configuration key or retain held outcomes; no guessed code list.
- Next step: COORD-S1 decides the existing expressible exception route after #2464 LIVE. Main S3-FieldConfig moves to Charles Darwin intakes level codes under FC-46 §6. Do not activate or replay Avondale meanwhile.

## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|
| 11 Dec 2026 | v13 | intakes | historical v12 comparison, old reader build d844fd813447 | previous intake pointer retired |

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|
| 21 Dec 2026, 22:02:17 AEDT | none | intakes | 0 / 0 / 20 retained / 1 gap retained / 0 | none | no write; not rechecked |


## S3-FieldConfig-EN · 21 Dec 2026, 23:22:25 AEDT

EN · 21 Dec 2026, 23:22:25 AEDT · 21 active / 19 overall covered / 2 reasons. 102843H absent from current list of other 20 exact CRICOS; 111574E course destination standard versus central Uniprep O6/all6 conflict. 10/10 current signed fields/text (3 new, 7 reused); 3 child credits / 0 AI, window closed; 19 retained rows hash unchanged, 0 gain. All 7 exact course controls raw IELTS null; central multi-tab reader selected Nursing. No English rule/pointer switched; B6 not LIVE.
- 102843H · a9ebee49-07c6-4e0a-9e6f-84a6925abf8d · Current international list prints all other 20 CRICOS but not General English 102843H. No own course page from exact search; do not use EAP/pathway or VET rules. · https://www.avondale.edu.au/international/
- 111574E · 8046050f-fb0f-4038-963c-18522594dd8a; 7f7bc49c-d472-42c1-a34a-eee5c7994a79 · Course says destination-course IELTS; central Uniprep policy explicitly O6/all6, PTE50 etc. Conflict not inferred. Central reader selected Nursing O7 instead, missing band and exact registration. Need scoped companion proof or provider clarification. · https://www.avondale.edu.au/international/english-language-requirements/

Own international directory a9ebee49 prints all other 20 CRICOS; course directory 6813d923 no code. Exact retained controls 057294K,057303C,057311C,059853A,083267G,112221M all raw IELTS null; 111574E null expected by own page but central conflict. Current signed jobs 21f85ee6 and d39574ba, page_text cbc794b5,3c31674d,4bb25563. No 5 positive gate. Intakes v13 untouched. Window a7b3d62c-62fb-460c-a976-c5bb7c7bd51d closed 46517→46512 aggregate, 3 exact child credits. Hash c2666bcddb49a32d82fc07a65a9f3eca. Reopen on source/companion parity and B6.

