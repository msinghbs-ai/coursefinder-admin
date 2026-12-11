# Engine role, step 1: the field check ledger (CF-247 s1902)

Lane S1-Build-Admission, item 6. Record of the approval, the design and the live read-back.

## Approval

- Platform Admin, 11 Dec 2026 19:28 AEDT, by name, in the S1-Build-Admission chat: build the engine role in the v7.2 flow section "Engine role: check the value, ask for proof, track what is missing" (field contracts, proof, relationships, gap requests to UniFinder) as global capabilities driven by configuration, after PR 1 to PR 5.
- Platform Admin, 11 Dec 2026 20:18 AEDT, by name, in the same chat: "build a field check ledger as part of item 6: one row per course, field and year, written on every check (last checked time, evidence id, outcome New / Changed / Same / Absent on page / Held with reason / No page, value before and after, changed by engine, validator or Layer 4). The reader records 'no 2027 value on this page' per course and field so Absent on page is provable. D74 re-confirmations update last checked. New table beside the data, frozen consumer API untouched, global with no university settings. Add a report per university (checked, new, changed, same, absent, held, no page) on the Admin screen. Build first in item 6, before the view-window and year fixes."

Pilot pull request: CF-247 s1902, migration `20261215120000_cf247_s1902_field_check_ledger.sql`. Guard: `tests/uat/cf-247-s1902-field-check-ledger-contract.spec.mjs`.

## Why

Before this change nothing recorded when a course field was last looked at. A value D74 re-confirmed (`FIELD_ALREADY_FILLED`) left no trace, a page that prints no value for the year left no trace at all (the reader read nothing, so D74 had no row to judge), and a lane could not show "absent on page" from the platform's own records.

## What it is

| Part | What it does |
|---|---|
| `pipeline.field_check_ledger` | One row per course, field and reporting year: first and last checked, number of checks, evidence, outcome, held reasons, value before and after, changed by (engine, validator, Layer 4), the source record and its detail. Upserted on every check. Beside the data: no catalogue or consumer object is read into or changed. |
| Outcomes | **New**: a value admitted where the ledger held none. **Changed**: a different value admitted. **Same**: the page re-confirmed the value (D74 `FIELD_ALREADY_FILLED`, or an admitted value equal to the last one); last checked moves. **Absent on page**: the university's page prints no value for the year (the reader's own record). **Held**: with every reason. **No page**: no bound official page (`OFFICIAL_COURSE_BINDING_MISSING`). |
| Writers | Triggers on the existing records, so every current and future writer is covered: D74 row dispositions (engine), validator outcomes (`invalid` holds; anything else moves last checked), Layer 4 decisions on course items (approve and edit-and-approve write the value; reject holds), and reader results (absent on page). Several rows for one course and field in one batch roll up: admitted, then same, then held with every reason. A writer failure is kept in `pipeline.field_check_ledger_errors` and never stops the check. |
| Field names | `pipeline.field_check_fields` lines up the engine's field names with the validator's target tables and Layer 4 field codes. Global rows only. |
| The reader's record | `fields_v1` adds `year_presence`: the target year, the years the page prints (fee text and page text) and, per field, `fees_absent` / `intakes_absent`. A field is absent only when the page is read as the international view, nothing was read for the field, and the target year is printed nowhere in that field's text (intakes: and no month-only start wording, which a calendar may date). A page that prints the year but where nothing was read stays held (an engine gap), never absent. English has no year and gets no absent record from this. |
| Report | `security.field_check_report_v1(since, field)` and `public.admin_field_check_report_v1(hours, field)` (Curator and above): per university, courses, checked, new, changed, same, absent, held, no page, last checked. Window: setting `field_check.report_window_hours` (24). Screen: Layer 2/3 Build & enrich › Universities › fold "Field checks: what each university's last checks found". |
| Seed | At release the ledger is filled from the day's D74 dispositions (since midnight Melbourne): the last batch per course and field, with the number of batches as checks. |

## Not in this change

- The catalogue's own "last checked" columns are not written (the ledger is beside the data; the consumer API is frozen).
- Absent on page is recorded only for pages read after the reader release (the reader's record is new); earlier readings are not re-read for it.
- The engine-role steps that follow, each designed in the lane mailbox first: (a) the international-view check reading only the first ~3,950 characters; (b) intakes printed with no year getting their year from the university's calendar.

## Effects to expect

- The reader container is released with this change, so its build changes. The container-proof comparison (`d74.proof_source = container`) compares per build: jobs fall back to the database proof until the new build has 20 clean jobs per field again. This is the safety design of s1899, not a fault.
- Each D74 batch, validator run, Layer 4 decision and reader result does one extra upsert; rows are written in one lock order.

## Live read-back

*(added after merge)*
