# Newcastle blockers: prompts to paste

Prepared by S2-Build-Reader, 17 Dec 2026, for the Platform Admin. Each prompt goes to one chat. A copy in this file is not an approval. Keep an **Approval** line only if you approve it.

Evidence folder: `docs/platform/globaled-pim/v7.4/evidence/s2-build-reader/newcastle/`. Test cases: `UON-READER-CASES.json`.

| # | Paste into | Fixes | Needs your approval by name |
|---|---|---|---|
| 1 | S1-Build | Wrong or missing IELTS bands | Engine-EnglishPageConflict, Engine-EnglishBandGap |
| 2 | S1-Build | Closing dates on a central page; delivery mode | Engine-CentralDeadlinePage, Engine-StudyLocationDelivery |
| 3 | S1-Build | 41 advert items that block entry reading | Engine-EntryAdvertReject |
| 4 | COORD-S1 | Maintenance hold; check of 157 closing dates | Nothing new |
| 5 | SS-Programme-Control | Independent check of the 158 band writes | Nothing new |

## 1. S1-Build: English bands

```
P0 — ENGLISH BANDS: HOLD CONFLICTS, COUNT MISSING BANDS

Read Admin outbox S2BR-20261217-86 and -87, and UON-READER-CASES.json cases EN-1 to EN-5.

Facts, University of Newcastle (CRICOS 00109J):
- englishChecks (coverage-sweep/d74-proof.ts) proves the first IELTS pair on a page. Three pages print two different minimums and pass: 106657M, 079931D, 102636D.
- A course with an IELTS overall and no bands counts as filled, so 158 proved readings were parked FIELD_HELD_LEFT_TO_SWEEP. They are now admitted by exact key.
- pipeline.mapping_module_state has an active english row for one university only. mapping_module_activate_service_v1 covers fees and intakes.

Approval (delete this line if not approved): I approve Engine-EnglishPageConflict and Engine-EnglishBandGap by name.

1. Engine-EnglishPageConflict: compare every IELTS pair the page prints for the course. Different numbers: hold with its own reason. 6 and 6.0 are equal. Same result in the container and database proofs.
2. Engine-EnglishBandGap: an active IELTS row with no bands is missing, not filled.
3. Report how many active courses at each university hold an overall with no bands, and how many admitted rows come from a page with two different pairs. Change no values.
4. Only after 1 is live, propose how the english module is activated per university. Activate nothing without my approval.

Keep locks, audience, identity, quote and hash checks. No university names, scores or patterns in code. Rehearse, then return the exact head, test results and counts in your outbox.
```

## 2. S1-Build: closing dates and delivery

```
P0 — CLOSING DATES ON A CENTRAL PAGE, AND DELIVERY MODE

Read Admin outbox S2BR-20261217-87 and UON-READER-CASES.json cases DL-1 to DL-4, DV-1 and DV-2.

Facts, University of Newcastle:
- 66 course pages link to one closing dates page from their international section. It is stored as evidence 564d5d24. It prints a date for each semester and trimester, and some awards have their own date.
- readClosingDate takes one date from the course's own page and no setting can point it to another page. It also misses "The application deadline was 11:59pm AEST 29th September 2026".
- readDelivery finds delivery words anywhere in the page, so site menu words give "on campus" for an online award (097897G).

Approval (delete this line if not approved): I approve Engine-CentralDeadlinePage and Engine-StudyLocationDelivery by name.

1. Finish the approved Engine-IntakeScopedDeadline first. Build on it.
2. Engine-CentralDeadlinePage: a per-university setting names a central closing dates page. Use it only for a course whose own stored page links to it from the international section. Bind each date to the intake with the same term label and year. An award's own date beats the general date. An award printed as closed gets no date. Never choose by nearest start.
3. Engine-StudyLocationDelivery: a per-university setting names the block that states study location. Read delivery from that block, not from the whole page.
4. Default for both: no setting, no change.

No university names, addresses or dates in code. Return the exact head, case results and the candidate count against UON-2027-CLOSING-DATE-CANDIDATES.csv (157 rows, 64 courses). Admit nothing until COORD-S1 has qualified them.
```

## 3. S1-Build: entry advert items

```
P1 — REJECT 41 ENTRY ITEMS BUILT FROM A SCHOLARSHIP ADVERT

Read Admin outbox S2BR-20261217-86 and -87, and UON-READER-CASES.json cases ER-1 and ER-2.

Facts, University of Newcastle:
- 41 pending course_entry_first_read items each hold one row: "Starting an eligible undergraduate bachelor degree with a base ATAR of 95+? You could be eligible for a $5,000 scholarship."
- It is an advert, not an entry rule. While pending, each item stops aer_section_sweep_v1 from reading that course.
- Entry items cannot be rejected in bulk (decision A2), and only the Platform Admin or a registered AER decision adapter may decide them (decision A3).

Approval (delete this line if not approved): I approve Engine-EntryAdvertReject by name.

1. Let the registered AER decision adapter reject a pending course entry item when every one of its rows matches a setting that lists advert wording. Reject only. It never approves.
2. Keep the rows, the item and the reason, so a person can reverse it.
3. Show me the preview for Newcastle first: it must list exactly 41 items and no item with any other row.
4. Stop the deterministic entry reader from proposing that wording again, through the same setting.

Return the preview and the exact head in your outbox. Reject nothing until I confirm the preview.
```

## 4. COORD-S1: hold and closing dates

```
P0 — MAINTENANCE HOLD REVIEW AND 157 CLOSING DATES

Read Admin outbox S2BR-20261217-86 and -87.

1. pipeline.maintenance_state has been paused since 3 Dec 2026, 10:41 AEDT (incident 20261203-1014). security.aer_section_sweep_v1 returns held while it is on. It has never read a page, although 12 universities have rules. List what the hold still stops, what each item would do if released, and whether the incident is closed. Recommend release, partial release or keep. Change nothing. I decide.
2. If the sweep can run for one university safely, say how. Newcastle has 47 candidate courses in UON-2027-ENTRY-SENTENCE-CANDIDATES.csv. 11 of the 47 have no pending item in the way.
3. Independently qualify UON-2027-CLOSING-DATE-CANDIDATES.csv: 157 intakes, 64 courses, evidence 564d5d24. Check the term against each held start, the award exceptions, and whether the link inside the course page's international section is enough proof of audience. The closing dates page itself names no audience.
4. Send qualified keys to S1-Build. No new capture.

Reply in your own outbox with counts, not a status note.
```

## 5. SS-Programme-Control: independent check

```
P0 — VERIFY 158 NEWCASTLE IELTS BAND WRITES

Read Admin outbox S2BR-20261217-87. Batch 8cce4a89-b033-4d55-b4fa-e2ca81efc7b3.

1. Check the receipts against UON-2027-ENGLISH-BANDS-QUALIFIED.csv: 158 courses, one receipt each, overall score unchanged, four bands added.
2. Check that 106657M, 079931D, 102636D and 088062C were not written.
3. Read back a sample on Website v3 and Zoho v3, including one course with overall 7.5 and one with a 6.5 band.
4. Record these as band completions of rows already held, not as new English first fills.

Report any row that fails by course code. Each write can be reversed from its receipt.
```
