# Undated intakes — scope and read-only analysis

| | |
|---|---|
| **Domain owner** | `S1-RM-Design` (exact intake dates and application deadlines) |
| **Engineering, if any** | `S1-Build` |
| **Date** | 2 Dec 2026, 14:00 AEDT |
| **Authority** | Platform Admin, 2 Dec 2026 13:32 AEDT: scope a separate undated-intakes brief, read-only analysis first, starting with the 2,566 month-only courses |
| **Method** | Read-only SQL on `fxcwkweaxjtknorudmwp`, 2 Dec 2026 13:40 to 14:00 AEDT; nothing written, $0 |
| **Status** | Analysis done; one Platform Admin decision and one diagnostic requested (§6) |

## 1. In plain language

26,771 of the 32,596 active intakes (82%) say only a month, such as "February", with no start date. They sit on 11,498 courses at 509 providers. Every one of them is month-only; none is a named period without a date.

The platform may date such an intake only by **Rule B**: the date is the start printed in the provider's own approved calendar, in the same month the course states (charter, 23 Nov 2026, item 4: "A day is never inferred from a month"). The existing nearest-start rule has two paths. The **in-month path is Rule B** and is safe. The **next-start path** takes a start in the following weeks of another month. That puts a date in a month the provider did not state, so it stays off.

The safe rule will not date most of these intakes on its own. Most of the gap is missing or undecided calendars, not the rule.

## 2. The 2,566 "names no study period of the calendar" courses

| Check | Result |
|---|---|
| Courses / providers | 2,566 / 53 |
| Undated active intakes on them | 5,225 |
| Already have an active intake | all 2,566 (so they are not missing intakes) |
| In the 11,544 missing-intakes target | 93 |
| Stated months | Feb 1,207; Jul 1,200; Mar 623; Sep 617; Jan 325; Jun 269; Aug 259; May 233; Oct 197; Nov 154; Apr 81; Dec 60 |

The skip means the course page names a month but no calendar period, and Rule B is not switched on for the provider, so the calendar-v3 named-period rule had nothing to match.

## 3. Can the calendar date them? (calendar-only approximation)

