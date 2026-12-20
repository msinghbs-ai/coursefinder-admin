# La Trobe University (4f86e09a-557c-4544-a0a3-3eb5dc8468a9)

Courses (active): 249 · Target year: 2027 · Board row: 19
Switched-on versions (last live read): fees 16, intakes 19 · Older versions not retired: 1

## Claims
| Lane | Chat | Claimed | State (claimed / handed-on / closed / closed with blockers) | Closed |
|---|---|---|---|---|

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from UNIVERSITY-BOARD.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close: admitted / 2 / 3 / 4 / 5 / 6 | Gain (courses) |
|---|---|---|---|---|

## Sources (stored evidence by role)
| Role | Address | Evidence id | Edition / year | Used for |
|---|---|---|---|---|

## FieldConfig section

## EN section

## AE section

## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|---|


### 21 Dec 2026, 10:24:00 AEDT · UA-18 links (before the university-completion mandate was read)
| 21 Dec 2026, 10:24:00 AEDT | `fd613e1b-a916-47d2-b400-64e0e4f744e2` | links, 2 chosen exact signed courses | 1 / 1 / 0 / {} / 0; 2 examined | #439417, #439418 | canonical all checked; Website v3 and Zoho v3 all receipts matched |

- Field picture (classes 1/2/3/4/5/6), before → after: links 162/81/0/0/6/0 → 163/80/0/0/6/0; fees 159/6/0/78/6/0 → 159/6/0/78/6/0; intakes 110/10/21/101/7/0 → 110/10/21/101/7/0. Net newly filled link courses: 1; replacements: 1. No closure claimed.
- Current reader roster read later this restart: fees current v16; intakes older build v19; older versions not retired 1.
- Receipt specimens (old → new, evidence):
  - #439417 062549E: https://www.latrobe.edu.au/courses/bachelor-of-biomedical-science → https://www.latrobe.edu.au/courses/bachelor-of-biomedical-science?studentType=int; `feed8270-6737-4907-96f9-5c0609efc038`; canonical/Website/Zoho all equal: true
  - #439418 110457G: NULL → https://www.latrobe.edu.au/courses/bachelor-of-visual-arts?studentType=int; `8ccb9ee7-84c4-42f0-af88-6d54a9ac1e9f`; canonical/Website/Zoho all equal: true
- Preflight class 2 counts, non-exclusive (not admission holds): class2=81; oldEdition=26; hashAbsent=38; identityMismatch=47; addressMismatch=7; signedLinkAbsent=67; pending=42; locked=0; remaining class 2 is not established proof of admissibility. Exact stored page roles, audience/edition, signed output, identity conflicts and Layer 4 are to be resolved by FieldConfig/COORD. Full receipt details and exact held examples in [S3-UniAdmit outbox](../coord-s1/mailbox/S3-UNIADMIT-TO-COORD-S1.md).
- Next step when this university is claimed: read this admission log, check changed bindings/proof/current reader activation, address remaining field gaps and blockers inside the university. Never replay `fd613e1b-a916-47d2-b400-64e0e4f744e2`; no fees/intakes request was made in this link-only run.

## EN section — 21 Dec 2026, 10:50 AEDT · EN-9 historical hand-over closure with blocker

- State: **handed over; closed with blocker for EN work queue under COORD EN-9** (not delivery complete, not qualified or switched on; draft remains pending COORD). No request or receipts, no Website/Zoho gain claimed. Existing retained IELTS scores are controls, not first-write gain.
- Live English coverage: 234/249 populated, 15 gaps, unchanged from previously accepted gap record. Gain 0. FIELD-PICTURE.sql only implements links/fees/intakes, not English; no invented English class 2–6 counts. Gap details in existing sheet and EN-4 accepted sweep.
- Live module pointers: fees v16, intakes v19; English off; v20 draft. Non-English top-key comparison (exclude English and rules.english): differs from fees v16: author, patterns, year_context; cannot assert cumulative across switched-on modules; COORD reconcile authoritative shared/per-module keys and return for rebase before qualification.
- BLOCKER · La Trobe University · english · 249 (reader; 15 data gaps) · no-route · v20 saved job f1bd3f42-a7ab-4843-bf28-0bf0ba0c5f77 · COORD/S2-Build (99 §4 / 101 §1) · when 97 §3(b)–(c) and follow-up QA PASS live; cumulative rebase/other-module checks first
- Next step: when COORD reports release101 §1 live and independent QA PASS, verify cumulative active pointers and strict in-scope cases, set governed case set only then; COORD qualifies/activates and retires unused older versions; UniAdmit executes and verifies receipts/consumers. Do not replay unchanged tests or overwrite conflicting retained values.

### Original handed-over cases (prior outbox, preserved verbatim for evidence)

