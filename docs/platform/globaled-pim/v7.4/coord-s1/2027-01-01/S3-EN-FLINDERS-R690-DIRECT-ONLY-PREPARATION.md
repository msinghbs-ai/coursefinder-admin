# Flinders English: R690 direct-only configuration prepared (offline) · 01 Jan 2027, 20:00:13 AEDT

**Independent value verdict:** S2-Acceptance 19:19 in LANES-TO-S2-BUILD.md: nine IELTS scores PASS; v71 overall HOLD. COORD-S1 R690 §5 19:41 (c0663d689f45cdd998459c5c9007d2818cbcd6b6): write direct-only version without the 26 policy courses; retain the eight older selected pages with guide corroboration, not newer pages missing skills. R689 rehearsal step 0 19:31, S2-Build 19:33 no merge/database test/switch until RESULT; R690 bundle begins 20:00. This is a GitHub configuration proposal only, not a native draft, test, qualification, activation, or permission to write. No database job or test during rehearsal (only ordinary SELECT monitoring and record readback).

## Exact proposal
Mapping candidate [S3-EN-FLINDERS-DIRECT-ONLY-R690-MAPPING-PROPOSAL.json](S3-EN-FLINDERS-DIRECT-ONLY-R690-MAPPING-PROPOSAL.json) committed a1054f4fe001bef6b7e54847ea50d71262b83ad5. Parent: stored v71, MD5 1276a9b452991172d3a8394635736dbc, proven job 6fd458a9-f15e-49a0-9485-a9d6c2970707 (419/419, 9/9 native cases MATCH, current build 24c8a16be9c8); previous evidence S3-EN-FLINDERS-V71-WHOLE-COHORT-1906.md. The proposal changes only root `english`: policy container with zero rules, zero levels, nine own-course evidence references, no course_scope or central policy source; matches the established direct-only Federation v31 shape (rules=[]/levels={}). Retain all six v71 `rules.english` keys including per_band, exact IELTS and audience guards. **15 policy rules, 15 levels, 26 scope registrations and six policy evidence entries removed, not reclassified as scores.** No overlap between the nine and 26. Direct evidence metadata is not an enforceable course allowlist. Do not activate until exact permitted scope and all out-of-scope direct results are independently reconciled. Fee64 and intake62 pointers unchanged; v71 matches fee64 non-English fields; vs intake62 only the fee pattern differs (from current fee64). No non-EN changes proposed. No new global rules.

```json
{
  "changed_roots": [
    "english"
  ],
  "active_fee_equal": true,
  "active_intake_equal": true,
  "en_rules_unchanged": true,
  "policy_scopes_removed": 26,
  "policy_rules_removed": 15,
  "policy_levels_removed": 15,
  "policy_evidence_removed": 6,
  "approved": 9,
  "scope_overlap": 0
}
```

## Nine independently approved values and pinned evidence (first fill + eight component completions)
Live SELECT recheck: 9/9 active with identical selected binding; 8/8 existing same IELTS overall with empty component map, one true blank (109283A no active English row). Other tests are held unchanged. The guide 42236738-5d9f-497e-aa8a-d7ca1b4f66ac SHA 358824e0536ee4967920fcc51eaf01851aca1a4134a2ee108aac02697ed1f8c0 independently corroborates scores; it is not a fallback policy source. No refresh, substitute or raw rebind.

