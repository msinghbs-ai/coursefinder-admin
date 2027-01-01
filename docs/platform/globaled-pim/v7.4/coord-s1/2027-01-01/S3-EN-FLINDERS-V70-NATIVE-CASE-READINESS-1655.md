# Flinders English v70 — native case readiness, 16:55 AEDT 01 Jan 2027

Read-only preflight, not a qualification, not an activation. Provider 0a42da16-8df1-4439-a929-4bfdd04b6d83; current build 24c8a16be9c8; v70 draft OFF MD5 af71fcccd8601cfaba0f3566bacc6ae0; native module digest 43f9e7b5f37aefb6fd16a97c1d03b7b8 (distinct from signed container English settings SHA 404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b). Fees64/intakes62 unchanged. 25 stored signed results audited in two previous jobs; no new reader job or capture. Native case table has zero registered English cases for this provider. Neither two separate jobs nor a check of existing cards qualifies one saved-version job. Prior independent source corroboration: S3-EN-FLINDERS-C6-CURRENT-BUILD-1504.md and S3-EN-FLINDERS-V70-DIRECT-CARDS-1555.md. Existing 55 numerical gap reasons retained.

## Concrete configuration finding

Global English band_detail is lowest_only, effective Flinders lowest_only, provider-specific active override absent. pipeline.reader_rule_keys permits lowest_only/per_band. Current repo d74-proof.ts sets bands_differ when band_detail=lowest_only AND distinct named band values >1. Three newest Academy own-page typed cards (107695H aa668957, 114104M a66f692f, 114105K d942913e) print overall 6.0, S/W 5.5, L/R 5.0. These are not contradictory scores; the existing configured acceptance refuses the named unequal values. Read-only d74_proof_snapshot_v2 on original v70 and in-memory overlay confirms current_snapshot=lowest_only, proposed_snapshot=per_band. Proposed **only** mapping.rules.english.band_detail = "per_band"; candidate mapping MD5 1276a9b452991172d3a8394635736dbc. Preserve every other key. No save, no live provider rule, no test job, no admission. Rebase from then-current pointers and recheck other field digests; once #2784 LIVE and S2-Acceptance priority released, test in one stored-only saved-version reading (five equal-band positives + three unequal-band candidates after governed exact-copy binding, negative, unchanged, conflict diagnostic); never flatten the bands, no bypass. Use existing gated route. A live rule setter cannot be used as a draft. Guard tests retain all other checks. No policy fallback for Academy.

## Scope and case manifest

Native case scope function sees raw binding before official address. 121095D raw is attached to active 121095D and suspended 028941B; native scope false, despite signed correct score and guide; main lane/COORD review stale binding through existing governed route (not a direct edit). 121289E native case scope passes, but prior writer identity refuses; not a full writer proof. 121504C scope function passes but original guide identifies different duration; held. The incomplete typed rows cannot be registered as must_be_empty, even when their raw IELTS is null. Two exact negatives have explicit raw null AND no typed English row. A conflict diagnostic must also be included (121502E incomplete; not a valid empty case; 121289E identity refusal). No claim that existing cards alone satisfy the conflict control.

Proposed case rows for independent review (not registered; expected values from prior source comparison; JSON below describes expected outcomes rather than a mutation payload):

