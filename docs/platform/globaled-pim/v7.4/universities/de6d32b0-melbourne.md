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
## English lane · 21 Dec 2026 14:06 AEDT · claimed, current source refresh complete, work ongoing
- CLAIM 14:02:31 AEDT, board row 7 post Flinders closure. 313/440 populated; 127 gap keys, 104 no official URL, 22 no evidence pin; 5 mismatched links and 18 bound links. Active fees v59/intakes v56 unchanged; English off; gate null, English field probe false. Current build c769bd8e2940. 104 exact link-first keys: 003626G, 006666J, 007306C, 0100137, 0100878, 0100967, 022054D, 024749A, 027900G, 035407K, 037218K, 037229G, 037232A, 041630G, 041631G, 045530B, 045531A, 045532M, 045957G, 045960B, 049410M, 053177C, 053178B, 056280B, 056410G, 056959D, 056960M, 056965F, 056966E, 057850J, 059231J, 059249K, 059250F, 061225M, 061949G, 061954M, 061955K, 061956J, 061957G, 061961A, 061968E, 064484A, 064486K, 064990E, 065917F, 065918E, 066157M, 069663B, 069665M, 069831B, 075321G, 075491M, 075492K, 075493J, 075500D, 075503A, 075504M, 075506J, 077472J, 078389G, 079645K, 079646J, 079647G, 079649F, 079650B, 079651A, 080338M, 080605G, 081322M, 085429A, 085431G, 085608J, 089359M, 092760J, 092764E, 092765D, 093003E, 093417E, 093574C, 093575B, 093576A, 093577M, 093580E, 093581D, 093583B, 093588G, 094124K, 094125J, 094127G, 094597K, 094862J, 096346B, 097031B, 098270A, 098271M, 098272K, 099324F, 107110E, 112851C, 112852B, 118471M, 119129F, 119130B, 119131A. 5 mismatch keys: 046262J, 058839G, 073112K, 093579J, 099422D. 18 bound needing own applicable companion/page proof: 006670B, 007317M, 014798G, 026666K, 055075D, 056957F, 061950D, 061951C, 061958G, 061967F, 066156A, 085950F, 091556K, 093578K, 094126G, 099323G, 121351D, 121407D. Prior EN-2 five extraction positives 006670B,056957F,026666K,061951C,061950D failed audience/band proof; retain negative and conflict. 055075D remains companion identity held. 
- New current candidate check: only one registration has a passing singleton row 072811B (49041, evidence aacb0bcb-4612-4304-9081-44187707297b / job 13ddcc5a-84c9-45fe-8abb-d53058cf29de); already populated. More recent same URL copy dcccd3a8 produces 101826/59745 with international_view=false; do not switch or generalize. 112780B,113001D still zero passing cases current build; 002167E,065143C same. No five positives.
- Newly checked two policy hashes from 21 Dec 03:21 local: 82024b56-adc0-48ca-8c92-fda67da08102 / e44d6c42-968c-4ac4-b216-85765924c873, job b73aff12-d922-4ea4-ac95-7b05b6702b5b 2/2 signed but returned monitor webhook JSON/diff not full-page content. Do not admit from it. Fresh governed HTML captures: d5e3cf91-adf4-4112-a660-33021502bef0 hash 621add498a6115e4fc7a4f8c5e7080e6509c8d2f461552184c23ce2d5b41a64e and 99370e83-7982-45ee-8094-00918640ef79 hash 883c72548079132d0eae35a8dfbab5a451e8a95762d629462a89c9c27e3bbfac. Current signed job ceeeb121-268d-47ef-afa1-ca1034b00575, 2/2: UG named degrees level1 IELTS 6.5/all6, Oral Health 7/all7; exact standard degree names, no automatic honours/specialisation extension. Graduate policy explicitly refers to own course entry page; previous degree IELTS 6.5 exception not a general course minimum. No missing-registration cohort established; 127 remain. Two Firecrawl credits based on crawl receipts, 0 AI; parent 8d46de44-682d-44e0-ba0e-9270d9eda6de closed (ledger zero), signed page reads est US$0.002. 
- Exact missing-course absence classes: 8 not_on_this_page, 93 open (77 identity,16 evidence), 26 without outcome, unlike §4c 16/94/17 (9 stale outcomes against already-filled courses; no manual outcome edits).
- BLOCKER (overlapping) · Melbourne · English · 127 · no-route · English Admit now B6 not live; 5 positives not established · S2-Build · release 105 B6. 
- NEXT: keep Melbourne claim; per exact 104 link-first and five mismatch groups, inspect changed refind previews and current course/central programme family; exact 18 bound own entry companion selectors and 5/1/1/1 current proof cases; no repeat unchanged false negatives. Post one cumulative handover or complete group blockers then close. No draft/version/reader rule/activation, admission or consumer gain.
