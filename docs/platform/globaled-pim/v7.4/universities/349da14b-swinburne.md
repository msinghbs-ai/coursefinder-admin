# Swinburne University of Technology (349da14b-66b1-4c57-9dfd-6f9c36412432)

Courses (active): 408 · Target year: 2027 · Board row: 8
Switched-on versions (last live read): fees 24, intakes 24 · Older versions not retired: 5

## Claims
| Lane | Chat | Claimed | State (claimed / handed-on / closed / closed with blockers) | Closed |
|---|---|---|---|---|
| Main FieldConfig | S3-FieldConfig | 21 Dec 2026, 22:27:06 AEDT | claimed (engine blocked after real link gain) |  |

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from UNIVERSITY-BOARD.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close: admitted / 2 / 3 / 4 / 5 / 6 | Gain (courses) |
|---|---|---|---|---|
| links | 185 / 48 / 0 / 0 / 175 / 0 | 233 / 0 / 0 / 0 / 175 / 0 | 48 first fills; 3 replacements |
| fees | 178 / 0 / 0 / 60 / 170 / 0 | 178 / 0 / 0 / 60 / 170 / 0 | 0 |
| intakes | 187 / 5 / 0 / 44 / 172 / 0 | 187 / 5 / 0 / 44 / 172 / 0 | 0 |

## Sources (stored evidence by role)
| Role | Address | Evidence id | Edition / year | Used for |
|---|---|---|---|---|

## FieldConfig section

### Main FieldConfig · 21 Dec 2026, 22:46:05 AEDT · progress with engine blockers

- Claim baseline: 408 active. FIELD-COVERAGE-ALL gaps links 223, fees 230, intakes 221, deadline 407, English 4, academic entry 204, description 208, delivery 172. FIELD-PICTURE links 185/48/0/0/175/0; fees 178/0/0/60/170/0; intakes 187/5/0/44/172/0. Active fees/intakes v24 are bound to old reader build `ac3969b4bb6c`; current intended build is `c769bd8e2940`.
- v28 was tested using the actual saved mapping object, not the numeric version token. Current-build job `296d2544-cf33-45cb-b354-73bd405a48bc` completed 16/16, failed 0, reused 0, wall 12.029 s, estimated USD0.008, no Firecrawl capture/credits. All eight fee and all eight intake registered case verdicts matched, including negative and conflict controls. One qualification call using `admitted_subset` returned passed=true but saved only the fees module: `modules_passed=[fees]`, fee agree 6/disagree 0/mapping read 8; intakes `intake_compared=0`, admitted rows 0, mapping-only rows 7 and no intake row_rule. Under §1a the target intake module is missing, so no intake activation was legal. Active v24 remains unchanged; no duplicate qualification or replay.
- Whole-university stored-only Admit now request `ccd464fd-6693-4378-9f35-1ced5e1d8b49`, window `5ab87262-6146-4be1-9d49-1258fb2f0f02`, run `0a716464-9356-4a8c-a458-c0574b0b68ee`: preview 407 courses / 544 container items / 0 Firecrawl / 0 AI. Plan passed 231/232 linked courses, but read/admit/validate/publish each produced n_in=0, n_out=0, `NO_FIELD_MODULE_RAN`; both fees and intakes were skipped `NOT_BOUND_TO_BUILD: v24 ac3969b4bb6c`. At this checkpoint the run remains `admitting`, stage_seq 10, attempts 5, next_at already due. Do not replay; settle this exact request after the current-build binding/lifecycle correction.
- Governed stored-evidence link admission request `f83e844c-34f8-4cb5-9dcc-dc29532ace27`, unit `78bf2dde-d296-43d6-ac23-ed27efd1ad22`, settled done: 408 examined, 48 filled, 3 replaced, 176 unchanged, 51 receipts; holds 172 NO_BOUND_PAGE, 5 URL_NOT_THE_READ_EVIDENCE, 4 IDENTITY_NOT_CRICOS_OR_EXACT_TITLE. FIELD-PICTURE now links 233/0/0/0/175/0 and FIELD-COVERAGE-ALL link gap 175. No capture and no Firecrawl credit.
- Consumer proof: all 51 changed courses are `publication_status=unpublished`. Canonical row/evidence/identity basis read back for every receipt; three sampled course identifiers in Website v3 and Zoho v3 return NOT_FOUND, and the aggregate status check shows 51/51 unpublished. Publication is therefore a separate owner/blocker, not an admission failure.

