# FI — COORD-20261206-286 Newcastle fee recovery, 6 December 2026

Operational checkpoint at 21:08 AEDT. S3-PILOTS; direct data authority D40/D57/D64/D69, expiring 12 December 2026 23:00 AEDT. No release, schema, settings, module activation or consumer contract changes.

## Retained result

Newcastle: 457 active courses; courses with active 2027 provider tuition increased from 194 to 202. Eight new annual AUD fees, 80-unit load:

| CRICOS | Annual AUD | Receipt |
|---|---:|---:|
| 0100761 | 53,735 | 103865 |
| 0100265 | 53,585 | 103866 |
| 0100135 | 50,615 | 103867 |
| 0100474 | 47,135 | 103868 |
| 0100479 | 49,000 | 103869 |
| 0100472 | 45,250 | 103870 |
| 0101396 | 45,760 | 103871 |
| 0100759 | 43,905 | 103872 |

Each course's own stored page explicitly pairs its complete CRICOS with the university programme code, and its indicative amount agrees with the corresponding programme row in the official 2027 international schedule. Some schedule CRICOS numbers lack a leading zero; no number was repaired or padded. Identity uses the explicit programme/CRICOS crosswalk.

Exact batch rehearsed through live triggers and MDG claims, rolled back deliberately, then committed. No claims held; all eight inserted rows retained active. Existing manual-lock, identity, year and one-current-fee triggers remained enabled. Before-active-fee snapshots and source/identity evidence are in each receipt.

## Publication and limits

gdam_publish_v1 revision 1796551418626 requested, acknowledged and advanced all eight course heads. fee_readback_v2 returned showing for all eight; its implementation checks both public.website_v3_course and public.zoho_v3_course for matching year and amount.

This is database v3 lookup verification, not proof that external consumers have ingested their stored feeds. Validator outcomes 50944–50951 remain cannot_validate / consumer_not_showing: course, source, evidence and refresh match; v3 shows the value, but stored Website/Zoho feeds still carry 22 November timestamps. Relay FI-20261206-NEWCASTLE-GAINS-1004 reports STORED_CONSUMER_SYNC_STALE to COORD/DEVC. No replay of the eight admissions is required.

## Draft and holds

Newcastle mapping v6 is draft; check.ok=true; all blocks other than fee_schedule and sources equal v5. Entry/AER2 content preserved. Eight crosswalk fixtures and two HDR schedule sources are recorded. No activation.

Science Advanced 0100473: own page evidence 25baf0ed-60eb-4345-8c99-df5d22dac74c prints AUD42,940 with no explicit fee edition; 2027 international schedule programme40166 prints AUD50,110. No canonical 2027 fee written. C39 review f5e2505a-6712-464b-8336-1d1ce23c06a4; audit event104168.

Same-CRICOS differing programme/cohort prices remain held for 029749E,102643E,001603J,095151K,023103C,032796E,018786B,032765A. No arbitrary selection of a teach-out/current price.

198 Newcastle research gaps require commencement scope, source registration and exact layout qualification. Two newly acquired official English-language HDR schedules:
- commencing on/before2February2027: evidence ea6732d4-09f7-49a6-b9f6-d1e3a0001d3c; SHA256 b01cc4afa82669299a98266e40bb494fc37eb759ae558aabd033857b7079573b.
- commencing on/after3February2027: evidence13fb6396-597a-40a8-9a52-bd5099490d25; SHA256 e07d109616ec341fcccdbafa13e17bcd6db0b000a59c4d5407adaa6b8a94c443.

The new-cohort scraped table carries conflicting amounts under shared low/high-cost CRICOS in Politics/Psychology Science; do not flatten to four universal fees. Clinical102244J is separately printed, but no source registration or activation was manufactured.

## Execution and spend

Concurrent S3-PILOTS executions were detected and ownership reconciled by relay. This execution handed UTS back to the other FI writer without canonical mutations, then owned Newcastle fees; now progresses Deakin fees only. ENG, AER, FIB and AER2 ownership preserved.

Own jobs: UTS65f686e4 fields17 +805eccb9 text17; Newcastle add5395d text2 (binary PDF output unusable),250e68df pdf_tables2 (UG parsed, PGCW geometry retained with header/column-edge refusal),00a8ff1c HDR text2,d47c35cb Science text1. All settled. Reader estimated USD0.0205; actual billing not asserted. Firecrawl Newcastle4 credits across two newly captured sources; own AI calls0. On-demand windows4fb98ebb and2c2e4262 and both capture windows closed.

Lessons: reuse identical hashes before rereading; page_text_v1 does not extract native PDF text; distinguish job status ok from usable content; preserve exact programme crosswalks rather than padding CRICOS; compare each apparent gain against existing canonical data; projection readback and stored consumer feed freshness are separate.

Continuation: Deakin252 active /205 with2027 fees,47 gaps; reader a67c9c8b-3e5f-4b64-8720-fd7980976b1d over retained guide plus23 unread bound snapshots, scoped window8ed4ff55-c70f-432d-b9b4-13ec4fdd3a8c. No new capture or AI. Continue exact source-backed university batches; do not duplicate UTS/RMIT/Canberra/ENG work.


## 21:19 AEDT addendum — Deakin and Adelaide

Deakin: 252 active courses; 2027 tuition coverage205→206. All47 initial fee gaps compared with retained guide5157994e (no exact matching code among47), plus24 stored-text results. Graduate Certificate of Fine Arts121187M, own 2027 international page bd51d1e8-45e3-4e96-9897-387a5f4568be (SHA6797edfaa99761a8b7b0bec9f269947ffa688c1d0b247e164b88ca5d354cb394), supports AUD20,400 total for4creditpoints within one academic year. Not an annual fee. Rehearsed and committed rowfd733bf4-2192-42b5-8093-af85d71b5352,receipt104273. Publication revision1796551850390 acknowledged1/1; both v3 lookup functions show the exact fee. Validator51456 still cannot_validate consumer_not_showing owing to stale22November storedfeeds.

Same source batch also delivered9 exact2027 DUELI starts for course028769J, all at verified Burwood campus97d9d2a1-75df-4410-83e6-497550654e2c. Stored own international page3a198f8d-4523-4612-bdc4-f3871aa7efd0, SHA1553f0f64bc423a89362b2223d994f06398438639160a222fc0bc01322d20d46, explicitly labels the table2027 and its columns INTAKE / ORIENTATION / START DATE / END DATE. Read START DATE only:

