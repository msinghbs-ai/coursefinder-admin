# #2650 condition (a) · student-visa audience wording preflight

29 Dec 2026, 17:36:05 AEDT. Configuration for review. No draft was saved to a runtime control, and no rule was activated.

Used the same PostgreSQL match, case handling, own-provider evidence check, exact SHA and fenced `page_text_v1` requirements as `security.page_audience_outcome_v1`. Compared current effective empty patterns with the proposed provider lists. This is a read-only SQL preflight. It does not exercise the pending #2650 writer or supersede independent approval.

| University | Active courses | Usable signed pages | Proposed text matches | Named positives matched |
|---|---:|---:|---:|---|
| Curtin | 365 | 311 | 5 | 099031G |
| Flinders | 477 | 433 | 3 | 063691B |
| Griffith | 275 | 263 | 4 | 032140A, 044347J, 061457F |
| RMIT | 468 | 371 | 10 | 103208E |
| Torrens | 191 | 136 | 4 | 102917F |
| Sunshine Coast | 148 | 111 | 2 | 099037B |

All eight requested codes matched on signed text. The six providers had 1,625 signed pages out of 1,924 active course rows. Eighteen readable Griffith pages carrying the online-only warning had no match. The earlier 21-case reference is a separate fixture cohort. Sweeping the entire draft against Swinburne (201 signed pages), Charles Darwin (144) and ACAP (24) gave zero matches. Sunshine Coast's own programme wording matched two degrees. A CSP mention alone did not constitute a match.

Do not activate as a set. Griffith 0101620 uses a mismatched Health Services page. Curtin's three research courses share a general page. RMIT has five online or other-course copy cases (039479F, 052377C, 099577G, 103205H, 103206G); 052377C remains independently held. Other additional matches need individual review. The tighter Torrens facts-card pattern dropped 090269C, which has a live start and a Sydney/Online facts line on a mismatched page. The 299 courses without usable text cannot be counted as unchanged by this test. Test the pending writer on the eight named codes, the extra matches and every explicitly enumerated open control before acceptance. Conditions (b) and (c) remain separate.

## Proposed values

```json
[
  {
    "scope": "provider",
    "provider_id": "982fb12f-41ed-4358-9d1b-d7422b3089dd",
    "field": "all",
    "rule_key": "audience_patterns",
    "value": [
      "not_offered=This course is not available to international students studying on an Australian student visa\\."
    ]
  },
  {
    "scope": "provider",
    "provider_id": "0a42da16-8df1-4439-a929-4dfdd04b6d83",
    "field": "all",
    "rule_key": "audience_patterns",
    "value": [
      "not_offered=This course is not available to international students\\."
    ]
  },
  {
    "scope": "provider",
    "provider_id": "36086f5e-9fe0-4878-aa40-1897a7d8cb24",
    "field": "all",
    "rule_key": "audience_patterns",
    "value": [
      "not_offered=This program is not available to International students studying in Australia on a student visa\\.",
      "not_offered=This program is offered part-time only at Brisbane South and online and is only available to International students studying in their home country or in Australia on a visa other than a student visa\\.",
      "not_offered=You will require a visa \\(other than a student visa\\) which has no limitations on study\\M"
    ]
  },
  {
    "scope": "provider",
    "provider_id": "8e1adb6c-e069-43db-9584-bd054255e702",
    "field": "all",
    "rule_key": "audience_patterns",
    "value": [
      "not_offered=This course is not available for international students intending to study on a student visa\\."
    ]
  },
  {
    "scope": "provider",
    "provider_id": "fec52f92-a8a3-4de8-a862-06f355e4e2f7",
    "field": "all",
    "rule_key": "audience_patterns",
    "value": [
      "not_offered=Campus locations[[:space:]]+Online[[:space:]]+Student[[:space:]]+Domestic[[:space:]]+Course duration\\M"
    ]
  },
  {
    "scope": "provider",
    "provider_id": "42ea5eb7-d243-4e4d-a780-22858a090377",
    "field": "all",
    "rule_key": "audience_patterns",
    "value": [
      "not_offered=This program is only available to domestic students\\M"
    ]
  }
]
```

## Exact matched evidence

