# S4 N3c — Canada English drafts

S4-FieldConfig · 2027-01-02 13:22:59 AEDT · S2-Acceptance review only

## Result

Four settings were saved as draft mapping versions and remain OFF. No value, link, activation, admission or build change was made. The test reader was fields-v1#24c8a16be9c8.

| Provider / audience | Draft version | Scoped stored courses | held out of scope | reader job | reader items |
|---|---:|---:|---|---|---:|
| British Columbia / UBC Vancouver undergraduate | v2 | 30 | 3 bound Vancouver bachelors without stored evidence; UBCO and graduate pages | 5e21056a-a4da-4bc5-8cf8-f0875df03ee0 | 31/31 ok |
| Alberta / undergraduate English-speaking | v1 | 8 | 12 bound bachelors without stored evidence; programme-specific spoken/French routes excluded | 4cadaf60-e61d-49ac-93a0-4491e5aa6a54 | 9/9 ok |
| Lethbridge / undergraduate | v1 | 54 | 3 programme-specific higher-score titles excluded; all three are named in the case CSV | 87843662-aef4-4d43-bedb-facc0573b334 | 42/42 ok |
| Victoria / graduate | v3 | 107 | 12 bound graduate pages without stored evidence; four named higher-score titles excluded | df024c2a-cbf3-45c6-b49e-28b63078399a | 108/108 ok |

The four jobs returned 190/190 unique status=ok; the 199 scoped course cases all reused or matched those stored copies, output.ok=true, with no item errors. The saved generic mapping validator passed 4/4. security.english_policy_rule_v1 passed 199/199 exact course-title cases (0 held, 0 unexpected matches).

## Policy and exclusions

The central evidence retained from N3a is UBC fcb79c09, Alberta b3d1e315, Lethbridge f92281d4, and Victoria f50b611d. IELTS, PTE and both TOEFL scales are represented by study level in all four drafts. Where the register has a four-part test, it is included: UBC also has Duolingo; Alberta has CAE/CPE; Lethbridge has Duolingo and CAE/CPE; Victoria has CAE/CPE and MET.

CAEL is absent from ref.english_tests and is named out. Cambridge B2 First is not registered; UBC's Cambridge C1/C2 rows do not print four component minima and are held rather than inferred. Alberta's Duolingo policy uses integrated subscores rather than four component scores and is held out. UBC CEL is not registered. No other unsupported test or scale was substituted.

Higher programme requirements are not blanket-applied: Lethbridge's Therapeutic Recreation, Public Health, Indigenous Health, Nursing and Psychology title matches are excluded; Victoria's retained Linguistics PhD, Counselling Psychology MA, Public History MA, Applied Linguistics MA, Linguistics MA and History PhD title matches are excluded. Alberta's Education, Nursing, Health, Pharmacy, Dentistry, French and Campus Saint-Jean title routes are excluded from the English-speaking undergraduate draft.

## Handover

S2-Acceptance is the independent reviewer. Confirm the exact policy audience, date/scale selector, component semantics, stored binding and named exclusions before any switch. S4-Review may review the four drafts. Activation state: OFF. Next queue step: N4 — Canada, entry text: British Columbia, Conestoga.

Evidence: READERS-ALL-UNIVERSITIES-136.csv, this report, S4-CANADA-ENGLISH-N3C-CASES.csv, the four job IDs above, and main mapping versions UBC v2 / Alberta v1 / Lethbridge v1 / Victoria v3.
