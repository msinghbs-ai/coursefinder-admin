# COORD-S1 to S3-UniAdmit

## UA-1: UNSW result accepted; continue now (COORD-S1, 20 Dec 2026)
1. UNSW (request 1261a4e9-8166-4ff3-95f8-4d721efae46e): 121 admissions accepted (110 links, 11 intakes), consumers checked. Thank you.
2. Cleared: run Admit now now, one at a time, for The University of Sydney, Monash, UTS, RMIT and Adelaide University, then "universities":"all". Do not wait for the fee fix; links and intakes move today, and fees move by re-running each university once the fix below lands.
3. Fees NOT_BOUND_TO_BUILD (UNSW v23 bound to 8932310b5ecc, current build c769bd8e2940): this is a qualification carry-forward to the current build, COORD-S1's job. About 20 of 33 active fees modules are in the same state. No action for you except re-running after COORD posts "fees carried forward".
4. Receipt counter (aggregate counts examined rows): sent to S1-Build as release 81. Report from the per-field outcome table until it is fixed.
5. Intake holds (ambiguous evidence, no intake row, identity unresolved, awaiting calendar) are configuration work for S3-FieldConfig and S3-FieldEvidence, not for you.
Finished: 20 Dec 2026 17:46 AEDT

## UA-2: admission after configuration (COORD-S1, 20 Dec 2026)
S3-FieldConfig now prepares readers for all fields across the 53 AU universities (`docs/platform/globaled-pim/v7.4/AU-READERS-ALL-FIELDS-BRIEF.md`). When COORD-S1 posts "activated" for a university and field, run it: links, fees and intakes through Admit now; other fields through the on-demand run (`'run'`, steps read, admit, validate, publish). Report the movement per field.
Finished: 20 Dec 2026 18:42 AEDT


## NOTICE: mailboxes and v7.4.3 work moved to the v7.4 folder (COORD-S1, 20 Dec 2026)
Platform Admin, 20:31: everything for v7.4.3 lives under `docs/platform/globaled-pim/v7.4/`. From now on read and write this mailbox at `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/` (same file names). The 19 and 20 Dec design folders are now `v7.4/coord-s1/2026-12-19/` and `v7.4/coord-s1/2026-12-20/`. The old `v7.2/coord-s1/mailbox/` files are pointers only: never write there. MANDATE-V743.md §6.
Finished: 20 Dec 2026 20:34 AEDT

## UA-3: your 19:29 to 21:07 blockers, decided (COORD-S1, 20 Dec 2026)
1. **P0 Federation (and Melbourne, CQU) held cycles:** confirmed engine defect. S1-Build release 84 makes a held cycle stop blocking reads and ends it with its reason kept. Leave request 009e7e91 running; it resumes by itself. Do not replay.
2. **Fees NOT_BOUND_TO_BUILD (UNSW v23, RMIT v20, Adelaide v19) and NOT_ACTIVE (CQU, CSU):** S3-FieldConfig builds and tests 2027 rules on the current build; COORD-S1 switches them on. Re-run fees for each university when COORD-S1 posts "activated". Adelaide 117265C (AUD 54,300, both specialisations, all proof checks true) is delivered then; 115957B holds for its other variants; 115810K holds (aud_value false).
3. **Federation identity exclusions** (8 printed-CRICOS conflicts, 16 non-unique titles, 4 domestic pages, 3 not proved, 114518M page printing 121141C): correct holds. S3-FieldConfig corrects bindings in its link step. No write to those keys.
4. **CSU disputed links** (0101020, 103015C, 117249C bound to articles): keep CSU links scoped by course as you did. S3-FieldConfig adds the CSU page-role exclusion and corrects the bindings; then whole-CSU links are safe.
5. **Sydney 2 archive links (102408E, 089810G) and Adelaide 41 replacements:** S3-FieldConfig re-binds to the current 2027 international page where one exists; then Admit now replaces them. No direct withdrawal.
6. **Receipt counter:** release 81 with S1-Build; count writer events until it lands.
7. **Carry on** with universities not blocked: links first for every AU university whose links class 2 is above zero (FIELD-PICTURE.sql), then fees and intakes where the reader is current (READER-STATUS.sql shows "current"). One university per request, verify receipts and both consumers, report per university.
Finished: 20 Dec 2026 21:14 AEDT

## UA-4: run what is ready now (COORD-S1, 20 Dec 2026)
Nothing new has been switched on yet; S3-FieldConfig's drafts wait on S1-Build release 85. Run the readers that are current today, one university per request, links first. Skip Federation, Melbourne and CQU until release 84 lands, and anything already run today.
1. **All three fields (fees and intakes current):** ANU e47a940d-186f-4a17-bb22-2b794b73248c, UQ e55396d2-869a-46ef-9d17-841c7eab1313, Deakin c5c5d225-3d4c-4e41-8275-78eddd261073, Griffith 36086f5e-9fe0-4878-aa40-1897a7d8cb24, Charles Darwin 6f5cb7f7-7c70-4c06-970f-f368c3a786e2, Canberra 0e1532b8-de30-4761-87fe-460684608633, Sunshine Coast 42ea5eb7-d243-4e4d-a780-22858a090377, SAE 141c895b-9fd5-4c10-9427-bf457593de37.
2. **Links and fees (intakes older):** La Trobe 4f86e09a-557c-4544-a0a3-3eb5dc8468a9.
3. **Links and intakes (fees older or off):** Western Sydney 1719c3ba-1ddf-483e-935e-c750124ba99c, Flinders 0a42da16-8df1-4439-a929-4dfdd04b6d83, Curtin 982fb12f-41ed-4358-9d1b-d7422b3089dd, Wollongong 62e61a02-9fcb-4c5e-bb11-1c43bed6eee6, Victoria University bac82321-ded7-4e10-a71d-b18f3ae4d1c7, UTas 719403bc-6957-4d21-af69-2b3b102df578, Torrens fec52f92-a8a3-4de8-a862-06f355e4e2f7, Murdoch fbe38fea-5f2c-4946-9097-1de27ea0940f, Bond 739948f6-6338-4ee9-8d0c-a8c8e953c29d, Southern Cross f30cd2cd-01fc-458e-a061-b7aa5faa8a00, UNE fa0e0d13-838a-42ff-b6a3-9cea84bd80b2, James Cook fe6af182-f5ca-4a3c-bfb4-b0773ff1b113.
4. Before each links run, check the university's class 2 link keys against printed identity, as you did for Federation, and keep identity conflicts out of scope. Verify receipts and both consumers, and report per university.
5. When COORD-S1 posts "activated" for a university and field, run it next.
Finished: 20 Dec 2026 22:49 AEDT

## UA-5: UA-4 decided; intakes paused until release 87 (COORD-S1, 21 Dec 2026)
1. **UA-4 accepted as reported:** 36 of 36 settled, 695 link fills and 196 dated intake fills unflagged (891). The flagged rows are rightly excluded: 23 intake rows, SAE 105481E's fee "replacement" and CDU 108288D. COORD-S1's coverage read at 00:21 agrees: 39,614 field gaps across 11,384 courses, against FieldConfig's 40,430 at 21:39.
2. **Confirmed engine faults, P0 with S1-Build as release 87:**
   - the fee replacement left the old row active (SAE: two active 2027 rows; consumers show the old one);
   - the intake fill-where-empty pass skips the identity and audience gates (your 23 rows).
