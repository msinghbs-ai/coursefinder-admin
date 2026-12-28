# AE B6 rule preflight: 12 currency guard proposals and CSU kind phrases
29 Dec 2026, 05:05:22 AEDT · S3-FieldConfig-AE · release 385 §5 / 381 §2(b) / COORD 03:35, 04:35.
Read-only proposals. Active effective fees.currency_patterns is [] at all 12. Do not set fees keys from the AE lane. Currency recognition is not a proof of price, year, period, campus, audience or course applicability. Existing B6 hold remains until independent acceptance and LIVE. All samples are held signed page_text_v1 whose evidence SHA matches the stored bytes.
## Provider-specific proposals
### UNSW Sydney — 22657140-1cb0-4fa7-91df-90518ea8b35b
- Candidate: `["AUD=AUD[[:space:]]*\\$[[:space:]]*[0-9]"]` (NOT SET). Explicit 2026 printed token for lexical guard only; 2027 own fee header f8425d50 ($AUD), no price/year assertion.
- Printed wording: Fees for the extension year is AUD$26,400.; https://www.unsw.edu.au/study/postgraduate/agsm-mba-master-of-business-administration-extension
 - evidence 254d2faf-95a4-4002-b8c9-a3f35f8102b0 / SHA 4f636128ea803dcbbec5e93769d1eda8c13b33d9bd6314ba67e594972d07b28a / job 5d7e3cee-d726-4574-ba1c-6d857c6442b0
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

### Australian Catholic University — 030992c3-72c6-452d-8a3b-10ceb0fd77f2
- Candidate: `["AUD=(^|[^[:alnum:]$])\\$[[:space:]]*[0-9]"]` (NOT SET). Bare $ only in own AU fee context; 2027 international schedule explicitly labels AUD.
- Printed wording: PROGRAM CRICOS CODE ANNUAL FEE(AUD); Bachelor of Accounting and Finance 079454F $36,016; https://www.acu.edu.au/-/media/acu/international/acu-2027-schedule-of-tuition-fees.pdf
 - evidence 47c32091-5f60-4fdd-a304-b957a4c680c3 / SHA 8fe0c105c687bfa72be0c947f5a41bf946ad01d37006b557e261a9c2ac116c1c / job c90967f2-6fad-40e8-b5dd-99d8217c67b9
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=true. CONDITIONAL HOLD: a spaced foreign currency also matches; require per-source AU-only evidence and negative mixed-currency controls or a distinct reject-only guard; never enable this in the shared fee typer as-is.

### Charles Sturt University — f34fae5e-b5b9-4c82-a6ca-44bf0803020e
- Candidate: `["AUD=(^|[^[:alnum:]$])\\$[[:space:]]*[0-9]"]` (NOT SET). Bare $ on own international fee list; currency only, no period inference.
- Printed wording: Tuition fee costs are shown in Australian dollars as session amounts; Uni Wide $4,204 $33,632; https://www.csu.edu.au/current-students/financial-and-scholarship/fees/course-fees/international-students
 - evidence 8580d653-c442-4473-9389-3a0dc123f678 / SHA fc39ff005e77fa5d777d81c7737ee71dc96e36d26ac06fd9b2fb7bcc441f3e47 / job 908b04ce-b2a8-431c-81d1-84847af6130a
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=true. CONDITIONAL HOLD: a spaced foreign currency also matches; require per-source AU-only evidence and negative mixed-currency controls or a distinct reject-only guard; never enable this in the shared fee typer as-is.

### Edith Cowan University — fac03540-a412-4c76-a5ab-cd338d7760db
- Candidate: `["AUD=AUD[[:space:]]*\\$[[:space:]]*[0-9]"]` (NOT SET). Explicit AUD followed by dollar sign.
- Printed wording: International students - estimated 1st year indicative fee AUD $22,000; https://www.ecu.edu.au/degrees/courses/graduate-certificate-in-creative-arts-entrepreneurship-and-cultural-innovation
 - evidence f319f052-935b-43eb-a632-9ed1a715caaa / SHA 9cc7dd9def6c77a965e3b6bd625ad5f5e3ad5350390fe8c2d665f614cc3a47e2 / job f33f0d5e-52f9-4b55-ac59-d601e82fb7d5
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

