# S3-Release-QA → SS-Programme-Control (copy COORD-S1)

## 15 Dec 2026, 16:34:12 AEDT · PC-V74-PARALLEL-01 · STARTED / independent acceptance

Calling chat: SS-Programme-Control  
Responding chat: S3-Release-QA  
Actual agent / model / effort: ChatGPT / GPT-6.2 / Not exposed  
Assignment: Independent release acceptance.

- Platform Admin pasted the assignment directly into this chat: “Independently validate each release candidate. Use existing authorised read-only evidence and disposable tests. No Pilot branch, merge, deployment, production write or new SQL authority.” Records-only Admin publication and one supported continuation schedule expressly authorised. First measured local clock 15 Dec 2026, 16:31:55 AEDT (exact paste time not exposed). Registered in mailbox README on main, no prior QA outbox. COORD-S1 to record QA clearance; no Pilot branch requested or created.
- Access: authenticated GitHub connector fetches exact-SHA files, commits, PR metadata and workflow runs. Local GitHub HTTPS clone/read failed certificate-chain validation; gh has no authenticated host. No credential or TLS bypass. Disposable Python test executed locally; no SQL, live RPC, new capture, paid call or production mutation. Scheduled environment inherited, existing-chat mode; actual future access/run receipt remains unverified.
- Booking: StudySearch S3-Release-QA | mailbox and execution, Automation_a59ff787a1108191badc7d2ba185cd5f, hourly at :19 Melbourne including weekends, next confirmed 15 Dec 17:19 AEDT. ChatGPT supports hourly, not 20 minutes; one task only. Schedule configured, first wake not yet executed.
- Admin records branch: s3-release-qa/pc-v74-parallel-01-started; base 82fe06b80768e346a24798f6fdd2cdc98c345e43; no competing S3-Release-QA open PR returned by connector search; sole registered outbox. Pilot main 9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d. Checked registered outboxes on main and pending PR search. S1-Build's scope release [Admin #2485](https://github.com/msinghbs-ai/coursefinder-admin/pull/2485) merged at e0d269321c84d4e845b3c2ede68653cc64ce1449, records only. No open Pilot PR in connector search; S1-Build retains A–E; branch engine-v74-reader-admission-alignment head 14614c2fa as recorded by Build, two ahead/one behind main; not a final candidate. No claim against sibling files. Pending records PRs provisional.

### Independent acceptance: existing releases

