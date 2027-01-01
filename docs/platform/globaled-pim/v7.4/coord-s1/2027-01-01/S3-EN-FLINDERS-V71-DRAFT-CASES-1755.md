# Flinders English v71 — saved draft + registered exact cases (01 Jan 2027, 17:55:26 AEDT)

Claim #15, S3-FieldConfig-EN, provider 0a42da16-8df1-4439-a929-4dfdd04b6d83. No new capture, reader job, read credits, AI, activation, retirement, live rule, admission, canonical write or consumer change. Both mandatory SQLs before/after: AU53 11,128 active / 9,770 scored / 1,358 absent, 1 current / 20 older / 32 OFF. Flinders 477/422/55; 51 fees/starts exceptions AU53. On-sale 2027 fee (international provider tuition) + dated 2027 start 5,635, 4,517 also have non-domestic entry and numeric English (160 lack English, 1,010 lack entry); Flinders 197 on sale, 155 complete, 17 no numeric English, 25 no non-domestic entry. Counts are read-only. No gain. FIELD-PICTURE only returns fees/intakes/links, no English classes. Prior 55 exact reasons retained.

## New saved configuration, not live
Fresh active pointers fees64/intakes62, no English/entry. Rebased v70 against the active v64 and verified v62 intakes digest and mapping rules. Every non-English key identical to v64; only new key `mapping.rules.english.band_detail = "per_band"`. Native `uni_adapter_mapping_check_v1` ok and `uni_adapter_mapping_save_v1` returned v71 draft. v70 retained OFF, v71 OFF. Reason: own signed Academy cards 107695H/114104M/114105K print total 6, S/W5.5, L/R5.0; never flatten, never apply a policy fallback. Newest copies remain unbound and held for governed exact binding. No weakening any other checks. Native readback:

```json
[
  {
    "version": 70,
    "state": "draft",
    "mapping_md5": "af71fcccd8601cfaba0f3566bacc6ae0",
    "band_detail": null,
    "qualification": {
      "check": {
        "ok": true,
        "errors": []
      }
    },
    "english_digest": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
    "fees_digest": "df84b59dc47353140c40d6d4f638a829",
    "intakes_digest": "71d74be0ef1bb0bd3f2df4c54d758425",
    "entry_digest": "e66e52f89a7420d11f9b72941a3b87be",
    "pointers": {
      "fees": 64,
      "intakes": 62
    }
  },
  {
    "version": 71,
    "state": "draft",
    "mapping_md5": "1276a9b452991172d3a8394635736dbc",
    "band_detail": "per_band",
    "qualification": {
      "check": {
        "ok": true,
        "errors": []
      },
      "base_versions": {
        "fees": 64,
        "intakes": 62
      },
      "previous_english_draft": 70
    },
    "english_digest": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
    "fees_digest": "df84b59dc47353140c40d6d4f638a829",
    "intakes_digest": "71d74be0ef1bb0bd3f2df4c54d758425",
    "entry_digest": "e66e52f89a7420d11f9b72941a3b87be",
    "pointers": {
      "fees": 64,
      "intakes": 62
    }
  }
]
```

Native `d74_proof_snapshot_v2` (2027; empty year context) read-back: only English field SHA changed; all five other field SHAs unchanged. The legacy module digest ignores `rules.english`; exact full mapping manifest SHA and field SHA are **mandatory** on fresh v71 job. Native qualifier expressly requires exact provider/version/manifest mapping SHA; do not reuse a v70 job or a matching module digest alone. 

