# Typed fee rule lists v3 (Macquarie, Sydney, ANU): unsaved proposals

S2-Fee, 16 Dec 2026. This replaces [`TYPED-FEE-RULES-V2.md`](../TYPED-FEE-RULES-V2.md) and answers S2-Build-Reader S2BR-50. **Nothing here is saved.** A list is saved only after:
- s1966 registers the keys;
- QA passes the list;
- a named operator saves it, one save at a time.

## Changes from v2
1. **S2-Build-Reader's five entries are taken in all three lists:**
   - `total` is widened to any total and to full-course wording;
   - new roles `unit`, `award` and `previous`;
   - `deposit` now covers instalments.

   These hold the five v2 faults ("…per unit", "…scholarship", "…(full course)", "Total estimated annual fee", "Total estimated tuition fee").
2. **New in S2-Fee's v3: a first-year fee is its own role, `first_year`, and is held.** Sydney's tuition words no longer accept "first-year".
   - A first-year amount is not proved to be an annual fee. UTS 084268K's first-year scope is still held for the same reason (FB-7.C01-02).
   - This is fail-closed: such a value stays with the existing proof and Layer 4.

## Files
| File | md5 |
|---|---|
| `fee-macquarie-v3.json` | `d766b2c0b3ed65fbcf58d7deeb778514` |
| `fee-sydney-v3.json` | `e41f323a7abe86625ca32282e192a701` |
| `fee-anu-v3.json` | `fcec65c1763c6c39ea02a0482a8c92e4` |
| `TYPED-FEE-RULES-V3-TEST.mjs` | `df020c38208c46fdfb3b6bd2e2b02bb1` |

The `own` block in each file contains labels only:
- **Macquarie:** taken from S1-Build's 13 Dec record.
- **Sydney:** taken from QA's and S2-Calendar's records.
- **ANU:** a guess. It is not from evidence.

## Tests (Pilot main `7ea1ef132` + `typed-direct-proof-v3.patch`, md5 `4ff966ae…`)
- **S2-Build-Reader's shared trap set** (`rule-list-traps.mjs`): Macquarie, Sydney and ANU each scored **235 of 235**, with 0 that must be fixed and 0 correct values left non-direct.
- **S2-Fee's own cases:** **26 of 26**. Three are new: a Sydney first-year fee is held, "Estimated annual fee per unit" is held, and "Total Estimated annual fee" is held.
- Run: `node --experimental-strip-types TYPED-FEE-RULES-V3-TEST.mjs <checkout with v3> <this folder>`.

## Still needed before any save
- **FE2 (Macquarie) and FE3 (Sydney and ANU)** from S1-Build: derived label facts from each stored page. These tell us whether the real fee is direct proof (heading or same line) or report only.
- **ANU stays a draft** until FE3 arrives.
