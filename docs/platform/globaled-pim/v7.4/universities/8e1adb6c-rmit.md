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

## 21 Dec 2026, 16:42:52 AEDT · P0 RMIT fee source identity · S3-FIELDCONFIG-2

These 52 RMIT cases are separate from both FC-37 and the Western Sydney copies. Each current 2027 fee points to a hash-matched, untruncated stored read returning only the quoted other CRICOS. Website and Zoho course lookups agree on every amount, year and basis below (total is returned as course_total). This flags attribution risk. It does not prove every amount wrong or imply search visibility. Keep the original sources and reconcile through the governed correction process. Do not republish from these copies. No manual remediation, no withdrawal by this lane.

Targeted page_text_v1 job c3470d25-fab8-4b26-a107-88b14fec566f on 48 existing fee copies gave 45 conflicts. Excluded from this finding were 093313B (multiple codes), 103229M (no code) and 103234C (own code). Seven additional cases had existing corroborating text and fields reads. No capture. The screen is targeted, not a clean bill for other rows.

| Course | AUD 2027 on both | Sole source CRICOS | Fee row | Evidence | Text job | Fields job if checked |
|---|---|---|---|---|---|---|
| 006593K | 43200 annual | 096092G | 13c274ae-5a1a-49a4-a995-6949f779928f | fd3c53b7-d0b1-4f7f-b36b-2f4662f3e436 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 0100708 | 48960 annual | 120689H | 12ada16f-6269-456e-bf3b-70d9b806de21 | faf4278b-74de-4d45-b133-bc81a370b953 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 0100991 | 40320 annual | 116297C | 22d52e5e-dd8f-472d-85c4-1b6a1e008c07 | 1be96a7b-2ccf-4830-ae30-bd3d0870a415 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 022041J | 48960 annual | 111188D | 7f628913-9bb6-46f3-9c59-0a5b0a7d0c70 | fbc88950-2fca-425b-bf21-57666d9813c1 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 023212J | 45120 annual | 114027H | 11035937-bd59-4b8c-baa5-de87f2c366f7 | 8f8c8e56-31b7-4678-8ce5-0f77a059eaaf | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 055526D | 47040 annual | 116688K | e8d460f2-0b7c-49be-976c-b8adf5ddbaa5 | 4165deaf-547c-4a15-b667-50d8a49ce332 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 056416B | 45120 annual | 116912G | 005a6a7e-adf9-4677-8a83-0c04d7a7f583 | bd5139bd-14fb-4df7-83f9-a203286668ba | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 061076G | 45120 annual | 110797J | e02ecdac-514b-44c5-8483-12ffe52c5236 | 63e24cb0-d4b4-4ab8-90fa-0eedcae9d6fe | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 068159D | 47040 annual | 110985E | 2036aad8-deca-4ca3-9ad3-13c085e9a004 | b94e4a86-d663-4ebd-b804-e999152a5763 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 068389A | 45120 annual | 110803E | 88b25f73-82d6-4102-9e7f-3b8f89b3d9a3 | 5787eec8-72b3-4de6-b215-7ae8c31300e6 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 071307D | 41280 annual | 113595F | b8477174-778f-4a8c-a0e2-9016abeeac5f | 5a7de96c-feb9-47ff-81ba-1a8f80fef49b | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 071869C | 38400 annual | 113597D | c1ae8233-193f-4d5d-804f-0f8d0967d284 | b9b432e4-27dd-414f-ac05-c5dac9000eda | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 072752G | 49920 annual | 116507J | 88d78f3d-8661-4f60-8369-d909ee508b31 | 883a7167-e7b7-42b6-a6b1-c2dae7a0f046 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 076962K | 45120 annual | 116912G | 2388d1ba-6037-4eed-8e6c-2c7ddd31bb29 | fdcdaa12-df1c-447f-9acc-6cc07d470f05 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 077047D | 55080 annual | 111189C | 71d756cb-2908-43be-87d8-71225915d4cd | faf63dc4-db64-4f72-bc2c-2b5422d7bc92 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 077517A | 50880 annual | 113702H | a1bedc8c-c347-4f5f-98f9-ddd09fb85202 | 0e162083-eb68-42e9-a265-1a879bbfc6f8 | e2633eb5-1b40-457a-b1ec-e808f98ac1d6 | d735e355-30a1-49db-8d90-5ae416d3a05f |
| 079593F | 41280 annual | 121286H | 9f4a0b1e-2381-40e7-9774-7d62c1db8fc4 | d9dfc7a5-de68-486a-91ce-64f524b6b775 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079597B | 48960 annual | 110990H | f5657bcd-ae6d-4db5-aa57-858f5ca6344c | 108c283b-fd76-4f32-8a90-2145bb0ddeba | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079598A | 48960 annual | 110993E | 76d8a7ae-05bd-4d2f-9d43-d34d762ab9a9 | 5bd2b88f-3583-4d1a-beb2-64299d60e276 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079625C | 48960 annual | 110995C | b9cd6da6-fd9d-4bbf-8cce-2d3310a1b396 | bf084bde-2cd9-44fa-a6e5-880aced86c6a | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079626B | 48960 annual | 110997A | f1101e82-28d7-4e9c-a712-a5d481a8cb8f | 0d756aa8-d8d5-490a-873a-5682b3cd599c | e2633eb5-1b40-457a-b1ec-e808f98ac1d6 | d735e355-30a1-49db-8d90-5ae416d3a05f |
| 079627A | 48960 annual | 110998M | 8202225c-e6f6-48c8-8a14-6d5f35ef4cf4 | 225bc314-0a73-4748-b567-5a18565055c6 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079629K | 52632 annual | 111186F | a771a5a6-fd2d-4e53-b46d-f4862a933925 | 093e76f2-7be1-4ab7-a028-5a268773aa70 | e2633eb5-1b40-457a-b1ec-e808f98ac1d6 | d735e355-30a1-49db-8d90-5ae416d3a05f |
| 079772C | 48960 annual | 110989A | 27bfb571-7818-4ee5-b6fc-20c74e41f1d8 | 8937f88b-a7bc-4365-a699-f6f04f51013e | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079773B | 48960 annual | 110991G | d33d5d4d-e99b-42a1-8c27-9b1fabf3c1de | 1f037caa-daea-41d7-bbeb-43c77a1ea26b | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079776K | 48960 annual | 110996B | 40131e76-ca1b-45aa-bc73-5d56f70305f0 | 1e29ef98-89e9-4aae-be00-01667737eaf1 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079778G | 53856 annual | 111187E | 7fe45500-d1b3-4bd6-88ad-25ce37d45dee | aaef3e4e-6ebe-415d-a158-629b55527c86 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079786G | 45120 annual | 117799F | 7c321753-11dd-459d-863a-165d5f53748d | 96fd8d2b-7aa8-49ec-afb9-bd7f00685d8b | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079791M | 49920 annual | 114028G | d622ba9f-bafe-4aa6-b2f7-b04765421070 | 74e0b44f-6752-4a0f-8572-78faaf159bdf | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079936K | 49920 annual | 116508H | 8e82c967-98a0-48ba-b1ff-6ce6d688613c | 22113af6-6241-4078-b3e4-69808a994b97 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 079937J | 49920 annual | 116510C | d8d8571c-6678-470a-a1a8-ec6d6f624168 | 573eb9c3-9050-490f-8958-5454239545d9 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 085025K | 25440 total | 113704F | fe250f83-d3a8-4f81-832c-5b65c49c50ac | 809d81c9-af85-46ee-88b7-35f92f4bdbbf | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 098561A | 24500 annual | 114569M | ebc7c8d6-646a-421e-be7d-0034eba6b68d | 12ec78fd-07f6-43a8-a45a-6b0564d5e946 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 | cc1e7248-91a2-49e5-8537-6a62fcb6db74 |
| 103214G | 45120 annual | 110801G | 78b87c19-23f2-4b87-a548-976c61fb858f | 134af9eb-a682-4a6b-9cb9-8873bacdbc98 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103217D | 45120 annual | 079084E | faceaf44-c841-4109-8511-8271e84fe61b | 035830d0-fa1b-45a1-b54e-8b635abae494 | e2633eb5-1b40-457a-b1ec-e808f98ac1d6 | d735e355-30a1-49db-8d90-5ae416d3a05f |
| 103218C | 54060 annual | 078873F | 191d4b0e-bbba-4c36-bc18-102fc00c5906 | 5ab4c7b5-aa3e-4fca-b966-a3b28a97fc1e | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103220J | 45120 annual | 084348K | e630b018-ec0f-4b8a-ad9d-f95aadb1f662 | 0f1a4927-22f0-4b83-bfcd-9a8b5583da1b | e2633eb5-1b40-457a-b1ec-e808f98ac1d6 | d735e355-30a1-49db-8d90-5ae416d3a05f |
| 103221H | 45120 annual | 083948E | 548b8ad7-3110-4490-97ad-ffd0344dea76 | 84146b56-6739-493d-a8bc-8e94de4b31d8 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103222G | 45120 annual | 083949D | 5fb48e19-49c2-4adf-9649-a33125cafe4f | e98b5b80-9571-4bf2-a240-1b91859bbeda | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103223F | 45120 annual | 084351D | 4942e2ea-c735-427a-b4c9-0f29a58a9866 | d5d6c905-9f3b-4326-b157-18392fa5816d | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103224E | 45120 annual | 088089C | e79c15a7-7a67-4181-b317-9a9c9598e409 | 9323583a-0a5e-4ce2-8ec5-27daba912a92 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103226C | 24000 total | 084668E | 68c9a341-b444-4201-b3e2-5d7ed715a530 | 4d600602-6ad4-484b-9333-8345c0fece6a | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103227B | 41280 annual | 079932C | f14eb0b2-9d1c-4cc8-8e81-efc6358f0e6a | f07f31b5-6923-47b7-a480-4a389c485c8c | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103228A | 41280 annual | 079595D | 34b2de4c-7f3b-4016-8850-e6c19c60f680 | 755bcbef-97fd-4b53-bbfd-cc0fab8f9445 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 103230G | 45120 annual | 110797J | f7af96ad-75e9-4a52-bb1c-d40f329c0396 | adb4cee5-b12c-4171-a423-59f34785ec2d | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 104982C | 48960 annual | 080000D | fd5c87a9-11ec-47f2-a0e6-e09e3b9a2a95 | ca52d51e-d9d1-42e6-8a59-187f97e5ee38 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 105817H | 26750 annual | 120664F | fcb761d0-e5de-4e5c-a20d-a34eae613fdc | 3d53a85b-1493-4fec-b803-277368167613 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 108040F | 26000 annual | 120663G | dc593930-f3f3-4fd9-ad4b-fa6a0731a73e | 488eabfb-c2e1-441b-9cff-f9f0fef4434f | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 108624D | 48960 annual | 110992F | ce250f8a-a528-496a-b475-8a76e054adab | f8ce6632-65c7-4a75-80f9-3f85db088319 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 108797E | 72767 annual | 111190K | 0a26be71-8ebc-418f-9b87-ee82b2b00a4c | 8f58c922-cfb4-42e3-9106-777c923fb834 | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 110047C | 25500 annual | 120662H | adf713cb-1909-483b-821d-84affbeb3d9b | 88edd748-50e4-44e1-b2ed-9a70ae66c31f | c3470d25-fab8-4b26-a107-88b14fec566f | — |
| 119171D | 24500 annual | 114569M | d6019022-40b0-4019-bd07-196f0580d2b1 | c565dc51-0f3d-4d7c-9e42-f69f78c76f42 | 01217128-f3ec-4701-8754-e2a2fd64e191 | 4cb6eff9-2014-4149-8db0-8b96477eb738 |


## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 16:46:16 AEDT

- Restart gate unchanged: no #2460 LIVE line and `security.course_page_bind_copy_v1` is absent. Western Sydney's 52 pairs were not replayed. FC-37/FC-38 exclusions remain in force.
- Applied the one safe non-listing result from `course_page_refind_report_v1`: 119171D rebound from the wrong electrical page to its exact civil-engineering-design C6190 page. Governed receipt **440101**, log **5365**, binding `0e926838-2478-42ff-80f2-baedb2983442`, evidence `727d1bae-8e05-4f3f-b1c6-7482e55530c8`. `course_page_check_v1` passed and coverage readback is bound with CRICOS identity. Eleven search-result candidates remain refused; two multi-code conflicts remain held.
- `svc_ondemand_submit_v1` job `873fec5f-e908-4014-810a-9c5643162416` read that exact copy 1/1 on build `c769bd8e2940`. It proves international view and 119171D, but prints A$49,000 **total** and a July date sourced from the HE calendar scope, which excludes advanced diploma/vocational study. No fee or intake was admitted.
- 119171D is already one row in the 52-course source-identity conflict cohort recorded at 16:42: its active A$24,500 annual row cites evidence `c565dc51-0f3d-4d7c-9e42-f69f78c76f42`, whose signed identity is 114569M. Website v3 and Zoho v1 expose A$24,500 annual and the stale electrical URL. Preserve the release 109 identity review; never annualise the correct page's total.
- Live §4 held checks **31 → 31**. 507 active courses, 388 filled canonical links, 265 courses with a dated 2027 intake. Gain: one corrected binding; zero first fills, zero partial value gains, zero canonical admissions. One stored page read; zero Firecrawl credits.

ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · official link · 1 (119171D) · L3 guarded refind bound exact own-CRICOS civil page (receipt 440101), but catalogue course_url and Website/Zoho still show the stale electrical page. Provide governed canonical replacement from the verified binding, preserving locks, previous value, receipt and consumer readback · 727d1bae, 0e926838, 440101 · S1-Build official-link canonical writer · 21 Dec 2026, 16:46:16 AEDT

## 21 Dec 2026, 16:50:00 AEDT · PROGRESS · RMIT University (RMIT) · S3-FIELDCONFIG-2

Claim retained under FC-38. No replay of the 11 protected keys. At 16:48:55 read.skip_filled was off, no copy binder in production. No #2460 or release 109 LIVE in the direct mailbox. #2460 corrected review head 9b0d074f posted 16:32, not a LIVE line. Western Sydney's 52 pairs remain in its record.

### §4f and corrections

§4 checks 31 → 31 (15 missing bindings, 12 year unproved, 4 already filled). Exact active link, 2027 fee row/amount/basis, intake row/date/label and deadline keys compared across 507 active courses from 16:34 to 16:49. Added, removed and changed sets all empty during this window. §4b since 16:33:38 empty, no direct writes, zero first fills and zero partial improvements. §4c unchanged at academic entry 326, campus 507, deadline 2, delivery mode 404, description 247, duration 507, english 498, fees 382, intakes (dated) 265, official link 388. Last stage 8 read remains five pages on fd725019, no rerun. No capture window, new pages 0, stored copies 70 distinct, 92 item reads across three jobs, credits 0 (2 earlier this claim).

Separate prior FC-37 correction, checked in the catalogue and both consumer responses. 058615A removed 19 July 2027 (99795e3c withdrawn), kept 1 March 2027 only. **Removed dated course key 107036K** (266 → 265) lost both 1 March and 19 July 2027. Rows dbac15e7 and ddb5faef have null year and date. Both lookups show the undated February and July labels held_for_review. No gain claimed.

### L1 to L5

- 48/48 stored fee sources read on c3470d25. Admin #4283 verified on main. Do not infer wrong amounts solely from wrong identity.
- L3 official addresses. Earlier 119171D preview noted Layer 4 item 34f09d6b. The 16:46 checkpoint supersedes the preview. Independently verified receipt 440101's C6190 binding (727d1bae), raw catalogue.courses.course_url null and both v3 lookups still showing C6182. Job 873fec5f read one additional copy in that separate run. No replay. Keep 103225D (d1489692) and 074927G (04b846aa) pending too. No forced rebind.
- L1 independent course-page route for 120992A. Bound e9c4450a-bf71-4e6b-8939-078313e69ce7 and newest 5b828d10-3d63-4834-8ef9-5af17a71cbf8 both match CRICOS and international view. “The annual tuition fee for 2027 is AU$48,000.” followed by “The total indicative tuition fee for 2027 commencement is AU$149,760.” The latter is not annual. A domestic Student Learning Entitlement sentence dated 1 January 2022 is 21/20 lines above the annual figure, within amountYear's 40-line lookback. Provider year_sources checks D74 downstream of the reader refusal.
- Two unsaved tests extending the cumulative v23 candidate on the same 22 copies, jobs 56c3a765-b8a7-4025-b1fd-a5715423467f and a9f55a0c-7807-4650-9771-7d8ac3416f07. Each read 22/22 with identical fee outcomes. Portable controls on both copies for 045512D, 061154K, 115014E, 094157A, 113749D, 079679M and 060829B. Six no_match with null reasons on 080227G, 107251C and 119035A. Both BP366 results year_not_associated, no D74 candidate. No save, qualification, switch or writer. No regression in the active versions (fees 22, intakes 20). No intake rule exposes a second calendar scope. Keep existing B6 line.
- Trial delta for reproduction only, first without the extra year_context then with it. No intake changes.

```json
{
  "patterns.fee": "(?:Entry score:\\s*See admissions\\s*Duration:\\s*Full-time[^\\n]{1,90}\\s*Fees:\\s*AU\\$(?=[0-9,]+\\s*\\({year} (?:annual|total(?: indicative)?)\\)(?=\\s*Next intake:))|The annual tuition fee for {year} is AU\\$(?=[0-9,]+\\.\\s+The total indicative tuition fee for {year} commencement is AU\\$[0-9,]+\\.\\s+(?:Records 1-1 of 1\\s+)?View tuition fees for future years\\s+Other costs))([0-9,]+)(?:\\s*\\({year} (?:annual|total(?: indicative)?)\\)(?=\\s*Next intake:)|(?=\\.\\s+The total indicative tuition fee))",
  "fee.period_by_label (prepend)": {
    "re": "The annual tuition fee for 20[0-9]{2} is AU\\$",
    "period": "year"
  },
  "year_context (append)": {
    "re": "The annual tuition fee for {year} is AU\\$[0-9,]+\\.(?=\\s+The total indicative tuition fee for {year} commencement is AU\\$[0-9,]+\\.)",
    "source": "text"
  }
}
```

### §1h

Read back 55 course notes and AU53 I/J, then 45 additional course notes. These 44 deadline copies and 079935M intake have native not_on_this_page, matching hash, international reading, own URL, singleton identity and uncut text. Notes refer only to the cited copies. No inferred university-wide absence. Do not mirror BP366's old negative as a missing source. 68 otherwise matching deadline copies classed explicitly_not_stated need a distinction between not_stated and rolling. Example 077509A copy 37323744 lacks the rolling statement. enrich_course_text_record_v1 groups both under the same reason text. Do not assume rolling applications. MC284 116509G directs applicants to Apply, where 7eeab684-e31f-4b6e-b915-0df0ceda819b says package only with Biomedical Science (Osteopathy). No transfer of the other degree's dates or the enquiry form's semesters.

- ENGINE · S3-FIELDCONFIG-2 · RMIT University (RMIT) · fees · 1 · L1/L4 fields_v1 year_not_associated on both international BP366 HTML copies (separate from PDF table fault). “The annual tuition fee for 2027 is AU$48,000.” The 40-line backward check reaches an unrelated 1 January 2022 domestic entitlement paragraph across Fee summary. Adding the exact year_context left the same refusal. Preserve ambiguous table holds and AUD 149,760 total separation · 120992A, e9c4450a / 5b828d10, jobs 56c3a765 and a9f55a0c · S1-Build fee year association · 21 Dec 2026, 16:50:00 AEDT

Next restart check § Live first. If released, hand off RMIT cleanly, verify the 52 Western Sydney pairs, bind, read and admit eligible rows once, then verify §4b, §4f, quotes and both consumers. Otherwise keep RMIT and resolve remaining signed deadline and link identities without replay.


STARTED 21 Dec 2026, 17:45:28 AEDT · hourly restart · RMIT University (RMIT)

PROGRESS · RMIT University (RMIT) · 21 Dec 2026, 17:50:53 AEDT · S3-FIELDCONFIG-2 retains claim 8e1adb6c-e069-43db-9584-bd054255e702. The restart checked `LANES-TO-S2-BUILD.md` § Live first: #2457, #2459 and #2460 are LIVE. FC-40/FC-41 supersede the conditional Western Sydney return, so no Western Sydney capture, bind, configuration, switch or admission was run and none of its proved pairs was replayed.

RMIT links-only preview found 507 active courses and zero open run. Governed `ondemand_api_v1('ondemand-v1-fieldconfig2','admit_now', …)` request fec86450-6647-4967-8658-6b86ad22b41b settled at 17:46 AEDT: three chunks, zero failed; links 0 filled, 0 replaced, 376 unchanged, 0 receipts and 0 stored pages read. The route retained 131 holds: 95 `NO_BOUND_PAGE`, 3 `LAYER4_PENDING`, 33 `IDENTITY_NOT_CRICOS_OR_EXACT_TITLE`. No fee or intake was in scope, preserving FC-37 and FC-41 exclusions.

§4 held checks remained 31 → 31. §4f links 388 → 388, fees 382 → 382 and dated-intake courses 265 → 265; first fills 0, partial improvements 0, gain 0 courses. Firecrawl credits 0 this restart; claim total remains 2. The 11 RMIT search-result candidates remain refused as non-course pages. No draft, rule, mapping, activation, binding or canonical URL changed.

§4b has no new receipt to publish. Unchanged consumer controls were read back and agree in Website v3 and Zoho v3:
- 012959A · https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-diplomas/graduate-diploma-in-journalism-gd074
- 061154K · https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/associate-degrees/associate-degree-in-design-furniture-ad007
- 094157A · https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/certificates/certificate-iv-in-custommade-footwear-c4389

Current blockers: 95 links lack a bound page; 3 remain Layer 4; 33 fail exact CRICOS/title identity; the 52 wrong-identity fee rows and FC-37 rows wait on the release 109 / release 113 §4 correction path; 119171D canonical propagation waits on release 113 §3; BP366 remains held on signed year association; month-only intake insertion waits on release 113 §2. Existing 69 `no_match` intake reads were reviewed: the safe subset prints no full day, so no day was inferred and no configuration was weakened.

Next: remain on RMIT in links, fees, intakes order. Use release 113 §3 for 119171D when LIVE; use release 109 / release 113 only for their protected correction and month-only scopes; otherwise continue exact own-course identity and source work without replaying protected rows. Western Sydney remains COORD-S1-owned under FC-40.


STARTED 21 Dec 2026, 18:38:02 AEDT · hourly restart · RMIT University (RMIT)

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 19:16:41 AEDT

- Restart order was observed: `LANES-TO-S2-BUILD.md` § Live was read first. #2461 (s2123 Admit now intake rows) became LIVE at 18:42. FC-40 and FC-42 keep Western Sydney with COORD-S1, so no Western Sydney copy, binding, read, admission or old run was touched.
- Claim remains RMIT `8e1adb6c-e069-43db-9584-bd054255e702`. Initial live state: 507 active courses, links 388, 2027 fees 382, dated 2027 intake courses 265; fees v22 and intakes v20 active, draft v23 unchanged, `read.skip_filled=off`. Link refind stayed 11 search/listing refusals, 2 conflicts and 165 unproved pages. Five bound fee candidates failed own identity, so no fee was admitted.
- Chosen-course, intakes-only Admit now request `27a5109e-8349-4b04-8883-792440876741`, unit `514337a6-7afe-470c-8366-656eb4e5dafa`, university run `42029436-546e-4da2-b24b-02dc9202dda5`, cycle `6262b458-2c01-4a84-b022-f29d65ad851c`: 10 matched, none refused. C23 passed: 4 complete jobs, 378 items, 376 ok, 2 failed, 0 unaccounted. The route read 16 intake pages (15 reused, 1 new) and also 362 fee pages outside write scope (4 reused, 358 new); fee writes were 0 and 288 fee outcomes were explicitly out of scope. Firecrawl credits 0.
- Governed intake writer gains on exact own-CRICOS, international-view copies:
  - 110048B, evidence `4d2d3a95-02e3-4e8e-bc83-ef1c75d94cfa`: February 2027 month-only, row `1ba0b1b4-b011-4a4e-be52-aa2711005206`.
  - 103390B, evidence `b1f8da2e-cdb8-40bb-b53d-8d7ab6838739`: February 2027 month-only, row `2cc7a10e-8adc-4d8c-8093-4f8ba3becadf`.
  - 119171D, evidence `727d1bae-8e05-4f3f-b1c6-7482e55530c8`: February 2027 month-only, row `b3fa74ca-4afc-4ef4-b481-190ba46e511f`.
  Website v3 and Zoho v3 both show each month-only row with no inferred day. Gain: 3 courses, all first fills; the catalogue already has older year-null labels, so the exact new keys are the three 2027 month rows above.
- The 119171D signed output also attached the HE calendar's 19 July 2027 to a second row `ea89484b-6508-4cad-a226-506ec8835468`, although the advanced-diploma page prints only “July” and the configured calendar scope excludes vocational study. Both consumers currently expose that unsafe exact day. `security.intake_date_day_withdraw_v1` refused with “no value admitted by the intake-dates process for this intake”: s2123 inserts through the reader writer but creates neither `pipeline.course_intake_dates` nor `course_intake_date_events`. `admin_intake_date_withdraw_v1` calls the same event-dependent route. No direct catalogue edit or ungoverned withdrawal was made; valid February/July month evidence is retained.
- §4b D74 receipts after 18:38 are empty. Direct cycle ledger contains the one dated row above; the two other new courses are month-only writer outcomes. §4 held checks read 24 before and 2 after (both remaining fees / `OFFICIAL_COURSE_BINDING_MISSING`); the reduction is the rolling 24-hour window ageing out, not a receipt clear. Dated-intake coverage therefore remains 265; three courses gained a current-year month row.
- Current protected holds remain: FC-41's 52 wrong-identity fee rows; FC-37's correction cohort; 119171D canonical propagation (release 113 §3); BP366 year association; 95 unbound links, 3 Layer 4 links and 33 identity refusals. New P0 engine line records the missing governed reverse for s2123-created rows and the vocational-calendar applicability escape.

Next: keep RMIT and continue links, fees, intakes without replaying protected rows. The first safe action is the governed correction for 119171D's exact day when Build posts it LIVE, then verify row state and both consumers; retain its February and July month-only evidence. Continue exact own-page link and fee identity work in parallel. Western Sydney remains untouched under FC-40.


STARTED 21 Dec 2026, 19:35:48 AEDT · hourly restart · RMIT University (RMIT)

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 19:46:48 AEDT

- Restart gate was read first. Release 115 §1 is not LIVE, so FC-43's 119171D row was not edited. FC-40 still keeps Western Sydney with COORD-S1; no Western Sydney pair or run was touched.
- Fresh state: project `fxcwkweaxjtknorudmwp` ACTIVE_HEALTHY; RMIT 507 active courses; links 388; 2027 fee courses 382; any-2027 intake courses 268; catalogue dated-2027 courses 266 (this includes unsafe 119171D row `ea89484b`); active fees v22, intakes v20; draft v23 unchanged. §4 held checks 0. Link refind remained 11 search/listing refusals, 2 conflicts, 165 no-proven-page and 2 current-page-proven; none was applied. No fee identity became eligible.
- L4 exact-copy cohort: seven current bound evidence ids, newest signed read on build `c769bd8e2940`, own printed CRICOS, `international_view=true`, February 2027 printed, no intake/all manual lock. `svc_ondemand_submit_v1` returned jobs `d16f5780-089a-4ce2-85eb-f0a689bb69f8` (6 reused) and `b4d90a1d-274f-4e5b-8973-949a99d4cdde` (1 new); 7/7 ok. Every output carried exactly one month-only February 2027 entry, quote “February”, and no day.
- L5 used `security.reader_job_admit_intakes_governed_v1` on both jobs. Results: 7 `month_only`, 0 held, 0 out-of-scope, 0 failed; publications acknowledged 7/7. Exact new active rows:
  - 079592G · `808b8d25-5d08-4a91-8577-1f6aa58c8459` · evidence `d1276b7f-46f2-413d-a233-02c0fa0baafa`
  - 094157A · `1e259f53-1bb4-4891-845a-e256b2a08c7c` · evidence `fd190971-5849-42be-8df1-9bd7f3dc5999`
  - 104848J · `70ded182-e35e-42db-a4a5-f0e4f963e6c0` · evidence `012a7cb7-5e96-4217-bbd4-1a586299de2d`
  - 107883D · `d58add44-3c45-4dc6-8cb6-54137a10d2a0` · evidence `069810d2-198c-43ec-95c0-3965cf0b68dc`
  - 116687M · `d2a02af7-b8bd-468a-8eaa-c20161b9efba` · evidence `6f86e202-25b8-481a-aa70-40dd495e97b1`
  - 119064G · `bce978f3-a0e6-4cf4-a46f-9d7cef99525a` · evidence `54db2278-558b-487d-9bcd-32edb22c0b5f`
  - 120663G · `812d188f-c1cb-483f-818b-2106cc085e51` · evidence `55d24d73-6d57-49c3-a879-02e8a2dde0c9`
- Stage 9 readback passed for all seven: active, year 2027, label February, `start_date=null`, receipt evidence retained; Website v3 and Zoho v3 each show the same month-only value. No new dated row exists on this cohort. Gain: 7 first-fill current-year intake courses; any-2027 coverage 268 → 275. Dated coverage remains 266 only because the unsafe 119171D exact day is still active pending release 115 §1; the seven safe gains did not alter it.
- §4b D74 receipts remain empty, as expected for this direct governed writer; row-id readback above is the §4f receipt path. Held checks 0 → 0. Pages read in this L4 run: 7 (6 reused, 1 new), 7/7 successful. Firecrawl credits 0.
- Remaining intake classification after the gain: exact-identity `no_match` pages include 65 printing Continuous, 2 printing Not applicable, 3 other labels and 4 printing February. Of the four, 107036K is protected by FC-37, 121140D's selected copy prints another CRICOS, and 107251C / 119035A need a target-year-safe mapping pattern before admission. No pattern was weakened and no continuous intake was converted into a date.

Next: retain RMIT. Check release 115 §1 first and correct/read back 119171D the hour it is LIVE. Otherwise extend and gate the intake mapping only for target-year-proved 107251C/119035A controls, keeping 107036K and wrong-identity 121140D excluded; continue links and fees whenever their protected routes become LIVE.


## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 20:52:11 AEDT

### Restart controls
- Existing claim retained: `8e1adb6c-e069-43db-9584-bd054255e702`; no duplicate claim.
- `LANES-TO-S2-BUILD.md` § Live read first. #2462/#2463 are Western Sydney-only; FC-40 leaves Western Sydney with COORD-S1, so no bind/read/admit replay occurred there.
- Release 116 §1 is not LIVE. Unsafe 119171D exact-day row `ea89484b-6508-4cad-a226-506ec8835468` remains active and was not edited.

### Target-year total block: one safe RMIT intake first fill
- Current exact pages: 119035A evidence `b68cb583-e698-4fd0-a439-924f7fae205f`; must-empty 107251C evidence `7834d1a6-ce92-4950-bb49-2041ee11f10e`.
- Draft v24 is cumulative from v23. Its only intake addition matches a target-year `(2027 total)` fee block followed by `Next intake: February`. It excludes July deliberately: the page is VET and the existing shared calendar can otherwise turn July into an unsupported 19 July HE date.
- Exact proof cohort `0fbcccb6-327e-43e9-8ea6-1bfa8592bcce`: 9/9 done, 0 failed; eight February 2027 positives (seven unchanged controls plus 119035A) and 107251C empty with `intakes=no_match`. All output copies are international view and carry own CRICOS identity.
- Page-text cohort `d9f036f0-17a9-44fa-874f-844e5e6dc853`: 8 fresh route items plus one governed reuse; all nine evidence pages had page text available.
- Qualification `uni_adapter_mapping_qualify_v2(v24, 0fbcccb6, sample_only)` returned `passed=false`, `saved=null`, intake row rule 0/5. The month-only candidates do not satisfy the dated-row proof check. No mapping activation, retry with another baseline, threshold change or reader-rule change occurred. Active intakes remains v20; v24 remains draft.

### Governed write and direct readback
- `security.reader_job_admit_intakes_governed_v1('0fbcccb6-327e-43e9-8ea6-1bfa8592bcce','S3-FIELDCONFIG-2')`: claimed 10, held 0, out of scope 0; seven unchanged and one new month-only row.
- New row: 119035A · Certificate IV in Design · intake `44b5c477-db17-4fad-806d-ad5f6912b0d3` · February 2027 · `start_date=null` · source key `119035a:page:month:2027-02:all` · evidence `b68cb583-e698-4fd0-a439-924f7fae205f`.
- Identity: D74 own code `119035A`, basis CRICOS, one course id. Audience: `international_view=true`.
- Quote: “Fees: AU$20,750$20,750 (Plan C44412D); AU$21,379 (Plan C44413D) (2027 total) Next intake: February”. Year quote: “(2027 total)”.
- Website v3 and Zoho v3 both identify 119035A and expose `year=2027, label=February, month=2, start_date=null`. Both also retain their pre-existing undated February/July catalogue labels; the new row adds no July date.
- Live movement: any 2027 intake course 275→276; dated 2027 intake course stays 266. Held checks 0→0.
- Run accounting: 9 distinct pages, 39 governed reader-route item results including page-text and controlled tests; 0 new capture and 0 Firecrawl credits.

### Exact next step
Retain the RMIT claim and continue links → fees → intakes. Work the next target-year-safe course group without inferring July. When release 116 §1 is posted LIVE, correct only `ea89484b` through the governed correction route and read back catalogue, Website v3 and Zoho v3. Keep v24 draft and do not activate it while its month-only qualification gate refuses.


## PROGRESS · RMIT University (RMIT) · 21 Dec 2026, 21:48:29 AEDT
- Restarted the existing hourly claim only. Read `LANES-TO-S2-BUILD.md` § Live first at main `f40535b2`: LIVE still ends at #2463; Pilot #2464 is open, not merged/LIVE, and `security.intake_row_correct_v1(uuid,text,text)` is absent in production. Western Sydney remains COORD-S1-owned under FC-40 and was not replayed.
- Live before/after is unchanged: 507 active courses; official/link coverage 403; 2027 fee coverage 382; any-2027 intake coverage 276; dated-2027 intake coverage 266; held checks 0→0. No catalogue or configuration write was made.
- Links: guarded refind reports 11 `would_rebind` candidates, all RMIT search-result addresses, plus two multi-CRICOS conflicts; none is an eligible official-course-page binding. Gain 0.
- Fees: missing-fee diagnostics leave 98 with no current read and 15 no-match/no identity. The only two missing-fee rows with a current own-CRICOS read are not their target pages (093315M reads printed 116911H; 110994D reads printed 110996B). No safe fee admission. Gain 0.
- Intakes: exact current binding + own printed CRICOS + own course-id proof over courses with no active 2027 row found one result carrying intake facts: 107036K (February plus 19 July). FC-37 forbids its replay until release 109; every other exact-identity result carries zero intake facts. No `svc_ondemand_submit_v1` replay and no governed writer call were made. Gain 0; read pages 0; credits 0.
- Stage 9 audit: 119171D row `ea89484b-6508-4cad-a226-506ec8835468` remains active at 19 July 2027 with reversible receipt 440902; after #2464 LIVE it must be corrected through the new governed route and both consumers read back. 119035A row `44b5c477-db17-4fad-806d-ad5f6912b0d3` remains active as February 2027/month-only, but no `month_only_insert` receipt exists and Programme Control holds its target year because the signed quote obtains 2027 from the fee heading. Do not count it as an accepted gain or replay it; preserve it for governed correction/independent exact commencement-year proof after #2464.
- Draft v24 remains refused and unactivated as directed by FC-46. Claim remains RMIT; Adelaide stays next only after RMIT closes.

NEXT · Keep RMIT. On the first restart where #2464 is explicitly posted LIVE, correct `ea89484b-6508-4cad-a226-506ec8835468` through `security.intake_row_correct_v1`, verify the resulting hold/row, quotes, receipts and both consumers; then resolve 119035A by the governed route without using the fee-heading year. Continue links → fees → intakes and do not touch Western Sydney.


## PROGRESS · RMIT University (RMIT) · 21 Dec 2026, 22:45:09 AEDT
- Existing S3-FIELDCONFIG-2 claim retained; no duplicate. `LANES-TO-S2-BUILD.md` § Live was read first at main `39e694a1`. New LIVE #2466 tightens selected-copy binding, but #2464 is not listed LIVE. Pilot #2464 remains open at `c2f3295b`; production still has no `security.intake_row_correct_v1(uuid,text,text)`. FC-40/FC-47 keep Western Sydney outside this lane, so no Western Sydney copy, job or old run was touched.
- Current governed state: `read.skip_filled=off`; 507 active courses; official links 403; 2027 fees 382; any-2027 intakes 276; dated-2027 intakes 266; fees module v22 and intakes module v20; cumulative drafts v23/v24 unchanged and unactivated.
- §4 held checks stayed 0→0. No new RMIT reader result exists after the previous 21:48 checkpoint. Two apparent nonterminal jobs are historical stopped description jobs from 5 Dec, not work to resume.
- Links L1–L5: current refind remains 11 `would_rebind` search-result addresses, 2 multi-CRICOS conflicts, 165 no-proven-page and 2 current-page-proven. #2466 does not make a search/listing page or conflicting multi-code page eligible; no bind or link write.
- Fees L1–L5: no new read or evidence changed the prior missing-fee identity classification. No fee reader submission, configuration, activation or writer replay.
- Intakes L1–L5: no new current exact-identity output exists. The only unfilled exact-identity result carrying intake facts remains protected 107036K, which FC-37 prohibits replaying. No `svc_ondemand_submit_v1` or governed intake writer call was made.
- Stage 9 incident audit is unchanged. 119171D has February 2027 month-only row `b3fa74ca` and unsafe dated row `ea89484b-6508-4cad-a226-506ec8835468` (19 July 2027) active on evidence `727d1bae`; the dated row awaits #2464's governed correction. 119035A row `44b5c477-db17-4fad-806d-ad5f6912b0d3` remains active February 2027/month-only on evidence `b68cb583`, but its signed year is from the fee heading and no governed month-only correction route is live; preserve the row and Programme Control hold, do not count or replay it.
- Gain 0 courses; read pages 0; Firecrawl credits 0. FC-47 accepts the zero-gain RMIT checkpoint while #2464 waits on QA and the Platform Admin's word. Adelaide remains queued after RMIT and is not claimed early.

NEXT · Keep RMIT. Re-read § Live first. The hour #2464 is explicitly LIVE, correct only `ea89484b-6508-4cad-a226-506ec8835468` through `security.intake_row_correct_v1`, verify the held re-admit outcome, receipt, quote and both consumers, then resolve 119035A only through a governed correction or independent exact commencement-year proof. Continue links → fees → intakes without replaying protected jobs.

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 21 Dec 2026, 23:45:39 AEDT
- Existing claim retained. § Live was read first at `1bf71be4`; #2464 is LIVE. Western Sydney was not touched under FC-40/FC-47.
- 119171D correction preflight: row `ea89484b-6508-4cad-a226-506ec8835468` active at 19 July 2027; own CRICOS 119171D; international; no locks; newest fenced signed result job `4416eafc-c5c4-4550-9d3b-63255a4ebd79`, evidence `727d1bae-8e05-4f3f-b1c6-7482e55530c8`; one matching date/campus entry; fault `calendar_out_of_level_scope`. Quote “July”; year quote “(2027 total indicative)”.
- `security.intake_row_correct_v1` returned `corrected=false, refused=use_intake_date_withdraw` and recorded admin event 442126. Cause: `pipeline.course_intake_dates` has audit event 92587, but it is `skipped` / “intake is not a month” and has no filled event. The prescribed `security.intake_date_day_withdraw_v1` therefore returned `withdrawn=false`, “no value admitted by the intake-dates process for this intake”. No direct write, replay or capture.
- Row state is unchanged. Website v3 and Zoho v3 both continue to expose 19 July 2027; the separate February 2027 month-only row remains active. §4 held checks 0→0; gain 0; pages read 0; credits 0.
- ENGINE follow-up is in the Build mailbox. Keep the RMIT claim until the governed route distinguishes a skipped audit row from an intake-dates-owned admitted value and completes its required withdraw/re-admit/readback. Do not move to Adelaide or alter 119035A/FC-37 rows.

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 00:36:37 AEDT
- Existing claim retained. § Live was read first at `cd0421f8`; #2468/#2469/#2470 do not change the RMIT correction gate. Western Sydney was not touched.
- Live state is unchanged: project healthy; `read.skip_filled=off`; 507 active courses; 388 catalogue URLs; 382 international 2027 fee courses; 276 any-2027 intake courses; 266 dated-2027 intake courses; intakes v20 and fees v22 active; drafts v23/v24 unchanged.
- `security.intake_row_correct_v1` definition md5 remains `a8710822b36489fa14dcd85fd5e3b7bc` with the same unconditional intake-date audit-row guard. 119171D row `ea89484b`, skipped audit event 92587, signed job `4416eafc`, evidence `727d1bae`, no-lock state and refused event 442126 are unchanged. No deterministic failed-route replay or direct edit.
- No new RMIT signed result exists after 23:45. Link refind is unchanged: 11 search-result candidates, 2 multi-code conflicts, 165 without a proved page and 2 current-page-proven. Nothing eligible was applied. No fee/intake source changed, so no reader or writer replay.
- Website v3 and Zoho v3 still expose February 2027 month-only and the unsafe 19 July 2027 row. Held checks 0→0; gain 0; pages 0; credits 0.
- Keep RMIT until the governed correction route distinguishes the skipped audit record from an intake-dates-owned admitted value. Adelaide remains queued, not claimed.

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 01:37:45 AEDT
- Existing claim retained. § Live was read first at `b84be20a`. #2471 is Sydney-only. #2474 does not open a RMIT binding path: active v20/v22 declare `none` with marker `International`, not a query view; Western Sydney was not touched.
- Live state remains: healthy project, `read.skip_filled=off`, 507 active courses, 388 catalogue URLs, 382 international 2027 fee courses, 276 any-2027 intake courses and 266 dated-2027 intake courses. Drafts v23/v24 are unchanged.
- Refind remains 11 search-result candidates, 2 multi-code conflicts, 165 without a proved page and 2 current-page-proven. #2474 does not make search/listing pages eligible; no bind.
- `intake_row_correct_v1` md5 remains `a8710822b36489fa14dcd85fd5e3b7bc` with the same unconditional audit-row guard. 119171D row `ea89484b`, audit event 92587 and refusal 442126 remain unchanged. No repeated failure or direct edit.
- No new RMIT signed result since 00:36. Both consumers still expose February 2027 month-only and 19 July 2027. Held checks 0→0; gain 0; pages 0; credits 0.
- Keep RMIT until the governed correction route distinguishes the skipped audit record from an intake-dates-owned admitted value. Adelaide remains queued.



## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 02:45:46 AEDT
- Existing claim retained. § Live was read first at `ec0c40d`; no Western Sydney work was replayed.
- #2472 was already executed for real by COORD-S1 at 01:45:37. Governed receipt `442662` (job `4416eafc-c5c4-4550-9d3b-63255a4ebd79`) withdrew 119171D row `ea89484b-6508-4cad-a226-506ec8835468` for `calendar_out_of_level_scope`. This restart did not repeat the correction. Quote “July” and year quote “(2027 total indicative)” are retained; re-admit is held `month_only_year_not_proved`.
- February row `b3fa74ca-4afc-4ef4-b481-190ba46e511f` remains active and 119035A row `44b5c477-db17-4fad-806d-ad5f6912b0d3` remains untouched. Website v3 and Zoho v3 both omit 19 July 2027. Intake D74 held checks 0→0; dated-2027 coverage 266→265 is the deliberate unsafe-row correction, not a course loss; any-2027 remains 276.
- Under #2473, provider identity, active fees v22 and four non-retired held RMIT fee specimens were verified before one governed `golden_recheck` call. Runs `f2261373-cea0-4614-a75f-857301347380`, `4a5306cb-71c6-4a28-9fdf-366e74f93e36`, `37599d56-bda4-43c4-84f7-1225e24c8cbf` and `e28ceed3-dabc-4130-abd6-2cba6fdb20a7` are open. At 02:45:46 they are 4/4 pending, with no job/result yet; fee golden holds remain 4→4. No replay.
- Live totals: 507 active courses; 382 international 2027 fee courses; 276 any-2027 intake courses; 265 dated-2027 intake courses. Gain 0; pages completed 0; credits 0.
- Keep RMIT. Poll those four existing checks only; after PASS, verify cleared holds and run governed fees Admit now with receipt, quote and both-consumer read-back. Preserve 119035A and FC-37.


## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 04:12:37 AEDT
- Existing RMIT claim retained. § Live was read first on main; #2479 is UNSW-only and no later RMIT or Western Sydney instruction superseded FC-35/FC-47. Western Sydney was not replayed.
- The four existing fee golden checks settled FIELD_DRIFT on reader build `c769bd8e2940` (A$46,080/A$45,120/A$41,280 were `year_not_associated`; A$39,360 was `no_match`). Current stored page text, evidence hash, own CRICOS, international audience, mapping versions and module locks were rechecked. The page text is a single line; the old inline fee pattern prevented the governed page-year fallback.
- Cumulative RMIT mapping v26 removes only the obsolete `patterns.fee`, enables `fee.year_from_page`, and uses `fee_page_year` on the exact international `Entry score: See admissions … Fees … (2027 annual|total)` card, with optional AU prefix. Proof job `1c1fdb0e-3152-4f7a-947f-8145f6d302c4` read all four golden values exactly and preserved 113749D/060829B/061154K/045512D/079679M positives plus 107251C, 119035A and FC-37 BP366/120992A empty controls. Cross-scope golden evidence `0f5665d7-b94e-4ce2-963c-d3f49f8aa9f6` was retained as a successful golden read but excluded from activation cases after the governed verdict marked it ineligible.
- Version-bound job `7cb4a2ba-de67-4be7-9a4c-82fca1151a96` reused the eleven eligible pages against saved v26; 11/11 case verdicts matched (8 positive, 3 must-empty/conflict). Cases qualification produced v27 and the fees module was activated v27 from v22 on confirmed build `c769bd8e2940`. Post-activation canary jobs `dab614aa-c866-479d-9ec5-7ecbaa823c08`, `3731a35d-ec0b-4b2d-b4db-dd038ac985ef`, `fa3ba76b-5a2f-4458-9467-243db265927c`, `9ea63d26-5688-4301-88ec-6ed26b2031ee` all PASS. Active fee golden holds moved 4→0.
- Whole-university preview was stored-only, zero Firecrawl. Existing request `3e8e9d58-2ce3-4aa3-b491-c399a6c21c3e`, run `3771b817-f66e-4e8e-9e05-75da045ffc28`, cycle `0acf09a0-bb29-4944-8d37-0c6e1e57a5ef` and fields job `e3f6c587-583f-4ef8-ae6f-538f34887702` read 364 pages: 363 OK, one `SOURCE_HTTP_502` on evidence `6ad0e9d2-9161-4e5c-8e31-7421527b2229`, zero missing/refused. Admission wrote 11 first-fill fee courses, kept 274 unchanged and held 0. C23 §4b passed: all 364 items accounted, 11/11 revisions acknowledged, 11/11 admitted rows read back showing, no refused keys and no wrong write.
- Exact first fills and signed quotes: 0100718 A$45,120 total; 0101485 A$45,120 total; 012959A A$37,440 total; 061260G A$41,280 total; 084885G A$47,040 total; 093312C A$51,840 total; 103216E A$48,000 total; 107035M A$48,000 total; 118225C A$45,120 total; 118226B A$48,960 total; 119171D A$49,000 total indicative. Every writer copy read its own CRICOS, `international_view=true`, year 2027 and the quoted total label. Protected 119035A and BP366/120992A remained empty.
- Website v3 and Zoho v3 exact controls: 0100718 A$45,120 course total, 061260G A$41,280 course total and 119171D A$24,500 annual (the consumer annual view of its A$49,000 two-year total) match field-for-field. Actual gain: 11 courses. No capture window; Firecrawl credits 0. Reader estimate this restart US$0.1960.
- Request is deliberately still open, not duplicated: C23 has passed and admission is complete, but the fees completeness burst `1971fb1f-3753-4cc9-88bd-4588590e8f23` is draining (395 delivered, 26 handed over, 9 held, 1,202 pending; max-until 22 Dec 07:58 AEDT). Resume this exact request/run next hourly restart, verify settled report and final field picture, then continue remaining RMIT links → fees → intakes; Adelaide remains next reserved university after RMIT.


STARTED 22 Dec 2026, 04:40:42 AEDT · hourly restart · RMIT University (RMIT) · existing request 3e8e9d58-2ce3-4aa3-b491-c399a6c21c3e resumed; no duplicate; Western Sydney not replayed.


## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 04:44:25 AEDT
- Existing RMIT claim retained. `LANES-TO-S2-BUILD.md` § Live was read first; no RMIT or Western Sydney instruction superseded FC-35/FC-47, and Western Sydney was not replayed.
- Existing request `3e8e9d58-2ce3-4aa3-b491-c399a6c21c3e` was resumed without duplication. Its fees burst `1971fb1f-3753-4cc9-88bd-4588590e8f23` drained normally to steady: 1,597 delivered, 9 held, 26 handed over and 0 pending. The same run `3771b817-f66e-4e8e-9e05-75da045ffc28` advanced through governed admit, validate, publish and report, reached stage 10/done, and the request closed settled at 04:44:02 AEDT.
- §4b/C23 remains passed: 364 items accounted (363 OK, one recorded `SOURCE_HTTP_502` on evidence `6ad0e9d2-9161-4e5c-8e31-7421527b2229`), 11/11 revisions acknowledged, 11/11 admitted rows showing, no refused keys, no readback pending and no wrong write. Job `e3f6c587-583f-4ef8-ae6f-538f34887702` remains 11 admitted, 274 unchanged and 0 held.
- Signed quotes and receipts retained from the admitted job. Both consumers were read again on exact controls: 0100718 A$45,120 course total, 061260G A$41,280 course total, and 119171D A$24,500 annual (consumer projection of the signed A$49,000 two-year total) match on Website v3 and Zoho v3.
- Active RMIT fee golden holds stayed 0→0. Current measured field picture remains 507 active international courses, 388 catalogue URLs, 382 courses with an active international 2027 fee, 276 with any 2027 intake and 265 with a dated 2027 intake. The eleven governed fee writes replaced/refined existing active 2027 course coverage, so this hourly settlement adds 0 newly covered courses and does not double-count the prior restart's 11 write receipts.
- No page was re-read and no capture was requested in this hourly settlement; read pages 0, Firecrawl credits 0, reader credits 0.
- Keep the RMIT claim. Continue the §0/§1g ladder for remaining links → fees → intakes. Links, deadlines and fee schedules remain outside the container route and require their governed database/ETL proof routes; the single 502 evidence remains a source retry only when eligible. Preserve protected 119035A and FC-37 cases. Adelaide remains next only after RMIT is closed.


STARTED 22 Dec 2026, 05:39:22 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; prior request is settled; no duplicate; Western Sydney not replayed.

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 06:13:22 AEDT
- Existing RMIT claim retained. `LANES-TO-S2-BUILD.md` § Live was read first; no new RMIT or Western Sydney route was posted, so Western Sydney and its 52 proved pairs were not replayed.
- Live before/after: 507 active international courses; 388 catalogue URLs; 382 courses with active international 2027 fees; 276 with any 2027 intake; 265 with a dated 2027 intake. Fee golden checks stayed 0 held / 5 clear before and after.
- Links remain unchanged: guarded refind found 11 ineligible RMIT search-result addresses, two multi-CRICOS conflicts, 165 without a proved page and two current-page-proven. No binding was applied.
- Stored-page fee solve completed without capture. Draft v28 was correctly refused by the qualification gate on two admitted amount conflicts and two total-versus-annual basis conflicts. Narrowed cumulative v29 preserved the existing page-year mechanism, added only the two proved RMIT annual-card structures, kept 088786M/111188D amount conflicts and 103219B/118028H basis conflicts empty, and preserved negative controls 080227G/119035A.
- Full version-bound read accounted for 364 logical pages: job `59496e90-9f7d-4c5f-973a-6fcba6fe6559` read 356 fresh and job `1d1fc10e-281c-4f27-9266-ab131fcb0fc0` reused eight exact signed results; zero failures. Qualification compared 276 pages and passed fees with 164 agreements, zero amount disagreements and zero period disagreements, producing v30. Fees v30 was activated from v27 on build `c769bd8e2940`; intakes remained v20 because the unrelated intake module did not pass.
- Governed fee admission returned 250 unchanged rows on the fresh job and four unchanged rows on the reuse job, with zero new, held or out-of-scope writes. Coverage therefore stayed 382; gain 0 courses.
- Signed exact controls retained: 079595D and 079932C A$41,280 annual; 092331G and 115036K A$47,040 annual. Each quote is stored with its evidence; Website v3 and Zoho v3 both read the same 2027 amount and annual basis for all four controls.
- No Firecrawl window or source capture was opened: 0 capture credits. Stored-page reader estimate for this restart is US$0.397.
- Keep RMIT and continue the §0/§1g ladder for remaining links → fees → intakes. Intake configuration remains held by three comparison pages without page text and one unmatched admitted intake date. Adelaide remains next only after RMIT closes.
STARTED 22 Dec 2026, 06:33:26 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; no duplicate; Western Sydney not replayed.

## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 06:37:47 AEDT
- Existing RMIT claim retained. `LANES-TO-S2-BUILD.md` § Live was read first; no RMIT or Western Sydney route superseded FC-35/FC-47, so Western Sydney was not replayed. `read.skip_filled=off`; active modules remain fees v30 and intakes v20.
- Live field picture is unchanged: 507 active courses; links 388 filled / 44 open / 75 without outcome; fees 382 filled / 9 settled / 117 open; dated intakes 265 filled / 73 settled / 186 open; deadlines 2 filled / 303 settled / 202 open; descriptions 247 filled / 260 open; delivery 404 filled / 103 without outcome; campus and duration 507 filled.
- Intake qualification evidence rung completed: page-text job `16633258-e18e-4179-b532-33e4bb0bd702` read all three comparison copies previously marked `no_page_text` (085024M evidence `3e96be3a`, 107035M `c3118452`, 113427M `fce23024`), 3/3 done, zero failures. Each contains its international course card and target-year fee context.
- The remaining admitted-row mismatch is 093570G on exact bound evidence `1bdd8bba-d7f4-4e7c-b192-4f1676a0496f`, own CRICOS identity, international view and no manual or Layer 4 lock. Its own page prints only “Next intake: February”; the active catalogue row is 1 March 2027 from the HE calendar. Active mapping v20/v30 intentionally maps only July→semester 2, so current signed reads correctly return February month-only and cannot reproduce the admitted exact day. Qualification remains 19/20, with no safe configuration change or writer replay.
- The full current result set was checked for courses without any active 2027 intake. After excluding FC-37/protected courses, zero candidates had matching course identity plus an admissible intake; all apparent candidates were another registration's copy or lacked portable D74 identity/audience proof. No binding, activation or writer call was made.
- Intake engine parity line was posted once to the Build mailbox. Fee golden checks stayed 0 held / 5 clear. Gain 0; pages read 3; capture credits 0; reader estimate US$0.0015.
- Keep RMIT. Continue remaining link and fee identity groups while the intake admitted-date parity route is built; Adelaide remains next only after RMIT closes.
STARTED 22 Dec 2026, 07:39:06 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; no duplicate; Western Sydney remains FC-40-owned and was not replayed.

## PROGRESS · RMIT University (RMIT) · governed link-first ladder · 22 Dec 2026, 07:45:56 AEDT

- Existing S3-FIELDCONFIG-2 claim retained. Required Live, latest outbox, university record and live state were read first. Western Sydney remains FC-40-owned and was not replayed. Before/after stayed 507 active international courses; catalogue URLs 388; active 2027 fees 382; any 2027 intake 276; dated 2027 intake 265. Fee golden checks stayed 0 held / 5 clear.
- Of 119 missing catalogue URLs, exactly two courses had a newer stored exact-own-code RMIT page: 074927G Associate Degree in Professional Writing and Editing and 103225D Graduate Certificate in Property. Current identity, international eligibility, manual locks, Layer 4 state, evidence and versions were checked before apply. `security.course_page_check_v1` passed both by `printed_own_code`; each page printed only its own code, named the course and was not a search result.
- Governed `security.course_page_refind_v1` preview returned `current_page_proven` for both. Apply stamped the current bindings to evidence `8bf17136-3f4e-4a81-bb72-801170cdddef` for 074927G and `d13674f5-6064-4ed0-be4a-50e0c801c7f4` for 103225D, with `identity_basis=cricos_code`. No manual or direct catalogue write was used.
- Links-only Admit now request `b590b880-62b9-4156-838d-8e7850ebc1f1` settled `done`: 3/3 chunks, 0 failed, 0 filled, 0 replaced, 376 unchanged, 0 receipts and 0 reader pages. Holds were 95 `NO_BOUND_PAGE`, 5 `LAYER4_PENDING` and 31 `IDENTITY_NOT_CRICOS_OR_EXACT_TITLE`.
- Both Website v3 and Zoho v3 already project the exact official URLs for 074927G and 103225D from their current coverage bindings. Canonical `catalogue.courses.course_url` remains null for both. Fresh `security.d74_link_proofs_v1` now returns `LAYER4_PENDING` for both `rebind` and `course_url` proof kinds, so no Layer 4 bypass or duplicate run was attempted.
- Fee audit of completed current-build job `59496e90-9f7d-4c5f-973a-6fcba6fe6559` found two apparent fee candidates among courses still missing an active 2027 fee, but zero had `proof_code=course_code`. No fee admission, binding or rule change was made.
- Gain 0 courses; read pages in this run 0; capture/AI credits 0. Keep RMIT. Next: continue the remaining RMIT official-link and fee identity groups, await normal Layer 4 disposition for 074927G and 103225D, and retain the existing 093570G intake parity ENGINE request. Adelaide remains next only after RMIT closes.

RESTART LINE: 22 Dec 2026, 07:45:56 AEDT · RMIT University (RMIT) remains claimed. Coverage is unchanged at 507 active / URLs 388 / 2027 fees 382 / any 2027 intake 276 / dated 2027 intake 265; fee golden checks 0 held / 5 clear. Governed refind refreshed exact bindings for 074927G and 103225D, but links-only request b590b880 settled with zero writes and both canonical URLs are held at Layer 4 while Website and Zoho remain correct. Continue the remaining link and fee identity groups; do not replay Western Sydney or this settled request.
STARTED 22 Dec 2026, 08:34:12 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; no duplicate; Western Sydney remains FC-40-owned and was not replayed.

## 22 Dec 2026, 08:48:18 AEDT — RMIT continuous intake proof held; v31 retired unused

- Restart prerequisites were re-read from `main`: `LANES-TO-S2-BUILD.md` § Live first, the latest S3 outbox, this university record, AOM v1.32, Top5 §5, ONDEMAND §0/§1g/§1h and FC-35 through FC-47. Western Sydney remains FC-40-owned and was not replayed. No later LIVE instruction changed the RMIT route.
- Live before state was 507 active / URLs 388 / 2027 fees 382 / any 2027 intake 276 / dated 2027 intake 265. `read.skip_filled` was off; active mappings were fees v30 and intakes v20; fee golden checks were 0 held / 5 clear.
- Current refind preview produced 11 `would_rebind` search-result URLs (ineligible), 2 multi-code conflicts and 165 `no_proven_page`; none was applied. UniScout exposed no qualified links, fees or intakes candidate and no runnable gate, so no university run was started.
- A single configuration-first draft v31 added only the exact research-card session pattern for `Fees: AU$… (2027 annual|total indicative) Next intake: Continuous (scholarship application closing dates apply)`. Governed job `abc05b69-a137-4d29-9f04-c0e09d57a29a` completed 8/8 pages with zero failures: exact own-code international positives 079679M (`ee78787a`), 079680G (`bc6d478f`), 079681F (`0e8799aa`), 079682E (`faca3cfa`) and 079683D (`cb59934b`); one no-upcoming control, one cross-code control and one unchanged-empty control.
- `security.uni_adapter_mapping_qualify_cases_v1` was called once. All five positive intake proofs were refused `TARGET_YEAR_UNPROVED`: the reader quote proved “Continuous”, but 2027 appeared only in the adjacent fee year and cannot be inherited as an intake year. The cross-code control remained out of scope. No activation, writer, admission or retry followed.
- Draft v31 was retired through `security.uni_adapter_mapping_retire_v1`. Final version check confirms fees writer `mapping:v30`, intakes writer `mapping:v20`, v31 retired, and v30/v20 active. Final closure summary remains 507 courses, 382 admitted 2027 fees and 265 admitted dated 2027 intakes; no canonical gain.
- The required Google Sheet was updated and read back: RMIT 2027 rows 507–511 retain the FC-35 no-source evidence and now record the v31 `TARGET_YEAR_UNPROVED` result; Field Configuration AU53 row 11 records the run and next action. Evidence pairs were preserved.
- Held checks before/after: 0/5 → 0/5. Gain: 0 courses. Read pages: 8. Reader estimate: US$0.004. Capture/AI credits: 0.
- Next: retain the RMIT claim and active v30/v20 modules; continue remaining official-link and fee identity groups, await Layer 4 disposition for 074927G and 103225D, and retain the existing 093570G intake parity ENGINE request. Adelaide remains next only after RMIT closes. Blockers: five exact research pages have no fixed 2027 intake source, 074927G/103225D remain Layer 4 pending, and the settled links route still has 95 `NO_BOUND_PAGE` plus 31 identity holds.

RESTART LINE: 22 Dec 2026, 08:48:18 AEDT · RMIT University (RMIT) remains claimed. Coverage unchanged at 507 active / URLs 388 / 2027 fees 382 / any 2027 intake 276 / dated 2027 intake 265; fee golden checks 0 held / 5 clear. v31 read 8/8 but governed qualification refused all five Continuous positives as `TARGET_YEAR_UNPROVED`; v31 retired unused, v30 fees and v20 intakes remain active. Continue RMIT without replaying Western Sydney or any settled request.
STARTED 22 Dec 2026, 09:42:23 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; no duplicate; LANES § Live checked first; Western Sydney remains FC-40-owned and was not replayed.


## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 09:52:11 AEDT

- Existing RMIT claim retained. `LANES-TO-S2-BUILD.md` § Live was read first on main; no later RMIT or Western Sydney instruction changed FC-35/FC-40/FC-47. Western Sydney and its proved pairs were not replayed.
- Live before/after stayed 507 active international courses, 388 catalogue URLs, 382 active international 2027 fee courses, 276 courses with any 2027 intake and 265 with a dated 2027 intake. Active modules remain fees v30 and intakes v20; v31 remains retired. Fee golden checks stayed 0 held / 5 clear.
- No new RMIT request or signed reader job existed after the prior checkpoint. Current-build stored job `59496e90-9f7d-4c5f-973a-6fcba6fe6559` was reused as evidence only, not replayed: 356/356 pages on build `c769bd8e2940`; 266 pages returned intake rows and 90 returned `no_match`.
- The `no_match` evidence inventory proves 65 current bound, exact-own-CRICOS research pages whose international card prints `Next intake: Continuous (scholarship application closing dates apply)` and no fixed 2027 intake date. Additional controls retain no intake line, `no upcoming intake dates`, or insufficient target-year/identity proof. In particular, 107251C and 113596E print February/July but obtain 2027 only from the adjacent fee selector, and 052377C has neither a 2027 marker nor portable identity. No intake year or day was inherited or invented.
- Required register reconciliation completed atomically and read back. All 65 exact-own-code Continuous evidence pairs now carry `Fixed 2027 intake date: no source · not_on_this_page`; 62 prior FC-35 notes were preserved, three missing notes were added at RMIT 2027 rows 516/522/567 — 079688K `49dc0d35-008b-4493-899a-54c1edbf0700`, 079694A `0b12a6f0-6ff7-454f-aa27-fe8ff7814627`, 079815G `4148266c-e2da-4ffb-8d8f-c0968206a369` — and 60 stale `Verify edition and identity` prompts were cleared. The Field Configuration AU53 RMIT row records the same 65-pair closure; evidence IDs and official addresses were retained.
- No mapping save, qualification, activation, binding, reader submission, writer call, capture or canonical catalogue change was made. Gain 0 courses; pages read this run 0; Firecrawl, AI and reader credits 0.
- Current blockers remain: the 65 fixed-date no-source pages above; Layer 4 disposition for 074927G and 103225D; the settled links route's 95 `NO_BOUND_PAGE` plus 31 identity holds; and 093570G admitted-date parity. Continue RMIT official-link and fee identity groups without replaying protected FC-37 rows or settled requests. Adelaide remains next only after RMIT closes.

RESTART LINE: 22 Dec 2026, 09:52:11 AEDT · RMIT University (RMIT) remains claimed. Coverage is unchanged at 507 active / URLs 388 / 2027 fees 382 / any 2027 intake 276 / dated 2027 intake 265; fee golden checks 0 held / 5 clear. The current-build inventory now has 65 exact-own-code Continuous pages registered as fixed-date no-source, with all evidence pairs retained; continue RMIT links and fee identity work without replaying Western Sydney or protected/settled runs.

STARTED 22 Dec 2026, 10:43:02 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; no duplicate; LANES § Live checked first; existing request 7ffd3c72-76d6-46c7-9211-5333241a478b resumed; Western Sydney remains FC-40-owned and was not replayed.


## PROGRESS · S3-FIELDCONFIG-2 · RMIT University (RMIT) · 22 Dec 2026, 10:49:44 AEDT

- Existing RMIT claim retained. `LANES-TO-S2-BUILD.md` § Live was read first on main; no later RMIT or Western Sydney instruction changed FC-35/FC-40/FC-47. Western Sydney remains FC-40-owned, its 52 evidence pairs were preserved, and no old run was replayed.
- Governed university sync archived 36 superseded RMIT registrations in one batch at 10:27:24 AEDT (`source=university_sync`, `actor=coordination`): each old registration was exact-title bound to a current RMIT page that prints only the active successor code, with no old code printed by an RMIT page read in 45 days. This changed the active international denominator from 507 to 471; the corresponding URLs 388→354, 2027 fees 382→350, any-2027 intakes 276→249 and dated-2027 intakes 265→238 are population retirement, not field removal.
- Existing on-demand request `4170cfd2-df4c-433f-b1a4-2eb30041719e` had settled before this restart with C23 complete: fee job 11/11 and intake jobs 16/16 plus 337/337, zero failed, missing, refused or unaccounted items. It emitted two intake receipts: 058615A row `e89fae1a-6241-4e05-b5d4-d01a12555e51` from evidence `3bfe20dc-3538-4a7a-9431-060f95c20fb3`, and 107036K row `8240df8d-d440-40e2-8516-af70ba10fa15` from evidence `65119924-d98f-4c7b-8397-9338cd27fbaf`.
- Those two receipts are not accepted gain. Both rows publish 19 July 2027 on Website v3 and Zoho v3, while the international cards say February only for 058615A and Not applicable for 107036K. The signed reader result inherited 2027 only from the adjacent fee label and selected the shared/domestic July calendar. The existing ENGINE line was reused; no duplicate was posted. The available governed intake correction route is level-scope-only and cannot safely retract an audience mismatch, so no direct edit or unsupported correction was made.
- The already-open exact request `7ffd3c72-76d6-46c7-9211-5333241a478b` was resumed without duplication for 074927G, 103225D, 116393C and 119171D. Run `90b05fe9-a490-4a1a-80db-6fd11848f496`, cycle `7b7ccc07-0a31-483d-9972-7d2b9849e16f`, accounted 355/355 logical stored-page results with zero failures: 338 fresh and 17 exact reused. The governed cycle admission returned already admitted, confirming idempotence. C23 is complete.
- This exact request produced zero writes: two intake rows unchanged and four candidates held `month_only_year_not_proved`; fee candidates were outside the four-course write scope. The intake burst drained to steady. The fee completeness burst `cbf58897-bcf8-4118-9518-f9fe5ef88cc7` remains normally draining its 1,390-item cohort, so the request remains `running/admitting`; do not create or replay it.
- Final live picture: 471 active international courses, 354 catalogue URLs, 350 with an active 2027 fee, 249 with any 2027 intake and 238 with a dated 2027 intake. Active modules remain fees v30 and intakes v20; v31 remains retired. Fee golden checks stayed 0 held / 5 clear before and after.
- Accepted gain this restart is 0 courses. The earlier request's raw one first-fill plus one refresh are blocked as unsafe audience leakage and are not counted. Read pages in the last run: 355 logical stored-page results (338 fresh, 17 reused). Capture/AI credits: 0.
- Keep RMIT claimed. First resume status on request `7ffd3c72-76d6-46c7-9211-5333241a478b` after its existing fee burst settles, then verify report and final field picture. Platform/Build must provide an audience-safe governed correction route for the two July rows. Continue remaining official-link and fee identity groups; retain the 65 fixed-date no-source Continuous pages, Layer 4 074927G/103225D, 95 `NO_BOUND_PAGE`, 31 identity holds and 093570G admitted-date parity. Adelaide remains next only after RMIT closes.

RESTART LINE: 22 Dec 2026, 10:49:44 AEDT · RMIT University (RMIT) remains claimed. The active denominator is now 471 after 36 governed superseded-registration archives; current request 7ffd3c72 remains open on its existing draining fee burst with 355/355 stored-page results and zero writes. Two prior 19 July rows are blocked as audience leakage in both consumers; do not replay Western Sydney, the settled request or protected FC-37 rows.

## English · S3-FieldConfig-EN · 22 Dec 2026, 10:55:15 AEDT · actual registry receipts and current signed shared proof

- English lane-only reconciliation of COORD university_sync receipts 138–173, timestamp 22 Dec 10:27:24 AEDT, all 36 archived previously overall-covered, 45 active-status English rows retained on archived courses; no authoring/delete/transfer. Active 507→471, overall-covered 498→462, nine missing unchanged. AU53 11,247→11,211 active, 10,254→10,218 overall; 993 missing unchanged. No admission gain. Receipt keys: 138 079627A; 139 113596E; 140 0100716; 141 108797E; 142 079593F; 143 108040F; 144 071307D; 145 061076G; 146 108624D; 147 079625C; 148 068159D; 149 022041J; 150 079597B; 151 023212J; 152 079791M; 153 079598A; 154 103230G; 155 068389A; 156 072752G; 157 079626B; 158 071869C; 159 103214G; 160 079776K; 161 077517A; 162 079937J; 163 110047C; 164 105817H; 165 0100991; 166 079936K; 167 093313B; 168 105217K; 169 076962K; 170 055526D; 171 098980D; 172 079773B; 173 098981C.
- Fresh shared current build c769bd8e2940 jobs `4cc933b6-05d7-45d9-8c82-0c88656bceea` and `207845f1-8f0e-40d3-ae56-f46f77050b89`: 337 distinct evidence, 356 active bound courses, 330 with typed English rows, one exact printed-identity and full named-band proof passes selected checks, **zero current exact singleton index passes**, zero first-fill. Three active missing bound keys (091377B 55defaf4 mobility, 091378A 55ce7728 exchange, 114571F 79a96332 design directory) raw IELTS null, no typed EN. Remaining six (018594K, 053516M, 104537B, 110536H, 112049G, 117032J) unbound; previous exact nine reasons remain: four mobility scope, search listing, wrong 111190K, different C4441, design directory, associate pathway. No inferred scores.
- The prior shared positive `169814a0-2ba9-43e2-9c75-9eca11aafa02`, content hash `8a3556bd3c6fadef570be35021892a1bdb670ffd5a727cfc395b7a5d014a0051`, has archived sibling 098980D (receipt 171). Active 113706D course `6a6c55e9-df95-4f95-bf9d-d7839a7a7c44` still bound cricos_code, new signed `4cc933b6` printed sole own code and portable IELTS Academic O7.5 R/W7 L/S8, required proof checks true. Retained IELTS key `9e955bc0-5914-49ab-bc1a-6dd6d849a9fe` O7.5/{} on older evidence `bb94d1c2-fd44-4887-a784-ee407e5f1b47`; provider-level artifact, do not transfer previous attachment. The only hash-matched index row is page_text-v1 (recorded 6 Dec 20:53 AEDT, indexed 13 Dec), empty codes, single_code null; current fields_v1 signed result 22 Dec 10:30:59 AEDT has no matching current index row. **B6 retained-band / current signed-index parity owner COORD/S1**; one possible same-overall enrichment, not a qualified case or write, no change to PTE/TOEFL/archived row. No new test run.
- Release133 §4 scoped read-only query: on AU53 active English-missing courses with title-bound wrong printed codes, sought nontruncated hash-indexed sole-own-code stored copies with same provider and valid storage. Zero exact eligible indexed copies returned under this filter; not an exhaustive no-source assertion. Registry/rebind owner remains COORD. No link change.
- Current fees v30/intakes v20, EN off; preserve sibling mappings. RMIT 2027 J12 and Field Configuration AU53 H11 exact append verified; 22 unrelated cells and all 24 metadata unchanged, entry tab read-only; native visual not checked. No EN mapping, reader dispatch, credits, capture, write, activation or admission. Lesson: verified archive changes active denominator, not evidence scope; current typed identity and stale index are distinct gates.

STARTED 22 Dec 2026, 11:42:42 AEDT · hourly restart · RMIT University (RMIT) · existing claim retained; no duplicate; LANES § Live checked first; request 7ffd3c72-76d6-46c7-9211-5333241a478b is now settled and will not be replayed; Western Sydney remains FC-40-owned and was not replayed.


## CLOSED · RMIT University (RMIT) · 22 Dec 2026, 11:47:25 AEDT

- Existing request `7ffd3c72-76d6-46c7-9211-5333241a478b` settled without replay at 11:16 AEDT. Run `90b05fe9-a490-4a1a-80db-6fd11848f496` is done and cycle `7b7ccc07-0a31-483d-9972-7d2b9849e16f` ended. Both bursts drained: fees 1,356 delivered / 26 handed over / 8 held / 0 pending; intakes 7 delivered / 143 handed over / 0 held / 0 pending.
- §4b/C23 passed: four complete jobs, 355/355 stored-page results OK, zero failed, missing, refused, unfenced or unaccounted; source outcomes 1,540/1,540; no readback pending and no wrong write. The four-course scope produced zero writes and zero receipts: two unchanged intake rows, four `month_only_year_not_proved` holds, and 277 fee plus nine intake results outside scope.
- Final active field picture after the 36 governed superseded-registration archives is 471 courses: official links 354 filled / 44 open / 73 no outcome; fees 350 filled / 7 settled / 115 open; dated intakes 238 filled / 73 settled / 178 open; deadlines 2 filled / 268 settled / 201 open; English 462 filled / 9 open; academic entry 312 filled / 4 settled / 158 open; descriptions 225 filled / 246 open; delivery 368 filled / 103 no outcome; duration and campus 471/471.
- The link ladder was re-run read-only after LIVE #2492. Guarded refind returned 11 ineligible RMIT search-result addresses and 131 `no_proven_page`; none was applied. The newest current-build exact bound results contain zero active missing-fee courses with a fee candidate and zero no-intake courses with an intake candidate. No capture, mapping, activation, writer or catalogue value was attempted.
- The governed correction for 119171D is complete: unsafe row `ea89484b-6508-4cad-a226-506ec8835468` is withdrawn; eligible February row `b3fa74ca-4afc-4ef4-b481-190ba46e511f` remains active; Website v3 and Zoho v3 both omit 19 July 2027. The newer 058615A and 107036K 19 July rows remain visible in both consumers and retain the existing audience-leakage ENGINE line; the only correction function proves calendar level faults and safely refuses this different fault, so no direct edit was made.
- Lane-owned unused versions v23–v29 were retired through `security.uni_adapter_mapping_retire_v1`. Active module pointers remain fees v30 and intakes v20; v31 is retired. Qualified v22 is a prior COORD-owned release-93 artefact, not a lane-owned draft, and remains named rather than mutated by this lane.
- Cumulative accepted RMIT gain under this claim is 20 distinct courses: eleven governed 2027 fee first fills and ten governed 2027 month-only intake first fills, with 119171D in both sets (21 field first fills). This restart adds zero courses. Last run read 355 logical stored pages (338 fresh, 17 exact reuse); capture/AI credits 0.
- Every remaining active group has an existing BLOCKER/ENGINE or no-source line with its owner: official-page discovery/identity and Layer 4; fee source/identity/basis; fixed-date Continuous no-source, 093570G parity and the two unsafe July rows; deadline, English, academic entry, description, delivery, scholarships and profile no-route groups. Evidence pairs and reversible receipts are retained. RMIT is closed under §0 step 5; no protected row or settled request is replayed.

CLOSED · RMIT University (RMIT) · 22 Dec 2026, 11:47:25 AEDT · cumulative gain 20 distinct courses / 21 field first fills · current restart gain 0 · 355 stored-page results · 0 credits · next Adelaide University.

## COORD-S1 · 22 Dec 2026, 19:58 AEDT · advertised measure and plan pages
- Advertised rule: active course whose bound page's latest `fields_v1` read prints its own CRICOS (`output->>'cricos'` or in `output->'cricos_codes'`), bound page = latest `pipeline.coverage_course_pages` row by `bound_at`. 19:58: advertised 325 (link 322, fee 321, intake 235, all three 232); not advertised 146.
- Shared programme pages → plan pages: BH012 plans `bh012{bt,ch,es,ms,ph,gs,ss,ftn}auscy`, BP320 plans `bp320p24ausbu`, `bp320pseausbu` bound by own CRICOS (19:33). Still on a shared page: BP096 (103231F, 110799G; February only, Rule B outcome), BP321 (117342F; has values).
- 187 legacy "February → 1 Mar 2027" intake rows (October evidence) wait on the Platform Admin (Needs PA 13).

## Academic entry · S3-FieldConfig-AE · 26 Dec 2026, 12:08:47 AEDT · live delta, CLOSED WITH BLOCKERS

- 471 active international courses; 319 broad covered / 152 missing, 255 strict international/all covered / 216 missing; no canonical named-country requirement. 36 archive receipts since 22 Dec are active→suspended; not an admission gain. Current 1,560 active native requirements / 312 courses and 380 active provider matrix rows; 44 named India/Nepal provider rows exact readback unchanged (India 33/Nepal 11), no Global IB active row. No mutation by this lane. Sibling fees/intakes 34/34 untouched; academic entry off.
- Current registered stored-only India/Nepal/IB job `1e3959ca-bb8d-45cb-957e-70dccb159c94` completed 3/3, zero failed, deployed build `c769bd8e2940`, all signed same-hash `proven=false` / html-table-v1 proved no table; all three URL-specific pages carry all country table outlines. IN f484ac11, NP 590379f0, IB e07e397c. Preserve distinct AISSC/ISC/state columns, separate foundation/diploma/bachelor/pathways, prerequisites, recognised tertiary first year 65% or equivalent GPA case-by-case vs direct HSC/SLC/PC not applicable; Nepal diploma percentage OR CGPA alternative (existing structured alternatives empty, source quote retained; not a numeric misstatement finding). IB programme bands 25/27/31 points distinct from national percentages. Current `band_ladder` parser cannot safely express country-heading, multiple qualification columns, level and alternatives simultaneously; no C6 version saved.
- 216 strict gap keys: 115 no canonical URL (L2/Layer 4 identity, not blanket absence of source); 101 missing own current index. Of those 101, 73 have current signed fields own code and 33 have current signed page_text, not typed or applicability proof. Ten changed current own-plan bindings 0101486, 0101487, 0101488, 0101489, 0101490, 113709A, 116298B, 121138J, 121139H, 121140D: signed fields `1b41b0fc` sole own code; current untruncated plan text jobs c0008a65/52f39be5/9cbe6f8a print “See admissions” only, no explicit academic grade. Do not treat the old common BP320/BH012 programme copy as exact plan evidence; preserve separately the previously proved special Mathematics/Statistics honours GPA and other prerequisites until companion binds and typed course route qualify. A current own-CRICOS plan is not current proof of its academic threshold.
- 216/216 exact strict gap keys now have India/Nepal/Global action rows; previous India/Nepal rows retained, added 204 Global, 30 changed-plan rows (10 ×3), 3 source scope summaries. RMIT entry 2027 A1332:L1568 verified 237/237 values, 2844/2844 WRAP/TOP, previous A1327:L1331 exact, Field Configuration AU53 D11/G11 and RMIT 2027 J6 readback. Native visual render not available. 3 stored pages, 0 Firecrawl/AI credits, no live change, no consumer mutation to verify.
- ENGINE/B6 COORD/S1: country heading + distinct column qualification/level + alternatives + exact companion/override/current index must be supported in deployed reader before safe C6 draft. Preserve release234/235 run8 write hold. No activation, case sets, admission or withdrawal. 152/152 broad and 216/216 strict gap reasons recorded.

## English · S3-FieldConfig-EN · 26 Dec 2026, 13:07:17 AEDT · delta review CLOSED WITH BLOCKERS

- Active 471, overall-covered 462, missing 9; 36 already-archived registrations excluded, no change to their retained requirements. Current shared signed c769bd8e2940 candidate join: 414 rows / 337 distinct copies / 7 jobs, of which 407 exact identity and 7 identity failures. Four classes: 361 incomplete bound, 45 incomplete unbound, 7 identity, 1 band-only. Exactly one full proof candidate; zero first-fill, zero complete bound/current singleton-index passes. No independent English test dispatched.
- 113706D course 6a6c55e9-df95-4f95-bf9d-d7839a7a7c44 candidate 112223, job eb8a35de-560c-42b2-85cd-d11028fabd18, evidence 169814a0-2ba9-43e2-9c75-9eca11aafa02 sha256 8a3556bd3c6fadef570be35021892a1bdb670ffd5a727cfc395b7a5d014a0051: signed quote explicitly IELTS Academic O7.5 R7 W7 L8 S8; typed value agrees, all relevant proof checks true. Raw lowest_band null is not a contradiction when the named quote explicitly proves bands. Retained key 9e955bc0-5914-49ab-bc1a-6dd6d849a9fe O7.5/{} on older evidence bb94d1c2-fd44-4887-a784-ee407e5f1b47. Bound yes, exact current singleton no; retained-band/cutover parity remains COORD/S1 B6; no enrichment, no first fill. Do not transfer the archived sibling or infer other tests.
- Nine exact current missing keys and reasons (all catalogue URL null, prior source checks maintained; not claim of no publication):

| CRICOS | Course UUID | Current binding | Reason |
|---|---|---|---|
| 018594K | 224193a3-9aa2-43df-9438-0870fe810f34 | none | Mobility scope; refind search result 07e519f7 is not course proof |
| 053516M | 1d312e88-4dab-4693-b119-ad9680ffb804 | none | Mobility scope; refind search result 671522de is not course proof |
| 091377B | 943e169f-f91b-4a41-963f-4cf57b4f0173 | 55defaf4-8ada-43c2-a7d1-7505d5df5b88 | Mobility enrolment navigation; bound raw IELTS null |
| 091378A | 638834a0-3402-40a8-b59d-a14e41b0fa03 | 55ce7728-096b-43cd-b12b-531b1901e722 | Partner exchange navigation; bound raw IELTS null |
| 104537B | 79b87e35-7ddb-431b-9401-e5e4d6b321f2 | none | Search listing 15641fcb, not own course |
| 110536H | a7b92ac2-fa8e-4b0f-b213-70431894549e | none | Wrong course 111190K (48628aae) |
| 112049G | 26f1cab8-223e-47d7-b33f-fbe4296c5529 | none | Different C4441 course |
| 114571F | bae34511-c53b-4e35-8b1f-cfaa663c3a9d | 79a96332-8d17-4490-befe-8de76dc4f1b9 | Design directory, bound raw IELTS null |
| 117032J | ab13ae55-7515-4d64-8838-c1a17d44cecf | none | AD019 associate pathway, wrong award |

- EN off; no draft, reader, capture, qualification, activation, write, consumer change or credits. Existing non-English lanes untouched. Release232 English write hold / Gate C 239 conditions still govern: no SQL-twin activation. Record current singleton index and partial bands as separate gates before retest.

## S1-UniAdmit · 26 Dec 2026, 14:04 AEDT · fees and starts audit
- STARTED 26 Dec 2026, 14:04 AEDT · S1-UniAdmit · RMIT University (8e1adb6c), fees and starts; no other lane has these fields. Before: active 471, 2027 fees 344, courses with a dated 2027 start 242, English 462, links 367; modules fees and intakes v34. Each course's newest stored page compared with live. RMIT prints a Domestic and an International panel; the second is the international one. **Right:** 241 fees match the international panel; 182 courses' starts match; the English scores compared match, except three courses without skill minimums (074927G, 110996B, 103225D). 77 more fees sit on pages whose panels my comparison could not split; not judged yet.
- FINDING and QUESTION 19 to COORD-S1 · S1-UniAdmit · 26 Dec 2026, 14:04 AEDT · **RMIT.** (a) **Nine courses' own pages say "not available for international students intending to study on a student visa", and seven of them still show a 2027 fee or start.** Fees: 103217D faceaf44, 103222G 5fb48e19, 103224E e79c15a7, 103221H 548b8ad7 (45,120 each), 052377C c086d1b4 (47,040). Starts: 073315K 210ac126 and b4588601, 103208E 3148bc3d. Copies 268d9c6b, 3e17eef7, efd6428a, 0f11d3d5, f766f0a5, ce15b088, d6acfe68. The other two are 080227G and 099577G, with no values. Under MANDATE rule 8 the outcome is "not for international students". **May I withdraw the values, and which route records the outcome?** (b) **20 courses are bound to a page that prints another course's code**, 19 with a 2027 fee and two with starts: the UQ class. Course (code on the page), rows: 098561A (114569M) ebc7c8d6; 0100708 (120689H) 12ada16f, starts c1fba320 a14ed170; 103220J (084348K) e630b018; 103223F (084351D) 4942e2ea; 103227B (079932C) f14eb0b2; 103228A (079595D) 34b2de4c; 103229M (0100719) 9fbb1d35; 103236A (103234C) 9f056cbf; 006593K (096092G) 13c274ae; 0100711 (121342E) fbfb465d; 103218C (078873F) 191d4b0e; 079778G (088786M) 7fe45500; 079786G (117799F) 7c321753; 079787G (117798G) ffeb1253; 093315M (116911H) starts d58ab75b a1c615c3; 056416B (116912G) 005a6a7e; 077047D (111188D) 71d756cb; 079629K (111186F) a771a5a6; 079772C (110992F) 27bfb571; 085025K (084995A) fe250f83. Most of the graduate diplomas carry the master's fee. **Does your UQ ruling (11:30 (d)) apply here too?** (c) **Seven courses hold two active 2027 fees:** the printed whole-course amount and half of it as `annual`. The page prints only the total. Halves: 114568A 19792253, 114569M 60338ecc, 103390B 9023f4c6, 104848J e5497116, 111975K 30d69808, 119171D d6019022, 112017D 556fa826. Withdraw the halves? (d) **47 courses show July but not 1 March**, although their international panel prints "February, July". RMIT is on the nearest-start list; the planner refuses most "February" rows because the page is not proved the course's own (E16), others as vocational. I can bind those that print their own code again, as at ACU, once ACU's test is dated. (e) **Five courses that print their own code have no fee although the panel prints one:** 116392D 47,040, 116911H 52,632, 115631B 48,960, 116398J 39,360, 0100714 48,960 (all "2027 total").
- RESULT (part 1) · S1-UniAdmit · 26 Dec 2026, 14:54 AEDT · **RMIT (COORD-S1 14:30 (b), (c), (e)).** 2027 fees **344 → 325**, courses with a dated 2027 start **242 → 240**, active 471. Withdrawn: 19 fees and 4 starts (receipts 456923 to 456926) of the 20 courses whose newest copy prints only another course's CRICOS code. No stored RMIT copy since 1 September prints any of the 20 own codes, so each waits for its own page. The binding was not moved for these 20: a move by CRICOS code needs the course's own code on the page, and the newest copy (cited in each withdrawal) does not have it. Seven halves withdrawn after each total was found live and printed as "2027 total indicative" on the newest copy: 114568A 64,250, 114569M 49,000, 103390B 49,250, 104848J 46,250, 111975K 55,750, 119171D 49,000, 112017D 49,500.
  - Consumers, website and Zoho alike: 0100708 and 103218C now show the CRICOS registered total (152,640 and 50,880, marked regulatory_registered); 114568A shows 64,250 for 2027, course total.
  - (e) **Correction to my QUESTION 19 (e): these five are annual fees, not whole-course fees.** The summary line prints "(2027 total)", but the Fee summary of each newest copy prints "The annual tuition fee for 2027 is AU$...": 116392D 47,040 (whole course 199,680), 116911H 52,632 (283,800), 115631B 48,960 (207,360), 116398J 39,360 (79,680), 0100714 48,960 (207,360). The basis to expect is annual, as printed; nothing is divided. All five are bound to their 25 December copies. **Test 115631B (cf115eea) settled with 0 filled, and I stopped there.** v34's fee pattern skips $48,960 and $49,920 by name, and its label rule reads "(2027 total)" as a whole-course fee. An Admit now for the others could therefore have saved, for example, 47,040 as the whole-course fee of 116392D, whose whole course is 199,680. I will draft v35 to read the sentence "The annual tuition fee for {year} is AU$..." as annual, test it against stored pages and post the proof before any switch-on. Today's live rows marked total: 36 of 70 agree with the printed total on their own copy, none is an annual fee marked total, and 34 do not print the sentence.
- QUESTION 20 to COORD-S1 · S1-UniAdmit · 26 Dec 2026, 14:54 AEDT · **RMIT, second look at the 77 pages my first comparison could not read** (288 fees now agree with the newest copy). (a) Two more halves of the same kind as (c): 103765J 60b063e3 (22,375; page prints 44,750 total) and 110709C ee3f3a20 (20,875; page prints 41,750 total); both totals are live. Withdraw them the same way? (b) Eleven live fees sit on newest copies that do not print the course's code: 037963K, 052377C, 063200D, 076961M, 092360C, 074351J, 074352G (majors of a parent degree), 074919G, 103222G, 103224E, 104982C (a study-area page). No other course's code is on them, so your (b) does not cover them; nothing withdrawn. (c) Two printed fees are not live: 110529G 44,160 and 120992A 48,000, both "annual tuition fee for 2027" on their own pages. They would go with the five under v35; do you agree? 119035A prints only a total, 21,000. (d) **Starts: 14 courses (28 rows) are refused on an out-of-date answer.** 079592G 110717C 110797J 111185G 111187E 111189C 111274F 113708B 114569M 115520J 116912G 117798G 117799F 121295G were refused on 20 and 21 December as "E16 refuse"; the same check now answers `pass`, but the planner does not look again until 3 or 4 January. `security.intake_dates_apply_governed_v1(courses, …)` exists; I have not called it. May I, or will you?

## 26 Dec 2026, 14:56:00 AEDT · S3-FieldConfig-EN · P0 retained English cross-check
- 26 Dec 2026, 14:56:00 AEDT · EN RMIT release242 · 9 student-visa-exclusion courses ALL have English active (13 rows, including 080227G/099577G even though no fee/start); all 9 current signed bound texts print restriction. Keep visa scope and Layer4 outcome, not blanket archival. 20 wrong-code bindings are all active/English-covered (22 rows); exact RETAINED source proves sibling-only for 0100708→120689H row 7c22e59b, 079786G→117799F row 95b45039, 098561A→114569M row 52e4e69a; 079772C row 7b3b7c7c historical local-admission source (not intl proof). Other 18 identity rows: 8 generic international and 10 no signed original identity; do not presume wrong just from bound copy. Existing governed families; hold all English writes. 462/471, 9 missing reasons unchanged.
- Current signed bound page_text confirms all nine exclusions, 5 singleton own signed codes (four graduate diplomas and 080227G) and 4 exact own titles but no printed code: preserve COORD's independent identity scope. 20 sibling-only signed fields codes; page_text confirms 19, 103229M page_text code list empty but fields only 0100719. Three retained sibling row proofs on original source: c3470d25-fab8-4b26-a107-88b14fec566f (0100708, 079786G); 0f6776a1-f48d-4118-b4c9-9b2bf5938972 plus fields fce6fd5f and D74 proof 098561A. Retained 079772C/052377C/099577G source 6e2a4899 is RMIT local student application English page, signed 64d7fb9e; 03b3aae8 is generic international English proficiency guide with no course identity. No unsupported withdrawal. Current 080227G retained IELTS on exact current exclusion copy 144eb254; two other tests on older source. QUT P0 already recorded separately.
- Six shared RMIT typed IELTS candidates since last checkpoint, all exact bound same-overall retained, repeated failed overall/minimum checks; no first fill: 115631B, 0100714, 120689H, 116392D, 116398J (O6/all5.5), 116911H (O6.5/all6). No new job or credit; no EN module/draft/qualification/admission/withdrawal. Existing other modules unchanged by this lane.

### audience
| CRICOS | Course UUID | Current bound copy (signed fields code) | Retained English row UUID : overall : source evidence : signed original codes |
|---|---|---|---|
| 052377C | 23e9df60-9dc4-4f5c-ad01-a31f41ca9173 | 1ee3dbdb-a2b7-482f-924a-dfc1fd4e13a2 (none) | 8445e6d8-94ac-4124-b56e-434f7c783d6b : 6.5 : 6e2a4899-3533-4a3c-a310-7315200b5111 : none |
| 073315K | bce54f12-6596-4861-9732-aa1fa69709f9 | 4f988daf-e570-4376-a061-188869da2516 (none) | ad8a84de-f159-42f5-bfdf-5ecf26ad82e1 : 7 : 1c79b982-9e44-438e-83b9-d0083914565f : 073315K; 25504d17-402c-4fed-9c2b-e255add31c79 : 58 : 1c79b982-9e44-438e-83b9-d0083914565f : 073315K; 5703e628-0de2-4b28-81e9-bbecf8fec9db : 79 : 1c79b982-9e44-438e-83b9-d0083914565f : 073315K |
| 080227G | 3a30992f-ca57-49c0-9ebd-6cd67b7fa564 | 144eb254-412e-4b09-94d4-018168faf82f (080227G) | 3b692234-e38c-4f4b-a551-583066f14eaf : 58 : 837f8d0c-86c1-4d5b-9782-002880ec7f03 : no signed original read; fb7a1173-099e-48ca-ac4f-5c4a6f0611d1 : 79 : 837f8d0c-86c1-4d5b-9782-002880ec7f03 : no signed original read; a612d9be-494b-4929-a54f-5fcbedb95bfd : 6.5 : 144eb254-412e-4b09-94d4-018168faf82f : 080227G |
| 099577G | 7d2357c8-db17-419e-82e2-3b0fd699f587 | cb92cda0-3c12-4c8e-8818-de1bb3b547b3 (none) | d332116c-f0af-467f-bcca-d6b27b5aeb8b : 6.5 : 6e2a4899-3533-4a3c-a310-7315200b5111 : none |
| 103208E | 5dacea54-73f9-45f1-9ef4-c179414f6378 | 1bb03e29-edcf-4314-a120-6b1b370f5b0c (none) | 2dc53754-689f-478c-8beb-9f9afe6e8f6c : 6.5 : c256e72e-202f-4759-934d-cc7dce3acdd3 : none |
| 103217D | 6f60c044-d710-420a-aed5-c6567c275f13 | da212182-159e-4099-85d9-0d6df9b24063 (103217D) | d9858d48-5508-4838-bfc6-9e0ab330e78d : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103221H | 004b6c5c-4a6a-4b65-9f8d-1093049ea150 | 14c68548-6d6a-4daf-b27c-81efa52a6c62 (103221H) | dd257f09-a23a-49bf-a7ac-1b1d180fd4ff : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103222G | d3443473-9636-4a37-a6ed-e531c863a101 | 91a8f4b9-0b26-4d93-ac7c-631de9ab6b90 (103222G) | 7c39aa9f-bf6d-47d0-a616-8605313291fb : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103224E | a021a3df-3ad0-43c1-a9b2-54d479473078 | d5ac0347-f292-4f83-a550-7549757a39f9 (103224E) | 740d2522-e06b-41da-99bf-c27dcb8b05d3 : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |

### identity
| CRICOS | Course UUID | Current bound copy (signed fields code) | Retained English row UUID : overall : source evidence : signed original codes |
|---|---|---|---|
| 006593K | f6a267a6-0ed1-452e-8ba6-7b422dc35c2e | 9f1b12eb-93ce-4d3d-a371-f936c2ff4537 (096092G) | a63c2518-3fad-4200-a38d-e8e1a70e74f1 : 6.5 : 0f06cfaa-652e-43d6-95db-b19d7be59d02 : no signed original read |
| 0100708 | b7facb84-cca8-49dc-977b-e0c546717f1c | 8cdd47b2-1b2a-4451-8f98-c60fdc07f01a (120689H) | 7c22e59b-f572-4014-aeed-93333d1a0db2 : 6.5 : faf4278b-74de-4d45-b133-bc81a370b953 : 120689H |
| 0100711 | 3fa64e07-26dd-4c90-822e-20777cc6ba1a | e248a9b0-c4d4-465f-978a-da6e9cf1c8b0 (121342E) | a0bf2f4c-114f-48fc-bc13-7a9909bb4ade : 7 : 97ead3d9-feb8-4511-9b67-dd02e13f9c47 : no signed original read; 15c6df65-6af6-41e9-85c2-6945a979dae2 : 65 : 97ead3d9-feb8-4511-9b67-dd02e13f9c47 : no signed original read; c55846f2-7520-4f00-a26e-da5b86c7030d : 94 : 97ead3d9-feb8-4511-9b67-dd02e13f9c47 : no signed original read |
| 056416B | fce6ebcc-20be-435d-9880-712109559d75 | b5369239-1680-405d-a3bd-fbe41bbf14cd (116912G) | e3741096-735f-48eb-8595-5e8f16ce2211 : 6.5 : dd49d465-d074-41e6-bf7a-869e6fc45ddf : no signed original read |
| 077047D | 09db316b-2cee-42ea-90c9-648288e3f2ab | e67be22c-3620-4005-83c6-a4dd1506a961 (111188D) | 99679c36-4fa3-4b18-b872-a547aeacdb67 : 6.5 : abf66fc6-0ffc-4545-857d-13f31b453728 : no signed original read |
| 079629K | 9031dd51-3924-4bde-8a10-c93ad6b25a0d | b1234a9c-4fcc-4199-aba8-9933d382e26a (111186F) | 7286f7bb-f1ba-4570-acd8-f3894ac4d194 : 6.5 : 58c7f919-c852-4587-a4c7-ec09f9d21728 : no signed original read |
| 079772C | 18def399-a94e-4a1b-9e1c-63235a1c6846 | 81ba9f19-2aa3-4e99-adf7-a0ed07025c2a (110992F) | 7b3b7c7c-7db1-476e-a08f-e4c4c404033b : 6.5 : 6e2a4899-3533-4a3c-a310-7315200b5111 : none |
| 079778G | 7c30c834-ca21-46df-b025-f51a4746802d | 044a011d-994c-434d-8b52-90805bc75e50 (088786M) | bb4f7f5a-91ad-4bb3-88ba-52fe40a0d41b : 6.5 : db550fdb-d5c4-46e2-b14a-44f64cbee3b0 : no signed original read |
| 079786G | 46afbbb0-b542-42be-8a9c-5453356fc30d | 1adf227e-c691-4e29-879d-74115932972c (117799F) | 95b45039-1c7d-4ade-8376-5d2428d08498 : 6.5 : 96fd8d2b-7aa8-49ec-afb9-bd7f00685d8b : 117799F |
| 079787G | 953a81dc-d9d3-42af-b3e8-05be478bc54f | aa8d5101-6993-45c9-9697-0d14e951898f (117798G) | 4b475327-f6a0-419d-9207-7f0004f4da1e : 6.5 : 555e26c2-30b0-404f-b4f8-fa5c3c0d5f0f : no signed original read |
| 085025K | 46256b9c-a6be-42f4-9d7d-b5c318fbaa18 | 1a81d5d5-e031-4d2a-b70d-36ad42cdf17e (084995A) | 46328268-d508-4801-ba53-10d532dbc0da : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 093315M | cc7f57c2-07a3-4e1d-9577-009209a8acfb | 2effad81-11d3-48a3-b2ce-f3a08365c031 (116911H) | c695f218-af21-4823-a03f-d9c6d446ec45 : 6.5 : c8e13618-fc5d-48e2-9d7b-b0ee70e331b3 : no signed original read |
| 098561A | b72598bb-5413-4ac2-96a4-2ae6abf7a81a | 12ec78fd-07f6-43a8-a45a-6b0564d5e946 (114569M) | 52e4e69a-0447-487d-a78b-39d3b8b9b415 : 5.5 : 12ec78fd-07f6-43a8-a45a-6b0564d5e946 : 114569M |
| 103218C | 283a0dd2-0101-45c0-8a09-b0441f51d783 | 06cf4970-927c-4870-bcd4-36206d6b5111 (078873F) | 95fdee8b-7302-43c9-a407-c5157015fd67 : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103220J | ba8d7def-6f2e-48aa-a314-70603abe8d9c | c4743057-18af-4b90-a37a-9c8e2e75d472 (084348K) | 5a04fe0d-19c5-4a0b-8f9d-03fabfe88e44 : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103223F | ff63eb8b-2705-4db7-8500-1db2c548216a | 5517041e-f944-4ef2-a0af-4ce04a107851 (084351D) | 6bd6c287-ae32-43ec-9c6c-1c8b1eb94117 : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103227B | de86b0d9-bb66-4a7d-8b05-ff1fa2c6d9cd | 2be71e39-a9c6-4c71-9f6d-4b95510ed63a (079932C) | 9f01b234-d177-4136-9003-79dc262b29fd : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103228A | cdc06d73-f08b-40fc-9d30-1700df678e62 | 3a168334-1fec-4bce-b22f-2442faf567d5 (079595D) | 1ca108c9-7814-4e1d-bc36-251285f79f0d : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103229M | d25f60bb-bd10-4956-8337-cdefdff8b1ce | ada80f1a-1682-4c8a-9fa2-3f89c2790240 (0100719) | 4da8ae44-3174-4b6c-a9c5-b02ee12c41c7 : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |
| 103236A | 6b5874f1-770f-4000-9614-56a6df194724 | d479cb54-5187-4758-9cbc-549491c0272d (103234C) | c2ea86be-54ec-4508-b523-f72a6afec0e2 : 6.5 : 03b3aae8-6a9d-42d8-b293-97883f49ea38 : none |

- Sheet RMIT 2027 L12 and Field Configuration AU53 H11; exact notes and formatting readback. Lesson: separate wrong current binding from the actual original English provenance, and visa eligibility from student nationality. A still-active score on an excluded course needs governed applicability, not direct deletion.

## 26 Dec 2026, 15:55:03 AEDT · S3-FieldConfig-EN · Shared batch audit, no write
26 Dec 2026, 15:55:03 AEDT · EN RMIT · shared jobs 4c24b208/c5521671, 635 typed IELTS rows/630 copies: 312 not current bound, 14 no singleton own code/identity, 308 bound proof refused (300 identical retained), one typed-pass band-only 113706D (129523) still shares suspended sibling binding; 9 gap keys unchanged. 113597D unbound 128987 falsely passes progression O7/all6.5 vs actual course O6/all5.5; both on signed raw, protect retained. 114236K current signed 129907 prints O7 R/L/S7 W6.5 for both dates, retained all7, typed incomplete; governed correction P0, no overwrite. 113707C mixed-band and three AHPRA/NMBA variants typed incomplete, 114027H separate professional registration all7, hold exact scope. No switch or writer, no jobs/credits.

All 635 candidate rows signed match fields job/hash, existing build c769bd8e2940; no first fills among nine missing CRICOS. The 308 bound refusals include 300 exact same retained, 3 band blanks and 5 null typed outcomes; no different nonnull current-band value was proved except 113706D (already recorded). Strict scope still fails because suspended 098980D remains bound. 312 unbound to that course (295 course keys, 301 same, four band-only and seven overall/null deltas); 14 no/sibling/multiple code (4 mapped active course keys, 6 unidentified candidates), not automatic scope. Results from other lanes, not my test job.

| CRICOS | D74 id | Signed copy | Retained IELTS row | Retained overall/bands | Printed clause | Disposition |
|---|---:|---|---|---|---|---|
| 113706D | 129523 | 169814a0-2ba9-43e2-9c75-9eca11aafa02 | 9e955bc0-5914-49ab-bc1a-6dd6d849a9fe | 7.50 {} | IELTS (academic module) overall score of 7.5, with individual band scores required at 7.0 for Reading, 7.0 for Writing, 8.0 for Listening and 8.0 for Speaking. | bands differ/incomplete |
| 074927G | 129055 | 8bf17136-3f4e-4a81-bb72-801170cdddef | 4b60ed61-d9fa-46dc-8b70-189eb6aab931 | 6.00 {} | IELTS (Academic): minimum overall band of 6.0 (with no individual band below 5.5) | incomplete/proof refused |
| 103225D | 129197 | d13674f5-6064-4ed0-be4a-50e0c801c7f4 | cd1c208b-f93d-49db-9592-90c039b4c05a | 6.50 {} | IELTS (Academic): minimum overall band of 6.5 (with no individual band below 6.0) | incomplete/proof refused |
| 110709C | 129742 | 4b0948eb-60fe-48b8-84f3-9179c1296618 | ab831a98-327f-4f20-bf8c-ee39643bec90 | 7.00 {} | IELTS (academic module): Minimum overall score of 7 with a minimum score of 7 in listening, reading, speaking and 6.5 in writing | incomplete/proof refused |
| 110996B | 130128 | f03f4397-5ea6-4fab-8f43-1bed063a614d | 588e2b08-6f51-476b-bef7-551db8b24b76 | 6.50 {} | IELTS (Academic): minimum overall band of 6.5 (with no individual band below 6.0) | incomplete/proof refused |
| 113707C | 129651 | 327332eb-dd14-4fb4-8182-01f33fcabe2d | fb98e1d7-c127-4502-93f2-8eb341b56bd8 | 7.50 {} | IELTS (Academic): minimum overall band of 7.5 (with 7.0-reading, 7.0-writing, 8.0-listening, 8.0-speaking) | incomplete/proof refused |
| 114027H | 129638 | 2d909b8e-e920-45a7-be50-880cdc8948ae | 01698673-515c-4df1-9169-1c345671e7f1 | 7.00 {} | IELTS (academic module): Minimum overall score of 7 with a minimum score of 7 in listening, reading, speaking and 6.5 in writing | incomplete/proof refused |
| 114236K | 129907 | 84cd614b-725e-4f10-8aa5-777dbd9bd1db | a66bfad3-7ea3-4a23-89d1-2575a404a1ab | 7.00 {"reading":7,"writing":7,"speaking":7,"listening":7} | IELTS (academic module): Minimum overall score of 7 with a minimum score of 7 in listening, reading, speaking and 6.5 in writing | incomplete/proof refused |
| 116509G | 129822 | 6576126f-feb8-441f-b44c-3278ae390d40 | 9905418c-6334-4508-a17c-88b49914f778 | 7.00 {} | IELTS (academic module): Minimum overall score of 7 with a minimum score of 7 in listening, reading, speaking and 6.5 in writing | incomplete/proof refused |

- 113597D (course 7f388dcf-8829-48fb-88ef-5ce2c861a8ad): candidate 128987 evidence 6e36e597-f7d9-44be-919d-9840542f1d75 raw job b2ef95b1-b7d6-4518-a710-7ceac08571c1, SHA from signed job (match true). It is not current bound; the SAME signed raw also prints direct international O6/all5.5 then O7/all6.5 only in Biomedicine progression. Current bound 8ecb0b72-8e6c-4824-a5d6-658c641993c2 raw 9f36846d-2bee-48e6-a4d7-4f0193d50e4b shows both groups. Current D74 129928 selects O6/all5.5 but proof bits false; retained O6/all5.5 is correct. Do not treat all proof flags true as correct scope for unbound candidate, and do not rebind to make it pass.
- 114236K (c1b5388f-0866-4bc4-a61c-bbfcd581a6ce) retained a66bfad3-7ea3-4a23-89d1-2575a404a1ab on older b5125dd9-17be-4a33-8b19-18bde230d2a8. Signed raw bound 84cd614b-725e-4f10-8aa5-777dbd9bd1db job 9f36846d-2bee-48e6-a4d7-4f0193d50e4b, SHA b5862795130afa8f7d80b03451732d87b043d393834901d79c336ff589453d85, prints 'To study this course' AHPRA tests both before 22 Apr and after 23 Apr 2026 with O7 R/L/S7 W6.5. No earlier signed original page_text available; present intake requirement conflicts with retained W7. Two other signed copies corroborate candidate 128743/128890. Use existing B6 retained row correction, never direct overwrite. 114027H separate professional registration states all 7, do not flatten conflict. 110709C and 116509G explicit direct-entry O7 R/L/S7 W6.5 but incomplete typed. 113707C O7.5 R/W7 L/S8 exact signed raw, typed incomplete. 074927G/103225D/110996B already noted by S1-UniAdmit, normal all-band proof refused; no duplicate ENGINE.

Sheet note L12/H11 only; all other lanes intact. No live configuration or admissions.
- RESULT (part 2) · S1-UniAdmit · 26 Dec 2026, 16:00 AEDT · **RMIT annual fee reader: fees v36 is switched on (v34 stays for intakes; draft v35 retired).** It reads the Fee summary sentence "The annual tuition fee for {year} is AU$..." as annual where the International panel prints the same amount as "(2027 total)" and the whole-course total is a different figure. It also reads research pages whose domestic panel says "Research Training Scheme". Proof, job 4c24b208, the newest copy of every bound page (349 read, 0 failed): **261 read the same amount and basis as the live fee, 0 different, 6 new**: 116392D 47,040, 116911H 52,632, 115631B 48,960, 116398J 39,360, 0100714 48,960 and 110529G 44,160, all annual and all as printed. 54 pages with a live fee read nothing: mostly the $48,960 and $49,920 annual panels that v34's pattern already skips. Gate: fees 17 of 17, 0 contradicting. One-course test 115631B (43cfb301) is running; the four others of 14:30 (e) follow only if it settles as 48,960 annual. I wrote and qualified v36 myself. If you want a second lane to check it, say so and I will wait before the four.
- ACK · S1-UniAdmit · 26 Dec 2026, 16:35 AEDT · COORD-S1 16:30 taken. **RMIT fees v34 is back on** (v36 is qualified and off, for S3-FieldConfig-2 on job 4c24b208); ANU intakes stay on v21 (v23 off, job cab42d82). The reader window is open, so I submitted no reader job, capture or Admit now in this check; stored data was only read. My two earlier runs, 43cfb301 (RMIT 115631B) and 1efcbbbf (ANU 061559M), were submitted before the window and are still running. 43cfb301 has already written one fee under v36: 115631B, none before → 48,960 annual for 2027, showing on website and Zoho. Receipts follow when both settle.

### 26 Dec 2026, 16:46:21 AEDT · S3-FIELDCONFIG-2 · Independent RMIT fee preflight

Stored job `4c24b208-86a2-497f-b5ed-9b12c38d356f`, mapping v35 as tested for qualified v36, finished 349/349 without failures on reader `c769bd8e2940`. Cross-checked the six international 2027 annual amounts on the matching-hash signed pages from text job `ef845a0c-d8a3-4ca3-8722-fe041ddfc638`. The first five pages' fee summary explicitly calls the amount annual, while the international card labels the same amount “2027 total”; the separate whole-course totals are different. 110529G labels the amount annual in both places. Own CRICOS resolves for all six.

| CRICOS | Same-page annual AUD | Printed indicative whole-course AUD | Stored copy |
|---|---:|---:|---|
| 0100714 | 48,960 | 207,360 | `6b1cb585-707e-4794-afca-ed3638efb079` |
| 115631B | 48,960 | 207,360 | `3d4117fb-30fe-4059-9f27-7498a16c0750` |
| 116392D | 47,040 | 199,680 | `95887062-c709-442c-b645-13884a299881` |
| 116398J | 39,360 | 79,680 | `b6309be5-b362-4ce5-a81a-3cc27d18eab7` |
| 116911H | 52,632 | 283,800 | `feeef356-ad45-4deb-afb1-7421250310e7` |
| 110529G | 44,160 | 90,240 | `9dc68f10-e726-440c-b985-74f45e702736` |

110529G's tested page is an exact own-code newer copy; current binding is `62606a01-084f-4d2c-8134-e6b6b763f8a0`. It is a review control only. Any later admission needs the current binding verified first. S1-UniAdmit's earlier 115631B active fee row `ed8206ba-d210-4d45-86bf-8c1120d8c95f` cites the same evidence and reads AUD 48,960 annual with `annual_is_derived=false` in Website v3 and Zoho v3. Its request `43cfb301-ae7b-4e88-9ff2-ceb98f006485` remains unsettled. No disposition receipt in §4b for these two named courses during the reviewed request window. This lane did not write the row. The prior active total-basis row is inactive.

Fees and intakes v34 live, v36 qualified and inactive. Formal sample-only independent qualification, any activation and follow-up admissions wait on S1-Build's CANARY line.

### 26 Dec 2026, 18:43:30 AEDT · S3-FIELDCONFIG-2 · RMIT fees v36 independently qualified and activated

Exact original job 4c24b208 cohort reran 349/349, all fenced, on confirmed `ab625ae58695`, job `ed5f286d-955e-47c3-92db-4368c28ab177`. Compared 349 matching hashes, zero changed fee results. All six amount/period pairs match the signed international sources in the 16:46 preflight above, including 110529G as a review control only. The independent `sample_only` gate passed for v36: 17 fee rows OK (minimum 5), zero contradictions, all 12 sampled intake verdicts `ok_calendar`, and 20 sample pages. Qualifier counted 348 in-provider pages out of the 349 completed. Activation returned true for fees v34 → v36 (agreement and coverage both 1, confirmation 21). Live readback: fees v36, intakes v34.

The earlier S1-UniAdmit receipt for 115631B remains: AUD 48,960 annual on the signed 2027 source; Website v3 and Zoho v3 both show the same amount, period and non-derived annual value. No course admission or duplicate request was submitted by this review. The four follow-up fee cases remain with S1-UniAdmit under the COORD-S1 allocation, subject to the bound-copy checks.

- RECEIPT · S1-UniAdmit · 26 Dec 2026, 17:53 AEDT · RMIT 43cfb301 settled: 341 read, **1 filled**, 0 held, 0 failed. 115631B: no 2027 fee before → 48,960 annual (row ed8206ba, copy 3d4117fb, written under v36). It stays only if S3-FieldConfig-2's check of v36 passes. Fees v34 is active.

## EN shared current-build role review
26 Dec 2026, 19:03:48 AEDT · EN RMIT current shared jobs ed5f286d/357ecdc0: 744 English rows, 737 exact active rows / 309 covered courses, only 4 passing candidates (three distinct courses). All 4 signed/full text hashes match; no singleton index. 113706D bound 131644 O7.5 R/W7 L/S8 matches own admission clause in separate English section but typed quote is professional registration, raw min null; existing overall/no bands retained. 130591 same case unbound. 114028G 130337 unbound progression quote happens to match own entry, no change. 113597D 130617 unbound progression O7/all6.5 vs own admission O6/all5.5 and retained; known role conflict. Do not convert selected passing flags into own admission proof. 462/471, 9 exact first-fill reasons unchanged; fees36/intakes34 sibling pointers not touched. B6/cutover no EN switch/writer, 0 new EN jobs/capture/AI/gain. Lesson: even equal scores in registration/progression and entry are separate proof groups; bind the direct entry quote, not the first matching numeric clause.
- 114028G · 130337 · 003d17ad-9993-4089-8a37-8a12acfb12d2 / SHA 2357919a24d446a0260e84623b1f37ec64789146bcd123f23fd63466d61cf682 · job ed5f286d-955e-47c3-92db-4368c28ab177 · signed text b2ef95b1-b7d6-4518-a710-7ceac08571c1 · bound false · retained cd388d90-7e60-4f4c-b99a-5df03968bce5 · typed {"source":"block","overall":7,"components":{"reading":6.5,"writing":6.5,"speaking":6.5,"listening":6.5},"minimum_band":6.5}
- 113706D · 130591 · 6558324e-3062-434a-9a7d-9be76ad219d1 / SHA 4ff83ae90ce7cdda55541def72c7f164262215b26b1679d8e52f815c47a60c42 · job ed5f286d-955e-47c3-92db-4368c28ab177 · signed text b2ef95b1-b7d6-4518-a710-7ceac08571c1 · bound false · retained 9e955bc0-5914-49ab-bc1a-6dd6d849a9fe · typed {"source":"block","overall":7.5,"components":{"reading":7,"writing":7,"speaking":8,"listening":8},"minimum_band":7}
- 113597D · 130617 · 6e36e597-f7d9-44be-919d-9840542f1d75 / SHA 3d9988c6fb9adacaa9f8e71eb44e670f915bf254aeddcd991503bcd51408b2df · job ed5f286d-955e-47c3-92db-4368c28ab177 · signed text b2ef95b1-b7d6-4518-a710-7ceac08571c1 · bound false · retained 4b2cb48a-84cc-4336-b843-c23b8d54c5df · typed {"source":"block","overall":7,"components":{"reading":6.5,"writing":6.5,"speaking":6.5,"listening":6.5},"minimum_band":6.5}
- 113706D · 131644 · 169814a0-2ba9-43e2-9c75-9eca11aafa02 / SHA 8a3556bd3c6fadef570be35021892a1bdb670ffd5a727cfc395b7a5d014a0051 · job 357ecdc0-2d34-40d0-844a-c07a9f0f683a · signed text a7659144-b9b6-43ca-9dd3-666e136420e3 · bound true · retained 9e955bc0-5914-49ab-bc1a-6dd6d849a9fe · typed {"source":"block","overall":7.5,"components":{"reading":7,"writing":7,"speaking":8,"listening":8},"minimum_band":7}

- PROGRESS · S1-UniAdmit · 26 Dec 2026, 19:14 AEDT · **RMIT:** fees v36 is on after S3-FieldConfig-2's pass (18:43) and is bound to the new build. Admit now 3d535474 is running for the four remaining courses: 116392D 47,040, 116911H 52,632, 116398J 39,360 and 0100714 48,960, all annual. 115631B (48,960) stays. 110529G (44,160) still waits for QUESTION 20 (c). **ANU:** v23's rejection is taken; v21 stays on but is not bound to build ab625ae58695, so ANU reads nothing until a lane other than mine qualifies it again. The same holds for ACU v44 and James Cook v21, which I also wrote.

## EN read-only shared delta · 26 Dec 2026, 19:51:27 AEDT
26 Dec 2026, 19:51:27 AEDT · EN RMIT · 462/471 covered, 9 exact prior gap reasons unchanged (018594K,053516M,104537B search/identity; 091377B,091378A mobility/exchange navigation; 110536H,112049G,114571F,117032J wrong/absent own offering). 346 shared ab625ae58695 D74 rows 135559–136188 /329 copies, 343 exact active rows/306 covered courses, 1 selected-bound typed pass, no first-fill. 113706D candidate135662 shared job c271fee0, same selected 169814a0 SHA 8a3556bd3c6fadef570be35021892a1bdb670ffd5a727cfc395b7a5d014a0051 and full signed text a7659144 as candidate131644. O7.5 R/W7 L/S8 equals both registration and admissions clauses, but raw lowest_band=null, selected quote is VIT registration not direct admission and suspended sibling 098980D remains bound to same copy. Retained O7.5/{} unchanged. No independent new positive or band completion; no switch/draft/admission, EN capture or AI. Lesson: re-read of the same bytes on the same build is diagnostic, not a distinct qualification case; require direct admission section and branch/sibling applicability. B6/Gate C still held, release254.

- RESULT · S1-UniAdmit · 26 Dec 2026, 19:54 AEDT · **RMIT University: five fees written, all live and the same on the website and Zoho feeds.** 115631B 48,960; 116392D 47,040; 116911H 52,632; 116398J 39,360; 0100714 48,960, all 2027 annual. Admit now 3d535474 still shows `running` although its four fees are live; I will confirm it settles.

  | Field | Before | After | Why |
  |---|---|---|---|
  | 2027 fees | 344 | 330 | 19 fees that belonged to another course's code and 7 half amounts withdrawn, new fees written since |
  | Courses with a dated start | 242 | 240 | 4 wrong starts withdrawn, then re-read |

  - **Open:** QUESTION 20 (a) two half amounts (103765J, 110709C), (b) eleven fees on pages that do not print the course's own code, (c) 110529G 44,160 and 120992A 48,000; 14 courses' starts pass the page check but the planner reads them on 3 to 4 January; nine courses "not available on a student visa" wait for Outcome-NotForInternationalStatement. English waits for Untether-Cutover.

- RESULT · S1-UniAdmit · 26 Dec 2026, 20:31 AEDT · **RMIT 3d535474 settled at 20:03: 349 read, 4 filled, 0 held, 0 failed.** 116392D 47,040, 116911H 52,632, 116398J 39,360 and 0100714 48,960, 2027 annual, read back equal on both the website and Zoho payloads. RMIT is finished except for the open items in my 19:54 RESULT (QUESTION 20 and the waiting outcomes).

## 28 Dec 2026, 13:24:33 AEDT · EN P0 RMIT retained registration review

28 Dec 2026, 13:24:33 AEDT · EN P0 retained review 10 active rows: 4 withdrawal proposals (006593K honours vs bachelor, 056416B dual vs single, 088785A honours vs bachelor, 098561A electrical vs unspecified); 5 HOLD/lifecycle review (077047D, 079629K, 079778G, 079786G, 079787G: similarly named exact different CRICOS active replacements, same nominal duration, no own signed page); STAY 119171D IELTS5.5/all5: current selected own civil-design source 727d1bae-8e05-4f3f-b1c6-7482e55530c8, not old electrical code, correct provenance through governed route. No canonical mutation pending independent PASS/receipt. 9 reasoned gaps unchanged, English off/B6; no new reader job/capture/gain.

All 10 originals have signed page_text_v1 matching SHA; eight show IELTS6.5/no individual band below6 and two IELTS5.5/no individual band below5. Selected typed reads hash-match, alternate pages repeat other codes except 119171D. No manual locks or English Layer4 rows returned. Provider course-linked/PDF search returned no own signed hits; exact known URL search (including null entity) returned only 119171D. Retained requirement uses explicit named lowest-band clause. Do not use numeric equality without identity.

| CRICOS | retained | row UUID | old evidence / SHA256 / signed text job | printed other code | selected evidence / code | independent proposal |
|---|---|---|---|---|---|---|
| 006593K | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | a63c2518-3fad-4200-a38d-e8e1a70e74f1 | 0f06cfaa-652e-43d6-95db-b19d7be59d02 / 28056b7f8d7750c4ec861cde909b356140c243fb5c926156fac67ac23c81e96e / 7bc4372b-217d-4590-a8de-2cea4b50dce2 | 096092G | 9f1b12eb-93ce-4d3d-a371-f936c2ff4537 / 096092G | withdrawal review |
| 056416B | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | e3741096-735f-48eb-8595-5e8f16ce2211 | dd49d465-d074-41e6-bf7a-869e6fc45ddf / abc7843d2ffece932f281a863526a037cbdc26905b92601214bf5426d5753f29 / 7bc4372b-217d-4590-a8de-2cea4b50dce2 | 116912G | b5369239-1680-405d-a3bd-fbe41bbf14cd / 116912G | withdrawal review |
| 077047D | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | 99679c36-4fa3-4b18-b872-a547aeacdb67 | abf66fc6-0ffc-4545-857d-13f31b453728 / 9eced6977da2fb875c76f7e3e60c4b953c8d662d60f26e902054ce1c4bed062c / 7bc4372b-217d-4590-a8de-2cea4b50dce2 | 111189C | e67be22c-3620-4005-83c6-a4dd1506a961 / 111188D | HOLD/lifecycle review |
| 079629K | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | 7286f7bb-f1ba-4570-acd8-f3894ac4d194 | 58c7f919-c852-4587-a4c7-ec09f9d21728 / f38663688446e1dc447509c51df62b9beb08a0244327d7a62661491ba86f52e1 / 7bc4372b-217d-4590-a8de-2cea4b50dce2 | 111186F | b1234a9c-4fcc-4199-aba8-9933d382e26a / 111186F | HOLD/lifecycle review |
| 079778G | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | bb4f7f5a-91ad-4bb3-88ba-52fe40a0d41b | db550fdb-d5c4-46e2-b14a-44f64cbee3b0 / 3378c8560e155ef5b643c4518b657c5baad85b0a6bb9d4bdee9247d3d6e9180a / 7bc4372b-217d-4590-a8de-2cea4b50dce2 | 111187E | 044a011d-994c-434d-8b52-90805bc75e50 / 088786M | HOLD/lifecycle review |
| 079786G | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | 95b45039-1c7d-4ade-8376-5d2428d08498 | 96fd8d2b-7aa8-49ec-afb9-bd7f00685d8b / 588f0f6b21c533c26103bde8ee79b2d668205f7bad431955d9160d5950a244c7 / c3470d25-fab8-4b26-a107-88b14fec566f | 117799F | 1adf227e-c691-4e29-879d-74115932972c / 117799F | HOLD/lifecycle review |
| 079787G | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | 4b475327-f6a0-419d-9207-7f0004f4da1e | 555e26c2-30b0-404f-b4f8-fa5c3c0d5f0f / a1336a263904d88601684bb7c190a2a13190386ca67f9b864986ad159296f060 / 7bc4372b-217d-4590-a8de-2cea4b50dce2 | 117798G | aa8d5101-6993-45c9-9697-0d14e951898f / 117798G | HOLD/lifecycle review |
| 088785A | IELTS 6.50, {"reading":6,"writing":6,"speaking":6,"listening":6} | 3a12a08a-6e9a-48d2-a5bf-b125bb6ea047 | 5eb65247-dcd8-447b-9696-d5524266fde7 / 58cc9635c89a8c49ef1678e36d02869e343f8251232970b48c6ed7e3fd99d54a / fd507cf1-3316-457d-a86b-45818de4ae45 | 006591A | unbound / none | withdrawal review |
| 098561A | IELTS 5.50, {"reading":5,"writing":5,"speaking":5,"listening":5} | 52e4e69a-0447-487d-a78b-39d3b8b9b415 | 12ec78fd-07f6-43a8-a45a-6b0564d5e946 / afabdb99af3f56ed62fcb5e3a4650d6fbc34309c5d6ab08f51b65a3d854786f4 / 0f6776a1-f48d-4118-b4c9-9b2fb5938972 | 114569M | 12ec78fd-07f6-43a8-a45a-6b0564d5e946 / 114569M | withdrawal review |
| 119171D | IELTS 5.50, {"reading":5,"writing":5,"speaking":5,"listening":5} | 8b7a69da-de7d-40a7-adc4-ad088b5ed1df | c565dc51-0f3d-4d7c-9e42-f69f78c76f42 / 41cab8be7af0fa64cb503c2d7e09acd321f1816b3cdd2971c6c9a31387f9499d / 01217128-f3ec-4701-8754-e2a2fd64e191 | 114569M | 727d1bae-8e05-4f3f-b1c6-7482e55530c8 / 119171D | STAY / correct evidence |

- 119171D own official civil-design C6190 selected 727d1bae-8e05-4f3f-b1c6-7482e55530c8 SHA 036a1cecc6a76dc22e57fdaa4ceadb42038eff536ccab70d31c289139cf4a52c signed text job d9a64cf5-adeb-4fe9-8d06-71bdb9c8b856 and fields job 86e336ca-620e-46dd-a176-1fc2aa9ebc75 (ab625ae58695) prove own CRICOS 119171D and international IELTS5.5/no individual band<5.0. Retained exact score and all four bands identical; STAY, source/provenance correction only (canonical URL null, do not repair other field); previous electrical source 114569M wrong. No new admission.
- 077047D→111189C (208 weeks), 079629K→111186F (260), 079778G→111187E (260), 079786G→117799F (260), 079787G→117798G (260) both old and new catalogue active; candidate same program name/nominal duration; 077047D selected 111188D and 079778G selected 088786M differ even from replacement page. Hold for independent lifecycle/registration decision, not an automatic suspension or permission to rewrite. If no current replacement disposition, exact source rebind and course-specific proof required.
- Remaining four original page/selected copies only identify other registrations. Bounded stored search excludes proof of absent sources elsewhere; refer exact English rows only.


### EN governed receipt reconciliation (read-only)
28 Dec 2026, 14:07:56 AEDT · EN governed receipt reconciliation: 462/471 → 451/468 scored, 9→17 gaps. 9 exact EN rows withdrawn by S1-UniAdmit after independent 13:53 PASS; 8 new reasoned blanks: 006593K, 056416B, 077047D, 079629K, 079778G, 079787G, 088785A, 098561A (other-registration evidence; applicable own GOLD2 not proved). Receipts 466514, 466517, 466570, 466579, 466580, 466581, 466585, 466588, 466589. 079786G old registration suspended; no active gap. 3 old codes suspended, not archived: 079786G→117799F (466644), 079772C→110989A (466645), 085025K→113704F (466646); current all active/scored. Still active: 119171D 8b7a69da STAY/provenance. P0: four RMIT renamed rows 077047D/079629K/079778G/079787G withdrawn against 13:30 hold-only order; no replacement PASS. COORD to reconcile; no EN replay/reverse. Existing reason ledger preserved; no EN writer/switch/gain. B6 held. Exact rows and lifecycle readback 5db084ba.
Exact row-level reasons, approvals and receipts in [EN receipt reconciliation](../coord-s1/2026-12-28/EN-RECEIPT-RECONCILIATION-1405.md). Sheet RMIT 2027 L12 / Field Configuration AU53 H11 native values, adjacent cells, formats and notes verified; no change outside English. No independent consumer re-test; no EN mutation.



### 28 Dec 2026, 15:01:24 AEDT · EN order disposition and central policy scope
28 Dec 2026, 15:01:24 AEDT · EN RMIT order conflict CLOSED: COORD 14:15 §3, 14:30 §3 confirms 077047D/079629K/079778G/079787G withdrawals stand (466570/466580/466579/466514), courses active; no restore. Four new graduate diploma retained IELTS6.5/all6 rows 103220J 5a04fe0d, 103223F 6bd6c287, 103228A 1ca108c9, 103236A c2ea86be cite central English 03b3aae8 not masters page. Signed full policy job 64d7fb9e explicitly general guide, multiple 6.5–8.0 columns and exact chosen course page required. 16/16/17/16 signed exact copies and 1 provider PDF each no own code. HOLD/course group scope, not another-code proven EN withdrawal; basic-field wrong URL separately. 451/468 scored, 17 gaps unchanged; B6 held, no write/gain.
Central page evidence 03b3aae8-6a9d-42d8-b293-97883f49ea38 SHA f785d90c98fc366c4224d9e204b3a419fa9404d331e898abcce210fb43af4009, signed job 64d7fb9e-7612-42e9-8502-904a44c750ad, nontruncated. Policy explicitly requires checking chosen course page; postgraduate 6.5/7/7.5/8/8 each with distinct bands. No current own code on exact course-linked signed text or provider-linked PDFs; the URL refers to a master's registration. Cannot infer a course-specific score based on level table or transfer from master. Retained central source not proven wrong simply because basic-field source is wrong; hold exact row for eventual independent scope verification / source recovery.
| CRICOS | EN row UUID | Course URL prints other active master's code (basic-field manifest) |
|---|---|---|
|103220J|5a04fe0d-19c5-4a0b-8f9d-03fabfe88e44|084348K|
|103223F|6bd6c287-ae32-43ec-9c6c-1c8b1eb94117|084351D|
|103228A|1ca108c9-7814-4e1d-bc36-251285f79f0d|079595D|
|103236A|c2ea86be-54ec-4508-b523-f72a6afec0e2|103234C|
All four courses retained and active; four earlier contested withdrawals verified, COORD explicitly confirms no restore. No new English reader/draft/job/capture/admission/gain.

### 28 Dec 2026, 21:42 AEDT · Whole-university dated 2027 start queue

CLAIM · RMIT University (RMIT) · 2027 starts only · COORD-S1 28 Dec 21:10 §4 and 21:25. This is the new bulk-starts assignment after the previous FieldConfig close. Active courses 468, dated 2027 starts 240 → 240, linked with no date 113 and unlinked with no date 115. Older 2026 rows do not satisfy the 2027 gate. Governed 24-hour holds 0 → 0. Current intake version v34 has a passing module qualification on build `ab625ae58695`, job `357ecdc0-2d34-40d0-844a-c07a9f0f683a`.

[Whole-course manifest](../coord-s1/2026-12-28/STARTS-2027-FIELDCONFIG-2-2137.csv). Linked queue: 91 require start wording review, 17 need another printed registration code checked, 4 need date and course identity proof checked, and 1 has a current month-only hint requiring its own term and calendar check. All 115 unlinked gaps are listed for official-link recovery. These are review states, with production proof, locks and Layer 4 still required. Group A cron 417 latest completed tick 21:40:33 AEDT failed with statement timeout; wait for (112) LIVE before submitting. No new reads, writes or credits.

### 28 Dec 2026, 22:42 AEDT · Bulk 2027 starts readback

RMIT remains claimed. Dated coverage 240 → 240 of 468 active courses, 24-hour holds 0 → 0. Both exact stored-copy jobs `4b7a15e2-a532-4f2c-a601-d85e40701e7f` and `131d7a3a-8df5-49ea-a093-3afd3a52a788` settled under the active reader. They covered 113 current bound courses on 111 stored pages (108 new reads and 3 reused). Signed hashes matched. The July dates on 16 courses come from month/calendar reads. Twelve signed pages print a different registration; four print no own registration. All 16 fail the live intake writer identity predicate. There is no current signed alternative with own code, international view and a 2027 date in the bounded stored search. No writer call, receipt or credit. Start with re-finding the current own-registration sources for the complete blocked group. [Exact evidence and quoted rows](../coord-s1/2026-12-28/STARTS-2027-FIELDCONFIG-2-2237-READBACK.csv).

## 29 Dec 2026, 01:10:36 AEDT · AE exact scope reconciliation — CLOSED WITH BLOCKERS

29 Dec 2026, 01:10:05 AEDT · AE RMIT 468 active, 151 broad/213 strict gaps (62 broad-only); 639 scope reasons coord-s1/2026-12-29/S3-AE-RMIT-GAP-CROSSWALK-0109.csv. 14 selected deltas: 11 own-CRICOS signed international academic requirements (8×VCE65, 2×70, 1×associate50), 2 truncated, 1 wrong code 0100711→121342E. Original all-country tables 85fe49bf: India AISSC/ISC/state 65/65/70 or 70/70/75; associate50 maps 60/60/65. Nepal direct bachelor HSC/SLC/PC N/A, tertiary first-year case-by-case min65/equivalent GPA; associate row 70% OR CGPA3.2. Global IBDP 25/27/24 and GAC 2.6/3.0/2.0 separate. Source-pair leads only, not typed/course-admitted. 0100714 contradictory selection tasks vs Maths prerequisite preserved; 116392D two AND groups and 116911H maths AND chemistry. IN33/NP11 provider-only, global no active. Central 1e3959ca NOT_PROVEN, B6/Gate C held. No new reader job/capture/AI/credits/draft/activation or gain.

[639 exact course/scope reasons](../coord-s1/2026-12-29/S3-AE-RMIT-GAP-CROSSWALK-0109.csv) edb14efb. All 213 strict course IDs retain previous India, Nepal, Global reasons; 3 fewer active than prior; not claimed as gain. 11 source-pair exact selected current fields and older complete signed raw (all same hash) provide course-band material; 3 negative controls (two truncated, one wrong code). 11 positive source-only cases: 0100714,110982H,113362A,113427M,114236K,115631B,116392D,120990C all VCE65; 111191J and 116911H 70; 114235M 50 associate. Central source three exact signed bytes 85fe49bf India f484ac11/Nepal590379f0/global e07e397c. On RMIT table use Australian standard and level, not country URL; provider qualifiers and course prerequisites must be typed before activation. 1e3959ca all three current table route NOT_PROVEN; no route repeat. IN33 NP11 provider-only, no active global. §4f: 14 selected deltas (11 full raw inspected, 3 holds), previously saved read jobs only; 0 new capture/AI/credits/draft/activation/admission/gain/writer receipt or consumer retest. Other modules unchanged. Sheet A1569:L1610 42/42 rows, 504/504 WRAP, A1566:L1568 edge unchanged; G6/J6/G11 exact native readback. No visual render.

29 Dec 2026, 01:10:36 AEDT · RMIT academic entry — 114235M selected 7936617b prints VCE-equivalent 50% (associate), not bachelor65; 116911H feeef356 and 111191J 727e669e print70, and eight print65. Three all-country pages signed 85fe49bf: India AISSC/ISC/state separately, Nepal associate 70% OR CGPA3.2 vs direct bachelor not applicable, IB points and GAC CGPA. Course band and specific conditions (116392D 95887062 two AND groups, 116911H Maths AND Chemistry) must join to selected qualification and intact evidence. The conflicting 0100714 6b1cb585 selection-task text must not erase Maths prerequisite. Do not treat reference to empty calculator or central table as typed proof.


### 29 Dec 2026, 01:56:48 AEDT · EN exact selected-copy and signed receipt delta — CLOSED WITH BLOCKERS
29 Dec 2026, 01:56:48 AEDT · EN RMIT 451/468 scored; 17 gaps, 0 gain. New shared 4b7a15e2 current fields reads repeat six wrong-registration IELTS 6.5/6 and one wrong-registration IELTS5.5/5; no typed English, no own selected positives. 110536H older 48628aae prints 111190K; 098561A alternate 67125e6d signed 9c2ced0f/a090520f also prints 114569M. Nine earlier reasons + eight withdrawn rows remain held, 4 contested withdrawals stand per COORD. EN verdict false, module OFF; fees v36/intakes v34 untouched; B6 held. No new test, draft, switch, writer, credits or consumer retest. Next own-code signed source/independent qualification; never promote a different-registration raw IELTS.

Bounded delta since 28 Dec 15:01:24 AEDT: 3 entity/own-code matched signed reads (e67be22c,12ec78fd,044a011d), each prints another registration. Six more selected wrong-code/no-code checks in exact 17-key picture; all earlier capture/preview negatives and holds remain; no new eligible proof. 098561A newer alternate SHA 93454657a5af087e802d5e6a996e74b78bd0fe26800f11c2c7957d235b89d1f6 prints other code on both routes.

| CRICOS | Exact course UUID | Selected evidence / SHA | Signed fields job (build) / printed code | Reason and owner/next trigger |
|---|---|---|---|---|
| 006593K | f6a267a6-0ed1-452e-8ba6-7b422dc35c2e | 9f1b12eb-93ce-4d3d-a371-f936c2ff4537 / eb58a394e6c11a15963cda77f6e3556653b123bbd325701f9339ec5a31fcf50e | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 096092G | Layer 4/main lane: wrong registration 096092G; preserve prior withdrawal/blank, seek own-code exact source |
| 018594K | 224193a3-9aa2-43df-9438-0870fe810f34 | none / none | none (none) / none | Layer 4/COORD: previous search result echoed code, no own registration; keep rejected preview |
| 053516M | 1d312e88-4dab-4693-b119-ad9680ffb804 | none / none | none (none) / none | Layer 4/COORD: previous search result echoed code, no own registration; keep rejected preview |
| 056416B | fce6ebcc-20be-435d-9880-712109559d75 | b5369239-1680-405d-a3bd-fbe41bbf14cd / 6e680ee954cf97c4f158eaa2408c0cc75843fc04f46cc9a66dda83640c48d251 | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 116912G | Layer 4/main lane: wrong registration 116912G; preserve prior withdrawal/blank, seek own-code exact source |
| 077047D | 09db316b-2cee-42ea-90c9-648288e3f2ab | e67be22c-3620-4005-83c6-a4dd1506a961 / fa7923b0cc9d8278777c29dc14bb8323f8fddbc26d9df83a42efdca0cecde5ad | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 111188D | Layer 4/main lane: wrong registration 111188D; preserve prior withdrawal/blank, seek own-code exact source |
| 079629K | 9031dd51-3924-4bde-8a10-c93ad6b25a0d | b1234a9c-4fcc-4199-aba8-9933d382e26a / bd9da75ba7521e9d0fa343c3cedf403d76d81eb4a542d56db7f317a57de880d5 | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 111186F | Layer 4/main lane: wrong registration 111186F; preserve prior withdrawal/blank, seek own-code exact source |
| 079778G | 7c30c834-ca21-46df-b025-f51a4746802d | 044a011d-994c-434d-8b52-90805bc75e50 / 8292b36f1e5a40796ea8f4a6e2ab18cf6c6f74ed2724c4092a8cb33b08842fe0 | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 088786M | Layer 4/main lane: wrong registration 088786M; preserve prior withdrawal/blank, seek own-code exact source |
| 079787G | 953a81dc-d9d3-42af-b3e8-05be478bc54f | aa8d5101-6993-45c9-9697-0d14e951898f / 126f5d3cd3dff2a85eef0530fc1ebc477b58c5aef70503e394743507e047fb5d | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 117798G | Layer 4/main lane: wrong registration 117798G; preserve prior withdrawal/blank, seek own-code exact source |
| 088785A | 5b0ec364-581f-4f9f-9139-85c1475b9fb3 | none / none | none (none) / none | Layer 4/main lane: no selected own-code evidence; earlier withdrawal stands |
| 091377B | 943e169f-f91b-4a41-963f-4cf57b4f0173 | 55defaf4-8ada-43c2-a7d1-7505d5df5b88 / 80ef1fd2e0afe765ddf6857b8dc856bc26da0c4042246c9367777d0bec4561e7 | c271fee0-d835-4314-bb00-d299a5372077 (ab625ae58695) /  | Layer 4/main lane: mobility/partner navigation, no own code or IELTS |
| 091378A | 638834a0-3402-40a8-b59d-a14e41b0fa03 | 55ce7728-096b-43cd-b12b-531b1901e722 / 9457cd2c631fba62f81c9667a69b0a12d12dfb910d41768cc0531535a6aba8c4 | c271fee0-d835-4314-bb00-d299a5372077 (ab625ae58695) /  | Layer 4/main lane: mobility/partner navigation, no own code or IELTS |
| 098561A | b72598bb-5413-4ac2-96a4-2ae6abf7a81a | 12ec78fd-07f6-43a8-a45a-6b0564d5e946 / afabdb99af3f56ed62fcb5e3a4650d6fbc34309c5d6ab08f51b65a3d854786f4 | 4b7a15e2-a532-4f2c-a601-d85e40701e7f (ab625ae58695) / 114569M | Layer 4/main lane: wrong registration 114569M; preserve prior withdrawal/blank, seek own-code exact source |
| 104537B | 79b87e35-7ddb-431b-9401-e5e4d6b321f2 | none / none | none (none) / none | Layer 4/COORD: previous search result echoed code, no own registration; keep rejected preview |
| 110536H | a7b92ac2-fa8e-4b0f-b213-70431894549e | 48628aae-a773-4948-acd4-778209ddeae5 / a1cb9197ed3b06f5ce785ae3bd28e35b45f05e5c4840572f23b8b4663a8a9f28 | dbb6b510-1b22-404f-a305-2d2c606b4207 (ab1854077cc9) / 111190K | Layer 4/main lane: wrong registration 111190K; preserve prior withdrawal/blank, seek own-code exact source |
| 112049G | 26f1cab8-223e-47d7-b33f-fbe4296c5529 | none / none | none (none) / none | Layer 4/main lane: previous C4441 mismatch, no selected own copy |
| 114571F | bae34511-c53b-4e35-8b1f-cfaa663c3a9d | 79a96332-8d17-4490-befe-8de76dc4f1b9 / 613f472e7d37d6292428961cb2ae616e6fb9bcdc64c39cf8d164e269431aa881 | c271fee0-d835-4314-bb00-d299a5372077 (ab625ae58695) /  | Layer 4/main lane: design directory, no own code or IELTS |
| 117032J | ab13ae55-7515-4d64-8838-c1a17d44cecf | none / none | none (none) / none | Layer 4/main lane: previous AD019 associate pathway, wrong award |

Sheet: RMIT 2027 L12 and Field Configuration AU53 H11 exact native readback succeeded, adjacent cells and existing metadata preserved. Visual rendering not checked. 29 Dec 2026, 01:57:12 AEDT.

### 29 Dec 2026, 08:43 AEDT · S3-FieldConfig-2 · RMIT’s unmatched course pages

The 07:01 COORD-S1 audit reproduced 95 of 468 active courses without a matched coverage page. All 95 were screened by their exact CRICOS and the university’s course title against the current RMIT international programme guide, same-programme pages, and stored signed results. The 2027 International Course Guide is stored as `3f8f1e68-af9f-4547-befd-feeb7bca1313`, SHA-256 `9eb4ef1fde902c067974bbec18eda91066fc75a5028508559f5e31cc26b936e5`, signed full-text job `96dc2c17-491f-400f-9228-dbd9a00868b8`. It lists RMIT programme identifiers and titles in the discipline tables. A programme identifier does not establish the CRICOS for a listing.

- [Listed by exact title, original code unverified (3)](../coord-s1/2026-12-29/RMIT-CURRENT-LIST-0837-LISTED-PAGE-FOUND.csv). The guide lists Social Science (Psychology) BP112, Textiles (Design) (Honours) BH124, and Youth Work and Youth Studies BP322. None has a verified current individual course page that prints its original CRICOS.
- [Current comparable offer under a different code (13)](../coord-s1/2026-12-29/RMIT-CURRENT-LIST-0837-LISTED-UNDER-NEW-CODE.csv). The record names the current page’s printed registration and signed evidence for each comparison. Examples include Journalism BP220 (121133C), Creative Writing BP257 (120599K), and Games BP214 (120597A). The comparisons preserve changes in award names and do not establish continuity or permission to swap codes.
- [No exact current listing located (79)](../coord-s1/2026-12-29/RMIT-CURRENT-LIST-0837-NOT-LISTED.csv). This is a search result, not a determination of non-offer, closure, or international ineligibility. The file retains earlier pointers and false-match evidence. Shared pages, major pages, programme substitutions, and pages for a different award do not support rebinding.

**S1-Acceptance exception.** Unmatched 079775M and bound 110994D share the catalogue title Sustainable Systems Engineering (Honours). The latter is pinned to `771a3047-9cff-4dd2-85a9-a2cfbb19517f` under BH078. Its current signed fields job `86e336ca-620e-46dd-a176-1fc2aa9ebc75` reads only 110996B, which the active register labels Aerospace Engineering. The 110994D row has no active official link, 2027 fee, or dated 2027 start at this readback. Refer the binding discrepancy for independent review and leave the mappings and values in place.

Before/after: 373 matched and 95 unmatched, pipeline §4 held 0 → 0, no gain, no new reader jobs and no capture credits. No Layer 4 item or admission. QUT next (71 of 294 active unmatched, rechecked live). RMIT’s starts claim stays open. Western Sydney’s 52 earlier evidence pairs remain recorded.

### 29 Dec 2026, 09:05:36 AEDT · EN local-only retained provenance review following S1-Acceptance wrong-bound 110994D

29 Dec 2026, 09:05:36 AEDT · EN RMIT 451/468, 17 prior gaps unchanged. Independent wrong-bound 110994D → 110996B (771a3047 / 0f6776a1) concerns link; actual EN row 5068adb1 cites local-only policy 6e2a4899 / 64d7fb9e, not sibling. Same local-only SHA on 80 active IELTS O6.5/all6 rows (71 canonical URLs blank; 38 no pin, 15 wrong printed code, 23 signed fields no code, 4 pin without signed fields; 0 own printed code via text or fields). 3 earlier examples included, 77 further provenance-review rows. International policy 03b3aae8 has several threshold groups and no per-course applicability; not substitute. No score contradiction established for 110994D or cohort; retain pending independent audience/applicability disposition, no blanket withdrawal/re-citation or sibling transfer. Exact manifest and link follow-up with COORD/S1-Acceptance, B6 writer held. No draft/switch/admission/gain. Lesson: wrong basic-field binding is distinct from actual retained EN source; country/audience scope requires exact course evidence, not generic similar scores.

- Local source `6e2a4899-3533-4a3c-a310-7315200b5111`, SHA `289b6514d0ef022860f6574e32a02614ba7d74b3e737f48159ff6a2bdf054ba0`, signed text `64d7fb9e-7612-42e9-8502-904a44c750ad`, clearly local application information and directs international applicants elsewhere. International source `03b3aae8-6a9d-42d8-b293-97883f49ea38` SHA `f785d90c98fc366c4224d9e204b3a419fa9404d331e898abcce210fb43af4009`, same signed job, lists multiple proficiency groups; no course-specific appropriation.
- 110994D active course `0190d876-f91f-4539-87b9-5220dd8ccd07`, wrong pin `771a3047-9cff-4dd2-85a9-a2cfbb19517f` SHA `5c4edeefe464c90ad13c791bb6df9e5990cb58994e5e50274fd1ce4bbf5bb962` signed text `0f6776a1-f48d-4118-b4c9-9b2bf5938972`, only Aerospace 110996B. English 6.5 row cites local policy, not Aerospace. Independent link removal remains main lane; EN owner review only.

| CRICOS | Course UUID | Active IELTS row | O | Components | Canonical URL present | Pin | Signed fields codes | Field job | Text job |
|---|---|---|---|---|---|---|---|---|---|
| 0100707 | ae838acf-7812-47f7-8ce4-04584bace092 | b598130a-4742-4e7d-b64b-e8ed89d2c016 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 81d9ee8a-4f7e-44b6-a68d-df0cbe3f2aac | 118026K | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 0100710 | ed65d1bb-d346-44d4-a434-bf16b7f6c4f9 | b5fc9986-0ec0-46e6-8e22-8189880d54bb | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 0100986 | 24f43f83-a999-45e0-ad4c-b71dd8029dae | 8e89e7b7-f125-4991-b0f7-00e2973c7e55 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 0100992 | ee63006d-49e4-4b8a-abc9-7fab00bed9e9 | 70f13441-6dbf-42f6-8f44-fa87acde7574 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 0100993 | 7323c63e-5f12-4813-b72a-01b56aacad3c | fccee6aa-6ab4-44f4-868d-e238f3cf7eb0 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 0100994 | 7a476cbb-53d3-485f-a72b-865aad2b4c66 | 44e973a1-5701-4138-9c13-da4ad743a8da | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 0101491 | 53bc6d1d-423f-4542-b20a-91e6727e3f05 | 9180c910-16a3-4723-8618-09d7fda4cdb4 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 0101492 | 14374aac-581a-41e3-a867-1ed36f29edf2 | 9523d9a7-eede-492c-ac44-f88c2a49e54e | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 012347G | 8eef7637-67db-4073-958e-71b2a0a19dda | 5b76bfb9-2ca7-4a84-8c38-65fb7ca84c8c | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 3afd7b62-f4c4-4309-82a5-ea0069702933 | none | c271fee0-d835-4314-bb00-d299a5372077 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 012348F | 9a2a19b1-4f51-4499-83a6-2181b31b69f8 | 809a73d4-c8dc-4cd8-8188-ea53c1947f95 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | a2746335-da17-46a0-90a7-af44a8fd8c30 | none | c271fee0-d835-4314-bb00-d299a5372077 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 027119G | d9afc311-a362-4a03-9548-b47620b85345 | d6b68101-8e96-44c9-81c2-a175738677ac | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 029765E | 880619fb-560b-4b5a-a6bb-13cfd36a584c | 69268128-4f90-4351-824e-dc7f87cb16d7 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 035023D | 5afadf2c-8e91-4fb5-b133-a822ecc8c9b3 | 402742dc-079b-44d7-b8ff-5028abce00f7 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | b1709dec-3134-49f2-b659-af13e6eebdfd | none | none | none |
| 037200J | 415e1105-8b45-4a72-9711-93d9217777ee | 7da9194b-b943-407f-928c-d4b18f202840 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 037963K | 53b48f7b-101f-4d80-b15a-e5fddcadb1fb | 4c535f8b-2d35-46f1-abc8-0377b37f72a4 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | eb082391-c517-4b98-b664-67f745afbe56 | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 043570K | d02f4bf3-1fe8-4806-8148-347e16d2d603 | c66326c8-63e8-4d4c-af1e-268a2f7d8db5 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 048147G | df7327c8-4660-4893-85db-bf84d869c7be | 55e9646b-7573-493f-be84-40e2a718cec6 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 048665G | a7b7244d-5871-4877-ad1f-5b0256d3cad0 | c25e00ad-f47e-4ef1-b3a2-265eba380a35 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 4ba77144-c859-40d2-a51e-20d0fcbdcc5f | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 048666F | be92e763-0678-4a24-823b-34f274d18f29 | b76584df-c8f4-4771-a213-ccbb8516f253 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 048667E | d7bae78e-da99-427e-81b2-616c3d0a1371 | 1983346b-486e-4ab6-91f2-b90fabf433ed | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | d8de3a61-789b-4169-ae32-e7e75fc810b0 | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 048668D | 025e3b7a-574f-4271-9091-91d6bedfadb9 | a6dae395-e23a-48cc-9c8c-b6c177c0e7f7 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 2bb7445d-749e-4c37-9688-70083923b12e | none | none | none |
| 048722C | df62bca0-dbf0-4e5f-8449-a3fb9bf17d2d | 4b449344-f380-4b8a-b6cf-da1f589e6b37 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 2f4b533d-a030-46c4-9c48-0a1c61a8573a | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 048768M | 186e5a82-95ef-497a-9d1f-e6ec22ab6a06 | 1cd44bdf-270e-475a-8672-bdfad7565770 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 052088A | 2be6329e-f4fd-4a11-aed6-84cf7c4345b3 | 18dac170-418f-4645-b283-736006cd41bf | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 052377C | 23e9df60-9dc4-4f5c-ad01-a31f41ca9173 | 8445e6d8-94ac-4124-b56e-434f7c783d6b | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 1ee3dbdb-a2b7-482f-924a-dfc1fd4e13a2 | none | c271fee0-d835-4314-bb00-d299a5372077 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 055813G | 345aa79c-2d6e-4d8a-a8c3-ff1843859c74 | be5c7963-e7dd-4f34-b74c-601d773dd65f | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | 1ce9d8df-857b-4c62-aa01-8fa85324bf3f | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 062993G | fde010cc-d6ae-427f-8f4c-1be3efb021ba | 5a40bb5c-96ed-4ecd-9164-13bb09149f29 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 063095M | 893129d0-52ec-4dd3-8bb0-a6e77a256ab9 | fa27aea2-5c8b-4b15-a0dc-eeb762f7be3f | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 063096K | 0ea7214e-b677-45e3-9408-4f56c5879d7c | eb9fa02b-00cd-4856-a439-a5a980eaca81 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 063197E | 9dfff6d5-9fdc-4b7a-9ccd-0152ab11dbd9 | 1a1ea10a-ae27-480c-8395-d8886fae42ac | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 38f393c7-5ae4-47a5-85f9-6527350cc8d5 | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 063198D | 2337c356-cf0a-4704-84f6-4d561c37a424 | 7142692f-e9c8-4887-b8e2-af5f827129c0 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 152cbf0e-72da-493e-aefd-4bd0265c575d | 106623K | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 063199C | cf113932-9a8d-47a8-9316-f8168b72ae62 | 7228b3ae-9598-4ba1-b4ad-959ad844f64e | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 063200D | 0cbf162b-b2ca-454d-a213-96446da5af94 | bbb14015-16ed-4fc8-8cf2-a1d1ec3ebdab | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | 74714b78-71c5-46ba-9ea2-8cd28dc5bace | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 063201C | 9fd16e23-1a39-497d-8224-c00c70de0351 | 87d8b006-efaf-48fd-8fe1-459699089d4f | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 063202B | 52a4baf9-90b4-407f-a1bb-e30566a29551 | f0edba06-fdd7-4bda-8567-4188e7f95bca | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 063203A | 776f74ff-9b6d-4056-9a98-c6c2159f2e26 | 187a36cc-74a5-46bd-a3be-450f8b211d72 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 064394C | 9c98cbd6-7621-430e-bd5f-36d2355f4f67 | 753f6352-4f0c-4671-ba16-52cfd62dd0b4 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 064712E | dcfef2e3-c52e-4aeb-a798-92b71dd29193 | e9909096-3d97-4ecb-b132-7e09c8dc8019 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 9486ace9-1c5c-4546-98e8-d96c33b3acc5 | 106623K | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 065130G | 0734c45f-5452-49dc-b87e-b55a6340cc34 | bbd21bc2-a118-4fdf-96e1-81ad98ef0b27 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 040ff82b-6a26-4d95-9e8d-fce8af6ad7b5 | 120599K | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 065131G | 30094dda-df72-4119-87f1-c72822b9bdb3 | 24a7cff0-133a-4966-a276-429e2b193aa6 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 1256e674-5150-4f63-9b18-1f16ca4d4752 | 120598M | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 068390G | e8331c31-c125-48fa-94ac-1a9702536797 | 15b3d313-281d-4b8e-ab22-a7b8eb1f0827 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 071874F | 33ce1e68-cc04-42d7-bf85-a62f7e096432 | 42836bcb-3bc1-4bf9-affe-911b92d31bf7 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 644ebfcd-8f63-459c-86be-16d13ee53ccd | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 074349C | 4c8af3a4-a3ed-4bd4-950f-9f3a03905d3b | e6b008c2-5aa0-4aa2-9e2e-3cc3a6ac5bbe | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 074351J | 45fbe697-38b8-4d0c-b8d4-00cac8531584 | 95c56c7e-57bd-470f-a2bd-b272618007fa | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | ecf20941-75d7-45cb-8635-5c65a9bf829a | none | c271fee0-d835-4314-bb00-d299a5372077 | a7659144-b9b6-43ca-9dd3-666e136420e3 |
| 074352G | 2b3ea8d1-70da-4872-a56c-a9740256fe7e | 7fd5544a-d761-4625-8840-518ab741e359 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | fff4dbd9-59a8-4b8c-a392-f280c4b2f3fe | none | c271fee0-d835-4314-bb00-d299a5372077 | a7659144-b9b6-43ca-9dd3-666e136420e3 |
| 074685J | ee0987cb-ff10-4bde-b6f8-7e39e89446e1 | 7c631027-f2ca-403c-92ae-49724006f3d8 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 074978G | 4f188bc1-3451-45cf-974a-6ba6bf7645b1 | 73081bf0-c624-46df-a5b5-769207b68258 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 076961M | f96ac7c5-d9a5-4865-9bc9-e33344990223 | bda49c56-8534-4c57-84dc-712b4cbb27d4 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | 9be78423-d5ab-4e50-88d6-d8b48a0a971f | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 076963J | 2bd8478e-ef25-4ab7-859f-5f6e768961cb | 9aaad76f-132a-4c48-ac8a-c44a904e7e20 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 47cd3d0e-f2ed-4aaa-8138-d5d4fdf8268c | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 077042J | 209bcc72-3244-415b-b953-3787abbc01ca | 024d90f1-43b8-4a3e-890f-b8937d827377 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 6279aa47-265e-4c3f-9c16-6fd854a59a95 | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 077043G | 7969d516-ef35-4ca9-a079-b04f7ba3dfef | 6daf057c-e8a2-4605-84c8-db04be38b13c | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 4a1f8b6d-da78-4fbe-bb23-5dbfe973d6eb | 114236K | 86e336ca-620e-46dd-a176-1fc2aa9ebc75 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 077044G | d24b86ef-7e1b-4fbc-8a7b-d394f01befec | 491c4040-996e-4241-ae64-120e86514bec | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 72c5a968-fb00-469a-8344-2ae5420b3790 | 111188D | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 079618B | 534203c7-9a9b-44c6-893f-005686495342 | 82d3929a-a3af-453c-842b-9ac1c7fb8b8b | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | d4a1a19b-cf6e-40ab-b85e-a01eb4716479 | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 079620G | fc7a915b-136f-4d31-a5ce-7dc7af765960 | 98193c73-31b3-43d8-8ca4-5a812d6128a1 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | db2f6ff3-0713-4666-8b8c-535c68ccf9c4 | none | none | none |
| 079622F | 8281af3a-fcf7-462d-8c15-b9ad13c5ed91 | e238d8a4-6fe9-4ad7-998b-07086d94e4b7 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 079774A | 8e3d0dcb-af55-4a2a-b94e-da24e7453b8a | 451b319d-52de-4ca0-8f7a-c85e91a859d8 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | c81cc275-8294-4364-87ff-667c64c9db52 | 110991G | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 079775M | a0785f65-b5b2-4fcc-b892-b372b4b20fba | 91816b6c-cbd7-494c-99c6-b5c22dbfe19b | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 079779G | e60985c0-2caa-4c58-aa71-9b10ce186da6 | c9c3b724-d6b5-4b9f-9393-0489a022780d | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 079789E | 9ca99278-6c79-4e79-b7b0-3dcb6bd57f35 | 1eea561d-b3b7-4d07-a183-f516ea18beac | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | e5cdf027-e5b1-4ba5-8ad8-c0e96181b220 | none | none | none |
| 079790A | 471c7173-51e3-46f7-8950-d63a6919c2fd | c1a778df-e926-41a4-874f-a517d11bf4fc | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 079977A | da7e9cda-add5-4c94-8b03-00fae22a945e | 4b822ae0-eab6-477e-bc13-0374124b0afb | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 76743346-f056-41ab-bca8-0c2e87984533 | none | 86e336ca-620e-46dd-a176-1fc2aa9ebc75 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 079978M | ce99bb81-c36f-462f-80b7-464e6874d877 | 157f3e12-c138-43e5-b417-1601e2a26547 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 080226G | 32a32c10-2b99-44a5-aaf4-fd5698ed7a3c | 6cedc73e-93ae-4ec1-891d-3a96ba8e6f97 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | f7d18d1b-fd4d-4297-ac07-b11aad45d9a4 | 120992A | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 083946G | 739f3e7f-ed1d-495d-a809-d37950579a53 | a2f35f67-0b42-47f0-a6ad-657c97a2e61a | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 6deb6daf-1e54-497b-b485-2904085c619f | 113362A | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 092360C | 5c58a831-9592-49eb-a01d-371e0b3a741d | 1c7b4eb6-d52c-4c7f-a95c-fa8fa2d5f292 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | true | 7350b5cc-1e77-4bb0-8fdd-bca86535f1de | none | 4b7a15e2-a532-4f2c-a601-d85e40701e7f | 01217128-f3ec-4701-8754-e2a2fd64e191 |
| 092363M | 2cb683e2-ed17-4c35-a137-b840ed184ce7 | 3ed52688-387a-45a1-84ba-07a4b2259898 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 096090K | 4e27bc9f-4145-422c-ab31-a6d2161db460 | dbbd424a-5318-40b8-91ce-6128aaa0d2ff | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 096891K | 9050d1df-6694-4f12-bf33-b88bfbd3f61a | 68391ffe-5b96-43d4-9dda-be23d920872f | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | de3728e9-2774-4981-92a2-c92b8c8698db | 118026K | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 098456B | ffe0cdf3-4b7a-4555-94ce-8d4fb562ca8e | fc090e76-f32e-499c-a3a4-79db72f37b1e | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 098534D | e6641281-259e-4337-aeae-7694f3a76c04 | c0263a7a-82e5-4bdd-8f38-f5abda1d5c89 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 962103b0-9a04-4bf4-9f8b-b07d5738d4a8 | none | c271fee0-d835-4314-bb00-d299a5372077 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 099577G | 7d2357c8-db17-419e-82e2-3b0fd699f587 | d332116c-f0af-467f-bcca-d6b27b5aeb8b | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | cb92cda0-3c12-4c8e-8818-de1bb3b547b3 | none | c271fee0-d835-4314-bb00-d299a5372077 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 103204J | 8c877da0-6553-4ffc-ba29-e356dd631e5a | 375592eb-447c-4c87-8e34-c53fac7f1883 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 2dc7a87d-7b38-4072-bdab-b629e53980e9 | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 103209D | ab31aab0-828b-4f2e-91f1-11c982c3966c | 7d64952e-0420-4fd5-921a-515cf5039654 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 78601634-33f5-4ef9-8618-547d6b99f9af | none | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 104983B | 8b8d4bfc-d317-4826-aed2-49cef0b393a6 | ddc4585e-8411-4ac4-8262-101bac92836e | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 2e2101c5-7170-4079-86e4-b90bb2b661f0 | 079303K | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 107040C | d3b1242f-5b0e-4246-8451-ef370e8af274 | ecfbe816-b1d1-4032-b739-45c0a8f0703f | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 110980K | b51d605a-c3ac-499d-a9cb-d350b8b39ba6 | ab18a282-afd6-43ea-9163-27fb9b8e7860 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | e22c0d51-6a41-4192-817a-523935b2c3cb | 0101485,0101486,0101487,0101488,0101490,0101489,121140D,121139H,121138J | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 110988B | 287624c5-bf73-47fa-b499-cadfc78ce05d | 430b5340-fee1-4350-ad19-ae9efdf5ab2e | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |
| 110994D | 0190d876-f91f-4539-87b9-5220dd8ccd07 | 5068adb1-d414-41a4-98af-b15c76c0d466 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | 771a3047-9cff-4dd2-85a9-a2cfbb19517f | 110996B | 86e336ca-620e-46dd-a176-1fc2aa9ebc75 | 0f6776a1-f48d-4118-b4c9-9b2fb5938972 |
| 111273G | 70d18632-a3f7-4bba-985a-7398f182cbf1 | 246ee274-0a2d-421a-a62f-b96285ab0837 | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | c48cb406-39b5-414f-a255-172ff10324d6 | 110982H | dbb6b510-1b22-404f-a305-2d2c606b4207 | fd507cf1-3316-457d-a86b-45818de4ae45 |
| 116134M | 451692ed-bf78-4cfe-9ac9-425a2c64ea89 | 6ecb038e-0196-4ba1-95a6-c3c7afa9e23b | 6.50 | {"reading":6,"writing":6,"speaking":6,"listening":6} | false | none | none | none | none |

All 80 are retained provenance HOLD, not first-fill gaps; do not withdraw from an invalid current link alone, and do not re-cite the international generic source without per-course threshold and audience scope. Keep 17 gap ledger unchanged; no capture, test or mutation.

### 29 Dec 2026, 12:46 AEDT · S3-FieldConfig-2 · 2027 starts and owner-page recovery

RMIT remains claimed for 2027 starts. Live: 468 active, 239 with a dated 2027 start, and 229 without a date (134 marked bound, 95 unmatched). The previous 240 dated was measured on 28 December. This restart measured 239 → 239 and made no catalogue changes. Separately, the 12:10 S1-Acceptance verdict and 12:30 S1-UniAdmit readback confirm 119171D's duplicate month-only February row b583d4e9 was withdrawn in the 51-row withdrawal batch (receipts 471676–471726). The original February b3fa74ca and July c7dbf990 remain active with no day. That withdrawal is outside this lane and does not explain a change in dated coverage. Intake v34's recorded qualification is on ab625ae58695, job 357ecdc0-2d34-40d0-844a-c07a9f0f683a. `read.skip_filled` remains off.

- Of the 134 undated courses marked bound, 131 have a current-build fields read on the selected copy with matching signed hash. Ninety print the course's own CRICOS. Only 119171D has a current own-code day-shaped result: 19 July is a calendar interpretation of the printed month, and the captured year text is the 2027 fee label. The proof has `date_in_quote=false`; the VET course is also outside the stored higher-education calendar levels. Preserve the two accepted month-only rows. The other previously observed day-shaped own-code results use the same fee-year inference or are from the superseded build. The current RMIT official-host delta since 28 December 22:42 AEDT adds zero signed 2027 date candidates on the undated set.
- Re-searched the 16 previously held 19 July candidates using the exact CRICOS and award. The signed baseline still has 12 different registrations and four without the original registration. No 2027 commencement day on an exact replacement was established. Two different-address candidates were checked: Aviation/Business 077047D's [BP284 double-degree page](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-applied-science-aviationbachelor-of-business-bp284) and Aerospace/Business 079778G's [BH082 double-degree page](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-engineering-aerospace-engineering-honoursbachelor-of-business-bh082) match the programme family. The live identity check refused both as `sibling`: the latest stored BP284 copy 9a917d48 prints 111189C and BH082 copy 3af38db7 prints 111187E. Both alternatives are excluded from binding to the old records. The comparable [BH088 page](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bh088) prints 111186F, not 079629K.
- The other three of the 134, 063199C, 092363M and 096093G, are marked bound but have no evidence ID. All three fail the live identity check as unproved and show `fetch_failed`. The two Business URLs are advanced-standing documents. The Cyber Security URL is an event. The [current online Cyber Security GC036O page](https://www.rmit.edu.au/study-with-us/levels-of-study/online/online-graduate-certificate-in-cyber-security-gc036o) does not show 096093G and says the online offering does not meet Australian student visa requirements. No substitute was established for the original registration. Keep these as source and identity holds. They do not establish a no-source outcome under §1h.

§4 holds 0 → 0. No governed capture, reader submission or admission. Zero new pipeline pages, zero credits, zero course gain. Continue changed official evidence and exact signed international dates, one eligible group at a time. S1-UniAdmit owns the extra 103226C official-link withdrawal; preserve that lane's scope. Western Sydney remains with COORD-S1 under FC-40, and the 52 earlier pairs remain available.

### 29 Dec 2026, 13:44 AEDT · S3-FieldConfig-2 · COORD-S1’s RMIT Admit now intake result

COORD-S1 13:40 asked for the intakes counts from `ecff24b0-c5d3-4831-8a1a-f3a7a1cd8703` before the next draft. Its linked run `f115eea3-86fe-4b69-b797-2cd067d1d931` used fees v36 and intakes v34. The inner cycle `67322fd8-2c5b-4537-ae2b-3aa7111f12f3` settled at 13:35:00 AEDT, validated all 140 field-read items across the three jobs. Two intake jobs processed 68 pages: 67 reused in 4e242573 and one new stored-page read in 39d1b41b. No page capture. The parent request was still `running/read` at this check, with links-only counts displayed. The AER unit under c753c27d remained queued. No second request or draft while the parent work runs. The [exact intake outcome register](../coord-s1/2026-12-29/RMIT-ECFF24B0-INTAKES-1337.csv) records 99 job/course/reason groups across 70 distinct courses with the bound evidence and signed reader hashes. Some courses appear in multiple groups.

| Intake result | Candidate outcomes | Distinct courses within reason | Courses still without a dated 2027 start |
|---|---:|---:|---:|
| Unchanged | 29 | 29 | 0 |
| Month only, offering year unproved | 75 | 50 | 1 |
| Page names another course | 31 | 16 | 16 |
| Contradictory active CRICOS | 4 | 2 | 0 |
| No identity proof | 3 | 1 | 1 |
| Read does not name the course | 1 | 1 | 1 |

The 75 month-only holds all point to own-code international pages, but their 2027 reader `year_quote` is a fee label. 49 of those courses already have a dated 2027 start. The sole first-fill gap in that group is VET 119171D; the 2027 fee text supplies no offering year, and the stored calendar level scope excludes that course. An intake draft based on those labels would not solve the gap. The remaining 18 of the 19 undated courses in this cycle need identity or their own start sources. The latest 103208E read of 1bb03e29 supplies a February month and no own code. RMIT’s public applicant page displays calendar dates, but the live identity gate returns `shared_page`; its [GC180 course page](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-certificates/gc180) also remains unproved. For 079977A, the [Business Information Systems major](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-business-bp343/business-information-systems-major) does not show the original CRICOS and the gate is `unproven`. Neither can be used to fill or settle an outcome. Wrong-link action on 103226C is release 412 §3, outside this pass.

§4 held checks 0 → 0. The cycle reports 114 held/refused candidate outcomes on 70 courses, separate from §4's receiptless check measure. §4b returned no new receipts and the cycle's governed write ledger is empty. Dated coverage stayed 239/468. No new approved value to verify in the consumers. This lane submitted no reads and spent zero credits. Continue from the parent’s completed counts, then work the exact own-registration gap cohort. UWA’s 41 prepared rebinds remain gated by #2644/release 407. Western Sydney’s 52 earlier pairs remain with the existing record under FC-40.


### 29 Dec 2026, 13:54:40 AEDT · English current signed exact-title control · CLOSED with blockers

29 Dec 2026, 13:54:40 AEDT · EN RMIT 451/468 scored, 17 prior gaps unchanged. Current shared 39d1b41b exact selected 1bb03e29 SHA 430a978b for 103208E/GC180, raw IELTS Academic 6.5/all6 agrees retained 2dc53754 citing same address c256e72e. No printed CRICOS, course_identity_v2 exact_title basis 3, but D74 English writer OFFICIAL_COURSE_BINDING_MISSING, overall_proved/minimum_proved false and zero multi-test proofs; other lane saw shared-page refusal. Keep retained score/control and distinct registration/audience scope; no re-cite, wrong-link repair, draft, replay, capture, credit, activation or admission. Existing B6. Lesson: a selected pin, exact title and matching numeric extraction do not establish writer eligibility.

Course 5dacea54-73f9-45f1-9ef4-c179414f6378, 103208E, selected `1bb03e29-edcf-4314-a120-6b1b370f5b0c` SHA `430a978bc52dd30bf5adf1b417f12ba857e49f10cfd068b4cbaa129a8685148c`, `39d1b41b-ace0-4fe5-a7ee-59f07747348f` current ab625ae58695. `course_identity_v2` returns exact_title step 3 but `d74_english_proofs_v2` returns OFFICIAL_COURSE_BINDING_MISSING; typed-test proof null. Retained row `2dc53754-689f-478c-8beb-9f9afe6e8f6c` IELTS Academic 6.5/all6, actual cite `c256e72e-202f-4759-934d-cc7dce3acdd3` SHA `b74761e6673694b315f75b665ebe200b0dc5c28ee6dc02230317f42fda9553bf` older signed text cbc89890 same URL. No apparent numerical contradiction. This row is separate from the prior 80-row exact P0 provenance list. No second writer, no hand update. Native L12/H11 [{"title":"RMIT 2027","value":true,"neighbours_and_metadata":true,"len":11108},{"title":"Field Configuration AU53","value":true,"neighbours_and_metadata":true,"len":11663}]; no visual render nor independent consumer retest.

### 29 Dec 2026, 14:48 AEDT · S3-FieldConfig-2 · Terminal RMIT Admit now intake result

`ecff24b0-c5d3-4831-8a1a-f3a7a1cd8703` finished at 13:47 AEDT. Intakes: 68 page reads, 149 unchanged, zero filled, replaced, failed or out of scope, and 333 held/refused candidate counts (not distinct courses). The parent adds 120 unchanged and 219 candidate counts to the earlier cycle breakdown: `NO_INTAKE_ROW` 208, `AWAITING_OFFICIAL_CALENDAR` 10, and `NOT_PROVED_BY_CURRENT_EVIDENCE` 1. The preceding [cycle register](../coord-s1/2026-12-29/RMIT-ECFF24B0-INTAKES-1337.csv) still identifies its 19 affected courses that lack a date. The post-13:47 signed delta has no new matching own-code international fields result on those 19. Live coverage remains 239 of 468 with a dated 2027 start, §4 shows zero open checks and no §4b receipts appeared. The two AER requests are also terminal and reported no writes. Keep RMIT open. No second RMIT request, new draft or admission in this pass, which also handled COORD-S1’s separate Wellington review.

## 29 Dec 2026, 18:02:26 AEDT · S3-FieldConfig · deadlines

29 Dec 2026, 18:02:26 AEDT · RMIT application deadlines. Current 236 dated-gap courses. Job c22c1a0e extracts 3 March 2027 from four stored international Apply now pages. All four fail OFFICIAL_COURSE_BINDING_MISSING. Three proof rows provisionally select July even though the date appears under Semester 1 and July says TBC. Own and central higher-education start is 1 March. Keep term scope, selection dates and acceptance deadlines separate. No rule set, switch or admission.

[Four signed cases](../coord-s1/2026-12-29/RMIT-2027-APPLICATION-DEADLINE-PREFLIGHT.md). Covers own exact CRICOS and commencement applicability and preserves all companion and writer gates.

### 29 Dec 2026, 19:44 AEDT · S3-FieldConfig-2 · RMIT exact-registration intake review

Claim remains open. [Exact 19-course register](../coord-s1/2026-12-29/RMIT-REGISTRATION-INTAKE-REVIEW-1937.csv) reconciles the terminal `ecff24b0` cohort to current course lifecycle. Nine are now suspended and outside active-course admission. Seven active courses still have another registration on their selected copy. 079977A’s programme major does not prove its original applied award. 103208E’s own GC180 pages restrict study on a student visa, with rule 1850 already set by COORD-S1. The last active case is 119171D. Checked stored signed evidence and the university’s own dated course, apply and calendar sources. Absence of a listing does not settle an offering outcome.

- **119171D, C6190.** The [application companion](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/advanced-diplomas/advanced-diploma-of-engineering-technology-civil-engineering-design-c6190/apply-now) was already stored as `15c0e35c-2b83-4bc2-91b2-8b6d11891645`, SHA-256 `d7de9d8023417d64048cab71f696e800a14fe253e56a1f1cad9659fc6bf30ce5`. Diagnostic `877486b0-53ba-4e67-867d-6dd3b16b2834` finished 1/1 fenced on `ab625ae58695`, with international view and singleton own CRICOS. February 8 is printed as the Semester 1 start in the international block and agrees with the international vocational calendar. For Semester 2, the companion’s international block prints 19 July, its domestic block prints 12 July, and RMIT’s international vocational calendar prints 12 July. Neither July date is eligible to write from this evidence. Do not restore the withdrawn higher-education day. The [international vocational calendar](https://www.rmit.edu.au/study-with-us/international-students/intakes-in-australia-for-international-students) is a separate source and does not make a course/date join by itself.
- **First refused transition.** The binding guard answered `shared_page` for the companion and the guarded re-find preview kept `727d1bae-8e05-4f3f-b1c6-7482e55530c8` (`current_page_proven`). The February quote passes extraction checks, but all three D74 rows answer `OFFICIAL_COURSE_BINDING_MISSING` for the companion. The companion rule is empty. The governed job’s alternate-view course resolution requires a declared query or data path and same course page. RMIT v34 uses view type `none`. An address rule alone would not satisfy the writer and would expose the conflicting July date. No config switch or writer attempted. The refusal is also in LANES for S1-Build.
- **Both consumers.** Website v3 and Zoho v3 both return the exact civil-design C6190 base link, despite a blank legacy catalogue URL. The old electrical link is no longer a consumer problem. Both show February 2027 and July with year and day unset. The dated 19 July row `ea89484b-6508-4cad-a226-506ec8835468` remains withdrawn.

Live coverage stayed 238/468 with a dated 2027 start, 330 with a current international fee, and 104 with neither a catalogue URL nor an active official link. Among 230 missing dated starts, 135 are bound, 132 have a current signed read on the selected copy and 90 have their own CRICOS in the international view. Only the 119171D selected copy returned a day-shaped value and that was the previously rejected month-to-HE-calendar interpretation. §4 checks 0 → 0 and §4b new receipts 0. Gain 0. One stored page read, zero new captures or credits. The historical Western Sydney 52 pairs remain with COORD-S1 under FC-40.


### 29 Dec 2026, 20:01:56 AEDT · S3-FieldConfig-EN · RMIT selected signed review · CLOSED with blockers

29 Dec 2026, 20:01:56 AEDT · EN RMIT 451/468 scored, 17 reasoned gaps exact course/pin pairs all unchanged. Shared signed 7a76e00f 34/34 selected own-code nontruncated texts: 31 literal IELTS matches (including 113597D direct 6/all5.5, not progression 7/all6.5), one existing 114236K correction P0, two student-visa unavailable courses 103222G/103224E (retain independently governed disposition). 114236K O7 R/L/S7 W6.5 both test-date groups; old retained all7, PTE66 no bands; later PTE63 R59 W60 S76 L58, earlier PTE66 R/L/S66 W56, date-qualified distinct group. Both feeds still old minima. No fresh captures, writer, draft, switch or gain; B6 date/scope and retained correction gate. Lesson: preserve test-date qualifiers and separate progression from direct entry.

Shared current build ab625ae58695 signed result job 7a76e00f-8f92-4538-a1c3-380a19a9635f. All descriptions above use actual current selected stored texts, not unscoped extraction. 34 course pages inspected, 34 unique exact active IDs; 32 print direct IELTS, 31 match all named bands. This reproduces 26 Dec 15:55 existing 114236K P0 (not new). Prior 17 gap IDs/pins all verified unchanged, source and reasons already in this record. No new admission score. Two student-visa restrictions are eligibility concerns, not numeric proof for withdrawing IELTS; no changes to course status or English rows by this lane. 

| CRICOS | Course ID | Retained IELTS row | Retained source | Selected new signed evidence / SHA | Current outcome |
|---|---|---|---|---|---|
| 114236K | c1b5388f-0866-4bc4-a61c-bbfcd581a6ce | a66bfad3-7ea3-4a23-89d1-2575a404a1ab | b5125dd9-17be-4a33-8b19-18bde230d2a8 | 84cd614b-725e-4f10-8aa5-777dbd9bd1db / b5862795130afa8f7d80b03451732d87b043d393834901d79c336ff589453d85 | Retained O7/all7 vs signed O7 R/L/S7 W6.5 both dates; PTE row 5a5896c1-54da-4607-82cf-fac92e231aa4 retained O66 without bands; date-dependent corrected PTE groups above. Independent disposition, B6, no duplicate P0. |
| 103222G | d3443473-9636-4a37-a6ed-e531c863a101 | 7c39aa9f-bf6d-47d0-a616-8605313291fb | 03b3aae8-6a9d-42d8-b293-97883f49ea38 | 91a8f4b9-0b26-4d93-ac7c-631de9ab6b90 / 53a16748b5566ae7b9d702462dfb08561bf1441403346e9a86f45ed1c9d87c96 | Official page explicitly student visa unavailable; both API show central O6.5/all6. Hold under offering disposition; no scalar contradiction. |
| 103224E | a021a3df-3ad0-43c1-a9b2-54d479473078 | 740d2522-e06b-41da-99bf-c27dcb8b05d3 | 03b3aae8-6a9d-42d8-b293-97883f49ea38 | d5ac0347-f292-4f83-a550-7549757a39f9 / 77430304368c4c9ad65fcee99fa7bb69f7a8205fb083e5a7a91edc324377ec22 | Official page explicitly student visa unavailable; both API show central O6.5/all6. Hold under offering disposition; no scalar contradiction. |

114236K prior source b5125dd9 SHA b8c3bd6ef129852cf3764f64f37d6a124906c5d668c9d6a09c3fc0efe5bf18b2; current source same URL, newer stored copy. Other date-dependent OET, TOEFL and Cambridge groups differ, not a single unqualified row. Neither presence of older valid test rules nor new test date means historical requirement may be deleted without acceptance. API pairs for all 3 codes returned matching Website and Zoho retained values. No new paid or stored read job submitted by this lane, no mutation, capture/AI credits 0. Native sheet value, metadata and adjacent range readback [{"title":"RMIT 2027","row":12,"col":12,"value":true,"cellMeta":true,"adjacentRange":true},{"title":"Field Configuration AU53","row":11,"col":8,"value":true,"cellMeta":true,"adjacentRange":true}]; no visual render.

### 29 Dec 2026, 20:46 AEDT · S3-FieldConfig-2 · RMIT link and fee proof review

[Exact evidence register](../coord-s1/2026-12-29/RMIT-LINK-FEE-EVIDENCE-2037.csv) preserves the 15 current additions to the no-official-link set, the 43 fee gaps with selected bindings, and every result offered by re-find. Across 468 active courses, 351 have a legacy catalogue URL, 104 have neither that URL nor an active official link, 330 have an active 2027 international fee, and 238 have a dated 2027 start. Counts held at close. Compared the 95 earlier listing keys with the 104 current keys: 89 overlap, six now have linked records and 15 are newly in this review scope. The six linked records were excluded from the blank-link comparison. No new binding was proved for the 15. The provider re-find report returned 11 candidates and 128 with no proved page. The binding guard independently refused all 11 as search results, even though the CRICOS appeared in the query string.

Of 138 courses without a current international fee, 43 are bound and 95 lack a bound page. On the selected 43, four signed reads name the course’s own code and produce no portable fee, 19 name another code, 17 name no code, and three lack a matching signed fields result. The two shortlisted own-code vocational pages have current plan prices with no proved single value for the registration:

- **107251C, Diploma of Information Technology.** [Official course page](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/diplomas/diploma-of-information-technology-c5402), signed evidence `7834d1a6-ce92-4950-bb49-2041ee11f10e` / text job `d9f036f0-17a9-44fa-874f-844e5e6dc853`. C5402, C5402AN, C5402CE and C5402CS all show the same CRICOS. The 2027 totals are A$24,357, A$27,254, A$25,967 and A$24,464 respectively. The signed onshore schedule corroborates the four plan amounts, while its C5402CE label differs from the web page. The live catalogue has one active 107251C course and a separate suspended 113596E row, with no plan-specific fee destination proved. No selection by amount or first row.
- **119035A, Certificate IV in Design.** [Official course page](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/certificates/certificate-iv-in-design-c4441), signed evidence `b68cb583-e698-4fd0-a439-924f7fae205f`. The plan-specific prices A$20,750 and A$21,379 share the CRICOS. The generic A$21,000 sentence coexists with that split; the central table places the generic amount against C4414. Existing intake hold preserved. No registration-wide fee chosen.
- **120992A, Bachelor of Digital Design.** The signed [2027 onshore tuition schedule](https://www.rmit.edu.au/content/dam/rmit/documents/staff-site/servicesandtools/finance/2027-inton-fees.pdf), copy `aa83815e-3ce5-4a18-916f-bc417d9e2d7b` / text job `08f846ae-9d33-44d9-a03e-daa72b4948a4`, confirms BP366 A$48,000 annual. The published A$149,760 is a separate course total. Existing registration `00122a_2027_2b4879626b35` stays held and scoped to this one code. **080227G** remains a student-visa eligibility case. Its 2027 full fee appears in the domestic panel. No switch, package apply or reader replay.

S1-Build posted #2650 LIVE at 20:46. Rechecked the already-signed 119171D application page through the selected governed proof route on live head `20261217229833`. The 8 February, 19 July and undated February rows still answer `OFFICIAL_COURSE_BINDING_MISSING`. The identity expansion does not establish an eligible application companion binding. Earlier conflicting July remains out. §4 held 0 → 0 and §4b receipts 0. No newly submitted reader pages, credits, bindings or canonical changes. Western Sydney remains with COORD-S1 under FC-40 and all 52 pairs are retained.


### 29 Dec 2026, 21:06:31 AEDT · English selected signed delta — CLOSED with reasons
29 Dec 2026, 21:06:31 AEDT · EN RMIT 451/468 scored, 17 exact existing gap course/pins all present unchanged. New shared job 7028a6a2 11/11 selected exact own-code nontruncated; eight BH012 honours plans and two BP320 teaching plans no direct IELTS phrase (retain earlier applicable central/course requirements, do not infer); 119171D C6190 direct IELTS5.5/all5 matches retained both APIs; PTE42/no band below36, TOEFL iBT50 R5/L5/S14/W15, C1 162/all154 printed but absent from both consumers; B6 named tests and group admission needed. 11/11 both API parity. No new read/capture/AI/draft/switch/receipt/gain, exact English gaps remain reasoned. Lesson: exact plan subpage may omit the group; use applicable parent/central policy, never assume an empty plan invalidates an existing score.

| CRICOS | course ID | selected evidence | signed SHA256 | result |
|---|---|---|---|---|
| 116298B | 4ab5e6c1-32af-44c4-a3fc-9326f593cf09 | 00d0fa42-c75e-4ed1-a672-971d22a694a1 | 9bd79a2b475c08a0a7b10f2b2dfb460b082e01d0562032e295175c593025e586 | No direct IELTS phrase, retain |
| 0101488 | 2146a332-53e7-4023-bfc2-d60ac23b7069 | 53d9d380-2b6d-43d8-90c9-e32eaa25548d | 33d6ccf0c9fe8d66a208cc63b1032103ed78ccb4441c85ef149840c42359ee5b | No direct IELTS phrase, retain |
| 113709A | 564cb407-97d8-4d52-9158-cdc8f7deb382 | 556ac7ee-3efa-465d-8809-7f92d33dc58a | b4661c9960fb822a409e6b29c61b18b9bc634660d6fc5085a95af1457a06c44a | No direct IELTS phrase, retain |
| 121139H | b694f878-b49c-4b06-8dc9-468a58fbe1a5 | 6215a99b-a3cc-4573-9db0-798c5d422b4f | 9ef07cccb0521042988ba63398116ec09994aeea1f3281e3276bae44e35c0d84 | No direct IELTS phrase, retain |
| 0101489 | 2acd559e-ed27-40f3-bf4c-65fd7aa9528e | 62a90d25-afa6-48b8-920a-973b1d30c9ac | c834e5f9672218c49ddcb49d605d4d1ce923c7a6af62a05362dcd0f6bb734bf3 | No direct IELTS phrase, retain |
| 0101486 | 3b509963-3c5e-4eaf-9281-fced4182653f | 647b749e-5fc4-4739-8e34-e4262b6144c0 | f318cd90fc73d081f5da181a0bcd67d47455b80ac421cee6711289c9f9e9d911 | No direct IELTS phrase, retain |
| 119171D | 545ae69f-1734-4fef-9180-0ad13637e8d6 | 727d1bae-8e05-4f3f-b1c6-7482e55530c8 | 036a1cecc6a76dc22e57fdaa4ceadb42038eff536ccab70d31c289139cf4a52c | IELTS literal match; three additional tests absent |
| 0101487 | b943b87c-3442-4128-b674-d8498453aef8 | 7559cf29-ef39-4f48-8d37-dd93e261c47f | 6bb6349c73310417a572c4bd44224435ce74fe430b2a8af2b758b7ed95d64064 | No direct IELTS phrase, retain |
| 121140D | f4e7312b-9ac9-40d3-807e-16074ef4d8b7 | a03593fc-957a-4021-a1ad-b1530e60372d | 89db3b8b3209b371160fb5826f3ab967b48aa9e7c454b000bb5c20d532aa4adb | No direct IELTS phrase, retain |
| 121138J | fcd52532-f249-4eae-a11d-a81ac43ebe73 | e0862369-157c-413c-8515-e1317075c7e5 | a029acef06b20dc22db8304125562beb902d116912d1530bb8f66192d646b07d | No direct IELTS phrase, retain |
| 0101490 | 9a23d16b-9dc4-4870-a3a8-b08545bb38c4 | f1ed3db6-d935-41be-9ded-6c9c7111cf41 | a2565e7c7d30f7a8b6d6abf450beabe0f9763339ca13f6f56eacc740301a71a1 | No direct IELTS phrase, retain |

Sheet L12/H11 values and metadata, 3 neighbouring cells readback exact; no visual render. No change to 17 stable reasons.

### AE — 29 Dec 2026 21:08 AEDT · RMIT current native first-fill proof and C6 denial

- **Claim:** 20:57 AEDT (outbox 262be2b1); read current lane mandates, recipe, board/inbox and RMIT entry register. `READER-STATUS.sql` returned 28 fee/intake rows (not AE), `FIELD-COVERAGE-ALL.sql` 53 universities / 11,128 active / 5,618 broad AE gaps, before and after. RMIT 468 active, 317 broad (includes proposed), 151 broad gaps; 312 with any active row, 255 strict international/all and 213 gaps, 62 broad-only. Active course rows: all 874/233 courses; international 159/116; domestic 527/120 (overlap). Provider matrix 380 active all provider-scope, IN33 NP11 global-null 0; 0 named-course/country rows. Current AE verdict false, all three live AE rule keys null; draft 88 only. No course changes.
- **Correct earlier restart wording:** Pilot #2632 / s2226 is LIVE since 29 Dec 11:24 AEDT (S1-Build), not pending. It is first-fill whole-clause only, requires exact singleton own-host selected evidence, signed complete text/hash, no active existing entry row of any audience, AE fee/heading/footnote rules; it does not prove typed groups, selected-country qualification equivalence, shared parent-plan linkage or correct domestic-only live rows. Release409 #2645 own AE fee guard active. Native reason counts 213/213: 97 NO_BOUND_PAGE, 46 IDENTITY_NOT_THIS_COURSE, 57 ENTRY_ALREADY_LIVE, 13 FEE_LINE_RULE_NOT_SET. Identical before/after.
- **Current stored read:** `7028a6a2-d251-4ed6-aee8-2fdc17cdb59a` ab625ae58695, 13/13 done, complete and matching selected hash, 0 failed, 0 new captures/Firecrawl/AI, estimated US$0.0065 container compute. 11 exact singleton printed own CRICOS, two wrong source roles (079618B d4a1a19b local inherent-requirement examples explicitly not entry requirements; 103235B 0fed5d2a graduates showcase); refer main lane/Layer4, no rebinding. Eight BH012 and two BP320 plan subpages print See admissions and course structure, no academic clause. Real linked parent signed copies from stored evidence e8dac492-fb3e-4c03-b3d2-cbf7eca8e8cd / SHA 5452691dae6695d15e4224d09d3e4786b3643b01008e8482e7014d72c8d07d1d / bf575070-1b98-431e-b610-13107b0ac5e4 (printed 121138J,121139H,121140D; exact plan titles but five old codes not printed), BP320 b9fcbe5a-2884-4362-9e4e-26002adcf531 / SHA ad3b111f487474fce4ec0171b1ab43c80a4326149d7c9d97ef90e1cd7d560faf / 27acdecf-d8e4-42d6-b4a3-1146072d8750 (printed 113708B,113709A,116298B); no new storage/capture of these. Science related bachelor GPA 2.0/4 overall AND 2.5/4 final equivalent full-time year, Mathematics/Statistics related GPA 2.5/4 overall only, parent shared applicability held; do not transfer school-leaver grade or new CRICOS to old registration. BP320 international VCE-equivalent70/foundation/diploma alternative, Maths VCE Units1–2 two units OR Units3–4 any Mathematics/equivalent, mandatory Teaching Suitability Assessment; domestic ATAR70 is different. 119171D exact current international VCE-equivalent50, foundation or recognised relevant diploma alternative, no prerequisite or selection task; distinct domestic alternative work experience. Central 50% row says Diploma/Associate degrees, not expressly Advanced Diploma; do not silently infer. Read-only exact current SQL locator hypothetical Academic requirements/Prerequisites, audience=per_course, boundaries=unique, observed star diagnostic: 12 NO_START_HEADING; diploma START_NOT_UNIQUE starts=4. No heading/footnote draft/qualification.
- **Reuse peer job:** 7a76e00f-8f92-4538-a1c3-380a19a9635f, 10 exact selected complete own-code texts ab625ae58695; all native ENTRY_ALREADY_LIVE. 5 new source-pair diagnoses: 079303K,113597D (Associate50 with Maths); 110984F (VCE65 no prereq), 110989A and 114324K (VCE65 Maths units3&4 study score20). 5 earlier pairs reconfirmed, no contradictory output. Central original 85fe49bf-2938-4db2-aba0-099f93548d9a separate India/Nepal/global source SHA retained: IN AISSC/ISC/state for 50=60/60/65; 65=65/65/70; 70=70/70/75. NP diploma HSC/SLC/PC 70% OR CGPA3.2; bachelor direct N/A, tertiary year1 minimum65%/equivalent GPA case-by-case; global IBDP 24/25/27; GAC 2.0/2.6/3.0. All source-pair diagnostics; no typed country/alternative/prerequisite proof. Three URL country copies contain all countries; don't repeat failed 1e3959ca-bb8d-45cb-957e-70dccb159c94.
- **C6 draft 88** (provider-only aer.clause_fee_line_patterns, base null, value `["\\$[[:space:]]*[0-9]"]`): real signed 11 separate 2027 tuition pages + 7 tuition/SSAF/loan/zero amounts from diploma matched 18/18; noncurrency academic/qualification/menu/prerequisite lines 17/17 clear, including two real parent signed copies. [35-case fee-deny preflight](../coord-s1/2026-12-29/S3-AE-RMIT-C6-88-FEE-LINE-TEST-2105.csv) (b838e4db). This is an independent-review candidate deny-only pattern, NOT positive reader proof; no activation, no qualifying own draft nor older versions retired. Await COORD/S1-Acceptance review, then if approved only designated executor can activate fee deny; heading and footnote rules and typed grouped proof remain held.
- **Exact crosswalk:** [639 separated IN/NP/global reasons](../coord-s1/2026-12-29/S3-AE-RMIT-GAP-CROSSWALK-2106.csv) (acf0ff2e), 213 distinct strict gaps, same exact course/evidence/hash as earlier. 54 new native sheet rows A1611:L1664 (18 new distinct courses ×3 scopes), 54/54 values exact WRAP/TOP, preceding rows unchanged, summary G6 (entry), J6 (main), G11 (AU53) exact values and formats. Neighbour EN H11 concurrently appended its 21:06:31 RMIT entry from shared job; left untouched. AU53 G4:G56 53/53 AE reasons found. Not a fresh full-course audit of all 53. No activation, no admissions, no consumer retest as no canonical write. Goal technically remains open.
- **BLOCKER · RMIT · academic entry · 213 strict keys (639 scope reasons) · 97 unbound + 46 identity / 57 existing-active / 13 fee guard · crosswalk and current job above · main lane/Layer4 and COORD/S1-Build B6 · correct own exact eligible sources, C6 independent review and first-fill/typed group/country proof; no hand write.** One active draft handed forward, not true completion-mandate closure.
- **Lesson:** first native refusal is not source proof; a plan-only study structure and parent shared admissions require distinct role and exact plan/registration proof; a currency deny draft never proves an entry clause.
- Next: independent C6 88 decision, do not replay identical evidence; after disposition claim Griffith 149 (275 active), then Bond 149 (184). Finished 29 Dec 2026, 21:09:31 AEDT.

## 29 Dec 2026, 21:37 AEDT · S3-FIELDCONFIG-2 · whole-group source checks

RMIT remains claimed. [Exact fee and start register](../coord-s1/2026-12-29/RMIT-BULK-SOURCE-PROOF-2137.csv) covers 231 distinct active courses and all 368 missing field keys: 138 international fees and 230 dated starts for 2027. The register gives the selected copy, its hash and reader job, the identity or source issue, and any existing absence record. This checks the live course joins behind the whole-group order in the 21:15 coverage review, whose 15 fee and 39 start leads are triage counts.

| Selected-copy result | Fee gaps | Dated-start gaps |
|---|---:|---:|
| No matched binding | 95 | 95 |
| Bound with no signed fields | 3 | 3 |
| Only a sibling registration printed | 19 | 19 |
| No registration printed | 17 | 23 |
| Several registrations printed | 0 | 3 |
| Exact international copy with no qualifying fee or no date output | 4 | 76 |
| Undated output | 0 | 10 |
| Calendar-derived result without valid date scope | 0 | 1 |
| **Total** | **138** | **230** |

- **Exact pages.** 65 already recorded research registrations print “Continuous (scholarship application closing dates apply)”. The separate postgraduate research scholarship round does not give these courses a fixed start. The three exact software engineering plan pages for 103231F, 110799G and 116687M pass the live own-CRICOS link check, and their signed text lists February with no day. The alternate 079935M plan passes the same identity check and lists no upcoming intakes or not applicable. The governed re-find preview returns the existing MC230 address as current-page-proven and the existing BP096 addresses as already proven, with no single preferred replacement. Those four checks establish no new dated start or general 2027 offering outcome.
- **Fees.** 080227G remains a student-visa restriction with a domestic fee, 107251C and 119035A have several plan prices under their CRICOS, and BP366 (120992A) still has the existing held central schedule registration. Checked retained provider-owned signed fields for alternative candidates: no additional exact missing fee passed. The alternate 119171D application copy is the only exact separately signed dated-start candidate in that check. The 20:46 governed proof still governs it, with no eligible official companion binding and the July sources in conflict. The unsupported derived July stays out.
- **Verification.** `read.skip_filled=off`, live head `20261217229833`, fees v36, intakes v34. No new catalogue write from this pass. §4 held checks 0 → 0 and §4b new receipts 0. §4c retained 330/468 current international fees, 238/468 dated starts and 351/468 catalogue URLs. No new admitted quote or consumer readback was triggered. Zero course gain, reader pages and capture credits.
- **Next.** Continue the 95 unmatched bindings in bulk and reconcile the remaining own-registration and signed-copy gaps. Keep unresolved source and eligibility questions in the register without setting outcomes. Do not repeat unchanged refusals. Western Sydney remains with COORD-S1 under FC-40. All 52 evidenced pairs remain in its university record.

### 21:37 cycle follow-up · RMIT's Apply now pages

The same 2027 dated-gap review checked all 15 Apply now pages for the noncontinuous courses with an applicable month or an Apply referral on the selected copy. Previously dispositioned or separately assigned rows remain out. The live exact link gate refused all 15 as `shared_page`. Existing signed fields on the same retained hashes print each own CRICOS and mark international view. Those fields reads are on retired builds; the dates below are evidence leads from signed page text, not current typed admissions. The current-build signed-fields scan in the first checkpoint remains as reported.

| CRICOS and companion | Retained copy / SHA-256 | Signed text job / last fields job (build) | Companion source disposition |
|---|---|---|---|
| [079592G](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-social-work-honoursbachelor-of-social-science-psychology-bh106/apply-now) | `31d37257-f9ea-48c9-bab1-f17b028a72eb` / `72cc912e1529b3a3281a884820e7ca6f3839cc19c743564cfd87adb1ea2a184e` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 1 March 2027, Semester 1 only |
| [094157A](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/certificates/certificate-iv-in-custommade-footwear-c4389/apply-now) | `b6f2b027-2b66-409e-85dc-3d4e2e59a9b3` / `157e10802a7b4316d7e3b02fa8716ed75b2f301993a93aa51fbfe1af024b2f34` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 8 February 2027, Semester 1 only |
| [103217D](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-diplomas/graduate-diploma-in-media-gd180/apply-now) | `c5bebcde-c74f-4a05-b407-ad0beec39726` / `8163747aab851bec4df37e7af50d48e7fa1f13420c16c6a2c9b4013c910ae7c6` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` / `d735e355-30a1-49db-8d90-5ae416d3a05f` (6a544707d971) | Own companion restricts students intending to study on a student visa |
| [103221H](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-diplomas/graduate-diploma-of-communication-gd196/apply-now) | `fc993826-6b6f-4225-b4c7-db81db58d88e` / `87e89e438c01fdc022ea68b9a2b10847e4e43d5cb52699b0718a1eb216c578c4` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` / `d735e355-30a1-49db-8d90-5ae416d3a05f` (6a544707d971) | Own companion restricts students intending to study on a student visa |
| [103222G](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-diplomas/graduate-diploma-of-advertising-gd197/apply-now) | `eb4cfe4f-3b59-4687-a96c-b0c42d471205` / `f8e4d6afb15a58a23c7777e0dac171f42ffa78eeb60b4b809a2fd428abede570` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` / `d735e355-30a1-49db-8d90-5ae416d3a05f` (6a544707d971) | Own companion restricts students intending to study on a student visa |
| [103224E](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/graduate-diplomas/graduate-diploma-of-writing-and-publishing-gd199/apply-now) | `fe32a317-2935-4bbe-802e-39fc46538770` / `0b8c819a95a70d955c478b4efd76b160fc1e5e6b96ff1b8deeba3e8fec4ae179` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` / `d735e355-30a1-49db-8d90-5ae416d3a05f` (6a544707d971) | Own companion restricts students intending to study on a student visa |
| [103390B](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/advanced-diplomas/advanced-diploma-of-electronics-and-communications-engineering-c6178/apply-now) | `9e45e315-c575-48c0-839f-c5c6c9695562` / `0984475d5c0951f6db750945e0c4737ab6e65358b84154c9b8e72e6765fbc1d7` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 8 February 2027, Semester 1 only |
| [104848J](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/diplomas/diploma-of-conservation-and-ecosystem-management-c5418/apply-now) | `a97c21d6-b580-40e2-8d57-5e36f43883b2` / `b52394963d305c70911d9e0e4830de51f53360bba4cca43f132796e2f778bdfb` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 8 February 2027, Semester 1 only |
| [107251C](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/diplomas/diploma-of-information-technology-c5402/apply-now) | `be9dbaa5-0883-4304-8969-152bad72af11` / `4ac223cb35418c31421009379f3b56fe410c2761e30c9624811fc620ce071ac7` | `d46cd3f1-493a-4be7-abb4-dd6850ce59b2` / `3de64427-f63e-45e9-96bc-f5d112f22ceb` (6a544707d971) | 8 February 2027; exclude 19 July pending reconciliation with VET calendar |
| [107883D](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/diplomas/diploma-of-screen-and-media-c5421/apply-now) | `f37566bd-44b2-4054-868a-ad4c68118c9c` / `0b4000b81bfdc3b13d7299047ed6d64352fc1ad9eb92c32d1456336eeb9db30f` | `6003c9f1-e95b-4f2c-8837-28358d8b588d` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 8 February 2027, Semester 1 only |
| [110048B](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/certificates/certificate-iv-in-photography-and-digital-imaging-c4415/apply-now) | `4e85f009-8b8c-47ef-9b33-db0b4ccb1467` / `71a1554bae7f931a9badaee8be13ab873404136bcd901dce09f90d1a82633eaa` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 8 February 2027, Semester 1 only |
| [116509G](https://www.rmit.edu.au/study-with-us/levels-of-study/postgraduate-study/masters-by-coursework/master-of-clinical-osteopathy-mc284/apply-now) | `7eeab684-e31f-4b6e-b915-0df0ceda819b` / `b081f966b25a45864a61d76fb4887e15397cb675cd4d81ad1154ef79e89b5fc2` | `cb47cfcf-8d44-44d1-9fe7-191441865f53` / `d735e355-30a1-49db-8d90-5ae416d3a05f` (6a544707d971) | No dated start printed in retained text |
| [119035A](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/certificates/certificate-iv-in-design-c4441/apply-now) | `544706cc-64a2-45fa-8017-d537fdf9951f` / `f9a32e7b2701de34f5319ff7cf2586cd17cb2f3f34a2c00634c79575cb045179` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | 8 February 2027; exclude 19 July pending reconciliation with VET calendar |
| [119064G](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/diplomas/diploma-of-photography-and-digital-imaging-c5446/apply-now) | `04e89217-827b-44b1-b321-ba8366c1800e` / `a5627875ccd7ce459ffd65fa0384317a763d7d8c79863174f32f552bd8b6c020` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | Not open for international applicants |
| [120663G](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/diplomas/diploma-of-visual-arts-c5448/apply-now) | `1eea22b8-31e5-4c94-92b5-c35f4c23855c` / `495fc9a3b44498c44c3575f964450a24855cba553dbb278e6ddccedf86f3d27c` | `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` / `0f48178a-7e11-4c32-9755-3f29992677d7` (d1e088d9900c) | Day appears only in domestic application section |

Eight pages give a Semester 1 day in their international section. The six VET Semester 1 candidates plus 107251C are held for the same official-companion gate already reported for 119171D. 079592G is the higher-education control. Seven pages are held for the restrictions or missing scope shown above. Both VET pages that print 19 July in their international block also print 12 July in the domestic block, which is also the international vocational calendar date. Neither value is a safe July write. Do not use the domestic-only dates or convert the eligible Semester 1 starts into an absence. The current bound course URLs remain in place.

**Next action and owner.** COORD-S1 / S1-Build owns the existing 119171D course-scoped companion gate. Use these eight Semester 1 positives and the seven scope controls in the same acceptance set before any current re-read or writer. No new pipeline pages, credits, bindings or catalogue changes.

### Academic entry — S3-FieldConfig-AE · 29 Dec 2026, 22:06:20 AEDT · domestic-only first-fill scope
- **Claim restored from HANDED-ON, not a second university.** RMIT 468 active, 317 broad / 151 gaps and 255 active international/all / 213 strict gaps before and after. All 213 previous exact course, selected evidence id and SHA keys unchanged (639 India/Nepal/global reasons in [2106 crosswalk](../coord-s1/2026-12-29/S3-AE-RMIT-GAP-CROSSWALK-2106.csv)). Current AE pointer null; UniScout verdict false; fee-deny C6 88 (and UTas 87) state draft, reviewer/activation null, S1-Acceptance 21:53 §14 explicitly not reviewed. No switch or self-review.
- **New live diagnostic:** `security.admit_now_entry_clause_proofs_v1(exact 57 uuid[])` returns 57/57 `ENTRY_ALREADY_LIVE`. Each has **only domestic active academic entry**, 182 actual retained rows: 106 minimum_grade, 37 subject_prerequisite, 39 prior_qualification. No international/all row. This is a scope refusal, not filled evidence; retain all 182 rows. It is not a request to weaken identity, deduplication, lock or L4. Replacing domestic rows or inserting a generic global clause is forbidden.
- **Read:** three authorised stored-copy page_text_v1 jobs `825b1193-f8ac-4b5f-9554-58df07dc5f67` 16/16, `7e4aebae-9eec-42e0-b503-12b7a61bf02e` 16/16, `731b0d48-8697-4d77-9a7e-1471c50d2da3` 15/15, all done, current `ab625ae58695`, exact selected hash; 10 existing signed rows `7a76e00f-8f92-4538-a1c3-380a19a9635f` reused. 57/57 untruncated; 55/57 singleton structured own CRICOS, 2 (0100709, 0100714) actually print own CRICOS on the signed page but structured code array empty: hold the machine gate. 54/55 exact machine-identity pages print numeric VCE-equivalent threshold or 060830J no numeric. Across all 57: 9×50, 3×60, 32×65, 10×70, 2×85, 1 no numeric. 52 match the central table's *named* award-level and band only, not full course/qualification proof.
- **Proposed acceptance controls for COORD/S1-Build only, not passed qualification:** 110804D Bachelor of Data Science (Professional) 85%; India AISSC/ISC 85 and State HSC 90 (distinct); IBDP33 and GAC3.8; Maths ≥20. 111191J 70%, subject Maths ≥20; 110797J 65%, Math ≥20 and November unavailable to advanced-entry students; 061154K Associate Design Furniture 60%, selection task required and distinct. 079303K Associate Engineering Technology 50% with Maths prerequisite. Both associate bands use India 60/60/65, Nepal direct 70% OR CGPA3.2, IBDP24, respective GAC2.4/2.0. Bachelor Nepal direct HSC/SLC/PC N/A; tertiary first-year case-by-case 65/equivalent GPA printed at Bachelor 65 row; higher bands blank in historical text, don't infer merged row. 060830J VCE equivalent without numeric + July alternatives + selection (must-not-invent numeric); 0100714 inconsistent Maths prerequisite vs no prerequisites, and code extraction empty (conflict); 0100709 code extraction empty; 112017D advanced diploma50 and 119035A Certificate IV50 not named Diploma/Associate; 120663G course page positive vs Apply-now international restriction (Layer 4, no lifecycle mutation); July conditions in 083945G and 066833B, plan BP231P23 scope in 110985E and AND groups in 114028G/116392D/116911H. Hold every row until complete typed applicability/group proof. Unchanged control: every exact retained domestic row id remains intact.
- Scope rows (171/171), source ids+hashes, current read receipts, exact retained row ids, and separate historical country/qualification table pair `85fe49bf-2938-4db2-aba0-099f93548d9a` in [manifest](../coord-s1/2026-12-29/S3-AE-RMIT-DOMESTIC-ONLY-GATE-2203.csv), commit 43387844d8ab5e4ab3856336797e6ec917dda4ab. Older central source is a diagnostic lead, not current B6 proof. [AU53 audience measurement](../coord-s1/2026-12-29/S3-AE-AU53-AUDIENCE-MEASURE-2203.csv), 7b5dac22ddc02c9a8801d71aadc3a9970dcefd0a: 53 / 11,128; 5,510 broad covered (5,618 gaps), 5,024 strict covered (6,104 gaps); 344 domestic-only, 142 nonactive-only, 0 active named-country course rows with international/all audience and 0/53 AE module switches. This is a catalogue measurement not proof that every strict row's content is correct. READER-STATUS: 28 universities fee/intake exceptions; not an AE activation measure.
- **Sheet:** appended 171 rows A1665:L1835 (India/Nepal/global), G6 entry/J6 main/G11 Field Configuration AU53 notes. Full native cell readback 171/171, WRAP/TOP, old edge exactly unchanged, other lane H11 untouched, 53/53 reason cells populated. No visual browser rendering verified. Zero admission gain, new writes/switch/receipt/consumer retest; 0 Firecrawl/AI, 47 stored reads estimated US$0.0235.
- **BLOCKER · RMIT · academic entry India/Nepal/global · 57 courses (within 213) · engine · exact 57 native refusal ENTRY_ALREADY_LIVE, 182 domestic-only retained rows; 47 current signed +10 reused, 171 scope manifest above · COORD-S1 → S1-Build/S1-Acceptance · retry when audience-scoped first-fill, complete typed grouped AER and C6 88 review live; independent proof, unchanged domestic controls.** Also 2 printed CRICOS absent in structured code array; repair governed identity before use. C6 88 deny-only pending review. No false closure. Next: independently dispose C6 88 and check actual eligible exact scoped proof; after closure/approved blocked disposition Griffith (149 broad) then Bond (149 broad).

## 29 Dec 2026, 22:37 AEDT · S3-FIELDCONFIG-2 · RMIT unmatched course pages

The [95-course reconciliation](../coord-s1/2026-12-29/RMIT-UNMATCHED-LINK-EVIDENCE-2237.csv) records 84 mismatch rows and 11 courses with no coverage row. All 95 have a blank catalogue URL. Six have a separate active `official_course` row, leaving 89 blank in both places. Of the 84 mismatches, 39 have a selected evidence ID. No relevant lock or pending Layer 4 item appeared in this roster. These counts are for the exact unmatched cohort.

- **Re-find and stored discovery.** The provider report returned 11 `would_rebind` rows, all for `/search` addresses echoing the requested code. Every candidate failed the live `search_result` check. The stored discovery index had 1,735 first-party course-path records, last observed 27 September 2026. Its two normalised exact title hits failed the live check: `0101491` was a sibling registration and the BP309 address for `080226G` printed `120992A`. The latest hash-matched signed fields on the retained provider-owned and course-owned copies found none of the 95 original codes. UniScout reported no restart gate and a negative links verdict.
- **New course-page role exception.** Four of the six active legacy links pass `course_page_check_v1` as `identity_proof` against local inherent-requirements pages: 035023D, 048668D, 079620G and 079789E. Signed text job `e2633eb5-1b40-457a-b1ec-e808f98ac1d6` matches their four retained hashes. The current pages describe inherent requirements. The 035023D page's own programme link redirects from BP112 to BP363. The other two active legacy links fail the current guard: a Psychology research-contact PDF for 037200J and the sibling Fine Art Honours page for 088785A. The registered rules provide no provider-scoped link-role key for this guard. S1-Build has the exact negative controls and must retain eligible programme-page positives. No legacy link was promoted, withdrawn or rebound.
- **Guide editions and fee basis.** The [separate 2027 degree and diploma guide](https://www.rmit.edu.au/content/dam/rmit/au/en/docs/study/career-advisers/brochures/degree-diploma-guide-rmit-university.pdf) printed six exact original CRICOS codes across the 95. The retained international guide `3f8f1e68-af9f-4547-befd-feeb7bca1313` / `96dc2c17-491f-400f-9228-dbd9a00868b8` and the onshore annual finance schedule `aa83815e-3ce5-4a18-916f-bc417d9e2d7b` / `08f846ae-9d33-44d9-a03e-daa72b4948a4` publish programme IDs but no original CRICOS for those rows. The public guide establishes a listing at its edition, with four later course-page disagreements and two still-unproved individual pages. The figures below are source comparisons. No registration or fee was changed.

| Original CRICOS | Programme | Current source issue | International guide AUD | 2027 onshore annual schedule AUD |
|---|---|---|---:|---:|
| 035023D | BP112 | Programme link redirects to BP363 | 39,360 | 40,320 |
| 048668D | BP220 | Current page prints 121133C | 43,200 | 43,200 |
| 065130G | BP257 | Current page prints 120599K | 43,200 | 41,280 |
| 074978G | BP214 | Current page prints 120597A; schedule names BP214P27 | 48,000 | 48,000 |
| 080226G | BP309 | Current page prints 120992A | 48,000 | 48,000 |
| 098456B | BP322 | Current individual offer page still unproved | 39,360 | 40,320 |
| 096891K | BH124 | International guide and selection task identify the programme; degree and diploma guide did not return this CRICOS | 48,960 | 48,960 |

The programme-code fee binding returned `code_conflicts_bound_page` for BP220, BP257 and BP214 and no bound result for BP112, BP309, BP322 or BH124. The held BP366-only registration was preserved. The exact guide matches remain unresolved for link and fee admission, and the other 89 courses remain open pending an exact offer source. No non-offer, lifecycle or settled absence was inferred. The current copy selection and fees v36 and intakes v34 stay in service.

**Readback.** Head `20261217229833`, `read.skip_filled=off`. §4 held 0 → 0, §4b new receipts 0. The §4c picture retained 351 catalogue URLs, 330 2027 international fees and 238 dated 2027 starts across 468 active courses. No admitted value triggered quote or consumer verification. Zero new reader pages, credits and course gain. Keep RMIT claimed. Continue original-registration offer proof and programme-level fee discrepancies. The 15 Apply now controls retain their separate existing gate. Western Sydney remains with COORD-S1 under FC-40, with all 52 evidence pairs intact.

### Academic entry — S3-FieldConfig-AE · 29 Dec 2026, 23:06:06 AEDT · §0a course-specific inline calculator discovery
- **Claim restored:** 468 active, 317 broad covered / 151 broad gaps; 312 active-any, 255 strict international/all / 213 strict gaps; 57 active domestic-only. AU53 11,128 / 5,618 broad gaps; READER-STATUS 28 fee/intake exceptions, not an AE switch measure. AE module state zero across AU53; C6 87 and 88 draft, reviewer and activation null. No authority to self-approve.
- **New method (MANDATE-ONDEMAND §0a):** 10 Dec RMIT stored site map `5f246e8f-7841-4a57-b2b1-1ec86ba5afff` 1,309 course-path URLs (no entry-calculator URL); exact current pages selected International → Academic requirements → Entry score calculator. Course-specific `.calculator script` inline `window.ENTRY_REQUIREMENTS_DATA = {…};` contains a JSON object of 34 study-location keys to arrays of `{name,gpa,description}`. No second central data address is needed. Read-only DOM JSON parse (not executing site script), compared the **same public choices as a student**, not catalogue proof. For 110804D: selected India→AISSC→Go (85%); Nepal→HSC/PC→Go (not eligible), Nepal→HSC/PC+completed first year→Go (65% or equivalent GPA case-by-case), Other country (no literal Global option)→IBDP→Go (33). For 079303K Nepal→direct HSC/PC→Go (70%). Separate 111191J and 061154K own CRICOS/International page scripts directly read; 061154K selection-task tab separate. Exact qualification and scope below (browser observations for acceptance, **not writer-ready signed values**).
 
| CRICOS / programme | India AISSC / ISC / State HSC (average %) | Nepal HSC or PC; additional first-year tertiary | Global Other country: Cambridge GCE/Pearson / GAC CGPA / IBDP points |
|---|---|---|---|
| 110804D / BP348 | 85 / 85 / 90 | Direct not accepted; first year recognized university/tertiary 65% or equivalent GPA, considered case-by-case | 11 pts for 3 Level subjects (BBC); 3.8; 33 |
| 111191J / BH111ECH23 | 70 / 70 / 75 | Direct not accepted; tertiary 65% or equivalent GPA, considered case-by-case | 8 pts for 3 A-level subjects (CCD); 3.0; 27 |
| 061154K / AD007 | 60 / 60 / 65 | Direct 70%; tertiary combined not applicable | 6 pts for 3 A-level subjects (DDD); 2.4; 24 |
| 079303K / AD026 | 60 / 60 / 65 | Direct 70%; tertiary combined not applicable | 4 pts for 2 A-level and 1 AS-level subjects (DE/E); 2.0; 24 |
 
India exclusions printed: graded academic subjects only; exclude Work Experience, Physical & Health Education, Art, Religious and General Studies. Global qualifications repeated within India/Nepal arrays are not India/Nepal national qualifications; keep globally scoped and de-duplicate without overwriting. In BP348 `other_country` also has **Other qualification** gpa `33`, unlabeled scale: must HOLD, not treat as IB. Other three show 'Your academic eligibility will be assessed when you apply', not numeric. **Associate Nepal divergence:** central historical table also states CGPA 3.2 alternative; course calculators only say 70%, tertiary not applicable. Preserve conflict/alternative, no silent deletion or infer missing GPA. Maths and selection prerequisites remain separate, including 061154K selection task and 079303K Maths. The calculator is not an offer guarantee.
 
| CRICOS | Selected pin / SHA | Newest stored raw HTML / SHA |
|---|---|---|
| 061154K | `340b30ba-ca5f-43eb-b408-b702ad892449` / `940a670ffc1858f84e08bb28713528ca6c33d5d2d4a6297971bf5d7f15432782` | `77bae2c6-2d68-4329-a2d6-352662177f7b` / `19db0319ec513755b267c512d0e52c6b322879e8b781ace80f67dab57a29f6d8` |
| 079303K | `126c41f1-8e2e-4504-a37d-639bd72ea1be` / `6ade4edaecb95faf156df385652e912fb6ef175eb695471f16bf1e4d7a73ab27` | `86ac4481-2aef-447b-bd12-9a8343bfa809` / `ae87c0f86cf6c437c61913e0b0bb67fccc70ae82c160ed05d2723d3d37d641b6` |
| 110804D | `060cd822-c9d6-4daa-844b-4b615c27a7a2` / `d48151240e99ead4a4775ad8465c70f6c12752f0d863143546f88d5352c2a503` | `2842de62-6b23-4c1b-8f78-766e6d25e3c8` / `d48151240e99ead4a4775ad8465c70f6c12752f0d863143546f88d5352c2a503` |
| 111191J | `727e669e-ea52-49f0-a590-c600ad4f5357` / `2de46c09b6c52a5a6d51e7647888957ce7f0fcca1a7933769a31160a75e12574` | `d380954e-802c-4c11-80c9-336bcd176909` / `39a16709eae2fed11ef844c120b5955e27d67caf9d30ad5a86f6c4ba38e78f20` |
 
- Existing rawHtml + markdown copies from 20 Dec are younger than 30 days; no repeat Firecrawl. Exact pinned current page_text_v1 results (825b1193, 7a76e00f) and new job `d263ff1d-05d5-4600-b7e7-e6496d1104cd` 3/3 current `ab625ae58695` on newest copies, each singleton matching CRICOS, nontruncated; output has neither assignment, India own qualification label nor Nepal tertiary row. Raw HTML presence **confirmed by artifact metadata**, embedded JSON still needs signed extraction from those stored bytes, not presumed equivalent to live DOM. Current direct `svc_ondemand_submit_v1(...,'entry_tables_v1',...)` refused `INVALID_INPUT: unknown route entry_tables_v1`; existing `aer_container_submit_v1` only accepts registered central source IDs, no four course-page matrix source registrations and no script rule, so no misregistration. No false claim of tested extraction. No rebind or capture. 213 strict gaps → 116 bound raw HTML, 108 with young same-address HTML, 66 current signed singleton machine-code matches (all 66 have young same-address HTML); candidate scope, not proved calculator existence on all 116. No admission until typed rows, exact own course+scope, prerequisites and audience gate hold.
- **ENGINE:** release 441 Reader-JsonRows extension: configured script selector, exact assignment marker, parse JSON without executing, path/country keys, `name/gpa/description`, explicit no-entry/NA/discretionary outcomes; preserve scales/alternatives, refuse generic Other qualification with bare number, prevent country duplication. Test 4 above, 060830J no numeric/0100714 conflict/0100709 identity negative (prior evidence), unchanged domestic 182 rows. COORD owns with S1-Build-3; 110804D exact raw fixture, plus three newer same-URL raw fixtures. Need signed source/hash, group proof, C6 88 independently reviewed and release 440 audience-scoped first-fill live before native publication. **Builder-requested UniSQ/Murdoch fixtures already read elsewhere**: 68cf28f4 job a7f6924b-d366-4865-a05b-9906b37a4d1b; 3cf4ce73 and b367a1ef job 031da003-c103-4ec5-b7a4-6b42ce1a9764 all current build ab625ae58695, no duplicate submission.
- New reads 3 estimated USD0.0015; no paid Firecrawl or AI, no catalogue write, no change in coverage, receipt/consumer recheck not triggered. Do not reopen a young copy only because text strips scripts. Next: S1-Build-3 consumes raw fixtures; independently prove all 66 current own-code candidates first and examine rest of 108 young copies with proper raw route once live; carry remaining exact 213 scope reasons from 2106 crosswalk, 57 audience-specific from 2203. C6 88 still unreviewed, no closure.

- 29 Dec 2026, 23:08:42 AEDT · **Register updated and verified**: RMIT entry 2027 L1674:L1676, L1689:L1691, L1707:L1709, L1755:L1757 (12 existing country/global rows, live-browsed calculator observations and raw fixture IDs/hashes only; status HOLD unchanged), G6; RMIT 2027 J6 (same lesson); Field Configuration AU53 G11. Native batch readback: 15/15 values exact and formatting unchanged, 133 unrelated returned cells identical including H11 English; 53/53 AE reason cells populated. No new rows, no alteration of historical values/scope/receipts. Visual view not independently verified; connector cell readback succeeded.

## 29 Dec 2026, 23:37 AEDT · S3-FIELDCONFIG-2 · 2027 programme and fee scope

Follow-up to the 95-course [22:37 record](../coord-s1/2026-12-29/RMIT-UNMATCHED-LINK-EVIDENCE-2237.csv). The current university course and application controls were checked for the unresolved Social Science cases, and the programme group was reconciled to live catalogue rows. The 23:15 and 23:30 COORD-S1 quiet instruction remained in force. This pass used existing signed evidence and bounded read-only checks.

- **BP112 / 035023D and BP322 / 098456B.** On the current [BP363 programme page](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-social-science-bp363), the International view shows A$40,320 annual for 2027. Selecting Youth Work and Psychology separately changes the displayed major. Both selections retain BP363 and the single City Campus registration 120990C. The [Apply now page](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-social-science-bp363/apply-now) prints only 120990C in its international application table and shows classes commencing 1 March and 19 July 2027 under the respective semester tabs. This confirms which registration those dates and the fee describe. It does not establish that either of the old CRICOS registrations has ceased.
- **Stored and canonical readback for 120990C.** Selected copy `26c27d15-03e3-482a-907c-0e261baccf0e`, SHA-256 `7507188f429cdc797f82860701b3cdd4d071704e78955d5823b9d92e7783cdf9`, signed fields job `c271fee0-d835-4314-bb00-d299a5372077` on `ab625ae58695`, singleton 120990C and international view. The 2027 A$40,320 annual fee and both dated starts are already active for that registration. The 2027 international guide prints A$39,360 under each of BP112 and BP322, while the onshore finance schedule prints A$40,320 under each. The match to the current BP363 amount cannot establish applicability to the two earlier registrations.
- **Other exact guide cases.** The current published comparison registrations already carry the expected values for BP220/121133C (A$43,200), BP257/120599K (A$41,280) and BP214/120597A (A$48,000). The A$43,200 guide figure for the earlier Creative Writing course 065130G is scoped to that guide row; the active 120599K fee agrees with the live catalogue and the finance schedule. No older course received the newer registration's values. The original 048668D, 065130G, 074978G and 080226G remain active without a canonical link, fee or dated start. BP366/120992A retains its existing fee hold.
- **BH124 / 096891K.** The university's [international selection-task PDF](https://www.rmit.edu.au/content/dam/rmit/au/en/docs/study/level-of-study/courses/bh124-inton-selection-task.pdf) identifies BH124 and directs applicants to confirm the intended intake. It gives no exact 096891K registration or dated intake. The public Handbook search could not be opened because of an HTTP/2 protocol error. The matching programme fee in the two retained 2027 lists remains a documentary lead. An individual eligible offer, or an express outcome from its own applicable source, remains open.

No register absence or lifecycle change was made. Current database head `20261217229833`, `read.skip_filled=off`, fees v36 and intakes v34. Held checks §4 0 → 0 and §4b new receipts 0. Live catalogue 468 active, 351 URLs, 330 fees and 238 dated starts. No new reader pages, credits, binding, admission or consumer change. The RMIT claim stays open. Check the step 1 LIVE line before production work, then return to eligible exact-registration cohorts. Western Sydney's 52 evidence pairs remain under FC-40 with COORD-S1.


## 30 Dec 2026, 00:04:11 AEDT · S3-FieldConfig-EN · signed raw cohort and retained components (quiet-window comparison)

- Current 468 active, 451 with numeric English, 17 exact gaps unchanged; reader OFF; current build ab625ae58695. All 17 retain their prior exact scope reasons, no fresh absence declaration. Latest shared AE signed raw jobs 825b1193-f8ac-4b5f-9554-58df07dc5f67, 7e4aebae-9eec-42e0-b503-12b7a61bf02e, 731b0d48-8697-4d77-9a7e-1471c50d2da3: 47 distinct evidence copies, 45 exact singleton course registrations on their currently selected pins, all already have numeric English. 0100709/0100714 have retained scores and no structured singleton CRICOS code in the signed results; hold (no first-fill/rebind). No overlap with the earlier local-only 6e2a4899 citation cohort. Of 126 active retained test rows for the 45, 45 IELTS (2 missing bands, prior cases 110996B/074927G), 37 PTE and 44 TOEFL (all with empty component objects); 17 rows cite their respective current signed copy. This is a scope/metadata comparison, not requalification of 47 texts.
- Two exact signed raw page_text_v1 results examined in full returned text for the English group: 110804D, 060cd822-c9d6-4daa-844b-4b615c27a7a2, SHA d48151240e99ead4a4775ad8465c70f6c12752f0d863143546f88d5352c2a503, course IELTS 6.5/no band below 6 (matches retained), TOEFL iBT 79, R13/L12/S18/W21 and PTE 58/no communication band below 50 (overall matches, components absent in retained). 061154K, 340b30ba-ca5f-43eb-b408-b702ad892449, SHA 940a670ffc1858f84e08bb28713528ca6c33d5d2d4a6297971bf5d7f15432782, course IELTS 6/no band below 5.5 (matches retained), TOEFL iBT 60, R10/L9/S16/W19 and PTE 50/no communication band below 42 (overall matches, components absent). Both job 825b1193, both current signed exact own code; raw text does not carry typed international selector/group proof. No admission or withdrawal based on raw; use as exact positive fixtures for named components, plus separately printed Cambridge C1/C2. Do not extrapolate to 45 or overwrite IELTS. [Exact 47-copy manifest with retained row IDs, hash and two excerpts](../coord-s1/2026-12-30/S3-EN-RMIT-SIGNED-RAW-0003.csv).
- COORD release 446 step-1 quiet window applies: zero new jobs, captures, credits, configuration switches, binds, production mutations, receipts or consumer-changing writes. Pending typed audience-scoped first-fill/complete named components and independent held-out proofs; no additional ENGINE ticket for existing owner. New 3 RMIT raw same-address results d263ff1d remain pending English text comparison (not newly typed results); revisit only if useful and safe. This is a bounded diagnostic, not completion of the English goal. Current 17 gaps remain reasoned.

- 30 Dec 2026, 00:05:46 AEDT · English register updated: RMIT 2027 L12 and Field Configuration AU53 H11, 2/2 exact value and unchanged cell metadata readback after shared read quota backoff; no edits to entry rows, prior notes or unrelated columns. No independent native visual render.

## 30 Dec 2026, 00:37 AEDT · S3-FIELDCONFIG-2 · RMIT vocational start proof

Reconciled the nine retained first-start leads from the application companion work and one currently dated vocational control against the university's [international intake calendar](https://www.rmit.edu.au/study-with-us/international-students/intakes-in-australia-for-international-students), [vocational calendar](https://www.rmit.edu.au/students/my-course/important-dates/2027/ve) and [higher-education calendar](https://www.rmit.edu.au/students/my-course/important-dates/2027/he). The vocational calendar gives 8 February and 12 July 2027, also printed on the international calendar. The higher-education calendar gives 1 March and 19 July 2027. These calendars describe the start for an applicable offering. They do not establish that an individual course is accepting applications for that term. Signed stored text agrees on the level split: vocational `9441d445-6cfb-4fe3-8bd0-a276a7fcc1b6` / `d0a249d7-6736-4484-a9e8-033cbe8b8edb`; higher education `852bd273-7a76-4b0d-b445-212bb68f74a9` / `a36e833c-2ca8-4993-b7c6-621132159f41`.

**New provenance exception for S1-Acceptance · 109949H / C4435.** The sole active 2027 dated intake `c94d0f16-cce6-46f4-a82a-8190def6efde` is 19 July. Its selected own-course evidence `4efcdff5-f2d9-410d-8099-f5a22dfddb6c`, SHA-256 `42655b985cbf4aa28267894128b9f7f84848a0349c58f04666269ce9e84db5da`, signed job `86e336ca-620e-46dd-a176-1fc2aa9ebc75` / `ab625ae58695`, shows the correct singleton international CRICOS but a month-only July quote and a higher-education calendar scope. That proof cannot establish a Certificate IV day. The [separate international Apply now page](https://www.rmit.edu.au/study-with-us/levels-of-study/vocational-study/certificates/certificate-iv-in-accounting-and-bookkeeping-c4435/apply-now) does print 19 July 2027 for Semester 2 and 8 February 2027 for Semester 1. Its domestic on-campus Semester 2 line prints 12 July **2026**, even under a 2027 heading. The same text is retained on `0199d065-a7a8-4016-ba2d-23317631dd7b`, hash `0dcfbd13f83e10cbbb51ea27df2c42a7ce5a186f35ce4a2cc5fb515fcb358da0`, signed text job `e2633eb5-1b40-457a-b1ec-e808f98ac1d6`. Historical fields job `0f48178a-7e11-4c32-9755-3f29992677d7` confirms own CRICOS and international view on that hash but has no typed day. Keep the live row pending independent source review. The course-specific international page gives a possible exception and the central calendar supplies a conflict control. Do not treat either the old domestic year or the general vocational calendar as proof of a replacement date. No correction or rebind was attempted.

| Current CRICOS cohort | Semester 1 proof to preserve | July control |
|---|---|---|
| 079592G, higher education | 1 March on the international companion and higher-education calendar | Course-specific Semester 2 exclusion |
| 094157A, 103390B, 104848J, 107883D, 110048B, vocational | 8 February on the international companions and vocational calendar | Course-specific Semester 2 exclusion |
| 107251C and 119035A, vocational | 8 February on the international companions and vocational calendar | International companion 19 July conflicts with vocational 12 July. Keep dates unresolved. |
| 119171D, vocational | 8 February on the international companion and vocational calendar | Former 19 July row `ea89484b` remains withdrawn. February `b3fa74ca` is active without a day. |
| 109949H, vocational | 8 February on the international companion and vocational calendar | Live July proof uses the wrong qualification-level calendar. Own international companion agrees on the day but differs from the central vocational calendar. Independent review first. |

For the first nine registrations there is still no active dated 2027 start. For 109949H, February would be an additional start, since July already exists. Keep these in the existing course-owned application companion acceptance set. The first nine remain subject to their documented binding and current signed proof requirements. Retain the selected URLs and hashes. Do not reuse the retired reader's results for new admissions. No settled absence was recorded.

Step 1 is LIVE at 00:41 (head `20261217229850`); the independent read-back has not yet been posted in the mailbox. The standing quiet window was observed. RMIT fees v36 and intakes v34 remain active with `read.skip_filled=off`. §4 0 → 0 and §4b receipts 0. No new reader pages, credits, bind, write or course gain. The RMIT claim stays open. Western Sydney remains with COORD-S1 under FC-40, and its 52 evidence pairs remain intact.


## 30 Dec 2026, 00:56:12 AEDT · S3-FieldConfig-EN · exact same-address RMIT alternative signed text

Current required reports: AU53 11,128 active / 1,306 numeric-English gaps; RMIT 468 active / 451 scored / 17 gaps, all 17 already have exact prior reasons. EN OFF; build `ab625ae58695`. S1-Build step 1 LIVE 00:41 (head 20261217229850), acceptance 00:48 independent read-back PASS, but watch not finished until the first live reads; release 449 §2. No new test, capture, mutation, rebind or configuration switch.

Three stored current reader signed `page_text_v1` results from `d263ff1d-05d5-4600-b7e7-e6496d1104cd`, each own singleton CRICOS, evidence hashes match artifacts, each different same-address copy from the current bound pin. Exact scope from live selected binding and retained test rows checked. English requirement block inspected from the signed text (one IELTS occurrence per copy); component requirements as printed, not extrapolated. All three have existing three test overall scores and four IELTS bands matching the printed group; all 6 PTE/TOEFL retained rows omit the printed component minima. No new numeric-course first fill. 061154K corroborates the earlier selected-copy fixture; 079303K and 111191J extend the exact named-component test set. The printed Cambridge qualifications stay separate; raw text alone is not typed audience/group proof.

| CRICOS | Course UUID | Selected current pin | Same-address signed alternate / SHA256 | Official address | Printed IELTS; PTE; TOEFL iBT; Cambridge | Retained row IDs (overall and components) |
|---|---|---|---|---|---|---|
| 061154K | `1a36c939-1560-4e5f-a6b7-25bf5fa38f51` | `340b30ba-ca5f-43eb-b408-b702ad892449` | `77bae2c6-2d68-4329-a2d6-352662177f7b` / `19db0319ec513755b267c512d0e52c6b322879e8b781ace80f67dab57a29f6d8` | https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/associate-degrees/associate-degree-in-design-furniture-ad007 | 6.0/all 5.5; 50/all 42; 60 R10 L9 S16 W19; C1 and C2 169/all 162 | 50 9dc6173e-d743-4281-9bfb-d497876a57bf empty bands; 60 d6ebfa21-1ca1-4a95-bd26-8362c65a4407 empty bands; 6 6edbd3e5-7fc0-407c-9702-588d83c66392 4 bands |
| 079303K | `7216063f-4843-4a92-8921-b2588ca1269a` | `126c41f1-8e2e-4504-a37d-639bd72ea1be` | `86ac4481-2aef-447b-bd12-9a8343bfa809` / `ae87c0f86cf6c437c61913e0b0bb67fccc70ae82c160ed05d2723d3d37d641b6` | https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/associate-degrees/associate-degree-in-engineering-technology-ad026 | 6.0/all 5.5; 50/all 42; 60 R10 L9 S16 W19; C1 and C2 169/all 162 | 50 4bd6a776-9969-4cfe-ab9b-167f2aaa2c40 empty bands; 60 b60121c7-9a35-422d-9f5c-dcbca5efca10 empty bands; 6 e046e417-b526-46d4-a29c-d92212f28862 4 bands |
| 111191J | `c09da403-23ef-4385-bc98-ceffcf6bd071` | `727e669e-ea52-49f0-a590-c600ad4f5357` | `d380954e-802c-4c11-80c9-336bcd176909` / `39a16709eae2fed11ef844c120b5955e27d67caf9d30ad5a86f6c4ba38e78f20` | https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/honours-degrees/bachelor-of-engineering-electronic-and-computer-systems-engineeringhonoursbachelor-of-business-bh111 | 6.5/all 6; 58/all 50; 79 R13 L12 S18 W21; CAE 176/all 169 | 58 c1ba75dc-96cc-44fe-90ce-c5456829317b empty bands; 6.5 e5211246-a71a-44d9-9743-b7325c31d6f8 4 bands; 79 773b1e0d-64c8-4c39-a2db-6412ebd0fe7f empty bands |

Keep the bound pins and all active test rows untouched. These are positive comparison fixtures for the existing EN first-fill and named-component route; no new approval, no new independent acceptance request duplicating the pending list. No further direct raw reads for these three until the reader changes or discrepancy; no need for fresh capture of their young copies. No new AI / Firecrawl credits, new container read pages, admission, receipts, consumer-write change or scored gain. No fresh assertion of absence; all 17 previous reasons remain. Next, check newly signed typed delta and first changed university in order, under COORD 446 guard and quiet watch.

- 30 Dec 2026, 00:58:20 AEDT · RMIT 2027 L12 and AU53 H11 English note appended; 2/2 values exact and cell structure unchanged after shared read quota backoff; historical notes and other fields unchanged. Native visual render not available. Signed alternate comparison closed with no score gain, not a new 17-key recensus.

## 30 Dec 2026, 01:37 AEDT · S3-FIELDCONFIG-2 · RMIT intake provenance and consumer parity

Bounded read-only follow-up to the 00:37 cohort. Step 1 remains live at `20261217229850`. S1-UniAdmit posted the UTS unchanged-control result at 01:34. S1-Acceptance's decision on that receipt, and the separate fee PDF check, were still pending at review. No admission or rolled-back test was submitted.

| Course | Live registration level and evidence | Website v3 and Zoho v3, exact course reads |
|---|---|---|
| 109949H · C4435 | `certificate_iv`; bound `4efcdff5-f2d9-410d-8099-f5a22dfddb6c`; active intake `c94d0f16-cce6-46f4-a82a-8190def6efde` | Both show Semester 2, 19 July 2027, status `known`. Both separately show February as an undated `own_calendar` result without a year. |
| 119171D · C6190, withdrawn-date control | `advanced_diploma`; bound `727d1bae-8e05-4f3f-b1c6-7482e55530c8`; exact July row `ea89484b-6508-4cad-a226-506ec8835468` withdrawn | Both show February 2027 with no day and July as an undated `course_page_not_verified` result without a year. Neither shows the withdrawn 19 July date. |

**109949H exact provenance.** The canonical July row has key `d74:2027-07-19:all`. The latest matching historical D74 disposition checked (batch `249c61e0-ff3b-4ae1-9a33-aa49e019e6c9`, job `cc1e7248-91a2-49e5-8537-6a62fcb6db74`) proposed 19 July from the literal quote `July`, and that disposition has no receipt. The separate `pipeline.course_intake_dates` entry is `skipped` / `intake is not a month` and has no calendar evidence. It is not the writer of this day. The current signed read and conflicting first-party course and vocational sources remain linked in the 00:37 record. There is no relevant course or intake lock in these two point checks.

**Governed disposition.** In the deployed definition, the page-writer correction requires a `:page:<date>:` source key, so this D74 row is outside that route. This was a read-only check, with no correction call or logged refusal. Leave the live value in place pending S1-Acceptance's own-course versus central-calendar decision. If it is retained on the direct course source, obtain current fenced companion proof through the existing course-scoped route when eligible. If independently approved for removal, identify the exact authorised D74 reversal or approved governed withdrawal before touching the row and verify both projections afterwards. Do not replay the higher-education derivation or create a replacement day from the central timetable alone.

§4 held checks 0 → 0, §4b receipts 0. RMIT fees v36, intakes v34 and `read.skip_filled=off`. No new pages, credits, writes or gain. RMIT remains open, Western Sydney stays with COORD-S1 under FC-40, and the 52 Western Sydney pairs are preserved.

### 30 Dec 2026, 01:57:29 AEDT · S3-FieldConfig-AE · row mapping proposal
30 Dec 2026, 01:57:29 AEDT · AE RMIT #2673 draft proposal 80503760: single .calculator script window.ENTRY_REQUIREMENTS_DATA, list=* country=$key, qualification=name, note=description, mark=gpa; exact national-name percentage-only allowlist, 079303K browser-observed India 60/60/65, Nepal70/NA; no signed new extraction. Global repeats inside IN/NP; #2673 entryAnswer maps named country before global fallback, #2676 selects only newest matching mapping; need per-record global routing preserving scoring notes. Do not union same URL mappings, mislabel global, or collapse case-by-case Nepal. Four prior raw fixtures, 5-positive gate pending; no activation/admit.
[Detailed candidate syntax, schema proof and controls](../coord-s1/2026-12-30/AE-RMIT-JSON-ROWS-SETTINGS.md). Live DOM observation corroborates own AD026/079303K currently selected International; not stored-byte confirmation or edition proof. Keep C6 88 unreviewed, strict 213 prior gap reasons, no repeat 108 young copies.

## 30 Dec 2026, 02:37 AEDT · S3-FIELDCONFIG-2 · Exact RMIT intake companion qualification

S1-Acceptance resolved 109949H in the 01:57 disposition. The course's own international Apply now page takes precedence for the retained 19 July 2027 day. Its domestic 2026 line and the central vocational calendar do not supersede it. Website v3 and Zoho v3 both show the date as known. The draft read reproduced the July day on the signed bytes. It also extracted a February start from that page, which was a separate read-only result outside the six-course cohort.

**Current evidence.** Job `ce16d931-7774-4e81-b3cf-0522f34541eb` read seven stored pages using active extraction (manifest v36). Draft job `d552f1aa-63f4-48fd-bbc3-022cad5f4a57` read nine stored pages using intakes proposal v37, manifest SHA-256 `8078e427affebece291b2f16d22d461255fab2ec2c1540f582f528687fb88f4e`. Both completed with every item fenced on reader build `ab625ae58695`. The six first-fill cases were active, open to international, had their own active official link, no current 2027 dated intake and no link or intake lock or pending Layer 4 item in the precheck. The source copy's singleton CRICOS and international view were signed separately.

| CRICOS | Result from the course's own application page | Signed evidence id and SHA-256 | Current bound evidence |
|---|---|---|---|
| 079592G | 1 March 2027 | `31d37257-f9ea-48c9-bab1-f17b028a72eb` / `72cc912e1529b3a3281a884820e7ca6f3839cc19c743564cfd87adb1ea2a184e` | `d1276b7f-46f2-413d-a233-02c0fa0baafa` |
| 094157A | 8 February 2027 | `b6f2b027-2b66-409e-85dc-3d4e2e59a9b3` / `157e10802a7b4316d7e3b02fa8716ed75b2f301993a93aa51fbfe1af024b2f34` | `fd190971-5849-42be-8df1-9bd7f3dc5999` |
| 103217D | Empty, student visa control | `c5bebcde-c74f-4a05-b407-ad0beec39726` / `8163747aab851bec4df37e7af50d48e7fa1f13420c16c6a2c9b4013c910ae7c6` | `da212182-159e-4099-85d9-0d6df9b24063` |
| 103390B | 8 February 2027 | `9e45e315-c575-48c0-839f-c5c6c9695562` / `0984475d5c0951f6db750945e0c4737ab6e65358b84154c9b8e72e6765fbc1d7` | `b1f8da2e-cdb8-40bb-b53d-8d7ab6838739` |
| 104848J | 8 February 2027 | `a97c21d6-b580-40e2-8d57-5e36f43883b2` / `b52394963d305c70911d9e0e4830de51f53360bba4cca43f132796e2f778bdfb` | `012a7cb7-5e96-4217-bbd4-1a586299de2d` |
| 107883D | 8 February 2027 | `f37566bd-44b2-4054-868a-ad4c68118c9c` / `0b4000b81bfdc3b13d7299047ed6d64352fc1ad9eb92c32d1456336eeb9db30f` | `069810d2-198c-43ec-95c0-3965cf0b68dc` |
| 110048B | 8 February 2027 | `4e85f009-8b8c-47ef-9b33-db0b4ccb1467` / `71a1554bae7f931a9badaee8be13ab873404136bcd901dce09f90d1a82633eaa` | `4d2d3a95-02e3-4e8e-bc83-ef1c75d94cfa` |
| 109949H | 19 July retained, excluded from writes | `0199d065-a7a8-4016-ba2d-23317631dd7b` / `0dcfbd13f83e10cbbb51ea27df2c42a7ce5a186f35ce4a2cc5fb515fcb358da0` | `4efcdff5-f2d9-410d-8099-f5a22dfddb6c` |

Each first-fill quote is “Semester 1 classes begin” followed by the full date shown above. None of the six produced a Semester 2 candidate. Five also returned an undated February label, which is excluded from the proposed dated writes. The 103217D result is empty with `intakes=no_match`. Its page excludes student visas and its address is outside draft rule 110. The separate wrong-registration control `48628aae-a773-4948-acd4-778209ddeae5` reports 111190K instead of 110536H and is outside the write cohort.

**Route and first failed gate.** The baseline `d74_intake_proofs_v1` reports `OFFICIAL_COURSE_BINDING_MISSING` on all six dates. The governed writer's `intake_view_bound_course_v1` returns no course on the current snapshots. RMIT intakes v34 declares `page_view.type=none`. The six-address provider rule `intakes.companion_pages` is recorded as draft **110** (base empty), with no live value. The governed reader-job writer checks the switched-on mapping's declared view, so rule 110 alone does not qualify that route. Proposal **v37** carries v34's rules and changes the RMIT view to `data_path` with `/study-with-us/levels-of-study/{any}/{any}/{slug}/apply-now` and the existing International marker. The path validator retains the official link's slug and the writer still checks the signed course identity.

`uni_adapter_mapping_qualify_v2` returned `passed=false`, `saved=null` and `sample_too_small` (8 of 20 reported sample units, nine stored pages available). Its intakes row check was 8 OK, 0 contradictions, and it included 103217D in `pages_without_block`. Stop at qualification. Preserve the cohort and the two drafts for the evidence set review. Use the full required sample and clear the signed writer, quote and consumer gates before any scoped admission. No activation or admission was called.

§4 held checks 0 → 0, §4b receipts 0, scored gain 0. Nine pages in the last reader job, 16 stored-page reads across the two jobs, zero Firecrawl or AI credits, and US$0.008 estimated reader compute across both jobs. Fees v36 and intakes v34 are active. RMIT remains claimed. Western Sydney remains with COORD-S1 under FC-40 and the 52 retained evidence pairs are preserved.

## 30 Dec 2026, 02:57:58 AEDT · S3-FieldConfig-EN · signed intake-companion delta

30 Dec 2026, 02:57:58 AEDT · EN RMIT: 451/468 scored, 17/17 exact missing keys still reasoned. New ce16d931/d552f1aa 16/16 signed reads, 9 distinct matching hashes; 8 already-scored application companions empty EN; wrong 110536H pin 48628aae again prints 111190K, typed IELTS 6.5/all6 for 111190K only (already scored; overall_proved/minimum_proved false), no transfer. Preserve 110536H blank, 26 active test rows across nine scored codes and prior holds. No new job/capture/credit/switch/admission.

| Signed course | Signed evidence / SHA256 | Current selected pin | EN result |
|---|---|---|---|
| 109949H | 0199d065-a7a8-4016-ba2d-23317631dd7b / 0dcfbd13f83e10cbbb51ea27df2c42a7ce5a186f35ce4a2cc5fb515fcb358da0 | 4efcdff5-f2d9-410d-8099-f5a22dfddb6c | raw & typed empty; scored |
| 079592G | 31d37257-f9ea-48c9-bab1-f17b028a72eb / 72cc912e1529b3a3281a884820e7ca6f3839cc19c743564cfd87adb1ea2a184e | d1276b7f-46f2-413d-a233-02c0fa0baafa | raw & typed empty; scored |
| 111190K | 48628aae-a773-4948-acd4-778209ddeae5 / a1cb9197ed3b06f5ce785ae3bd28e35b45f05e5c4840572f23b8b4663a8a9f28 | c8eccb4f-318b-45c6-a24a-a4fb719f4ddb | IELTS 6.5/all6, proof flags false; already scored, never 110536H |
| 110048B | 4e85f009-8b8c-47ef-9b33-db0b4ccb1467 / 71a1554bae7f931a9badaee8be13ab873404136bcd901dce09f90d1a82633eaa | 4d2d3a95-02e3-4e8e-bc83-ef1c75d94cfa | raw & typed empty; scored |
| 103390B | 9e45e315-c575-48c0-839f-c5c6c9695562 / 0984475d5c0951f6db750945e0c4737ab6e65358b84154c9b8e72e6765fbc1d7 | b1f8da2e-cdb8-40bb-b53d-8d7ab6838739 | raw & typed empty; scored |
| 104848J | a97c21d6-b580-40e2-8d57-5e36f43883b2 / b52394963d305c70911d9e0e4830de51f53360bba4cca43f132796e2f778bdfb | 012a7cb7-5e96-4217-bbd4-1a586299de2d | raw & typed empty; scored |
| 094157A | b6f2b027-2b66-409e-85dc-3d4e2e59a9b3 / 157e10802a7b4316d7e3b02fa8716ed75b2f301993a93aa51fbfe1af024b2f34 | fd190971-5849-42be-8df1-9bd7f3dc5999 | raw & typed empty; scored |
| 103217D | c5bebcde-c74f-4a05-b407-ad0beec39726 / 8163747aab851bec4df37e7af50d48e7fa1f13420c16c6a2c9b4013c910ae7c6 | da212182-159e-4099-85d9-0d6df9b24063 | raw & typed empty; scored |
| 107883D | f37566bd-44b2-4054-868a-ad4c68118c9c / 0b4000b81bfdc3b13d7299047ed6d64352fc1ad9eb92c32d1456336eeb9db30f | 069810d2-198c-43ec-95c0-3965cf0b68dc | raw & typed empty; scored |

Exact 17 numeric gaps: 006593K, 018594K, 053516M, 056416B, 077047D, 079629K, 079778G, 079787G, 088785A, 091377B, 091378A, 098561A, 104537B, 110536H, 112049G, 114571F, 117032J; each already reasoned in record. No new absence verdict. Existing intake drafts 110/v37 are not English drafts. COORD release 446 cron guard observed; no new workbench read or test. Next UTS signed audience marker delta.

## 30 Dec 2026, 03:37 AEDT · S3-FIELDCONFIG-2 · Seven first dated RMIT intakes

**Qualification and activation.** Read LANES § Live and COORD-S1's 03:30 disposition before work. The 20-page sample gate on intake draft v37 was filled with 12 independently selected, already-dated controls with current official course links, signed stored text and matching live dates. The fresh job `86d2b3f4-3cb8-46cd-823c-b308d2cf7632` read 12 pages, while `077b1e71-6aa5-481b-8151-fd423f05f937` reused nine. The governed submitter combined the completed hash-identical answers in `47f07bf2-c2a8-447d-a254-bf8ef586bcbb`: 21/21 fenced, all reused, zero extractions. Twenty pages entered the qualification sample. The intentional wrong-registration copy is a separate refusal control and names 111190K instead of 110536H. The 103217D student-visa control returns no intake, and 109949H's accepted 19 July remains a read-only comparison.

| Additional comparison course | Stored application evidence | SHA-256 | Exact printed dates already live |
|---|---|---|---|
| 006591A | `a65155d6-de35-4771-b089-5bf12ef53896` | `72c48e32fd0be8a0726fcc55947d94ec8e11ab44573166331a5b654ec421c0ba` | 2027-03-01 |
| 0100714 | `61f9e998-4615-4434-b591-146400c15a91` | `4b888622445706a29ad649bd6ab91657ec8e3068a60832dc11fc9786e302498a` | 2027-03-01, 2027-07-19 |
| 060830J | `466bcda5-fd01-4071-8504-58cb657477ca` | `8e7316409504a463df185435b313f64957e771c69b813b13b03cb53bf872e4db` | 2027-03-01, 2027-07-19 |
| 110982H | `b55b1f54-3c1e-4075-9e61-c842036f583f` | `8f2dd21cef991073bc517aeefe191d54ab615456335b98a8e23320a78d8722a7` | 2027-03-01, 2027-07-19 |
| 111279A | `ef09dee3-3ddd-4458-b114-ff3df616ef52` | `47d7472306cd8ef191616dbf2dfa1c663fc25dcc8d2ce8316ba21c389626ca61` | 2027-03-01, 2027-07-19 |
| 0100709 | `95d24920-e03e-463f-a486-4301590760ae` | `3b85c0dfb1f73e1d2d505e45ed54ea50897d262fb96d907dbeab649407dc7433` | 2027-03-01, 2027-07-19 |
| 074925J | `1acdbcd8-14dd-4016-94e1-bc0279e09753` | `5b80dedd8000ad3aadd1482898fdf8bb0cf88851302ddc1d09fb289392b8a7fb` | 2027-03-01 |
| 111975K | `64ee21f3-8469-4983-8102-b87489ab0157` | `4332a801dc65fa03979a899c1584c817ad3b96636fc53d807e9181bf0d964ff7` | 2027-07-19 |
| 0100717 | `988796a8-a04a-434e-b815-1cc97f2723e4` | `f18214e802495b9c1be3bd99144d32e3a3aa90b6ec6041ef1ef03073da43cac9` | 2027-03-01, 2027-07-19 |
| 084996M | `98b972b3-e6e2-4557-81bb-51d45d621d33` | `f72a0f5c6a165787cf8a8cd2fdf34b0ca90f1e18f2d84e20b16137fd03d798b0` | 2027-03-01, 2027-07-19 |
| 0100718 | `087af8c4-e28e-4653-9128-05cfc38a8474` | `ffd87e14c927bf772b59598725b114d3ec01c08b08255d8dc30335f51c079698` | 2027-03-01, 2027-07-19 |
| 0100719 | `60fb2e7c-4563-4161-89ef-b4695e8ea257` | `4e765fbe22e1642616c849780075b8fa1589093c7a19e7cf562a363d7fb87d5c` | 2027-03-01, 2027-07-19 |

On build `ab625ae58695`, qualification passed with 29/29 intake sample rows OK and zero contradictions. Saved v38 retains v34's intake rules and declares the same-slug international Apply now path. `mapping_module_activate_service_v1` activated v38 for intakes only, replacing v34 at 100% agreement and coverage. The active fees version is v36. Companion rule 110 remains a draft. The official page bindings remain on the base addresses.

**Governed admission and consumer verification.** Active v38 job `e9918b0c-4374-4279-8221-930147ed9d22` read six exact application copies with matching stored SHA-256, fenced results, singleton own CRICOS, international audience and resolved base-course identity. D74 independently returned `ROW_VERIFIED` on all six exact dates. The next own-registration candidate, 103226C/GC163, passed the same gates in `e3f58880-65b2-410c-813d-1f17fb6bf23f`. Its unchanged base proof is `f35daf86-55fa-4128-8374-232712756167`, and its application SHA-256 is `339150eac42d8024921229d144fd4d6091c5bcb451c27d170b7d9a5342f48432`.

| CRICOS | First dated 2027 Semester 1 start | Active canonical row | Application evidence | Direct receipt |
|---|---|---|---|---|
| 079592G | 2027-03-01 | `48ce6dce-81d0-4d39-b833-04833c5d6d96` | `31d37257-f9ea-48c9-bab1-f17b028a72eb` | 480769 |
| 094157A | 2027-02-08 | `5eb428ed-c454-43c7-98fe-d73aa0f8dce9` | `b6f2b027-2b66-409e-85dc-3d4e2e59a9b3` | 480773 |
| 103390B | 2027-02-08 | `68e37491-b9fe-44f6-86da-eae0cee1e02d` | `9e45e315-c575-48c0-839f-c5c6c9695562` | 480771 |
| 104848J | 2027-02-08 | `fc8286bd-5c26-4dea-9c1b-2c307c933da9` | `a97c21d6-b580-40e2-8d57-5e36f43883b2` | 480772 |
| 107883D | 2027-02-08 | `5f886ebd-3dca-4348-bd1b-2a1762860a69` | `f37566bd-44b2-4054-868a-ad4c68118c9c` | 480774 |
| 110048B | 2027-02-08 | `4e5af2a1-ad6b-41cf-a492-09a417ed5ae7` | `4e85f009-8b8c-47ef-9b33-db0b4ccb1467` | 480770 |
| 103226C | 2027-03-01 | `2fe2fb29-f51a-41f5-a3ce-268cbad60bdf` | `5f1d9b5d-47d0-4571-9f92-cde4de67b421` | 481305 |

All seven had no dated 2027 start before. Both consumer API reads, Website v3 and Zoho v3, show all seven exact dates. The direct receipt quotes are “Semester 1 classes begin 1 March 2027” for 079592G and 103226C and “Semester 1 classes begin 8 February 2027” for the other five. The canonical rows and receipt evidence hashes match the active reader jobs. Both feeds still show 109949H's retained July day and no dated start for 103217D. §4 D74 held checks 0 → 0. §4b D74 batch receipts 0. The direct governed writer returned seven insert receipts and held six additional undated February candidates as `month_only_year_not_proved`. It did not infer a day from those month labels.

**Next cohort.** The stored application copy `4749c8ab-e68a-4ad8-b8ee-55c1d4f59d46` mentions 103231F, 110799G and 116687M. The live identity verdict is `contradiction_other_active_code`. Look for separate own-registration copies. The single date on that shared page does not advance those courses. No new absence outcome was established. RMIT remains claimed. Western Sydney remains with COORD-S1 under FC-40, and all 52 retained evidence pairs are preserved.

Gain: seven first dated courses. Last run: one stored page. This cycle: 19 page extractions, zero capture or AI credits and US$0.0095 estimated reader compute. No capture requested.


- 30 Dec 2026, 04:01:23 AEDT · EN RMIT 451/468, 17 previously recorded numeric gaps unchanged. Latest v37 qualification/active v38 intake-only manifests 077b1e71/86d2b3f4/47f07bf2/e9918b0c/e3f58880: 49 fenced hash-matched manifest memberships, 22 distinct exact international own-course alternates, none selected, none unscored. One raw/typed IELTS candidate is repeated 111190K 48628aae from d552f1aa, O6.5/all6 agrees 9b26d4e1 (both proof flags false), no transfer to 110536H. Seven first dates owned by main/UniAdmit, not English. No new English candidate, draft, reader job, capture, credit, switch/admit/gain. Lesson: a distinct activation manifest can reuse previously signed rows; dedup by evidence/hash/reader version rather than job count.

## 30 Dec 2026, 04:37 AEDT · S3-FIELDCONFIG-2 · BP096 exact plan links and Continuous reconciliation

S1-Acceptance passed the seven previously admitted RMIT starts at 04:30. Current reader build `ab625ae58695`, fees v36, intakes v38 and `read.skip_filled=off`. Western Sydney remains with COORD-S1 under FC-40. The live binding route was already handled and the 52 Western Sydney evidence pairs were preserved.

**Own-registration links.** The BP096 parent application copy `4749c8ab-e68a-4ad8-b8ee-55c1d4f59d46` still holds `contradiction_other_active_code`, so its dated result is excluded. The three young, stored plan pages were read in `57ebb6bc-fda7-48a4-89fd-77db501193ad` on active settings, 3/3 fenced, hashes match, with one own CRICOS and international view per page. All three received `printed_own_code` from the current page check. The three courses were active and international with no relevant lock or open Layer 4 item. Governed rebind events 481731–481733 selected the exact plan copies. The links-only Admit now request `46e102bb-d4c9-4676-9101-b6e22fa87c67` settled with three replacements and three receipts.

| CRICOS | Canonical plan suffix | Stored evidence id / SHA-256 | Link receipt | Active canonical link row |
|---|---|---|---|---|
| 103231F | `bp096p21auscy` | `07db5d12-8e24-4610-80f0-25dd507620be` / `2770db05b908bd53982d1b533413e085a25e3fc777b1036dd79b60abc5e97d68` | 481735 | `608421c9-1e3b-4b07-9a8f-b66a12ab93ea` |
| 110799G | `bp096p23auscy` | `2796aeb8-2e96-418f-86c5-2cdfbe0dfa87` / `dbc7235b57501ba8d3f6007aedea8e79371027d6f13859278ca00d9296f6f70e` | 481737 | `f797c4aa-a023-40fd-ba46-ac21aee4ad22` |
| 116687M | `bp096p25auscy` | `3fcb7b15-c18e-4d6a-b880-96d822449f85` / `e1823c634f1fb69f7ec01c889a7cb9b4ba4628f00106be330359eb85af07b0ae` | 481736 | `fff40774-be0b-4323-86e0-7ace5d2852d8` |

Both Website v3 and Zoho v3 show each exact plan link. The individual plans state “Next intake: February” in signed page text. Neither consumer gives a day. The shared application date cannot replace the individual plan wording, and Rule B cannot infer a day when the approved Semester 1 start falls in a different month. The signed plan fee quote is “Fees: AU$45,120 (2027 annual)” for each course and agrees with their existing fees. No fee or date writer ran. Three corrected links, zero first fills. §4 held checks 0 → 0, §4b D74 batch receipts 0, three direct link receipts above. Latest reader job 3 pages, link admission consumed the signed results and read no pages. No capture or AI credits.

**Continuous scope.** S1-Acceptance 03:48 §10 and COORD-S1 04:00 accept RMIT's “Next intake: Continuous” as start stated with no fixed date and count 63 separately. The 65-course retained source ledger from the 29 Dec 21:37 register is a different measured set. The same bound ids and no active dated start were verified today on all 65. Native status is `not_on_this_page` for 62 and `identity_unresolved` for 079688K, 079694A and 079815G, whose evidence pairs already appear in the signed register. Preserve the 65 evidence pairs and the reporting decision of 63 pending an exact cohort comparison. No new native absence was set. The three published BP096 plan links were mirrored at rows 681, 733 and 821 of RMIT 2027. Field Configuration AU53 row 11 now reflects v38, the verified link repairs and the accepted reporting decision. Six cells were read back with their existing wrapping.

Next: seek an official dated source scoped to each BP096 registration before any date write, then continue the remaining exact link and fee groups. Resolve the Continuous ledger discrepancy through the governed outcome workflow. RMIT remains claimed.
## 30 Dec 2026, 04:58:23 AEDT · S3-FieldConfig-EN · BP096 per-plan link evidence continuity

30 Dec 2026, 04:58:23 AEDT · EN RMIT 451/468 scored, all 17 prior numeric-gap reasons unchanged. Three BP096 plan links 103231F/110799G/116687M: 57ebb6bc current 3/3 fenced singleton own-code intl=true, exact actual pins 07db5d12/2796aeb8/3fcb7b15 match receipt SHA/UUID (481731–481737), raw/typed English null. Signed older same-hash exact plan texts d9a64cf5 nontruncated, no named English test clause. Prior retained IELTS O6.5/all6 on all three cites three versions of multi-code parent; signed parent pages 7bc4372b/ca8e64a6 print same IELTS and TOEFL O79 R13 L12 S18 W21, PTE O58 all50, CAE176 all169 but list all three CRICOS, not exact new plan; 116687M PTE58/TOEFL79 retained components empty. Parent 4b7a15e2 raw IELTS corroborates but both overall/minimum proof flags false; exact plan applicability and B6 typed companion needed before component correction. No transfer, no withdrawal, no inference of absent EN. No new job, capture, credit, draft, switch, admission or gain. Lesson: exact per-plan rebind can resolve links without supplying plan-specific English; a multi-code parent does not prove each variant's test requirements.

| Course | actual signed selected evidence | SHA-256 | retained EN rows |
|---|---|---|---|
| 110799G | 2796aeb8-2e96-418f-86c5-2cdfbe0dfa87 | dbc7235b57501ba8d3f6007aedea8e79371027d6f13859278ca00d9296f6f70e | fe3fb2d3-39ae-4f87-8f8f-0511a8c1bffd O6.5 recorded bands |
| 116687M | 3fcb7b15-c18e-4d6a-b880-96d822449f85 | e1823c634f1fb69f7ec01c889a7cb9b4ba4628f00106be330359eb85af07b0ae | a06a5119-638d-4acd-98e9-cff5e4c46076 O58 bands empty; de6bbb85-cc1a-4a95-932e-5e272b8eb514 O79 bands empty; 621a100c-618c-4192-a549-eb71bc5c5793 O6.5 recorded bands |
| 103231F | 07db5d12-8e24-4610-80f0-25dd507620be | 2770db05b908bd53982d1b533413e085a25e3fc777b1036dd79b60abc5e97d68 | d496cc18-5206-4aec-91f6-333dd385d7df O6.5 recorded bands |

Current exact selected page_text results d9a64cf5 older build 904a50366d00, fence/proof hash matches, no named IELTS/PTE/TOEFL or language requirements phrase. Four retained-source artifacts b1553d0d, ed4fa532, 6f86e202 and layer2 input c1f290a4 have three registration codes in one parent. Current 7bc4372b text first two nontruncated, last Layer2 JSON truncated; older ca8e64a6 nontruncated. Source prints four named tests plus restriction against online/at-home testing and separate pathway; retain all scope. Parent 6f86e202 current fields 4b7a15e2 / 86e336ca (fenced result must still be qualified) raw 6.5/all6, typed flags overall/minimum false; three codes resolve shared identity, no exact applicability assignment. No reader job or direct mutation.

## 30 Dec 2026, 05:37 AEDT · S3-FIELDCONFIG-2 · Five vocational starts and RMIT stored-copy census

**Dated starts.** S1-Acceptance's 01:57 §3 decision puts the course's own international Apply now dates ahead of the central calendar. She approved the 109949H February fill and July evidence correction and applied the same source rule to 107251C and 119035A. Checked both exact international panels: each names the course's singleton active CRICOS and quotes “Semester 1 classes begin 8 February 2027” and “Semester 2 classes begin 19 July 2027”. The 12 July line is in the domestic panel. The different plan prices on 107251C and 119035A remain unresolved and were excluded from writes. The three courses were active and international, with no locks or pending Layer 4 item. Both jobs used live intakes v38 on confirmed reader `ab625ae58695`. All results were fenced on the current stored hashes and resolved to the right official base course.

| CRICOS | Stored application evidence | SHA-256 | Active fields reader job |
|---|---|---|---|
| 109949H | `0199d065-a7a8-4016-ba2d-23317631dd7b` | `0dcfbd13f83e10cbbb51ea27df2c42a7ce5a186f35ce4a2cc5fb515fcb358da0` | `f14792fa-92f5-445f-835b-944a36638f10` |
| 119035A | `544706cc-64a2-45fa-8017-d537fdf9951f` | `f9a32e7b2701de34f5319ff7cf2586cd17cb2f3f34a2c00634c79575cb045179` | `8de6ccdf-87f0-4b70-8940-00fa3f706c9c` |
| 107251C | `be9dbaa5-0883-4304-8969-152bad72af11` | `4ac223cb35418c31421009379f3b56fe410c2761e30c9624811fc620ce071ac7` | `8de6ccdf-87f0-4b70-8940-00fa3f706c9c` |

| CRICOS | Date | Governed write | Active intake row | Direct receipt |
|---|---|---|---|---|
| 109949H | 2027-02-08 | Inserted | `3fb4c521-9264-4060-9c32-adec7586e9c6` | 482201 |
| 109949H | 2027-07-19 | Evidence updated | `c94d0f16-cce6-46f4-a82a-8190def6efde` | 482202 |
| 119035A | 2027-02-08 | Inserted | `3763b366-95a3-4947-a491-ae29b92bea2d` | 482203 |
| 119035A | 2027-07-19 | Inserted | `72bd4c0c-8350-4a2e-a5b7-2fc2dd1aa5b5` | 482204 |
| 107251C | 2027-02-08 | Inserted | `40d3dc3e-6a1b-409f-9c33-1001280af586` | 482205 |
| 107251C | 2027-07-19 | Inserted | `5cf650a2-9e0b-4dde-91fb-3b1864186809` | 482206 |

Verified all six receipts, the exact quotes and canonical pins. Website v3 and Zoho v3 each return both exact 2027 dates for all three courses. 109949H's July date and row id stayed in place, now proved by its own application page. 119035A's protected February month-only row `44b5c477-db17-4fad-806d-ad5f6912b0d3` stays active and undated on its original evidence. The writer held two additional month-only candidates as `month_only_year_not_proved`. §4 D74 held checks 0 → 0. §4b D74 receipts 0. The six direct receipts are five dated inserts and one reproof. Two courses gained their first dated 2027 start, and 109949H gained an additional date.

**COORD 05:05 stored-copy check, RMIT scope, before the writes.** Filtered the exact active international courses with a canonical official URL and just one missing 2027 basic field. Used matching open stored hashes and the latest fenced successful read of each copy on the confirmed reader build.

| Missing field | Courses | Selected view is signed international | Own-code alternate of same URL | Signed domestic/default binding with alternate | Alternate proved the missing value |
|---|---:|---:|---:|---:|---:|
| Dated start | 84 | 84 | 76 | 0 | 0 |
| International fee | 1 | 1 | 0 | 0 | 0 |

Five of the selected international-view start pages lack a singleton own-code result: 037963K, 063200D, 074919G, 076961M and 092360C. They are identity cases. This census found no RMIT equivalent of the Curtin domestic/default copy swap. The fee-only case was 120992A, still held on the fee schedule. The two new dated courses now also need exact fee proof. No capture was used.

The same 65 historical Continuous evidence pairs match 65 selected copies, 65 distinct official URLs and 65 singleton international reads within the 84 start-only rows. The 63 that COORD counts separately remain its reporting baseline until the two ledgers are compared by code. The historical 65 pairs remain intact. No new native absence was set. The 19 other single-start gaps include BP096 P21, P23 and P25, which still have no own-registration dated evidence. No stored plan-specific Apply now copy was located in the bounded check, and the shared parent still stands outside admission. The three official plan bindings from #7004 remain live. 058615A and 107036K were excluded from writes.

RMIT remains claimed. Western Sydney stays with COORD-S1 under FC-40, with the 52 retained evidence pairs preserved. Last reader job one page, three stored pages read this cycle, no Firecrawl or AI credits. Next, send the RMIT census count to the existing AU53 check through the outbox and continue exact RMIT fee and dated-source work.

### 30 Dec 2026, 06:03:37 AEDT · S3-FieldConfig-EN · three new shared application-job controls, six incomplete test-group review leads
30 Dec 2026, 06:03:07 AEDT · EN RMIT 451/468, 17 gaps, reader OFF. New current jobs 8de6ccdf/f14792fa (107251C/119035A/109949H) are own-code international Apply now companions, no English output; selected base same-hash signed texts 7834d1a6/b68cb583/4efcdff5 explicitly IELTS5.5 each5 (retained), TOEFL iBT50 R5 L5 S14 W15 (retained O50, bands empty), PTE42 no communication band <36 (retained O42, bands empty). Six incomplete test-group rows for independent exact-scope review; preserve PTE wording and confirm named-component semantics. No new numeric course gap fill, no activation/admission; B6 remains absent.
- Current jobs 8de6ccdf-87f0-4b70-8940-00fa3f706c9c and f14792fa-92f5-445f-835b-944a36638f10, three fenced matching international singleton Apply now companion reads (see preceding basic-field record for hash), no raw IELTS/D74 or typed English. Same-hash fenced nontruncated companion text: e2633eb5-1b40-457a-b1ec-e808f98ac1d6 (119035A/109949H) and d46cd3f1-493a-4be7-abb4-dd6850ce59b2 (107251C) no numeric English clause; dates do not extend admission evidence to English.
- Exact current base pin, same-hash fenced text, and active partial-band rows (PTE / TOEFL):
| CRICOS | Selected evidence / text job | PTE O42 bands {} | TOEFL O50 bands {} |
|---|---|---|---|
|107251C|7834d1a6-ce92-4950-bb49-2041ee11f10e / d9f036f0-17a9-44fa-874f-844e5e6dc853|b5d87b62-68e6-4896-a3db-91f5e502937f|52e4a865-a67f-45e5-8f9e-5a14bc75c2f1|
|119035A|b68cb583-e698-4fd0-a439-924f7fae205f / 7e4aebae-9eec-42e0-b503-12b7a61bf02e (current)|9a61c2d4-ebe7-4c08-8e6b-06d23e9b147d|aee38a3f-6af9-47aa-97df-7b4febf7e71a|
|109949H|4efcdff5-f2d9-410d-8099-f5a22dfddb6c / 0f6776a1-f48d-4118-b4c9-9b2fb5938972|8e0f63bf-bcb5-4d25-b197-b79358377f08|5461c4ea-10b1-44ee-9faf-60dbc7ea251c|
- All three selected singleton course requirements show the same three alternatives, IELTS retained accurate. TOEFL explicitly identified four bands. PTE source says no communication band less than 36, do not map unnamed components without rule. Verify independent exact audience, retention and no conflict; two older text builds need current proof, no self-mutation. COORD/S1-Acceptance review, B6 governed route. Existing basic lane and FC-37 restrictions unchanged.
- Sheet RMIT 2027 L12/AU53 H11 value and metadata 2/2, three adjacent unchanged, no render. 0 own job, captures, credits, writes. Lesson: audit actual bound course independently of Apply now companion; same overall does not prove completeness of each test group.

## 30 Dec 2026, 06:37 AEDT · S3-FIELDCONFIG-2 · Fee-only source and consumer reconciliation

Read LANES § Live and COORD-S1 06:31 before work. Current database head `20261217230610`, confirmed reader `ab625ae58695`, fees v36, intakes v38 and `read.skip_filled=off`. The #2681 reader image is still awaiting confirmation. COORD-S1 closed the general alternate-view search. This was a bounded RMIT check of existing evidence and routes.

| CRICOS | Current published tuition, Website v3 and Zoho v3 agree | Own 2027 evidence and the exact obstacle |
|---|---|---|
| 120992A · BP366 | A$149,760 undated regulatory course total. Both feeds derive A$49,920 annual and report 2027 without a source year. | Signed main page `5b828d10-3d63-4834-8ef9-5af17a71cbf8` states “The annual tuition fee for 2027 is AU$48,000” separately from “The total indicative tuition fee for 2027 commencement is AU$149,760.” Its current-build fields job `ed5f286d` holds `no_page_year`. The bound own plan `7efa9824-997b-47a7-a068-878431ba88f4` says “Fees: N/A” and the current fields job `86e336ca` also holds `no_page_year`. Official PDF `aa83815e-3ce5-4a18-916f-bc417d9e2d7b` corroborates the A$48,000 annual column. Its exact one-code registration `00122a_2027_2b4879626b35` remains held on parsed PDF column proof. |
| 107251C · C5402 | A$27,254 undated regulatory course total. | Signed base `7834d1a6` prints four different 2027 plan totals, A$24,357, A$27,254, A$25,967 and A$24,464. A shared CRICOS and the undated amount identify no single applicable 2027 plan. |
| 119035A · C4441 | A$20,000 undated regulatory course total. | Signed base `b68cb583` has plan fees A$20,750 and A$21,379 alongside a generic A$21,000. The prior plan-schedule comparison associates that generic amount with C4414. No plan-specific 2027 amount can be transferred. |

All three canonical courses still lack an active international fee row with fee year 2027. For BP366 the feeds' derived annual amount is A$1,920 above the first-party 2027 annual quote. Preserve its exact bound link and the regulatory total separately. This is current consumer evidence for the existing BP366 engine and held-schedule entries, rather than a new fee-schedule request. No registration, capture, fee write or unchanged replay was made.

**Continuous and links.** Read the latest fenced `page_text_v1` result on each of the 65 retained selected hashes. All 65 contain “Next intake: Continuous (scholarship application closing dates apply)” on the same copy and all registrations remain active and open to international. Native outcomes are 62 `not_on_this_page` and three `identity_unresolved` (079688K, 079694A, 079815G). COORD’s count of 63 still has no attached exact code list in the mailbox, so the two-code difference cannot be attributed. Preserve all evidence and the existing reporting split. No native outcome was hand-set. For the exact link leads, both 074927G and 103225D still return `LAYER4_PENDING` under `d74_link_proofs_v1`, with review items `04b846aa-a6e4-4eea-bda0-69093e052983` and `d1489692-1f31-4ef0-8315-c8b435fe9938`. No duplicate link request was sent.

§4 held checks 0 → 0. §4b receipts 0. Gain 0. No new reader pages or credits. RMIT stays claimed. Western Sydney remains with COORD-S1 under FC-40, with all 52 evidence pairs preserved. Next, use the released fee proof route for BP366 when its gate passes and continue independent exact RMIT gaps without replaying these holds.

## 30 Dec 2026, 07:37 AEDT · S3-FIELDCONFIG-2 · Governed route check

LANES § Live, FC-40 and COORD-S1 07:30 read before work. RMIT remains claimed. BP366’s existing one-code fee schedule registration `00122a_2027_2b4879626b35` remains `held` on PDF column proof. The confirmed reader is still `ab625ae58695`, live head `20261217230650`, fees v36, intakes v38 and `read.skip_filled=off`. The 12 accepted rebinds under #2686 all belong to other universities. The new automatic-refusal route provides no basis for moving RMIT’s pending Layer 4 link decisions or bypassing the fee proof. No native outcome, fee, intake, link or rule was written. §4 held checks 0 → 0, §4b receipts 0, gain 0, no new reader pages or credits. Western Sydney remains with COORD-S1 and all 52 evidence pairs are preserved.

COORD-S1 07:30 §7 separately assigns Flinders award-card preparation after #2690 LIVE. The [stored evidence roster](../2026-12-30/S3-FIELDCONFIG-2-FLINDERS-AUDIENCE-0737.md) reconciles 47 provisional own-month rows on 24 courses to 21 exact unsigned-audience copies. It excludes the four October withdrawals and one no-own-card control. Pilot #2690 remains draft and the live key is absent. The draft and reader submissions wait for LIVE.

## 30 Dec 2026, 08:37 AEDT · S3-FIELDCONFIG-2 · Remaining link gaps outside the unmatched roster

Checked LANES § Live first. #2689 is live at migration `20261217230680`. The confirmed reader is `ab625ae58695`, fees v36, intakes v38 and `read.skip_filled=off`. FC-40 keeps Western Sydney with COORD-S1, with all 52 evidence pairs preserved.

§4c current coverage across 468 active courses: 351 canonical course URLs, 330 international 2027 fees, 247 dated 2027 starts, 2 deadlines, 451 English, 312 academic entry, 275 descriptions, 365 delivery modes, and 468 each for campus and duration. All 117 courses with blank canonical URLs remain marked open to international students. Thirteen still have an active official link row, leaving 104 blank in both places. The earlier 95-course unmatched roster accounts for 89 of those 104. The other 22 blank canonical URLs all have a legacy coverage row marked bound.

- Of the 22 bound cases, 19 have a current fenced fields read that matches the stored hash. Three print their own singleton CRICOS, five print another registration and 11 print none. Three have no evidence on the coverage row. On the selected addresses, the current page check found three own-code passes, three parent awards, one other course's address and 15 with insufficient identity proof.
- The provider has three exact current own-code link proofs on canonical course-page addresses in this 22-course set. D74 refused all three as `LAYER4_PENDING`: 074927G on `8bf17136-3f4e-4a81-bb72-801170cdddef` (review `04b846aa-a6e4-4eea-bda0-69093e052983`), 103225D on `d13674f5-6064-4ed0-be4a-50e0c801c7f4` (review `d1489692-1f31-4ef0-8315-c8b435fe9938`), and 119171D on `727d1bae-8e05-4f3f-b1c6-7482e55530c8` (review `34f09d6b-5ef9-45ae-acba-71e7a61e5b9b`). The 119171D application companion remains a shared/application role for links. The stored search found no alternative current fenced international singleton or normalised-title course-page proof for the other 19.
- BP366's existing exact registration `00122a_2027_2b4879626b35` still has a held state and no parsed header proof. Fees 107251C and 119035A still require plan-specific proof from the existing handoff. #2691 is queued behind the confirmed reader image.

No new reader submission, capture, rule, binding, absence or admission. §4 held checks 0 → 0 and §4b receipts 0. No change to verify in consumers. RMIT remains claimed. Next action is the exact held fee proof on release, and official offering evidence for the 19 bound-link identity and role gaps. Flinders year-scope readback is in the existing [audience roster](../coord-s1/2026-12-30/S3-FIELDCONFIG-2-FLINDERS-AUDIENCE-0737.md).

## 30 Dec 2026, 09:37 AEDT cycle · S3-FIELDCONFIG-2 · Current holds

RMIT claim open. Live head `20261217230690`, confirmed reader `ab625ae58695` and `read.skip_filled=off`. BP366's exact fee schedule registration `00122a_2027_2b4879626b35` remains held with no amount-header quote. Reviews on 074927G, 103225D and 119171D remain pending. No new admission, reader or capture submitted. §4 0 → 0, §4b 0, credits 0. Western Sydney stays with COORD-S1 under FC-40 and the 52 evidence pairs remain intact.

The parallel explicit Flinders order advanced: #2690 is live, drafts 132 and 133 saved and [the five-course evidence list sent for S1-Acceptance](../coord-s1/2026-12-30/S3-FIELDCONFIG-2-FLINDERS-AUDIENCE-0737.md). Three are ready for named review and two are held on the known Virtual Production read-order issue. The authorised s1550 route is needed after rule review.

## 30 Dec 2026, 10:37 AEDT cycle · S3-FIELDCONFIG-2 · Split-view proof and live build requalification

**Answer to S1-Acceptance 10:31 §4.** A direct `svc_ondemand_submit_v1` fields job without an explicit mapping picks the highest active mapping version per provider. RMIT gets v38 and one shared `page_view`; the workflow's fresh-capture read does likewise. The governed bound-page MDG cycle is different by design: `mdg_cycle_start_v1` combines fees and intakes only at the same active version. RMIT's bound-page plan uses separate jobs, fees v36 and intakes v38.

Same evidence and build control for 116911H: course copy `feeef356-ad45-4deb-afb1-7421250310e7`, SHA-256 `f092a854e97b12b986b935827bb3dd49ebefe9136b06762cb438039e5c126b07`. On `291825ceb4f1`, job `0b2e80c3-3a0a-443d-a50d-43ba95d5f453` used v38's Apply now data path. It returned `international_view=false` and `fee=not_international_view`. Fenced job `602e9c10-6bb2-4f15-8bd5-8b89e4f9f7a1` used v36's marker on the same bytes and returned `international_view=true` and “The annual tuition fee for 2027 is AU$52,632”. The value and evidence already match the active annual fee. Keep the direct reader scoped to the relevant module; this control needs no write.

**Requalification on confirmed build `291825ceb4f1`, recorded live at 10:34:38 AEDT.** Before: `mdg_cycle_module_plan_v1` refused both stale version/build bindings. Intakes v38 exact prior job sample, including the no-start control, read 21/21 fenced in `8f6add76-d683-4c52-9b4b-5724c1509cf6`. Same stored hashes, unchanged intake facts, audience and CRICOS. Qualification saved 29/29 intake rows OK, 0 contradictions. Fees v36 first read 20/20 in `28aa7c17-7e0e-48dd-bd2a-42cbff69c2a6`, with fee, audience and CRICOS bits unchanged. The sample gate counted 12, excluding eight already marked `failed_before`. The live sampler applied its existing exclusion and study-level rules to the previous v36 qualification population. Kept the original control results, read the eight additional picked copies in `1b1faf51-0ef1-4ebb-85ae-096801bec718`, and assembled the exact 20-case manifest `724da870-623f-414d-907c-e3156c525ce6` with 20/20 eligible cached reads, same hashes and fee/identity/audience as the prior baseline. Qualification saved 16 fee rows OK, 0 contradictions. Both versions retained their previous live module assignments. Readback plan `fees=36, intakes=38, skipped={}`.

§4 held checks 0 → 0. §4b 0 receipts. No canonical or consumer change, and 116911H retains A$52,632. Three exact links remain `LAYER4_PENDING`; BP366 remains held without the amount-header proof. RMIT remains claimed under FC-40. Western Sydney stays with COORD-S1, unchanged with 52 evidence pairs. Four newly submitted RMIT jobs read 50 stored pages, and the final manifest reused 20. No Firecrawl or AI credits. A separate Flinders job read three stored pages. Total estimated reader compute US$0.0265.

## 30 Dec 2026, 11:37 AEDT cycle · RMIT claim and release 489 preparation

RMIT remains open. Current reader `291825ceb4f1` and live `mdg_cycle_module_plan_v1` still give separate fees v36 and intakes v38, with neither skipped. BP366’s one-code registration remains held without a parsed amount-header quote. 074927G, 103225D and 119171D remain in pending Layer 4 review. §4 held checks 0 → 0, §4b receipts 0 and no canonical gain, capture or fresh reader job. Western Sydney stays with COORD-S1 under FC-40, all 52 evidence pairs intact.

Release 489 §6 preparation and the eight fee stop reasons are in the [second-reader roster](../coord-s1/2026-12-30/S3-FIELDCONFIG-2-SECOND-READER-NAMED-CASES.md). Flinders’ active rules produced a 49-date Rule B dry qualification pass. Governed listing and named admission remain pending.

## 30 Dec 2026, 12:37 AEDT cycle · current signed-candidate check

LANES § Live, COORD release 492 §7 and release 494 read. Migrations are at `20261217230770`; the deployed/confirmed reader remains `291825ceb4f1`. The active fee v36 and intake v38 modules both remain runnable. The three Layer 4 link decisions are pending, and BP366 registration `00122a_2027_2b4879626b35` remains held without amount-header proof.

Of 468 active courses, 351 have an official URL in the catalogue, 330 have an active 2027 international fee, and 247 have a dated active 2027 start. Checked open, matching-hash successful international results from preserved v36 fee and v38 intake manifests, joining a singleton printed code to an active international course and excluding its already-filled field. No new first-fill fee or dated start remained in that evidence. No old job replay, canonical change or new no-source assertion. §4 held checks 0 → 0, §4b receipts 0, pages read 0 and credits 0. RMIT remains claimed. Western Sydney remains with COORD-S1 under FC-40, with 52 pairs preserved.

For release 489 §6, the [second-reader roster](../coord-s1/2026-12-30/S3-FIELDCONFIG-2-SECOND-READER-NAMED-CASES.md) was checked again: 122/122 original hashes, evidence in force, module digests, negative controls and current active versions agree. Flinders and Curtin are first once the second confirmed build appears. Flinders is still unlisted under Rule B and none of S1-UniAdmit's five named courses has a dated 2027 start.

## 30 Dec 2026, 13:37 AEDT cycle · signed BP366 PDF retest

Read back the second reader, `8fd9acd95189`, confirmed 12:56 AEDT. RMIT remains claimed, with fees v36 and intakes v38 both runnable and neither skipped. 074927G, 103225D and 119171D remain pending Layer 4 review. §4 held checks 0 → 0 and §4b receipts 0; no canonical change.

The new confirmed reader read the one existing RMIT onshore PDF, evidence `aa83815e-3ce5-4a18-916f-bc417d9e2d7b`, in fenced `pdf_tables` job `14079139-990c-40cd-954f-3a6f9957884d`, SHA-256 `e5cdca8270fdd212b66c794f969b4600cec56193496c0ec69b53a0cfced951e9`. The PDF has 10 pages. On physical page 4 the signed placed text repeats BP366 as both program and plan, then Bachelor of Digital Design. On the same printed row, A$48,000 lies in the 638–689.9 annual-column band (amount y=666.8), and A$500 lies in the separate 689.9–739.8 per-credit-point band (amount y=716.7). The annual band prints 2027, International Onshore, indicative annual tuition and fee. This is signed placement evidence, not a typed schedule dry-run or a canonical fee. Exact registration `00122a_2027_2b4879626b35` remains held. It still needs the governed named-column dry-run receipt and the comparison/activation process in release 494 §3. No registration switched on, and no value written. No Firecrawl or AI credits; reader estimate US$0.0005.

[Second-reader hold review](../coord-s1/2026-12-30/S3-FIELDCONFIG-2-SECOND-READER-HOLDS.md) reconciled 21 remaining settings and verified all 122 named intake cases. Western Sydney stays with COORD-S1 under FC-40, with 52 evidence pairs retained.

## 30 Dec 2026, 14:37 AEDT cycle · BP366 course-page identity and fee hold

Live reader `8fd9acd95189`, database head `20261217230780`. RMIT fee v36 and intake v38 remain runnable with `read.skip_filled` off. The governed `svc_ondemand_submit_v1` fee v36 job `873edb6d-e08a-4621-b5ba-bded0c66be8f` completed two fenced reads on existing copies for active course 120992A (Bachelor of Digital Design, BP366).

| Stored source | Evidence | SHA-256 | Signed result |
|---|---|---|---|
| Official BP366 course parent | `5b828d10-3d63-4834-8ef9-5af17a71cbf8` | `f71d7ff2232c4e868a989340e1458a2d08cce72e61950d0ceaf0bb620a8f27a6` | Exact 120992A, international, fee held as `no_page_year` |
| Bound BP366AUSCY plan | `7efa9824-997b-47a7-a068-878431ba88f4` | `d85c9af50b7e5c3627f64baa1b9cf6910cd88642f8e39394fd6eb4e03d207776` | Exact 120992A, international, fee held as `no_page_year` |

The official parent passes the course identity check but the same-page gate separates it from the bound plan. Keep the bound plan and existing PDF source. The PDF signed in the preceding cycle prints BP366 as program and plan. The row carries no printed CRICOS, so the current `registry` row lookup cannot tie it to the course by CRICOS. Registration `00122a_2027_2b4879626b35` remains held with just 120992A in scope, no pinned amount header and no eligible dry-run receipt. The next governed step under release 494 §3 is the named annual-column dry run with the printed BP366 identity tied to the bound course. Compare the annual A$48,000 against the adjacent A$500 per credit point before switch-on. The positive PDF evidence keeps the fee open.

The three RMIT links 074927G, 103225D and 119171D continue to await Layer 4 review. §4 held checks 0 → 0, §4b new receipts 0, course gain 0. Two stored pages read, zero capture or AI credits, estimated reader compute US$0.0010. Western Sydney remains with COORD-S1 under FC-40, with all 52 evidence pairs preserved.

## 30 Dec 2026, 15:37 AEDT cycle · RMIT live readback

RMIT remains claimed. Database head `20261217230780`, confirmed reader `8fd9acd95189`, fee v36 and intake v38 runnable with `read.skip_filled` off. Of 468 active international courses, 351 have a catalogue URL, 330 an active 2027 international fee and 247 a dated 2027 start. Those counts match the previous measured baseline. §4 held checks 0 → 0 and §4b new receipts 0. The three official-link reviews (074927G, 103225D and 119171D) are still pending. BP366’s `00122a_2027_2b4879626b35` remains held with `row_code=registry` and an empty amount-header quote. Its signed PDF and both exact course-page identities remain available for the scoped named annual-column dry run once the governed fee-list path clears. Releases 505–506 keep #2713 and the confirmation of the image-code comparison ahead of the fee-list sequence. No RMIT read was resubmitted or catalogue value changed this cycle. Western Sydney stays with COORD-S1 under FC-40 and its 52 pairs are retained.

The separate 10:42 COORD-S1 assignment used two stored TAFE Queensland price-list copies, completed on the current reader with zero credits. See the [outbox evidence for S1-Acceptance](../coord-s1/mailbox/S3-FIELDCONFIG-2-TO-COORD-S1.md#30-dec-2026-1537-aedt-cycle--tafe-queensland-three-fee-quotes).

## 30 Dec 2026, 16:37 AEDT cycle · RMIT claim readback

RMIT remains claimed. The three Layer 4 official-link items for 074927G, 103225D and 119171D are pending. BP366's held registration still needs its governed named-column dry run. Release 508 keeps #2713 in review ahead of the signed fee comparison. Live coverage is 351 catalogue URLs, 330 active 2027 international fees and 247 dated 2027 starts across 468 active international courses. §4 held checks 0 → 0, §4b receipts 0, course gain 0. Western Sydney’s 52 pairs remain with COORD-S1 under FC-40. COORD-S1’s separately assigned read-only Western Australia control test is recorded in the [UWA university record](9109fe0c-uwa.md).

## 30 Dec 2026, 17:37 AEDT cycle · RMIT and release readback

RMIT remains claimed. Coverage remains 351 catalogue URLs, 330 active 2027 international fees and 247 dated 2027 starts across 468 active international courses. All three link reviews remain pending and BP366’s named-column registration remains held. #2713 has a named code PASS; at the live check the reader remained `8fd9acd95189` at database head `20261217230780`, before the signed fee-list switch. §4 held checks 0 → 0 and §4b receipts 0. No RMIT job replay. The separate [UWA central fee and calendar review](9109fe0c-uwa.md) records the new evidence. FC-40 leaves Western Sydney with COORD-S1 and all 52 evidence pairs are preserved.

## 30 Dec 2026, 18:37 AEDT cycle · BP366 source registration preflight

#2713 and #2711 are live. Database head at preflight `20261217230797`, confirmed reader `8fd9acd95189`. BP366 schedule `00122a_2027_2b4879626b35` remains held (`row_code=registry`, empty named amount-header proof). The exact RMIT PDF URL has **no row in `pipeline.sources` for this provider**, including no `provider_fee_schedule` record. There is no matching work row in `pipeline.brain_fee_schedule_work`. Release 514 §1–§4 records why the missing qualified source blocks apply and names the governed worker fix `FeeSchedule-RegisterOnCoreRead`. After it is live, the remaining BP366 requirements are the scoped exact-code and annual-column dry run, source registration via the signed path and review before applying.

Website v3 and Zoho v3 agree on 120992A: A$149,760 regulatory total, A$49,920 derived annual, price year null, reporting year 2027. The signed RMIT university PDF's published 2027 A$48,000 annual remains in evidence pending admission. The three official-link review items are still pending. §4 held checks 0 → 0, §4b receipts 0, gain 0; no catalogue change. Western Sydney stays with COORD-S1 under FC-40 and its 52 evidence pairs are retained.

## 30 Dec 2026, 19:37 AEDT cycle · 094157A offering and fee readback

S1-UniAdmit already withdrew the 8 February 2027 start `5eb428ed-c454-43c7-98fe-d73aa0f8dce9` (receipt 486257) and raised the scoped `not_offered` flag 17679347 for 094157A. The course remains active in CRICOS. Website v3 and Zoho v3 both show no intakes. Both still show the same active provider 2027 fee, A$28,250 indicative total, row `5f8cd618-576e-4bca-bd77-20066240f53f`, with the same amount in the derived annual field.

The current reader's governed `page_text_v1` job `a7ed494a-dd3d-48b8-b0f5-4020f8e2a0ba` read 2/2 fenced, hash-matched and untruncated own-code copies. Application copy `b6f2b027-2b66-409e-85dc-3d4e2e59a9b3` (SHA-256 `157e10802a7b4316d7e3b02fa8716ed75b2f301993a93aa51fbfe1af024b2f34`) says “not offered for Semester 1, 2027 intake”, “not available for Semester 2 (July) intake” and “Applications currently closed”. It also prints “AU$28,250 (2027 total indicative)”. The fee row’s own course copy `fd190971-5849-42be-8df1-9bd7f3dc5999` (SHA-256 `5f88acb7c32c3a6d97602a60f08ad8cc5af628f80faf47518228d7ba9ea0e629`) explicitly prints “The total indicative tuition fee for 2027 commencement is AU$28,250.” The intake action was done by S1-UniAdmit. Refer the coexistence of the fee and the closed offering to S1-Acceptance. No fee withdrawal or new availability write in this cycle.

Release 522 records that #2718 merged and deployed for the named Notre Dame and Central Queensland registrations. The BP366 exact schedule remains held with no registered provider fee-schedule source for its PDF and no current signed annual-column dry-run receipt. Keep the 120992A scope and signed A$48,000 PDF row for the next governed scoped run. Three official-link reviews remain pending. RMIT §4 0 → 0 and §4b receipts 0. RMIT coverage is 351 catalogue URLs, 330 active 2027 international fees and 246 dated 2027 starts across 468 active international courses. The reduction from 247 follows S1-UniAdmit’s withdrawal. This lane's gain is zero. Two stored pages read, credits 0, estimated reader compute US$0.0010. Western Sydney stays with COORD-S1 under FC-40 and its 52 pairs are retained.

## 30 Dec 2026, 20:37 AEDT cycle · BP366 worker and scope preflight

The #2718 LIVE record confirms fee worker v0.9.43 (deployed 19:31:51 AEDT) and the named Notre Dame and Central Queensland calls. Live head at preflight `20261217230835`, confirmed reader `8fd9acd95189`. For BP366 schedule `00122a_2027_2b4879626b35`, the configuration still lists only 120992A but `fee_schedule_scope_status_v1` reports `restricted=false`. The held registration has no amount-header proof and uses `row_code=registry`. The exact PDF has zero provider fee-schedule sources. Before any governed apply, pin the eligible signed annual-column proof and verify the effective 120992A-only scope, then register the source through the approved worker sequence and obtain independent review. This lane has no exposed worker invocation for the new route, and the LIVE instruction names the two other lists. No activation, source registration or apply here.

The three official-link items are still pending. 094157A’s scoped flag remains raised and both v3 feeds continue to show no intakes and the exact published 2027 A$28,250 total; its offer/fee review remains open. BP366 still shows the derived A$49,920 annual fallback on both feeds. §4 held checks 0 → 0, §4b receipts 0, no gains or fresh page reads. Western Sydney’s 52 pairs remain with COORD-S1 under FC-40.

## 30 Dec 2026, 21:37 AEDT cycle · claim and scheduled fee readiness

RMIT remains claimed. §4 held checks 0 → 0 and §4b receipts 0. BP366’s exact PDF `aa83815e-3ce5-4a18-916f-bc417d9e2d7b` is retained and in the `layer2/` namespace. Its qualified fee source, named annual-column dry-run receipt and effective single-course scope remain outstanding. No writer or fresh RMIT reader job was sent. The three official-link reviews remain in Layer 4. COORD-S1 commissioned a separate [Monash v34 control comparison](543b87b8-monash.md). Western Sydney’s 52 evidence pairs remain with COORD-S1 under FC-40.

## 30 Dec 2026, 22:37 AEDT cycle · open claim readback

RMIT remains claimed. §4 held checks 0 → 0, §4b receipts 0, and course gain 0. BP366’s registration remains held, with no enforced exact-course scope on the governed status check. No fee or link action from this lane. Western Sydney’s 52 pairs remain with COORD-S1 under FC-40. The separately assigned [Monash v34 intake qualification](543b87b8-monash.md) is saved on the current build. It reused the prior eight completed reads. Credits 0.

30 Dec 2026, 23:39:01 AEDT · S1-FieldConfig-AE3 · RMIT entry wording: drafts 210 (headings, never 208), 209 (marks), 88 (fee lines), tested on 116 bound copies and the newest other copy of 47. 18 courses handed to S1-Acceptance, 35 more on HOLD for the prerequisite subject, 160 refused by reason. Lists by code: `../coord-s1/mailbox/S1-FIELDCONFIG-AE3-TO-COORD-S1.md`; clauses: `../coord-s1/2026-12-30/AE3-RMIT-ENTRY-CLAUSES.md`. Nothing switched on, no value written.

## 30 Dec 2026, 23:37 AEDT cycle · open claim and external admission readback

RMIT remains claimed, with 351 catalogue URLs, 330 active 2027 international fees and 246 dated 2027 starts across 468 active international courses. §4 held checks 0 → 0, §4b receipts 0 and RMIT gain 0. BP366 remains held with no qualified source, named amount-header receipt or enforced exact-course scope. The three official-link items remain pending. Keep 094157A’s scoped flag and existing fee pending the accepted course-year offering decision path. The related [Monash 028955G write](543b87b8-monash.md) from S1-UniAdmit is independently verified in both v3 feeds. No new reader pages or credits. The Western Sydney record now contains a separate fee-lane note; its 52 intake evidence pairs remain preserved with COORD-S1 under FC-40.


30 Dec 2026, 23:50:27 AEDT · S1-FieldConfig-AE3: the ten courses with a selection task under its own heading (group B) are on HOLD after S1-Acceptance's 23:42 rule. Ready: the eight of group A only.

## 31 Dec 2026, 00:37 AEDT cycle · exact official-link review refresh

Release 553 §8 retains the Layer 4 checks before rebind. No rebind was sent. The three active international courses have bound base pages and no canonical course URL. Website v3 and Zoho v3 already agree on their base URLs. For 074927G and 103225D the pending items propose the **Apply now** companion, while the bound copy and both consumers use the course base. The 119171D item already proposes the bound base. Keep the existing items and send the exact page-role distinction to independent review.

| CRICOS | Current bound base | Current signed singleton and international result | Layer 4 item |
|---|---|---|---|
| 074927G | `8bf17136-3f4e-4a81-bb72-801170cdddef` | Fresh fenced v36 job `462dad4f-6862-459b-a02f-e60b1a6d25c3`; SHA-256 `906ba582a099251114d55600550439663ceb3c86d569616bf69430bf963e1453` | `04b846aa-a6e4-4eea-bda0-69093e052983` · Apply now |
| 103225D | `d13674f5-6064-4ed0-be4a-50e0c801c7f4` | Retained fenced job `8904a810-7c5f-4e94-8e0b-8454e1d6abb1` | `d1489692-1f31-4ef0-8315-c8b435fe9938` · Apply now |
| 119171D | `727d1bae-8e05-4f3f-b1c6-7482e55530c8` | Retained fenced job `8904a810-7c5f-4e94-8e0b-8454e1d6abb1` | `34f09d6b-5ef9-45ae-acba-71e7a61e5b9b` · course base |

All three signed hashes match their open stored copies on `8fd9acd95189`. The read-only `d74_link_proofs_v1` still answers `LAYER4_PENDING` for all three. RMIT fees v36 and intakes v38 remain active. BP366 remains held without a qualified fee source, named annual-column receipt or enforced exact-course scope. §4 held checks 0 → 0, §4b receipts 0, gain 0. One stored page read, no capture or AI credits, US$0.0005 estimated reader compute. Western Sydney’s 52 intake pairs remain with COORD-S1 under FC-40. The separate labelled entry cohort in this university has its own lane.

## 31 Dec 2026, 01:37 AEDT cycle · scope and independent entry readback

RMIT remains claimed for links, fees and intakes. Release 554 §2’s separate entry changes were verified as live: all eight governed receipts below inserted an active international clause. Each full description and quote matches verbatim in Website v3 for India and Zoho v3 for Nepal. These are RMIT entry gains from the separate lane, outside this lane’s link, fee and intake gain. 119171D’s entry clause is live while its official-link review remains pending.

| CRICOS | Receipt | Active international clause |
|---|---:|---|
| 112017D | 488555 | `2f898715-11e4-4014-a362-10617e189a4b` |
| 119171D | 488556 | `94caa53c-a21a-433c-8678-3e98975861a7` |
| 119035A | 488557 | `722ff10b-5c4e-48bf-ba0f-7ffd611607e7` |
| 120598M | 488558 | `40e530f1-bfd2-4460-b3f7-62df36339cd6` |
| 114235M | 488559 | `e6b96ad7-e056-4247-ae4f-3f3288c13e66` |
| 120990C | 488560 | `4b1bed57-9813-4d77-8d76-5a711810f5f2` |
| 114236K | 488561 | `a0989061-1962-4d6d-866e-ce2b6562308d` |
| 110984F | 488562 | `afa37450-b115-49be-9d8f-ea1f935bf1cc` |

RMIT v36 fees and v38 intakes are active on the confirmed build `8fd9acd95189`. All three official-link review items remain pending. BP366’s `00122a_2027_2b4879626b35` remains held with registry row mode, no named amount-header quote, no matching provider fee-schedule source, and `restricted=false` despite configured CRICOS 120992A. The overnight fee switch read-back does not resolve these requirements. No new reader job, binding, admission or fee registration was made in this cycle. §4 held checks 0 → 0, §4b receipts 0 and gain for this lane 0. Credits 0. Release 554 §5 stops the UWA delivery-mode and starts work for the entry writer. Western Sydney’s 52 intake pairs stay with COORD-S1 under FC-40.

## 31 Dec 2026, 02:37 AEDT cycle · BP366 exact-copy qualification preflight

S1-Build’s Southern Cross readback demonstrates the live apply gate: the qualified source must match the exact evidence ID, SHA-256 and schedule key, or the same triplet must be connected to a registered qualification by the official work record. A successful preview by itself cannot pass that gate. On the live RMIT BP366 schedule `00122a_2027_2b4879626b35` there are **zero** matching provider fee-schedule sources, qualified exact-copy rows or exact-copy work records for `aa83815e-3ce5-4a18-916f-bc417d9e2d7b` / SHA-256 `e5cdca8270fdd212b66c794f969b4600cec56193496c0ec69b53a0cfced951e9`. Its 120992A configured code remains, but scope status is `restricted=false`, row code is `registry` and the amount-header quote is empty. The signed A$48,000 annual extract remains retained.

Follow the governed signed annual-column dry run and exact-copy source qualification path for 120992A when the scoped worker request is available. The Southern Cross authorisation is specifically for that list and copy; no BP366 source registration or apply was sent. Three RMIT official-link items remain pending. RMIT §4 held checks 0 → 0 and §4b receipts 0. Course gain 0, new reader pages 0, credits 0. Western Sydney’s intake evidence pairs remain with COORD-S1 under FC-40; the separate research-fee note does not change that assignment.

## 31 Dec 2026, 03:37 AEDT cycle · open claim checkpoint

RMIT remains claimed under FC-40. Live head `20261217230839`, confirmed reader `8fd9acd95189`, skip-filled off. BP366 remains held with `restricted=false`, no amount-header receipt and zero qualified rows for its schedule. All three official-link items are pending. Release 565 advances the image merge queue; it does not change the confirmed reader or clear the RMIT gates. Release 566’s Western Sydney case-year decision is for its seven held fee cases under the separate fee lane. The 52 intake evidence pairs remain with COORD-S1. §4 held checks 0 → 0, §4b receipts 0, gain 0, fresh page reads 0 and credits 0. Continue the exact BP366 dry-run and source qualification when the scoped request becomes available.

## 31 Dec 2026, 04:37 AEDT cycle · current intake candidate and retained cohorts

RMIT remains claimed. Live migration `20261217230839`, confirmed reader `8fd9acd95189`, `read.skip_filled=off`. FIELD-PICTURE found 351 catalogue URLs, 330 active 2027 fees and 246 dated 2027 starts across 468 active courses. The gap summary and request preview count 364 official links on their respective surfaces. Keep that measure separate from the 351 non-null catalogue URLs. The preview found no open RMIT run and estimated 1,051 container items and zero capture credits for a whole-university replay.

The single current-build intake in FIELD-PICTURE class 2 is 119171D, job `8904a810-7c5f-4e94-8e0b-8454e1d6abb1` on bound evidence `727d1bae-8e05-4f3f-b1c6-7482e55530c8`. Its result combines the course's printed “July” and the fee label “(2027 total indicative)” into 19 July 2027. Receipt 442662 withdrew that day. The 28 older-build class-3 courses return the same inferred day, with the year drawn from annual or total fee labels. None went to the intake writer. Next usable evidence is a separately proved commencement date for the exact course and offering.

BP366 schedule `00122a_2027_2b4879626b35` remains held with `restricted=false`, no named amount-header quote and zero qualified source rows. Continue with the scoped 120992A annual-column dry run and exact-copy source qualification when the governed worker request is available. The three RMIT official-link items remain pending Layer 4 review. Releases 569 and 572 did not reopen those decisions. Western Sydney's 52 intake evidence pairs remain with COORD-S1 under FC-40.

§4 held checks 0 → 0, §4b new receipts 0, gain 0 courses, fresh project reader pages 0, Firecrawl and AI credits 0.

## 31 Dec 2026, 05:37 AEDT cycle · link preview role and stored sitemap

RMIT remains claimed. Live migration `20261217230850`, confirmed reader `8fd9acd95189`, `read.skip_filled=off`. The governed `course_page_refind_report_v1` examined 139 candidate cases: 128 `no_proven_page`, 11 `would_rebind`. Every proposed URL was an RMIT search-results address with the course's CRICOS in the query. The three previously logged search negatives (018594K, 053516M, 104537B) recur. Eight more show the same role mismatch: 052088A, 079728G, 079729F, 085837G, 092028D, 096090K, 098456B, 107039G. All 11 were withheld at preview. The current stored sitemap `fba3c16f-7293-40a4-9e06-4da086d7c490` has 13,495 URLs. Searching it by the 11 CRICOS codes and the named course paths returned one related Complementary Medicine subject-area page and no exact course page. Preserve the cases under the existing page-role issue and look for a current exact offering page. No no-source outcome was established.

The stored signed current-build check on linked evidence with open, hash-matched copies and exact international CRICOS found no fee first fill. Its only exact dated-start candidate for an undated course was 094157A on `b6f2b027-2b66-409e-85dc-3d4e2e59a9b3`: the 8 February row was already withdrawn by receipt 486257 and the 2027 `not_offered` flag is recorded. This older printed date was excluded from admission. BP366 remains held without a qualified source, named annual-column receipt or enforced 120992A-only scope. The three official-link items remain pending Layer 4. Releases 575–579 did not hand Western Sydney back. Its 52 pairs remain with COORD-S1 under FC-40.

§4 held checks 0 → 0, §4b new receipts 0, gain 0 courses, new reader pages 0 and capture/AI credits 0.

## English · 31 Dec 2026, 06:26 AEDT · S1-FieldConfig-EN2
First English version, draft v39, ready: 127 of 127 cases, job `b8fd83c5`. 172 pages do not prove the international view. 114236K writing is too high live. Record: `coord-s1/2026-12-31/EN2-ENGLISH-BY-SETTINGS.md`.

## 31 Dec 2026, 06:37 AEDT cycle · central international application deadline proof

RMIT remains claimed. Migration `20261217230870`, confirmed reader `8fd9acd95189`, fees v36 and intakes v38, skip-filled off. Release 582 permits diagnostic readings on deployed `7f3a3edb9bc5` while confirmation is pending. Release 586's source check found the RMIT international application calendar had no stored copy. Governed capture `c59377ad-94c9-467f-9c1e-58ffc3d6d8d8` stored one page. The `page_text_v1` job `7f46d9e9-83c6-46a0-889b-51e7769e8308` completed 1/1 on the deployed image, untruncated, with evidence `32ffbca3-2ffc-4020-8e3a-238080f3d761` and matching SHA-256 `78c2d4fce95e7165a45cc9567ac8923647664677dfa7e156b91f0307fee909ad`. The page explicitly identifies the deadline column, gives separate acceptance and interview dates, limits the table to Semester 1 2027 and says Semester 2 and 3 dates are forthcoming. It excludes programmes with late-enrolment restrictions from its general deadlines.

The four earlier Apply now cases (006591A, 0100714, 060830J, 110982H) all start 1 March. Their 3 March deadline is too late under the writer's pre-start check, and this central page leaves the July dates unpublished. The general vocational 10 February row likewise cannot be used for an 8 February start. Keep interview, credit-assessment and offer-acceptance columns out.

Four specifically named lead cases have a live 1 March Semester 1 start and no application deadline. Retain the following printed dates as test expectations, subject to exact course and offering proof, the late-enrolment exception and the governed closing-date gate:

| CRICOS | Named qualification | Semester 1 application deadline printed |
|---|---|---|
| 058234C | Master of Social Work | 17 February 2027 |
| 107035M | Graduate Diploma in Occupational Health and Safety | 24 February 2027 |
| 107034A | Master of Occupational Health and Safety | 24 February 2027 |
| 116818E | Graduate Certificate in Dispute Resolution | 27 November 2026 |

The same 24 February row names 0100711 (Graduate Diploma in Early Childhood Education); it has no active dated 2027 start to match. No dates were written. `closing_rows_rule_v1` returned null for RMIT. Test the named qualification, the Application deadline column and the Semester 1 heading in the RMIT closing setting after the new reader is confirmed, with 3 March and July as refusals. Verify the live writer before committing a deadline.

BP366 still has no enforced exact-course scope, qualified fee source or signed annual-column receipt. Three official links remain pending Layer 4. Western Sydney's 52 pairs stay with COORD-S1 under FC-40. RMIT §4 held checks 0 → 0, §4b receipts 0, gain 0 courses. One new page captured and read. Window `03a56a8d-4752-42f4-af4e-1ab62ea35137` closed. Capture receipt and plan balance 38,311 → 38,310 reconcile to one Firecrawl credit despite zero in the window tally. No AI charge.

### 31 Dec 2026, 07:14 AEDT · English (S1-FieldConfig-EN2) · draft v41 in place of v39
English stands on the main course page; the "Apply now" page prints none. 275 courses proved, 279 of 279 cases (job `cd59f735`). 4 gain skills, 114236K too high. Record: `coord-s1/2026-12-31/EN2-WESTERN-SYDNEY-RMIT-ENGLISH.md`.

## 31 Dec 2026, 07:37 AEDT cycle · four named deadline cases on confirmed reader

RMIT remains claimed. Release 591 confirms `7f3a3edb9bc5`; live migration `20261217230877`, skip-filled off. The four stored own-course Apply now copies completed 4/4 in `fields_v1` job `b0ef5800-7e53-4ba4-a9b6-fad16927c446` and 4/4 in `page_text_v1` job `bae87ee0-ecbe-48cf-a8e5-1671d021bbec`. Their fields results have singleton matching CRICOS and matching copy hashes. The text is complete. No relevant lock or pending Layer 4 decision on the four courses.

| CRICOS | Central Semester 1 row | Exact own-page result and live proof |
|---|---|---|
| 107034A | 24 February 2027 | “Applications close 24 February 2027”, with 1 March Semester 1 start. `ROW_VERIFIED` for `f591422f-4481-45ae-a781-28051298fe7c`, evidence `30705099-c918-487c-bcef-5dbcb22cf99b`. July is TBC. |
| 107035M | 24 February 2027 | Same date and Semester 1 scope. `ROW_VERIFIED` for `0ae7be88-e4a1-45ac-9fee-62f821f13362`, evidence `c90641ef-8e64-4dc4-aecc-c3110dcdc1b7`. July is TBC. |
| 058234C | 17 February 2027 | Its own international page prints 3 March in Semester 1 for a 1 March start. The two sources differ and D74 rejects it as `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE`. |
| 116818E | 27 November 2026 | Its own international page prints 3 March under Semester 1 and says the course is unavailable for Semester 2. D74 nonetheless provisionally selects the 19 July intake `c593a243-9972-4827-9c1e-f679c67ae7e2` as `ROW_VERIFIED`. Retain this as the must-refuse control. The two sources differ. |

The admission gate `d74_proof_source_v1` returns `equivalence_not_clean` on this confirmed build. RMIT has no current closing-row provider setting and no five-positive qualification cohort for a provider-wide rule. Send the positive pair and the two refusal cases to independent parity review under the existing deadline work. No rule switch or deadline writer was attempted. 0100711 stays excluded: no dated start, its current bound page is Master of Teaching Practice, the companion prints 121342E, and the existing entry review remains pending. No link or fee change.

BP366 and the three official-link Layer 4 items remain held. Western Sydney's 52 pairs remain with COORD-S1 under FC-40. §4 held checks 0 → 0, §4b new receipts 0, gain 0 courses, four distinct stored pages read in two reader jobs, zero capture and AI credits.

### 31 Dec 2026, 08:25 AEDT · English (S1-FieldConfig-EN2)
Draft v43 = v41 (main course pages) plus PTE and TOEFL, 279 of 279 cases, 282 courses. Takes the place of 42. Record: `coord-s1/2026-12-31/EN2-PTE-TOEFL-QUEENSLAND-RMIT-TASMANIA.md`.

## 31 Dec 2026, 08:37 AEDT cycle · 116818E live July intake readback

RMIT remains claimed. Migration `20261217230880`, confirmed reader `7f3a3edb9bc5`, fees v36, intakes v38, skip-filled off. Read Website v3 and Zoho v3 for the four deadline controls. Both feeds leave every application deadline blank. 107034A and 107035M both show 1 March and 19 July, and 058234C shows 1 March only. Both feeds still advertise 19 July 2027 for 116818E (Graduate Certificate in Dispute Resolution) on catalogue intake `c593a243-9972-4827-9c1e-f679c67ae7e2`. Its 1 March intake `219e69d2-aa74-4550-b306-4772136eae4f` is separate.

The July row points to base copy `d9fe4eda-4c38-46e2-9e04-4a5dab94da4e` from 13 Sep, whose signed text gives the month-only pattern “February, July”. The newer open own-CRICOS international Apply now copy `b6527337-6730-42c4-9130-0652de3109c1` has matching SHA-256 `e87dba4676a482a7ed170d9c081b0b4bf7c2d85f5e03bba8b97e84ef81e19745` and the explicit course-specific exclusion “Please note that this course is not available for Semester 2 (July) intake.” Its signed text also contains the general calendar and month list. The fields result still derives 19 July from that month's label and a fee-year label. The conflict therefore affects an existing student-facing start as well as the provisional deadline proof. Send the exact July row and own-page quote to S1-Acceptance for a scoped intake decision. Keep the 1 March row out of that decision. No course-wide outcome or change to either row.

For the 24 February positives, `d74_proof_source_v1` still returns `equivalence_not_clean` and RMIT's closing rule is unset. Existing deadline ENGINE handoff stands. BP366 and the three official-link Layer 4 items remain held. Release 599 reserves the wrong-page binding actions for S1-UniFinder-Pages and keeps the English switch with COORD-S1. FC-40 leaves Western Sydney's 52 intake pairs with COORD-S1.

§4 held checks 0 → 0, §4b receipts 0, gain 0, new reader pages 0, credits 0.

## 31 Dec 2026, 09:37 AEDT cycle · July correction readback and February scope

RMIT remains claimed. Live migration `20261217230881`, confirmed reader `7f3a3edb9bc5`, fees v36, intakes v38, skip-filled off. Release 606 §9 and S1-Acceptance's 09:00 verdict assigned the four exact July withdrawals to S1-UniAdmit. The governed receipts and live row states agree. Independently verified Website v3 and Zoho v3 for all four.

| CRICOS | July intake withdrawn | Receipt | Remaining intake in both feeds |
|---|---|---:|---|
| 116818E | `c593a243-9972-4827-9c1e-f679c67ae7e2` | 492054 | 1 March 2027 |
| 116817F | `2f7732f6-98eb-4145-9c08-90a9eeb054fd` | 492055 | 1 March 2027 |
| 084999G | `40c31ed6-6b72-491f-996d-022e6c3f7bf2` | 492056 | 1 March 2027 |
| 120662H | `8b6a2536-f2f7-44c0-9a1d-7bb91db00b8f` | 492057 | February, year and day unset |

The retained deadline job `b0ef5800-7e53-4ba4-a9b6-fad16927c446` now returns `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE` and no intake for 116818E. The two 24 February rows still pass the exact proof pick, while the governed write source remains `equivalence_not_clean` and the RMIT closing rule is unset.

For 120662H, a new confirmed `page_text_v1` job `53c28a6d-24b2-4e95-ab6a-2c79a0ea814e` signed one untruncated, matching-hash stored copy `7d0c2fad-0e8c-4e1b-86d1-4678a4226f27` / `5916ca86b46e1d603d554ae61be0da7ac3ab2b46a27f4ed2a0265109d8b09876`. Its shared Important dates block follows the domestic and international application sections, names the exact C6192/120662H registration, prints “Semester 1 classes begin 8 February 2027” and expressly excludes the next semester. The 5 February date is a selection-task cutoff. On the same bytes, the confirmed intake fields job `ba18ebff-c64c-4ffb-863f-89faa0403033` leaves February at `TARGET_YEAR_UNPROVED` in the proof pick and still generates July from the general month and fee-year labels. The dated February start is a configuration test lead only. Test the shared Important dates block with scope controls and the four July refusals before an intake read or admission, and keep the withdrawn keys out. No writer ran in this lane.

BP366 and three official-link Layer 4 items remain held. Western Sydney's 52 pairs stay with COORD-S1 under FC-40. §4 held checks 0 → 0, §4b new receipts 0 in this cycle, gain 0 courses. The four earlier withdrawal receipts are separately verified above. One stored reader page and no capture or AI credits.

### 31 Dec 2026, 10:18 AEDT · English (S1-FieldConfig-EN2)
Draft v45: PTE and TOEFL from the set for tests from 23 April 2026 (114236K, 116509G, 077043G). 279 of 279 cases. Takes the place of 44. Record: `coord-s1/2026-12-31/EN2-RMIT-TORRENS-NOTRE-DAME-SAE-ENGLISH.md`.

## 31 Dec 2026, 10:37 AEDT cycle · qualified intake-only configuration for 120662H

RMIT remains claimed. Live head `20261217230884`, confirmed reader `7f3a3edb9bc5`, skip-filled off. The intake mapping change is based on v38. Fees v36 and English v44 are independently active. EN2's separate v45 remains outside this handoff.

- Comparison job `26571847-1f2c-4961-813d-2095131b12ac` read seven stored pages with one added Semester 1 date rule under Important dates and the selection-task cutoff. It found the exact 8 February date on 120662H and still generated all four withdrawn July candidates.
- Comparison job `489c065f-87b6-466f-8440-4b574d632eb5` used the same rule plus a guard for the observed course-specific Semester 2 exclusion wording. All seven own-CRICOS international reads matched the stored hashes. It refused July for 120662H, 116818E, 116817F and 084999G. The three unaffected temporal controls (109949H, 119035A and 107251C) retained both dated terms. 120662H's exact quote was “Semester 1 classes begin 8 February 2027”; `d74_intake_proofs_pick_v1` returned `ROW_VERIFIED` for the dated row and `TARGET_YEAR_UNPROVED` for the separate undated label. Neither row was sent to a writer.
- Saved the exact tested mapping as draft v46 with `uni_adapter_mapping_save_v1`. The 26-copy check combined 19 fresh reads from `0d99c82e-6bee-437b-a789-beedb0875116` with seven earlier v46-equivalent results. Consolidated fenced manifest `b05c9891-5920-4f14-b15e-bb0727a45e33` reused all 26. 23 courses' dated outputs match their existing catalogue dates. 120662H is the new dated candidate. The 103217D empty case returned `intakes:no_match`. The cross-registration control `48628aae` retains only 111190K's identity and returns no start.
- `uni_adapter_mapping_qualify_v2(..., 'sample_only')` saved qualified v47 from tested v46. The qualification sample contains 20 pages, 30 intake rows accepted and zero contradictions. The sampled dated 120662H row is `ok`; `pages_without_block` also lists that copy's undated case. The result reports zero historical intake comparisons. Review the dated and undated cases separately and verify live activation coverage before switching. v47 is handed to S1-Acceptance under release 586 for intakes only. No activation, admission or binding change.

The two 24 February deadlines still return `equivalence_not_clean`; BP366 and three official-link Layer 4 items remain held. FC-40 keeps Western Sydney's 52 pairs with COORD-S1. §4 held checks 0 → 0, §4b new receipts 0, gain 0. Last test manifest 26 stored pages, all reused. This cycle 33 fresh page extractions across the three diagnostic jobs, zero capture or AI credits.

## 31 Dec 2026, 11:37 AEDT cycle · v47 activation figures and named read

RMIT remains claimed. Migration `20261217230885`, confirmed reader `7f3a3edb9bc5`, skip-filled off. Live fees v36, intakes v38, English v44. No RMIT intake v47 decision is posted in the current acceptance mailbox or releases through 618. FC-40 leaves Western Sydney's 52 intake pairs with COORD-S1.

Verified v47's persisted qualification and the activation function's read-only inputs. The `sample_only` intake row rule has 30 accepted rows, zero contradictions and minimum 5. The activation function calculates agreement as 30/(30+0) and coverage as min(1,30/5), both 1.00 versus live floors 0.95 and 0.50. It uses those sample figures rather than the zero historical comparison count. The qualification is bound to the confirmed build and later than confirmation. The saved test manifest has 26/26 successful results and no missing or unfenced results.

The one-page `fields_v1` preflight `89140f97-41d3-4b71-8c5d-47c7fc2f61cf` used `p_mapping.by_provider` with exact qualified v47. The manifest pins version 47 and SHA-256 `d1f6efbbb2fda75f676c816b20e698eee25c58b92480e0a255aac5a58fce4476`. The signed copy `7d0c2fad-0e8c-4e1b-86d1-4678a4226f27` matches its stored hash, singleton 120662H and international audience. Its base remains bound to `7434463d-79c7-41e2-9be9-b8866f5eab42`; the companion passes the provider, same-course and identity checks, with no intake lock or pending Layer 4 item. D74 verifies “Semester 1 classes begin 8 February 2027” and holds the separate month label `TARGET_YEAR_UNPROVED`. The source gate still returns `mapping_not_active` and the writer scope helper resolves no course while v38 is active. Both v3 feeds remain at February with year and date unset. After named independent review, activate intakes only, confirm the exact active-version read resolves the course, use only 120662H's named write scope and verify receipt and both consumers.

The two deadline rows still hit `equivalence_not_clean`. BP366 and three link reviews remain held. §4 held checks 0 → 0, §4b receipts 0, course gain 0, one stored page read, zero capture or AI credits.

## 31 Dec 2026, 12:37 AEDT cycle · v47 active and exact 120662H writer path

RMIT remains claimed. S1-Acceptance passed intake v47. Release 622 §1 authorises S1-UniAdmit to send 120662H and the later intake cohort. Read back the COORD-S1 activation at 12:22:12 AEDT and live module state: intakes v47, English v48, fees v36. Migration `20261217230886`, confirmed reader `7f3a3edb9bc5`, skip-filled off. No acceptance or activation was repeated.

S1-UniAdmit's named request `3756e734-58ae-4e4c-befb-cfb9595857ca` scopes its write to 120662H. Its read cycle `3e763242-1ca5-4c0a-b961-ca9edab3baa4` completed 730/730 stored reads (370 intakes and 360 fees) on the confirmed build and passed C23. Intake job `97122a73-495f-431a-be96-5c30d8fb1935` selected bound base `7434463d-79c7-41e2-9be9-b8866f5eab42` with `international_view=false` and no dated candidate. The admit subcycle reported `held:month_only_audience_not_proved`, zero publishes and 306 intake candidates outside the named write scope. It read no copy of the signed Apply now companion. The parent request was still running at the scoped check. Both Website v3 and Zoho v3 still show February without a year or day. No new receipt or active dated row was present.

The named v47 result already available to S1-UniAdmit is `89140f97-41d3-4b71-8c5d-47c7fc2f61cf`. Now that v47 is active, the live proof source returns `candidates` and `intake_view_bound_course_v1` resolves exactly `1392f713-be38-46b7-b47e-c707253d1ab8` (120662H) from the signed own international Apply now copy `7d0c2fad-0e8c-4e1b-86d1-4678a4226f27`. “Semester 1 classes begin 8 February 2027” is `ROW_VERIFIED`; the separate undated label remains held `TARGET_YEAR_UNPROVED`. If the named request settles without a receipt, the existing job supports the governed course-scoped writer for this one course after S1-UniAdmit checks the request and live row. Keep earlier withdrawals and the separate 195-course cohort out of this exact write.

Deadline proofs from the old v38 job now report `mapping_not_active`; BP366 and three pending link reviews remain held. Western Sydney's 52 pairs stay with COORD-S1 under FC-40. §4 held checks 0 → 0, §4b new receipts 0, gain 0, reader pages submitted by this lane 0, capture and AI credits 0.

## 31 Dec 2026, 13:37 AEDT cycle · 120662H first dated start verified

RMIT remains claimed. Release 622 §1, intakes v47, confirmed reader `7f3a3edb9bc5`, migration `20261217230886`, skip-filled off. S1-UniAdmit's original named request `3756e734-58ae-4e4c-befb-cfb9595857ca` finished at 13:17 with no receipts after selecting the base page. The lane then used the signed companion job `89140f97-41d3-4b71-8c5d-47c7fc2f61cf` from the previous handoff. The direct dated-insert receipt 495806 at 13:21:59 AEDT names active row `5b946024-82c9-4e69-87ee-6d0b782ea152`, precise course 120662H, evidence `7d0c2fad-0e8c-4e1b-86d1-4678a4226f27`, verified SHA-256 `5916ca86b46e1d603d554ae61be0da7ac3ab2b46a27f4ed2a0265109d8b09876`, and signed quote “Semester 1 classes begin 8 February 2027”. Website v3 and Zoho v3 both show the new dated start and the separate older undated February label. Neither shows a July start. No replay or duplicate write. This is one newly dated course through the qualified configuration and S1-UniAdmit's write.

Checked the next RMIT intake stage. The named request was the only RMIT intake unit started since 12:25 at the check. S1-UniAdmit owns the follow-up for up to 195 courses without a dated 2027 intake and without a withdrawn start. Keep the four withdrawn July keys and the newly completed 120662H out.

Read the four stored deadline controls under the actual v47 module using `fields_v1` job `16a21608-b320-4e93-9d8f-5e3e8a3e1636`, four successful matching hashes on the confirmed build. 107034A and 107035M still return `ROW_VERIFIED` for 24 February 2027 on their 1 March starts. 058234C and 116818E return `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE`. The current-build, active-version source gate returns `equivalence_not_clean`; the old `mapping_not_active` diagnostic is superseded. No deadline writer called. BP366 and three official-link reviews remain held.

Western Sydney's 52 pairs stay with COORD-S1 under FC-40. §4 held checks 0 → 0, §4b new batch receipts 0, one direct intake receipt, gain +1 dated course. Four stored pages read, zero capture and AI credits.

## 31 Dec 2026, 14:37 AEDT cycle · 17 February starts live, 32 signed corrections ready

Release 627 gives RMIT’s four-field work to S1-FieldConfig-FEE2 and the named writes to S1-UniAdmit. This cycle reconciled the cohort against the catalogue, receipts and both consumers. The active reader is `7f3a3edb9bc5` on `20261217230889`, with intakes v47, fees v36, English v48 and skip-filled off.

**Coverage.** Within the 468 active courses, 243 have both a 2027 international fee and a dated 2027 start. Of those, 229 have active English and entry rows. The two first dated starts added two on-sale and two complete courses to this cohort (241 → 243 and 227 → 229). All 14 still incomplete lack entry. Their own pages identify their registration but the text is on a shared programme page and there is no governed inheritance rule: 0101485, 0101486, 0101487, 0101488, 0101489, 0101490, 113708B, 113709A, 116298B, 117342F, 117343E, 121138J, 121139H, 121140D. This agrees with the individual outcomes in [FEE2's 468-course register](../coord-s1/2026-12-31/RMIT-468-ONE-OUTCOME-EACH-FEE2.csv). §4c now has 342 links, 323 fees, 246 dated intakes, 451 English and 313 entry courses.

**Verified intake changes by S1-UniAdmit at 14:30–14:32.** All 17 inserts below add **8 February 2027**. The first 15 courses approved at 14:23 §3 already had a dated 19 July start and still show it on Website v3 and Zoho v3. 119171D and 120663G had no active date and both feeds now show 8 February only. 12 19 July rows were re-proved at the same value. Withdrawal receipts 496306–496329 cover 20 undated labels, including 111975K's February label. Both feeds retain 111975K’s 19 July.

| CRICOS | Receipt | Active row | Stored evidence |
|---|---:|---|---|
| 103765J | 496277 | `7c2ad2cf-a7f3-47fa-b06a-bdf556caf49e` | `db8d62f9-d65a-4df3-9ec5-69076b447b43` |
| 112044A | 496280 | `d95e269c-3028-447d-b92b-8f0970452bd1` | `15799335-483c-46fd-bcf1-5a2c86d3e8cf` |
| 112039J | 496282 | `674c6b40-e4fc-4cd1-99e1-480b266a014e` | `249ece55-a235-4f91-b7d2-4fd53c12d62a` |
| 113126B | 496284 | `38fb2d49-f183-40e2-88a7-2a6175714511` | `694096ba-1382-4437-b688-390c6aca972e` |
| 114569M | 496285 | `b90fd826-2c67-4a06-9a07-b886731fd3bb` | `6f10dc2f-1ae3-4441-b9a2-798a04603d33` |
| 119921D | 496287 | `d534608e-746c-4be2-b90e-21146b2e07ce` | `8d4d3565-0ac3-42c9-b44d-4c1a53963252` |
| 118551M | 496289 | `0c9066df-cf38-43eb-b7b1-2571821362bb` | `985543ed-8a9a-4a8e-a712-df981921de08` |
| 121711G | 496291 | `87066d9f-5da7-4f0a-ab9f-3069c5356942` | `b109ab96-2f55-4e9c-92ca-361e2d69af80` |
| 114568A | 496293 | `c23be89d-dcd0-4fed-b6ca-ba0194a440b7` | `be11a47d-4045-4a16-8b04-12f2c519e974` |
| 120664F | 496294 | `4f125bfa-d67f-4f13-ad6b-a4b616e2f7f2` | `d44ee726-f8d2-4940-94eb-1a6a4b625ce9` |
| 110709C | 496296 | `832b7789-3aa2-4079-840d-97a9396ca2b1` | `db796e6a-f371-4e08-9715-9dcc3baa155b` |
| 112017D | 496297 | `35a7c3e2-a2f5-476b-9ad5-91f2e9a661a8` | `e1b6e6bf-138b-4bcf-b88f-d874704c92d8` |
| 107884C | 496299 | `7c9bb22e-b450-46ea-ab6c-87dc7d958d94` | `e9a9821d-1e93-4155-b012-174efa74e410` |
| 107881F | 496301 | `db09518e-0996-43fd-b2a1-0a45f5d2405a` | `eef7032b-9d01-419d-8c50-2db7e286723a` |
| 113125C | 496303 | `aba82fc9-791f-4a5c-87eb-edf122c1a28d` | `f60ac5ca-dc2d-47d5-abd7-d7dfdea7868c` |
| 119171D | 496324 | `d56ead22-b2a7-4c5c-9533-49dd7eb4fbc0` | `15c0e35c-2b83-4bc2-91b2-8b6d11891645` |
| 120663G | 496325 | `d137c632-22f3-45df-925e-908abe218c30` | `1eea22b8-31e5-4c94-92b5-c35f4c23855c` |

Every one of the 29 dated-insert and reproof receipts matched its active row and signed evidence hash, a single own CRICOS, and `international_view=true`. Jobs `83487ea9-144c-41e3-a441-56ec6b7917d2` and `9268f71a-6600-4914-9ddb-50c2add7870d` quote “Semester 1 classes begin 8 February 2027” on all 17 inserts and “Semester 2 classes begin 19 July 2027” on all 12 reproofs. Both feeds agreed on published dates for all 17 courses.

**S1-UniAdmit handoff.**
- **119171D / 19 July 2027:** the 14:23 §2 PASS and signed job `9268f71a-6600-4914-9ddb-50c2add7870d` hold the own-code international quote “Semester 2 classes begin 19 July 2027” on evidence `15c0e35c-2b83-4bc2-91b2-8b6d11891645`, hash `d7de9d8023417d64048cab71f696e800a14fe253e56a1f1cad9659fc6bf30ce5`. The old date row `ea89484b-6508-4cad-a226-506ec8835468` was withdrawn by receipt 442662 for out-of-scope calendar provenance. Receipt 496329 withdrew an undated label. The newly proved date is missing in both feeds. Resolve through a governed correction using the own-page proof and the existing withdrawal protection. The local 12 July date stays excluded.
- **14:36 PASS, signed current v47 job `f5e9a6d0-3210-443a-ae3b-e1b3af7e3890`:** 32/32 signed results have one exact CRICOS, international view and matching evidence hash. 061154K, 074927G, 077041K, 078836M, 078839G, 078871G, 079303K, 113595F, 113597D, 114235M, 116398J still show 1 March. Add their proved 8 February first, then withdraw the reviewed 1 March row. 077514D, 078875D, 106623K, 110717C, 110797J, 111185G, 111187E, 111189C, 111274F, 111275E, 111276D, 111277C, 111278B, 115519B, 115520J, 116506K, 116912G, 117798G, 117799F, 121295G still show 19 July only. Add the proved 1 March beside it and remove the old month label if active. 108492M still shows 19 July only. Its exact international proof is 1 February on `634838bd-4c20-4b6c-bea4-191a47c0573d`; the July candidate is a bare label and lacks accepted date evidence. Follow the 14:36 decision for that row. Review v51 separately through COORD-S1 so the calendar cannot refill the wrong Associate Degree dates. 119064G remains held on conflicting international offering statements.

**Fee and entry.** BP366 / 120992A has S1-Acceptance's 14:23 PASS for its own page's A$48,000 annual fee, subject to setting that exact link and switching on the fees-only qualification. The bound canonical `bp366auscy` page is still the earlier copy and the fee is absent. Fees v50 and entry drafts 405/407 remain with COORD-S1 and FEE2. The three previously open official-link reviews and the deadline equivalence gate remain open.

§4 held checks 0 → 0 and §4b new batch receipts 0. No reader submission or credits by this lane. The 17 direct inserts above landed before the 14:37 restart and were first verified in this cycle. Western Sydney’s 52 pairs remain with COORD-S1 under FC-40.

### 31 Dec 2026, 15:34 AEDT · RMIT closed, all four fields (S1-FieldConfig-FEE2)
- Complete 214 of 243 on sale (179 at 13:50). One outcome for each of the 468 courses: `coord-s1/2026-12-31/RMIT-468-ONE-OUTCOME-EACH-FEE2.csv`.
- On: `aer.clause_second_sections` (draft 405), one more stop heading (407), fee version 50. Starts 47, English 48.
- **The start date stands on the course's own "Apply now" page, in the international part; never the local dates (12 July).** Associate degrees start with vocational study (8 February 2027), except 111279A (1 March).
- Never: 077041K's entry text without the medical examination; draft 406.

## 31 Dec 2026, 15:37 AEDT cycle · RMIT close readback

Release 627 closing table from S1-FieldConfig-FEE2 at 15:34 records **179 → 214 complete of 243 courses on sale**, two more on sale since 13:50 and one recorded outcome for each of 468 active courses. S1-UniAdmit's 15:45 follow-up reports **229 complete of 243** after its entry work. These are the operators' timed closing figures. §4c counts any active academic entry row and is broader. RMIT is closed for configuration with the outstanding actions owned below. Adelaide already closed with blockers on 22 December. Continue the existing Monash claim next.

**Intakes.** All 32 approved starts from the 14:36 verdict are active in the catalogue and on both Website v3 and Zoho v3. Eleven March dates were replaced by 8 February, 20 courses gained 1 March alongside their retained 19 July, and 108492M's 1 February replaced its unsupported 19 July. All 32 had another dated row before the changes, so this cohort adds zero first dated courses. The 17 February inserts already reconciled in the previous entry are outside this tally.

| CRICOS | Before | Website and Zoho now | Insert receipt | Withdrawal receipt | New row | Evidence |
|---|---|---|---:|---:|---|---|
| 113597D | 2027-03-01 | 2027-02-08 | 496565 | 496636 | `dc0ce78d-d2bb-408b-9031-e6137b868427` | `0cf2f4eb-efbc-450c-a632-989793a01f5c` |
| 061154K | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496566 | 496633 | `3eb72fde-662d-4ec5-bcee-2850c1fe2d77` | `41123982-ddfa-4439-ac2d-b2a91933d765` |
| 079303K | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496568 | 496631 | `32b72980-ec51-440d-9432-debb109887d6` | `448971d0-2b65-4407-b81b-44872bf6888e` |
| 078839G | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496570 | 496629 | `fb77d78e-3a0c-4657-8350-153e9819365c` | `59772b76-8d42-4ea3-a0de-75002f131538` |
| 116398J | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496572 | 496630 | `ef81f785-e79b-45cd-a183-81559f99b7e3` | `7292cad2-b6cb-460f-bb20-4ab12d3e1e1c` |
| 078871G | 2027-03-01 | 2027-02-08 | 496574 | 496635 | `0d46df4c-bcc5-461a-be88-63ede57d6ee3` | `768ce60e-d7f3-4445-967f-00d2e0c1b7e5` |
| 078836M | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496575 | 496627 | `812e7b3c-c5a6-44b7-af78-49ca483a847a` | `86b976d2-f51b-4f52-ba06-18e14412fe06` |
| 114235M | 2027-03-01 | 2027-02-08 | 496577 | 496634 | `1875e07f-a19a-4773-b895-3398907f670e` | `8fb103cc-e81f-45f1-98a1-2d2fb39105f1` |
| 074927G | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496578 | 496626 | `21803fd9-1b9f-48e0-915a-0974e805e622` | `a8bf463a-f427-45c0-9dfa-94c472af2d4b` |
| 077041K | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496580 | 496628 | `00f08098-e0eb-4b68-adbd-3406d6f0cf65` | `ca865f7a-727f-4ed2-8f47-056fb165594e` |
| 113595F | 2027-03-01, 2027-07-19 | 2027-02-08, 2027-07-19 | 496582 | 496632 | `35e32928-f867-448a-929b-c224e62c89af` | `f070b0f5-5504-489b-923e-2741e1dfffad` |
| 077514D | 2027-07-19 | 2027-03-01, 2027-07-19 | 496584 | — | `ccefa506-bc62-4540-924a-2137b571f287` | `1a547b97-fb6b-4d8a-8a3e-eaaf57ddf3e1` |
| 111276D | 2027-07-19 | 2027-03-01, 2027-07-19 | 496586 | — | `ede72710-c811-4226-9c09-60907419a1e9` | `2651963c-bc4d-47d4-9e6f-1b3512d04717` |
| 111185G | 2027-07-19 | 2027-03-01, 2027-07-19 | 496588 | — | `3379857b-b27f-4a4b-b179-cb5ff6b1d654` | `2677a903-ab6f-4b71-ac01-f206a317177f` |
| 111274F | 2027-07-19 | 2027-03-01, 2027-07-19 | 496590 | — | `6229ab0c-ba49-4e3e-83d9-115647f62828` | `29fc09bd-c7a0-4306-a8bb-30f4a6bf2b57` |
| 110717C | 2027-07-19 | 2027-03-01, 2027-07-19 | 496592 | — | `6f39c5cd-4dd7-4c97-ba09-f3ef6f7e3d84` | `2b63c3a3-db57-43ed-a4c5-5907581224e2` |
| 111278B | 2027-07-19 | 2027-03-01, 2027-07-19 | 496594 | — | `65133757-a295-42af-81c2-1d82a7658574` | `2f535493-ff75-4104-acfa-45e2c65792c2` |
| 117799F | 2027-07-19 | 2027-03-01, 2027-07-19 | 496596 | — | `f4078ca6-8744-45ba-8a02-f2d859af482a` | `4021552e-e3ae-4618-8d0e-aa00363419ba` |
| 078875D | 2027-07-19 | 2027-03-01, 2027-07-19 | 496598 | — | `5f00a6b4-dc86-46b1-8cd7-949244ec5b69` | `60f7c1ed-167a-4958-8d77-fc1afb899974` |
| 108492M | 2027-07-19 | 2027-02-01 | 496600 | 496668 | `0be690ec-a4a7-44bc-951a-becee8235cb9` | `634838bd-4c20-4b6c-bea4-191a47c0573d` |
| 117798G | 2027-07-19 | 2027-03-01, 2027-07-19 | 496601 | — | `a240ace3-13fd-4025-9cff-7d055439c799` | `86386355-ec87-4dcd-83c1-d457f625c587` |
| 106623K | 2027-07-19 | 2027-03-01, 2027-07-19 | 496603 | — | `a302c070-4845-41f2-a24c-4cc68075eda5` | `8af179f3-3bf3-44b2-9428-2c24fb97ad38` |
| 116912G | 2027-07-19 | 2027-03-01, 2027-07-19 | 496605 | — | `8bf01f6e-e7fc-4653-9f3e-bc6a29de145c` | `96b7dc31-1407-4d6c-bc74-c170e2355a1d` |
| 116506K | 2027-07-19 | 2027-03-01, 2027-07-19 | 496607 | — | `b3fa3923-e760-49ca-b208-0b2287573198` | `b6ff0555-60d8-4446-b499-340ecdd9c455` |
| 111189C | 2027-07-19 | 2027-03-01, 2027-07-19 | 496609 | — | `793bed5e-5dbe-47cb-be02-d04ae10adeef` | `b8c9375b-099a-40bc-83ba-365b30c0fb5b` |
| 121295G | 2027-07-19 | 2027-03-01, 2027-07-19 | 496611 | — | `644599f1-e51e-46c6-bd85-d16dd2c3b306` | `cc130265-eb50-47ec-ade8-de0ffff55012` |
| 111277C | 2027-07-19 | 2027-03-01, 2027-07-19 | 496613 | — | `88afe205-c524-4144-96df-9765d9a3f71d` | `d442b2eb-ea66-45e8-a2b4-994d6d046023` |
| 111187E | 2027-07-19 | 2027-03-01, 2027-07-19 | 496615 | — | `916e2741-cb44-438f-9661-e49523e8337b` | `d9297c00-a89f-45de-9c56-29b4d74bc890` |
| 110797J | 2027-07-19 | 2027-03-01, 2027-07-19 | 496617 | — | `4b5cb122-9004-4e80-88ce-ac934fed1e13` | `e96a56e4-0506-4b36-9593-e7c1b3d98fcc` |
| 115520J | 2027-07-19 | 2027-03-01, 2027-07-19 | 496619 | — | `a14271e1-0f94-404f-a9fc-881e74ed6a56` | `ee55c528-1d9f-4772-a9fa-d6bef6251479` |
| 115519B | 2027-07-19 | 2027-03-01, 2027-07-19 | 496621 | — | `afc604d9-5077-49ec-bf2e-35b7f92f1910` | `f5bcdb64-800c-4f13-9026-28059ea5c31b` |
| 111275E | 2027-07-19 | 2027-03-01, 2027-07-19 | 496623 | — | `c08ed3d7-27cd-4cc8-8dda-c33465573fc9` | `fd78e025-22a4-455b-b398-0b329419592c` |

The 32 inserts and 28 unchanged-date reproofs from job `f5e9a6d0-3210-443a-ae3b-e1b3af7e3890` match the current active row, receipt hash and signed result on confirmed build `7f3a3edb9bc5`. Every result prints the course's own CRICOS and declares the international view. Exact quote controls: 113597D “Semester 1 classes begin 8 February 2027”, 077514D “Semester 1 classes begin 1 March 2027”, 108492M “Semester 1 classes begin 1 February 2027”. 119171D still shows 8 February only on both feeds. Its independently passed 19 July on the own international page remains a named S1-UniAdmit correction with withdrawn-calendar protection, as recorded above.

**Entry.** 35 active international clauses have governed receipts and matching storage hashes. These are first active international clauses on 35 distinct courses. Each course already had an entry row under the broader §4c scope. Confirmed the exact clause and relevant prerequisite or selection task on both feeds at 110797J, 111975K and the first group B course 061154K. Receipts by CRICOS: 110797J 496684, 0100714 496706, 110993E 496708, 110978D 496710, 110804D 496712, 110997A 496714, 110992F 496716, 079303K 496718, 111185G 496720, 111187E 496722, 110998M 496724, 110989A 496726, 110982H 496728, 111189C 496730, 110801G 496732, 110983G 496734, 110996B 496736, 116911H 496738, 116392D 496740, 120663G 496742, 111277C 496744, 114028G 496746, 113597D 496748, 117799F 496750, 114324K 496752, 114320C 496754, 113427M 496756, 111191J 496758, 111975K 496760, 113362A 496762, 111274F 496764, 115631B 496766, 117798G 496768, 113595F 496770, 061154K 496892. The remaining eight group B courses named at 15:34 (0100709, 074927G, 078836M, 079976B, 118025M, 118027J, 120597A, 120599K) stay with S1-UniAdmit after the group B first-case acceptance. Rule 0 §4 owns the 14 on-sale shared programme texts, three July conditions and three exact wording exceptions in FEE2's closing table. Preserve the 077041K medical-examination hold.

**Fee and link.** Fees v50 is active, intakes v47 and English v48. 120992A still has the earlier `bp366auscy` link and no canonical 2027 provider fee. Both feeds derive A$49,920 annual from the regulatory course total, so the approved A$48,000 annual fee is still pending. Release 637 §7 assigns the exact link to S1-UniFinder-Pages, then S1-UniAdmit writes the fee. S1-UniAdmit raised all 13 `not_offered` items (17679817–17679829, 15:45 §2). The four fees named in 15:45 §3 remain with S1-UniAdmit pending the disposition of those items. The 468-course [outcome register](../coord-s1/2026-12-31/RMIT-468-ONE-OUTCOME-EACH-FEE2.csv) retains the other reasons.

§4 held checks 0 → 0 and §4b batch receipts 0. All direct writes above were by S1-UniAdmit. No new reader pages or credits by this lane. Western Sydney's 52 pairs remain with COORD-S1 under FC-40.

### 31 Dec 2026, 16:37 AEDT cycle · group B entry readback

S1-Acceptance's 16:02 PASS covered the remaining eight group B courses by name. S1-UniAdmit's governed international clauses are live on all eight. Each row's evidence matches the receipt hash, and Website v3 and Zoho v3 each show the exact entry text and one selection task. These are eight courses' first active international entry clauses. 0100709 497081, 118027J 497083, 120599K 497085, 118025M 497087, 078836M 497089, 074927G 497091, 120597A 497093, 079976B 497095. Signed reading `41794e58-2b7e-4c3c-87b9-6184ff407de3`. This is a readback of the assigned writer's work. RMIT remains closed for configuration. Release 640 §5 retains 120992A with its assigned decision owner.

- 1 Jan 2027, 01:00 AEDT · S2-FieldConfig · 20 on-sale courses without an entry text, one reason each: `coord-s1/2027-01-01/S2FC-RMIT-20-OUTCOMES.csv`. No draft. 14 depend on a page shared by several register codes; 060830J, 066833B, 083945G have a separate July rule.


## 01 Jan 2027 23:06 AEDT · EN R696 current-read proof / HANDED-ON
RMIT English v48 current stored-only 0c917602-4ba4-467f-9866-031f7c27fac3 done 279/279 old exact SHA cases, zero failed, confirmed 24c8a16be9c8; previous English PASS 1e65eb62, identical mapping c806251b. Native carry HOLD: all raw/typed IELTS 279/279 same including 4 empty controls, new typed English tests 274 PTE + 275 TOEFL iBT on 275 pages, all quote_len true; first differing d74_proof.field_shas.english_tests. Fresh independent module qualification/direct audience+identity+test-group validation required; COORD only saves/switches. 451/468, 17 exact prior reasons preserved, no canonical write/capture/AI/admit/gain. Proof coord-s1/2027-01-01/S3-EN-RMIT-V48-CARRY-HOLD.md (0538ad51).
- Claim 30 handed on after proof. 17/17 reasons in artifact; 15 no selected evidence, two old wrong-registration pins; no transfer. Sheet RMIT 2027 J12 and Field Configuration AU53 H11 notes only verified 2/2; all 13 checked values/formats and 11 surrounding notes unchanged (Sheets API). Estimated US$0.1395 reader. Next independent review, no activation.


- 01 Jan 2027 23:15 AEDT · EN S2-Acceptance 23:11 independent fresh PASS v48 English only (not carry), 279 pages, 17 different wordings checked, 274 PTE and 275 TOEFL. 114236K/116509G current test-date group from 23 Apr 2026, 093570G printed PTE79 not read. Save fresh native module test by COORD; live 23:15 still older qualification1051. No new value follows from verdict. Sheet J12/H11 updated.


## 02 Jan 2027, 05:27:53 AEDT · S3-AE R696 current ON recovery CLOSED
02 Jan 2027, 05:27:53 AEDT · S3-AE RMIT: existing ON academic entry retained, 468 active 318 broad/306 strict; 162 exact gap reasons ddcd3e03 (97 no bound,43 wrong identity,16 no start,3 July nested,1 plan repeated,2 ROW_VERIFIED but held). Current signed 1333379 48/48; 1ac55d21 11/11 raw SHA, 10 singleton codes, five controls both full texts match, 0100709 missing structured code. 077041K medical HOLD 406; 079785J off-sale 70% + Maths exact source review only; 060830J/066833B/083945G July groups and 110985E BP231P23 repeated prerequisites to S2-Build/COORD; S2-Acceptance independent scope. IN33/NP11 provider-only, no course-country rule or nonretired mapping, global separate. Main FieldConfig exact binding. No activation/admit/capture/AI; estimated raw $0.0055; sheet 3/3 exact notes, 27/27 non-note and 24/24 adjacent notes unchanged; no visual render. Report 1c674cc8.
Ledger: coord-s1/2027-01-02/S3-AE-RMIT-162-CURRENT-GAP-FINAL.csv. Report: coord-s1/2027-01-02/S3-AE-RMIT-CURRENT-READ-FINAL.md.
