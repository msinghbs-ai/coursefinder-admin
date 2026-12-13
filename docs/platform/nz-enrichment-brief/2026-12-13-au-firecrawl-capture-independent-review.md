# Firecrawl capture review for 53 Australian providers

**13 December 2026 AEDT · SS-Programme-Control · RM0 · F-OPS.08 and F-FEE**  
Independent review of [COORD-S1’s capture audit](../globaled-pim/v7.2/coord-s1/2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md). Read-only production checks from 12:26 to 12:36. The scope is independent review only.

## Decision for the Platform Admin

**Revise `Engine-FirecrawlRequestControl` before approval.** Keep the existing format card, add reliable caller and cost tracking, and preserve the current request for each lane on release. Mapping every lane to `page_html` would change caching. A global delay, a Bond-wide recapture and JSON extraction have no demonstrated benefit here.

The first useful work is already in storage. Reconcile **12 Sydney courses** with matching unverified fees and no 2027 fee decision in the ledger. Separately, **122 Bond courses** have an official link and a dated 2027 intake, lack qualifying tuition, and have a stored fee-page candidate. Both counts measure work to check. Neither predicts admissions.

## 1. Reconcile requests, calls and credits

The audit’s approximate caller rows add to **22,723 attempts and 16,743 credits**. I used a fixed seven-day interval from 6 December 12:35 inclusive to 13 December 12:35 exclusive, Melbourne time. The cohort is 45 active AU universities and eight active AU university colleges. I counted individual requests by `pipeline.ondemand_crawls.created_at` with a non-null `page_url`. Counts reflect recorded state at read time.

| Caller or attribution | Requests | Done | Failed | Refused | Starting | Recorded credits | Null credits |
|---|---:|---:|---:|---:|---:|---:|---:|
| Course cycle | 8,585 | 7,320 | 1,078 | 187 | 0 | 6,863 | 1,163 |
| Workflow fetch¹ | 8,623 | 7,924 | 659 | 20 | 20 | 3,991 | 479 |
| Declared view | 605 | 147 | 458 | 0 | 0 | 417 | 188 |
| AUTO-WAVE¹ | 943 | 647 | 282 | 14 | 0 | 926 | 270 |
| UniScout mention¹ | 146 | 135 | 9 | 2 | 0 | 136 | 10 |
| Other claude_session¹ | 10,916 | 9,569 | 1,168 | 179 | 0 | 9,394 | 837 |
| Remaining callers | 306 | 293 | 13 | 0 | 0 | 188 | 6 |
| **Total** | **30,124** | **26,035** | **3,667** | **402** | **20** | **21,915** | **2,953** |

¹ The four rows splitting `claude_session` use reason text in order. Match workflow fetch or declared fetch, then AUTO-WAVE prefix, then UniScout mention, then remainder. The stable caller total is 20,628 requests and 14,447 credits. Reason text cannot prove an external schedule fired or who operated a request. Credits are ledger sums. Missing amounts can include requests refused before dispatch. They are neither confirmed spend nor a vendor balance.

- **Separate multi-page crawls.** A further 29 site jobs stored 7,642 pages and recorded 7,627 credits. The two request types sum to 29,542 recorded credits. Eleven failed individual requests still have a stored page count. Keep the job state distinct from the evidence.
- **Separate vendor calls.** `pipeline.firecrawl_calls` by call time records 23,217 page scrapes for 21,896 credits plus 20 original-file scrapes for 15. The four-credit difference from individual requests is unresolved. The 23,217 page logs have no run or item IDs. Avoid joining by URL alone or adding the two credit ledgers. The worker can estimate credits when a vendor response omits them.
- **Separate the daily control.** The 16,000 setting covers the Sydney-day page-request sum across providers for the cycle and workflow checks. For requests created before 12:35 the recorded sum was 6,789, including 4,564 for these 53. For the 12:06 cut the later read gives 6,688 by creation and 6,659 also finished by the cut. The quoted 6,669 cannot be reproduced exactly. The account balance remains unverified.

### What needs recovery

