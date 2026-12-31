# Sydney C6 draft 426 · 31 Dec 2026, 14:57:33 AEDT

R633 §4; reader-rule draft only. Active 204 and companions 103/104 remain. One added marker `kind:prior_qualification=completion of the requirements for the Master of Science in Medicine`. No qualification, switch or writer. Current signed page_text outputs from stored bound copies; SQL locator is read-only preflight only, not a new signed operation. Fee/footnote checks used current aer clause rules, translated to locator currency input. All 370 bound active registration/copy pairs with hash-matched complete signed page text (366 distinct copies) tested; 368 identical, two changed. Existing old-build and nonpublic results included for regression only; no claim they pass public/current-build proof.

## Four tests and additional affected control

| Case | CRICOS | Copy | Source job | Before | After | Decision |
|---|---|---|---|---|---|---|
| positive extraction | 083646G | 6288fa54 | b885ae4d | NO_ENTRY_CLAUSE | CLAUSE_FOUND 6 lines | Offering/visa and official link reconciliation before named admission; no country score |
| negative | 000706K | 45fb67e6 | bc9584a1 | NO_ENTRY_CLAUSE | unchanged | default selector is not country proof |
| conflict | 105222B | cd917752 | b885ae4d | NO_ENTRY_CLAUSE | unchanged | actual native identity gate IDENTITY_NOT_THIS_COURSE |
| unchanged | 039859E | 83897868 | b885ae4d | CLAUSE_FOUND | identical whole six-line clause | remains named independent review |
| additional affected control | 107857F | b95690f6 | 863a1072 | NO_ENTRY_CLAUSE | CLAUSE_FOUND four lines | source nonpublic, two retained active rows; never use this copy to replace retained data |

Full 083646G clause has named Master (Metabolic Health), 75% on 24 compulsory/stream cp, faculty conditions and Australian/NZ professional registration (registered nurse or allied health), ≥12 months relevant work experience, annual applicability note. 107857F separate Sexual and Reproductive Health clause, no transfer. Neither is India/Nepal numeric scale. 083646G has one active official link row, null catalogue.course_url, bound copy public, singleton identity, current page audience outcome null; prior online/student visa conflict remains explicitly held; EN lane reports OFFICIAL_COURSE_BINDING_MISSING. UniFinder/Acceptance must resolve exact link and offering independently.

## Other settings not changed

036741K removing only the honours-subject skip makes 1/370 change, but the 16-line result includes staff names, eight discipline-specific prerequisites, different WAM and supervisor/proposal alternatives. Active 204 deliberately excluded staff-bearing texts; do not remove skip or truncate. Rule 0/Acceptance ask how to represent the discipline-specific conjunction/alternatives without treating staff names as entry. 074120B/079216J remain HEADING_INSIDE_BLOCK; no safe blanket stop before separate mixed requirements. 105222B/105223A remain identity failures.

## Live coverage

READER-STATUS.sql 33 university rows (fees/intakes only); FIELD-COVERAGE-ALL.sql 53 rows, 11,128 active, 5,138 academic-entry gaps. Sydney 639 active/395 broad academic entry gaps; on sale 298, complete 212, 81 entry gaps, 16 English gaps. Fresh native proofs on 81: 40 NO_SIGNED_READING (S1-UniAdmit owns R633; queued after its other work), 29 NO_ENTRY_CLAUSE, 4 ROW_VERIFIED (039859E,075522J,079222M,116243F), 2 IDENTITY_NOT_THIS_COURSE, 2 HEADING_INSIDE_BLOCK, 2 AUDIENCE_DOMESTIC, 1 NO_BOUND_PAGE, 1 SKIP_LINE_INSIDE_BLOCK. No gain. See prior exact gap ledgers S3-AE-SYDNEY-ONSALE-1405.csv and S3-AE-SYDNEY-NO-CLAUSE-29.csv. No captures/credits/AI.

## Read-only comparator SQL

