# Sydney research starts — stored international copies

30 Dec 2026, 06:37:52 AEDT · COORD-S1 06:14. The written line lists ten linked course codes and two further codes without a canonical link, so the exact scope is 12. All 12 have an existing signed copy with own CRICOS and `international_view=true` on reader `ab625ae58695`. No acquisition, bind or admission. Field hashes were matched and all stored reader items are fenced.

Active v43 jobs `49256d65-3a32-4510-ac2e-aa2087f47760` (11 fresh) and `65e6cb9b-a73a-4fb6-ae4c-45f6a2100f0e` (one reuse) produced twelve undated named periods on six courses, all held `TARGET_YEAR_UNPROVED`, and no periods on the other six. Existing saved draft v45 was retested as job `f1f5b1f3-3cbc-46aa-abcf-5ccbbd0fd21c`. It adds the recorded Sydney Research Period 1-3 calendar from decision `d9edb0e9`. Its D74 read-back returns twelve rows as `ROW_VERIFIED`, but the review scope below applies before any switch or send. Both feeds were checked on eight exact courses and show no dated entries.

| Code | Chosen storage copy | Course link | Chosen bound already | Text job | Active v43 result | Saved draft v45 result |
| --- | --- | --- | --- | --- | --- | --- |
| 000685K | `2d0d254f-f414-4ef8-bd1a-56b01633b97d` | Yes | No | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | None | None |
| 000704A | `396e08bd-2382-496e-945d-344682b026c7` | Yes | No | `08bd7f55-f937-485e-93eb-8b497be7476b` | Research Period 2, Research Period 3 | 2027-03-01, 2027-07-01 |
| 003519M | `63bdf6d4-cdf4-482f-a6e7-35ba535c1239` | Yes | Yes | `08bd7f55-f937-485e-93eb-8b497be7476b` | None | None |
| 007448M | `5814d76e-3376-4c16-aae7-f55176e6ae78` | Yes | Yes | `2fe1a632-4f93-4c2d-9e4d-e68b6e132199` | None | None |
| 008408M | `e1356b4c-0b88-418b-bc84-2d8e1e598142` | Yes | No | `08bd7f55-f937-485e-93eb-8b497be7476b` | Research Period 2, Research Period 3 | 2027-03-01, 2027-07-01 |
| 008454E | `9d465bba-9b09-45ca-8fed-27e7cef4b0eb` | Yes | No | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | None | None |
| 0100200 | `fff0b57b-7065-4668-9f5b-4351ed89cf2f` | Yes | No | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | Research Period 1, Research Period 2 | 2027-01-01, 2027-03-01 |
| 016238B | `144a8add-f2fb-49c5-a7ef-7de7015c7d0d` | Missing | No | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | Research Period 2, Research Period 3 | 2027-03-01, 2027-07-01 |
| 019178G | `1b973fe8-9cce-4bf4-9b36-0550dd345bbf` | Missing | Yes | `0670738b-d6e2-443a-8027-b526f01175f5` | Research Period 2, Research Period 3 | 2027-03-01, 2027-07-01 |
| 019180B | `a3b69fb2-cafe-4499-a402-a55aac4c8e4f` | Yes | Yes | `780f993e-19b3-413c-bcdd-7c61ad844145` | None | None |
| 039863J | `86b26217-8b8f-4aeb-9efb-2e05b4716801` | Yes | No | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | None | None |
| 061144A | `9269e6f9-e671-4f0a-9d4f-a7689cde5664` | Yes | No | `638f376d-6a88-477f-bab5-0a7ce636185e` | Research Period 2, Research Period 3 | 2027-03-01, 2027-07-01 |

## Independent-review scope