**Sydney.** Of 605 requests labelled `declared_view`, 603 were Sydney recaptures or tests on 11 December. All 458 failures were Sydney. Only two requests have the gap-controller reason, both successful. The 75.7% failure rate describes the shared label. It cannot establish the scheduled controller’s failure rate. Of the 458 failures, 268 were `NOT_RECORDED`, 76 no answer, 68 HTTP 500, 44 stopped and two other non-accepted responses. Exactly 268 credits were recorded for the 268 recording failures, with one linked page. The worker uploads the files before recording the evidence. Check retained files and the recording result before any retry. A follow-up at the 12:06 cut found a later completed request for every one of the 227 distinct URLs, but none with the identical action list. Verify the intended view before reuse. Missing evidence after upload does not prove a vendor capture failure.

**Queensland.** Twenty individual requests from one failed workflow on 7 December, 08:53–09:11, still show `starting`. All 20 fetch plans are still `planned` and their 20 open request windows expired. Reconcile worker results, evidence and reservations under the existing recovery process. Do not assume an expired request is settled, refund unknown spend or send a duplicate.

## 2. Course coverage and the actual fee gap

There are **9,094 course-cycle records**. Counting non-null evidence IDs gives 5,450. This includes 318 marked captured elsewhere, 352 with no buildable view and 38 with failed vetting. The **4,742 stored** rows each have a distinct evidence ID and hash. Of these, 4,714 had evidence less than 24 hours old at the check. The live cycle reads `workflow.university.cadence_days = 1` with a six-hour retry for specified failures. Seven days is the analysis window and the code fallback.

| Current outcome | Courses |
|---|---:|
| Stored by the cycle | 4,742 |
| Captured elsewhere | 1,450 |
| No outcome yet | 1,177 |
| No buildable view | 1,144 |
| Capture failed | 332 |
| Host held | 113 |
| Capture refused | 94 |
| Failed vetting, including 37 variant mismatches and five missing international markers | 42 |
| **Total** | **9,094** |

The last six rows total **2,902**, while the pasted audit states 3,644. The 1,450 captured elsewhere need their own linkage check. The cycle can mark a recent URL or query variant as captured elsewhere without replacing the old evidence ID. None of the 318 retained evidence IDs in that group had a cycle read timestamp at or after the newer capture. This says nothing about reads by another route.

Latest successful `fields_v1` result per stored evidence ID, ordered by recording time and then job ID, reproduced **3,000 fee reads, 3,357 intake reads and 2,199 non-null IELTS results**. All three coincided on 1,670 pages. The 1,742 fee misses split into 831 `no_match`, 792 `no_fee_pattern`, 86 `not_international_view`, 23 `no_page_year` and 10 `year_conflict`. Preserve the audience and year holds. A missing rule or a failed match cannot establish that an institution does not publish a 2027 fee.

Using the [OD3 link, tuition and intake tests](../globaled-pim/v7.2/coord-s1/2026-12-13/OD3-ONE-FIELD-COHORTS.sql) on these 4,742 active international courses, **3,547 already qualify for 2027 tuition**, leaving 1,195 gaps. In 1,016 cases tuition is the only missing field. A qualifying fee requires active international provider tuition for 2027, positive AUD amount, basis and evidence. A qualifying intake requires a dated, evidenced active 2027 start. Results below apply only to this stored subset.

| Provider | Stored | Missing qualifying fee | Only fee missing | First check |
|---|---:|---:|---:|---|
| UNSW Sydney | 401 | 401 | 394 | Confirm 2027 international source and basis. Never infer annual tuition from a unit rate. |
| Bond | 148 | 148 | 122 | Read separate fee pages and verify the selected year. |
| Torrens | 108 | 108 | 99 | Check the schedule against the course and edition, then the missing rule. |
| Central Queensland | 67 | 67 | 57 | Reconcile schedule and 63 non-matching page reads. |
| ANU | 313 | 37 | 37 | Separate missing year from non-match and incomplete loads. |
| Western Sydney | 175 | 14 | 13 | Check official schedules. Already covered on 161 courses. |
| Flinders | 257 | 41 | 9 | Test existing scope and pattern before fetching. |
| New England | 93 | 9 | 7 | Reuse the 84 existing qualifying fee rows. |