| CRICOS | Evidence | Signed text job | Outcome |
|---|---|---|---|
| 006093G | `9367c97f-e714-4cd5-ab9f-5e84086cef90` | `42051937-46f2-4308-bef1-3aa311b62d8c` | Additional match, review |
| 041794K | `5351a87b-a936-4cc8-ac98-af61c5ce0bfe` | `a4bb8d02-e2b2-44f7-aa11-7b1ec3662bfe` | Additional match, review |
| 043955D | `9367c97f-e714-4cd5-ab9f-5e84086cef90` | `42051937-46f2-4308-bef1-3aa311b62d8c` | Additional match, review |
| 043993J | `9367c97f-e714-4cd5-ab9f-5e84086cef90` | `42051937-46f2-4308-bef1-3aa311b62d8c` | Additional match, review |
| 099031G | `d2f6de2a-fa91-40d8-8ce3-308f2f4f26d0` | `a6c0ae0c-6eff-46c2-98a0-ce47ab5cb9e1` | Named positive |
| 063691B | `83c0552d-8024-41ab-96c5-3a63ae1a237d` | `aa5534c6-a48b-4905-b8ac-803d5a9c5404` | Named positive |
| 093041K | `5ae938a9-1eb7-46a0-8599-3a87965fde51` | `2930f396-042a-4005-b5b3-f1e988154dfd` | Additional match, review |
| 109279H | `2936c2a9-aa28-4e76-a0d9-4f7fd3476fe9` | `199ffbdf-4d92-4c37-b9cb-50d805d0a270` | Additional match, review |
| 0101620 | `d4c73a41-4076-403c-9120-51031f371f6e` | `d781f76d-dca0-46b3-9c2e-d178afdb267e` | Additional match, review |
| 032140A | `b132ea6a-2e9c-49a6-acb9-25961454be87` | `c2b8a3bd-12d4-4096-a8f2-c0a5b1888c68` | Named positive |
| 044347J | `de8e5f64-457d-4537-bb1f-80d277cd8811` | `94b783cf-e250-462f-b18f-b3ebf5c8eabc` | Named positive |
| 061457F | `e891027c-42ca-4482-88a3-50c239170cb7` | `c2b8a3bd-12d4-4096-a8f2-c0a5b1888c68` | Named positive |
| 039479F | `ca9853b4-c741-4978-8f3b-772d7787b63f` | `fd507cf1-3316-457d-a86b-45818de4ae45` | Additional match, review |
| 052377C | `1ee3dbdb-a2b7-482f-924a-dfc1fd4e13a2` | `0f6776a1-f48d-4118-b4c9-9b2fb5938972` | Additional match, review |
| 073315K | `4f988daf-e570-4376-a061-188869da2516` | `01217128-f3ec-4701-8754-e2a2fd64e191` | Additional match, review |
| 080227G | `144eb254-412e-4b09-94d4-018168faf82f` | `01217128-f3ec-4701-8754-e2a2fd64e191` | Additional match, review |
| 099577G | `cb92cda0-3c12-4c8e-8818-de1bb3b547b3` | `0f6776a1-f48d-4118-b4c9-9b2fb5938972` | Additional match, review |
| 103205H | `f61c35ed-5834-44c4-960d-6092a5143989` | `fd507cf1-3316-457d-a86b-45818de4ae45` | Additional match, review |
| 103206G | `c600b1fe-fbe5-4c58-b7d1-6479ef9cc4d4` | `fd507cf1-3316-457d-a86b-45818de4ae45` | Additional match, review |
| 103208E | `1bb03e29-edcf-4314-a120-6b1b370f5b0c` | `01217128-f3ec-4701-8754-e2a2fd64e191` | Named positive |
| 103217D | `da212182-159e-4099-85d9-0d6df9b24063` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` | Additional match, review |
| 103221H | `14c68548-6d6a-4daf-b27c-81efa52a6c62` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` | Additional match, review |
| 102916G | `c9f14a93-7a47-4edb-ba3e-e81382b15ebd` | `3591dc07-1461-4088-946b-9ba3f2ec4687` | Additional match, review |
| 102917F | `611766ca-8628-4cc8-84eb-b46cf0a2283f` | `a49f83c6-bb5c-4797-bdf1-ee9b13fb4ab8` | Named positive |
| 102918E | `206761cb-366c-4e1c-96dc-21ed6d8089ba` | `a49f83c6-bb5c-4797-bdf1-ee9b13fb4ab8` | Additional match, review |
| 103344H | `ecce8e4d-9d64-4083-895e-132d0e79a551` | `3591dc07-1461-4088-946b-9ba3f2ec4687` | Additional match, review |
| 075467M | `dcfe4936-955b-4e71-8789-31ff991e0fc7` | `c1e6c77d-e0fb-447e-85eb-c85b4d0ed798` | Additional match, review |
| 099037B | `d9649b1c-1fe3-461d-8766-5b60c052b89d` | `29779b74-5fb8-4bf8-bc0b-b2301c73aa12` | Named positive |
