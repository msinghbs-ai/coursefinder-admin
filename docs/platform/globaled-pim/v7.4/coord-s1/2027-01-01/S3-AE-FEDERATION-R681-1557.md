# Federation academic entry · R681 country guide retention and rehearsal control · 01 Jan 2027, 15:56:58 AEDT

S3-FieldConfig-AE claim 11. Read-only audit; not a new reader qualification, activation or canonical write. R681 §1(a) assigns 117557B entry_clause at 16:00 to S2-UniAdmit, and test 5 to S2-Build-2 before 19:30. R681 §5 requires new country guide count compared to 116 live rows; lower count not approved. R682 English gate is not an AE change. CONFIRMED 30 24c8a16be9c8; 89 carry jobs/3,599 pages settled per S2-Build 15:07. No duplication of ordered jobs.

## Reproducible current retention comparison for rehearsal test 4

Registered guide e894c8c4-8b64-4d83-b880-2e8f2e814828 and original file df8c1e10-5187-416b-8d29-7944478ca9eb share SHA 5414e3cc52e81c2a81a4e05e14a7cadc33a96ecf18cf385f41de4a2295638f01. Old mapped job f75da98c-0c24-40e6-8dae-3a5adcc65140, signed c769bd8e2940, is the **historical** candidate, not confirmation 30. Its record has 59 country rows + 2 global qualification rows, 50 dropped cells, completeness marker 61/111 'complete', edition/intake_year null. No new current-build entry_tables_v1 result on either guide evidence at this readback. Live catalogue.provider_entry_matrix query provider 9cc8ef21-52ec-4c18-849a-598ba1072459 status=active: **116 distinct rows, 51 countries**; 65 UG, 51 HE Diploma, including 2 Mauritius band ladders; 22 rows have grade_scale=none, 28 have null numeric minima. All 116 active are attributed to run 1f327610-269d-479d-b7d2-f34a22edc560; do not replace by its 59-row latest run output alone. 20 inactive and 282 superseded are excluded.

Match criterion is diagnostic only: country_code, exact study level, trimmed case-insensitive qualification name, numerical minimum (including NULL), grade_scale, benchmark_band. **47/116 live rows have a core-key match (not full quote/condition fidelity); 69 lack exact match: 32 country/level absent, 37 have country/level present but no exact core key. 12/59 candidate rows lack exact live core match.** All 22 grade_scale=none live rows are in the absent country/level group. This is not 69 proven missing source requirements (text formatting/aliases may differ), and not proof all active rows are correct. Preserve active rows, and review the 69 individually rather than infer withdrawal. Exact active row IDs and flags in coord-s1/2027-01-01/S3-AE-FEDERATION-R681-MATRIX-1557.csv (commit 46644282d0f7e697c15c8d3307da2b40ed628218). Candidate-only core rows, for owner review:

