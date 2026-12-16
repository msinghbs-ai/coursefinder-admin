# AU53 course-link stored-evidence operator session — 16 December 2026

**PC-AU53-LINK-FIRST-20261216-01 / continuation · SS-Programme-Control · 16 Dec 2026 ~17:00–17:03 AEDT.** Append subsequent receipts to this record or its dated continuations. This is an operational session log, not a recording of credentials or a deployment/release approval. Platform Admin explicitly directed: start course links using containers and existing Firecrawl evidence, admit whatever is valid, update the register, and record this session.

## Scope and controls

53 AU institutions, active international course scope; first official course links before sequential fees/intakes recovery. Stored-first; no new paid acquisition, no additional caps, no new jobs/schedules, no manual lock/protected pause bypass (Curtin remains protected), no raw SQL or direct canonical write. Existing validated writer and exclusive cohort control remain. Existing independent production lanes may continue. S1-Build remains engineering owner. No global job run was triggered. Authentication succeeded via normal protected Admin sign-in; no account details retained.

## Observed data and evidence

| Scope/time | Observation | Qualification |
|---|---|---|
| Earlier AU53 reconciliation, 16:44 AEDT | 11,630 in scope; 2,669 missing links, 5,420 fees, 5,359 intakes | Earlier baseline, not freshly queried or changed by this session. See companion [priority-field reconciliation](2026-12-16-au53-priority-field-gap-reconciliation.md). |
| Live Admin PIM v2.17.0, Operations ~17:00 AEDT | 35,480 broader catalogue courses; Discovery and links 23,536 covered (66.3%); 7,532 awaiting link search; 4,634 finished no official link; 222 waiting for a person; +17 link rows in displayed period | Not AU53; row events are not unique first fills; operational rollups can lag. Never subtract these from AU53 gaps. Legacy course-link-search-worker paused; do not revive. |
| Live Layers 4, Course link / AU / Ready to decide | Queue displayed 955 (AU, not filtered to AU53), while broad course-link module initially displayed 1,327 all destinations. Top grouped holds: 232 multiple different stored pages, 209 exact-title proof rejected by AU tuition policy, 191 own-page CRICOS alongside another course code, 77 older fee-year gate, 30 official page changed. Further reasons include shared page 12, shared/generic page without own section 12, and fee/intake-specific gates. | These are review items, not missing-first-link courses or proven eligible writes. Field classification/cross-gating needs per-key trace, not indiscriminate approvals. |
| Live exact course search 054670D | Australian University of Theology Limited, Bachelor of Ministry (published). Catalogue Official course URL Pending extraction / Needs source discovery; no official website/course URL on file; adapter Failed; stored course page Not stored / fetch_failed; source identity bound; course-page proof Missing. | Contradictory public official-link vs underlying history/source state. No stored current source proof accessible in this session. |
| AUT 054670D, Evidence and history | Course page https://www.actheology.edu.au/course/BMIN02, found by url_list_variant, “in use”, “Could not be read”, read 14 Nov 2026 05:45; 3 Dec 10:02 same-address re-read; 18 Nov 17:36 CRICOS search “found” points to https://www.actheology.edu.au/course/BMIN20/; 13 Nov page refused or did not answer and prior match had zero candidates. AER shows BMIN02 bound, no stored copy/read, action disabled. | Two candidate addresses; must not equate either historical binding with official valid course URL. Old artifact 24872000-013a-4005-b8ad-3ecaf46bb9b9 recorded in earlier lane evidence as historical candidate; its current hash, identity and eligibility unverified. |
| Evidence screen exact artifact query | Search input accepted the above UUID and displayed it as a query chip; list still reported 352,851 matching stored files and showed recent unrelated unlinked course pages, with zero observations/no job; persisted across observations. | User-facing exact lookup did not isolate artifact. That is not proof that evidence is absent (query semantics/lag/backend cause unverified). |
| Layer 4 sample Adelaide University CRICOS 115678J Bachelor of Aviation | Hold “Two or more different stored pages prove this course”; existing page https://adelaideuni.edu.au/study/degrees/bachelor-of-aviation/ matches course name; proposed https://adelaide.edu.au/study/degrees/bachelor-of-aviation-pilot/ marked major/specialisation; stored copy 555345e6-4de6-4ea5-8d9b-2a763f4f1eeb saved 8 Dec, newer copy indicated; course 3855c0b0-a139-429c-8b39-c1fc0d08b0b5. | NO action: proposal not proved equivalent, existing page held; not a first-link admission. Layer 4 “Ready to decide” is not “safe to automatically approve”. |

