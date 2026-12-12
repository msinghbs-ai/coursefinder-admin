Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Reconcile the submitted English reviews, academic entry scores, missing links and scholarship candidates.

# UNSW decision brief · 12 December 2026

[COORD-S1 result](COORD-S1-UNSW-LAYER4-AND-TRIAGE-2026-12-12.md) · [Programme crosswalk](UNSW-crosswalk.csv) · [Award review](UNSW-award-screen.csv) · [Read-only recheck](UNSW-recheck.sql)

**Leave the three English items pending. Reject the six maximum-score proposals at human review. Retain the two indicative ATARs as evidence only.** This is a recommendation. No review decisions, catalogue updates, mappings, production runs, paid calls or release actions were made here. This supersedes the earlier submission prompt. Do not resubmit. RM0 review only. The Drive mirror returned HTTP 400 FAILED_PRECONDITION.

## English approval would lose information

Pilot read-back at 19:03 AEDT confirmed exactly two tests per pending item, zero live English rows and zero English locks on each of 074888J, 082207F and 110659H. Bachelor of Arts still has its three tests. [Review file](UNSW-Layer4.csv) contains the requirements. The evidence gate run before submission should now stop on the pending reviews. Use the new recheck for post-submission counts.

1. security.layer4_review_decide_impl passes the proposed JSON and decision reason to security.layer4_course_english_apply_impl. The latter writes scores and components, notes from the human reason, and the item's evidence ID. It ignores the per-test restriction and quote. The item evidence IDs here point at the course captures. The policy source is in the review context.
2. Approval also sets a value lock for the **whole English field** of that course. The two tests and the field lock would be written together. This can interfere with later IELTS completion. Do not represent a partial decision as full English coverage.
3. The scoped enrichment refresh keeps notes internally. The inspected Website edge search projection omits notes. course_english_json_v1 reduces them to a source label. The portal snapshot selects one test and reports the lowest component. For TOEFL that could show 23 and omit writing 27 and reading/listening 24. Adding text to the decision reason alone cannot prove that users see the restriction.
4. Before a decision, demonstrate preservation of the TOEFL for Australia restriction, scale, component floors, evidence and partial-field behaviour using a safe rehearsal. Verify Website and Zoho separately. No authenticated front-end test or production approval was performed.

