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
