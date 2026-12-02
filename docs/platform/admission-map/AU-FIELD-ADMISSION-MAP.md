<!-- Committed from the Platform Admin's Drive copy (doc 1YeA9LESWihbg8CRSNZR-U3h4n6DTvnxxPBRsPyLufbc) on 3 Dec 2026 by S1-Build. This file is now the source of truth; keep it current when a gate, job or setting changes. -->

# StudySearch — AU Field Admission Map: course links, fees, intakes
Version: 1.0 (3 Dec 2026, live counts read at 09:50–09:55 AEDT, read-only SQL) Owner: Platform Admin · Source of truth after commit: coursefinder-admin docs/platform/admission-map/ (this Drive copy is the working mirror) Purpose: One page per field showing every step from "page found" to "value visible to Website/Zoho", the tool that does each step, the gate that can stop it, how many AU courses are held at that gate right now, and what would move them. Use it to find the blocker, not to admire the pipeline.
## 1. Where AU stands (25,761 active courses)

| Field | Done | Wrong or stale but still shown | Missing |
|---|---|---|---|
| Course page (bound and read) | 17,662 | 16,830 pages last read 30–90 days ago | 6,857 courses with no bound page |
| International tuition | 3,475 with a 2027 fee | 5,013 show a 2026 fee; 102 show 2025 or older | 17,171 with no fee at all |
| Intake | 3,138 with a future start date | 7 show only past dates | 7,426 month or label only; 15,190 with no intake |

The headline: the platform is holding far more courses at gates than it is moving through them, and it keeps publishing old values (2026 fees, month-only intakes) while the correct ones wait. Most of the hold-ups are settings and missing inputs, not hard technical limits.
## 2. The top blockers, ranked by AU courses affected

| # | Blocker | Field | AU courses | Type | What moves it |
|---|---|---|---|---|---|
| 1 | Course pages are not being re-captured; the stored copies are 30–90 days old | Fees, intakes | ~15,500 | Missing step | Page re-capture (AU-FIRST point 3). Already in S1's queue. |
| 2 | No international-view recipe except UTS and Swinburne | Fees | Courses at universities that show domestic fees by default (share not yet measured) | Missing input | AI recipe discovery per university, capture-only activation, then fee reads |
| 3 | Title searches found nothing | Course links | 4,058 | Method | Use the university's own URL pattern by course code (e.g. Monash /study/course/B2029) before any search; CRICOS-code search second (5,652 verified that way) |
| 4 | Intake page names no study period the calendar can match | Intakes | 363 (last 24 h) | Rule | Rule B per provider (approve automatically after a calendar is approved) |
| 5 | Pages bound but unreadable (fetch failed 1,163, blocked 134, needs render 114) | All | 1,411 | Tool setting | Re-read with Firecrawl render / proxy profile for those hosts |
| 6 | Pages rejected on identity (1,345 + 526 bound + 364 refused) | All | ~2,235 | Gate | Sample 20, check whether the identity guard is too strict for code-in-URL pages; fix the rule, not each page |
| 7 | Candidate found but never verified (title 829, CRICOS 123) | Course links | 952 | Stuck queue | Find which job verifies "found" and why it isn't picking them up |
| 8 | Fee reader ran out of time (92) or found no fee rows (181) | Fees | 273 | Tool | Larger time budget for long pages; check the 181 against the page view (domestic view = wrong page) |
| 9 | Application-deadline evidence missing | Intakes | 193 (last 24 h) | Rule | Admit the start date without a deadline, and mark the deadline as missing rather than holding the whole intake |
| 10 | Fee holds 149, Layer 4 tuition items 105 | Fees | 254 | Person | One bulk review session in Layer 4 |

Numbers 1–3 together cover most of AU. The rest are smaller and worth doing in one pass.
## 3. Course link (official course page)

| Stage | What happens | Tool / job | Gate that can stop it | AU held now | Assist |
|---|---|---|---|---|---|
| L1 Queue | Course added to the search queue | course_link_search (queue) | Focus list (now AU, top 1,000); university stopped after 30 searches in 7 days with no page read; "no page by provider" hold | 2,313 queued (1,626 by CRICOS, 687 by title); 448 eligible at 09:48 | Keep focus at all AU; review stopped universities by recipe |
| L2 Search | Firecrawl search {course} site:{domain} | cron course-link-search + lane course-link-search-worker (coverage-sweep worker) | Firecrawl share course_search 2,500/day; credits kept back 1,500 | 4,058 title searches found nothing | URL template by course code first; search only where no template |
| L3 Verify | Candidate checked against course title / code | course-relink, layer4-link-accept | Title match ≥ 0.6; identity rules | 952 found, not yet verified | Find the stuck step |
| L4 Bind | Page bound to the course | coverage_course_pages | Identity mismatch / refused host / refused page | 1,345 identity mismatch, 1,351 page refused, 364 identity refused, 232 refused host | Sample and adjust the identity rule |
| L5 Read | Page captured and stored as evidence | lanes page-text, course reads (Firecrawl reads share 5,000/day) | Fetch failed, blocked, needs render | 1,411 bound but unread | Render / proxy profile per host |
| L6 Publish | Official link shown in Website/Zoho | consumer views | Provider hidden | 18,830 AU courses have a course-link row (monitor counts 18,338 official links) | — |

