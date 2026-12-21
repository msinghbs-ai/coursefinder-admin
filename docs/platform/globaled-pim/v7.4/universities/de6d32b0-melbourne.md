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


## EN section — EN-19 · 21 Dec 2026, 15:07:03 AEDT · closed with blockers (COORD EN-18)

21 Dec 2026, 15:07:03 AEDT · EN-19 CLOSED with blockers, 313/440, 127 open/settled gaps. 109 exact L3 previews: 50 no_proven_page, 28 conflict, 9 already_proven, 22 would_rebind; 3 current 2027 bindings retained (receipts 439921/439923/439925; not canonical link admissions), 4 current rebinds read-again still mismatch; 5 old-year proposals rejected. Signed 2027 own pages show 10 unavailable to new entrants; 8 historical settled-on-copy classes (1 overlaps), not applied to current copies. Five missing entry captures (3 listing redirects) + six changed selected-view captures, 11 actual child credits, both windows closed. Job d0c22f3d: 6 exact IELTS extractions, 0 D74 acceptance (international_view=false, minimum proof false or block incomplete). No draft/switch/English receipt or gain, B6 unavailable. 127 per-key checks added below; no source marked only for checked current applicant scope or historic verified-negative copy.

- Claim 440 active / 313 English filled / 127 gap; closing FIELD-COVERAGE-ALL 440/313/127, READER-STATUS 35 rows (Melbourne fee/intake current); module snapshot fees v59 / intakes v56; no English pointer. FIELD-PICTURE.sql lacks English classification, so use field census and absence rows (8 prior settled-on-copy, 93 open, 26 no outcome at claim). No draft, test-only case handover, activation, writer, English receipt or consumer data claim.
- 109 exact previews were 104 absent canonical URL + 5 mismatch. Five older-year proposals refused by GOLD2 (058839G 2018, 093579J 2021, 099422D/073112K 2023, 046262J 2020). 22 signed page texts 52b56afb-c110-4e2a-b6d8-5a204541793a: 10 no entrants (nine discontinued + one re-enrol only); two medical records 119130B/119131A n/a and no entry section. 7 guard passes from remaining current proposals: apply only 037229G,093583B,089359M (2027 exact non-discontinued own handbook without selected-view selector); bound IDs 3e37e733/6ef7010f/de84ed06 and refind binding receipts 439921/439923/439925; canonical course_url still null. No link-only writer authorised in EN lane; don't count as official-link admission. Study overview 056965F and 118471M both view labels (not bound); 079646J GOLD2 refused title/identity. 4 existing current 2027 canonical URLs pass guard but explicit rebind says read again, status still mismatch: 046262J c7db64d7, 073112K 5d64d00c, 093579J 1ae5faf3, 099422D 59ad8b77. Do not force binding/status.
- Existing exact linked entry text job 808f3fb0 (5); five previously missing linked companions captured, 5 credits: mr-faprod 34875b2e (generic Band 6.5 not named test), b-fadance d537cfdb (Level 1 only) signed 15602eca; 546aa/gc-cs/bh-envs redirects list-available, not course entry. Window 826368e2 closed. Current 14-item fields job a1d33d8c, only 3374f264 extracted 6.5/all6, international_view false. All other no IELTS label. 
- Six exact changed view capture jobs, validated active click steps, 6 credits, window ad6fb092 closed; signed a985f408 / fields d0c22f3d build c769bd8e2940: 006670B 88fdbb86; 026666K 2d230c4b; 056957F fd939a67; 056965F eabf2989; 061951C 95221d7b (all 6.5, all four 6, false minimum proof); 061950D 2739f5f4 (7 overall, W7 and L/R/S6.5; proof truncated/incomplete). All 6 false selected-view proof; signed pages show both audience labels. No qualification cases, no automated outcome writing. B6 still not live. 11 child credits (parent ledger zero); no AI.

