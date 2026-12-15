# Card fee year: cause, smallest correction, tests

Build-UI, 15 Dec 2026. Offline evidence. Pilot main `c0267ba15`. For **S1-Build** (owner of the six rows). No Pilot change is made or authorised here.

## What a counsellor sees

The search card says "A$42,565 · year not stated". Course details for the same course says "2027". Where a course holds both years, the card shows the older amount.

## First failed transition

`search.course_documents.provider_tuition_options` → **fee expression inside `catalogue.portal_course_search_v2`** → card.

1. s1483 called `portal.primary_fee_v1`. s1496 (`20261210010000`) pasted that function into the search "word for word" for speed.
2. s1624 (`20261213076500`) then corrected `portal.primary_fee_v1`: it accepts indicative yearly fees and takes the latest fee year. **The pasted copy was not changed.**
3. Course details and the card builder `catalogue.portal_course_cards_v1` call the corrected function. Search v2 then overrides the card's own fee: `'fee', coalesce(s.fee, c.card->'fee')`.

The pasted copy differs in two ways:
- it accepts `basis = 'annual'` only, so an indicative fee falls to the fallback, which carries no year;
- it prefers the current calendar year, so 2026 beats 2027.

**A search rebuild cannot fix this.** The 18:46 rebuild (generation 2016) changed nothing on the card, which fits. The data is right; the expression is old.

## Proof

`card-fee-year-root-cause.mjs` rebuilds the search function from its migrations in an in-memory Postgres. Its checksum equals the one each later migration asserted on live: `cc0e38d2…`, `28ed6e40…`, `2a9799d3…`. It then runs the function's own expression beside `portal.primary_fee_v1` on synthetic fees.

| Case | Card | Details | |
|---|---|---|---|
| C1 one indicative 2027 fee | 42,565, no year | 42,565, 2027 | defect |
| C2 exact 2026 and 2027 fees | **40,000, 2026** | 42,000, 2027 | defect |
| C3 exact 2026, indicative 2027 | **40,000, 2026** | 42,000, 2027 | defect |
| C7 search asks for the 2027 fee, course holds an indicative one | no fee, "No 2027 fee published" | 2027 | defect |
| C4 one exact 2027 fee | 2027 | 2027 | healthy |
| C5 amount with no option | no year | no year | healthy |
| C6 whole-course total only | none | none | healthy |

**Limit:** the checksum is the one recorded at release on 8 Dec, and no later migration on main edits this function. A live checksum was not read (no SQL in this lane). S1-Build confirms it before replacing.

## Smallest correction (one function, two edits, no screen change)

File: a new migration editing `catalogue.portal_course_search_v2` only, with the usual checksum pre-check (`2a9799d347a2007c5a004040d0f959c5`).

1. **Fee expression.** Use `portal.primary_fee_v1(d.provider_tuition_options, d.provider_annual_tuition_amount, d.provider_annual_tuition_currency)` where no fee year is asked. Where one is asked, accept the same yearly bases as that function.
2. **Budget test.** Change `f.fee->>'basis' = 'annual'` to `in ('annual', 'indicative_annual')`.

**Both edits are needed together.** Edit 1 alone drops every indicative-fee course out of budget searches (case B2). Swapping the `coalesce` order alone corrects the label but leaves the budget filter and fee sort on the old amount.

**Speed.** s1496 pasted the function in because it ran once per course. Measure the broad search before release. If it is slower than the limit, keep one inline copy with s1624's `where` and `order by`, and add the guard below.

## Acceptance

1. Card and details show the same amount, year and basis for the six rows below and the nine courses Feedback-Closure listed at 19:00.
2. "under 45,000" still returns a course whose only yearly fee is an indicative 42,565 (B1, B3).
3. "under 45,000" no longer returns a course on its 2026 fee when its 2027 fee is 47,000 (B5). **Expect some result counts to fall. That is the correction, not a loss.**
4. "2027 fee" finds indicative 2027 fees (C7).
5. C4, C5 and C6 unchanged.
6. New guard: the spec fails if the body of search v2 holds its own fee order that differs from `portal.primary_fee_v1`.

## Rows

`FB-5.3-08` (52), `FB-9.C05-01` (207), `FB-9.C10-02` (227), `FB-9.C13-01` (237), `FB-9.C19-02` (260), `FB-11A.C19-01` (498). Release case **T18**.

Zero closures are claimed. S1-Feedback-Closure accepts each ID after release.