ENGINE · S3-FieldConfig · Swinburne · intakes qualification · v28 job 296d2544 is current-build 16/16 and all eight registered intake cases match, but `uni_adapter_mapping_qualify_v2(...,'admitted_subset')` saved fees only, `intake_compared=0`, admitted_rows=0, mapping_only_rows=7 and emitted no intake row_rule. Preserve active v24; no activation or duplicate qualification. Owner COORD/S2-Build: carry the target module and registered intake cases into the saved qualification.

ENGINE · S3-FieldConfig · Swinburne · on-demand lifecycle/current-build binding · request ccd464fd / run 0a716464 previewed 544 items but all four executed stages returned `NO_FIELD_MODULE_RAN`; active v24 fees/intakes were skipped `NOT_BOUND_TO_BUILD: v24 ac3969b4bb6c`. Run remains admitting after due next_at. Owner COORD/S2-Build: settle the original idempotently and require a current-build active module before admitting; no duplicate request.

BLOCKER · S3-FieldConfig · Swinburne · consumer visibility · all 51 link receipts affect unpublished courses, so Website v3 and Zoho v3 correctly return NOT_FOUND. Owner publication lane/COORD: publish eligible courses through the governed route, then recheck the same receipts; do not mutate publication status here.

#### Exact governed link differences