| Intake | 2027 start | Receipt |
|---|---|---:|
|1|11January|104545|
|2|15February|104546|
|3|22March|104547|
|4|27April|104548|
|5|31May|104549|
|6|12July|104550|
|7|16August|104551|
|8|27September|104552|
|9|8November|104553|

Exact batch rehearsed and rolled back before commit. Nine pre-existing year-null month rows preserved. Nine new dated rows cover one additional course, not nine courses. Publication revision1796552137174 acknowledged1/1; all9 intake readbacks show. All9 receipt validations still cannot_validate consumer_not_showing due storedfeed freshness, with v3 showing.

Deakin residual46 fees have individual non-terminal audit dispositions under msg FI-20261206-DEAKIN-DISPOSITIONS-1019:21 no bound stored exact-course source;23 exact code not proven on retained page;1 domesticCSP/relatedHonours scope;1 own source prints no fee amount. These are recovery holds, not terminal assertions that2027 prices do not exist. Deakin v9 is draft with delivery fixtures; all existing mapping blocks unchanged. Schema check passes, not semantic qualification or activation. Annual-only fee regex and year-scoped DUELI table support require qualification before routine execution. Reader a67c9c8b completed24/24,0failures,estimatedUSD0.012. No Deakin Firecrawl/AI. Window8ed4ff55 closed.

Adelaide COORD-289: map18275a0d stored4999 on-site URLs after /study/ include filtering, but only5 plans. Live map-store tests the active mapping regexp literally; fees/intakes v8 still has unresolved {year}. Low plan count therefore does not prove an incorrect /study/ root. Current official /study/ links Doctor of Philosophy to https://adelaide.edu.au/study/degrees/doctor-of-philosophy/ (no year or /int/), while retained artifacts use legacy /study/degrees/2027/<slug>/int/. Correct discovery include is /study/degrees/, covering both forms. Initial narrower /2027/ suggestion was explicitly corrected in relay FI-20261206-ADELAIDE-PATH-CORRECTION-1015.

Adelaide v13 cloned latestv12 under provider mapping lock, changing only url_pattern to accept numeric-year legacy international and current canonical degree URLs. All other blocks including AER2 entry preserved. Draft schema check passes; current qualification sample count1, so no semantic qualification or activation claimed. No paid remap. Raw rejected URLs are not retained by map-store; two domestic scholarship URLs were wrongly classified as english_policy by broad word matching and are not accepted policy evidence. Relays FI-20261206-ADELAIDE-MAP-1014, PATH-CORRECTION-1015, DRAFT13-1016 preserve findings.

Own cumulative retained delivery at this checkpoint:9 new2027 fee rows across9 courses plus9 new dated intake rows on1 other course. All18 show through v3 lookup/readback; external stored-feed acceptance remains open.

Next: UWA98 residual fee gaps (334 active/236fee-covered). Exact stored list sources INTUG c07fea77, INTPG77dbb557 and INTHDR157745bf already read. Reuse6 same-hash snapshots; existing container joba1726409-2be3-4a7c-9736-4b8b6ee4cfa5 reads34 unseen retained snapshots from40distinct bound artifacts. Scoped window8c8572fd open while job settles. No UWA Firecrawl/AI. Preserve C87: no hand-written UWA intakes.


## UWA residual fee batch — 6 December 2026, 21:30 AEDT

Audited all98 fee gaps at334 active courses. Container page_text job `a1726409-2be3-4a7c-9736-4b8b6ee4cfa5` settled34/34, zero failures; six identical stored hashes reused. No fresh Firecrawl or AI. Reader estimate US$0.017, not an invoice. Request `8c8572fd-b7b4-432e-9c1d-21b1f5f68e36` closed.

Sixteen new2027 international fees retained, coverage236→252/334. Own bound official pages explicitly pair full CRICOS and UWA programme and say Status Available. Rates are printed by the registered2027 fee lists, source `b1a00c4c-eea7-4639-92fa-4755d8c20bc7`. Annual basis is48creditpoints. For the two24-point courses, retain the explicitly printed annual rate; do not misstate it as the course total. Six suffixed-programme cases retain all exact list variants; all variants under each programme have the same annual amount. No differing-price HDR area inferred.

| CRICOS | UWA programme | Annual AUD /48points | Course points in list |
|---|---|---:|---:|
| 095412E | 21360 | 52,900 | 24 |
| 0101328 | 42630 | 54,100 | 96 |
| 0101919 | 91590 | 51,600 | 192 |
| 033773D | 00840 | 50,300 | 252 |
| 088238F | 21350 | 52,900 | 24 |
| 0100157 | 12590 | 51,200 | 144 |
| 047155D | 20560 | 52,900 | 48 |
| 083868E | 21520 | 52,900 | 48 |
| 088236G | 21550 | 52,900 | 48 |
| 0100266 | 62560 | 55,300 | 96 |
| 083850D | 71550 | 49,300 | 72 |
| 083274J | 40610 | 55,100 | 96 |
| 103502K | 42660 | 56,400 | 114 |
| 086296A | 21540 | 49,700 | 120 |
| 069311D | 11580 | 43,400 | 96 |
| 083878C | 12540 | 45,200 | 96 |

Committed after rolled-back rehearsals. Receipts105213–105222 and105477–105482; publication revisions1796552754751(10/10 ack/head) and1796552899731(6/6). All16 fee_readback_v2 showing in both Website and Zoho v3 SQL lookup functions. Validators match course/source/evidence/refresh, but outcomes52792–52801 and52804–52809 remain cannot_validate consumer_not_showing because stored Zoho is22November. First ten stored Website snapshots refreshed6December10:26UTC and nowshow; second six stillstale at their check. No HTTP/UI or full stored-consumer success claimed. Do not replay valid admissions to repair sync.

All82 residuals have per-course non-terminal dispositions under `FI-20261206-UWA-DISPOSITIONS-1034`:46 generic research pages lack complete fee-area/CRICOS crosswalk,16 no bound retained exact source,15 own programme/CRICOS pair notproven,4 official unavailable pages(including explicit notavailablein2027),1 pageonlyAvailablein2023. These do not assert unpublished2027fees or close the lifecycle records. Source IDs/hashes/quotes and next actions retained. Draft UWA v8 adds only16delivery fixtures; other blocks equalv7, including ENG and SCH2. Not semantic qualification or activation. C87: zero hand-written UWA intakes.

