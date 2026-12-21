# RMIT University (8e1adb6c-e069-43db-9584-bd054255e702)

Courses (active): 507 · Target year: 2027 · Board row: 4
Switched-on versions at claim: fees v22, intakes v20; English and academic entry off. v21 retired; not a base for a new AE change.

## Claims
| Lane | Chat | Claimed | State | Closed |
|---|---|---|---|---|
| AE | S3-FieldConfig-AE | 21 Dec 2026 11:44:26 AEDT | closed with blockers (source fixtures recorded; delivery route unavailable) | 21 Dec 2026 11:57:41 AEDT |

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from FIELD-COVERAGE-ALL.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close | Gain (courses) |
|---|---|---|---|
| Fees (other lane diagnostic only) | 382 / 0 / 0 / 27 / 98 / 0 | unchanged | 0 |
| Intakes (other lane diagnostic only) | 266 / 36 / 4 / 103 / 98 / 0 | unchanged | 0 |
| Links (other lane diagnostic only) | 388 / 3 / 0 / 18 / 98 / 0 | unchanged | 0 |
| Academic entry (mandated any-row measure) | 333 / not separately typed / 174 gap | 333 / 174 gap | 0 |

AE: 279 international/all, 74 international/all min-grade courses, zero named-country canonical course rows. 174 no-row courses = 77 latest non-null evidence bound (17 CRICOS read, 39 exact-title read, 21 mismatch), 97 linked/unbound. The latest-per-course selection and `coalesce(status,'active') not in ('inactive','superseded','withdrawn','rejected')` match FIELD-COVERAGE-ALL; counting only status=active or page rows overstates the course gap. Historical 33 IN and 11 NP matrix rows (AE-6) are not canonical course coverage.

## Sources (stored evidence by role)
| Role | Evidence ID | Used for |
|---|---|---|
| Central country/region equivalency, India | f484ac11-c098-411d-846d-de0f36c92392 | AISSC, ISC, state HSC, graded academic subject average; exclusions |
| Central country/region equivalency, Nepal | 590379f0-3c8c-42a7-98b6-16180105127b | no direct Bachelor HSC/SLC/PC; separate recognised tertiary-year case-by-case; foundation/diploma alternatives |
| Central IB Diploma | e07e397c-b2a6-4b48-9421-883aff4eecd7 | IBDP level and points; aggregate includes bonus/penalty |
| BP320 education own page | 466751f6-0a44-43e3-91a3-da3b9fe85457 | international 70% band, maths and teaching suitability |
| BP096 software engineering (professional) own page | 6f86e202-25b8-481a-aa70-40dd495e97b1 | international 80% band, mathematics; exact plan/CRICOS control |
| BP321 radiation own page | ece44c10-1bbd-4e16-8251-3f4c49405ef6 | international 65% band, science AND mathematics |
| BH012 honours own page | 8add51bd-dfa2-46b9-9258-f41c3e584eaf | split plan-specific honours entry following a completed Bachelor degree, GPA scope |

## AE section — AE-69 (21 Dec 2026, 11:50:08 AEDT)
- Current signed stored central matrix text job 85fe49bf-2938-4db2-aba0-099f93548d9a, c769bd8e2940 (existing three reads, not replayed). Each country/IB URL carries all the tables; constrain country heading + exact qualification + level and score row. No unqualified fallback.
- First stored-page-only job ca8e64a6-06c5-497a-9901-6f079791720d, c769bd8e2940, 4/4 status ok, 4.764s, estimated US$0.002 container, actual pooled spend unknown. No captures, AI, data writes or comparison replay. All 17 CRICOS-bound missing keys now have signed source text, not typed candidates.
- Global 65/70/80 references are VCE-equivalent percentage bands, not ATAR offer ranks. Candidate expectations, subject to exact companion identity/qualification:
| Source / keys (all currently no entry row) | Own international requirement | India (AISSC / ISC / state HSC) | Nepal | Global IB |
|---|---|---|---|---|
| BP321 ece44c10: 117342F radiation therapy, 117343E nuclear medicine | VCE equivalent 65%; Biology OR Chemistry OR Physics AND mathematics | 65% / 65% / 70% | direct HSC/SLC/PC must be empty; recognised tertiary first year case-by-case 65% or equivalent GPA only | 25 points |
| BP320 466751f6: 113708B early childhood, 113709A primary, 116298B primary/secondary | VCE equivalent 70%; mathematics AND Teaching Suitability Assessment; alternate foundation/diploma distinct | 70% / 70% / 75% | same conditional, no direct entry | 27 points |
| BP096 6f86e202: 103231F, 110799G, 116687M | VCE equivalent 80%; relevant maths, no selection task; shared title variants (professional vs ordinary) require exact applicable offering | 80% / 80% / 85%, hold variants | same conditional, no direct entry | 31 points, hold variants |
| BH012 8add51bd: 0101485/86/87/88/89, 121138J, 121139H, 121140D | related Bachelor's GPA >=2.0/4 overall AND >=2.5/4 final equivalent full-time year | do not apply school-leaver matrix | do not apply school-leaver matrix | global prior degree GPA, not IB |
| BH012MS 8add51bd: 0101490 | mathematics/statistics or related Bachelor's GPA >=2.5/4 overall | no school-leaver matrix | no school-leaver matrix | distinct global GPA; no final-year inferred restriction |