| Receipt | CRICOS | Change | Before URL | After URL | Identity | Evidence | Consumer |
|---|---|---|---|---|---|---|---|
| #441781 | 079129G | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-design-communication-design-honours/ | exact_title | `a51e99b6-391c-4d73-9f5b-270223b71d28` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441782 | 063370G | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-aviation-management/ | exact_title | `a03dcfd0-a25c-48f2-95c4-0804f6be6502` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441783 | 075585E | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/master-of-business-administration/ | exact_title | `4d3e3a76-efb8-4028-b523-71c75194b7a4` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441784 | 095879C | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-engineering-honours-professional/ | exact_title | `efd18aff-2a1b-47d1-bda4-b2d230067b98` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441785 | 088406F | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-engineering-honours-professional/ | exact_title | `efd18aff-2a1b-47d1-bda4-b2d230067b98` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441786 | 095827D | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/master-of-supply-chain-innovation/ | exact_title | `a8722c9b-2c00-4832-904e-54a193ea4e9c` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441787 | 074406K | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/master-of-construction-management-practice/ | exact_title | `340925d0-b6bf-4959-850d-78f36239c4a0` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441788 | 113264C | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/swinburne-foundation-program/ | cricos_code | `460057d8-5452-4b78-8120-7f3c2fff060e` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441789 | 088404G | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-computer-science-professional/ | exact_title | `a57fef88-2643-4063-abcb-020c73997c7b` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441790 | 067096M | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-information-and-communication-technology/ | exact_title | `77d149f1-e80d-4244-bee4-a16d987c0adf` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441791 | 0101744 | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/postgraduate-qualifying-program | cricos_code | `35044e07-7860-4a7a-902f-c5f0da2a87c5` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441792 | 096282B | replacement | https://www.swinburne.edu.au/course/research/doctor-of-philosophy-and-graduate-certificate-of-research-and-innovation-management-business | https://www.swinburne.edu.au/course/research/doctor-of-philosophy-and-graduate-certificate-of-research-and-innovation-management-science/ | cricos_code | `5d5cece4-6f16-42ff-b40d-092f6abef962` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441793 | 092704F | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-laws-bachelor-of-engineering-honours/ | exact_title | `78235249-9281-42ed-8e1e-2194d306c978` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441794 | 085471K | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/diploma-of-design-unilink-dp-des1 | cricos_code | `ebef35cf-781f-4f89-9eac-56d2b6bf5178` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441795 | 097341K | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/master-of-business-administration/ | exact_title | `4d3e3a76-efb8-4028-b523-71c75194b7a4` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441796 | 108344A | first fill | NULL | https://www.swinburne.edu.au/courses/find-a-course/applied-innovation/ | exact_title | `3016b775-9fa4-445e-9a71-aa6db52f9076` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441797 | 082696F | first fill | NULL | https://www.swinburne.edu.au/course/research/master-of-information-and-communication-technologies-research/ | cricos_code | `fbb65538-2d5f-4964-b9cc-ec10dfdc1da6` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441798 | 088383G | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-business-professional/ | exact_title | `0a1e23f2-8cf5-420c-9c50-d8ca3e0e25dc` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441799 | 0101392 | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-education-early-childhood-teaching | cricos_code | `192246a6-7ea1-492a-a42f-431ad0c73dab` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441800 | 064191C | first fill | NULL | https://www.swinburne.edu.au/course/research/doctor-of-philosophy-information-and-communication-technology-integrated | cricos_code | `4ffe490e-745a-433a-8b62-bccaa0b44fa6` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441801 | 064187K | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/associate-degree-of-aviation/ | exact_title | `8e7aeb69-ce03-4836-ac46-9ad54449d7d6` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441802 | 082697E | first fill | NULL | https://www.swinburne.edu.au/course/research/master-of-health-sciences-research/ | cricos_code | `0ab096d8-2f21-4a05-b86d-68bcaef02ecf` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441803 | 092705E | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-laws-bachelor-of-media-and-communication/ | exact_title | `be260a94-a230-4077-91f2-7cc96ad3639b` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441804 | 085475F | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/diploma-of-information-technology-unilink-dp-ict1/ | cricos_code | `9956de7b-3b5b-4490-831d-bd80964c9588` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441805 | 085378G | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-education-early-childhood-teaching/ | exact_title | `2813c7e0-3668-4750-81a8-070640f57477` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441806 | 092168C | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-engineering-honours-bachelor-of-computer-science/ | exact_title | `7fe7ba1f-c13f-4a6e-8dac-ad1293b94a82` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441807 | 096402K | first fill | NULL | https://www.swinburne.edu.au/course/research/master-of-law-research/ | cricos_code | `60138199-39c7-4fa0-9e77-10b8920bc105` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441808 | 092708B | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/master-of-human-resource-management/ | exact_title | `ba003130-5816-4c8e-aa67-f35887f61c6b` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441809 | 092508K | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-engineering-honours-bachelor-of-science/ | exact_title | `258f84d2-5bf6-4aee-93c4-9466011029f6` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441810 | 092696A | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/graduate-diploma-of-project-management-swinburne-online/ | exact_title | `6beb1562-d7cc-4c68-8ed9-ed8cb20dbdd8` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441811 | 088398A | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-media-and-communication-professional/ | exact_title | `e35b3036-aa54-4c3f-b307-09d8daf3b7e6` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441812 | 092167D | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-engineering-honours-bachelor-of-business/ | exact_title | `ce11cd9c-b6ca-4df2-8103-b8878d28f7ba` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441813 | 108357G | replacement | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-information-and-communication-technology-bachelor-of-applied-innovation | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-information-and-communication-technology-bachelor-of-applied-innovation/information-technology/ | cricos_code | `cc2da36b-0b24-4e1a-99be-a78a9ebda80f` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441814 | 078917K | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-computer-science/ | exact_title | `f9f9cc6a-1901-4aab-be67-d3126fda4c99` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441815 | 088408D | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-science-professional/ | exact_title | `44ce5ef7-c256-48ad-9904-f942e29745ec` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441816 | 113000E | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/graduate-certificate-of-business-administration/ | exact_title | `d2bc1294-38ef-46b8-b2fc-68434c28c224` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441817 | 088407E | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-information-and-communication-technology-professional/ | exact_title | `b2335a91-4b03-4524-ae94-0c5fc23ebdb1` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441818 | 105816J | first fill | NULL | https://www.swinburne.edu.au/course/tafe/diploma-of-graphic-design | exact_title | `6e9f0789-2aaf-404c-804a-acbddfa485af` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441819 | 085477D | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/diploma-of-engineering-unilink-dp-eng1 | cricos_code | `9a6e41bf-add2-461d-ba7f-df3af7ef1f1c` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441820 | 111771M | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-laws-bachelor-of-psychological-sciences/ | exact_title | `c94ca658-01f5-45ea-a01e-cf2f4f3e1197` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441821 | 060728G | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-science/ | exact_title | `b5ac8bc8-3550-45b0-b142-6e56d76b7f51` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441822 | 118323A | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-construction-management-honours/ | exact_title | `123abc8b-4e19-45ce-ad87-439e3d5d01ef` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441823 | 089744B | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/diploma-of-arts-and-communication-unilink-dp-artcom | cricos_code | `3d020e83-5606-4b82-927d-2a478b0e8882` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441824 | 089746M | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/diploma-of-science-unilink-dp-sci | cricos_code | `982abeb5-0d0b-4fb9-912a-c6c78b077e16` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441825 | 063366D | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-business/ | exact_title | `e65252b3-ac5e-4053-b9fe-d0f3425d05f4` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441826 | 088387D | first fill | NULL | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-psychology-honours/ | exact_title | `c1682dbf-ae06-4d82-987d-bf124f55fffc` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441827 | 0102124 | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/elicos-english-language-intensive-course | cricos_code | `0fe11957-bef7-4028-8411-13c51dd78963` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441828 | 075583G | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/graduate-certificate-of-business-administration/ | exact_title | `f34bc384-01de-40b7-96d7-f532124c0d13` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441829 | 088689A | first fill | NULL | https://www.swinburne.edu.au/course/degree-pathway/diploma-of-health-science-unilink-dp-hsc1 | cricos_code | `25d8d489-d873-44d3-ad2d-23a05a47ecbf` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441830 | 118262J | replacement | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-business-analytics-bachelor-of-business | https://www.swinburne.edu.au/course/undergraduate/bachelor-of-business-analytics-bachelor-of-business/cyber-security-management---finance/ | cricos_code | `92a1d34e-1381-40bb-8a91-d01d92c95dd9` | unpublished; Website v3/Zoho v3 NOT_FOUND |
| #441831 | 092697M | first fill | NULL | https://www.swinburne.edu.au/course/postgraduate/master-of-project-management/ | exact_title | `9606bfb7-6b7c-46e9-bf2f-a20782f01160` | unpublished; Website v3/Zoho v3 NOT_FOUND |

