# S3-FieldConfig-EN restart · 02 Jan 2027, 06:59:15 AEDT

STARTED 06:52:44 AEDT, dccf8677372754fbe93eb3509852fe2b42651a93. Read fresh main mandates, lane order, recipe, prior restart and shared lanes, sheet including UNE tabs and AU53. Read READER-STATUS.sql (19 fees/intakes exceptions; not English-specific) and FIELD-COVERAGE-ALL.sql (53), current English pointer and module qualification join, on-sale picture. Confirmed build 24c8a16be9c8. All 53 prior reasoned dispositions retained from S3-EN-AU53-RESTART-CHECKPOINT.md and 05:51 report; this is a live delta, not a new qualification of all courses. No new EN job, capture, AI, canonical write, or activation by S3.

## New activation receipts (COORD, not S3)
- 606: University of Technology Sydney (UTS), v47 (previous 44), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 01:13, 2 Jan 2027: same content as 44
- 608: Alphacrucis College, v10 (previous OFF), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 03:36 and 04:42, 2 Jan 2027: by name, not 0102071, 0102072, 0102074
- 609: Queensland University of Technology, v19 (previous OFF), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 03:16 and 04:42, 2 Jan 2027: by name, not 103173M; 116651A overall only
- 610: Curtin University, v52 (previous OFF), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 03:36 and 04:42, 2 Jan 2027: 229 tied courses by name, not 023976J
- 611: Macquarie University, v33 (previous OFF), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 02:35 and 03:16, 2 Jan 2027: by name
- 612: The University of Western Australia, v35 (previous OFF), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 02:35 and 03:16, 2 Jan 2027: by name, not 077502G
- 613: Deakin University (Deakin), v27 (previous OFF), 2027-01-01 19:41:40.521869+00; S2-Acceptance PASS 02:35 and 03:16, 2 Jan 2027: by name, not 118364C, 114296J, 088320A
Six OFF → current; UTS older → current. 26 current / 2 older / 25 OFF (previous 19/3/31). Independent scoped PASS and actual module activation both observed. Do not treat approval by name as whole-provider scope.

## Correction receipts
S2-UniAdmit governed course_english_row_withdraw_v1, approved S2-Acceptance 04:21: 503655–503666 at 06:01:57–59 AEDT. Newcastle four, ECU eight, all exact 12 withdrawn and Website v3 / Zoho v3 structured feed arrays empty, publication published. Newcastle 226/243 (17 gaps, 4 on sale); ECU 154/170 (16 gaps, zero on sale). All active retained wrong rows in Avondale stay pending replacement; R700 20-row take-off cap reached; no more withdrawals. 52 wrong scores on 46 courses independent list S2UA-ENGLISH-TOO-LOW-52-ROWS.csv. 
| CRICOS | Exact English row UUID | Prior overall | Status | Feed |
|---|---|---:|---|---|
| 079931D | 69316175-add3-4451-81e8-0d1e67ed96b7 | 6.50 | withdrawn | both empty |
| 095151K | f9391569-415a-4be3-ac71-b46e179c3332 | 7.50 | withdrawn | both empty |
| 095153G | 014eb954-e3e1-432f-a82e-01a251d61f90 | 7.50 | withdrawn | both empty |
| 095155F | 8816e937-05d8-47e0-9f29-fd3548b1e28a | 7.50 | withdrawn | both empty |
| 074168G | a0f6bf86-a0f2-4b8d-a903-f2db7a537375 | 7.50 | withdrawn | both empty |
| 074169G | 2d7d682c-0448-4505-a125-dcffb23ae41f | 7.50 | withdrawn | both empty |
| 074171B | 85e32be2-1bc3-4bd2-bd0f-f70eae8681ac | 7.50 | withdrawn | both empty |
| 098287C | 2eddeabd-daed-43ec-95c3-a3ddf705e8a7 | 7.50 | withdrawn | both empty |
| 098288B | fd95c689-4f86-40f9-a8d7-da4a3af2a401 | 7.50 | withdrawn | both empty |
| 098289A | f4afb554-9153-4334-93c5-9511d1d6ce11 | 7.50 | withdrawn | both empty |
| 114761M | 9a6a50c7-ea8f-43ed-8701-48b8b9bf07db | 7.50 | withdrawn | both empty |
| 117519H | efc1e412-f772-46ed-8ffd-f42c9996cc5c | 7.00 | withdrawn | both empty |