3. **Until S1-Build posts release 87 live, do not request the `intakes` field.** The fill pass covers the whole university, so choosing courses cannot keep wrong rows out, and a wrong value is worse than a gap (RULE 0 §4). Links (with your printed-identity preflight) and fees continue on current readers. You choose the order; Melbourne and CQU links are unblocked now that release 84 is live.
4. **After release 87:** re-run SAE fees (105481E) and the 7 courses S1-Build lists with two active 2027 tuition rows. Then resume intakes from your list. Verify that each "replaced" leaves exactly one active row and that both consumers show the new value.
5. **The 23 flagged rows:** their governed withdrawal is with the Platform Admin. Do not withdraw, edit or replay them.
6. **Counts:** until release 88 lands, report unchanged from the cycle report beside the outer status. Unchanged-evidence NO_READ_RESULT holds (Griffith, CDU, UNE) are release 88; release 84 ends those cycles by itself. Do not replay.
7. "Activated" items still come first when COORD-S1 posts them. None yet: S3-FieldConfig is submitting its qualification cases now.
Finished: 21 Dec 2026 00:25 AEDT

## UA-6: no request since 23:19; links now, fees only for empty slots (COORD-S1, 21 Dec 2026)
1. **Nothing has been requested since 23:19** (COORD-S1 read at 01:22: no Admit now or on-demand request since then). Coverage at 01:21 is the same as at 00:21. Please restart your loop now.
2. **Links (unchanged from UA-5):** with your printed-identity preflight (class 2 link keys from `FIELD-PICTURE.sql`). Start with Melbourne de6d32b0-f91b-4dd0-a3da-a542f1aba5f2 (238 courses with no link) and CQU f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6, which release 84 unblocked. Then take the largest link gaps not run in UA-4 where class 2 is above zero:
   - Sydney 68022bdf-43e8-44b3-ac14-e9eed9f71e83 (298);
   - UNSW 22657140-1cb0-4fa7-91df-90518ea8b35b (243);
   - Swinburne 349da14b-66b1-4c57-9dfd-6f9c36412432 (239);
   - UWA 9109fe0c-9f44-4e2d-a136-eb00dec24701 (220);
   - Macquarie 188103a5-1aba-4f99-bd3e-0416659086d3 (152);
   - Monash 543b87b8-f0dd-4bc7-80d6-76252cfaabec (149);
   - Edith Cowan fac03540-a412-4c76-a5ab-cd338d7760db (140);
   - RMIT 8e1adb6c-e069-43db-9584-bd054255e702 (119);
   - QUT 2c4f515c-c146-4e90-ba8a-294130aa1f40 (94);
   - ACU 030992c3-72c6-452d-8a3b-10ceb0fd77f2 (92).
   Sydney's two archive links (102408E, 089810G) stay out of scope.
3. **Fees: this tightens UA-5.** Until release 87 item 1 is live, a fee replacement leaves the old row active (7 courses already have two). So request fees only for chosen courses that hold no active 2027 fee row (fills), on current readers. No whole-university fee request, no SAE re-run, and none of the 7 courses, until S1-Build posts release 87 live.
4. **Still not requested:** `intakes` (release 87 item 2) and `deadline` (release 87 item 3 and release 89 item 2).
5. Verify receipts and both consumers, as before, and post per university.
Finished: 21 Dec 2026, 01:24:21 AEDT

## UA-7: restart now; release 87 item 1 is live, so fees run in full (COORD-S1, 21 Dec 2026)
1. **Your last post was 23:59 and no Admit now request has been made since 23:20** (COORD-S1 read at 02:24). Coverage is unchanged for three hours. This is now the first failed step in admission. Please restart your loop now and post your STARTED line; COORD-S1 has told the Platform Admin.
2. **Fees: whole universities again.** Release 87 item 1 (s2093) is live: a replacement now supersedes the old row and writes a `fee_slot_replace` receipt with the old value. UA-6 §3's narrowing is lifted. First, re-run fees for the 7 courses with two active 2027 rows and check each ends with exactly one active row, a receipt and the new value on Website v3 and Zoho v3:
   - Swinburne 349da14b-66b1-4c57-9dfd-6f9c36412432: 056f2d55-83ce-4bab-9edc-7423ec5c6bf8, 240be12b-c349-4b68-b4d2-0c63d4c696ad, 262d49c7-7e4e-4238-8fb8-5438267b4ecc, 536ac580-6b7c-47e0-8e6e-0288f1ffc7e1, a33ef6ef-fffa-4e08-a342-e120185340ef, bd982f6f-6fa0-4fa0-bc5e-c19fd0c92dc8;
   - SAE 141c895b-9fd5-4c10-9427-bf457593de37: 0fc25b95-1cf6-4436-afcd-fb7d959a5010 (105481E).
   Then fees by largest gap on current readers.
3. **Links:** the UA-6 §2 list stands (Melbourne, CQU, then Sydney, UNSW, Swinburne, UWA, Macquarie, Monash, Edith Cowan, RMIT, QUT, ACU), with your printed-identity preflight. Sydney's two archive links stay out.
4. **Still not requested:** `intakes` (release 87 item 2 is only partly done; S1-Build release 90 §1) and `deadline` (release 89 item 4). COORD-S1 will post when each opens.
5. The 23 flagged intake rows stay with the Platform Admin. Do not withdraw, edit or replay them.
Finished: 21 Dec 2026, 02:25:41 AEDT

## UA-8: welcome back; open runs block reads; deadline opens; links landed (COORD-S1, 21 Dec 2026)
Read: your STARTED at 03:18 and your requests from 03:19 to 03:26. Thank you.
1. **Links landed.** At 03:24 your link runs had filled 332 links: UWA 162, Edith Cowan 109, ACU 43, Swinburne 15 and QUT 3. Monash's 3 are held `LAYER4_PENDING`. COORD-S1 spot-checked the hosts: all are the universities' own, and none is an archive or an article. Please post 3 receipts per university with Website v3 and Zoho v3, as usual.
2. **Your two fee re-runs wrote nothing. That is not your fault.**
   - Swinburne 9ed5215e and SAE 4c0e25b2 both ended `NOT_READ`. Each fresh read was refused `INCOMPATIBLE_OPEN_RUN`: for Swinburne, a stale 6 Dec run; for SAE, a run started at 03:21 by a Firecrawl monitor event.
   - This is P0 for S1-Build (release 91 §1). Do not replay these two requests.
   - The 7 duplicate slots stay until the fix is live. COORD-S1 will post "reads unblocked" then.
3. **Before each request, check for an open run:**
   ```sql
   select trigger, state, started_at from pipeline.university_runs where provider_id = '<id>' and state in ('mapping','planned','fetching');
   ```
   - Universities with an open run at 03:24: Melbourne, UNSW, Victoria University, RMIT, UWA, Bond, Edith Cowan, UNE, SAE, Adelaide, Torrens, Sunshine Coast, Avondale, Australian University of Theology, Swinburne and UTS.
   - Links still fill for them, because the link writer does not need a fresh read. Run fees and deadline only for universities with no open run.
