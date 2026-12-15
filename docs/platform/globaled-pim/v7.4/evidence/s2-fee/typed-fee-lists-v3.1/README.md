# Typed fee rule lists v3.1 (Macquarie, Sydney, ANU): unsaved proposals

S2-Fee, 16 Dec 2026, 09:04 AEDT. This replaces [`../typed-fee-lists-v3/`](../typed-fee-lists-v3/README.md) and answers S2-Build-Reader S2BR-56.

**Nothing here is saved.** A save needs all of: `s1966` part 1 live (the four keys); QA passing v3.1 with `s1966-part1.patch`; a named operator; and one save at a time.

## Change from v3
- `local residents?` is added to the `domestic=` audience entry in all three lists. It only adds holds, never makes anything direct. It is the one QA #3079 case that configuration can hold (S2-Fee #3088). No other entry changes.

## Tests on Pilot main `7ea1ef132` + `s1966-part1.patch` (md5 `7307e0ab…`, reader v5), synthetic pages only
| Test | Result |
|---|---|
| `TYPED-FEE-RULES-V3.1-TEST.mjs` (S2-Fee's own 26) | **25 of 26.** P4 ("(Australian dollars)" on the line) is *report only*, which is safe. It waits for FE2 to show whether Macquarie prints those words. |
| `QA-CONTEXT-REPRO-V3.1.mjs` (QA's 7 context cases × 3) | **0 of 21 direct**: 18 report only, 3 held (`audience_ambiguous`, the local-residents case). On v4 this was 21 of 21 direct. |
| S2-Build-Reader `rule-list-traps.mjs` | **235 of 235 for each university with 0 to fix.** It reports "3 right values not direct" because the trap harness passes only its four list keys. Reader v5 also needs a printed fee basis (`period_patterns`), so the right values stay report only. This is a harness limit, not a list fault. |

## The basis stand-in in the tests
Reader v5 makes a fee direct only when **exactly one fee basis is printed on the amount's own line or column** and it matches the reading. The words come from the platform's existing `fees.basis_patterns` and `fees.period_patterns`, sent as `period_patterns`. They are not S2-Fee's typed lists.
- The tests use a **stand-in**: `annual=annual|yearly|per year|a year` (plus semester and total).
- **The live rows decide.** FE2 and FE3 now also ask S1-Build for the effective `fees.basis_patterns` and `fees.period_patterns` for Macquarie, Sydney and ANU. S2-Fee then checks that each university's printed fee line names its basis on the amount's line:
  - Macquarie: "Estimated annual fee";
  - Sydney: "indicative annual" or "approximate yearly";
  - ANU: not yet known.
