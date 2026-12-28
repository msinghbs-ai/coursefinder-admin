# ANU academic entry C6 preflight — B6 #2632 (releases 380/381)

29 Dec 2026, 03:00:59 AEDT · S3-FieldConfig-AE · e47a940d-186f-4a17-bb22-2b794b73248c · **REFUSED / NOT QUALIFIED / NO live rule**.

## Live baseline
53 AU providers, 11,128 active courses, 5,617 broad AER gaps; no active academic entry module. ANU 377 active, 87 broad, 91 nonterminal all/international, 92 active-only all/international gaps. 377 India and 377 Nepal exact course-country rows missing, 22 existing India provider-level active, 20 proposed, no Nepal active; provider/global qualifications remain separate. 92 exact Global plus 377 each IN/NP have existing register reason/hold. Five strict gaps have no evidence pin. 87 with an available selected evidence ID (85 bound, two mismatch) have complete stored page texts; 70 repeated normalized start lines (48 two, 22 four), all 70 have **one structural heading**; 48 repeat on edition 2027, 22 older. Fifteen have one line but zero structural headings (menu-only); two have no matching heading. This is a text-layout diagnostic, not 70 eligible admissions.

## Current container reads
- page_text_v1 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 done 9/9; reused 0; build ab625ae58695
- fields_v1 7891b47e-fa48-456f-9153-48ac291038dc done 4/4; reused 4; build ab625ae58695
- fields_v1 be39c2a4-1e6e-4cdc-a687-10633e88c102 done 6/6; reused 0; build ab625ae58695
- page_text_v1 d24a3434-6dd9-43ec-a69b-fa74144d1b90 done 1/1; reused 1; build ab625ae58695

Four field and one text items reused, 15 fresh operations on stored bytes, zero capture, zero Firecrawl/AI. Both routes complete, all ten source cases. Five expected positives have matching SHA, own exact course ID/code and international fields result. All five have two normalized flattened starts (menu + real heading); only one H2. Repeated-boundary-safe design 380 §2 refuses them; do not relax boundaries=unique. The B6 proof/write functions are absent from live.

