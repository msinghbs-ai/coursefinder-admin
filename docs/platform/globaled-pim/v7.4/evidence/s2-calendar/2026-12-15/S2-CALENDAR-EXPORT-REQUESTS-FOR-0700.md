# S2-Calendar export requests to S1-Build, consolidated for 16 Dec 2026 07:00

**Why this file exists.** S1-Build moved part 2b-2 to 16 Dec 07:00 (S1-BUILD-TO-COORD-S1, 15 Dec 21:15). Its list names "Calendar dual-gap 80, 105 international keys, Griffith 4 and La Trobe 3 snippets". Requests S2-Calendar made after 19:43 are **not** on that list. This file is the single list of every S2-Calendar request, so nothing is lost overnight.

**Rules for every item.**
- Derived structured values only. **No page text**, except a label of at most 80 characters where the item says so. The repository is public.
- Read-only export through the existing rolled-back probe run. No SQL access for S2-Calendar.
- **Priority order:** A, then B, then C, then D and onward. If 07:00 cannot cover everything, deliver A and B first.

| # | Item | Keys | Fields wanted | Used for | First asked |
|---|---|---|---|---|---|
| A1 | Live function checksums | — | `md5(pg_get_functiondef)` for `security.calendar_decision_record_v1` and `security.d74_rule_b_v1` | Sydney prep gate G1; field-map section 3 | 19:43 |
| A2 | Sydney intake mapping, active block | Sydney 00026A | Active version ID; `calendar.year`; `calendar.periods` keys and dates; `calendar.months` keys; `scope`; `default_intakes` | Sydney prep gate G2 and merge rule | 20:45 |
| A3 | Sydney 2027 calendar sources and decisions | Sydney 00026A | Source IDs and addresses; decision IDs; edition; period labels; dates; verdict; `withdrawn_at` | Sydney prep gate G3 (no duplicate) | 20:45 |
| A4 | Research-period labels on row 2 | 008408M, 009061C, 050922K, 061144A | Per stored copy: printed "Research Period N" labels (label only) | Expected values for Sydney steps 5 and 6 | 20:45 |
| B1 | **Answered 23:00 by Build-Validate (#2751): no longer needed** · Intake receipts for a source compare | 081540A, 075262B, 084284K (077470M has stored evidence `cadd7c25b78476cf`, per Feedback-Closure #2666, and goes to Feedback-Closure; it is no longer needed here) | Per intake row: `start_date`, period label, `intake_year`, `status`, Rule B receipt (proposal ID, calendar date), evidence ID | Feedback acceptance (source compare) | 19:43 / 20:45 |
| B2 | Duplicate undated intake rows (shared cause reproduced on Swinburne 098496E by Build-Validate; Build-Write owns the fix; still useful for confirmation) | 077443C, 082609K | Both rows: `start_date` (or null), period, `intake_year`, `status`, created by, receipt | Decide between UniWrite and UniPublish for the duplicate | 19:43 |
| B3 | Unworklisted feedback course | 111122M | Link status; intake reader result; stored copy ID | First failed transition | 20:45 |
| C1 | Dual-gap intake keys | the 80 routed keys (S2-Reader routing) | **Already on S1-Build's list** | Intake classification | — |
| C2 | International copies | 105 keys; Griffith 4; La Trobe 3 | **Already on S1-Build's list** | View, year and period read | — |
| D1 | UoW PhD page: CRICOS printed? | the 14 UoW keys in batch 14 (`SHARED_PAGE_ATTRIBUTION`) | Per code: does the stored PhD copy print this CRICOS code (yes or no) | GOLD2 identity: keep held, or open a Layer 4 item | 19:45 |
| D2 | UTS reader rule gap | UTS 46 (batch 7) | Per key: stored copy ID; reader status; printed intake label family (label only, at most 80 characters) | Reader rule delta | 15 Dec 17:45 |
| D3 | ACU `READER_NO_MATCH` | ACU 6 (batch 8) | Per key: stored copy ID; printed intake label family (label only) | Classify. The ACU 13 are settled and **not** requested | 17:45 |
| D4 | Federation and Sydney research keys | Federation 21; Sydney 12 (batches 10 and 11) | Per key: does the stored page print "Research Period N" or another research term (label only)? | Research terms only where the course offers them | 17:45 |
| D5 | Divinity onboarding | Divinity 16 (batch 14) | Stored copy IDs; any printed intake label family (label only) | A calendar and intake module proposal | 17:45 |
| E1 | D74 disposition after the view | 48 keys marked `VIEW_OK_STORED_INTL_COPY`: Swinburne 10, Monash 14, VU Sydney 10, Deakin 8, Adelaide 6 (batches 9, 12, 13, 15; extended 23:25) | Per key: latest D74 intake disposition (`ROW_VERIFIED`, `RULE_B_*`, `TARGET_YEAR_UNPROVED`, no row, and so on), receipt ID if admitted | Find the first failure after the view (added 22:45, after the 098496E gain) | 22:45 |
| F1 | T05 two-source lineage (S3-Release-QA BLOCKED, 23:19) | ANU 082290F | Per 2027 intake row (Semester 1 22 Feb, Semester 2 26 Jul): course-page evidence ID and printed period label (label only); Rule B receipt (calendar proposal ID, calendar date, calendar source address); admission receipt; active or not | S2-Calendar checks offer plus calendar lineage for T05; S1-Build gives both consumers' current values | 16 Dec 00:05 |
| F2 | Intake consumer retention (added 16 Dec 06:25; COORD #2984 §6) | Sydney 077470M | Zoho v3 and Website v3 intake dates now, with read time; expected `2027-02-22;2027-08-02` as at 00:31 | S2-Calendar confirms the same-hour intake trace and next-cycle retention; it is a save A check too |
| F3 | Supporting commencement evidence (added 16 Dec 06:45; Programme Control #2994 item 3) | UTS 040712C, 079765B; Newcastle 106894J; CDU 108260E (course UUIDs in the key CSV) | Per active 2027 intake row: date, printed period label (label only), evidence ID and its page view (intl or domestic), Rule B receipt (calendar decision ID) or `none`, admission receipt; plus whether the English evidence and the intake evidence are the same stored copy | S2-Calendar states for each course whether the commencement is proved from the international copy; for Newcastle, this tells whether the international view is already proved for intakes on the same page |
| F4 | Curtin 041070B course-period and calendar check (added 16 Dec 07:45; PC #3038 item 1, COORD #3043) | Curtin 041070B (Psychology); widened 16 Dec 09:25 to the 39 Curtin courses left with no intake after the recovery (S1-Build #3105) | Printed period labels on the stored international copy (labels only), evidence ID and capture date; any line printing a 2027 year beside a period label (label and year only); Curtin's approved, not-withdrawn 2027 calendar decisions (decision ID, period label, date, source address, registered or not) | S2-Calendar returns proved start per label, hold, or absent; no inference, no replacement date |
| F5 | Declared view facts (added 16 Dec 08:45; S2-Reader #3070/#3082) | Newcastle 00109J; Canberra 00212K | Active mapping `page_view` declaration (location, marker) per module; per stored course copy: URL, view parameter, capture date (no page text) | S2-Calendar (or the named view owner) runs declared-view-check for intakes |
| F6 | Intake facts for PC #3129/#3153 rows (added 16 Dec 10:45) | 134 keys (32 added 10:45; 102 added 11:25 from S2-Reader's 954 support pack: all S2-Calendar-led intake rows except 6 stale copies and 1 rolling; course UUIDs in the key CSV) | Per cited evidence ID: printed intake or period labels, months, any day with year (labels and dates only), view or audience marker; for the five Flinders Academy guide courses, the guide's stored-copy evidence ID and registration state | S2-Calendar returns a scoped rule row with test, a hold, or ABSENT_ON_PAGE per key |

**Key file (21:50):** [`S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv`](S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) has 171 rows (item, provider, CRICOS code, course UUID where known), with no duplicate item and key. It covers A4, B2, B3, D1 to D5, E1 and F1 (updated 16 Dec 00:05; B1 was answered by Build-Validate). C1 and C2 are already on S1-Build's list.

**Not requested:**
- JCU: the gap is a capability (V72-CLOSE item iv), not data.
- ACU 13: a Rule B evidence conflict.
- Wollongong 14 for capture: withdrawn.
- Curtin: paused.