```sql
with k as materialized (select security.untether_entry_clause_keys_v1('68022bdf-43e8-44b3-ac14-e9eed9f71e83') keys), conf as materialized (select security.aer_heading_section_mapping_v1(keys->'aer.heading_sections') old, security.aer_heading_section_mapping_v1((keys->'aer.heading_sections')||'["kind:prior_qualification=completion of the requirements for the Master of Science in Medicine"]'::jsonb) new, (select jsonb_agg('AUD='||x) from jsonb_array_elements_text(keys->'aer.clause_fee_line_patterns') x) fees,keys->'aer.clause_footnote_mark_patterns' footnote from k),
b as materialized (select c.course_code,c.id, cp.evidence_id,e.content_hash,e.source_url,r.job_id,r.reader_build,r.output from catalogue.courses c join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound' join pipeline.evidence_artifacts e on e.id=cp.evidence_id join lateral (select r.* from pipeline.reader_job_results r where r.evidence_id=e.id and r.route='page_text_v1' and r.status='ok' and r.evidence_sha256=e.content_hash and security.page_text_complete_v1(e.id,e.content_hash) order by r.recorded_at desc limit 1) r on true where c.provider_id='68022bdf-43e8-44b3-ac14-e9eed9f71e83' and c.lifecycle_status='active'),
o as materialized (select b.course_code,b.id,b.evidence_id,b.content_hash,b.job_id,b.reader_build,security.entry_clause_locate_v1(b.output->>'text',b.output->'headings',b.output->'links',conf.old,conf.fees,conf.footnote) old,security.entry_clause_locate_v1(b.output->>'text',b.output->'headings',b.output->'links',conf.new,conf.fees,conf.footnote) new from b cross join conf)
select count(*) n,count(distinct evidence_id) copies,count(*) filter(where old=new) unchanged,count(*) filter(where old is distinct from new) changed, (select jsonb_object_agg(reason,n) from (select old->>'reason' reason,count(*) n from o group by 1) t) reasons, jsonb_agg(to_jsonb(o) order by course_code) filter(where old is distinct from new or course_code in ('083646G','036741K','074120B','079216J','105222B','105223A','039859E','075522J','079222M','116243F')) tests from o
```

## Native comparator results (both changed and named controls)

```json
{
  "n": 370,
  "copies": 366,
  "unchanged": 368,
  "changed": 2,
  "reasons": {
    "CLAUSE_FOUND": 260,
    "CLAUSE_REPEATED": 1,
    "NO_ENTRY_CLAUSE": 79,
    "NO_START_HEADING": 14,
    "AUDIENCE_DOMESTIC": 9,
    "HEADING_INSIDE_BLOCK": 5,
    "SKIP_LINE_INSIDE_BLOCK": 1,
    "FOOTNOTE_MARK_UNRESOLVED": 1
  },
  "tests": [
    {
      "id": "16cb674a-5587-4dd6-a71a-4bd98abe9b57",
      "new": {
        "lines": 0,
        "reason": "NO_ENTRY_CLAUSE",
        "starts": 1,
        "closed_by": "stop"
      },
      "old": {
        "lines": 0,
        "reason": "NO_ENTRY_CLAUSE",
        "starts": 1,
        "closed_by": "stop"
      },
      "job_id": "bc9584a1-1d0f-4353-86b2-21a6f3549cea",
      "course_code": "000706K",
      "evidence_id": "45fb67e6-e065-4cee-bcae-5624d7a52397",
      "content_hash": "4e6409b9c9c18bd227a8f000d1cb400dd0ad67154af6ce7ee0a30169a3b00ce9",
      "reader_build": "d844fd813447"
    },
    {
      "id": "81f569e0-bad2-44c7-8bf9-36cd69de0f2e",
      "new": {
        "lines": 6,
        "start": 6865,
        "clause": "To qualify for admission to the Bachelor of Psychology (Honours), you must:\n(a) have a Bachelor of Psychology degree, or completing the psychology program within a degree that is accredited by the Australian Psychology Accreditation Council (for example, the Bachelor of Science or Bachelor of Arts degrees) at the University of Sydney, or equivalent studies at another institution.\n(b) have a WAM of at least 65.0 in units of study; or a credit average in 48 credit points in 2000-level and above units of study relevant from the Psychology Program.\n(c) meet the English language requirements, where these are not demonstrated by sufficient qualifications taught in English.\nEligible applicants are ranked by merit and offers for available places are issued according to the ranking.\n2",
        "length": 786,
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
      "id": "16aafa1c-a15e-4265-bb87-907d25a876fd",
      "new": {
        "lines": 0,
        "reason": "NO_ENTRY_CLAUSE",
        "starts": 1,
        "closed_by": "stop"
      },
      "old": {
        "lines": 0,
        "reason": "NO_ENTRY_CLAUSE",
        "starts": 1,
        "closed_by": "stop"
      },
      "job_id": "b885ae4d-ca58-4c8b-886a-f0947b76c13b",
      "course_code": "105222B",
      "evidence_id": "cd917752-4fd7-4b86-872b-85d8ccdc8130",
      "content_hash": "feabd5e657911b0e652d64b686f42af07adc87a6798baa4c4993920c8bacae45",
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
}
```