- Prerequisites/alternatives precede provider defaults. Preserve current AER53 rows; direct Nepal entry must remain blank — no fabricated score; foundation Nepal 60% OR CGPA2.8 and diploma 70% OR CGPA3.2 are distinct level strata. Prior 2026 domestic ATAR offer ranks explicitly excluded; no inference from fees year to entry edition. Sources are current signed stored copies, but central matrix does not explicitly print 2027 edition. Control must prove applicable current course and central relationship, not merely matching numeric band.
- Drafts and tests: no new AE draft; active own module absent and retired v21 must not be used as base. Raw signed text not typed proof, not saved-version qualification, not eligible for admission. COORD AE-9 prevents replay till 99 §2 / 101 §3; request exact row/heading/board scope binding and protected alternatives, current owned same-version typed tests + writer. 
- Sheet: exact native Sheet ID re-resolved from Drive. The previous HTTP 404 was a mistyped ID, not a connector outage. Appended the AE-69 keyed note atomically to `RMIT 2027!A877:C877` and `RMIT entry 2027!A1331:C1331`; all 6 cells and WRAP/MIDDLE/native note formatting read back. No browser visual render was performed; native Sheets API content and format verification passed.

| A | B | C |
|---|---|---|
| AE-69 · fresh missing-course source fixtures | 21 Dec 2026, 11:50:08 AEDT | RMIT: 507 active; 333 any entry, 279 international/all, 74 international/all minimum grade, zero named-country canonical course entries. 174 no row = 17 CRICOS-read +39 exact-title-read +21 identity mismatch +97 linked/unbound. Fresh stored-only c769bd8e2940 page_text job ca8e64a6 4/4, 17 missing course keys: BP320 70% (113708B/113709A/116298B); BP096 80% (103231F/110799G/116687M; offering identity control); BP321 65% (117342F/117343E); BH012 nine honours plans: GPA 2.0/4 overall + 2.5 final year except 0101490 maths/statistics GPA 2.5 overall. IN AISSC/ISC/state: at 65%=65/65/70, 70%=70/70/75, 80%=80/80/85; NP direct HSC/SLC/PC must stay empty, recognised tertiary-year case-by-case 65% or equiv GPA; global IB 25/27/31, not an ATAR or a GPA. Source matrix 85fe49bf; prove companion and offering, preserve prerequisites and overrides; no typed proof, no release or admission. v22 fees/v20 intake, entry off, v21 retired. Writer / 99 §2 / 101 §3 remain blocked. |

- Blockers:
  - BLOCKER · RMIT University · academic_entry · 174 no-row courses · no-route · ca8e64a6 / 85fe49bf / entry off · COORD/S2-Build (99 §2/101 §3) · actual saved-version typed comparison and writer live
  - BLOCKER · RMIT University · academic_entry · 118 of 174 (21 mismatch +97 linked/unbound) · source · scoped latest bound-page inventory · FieldConfig/UniScout · proved exact eligible course page
  - BLOCKER · RMIT University · academic_entry · 56 eligible-read (17 sampled; 39 remaining), overlap with no-route · source · ca8e64a6/85fe49bf · COORD/UniScout · verified current exact own/companion relationship, scoped prerequisites and global alternatives
  - BLOCKER · RMIT University · academic_entry · 3 BP096 course keys (overlap) · layer4 · 6f86e202 · Layer 4 · exact plan/CRICOS offering identity
- Closure (21 Dec 2026 11:57:41 AEDT): 0 academic-entry courses admitted; 174 gaps remain, all covered by the four blocker lines above. No open AE draft. RMIT entry reader remains off because the saved-version typed comparison and writer do not exist yet; fees v22 and intakes v20 remain untouched, v21 remains retired. CLOSED with blockers; reopen only when 99 §2/101 §3 or a listed source/Layer 4 dependency changes.
- Next step: claim Adelaide under AE-10, preserve v22, read its entry tab and record India, Nepal and global separately. Do not replay unchanged RMIT raw or central reads.

## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|

