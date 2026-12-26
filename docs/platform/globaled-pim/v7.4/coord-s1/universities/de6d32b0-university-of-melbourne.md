# University of Melbourne (`de6d32b0-f91b-4dd0-a3da-a542f1aba5f2`): on-demand admission record (COORD-S1)

Earlier loops: 22 Dec 2026 (third and fourth loops, COORD-S1-LOG.md, v64 and v67 intake configuration). Current university from 25 Dec 2026 03:19 (admission plan 24 Dec, order #4, after Adelaide CLOSED).

## Loop 5 · 25 Dec 2026, 03:19 (COORD-S1 hourly run): step 1 only
- **Hold:** no link-moving or capture write in AU53 until S1-Build's phase 4 run 4 Finished line (release 182 §1). This loop measures only.
- **Before (gap_closure_summary_v1, 03:25), all 440 active:** official link 362 (held 19, needs source discovery 59), 2027 international fee **321** (absent "not published for year" 117, evidence pending 2, read queued 2), dated 2027 start **160** (held 80; absent evidence pending 104, identity unresolved 79, not on this page 17). (On 22 Dec the link count from `course_url` was 332; the summary counts 362.)
- Open reasons from 22 Dec (to re-check with the advertised split next loop): 59 bound to Handbook pages; 30 tabs that advertise only the 2028 intake; 15 "February intake" labels against a 1 March Semester 1 (Rule B, Needs PA (12)); 22 international tabs with no 2027 start; 19 pages not read in the international view (honours tabs without an audience switcher, MBS).
- **Track 2 (India and Nepal):** `aer.sources` rule 499 = the India information page only. Rows: India 18 inactive, 43 superseded, **0 active, 0 proposed; Nepal none.** The India page names the accepted boards (CBSE AISSC, CISCE ISC) but no minimum. The page that states scores, found on the university's own host this run: `https://study.unimelb.edu.au/how-to-apply/undergraduate-study/international-applications/entry-requirements/indicative-entry-scores-international-students` ("Recognised VCE-equivalent qualifications"; the 24 Dec address `…/recognised-international-qualifications` was a 404). **Next, after the hold lifts:** capture it on demand, add it to rule 499, run the on-demand `aer` read, check the proposals against the page.

## Loop 5 (cont.) · 25 Dec 2026, 04:19 (COORD-S1 hourly run): still held
- Phase 4 run 4 (51626599121) still in progress at 04:29, so release 182 §1 hold stays: no capture, Admit now, rebind or rule write. No COORD-S1 write to Melbourne this hour; the 03:25 before figures stand as the baseline.
- **Added to this university's loop (release 184 §2):** Melbourne gets its own `intakes.date_role_patterns` and `all.audience_patterns`, worded from its own course pages and international dates page, trap-tested on its stored copies, then its `intakes` switch goes live. Sydney's lists are not copied.
- Order once the hold lifts: (1) capture the indicative entry scores page and add it to rule 499 (track 2); (2) paced Firecrawl capture of the 2027 international tabs with no stored copy; (3) Admit now `fees`, `intakes`, `aer`; (4) date role and audience lists, trap test, switch.

## Loop 5 (cont.) · 25 Dec 2026, 05:19 (COORD-S1 hourly run): hold lifted, track 2 step 1
- AU53 hold lifted by phase 4 run 4's Finished line (04:41:42).
- **Track 2:** window `4f829212` (05:29:02 to 05:35:11, 1 Firecrawl credit, AI $0). The indicative entry scores address redirects on the same host to `https://study.unimelb.edu.au/how-to-apply/undergraduate-study/recognised-vce-equivalent-qualifications`; stored `809be34a` (HTML, object present, 05:29:21). `aer.sources` set to the India page and this page: **rule 513** replaces 499 (`reader_rule_set_v2`, 05:35:06). On-demand Admit now `aer` request `e8e0b8fd` (05:35:11): see the log for its outcome.
- Before (live 05:36): India 0 active (18 inactive, 43 superseded), Nepal none.
- Next: check the read against the page (board, minimum, scale, level); table mapping by configuration if held `NOT_PROVEN`; then track 1 (paced capture of the 2027 international tabs with no stored copy, Admit now `fees`, `intakes`), then Melbourne's own `date_role_patterns` and `audience_patterns`, trap test, `intakes` switch.

## Loop 5 (cont.) · 25 Dec 2026, 06:19 (COORD-S1 hourly run): track 2 sources found; track 1 Admit now
- **Track 2 read of rule 513 (request `e8e0b8fd`, done 05:40):** held `NOT_PROVEN` 6. Container `entry_tables_v1` on `809be34a`: "html-table-v1 proved no table" (two tables seen: intake routes, and "Country/Region | High school qualification", 39 rows). Page text of `809be34a` (job `e254c37f`): India is listed twice, "CBSE All India Senior School Certificate (AISSC) and CISCE Indian School Certificate (ISC)" and "Indian State Board Examinations", with **no minimum**; the page says "Each qualification page provides a guide to entry scores". **Nepal is not on the list of accepted qualifications** (absent on the page).
- **Captured (window `ef962580`, 06:29:50 to 06:30:31, closed; Firecrawl plan 42,647 → 42,646; AI $0):** the university's own India qualification pages: CBSE/ISC `5549342b` (06:30:10; the old `…/qualifications/…` address redirects on the same host to `…/recognised-vce-equivalent-qualifications/india-all-india-senior-school-certificate-cbse-and-indian-school-certificate-isc`) and State Board `ae761643` (06:30:17). Page text job `7fdc3b90`, both `ok`.
- **What the pages print (checked against the page text):** "Indicative entry scores for international students", table "Course name | Entry score guide | Approved … prerequisite subjects", best four final-year subjects:

  | Degree | CBSE/ISC | State Board (Tamil Nadu HSC, Maharashtra HSC, Karnataka PUC) |
  |---|---|---|
  | Bachelor of Agriculture | 70 | 75 |
  | Bachelor of Arts | 74 | 75 |
  | Bachelor of Biomedicine | 89 | 90 |
  | Bachelor of Commerce | 90 | 93 |
  | Bachelor of Design | 80 | 85 |
  | Bachelor of Fine Arts | NA | NA |
  | Bachelor of Music | NA | NA |
  | Bachelor of Oral Health | 94 | 95 |
  | Bachelor of Science | 85 | 85 |
- **`aer.sources` rule 514** (replaces 513, `reader_rule_set_v2` at 06:31:03): the India page, the recognised VCE-equivalent page and the two qualification pages. (Its reason text says 06:33; the real time is 06:31:03.)
- On-demand Admit now `aer` `f799fa77` (about 06:31): still running at 06:32. Expected to hold `NOT_PROVEN` again: the table is one minimum **per degree by exact title**, and no current `aer-table-map-v1` shape (`band_ladder`, `label_by_level`, `heading_panels`, `pdf_rows`) is known to bind a row to a course by title with the country fixed. Read-only question to S1-Build (release 189 §6); if no shape expresses it, it goes to the Platform Admin (RULE 0 §4). No row written or proposed by hand. India active rows: 0 before and after; Nepal: none (not on the page).
- **Track 1:** Admit now `bd2307af` (links, fees, intakes, deadline; 06:22:45), first Admit now for Melbourne since 22 Dec and the first since #2546 went live. Links done: unchanged 249, held: no bound page 67, URL not the read evidence 63, Layer 4 pending 35, identity not CRICOS or exact title 19, replaced-or-held 7; filled 0. Fees, intakes and deadline still reading at 06:32; the next run reads the settled counts.
- **Gap shape (live 06:2x, 440 active):** fee gap 119 and start gap 280 split by the bound address: study.unimelb.edu.au 25 and 110 (of 260), handbook.unimelb.edu.au 21 and 68 (of 72), no address 73 and 102 (of 108; mostly research, exchange and honours registrations; 52 of them have a linked study.unimelb copy). Next: the advertised split (codes printed on the stored study.unimelb course pages), rebind the 72 Handbook-bound courses to the course page that prints their own code, then a paced capture of the 2027 international tabs with no stored copy.

## Loop 5 (cont.) · 25 Dec 2026, 07:19 (COORD-S1 hourly run): Admit now and AER read settled
- **Admit now unit `c1e08510`** (06:22:45 to 07:12; read request `e26e6c5f`): links unchanged 249, held 191 (as at 06:33); **fees read 360, filled 0, replaced 0, unchanged 0, held none, no reason given** (read-only question to S1-Build, release 192 §5); intakes read 360, held `NO_INTAKE_ROW` 183 and `EVIDENCE_AMBIGUOUS` 15, filled 0; deadline held 372 (`MAPPING_NOT_ACTIVE`, `EQUIVALENCE_NOT_CLEAN`).
- **Live 07:2x (440 active courses):** 2027 international fees 321 courses (before 321), dated starts 160 courses (before 160). No Melbourne fee row written since 18 Dec. Values written this hour: none.
- **Track 2:** `aer` read `4ed4abd8` on rule 514 (06:31 to 07:13) held `NOT_PROVEN` 8. No AER row proposed or promoted. India active 0; Nepal absent on the page. Waiting for S1-Build's shape answer (release 189 §6); Needs PA (26) conditional on it.
- **Next:** S1-Build's answers to release 192 §5 and release 189 §6; then the advertised split, rebind the 72 Handbook-bound courses to the course page that prints their own code, and a paced capture of the 2027 international tabs with no stored copy.

## Loop 5 (cont.) · 25 Dec 2026, 09:19 (COORD-S1 hourly run): fees settled as a reading question; 43 courses rebound by CRICOS
- **Fees (release 194 §1):** unit `c1e08510` read the course overview copies (224 overview, 56 `?residency=international`, the rest Handbook); the fees module (v59) proves the international view only on the fees tab ("Fees (showing fees for international students"), so `not_international_view` on every overview reading is correct and no marker change is made. Fees by outcome (live 09:41): admitted 321 of 440; absent "not in the university's own 2027 list" (registered international fee tables) 117; evidence pending 2 (095994M Graduate Diploma in Foundational Data Science, 056961K PhD Architecture, Building and Planning: no fees-tab copy stored).
- **Rebind to study.unimelb (09:29):** 9 Handbook-bound courses whose stored study.unimelb course page prints only their own code. 020385A and 065396D relinked; 037228G, 061122G, 061211F, 073115G, 105697M, 120163E read again (own code proved); 020358D kept (its proving copy is stored under another form of the address).
- **Rebind to the 2027 Handbook (09:33):** container `fields_v1` job `c2483984` (44 stored 2027 Handbook copies, done 09:33); 35 courses bound to a 2026 Handbook address relinked to the 2027 Handbook page that prints only their own code.
- **Admit now:** `6d4e4c83` (8 courses, links, fees, intakes; 09:30): links replaced 2 (020385A, 065396D now on their study.unimelb pages; Website v3 and Zoho v3 show them), held `LINK_REPLACED_REJECTED_OR_HELD` 6; fees and intakes in the read phase at 09:41. `53fe4fd2` (the 35 courses, links, fees, intakes; 09:34) queued behind it. Before for the 35: 2027 fee 29, dated 2027 start 0. The next run reads both settled units.
- **Track 2:** unchanged; Needs PA (26) (no AER shape binds a row by exact degree title).
- **Next:** settled counts of both units; the 2 pending fees (capture their fees tabs with the international click, then read them as companion pages); 020358D rebind on the exact copy address; intakes on the newly rebound courses.

## Loop 7 (cont.) · 25 Dec 2026, 21:19 (COORD-S1 hourly run): read-only, AU53 hold (run 7 running)
- Run 7 (51765930969) in progress at 21:2x, so no capture, rule, link, Admit now or `stale_twin_hold` write this hour.
- **Live (gap_closure_summary_v1, 21:2x, 440 active):** fees admitted 321 (absent not published for year 117, evidence pending 2); intakes admitted 160 (held 80; evidence pending 104, identity unresolved 79, not on this page 17); official link 362 (held 19, needs source discovery 59). India entry rows: 18 inactive, 43 superseded, 0 active; Nepal none.
- **Fee read copy:** rule 517 (fees `companion_pages`) was active from 19:27:23, before Admit now `d2952669` (19:28), yet its readings came from the bound copies only. Asked of S1-Build read-only (release 211 §2) whether the Admit now read plan uses companion copies, before the next fee Admit now.
- **Ready for run 7's finished line:** four `stale_twin_hold` calls (061197K with 18fb592a / 061224A; 061210G with a0d8ef8d / 061198J; 077764G and 077766F with 04193d51 / 077475F); 095994M fee once release 211 §2 is answered; 093585M and the 9 no-code pages; the 73 unbound courses.

## Loop 17 · 26 Dec 2026, 21:21 (COORD-S1 hourly run): step 1, Admit now
- **Before (gap_closure_summary_v1, 21:24, 440 active):** fees admitted 320 (absent not published for year 117, evidence pending 2, identity unresolved 1); dated 2027 starts 160 (held 80; absent evidence pending 104, identity unresolved 79, not on this page 17); official link 362 (held 19, needs source discovery 59).
- Modules on build `ab625ae58695`: fees v59, intakes v67, both runnable. The 25 Dec `stale_twin_hold` list stays dropped (sibling registrations by duration).
- **Admit now 4c6fe653** (21:22): links unchanged 251, held as before; fees, intakes and deadline in the read phase at 21:33. Result in the next run.
- Track 2: rule 514 unchanged; India 0 active; Nepal absent on the page; waits on (26).
- 26 Dec 2026, 22:40 AEDT · COORD-S1 · loop 17 result · Admit now `4c6fe653` done 22:12 (read cycle `8f8dd5d4`, fields-v1@ab625ae58695, fees v59, intakes v67; 726 items OK, 0 failed). Fees read 363, filled 0, unchanged 0, no held reason; intakes read 363, filled 0, `NO_INTAKE_ROW` 183; deadline held 372 (`MAPPING_NOT_ACTIVE`, `EQUIVALENCE_NOT_CLEAN`); links unchanged 251, held as before. The cycle's job outcomes are empty (asked of S1-Build, release 262 §4). **After (gap_closure_summary_v1, 22:30):** fees 320, dated 2027 starts 160, official link 362, English 313, academic entry 32 — all unchanged. Track 2: waits on (26); India 0 active, Nepal absent on the page. **CLOSED WITH BLOCKERS.** Next university: Swinburne (plan #5). Signed: COORD-S1