| CRICOS | Course UUID | Evidence UUID | SHA256 | IELTS overall | L/R/W/S | Action after qualification and exact scope approval |
|---|---|---|---|---:|---|---|
| 109283A | 9a109aba-c123-4064-815c-72a57e8af0f0 | 200bd7fc-f743-46f9-b1cd-26c1d16d92b4 | 860647d6564a9e1886f13d2e559f586a6e0663a8fa20322f43eca05f4848c8b1 | 5.5 | 5/5/5/5 | first fill |
| 017912J | 943afdde-e890-4ba9-8588-446f88d7bebf | 3236e749-325a-4887-acae-e936712f29f2 | 48951029ee570fbb1c6762fd8964ccfb6d8409c715f550c3110a75426e0a0ec2 | 6.5 | 6/6/6/6 | component completion same retained overall |
| 077358M | dcb17cb3-e6b6-41aa-b743-2ea3f5173428 | a9cd9eb4-8950-4a27-b10e-30515748951d | 19fd83655ea963d456a373a7f96492dd99c9abe2094b83fb6df28a9b4677b24d | 6.5 | 6/6/6/6 | component completion same retained overall |
| 091862M | e901c1d1-bce7-4e1c-a4ff-d0ab221d64a3 | 23660dc4-e9ac-482f-831c-02bbd4fcecf6 | 8f0a3e8dfaa3790a694b3a3b8cb5e58a3aaa19a23ed97eba1cf71682a46afa06 | 6.5 | 6/6/6/6 | component completion same retained overall |
| 0100911 | 7c2bb82a-9930-4a87-90ee-ff338fafdf52 | 45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d | 7220a480497751a96584e848331fa59bd4fee0c85b1be384e29386d37d8596c4 | 7 | 6.5/6.5/6.5/6.5 | component completion same retained overall |
| 121087D | a4012dd3-c45f-4940-98ed-01f4fa66f210 | 194164ef-9115-475c-8f2e-e2d8085eb737 | 29c9eb7e74859b5bc6effff42ad8421be316d8f16c49f63b87c3b327d0dca425 | 7 | 6.5/6.5/6.5/6.5 | component completion same retained overall |
| 107184J | c9814f72-b141-446f-9a44-9593690a2719 | 0760e4ee-cba8-4242-a71b-7bbedfa3cf2a | 80ed23d3ceb1c17af67cad633c5a92c7ed4735312af5438a956b6575d722eea9 | 7 | 7/7/7/7 | component completion same retained overall |
| 107187F | b2d6fa2f-9df2-4066-b2a3-4c918fdc1686 | eb6695ec-4fe7-46ea-b6f7-19e7928a568d | cca0a15ee8cedfeebcd67c96b9aebcda88926caa8b1ef7be456a1392e8a71d37 | 7 | 7/7/7/7 | component completion same retained overall |
| 116862A | 87228ed7-5329-4c4b-b440-01bf10803c15 | 3b826f02-132f-4e67-9d20-66a53192e96a | a62e2a45b1c9d1910a39b99ccf6f57d0cda2bc9ca0f77f30e82998f7a7cfa920 | 7 | 7/7/7/7 | component completion same retained overall |

