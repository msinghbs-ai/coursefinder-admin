# P0 Curtin recovery: the three 30 Aug 2027 collision cases, final scope and execution instructions (S1-Build, 15 Dec 2026 10:45 AEDT)

**Authority:** Platform Admin consolidated decision of 15 Dec 2026, parts A and H. Corrective scope is accepted. Execution is reserved for the Platform Admin's own signed-in session. Nothing has been run.

## 1. The three cases

| CRICOS | Course | Receipt | Row withdrawn | Date | Evidence the row carries |
|---|---|---:|---|---|---|
| 074577B | Master of Business Administration | 206889 | `d2147221-57f8-4a36-a869-c7a036c247e6` | 30 Aug 2027 | `63fa7e18`: "Trimester 1, 2028 30 Aug 2027 16 Dec 2027" (applications open and close for Trimester 1, 2028) |
| 074652G | Graduate Certificate in Business | 206919 | `cab23cca-8458-4f4a-9cdb-4db1d613f675` | 30 Aug 2027 | `ba028031`: the same table row |
| 093141F | Master of Business Administration (Advanced) | 218751 | `92480370-882f-4e8d-9cf7-4631198f775f` | 30 Aug 2027 | `9a1541e6`: the same table row |

### What is independently established

| Test | Finding | Evidence |
|---|---|---|
| Course | All three are active, CRICOS-registered and open to international students. Each stored page names its own CRICOS and Curtin course code (MC-BUSADM, GC-BUSI, MC-MBAADV) | Course page evidence above |
| Audience | Each stored page is the international view (`?region=int`). It lists "Trimester 1, 2027", "Trimester 2, 2027" and "Trimester 3, 2027" as intakes in its "Intake / Applications open / Applications close" table | Course page evidence above |
| Campus | The pages' campus selector shows Perth City, and the pages say "intakes shown are for Curtin Perth". Every one of the courses' rows has `campus_id` null | Course page evidence above |
| Calendar | Curtin's official academic calendar states "2027 Trimesters: Trimester 3, Start date Monday 30 August". The same calendar gives Trimester 1 as Monday 4 January and Trimester 2 as Monday 3 May 2027 | Stored evidence `cf76e279-7801-44cb-afc1-33039ecf3283` (https://www.curtin.edu.au/students/essentials/academic-calendar/, captured 8 Dec 2026; approved source, scope `main_teaching`, in use) |
| Calendar proof | The approved calendar proposal proves only Semester 1 (15 Feb) and Semester 2 (19 Jul) for 2027. **The 2027 trimester start dates are on the stored page but have never been proved** | `security.calendar_proposal_dates_v1` |


### Systematic check of all 485 rows (live, 15 Dec 10:5x AEDT)

The question for every row: does its date equal the 2027 start of a teaching period that the course's own stored page offers? The start dates come from Curtin's official academic calendar (evidence `cf76e279`).

**160 rows** fall on a date that starts some 2027 period in the calendar. Only **3** of them belong to a course that offers that period: the three cases above.

| Date | Rows | Periods starting that day (calendar) | Rows whose course offers one of those periods |
|---|---:|---|---:|
| 18 Jan | 1 | Extended Delivery Period 1A, Year Long, Medical School Years 4–5 | 0 |
| 1 Mar | 53 | ELB Prep 1, OpenUnis SP 1 and Session 1, Special Study Period 1, Intensive Study Period 2 | 0 |
| 26 Apr | 1 | ELB Prep 1B, Intensive Study Period 3 | 0 |
| 10 May | 5 | Block Session 4 | 0 (the five education courses offer Special Study Periods 1 and 3 only) |
| 14 Jun | 2 | Study Term 3 | 0 |
| 28 Jun | 1 | ELB Academic Session 2, Trimester 2A | 0 |
| 1 Jul | 93 | Research Term 2 | 0 |
| 9 Aug | 1 | Block Session 6 | 0 |
| 30 Aug | 3 | ELB Extended Prep 2, OpenUnis SP 3, **Trimester 3**, Special Study Period 3 | **3** (074577B, 074652G, 093141F: Trimester 3) |

**COORD-S1's further candidates (10:42 note), all checked:**

| Date | Rows | Finding |
|---|---:|---|
| 11 Jan 2027 | 4 | No 2027 period starts on it; Trimester 1 starts on 4 Jan. The rows are the Trimester 2, 2027 application opening |
| 17 May 2027 | 6 | Only ELB Block 2's census, last-enrolment and SSAF dates fall on it; Trimester 2 starts on 3 May. The rows are the Trimester 3, 2027 application opening |
| 10 May 2027 | 5 | This is Block Session 4's start, but the five courses offer no Block Session |

None of these is a collision.

**Final scope:** 485 rows, unchanged. **No revised manifest**, so no re-rehearsal is needed. The rehearsed paste, checksums, preconditions, negative tests and rollback all stand, and were re-verified live at 10:41.

### Decision

