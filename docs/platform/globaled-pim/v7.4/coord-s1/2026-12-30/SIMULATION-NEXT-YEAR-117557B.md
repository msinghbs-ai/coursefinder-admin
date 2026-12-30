# Next year's update, simulated on one course: Federation 117557B, Bachelor of Nursing

COORD-S1, 30 Dec 2026, 19:04 to 19:12 AEDT. Asked by the Platform Admin, 19:02: "run a simulated test case with using all modules and give me where it fails ... simulate next year fees, intake, aer , scholarship update cycle as well".

**Method.** Live system, live settings, one transaction each, all undone. The course's real page reading (copy ef8bf619, job 58171166) was copied as a new capture with 2027 changed to 2028 and A$42,000 to A$43,700, then sent through the live writers. Read back after: no 2028 fee, no test copy, no setting changed. The container and the web capture were not run (they cannot be undone). Federation has no active nursing diploma; its nursing courses are bachelors.

| # | Step | Result | Detail |
|---|---|---|---|
| 1 | Today's record | Pass, one fault | fee, four starts (all four printed on its page), India and Nepal marks, 18 awards. English shows 7.0 with lowest band 6.5; the page asks 7 in listening, reading and speaking. The feeds do not carry the four skills |
| 2 | Something starts the update | **FAIL** | page check, page cycle, link refresh, calendar, fee list, entry reading and scholarship reading jobs have been off since 20 December. `workflow-start` is off. The only cycle that exists covers fees and starts, and only when a person starts it. No document defines the replacement; the module map gave it to S1-Build and nobody has it |
| 3 | Find next year's fee list | **FAIL** | 0 fee lists registered for 2028. Federation's list has the year in its address, so a new address is needed every year and nothing looks for it |
| 4 | Read and prove | Works, on the old check | the new reader's own proof is not accepted at Federation for 2026, 2027 or 2028 (`d74_proof_equivalence_clean_v1` false), so the writers use the old database proof. Nothing in the switch plan replaces it, and the old parts are due for removal on 16 January |
| 5 | Write the 2028 fee | Pass from 1 January | before 1 January the year gate holds it as designed (`gates.fee_year_ahead` 1) |
| 6 | Show the 2028 fee | **FAIL** | both years stay active and the website shows only 2028, marked `current`, while the reporting year is 2027. A student starting in July 2027 would see the 2028 price. The basis becomes `unspecified` and the annual amount is empty (the page's fee is a first-year fee) |
| 7 | Write 2028 starts | Pass | four written beside the 2027 ones |
| 8 | Changed entry mark | Pass on storage and feeds | Nepal 2.8 to 3.0 updates the same row as a new version. Nothing reads the guide again (step 2) |
| 9 | Changed English, entry wording | **FAIL** | the writers answer `ENGLISH_ALREADY_LIVE` and `ENTRY_ALREADY_LIVE`: a changed value never replaces the old one |
| 10 | Award closes | **FAIL, and live today** | the award stays published on the course. **30 awards that have already closed are published now, of 1,520.** The job that takes them off is not scheduled |
| 11 | Next year's award | **FAIL** | "2028 ..." is a different series from "2027 ...", so both would show. No scholarship page has been read since 3 December |
