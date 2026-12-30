# v7.4.3 module map: modules, handovers, tools, database and containers

COORD-S1, 29 December 2026, 17:39 AEDT, updated 18:05; update cycle added 30 Dec 2026, 19:32 (release 522). Platform Admin, 17:31: "I need the timeline finishh all the 7.4.3.design modules, their handover,connectivity properly, between each other documented."

Read from the design files and the live system between 17:33 and 17:40; course counts are the 53 Australian universities at 16:56. The state of a module is what the live system shows, not what the design planned. This file is the record; the Platform Admin's page "v7.4.3 module map" shows the same content. COORD-S1 updates both together when a handover, a date or a sign-off test changes.

## 1. Handovers

| From | To | State | Why |
|---|---|---|---|
| UniScout | UniFinder | Partly | It drafts from an old gap list, and no draft has been used |
| UniFinder | UniRead | Holds | Switched-on rules reach the reader |
| UniRead | UniAdmit | Australia only | New Zealand and Canada stop here |
| UniAdmit | UniGovern | Holds | Allowed or refused, with a reason |
| UniGovern | UniWrite | Holds | One write, one receipt |
| UniWrite | UniValidate | Does not hold | 95% of recent receipts cannot be checked |
| UniValidate | UniPublish | Not joined | The site does not wait for the check |
| UniPublish | UniTrace | Does not hold | On-demand writes are missing from the trace |
| UniTrace | UniScout (looked at again) | **Missing until 30 December** | Nothing looked at a value again after its first write. Design: [`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md) |

## 2. Modules

Layer numbers are the older names, kept only so the two can be matched. Layer 1 (national registers: `layer1-register-etl`, `layer1-au-depth`, `layer1-au-cricos-facts`, `layer1-nz-live` and the Canadian loaders) comes before the modules and writes providers, courses, registrations and campuses.

### UniScout (Works in Australia)

- **Layer:** Layer 2, capture
- **Job:** Finds the university’s own page, takes a copy, and proves which course it belongs to.
- **Tools:** Firecrawl, and plain web reads at no cost
- **Receives:** Course code and title from Layer 1
- **Passes on:** Copy id, its fingerprint, the address and the proof of course, to UniFinder and UniRead
- **Runs in:** Edge function `ondemand-crawl`; database functions `uniscout_*` and `course_page_*`. No container.
- **Writes:** `pipeline.evidence_artifacts`, `coverage_course_pages`, `catalogue.course_links`
- **Last 7 days:** 3,073 copies stored
- **Missing:** 2,279 of 11,128 courses have no link at all
- **Owner:** COORD-S1, S1-UniAdmit

### UniFinder (Partly)

- **Layer:** Layer 3, AI
- **Job:** Reads sample pages and proposes the reading rules for that university and field. A person or a check approves them.
- **Tools:** OpenRouter, one pinned model, limit US$2 a day
- **Receives:** Stored copies from UniScout
- **Passes on:** A draft setup, then a checked and switched-on version, to UniRead
- **Runs in:** Reader container route `unifinder_v1` and the model gateway (Cloudflare)
- **Writes:** `pipeline.unifinder_runs`, `reader_rules` (477 rows), `uni_adapter_mapping_versions`
- **Last 7 days:** 15 runs, 6 drafts saved, under two US cents. Run again today at 17:59: three universities in under a minute.
- **Missing:** It chooses from a gap list last updated on 20 December, whose largest group is 37, so it cannot be aimed at the real gaps. None of its drafts has been checked or used.
- **Owner:** S3-FieldConfig (check the drafts), S1-Build (aim it)

### UniRead (Works)

- **Layer:** Layer 2, reading; Layer 3 for descriptions
- **Job:** Reads fees, dates, scores and text from the stored copy. It never fetches or writes to the catalogue.
- **Tools:** Cloudflare container, up to 16 slots, build `ab625ae58695`. AI for descriptions only.
- **Receives:** Stored copy and the switched-on rules
- **Passes on:** A signed result with the exact place on the page, through `ondemand-reader-callback`, to UniAdmit
- **Runs in:** Container `studysearch-reader-burst`; `studysearch-model-gateway` for AI
- **Writes:** `pipeline.reader_jobs`, `reader_job_results`
- **Last 7 days:** 40,606 field reads, 26,128 page texts, 5,981 descriptions, 96 entry tables, 46 PDFs
- **Missing:** The 11 new general reading operations are tested but none is used live yet. Step 1 switches on the first.
- **Owner:** S1-Build

### UniAdmit (Works in Australia only)

- **Layer:** Between reading and the catalogue
- **Job:** Checks course, year, audience, evidence and locks before a value may be written.
- **Tools:** Database checks. No AI.
- **Receives:** The signed result from UniRead
- **Passes on:** An allowed value, or a refusal with its reason, to UniGovern
- **Runs in:** Edge function `ondemand-run`; `admit_now_*` and `reader_job_admit_*_governed_v2`; job `admit-now` every minute
- **Writes:** `pipeline.admit_now_requests`, `admit_now_units`, `university_runs`
- **Last 7 days:** 176 requests; 181 university runs finished, 20 failed
- **Missing:** Assumes Australia when no country is given, so New Zealand writes nothing. Application deadlines wait for a new join.
- **Owner:** S1-Build

### UniGovern (Works)

- **Layer:** Layer 4
- **Job:** Holds doubtful values for a decision, respects manual locks, and takes wrong values down with a receipt.
- **Tools:** Database rules, Admin screens, delegated decisions
- **Receives:** Allowed, refused or doubtful values
- **Passes on:** Final permission to UniWrite
- **Runs in:** Database: `value_withdraw_v1`, `value_restore_v1`, Layer 4 decision functions
- **Writes:** `pipeline.layer4_review_items`, `manual_locks`, `course_field_absence`
- **Last 7 days:** 5,958 withdrawal receipts
- **Missing:** 2,163 items are waiting. Delegated decisions cover scholarships; the course link part is not built.
- **Owner:** COORD-S1, S1-Build

### UniWrite (Works)

- **Layer:** The catalogue
- **Job:** Writes the value in one transaction and leaves a receipt.
- **Tools:** One database writer per field
- **Receives:** Permission and the value
- **Passes on:** A receipt to UniValidate, and the changed course to UniPublish
- **Runs in:** Database only. No container.
- **Writes:** `catalogue.course_fees`, `course_intakes`, `course_english_requirements`, `course_entry_requirements`, `courses`, `scholarship.scholarships`; receipt in `pipeline.admin_control_events`
- **Missing:** On-demand receipts leave out the source and the copy’s fingerprint, which breaks the next handover.
- **Owner:** S1-Build

### UniValidate (Does not cover current writes)

- **Layer:** After the catalogue
- **Job:** Reads the value back and compares it with the receipt and the stored page.
- **Tools:** Database validator
- **Receives:** The write receipt
- **Passes on:** Proved or not proved. Nothing waits for this answer today.
- **Runs in:** Jobs `validator-batch` (hourly) and `validator-recheck` (daily)
- **Writes:** `pipeline.pilot_write_outcomes`
- **Last 3 days:** 1,632 receipts: 80 proved, 1,552 could not be checked. None was shown wrong.
- **Missing:** Validator-OnDemandReceipts: approved 07:56, not started at 15:51
- **Owner:** S1-Build

### UniPublish (Works)

- **Layer:** Website, Zoho, portals
- **Job:** Refreshes search and serves the value to the website and Zoho.
- **Tools:** Supabase APIs. The website and Zoho v2 services are frozen.
- **Receives:** Changed courses from UniWrite
- **Passes on:** Which version each site is showing, meant for UniTrace
- **Runs in:** Edge functions `website-api-v2`, `website-api-v3`, `zoho-api-v2`, `zoho-api-v3`; jobs `search-course-refresh`, `website-sync-check`, `zoho-sync-check`, every minute
- **Writes:** Search tables and sync records
- **Last 24 hours:** No failed run in any of the three jobs
- **Missing:** It does not wait for UniValidate, so an unproved value is shown straight away.
- **Owner:** S1-Build

### UniTrace (Does not show on-demand writes)

- **Layer:** Across all layers
- **Job:** For any course and field, shows every step, the first failure and what each site shows.
- **Tools:** Database trace, Admin record journey
- **Receives:** Receipts and versions from the other modules
- **Passes on:** The first failed step, back to whoever must fix it
- **Runs in:** `pim_record_trace_v1`, `admin_record_journey_v1`
- **Writes:** Reads mostly; `pipeline.admit_stage_trace`
- **Missing:** Trace-OnDemandWrites: approved 07:56, not started at 15:51. Failures go back to UniScout and UniFinder by mailbox, by hand.
- **Owner:** S1-Build

## 3. Fields

"Switched on" counts providers with an active version in `pipeline.mapping_module_state`, all countries.

| Field | Switched on | Read by | Stored in | Weak point |
|---|---|---|---|---|
| Start dates | 64 (62 Australia, 2 New Zealand) | `fields_v1`, `calendar_v1` | `course_intakes` | New Zealand blocked at UniAdmit |
| Tuition fees | 34, all Australia | `fields_v1`, `pdf_tables`, and `fee-schedule-etl` for lists | `course_fees` | Fee lists still use the old reader until each step |
| English scores | 1 | `fields_v1` | `course_english_requirements` | Most scores came through earlier routes |
| Scholarships | 1 | `page_text_v1` and the scholarship route | `scholarship.scholarships` | Decisions made by hand or delegated |
| Entry requirements | 0 | `entry_tables_v1`, `pdf_tables` | `course_entry_requirements`, `provider_entry_matrix` | Table reader drafted, waits for the reader build; matters most for India and Nepal |
| Application deadline | 0, draft | `fields_v1` | `course_intakes` | Needs the join to the proved start |
| Description | 0, draft | `description_v1` with AI | `catalogue.courses` | Written on demand, then not checked |
| Course link | 0, draft | `page_text_v1` | `courses`, `course_links` | 2,279 courses still without one |
| Duration, delivery | 0, draft | Register and `fields_v1` | `catalogue.courses` | No separate check |
| Rankings, campuses | Not a module | Register and ranking loaders | `provider_rankings`, `course_campuses` | None seen today |

## 4. Gaps and owners

| Gap | Detail | Owner and next step |
|---|---|---|
| UniValidate cannot check what we now write | 972 unchecked receipts this morning, 1,552 now. The fix was approved at 07:56 and sat behind other work. | S1-Build. Moved to first build work after step 1 (release 424). |
| Nothing waits for the check | A value is public before UniValidate answers. No approved fix covers this handover. | COORD-S1 to decide the rule once UniValidate works; S1-Build then sizes it. |
| UniFinder works, but its drafts go nowhere | COORD-S1 ran it at 17:59: three universities, two new drafts, half a US cent. It chooses from a gap list last updated on 20 December, and none of its 6 drafts has been checked or used. | S3-FieldConfig checks the drafts (18:05 lane line); S1-Build sizes aiming it at live gaps (release 426). |
| English, entry and scholarships are barely in the modules | English and scholarships are switched on at one provider each. Entry is switched on at none. | S3-FieldConfig-EN, S3-FieldConfig-AE, S1-Build. Needs the entry table reader first. |
| UniTrace misses on-demand writes | You cannot open a course and see how a value filled this week got there. | S1-Build, straight after UniValidate. |
| New Zealand stops at UniAdmit, and Canada has no setup at all | 2 New Zealand providers are switched on for start dates. Canada has none for any field. | Fixes #2649 (passed) and #2650 (on hold for wording). Canada follows; no date yet. |
| Application deadlines cannot be written | 6,011 of 6,354 courses at the 53 universities with a dated 2027 start show no deadline (18:02 count; 17:02 gave 5,940 of 6,277 on a different denominator). The missing comparison was run at 17:57: 23 jobs, no differences. The real block is that the reader wants the term printed again on each course page, although we already hold the course’s proved start. | S1-Build drafts a join to the proved start (release 426). It covers up to about 1,470 starts at six universities, before exceptions. |
| 29 approved engine fixes had not been started at 15:51 | Of 39 named fixes, 3 are live inside other changes. The entry table reader has been drafted since (#2651, 17:43). | S1-Build. A date for each is part of tonight’s list. |
| **No update cycle** | Nothing looks at a value again, a changed English score or entry wording is refused, next year's fee is shown as this year's, closed awards stay on (simulation of 30 December). | [`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md) section 5: five pieces with owners and hours |
| Two of the 34 design checks are not booked | MAINT-07 (two unattended cycles) and GATE-06 (an independent check on the live system) have no test file, because they must be run live. The other 32 are named in test files; I did not re-run them. | S1-Build defines the cycle; S1-Acceptance runs the live check (release 424). |
| A background job has collided six times since 17:10 | `mdg-evaluate` failed six times, at 17:10, 17:20, 17:30, 17:40, 17:50 and 18:00, with two runs locking each other, only at minutes when the ten-minute jobs also start (S1-Acceptance 18:14 §13). The runs at :x5 passed. | S1-Build to fix or explain (release 424). |

