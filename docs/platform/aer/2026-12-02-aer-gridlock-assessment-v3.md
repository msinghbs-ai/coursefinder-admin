# AER Gridlock Assessment — v3

**Date:** 2026-12-02
**Project:** StudySearch / CourseFinder — Supabase `fxcwkweaxjtknorudmwp`
**Supersedes:** `StudySearch-AER-Gridlock-Assessment-v2-2026-12-02.md` (the baseline is kept; the causes and priorities are replaced)
**Basis:** v2, two Agent 2 reviews, two Kimi reviews and a round-three reconciliation. Every figure was re-derived read-only (`begin read only … rollback`, SELECT only).
**Snapshot:** **2 Dec 2026, 15:45 AEDT** (04:45 UTC) unless a table says otherwise.
**Actions taken when written:** None. No AER decisions, re-reads, paid searches, migrations or database writes.
**Lodged:** 2 Dec 2026 by S1-Build (Platform Admin prompt 16:26 AEDT). Priorities 1, 4 and 6 are delivered by Pilot spec `s1536` (migration `20261211010000`); see "Delivery status (s1536)" at the end. Priority 5 is held until S2-Build's reader fix lands.

## Executive Summary

The AER review queue holds **1,102 items**: 1,007 course reads and 95 provider matrix reads. The scheduler is idle because it only reads new or changed pages, and there are none. The queue isn't moving because of what is already in it, not because nothing new is arriving.

Three things hold most of the queue:

1. **Courses that already have entry requirements (815 items).** The machine stops as soon as a course has active rows, because replacing them is a person's decision. These 815 split into three different cases, and each needs different handling.
2. **Reads where every row fails a row rule (143 course + 29 matrix items).** These need reader fixes.
3. **Reads where the replacement attempt failed its own checks.** Mostly the corrected read drops a printed requirement.

v2's first two levers (a "broken discovery handoff" and "shared-page identity drains the queue") don't hold. Discovery found course pages, not entry-requirement pages. The 5,853 unresolved-identity courses have never been read, so they're a coverage gap and not part of this queue.

The admission bar stays at 0.8 confidence, an 8-character quote and zero false positives. Automatic machine replacement stays deferred. No bulk decisions and no new discovery spend are authorised.

## Business Objectives

- Clear the AER review queue at the current admission bar, without lowering quality.
- Send each held item to the right owner: engineering, the reader, a person, or a spend decision.
- Stop silent stalls by making idle queues visible.
- Keep a single consistent basis for every figure, so reviews stop contradicting each other.

## Corrections Carried From the Review Rounds

| Earlier position | v3 position |
|---|---|
| v1: Layer 4 backlog blocks the scheduler | The scheduler idles because there are no new or changed pages (v2, confirmed) |
| v1: 42% machine-decline rate | **25.8%** on the latest decision per distinct item (3,444 / 13,349); 26.8% were ever declined |
| v2: 940 providers lost after discovery | Not a handoff fault. 929 of the 940 had zero entry-page suggestions. The source inventory table (8 rows, idle since 3 Nov) isn't the live attach path |
| v2: Shared-page identity drains the queue | No. The pending queue has 0 items whose latest decision is `gate_incomplete`. Identity work is coverage work |
| v2: Allow automatic replacement of active rows | Deferred. The active-rows check runs **before** the page, identity, row and completeness checks, so these items have never been tested against them |
| Agent 2: the 815 never enter the replacement path | 423 reached it and were refused; 74 completed it; 318 are unlinked |
| Agent 2: refusal reasons 19 / 4 | **68 / 10** (counted per reason; one refusal can cite several reasons) |
| Agent 2: D-A1 policy decision needed | No. **AER title identity** is already live and guarded |

## Current Position

### Queue

| Measure | Value | Basis |
|---|---:|---|
| Pending course reads | 1,007 | `status = 'pending'`, `course_entry_first_read` |
| Pending matrix reads | 95 | `status = 'pending'`, `entry_matrix_first_run` |
| **Total AER queue** | **1,102** | |
| Courses with active entry requirements | 11,198 | Distinct `course_id`, active rows |
| Courses with unresolved identity, never read | 5,853 | `aer_course_outcomes`; none has a review item |
| Providers with an open "no source" finding | 1,271 | `aer_gap_findings` |

### Why pending course reads are held