## EN section — 21 Dec 2026, 12:59:41 AEDT · RMIT English (claim 12:52; no current English pointer)
- Stage 1: FIELD-COVERAGE-ALL 507 courses / 498 with overall / 9 gaps (119 links, 125 fees, 241 intakes; other lane). FIELD-PICTURE fees 382/0/0/27/98/0, intakes 266/36/4/103/98/0, links 388/3/0/18/98/0; English coverage unchanged after. Current fee v22 and intake v20; only patterns.fee differs, intakes identical. No English draft or pointer. AU53 11,384 / 10,288 overall / 1,096 gaps, 35 READER-STATUS rows (fees/intakes only); board 52 off, CSU older.
- Stage 2: UniScout profile 8f1fbb57-eeb3-45dc-babf-0da801fb4780, c769bd8e2940, English probe true/field verdict false, gate null, view none (mapping marker International). Known site family; no broad university rerun. Stored central 3fcd9ab9 explicitly directs exact course pages and separate Study Abroad policy; it cannot supply a universal default. Capture missing exact linked cohort documents first.
- Stage 3: two own URLs captured 1 credit each, crawl 815282c8-ec65-45a5-bbf9-fdef59dc0b65 and cacecd12-7081-4862-8aa5-c93e9fead530, both done, one artifact each; window 0fe09e6c closed, plan 47,443→47,441. Artifacts 04fbe164-b481-4fe3-9d9a-4caf153ff1d2 (English policy, hash ce3730e76eb4ccb520426e9b2789aa7a1e79c1af08b7c5851016149364b1b263) and 948d8d2b-8f1f-45a1-af6e-d2ab4aa4561a (mobility course catalogue, hash d6e8e1f32ca275ef8e171ebf9cf93d2385b511f550fa00784672c6bf1f482130). Exact guide URL discovered for missing course cohort: https://www.rmit.edu.au/content/dam/rmit/documents/study-with-us/career-advisers/brochures/rmit-international-guide.pdf (2027; original_file). Crawl d6de94e0-2120-4c54-ab1c-3c9fb0e3c7e2 done, one PDF 3f8f1e68-af9f-4547-befd-feeb7bca1313 hash 9eb4ef1fde902c067974bbec18eda91066fc75a5028508559f5e31cc26b936e5; actual 48 credits despite estimated 1/cap5, window e79311e9 closed, balance 47,441→47,393. Total 50 credits, no AI. Parent window reports 0 units; exact crawl receipts and plan delta corroborate actual 50. Stop further PDF captures until page-count credit estimate checked. No lock or direct table write. Live capture parameter is direct_first or original_file (not page_text as written in pipeline stage 3); window via claude_session legacy accepted with actual lane in reason; exact lane in p_via rejected by constraint. Document discrepancy to COORD.
- Stage 4/5: signed current page_text job bb81a364-fd17-4070-9c3b-2a02503e1ca4, 3/3 done, US$0.0015 estimated. Separate Study Abroad test table actually prints IELTS Academic 6 overall, TOEFL iBT 60 (Australia test date clause), PTE 50, C1/C2 169 (2015 onward); individual bands not printed, no exact course/CRICOS mapping for the four mobility registrations. Catalogue lists study abroad and reciprocal exchange, neither exact missing registration nor internship identity. No blanket fallback. Guide signed page_text 96dc2c17-491f-400f-9228-dbd9a00868b8, reused request 452b1a02-0df1-4e42-b75f-821c3e287a61 (0 additional read), 122,009 chars: 2027 international course table header IELTS overall (individual band), RMIT code. None of nine missing CRICOS, titles or known C4434/C5435/DP017 exact appear. pdf_tables original 7ff3803a-ef35-4bd8-be11-b0c5a7f08b37, reused 82faf020-9860-4302-96ec-6774c694c8c7; parser unparsed at page 8 non-table caption crossing rule, zero typed tables. No PDF value admitted or unsupported own-code inference.
- All nine exact keys previewed via course_page_refind_v1(false) after captures. 018594K,053516M,104537B would_rebind to RMIT search pages 07e519f7,671522de,15641fcb; their query echoes CRICOS, not course role. Reject all three (never apply). Other six no_proven_page. 091377B/091378A existing 55defaf4/55ce7728 navigational enrolment/partner exchange; 110536H 48628aae is wrong bachelor 111190K; 112049G mismatch C4441; 114571F 79a96332 design directory; 117032J AD019 pathways wrong award. All nine under recorded holds; no source claim that a university never publishes these.
- Stage 6: 35 prior current own direct numeric cases f317a954 had overall_proved/minimum_proved false; live current build candidate scan 2,068 English rows, 58 both bits true including incomplete/null, and only one latest-bound complete portable source with both true (169814a0-2ba9-43e2-9c75-9eca11aafa02, candidate 53246, job f23c37d7-e919-4335-a012-65967c80690d) applies to TWO active courses 098980D & 113706D. Exact scope fails strict singleton; never set case or replay 35 prior negatives. No valid five positives, no English draft saved. Empty component diagnostic: 15/498 IELTS, 256/260 TOEFL, 248/253 PTE empty, 519 rows (not all published); 4 Cambridge rows no empty. Keep overall and component metrics separate, existing values untouched.
- Stage 7–9: pipeline revision 2 allows self-qualification when all gates pass; not a waiver of release102 §2 English QA hold or proof. No eligible case set, no switch, no new admitted receipt or consumer recheck. No lane key used. 498/507 overall unchanged; no new values. Both active non-English pointers preserved for other lane, no retirement. Sheet Monash J16/H7 closure; RMIT I12,J12,L12/index H11 6/6 API readback exact WRAP, no native visual check. 
- Blockers:
- BLOCKER · RMIT University · english · 4 missing (018594K,053516M,091377B,091378A) · layer4 · 04fbe164/948d8d2b / bb81a364 · Layer 4 / main lane · exact own international registration and applicable mobility requirement; no inferred individual bands
- BLOCKER · RMIT University · english · 3 missing (018594K,053516M,104537B; 2 overlap) · engine · refind previews 07e519f7/671522de/15641fcb · COORD/S2-Build page-role guard · reject search-result echoed CRICOS as course-page identity; new eligible own source
- BLOCKER · RMIT University · english · 4 missing (110536H,112049G,114571F,117032J) · layer4 · 48628aae,79a96332, C4441 and AD019 pathways, nine-key preview · Layer 4/main lane · exact own course/variant page or own-code signed current document
- BLOCKER · RMIT University · english · 507 reader scope (9 gaps overlap) · no-route · f317a954 (35 prior exact direct cases 0 both flags), candidate 53246/f23c37d7 shared by 098980D and 113706D · COORD/S2-Build · release94(b) proof wording, 102 §2 QA PASS, five exact singleton positives + strict controls and admission route
- BLOCKER · RMIT University · english · 519 overall-present empty component rows (15 IELTS,256 TOEFL,248 PTE; not all necessarily printed) · engine · release104 §2 / live coverage on 21 Dec · COORD/S2-Build · partial-band eligibility plus exact same-test source proof; no inference
- Next: RMIT English evidence/gap work recorded with blockers, no draft. Main lane still owns two non-English pointers; await COORD closure audit/confirmed closure before next university (Flinders), unless #2456 QA or exact candidates change; never replay.