### The 52 courses with an extracted 2027 figure and a fee-only gap

Of 63 extracted 2027 amounts lacking a qualifying fee, 52 had both other fields. Joined to `pipeline.field_check_ledger` on course, fees and 2027, the outcomes were as follows.

- **12 Sydney courses have no fee decision in that ledger.** Each has an unverified annual fee for the same amount against different evidence. Compare the stored quotes, edition, course and audience before reusing the existing validator. Do not promote by amount equality.
- **39 have holds.** These include 21 unproved years, seven native-row conflicts or missing keys, five outside the level band, two missing level bands, two reader audience failures and two validator disagreements. Ten refer to different evidence from the latest cycle read. Recheck evidence identity before treating those holds as current.
- **One Queensland course, 082629F, records `same`.** Its active 2027 annual tuition row lacks an evidence ID. Reconcile provenance through the existing service before counting it.

Sydney review set by CRICOS code

```text
001292G, 009982F, 019182M, 023334K, 023939C, 050004D
058362F, 074245M, 077102B, 083632C, 090281G, 108337M
```

## 3. Bond needs the correct source before a delay

All 148 latest cycle-page text reads contain a main navigation loading message. None contains “enable JavaScript”, and removing the two menu phrases leaves no other “loading” text. All 148 cycle fee reads have `no_fee_pattern`. The fee rule needs to be qualified independently of the page load. The [official architecture programme](https://bond.edu.au/program/bachelor-of-design-architecture) and its [separate fees page](https://bond.edu.au/program/bachelor-of-design-architecture/fees) illustrate the source split.

I matched the course link without its query or trailing slash to the exact official `/fees` path, excluding language queries. This is a candidate match only. I inspected stored reader text where available.

| Course-level check | Result |
|---|---:|
| Cycle page with a fee miss | 148 |
| Separate fee page in storage | 146 |
| With successful page text on at least one matching fee copy | 60 |
| With stored copy and no page-text result | 86 |
| With a fields_v1 attempt on the matched fee copies | 0 |
| With 2027 somewhere in fee text | 10 |
| With 2027 visibly selected | 2 |

All 122 tuition-only gaps have a stored candidate. Use the existing fee-list priority, then the stored copy and configured reader. Preserve the overview for links and intakes. Verify the selected edition, international view, exact programme and fee basis before any value is eligible. Do not multiply semester fees or use ancillary costs. Check whether the remaining two courses have another official fee source.

| Test case | Expected treatment |
|---|---|
| [Bachelor of Communication](https://bond.edu.au/program/bachelor-of-communication/fees), 063062J, evidence prefix `636700ca` | 2027 is selected and the page labels a semester fee. Test the reader and independent validator. The fee is the sole gap. |
| [Diploma of Arts](https://bond.edu.au/program/diploma-of-arts/fees), 0101729, `4995f6f8` | 2027 is selected. A dated intake remains missing too. |
| [Juris Doctor](https://bond.edu.au/program/juris-doctor/fees), 093923J, `4dc2d3a4` | 2026 is selected and 2027 appears as an option. Reject the displayed amount for 2027. Six of the ten courses have this year-selection problem. |
| [Bachelor of Design in Architecture](https://bond.edu.au/program/bachelor-of-design-architecture), 0101291, `abe5f51a` | The body identifies 0101291. The first code returned is 078184J. Verify the course section and ignore related programmes. A separate fee copy exists under `9bab29da`. |

Across the 148 cycle pages, all expected CRICOS codes occur in the reader’s list but 16 differ from its first code. This is a regression test for identity. It does not establish a wrong admission. Two remaining fee texts mentioning 2027 require separate treatment for a suspended programme and a short English course.

## 4. Changes to the proposed controls

1. **Keep release behaviour stable.** All 23,217 page calls at the 12:35 cut requested full raw HTML and Markdown with AU and en-AU. None sent `maxAge`, `waitFor` or a vendor timeout. There were 6,439 calls with actions. The 45 seconds is a client timeout. Firecrawl reported **4,558 cache hits**, 11,805 misses and 6,854 unknown. [Firecrawl’s scrape reference](https://docs.firecrawl.dev/api-reference/endpoint/scrape) explains the default cache policy. The client only forces `maxAge=0` for a resolved fresh profile. Start unmapped or with `lane_own` and verify the resulting request. Treat forced freshness as a separate operational decision. Cache hits do not establish staleness or savings.
2. **Give callers distinct identities.** The live routes resolve to `capture_course_cycle`, `course_cycle_retry`, `capture_declared_view` and `uniscout_probe`. Workflow and ordinary chat can share `capture_claude_session`. AUTO-WAVE is only distinguishable here by text. Pass the authenticated origin and effective lane separately from the accounting use case before exposing independent controls. Preserve cookie-only direct reads, file capture and multi-page jobs as different routes.
3. **Protect existing view steps.** The current card omits the capture lanes. The live server checker validates profile references without enumerating a fixed lane list. The worker already resolves provider overrides. A non-empty profile action list currently replaces declared actions. Keep the international click and year selection authoritative, reject incompatible profiles and require the HTML needed by the recorder. Test the effective wait against the client timeout even when the profile omits its own timeout. Existing declared-view configuration supports bounded click, wait and scroll actions.
4. **Complete the audit trail.** Retain the 40 `original_file` format markers. Record the capture ID, origin, lane, mapping version, effective profile and version, requested formats, cache policy, wait, action fingerprint and time budget. Correlate the call, returned cache state, actual or estimated credits, storage, evidence hash, vet, field result and admission. Record pre-dispatch refusals separately. Never log cookies or credentials. The call log already contains the request. Reuse it.
5. **Show what actually ran.** In the existing card show scheduled time, effective state, last due, last start, last result, next eligible time and age. At 12:36 the enabled daily mapping target still showed a last start on 9 December. Show external schedules as unverified unless their own history confirms them. Separate vendor calls, attempted requests, usable evidence, qualified fees, admissions and consumer readback.
6. **Prove the change.** Compare the existing and proposed outgoing requests before activation. Check a plain page, a declared international view, a provider-specific override, a direct cookie read, an original file, a blocked duplicate, a failed recording and an expired workflow. Demonstrate positive and negative Bond fixtures, no repeated payment for unchanged evidence, and two unattended cycles with attributable results. Restore only the affected profile mapping if results regress. Preserve all manual locks, D74, Layer 4, budgets and consumer controls. Keep JSON off.

## Evidence and limits

- [Capture routing and recording](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/ondemand-crawl/index.ts) · [Profile resolution and caching](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep/firecrawl.ts) · [Fee reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep/ondemand.ts) · [Lane list](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/src/lib/fc-profiles.js) · [Admin card](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/src/FirecrawlFormatProfiles.jsx) · [Rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/CLAUDE.md).
- Live definition MD5 prefixes for reproducibility, using `pg_get_functiondef`. Cycle tick `64f05591`, capture v2 `f120b7d8`, v3 `0e1ce296`, workflow `18ab9ae4`, UniScout `1673b29e`, declared-view capture `b8bc4389`, profile checker `db15989f`, profile save `2a46d1fe`. Version 1 had 22 mapped lanes, no capture-lane mapping and no provider overrides. The save route requires a signed-in Platform Admin and a reason. The card supplies an expected version.
- The earlier 12:06 window contained 30,107 individual attempts and 21,915 recorded credits. It had 4,557 hits among 23,183 page calls. The main table uses the 12:35 cut throughout. Cycle, reader and catalogue figures are point-in-time checks, not historical snapshots. Only the selected source and delivery claims were tested. Stored reader text is not a visual inspection of each rendered page.
- Review impact was zero production writes, zero re-captures, zero reader jobs, zero Firecrawl credits and zero platform AI calls. No release, live settings edit, new admissions or consumer verification. S1-Build retains implementation responsibility under [Master Plan §3b](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). This review grants no activation or release authority.