Known-good method that isn't used first: a university's own URL pattern by course code is deterministic and costs no search. Where the pattern is known, the platform should build the URL, read it once to confirm identity, and bind it. Search should be the fallback.
## 4. International tuition fee

| Stage | What happens | Tool / job | Gate that can stop it | AU held now | Assist |
|---|---|---|---|---|---|
| F1 Page in the right view | Course page captured in the international view | course reads + audience recipe | No recipe = held (only UTS cookie and Swinburne actions qualified) | Most AU universities | AI recipe discovery (Firecrawl actions), capture-only activation; record the proof selector |
| F2 Fresh copy | Page re-captured for 2027 | Nothing does this at scale today | Enqueue only takes page content not read before (fee_course_pages_enqueue_v1) | ~15,500 bound pages without a 2027 fee | Page re-capture (AU-FIRST 3) |
| F3 Extract | Fee reader reads the fee table | lane fee-reader (AI, US$30/day ceiling) | Time budget; no rows found; fee holds respected | 92 time budget, 181 no rows, 149 holds | Raise time budget for long pages; check no-row pages for wrong view |
| F4 Writer checks | Year, audience, fee type, course binding | s1545–s1548 writer (F2–F10 fixes) | Wrong year label, generic discipline row (F5), stale years (F10) | F5, F9, F10 still open | Finish F5/F9/F10 |
| F5 Admit | Active fee row with year and evidence | catalogue.course_fees | Manual lock (2 tuition locks), Layer 4 pending | 105 Layer 4 pending | One bulk Layer 4 session |
| F6 Publish | Shown in Website/Zoho with its year | consumer views | — | 5,013 still show a 2026 fee | Make sure the year is shown next to every fee so a 2026 value isn't read as 2027 (consumer change: check before release) |

## 5. Intake (start date, deadline)

| Stage | What happens | Tool / job | Gate that can stop it | AU held now | Assist |
|---|---|---|---|---|---|
| I1 Course page date | Date printed on the course page | rule page-date-v1 | Past date (old copy), day range ("20–24 July"), month only | 38 ranges, 44+ past dates (last 24 h) | Re-capture for past dates; decide a start-date rule for day ranges |
| I2 Calendar found | University calendar located | lane provider-facts (Firecrawl search, central share 1,500/day) | No calendar published (private VET); search wording | 101 of 160 searches found nothing (mostly VET) | One retry with provider-type wording, then a "no published calendar" hold |
| I3 Calendar read and approved | Calendar dates read; approved by rule | calendar readers (:41), qualify by rule | Too few starts, blocked words, scope, conflicts | 16 approved since 07:18; holds by reason in S1-Monitor | Calendars are not Platform Admin decisions; only conflicts come to a person |
| I4 Course matched to a period | Course page names the period ("Semester 1") | rule calendar-v3 | No matching period (month only); Rule B off for the provider | 363 courses (24 h) | Rule B automatically after a calendar is approved |
| I5 Deadline | Application deadline found | same flow | Missing deadline evidence holds the intake | 193 courses (24 h) | Admit the start date; mark the deadline missing |
| I6 Apply and publish | Dates written and shown | intake-dates-apply (hourly at :26) | Waits up to an hour | — | Apply on completion, not hourly |

## 6. Gates that apply to every field

| Gate | Current setting | Effect | Assist |
|---|---|---|---|
| Firecrawl daily total | 10,000 credits until 8 Dec (44,700 left) | Was 4,000 and stopped all work at 05:00 today | Pace to 8 Dec; revisit after |
| Firecrawl shares | reads 5,000 · course search 2,500 · central 1,500 · scholarships 1,000 · other 200 · provider descriptions 300 | A group stops when its share is used | Move share to where AU is held (reads) |
| Focus | AU, top 1,000 | Was top 50 until 09:45 | Keep for AU-first |
| Search stop rule | 30 searches in 7 days with no page read | Stops wasteful universities | Fix the recipe, not the rule |
| Audience recipes | 2 qualified | Fees held elsewhere | Recipe discovery is the biggest unlock for fees |
| Identity guards | Title / code match | ~2,235 pages rejected | Sample and tune once |
| Manual locks | 7,589 total; 17 touch fees or intakes | Small for these fields | Locked bulk items for one-click release |
| Hourly rules | e.g. intake apply :26, calendar readers :41 | Up to an hour per hop | Chain on completion (latency prompt) |
| Visibility | s1552 outcome records live from 09:37; 19 processes still not reporting | Stalls were invisible | Every process reports examined / produced / held |