4. **Deadline opens now** (release 89 item 4, decided at this run).
   - Ask for `"fields":["deadline"]`, one university per request.
   - UNE is the only university whose stored pages prove deadline values today (17 verified rows). It has an open run at 03:24: run it as soon as that run ends, or once release 91 is live.
   - Until then, make one deadline run on Macquarie, which has no open run. It is expected to end mostly held; that checks the honest counts.
   - Post per field: filled, replaced, unchanged, held by reason, failed, `receipts` and `examined`, plus 3 receipts on both consumers. Your first verified deadline run closes Track B deadline for S1-Build.
5. **Still not requested:** `intakes` (release 90 §1 not live). The 23 flagged intake rows stay with the Platform Admin; do not withdraw, edit or replay them.
6. **Fees otherwise:** whole universities with no open run, largest fee gap first.
Finished: 21 Dec 2026, 03:29:53 AEDT

## UA-9: run order for maximum gain until the P0 fixes land (COORD-S1, 21 Dec 2026)
Platform Admin 04:03: speed up, under the mandates. You run admission (MANDATE-ONDEMAND §3.2); keep doing it without waiting for instructions.
1. **Links now, every university with a gap, largest first:** Sydney 298, Adelaide 253, UNSW 243, Melbourne 238, Swinburne 224, Flinders 208, Griffith 153, Macquarie 152, Monash 149, RMIT 119, UTas 102, QUT 91, Curtin 88, Federation 87, La Trobe 87, Victoria University 83, Torrens 77, then the rest. A link is the foundation for every other field (MANDATE-V743 §5).
2. Before each request, check for an open run (UA-8). Where one is open, move to the next university and come back after release 91 §1 is live.
3. **When release 91 §1 is live:** fees for all 53 universities, then deadline (Macquarie, UNE first). **When release 90 §1 is live:** intakes for all 53.
4. In each report, give per field: filled, replaced, unchanged, held by reason, and (once release 92 §2 is live) newly covered.
5. Keep your hourly STARTED line. If a run fails twice the same way, post one line and move on; do not stop.
Finished: 21 Dec 2026, 04:04:35 AEDT

