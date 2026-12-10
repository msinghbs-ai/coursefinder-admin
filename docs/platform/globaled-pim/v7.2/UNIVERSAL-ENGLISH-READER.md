# Universal English reader: a score printed before the test name

**Approval:** APPROVED BY NAME, Platform Admin, 10 Dec 2026 23:08 AEDT ("Update universal reader"; RULE 0.1), relayed by COORD-S1 to S1-Build-EN.

**Scope as approved:** the English reader reads a test score printed before the test name, for every country and university. Examples: "6.5 IELTS", "6.5 IELTS overall", "a minimum of 6.0 IELTS (Academic) with no band below 5.5", "79 TOEFL iBT", "58 PTE Academic".

## The fault

Every English reader started reading at the test's name. A score printed before the name was never seen:

- the fields_v1 reader in the reader container (`readIelts`, `ondemand.ts`);
- the deterministic English reader (`elr-det-reader.ts`);
- D74's named blocks (`security.ielts_named_block_v2`, `security.english_test_named_block_v1`) and their container mirror (`d74-proof.ts`).

## The change (Pilot migration `20261214235000` (renumbered from `20261214234000` above S1-Build's open s1888 claim), generic engine only)

- When the words after a test's name state no overall score, the reader takes the score printed just before the name, on the same line.
- It refuses that score when what is printed just before it owns it: another test, a qualification (such as an ATAR or GPA), a band, a year or another count.
- The quote then starts at the score, so it is still the page's own words, unbroken.
- On the D74 side the forms are two new reader rule keys, registered without values:
  - `english.score_lead_patterns`: the words from the score (`{n}`) up to the name;
  - `english.score_lead_owner_patterns`: what owns a score printed just before it.
  With no rule rows, D74 answers exactly as before.
- The proof snapshot (`security.d74_proof_snapshot_v1`) and `security.ielts_block_rules_v1` carry both values, so the container's mirror reads them as D74 does. The snapshot's `rules_sha` changes, so no reading made under the old rules is promoted.
- `readIelts` and the deterministic reader have no rule hook, so the same forms are in their code.
- Built on S2-DEV-B's IELTS every-band whole-word fix (`20261214233000`). That fix's edits are kept.

## Configuration after the merge (global reader rules, `security.reader_rule_set_v1`)

| Key | Value |
|---|---|
| `english.score_lead_patterns` | `{n}\s+`; `{n}\s+(?:overall\s+)?(?:band\s+)?(?:score\s+)?(?:or\s+(?:above\|higher\|better\|more)\s+)?(?:in\|on)\s+(?:the\s+)?` |
| `english.score_lead_owner_patterns` | test and qualification names followed only by connecting words; band, skill, year and count words (full values in the Pilot spec `cf-247-universal-english-reader-contract`) |
| `english.overall_patterns` | one more form: a score directly before "IELTS" (with optional "overall", "band score", "or above", "in/on the") |

## Tests

- Spec `cf-247-universal-english-reader-contract` (6 tests) covers:
  - the score before the name and the score after it, for IELTS, TOEFL iBT, PTE Academic and Cambridge;
  - refusals: another test's or qualification's number, a year, an ATAR, the "IELTS 6.5 or TOEFL 79" mis-pairing, and pathway context;
  - the mirror gives the same answers as the SQL.
- Rolled-back rehearsal run 48550768827 passed. With no rule rows, the block is unchanged (null). With the rules, "6.5 IELTS with no band below 6.0" is a complete block.

## Measured on stored page text (10 Dec 2026, rolled-back temporary copy, live rules)

- **The five universities named:** University of Melbourne, UNSW, Macquarie, Torrens and UWA have more than 7,000 stored pages. Only one of them (a UWA page) prints a score before a test's name on the same line.
  - These universities' English gaps have other causes. For example, only 27 of 1,309 stored UNSW pages name any test. Melbourne's pages put each band on its own line.
- **All stored page text:** 782 pages print an IELTS score before the name on the same line.
  - A complete D74 IELTS block went from 54 to 74 pages (+20).
  - No page's existing reading changed value.
  - 179 more pages now give an incomplete block, which is held IELTS_BLOCK_INCOMPLETE.

## Not in this change

- **A band followed by a full stop.** The block readers refuse a band followed by a full stop. Example: "6.5 IELTS (Academic) with no individual band less than 6.0." This is the commonest form among the 179. It applies to scores after the name too, and it needs its own approval.
- **"less than" wording.** `english.minimum_patterns` has no "no individual band less than {n}" form. That is a rule row and needs a decision.
- **The container mirror and DEV-B's fix.** The every-band whole-word fix is in SQL only. `d74-proof.ts` still has the old every-band pattern, so the equivalence report may differ there until it is mirrored.