Next: keep Swinburne claimed. Poll only request `ccd464fd-6693-4378-9f35-1ced5e1d8b49`; do not replay. When the qualification target-module omission and current-build binding are fixed, independently activate the proved module, admit fees/intakes, verify receipts and publication visibility, then classify the remaining 175 link source rows and other-field groups already enumerated by `gap_closure_summary_v1`.

## EN section

## AE section

### AE-74 · 21 Dec 2026, 12:13:02 AEDT · Swinburne academic entry · blocked disposition
- Claimed 12:08 AEDT. Both mandated reports executed, 53 AU universities, 11,384 active, 5,718 any-row gaps; 35 reader-status fees/intakes exceptions; separately UNIVERSITY-BOARD.sql gives zero entry pointers. Swinburne 408 active / 204 any row / 204 gap (same after independent scoped read-back). Only 146 international/all, 25 international/all numeric or minimum-grade courses, **0 named-country canonical course rows** (provider matrix historically separate). No course-country completion inferred. FIELD-PICTURE links 185/48/0/0/175/0; fee 178/0/0/60/170/0; intake 187/5/0/44/172/0 for foundation context, not AE changes. Exact no-row inventory 176 linked/unbound +16 latest exact-title +12 latest CRICOS-bound; latter one technical report 081128B/fe1d50c3 excluded, 11 own-page candidates (6 first current signed reads, 5 not newly examined). All counts distinct courses.
- Fee/intake active older v24, entry off; v25–29 are existing unrelated drafts/qualified versions, do not retire or use as an AE base; no AE draft created. Existing v24 digest b6671a04b2347a6c8cca99a7114ad0a7 carries descriptive entry plan, not a live entry module. Registered India e372fa3f-99af-4bba-8c13-bffb1d53ba31 / general 11dd70e9-ec55-4353-b4f8-350834bd4c8a historical signed job 872ed452-9870-49bf-b7c2-48ba16625224 yielded proven=false/no academic table; general outline is English only. India CBSE/ICSE example and separate state-board examples not published as exact course cut-offs on reviewed source; Nepal absent; global qualification/level and exact course overrides remain separate. No unchanged comparison replay.
- First current-build stored-only page_text 990d3ef7-7d34-4038-8087-9ff8028c54f3 c769bd8e2940: 6/6 success, 3.610 seconds sum wall time; actual pooled spend unknown; no Firecrawl/AI, no canonical writes. Signed current source fixtures (not typed entry proof; not 5/1/1/1 qualification):

