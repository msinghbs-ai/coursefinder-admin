# One admittance flow (v7.2)

**Last updated:** 9 Dec 2026 16:45 AEDT · Rule 0 items 7 and 8 (Platform Admin, 8 Dec 22:11 and 9 Dec 14:05 AEDT)

Every value, and every exception, goes through the same steps. No status is set by hand, no side path is used, and registers and sheets only mirror the outcomes recorded in the database.

## The steps

| Step | What happens | Where it lives |
|---|---|---|
| 1. Capture | The university's own page or document is stored as evidence (stored copy first; Firecrawl only for a named page whose copy is due for a re-check) | `pipeline.evidence_artifacts`; `security.ondemand_page_capture_v2` |
| 2. Bind | The page is linked to its course, proven by the course's own CRICOS code on the page | Official-link route; `catalogue.course_links` |
| 3. Read | The reader route named in the university's settings reads the stored copy | `pipeline.uni_adapter_mapping_versions`; reader container routes (`fields_v1`, `pdf_tables`, `calendar_v1`, `page_text_v1`, `entry_tables_v1`, `aer_det`) |
| 4. Match (GOLD2) | Each value is matched to a course by CRICOS, then the university's own code, then exact unique title (with level and campus where printed). Partial or expanded titles go to Layer 4 | Reader rules (`pipeline.reader_rules`, `security.reader_rule_set_v1`) |
| 5. Validate | The write validator and D74 proof rules check the value | `pilot-write-validator` v13; D74 governed admission |
| 6. Outcome | Exactly one outcome is recorded (below) | See the outcome table |

## The five outcomes

| Outcome | Recorded as | Who decides |
|---|---|---|
| Admitted | A catalogue row written by the governed writer, with evidence | The flow (machine), within the rules |
| Held | A Layer 4 item | A person in Layer 4 |
| Not stated on the page (absent) | `pipeline.course_field_absence` row (`not_on_this_page` or `explicitly_not_stated`) from a reader run on the stored page | The flow; re-checked when the page changes |
| Not offered | A Layer 4 `not_offered` item (`security.flag_raise_v1`, field `official_url`) with the university's own evidence (course list, fee schedule "teach out", course-structure page) | The Platform Admin in Layer 4; approval retires the course |
| Not for international students | Read from the university's own international page and applied through the governed correction (`security.course_fact_correct_v1`, kind `open_to_international`), with evidence and an event | The flow, with evidence |

## Rules that govern the flow

- **Rule 0 (code or configuration):** a pull request is only for UI or generic engine work, approved by the Platform Admin by name before it is opened. Data admission is never a pull request. If no configuration can express a case, write one line to the Platform Admin and leave the value unwritten.
- **GOLD1:** the engine is built; university work is configuration, provided to the engine the same hour.
- **GOLD2:** every value comes from the university's own stored document; capture only from the university's own host.
- **Built for many countries:** nothing in engine code is specific to a country, university or course.
- **Capture discipline (COORD-20261209-018):** stored copy first; no whole-site crawl of a host crawled in the last 30 days; single named pages only; link before re-capture.

## Known missing flow steps (one line each; no value is written until each is closed)

| # | Missing step | Effect | Status |
|---|---|---|---|
| G1 | No course-scoped page re-find: a lane cannot swap a bound `title_match` page for a better own page; only a person's Add page, or a provider-wide re-find | CQU: 9 test courses are bound to pages that hold only the lead-in; the requirement is on CQU's handbook page | Needs the Platform Admin's Add page for the 9 pages, or approval of a course-scoped re-find (engine) |
| G2 | The deterministic entry reader does not read plain sentence blocks ("Admission criteria", "Academic entry requirements", "International students:") | Federation 085622M, VU 116634B, VU 0101340, CSU 120702E read as no_reading | Approved 9 Dec (reader PR, COORD); built as an AER v2 heading-section layout because AER v1 is frozen |
| G3 | No NOT OFFERED lifecycle step outside Layer 4 | Courses still on the CRICOS register but gone from the university's site stay active until a person decides | Working as designed: Layer 4 `not_offered` items |
| G4 | No closing-date writer domain in D74 | Closing dates are read but have no governed home | Not started |
| G5 | Fees are stored with basis `annual` only | Per-semester, per-session and per-course fees have no governed home | Linked to the approved "AUD per semester" display PR |
