# Live CRICOS register sample (returned-code check), S2-L1, 15 Dec 2026 12:14–12:15 AEDT

**What:** Programme Control 12:06 asks S2-L1 to "confirm latest CRICOS resource and returned codes". The resource is in `CRICOS-SOURCE-FRESHNESS.md` (the 1 Dec 2026 edition is current).

**How:** this file checks a sample of codes against the **live** register at https://cricos.education.gov.au, which is more current than the monthly export. Read-only, in Chrome, public pages. No capture, download or ingestion. $0.

**Method:**
- Course search by code (`/Course/CourseSearch.aspx`, field "CRICOS Course Code") or the direct `/Course/CourseDetails.aspx?CourseCode=<code>`.
- A registered code opens a "Course Details" page with name, code, level and fees.
- An absent code returns "No Courses found" (search), or falls back to the search form (direct address).
- Both behaviours were confirmed on controls first: 0100570 "No Courses found"; 110544H a details page.

| CRICOS | Provider | S2-L1.csv reason | Live register 15 Dec | Agrees with 1 Dec edition |
|---|---|---|---|---|
| 0100570 | UTS | Verify absence | **Not found** ("No Courses found. … course code '0100570'") | yes |
| 0101766 | Murdoch | Verify absence (pair) | **Not found** ("No Courses found") | yes |
| 084106F | Victoria University | Verify absence (pair) | **Not found** (details address falls back to search) | yes |
| 001359E | Macquarie | Verify absence | **Not found** (fallback) | yes |
| 0101804 | Deakin | Verify absence | **Not found** (fallback) | yes |
| 063657D | Federation | Verify absence (title case) | **Not found** (fallback) | yes |
| 090617K | Griffith | Verify absence (title case) | **Not found** (fallback) | yes |
| 110544H | Murdoch | not in list (pair partner of 0101766) | **Registered**: Bachelor of Education (Early Childhood and Primary Teaching), Bachelor Degree, 208 weeks | yes |
| 103521G | Victoria University | not in list (pair partner of 084106F) | **Registered** (details page) | yes |
| 121282A | Federation | not in list (title partner of 063657D) | **Registered**: Bachelor of Exercise and Sport Science, Bachelor Degree, 156 weeks | yes |
| 086236B | Griffith | not in list (title partner of 090617K) | **Registered**: Bachelor of Laws (Honours), Bachelor Honours Degree, 208 weeks | yes |

## Result

- **Returned codes in the sample: 0 of 7 departing codes.** All 4 registered controls are present.
- This is a sample (7 of 435 university departures, plus 4 controls). It is not a census.
- **A full returned-code census of all 1,041 needs the live register for every code.** About 1,041 page reads by browser. S2-L1 can continue in batches across later wakes.

## Title cases confirmed at register level

The departing course and the registered course share provider, exact course name and course level on the register:
- Federation 063657D → 121282A;
- Griffith 090617K → 086236B.

That is register-level identity, stronger than a catalogue title match. It is still not page-level proof (GOLD2). **They stay deferred** under `SUCCESSOR-TRANSFER-REPRO.md`.

Griffith 086236B is the **older** registration (086… against 090…). So 090617K's departure removes a parallel registration, not a superseded one. The 121282A/063657D pair is the newer-code pattern.

## Audience and scope rows (12:15 AEDT)

| CRICOS | Provider | S2-L1.csv | Live register 15 Dec |
|---|---|---|---|
| 121801E | UNSW | Check audience ("Audience unknown") | **Registered**: Master of Philosophy (Computer Science), Masters Degree (Research), 104 weeks, tuition $AU 97,000 |
| 121723C | Monash | Check audience | **Registered**: Bachelor of Midwifery Research (Honours), Bachelor Honours Degree, 52 weeks, tuition $AU 47,040 |
| 063365E | Swinburne | Check scope ("International closed", International False) | **Registered**: Bachelor of Aviation, Bachelor Degree, 156 weeks; **Tuition Fee $AU 0, Estimated Total Course Cost $AU 90,000** (anomaly on the register) |

- **All 10 "Audience unknown" rows** (Excelsia 121743K, 121744J; Flinders 121752J, 121753H; JCU 121760J; Monash 121723C, 121724B; UNSW 121801E, 121802D, 121803C) are 1217xx–1218xx codes.
  - They fit the 59 "new" items of the 1 Dec edition.
  - A CRICOS registration is a registration to enrol overseas students. The unknown audience is therefore a gap in new-course creation, not real doubt.
  - They are classified as scope correction proposals for S1-Build.
- **Swinburne 063365E** stays deferred to Layer 4 (the provider's own international page decides a closure).
  - The register's $AU 0 tuition must not be read as a fee.

## Targeted live checks: successors and pairs (12:53–12:54 AEDT)

Per Programme Control 12:18: live checks are aimed at discrepancies, locks and potential successors. There is no full crawl. Same method; the last 18 codes were fetched by same-origin page requests in the same tab.

| Departing (S2-L1.csv) | Live | Partner (same provider) | Live, as registered |
|---|---|---|---|
| UNSW 096379D | absent | 080283K | registered |
| UNSW 102631J | absent | 113783B | registered |
| VU 052707A | absent | 025147G | registered: Master of Arts (Research) |
| Murdoch 002977D, 079342C, 079343B | all absent | 040026C, 079334C, 108257M | all registered: Bachelor of Science, Bachelor Degree |
| VU 099082G | absent | 088596F, 099081J | registered: Master of Research Practice |
| VU 103255J | absent | 084109C | registered: Master of Finance |
| UTS 088974G | absent | (generic "Doctor of Philosophy") | n/a |
| Murdoch 084237F (pair) | absent | 099495J | registered: Bachelor of Laws / Bachelor of Business |
| VU 084107E (pair) | absent | 103519A | registered: Master of Marketing |
| VU 084110K (pair) | absent | 103256H | registered: Master of Business Analytics |

**Cumulative live checks: 38 codes.**
- 19 departing: **all absent**.
- 19 registered controls or partners: **all registered**.

**Discrepancies with the 1 Dec edition: 0.** Every potential-successor and pair case is now confirmed on the live register: the departing code is gone and the partner is registered.

## Inactive, suspended and retired-control cohort (14:10–14:13 AEDT)

All 318 codes were checked by same-origin details-page requests (250 ms apart). Per code: [`LIVE-REGISTER-COHORT-318.csv`](LIVE-REGISTER-COHORT-318.csv).

| S2-L1.csv reason | Codes | Last seen in register (worklist) | Live details page | Reading |
|---|---:|---|---|---|
| Check inactive | 160 | 2026-12-01 | 160 present | consistent: in the current edition with inactive status. The page shows no status, so the live check cannot overturn it |
| Check suspension | 12 | 2026-12-01 | 12 present | consistent, as above |
| Retired control | 146 | none ("No register mark") | **142 absent, 4 present** | 142 consistent |

**The 4 present are discrepancies**, all VET courses at dual-sector universities:
- RMIT 105791B Certificate IV in Design;
- RMIT 108041E Diploma of Photography and Digital Imaging;
- Swinburne 110207C Diploma of Early Childhood Education and Care;
- Victoria University 111134G Diploma of Early Childhood Education and Care.

**Limit:** a details page exists for inactive and expired codes as well. Only the edition row's status can say whether these 4 are active. Each is classed **restore check**, owner S1-Build (edition evidence `abd3b6da`).