**Cumulative this execution:**25 newfees plus9datedintakes =34canonical rows across26distinctcourses. All lookup readbacks show; stored-consumer validation remainsopen. Own Firecrawl4credits(Newcastle), AI0, accumulated reader estimateUS$0.0495, actual invoiceunknown. University work continues; this is a checkpoint, not CLOSE.


## Sydney whole fee/intake gap cohorts — 6 December2026,21:40AEDT

655active courses,264→265with2027fee;315→317withdated2027intake in canonical tables. Audited391fee gaps and340intake gaps. Read53previously unread retained fee-source snapshots, reused67samehash sources; intake cohort reused73 and read1additional. Jobs `da07dbf8-754b-42cc-b796-009cd13f4a3b`53/53 and `72c4296f-2095-4ae3-a381-bb6669a82031`1/1 settled zeroerrors. Window `56e6b5d0-e46b-4332-8b3d-c8864dce5553` closed. ReaderestimateUS$0.027,FC0AI0.

**Onefee delivered to both v3SQLlookups:**086047G GraduateAcademicSkills, AUD2920TOTALfor5weeks; admin300/material150separateexcluded. Ownsource9bc47d7d sha46f474ea8703ff95e3fe99c7178fdf302d460287aa3c0db654488fbc38a17f28 explicitlyprints2027coursefees,tuitioncolumnandCRICOS. Receipt105902,row25155275-bce3-4a16-b2d5-1bd4506361a3,publish1796553356847ack/head1/1. Validator52824 remainscannot_validateconsumer_not_showing oldNov22storedfeeds; course/source/evidence/refreshmatch.

**Nineintakes committed, publication pending:**083314F DirectEntryCourse seven distinct2027starts(8March,19April,24May,5July,20September,25October,6December);086047G two(24May,6December). DECprogramme-durationoptionspreservedinlabels,notduplicaterowsforsamedate. Ownsource8125bda8 sha0ab36a9516ac46823431a56992452b46be2d4f86e189fd9189a2d257a1d4aed9 andGASsourceabove. ExactStartdatecolumnused; no enddate/paymentdeadline/campusinferred. DEC25printed08Oct2026paymentdeadlinefor6Dec2027 is inconsistent andnotimported. Receipts105918–105926. Three normalpublish attemptsreturnedbusy_queuedbecauseone sharedsearchwriterlock; revisions1796553457019/1796553510177/1796553560436ack0. Initialintakereadbacks9not_showing, no deliveredsuccessclaim. Existingpublishowner notified FI-SYDNEY-GAINS-1105; no lock reset. Continue afterwriterstatechanges.

**Eleven guidefee candidates held:**registered retained2027internationalguide asfee schedulecc44ee14-205b-48ea-b6fd-2fe900b7e129 underCOORD286; no moduleactivation. ExactCRICOS/fee cells sharebaseline in ruledcode[242.4,273.8]andfee[336.8,377.5]columns; all repeatedcodefeevaluesagree. Genericpdf_tables remainsunparsedstray38onrightpagecolumn. Exactwholebatch rolled-backrehearsalhitexistingidentitygate:`fee_source_identity_proof_v1`requiresapprovedsourcequalification/enrichmentgate. Onebadboundexact_title rowbecameunverified, soentire11rolledback; **zero guidefee rowscommitted**. No gate,permission,qualificationorclaimsettingwritten. Existinggovernedownerneedsqualifysource; draftcontainsallcellproofs. Preparedcodes083633B,093857C,107888K,115416J,108334C,115417H,068569G,083109M,107885B,000705M,117213D.

390residualfee dispositions:256noboundretainedexactsource;104ownCRICOSnotproven;16empty/unavailabletext;11guidesourcegatepending;1domesticSCA;1explicitfeeamountwithoutyear(086045J);1DECfivecourse-durationtotalfees(C77),noonepricepicked.338residualintake dispositions:259noboundretainedsource;76ownCRICOSnotproven;1ASASsourceprintsno2027start;1MPhilEngineeringlinkonly‘Checksemesterstartdates’,noRuleBperiod;1**093743Bexplicitlyceasestonewstudentsfrom2027**,lifecyclereconciliationlefttoowner. Technicalholdsare nonterminal; onlytheexactnewstudentclosurehaspublishedterminalproof. Dispositions underFI-SYDNEY-FEE-DISPOSITIONS-1059 andFI-SYDNEY-INTAKE-DISPOSITIONS-1101.

Sydneyv13draftaddsFI deliveryfixturesonly,allotherblocksequalv12(AER2/ENG/SCH2preserved). Notgenericqualificationoractivation. ROADBLOCKrelayFI-SYDNEY-ROADBLOCK-1048,GAINSrelayFI-SYDNEY-GAINS-1105.

Cumulativethisexecution:26newfees+18datedintakes=44canonicalrows/28distinctcourses.35rowsverifiedinbothv3SQLlookups;9Sydneyintakesawaitsharedpublisher. Storedsyncvalidationremainsopen. FC4credits,AI0,readerestimateUS$0.0765;notinvoice. WorkcontinuestoMacquarie295uniongapcourses,165retainedsnapshots,35unreadscheduled+130hashreuse;nooverlapotherFIexecutionUTS/Curtin/UWAintakediagnosis.


## Sydney publication recovered and Macquarie batch —21:49AEDT

At21:43AEDT, observed sharedsearchwriterlock released. Normalpublish retry1796553750297ack/head2/2. All9SydneyCETintakes nowshowinbothv3SQLlookups. Validators52853–52861matchcourse/source/evidence/refreshbutremaincannot_validateconsumer_not_showing oldstoredfeeds. PriorSydneypublicationpendingstatementissuperseded. All44newrows/28courses nowshowinbothv3SQLlookupfunctions. No HTTP/UI successclaim; no rowreplay or lockreset.

Macquarie381active,90fee-covered,122datedintake-covered; whole291fee+259intakegaps(295distinctcourses). Read35unreadretainedsources,130samehashesreused; job81fd4506-079d-47e1-b6e7-2a13ecf2936a35/35zeroerrors,estimateUSD0.0175.550typedfielddispositionspersistedFI-MQ-DISPOSITIONS-1114. Historicalhandbooks(2018/2019/2026)anddomesticviewsdonotprove2027internationalvalues. No newcanonicalrowsfromthatbatch. DraftMQ11requiresInternationalFee-payingdirectlybeforeEstimatedannualfeeandselectedcourseyear(`lookingtostartmycoursein2027`);16domesticnegativeand2existingpositivefixtures. Otherfieldblocksunchanged;notactivatedorqualified.

