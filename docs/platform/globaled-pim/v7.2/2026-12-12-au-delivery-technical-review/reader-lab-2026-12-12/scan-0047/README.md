Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: RM0 • Reconcile the 00:47 AEDT Sunday scan and isolate missed admission opportunities.

# 13 December 2026 | AU capture and admission review

**Leave the US$200 combined daily cap unchanged.** The Platform Admin confirmed this choice during the review. No setting, data, job, schedule, decision, branch in Pilot or release was changed by this review. Zero paid requests. The audit below covers the running system independently. The Drive checkpoint returned HTTP 400 FAILED_PRECONDITION. GitHub holds this record.

## What actually changed

- At 00:40 the cycle's own record showed 450 due, an open credit gate, zero capture requests and zero reads. At 00:55 it reported 1,655 due after 33 requests and 24 reads. At 00:58 it reported 1,449 due after 44 requests and five reads. Another 179 were held for host failures, 140 Melbourne and 39 Western Sydney. A smaller due count is insufficient evidence of a successful capture.
- At 01:01 AEDT, 20 of the last 23 recorded scheduler passes for the course cycle were deferred. In the trailing 15 minutes the latest field ledger showed 51 same, 588 held and zero changed. Host failures accounted for 537 of the held fields across 179 courses. A separate bulk receipt showed one admission in those 15 minutes. [Read-only scan](cycle-health.sql) separates these measures. The backlog, holds, requests, page receipts, reader results and new catalogue values are different units. The field ledger shows the latest state per field and can be overwritten. The blank-before count is only a review signal. Confirm a true fill against canonical history.
- The 00:47 scan's change was on JCU 113866K, from A$30,173 to A$30,176 for 2027 annual international tuition. The A$30,176 row was already present before Sunday. Two Sydney bulk admissions since midnight were verified active in the catalogue, 083648F at A$48,600 total and 083650A at A$32,400 total for 2027. Website and Zoho visibility were not verified.
- The 00:37 wave used one Torrens credit. Its prepared result proved the international view on a shared course address. Only 099641D printed. Both 099641D and 121236G had no fee match. The 099641D intake quote was held. No bulk admission was found against evidence ca2adb45-bd89-49fc-b9b8-53d2cedacb55. The previous paid wave at 20:37 spent five credits on La Trobe generic pages without international proof. Retain Sydney's verified route. Prioritise the Melbourne course cycle and those specific low-yield addresses before discussing broader pauses.

## A reproducible Melbourne routing failure

[Paired SQL](melbourne.sql) • [43-course results](melbourne.csv). Import CRICOS codes as text. The cohort is completed Melbourne course-cycle requests between midnight and 00:55 AEDT. Each prior result is the latest earlier non-truncated prepared page with the same requested tab, matching stored hash and identical click actions. The prior and current evidence IDs remain distinct. The view, vet, linkage and active status checks use live definitions and can change on replay.

1. Melbourne mapping v56 specifies `/find/courses/{any}/{slug}/how-to-apply`. The active `security.declared_view_url_v1` builds a data path only if there is no `{any}`. With actions present, the function falls through to the base URL. The cycle sent the correct clicks to the overview on **43 of 43** completed requests. All had prepared text. The live precheck rejected 39 on the international marker and four on course identity.
2. Forty had a matching stored How to apply tab. All 40 passed the same-course URL test. Applying the existing v56 checks yielded **24 passes**, 14 without the marker and two with variant mismatches. Three lacked a comparable stored tab.
3. All 24 had prior field reads that printed the right code. Seven already have all nine returned 2027 dates active from the same copies. The other 17 returned no match and have no active 2027 date. Thirteen of the 17 had a month signal. Never assign an intake year from an application deadline alone. For example, 094859D mentions a 2027 announcement for 2028. 071999D says 2027 applications are closed. 023185G has a July restriction by specialisation.
4. Do not replace the mapping globally with a suffix or weaken the international marker. The same-course data-path validator and the address builder have different template support. Preserve the fee module's separate v30 fees tab. For a supported single intervening path segment, require the same official host, exact course slug, safe path and the field's tab. Reject an unresolvable path before paying. Test a valid graduate and undergraduate, a wrong slug, multiple segments, a redirect, the wrong campus, missing markers and an already-suffixed URL. Use the saved pairs first. A successful replay on the nine known dates should result in zero duplicate rows.

## Queue and release decision

Course-page priority 6 follows protected tasks at priorities 1 to 5 even after starvation. The 14-day p95 estimate plus the configured margin reserves about 63.7 seconds of a 110-second finish window. Over 46.3 seconds of earlier work can defer the cycle. Inside the cycle, the 45-second window closes capture at 38.25 seconds. Earlier UniScout work can run until 45 seconds. The per-step timer was not logged, so the exact time used at 00:40 is unknown. Give overdue work a bounded slot and reserve capture and read time before expanding throughput. Keep the existing credit and timeout limits.

[Validator PR #2165](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2165) addresses the timed-out identifier lookup seen at 00:37. It requires written confirmation by name under the Engine stop. S1-Build must renumber above the then-live head, rebase, repeat the guard, parity and rehearsal checks and prove a successful scheduled run. Track independent proof, write-stop and platform-health errors separately. [Earlier decision and UNSW controls](https://github.com/msinghbs-ai/coursefinder-admin/blob/38a4289a264712bf3660d4a5778d6404ac6ebc82/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/COORD-S1-AU-SCAN-FINDINGS-2026-12-12.md). The separate UNSW missing-term proposal adds dates to already covered courses. Keep Commerce 92 and Economics 87 as indicative evidence only.

## Copy to Claude

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Under Master Plan §3b, read this 00:47 follow-up. Leave all limits unchanged by Platform Admin direction. Update scan interpretation using cycle-health.sql. Report admissions and gaps separately. Reproduce the 43 Melbourne cases using melbourne.sql, inspect the 17 no-match cases against exact year and scope evidence, and check the three missing tabs in stored material. Do not pay to repeat unchanged inputs. Preserve v30 fees and v56 intake proof. Check whether existing configuration can address the tab without losing D74 proof. If not, report a narrow engine change for named approval. Keep #2165, bounded scheduler service, missing terms and any route pauses as separate decisions. No new PR or override authorised. RM0 ENG-PC-20261213-AU-SCAN-0047-RM0 already records this human engagement. Do not log it again.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control with net new fields, unique courses, holds, actual spend and canonical and consumer readback.
```

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Verify the paired cases and report outcomes under existing authority.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 13 Dec 2026, 01:03 AEDT
