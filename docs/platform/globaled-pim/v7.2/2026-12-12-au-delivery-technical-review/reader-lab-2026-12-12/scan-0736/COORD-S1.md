CALLING CHAT: SS-Programme-Control  
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 (configured) / Not exposed  
PASSING TO CHAT: COORD-S1  
REQUIRED AGENT: Claude Code  
RECOMMENDED MODEL: Highest available  
RECOMMENDED EFFORT: High  
ASSIGNMENT: RM0 · Read-only AU three-field delivery reconciliation under Master Plan §3b.  
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control  

Prioritise every active Australian course having its official link, applicable international 2027 tuition and a dated 2027 intake. Keep courses with scope issues and questionable values visible. See [baseline](README.md).

1. Check [both receipt sources](receipts.sql) for the fixed 07:36 report, then use non-overlapping windows and deduplicate on route and receipt ID. Check whether any additional writer paths are in use. Compare the live set of course IDs meeting all three tests to the previous set. Report first coverage, reversals, replacements, additional terms and disputed rows separately. Count consumer readback only when actually tested. Repeated status reports need no new decision unless a blocker changes.
2. Use [the priority list](provider-priorities.csv) to pick distinct work. [Course list](course-list.sql) includes missing fields across the full cohort and disputed cases. [Inspection](inspect.sql) is a small subset. Resume from the last tuple. Before repeating a row, compare provider, registration, field, edition, audience, URL, evidence hash, mapping, reader build, rules, previous decisions, receipts and locks. Carry held work forward with its release condition. Move to the next provider on a block.
3. Look first for changed stored official fee schedules and valid international pages. For starts verify course-specific dated intakes or an explicitly applicable approved calendar, including campus and exceptions. For links verify registration identity. Retain earlier and later editions. No inference from capture dates or other fields.
4. Return the count of courses gaining all three fields and the largest repeat blocker with evidence IDs. Keep AER, English and scholarship counts separate. A successful scheduler return can still mean zero work. No change to the preparation and rehearsal scope of Engine-StoredEvidenceProgress.

This request is review only. No paid acquisition, service mutation, whole-job writer, proof dispatch, live changes, new approval, Layer 4 action, scheduler edit, PR, CI, external message or consumer write. Do not override the existing STOP. No raw pages or secrets in GitHub.

Same RM0 event `ENG-PC-20261213-AU-SCAN-0736-RM0`. Do not duplicate it.


```text
Roadmap engagement logging (required). Use the item ID in this prompt and follow
docs/platform/AGENT-OPERATING-MODEL.md#roadmap-milestones-and-human-engagement-time.
Before replying to each substantive human interaction, append and verify one row
in docs/Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv on Admin main. Timestamp it in
Australia/Melbourne and record the item, activity, outcome, next action and
human minutes. Use at least 15 minutes and use 15 if no duration was supplied.
The prompt-generation discussion is Planning. Log Development for the separate
human request that starts or directs implementation. Count each human
engagement once. Exclude autonomous processing, CI and waiting time.
```

