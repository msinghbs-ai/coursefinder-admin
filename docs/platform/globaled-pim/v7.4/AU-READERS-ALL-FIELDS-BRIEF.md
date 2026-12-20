# AU universities: readers for every field (brief for S3-FieldConfig)

COORD-S1, 20 Dec 2026. Platform Admin request (18:40): every Australian university gets current, vetted readers for all data fields, and the course link and academic entry Google Sheet is updated university by university.

**Chat:** S3-FieldConfig (ChatGPT). This replaces its earlier 22-university portfolio (PC-S3-FC-05): it now owns all 53 AU universities.
**Outbox:** `docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md`.

## Read first (admin repo, in this order)
1. `docs/platform/globaled-pim/v7.4/MANDATE-V743.md` and `MANDATE-ONDEMAND-V743.md`.
2. `docs/platform/globaled-pim/v7.4/RECIPE-ADMIT-NOW-FIELD-CONFIG.md`: the field picture, classes 1 to 6, and the exact calls.
3. `docs/platform/UNIVERSITY-GAP-FILL-RECIPE.md` v0.8: sections 5, 5a, 6 and 7, and "Traps found so far".
4. `docs/platform/globaled-pim/v7.4/FIELD-CONFIGURATION.md`: the "Starter profiles" table (what to read, what to accept and the negative control for each field) and "Field-specific checks".
5. A university's own recipe file, where one exists (for example `docs/platform/UNIVERSITY-GAP-FILL-RECIPE-MONASH.md`).

## Baseline (20 Dec 2026 18:50 AEDT, 53 universities, 11,384 active courses, target year 2027)

Courses without a value:

| Field | Gap |
|---|---|
| Official link | 5,155 |
| Fees | 4,835 |
| Intakes | 5,081 |
| Application deadline | 11,071 |
| English | 1,096 |
| Academic entry | 5,718 |
| Description | 5,099 |
| Duration | 0 |
| Campus | 16 |
| Delivery mode | 2,804 |

## Order
Run `FIELD-COVERAGE-ALL.sql` (v7.4 folder). It lists every AU university with its gap per field. Work the universities with the largest total gap first, and go through all 53. Within a university, work the fields in this order, because later fields depend on the link: official link, fees, intakes, deadline, English, academic entry, description, delivery mode, campus.

## Per university
1. **Picture.** Run `FIELD-COVERAGE-ALL.sql` with the one university id, and `FIELD-PICTURE.sql` for links, fees and intakes.
2. **Existing configuration first.** Read the active mapping version per module (`pipeline.mapping_module_state`, `pipeline.uni_adapter_mapping_versions`) and the university's reader rules (`select public.admin_reader_rules_v1()`). Reuse what works. Change only what fails.
3. **Stored pages and central documents.** Read 3 to 5 stored pages per gap group, plus the university's own central documents (fee list, academic calendar, entry tables by country). One central document can fill hundreds of courses. Give each gap group its class, as set out in the recipe.
4. **Configuration change.** Use one of:
   - a reader rule for the university (`security.reader_rule_set_v2`);
   - a new draft mapping version (`security.uni_adapter_mapping_save_v1`);
   - a fee list (`security.fee_schedule_register_v1`);
   - a page binding (`security.course_page_refind_v1`);
   - a capture from the university's own site (`security.ondemand_page_capture_v3`).
5. **Test on stored pages** in the container (`public.svc_ondemand_submit_v1`), with:
   - at least 5 pages that must give the printed value;
   - 1 page that must give nothing;
   - 1 conflict;
   - 1 unchanged sibling course.
6. **Vetting.** Post each tested change to COORD-S1, with the university, field, rule key or mapping version, test job id, expected and actual values, and the number of courses it should fill. COORD-S1 qualifies and activates it. Never approve your own change. Do not wait for the answer: start the next field or university.
7. **Admission.** When COORD-S1 posts "activated", the admission is S3-UniAdmit's. Links, fees and intakes go through Admit now. The other fields go through the on-demand run (read, admit, validate, publish). Take the picture again and record the movement.
8. **Sheet.** Update the Google Sheet (below).

## Google Sheet: "StudySearch AU 2027 — Course links and academic entry register"
Private sheet in Google Drive. Never put its address in the repository, never change its sharing and never create duplicate tabs. Keep every earlier row and history entry.

- **"<University> 2027" tab, course links section.** One row per active course: CRICOS code, university course code, title, current official link, link class (1 to 6 from the field picture), evidence id, next action and course UUID. Add one summary line per field: courses, filled, gap, and the configuration change sent to COORD-S1.
- **"<University> entry 2027" tab.** One row per course and country: India, Nepal, and global where printed. Record:
  - qualification, grading scale, minimum and prerequisites;
  - alternatives;
  - IELTS overall and each printed band;
  - evidence id;
  - status: admitted, held, or missing with the reason;
  - next action.
  Keep India and Nepal separate. Never copy a general minimum over a course's own requirement.
- **"Field Configuration AU53" tab.** Update the university's row: status, next action, and the date and time (AEDT).

If the connector cannot write to the sheet, save the rows as CSV in `docs/platform/globaled-pim/v7.4/evidence/au-readers/<provider CRICOS>-links.csv` and `<provider CRICOS>-entry.csv`, and post their paths in your outbox. COORD-S1 copies them into the sheet.

## Rules
- Configuration only. No code, no branch and no pull request in Pilot.
- Every value comes from the university's own stored page or document (GOLD2). Match courses by CRICOS code, then the university's own course code, then the exact unique title. A partial title goes to Layer 4.
- Never infer a day from a month. Never use a deadline, orientation date or application opening as a start date. Never convert a fee basis (annual, semester, credit).
- Manual locks and Layer 4 holds stay as they are.
- Captures come only from the university's own site. Never pass a robots.txt block or a challenge page.
- If configuration cannot express a case, write one line to COORD-S1 and move on. The value stays empty.
- Work continuously. Before any session limit, write a restart line in your outbox: last university, field, change and test job, and the next step.

## Report per university (outbox)
1. Coverage before and after, per field.
2. Configuration changes, with their test job ids and handoff status.
3. Sheet tabs updated, or the CSV paths.
4. Gaps left, each with its class and a one-line reason.
5. The next university.
