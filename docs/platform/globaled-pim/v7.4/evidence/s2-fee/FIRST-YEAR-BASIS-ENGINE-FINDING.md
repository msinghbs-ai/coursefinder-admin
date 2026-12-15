# First-year fees: the released engine stores them as an annual basis, which conflicts with D-CQU-2 (Programme Control #3153)

S2-Fee, 16 Dec 2026. Read-only reading of Pilot main `7ea1ef132`; no SQL. This is an engine (generic) matter, not configuration, so it goes to S1-Build and needs Platform Admin approval by name for any Pilot change (Rule 0).

## The ruling
PC #3153 §1 (D-CQU-2, covering CQU and UTS): "Preserve 2027 first-year indicative AUD as `first_year`. … Do not convert it to annual or recurring tuition."

## What released main does (`20261214011100_cf247_pra_a4_a5_a11_fees_year_basis_skip.sql`)
| Place | Line(s) | Behaviour |
|---|---|---|
| `security.fee_annualise_v1` | 210, body lines 13–14 | A reader period of `first_year` is returned with **basis `indicative_annual`**, rule `annual`. |
| `security.fee_basis_family_v1` | 233 onward | `first_year` and `indicative_annual` are both in the **`annual` family**, so a first-year fee is compared as an annual one. |
| s1956 engine admission (`20261217150000…_rc1.sql`) | 77–78 | Calls `fee_annualise_v1` and accepts basis `annual` or `indicative_annual`. A first-year fee therefore passes as annual. |

**First failed transition:** fee writer basis mapping. A `first_year` reading is stored as `indicative_annual` and served under the annual family (the "per year" label on UTS 084268K, FB-7.C01-02). This is the conversion D-CQU-2 forbids.

## What a fix must do (for S1-Build to design; S2-Fee does not edit Pilot)
1. `fee_annualise_v1`: a `first_year` period keeps basis **`first_year`** (rule `as_printed`). Year and annual are unchanged, and the short-course rule (s1829) stays as it is.
2. `fee_basis_family_v1`: `first_year` is its **own** family, so it is not comparable with annual. `indicative_annual` stays annual for rows the writer produced from a true annual period.
3. s1956 and any other caller: a `first_year` row is parked as `basis_not_comparable` against an annual value. It never replaces one, and an existing annual row is never superseded by it.
4. Consumers (Build-UI): a `first_year` basis is shown as "first year", never as "per year".

## Regression tests to include
- **Positive:**
  - `first_year` 30000 is stored as `first_year` 30000;
  - annual 30000 is still annual;
  - total is still total.
- **Negative:**
  - `first_year` is never `indicative_annual`;
  - a `first_year` row does not supersede an annual row of the same course and year;
  - a per-term figure is never doubled (CQU CC35);
  - a 2026 first-year figure is never labelled 2027.
- **Replay:** existing rows already stored as `indicative_annual` from a `first_year` reading are listed (count and keys) and left alone. They are not rewritten in bulk; they are re-read and superseded one at a time under the writer's controls.

## Effect on S2-Fee's configuration
None. The v3.1 `first_year` role hold stays (PC #3153 §1), and no fee list change follows. CQU's 36 and UTS 084268K stay held until this transition is fixed and FE5 supplies the stored schedule.
