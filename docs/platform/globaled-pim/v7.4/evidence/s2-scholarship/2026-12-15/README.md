# S2-Scholarship: review of the 51 scholarship feedback items

PC-V74-FEEDBACK-SPRINT-01 · 15 Dec 2026 · offline review and test evidence only. No Pilot change, live read, live write, capture, paid call or setting.

## 1. Result

- **All 51 items are reviewed and mapped** to a first failed rule, a requirement, tests and an owner: [`SCHOLARSHIP-51-REVIEW.csv`](SCHOLARSHIP-51-REVIEW.csv). **None is closed.** 41 have one exact course code; 10 still wait on course identity (section 5).
- **SCH-A (25) is not only an acquisition gap.** The Course details list hides an award labelled 2026 from a course that has only 2027 intakes. The Platform Admin decided on 9 Dec that such an award is shown with its year until a 2027 edition is published. PR-D D2 added the year label but left that filter in place, as its own header says ("its filters are as before"). Capturing a 2027 edition is a second, separate step.
- **SCH-B (21) is two faults.** Unrelated awards get linked, and the main award gets no link when its page names no study level.
- **SCH-C (5) can be either fault.** The screen shows the same "0 of N" message for both. One fact decides: does the course have a link to any published award?
- **On 1 January 2027 the problem widens.** From the code, and if `d74.intake_reporting_year_ahead` stays at its recorded value of 1, every award labelled 2026 disappears from Course details, and every award for 2027 is marked as an earlier edition (tests Y15, Y16).

**What is proved, and what is not.** The rules below were run on the repository's own function text, with made-up awards and courses. That proves how the code behaves. It does not prove which rule each live award hits; section 6 lists the read that settles it.

## 2. Tests

| Suite | Pass | Fail (fault reproduced) | Observed |
|---|---:|---:|---:|
| Links, scope, year, dates, pages (46) · [`results-db.csv`](harness/results-db.csv) | 25 | 13 | 8 |
| Page reader (17) · [`results-reader.csv`](harness/results-reader.csv) | 10 | 6 | 1 |

- **Base:** Pilot main `c0267ba15d0729b2eb13433c994371510561968b`. Functions are loaded from `schema.sql`, then s1800, s1801, s1817, s1845 and PR-D D2. The migrations' own md5 guards passed. Resulting md5 values: [`functions-md5.txt`](harness/functions-md5.txt).
- **Where it ran:** a throw-away PostgreSQL 16 inside this session. It connects to nothing shared.
- **The database suite can pass.** A scratch edit on that throw-away copy turned all 13 failures to PASS and kept all 25 passes. The edit is not published, because code needs a named approval (Rule 0). The same was not tried for the reader suite.
- **Run again on a candidate:** start a local PostgreSQL 16 on port 54377 with user `pgsch`, run `harness/run-db.sh <checkout>`, then `psql -h /tmp -p 54377 -U pgsch -d sch -f link-year-tests.sql`. A new migration must be added to `build-sql.py` first. Reader: `node --experimental-strip-types reader-tests.mts <checkout>`.

## 3. Requirements for the authorised owners

Each needs the Platform Admin's approval by name before a Pilot branch. Items are grouped so that one change covers each group.

| Req | Fault (function) | Required behaviour | Failing tests | Must stay true | Feedback items |
|---|---|---|---|---|---|
| **REQ-6** | Award for the current year is hidden from courses with next-year intakes only (`public.portal_course_scholarships_v1`) | List it, marked with its year, while no edition of the same award for the course's intake year is published. One year back only | Y06 | Y09 to Y12 | SCH-A 25; SCH-C if linked |
| **REQ-5** | Only the first year of a label is used ("2027 or 2028", "Trimester 3, 2025 to 2027"); the page reader also keeps only the first year and misses "the 2027 intake" (`portal_course_scholarships_v1`, `studyStart` in `scholarship.ts`) | Keep every stated start year or the range; match any of them; mark the award with the year that matched | Y02, Y04, R02, R03, R04, R06 | Y03, Y05, R05, R07 | Any SCH-A or SCH-C award with two years |
| **REQ-1** | An award whose page proves it is open to the whole university, but names no level, links to no course. The version 3 reading already records this (`course_scope`), and nothing uses it (`security.scholarship_sweep_apply_v1`) | When `course_scope` is `provider_wide` and its quote is proved, link the university's higher-education courses, less any exclusions | L04 | L05: no stated scope, no link | SCH-B main award; SCH-C if not linked |
| **REQ-4** | The hourly scope rule stores "none" when it finds no evidence. That blocks later links even after the page states the level (`scholarship_mapping_decision_guard`) | An automatic "none" for lack of evidence does not block a later proved link | S04 | S05: a person's "none" is final | As REQ-1 |
| **REQ-2** | A PhD award with no level is linked by field to bachelor and coursework courses. The reader also adds coursework when a PhD award asks for a prior master | Research-only awards link to research courses only | L06, R08 | L07, R09, R10 | SCH-B; also seen on FB-11C.C03-02 |
| **REQ-3** | A level is linked even when its sentence does not state it, or the reader marked it unproved (`scholarship_ai_facts_v1`, sweep) | Keep a level only if it is proved and its own sentence states it | L08, L09, R11 | L10, R12 | SCH-B |
| **REQ-8** | Blog and story pages pass the page check, and a skip rule added on the screen never matches an address holding the word "scholarship" | Article address patterns become a setting, and the skip-rule screen can set the "unless" wording | P01, P02 (P05 observed) | P03, P04 | SCH-B "articles" |
| **REQ-9** | On 1 January the reporting year becomes 2028, so a current 2027 award reads "A later edition is not published yet" | The earlier-edition mark compares with the course's intake year | Y16 observed | Y07 | All, from 1 January |
| **REQ-10** | The course list does not send the award's nationality limit or how long it is paid | Send both; Build-UI decides the display | E01, E02 | E04 | Hand-off to Build-UI (SCH-D) |
| **REQ-11** | A passed closing date is shown beside "Opens later" | Do not show the old round's closing date as current | E03 | E04 | Matches the Adelaide observation of 14 Dec |

