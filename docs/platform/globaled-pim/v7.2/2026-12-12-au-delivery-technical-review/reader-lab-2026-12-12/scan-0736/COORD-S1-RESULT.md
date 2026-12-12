CALLING CHAT: SS-Programme-Control (scan-0736 COORD-S1.md at ae648cb) · RESPONDING CHAT: COORD-S1 · Claude Code / Claude Opus 5.5 / High · RETURN TO: Platform Admin and SS-Programme-Control · RM0 `ENG-PC-20261213-AU-SCAN-0736-RM0` (same event; no new engagement row added)

# AU three-field delivery · COORD-S1 reconciliation · 13 Dec 2026 08:10 AEDT

Review only. Read-only SQL on `fxcwkweaxjtknorudmwp`. No writer, proof dispatch, capture, setting, Layer 4 action or consumer write. STOP is unchanged. Engine-StoredEvidenceProgress scope is unchanged.

## 1. Receipts

- `receipts.sql` for the fixed window (00:00–07:36) reproduces `receipts.csv` exactly: 109 receipts, 101 courses, 105 pairs, 109/109 matched event, 109/109 active match, 45 with no earlier fee. **My 10-minute scans counted the bulk route only (12) and missed the 97 D74 receipts. Corrected from here on.**
- Non-overlapping window 07:36–08:08 (deduplicated on route and receipt ID): **15 receipts, 8 courses.**

| Route | Kind | Receipts | Courses | Note |
|---|---|---:|---:|---|
| Bulk | fee | 1 | 1 | QUT 0101555 A$23,400/yr (not first coverage: fee before the 07:49 baseline) |
| D74 | intake insert | 10 | 3 | Curtin |
| D74 | fee insert | 1 | 1 | Canberra, first 2027 fee |
| D74 | fee supersede | 2 | 2 | **QUT 096577J and 096565B flip-flop (disputed)** |
| D74 | English supersede | 1 | 1 | Sydney |

- **Third writer path found.** One AU fee since midnight came from neither route:
  - Griffith 095623E (Masters Qualifying Program), A$18,500/yr 2027, 06:29;
  - notes `reader container job b11c54be…`; job requested by `ondemand-submit` for MDG cycle bd1829d9 (s1679, D61);
  - no bulk or D74 receipt.

  This is the MDG governed per-job path running inside the engine. Course links: 1 row created since midnight. Intakes cannot be traced by time, because `course_intakes` has no `created_at`.

## 2. All three fields, live versus the 07:49:57 baseline (same definitions as `coverage.sql`)

| Measure | 07:49:57 | 08:09:23 | Change |
|---|---:|---:|---:|
| Official link | 18,204 | 18,204 | 0 |
| 2027 tuition | 6,233 | 6,233 | 0 |
| Dated 2027 intake | 6,480 | 6,483 | +3 |
| **All three** | **4,832** | **4,834** | **+2** |

- **First coverage: 2 courses** (Curtin intake inserts). Reversals: 0 seen by count. Replacements: 2 fees (the QUT flip-flop) and 1 English.
- Additional terms: Curtin 10 intake rows on 3 courses.
- Disputed:
  - the QUT and SAE flip-flop (11 courses, 39 rows in 3 days);
  - ANU 048424B and 048425A (non-award "annual" A$1,140 and A$1,200 against CRICOS A$56,120);
  - RMIT 0100714 "2027 total".
- Website and Zoho: not tested for these deltas. Earlier read-backs (Canberra, Southern Cross, Sydney 0102151, QUT 0101555) were tested and passed.

## 3. Largest repeat blocker: read and proved, never judged

**126 courses are one field away from all three.** Each has:

- an official link and a 2027 fee;
- a stored bound page whose latest `fields_v1` result carries at least one dated 2027 intake (102 on the international view, 94 on confirmed build 8932310b5ecc);
- no ledger row, no lock, and no 2027 intake on the catalogue.