### Exact gap register (127 disjoint keys; full source address, evidence ID, status and date in Sheets)
- source/identity (50): 003626G, 007306C, 0100878, 0100967, 022054D, 027900G, 037218K, 045957G, 053177C, 053178B, 056410G, 056966E, 057850J, 059250F, 061225M, 061957G, 061968E, 066157M, 069663B, 069665M, 069831B, 075491M, 075493J, 075500D, 075504M, 075506J, 077472J, 079645K, 079647G, 079649F, 079650B, 079651A, 080338M, 081322M, 085429A, 093003E, 093574C, 093575B, 093576A, 093577M, 093581D, 093588G, 096346B, 097031B, 098270A, 098271M, 098272K, 107110E, 112851C, 119129F.
- binding/link (7): 006666J, 0100137, 037232A, 056959D, 064990E, 094124K, 094125J.
- engine proof (6): 006670B, 026666K, 056957F, 056965F, 061950D, 061951C.
- not_on_this_page (existing register) (7): 007317M, 014798G, 061958G, 066156A, 080605G, 099323G, 099324F.
- layer4 (29): 024749A, 035407K, 041630G, 041631G, 045530B, 045531A, 045532M, 045960B, 049410M, 056280B, 059231J, 061949G, 061961A, 064484A, 064486K, 075492K, 075503A, 078389G, 079646J, 085608J, 092760J, 092764E, 092765D, 093417E, 093580E, 094127G, 094597K, 094862J, 112852B.
- scope (6): 037229G, 089359M, 093583B, 118471M, 119130B, 119131A.
- binding/source (3): 046262J, 073112K, 099422D.
- scope/audience (8): 055075D, 061967F, 085950F, 091556K, 093578K, 094126G, 121351D, 121407D.
- not-applicable evidence; catalogue status held (10): 056960M, 058839G, 059249K, 061954M, 061955K, 061956J, 065917F, 065918E, 075321G, 085431G.
- binding/scope (1): 093579J.

### Blockers (abbreviated owner/return)
- BLOCKER · Melbourne · English · 127 missing · no-route · B6 not LIVE; a1d33d8c/d0c22f3d zero accepting proofs; no English-only writer · COORD/S2-Build · English route LIVE (not other field run)
- BLOCKER · Melbourne · English · 50 source/identity + 7 existing binding-only + 29 conflict/identity · layer4 · 109 exact refind previews (50 no proven, 28 conflict, 9 already proven, 22 candidates); no eligible current own-course identity for unresolved keys · Layer 4 / S3-FieldConfig-EN · exact current own offering proved (not an institutional no-source verdict)
- BLOCKER · Melbourne · English · 4 current exact mismatch (3 redirect to listing, 1 generic test) · engine · 52b56afb, a1d33d8c; L3 guard pass + explicit same-URL rebind returned read again; pinned current 2027 but still mismatch · S2-Build · binding/identity parity
- BLOCKER · Melbourne · English · 6 new exact IELTS candidates + 8 remaining companion scope · engine · a985f408/d0c22f3d; changed selected-view capture, 6 extracted, 0 accepted; previous direct scope false negatives remain; protect view and complete named bands · S2-Build · 94(b)/102 §2/104 §2 LIVE
- BLOCKER · Melbourne · English · 6 nonqualifying own course/companion scope · layer4 · 037229G,089359M,093583B,118471M,119130B,119131A; course-specific type/test scope, no 5 positive · Layer 4 / S3-FieldConfig-EN · exact test and named components applicable to entrant
- BLOCKER · Melbourne · English · 10 own signed 2027 not available to new entrants · not-published · 52b56afb; 10 current exact signed scopes, not a manually set outcome; 7 other historical not_on_this_page outcomes · Layer 4 / source review · if later current own applicant page exists; preserve course lifecycle and historical checks
- ENGINE · S3-FieldConfig-EN · The University of Melbourne · English source binding · 4 (046262J, 073112K, 093579J, 099422D) · L3 exact current 2027 signed own course CRICOS and GOLD2 pass, older refind suggestions correctly refused, explicit same-URL course_page_rebind_v1 says read again, but coverage_course_pages status remains mismatch despite exact 2027 pin; L4 current read succeeds but cannot qualify English; reconcile the binding status from signed identity without forcing table edits or swapping to older editions · 52b56afb; c7db64d7/5d64d00c/1ae5faf3/59ad8b77; a1d33d8c · Engine-EvidenceRefresh / 104 §4 / 105 B2 · 21 Dec 2026, 15:07:03 AEDT
- ENGINE · S3-FieldConfig-EN · The University of Melbourne · english · 6 (006670B,026666K,056957F,056965F,061950D,061951C) · L2 fresh captured exact companions with existing validated international click actions; same current build L4 extracts IELTS named four bands on each, but all international_view=false (both view labels remain), five equal named bands have minimum_proved=false, unequal writing 7.0/other 6.5 proof truncates inside parentheses and block_incomplete=true. Preserve audience guard; prove actual selected view and complete named-band clause, not overall-only promotion · page_text a985f408; fields d0c22f3d; 88fdbb86/2d230c4b/fd939a67/eabf2989/2739f5f4/95221d7b · release 94(b), 102 §2, 104 §2 · 21 Dec 2026, 15:07:03 AEDT

