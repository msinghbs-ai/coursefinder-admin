# AU53 university board (v7.4.3)

Maintained by COORD every hour from the live database (`UNIVERSITY-BOARD.sql`, read only) and the CLAIM, CLOSED and HANDED-ON lines in the lane outboxes. Rules: [`MANDATE-UNIVERSITY-COMPLETION-V743.md`](../MANDATE-UNIVERSITY-COMPLETION-V743.md). **Take the first row that is not closed for your fields and not claimed by another chat of your lane; a HANDED-ON row for your lane comes first.** Never claim a second university before CLOSED or HANDED-ON.

**Live read: 21 Dec 2026 15:21 AEDT** (COORD-S1 hourly run; gaps from `FIELD-COVERAGE-ALL.sql`; only change since 14:22 is UNSW fees 372 → 368; no version created, qualified or switched on since; read only; reader build c769bd8e2940). Target year 2027. Gaps are courses without a value. Readers: `cur` current build, `old` older build, `off` not switched on, then the switched-on version. "Versions" = switched-on versions in use (target 1). "Drafts" = draft or qualified versions not in use. Lane columns: the lane's latest CLAIM, HANDED-ON or CLOSED line (`closed·blockers` = every remaining course under a recorded §4 blocker). S3-UniAdmit's claim is shown in the State column.

