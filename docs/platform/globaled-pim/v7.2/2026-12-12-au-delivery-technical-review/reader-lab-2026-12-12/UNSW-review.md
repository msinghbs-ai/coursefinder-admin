Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Check the UNSW English handover against the live writer and assess course links, academic entry requirements and scholarships.

# UNSW review · 12 December 2026

**[Submission complete. Read the post-submission review](UNSW-decisions.md) before proceeding.** All three English items are pending. Do not repeat the submission below. The following instructions are retained as history.

**Withdraw the old English patch. Raise six observations for human review only if Platform Admin sends the instruction below.** Nothing has been submitted, approved or activated by this review. No Firecrawl credits used. The Drive checkpoint failed with HTTP 400 FAILED_PRECONDITION. The GitHub review is current.

[Six held observations](UNSW-Layer4.csv) · [Evidence-only SQL](UNSW-english-update.sql) · [667 courses](UNSW-courses.csv) · [42 scholarships](UNSW-scholarships.csv) · [Claude’s independent check](COORD-S1-UNSW-ENGLISH-RESULT-2026-12-12.md)

## Historical submission prompt · already executed

```text
CALLING CHAT: Platform Admin
CALLING AGENT / MODEL / EFFORT: Platform Admin / Not exposed / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Raise the six UNSW Social Work observations for review only. Report actual remaining UNSW gaps.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control in the existing RM0 record

Yes to Layer 4 review only. No approval of values, publication, merge, mapping, deployment, spend or Engine restart. Apply Master Plan §3b. Preserve locks and holds. Do not double-count this engagement.

Use Admin branch pc-aer-scholarship-pilot-review-20261203
docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/UNSW-review.md
Read the correction before acting. Discard cached SQL and patch from 50f89ef6. Rerun the current UNSW-english-update.sql read-only. Require LAYER4_EVIDENCE_ONLY, BA unchanged and six distinct course/test pairs matching the CSV. Stop submission on drift or duplicate and reconcile existing IDs.

Use the existing governed human-review route only. Submit PTE Academic and TOEFL iBT for 074888J, 082207F and 110659H. Include the abbreviated policy name, complete course title, both evidence IDs and hashes, full bands and TOEFL conditions. Show the cross-faculty check on 082207F. Flag both 110659H decisions as held pending comparison with 082197C. Never merge or copy scores. If the queue cannot represent the hold, keep those two in the review file. Keep IELTS, Cambridge and other exceptions held. Keep BA unchanged. Return review IDs by course and test, including any combined, skipped or blocked rows. Never bypass a gate.

Then use the two CSV inventories for read-only triage. Verify the two single-degree AER guide rows against the saved PDF. Flag the six false 99.95 minima. Check the four published awards lacking mappings and 197 missing links. No recrawl or new build. Return counts of actual changes, outstanding holds by reason and remaining source needs separately. Distinguish review queue, catalogue, Website and Zoho results. Use existing owners and report anything outside current authority.
```

## What failed in the English patch

I checked mapping validity without proving the production consumer. My earlier test was insufficient. The live function security.english_level_apply_v1 reads approved english_policy proposals in pipeline.provider_policy_proposals. The two proposed UNSW records lack levels and level_rules. Neither is approved. The observer engine_module_observation_v1 recognises exact titles, study level alone and defaults. Claude’s rehearsal of my course-code rule took the resolved count from four to zero across 667. It was never activated. The JSON file now contains a failing test only. Pinned copies remain unsafe.

Keep v14 and v20 unchanged. For future unambiguous titles, test an anchored exact title and level group against the real proposal consumer, including named levels and exceptions, before approval. Abbreviated names remain individual review cases. The [BA trace](UNSW-001916C.md) explains the separate course and policy captures.

The revised query returned four verified course identities, three test sections, an unchanged Bachelor of Arts control and six distinct held observations. It checks for pending course English reviews. The 21 linked exceptions comprise three review candidates, 17 other holds and one postgraduate conflict. No faculty default.

| CRICOS | UNSW programme | Decision before any score is accepted |
|---|---|---|
| [074888J](https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-arts) | 4045 Arts | Confirm omitted Honours in policy title |
| [082207F](https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-honours-criminology-and-criminal-justice) | 4034 Criminology and Criminal Justice | Confirm title and higher cross-faculty rule |
| [110659H](https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-honours-social-sciences) | 4046 Social Sciences | Keep separate from 082197C. Both registrations are active in Pilot, 278 and 312 weeks respectively. The 4044 handbook attempt for 082197C failed. No conclusion on succession. |

