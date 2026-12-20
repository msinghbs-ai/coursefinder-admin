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