- **000704A and 008408M:** exact 2027 international heading, periods 2 and 3, and a separately printed commencement for 1 March and 1 July. Selected copies are different from the current bindings. The 061144A source names the same two intake periods and relies on the saved approved calendar for the dates. Keep full-time visa scope under independent review; the page's part-time qualifier remains intact. Together these three linked courses have six candidate rows.
- **016238B and 019178G:** same two periods, but there is no canonical course URL. 016238B prints the commencement dates. 019178G separately prints application closing dates, which must not be used as starts. Follow the missing-link decision before counting or writing either.
- **0100200:** exact conflict. Intake box prints Research Periods 1 and 2, while “Research intakes” prints periods 2 and 3 with start dates. Keep both preview candidates out despite ROW_VERIFIED.
- **000685K and 003519M:** own 2027 international signed copies state 1 March and 1 July in “Research intakes”, with an adjacent heading and an explicit start-date label. Existing v45 requires the old colon/space phrasing before that label, so it reads zero on both. A narrow explicit-date fallback can be tested on these and the 10 controls.
- **007448M, 008454E, 019180B and 039863J:** selected copies do not prove dated starts in the current reading. An application date, where present, is not a start.

## 30 Dec 2026, 06:48:07 AEDT · Explicit-date wording rehearsal

The first anchored pattern test `88985375` kept all controls but added no dates because its date matches lacked the named year capture. The second test `d25b7d5a-b576-4f51-93c1-b69dff27a025` included the existing signed 2027 international heading before the “Research intakes” section, passed 13/13 reads, and added 1 March and 1 July for 000685K and 003519M only. The live D74 gate holds all four as `DATE_NOT_IN_QUOTE` because the quote has no year and the provider only allows `year_sources=["quote"]`. The read-only `d74_year_source_v2` test verified all four with the mapping's existing 2027 heading (`mapping_year_context`); the date helper also matches the exact day-month on each quote. The two existing 082877A semester rows remained `FIELD_ALREADY_FILLED`. Do not switch the unqualified regex or the broader year-source key. Review the exact combined case first.

## 30 Dec 2026, 07:42:05 AEDT · v48 exact intake-year and conflicting period test for S1-Acceptance

COORD-S1 07:30 §3 and S1-Acceptance 06:59 §5. Saved draft v48 on v47 and the current v43 fee/intake base. The year-context regex is `International\s+students,\s*{year}\s+entry`. The Research Period 1 branch suppresses the narrow case where the intake box names periods 1 and 2, while the separate Research intakes section prints 1 March and 1 July as periods 2 and 3. It leaves both 2027 endpoints available to the existing proof rules on non-conflicting layouts. Active modules retain v43.

`75ec760d-4315-4781-9370-41ace44ba585` (reader `ab625ae58695`) completed 26/26, all hashes matching, including the same 16 bound copies from `c4830e4c`. The two changed bound copies relative to that job are:

| CRICOS | Signed copy and SHA-256 | v45 reference | v48 output |
| --- | --- | --- | --- |
| 003519M | `63bdf6d4-cdf4-482f-a6e7-35ba535c1239` / `2892c2b937de868f8edda9f097dec3fcbd1d5e8446cc0bfb27e0bfa8db5103d7` | None | 2027-03-01, 2027-07-01 |
| 0100200 | `75f8a4e9-1756-41be-88e9-aee618cfb4b2` / `2da206ac848819c282cf0cef402d8c5a62b7aa776582f29dcd8bef05399dc275` | 2027-01-01, 2027-03-01 | 2027-03-01 |

003519M's changes were already present in v47. Against the freshest v47 trial where the same copy was read, and v45 for the remaining copies, the only two differences were both copies of 0100200: `75f8a4e9` (bound) and `fff0b57b` (other signed copy). Both now return only 1 March 2027, D74 `ROW_VERIFIED`. January and July return no row for 0100200. 000703B, 061790D and 086400F keep their legitimate January dates. For 003519M the two retained candidates remain `ROW_VERIFIED`.

This appendix replaces the earlier all-dates hold for 0100200 to the extent of S1-Acceptance's March-only decision. 016238B and 019178G still require their own official links before dates can be written. 019182M and 023939C need exact-title identity or Layer 4; 083632C's pin prints sibling 107886A. These are reader results and the independent-review packet for the 16 bound copies. Provider-wide qualification, switch-on and admission have not taken place. No acquisition.

## 30 Dec 2026, 08:39:51 AEDT · Full bound-copy v43 vs v48 comparison for S1-Acceptance

