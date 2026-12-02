# Review: Intakes Absence Ladder, Step 1 v1 (calendar-read queue)

- **Date:** 2 Dec 2026, 12:53 AEDT
- **Reviewer:** Claude (S1-RM-Design, the exact intake dates domain owner)
- **Brief reviewed:** "AGENT EXECUTION BRIEF — Intakes Absence Ladder, Step 1 (queue + classifier)"
- **Method:** read-only SQL against production (`fxcwkweaxjtknorudmwp`); nothing written
- **Outcome:** v1 superseded by v2 and then v3 (see `2026-12-02-step1-v3-vertical-slice-brief.md`)

## Verdict

Step 1 was safe to apply, but it would not move any intakes into the catalogue. The ladder it starts (calendar reads, then resetting the skipped rows) aims at the wrong missing piece for most of the backlog.

## Why it would not fix the backlog

**1. Most of the calendar-read work was already done.** Both queued classes were treated as needing a calendar read. Live data:

| Class | Courses | Providers | Calendar already read? |
|---|---|---|---|
| Data elsewhere, calendar already read | 5,166 | 132 | Yes: dated or read by AI |
| Data elsewhere, never read | 1,256 | 172 | No |
| Source unread | 4,190 | 678 | No |
| True absence (not queued) | 932 | 67 | Read, found no dates |

ANU, the top of the queue (354 courses), already has its main teaching calendar read.

**2. A calendar gives term dates, not which terms a course runs in.** The calendar engine (`pipeline.course_intake_dates`) fills an intake only when the course page names a period, such as "Semester 1". Its largest skip reason was "the course page names no study period of the calendar" (2,566 courses, 53 providers). A course whose page "does not state it" has no period to match. The provider-policy readers, the only route that works without a named period, had filled about 20 courses in total.

**3. Step 4's reset to `waiting` would repeat the same skip.** The worker would read the same unchanged course page. The skip reason "the same page copy was read for this before and did not state it" already exists.

**4. The source-unread tail is mostly small providers.** 678 providers averaging about 6 courses. Standing rules: no Firecrawl credits on small Australian providers; providers with 1 to 4 courses are CRICOS-only.

**5. It is about a third of the problem.** About 21,600 courses carry an intakes skip of some kind; 30,920 of 44,826 courses have no active intake. Other large reasons: wrong or unproven course page (about 4,600 courses), "names no start month" (2,318), "no allowed source" (5,011).

## Defects in the brief

| # | Issue | Effect | Fix |
|---|---|---|---|
| 1 | The Task 3 view counts rows, not courses (14,390 rows for 11,544 courses over 210 jobs) | Sanity check fails; the agent stops | `count(DISTINCT course_id)` |
| 2 | Plain `CREATE TABLE`, `CREATE INDEX`, `CREATE FUNCTION`, `CREATE VIEW` | Breaks its own idempotency rule | `IF NOT EXISTS` / `OR REPLACE` |
| 3 | Direct `apply_migration` | Breaks the repo-first rule (19 Nov) and the S1-Build single-writer rule (1 Dec) | Pilot PR, merged-main CI |
| 4 | `SECURITY DEFINER` with default `EXECUTE`; view without `security_invoker` | Security advisor findings | `REVOKE EXECUTE ... FROM PUBLIC, anon, authenticated`; `WITH (security_invoker = true)` |
| 5 | Includes 271 courses that already have active intakes, and 699 with another intakes row that is not a skip | Inflated priorities | Exclude courses that already have an active intake |
| 6 | Classifier ignores the calendar read's state | Misclassified providers | Check the state, not just whether a row exists |
| 7 | Priority is a raw course count | Ignores Boost tier and international spend rules | Weight by tier or filter |
| 8 | Rollback names the view without its schema | Wrong object or failure | `pipeline.intakes_absence_classes` |

## Recommended direction (taken up in v2 and v3)

Find where each provider publishes its course offering pattern (apply or international tab, admissions page, handbook, admission centre), widen the provider-policy rule for blanket statements, use admission centres for undergraduate courses, and replace the blind reset with release on new evidence.