### Federation University Australia — 9cc8ef21-52ec-4c18-849a-598ba1072459
- Candidate: `["AUD=(^|[^[:alnum:]$])\\$[[:space:]]*[0-9]"]` (NOT SET). Onshore schedule only; bare dollar sign tied to explicit AUD header.
- Printed wording: All fees are quoted in Australian Dollars (AUD$) and apply to FedUni Australia onshore campuses and teaching locations only; $34,300 $17,150; https://federation.edu.au/__data/assets/pdf_file/0007/630952/2027_HEd_Intl_Tuition_Fee_Schedule_Commencing.pdf
 - evidence e98ff147-14a3-4131-bb67-81088ab18829 / SHA a973895b6242424b1f30f4c3a5de2a8d089064262f31fd9ee7ac1aabc4ce4d82 / job 0087aa0d-1e75-4945-9f34-497762c2c6e5
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=true. CONDITIONAL HOLD: a spaced foreign currency also matches; require per-source AU-only evidence and negative mixed-currency controls or a distinct reject-only guard; never enable this in the shared fee typer as-is.

### Flinders University — 0a42da16-8df1-4439-a929-4dfdd04b6d83
- Candidate: `["AUD=AUD[[:space:]]*\\$[[:space:]]*[0-9]"]` (NOT SET). Explicit currency on Academy course; other 2027 schedule uses bare $, needs scope review before broadening.
- Printed wording: 2027: AUD $37,000; https://www.flinders.edu.au/international/academy/courses/diploma-courses/diploma-information-technology
 - evidence 200bd7fc-f743-46f9-b1cd-26c1d16d92b4 / SHA 860647d6564a9e1886f13d2e559f586a6e0663a8fa20322f43eca05f4848c8b1 / job dbab2f2b-9ae8-4eda-94b3-a69014e62db1
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

### James Cook University — fe6af182-f5ca-4a3c-bfb4-b0773ff1b113
- Candidate: `["AUD=(^|[^[:alnum:]$])\\$[[:space:]]*[0-9]"]` (NOT SET). Australian fee pages only; Singapore separate, hold any non-AU campus.
- Printed wording: Fees quoted are Australian fees. Singapore fees may be different; $38,192 +; https://www.jcu.edu.au/courses/bachelor-of-commerce?international
 - evidence f29c61d5-1245-4d9a-9fcd-3621a552d723 / SHA 63b887071e41844006358476df48961bf4c086c18cef2574fef5d7218734d947 / job a5274298-ef7d-4100-852b-3512fa005f02
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=true. CONDITIONAL HOLD: a spaced foreign currency also matches; require per-source AU-only evidence and negative mixed-currency controls or a distinct reject-only guard; never enable this in the shared fee typer as-is.

### The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney — 1822b40a-8b13-44dc-8c37-106ae31bb447
- Candidate: `["AUD=AUD[[:space:]]+[0-9]"]` (NOT SET). Literal currency code then whitespace and amount.
- Printed wording: Indicative fee 1 | AUD 44,835; https://www.newcastle.edu.au/degrees/bachelor-of-computer-systems-engineering-honours-mathematics
 - evidence fc7390ea-f9ff-496f-ac86-6d7000dc9a0a / SHA 6f381fe7dafe59699ffa50027d1845ff2e807fe167d68c95d020885852e195d5 / job a4b2a7c7-0ef3-4291-ae87-2b391b075a78
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

### The University of Queensland — e55396d2-869a-46ef-9d17-841c7eab1313
- Candidate: `["AUD=A\\$[[:space:]]*[0-9]"]` (NOT SET). Explicit A$ token, international course URL.
- Printed wording: Fees | A$30476; https://study.uq.edu.au/study-options/programs/graduate-certificate-cyber-security-5251?studentType=international
 - evidence 2d56ac3f-4028-4f96-87a1-731a8985d6df / SHA 80b5984955f06995e53971f4092de11c79a5b09e32e2863d8563690592391015 / job 6b06f310-1e7c-4f6f-9734-18de5ee471a9
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