```json
[
  {
    "code": "121087D",
    "evidence_id": "194164ef-9115-475c-8f2e-e2d8085eb737",
    "evidence_sha256": "29c9eb7e74859b5bc6effff42ad8421be316d8f16c49f63b87c3b327d0dca425",
    "expected": {
      "overall": 7,
      "minimum_band": 6.5,
      "components": {
        "reading": 6.5,
        "writing": 6.5,
        "speaking": 6.5,
        "listening": 6.5
      }
    },
    "role": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "code": "091862M",
    "evidence_id": "23660dc4-e9ac-482f-831c-02bbd4fcecf6",
    "evidence_sha256": "8f0a3e8dfaa3790a694b3a3b8cb5e58a3aaa19a23ed97eba1cf71682a46afa06",
    "expected": {
      "overall": 6.5,
      "minimum_band": 6,
      "components": {
        "reading": 6,
        "writing": 6,
        "speaking": 6,
        "listening": 6
      }
    },
    "role": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "code": "017912J",
    "evidence_id": "3236e749-325a-4887-acae-e936712f29f2",
    "evidence_sha256": "48951029ee570fbb1c6762fd8964ccfb6d8409c715f550c3110a75426e0a0ec2",
    "expected": {
      "overall": 6.5,
      "minimum_band": 6,
      "components": {
        "reading": 6,
        "writing": 6,
        "speaking": 6,
        "listening": 6
      }
    },
    "role": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "code": "0100911",
    "evidence_id": "45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d",
    "evidence_sha256": "7220a480497751a96584e848331fa59bd4fee0c85b1be384e29386d37d8596c4",
    "expected": {
      "overall": 7,
      "minimum_band": 6.5,
      "components": {
        "reading": 6.5,
        "writing": 6.5,
        "speaking": 6.5,
        "listening": 6.5
      }
    },
    "role": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "code": "077358M",
    "evidence_id": "a9cd9eb4-8950-4a27-b10e-30515748951d",
    "evidence_sha256": "19fd83655ea963d456a373a7f96492dd99c9abe2094b83fb6df28a9b4677b24d",
    "expected": {
      "overall": 6.5,
      "minimum_band": 6,
      "components": {
        "reading": 6,
        "writing": 6,
        "speaking": 6,
        "listening": 6
      }
    },
    "role": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "code": "119370H",
    "evidence_id": "054cf77e-65a3-4ee1-9c45-fa4d1e49ca49",
    "evidence_sha256": "6f16a5fd45d04c7f60c03248a320460c52a78b4223a7e5061278694d164359d1",
    "expected": {
      "overall": 6.5,
      "minimum_band": 6,
      "components": {
        "reading": 6,
        "writing": 6,
        "speaking": 6,
        "listening": 6
      }
    },
    "role": "Proposed unchanged control"
  },
  {
    "code": "109283A",
    "evidence_id": "200bd7fc-f743-46f9-b1cd-26c1d16d92b4",
    "evidence_sha256": "860647d6564a9e1886f13d2e559f586a6e0663a8fa20322f43eca05f4848c8b1",
    "expected": {
      "overall": 5.5,
      "minimum_band": 5,
      "components": {
        "reading": 5,
        "writing": 5,
        "speaking": 5,
        "listening": 5
      }
    },
    "role": "Proposed first fill; typed not raw"
  },
  {
    "code": "109279H",
    "evidence_id": "2936c2a9-aa28-4e76-a0d9-4f7fd3476fe9",
    "evidence_sha256": "cc09d0d73cb2f250c1887edffdb5bacfd29af8f3c94c3dd991d64dcca63191b4",
    "expected": {
      "must_be_empty": true
    },
    "role": "Proposed audience-refusal negative (latest own address separately reviewed); explicit null/no English proof"
  },
  {
    "code": "119717H",
    "evidence_id": "9091845f-c4f4-4567-8304-f44981ea46e1",
    "evidence_sha256": "df9f65aa598ffad497d6521920ee2d5289a2eab9c62e15b06362f2bfbb773e1c",
    "expected": {
      "must_be_empty": true
    },
    "role": "Proposed own-page negative, explicit null/no English proof; not a policy-general no-score finding"
  }
]
```

25 signed rows, scope and proof checks (recorded, not native verdicts):