| Course / case | Evidence / same-byte SHA | Current fields identity/audience | Current fields and text job | Expected / observed |
|---|---|---|---|---|
| 050796M positive | f81c01c2-a20d-4168-9f4e-7e4157949be1 / 4194efd6e273e0100196542e231e497d18eca01b9a1be8717c46a906ec0c7c5c | 050796M / true; same hash true | be39c2a4-1e6e-4cdc-a687-10633e88c102 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Bachelor/international equivalent 5.0/7 or six other qualification/experience combinations and separate MicroMasters, postgraduate study, GMAT/GRE and work-only branches; preserve ALL alternatives. Flattened/structural starts 2/1; not accepted with unique boundary. |
| 082269C positive | eb36762a-5879-435c-8f92-a419bd6f462f / e0fc0cee0dcf7442d3db5a613969b6b2cdf2e96b89e2c5a2506e71cb8e385b4a | 082269C / true; same hash true | be39c2a4-1e6e-4cdc-a687-10633e88c102 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Bachelor/international equivalent 4.5/7, separate ANU Grad Cert Economics 4.5/7 or ten years relevant experience, GPA calculation intervenes. Flattened/structural starts 2/1; not accepted with unique boundary. |
| 082349C positive | 7230532d-bee8-4bcc-aa99-9985f1656fcb / dd2a54e765c7a8a3c9f364e97325fff500c80182d3684be846ee5bfc3984bddf | 082349C / true; same hash true | be39c2a4-1e6e-4cdc-a687-10633e88c102 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Bachelor 5/7 OR 4/7 with experience/graduate certificate; other graduate award/48 units/GRE/work-only alternatives. Flattened/structural starts 2/1; not accepted with unique boundary. |
| 082353G positive | c347ade2-e344-4408-b8fe-af089f6f1ab9 / 5490ca198dcb478b809e2e4370a5418cf8121529aaa2104d47db81cf979c200e | 082353G / true; same hash true | be39c2a4-1e6e-4cdc-a687-10633e88c102 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Bachelor 5.0/7 or ANU Grad Cert Actuarial Statistics 4.5; maths covering calculus and linear algebra in both routes. Flattened/structural starts 2/1; not accepted with unique boundary. |
| 111568C positive | d33f95d3-c1a2-4762-a6d0-9d7214dd01a2 / c74260617038d883d77704377cba39aab531fc4e24a33bfc1bc675360d8be938 | 111568C / true; same hash true | be39c2a4-1e6e-4cdc-a687-10633e88c102 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Cognate Bachelor 5.0/7; three additional routes incl conjunctive Grad Cert; calculus and linear algebra in every branch. Flattened/structural starts 2/1; not accepted with unique boundary. |
| 121738G positive extra | 6dbae3e4-14a6-4559-bb0a-e2a267249bb8 / 2b5e24670f245e81db2f843440fb8ed8cf6f004dd2ea26fafbe424f069db7dfd | 121738G / true; same hash true | 01c12448-b963-46a0-8e62-8b05e6ed8986 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Bachelor international equivalent; both overall AND eight cognate courses GPA 5.0/7 on subsequent lines; not 121736J's 5.5/7. A prefix starting after the first clause or kind-only line filter truncates evidence. Flattened/structural starts 2/1; not accepted with unique boundary. |
| 002305M negative | 83383d44-a0c5-4052-9564-457ea07bc54e / ff285cbe22b03acc19277856bfe3a805cb5b88840567a5bf461ec9ce630eda5a | 002305M / true; same hash true | 01c12448-b963-46a0-8e62-8b05e6ed8986 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | One start line in menu only; no structural admission heading; immediately Scholarship/Fee Information; must return no clause. Flattened/structural starts 1/0; must stay refused/unchanged. |
| 079653K audience conflict | 0d14c014-90a3-4c38-b3fe-f7101ca7ac82 / d6bd9b8b6122b9ab63801244456fcf9f08d216213c9504ad46d4147f948a9c39 | 079653K / true; same hash true | 01c12448-b963-46a0-8e62-8b05e6ed8986 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Four normalised starts; domestic-only unadjusted rank 70 and separate other applicant blocks; no country equivalence fanout. Flattened/structural starts 4/1; must stay refused/unchanged. |
| 119825D identity conflict | 62aefe7c-a4ce-4151-b8d3-2cb830ca66a7 / d6ca3b3e2b6a8460d3cb0f0272dbd7f7acfb0d2e4e78961c8f32e47b382608be | 119824E / true; same hash true | ec773b8a-2c67-486e-a515-22193c28d1c3 / 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 | Selected evidence prints 119824E (Honours) not 119825D; refuse before reading or writing. Flattened/structural starts 4/1; must stay refused/unchanged. |
| 0101483 unchanged | eb62cd04-0d7d-4276-a650-7f5c1b6d47e0 / f5f75f32566abe7c86d402d1ce8105ebcc01c7e705d6501ce2ad25bc76c41eae | 0101483 / true; same hash true | be39c2a4-1e6e-4cdc-a687-10633e88c102 / 75abffa7-cf3b-409d-a458-13ba480e56c3 | Two retained active international rows cb83e3ed/e09e506b (5.0/7 overall and eight cognate courses); existing-row guard must retain byte-for-byte; signed fields own code but text code list empty, no claim of independent text identity. Flattened/structural starts 2/not checked; must stay refused/unchanged. |

## Rejected C6 rule draft (diagnostic only)
Existing provider aer.heading_sections absent. Existing aer.sources Nepal retained. Pure parser security.aer_heading_section_mapping_v1 and shape checker security.aer_heading_section_problem_v1 return parsed shape and null problem, respectively; this proves schema only, not extraction. This list is **not recommended for switch-on**: start repeats; qualifier lines without kind phrase are dropped and domestic text may be selected. Prefixing after the 'Applicants must present' line would lose first qualification on 121738G. No safe five positive whole-clause test, so not saved as a live rule or mapping version.

```json
[
  "start=Admission Requirements",
  "stop=Credit Granted",
  "stop=Cognate Disciplines",
  "stop=Prerequisites",
  "stop=Adjustment Factors",
  "stop=Pathways",
  "stop=Scholarships",
  "stop=Indicative fees",
  "stop=Fee Information",
  "kind:prior_qualification=bachelor",
  "kind:prior_qualification=graduate certificate",
  "kind:prior_qualification=graduate diploma",
  "kind:prior_qualification=postgraduate program",
  "kind:prior_qualification=GRE",
  "kind:prior_qualification=GMAT",
  "kind:prior_qualification=MicroMasters",
  "kind:prior_qualification=work experience",
  "kind:prior_qualification=professional experience",
  "skip=Ranking and English",
  "skip=Further information",
  "skip=English language proficiency",
  "skip=Prior to enrolment",
  "skip=Diversity factors",
  "skip=Assessment of qualifications",
  "skip=Where an applicant",
  "skip=Unless otherwise indicated",
  "skip=ANU uses a 7-point",
  "audience=all",
  "boundaries=unique",
  "max_lines=40"
]
```