### Retained canonical rows at checkpoint (readback only, baseline for exact-key replacement/receipt audit)
```json
[
  {
    "code": "0100911",
    "course_id": "7c2bb82a-9930-4a87-90ee-ff338fafdf52",
    "approved_evidence": "45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d",
    "lifecycle_status": "active",
    "current_binding": "45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:25:00.565196+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "f1a1177c-4572-4c02-9844-a70a3c058df4",
        "overall": 7,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "510e0468-f2ec-44ad-a6f5-55d29b10684a",
        "components": {}
      },
      {
        "id": "ed24898c-30b9-4cb6-94a9-3b279af1ef4d",
        "overall": 65,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "510e0468-f2ec-44ad-a6f5-55d29b10684a",
        "components": {}
      }
    ]
  },
  {
    "code": "017912J",
    "course_id": "943afdde-e890-4ba9-8588-446f88d7bebf",
    "approved_evidence": "3236e749-325a-4887-acae-e936712f29f2",
    "lifecycle_status": "active",
    "current_binding": "3236e749-325a-4887-acae-e936712f29f2",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:25:00.565196+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "6f2d9cde-20bb-48d0-ab02-6564bff4f547",
        "overall": 6.5,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "ce211d0a-8dd5-401e-8f65-f8230e8cc008",
        "components": {}
      },
      {
        "id": "8a6bf08b-4a23-4abb-8568-54c2356cdaba",
        "overall": 58,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "ce211d0a-8dd5-401e-8f65-f8230e8cc008",
        "components": {}
      }
    ]
  },
  {
    "code": "077358M",
    "course_id": "dcb17cb3-e6b6-41aa-b743-2ea3f5173428",
    "approved_evidence": "a9cd9eb4-8950-4a27-b10e-30515748951d",
    "lifecycle_status": "active",
    "current_binding": "a9cd9eb4-8950-4a27-b10e-30515748951d",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:25:00.565196+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "e74eed8b-f131-4169-a404-bd539138622b",
        "overall": 6.5,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "447b9e83-e2a8-4810-9fc2-be360b1e1cb4",
        "components": {}
      },
      {
        "id": "08b2ddc0-2d91-4125-8ef7-e6ddd0415884",
        "overall": 58,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "447b9e83-e2a8-4810-9fc2-be360b1e1cb4",
        "components": {}
      }
    ]
  },
  {
    "code": "091862M",
    "course_id": "e901c1d1-bce7-4e1c-a4ff-d0ab221d64a3",
    "approved_evidence": "23660dc4-e9ac-482f-831c-02bbd4fcecf6",
    "lifecycle_status": "active",
    "current_binding": "23660dc4-e9ac-482f-831c-02bbd4fcecf6",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:25:00.565196+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "39721bf4-b9c9-468e-960c-f2942de26dd3",
        "overall": 6.5,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "2e1fbd2b-f71b-4d93-865a-0f288b2fa146",
        "components": {}
      },
      {
        "id": "e18b6039-a4b2-4abb-9dfe-56ac7d17feb5",
        "overall": 50,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "2e1fbd2b-f71b-4d93-865a-0f288b2fa146",
        "components": {}
      }
    ]
  },
  {
    "code": "107184J",
    "course_id": "c9814f72-b141-446f-9a44-9593690a2719",
    "approved_evidence": "0760e4ee-cba8-4242-a71b-7bbedfa3cf2a",
    "lifecycle_status": "active",
    "current_binding": "0760e4ee-cba8-4242-a71b-7bbedfa3cf2a",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:29:34.029374+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "fb92b70f-da48-42d2-abf1-a77e2fea23d5",
        "overall": 7,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "6bac87ef-743b-4181-bfe6-478d28503e52",
        "components": {}
      },
      {
        "id": "e1007ab5-cb87-465e-9801-27c0453606a3",
        "overall": 65,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "6bac87ef-743b-4181-bfe6-478d28503e52",
        "components": {}
      }
    ]
  },
  {
    "code": "107187F",
    "course_id": "b2d6fa2f-9df2-4066-b2a3-4c918fdc1686",
    "approved_evidence": "eb6695ec-4fe7-46ea-b6f7-19e7928a568d",
    "lifecycle_status": "active",
    "current_binding": "eb6695ec-4fe7-46ea-b6f7-19e7928a568d",
    "binding_status": "bound",
    "bound_at": "2026-11-28 12:05:00.443407+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "2a9c130f-778e-4422-9ca2-5883d984b0ae",
        "overall": 7,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "e7d9f341-3797-47c8-b3d3-d51441122ff3",
        "components": {}
      },
      {
        "id": "67d73648-20af-42bb-ad89-6ae2f5e3d2b0",
        "overall": 65,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "e7d9f341-3797-47c8-b3d3-d51441122ff3",
        "components": {}
      }
    ]
  },
  {
    "code": "109283A",
    "course_id": "9a109aba-c123-4064-815c-72a57e8af0f0",
    "approved_evidence": "200bd7fc-f743-46f9-b1cd-26c1d16d92b4",
    "lifecycle_status": "active",
    "current_binding": "200bd7fc-f743-46f9-b1cd-26c1d16d92b4",
    "binding_status": "bound",
    "bound_at": "2026-12-26 02:37:33.882662+00",
    "exact_binding": true,
    "retained": null
  },
  {
    "code": "116862A",
    "course_id": "87228ed7-5329-4c4b-b440-01bf10803c15",
    "approved_evidence": "3b826f02-132f-4e67-9d20-66a53192e96a",
    "lifecycle_status": "active",
    "current_binding": "3b826f02-132f-4e67-9d20-66a53192e96a",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:29:33.678328+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "dcf9aabc-b0e9-4894-a666-284c68cb2960",
        "overall": 65,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "a38f1f9f-1819-4287-80f9-bd5da91ae108",
        "components": {}
      },
      {
        "id": "6a8c5025-b50d-4a16-95b0-fee81c5bce19",
        "overall": 7,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "a38f1f9f-1819-4287-80f9-bd5da91ae108",
        "components": {}
      }
    ]
  },
  {
    "code": "121087D",
    "course_id": "a4012dd3-c45f-4940-98ed-01f4fa66f210",
    "approved_evidence": "194164ef-9115-475c-8f2e-e2d8085eb737",
    "lifecycle_status": "active",
    "current_binding": "194164ef-9115-475c-8f2e-e2d8085eb737",
    "binding_status": "bound",
    "bound_at": "2026-10-29 03:25:00.565196+00",
    "exact_binding": true,
    "retained": [
      {
        "id": "87dbaad9-fc99-43e1-807b-99681e12d07d",
        "overall": 7,
        "test_id": "5fcd2d39-cc87-4e98-9501-5980d1d8bd19",
        "evidence": "5c49259c-edc8-46a3-bbc4-32ad5d7ddfe5",
        "components": {}
      },
      {
        "id": "b6593309-ff10-4926-867b-77b1a77b0024",
        "overall": 65,
        "test_id": "54d715bf-0608-495b-bc8a-2fc9f61db458",
        "evidence": "5c49259c-edc8-46a3-bbc4-32ad5d7ddfe5",
        "components": {}
      }
    ]
  }
]
```