30 August 2027 is a genuine commencement for these three courses: Trimester 3, 2027, offered to international students on the Perth campus. The rows that hold it are still wrong. Their evidence is the Trimester 1, 2028 application-opening date; the label "30 Aug" names no teaching period; and no calendar proof stands behind them.

Following "do not retain incorrect evidence simply because a date happens to coincide", the three rows **stay in the withdrawal manifest**. The recovery scope remains **485 rows** (id md5 `455f064f2b0fb7ebe3815f9a9e083a0e`), so no separate 482-row manifest is needed. The rehearsed paste, its rollback, preconditions, checksums and negative tests stand unchanged. They were re-verified live at 10:41 AEDT: 485 rows, 485 receipts, 0 locks, Curtin paused, 0 Curtin writes since the pause.

After the recovery, these three courses hold **no 2027 intake** until the correct values are admitted. A gap is better than a wrong value.

### Correct replacement lineage (prepared; through the one admittance flow, not by hand)

The correct rows for each of the three courses are:

| Teaching period | Commencement |
|---|---|
| Trimester 1, 2027 | 4 Jan 2027 |
| Trimester 2, 2027 | 3 May 2027 |
| Trimester 3, 2027 | 30 Aug 2027 |

Each row carries the course page as offering evidence and the calendar as date evidence. Two configuration steps are missing before the engine can produce them:

1. **Calendar proof.** The approved academic-calendar proposal must also prove the 2027 trimester start dates. This is a re-read and re-qualification of the stored calendar evidence `cf76e279` through the calendar qualification route; no new capture is needed.
2. **Mapping.** Curtin's intake mapping holds no Trimester session pattern, in any version. Adding "Trimester 1, {year}", "Trimester 2, {year}" and "Trimester 3, {year}" as `session` patterns resolved from the calendar is a configuration change **beyond the narrow v32 correction**. It is staged with v32 and needs the Platform Admin's word.

Both stay staged while Curtin is paused and the max(version) defect is open. When Curtin resumes, the candidates are rebuilt from corrected evidence (part B), and these three courses are the mandatory regression cases (part F).

## 2. Reconciliation of 490 versus 485 (from Programme Control, confirmed live at 10:4x)

| Receipt | Write | Course | Row | Status | Why it is not in the manifest |
|---:|---|---|---|---|---|
| 204047 | insert | 120916B | "14 January", 2027-01-14 | inactive | A later D74 supersede replaced it |
| 204049 | insert | 095949E | "28 Jan", 2027-01-28 | inactive | A later D74 supersede replaced it |
| 204050 | supersede | 117077G | "1 Jul", 2027-07-01 | inactive | A later D74 supersede replaced it (the chain whose valid Semester 2 row is restored) |
| 206874 | supersede | 018007A | "1 Jul", 2027-07-01 | inactive | The same chain |
| 268997 | insert | 105742M | "Semester 2", 2027-07-19 | active | A valid row; it stays |

The manifest holds only rows that are active now; inactive wrong rows need no withdrawal.

## 3. Execution instructions (the Platform Admin's signed-in session only)

1. **Check:**
   - Curtin is still paused: `select paused from pipeline.engine_provider_controls where provider_id = '982fb12f-41ed-4358-9d1b-d7422b3089dd';` gives `true`.
   - No other change to Curtin intakes is running.
2. Sign in to the Supabase dashboard. Open project **`fxcwkweaxjtknorudmwp`** (never `coursefinder-demo`), then **SQL Editor › New query**.
3. Open `docs/paste/PASTE-CURTIN-P0-INTAKE-RECOVERY.sql` from `msinghbs-ai/coursefinder-admin` main and check its md5 is `3205ac6502e5f285a3df418fe156eb72`. Paste the **whole file** and select **Run**. It is one transaction and takes about 2 seconds on the rehearsal copy.
4. **Expected messages:**
   - `P0 preconditions passed: 485 rows, 379 insert, 106 supersede, 104 restores; Curtin active 2027 intakes before: 631`
   - `P0 recovery applied: 485 withdrawn (379 governed route, 106 supersede), 104 restored; Curtin active 2027 intakes 631 -> 250`
5. **Any message starting `P0_ABORT`, `P0_PARTIAL_STATE` or `P0_ALREADY_APPLIED` means nothing was changed.** Send the message text to S1-Build and do not run it again.
6. Tell S1-Build the time it finished. S1-Build then reads back:
   - canonical rows (250 active; 485 withdrawn);
   - 589 audit events;
   - signed Website v3 and Zoho v3 read-back for the affected courses, with revocation verified;
   - diagnostics.

   COORD-S1 then verifies independently (part H).
7. **Rollback**, only on the Platform Admin's decision: run `docs/paste/PASTE-CURTIN-P0-INTAKE-RECOVERY-ROLLBACK.sql` (md5 `cc033d96301eac6a31edd7d77f52b649`) the same way. It stops unless all 589 changes are still as the recovery left them.

Curtin stays paused after the paste.