### Torrens University Australia; Torrens University Language Centre; Chifley Business School at Torrens University Australia CBS at Torrens University Australia Blue Mountains International Hotel Management School at Torrens University Australia BMIHMS at To — fec52f92-a8a3-4de8-a862-06f355e4e2f7
- Candidate: `["AUD=AUD[[:space:]]*\\$[[:space:]]*[0-9]"]` (NOT SET). Study abroad fee wording only; no 2027 schedule or 191-course fee admission asserted.
- Printed wording: Per subject fee is AUD $2,700.; https://www.torrens.edu.au/studying-with-us/international-students/study-abroad
 - evidence df5b84dc-734a-40cf-8cf5-1f21907b4f96 / SHA f0a2f80b8f518f0667450c1b932a4187da4c531436775ff42f02235a0ef0b423 / job 7734cb91-90fb-4f22-9b18-9c5100a5823e
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

### University of New England — fa0e0d13-838a-42ff-b6a3-9cea84bd80b2
- Candidate: `["AUD=(^|[^[:alnum:]$])\\$[[:space:]]*[0-9]"]` (NOT SET). 2027 international fee schedule scope; no domestic/foreign fee assumptions.
- Printed wording: All fees are quoted in Australian (AUD) dollars. | Fee $10,128*; https://www.une.edu.au/international/fees-and-scholarships/course-fees-2027
 - evidence d21942dd-5486-4a98-b9d7-55d92e64585b / SHA e2dad98e65d2fff1d34c7927e8de0a9d051798c79b49075c10951b856e42ea47 / job be717a2d-76dd-4d00-9e62-d08c1b2514af
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=true. CONDITIONAL HOLD: a spaced foreign currency also matches; require per-source AU-only evidence and negative mixed-currency controls or a distinct reject-only guard; never enable this in the shared fee typer as-is.

### Victoria University — bac82321-ded7-4e10-a71d-b18f3ae4d1c7
- Candidate: `["AUD=AU\\$[[:space:]]*[0-9]"]` (NOT SET). Explicit 2027 term currency AU$.
- Printed wording: Fees for full-time international student (2027): AU$18,500; https://www.vu.edu.au/courses/master-of-counselling-ampe/international
 - evidence b7e48e37-b032-4b5c-ba84-0f79637edb28 / SHA 43abb38300f03cb88191a64ad3eb345067fb6ea89b4db57fc29e031da2db5ada / job d80515d0-c935-427a-8982-387757e1f373
- Native PG regex: positive=true, GPA/ATAR match=false, US$ match=false, NZ$ match=false, USD $ match=false. Explicit currency token, lexical preflight only; independent provider-wide positive/negative fixture and no uncovered bare currency required.

## CSU (rule 173, unchanged; B6 not LIVE)
Current exact role is kind:prior_qualification=bachelor degree only. Proposed additional phrases, all exact case-insensitive snippets from the academic entry block. Do not set until #2632 LIVE plus S1-Acceptance one sample. Preserve every OR alternative as a single complete block; no joining gaps or provider-wide score inference. The proposed prior-qualification phrases do not make the separate work-experience or supplementary requirements into qualifications.