### Required held/unchanged and policy negative controls
- Unchanged 109280D, 109281C, 119370H. No score change.
- Direct empty 109279H (2936c2a9, audience not offered) and 119717H (9091845f, policy only); conflict 121502E domestic/typed incomplete, not marked as ordinary absent. 109282B (international_view=false), 121504C 4.5y vs guide 5y, 121289E writer identity, 121095D suspended sibling binding, 113537E wrong binding, 107695H/114104M/114105K unbound newer Academy copies: all remain held. All exact evidence IDs/SHA in parent report. No inference from unsigned or unmatched pages. Preserve 55 course reason ledger.
- 26 removed policy codes: 002614J, 0100912, 020926K, 024773A, 037598D, 039989F, 039992M, 054360G, 064258M, 089466G, 107689F, 107690B, 107691A, 107692M, 107693K, 111882D, 111883C, 119403D, 119404C, 119405B, 119406A, 119716J, 119717H, 120164D, 121085F, 121143A. Test 107691A and 119717H as negative scope, and prove no policy writer can select any of the 26 from candidate. 107691A prior request NO_POLICY_BLOCK while OFF is NOT proof of pre-switch scope after configuration. Five exchange rows remain held. Policy-only plan remains v71 OFF, separate scope after exact applicable source metadata and review.

## After explicitly posted rehearsal RESULT
1. Take the next EN claim. Confirm no new competing version/pointer/rebind; compare candidate against exact active modules again; direct evidence pins all nine, no refresh to newer pages. Use existing `security.uni_adapter_mapping_save_v1` with draft state; compare exact mapping and new English field SHA. No invented version number. Confirm nine evidence hashes and no policy rules/scopes, no non-English field movement.
2. Register/reconcile all nine positive cases plus empty, conflict and unchanged controls to actual version. Use saved-version current-build native module test, re-read the selected stored bytes in container (full 416 distinct selected bound copies /430 courses if unchanged; three unbound diagnostic only; no fresh browser capture). Prior v71 result is not a vNext test. On same pinned older bytes require nine exact expected direct groups, no unapproved positives eligible, safe negatives/unchanged, signed digest and typed proof; independent S2-Acceptance/COORD approval of saved version. Do not submit if whole-cohort outcome changes, writer scope leaks, policy due unexpectedly nonzero, or the new selection prefers newest skill-less pages.
3. Nine direct score value PASS is not new version PASS. Reader keys inventory has no exact direct course allowlist key. An evidence list is not a fence: require a governed exact named-course write scope and prevent any automatic whole-university write from out-of-scope direct cards. If native activation cannot ensure that, hold activation rather than use it as a test, give COORD the precise failing transition. Only after independent qualification and permitted switch, one named first fill 109283A, read receipt / Website v3 & Zoho v3, then eight same-overall complete-component candidates with retained PTE preserved (preview exact keys, replacement allowed only per independent authorization). Confirm on-demand named English scope and current receipt support; no direct writer bypass. 26 policy courses stay OFF until separately proven.
4. Then finish all 55 English gap dispositions; no closure/retirement without live accepted switch and review. Recheck CSU's independent seven named scores were handed to S2-UniAdmit, never take over its lane.

## Measurements
Mandatory READER-STATUS 51 fees/start exceptions and FIELD-COVERAGE-ALL 53 providers (11,128 active /9,774 English populated /1,354 English blank). EN reader status separately current 1, older build 20, OFF 32. Flinders active 477 /422 numeric /55 blank; v71 OFF; fee64/intake62. The 2027 active fee+dated-start subset is 5,730 AU53 with 5,571 numeric English; Flinders 197 with 180 numeric English (17 English gaps); this is not the full all-field completion metric. COORD R690 5,729 on sale/4,545 all required complete in its earlier snapshot. No new capture, native job, reader activation, receipt, admission, spend or consumer change in this restart. 7 Pilot open PR search matches. Sheet tracking note only, no score write.
