# Review: Intakes Step 1 v2 (evidence-location queue and absence classifier)

- **Date:** 2 Dec 2026, 13:10 AEDT
- **Reviewer:** Claude (S1-RM-Design, the exact intake dates domain owner)
- **Brief reviewed:** "Step 1 v2 — Intakes: Evidence-Location Queue and Absence Classifier"
- **Method:** read-only SQL against production; nothing written
- **Outcome:** all 11 defects and the recommendations accepted by the Platform Admin (2 Dec 2026, 13:32 AEDT); v3 written (`2026-12-02-step1-v3-vertical-slice-brief.md`)

## Verdict

Not ready to execute. v2 fixed v1's process problems (repo-first, revokes, invoker view, distinct counts) but added defects that would stop the migration applying, changed the classifier's results, and still produced zero admitted intakes: a queue with nothing feeding it and nothing working through it.

## 1. Mis-scoped cohort: the 2,566 courses are a dating problem

| Check | Result |
|---|---|
| Of the 2,566 "names no study period of the calendar" courses, how many already have an active intake | All 2,566 |
| How many of those intakes have no start date | All 2,566 |
| How many are in the 11,544 missing-intakes target | 93 |

They already have a month-labelled intake with no date. That belongs to undated intakes (26,771 of 32,596 active intakes, 82%), not to absence. Scoped separately in `2026-12-02-undated-intakes-scope.md`.

## 2. Defects that block the migration

| # | Defect | Live fact | Fix |
|---|---|---|---|
| 1 | FK to `catalogue.providers(provider_id)` | Column is `id` | `REFERENCES catalogue.providers(id)` |
| 2 | Partial index uses `now()` | Index predicates must be `IMMUTABLE`; `CREATE INDEX` fails | `(priority DESC, next_eligible_at, provider_id) WHERE state = 'queued'` |
| 3 | Placeholder `<policy_blocks_this_provider>` | Will not compile | Policy check in seeding (`state = 'blocked'`) |
| 4 | View uses `c.course_id`, `i.is_active`, `d.skip_reason` | Live: `courses.id`, `course_intakes.status = 'active'`, `course_intake_dates.reason` | Rebuild the view |
| 5 | View built on `course_intake_dates` | The target lives in `field_enrich_items`; G1 cannot reconcile | Build on `field_enrich_items` |

## 3. Classifier logic

| # | Defect | Live fact | Effect |
|---|---|---|---|
| 6 | `SELECT state INTO` reads one row | Up to 10 calendar rows per provider; 45 providers mixed | Arbitrary row; unstable class |
| 7 | `dated_by_parser` not handled | 24 providers | Falls to `unclassified` |
| 8 | `no_dates` mapped to `provider_data_elsewhere` | All 67 true-absence providers are `no_dates` | `true_absence` unreachable |
| 9 | Sibling-intakes test removed; G2 still expects 6,422 / 304 | That figure came from the sibling test | G2 cannot reconcile |
| 10 | `extraction_refinement` never returned | — | Dead class |
| 11 | `search_path = pg_catalog, pipeline, catalogue`; volatility not declared | House style `''`; read-only function | Convention break and search-path risk; mark `STABLE` |

## 4. Execution gaps

- Expired leases never become claimable again (claim reads only `queued`): needs a reaper and an attempts cap.
- Seeding outside the migration breaks the repo-first rule for seed data.
- G1 expects 11,544 while the view excludes the 271 filled courses: every gate needs before and after figures.
- "699 non-skip decision rows" are `field_enrich_items` rows (570 failed, 167 filled), not decision-log rows. Only filled rows are an exclusion.
- With `EXECUTE` revoked from `authenticated`, an invoker view calling the function errors for signed-in users: the Admin UI needs a governed RPC.
- A stored priority goes stale (Boost tier is computed when read).
- No producer or consumer: fails the release acceptance rule (production outcome within 5 to 10 minutes).

## 5. Recommendation (accepted)

Step 1 becomes a vertical slice: corrected queue and classifier, an evidence-location probe for 15 pilot providers, one extractor for the commonest location type through the normal admission gates, and acceptance on real admitted intakes visible in the Admin UI. Undated intakes get their own brief.
