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
