# N5 · Canada · International academic entry text

S4-FieldConfig · 02 Jan 2027 15:40:45 AEDT · claim [#9103](https://github.com/msinghbs-ai/coursefinder-admin/pull/9103) · release 708 · handover via COORD-S1 under release 713

**All three settings remain OFF.** Two named courses for S2-Acceptance to review for content only. No approval, qualification, activation, admission, link edit or capture. Victoria needs a stored course page with an unambiguous international section and proof of course identity.

| University | Courses | Bound courses | Address only | No tested copy | Distinct copies tested | Exact spans | Outcome |
|---|---:|---:|---:|---:|---:|---:|---|
| Alberta | 379 | 81 | 141 | 157 | 282 | 2 for one course | Drafts 615–617 for review |
| Lethbridge | 199 | 136 | 44 | 19 | 240 | 1 | Drafts 618–620 for review |
| Victoria | 234 | 143 | 3 | 88 | 162 | 0 | Blocked |
| Total | 812 | 360 | 188 | 264 | 684 | 3 | 0 ready |

The [course list](S4-CANADA-ENTRY-N5-CASES.csv) records all 812 active courses marked open to international students in the catalogue, including holds. No active entry text at baseline. A catalogue code identifies a row only. Both candidates matched by exact unique title at step 3. Check only the bound page for each candidate. An address control can never establish identity, eligibility or another course. Shared pages and alternate copies count once per evidence ID in the diagnostic. The absence of a tested copy does not establish that the university has no policy.

## Independent content review

**University of Alberta · Master of Science Occupational Therapy · ae5320c3-94ad-47f6-b254-a12700c5f321**

Copy `05d3c1af-1710-48d7-8500-b0d960ca173e`, start 4394, 3010 characters, 14 lines. The control `d42e0bdb-1c8e-4fa5-91d4-f9831fce6ade` gives the same span. The section runs from “Entrance Requirements” to “APPLY NOW” with the trailing deadline referral omitted. Verify the course and stream, the shared out-of-province and international allocation, Saskatchewan exception, prerequisites, test dates and full selection conditions. Never promise international places or extend this to another programme.

**University of Lethbridge · Master of Music · 72232ce5-aa49-47bc-bffb-a12700c5f32e**

Copy `6546133e-c7a3-4544-bd7f-8bc7027724bb`, start 3256, 561 characters, 5 lines. “Admission requirements” to “Application process” gives the minimum only. The international line refers applicants elsewhere. It does not prove all international conditions. Hold eligibility and any write. The same page separately requires a supervisor before application, creative documents and a portfolio, and calls for notarised English translations of foreign university documents in other languages. Verify all additional MMus requirements and the international policy before considering any use. Do not infer admission from meeting the minimum.

## Cases to keep empty

- Alberta · no other titles. Exclude shared MA/PhD blocks, provincial selectors and every international restriction in S2-Acceptance’s 15:21 ruling. Medical Laboratory Science (8ac099a7), Doctor of Medicine (4a318a0c), Radiation Therapy (30cfd3f6).
- Lethbridge · Master of Nursing `dc6ec83b` requires Canadian nurse registration. The work permit warning supplies no academic criterion. Master of Science Computer Science `e1fec09e` lacks identity proof. Exclude provincial selectors and other courses sharing a page.
- Victoria · Economics PhD `7be09eb2` and MA `6dbfcaa3` both lack identity proof and repeat “Program specific requirements”. A GRE condition about where a degree was earned does not select the international audience. Visa timing, navigation and minimum requirement referrals cannot establish entry text. Keep all 234 empty until a unique, course-matched international block is available.
- No other course, unbound control, closed or domestic-only offering, missing page or ambiguous audience may be used. COORD-S1 can route the no-copy list to S2-UniAdmit for source checks under existing authority.

## Reproducible checks

Three sequential stored-page jobs on `24c8a16be9c8` returned 337/337 successful items with no failures. Three further current Lethbridge bound copies already covered four bindings. The course list gives proof IDs, job references and hashes for all tested copies.

| University | New page_text_v1 job | Successful | Other locator outcomes |
|---|---|---:|---|
| Alberta | cd511ad7-94d8-4e8d-9f2a-04ea5169c3e2 | 81/81 | 170 NO_START_HEADING, 106 INTERNATIONAL_NOT_MARKED, 4 SKIP_LINE_INSIDE_BLOCK |
| Lethbridge | bd9936e3-8d5e-4f39-b9eb-ced86bf4bee4 | 113/113 | 161 HEADING_INSIDE_BLOCK, 72 NO_START_HEADING, 6 INTERNATIONAL_NOT_MARKED |
| Victoria | 88217b54-65ef-43aa-912d-8e0ed55ba424 | 143/143 | 95 START_NOT_UNIQUE, 66 NO_START_HEADING, 1 HEADING_INSIDE_BLOCK |

Signed page text supplied the inputs. The inactive settings have no signed end-to-end test route. These are content diagnostics using `aer_heading_section_mapping_v1` and `entry_clause_locate_v1`, with the fee patterns prefixed by `fee=` for the locator. Each returned span equalled the exact stored substring. The Victoria diagnostic required a unique “Program specific requirements” heading, “Completion requirements” stop and “international applicants” in the section. No Victoria draft saved.

For Alberta and Lethbridge the consecutive IDs are heading sections, fee-line exclusions and footnote markers respectively. Replaying the saved components reproduced all 522 outcomes, including all three exact spans. All six read back unchanged in draft with no reviewer and no activation. Under release 708 only COORD-S1 may switch after independent named content acceptance. A signed single-course read and another independent check must precede any wider use.

## Exact candidate spans for S2-Acceptance

### Alberta

> The Department’s minimum admission requirements are a four-year baccalaureate degree with an admission GPA of at least 3.0 on the 4-point scale from the University of Alberta, or an equivalent qualification and standing from a recognized institution. The admission GPA will be calculated on the last 60 units of graded coursework completed, or on the equivalent of the last two years of full-time graded coursework.
>
> The selection process is competitive and will be based on the GPA in the most recent 60 units taken prior to January of the admission year. Applicants are initially rank ordered according to their admission GPA. Applicants with the same GPA who have completed 30 units over two consecutive terms will be ranked above those who have taken fewer than 30 units. Preference will be given to residents of Alberta; approximately 15% of the available seats will be offered to out-of-province and international applicants. Seats will continue to be reserved for Saskatchewan residents under the interprovincial agreement with the Province of Saskatchewan, and will not be part of the 15% for non-Alberta residents.
>
> Activity courses in Physical Education, studio/performance courses in Fine Arts, practicum courses, pass/fail courses and seminar/research/thesis/ individual studies courses are not considered part of the required 60 units of admission requirements and are not included in the calculation of the admission GPA.
>
> With the exception of prerequisite courses, courses completed extra to degree must be undergraduate senior level (typically 300- and 400-level) to be included in the admission GPA calculation.
>
> Prerequisite courses are required: one Statistics course (3 units), one Human Anatomy course (3 units), and one Canadian Indigenous History course. Statistics and Human Anatomy must be completed within five years of the admission prerequisite deadline.
>
> The Canadian Indigenous History requirement may be fulfilled through the certificate version of the University of Alberta Indigenous Canada Massive Open Online Course (MOOC), or an academic equivalent (3 units).
>
> Where applicable, applicants must provide proof of English Language Proficiency (refer to English Language Requirement ). Any one of the following is acceptable:
>
> a minimum TOEFL (Internet-based) score of: For tests written before January 21, 2026: 100 with a score of at least 25 on each of the individual skill areas, or equivalent; or
>
> For tests written on or after January 21, 2026: 5.5 with a score of at least 5 on each of the individual skill areas, or equivalent; or
>
> a minimum Academic IELTS overall score of 7.5, with at least 7.0 on each band.
>
> All applicants are also required to submit the following:
>
> a curriculum vitae in a pre-set format (available for download with the Online Application for Graduate Admission),
>
> a description/evidence of suitability for this program and profession.
>
> In addition, applicants are required to complete an online situational judgement test as part of the application package.

### Lethbridge

> Applicants will meet the following minimum requirements to be considered for admission:
>
> Hold a baccalaureate degree (i.e. an undergraduate degree) in a related discipline from a recognized degree-granting institution
>
> Have a minimum grade point average of 3.00 (based on 4.00 scale) on the last 20 graded university-level term courses OR calculated on the most recently completed master’s degree if the applicant is applying for another master’s degree
>
> Demonstrate English language proficiency (ELP) for graduate students
>
> See International admission requirements