| # | University | Provider | Courses | Link | Fees | Intakes | Deadline | English | Entry | Descr. | Delivery | Campus | Fees rdr | Intakes rdr | English rdr | Entry rdr | Versions | Drafts | FieldConfig | EN | AE | State | Record |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | The University of Sydney | `68022bdf` | 649 | 298 | 329 | 306 | 648 | 34 | 422 | 416 | 272 | 0 | cur·v43 | cur·v43 | off | off | 1 | 0 | reserved S3-FIELDCONFIG-2 (FC-23) | closed·blockers 11:37 | closed·blockers 10:56 | closed·blockers (EN, AE); FieldConfig reserved | [record](../universities/68022bdf-sydney.md) |
| 2 | UNSW Sydney | `22657140` | 648 | 243 | 368 | 206 | 648 | 229 | 335 | 323 | 182 | 0 | cur·v28 | cur·v28 | off | off | 1 | 1 | claimed (restarted 14:49): +4 fees 14:33 (106822C, 110682J, 116979K, 119744E); HDR 2027 calendar recorded 14:36; window 67398bbe closed; 3 link rebinds 14:40; L2 Handbook audit 14:58 (57 dual 404, 5 wrong-code copies); 106117F waits #2460, 110672M waits #2458 | closed·blockers 11:43 | closed·blockers 11:38 | handed-on (FieldConfig); UniAdmit closed 12:43 (2 links held for Layer 4) | [record](../universities/22657140-unsw.md) |
| 3 | Monash University | `543b87b8` | 537 | 149 | 209 | 235 | 534 | 14 | 194 | 218 | 161 | 0 | cur·v29 | cur·v29 | off | off | 1 | 3 | reserved S3-FIELDCONFIG-2 (handed-on 10:33) | closed·blockers 12:52 (v30 kept for the English route, EN-14) | closed·blockers 11:43 | UniAdmit handed-on 11:52 (no request until #2457 is live) | [record](../universities/543b87b8-monash.md) |
| 4 | RMIT University (RMIT) | `8e1adb6c` | 507 | 119 | 125 | 241 | 505 | 9 | 174 | 260 | 103 | 0 | cur·v22 | cur·v20 | off | off | 2 | 0 | S3-FIELDCONFIG-2: claimed 15:03 (FC-35); RULE-SET 461 page preference 15:10 and 462 course code 15:22, both audited and kept 15:30; ENGINE lines 15:24 | closed·blockers 13:01 (accepted EN-16) | closed·blockers 11:58 | claimed (FieldConfig-2) | [record](../universities/8e1adb6c-rmit.md)
| 5 | Adelaide University | `de2201a1` | 499 | 253 | 297 | 279 | 499 | 24 | 272 | 319 | 243 | 0 | cur·v21 | old·v19 | off | off | 2 | 2 | reserved S3-FIELDCONFIG-2 (handed-on 10:33) | closed·blockers 10:51 | closed·blockers 12:00 | handed-on | [record](../universities/de2201a1-adelaide.md) |
| 6 | Flinders University | `0a42da16` | 483 | 208 | 183 | 329 | 482 | 30 | 292 | 263 | 85 | 1 | cur·v30 | cur·v30 | off | off | 1 | 1 | handed-on 10:33 | closed·blockers 14:02 (EN-18) | closed·blockers 12:02 | UniAdmit closed 12:50 (execution; 107181A canonical link corrected, receipt 439608; gain 0); v29 kept as case owner | [record](../universities/0a42da16-flinders.md) |
| 7 | The University of Melbourne (UniMelb) | `de6d32b0` | 440 | 238 | 119 | 381 | 381 | 127 | 410 | 175 | 57 | 0 | cur·v59 | cur·v56 | off | off | 2 | 0 |  | closed·blockers 15:09 (EN-19; 127 keys with owners) | closed·blockers 12:04 | open | [record](../universities/de6d32b0-melbourne.md) |
| 8 | Swinburne University of Technology | `349da14b` | 408 | 223 | 230 | 221 | 407 | 4 | 204 | 208 | 172 | 0 | old·v24 | old·v24 | off | off | 1 | 5 |  | claimed 15:09, handed-on 15:16 (v29 schema hold; 4 gaps; EN-21: close with blockers) | closed·blockers 12:13 (source lines returned, AE-12) | open | [record](../universities/349da14b-swinburne.md) |
| 9 | University of Technology Sydney (UTS) | `9d22a19e` | 404 | 68 | 109 | 141 | 404 | 16 | 139 | 154 | 66 | 1 | cur·v34 | cur·v34 | off | off | 1 | 2 | handed-on 10:33 |  | closed·blockers 14:59 (AE-78; v35 kept) | UniAdmit closed 12:38 (afdf2744, 0 receipts; gain 0) | [record](../universities/9d22a19e-uts.md) |
| 10 | The University of Queensland | `e55396d2` | 386 | 51 | 76 | 60 | 386 | 12 | 79 | 80 | 54 | 0 | cur·v23 | cur·v23 | off | off | 1 | 4 | handed-on 10:33 | closed·blockers 10:51 |  | handed-on | [record](../universities/e55396d2-uq.md) |
| 11 | Australian National University | `e47a940d` | 377 | 44 | 98 | 55 | 375 | 17 | 87 | 105 | 24 | 0 | cur·v14 | cur·v14 | off | off | 1 | 3 |  |  |  | open |  |
| 12 | Curtin University | `982fb12f` | 373 | 88 | 106 | 222 | 336 | 6 | 143 | 172 | 71 | 0 | cur·v40 | cur·v40 | off | off | 1 | 1 | handed-on 10:33 |  |  | handed-on | [record](../universities/982fb12f-curtin.md) |
| 13 | The University of Western Australia | `9109fe0c` | 334 | 58 | 82 | 212 | 334 | 68 | 133 | 130 | 55 | 0 | off | old·v16 | off | off | 1 | 1 |  |  | claimed 14:59, handed-on 15:15 (IB source 425a6b73; AE-18: close with blockers) | handed-on | [record](../universities/9109fe0c-uwa.md) |
| 14 | Western Sydney University | `1719c3ba` | 306 | 49 | 127 | 127 | 306 | 11 | 175 | 92 | 53 | 0 | off | cur·v34 | off | off | 1 | 1 | S3-FIELDCONFIG-2: handed-on 14:57 (52 courses / 59 dates wait for #2460 bind-copy, REVIEW 15:24; run L4–L5 the hour it is LIVE) |  |  | handed-on (FieldConfig-2) | [record](../universities/1719c3ba-western-sydney.md) |
| 15 | Macquarie University | `188103a5` | 306 | 152 | 161 | 155 | 270 | 84 | 276 | 160 | 179 | 0 | old·v29 | old·v29 | off | off | 1 | 0 |  |  |  | open | [record](../universities/188103a5-macquarie.md) |
| 16 | Queensland University of Technology | `2c4f515c` | 294 | 91 | 102 | 103 | 294 | 15 | 119 | 103 | 93 | 0 | old·v13 | old·v13 | off | off | 1 | 0 |  |  | handed-on 10:51 | handed-on | [record](../universities/2c4f515c-qut.md) |
| 17 | Griffith University | `36086f5e` | 276 | 148 | 22 | 70 | 276 | 1 | 150 | 101 | 13 | 0 | cur·v15 | cur·v15 | off | off | 1 | 1 |  |  |  | open | [record](../universities/36086f5e-griffith.md) |
| 18 | University of Wollongong | `62e61a02` | 256 | 0 | 44 | 55 | 256 | 1 | 196 | 126 | 0 | 0 | old·v26 | cur·v27 | off | off | 2 | 0 |  |  |  | open |  |
| 19 | La Trobe University | `4f86e09a` | 249 | 86 | 90 | 139 | 249 | 15 | 199 | 104 | 8 | 0 | cur·v16 | old·v19 | off | off | 2 | 1 |  | closed·blockers 10:51 |  | open (lane closures only) | [record](../universities/4f86e09a-la-trobe.md) |
| 20 | The University of Newcastle (UoN), The U | `1822b40a` | 247 | 27 | 22 | 55 | 149 | 11 | 117 | 53 | 52 | 0 | old·v49 | old·v31 | off | off | 2 | 3 |  | closed·blockers 10:51 |  | open (lane closures only) | [record](../universities/1822b40a-newcastle.md) |
| 21 | Deakin University (Deakin) | `c5c5d225` | 238 | 40 | 34 | 56 | 238 | 7 | 44 | 62 | 28 | 0 | cur·v19 | cur·v19 | off | off | 1 | 0 |  |  |  | open |  |
| 22 | University of Tasmania (UTas) | `719403bc` | 221 | 102 | 121 | 114 | 218 | 7 | 154 | 143 | 121 | 0 | old·v18 | cur·v18 | off | off | 1 | 1 |  |  |  | open |  |
| 23 | Victoria University | `bac82321` | 210 | 83 | 127 | 106 | 208 | 32 | 101 | 183 | 85 | 0 | off | cur·v35 | off | off | 1 | 3 |  | closed·blockers 10:51 | closed·blockers 10:51 | open (lane closures only); UniAdmit 12:51: link 0101340 referred to FieldConfig | [record](../universities/bac82321-victoria-university.md) |
| 24 | Murdoch University | `fbe38fea` | 194 | 35 | 64 | 39 | 194 | 6 | 65 | 66 | 19 | 1 | old·v24 | cur·v30 | off | off | 2 | 1 |  |  |  | open |  |
| 25 | Torrens University Australia; Torrens Un | `fec52f92` | 191 | 77 | 191 | 77 | 191 | 70 | 96 | 93 | 69 | 0 | off | cur·v12 | off | off | 1 | 2 | closed·blockers 11:42 | closed·blockers 10:51 |  | closed·blockers (FieldConfig) | [record](../universities/fec52f92-torrens.md) |
| 26 | Bond University Limited | `739948f6` | 184 | 45 | 184 | 53 | 184 | 15 | 148 | 61 | 21 | 0 | off | cur·v14 | off | off | 1 | 0 |  |  |  | open |  |
| 27 | University of Canberra | `0e1532b8` | 182 | 65 | 108 | 75 | 182 | 6 | 86 | 58 | 45 | 0 | cur·v13 | cur·v13 | off | off | 1 | 0 |  |  |  | open | [record](../universities/0e1532b8-canberra.md) |
| 28 | Charles Darwin University | `6f5cb7f7` | 175 | 46 | 33 | 55 | 175 | 11 | 62 | 61 | 22 | 0 | cur·v11 | cur·v11 | off | off | 1 | 0 |  |  |  | open |  |
| 29 | Edith Cowan University | `fac03540` | 172 | 31 | 172 | 23 | 172 | 7 | 40 | 55 | 18 | 0 | off | off | off | off | 0 | 3 |  |  |  | open |  |
| 30 | Federation University Australia | `9cc8ef21` | 171 | 87 | 74 | 99 | 169 | 10 | 134 | 101 | 57 | 0 | cur·v25 | cur·v25 | off | off | 1 | 0 |  |  |  | open | [record](../universities/9cc8ef21-federation.md) |
| 31 | Southern Cross University | `f30cd2cd` | 153 | 59 | 97 | 80 | 153 | 15 | 88 | 60 | 24 | 8 | old·v23 | cur·v23 | off | off | 1 | 0 |  |  |  | open |  |
| 32 | Australian Catholic University | `030992c3` | 149 | 49 | 37 | 67 | 145 | 23 | 57 | 59 | 23 | 0 | off | off | off | off | 0 | 26 | handed-on 10:33 |  |  | handed-on | [record](../universities/030992c3-acu.md) |
| 33 | University of the Sunshine Coast | `42ea5eb7` | 148 | 41 | 22 | 46 | 145 | 5 | 53 | 96 | 40 | 4 | cur·v26 | cur·v26 | off | off | 1 | 0 |  |  |  | open |  |
| 34 | The University of Notre Dame Australia | `dce54a01` | 131 | 27 | 110 | 131 | 131 | 14 | 54 | 40 | 22 | 0 | off | off | off | off | 0 | 7 |  |  |  | open |  |
| 35 | University of New England | `fa0e0d13` | 130 | 29 | 37 | 39 | 42 | 16 | 46 | 53 | 25 | 0 | off | cur·v30 | off | off | 1 | 6 |  |  |  | open |  |
| 36 | James Cook University | `fe6af182` | 129 | 47 | 59 | 88 | 129 | 13 | 35 | 26 | 75 | 0 | old·v19 | cur·v19 | off | off | 1 | 0 |  |  |  | open | [record](../universities/fe6af182-jcu.md) |
| 37 | Central Queensland University | `f02d9d9b` | 106 | 19 | 106 | 30 | 106 | 26 | 52 | 76 | 20 | 0 | off | cur·v34 | off | off | 1 | 6 |  |  |  | open |  |
| 38 | Alphacrucis College | `cb666a5e` | 87 | 11 | 87 | 17 | 87 | 14 | 30 | 29 | 12 | 0 | off | cur·v6 | off | off | 1 | 0 |  |  |  | UniAdmit closed·blockers 11:25 (execution only) | [record](../universities/cb666a5e-alphacrucis.md) |
| 39 | Charles Sturt University | `f34fae5e` | 67 | 26 | 19 | 36 | 67 | 10 | 63 | 63 | 18 | 0 | cur·v19 | cur·v15 | old·v7 | off | 3 | 1 |  |  |  | open |  |
| 40 | University of Southern Queensland | `551383f9` | 65 | 6 | 9 | 6 | 63 | 7 | 37 | 17 | 15 | 0 | old·v9 | old·v9 | off | off | 1 | 0 |  |  |  | open |  |
| 41 | SAE University College | `141c895b` | 57 | 16 | 28 | 27 | 57 | 15 | 26 | 29 | 12 | 0 | cur·v12 | cur·v12 | off | off | 1 | 1 |  | closed·blockers 10:51 |  | open (lane closures only) | [record](../universities/141c895b-sae.md) |
| 42 | Excelsia University College | `c537423d` | 51 | 13 | 51 | 14 | 51 | 11 | 21 | 14 | 9 | 0 | off | old·v3 | off | off | 1 | 2 |  | closed·blockers 10:51 |  | open (lane closures only) | [record](../universities/c537423d-excelsia.md) |
| 43 | Australian University College of Divinit | `11e427cd` | 41 | 1 | 41 | 41 | 41 | 0 | 41 | 31 | 41 | 1 | off | off | off | off | 0 | 2 |  |  |  | open |  |
| 44 | Victoria University | `0f5373c8` | 28 | 6 | 17 | 27 | 28 | 4 | 8 | 9 | 9 | 0 | old·v17 | old·v15 | off | off | 2 | 1 |  |  |  | open |  |
| 45 | Australian University of Theology Limite | `95a1f220` | 28 | 20 | 28 | 28 | 28 | 8 | 22 | 21 | 19 | 0 | off | off | off | off | 0 | 2 |  |  |  | open |  |
| 46 | Australian College of Applied Profession | `ac672bf2` | 27 | 9 | 27 | 6 | 27 | 6 | 12 | 8 | 6 | 0 | off | cur·v3 | off | off | 1 | 0 |  |  |  | open |  |
| 47 | Avondale University | `fd815678` | 21 | 1 | 21 | 1 | 21 | 2 | 4 | 2 | 1 | 0 | off | old·v13 | off | off | 1 | 0 |  |  |  | open |  |
| 48 | University of Divinity | `f4ed3151` | 17 | 1 | 1 | 17 | 17 | 2 | 1 | 3 | 2 | 0 | old·v5 | off | off | off | 1 | 2 |  |  |  | open |  |
| 49 | National Institute of Dramatic Art | `ec5e44d4` | 10 | 1 | 4 | 1 | 4 | 1 | 3 | 3 | 0 | 0 | off | cur·v8 | off | off | 1 | 0 |  |  |  | open |  |
| 50 | USQ - Sydney Education Centre | `58238b5c` | 9 | 5 | 9 | 9 | 9 | 3 | 9 | 9 | 3 | 0 | old·v9 | cur·v9 | off | off | 1 | 0 |  |  |  | open; UniAdmit 12:51: links 089181K, 113364K referred to FieldConfig |  |
| 51 | Moore College | `a2a42020` | 7 | 0 | 7 | 2 | 7 | 0 | 6 | 3 | 0 | 0 | off | old·v6 | off | off | 1 | 0 |  |  |  | open |  |
| 52 | UQ College Limited | `4d6daad6` | 4 | 0 | 2 | 1 | 4 | 0 | 2 | 1 | 0 | 0 | old·v6 | old·v6 | off | off | 1 | 0 |  |  |  | open |  |
| 53 | Australian Film Television and Radio Sch | `ba4385a8` | 2 | 0 | 2 | 2 | 2 | 2 | 2 | 2 | 0 | 0 | off | off | off | off | 0 | 1 |  |  |  | open |  |
| | **Total** | | **11384** | 3591 | 4828 | 5005 | 11034 | 1096 | 5718 | 5099 | 2804 | 16 | | | | | | | | | | | |

## Claim log (newest last)
- 21 Dec 2026 10:27 AEDT · board created by S2-COORD. Seeded from the lanes' latest STARTED lines: S3-FieldConfig on Torrens (fees, FC-18, 10:03); S3-FieldConfig-AE on Victoria University (entry v37, 09:50). S3-FieldConfig-EN was screening several universities at once (09:48–09:56) and must claim one under the mandate (EN-9).
- 21 Dec 2026 11:24 AEDT · hourly refresh (S2-COORD). Lines read from the outboxes since 10:27:
  - S3-FieldConfig: CLAIM Torrens 10:31; HANDED-ON 10:33 Monash, Flinders, UTS, ACU, Adelaide, Curtin, UNSW, UQ; HANDED-ON Torrens 10:41 and 10:56; CLAIM Torrens 10:52; restart on Torrens 11:23. Next after Torrens: UNSW (FC-22).
  - S3-FieldConfig-EN: CLOSED with blockers 10:51 UQ, Torrens, Victoria University, Adelaide, La Trobe, SAE, Newcastle, Excelsia (handed-over drafts waiting for the English route); CLAIM Sydney 10:51; HANDED-ON Sydney 10:58. EN-11: close Sydney with blockers, then UNSW.
  - S3-FieldConfig-AE: CLAIM Victoria University 10:47, CLOSED with blockers 10:51; HANDED-ON QUT and UWA 10:51; CLAIM Sydney 10:51, CLOSED with blockers 10:56; CLAIM UNSW 10:57, HANDED-ON 11:01 (resume first, AE-10).
  - S3-UniAdmit: CLAIM Alphacrucis 10:35, HANDED-ON 10:59, reclaimed 11:22, CLOSED with blockers 11:25 (execution only); CLAIM Monash 11:25. UA-21: no Monash request until #2457 is live; run Flinders, then UTS; Curtin waits for #2457.
  - No claim silent for 2 hours. No second-university breach: each lane's moves were CLOSED or HANDED-ON first.

- 21 Dec 2026, 11:47:26 AEDT · S2-COORD: FieldConfig rows for Western Sydney, RMIT, Adelaide, Monash and The University of Sydney **reserved for S3-FIELDCONFIG-2** (`S3-FieldConfig-Top5.md`, Platform Admin 11:43). The main FieldConfig lane does not claim them.
- 21 Dec 2026 12:23 AEDT · hourly refresh (S2-COORD scheduled run 12:19). Live read 12:23: only movement is Flinders fees gap 184 → 183 (121143A); Monash and Western Sydney each gained one draft (EN v30; FieldConfig-2 v33). Lines read from the outboxes since 11:24:
  - S3-FieldConfig: CLOSED Torrens with blockers 11:42; CLAIM UNSW 11:43; HAND-OVER UNSW v28 (no mapping change) and HANDED-ON 12:04. Its UNSW edition RULE (11:59) is returned (FC-28). UNSW is its claim to resume first.
  - S3-FIELDCONFIG-2: CLAIM Western Sydney 11:57; HAND-OVER v33 12:09; RULE 12:16 (set 12:24, id 458); HANDED-ON 12:18. v33 returned for a saved-version job (FC-28); resume Western Sydney first.
  - S3-FieldConfig-EN: CLOSED Sydney 11:37 and UNSW 11:43 with blockers; CLAIM Monash 11:45; HANDED-ON 12:02 (v30). COORD closes Monash English with blockers (EN-14); next RMIT.
  - S3-FieldConfig-AE: CLOSED with blockers UNSW 11:38, Monash 11:43, RMIT 11:58, Adelaide 12:00, Flinders 12:02, Melbourne 12:04, Swinburne 12:13; CLAIM UTS 12:13. Seven closures in 35 minutes; AE-12 stops the close loop and returns Swinburne's `source` lines (no capture tried).
  - S3-UniAdmit: Monash HANDED-ON 11:52 (UA-21); CLAIM Flinders 11:52, HANDED-ON 12:16, reclaimed 12:19, CLOSED (execution) 12:20, +1 fee; CLAIM UTS 12:21 (request afdf2744 running).
  - No claim silent for 2 hours. No second-university breach (each move had a CLOSED or HANDED-ON first).
- 21 Dec 2026 13:23 AEDT · hourly refresh (S2-COORD scheduled run 13:19). Live read 13:23: no gap changed since 12:23 (totals identical); Western Sydney intakes reader now v34 (switched on 12:39), v31 retired 13:23; UTS gained the AE draft v35. Lines read from the outboxes since 12:29:
  - S3-FieldConfig: STARTED 12:50 on UNSW; RULE (page preference) 12:51, set 13:24 (id 460); HANDED-ON 12:51; ADMIT (six fee keys) 12:53; HANDED-ON 13:00 (UniScout run 0ebd5708 planned, window 67398bbe open). UNSW stays its claim.
  - S3-FIELDCONFIG-2: HANDED-ON 12:35; CLAIM Western Sydney 12:37; seven BLOCKER lines and a RULE (archive handbook years, set 13:24, id 459); HANDED-ON 13:10. Western Sydney stays its claim.
  - S3-FieldConfig-EN: CLOSED Monash 12:52 (EN-14); CLAIM RMIT 12:52; HANDED-ON 13:01 asking for a blocked closure: accepted (EN-16), next Flinders.
  - S3-FieldConfig-AE: CLAIM UTS 12:47 (AE-12); v35 draft saved 12:57; HANDED-ON 13:03 (same claim continues).
  - S3-UniAdmit: CLOSED UTS 12:38 (gain 0); CLAIM UNSW 12:41, CLOSED 12:43 (two links held); CLAIM Flinders 12:48, CLOSED 12:50 (one canonical correction, gain 0); referrals for Victoria University and USQ Sydney to FieldConfig.
  - No claim silent for 2 hours. No second-university breach.
- 21 Dec 2026 14:22 AEDT · hourly refresh (S2-COORD scheduled run 14:19). Live read 14:22: no gap changed (totals identical to 13:22 and 12:22); no mapping version created, qualified or switched on; no reader rule set after id 460. Lines read from the outboxes since 13:28:
  - S3-FieldConfig: STARTED 13:31 on UNSW; RULE (HDR calendar, corrected) 13:37; HANDED-ON 13:37; STARTED 13:54; ENGINE (UniScout run unclaimable) 13:56; HANDED-ON 13:59; STARTED 14:23. UNSW stays its claim.
  - S3-FIELDCONFIG-2: STARTED and CLAIM Western Sydney 13:33; HANDED-ON 13:43; STARTED and CLAIM 14:06 (FC-33). Western Sydney stays its claim.
  - S3-FieldConfig-EN: STARTED 13:52; CLOSED RMIT 13:53 (accepted, EN-16); CLAIM Flinders 13:53; CLOSED Flinders with blockers 14:02 (accepted, EN-18); CLAIM Melbourne 14:02.
  - S3-FieldConfig-AE: STARTED 13:51; UTS HANDED-ON 14:10, same claim (AE-17: binding group, then close).
  - S3-UniAdmit: STARTED 14:19; checkpoints 14:23–14:24, no request (no eligible unclaimed key).
  - No claim silent for 2 hours. No second-university breach.
- 21 Dec 2026 15:21 AEDT · hourly refresh (COORD-S1, first run after the 15:15 handback). Live read 15:21: UNSW fees gap 372 → 368 (four governed fees); nothing else moved; no mapping version created, qualified or switched on; reader rules 461 and 462 (RMIT, provider scope) audited and kept. Lines read from the outboxes since 14:28:
  - S3-FieldConfig: UNSW checkpoints 14:33 (+4 fees), 14:36 (HDR calendar, window closed), 14:40 (3 rebinds); STARTED 14:49; L2 audit 14:58. UNSW stays its claim.
  - S3-FIELDCONFIG-2: Western Sydney HANDED-ON 14:45, 14:54; STARTED and CLAIM 14:51 (same claim); HANDED-ON 14:57; STARTED and CLAIM RMIT 15:03 (FC-35); RULE-SET 461 15:10, 462 15:22; ENGINE lines 15:24.
  - S3-FieldConfig-EN: STARTED 14:51; CLOSED Melbourne with blockers 15:09; CLAIM Swinburne 15:09; HANDED-ON Swinburne 15:16.
  - S3-FieldConfig-AE: STARTED 14:48; CLOSED UTS with blockers 14:59; CLAIM UWA 14:59; HANDED-ON UWA 15:15.
  - S3-UniAdmit: STARTED 15:21 (no claim).
  - No claim silent for 2 hours. No second-university breach (each move had a CLOSED or HANDED-ON first). Closures checked against completion mandate §2: Melbourne English and UTS academic entry list every remaining course under a recorded blocker with an owner; both stand.