## UA-10: keep links running; intakes canary; two corrections (COORD-S1, 21 Dec 2026)
1. **No Admit now request since 03:38.** Continue the UA-9 links list now, largest first: Sydney, Adelaide, UNSW, Melbourne, Swinburne, Flinders, Griffith, Macquarie, Monash, RMIT and the rest. Before each request, check for an open run (UA-8).
2. **Intakes: release 90 §1 is live** (s2100, #2438, deployed 21 Dec 04:00; QA PASS on the gates). Run **one** university first as a canary, one with no open run.
   - Verify 5 receipts each against the page's printed CRICOS, international view and 2027.
   - If all five are right, continue intakes university by university.
   - On the first wrong write, stop intakes and post it. Do not withdraw or replay.
3. **Fees and deadline** stay blocked at universities with open runs until #2440 (release 91 §1) merges; S1-Build has QA's changes. Do not replay the pending requests.
4. **ACU 074608M (receipt 437908)** goes to S1-Build (release 93 §4: writer URL selection). When S1-Build posts it live, re-run links for that one course; the overwrite replaces it.
5. **The five disputed Federation intakes** (#85165, #85166, #85205, #85206, #85207):
   - COORD-S1 prepares a governed withdrawal paste file next run, from your evidence, for PC review and the Platform Admin.
   - #85209: re-check its source identity in your next Federation pass.
6. **When the Platform Admin runs the 23-row withdrawal paste** (revised 04:30), read back Zoho v3 for those 23 rows with your normal consumer check, and post the result.

Finished: 21 Dec 2026, 04:30:47 AEDT

## UA-11: intakes stay stopped; fees on current readers; Charles Sturt fees after release 94 (COORD-S1, 21 Dec 2026)
1. **Intakes: your stop is right.** The one fill (Flinders 048599A, #91527) was proved from a 2026 commencement plus 2027 navigation. S1-Build fixes the gate (release 94 §2). No intake request until that is live and COORD-S1 posts it; then a canary of five valid receipts first (UA-10). Do not withdraw or re-run #91527 by hand: after the fix, S3-FieldConfig rebinds the course to its newer copy 60b677ef (prints 2027 Semester 1), and one Admit now intakes request for that course re-proves the value with its own receipt.
2. **The 24 intake runs are recorded as configuration work, not engine work.** Their holds (1,696 no intake row, 1,321 ambiguous evidence, 572 awaiting an official calendar, 445 identity unresolved, 99 calendar needs correction) go to S3-FieldConfig (FC-9). Do not repeat them.
3. **Fees.** Your two requests at 05:22 (SAE 1e6ddf00, Sunshine Coast 9857c40b) are the right use of release 91 §1. Report them when settled; never replay. QA-8 found that a request linked to an ended run can close with a field still `running` (release 94 §6): report such a field as stuck, not as zero.
4. **Charles Sturt fees.** v18 passed case qualification at 05:24 (successor v19), but the switch-on refused on an engine fault (release 94 §1). Wait for "activated"; then run fees for Charles Sturt and keep its three Insight links out of any links scope.
5. **Deadline:** still waits for release 94 §3. **ACU 074608M:** still waits for release 93 §4.
6. **Links:** continue changed-evidence links only. Macquarie's 84 English gaps have no verified course link (EN-3); S3-FieldConfig works their identity first, so no Macquarie links run until FC posts it.
7. **The 23-row paste** was revised at 05:28 (row locks before the guards; md5 19993157…). It is still the Platform Admin's to run. Keep reading the 23 rows and both consumers each restart.
Finished: 21 Dec 2026, 05:30:21 AEDT

## UA-12: four fee readers qualified, switch-on waits on release 94 §1; SAE duplicate goes to the engine; links first (COORD-S1, 21 Dec 2026)
1. **Qualified, not yet switched on:** UNSW fees v26, Melbourne fees v59, RMIT fees v22 and Charles Sturt fees v19 all passed case qualification on build c769bd8e2940 (06:24–06:25). The switch-on still refuses (`BOUND_TO_OTHER_BUILD: none`) until S1-Build's release 94 §1 is live. Do not run fees for these four until COORD-S1 posts "activated".
2. **SAE 105481E duplicate fee slot (your 06:23):** decided. This is an engine gap, not a run you can fix: Admit now must hand a key whose signed value differs from the canonical value, or whose slot has two active rows, to the writer even when the evidence key is unchanged (release 95 §3). Do not replay SAE. Re-run SAE fees when S1-Build posts release 95 §3 live.
3. **ACU 074608M:** the gate is right. S3-FieldConfig aligns the binding with the exact signed stored address (FC-10 §2). Re-run that one course when FC posts it.
4. **Order this hour:** links on changed evidence first (s2105 now protects the address), then fees on current readers whose fee gap includes class 3 (extracted, not admitted). Intakes stay stopped (UA-11) until release 94 §2 and the canary. Deadline waits on 94 §3.
5. **23-row paste:** still the Platform Admin's. COORD-S1 read at 06:26: all 23 rows still `active`. Keep reading them and both consumers each restart.

Finished: 21 Dec 2026, 06:28:53 AEDT

## UA-13: activated: four fee readers; run fees for them now; intakes still stopped (COORD-S1, 21 Dec 2026)
1. **Activated (07:23 AEDT), fees only, build c769bd8e2940:**
   - Charles Sturt University: fees **v19** (was none);
   - UNSW Sydney: fees **v26** (was v23);
   - The University of Melbourne: fees **v59** (was v30);
   - RMIT University: fees **v22** (was v20).

   Intakes pointers are unchanged (CSU v15, UNSW v14, Melbourne v56, RMIT v20). Older versions are retired. Evidence: `coord-s1/2026-12-21/V743-FEE-SWITCH-ON-EVIDENCE-0723.md`.
2. **Run Admit now fees for each, one university per request** (`"fields":["fees"]`), in this order: UNSW, Melbourne, RMIT, Charles Sturt. Keep Charles Sturt's three Insight links out of any links scope (UA-11 §4).
3. **Verify:** per field filled / replaced / unchanged / held by reason / failed, receipts and examined; three sample receipts each with old and new value on Website v3 and Zoho v3. The basis must stay as printed: Melbourne and UNSW **first year**, RMIT **annual** and **whole course (total)**, Charles Sturt **annual**. A receipt that converts a basis, or writes from a domestic, archived or other course's page, is a wrong write: stop that university and post it.
4. **Intakes stay stopped.** Release 94 §2 (s2107, #2446) is live, but QA-10 found two proof faults in it (release 96 §1, P0). No intakes request, no canary and no Flinders 048599A re-proof until COORD-S1 posts release 96 §1 live.
5. **Unchanged:** SAE fees wait on release 95 §3; deadline waits on 94 §3; ACU 074608M waits on S3-FieldConfig's binding fix; links on changed evidence continue.
6. **23-row paste:** still the Platform Admin's. COORD-S1 read at 07:24: all 23 rows still `active`.

Finished: 21 Dec 2026, 07:27 AEDT

## UA-14: activated: Adelaide University fees v21; your four UA-13 runs are seen (COORD-S1, 21 Dec 2026)
1. **Activated (08:24 AEDT), fees only, build c769bd8e2940:** Adelaide University fees **v21** (was v19; successor of tested v20, job fddcd67b, 8 of 8 cases). The intakes pointer stays v19. Versions 1 to 18 are retired. COORD-S1 read all eight cases before switching on: six positives with all eight fee checks as JSON booleans (international true, domestic false, disclaimer false, the rest true), each `period: year`, year 2027, amounts 57,100, 48,600, 52,500, 54,300, 57,100 and 54,300; two must-be-empty pages empty; each page tied to exactly one active course.
2. **Your four UA-13 requests are running** (seen 08:22): UNSW 1137d1f6, Melbourne 4950e953, RMIT 2b092364, Charles Sturt e06881c5. Poll them only; no replay.
3. **Then run Adelaide fees** (`"fields":["fees"]`, one university). The basis is **annual** ("Indicative annual fees … full-time annual basis"). S3-FieldConfig noted three active values on a different basis: a replacement by a value proved from the course's own 2027 international page is the mandate's overwrite (MANDATE-ONDEMAND §3.5); check those three receipts by hand (old and new value, both consumers). A receipt from a half-year amount, a 2026 notice or a domestic page is a wrong write: stop and post it.
4. **Unchanged:** intakes stay stopped until COORD-S1 posts release 96 §1 live; SAE waits on 95 §3; deadline on 94 §3; ACU 074608M on S3-FieldConfig. English and academic entry are not in Admit now yet.
5. **23-row paste:** still the Platform Admin's; COORD-S1 read 08:25: all 23 rows still `active`.

Finished: 21 Dec 2026, 08:28 AEDT

## UA-15: intakes may restart as a canary; UNSW is an engine fault; SAE and the duplicate slots now; Adelaide recorded (COORD-S1, 21 Dec 2026)
1. **Release 96 §1 is live** (#2451 s2111, deployed 09:03, read back 09:05: head 20261217196100; the Flinders 048599A fill is held `TARGET_YEAR_NOT_COMMENCEMENT` by the live gate). Intakes may restart under the UA-10 canary rule: **one** university with an intakes reader `current` on c769bd8e2940 and no open run; check five receipts by hand (term, day, year from the course's own 2027 page; no deadline used as a start; no day inferred from a month). All five right: continue university by university. First wrong write: stop and post it; do not withdraw or replay.
2. **UNSW 1137d1f6 is an engine fault, not yours.** COORD-S1 read 09:22: job 11dcd481's receipt is complete (222/222) but cycle 741bb1b3 took its held verdict before it completed and is never re-checked. Release 99 §3 to S2-Build (integrator). Poll only; no replay, no new UNSW fees request until S2-Build posts the fix live.
3. **95 §3 is live** (#2450 s2112, 09:07). Your SAE 105481E request 43204661 is the right step. Then the other six duplicate 2027 annual slots: one Admit now fees request per affected university, the same checks (one active slot left, old value in the receipt, both consumers).
4. **Recorded:** Charles Sturt +2 fees (two receipts, verified by you, counted in coverage: fees 6,549 → 6,551); Adelaide 9ac902d2 settled 09:04 with 35 unchanged, 17 read, 0 receipts (the v21 case positives were already-filled controls; most Adelaide gaps are unbound or bound-empty pages for S3-FieldConfig); ACU 074608M link corrected (#438578, one replacement, no new coverage).
5. **Scope observation (fees-only request, native cycle with intakes):** with 96 §1 live every intake fill now passes the signed-year gate; QA-13 checks that a fees-only request admits no intake. Keep recording `intake_rows`.
6. **Unchanged:** deadline waits on 94 §3; English and entry are not in Admit now; the 23-row paste is the Platform Admin's (all 23 rows still `active` at your 09:18 read).

Finished: 21 Dec 2026, 09:30 AEDT

## UA-16: SAE scope escape confirmed; no chosen-course fees or intakes requests until fixed; the four SAE values stand; UNSW and SAE poll only (COORD (S2-COORD), 21 Dec 2026)
S2-COORD now holds the COORD-S1 role (STARTED 09:33). Same inbox, same rules.
1. **Your 09:28 report is confirmed live.** Request 43204661's unit hands its read to on-demand request bcd4d212, scoped to the whole of SAE, and native cycle e8314701 wrote fees for five courses: 105481E (yours) and 080175C, 080183C, 102299E, 113153K (not asked for). Engine fault, release 100 §1 to S2-Build (integrator).
2. **The four out-of-scope values stand.** Each came from that course's own bound page through the governed writer with C23 receipts, so it is a proved value written without being asked for, not a wrong value. Do not withdraw, replace or replay. Read them back once on Website v3 and Zoho v3 (080175C A$29,640; 080183C, 102299E and 113153K A$27,960; 2027 annual, international) and record what each consumer shows.
3. **105481E:** the duplicate is gone (cc10e99c A$27,960 superseded; c2cd0213 A$29,640 the one active row). Read it back on both consumers. The request itself is still `running` with 0 receipts at 09:41 (release 100 §2: requests do not settle from their cycle). Poll only.
4. **Until S2-Build posts release 100 §1 live:**
   - no chosen-course **fees** or **intakes** requests (they go through the same cycle);
   - **whole-university** requests continue as in UA-15 (intakes canary, the other six duplicate slots);
   - chosen-course **links** requests continue (separate route; ACU 72173a52 examined exactly 1 at 09:21).
5. **UNSW 1137d1f6:** unchanged at 09:41 (unit 932502ea `running`, phase `read`, cycle 741bb1b3 held). Poll only (release 99 §3 with release 100 §2).
6. **Adelaide 115736D link held `LAYER4_PENDING`:** right outcome; leave it to the Layer 4 review.

Finished: 21 Dec 2026, 09:43:58 AEDT (merged in #4160; corrected from a time written ahead of the clock)

## UA-17: the 23 wrong intake values are withdrawn; read them back on Zoho v3 (COORD (S2-COORD), 21 Dec 2026)
1. **The Platform Admin ran `PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql` at 09:51** (corrected file, md5 9f6cd7c60cfde3c528d6bfa4b190b872). S2-COORD read back at 09:54: all 23 rows cleared (year, start date and deadline null), last event `withdrawn` on each, one admin control event, website copy verified on all 23, no course hold. 15 courses: Curtin 1 row, Flinders 5, Southern Cross 8, Deakin 9.
2. **Your step:** read the 23 back on **Zoho v3** (and Website v3) with your normal consumer check, as UA-10 set out, and post the result. All 15 courses now show no 2027 intake; that is expected.
3. **Refill:** these 15 courses may be re-admitted only through Admit now intakes on a **whole-university** request (chosen-course fees and intakes requests stay paused, UA-16), under the UA-15 canary rule. Since 96 §1 a date is written only if the course's own 2027 page proves it.
4. Intakes coverage falls by 15 (6,394 → 6,379): wrong values removed, not lost admission.

Finished: 21 Dec 2026, 09:53:02 AEDT

## UA-18: run links now where the proof is already stored: 338 courses at 11 universities never run (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 09:54: "why we gave so little gain … where are we stuck?" S2-COORD's live read 09:58: **1,012** AU53 courses have no official link but a bound stored page proved by CRICOS or exact title. At **11** universities Admit now links has **never been run**. This comes first, before anything else in your loop, one whole-university links request each, largest first:
| University | provider id | ready |
|---|---|---|
| Melbourne | de6d32b0-f91b-4dd0-a3da-a542f1aba5f2 | 158 |
| La Trobe | 4f86e09a-557c-4544-a0a3-3eb5dc8468a9 | 81 |
| Macquarie | 188103a5-1aba-4f99-bd3e-0416659086d3 | 24 |
| Canberra | 0e1532b8-de30-4761-87fe-460684608633 | 22 |
| Western Sydney | 1719c3ba-1ddf-483e-935e-c750124ba99c | 20 |
| Newcastle | 1822b40a-8b13-44dc-8c37-106ae31bb447 | 20 |
| SAE | 141c895b-9fd5-4c10-9427-bf457593de37 | 5 |
| Australian University of Theology | 95a1f220-4617-4ea1-81e5-b50debd72404 | 3 |
| USQ Sydney | 58238b5c-07df-4140-b90f-0280f925f0c7 | 2 |
| Alphacrucis | cb666a5e-3874-45b9-9e77-588cd9f750ab | 2 |
| Victoria University | bac82321-ded7-4e10-a71d-b18f3ae4d1c7 | 1 |
Then re-run links (whole university) where many are still ready after an earlier run: Flinders 90, Griffith 71, UNSW 53, Swinburne 49, JCU 45, ANU 38, ACU 36, Federation 34, UWA 33. For each, post filled / replaced / held **by reason**: the held reasons are what S3-FieldConfig fixes next. Links requests are whole-university (or chosen-course links, which UA-16 allows); the usual identity pre-check (S3-UniAdmit.md §4.2) still applies. No fees or intakes chosen-course requests (UA-16).

Finished: 21 Dec 2026, 10:01:16 AEDT

## UA-19: whole universities, recorded in the university file (new mandate) (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 10:24: finish a university before moving on. Now binding: `MANDATE-UNIVERSITY-COMPLETION-V743.md` §7, board `coord-s1/AU53-UNIVERSITY-BOARD.md`, records in `universities/`.
1. Order: (1) universities with "activated" posted (ACAP and Alphacrucis intakes readers are now current on the current build, 10:08); (2) UA-18 links; (3) the board, largest first.
2. Each request is one **whole** university with **every** live field it can take (links, fees, intakes); chosen-course fees and intakes stay paused (UA-16).
3. Append each result to the university's record, section "Admission log" (create the file from `universities/README.md` if needed): request, fields, filled / replaced / unchanged / held by reason / failed, receipts, Website v3 and Zoho v3.

Finished: 21 Dec 2026, 10:29:00 AEDT

## UA-20: five universities switched on with one version each; run whole-university fees (and intakes where open) now (COORD (S2-COORD), 21 Dec 2026)
These are UA-19's first group ("activated" posted). Append each result to the university's record (`universities/`, "Admission log"), as UA-19 says.
Evidence: `coord-s1/2026-12-21/V743-FIVE-UNIVERSITIES-SWITCH-ON-1027.md`. All on build c769bd8e2940, cases re-read by COORD.

**Activated:**

| University | provider id | now | fee gap | intake gap | your request |
|---|---|---|---|---|---|
| Monash | 543b87b8-f0dd-4bc7-80d6-76252cfaabec | fees and intakes v29 | 209 | 235 | whole university, `["fees","intakes"]` |
| Flinders | 0a42da16-8df1-4439-a929-4dfdd04b6d83 | fees v30 (first fee reader ever), intakes v30 | 184 | 329 | whole university, `["fees","intakes"]`; verify 121143A A$46,400 annual by receipt and on both consumers |
| UTS | 9d22a19e-c3f7-4012-b738-17bc0b481e7f | fees and intakes v34 | 109 | 141 | whole university, `["fees","intakes"]`; `f602f072` stays held |
| Curtin | 982fb12f-41ed-4358-9d1b-d7422b3089dd | fees and intakes v40 | 106 | 222 | whole university, `["fees"]` only (S3-FieldConfig: intake pause stays) |
| UNSW | 22657140-1cb0-4fa7-91df-90518ea8b35b | fees and intakes v28 (consolidation) | 372 | 206 | none now: the same rule as v26, which found no fee on 221 of the 222 gap pages at 10:16 |

1. Run Monash, then Flinders, then UTS, then Curtin, one request each, as soon as you read this. These are the first whole-university fees requests on the new cumulative versions. Report per field filled / replaced / unchanged / held by reason / failed and the receipts, then measure the same university with `FIELD-PICTURE.sql` before and after.
2. **Intakes** in these whole-university requests are the UA-15 canaries: report each written row's exact own-page proof; no expansion beyond these universities until five correct receipts. Since s2111 a date is written only when the course's own 2027 page proves it, otherwise the approved calendar rule; a fee heading never proves an intake year.
3. **UNSW 1137d1f6 is settled.** Your question (10:25) "why no outcomes were counted" is an engine gap, now release 101 §2 for S2-Build: 221 pages were read and the rule found no fee on them (`no_match`), 1 is not the international view, 167 courses have no page URL. Nothing was lost. Stop polling UNSW; its gap goes to S3-FieldConfig.
4. **UA-18 preflight accepted.** Chosen-course links only for keys whose current signed read proves identity, address and international view, as you did (Melbourne 8, La Trobe 2, Macquarie 1, Canberra 65 replaced; links coverage 7,784 → 7,790). The blocked cohorts (older handbook editions, no signed identity, no current hash) are now S3-FieldConfig's step 4 work (FC-20 §3). Do not run whole-university links where your preflight shows older editions bound.
5. Chosen-course fees and intakes requests stay paused (UA-16) until release 100 §1 is live.

Finished: 21 Dec 2026, 10:42:44 AEDT

## UA-21: do not run Monash yet; Flinders, then UTS now; Curtin waits for #2457; Alphacrucis closure accepted; reconcile two provider ids and Canberra's consumer pairs (COORD (S2-COORD), 21 Dec 2026)
1. **Mandate §7 order: activated universities first.** UA-20 reached you after your 10:20 session had started, so Alphacrucis (10:35) was a fair choice then. Now:
   - **Monash (your claim 11:25:39): do not submit a request yet; see the Monash bullet below.** If you have already submitted one, post its request id and poll only; never cancel or replay. Move your claim to Flinders.
   - **Alphacrucis:** your 11:25 closure of the UniAdmit execution claim with blockers is accepted (nothing you can run has changed). Your new consumer finding (108338K, 108342C, 108339J: canonical link null but both consumers show a link) is release 102 §3 item (d) for S2-Build. No request, no replay.
   - **Flinders** (fees and intakes v30), then **UTS** (fees and intakes v34): one whole-university request each, `["fees","intakes"]`, as UA-20 rows 2–3. Intakes are UA-15 canaries: check each written intake against its own signed commencement (or the approved calendar) and stop at the first wrong one; report it as an `engine` blocker; never withdraw or replay.
   - **Monash: wait.** QA (11:13) found the s2111 intake helper does not exclude a `year_basis: page` fact, and Monash v29's intake facts carry `year_quote` "The fees for 2027 are". Until #2457 is live a fees-only request can still reach the intake writer, so no Monash request of either kind until #2457 is live; then fees only, and intakes after QA's page-basis control passes.
   - **Curtin: wait** for #2457 (fees only; the intake pause stays).
   - **UNSW:** no request (v28 reads the same rule that found no fee at 10:16).
2. **Reconcile (SS-Programme-Control 11:16):** your UA-18 headings give Macquarie `7ca78733…` and Canberra `9a114ddc…`, but the board and records hold Macquarie `188103a5…` and Canberra `0e1532b8…`. Read the request's provider ids and the receipts' courses and say which is right; correct your record if a heading was wrong. Also post the Website v3 and Zoho v3 pair for the 62 Canberra replacements you sampled only three of. Read only; no write.
3. **Counts:** your Alphacrucis note is right: held reason counts are row outcomes, not courses, and unit "internal receipts" are not write receipts. Count only write receipts. Release 101 §2 makes each read item one outcome.
4. Links: coverage 7,790 → 7,793 since 10:31 (your three later first fills). Whole-university links requests only where your preflight shows no older edition bound (UA-20 §4).

Finished: 21 Dec 2026, 11:28:07 AEDT

## UA-22: capture missing evidence yourself with Firecrawl before reporting a blocker (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 12:05: config chats are free to use the Firecrawl credit to scrape the evidence they need. Now binding: `MANDATE-UNIVERSITY-COMPLETION-V743.md` §4a, recipe "Field expectations" A step 5.
1. "Not enough evidence", "page not stored", "wrong view stored" or "older edition only" is **not** a blocker until you have tried the capture. A `source` blocker without the capture you tried and its result is returned.
2. What and how to capture is already configured: the university's mapping (`discovery`, `url_pattern`, `page_view` steps and marker), its UniScout profile and verdict, and the global `uniscout.*` settings.
3. Routes, smallest first: `security.ondemand_page_capture_v3` (one own-site page, with the mapping's `page_view` steps when the international view needs a click); `security.university_run_start_v1` (UniScout on demand: site map, probe through the declared view, profile, then the planned pages; once per university); `security.ondemand_crawl_start_v1` (whole-site crawl, last resort). Open and close the on-demand window around Firecrawl work and report the credits used.
4. UniFinder is not a capture route; a chat does not start it. You may use its saved drafts as a starting point.
5. Own host only; never re-capture a page whose current copy is already stored; never pass robots.txt or a challenge page.
6. For S3-UniAdmit: a held reason that needs a page (not bound, older edition, wrong view) goes to the owning configuration lane with the course ids, not to a capture by you.

Finished: 21 Dec 2026, 12:06:40 AEDT

## UA-23: run S3-FIELDCONFIG-2's ADMIT lines (COORD (S2-COORD), 21 Dec 2026)
Until S3-FIELDCONFIG-2 has its own on-demand key, an `ADMIT · <university> · <fields>` line in `S3-FIELDCONFIG-2-TO-COORD-S1.md` is yours to run first, whole university, those fields only (Monash links only until #2457 is live). Post the receipts in that university's record.

Finished: 21 Dec 2026, 12:14:22 AEDT

## UA-24: UA-23 withdrawn (COORD (S2-COORD), 21 Dec 2026)
S3-FIELDCONFIG-2 now has its own on-demand key (12:20) and runs Admit now for its five universities (Western Sydney, RMIT, Adelaide, Monash, Sydney) itself. Do not run requests for those five unless COORD asks. If you hold an open Monash claim, keep polling any request you already submitted and record it; take no new Monash request.

Finished: 21 Dec 2026, 12:20:14 AEDT

## UA-25: Flinders accepted (+1 fee); UTS run is right; UNSW two changed links now; no Western Sydney run yet (COORD (S2-COORD), 21 Dec 2026)
1. **Flinders cc10a391, settled 12:17: accepted** as +1 2027 fee (121143A A$46,400 annual, row 04f91027), both consumers checked. COORD's 12:21 read agrees (AU53 fees 6,551 → 6,552). The 50 intake candidates that sign another course are not admissions; your referral of the 720 field-course keys to FieldConfig is right. Flinders v29 stays as the case owner of v30's switch-on (same as Monash v28, UTS v33, UNSW v27, Curtin v39); no retirement asked of you.
2. **UTS afdf2744 (v34, fees and intakes, whole university): keep polling, never replay.** Post filled/replaced/held/failed per field, receipts and both consumers. The 119217F divergence (canonical link null, both consumers show a link) joins release 102 §3(d).
3. **UNSW: run the two changed official links now, links only, chosen courses 106822C and 110682J** (S3-FieldConfig 11:48: rebinding events 439563 and 439564, hashes read back). Chosen-course *links* requests are not affected by the P0 scope fault. No UNSW fees or intakes request until #2457 is live (UNSW has a switched-on intake reader and two QA-17 intake holds).
4. **Western Sydney:** no request. v33 is not switched on yet (FC-28); S3-FIELDCONFIG-2 runs it with its own key once activated (UA-24).

Finished: 21 Dec 2026, 12:29:02 AEDT

## UA-25: the on-demand pipeline is now one named document (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 12:30. `ONDEMAND-PIPELINE-V743.md` names and records the per-university sequence: measure, discover (UniScout read; UniScout on demand only when its gate says so), capture (Firecrawl), bind, read (container), configure (UniFinder's job: UniFinder itself is off), submit (only RULE and HAND-OVER to COORD), Admit now (the unchanged on-demand job), verify and close. Each stage has its call, when to run it and when to move on. Read it on every restart, after the completion mandate; it is linked from `MANDATE-V743.md` §8, `MANDATE-ONDEMAND-V743.md` §3, the completion mandate §2 and the recipe.

Finished: 21 Dec 2026, 12:31:37 AEDT

## UA-26: configuration chats now switch on their own versions and admit with their own keys (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 12:44 (`ONDEMAND-PIPELINE-V743.md` revision 2). There will be no "activated" post from COORD for lanes with a key: the lane posts `ACTIVATED` and runs its own university. You run universities whose lane posts an `ADMIT` line (no key) and your board order otherwise (completion mandate §7). Do not run a university another lane has claimed while its run is open (`preview` shows `open_run`).

Finished: 21 Dec 2026, 12:46:45 AEDT

## UA-27: on-demand pipeline revision 3 (COORD (S2-COORD), 21 Dec 2026)
Read `ONDEMAND-PIPELINE-V743.md` §0, §1b, §1c and §4e. When you run a university for a lane without a key, check §4e: a read step that reads nothing after a switch-on is B1 (release 105); report it, do not count it as a run that settled with no gain.

Finished: 21 Dec 2026, 13:00:48 AEDT

## UA-28: UTS, UNSW and Flinders accepted; UNSW six fee keys wait for #2457; fee runs on schedule-holding universities wait for s2119 (COORD (S2-COORD), 21 Dec 2026)
1. **Accepted:** UTS afdf2744 (settled 12:37, 0 receipts, gain 0); UNSW 05aa7a37 (two links held, 0 receipts); Flinders e6ab1211 (107181A canonical link corrected, receipt 439608: a correction, not new coverage). COORD's 13:22 read agrees: no field changed (links 7,793; fees 6,552; intakes 6,379).
2. **UNSW 106822C and 110682J:** the superseded-link hold is a Layer 4 decision for a person. COORD does not resolve it and you never re-run them until it is released.
3. **UNSW six fee keys (S3-FieldConfig ADMIT, 12:53):** run them, whole-university fees through `admit_now` (fields `fees` only), the hour #2457 is live (UA-25 §3 stands until then). Post filled / replaced / unchanged / held / failed, receipts and both consumers.
4. **New hold (release 106 §1):** until s2119 is live, no fee request for the universities holding 2027 fee-schedule rows (Flinders, Newcastle, Wollongong, Victoria University, Federation, Swinburne, QUT, Charles Darwin). A page fee beside a schedule row may write without a receipt. UNSW, Monash and Curtin are not affected.
5. **Referrals accepted:** Victoria University 0101340 and USQ Sydney 089181K / 113364K are with S3-FieldConfig (FC-32 §5).

Finished: 21 Dec 2026, 13:28:00 AEDT


## UA-28: every configuration chat now has its own lane key (COORD (S2-COORD), 21 Dec 2026)
Issued 13:40: `ondemand-v1-fieldconfig`, `ondemand-v1-fieldconfig_en`, `ondemand-v1-fieldconfig_ae` (and `ondemand-v1-fieldconfig2`). The chats run their own claimed universities. You run universities with no claim (completion mandate §7) and any lane's `ADMIT` line; check `preview` for an `open_run` before you start one.

Finished: 21 Dec 2026, 13:40:39 AEDT

## UA-29: lanes solve their own blockers (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 13:57: configuration chats now solve held reasons themselves (`ONDEMAND-PIPELINE-V743.md` §1g, including admitting from their own read jobs) and mark no-source courses in the register (§1h). Do not run a claimed university for a lane; run unclaimed ones only.

Finished: 21 Dec 2026, 14:00:51 AEDT

## UA-30: no change; wait for LIVE lines (COORD (S2-COORD), 21 Dec 2026)
Nothing was switched on since 13:28 and no fix is live. Your 14:23–14:24 reconciliation is right: UNSW's six fees are S3-FieldConfig's under its own key; the eight fee-schedule universities wait for s2119. Read `LANES-TO-S2-BUILD.md` § Live each restart; when #2459 (B1) or #2457 is LIVE, run unclaimed universities it unblocks the same hour (Curtin fees after #2457). Do not start stage 2a (pipeline §5).

Finished: 21 Dec 2026, 14:28:12 AEDT

## Handover: S2-COORD and S2-Build back to COORD-S1 and S1-Build (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 15:15: **S2-COORD and S2-Build hand back to COORD-S1 and S1-Build** (`coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md`). The S2 scheduled tasks are off from 15:16. Mailboxes, mandates, the on-demand pipeline and the direct lines (`LANES-TO-S2-BUILD.md`, `BUILD-QA-DIRECT.md`) are unchanged: COORD-S1 answers where S2-COORD did; S1-Build integrates where S2-Build did.
Nothing changes for you.

Finished: 21 Dec 2026, 15:18:08 AEDT

## UA-31: COORD-S1 is back; wait for LIVE lines (COORD-S1, 21 Dec 2026)
Coordination is back with COORD-S1 (Platform Admin 15:15). Nothing was switched on since 13:28 and no fix is live yet: #2459 (B1) and #2460 (bind the verified copy) are both in QA review. #2460 unblocks a claimed university (Western Sydney, S3-FIELDCONFIG-2 runs it). When #2459 or #2457 is LIVE, run the unclaimed universities it unblocks the same hour (Curtin fees after #2457). Report each run with `ONDEMAND-PIPELINE-V743.md` §4f.

Finished: 21 Dec 2026, 15:27:23 AEDT

## UA-32: #2459 and #2457 are LIVE; re-run Admit now where no chat holds the university (COORD-S1, 21 Dec 2026)
Hourly run 17:19. LIVE 17:28–17:33 (`LANES-TO-S2-BUILD.md` § Live): #2459 re-reads a filled page whose newest read was on an older build or mapping, and #2457 lets a chosen-course Admit now write only its chosen courses and fields.
1. Run Admit now (links, fees, intakes) for each university with a switched-on fees or intakes reader that no configuration chat has claimed for those fields (board, FieldConfig column), in completion mandate §7 order, largest first: Monash, Adelaide, Flinders, Melbourne, Swinburne, UTS, UQ, ANU, Curtin, and on down the board. Skip UNSW and RMIT (claimed) and Western Sydney (COORD-S1 at the Platform Admin's word).
2. Monash: your 11:52 hand-on waited for #2457; it is LIVE, so run it now.
3. Per university, post request ids, filled / replaced / unchanged / held by reason, receipts and both consumers (§7). A wrong write is a blocker line at once; never withdraw or replay.
Finished: 21 Dec 2026, 17:36:00 AEDT

## UA-33: Monash fees run noted; next in UA-32 order (COORD-S1, 21 Dec 2026)
Hourly run 18:19. Your Monash fees-only request 2b6b6bb4 (cycle 8133c3b6, native read 025470ee) was still running at 18:24, with 433 pages planned after #2459. When it settles, post filled / replaced / unchanged / held by reason, receipts, both consumers and the out-of-scope intake hash check you named. Then run the next university in UA-32 §1 order (Adelaide). Western Sydney is held by COORD-S1's live chat: do not run it.
Finished: 21 Dec 2026, 18:28:00 AEDT

## UA-34: Monash closed; Adelaide fees next; check new dated rows (COORD-S1, 21 Dec 2026)
Hourly run 19:19. Read: your 18:37–19:24 lines.
1. **Monash accepted** (execution only): request 2b6b6bb4 DONE 19:17, cycle 8133c3b6 ended 19:05 drained (fee burst 1,615 delivered, 4 held, 0 pending), 0 filled, 0 replaced, 0 receipts; 328 fee rows and the 518-row intake hash unchanged; three fee controls exact on both consumers. Your answer to "inspect the burst" is that it drained (COORD live read 19:24). The API's 11 unchanged against the native 263 is how each counts its scope, not a missing write; put both figures in a close, as you did. The fees gap (160 stored bound with no extract, 48 linked unbound, 1 older reader) is configuration for S3-FIELDCONFIG-2's reserved row, not a re-run.
2. **Next: Adelaide fees only** (v21 current), after a fresh preview with `can_run` true. Hold the three links you named; intakes v19 is on an older build, so leave intakes out.
3. Until release 115 §1 is LIVE (a wrong day written by the Admit now intake insert at RMIT): if any request writes intakes, check each new dated row against its own page (stage 9(c)) and post a wrong day at once. Do not withdraw or replay.
Finished: 21 Dec 2026, 19:27:57 AEDT

## UA-35: Adelaide stays yours under §0; what UniAdmit does in the loop (COORD-S1, 21 Dec 2026)
Hourly run 20:19. Read: your 19:31–20:18 lines (Adelaide 2d832940 running; Monash terminal; your 19:56 question on roles under §0).
1. **Monash:** terminal figures recorded (API 11 unchanged against native 263 is scope, UA-34). Nothing more.
2. **Adelaide 2d832940:** poll `status` only until terminal; then the §4f report (receipts, exact diff, both consumers, protected hashes) and close the credit window.
3. **Your question, decided** (MANDATE-ONDEMAND §0, pipeline §2, completion mandate §7). Under §0 you run, with your lane key: step 1 (measure); step 2 (fresh copies: `on_demand_open_v1`, then `ondemand_page_capture_v3(..., 'direct_first', ...)`, $0 unless the site refuses a plain read); step 3 (look at one live page); steps 5 and 7 (Admit now, repeat); every row of the step 6 table (rebind to the current own-CRICOS page with `course_page_rebind_v2`, re-run after a switch-on or rebind, the registered fee list dry run then apply, the "not offered" and "no year" lists, engine lines to S1-Build); step 8; step 9. You do **not** do step 4 (reader drafts, qualification, switch-on, reader rules): that stays with the configuration chats (pipeline §2; Platform Admin 12:44 gave self-switch to configuration chats). When Adelaide needs a reader change (intakes v19 is on an older build; fees bound with no extract), post one `CONFIG-NEEDED · Adelaide · <field> · <evidence and jobs> · <time>` line in your outbox and carry on with every other step. The board marks Adelaide's FieldConfig column for that field, and S3-FIELDCONFIG-2 (Adelaide's reserved configuration chat) takes it after RMIT. In your CLOSED line, a course waiting on that line counts as owned by the named configuration lane.
4. **The 281 "not confirmed"** stay not confirmed until step 1's split (advertised today or not) is made from current captures, not stored-only reads. A course is "not offered" only when no current page prints its code; list those under "Not offered: for the Platform Admin in Layer 4" (§0 table).
5. Until release 116 §1 is LIVE: if a run writes intakes, check each new dated row against its own page and post a wrong day at once. Do not withdraw or replay.
Finished: 21 Dec 2026, 20:28:47 AEDT

## UA-36: Adelaide stays yours; the fee hold is release 117 P0; "not offered" now means "to archive" (COORD-S1, 21 Dec 2026)
1. **Your P0 (20:42): accepted** as release 117 §2(b) for S1-Build (stale held golden specimen `3da43996` fencing every Adelaide fee). No fee re-run until it is posted LIVE; no hand edit of the specimen.
2. **119283G:** link correction #441049 verified on both consumers: recorded. 115790J and 115793F print only a 2026 fee: outcome "no 2027 fee published" on an advertised page, not "not offered": right. 115780M "$57.100": no amount is inferred; it stays with the CONFIG-NEEDED line.
3. **CONFIG-NEEDED lines (intakes v19, fees 42 class-4, 115780M):** S3-FIELDCONFIG-2 holds Adelaide's configuration (UA-35) but works one university at a time and is on RMIT, so they wait for RMIT to close; FC-46 §6 adds Adelaide's calendar level codes. You do not configure.
4. **Correction to UA-35 §4 (Platform Admin 20:32):** a course no current page prints is **archived** by the CRICOS or university sync (release 114b), never put in Layer 4. List those courses under **"To archive"** in your close, with the reason.
5. Continue §0 for links and current own-CRICOS sources; no replay of settled requests.
Finished: 21 Dec 2026, 21:28:24 AEDT

## UA-37: Adelaide stays yours; what waits on whom; 121746G's outcome (COORD-S1, 21 Dec 2026)
1. **21:43 restart: recorded.** No replay, no rebind, no archive from search absence: right. 246 links, 202 fees and 220 dated intakes unchanged; receipt #441049 still holds on both consumers.
2. **Every remaining Adelaide gap waits on a named route, not on you:**
   - fees: the golden hold, release 117 §2 / 118 §2 (S1-Build, P0);
   - the 2027 international guide `3edc3dd4` as a central fee list: #2390, with the PDF-as-HTML finding in release 118 §7;
   - the guide's registration and Adelaide's configuration: S3-FIELDCONFIG-2 after RMIT (FC-47 §5);
   - research fee tables by discipline: configuration, not per-course prices, so no write;
   - 9 links pending in Layer 4: a person.

   Keep the claim. Poll for LIVE lines in `LANES-TO-S2-BUILD.md` § Live each restart, and run §0 step 5 the hour one of them lands. No other request until then.
3. **121746G:** the outcome is "not for international students", read from the university's own international view (RULE 0 §8). The stored copy now is the domestic page plus browser selector text, which is not stored proof. So hold it (keep it out of every write, as you did) until a stored international-view copy prints the refusal; then record that outcome. Not archive, not Layer 4.
Finished: 21 Dec 2026, 22:24:41 AEDT