Basis: the latest machine row per `review_item_id`, ordered by `created_at` then `id`.

| Latest machine decision | Items | Share of course reads | Share of total queue |
|---|---:|---:|---:|
| Course already has active entry requirements (`active_rows_exist`) | 815 | 80.9% | 74.0% |
| Every row fails a row rule (`all_rows_held`) | 143 | 14.2% | 13.0% |
| No stored page bound (`no_bound_page`) | 37 | 3.7% | 3.4% |
| Page not proven to be this course's (`identity_not_admitted`) | 12 | 1.2% | 1.1% |

### The 815 courses that already have entry requirements

| Case | Items | What it means | Handling |
|---|---:|---|---|
| Replacement refused | 423 | A corrected read was tried and failed its checks | Reader and completeness fixes |
| Replacement completed | 74 | A new read exists and is waiting for a person | Individual review in Layer 4 |
| No replacement link | 318 | No replacement request was ever raised | Investigate the routing |

Refusal reasons across the 423. These are **overlapping counts and must not be added together**:

| Reason given in the refusal | Items |
|---|---:|
| Corrected read drops a printed requirement | 347 |
| Domestic rows stored for everyone (audience scoping) | 68 |
| E13 row limit | 35 |
| No proven course page | 15 |
| Rows that aren't entry requirements | 10 |
| Page proof doesn't admit entry requirements | 2 |

### Pending matrix reads

Basis: the latest row per pending item in `aer_matrix_machine_admissions`. Separately, the escalation text shows 43 items with a partial-admission flag; treat that as a description, not this split.

| Latest matrix decision | Items |
|---|---:|
| Admitted in part, rest still pending | 31 |
| Every row fails a row rule | 29 |
| Completeness gate | 18 |
| Stored copy out of date | 11 |
| Shared host | 3 |
| No rows | 1 |
| Earlier rejection | 1 |
| No machine decision | 1 |

### Scheduler (run 749, 15:13 AEDT)

| Measure | Value |
|---|---:|
| Pages checked | 0 |
| Pages unchanged | 500 |
| E13 recovery candidates | 31 |
| E13 recovery room | 38 |
| E13 recovery requests made | **0** |

E13 recovery has candidates and room, yet makes no requests every hour. The cause hasn't been confirmed.

### Replacement requests

There are 113 requests still marked `requested`, raised between 11 and 27 Nov. The old items for 111 of them are already replaced; 2 are still pending. The D-R2 guard (trigger `aer_read_supersessions_guard`) blocks deletion and allows each record to move only once, from `requested` to `superseded` or `refused`.

## AER Title Identity

AER title identity (formerly D-A1) is **retained**. It is live: `aer.title_identity_on = 1`, it covers exact title, title + level, degree name and adapter title, and it applies to AU and NZ. A title match only counts when the page is on the provider's own verified site, isn't a shared host, isn't used by another provider, matches uniquely, and has a provable study level. A domain check alone can't replace it, because one provider domain carries many courses. Matching on a title is also the main route for countries with no register course code (CA, UK and later).

### Courses with active entry requirements that rely on a title match (snapshot 15:45 AEDT)

| Group | Courses | Handling |
|---|---:|---|
| Pass the current AER title identity check | 1,284 | No action |
| Fail the title check but pass the **AER sibling page identity** check (approved 26 Nov 2026) | 285 | No action. Already proven by an approved route |
| Fail both checks | **84** (NZ 78, AU 6) | Revalidate individually. **No automatic withdrawal** |
| **Total** | **1,653** | Only 2 are currently published |

The round-three reconciliation put the revalidation group at 369. 285 of those pass the approved sibling check, so the real individual set is **84**. 77 of the NZ courses came from an older job on 29–30 Oct, before the guarded check existed.

### Unresolved-identity courses with a title basis (not yet read)

| Title check result | Courses |
|---|---:|
| Title doesn't match the page heading | 718 |
| No bound page | 193 |
| Page bound to another course | 178 |
| Study level not provable, mismatched or missing | 140 |
| Ambiguous match | 110 |
| Not the provider's own site, a shared host, or a cross-provider page | 82 |
| Generic title | 1 |
| **Passes now (outcome record out of date)** | **35** |
| **Total** | **1,457** |

Passing the identity check is not admission. The source, evidence, row and completeness gates still apply.

## Discovery and Source Coverage