## EN-5 · 21 Dec 2026, 09:23:38 AEDT · La Trobe University — English v20 proves own 2027 international JSON course block, handoff
- No active English pointer; 234/249 English populated, 15 gap reasons accepted earlier. Active fees v16/intakes v19 remain; v20 based on v19 unchanged except English contract and rules. Current signed page_text job 17df3273-3378-48e5-9502-d09b85022ce8 proves availability, offerYear 2027, studentType International, awardTitle, exact CRICOS and own engReq. Central policy 458d8ac7 directs course-specific requirements; no blanket graduate research minimum. Exact six titles, same printed IELTS requirement and per_band/hold, no inference; six canonical overall-only IELTS agree with source, retain unchanged and record band completion separately if approved later. 106465H unchanged overall sibling, not a claimed band write. Two current 2027 own handbook course pages 079545C/096858M signed 53b9433e have no numeric IELTS; scope valid, both exact single raw active binding and stored-copy CRICOS matches. All 8 strict scope checked.
- Raw test **456fc760-c3d0-4a27-b19e-c94be14f9db4** 8/8 done on c769bd8e2940; check/save v20 passed. Immutable saved-version manifest **f1bd3f42-a7ab-4843-bf28-0bf0ba0c5f77** 8/8 done, 8 reused exact inputs, all eight immutable result rows read; mapping SHA b0742bd4702c363d4f21798e36d59fe8c5e61013ad59eab0cf2ca56ceed85e42, English module digest be41f2fd49e1e660452ecb4152a941c9, intakes v19/v20 unchanged 3e71f13d1c6fd656a77a45bc4e9dc860. No retirement until independent switch, preserve other module active versions.
| Case CRICOS | Exact course ID | Evidence ID | Signed SHA256 | Expected | Actual |
|---|---|---|---|---|---|
| 006171K | 0a4cdde9-560c-4045-8bb9-6b68434d325a | a00a2e54-5437-41d2-8f2e-4bb8f24ef4b3 | 9953877ac13781f9000168f560ddadc87bfac2c093a9f4caffc6fdd7456f6cef | {"overall":6,"minimum_band":6,"components":{"reading":6,"writing":6,"speaking":6,"listening":6}} | portable; all required checks pass |
| 0100860 | 05799278-6f4c-4b3d-8487-2df2c058dd58 | 894b4d6c-7eef-4bed-96eb-8785765001e9 | 50605a7fc30cb9b73ed9f599ee30c3efc475dce7b0722b902d860b04b2f63da5 | {"overall":6.5,"minimum_band":6,"components":{"reading":6,"writing":6,"speaking":6,"listening":6}} | portable; all required checks pass |
| 0100861 | 0ee63c64-7b80-455e-a1a8-aac9226c525c | 1e8e1613-e22d-4b90-813f-fb083e1b4dd6 | d532ab8167c12eb011883603e888f934f1c5f7bd7cb61461d36d809c70c1377a | {"overall":6.5,"minimum_band":6,"components":{"reading":6,"writing":6,"speaking":6,"listening":6}} | portable; all required checks pass |
| 063461E | 1e19b713-9acc-4c4a-ab1d-846cd444075f | 19e3d6ff-f7c0-42c8-b674-b1ef83e01c51 | ea43c0b21879e7fbc14e1bec3178a3a3f3358715923808aecd1c2c5f6acf5439 | {"overall":6.5,"minimum_band":6,"components":{"reading":6,"writing":6,"speaking":6,"listening":6}} | portable; all required checks pass |
| 084537E | 0406c0c9-8848-425d-bebf-52eef8bedfe9 | 9ceb2c62-c83d-4c0a-9ddd-dc2f4e00d68a | d480320549e736a43b8d3139cef4765d990d7145e4e95288ae0e9ba685e47402 | {"overall":6.5,"minimum_band":6,"components":{"reading":6,"writing":6,"speaking":6,"listening":6}} | portable; all required checks pass |
| 106465H (unchanged overall control) | 1534b41b-e083-4beb-b515-dcf74c0bbb8a | 77ce6719-52a4-415a-aa06-95892c7bda36 | b6e8426001282579d67ad27ab6b9873476d283749cf54c28030008b8303845ab | {"overall":6.5,"minimum_band":6,"components":{"reading":6,"writing":6,"speaking":6,"listening":6}} | portable; all required checks pass |
| 079545C | 3eb31e21-4696-4c10-bf2a-293322d69518 | 17334385-b492-4a14-b724-934cd22dd32f | e3b161a3c5e99ca1a339fd0d710a29806c30134eeb54265d6b8a344e4c7ecdfc | null; must_be_empty=true | explicit IELTS JSON null; no English proof |
| 096858M | 674f08ad-937d-4eac-9576-1739ace702f8 | c0f91cf9-59ab-44ab-8426-e67146dc3e3b | fe4bca4a465040f3671fe6509ff83d888ce0614d18a910812d1a045d6e6b2a1e | null; must_be_empty=true | explicit IELTS JSON null; no English proof |
- COORD independent qualification only after release97 §3/§6 live and QA PASS, no setter or activation. No first-write or band write and no change in 15 missing. Container estimate USD0.004; 0 capture/AI.
