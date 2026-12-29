# UNSW academic-entry C6 boundary preflight — 29 Dec 2026, 14:04:26 AEDT

Claim academic entry only. Both mandated baseline SQL read; exact after coverage returns 53 universities, 11,128 active, 5,618 broad gaps; strict census 6,104 gaps. UNSW 610 active, 293 broad covered /317 missing, 287 active international/all covered /323 strict gaps. All 317 broad blank course UUID/CRICOS keys joined to separate nonempty India/Nepal/global dispositions in the existing 610-key CSV `S3-AE-UNSW-BULK-COHORT-2201.csv` (blob 70da52125cd3ebf852101f91af9d66f729ecaf33). 170 have signed selected page_text, 147 do not. Six broad-only strict gap keys retained. No country-tagged native course entry rows, so India and Nepal native 610 gaps each; retained provider matrix India 44 AISSCE rows (145 inactive; do not restore), Nepal zero, country-null matrix zero. Global is not India or Nepal. Exact 2027 central source rule 539 / 09adaedc-6994-4867-ba94-887e7eb709d7 SHA 0985d648c0cd25734223ae295386e39f0e9b9e70d96ab5190bf2f3b4d5f50294, signed entry_tables job 376deafa-60d9-4f33-a7d4-d0f0aefdeea1 current build NOT_PROVEN (66 rows, 35-column course/board geometry), original PDF eacb595d old pdf_tables job 1a4b9fda unparsed. No new source or table replay; course-by-board typed mapping remains missing.

## Configuration-first diagnostic

Live rule 267 is unchanged. Live native proof for eight exact blank keys is CURRENCY_RULE_NOT_SET; 038393J IDENTITY_NOT_THIS_COURSE; 116979K ENTRY_ALREADY_LIVE. Live fees.currency_patterns and aer.clause_footnote_mark_patterns null. #2645 independent PASS e9ec1572, but still draft/after #2644 and step 1; new aer.clause_fee_line_patterns not LIVE. No change to fees or another lane.

Native read-only locator tested complete signed pages using **hypothetical, test-only** fee pattern `fee_line=\\$[[:space:]]*[0-9]` and footnote pattern `\\*` (these are NOT proven provider patterns or active settings). Current rule then gives HEADING_INSIDE_BLOCK on seven source candidates; no-direct-entry negative gives NO_START_HEADING. Starting separately on "Minimum Entry Requirements" while also preserving existing "Entry requirements" generates CLAUSE_REPEATED (two overlapping starts) on seven; do not add duplicate start. Additive trial retains rule #267 starts/stop/kind/other keys, adds the exact printed navigation boundary and three UI pre-clause skips. No new country default; do not silently cut actual substantive later text. The stop is the printed end-of-requirements navigation sentence, not a claimed HTML heading. The native locator returned complete spans for five exact selected intl=true cases on current build plus two audience-null cases, alternate diagnostic only. Three new stored-only reads 4d10e225-4a1e-4875-90b3-d8fe5291692a DONE 3/3, 0 failures, exact SHA, complete text, singleton exact own-code; US$0.0015 estimated, 0 capture credits. Prior current shared jobs 2a3922c0/be3bac71 reused without replay. Of 26 exact selected handbook historical/current diagnostics with canonical links and intl=true, four CLAUSE_FOUND (3 current, 001058G then refreshed); other outcomes NO_ENTRY_CLAUSE/NO_START_HEADING remain reasons. Marketing negatives remain held. The 5 positive raw spans are NOT signed typed results or qualified writer cases; 075259G still no canonical URL, 001058G complex alternatives, separate IN/NP absent.

**C6 draft 84 saved through governed reader_rule_draft_save_v1** state draft, base 267. Proposal only, independent COORD review requested, not a qualified module or switched-on rule. Draft value:
```json
[
  "start=Entry requirements",
  "stop=English language requirements",
  "stop=Admission pathways",
  "stop=Assumed knowledge",
  "stop=Student and ATAR Admission Profiles",
  "stop=How to apply",
  "or=OR",
  "kind:prior_qualification=bachelor degree",
  "kind:prior_qualification=bachelor's degree",
  "skip=IELTS",
  "skip=articulation",
  "audience=all",
  "stop=For more information about admission requirements for various UNSW programs, visit the following website(s):",
  "skip=Expand all",
  "skip=Minimum Entry Requirements",
  "skip=keyboard_arrow_down"
]
```
Mandatory before activation: own fee line guard #2645 LIVE after cutover step 1; separately prove actual provider fee-line and footnote patterns using real positive and negative mark/fee controls; verify that UI skip/stop does not truncate later conditions across relevant source families, exact country-null audience and canonical writer eligibility (including link/country scope); independently qualify on complete five positive + negative/conflict/unchanged tests, current signed typed proof and writer; leave any unsupported clauses blank. No self-approval.

