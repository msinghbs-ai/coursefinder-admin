# First-year fee basis: S2-Fee's configuration sheet (step 7 of Engine-FirstYearFeeBasis, plus the interim leak close)

S2-Fee, 16 Dec 2026. Staged; nothing is saved. Every save below is a named operator's, one at a time, through `security.reader_rule_set_v1`, with a read-before and a read-back. COORD-S1 decides when each runs. Sources: S1-Build #3198 and #3204, S2-Build-Reader S2BR-67, PC #3153 (D-CQU-2) and #3177.

## Order
| # | When | Setting | Change | Effect |
|---|---|---|---|---|
| **0** | **Now; closes the live leak** (S2BR-67 §3) | `fees.basis_patterns`: the global row (row 103) and any provider row that names a first year | Remove only the first-year entries, using [`basis_patterns_first_year_removal.py`](basis_patterns_first_year_removal.py) | On released main, a first-year reading can no longer be *proved annual*. It is held `FEE_BASIS_UNPROVED`. Stored rows are unchanged |
| **1** | Before the #2272 release (S2BR-67 §4) | `fees.period_patterns` (global) | Add `first_year=first[- ]year\|1st[- ]year\|year (?:1\|one)` | Changes nothing on main today. Ready for #2272 |
| **2** | Right after the #2272 deploy | `fees.allowed_periods` (global) | Add `first_year` | First-year fees can then be stored as `first_year` |
| **3** | After 2, per mapping | the 42 mappings with `fee.period = year` and first-year wording (S1-Build #3198) | Per mapping: the period as printed; first-year aliases only in `first_year`, annual wording only in `annual` (#3177 partition); semantic period tests first | Order: **UNSW v23 (live) first**, then Curtin v28, Murdoch v24, Federation v25, then the other 38 |

## Step 0 in detail
1. **Read-before** (S1-Build or the operator, values only):
   - the value and md5 of the global `fees.basis_patterns` row;
   - every provider row for that key, as `provider_id` and value.
2. **Compute the new value** for each row:
   - `python3 -I basis_patterns_first_year_removal.py '<that row's JSON list>'`.
   - `PASS` gives `new_value`.
   - `NEEDS_PERSON` means an entry mixes annual and first-year wording (for example `annual|year 1`). That entry is split by hand into its annual part only, then the script is rerun until it passes.
3. **Checks the script runs on each row:**
   - no first-year alias matches the new value ("first year", "first-year", "1st year", "year 1", "year one" and others);
   - every annual phrase the old value matched still matches ("per year", "annual", "per annum" and others).
4. **Save:**
   - `security.reader_rule_set_v1('global', null, 'fees', 'basis_patterns', <new_value>, '<reason>')`, and the same with `'provider', <id>` per provider row.
   - **This is a replace, not an append. The new value is the old list minus the dropped entries.**
5. **Read-back:** the effective value equals `new_value`, with its md5 recorded.
6. **Rollback:** the same call with the read-before value.

**Helper tested here:**
- `["per year","annual","first year","year 1"]` gives PASS, keeping `["per year","annual"]`;
- `["per[[:space:]]+year","annual(ly)?","first[- ]year|year 1"]` gives PASS;
- `["annual|year 1","per year"]` gives NEEDS_PERSON (mixed entry).

**What step 0 can hold that is right:** a page that proves an annual fee only through the words "first year" is held until #2272. That is intended (D-CQU-2).

## Step 3 needs (FE5 slice 2)
For each of the 42 mappings: provider, mapping id, version, state, the active fee pointer, `fee.period`, fee pattern and period wording, and the number of 2027 rows written from it. Derived values only.

## What this sheet does not do
- It does not correct the 352 equal-amount annual rows with first-year notes (UNSW 214, UTS 138), nor any 2026 annual row the previous-year rule retired (S2BR-67 §1). Those are S1-Build's governed correction of named rows.
- It does not touch manual locks or withdrawals.