| CRICOS | Evidence prefix | Source interpretation / control |
|---|---|---|
| 107337H | 0ab578c8 | International Year 12 equivalent and VCE Units 3/4 English study score 23 OR EAL27; Maths20 in one of General/Methods/Specialist or equivalents. ATAR75 domestic not course-country %. Explicit 2027 starts, international prerequisites named. India/Nepal scores not printed. |
| 088386E | 3a806730 | International Year 12 equivalent; English study score 25 OR EAL30 or equivalent. ATAR80 domestic; distinction70% / guarantee75% applies to fourth-year progression, not initial admission. Keep alternative graduate route separate. |
| 083471D | 3a76f344 | Bachelor/higher award with IT <1/3 degree OR three years relevant work OR international-only PQP. No India/Nepal grade; 2027 exact applicability not established (mixed view). |
| 0100999 | e363be61 | Relevant 3-year bachelor AND (within 10 years OR relevant postgraduate studies OR relevant work); 62.5cp prerequisite: 25cp second-year-plus physiology AND 25cp second-year-plus biochemistry AND 12.5cp food science at any level; retain equivalent learning and placement prerequisites. No India/Nepal numeric cutoff; mixed view requires year/audience proof. |
| 119574G | 9481b2d7 | Minimum age 17, Victorian working-with-children check, explicit capabilities and placement obligations. Not course-country academic grade; transition and audience remain separate. |
| 0102124 | 0fe11957 | International-only ELICOS, English proficiency/placement block, 2026 start; must be empty for academic country minima, not an academic grade. |

- Exact title group needs independently proved identity and applicability: 064187K,074406K,075583G,075585E,079129G,085378G,087852C,088406F,095606F,095827D,095879C,097341K,108344A,109238F,113000E,118323A. Two shared hashes and one known different printed CRICOS need controls; no unsupported title fallback. No source capture or binding mutation.
- 6/6 Sheet values and native WRAP/MIDDLE verified in Swinburne entry 2027 A999:C999 and Swinburne 2027 A856:C856. Historical rows unchanged. Visual render not checked. No admissions, test-ready handover, no switch-on, receipt or consumer change; gain 0.

BLOCKER · Swinburne University of Technology · academic_entry · 204 no-row courses (overlap) · no-route · v24 / 990d3ef7 / 872ed452 · COORD → S2-Build (99 §2/101 §3) · governed saved-version typed entry comparison and writer live
BLOCKER · Swinburne University of Technology · academic_entry · 176 of 204 · source · live latest bound evidence inventory · UniScout/FieldConfig · exact eligible own-course page and binding, 2027 international applicability
BLOCKER · Swinburne University of Technology · academic_entry · 16 of 204 · layer4 · exact-title binding inventory including 118323A/123abc8b, 088406F+095879C/efd18aff, 075585E+097341K/4d3e3a76, 108344A/3016b775 · Layer 4/FieldConfig · establish exact offering and source role, no title fallback across conflicting codes
BLOCKER · Swinburne University of Technology · academic_entry · 1 of 204 · source · 081128B/fe1d50c3 (technical report) · UniScout/COORD · exact own course page, not research artifact
BLOCKER · Swinburne University of Technology · academic_entry · 11 remaining CRICOS-bound no-row (6 first current signed samples; 5 other) · source · 990d3ef7/e372fa3f/11dd70e9 · FieldConfig/COORD · own international year/qualification and companion scope; IN examples not course cutoffs, NP absent on reviewed central, global exact alternatives must be typed; never merge scales