| Candidate role | Exact printed line / evidence |
|---|---|
| `kind:prior_qualification=undergraduate degree` | Applicants must hold an undergraduate degree from an approved tertiary institution, other than an undergraduate degree in Theology. — 95ef0bd3-6309-4f99-8865-c9813bc3655a / 7a1570e41ee2944e45d2015828199ca7973134dd9b517735e2f64a5dd689a57e / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=High School Certificate` | A completed High School Certificate (or equivalent) with Minimum ATAR required (including adjustment factors) — b56a8313-1969-4413-a9ad-58d4ce95224c / 7696855cd30e4922f8d100b5bb7ea5735c5f7f74af33533c6221548684e6b490 / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=AQF Certificate III` | A completed AQF Certificate III or higher level qualification. — 9f54b41d-cef3-4e00-8d47-cde2b42ecf4c / e32495c8b111ceae8474761956e42e03c2dd61bae1beccefd63242439bf5538c / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=AQF Diploma level qualification` | 50% completion of an AQF Diploma level qualification. — 9f54b41d-cef3-4e00-8d47-cde2b42ecf4c / e32495c8b111ceae8474761956e42e03c2dd61bae1beccefd63242439bf5538c / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=Tertiary Preparation Course` | Successful completion of a Tertiary Preparation Course from an Australian University or an accredited provider demonstrating a reasonable prospect of success through the Grade Point Average (GPA) gained in these studies. — b56a8313-1969-4413-a9ad-58d4ce95224c / 7696855cd30e4922f8d100b5bb7ea5735c5f7f74af33533c6221548684e6b490 / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=university level subjects` | Successful completion of two university level subjects (AQF level Associate Degree or higher) demonstrating a reasonable prospect of success through the Grade Point Average (GPA) gained in these studies. — b56a8313-1969-4413-a9ad-58d4ce95224c / 7696855cd30e4922f8d100b5bb7ea5735c5f7f74af33533c6221548684e6b490 / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=Honours degree` | A completed Honours degree in any field from a University or other tertiary education provider (or equivalent). — db07db9a-b085-4afc-b605-00a8ac28bc63 / 46fefe56a4584709105e8640da99fb64803f9ed81dacc434daf13724658bfcab / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=Vocational Education and Training (VET) Certificate III` | A completed Vocational Education and Training (VET) Certificate III or higher studied at a TAFE or Registered Training Organisation (RTO) or AQF equivalent — f3a9fd05-0d16-4e80-9d52-c058fe6f04ab / 8dbe13e19c98ae3f7a61eaf1503e6620efc2eac454a56ed27276dab54617c24e / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=Tertiary Preparation Certificate` | A completed Tertiary Preparation Certificate (TPC) or bridging program studied at a TAFE, Registered Training Organisation (RTO) or University or equivalent — f3a9fd05-0d16-4e80-9d52-c058fe6f04ab / 8dbe13e19c98ae3f7a61eaf1503e6620efc2eac454a56ed27276dab54617c24e / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=Vocational Education and Training (VET) Diploma` | Partial completion of a Vocational Education and Training (VET) Diploma, of at least 50% from a TAFE or Registered Training Organisation (RTO) or equivalent — f3a9fd05-0d16-4e80-9d52-c058fe6f04ab / 8dbe13e19c98ae3f7a61eaf1503e6620efc2eac454a56ed27276dab54617c24e / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |
| `kind:prior_qualification=Special Tertiary Admissions Test (STAT)` | A completed Special Tertiary Admissions Test (STAT) with an equivalent ranking to the currently listed ATAR — 9f54b41d-cef3-4e00-8d47-cde2b42ecf4c / e32495c8b111ceae8474761956e42e03c2dd61bae1beccefd63242439bf5538c / 1e515f49-ee41-4e51-934e-0fd8b46c45c7 |

**Hold rather than partial clause:** CSU Bachelor Business Studies and Environmental Science print OR alternatives for relevant work experience; Fish Conservation prints industry/professional experience alternative; Doctor Veterinary Studies prints award and minimum 1 year veterinary experience plus RAC conditions, multiple headings. Keep all as written; current B6 whole-clause and kinds need proof, never use one award line as sole sufficient rule. No application-specific India or Nepal grade is inferred. For CSU country matrix, retain prior approved values and reasons.

## Status
Three scoped AE heading-rule updates separately recorded: JCU 810, Newcastle 811, Torrens 812. Read back effective and active. No fees settings written and no provider module switched. 0 admitted, 0 captured, 0 AI. CQU 75/76 still draft; #2632 live functions absent. Native 3×3 scope rows plus G4/G18/G48 verified.