The 940 open "no source" providers whose latest discovery result was "course pages found" break down as:

| Group | Providers | Handling |
|---|---:|---|
| Nothing stored to read | 501 | Needs a new paid page search; separate spend decision |
| Course pages stored but not confirmed for entry requirements | 430 | Correct the out-of-date "Platform Admin decision" wording; AER title identity already applies |
| Weak page only | 9 | Fold into the 430 |

614 of the 940 already have admitted courses (4,509 courses).

## Priorities

| # | Action | Scale | Owner / control |
|---:|---|---|---|
| 1 | Investigate the 318 unlinked `active_rows_exist` items and find out why E13 recovery reports 31 candidates with room available but makes no requests | 318 items; E13 recovery path | Read-only investigation, then S1-Build if a routing defect is confirmed |
| 2 | Reader and completeness fixes, each with its own regression tests and acceptance criteria: dropped printed requirements, E13 truncation, audience scoping, rows that aren't entry requirements, course `all_rows_held`, matrix `all_rows_held` | Overlapping reasons across 423 refused; 143 course + 29 matrix | S2-Build; built into the reader the same way Boost learnings are |
| 3 | Review completed replacements one by one, with the old read, new read and evidence shown together | 74 new reads | Platform Admin or authorised operators in Layer 4 |
| 4 | **AER title identity:** (a) re-evaluate the 35 unresolved courses that now pass, through the authorised job; (b) keep the guarded route for the 1,653 courses with active rows and revalidate the 84 that fail both checks individually, with no automatic withdrawal; (c) replace the out-of-date "D-A1 / Platform Admin decision" wording on the 430 findings | 35 courses · 84 courses · 430 findings | S1-Build through existing authorised paths |
| 5 | Heading-scoped identity for pages whose title doesn't match | 718 courses | S1-Build (coverage work) |
| 6 | Reconcile stale replacement requests one by one through the D-R2 guard; add alerts for request age and for E13 recovery making no requests | 113 records | S1-Build; history preserved |
| 7 | Decide whether to fund new page searches | 501 providers | Platform Admin spend decision |
| — | Automatic machine replacement of active rows | Not measured as otherwise admissible | Deferred; reassess after priorities 1–2 |

## In Scope

- Diagnosis and routing of the current 1,102-item AER queue.
- Reader quality fixes for the refusal and row-rule causes above.
- Identity revalidation and clean-up of out-of-date findings, through existing authorised paths.
- Alerts for silent queues.

## Out of Scope

- Lowering the admission bar or changing its thresholds.
- Automatic machine replacement of active entry requirements.
- Bulk approval or withdrawal of AER items.
- New paid discovery, which needs its own spend decision.
- Publishing courses. Formal publication stays inactive (7 Nov 2026).

## Assumptions

- The figures are a point-in-time snapshot. The scheduler runs hourly and outcomes rebuild during the day, so small movements between checks are expected.
- The existing authorised jobs and Layer 4 controls can carry priorities 3, 4 and 6 without new tooling.
- The D-R2 guard and the AER title identity and sibling page identity checks behave as their live definitions show.

## Risks

| Risk | Impact | Mitigation |
|---|---|---|
| A routing fix for the 318 exposes further gate failures | These items haven't been tested against the later gates yet | Expect a new held-reason split after the fix, not 318 admissions |
| Reader fixes change outputs for already-admitted courses | Possible regressions | Separate regression tests per reason; zero-regression bar unchanged |
| Revalidating the 84 removes entry requirements consumers rely on | Data gaps | No automatic withdrawal; individual review; only 2 of the 1,653 are published |
| The E13 recovery stall hides a wider scheduler fault | Further silent stalls | Priority 1 investigation plus an alert |
| Out-of-date finding wording triggers repeat decision requests | Wasted Platform Admin time | Priority 4(c) |

## Naming

New findings, documentation and decision reasons use plain names. Historical records keep the old IDs as aliases, and no new coded IDs are introduced.

| Plain name | Historical alias |
|---|---|
| AER title identity | D-A1 |
| AER read supersession | D-R2 |
| AER provider source identity | — (separate source-ownership control) |
| **AER sibling page identity** (recommended addition) | Platform Admin approval, 26 Nov 2026 06:57 AEDT |

AER sibling page identity is added because 285 admitted courses depend on it and it's a separate approved control.