Next step: re-open only when 99 §2/101 §3 current typed route/writer or fresh source/Layer4 evidence changes; rebase any eventual draft on actual switched-on cumulative configuration. AE closed with blockers under AE-10 precedent, not delivery complete. Next board row UTS.


## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|---|


### 21 Dec 2026, 10:32:00 AEDT · UA-18 links (before the university-completion mandate was read)
| 21 Dec 2026, 10:32:00 AEDT | `343a938c-983c-4d5d-a6a2-82d7b00032b1` | links, 1 chosen exact signed courses | 1 / 0 / 0 / {} / 0; 1 examined | #439534 | canonical all checked; Website v3 and Zoho v3 all receipts matched |

- Field picture (classes 1/2/3/4/5/6), before → after: links 184/49/0/0/175/0 → 185/48/0/0/175/0; fees 178/0/0/60/170/0 → 178/0/0/60/170/0; intakes 187/5/0/44/172/0 → 187/5/0/44/172/0. Net newly filled link courses: 1; replacements: 0. No closure claimed.
- Current reader roster read later this restart: fees older build v24; intakes older build v24; older versions not retired 5.
- Receipt specimens (old → new, evidence):
  - #439534 0100753: NULL → https://www.swinburne.edu.au/course/undergraduate/bachelor-of-psychological-sciences-bachelor-of-criminal-justice-and-criminology/; `5b1a6a51-4de0-4422-9470-ebfd6e507d3c`; canonical/Website/Zoho all equal: true
- Preflight class 2 counts, non-exclusive (not admission holds): class2=49; oldEdition=0; hashAbsent=4; identityMismatch=35; addressMismatch=0; signedLinkAbsent=18; pending=0; locked=0; remaining class 2 is not established proof of admissibility. Exact stored page roles, audience/edition, signed output, identity conflicts and Layer 4 are to be resolved by FieldConfig/COORD. Full receipt details and exact held examples in [S3-UniAdmit outbox](../coord-s1/mailbox/S3-UNIADMIT-TO-COORD-S1.md).
- Next step when this university is claimed: read this admission log, check changed bindings/proof/current reader activation, address remaining field gaps and blockers inside the university. Never replay `343a938c-983c-4d5d-a6a2-82d7b00032b1`; no fees/intakes request was made in this link-only run.

### AE-74 addendum · 21 Dec 2026 12:24 AEDT
AE-11 and updated completion mandate §4a require capture attempt before class source is accepted. Reopen the earlier source disposition after current UTS claim is completed/handed-on; 176 unbound, 1 wrong artefact (technical report 081128B) and 11 CRICOS-bound scope groups are source worklists, not established nonpublication. First inspect v24 declared view and UniScout profile/verdict, exact newest owned copies and prior crawl attempts; one provider-scoped window, attempt genuine missing current evidence only, report credits, close window. Do not invent links, recapture current stored copies or convert central country examples to course cutoffs. Correction: central board example is CBSE/ICSE not ISC. Keep identity and engine holds, 204 missing course rows, no writer route and no admission. Ask COORD to reopen AE-74 on board; UTS is next handed-on row, then resume Swinburne before UQ.