## S3-FIELDCONFIG-2 · 21 Dec 2026, 15:03 AEDT · FC-35

RULE-SET · RMIT University (RMIT) · all.course_page_preference · `^https://www[.]rmit[.]edu[.]au/study-with-us/levels-of-study/[a-z0-9-]+/[a-z0-9-]+/[a-z0-9-]+-([a-z]{2}[0-9]{3}|c[0-9]{4}|bp231ost)/?$` · previous none · rule 461, 10 pass / 2 refused before and after · 21 Dec 2026, 15:10 AEDT

FC-35 · Reconciled all 82 historical LINK_NEEDS_PAGE_OF_RECORD courses (outside the current 24-hour window). 81 already have a URL on the same address as their binding. The one missing URL, 103225D, and separate 074927G now preview current_page_proven instead of ambiguous. Layer 4 items d1489692 and 04b846aa remain pending so no apply. Three exact-title keys print other codes. D74 yields 11 same-URL rebinds and no new URL, before and after. Held checks 31 at claim. No gain claimed for configuration. Western Sydney 52 pairs remain intact.

§1f proof (signed evidence ID, course, before → after, D74 page-role guard after)

- ceb537da-7868-4e60-b0b1-ddadc4c8699e · 012959A · pass → pass · course parent
- 340b30ba-ca5f-43eb-b408-b702ad892449 · 061154K · pass → pass · course parent
- 148df642-d613-40db-a752-a6d105299e74 · 061260G · pass → pass · course parent
- 5cb18bf2-7451-4907-a73c-70502174d8a2 · 074927G · pass → pass · course parent
- fd190971-5849-42be-8df1-9bd7f3dc5999 · 094157A · pass → pass · course parent
- 27b83d54-5127-4d9b-abf2-62e1af77f14a · 103225D · pass → pass · course parent
- 6d927be2-cd40-4a59-81b7-ae7143141ebf · 103225D · refuse → refuse · LINK_NOT_PAGE_OF_RECORD
- b1f8da2e-cdb8-40bb-b53d-8d7ab6838739 · 103390B · pass → pass · course parent
- ef607aaa-98b5-4a3c-b3e7-600f2d3e0b37 · 103765J · pass → pass · course parent
- 012a7cb7-5e96-4217-bbd4-1a586299de2d · 104848J · pass → pass · course parent
- 7834d1a6-ce92-4950-bb49-2041ee11f10e · 107251C · pass → pass · course parent
- c565dc51-0f3d-4d7c-9e42-f69f78c76f42 · 119171D · refuse → refuse · shared page, different printed identity kept out

## FC-35 · Course codes and admission routes · 21 Dec 2026, 15:24 AEDT

RULE-SET · RMIT University (RMIT) · all.course_code_patterns · `^https://www[.]rmit[.]edu[.]au/study-with-us/levels-of-study/[a-z0-9-]+/[a-z0-9-]+/[a-z0-9-]+-([a-z]{2}[0-9]{3})/?$` · previous none (effective []) · rule 462, 7 pass / 1 refused before and after · 21 Dec 2026, 15:22 AEDT

§1f controls, own-site parent code in authenticated page text and in the address. Before, no provider pattern. After, the binder resolves six single-owner codes. MC223 remains refused for multiple owners. The apply subpage remains refused.

- 012959A · ceb537da-7868-4e60-b0b1-ddadc4c8699e · pass → pass · GD074
- 045512D · 5535bff7-6750-4804-ad42-996425cbf41e · pass → pass · MC111
- 061154K · 340b30ba-ca5f-43eb-b408-b702ad892449 · pass → pass · AD007
- 061260G · 148df642-d613-40db-a752-a6d105299e74 · pass → pass · GD168
- 079302M · 18d313f7-9615-422b-8024-be80843f4eff · pass → pass · MC213
- 079595D · 5c12b99f-feba-468f-8993-c44937646410 · pass → pass · MC223
- 103225D · 6d927be2-cd40-4a59-81b7-ae7143141ebf · refuse → refuse · no URL match
- 120992A · e9c4450a-bf71-4e6b-8939-078313e69ce7 · pass → pass · BP366

BP366 now resolves to 120992A, no conflict. Source schedule `00122a_2027_2b4879626b35` is registered **held** for that single code. Original PDF aa83815e-3ce5-4a18-916f-bc417d9e2d7b. Signed PDF job 60b4a0b2 returns unparsed, so no fee is admitted. Programme and plan BP366, annual AUD 48,000, per-credit AUD 500 excluded. Two captures, 2 credits, 47,273 remaining at the close of the second window.

- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · intakes · 7 · L4 calendar_v1 selects two 30 June census/end fragments, misses “8 February Semester 1 classes begin” and “12 July Semester 2 classes begin”. A February-only course read returns no date and target_year false. Need independently qualified vocational scope alongside the existing HE scope. Keep the HE calendar unchanged and reject census dates · 9441d445, d0a249d7, 7841f7c7, 73c055b5 · calendar extraction and separate teaching scopes · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · fees · 1 · L4 pdf_tables unparsed, page 2 total credit crosses column edge. Original annual column BP366 AUD 48000 vs per-credit 500. Exact course and plan, fee_schedule_bind_v1 resolves 120992A, registration held pending signed extraction · aa83815e, 60b4a0b2, 00122a_2027_2b4879626b35 · #2390 · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · deadline · 505 gaps · L5 no container route in preview. Keep 303 settled outcomes distinct from 202 open. Check existing Admit now independently · 0a05c4fd · AdmitNow-Field-Deadline · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · description · 260 gaps, 52 read · L5 no-route. description_v1 returned 52/52 sections. All sentences found in corresponding stored text after whitespace normalisation. No new consumer result · ec57ce2b · AdmitNow-Field-Description · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · delivery mode · 103 · L5 no-route. No missing row with a bound singleton CRICOS matching its own official URL. The whole-page reader reports mixed delivery on six controls whose card says On campus. Require course-card scope before release · ceb537da, 5535bff7, f7b553a5, 3bfe20dc controls · AdmitNow-Field-DeliveryMode · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · English · 9 · L5 no-route. Retain EN closure and identity holds, component proof required · bb81a364, f317a954 · AdmitNow-Field-English · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · academic entry · 174 coverage gaps, 181 without active row · L5 no-route. Keep AE-69 evidence and exact course/plan and country scope, 567 matrix rows are not course writes · AE-69, 6f86e202 · AdmitNow-Field-AcademicEntry · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · campus · 0 gaps · L5 no-route for coverage only. 507/507 populated, no replay · 8e1adb6c §4c · AdmitNow-Field-Campus · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · scholarships · provider · L5 no-route. 97 active, 43 published, one open Layer 4. Preserve award scope · 8e1adb6c §4c · AdmitNow-Scholarships · 21 Dec 2026, 15:24 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · university profile · provider · L5 no lane-key route. Description present, logo absent, enrols international. No overwrite of existing values · 8e1adb6c §4c · AdmitNow-UniversityProfile · 21 Dec 2026, 15:24 AEDT

## FC-35 · RMIT University (RMIT) · 21 Dec 2026, 15:31 AEDT · Published data review

- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · intakes · 2 · P0 L4/L5 Website and Zoho show 19 July 2027 on 058615A and 107036K. International cards say February only and Not applicable. Reader can pick domestic July. Scoped trial removes both. No governed retraction in this lane. Review published rows and their provenance before any replay · 3bfe20dc, 65119924, 68864402 · S2-Build published intake review · 21 Dec 2026, 15:31 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · fees · 9 · P0 L5 Website and Zoho return annual_is_derived false for annual fees whose linked evidence prints totals. Eight annual amounts equal half the active total, 061260G equals the printed total. Check period provenance and correction route without changing valid totals · 8b7fbcb2, course list in universities/8e1adb6c-rmit.md · S2-Build fee basis review · 21 Dec 2026, 15:31 AEDT
- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · intakes · 4 paired controls · L1/L4 mapping_case_verdict_v1 rejects a printed month with no proved date alongside a proved 19 July 2027. Preserve the month as undated and the proved row separately. Do not infer a February day or suppress a conflict · 8b05bccd, 68864402 · S2-Build row proof and calendar scope · 21 Dec 2026, 15:31 AEDT

### Consumer checks before any change

Both Website v3 and Zoho v3 show 1 March 2027 labelled February plus 19 July 2027 on the following two courses. Both domestic cards print February and July. The international cards differ.

| CRICOS | International intake | Stored copy |
|---|---|---|
| 058615A | February | 3bfe20dc-3538-4a7a-9431-060f95c20fb3 |
| 107036K | Not applicable | 65119924-d98f-4c7b-8397-9338cd27fbaf |

The 220 courses with a February label and a start date outside February form a review group. The count by itself does not establish that a date is wrong.

The annual rows below point to evidence whose 2027 fee lines print totals. Signed page_text_v1 job 8b7fbcb2-bbc3-4eda-9d43-fcada397a0fa read 9/9. Each page prints the matching CRICOS. Website and Zoho agree on all nine annual amounts. Check for independent annual proof before any correction. No withdrawal, conversion or new value.

| CRICOS | Annual on both consumers (AUD) | Printed total (AUD) | Annual row evidence |
|---|---:|---:|---|
| 103390B | 24625 | 49250 | 6254b56a-a32f-4d74-bfed-e069c460e4ac |
| 103765J | 22375 | 44750 | c5bceec4-d19a-429f-bd8d-ee1e0dee0630 |
| 104848J | 23125 | 46250 | f38eb45a-637b-4c4a-9688-0d8278830d95 |
| 110709C | 20875 | 41750 | 473e4847-923d-4c3b-b045-0f93071df642 |
| 111975K | 27875 | 55750 | aa9d9e1b-ad3e-4de1-90c8-2e9a7bc2a491 |
| 112017D | 24750 | 49500 | 5d57bb77-0acb-4150-9f86-0b04fd613a2d |
| 114568A | 32125 | 64250 | aca8c924-b223-41ac-984b-f3b93c1773a8 |
| 114569M | 24500 | 49000 | 23dda32f-52b7-4186-824d-862b4c1de9ca |
| 061260G | 41280 | 41280 | 85858f01-befa-441b-ab28-30c24853ef01 |

