# Waikato first intake and Swinburne fee preflight

29 Dec 2026, 23:27:55 AEDT. Release 443 §3, COORD-S1 23:15 and 23:30. AU53 reader audit returned 28 exceptions. Field coverage returned 53 rows. This is a repository draft and a read-only preflight during step 1’s quiet watch.

## Waikato

Three own-degree international copies in signed text job `ceab4461-0be7-4bc6-abaa-103557ae6903` explicitly say the first intake is Trimester B in July 2027 and name Tauranga in the same course's locations block. Both feeds still have undated entries for these programmes. WI1024 and WI1029 also show generic March entries. The first-cohort sentence excludes March 2027. Keep the dated and undated decisions in their respective governed routes.

| Qualification | Programme | Own signed copy | Candidate date |
|---|---|---|---|
| WI1024 | Master of Professional Practice in Social and Community Services (Level 9) | `a9cd1b54-cfeb-43d3-b05a-b2b003694410` | 12 July 2027 |
| WI1030 | Postgraduate Certificate of Professional Practice in Social and Community Services (Level 8) | `78521cf1-3697-4e0c-89b7-d8f4ec468736` | 12 July 2027 |
| WI1029 | Postgraduate Diploma of Professional Practice in Social and Community Services (Level 8) | `1cc3a252-c538-4517-801c-973bc2c8e4d9` | 12 July 2027 |