## EN section — EN-20 · 21 Dec 2026, 15:13:43 AEDT · HANDED-ON (not closed)
21 Dec 2026, 15:13:43 AEDT · EN-20 Swinburne HANDED-ON with exact blockers, 404/408, 4 missing. L3 all four no_proven_page with unresolved identity. Three existing candidate URLs capture attempted (direct and Firecrawl 404), 3 actual credits, window 93d74888 closed. Signed dd25b5bf: current PQP own CRICOS 0101744 is sibling, not 092169B; Sarawak official 616b3f6c is outgoing Hawthorn degree exchange, no 094913C/094914B independent course or English entry. Signed 683e8c59: current ELICOS 0102124 placement levels, not 073081A. No assertion of nonpublication. v29 English schema HOLD, raw 5cb8d038 8/8 unchanged. v24 active fees/intakes; v28 still qualified not active; per EN-10 do not rebase on unactivated shared version or change non-English; English off/B6 unavailable. No qualification, activation, new admission, or canonical change.

- Live claim and closing FIELD-COVERAGE-ALL: 408 active / 404 any English / 4 missing; exact course outcomes all identity_unresolved, 0 settled/no writes. READER-STATUS v24 fees/intakes older, five unretired versions, English off; FIELD-PICTURE.sql does not count English, use explicit gap census. Six own-page raw cases from earlier v29 + two negative, 5cb8d038-15e3-492a-86cd-ad9dd5731bec 8/8 raw, not saved qualification; EN-10 holds rebase until v28 both active. No new draft, no activation, no writer request or receipts. No consumer change claimed.
- UniScout verdict c769bd8e2940 no profile, English false; exact refind_report 2 would_rebind across provider (not these four), 198 no_proven_page. Per-key preview no_proven_page all 4. Three exact candidate capture failures 404: 073081A b1127f97, 092169B e866c093, 094913C 48fe76c6, 1 credit each, 0 stored. Window 93d74888 closed. No invented 094914B source URL.
- Current exact stored alternative reads: 073081A signed 683e8c59 / 7f663f30 (own official ELICOS 0102124, progression/placement IELTS not old award); 092169B signed dd25b5bf / 1be4645f (current PQP code 0101744, academic IELTS 6.0/no individual below 5.5; sibling guard refused). 094913C and 094914B signed dd25b5bf / 616b3f6c (Swinburne Sarawak partner page, one/two semester outgoing exchange at Malaysia campus, enrolled in Hawthorn approved degree units; not separately registered Australian entrant course). Central entry policy 9e096a0a same job: no proof of exact applicability to old course codes. Do not use generic category scores. A diagnostic guard test initially supplied hypothetical cricos_code assertion and passed on ELICOS/partner pages; reran without unproved basis and each is unproven. No mutation. Retain actual identity refusals, do not force a binding.
- Sheet: Swinburne 2027 E12:J12/L12, A858:L863; Swinburne entry 2027 A1001:L1006; Field Configuration AU53 H9. All four exact held course rows in both tabs plus title/header; native readback 6+6 rows with WRAP. No visual browser rendering. No new no-source DB outcome, no academic country scores changed.

- BLOCKER · Swinburne · English · 4 · layer4 · all 4 L3 refind no_proven_page; 3 exact candidate pages direct/Firecrawl 404 (b1127f97/e866c093/48fe76c6), alternate sources with wrong CRICOS 0102124 and 0101744 or outgoing exchange role (dd25b5bf/683e8c59) · Layer 4 / S3-FieldConfig-EN · exact current own registered Australian applicant source with applicable English group
- BLOCKER · Swinburne · English · 404 retained + 4 missing · config-cannot-express · v29 schema inherited click actions invalid, v28 qualified but not active; raw 5cb8d038 8/8 not saved-version qualification · COORD / main FieldConfig · EN-10 when v28 shared fees and intakes activated, rebase one cumulative draft preserving every other key, saved-version test and independent gate
- BLOCKER · Swinburne · English · 4 · no-route · B6 not live, no English writer; v29 schema hold · S2-Build / COORD · 101 §1 QA PASS and English route LIVE

