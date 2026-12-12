Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Find recoverable AU fields, account for Firecrawl input and output, and remove repeated work between readers and admission.

# AU reader qualification and bulk admission · 12 December 2026

**[UNSW correction and review for Claude](UNSW-review.md)** · The previous English patch is withdrawn. Use this handover for UNSW. It covers 667 courses, six held English observations and 42 awards.

**[UNSW Bachelor of Arts · request, saved HTML and reader trace](UNSW-001916C.md)** — four historical scrapes, the 25-second comparison and the missing 2027 fee evidence.

## Do the saved pages contain the missing values?

**No.** At 17:41 AEDT on 12 December, 7,443 of 12,065 courses had at least one gap across the three measures below. Of those, 4,790 had a bound storage pointer and hash, 4,521 had full prepared text and 4,505 also had a successful field read on the same evidence and hash. The earlier 4,507 was a point-in-time count of inputs.

| Missing field | Courses with gap | Full text | Quoted result across saved reader versions | Quote found in full text |
|---|---:|---:|---:|---:|
| 2027 international provider tuition | 5,951 | 3,224 | 195 | 186 |
| Dated 2027 intake | 5,813 | 2,986 | 398 | 385 |
| Any active English requirement missing, IELTS overall checked | 1,163 | 462 | 16 | 15 |

**Of those 4,505 courses, 334 had a matching quote for every tested gap, 158 for some gaps and 4,013 for none.** No publication count is implied. A match means the saved reader returned a value with a quote that occurs in the full text, allowing for whitespace, commas and case. The quote may support a semester without specifying the day, or an amount without specifying the year, charging basis or international audience. Different reader versions may disagree. A course missing only fees can count in the 334 with one matching fee quote. Other tests, deadlines, academic entry, descriptions and awards are outside that number.

As a separate check, only 48 intake gaps had a saved 2027 proof row with the reader's positive checks for date read, target year, date in the quote and quote on the page. Other dates can require a separately authorised course-to-calendar link. A missing match can also reflect a different page, unprocessed table, source format, reader coverage or rule version. **Do not turn the unmatched set into a capture queue.**

### Where the evidence changes the next action

