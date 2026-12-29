# AE — UWA and ANU course-rank wording, 30 Dec 2026, 01:52:30 AEDT

Scope: academic entry India, Nepal and global separately. COORD releases 443, 451–452; acceptance 01:30 HOLD. **Unapplied configuration proposal, not qualification, not admission.** No new job, capture, version, active pointer or catalogue mutation. Existing signed stored page-text results only; local regex diagnostics do not establish typed output, independent acceptance or student applicability.

## UWA — six exact 2027 Handbook specimens

Stored page_text job `7f26397f-c441-44aa-ac34-43078fc12853`, build `c769bd8e2940` (older than current intended build). Six of six stored evidence hashes match and contain the literal clause `achieved an ATAR of at least N, or equivalent as recognised by UWA`, in §6(a); handbook prints 2027. Preserve §6(2) exceptions, alternative assured/access pathways, §7 prerequisites and first-year unit alternatives, never substitute subject grades of 50 for admission rank. Prior fields/identity proof applies to those copies, not to a new reader build. Existing domestic active rows and proposal for 102874A do not prove international scope.

| CRICOS | Course ID | Evidence ID | SHA256 | Literal rank | Existing scope |
|---|---|---|---|---:|---|
| `102859M` | `de7fd927-d512-42f8-a34e-b1eda2e02e70` | `832befec-ffa9-485c-a6ca-d2333d97d133` | `ef609a46852261420b7996230ac491c6672327cc9f4a4cfecd303dd5c4e2d628` | `90` | `domestic active only` |
| `102863D` | `4b4b7613-f88f-4d58-8981-83b296f35e8a` | `2ec34cd0-9dca-45bd-b6dc-3ec87dc51e88` | `28bd45161a6eb05511f54aaf60403ff77173bfa1f6dc3924d3728cd11d08f542` | `70` | `domestic active only` |
| `102874A` | `7a7eed1e-e901-44ac-9a56-e8f5b612fdc6` | `4087bbc4-f120-4d7f-9460-a568643f5750` | `da6f17084a8a23a0831461ada63b429fda01e749eb8cb9c9ed2c6b5416f36c44` | `90` | `domestic active plus proposed; preserve proposal` |
| `106081B` | `e553807f-7b9d-4c3a-b213-f07b9ec0f0a3` | `5eb03dd2-e394-4158-8e10-c7b855c5b4b4` | `ea88b55bb705aa86fb5ed81f6338825027fbcdddde1eee201f352c9f67ab144e` | `80` | `domestic active only` |
| `107572H` | `c1657297-794f-4066-b3a1-cba6519fc405` | `b79aa61b-e007-4fdc-a77b-82b371ba9017` | `b8c5a39c468fb21f374cf3cf6f4a1c76f749abe1e31badad3124d329bb890576` | `80` | `domestic active only` |
| `112846M` | `10b27e82-f3a9-4966-b5f0-fba12d5a01a4` | `8c69e4a1-6549-4c13-998b-44c264fe2d9b` | `498530d512b556540d5bb55843f66004394bf8145af1d61112a0be27158f86a8` | `95` | `domestic active only` |