- 21 Dec 2026, 15:13:43 AEDT · Swinburne / English · Refinding all 4 unresolved keys gives no_proven_page. Exact candidate capture tried in window 93d74888: three direct and Firecrawl HTTP 404, actual 3 credits, no invented fourth URL. Signed 683e8c59 shows current ELICOS code 0102124 and placement levels, dd25b5bf shows PQP 0101744 and Sarawak parent-degree exchange; do not substitute for old course CRICOS or transform placement/program progression into admissions. A diagnostic course_page_check_v1 with a caller-asserted CRICOS basis can return pass even when signed own-page identity does not support it; retested without asserted basis = unproven, no apply. Prior raw 8/8 v29 remains schema HOLD; preserve v24 fees/intakes and v28 qualified until correct live shared base (EN-10), no replay. Four exact held records in both tabs; no institutional no-source assertion or manual outcome.

Next: same university is handed-on because v29 is still an open schema-held draft; rule §2 prohibits claiming another. Recheck v28 shared pointers, release 101 §1 / 102 §2 proof QA and English B6 LIVE; rebase v29 onto actual switched-on v28 (only English changes and byte-for-byte elsewhere), run saved-version current comparator, set strict cases only with 5 positives + 1 must empty + 1 conflict + 1 unchanged, qualify/switch/admit if gates hold. Do not re-run identical raw proof or 404s. On new exact source identity, process those four; if no new change, return exact pending blockers without repeat.


## EN-21 · 21 Dec 2026, 15:51:02 AEDT · CLOSED with blockers (COORD accepted 15:27)

21 Dec 2026, 15:51:02 AEDT · EN-21 CLOSED with blockers accepted by COORD, v29 preserved schema HOLD; v24 fees/intakes unchanged, v28 qualified not active; English off. 408 active, 404 with 476 active English values, 4 exact held keys (073081A,092169B,094913C,094914B). Compared full before/after row objects by course, no changed keys, 0 first fills, 0 partial additions, 0 replacements. 0 new/reused container pages this restart (prior 4 signed source checks retained, 3 failed capture credits already recorded); no window or new credit charge, no writes, writer evidence/audience and consumer checks N/A. No new negative outcomes. Prior exact held rows in both tabs confirmed. Next UTS per EN-21.

Prior EN-20 blockers remain unchanged and assigned; none removed. Closed with blockers by explicit EN-21 despite preserved schema-held v29. §4f: no exact value change; before and after full live English row comparison by course: 476 rows, 404 courses filled, four nulls → same; 0 first fills, 0 partial improvements, 0 replacements. No governed value writer or receipt; identity and audience on writer copy, consumer checks N/A. No new or reused reader pages/capture credits in this restart; prior 3 failed capture child credits in closed 93d74888 not charged again. No new negative outcome, prior holds are identity unresolved. Verified both earlier course/entry four-row sections plus Swinburne 2027 I12:J12/L12, Field Configuration AU53 H9 wrap. Native API verification; no visual render.

- 21 Dec 2026, 15:51:02 AEDT · Swinburne English EN-21: when COORD explicitly accepts a blocked closure, preserve the schema-held draft and existing active different-module versions; do not rebase against an inactive qualified version, replay unchanged 404s or turn wrong-code/partner sources into no-source outcomes. §4f full per-course live before/after compare: 476 active rows on 404/408, no changed value keys; 0 new captures/reads/credits/writes. Register closure only, not activation.

Next UTS English, board row 9, per EN-21.


### Main FieldConfig lifecycle correction · 21 Dec 2026, 22:50:00 AEDT
- Request `ccd464fd-6693-4378-9f35-1ced5e1d8b49` and run `0a716464-9356-4a8c-a458-c0574b0b68ee` reached done/closed at 22:46 AEDT without replay or manual state change. Actuals: jobs 0, container items 0, container minutes 0, Firecrawl 0, OpenRouter 0, admitted 0, receipts 0; window `5ab87262-6146-4be1-9d49-1258fb2f0f02` closed. The four stages remained `NO_FIELD_MODULE_RAN` because both active v24 modules were `NOT_BOUND_TO_BUILD: ac3969b4bb6c`. The lifecycle-stuck observation is resolved; the current-build activation/qualification blocker remains. Do not replay.