| CRICOS | Course UUID | Evidence / SHA | Signed text job (build) | Result / scope |
|---|---|---|---|---|
| 008928J | b8dfc7dc-f068-4579-af76-d96c8642e33e | 4a758b67-43e8-4db6-8daa-30a95e4e5a98 / d000e222eb1d666aa90d5c80d9cb896041e2082ece20c90b8a088bafadc8df2f | 2a3922c0-b8dc-4324-bf01-5d1220e7055e (ab625ae58695) | CLAUSE_FOUND, 1237 chars; Candidate global prior qualification; 4 routes + faculty-specific/English/procedure reference retained; international=true. |
| 008977M | 804a5a10-defd-4222-97d2-3dc68e8eb6e6 | 40f8167e-f572-44f1-a5ce-5d6923789552 / 0245c936c717cdddbfbf6d3d8102bd3b6fe8dec466592d410a84bd0b0f7e4b98 | 2a3922c0-b8dc-4324-bf01-5d1220e7055e (ab625ae58695) | CLAUSE_FOUND, 1237 chars; As above; separate exact programme and source, not borrowed. |
| 009487K | 3fe9bd88-9eba-48f1-9102-32b932589166 | 195e4a0c-8b3d-4732-a8b5-76f3a19e00a6 / db75082e8770decdcb663c2d7febe51c9ea934e91aa588ed014ee8bab9eff2e0 | be3bac71-8eca-4fff-b619-4120caa28d16 (ab625ae58695) | CLAUSE_FOUND, 1237 chars; As above; separate exact programme and source, not borrowed. |
| 001058G | 58bd55cf-9400-4b80-a356-c3f5bceffe43 | 1a332d46-7b9f-4307-af69-0df8b86038f8 / 3c67bff914a38f2fb54240320cdafc2124f7e100a56f592edfdf48d9bb2ead79 | 4d10e225-4a1e-4875-90b3-d8fe5291692a (ab625ae58695) | CLAUSE_FOUND, 1648 chars; Candidate global: H2 division 1 or AU/NZ MBBS; lower/no Honours research experience and case-by-case evidence; overseas medical degree normally research Masters/upgrade, exceptional direct PhD support; bachelor+experience routes conditional. No inferred equivalent. |
| 075259G | 82b35669-40a9-4404-8a9d-6f0f2d0f7a48 | dac6dfa6-d8f9-40ce-b385-1e076c01cc41 / d377488171713dde19a7bfe4541148939095ec6cb466574a2f06ce6af23d4466 | 4d10e225-4a1e-4875-90b3-d8fe5291692a (ab625ae58695) | CLAUSE_FOUND, 164 chars; Candidate global: recognised bachelor/equivalent AND minimum two years full-time relevant work experience. Exact selected pin, canonical URL null; link lane owns. |
| 121801E | c7e1bd4b-6a13-4e1b-ad4a-80283762c794 | 406764ac-5dba-4c20-98c3-c386835823fc / 4f956284d3832babac48d4a8b7f68f55c2548eee52c41ea6cbb6d22b788cbbcc | be3bac71-8eca-4fff-b619-4120caa28d16 (ab625ae58695) | CLAUSE_FOUND, 1109 chars; Four lines: relevant bachelor/equivalent usually Honours, exceptional assessment/qualification route, Head of School supervision/resources certification and agreed supervisor. Canonical audience null, hold independent applicability. |
| 121802D | 47a99f91-aef8-4909-b7dd-05990c3483dc | 0398d5c4-d37e-4c81-a1a1-eee24322b5af / 8d0713505bdc4f027188cc02c49884ac1b4e29f608343370eb9e2789cdc8a04f | be3bac71-8eca-4fff-b619-4120caa28d16 (ab625ae58695) | CLAUSE_FOUND, 1109 chars; Same four-line structure, separate own-code source; canonical audience null, hold. |
| 0100683 | 81a243e3-8909-4745-8677-c7e513ddf0e6 | fffd7945-f3ce-4345-93d0-08f74462d6dc / 50a63ec451740b7cf1df26b37de811e9243efc05a07c9f780eb692e1d6ba970b | 4d10e225-4a1e-4875-90b3-d8fe5291692a (ab625ae58695) | NO_START_HEADING; Negative: 9368 not available for direct entry; 9365 route, no transferred requirements; keep blank. |
| 038393J | 21704266-b670-4c17-9ec5-70c656c7115d | eb910375-970a-40ff-98d5-4f1d82b7b9c2 / 482580cdefeec673e5ef5975a3f704ac09cd1341c54164969dd66990b7b75487 | fcf44e4c-e831-4a2a-a2e8-1b83024e83c2 (ab625ae58695) | HEADING_INSIDE_BLOCK; Conflict: selected page prints 116979K. Native identity refusal, no inherited clause. |
| 116979K | d1ae1ed2-6aa7-4114-99af-0513f7e27fdc | 3885cb2d-afde-42ee-92fd-0efd350bb7f2 / see signed evidence | fcf44e4c-e831-4a2a-a2e8-1b83024e83c2 (ab625ae58695) | ENTRY_ALREADY_LIVE; Unchanged: current own-code, existing active AE; native ENTRY_ALREADY_LIVE. |
| 108474B | 1b1bd33b-c473-4384-b4e7-7fd85ae35074 | a9b41c17-2acb-447f-9183-c1815fa94281 / 6937bbf4c88f05f4a5c04cd5bad5758518c98a50fcb0ddf5bb55b995c279b658 | be3bac71-8eca-4fff-b619-4120caa28d16 (ab625ae58695) | Alternate; Own-code 2647 alternate a9b41c17 candidate only: bachelor/equiv at HDC level and potential supervisor contact; old generic 031f9fd2 selected; no binding/transfer. |

India: no new named qualification scale on these HDR/PG own clauses. Nepal: no named score; no inference from overseas qualification. Global: use exact country-null course clause only after approval; existing AER53 overrides and exceptions protected. No typed entry_tables dispatch via svc_ondemand_submit_v1, no AE module pointer, no admission/consumer receipts. No production mutation except saving unapproved C6 draft. Prior Sydney C6 81/82/83 all still draft, no reviewer; Melbourne rows aa92a967 and 41a408d9 active; ECU independent decision still pending. No replay first use reserved COORD.

Lesson: a Handbook accordion's nested start can double-count the same passage. Preserve the original start, test the explicit navigation boundary and pre-clause controls, and keep 4-alternative/exception clauses intact. Native raw output with test guards is not admitted proof. Re-test with real scoped fee and footnote guards only after #2645 LIVE.
