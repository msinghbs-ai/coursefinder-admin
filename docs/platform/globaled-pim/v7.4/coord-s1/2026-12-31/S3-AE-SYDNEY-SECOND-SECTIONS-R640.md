# Sydney AER · R640 · second sections C6 · draft 449
31 Dec 2026 · independent review requested; NOT activated.

Scope: provider Sydney only; global course requirements, never infer India or Nepal country-specific thresholds. Existing active heading 204 / fee 103 / footnote 104 unchanged; pending heading 426 / 074884B separate. Draft 449 is `aer.clause_second_sections`, base null. Native comparison: 370 bound registration/copy pairs, 366 distinct signed complete copies; 6 subject cuts and 7 portfolio cuts, all located full; 357 unaffected by either in the scoped test as sets (see individual counts). No capture, no writer, no approval. The following six primary ROW_VERIFIED, exact singleton/public international zero-row candidates are held until entire primary + secondary text independently accepted and switch confirmed: 008447D,079224J,082893A,110744M,116243F,116269G. 103483H/103484G have NO_ENTRY_CLAUSE first; 075521K wrong identity; 036736G/116270C/116271B/116272A nonpublic, existing rows retained. Do not admit second clause alone. R640: closed application dates alone do not bar entry; no new starts.

## Draft readback
```json
{
  "id": 449,
  "scope": "provider",
  "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
  "country_code": null,
  "field": "aer",
  "rule_key": "clause_second_sections",
  "value": [
    "subject_prerequisite:start_prefix=Applicants must have successfully completed one semester of study in chemistry",
    "subject_prerequisite:start=Prerequisites from 2026:",
    "subject_prerequisite:start=NESA prerequisite",
    "subject_prerequisite:start_prefix=Applicants for the Doctor of Physiotherapy course must have pre-existing knowledge",
    "subject_prerequisite:stop=3",
    "subject_prerequisite:stop=Assumed knowledge",
    "subject_prerequisite:stop=Inherent requirements",
    "subject_prerequisite:stop=English Language Requirements",
    "subject_prerequisite:words=chemistry",
    "subject_prerequisite:words=physiology",
    "subject_prerequisite:words=Band 5",
    "subject_prerequisite:words=prerequisite",
    "subject_prerequisite:max_lines=40",
    "portfolio_interview:start_prefix=All students who plan to undertake the Bachelor of Architecture and Environments (Honours) must submit an application",
    "portfolio_interview:start_prefix=Before submitting a course application you will need to secure an academic supervisor.",
    "portfolio_interview:stop=Steps to apply",
    "portfolio_interview:words=supervisor",
    "portfolio_interview:words=supervise",
    "portfolio_interview:max_lines=12"
  ],
  "base_value": null,
  "state": "draft",
  "reason": "S3-FieldConfig-AE R640 and S1-Acceptance 16:02/16:51 whole-condition HOLDs: native read-only 370 bound registration/copy pairs, subject cuts 6/370 and portfolio cuts 7/370, all CLAUSE_FOUND, 357 no second; 6 named current primary ROW_VERIFIED with exact public singleton international copies 008447D 079224J 082893A 110744M 116243F 116269G, must go only together with entire second signed text after independent review; 103483H/103484G NO_ENTRY_CLAUSE, 075521K identity failure, 4 retained nonpublic no rewrite. Preserve active 204 and pending 426, fee and footnote 103/104, no change outside AER.",
  "author": "lane:lane:S3-FieldConfig-AE",
  "reviewer": null,
  "review": null,
  "activation": null,
  "created_at": "2026-12-31 05:58:51.095076+00",
  "reviewed_at": null,
  "activated_at": null,
  "rolled_back_at": null
}
```
## Native SQL test
```sql
with k as materialized (select security.untether_entry_clause_keys_v1('68022bdf-43e8-44b3-ac14-e9eed9f71e83') keys), conf as materialized (select security.aer_heading_section_mapping_v1(keys->'aer.heading_sections') first, (select jsonb_agg('AUD='||x) from jsonb_array_elements_text(keys->'aer.clause_fee_line_patterns') x) fees,keys->'aer.clause_footnote_mark_patterns' footnote from k), s as (select kind,security.aer_heading_section_mapping_v1(cfg) cfg from jsonb_each('{"subject_prerequisite":["start_prefix=Applicants must have successfully completed one semester of study in chemistry","start=Prerequisites from 2026:","start=NESA prerequisite","start_prefix=Applicants for the Doctor of Physiotherapy course must have pre-existing knowledge","stop=3","stop=Assumed knowledge","stop=Inherent requirements","stop=English Language Requirements","kind:prior_qualification=chemistry","kind:prior_qualification=physiology","kind:prior_qualification=Band 5","kind:prior_qualification=prerequisite","audience=all","max_lines=40"],"portfolio_interview":["start_prefix=All students who plan to undertake the Bachelor of Architecture and Environments (Honours) must submit an application","start_prefix=Before submitting a course application you will need to secure an academic supervisor.","stop=Steps to apply","kind:prior_qualification=supervisor","kind:prior_qualification=supervise","audience=all","max_lines=12"]}'::jsonb) x(kind,cfg)),
b as materialized (select c.course_code,c.id, cp.evidence_id,e.content_hash,e.source_url,r.job_id,r.reader_build,r.output from catalogue.courses c join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound' join pipeline.evidence_artifacts e on e.id=cp.evidence_id join lateral (select r.* from pipeline.reader_job_results r where r.evidence_id=e.id and r.route='page_text_v1' and r.status='ok' and r.evidence_sha256=e.content_hash and security.page_text_complete_v1(e.id,e.content_hash) order by r.recorded_at desc limit 1) r on true where c.provider_id='68022bdf-43e8-44b3-ac14-e9eed9f71e83' and c.lifecycle_status='active'), 
o as materialized (select b.course_code,b.id,b.evidence_id,b.content_hash,b.job_id,b.reader_build,s.kind,security.entry_second_block_v1(b.output->>'text',conf.first,s.cfg) cut,conf.fees,conf.footnote,s.cfg from b cross join conf cross join s),
z as materialized(select course_code,id,evidence_id,content_hash,job_id,reader_build,kind,cut,case when cut->>'state'='cut' then security.entry_clause_locate_v1(cut->>'text','[]'::jsonb,'[]'::jsonb,cfg,fees,footnote) end loc from o)
select kind,count(*) n,jsonb_object_agg(state,cnt) states,(select jsonb_agg(to_jsonb(z2) order by course_code) from z z2 where z2.kind=t.kind and z2.cut->>'state' <> 'absent') changes from (select kind,cut->>'state' state,count(*) cnt from z group by 1,2) t group by kind
```
## Scope
```json
[
  {
    "course_code": "008447D",
    "id": "5cfd777f-7c07-4150-8d7d-8cb1e0ce0298",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-music-music-education.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "5cfd777f-7c07-4150-8d7d-8cb1e0ce0298"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "036736G",
    "id": "fe414bad-9320-4039-9e9a-af75a999b5a8",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-arts-honours.html",
    "publication_status": "unpublished",
    "public": false,
    "identities": [
      "fe414bad-9320-4039-9e9a-af75a999b5a8"
    ],
    "adverse": null,
    "intl": true,
    "retained": 2
  },
  {
    "course_code": "075521K",
    "id": "455b30da-41ce-4233-8547-29f6bdf6643f",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-international-studies-honours.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": null,
    "adverse": null,
    "intl": false,
    "retained": 0
  },
  {
    "course_code": "079224J",
    "id": "7f1865ab-14b7-43af-b9be-865f4fb5cb2b",
    "course_url": "https://www.sydney.edu.au/courses/courses/pc/doctor-of-veterinary-medicine.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "7f1865ab-14b7-43af-b9be-865f4fb5cb2b"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "082893A",
    "id": "4502e1d0-fe2a-4af2-988e-ab602cd23a2b",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-architecture-and-environments-honours.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "4502e1d0-fe2a-4af2-988e-ab602cd23a2b"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "103483H",
    "id": "e9437905-932f-4fe7-8767-40b4708f8003",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-education-health-and-physical-education0.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "e9437905-932f-4fe7-8767-40b4708f8003"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "103484G",
    "id": "1c6e350a-017f-488c-8cb5-3cf6cddce370",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-education-primary0.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "1c6e350a-017f-488c-8cb5-3cf6cddce370"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "110744M",
    "id": "bd80f0f9-53a5-4273-a01b-5872e8aa4a10",
    "course_url": "https://www.sydney.edu.au/courses/courses/pc/doctor-of-physiotherapy.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "bd80f0f9-53a5-4273-a01b-5872e8aa4a10"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "116243F",
    "id": "29e1881a-cdc3-40ac-938a-2077d77a2fac",
    "course_url": "https://www.sydney.edu.au/courses/courses/pc/master-of-pharmacy0.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "29e1881a-cdc3-40ac-938a-2077d77a2fac"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "116269G",
    "id": "c798a56e-ce48-453d-96a8-152db43fc2fa",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-international-studies-honours.html",
    "publication_status": "unpublished",
    "public": true,
    "identities": [
      "c798a56e-ce48-453d-96a8-152db43fc2fa"
    ],
    "adverse": null,
    "intl": true,
    "retained": 0
  },
  {
    "course_code": "116270C",
    "id": "2fa993c1-6fb2-4fc8-8470-f172b8127847",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-politics-philosophy-and-economics-honours.html",
    "publication_status": "unpublished",
    "public": false,
    "identities": [
      "2fa993c1-6fb2-4fc8-8470-f172b8127847"
    ],
    "adverse": null,
    "intl": true,
    "retained": 2
  },
  {
    "course_code": "116271B",
    "id": "915cbcfe-3842-4169-8e82-4cc883dbc6c5",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-media-and-communications-honours.html",
    "publication_status": "unpublished",
    "public": false,
    "identities": [
      "915cbcfe-3842-4169-8e82-4cc883dbc6c5"
    ],
    "adverse": null,
    "intl": true,
    "retained": 2
  },
  {
    "course_code": "116272A",
    "id": "ad23c525-9c5a-4006-a424-1769a02d6a67",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-languages-honours.html",
    "publication_status": "unpublished",
    "public": false,
    "identities": [
      "ad23c525-9c5a-4006-a424-1769a02d6a67"
    ],
    "adverse": null,
    "intl": true,
    "retained": 3
  }
]
```
## All changed cuts and provenance
```json
[
  {
    "kind": "portfolio_interview",
    "n": 2,
    "states": {
      "cut": 7,
      "absent": 363
    },
    "changes": [
      {
        "id": "fe414bad-9320-4039-9e9a-af75a999b5a8",
        "cut": {
          "at": 9267,
          "text": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Arts (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Arts, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 1,
          "clause": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Arts (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Arts, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 672,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "863a1072-5e51-44ed-bec0-973f21ba9859",
        "course_code": "036736G",
        "evidence_id": "029d74ec-e2c0-475a-8465-6b90dae1f2a9",
        "content_hash": "96b66e64002ee481e7ee055b4775df213ddfd2d830beb0e06b3ad8ef878ca592",
        "reader_build": "938882a64e28"
      },
      {
        "id": "455b30da-41ce-4233-8547-29f6bdf6643f",
        "cut": {
          "at": 5767,
          "text": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of International Studies (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of International Studies, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 1,
          "clause": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of International Studies (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of International Studies, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 706,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
        "course_code": "075521K",
        "evidence_id": "97bef8ac-c28e-424d-853d-fd0eb3881bfb",
        "content_hash": "d7681acda714cb75eb7651e8a17031211ad53346ccb393717c4cc496dc7aa11e",
        "reader_build": "8a2ea87ea80b"
      },
      {
        "id": "4502e1d0-fe2a-4af2-988e-ab602cd23a2b",
        "cut": {
          "at": 8862,
          "text": "All students who plan to undertake the Bachelor of Architecture and Environments (Honours) must submit an application to the University. Before making their application a prospective honours student must develop a dissertation topic and receive confirmation from an appropriate member of full-time or fractional academic or research staff that they are willing to supervise them. It is also possible to have an associate supervisor where a student’s research topic extends beyond the immediate expertise of their primary supervisor.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Architecture and Environments, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 3,
          "start": 1,
          "clause": "All students who plan to undertake the Bachelor of Architecture and Environments (Honours) must submit an application to the University. Before making their application a prospective honours student must develop a dissertation topic and receive confirmation from an appropriate member of full-time or fractional academic or research staff that they are willing to supervise them. It is also possible to have an associate supervisor where a student’s research topic extends beyond the immediate expertise of their primary supervisor.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Architecture and Environments, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 1031,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
        "course_code": "082893A",
        "evidence_id": "7746e0db-a429-4df8-a606-dded2d07c12b",
        "content_hash": "36ddac0294ed7e0f6991421a12303a2334e8dda3272649acd12c5d78e2331d12",
        "reader_build": "c769bd8e2940"
      },
      {
        "id": "c798a56e-ce48-453d-96a8-152db43fc2fa",
        "cut": {
          "at": 7424,
          "text": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of International Studies (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of International Studies, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 1,
          "clause": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of International Studies (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of International Studies, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 706,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
        "course_code": "116269G",
        "evidence_id": "7487f09f-7ed4-4d92-9421-8a1a3ccf3c76",
        "content_hash": "349190ddb875280a2def25b84f221c3fe3c86ec0e76d227c92ea8ddf098f96cd",
        "reader_build": "c769bd8e2940"
      },
      {
        "id": "2fa993c1-6fb2-4fc8-8470-f172b8127847",
        "cut": {
          "at": 6851,
          "text": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Politics, Philosophy, and Economics (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Politics, Philosophy, and Economics, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 1,
          "clause": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Politics, Philosophy, and Economics (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Politics, Philosophy, and Economics, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 734,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "863a1072-5e51-44ed-bec0-973f21ba9859",
        "course_code": "116270C",
        "evidence_id": "05a80d2b-e349-454a-849a-3d50eecab055",
        "content_hash": "aa5895852ddad0ed39f3fe9c37d80a4b765eb82a7f4458dd0323c79a6ae40393",
        "reader_build": "938882a64e28"
      },
      {
        "id": "915cbcfe-3842-4169-8e82-4cc883dbc6c5",
        "cut": {
          "at": 7192,
          "text": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Media and Communications (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Media and Communications, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 1,
          "clause": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Media and Communications (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Media and Communications, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 712,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "863a1072-5e51-44ed-bec0-973f21ba9859",
        "course_code": "116271B",
        "evidence_id": "46e3a8c0-41eb-4c55-b31b-12ba54d74326",
        "content_hash": "9f55a264d1ffd6421d016b087ccfaed3d765be8a6d28e7c66eb0100933a51c4a",
        "reader_build": "938882a64e28"
      },
      {
        "id": "ad23c525-9c5a-4006-a424-1769a02d6a67",
        "cut": {
          "at": 6492,
          "text": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Languages (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Languages, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.\nSteps to apply",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 1,
          "clause": "Before submitting a course application you will need to secure an academic supervisor.\nAll students who plan to undertake the Bachelor of Languages (Honours) must submit an application to the University.\nStudents are encouraged to commence the application process in their final year of the Bachelor of Languages, or equivalent degree at another institution.\nA guide to the application process is found below, more detailed and faculty-specific information on the application process for current University of Sydney students can be found by visiting Applying for honours and for students studying a comparable degree at another institution visit How to apply for an honours degree.",
          "length": 682,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "portfolio_interview",
        "job_id": "863a1072-5e51-44ed-bec0-973f21ba9859",
        "course_code": "116272A",
        "evidence_id": "dc79d4f5-6d53-4b26-b09f-80c35c07b6f5",
        "content_hash": "fa7da60e830d094c03699a57f8bf51f42f923e4aa930a7de66c58115527bd5bf",
        "reader_build": "938882a64e28"
      }
    ]
  },
  {
    "kind": "subject_prerequisite",
    "n": 2,
    "states": {
      "cut": 6,
      "absent": 364
    },
    "changes": [
      {
        "id": "5cfd777f-7c07-4150-8d7d-8cb1e0ce0298",
        "cut": {
          "at": 8961,
          "text": "NESA prerequisite\nThe NSW Education Standards Authority (NESA) requires you to obtain a Band 5 in three HSC subjects (or equivalent) one of which must be English (either English Standard, English Advanced or English EAL/D).\nIf you have non-Australian high school qualifications, the University will assess whether you have achieved an equivalent standard through your high school studies.\n3",
          "state": "cut"
        },
        "loc": {
          "lines": 2,
          "start": 19,
          "clause": "The NSW Education Standards Authority (NESA) requires you to obtain a Band 5 in three HSC subjects (or equivalent) one of which must be English (either English Standard, English Advanced or English EAL/D).\nIf you have non-Australian high school qualifications, the University will assess whether you have achieved an equivalent standard through your high school studies.",
          "length": 370,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "subject_prerequisite",
        "job_id": "b30f4165-8888-49b3-ac67-4961a69aea7f",
        "course_code": "008447D",
        "evidence_id": "1f62edf1-a599-4cf4-a2ec-65c7bb3d86f8",
        "content_hash": "aad83c247a9ca2e984c4ddb03df568b42cd693e0dc41e4c5d9694f68c8bb9c70",
        "reader_build": "c32e03af1086"
      },
      {
        "id": "7f1865ab-14b7-43af-b9be-865f4fb5cb2b",
        "cut": {
          "at": 9354,
          "text": "Applicants must have successfully completed one semester of study in chemistry, biology and biochemistry at bachelor's degree level to be eligible for entry.\nStudents seeking advice on eligibility of units should make an assessment based on the information for the University of Sydney units provided.\nPlease note that the University Admissions Team cannot assess pre-requisites prior to application.\nDVM Pre-requisite requirement University of Sydney Unit that meets this requirement\nChemistry CHEM1011: Fundamentals of Chemistry 1A or CHEM1012: Fundamentals of Chemistry 1B\nBiology BIOL1006: Life and Evolution and/or BIOL1007: From Molecules to Ecosystems\nBiochemistry AVBS2005: Animal Energetics and Homeostasis or BCMB2001: Biochemistry and Molecular Biology or BCMB2002: Proteins in Cells\nFor more information visit the Handbooks website .\nWhat documentation about prerequisites is required?\nAs part of your application, you must submit an official academic transcript and a detailed outline for each of the units of study you have completed in fulfilment of the pre-requisite requirements. This documentation must be submitted with your online application, or your application will not be assessed.\nThe unit of study outlines should come from an official publication of the Provider University, such as the Faculty Handbook . The outline and transcript together must demonstrate that each unit you have completed in fulfilment of the pre-requisites is equivalent to 6 credit points at the University of Sydney and in the correct subject area.\nThe outline must provide sufficient information for the University Admissions Team panel to determine whether you have covered the essential prerequisite material. In general, a one paragraph unit of study overview will not be sufficient.\nWhat units of study will be accepted as prerequisites?\nThe University Admissions Team will consider as prerequisites any bachelor degree level units of study, provided the documentation submitted demonstrates that each unit/s is in the required subject area and is equivalent to 6 credit points at the University of Sydney. It is the student’s responsibility to identify and rectify any specific gaps in knowledge or understanding.\nStudents should note that there need not be a one-to-one correlation between units previously completed and the prerequisite subject. For example, two smaller units of biochemistry that together are equivalent to the 6 credit point prerequisite will be considered.\n3",
          "state": "cut"
        },
        "loc": {
          "lines": 15,
          "start": 1,
          "clause": "Applicants must have successfully completed one semester of study in chemistry, biology and biochemistry at bachelor's degree level to be eligible for entry.\nStudents seeking advice on eligibility of units should make an assessment based on the information for the University of Sydney units provided.\nPlease note that the University Admissions Team cannot assess pre-requisites prior to application.\nDVM Pre-requisite requirement University of Sydney Unit that meets this requirement\nChemistry CHEM1011: Fundamentals of Chemistry 1A or CHEM1012: Fundamentals of Chemistry 1B\nBiology BIOL1006: Life and Evolution and/or BIOL1007: From Molecules to Ecosystems\nBiochemistry AVBS2005: Animal Energetics and Homeostasis or BCMB2001: Biochemistry and Molecular Biology or BCMB2002: Proteins in Cells\nFor more information visit the Handbooks website .\nWhat documentation about prerequisites is required?\nAs part of your application, you must submit an official academic transcript and a detailed outline for each of the units of study you have completed in fulfilment of the pre-requisite requirements. This documentation must be submitted with your online application, or your application will not be assessed.\nThe unit of study outlines should come from an official publication of the Provider University, such as the Faculty Handbook . The outline and transcript together must demonstrate that each unit you have completed in fulfilment of the pre-requisites is equivalent to 6 credit points at the University of Sydney and in the correct subject area.\nThe outline must provide sufficient information for the University Admissions Team panel to determine whether you have covered the essential prerequisite material. In general, a one paragraph unit of study overview will not be sufficient.\nWhat units of study will be accepted as prerequisites?\nThe University Admissions Team will consider as prerequisites any bachelor degree level units of study, provided the documentation submitted demonstrates that each unit/s is in the required subject area and is equivalent to 6 credit points at the University of Sydney. It is the student’s responsibility to identify and rectify any specific gaps in knowledge or understanding.\nStudents should note that there need not be a one-to-one correlation between units previously completed and the prerequisite subject. For example, two smaller units of biochemistry that together are equivalent to the 6 credit point prerequisite will be considered.",
          "length": 2485,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "subject_prerequisite",
        "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
        "course_code": "079224J",
        "evidence_id": "01df1031-7af2-4e9a-a109-77a7224838bd",
        "content_hash": "6b028d567404825df92d708285bc24e81e81d85ab6a991eadf48a14b41b59cd9",
        "reader_build": "c769bd8e2940"
      },
      {
        "id": "e9437905-932f-4fe7-8767-40b4708f8003",
        "cut": {
          "at": 7961,
          "text": "NESA prerequisite\nThe NSW Education Standards Authority (NESA) requires you to obtain a Band 5 in three HSC subjects (or equivalent) one of which must be English (either English Standard, English Advanced or English EAL/D).\nIf you have non-Australian high school qualifications, the University will assess whether you have achieved an equivalent standard through your high school studies.\n3",
          "state": "cut"
        },
        "loc": {
          "lines": 2,
          "start": 19,
          "clause": "The NSW Education Standards Authority (NESA) requires you to obtain a Band 5 in three HSC subjects (or equivalent) one of which must be English (either English Standard, English Advanced or English EAL/D).\nIf you have non-Australian high school qualifications, the University will assess whether you have achieved an equivalent standard through your high school studies.",
          "length": 370,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "subject_prerequisite",
        "job_id": "1148a00d-2e52-4111-b5bb-ce0f1cc29e4e",
        "course_code": "103483H",
        "evidence_id": "96401587-e0da-4684-99ce-8732514bc184",
        "content_hash": "60630fa39002ba7d8bb9fe105065c46116b324b0e9c28311903d02feebab3c9e",
        "reader_build": "ab625ae58695"
      },
      {
        "id": "1c6e350a-017f-488c-8cb5-3cf6cddce370",
        "cut": {
          "at": 8255,
          "text": "NESA prerequisite\nThe NSW Education Standards Authority (NESA) requires you to obtain:\nBand 5 in three HSC subjects (or equivalent) one of which must be English (either English Standard, English Advanced or English EAL/D) and\nBand 4 in Mathematics Standard (or equivalent) or higher.\nIf you have non-Australian high school qualifications, the University will assess whether you have achieved an equivalent standard through your high school studies.\n3",
          "state": "cut"
        },
        "loc": {
          "lines": 4,
          "start": 19,
          "clause": "The NSW Education Standards Authority (NESA) requires you to obtain:\nBand 5 in three HSC subjects (or equivalent) one of which must be English (either English Standard, English Advanced or English EAL/D) and\nBand 4 in Mathematics Standard (or equivalent) or higher.\nIf you have non-Australian high school qualifications, the University will assess whether you have achieved an equivalent standard through your high school studies.",
          "length": 430,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "subject_prerequisite",
        "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
        "course_code": "103484G",
        "evidence_id": "f977b0d4-c30f-4378-a553-9e50eba253f6",
        "content_hash": "9cbdaa72f3f20d7cc2e63c699ba681b528bfbfea8975ea3d4dc4badc0d0fc2e1",
        "reader_build": "c769bd8e2940"
      },
      {
        "id": "bd80f0f9-53a5-4273-a01b-5872e8aa4a10",
        "cut": {
          "at": 8791,
          "text": "Applicants for the Doctor of Physiotherapy course must have pre-existing knowledge in two essential areas, Human Anatomy and Human Physiology.\nApplicants will need to refer to the document below that list the requirements in detail.\nApplicant coversheet for Assumed Knowledge.\n3",
          "state": "cut"
        },
        "loc": {
          "lines": 3,
          "start": 1,
          "clause": "Applicants for the Doctor of Physiotherapy course must have pre-existing knowledge in two essential areas, Human Anatomy and Human Physiology.\nApplicants will need to refer to the document below that list the requirements in detail.\nApplicant coversheet for Assumed Knowledge.",
          "length": 276,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "subject_prerequisite",
        "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
        "course_code": "110744M",
        "evidence_id": "c6481e19-b6f0-4995-99d9-6b974e73f7c6",
        "content_hash": "a71d4ad278b8041f7e1611104978efe0bd16d75a51fbfa9b61a0a8b0ffc7a28a",
        "reader_build": "c769bd8e2940"
      },
      {
        "id": "29e1881a-cdc3-40ac-938a-2077d77a2fac",
        "cut": {
          "at": 8723,
          "text": "Prerequisites from 2026:\nChemistry (12cp)\nBiochemistry (6cp)\nPharmacology (Foundational) (6cp)\nPhysiology (6cp)\nMathematics (6cp)\nAll prerequisite subjects must have been completed in the last ten years. Students can enrol in the program with 12 credit points of prerequisite subjects outstanding as long as these subjects are completed by the end of the first year of the Master of Pharmacy program.\nAll applicants are also required to submit a supplementary form as part of their application.\nSupplementary form\nWhen completing the form, please list all associated subjects you have completed (or you are enrolled to complete) at a University level within the last 10 years that you believe may be related to the pre-requisite requirements. Assessment on pre-requisite knowledge will be based on the subjects you have listed on this form. You must nominate at least 36 credit points of pre-requisites before your form can be assessed.\n3",
          "state": "cut"
        },
        "loc": {
          "lines": 9,
          "start": 26,
          "clause": "Chemistry (12cp)\nBiochemistry (6cp)\nPharmacology (Foundational) (6cp)\nPhysiology (6cp)\nMathematics (6cp)\nAll prerequisite subjects must have been completed in the last ten years. Students can enrol in the program with 12 credit points of prerequisite subjects outstanding as long as these subjects are completed by the end of the first year of the Master of Pharmacy program.\nAll applicants are also required to submit a supplementary form as part of their application.\nSupplementary form\nWhen completing the form, please list all associated subjects you have completed (or you are enrolled to complete) at a University level within the last 10 years that you believe may be related to the pre-requisite requirements. Assessment on pre-requisite knowledge will be based on the subjects you have listed on this form. You must nominate at least 36 credit points of pre-requisites before your form can be assessed.",
          "length": 911,
          "reason": "CLAUSE_FOUND",
          "starts": 1,
          "closed_by": "stop",
          "start_line": 1
        },
        "kind": "subject_prerequisite",
        "job_id": "36082048-5b7a-4ddd-b068-466f662779cc",
        "course_code": "116243F",
        "evidence_id": "e2bb9979-74f5-4631-bda9-4b0f755f633a",
        "content_hash": "c4439e732d094ed52ea94ece6c6fd3db81002ecdc2f91c26d8156da0f87f0d92",
        "reader_build": "8932310b5ecc"
      }
    ]
  }
]
```
## Primary proof and eligibility
```json
[
  {
    "course_id": "1c6e350a-017f-488c-8cb5-3cf6cddce370",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "f977b0d4-c30f-4378-a553-9e50eba253f6",
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-education-primary0.html",
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "NO_ENTRY_CLAUSE",
    "detail": {
      "lines": 0,
      "copies": [
        {
          "bound": true,
          "reason": "NO_ENTRY_CLAUSE",
          "stands": "silent",
          "evidence_id": "f977b0d4-c30f-4378-a553-9e50eba253f6"
        },
        {
          "bound": false,
          "reason": "NOT_PUBLIC_STORED_EVIDENCE",
          "stands": "silent",
          "evidence_id": "f976d807-ba02-4da1-848a-fca0019c0a1e"
        }
      ],
      "reason": "NO_ENTRY_CLAUSE",
      "starts": 1,
      "closed_by": "stop"
    }
  },
  {
    "course_id": "29e1881a-cdc3-40ac-938a-2077d77a2fac",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "e2bb9979-74f5-4631-bda9-4b0f755f633a",
    "job_id": "36082048-5b7a-4ddd-b068-466f662779cc",
    "url": "https://www.sydney.edu.au/courses/courses/pc/master-of-pharmacy0.html",
    "start_at": 7321,
    "clause_length": 1326,
    "clause": "Admission requirements from 2026:\nTo be eligible to apply for the Master of Pharmacy applicants will need to fulfill the following criteria:\nA bachelor's degree from an Australian institution or equivalent\nA minimum Grade Point Average (GPA), currently 5.0 over 7.0 (equivalent to 65% at USYD), or Graduate Australian Medical Admissions Test (GAMSAT), currently 55 with 50 in each section, or Medical College Admission Test (MCAT), currently 8 (previous test version) / 500 (new test version).\n36 credit points, or equivalent, in five prerequisite subjects at university level (see below)\nEnglish language proficiency of IELTS 7.0 overall with 6.5 in each band (if relevant)\nAdmission pathway\nCourse transfers from current Master of Pharmacy programs across Australia will be considered. Subject exemptions are assessed on a case-by-case basis.\nInternational pharmacy graduates with registration from outside of Australia are accepted provided pharmacy registration has been within the last ten years. It is not a requirement to have a GPA, MCAT or GAMSAT for this application.\nApplicants with relevant professional experience (eg pharmaceutical industry or related research area) within the last ten years will be considered on a case-by-case basis. It is not a requirement to have a GPA, MCAT or GAMSAT for this application.",
    "reason": "ROW_VERIFIED",
    "detail": {
      "lines": 10,
      "start": 7321,
      "copies": [
        {
          "bound": true,
          "reason": "CLAUSE_FOUND",
          "stands": "proven",
          "evidence_id": "e2bb9979-74f5-4631-bda9-4b0f755f633a"
        },
        {
          "bound": false,
          "reason": "NOT_PUBLIC_STORED_EVIDENCE",
          "stands": "silent",
          "evidence_id": "fba1cfb9-6186-445b-a2d9-03037c5ff492"
        }
      ],
      "length": 1326,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 110
    }
  },
  {
    "course_id": "2fa993c1-6fb2-4fc8-8470-f172b8127847",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": null,
    "job_id": null,
    "url": null,
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "ENTRY_ALREADY_LIVE",
    "detail": null
  },
  {
    "course_id": "4502e1d0-fe2a-4af2-988e-ab602cd23a2b",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "7746e0db-a429-4df8-a606-dded2d07c12b",
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-architecture-and-environments-honours.html",
    "start_at": 7167,
    "clause_length": 604,
    "clause": "To qualify to enrol in the Bachelor of Architecture and Environments (Honours) candidates should have qualified for the award of the Bachelor of Architecture and Environments pass degree, or a similarn equivalent degree from another university that is acceptable to the University, and be a graduate of not more than four years standing. Candidates should have a weighted average mark of at least 70. for the pass degree. Applicants may also need to satisfy other criteria set by the School of Architecture Design and Planning. Admission is competitive, meeting this criteria is not a guarantee of entry.",
    "reason": "ROW_VERIFIED",
    "detail": {
      "lines": 1,
      "start": 7167,
      "length": 604,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 108
    }
  },
  {
    "course_id": "455b30da-41ce-4233-8547-29f6bdf6643f",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "97bef8ac-c28e-424d-853d-fd0eb3881bfb",
    "job_id": "d495f361-63aa-4e10-9038-1edca1cc532f",
    "url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-international-studies-honours.html",
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "IDENTITY_NOT_THIS_COURSE",
    "detail": {
      "n": 0,
      "this": null
    }
  },
  {
    "course_id": "5cfd777f-7c07-4150-8d7d-8cb1e0ce0298",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "1f62edf1-a599-4cf4-a2ec-65c7bb3d86f8",
    "job_id": "b30f4165-8888-49b3-ac67-4961a69aea7f",
    "url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-music-music-education.html",
    "start_at": 7674,
    "clause_length": 603,
    "clause": "Secondary or tertiary qualification\nA secondary education qualification such as the NSW Higher School Certificate (including national and international equivalents), OR approved higher education study, including approved preparation courses.\nAlternatively, applicants may be granted admission on the basis of:\nhaving successfully undertaken tertiary studies in music at or above Diploma level to the equivalent of at least one year of study.\nSee recognised qualifications\nAudition\nThis course requires you to pass the audition requirement. Please read the audition application information further below.",
    "reason": "ROW_VERIFIED",
    "detail": {
      "lines": 7,
      "start": 7674,
      "length": 603,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 118
    }
  },
  {
    "course_id": "7f1865ab-14b7-43af-b9be-865f4fb5cb2b",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "01df1031-7af2-4e9a-a109-77a7224838bd",
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "url": "https://www.sydney.edu.au/courses/courses/pc/doctor-of-veterinary-medicine.html",
    "start_at": 8051,
    "clause_length": 1227,
    "clause": "Admission to this course is based on the following criteria:\nGrade Point Average (GPA) from a completed Bachelor's degree, minimum credit (65) average required*\nSuccessful completion of prerequisite units (see below)\nSubmit the Doctor of Veterinary Medicine Admission Statement\nA minimum of 30 days of relevant work experience and animal handling experience within the last five years, using the prescribed form\nCompletion of both Situational Judgement Tests Kira Talent and Acuity Casper, is required. For Acuity Casper test, no later than 22 August 2026 for DOMESTIC students and 13 September 2026 for INTERNATIONAL students . For Kira Talent, no later than 29 July 2026 for BOTH DOMESTIC and INTERNATIONAL students . More information about the Situational Judgement Tests Kira Talent and Acuity Casper can be located below.\n*These are the minimum admission requirements for the DVM. As entry to this course is highly competitive, students who meet the minimum requirements are then ranked according to academic performance, admission statement and both situational judgement test results.\nFor more information read the Doctor of Veterinary Medicine Admission Guide and the Doctor of Veterinary Medicine Admission Statement .",
    "reason": "ROW_VERIFIED",
    "detail": {
      "lines": 8,
      "start": 8051,
      "length": 1227,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 121
    }
  },
  {
    "course_id": "915cbcfe-3842-4169-8e82-4cc883dbc6c5",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": null,
    "job_id": null,
    "url": null,
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "ENTRY_ALREADY_LIVE",
    "detail": null
  },
  {
    "course_id": "ad23c525-9c5a-4006-a424-1769a02d6a67",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": null,
    "job_id": null,
    "url": null,
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "ENTRY_ALREADY_LIVE",
    "detail": null
  },
  {
    "course_id": "bd80f0f9-53a5-4273-a01b-5872e8aa4a10",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "c6481e19-b6f0-4995-99d9-6b974e73f7c6",
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "url": "https://www.sydney.edu.au/courses/courses/pc/doctor-of-physiotherapy.html",
    "start_at": 7834,
    "clause_length": 841,
    "clause": "To be eligible to apply you will need to fulfill the following criteria;\nA bachelor's degree, master's degree, or a PhD from an Australian institution or equivalent, completed before 1 January of the year in which the applicant intends to commence the Doctor of Physiotherapy.\nAcademic performance in an eligible degree - the standard requirement to be eligible to apply is a minimum average mark of 65 or equivalent. Rural applicants as well as Aboriginal and Torres Strait Islander applicants must have a minimum average mark of 60 or equivalent.\nFor domestic applicants, the Indigenous Facilitated Entry Scheme and the Rural Applicants Facilitated Entry Scheme are available for eligible applicants. Please refer to the Doctor of Physiotherapy Special Admission Pathways Guide for definitions and information on facilitated entry schemes.",
    "reason": "ROW_VERIFIED",
    "detail": {
      "lines": 4,
      "start": 7834,
      "length": 841,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 128
    }
  },
  {
    "course_id": "c798a56e-ce48-453d-96a8-152db43fc2fa",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "7487f09f-7ed4-4d92-9421-8a1a3ccf3c76",
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-international-studies-honours.html",
    "start_at": 6008,
    "clause_length": 325,
    "clause": "Admission to the Bachelor of International Studies (Honours) requires:\na Bachelor of International Studies (or equivalent) from the University of Sydney with a minimum weighted average mark of 70, or equivalent qualification from another institution which includes the equivalent of 24 credit points of modern language study.",
    "reason": "ROW_VERIFIED",
    "detail": {
      "lines": 2,
      "start": 6008,
      "length": 325,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 107
    }
  },
  {
    "course_id": "e9437905-932f-4fe7-8767-40b4708f8003",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": "96401587-e0da-4684-99ce-8732514bc184",
    "job_id": "1148a00d-2e52-4111-b5bb-ce0f1cc29e4e",
    "url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-education-health-and-physical-education0.html",
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "NO_ENTRY_CLAUSE",
    "detail": {
      "lines": 0,
      "copies": [
        {
          "bound": true,
          "reason": "NO_ENTRY_CLAUSE",
          "stands": "silent",
          "evidence_id": "96401587-e0da-4684-99ce-8732514bc184"
        },
        {
          "bound": false,
          "reason": "NOT_PUBLIC_STORED_EVIDENCE",
          "stands": "silent",
          "evidence_id": "52361898-2bc6-40b5-a2f3-66593b166a8d"
        }
      ],
      "reason": "NO_ENTRY_CLAUSE",
      "starts": 1,
      "closed_by": "stop"
    }
  },
  {
    "course_id": "fe414bad-9320-4039-9e9a-af75a999b5a8",
    "provider_id": "68022bdf-43e8-44b3-ac14-e9eed9f71e83",
    "evidence_id": null,
    "job_id": null,
    "url": null,
    "start_at": null,
    "clause_length": null,
    "clause": null,
    "reason": "ENTRY_ALREADY_LIVE",
    "detail": null
  }
]
```
## Remaining holds
075522J historical only; 039859E trailing numbered boundary needs short native comparison; 074884B and 426 independently pending. For 110744M confirm linked cover-sheet and wording; no invented prerequisite or country rank. Request exact independent verdict from S1-Acceptance followed by COORD switch (only if PASS); S1-UniAdmit signed reread and atomic whole-condition receipt check only then.