All three official programme pages confirm their own code pairs. The [English policy](https://www.unsw.edu.au/study/how-to-apply/english-language-requirements) names abbreviated combinations under PTE and TOEFL. PTE Academic is 65 overall and in each skill. TOEFL iBT requires 94 overall, writing 27, reading and listening 24, speaking 23. Only TOEFL for Australia on the 0–120 scale, including Home Edition. Exclude MyBest and Global 1–6.

The [international guide](https://www.unsw.edu.au/content/dam/pdfs/future-students/2027-INT-Guide.pdf) independently pairs the three codes and names. Its notes scope the entry tables to 2026 despite the 2027 cover. IELTS 7.0 overall and each is a separate 2026 lead only. Keep IELTS held. Twenty courses missing active English have a code hit in those tables, flagged in the course file including the three above. Public checks are supplementary leads. They have no new Pilot evidence IDs.

## What remains

Pilot read-only snapshot from 18:13–18:17 AEDT. Scope is active UNSW courses open to international students. Presence is a coverage check. It does not establish complete, current or published values. Counts overlap.

| Course field | Present | Gap |
|---|---:|---:|
| Official link | 470 | 197 |
| Bound stored evidence pointer and hash | 500 | 167 |
| Resolved academic entry requirements | 329 | 338 |
| Any active English test | 422 | 245 |
| Dated 2027 start | 444 | 223 |
| Description | 327 | 340 |
| Positive international provider tuition for 2027 | 0 | 667 |
| 2027 application deadline | 0 | 667 |

Open CSV code fields as text to preserve leading zeros. Evidence prefixes are for lookup only. Blank diagnostic fields mean untested or inapplicable. A stored pointer does not prove a usable response. The coverage URL is unverified. No import from these files.

### Course links

All 197 missing links also lack resolved academic entry. Of these, 35 have stored pointers. Check identity first. Among linked courses with stored pointers, 77 URL strings differ, including possible redirects. Keep the manual lock on 000929F. Scanning extracted code lists from 2,976 stored UNSW and Handbook pages found no exact hit for the 197. This scan cannot exclude codes missed by the reader. The sitemap slug match for 085468E prints 106822C. Keep it held. Use a programme ID and CRICOS crosswalk before further discovery.

### Academic entry

The remaining 141 gaps have an official link. Of these, 138 had full prepared text, 117 printed the code and 13 had stated-minimum outputs. A literal quote test did not verify a minimum in those 13. Formatting may affect literal matching. Six proposals used a maximum international ATAR of 99.95 as a minimum. Flag 082748K, 083250F, 084277J, 085130J, 098001M and 110685F. No corresponding active 99.95 minimum found for these six.

**Use the stored [international undergraduate table](https://www.unsw.edu.au/content/dam/pdfs/future-students/2027-int-ug-entry-table.pdf) first.** The same URL has two different hashes. Preserve both. The untruncated prepared text on 4ad0ffa9-6e71-4132-99fb-6a75677b2c58 gives these single-degree candidates. Matching allowed degree abbreviations, punctuation and removal of “all majors” or “all specialisations”. Both are unique under that comparison and their pages print the course codes. Seven other normalised matches are ambiguous.

| Course | Programme | Prepared line (one-based) | Indicative 2027 international ATAR |
|---|---:|---:|---:|
| [001919M Commerce](https://www.unsw.edu.au/study/undergraduate/bachelor-of-commerce) | 3502 | 27 | 92 |
| [001920G Economics](https://www.unsw.edu.au/study/undergraduate/bachelor-of-economics) | 3543 | 30 | 87 |

These are indicative guide values, never guarantees or proven minima. Verify the header, year, qualification and notes against the image on page 1 and the key. Never extend to combined degrees. The other artefact eacb595d-68e8-470d-8215-15953e3ea12b produced truncated binary text starting with %PDF. Its pdf_tables job 1a4b9fda-daa4-4b25-a9a4-71ef0477c0ea returned unparsed, zero tables, citing absent row rules in the ACT column. Do not treat transport success as extracted entry data.

The [2027 fees page](https://www.unsw.edu.au/student/managing-your-studies/fees/international) lists discipline rates per unit of credit. An annual programme price requires a supported programme basis. Do not multiply a single rate by 48 across mixed subjects or roll forward 2026 amounts.

### Scholarships

42 records have detail evidence. Eleven of 15 published awards have course mappings. The four exceptions are the [20% International Student Award](https://www.scholarships.unsw.edu.au/international-student-award), SQA Undergraduate Research Scholarship, NDARC postgraduate scholarships and KoSASA. Resolve the latter two page-name mismatches first. Verify SQA’s research scope. For the 20% award, check the applicable round and eligible citizenship, new full-time status, campus, level, programme and calendar exclusions. Retain applicant-specific conditions separately. No universal assignment.

Of the remaining 27, 24 show closed rounds, including 15 withdrawn. Three lack supported values. Review PhD Top-Up first because it is marked open. Australia Awards and Swimming Safe Grant are undated. No publication or end-user visibility check was performed.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Apply [Master Plan §3b](../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). Use the corrected UNSW review only. Preserve the Engine hold and existing RM0 record.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 12 Dec 2026, 18:26 AEDT