- **Melbourne.** The stored standard reader results produced zero qualifying quoted dates in the intake gaps. The separate replay still has 25 candidates on 19 courses after a live recheck. One direct start and 24 month/year cases need different proofs. This is a demonstrated reader miss.
- **UNSW.** None of the 455 fee gaps with full course text had a quoted 2027 fee result. The [saved 2026 handbook page for 000964C](https://www.handbook.unsw.edu.au/research/programs/2026/2885) contains the code but no 2027 marker. The [international fee schedule](https://www.unsw.edu.au/student/managing-your-studies/fees/international) saved on 7 December does include a 2027 table. It lists AUD per unit of credit and a standard annual load of 48 units. Zero of 667 course codes appeared literally in that section. Verify the taught subjects, level, applicable rates, load and exceptions before calculating a course fee. No blanket multiplication or repeat purchase.
- **Flinders.** Of 278 missing starts with full text, 53 had matched intake quotes. None of those 53 had the complete direct-date flags described above. Confirm course-specific period and year separately from the calendar.
- **Other fields, checked separately around 17:36.** Of 5,851 academic-entry gaps, 3,512 had bound evidence and 70 had a stated-minimum quote matched literally to the latest full text. This stricter comparison may miss formatting differences. Of 5,782 description gaps, 3,097 had bound evidence and 147 had a nonblank proposal on the latest item for that evidence. All 1,923 active scholarships had detail evidence, yet 184 lacked a numeric amount or percentage. Of 891 without a closing date, 267 were marked automatic. Check applicability before labelling a blank an error.

<details>
<summary>All 53 providers by matching course quotes</summary>

The three field columns overlap. “All” means all missing fields from the three tested here. [Reader checks](reader-checks.sql) 12 and 13 reproduce the main counts and UNSW schedule check. Restrict the diagnostic to the relevant provider for follow-up. Use the current rules and retained bytes for qualification.

| Provider | Text + result | Fee | Intake | IELTS | At least one | All |
|---|---:|---:|---:|---:|---:|---:|
| Flinders University | 289 | 0 | 53 | 2 | 53 | 36 |
| University of Wollongong | 64 | 0 | 46 | 0 | 46 | 16 |
| James Cook University | 125 | 4 | 41 | 0 | 41 | 36 |
| RMIT University (RMIT) | 140 | 7 | 35 | 0 | 38 | 38 |
| Swinburne University of Technology | 86 | 36 | 6 | 0 | 36 | 30 |
| La Trobe University | 138 | 0 | 32 | 0 | 32 | 25 |
| Monash University | 189 | 26 | 30 | 0 | 31 | 30 |
| Charles Darwin University | 45 | 2 | 21 | 2 | 21 | 21 |
| Curtin University | 178 | 9 | 14 | 0 | 20 | 10 |
| Australian National University | 95 | 18 | 0 | 0 | 18 | 0 |
| Victoria University | 81 | 8 | 13 | 1 | 14 | 8 |
| Deakin University (Deakin) | 46 | 11 | 3 | 2 | 14 | 6 |
| Murdoch University | 88 | 11 | 11 | 0 | 13 | 13 |
| SAE University College | 17 | 12 | 12 | 0 | 12 | 12 |
| The University of Queensland | 58 | 9 | 4 | 0 | 11 | 11 |
| Southern Cross University | 54 | 10 | 7 | 1 | 11 | 9 |
| Bond University Limited | 166 | 0 | 11 | 0 | 11 | 0 |
| The University of Sydney | 113 | 10 | 0 | 0 | 10 | 9 |
| Western Sydney University | 61 | 0 | 7 | 0 | 7 | 6 |
| Torrens University Australia | 131 | 0 | 4 | 3 | 7 | 0 |
| USQ - Sydney Education Centre | 6 | 0 | 6 | 0 | 6 | 0 |
| Federation University Australia | 90 | 3 | 4 | 0 | 5 | 3 |
| University of Canberra | 140 | 1 | 4 | 0 | 5 | 0 |
| The University of Newcastle | 52 | 2 | 2 | 0 | 4 | 4 |
| UNSW Sydney | 455 | 0 | 4 | 0 | 4 | 0 |
| University of Tasmania (UTas) | 35 | 3 | 0 | 0 | 3 | 2 |
| Macquarie University | 136 | 0 | 3 | 3 | 3 | 0 |
| Charles Sturt University | 22 | 0 | 2 | 0 | 2 | 2 |
| University of Technology Sydney (UTS) | 16 | 0 | 2 | 0 | 2 | 2 |
| University of the Sunshine Coast | 12 | 2 | 0 | 0 | 2 | 2 |
| Central Queensland University | 89 | 0 | 2 | 0 | 2 | 0 |
| Moore College | 7 | 0 | 2 | 0 | 2 | 0 |
| University of New England | 25 | 0 | 2 | 0 | 2 | 0 |
| Queensland University of Technology | 38 | 1 | 0 | 0 | 1 | 1 |
| The University of Western Australia | 196 | 0 | 1 | 0 | 1 | 1 |
| University of Southern Queensland | 4 | 1 | 0 | 0 | 1 | 1 |
| Victoria University (Sydney and Brisbane) | 22 | 0 | 1 | 1 | 1 | 0 |
| Adelaide University | 50 | 0 | 0 | 0 | 0 | 0 |
| Alphacrucis College | 71 | 0 | 0 | 0 | 0 | 0 |
| Australian Catholic University | 63 | 0 | 0 | 0 | 0 | 0 |
| Australian College of Applied Professions, ACAP University College | 21 | 0 | 0 | 0 | 0 | 0 |
| Australian Film Television and Radio School | 0 | 0 | 0 | 0 | 0 | 0 |
| Australian University College of Divinity | 33 | 0 | 0 | 0 | 0 | 0 |
| Australian University of Theology Limited | 12 | 0 | 0 | 0 | 0 | 0 |
| Avondale University | 20 | 0 | 0 | 0 | 0 | 0 |
| Edith Cowan University | 153 | 0 | 0 | 0 | 0 | 0 |
| Excelsia University College | 41 | 0 | 0 | 0 | 0 | 0 |
| Griffith University | 59 | 0 | 0 | 0 | 0 | 0 |
| National Institute of Dramatic Art | 10 | 0 | 0 | 0 | 0 | 0 |
| The University of Melbourne (UniMelb) | 332 | 0 | 0 | 0 | 0 | 0 |
| The University of Notre Dame Australia | 113 | 0 | 0 | 0 | 0 | 0 |
| University of Divinity | 16 | 0 | 0 | 0 | 0 | 0 |
| UQ College Limited | 2 | 0 | 0 | 0 | 0 | 0 |
| **Total** | 4505 | 186 | 385 | 15 | 492 | 334 |

</details>

## Decision for Platform Admin · 16:54 AEDT

**Hold the seven-PR approval. Start with the 19 Melbourne courses.** The [build plan](../BUILD-PLAN.md), [consolidated proposal](../ENGINE-DECISION-CONSOLIDATED-2026-12-12.md) and [COORD-S1 concurrence](../COORD-S1-CONCURRENCE-2026-12-12.md) describe useful fixes. The [16:04 reconciliation](AU-READER-COVERAGE-2026-12-12.md) found only two new admissions in 156 bulk fee receipts. Three were held and 151 were unchanged. Get one real result through to the consumer, or isolate its first failure, before authorising more development. This review supersedes my 13:14 scope recommendation. The hold remains in force.

**Pause only the Claude hourly AUTO-WAVE task.** Platform Admin controls that task. At 16:54 AEDT the page ledger showed 3,396 of 4,091 AUTO-WAVE credits outside the 53 AU providers. These were outside this delivery scope. Some may serve other objectives. The daily page total was 12,857 including other work. There were no new AUTO-WAVE page receipts since 16:37. The schedule state is unverified.

### Copy to Claude

[COORD-S1 recorded its result](COORD-S1-STORED-EVIDENCE-RESULT-2026-12-12.md). The Melbourne dates below have already been admitted. Do not repeat that write.

```text
CALLING CHAT: Platform Admin
CALLING AGENT / MODEL / EFFORT: Platform Admin / Not exposed / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Prove AU results from stored evidence with zero additional Firecrawl credits.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control in the existing RM0 record

Use msinghbs-ai/coursefinder-admin on pc-aer-scholarship-pilot-review-20261203.
Open docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/README.md
Keep the Engine hold. No new PRs, deployments, promotions, budget changes or discretionary paid calls.
Check whether my Claude AUTO-WAVE task is paused. If you cannot verify it, say so. Do not replace it with another job or disable the course-page cycle.
Use Master Plan §3b, existing owners and current authority only. Do not double-count the RM0 engagement.

1. Melbourne 25 dates on 19 courses already admitted per COORD-S1. Do not resubmit. Track the outstanding validator read-back on the same batch.
2. Use only the existing authorised route. This instruction grants no new write permission. Report the before and after counts for courses and dates separately, holds by reason, and actual Website and Zoho matches. Identify database-only checks. If blocked, show one exact course, failing stage, evidence and smallest fix. Do not recrawl to repair a parser, proof, write or validation problem.
3. Use the evidence review at the top of this file. Check the 492 courses with at least one matching quote in small provider groups. Preserve source, year, audience, basis, locks and proof. Check the Flinders period against the authorised calendar. For UNSW read UNSW-001916C.md first. Reconcile the already completed field read and check the international probe from saved bytes only. For the separate 2027 schedule use the stored copy and first establish the subject and study load mapping. No bulk admission from quote counts. Check other stored official sources before requesting a costed exception for missing, unusable or changed evidence.
4. S1-Build should check existing Pilot #2165 against the live validator errors, migration order and hold without merging. Do not start a duplicate fix. Propose only the smallest named change demonstrated by the first failed case.
```

### What would justify a build

At 16:54, 42 proofs were waiting and 30 were over 24 hours old. All 12 scheduled validator runs since 14:00 timed out. The existing [Pilot #2165](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2165) touches one repeated lookup. Confirm the actual failing path and consumer parity before relying on it.

If controls still fail, the first engineering scope I would consider is `Engine-WP1A-CycleHealth` followed by `Engine-WP1B-CohortAndMeasures`. Rehearse these on stored inputs. Require a visible failure and zero out-of-cohort dispatches. If the Melbourne case stops at proof, isolate the relevant [WP4 fault](WP4-IMPLEMENTATION.md) and dependencies for a separate named decision. Keep WP2–WP6 unapproved. Only Platform Admin can change the order or lift the stop in the S1-Build Engine lane. Require repeat input to produce zero duplicate writes and zero paid re-fetches. Check two genuinely due unattended cycles before expanding.

### Stored evidence by university

At 16:51 AEDT, 7,444 of 12,065 active international courses lacked at least one of a 2027 international provider fee, a dated 2027 start or an active English requirement. Of these, 4,791 had a bound storage pointer and hash. **4,507 had both full prepared text and a previous successful field job on the same evidence and hash.** These are review leads. A field job may have found no applicable value or used an older rule. Confirm the source and current proof before reuse. The other 2,653 courses without a matching pointer may still have other official evidence.

<details>
<summary>All 53 providers ranked by courses with both text and a previous result</summary>

Each row counts unique courses. The last three columns count missing fields with full prepared text, with or without a previous field result. They overlap. The [read-only check](reader-checks.sql) is statement 11. The [Excel snapshot](AU-Overview.xlsx) is the earlier 16:05 baseline.

| Provider | Any gap | Text and result | Fee gap with text | Intake gap with text | English gap with text |
|---|---:|---:|---:|---:|---:|
| UNSW Sydney | 667 | 455 | 455 | 56 | 74 |
| The University of Melbourne (UniMelb) | 404 | 332 | 72 | 334 | 60 |
| Flinders University | 342 | 290 | 134 | 279 | 20 |
| The University of Western Australia | 212 | 196 | 66 | 196 | 59 |
| Monash University | 286 | 189 | 158 | 184 | 13 |
| Curtin University | 237 | 178 | 65 | 166 | 2 |
| Bond University Limited | 184 | 166 | 166 | 35 | 10 |
| Edith Cowan University | 172 | 153 | 153 | 4 | 2 |
| RMIT University (RMIT) | 248 | 140 | 27 | 134 | 3 |
| University of Canberra | 182 | 140 | 140 | 40 | 1 |
| La Trobe University | 145 | 138 | 84 | 132 | 10 |
| Macquarie University | 264 | 136 | 136 | 127 | 22 |
| Torrens University Australia | 191 | 131 | 131 | 21 | 14 |
| James Cook University | 128 | 125 | 60 | 125 | 10 |
| The University of Notre Dame Australia | 131 | 113 | 93 | 113 | 11 |
| The University of Sydney | 367 | 113 | 80 | 54 | 6 |
| Australian National University | 104 | 95 | 91 | 46 | 17 |
| Federation University Australia | 141 | 90 | 51 | 73 | 11 |
| Central Queensland University | 106 | 89 | 89 | 18 | 11 |
| Murdoch University | 139 | 88 | 84 | 62 | 3 |
| Swinburne University of Technology | 260 | 86 | 62 | 53 | 0 |
| Victoria University | 196 | 81 | 81 | 60 | 11 |
| Alphacrucis College | 87 | 71 | 71 | 7 | 8 |
| University of Wollongong | 65 | 64 | 44 | 56 | 1 |
| Australian Catholic University | 72 | 63 | 33 | 58 | 2 |
| Western Sydney University | 145 | 62 | 46 | 46 | 6 |
| Griffith University | 92 | 59 | 8 | 55 | 0 |
| The University of Queensland | 80 | 58 | 56 | 38 | 4 |
| Southern Cross University | 98 | 54 | 55 | 41 | 6 |
| The University of Newcastle | 303 | 52 | 39 | 32 | 17 |
| Adelaide University | 303 | 50 | 44 | 28 | 2 |
| Deakin University (Deakin) | 75 | 46 | 23 | 40 | 4 |
| Charles Darwin University | 67 | 45 | 19 | 39 | 7 |
| Excelsia University College | 49 | 41 | 42 | 5 | 2 |
| Queensland University of Technology | 113 | 38 | 28 | 30 | 9 |
| University of Tasmania (UTas) | 123 | 35 | 33 | 28 | 2 |
| Australian University College of Divinity | 41 | 33 | 41 | 41 | 0 |
| University of New England | 49 | 25 | 20 | 17 | 5 |
| Charles Sturt University | 44 | 22 | 12 | 17 | 2 |
| Victoria University (Sydney and Brisbane) | 31 | 22 | 13 | 22 | 1 |
| Australian College of Applied Professions, ACAP University College | 27 | 21 | 21 | 1 | 1 |
| Avondale University | 21 | 20 | 20 | 0 | 1 |
| SAE University College | 28 | 17 | 17 | 16 | 4 |
| University of Divinity | 17 | 16 | 0 | 16 | 2 |
| University of Technology Sydney (UTS) | 282 | 16 | 10 | 11 | 0 |
| Australian University of Theology Limited | 29 | 12 | 12 | 12 | 1 |
| University of the Sunshine Coast | 57 | 12 | 9 | 7 | 1 |
| National Institute of Dramatic Art | 10 | 10 | 10 | 1 | 1 |
| Moore College | 7 | 7 | 7 | 2 | 0 |
| USQ - Sydney Education Centre | 9 | 6 | 6 | 6 | 0 |
| University of Southern Queensland | 10 | 4 | 3 | 0 | 1 |
| UQ College Limited | 2 | 2 | 2 | 1 | 0 |
| Australian Film Television and Radio School | 2 | 0 | 2 | 2 | 2 |
| **Total** | 7444 | 4507 | 3224 | 2987 | 462 |

</details>

## Earlier qualification results · 13:14 AEDT

**Use the stored evidence first. Fix provider isolation in WP4 before increasing parallel work.** I found a cross-provider cancellation defect, a separate scheduling defect and three long-held container slots. I also produced two reader configuration trials and a five-award regression check. These are independent QA results. No production data, settings, schedules, running jobs, container images or approvals changed. No paid requests or external messages were sent.

I found no basis for assigning a motive to the Platform Admin. The platform already supports multi-slot jobs, scoped settings, prepared results and a bulk path. The implementation lets unrelated work invalidate claims, repeatedly checks blocked rows and currently separates deployment from confirmation. A completed job does not demonstrate that a course or award became more accurate for a student.

**13:14 recommendation, superseded by the review above.** Keep the [seven named PR scopes in the consolidated draft](../ENGINE-DECISION-CONSOLIDATED-2026-12-12.md) and the existing release order. Attach these checks to WP1B, WP2, WP3, WP4, WP5 and WP6 where relevant. Include provider isolation and durable handoff explicitly in WP4 acceptance before any increased fan-out. This report does not lift the hold. If physical reconciliation needs generic functionality outside those scopes, return that specific gap for named authority. No additional provider-specific engineering branch.

| Work that can proceed under the applicable existing authority | Evidence and test |
|---|---|
| COORD-S1 and the AU intake owner can qualify the frozen Melbourne cases through the existing service | [25 proposed dates](melbourne-candidates.csv) · [configuration deltas](reader-deltas.json) · [identity](course-identity.sql) |
| The AU entry owner can test Sydney on a larger positive and negative set | [replay](field-rehearsal.mjs) · [prechecks](reader-checks.sql) |
| The scholarship owner should prioritise the Dixson discrepancy and assess four controls | [five reproducible Website v3 comparisons](award-checks.sql) |
| S1-Build can reproduce the proof and scheduling failures before changing anything | [SQL and implementation directions](WP4-IMPLEMENTATION.md) · [read-only proof diagnostics](proof-stall.sql) |
| The authorised runtime owner can reconcile terminal workers against Cloudflare | [slot and time-window queries](container-checks.sql) |
| The capture owner can test one acquisition for compatible field requests | [offline request contract](capture-contract.mjs) |

## 1. What can be recovered from pages we already own

### University of Melbourne, 2027 intakes

Version 52 is the provider mapping revision. The confirmed executable examined was `8932310b5ecc`. Those identifiers govern different things. I replayed the intake function against all 144 full, untruncated prepared texts matching the evidence hashes from job `0cb3fd80-fe73-43aa-ac73-64ddc157c75b`. The baseline reproduced the recorded statuses and normalised intake rows on all 144. No new capture was needed.

| Frozen page outcome | Pages | Action |
|---|---:|---|
| Already positive | 39 | All original intake rows retained in the trial. Preserve the 49 previously admitted dates on 38 courses. |
| Wrong audience or view | 30 | Remain rejected. Examine view selection before considering an authorised new capture. |
| New candidates | 19 | 25 dates pass the read-only checks below. Requalify using the real container preparation path. |
| Deadline or no independently applicable year and period | 38 | Follow the configured course, application or handbook source. A deadline does not establish a start. |
| Other edition | 6 | Keep separate. Do not substitute 2028 for 2027. |
| No scheduled start shown now | 9 | Record the scoped finding and the next evidence or edition trigger. No permanent institution-wide absence. |
| Online or identity exception | 2 | Eight possible term starts were excluded. The required course identity was missing on these pages. |
| Specialisation exclusions | 1 | Graduate Diploma in Arts (Advanced) remains held. A July label cannot apply to every specialisation. |
| **Total** | **144** | **No writes, no page purchases, no mapping version created.** |

An initial broader match produced 36 additional labels. I narrowed it to explicit start wording or an applicable month and year, rejected unsupported scope, and preserved existing results. The final candidates are **six 1 March, eighteen 26 July and one 22 February 2027**. The last is an explicit study-period start on Graduate Diploma in Clinical Research, CRICOS 055856G. It is no authority to infer other February dates. The 24 month cases use the existing calendar only for an exact date after the course supplies its own month and year.

All 19 course codes matched the saved text and catalogue. All 25 passed checks for binding, retained hash, audience, printed quote, calendar Rule B or direct date, eligibility, filled-state policy, holds and manual locks. None had an active dated 2027 intake at the check. The Master of Biosecurity accounts for **two** candidates on **one** course in the fee-list closure group. These 19 cannot be subtracted wholesale from the 117 Melbourne cases or 815 AU cases.

**Qualification boundary.** The baseline and proposed mapping passed `security.uni_adapter_mapping_check_v1`. The test harness also enforces section, URL, CRICOS and exclusion checks outside the mapping. The regex alone cannot enforce all those conditions. The private replay used stored `page_text_v1` text and the intake logic from the pinned reader. I did not deploy an image to process the original bytes. The current [container](https://github.com/msinghbs-ai/coursefinder-pilot/blob/main/cloudflare/reader-burst/container/server.ts) can prepare `plainText` and `readPageText` separately. Confirm against the original stored bytes on the real route. Diff every dependent field because `year_context` is shared. Require unchanged positives and negatives, including the flagged specialisation and no-date cases. Reject unsupported deployment scope.

The owner should compare the live mapping with the exact version and SHA in [the trial](reader-deltas.json), rebase on drift and preserve unrelated settings. Only an authorised owner can save the combined mapping through the existing governed service after qualification. Do not load the wrapper or the diagnostic term patterns into production. Do not create v53 solely for another experiment.

### Sydney academic entry

The checked Sydney `aer.heading_sections` setting was empty. The existing section sweep has no configured rule to run for this case. I tested the current [heading reader](https://github.com/msinghbs-ai/coursefinder-pilot/blob/main/supabase/functions/coverage-sweep/aer-table-map.ts) with the proposed settings. The SQL mapping parser accepted them. The stored Master of Sustainability page, CRICOS 121051E, yielded a single prior-qualification clause. Preserve the university's advisory wording. Do not turn “should” into a mandatory threshold.

The negative sample was a separate saved Master of Public Policy artefact with 082909J against the expected 016228D. The trial held it before applying the rule. The selected binding has a different evidence ID. No claim is made that its current binding is wrong. Both courses lacked active entry rows at the precheck. Two examples are insufficient for university-wide activation. Add a negative with an identical heading but an alternative pathway, a mixed domestic/international view, multiple qualification routes, a partial table and a linked country matrix. Where the matrix is needed, reuse it by provider and edition rather than purchasing it per course.

### Scholarships need an accuracy check as well as a blank-field check

I tested five deliberately selected published awards with blank value text and populated numerical values. [The SQL](award-checks.sql) matched all five expected stored evidence patterns and queried the live Website v3 database function with a one-course page. This checks the returned data contract. The rendered website and Zoho were not tested. The saved pages were read in November, so the checks establish stored inconsistencies and review leads, not current award entitlement.

| Award | Stored evidence and Website v3 result | Required handling |
|---|---|---|
| [Dixson](https://scholarships.unimelb.edu.au/awards/dixson-scholarship) | The canonical and page evidence IDs match. The source gives $500–$2,200, with an upper limit of $2,200. The v3 description mentions $2,200. Its structured headline is $500, maximum false, while its benefit marks $500 as maximum. No tiers. | **Priority accuracy issue.** Reconcile the range, benefit, headline and any calculated saving on the same evidence. Verify the exact consumer result. Do not replace every value with the maximum. |
| Ann and Peter Law Scholarship for Cello | Headline starts at $2,000 but the narrative starts at $2,500. Both end at $7,600. | Hold conflicting floor and retain supporting text. |
| Elizabeth Burgoyne Hudson Postgraduate Research Scholarship | Primary stipend follows the RTP rate. The $10,000 annual amount is supplementary under conditions. | Separate eligibility and benefit types. A single universal amount overstates applicability. |
| John and Eric Smyth Travelling Scholarship (Alumni) | The short and longer study periods have different ceilings. The stored round is closed. | Keep duration-specific benefits and round state. Do not infer an open round. |
| Barker Scholarship No. I for Intermediate Mathematics | The named award describes $750 and automatic consideration. | Keep as a positive control. A date on the shared listing alone is insufficient to create an application requirement. |

The Cello, Hudson and Smyth cases have different canonical and detail evidence IDs. Reconcile their lineage first. A missing `award_value_text` alone does not justify a fetch. The QA patterns are frozen examples, never catalogue vocabulary for a migration. This is a diagnostic for the existing award route, not a new production award reader.

## 2. What to send to Firecrawl and how to finish a field

The 144 Melbourne artefacts matched 144 original scrape receipts, actions on all 144, `rawHtml` plus `markdown` on all 144, zero explicit `maxAge` and 144 credits in those historic records. All 144 lack a recorded cache result. **No cache hit rate can be inferred.** Identical content hashes also occur on fresh, unchanged pages.

The [Pilot wrapper](https://github.com/msinghbs-ai/coursefinder-pilot/blob/main/supabase/functions/coverage-sweep/firecrawl.ts) sets `maxAge = 0` on `fresh && prof`. A lane-owned request without a profile can miss that override. Its current format filter does not pass arbitrary structured JSON extraction requests. WP2 must verify the final serialised request for every path, including the caller that selects freshness, the lane-owned path and the profile override. Do not make every retry a paid refresh.

**Keep a field plan internally.** Pass a compact reference to the eligible subject, unresolved fields, evidence roles, edition, audience, current recipe, reason for acquisition and accepted source checks. Load the approved configuration once per identical manifest scope. Avoid copying all mappings and long text into each item. UniScout should freeze a qualified profile by host, template, view and role. UniFinder should receive the applicable profile and remaining field decisions only. Preserve the full official source for proof instead of truncating evidence to an arbitrary character limit.

| Missing field | First eligible stored evidence | Next decision when that view is exhausted |
|---|---|---|
| Intake | Course, application or handbook offering in configured order | Seek an authorised alternate offering source. A calendar may resolve an independently supported period only. Fee-list absence cannot close an intake. |
| Fee | Applicable course fee and official year-specific schedule | Retain international, unit, currency and study-load basis. Resolve conflicting years before admission. |
| English and academic entry | Course-specific requirements and exceptions | Reuse the relevant central policy, band or country matrix only with a proven course-to-policy link. Preserve alternatives and prerequisites. |
| Scholarship | Official award identity and anchored section, named details, terms and round | Preserve audience, automatic consideration, range, maximum, duration and closing precision. A listing can discover detail. It cannot establish every missing value. |

**Use one compatible capture per view.** Group the unresolved consumers by approved source identity, original URL and query, audience, country, rendering actions, template version, source role and freshness need. Retain fragment-to-award identity internally for shared pages. Only collapse a fragment after confirming it does not select a different rendered state. Union only formats that a consumer actually uses. Compare full HTML with a narrower capture on the same template before removing a representation or click. An earlier Melbourne recipe uses multiple actions. Remove one only if identity, audience, content and relevant sections survive. Avoid a selector that drops qualification headings, exception notes or table headers.

[The offline contract](capture-contract.mjs) groups two compatible field keys into one simulated request. The request excludes field IDs, all reader mappings, evidence data and internal tracing. It refuses unqualified sources, unsupported formats and missing spend reservations. The fixture timeout and country are examples. The approved route must still enforce its own security, actual vendor limits, budgets and recovery. Firecrawl documents the options for [individual scraping](https://docs.firecrawl.dev/api-reference/endpoint/scrape) and [batch scraping](https://docs.firecrawl.dev/api-reference/endpoint/batch-scrape). Batching compatible requests is a separate experiment from database bulk writing. Keep it disabled pending account limits, per-item accounting, response completeness and bounded recovery tests.

For each attempt keep a redacted request digest, field keys, recipe and options actually sent, vendor ID, timing and timeout stage, requested and returned formats, hashes, content size, selected view markers, cache state or unknown, costs, stored evidence and a reason for every field. Link a returned representation to the prepared section and quote offsets. A vendor response alone does not establish field presence. Distinguish these outcomes in the existing decision history.

- **Valid source, required section present, reader missed it** — repair on stored bytes. Never reacquire for a parser error.
- **Correctly rendered page, section absent** — advance the field to the next applicable source. A course page can be exhausted while a central source remains available.
- **Wrong view, missing requested format, truncation or failed action** — record a capture defect. Qualify a changed recipe or source before retrying.
- **All applicable roles exhausted** — record a scoped negative with evidence coverage, edition, recipe and next eligible review. An explicit exclusion, no current round and insufficient evidence are different outcomes. Reopen on applicable changes or a governed due date.
- **Timeout or uncertain credit** — reconcile the attempt before buying it again. If storage failed after a response, retry storage. Do not issue a second scrape just because the writer timed out.

## 3. The admission bottleneck is measurable

The [proof diagnostics](proof-stall.sql) use 2027 intake job `c902abe7-e61d-4694-a121-ba8dc4a4b558`, with 515 distinct referenced documents across 32 resolved providers. Six providers made claims in the first window.

| Melbourne time, 12 Dec | Claims created | Superseded by cutoff | Done by cutoff | Other by cutoff |
|---|---:|---:|---:|---:|
| 11:52–12:52 | 243 | 235 | 0 | 8 |
| 12:52–13:07 | 85 | 60 | 17 | 8 |

Every supersession in each window coincided with a claim from another provider with a different input key. In the first hour **5,908 of 5,945 page references** had a different resolved provider from the claim. Only 37 aligned, zero owners were unknown and 265 documents appeared under multiple claimants. These are attempted assignments. They do not prove execution, wrong canonical writes or data disclosure. The cancellation predicate and job-wide page selection explain why parallel runs can keep disturbing each other. [Exact predicates, corrections and tests](WP4-IMPLEMENTATION.md) cover both issues.

At 13:07:19 AEDT, **73 pending judgements** comprised 37 intake, 21 English and 15 fee scopes. Of these, 67 had an open claim and six lacked a newer completion. The earlier 94 was an earlier observation. Neither count measures write-ready rows. A broad all-job check timed out, so there is no platform-wide ready count in this assessment.

A separate scan around 13:07 found **941 skipped scalar candidates** for 2027. The first 400 were 394 blocked English items and six fee items with changed rules. All 109 fee candidates with a current gate of `candidates` were beyond that window. The earlier bounded comparison reached six fee rows with zero eligible, versus 87 eligible with a least-checked ordering. Use a fair, due, indexed selection with wake-ups on dependencies. Each lead still needs its writer checks.

### Where the database repeats work

For the frozen Melbourne job, the container produced 50 portable intake rows on 39 pages. The database had 144 intake checkpoints and the same 50 row matches by evidence, hash and date, with matching trimmed quotes and periods. The database verified 49 and found one missing official course binding. At recheck the current gate was `rules_changed` with zero currently accepted pages under those inputs. This establishes overlap and a useful live check. The present gate cannot establish the historical trigger for every repeated read.

**Keep the final DB controls and eliminate repeated parsing wherever proof is equivalent.** The container should deliver durable, independently acknowledged chunks as it finishes them. The existing staging ledgers hold proposed values. The DB validates scope, freshness, evidence, version, authority, current locks, duplicates and conflicts in bounded sets. It should re-prove only unsupported, invalidated or mismatched work. A stalled item should leave unrelated eligible subjects free to commit. The [implementation notes](WP4-IMPLEMENTATION.md) cover transaction boundaries, recovery after a lost acknowledgement, idempotency and deadlock evidence.

## 4. Slots, restarts and promotion

[The recorded overlap](container-checks.sql) from 12:07 to 13:07 was 71 completed jobs covering 597 items, zero failed items and zero recorded restarts. Eleven field jobs processed 446 items. Peak overlap was ten distinct reader slots, **four at once for field jobs**. There were only 81 seconds with two or more field jobs active. Across the whole hour, 3,277 seconds had no recorded job or burst overlap. All 71 burst records overlapped a job on the same slot. Do not double-count these as additional work. The ledgers measure job lifetimes. CPU use was not measured. A lack of eligible inputs can also leave capacity idle.

At 13:09 AEDT the allocator's own busy view still held the following terminal jobs.

| Slot | Terminal job | Physical state | Required reconciliation |
|---|---|---|---|
| reader-01 | Stopped 6 Dec, d945adfa | UNKNOWN_RUNNING, claim settled | Obtain signed status and proof of actual stop for that job and generation. |
| reader-02 | Stopped 6 Dec, f0ad9b90 | UNKNOWN_RUNNING, claim settled | Same check, including any late callback and billing. |
| reader-06 | Failed 4 Dec, 616f326b | ACTIVE, logical lease expired 4 Dec | Reconcile the exact holder and any successor. Do not treat the expired lease as proof of a physical stop. |

These three were unavailable to the allocator. Their actual Cloudflare process state was not observed. The current `mdg_resource_settle_v1` requires an active, matching, unexpired claim. Replaying ordinary settlement on these records cannot fix them. The runtime owner should use the existing signed status and recovery path, confirm terminal process identity and reconcile through a fenced, audited service. If that transition is missing, report it as a specific generic engine gap. Require a second reconciliation to do nothing and prove a later valid allocation succeeds. Never clear flags or refund uncertain charges through SQL. A stopped reservation is not itself an instruction to restart an old job.

| Change | Correct treatment |
|---|---|
| New provider mapping or field vocabulary | Validate, qualify, then pin it in the next affected job manifest. No process restart. Drain or supersede affected old work safely. Preserve unrelated work. |
| Crashed or stalled job | The [gateway](https://github.com/msinghbs-ai/coursefinder-pilot/blob/main/cloudflare/reader-burst/src/index.ts) has a signed job restart path and durable checkpoint. Verify holder, generation and last durable acknowledgement before bounded recovery on the same build. |
| New executable | The [reader deploy workflow](https://github.com/msinghbs-ai/coursefinder-pilot/blob/main/.github/workflows/cloudflare-reader-deploy.yml) is manually dispatched and stamps a 12-character source revision. The gateway refuses a mismatched pinned build. DB confirmation currently requires an authorised decision, reason and at least one completed job on that build. A restart does not install or authorise new code. |

For WP6 use the approved named scope only. Build an immutable candidate, record the image digest, attest the running process as well as the gateway, run genuinely non-empty positive and negative fixtures, compare every affected proof and rehearse rollback. Use isolated candidate jobs without canonical permissions. Stop promotion on drift, hold, parity failure, missing evidence or an empty test. Retain the last confirmed image, drain old jobs, fence late results and canary the new path before expanding within the approved limits. Until the policy passes, retain existing confirmation.

## 5. Reproduce and close

Run the SQL statements independently with the appropriate read-only privileges. Check helper definitions before executing them. Times and live gates change. Some job-scoped helpers have a recency window. A missing historical result later is not proof that an earlier candidate was wrong.

Use a controlled Pilot checkout with the pinned intake source and the reviewed AER implementation. [private-fixture.sql](private-fixture.sql) returns one JSON value. Stream just the unescaped value of the fixture column into the test. Never commit results, shared logs, page bodies, keys or signed URLs. The shell example assumes a private temporary file and Node with TypeScript stripping support. Node 26.14 was used for the command checks.

```sh
# Run from the Pilot root. QA_DIR points at this Admin review folder.
node "$QA_DIR/field-rehearsal.mjs"
node "$QA_DIR/field-rehearsal.mjs" --stdin < "$PRIVATE_FIXTURE"
node "$QA_DIR/capture-contract.mjs"
```

The 13 synthetic date cases and 18 offline capture assertions passed. I ran the Melbourne replay logic in memory on all 144 stored prepared pages and tested the two Sydney texts. The complete production container, paid vendor route, write path and unattended cycles were not run. The SQL award sample passed 5/5 classifications. Results from the proposal are leads only. This work proves no new admissions or publication.

COORD-S1 should retain the separate 859-row read-only review, start with the 677 flagged cases and preserve the ten MEL13 re-point audit. No mass withdrawal or new country work. The reported hourly auto-wave has not been paused or independently verified here. The proposed budget reversion and Firecrawl support contact remain separate owner decisions. No action on either is implied.

**Acceptance for the release record.** Show surviving eligible keys, unchanged controls, actual new verified outcomes, exact denial reasons and age, retries avoided, per-field cost, image and configuration signatures, and canonical to Website and Zoho matches. Repeat the identical input with zero paid repurchases, duplicate writes or empty mapping revisions. Follow with two genuinely due unattended cycles. Register the prevention pattern and ineffective attempts in the existing DR-19 mechanism. Keep one release record against RM0. Do not count this human engagement twice.

**Coordination update · 16:55 AEDT.** The current GitHub handover and RM0 engagement are verified. Google Docs rejected both attempts to add the checkpoint to the existing SS-Programme-Control document with HTTP 400 `FAILED_PRECONDITION`. Read-back confirmed that the 16:04 entry remains at the top. Preserve its history. No replacement document was created. The 17:43 follow-up also returned HTTP 400 FAILED_PRECONDITION. The 16:04 entry remains at the top.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Use the updated qualification instructions and the 17:41 evidence check above. Apply [Master Plan §3b](../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). Check the first Melbourne result and identify its first failure if blocked. The Engine hold remains in force. Use the existing RM0 record and log only new human engagements.  
Return response to: COORD-S1 and SS-Programme-Control through one release record  
Finished: 12 Dec 2026, 17:44 AEDT