## 7. Expedite plan (in order)
- Re-capture AU course pages (bound, no 2027 fee or past intake evidence), highest gap first. Unblocks fees and intakes together.
- Audience recipe discovery for every AU university that hides international fees by default; capture-only activation; fee reads only with a qualified recipe.
- URL template by course code per university for course links; search only where no template exists.
- Chain on completion: page captured → readers → admission for that course, no hourly waits.
- Rule B automatically after calendar approval; admit a start date without a deadline.
- One bulk Layer 4 session for fee holds and tuition items; sample-based fix of the identity rule.
- Show the fee year everywhere so stale 2026 values aren't mistaken for 2027 while re-capture runs.
## 8. Keeping this map current
- A monitor chat re-reads every number in this map at each checkpoint (Troubleshoot Playbook §8) and adds a dated column, so blockers can be seen shrinking or not.
- S1-Build commits the map to coursefinder-admin/docs/platform/admission-map/ and adds a row whenever a gate, job or setting changes.
- Once s1552 outcome records cover every process, the "held now" column comes straight from them.
- 3 Dec 2026 10:00 AEDT checkpoint (SS-Pilot monitor, read-only SQL; produced since 09:50 unless stated). Produced: course pages newly bound 25, new official course links 0 (bound pages not yet turned into link rows); 2027 international fees admitted 3 courses (5 since 07:00; with a 2027 fee 3,475 to 3,477, no fee at all 17,171 to 17,169); exact intake dates written 0 (future start date 3,138 to 3,137). Shrank: title-search queue 687 to 182 since focus widened to top 1,000 (CRICOS queue 1,626 to 1,670, grew); calendars approved by rule since 07:18 16 to 19; processes not reporting outcomes 19 to 18. Activity without produced values yet: 614 course pages re-read since 09:50; fee reader working again (12 pages queued since 09:50: 8 done, 4 leased; it had been empty since 05:02). Did not shrink: title searches that found nothing 4,054; candidates found but not verified about 959 (title 836, CRICOS 123); intakes held for no matching period 207 AU courses in 24 h; past page dates 42 AU courses in 24 h; Rule B unchanged (listed 16, pending 7, qualified 2); 2026-fee courses 5,013 and 2025-or-older 102 unchanged. New or confirmed blockers: (1) the new calendar search wording returns no source for 102 of 161 searches, mostly private VET (MT-20261203-0930-calendar-yield FAIL, 09:45); (2) newly approved calendars wrote 0 calendar-v3 dates at 09:26 because the intakes are month-only and Rule B is not on for those providers (MT-20261203-0840-calendar-recovery at risk); (3) 25 bound pages produced no link rows yet: check at the next link step (:41). Measurement note: this monitor counts AU = active courses of AU providers. Bound and read 17,560; bound, last read over 30 days ago 16,365; no bound page 5,903; intake month or label only 6,569 and none 16,048 (together 22,617, the same total as the map's 7,426 + 15,190, split differently). Later lines compare against these. Firecrawl left 44,390.
## Change log
- 1.0 — 3 Dec 2026: First version from live read-only counts at 09:50–09:55 AEDT.

## Changes since version 1.0 (kept current by S1-Build)

- 3 Dec 2026 10:00 (s1555, live): an intake calendar approval asks Rule B at once (trigger); the Rule B queue takes asked and focus-country universities first, 2 a run (`batch.intake_rule_b_qualify` 1 → 2); intake-dates-apply takes every newly approved university's first round first, AU first, and reports examined / produced / held by reason per university.
- 3 Dec 2026 (s1556): calendar search tries a second wording once (Firecrawl setting `calendar_search_query_second`), then holds as "no published calendar" until `calendar.no_published_revisit_days`.
- 3 Dec 2026 (s1557): chain on completion. A course page read runs that course's page admission, intake dates and fee reader request at once (settings `chain.*`); the scheduled jobs stay as the sweep. `security.time_to_admit_v1` measures each stage.
- 3 Dec 2026 09:45 (runtime, existing route): page re-capture of 1,050 AU universities through the university re-read route; UTS, Swinburne and Newcastle held "needs audience recipe".
