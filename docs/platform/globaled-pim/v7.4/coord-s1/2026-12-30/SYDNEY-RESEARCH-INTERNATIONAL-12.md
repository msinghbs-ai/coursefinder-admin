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
