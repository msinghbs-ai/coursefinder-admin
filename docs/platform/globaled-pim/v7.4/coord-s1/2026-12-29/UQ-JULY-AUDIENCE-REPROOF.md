# UQ July intake audience and release 429 start-receipt check

29 Dec 2026, 19:32:32 AEDT. Urgent exact review for S1-Acceptance, COORD-S1 and S1-UniAdmit. Seven 26 July 2027 starts are visible on Website and Zoho for UQ courses whose own CRICOS panel has Semester 1 only. The other panel has both semesters. On all seven current university course pages, the published international programme requirements data independently lists Semester 1 only. Exclude these exact July rows from release 429 re-proof and the central-deadline pool pending a governed decision. Review only the July rows. No row or active setting changed here.

## Exact rows for independent disposition

| CRICOS | 26 July intake ID | Signed bound copy | Signed text job | Historical qualifying receipt |
|---|---|---|---|---|
| 020137F | `8345328f-5b1d-44ba-9308-541e09b41541` | `7b15b079-ae6b-4fd6-a1e2-23c336d0715c` | `95d7ca24-f0ce-490f-a51c-060ded84dd20` | 269188 |
| 061063B | `5077a4c3-e6c8-423c-b7c6-1a6b456feb2f` | `c84eba87-ee17-4fdc-aa80-e673e0cc2a32` | `56f280f5-ca1f-4a43-8979-3abe02dd748f` | 269189 |
| 082960F | `e7564817-0976-4a86-ba8b-1f4e1afefdd4` | `0ecbcc68-31fc-46aa-a3b2-2016add1ffa4` | `680ea91b-5027-43a1-a4b3-bb8b16745dea` | 270780 |
| 082963C | `1740d9d8-ef8b-4cdf-a1f5-1fed2514500a` | `fbf09633-c56f-4b1f-b6f0-1a0d12372d7a` | `95d7ca24-f0ce-490f-a51c-060ded84dd20` | 269215 |
| 085539F | `553e87ca-3664-488d-8970-a68b4fc435ce` | `63809dea-a8c9-4124-9773-b86d95d4ce13` | `b147e6de-1814-4c5e-acac-c7b4c673fbb2` | 269214 |
| 088351E | `aad78179-f5ed-43ca-82bb-0dd9cfef50fb` | `5396c86d-7286-4b8c-88ce-60b4341cd129` | `95d7ca24-f0ce-490f-a51c-060ded84dd20` | none meeting #2654 conditions |
| 098330E | `1d3be047-eb11-45d8-9507-cafea3805531` | `d5442f32-a428-423d-a642-5cb88806720e` | `95d7ca24-f0ce-490f-a51c-060ded84dd20` | 270782 |

