# v7.4.1 fee field map: annual versus total, period, currency, year and audience

PC-V74-PARALLEL-01 · S2-Fee · 15 Dec 2026. A read-only trace of Pilot PR #2266 head `42681a4b0e31af14c5a586dff857092ec2f71b3d`, which contains `main` `c0267ba15` plus slot 1. No SQL, no live data. "Live" below means what the checked-in migrations would make live; confirming the live bodies is S1-Build's job.

## 1. The three write routes for one international fee

| | A. D74 verified page read (governed) | B. Fee schedule (governed brain) | C. On-demand engine run (`coverage-sweep` mode `ondemand_engine`, s1569) |
|---|---|---|---|
| Read | `ondemand.ts` `readFields` (lines 546–591): scoped or international-section read, then `patternYearInfo` (156–169) | `fee-schedule-etl` dry run on the retained copy; `scheduleRules` (155–175) | `index.ts` 4774/4794: `readFeeScoped` → `readFee` (`ondemand.ts` 246–251) |
| Amount | `readFeeDetail` (252–276): named `amount` group or first capture; 1,000–500,000; a range is refused | one amount per CRICOS; ranges and codes with differing amounts skipped | as A, but without the year rule (see section 3) |
| Year | the year of the value actually matched: year group, or exactly one year named by the pattern; two years = `pattern_year_ambiguous`; another year = `pattern_year_not_target` (s1959 F). D74 proof (`d74-proof.ts` 193–228): `target_year` needs `fee.year = year` **and** a year source; a quote printing only another year never proves it | the registration's `fee_year`; retained year context must print "international", "tuition/fee" and the year (s1733 lines 17–21) | **the run's `fee_year`** (`index.ts` 4808), whatever the pattern or quote prints |
| Period and basis | `m.fee.period`, or the fee's own label (`period_by_label`, 578–583; no label = `no_period`). Proof: `basisFamily` (170–175); annual family needs `fees.basis_rx` on the quote or period quote; any other period must be in `fees.allowed_periods` and proved by `fees.period_patterns` | the registration's `fee_period`; **PR-A A5 (20261214011100)**: kept as printed, basis = printed period, no division by `periods_per_year`. Registration row must still have `basis in ('annual','indicative_annual')` (s1733 line 16, not changed by A5) | `lp.period` or `m.fee.period` or `year` (`index.ts` 4807); `security.fee_annualise_v1` (A5): `year`/`annual` → `annual`, `first_year` → `indicative_annual`, `total`/`course` → `total`, any other word → itself; **never converted** |
| Currency | `aud_value`: `fees.aud_rx` + the amount form on the quote; `fees.foreign_rx` refuses | `AUD` rows only | `currency_code: "AUD"` set by the engine (`index.ts` 4808–4809); no quote currency check on this route |
| Audience | `international_view` (page view, html_scope or international section); `domestic_view` refuses | registration audience; year context must print "international" | mapping url pattern and view; row written `international` |
| Identity | CRICOS on the page (readFields `cricos_codes`) | CRICOS in the quote, uniquely bound to one active course of the provider | CRICOS on the page must include the course code (4800–4803) |
| Writer | `security.d74_fee_batch_v1` (A5: writes the printed period) | `svc_fee_schedule_apply_verified_v1` → `svc_fee_schedule_apply` (A5: `fee_basis` = printed period) | `svc_ondemand_admit_v1` → `security.native_fee_admit_v1` |

**Answers to the brief:**
- **Annual against total.** Every route keeps a whole-course amount as `total`, never as annual. None converts a per-period or per-unit amount to a year (A5, 9 Dec, retiring D78 and C44). The search card and detail read the basis through `api.website_v2_fee_basis`.
- **Currency.** AUD only. Route A proves it on the quote; routes B and C assume it.
- **Year.** Route A is year-safe at this head. Route B takes the registration's year and proves it from the retained year context. **Route C is not year-safe** (section 3).

## 2. Correction to my 19:39 entry (#2607)

