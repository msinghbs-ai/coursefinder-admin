Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Review the 21:36 AU scan and separate evidence work from release authority.

# AU decision brief · 12 December 2026 · 21:45 AEDT

**Recommendation only.** No approvals, relay, release, scheduler changes, paid requests or catalogue changes made. The Drive checkpoint failed with HTTP 400 FAILED_PRECONDITION. GitHub is the review record.

## First resolve these six La Trobe fees

The previous 20:37 wave's La Trobe field job bd4153ce finished. None of its five generic pages proved the international view or returned a fee. A false flag alone does not establish a domestic view. The direct data route already has a control. For Bachelor of Business, the ordinary page returned no fee, while stored 2027 international data for 019479E and 083528C returned A$45,200, matching active tuition. The stored Diploma of Engineering Technology international path failed the view check. The other three generic slugs were absent from the exact 2027 international URL group checked.

For the most recent stored hashed artefact per distinct 2027 international URL and latest successful hash-matched field result, 175 of 184 URLs proved the international view. 170 returned a fee. 168 positive international-view fee reads matched 122 distinct active international courses by CRICOS. For 116 courses the active annual amount matched the amount read in this comparison. These are historical controls, not new admissions. Six lacked active international provider tuition for 2027.

| CRICOS | Course | AUD annual candidate | Evidence ID | Latest hold |
|---|---|---:|---|---|
| [024379M](https://www.latrobe.edu.au/courses/data/2027/international/bu/doctor-of-nursing-professional-doctorate) | Doctor of Nursing (Professional Doctorate) | 43,800 | b18e64c6-3da7-4d3a-913d-5d78312a879e | Existing key |
| [029305M](https://www.latrobe.edu.au/courses/data/2027/international/bu/doctor-of-social-work-professional-doctorate) | Doctor of Social Work (Professional Doctorate) | 43,800 | 5bdf3cea-2747-4f33-b60e-88d6115157e8 | Existing key |
| [017544F](https://www.latrobe.edu.au/courses/data/2027/international/bu/master-of-education-research) | Master of Education (Research) | 38,600 | c5158bdf-dd7d-43d4-b572-61d3d07964b9 | Existing key |
| [071896M](https://www.latrobe.edu.au/courses/data/2027/international/bu/master-of-psychological-science-research?v=0.1.4) | Master of Psychological Science | 46,200 | 905ae254-fffa-4e02-9d78-469a8bae2354 | Binding |
| [110240B](https://www.latrobe.edu.au/courses/data/2027/international/bu/master-of-social-work) | Master of Social Work | 40,000 | 2438d631-fea2-43d6-9d6f-466300d63f3f | Existing key |
| [0101141](https://www.latrobe.edu.au/courses/data/2027/international/sh/doctor-of-midwifery-professional-doctorate?v=0.1.7) | Doctor of Midwifery | 43,800 | 081a8377-e28e-426a-8d59-723fff4d937d | Binding |

The four existing rows have the same source, key, amount and evidence as the candidates and status unverified. security.d74_fee_batch_v1 excludes the source and key combination even for inactive rows, before it would call the native writer for a new fee. There were 435 recorded conflict dispositions for these four artefacts. Find why they were unverified before attempting any recovery. No new key, duplicate insert or direct status flip. Check campus, course title and audience for the two binding cases. The data address and the public course link can differ.

## Validator and spend

[Pilot #2165](https://github.com/msinghbs-ai/coursefinder-pilot/pull/2165) is open at 370992d2. Both live function body hashes match its starting values. The PR records a 9 December speed-only approval. Reconcile that with the later Engine stop before any release. Its 20261214050000 migration predates the live head 20261216220000. Verify ordering, baseline, identical results, current checks and deployed UAT through S1-Build. The old auto-merge stopped when main was red. That historical failure does not establish the present state of main.

At 21:07 and 21:22 validator timeouts occurred in course identifier lookup. At 21:37 the timeout surfaced in admin_control_events during the follow-up receipt check. Measure both with the same batch. A timeout location does not by itself prove the root cause. The checked capture meter was 13,937/16,000 at about 21:41. Three paid captures after 21:37 belonged to Optimum Training Academy. No 21:37 AUTO-WAVE completion message was visible by 21:44. Do not attribute unrelated calls to the wave. The seven-PR [draft](../ENGINE-DECISION-CONSOLIDATED-2026-12-12.md) stays separate.

## UNSW rehearsal received at 21:45

[COORD-S1 rehearsal](COORD-S1-UNSW-EXTRA-TERM-REHEARSAL-2026-12-12.md) added only 31 May in an isolated rollback for 008727G and 015787C. Replay added zero. No live admission. The full write fence, manual lock rejection and both proof routes still need tests. I reproduced 34 dates on 28 courses with the read-only check. Prioritise 29 single-campus cases, hold five multi-campus cases. Four older candidates lost the current evidence binding. Use the latest bound page for eligibility. Keep older evidence for audit. No silent fallback when current year proof is missing. Use 015787C for the positive control and 008727G as the stale-evidence rejection. The change could add dates, with zero additional courses gaining their first start. The capture meter reached 13,943/16,000 at 21:45. The last visible wave message was still 20:37.

## Copy to Claude

```text
CALLING CHAT: Platform Admin
CALLING AGENT / MODEL / EFFORT: Platform Admin / Not exposed / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resolve the AU scan findings with existing authority. No blanket approval.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control

Apply Master Plan §3b and use the existing RM0 record. Do not count this handover twice. Keep all production holds. No new paid calls or unapproved actions.
1. Reconcile the 21:37 wave by run ID, evidence, actual view and net admissions. Recommend a provider-specific pause for low-yield paid captures. Keep proof, validation and stored reads independent. Do not alter a schedule without applicable authority.
2. Use the six La Trobe evidence IDs in this brief. Explain the four unverified fee rows and two course-binding failures. Reuse stored international controls. Reserve a single free test for an unresolved course with an independently confirmed international URL. No bulk direct reads. Prepare free sitemap leads only. No automatic linking.
3. Reconcile the recorded speed-only approval for #2165 with the later hold and the current migration head. Return a release-ready decision for this fix separately. Check both the identifier lookup and receipt follow-up. No merge or deployment.
4. Accept the rolled-back rehearsal as partial proof. Do not repeat the same test. Use the latest bound evidence. Prepare a separate UNSW-only add_missing_term change request using 015787C as the positive control and 008727G as the stale-evidence negative control. Cover both proof paths, locked records, concurrency, replay and the live write fence in isolation. No live extra-term change. Leave the seven-PR package, three English reviews and minimum-score writes on hold. Retain Commerce 92 and Economics 87 as indicative evidence only.
Report verified catalogue changes and Website/Zoho results separately. Do not present review items as admissions.
```

[UNSW reader audit](UNSW-container-audit.md) · [UNSW decisions](UNSW-decisions.md)

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Follow [Master Plan §3b](../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). Reconcile the six gaps and separate the release decisions.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 12 Dec 2026, 21:45 AEDT
