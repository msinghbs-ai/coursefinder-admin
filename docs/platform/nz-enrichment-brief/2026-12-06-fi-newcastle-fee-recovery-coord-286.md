# FI — COORD-20261206-286 Newcastle fee recovery, 6 December 2026

Operational checkpoint at 21:08 AEDT. S3-PILOTS; direct data authority D40/D57/D64/D69, expiring 12 December 2026 23:00 AEDT. No release, schema, settings, module activation or consumer contract changes.

## Retained result

Newcastle: 457 active courses; courses with active 2027 provider tuition increased from 194 to 202. Eight new annual AUD fees, 80-unit load:

| CRICOS | Annual AUD | Receipt |
|---|---:|---:|
| 0100761 | 53,735 | 103865 |
| 0100265 | 53,585 | 103866 |
| 0100135 | 50,615 | 103867 |
| 0100474 | 47,135 | 103868 |
| 0100479 | 49,000 | 103869 |
| 0100472 | 45,250 | 103870 |
| 0101396 | 45,760 | 103871 |
| 0100759 | 43,905 | 103872 |

Each course's own stored page explicitly pairs its complete CRICOS with the university programme code, and its indicative amount agrees with the corresponding programme row in the official 2027 international schedule. Some schedule CRICOS numbers lack a leading zero; no number was repaired or padded. Identity uses the explicit programme/CRICOS crosswalk.

Exact batch rehearsed through live triggers and MDG claims, rolled back deliberately, then committed. No claims held; all eight inserted rows retained active. Existing manual-lock, identity, year and one-current-fee triggers remained enabled. Before-active-fee snapshots and source/identity evidence are in each receipt.

## Publication and limits

gdam_publish_v1 revision 1796551418626 requested, acknowledged and advanced all eight course heads. fee_readback_v2 returned showing for all eight; its implementation checks both public.website_v3_course and public.zoho_v3_course for matching year and amount.

This is database v3 lookup verification, not proof that external consumers have ingested their stored feeds. Validator outcomes 50944–50951 remain cannot_validate / consumer_not_showing: course, source, evidence and refresh match; v3 shows the value, but stored Website/Zoho feeds still carry 22 November timestamps. Relay FI-20261206-NEWCASTLE-GAINS-1004 reports STORED_CONSUMER_SYNC_STALE to COORD/DEVC. No replay of the eight admissions is required.

## Draft and holds

Newcastle mapping v6 is draft; check.ok=true; all blocks other than fee_schedule and sources equal v5. Entry/AER2 content preserved. Eight crosswalk fixtures and two HDR schedule sources are recorded. No activation.

Science Advanced 0100473: own page evidence 25baf0ed-60eb-4345-8c99-df5d22dac74c prints AUD42,940 with no explicit fee edition; 2027 international schedule programme40166 prints AUD50,110. No canonical 2027 fee written. C39 review f5e2505a-6712-464b-8336-1d1ce23c06a4; audit event104168.

Same-CRICOS differing programme/cohort prices remain held for 029749E,102643E,001603J,095151K,023103C,032796E,018786B,032765A. No arbitrary selection of a teach-out/current price.

198 Newcastle research gaps require commencement scope, source registration and exact layout qualification. Two newly acquired official English-language HDR schedules:
- commencing on/before2February2027: evidence ea6732d4-09f7-49a6-b9f6-d1e3a0001d3c; SHA256 b01cc4afa82669299a98266e40bb494fc37eb759ae558aabd033857b7079573b.
- commencing on/after3February2027: evidence13fb6396-597a-40a8-9a52-bd5099490d25; SHA256 e07d109616ec341fcccdbafa13e17bcd6db0b000a59c4d5407adaa6b8a94c443.

The new-cohort scraped table carries conflicting amounts under shared low/high-cost CRICOS in Politics/Psychology Science; do not flatten to four universal fees. Clinical102244J is separately printed, but no source registration or activation was manufactured.

## Execution and spend

Concurrent S3-PILOTS executions were detected and ownership reconciled by relay. This execution handed UTS back to the other FI writer without canonical mutations, then owned Newcastle fees; now progresses Deakin fees only. ENG, AER, FIB and AER2 ownership preserved.

Own jobs: UTS65f686e4 fields17 +805eccb9 text17; Newcastle add5395d text2 (binary PDF output unusable),250e68df pdf_tables2 (UG parsed, PGCW geometry retained with header/column-edge refusal),00a8ff1c HDR text2,d47c35cb Science text1. All settled. Reader estimated USD0.0205; actual billing not asserted. Firecrawl Newcastle4 credits across two newly captured sources; own AI calls0. On-demand windows4fb98ebb and2c2e4262 and both capture windows closed.

Lessons: reuse identical hashes before rereading; page_text_v1 does not extract native PDF text; distinguish job status ok from usable content; preserve exact programme crosswalks rather than padding CRICOS; compare each apparent gain against existing canonical data; projection readback and stored consumer feed freshness are separate.