**REQ-2 and REQ-3 were already measured live** by S1-Scholarship-Claude on 28 Nov ([batch 10](../../../../../AU-SCHOLARSHIP-MAPPING-RULE-BATCH10-2026-11-28.md)): about 1,972 and 5,385 links, a heuristic count. Both faults still reproduce on the current function text (L06, L08), after s1817.

**REQ-7 (observed, no change asked):** `academic_year` came from an import. No page reader writes or clears it, so a 2026 label stays until a page states another start (Y14). Y13 shows that a new stated start does replace it.

## 4. Configuration examples (existing routes; nothing applied)

Details, sources and negative cases: [`SCHOLARSHIP-CONFIG-EXAMPLES.json`](SCHOLARSHIP-CONFIG-EXAMPLES.json).

| Example | What it does | Tested | Limit |
|---|---|---|---|
| **CFG-1** Exchange and mobility wording in `scholarship.scope_none_patterns` | An outbound exchange award is linked to no course | C01 to C03 | A Platform Admin setting. Acts only on awards that have proposed links |
| **CFG-2** A levels filter on one award (Course links decision) | A PhD award keeps research courses only, and later readings cannot undo it | C04 to C06 | One signed-in decision per award, and only where proposed links exist |

**Do not run `queue_review` (proposed links) across a university to unlock these before REQ-4.** The hourly rule would then store "none" for every award whose name matches no pattern.

**Configuration cannot express REQ-1 to REQ-6.**

## 5. Course identity still open (10)

| Items | Open point | Owner |
|---|---|---|
| FB-4B.3-14, FB-5.3-11, FB-5.3-29, FB-5.3-35 | Course unspecified in the feedback | Platform Admin |
| FB-6.C02-03 | Swinburne business variant | Decision pack, rows 100 and 101 |
| FB-9.C01-06 | Kaplan not recognised by Portal search | S1-Build |
| FB-9.C04-05, FB-11C.C04-02 | Several registrations share the title | S2-L1 |
| FB-9.C11-04, FB-11C.C08-02 | Title known, no code | S2-L1 |

## 6. The read that settles each item (request, not run)

**First choice, no SQL:** S1-Feedback-Closure opens the course in the signed-in Admin and reads its Scholarships section. `security.admin_course_scholarships` already sends each award's year, link basis, nationality, value, duration and closing date. Start with one course per university: 082877A, 061316G, 067604G, 084268K, 077516B, 116623E, 084823K, 0101393, 048930F, 084516K, 089205G. (Swinburne and Kaplan have no confirmed code yet.)

**Otherwise, S1-Build adds to the 16 Dec 07:00 export**, read only, for the 13 provider ids in the review file:
1. Each active award: id, name, publication status, hold reason, `academic_year`, `study_start_label`, `study_start_date`, closing date and precision, nationalities, page address.
2. Its page facts: `levels`, `levels_text`, `fields`, named titles; `checks.levels`; `course_scope`, its quote and its check.
3. Its scope decision: decision, whether the system or a person made it, reason, date; and its count of proposed links.
4. Its link count by basis, and its links to the 41 courses; those courses' active intake years.
5. The live md5 of the five functions in `functions-md5.txt`.

**How to read it:** a link and year 2026 → REQ-6. A link and two years → REQ-5. No link and `provider_wide` proved → REQ-1. No link and a system "none" → REQ-4. Award absent or unpublished → acquisition or the publishing check named in its hold reason.

## 7. Field map

| Feedback dimension | Established field | How it is set today | Common failure |
|---|---|---|---|
| Scholarship and university | `scholarship.scholarships.name`, `provider_id`, `source_url` | Page candidate, then admission | Article pages (REQ-8); main award not found |
| Eligibility | `scholarship.criteria`, `audience_readings` | Page reader and version 3 reading | Not on the course card (Build-UI) |
| International audience | `audience`; publication requires "international" | Quote must name international students | None reproduced here |
| Nationality | `nationalities` (ISO codes) | Nationality reader | Not sent to Course details (REQ-10) |
| Course | `scholarship.course_mappings` (`mapping_basis`, `proof`) | Named courses, then levels and fields | REQ-1 to REQ-4 |
| Amount and percentage | `award_value_type`, `award_amount` numeric(14,2), `award_percentage` numeric(7,4) over 0 to 100, `award_value_is_maximum` | Quoted value only | Controls R14 to R17 pass |
| Duration | `award_duration_basis`; `coverage.duration_value` and `duration_unit` | Version 3 reading fills when empty | Not sent to Course details (REQ-10) |
| Application method | `application_required`; `application_windows.application_method` | Version 3 reading | Only `application_required` is sent |
| Closing date | `application_close_date` with `application_close_precision` | Next closing round on the page | REQ-11 |
| Year | `study_start_date`, then the first year in `study_start_label`, then `academic_year` | Page reader; import | REQ-5, REQ-6, REQ-9 |
| Publication condition | `publication_status`, `pipeline.scholarship_publication_holds` | `scholarship_publishability_for_v1`, hourly | Hold reason needed per award (section 6) |
