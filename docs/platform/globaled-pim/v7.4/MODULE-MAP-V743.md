# v7.4.3 module map: modules, handovers, tools, database and containers

First written by COORD-S1, 29 December 2026 (Platform Admin, 17:31: the design modules, "their handover, connectivity properly, between each other documented"). **Brought up to date by S2-Build-2 on 2 January 2027, 04:38 AEDT, order D1, from the live system: every figure was read between 04:36 and 05:00, read only.** What was planned but not seen live is not called working. The version of 29 December stands in the history of this file.

Live: database 22 GB, migration head 20261217231105, 23 scheduled jobs, 38 parts of the group runner, reader build `24c8a16be9c8` (confirmed 1 January 14:43).

## 1. Handovers

| From | To | 29 December | 2 January | Why |
|---|---|---|---|---|
| UniScout | UniFinder | Partly | **Partly** | The list it should work from is `ReaderGap-Queue` (#2788), live Saturday after 19:00. UniFinder is aimed at it on Sunday |
| UniFinder | UniRead | Holds | **Holds** | 649 reading rules are switched on, 477 stood in the table on 29 December |
| UniRead | UniAdmit | Australia only | **Every country, where a setting exists** | New Zealand writes. Canada has no setting yet |
| UniAdmit | UniGovern | Holds | **Holds** | Allowed or refused, with a reason |
| UniGovern | UniWrite | Holds | **Holds** | One write, one receipt |
| UniWrite | UniValidate | Did not hold | **Holds for most** | 72% of the receipts judged in the last three days are proved. See UniValidate |
| UniValidate | UniPublish | Not joined | **Not joined** | No feed asks for the answer of the check |
| UniPublish | UniTrace | Did not hold | **Does not hold** | The two trace functions themselves read no receipt of an on-demand write |
| UniTrace | UniScout (looked at again) | Missing | **Built, switched off** | Update cycle live since 1 January, off. First daily start: Federation, Saturday 18:00 |

## 2. Modules

Layer numbers are the older names. Layer 1, the national registers, comes before the modules and writes providers, courses, registrations and campuses. **No register has been read since 1 December (Australia, New Zealand) and 11 November (Canada).** Its separate loaders are to become one: `coord-s1/2027-01-02/DESIGN-ONE-REGISTER-LOADER.md`.

### UniScout (Works)
- **Layer 2, capture.** Finds the university's own page, takes a copy, proves which course it belongs to. Firecrawl and plain web reads.
- **Passes on:** copy id, fingerprint, address and proof of course, to UniFinder and UniRead
- **Runs in:** Edge function `ondemand-crawl`; database functions `uniscout_*`, `course_page_*`. No container
- **Writes:** `pipeline.evidence_artifacts`, `coverage_course_pages`, `catalogue.course_links`
- **Last 7 days:** 3,134 copies
- **Missing:** links at 2,363 of 11,127 Australian and 1,445 of 4,228 Canadian courses; New Zealand has all. 720 courses have a page and no link: `coord-s1/2027-01-02/COURSES-WITH-A-PAGE-AND-NO-LINK.csv`
- **Owner:** S2-UniAdmit

### UniFinder (Stands still)
- **Layer 3, AI.** Proposes reading rules from sample pages. OpenRouter, one pinned model, limit US$2 a day
- **Runs in:** reader container route `unifinder_v1` and the model gateway
- **Writes:** `pipeline.unifinder_runs`, `reader_rule_drafts`
- **Last run: 29 December.** 9 runs in 7 days. The settings of these days were drafted by the S2 and S3 chats: 247 drafts went live, 10 are passed and wait for the switch, 164 wait for a test
- **Owner:** S2-Build, `UniFinder-AimAtGapQueue`, Sunday 18:00

### UniRead (Works)
- **Layer 2, reading.** Reads from the stored copy. Never fetches, never writes to the catalogue. AI for descriptions only
- **Passes on:** a signed result with its place on the page, through `ondemand-reader-callback`, to UniAdmit
- **Runs in:** container `studysearch-reader-burst`; `studysearch-model-gateway` for AI; jobs `reader-dispatch`, `reader-silent-sweep`
- **Writes:** `pipeline.reader_jobs`, `reader_job_results`, `untether_op_answers`
- **Last 7 days:** 113,604 field reads, 44,197 page texts, 6,023 descriptions, 161 entry tables, 57 PDFs, 20 calendars; of the new reading operations 4,978 entry texts, 69 marks by country, 30 English policies
- **Missing:** the last check before saving still uses the old database proof (IR-036, B1)
- **Owner:** S2-Build

### UniAdmit (Works)
- Checks course, year, audience, evidence and locks before a value may be written. Database checks, no AI
- **Runs in:** Edge function `ondemand-run`; `admit_now_*`; group runner `admit-now`, every minute
- **Writes:** `pipeline.admit_now_requests`, `admit_now_units`, `admit_now_bundles`
- **Last 7 days:** 164 requests, all done
- **One call takes:** links, fees, starts, closing dates, entry marks for a whole university; English and description for named courses
- **Missing in the one call:** entry text, delivery, campus, awards. Design written (`FieldWaits-ForPass`), from Monday
- **Owner:** S2-Build

### UniGovern (Works)
- **Layer 4.** Holds doubtful values for a decision, respects manual locks, takes wrong values down with a receipt
- **Runs in:** `value_withdraw_v1`, `value_restore_v1`, Layer 4 decision functions
- **Writes:** `pipeline.layer4_review_items`, `manual_locks`, `course_field_absence`
- **Last 7 days:** 10,932 receipts of withdrawals
- **Missing:** 2,173 items wait for a person, 2,163 on 29 December
- **Owner:** S2-Acceptance, COORD-S1

### UniWrite (Works)
- Writes the value in one step and leaves a receipt. One database writer for each field. No container
- **Writes:** `catalogue.course_fees`, `course_intakes`, `course_english_requirements`, `course_entry_requirements`, `provider_entry_matrix`, `courses`, `course_links`, `course_campuses`, `scholarship.scholarships`; receipt in `pipeline.admin_control_events`
- **Receipts, last 7 days:** starts 2,712, English 1,824, entry texts 1,264, marks by country 1,248, course records and links 1,617, fees 288, campuses 151
- **Missing:** the fee list and two direct ways write without the standard receipt (B8): 100 fees in the last 24 hours
- **Owner:** S2-Build

### UniValidate (Works, with one false alarm)
- Reads the value back and compares it with the receipt and the stored page
- **Runs in:** `validator-batch` (hourly), `validator-recheck` (03:41)
- **Writes:** `pipeline.pilot_write_outcomes`
- **Last 3 days, newest answer for each of 8,812 receipts:** proved 6,347 · could not be checked 1,180 · "invalid" 1,282
- **The 1,282 "invalid" are not wrong values.** 1,248 are La Trobe's marks by country: the check looks for the row in the page's readable text, but the row comes from the data inside the page. All parts of all 1,248 rows stand in the signed reading of their own page. The other 34 were replaced by a later write
- **Missing:** `Validator-SignedTableRows`, name asked: the check takes the signed reading for rows that come from a table or from page data. 259 more could not be checked because the feed did not show the value
- **Owner:** S2-Build; the false alarm S2-Build-2, if named

### UniPublish (Works)
- Refreshes search and serves the value to the website and Zoho. The v2 services are frozen
- **Runs in:** `website-api-v2`, `website-api-v3`, `zoho-api-v2`, `zoho-api-v3`; jobs `search-course-refresh`, `website-sync-check`, `zoho-sync-check`, every minute
- **Missing:** it does not wait for UniValidate. Course search on API v3 takes 3.6 seconds on average (REQ-105)
- **Owner:** S2-Build

### UniTrace (Does not show on-demand writes)
- For any course and field: every step, the first failure, what each site shows
- **Runs in:** `pim_record_trace_v1`, `admin_record_journey_v1`; `pipeline.admit_stage_trace`
- **Missing:** the two functions read no receipt of an on-demand write. No name stands for it in `PENDING-V743.md`
- **Owner:** COORD-S1 to name

## 3. Fields

"Switched on" counts providers with an active version or rule, all countries. Filled: active courses not closed to international students, at 53 universities and university colleges in Australia, 28 public institutions in New Zealand, 55 in Canada. Fees and starts are for 2027.

| Field | Switched on | Australia, 11,127 | New Zealand, 4,667 | Canada, 4,228 | Weak point |
|---|---|---:|---:|---:|---|
| Course link | general reader | 8,764 | 4,667 | 2,783 | a page whose owner is not proved |
| Fee | 38 (37 Australia, 1 New Zealand), and fee lists | 6,574 | 689 | 58 | whole-course fees wait for `FeeRange-ByCurrency` |
| Start date | 66 (62, 4) | 6,585 | 435 | 5 | Canada has no setting |
| English | 23 (22, 1) | 9,790 | 2,111 | 2,085 | most scores came by earlier ways |
| Entry text | rules, by course | 6,158 | 384 | 192 | second conditions on the page |
| Description | general reader, AI | 6,950 | 1,724 | 1,767 | named courses only |
| Delivery mode | rules | 8,331 | 2,245 | 2,412 | not in the one call |
| Campus | rules | 11,111 | 2,052 | 2,461 | no proof of a reading is kept |
| Awards | 1 | by award, not by course | | | decided by hand |

Which university lacks which reader, with cause and next step: `ReaderGap-Queue` (#2788), and its screen (#2791).

## 4. Gaps and owners

| Gap of 29 December | State now |
|---|---|
| UniValidate cannot check what we write | **Closed** 30 December (`Validator-OnDemandReceipts`). Left: the false alarm above |
| Nothing waits for the check | **Open.** No rule decided |
| UniFinder's drafts go nowhere | **Open,** Sunday 18:00 |
| English, entry and awards barely in the modules | **English and entry closed in Australia,** awards open |
| UniTrace misses on-demand writes | **Open,** no name |
| New Zealand stops at UniAdmit, Canada has no setup | **New Zealand open for writing,** first university switched on 1 January. **Canada has none** |
| Closing dates cannot be written | **Closed** 31 December: they come back with the normal reading |
| No update cycle | **Built, off.** First start Saturday 18:00 |
| `mdg-evaluate` collided with itself | No failed run of any job in the last hour; not followed further back |
| **New:** no national register read for a month | COORD-S1 decides whether it stays so |

## 5. Timeline

The plan is [`coord-s1/PENDING-V743.md`](coord-s1/PENDING-V743.md) and [`coord-s1/V743-DELIVERY-DATES.md`](coord-s1/V743-DELIVERY-DATES.md). Next: Saturday 2 January 15:00 go or no go, 18:00 first daily start at Federation, after 19:00 #2785, #2788, #2789; Sunday restore test; Monday 4 January sign-off.

## 6. Sign-off (UNTETHER-01 section 8)

Not read again on 2 January; the states below are those of 29 December.

| Test | State on 29 December | Next |
|---|---|---|
| 1. Blind set-up by a non-developer | Not started | Needs a limited sign-in and the list of allowed controls |
| 2. All 34 design tests pass | 32 are named in test files, not re-run today. MAINT-07 and GATE-06 must be run live | S1-Build gives one line for each: where it is and its last result |
| 3. Two unattended cycles | Not started. Automatic admission is off, so only on-demand runs exist | The cycle is defined in [`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md); its section 7 is this test |
| 4. Nothing left outside the design | Not met. About 2,050 unplaced parts on 26 December | Falls as each step retires what it replaced |
| 5. Screens show only v7.4.3 wording | Wording change is live | S1-Acceptance checks and signs |

Not checked: the inside of each Canadian loader was not read.

Signed: COORD-S1
Sections 1 to 5 brought up to date: S2-Build-2, 2 January 2027