**Build request within approved B6:** use the signed structural heading occurrence (not arbitrary menu copy or last occurrence) and contiguous complete exact clause including continuation lines, connectors and footnote/qualification qualifiers; if release 380 run 2's structural/plain-heading proof cannot distinguish them, refuse by name. Keep domestic-only and wrong code refusals, retained row guard and IN/NP conversion separate. Test these exact signed cases after #2632 proof/writer and EntryGate LIVE; no new engine name, no new code by FieldConfig. Existing 15 menu-only checked texts and two no-heading results do not imply university-wide not published. Current exact reasons below and previously logged source/identity/academic applicability holds remain.

## Exact 92 broad/strict gap crosswalk (Global only; separately paired India and Nepal in native sheet)
| CRICOS | Course UUID | Bound/selected status + evidence | Signed text job and build | Printed year | Normalized starts / structural headings | Current outcome |
|---|---|---|---|---|---|---|
| 002305M | 64b1b21e-7268-475a-8be8-aa674d209f18 | bound 83383d44-a0c5-4052-9564-457ea07bc54e | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 002307J | d9e1b44d-1d27-4719-9d7d-da88f7731d18 | bound 173e6d04-5cb3-403b-9069-4cdc684895dc | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 003132G | a86f0a8c-3dee-4864-a0db-93c1154c4d00 | bound e50e41f5-d6b5-46ef-97da-7d015f158061 | 50e97476-1926-4013-a93b-9958f7d8d29e / c769bd8e2940 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 0101474 | d6d3aa17-c203-46fc-8104-88f760ac2e23 | bound ca8b89ae-68b2-41d7-be04-12c9bd8b2574 | 189fa8c6-7456-4cc5-b918-1fbce4ae47e6 / 11945757b9bd | 2026 | 2/1 | Historical edition plus repeated-boundary hold |
| 023800M | 07a2ce87-9ab6-44ff-8fd9-8349dcb91959 | bound 0e207d17-9919-4a71-ac20-ec5e653b1a6d | 50e97476-1926-4013-a93b-9958f7d8d29e / c769bd8e2940 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 025702G | 1ea14d28-da59-4b95-aedf-5913c99cf39f | bound ce170d33-4fb2-45cc-83b4-8f33a268edf4 | 19684a66-33e6-42d9-839c-b700a05aa648 / c769bd8e2940 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 028147F | 000f5163-94b2-4423-8720-8244a79de86a | bound 6560653c-bd0d-4ea1-9957-0e4dae20703c | 2edec22d-d384-40a7-9f62-61a4d4e46889 / c769bd8e2940 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 029996A | 32d06ebb-9c45-4536-980a-3764e25767ca | bound none | — | — | — | No evidence pin; exact source/bind or identity review |
| 037425C | cd4fc7fd-d9d0-418d-8ab0-1c25711d9149 | bound 7d8ad191-f3aa-48fc-9b40-cba681ec1671 | 50e97476-1926-4013-a93b-9958f7d8d29e / c769bd8e2940 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 048334D | b47db49b-4293-41de-9721-69cf21eb02d8 | bound 319b70b9-cde3-4557-9644-1b4408726903 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 048336B | 540e6075-c258-48a6-87da-ed52a19b9181 | bound 59d750b8-63e3-4633-b588-a5df1839f7e0 | 71e060e5-8f91-46a6-b58d-d0e755e510fc / ac30cc2eddfd | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 048349G | 639f288c-48bf-4e10-83ad-eb80e765ae8c | bound ba040716-03b9-44ec-9449-4c441ff182bf | 5322a7ff-ff29-4ea8-9ca5-84d0c497352c / c32e03af1086 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 048353A | 1af1d355-7d40-4433-b7d4-fa9740a14e3f | bound 42aac12b-8894-49e5-b929-d4af9059e251 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2021 | 2/1 | Historical edition plus repeated-boundary hold |
| 048373G | 88133b1d-d77a-46e7-9a3e-b2e11aa12f34 | bound 3bef33b0-14ba-485a-8493-7b581a43f79e | ae6e57e0-2d85-4b1b-8e8c-09030c603ea1 / c769bd8e2940 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 048375F | 41af43d2-ddf3-44d5-b306-31818c6920fe | bound b7f1c12d-eba9-49d0-808a-a27e76f46fa5 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 048376E | a7b78a74-1c18-4ebb-99a1-01b510b6224d | bound 193e02bb-a946-44ae-bcee-06fa04c05d66 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 048387B | 782658e0-8b8a-43a1-aad8-ca04c738752b | bound 6f23b368-1b30-4b50-b8b9-959a854cb684 | ae6e57e0-2d85-4b1b-8e8c-09030c603ea1 / c769bd8e2940 | 2022 | 2/1 | Historical edition plus repeated-boundary hold |
| 048421E | e124a062-a912-4778-863c-449cb41ace4d | bound 782c0439-5752-4c70-b738-95b1bdad6368 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 048422D | 1da44646-5c26-4be8-a1cb-e7a090a9a8e0 | bound 83460a16-f1ba-4abd-bb81-218e1eb54643 | 2edec22d-d384-40a7-9f62-61a4d4e46889 / c769bd8e2940 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 048423C | f7ed7fc7-bcbc-4c67-8389-444199812607 | bound 7f0154c7-32d8-45fe-a18e-edbde1c0d642 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2017 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 048424B | 1efca4cc-76e4-4b5f-bc22-38ffbced12ef | bound 46e34174-0220-4276-8a57-b52632c78e75 | 2edec22d-d384-40a7-9f62-61a4d4e46889 / c769bd8e2940 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 048425A | f0afb036-b669-4cff-ae88-0682da8d823b | bound 7dcf2b20-b584-423e-8fb1-4c4088f83d61 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 050796M | cf2b0c9e-c976-48ae-bece-073682b9db3d | bound f81c01c2-a20d-4168-9f4e-7e4157949be1 | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 061240A | 1f360684-21f9-4310-b1b5-3aea6cca0956 | bound 66be2b64-08b5-4fd1-8b72-21975ac2397d | 2edec22d-d384-40a7-9f62-61a4d4e46889 / c769bd8e2940 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 062232D | a5eab06a-3440-414f-94b3-89daa22d7894 | bound 518fd519-0199-4652-9fe9-02b0569402e5 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 062233C | b84a4815-cb04-4c47-8f8c-2f07a96db139 | bound 9d8e2864-e0d7-4766-be96-14d8bfc8fc92 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 063990B | de187c1c-9d1e-4cfd-9639-d57af641ce9c | bound 591978d2-96d7-4e56-b162-9db74d570c7c | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 069088F | 2966d84c-fda3-4d15-98e7-f14e327749f5 | bound da4b6075-fd15-4556-af5e-275b7ed6bf06 | 19684a66-33e6-42d9-839c-b700a05aa648 / c769bd8e2940 | 2027 | 1/0 | Menu-only start (zero structural headings); source/scope hold |
| 069537G | 78e59985-f5c1-4279-843e-a9710efa4e7a | mismatch 406cec81-749a-44c2-b9e1-3f60bacd93be | e2da0b19-07dc-4ed2-a2cc-fa411c6e6fa8 / ab1854077cc9 | 2027 | 4/1 | Mismatch; no admission |
| 073993E | 2a553f76-b8bf-4e2b-9cf9-a90ac2f10f4d | bound 3364bc88-44e2-4746-a39e-e343ddb56a38 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2020 | 4/1 | Historical edition plus repeated-boundary hold |
| 074016B | bc18cbf5-1ac0-439f-98d9-3821d4cdce33 | bound ff8b9b7c-9133-4973-8462-d432149cda13 | 629d74ca-4367-475e-a6c0-6790cd6c6a95 / c769bd8e2940 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 077442D | e103c217-0e58-448c-8250-364b70571558 | bound 70fe6c9a-7a8c-4cce-9226-37e870cfc317 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 077943E | 12fcb198-46f6-4010-bb9c-863eadbfa2e3 | bound c79bcce6-9770-4d16-9561-6d0b53871c3b | 2edec22d-d384-40a7-9f62-61a4d4e46889 / c769bd8e2940 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 079093D | 71988dca-f507-4c34-bad4-87b3246b9ab8 | bound 48fb54c4-1c2d-451b-9392-27c5dd31f2a9 | 6fb366b9-b154-4449-968d-9a31929c7ed9 / c32e03af1086 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 079094C | 603633e1-7936-4c5c-ad7d-c3eebf2f20f9 | bound 1c9533a5-8e25-41fb-b432-649b7dcab3c9 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2020 | 4/1 | Historical edition plus repeated-boundary hold |
| 079095B | d89fdd39-f906-4111-a69a-cca427a95c38 | bound 10f8cec7-25f8-4a5e-b4c7-ec8136fd8959 | 354c5a79-464d-4e8d-a340-6d6ab5b2e495 / c769bd8e2940 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 079653K | c3f4a396-7c0e-40fc-988b-36016e311cdf | bound 0d14c014-90a3-4c38-b3fe-f7101ca7ac82 | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 079656G | d797906d-9279-4b31-8ead-cfa399f17351 | bound 23f08387-d579-4140-b79e-42f53c5ed93d | 82a7ece2-de04-4ef3-8301-253d97390624 / c32e03af1086 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 079657F | 1b7fd8aa-4562-46c9-bd74-9e3a13c0d2e0 | mismatch none | — | — | — | No evidence pin; exact source/bind or identity review |
| 082265G | e111f397-eb54-41aa-b977-41ff17c1452a | bound none | — | — | — | No evidence pin; exact source/bind or identity review |
| 082266F | 23b0a6cc-14e4-4c87-934a-1820a66c266a | bound 9e5f5a18-d8c6-4d5f-8ddc-b0e90f29b174 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082269C | 2805013f-7b0d-4f95-849f-0c1daf663589 | bound eb36762a-5879-435c-8f92-a419bd6f462f | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082271J | ef8a4b5b-0019-4a18-928b-87c646be2696 | bound 3b5b2dc5-01e8-40d1-acec-01fbfafa2347 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2021 | 2/1 | Historical edition plus repeated-boundary hold |
| 082272G | 3848fe3d-9ec8-44d2-9358-ee5650cb6ce1 | bound 95522562-8353-4c8a-a352-808859f7289a | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082273G | 02d33663-8b3e-497b-a202-82fb93121ef8 | bound d1c7b8b9-6bae-41f0-b902-09f52af074f5 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082301G | 759f1085-4f53-4d57-b137-6efa5993f789 | bound 87f06863-155b-422e-9afb-7f14419573ca | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082304E | 50c94acd-a3bf-46fa-9886-31ef95b29e5d | bound 50a7a4d5-c456-4dac-9dda-d5b1f2ae9531 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2025 | 2/1 | Historical edition plus repeated-boundary hold |
| 082306C | b4ab16a8-7edd-4c80-b6c2-6f0f7f34d7f0 | bound 595aecc3-329c-4602-9fd4-fd59fa1d70c1 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082345G | fe6324bd-a715-4e6a-9b26-70f4c06a3b11 | bound 84870970-ec16-4bd2-ad8c-95b68b70ed4d | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082349C | c4e9b2b3-43d0-4c65-babc-d1903f3e2d32 | bound 7230532d-bee8-4bcc-aa99-9985f1656fcb | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082351J | 7291f15b-2dfc-4314-89e6-19e126003bd8 | bound 42f5af79-1ffb-4ec2-850e-5473124d306c | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2024 | 2/1 | Historical edition plus repeated-boundary hold |
| 082353G | e68ec560-df17-49ff-a440-8c49f3973432 | bound c347ade2-e344-4408-b8fe-af089f6f1ab9 | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082354F | aec28043-9a11-4ddf-9ec3-afdbce37e43e | bound a10e1389-e578-4342-a173-3d063a32185d | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2019 | 4/1 | Historical edition plus repeated-boundary hold |
| 082356D | 1ebf5aac-afbb-42ed-825d-c224de85950c | bound eb21a654-9f55-4ef9-9f84-81dd11394bf1 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082373C | f179f6da-387d-4606-9616-ca11af16980c | bound 67ac0990-e99a-4ca5-b9e1-e407f0c92c42 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 082701C | cda77da6-2ddc-4fcd-8bee-b848027b1195 | bound ab4d9bab-9c74-437e-b019-011995703b11 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2022 | 4/1 | Historical edition plus repeated-boundary hold |
| 082708G | e12cb2f2-20e1-4f34-9b07-1ace1b2e0a65 | bound 1b48bb06-3bc5-4851-ba2c-096322f18853 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2022 | 4/1 | Historical edition plus repeated-boundary hold |
| 082709F | 346ffb41-bc21-4b9c-a623-c78aa724428d | bound 4adcd3b7-7f3b-482c-bd8e-d46d2728f408 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2021 | 4/1 | Historical edition plus repeated-boundary hold |
| 085331M | b3278b5a-5276-412f-acae-6f03ea2f7c22 | bound 4390b5c7-6f7b-4627-85ef-cd99adb79855 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2016 | 2/1 | Historical edition plus repeated-boundary hold |
| 085332K | bedb9d22-1d9a-4894-8b80-4130f9ad51a6 | bound 5b3197a3-08f6-42a0-ad6c-63ddccc3b314 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2022 | 2/1 | Historical edition plus repeated-boundary hold |
| 085447K | 31dc49e9-2cc8-4936-a581-1a65f5c49258 | bound 8fc0af37-ce75-48c5-84fb-1a722bbc7e4c | ae6e57e0-2d85-4b1b-8e8c-09030c603ea1 / c769bd8e2940 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 088510F | 50536796-134a-4833-bfe2-121153ac5365 | mismatch none | — | — | — | No evidence pin; exact source/bind or identity review |
| 091188G | d65e431b-f0f0-4a73-a276-ec1b89ee49e9 | bound be6d120a-e409-431b-bb98-d31a9c9acba5 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 091195G | 2fd9d6b2-882b-48e1-b613-59b3e2dc055c | bound c3f9db33-6a56-4e8b-8186-5d1c8839c2bd | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2017 | 2/1 | Historical edition plus repeated-boundary hold |
| 091197F | 93e2f173-bc64-495a-a765-c00df44d0bcc | bound 1d238d14-6342-46d2-8b2b-fe96f1f0fb78 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2020 | 2/1 | Historical edition plus repeated-boundary hold |
| 091198E | e6110c3c-aced-45ab-935e-a90911e625bb | bound ca4d8b66-580e-4994-ba5b-c068906bb0ca | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2019 | 2/1 | Historical edition plus repeated-boundary hold |
| 094628G | 28366474-ba79-493c-bb31-4a74444912f6 | bound 74ed840a-dc20-427e-9c96-878f5318425f | 2edec22d-d384-40a7-9f62-61a4d4e46889 / c769bd8e2940 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 096437K | 05dcfb08-0464-4fa9-993a-5c7e6ded876d | bound 49fadd3e-7efe-4006-b26e-480bf205df02 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 096442B | 70cc0dde-fd30-4139-b154-81fd454ee5be | bound 2fb2c063-3232-45ce-99f6-06c1b6414ac7 | 468ba261-aaba-4b0f-8fa2-50a7e0bf9fe5 / ab625ae58695 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 097615M | 9e218809-918b-40be-b600-ff535df8faa6 | bound 082d11b1-8f0c-402d-866a-1d42509da05d | ae6e57e0-2d85-4b1b-8e8c-09030c603ea1 / c769bd8e2940 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 099471F | e21bc33b-36be-43fe-9eeb-5588317acccc | bound 50ebc4cc-2f66-47eb-82ec-b580efb2c76e | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 099472E | 91151017-cb66-45fe-a392-8ed3ce406fa0 | bound 8dfea4c4-8b70-489a-bbc5-41fb42109482 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 099473D | 3c51e4d7-1cf7-452b-983b-fcf23e678b80 | mismatch d0c9424c-17c9-4e69-a987-33b12df316d0 | 44a98a81-497b-4c07-953b-e179bbb9b540 / c769bd8e2940 | 2025 | 2/1 | Mismatch; no admission |
| 102924G | 3b5946b2-270e-4a71-ac14-ebb30da7014d | bound 1241a86b-426d-437c-8323-7a47d12cdfe5 | 354c5a79-464d-4e8d-a340-6d6ab5b2e495 / c769bd8e2940 | — | 0/0 | No admission heading; source/L4 review |
| 103365C | 5814c6d7-eb08-474e-bb57-dadac550d6d2 | bound 45af2763-d620-40ef-afb2-d88dafd8ee0e | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2025 | 2/1 | Historical edition plus repeated-boundary hold |
| 103366B | ab52aad3-55f1-43a4-a9d9-e0294e3ade16 | bound e139a4de-0e93-4a3f-92d8-4f954f1b718a | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | — | 0/0 | No admission heading; source/L4 review |
| 103373C | 08ae39fe-70db-45d1-a539-12ee4e1f2ffa | bound d93849e9-3503-4c98-95cb-91103fa6a0d1 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 103867C | 418df251-a3cb-44ec-8d3d-2096ce7bd7bd | bound 3bf56cd4-2b9c-4a43-8a0b-bc500872d236 | ae6e57e0-2d85-4b1b-8e8c-09030c603ea1 / c769bd8e2940 | 2023 | 2/1 | Historical edition plus repeated-boundary hold |
| 103871G | 4c730062-2b24-4b7b-b39e-013463bd039c | bound 4bc200fc-2139-410e-9edd-1fb174360ea1 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2025 | 2/1 | Historical edition plus repeated-boundary hold |
| 108316E | b1f67597-8668-45ed-857d-1f7cd1fb0afc | bound 59fc835d-d867-430e-8dfd-bf6a3bf0e915 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 108331F | aafd0e99-e1e9-451e-9bf0-bbb14a12fc21 | bound 3310abb6-5838-4a49-b3e5-fbc8c4f7d469 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 111567D | a30b9542-925a-4fd1-b93f-e9b5385478df | bound 116c629d-75ba-4a87-a960-479b062984d3 | 189fa8c6-7456-4cc5-b918-1fbce4ae47e6 / 11945757b9bd | 2026 | 2/1 | Historical edition plus repeated-boundary hold |
| 111568C | 92568bb4-fb83-43cb-858f-d967f2d202c2 | bound d33f95d3-c1a2-4762-a6d0-9d7214dd01a2 | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 112692B | a5026049-5691-4110-8ea0-4f73f5176038 | bound c413f102-e85d-4513-a769-92c8d099e963 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 113800F | 15bae374-fdb0-41cb-9eeb-7f7c2c2cac89 | bound dee11e9f-0828-4969-bbe7-5f7e775dc0a6 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 114600F | 56d3ec29-7676-4df5-a138-293927dad494 | bound none | — | — | — | No evidence pin; exact source/bind or identity review |
| 117466E | a4c54d7a-000d-48f0-a366-02f80cbc4a1b | bound d5a19d06-e6fb-4594-987c-66ed1d8ab91a | 629d74ca-4367-475e-a6c0-6790cd6c6a95 / c769bd8e2940 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 117471H | 715ad317-0f4e-4673-a59c-1e09a10cdb47 | bound 414b3a85-b8f5-4841-9bbf-a50ce695b615 | b14349d6-26a5-48cc-b1d9-35672fa804b0 / 9399c52ed204 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 119824E | 2ef98755-08a0-4a60-a63e-a8fd213c04bc | bound b274eff4-b89d-43ac-80d1-a8b8f5d15751 | e17cdb52-8001-4f48-b46d-982e31df9712 / c32e03af1086 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 119825D | d64de488-3a4e-4e9d-8643-cdca60f6aa9f | bound 62aefe7c-a4ce-4151-b8d3-2cb830ca66a7 | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 4/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 121736J | d0b89241-96a5-47d9-8b75-ca5f41b5396b | bound c7e2c38e-8f75-4ca0-804f-d506e17174e7 | 354c5a79-464d-4e8d-a340-6d6ab5b2e495 / c769bd8e2940 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |
| 121738G | d91c817f-56be-4ab5-8de0-8d3c5e8c495c | bound 6dbae3e4-14a6-4559-bb0a-e2a267249bb8 | 338e9f43-f5f0-42cd-81b4-18b6d3d28a98 / ab625ae58695 | 2027 | 2/1 | B6 unique boundary refused; verify exact identity and complete clause |

No canonical row, provider matrix, page bind, reader-rule or mapping version was written. Fees v14 and intakes v21 remain. The old current-copy links 073988B / 078937F now have new 2027 own-code binds and already active international entry rows; no AE first fill ascribed. B6 run 1 not live; existing reasoned register crosswalk suffices for gap closure with blockers, not active reader completion.