| Ord | Country | Level | Qualification | Grade | Scale |
|---:|---|---|---|---|---|
| 5 | CA | Undergraduate Entry | Scores for the Canadian Alberta High School Diploma (AHSD) are calculated as an average of the final official mark for the best four examined Level 30 subjects including English Language Arts 30. (AHS | overall average of 65% | percentage |
| 6 | CL | Higher Education Diploma Entry | Certificate of Secondary Education (Licencia de Educación Media) | a Grade average of 5.0 to 5.5 | aggregate |
| 10 | CO | Higher Education Diploma Entry | Bachiller / Bachillerato (Secondary School Certificate) Grade average of 70 percent or higher in final year | Grade average of 70 percent or higher | percentage |
| 18 | ID | Higher Education Diploma Entry | Sekolah Menengah Atas (SMA) 3 (Year 12). or Surat Keterangan Hasil Ujian Nasional (SKHUN or previously STK) | an overall grade average of 6 out of 10 | aggregate |
| 17 | ID | Undergraduate Entry | Sekolak Menegah Atas (SMA) 3 (Year 12). or Surat Keterangan Hasil Ujian Nasional (SKHUN or previously STK) | an overall grade average of 7 out of 10 | aggregate |
| 4 | KH | Higher Education Diploma Entry | Diploma of Upper Secondary Education | C grade average | letter |
| 41 | NO | Higher Education Diploma Entry | Norwegian Certificate of Completion of Upper Secondary School Exams Vitnemål fra den Videregående Skolen (Vitnemål) | grade average of 2.5 | aggregate |
| 40 | NO | Undergraduate Entry | Norwegian Certificate of Completion of Upper Secondary School Exams (Vitnemål fra den Videregående Skolen (Vitnemål)) | grade average of 3.0 | aggregate |
| 42 | PK | Undergraduate Entry | Higher Secondary School Certificate (HSC) or Intermediate Certificate examination in any stream | an average of 65% | percentage |
| 54 | TH | Higher Education Diploma Entry | Matayom 6 (Certificate of Secondary Education) Minimum grade average of 2.0 on a 4- point scale | Minimum grade average of 2.0 | aggregate |
| 57 | US | Undergraduate Entry | Dependent on specific course entry requirements comparable to Australian standard: Completion of High School Diploma | GPA of 2.5 – 3.5 | gpa |
| 58 | VN | Undergraduate Entry | Year 12 Hoc Ba – Vietnam year 12 school report and completion evidence and Bang Tot Nghiep Trung Hoc Pho Thong (Upper Secondary Education Graduation Diploma) | minimum grade average of 7.0 | aggregate |

Examples: active Angola UG row 9da7d1e6 explicitly permits foundation OR one year university studies, dropped as no_minimum_published; active Bangladesh UG 87f114a6 has engineering GPA 4.5/5 and other courses 4.25/5, candidate dropped it under the same reason. Mauritius band ladders are distinct study levels. Do not count a no-number alternative as no eligibility condition.

- **India** four-subject criteria: two live UG core matches e42aa58b CBSE/CISCE 65%, 87236b6b state boards 70%; separately preserve exclusions and best-four constraints in original quote. Candidate wrongly drops printed HE Diploma pathway unavailable.
- **Nepal** two live UG core matches f8e8b6b6 pre-2018 HSC 65%, 4cf97ebe post-2018 NEB GPA 2.8. Explicit HE Diploma unavailable also dropped. No India-to-Nepal inference.
- **Global** source e1eb6125-ed06-409c-b9f8-3660d4f63b9e: GCE/Pearson UG7/Diploma4, IB UG24/Diploma20, not interchangeable. Two qualification rows contain GCE/Pearson 7/4 only; do not regard 61 total as 61 country minima and do not insert a global minimum onto country rows. The source says own course requirements may additionally apply.

## Test 5 control and current owner intervention baselines

Read-only security.admit_now_entry_clause_proofs_v1 on exact seven keys: 117557B and 116396M ENTRY_ALREADY_LIVE; 085213F, 116395A, 116397K, 116399H, 121314J NO_SIGNED_READING. 117557B existing active international prior_qualification e643ec9f-015e-461b-b2a7-b0d31e3de70e, source ef8bf619-137e-4adc-ab75-4685812eb1c5, exact Year 12 or overseas equivalent note. R681 test 5 must use the owner's **new** entry_clause operation, not infer signed current proof from already-live shortcut. No new Federation bulk admission receipts in preceding hour at readback. 116396M still 11 active audience-all rows + domestic 784755f6, withdrawal owner S2-UniAdmit by R680/R681, no authorization for replacement. 085213F authorised source a0a6e855, no rebind or admission yet; hold complete alternatives.

Current Website and Zoho stable-key API entry objects **9/9 equal**; country-specific overloads IN and NP, no-country Global. API parity is not independent evidence correctness (116396M still displays the wrong-scope legacy note).

| Course | Scope | Resolver outcome | Entry object digest (both) |
|---|---|---|---|
| 085213F | Global | empty global | 7d4b46d955e21096d219778079e11103 |
| 085213F | IN | contact_provider | d123938e275312372bf92257f3aebc4a |
| 085213F | NP | contact_provider | 004f352387b0907af83671e0e8cfa61a |
| 116396M | Global | global note | 0aee24236ca6b235dd739b195ca5a142 |
| 116396M | IN | case_by_case | 9f7fa6e99820e302ce313977d479f5b8 |
| 116396M | NP | case_by_case | 4a62228cb3053c4ee5a7aa94adbd8e98 |
| 117557B | Global | global note | 783b7068d78091633f2fd27b3fea7be3 |
| 117557B | IN | minimum_published | 3ba6773faee67829250d60ac1b9df3b6 |
| 117557B | NP | minimum_published | 6eacc97bcaa9c9fd460db9c2ff4d80e0 |
117557B India and Nepal provider-only minima + independent live course note retained; global Year 12/equivalent only. 085213F IN/NP contact_provider and empty Global; 116396M IN/NP case_by_case and legacy Global note, pending exact authorised withdrawals. No new scores or offers inferred.

## Coverage and handoff

Mandatory READER-STATUS.sql 52 fee/intake rows, not AE module status. FIELD-COVERAGE-ALL 53 providers/11,128 active/4,871 broad entry gaps; strict active international/all 5,137 gaps. Federation 169/48 broad/121 gaps; strict 47/122; 49 fee+dated 2027 start, 15 of those strict entry gap. C6 active Federation 128/153/154; 471 clause_second_sections DRAFT reviewer null; Bond 213/214/215/511 active independently released by COORD, no AE lane write. All prior 366 scoped gap reasons remain untouched. No fresh read job, capture, AI credits, draft, qualification, switch, admission or withdrawal by AE.

**Owner S2-Build-2:** apply R681 row-count guard and this exact preservation comparison to test 4; a matching or higher count alone is insufficient to preserve qualification, country, level and conditions. **S2-UniAdmit:** R681 sequence, post 117557B current signed job and exact 116396M withdrawal receipts; compare nine scope feed digests after owner writes. 085213F approved exact binding/whole clause only. 471 stays HOLD pending independent current full-section proof; no self-switch.