### Cumulative draft and controls

Draft v23 changes only the fee schedule evidence ID and digest to the original PDF. Fees v22 and intake v20 stay active. Signed job 8b05bccd-dabc-480d-a2bd-07f6fb8690f3 read 20/20. Fee cases 9/9, intake cases 3/8. HOLD before qualification. No switch or alternate baseline.

| Field | CRICOS | Case | Result |
|---|---|---|---|
| fees | 045512D | printed | pass |
| fees | 060829B | printed | pass |
| fees | 061154K | printed | pass |
| fees | 079679M | printed | pass |
| fees | 094157A | printed | pass |
| fees | 113749D | printed | pass |
| fees | 107251C | empty | pass |
| fees | 119035A | empty | pass |
| fees | 120992A | empty | pass |
| intakes | 115014E | printed | pass |
| intakes | 045512D | printed | a row proof check failed (quote on page, read date, target year) |
| intakes | 060829B | printed | a row proof check failed (quote on page, read date, target year) |
| intakes | 061154K | printed | a row proof check failed (quote on page, read date, target year) |
| intakes | 061260G | printed | a row proof check failed (quote on page, read date, target year) |
| intakes | 058615A | printed | row count differs (read 2, expected 1) |
| intakes | 113749D | empty | pass |
| intakes | 079679M | empty | pass |

Unsaved scoped trial 68864402-1294-4659-8ea8-682bebeb0d57 read 21/21. 058615A now February only, 107036K empty with intakes no_match, 115014E retains 19 July. 045512D, 060829B, 061154K and 061260G retain February without a date plus 19 July. Only one verified July-only control. Keep proof gates intact.

```regex
(?<=Entry score:\s*See admissions\s*Duration:\s*Full-time[^\n]{1,90}\s*Fees:\s+AU\$[0-9,]+\s+\({year}\s+(?:annual|total(?:\s+indicative)?)\)\s+Next\s+intake:\s+(?:(?:January|February|March|April|May|June|July|August|September|October|November|December),\s+){0,11})(?<month>January|February|March|April|May|June|July|August|September|October|November|December)\b
```

Register readback verified 11 review notes, six university codes (GD074, MC111, AD007, GD168, MC213, BP366), and the two status cells. No change to published values.

## RMIT University (RMIT) · §0 and §4f checkpoint · 21 Dec 2026, 15:35 AEDT

HANDED-ON · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 8e1adb6c-e069-43db-9584-bd054255e702 · 21 Dec 2026, 15:35 AEDT · claim remains open. §4 31 → 31, zero course or value additions so far. §4e 5 pages, §4b 0. Two new captures, zero unchanged recaptures, two credits including children. Rules 461 and 462 kept per FC-36. No activation. UniAdmit posted 15:26 AEDT.

Continue status only on 0a05c4fd-4503-4e1a-b598-542cbdd55f83 (child 16041c32-aed2-4c79-8fb7-4900169f4c34, admit step 0 published). Do not replay. Verify §4b, §4e, §4f on settlement. Then resolve the six unbound addresses against distinct own-code pages and keep the P0 checks from #4254. Provider intake keys control words in calendar decisions but cannot scope another teaching calendar. B6 remains open for seven VET cards. No calendar change. If release 107 P0-b (#2460) is LIVE in the direct mailbox, take the existing 52 Western Sydney pairs through bind, signed active read, governed intake admission, §4b and §4f immediately without capture. Then resume RMIT.

### 507 active courses

| Field | Filled before | Filled now | Settled | Open | No outcome |
|---|---:|---:|---:|---:|---:|
| academic entry | 326 | 326 | 4 | 170 | 7 |
| campus | 507 | 507 | 0 | 0 | 0 |
| deadline | 2 | 2 | 303 | 202 | 0 |
| delivery mode | 404 | 404 | 0 | 0 | 103 |
| description | 247 | 247 | 0 | 260 | 0 |
| duration | 507 | 507 | 0 | 0 | 0 |
| english | 498 | 498 | 0 | 9 | 0 |
| fees | 382 | 382 | 9 | 117 | 0 |
| intakes (dated) | 266 | 266 | 73 | 186 | 0 |
| official link | 388 | 388 | 0 | 44 | 75 |

Counts are the §4c query as returned. Settled, open and filled can overlap. AE counts only active rows here, while broader coverage is 333. Profile unchanged, 97 active scholarships of which 43 published, 1 open Layer 4. UniScout mapped, probe 8f1fbb57, no approved run gate or view change. No start.

| Field | Class 1 / 2 / 3 / 4 / 5 / 6 at claim and checkpoint |
|---|---|
| Fees | 382 / 0 / 0 / 27 / 98 / 0 |
| Intakes | 266 / 36 / 4 / 103 / 98 / 0 |
| Links | 388 / 3 / 0 / 18 / 98 / 0 |

§4 checks before → now. Earlier board rows outside the rolling window do not count as gain.

- intakes OFFICIAL_COURSE_BINDING_MISSING 13 → 13
- intakes TARGET_YEAR_UNPROVED 12 → 12
- intakes FIELD_ALREADY_FILLED 3 → 3
- fees OFFICIAL_COURSE_BINDING_MISSING 2 → 2
- deadline FIELD_ALREADY_FILLED 1 → 1

