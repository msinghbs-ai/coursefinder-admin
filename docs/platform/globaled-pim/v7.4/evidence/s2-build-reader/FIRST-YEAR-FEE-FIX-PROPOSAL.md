# First-year fees kept as first-year: what one fix must change

S2-Build-Reader, 16 Dec 2026. Read from Pilot main `7ea1ef132`. **A proposal: no code is written and no branch is open.** It needs the Platform Admin's approval by name (Rule 0). Proposed name: **Engine-FirstYearFeeBasis**. Author: S1-Build. S2-Build-Reader reviews the reader part.

**Rule (Programme Control D-CQU-2, every provider, #3163):** a first-year fee is stored, compared and shown as a first-year fee. It is never annual, and never replaces an annual one.

## Why two functions are not enough
`first-year-fix-check.mjs` runs the released function bodies on made-up rows.

| For a 2027 first-year fee of A$30,000 | Released today | Only `fee_annualise_v1` and `fee_basis_family_v1` changed |
|---|---|---|
| Stored basis | `indicative_annual` (wrong) | `first_year` (right) |
| Compared with annual fees | yes (wrong) | no (right) |
| Level check | OK | **`FEE_LEVEL_BAND_MISSING`: every first-year fee is held** |
| Portal, no summary amount | a yearly fee (wrong) | **no fee at all** |
| Portal, summary amount present | a yearly fee (wrong) | **`annual`, with no year: worse than today** |

## What must change together
| # | Step | Where | Change |
|---|---|---|---|
| 1 | Proof | `security.d74_fee_proofs_v2`; its twin in `d74-proof.ts` (the `basis` line) | An annual reading is unproved when its quote, or its period quote, also matches another period's entry in `fees.period_patterns`. This closes the mapping that says `year` for a "First Year" page, with no word in code. |
| 2 | Writer basis | `security.fee_annualise_v1` | `first_year` stays `first_year` |
| 3 | Family | `security.fee_basis_family_v1`; `ANNUAL` in `d74-proof.ts` | `first_year` is its own family |
| 4 | Level check | `security.d74_fee_level_reason_v2` | Use the annual band for `first_year`: the size of a first-year fee is that of one year. Or add a band for each level as settings. |
| 5 | Portal | `portal.primary_fee_v1` and its users: cards, saved list, course details, entry-requirements list, search v2 | When no annual fee exists, return the first-year fee with basis `first_year`, and not as `per_year`. The fallback amount must not be labelled `annual` when it came from a first-year row. |
| 6 | Admin and other readers | `security.course_fee_selected_v1`, `security.fee_plausibility_row_v1`; `src/Layer4Inbox.jsx`, `src/ListEdit.jsx`, `src/DetailSummary.jsx` | Accept and name the basis. `ListEdit.jsx` turns an unknown basis into `annual`, so saving a row there would undo the fix. |
| 7 | Settings (configuration, after release) | `fees.allowed_periods`; `fees.period_patterns`; `fees.basis_patterns`; mappings whose `fee.period` is `year` on a first-year page | Add `first_year` and its wording; take first-year wording out of the annual list; correct the mappings. **The wording must be set first, or step 1 does nothing.** |

## What already works, and needs only a test
- A first-year fee that differs from a live annual one is held as `FEE_BASIS_CONFLICT` once step 3 is in. It cannot replace it.
- The single queue (s1956) parks any new reading that is not exactly `annual`.
- The typed path (#2271 part 1d).

## What it will not correct
**An existing row with the same amount keeps its wrong label.** The proof returns `FIELD_ALREADY_FILLED` when the amounts are equal, before it compares the basis. UTS 084268K (A$52,740, stored as `annual`) is such a row, so re-reading it will not fix it, now or after this fix. That needs its own decision: a governed correction of listed rows, after S1-Build's FE5 count. Nothing is rewritten in bulk.

## Order with open work
- **#2268 (card fee year parity) first.** It makes search and cards use `portal.primary_fee_v1`, and checks that function's exact body, so this fix must come after it and then changes one function and not two.
- **Know before releasing #2268:** it also lets `indicative_annual` into budget searches. Today that label is what first-year readings are stored under, so first-year fees would be searched and shown on cards as yearly fees until this fix is in. Course details already do this.
- **#2269** also edits `d74-proof.ts`. Build on whichever is merged.
- **Frozen consumer API (G3):** no checked-in frozen function names these bases, but the checked-in source is not complete. S1-Build must check the live v2 functions and the summary columns they read (`provider_annual_tuition_amount`, `provider_tuition_options`). If a v2 reply would change, that needs the Platform Admin's separate approval.

## Tests
- First-year, annual, total and per-semester: stored and compared as printed.
- An annual reading of a "First Year" quote: unproved. Of an "annual" quote: proved. Of a quote that prints both: unproved.
- First-year beside an annual row with another amount: held, the row unchanged. With the same amount: unchanged, and listed.
- Portal card, details and search: "first year", never "per year"; a budget search does not count it as yearly unless that is decided.
- A row of basis `first_year` opened and saved in Admin keeps it.
- TypeScript and SQL proof give the same result on every case.
- Existing specs to update: `pra-a5`, `prd-d1`, `s1056`, `s1624`, `s1829`, `s1956`.

One migration, plus `d74-proof.ts` and the screens in step 6. No new table.

## Added 11:30, 16 Dec 2026, after Programme Control #3177
**Step 1 must also read the platform-wide wording.** A university's `fees.period_patterns` can name only part of the first-year wording, for example "year one" but not "first year". Then its annual list still wins. So the proof, in SQL and in `d74-proof.ts`, must test the `first_year=` entries of the platform-wide row beside the university's own, as `#2271` part 1e does. Today `security.reader_rule_v1` returns the university's list **instead of** the platform's.

**Step 7, first:** set the platform-wide `first_year=` entry. Wording tested here: `first_year=first[- ]year|1st[- ]year|year (?:1|one)`. Add Programme Control's 24 cases to the tests of both proofs.

## Added 12:15, 16 Dec 2026, after reading Pilot #2272 at `f3615091e`
**Missed in this specification: step 3b, the previous-year rule.** `security.course_previous_year_supersede_v1` (s1764, run by a trigger on every fee write) retires an older active fee when a reporting-year fee of the same course, type and audience becomes active. It does not compare the basis, so a 2027 first-year fee retires the 2026 annual fee. It must compare `security.fee_basis_family_v1` of both rows. Proof and the edit: `s1967-review-check.mjs`.
