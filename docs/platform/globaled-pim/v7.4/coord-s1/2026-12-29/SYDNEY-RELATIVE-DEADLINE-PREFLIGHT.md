# Sydney application deadlines · relative configuration preflight

29 Dec 2026, 17:36:05 AEDT. Source [Sydney application and semester dates](https://www.sydney.edu.au/study/applying/application-dates.html), signed copy `a7cbfec6-a017-4195-b2a3-f198c09de314`, job `c1dac009-210b-4b89-bbaf-8f1dc13121c8`. The live `central_term_dates_v1` parser resolves these direct-international undergraduate dates:

| Term | Start | Deadline | Australian scope |
|---|---|---|---|
| Semester 1 | 22 February 2027 | 1 December 2026 | Already past |
| Semester 2 | 2 August 2027 | 29 May 2027 | Future, proof and qualification pending |

Controls: wrong year and missing international heading emit zero rows. Conflicting Semester 2 start or missing Semester 2 close suppresses Semester 2 only. Sydney's central postgraduate table is horizontal, outside this layout proof. Separately exclude UAC-applicant routes, research, Honours, professional and nonstandard starts, and course-level overrides. 003336G has a Sciences Po timetable and is held despite matching the broad catalogue date. 052451J requires principal study-area scope for Semester 2.

Of 307 course-level dated gaps, 24 have an exact Semester 2 2027 bachelor start; 22 are in the initial bound bachelor pool after catalogue-title exclusions. The actual signed course check yields **0 of 22**: 21 `identity_or_table`, 1 `missing_boundary`. The visible card prints the CRICOS with the student-visa eligibility sentence on the same line. The course parser currently requires a standalone code line. A synthetic 000705M control changed only that shape and returned the month-only Semester 2 proof. This proves the first failed check for the normal layout. No course proof was inferred from the central parser. The release 422 §4 deadline-writer comparison still gates application deadlines.

## Candidate configuration

```json
{
  "central_term_pages": [
    "^https://www\\.sydney\\.edu\\.au/study/applying/application-dates\\.html$"
  ],
  "central_term_layout": [
    "audience_line=International students",
    "start_heading=### {year} start dates",
    "stop=Important notes and exceptions",
    "relative_term=Semester 1 (Feb)|Semester 1",
    "relative_term=Semester 2 (Aug)|Semester 2",
    "relative_offset=of the year prior to commencement|-1",
    "relative_offset=of the commencing year|0",
    "include_level=bachelor",
    "exclude_title=Sciences Po|Honours|Doctor of (Medicine|Dental Medicine|Clinical Dentistry|Physiotherapy|Veterinary Medicine)|Graduate Certificate in Pharmacy Practice|Master of (Speech Language Pathology|Indigenous Languages Education)"
  ],
  "course_section_layout": [
    "open=Intake/s",
    "close=Related courses",
    "identity=CRICOS :",
    "table=Intake/s",
    "stop=Check semester start dates",
    "separator= - ",
    "row_order=term_date",
    "term=Semester 1",
    "term=Semester 2",
    "month_format=FMMonth"
  ]
}
```

| CRICOS | Evidence | Signed text job | Actual course proof |
|---|---|---|---|
| 000705M | `1cc9b3e9-23ea-4cdd-be6b-f149d94c8aa8` | `4242c359-2004-4ddc-8a46-18285c125415` | identity_or_table |
| 003336G | `aa40aa6b-4217-4c36-bdc6-33871c63e488` | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | identity_or_table |
| 006441D | `528173c7-5401-45fd-b10e-e89ed0a1eeef` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 006443B | `317e858d-45d6-474a-b7aa-46c731bd1dce` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 0102151 | `7211af92-6c2b-4aba-a1a0-217950866433` | `026bfbb0-7b09-4938-8d0f-a3fa130c5c5a` | identity_or_table |
| 012849G | `3707499d-5596-4afa-bea9-45ae679bb538` | `9150b754-3ff3-4c9a-86f2-be5a8215e3a4` | identity_or_table |
| 017835F | `48bbc033-de86-46ab-b1d8-698792962165` | `83676820-d8ad-4c87-aa62-57d4ef430e20` | identity_or_table |
| 052451J | `79913faa-3a49-4e37-817b-946789a46acc` | `863a1072-5e51-44ed-bec0-973f21ba9859` | identity_or_table |
| 074381C | `93eea620-9e48-4282-97cb-c923bdde7e39` | `d769b600-d940-46ed-843d-97fdc40dbd50` | identity_or_table |
| 093855E | `2249b5a4-7cc7-471e-b5cd-468ae9cb0571` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 093856D | `36259ef0-a339-4063-94cf-0cc09d36c72d` | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | identity_or_table |
| 093857C | `84ec20ea-b04b-4797-b563-f11f5cd697ce` | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | missing_boundary |
| 107969J | `e589828b-5044-40e1-ab46-58a3daa135c2` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 108334C | `13036b3b-0aa4-429a-a3e1-0154e8a29be6` | `b885ae4d-ca58-4c8b-886a-f0947b76c13b` | identity_or_table |
| 115414M | `a562ea6d-4bba-4f87-9dab-d89fa2944f7b` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 115415K | `501be3bc-5273-4611-9e36-5891b9631c9e` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 115416J | `7e3d3daa-c372-4385-8166-a44cce716f19` | `2fe1a632-4f93-4c2d-9e4d-e68b6e132199` | identity_or_table |
| 115417H | `2745fb25-da00-42e7-93a4-4486bfff86ef` | `2fe1a632-4f93-4c2d-9e4d-e68b6e132199` | identity_or_table |
| 115419F | `ce364eee-1754-4d34-8736-ef7693701aa6` | `6cb6a692-8eb7-418e-91e2-f252cf301ece` | identity_or_table |
| 116443J | `ec32e156-5bbf-4090-96d9-716d44b008bb` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 116444H | `aaa1bdfb-1039-428b-95d5-79c6386bef64` | `d495f361-63aa-4e10-9038-1edca1cc532f` | identity_or_table |
| 117213D | `4a88af23-549a-4209-8875-1ebeaa9bf11d` | `4242c359-2004-4ddc-8a46-18285c125415` | identity_or_table |

Read-only parser and proof calls only. Zero captures, configuration activations, deadline admissions or gain.
