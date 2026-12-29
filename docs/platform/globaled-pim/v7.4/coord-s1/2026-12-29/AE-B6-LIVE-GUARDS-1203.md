# AE · 29 Dec 2026 · 12:03 AEDT · B6 first-fill LIVE, C6 draft preflight (not activation)

## Live controls and AU53
READER-STATUS.sql: 28 rows (fees/intakes, not AE); FIELD-COVERAGE-ALL.sql: 53 providers, 11,128 active courses, 5,618 broad AE gaps. Strict international/all active requirement coverage 5,024, gap 6,104. Zero active academic_entry modules. Earlier sweep documented reasons across 53/53; Excelsia wrong-source withdrawal added one genuine gap. #2632 merged exact head 7114d3ac; proof/writer functions live. Only first-fill, country-null, international prior_qualification clause with exact bound source; no country score, typed alternatives route or replacement of retained rows. COORD reserves first 50. Untether cutover Step1 ACU/NIDA is not B6 launch. No non-preview admission, rebind, active rule or other lane mutation.

Provider scope inventory: 12 effective heading rules, no footnote rule in any provider, only Sydney has fees currency rule and it lacks heading. 12 heading providers 1,116 status=bound blank (includes null evidence); 120 bounded live security.admit_now_entry_clause_proofs_v1 checks (10/provider): 64 CURRENCY_RULE_NOT_SET, 35 IDENTITY_NOT_THIS_COURSE, 21 NO_BOUND_PAGE; zero ROW_VERIFIED. Prior proposed currency rules independently held (bare USD and/or insufficient bare-dollar/fee safety); this lane must not change fees keys. See exact test observations below.
- UNSW Sydney (22657140-1cb0-4fa7-91df-90518ea8b35b): IDENTITY_NOT_THIS_COURSE 2, NO_BOUND_PAGE 3, CURRENCY_RULE_NOT_SET 5
- Flinders University (0a42da16-8df1-4439-a929-4dfdd04b6d83): IDENTITY_NOT_THIS_COURSE 8, CURRENCY_RULE_NOT_SET 2
- The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney (1822b40a-8b13-44dc-8c37-106ae31bb447): IDENTITY_NOT_THIS_COURSE 3, CURRENCY_RULE_NOT_SET 7
- Federation University Australia (9cc8ef21-52ec-4c18-849a-598ba1072459): CURRENCY_RULE_NOT_SET 3, IDENTITY_NOT_THIS_COURSE 7
- Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To (fec52f92-a8a3-4de8-a862-06f355e4e2f7): NO_BOUND_PAGE 8, IDENTITY_NOT_THIS_COURSE 2
- The University of Queensland (e55396d2-869a-46ef-9d17-841c7eab1313): CURRENCY_RULE_NOT_SET 7, IDENTITY_NOT_THIS_COURSE 3
- Australian Catholic University (030992c3-72c6-452d-8a3b-10ceb0fd77f2): CURRENCY_RULE_NOT_SET 7, NO_BOUND_PAGE 2, IDENTITY_NOT_THIS_COURSE 1
- Charles Sturt University (f34fae5e-b5b9-4c82-a6ca-44bf0803020e): CURRENCY_RULE_NOT_SET 9, IDENTITY_NOT_THIS_COURSE 1
- Victoria University (bac82321-ded7-4e10-a71d-b18f3ae4d1c7): IDENTITY_NOT_THIS_COURSE 5, CURRENCY_RULE_NOT_SET 3, NO_BOUND_PAGE 2
- James Cook University (fe6af182-f5ca-4a3c-bfb4-b0773ff1b113): IDENTITY_NOT_THIS_COURSE 2, CURRENCY_RULE_NOT_SET 8
- University of New England (fa0e0d13-838a-42ff-b6a3-9cea84bd80b2): CURRENCY_RULE_NOT_SET 6, NO_BOUND_PAGE 3, IDENTITY_NOT_THIS_COURSE 1
- Edith Cowan University (fac03540-a412-4c76-a5ab-cd338d7760db): CURRENCY_RULE_NOT_SET 7, NO_BOUND_PAGE 3

13 pure locator diagnostic tests using hypothetical held currency input, not saved rule: currency alone FOOTNOTE_RULE_NOT_SET; with observed footnote marks HEADING_INSIDE_BLOCK. UNE actual global-entry dagger/star, ECU asterisk/caret; neither pattern qualifies independently. Federation 0102153 footnote pertains to destination offering, not target. Do not activate or copy this marker across providers.

## Sydney reopened (largest gap)
639 active, 227 broad covered, 412 gaps. Existing C6 sources draft 81 remains unreviewed, separate India CBSE/CISCE/state board score and variant evidence; Nepal university recognises higher secondary certificate but publishes no numeric Nepal score in these sources; do not transfer India; global IB/GCE distinct. No country-null clause is an IN/NP score.
Whole provider status=bound blank cohort: 239 screened via live proof function, 103 NO_ENTRY_SECTION_RULE, 104 NO_BOUND_PAGE, 32 IDENTITY_NOT_THIS_COURSE. The 103 were tested diagnostically against existing signed bound page text using the existing pure locator on proposed inputs only (26 initial controls + 77 holdout), not a new container job. NO_START_HEADING 93, CLAUSE_FOUND 7, AUDIENCE_DOMESTIC 1, NO_ENTRY_CLAUSE 2. Broad Qualifications heading rejected: 079224J DVM would omit separately printed mandatory Prerequisites after International qualifications. 108337M/083645J student-visa unavailable does not establish domestic-only or no offering, hold audience. 006430G/086045J retained ENTRY_ALREADY_LIVE, unchanged. Narrow starts isolate one exact eligibility block, actual star note included on 0100199; no fabricated score or transfer. Pure locator and writer preview returned write on seven exact keys (below), all complete text blocks, not typed structured alternatives or formal qualification. 055691B heldout positive. 0100199/055691B competitive additional faculty criteria; 121051E alternative applying to other courses is guidance, not same-course OR. No country-specific rows. Preview response is not a receipt; no mutation. Drafts saved via governed C6 draft route: 82 heading_sections; 83 clause_footnote_mark_patterns, both BASE NULL state=draft; no activation, 81 sources unchanged. Retain all other keys. Do not hand this up as a qualified change; independent C6 review and actual signed draft-specific output/control test, then named exact COORD authorisation for first-fill. No AE module activation.

### Proposed draft values
```json
{
  "heading_sections": [
    "start=Admission to candidature requires:",
    "start=Admission to this course requires:",
    "start_prefix=Admission to candidature for the Graduate Diploma in",
    "start_prefix=For admission to this course, you should have",
    "start_prefix=Admission to the Master of",
    "start_prefix=To qualify for admission to Honours, students need to have completed:",
    "stop=International qualifications",
    "boundaries=unique",
    "audience=per_course",
    "international_marker=Available to student visa holders",
    "domestic_marker=Not available to student visa holders",
    "marker_lines=8",
    "kind:prior_qualification=bachelor's degree",
    "kind:prior_qualification=bachelor degree",
    "kind:prior_qualification=Bachelor of",
    "or=OR",
    "and=AND"
  ],
  "clause_footnote_mark_patterns": [
    "\\*"
  ]
}
```

### Exact preview-positive source pairs
|CRICOS|course UUID|evidence UUID|signed reading|SHA256|clause (offset, chars)|preview|
|---|---|---|---|---|---|---|
|0100199|d91b49cb-af3f-412e-a0e8-9f579429fa3d|a9c8f7dd-5af4-4ea8-868c-c893c16489f1|b885ae4d-ca58-4c8b-886a-f0947b76c13b|54d1e11a5453e61a053a35cabdd5069a19be3f54ebbb66f3a4183ac0dc9cb03b|5257, 623|write (preview=true)|
|055691B|e582f2c3-7cce-4042-82c9-b10d015b2b15|6c6adf39-213d-476e-a328-9495b9719f5b|83676820-d8ad-4c87-aa62-57d4ef430e20|d0e2d2923e6cbd99cea887bc24f06c987601605dd27aa1abf12ce74f1514b03b|4756, 357|write (preview=true)|
|088318F|a0f85bac-469a-40ad-bca9-3e63227d53b0|7f073272-e989-42bd-83dc-e46ab9d9ecd9|b885ae4d-ca58-4c8b-886a-f0947b76c13b|7bf5ad7b04a294594a0ec9fc3f3cf1e71634d50ffd6ad90bb4d27a712648bd7e|6552, 377|write (preview=true)|
|106361E|3f5ea962-da2d-4ca3-b9ee-ef6b42310c53|8dcebdf8-ac21-4847-b4c6-987975792b92|b885ae4d-ca58-4c8b-886a-f0947b76c13b|90ccf39ab8f46eb667c7345d75ff1fbc9b57162da895fc960fa0c10ab3b85dcd|6238, 483|write (preview=true)|
|118432G|441b7b08-fdb4-472d-8adb-9ac589a15171|b42e98b3-a818-4f26-9160-98b11b757fe2|b885ae4d-ca58-4c8b-886a-f0947b76c13b|1856601a617d4d86e9dcb929e4786a94e27a2b9755deab0b12746fa0ff2a560f|5813, 510|write (preview=true)|
|118468F|61c680de-33e4-4dd0-a14c-7cfcb3519db7|c309de17-c0f8-40a9-913b-782130cda2bc|a53d4ebd-1e87-4ad8-81c3-9470c1cf9462|82983a9e7e4b5051c4e50fcc501ca72d0b6e475680ae9dcd1197e4dcb3c93bd7|5839, 360|write (preview=true)|
|121051E|1cffbfd1-1b33-452c-8cf8-13456cc3664f|319e662b-1585-4553-b9d4-3462c5291df5|ed17177f-344e-49cd-8f9e-6bc5cee157d9|ed7e2528ca78f6b3f96540631f06ea07a1b8ced46506378e751efcc20c2569d3|6303, 358|write (preview=true)|

### Expected global clause blocks (existing stored university text) and diagnostic outputs
- 0100199 · a9c8f7dd-5af4-4ea8-868c-c893c16489f1 · b885ae4d-ca58-4c8b-886a-f0947b76c13b · 54d1e11a5453e61a053a35cabdd5069a19be3f54ebbb66f3a4183ac0dc9cb03b · To qualify for admission to Honours, students need to have completed: / Achievement of a minimum Weighted Average Mark (WAM) of at least 70.00 / Completion of 144 credit points in a Bachelor of Arts and Bachelor of Advanced Studies (Politics and International Relations) degree including completion of a major in Politics and International Relations and a second major* / Satisfy any additional criteria set by the Faculty of Arts and Social Sciences / Admission is competitive and meeting the above is not a guarantee of entry. / * Those with a single major of study may be eligible to apply for a different appended honours degree.
- 088318F · 7f073272-e989-42bd-83dc-e46ab9d9ecd9 · b885ae4d-ca58-4c8b-886a-f0947b76c13b · 7bf5ad7b04a294594a0ec9fc3f3cf1e71634d50ffd6ad90bb4d27a712648bd7e · Admission to the Master of Interaction Design and Electronic Arts requires: / a bachelor's degree from the University of Sydney or an equivalent qualification with a credit average mark across all units; or / completion of the requirements of the embedded graduate diploma; or / completion of the requirements of the embedded graduate certificate with an average mark of at least 70.
- 106361E · 8dcebdf8-ac21-4847-b4c6-987975792b92 · b885ae4d-ca58-4c8b-886a-f0947b76c13b · 90ccf39ab8f46eb667c7345d75ff1fbc9b57162da895fc960fa0c10ab3b85dcd · Admission to candidature for the Graduate Diploma in Social Justice (Human Rights) requires: / a bachelor's degree with a minimum 60 percent average calculated over the whole degree, from the University of Sydney, with a major in the humanities or social sciences, or an equivalent level of performance in an equivalent qualification; or / completion of the Graduate Certificate in Social Justice (Human Rights) with a minimum credit (65 percent) average, or an equivalent qualification.
- 118432G · b42e98b3-a818-4f26-9160-98b11b757fe2 · b885ae4d-ca58-4c8b-886a-f0947b76c13b · 1856601a617d4d86e9dcb929e4786a94e27a2b9755deab0b12746fa0ff2a560f · (i) a bachelor degree or higher in a cognate discipline from the University of Sydney or equivalent; OR / (ii) a bachelor honours degree or postgraduate qualification in a non-cognate discipline from the University of Sydney or equivalent qualification; OR / (iii) a bachelor degree in a non-cognate discipline from the University of Sydney or equivalent qualification, and professional experience equivalent to two years full-time, in a field considered by the Faculty to be appropriate to the program of studies.
- 118468F · c309de17-c0f8-40a9-913b-782130cda2bc · a53d4ebd-1e87-4ad8-81c3-9470c1cf9462 · 82983a9e7e4b5051c4e50fcc501ca72d0b6e475680ae9dcd1197e4dcb3c93bd7 · (i) a bachelor degree or higher in a cognate discipline from the University of Sydney, or equivalent; OR / (ii) a bachelor honours degree in a non-cognate discipline from the University of Sydney or equivalent qualification; OR / (iii) A graduate certificate or a graduate diploma in the same stream as that in which the applicant wishes to proceed, or equivalent.
- 121051E · 319e662b-1585-4553-b9d4-3462c5291df5 · ed17177f-344e-49cd-8f9e-6bc5cee157d9 · ed7e2528ca78f6b3f96540631f06ea07a1b8ced46506378e751efcc20c2569d3 · For admission to this course, you should have a bachelor's degree or higher from the University of Sydney or equivalent qualification. / Applicants who do not meet the requirements for admission into the Master of Sustainability may wish to consider applying for entry into the Graduate Diploma in Sustainability or the Graduate Certificate in Sustainability .
- 055691B · 6c6adf39-213d-476e-a328-9495b9719f5b · 83676820-d8ad-4c87-aa62-57d4ef430e20 · d0e2d2923e6cbd99cea887bc24f06c987601605dd27aa1abf12ce74f1514b03b · To qualify for admission to Honours, students need to have completed: / Achievement of a minimum Weighted Average Mark (WAM) of at least 70.00 / Completion of the Bachelor of Design Computing / Satisfy any additional criteria set by the Sydney School of Architecture Design and Planning. / Admission is competitive and meeting the above is not a guarantee of entry.