I wrote that the schedule writer "divides by `periods_per_year` only when `fee_period` is not `year` (s1733 lines 61–62)". **That is superseded.** PR-A A5 (`20261214011100_cf247_pra_a4_a5_a11_fees_year_basis_skip.sql`, lines 449–464) rewrites that expression in place to `x.amount printed_amount`, so the printed amount is checked as printed. The writer also records the printed period as the basis (lines 440–448).

The rest of #2607 stands:
- the s1940 wait-window cause;
- the validator gate;
- the `basis in ('annual','indicative_annual')` registration filter, which A5 does not change.

**Consequence for VU (23 E5 keys, declared per semester):** the verified writer selects the registration with `into strict ... r.basis in ('annual','indicative_annual')`.
- **If VU's registration basis is `semester`,** the step raises an error at `schedule_apply` instead of returning a reason, even after the s1940 fix.
- **If it is `annual` with `fee_period = 'semester'`,** the printed per-semester amount is written with basis `semester`, as printed. This is correct.

**E8 field requested from S1-Build:** VU's registration `basis`, `fee_period` and `periods_per_year`.

## 3. Finding: the on-demand engine route bypasses the s1959 F year rule

**First failed transition:** pattern → matched value's year, on route C.

- `index.ts` 4774 and 4794 read with `readFeeScoped` → `readFee`. These return the amount only. `patternYearInfo`, `pattern_year_ambiguous` and `pattern_year_not_target` are applied only inside `readFields`.
- The row is then labelled `fee_year: Number(nx.fee_year)` (4808).
- `security.native_fee_admit_v1` (latest s1604) checks no quote year.

**Reproduction** (`ENGINE-ROUTE-YEAR-GUARD-TEST.mts`, invented text, Node 22 against `ondemand.ts` at `42681a4b0`):

| Case | `readFields` (route A) | `readFee` (route C) | Route C row |
|---|---|---|---|
| E1 UQ College-shaped "2026 and {year}" heading, no year group | `pattern_year_ambiguous` | 40,000 | fee_year 2027 |
| E2 pattern printing 2026 only; page prints 2026 A$40,000 and 2027 A$42,000 | `pattern_year_not_target` | **40,000 (the 2026 figure)** | **fee_year 2027** |

E2 is the 13 Dec 22:19 rule broken: a 2026 amount relabelled 2027.

**Where it applies:** any `security.ondemand_run_start_v1` run (governed start: a qualified mapping, a capability certificate and a credit cap) on a provider whose fee pattern names a year other than the target, or two years.

**Not shown here:** whether any run has started since #2266's year rule was written, or will start before it deploys. S1-Build can read that from `pipeline.ondemand_runs`.

**Smallest fix (S1-Build; generic; belongs with #2266 F, or as its own approved engine PR):**
- In the `ondemand_engine` loop, take the fee from `readFields(...)` (or call `patternYearInfo`, and refuse when it is ambiguous or names another year), and label the row with the matched year.
- `held:pattern_year_ambiguous` and `held:pattern_year_not_target` become two new tally reasons.
- No configuration value goes in code.

**Acceptance:**
- E1 and E2 are held on route C.
- QA's Q1–Q6 and S2-Reader's 13 cases still pass.
- A single-year `{year}` pattern still writes on route C (positive control).

**Owner:** S1-Build (engine), with S2-Build-Reader for the shared reader case and S3-Release-QA for acceptance.

## 4. Field map: one fee row and where each value comes from (route A, the governed default)

| `catalogue.course_fees` column | Source | Rule |
|---|---|---|
| `course_id` | course bound to the page; CRICOS printed on it | GOLD2 match order |
| `fee_year` | matched year (year group or the pattern's single year) = target year, and a year source proves it | the year is never inferred from a run, a URL alone or a unit price |
| `amount` | `amount` group or first capture of `patterns.fee` | 1,000–500,000; no range |
| `basis` | `fee_annualise_v1(period)`: `annual`, `indicative_annual`, `total` or the printed period | never converted |
| `currency_code` | `AUD` when `fees.aud_rx` and the amount form match the quote | a foreign currency is refused |
| `audience` | `international` when the international view or section is proven | a domestic view is refused |
| `fee_type` | `provider_current_tuition` | |
| `evidence_id`, quote | stored copy and the matched text | `quote_on_page` must hold |