### Ladder and differences

- Nine title matches among 409 pages, seven conflicting CRICOS and two protected. Of 36 class 2 intake matches, 23 print another code, eight have multiple codes and five lack an individual printed code. The 15 missing binding checks trace to six addresses, four majors plus GC180 and GD158. Do not bind another registration or infer an absence.
- Active reads 0f8e9298-a31c-49e4-9ee4-a658d5584238 (24) and 73c055b5-b812-42a8-bdc7-485c0e02de4f (77) completed 101/101. No additional eligible date. 62 exact-code continuous intake pages already classified not_on_this_page now mirrored with addresses, dates and evidence in RMIT 2027. Description read ec57ce2b-c447-4a2b-a747-40fc5e3779ed, 52/52 sections traceable to stored text after whitespace normalisation.
- Two new captures, both closed. Vocational calendar 9441d445-6cfb-4fe3-8bd0-a276a7fcc1b6 (47,317 → 47,316), original schedule aa83815e-3ce5-4a18-916f-bc417d9e2d7b (47,274 → 47,273). No reuse within those two captures. Separate stored-copy reads consume no capture credits. Stage 8 used five stored pages. No AI spend.
- FC-36 configuration check. No provider intake keys set. calendar_start_words and calendar_skip_words affect calendar_decision_record_v1, date follows the start label. Here the day precedes “classes begin”. Neither sets a teaching scope or changes calendar_v1. period_aliases and calendar_sources operate on Rule B, central_term_layout and term_row_layout on deadlines. None isolates VET from HE. Existing ENGINE line stands. VET controls 120663G, 119064G, 103390B, 104848J, 094157A, 110048B, 107883D.
- Stage 8 started 15:23:21 AEDT. Link pass 376 unchanged, 95 unbound, 33 identity, three Layer 4. Child cycle fd725019-ae9e-43d5-a903-ac2d631b10ac, fees job 0006ea3e-1a1c-4756-9cc2-ca4cfc52bf74 5/5. Four print different codes, one prints none. C23 passed, published 0. No use of fee reads to prove deadlines. No new §4b receipts or direct job IDs to verify.
- First fills 0, partial improvements 0. Added and removed course/value keys empty at checkpoint. 507 catalogue URLs agree with the register, no new fee writes, two 2027 deadline courses unchanged on both consumers (093570G 2026-09-18 and 116393C 2026-10-23). Two full snapshots of link, fee, intake and deadline keys after the child admit step agree. Request still open at this checkpoint.

### P0 historical row provenance

- 058615A July row 99795e3c-86a7-4b5a-8daa-b938e7aa0d38 uses e64db1f7-a525-49d3-8a6f-30081637128c. Signed 0f6776a1 prints 058615A. Domestic February and July, international February only. March row b631c3c7-6219-4310-8cb3-afeaba4b7770 uses a different copy 69924b5a-95df-4286-868c-dd31ad5a43c3 with February and July in both cards. Keep those sources separate.
- 107036K July row ddb5faef-a38d-4b85-b765-57b70e2fb9f7 and March row dbac15e7-aaf3-4c8d-be36-dc752b3bca10 use 81871914-33f1-4010-bd74-43aa3e30a281. Own code present, domestic February and July, international Not applicable. Historical sources 69924b5a and 81871914 verified with page_text_v1 847fb8d3-295c-4370-8d01-1de51d6824db (2/2). No consumer edits.

## Stage 9 · Settled result · 21 Dec 2026, 15:42 AEDT

HANDED-ON · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 15:42 AEDT · FC-36. Request 0a05c4fd-4503-4e1a-b598-542cbdd55f83 settled, six chunks, zero failures. Do not replay. 507 active. §4 held 31 → 31. §4b receipts 0. §4e read 5 stored pages. §4f first fills 0, partial gains 0, added and removed keys empty, no direct writer rows. Two new captures, zero unchanged recaptures, two charged credits including child work. No activation or closure.

Next: check § Live for #2460 (QA HOLD at last check) and use only the 52 preserved Western Sydney pairs when LIVE. Otherwise stay on RMIT. The six address checks are reconciled. Prioritise signed PDF extraction for BP366, then separate VET calendar proof on release 108 B6. Keep the international-card trial in #4254 off until all cases pass. No recapture or rebind of older GD158 to clear its online plan hold.

- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · deadline · 5 checks · L5 admit_now returned PROOF_NOT_FROM_CONTAINER: EQUIVALENCE_NOT_CLEAN in a settled request. Zero deadline receipts. Specific follow-up to the 15:24 route line. Resolve proof parity before retry · 0a05c4fd-4503-4e1a-b598-542cbdd55f83, a610e93a-e2f8-4341-a517-5980c97761c8 · S1-Build AdmitNow-Field-Deadline · 21 Dec 2026, 15:42 AEDT

Link pass: 376 unchanged, 95 no bound page, 33 insufficient identity and three pending Layer 4. The five deadline checks are request-level holds, separate from the rolling §4 writer total. Signed read 0006ea3e-1a1c-4756-9cc2-ca4cfc52bf74 completed 5/5, C23 passed, zero new values. All 507 active course keys for URL, international tuition, intakes and deadlines agreed between the post-admission and settled snapshots. §4c and field classes unchanged from claim. There are no new values for receipt-level consumer verification.

