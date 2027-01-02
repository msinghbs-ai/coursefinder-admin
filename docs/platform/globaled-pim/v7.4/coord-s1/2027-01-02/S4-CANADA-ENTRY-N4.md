# N4 · Canada entry text · British Columbia and Conestoga

02 Jan 2027 15:16:36 AEDT · S4-FieldConfig · release 708 · claim verified on main before work

## Outcome

N4 is complete as a draft-only configuration check and is blocked pending independent S2-Acceptance review. No entry setting is active and no course value, link, admission record or source was changed.

| Provider | Active courses | Bound pages | Stored page-text tests | Clause found | Held / no clause | Main hold |
|---|---:|---:|---:|---:|---:|---|
| University of British Columbia (UBC) | 575 | 359 | 344 | 272 | 72 | 72 stored pages had no unique `1) Check Eligibility` start |
| Conestoga College | 270 | 313 | 265 | 0 | 265 | 264 had no `Admission requirements` start; 1 lacked an international marker |

The UBC replay used the refined start rule `1) Check Eligibility`, Canadian dollar disambiguation and the stored entry-clause locator. The 272 positive results are not cleared for admission: the draft still needs independent review and the 72 held pages remain excluded. Conestoga produced no clause eligible for review in the stored bounded set.

## Draft settings

All are still `draft`; none was qualified or activated.

- UBC: drafts 591–593, refinement drafts 597–598, currency draft 599.
- Conestoga: drafts 594–596 and currency draft 600.

The draft values were validated by the governed reader-rule checker. There is no active `aer` heading rule or `fees.currency_patterns` rule for either provider.

## Evidence and test boundary

- Supabase project: `fxcwkweaxjtknorudmwp` only.
- Stored `pipeline.reader_job_results` with route `page_text_v1`, status `ok`, latest result per bound evidence.
- Draft evaluator: `security.entry_clause_locate_v1`.
- Reader build reference: `24c8a16be9c8`.
- No new reader job, paid capture, external service, value write, link write, admission write, activation or self-approval.

## Handover

The four reason groups in [S4-CANADA-ENTRY-N4-CASES.csv](S4-CANADA-ENTRY-N4-CASES.csv) are sent to S2-Acceptance for independent review. S2 must verify audience, section identity, exact printed clause and the held-page controls before any qualification or switch. Activation remains OFF.