```json
[
  {
    "version": 70,
    "mapping_sha256": "8da4a2a1d0baf6d00b1337a143f198ae55056ed2c982bc68dc5f3b0590f0b812",
    "band_detail": "lowest_only",
    "rules_sha": "15631b2f16106b5484f607cb9d9f060206d3898f91f4fdd10e726b0a55170fab",
    "field_shas": {
      "fees": "b53deb8c76b1982cc5274deb8abce9f30bad3d8c036a3f67f6fb063434652287",
      "english": "404f2774942d943eb43f4301fa17b6d112a0e9dc8bb51c532809e89426fa919b",
      "intakes": "0b860116e06413cdfb7b347aff645b5108a2a7fb5562896d5a5757c447c13fe2",
      "deadline": "d26a2e8e1a2270075289bbfc4f08e489bdc94ed1fab1103e66c88ac0a1e1552e",
      "delivery": "69fc3195a02d6068dc42b17dd5a0a611ac85d7c616f3fe92af5812199f8c4221",
      "duration": "6024ee269960efd92482f391eedc4e81d0952650b34452a0f3016f6a3e71df97"
    }
  },
  {
    "version": 71,
    "mapping_sha256": "27381b88e3ed0e73bc82ab8bf414c2b28e9a444be2c66cab0728f1982474c341",
    "band_detail": "per_band",
    "rules_sha": "280d4af9d0219896984e1f9cf9b52613d1b12c2425c34b3aba165df6c2ee10a8",
    "field_shas": {
      "fees": "b53deb8c76b1982cc5274deb8abce9f30bad3d8c036a3f67f6fb063434652287",
      "english": "d2cfd690d5ef3a6c516d6204b9ef482784f0d92be25b1e41e29c0f8a1e68605d",
      "intakes": "0b860116e06413cdfb7b347aff645b5108a2a7fb5562896d5a5757c447c13fe2",
      "deadline": "d26a2e8e1a2270075289bbfc4f08e489bdc94ed1fab1103e66c88ac0a1e1552e",
      "delivery": "69fc3195a02d6068dc42b17dd5a0a611ac85d7c616f3fe92af5812199f8c4221",
      "duration": "6024ee269960efd92482f391eedc4e81d0952650b34452a0f3016f6a3e71df97"
    }
  }
]
```

