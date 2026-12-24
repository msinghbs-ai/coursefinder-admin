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