For each undated intake: the stated month; the target year (the intake's own year if 2026 or later, otherwise the next occurrence of that month); and the starts printed in the provider's approved `intake_calendar` policies.

| Bucket | 2,566 cohort (intakes / courses / providers) | All other undated (intakes / courses / providers) | Intakes, total |
|---|---|---|---:|
| a. Exactly one main-teaching start in the stated month (Rule B candidate) | 1,659 / 1,017 / 21 | 1,826 / 1,207 / 36 | 3,485 |
| b. Two or more main-teaching starts in the month (ambiguous, refused) | 92 / 88 / 5 | 76 / 73 / 7 | 168 |
| c. Only a short-session or other non-main calendar start | 11 / 10 / 2 | 343 / 330 / 7 | 354 |
| d. Calendar for the target year not published yet | 533 / 261 / 8 | 1,487 / 855 / 15 | 2,020 |
| e. Research degree (held by rule) | 440 / 236 / 15 | 987 / 528 / 55 | 1,427 |
| f. No approved calendar with printed starts | 1,869 / 817 / 20 | 15,136 / 5,313 / 445 | 17,005 |
| g. Calendar has no start in the stated month | 621 / 477 / 21 | 1,691 / 1,348 / 39 | 2,312 |
| **Total** | **5,225** | **21,546** | **26,771** |

This is an upper bound. The live planner applies more checks: course-page applicability, the hold levels, rolling or flexible wording, campus and calendar scope, and course-level exceptions.

### What the live planner says

`security.intake_rule_b_qualify_one_v1` trial-runs the real planner for one provider with Rule B on, then rolls back. Live results:

| Status | Providers | Meaning |
|---|---:|---|
| `qualified` | 3 | Otago Polytechnic, Southern Cross University, Conestoga College: **115 datable rows**, but not yet on `intake_dates.nearest_start_providers` |
| `listed` | 15 | Rule B on (approved 23 Nov) |
| `held` | 68 | Fewer than 5 datable rows (60 of them 0) |

Four large providers carry 1,167 of the cohort's bucket-a intakes but date at most 1 row in the trial: UTS (410 intakes, trial 1 row), Adelaide University (395, 0), Flinders (200, 0) and Murdoch (162, 0). Either a planner check correctly refuses them (for example the calendar scope, or a course-page wording check) or it is a false negative. That has to be explained before any rule changes.

The nearest-start shadow (`pipeline.intake_nearest_start_shadow`) is stale (10 Nov, 57 providers). Of the cohort it covered: 289 would fill in-month, 15 next-start (unsafe), 405 ambiguous, 2,434 no start.

## 4. Calendar position of the providers with undated intakes

| Calendar position | Providers | Undated intakes | Courses |
|---|---:|---:|---:|
| Approved calendar policy | 85 | 12,366 | 6,507 |
| Calendar proposal waiting for a Platform Admin decision (oldest 23 Oct) | 36 | 2,936 | 1,094 |
| Proposals found no values or were rejected | 31 | 3,277 | 1,496 |
| No calendar source at all | 357 | 8,192 | 2,401 |

Largest tier 0 and 1 providers without an approved calendar: Australia Institute of Business and Technology (350 intakes), Alphacrucis College (175), TAFE International Western Australia (155), Pacific College of Technology (148), SAE University College (132), Manukau Institute of Technology and Unitec (100, no calendar source).

## 5. Answer: can the existing nearest-start rule safely date them?

| Path | Safe? | Why |
|---|---|---|
| In-month (Rule B) | **Yes** | The date is printed in the provider's approved main-teaching calendar, in the stated month and year. It refuses ambiguous months, research and hold levels, rolling wording, and course-level exceptions. It is turned on per provider only after a rolled-back qualification and the Platform Admin's approval |
| Next-start | **No** | It moves the intake into another month. Keep it off |

**Scale today:** 115 rows are ready now (the 3 qualified providers). Up to about 3,485 more look datable from the calendars, but the live planner refuses most of them for reasons not yet explained. The larger levers are calendars: 2,936 intakes wait on calendar decisions, about 17,000 have no approved calendar with printed starts, and 2,020 wait for next year's calendar.

**Governance gap to note:** the charter says Rule B is global and permanent, but the live planner applies it only to providers on `intake_dates.nearest_start_providers` (15 listed, 3 qualified, 68 held). Either "global" means "allowed everywhere after qualification", which is how it runs, or the list should go. The decision is the Platform Admin's; recorded here, nothing changed.

## 6. Proposed plan

| Phase | Owner | Cost | What |
|---|---|---|---|
| 0. Diagnose the four large providers | S1-RM-Design (read-only); S1-Build if a trial breakdown must be stored | $0 | Per intake, name the planner check that refuses UTS, Adelaide, Flinders and Murdoch. Refresh the nearest-start shadow by a governed Run now (diagnostic table only, no canonical write) |
| 1. Approve Rule B for the 3 qualified providers | Platform Admin | $0 | Existing control (`public.admin_intake_rule_b_approve_v1`, with a reason): 115 dates |
| 2. Decide the 36 waiting calendar proposals | Platform Admin | $0 | Existing Provider policies screen: up to 2,936 intakes become datable under the existing rules |
| 3. Fix any false negative found in Phase 0 | S1-Build | $0 | Planner fix with regression tests, then re-qualify; never by widening to next-start |
| 4. Acquire calendars | S1-RM-Design (sources), existing calendar reader | Within the Tier 2 micro-budget | Tier 0 and 1 providers first (§4 list); tier 2 and 3 by $0 reads only |
| 5. Next-year calendars | Existing revisit | $0 | 2,020 intakes re-tried when the target-year calendar is published |

**Acceptance per phase:** dated rows admitted through the existing planner with decision rows, consumer read-back (Website and Zoho v3), manual locks unchanged (7,588), no date set from a month.

## 7. Decisions requested from the Platform Admin

1. Approve Rule B for Otago Polytechnic, Southern Cross University and Conestoga College (115 dates).
2. Work through the 36 waiting calendar proposals (oldest 23 Oct).
3. Note the Rule B "global" versus per-provider list gap (§5) and say which reading stands.