## Case registration (not qualification)
All 9 exact evidence IDs/hashes match the live evidence register and scope function returned true before/after; stored 7 positives (5 retained skill-completion, 1 unchanged, 1 first-fill) and 2 explicitly-empty direct-page controls through `security.mapping_qualify_case_set_v1`. These expected values come from prior independently corroborated source quotes and signed cards; independent acceptance of the new case run remains pending. Native case IDs are provider/version/module/evidence composite keys. Raw dual-bound 121095D, writer-refused 121289E, 121504C duration conflict, nursing incomplete 121502E and Academy unbound copies **not registered as positive/empty**. 119717H negative is own-page direct reader, not "no policy score"; 109279H audience refusal is not source absence. Existing historical jobs ca525e7a-4bd5-48ce-a824-5de94206ef0a and aeb526f9-1a15-494f-82c7-511005d8c387 are NOT a saved v71 job. Conflict control and 3 newest Academy scope/binding before single exact job. Manifest readback below:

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
    "role": "Proposed retained IELTS component completion; independently corroborated guide",
    "native_readback": {
      "evidence_id": "194164ef-9115-475c-8f2e-e2d8085eb737",
      "expected": {
        "overall": 7,
        "components": {
          "reading": 6.5,
          "writing": 6.5,
          "speaking": 6.5,
          "listening": 6.5
        },
        "minimum_band": 6.5
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "29c9eb7e74859b5bc6effff42ad8421be316d8f16c49f63b87c3b327d0dca425",
      "scope": true
    }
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
    "role": "Proposed retained IELTS component completion; independently corroborated guide",
    "native_readback": {
      "evidence_id": "23660dc4-e9ac-482f-831c-02bbd4fcecf6",
      "expected": {
        "overall": 6.5,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "minimum_band": 6
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "8f0a3e8dfaa3790a694b3a3b8cb5e58a3aaa19a23ed97eba1cf71682a46afa06",
      "scope": true
    }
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
    "role": "Proposed retained IELTS component completion; independently corroborated guide",
    "native_readback": {
      "evidence_id": "3236e749-325a-4887-acae-e936712f29f2",
      "expected": {
        "overall": 6.5,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "minimum_band": 6
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "48951029ee570fbb1c6762fd8964ccfb6d8409c715f550c3110a75426e0a0ec2",
      "scope": true
    }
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
    "role": "Proposed retained IELTS component completion; independently corroborated guide",
    "native_readback": {
      "evidence_id": "45a6a55d-0a4e-4a29-882c-6b47e4e7ec7d",
      "expected": {
        "overall": 7,
        "components": {
          "reading": 6.5,
          "writing": 6.5,
          "speaking": 6.5,
          "listening": 6.5
        },
        "minimum_band": 6.5
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "7220a480497751a96584e848331fa59bd4fee0c85b1be384e29386d37d8596c4",
      "scope": true
    }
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
    "role": "Proposed retained IELTS component completion; independently corroborated guide",
    "native_readback": {
      "evidence_id": "a9cd9eb4-8950-4a27-b10e-30515748951d",
      "expected": {
        "overall": 6.5,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "minimum_band": 6
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "19fd83655ea963d456a373a7f96492dd99c9abe2094b83fb6df28a9b4677b24d",
      "scope": true
    }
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
    "role": "Proposed unchanged control",
    "native_readback": {
      "evidence_id": "054cf77e-65a3-4ee1-9c45-fa4d1e49ca49",
      "expected": {
        "overall": 6.5,
        "components": {
          "reading": 6,
          "writing": 6,
          "speaking": 6,
          "listening": 6
        },
        "minimum_band": 6
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "6f16a5fd45d04c7f60c03248a320460c52a78b4223a7e5061278694d164359d1",
      "scope": true
    }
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
    "role": "Proposed first fill; typed not raw",
    "native_readback": {
      "evidence_id": "200bd7fc-f743-46f9-b1cd-26c1d16d92b4",
      "expected": {
        "overall": 5.5,
        "components": {
          "reading": 5,
          "writing": 5,
          "speaking": 5,
          "listening": 5
        },
        "minimum_band": 5
      },
      "must_be_empty": false,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "860647d6564a9e1886f13d2e559f586a6e0663a8fa20322f43eca05f4848c8b1",
      "scope": true
    }
  },
  {
    "code": "109279H",
    "evidence_id": "2936c2a9-aa28-4e76-a0d9-4f7fd3476fe9",
    "evidence_sha256": "cc09d0d73cb2f250c1887edffdb5bacfd29af8f3c94c3dd991d64dcca63191b4",
    "expected": {
      "must_be_empty": true
    },
    "role": "Proposed audience-refusal negative (latest own address separately reviewed); explicit null/no English proof",
    "native_readback": {
      "evidence_id": "2936c2a9-aa28-4e76-a0d9-4f7fd3476fe9",
      "expected": null,
      "must_be_empty": true,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "cc09d0d73cb2f250c1887edffdb5bacfd29af8f3c94c3dd991d64dcca63191b4",
      "scope": true
    }
  },
  {
    "code": "119717H",
    "evidence_id": "9091845f-c4f4-4567-8304-f44981ea46e1",
    "evidence_sha256": "df9f65aa598ffad497d6521920ee2d5289a2eab9c62e15b06362f2bfbb773e1c",
    "expected": {
      "must_be_empty": true
    },
    "role": "Proposed own-page negative, explicit null/no English proof; not a policy-general no-score finding",
    "native_readback": {
      "evidence_id": "9091845f-c4f4-4567-8304-f44981ea46e1",
      "expected": null,
      "must_be_empty": true,
      "mapping_module_sha256": "43f9e7b5f37aefb6fd16a97c1d03b7b8",
      "content_hash": "df9f65aa598ffad497d6521920ee2d5289a2eab9c62e15b06362f2bfbb773e1c",
      "scope": true
    }
  }
]
```

## Next action
Pilot #2784 remains open/unmerged at a62671f62b16130aab213dd1aa145922fafa4d12, S2-Build READY not LIVE. No reader job until LIVE, CSU 107739A first to S2-Acceptance. Then pre-switch #2773/#2729 actual table/whole-cell proof, saved v71 exact hash/field SHA job (including conflict, governed copy controls, and whole eligible cohort before activation), independent disposition, qualification only when all cases and signed proofs pass, then activate/Admit now and verify both consumers. No second engine request. Main lane/COORD to decide exact shared copy and suspended binding review; no direct write. Prior artifact daa489f9, existing 55 reason ledger unchanged. v70 superseded as proposed draft only; neither old version retired nor active pointers touched. 

Lesson: A module digest can exclude acceptance-rule overlays: v70 and v71 have the same English digest but different full mapping and English field SHA. Require the exact saved-version manifest SHA and English snapshot, never reuse an earlier case job by digest alone; require independent conflict and whole-cohort verification before switch-on.
