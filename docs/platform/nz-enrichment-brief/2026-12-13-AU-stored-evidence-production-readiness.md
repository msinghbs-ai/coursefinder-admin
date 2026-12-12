Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Engine-StoredEvidenceProgress preparation and rehearsal for AU university enrichment  

# Stored university evidence and reliable progress

**13 December 2026 · Melbourne · RM0 · Preparation and rehearsal passed on the selected inputs. Production acceptance is open.**

The Platform Admin approved **Engine-StoredEvidenceProgress** in writing for S1-Build to prepare and rehearse fair selection, deduplication, stale-work recovery and progress tracking. The exact response was “Approve Engine-StoredEvidenceProgress for preparation and rehearsal”. This does not authorise release, a maintenance override, a spending change, extra paid work, another Pilot change, a catalogue write or a Layer 4 decision. No Pilot branch, production job, settings edit or publication was made in this review. S1-Build retains engineering integration. The test harness uses a local database solely to simulate faults.

**Start here** · [Copyable COORD-S1 assignment](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/COORD-S1.md) · [S1-Build integration and release checks](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/implementation.md) · [AU coverage by university](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/coverage.csv) · [AER priority by university](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/aer.csv) · [First 15 content checks](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/first-15.csv).

## Where progress is lost

- In 24 hours ending 01:15, the platform gap controller ran 140 times and reconsidered 149,835 course-field pairs. It skipped 93,977 unchanged inputs (62.7%). It reported 9,176 queue-read decisions and 5,023 items in submission summaries. The controller charges the allowance for each field before grouping pages. Some submissions may already exist or be refused. Neither number measures new coverage.
- A separate rolling 24-hour sample of the same controller's fields_v1 work found 239 completed jobs, 4,437 items, 369 reused, 4,068 successful result records and **zero extra successes with the same evidence ID, hash, build, reader version, settings hash and fee year**. This measure does not detect identical content under different IDs. Do not indiscriminately recrawl or rebuild the reader.
- Proof waiting measured by claimed_at was over an hour for **76 of 82** open claims at about 01:15. By seen_at it was zero. The proof worker refreshes seen_at on untouched work. Report time claimed, time actually attempted, last successful checkpoint and oldest due item separately. Age alone cannot establish a dead owner.
- At 01:21 the AER section sweep was enabled and 12 provider rules were active. Ten scheduler invocations reported success and 77 were deferred in six hours. The maintenance gate was active and returns before collection or dispatch. There were **zero sweep call records and zero section reads** at that check. It explains how this can occur. The scheduler history does not contain a return value proving the reason for every past invocation. The section proposal route is human-decided. It cannot admit a central table.
- [COORD-S1's independent follow-up](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/../scan-0047/COORD-S1-RESULT.md) reports 1,449 due in the 00:58 cycle and two new Sydney fee fields confirmed in the catalogue, Website and Zoho since midnight. That is separate from this test. Zero captures does not establish an empty queue. The 43 Melbourne overview failures are a page selection issue. Any change to the course cycle, the view resolver, #2165 or UNSW term logic stays separate.

## Coverage to reconcile

Active Australian universities and university colleges with at least one active course open to international students. The live reporting year was 2027. These are successive read-only snapshots across 53 providers and 12,065 courses. They are presence checks, not a single transactional snapshot or assurance of correctness.

| Missing check | Courses | Next evidence to use |
|---|---:|---|
| Official active course link | 2,971 | Stored crawl index, source URL and exact registration or unique course proof. Preserve variants and registration-specific links. |
| Academic entry requirements (AER) | 5,851 | First an applicable central entry table, then specific course rules and exceptions. Recheck scope for every course. |
| Current international tuition, 2027 | 5,947 | Verified fee list or the correct international fee page, with currency, basis, load and edition. Other fee types are outside this count. |
| Dated 2027 intake | 5,690 | Exact year and intake scope from the course, then approved calendar where permitted. |
| 2027 application deadline | 12,042 | Published deadline with its own intake and audience. Many may be inapplicable. Do not derive from a start or a different year. |
| Any active English requirement | 1,163 | Approved English policy and the applicable level, with exact course exceptions. Do not write rules into a mapping that the writer ignores. |
| Nonblank description | 5,782 | The programme's own substantive prose. Exclude menus, boilerplate and unrelated degrees. |
| Delivery mode / campus | 14 / 23 | Official offering scope. Duration, study level and field-of-study presence had zero gaps. |

There were 39,483 blank slots, including deadlines. A blank is not necessarily a fillable gap. Separately, **300 of 1,081 published active scholarships** at these providers have no mapped course. Use [award review evidence](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/../reader-qa/README.md) to check the exact award, edition, benefit, value basis, exclusions, applicant restrictions and dates. Publication and approved eligibility are distinct. Do not map every course by default.

## Academic entry

[AER by provider](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/aer.csv) uses security.aer_covered_courses_v1() for coverage. An applicable country, qualification, study level and programme still require validation. Of 5,851 uncovered courses, 3,512 had a bound stored page, 3,347 had non-empty prepared text with matching hash and no truncation flag, and 2,211 of those were bound by a code. Non-truncated text can still contain the wrong view or omit a tab.

Across the uncovered set, **4,214** had an admitted_provider outcome, **253** an admitted_course outcome and **1,514** had a closed gap action. The flags and actions overlap. A provider table can exist without covering a course. Closed can mean the page supplied no governed value. Do not count either as filled. UNSW alone had 338 uncovered courses despite 338 provider flags, 173 with prepared pages and 197 missing official links across its 667 international courses.

The following first checks are mutually exclusive. They account for all 5,851 gaps.

| First action | Courses |
|---|---:|
| Verify binding / verify identity | 1,887 / 1,170 |
| Qualify section rule or use central policy | 1,481 |
| Look for other stored evidence / check prepared text | 449 / 2 |
| Reconcile active entry / prior work | 233 / 7 |
| Existing pending human review | 149 |
| Check section input | 473 |

Of 473, 293 survived further same-page, prior-work and pause checks. Of the 293, 243 were identified as Firecrawl. The other 50 were excluded from this specific trial. No missing-field inference follows from exclusion.

### Central tables and stale jobs

1. [Seven first-run items](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/matrix-repair.csv) have five incomplete checks (Macquarie ×3, Canberra, Alphacrucis) and two missing run links (Adelaide, Charles Darwin). Recover the matching stored source, exact read, gate and lineage. Do not fabricate missing receipts. If the existing service cannot reconstruct them, record a blocked reason and continue. Read the table once per edition and source contract. Recheck each affected course, qualification, country and exception.
2. The existing machine checks returned **0 passes in 337 pending items**. Among 36 matrix items, 28 concern changes to an admitted table, seven are above and one failed official-host proof. Among 301 course items, 152 already had active rows, 127 had all rows held, 11 lacked identity, ten had incomplete gates and one had changed page. No mass approval or repeat proposal.
3. [43 old queue records](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/old-work.csv) across 14 providers can block Read now. Of 25 expired course leases, nine hashes changed and 16 agreed. Five queued course records need source verification. Thirteen queued tables matched their stored hashes. Reconcile each lease, output and owner before any action. UNSW work 498596 for 030479A is one same-hash expired example. The old AI path reported stale balance data and course entry was among disabled fields. Check for a current deterministic consumer first. Do not re-enable old schedules or waive maintenance.

## What the Firecrawl rehearsal proved

[Preflight](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/preflight.sql) matched the stored object reference and content hash to a successful page_text_v1 result with non-empty text and text_truncated=false. It applied the same capture_vet_v1 configuration lookup as the page cycle and rechecked the printed course identifier. The shared view check uses the fees mapping or defaults. It is an initial filter, not proof of every module's audience. The reader_build in the fixture describes text preparation. Requalify against the intended reader contract before dispatch.

| Check | Measured result |
|---|---|
| Input | 243 course-to-evidence links, 207 distinct stored evidence IDs |
| Page checks | 17 missing international marker, 3 course variant mismatches, 223 surviving links |
| [Read-only PostgreSQL batch rehearsal](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/selector.sql) | 193 distinct compatible source groups for 223 course targets. The first 15 groups reached 10 providers. With slots 2–15 acknowledged, the next batch was 1 and 16–29. |
| [Offline fault rehearsal](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/rehearse.py) | Two competing connections claimed disjoint batches. An injected interruption rolled back an incomplete receipt. The other 192 groups progressed before recovery. One reclaimed group, zero stale or duplicate completions accepted, 223 target references retained. |
| Repeat and failure cases | Zero new groups for unchanged successful input. One changed hash added one group. A separate drill parked one failed group after a bounded retry while 192 completed. No production reader invocation or catalogue admission is represented by these tests. |

Run `python rehearse.py` beside [firecrawl.csv](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/firecrawl.csv) with Python 3.11 or later. The test passed three consecutive runs. It uses temporary SQLite state, two threads and real evidence identifiers, with a simulated fixed reader contract. The selector is a diagnostic SELECT over a frozen snapshot. Its row numbers are not persistent keys. No new production queue is proposed. The 30 fewer candidate page operations are a theoretical reduction versus one per target, not measured credit savings. Never share course-specific interpretation.

### UNSW evidence check

The 62-page [UNSW diagnostic](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/unsw.sql) found the first entry-requirements mention near page configuration in 57 cases. The first literal section scan found one configured qualification phrase. Checking repeated standalone headings within mapped boundaries found six signals, including five additional courses. These are manual audit leads. This test does not emulate the entire reader. Do not equate the first result with a production defect or treat any signal as a verified admission.

| CRICOS | Check the whole rule before writing |
|---|---|
| 099986A | Recognised bachelor's degree and a UNSW-equivalent 65 WAM. Check the exact audience and edition. |
| 015849E | One entry pathway combines discipline, marks and experience. Retain the other categories. |
| 083233G | Academic threshold and bilingual proficiency are linked conditions. |
| 084282A | Degree length, discipline, country-specific threshold and specialisation exceptions matter. |
| 113779J | Standard and accelerated durations have different requirements. |
| 001058G | Negative control. The matched bachelor's clause discusses a research master's route and possible later upgrade. Do not label it direct PhD entry. |

The Economics 001920G text has 39,526 characters and nine mentions of entry requirements. Selection-rank text, menus and configuration coexist with the actual content. Keep 87 for Economics and 92 for Commerce indicative only. A maximum-score footnote cannot supply a minimum. Use the [15-item review shortlist](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/first-15.csv) for content QA independently of the selector's first 15 slots.

## How to measure completion

After authorised integration compare the same provider, course, field, year, audience and scope before and after. Count distinct newly filled blanks, corrections, unchanged, human decisions pending, valid absence, blocked, stale, technical failures and unresolved separately. Closing an attempt never closes an uncovered course. Read back a real admitted example through the canonical record and the contracted Website and Zoho surfaces. No new Firecrawl or AI calls were made by this review. The Drive coordination copy returned HTTP 400 FAILED_PRECONDITION. GitHub holds this record.

[Coverage SQL](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/coverage.sql) · [AER coverage SQL](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/aer-coverage.sql) · [First checks SQL](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/aer-actions.sql) · [Lease SQL](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/old-work.sql) · [Pending checks SQL](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/pending.sql) · [Run metrics SQL](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/production-readiness/measure.sql). Run individually for diagnosis, outside the scheduler. These full audits should not become recurring production scans.

Recorded under ENG-PC-20261213-AU-READINESS-0109-RM0. See [Admin working rules](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/CLAUDE.md), [operating model](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md) and [Master Plan §3b](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Coordinate S1-Build preparation and isolated engine rehearsal under Master Plan §3b. Keep deployment held.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 13 Dec 2026, 01:32 AEDT