### Controls
079224J broad false positive, mandatory additional prerequisites; narrow NO_START_HEADING. 083645J audience hold; 108337M narrow no start, broad audience hold. 006430G and 086045J active retained rows never rewritten. No draft-specific signed container job exists, no typed output comparison or switch.

### Exact preflight log (observations, NOT an admission manifest)
```json
{
 "guards": [
  {
   "canonical_name": "Adelaide University",
   "id": "de2201a1-69ee-40ff-b6aa-0e54e535e6c0",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Alphacrucis College",
   "id": "cb666a5e-3874-45b9-9e77-588cd9f750ab",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Australian Catholic University",
   "id": "030992c3-72c6-452d-8a3b-10ceb0fd77f2",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Australian College of Applied Professions, ACAP University College",
   "id": "ac672bf2-086b-4d9f-8aa6-6f3057f58a51",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Australian Film Television and Radio School",
   "id": "ba4385a8-3d29-49ed-a779-ba30cb4b469f",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Australian National University",
   "id": "e47a940d-186f-4a17-bb22-2b794b73248c",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Australian University College of Divinity",
   "id": "11e427cd-da7a-4f6f-b18a-99426b4d3b25",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Australian University of Theology Limited",
   "id": "95a1f220-4617-4ea1-81e5-b50debd72404",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Avondale University",
   "id": "fd815678-46ec-49f1-bcc4-ac9b5880d76c",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Bond University Limited",
   "id": "739948f6-6338-4ee9-8d0c-a8c8e953c29d",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Central Queensland University",
   "id": "f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Charles Darwin University",
   "id": "6f5cb7f7-7c70-4c06-970f-f368c3a786e2",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Charles Sturt University",
   "id": "f34fae5e-b5b9-4c82-a6ca-44bf0803020e",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Curtin University",
   "id": "982fb12f-41ed-4358-9d1b-d7422b3089dd",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Deakin University (Deakin)",
   "id": "c5c5d225-3d4c-4e41-8275-78eddd261073",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Edith Cowan University",
   "id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Excelsia University College",
   "id": "c537423d-028a-4b06-b135-003f2c6c393d",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Federation University Australia",
   "id": "9cc8ef21-52ec-4c18-849a-598ba1072459",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Flinders University",
   "id": "0a42da16-8df1-4439-a929-4dfdd04b6d83",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Griffith University",
   "id": "36086f5e-9fe0-4878-aa40-1897a7d8cb24",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "James Cook University",
   "id": "fe6af182-f5ca-4a3c-bfb4-b0773ff1b113",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "La Trobe University",
   "id": "4f86e09a-557c-4544-a0a3-3eb5dc8468a9",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Macquarie University",
   "id": "188103a5-1aba-4f99-bd3e-0416659086d3",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Monash University",
   "id": "543b87b8-f0dd-4bc7-80d6-76252cfaabec",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Moore College",
   "id": "a2a42020-d3ed-495d-8bb6-7418253260af",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Murdoch University",
   "id": "fbe38fea-5f2c-4946-9097-1de27ea0940f",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "National Institute of Dramatic Art",
   "id": "ec5e44d4-33c9-4d0f-89b1-02fce066d591",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Queensland University of Technology",
   "id": "2c4f515c-c146-4e90-ba8a-294130aa1f40",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "RMIT University (RMIT)",
   "id": "8e1adb6c-e069-43db-9584-bd054255e702",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "SAE University College",
   "id": "141c895b-9fd5-4c10-9427-bf457593de37",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Southern Cross University",
   "id": "f30cd2cd-01fc-458e-a061-b7aa5faa8a00",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Swinburne University of Technology",
   "id": "349da14b-66b1-4c57-9dfd-6f9c36412432",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "The University of Melbourne (UniMelb)",
   "id": "de6d32b0-f91b-4dd0-a3da-a542f1aba5f2",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney",
   "id": "1822b40a-8b13-44dc-8c37-106ae31bb447",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "The University of Notre Dame Australia",
   "id": "dce54a01-39c1-4bdf-877d-b67da3afc81e",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "The University of Queensland",
   "id": "e55396d2-869a-46ef-9d17-841c7eab1313",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "The University of Sydney",
   "id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
   "heading": false,
   "footnote": false,
   "currency": true
  },
  {
   "canonical_name": "The University of Western Australia",
   "id": "9109fe0c-9f44-4e2d-a136-eb00dec24701",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To",
   "id": "fec52f92-a8a3-4de8-a862-06f355e4e2f7",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of Canberra",
   "id": "0e1532b8-de30-4761-87fe-460684608633",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of Divinity",
   "id": "f4ed3151-b81e-46d9-8a6c-d7e302ab63ae",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of New England",
   "id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of Southern Queensland",
   "id": "551383f9-7732-4588-a843-dd2b97c13f6f",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of Tasmania (UTas)",
   "id": "719403bc-6957-4d21-af69-2b3b102df578",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of Technology Sydney (UTS)",
   "id": "9d22a19e-c3f7-4012-b738-17bc0b481e7f",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of the Sunshine Coast",
   "id": "42ea5eb7-d243-4e4d-a780-22858a090377",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "University of Wollongong",
   "id": "62e61a02-9fcb-4c5e-bb11-1c43bed6eee6",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "UNSW Sydney",
   "id": "22657140-1cb0-4fa7-91df-90518ea8b35b",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "UQ College Limited",
   "id": "4d6daad6-d58d-43b3-ad22-9a5571aa4048",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "USQ - Sydney Education Centre",
   "id": "58238b5c-07df-4140-b90f-0280f925f0c7",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Victoria University",
   "id": "bac82321-ded7-4e10-a71d-b18f3ae4d1c7",
   "heading": true,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Victoria University",
   "id": "0f5373c8-d724-4303-9267-739530a5ce53",
   "heading": false,
   "footnote": false,
   "currency": false
  },
  {
   "canonical_name": "Western Sydney University",
   "id": "1719c3ba-1ddf-483e-935e-c750124ba99c",
   "heading": false,
   "footnote": false,
   "currency": false
  }
 ],
 "existingHeadingSamples": [
  {
   "p": "UNSW Sydney",
   "id": "22657140-1cb0-4fa7-91df-90518ea8b35b",
   "rows": [
    {
     "course_code": "000725G",
     "course_id": "88be80f5-98a3-45dc-916e-f9f62380b55c",
     "evidence_id": "5e37d3ed-d39e-42c4-88ca-1d6ea8f83512",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "000731J",
     "course_id": "4fa8a5ea-b69f-4170-8ca0-c8275096c2f9",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "000734F",
     "course_id": "3ae13d92-9a51-47f5-97bb-d5ec6fb8731e",
     "evidence_id": "b09620a7-bbf4-4536-b1b7-27b91a899f7f",
     "job_id": "f885ceb7-663b-4a39-b23a-aa1d4b125751",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000812G",
     "course_id": "9bd32d4b-e692-4380-b568-d62e0f49f12f",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "000845K",
     "course_id": "ad4305c2-f66a-4d69-a792-72c5b5fef50e",
     "evidence_id": "52e2b237-d5e1-443d-b1b5-e5590281b1b2",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "000985J",
     "course_id": "62476958-9406-4e17-95f8-e0acb32ab5f3",
     "evidence_id": "c2cd0f7b-68d0-40be-9d09-992dc26c26de",
     "job_id": "d8796fb6-a64b-4819-84fa-8770c9aa4ee4",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000986G",
     "course_id": "09749acf-1687-414c-9f5a-004f15c03a5e",
     "evidence_id": "ad77e9a5-dcaa-4bb9-bf51-1fdb92bd56b0",
     "job_id": "994a0d56-0111-4989-85a8-60c5c4d6fdba",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000988F",
     "course_id": "4f0c7d69-b300-4d55-a0e7-41b729c403b2",
     "evidence_id": "9b667deb-c979-4e78-a4a8-f7fea4b6806d",
     "job_id": "994a0d56-0111-4989-85a8-60c5c4d6fdba",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000998D",
     "course_id": "e77fcc83-fec9-4f8f-a5a7-a507c9742482",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "000999C",
     "course_id": "05da27eb-1cbb-413f-96f8-153f4330c141",
     "evidence_id": "042b43a9-f291-4303-bc12-8e609412c053",
     "job_id": "81f978af-db10-4957-85f6-c1e8923b95af",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  },
  {
   "p": "Flinders University",
   "id": "0a42da16-8df1-4439-a929-4dfdd04b6d83",
   "rows": [
    {
     "course_code": "002644C",
     "course_id": "30ead3b4-6bb9-46a4-ac63-c985ffa6f156",
     "evidence_id": "7ea2ad59-9b7d-4919-9dc4-9c680c925d5d",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "003371D",
     "course_id": "71bbd338-2eb8-41cf-808d-18a31e14cf07",
     "evidence_id": "7ea2ad59-9b7d-4919-9dc4-9c680c925d5d",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "005195K",
     "course_id": "40315210-b0f0-4eb8-ae2f-c2851254d955",
     "evidence_id": "cd88ab3b-882b-430e-9a80-e54af918a642",
     "job_id": "bfa93699-b955-42ef-8147-4808890a91d8",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "006809K",
     "course_id": "de58090e-ca45-46a1-9c02-48e1fb54dd81",
     "evidence_id": "9e0bce18-26d7-4fe6-9d8f-0ccabf0ea805",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0100688",
     "course_id": "3c47bcc1-db1c-49a7-bcaf-0429568643db",
     "evidence_id": "88fa0156-aad2-45c2-a906-d5a89d71c947",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0100689",
     "course_id": "9694a646-7bf7-4a9c-bb22-ba5de38e6b61",
     "evidence_id": "9183fb80-0dcf-4dfa-bdde-d4e2143d597c",
     "job_id": "f9ea282b-324a-4f1a-b2d2-3310d70e9001",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100838",
     "course_id": "13425f96-e8fd-4a24-a19f-c0545e3002f0",
     "evidence_id": "81a6873c-6e22-42f7-a6eb-126c5364f467",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0101988",
     "course_id": "aa90af9a-e61c-4f85-8b2e-41fd15e7f593",
     "evidence_id": "e4c3af09-fba0-4abd-aaf7-b4f73d3fcc22",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "010609F",
     "course_id": "46a5cfdc-e08c-4797-a876-9f77341d0176",
     "evidence_id": "fc9e3fb2-7894-4530-90d6-e95e2b12ef11",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "010651D",
     "course_id": "f8ff9f56-9f8b-4686-8cdd-99f8a2d5312f",
     "evidence_id": "124442d9-4ce4-41ad-b9d5-9381aadbc14c",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    }
   ]
  },
  {
   "p": "The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney",
   "id": "1822b40a-8b13-44dc-8c37-106ae31bb447",
   "rows": [
    {
     "course_code": "000628G",
     "course_id": "65bcf31a-5b72-4f0b-9928-35675d920bb9",
     "evidence_id": "759c05c7-cffa-40dd-bd18-97dee7f03c6f",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "000738B",
     "course_id": "797ffe84-428a-4fb2-bde3-70979b306cb9",
     "evidence_id": "759c05c7-cffa-40dd-bd18-97dee7f03c6f",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "001133A",
     "course_id": "d4b6bd87-5c1e-44c3-ac20-9985031ef533",
     "evidence_id": "e46fba15-8acd-4b7f-801e-0ad5f6658dd3",
     "job_id": "bf821d5f-6fae-4ea5-ac06-8e8806b4b857",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "001602K",
     "course_id": "a72ae9eb-cd23-46a4-880e-05f4cd3c94c5",
     "evidence_id": "e073995b-d2c2-404d-a0e4-d8854704f549",
     "job_id": "4d137cbd-c6ca-4a07-842e-aeffb8341e42",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "001603J",
     "course_id": "127ab5bd-a37b-46db-ad88-eeb51eaaeb97",
     "evidence_id": "874c9258-45c5-49a9-b7d1-7c14562fe094",
     "job_id": "bf821d5f-6fae-4ea5-ac06-8e8806b4b857",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "001608D",
     "course_id": "2b51f0e2-df59-4497-b2e8-ae40a63061e0",
     "evidence_id": "c813ac9c-5641-46d5-b19e-fd66d083677b",
     "job_id": "bf821d5f-6fae-4ea5-ac06-8e8806b4b857",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100265",
     "course_id": "9f136717-94ac-4080-8309-0dccec20b338",
     "evidence_id": "c02e22d6-1319-4951-aa88-57fa6ba773e3",
     "job_id": "4d137cbd-c6ca-4a07-842e-aeffb8341e42",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100471",
     "course_id": "feb0dffa-7e72-4106-ae81-22427c2ed6a8",
     "evidence_id": "4b5dc862-df88-46d1-8257-1ea3610009b1",
     "job_id": "21037d25-5af1-4f54-9b4c-4ce7034a8c3c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100760",
     "course_id": "13867fb4-08f6-4c24-8998-89b00be93f3a",
     "evidence_id": "718f9dac-ec0b-4df7-b9f9-bcf6e35aa1d1",
     "job_id": "21037d25-5af1-4f54-9b4c-4ce7034a8c3c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0101397",
     "course_id": "94be6616-4f80-4e24-b325-8f83347376d2",
     "evidence_id": "759c05c7-cffa-40dd-bd18-97dee7f03c6f",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    }
   ]
  },
  {
   "p": "Federation University Australia",
   "id": "9cc8ef21-52ec-4c18-849a-598ba1072459",
   "rows": [
    {
     "course_code": "0100320",
     "course_id": "8900d03c-d027-45db-908b-cf11997f129d",
     "evidence_id": "ff1cd1f3-78a1-4eaf-b36a-c1979a920812",
     "job_id": "670e49ce-2798-4537-b646-0eec6e594011",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100640",
     "course_id": "29d7bb90-dde5-46cf-9e80-e61a02c3c0d8",
     "evidence_id": "570882a8-7e1d-4c8a-89be-3041d81872f5",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0100646",
     "course_id": "1a5dbaa3-acfe-49e0-ae2a-daadf94b4660",
     "evidence_id": "4adb3dc0-092d-470b-9d04-783619a8c14a",
     "job_id": "670e49ce-2798-4537-b646-0eec6e594011",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0102153",
     "course_id": "40d3dcce-bb37-4e65-8cb7-3fdda0c1f255",
     "evidence_id": "047ce66e-ded2-4f70-92cc-07239898d928",
     "job_id": "670e49ce-2798-4537-b646-0eec6e594011",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "016654G",
     "course_id": "80c4e58a-29c5-459b-b441-abfcd9787ac6",
     "evidence_id": "81f1ef6b-b86b-409b-b19e-5b831b060a24",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "023229M",
     "course_id": "e5f795e2-986d-4551-8b81-3b1e22b22ec6",
     "evidence_id": "41dcb3f2-24e0-48b0-963b-21bab27c71ee",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "023232E",
     "course_id": "64de8920-8ff7-464c-a4e5-dd5a8ab911ba",
     "evidence_id": "f43db3ed-4401-4baa-aea1-d6ba2f9428ca",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "023234C",
     "course_id": "0ae12a21-3b53-4ed5-b1f7-fd7057ca9349",
     "evidence_id": "0d852672-45f2-47cd-8a9b-e8791a13803b",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "023235B",
     "course_id": "979ad349-4311-4022-a2d6-aa15060b3112",
     "evidence_id": "da9a659e-df04-4a4f-a9ae-6d2d5c9a1ea2",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "033922G",
     "course_id": "7ec1433a-8dc6-4120-ada5-37f03d1a83c3",
     "evidence_id": "7350e48a-5205-4c12-bfe4-6dc258828d5c",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    }
   ]
  },
  {
   "p": "Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To",
   "id": "fec52f92-a8a3-4de8-a862-06f355e4e2f7",
   "rows": [
    {
     "course_code": "0101786",
     "course_id": "7bbc6bc7-8e25-48de-9bdd-fe6d21fc40c4",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "088180G",
     "course_id": "bbb8c59d-dec8-4681-a696-39dbd3ffb164",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "088476C",
     "course_id": "f385f9ba-ffb7-4102-a449-ad42db2acce6",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "089925G",
     "course_id": "1f82af54-828c-4019-ae0d-a620bff07553",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "089927F",
     "course_id": "3543a1c6-7b74-4ec9-8396-23d95ab63dc0",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "089932J",
     "course_id": "51b27099-8086-4c68-9b9f-04c74af883f6",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "090245M",
     "course_id": "3a8f640e-f9ed-465c-8136-7ce6c79ac051",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "090247J",
     "course_id": "23ecc142-1990-4eaf-a2f8-f39d73988924",
     "evidence_id": "246fc069-598f-4fd7-a688-188bc2338d69",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "090254K",
     "course_id": "274b13b9-c3a1-464a-8ff2-f25192a289ae",
     "evidence_id": "76ad255f-7ab7-455c-a178-8f3eb77760e2",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "090257G",
     "course_id": "d5a261de-a063-4f56-898e-65e9635cdc8e",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    }
   ]
  },
  {
   "p": "The University of Queensland",
   "id": "e55396d2-869a-46ef-9d17-841c7eab1313",
   "rows": [
    {
     "course_code": "002042G",
     "course_id": "8be0671b-75ea-4fd6-9e3c-32ad419d650a",
     "evidence_id": "a278afb3-6a2e-438f-8e92-f77bcb53f380",
     "job_id": "6b06f310-1e7c-4f6f-9734-18de5ee471a9",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100213",
     "course_id": "1f5b3e12-5786-46c7-ab58-2c43a5da5d68",
     "evidence_id": "07f88387-3d20-4ed2-bd79-48d10caf44c8",
     "job_id": "ab6138a0-e5be-47fd-bfcf-90f00462c2dd",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100214",
     "course_id": "20b0d829-1206-46c7-a26c-0d986481da23",
     "evidence_id": "b9f072f8-a747-44dd-8f74-19ddc5c6aa50",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0100215",
     "course_id": "7481002d-dfd9-464c-a6d8-ba127c682109",
     "evidence_id": "52565111-7302-466a-9082-a905d1f9aa11",
     "job_id": "ab6138a0-e5be-47fd-bfcf-90f00462c2dd",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100216",
     "course_id": "337b90a6-0329-4ff0-9ecb-0cc1539b38e1",
     "evidence_id": "f13c5245-5fc8-4bdd-9a3b-8055403abd21",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0100690",
     "course_id": "b8663d19-0920-4994-8292-299563ffa39e",
     "evidence_id": "2d56ac3f-4028-4f96-87a1-731a8985d6df",
     "job_id": "6b06f310-1e7c-4f6f-9734-18de5ee471a9",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100691",
     "course_id": "cc4c0c03-4cc5-49cd-8164-d05684a9721b",
     "evidence_id": "07327b2f-6827-4434-b499-e6c61f6d3d82",
     "job_id": "6b06f310-1e7c-4f6f-9734-18de5ee471a9",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100693",
     "course_id": "ba25e5c2-e8da-425f-bd5a-2df515dae0de",
     "evidence_id": "8557f62c-0519-4feb-ba33-854b52c751a6",
     "job_id": "6feac3ac-a49e-49ef-b234-59ed4d993c68",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0100883",
     "course_id": "389556b5-d2f0-4c87-b1b8-ce08c63d8346",
     "evidence_id": "91e6af41-be77-4f21-972c-e9aa977712a0",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0101740",
     "course_id": "d392bf22-c661-4ef2-a02f-7df3f228760c",
     "evidence_id": "9e306097-cff8-4766-a557-0e58be386ed3",
     "job_id": "6b06f310-1e7c-4f6f-9734-18de5ee471a9",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  },
  {
   "p": "Australian Catholic University",
   "id": "030992c3-72c6-452d-8a3b-10ceb0fd77f2",
   "rows": [
    {
     "course_code": "001300B",
     "course_id": "3eba7c00-63e7-4880-9d66-c4820a68cecb",
     "evidence_id": "f50ecbe2-04a9-4a78-ad18-85195141bcd7",
     "job_id": "7020c506-4346-4251-863d-fec4309a1531",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0101324",
     "course_id": "a7950d66-4975-46e6-859b-876ff76e1366",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "0102077",
     "course_id": "aa70a55b-c859-4b17-be39-0d7bb054f2ab",
     "evidence_id": "f995e50a-fc98-404f-80bb-761ff2a5c482",
     "job_id": "2ca78a95-d9ea-4df9-9a29-d91da1e69121",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0102084",
     "course_id": "587ccc19-652f-45d1-a460-e950c4c050a5",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "017635C",
     "course_id": "bb5028db-8524-41e4-b4a9-42b055fb77fe",
     "evidence_id": "8bf1187a-1542-41a1-826b-ec5636f8860e",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "040836B",
     "course_id": "a8d48837-dd88-4f61-b388-ef16bbca8130",
     "evidence_id": "c9479292-94c4-4d2b-86a8-418b7eaf2551",
     "job_id": "5a077f0f-0892-4a63-bb3b-2d335ee37f9c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "051777F",
     "course_id": "fdaebf53-f61c-490b-bdfa-d532d0f8962b",
     "evidence_id": "00b57292-b1f0-405c-9516-bd6401d07abd",
     "job_id": "2ca78a95-d9ea-4df9-9a29-d91da1e69121",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "063890F",
     "course_id": "0c5cf5c1-47c5-458f-a031-e722f0dab6d7",
     "evidence_id": "b39542d4-3cc7-492d-9f1a-24fcbeb39c96",
     "job_id": "29d561fe-40c8-41f3-b2ce-7ecc6d0c6d46",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "068238E",
     "course_id": "93777518-04b7-4421-b38c-c6ce7780d9b3",
     "evidence_id": "958c9cab-4bc6-4b75-a0f2-f900a3c777a9",
     "job_id": "a4cb3294-39a6-4f75-88c6-6d979f48874c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "069051G",
     "course_id": "c05ade3b-47df-49f1-86bf-6c8d19fb68dd",
     "evidence_id": "8e3cc5f9-750c-48fa-a4ce-6fc4ae409e3c",
     "job_id": "5a077f0f-0892-4a63-bb3b-2d335ee37f9c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  },
  {
   "p": "Charles Sturt University",
   "id": "f34fae5e-b5b9-4c82-a6ca-44bf0803020e",
   "rows": [
    {
     "course_code": "001257M",
     "course_id": "2f9d66f3-f1c4-48e3-bbf8-df57e8b89367",
     "evidence_id": "9daf041d-781f-4744-8293-f172f96a8456",
     "job_id": "809662de-9bb7-45c7-b219-fec3ea767809",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "007607A",
     "course_id": "87d8e319-c21b-46c6-b984-7636d792c79f",
     "evidence_id": "ccc98c9b-f0fa-46e0-af1d-768777cfb974",
     "job_id": "2de35d5b-e379-4c0e-b388-ba8a2bbdf4b1",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0101014",
     "course_id": "3a92d4e9-c3b6-4fcd-8a9a-05df1a789456",
     "evidence_id": "719ea75c-8557-48e5-a81f-84620d17fd56",
     "job_id": "1e515f49-ee41-4e51-934e-0fd8b46c45c7",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0101018",
     "course_id": "6790669f-35b8-4984-b3b1-d2ac1a55ff06",
     "evidence_id": "db07db9a-b085-4afc-b605-00a8ac28bc63",
     "job_id": "1e515f49-ee41-4e51-934e-0fd8b46c45c7",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0101020",
     "course_id": "bcf1844c-16ef-4f4e-bd5d-1ad8808473a6",
     "evidence_id": "c620935c-7823-4cff-84f3-02d48a34d645",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "010599C",
     "course_id": "430bf400-c8c0-4e39-8a4f-1150dd7ff738",
     "evidence_id": "657311c6-f0c9-4752-8c81-cf2ac04fda53",
     "job_id": "507b26ba-af23-4e03-b478-490ec046a5c5",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "011994F",
     "course_id": "4bba1600-effc-4986-8bce-1053e1bd05b9",
     "evidence_id": "4691471e-6ab7-465d-ac6a-09a3e06b439a",
     "job_id": "a9f8fa09-8eef-4000-b0ef-0ec364b54744",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "012005G",
     "course_id": "562291b7-a86d-4093-83b3-5e35c7faa93d",
     "evidence_id": "5d0b0d53-c847-440c-86dc-df0d833fa97d",
     "job_id": "a9f8fa09-8eef-4000-b0ef-0ec364b54744",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "012006F",
     "course_id": "e17161a8-d1ba-4925-be66-005c23459d63",
     "evidence_id": "f3a9fd05-0d16-4e80-9d52-c058fe6f04ab",
     "job_id": "1e515f49-ee41-4e51-934e-0fd8b46c45c7",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "016828B",
     "course_id": "146fc55b-5f03-4162-b632-88cd910e4ef4",
     "evidence_id": "bbe44469-75ef-4c0a-a92e-761385031a78",
     "job_id": "5747e054-3577-407c-af22-5acdb2a03c59",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  },
  {
   "p": "Victoria University",
   "id": "bac82321-ded7-4e10-a71d-b18f3ae4d1c7",
   "rows": [
    {
     "course_code": "0101340",
     "course_id": "8a5c2a19-0166-4135-ab63-940fdcb15266",
     "evidence_id": "ed8de0c1-2c61-456e-a6c3-bad010e015f9",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "012133K",
     "course_id": "6129db4f-2186-46f6-a3fd-b81149893b99",
     "evidence_id": "0e755110-1e90-4c87-a2da-3d2ce9b122ce",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "043882E",
     "course_id": "ad714075-3bc0-4e9f-b24b-39f0e3b695eb",
     "evidence_id": "7b24550b-4b8f-4091-a967-c99c654a270b",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "064447F",
     "course_id": "97d463d4-928d-4ec3-9112-5b1a4a56938b",
     "evidence_id": "ef9cd7d7-c437-4ac9-b016-1cc1bf69c96e",
     "job_id": "41e7ba5f-c6f6-4052-be56-c9db822878e7",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "069742C",
     "course_id": "03abc7cb-079b-41a7-88f7-8bca144ecfd0",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "075216G",
     "course_id": "93b97be2-f7f3-4650-a389-e953c2dddc04",
     "evidence_id": "b13c5ae6-7048-422a-8afb-6eb6a65ed138",
     "job_id": "acabbb6f-a3b0-4b8d-8a77-f976656d06e0",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "075552C",
     "course_id": "0f2607cf-24dd-4372-94c8-200dd20f22a7",
     "evidence_id": "f7b5cd36-1891-44f7-a940-70a7ec8ae03a",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "077582C",
     "course_id": "4e2aeb4c-202a-4f06-877e-9bccace4d465",
     "evidence_id": "8f95d918-8a70-4a2c-94a1-025b397ff463",
     "job_id": "389349c4-8ca8-449d-ae10-dd130fd33877",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "077776D",
     "course_id": "670045d7-6d05-4efb-8625-8f112ec5af87",
     "evidence_id": "47fff429-4d90-44df-9a98-d279fbba39a4",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "077998A",
     "course_id": "c227240a-91e0-4b22-9ca1-a344447a95da",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    }
   ]
  },
  {
   "p": "James Cook University",
   "id": "fe6af182-f5ca-4a3c-bfb4-b0773ff1b113",
   "rows": [
    {
     "course_code": "0100968",
     "course_id": "cd0dc927-f731-4cbb-95de-f2e78917d5ff",
     "evidence_id": "7a97b281-4f3f-4fae-84b4-686d42460fa3",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "0101385",
     "course_id": "d8cbe266-5aa0-4935-9961-b7be81b0d53b",
     "evidence_id": "f29c61d5-1245-4d9a-9fcd-3621a552d723",
     "job_id": "a5274298-ef7d-4100-852b-3512fa005f02",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0102134",
     "course_id": "f4910445-2c08-4c8b-bc72-36f99b993f44",
     "evidence_id": "7801a1e5-818b-4f47-b1d8-94f94856ab15",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "010351E",
     "course_id": "935ef0dd-b8d2-4ebe-be62-fa2c2857caf4",
     "evidence_id": "b090611c-58a5-41cf-9b07-9b3044dda2a1",
     "job_id": "5c67d50b-28b5-4bc5-9a29-4c5fc32bf706",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "010441C",
     "course_id": "07d9e5df-d4d2-4763-bb76-5839029a44ab",
     "evidence_id": "ae86475f-8dbd-42d1-85a9-f5e25b847fcb",
     "job_id": "5c67d50b-28b5-4bc5-9a29-4c5fc32bf706",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "013245E",
     "course_id": "bb410144-445b-478e-b15a-3b0253cd0124",
     "evidence_id": "2bbd96fe-0ac2-4362-8dad-2606fa7e964f",
     "job_id": "6e799c50-7aca-4298-b95b-81373cadd334",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "031833B",
     "course_id": "40f9feaf-fa4d-4684-867e-e8682f9be9ab",
     "evidence_id": "ef774fd0-7f49-4169-a69f-c2c69b4c69bc",
     "job_id": "43d11e71-1235-4ed5-8a96-dd368b513c13",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "044939G",
     "course_id": "2fa9c5b8-c7ba-43c8-85a3-4b4a402e0653",
     "evidence_id": "11160fcc-dc44-4e1c-9863-fec2d5a1565c",
     "job_id": "6e799c50-7aca-4298-b95b-81373cadd334",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "044940C",
     "course_id": "953c3091-dfae-4cdc-9606-9be440d28868",
     "evidence_id": "93de2ce4-c92c-4b07-b37b-000cedc71646",
     "job_id": "18b67306-638b-4b58-9790-aa957c654c85",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "046079G",
     "course_id": "cbb08b31-a82c-4776-a281-37b4c29f6439",
     "evidence_id": "6bf48824-19ce-4e62-a1c9-3c0c11f6a3c6",
     "job_id": "6e799c50-7aca-4298-b95b-81373cadd334",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  },
  {
   "p": "University of New England",
   "id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "rows": [
    {
     "course_code": "000379J",
     "course_id": "d359f3ef-1965-43b5-ac21-53bc807cda37",
     "evidence_id": "523ea7d5-72f8-46ab-9dc5-6c60ba536c7f",
     "job_id": "6d1663fc-3e96-48e1-9944-75684023fe0c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000380E",
     "course_id": "cf6c76a8-df16-47ad-8e18-efe9240d85ee",
     "evidence_id": "59eeea5f-2861-468b-b10c-c68de22e8bce",
     "job_id": "6d1663fc-3e96-48e1-9944-75684023fe0c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000446C",
     "course_id": "139e3e0b-6fc1-4f27-9f90-681a5ade9e3e",
     "evidence_id": "afc2aed5-6543-4aca-9846-4281abdfbb40",
     "job_id": "6d1663fc-3e96-48e1-9944-75684023fe0c",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "000452E",
     "course_id": "b16e4ae1-48f0-4db4-8eba-a76e91eb26d2",
     "evidence_id": "7f14e862-5082-4787-900e-79fffe3ba7dc",
     "job_id": "900d2dbf-fd7a-420f-a1fa-f48397ee1658",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "006338C",
     "course_id": "efde9968-9de4-4391-83d8-be2cdfc4ce26",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "012925M",
     "course_id": "2895adca-5232-46ee-92ad-6e710f34d3d5",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "012927J",
     "course_id": "70deb686-5954-4c60-ab35-24956c4bde5b",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "016022G",
     "course_id": "c936acad-64d0-4bd4-af38-7d7a4c5863a3",
     "evidence_id": "178dc4d2-5ff0-46fa-b8ff-85e2d6387075",
     "job_id": "900d2dbf-fd7a-420f-a1fa-f48397ee1658",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "016049G",
     "course_id": "a0e43529-2afa-4b95-90c3-66ec1ff54f9a",
     "evidence_id": "cdc85dbc-cfb4-422a-9f08-76eef32de225",
     "job_id": null,
     "reason": "IDENTITY_NOT_THIS_COURSE",
     "clause": null
    },
    {
     "course_code": "017603M",
     "course_id": "c687b8e7-aa66-4cd9-9a5a-0ab60318370b",
     "evidence_id": "2025afd5-382e-4ac7-8754-7e610554aae9",
     "job_id": "cccd99ea-990b-439f-935f-03b390868d01",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  },
  {
   "p": "Edith Cowan University",
   "id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "rows": [
    {
     "course_code": "0101100",
     "course_id": "c24ae038-e124-4af4-b49f-45e89b8af352",
     "evidence_id": "a8510272-3588-4a9c-a27d-e4366f7c8dea",
     "job_id": "dc59f661-2c35-4a03-8bb6-b30b57de9032",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "0101900",
     "course_id": "371639c7-9582-4032-bb86-14194de73e4f",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "0102000",
     "course_id": "86929dba-3e67-4a99-8c68-27b232c5fbdb",
     "evidence_id": "89e12cd6-b4dd-4d9e-8297-b4eccca5ce48",
     "job_id": "780fe38c-11d4-4a69-94b0-10d768034182",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "017465E",
     "course_id": "a69b4cd7-8383-4760-b312-fc23194e3962",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "050058A",
     "course_id": "eb3438e8-7674-4570-abb4-3d5db1de7617",
     "evidence_id": "b95f9948-643f-4d0a-a932-48e208edb3e8",
     "job_id": "dc59f661-2c35-4a03-8bb6-b30b57de9032",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "065186C",
     "course_id": "89b2bf0d-7008-47cd-b111-d17163b074cf",
     "evidence_id": "94450c0a-5992-44ee-b44e-4feecf40f783",
     "job_id": "ae367c68-1a72-4b5a-8168-39b071591c76",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "071519C",
     "course_id": "f59062d0-2a15-480f-ace5-18aacb93c56d",
     "evidence_id": null,
     "job_id": null,
     "reason": "NO_BOUND_PAGE",
     "clause": null
    },
    {
     "course_code": "079123C",
     "course_id": "87852bf8-5b39-4ac1-8008-608e3c43d1cf",
     "evidence_id": "8acf9af6-e742-43de-8b61-0867121f0040",
     "job_id": "780fe38c-11d4-4a69-94b0-10d768034182",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "079125A",
     "course_id": "87bb67be-c033-4a53-b40e-1a196213bf0c",
     "evidence_id": "fdded8e3-2901-4fff-8e7f-cdde08c5f01b",
     "job_id": "780fe38c-11d4-4a69-94b0-10d768034182",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    },
    {
     "course_code": "083181C",
     "course_id": "c60ed990-2a5d-4c21-b955-872d45f3402d",
     "evidence_id": "ca326e95-0338-48f6-9f99-8d885d17b3f0",
     "job_id": "ae367c68-1a72-4b5a-8168-39b071591c76",
     "reason": "CURRENCY_RULE_NOT_SET",
     "clause": null
    }
   ]
  }
 ],
 "footnoteDiagnostics": [
  {
   "course_code": "000379J",
   "provider_id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "e": "523ea7d5-72f8-46ab-9dc5-6c60ba536c7f",
   "j": "6d1663fc-3e96-48e1-9944-75684023fe0c",
   "content_hash": "f91647dc407ef17a21f5db48e84056f636f3d26359dffb59fd1b0cad36715548",
   "marks": [
    "\\*",
    "†"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 2,
    "start_line": 214,
    "heading_line": 241
   },
   "candidate_clause": null
  },
  {
   "course_code": "000380E",
   "provider_id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "e": "59eeea5f-2861-468b-b10c-c68de22e8bce",
   "j": "6d1663fc-3e96-48e1-9944-75684023fe0c",
   "content_hash": "2238de55623db2bf2009e5ee47b46519e4fb22e0254e4e10a9aec8c25a85680f",
   "marks": [
    "\\*",
    "†"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 2,
    "start_line": 212,
    "heading_line": 240
   },
   "candidate_clause": null
  },
  {
   "course_code": "000446C",
   "provider_id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "e": "afc2aed5-6543-4aca-9846-4281abdfbb40",
   "j": "6d1663fc-3e96-48e1-9944-75684023fe0c",
   "content_hash": "64ae83f7f63bfa95acb3fff35f400ba7a0e7effff9f3e38275a46a6cafa5c32f",
   "marks": [
    "\\*",
    "†"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 2,
    "start_line": 215,
    "heading_line": 244
   },
   "candidate_clause": null
  },
  {
   "course_code": "000452E",
   "provider_id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "e": "7f14e862-5082-4787-900e-79fffe3ba7dc",
   "j": "900d2dbf-fd7a-420f-a1fa-f48397ee1658",
   "content_hash": "14c3afb3afee8d4c995db1f2c5be4f9124ad56c06e9e7be58d9ef71c44d0c5f2",
   "marks": [
    "\\*",
    "†"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 2,
    "start_line": 213,
    "heading_line": 242
   },
   "candidate_clause": null
  },
  {
   "course_code": "016022G",
   "provider_id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "e": "178dc4d2-5ff0-46fa-b8ff-85e2d6387075",
   "j": "900d2dbf-fd7a-420f-a1fa-f48397ee1658",
   "content_hash": "c4192b9ea4169f98896336462b40db7d0d3fbafc8ecbfb6d90004af1a896fc43",
   "marks": [
    "\\*",
    "†"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 2,
    "start_line": 213,
    "heading_line": 241
   },
   "candidate_clause": null
  },
  {
   "course_code": "017603M",
   "provider_id": "fa0e0d13-838a-42ff-b6a3-9cea84bd80b2",
   "e": "2025afd5-382e-4ac7-8754-7e610554aae9",
   "j": "cccd99ea-990b-439f-935f-03b390868d01",
   "content_hash": "3fe3d66fbd93a2fb97636db7fafcfd29a50c9404cd44396e7978aae9de972329",
   "marks": [
    "\\*",
    "†"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 2,
    "start_line": 213,
    "heading_line": 241
   },
   "candidate_clause": null
  },
  {
   "course_code": "0101100",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "a8510272-3588-4a9c-a27d-e4366f7c8dea",
   "j": "dc59f661-2c35-4a03-8bb6-b30b57de9032",
   "content_hash": "f00a9fe612e2b2db8556bb1b392eb4d0ad3854895a340ab43ef5998cfb840ef9",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 9,
    "start_line": 306,
    "heading_line": 308
   },
   "candidate_clause": null
  },
  {
   "course_code": "0102000",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "89e12cd6-b4dd-4d9e-8297-b4eccca5ce48",
   "j": "780fe38c-11d4-4a69-94b0-10d768034182",
   "content_hash": "f520eb4cf5b6490da203ab313992f345338239fbd3a63a55b79f7d577ef32df2",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 7,
    "start_line": 121,
    "heading_line": 123
   },
   "candidate_clause": null
  },
  {
   "course_code": "050058A",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "b95f9948-643f-4d0a-a932-48e208edb3e8",
   "j": "dc59f661-2c35-4a03-8bb6-b30b57de9032",
   "content_hash": "7bb05f4a70d58237f71f66010858497d53cb2510100bc8f1c3790ebace0c083f",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 7,
    "start_line": 119,
    "heading_line": 121
   },
   "candidate_clause": null
  },
  {
   "course_code": "065186C",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "94450c0a-5992-44ee-b44e-4feecf40f783",
   "j": "ae367c68-1a72-4b5a-8168-39b071591c76",
   "content_hash": "f3d595676c869a39c72b3bdc5a6bc5a9732b75a2176e2ee42b488f15df556f89",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 9,
    "start_line": 294,
    "heading_line": 296
   },
   "candidate_clause": null
  },
  {
   "course_code": "079123C",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "8acf9af6-e742-43de-8b61-0867121f0040",
   "j": "780fe38c-11d4-4a69-94b0-10d768034182",
   "content_hash": "44c33f79a0b68925e30955b16c7d7fa842a08b076fb82a6136c2b17e337769ed",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 9,
    "start_line": 121,
    "heading_line": 123
   },
   "candidate_clause": null
  },
  {
   "course_code": "079125A",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "fdded8e3-2901-4fff-8e7f-cdde08c5f01b",
   "j": "780fe38c-11d4-4a69-94b0-10d768034182",
   "content_hash": "fb8ef4d07a1ed75307002b7652fcefc3db5bae1e61015d3f0afb02f373cdac2c",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 9,
    "start_line": 117,
    "heading_line": 119
   },
   "candidate_clause": null
  },
  {
   "course_code": "083181C",
   "provider_id": "fac03540-a412-4c76-a5ab-cd338d7760db",
   "e": "ca326e95-0338-48f6-9f99-8d885d17b3f0",
   "j": "ae367c68-1a72-4b5a-8168-39b071591c76",
   "content_hash": "ad9b512c507ff526e83bf5a671ac44d33a15323d89ccd3ae7ec6e0a3f809b501",
   "marks": [
    "\\*",
    "\\^"
   ],
   "currency_hypothetical_only": "FOOTNOTE_RULE_NOT_SET",
   "diagnostic_reason": "HEADING_INSIDE_BLOCK",
   "locator_detail": {
    "reason": "HEADING_INSIDE_BLOCK",
    "starts": 7,
    "start_line": 304,
    "heading_line": 306
   },
   "candidate_clause": null
  }
 ],
 "sydneyBlankBoundCohort": [
  {
   "id": "2f03bd7c-8b4a-46e3-a318-49e712145793",
   "course_code": "000682B"
  },
  {
   "id": "9fec0563-d268-4730-8176-02ea59ddfd8f",
   "course_code": "000705M"
  },
  {
   "id": "16cb674a-5587-4dd6-a71a-4bd98abe9b57",
   "course_code": "000706K"
  },
  {
   "id": "cee45a2c-3dea-434c-92b2-c3bc41067f3b",
   "course_code": "000718F"
  },
  {
   "id": "32520694-60f3-41b5-9a95-f44d31829e28",
   "course_code": "000719E"
  },
  {
   "id": "7404c0d0-daa2-42a4-b8b5-46395f9ad1cc",
   "course_code": "002748F"
  },
  {
   "id": "f6daf43f-fc67-407b-a38b-d2b80c1ea67b",
   "course_code": "003336G"
  },
  {
   "id": "61e23952-c62f-47fa-94b3-bc09216832db",
   "course_code": "006436A"
  },
  {
   "id": "a6c33d50-501d-4397-8c2d-a3a5169a673a",
   "course_code": "006441D"
  },
  {
   "id": "fa79e468-c025-4ab3-808b-a804f1c052e2",
   "course_code": "006443B"
  },
  {
   "id": "ff9ded9b-0af4-410d-9ebf-af01453b45c3",
   "course_code": "008402F"
  },
  {
   "id": "cf3c1f57-d6f6-4809-bc70-ca1efac88dee",
   "course_code": "008406B"
  },
  {
   "id": "5cfd777f-7c07-4150-8d7d-8cb1e0ce0298",
   "course_code": "008447D"
  },
  {
   "id": "096c33d2-9c45-4ada-9cc8-c7dc1e024a3d",
   "course_code": "008448C"
  },
  {
   "id": "b0b5fe06-d0b0-4265-9890-3aa9d31bc06a",
   "course_code": "0100162"
  },
  {
   "id": "d91b49cb-af3f-412e-a0e8-9f579429fa3d",
   "course_code": "0100199"
  },
  {
   "id": "2d1aa95d-b78b-48f9-bf7d-3a85e347623e",
   "course_code": "0101899"
  },
  {
   "id": "8ebaf945-34ef-4172-8461-1f8f2c2c6b4d",
   "course_code": "0102041"
  },
  {
   "id": "78ff0622-b2be-465c-850f-5b3d1854d971",
   "course_code": "0102152"
  },
  {
   "id": "25e4efed-4ccc-46f0-afe0-13cbd234f09c",
   "course_code": "012825D"
  },
  {
   "id": "411f56f0-d49b-40cf-a036-afdf7b1a25bc",
   "course_code": "012846K"
  },
  {
   "id": "4f2b83d2-17be-436d-81e8-bfbaa00baa92",
   "course_code": "012849G"
  },
  {
   "id": "f3d9ada3-05c1-413a-9c0b-449d23b537f2",
   "course_code": "016228D"
  },
  {
   "id": "be3d6340-af27-4574-9759-14e04d6649b0",
   "course_code": "016246B"
  },
  {
   "id": "4e5be3e6-90fe-4464-99ef-848cbb207dfd",
   "course_code": "017835F"
  },
  {
   "id": "7c3959ee-8cbc-4f59-bbce-873d74496d36",
   "course_code": "019184J"
  },
  {
   "id": "40466f06-f67f-4c81-920b-6646915e5dcd",
   "course_code": "022306M"
  },
  {
   "id": "966640e4-c9fb-4920-a262-c6243e0316bc",
   "course_code": "022312B"
  },
  {
   "id": "1cf0b068-3021-4038-b91c-201ac8263a48",
   "course_code": "023334K"
  },
  {
   "id": "c4f9a1d7-9812-45e6-aeab-3a533d1de061",
   "course_code": "025102K"
  },
  {
   "id": "b642322e-a8c3-4790-b92c-9cec7fb650cb",
   "course_code": "026956M"
  },
  {
   "id": "6a1c8424-2e88-4cc1-9b40-8daa1d2ae345",
   "course_code": "026957K"
  },
  {
   "id": "55f2bdb0-6645-4d00-be9a-ddc0ee95c136",
   "course_code": "027158M"
  },
  {
   "id": "b788e0d7-9d24-45fa-b6de-5c8a18f10d4c",
   "course_code": "032885D"
  },
  {
   "id": "a39cf5b9-1503-4226-a99f-7260eaaad9d9",
   "course_code": "036730B"
  },
  {
   "id": "ac2378af-eba1-4b50-ba8c-fe961e45989b",
   "course_code": "036741K"
  },
  {
   "id": "45731edb-2801-47ba-b816-5e470b1aaf60",
   "course_code": "036745F"
  },
  {
   "id": "acd488b8-b9c5-4bf6-a784-93b508bffc52",
   "course_code": "039030F"
  },
  {
   "id": "81f569e0-bad2-44c7-8bf9-36cd69de0f2e",
   "course_code": "039859E"
  },
  {
   "id": "6ac15398-0c48-434e-8b9b-eda3d831cb26",
   "course_code": "039860A"
  },
  {
   "id": "facaca46-04c5-4ac0-ada9-378eac5aceba",
   "course_code": "040575G"
  },
  {
   "id": "cf3da2d7-d6ac-4680-a2b6-d2a50b91052c",
   "course_code": "045007K"
  },
  {
   "id": "6ef5a416-21fc-4937-8aa7-5977d03d1eae",
   "course_code": "045008J"
  },
  {
   "id": "c7cf9bbd-1f94-4288-9ffa-92f01bc59ac7",
   "course_code": "045477B"
  },
  {
   "id": "ac9da21e-4974-438e-9c36-d8b6647566cc",
   "course_code": "047794F"
  },
  {
   "id": "a6cf2689-801f-4652-abf6-73702d5ae5e9",
   "course_code": "048509G"
  },
  {
   "id": "b45f3f0c-980c-4f4d-af25-e3dc8b1bacf9",
   "course_code": "050959G"
  },
  {
   "id": "3ae2f7ce-9e5c-4dfd-bbd1-c6bb263f1e2a",
   "course_code": "053423E"
  },
  {
   "id": "79dc864e-b827-4a06-8cda-168fbae85e97",
   "course_code": "053431E"
  },
  {
   "id": "ca199581-a8fa-4652-b500-39b0dbb98d62",
   "course_code": "053432D"
  },
  {
   "id": "9467b3dc-e3de-4f6c-aeae-6638227fb92e",
   "course_code": "053859K"
  },
  {
   "id": "ec083471-dd0d-4bc1-a391-2a8f7b0a5730",
   "course_code": "053863C"
  },
  {
   "id": "2068c133-36b9-43a6-b5bd-01bce1601175",
   "course_code": "053963K"
  },
  {
   "id": "27e95120-89f8-4dd4-aad1-87715351fa97",
   "course_code": "054757G"
  },
  {
   "id": "199d0026-317d-4b63-ac08-4bb94457cba7",
   "course_code": "054928E"
  },
  {
   "id": "c203a437-f6c7-4c26-a255-89ca41910e4e",
   "course_code": "055186G"
  },
  {
   "id": "ff302394-5e62-46bc-a0c4-9c01152ac45d",
   "course_code": "055314E"
  },
  {
   "id": "f9626410-2a40-4f0b-bf2f-7d3fd03b1f2a",
   "course_code": "055331D"
  },
  {
   "id": "2cf3a690-77fd-48cc-8185-86dacb750579",
   "course_code": "055332C"
  },
  {
   "id": "7d9cccec-28cd-4099-bf92-1a10180ede6a",
   "course_code": "055519C"
  },
  {
   "id": "ba35390a-7866-418e-9b30-08b829ac02d2",
   "course_code": "055548J"
  },
  {
   "id": "e582f2c3-7cce-4042-82c9-b10d015b2b15",
   "course_code": "055691B"
  },
  {
   "id": "08a3232a-c4bb-4264-a3e6-e5e8cd6a86c2",
   "course_code": "055693M"
  },
  {
   "id": "c87cae84-4743-4c23-b53c-feeb80661db2",
   "course_code": "057118D"
  },
  {
   "id": "1e0b83e4-6079-4344-ba4e-200c86bc71df",
   "course_code": "057896F"
  },
  {
   "id": "9fe2905b-38d1-4424-94c3-db7cf6c2c1da",
   "course_code": "057897E"
  },
  {
   "id": "30fd6a37-c2dd-45f6-806d-413f2e60f69b",
   "course_code": "058176G"
  },
  {
   "id": "b10a5739-b302-427c-9a9a-0332e614c400",
   "course_code": "058177G"
  },
  {
   "id": "592afd78-bd64-4c56-97e8-6259d428b621",
   "course_code": "058362F"
  },
  {
   "id": "754c517b-a8a7-47dc-a81d-0ba1d048f7ec",
   "course_code": "058374B"
  },
  {
   "id": "99ea0390-25fd-4c30-835a-733b5abb7b3e",
   "course_code": "058961E"
  },
  {
   "id": "4fdfffd5-2cde-4912-9b78-52f7141f9ee4",
   "course_code": "060614F"
  },
  {
   "id": "f4ad1a17-1356-4eed-b242-ac1ccbfcfb81",
   "course_code": "060615E"
  },
  {
   "id": "ec82edd1-9b86-4329-9003-27a5c61da4ff",
   "course_code": "060617C"
  },
  {
   "id": "176e7a41-c91e-4193-bf51-1ba8f71bfe63",
   "course_code": "060912G"
  },
  {
   "id": "0b759eac-906e-4063-ad8c-67075b69516b",
   "course_code": "060913F"
  },
  {
   "id": "8c202ee1-569a-4860-aac3-664288bf0545",
   "course_code": "061142C"
  },
  {
   "id": "f6479aaf-bcdb-4b1e-aa4e-cff179d655a4",
   "course_code": "061187A"
  },
  {
   "id": "ba6a6375-17f3-4ed4-80c1-c72210a5a9ef",
   "course_code": "061188M"
  },
  {
   "id": "68bfc11b-3640-42d4-8d4e-ae5055708f5b",
   "course_code": "061189K"
  },
  {
   "id": "528647b2-9f90-4354-b8ec-d127cdbaac2d",
   "course_code": "062483G"
  },
  {
   "id": "cc59e777-a5b5-46f5-b4ff-ff606044275c",
   "course_code": "062970C"
  },
  {
   "id": "1bc378b5-fff7-450b-b57c-583877199346",
   "course_code": "063204M"
  },
  {
   "id": "0aad6506-ae71-4356-8763-be4f5c9807a6",
   "course_code": "063745D"
  },
  {
   "id": "d3ea98f6-1ef7-4987-ba26-0c5b0d721330",
   "course_code": "063847J"
  },
  {
   "id": "a522ce49-c156-4f9e-ab21-ff84347e67ec",
   "course_code": "063849G"
  },
  {
   "id": "c50e4f3e-0ad3-4534-9cfe-d17b6e899f8a",
   "course_code": "063948D"
  },
  {
   "id": "ab840e1b-ab27-47ed-9974-8b35e0e32cec",
   "course_code": "063949C"
  },
  {
   "id": "69fb72ab-92e8-40a4-8a9d-6d0d7f708768",
   "course_code": "063950K"
  },
  {
   "id": "1cfb8a84-84c9-4ef0-ad65-94b7edde2303",
   "course_code": "064104G"
  },
  {
   "id": "bf139d5b-3c30-4920-bae7-e7f690f818e1",
   "course_code": "064136K"
  },
  {
   "id": "317e3cdf-bb07-46b7-8e0f-a741a98dc9b0",
   "course_code": "064271C"
  },
  {
   "id": "5233db2f-3895-4481-8a4c-89c2d9223701",
   "course_code": "064272B"
  },
  {
   "id": "967c785d-5e9b-4329-933b-6c406c7d677d",
   "course_code": "064281A"
  },
  {
   "id": "a6254dde-bc58-45df-8ec8-8f5f5979fc64",
   "course_code": "064292J"
  },
  {
   "id": "15654df6-e1a5-4d92-8989-0d44d7425f13",
   "course_code": "066136E"
  },
  {
   "id": "7ec08d5c-7245-48a8-8374-af6ac4c6c221",
   "course_code": "068549A"
  },
  {
   "id": "7693e36d-b76b-4944-9ddb-acc7dda2a0d9",
   "course_code": "068569G"
  },
  {
   "id": "1b3650f4-16f0-4a10-8bb0-5409930e18de",
   "course_code": "068694C"
  },
  {
   "id": "6685bd4d-0e80-42bb-ab43-f627ac9698bb",
   "course_code": "068705E"
  },
  {
   "id": "6482a4d3-0350-4416-8b26-8fccdf84197f",
   "course_code": "068709A"
  },
  {
   "id": "e1761e22-ec0b-4039-ae8c-b98049d8ec21",
   "course_code": "068710G"
  },
  {
   "id": "94ae5fa7-2ac3-4369-958b-510ea8a00ced",
   "course_code": "068768A"
  },
  {
   "id": "c4bd8a8f-58dc-497f-92b1-1dbe13556031",
   "course_code": "068770G"
  },
  {
   "id": "90d62d02-0126-4708-9b8f-cf355bfc318c",
   "course_code": "068771F"
  },
  {
   "id": "e71d3c76-6e5e-479d-be83-e3fad588376c",
   "course_code": "068772E"
  },
  {
   "id": "52796354-1ec7-44ff-a558-4faaff97d42f",
   "course_code": "069875A"
  },
  {
   "id": "6a2bbd4f-5371-45ec-88c8-3eaf5bb2ad64",
   "course_code": "071754C"
  },
  {
   "id": "44282959-8d6c-40d2-bbed-de61b1400a2e",
   "course_code": "072571B"
  },
  {
   "id": "e87a12c9-0714-4244-a6af-5b729f3e1534",
   "course_code": "074086K"
  },
  {
   "id": "2a43010c-da6c-44f7-9c80-a2046191d843",
   "course_code": "074120B"
  },
  {
   "id": "f9bdfc7d-ef37-4812-b7bd-3a5fdaea030b",
   "course_code": "074184G"
  },
  {
   "id": "9d13b045-fdeb-4010-bbe5-1178a7b7e5ea",
   "course_code": "074381C"
  },
  {
   "id": "0c4edae8-dfca-4be6-9cc6-c4f34f6c1779",
   "course_code": "074884B"
  },
  {
   "id": "b2d20633-d3d3-423b-953b-2065cdd8c11d",
   "course_code": "075432M"
  },
  {
   "id": "455b30da-41ce-4233-8547-29f6bdf6643f",
   "course_code": "075521K"
  },
  {
   "id": "c84505ff-7880-4fe7-acaf-78899a07db9e",
   "course_code": "075522J"
  },
  {
   "id": "6c19e4c3-f6d9-494a-86e0-a356992d35da",
   "course_code": "077102B"
  },
  {
   "id": "0051d618-36c5-49b6-923e-fb1669ec6b99",
   "course_code": "077337E"
  },
  {
   "id": "e073d3ba-185a-459f-a6cb-f45d0c1a013b",
   "course_code": "079211C"
  },
  {
   "id": "b45e7eea-4f6e-4ff6-81a4-f47ccdee47a8",
   "course_code": "079215K"
  },
  {
   "id": "cde96726-2860-4dd5-8c99-e9431e2c83ab",
   "course_code": "079216J"
  },
  {
   "id": "38554d14-7abb-4cbf-bb88-98f147242125",
   "course_code": "079218G"
  },
  {
   "id": "06edf6cd-2bf3-4091-a2cc-86b3381ea889",
   "course_code": "079223K"
  },
  {
   "id": "7f1865ab-14b7-43af-b9be-865f4fb5cb2b",
   "course_code": "079224J"
  },
  {
   "id": "cb106845-a587-4c92-bd0b-27c19fdd1cdd",
   "course_code": "079641C"
  },
  {
   "id": "0ce00d86-661e-46ce-8150-8b00e72cec2a",
   "course_code": "082879K"
  },
  {
   "id": "4502e1d0-fe2a-4af2-988e-ab602cd23a2b",
   "course_code": "082893A"
  },
  {
   "id": "059deab9-c307-44a1-9db8-1fe58cf1c1e0",
   "course_code": "082894M"
  },
  {
   "id": "b94be736-bde5-4d9d-bcbd-ebafa050ed16",
   "course_code": "082899F"
  },
  {
   "id": "00952eca-ceeb-4db4-a4c0-8322c34c1261",
   "course_code": "082903D"
  },
  {
   "id": "82272fb6-99bd-404d-86b9-89889309814d",
   "course_code": "082905B"
  },
  {
   "id": "79e83e74-272b-4909-a306-0da150dfbf8c",
   "course_code": "082906A"
  },
  {
   "id": "43ad6e4a-7226-42a2-9477-2b5a6b40fbd2",
   "course_code": "082907M"
  },
  {
   "id": "beb9c7b6-7a47-4ddf-bb8b-ecb9da26e0c2",
   "course_code": "082908K"
  },
  {
   "id": "20651e65-bf22-4d89-9796-081a67cc0b2b",
   "course_code": "082910E"
  },
  {
   "id": "b2437adb-be28-4a2d-8800-e4c20e365143",
   "course_code": "082912C"
  },
  {
   "id": "f451d06f-136d-4665-9e5a-19414d73e40d",
   "course_code": "082913B"
  },
  {
   "id": "cfc47701-4099-4826-bdfb-478784277582",
   "course_code": "082918G"
  },
  {
   "id": "ce6eab9b-6296-43ad-8c85-2659ef518079",
   "course_code": "083109M"
  },
  {
   "id": "0e5fe081-b0db-4a2b-a09b-dde4a3926bd1",
   "course_code": "083286E"
  },
  {
   "id": "cac905c1-759b-4d30-8430-485210ab4cde",
   "course_code": "083319A"
  },
  {
   "id": "0cc11f78-21d7-4e73-8c4b-632808b9bc4b",
   "course_code": "083631D"
  },
  {
   "id": "edebb0ce-b876-4bb8-8e40-af737bdbccb9",
   "course_code": "083632C"
  },
  {
   "id": "8533174e-31d9-4278-8406-51456aeccaae",
   "course_code": "083634A"
  },
  {
   "id": "64b118bd-4156-42f9-b8b8-ff56a5c23fd7",
   "course_code": "083636K"
  },
  {
   "id": "b62c01d8-d6eb-40ea-95c5-5c58abc0006a",
   "course_code": "083637J"
  },
  {
   "id": "d8e4e4f7-8bae-44da-a361-3b060d2fd6fa",
   "course_code": "083641B"
  },
  {
   "id": "6729f3f1-9dd2-4164-bfd4-eeb6365f196a",
   "course_code": "083644K"
  },
  {
   "id": "77bc5bf5-3d52-4ea2-95c0-9792988b6261",
   "course_code": "083645J"
  },
  {
   "id": "b058b082-0cf5-42f0-899e-2fd1a741a98d",
   "course_code": "083646G"
  },
  {
   "id": "25689123-2492-420c-a3a0-4ae0ef8db9c8",
   "course_code": "083647G"
  },
  {
   "id": "230af510-4d44-4839-b538-4b853a499518",
   "course_code": "083648F"
  },
  {
   "id": "a9cb5c5b-21ff-42c0-9449-06b8715af8a5",
   "course_code": "083649E"
  },
  {
   "id": "51d28ea8-d3de-4f9a-bb20-8a132712cc6f",
   "course_code": "083650A"
  },
  {
   "id": "dceec3bb-31d7-450c-b435-0115f2c91936",
   "course_code": "083976A"
  },
  {
   "id": "fd750ea5-6db9-4e71-b5f8-605288d1747d",
   "course_code": "083977M"
  },
  {
   "id": "7045e967-7316-4d00-9154-ec5cb3106e84",
   "course_code": "084692E"
  },
  {
   "id": "69d0407d-b401-4a0f-abea-d57fdcbf618b",
   "course_code": "084696A"
  },
  {
   "id": "d450ea60-caf4-4ab4-a2aa-2818d501f55b",
   "course_code": "085342G"
  },
  {
   "id": "4233b1bf-f581-4036-b131-178f67b4c772",
   "course_code": "085860G"
  },
  {
   "id": "118546a9-6a5e-4dbd-8568-2ad79bf2a80e",
   "course_code": "085862F"
  },
  {
   "id": "a243c11f-c679-4f5e-998a-c35b5f2072c8",
   "course_code": "088106G"
  },
  {
   "id": "a0f85bac-469a-40ad-bca9-3e63227d53b0",
   "course_code": "088318F"
  },
  {
   "id": "24b3f7ad-19d7-4ed7-bca2-ad76455b3252",
   "course_code": "089436C"
  },
  {
   "id": "a7462bb7-74f5-4288-8726-f298b5ddc7f2",
   "course_code": "089810G"
  },
  {
   "id": "bf6e24f8-ece2-4ad1-a65c-f8a127aa6202",
   "course_code": "089811G"
  },
  {
   "id": "dab445ab-5e80-4523-a438-ded660082368",
   "course_code": "090781J"
  },
  {
   "id": "d0516537-641d-4330-8a82-1f1b5578cdcb",
   "course_code": "093741D"
  },
  {
   "id": "b9cd9588-14ab-4dc4-bd1a-b18241f04a83",
   "course_code": "093742C"
  },
  {
   "id": "502a99c9-bc74-4736-9ba4-758be7d4b239",
   "course_code": "093743B"
  },
  {
   "id": "b2357d93-d2e9-4b72-93df-6da747f364d9",
   "course_code": "093744A"
  },
  {
   "id": "1088d527-7ddd-4c68-a9db-3230e920441a",
   "course_code": "093751B"
  },
  {
   "id": "04f7cc80-5d1c-4633-bca6-908cc0248043",
   "course_code": "093855E"
  },
  {
   "id": "f1a627ee-0a86-406d-8ea8-d27d020ab61e",
   "course_code": "093857C"
  },
  {
   "id": "893c6eba-d834-4c55-acba-3a837512e6c0",
   "course_code": "094170D"
  },
  {
   "id": "00672193-d1d5-4548-a3da-adfff3329a07",
   "course_code": "096317G"
  },
  {
   "id": "888b7e5b-86f9-4645-881c-6a5e42b96272",
   "course_code": "096318F"
  },
  {
   "id": "9d0bb25c-4cf6-4e84-be7c-72a3d0091c73",
   "course_code": "097035J"
  },
  {
   "id": "0e9ab7e5-7fbf-4d05-9642-cabfece82c0a",
   "course_code": "097036G"
  },
  {
   "id": "4c9fc071-5a2c-4827-b997-259af4eb1b9b",
   "course_code": "097699B"
  },
  {
   "id": "ff696331-375f-40e1-8b19-4f0618c27372",
   "course_code": "097700C"
  },
  {
   "id": "3e8af352-ada3-4d80-928b-5634b9709810",
   "course_code": "098246A"
  },
  {
   "id": "4f7e4db4-bc99-405d-8974-38892a9adfc3",
   "course_code": "099884G"
  },
  {
   "id": "4eebcd5c-7e27-4321-996f-71adc5f2a130",
   "course_code": "102404J"
  },
  {
   "id": "3f87e273-2a6d-4c17-8a6f-1f4363142e1e",
   "course_code": "102405H"
  },
  {
   "id": "49d3df27-28b3-4189-ae5c-c3f845e456a3",
   "course_code": "102406G"
  },
  {
   "id": "580f40fc-8118-468b-875d-05777d327c6b",
   "course_code": "102408E"
  },
  {
   "id": "48248b67-853b-446b-ab76-41bd7e940733",
   "course_code": "103482J"
  },
  {
   "id": "e9437905-932f-4fe7-8767-40b4708f8003",
   "course_code": "103483H"
  },
  {
   "id": "1c6e350a-017f-488c-8cb5-3cf6cddce370",
   "course_code": "103484G"
  },
  {
   "id": "795532fc-b04a-4c1c-908b-67d149c97bb4",
   "course_code": "103485F"
  },
  {
   "id": "baa17a43-f941-46a1-b412-0a1ff4e13803",
   "course_code": "103487D"
  },
  {
   "id": "33ded954-9998-43ff-9384-c3ca6788d54f",
   "course_code": "105221C"
  },
  {
   "id": "16aafa1c-a15e-4265-bb87-907d25a876fd",
   "course_code": "105222B"
  },
  {
   "id": "a9c645a2-f515-4753-b3fd-cc6a350b3caf",
   "course_code": "105223A"
  },
  {
   "id": "f86f45e1-8b1a-4149-a52b-0cee2ff6aa4d",
   "course_code": "105370A"
  },
  {
   "id": "3f5ea962-da2d-4ca3-b9ee-ef6b42310c53",
   "course_code": "106361E"
  },
  {
   "id": "03f2cf91-325d-4f60-8638-e14da65ed637",
   "course_code": "107173A"
  },
  {
   "id": "d261c88b-3435-4a28-bf24-6a2340258b77",
   "course_code": "107174M"
  },
  {
   "id": "a01682bb-149e-4c3d-aade-a073b0b08d76",
   "course_code": "107885B"
  },
  {
   "id": "01cb4752-218d-4aa0-9b2b-b1cfe467486e",
   "course_code": "107886A"
  },
  {
   "id": "8743cde8-9759-4336-9d0b-abb37ea2adb0",
   "course_code": "107888K"
  },
  {
   "id": "35f6f485-9bef-48ec-bf3b-f2e248f01e35",
   "course_code": "107967M"
  },
  {
   "id": "c6077955-30c0-41e1-97f1-357e3a91b0bd",
   "course_code": "107969J"
  },
  {
   "id": "3b32420e-eb86-42c6-b38d-0cb5f11fa82b",
   "course_code": "107970E"
  },
  {
   "id": "454bb36d-1050-45dc-956a-ca69a949f6db",
   "course_code": "108334C"
  },
  {
   "id": "84f74d30-fb70-4b7d-8c56-338631cd3d39",
   "course_code": "108335B"
  },
  {
   "id": "a9c36bdc-d2f8-4673-9ba5-cf41aab106ca",
   "course_code": "108336A"
  },
  {
   "id": "64617c79-bec6-4c5d-b0f4-b15b8fa7943d",
   "course_code": "108337M"
  },
  {
   "id": "bc06750b-93ba-4253-86de-42d8cd8af1de",
   "course_code": "110294K"
  },
  {
   "id": "bd80f0f9-53a5-4273-a01b-5872e8aa4a10",
   "course_code": "110744M"
  },
  {
   "id": "0a25ed58-5933-45b0-8acc-3d44addb6e21",
   "course_code": "111866D"
  },
  {
   "id": "5aa44b4b-3c82-488c-a536-3d2abf23312a",
   "course_code": "111869A"
  },
  {
   "id": "2430e02c-b2b5-41f6-b93f-b746b7e65a1a",
   "course_code": "113098A"
  },
  {
   "id": "aa7102d2-a7d2-40a5-aa0b-02864fbddcca",
   "course_code": "114098D"
  },
  {
   "id": "86ec3e81-74c6-406d-bf64-898745b27545",
   "course_code": "115414M"
  },
  {
   "id": "1caf1d5e-2fe8-476e-889e-29ef8ff39fea",
   "course_code": "115415K"
  },
  {
   "id": "6a4d5eb5-720c-46f6-9dc5-d45ab395d8b0",
   "course_code": "115416J"
  },
  {
   "id": "28aec589-e73b-4131-b148-e4c34e3311b5",
   "course_code": "115417H"
  },
  {
   "id": "781c0b84-ae39-43c8-b702-9c59e738f3e7",
   "course_code": "115418G"
  },
  {
   "id": "a8dfd420-d407-4afd-b22f-8df9d81dbe4a",
   "course_code": "115419F"
  },
  {
   "id": "9b2f803c-fcea-4c04-b0ae-a3faa8fe59a5",
   "course_code": "115420B"
  },
  {
   "id": "61de6dfe-6bd1-416d-b9ee-13e97236352e",
   "course_code": "115421A"
  },
  {
   "id": "f5503aa1-e75d-404a-ade1-bbe5ca17806c",
   "course_code": "115606C"
  },
  {
   "id": "29e1881a-cdc3-40ac-938a-2077d77a2fac",
   "course_code": "116243F"
  },
  {
   "id": "c798a56e-ce48-453d-96a8-152db43fc2fa",
   "course_code": "116269G"
  },
  {
   "id": "31fa1c71-950b-449a-89f7-92f351fd1628",
   "course_code": "116443J"
  },
  {
   "id": "bd7e9392-3cc5-4a15-965d-8065652cbfe0",
   "course_code": "116444H"
  },
  {
   "id": "6d034a06-186f-4e2e-b8b8-4ecbaf6c8d22",
   "course_code": "117213D"
  },
  {
   "id": "3f671f1c-9fa9-4bc9-8070-1a7ad86c8d08",
   "course_code": "117352D"
  },
  {
   "id": "f65f5612-629e-4728-89c2-18e06f1bb521",
   "course_code": "117617F"
  },
  {
   "id": "c3aff1ab-d756-4a22-8240-eafb8c7eaf75",
   "course_code": "117618E"
  },
  {
   "id": "01318d82-86ed-47dc-bfa8-1d79b46817a8",
   "course_code": "117619D"
  },
  {
   "id": "0f84e9c0-bdab-4f93-bcdb-8dceae8e9277",
   "course_code": "117620M"
  },
  {
   "id": "441b7b08-fdb4-472d-8adb-9ac589a15171",
   "course_code": "118432G"
  },
  {
   "id": "61c680de-33e4-4dd0-a14c-7cfcb3519db7",
   "course_code": "118468F"
  },
  {
   "id": "6a7cb4ad-2af0-421b-b9d1-d709657ec684",
   "course_code": "120793H"
  },
  {
   "id": "1cffbfd1-1b33-452c-8cf8-13456cc3664f",
   "course_code": "121051E"
  }
 ],
 "sydneyNarrowDiagnostics": [
  {
   "code": "003336G",
   "evidence_id": "aa40aa6b-4217-4c36-bdc6-33871c63e488",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "d56e84459abd4d7a28b3b92fc9b86192b35e6bd3a20b1f618bceb89c98d872cc",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "0100199",
   "evidence_id": "a9c8f7dd-5af4-4ea8-868c-c893c16489f1",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "54d1e11a5453e61a053a35cabdd5069a19be3f54ebbb66f3a4183ac0dc9cb03b",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 6,
    "start": 5257,
    "length": 623,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 91
   }
  },
  {
   "code": "039859E",
   "evidence_id": "83897868-5fe2-4db8-a50b-1ccda5a55530",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "2f6c743fa6ed0d7bf25d24b5d41d551dff191327f4367982525969c5e283c019",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "063849G",
   "evidence_id": "04517e4c-136e-4ff0-9369-313c9281981d",
   "job_id": "4bfde8ff-d766-4c3b-9446-f5e49f3f3022",
   "content_hash": "646128aa26863a46f4d1f948e1257b27c4996d60efed1c3d52c1aae39cf7d6a9",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "079211C",
   "evidence_id": "069e4dc7-c29e-4ab5-90be-c7c6542e8f06",
   "job_id": "36d01147-19a1-4060-b0e2-76418776efc2",
   "content_hash": "5fa8404e2b7a8bbb7ea4098a12cc21b3ec487a36e1da6bd9675bdef622563b2c",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "079224J",
   "evidence_id": "940d9a4d-cff4-41ee-be5b-66556ebe67a3",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "c1c842d0de3c54da56d97ff8f7c37c55d081589cf0cecb442ba5980906257194",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083109M",
   "evidence_id": "9eef8c8e-59db-4662-a68e-2764d762bbf5",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "ccbda2c3792b865334bc4485485e1ff5e9bb4e0377efe03f83839d8197c530f8",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083637J",
   "evidence_id": "6e6c68b2-e669-423a-839e-fc02ed272010",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "5a16f82ecc5ddbde6855cf6ed6797804d9197a73ebf51fa1393f9c2213d22d1e",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083645J",
   "evidence_id": "4a6c4855-b600-4c3a-8393-ed594c64d0da",
   "job_id": "6b46f051-669c-4501-9f15-4cae2ac30a06",
   "content_hash": "d3348775dbb32bdda863ae814a3a0c4c9685d41279affc5ee41d609abbff943c",
   "reason": "AUDIENCE_DOMESTIC",
   "detail": {
    "reason": "AUDIENCE_DOMESTIC",
    "starts": 1
   }
  },
  {
   "code": "083646G",
   "evidence_id": "6288fa54-3a0d-473c-abeb-c6f1f722a3be",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "6b89f86f4d1cc76a32f89a5fdc89fc09db453b9bbb72e28834908ff83030a33b",
   "reason": "NO_ENTRY_CLAUSE",
   "detail": {
    "lines": 6,
    "reason": "NO_ENTRY_CLAUSE",
    "starts": 1,
    "closed_by": "stop"
   }
  },
  {
   "code": "088318F",
   "evidence_id": "7f073272-e989-42bd-83dc-e46ab9d9ecd9",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "7bf5ad7b04a294594a0ec9fc3f3cf1e71634d50ffd6ad90bb4d27a712648bd7e",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 4,
    "start": 6552,
    "length": 377,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 102
   }
  },
  {
   "code": "093744A",
   "evidence_id": "2dccf5b7-e6fe-4fd8-abb6-8f4fcd4446de",
   "job_id": "4cd0bb0f-fa70-45f7-80ee-e2e2b8b9c3b9",
   "content_hash": "157907195f52c83d77b5bd9024c3796e1542588f8392da45becab8e18bfd50ba",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "093857C",
   "evidence_id": "84ec20ea-b04b-4797-b563-f11f5cd697ce",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "9fcf8a9e9594dab7239707e785769075554e9f3ff583c449f9558ba60a4e3e36",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "098246A",
   "evidence_id": "782dc9bf-1147-410d-8852-b4e278b4dcb7",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "38bc47dbecd596f245e4961d855f46cd427027cd4f82c32d7050a1ea6f330fdf",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "103482J",
   "evidence_id": "06cd71c8-7349-4267-a64a-8328d08aa7a1",
   "job_id": "6d3deb52-e0f4-4804-bc2c-d72474ff0f88",
   "content_hash": "975512e93d1deca6cd8c959303ea9a780364b5478e7f43f3146aba51c7700b93",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "103483H",
   "evidence_id": "96401587-e0da-4684-99ce-8732514bc184",
   "job_id": "328e6807-9789-453b-9f03-7bd06637dad3",
   "content_hash": "60630fa39002ba7d8bb9fe105065c46116b324b0e9c28311903d02feebab3c9e",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "106361E",
   "evidence_id": "8dcebdf8-ac21-4847-b4c6-987975792b92",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "90ccf39ab8f46eb667c7345d75ff1fbc9b57162da895fc960fa0c10ab3b85dcd",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 3,
    "start": 6238,
    "length": 483,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 116
   }
  },
  {
   "code": "107885B",
   "evidence_id": "da21bb2d-d5ba-4869-be93-b0d93a22c0c5",
   "job_id": "917313e1-3612-4a75-a8e7-fd0c877f8801",
   "content_hash": "01ea0b6428f1355a39aedef212fa79aada6efa97d0a63f1cdcf2e6e3adac8302",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "108334C",
   "evidence_id": "13036b3b-0aa4-429a-a3e1-0154e8a29be6",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "59c265f929a0b35a494f1f7e5562a05daeafd84f8b3674091d78f1c62750ffe5",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "108337M",
   "evidence_id": "edeb0424-f154-4841-8d02-4376ef7e6181",
   "job_id": "6b46f051-669c-4501-9f15-4cae2ac30a06",
   "content_hash": "fc07d34fa3dba60a3b21bb2cd052855e3596bb8a4a7778cfecf4475601debbb4",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115419F",
   "evidence_id": "ce364eee-1754-4d34-8736-ef7693701aa6",
   "job_id": "6cb6a692-8eb7-418e-91e2-f252cf301ece",
   "content_hash": "030d24e6e3d7589c6d00b109182e8b6b4e9edd6c08f6f32d565bb74aee2ac704",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "117617F",
   "evidence_id": "c3e688a3-8a63-4329-bdc8-61bf4f728fbe",
   "job_id": "271bff4e-3568-493f-94de-e5cae893f49e",
   "content_hash": "c21cac8a7bd1bee6af310ce4af3083f7616fe0c15fbea7ab0c4374dd045766a1",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "118432G",
   "evidence_id": "b42e98b3-a818-4f26-9160-98b11b757fe2",
   "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
   "content_hash": "1856601a617d4d86e9dcb929e4786a94e27a2b9755deab0b12746fa0ff2a560f",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 3,
    "start": 5813,
    "length": 510,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 93
   }
  },
  {
   "code": "118468F",
   "evidence_id": "c309de17-c0f8-40a9-913b-782130cda2bc",
   "job_id": "a53d4ebd-1e87-4ad8-81c3-9470c1cf9462",
   "content_hash": "82983a9e7e4b5051c4e50fcc501ca72d0b6e475680ae9dcd1197e4dcb3c93bd7",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 3,
    "start": 5839,
    "length": 360,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 98
   }
  },
  {
   "code": "120793H",
   "evidence_id": "52e3609c-2b8c-408c-bc14-753928658cbb",
   "job_id": "6d3deb52-e0f4-4804-bc2c-d72474ff0f88",
   "content_hash": "162b7b28448511c3b50f4696e21a5288815cb1962d244344a340cbc6b533f0a0",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "121051E",
   "evidence_id": "319e662b-1585-4553-b9d4-3462c5291df5",
   "job_id": "ed17177f-344e-49cd-8f9e-6bc5cee157d9",
   "content_hash": "ed7e2528ca78f6b3f96540631f06ea07a1b8ced46506378e751efcc20c2569d3",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 2,
    "start": 6303,
    "length": 358,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 108
   }
  },
  {
   "code": "000705M",
   "evidence_id": "1cc9b3e9-23ea-4cdd-be6b-f149d94c8aa8",
   "job_id": "4242c359-2004-4ddc-8a46-18285c125415",
   "content_hash": "046ac7460e574ea422716a4fde47a692cef5b77198a4359ae7bdf38d98db5415",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "000706K",
   "evidence_id": "45fb67e6-e065-4cee-bcae-5624d7a52397",
   "job_id": "bc9584a1-1d0f-4353-86b2-21a6f3549cea",
   "content_hash": "4e6409b9c9c18bd227a8f000d1cb400dd0ad67154af6ce7ee0a30169a3b00ce9",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "006441D",
   "evidence_id": "528173c7-5401-45fd-b10e-e89ed0a1eeef",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "fcdca35b9b3a410bc452c686f8084d110f0a9539c4e665513513e0a7d1ae38dd",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "006443B",
   "evidence_id": "317e858d-45d6-474a-b7aa-46c731bd1dce",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "0911e29e74a2301b9363868e9eaf844d65c3f22487eb0cfa03287b24ad67350f",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "008447D",
   "evidence_id": "1c66a3d0-f761-4a63-8599-e84da3f4f03a",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "3aa29491a22b1e83fa946e2d1cc63f07bc0dfd4215c08b4e9bf56f9854a830f8",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "012825D",
   "evidence_id": "093f37a9-d21e-4ee2-90a1-36ee63800549",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "220cabb1cf6907de6984c45fc73e8e9b0374301f9bd4c0f7a061a50d3611437c",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "012849G",
   "evidence_id": "3707499d-5596-4afa-bea9-45ae679bb538",
   "job_id": "9150b754-3ff3-4c9a-86f2-be5a8215e3a4",
   "content_hash": "143b1d29b3aa43b4231302c211563c8a4f97dd58d5d0171da2e83be6892e9cb9",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "017835F",
   "evidence_id": "48bbc033-de86-46ab-b1d8-698792962165",
   "job_id": "83676820-d8ad-4c87-aa62-57d4ef430e20",
   "content_hash": "cfeda204123dffedecd0bd36d2311a7a2588ef25c451df6eedb59e70742bd89f",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "022306M",
   "evidence_id": "9a46a9b1-b498-4e9b-b368-221ee7437bd2",
   "job_id": "83676820-d8ad-4c87-aa62-57d4ef430e20",
   "content_hash": "4a491f330dc1b9c6ef100caa4dbfe4a7260ca130bbf8984248705733a641ccd4",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "036745F",
   "evidence_id": "bf38bf3d-b60f-4108-b275-7b982b044849",
   "job_id": "83676820-d8ad-4c87-aa62-57d4ef430e20",
   "content_hash": "9822450a932204769d5e7d1d9fb5ca8f3485253c15a0c2b478e1e85d8bdb9e5e",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "040575G",
   "evidence_id": "11799392-dd29-4aaa-a4ae-2226fa0dcc41",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "696a7f84475bbb9ce7bc19af578e938ba540c728935d8e28a0fb426e1c068c75",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "047794F",
   "evidence_id": "19625955-b093-4ce1-aa3d-6da85ed98d7a",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "af5bb6c8d5add0771fcb26aaeab62802e185218ee4b9a80a52cdad53a3e13777",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "048509G",
   "evidence_id": "d032d9ca-2025-4d23-8f43-52b69a640862",
   "job_id": "da07dbf8-754b-42cc-b796-009cd13f4a3b",
   "content_hash": "df862c2ccc03f7578860aaf722bc257999588cd203efa7d51e7e1a7a59878c25",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "053863C",
   "evidence_id": "42e112fa-a111-4a48-bcef-ce1084f3ddde",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "44d09c8f288918f1e29dbd20fb8faef951d312314a02c993dc3e7ac986b9cc99",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "055691B",
   "evidence_id": "6c6adf39-213d-476e-a328-9495b9719f5b",
   "job_id": "83676820-d8ad-4c87-aa62-57d4ef430e20",
   "content_hash": "d0e2d2923e6cbd99cea887bc24f06c987601605dd27aa1abf12ce74f1514b03b",
   "reason": "CLAUSE_FOUND",
   "detail": {
    "lines": 5,
    "start": 4756,
    "length": 357,
    "reason": "CLAUSE_FOUND",
    "starts": 1,
    "closed_by": "stop",
    "start_line": 88
   }
  },
  {
   "code": "055693M",
   "evidence_id": "c8626b85-cbbb-464f-b1ea-d646277dcdf2",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "ab8b5b8f70c653d9f99d0fa07ffdee9e18da4781411f0cd710cbd6f43f04fa16",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "058961E",
   "evidence_id": "79355c97-ddcf-4325-98ef-89d4d7c8d060",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "d01d04c6092361ceb3801c51486500edea25f894760e9527d35a341959b402f6",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "061142C",
   "evidence_id": "0f92adb1-947c-4146-96cc-a6f35e924a52",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "b585d8fcc00bc4db57ca4dd9b3a310f42cd57b42d101cfec3c9f9a81abf91fd5",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "063847J",
   "evidence_id": "160d88f5-121a-420b-8da7-2315d7e829c0",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "c4b890913633f73136400721f7526d98d492feed14fe19ca4c042e5367bfa191",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "064271C",
   "evidence_id": "aa63bb37-0c72-4d9b-a9a3-10874d1bbdf9",
   "job_id": "cbf52e6d-28e2-470d-845b-a637e96ec654",
   "content_hash": "047809806c38ddd52a8453d70cc7a5fd97567b182d020694c9531963e1abcf70",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "064272B",
   "evidence_id": "43f94cce-d98a-4b26-8b54-40826ad16319",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "253d321c64870349e662f72c928b6c756d6f25dd833a09e6f2a0b771ff028ad5",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "064281A",
   "evidence_id": "b609d649-6a39-4b20-a54d-52973f683beb",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "ff02eabac81885004697c396feccd5c53ee1629eb2355bc770b67fe3acfdd993",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "064292J",
   "evidence_id": "50363406-6106-495b-9221-195d24971508",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "cd4a076563eeee7c13987394801e70922e1122515cb92738689469d93a3aecff",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "069875A",
   "evidence_id": "662bb062-570d-4498-be8f-9172a0b200f4",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "952a7d4fda36fca775df84588668a40872189df59e6d550d489b9ffc58fa9490",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "071754C",
   "evidence_id": "427e66b3-e0b6-4c29-957a-ebd5b8dd5d86",
   "job_id": "cbf52e6d-28e2-470d-845b-a637e96ec654",
   "content_hash": "a2e157f1f3c5e84fae89604aa892a6383f1af96478df5cd3d5702b81857ccfed",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "074120B",
   "evidence_id": "815ac1f2-5caf-44b9-8524-08559bfe086b",
   "job_id": "9150b754-3ff3-4c9a-86f2-be5a8215e3a4",
   "content_hash": "1a664a3c5eccf0de3613a85e8a5049ba4b13b629bbed0c9c4a87f9632507f6ee",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "074381C",
   "evidence_id": "93eea620-9e48-4282-97cb-c923bdde7e39",
   "job_id": "d769b600-d940-46ed-843d-97fdc40dbd50",
   "content_hash": "5797579b2bb8d858503ee84fe1d6ac9232bd746fe31c7f506606f82f41260590",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "074884B",
   "evidence_id": "3ab0f5bb-45d0-4c1b-8e00-abe21c146d5e",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "44b940eabc56eb829fdfb4b1956143d23dc18d874fd9259aa010e9698ae06520",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "075432M",
   "evidence_id": "3bdb6aca-9313-466f-9a92-a39b2486783d",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "ee2daf587e6c6bfd810d9e91e3440e0fbcb6e19ebdcfeee2b192a44d8e877425",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "075522J",
   "evidence_id": "93215f19-3ce4-48f2-a33e-b1e06e1dfc03",
   "job_id": "83676820-d8ad-4c87-aa62-57d4ef430e20",
   "content_hash": "32dca1dd4a3e259a7670b4f0dffbe5af0be09bd9f6c55e8b662c46b1510cf871",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "079215K",
   "evidence_id": "df435075-fb29-4890-a7fc-8ed2be0c453c",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "af61865b318ff825a1b1213e63348fb13571f742d501a0df533d48cbf908be62",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "079216J",
   "evidence_id": "a61f0b36-9010-488c-938c-9d80385a1333",
   "job_id": "30bd4933-b741-49b2-b7b7-ec9caa07db24",
   "content_hash": "b168ad8b28f1cac00c876cfcab4b66e5ab386a769bdf72c5b13763762ab367f2",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "079218G",
   "evidence_id": "2c567b7a-6ead-4837-8e64-e83811a66d99",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "360607446af539bc51d55349f27c541b3e8ed5b0f0acb7b840c5dc9b2a5bfca6",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "082879K",
   "evidence_id": "2c651935-4f58-4e7a-a4f4-931c756e2489",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "4f9c3c6f8f600db83a364c02f0b331d78f3dd30b8b84c34f62fa67edd2e55fc1",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "082893A",
   "evidence_id": "3fc31192-56fb-4fec-9c0c-3f353371200d",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "8dcb8f5b02ef07b03e130e98de789a53d547066023ec76f7fa0a81ea9a933a93",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083636K",
   "evidence_id": "43393bf8-6a18-4da7-876a-acc544a68546",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "f0356054b31a3a346e3f0ccf9bf3983885b81ef2cff17b962464a94726fab8c0",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083644K",
   "evidence_id": "dbe8b737-079b-403b-9c10-26264fcc4740",
   "job_id": "eb0dd7b0-5ade-4d8a-8ce6-0e54eac2ef2d",
   "content_hash": "1c1870e5bcc96a78332b98f1df4f8d0606e35c96500fab5cc880a0baedc157a3",
   "reason": "NO_ENTRY_CLAUSE",
   "detail": {
    "lines": 4,
    "reason": "NO_ENTRY_CLAUSE",
    "starts": 1,
    "closed_by": "stop"
   }
  },
  {
   "code": "083648F",
   "evidence_id": "779d160e-fef8-4f20-9502-0a4566614f37",
   "job_id": "eb0dd7b0-5ade-4d8a-8ce6-0e54eac2ef2d",
   "content_hash": "9be9e8931955405b96becb57cafbe29083ad22d01a28f6701ee1337387948832",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083650A",
   "evidence_id": "369d4b9a-68c9-4a63-bb53-f565033a357e",
   "job_id": "eb0dd7b0-5ade-4d8a-8ce6-0e54eac2ef2d",
   "content_hash": "e62727624630bef624224818fbd925c4587584a486a0375673202d8028defe38",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "083976A",
   "evidence_id": "640f3840-21dd-4e2d-9a68-6896808442c0",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "43f5665a63dfcd59b0255c5cbf0331281282e17a3d399f2f358f6baa13e69be6",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "088106G",
   "evidence_id": "2411cc1c-55a2-43a2-9462-be3a0334d7ed",
   "job_id": "d769b600-d940-46ed-843d-97fdc40dbd50",
   "content_hash": "5f90b77ed87a51d3b447ca77c243ca0bc4277bb975db3e5b81752572c2c19281",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "090781J",
   "evidence_id": "07694548-6f0a-46bb-a5a7-51a47a5fe182",
   "job_id": "e626985e-3c10-430d-ba61-328b57b79f2f",
   "content_hash": "28b2a486b06e585126cee7bbec86d9ccdd66445ea71de2c8377fd5848737b286",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "093741D",
   "evidence_id": "4ea8042f-1ccd-4916-84f6-aeb34d4d82f9",
   "job_id": "eb0dd7b0-5ade-4d8a-8ce6-0e54eac2ef2d",
   "content_hash": "8db63c35ac0b4e96da4eb8480f566b3ac235c53a32b3b02fe997978731c565c0",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "093743B",
   "evidence_id": "5222d837-9b27-46c0-94b2-07ad0824ee59",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "4d9f2b29c4902250660a5f1933f95ed669019e14fc272921246646bc7cda5a32",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "093751B",
   "evidence_id": "5670fd1f-bc7c-483d-9ed6-d2419ee91070",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "6972f9b622ccb793ba17f82db27ee6147e0a14e79a77bb362361de94eca515ad",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "093855E",
   "evidence_id": "2249b5a4-7cc7-471e-b5cd-468ae9cb0571",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "c40e8910e64b1ba634d9189e154363688e12e90505c455a08b44d4b3908b9183",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "103484G",
   "evidence_id": "920fc92a-578d-4fb1-aa88-70024255881a",
   "job_id": "36c06665-4574-48ec-a052-792515bfb65b",
   "content_hash": "5968885187e6c1da63e3760d164e63857dd7b88b3c5625e2cfee37791d69aef9",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "103487D",
   "evidence_id": "bd02f0f0-09fb-42ce-912c-5caf0cb7ab2a",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "368d8e4ad4ef77c0788e0a813fc6a2e8308fee83c3e42f1ce1644a991774f023",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "105222B",
   "evidence_id": "c26281c4-5f32-4d05-876c-7c2bcdaa40c2",
   "job_id": "7b108b44-4586-4d29-bfd4-34a28f1ef373",
   "content_hash": "9340c64ecaccb5cbfa35ab1b7965e8a6cbbc755a2e14ee2dd3c86991b206f004",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "105223A",
   "evidence_id": "1ddca162-ff6c-4246-8ce0-b3e6bfe03ba0",
   "job_id": "7b108b44-4586-4d29-bfd4-34a28f1ef373",
   "content_hash": "d1ea72d82257caddcabfa400786b57d092a2c361a7efa099e964a2ddc9185817",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "105370A",
   "evidence_id": "fd8d09ae-7511-4e5c-a1c4-436989d4eba9",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "47a049dd8b15ba76884d163d971fd17e66b12d39584244f366d46b9f64ba5a18",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "107886A",
   "evidence_id": "9f117619-5bf3-49ab-a2dc-8d1dd4cb3785",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "9e468b9b90e9d69d6c67e22d407489e64da22c01f75a4b90adbf4ae50c000a50",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "107888K",
   "evidence_id": "18f22610-f8d4-4026-a816-483f2d797a2c",
   "job_id": "2fe1a632-4f93-4c2d-9e4d-e68b6e132199",
   "content_hash": "953581295aae407337ec44678651590c605961d2f7c7d04873bf342920540cbb",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "107967M",
   "evidence_id": "a46eb999-cefc-4c18-b56c-65779506e2c8",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "d0875fceb9c0648af65d0c3026248201653f58ab10d8f455b31371623de3c75f",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "107969J",
   "evidence_id": "e589828b-5044-40e1-ab46-58a3daa135c2",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "20a2abef1d66d15cfb095370187a2762c152f0eae76be4c0772b092a45130f90",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "107970E",
   "evidence_id": "a70ed6a2-d819-4af2-a9f8-16c906242026",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "13c6bcf6b30d7f2f0d4b177746abd9df68836b681b00da3daf1b77626305e223",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "108336A",
   "evidence_id": "f56424d3-86e9-4320-bc6f-acae95b1dab5",
   "job_id": "a7d2ff9b-448b-49d4-aaca-efe681235a5b",
   "content_hash": "bc6a799da0ba8f17f6ebbd1ab57956b3388fe052621f497b1474c861735f84a3",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "110744M",
   "evidence_id": "155f50ed-54fe-4007-adc7-b2f22f0a17c3",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "d1a14f1dcbcae018a9525be020367f5d893005d6dd09dcf66a843b412bf4aa0f",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "111866D",
   "evidence_id": "70e3c9b8-4356-4b2a-b364-4e1e61916267",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "9f957519458717b158ddd3dcdba0a4def60f59a8dd32cc0467a3080e22126cd0",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "111869A",
   "evidence_id": "6cb3114c-4e75-4c14-9adf-e2e09ce63c32",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "1d7a2642ed8e058426ce6f6930fec58133564e819be6a6634988c3aea8bb4ddd",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "113098A",
   "evidence_id": "4212140b-5995-4618-84df-6adeb5df321d",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "61de04fd4ca8688dd999722e88fce1b65e2b6f611781add6ae9fa6509395ef31",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115414M",
   "evidence_id": "a562ea6d-4bba-4f87-9dab-d89fa2944f7b",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "d341a360fa6e3c9e572a1879a6463bd2c14f700144a74747fd78979c133c252d",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115415K",
   "evidence_id": "501be3bc-5273-4611-9e36-5891b9631c9e",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "d0bbcb6c0fdeb767e1f6de4948669f34349a383f79cc59abc76e99fe8828db8c",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115416J",
   "evidence_id": "7e3d3daa-c372-4385-8166-a44cce716f19",
   "job_id": "2fe1a632-4f93-4c2d-9e4d-e68b6e132199",
   "content_hash": "53b57490ed03d1fd79b41ffa204ff682a9c414938c0272f81f096d648775c744",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115417H",
   "evidence_id": "2745fb25-da00-42e7-93a4-4486bfff86ef",
   "job_id": "2fe1a632-4f93-4c2d-9e4d-e68b6e132199",
   "content_hash": "571b005558e64bff63971b152212bc90b39acba1c476ca01dd77ac3aab2a3a91",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115418G",
   "evidence_id": "03e5f0cb-9080-4fe5-9b47-d73b8af52ab8",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "32e589e4e55d49bc4d93d391de31712c42b863623559ade68fbfa19c3fca5347",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115420B",
   "evidence_id": "74ed769e-a5a3-40b8-a21e-f9ef979ef49d",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "2eda093babed206cb446ef1bf09d42b6371a3e60c24569828664f645d59fe4e5",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "115421A",
   "evidence_id": "c80731dc-ae66-4f00-baf9-ff88890e7730",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "66d1f2f81cf71091ee86fe294e1a4ef3b1ca7e8d0f46abef86f7608dff1a2d2b",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "116243F",
   "evidence_id": "e2bb9979-74f5-4631-bda9-4b0f755f633a",
   "job_id": "36082048-5b7a-4ddd-b068-466f662779cc",
   "content_hash": "c4439e732d094ed52ea94ece6c6fd3db81002ecdc2f91c26d8156da0f87f0d92",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "116269G",
   "evidence_id": "05309010-1762-4e9f-9a3b-dc3cb72c25c4",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "816e61e4f5503b56e117c0e35d5cf0c8bf1654a8e48388e3a8a85fb6fdc5da32",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "116443J",
   "evidence_id": "ec32e156-5bbf-4090-96d9-716d44b008bb",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "405dec07c1592b1a24d640520f490b5ddb2efa29f5c7e93f3f48400b677463d0",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "116444H",
   "evidence_id": "aaa1bdfb-1039-428b-95d5-79c6386bef64",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "214de636bf125a4e9d9131cc5cc6309e6d2a5d73d6443f162c417bd0ec8b5979",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "117213D",
   "evidence_id": "4a88af23-549a-4209-8875-1ebeaa9bf11d",
   "job_id": "4242c359-2004-4ddc-8a46-18285c125415",
   "content_hash": "9410a48f17e81194c7c08491c194ff75e10bc57f8f71b2cd39ca7ecc52d000e2",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "117352D",
   "evidence_id": "12e95469-f664-4976-9045-fceda14ddaf7",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "f6629c394dd0cd562fa131e11b68ec663fef1dd1de591ac570b78b3cafa1b83a",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "117618E",
   "evidence_id": "5e351653-7482-4b5b-ad63-c4f526972631",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "5007fbb571dfcd8c7949279f6569b8c42c23f1c2c5c104c309222413842354a2",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "117619D",
   "evidence_id": "fd6da6d1-258b-4509-982a-fb7ba2d1498e",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "6d09207314bbee50e41e486c6bc1fca7104bbe3464dec65bd7ef9fd9af40f02f",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  },
  {
   "code": "117620M",
   "evidence_id": "8305ae19-f5c6-4430-a2c2-1e4343610673",
   "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
   "content_hash": "c4981254dfd1295916f715df477df80a57a2e16791fb6c646a0d8ed298720254",
   "reason": "NO_START_HEADING",
   "detail": {
    "reason": "NO_START_HEADING"
   }
  }
 ]
}
```

## Next
COORD/S1-Acceptance review Sydney draft pair (plus earlier sources 81 separately), prove against actual signed draft-aware route; S1-Build confirm typed route and guard isolation for 12 prior heading providers. No fee edits. Next provider Melbourne 408 gaps (live order); country-specific and compound gate still separate, all prior reasons remain. 0 paid captures, 0 new reader jobs, 0 academic-entry writes.
