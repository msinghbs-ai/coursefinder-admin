# Typed fee rule lists v2: Macquarie corrected, Sydney and ANU drafted (unsaved)

S2-Fee, 16 Dec 2026, 07:25 AEDT. This replaces the Macquarie lists in [`MQ-TYPED-FEE-RULES-PROPOSAL.md`](MQ-TYPED-FEE-RULES-PROPOSAL.md) §1. It answers S2-Build-Reader S2BR-48 and S2BR-49.

**Nothing here is saved.** These are proposals only. They cannot be saved until s1966 registers the four keys. After that, a named operator saves them one at a time, only after QA passes. `date_role_patterns` belongs to S2-Calendar.

## 1. Macquarie 099606G (T07): S2-Build-Reader's three corrections, taken
| Entry | v1 | v2 |
|---|---|---|
| currency | `AUD=AUD\|A[$]` (read "CA$" and "USA$" as AUD) | `AUD=\yAUD\|\yA[$]` |
| international | the bare word could match a course title | the second word is required: `international (?:fee[- ]paying(?: (?:students?\|applicants?))?\|students?\|applicants?)` |
| domestic | missed "Australian and New Zealand students" | adds Australian or New Zealand citizens, students or residents, permanent residents and local students |

**Domestic list: narrower than S2-Build-Reader suggested.** It names "australian" only with a person word after it (citizens, students, residents), not on its own. On its own, "australian" would also match "(Australian dollars)" or "Australian Qualifications Framework" on an international fee line. The value would then be held as domestic, which is a wrong hold. Case P4 tests this.

```json
{
  "audience_patterns": [
    "international=international (?:fee[- ]paying(?: (?:students?|applicants?))?|students?|applicants?)",
    "domestic=domestic|commonwealth[- ]supported(?: places?)?|australian(?: and new zealand)? (?:citizens?|students?|residents?)|new zealand (?:citizens?|students?)|permanent residents?|local students?"
  ],
  "fee_role_patterns": [
    "tuition=estimated annual fees?|(?:annual|estimated|indicative) tuition fees?",
    "total=estimated total (?:course )?fees?|total (?:course )?fees?",
    "domestic=(?:estimated annual )?student contributions?|commonwealth[- ]supported",
    "levy=student services and amenities fee|ssaf",
    "deposit=deposits?",
    "neutral=fees?|amount|cost"
  ],
  "currency_patterns": ["AUD=\\yAUD|\\yA[$]"]
}
```

## 2. Sydney 077470M and ANU 082290F: drafts only, not ready for QA on the real page
- **Sydney:** written from two records already on main. QA's record says 077470M's quote calls its yearly fee "indicative" or "approximate". S2-Calendar's evidence 20db0a8e prints "International students, 2027 entry". The tuition word covers indicative, approximate or estimated, with an optional annual, yearly or first-year, then fee. The audience is "international students", with the edition optional.
- **ANU:** no ANU fee label is on main. The draft uses general tuition words only. **It must not be saved until it is tested on derived facts from ANU's stored page.**
- The full JSON for both drafts is in the test file (`LISTS.sydney` and `LISTS.anu`).
- **Request FE3 to S1-Build (derived values only, no page text):** for the active fee evidence of 077470M and 082290F:
  - the words of the line or heading that names the fee's audience, and its element;
  - the words that name the fee's role (for example "indicative annual fee");
  - whether the quote contains AUD or A$;
  - the evidence ID.

  S2-Fee then fixes both lists against these facts, as FE2 does for Macquarie.

## 3. Tests (synthetic pages only)
- [`TYPED-FEE-RULES-V2-TEST.mjs`](TYPED-FEE-RULES-V2-TEST.mjs) (md5 `ea6e789090651339e409375b400939a7`) on Pilot main `7ea1ef132` with `typed-direct-proof-v2.patch` (md5 `7e8dd4b8…`): **23 of 23**.
  - Macquarie, 17 cases:
    - **direct:** heading, same line, "Australian dollars" on the line, "International" in the title;
    - **report only:** a plain label line above, no audience on the page, "International rankings";
    - **held:** domestic contribution, domestic full fee, "Australian and New Zealand students", total, amenities, deposit, CA$, USA$, no currency, 2026.
  - Sydney, 4 cases; ANU, 2 cases.
- **S2-Build-Reader's `mq-attack.mjs`, run with the v2 Macquarie lists in place of its suggestion: all 12 as wanted.**
- The withdrawn v1 patch is not used.