[UNSW's Social Sciences page](https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-honours-social-sciences) identifies 4046 and 110659H. [UNSW’s programme list](https://www.unsw.edu.au/student/managing-your-studies/fees/domestic/csp) lists 4044 as Social Research and Policy with no new intake. The latter is used for programme identity only. The failed 4044 URL on 082197C is an unsafe lead. It does not establish the identity, retirement or succession of 082197C. Keep the two registrations separate.

## Academic entry

Each of the [six pending first reads](COORD-S1-UNSW-LAYER4-AND-TRIAGE-2026-12-12.md#the-six-false-9995-minima) has one proposed row. The linked row quotes a maximum as a minimum. There are no live 99.95 rows for these six. Reject that interpretation only. Preserve the evidence and other valid entry requirements.

The 2027 [guide](https://www.unsw.edu.au/content/dam/pdfs/future-students/2027-int-ug-entry-table.pdf) supports indicative international ATARs for 001919M Commerce (92) and 001920G Economics (87). The live entry payload exposes minimum scores. The resolver selects minimum grade, prior qualification and subject prerequisite rows. A general note is not a reliable delivery path. Keep both out of minimum fields, filtering and completion totals. Verify the guide symbol and combined-degree rule before any future labelled display.

## Course links

The 667 active international courses include 470 official links. The CSV records a programme pair only when the same official URL has full hash-matched text with a labelled programme and the expected printed CRICOS, or when a programme number and course code appear together in the [UNSW international guide](https://www.unsw.edu.au/content/dam/pdfs/future-students/2027-INT-Guide.pdf). Code comparison is case-insensitive. Guide references use PDF sheet numbers. Use these for identity only, never for fee year or intake availability. CSV codes must be read as text.

| Evidence | Courses |
|---|---:|
| Stored page and guide agree | 253 |
| Stored page pair only | 28 |
| Guide pair only | 5 |
| Total distinct programme pairs | 286 |
| Pairs establishing a missing URL | 0 |

All 197 unlinked courses remain unresolved. 35 have bound evidence with a stored pointer. No complete matched text in the coverage rows printed the missing course's own code. A candidate is not proof. Of the 197, 96 have a four-digit handbook programme lead. Five of those numbers pair with a different CRICOS in the crosswalk. Twenty-six have a candidate or historical search URL also in use by another course. These checks overlap. Shared URLs can be legitimate.

| Recorded coverage read outcome | Unlinked courses |
|---|---:|
| Fetch failed | 83 |
| Page refused | 45 |
| Identity mismatch | 36 |
| Identity refused | 24 |
| Read | 3 |
| Deferred | 1 |
| No coverage row | 5 |

The three reads cannot be promoted. 000845K resolves to school content. 084279G prints 113779J. 085468E prints 106822C. For missing links, first resolve historical registrations and obtain an authoritative programme register that includes the outstanding CRICOS codes. No speculative slug binding or repeated search.

**Existing link audit.** Filter LINKED_RECHECK_CODE for 21 active links whose stored text at that same URL names a different CRICOS without the expected code. Verify succession and source age before treating these as errors. Two additional records have differing evidence URLs and two name multiple codes. No links were retracted. CSV review reasons use the first applicable condition. Inspect the additional flags for overlaps. The recheck SQL reproduces live database counts. The guide comparison is separate.

## Awards

All four published awards below currently have zero mappings. The [screen](UNSW-award-screen.csv) lists review leads, never eligibility or an upload. The 20% column gives one prioritised reason per course. No historical candidate should be reactivated from this file.

- [International Student Award](https://www.scholarships.unsw.edu.au/international-student-award). All 665 historical candidates were superseded on 2 October Melbourne time. The other two courses have no candidate. No current scope decision or suggestion was returned. The [terms](https://www.scholarships.unsw.edu.au/sites/default/files/2026-07/unsw-international-student-award-international-admissions-diversity-pathway-terms-conditions.pdf) confirm 20% for 2026 and 2027 starters. Preserve the [eligible citizenship list](https://www.scholarships.unsw.edu.au/sites/default/files/2026-04/International%20Student%20Award_List%20of%20Eligible%20Countries.pdf), offer, full-time commencement, tuition payable to UNSW, location, calendar and programme exclusions. Check mixed degrees at component level. Verify diploma scope because the programme page and degree wording differ. Keep applicant conditions separate from course matching. Both PDF links were found on the saved page. No corresponding stored artefact was found in the checked URL family. 284 courses are first to check against the terms because they cleared the preliminary screen. This is not a count of eligible students or programmes.
- [SQA UGEX0006](https://scholarships.online.unsw.edu.au/scholarship/sc_al_search_detail.display_scholarship_details?p_scholarship_specific_id=1536). The stored UNSW detail refers to 2025. The [sponsor](https://sydneyquantum.org/program/sqa-undergraduate-research-scholarships/) closed the 2026–27 round on 8 October 2026. Route for a round-status correction before mapping. No new round established.
- [NDARC](https://www.unsw.edu.au/research/ndarc/research-impact/postgraduate-research/scholarships-at-ndarc). Stored body 19e6925a-29b5-4b39-a2bb-fb60da7c5394 supports the heading despite the title check. Seven research course titles merit inspection. Require the specified school, suitable research project, admission and scholarship assessment. Check successor programme names individually.
- [KoSASA](https://www.unsw.edu.au/canberra/study-with-us/scholarships/unsw-phd-scholarship-kosasa-member-universities). Stored body d0088f72-68ff-4296-ab61-fee541fb5616 explicitly names the award. Twenty Canberra PhD titles merit inspection. Verify the project, member university connection, appropriate master's qualification, unconditional offer and visa eligibility. No blanket PhD allocation.

## Copy to Claude

```text
CALLING CHAT: Platform Admin
CALLING AGENT / MODEL / EFFORT: Platform Admin / Not exposed / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Reconcile UNSW delivery using the latest read-only evidence. No new submission.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control

Use Master Plan §3b, existing owners and the current RM0 engagement. Do not double-count the handover. Preserve the Engine hold. No production decisions, publication, spend, automatic retries, builds or activations.
Read the latest UNSW-decisions.md beside your d93c54e report on the Admin review branch. Use UNSW-recheck.sql, not the pre-submission SQL. Do not resubmit Social Work. Show whether the current route can preserve TOEFL restrictions and uneven bands through Website and Zoho while leaving IELTS open. Report the exact failed stage if it cannot.
Keep indicative ATARs out of minimums and the six 99.95 items pending human rejection. Check the 21 LINKED_RECHECK_CODE records against any existing registration history before further acquisition. Keep 082197C separate from 110659H. Count scholarship candidates by status. Never restore superseded candidates. Check the 7 NDARC and 20 KoSASA leads against the named school and project evidence. Report SQA's closed round separately. Return only verified outcomes, changed record IDs, unresolved source needs and the smallest blocker. Distinguish read-only checks from actual changes.
```

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Apply [Master Plan §3b](../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). Preserve all holds.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 12 Dec 2026, 19:05 AEDT