Newofficialsourcecapturedonce: [2027OnshoreInternationalStudentGuide](https://www.mq.edu.au/__data/assets/pdf_file/0003/1366203/2027-Onshore-International-Student-Guide.pdf). Crawl b3842abb-58a6-43c5-a667-2a0cb3f20907 used**32actualFirecrawlcredits**,not5reserved. Evidence1eedb952-beb1-41a9-a0aa-23bf49155722,shaad3e85051cb7da3a579f503c2dae436b8f4c6980356d54cda9e5266bf67718bd. SealedHTML.gz derivedfromPDF,reader aaeb0f20-ecad-497a-96fa-d7d6237dfe93done1/1,71911charactersandfulltailpresent,nottexttruncated. Existingwindowceb29ece-659b-405d-b579-b0fce952064cclosed. Capturechildrequestf3f32f7b-0d14-4bb7-b5e9-e7e54cde93f6usesseparateledger;verifyitsautoclosewhenreconciling,notouterrequest0credits.

Guideexplicitly2027onshoreinternational,butpublishedFebruary2026.58missing-feecodespresent:26owncode+singlepriceonownrow;32onlyidentity/double-degreelist,noexactprice. **26candidatesareheld,notqualified/READY/admitted**: source131feb21-420e-4138-a3dd-a51b3b8a0cd4registeredundermandate286,governedqualification/enrichmentgatepending; currentavailability/edition,C39conflictsandcorrectbasisneedqualification. No rateborrowedfromnextcourseorcombined-degreecomponents. MQ12addsfee_schedulefixturesonly; allotherblocksequalv11.26cases:

- 001396M: printedAUD51000, sourcequalification/edition/basisheld.
- 027373D: printedAUD63500, sourcequalification/edition/basisheld.
- 030053E: printedAUD51000, sourcequalification/edition/basisheld.
- 037303B: printedAUD63500, sourcequalification/edition/basisheld.
- 060724M: printedAUD45700, sourcequalification/edition/basisheld.
- 067848J: printedAUD45600, sourcequalification/edition/basisheld.
- 067858G: printedAUD45600, sourcequalification/edition/basisheld.
- 075265K: printedAUD63100, sourcequalification/edition/basisheld.
- 080284J: printedAUD46300, sourcequalification/edition/basisheld.
- 083781A: printedAUD46500, sourcequalification/edition/basisheld.
- 083800C: printedAUD46900, sourcequalification/edition/basisheld.
- 084700K: printedAUD46900, sourcequalification/edition/basisheld.
- 085296J: printedAUD30900, sourcequalification/edition/basisheld.
- 086079K: printedAUD46900, sourcequalification/edition/basisheld.
- 090596K: printedAUD42000, sourcequalification/edition/basisheld.
- 097386G: printedAUD40800, sourcequalification/edition/basisheld.
- 097429B: printedAUD46900, sourcequalification/edition/basisheld.
- 099143M: printedAUD46300, sourcequalification/edition/basisheld.
- 099150A: printedAUD43900, sourcequalification/edition/basisheld.
- 099151M: printedAUD49900, sourcequalification/edition/basisheld.
- 099172F: printedAUD46300, sourcequalification/edition/basisheld.
- 099295F: printedAUD37900, sourcequalification/edition/basisheld.
- 113700K: printedAUD43900, sourcequalification/edition/basisheld.
- 117247E: printedAUD39400, sourcequalification/edition/basisheld.
- 118458H: printedAUD39300, sourcequalification/edition/basisheld.
- 118464K: printedAUD45000, sourcequalification/edition/basisheld.

NewguidefielddispositionsFI-MQ-GUIDE-DISPOSITIONS-1125supersedeearliertechnicalsourceholdsfor58feeand38intakecases. Month-onlyintakesremainwithoutguessedday; exactapplicable2027calendar/RuleBproofneeded. ELP097293BownCRICOSpageexplicitlylinksDatesfees; linkedpageprints2027tuitionAU600/WEEKandAU270enrolmentseparately,butownmainpageprintsnoamountandlinkedcalendarisonly2026. Exactlinkedprogrammefeejoinqualificationheld; noannualisationor2027dateyearroll.

Cumulativeatthischeckpoint:44newcanonicalrows/28courses,allbothv3SQLshowing;storedsyncvalidationstillopen. OwnFirecrawl36credits(4Newcastle+32MQ),AI0,readerestimateUSD0.0945,notinvoice. MovingtoUOW256active,86fee+177intakegaps,199unioncourses,163retainedsources;17newreadssubmittedand146hashreused. No newsource/permission/moduleactivationorlockchanges.


## Wollongong whole cohorts —22:02AEDT

256activecourses; initial170with2027fees,79withdated2027intakes. Whole86fee+177intakegaps(199unioncourses),163retainedsnapshots:17newreads+146samehashreuse. Job59b1f241-59ca-42dd-87cc-c6da43e29238done17/17,zeroerrors. Two retainedschedulehashes readonceeach in3209bff3-798b-45bb-8530-d7111ab1444b(2/2);184artifactIDsallpointtooneidenticalMarkdownhash,not184readerdispatches. NoFirecrawl/AI; readerestimateUS$0.0095. Windowa7f791df-37c6-4802-b71b-e051ba043ed7closed. MQcapturechildf3f32f7b-0d14-4bb7-b5e9-e7e54cde93f6confirmedautoclosed10:44:58UTCwithactual32credits,separatefromouterrequest0.

**50datedintakerows across27newlycoveredcourses:** ownfullCRICOSinboundpageandbounded2027sessionsectionwithInternationalapplicationrow. Exact‘Sessionstart’1March2027(Autumn)/26July2027(Spring),not2026default/dropdown,census,recess,orientation,endordeadline. No campusinferred; existingundatedrowsretained. Rolled-backrehearsalthencommittedreceipts107556–107605,publish1796554365578ack/head27/27. All50readbacksshowinbothv3SQLlookupfunctions. **All50receiptsVALID/matches**,outcomes53175–53224,includingstored-consumercheck. Datedcoursecoverage79→106/256,150stillmissing. SourcePDFrowandsemesterboundariesnevercrossed; aninitialSQLregexdiagnosticspannedAutumnandSpringandwasdiscardedbeforeanywrite. Finalper-rowguardrequiresoneandonlyoneownyear/sessionheaderinsidequotedsection.

| CRICOS | Retained2027startdates |
|---|---|
| 104749A | 2027-03-01, 2027-07-26 |
| 094538K | 2027-03-01, 2027-07-26 |
| 099680G | 2027-03-01, 2027-07-26 |
| 091515G | 2027-03-01 |
| 083839K | 2027-03-01, 2027-07-26 |
| 105701J | 2027-03-01, 2027-07-26 |
| 083833E | 2027-03-01, 2027-07-26 |
| 083343A | 2027-03-01, 2027-07-26 |
| 083339G | 2027-03-01, 2027-07-26 |
| 102892K | 2027-03-01, 2027-07-26 |
| 016108A | 2027-03-01, 2027-07-26 |
| 081894G | 2027-03-01 |
| 109393F | 2027-03-01, 2027-07-26 |
| 102893J | 2027-03-01, 2027-07-26 |
| 031274F | 2027-03-01, 2027-07-26 |
| 083346J | 2027-03-01, 2027-07-26 |
| 0100651 | 2027-03-01, 2027-07-26 |
| 103038G | 2027-03-01, 2027-07-26 |
| 094220K | 2027-03-01, 2027-07-26 |
| 083340D | 2027-03-01, 2027-07-26 |
| 102891M | 2027-03-01, 2027-07-26 |
| 118189B | 2027-03-01 |
| 000612E | 2027-03-01, 2027-07-26 |
| 068533J | 2027-03-01, 2027-07-26 |
| 097266E | 2027-03-01, 2027-07-26 |
| 089656B | 2027-03-01 |
| 081898D | 2027-03-01, 2027-07-26 |

**OneprintedSESSIONfee:**097853G GraduateCertificateBusinessAdministration, UOW2133, AUD12972commencingsessionfee. Receipt107654,row01173212-8131-4cb5-86e8-57edfb091756. Official2027scheduleevidence0015e00e-6cfc-4aa8-a7af-e54af6bf2cec,shaf9461d787e66b42b766f48fb6ab77e7e695eb1352503241340e7b61d58a63672; ownpagea0efc2f7-677a-4f11-8e2d-120c0068e5fb,shae74f1019d1d59771d0152a0a3982c31fdffc57a6004bfc8fbaa20611d9b78e8d pairsfullCRICOS/UOWprogramme. Existingprovider source5d7205e5-e97a-459e-a7fb-c03d08e815e0approved/bounded. Nosession→annualfactororassumedtotal. Firstpublishbusy_queued1796554706976; observedwriterlockreleasedthenpublish1796554910855ack/head1/1. Bothv3SQLpayloadsexactly`basis:per_session,amount:12972,annual_amount:null,annual_is_derived:false`. Validator53225matchescourse/source/evidence/refreshbutcannot_validateconsumer_not_showing(storedfeeds4December). Notfullstored-consumervalidclaim.

85fee+150intakeresidualtypedoutcomespersistedFI-UOW-DISPOSITIONS-1207. Feeholds:69noownCRICOS;10noexactfeerowinretainedschedule;3ownidentity/sourcequalificationpending;2sharedresearchcodeswithdifferingprices(092064M18264vs23208;091522J23616vs23808);1noboundsource. Intakeholds:137noownCRICOS,9noboundsource,4noownexact2027intakesection. Wrongbound094205Jnotcopiedto094206G. Sourceholdsarenotno2027publication/researchnofeeclaims.

UOWv12draftadds50intake/onefeefixturesandnumeric-endingCRICOSsupport(0100651); allothertopblocksandotherpatternsequalv11(AER2entrypreserved). Notactivated/genericsemanticqualification. RelaysFI-UOW-GAINS-1158andFI-UOW-FEE-PENDING-1212. Pendingfeepublicationstateinlatterissupersededbyverifiedretryabove.

Cumulative:27newfees+68datedintakes=95newcanonicalrows/56distinctcourses. All95bothv3SQLshowing;50UOWintakesfullyVALID,older44plusnewsessionfee45stored-syncoutcomespending. Firecrawl36credits,AI0,readerestimateUS$0.104,notinvoice. Monashwhole272fee+290intakegaps(304unioncourses),194retainedsnapshots:113newreads+81samehashreuse in12f1592f-4283-4ff5-95ba-0a0da21ffe16. Request2bdd5021-a9e4-4099-88bc-dff079d877b1OPENforMonashbatch. No unchangedtruncatedsource rereads. Workcontinues;notCLOSE.


## Monash whole cohorts —22:06AEDT

584activecourses,312fee-covered294datedintake-covered. Whole272fee+290intakegaps(304unioncourses),194snapshots:113unread+81samehashreuse;12f1592f-4283-4ff5-95ba-0a0da21ffe16done113/113zeroerrors. Request2bdd5021closed. ReaderestimateUSD0.0565,FC0AI0. Zero newcanonicalrows: 562typedfieldoutcomespersistedFI-MONASH-DISPOSITIONS-1222. 30fee-year2027candidateblocksalllackownCRICOS;27haveFullfee/FEEHELPdomesticcontext,otherinternationalfeealsowrongboundidentity. No amountacceptedbecauseyear2027existsnearby. Per-fieldholds: fees79noowncode,97noboundsource,27domesticfullfee+missingcode,31historicalhandbook,14emptytext,14noexact2027internationalfee,10texttruncated; intakes112noowncode,96noboundsource,31historicalhandbook,19emptytext,13noexact2027start,7rollingstart,7unqualifiedcourseperiod/calendar,4texttruncated,1explicit19January2026start(ClinicalEmbryology)—neverrolledinto2027.

Allscopedown-codegapcoursesreturned0eligiblefromintake_dates_plan_v3. MonashSemester1Februaryversusmain-teaching1March,andBanking/FinanceSemester1-onlyrestrictionremainheld; nocalendar/dayguess. 100000charactertextcaprequiresmeaningful-sectionreaderfixbyexistingowner; unchangedreadnotrepeated. Sourceabsence/truncationarenotterminal‘nopublished2027value’claims.

Monashv11draftrequiresexplicitInternationalfeeblock+annual48creditstatement+fee-yearbeforeamount,andaccepts7digitCRICOScodes;otherfieldblocksandotherpatternsequalv10(AERentrypreserved). Negativefixturesretained.Notqualifiedoractivated. FI-MONASH-GAINS-1225posted. Cumulative95newcanonicalrows/56courses,allbothv3SQLshowing;50fullyVALID,45storedsyncoutcomespending. Firecrawl36credits,AI0,readerestimateUSD0.1605,notinvoice. WorkcontinuestoQUT294active,112fee118intakegaps,127unioncourses;52boundsnapshots,46unread+6hashreuse;oneofficial2027schedulehashreadoncefrom174duplicateartifactIDs. No new acquisition.


## QUT whole cohorts — 6 December 2026, 22:15 AEDT

QUT had 294 active courses, with 182 covered for 2027 fees and 176 for dated 2027 intakes. Audited all 112 fee and 118 intake gaps (127 distinct courses). Container job `bc502e51-c3fc-4eb2-af4a-343282640f6a` completed 47/47 reads with no failures: 46 unread course snapshots plus one retained schedule hash. Six identical hashes were reused; 174 schedule artifact records represented one hash and were read once. No Firecrawl or AI calls by this execution. Reader estimate US$0.0235, not an invoice. Request `96423fc1-c2fc-4442-97e4-22b894da2ec7` is closed. Its all-lane AI window reported US$0.0298; that is not attributed to this execution.

Nine new fees were admitted after rolled-back rehearsals. These preserve the source's course-total or study-period basis. No annual fee was calculated.

| CRICOS | AUD | Basis | Load or duration |
|---|---:|---|---|
| 0100526 | 5800 | Course total | 40 credit points;10 weeks |
| 0100527 | 8700 | Course total | 60 credit points;15 weeks |
| 0100529 | 8700 | Course total | 60 credit points;15 weeks |
| 073922J | 5800 | Course total | 40 credit points;10 weeks |
| 012704B | 13200 | Study period | 48 credit points per study period |
| 062077K | 2360 | Study period | 5-week study period |
| 096698M | 21840 | Study period | 48 credit points per study period |
| 050556E | 13200 | Study period | 48 credit points per study period |
| 096699K | 21840 | Study period | 48 credit points per study period |

Receipts 108501–108507 and 108529–108530. Final whole-cohort publication revision 1796555581087 acknowledged and advanced 9/9 course heads. All nine fees show in both v3 SQL lookups; both consumer tuition objects are identical and preserve `course_total` or `per_session`, with `annual_amount:null` and `annual_is_derived:false`. Validator outcomes 53820–53826 and 53843–53844 match course, source, evidence and refresh, but remain `cannot_validate/consumer_not_showing` for old stored feeds. Fee coverage is now 191/294. No new intake dates were admitted.

The four English course totals also agree with their exact CRICOS rows in the retained international 2027 guide. Study Abroad explicitly states that it is only available to international students. General English preserves the course page's five-week study-period price; the guide's weekly figure was not used to invent an annual value. International Transfer fees remain per 48-credit-point study period. Source proof and hashes are in each atomic receipt and the QUT v8 fixtures.

Held GCert IT 0101555: the own 2027 page prints AUD23,400 per year for 48 credit points and a six-month course; the 2027 guide prints AUD46,800 and one year. No price or duration conversion was chosen. C39/C77 Layer 4 review `b1a2d668-10da-401e-ab4a-fd338fa1dcee` holds this disagreement. Research ranges and Legal Practice alternatives also remain held. Paramedic Science prints domestic CSP only, not an international fee.

Five bound sources are hubs with incidental CRICOS codes in listing cards: 0100528 (English/pathways hub), 083019B (Communication), 020315D/043548G (Science), 116309D (Courses). These were not admitted as own-course proof. LINK was notified in FI-QUT-HUBS-1248. This is a source-binding problem, not proof that the courses have no 2027 values.

All 103 residual fee and 118 intake gaps have non-terminal per-course reasons under `FI-20261206-QUT-DISPOSITIONS-1244`. The approved main-teaching calendar exists, but it does not establish QUT College English dates or January/special-course applicability. No course dates were guessed. Draft QUT v8 adds delivery fixtures, numeric CRICOS support and corrects the stale calendar note; all other blocks and other patterns match v7. The annual-only fee parser remains unchanged until mixed-basis support is qualified. Nothing was activated.

Cumulative this execution: **104 new rows across 65 courses — 36 fees and 68 dated intakes**. All show in both v3 SQL lookups. Fifty Wollongong intake receipts are fully VALID; 54 stored-feed outcomes remain pending. Firecrawl: 36 credits; own AI: zero; total reader estimate US$0.184. Moving to Victoria University: 279 active, 200 fee and 180 intake gaps, 201 distinct gap courses; 61 unread snapshots submitted, 23 identical hashes reused. ANU and the other concurrent FI execution's assignments remain with that execution.


## Victoria University whole cohorts — 22:22 AEDT

Audited all 200 fee and 180 intake gaps at 279 active courses (201 distinct gap courses). Reader 076af821-44f9-414b-9147-708966bef4c4 completed 61/61 new retained-source reads, zero failures; 23 identical hashes reused. Reader estimate US$0.0305; no Firecrawl or AI. Request afdaea7f-dd7b-4c6c-8d4a-09114346c234 closed.

Added nine exact EAP starts for 082777E: 5 January, 8 February, 15 March, 26 April, 31 May, 12 July, 16 August, 27 September and 8 November 2027. One newly covered course, dated coverage 99→100/279. Receipts 108814–108822; publish 1796556024857 acknowledged and advanced 1/1 course head. All nine show in both v3 SQL lookups. Validator 53845–53853 matches source/course/evidence/refresh but remains cannot_validate/consumer_not_showing for old stored feeds. Own source 75a1a8d8-cf84-4b97-8310-bccac7b734b4 SHA74e0f4a56980d3aefd6739870c77f1234b27b3cf7a437f347487aa741ed68a88 explicitly names the international EAP programme and CRICOS. Used only Start date in its 2027 table, bounded before the separate 2026 table; no orientation/end/campus inference. Existing undated rows preserved.

Zero new fees. Both English fee statements name 2026 at AU$530 per week plus AU$200 enrolment; the 2027 intake table does not date those fees. Eight international 2027 fee blocks are bound to newer/unproved CRICOS and remain held. Domestic indicative fees and catalogue GC versus bound GD level conflict at 116633C remain held. All 200 residual fee and 179 intake gaps have non-terminal per-course reasons in FI-VU-DISPOSITIONS-1263. VU v9 adds fixtures only; other blocks equal v8, not qualified or activated. GAINS FI-VU-GAINS-1266 posted.

Cumulative this execution:113 new rows/66 courses (36 fees,77 dated intakes), all both-v3-SQL showing;50 full VALID and63 stored-feed outcomes pending. Own Firecrawl36 credits, AI0, reader estimate US$0.2145. Swinburne job f95042fc-b224-4de6-a9d8-32effc897f4f now reads59 unread sources with33 hashes reused, request f5143bf7-ee22-45a7-b424-06b6db0649ca open. No duplicated ANU ownership.

## Swinburne whole residual batch — 6 December 2026, 22:30 AEDT

No canonical fee or intake rows were admitted. The batch covered all 234 fee gaps and 238 dated-intake gaps across 269 active courses. All 472 fields have retained, course-specific dispositions under `FI-20261206-SWIN-DISPOSITIONS-1272`.

The only new exact 2027 start-date candidate, Diploma of Accounting (112487G), explicitly says the course is available only to domestic students. Its CRICOS code and generic international text do not establish international availability. The same explicit restriction was retained for three other own-code courses. Other holds include conflicting 2027 headings and 2026 fee disclaimers, $0 placeholders, blank date tables, and rolling research admissions.

Reader job `f95042fc-b224-4de6-a9d8-32effc897f4f` completed 59/59 items without failure; 33 unchanged hashes were reused. Estimated reader cost was US$0.0295, with zero Firecrawl or AI usage. The request is closed. Mapping draft v13 adds fixtures only and preserves the other owners’ blocks; it is not activated or semantically qualified.

Cumulative delivery remains **113 new rows across 66 courses: 36 fees and 77 dated intakes**. All appear in both v3 SQL lookups. Fifty Wollongong intake receipts are fully VALID; 63 other receipts retain stored-consumer visibility holds. No correct canonical row was replayed to force those feeds.

Relay `FI-20261206-SWIN-GAINS-1276` posted to COORD. Murdoch is the next batch.

## Murdoch whole residual batch — 6 December 2026, 22:36 AEDT

No canonical rows were admitted. All 134 fee and 120 intake gaps across 137 active courses have retained dispositions under `FI-20261206-MUR-DISPOSITIONS-1286`. Ninety-six course bindings did not establish the catalogue registration’s own CRICOS code; twenty courses had no stored bound source. Fourteen research fee gaps remained unscoped or showed $0 placeholders; five exact-course pages showed 2026 international fees only. Two lacked a bounded international price, and four lacked an applicable exact 2027 start.

The seven stored captures of the official 2027 fee table—base URL and `?page=1..6`—all contain the same first twenty programme rows despite the table stating 119 items. The teaching-calendar capture similarly contains only twenty of 819 periods. No missing rows or generic semester dates were inferred. ENG received `FI-20261206-MUR-PAGINATION-1289`; LINK received `FI-20261206-MUR-IDENTITY-1290` with exact code mismatches and the retained per-course evidence.

Draft v7 corrects the prior rule that relabelled a first-year fee as a total when duration was under one year. It adds regression fixtures and preserves every other owner’s block. It remains a draft, without qualification or activation. The 44 new course reads and eight side-source reads completed without failure; 57 unchanged course hashes were reused. Estimated reader cost was US$0.026, with zero Firecrawl or AI calls. The request is closed.

Cumulative delivery remains 113 new rows across 66 courses. COORD received `FI-20261206-MUR-GAINS-1292`. New order COORD-20261206-295 assigns Canberra, James Cook and UniSQ draft repairs to FI; that work starts next.

## COORD-295: Canberra, James Cook and UniSQ — 6 December 2026, 23:01 AEDT

Canberra remains with the other active FI execution, which already owns its two unchanged failed tests and exact-binding/baseline roadblock (FI-126; ownership reconciled in FI-1296). The actual prior James Cook refusal was **English**, and UniSQ’s was **scholarships**; these were not failed FI fee/intake modules. Those owners’ blocks were preserved.

James Cook **draft v2** (FI-JCU-DRAFT-1311) adds the official `?international` view and safe fee/intake base configuration. A live UI check confirmed that the domestic page has different tuition and lacks the course CRICOS label. The captured international Master of Environment page proves **121754G**, but prints **A$45,712 both as a 2027 total and as an estimated annual fee**. The fee remains held under C39/C77. “Commencing: September” has no entry year or day; the fee year cannot anchor an intake under D11. Evidence `f861b08e-bb41-4c4d-bda4-ecdbe39ca715`, SHA-256 `b09492820eb3022b2db10e95a3af1b8084ecea3ef0163182bfd428b2d6fb372c`. Its fields verification returned the own CRICOS, null fee and no dated intakes as intended. All **258 residual fields across 129 active courses** have nonterminal source-specific holds under `FI-20261206-JCU-DISPOSITIONS-1331`; historical handbook URLs are not evidence of no 2027 publication.

UniSQ **draft v2** established the official `?studentType=international` view. The domestic root captures are unsuitable as international field proof. The first Nursing capture proved **093153B**, A$36,320 annual tuition for 2027, the printed eight-unit load, and three exact starts. The unchanged reader reproduced them while excluding orientation dates. The whole retained-course cohort was then captured once: **58 additional URLs attempted, 57 stored and one NOT_RECORDED** (Associate Degree of Construction); those captures used **zero Firecrawl credits**. With Nursing, **58 international views** were read and checked.

UniSQ **draft v3** (FI-USQ-DRAFT-1348) adds the single-start-column Year-long and Research tables and Psychology’s explicit “Block 1 study period begins” row. The research dates are printed on each own programme page, rather than inferred from a generic calendar. The scholarship block remains identical. This is a draft, not an activation or semantic qualification.

### New UniSQ canonical intakes

| Course | New 2027 starts | Receipts |
|---|---|---|
| Theatre 103180A | 15 February | 110608 |
| Creative Arts (Honours) 077427C | 15 February; 31 May; 13 September | 110645–110647 |
| PhD 088073M | 11 January; 22 February; 5 April; 17 May; 28 June; 9 August; 20 September; 1 November | 110648–110655 |
| Professional Psychology 089812F | 18 January | 110656 |
| Research 108591H | 11 January; 17 May; 9 August | 110657–110659 |
| Clinical Psychology 0101389 | 18 January | 110705 |

These **17 new rows cover six previously uncovered courses**, moving dated-intake coverage **53→59 of 65**. Governed rehearsals passed, all three publication requests advanced and acknowledged their course heads (revisions 1796558005757, 1796558206521 and 1796558378980), and **all 17 appear in both Website v3 and Zoho v3 SQL lookups**. Validators confirmed course, source, evidence and refresh. Stored consumers remain separately held; the older Zoho feed is dated 22 November. No correct row was replayed. Existing undated rows and unspecified campuses were preserved.

There are **57 exact-course 2027 annual-fee evidence packages**, with no fee writes. Trusted fee identity still fails against the old domestic primary bindings. LINK has the full course IDs, exact international URLs, hashes and quotes in `FI-20261206-USQ-READY-1336` (54 packages) and `FI-20261206-USQ-NUMERIC-READY-1364` (three). Four load corrections under `FI-20261206-USQ-READY-CORRECTION-1357` supersede the assumed eight-unit load for **067687K, 088073M, 108591H and 110845F**; their own pages print annual fees but no eight-unit load. Preserve unspecified load.

The reader’s `readCricosCodes` helper hardcodes a letter as the final character, dropping the literal numeric-final codes **0100380, 0101389 and 0101854** even though the mapping regex permits them. ENG received exact evidence in `FI-20261206-NUMERIC-CRICOS-1362`. The Clinical Psychology date was admitted through D57 using its literal own code and explicit start row; no reader, identity gate or binding was altered.

Cumulative delivery by this execution is **130 new rows across 72 courses: 36 fees and 94 dated intakes**. All have dual v3 SQL readback. The earlier 113 receipts now have **57 VALID and 56 stored-consumer holds**; the 17 new UniSQ rows add 17 stored-consumer holds. Seven older receipts caught up naturally.

### Current executable cursor

Four remaining known UniSQ course links lacking stored pages were submitted once at 23:00: **066075B, 070616K, 093874B, 103177G**. Capture IDs: `360ba441-5519-4f6b-a878-3f61dd324df2`, `97b75292-bfeb-4f20-b7eb-5d2e584db321`, `12d0cf4e-b3e4-4118-82d0-3c8590e7b217`, `cc6d9d7a-62e6-458e-8724-f166820625cd`. Settle and read those, then complete any supported missing-only date batch. The bound research-publication links for Study Abroad 062729A and Student Exchange 095995K are not course pages and remain with LINK. Revisit fees only after the trusted-identity response, without changing gates or copying successor registrations.

The FI request `ade7a511-849b-4ec9-8e3e-a8fa5d18eb01` is still open for this work and should close after the final jobs settle. James Cook’s one source capture used one Firecrawl credit; the UniSQ whole retained-course captures used zero; final four actuals still to settle. No AI calls were made.

An attempted hourly FI continuation task through 12 December 23:00 AEDT **failed: the account has 15 active scheduled tasks, its plan limit**. No task was created and no other lane’s task was changed. No unattended continuation is claimed.

## Latest checkpoint — 6 December 2026, 23:04 AEDT

**130 new canonical rows remain active across 72 courses: 36 fees and 94 dated intakes.** All have dual Website v3 / Zoho v3 SQL readback. Latest retained validator outcomes are **66 VALID / matches** and **64 cannot_validate / consumer_not_showing**. Stored-consumer holds are reported separately from current SQL visibility; no canonical row was replayed.

UniSQ’s completed field batch admitted **17 starts across six courses**, with dated-course coverage **53→59 of 65**. The exact date rows, reader fixtures and receipts above are retained. Reader job `2d76fcb5-75dd-4672-b1cc-704d46e8ee1b` reproduced all fifteen additional single-column/named-start fixture rows, with their own CRICOS codes.

**57 UniSQ annual-fee packages remain held for trusted link identity**, covering 54 letter-final codes plus three numeric-final codes. Apply the four load corrections in `FI-20261206-USQ-READY-CORRECTION-1357`; do not infer eight units where absent. The numeric-final codes are proved literally on the stored official pages even though the existing reader helper drops them. No UniSQ fee was inserted, and no binding, source gate, schema or setting was changed.

The final four known course URL captures all failed with **DIRECT_HTTP_404; FIRECRAWL_NOT_ACCEPTED_404**, costing one credit each: **066075B, 070616K, 093874B and 103177G**. Their eight field reasons were superseded by precise URL-failure events `FI-20261206-USQ-FINAL404-1370`. A 404 does not prove course closure or that no 2027 fee is published. Construction 089495C remains NOT_RECORDED with zero credits and no retained international-view artifact; an exact-URL reuse lookup also returned none. No unchanged retry was made.

UniSQ’s current residuals are **65 fee gaps** (57 evidence-ready but trusted-identity-held; eight unresolved sources) and **six dated-intake source gaps**, all with retained typed reasons. Two of those source bindings point to research publications rather than course pages. LINK owns the source repairs. The Graduate Certificate in Science page does not prove 069701A; successor/other-code values remain held. Three earlier generic “unproven code” reasons for 0100380, 0101389 and 0101854 are superseded by literal-code proof packages, and the Clinical Psychology intake was admitted.

The eleven owned jobs for this phase are **done, 154/154 items, zero failures**, with **US$0.077 estimated reader cost**. The request `ade7a511-849b-4ec9-8e3e-a8fa5d18eb01` is closed. Acquisition actuals for this phase are **five Firecrawl credits** (JCU one, final four failed UniSQ URLs four); Nursing and the 58-URL UniSQ capture cohort used zero. No AI calls were made. Cumulative attributable costs for this execution are **41 Firecrawl credits and US$0.347 estimated reader cost**, not an invoice.

Requalification status: JCU v2 fees and intakes were refused at 22:52 with **zero admitted baseline pages**, consistent with the already reported source/basis/date holds. Its English refusal belongs to ENG. UniSQ v3 fee/intake requalification jobs were submitted automatically at 22:58 and are pending; no pass or activation is claimed. COORD/DEVC have the exact baseline and reader limitations, and FI will not repeat unchanged failures or invoke activation.

**Next executable actions:** consume LINK’s trusted-identity repair for the 57 fee packages, then run one governed missing-only whole-university fee batch and its publication/readback; consume DEVC’s UniSQ v3 result with exact failing cases; consume ENG’s numeric-final CRICOS fix if released; revisit failed URLs only after a changed official link or qualified recovery. Canberra remains with its existing FI execution. Other university holds and their field owners remain as recorded above.

COORD received `FI-20261206-CHECKPOINT-1373`. No hourly continuation task exists: creation was rejected by the **15-active-task plan limit**, and no other task was modified. Current eligible write items have been processed; outstanding actions are explicitly held or owned by the named lanes.