COORD-S1 08:35 and S1-Acceptance 08:20 §4. The current snapshot was 369 active course pins and 365 distinct bound copies. Live v43 jobs `22613226-c953-4e44-8ab3-951907c85a96` and `98fec72c-8a8f-489a-a59c-e33e9ec7d829` (16 signed reuses); v48 job `2f2b27c1-ad8b-4a68-a636-6f1a722a89ae`. All 365 pairs returned status OK on the identical stored hashes with confirmed build `ab625ae58695`. No missing or failed results, and no changed fee or English outputs. Exactly seven research course outputs changed:

| CRICOS | Bound evidence / SHA-256 | Live v43 starts | Draft v48 starts | Read-only D74 | Scope |
| --- | --- | --- | --- | --- | --- |
| 008408M | `14b4c4bf-1287-4d3a-91e4-9a32b6090b00` / `44df653002e6907934956fdc6b2d6f6addf32d6358e83cd9a5905007c3dcf418` | Research Period 2, no date; Research Period 3, no date | 2027-03-01 (Research Period 2); 2027-07-01 (Research Period 3) | 2 ROW_VERIFIED | Linked, independent review |
| 019178G | `1b973fe8-9cce-4bf4-9b36-0550dd345bbf` / `d70d93597e8afda67881b1cc2542e36b15c2a37218644d9f2b94513a89bdc222` | Research Period 2, no date; Research Period 3, no date | 2027-03-01 (Research Period 2); 2027-07-01 (Research Period 3) | 2 ROW_VERIFIED | Canonical official link absent |
| 003519M | `63bdf6d4-cdf4-482f-a6e7-35ba535c1239` / `2892c2b937de868f8edda9f097dec3fcbd1d5e8446cc0bfb27e0bfa8db5103d7` | None | 2027-03-01 (Research Period 2); 2027-07-01 (Research Period 3) | 2 ROW_VERIFIED | Linked, independent review |
| 0100200 | `75f8a4e9-1756-41be-88e9-aee618cfb4b2` / `2da206ac848819c282cf0cef402d8c5a62b7aa776582f29dcd8bef05399dc275` | Research Period 1, no date; Research Period 2, no date | 2027-03-01 (Research Period 2) | 1 ROW_VERIFIED | Linked, independent review |
| 000704A | `8f2403d8-888f-48b5-aa56-2a0b03a5284b` / `253f3aba07a11e91c95a9857bb3b3833141a759651bedfad2c2095fd2315827c` | Research Period 2, no date; Research Period 3, no date | 2027-03-01 (Research Period 2); 2027-07-01 (Research Period 3) | 2 ROW_VERIFIED | Linked, independent review |
| 061144A | `d0584dda-4df4-4cdb-b0de-199c0b587d7c` / `368187ff81effb9ffbf85270906dad0adbeacad94a845c9d738c9331e6ca29d0` | Research Period 2, no date; Research Period 3, no date | 2027-03-01 (Research Period 2); 2027-07-01 (Research Period 3) | 2 ROW_VERIFIED | Linked, independent review |
| 016238B | `d63eb762-ec05-4417-a132-a2c4e2def9be` / `83f42acffbb1d0e6d9f12da1198d7618705c795ad3eb02845c376b0f4ac2039a` | Research Period 2, no date; Research Period 3, no date | 2027-03-01 (Research Period 2); 2027-07-01 (Research Period 3) | 2 ROW_VERIFIED | Canonical official link absent |

Thirteen draft starts passed the D74 picker; these are proof results for review. `0100200` produces only 1 March 2027. Keep `016238B` and `019178G` out of admission until their canonical official links stand. `000685K` remained bound to `f1250f36` at read-back; the authorised rebind to `2d0d254f` is with S1-UniAdmit and must precede any switch. No activation, admission or acquisition in the comparison.

- **30 Dec 2026, 09:32:11 AEDT · S1-Acceptance PASS and rebind verified.** 09:18 §5 passes v48 for the exact named research cohort after 000685K's rebind. Receipt 482756 and current pin prove `2d0d254f-f414-4ef8-bd1a-56b01633b97d`. Its signed intakes on the exact v48 digest in job 75ec760d are 1 March and 1 July 2027. Saved-version full-pair manifest 2f2b27c1 names v48 on ab625ae58695. On 30 December the deployed 291825ceb4f1 started returning field reads before the intended build moved off ab625ae58695; activation therefore waits for the confirmed-build qualification. No Sydney admission by this lane.
