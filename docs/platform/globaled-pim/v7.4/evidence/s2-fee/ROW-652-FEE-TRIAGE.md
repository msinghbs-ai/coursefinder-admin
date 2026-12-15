# Row 652 (FB-11D.C10-01, Melbourne Master of Commerce): fee triage for three courses

PC-V74-FEEDBACK-SPRINT-01 · S2-Fee · 16 Dec 2026.

Identity comes from S1-Feedback-Closure 02:27 and S2-L1 #2852: **089805E** (Actuarial Science), **092763F** (Accounting) and **006654B** (the research master). Records only, from existing shared evidence; no SQL.

| Course | Fee evidence on record | First failed stage | Next owner and step |
|---|---|---|---|
| **089805E** Master of Commerce (Actuarial Science) | `AU-DUAL-YEAR-FEE-EVIDENCE.csv` (29 Nov): 2027 A$64,640 annual from Melbourne's own 2027 international fee schedule PDF (row `ea28fba5`, evidence `57bae99f`); 2026 A$60,992 annual from the course page (evidence `ca436830`). Card showed the 2027 value; detail showed the 2026 value (consumers differed) | **publishing (card/detail fee year)**: the same family as rows 465, 52, 207, 498 | S1-Build / Build-UI: add 089805E to Engine-CardFeeYearParity (#2268) verification. Then S2-Fee scores the 2027 schedule row (amount line from the stored PDF) |
| **092763F** Master of Commerce (Accounting) | Not in any S2-Fee or S2-Reader worklist, so a fee row exists. No amount line in shared evidence | **unknown** (evidence not exported) | S1-Build or Build-Validate: the active fee row in the scorer columns (source type, evidence id, amount line). S2-Fee then scores it |
| **006654B** Master of Commerce (research) | S2-Reader dual gap: fee `READER_NOT_INTERNATIONAL_VIEW`. Bound to `handbook.unimelb.edu.au/2026/courses/mc-commgmt` (a 2026 handbook page, whose slug suggests the coursework Management stream) | **binding**: a handbook page for another stream and edition | S2-Link: rebind to the course's own current international page, proven by CRICOS. Melbourne view is owned by S2-Calendar. A research degree's tuition may be on Melbourne's own research fee schedule, so its source is confirmed after the rebind |

**Row 652 closes only when all three show a source-backed fee on the Portal, with QA PASS and paired read-back** (S1-Feedback-Closure rule). Expected order:
1. 089805E (after card parity);
2. 092763F (after its export);
3. 006654B (after rebind and source).
