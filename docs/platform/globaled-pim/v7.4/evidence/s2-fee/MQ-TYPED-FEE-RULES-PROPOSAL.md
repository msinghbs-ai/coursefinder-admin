# Macquarie (T07, 099606G): proposed typed fee rule lists for Engine-TypedCandidateAdmission

S2-Fee, 16 Dec 2026, 07:03 AEDT. This answers S2-Build-Reader #2998 §4 and Programme Control's ask for "the first independently qualified configuration for each field". **It is a proposal only.** It is configuration (`pipeline.reader_rules`, provider scope, field `fees`) and is saved only by a named operator, per save, after the Engine-TypedCandidateAdmission release. Nothing has been saved, set or activated.

## 1. The lists (provider scope, Macquarie)
```json
{
  "audience_patterns": [
    "international=international(?: fee[- ]paying)?(?: (?:students?|applicants?))?",
    "domestic=domestic(?: (?:full )?fee[- ]paying)?(?: (?:students?|applicants?))?|commonwealth[- ]supported(?: places?)?|australian citizens?"
  ],
  "fee_role_patterns": [
    "tuition=estimated annual fees?|(?:annual|estimated|indicative) tuition fees?",
    "total=estimated total (?:course )?fees?|total (?:course )?fees?",
    "domestic=(?:estimated annual )?student contributions?|commonwealth[- ]supported",
    "levy=student services and amenities fee|ssaf",
    "deposit=deposits?",
    "neutral=fees?|amount|cost"
  ],
  "currency_patterns": ["AUD=AUD|A[$]"]
}
```
The lists are written from the derived label S1-Build recorded on 13 Dec 17:53 for Macquarie's 11 admitted fees ("International Fee-paying Estimated annual fee AUD $…"; 099606G A$43,300, 2027, annual). No page was read for this.

Design points:
- The international pattern covers the whole label ("International Fee-paying"), as interface §4 asks. Bare "international" is never a tuition word.
- `total` keeps a total course fee from becoming an annual fee. There is no division and no conversion.
- AUD is the only currency named, so any other currency is `currency_unproved` and held.
- `date_role_patterns` is S2-Calendar's list.

## 2. Tests (synthetic pages only)
[`MQ-TYPED-FEE-RULES-TEST.mjs`](MQ-TYPED-FEE-RULES-TEST.mjs) (md5 `3075b78640ed1c3822c951e966cbea68`). Run with `node --experimental-strip-types MQ-TYPED-FEE-RULES-TEST.mjs <checkout>`.

**Result: 15 of 15** on released Pilot main `7ea1ef132` and on the same code with S2-Build-Reader's `typed-direct-proof.patch` (md5 `c157f8a4…`). Every negative control is held with its own reason.

| Case | Holds | `proof` with the patch |
|---|---|---|
| P1 label on the line above (plain line) | none | label / line / **direct = false** |
| P2 label and amount on one line | none | own / line / **direct = true** |
| P3 international table, audience in the other header | none | mention / line / direct = false |
| P4 label as a marked-up heading | none | heading / line / **direct = true** |
| L1 the same table under a plain domestic label line | `audience_ambiguous` (fails closed) | direct = false |
| N1 domestic student contribution | `audience_domestic`, `fee_role_domestic` | false |
| N2 domestic full-fee price, same words | `audience_domestic` | false |
| N3 total fee | `fee_role_total` | false |
| N4 amenities fee | `fee_role_levy` | false |
| N5 deposit | `fee_role_deposit` | false |
| N6 quote without a currency | `currency_unproved` | false |
| N7 USD | `currency_unproved` | false |
| N8 no role list | `fee_role_rule_missing` | false |
| N9 domestic column cell | `audience_domestic`, `fee_role_unproved` | false |
| N10 amount read for 2026 | `observed_year_not_target` | false |

## 3. What decides whether 099606G qualifies: the stored page's layout
The rules hold every wrong case. **Whether the real fee is `direct` depends only on where the page prints "International Fee-paying":**
- on the amount's own line, or as a marked-up heading (h1–h6, dt, summary, legend, caption): direct;
- as a plain line above the amount: `label`, report only. The value then stays with the existing proof and Layer 4, as today.

The quote must also carry "AUD" or "A$" (N6).

**Request FE2 (S1-Build, derived values only, no page text):** for 099606G's active fee evidence, give:
- (a) the element that holds "International Fee-paying" (tag name, or "same line as the amount");
- (b) whether the stored fee quote contains "AUD" or "A$";
- (c) the evidence ID and its SHA-256.

With those, S2-Fee states whether T07 is the first qualified fee configuration or names the missing piece.

## 4. Boundaries
- No SQL, save, capture, page read, setting or Pilot change by S2-Fee.
- The scratch copy of Pilot used for the tests is local and deleted after use.
- Zero wrong on these synthetic pages is not proof for every page. The existing D74 proof, GOLD2 match, manual locks and Layer 4 stay in front of every write.