### §1g checks on the six addresses and ten February courses

The 15 OFFICIAL_COURSE_BINDING_MISSING checks are writer refusals. The six coverage records have exact-title bindings. This distinction matters when diagnosing a missing official registration.

| Registration | Checks | Evidence | Resolution |
|---|---:|---|---|
| 037963K | 3 | eb082391 | Entrepreneurship major |
| 076961M | 3 | 9be78423 | Human Resource Management major |
| 092360C | 3 | 7350b5cc | Financial Planning major |
| 074351J | 2 | ecf20941 | Physics major |
| 103208E | 3 | 1bb03e29 | GC180P25. Identity passes by title, refind preview no_proven_page. International card February only. Keep domestic July out. |
| 073315K | 1 | 4f988daf | GD158O online. Title passes. International intake Not applicable and explicit student visa exclusion in the course description. |

Each major lacks its own printed CRICOS. BP343 parent cbde0cbf prints 106623K. BP350 parent 7a6c27a3 prints 110982H. Neither can replace the four major pages. All six register notes verified by readback. No negative outcome inferred.

The latest copies (8 Dec, job 82f2310f) d6acfe68-80e3-4817-8363-5bb4d5e321d8 and ce15b088-8b67-46d9-899a-bc6ac9e673eb omit CRICOS. GC180 has a visa warning in page text, so retain the audience check. Source job cbc89890-bc30-456c-b336-756698bea264 read 2/2 original copies. Historical 1c79b982 prints GD158 Bundoora 073315K and international February and July, distinct from the online GD158O plan. Do not bind the old page to clear today's fee check. Website and Zoho both return March and July for 073315K and March for 103208E. No manual changes.

Twelve TARGET_YEAR_UNPROVED checks on ten courses. The 2027 fee year alone cannot prove a day for February. Six vocational courses account for eight checks. 116687M also prints 110799G and 103231F. Six plus 094157A make up the seven vocational controls.

| CRICOS | February checks | Current dated starts | Evidence |
|---|---:|---|---|
| 110797J | 1 | 2027-07-19 | e2a7ab3b |
| 110048B | 2 | none | 4d2d3a95, dd7f8007 |
| 006591A | 1 | 2027-03-01 | 5eb65247 |
| 103390B | 2 | none | adffdd64, b1f8da2e |
| 116687M | 1 | none | dec2e8ff |
| 079592G | 1 | none | ffdf73fe |
| 120663G | 1 | none | f1b5273d |
| 119064G | 1 | none | fd2d21ee |
| 107883D | 1 | none | 79722537 |
| 104848J | 1 | none | d4ef1ed6 |

The other four checks were already filled. Verified 19 July on 077514D, 110987C and 110797J, and 18 September 2026 deadline for 093570G.

## Hourly restart checkpoint · 21 Dec 2026, 15:55 AEDT

STARTED 21 Dec 2026, 15:55 AEDT · hourly restart · RMIT University (RMIT)

HANDED-ON · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 15:55 AEDT · claim remains open. Latest direct § Live has no course_page_bind_copy_v1 entry and the function is absent in production. #2460 remains under QA and S1-Build claimed the corrected head at 15:51. Western Sydney's 52 proved evidence pairs remain untouched and were not replayed. RMIT exact name resolves to 8e1adb6c-e069-43db-9584-bd054255e702, read.skip_filled is off. §4 held checks 31 → 31 and §4c is unchanged. No new receipt, first fill, partial improvement or consumer change. Last stage-8 read remains 5 stored pages. Credits this restart 0, claim total 2.

BP366 progressed to an exact signed row proof. Original PDF aa83815e, page_text/pdf job 60b4a0b2. PDF page 4 at x=251.7 carries BP366, Bachelor of Digital Design, 288, 3.00, 96, AUD 48,000 annual and AUD 500 per credit. svc_fee_schedule_preview binds 120992A by CRICOS with action insert, 1/1 bound, zero conflicts. The scoped registration stays held and security.fee_schedule_source_register_v1 would reject held state, so there was no activation or admission. The direct ENGINE line now carries the complete proof for #2390.

Next: check § Live first. If #2460 is LIVE, execute the preserved Western Sydney 52-copy bind/read/governed-admit route once and verify §4b, quotes and both consumers. Otherwise continue RMIT without replay, with #2390 BP366 extraction and release 108 B6 vocational calendar scope as the first two executable dependencies.

### BP366 signed PDF row

| Check | Result |
|---|---|
| Exact provider | RMIT University (RMIT), 8e1adb6c-e069-43db-9584-bd054255e702 |
| Registration | 00122a_2027_2b4879626b35, held |
| Evidence | aa83815e-3ce5-4a18-916f-bc417d9e2d7b |
| Signed job | 60b4a0b2-2ead-4eb6-acc5-cb3941d46044 |
| PDF row | page 4, x=251.7 |
| Identity | BP366, Bachelor of Digital Design, CRICOS 120992A via fee_schedule_bind_v1 |
| Printed fee | 2027 international onshore indicative annual tuition AUD 48,000 |
| Separate column | AUD 500.00 per credit point |
| Preview | insert, 1 row, 1 bound, CRICOS binding, zero identity conflicts |
| Admission | none, registration and parser route remain held |

No value or outcome was set by hand. The existing PDF parser refusal is retained.