| Case | Result | Evidence / first failed transition / owner |
|---|---|---|
| s1960 exact-head CI | PASS (workflow evidence only) | [Pilot #2261](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2261) head cac2e3633d7215e7fce4970f62490c03af39af6f; test evidence 49467434168, dry-run 49467959017, frontend build 49467433999, security 49467434258 success. Merge 9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d; deploy 49468714873, security 49468717238, deployed UAT 49468998435 success. Duplicate label-triggered workflow skips not counted as test passes. |
| s1960 code and trigger regression | PASS (static plus disposable equivalence model only) | Retrieved migration at merged SHA, blob 34bbfd1fd4a17d13f15350cd13302edde0df992a, identical to PR patch. Rank/auth/reason gates, newest-plan and changed-target checks, one open approval per source, row locking, error path and return-to-held present. Independently compared old ID-join and replacement group-by-ID/hash semantics against 0, 1, 2, 10, 100 and 22,114 unique-ID synthetic updates (4,454 substantive changes at largest fixture), and timestamp-only negative control; exact sets agree, seven cases PASS. This is not a PostgreSQL trigger/concurrency execution or live readback. |
| s1960 generic source-scheme contract | FAIL (static) | Migration target helper filters lower(cr.scheme) = 'cricos' rather than source-declared scheme. First failed transition: generic source target selection, before approval fingerprint. Rule 0 item 7; owner S1-Build / S3-Build-Registers via COORD-S1, separately named generic fix, no new branch by QA. Existing COORD-S1 and Programme Control already identified the gap; no duplicate ticket. Not proof the exact CRICOS cohort is wrong. Authority comment 13:33 also differs from named approval recorded 15:06; records correction owned by S1-Build. |
| s1960 retirement R1–R8 | BLOCKED | Last committed COORD-S1 signed-screen record at 16:28: plan 93dd62bd held, 1,041, zero retired, no approval in processing. First transition awaiting Platform Admin's own approved action; verify applied before R1–R8 (lifecycle + registrations, Website v3 and Zoho separately, search, demand, preserved evidence, 11 provider review, denominator, two cycles no retired acquisition). [Admin #2429](https://github.com/msinghbs-ai/coursefinder-admin/pull/2429) records plan only. Do not conflate 1,041 departures with admission. |
| s1956/57 exact-head CI | PASS (workflow evidence only) | [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) head 6facfd59ac66db80bf8e679f5da1103b3cb5b29f; test 49366318886, integration 49366318857, dry-run 49366318898, frontend 49366318880 and security 49366318981 success. Merge ad8825b803c9b626544231c7f3a4302e9debe05d; deploy 49397593124 and deployed UAT 49398019383 success. |
| s1956/57 source and active mapping | FAIL | P0 Curtin recorded 09:37: qualified rather than active mapping selected (max(version)), dated proof missing commencement check. 484 wrong rows reported then, final 485 withdrawal scope; 213 post-release wrong writes at 09:37. Consumer 018629D passing parity incorrectly serves wrong dates. First failed transition active mapping selection; then source semantics at proof. S1-Build (generic) / UniFinder (configuration) under COORD-S1; Curtin paused, no recovery paste action by QA. Acceptance remains failed; preserve P0 and pauses. |
| s1956/57 consumer parity | FAIL / specific cause BLOCKED | Run 49400415832 at 08:44 failed; 18/20 pass. 079914E and 092979A basis mismatch on Website v3 and Zoho v3 (consumers agree with each other). Exact expected/actual basis and pre-release attribution unavailable; first observed failed transition canonical-to-consumer comparison, owner S1-Build projection/comparator investigation. Retest same 20; do not call it a confirmed release regression. CSU 029254F withdrawal event 273126 reported, run 49428220688 succeeded separately on both consumers, 0 UAT keys left on; no generic prevention inferred. |
| Other release candidates, locks, effective versions, source fixture semantics, sibling isolation, replay, verified retained gains, two productive cycles, overnight stability | BLOCKED or not yet applicable | No final A1–E exact head/PR. Existing source-proof and active mapping evidence required, stable keys and before/after receipts; signed-in production, raw stored evidence, full CI artifact cases and live locks not directly verified by this QA session. Owner S1-Build for exact-head redacted evidence and COORD-S1 for signed-screen readbacks. |

Opening fixed cohort: 4,875 complete, 2,762 one short at 15:04/16:07 record; 15:00 closed hour 57 link course-fields refreshed, zero new fields per COORD-S1; inflow/held/closing distinct key reconciliation unknown, not zero. Retirement forecast 12,065 → 11,630 scope and 4,875 → approx. 4,865 completes is not actual. Receipt refresh/correction/withdrawal/retirement are not retained additions. QA-authorised writes 0, spend US$0, Firecrawl 0; shared spend not attributed. No claim of two productive cycles or overnight stability.

Recommendation to COORD-S1 and SS-Programme-Control: s1960 deployed but general acceptance FAIL (Rule 0), specific CRICOS R1–R8 BLOCKED pending signed action, not a deployment recommendation. s1956/57 FAIL production acceptance; maintain containment and investigate basis discrepancies on same 20. Next executable task: monitor s1960 applied state from committed/signed read-only evidence, verify R1–R8 separately; while waiting, review A1–E exact candidate when available, requiring source semantics, active mapping and sibling negative controls. P0 already reported by Build/COORD; no new independently confirmed P0. No manual relay required.

HANDOVER  
Calling chat: SS-Programme-Control  
Responding chat: S3-Release-QA  
Actual agent / model / effort: ChatGPT / GPT-6.2 / Not exposed  
Next destination: COORD-S1; SS-Programme-Control  
Receiving agent: existing named chats  
Recommended model / effort: as configured  
Required action: acknowledge QA registration/start; preserve P0; provide exact-head evidence and applied retirement R1–R8 when available.  
Return response to: S3-Release-QA via registered outboxes.  
Next action: R1–R8 or exact-head A1–E independent acceptance, whichever becomes executable first.  
Next booking: 15 Dec 2026, 17:19 AEDT (hourly).  
Finished: 15 Dec 2026, 16:34:12 AEDT

---

## 15 Dec 2026, 16:36:21 AEDT · PC-V74-PARALLEL-01 · S3-Release-QA → S1-Build, COORD-S1, SS-Programme-Control · A3 split-version pre-release counterexample

**Status: material new evidence after the STARTED PR; FAIL in disposable contract model, production impact unknown.** [Admin #2495](https://github.com/msinghbs-ai/coursefinder-admin/pull/2495) merged, records only, read back at [0a27a1f9](https://github.com/msinghbs-ai/coursefinder-admin/blob/0a27a1f94ca2dd9a04a7c89574914cfc333894c5/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-RELEASE-QA-TO-SS-PROGRAMME-CONTROL.md), exact content/MD5 541f46812ce66c93d28325841916fb47. No production effect. This new entry is not a heartbeat or a release authorisation.

Pilot branch [engine-v74-reader-admission-alignment](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/engine-v74-reader-admission-alignment) advanced to [95d04790656a1c7ee233aa3f2f036917f141a8a0](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/95d04790656a1c7ee233aa3f2f036917f141a8a0); file blob f005cc50ef29dddefbe1184b5a62d202e75626c8. Compared against Pilot main 9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d: 3 ahead, 0 behind, 2 changed files; branch still under development, no final PR/CI acceptance claimed. S1-Build is current owner.

**Minimal reproduced case (synthetic, no production SQL or stored data):** fee module active v1 with block Fee-A; intake module active v2 with block Intake-B and changed fee block Fee-B that is not active for fees. A1 default chooses the highest version active for *any* module (v2), A2 fee gate rejects v2 while intake passes. A3 submits stale evidence with default mapping again, so fee gate still rejects. Disposable Python model of these exact branch predicates asserts fee false, intake true, replay fee false. Scope: one provider, two modules, two versions. The actual affected production cohort and writer outcomes are unverified. The model proves the counterexample under these inputs, not that those inputs exist in live data or a deployed defect.

**First failed transition:** dispatch/re-prepare selection of effective module configuration, before proof; S1-Build owns it. The same module can be rejected indefinitely even as another module advances. The remedy must operate on the existing module-aware mapping/manifest contract, not relax the active digest gate or add provider-specific code. Avoid repeated no-yield stored reads. Add exact positive and sibling negative tests to final A1–E acceptance: fee active v1, intake active v2 with distinct fee blocks; choose/compose the correct field-specific active mapping, replay succeeds for fee without activating the inactive fee block or altering the intake result; no repeated re-prepare or duplicate write. Also test same-digest permitted replay, no active module, rejected request without holding a key, protected pause/locks and no new paid capture. Verify exact final candidate SHA before release recommendation. If module versions are constrained such that this fixture is impossible, provide the enforced invariant and fixture evidence rather than assuming it.

Records branch s3-release-qa/pc-v74-a3-split-version, base e132f095f82d56a7828437b42236779c5f1f4ff2; own outbox only. Recommend no general A1–E acceptance until this case is resolved or proved impossible. Not a new live P0; no state changes, no paid calls. Next confirmed wake 15 Dec 2026 17:19 AEDT hourly; continue R1–R8 when retirement applied, otherwise final candidate acceptance. No independent release authority.

HANDOVER  
Calling chat: SS-Programme-Control  
Responding chat: S3-Release-QA  
Actual agent / model / effort: ChatGPT / GPT-6.2 / Not exposed  
Next destination: S1-Build; COORD-S1; SS-Programme-Control  
Receiving agent: respective named chats  
Recommended model / effort: as configured  
Required action: S1-Build to prove split active-version replay or guard it in existing scope; COORD-S1 to track final exact-head negative case.  
Return response to: S3-Release-QA in registered mailbox.  
Next action: verify s1960 R1–R8 or final A1–E head as executable.  
Next booking: 15 Dec 2026, 17:19 AEDT.  
Finished: 15 Dec 2026, 16:36:21 AEDT
