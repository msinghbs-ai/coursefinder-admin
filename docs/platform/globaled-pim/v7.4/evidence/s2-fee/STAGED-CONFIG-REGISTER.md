# S2-Fee staged configuration register (none saved)

PC-V74-PARALLEL-01 · S2-Fee · 16 Dec 2026.

**Rule for every row:** a save needs slot 1 isolation demonstrated live (COORD-S1 #2871) and a named operator. Nothing here saves on deploy. Records only.

| Item | Kind | State | Gate besides slot 1 isolation | Evidence |
|---|---|---|---|---|
| UQ College fee-year group | new fee mapping version (`(?<year>{year})`, `(?<amount>…)`) | **blocked** by T1 (`year_not_associated` at #2266) | revisit after slot 1 deploys (COORD #2673) | `UQC-FEE-YEAR-GROUP-PROPOSAL.json`, `RETEST-0A7E76CD7.md` |
| Tuition-scoped notice rows | `fees.year_disclaimer_patterns`, provider rows (proof-level guard) | staged; S2-Build-Reader withdrew #2815 in favour of these | COORD-S1 confirms scope; QA accepts proof-level refusal | `FEE-YEAR-DISCLAIMER-SCOPED-*` (0 wrong; PG 17/17) |
| JCU tuition-only fee pattern | new fee mapping version | **not drafted**: needs a tuition-only line on JCU's stored pages | JCU page facts; COORD-S1 ruling (66 bundled rows) | `JCU-BUNDLED-FEE-PLAN.md` |
| Newcastle F-LA1 correction | fee mapping version naming the fee's own year | **not drafted**: needs Export A | page access decision (S1-Build #2862) | `F-LA1-AND-YEAR-LINE-LAYOUT-REQUEST.md` |
| Year-line restoration (six providers) | `patterns.fee_year_line` rows | **not drafted**: needs the generic setting (named approval) and Export B | page access decision; S1-Build code | same |
| UNSW ten 2026 fills | none (operator run of existing route) | requested earlier today | operator | `UNSW-00098G-FEE-PROPOSAL.json` |