The configured calendar's source is [teaching and assessment periods](https://www.waikato.ac.nz/about/calendar/important-dates/teaching-and-assessment-periods/) (evidence `efb433fd`). The university's [2027 key dates](https://www.waikato.ac.nz/study/key-university-dates/) corroborate teaching on 12 July and orientation on 5 July. The [professional-practice master's page](https://www.waikato.ac.nz/study/qualifications/master-of-professional-practice-in-social-and-community-services/) gives the explicit first cohort above its generic yearless panel.

The proposed mapping is based on v1. It selects a named term with the year printed beside that term. Only the own first-intake sentence followed by the Tauranga locations block can yield a row. It leaves the generic yearless session patterns out of this draft and keeps defaults disabled. The live mapping checker passed. The Pilot reader's `readIntakesV2` function was replayed locally on 17 signed excerpts and three synthetic negatives: all three exact positives yielded 12 July at Tauranga; fourteen ordinary excerpts and all three wrong-year, wrong-campus or missing-campus controls returned zero. The signed fields and validator trial for the draft is still owed. Neither a Supabase draft version nor a live setting was written during the watch.

```json
{
  "fee": {
    "note": "No fee pattern in this draft: starts only.",
    "period": "year"
  },
  "author": "S3-FieldConfig",
  "calendar": {
    "year": 2027,
    "quotes": {
      "Trimester A": "1 Mar Trimester A starts",
      "Trimester B": "12 Jul Trimester B starts"
    },
    "source": "https://www.waikato.ac.nz/about/calendar/important-dates/teaching-and-assessment-periods/",
    "periods": {
      "Trimester A": "2027-03-01",
      "Trimester B": "2027-07-12"
    },
    "evidence_id": "efb433fd-582d-444b-923b-5fec357e45c1",
    "default_intakes": false
  },
  "identity": {
    "note": "The register code is not printed on the pages; a page is proved to its course by its exact name.",
    "rule": "course_code",
    "course_code_pattern": "waikato\\.ac\\.nz/study/qualifications/([a-z0-9-]+)(?:[/?#]|$)"
  },
  "patterns": {
    "intakes": [
      {
        "kind": "named",
        "period": "Trimester B",
        "re": "The first intake for this programme is Trimester B \\(July\\) (?<year>{year})[.](?=[\\s\\S]{0,350}?Locations[ \\t]+Locations\\s+The study locations where the qualification is offered[.]\\s+Close\\s+(?<campus>Tauranga)\\s+Area of Study)"
      }
    ]
  },
  "discovery": {
    "method": "map"
  },
  "page_view": {
    "type": "none"
  },
  "url_pattern": "waikato\\.ac\\.nz/study/",
  "year_context": []
}
```

### Remaining trimester-only pages

For the wider cohort, v1's session rules require a course-side edition. The same-hash cases from `ceab4461` put the trimester and month together but usually show no commencement year. Some display 2027 in rankings or an overlapping planner. Neither concludes the intake year. Four completed Waikato site-map records were checked. Two list the prospectus page. None lists the exact English PDF address, and the capture catalogue had no stored copy of that exact PDF. Signed prospectus page `3db1c92d` / `a03f9fc9` and the university's [public prospectus](https://www.waikato.ac.nz/study/prospectus) identify the [2026–2027 International Student Guide](https://www.waikato.ac.nz/assets/Uploads/Study-with-us/Prospectus/International-Student-Guide-2026-2027.pdf). Its programme tables print international intake months. After the watch, capture that owned PDF once and trial the existing signed PDF table reader. Resolve course titles, pathway qualifiers and edition in the same rows before proposing how the current proof route can use them. Keep the broader 97 candidate rows at the existing gate until the edition and admissible source relationship are proved.

## Sydney draft 90

Still draft. The live signed job settings functions source date roles from effective provider rules. No inactive-rule trial entry point was found. Keep the signed trial open for the exact menu, visa and application controls from `0272b0f1`. S1-Build-3 has the prior SIZE if the trial route cannot run an inactive draft. No switch.

## Swinburne

The 22:54 independent HOLD supersedes the five previously verified v28 amounts. The public international-fee material for 108352A currently shows a zero alongside domestic tuition, so the older positive amount cannot stand as current proof. The research page for 064191C displays the same code as more than one ICT research page. Keep the exact bound page, stream, year and selected international fee block in the same signed copy.

| Exact CRICOS | Scope | Bound official URL | Bound capture UTC date and copy |
|---|---|---|---|
| 0100753 | First fill held | [Bachelor of Psychological Sciences/Bachelor of Criminal Justice and Criminology](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-psychological-sciences-bachelor-of-criminal-justice-and-criminology/) | 2026-11-02 · `5b1a6a51-4de0-4422-9470-ebfd6e507d3c` |
| 064191C | First fill held | [Doctor of Philosophy](https://www.swinburne.edu.au/course/research/doctor-of-philosophy-information-and-communication-technology-integrated) | 2026-12-05 · `4ffe490e-745a-433a-8b62-bccaa0b44fa6` |
| 067407A | Retain A$25,180 | [Graduate Certificate of Professional Accounting](https://www.swinburne.edu.au/course/postgraduate/graduate-certificate-of-professional-accounting) | 2026-11-02 · `1e043bbc-4d31-4f5a-b3d9-b0e344779953` |
| 083473B | Retain A$44,300 | [Bachelor of Computer Science (Honours)](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-computer-science-honours) | 2026-11-02 · `de598a92-73c8-4591-a04d-19bcb7279411` |
| 088392G | Retain A$43,100 | [Bachelor of Media and Communication/Bachelor of Business](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-media-and-communication-bachelor-of-business) | 2026-11-02 · `e1a04f4d-4992-4156-976e-60831386cf8c` |
| 097338E | Retain A$24,660 | [Graduate Certificate of Engineering](https://www.swinburne.edu.au/course/postgraduate/graduate-certificate-of-engineering) | 2026-12-10 · `ba2ef855-f1c0-4de2-9380-45332685f8f8` |
| 108352A | First fill held | [Bachelor of Computer Science/Bachelor of Applied Innovation](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-computer-science-bachelor-of-applied-innovation) | 2026-11-02 · `f38d3e39-c4d4-4c7f-b48f-7d0c77fec6e8` |
| 108357G | First fill held | [Bachelor of Information and Communication Technology/Bachelor of Applied Innovation](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-information-and-communication-technology-bachelor-of-applied-innovation/information-technology/) | 2026-11-02 · `cc2da36b-0b24-4e1a-99be-a78a9ebda80f` |
| 108360A | First fill held | [Bachelor of Science/Bachelor of Applied Innovation](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-science-bachelor-of-applied-innovation) | 2026-11-02 · `961fb5ba-19cd-484b-a9b8-5a31d3c7fa90` |
| 119076C | First fill held | [Bachelor of Laws/ Bachelor of Criminal Justice and Criminology](https://www.swinburne.edu.au/course/undergraduate/bachelor-of-laws-bachelor-of-criminal-justice-and-criminology) | 2026-11-02 · `cf197c38-2ec1-42ed-83fe-3e9e5eb369fd` |
| 121176C | Retain A$51,700 | [Global Master of Business Administration](https://www.swinburne.edu.au/course/postgraduate/global-master-of-business-administration) | 2026-12-02 · `1809acd7-cfec-4c01-8d03-088b616e9f7d` |

After step 1's LIVE line, use the university’s International view and Fees panel for one controlled capture per listed course. Do not take domestic or zero panels as 2027 international amounts. Record the new hash and amount, compare with all existing fees and keep the five already populated rows unchanged unless the governing review approves a specific replacement. 095882G is outside this cohort.

## Receipt checks

Both feeds still have undated placeholders for AUT AK3003, AK3006, AK3726 and AK3743. AUT v9 independently passed at 22:54. COORD-S1 assigns the eight verified dates to S1-UniAdmit through `67dd424a` after step 1’s watch. Flinders 121362A remains under separate v55 review. This run admitted zero values and did not capture new evidence.

## 29 Dec 2026, 23:48:15 AEDT · Waikato matching correction and public-table control

The three exact signed programme URLs use `/int/study/qualifications/`. The earlier draft's URL and course-code selectors matched none of those three stored addresses. The programme paths without the `/int` segment are public aliases. The following two strings replace their corresponding values in the draft above. The date expression is unchanged.

```json
{
  "url_pattern": "^https://(?:www\\.)?waikato\\.ac\\.nz/(?:int/)?study/qualifications/",
  "course_code_pattern": "^https://(?:www\\.)?waikato\\.ac\\.nz/(?:int/)?study/qualifications/([a-z0-9-]+)(?:[/?#]|$)"
}
```

Schema checker returned PASS. Six actual-path checks (three signed forms and three public aliases) match, and wrong host, prospectus and calendar controls fail. Each extracted slug maps to exactly one active programme. The three active official-course URLs match their signed URLs on the governed binding comparator. The catalogue records no 2027 dated value for the three and the two feeds still show undated entries. Active university intake coverage is 29/279. Mapping v1 is a stored draft and there is no active intakes module pointer, so describe the next step as a signed draft trial and independent qualification. No new version or module was written.

The [public Waikato guide](https://www.waikato.ac.nz/assets/Uploads/Study-with-us/Prospectus/International-Student-Guide-2026-2027.pdf), p. 31, prints March and July for the master's and diploma with a July-only exception explicitly labelled 2026. Use it as a negative control against assigning March 2027. All three own course pages specify the first 2027 cohort in July, and the [teaching calendar](https://www.waikato.ac.nz/about/calendar/important-dates/teaching-and-assessment-periods/) places Trimester B teaching on 12 July. The mixed-year table supplies a programme/term discovery lead for the broader set. Each proposed 2027 date still requires specific year and audience proof. Publication, signed fields trial and the PDF capture remain pending after LIVE.

29 Dec 2026, 23:48:15 AEDT · Swinburne recapture preflight: current public 064191C exact named course page displays A$45,800 under the 2027 international standard-load fee block. Treat as a source lead pending a fresh signed selected view and exact identity qualification. Both v3s still return registered totals for the six reviewed codes. Keep the independent hold and the 11-capture manifest, with fresh capture after step 1 LIVE. No fee admitted. AUT's excluded July starts remain absent on both feeds. Its isolated eight starts are still undated on all four courses and assigned to S1-UniAdmit after the watch. Flinders 121362A is still on its registered total in both feeds.

## 30 Dec 2026, 01:39:25 AEDT · Signed Waikato draft trial under release 443 §3

Job `c562c626-ccb3-4caf-acc0-9e3422a2bc16` used the corrected configuration above. Build `ab625ae58695` completed six of six, hash-matched, with no errors. WI1024, WI1029 and WI1030 each produced exactly one international intake at Tauranga, `Trimester B`, commencing 12 July 2027, with the first-cohort sentence quoted. Applied Computing, Nursing and Business with Honours produced no date. No March date came from any copy.

Both the direct intake proof and its proof selector returned `OFFICIAL_COURSE_BINDING_MISSING` for all three. The existing course links match the copies exactly and all belong to the provider. The shared identity resolver returns `exact_title_parts_ignored` for each (the register title includes the level suffix; the course heading omits it). The current intake fallback requires `exact_title` and an active `cricos_or_title` mapping. Waikato has no active intake module. Tauranga resolves to campus `410da31a-1679-4694-a66d-12c5cbff586b`. An official course-code or permitted full-title proof is needed before this group can pass; the calendar check is downstream of the held identity transition. Give S1-Acceptance this evidence for independent review, with no switch or admission based on these trials.

30 Dec 2026, 01:39:25 AEDT · Waikato intakes · Signed job c562c626 produced three correct named-term starts and no dates on the three controls. Matching own URLs and stripped titles yielded exact_title_parts_ignored, which the intake proof route held as OFFICIAL_COURSE_BINDING_MISSING. Check the governed identity basis before treating a correct extracted date as fillable.

30 Dec 2026, 01:40:24 AEDT · Saved Waikato mapping v2 as a draft. Schema checker returned PASS. v1 remains a draft and there is no active intake module. S1-Acceptance receives the six signed results and the three held identity proofs. No production date writer was called.

## 30 Dec 2026, 01:43:44 AEDT · Swinburne selected fee capture held

| Exact CRICOS | Capture action | Receipt |
|---|---|---|
| 064191C | v28 International click and fee-panel wait | `a560e8fd-13f9-4261-84f4-93b08d1502f3` |
| 064191C | v28 International click only | `71dc641f-48de-40d2-8d5b-4cc68473430e` |
| 121176C | v28 International click only, retained-fee control | `668e1317-9a32-42f0-abb4-987db9f81193` |

All three settled `failed / FIRECRAWL_NOT_ACCEPTED_500`, with zero stored pages and no credits recorded in the crawl receipts. No signed candidate, reader switch, binding or fee write resulted. Keep current fees on the retained controls. Of the 11 manifest courses, nine still have no fresh attempt. Before opening those nine, establish one successful exact selected capture on the existing declared action and sign its audience, edition, identity and fee. Sydney draft 90 remains draft and unreviewed; the live job snapshots found no route that accepts its inactive date-role setting for the required signed comparison.

30 Dec 2026, 01:43:44 AEDT · Swinburne fees · The governed Firecrawl capture failed at the service for both the ICT research page and the MBA control. Existing copy v28's recorded International click alone also returned FIRECRAWL_NOT_ACCEPTED_500. Test a selected-view capture on a small control set before spending on the whole fee cohort.

## 30 Dec 2026, 01:52:25 AEDT · Swinburne exact fee-schedule companion and period comparison

[The university’s international-agent page](https://www.swinburne.edu.au/life-at-swinburne/international-students/information-for-agents/) was captured once (receipt `d120d2c5-1ff0-4c1c-a4df-80bb4a880aee`). Stored evidence `3de8881a-9400-4115-980e-e48351a826f1`, SHA-256 `f05e7224610c0d6afe63c78fa61eb46be6b32809c450e6aa890a30d2e21b80ec`. Signed `page_text_v1` job `f8753d8c-bc45-4f1e-82d5-0e9ec8be77c8` completed 1/1 on `ab625ae58695`, with a matching hash. Signed heading: **“Course fees for international students”**. Signed links contain the exact [2027 undergraduate PDF](https://www.swinburne.edu.au/downloads/Undergraduate-Course-Fees-2027-International.pdf) and [2027 postgraduate PDF](https://www.swinburne.edu.au/downloads/Postgraduate-Course-Fees-2027-International.pdf) registered as `swinburne_ug_2027` and `swinburne_pg_2027`. Both sections explicitly identify 2027. They are the proposed audience companion for independent review. The read succeeded after the separate selected-rendering calls failed. The previous cohort has nine remaining selected captures.

The capture receipt reports 1 Firecrawl credit and the plan balance moved 39,218 to 39,217. The closed on-demand window (`7e0e435f`) attributes zero units, so use the capture receipt and balance as the measured charge. Signed reader estimate US$0.0005. No registrations edited or fee schedules replayed. Release 452 keeps the gated fee read on hold. The held undergraduate registration `00111d_2027_7cdf6510b554` stays held, and the PDF's printed fee periods must remain row-specific.

Both consumers return derived register annual amounts for 0100753 (A$45,600), 108352A and 108357G (A$44,300 each), and 108360A and 119076C (A$46,300 each). The undergraduate PDF prints those amounts per year. This is an evidence comparison only; the feeds still use the register fallback. The postgraduate audit below uses the signed exact-code text from `586a0261` on `0c31f7c0`, checked against the current university PDF, and the published 2027 tuition objects in both feeds.

| CRICOS | PDF basis and amount | Website v3 and Zoho v3 | Active 2027 fee row to review |
|---|---|---|---|
| 067407A | Total A$25,180 | Annual A$25,180 | `1f15703f-f1ac-47cc-9d99-998d4020f511` |
| 075389J | Total A$25,180 | Annual A$25,180 | `63be4242-f467-4c93-bd5f-e3655a460ee9` |
| 083471D | Total A$45,910 | Annual A$45,910 | `09e97e48-c071-4aed-9d96-781c0b4ee2ea` |
| 088130G | Total A$22,380 | Annual A$22,380 | `851328c4-9c9f-4846-b0dc-2e1e48bd6785` |
| 092706D | Total A$25,180 | Annual A$25,180 | `dbea6643-a1c7-4121-a6c4-d66978c8682d` |
| 098493G | Total A$46,990 | Annual A$46,990 | `87629c55-6101-4563-b131-5dcf06eecf45` |
| 099118A | Total A$46,990 | Annual A$46,990 | `4ea94c24-83ba-4467-883d-47600fb0d335` |
| 102645C | Total A$20,150 | Annual A$20,150 | `b3e59c66-d6f3-4a15-ab32-4e0dae3394de` |
| 103428D | Total A$49,320 | Annual A$49,320 | `ef757bc7-e7f9-44b0-85c7-ed441da3503f` |
| 107394K | Total A$49,320 | Annual A$49,320 | `95bf8049-64b8-42da-bfdf-303a369b1e97` |
| 113014K | Total A$38,960 | Annual A$38,960 | `3c929a11-6ba4-4c87-8920-197db712d389` |
| 117595G | Total A$38,960 | Annual A$38,050 | Separate amount and basis conflict |
| 0101744 | Total A$17,570 | 2026 annual A$17,570 | Separate year and basis discrepancy |
| 097340M | Total A$26,000 | 2027 total A$26,000 | Unchanged control |

067407A (six months) is representative. Its own [live course page](https://www.swinburne.edu.au/course/postgraduate/graduate-certificate-of-professional-accounting/) labels A$25,180 yearly while the official 2027 schedule prints A$25,180 total. Stored PDF text job `6c13a985` corroborates the exact row and suffix. Request an independent source-precedence decision for the eleven same-amount rows and review the two distinct discrepancies before changing any active value. Keep the 097340M control. Swinburne 2027 tuition coverage stayed 170/395; no value admitted.

## 30 Dec 2026, 02:39:27 AEDT · Swinburne approved postgraduate dry-run scope

Independent decision S1-Acceptance 01:57 §2 and COORD-S1 02:02. Supply only the 13 correction courses below to the governed 2027 postgraduate dry run, with 097340M as the retained read-only control. Check the registered exact PDF (signed 586a0261) and its international audience companion (signed f8753d8c). The live registration `swinburne_pg_2027` still defaults to annual and has no audience companion attached. Require row-specific total proof before applying. In particular, hold a preview that keeps 113014K's A$38,050 duplicate, returns 117595G's old A$38,050, treats 0101744 as a year relabel, or changes the 097340M control. The five undergraduate document amounts are separate and their registration remains held.

| CRICOS | Expected after governed correction | Current active international tuition source rows |
|---|---|---|
| 067407A | 2027 total A$25,180 | 2027 annual 25180.00 (`1f15703f-f1ac-47cc-9d99-998d4020f511`) |
| 075389J | 2027 total A$25,180 | 2027 annual 25180.00 (`63be4242-f467-4c93-bd5f-e3655a460ee9`) |
| 083471D | 2027 total A$45,910 | 2027 annual 45910.00 (`09e97e48-c071-4aed-9d96-781c0b4ee2ea`) |
| 088130G | 2027 total A$22,380 | 2027 annual 22380.00 (`851328c4-9c9f-4846-b0dc-2e1e48bd6785`) |
| 092706D | 2027 total A$25,180 | 2027 annual 25180.00 (`dbea6643-a1c7-4121-a6c4-d66978c8682d`) |
| 098493G | 2027 total A$46,990 | 2027 annual 46990.00 (`87629c55-6101-4563-b131-5dcf06eecf45`) |
| 099118A | 2027 total A$46,990 | 2027 annual 46990.00 (`4ea94c24-83ba-4467-883d-47600fb0d335`) |
| 102645C | 2027 total A$20,150 | 2027 annual 20150.00 (`b3e59c66-d6f3-4a15-ab32-4e0dae3394de`) |
| 103428D | 2027 total A$49,320 | 2027 annual 49320.00 (`ef757bc7-e7f9-44b0-85c7-ed441da3503f`) |
| 107394K | 2027 total A$49,320 | 2027 annual 49320.00 (`95bf8049-64b8-42da-bfdf-303a369b1e97`) |
| 113014K | 2027 total A$38,960 | 2027 annual 38960.00 (`3c929a11-6ba4-4c87-8920-197db712d389`); 2027 annual 38050.00 (`9fe249e8-896d-42c3-b184-a935d821d0e8`) |
| 117595G | 2027 total A$38,960 | 2027 annual 38050.00 (`843b3a01-a960-454a-8778-b79d3872e1a3`) |
| 0101744 | 2027 total A$17,570 | 2026 annual 17570.00 (`71322459-2c4f-41ec-b10e-7f655e71e63c`) |
| 097340M | unchanged control | 2027 total 26000.00 (`b3f07751-9751-42d6-87fd-d190dd7034ab`) |

Live monthly limit still US$150. Release 450/452 requires the saved ceiling and fee PDF watch before the dry run. This section prepares the exact scope. It makes no schedule, mapping or value change.
