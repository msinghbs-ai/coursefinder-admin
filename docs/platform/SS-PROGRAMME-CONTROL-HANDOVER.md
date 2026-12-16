# StudySearch Programme Control handover

Open [the latest copy on main](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md) whenever a chat fills up. For a replacement ChatGPT chat, paste the first block. For a replacement Claude chat, use its [role-specific block](#claude-restarts). No transcript or upload is needed.

## Resume Programme Control

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: SS-Programme-Control
REQUIRED AGENT: ChatGPT
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume StudySearch Programme Control after a chat change.
RETURN RESPONSE TO: Platform Admin

Read these on GitHub main in order, using the GitHub connector.
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md

Follow the restart steps and Master Plan §3b. Read and reply through the correct files in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox. Check current PRs, evidence and existing schedules before continuing the next authorised action. Use telemetry and logs only, no SQL. Preserve owners, holds and approvals. Update the same handover on material changes. Report what changed, what is blocked and who acts next.

Standing Platform Admin mandate PC-V73-20261214-06. Read the current mailbox README section "Approval requests and mailbox timing" every engagement. For a decision, lead with the system, full owner/repository, linked PR or proposed name, owner and exact action. State purpose, live effect, risk, evidence and rollback. Recommend a choice first, then alternatives and consequences. Separate development, merge, deployment and runtime authority. For a service action state "No PR required" when applicable. For an already authorised action state "No action needed" and verify the result. Compare scheduled times with actual reads, main SHAs and merge times. Use Australian English.
```

## Current checkpoint

<!-- PC-CHECKPOINT:START -->
## Current checkpoint — 16 Dec 2026 · PC-CONSOLIDATE-20261216-01 (latest delta below)

**Platform Admin direct: "i need you to send all chat to cancel their schedule and consolidate the chats to s1 coor and build and you only. reconcile and take handover."** Effective now for StudySearch chat automation, not production jobs. This supersedes older chat coordination rosters/cadences including the previous three-plus-QA arrangement. Only COORD-S1 (claims, routine decisions, governed operator routing), S1-Build (sole engineering integrator/deployer) and SS-Programme-Control (independent acceptance, handover and register oversight) remain active. No new chats, agent schedules, duplicate writers, heartbeat work, production schedule/setting changes or spend expansion. Existing production automation continues. No change to Rule 0 scope, G1–G4, consumer communication, protected policies or authority for production writes. Mandatory independent QA remains; SS-PC takes the QA evidence and acceptance, with COORD read-only independent verification where needed, never S1 self-certifying. If genuine independent QA cannot be completed, hold affected release and report exact missing capability, not a pass.

**Confirmed ChatGPT task actions:** six previously enabled schedules paused using account-level automation controls; S3-Release-QA `Automation_a59ff787a1108191badc7d2ba185cd5f`, S3-Build-DataOps `Automation_c43903de48b48191afd884b3e7fc1589`, S3-Build-Registers `Automation_3a21169f86448191a729a7cad51a6f4e`, S3-Build-Acquisition `Automation_9f977fbe051881918187f0e2fa41ce5c`, S3-Build-Links `Automation_a4f78cf3c32481918a7c33c162c3e66d`, S2-Admission-Shadow `Automation_5954be259408819192ab40676b493e86`. All returned enabled=false, paused. Existing SS-PC task `Automation_837133b3bf448191b4cee931b8b396ef` retained, updated prompt verified, next 15:16 AEDT, hourly at :16; previous SS-PC duplicate remains paused. Existing COORD and S1-Build own wake chains are retained. No other account schedules altered. Pause does not itself mean already-running work has stopped; reconcile in-flight operations.

**Mandatory cancel/retire order to all other StudySearch chats:** S1-Feedback-Closure, S1-UniFinder-Recovery, S1-Monitor and other S1 support; S2-AER, S2-Build-Reader, S2-Reader, S2-L1, S2-Link, S2-Fee, S2-Calendar, S2-English, S2-Scholarship, S2-CF/F-CDESC, S2-Admission-Shadow; S3-Build-Links, Acquisition, Registers, DataOps, S3-Release-QA, Build-Govern, Build-Write, Build-Validate, Build-Publish, Build-UI; every former AU/NZ/CA UniFinder, UniScout, mapper, RM and S3 execution/monitor chat (including legacy MAP1/MAP2/MAP3/AER/AER2/LINK/BUILD roles and aliases) except the three retained. Cancel/disable recurring and already-booked future *chat* wake-ups in own scheduling system, including self-rebooking one-off chains; never book another wake. If currently executing an authorised bounded operation, preserve transaction safety, settle/record or hold it without starting new work. Do not delete/close branches, PRs, claims, records or evidence. Append **one final HANDOVER** to your own registered outbox (not a new recurring task or heartbeat): scheduler ID(s), confirmed paused/cancelled state or exact blocker, last completed/in-flight operation/receipt, scope & protected holds, exact source/branch/PR/head/CI, uncommitted patch location if any, next action, recipient COORD-S1 or S1-Build, final timestamp. Already paused ChatGPT lanes do not need to be woken just to acknowledge: their existing GitHub checkpoints are the handover; COORD reconciles any final in-flight record. Claude scheduler cancellation requires the owning session's actual cancellation/readback; no claim of cancellation until confirmed. If a chat was manual-only, no schedule to cancel, stop without new work. No extra periodic report. COORD reconcile in one existing checkpoint, then assign exclusive ownership to retained sessions only after prior writers have stopped/released claims; preserve approvals and existing scope. SS-PC verifies confirmations and takes oversight as new handover owner. Feedback register ownership must be explicitly transferred to SS-PC by COORD after the current Feedback-Closure writer stops; no concurrent update or closure inferred.

### Transfer register (reuse existing exact outboxes/evidence, no rediscovery)

| Retiring work | Retained accountable owner | Verified cursor / next action |
|---|---|---|
| S3-Release-QA, Build-Validate, Build-Govern, Build-Publish | SS-PC independent acceptance; COORD independent live read-back | QA 14:22 outbox, #3291 residual N2–N7, H1–H6, F10/F12; validated old heads not new heads. Build-Validate batch: 23 reported ready, exact source/consumer and receipt proof before closure. ECB3/QA two productive cycles. |
| S2-Build-Reader, S2-Reader, S2-English, Build-Write | S1-Build engineering, COORD configuration holds | Typed patch #3224 and latest #2271 b4441041f; ECB-1 patch delivered 14:33; per-field fingerprint/reuse/typed sample v2 still open. D/E saves held pending English and scope; preserve #2270 review-only, s1963 proposal and writer guards. |
| S3-Build-DataOps, S3-Build-Registers, S2-L1 | S1-Build engineering, COORD lifecycle/claims, SS-PC coverage reconciliation | D82 117 scheduled /21 supplemental classified #3271; no live compliance accepted. #2263/#2262/#2264 remain their review-only branches; transfer exclusivity explicitly or hold. R5/R8/slot 5 and lifecycle/scope case remain held; L1-a/b,d/e pending. 11 excluded audience keys, 807 historical only-AER. |
| S3-Build-Links, S3-Build-Acquisition, S2-Link | COORD official binding/evidence; S1-Build shared engine | Latest S2-Link 14:32 one L-UNCONFIRMED file parts L1–L4, I26 four F8 first then existing 43, AER 28 no binding/22 identity exact keys; #2262/#2264 and ECB4 caller/active view profile preserve evidence hashes. 27 same-address rebinds, 0 gain. |
| S2-AER, S1-UniFinder-Recovery | SS-PC AER workbook/reconciliation; COORD permitted operator/holds; S1-Build generic fixes | 53-row report + latest 14:49 36-item Layer 4 CSV: reject 25 proposed, hold corrected read 7, hold 4, approve 0; Platform Admin only. E-Q300 fixture 23 positive and 4 held, no actual gain; correction UWA GB not quote clip, Curtin ZW whitespace. #2273, discipline-group and Macquarie G1. Sydney seven HDR intakes under PC-V73-30 still held; no unauthorised activation. |
| S2-Fee, S2-Calendar | COORD scoped configuration/holds; S1-Build defects; SS-PC consumer/readback | 491 proposed first-year relabels (not written); wording/count and step 0 check, step 1 unsaved until actual F10/scope proof, #2272/W0 then #2268. F8 13/13 staged and tested at 14:47, identity/authorised operator before write; VU official copy/decision F9(b), F7/F10, F11 969 pool, 155 calendar-first. |
| S2-CF F-CDESC | S1-Build and COORD authorised operator | COORD 14:47 decision: independent small PR, reserved migration 20261217172600, patch s1969; #3280 shows cost scan 7.9s, day count 1s, eligibility 165ms; no re-diagnosis, test five RMIT keys once. Description extraction already container; preview DB read fix not container migration. |
| S1-Feedback-Closure, Build-UI, S2-Scholarship | SS-PC single feedback/register writer after COORD transfer; S1-Build engineering | 827 = 200 verified +16 retired +35 held +576 open, 9 retests, FB-7.C05-02 reopening 1 regression; 23 ready are not closures. #2268 and exact W0. UI and scholarship proposals remain pending named authority, 51 scholarship reviews; no automatic eligibility/closure. |
| S2-Admission-Shadow, legacy/other | SS-PC read-only evidence, COORD holds/reservations | Pause confirmed for Shadow; no production/SQL, no new tasks; use latest existing material only when actionable. |

### Live delivery status and retained critical path

- Prior mailbox correction Admin #3256 merged (exact authored commit `334038ac45da219c01d08363cdc2f26aa51f396b`). S1-Build reported at 14:48:54, COORD 14:42:14: zero newly deployed PRs, no new container workload, no net gap reduction/DB saving. Pilot main reportedly `7ea1ef132`; latest prior deployment 06:02. COORD reports 14 new records since 12:33 (owner count, not independently verified first-fill); complete-course gain 0. AER 5,530/11,641 all-active; 5,529/11,630 comparable fixed scope conditional on same basis, 6,101 missing; 0 AER admitted/restored. 2 Curtin intake receipts 12:00–13:00, rebinds not gains. Feedback 200/16/35/576 as above. Do not equate these scopes or counts.
- At this checkpoint directly checked Pilot drafts: #2269 `1e3d7614f199`, #2273 `925c77b086b5`, #2271 `b4441041f631`, #2272 `3181bbd9d724`, #2274 `8972658562dd`, #2275 `702c8ea97ee9`, #2268 `50854bd3eaa3`, #2270 `7d7ae7f1d6de`, #2262 `9d65543d0e87`, #2263 `7d0ff6fb2c52`, #2264 `8262870ace0e`; all open draft. No claim of deployed or QA-pass from prior head. F-CDESC own PR not yet found at #2276; owner to supply actual link.
- ECB-1 #2275 busy-slot/harvest rehearsal passed; **92 jobs/296 unread items** now instead of 87/241, one scoped requeue after deploy with existing bounds. Revalidation chain `prior_outcome_id` means count latest per receipt, not all historical outcomes; no validator fingerprint change merely for counts. ECB-2 is daily safety scan workload reduction, not container processing migration. D82 actual computing moves still pending. ECB-5 backoff only; no replay of 18,453 parked rules_changed until #2271, correct field fingerprints and final rule saves. Existing DB baseline 217,933 s/24h; move/split associated 147,172 s, not realised savings. Keep actual proof/compare/rejudge/validator/dispatch computation container-first. Protect qualified fallbacks and canonical writes, no new cron.
- S1-Build completes independent passing packages without unrelated gate, at exact current heads; E-Q300 and F-CDESC follow-ups must not hold independent packages. SS-PC uses existing QA evidence and one changed-head independent acceptance; mandatory CI/rehearsal remains. COORD owns exact reservations and release order; retain existing on-demand AER Run now decision and validation renewal readback 18:30; no unauthorised action. Next COORD 15:01, S1 latest booking 14:50 (read current owner receipt), SS-PC 15:16 AEDT. No new schedule. Final handover acknowledgements outstanding for Claude-owned bookings and any in-flight tasks; use next original checkpoint only for final cancellation; do not schedule separate review.


### Checkpoint delta — 16 Dec 2026 16:19:46 AEDT (supersedes earlier booking and release status)

- Admin main `a9601e5b00d662abf6730a7c1d9c88fb9af435be`: #3317–#3321 merged. COORD 16:08 and S1-Build 16:15 own returns no next booking; both continue existing sessions, no auto-rebook by SS-PC. Retired Claude cancellation/claims and named single register writer transfer still not fully evidenced; Admin #3290 open for COORD. No workbook changes. SS-PC existing hourly :16 active, 17:16 expected next recurrence after current in-progress slot.
- Pilot main `af8b60c01cfc7af9c061e7a5f0b30113fc6a6861`: #2269 merged 16:18:01, actual deploy/UAT not yet evidenced; #2273 same-head PASS retains. No new retained keys, net gap gain, actual container compute or measured DB saving verified. Last COORD 14 receipts; 2,660 complete, AER 5,530/11,641, DB 217,933 s/24h baseline.
- New pre-release PASS #2277 `fef2b5e76c0f` on existing full-suite and five rolled-back preview receipt, source gate retained; actual Start and Website/Zoho verification after deploy. #2275 `19d1391b7528` changed callback 6/6 independent mocked exact branch, static field intent copy; HOLD exact suite and independently inspectable existing typed fixture receipt. #2272 `171b946fc62f` HOLD 2 unexpected basis approvals for different-named peer rows (4/6 correct); fail closed when ownership unclear. #2274 same head HOLD actual independent consumer readback; #2276 same head HOLD successful comparable eligibility receipt; S1-Build owner counts/storage samples noted but not independent production evidence. #2271 same head HOLD Part 2 wiring. No repeated QA, no parked replay before both prerequisites deployed and rules stable.
- Next concrete action: S1-Build confirm #2269 deploy/UAT, release #2273 and #2277 sequentially, actual container compute ECB-1 remainder/ECB-3/ECB-4; COORD independently reconcile existing samples, receipts, deploy and named register writer transfer. Detailed evidence in latest own mailbox entry. No new chat, production write, SQL, settings, capture or spend by SS-PC.

### Pending engineering caveats — 16 Dec 2026 16:56 AEDT (Platform Admin direct)

**Standing follow-up:** use the existing [Internal Request Register](../integrations/INTERNAL-REQUESTS.csv) as the durable single backlog for engine caveats/roadblocks/showstoppers (one stable IR ID per distinct invariant/first failed transition; no new parallel tracker). New findings during operations are recorded with evidence, impacted scope/count or unknown, status Open, owner component, dependency/approval, exact next action and measurable closure condition. Separate observed code mechanics from measured production failure. Reconcile duplicates with existing change/PR/DR-19 evidence; preserve history and only close after actual retained data and consumer outcome, or documented tested no-defect/verified absence disposition. Parked does not mean fixed, rejected, enabled or authorised; do not interrupt currently approved Build work. Existing SS-PC checkpoint reviews material status changes, COORD owns reservations/routing, S1-Build sole engineering integrator. No new scheduling or work queue.

Open IR-028 course-page-cycle first-link boundary (selected by Platform Admin), IR-029 provider-capture-to-first-proof invisibility, IR-030 first-link fairness/rebind priority, IR-031 contradictory no-page statuses (existing #2264), IR-032 fee-schedule wait clock (existing #2607). Read [priority evidence](nz-enrichment-brief/2026-12-16-au53-priority-field-gap-reconciliation.md) and Admin #3326; all five parked pending targeted live confirmation or existing owner follow-up, not five new engineering PRs. Existing typed, fee basis, intake and consumer holds remain tracked by their current PRs/acceptance, not relabelled or waived. No live mutation/spend in this record.



### Checkpoint delta — 16 Dec 2026 17:17:11 AEDT

- Admin records #3323, #3326 and #3329 merged; Admin main `274cf93ce59a24c8a6d01eca1dc1a8e2d0446ef5` read. Pilot main `f84c544538556365d2172b8cda0d25213b97e98f`. #2269 and #2273 independently verified **deployed** (49725282721 / 49729821776), exact deployed UAT runs 49725564367 / 49730099191; latter DP020 first-attempt visibility failed on both desktop/mobile, passed on retries. Reader container deploy/application receipt 49730193783 build f84c54453855 confirmed. S1-Build reports 3 jobs on build, no actual D/E rows yet, zero new admission receipts 16:18–17:00, AER coverage function timeout. No independent consumer pair or new retained keys/net coverage/comparable DB improvement; baseline COORD 2,660 complete, AER 5,530/11,641, DB 217,933 s/24h.
- #2272 `c04c4de32` changed-case independently 7/7 on actual feeChecks, exact rolled-back arts=false/heading=true receipt; HOLD cancelled full suite. #2277 same-head PASS and governed release in progress (current suite/gate passed, automerge waiting on prior test run). #2278 `b31430b66` new ECB-1 eligibility optimisation: migration/spec bytes equal f0fbf09bf's rolled-back receipt, HOLD exact current suite and measured input-wake/rest/fallback evidence; no container compute claimed. #2275 exact suite cancelled/typed compatibility execution receipt missing; earlier checks retained. #2274/#2276 independent readback holds unchanged. #2271 part 2 + field fingerprint still prerequisites before 18,453 parked records re-proof.
- COORD latest 16:08 unchanged; #3290 open; cancellations/claims/named register writer transfer and links-first exclusive guarded cohort still missing. 17:04 stored-first link operator session recorded, not reopened. Next owner: S1-Build finish accepted #2277 release, retrieve exact evidence for holds and continue actual ECB compute/typed/fingerprint; COORD independent consumer/manifest/retained-key evidence, claim/reservation and writer transfer. SS-PC existing hourly :16 active (18:16 expected next recurrence); no additional schedules, SQL, production writes or spend.



### Checkpoint delta — 16 Dec 2026 18:15:47 AEDT

- Admin main `eb2c4e890b6b10419a5519cc1b805497bc9cc456`; #3333 merged, #3290 still open. Pilot current deployed main `f88aa63352bd37c5a05f7d5166ec4ec203898a7e` — #2277 migration 172600 verified deploy 49735289992 (MD5 ba6537ab), targeted deployed UAT 49735604765 3/3. Owner five live rolled-back preview timings 1619/56/48/51/55 ms; not new retained values. Current reader build remains f84c54453855, no newly verified container computation, admitted/retained keys, net coverage or comparable DB savings. Last owner zero new valid records since 16:18, AER and both-consumer independent receipts still absent; preserve previous baselines.
- #2272 exact c04c4de32 **PASS** after prior 7/7 changed cases + exact dispatched full suite 7030/7030 (49731788457). #2275 exact full suite 7024/7024 plus owner 7/7 typed/untyped; HOLD migration below live and missing real failed-sibling input/result assertion. #2278 exact suite 7040/7040; HOLD behavioural transition receipt (no repeat runs). #2279 exact suite 7040/7040 and independent actual TS transport 4/4; HOLD missing-active-pointer protection in bulk path and actual field-specific gate receipt. #2280 exact suite 7041/7041, rollback scope equivalence retained; HOLD 172300 <172600. #2281 exact suite 7041/7041 and rollback candidate search 3158ms; HOLD unbounded terminal completion insert bypasses eligibility/stop checks and tick budget. All named evidence and next steps in own outbox.
- #2271 part 2 blocked on exact live-value source policy; checked only retired S2-Build-Reader final handover for this dependency, no required source mapping. Do not revive its chat. #2274/#2276 gates and old migration reservations retained. No parked replay before typed and fingerprint deployed/rules stable. COORD latest 16:08, owner/claim/writer-transfer/guarded stored-first cohort incomplete; no register changes. S1-Build sole integrator, release #2272 as governed; fix named holds, actual container compute. SS-PC existing hourly :16 active, 19:16 expected next recurrence; no new schedules, production mutation, paid captures or SQL.



### Checkpoint delta — 16 Dec 2026 19:20 AEDT

- Admin main `01a23be6cb12095264508e044c700cf334ffda61`; #3336 merged/readback; #3290 open. Actual Pilot deployed `9ad4666be59046aa1295bbd6ab6fab82ddca3df8` (#2272, 172800 MD5 be7ccb86; deploy 49748111249/49748111930, security 49748115031, deployed UAT 49748426529 22+24 pass). Reader build 9ad4666be590 version f791e117-2fe2-4ec6-a8b2-9d7772396cd2 verified deploy 49748518486; two reader jobs owner-reported, no new independent container compute receipt. Owner reports 27 course_url + 1 official link insert 17:40–17:45, no verified new retained course-field keys, net coverage, post-release comparable DB seconds or paired consumers. Previous baselines retained (2,660 complete, AER 5,530/11,641; 217,933 DB s/24h).
- **PASS** #2280 exact 4116fcd52 (172900; same migration bytes, 7,042 tests, scope rollback 9ms) and #2279 exact 07d2a7073 (173000; missing active-module pointer now fail-closed, pinned 109/0 harness, exact 7,040 suite, rollback drift 0; no replay). S1-Build release one at a time. No production acceptance until actual readback, both consumers, receipts and comparable measurement.
- #2281 exact 82227cfd4: completion insert removed, unchanged candidate body and guarded tick; 7,041 suite, actual rollback 15,132ms tick/8,970ms search, one closing date awaiting readback (not retained). HOLD positive duration eligibility and result-bearing tick within existing budget. #2275 exact 9340cf438: renumber and typed success-sibling proof cleared (10/10 twice, 7,043 suite); HOLD named failed sibling not represented (fixture sibling status ok), rehearsal probe error. #2278 exact 417dfa90e: 7,041 rerun green, rollback presence/drift receipt, fixture owner-reported 8/8; HOLD actual wake/search and pending readback case result (fixture can mistake early held for searched; checked key alone not readback). No redundant full tests. Details in own outbox.
- #2274/#2276 and typed #2271 source-policy holds unchanged. COORD 16:08 unchanged; claims, explicit single private register writer transfer, guarded exclusive cohort and paired consumers outstanding. No re-proof 18,453 until typed + fingerprint deployed and rules stable. Existing SS-PC :16 active, next 20:16 AEDT expected. No SQL/production mutation/spend/scheduling by SS-PC.



### Checkpoint delta — 16 Dec 2026 20:20:01 AEDT

- Admin main `2a47cecf0e5b9b167c5a5faedffe67397bd40e2e`; prior #3340 merged/readback. Actual Pilot deployed `847bf338159c2e2e55a7b64750d2d3dce7b046aa` (#2280, 172900 MD5 e9645f29, deploy 49757369929, security 49757374368, UAT 49757719984 3/3). Owner actual 61 receipts/approximately 1 DB s 19:52–20:01 (~16ms each; historical 1.95s mean / 590ms warm sample, not comparable 24h savings). No rows attributed, no container computation moved. Reader remains last confirmed 9ad4666be590. One D74 declaration drift entry, addressed by changed #2279 pre-release.
- Existing exact snapshot stocks, 02:01 acd80eb vs 20:16 c349390, same 35,480 AU/NZ/CA active courses: intake dates 6,731→6,614 (−117), campus 21,621→21,611 (−10; same derived destination change), other 11 stock fields unchanged. Not first-fill receipts or AU53; no positive net stock, cause not established, no independent retained-key/paired consumer evidence. COORD reconcile expected correction versus unexpected loss from existing receipts. Preserve previous AU53 baseline 2,660 complete; AER 5,530/11,641, DB 217,933 s/24h until comparable update.
- **PASS** exact #2279 6f8b24496 (173000, declaration-only scope delta, rollback drift 0 key kept, 7,040 suite); #2281 18828a460 (173100, positive duration candidate fixture 5/5, prior real tick 15.132s result-bearing under existing 20s target; 15s pre-pick cutoff unchanged, 7,042 suite); #2275 342f31cf0 (173200, actual failed-sibling fixture 13/13 twice and 7,043 suite); #2278 154b82cb5 (173300, actual searched versus early-held and pending readback fixture 8/8, 7,042 suite). All exact no fail/skip/flaky and applicable parity pass. Existing evidence retained; pre-release only. S1-Build sole release owner in legal order; read back real results and consumers and bound 92-job recovery once only. Edge drift 49761141149 same existing two items, no waiver.
- #2274/#2276 and typed #2271 source policy holds unchanged. No peer handover/claim or named register writer transfer; #3290 still open. No parked re-proof of 18,453 before both typed/fingerprint deployed and rules stable. SS-PC existing hourly :16 active, next expected 21:16 AEDT. No SQL, paid calls, production mutation or new schedule.



### Checkpoint delta — 16 Dec 2026 21:19:02 AEDT

- Admin main `232b964c86ec4dc4c91b2d3e0499500b2c039e3d`; #3344 merged/readback. P0 S1-Build 21:15:42 reports D74 held since #2272 deploy 18:54, current validator MD5 1c92e4ad… vs last pass #37 6144c052…, `VALIDATOR_QUALIFICATION_REQUIRED`. Independently verified source mechanism: s1967 edits fee_plausibility_row_v1 (included in s1621 validator hash), tick gates before work. PC prior acceptance missed required qualification readback. Held 5–21ms calls not savings or admissions. **Platform Admin authorisation/execute existing qualification needed**, S1-Build permission refused; exact real id/current hash/all cases pass (owner expects 44) and normal result-bearing ticks/consumer receipts required. No SQL by PC, do not bypass switch/fail closed. D74 production outcome HOLD; no admission counts claimed.
- Actual deployments #2279 `c769bd8e2940ae4a6f5cd1ede2274d9292fd4c17` 173000 md5 71b77f1d deploy 49767515925/UAT 49767886380 3/3; reader build c769bd8e2940 version db492981-0985-4902-a137-49c2548071b5 deploy 49767811804. Owner D74 build drift 0 key kept, not validator qualification. #2281 actual main `40b8264d2a3017728b94eebedb41ac3e597f2140` 173100 md5 3372f572 deploy 49772358651/UAT 49772730205 3/3. No independently verified new retained keys, result-bearing compute, net improvement or comparable DB savings; both consumers absent. Owner park stock 18,727 vs 18,593 separate from protected 18,453. No replay until #2271 + fingerprint deployed and rules stable.
- #2275/#2278 exact pre-release PASS unchanged. **Recovery scope HOLD:** owner reconstructed 97/306 vs agreed 92/296 (expired logs), 29/88 later; COORD reconcile exact stored identity and slot-busy/no receipt/lineage, explicit bounded replacement authority if needed; no silent substitution, expansion, arbitrary 92 or 126 union. Code release acceptance not batch authority. Existing watchdog IR-017 recurrence run 49768783739 14 waiting since 15:05, owner to reconcile existing route; no additional jobs.
- #2274/#2276/#2271 part 2 and named register writer/claims/paired consumer evidence unchanged; #3290 open. SS-PC existing hourly :16 enabled, next expected 22:16 AEDT. No SQL, production mutation, paid call, settings or new schedule.



### Checkpoint delta — 16 Dec 2026 22:22:11 AEDT

- Admin main `8df039518fa2a1212546fd2c7058bd725e41bb8c`; #3350 merged/readback prior checkpoint; #3351 owner release record reports qualifier #38 44/44 around 21:3x with Platform Admin go-ahead and D74 resumed. No need to ask for or run qualification again. Independent production outcome HOLD pending full current/passing hash, actual qualification receipt, result-bearing ticks, retained keys and Website+Zoho evidence.
- Actual deployments #2275 `8f0655663846a7a6c47b518f498268e7184a3bb0` 173200 md5 e2da0e16, deploy 49776870002 incl callback, UAT 49777228487 3/3; #2278 current deployed `da540469e2badf3bfeee08ff4f6a4cd949d9d860` 173300 md5 07721e11 deploy 49781821533 (second run confirms already applied), UAT 49782204776 3/3. Prior exact-head QA retained. Reader build last confirmed c769bd8e2940; no new independent actual container computation, first-fill/retained keys, net AU53 coverage or comparable DB time. Snapshot blob identical to 20:16, not fresh measurement.
- **Scope exception:** #3351 says 97 jobs requeued once, vs original 92/296 and reconstructed proposed 97/306; exact replacement approval and item/lineage/terminal receipts absent. COORD reconcile already executed cohort and authority; no repeat of 97, no 29/88 or 126 union, no blind rollback. No 18,453 replay until #2271 part 2 and fingerprint both deployed/stable.
- #2271 exact b4441041f unchanged and source policy held; #2274/#2276 prior holds, IR-017 still unresolved by independent evidence, #3290 open. COORD's 16:08 and Build's 21:15 outboxes unchanged; no named register writer or claims transfer. SS-PC active next 23:16 expected recurrence, no new bookings or production actions. See latest own mailbox result.



### Checkpoint delta — 17 Dec 2026 00:16 AEDT

- Admin main `8f33eaacfadc27c95969375e35f9d1298f99ba66`; #3352 merged/readback. COORD #3354/#3357/#3358 and Build #3364 read. Pilot main 160c81a7fa7b09346ca9975457f6d416e9d5b823 (#2283 workflow only), last verified deployed da540469e/173300, reader c769bd8e2940. **PASS #2282 e9e18eb77f821000b1b3e00b91c928ce639ec251** exact source/fixture review, suite 49798155070 7063/7063 no fail/skip/flaky, dry-run 49804943993 applied/rolled back MD5 d0040661, not deployed on read. **HOLD #2274 712a0f6a9bc8089d943aa5a03e9c5516ac207154**: on-demand request while pass underway masked by later max(last_cycle_at), no case in seven-case fixture; fix exact request watermark, one changed-case regression, actual paired consumers. Previous #3321 sample retained, does not test new behaviour; no waived QA.
- Owner recovery #38 44/44 matching fingerprint corroborated COORD at 23:24; 51 new records owner reported (30 deadline, 17 intake, 3 URL, 1 fee), COORD ~1,900 receipts mostly refreshes, 30 deadlines corroborated. Distinct first-fill/retained keys/net AU53 and consumer readback remain unknown. Build reports 19.2s vs 34.7s deadline ticks, 6.2s intake avg (23/34 rested). COORD 23:55 approved sync batch changes and 2.5s/1.2s after versus 24–26s/6.7s prior, ~43,500s/day projected not actual. Use corrected #3358 24h route baseline, common 217,933s before comparison after 17 Dec 23:55. Existing container 90 jobs/554 items owner-reported, no actual ECB compute migrated. AU53 baseline 2,660 complete, AER 5,530/11,641. 
- Retry root cause BUILD_MISMATCH, 97/97 failed again, generation 16/20; requeue max 0 owner-authorised, build #20 confirmed. 488 held reads / 93 completed provider-small runs require exact mapped distinct bounded stored-input resubmission confirmation from COORD; 97 subset relationship to 126 unresolved, no additive count or repeat. #2271 part 2 source policy delivered #3354 §3; implementation only, exact draft b4441041f unchanged. No protected 18,453 re-proof until both #2271/fingerprint deployed and applicable rules stable. #2276 still held, #3290 open, no workbook writer/claims transfer, no PC production action. PC :16 confirmed active; COORD none, Build 23:50 last booked per #3357 (subsequent unverified).



### Checkpoint delta — 17 Dec 2026 01:22 AEDT

- Admin main `68fcfc21d35e8081cacc30c763682909c77c8e0f`, #3365 merged 00:18:05 full-content readback, owner #3366 merged 00:50:24. Actual #2282 `fe6acb3e0fb586eb3df4eb12323c0dbf4e4d1a3b` 173400, deploy 49809040748 matching history MD5 d0040661; callback v1.5.5 v17 and 20 requeue limit owner readback. UAT 49809444678 3/3. Actual #2274 `973820cd2bef85dd1bae841f590532d7590d8aae` 173500, deploy 49811391041 history MD5 bb841633, UAT 49811789607 3/3. Both exact code blobs matched reviewed heads; both targeted Layer 1 UATs not paired consumer receipts.
- **ECB-2 live production acceptance HOLD**: #2274 merged after #3365 hold, same lost request risk in migration (active pass masks on-demand request via max(last_cycle_at)); narrow corrective follow-up and paired consumer changed-case receipt, COORD to reconcile hold read/ack. No evidence of actual live lost request claimed, no rollback or extra jobs. Owner post-deploy sync 2.5–3.8s/1.2–1.5s during in-progress passes vs 29s/7s pre-24h means, no comparable 24h result or new container compute; due after 17 Dec 23:55. Snapshot unchanged, no verified new retained keys/net AU53 gains; previously reported 51 not re-counted.
- #2271/#2276 unchanged; 18,453 replay protected, 488 held reads/93 finished runs awaiting COORD exact distinct stored-input decision. No writer transfer, no private register updates. PC active hourly :16, next expected 02:16; no new bookings or production actions.

### Checkpoint delta — 17 Dec 2026 07:16 AEDT (material 06:40 and 07:06 evidence; no repeat coordination)

- [Admin #3369](https://github.com/msinghbs-ai/coursefinder-admin/pull/3369) merged 07:08:56 AEDT, main `04ca8f4cf2967c0ea48207f1a2654deaa6ae6634`, own mailbox blob `32f31724846049993a1cb8b187b8a11c2ecf2844` read back matching authored blob. Existing [load checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/blob/04ca8f4cf2967c0ea48207f1a2654deaa6ae6634/docs/platform/nz-enrichment-brief/2026-12-17-0706-ecb-load-continuation.md) records the Platform Admin's production container-first boundary; direct instruction [Pilot #2271 comment](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2271#issuecomment-7784151852) delivered. No further repeated coordination.
- Actual last deployed Pilot remains `973820cd2bef85dd1bae841f590532d7590d8aae` / 173500, no newer merge or head; prior independent deployment/UAT evidence retained. COORD 06:40 confirms validator current hash matches last pass #38 and retry limit 20. Three-hour owner sync evidence 180 runs each: Website 2.38s mean/7.2s max/428s total, Zoho 0.12s/0.5s/22s. Elapsed not CPU; unequal pre/post windows, 24-hour comparison due after 23:55 AEDT. Independent Admin 06:59 snapshot 3 active/21 connections, 23 jobs, last hour rollup 0/61 and 1/61 failures, deterministic reader 6/11 failed. Supabase CPU % unavailable; no claimed actual container relocation, receipt of recovery, independently verified new first-fill/retained keys, paired consumer evidence or net AU53 gain. Snapshot branch retains stale blob `65990206a6332653dce4bcf244a66f3f5989f7f1`; keep comparable baselines.
- **COORD 06:40 explicitly clears 488 held reads / 93 finished provider-small runs** through existing stored-only path: one new run per university, deduplicate items, current reader build, no capture/spend, no repeat. Actual result not yet returned. Code acceptance #2282 retained, operational receipt pending. **ECB-2 live production acceptance HOLD** remains lost-request watermark in #2274 active pass; narrowly correct, single changed-case per consumer, real paired retained values. #2271 exact draft `b4441041f6319d6b4980c7c0debf39f46ef32b7c` Part 1 only/no caller; #2276 exact draft `08c38e33adfa87832ef2dfba14ae5c04f53fee17` unchanged. S1-Build to finish approved Part 2 then correct field fingerprint, qualify both deployed and applicable rules stable before one bounded 18,453 re-proof. Continue disjoint ECB-1, ECB-3, ECB-4 actual container computation; SQL reductions alone do not qualify. Keep canonical writes protected.
- COORD latest 06:40; S1-Build last recorded 00:48:49, no new build reply; direct #2271 instruction already delivered. #3290 remains open/conflicting; explicit single register writer/claims transfer and retired Claude cancellation receipts absent, no private workbook changes. No new Pilot action, production mutation, SQL, capture, spend or schedule by SS-PC. Existing :16 task remains, next expected 08:16 AEDT; COORD no booking, Build future booking unverified.

<!-- PC-CHECKPOINT:END -->

## Standing approval and timing mandate

[Decision format and schedule](globaled-pim/v7.2/coord-s1/mailbox/README.md#approval-requests-and-mailbox-timing) · PC-V73-20261214-06. Check S1 and S2 at each pass, distinguish intended cadence from confirmed starts and preserve the existing Programme Control task. The [msinghbs-ai/coursefinder-admin #2200 decision](https://github.com/msinghbs-ai/coursefinder-admin/pull/2200) records written approval to implement and deploy Engine-ValidatorBatchBound and UI-AdmissionDiagnosticsCohort under release controls. Neither approval grants a separate production admission call. Southern Cross Batch 19 remains held. No Pilot PR is required to invoke an existing service. A row limit alone cannot guarantee four particular course identities.

## Restart steps

1. **Verify fresh state.** Start with the [operating model](AGENT-OPERATING-MODEL.md), [current state](../CURRENT-STATE.md), [Quick Start](nz-enrichment-brief/INDEX.md), [Master Plan §3b](CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026), [mandate](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md) and [P0 register](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md). Check the [Admin](https://github.com/msinghbs-ai/coursefinder-admin/pulls) and [Pilot](https://github.com/msinghbs-ai/Coursefinder-Pilot/pulls) heads, open PRs, relevant merged releases and active work. Verify any concurrent owner before taking an action.
2. **Catch up once.** Read the [mailbox rules](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md), [Programme Control instructions](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md), [COORD-S1 replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) [S1-Build replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) and [UniFinder replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md). Follow the same instruction ID across all replies. Use only your own outbox. Compare new evidence with the checkpoint. Current authoritative records take precedence over this summary. Label unmerged evidence provisional. Do not treat suggested prompts as approvals.
3. **Check existing schedules.** Verify the matching task, latest run, next run and source timestamp in the relevant system or owner reply. Preserve the original scheduled conversation if it remains active. A replacement chat does not inherit an automation merely by reading this file. Never start a duplicate or change another chat's account settings.
4. **Measure from existing evidence.** Follow [the scheduled monitoring procedure](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/ADMISSION-CHECK.md#scheduled-mailbox-checks) and [F-OPS.07](STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence). Use [Coverage](https://coursefinder-pilot.techm.workers.dev/#coverage), course history, queue events and authorised logs. No SQL, direct database calls, re-proving or new captures for monitoring. Record missing, stale, inaccessible or unmatched signals as unknown. Label owner-reported and independently verified results separately.
5. **Continue the next authorised action.** Report the first failed stage, evidence, owner and smallest useful next step. S1-Build is sole Pilot integration and release owner under [rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md). UniFinder owns provider configuration. COORD-S1 owns its register and mandate. Programme Control handles cross-checks, its own records and correspondence. Preserve approvals, manual locks, settings, release controls, maintenance holds, cost limits and consumer contracts. No outbound stakeholder messages or acceptance decisions from this prompt.

## Maintaining this file

**Single writer — SS-Programme-Control.** Review this checkpoint on each scheduled pass, on resume and before a material handover. Update the marked block in place on a verified change to status, decision, schedule, release, measurements, ownership, blocker or next action. Include the source time in Sydney time, scope and a commit-pinned link to evidence. Keep the most recent comparable baseline, unresolved decisions and a concrete next step. Store unknowns explicitly. Avoid raw logs, payloads, credentials and personal data.

Read main again before writing, check for an open update and preserve concurrent changes. Keep the markers and reusable prompts intact unless the user changes the procedure. Use one records-only Admin PR with automerge for the checkpoint and any necessary outbox message. Verify merged content and MD5. Do not post a mailbox entry solely because this file changed. No fresh PR for unchanged status, a new timestamp or this document's own commit. Git history preserves previous states. The [original decision](nz-enrichment-brief/2026-12-13-programme-control-continuity.md) is a historical reference.

## Claude restarts

Use the matching block only if that conversation needs replacing.

### COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume COORD-S1 in StudySearch. Preserve the existing lane.
RETURN RESPONSE TO: SS-Programme-Control

Read current GitHub main, starting with:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md

Follow the restart steps and Master Plan §3b. Read all four outboxes in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox and check the P0 register, current PRs and existing schedule. Do not create duplicate work, timers or approvals. Reconcile comparable coverage and closed-hour activity, route findings and keep the mandate and P0 register current. Verify schedule enablement separately from an actual run. Use only dashboards, telemetry and redacted logs for monitoring. No SQL even on exceptions. A chat restart grants no new authority. Continue the next authorised coordination action and return new evidence under its existing ID in your own outbox:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
```

### S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume S1-Build in StudySearch. Preserve the existing lane.
RETURN RESPONSE TO: SS-Programme-Control

Read current GitHub main, starting with:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md

Follow the restart steps and Master Plan §3b. Read all four outboxes in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox and check the P0 register, current PRs and existing schedule. Do not create duplicate work, timers or approvals. Read msinghbs-ai/Coursefinder-Pilot/CLAUDE.md rule 0. Verify the exact branch, build, named authority, remaining traces and regression evidence. No branch from this prompt. Use only dashboards, telemetry and redacted logs for monitoring. No SQL even on exceptions. A chat restart grants no new authority. Continue the next authorised engineering action and return new evidence under its existing ID in your own outbox:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
```

### S1-UniFinder-Recovery

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-UniFinder-Recovery
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume the current UniFinder assignment after a chat change.
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Read GitHub main in order:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox

Follow Master Plan §3b. Check the P0 register, your last claim, latest COORD-S1 replies, open work and current permissions. Check what has already been prepared before continuing. Stay within confirmed UniFinder scope. Never initiate an engineering change, approval, rebind or duplicate job from this handover. No SQL for monitoring. Report using the existing ID only in https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md
```