## 17:02 AEDT follow-up: heading boundary (test only)
Cumulative 426 plus `stop=2` native comparator on same 370/366 scope: 366 identical, four changed. 039859E loses only trailing standalone number 2 (786→784, full five lines); 075522J similarly 898→896 but remains historical HOLD, no admission. Original 426 gains unchanged 083646G offering/link HOLD and 107857F retained nonpublic. No replacement draft and no switch, pending independent review of cumulative amendment.
```sql
with k as materialized (select security.untether_entry_clause_keys_v1('68022bdf-43e8-44b3-ac14-e9eed9f71e83') keys), conf as materialized (select security.aer_heading_section_mapping_v1(keys->'aer.heading_sections') old, security.aer_heading_section_mapping_v1((keys->'aer.heading_sections')||'["kind:prior_qualification=completion of the requirements for the Master of Science in Medicine","stop=2"]'::jsonb) new, (select jsonb_agg('AUD='||x) from jsonb_array_elements_text(keys->'aer.clause_fee_line_patterns') x) fees,keys->'aer.clause_footnote_mark_patterns' footnote from k),
b as materialized (select c.course_code,c.id, cp.evidence_id,e.content_hash,e.source_url,r.job_id,r.reader_build,r.output from catalogue.courses c join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound' join pipeline.evidence_artifacts e on e.id=cp.evidence_id join lateral (select r.* from pipeline.reader_job_results r where r.evidence_id=e.id and r.route='page_text_v1' and r.status='ok' and r.evidence_sha256=e.content_hash and security.page_text_complete_v1(e.id,e.content_hash) order by r.recorded_at desc limit 1) r on true where c.provider_id='68022bdf-43e8-44b3-ac14-e9eed9f71e83' and c.lifecycle_status='active'),
o as materialized (select b.course_code,b.id,b.evidence_id,b.content_hash,b.job_id,b.reader_build,security.entry_clause_locate_v1(b.output->>'text',b.output->'headings',b.output->'links',conf.old,conf.fees,conf.footnote) old,security.entry_clause_locate_v1(b.output->>'text',b.output->'headings',b.output->'links',conf.new,conf.fees,conf.footnote) new from b cross join conf)
select count(*) n,count(distinct evidence_id) copies,count(*) filter(where old=new) unchanged,count(*) filter(where old is distinct from new) changed, (select jsonb_object_agg(reason,n) from (select old->>'reason' reason,count(*) n from o group by 1) t) reasons, jsonb_agg(to_jsonb(o) order by course_code) filter(where old is distinct from new or course_code in ('083646G','036741K','074120B','079216J','105222B','105223A','039859E','075522J','079222M','116243F')) tests from o
```
```json
[
  {
    "id": "81f569e0-bad2-44c7-8bf9-36cd69de0f2e",
    "new": {
      "lines": 5,
      "start": 6865,
      "clause": "To qualify for admission to the Bachelor of Psychology (Honours), you must:\n(a) have a Bachelor of Psychology degree, or completing the psychology program within a degree that is accredited by the Australian Psychology Accreditation Council (for example, the Bachelor of Science or Bachelor of Arts degrees) at the University of Sydney, or equivalent studies at another institution.\n(b) have a WAM of at least 65.0 in units of study; or a credit average in 48 credit points in 2000-level and above units of study relevant from the Psychology Program.\n(c) meet the English language requirements, where these are not demonstrated by sufficient qualifications taught in English.\nEligible applicants are ranked by merit and offers for available places are issued according to the ranking.",
      "length": 784,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 98
    },
    "old": {
      "lines": 6,
      "start": 6865,
      "clause": "To qualify for admission to the Bachelor of Psychology (Honours), you must:\n(a) have a Bachelor of Psychology degree, or completing the psychology program within a degree that is accredited by the Australian Psychology Accreditation Council (for example, the Bachelor of Science or Bachelor of Arts degrees) at the University of Sydney, or equivalent studies at another institution.\n(b) have a WAM of at least 65.0 in units of study; or a credit average in 48 credit points in 2000-level and above units of study relevant from the Psychology Program.\n(c) meet the English language requirements, where these are not demonstrated by sufficient qualifications taught in English.\nEligible applicants are ranked by merit and offers for available places are issued according to the ranking.\n2",
      "length": 786,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 98
    },
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "course_code": "039859E",
    "evidence_id": "83897868-5fe2-4db8-a50b-1ccda5a55530",
    "content_hash": "2f6c743fa6ed0d7bf25d24b5d41d551dff191327f4367982525969c5e283c019",
    "reader_build": "c769bd8e2940"
  },
  {
    "id": "c84505ff-7880-4fe7-acaf-78899a07db9e",
    "new": {
      "lines": 6,
      "start": 5372,
      "clause": "To qualify for admission to candidature for honours a student must:\nhave qualified for the award of the pass degree at The University of Sydney or an equivalent recognised tertiary Institution or be eligible for the award of the pass degree; and\nmust complete the honours requirements within no more than 10 years from commencement of candidature in the pass degree; and\nhave completed a minimum of 48 senior credit points with a Credit average or above in the intended subject area/s; and\nhave the permission of the chair of the department or program coordinator most concerned.\nStudent need to have results of an average of 70% or above in eight senior units of study (48 credit points) in the subject in they wish to take honours. Some departments and programs have additional prerequisites, including advanced senior units designed to prepare students for the challenges of fourth-year study.",
      "length": 896,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 95
    },
    "old": {
      "lines": 7,
      "start": 5372,
      "clause": "To qualify for admission to candidature for honours a student must:\nhave qualified for the award of the pass degree at The University of Sydney or an equivalent recognised tertiary Institution or be eligible for the award of the pass degree; and\nmust complete the honours requirements within no more than 10 years from commencement of candidature in the pass degree; and\nhave completed a minimum of 48 senior credit points with a Credit average or above in the intended subject area/s; and\nhave the permission of the chair of the department or program coordinator most concerned.\nStudent need to have results of an average of 70% or above in eight senior units of study (48 credit points) in the subject in they wish to take honours. Some departments and programs have additional prerequisites, including advanced senior units designed to prepare students for the challenges of fourth-year study.\n2",
      "length": 898,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 95
    },
    "job_id": "83676820-d8ad-4c87-aa62-57d4ef430e20",
    "course_code": "075522J",
    "evidence_id": "93215f19-3ce4-48f2-a33e-b1e06e1dfc03",
    "content_hash": "32dca1dd4a3e259a7670b4f0dffbe5af0be09bd9f6c55e8b662c46b1510cf871",
    "reader_build": "d844fd813447"
  },
  {
    "id": "b058b082-0cf5-42f0-899e-2fd1a741a98d",
    "new": {
      "lines": 6,
      "start": 6644,
      "clause": "Admission to the Master of Science in Medicine (Advanced) (Metabolic Health) requires:\ncompletion of the requirements for the Master of Science in Medicine (Metabolic Health)\nan average mark of at least 75% in 24 credit points of compulsory and/or stream units of study\nany other requirements as stated by the faculty at the time of application.\nCurrent registration as a nurse (Registered Nurse (Division 1)) or allied health professional in an Australian or New Zealand jurisdiction with a minimum of 12 months relevant work experience.\nThe academic requirements that are displayed are applicable to currently available courses only, and are updated annually and may be changed without notice.",
      "length": 695,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 103
    },
    "old": {
      "lines": 6,
      "reason": "NO_ENTRY_CLAUSE",
      "starts": 1,
      "closed_by": "stop"
    },
    "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
    "course_code": "083646G",
    "evidence_id": "6288fa54-3a0d-473c-abeb-c6f1f722a3be",
    "content_hash": "6b89f86f4d1cc76a32f89a5fdc89fc09db453b9bbb72e28834908ff83030a33b",
    "reader_build": "c769bd8e2940"
  },
  {
    "id": "07ee4319-288d-46b3-8d1e-6a166f4f1043",
    "new": {
      "lines": 4,
      "start": 6817,
      "clause": "Admission to the Master of Science in Medicine (Advanced) (Sexual and Reproductive Health) requires:\ncompletion of the requirements for the Master of Science in Medicine (Sexual and Reproductive Health); and\nan average mark of at least 75% in 24 credit points of compulsory and/or stream units of study; and\nany other requirements as stated by the Faculty at the time of application.",
      "length": 383,
      "reason": "CLAUSE_FOUND",
      "starts": 1,
      "closed_by": "stop",
      "start_line": 114
    },
    "old": {
      "lines": 4,
      "reason": "NO_ENTRY_CLAUSE",
      "starts": 1,
      "closed_by": "stop"
    },
    "job_id": "863a1072-5e51-44ed-bec0-973f21ba9859",
    "course_code": "107857F",
    "evidence_id": "b95690f6-c12a-4756-89a0-5816feb28da3",
    "content_hash": "7d4edf629919b3e43022709ba2a8e4b594c3c92e53e7e2a905435ef2343e09ac",
    "reader_build": "938882a64e28"
  }
]
```
## Canonical readback
Nine new S1-UniAdmit admissions following independent 16:51 PASS, 055693M earlier 16:06: ten active canonical rows, both feeds quote matches for IN, NP, AD (global fallback; NOT country-specific thresholds); all 10 publication_status=unpublished so do not claim public display. Nine applications closed. No new credits. Sydney 639 active, broad gaps 394→385 this run; 298 on sale, 224 complete, 71 entry missing and 8 English missing. Native coverage at end 53/4923 broad AE gaps, status 33 fees/intakes rows.
```json
[
  {
    "course_code": "055693M",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:055693m",
    "row_id": "47beea52-5b61-4a7c-848b-11338b4bb114",
    "evidence_id": "bd267b74-f99f-4834-b450-0c98196905dd",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 5038,
      "length": 685,
      "reason": "S1-UniAdmit: Sydney 055693M, S1-Acceptance PASS by name 31 Dec 16:02",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "bd267b74-f99f-4834-b450-0c98196905dd"
    },
    "quote_length": 300,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "064272B",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:064272b",
    "row_id": "5298dad9-2733-4323-9738-39ddf3a7eb67",
    "evidence_id": "528684f8-bf6c-4c96-a3e2-1fcd067dfab2",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 6868,
      "length": 1410,
      "reason": "S1-UniAdmit: Sydney 064272B first, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "528684f8-bf6c-4c96-a3e2-1fcd067dfab2"
    },
    "quote_length": 300,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "064281A",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:064281a",
    "row_id": "9a1089d5-420e-41ed-84e6-e324363c08b6",
    "evidence_id": "c98c923a-1f80-4744-b20d-df6d225d36ec",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 6059,
      "length": 1399,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "a53d4ebd-1e87-4ad8-81c3-9470c1cf9462",
      "contract": "s2226",
      "bound_evidence_id": "c98c923a-1f80-4744-b20d-df6d225d36ec"
    },
    "quote_length": 300,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "064292J",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:064292j",
    "row_id": "0173584e-b047-4aab-b85e-1fc139633b4d",
    "evidence_id": "2b873fac-0c39-418c-a558-8b322899cca8",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 6545,
      "length": 1399,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "2b873fac-0c39-418c-a558-8b322899cca8"
    },
    "quote_length": 300,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "079218G",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:079218g",
    "row_id": "0735f9c0-9532-4d07-acb6-cc801220120a",
    "evidence_id": "9f884866-698b-4ec1-b87b-9df057ff7b2f",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 7901,
      "length": 1846,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b30f4165-8888-49b3-ac67-4961a69aea7f",
      "contract": "s2226",
      "bound_evidence_id": "9f884866-698b-4ec1-b87b-9df057ff7b2f"
    },
    "quote_length": 299,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "079222M",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:079222m",
    "row_id": "2184901f-6bb7-48ed-b2c5-3a8ef148456b",
    "evidence_id": "f007e087-f914-4090-aeb4-9c888bcb8761",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 9430,
      "length": 677,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "f007e087-f914-4090-aeb4-9c888bcb8761"
    },
    "quote_length": 299,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "093751B",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:093751b",
    "row_id": "8418e182-d858-45cc-b586-d5decb88cbf3",
    "evidence_id": "16b6d342-bb05-4754-ae8a-c297136e7a53",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 7674,
      "length": 1846,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "16b6d342-bb05-4754-ae8a-c297136e7a53"
    },
    "quote_length": 299,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "105370A",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:105370a",
    "row_id": "4e79d4f4-7f45-48b9-9e83-cb27be06cda6",
    "evidence_id": "b9f78377-8ae3-44ad-8c1b-30ff909871e4",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 6140,
      "length": 1399,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "b9f78377-8ae3-44ad-8c1b-30ff909871e4"
    },
    "quote_length": 300,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "113098A",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:113098a",
    "row_id": "62b74b54-83fb-49c6-b65a-393a44ddfe52",
    "evidence_id": "55028664-d5c0-45ff-ae66-204133a9c707",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 6150,
      "length": 1273,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "a53d4ebd-1e87-4ad8-81c3-9470c1cf9462",
      "contract": "s2226",
      "bound_evidence_id": "55028664-d5c0-45ff-ae66-204133a9c707"
    },
    "quote_length": 293,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  },
  {
    "course_code": "117618E",
    "publication_status": "unpublished",
    "stable_key": "course:cricos:00026a:117618e",
    "row_id": "d8f954ea-583a-47f0-bbcc-175081ef2946",
    "evidence_id": "1a69f2b4-cc49-4c14-b48e-74deb102c2e5",
    "provenance": {
      "code": null,
      "basis": "bound_copy",
      "field": "entry_requirements",
      "route": "security.course_entry_clause_submit_v1",
      "start": 7840,
      "length": 315,
      "reason": "S1-UniAdmit: Sydney, S1-Acceptance PASS by name 31 Dec 16:51",
      "reading": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "contract": "s2226",
      "bound_evidence_id": "1a69f2b4-cc49-4c14-b48e-74deb102c2e5"
    },
    "quote_length": 297,
    "website": [
      "AD",
      "IN",
      "NP"
    ],
    "zoho": [
      "AD",
      "IN",
      "NP"
    ]
  }
]
```