## 5. Timeline

**The current plan is [`coord-s1/V743-DELIVERY-DATES.md`](coord-s1/V743-DELIVERY-DATES.md), section "THE PLAN FROM HERE". The table below is the record of 29 December.**

From S1-Build's dated list of 19:45 on 29 December, with release 433.

| When | Kind of date | What |
|---|---|---|
| Tonight, 19:37 | Done | The country fix (#2649) is live. It is the first of two New Zealand needs. |
| Tonight, by 22:45 | Planned | The entry clause fix (#2645) and the course name fix (#2650), which opens New Zealand. The start wording fix (#2644) moves to after step 1. |
| Wednesday 30 Dec, 00:14 | Agreed; next run if it fails | Step 1: the first new reading operation goes live for two fee lists (ACU and NIDA). |
| Wednesday 30 Dec, overnight | Target | The one new reader build is deployed and tested, so your confirmation line is ready by 07:00. The two fee fixes go in beside it. |
| Wednesday 30 Dec | S1-Build estimate | Fees, English and the entry score ladder start switching, one family at a time. |
| Thursday 31 Dec | S1-Build estimate | Start dates and course links switch. UniValidate and UniTrace fixes live, and the blind test (COORD-S1 target). |
| Friday 1 January | Target | Every module working. S1-Build says two parts miss it: closing dates, and entry tables laid out in folding sections (1,290 rows to review). COORD-S1 is still working to bring closing dates in. |
| Mid to late January | Estimate | 14 days with nothing using the old parts, then you run one removal file, then S1-Acceptance signs. |

## 6. Sign-off (UNTETHER-01 section 8)

| Test | State now | Next |
|---|---|---|
| 1. Blind set-up by a non-developer | Not started | Needs a limited sign-in and the list of allowed controls |
| 2. All 34 design tests pass | 32 are named in test files, not re-run today. MAINT-07 and GATE-06 must be run live | S1-Build gives one line for each: where it is and its last result |
| 3. Two unattended cycles | Not started. Automatic admission is off, so only on-demand runs exist | The cycle is defined in [`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md); its section 7 is this test |
| 4. Nothing left outside the design | Not met. About 2,050 unplaced parts on 26 December | Falls as each step retires what it replaced |
| 5. Screens show only v7.4.3 wording | Wording change is live | S1-Acceptance checks and signs |

Not checked: the inside of each Canadian loader was not read.

Signed: COORD-S1