## Identity, scope and retained controls

```json
[
  {
    "course_code": "105222B",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-pharmacy-and-management-honours-and-master-of-pharmacy-practice.html",
    "status": "bound",
    "evidence_id": "cd917752-4fd7-4b86-872b-85d8ccdc8130",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": null,
    "active_entries": 0,
    "official_links": 1
  },
  {
    "course_code": "105223A",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-pharmacy-honours-and-master-of-pharmacy-practice.html",
    "status": "bound",
    "evidence_id": "f66d6b01-19ff-4968-a451-4b1ddb84f0e7",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": null,
    "active_entries": 0,
    "official_links": 1
  },
  {
    "course_code": "039859E",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-psychology-honours0.html",
    "status": "bound",
    "evidence_id": "83897868-5fe2-4db8-a50b-1ccda5a55530",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": [
      "81f569e0-bad2-44c7-8bf9-36cd69de0f2e"
    ],
    "active_entries": 0,
    "official_links": 1
  },
  {
    "course_code": "083646G",
    "course_url": null,
    "status": "bound",
    "evidence_id": "6288fa54-3a0d-473c-abeb-c6f1f722a3be",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": [
      "b058b082-0cf5-42f0-899e-2fd1a741a98d"
    ],
    "active_entries": 0,
    "official_links": 1
  },
  {
    "course_code": "107857F",
    "course_url": "https://www.sydney.edu.au/courses/courses/pc/master-of-science-in-medicine-advanced-sexual-and-reproductive-health0.html",
    "status": "bound",
    "evidence_id": "b95690f6-c12a-4756-89a0-5816feb28da3",
    "valid_to": null,
    "public": false,
    "adverse": null,
    "identities": [
      "07ee4319-288d-46b3-8d1e-6a166f4f1043"
    ],
    "active_entries": 2,
    "official_links": 1
  },
  {
    "course_code": "116243F",
    "course_url": "https://www.sydney.edu.au/courses/courses/pc/master-of-pharmacy0.html",
    "status": "bound",
    "evidence_id": "e2bb9979-74f5-4631-bda9-4b0f755f633a",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": [
      "29e1881a-cdc3-40ac-938a-2077d77a2fac"
    ],
    "active_entries": 0,
    "official_links": 1
  },
  {
    "course_code": "075522J",
    "course_url": "https://www.sydney.edu.au/courses/courses/uc/bachelor-of-political-economic-and-social-sciences-honours.html",
    "status": "bound",
    "evidence_id": "93215f19-3ce4-48f2-a33e-b1e06e1dfc03",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": [
      "c84505ff-7880-4fe7-acaf-78899a07db9e"
    ],
    "active_entries": 0,
    "official_links": 1
  },
  {
    "course_code": "079222M",
    "course_url": null,
    "status": "bound",
    "evidence_id": "f007e087-f914-4090-aeb4-9c888bcb8761",
    "valid_to": null,
    "public": true,
    "adverse": null,
    "identities": [
      "85704f60-72cd-4fa2-b882-b4361b74c53a"
    ],
    "active_entries": 0,
    "official_links": 1
  }
]
```
