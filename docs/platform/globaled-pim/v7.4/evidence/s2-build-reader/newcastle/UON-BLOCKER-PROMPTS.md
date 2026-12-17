# Newcastle blockers: prompts to paste

Version 2, 17 Dec 2026, aligned to StudySearch v7.4.2 (PC-V742-GATES-01). It replaces the first version. **Do not use the first version:** its prompt 2 pointed to a closing dates page that is wrong for international students.

Prepared by S2-Build-Reader for the Platform Admin. A copy in this file is not an approval. Keep an **Approval** line only if you approve it.

Evidence folder: `docs/platform/globaled-pim/v7.4/evidence/s2-build-reader/newcastle/`. Test cases: `UON-READER-CASES.json`.

| # | Paste into | Fixes | v7.4.2 gate | Needs your approval by name |
|---|---|---|---|---|
| 1 | S1-Build | Wrong or missing IELTS bands | Entry and English | Engine-EnglishPageConflict, Engine-EnglishBandGap |
| 2 | S1-Build | International key dates page; delivery mode | Intakes and deadlines; Evidence and audience | Engine-KeyDatesPage, Engine-StudyLocationDelivery |
| 3 | S1-Build | Entry reader under the hold; 41 advert items | Entry and English; Recovery | Engine-EntryAdvertReject |
| 4 | SS-Programme-Control | Independent check of 245 closing dates and 158 band writes | Acceptance | Nothing new |

The earlier COORD-S1 prompt is no longer needed. S2-Build-Reader took that work over for Newcastle (Platform Admin, 17 Dec 2026, 21:29).

## 1. S1-Build: English bands

```
P0 | ENGLISH BANDS: HOLD CONFLICTS, COUNT MISSING BANDS | v7.4.2 gate: Entry and English

Read PC-V742-GATES-01, Admin outbox S2BR-20261217-86 to -88, and UON-READER-CASES.json cases EN-1 to EN-5.

v7.4.2 says the engine must hold contradictory requirements and keep every component score. Today it does not:
- englishChecks (coverage-sweep/d74-proof.ts) proves the first IELTS pair on a page. Three Newcastle pages print two different minimums and pass: 106657M, 079931D, 102636D.
- A course with an IELTS overall and no bands counts as filled. 158 proved Newcastle readings were parked for that reason. They are now admitted by exact key.
- pipeline.mapping_module_state has an active english row for one university only.

Approval (delete this line if not approved): I approve Engine-EnglishPageConflict and Engine-EnglishBandGap by name.

1. Engine-EnglishPageConflict: compare every IELTS pair the page prints for the course. Different numbers: hold with a gate ID and reason. 6 and 6.0 are equal. The container and database proofs must agree.
2. Engine-EnglishBandGap: an active IELTS row with no bands is missing, not retained.
3. Report, per university, active courses with an overall and no bands, and admitted rows whose page prints two different pairs. Change no values.
4. After 1 is live, propose the english module activation per university. Activate nothing without my approval.

Run in shadow comparison first. Keep healthy siblings eligible. No university names, scores or patterns in code. Return the exact head, GATE-01 to GATE-06 results as applicable, and the counts.
```

## 2. S1-Build: key dates page and delivery