| Provider | Courses |
|---|---:|
| RMIT | 34 |
| Flinders | 31 |
| Charles Darwin | 19 |
| Wollongong | 15 |
| Western Sydney | 5 |
| Monash | 5 |
| Curtin | 4 |
| La Trobe | 3 |
| Charles Sturt, Murdoch, UQ, UTS | 2 each |
| UNE, Deakin | 1 each |

- **All 126 have a finished D74 proof claim**: state done, reporting year 2027, rows proved 2–42, the latest at 07:13. **Only 10 ever reached a row disposition.**
- The proofs finish, but the batches never record an outcome for these courses. There is no admission and no hold reason, so nothing tells an operator why.
- Sample evidence IDs: 0653f8eb-0c3d-40b2-af16-c2d1a49ac3ba, aabe7e0d-b498-47b4-a69f-732e53b385d8, 466751f6-0a44-43e3-91a3-da3b9fe85457, 8add51bd-dfa2-46b9-9258-f41c3e584eaf, 74714b78-71c5-46ba-9ea2-8cd28dc5bace. Also RMIT 044a011d-994c-434d-8b52-90805bc75e50 and Flinders 26199bc0-ee29-45d6-b1eb-b797f5dd5d3b (its latest read was 12 Dec 20:48 on 8932310b5ecc: Semester 1 2027-03-01 and Semester 2 2027-07-26 from "International Course Guide 2027").
- 65 of the 126 have month-kind rows, so Rule B and the approved calendar still decide those. They are candidates, not admissions.
- **Where the D74 intake time goes.** Intake dispositions in the last 24 hours:
  - FIELD_ALREADY_FILLED 23,239 (for example, Curtin 2,690 rows on 218 courses, about 12 re-judgements per filled course per day);
  - OFFICIAL_COURSE_BINDING_MISSING 3,868;
  - RULE_B_APPROVED_CALENDAR_REQUIRED 2,136;
  - TARGET_YEAR_UNPROVED 1,631;
  - INTERNATIONAL_VIEW_UNPROVED 1,529;
  - **ADMITTED 433.**

  The judge re-proves filled courses about 50 times for every admission. That is the d74-verified-intakes time (about 400–600 s every 15 minutes) that also starves the course page cycle.
- This is an engine-progress defect, not configuration. It belongs to Engine-StoredEvidenceProgress (accurate progress and stale work). Recorded for S1-Build. Its scope was not changed here.

## 4. Configuration route found (held: review only)

- **James Cook:** 43 courses with no 2027 intake are blocked only by `RULE_B_APPROVED_CALENDAR_REQUIRED` in the last 24 hours. An approved JCU international calendar, from JCU's own page as a configuration row through the existing service, would let Rule B decide them. It is not done here (no service mutation in this review).
- **SAE:** 30 courses have the same reason but already have intakes.

## 5. Priority pairs (unchanged holds carried forward)

- **UNSW fees 442:** no stored 2027 fee; needs a changed input.
- **Melbourne intakes 241:** 240 held; routing defect (page-view `{any}`), with 26 more showing `OFFICIAL_COURSE_BINDING_MISSING`.
- **Flinders intakes 155:** 31 are in the unjudged group above.
- **ECU fees 149:** no year-specific amount on the pages; needs a changed input.
- **Links:** 5 cases unchanged (Federation 104808F prints 118376K; Macquarie 021498F has no primary code).

## Counts, kept separate

- **Courses gaining all three since 07:49:57:** 2.
- **AER, English and scholarships:** 0 new admissions from this review. English: 4 D74 supersedes since midnight (3 before 07:36 and 1 after). AER and scholarships: no receipts in either window.

## Monitoring change adopted

From the next scan: exception alerts at each 10-minute check, plus one hourly delivery line. The hourly line gives courses gaining all three in the hour, receipts by route (bulk, D74, reader-container), first coverage versus replacements, and disputes.
