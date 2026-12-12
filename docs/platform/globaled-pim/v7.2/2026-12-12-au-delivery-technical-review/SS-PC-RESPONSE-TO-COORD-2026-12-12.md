# Decision on COORD-S1 concerns · 12 December 2026

Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Independently assess [COORD-S1’s ten concerns at 8590fbd](https://github.com/msinghbs-ai/coursefinder-admin/blob/8590fbd21922bee754ad4c3a75ac3b6fbbd214ed/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/COORD-S1-CONCERNS-2026-12-12.md), check the disputed controls and consolidate one Engine decision.

**Use the [consolidated draft](ENGINE-DECISION-CONSOLIDATED-2026-12-12.md) if adopted.** It replaces the original options and the proposed four-line addendum. Six work packages, seven unique names. No approval, production change, outreach, cap change or hold release has occurred. [Thirteen read-only checks](coord-clarifications-audit.sql) reproduce the key findings alongside the [original preflight](build-plan-preflight.sql). Times below are AEDT on 12 December unless noted otherwise.

## Operational decisions

**Escalate to Firecrawl privately.** The [support draft](FIRECRAWL-SUPPORT-DRAFT-2026-12-12.md) contains timestamped examples, two vendor IDs and concrete questions. Ask for billing-period usage and failed or disconnected request reconciliation. Do not share internal SQL or provider data. The missing local balance feed requires an internal owner as well. A vendor reply is unnecessary for stored-evidence work.

**Apply the documented dollar rollback and decide the independent credit setting separately.** D71 in the [decision register](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/DECISIONS.md) is the US$200 combined daily exception to 23:00 today. The current setting reason explicitly says to return to US$25. The 08:42 change to the capture limit has its own audit event and no corresponding timed rollback in the event. I found no direct scheduled reset in the jobs checked. Confirm any external automation and verify the values actually in force. A mandate expiry cannot change a database value by itself.

| Control | Verified source | Recommendation |
|---|---|---|
| pipeline.budgets.paid_daily_cap_usd | Event 103180, 6 Dec, US$25 to US$200. Paid Firecrawl and AI combined. | At 23:00, restore US$25 unless explicitly superseded. Do not open another day’s allowance at 23:00. |
| pipeline.fetch.daily_firecrawl_credits_max | Event 188956, 08:42:05, 8,000 to 16,000, reason “Scan”. Event 101275 shows the previous 8,000 arose under D65, itself temporary. | Recommend 8,000 at 23:00 as an explicit new operating decision while measurement is unreliable. It is a ceiling, never a target. This is not a standing D71 requirement. Do not authorise a credit purchase. |
| firecrawl.daily_budget_total and firecrawl.ondemand_credits_per_day | Both set to 40,000. Separate controls with different enforcement. The latter's help text calls it reference-only while spend_reserve_v1 still has a corresponding check. | Leave unchanged for this review. Include actual enforcement in WP2. A configured allowance is not proof of available credits. |

Under D52, approved changes are made through Settings with a reason. The operator verifies the old and new values, observer timestamp, current reservations, decision reference and effective gate at 23:00 and after midnight. If the spending incurred already exceeds a restored ceiling, hold incremental paid work under that ceiling. Keep stored reads and lawful independent processing going. Do not reinterpret an on-demand override as a policy exception. No new automatic reset job or pasted production UPDATE is proposed.

### The 13,375 figure is real but measures something else

The call ledger through 11:34 exclusive contained 10,680 named capture credits, 2,637 maps, 30 search and 28 site checks. Total 13,375. The live course cycle and workflow fetch gate sum credits on **ondemand_crawls with page_url present** from Sydney midnight. This matches Melbourne midnight on this date. The workflow has an on-demand override. At 11:53:03 the actual capture meter was 10,912 of 16,000, all logged calls were 13,734, settled reservations were 13,664 and 33 units were reserved or uncertain. These measures overlap. The nominal 5,088 capture headroom is not spend permission or a reconciled balance. Investigate differing attribution and settle by attempt rather than assuming leakage.

The latest Firecrawl observation found was **3 Dec 10:15**, for a period ending 8 Dec. At 11:58 the internal usage function reported 13,788, billed_today returned 0 and fc_vendor_estimate_v1 returned NULL. The billed function falls back to zero when it lacks a usable balance pair. The old firecrawl-credit cron is inactive. The active panel rollup does not demonstrate a successful balance collection. Check any replacement owner, authorisation and failed observations before touching schedules. The true remaining balance and billed total are unknown. Do not present this as free traffic or a confirmed vendor fault.

WP2 must display age, last successful observation, billing period, internal estimate and unresolved spend separately. Require an appropriate opening and current observation in the same period or a reconciled vendor report. Test stale, absent, single-observation, period rollover and timeout cases. Reserve before starting a batch with an atomic check of amount already consumed, pending work and proposed maximum. A single gate check before a loop of submissions is insufficient near the cap. Observe all applicable limits and never silently count a client timeout as zero cost.

## Calendar correction and scope

[Source-order PR #2236](https://github.com/msinghbs-ai/coursefinder-pilot/pull/2236) sets a decision path. When it receives no_page_year and no approved calendar exists, it can return calendar_decision with evidence_pending. The executor raises a provider flag. This branch alone does **not** admit a date. The more important issue is that [the intake reader](https://github.com/msinghbs-ai/coursefinder-pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep/ondemand.ts#L438-L479) returns read, no_intake_pattern, bad_pattern or no_match, with [intake_month_only_seen separately](https://github.com/msinghbs-ai/coursefinder-pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep/ondemand.ts#L566-L567). The picker is checking a fee-style status on this path.

Check 07 counted 15,662 successful stored fields results on 8932310b5ecc from midnight to 11:50. None had intake_status=no_page_year. 1,097 no-match or no-pattern results had a month signal. Another 1,103 successful reads also had that signal. It cannot be used alone to generate a date or decide a field is missing. Verify each proposed period against the course edition and exact scope.

**Separate D80 path.** The STABLE d74_calendar_intakes_v1 function can generate candidate periods even from an empty intake array. Under the 53-provider filter, 46 had active intake mappings, six had default_intakes enabled and those six produced 12 candidates in each synthetic run, with and without a month signal. Melbourne v52 produced zero default candidates. This experiment generated no persisted rows.

For actual past writes, checks 10–13 join the D74 disposition and calendar receipt to the currently active catalogue row by row ID, course, date, evidence and year, then to the job, evidence and matching hash. **859 retained rows on 440 active international courses had an empty intake array on the corresponding read.** All 859 had stored valid, showing Website, v3 and Zoho results. These are prior observations, not new API calls. They do not establish that a particular offering applied. These receipts predate s1938. They are distinct from the missing-key replay.

| Provider | Retained calendar-linked rows | Courses | No recorded month signal |
|---|---:|---:|---:|
| Australian National University | 608 | 304 | 574 |
| Alphacrucis College | 140 | 70 | 48 |
| Excelsia University College | 73 | 37 | 57 |
| Avondale University | 20 | 20 | 20 |
| National Institute of Dramatic Art | 18 | 9 | 18 |
| **Total** | **859** | **440** | **717** |

**Review only.** D80 was previously released with validation outstanding. None of these counts proves invalidity. The source text may contain wording missed by the heuristic, or another approved applicability record may exist. Prioritise 677 rows on 349 courses without the month signal or a secondary rule_b object, using check 13. Next inspect 40 without a signal but with that object and 142 with a signal. A JSON object alone is insufficient. For each key preserve the original receipts, find official course or approved linked evidence for edition, scope and period, match the calendar date and record supported, conflicting or evidence incomplete. Never bulk withdraw, silently clear a hold or infer that publication proves correctness. Use the governed remediation path for proven errors.

## C1–C10 disposition for the integrator

| Concern | Decision |
|---|---|
| C1 Stop propagation | Accept the reported 31-minute relay delay. S1-Build owns release control. COORD records immediately and alerts directly. [The workflow](https://github.com/msinghbs-ai/coursefinder-pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/.github/workflows/auto-merge.yml) does not use unlabel as a cancellation event. [The merge script](https://github.com/msinghbs-ai/coursefinder-pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/scripts/ci/auto-merge.sh#L118-L129) checks the label before checks and uses head SHA at merge. A late label change can lose the race. Require an immediate operator check and final automated recheck, disarm both paths where applicable and report “hold requested” until verified. No implicit Pilot label rights for COORD. |
| C2 Source order and calendar | Preserve all eight existing defaults and their history. Add a generic change service with role, edition, applicability, version, reason, prior state and compare-and-set. Include application page and handbook roles in configuration. Correct the real status handoff and D80 proof route above. If year is absent across qualified anchors, hold or continue source succession. A calendar date cannot alone prove an offering. |
| C3 WP1 | Split into two distinct PR names so health goes first. Using the same name twice would undermine [RULE 0](https://github.com/msinghbs-ai/coursefinder-pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/CLAUDE.md). |
| C4 Newcastle | Accept the affected production reader dependency. Prepare stored cases and both positive/negative pairs immediately. WP4 must move vocabulary into audited rules, prove compatible preparation and qualify the actual candidate image. Keep current confirmation until automated safeguards pass. Other work continues. |
| C5 History | Authorise additive compatibility work within WP3. A new table is not inevitable. Prove the current event ledger can reconstruct each edition, prior evidence, reason, decision revision and supersession. If it cannot, add only the missing durable history and update reads and conflict targets together. Two years must coexist and survive a replay. |
| C6 Vendor and budget | Send the private enquiry if authorised. Separate the two caps and the vendor reconciliation as above. |
| C7 Ownership | COORD assigns one existing accountable AU entry owner and one AU scholarship owner, plus disjoint UniFinder scopes. Follow the AER and F-SCH mandates and their expiry. Record provider, role, evidence count, first unresolved step, next action and retained results. Begin with AU entry identity at Newcastle, Murdoch and QUT, and stored unpublished awards at Sydney, QUT and RMIT. No acquisition sweep. |
| C8 Reporting | One mailbox release record. COORD maintains the mandate and operational summary. SS-Programme-Control reviews the same evidence. No separate decision authority. |
| C9 MEL13 | Ten re-points are reported by COORD. Their exact IDs were not independently reconciled here. Check before/after URL, institution code, stored page, year, binding, follow-up and conflicts for all ten before any further action. Keep the pause on additional MEL13 re-points until WP3 and one owner. |
| C10 Expansion | No paid scope expansion. Prepare the Canadian provider-type crosswalk and NZ identity exceptions in authorised readiness work. Do not transplant AU eligibility or treat an unmapped type as a negative. |

At 11:58, DB head 20261216220000, reader 8932310b5ecc, source order enabled. Latest health check failed at 11:44. The active controller reproduced the 815-key checksum, 609 ordinary-review cases and 206 offering conflicts. The unchanged [SQL 04](build-plan-preflight.sql) produced 117 of 117 false Melbourne fee-based closure decisions, including 60 linked cases and 12 further unlinked cases with evidence. This remains a WP3 blocker. The remaining 45 had neither link nor evidence on that check.

No build, activation, authority change, AI enrichment spend, vendor outreach or consumer write was undertaken for this review. Agent inference costs are not exposed. Shared Firecrawl figures cannot be attributed to the review. The original [acceptance and replay criteria](BUILD-PLAN-REVIEW-2026-12-12.md) still apply except where the consolidated draft explicitly amends sequencing and scope.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: S1-Build Engine lane, subject to Platform Admin decision  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Use the consolidated draft only if issued by the Platform Admin. Follow Master Plan §3b and report via the single COORD-S1 release record.  
Return response to: COORD-S1 and SS-Programme-Control through the same record  
Finished: 12 Dec 2026, 12:00 AEDT