Continuation: Deakin252 active /205 with2027 fees,47 gaps; reader a67c9c8b-3e5f-4b64-8720-fd7980976b1d over retained guide plus23 unread bound snapshots, scoped window8ed4ff55-c70f-432d-b9b4-13ec4fdd3a8c. No new capture or AI. Continue exact source-backed university batches; do not duplicate UTS/RMIT/Canberra/ENG work.


## 21:19 AEDT addendum — Deakin and Adelaide

Deakin: 252 active courses; 2027 tuition coverage205→206. All47 initial fee gaps compared with retained guide5157994e (no exact matching code among47), plus24 stored-text results. Graduate Certificate of Fine Arts121187M, own 2027 international page bd51d1e8-45e3-4e96-9897-387a5f4568be (SHA6797edfaa99761a8b7b0bec9f269947ffa688c1d0b247e164b88ca5d354cb394), supports AUD20,400 total for4creditpoints within one academic year. Not an annual fee. Rehearsed and committed rowfd733bf4-2192-42b5-8093-af85d71b5352,receipt104273. Publication revision1796551850390 acknowledged1/1; both v3 lookup functions show the exact fee. Validator51456 still cannot_validate consumer_not_showing owing to stale22November storedfeeds.

Same source batch also delivered9 exact2027 DUELI starts for course028769J, all at verified Burwood campus97d9d2a1-75df-4410-83e6-497550654e2c. Stored own international page3a198f8d-4523-4612-bdc4-f3871aa7efd0, SHA1553f0f64bc423a89362b2223d994f06398438639160a222fc0bc01322d20d46, explicitly labels the table2027 and its columns INTAKE / ORIENTATION / START DATE / END DATE. Read START DATE only:

| Intake | 2027 start | Receipt |
|---|---|---:|
|1|11January|104545|
|2|15February|104546|
|3|22March|104547|
|4|27April|104548|
|5|31May|104549|
|6|12July|104550|
|7|16August|104551|
|8|27September|104552|
|9|8November|104553|

Exact batch rehearsed and rolled back before commit. Nine pre-existing year-null month rows preserved. Nine new dated rows cover one additional course, not nine courses. Publication revision1796552137174 acknowledged1/1; all9 intake readbacks show. All9 receipt validations still cannot_validate consumer_not_showing due storedfeed freshness, with v3 showing.

Deakin residual46 fees have individual non-terminal audit dispositions under msg FI-20261206-DEAKIN-DISPOSITIONS-1019:21 no bound stored exact-course source;23 exact code not proven on retained page;1 domesticCSP/relatedHonours scope;1 own source prints no fee amount. These are recovery holds, not terminal assertions that2027 prices do not exist. Deakin v9 is draft with delivery fixtures; all existing mapping blocks unchanged. Schema check passes, not semantic qualification or activation. Annual-only fee regex and year-scoped DUELI table support require qualification before routine execution. Reader a67c9c8b completed24/24,0failures,estimatedUSD0.012. No Deakin Firecrawl/AI. Window8ed4ff55 closed.

Adelaide COORD-289: map18275a0d stored4999 on-site URLs after /study/ include filtering, but only5 plans. Live map-store tests the active mapping regexp literally; fees/intakes v8 still has unresolved {year}. Low plan count therefore does not prove an incorrect /study/ root. Current official /study/ links Doctor of Philosophy to https://adelaide.edu.au/study/degrees/doctor-of-philosophy/ (no year or /int/), while retained artifacts use legacy /study/degrees/2027/<slug>/int/. Correct discovery include is /study/degrees/, covering both forms. Initial narrower /2027/ suggestion was explicitly corrected in relay FI-20261206-ADELAIDE-PATH-CORRECTION-1015.

Adelaide v13 cloned latestv12 under provider mapping lock, changing only url_pattern to accept numeric-year legacy international and current canonical degree URLs. All other blocks including AER2 entry preserved. Draft schema check passes; current qualification sample count1, so no semantic qualification or activation claimed. No paid remap. Raw rejected URLs are not retained by map-store; two domestic scholarship URLs were wrongly classified as english_policy by broad word matching and are not accepted policy evidence. Relays FI-20261206-ADELAIDE-MAP-1014, PATH-CORRECTION-1015, DRAFT13-1016 preserve findings.

Own cumulative retained delivery at this checkpoint:9 new2027 fee rows across9 courses plus9 new dated intake rows on1 other course. All18 show through v3 lookup/readback; external stored-feed acceptance remains open.

Next: UWA98 residual fee gaps (334 active/236fee-covered). Exact stored list sources INTUG c07fea77, INTPG77dbb557 and INTHDR157745bf already read. Reuse6 same-hash snapshots; existing container joba1726409-2be3-4a7c-9736-4b8b6ee4cfa5 reads34 unseen retained snapshots from40distinct bound artifacts. Scoped window8c8572fd open while job settles. No UWA Firecrawl/AI. Preserve C87: no hand-written UWA intakes.
