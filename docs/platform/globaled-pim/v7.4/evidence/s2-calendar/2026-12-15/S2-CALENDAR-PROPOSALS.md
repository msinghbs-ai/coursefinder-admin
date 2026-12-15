# S2-Calendar staged proposals: implementation-ready pack

**Thread:** PC-AU-S2-20261215-S2-CALENDAR, under PC-V74-PARALLEL-01.
**As of:** 15 Dec 2026, 19:30 AEDT; P1 corrected 20:05, P1/P3 mapping-block detail added 19:43.
**Owner:** S2-Calendar, which owns intake-module configuration, scoped calendars and the assigned international views.

**Status of everything here:** staged, tested offline, **not saved, not recorded, not activated**.
- No SQL, capture, paid call, live setting or mapping save was made to produce this pack.
- Every value comes from evidence already stored on the platform, as recorded on Admin main. The public reads used for scope checks are named as corroboration only.
- Course evidence and calendar evidence are kept separate.
- Rule B applies throughout: a date comes only from an approved calendar decision, and a day is never inferred from a month.

## Shared preconditions (apply to every proposal)

1. **Engine-V74 A1 deployed (active-version isolation).** Until then a saved or qualified version can be read as active (the `max(version)` defect). No proposal here is saved before A1 is verified live.
2. **Platform Admin approval in writing for each calendar decision.** `security.calendar_decision_record_v1` is a Platform Admin route. COORD-S1 makes the one call after approval.
3. **Each written row still passes its own course-level gates:** own stored page, single CRICOS identity (GOLD2), international view, D74 validator, receipt, and Website v3 and Zoho v3 read-back.

## P1. Sydney 00026A: 2027 research-period calendar (**already decided: PC-V73-30**, corrected 20:05)

