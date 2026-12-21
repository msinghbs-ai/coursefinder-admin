# The University of Melbourne (UniMelb) (de6d32b0-f91b-4dd0-a3da-a542f1aba5f2)

Courses (active): 440 · Target year: 2027 · Board row: 7
Switched-on versions (last live read): fees 59, intakes 56 · Older versions not retired: 0

## Claims
| Lane | Chat | Claimed | State (claimed / handed-on / closed / closed with blockers) | Closed |
|---|---|---|---|---|
| AE | S3-FieldConfig-AE | 21 Dec 2026 12:02:07 AEDT | closed with blockers (course-as-row scope/route blocked) | 21 Dec 2026 12:03:22 AEDT |

## Picture at claim and at close (FIELD-PICTURE.sql; gaps from UNIVERSITY-BOARD.sql)
| Field | At claim: admitted / 2 / 3 / 4 / 5 / 6 | At close: admitted / 2 / 3 / 4 / 5 / 6 | Gain (courses) |
|---|---|---|---|---|

## Sources (stored evidence by role)
| Role | Address | Evidence id | Edition / year | Used for |
|---|---|---|---|---|

## FieldConfig section

## EN section

## AE section — AE-73 (21 Dec 2026 12:03:22 AEDT)

- Live picture: 440 active courses; 30 retain at least one academic-entry row; 410 have none. Academic entry remains off. Gain 0.
- Current source: own-site CBSE/ISC table `b0342d18-77a6-471b-966b-af167b92daaa` explicitly separates 2026 and 2027 programme thresholds. The existing mapper incorrectly yields provider-level rows from course-as-row tables, losing programme/course scope. No mapping change or source-only replay was made.
- India: CBSE/ISC 2027 rows must retain exact programme/course title, threshold, qualification and prerequisites. Do not flatten to a provider minimum or mix the 2026 column.
- Nepal: no current registered source/applicability is proved in this cohort; keep empty. Never infer a Nepal scale from India.
- Global: no current registered source/applicability is proved in this cohort; keep empty. Course prerequisites and alternatives precede any provider minimum.
- Sheet: `Melbourne entry 2027!A1072:C1072` appended; all three values and the tab's native white-note WRAP/MIDDLE formatting read back after quota backoff. No browser visual render.
- Blockers:
  - BLOCKER · The University of Melbourne · academic_entry · 440 reader / 410 data gaps · no-route · b0342d18 / entry off · COORD/S2-Build (99 §2/101 §3) · governed saved-version course-bound comparison and entry writer live
  - BLOCKER · The University of Melbourne · academic_entry India · 410 potential gap cohort · config-cannot-express · b0342d18 course-as-row table · COORD/S2-Build · typed mapping preserves programme/course identity, prerequisite and 2027 column
  - BLOCKER · The University of Melbourne · academic_entry Nepal · 410 potential gap cohort · source · no proved registered Nepal matrix in current cohort · S3-FieldConfig-AE/UniScout · current own-site Nepal qualification table registered and signed
  - BLOCKER · The University of Melbourne · academic_entry global · 410 potential gap cohort · source · no proved registered global matrix in current cohort · S3-FieldConfig-AE/UniScout · current own-site global qualification table registered, signed and course-scoped
- Closure: closed with four blocker reasons and zero admission gain. Reopen when the route or separate country/global sources and course-scoped mapping change; never infer Nepal/global from CBSE/ISC.

## Switch-on log (COORD)
| Time | Version | Modules | Qualification | Retired |
|---|---|---|---|---|

## Admission log (S3-UniAdmit)
| Time | Request | Fields | Filled / replaced / unchanged / held (reason) / failed | Receipts | Website v3 / Zoho v3 |
|---|---|---|---|---|---|---|


### 21 Dec 2026, 10:23:00 AEDT · UA-18 links (before the university-completion mandate was read)
| 21 Dec 2026, 10:23:00 AEDT | `388c9b5d-98a5-448d-aac0-f6030c76e126` | links, 8 chosen exact signed courses | 0 / 8 / 0 / {} / 0; 8 examined | #439408, #439409, #439410, #439411, #439412, #439413, #439414, #439415 | canonical all checked; Website v3 and Zoho v3 all receipts matched |

- Field picture (classes 1/2/3/4/5/6), before → after: links 202/158/0/18/62/0 → 202/158/0/18/62/0; fees 321/1/0/68/50/0 → 321/1/0/68/50/0; intakes 59/0/0/313/68/0 → 59/0/0/313/68/0. Net newly filled link courses: 0; replacements: 8. No closure claimed.
- Current reader roster read later this restart: fees current v59; intakes current v56; older versions not retired 0.
- Receipt specimens (old → new, evidence):
  - #439408 093411M: https://handbook.unimelb.edu.au/2026/courses/mc-teachpr → https://study.unimelb.edu.au/find/courses/graduate/master-of-teaching-primary?residency=international; `d01233fa-87e4-4d34-94a2-96d9e288b2ed`; canonical/Website/Zoho all equal: true
  - #439409 058718E: https://handbook.unimelb.edu.au/2026/courses/d01lf → https://study.unimelb.edu.au/find/courses/graduate/master-of-creative-writing-publishing-and-editing?residency=international; `e3ed0bc3-fc7e-4b45-8ec2-e4956f811802`; canonical/Website/Zoho all equal: true
  - #439410 088072A: https://handbook.unimelb.edu.au/2026/courses/mc-humrlaw → https://study.unimelb.edu.au/find/courses/graduate/master-of-human-rights-law?residency=international; `57c46069-d11c-4881-b69f-447c0b52b4bc`; canonical/Website/Zoho all equal: true
- Preflight class 2 counts, non-exclusive (not admission holds): class2=158; oldEdition=129; hashAbsent=2; identityMismatch=29; addressMismatch=9; signedLinkAbsent=131; pending=23; locked=0; remaining class 2 is not established proof of admissibility. Exact stored page roles, audience/edition, signed output, identity conflicts and Layer 4 are to be resolved by FieldConfig/COORD. Full receipt details and exact held examples in [S3-UniAdmit outbox](../coord-s1/mailbox/S3-UNIADMIT-TO-COORD-S1.md).
- Next step when this university is claimed: read this admission log, check changed bindings/proof/current reader activation, address remaining field gaps and blockers inside the university. Never replay `388c9b5d-98a5-448d-aac0-f6030c76e126`; no fees/intakes request was made in this link-only run.
