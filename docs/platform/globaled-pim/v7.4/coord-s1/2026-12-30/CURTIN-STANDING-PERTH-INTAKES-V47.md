# Curtin standing Perth intakes, draft v47

30 Dec 2026, 03:43:10 AEDT. COORD-S1 03:11. Existing v46 stays active. Copy scope is [CURTIN-INTERNATIONAL-COPIES-75.csv](CURTIN-INTERNATIONAL-COPIES-75.csv).

The draft adds a fallback for the exact line following “Intakes shown are for Curtin Perth and may vary by course, location, and year.” The signed line supplies the period. “2027 International indicative fees” supplies the proposed edition, subject to independent acceptance. The approved calendar decision `36217f39` supplies a day only for its listed periods. The 2027 application table and a year-headed Perth research outline take precedence. The fallback leaves unavailable applications and “No intakes available” blank.

Saved draft jobs `9b1e4ef2-443c-4a15-baed-9e96eaa72133` and `8ce0319e-02ea-4e35-9498-b0ad5920e5bb` finished all 82 inputs on `ab625ae58695`, with zero failures and 20 reused reads. The 75 selected copies returned **147 calendar-mapped candidate dates** with exact CRICOS and matching content hashes. Extended Delivery Periods 1 and 1A on 118283D have no approved date. The two retained controls, 072468A (year-headed research outline) and 118503H (application table), retained their two existing reader dates. The four intended empty controls, 110823A, 061514B, 120916B on its unselected copy, and 092978B, all stayed empty.

## Exact remaining conflict

121209K’s selected copy `439feecd` and bare copy `12538977` both print the international fee heading and the same standing line. Both return Semester 1 and Semester 2. Its older default-view page can therefore trigger this addition even without `?region=int`. The intake reader on the confirmed build matches each fallback against page text and exposes no per-pattern URL selector. Consider only the recorded 75 selected copies in any governed trial. Require a supported selected-copy gate and S1-Acceptance’s date-source verdict before switch-on. No canonical dates or binding rows were changed.

## 30 Dec 2026, 03:53:48 AEDT · Independent condition tested in draft v48

S1-Acceptance 03:48 §7 accepted the 2027 standing-line interpretation and the 2027 international fees heading as audience evidence. She required the standing fallback to return empty on three pages that print “Express your interest”. The seven fallback expressions now exclude that phrase after the standing intake heading. The pre-existing application-table and research-outline expressions are byte-identical. Schema check passed. Signed trial `18e4f7f0-f78a-4cb4-9b4e-0e690ae7fff4` on `ab625ae58695` matched all 82 selected evidence hashes and identities. Live draft v48 read back byte-equivalent to the tested mapping; v46 remains active.

| Case group | Result |
|---|---|
| 118283D / 061491D / 105741A | All empty; six old fallback candidates suppressed |
| 72 remaining selected courses | All retained their expected terms and dates (141 existing candidates) |
| Seven controls | Unchanged, including both explicit sources, four empty controls and the 121209K bare-address check |

All 75 still have a link and a 2027 fee, and no dated start. Both feeds were checked on the three held courses and eligible controls 121209K and 006092J, with no dated starts. No binding, activation or writer call.

### Research-term interpretation to record before the scoped write

Of the 141 surviving candidates, 126 are named research-term boundaries across 64 research courses; 15 are across eight coursework courses. [Curtin census guidance](https://www.curtin.edu.au/students/essentials/academic-calendar/census/) defines Term 1 as 1 January–30 June and Term 2 as 1 July–31 December, and explicitly provides for students enrolling after the commencement of a research term. This is compatible with displaying a named term's opening date. It does not establish that every individual research student starts on that day. Attach this distinction to the 03:48 independent verdict and use only the approved calendar's named-term dates if confirmed. Existing explicit research-outline controls stay unchanged.

The census guidance was stored as `a9d2ce62-d6ea-4b43-afbf-879bc2949378`, SHA-256 `e893f31a5bc23247fce1e9f0f3b46f43154166134d8a87579ce06b583b3429ba`, and read 1/1 on the same build by signed job `a0852d72-0ed8-4160-a5ae-1ca3491275cd`. Capture `e0997a10` charged one Firecrawl credit; plan balance 39,217 to 39,216, despite zero units attributed in the closed window.

## 30 Dec 2026, 04:36:29 AEDT · v49 active for intakes only

S1-Acceptance 04:30 §1 independently passed the exact v48 condition and the 72-course scope. Saved v48 replay `ce88c748-3284-4ec4-9aac-f89cf01a9bab` on confirmed build `ab625ae58695` passed all 11 qualification cases: eight positive and three must-be-empty. Qualification `730` kept the exact v48 mapping under v49. Activation receipt `516` replaced v46 for intakes only. Fees remain on v43. S1-UniAdmit receives the approved 72 records and 141 candidate dates, with 118283D, 061491D and 105741A excluded. This activation itself changed no published date or binding.

## 30 Dec 2026, 04:59:02 AEDT · Sent scope and newer-copy read-back

S1-UniAdmit sent starts-only request `63fbe8b3-ef52-4596-a285-89a9a1bdcd95` on v49. It contains all 72 approved manifest courses plus 0100978, separately approved by S1-Acceptance 04:30 §1. The original three holds are outside the request. Checked all 72 rebind receipts: 70 exact manifest copies, and two reproducible replacements on the same URLs. 121383G (481746) uses newer `e5674c6b`; 121384F (481747) uses newer `2b264f3e`. Both exact new hashes are signed, both keep 15 February and 19 July 2027 with matching international edition and quote.

Read job `7fdc3f36-9b6b-4e9e-9123-2a805a23b7bc` completed 323/323. The 72 submitted rebinds produced their expected 141 dates; approved 0100978 produced the two named research-term openings, 1 January and 1 July. Only those 73 courses are in the write request. Counts remain reader output until the writer receipts and both consumer checks land.

## 30 Dec 2026, 05:02:12 AEDT · Publication verified

30 Dec 2026, 05:02:12 AEDT · Curtin v49 request 63fbe8b3. 143 dated insert receipts (481828–481970) for all 73 approved courses. Both v3 feeds match the canonical dated list for all 73. Dated courses 184→257/365 (108 gaps); link, 2027 fee and date complete 176→249. 111 undated placeholders remain in this cohort. Writer receipts and both feeds verified while the request wrapper still reports running. No replay.

The match compares all dates on each course in the approved request against both API v3 consumer outputs. The three held codes were excluded. Wrapper status is separate from the individual dated-insert receipts. Preserve a follow-up for the existing undated placeholders through the normal reviewed route.