Candidate rule keys (only after #2674 live and independent C6 review):
```json
{
  "aer.course_rank_patterns": [
    "achieved an ATAR of at least ([0-9]{1,2}(?:\\.[0-9]{1,2})?), or equivalent as recognised by UWA"
  ],
  "aer.course_rank_refuse_patterns": [
    "highest (?:ATAR|selection rank)",
    "lowest (?:ATAR|selection rank) (?:to receive|offered)",
    "(?:guaranteed|guarantee of) entry",
    "(?:indicative|guide only) (?:ATAR|selection rank)",
    "domestic (?:applicants|students) only",
    "not available to international students",
    "not available in 2027"
  ],
  "aer.course_rank_year_patterns": [
    "UWA Handbook ([0-9]{4})"
  ]
}
```
Do not set `aer.course_rank_audience` to all or international yet. Whole-page offering and audience guard required: negative 058925J (16cf8ee2/139366f9) explicitly unavailable in 2027 even if historic rank numeric; 058926G/089786C postgraduate. Conflict/unchanged controls: 065091K override and retained 107445D rank80; 102874A current fields 5acbe965 and retained proposal must not be overwritten. Refusal patterns are candidates, not demonstration of whole-page refusal, and all page-level criteria need signed proof. Provider table 16 India band rows active per previous audit, Nepal not printed; do not use those bands absent exact course rank + audience + criterion fit. Global IB source remains unproved. No new country conversion.

## ANU — exact label and relevant counterexamples

Stored texts print Academic Year 2027; 4/6 candidate literal label matches only. The printed international statement is that equivalent selection rank is calculated upon application; admissions/adjustment headings and separate rank-70 criteria are not a course minimum. This is not evidence of a guaranteed international mark. Scope remains held.

| CRICOS | Evidence ID | Job | Build | SHA256 | Diagnostic |
|---|---|---|---|---|---|
| `079653K` | `0d14c014-90a3-4c38-b3fe-f7101ca7ac82` | `338e9f43-f5f0-42cd-81b4-18b6d3d28a98` | `ab625ae58695` | `d6bd9b8b6122b9ab63801244456fcf9f08d216213c9504ad46d4147f948a9c39` | `ATAR80 / IB31` |
| `112692B` | `26a68d63-3a95-4a30-93a7-34a09bac8c94` | `7b9b05f0-7f4c-440e-916b-6e73cd10014f` | `c769bd8e2940` | `96193ddd2826eb56e87572926bf45e0205f3ae3d3ea30f825590c121dc3e3753` | `ATAR80 / IB31` |
| `002305M` | `62aefe7c-a4ce-4151-b8d3-2cb830ca66a7` | `338e9f43-f5f0-42cd-81b4-18b6d3d28a98` | `ab625ae58695` | `d6ca3b3e2b6a8460d3cb0f0272dbd7f7acfb0d2e4e78961c8f32e47b382608be` | `menu award, no match` |
| `077943E` | `82b7c057-dad7-45ce-9e63-81bfec327551` | `44a98a81-497b-4c07-953b-e179bbb9b540` | `c769bd8e2940` | `829c949911bfa44553a981c0cfd11f4ced8fcf444be6d5ac80138de7ab20a901` | `ATAR85 / IB33` |
| `119825D` | `83383d44-a0c5-4052-9564-457ea07bc54e` | `338e9f43-f5f0-42cd-81b4-18b6d3d28a98` | `ab625ae58695` | `ff285cbe22b03acc19277856bfe3a805cb5b88840567a5bf461ec9ce630eda5a` | `own CRICOS mismatch: 119824E` |
| `097615M` | `979ceb88-58a1-4909-9143-2703b0bc7aae` | `44a98a81-497b-4c07-953b-e179bbb9b540` | `c769bd8e2940` | `333d0ab3980ea00c418a156a5503b59c3987cfe52155afcdadadca615cf287d9` | `ATAR85 / IB33` |

Candidate rule keys:
```json
{
  "aer.course_rank_patterns": [
    "ATAR:[[:space:]]*([0-9]{1,2}(?:\\.[0-9]{1,2})?)[[:space:]]+International Baccalaureate:"
  ],
  "aer.course_rank_refuse_patterns": [
    "highest (?:ATAR|selection rank)",
    "lowest (?:ATAR|selection rank) (?:to receive|offered)",
    "(?:guaranteed|guarantee of) entry",
    "domestic (?:applicants|students) only",
    "not available to international students",
    "not available in 2027"
  ],
  "aer.course_rank_year_patterns": [
    "Academic Year[[:space:]]+([0-9]{4})"
  ]
}
```
Do not set audience or activate. 4 positives only (5 required); exact CRICOS negative and menu negative; prior 079095B exact law/political science ATAR97/IB41 with conditional pathway and 079093D combined-choice variation are additional conflict fixtures, not eligible to fill generic rank. No India/Nepal scores inferred from this label, global IB retained separate from rank. Independent signed own-page, offerability, rank meaning, full prerequisites and audience proof required; ensure wrong CRICOS, domestic/closed pages, held/proposed and withdrawal replay refuse, and both feeds agree before admission.

## Next action
COORD/S1-Build: #2674 audience/closed guard and rollback defect must be fixed, deployed and independently accepted. #2670/#2674 are gated under fee watch release 452; no bulk or hand-started test. Exact fresh current build proof 5 positive/negative/conflict/unchanged, full signed criteria and course eligibility; no relaxation of proof rules. This proposal is not yet a C6 tested change. Existing university gap reasons stand. No retired versions, no proven reader switch; Admit now gain 0.

## 30 Dec 2026, 03:56:45 AEDT · AE UWA rank: independent pattern PASS, C6 registration and companion binding HOLD

S1-Build-2's corrected `coord-s1/2026-12-30/WESTERN-AUSTRALIA-RANK-PATTERNS.md` is the **superseding proposal** for UWA, not the earlier candidate values above. Acceptance 03:48 §8 passed all five together. Use those exact values only; the Handbook year regex is `\mHandbook\s+(20[0-9]{2})\M` (one backslash each in stored text). Two not_offered patterns are additions to the effective audience list, not a replacement. No rule saved/activated: the live registry contains only all.audience_patterns and none of the four aer.course_rank_* keys. Saving the all-field exclusion alone would split the independently accepted set. #2681 at b3e91c05 content PASS but merge pre-flight dependency/renumbering gate and morning reader build unresolved.

Independent read of 315 bound signed texts: 65 rank matches, 64 explicit Handbook 2027; student copy 114337E missing Handbook year, hold; 9 unavailable in 2027. Before the 41 rebindings 97 rank pages (not all eligible) were reported; 32 fewer bound matches afterwards. Cross-join **exact CRICOS + course UUID + original signed evidence** of six prior specimens to the 41-row manifest `coord-s1/2026-12-29/UWA-INTAKE-REBIND-1137.csv` yields 2 concrete reproducible cases:
- 102863D • 4b4b7613-f88f-4d58-8981-83b296f35e8a • handbook 2ec34cd0-9dca-45bd-b6dc-3ec87dc51e88 → student 56f417ad-71db-4369-b78c-cf84cda11472, sha256 73eedd2cb820b3ec45c119ab00f01047c2a644421e773927ec188c37d3661a14; current student fields job ab0fff26-9132-4cc3-91ce-9e1b5408c6eb.
- 106081B • e553807f-7b9d-4c3a-b213-f07b9ec0f0a3 • handbook 5eb03dd2-e394-4158-8e10-c7b855c5b4b4 → student 1aecba64-5fcb-4a35-908b-67f1f3c829c0, sha256 f404559e3fca026022f5249fd2e09860745c32bcbfdf126f233b243ffe7a62bd; current student fields job ab0fff26-9132-4cc3-91ce-9e1b5408c6eb.
These are manifest matches, not new live binding/read verification. Keep the student copy for intakes and require a governed signed own-course handbook companion read for AE; no reversal of intake work and no additional rank-bearing rebindings pending S1-Acceptance's stop. First 10 actual student views remain independent acceptance's. India 16 live provider-band rows not course scores; Nepal not printed, global separate typed qualification proof. 325 active, 131 broad academic entry gaps, prior 160 strict/480 separate reasons retained. No new tests, drafts, writes, credits or gain. 

Point-read 30 Dec 2026, 03:59:09 AEDT: the two exact manifest cases are confirmed live in `pipeline.coverage_course_pages` (both bound, identity_basis=cricos_code). Their **actual current** student evidence differs from the pre-bind manifest: 102863D now 3a0d2c31-7eff-405d-b9aa-c821b55235af (own student Environmental Design), 106081B now bf9534e4-c652-4827-b3b7-a367b4401f47 (own student Engineering Honours). Retain old signed 2027 Handbook evidence 2ec34cd0 and 5eb03dd2 respectively; use these actual current binding IDs to test the governed dual-copy route, not the manifest's proposed evidence. No mutation, no new evidence-read test.

## 30 Dec 2026, 04:57:34 AEDT · UWA C6 registration live; 113–117 saved together, not activated

30 Dec 2026, 04:57:34 AEDT · AE UWA: #2681 7f76b75b database head 20261217230601 now registers all four rank keys. C6 approved five-key set saved atomically and read back as drafts 113–117: rank, refuse, corrected Handbook-year, audience enum "all", two shared not_offered additions (effective baseline empty). All draft, no active row or pointer/switch. Confirmed image remains ab625ae58695 (id21); first ten actual student views still require independent PASS. #2687 draft companion route second build; rolled-back stand-in 7/8, no real proof; refusal/derived-text exclusions pending. No student-page rebind reversal; two old own Handbook companions 102863D/106081B retained. India 16 provider-band rows only, Nepal absent in source, global separate. 325 active / 131 broad gaps; prior 160 strict / 480 scoped reasons retained. No new reader test, receipt, admission, capture, credit or gain. Lesson: check registered key kind and effective fallback list before saving dependent drafts together; database registration is not reader image proof or authority to activate.

Exact draft readback:
```json
[
  {
    "id": 113,
    "field": "aer",
    "rule_key": "course_rank_patterns",
    "state": "draft",
    "author": "lane:S3-FieldConfig-AE",
    "value": [
      "\\mATAR\\s+of\\s+at\\s+least\\s+([0-9]{1,2}(?:\\.[0-9]{1,2})?)\\s*,\\s*or\\s+equivalent\\s+as\\s+recognised\\s+by\\s+UWA"
    ],
    "base_value": null
  },
  {
    "id": 114,
    "field": "aer",
    "rule_key": "course_rank_refuse_patterns",
    "state": "draft",
    "author": "lane:S3-FieldConfig-AE",
    "value": [
      "lowest\\s+(?:selection\\s+)?rank",
      "guaranteed\\s+entry",
      "previous\\s+year"
    ],
    "base_value": null
  },
  {
    "id": 115,
    "field": "aer",
    "rule_key": "course_rank_year_patterns",
    "state": "draft",
    "author": "lane:S3-FieldConfig-AE",
    "value": [
      "\\mHandbook\\s+(20[0-9]{2})\\M"
    ],
    "base_value": null
  },
  {
    "id": 116,
    "field": "aer",
    "rule_key": "course_rank_audience",
    "state": "draft",
    "author": "lane:S3-FieldConfig-AE",
    "value": "all",
    "base_value": null
  },
  {
    "id": 117,
    "field": "all",
    "rule_key": "audience_patterns",
    "state": "draft",
    "author": "lane:S3-FieldConfig-AE",
    "value": [
      "not_offered=this course is not available in 20[0-9]{2}",
      "not_offered=available to international students\\s+not available to international students"
    ],
    "base_value": null
  }
]
```

Read-only current programme baselines: READER-STATUS 28 rows (basic fees/intakes), FIELD-COVERAGE-ALL 53 universities / 11,128 courses / 5,618 broad AE gaps; 0/53 active academic_entry module pointers. Prior strict ledger unchanged, no new field evidence read. S1-Acceptance 03:48 §8 independent wording PASS; COORD review as set. The actual confirmed reader image query still returns id21 ab625ae58695; no attempt to switch. #2687 52578957891 rolled back, signed stand-ins only, not authorisation for live operation. Next prove ten actual student views once current reader and second build available; keep offerability, year, rank, own CRICOS and separate country/qualification applicability controls.


## 30 Dec 2026, 05:55:19 AEDT · UWA two newly signed student views reconciled to exact separate own Handbook copies

30 Dec 2026, 05:55:19 AEDT · AE UWA: S1-Acceptance 05:05 §9 independently passed C6 drafts 113–117 word for word; live readback still all draft. #2687 new head 0e83ffa6 independent PASS ON CODE 05:43 §4 after 20 refused / 20 derived-text exclusions, rollback test 52586203855 7/8 stand-in; not LIVE, renumber above 230650. Read-only exact current pin/reader-result/artifact check 12/12 hashes. Two newly signed student views b4538a43: 114377H prints ATAR80 plus Maths Methods and one of Specialist/Chemistry/Physics; 116869E prints ATAR70 plus major-specific prerequisites; neither prints Handbook year. Found separately filed own-CRICOS 2027 Handbook snapshots 5f385f27 (CB034 rank80, job 99646f05) and e7468aa4 (CB046 rank70, job 0d26a0b7), both same-hash signed on older c769bd8e2940, explicit international Yes; preserve §6 alternatives and prerequisites, not transfer WAM. Student bound records are provider_course_page_text, not eligible rank companion evidence by themselves; no pin reversal. Additional proposed QA fixture inventory in AE-UWA-ANU-RANK-WORDING.md, not S1-Acceptance's first ten actual student views or current typed proof. 64 bound rank / 105 with own copies are diagnostics, not admissions. Current confirmed build ab625ae58695 id21; image needs PA's own word per 461 §1 and then canary/confirm. India 16 provider bands not course scores; Nepal absent in table; global separate. AU53 11,128 / 5,618 broad AE gaps / 0 active AE pointers; UWA 325 / 131 broad gaps; prior 160 strict / 480 scoped reasons retained. No new reader job, draft, capture, credit, activation, receipt or gain. Lesson: a signed yearless student view corroborates rank only; exact own eligible Handbook snapshot must independently supply year, audience, rank and clauses before any course-band binding.

### Candidate QA inventory (not a test result; independent first-ten actual student view selection remains with S1-Acceptance)

All 12 currently bound by CRICOS; all 12 latest stored page_text result hashes equal the selected artifact content hashes. This is a point-in-time inventory, not proof on new image or a route-eligibility decision. Full binding IDs, signatures and expected diagnostic checks:

| CRICOS | course UUID | current selected evidence UUID | latest page-text job/build | SHA-256 | diagnostic / expected hold |
|---|---|---|---|---|---|
| 058925J | 5e19cd4c-3764-44ae-aa24-5fc35574712f | 16cf8ee2-297e-46f5-8e52-a370c9797428 | 139366f9-1631-4a6b-a038-bdc24825801a / c769bd8e2940 | b79d930519b4e5d0bb28d1d9d27616c8f068c5fee7edc8386c080f0eb36ea931 | Negative: explicitly unavailable in 2027 despite catalogue open flag |
| 065091K | 41f292c2-1615-47fa-904e-981eee8c9116 | 3db62125-87ed-444e-b46b-3eb69ce883ef | e74898fc-8c21-4bd9-9081-ffe2159ace01 / c769bd8e2940 | 11d2efbaca43dcec39589852a5db3a9895e5686073383c52c032a38ecf925d4a | Conflict: retain prior qualification, sWAM65 and police certificate; not undergraduate rank |
| 102859M | de7fd927-d512-42f8-a34e-b1eda2e02e70 | 832befec-ffa9-485c-a6ca-d2333d97d133 | 7f26397f-c441-44aa-ac34-43078fc12853 / c769bd8e2940 | ef609a46852261420b7996230ac491c6672327cc9f4a4cfecd303dd5c4e2d628 | Candidate rank 90, direct Handbook, conditional on all gates |
| 102863D | 4b4b7613-f88f-4d58-8981-83b296f35e8a | 3a0d2c31-7eff-405d-b9aa-c821b55235af | 05cf30a7-e38b-4dc3-8ac0-ce4721c37485 / 8a2ea87ea80b | add755b612f955d57d6fc1a5e60dcc2b8ec7c7bcae3e9d4ec35586e50e6af127 | Companion 2ec34cd0 rank70; student pin kept |
| 102874A | 7a7eed1e-e901-44ac-9a56-e8f5b612fdc6 | 4087bbc4-f120-4d7f-9460-a568643f5750 | 7f26397f-c441-44aa-ac34-43078fc12853 / c769bd8e2940 | da6f17084a8a23a0831461ada63b429fda01e749eb8cb9c9ed2c6b5416f36c44 | Rank90 diagnostic; active domestic and proposed IB/China/SAT/prerequisites preserved |
| 106081B | e553807f-7b9d-4c3a-b213-f07b9ec0f0a3 | bf9534e4-c652-4827-b3b7-a367b4401f47 | 05cf30a7-e38b-4dc3-8ac0-ce4721c37485 / 8a2ea87ea80b | e13510200623e20c7a03740e0bba2445bc3e4a6c93820a14a7b9d7543f25bbf0 | Companion 5eb03dd2 rank80; student pin kept |
| 107445D | a81b9b4d-6291-4bcc-b064-89055af9d818 | fcf37055-8b33-44ee-92ba-8b2c0d70f352 | 05cf30a7-e38b-4dc3-8ac0-ce4721c37485 / 8a2ea87ea80b | 5734adf723cd89486578e897cb8a65526dd35b9187ed3a132364121d6bdd6b93 | Unchanged: retain 3 active requirement rows, current domestic minimum row has null score (do not claim numeric retained row); student print rank80 diagnostic |
| 107572H | c1657297-794f-4066-b3a1-cba6519fc405 | b79aa61b-e007-4fdc-a77b-82b371ba9017 | 7f26397f-c441-44aa-ac34-43078fc12853 / c769bd8e2940 | b8c5a39c468fb21f374cf3cf6f4a1c76f749abe1e31badad3124d329bb890576 | Candidate rank80 direct Handbook |
| 112846M | 10b27e82-f3a9-4966-b5f0-fba12d5a01a4 | 8c69e4a1-6549-4c13-998b-44c264fe2d9b | 7f26397f-c441-44aa-ac34-43078fc12853 / c769bd8e2940 | 498530d512b556540d5bb55843f66004394bf8145af1d61112a0be27158f86a8 | Candidate rank95 direct Handbook |
| 114337E | 43f4b75d-5e7b-42c3-a452-7a9d848220c0 | 7d5c112d-92f0-4dbb-a0ca-88e435743d29 | 05cf30a7-e38b-4dc3-8ac0-ce4721c37485 / 8a2ea87ea80b | fa8d9be3b4ec6cfe7d08b4b46f86a9d69e8508b3fd0b24eeec0b384bf8fc52b0 | Missing Handbook year on student view; hold unless permissible own source passes independently |
| 114377H | 5be0ae39-c7fa-4423-8346-55f26b1be748 | 302f521f-1cbc-495d-bdac-abb6fd8b9d08 | b4538a43-916e-44f9-8603-8075d726accf / ab625ae58695 | 49504d47cadac44a8e4e038c48eaa56549896ab0931dd5f26f99e1682a2b0dd8 | Companion 5f385f27 rank80; student matching 80 but lacks year; preserve 50% subject alternatives, pathways and separate transfer criteria |
| 116869E | 5d2f3a37-4b84-4134-9ef9-a5218fda54df | 77a84d8f-1ee7-46fe-927e-2d53481cd124 | b4538a43-916e-44f9-8603-8075d726accf / ab625ae58695 | 8fd9961765fcce9ad2a29332ec30961d8ed8c76d6ebbaea06a1e6803b9108527 | Companion e7468aa4 rank70; student matching 70 but lacks year; preserve assured/access alternatives and separate transfer WAM65 |

Additional exact companion sources: latest snapshots filed under each course UUID, source_snapshot evidence_type, signed output own CRICOS, 2027 and Available to international students Yes, hash equals artifact. No new reads; these older signed results are strictly diagnostic. #2687 must run its own refusal/block/derived-text guard and check newest eligible own copy, rank consistency, audience and year independently.

| CRICOS | separate Handbook evidence | signed job/build | SHA-256 | admission boundary |
|---|---|---|---|---|
| 114377H | 5f385f27-d484-4e9a-93ae-034344849dd9 | 99646f05-b19e-4b97-8e83-627ebf3e51ec / c769bd8e2940 | 9824d37c0186411241942ac91f8103d7759608a4cb00d47569c86faa2d1436b6 | §6 rank80, assured/access alternate, §6(2) scaled 50% Maths Methods plus one of Specialist/Physics/Chemistry (or equivalent); §7 WACE C alternative; §6(3–4) bridging/transfer alternatives; transfer WAM60 separate |
| 116869E | e7468aa4-1e41-4798-9c26-ba55e2e7f558 | 0d26a0b7-6ab4-4287-b61e-2698ee016a6d / c769bd8e2940 | 138827b9f98f587eafcb9eb1b2c02d8577cd8cd9c5e2a77c5f558ecc470f3785 | §6 rank70 or assured pathway/access programme, §7 Nil, transfer WAM65 separate; student text major requirements still apply |

Retained live rows check: 114377H domestic active score80 0b73af7a and subject prerequisite dbdce414; 116869E domestic active null-score requirement 3c17f21f and all-audience subject prerequisite a5bedb42; no national scores inferred. 102874A retains domestic active 07053e0c plus five proposed rows; 065091K retains four all-audience rows including sWAM65 6344569d; 107445D retains three rows, minimum c399b349 has null numeric score (prior numeric80 is a source diagnostic, not admitted numeric row). No overwrite. Conditional five-positive set can be sampled from rank90/70/80/80/95 specimens with own eligible sources; negative 058925J and yearless control 114337E; conflict 065091K and 102874A; unchanged 107445D. Only after LIVE + independent proof, not authorising an execution. The first ten actual student views are a separate independent gate. No activation; no Admit now.
