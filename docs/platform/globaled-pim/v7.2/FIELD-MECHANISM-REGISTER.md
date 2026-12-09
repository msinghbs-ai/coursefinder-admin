# Field mechanism register (v7.2)

**Last updated:** 9 Dec 2026 16:45 AEDT · Source: S2-Dev-B measurement DEVB-20261209-005 (15:45) and COORD live reads. Purpose: for each data field, what must be captured and which mechanism reads it. Per-university wording lives in that university's settings; nothing here goes into engine code.

| # | Field | What to capture | Mechanism | Writer / outcome | Open gap |
|---|---|---|---|---|---|
| 1 | Official link | The course's own page on the university host (international view where one exists), proven by its CRICOS code | Adapter (`url_pattern`, identity `cricos_on_page`) plus course-link search | Official-link route | No course-scoped page swap (ADMITTANCE-FLOW G1) |
| 2 | Fee from the course page | International fee block plus the year printed beside it | Adapter (`patterns.fee`, `fee.period_by_label`, `year_context`) with the `fields_v1` reader | D74 | D74 year proof ignores `year_context` (P3); fees stored as annual only (P4) |
| 3 | Fee schedule | The official schedule file of the edition year | `pdf_tables` reader / fee-schedule route (dry run, then apply a code subset) | Fee schedule apply, then republish | — |
| 4 | Intakes | Start months or periods from the course page, dated from an APPROVED calendar decision (Rule B) | Adapter (`patterns.intakes`, `intake_block_re`, period aliases) plus `calendar_v1` | D74 | Approved calendars without a decision row (P5); one job per provider in D74 (P6) |
| 5 | Closing date | The course page's "apply by" line | Adapter pattern via `fields_v1` (`closing_date`) | None | No D74 writer domain (ADMITTANCE-FLOW G4) |
| 6 | English | Course page English line, or the university's own policy table by level | D74 course English route plus provider policies (C91); reader rules | D74 | Level tables only where the university publishes them (decision 9 Dec 11:03) |
| 7 | Academic entry — tables | The university's own country or level table (PDF or HTML) | AER v2 table mapping (`PDF_TABLE`, `HTML_TABLE`, heading panels) | Entry matrix record, then Layer 4 / admit | CQU Nepal: header-less PDF, no rule key |
| 8 | Academic entry — sentences | The sentence block under the page's own entry heading | Deterministic entry reader (`aer_det`), then a Layer 4 `course_entry_first_read` item | Layer 4 approval admits `course_entry_requirements` | Reader misses plain blocks (G2, PR approved); wrong page bound at CQU (G1) |
| 9 | Scholarships | The named award page | `page_text_v1` plus the settings' scholarship rules | Native scholarship admit | — |
| 10 | Description | The course page overview | Pinned AI model (a summary, so AI fits) | Description machine admit | — |
| 11 | Delivery | The course page's mode line | `fields_v1` (`delivery`) | Writer not confirmed | Confirm writer |
| 12 | Duration | The course page's duration line | `fields_v1` (seen in text; no structured output) | None | No reader output and no writer (24 feedback items waiting) |
| 13 | Campus | The course page's location line plus calendar scope campuses | Adapter (`calendar.scope.campuses`) and `fields_v1` | Writer not confirmed | Confirm writer |

## Where the time goes (9 Dec measurement)

Writing a university's settings is not the slow part. Finding the right own page took 3 to 6 minutes, capture 0 (already stored), page text 1 minute. Work stopped at: the wrong page bound (CQU), the reader missing plain entry blocks (VU, Federation, CSU), calendar decisions (Flinders), D74 proof rules (ANU, Deakin) and D74 queue order (CDU). Baseline: median 11.5 settings versions per university; draft to first qualified a median 16.7 hours; qualified to switched on a median 45.5 hours.