## Reporting Rules

These rules are enforced in the platform by `security.aer_gridlock_report_v1()` (read through `public.admin_aer_gridlock_report_v1()`, Pipeline Operator and above), from s1536.

- Use `status = 'pending'` for the current queue.
- Use the latest machine row per `review_item_id`, ordered by `created_at` then `id`, for current decisions.
- Use `count(DISTINCT course_id)` for course counts.
- Keep the course and matrix machine-decision tables separate.
- Label reason counts as overlapping; never put a refusal only under the first reason it matches.
- Keep requested, refused and completed replacements distinct from an admitted value.
- Don't treat passing an identity check, an outcome rebuild or a queued job as admission consumers can see.
- Put an AEDT snapshot time beside every figures table.

## Notes

- Earlier documents in this thread: v1 and v2 assessments; Agent 2 reviews (`aer-gridlock-v2-review-2026-12-02.md`, `GL-AER-Agent-2-Response-to-Kimi-2026-12-02.md`); Kimi assessment and response; title identity investigation (`aer-title-identity-investigation-2026-12-02.md`).

## Delivery status (s1536)

Investigation snapshot **2 Dec 2026, 16:27–16:45 AEDT** (read-only); release figures are in `docs/CURRENT-STATE.md` and `docs/platform/STUDYSEARCH-EXECUTION-REGISTER.md`.

| Priority | Finding | Delivered |
|---|---|---|
| 1 — the 318 unlinked items | 149 are eligible for a corrected read, but their university is not in `aer.e13_recover_providers`, a list of 161 ids written once on 13 Nov although its recorded reason is "every provider with a held course read". 98 have a manual lock on the course URL; 61 wait for a person (course identity); 5 are complete and wait for review; 3 need a person to decide rows; 2 have no stored copy. | `aer.e13_recover_every_provider` = 1; every one of the 318 routed with its reason (`pipeline.aer_replacement_routes`); unlinked without a route = 0 |
| 1 — E13 run 749 (31 candidates, room 38, 0 asked) | Not a fault: all 31 are refused by the recovery rule (15 manual lock on the course URL, 16 waiting for a person). The refusals were not recorded, so the run looked silent. | Each run now returns its refusal reasons with counts (`held`), the bound that stopped it and `silent` |
| 4a — the 35 | The outcome register checked only `coverage_identity_allowed`. 30 are at hidden providers and 3 at providers that are not AER-eligible; 2 were read by the deterministic reader (`not_admitted`). | The register accepts AER title identity; the hourly outcome job re-evaluates them. Reading stays governed by provider eligibility (not changed) |
| 4b — the 84 | 86 at 16:42 AEDT (NZ 80, AU 6) | Listed one by one in `pipeline.aer_identity_revalidations` for a person; no withdrawal |
| 4c — the 430 | 438 at 16:42 AEDT | Wording replaced in the no-source route and on the open findings; title-identity passes now count as matched |
| 6 — the 113 | All 113 name a corrected read that failed after its last try (HTTP 403 key limit, output truncated, page too long, no answer); the settle step skipped failed reads | Failed reads settle as refused through the D-R2 guard, one record at a time; alerts on the queue watch for request age and silent E13 |

### Live result (2 Dec 2026, 17:55 AEDT; s1536 and s1537)

| Measure (AEDT) | Before | After |
|---|---:|---:|
| Unlinked `active_rows_exist` items with no route (17:32) | 318 | 0 (286 routed, 32 requested) |
| E13 requests in the scheduled run (17:13, run 752) | 0 | 36 |
| Replacement requests still `requested` (17:01) | 113 | 0 |
| Unresolved courses passing AER title identity (17:50) | 35 | 0 (33 excluded by provider policy, 2 failed reads) |
| Title-bound courses failing both checks, for a person (17:03) | 84 | 86 listed, 0 withdrawn |
| Open no_source findings asking for a D-A1 decision (17:42) | 1,271 | 0 |

The no-source routes after s1537 (17:42 AEDT) are `course_pages_read` 578, `nothing_stored` 354, `course_pages_unconfirmed` 323 and `weak_page_only` 16. The "nothing stored" group in the discovery table above (501 of the 940) is therefore smaller than it looked: many of those providers have matched course pages that have already been read. Re-derive the priority 7 spend scope from `nothing_stored` (354 at 17:42).