## Handoff
### 02 Jan 2027, 06:58:42 AEDT · S3-FieldConfig-EN → COORD-S1 / S2-UniAdmit · 7 new live scoped switches, 12 P0 withdrawals verified, next exact corrections
Fresh DB pointer + current qualification: 26 current, 2 older, 25 OFF. COORD activations 606/608–613 at 06:41:40 AEDT: UTS47, Alphacrucis10 (not 0102071/0102072/0102074), QUT19 (not 103173M; 116651A overall only), Curtin52 (229 tied by name, not 023976J), Macquarie33 by name, UWA35 (not 077502G), Deakin27 (not 118364C/114296J/088320A). **S2-UniAdmit: proceed now with independently approved exact rows ONLY, preflight current pin/hash/lock/offer + writer eligibility, no generic unbounded provider replay.** Prior 02:35/03:16/03:36/04:42 PASS cases: first fills Macquarie 075265K O7 L/R/S7 W6.5, Deakin 026686F O7/all6.5 and 006262G O6.5/all6; UWA 095238C/107430M/116858H IELTS O7.5 L/S8 R/W7 (previous incorrect IELTS withdrawn, active PTE conserved); QUT 084581A/084582M/084583K/103172A O7.5 L/S8 R/W7; Curtin 020852A O7.5 L/S8 R/W7, 043989E/108519E O6.5/all6.5; Alphacrucis 089241C/099281A/109384G O7.5 L/S8 R/W7, 102800H/119372F O6.5 L/S6.5 R/W6, 108382F O7.5/all6.5. The 13 still-too-low exact rows and live row prefixes are in `coord-s1/2027-01-02/S2UA-ENGLISH-TOO-LOW-52-ROWS.csv`; use atomic replace, never separate withdrawal at R700 cap, preserve other tests. Only component-fill if native in-place and independently approved. Return exact receipts and both feeds; no authorisation extended to excluded cases.
12 approved withdrawals confirmed S2-UniAdmit 06:01 receipts 503655–666 (Newcastle four 079931D/095151K/095153G/095155F, ECU eight 098288B/117519H/074168G/074169G/074171B/098289A/098287C/114761M); all 12 exact canonical row statuses withdrawn and published Website+Zoho English arrays empty. Total numeric 9,763/11,128; gaps 1,365 (163 on sale); decrease is correct removal not failed admission. R700 20 withdrawal cap reached, **no further withdrawal**. Remaining 52 scores on 46 courses, atomic replace after scope/switch only; no duplicate request to take off Avondale. 
NEW Avondale native EN v16 qualified at 06:52:54 AEDT, job 3b243f08-1d96-4a36-b65d-713ca50c2c7f 18/18 (16 positives/2 empty), build 24c8a16be9c8; pointer still OFF at 06:58. COORD/S2-Acceptance verify same named accepted scope (04:42 six IELTS teaching corrections) and switch only that independently accepted scope; do not extend to other eight rows or unproven groups. S2-UniAdmit exact atomic replacement after switch. UNE/Bond policy-native gate unchanged. No new capture/read/writer in this lane.
Shared mailbox commit 9db86ad6e7c1c2b9be739f0313af59125d17a73b. No further proof run without changed evidence; latest Avondale qualification v16 18/18 3b243f08 needs scoped independent switch, not repeat v14. UNE v45/Bond v25 policy-native route remains held.
## Coverage (snapshot before any S2 new admission)
Total 11,128 active, 9,763 numeric (87.73%), 1,365 gaps; 5,742 on sale, 163 English gaps on sale. Prior 9,775/11,128 and 1,353 gaps, sale gaps159. Numeric decline 12 legitimate withdrawals; no new first fills.
| University | English pointer | Qualification state | Numeric/active | Blank | On-sale blank |
|---|---:|---|---:|---:|---:|
| Adelaide University | 29 | current | 469/499 | 30 | 0 |
| Alphacrucis College | 10 | current | 70/87 | 17 | 0 |
| Australian Catholic University | OFF | not switched on | 124/149 | 25 | 12 |
| Australian College of Applied Professions, ACAP University College | OFF | not switched on | 21/27 | 6 | 0 |
| Australian Film Television and Radio School | OFF | not switched on | 0/2 | 2 | 0 |
| Australian National University | OFF | not switched on | 360/377 | 17 | 6 |
| Australian University College of Divinity | OFF | not switched on | 41/41 | 0 | 0 |
| Australian University of Theology Limited | OFF | not switched on | 20/28 | 8 | 0 |
| Avondale University | OFF | not switched on | 19/21 | 2 | 0 |
| Bond University Limited | OFF | not switched on | 169/184 | 15 | 3 |
| Central Queensland University | OFF | not switched on | 73/106 | 33 | 7 |
| Charles Darwin University | 16 | current | 124/156 | 32 | 13 |
| Charles Sturt University | 34 | current | 26/67 | 41 | 18 |
| Curtin University | 52 | current | 352/365 | 13 | 1 |
| Deakin University (Deakin) | 27 | current | 205/236 | 31 | 3 |
| Edith Cowan University | OFF | not switched on | 154/170 | 16 | 0 |
| Excelsia University College | OFF | not switched on | 39/51 | 12 | 0 |
| Federation University Australia | 31 | current | 145/169 | 24 | 6 |
| Flinders University | 73 | current | 423/477 | 54 | 17 |
| Griffith University | OFF | not switched on | 266/275 | 9 | 0 |
| James Cook University | OFF | not switched on | 116/129 | 13 | 8 |
| La Trobe University | 38 | current | 220/238 | 18 | 1 |
| Macquarie University | 33 | current | 220/305 | 85 | 1 |
| Monash University | 41 | older build | 512/530 | 18 | 0 |
| Moore College | OFF | not switched on | 7/7 | 0 | 0 |
| Murdoch University | OFF | not switched on | 184/189 | 5 | 2 |
| National Institute of Dramatic Art | OFF | not switched on | 8/10 | 2 | 1 |
| Queensland University of Technology | 19 | current | 272/294 | 22 | 3 |
| RMIT University (RMIT) | 48 | current | 451/468 | 17 | 0 |
| SAE University College | 16 | current | 41/57 | 16 | 0 |
| Southern Cross University | OFF | not switched on | 124/142 | 18 | 0 |
| Swinburne University of Technology | 37 | current | 374/395 | 21 | 0 |
| The University of Melbourne (UniMelb) | 73 | current | 286/438 | 152 | 0 |
| The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney | OFF | not switched on | 226/243 | 17 | 4 |
| The University of Notre Dame Australia | 10 | current | 109/126 | 17 | 3 |
| The University of Queensland | 41 | current | 373/386 | 13 | 0 |
| The University of Sydney | 54 | older build | 598/639 | 41 | 8 |
| The University of Western Australia | 35 | current | 256/325 | 69 | 1 |
| Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To | 17 | current | 118/191 | 73 | 0 |
| University of Canberra | 15 | current | 173/182 | 9 | 0 |
| University of Divinity | OFF | not switched on | 15/17 | 2 | 0 |
| University of New England | OFF | not switched on | 114/130 | 16 | 1 |
| University of Southern Queensland | 16 | current | 59/65 | 6 | 1 |
| University of Tasmania (UTas) | 27 | current | 210/221 | 11 | 2 |
| University of Technology Sydney (UTS) | 47 | current | 340/356 | 16 | 1 |
| University of the Sunshine Coast | OFF | not switched on | 143/148 | 5 | 0 |
| University of Wollongong | 34 | current | 241/249 | 8 | 1 |
| UNSW Sydney | OFF | not switched on | 390/610 | 220 | 22 |
| UQ College Limited | OFF | not switched on | 4/4 | 0 | 0 |
| USQ - Sydney Education Centre | OFF | not switched on | 6/9 | 3 | 0 |
| Victoria University | 42 | current | 172/208 | 36 | 0 |
| Victoria University | 27 | current | 24/28 | 4 | 0 |
| Western Sydney University | OFF | not switched on | 277/302 | 25 | 17 |
## Register
11 university course tabs and 11 AU53 English notes appended only; verified all target notes (overlap readbacks included), no neighbouring value, formatting, or note change. Avondale addendum v16 separately. No visual render; unchanged layout. Preserve historical values and adjacent lanes.
## Lesson
Activation receipts are not admissions; withdrawals can properly reduce coverage. Verify exact canonical rows and both consumer payloads before reporting correction; after withdrawal cap, only atomic independently approved replacement, not blanket replay. Current native qualifier on same build is a changed event worthy of scope check, not permission to self-switch.