```json
[
  {
    "cricos": "121087D",
    "evidence_id": "194164ef-9115-475c-8f2e-e2d8085eb737",
    "sha256": "29c9eb7e74859b5bc6effff42ad8421be316d8f16c49f63b87c3b327d0dca425",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-physiotherapy",
    "raw_bound": [
      {
        "code": "121087D",
        "title": "Bachelor of Physiotherapy",
        "course": "a4012dd3-c45f-4940-98ed-01f4fa66f210",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "121087D",
        "title": "Bachelor of Physiotherapy",
        "course": "a4012dd3-c45f-4940-98ed-01f4fa66f210",
        "evidence": "194164ef-9115-475c-8f2e-e2d8085eb737",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "a4012dd3-c45f-4940-98ed-01f4fa66f210"
      }
    ],
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 7,
        "minimum_band": 6.5,
        "components": {
          "reading": 6.5,
          "writing": 6.5,
          "speaking": 6.5,
          "listening": 6.5
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "cricos": "002627D",
    "evidence_id": "1af2b05b-d7be-4bdd-b1ea-d6a6d761059f",
    "sha256": "ce31ba083a655a778393c40952f05b4eb674c23d37352be04278497a2860d4be",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-commerce",
    "raw_bound": [
      {
        "code": "002627D",
        "title": "Bachelor of Commerce",
        "course": "87d35bfa-6546-4e09-9b6c-5ec636d9b65e",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "002627D",
        "title": "Bachelor of Commerce",
        "course": "87d35bfa-6546-4e09-9b6c-5ec636d9b65e",
        "evidence": "1af2b05b-d7be-4bdd-b1ea-d6a6d761059f",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "87d35bfa-6546-4e09-9b6c-5ec636d9b65e"
      }
    ],
    "raw": {
      "quote": "IELTS overall 6.0",
      "overall": 6,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "002701K",
    "evidence_id": "1b832506-a724-4dc5-9b8b-32aebcbdec06",
    "sha256": "ba1279f6f9632df0bcfeec933a62954e06db6b1b75ce78f2caee198f3151fc3a",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-nursing-graduate-entry",
    "raw_bound": [
      {
        "code": "002701K",
        "title": "Bachelor of Nursing (Graduate Entry)",
        "course": "ac81b836-74b4-47d4-9484-af3f6a3f9017",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "002701K",
        "title": "Bachelor of Nursing (Graduate Entry)",
        "course": "ac81b836-74b4-47d4-9484-af3f6a3f9017",
        "evidence": "1b832506-a724-4dc5-9b8b-32aebcbdec06",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "ac81b836-74b4-47d4-9484-af3f6a3f9017"
      }
    ],
    "raw": {
      "quote": "IELTS 7.0 overall, 7.0 in Speaking, Reading and Listening and 6.5 in Writing. Acceptable tests are: Academic IELTS, ",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "091862M",
    "evidence_id": "23660dc4-e9ac-482f-831c-02bbd4fcecf6",
    "sha256": "8f0a3e8dfaa3790a694b3a3b8cb5e58a3aaa19a23ed97eba1cf71682a46afa06",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-exercise-sport-science",
    "raw_bound": [
      {
        "code": "091862M",
        "title": "Bachelor of Exercise and Sport Science",
        "course": "e901c1d1-bce7-4e1c-a4ff-d0ab221d64a3",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "091862M",
        "title": "Bachelor of Exercise and Sport Science",
        "course": "e901c1d1-bce7-4e1c-a4ff-d0ab221d64a3",
        "evidence": "23660dc4-e9ac-482f-831c-02bbd4fcecf6",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "e901c1d1-bce7-4e1c-a4ff-d0ab221d64a3"
      }
    ],
    "raw": {
      "quote": "IELTS overall 6.5",
      "overall": 6.5,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6.5,
        "minimum_band": 6,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "cricos": "121289E",
    "evidence_id": "2b32147c-a5b8-46d2-be72-9fa71f2b3e7f",
    "sha256": "4f9c928a07f05a8a1cbca47c38e76e0752609169057d6751d9d42f8b0b25bbdb",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-clinical-sciences-doctor-medicine",
    "raw_bound": [
      {
        "code": "121289E",
        "title": "Bachelor of Clinical Sciences",
        "course": "b20ac05f-3768-4c78-8b50-4a4840f9e17d",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "121289E",
        "title": "Bachelor of Clinical Sciences",
        "course": "b20ac05f-3768-4c78-8b50-4a4840f9e17d",
        "evidence": "2b32147c-a5b8-46d2-be72-9fa71f2b3e7f",
        "lifecycle": "active"
      }
    ],
    "native_identity": null,
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 7,
        "minimum_band": 7,
        "components": {
          "reading": 7,
          "writing": 7,
          "speaking": 7,
          "listening": 7
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD native case scope true, writer identity false; do not use as positive"
  },
  {
    "cricos": "017912J",
    "evidence_id": "3236e749-325a-4887-acae-e936712f29f2",
    "sha256": "48951029ee570fbb1c6762fd8964ccfb6d8409c715f550c3110a75426e0a0ec2",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-psychology-honours",
    "raw_bound": [
      {
        "code": "017912J",
        "title": "Bachelor of Psychology (Honours)",
        "course": "943afdde-e890-4ba9-8588-446f88d7bebf",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "017912J",
        "title": "Bachelor of Psychology (Honours)",
        "course": "943afdde-e890-4ba9-8588-446f88d7bebf",
        "evidence": "3236e749-325a-4887-acae-e936712f29f2",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "943afdde-e890-4ba9-8588-446f88d7bebf"
      }
    ],
    "raw": {
      "quote": "IELTS overall 6.5",
      "overall": 6.5,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6.5,
        "minimum_band": 6,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "cricos": "0100911",
    "evidence_id": "45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d",
    "sha256": "7220a480497751a96584e848331fa59bd4fee0c85b1be384e29386d37d8596c4",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-laws",
    "raw_bound": [
      {
        "code": "0100911",
        "title": "Bachelor of Laws",
        "course": "7c2bb82a-9930-4a87-90ee-ff338fafdf52",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "0100911",
        "title": "Bachelor of Laws",
        "course": "7c2bb82a-9930-4a87-90ee-ff338fafdf52",
        "evidence": "45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "7c2bb82a-9930-4a87-90ee-ff338fafdf52"
      }
    ],
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 7,
        "minimum_band": 6.5,
        "components": {
          "reading": 6.5,
          "writing": 6.5,
          "speaking": 6.5,
          "listening": 6.5
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "cricos": "121095D",
    "evidence_id": "7a7afd62-1e1e-4d5c-9b68-3ce2cf7d91a7",
    "sha256": "bab8f024b418ca53a12602b7091a2ec1835874bcd50497d138fc7162797906e7",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": false,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-nutrition-dietetics",
    "raw_bound": [
      {
        "code": "121095D",
        "title": "Bachelor of Nutrition and Dietetics  3.5 years",
        "course": "aa5b48ab-f6ab-478b-93d9-fac175e77e15",
        "lifecycle": "active"
      },
      {
        "code": "028941B",
        "title": "Bachelor of Nutrition and Dietetics",
        "course": "5b050710-7bd3-4813-b8fd-fd3b8ed8dc79",
        "lifecycle": "suspended"
      }
    ],
    "address_bound": [
      {
        "code": "028941B",
        "title": "Bachelor of Nutrition and Dietetics",
        "course": "5b050710-7bd3-4813-b8fd-fd3b8ed8dc79",
        "evidence": "7a7afd62-1e1e-4d5c-9b68-3ce2cf7d91a7",
        "lifecycle": "suspended"
      },
      {
        "code": "121095D",
        "title": "Bachelor of Nutrition and Dietetics  3.5 years",
        "course": "aa5b48ab-f6ab-478b-93d9-fac175e77e15",
        "evidence": "7a7afd62-1e1e-4d5c-9b68-3ce2cf7d91a7",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "aa5b48ab-f6ab-478b-93d9-fac175e77e15"
      }
    ],
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 7,
        "minimum_band": 7,
        "components": {
          "reading": 7,
          "writing": 7,
          "speaking": 7,
          "listening": 7
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD raw dual-binding incl suspended 028941B; native scope false"
  },
  {
    "cricos": "083453F",
    "evidence_id": "8d9f7f0e-6f30-4e25-987f-69786fddf183",
    "sha256": "60bacd71cfa9b20c75870b20633ca42dfbbb8eecb35e14f45097e7cc0bcc0f7c",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-social-work",
    "raw_bound": [
      {
        "code": "083453F",
        "title": "Bachelor of Social Work",
        "course": "3759b677-3fac-4a82-8427-c1c0737d49ba",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "083453F",
        "title": "Bachelor of Social Work",
        "course": "3759b677-3fac-4a82-8427-c1c0737d49ba",
        "evidence": "8d9f7f0e-6f30-4e25-987f-69786fddf183",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "3759b677-3fac-4a82-8427-c1c0737d49ba"
      }
    ],
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "077358M",
    "evidence_id": "a9cd9eb4-8950-4a27-b10e-30515748951d",
    "sha256": "19fd83655ea963d456a373a7f96492dd99c9abe2094b83fb6df28a9b4677b24d",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-psychological-science",
    "raw_bound": [
      {
        "code": "077358M",
        "title": "Bachelor of Psychological Science",
        "course": "dcb17cb3-e6b6-41aa-b743-2ea3f5173428",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "077358M",
        "title": "Bachelor of Psychological Science",
        "course": "dcb17cb3-e6b6-41aa-b743-2ea3f5173428",
        "evidence": "a9cd9eb4-8950-4a27-b10e-30515748951d",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "dcb17cb3-e6b6-41aa-b743-2ea3f5173428"
      }
    ],
    "raw": {
      "quote": "IELTS overall 6.5",
      "overall": 6.5,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6.5,
        "minimum_band": 6,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed retained IELTS component completion; independently corroborated guide"
  },
  {
    "cricos": "090620D",
    "evidence_id": "aeed0332-bf2e-4887-9478-587b4dc11fc1",
    "sha256": "43732fae2aec758e1f961ef8a87d64d10764c1754531528a5f8823e4c880fb4a",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/postgraduate-occupational-therapy",
    "raw_bound": [
      {
        "code": "090620D",
        "title": "Master of Occupational Therapy",
        "course": "f86baec6-ad4a-42ae-b68b-cb5c23cd389e",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "090620D",
        "title": "Master of Occupational Therapy",
        "course": "f86baec6-ad4a-42ae-b68b-cb5c23cd389e",
        "evidence": "aeed0332-bf2e-4887-9478-587b4dc11fc1",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "f86baec6-ad4a-42ae-b68b-cb5c23cd389e"
      }
    ],
    "raw": {
      "quote": "IELTS (academic module) with a minimum overall score of 7 and a minimum score of 6.5 in each of the four components (listening, reading, writing and speaking). Due to limited places available, selecti",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "005195K",
    "evidence_id": "cd88ab3b-882b-430e-9a80-e54af918a642",
    "sha256": "60f81c6e44cc15ed1592a62a754a717156423441f235c3f697a9ba00b0e67c72",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-nursing-preregistration",
    "raw_bound": [
      {
        "code": "005195K",
        "title": "Bachelor of Nursing (Pre-Registration)",
        "course": "40315210-b0f0-4eb8-ae2f-c2851254d955",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "005195K",
        "title": "Bachelor of Nursing (Pre-Registration)",
        "course": "40315210-b0f0-4eb8-ae2f-c2851254d955",
        "evidence": "cd88ab3b-882b-430e-9a80-e54af918a642",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "40315210-b0f0-4eb8-ae2f-c2851254d955"
      }
    ],
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "039814G",
    "evidence_id": "f97e4d51-c738-49fd-82f9-42340285fceb",
    "sha256": "04420959bbeb939d7512d829eb7170099711909dadc38979975d97b00b4d87a7",
    "job": "aeb526f9-1a15-494f-82c7-511005d8c387",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-midwifery-preregistration",
    "raw_bound": [
      {
        "code": "039814G",
        "title": "Bachelor of Midwifery",
        "course": "56e9e479-9509-4c0c-b420-ef0b08b91341",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "039814G",
        "title": "Bachelor of Midwifery",
        "course": "56e9e479-9509-4c0c-b420-ef0b08b91341",
        "evidence": "f97e4d51-c738-49fd-82f9-42340285fceb",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "56e9e479-9509-4c0c-b420-ef0b08b91341"
      }
    ],
    "raw": {
      "quote": "IELTS overall 7.0",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "119370H",
    "evidence_id": "054cf77e-65a3-4ee1-9c45-fa4d1e49ca49",
    "sha256": "6f16a5fd45d04c7f60c03248a320460c52a78b4223a7e5061278694d164359d1",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/postgraduate-media-communication",
    "raw_bound": [
      {
        "code": "119370H",
        "title": "Master of Media and Communication",
        "course": "c9b09f69-1ae9-46b2-af66-80b5b87f6e10",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "119370H",
        "title": "Master of Media and Communication",
        "course": "c9b09f69-1ae9-46b2-af66-80b5b87f6e10",
        "evidence": "054cf77e-65a3-4ee1-9c45-fa4d1e49ca49",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "c9b09f69-1ae9-46b2-af66-80b5b87f6e10"
      }
    ],
    "raw": {
      "quote": "IELTS: An overall band score of 6.5 with no band less than 6.0, or ",
      "overall": 6.5,
      "lowest_band": 6
    },
    "typed": [
      {
        "source": "reader",
        "portable": true,
        "overall": 6.5,
        "minimum_band": 6,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed unchanged control"
  },
  {
    "cricos": "114104M",
    "evidence_id": "1cb61d37-aa5c-4c8a-9914-9fc8bde4a23f",
    "sha256": "6fd439996de2ac89d1ab12438ad00bedab5767d682a31ea0ac6b8804652ff6a7",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/pre-masters-health-program",
    "raw_bound": [
      {
        "code": "114104M",
        "title": "Pre-Masters Program - Health",
        "course": "c30fca4b-8efb-4cc9-a8fa-b5127b0ee16e",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "114104M",
        "title": "Pre-Masters Program - Health",
        "course": "c30fca4b-8efb-4cc9-a8fa-b5127b0ee16e",
        "evidence": "1cb61d37-aa5c-4c8a-9914-9fc8bde4a23f",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "c30fca4b-8efb-4cc9-a8fa-b5127b0ee16e"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "109283A",
    "evidence_id": "200bd7fc-f743-46f9-b1cd-26c1d16d92b4",
    "sha256": "860647d6564a9e1886f13d2e559f586a6e0663a8fa20322f43eca05f4848c8b1",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/diploma-courses/diploma-information-technology",
    "raw_bound": [
      {
        "code": "109283A",
        "title": "Diploma in Information Technology",
        "course": "9a109aba-c123-4064-815c-72a57e8af0f0",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "109283A",
        "title": "Diploma in Information Technology",
        "course": "9a109aba-c123-4064-815c-72a57e8af0f0",
        "evidence": "200bd7fc-f743-46f9-b1cd-26c1d16d92b4",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "9a109aba-c123-4064-815c-72a57e8af0f0"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 5.5,
        "minimum_band": 5,
        "components": {
          "reading": 5,
          "writing": 5,
          "speaking": 5,
          "listening": 5
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "Proposed first fill; typed not raw"
  },
  {
    "cricos": "109279H",
    "evidence_id": "2936c2a9-aa28-4e76-a0d9-4f7fd3476fe9",
    "sha256": "cc09d0d73cb2f250c1887edffdb5bacfd29af8f3c94c3dd991d64dcca63191b4",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/diploma-business",
    "raw_bound": [
      {
        "code": "109279H",
        "title": "Diploma in Business",
        "course": "e3ba6b4c-bade-4ea8-a752-365461aab12c",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "109279H",
        "title": "Diploma in Business",
        "course": "e3ba6b4c-bade-4ea8-a752-365461aab12c",
        "evidence": "2936c2a9-aa28-4e76-a0d9-4f7fd3476fe9",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 3,
        "basis": "exact_title",
        "scheme": null,
        "course_id": "e3ba6b4c-bade-4ea8-a752-365461aab12c"
      }
    ],
    "raw": null,
    "disposition": "Proposed audience-refusal negative (latest own address separately reviewed); explicit null/no English proof"
  },
  {
    "cricos": "119717H",
    "evidence_id": "9091845f-c4f4-4567-8304-f44981ea46e1",
    "sha256": "df9f65aa598ffad497d6521920ee2d5289a2eab9c62e15b06362f2bfbb773e1c",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://handbook.flinders.edu.au/courses/2027/CPSBU",
    "raw_bound": [
      {
        "code": "119717H",
        "title": "Bachelor of Psychological Science / Bachelor of Business",
        "course": "51414786-12fc-425a-90cd-cf6667996235",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "119717H",
        "title": "Bachelor of Psychological Science / Bachelor of Business",
        "course": "51414786-12fc-425a-90cd-cf6667996235",
        "evidence": "9091845f-c4f4-4567-8304-f44981ea46e1",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "51414786-12fc-425a-90cd-cf6667996235"
      }
    ],
    "raw": null,
    "disposition": "Proposed own-page negative, explicit null/no English proof; not a policy-general no-score finding"
  },
  {
    "cricos": "114104M",
    "evidence_id": "a66f692f-85ee-40ef-9ee8-d97af5d8f3bd",
    "sha256": "e0274e8a20674563e12f53f038ac9600a5cd14ecfae20a932fb191df2e08d339",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/pre-masters-health-program",
    "raw_bound": null,
    "address_bound": [
      {
        "code": "114104M",
        "title": "Pre-Masters Program - Health",
        "course": "c30fca4b-8efb-4cc9-a8fa-b5127b0ee16e",
        "evidence": "1cb61d37-aa5c-4c8a-9914-9fc8bde4a23f",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "c30fca4b-8efb-4cc9-a8fa-b5127b0ee16e"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6,
        "minimum_band": 5,
        "components": {
          "reading": 5,
          "writing": 5.5,
          "speaking": 5.5,
          "listening": 5
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": true,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD named unequal bands + newer unbound copy; proposed per_band then governed scope/bind/test"
  },
  {
    "cricos": "107695H",
    "evidence_id": "aa668957-6d75-4256-961b-1100631b8271",
    "sha256": "40e61a187e26d64c899b8dfc4279f57f69372607e8bee7697d985db596819b4c",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/pre-masters-business-program",
    "raw_bound": null,
    "address_bound": [
      {
        "code": "107695H",
        "title": "Pre-Masters Program - Business",
        "course": "53d67036-708c-45ed-bc32-b24e49a53284",
        "evidence": "bb4c78f1-c3ae-4a97-bae1-1beddfa2b034",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "53d67036-708c-45ed-bc32-b24e49a53284"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6,
        "minimum_band": 5,
        "components": {
          "reading": 5,
          "writing": 5.5,
          "speaking": 5.5,
          "listening": 5
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": true,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD named unequal bands + newer unbound copy; proposed per_band then governed scope/bind/test"
  },
  {
    "cricos": "107695H",
    "evidence_id": "bb4c78f1-c3ae-4a97-bae1-1beddfa2b034",
    "sha256": "fc21098a7a2956acb3f460564ab6d1563761830d6658e3c2879afdf1969539a7",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/pre-masters-business-program",
    "raw_bound": [
      {
        "code": "107695H",
        "title": "Pre-Masters Program - Business",
        "course": "53d67036-708c-45ed-bc32-b24e49a53284",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "107695H",
        "title": "Pre-Masters Program - Business",
        "course": "53d67036-708c-45ed-bc32-b24e49a53284",
        "evidence": "bb4c78f1-c3ae-4a97-bae1-1beddfa2b034",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "53d67036-708c-45ed-bc32-b24e49a53284"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "121502E",
    "evidence_id": "c2e166e4-5a42-4a88-bb3b-ac393733b3eb",
    "sha256": "001062d4bc61b260bb10b0c1a639da8770987fa8ac793da1f2229a72c3288d81",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/master-nursing-graduate-entry",
    "raw_bound": [
      {
        "code": "121502E",
        "title": "Master of Nursing (Graduate Entry)",
        "course": "9b2a388f-3298-402c-a57c-c09b6da0e46d",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "121502E",
        "title": "Master of Nursing (Graduate Entry)",
        "course": "9b2a388f-3298-402c-a57c-c09b6da0e46d",
        "evidence": "c2e166e4-5a42-4a88-bb3b-ac393733b3eb",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "9b2a388f-3298-402c-a57c-c09b6da0e46d"
      }
    ],
    "raw": {
      "quote": "IELTS 7.0 overall, 7.0 in Speaking, Reading and Listening and 6.5 in Writing. Acceptable tests are: Academic IELTS, ",
      "overall": 7,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD conflict diagnostic; incomplete typed row not must_be_empty"
  },
  {
    "cricos": "114105K",
    "evidence_id": "cead362d-9993-44c9-afa3-141c9b919403",
    "sha256": "2e6a489f089aca70f3b2492dda694a637a8716c76769e3402cf3382450f7a14e",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/pre-masters-information-technology-program",
    "raw_bound": [
      {
        "code": "114105K",
        "title": "Pre-Masters Program - Information Technology",
        "course": "f5423f39-252d-4d55-bb58-643f471d41d6",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "114105K",
        "title": "Pre-Masters Program - Information Technology",
        "course": "f5423f39-252d-4d55-bb58-643f471d41d6",
        "evidence": "cead362d-9993-44c9-afa3-141c9b919403",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "f5423f39-252d-4d55-bb58-643f471d41d6"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "incomplete",
        "portable": true,
        "overall": null,
        "minimum_band": null,
        "components": null,
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": false,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": true,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD typed incomplete, not must_be_empty"
  },
  {
    "cricos": "114105K",
    "evidence_id": "d942913e-102e-4ab7-a56e-5e9097c75741",
    "sha256": "1c78d5dea30757db95dfc1cfe0083da68a257e28b51ff29c8388b73f6a4e1104",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/international/academy/courses/pre-masters-information-technology-program",
    "raw_bound": null,
    "address_bound": [
      {
        "code": "114105K",
        "title": "Pre-Masters Program - Information Technology",
        "course": "f5423f39-252d-4d55-bb58-643f471d41d6",
        "evidence": "cead362d-9993-44c9-afa3-141c9b919403",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "f5423f39-252d-4d55-bb58-643f471d41d6"
      }
    ],
    "raw": null,
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6,
        "minimum_band": 5,
        "components": {
          "reading": 5,
          "writing": 5.5,
          "speaking": 5.5,
          "listening": 5
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": true,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD named unequal bands + newer unbound copy; proposed per_band then governed scope/bind/test"
  },
  {
    "cricos": "121504C",
    "evidence_id": "e28a6e14-7830-4314-9156-dfe159301924",
    "sha256": "0464a5ca52e7b443010065c33af3d59ba31d107f2f3a07bc30817add9388ca3f",
    "job": "ca525e7a-4bd5-48ce-a824-5de94206ef0a",
    "build": "24c8a16be9c8",
    "settings_sha256": "47c080f0e26b8ee04821c72f5b6181299a37939bc5eb8651b7e37a63b0d751c2",
    "english_field_sha256": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
    "item": true,
    "case_scope": true,
    "source_url": "https://www.flinders.edu.au/study/courses/bachelor-exercise-sport-science-master-clinical-exercise-physiology",
    "raw_bound": [
      {
        "code": "121504C",
        "title": "Bachelor of Exercise and Sport Science, Master of Clinical Exercise Physiology  4.5 years",
        "course": "55f110d8-f874-4be8-ae30-e0020234fb59",
        "lifecycle": "active"
      }
    ],
    "address_bound": [
      {
        "code": "105500G",
        "title": "Bachelor of Exercise and Sport Science, Master of Clinical Exercise Physiology",
        "course": "c0fe9d06-1fd9-4fa1-a25a-a1f1a66c622d",
        "evidence": "67e656a7-213e-4040-8ff0-906a470b2601",
        "lifecycle": "suspended"
      },
      {
        "code": "121504C",
        "title": "Bachelor of Exercise and Sport Science, Master of Clinical Exercise Physiology  4.5 years",
        "course": "55f110d8-f874-4be8-ae30-e0020234fb59",
        "evidence": "e28a6e14-7830-4314-9156-dfe159301924",
        "lifecycle": "active"
      }
    ],
    "native_identity": [
      {
        "step": 1,
        "basis": "cricos_code",
        "scheme": "cricos",
        "course_id": "55f110d8-f874-4be8-ae30-e0020234fb59"
      }
    ],
    "raw": {
      "quote": "IELTS overall 6.5",
      "overall": 6.5,
      "lowest_band": null
    },
    "typed": [
      {
        "source": "block",
        "portable": true,
        "overall": 6.5,
        "minimum_band": 6,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "checks": {
          "excluded": false,
          "quote_len": true,
          "band_range": true,
          "bands_differ": false,
          "domestic_view": false,
          "quote_on_page": true,
          "minimum_proved": true,
          "overall_proved": true,
          "reporting_year": true,
          "source_allowed": true,
          "block_incomplete": false,
          "ambiguous_overall": false,
          "year_not_required": true,
          "international_view": true
        }
      }
    ],
    "disposition": "HOLD own 4.5-year vs G27 5-year course; diagnostic only"
  }
]
```

#2784 ReaderGate-EnglishField READY not LIVE; S2-Build says no reading until its LIVE line, then Charles Sturt 107739A first to S2-Acceptance. #2773 policy table and #2729 policy no stored answer. Existing issue only, no duplicate engine work. Handover, preserve v70 OFF and all canonical values. Next: exact authorised case registration and one current-build job when release permits, plus scoped named-band config, stale binding and policy controls.