### Register verification
Melbourne 2027 E487:J487/L487 and A1075:L1203 (127 course rows); Melbourne entry 2027 A1073:L1097 (17 no-source/checked-copy records + 6 exact proof holds; global English only, no invented India/Nepal academic scores); Field Configuration AU53 H15. Read back 129/25 rows and WRAP formats. No browser visual render. 8 prior negative outcome records mirrored with historical dates/IDs (085431G also new signed discontinued record). No direct DB outcome writes. Consumer status not attested for binding receipts (canonical link remains null and no English admission).

- 21 Dec 2026, 15:07:03 AEDT · Melbourne / English · Exact current own-course 2027 handbook title/CRICOS is not enough to prove an active admissions offering: signed 52b56afb has nine explicitly discontinued courses plus 058839G no further entry. Five old-year refind proposals correctly refused; three current bindings 439921/439923/439925 are not canonical link receipts. Same-URL L3 rebind may say read again but still retain mismatch (four exact 2027 IDs); check status. Six changed selected-view captures (d0c22f3d) still show both labels and false audience: five equal named band tuples fail minimum proof, writing-7 exception truncates at opening parenthesis. Do not manufacture five qualification cases. Mark exact 17 no-current-entrant/old checked-copy records in both Google tabs; keep historical negative distinct from current applicability and do not set DB outcome. Use child crawl credits (11), not parent ledger zero; close windows.

Next: Swinburne English per EN-18, board row 8. Reopen Melbourne only with LIVE route/proof/identity changes or genuinely proved current applicant source.


### 21 Dec 2026, 15:26:03 AEDT · S3-UniAdmit changed-link admission preflight (no request)
New bindings at 15:00:58 AEDT, active exact 2027 handbook URLs, canonical course_url null: 089359M / 4bb9b6de-c07d-418c-b3de-a74a87cc40ad / de84ed06-b082-4fa3-9b34-2a7eebf0f801 / https://handbook.unimelb.edu.au/2027/courses/mc-bamktg; 093583B / f1a4fe2e-f245-4959-9edf-f3ea4fc3d5e7 / 6ef7010f-2c47-4f28-9f4a-5a714f24a8f2 / https://handbook.unimelb.edu.au/2027/courses/b-fadance; 037229G / 6b3d7370-d9da-4b6a-92aa-144066eb78e6 / 3e37e733-626e-4960-b01d-6e5f00715826 / https://handbook.unimelb.edu.au/2027/courses/bh-agr. Current fields_v1 job a1d33d8c-3420-4c55-b5a9-d82cc8bb120b signs own singleton CRICOS on all three, but international_view=false on all three. UA-20 §4 requires a current signed identity/address/international view before a chosen-links request; no claim of domestic-only source or source absence. FIELD-PICTURE links 202/158/0/18/62/0, fees 321/1/0/68/50/0, intakes 59/0/0/313/68/0. No eligible canonical link request under existing guards; three remain with main FieldConfig for actual international applicability/selected-view proof via declared route (or COORD's explicit safe decision on handbook audience). No replay, direct write, or gain; binding receipts are not canonical link receipts.