## Execution receipt (only SS-PC actions)

| Measure | Verified this session |
|---|---:|
| Exact catalogue course inspected | 1 |
| Additional Layer 4 sample inspected | 1 |
| New Firecrawl captures submitted | 0 |
| Container jobs submitted by SS-PC | 0 |
| Container completion/build/hash receipts obtained by SS-PC | 0 |
| Valid official links admitted by SS-PC | 0 |
| Evidence-backed absence flags changed | 0 |
| Canonical/consumer readbacks of new writes | 0 |
| New schedules or spend-cap changes | 0 |

This is a **blocked operator attempt, not an admission or delivery completion**. Existing signed guarded page_text_v1 / D74 writer sequence exists in source; connector does not expose the required service invocation and no scoped stored-only operator action with exclusive reservation was established in authenticated Admin. “Add official URL” is a manual change path, and “Read with AI” describes a fresh read plus field fill, not a proven stored-only link operation. Neither was used. Existing protected human review queue has unresolved contradictory or cross-field holds; no blind approval. No direct SQL was run. Actual route/build, eligible key list, hash and writer receipt absent.

## Engine caveats and required module repairs (parked; no new implementation authority)

- **IR-028 (course-page-cycle):** already-linked selection cannot itself recover missing first links. Existing UniFinder or ECB-4 must demonstrate first-link path.
- **IR-029 (UniFinder candidate prep):** AUT example above confirms contradictory visible states; hidden provider-wide stored artifact hypothesis remains to be tested using exact stored hash and read receipts. The previous candidate artifact has not been reverified.
- **IR-030 (D74 fairness):** prior 27 same-address rebinds and zero first fills; measure current candidate offers by first link vs rebind.
- **IR-031 (link state):** AUT is an exact live contradiction; retain as actionable/unknown, never verified absent. Preserve the already-open review-only Pilot #2264.
- **IR-032 (fee schedules):** prior wait-clock hypothesis remains parked; not exercised today.
- **IR-033 (operator tooling/evidence selection):** exact stored ID search did not isolate historical artifact. No demonstrated finite AU53 stored-only operator-to-container handoff with valid key claims in this session. COORD must identify the existing guarded route and reserve the exact cohort; if necessary S1-Build repairs the existing Admin evidence/diagnostics or ECB-4 route under named authority. No new endpoint assumed.
- **IR-034 (cross-field classification):** the AU course-link review grouping shows tuition-year, tuition-policy and intake-specific holds. Confirm whether these are misclassified review records, intentionally coupled gates, or stale reasons. Preserve every genuine link identity, fee and intake protection. If a valid independently proved official link is blocked by an unrelated fee/intake failure, separate its field-level admission from those held values in existing typed candidate admission/ECB-4, subject to named authority. Reconcile correct field bucket and first-fill counts; never approve a stale or wrong-specialisation candidate. 

## Resume protocol

1. COORD confirms exclusive finite current AU53 keys and an existing usable guarded operator action or designates the existing authorised operator. No conflicting live writer claim.
2. Retrieve exact existing Firecrawl artifacts by provider/evidence ID/hash. First AUT 054670D and historical found-but-unadmitted cohort; no automatic recapture. Resolve BMIN02/BMIN20 against course identity, award, audience and current proof. Reject wrong sibling (prior Federation 104808F vs 118376K).
3. Submit only eligible stored hash to existing signed page_text_v1 container route when needed; record route, build, job, hash, result, matching identity and actual receipt. No inference from an accepted job alone. Existing writer checks and protections remain; valid links through D74 or current governed admission route; ambiguous candidates Layer 4; no-page absence only if positively proven under approved contract.
4. Report unique first-fill versus rebind, retained canonical and Website/Zoho readback; unchanged replay no duplicates. Evidence absence, missing artifact, temporary failure, ambiguity, hold/lock, and read/proof failure remain separate; exclude only verified applicable absence from actionable-gap metrics, preserve gross denominator and audited reason.
5. Update this session record, the existing CourseLink register (current writer to be named by COORD), and INTERNAL-REQUESTS.csv as evidence arrives. Then move through official fees and intakes for each link-cleared provider cohort; independently valid official schedules/calendars still allowed under existing protection.

Links: [Admin catalogue](https://coursefinder-pilot.techm.workers.dev/#courses) · [Layer 4](https://coursefinder-pilot.techm.workers.dev/#layer-4-review) · [existing internal requests](../../integrations/INTERNAL-REQUESTS.csv) · [Pilot #2264](https://github.com/msinghbs-ai/coursefinder-pilot/pull/2264).
