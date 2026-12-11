# StudySearch v7.2 · final build plan from the AU delivery technical review

**Prepared by:** COORD-S1. **Date:** 12 Dec 2026, 11:20 AEDT.
**Asked by:** the Platform Admin, 10:54: "Stop, plan the attached findings and execute build. This should be final build. Review it thoroughly line by line point by point. No rush. Anything not understood, let me know. Prepare anything to review at same github location."
**Source reviewed:** [README.md](README.md), [HANDOVER.md](HANDOVER.md), [the review of #1961](../2026-12-12-au-delivery-review-of-1961.md) and the SQL, patch and replay files in this folder (SS-Programme-Control, RM0, 10:19 to 10:49).
**Status:** plan, for the Platform Admin's review. **Nothing in section 4 is built until the Platform Admin approves each Pilot pull request by name, in writing, in the Engine lane (RULE 0).** The S1-Build Engine lane stays the only engineering integrator. COORD-S1 does the configuration work in section 6.

**This plan replaces** the engine part of admin #1961 (`2026-12-12-uniscout-unifinder-convergence-validated-plan.md`, items E1 to E14, S1 to S4). The lane rules L1 to L9 stay in force. Section 5 maps each old item.

## 0. Where things stand at 11:15 (read live)

| Item | State |
|---|---|
| Course page cycle | **Restored at 10:57** by s1937 (Pilot #2235, head 20261216205000, tick md5 64f05591). First real cycle record since 09:50:51: 56 captures, 100 re-finds, 4 re-bound. **Correction:** at 10:48 I recorded the cycle as recovered from a scheduler "succeeded" at 10:44. That run wrote no cycle record, and the tick failed again at 10:47, 10:50 and 10:53 (the review caught this). A scheduler success is not a cycle result. |
| Health reporting | Still failing: `platform_issues_area_check` rejects a new area on every run (last 10:43). |
| Reader container | Still build 8932310b5ecc (confirmed 07:19). s1932 (fee in the international section, IELTS labelled scores) and s1936 (one prepared page, Pilot #2234, **open**) are not in the container. |
| Melbourne intakes | 49 rows admitted on 38 courses (batch ceab7232, 10:36). MEL13 re-pointed 10 handbook-linked courses to their own study pages at 10:52, then stopped on the Platform Admin's "Stop". |
| Engine lane | s1935 live (UniScout verdict per field), s1937 live (cycle alias), s1936 open and held. |

## 1. Findings checked, line by line

"Re-checked" means COORD-S1 re-ran it against live data or Pilot main between 10:58 and 11:15. "Accepted" means the evidence in this folder is specific and consistent with what COORD-S1 saw today, but was not re-run.

| # | Finding (review summary and README) | Check | Verdict | Plan |
|---|---|---|---|---|
| F1 | Freshness: a capture asking for a fresh page gets a cached copy when no format profile resolves | Re-checked on Pilot main: `firecrawl.ts` line 228 sets `fresh` only when a profile resolves (`!!rp && …`), line 187 sends `maxAge: 0` only with a profile; `ondemand-crawl` line 157 always asks `fresh: true` | **Confirmed** | WP2 |
| F2 | 10,094 named calls omitted maxAge; 384 cache hits; all lacked run, item and course ids | Accepted (check 02) | Accepted | WP2 |
| F3 | Melbourne handbook: 181 requests with the study site's click recipe, 0 reads | Accepted; consistent with 342 handbook failures COORD saw on 12 Dec 00:15 | Accepted | WP2 (recipe per host and template) |
| F4 | 823 intake closures from fee lists at 11 universities; 815 still missing; 739 with no checked course page; 117 at Melbourne | Re-checked with check 05: 823 / 11 / 815 / 739 / 117. Code: `gap_decide_v1` closes a field when `f.year_list and v_in_list is false`, before any course page or calendar route | **Confirmed** | WP3 |
| F5 | Bulk re-offer starves: oldest 400 skipped rows taken again and again | Re-checked with the comparison SQL: current order reaches 6 fee rows, 0 eligible; least-checked reaches 87, 87 eligible | **Confirmed** (opportunities, not 87 admissions) | WP4 |
| F6 | Course page cycle failing on an alias defect | Re-checked; fixed by s1937 at 10:57 (section 0) | **Confirmed, fixed**; receipts still to prove | WP1 |
| F7 | Consolidated health reporting failing | Re-checked: still failing 10:43 | **Confirmed** | WP1 |
| F8 | Containers: average 0.712 of 16 slots used over four hours; 147 minutes with none | Accepted (check 12). A database occupancy proxy, not CPU or billing | Accepted | WP4 (feed ready work), WP6 measures |
| F9 | Melbourne repeated 144 identical extraction results | Accepted; COORD caused it (v49 qualification read then a v52 admitting read of the same pages, different reader-version labels) | **Accepted, self-inflicted** | WP4 (reuse identity) |
| F10 | UniScout: 1,888 of 2,291 maps planned 0 courses; 1,622 were private VET | Accepted (check 04) | Accepted | WP5 (cohort before mapping) |
| F11 | UniFinder: 0 runs, 0 active prompts | Re-checked at 09:50 (0 runs) | **Confirmed** | WP6 |
| F12 | Autobuilder: 18 of 19 outcomes nothing_mined | Accepted (check 17) | Accepted | WP6 |
| F13 | Melbourne v34 to v52 are five distinct mappings; v49 to v52 identical | Accepted; consistent with my saves (v49 was qualified as v52 with no content change) | Accepted | WP4 (promotion reuses unchanged reads) |
| F14 | 19 more Melbourne pages carry intake wording the reader misses ("2027 Start Year (March intake)", "Mid-Year 2027 (July intake)"); 36 labels; 11 February with no calendar date; one July heading followed by excluded specialisations | Accepted; the replay ran the real reader; COORD will re-run it on full stored pages before saving anything | Accepted as **leads only** | Section 6, MEL step 2 |
| F15 | A fee list cannot prove an intake absence; one failed pattern cannot prove no English requirement | Agreed as a rule | **Adopted** | WP3, lane rule L5 |
| F16 | Proposed holding area already exists (`d74_proved_candidates`, `d74_proved_rows`, proof checkpoints, claims, dispositions, receipts) | Agreed | **Adopted: no new tables** | WP4 |
| F17 | s1932 put domestic and IELTS wording into TypeScript, while D74 keeps its own proof patterns | Re-checked on main: `DOMESTIC_LABEL = /\b(domestic|commonwealth supported|CSP)\b/gi` (line 323) and the same words in the view check (lines 316, 328) | **Confirmed**: RULE 0 item 5 (no word list in engine code) | WP6 |
| F18 | E14's Newcastle fixture is a different course from the audit's (111298J / AUD 48,700 against 023110D / AUD 51,080) | Accepted | Accepted: keep both, one as the other's negative | WP6 |
| F19 | My E12 diagnosis overstated: the selector already prioritises link re-checks, ready proof, then recency | Accepted. My 10:15 finding (a 28-page qualification job judged before the 270-page admitting job) was one observation | **Withdrawn as an engine item**; replaced by reuse identity (WP4) | WP4 |
| F20 | My S1 (add a click view to UniScout candidates) cannot work by configuration: candidate selection and URL building take plain and query views only | Accepted | **Withdrawn**; a click candidate is engine work | WP5 |
| F21 | My S2 (UniFinder page_chars to 3,000) still misses late evidence | Accepted | **Withdrawn**; replaced by section snippets with offsets | WP6 |
| F22 | The cycle stamps read_at at submission (E2); 4,887 sampled rows all had a matching item, so no loss is proven | Accepted | Kept, as a correctness fix, not a loss recovery | WP4 |
| F23 | Firecrawl batch scrape exists; account limits not measured | Accepted | **Later (WP6)**, after single-page correctness and measured limits | WP6 |
| F24 | Vendor extraction: fees 9/10, IELTS 1/10, intakes with invented years in the 10-page trial | Agreed | **Adopted**: Firecrawl for acquisition only; the reader extracts; D74 admits | All |
| F25 | Rule B global wording in Pilot differs from the operating model's scoped approval | Accepted | **Question for the Platform Admin** (section 7, Q4) | — |
| F26 | 16,007 missing course-field pairs at 53 AU universities and colleges already have a controller action; no second queue | Accepted | **Adopted**: the gap controller is the one decision point | WP3 |

Nothing in the package was found wrong on re-check. The two package claims COORD-S1 could not re-run in the time (F8 slot occupancy, F2 call counts) are marked accepted and are measured again in WP6 before any capacity or spend decision rests on them.

## 2. Principles for this build (from the review, agreed)

1. Retain v7.2. No new engine, queue, cron or table where an existing one does the job.
2. The gap controller makes one decision per course, field, edition and scope, through to a retained, consumer-visible value or an evidenced, revisitable exception.
3. Firecrawl acquires and renders. The reader (container) extracts from stored evidence. D74 is the only writer.
4. Stored evidence first. No paid capture to fix a reading fault. No paid capture of a page whose usable stored copy exists.
5. An absence is recorded only when every qualified source for that field and scope has been checked, and carries the condition that reopens it.
6. Blocked work never stops eligible work behind it.
7. Every requested field gets an outcome, including unreadable and unavailable.
8. Group engine changes by failure cause, not by university. University facts stay configuration (RULE 0).

## 3. What "finished" means (acceptance for the whole build)

From the review, unchanged:
- Every eligible course-field obligation has an accountable outcome.
- A usable stored document is never bought again unnecessarily.
- An unchanged extraction is reused across compatible mapping promotions.
- A failed reader tries the appropriate alternative official source.
- A confirmed absence has evidence and a defined re-evaluation trigger.
- Blocked work cannot permanently stop eligible work.
- Every admitted value has its validation and consumer verification recorded.
- Repeating an unchanged workload produces no duplicate admission and no unnecessary paid acquisition.
- **Two unattended, result-bearing cycles** complete without engineering intervention, on the same scope, with retained net gains and Website and Zoho read-back.

Reported per field each cycle: opening missing + new obligations + regressions − retained new fills − evidenced exits = closing missing; plus held by cause, oldest eligible item, credits and spend per retained value. Unknown is reported as unknown, never as zero.

## 4. Engine work packages (S1-Build; each needs approval by name)

Order matters: WP1 before everything; WP2 to WP4 can be built in parallel but merge in this order; WP5 and WP6 follow.

### WP1 · Restore the operating cycle and independent health reporting (P0.1)

| Part | Change (existing path) | Must pass (negative cases on a second run) |
|---|---|---|
| 1a | s1937 is live. Prove it: a due first capture, a vet failure, the retry through lane course_cycle_retry, a refusal, and an ordinary next tick, with stored evidence and item receipts | An unrelated university's next capture must not inherit the retry lane (the lane setting is scoped to the one capture call) |
| 1b | `platform_issues_area_check`: compare every area the health job emits with the allowed list; add the missing areas ('Layer 4', 'boost' and any other found); keep invalid labels rejected | Insert, recurrence, resolution, and an invalid label refused |
| 1c | A failing health reporter is visible outside its own write transaction (the scheduler's failure record raises the alert, not the reporter itself) | Force the reporter to fail in rehearsal: the alert still appears |
| 1d | Release check for the cycle tick: rehearse a tick that reaches the capture step and read its status and cycle record (s1930 and s1937 lesson) | A rehearsal with zero due work does not count |

### WP2 · Capture accountability and template-specific recipes (P0.2)

| Part | Change | Must pass |
|---|---|---|
| 2a | Freshness: apply the reviewed patch (`freshness.patch`): an explicit fresh request sends `maxAge: 0` with or without a profile. Change the callers at the same time: the named capture asks for fresh only when the page is due, changed or has no usable stored copy (stored evidence is chosen first). Ordinary requests keep the cache | No-profile fresh, ordinary cached request, unchanged content, unknown cache state recorded as unknown |
| 2b | Attempt identity before dispatch: each named call carries its request id, caller, lane, provider, source role, template, URL, audience, view-actions digest, formats, freshness reason and the course-field keys it serves; recorded in `pipeline.firecrawl_calls` and joined on return to status, scrape id, cache state, bytes, hashes, storage receipt and evidence id. Credits: reported, estimated, reserved, settled and unknown kept apart. No secrets, cookies or signed links logged | A failed call with no HTTP answer still has its attempt row; a storage failure resumes storage, not a paid re-capture |
| 2c | Recipe per host and template: the view actions are resolved for the host and URL family before dispatch; a recipe not qualified for that host is refused before any paid call (Melbourne handbook case). Repeated selector failures isolate that recipe | Wrong host, redirect to another host, double click, incompatible profile actions |
| 2d | Vet once and reuse its result; check the international wording on the captured page even on a cache miss | A query-string view that does not switch the audience (Melbourne `?residency=international`) is caught before reading |

### WP3 · Correct absence decisions and add source succession (P0.3)

| Part | Change | Must pass |
|---|---|---|
| 3a | `security.gap_decide_v1`: replace the year-list branch with a typed test: an authoritative, complete source **for this field, scope and edition**. A fee list is a lead for fees only and never closes intakes, English or entry | Fee-list omission never closes an intake |
| 3b | Source succession per field as configuration rows (not code): intake = course or application page → handbook or schedule → approved calendar for an explicit period; fees = international course page → official fee schedule → course fee table; English = course → programme or level → university policy; entry, scholarships and descriptions as in README section 3 | A blocked second source prevents a verified absence |
| 3c | `field_gap_followup_tg_v1` never ends a field on one source's absence; parser miss, missing section, no view, 404, timeout and refused spend each keep their own reason and next step | The same page with a changed audience is not reused |
| 3d | Re-evaluate only the affected keys through the existing controller: the 815 intake closures from fee lists (117 at Melbourne). No deletion of absence records, no lock edits, no blanket reopen. The 8 that now have dates stay | Re-running the re-evaluation changes nothing the second time |

### WP4 · Drain paid work: re-offer, read receipts, reuse (P0.4)

| Part | Change | Must pass |
|---|---|---|
| 4a | Bulk re-offer (s1927): a bounded, indexed due selection on `pipeline.bulk_admit_skipped`: next check time, cause and dependency fingerprint per row; field fairness; a cursor that moves past blocked rows; wake on a matching build, rule or equivalence change. Not least-checked alone (it starves older rows) | More than one page of blocked rows with an eligible tail; a stale rule; an interrupted commit; redelivery |
| 4b | Read receipts (old E2): the cycle stamps read_at only from a finished item receipt; empty submits and split jobs are reconciled per item | Empty submit, split job, stale callback, duplicate completion |
| 4c | Reuse identity (old E3, E12, E13): `svc_ondemand_submit_v1` stops putting the caller's run label (reader version) into the input hash; the key is the semantic input (evidence hash, preparation version, field rules and mapping digest for that field, calendar, reader build). A promoted, unchanged mapping reuses reads (Melbourne v49 to v52) | Old text on the same raw hash; an unrelated module change does not force a re-read |
| 4d | s1936 (Pilot #2234, open): amend before merge: a versioned preparation identity; proof and qualification match the returned prepared hash; no second submission on equal inputs; PDF and table processing kept | Old prepared text with different settings is not reused |
| 4e | Job outcomes are cumulative (attempted, usable, proof-ready, written, same, held, refused, validated, published), not the last pass. A batch with output and no admission names its next owner | Melbourne job 0cb3fd80 shows 49 written, not "no structured rows" |

### WP5 · Prove the mechanisms on Melbourne and a second template (P0.5, engine parts)

| Part | Change | Must pass |
|---|---|---|
| 5a | UniScout: enforce the authorised cohort before mapping or probing (stops broad VET mapping); profile per host, URL family, view and source role; reuse until a capture-related change | A scholarship rule change does not invalidate an intake capture recipe |
| 5b | The per-field verdict (s1935) is used by the gate and the cycle per field; one field's missing section never blocks another | One fees-only and one intakes-only template |
| 5c | A click (action) view can be a UniScout candidate (only plain and query today) | A click view that fails the international wording is refused |

### WP6 · Self-improvement, release, configuration boundary, measures (P1)

| Part | Change |
|---|---|
| 6a | One repair path: autobuilder, UniFinder runner and Layer 3 (s1931) take exact failing snippets with offsets, positive and negative examples, a base-version compare-and-set and an explicit no-change answer. The AI stays off until route, prompt, model and an evaluation are in place |
| 6b | Release by behaviour (old E14): build, deploy, verify and promote are separate steps. A merged reader change builds and deploys an isolated candidate itself; it is verified on golden fixtures (both Newcastle courses, Melbourne How to apply international and domestic, a February-only and a deadline-only case). **Promotion policy is a Platform Admin decision (Q1)** |
| 6c | Move the domestic/CSP view words and the IELTS label wording from reader code into reader rules, read by both the container and D74, with parity tests on two templates; add a guard against new catalogue vocabulary in engine code |
| 6d | Compact route payloads: each route gets only the configuration it uses, passed once per job by digest |
| 6e | Firecrawl batch submission for identical host, template and recipe groups, after single-page correctness and measured account limits |
| 6f | Measures (old E9, E10, D44): per-stage age, oldest eligible item, credits per retained value, unexplained work over 30 minutes, and the two unattended cycles |

## 5. What happens to the #1961 items

| #1961 item | Now |
|---|---|
| L1 to L9 lane rules | Stay in force |
| S1 click view candidate | Withdrawn (F20); engine WP5c |
| S2 page_chars 3,000 | Withdrawn (F21); WP6a |
| S3 screenshot profile | Later: diagnostic only, after WP1 and WP2 |
| S4 keep required_with_active_mapping at 0 | Stays |
| E1 per-field verdict | Done in s1935; its use is WP5b |
| E2 read receipts | WP4b |
| E3 one prepared page | s1936 plus WP4d amendments |
| E4 honest qualification ("not compared") | WP4 (part of 4e outcomes) |
| E6 one repair path | WP6a |
| E7 ledger truth | WP3 |
| E8 cohort first | WP5a |
| E9, E10 stage watch and credits per value | WP2b and WP6f |
| E11 one owner per key | WP3 (the gap controller is the one decision point) |
| E12 judge newest | Withdrawn (F19); WP4c covers the real cause |
| E13 fresh by hash | WP2a and WP4c |
| E14 reader auto-release | WP6b, with the promotion decision (Q1) |
| Health area fix | WP1b |

## 6. Configuration work COORD-S1 does (no pull request)

1. **Melbourne, protect and finish (stored evidence first, no bulk re-capture):**
   1. Keep the 49 admitted rows. Resolve the one missing binding (evidence 82bf01d3) with GOLD2 identity only.
   2. Run the review's candidate intake wording (year before or after "Start/Mid year", month in brackets) on the **full** stored pages of the 75 international no-match tabs, plus the 39 previous positives as a regression set, as one draft version. Hold: the February rows (no February start in the approved calendar), the deadline-only rows, the 2028 row, and the course with excluded specialisations (evidence 5cef59ae). Qualify with sample_only on pages with page text, never on domestic-view pages.
   3. Classify the other Melbourne intake gaps by stable course id: binding, view, stored evidence available, alternative official source, held scope, not published.
   4. MEL13 link re-points: 10 done; continue only after WP3, so the re-find does not race the controller.
2. **A second template:** Newcastle (fee in the international block; IELTS labelled scores) once the container carries s1932, using the two Newcastle fixtures.
3. **Shared sources:** declare the 21 unwatched fee lists as mapping sources (lane rule L8), one university at a time, after checking each list's edition.
4. Keep the mandate, flow page and its Drive copy current at each step.

## 7. Questions for the Platform Admin (things I cannot decide)

1. **Reader build promotion (WP6b).** Today you confirm each reader build. You said at 10:06 the engine must do it. The review says the confirmation **policy** is yours. Do you approve: "a reader build is promoted automatically when it reads every golden fixture exactly as expected; on any failure the previous build stays confirmed and an alert is raised"? Until then, s1932 and s1936 reach the container only by the existing hand-started release and your confirmation.
2. **Cohort (WP5a).** Is the authorised cohort for this build the active Australian universities and university colleges (53 providers, 12,065 courses)? The review found UniScout spent most of its maps on private VET (1,622 of 2,291).
3. **The 815 fee-list intake closures (WP3d).** Do you approve re-evaluating only those keys through the corrected controller (no deletion of history, no lock changes)?
4. **Rule B wording.** Pilot's global Rule B ("international courses inherit the official calendar") is broader than the operating model's scoped approval. Which governs calendar use for intakes: the global rule, or the scoped one (calendar dates only where the course's own page proves the month and year, as at Melbourne)? I have kept to the scoped reading today.
5. **Firecrawl account limits (WP6e).** Can you give the plan's concurrent-browser and request limits, or approve measuring them?
6. **"Final build".** Do you want WP1 to WP6 approved together as one programme (six pull requests, merged in order), or WP1 to WP4 now and WP5 and WP6 after the first unattended cycle?

## 8. Approval lines (for the Platform Admin to paste in the Engine lane)

If you agree, paste one of these in the Engine lane chat (RULE 0 needs it there, by name, before any branch):

> **Option A (whole programme):** Approved by name, Platform Admin 12 Dec 2026: build plan WP1 to WP6 in admin `docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/BUILD-PLAN.md`, as separate pull requests merged in order WP1, WP2, WP3, WP4 (including the s1936 amendments), WP5, WP6; WP6b promotion policy as answered in Q1.

> **Option B (first four now):** Approved by name, Platform Admin 12 Dec 2026: build plan WP1, WP2, WP3 and WP4 (including the s1936 amendments) in admin `docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/BUILD-PLAN.md`, as separate pull requests merged in that order.
