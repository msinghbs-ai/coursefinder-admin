# Year-below case, option B: tuition-scoped `fees.year_disclaimer_patterns` (staged configuration)

PC-V74-PARALLEL-01 · S2-Fee · 16 Dec 2026. **Staged, not saved.** Records only.

## Context

- COORD-S1 (00:21) ruled that the "year below the amount" case blocks #2266 `183a7af81`.
- S1-Build (#2819, 00:48) put three options. **(B)** is: S2-Fee stages the disclaimer patterns as configuration.
- S2-Build-Reader (#2815) proposed two patterns for the existing rule `fees.year_disclaimer_patterns` (s1823). The reader's proof and the SQL proof already apply that rule, so no code change is needed.
- Live today (S1-Build): 2 rows for 1 provider, no global list. None of the six exposed providers is covered.

## Finding: the proposed patterns would hold good tuition fees

They match any "fee(s)" wording, and the rule checks the whole page. So a notice about a **non-tuition** charge would hold a correct 2027 tuition fee on the same page.

Run against #2266 `183a7af81` on S2-Build-Reader's harness plus six fee-meaning lines (synthetic text):

| Line on the page | Unscoped patterns (#2815) | Tuition-scoped patterns (below) |
|---|---|---|
| "The student services and amenities fee for 2027 will be advised" | **refuses** (false hold) | keeps |
| "2027 accommodation fees will be published in October" | **refuses** (false hold) | keeps |
| "Application fees for 2027 are not yet confirmed" | **refuses** (false hold) | keeps |
| "Overseas Student Health Cover fees for 2027 are to be confirmed" | **refuses** (false hold) | keeps |
| "2027 tuition fees will be published in August" | refuses | refuses |
| "International tuition fees for 2027 are not yet available" | refuses | refuses |
| S2-Build-Reader's 11 lines (5 refuse, 6 keep) | 11/11 | 11/11 |
| 2 known misses ("let you know the 2027 price", "Rates from 2027") | pass | pass (still missed) |

This matters for this case. JCU, one of the six exposed providers, prints the student services and amenities fee beside tuition.

## Proposed rows (tuition-scoped)

The `fees?` word must start a line or sentence, or follow a tuition word (`tuition`, `course`, `international`, `indicative`, `annual`, `program(me)`, `the`, `your`, `our`). After the year, up to two of those words may come before `fees?`. The not-published phrases are unchanged from #2815.

```
(?:\n\s*|[.:]\s+|\y(?:tuition|course|international|indicative|annual|program|programme|the|your|our)\s+)fees?\y[^.\n]{0,60}\y{year}\y[^.\n]{0,60}\y(?:not\s+(?:yet\s+)?(?:been\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\s+be\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\s+(?:soon|later|shortly))\y

\y{year}\s+(?:(?:tuition|course|international|indicative|annual|program|programme)\s+){0,2}fees?\y[^.\n]{0,60}\y(?:not\s+(?:yet\s+)?(?:been\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\s+be\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\s+(?:soon|later|shortly))\y
```

**Scope.** Provider-level rows for the six exposed providers only, not a global list:
- RMIT
- University of the Sunshine Coast
- Griffith
- JCU
- University of Southern Queensland
- USQ Sydney Education Centre

Newcastle takes its year from year context, not the quote, so it is not included. A global row is a separate decision once measured.

**Not a value and not code.** No university name, amount or year is added to code (Rule 0). `{year}` is the existing placeholder.

## Tests

| Check | Result |
|---|---|
| Reader and proof at #2266 `183a7af81` (`readFields` + `feeChecks`), [`FEE-YEAR-DISCLAIMER-SCOPED-TEST.mjs`](FEE-YEAR-DISCLAIMER-SCOPED-TEST.mjs) | **17 expected, 2 known misses, 0 wrong.** The unscoped patterns give **4 wrong** on the same set |
| PostgreSQL parity, local disposable PostgreSQL 16, [`FEE-YEAR-DISCLAIMER-SCOPED-PG-PARITY.sql`](FEE-YEAR-DISCLAIMER-SCOPED-PG-PARITY.sql) | **17/17** |

## Limits (unchanged from #2815)

- The reader still returns the amount; the **proof** refuses it. So this is not "zero wrong-year reads at the reader".
- The on-demand engine route (S2-Fee's route C) does not use the proof. Since #2266 `0a7e76cd7`, though, `readFeeDetail` refuses not-target and unassociated years on every route.
- Notices worded otherwise still get through.

## Conditions before any save

1. COORD-S1 chooses option (B) after the six-provider replay.
2. The replay shows how many stored pages carry such a notice, and that no current correct read is newly held.
3. max(version) isolation applies only to mapping saves. `pipeline.reader_rules` rows are set through `security.reader_rule_set_v1` by the named operator, under COORD-S1's existing hold on configuration saves.
4. S3-Release-QA accepts a proof-level refusal for this case.

**Owner:**

| Item | Owner |
|---|---|
| Rows (configuration) | S2-Fee |
| Save | The named operator |
| Decision | COORD-S1 |
| Acceptance | S3-Release-QA |