> **Correction, 15 Dec 2026 20:05.** This decision already exists. [PC-V73-20261214-30](https://github.com/msinghbs-ai/coursefinder-admin/blob/9e8e45972787a9c3af5388fe7f9e5200a4d330a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-30) (14 Dec 19:53, SS-Programme-Control under Platform Admin delegation) approved the same stored evidence, the same three starts and the same seven courses, with option (a). **It needs no new approval.** S2-Calendar withdraws P1 as a request for a decision. The rows below stay as the engine-checked detail for whoever operates step 4.
> - **Operator:** S1-UniFinder-Recovery, or the available authorised UniFinder owner. Recovery has held it at 19:5x (Admin #2624), pending the Platform Admin's answer on whether it runs now. S2-Calendar has no SQL or mapping-save authority, so it does not operate it.
> - **Open conflict for COORD-S1 and Programme Control, not decided here.** PC-V73-30 step 4 says "save and qualify one scoped mapping from the active version". PC-AU-S2-20261215-02 (15 Dec 12:03) says "No mapping qualification or activation while the max(version) defect remains unresolved". Under that defect, a newly qualified version can be read as active.
> - **What the engine trace adds for the operator (Route 2 detail below):** the `calendar.periods` keys exactly as printed; `default_intakes` not "true"; and a merge with Sydney's existing calendar block, not a replacement.

| Item | Content |
|---|---|
| Problem | 7 research courses whose own stored pages print "Research Period N" cannot be dated: Sydney has no 2027 research-period calendar decision |
| Keys | 000704A, 008408M, 009061C, 0100200, 050922K, 061144A, 068924E (course UUIDs in [batch 10](S2-CALENDAR-BATCH10-CDU-SYDNEY-RECONCILED.csv)) |
| First failed transition | D74 Rule B: `RULE_B_APPROVED_CALENDAR_REQUIRED` for a named research period |
| Calendar evidence | Stored copy `391233e0` (sha-256 `d3fd7c01…`), Sydney's HDR "Research periods and census dates" page. Recorded word for word in Recovery's [approval pack](../../../../v7.2/coord-s1/2026-12-14/SYDNEY-RESEARCH-CALENDAR-2027-APPROVAL-PACK.md) |
| Authority for scope | Platform Admin, 12:41: research terms are intake candidates where the course offers the period and the official calendar sets the commencement |
| Route 1 (Platform Admin) | `security.calendar_fact_source_register_v1(provider, '<stored address>', reason, approved_by)`, then `security.calendar_decision_record_v1(provider, 2027, '<stored address>', quotes, reason, approved_by)` |
| Quotes | `[{"period":"Research Period 1","date":"2027-01-01","quote":"Research Period 1, 2027 1 January"}, {"period":"Research Period 2","date":"2027-03-01","quote":"Research Period 2, 2027 1 March"}, {"period":"Research Period 3","date":"2027-07-01","quote":"Research Period 3, 2027 1 July"}]`. Research Period 4 is **not** used (2026 only) |
| Route 2 (after A1) | One Sydney intake mapping version with a `calendar` block scoped to research courses whose page prints "Research Period", saved and qualified through the existing mapping routes |
| Route 2 detail (engine trace, 19:50) | **The decision alone dates nothing.** The reader dates a named period only from the mapping's `calendar.periods[<period as printed>]` for `calendar.year` (`coverage-sweep/ondemand.ts`). So: (a) keys spelt exactly "Research Period 1/2/3" with 2027-01-01, 03-01 and 07-01; (b) **`default_intakes` not "true"**, or every course would get every period (`d74-proof.ts` `calendarIntakes`); (c) merged with Sydney's existing semester entries, because one block holds one `year` and one `periods` map. Proved offline: [`calendar-path-emulation.py`](calendar-path-emulation.py), 29/29 ([field map](INTAKE-CALENDAR-FIELD-MAP.md)) |
| Tests | [`sydney-research-calendar-check.py`](sydney-research-calendar-check.py): **7 of 7 PASS** ([output](sydney-research-calendar-check-output.txt)). Positive: 3 starts with exact quotes. Negative: RP4 2026; enrolment, census and end dates; 2028 target; month only; the "Febuary" census cell |
| Expected gain | Up to **7 distinct courses**, about 12 dated rows. Not counted until D74 receipts |
| Recommendation | Already approved (PC-V73-30, option a). Operate per that decision: one course end to end first, then the other six; other Sydney HDR courses only through ordinary scheduled reads under the same checks |
| Dependencies | An authorised operator (Recovery, held); the max(version) conflict resolved (A1 or a ruling); the Sydney intake mapping version and block (export part 2b) |

## P2. UWA 00126G: intake delta for study-course pages

| Item | Content |
|---|---|
| Problem | UWA intakes v16 reads handbook addresses only, and the UWA handbook prints no intake period. One course's study page prints "INTAKE PERIOD / Semester 1, 2027" |
| Keys | 0101919 Doctor of Optometry (positive). 047155D, 086296A, 095412E and 106082A gain only if their pages print the year ([batch 5](S2-CALENDAR-BATCH5-UWA-RECONCILED.csv)) |
| First failed transition | Read: the mapping does not read study-course addresses |
| Course evidence | Stored copy `22a31c57` (12 Dec), bound copy `e3917912` (2 Nov): one CRICOS, the course's own, international view. UWA's approved calendar dates Semester 1 as 2027-02-22 |
| Change | (1) Add `www.uwa.edu.au/study/courses/<slug>` to the intake module's `url_pattern`. (2) Add the intake pattern `INTAKE PERIOD\s*(?:/\s*)?Semester\s+([12]),\s*{year}(?![0-9])`, which yields the period "semester N". The date comes only from the approved calendar |
| Tests | [`uwa-intake-pattern-check.py`](uwa-intake-pattern-check.py): **11 of 11 PASS** ([output](uwa-intake-pattern-check-output.txt)). Negative: no year; "Semester 1, Semester 2"; "January 2027"; "Trimester 1, 2027"; "Not available in 2027"; 2026; digit run; wrong order |
| Expected gain | **1 distinct course**, complete (it is one field short) |
| Risk | Widening `url_pattern` changes which addresses count as course pages for all 334 UWA courses. A container qualification run is required (Recovery's caution, 13 Dec) |
| Dependencies | A1; the UWA intake mapping version and block (part 2b); the qualification run |

## P3. La Trobe 00115M: 2027 calendar (LTU-CAL), extended to 9 periods

| Item | Content |
|---|---|
| Problem | No approved 2027 La Trobe calendar decision. LTU-CAL has been held since 10 Dec (refused by a permission check) |
| Position in the chain | **A dependency, not the first failure.** La Trobe's 31 capture-view keys first need the international data address (Engine-V74 item 2; S3-Build-Acquisition case A) |
| Calendar evidence | Stored copy `f68dbfc1` (2027 academic calendar PDF, week grid; year from "Academic Year 2027"). Provider reader rules 256 and 257 have been set since 10 Dec |
| Quotes | Semester 1 2027-03-01, Semester 2 2027-07-12; Terms 1 to 6 on 2027-01-04, 03-01, 05-03, 07-12, 09-06 and 11-01; Summer 27/28 2027-11-01. Each has a week-row quote and a period quote ([fixture](LATROBE-00115M-CALENDAR-FIXTURE.json)) |
| Scope check | The calendar prints no campus or audience limit. La Trobe's census-dates page names only OUA, PSB Singapore, non-standard periods and research as separate cases. These come from public reads, as corroboration only: **each line must be found in `f68dbfc1` first** |
| Tests | Fixture with 9 positive rows, 9 negative controls (orientation ×3, census ×2, Summer 26/27 end, TBC holidays, census-page columns, 2028) and 8 course-side cases. **Engine emulation (19:50):** all 9 quotes record with rules 256 and 257 (`year_basis = year_heading`); refused without rule 256 ([`calendar-path-emulation.py`](calendar-path-emulation.py)). The month-only course case's reason is corrected in the fixture: it is held by the reader (no `calendar.months` entry), not by Rule B ambiguity |
| Mapping block | As P1: `calendar.periods` keys as La Trobe pages print them ("Semester 1", "Term 2" …) for 2027; no `default_intakes`; no `calendar.months` March or November entry (two periods share each date) without a decision on what a month-only page means |
| Recorder finding | The recorder accepts any quote that prints the period, including an orientation row. Excluding orientation, census and teaching-end rows rests on the approver's choice of quotes. A generic start-marker check is a reader-owned question (S2-Build-Reader), not proposed here |
| Expected gain | 0 until the international copies are read. Then only courses whose page names a 2027 period |
| Dependencies | `f68dbfc1` version (V1.1 or V1.2) and line match; Platform Admin approval; Engine-V74 item 2 |

## P4. Recapture through the declared view for `CAPTURE_INTL_MARKER_MISSING`: held

| Item | Content |
|---|---|
| Status | **Held.** Programme Control: no global recapture. The Firecrawl billing reserve was reached at 15:11, so paid captures stop until 1 Jan |
| Scope if revived | 82 intake keys at providers whose declared view is active (Melbourne v56 and Griffith v15 confirmed). JCU and Canberra excluded |
| Condition | Effective read order, per-provider limit, maximum credits and stop condition evidenced first. `$0` direct-first only by per-provider `all.read_order` |
| Superseded by | S3-Build-Acquisition slot 4 (declared-view acquisition: selects matching stored international evidence; no recapture) |

## Withdrawn (kept for the record)

- Griffith `location=intl` view (12:55): **already active** in v15 (S1-Build part 2a).
- Melbourne `residency=international` view (13:07): the active view is v56 `data_path` `/find/courses/{any}/{slug}/how-to-apply`.

## Release-case mapping (V74-DELIVERY.md, twenty release cases)

- **T05** (term to central calendar, ANU 082290F): already verified by S3-Release-QA 18:36. P1 and P3 follow the same pattern (course term plus central calendar), with both lineages kept.
- **T06** (Curtin application and event dates as false starts): the negative controls in P1 and P3 (census, enrolment, orientation, end dates) are the same class.
- **T09** (each field uses its own active block): P1 and P2 are intake-module only. Fee modules are untouched.
