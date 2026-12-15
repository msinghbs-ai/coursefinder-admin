# S2-Fee re-test at Pilot #2266 head 0a7e76cd74fe40baa3c6ff16ebb6268fb537869b

Run 15 Dec 2026 with Node 22, using the same invented-text tests (`UQC-FEE-YEAR-GROUP-TEST.mts`, `ENGINE-ROUTE-YEAR-GUARD-TEST.mts`) against `supabase/functions/coverage-sweep/ondemand.ts` at this head. No SQL, no live data.

| Test | At 42681a4b0 | At 0a7e76cd7 |
|---|---|---|
| UQ College year group C1–C7 (route A, `readFields`) | 7/7 | **7/7** |
| E1, route C (`readFee`): "2026 and {year}" heading, no year group | 40,000 written as 2027 (route A holds it as ambiguous) | **unchanged: 40,000 as 2027** (route A still holds it as `pattern_year_ambiguous`) |
| E2, route C: pattern printing 2026 on a page printing 2026 and 2027 | **2026 amount written as 2027** | **closed: `readFee` returns null** (`readFeeDetail` now refuses `pattern_year_not_target`) |

## Why E1 still diverges

At this head, `readFeeDetail` (lines 278–300) refuses a value whose year is not the target, or whose nearest printed year is another year. The ambiguity hold, however, is still applied only in `readFields` (`feeAmbiguous`).

For a pattern naming two years without a year group:
- `patternYearInfo` returns `year: null, ambiguous: true`, so `valueYear` is null and `notTarget` is false;
- the nearest year is the target, so the value passes `readFeeDetail`;
- the on-demand engine (`index.ts` 4774/4794/4808) then writes it with the run's year.

## Severity

For UQ College's actual layout, one amount under a heading printing both years, the value is right for 2027. The gap is a rule gap, not a wrong value: route C writes what route A holds until configuration names the year.

## Smallest fix (S1-Build)

In `readFeeDetail`, return a held status when `pyi.ambiguous` is true and there is no named year group. That puts the ambiguity hold beside the not-target and association checks, so every route inherits it.

Acceptance:
- E1 is held on route C.
- UQ College C2 (the year-group version) still reads 2027 on both routes.
- Q1–Q11 and S2-Reader's 13 cases are unchanged.

## Addendum: head 366e81b5843b42040f37d1890769b2a7b505a740 (S1-Build #2662, year-columns patch)

Same tests; `ondemand.ts` md5 `83f97c2d67048050828d9538ffad60ed`.

| Test | Result |
|---|---|
| UQ College C1–C7 | **6/7.** C2 (year group, one amount under a heading printing both years) returns `year_not_associated`, so it is not read. This is S1-Build's recorded trade-off T1 |
| E1, route C | **Refused** (closed) |
| E2, route C | **Refused** (closed) |