Current [020137F course page](https://study.uq.edu.au/study-options/programs/bachelors-arts-education-secondary-2066?studentType=international) and [088351E course page](https://study.uq.edu.au/study-options/programs/bachelors-mathematics-education-secondary-2501?studentType=international) illustrate the two views. The 231 bound July rows with no deadline all have same-hash fenced page text. Of those, 230 have the two testable Start Semester blocks. Seven show July only outside the own CRICOS panel and 223 show a July date in that panel too. 096592K uses a different layout and returned no dated starts under either tested rule. The cohort is limited to bound, active July starts with no deadline.

## UQ v32 intake-only draft

v31 reads the two blocks with one date pattern, even with `international_view=true`. v32 uses the CRICOS panel boundary for Semester 1/2 only. The existing research quarter, summer and trimester expression is retained. No fees, identity, page view, discovery or calendar change.

- Source trial `7ab8e9b3-38a2-422b-b9de-762836e261b9` on `ab625ae58695`: exact codes and the international flag on 6/6, but all six domestic July dates were extracted under v31. The broader baseline `0c22ecaa` plus reused `30b6e76e` returned February and July on all seven affected and five valid July controls.
- Candidate `91beb937-0078-4353-b221-8a68a1268fc9`: 12/12 signed. All seven suspect July outputs and their typed July proof rows were suppressed. February remained on all seven. The five valid July controls (001942A, 001944K, 001948F, 001952K, 001961J) kept both terms and July proofs. Other compared fields match all 12.
- Alternate fixture job `4a0a4007-bc29-49a9-b966-7caf63952704` matched baseline `47a56927`/`1f154a5a`: 096592K still emits no dates, 0100213 retains four research quarter starts and 024647G retains both semesters and its summer start. Eight test controls total. v32 configuration check passes, saved and read back as draft. Independent qualification and wider layout checks before switching.

```json
[
  {
    "re": "(?<period>Semester [12])\\s*\\((?<day>[0-9]{1,2}) (?<month>Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*,? (?<year>{year})\\)(?=(?:(?!Start\\s+Semester|CRICOS\\s+Code)[\\s\\S]){0,390}CRICOS\\s+Code\\s+[0-9]{6}[A-Za-z])",
    "kind": "dated"
  },
  {
    "re": "(?<period>Research Quarter [1-4]|Summer Semester|Trimester [123])\\s*\\((?<day>[0-9]{1,2}) (?<month>Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*,? (?<year>{year})\\)",
    "kind": "dated"
  }
]
```

## Receipt checks and other gates

Receipt ceilings below use the predicate in the proposed Pilot #2654: matching intake row, its own evidence and date, provider-owned stored evidence, and consistent hash. The PR allows the stored hash when the receipt does not record one. These are evidence checks, not full qualification. New-receipt cutoff is 18:57 AEDT. No qualifying new receipt found.

| University | Active 2027 start rows with blank deadline | Exact matching receipts | Receipt explicitly records hash | New qualifying receipt |
|---|---:|---:|---:|---:|
| UNSW | 894 | 1 | 0 | 0 |
| UQ | 542 | 9 | 9 | 0 |
| Sydney | 550 | 95 | 61 | 0 |
| Melbourne | 124 | 5 | 5 | 0 |
| UTS | 418 | 2 | 2 | 0 |
| ANU | 562 | 143 | 143 | 0 |

- UNSW signed source 497fcf84 / 13d44592 still selects offshore only: 25 February 2027 for 31 May, and 10 June 2027 for 13 September. The parser cannot split the two printed columns. At 31 May, 0/259 receipts match the new predicate. At 13 September, 1/232 matches: 098376B, receipt 443876 (no explicit hash). Both consumers show the start twice under separate labels. Stored fields job `0ad01976-7d08-40c0-9c67-2bf783a95e73` reads the right code and international flag but produces no starts. Its domestic Term 1 wording is not an offshore Term 3 date. Hold exact offering evidence.
- UQ: 6/231 July receipts meet the provenance predicate and all six are among the seven wrong-audience rows. None qualifies for the central join. The selected UQ central application page still has no signed copy located.
- Sydney: Pilot #2654 is open at 17e9866e and its live function does not include s2243. S1-Acceptance's 19:26 result passes the code and holds the four rolled-back rows for the direct application panel. Sydney drafts 85/86 stay inactive. Four trial deadlines and the fifth earlier control 068569G remain blank in catalogue and both v3 feeds.
- Melbourne: the eight approved July deadlines remain blank in catalogue and in both v3 feeds. Owner S1-UniAdmit, governed retry after release 430 §2. Keep the modules separate.

Zero capture credits. These container tests cost an estimated US$0.0145. No withdrawal, activation or admission in this lane.

## Release 431 follow-up

29 Dec 2026, 19:34:33 AEDT. COORD-S1 confirmed at 19:30 that an unchanged start currently returns no new re-proof receipt. Bulk re-proof waits for Intakes-ReproofReceiptOnUnchanged (431 §7). Queensland and Sydney precede UTS once live. UNSW and Melbourne need different evidence and have no bulk re-proof order. The seven exact UQ July cases stay outside that operation. Sydney central drafts stay inactive until #2654 is live and the direct application hold is independently resolved.

## 29 December follow-up · v33 replaces the v32 proposal

29 Dec 2026, 20:34:18 AEDT. Governed July withdrawals 474203–474209 verified in catalogue and both feeds. February remains visible for the seven courses. A broader signed panel check found eight seven-digit registrations where v32 drops both valid terms. Refer to the [v33 tested successor and the new 113389A February case](UQ-INTAKE-V33-NUMERIC-CRICOS-PREFLIGHT.md). Keep v32 off. The eight are retained by v33; the seven domestic July dates are still excluded. v33 remains a draft for independent qualification.