```
P0 | INTERNATIONAL KEY DATES PAGE AND DELIVERY MODE | v7.4.2 gates: Intakes and deadlines; Evidence and audience

Read PC-V742-GATES-01, Admin outbox S2BR-20261217-88, and UON-READER-CASES.json cases DL-1 to DL-7, DV-1 and DV-2.

Facts, University of Newcastle:
- The international How to apply page (evidence 9952500b) prints, for each 2027 term, the last day to apply and the commencement date. It names its exceptions.
- The postgraduate closing dates page (evidence 564d5d24) is linked from the international section of 66 course pages, names no audience, and gives different dates. Example, Semester 1 2027: 5 February 2027 there, 20 November 2026 on the international page. It must never supply an international closing date.
- readClosingDate reads one date from the course's own page. No setting can name a key dates page.
- readDelivery finds delivery words anywhere on the page, so site menu words give "on campus" for an award the page offers online (097897G).

Approval (delete this line if not approved): I approve Engine-KeyDatesPage and Engine-StudyLocationDelivery by name.

1. Finish the approved Engine-IntakeScopedDeadline first. Build on it.
2. Engine-KeyDatesPage: a per-university setting names an approved key dates page and the words that prove its audience. Bind a closing date only when the course's own page prints the same term and the same start date. Hold named exceptions and conditional intakes. Never read orientation, accept and pay, or arrival dates as closing dates or starts. Keep a separate source reference for each fact.
3. If two approved pages give different dates for the same term and audience, hold.
4. Engine-StudyLocationDelivery: a per-university setting names the block that states study location. Read delivery from that block only.
5. No setting, no change. No names, addresses or dates in code.

Return the exact head, the case results, and the candidate count against UON-2027-INTERNATIONAL-CLOSING-DATES.csv (245 checked intakes, 111 courses, 157 held or already filled).
```

## 3. S1-Build: entry reader and advert items

```
P1 | ENTRY READER UNDER THE HOLD, AND 41 ADVERT ITEMS | v7.4.2 gates: Entry and English; Recovery

Read PC-V742-GATES-01, Admin outbox S2BR-20261217-88, MAINTENANCE-HOLD-REVIEW.md, and UON-READER-CASES.json cases ER-1 and ER-2.

Facts:
- security.aer_section_sweep_v1 has never read a page. The 3 December maintenance hold stops it, yet its schedule reported 138 successful runs in 24 hours. 12 universities have rules; 1,540 of their active courses have no academic entry row.
- 41 pending Newcastle course_entry_first_read items each hold one row from a scholarship advert ("base ATAR of 95+ ... $5,000 scholarship"). While pending, they stop the entry reader from reading those courses. Only the Platform Admin or a registered AER decision adapter may decide them.

Approval (delete this line if not approved): I approve Engine-EntryAdvertReject by name.

1. Bring the approved ECB-4 move of aer-section-read to the container forward. Say whether it can then run without releasing the hold. Do not resume the pipeline.
2. Record a held run as held, not as succeeded.
3. Engine-EntryAdvertReject: the registered adapter rejects a pending course entry item only when every one of its rows matches a setting that lists advert wording. It never approves. Keep the rows, the item and the reason so it can be reversed.
4. Show me the Newcastle preview first. It must list exactly 41 items. Reject nothing until I confirm it.

Return the exact head, the preview and the first failed stage, if any.
```

## 4. SS-Programme-Control: independent check

```
P0 | VERIFY NEWCASTLE CLOSING DATES AND IELTS BAND WRITES

Read Admin outbox S2BR-20261217-87 and -88. S2-Build-Reader prepared both lists, so v7.4.2 needs your independent review.

A. Closing dates, before admission: UON-2027-INTERNATIONAL-CLOSING-DATES.csv, 245 CHECKED rows on 111 courses.
1. Check the five term dates against evidence 9952500b.
2. Check that each course's own international page prints the same term and the same start date.
3. Check the holds: honours awards, named exceptions, conditional intakes, and starts of 18 January and 23 August.
4. Say whether "Bachelor Honours programs" on the page covers every award with Honours in its title. I held all of them.
5. 108 of the 245 closing dates have already passed. Confirm how Website and Zoho show a past closing date.

B. IELTS bands, already written: batch 8cce4a89-b033-4d55-b4fa-e2ca81efc7b3, 158 courses.
1. Check receipts against UON-2027-ENGLISH-BANDS-QUALIFIED.csv: overall unchanged, four bands added.
2. Check that 106657M, 079931D, 102636D and 088062C were not written.
3. Count them as completions of rows already held, not as first fills.

Report by course code any row that fails.
```
