# Intake and calendar path: field map traced from code (S2-Calendar, v7.4.1)

**Thread:** PC-V74-PARALLEL-01 / v7.4.1 / S2-Calendar. Completes the "Intake" row of V74-DELIVERY.md "Field map" for the calendar path.
**Source:** msinghbs-ai/Coursefinder-Pilot main **c0267ba**, read-only shallow clone, 15 Dec 2026 19:40 AEDT.
**Not done:** no SQL, no live definition read, no Pilot branch, no capture. Live bodies can differ from migration text when a later in-place edit was applied; each migration below md5-checks the body it edits. The live-definition check (`pg_get_functiondef` md5) belongs to S1-Build.

## 1. The path, layer by layer (v7.4.1 four layers)

| v7.4.1 layer | Object (file at c0267ba) | Inputs | What it decides | Output |
|---|---|---|---|---|
| Configuration | Mapping intake module `calendar` block, read in `supabase/functions/coverage-sweep/ondemand.ts` (about lines 440–480) | `calendar.year`, `calendar.periods{label: date}`, `calendar.months{Month: label}`, `calendar.scope`, `default_intakes` | A named period is dated **only** from `calendar.periods[period]`, with `period` as printed (exact key). A month is dated only if `calendar.months[Month]` names one period. Otherwise the date stays null | Reader row `{period, campus, date, year, kind, quote, year_basis, calendar_scope}` |
| Configuration | Reader rules (`pipeline.reader_rules`, set by `security.reader_rule_set_v1`) | `intakes.calendar_date_forms` (enum list), `intakes.calendar_year_heading_patterns` (regex list naming `{year}`), `intakes.period_aliases` ("page phrase=calendar label"), `intakes.year_sources`, `intakes.calendar_sources` | How the recorder reads a printed date and year; which printed phrases Rule B treats as the same period | Used by the recorder and Rule B |
| Configuration (Platform Admin) | `security.calendar_fact_source_register_v1`, then `security.calendar_decision_record_v1(provider uuid, edition int, address text, quotes jsonb, reason text, approved_by text)`; migrations 20261213246100, 20261213280400, 20261214110000, 20261214012100 | Stored page text for the address, the quotes list `[{period, date, quote, period_quote?}]` | Per quote: printed on the stored page; period printed in the quote (or in `period_quote` for a week grid); day and month = the first date printed after the period, in the provider's date forms; year from the quote, a markdown heading, or a year-heading rule line; no conflict with another live calendar | `pipeline.calendar_qualify_decisions` row: `provider_id, verdict='approved', withdrawn_at, edition_year, quotes jsonb, proposal_id, source_url, decided_at` |
| Container processing | `calendarIntakes()` and `intakeChecks()` in `supabase/functions/coverage-sweep/d74-proof.ts` (about lines 380–415) | Page intakes of the year, else calendar defaults **only** when `default_intakes = "true"` | Per row: `read_date`, `target_year`, `quote_on_page`, `date_in_quote`, plus `international_view` and `domestic_view` | Proof candidates (`pipeline.d74_proved_rows`) |
| PostgreSQL (UniAdmit / UniGovern) | `security.d74_intake_proofs_v1` and `_from_candidates_v1`, with `security.d74_rule_b_v1` (migrations 20261213200100, 20261213291200, 20261214012100, 20261214190000) | Non-`dated` rows go to Rule B with `(provider, year, kind, period, quote, read_date)` | `RULE_B_NO_MATCHING_START` (no date, or no matching start), `RULE_B_APPROVED_CALENDAR_REQUIRED`, `RULE_B_PERIOD_NOT_IN_QUOTE`, `RULE_B_AMBIGUOUS_START` (more than one **distinct date**), `RULE_B_DATE_CONFLICT`; else `FIELD_ALREADY_FILLED` or `ROW_VERIFIED` | Row disposition |
| PostgreSQL (UniWrite) | `security.d74_intake_batch_v1` | Verified rows | Insert with a receipt carrying `rule_b` (proposal, calendar date, calendar quote and URL) | `catalogue.course_intakes(course_id, status, intake_year, start_date, …)` |
| Delivery (UniPublish) | `website_v3_course`, `zoho_v3_course` | `catalogue.course_intakes` | Consumer projection | Website v3 and Zoho v3 |

## 2. What this means for S2-Calendar's proposals (proved offline)

The emulation [`calendar-path-emulation.py`](calendar-path-emulation.py) ([output](calendar-path-emulation-output.txt)) ports the recorder and Rule B line by line. **29 of 29 checks pass, with 1 finding.**

1. **P1 Sydney research periods.** The recorder accepts all three quotes with `year_basis = quote`. It refuses the Research Period 4 line (2026) and a census date offered as a start. Rule B passes a page row "Research Period 2" dated 2027-03-01. It refuses a wrong date, an unprinted period, Research Period 4, and a semester row against research-only decisions. A row with **no read date** gives `RULE_B_NO_MATCHING_START`.
   - **So the decision alone admits nothing.** The Sydney intake mapping also needs `calendar.periods` keys spelt **exactly as the page prints them** ("Research Period 1/2/3") for the reader to date the row.
   - **`default_intakes` must not be set:** it would give every course every period.
   - The existing Sydney `calendar` block (semesters) must be merged, not overwritten, because the block holds one `year` and one `periods` map.
2. **P3 La Trobe.** All nine week-grid quotes pass with `period_quote`, rule 256 (`day_hyphen_month`) and rule 257 (`academic year {year}`), giving `year_basis = year_heading`. Without rule 256 the recorder refuses ("prints no day and month").
   - **Correction to the 12:06 fixture (reason, not outcome):** a month-only page row "March" stays held, but **by the reader, not by Rule B**. The reader dates a month only when the mapping's `calendar.months` names one period for it; with none, the date stays null and Rule B returns `RULE_B_NO_MATCHING_START`. Rule B itself counts distinct dates, so a dated March row would pass (Semester 1 and Term 2 both start on 1 March). The fixture's month-only case is corrected in place. `calendar.months` March must not be added without a decision on which period a month-only page means.
   - The nine quotes and period quotes are the fixture's, from a $0 public read; they must still be found word for word in stored copy f68dbfc1 before use. The orientation row in finding 3 is illustrative, not a recorded quote.
3. **Finding (generic; for S2-Build-Reader, copy S1-Build):** the recorder checks that the period is printed in `period_quote`, **not that the row is a commencement**. "22-Feb W09 28-Feb Semester 1 Orientation", offered as Semester 1, is accepted.
   - Today the only protection is the approver's choice of quotes. Rule B would then date a page "Semester 1" row as 22 Feb **if** the mapping also says so. With P3's quotes it says 1 Mar, so a 22 Feb row gives `RULE_B_DATE_CONFLICT`.
   - V74-DELIVERY rule 6 and Platform Admin part F ("orientation … must never become commencement dates") suggest a configurable start-marker check in the recorder. That is generic and reader-owned, so it is **not** proposed as code here (Rule 0).

## 3. Field-map gaps to confirm live (owner S1-Build, part 2b-2)

- The live md5 of `calendar_decision_record_v1` and `d74_rule_b_v1`, against the bodies these migrations produce.
- The active intake mapping `calendar` blocks for Sydney, UWA and La Trobe (`year`, `periods`, `months`, `scope`, `default_intakes`).
- The provider reader rules `intakes.calendar_date_forms`, `calendar_year_heading_patterns`, `period_aliases` and `calendar_sources` for the same three providers.
