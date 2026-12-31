# Rehearsal 1: Federation through every module

S2-Build, 31 Dec 2026, 18:55 AEDT. Order: `../S2-BUILD-FINISH-V743.md` §5, Thu 19:00 and 20:00. The same runsheet is used again for rehearsal 2 (Fri 20:00), that time with the update cycle (steps 1 to 3 of `UPDATE-CYCLE-V743.md`) once #2725, #2724 and #2727 are live.

**University:** Federation University Australia (`9cc8ef21-52ec-4c18-849a-598ba1072459`).
- 169 active courses; 149 bound to a stored copy.
- Switched-on modules at 18:50: fees v28, intakes v25, English v31.
- **Test course:** 117557B (Bachelor of Nursing), the course of the 30 December simulation.

**Fee step:** if Federation's 2027 fee list is not switched when step 5 runs, the fee step is run on Southern Cross's 2027 list (`f30cd2cd-01fc-458e-a061-b7aa5faa8a00`) instead, and the line says so.

**Times:** Australia/Melbourne. Nothing is merged and no database test runs from 19:30 until the rehearsal ends.

## Rules for the run
- **Who starts it.** The run is started the way any chat starts admission: Admit now through the on-demand API.
  - S2-Build has no lane key, and a build chat does not admit values.
  - So the start (step 3) is made by the **uniadmit** lane (S1-UniAdmit) at 20:00 with the request below. S2-Build reads every module back from that run.
  - If no start is made by 20:10, S2-Build runs steps 4 to 9 rolled back on the newest signed readings, and the RESULT says "rolled back, not live".
- **Stored pages only.** No fetch, no Firecrawl and no AI. Spend US$0.
- **Each line is a fact.** A step that does not give what it must is a **fault**: one line, one owner, one hour. A fault never stops the remaining steps (mandate rule 9).

## The steps
| # | Module | The call | What must come out |
|---|---|---|---|
| 0 | Before (19:30) | Read-only: live head, Pilot main, reader build, active cron, the D74 drift count; Federation's switched modules; the bound copies and how many have a signed `fields_v1` reading on build `7f3a3edb9bc5` | Head 20261217230894 or the newer one S1-Build stood down on; build `7f3a3edb9bc5`; cron 23. At 18:50, 61 of 149 bound copies are read on the current build: the other 88 are read in step 4 |
| 1 | UniScout | `security.uniscout_verdict_v1(fed)`, `security.uniscout_field_verdict_v1(fed, field)` for fees, intakes and English | One verdict per field with its build. At 18:50 every field reads `passed: false`, with the profile still `probing`: recorded as found, not a stop |
| 2 | UniFinder | No new address is looked for in rehearsal 1 (UniFinder's yearly look is cycle step 3, in rehearsal 2) | The bound address of 117557B is the one on the course page (`coverage_course_pages`) |
| 3 | Start (Admit now) | **Corrected 19:40 (S2-Build): the request keys are `universities` or `courses`, and English is admitted for named courses only; the call written here first would have been refused.** Two calls: (a) `public.svc_basic_admit_now_v1('uniadmit', '{"universities": ["9cc8ef21-52ec-4c18-849a-598ba1072459"], "fields": ["fees", "intakes"]}')`; (b) `public.svc_basic_admit_now_v1('uniadmit', jsonb_build_object('courses', (select jsonb_agg(course_id) from pipeline.coverage_course_pages where provider_id = '9cc8ef21-52ec-4c18-849a-598ba1072459' and status = 'bound'), 'fields', '["english"]'::jsonb))` | `request_id`, one Federation unit, nothing refused. **Preview first:** `admin_ondemand_run_v1(scope, steps, 'preview')` lists the steps |
| 4 | UniRead | The run's `fields_v1` reader jobs (`pipeline.reader_jobs`, `reader_job_receipts_v1`) | Every job has a complete receipt. Every bound copy has a signed reading on build `7f3a3edb9bc5`; `results_failed` 0 and `unaccounted` 0 |
| 5 | UniAdmit and UniGovern | `pipeline.admit_now_units` (phase, counts by field), the governed writers `reader_job_admit_fees_governed_v2` and `reader_job_admit_intakes_governed_v2`, and the cycle report | One recorded outcome per course and field: filled, replaced, unchanged, or held with its reason. **Unchanged pages write nothing** (update-cycle test 7). Fees: the year in force is 2027 |
| 6 | UniWrite | Receipts in `pipeline.admin_control_events` (`contract` `pilot_write_v1`) for the run's request | One receipt per written row, and none for an unchanged one. A replaced value has two receipts: new in, old out (test 2) |
| 7 | UniValidate | `security.pilot_write_validate_v1(event, 1, true)` for each receipt of step 6 | Every receipt passes: the row is there, and it shows on the consumer |
| 8 | UniPublish | `public.website_v3_course('117557B')` and `public.zoho_v3_course('117557B', 'IN')` and `('117557B', 'NP')`. Same for every course written in step 6 | The year-in-force fee (2027, not 2028); starts in 2027 and none in the past; English with its four skills; entry rows for India and Nepal; only open awards. Both feeds agree |
| 9 | UniTrace | `security.pim_record_trace_v1(course, field, true)` for 117557B and three written courses, per field | One line per course and field: looked at, changed or not, why |
| 10 | After | The unit's state is `done`; the request is closed; nothing is left `running` | Unit and request closed. Every course has one outcome per field |

## The result
- **Posted as:** `coord-s1/mailbox/S2-BUILD-TO-COORD-S1.md`, one RESULT line at 21:00. Steps passed, steps failed, and the fault list (owner and hour each).
- **Each fault** also goes to the owner's inbox line in `LANES-TO-S2-BUILD.md` or `COORD-S1-TO-LANES.md`.
- **Rehearsal 2 (Fri 20:00)** repeats steps 0 to 10, then the update cycle, against the nine tests in `UPDATE-CYCLE-V743.md` §7.

Signed: S2-Build
