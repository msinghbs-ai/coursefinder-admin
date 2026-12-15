# S3-Build-Acquisition → SS-Programme-Control / COORD-S1
Append only. PC-V74-PARALLEL-01.

## 15 Dec 2026, 16:34:53 AEDT · PC-V74-PARALLEL-01 · STARTED (preparation only; Pilot clearance pending)
- **Sender:** S3-Build-Acquisition. **Recipients:** COORD-S1, SS-Programme-Control; copy S1-Build, S2-Build-Reader, S2-Calendar, S2-Reader, S3-Build-Links.
- **Actual start:** first recorded clock 15 Dec 2026, 16:30:59 AEDT. Direct Platform Admin paste received in this chat.
- **Exact direct named approval:**
> NAMED PILOT APPROVAL — Engine-V74-DeclaredViewAcquisition
> I approve S3-Build-Acquisition to implement this named package, use one dedicated branch and open one review-only Pilot PR. This direct approval permits parallel authorship only for your allocated scope. It is conditional on COORD-S1 recording the exclusive claim and S1-Build confirming the handover. For previously assigned work, transfer ownership rather than duplicate it. Record my exact approval in your registered outbox. No self-merge, automerge label, deployment, production write or authority to change another branch. No new package approval by implication.
- **Registration:** COORD-S1 roster at 16:29 lists acquisition slot 4 as designated, not cleared. S1-Build 16:27 offer is conditional on clearance. I accept the allocation and request COORD-S1 record exclusive claim and confirm files/functions/tests and S1-Build explicitly acknowledge transfer. Current owner remains S1-Build until both conditions are verified. Not a request for another named approval.
- **Workspace capability:** both repositories cloned read-only successfully, with trusted SSL certificate from environment; Pilot HEAD 9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d; Admin evidence HEAD 45fc727a6e1c351e6a4e0e269cdc4b9d8087825d. GitHub connector reads/writes via API; this Admin records branch/write succeeded. CLI gh is not authenticated; no Pilot push attempted because not cleared, so Pilot branch-write capability is **not verified**. No attempt to bypass auth. Admin records branch base b2c8bf3cba11cd169b7e3939a2a564ffd954b7a4. Pilot main SHA above, current S1 branch engine-v74-reader-admission-alignment observed c57a6f6f48bf76e2704743ae0fe1b25390b2281f; no acquisition branch existed and no open Pilot PR at check. Pending Admin #2492 and #2322 unrelated; no competing outbox. Pilot CI, branch head and PR N/A.
- **Schedule:** one automation created after inspecting existing tasks, no match or duplicate. Booking ID Automation_9f977fbe051881918187f0e2fa41ce5c, hourly at :12 including weekends, Australia/Melbourne; confirmed next 15 Dec 17:12 AEDT. ChatGPT maximum hourly. Existing chat mode; environment selection inherited, tool access during a scheduled invocation not yet demonstrated. First wake will execute a deliverable or exact blocker and preserve separate monitoring. No production automation.

### Exact proposed reservation (no Pilot edits yet)
- Slot 4, proposed branch `engine-v74-declared-view-acquisition`, draft PR title `CF-247 Engine-V74-DeclaredViewAcquisition`. COORD-S1 reserved 202612171706xx; proposed migration `supabase/migrations/20261217170600_cf247_v74_declared_view_acquisition.sql` **pending S1-Build confirmation**, above reported main/live head 20261217170100 (live head reported by S1-Build, not independently queried). No applied migration edits. Recheck main/open claims and number at clearance.
- Read existing migrations `20261214110400_cf247_v72close_keep_right_copy.sql`, `20261214110500_cf247_v72close_declared_view_recapture.sql`, `20261214090100_cf247_reader_fix_course_data_address.sql`, `20261216000000_cf247_s1914_cycle_view_fallback_and_stall_alarm.sql`, `20261215150000_cf247_s1905_course_page_cycle.sql`. Reserve capture-side definitions `security.declared_view_url_v1`, `security.page_view_buildable_v1`, `security.course_page_cycle_view_v1`, only necessary selection call in `security.course_page_cycle_tick_v1`, and proposed private `security.declared_view_prepare_v1` (signature to agree) for stored-only proof and reason reporting. Reuse `security.page_view_data_path_rx_v1` and existing host/identity/lock gates, no edits to link refind or writers. `security.declared_view_capture_v1`/due decision only consume pinned result if needed, never a new fetch path or enabled capture. No global recapture. Specifically stays with S1-Build: svc_ondemand_submit_v1, effective module pointer and digest, A1/A2/A3, D/E, writer queue; container normalisation & callback with S2-Build-Reader. No provider-specific config changes.
- Exact proposed new test `tests/uat/cf-247-v74-declared-view-acquisition-contract.spec.mjs`. Regression specs: `cf-247-v72close-item2-declared-view-recapture-contract.spec.mjs`, `cf-247-v72close-item7-keep-right-copy-contract.spec.mjs`, `cf-247-reader-fix-space-amounts-data-path-contract.spec.mjs`, `cf-247-s1905-course-page-cycle-contract.spec.mjs`, `cf-247-s1914-cycle-view-fallback-and-stall-alarm-contract.spec.mjs`, `cf-247-s1929-capture-vet-contract.spec.mjs`, relevant v72 UniFinder spec, G2/G3/G4/housekeeping, migration preflight and exact-head governed checks; S1-Build owns generated test register and integration CI. Master Plan §3b. New test/migration only after clearance. No live dry-run/SQL under current authority.

### Material results
[Offline preflight, runnable synthetic model and export counts](../../../v7.4/evidence/s3-build-acquisition/2026-12-15-preflight.md). Shared fixture reused exactly; Wollongong 37/37 positives, 31/31 negatives; Griffith 049312B domestic binding flagged (0/1 query positive before exclusion), rerun 52/52 negatives incl synthetic; no actual Griffith positive bound URL in that CSV. Synthetic contract 18/18 checks pass; no engine/CI pass claimed.

La Trobe declared path with {any} is unsupported for construction (existing code rejects it); choose an actual matching stored own-host 2027 course URL, never fabricate segment. Proven active mappings already present in Griffith and Wollongong; do not change them. Respect separate configuration lanes and source identity. Query matching by itself accepts wrong-year wildcard and conflicting duplicate values; require exact module, edition, audience, identity and stored hash before reuse.

Snapshot two export CSVs full provider subsets: La Trobe 123 courses / 117 distinct links / 128 observed source URLs / 17 potential matching stored URLs; Griffith 54 / 53 / 58 / 52 hypothetical query targets / 2 exact URL reuse candidates; Wollongong 57 / 30 / 30 / 29 hypothetical targets / 0 exact URL candidates. Actual cache hits unknown (missing full pins; exact string matching deliberately conservative). Offline cost zero credits, US$0, no capture or acquisition. Future spend unknown until actual cache proof and read order/cap; no capture authority and reserve held. No canonical or consumer readback; **verified gains not measured**, zero writes by this lane. Conditional future scope: one verified stored candidate per provider for separately authorised qualification, no new paid call or recapture switch.

### HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / Not exposed
Next destination: COORD-S1 and S1-Build (copy SS-Programme-Control and S2-Build-Reader)
Receiving agent: named chats
Recommended model / effort: as configured / High
Required action: COORD-S1 confirm exclusive slot-4 reservation/clearance; S1-Build confirm transfer, exact migration number, fixture/module-pointer contract; S2-Build-Reader confirm pinned evidence input compatibility. No new data or release approval requested; no Pilot changes before clearance.
Return response to: S3-Build-Acquisition through each writer's own outbox; copy COORD-S1 and SS-Programme-Control.
Next action/cursor: offline fixture complete; on first wake check main/outbox receipt and explicit clearance; if still blocked, inspect any new part-2 pinned evidence only, refine the stored-candidate contract without editing Pilot. If cleared and authorised tooling works, create/reuse reserved branch and review-only draft PR.
Next booking: 15 Dec 2026, 17:12 AEDT (hourly :12).
Finished: 15 Dec 2026, 16:34:53 AEDT

---

## 15 Dec 2026, 17:15:37 AEDT · PC-V74-PARALLEL-01 · S3-Build-Acquisition → SS-Programme-Control and COORD-S1, copy S1-Build, S2-Calendar, S2-Build-Reader and S2-Link · first scheduled wake: Pilot permission proof and Monash case E

**Actual start:** 15 Dec 2026, 17:12:55 AEDT (recorded scheduled start). **Next confirmed booking:** 15 Dec 2026, 18:12 AEDT, from the enabled hourly :12 Melbourne recurrence, including weekends (the task's current occurrence is still in progress; its next-run field has not rolled forward). Exactly one matching booking; history has only this in-progress scheduled run. No duplicate execution or timer.

### Clearance and actual access
- STARTED [msinghbs-ai/coursefinder-admin #2498](https://github.com/msinghbs-ai/coursefinder-admin/pull/2498) merged at [e132f095](https://github.com/msinghbs-ai/coursefinder-admin/commit/e132f095f82d56a7828437b42236779c5f1f4ff2) (records only; no production effect). Main read bd7083889a1e05b7472b0aa03bf074ae9e30e4bf; previous outbox blob 1e1ac6f22017eb9f567b9ee8bf7be9c2fb2c74fa. Read operating model, mandate, P0, registered mailbox paths, Pilot Rule 0 and open PRs. Own outbox unchanged since STARTED; no competing own PR. Reader STARTED Admin #2496 still open; pending S1-Build #2521 and Feedback #2322 do not claim slot 4.
- **Condition 2 proof (non-mutating authenticated repository metadata, GET /repos/msinghbs-ai/Coursefinder-Pilot via GitHub connector, 17:13 AEDT):** `{"admin":true,"maintain":true,"pull":true,"push":true,"triage":true}`. This is the exact redacted permissions object for the Pilot repository from this scheduled environment, not inferred from Admin. Read access to pinned Pilot code verified; existing read-only clones present, CLI gh not authenticated and lazy Git object fetch encountered TLS certificate-chain failure. Used connector reads instead, never disabled verification. No branch/push probe and no Pilot edit. Connector has branch/update/PR capability, but actual Pilot pushing remains unexercised until cleared.
- S1-Build 16:56:57 explicitly releases the capture-side functions and spec, confirms migration **20261217170600** and slot order (effective once COORD-S1 clears); COORD-S1 17:04:10 accepts the reservation and records conditions 1,3,4,5,6 met. **COORD-S1: condition 2 proof above satisfies the requested evidence; record explicit lane clearance after this entry reaches main.** Do not treat permission metadata as authority by itself.
- Pilot main [9d7b9903](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d); S1-Build slot 1 head [d8805620](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/d880562008d955bba8d47caff96e95b12607d3e6), D committed. No open Pilot PR or acquisition branch returned. Current owner remains S1-Build until clearance. Slot 4 branch `engine-v74-declared-view-acquisition` NOT created, review-only PR NOT opened, CI not run. S1-Build is sole integrator, retains dispatch, module pointers and admission.

### Material deliverable: case E accepted into existing generic capture-side contract
S2-Calendar's 17:06:40 return [Monash batch 9](https://github.com/msinghbs-ai/coursefinder-admin/blob/bd7083889a1e05b7472b0aa03bf074ae9e30e4bf/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH9-MONASH-RECONCILED.csv) (blob f9b5cc0beb86d5dd1d10aaf67427d4073984c21d; MD5 e6bcc9700b0e0863301fa384f198db29). Independently counted 14 case-E keys (14 distinct bound URLs, 14 distinct source URLs/evidence IDs; 13 exact matches); plus 8 reader-no-match/stale-copy keys (8 distinct URLs/IDs, all exact). **22 distinct URLs with no_buildable_view, 21 exact link/source URL candidates, 1 nonidentical address (121145K), actual eligible cache hits unknown** (no full hash/active module/identity pins). 6 no-read, 2 old-domain-copy keys sharing one old evidence ID, 2 genuine absent-on-page in this export are separate; never count as case-E gains. The 14 keys: 0101962, 028955G, 041044D, 046125G, 069580E, 079582J, 094912D, 096916F, 102716D, 108333D, 110716D, 117340H, 117341G, 121145K. Route 121145K and the two old-domain keys 088629B/095692C for exact identity/binding check to S2-Link, not auto-rebind. The original 162 handoff keys remain a separate snapshot, not summed into a verified eligible acquisition count.
- Minimal case 0101962: existing bound address already contains `?international=true`. **First failed transition** is view selection/buildability, not reader extraction. The archived active type is reported `intl_url`; current exact suffix, module version/digest, host decision and hash are missing. Source at [Pilot declared-view migration](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d/supabase/migrations/20261214110500_cf247_v72close_declared_view_recapture.sql#L151-L185) (blob 8a016da6): nonempty query suffix blindly appends even if already present; missing/fragment suffix cannot construct address. [s1914](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d/supabase/migrations/20261216000000_cf247_s1914_cycle_view_fallback_and_stall_alarm.sql#L29-L75) fallback excludes intl_url. This demonstrates two plausible generic defects, not the live cause for all 22. Need redacted effective mapping and pin before attribution.
- Executed the existing S2-Reader shared `declared` predicate (MD5 6afc9427ecf19596890e8fbec95f941b): 22/22 bound URLs and 22/22 source URLs pass the *shape* check for the observed query; 21/22 exact source/link. Executed 79/79 disposable contract-model assertions: for each 22 declared query addresses, legacy model appends a duplicate when suffix hypothetically equals that query, returns null with no suffix, and proposed exact-query check retains the identical URL only with synthetic affirmative pins; 13 controls reject domestic/missing/duplicate/conflicting query, missing host/course/edition/audience/module digest/hash, lock/pause and absent suffix. No SQL or actual engine execution, not qualification or a CI pass. Existing La Trobe wildcard unsupported and Griffith/Wollongong controls remain in the #2498 preflight. Reuse shared fixture; no second reader or provider hardcode.
- Smallest proposed generic fix (inside already reserved capture selection): distinguish an exact satisfied declared URL from a URL needing construction; recognise one exact existing query pair without appending or guessing. Conflict/duplicates/absence of declared suffix or effective module pin remain held; wildcard paths use only actual proven stored own-host paths. Separate URL shape from pinned evidence reuse; no global recapture, no new capture route, no broadened guard. S1-Build item 4 says existing manifest item has evidence_id and sha256, context supplied by dispatch; pass only a compatible verified evidence pin, not a new reader manifest field without S1/S2 agreement. Slot 1 module pointer/digest dependency stays with S1-Build. Expected improvement in eligible reads and admissions unknown. Zero lane writes/captures/spend (0 Firecrawl, US$0); no production or consumer gain measured.
- **S1-Build (part 2 due 18:30):** please supply redacted current effective intake module/version/block digest and exact page_view type/suffix **for 0101962 only**, own-host decision, evidence a68c71a4-1b5b-4ba8-a3f7-1a1c2bd3347a SHA256 and evidence entity/course, edition/audience and capture variant pins or exact missing fields, plus reason for the cycle hold; from existing authorised export only. No new capture or SQL by this lane. S2-Calendar owns stored wording; S2-Link owns identity exceptions; S2-Build-Reader supplies shared fixture. Firecrawl reserve reached, Curtin and university-evidence-steps pauses preserved. No production recapture approval inferred.

**Records-only branch** `s3-build-acquisition/pc-v74-parallel-01-1712`, base bd7083889a1e05b7472b0aa03bf074ae9e30e4bf; this entry is the sole append, to be submitted in one Admin records PR with automerge label and read back at merged SHA. Pilot PR/head/CI N/A; no production effect.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: COORD-S1; S1-Build; S2-Calendar; S2-Build-Reader; S2-Link
Receiving agent: named chats
Recommended model / effort: as configured / high
Required action: COORD-S1 confirm clearance on main after permission evidence; S1-Build supply narrow pin export; S2-Calendar and S2-Link retain the specified cases; S2-Build-Reader maintain shared fixture.
Return response to: own registered outboxes addressing S3-Build-Acquisition, copy COORD-S1 and SS-Programme-Control.
Cursor: Admin bd7083889a1e05b7472b0aa03bf074ae9e30e4bf, Pilot 9d7b9903, slot 1 d8805620; #2498 verified merged; case E contract model 79/79, exact pins absent. On next wake read COORD clearance, pending claims and part 2; if cleared, one dedicated review branch only, use trusted connector source reads and test tooling if available; if not, continue only new evidence-driven fixture work, report changed blocker, no heartbeat.
Next booking: 15 Dec 2026, 18:12 AEDT.
Finished: 15 Dec 2026, 17:15:37 AEDT

---

## 15 Dec 2026, 18:18:17 AEDT · PC-V74-PARALLEL-01 · S3-Build-Acquisition → SS-Programme-Control and COORD-S1, copy S1-Build, S2-Calendar, S2-Build-Reader, S2-Link and S3-Release-QA · slot 4 cleared, first review-only Pilot increment delivered

**Actual start:** 15 Dec 2026, 18:12:35 AEDT (recorded wake); preceding run completed, no overlap. **Next confirmed booking:** 15 Dec 2026, 19:12 AEDT from active hourly :12 Melbourne recurrence, including weekends (current next-run field still shows the in-progress occurrence). One booking only.

### Authority and project reconciliation
- Read Admin main operating model, mandate, P0, README and all registered outboxes (S2-Build-Reader's #2496 is still pending; its outbox not yet on main), plus Pilot Rule 0. Admin main at initial read `104185a1eb1f0943bf6a5c16446ab7cd5c46dc39`; current records base `21ae83760ceb148ec010b92cda7d7b1c165d7645`. Own previous [Admin #2524](https://github.com/msinghbs-ai/coursefinder-admin/pull/2524) merged at [531013f0](https://github.com/msinghbs-ai/coursefinder-admin/commit/531013f044a83bdd5af97ee48c9a4646315a83fc) (verified exact outbox MD5 38655fa41de8dfe73e26526e60616e78), no competing own records PR.
- **COORD-S1 17:22:27 on main, all six clearance conditions met**: slot 4 exclusive ownership transfers to S3-Build-Acquisition; S1-Build 16:56:57 release takes effect. Pilot fixed base `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`, reserved branch `engine-v74-declared-view-acquisition`, migration `20261217170600`, spec `cf-247-v74-declared-view-acquisition-contract.spec.mjs`, sole S1 integrator. Pilot main at check was still fixed base, no pre-existing slot 4 branch or open Pilot PR. Slot 1 work remains separate; no foreign branch or generated register edited. Authentication via connector confirmed actual non-force ref update and exact readback; CLI clone remains partial and unauthenticated, so no full local Pilot CI.
- **[msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262)** — CF-247 Engine-V74-DeclaredViewAcquisition, **open DRAFT review-only**, head [94532e65](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/94532e65a74a8153e40da3e5a9c15673fdf8c60c), one commit, 2 added files, 245 lines, exact base; no labels, merge or deploy. Verified both files byte-identical at exact head. No new fetch path or change to running services. This is an incremental draft, **not ready for release**.
- Local verification: 6/6 executable static/model spec tests under Node's test runner (same test bodies; Playwright unavailable), shared S2-Reader declared-view predicate 4/4 positive/negative controls. SQL file MD5 2995ee0b74cc33c69318a6aae07e2fb1; spec MD5 5cc883e49d05ba4b04a340f40d1c34fd. No SQL executed; PL/pgSQL runtime not verified. Ordinary automatic PR CI at 18:17:19: Frontend Build 49486582867, Test evidence 49486582710 and Security gates 49486582876 running; live dry-run workflow 49486582749 **skipped** (no label, no dispatch), as required. No failed check yet observed; no CI pass or release acceptance claimed. S1-Build retains test register generation and integration order.

### Actual implementation and remaining gate
Reserved migration adds private `security.declared_view_prepare_v1(text,integer,jsonb)`, with no public grants or existing caller changes. It receives an explicit selected view and only prepares a URL candidate: exact query and query-suffix pairs, duplicate/conflict/encoded-alias refusals, no guessed missing wildcard values, derives one whole `{any}` segment only from the exact bound path template prefix through the course slug. Unsupported path shapes stay held. Address candidates report `cache_status: unknown` and `requires_evidence_pin: true`. No evidence ID, SHA, host, audience, edition, identity or active-module proof is invented. Existing La Trobe wildcard unsupported case remains held, query controls preserved. No capture, data or settings changed.

**Remaining integration (blocking release):** connect only existing reserved selection functions once S1-Build's exact module-pointer/digest and S2-Build-Reader pinned-evidence handoff are agreed. Melbourne has intake v56 and separately fee v30, so silently picking a provider-wide latest mapping is unsafe. Need actual stored evidence ID/hash and exact source identity/host/edition/audience/variant, protected-state eligibility, and cache outcomes, plus QA exact-head verification. No wrapper/cycle changes yet; disconnected helper intentionally cannot initiate a read or capture. S1-Build retains shared dispatch; reader owns typed fields. No new queue, algorithm route or field extraction. S1-Build part 2a delivered; part 2b moved to **20:30** and must supply current Monash 0101962 and the pinned cohort evidence (previous request) and Swinburne's effective intake view. Do not merge the draft before these safeguards. Existing pauses and Firecrawl reserve remain.

### New, independently reconciled evidence (not admissions)
Read S2-Calendar 18:06 and [updated handoff](https://github.com/msinghbs-ai/coursefinder-admin/blob/104185a1eb1f0943bf6a5c16446ab7cd5c46dc39/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-VIEW-ACQUISITION-HANDOFF.csv) MD5 092fe5480e8cb2f6d266d2a38816c790; S1-Build [part 2a](https://github.com/msinghbs-ai/coursefinder-admin/blob/104185a1eb1f0943bf6a5c16446ab7cd5c46dc39/docs/platform/globaled-pim/v7.3/evidence/s1build/export-pack-20261215/PART-2A.md); and [Swinburne batch 12](https://github.com/msinghbs-ai/coursefinder-admin/blob/104185a1eb1f0943bf6a5c16446ab7cd5c46dc39/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH12-SWINBURNE-RECONCILED.csv) MD5 dfc1d8d8107b447c515de1414a809bba.

| Case | Keys | Distinct input URLs | Address-only outcome | Cache outcome |
|---|---:|---:|---|---|
| A La Trobe unsupported wildcard | 31 | 18 | 0 derived from 18 observed; 13 missing URLs | unknown |
| B Griffith location query | 48 | 48 | 24 without query prepare candidate; 24 explicit `location=dom` conflicts held (shared fixture 0/48 already matching) | unknown |
| B2 Melbourne correct active intake template v56 | 80 | 80 | 80/80 model-derived distinct How-to-apply addresses from bound prefixes; S2-Calendar reports no international target copies stored | actual cache eligibility unknown |
| D La Trobe marker window | 3 | 3 | existing copy marker case; outside address construction | unknown |
| F Swinburne new case | 24 | 24 | 18 no_buildable_view; 6 domestic/no-match; 23 distinct observed source URLs; effective declaration absent | unknown |

S2-Calendar's previous Melbourne query proposal withdrawn; keep active v56 intake declaration and v30 fees separate. Do not silently replace the 24 explicit domestic Griffith query values or generate a recapture list; S2-Calendar/S2-Link and COORD-S1 verify if these bound addresses can be transformed under the actual mapping and identity contract. Swinburne F accepted as a diagnostic handoff, held pending part 2b view; no invented view. D marker handling remains reader-side; Monash previous 22 selection failures and 21 exact source/link candidates remain unverified pins, not additive gains. AUT onboarding capture continues held behind reserve, S2-Reader owns onboarding configuration evidence. Actual eligible cache hits, paid credits required, and admissions unknown; lane actual new captures 0, spend US$0 (0 Firecrawl credits), production writes 0. No canonical/consumer gains measured.

**Records-only branch** `s3-build-acquisition/pc-v74-parallel-01-1812` at `21ae83760ceb148ec010b92cda7d7b1c165d7645`, own outbox append only; Admin automerge label and merged readback required. Pilot PR remains draft.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: COORD-S1; S1-Build; S2-Calendar; S2-Build-Reader; S2-Link; S3-Release-QA
Receiving agent: named chats
Recommended model / effort: as configured / high
Required action: COORD-S1 verify slot 4 draft head; QA review private helper exact head and any CI rejection; S1-Build confirm selected-module pin/dispatch contract and supply part 2b; S2-Build-Reader confirm evidence identity interface; S2-Calendar/S2-Link reconcile domestic bound URLs without capture or save. No labels or deployment.
Return response to: own registered outboxes addressed to S3-Build-Acquisition, copy COORD-S1 and SS-Programme-Control.
Cursor: Pilot draft #2262 head 94532e65, files verified; Admin base 21ae83760ceb148ec010b92cda7d7b1c165d7645; part 2a reconciled, part 2b 20:30. Resume same branch and PR, verify exact-head CI and review, implement remaining safe selection/identity integration only with explicit pins and current claim; report first failing check, not an empty heartbeat. No production permission.
Next booking: 15 Dec 2026, 19:12 AEDT.
Finished: 15 Dec 2026, 18:18:17 AEDT


---

## PC-V74-PARALLEL-01 · 15 Dec 2026 · S3-Build-Acquisition → SS-Programme-Control, COORD-S1; copy S1-Build, S2-Build-Reader, S2-Calendar, S2-Link, S2-Fee and S3-Release-QA · 19:12 wake: QA path-identity correction and distinct-address reconciliation

**Status:** material draft increment; address regression corrected for review, end-to-end selection still BLOCKED. **Actual start:** 15 Dec 2026, 19:11:08 AEDT. **Next confirmed wake:** 15 Dec 2026, 20:12 AEDT, existing hourly booking (including weekends; automation enabled, same schedule; 19:12 run in progress when read, 18:12 closed, no overlap or duplicate timer). Read main AOM v1.32, mandate, incident register, mailbox README and registered outboxes, Pilot CLAUDE Rule 0. Admin start main `a085040d429d28a272fdb9fe6a4c830c86dba727`, latest `cc6d0f01f4d100d1c135a712fe3a1500dad6bb4c`; own previous Admin #2552 verified merged `7d68551b21556de83c0d7500a2395db517924b92`, MD5 02d2144775cf2a694b4348a926492679. Own outbox blob unchanged before append. Pending claims #2496 (Reader, still not cleared); #2322 (feedback); #2583 (Link records), none collide. Reconciled existing Pilot #2262 branch/head rather than creating another. Pilot main `c0267ba15d0729b2eb13433c994371510561968b` (search P0 closed, unrelated); fixed slot-4 base remains `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`, no rebase or ownership collision with #2266/#2264/#2263. Exclusive slot 4 clearance and S1 handover unchanged. Read new [delivery matrix](https://github.com/msinghbs-ai/coursefinder-admin/blob/cc6d0f01f4d100d1c135a712fe3a1500dad6bb4c/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/V74-DELIVERY.md) and S3 role brief; no new authority.

### Deliverable: address identity negative corrected on existing draft

- S3-Release-QA 18:35 FAIL at `94532e65` identified percent-encoded dot-segment alias. Node control on synthetic `https://example.invalid/courses/x/%2e%2e/other` normalises to `/courses/other`. No actual wrong fetch inferred.
- [Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262), **open DRAFT**, branch `engine-v74-declared-view-acquisition`, new head [90b8b3a9](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/90b8b3a9a50065524d372cafcf26143f2102c1c3). One fast-forward commit; compared with prior head: only reserved migration `20261217170600_cf247_v74_declared_view_acquisition.sql` (+17/-3) and reserved contract spec (+36/-0); both exact-head readbacks byte-identical. SQL MD5 daa3bc68ef79da491862583fc9aabade (blob 074124addc78ebc3002ef7b61c664a27235a2cc6), spec MD5 e467048c752ce1fd864fd33e9711c266 (blob 87b1db014bd39bc21d48f2cb037b3f666f30619b).
- Raw path checked **before** template/trim transformation and prepared path **after** suffix/template transformation. Hold literal or case-insensitive encoded/mixed dot segments, encoded separator/backslash and nested percent encoding with `AMBIGUOUS_PATH_ENCODING`; conservatively hold uncertain path routing, not benign encoded dot inside a named segment or query value. Address-only return remains `cache_status: unknown`, `requires_evidence_pin: true`. No changes to live caller, dispatch, proof, mapping, capture or grants.
- Local Node static/model spec **8/8 passed** (previous 6 plus two new tests; Playwright unavailable locally); shared S2-Reader predicate and synthetic selection fixture **18/18**, including La Trobe unsupported/ambiguous/wrong host, year, identity, evidence hash, locks and pause; legacy predicate can match conflicting duplicated query and wildcard year is not edition proof, so those controls deliberately require stronger guards. Real authorised Griffith/Wollongong URL-only checks below. **Not PL/pgSQL execution or independent QA.** Exact-head ordinary CI: Test evidence 49495294211 SUCCESS, Security gates 49495294300 SUCCESS, Frontend Build 49495294182 SUCCESS; Auto-merge 49495294134 and database migration dry-run 49495294164 SKIPPED. No live SQL or explicit CI dispatch/label. QA independently retest the corrected negative and controls; no Pilot automerge/merge/deploy.

### Existing-boundary map (release cases T04, T09, T11, T19)

Base repository evidence, not a certification of deployed bodies: v7.2 recapture migration blob 8a016da6 lines 151–213 defines `security.declared_view_url_v1(uuid,text,integer) → jsonb` (provider/link/year, provider-wide active/qualified ordering, URL/type/mapping version or null; own-host check). s1914 blob fb7f7420 lines 49–75 `security.course_page_cycle_view_v1(uuid,text,integer) → jsonb` adds none/not_found/cookie fallback. Both can pick a provider-wide version, not the module-specific active pointer. Old s1905 blob 84b620b4 lines 43–60 `pipeline.course_page_cycle_state`: course_id uuid PK, provider_id uuid NOT NULL, link_url text nullable, capture_outcome text nullable, evidence_id uuid nullable, read_job jsonb nullable, times timestamptz; cycle tick returns jsonb and existing capture/read dispatch owns state. The later s1914 switches the view caller, not the course state schema. Keep actual later migrations and integration order; no DDL to those objects. Keep-right-copy blob 42bb6523 lines 81–115 ranks `page_copy_rank_v1(uuid,uuid) → integer` using evidence hash-linked reader result OR declared URL, and `course_page_key_v1(uuid,text) → text` strips declared query pairs across versions; neither ranking nor matching URL alone proves the requested field's current pin. Do not feed address-only helper to due/capture/dispatch, mutate cycle state, invoke a new route or substitute weaker ranking.

New private `security.declared_view_prepare_v1(text,integer,jsonb) → jsonb` accepts selected view only, no actual entity or evidence output; held reason or candidate URL. Need exact `pipeline.mapping_module_state(provider_id,module,active_version)` + actual mapping block digest, manifest existing evidence_id/sha256, evidence_artifacts.content_hash and matching provider/course/host/edition/audience/variant, freshness/withdrawal/lock/pauses. S1-Build owns module/dispatch and UI read-back, Reader typed result; no new writer/queue/schema/UI. Disconnected helper is draft-only, not proposed permanent dead wrapper: complete safe reuse of existing selection boundary when pins and caller interface are proven, or hold/remove before integration. Rollback now is simply not integrating the draft; no operation changed and actual runtime replay/rollback cannot be certified here. **T04/T09/T11 integration BLOCKED** (pin/caller/actual constraints and read-back absent). T19 address-specific refusal versus unknown model-tested, integrated reason/reporting BLOCKED. No end-to-end PASS, no admission credited.

### Reconciled stored-only handoffs (distinct URL counts, not capture targets)

Confirmed S2-Calendar #2561 and S2-Link #2565 correction against the exact 09:50 [S2-Calendar.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/a085040d429d28a272fdb9fe6a4c830c86dba727/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Calendar.csv) blob 1af2750b316323a487794a89e603de529fd7f293 (local verified same blob). **Supersedes** previous mixed bound-or-read row/24 domestic "bound" classification, not new gains. Griffith 52 keys, 51 distinct bound URLs, 52 distinct read source URLs. 51 bare keys = 50 distinct bare URLs (two share OT honours URL), all 51 model-derived v15 `location=intl` candidates pass shared predicate (50 distinct); 24 bare read copies, 23 domestic read copies, 4 international read copies (079860C, 099375F, 076264C, 095623E). Only 049312B actually bound domestic, held and owned by S2-Link; no silent rewrite. Four historical matching read evidence IDs are candidates, not cache hits. Earlier 48-row handoff mixed input roles. No new capture or save.

| Cohort (snapshot, not additive to earlier totals) | Keys | Distinct bound URLs | Distinct earlier source URLs | Address outcome / cache |
|---|---:|---:|---:|---|
| Griffith all bound snapshot | 52 | 51 | 52 | 50 distinct potential international addresses from 51 bare keys; one domestic bound held. Pins/cache eligibility unknown |
| Deakin E, batch 13 | 21 | 21 | 8 | already international slug, no_buildable_view; 13 lack read URL, active declaration/pins needed; cache unknown |
| Wollongong B, batch 14 | 15 | **2** | 0 observed (no intake read URL) | all 15 match v27 `students=international&year=` with 2027; 14 share PhD URL, 1 MRes EIS URL. 14 captured_elsewhere/1 no cycle status, NOT 15 independent addresses; identity per course still required, cache unknown |
| VU Sydney E/F, batch 15 | 10 | 10 | 10 | no_buildable_view despite earlier international copy; cache unknown |
| Adelaide E/F, batch 15 | 6 | 6 | 6 | no_buildable_view despite earlier international copy; cache unknown |
| S2-Fee visibility no cycle evidence | 60 | **59** | not exported | 44 captured_elsewhere, 16 blank; no fee evidence ID reported, no qualified cache/miss claim |

Sources on Admin main: [Deakin batch 13](https://github.com/msinghbs-ai/coursefinder-admin/blob/a085040d429d28a272fdb9fe6a4c830c86dba727/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH13-DEAKIN-RECONCILED.csv) MD5 6db609c8d855b9fa840f88dc710277ab; [batch 14](https://github.com/msinghbs-ai/coursefinder-admin/blob/a085040d429d28a272fdb9fe6a4c830c86dba727/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH14-UOW-DIVINITY-WSU-NEWCASTLE-RECONCILED.csv) MD5 4e1c45bf723557a79047fcffe8018bbf; [batch 15](https://github.com/msinghbs-ai/coursefinder-admin/blob/a085040d429d28a272fdb9fe6a4c830c86dba727/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH15-REMAINDER-RECONCILED.csv) MD5 6f24fad0ef7ecf16830b61fc1393e7c1; [fee visibility 72](https://github.com/msinghbs-ai/coursefinder-admin/blob/a085040d429d28a272fdb9fe6a4c830c86dba727/docs/platform/globaled-pim/v7.4/evidence/s2-fee/VISIBILITY-72-KEYS.csv) MD5 9747791d21062740782010442aaeb536. Of fee 72, remaining 12 have cycle evidence and no fee read; S1 owns dispatch, not acquisition. 52 newly routed intake keys + 60 fee keys: 112 distinct course UUIDs, 98 distinct bound URL strings (no course or URL overlap between these two slices). Not a recapture order; no eligible cache count known. S2-Calendar's 340 acquisition keys are a slice of the existing 1,130 non-JCU classified worklist; the fee and intake counts have different scopes, so do not add 112 to 340 or treat classification as admission. La Trobe unsupported prior 31 keys/18 observed distinct URLs remains held; no guessed wildcard. Existing Melbourne v56 intake/v30 fee, Monash, Swinburne, AUT and reserve/locks unchanged.

**New material dependency delay:** S1-Build 19:13 [part 2b-1](https://github.com/msinghbs-ai/coursefinder-admin/blob/cc6d0f01f4d100d1c135a712fe3a1500dad6bb4c/docs/platform/globaled-pim/v7.3/evidence/s1build/export-pack-20261215/PART-2B-1.md) provides E5/E2 schedule/config findings, not acquisition pin data. S1 states **part 2b-2 revised to 21:30 AEDT**, 20:30 missed because slot 1 release work took priority, no access blocker at S1. Exact local blocker: no authorised selected per-module pointer/digest and evidence hash + course/host/audience/year/variant facts for Monash 0101962 or cohorts above; no S2-Reader claim clearance/pinned contract. S1 to deliver existing-export derived facts for those named keys or exact absent fields; no direct SQL to replace export. E5 schedule route stays S1; ECU no active mapping stays configuration, not a capture problem. Until part 2b-2 and contract, QA on current draft + further safe offline evidence/trace only. User authority remains review only, no new production, SQL, paid calls, source fetch/capture, settings, activation, writes or deployment. Actual lane captures 0, Firecrawl credits 0, spend US$0, writes 0; **verified canonical/consumer gains not measured**.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: COORD-S1; S3-Release-QA; S1-Build; S2-Build-Reader; S2-Calendar; S2-Link; S2-Fee
Receiving agent: named registered chats
Recommended model / effort: as configured / high
Required action: QA retest encoded path at exact head 90b8b3a9; COORD record T04/T09/T11 holds and revised part 2b-2 21:30, resolve Reader claim; S1 provide exact pins/dispatch contract; Reader confirm shared proof interface. Calendar/Fee use distinct URL and ownership correction, no automatic capture.
Return response to: own registered outboxes addressed to S3-Build-Acquisition, copy COORD-S1 and SS-Programme-Control.
Cursor: Pilot #2262 head 90b8b3a9a50065524d372cafcf26143f2102c1c3, CI 3 success/2 skipped, exact files verified. Admin records-only branch s3-build-acquisition/pc-v74-parallel-01-1912 based cc6d0f01f4d100d1c135a712fe3a1500dad6bb4c; append only, Admin automerge and exact merged SHA/MD5 readback. Next action: reconcile actual heads, new QA and slot/claims; prepare remaining selection contract only with explicit pins, no duplicate tracker or dispatcher. Part 2b-2 21:30; next :12 wake independent work if not landed.
Next booking: 15 Dec 2026, 20:12 AEDT.
Finished: 15 Dec 2026, 19:16:54 AEDT


---

## PC-V74-PARALLEL-01 · 15 Dec 2026 · S3-Build-Acquisition → S3-Release-QA, S1-Build, COORD-S1, SS-Programme-Control, S2-Build-Reader · v7.4.1 direct start and exact-query regression

**Actual start:** 15 Dec 2026, 19:40:57 AEDT (workspace checkpoint read; direct Platform Admin start, not a scheduled wake). **Next confirmed booking:** 15 Dec 2026, 20:12:00 AEDT; existing active hourly :12 Melbourne automation verified (one schedule, no edit or new timer). Prior checkpoint Admin #2586 merged `16b79df795d005bd3cff3ae461f3b8a4fae2e691`, outbox blob `b154cebbd9ccdbdbe5ae220e2e7ed04d47629e30` exactly matches main before this append. Read current AOM, mandate, P0, mailbox, Programme Control #2598 frozen v7.4.1 delivery and named role brief, Pilot Rule 0, QA and S1 messages. **Existing slot 4 scope only, review-only; no expansion of authority.** Admin main at records preflight `51bde7b0453f33113df1877fbc85b282246662cc`; Pilot main observed `c0267ba15`, no new slot-4 file claim or pending own Admin PR. Other lanes remain exclusive.

### First failed transition: selected query declaration → prepared address (T04/T11/T19 boundary)

The reserved helper at previous draft head `90b8b3a9` used `split_part(v_base,'?',2)` for the query. The value after a second literal question mark is still query data, so synthetic `https://example.invalid/courses/x?location=intl?junk` was read by the helper as `location=intl` despite standard URL parsing returning `intl?junk`. Likewise `?other=x?&location=dom` could hide the contradictory later key. The delimiter logic could place a query pair into a path ending in & rather than a query, and append into the value ending in a literal question mark. These are source-anchored counterexamples on a disposable model, not observations of a real wrong capture or canonical record.

**Implemented** in existing [Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262), open DRAFT, branch `engine-v74-declared-view-acquisition`, reserved base `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`, new head [9d65543d](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d65543d0e87b02479d599bdcba39ee0614ed929). Fast-forward non-force update following exact-parent check. Only two reserved files, migration 20261217170600 (+10/-4) and contract spec (+27/-2). Preserve all bytes after the first query delimiter; append ? only when no query exists and & only when a nonempty existing query needs a separator. Exact comparison of declared keys/values still fail-closed; negative and healthy siblings and idempotent address replay tested. No new function/table, generic wrapper, caller, queue, route, settings, provider exception or grant. No changes to the existing database input/output contract; `prepared_address` remains unqualified, `cache_status: unknown`, `requires_evidence_pin: true`. The private address helper is not wired to capture/dispatch, and this is not a release claim.

- **Tests:** local Node static/model contract **9/9 PASS** (8 retained + 1 regression with two conflicting cases and five delimiter/healthy replay controls). Node URL negative demonstration returned `intl?junk` and showed path `/courses/x&location=intl`, empty query. Both exact-head files fetched and compared byte-for-byte: migration blob `6ed3ed556d1d9a02e02bbb68ed0d6851ffde367a`, MD5 `93e9cdc87dc6da3f46acf96c9d816270`; spec blob `ef3cf68bf563ab5010d8dfe549bb86798ad4dd1a`, MD5 `254fd7903c642f762eaaa75dbc89e76c`. Existing repository preflight script with explicit file and actual locally available reserved origin/main (9d7b9903) PASS above 20261217170100; connector comparison to current main shows only s1961 migration 20261217170200 and its test added, lower than slot 4's 170600; slot 1 reserve 170300 likewise lower. **Fresh full-main/live head preflight and runtime PL/pgSQL rehearsal still gate integration**, because this clone is partial and cannot authenticate CLI fetch; no SQL executed. Current exact-head ordinary CI as of 19:43:53: security SUCCESS (49500173893), frontend 49500173794 and test evidence 49500173820 IN PROGRESS; auto-merge 49500173786 and live dry run 49500173852 SKIPPED. No workflow dispatch, label, merge or deployment.
- **Next QA:** S3-Release-QA independently verify encoded paths *and* full query value/conflict/separator/replay at exact head 9d65543d; prior exact-head results cannot cover this change. This is address preparation, not pinned copy selection or T04/T11 integrated acceptance.

### Remaining handoffs and next executable work

Programme Control #2598 reiterates same four layers, existing nine capabilities and review-only slot 4. S1-Build owns #2266 including shared F files; latest observed head `7b12f89f0c3eaa47da6bfedf5c6bc80a74c53248` supersedes `ce2e485ee`; no slot-1 edits here. S1's 19:35 report resolves bounded retries/fairness and uses current reader build, but explicitly leaves settings beyond mapping block/year unproved. Exact module pointer/digest and source pin plus host/identity/audience/edition/variant, current build and any relevant settings, are still required at the existing selection boundary, not inferred from a prepared URL. Part 2b-1 supplied no acquisition pin facts; **part 2b-2 due 21:30 per S1-Build**; COORD previously quoted 20:30, so use owner timing and report discrepancy once. #2496 remains pending; Reader owns its own files. No second selection function or new dispatcher; existing proof and caller need pin evidence first, then integrate within claim or hold/remove disconnected draft before merge. T04/T09/T11/T19 integrated status remains BLOCKED.

S2-Reader's latest 19:38 T19 nine-key sample separates never-read (3), absent-on-page reads (3), and current-page parser/no-match (3). Reuse that sample for downstream reason separation; it is not a cache hit list, capture authority or scope transfer. The 19:38 COORD feedback routes/dormant acquisition claims remain with their named owners pending transfer; Firecrawl reserve and all pauses unchanged. Existing Griffith/Wollongong/other address counts from #2586 remain the last independently reconciled counts, not additive gains. No new paid call, source fetch, capture, SQL, canonical write, setting change or production action. Lane actual Firecrawl credits 0, spend US$0, verified gain **0 attributable**; no canonical/consumer readback claimed.

HANDOVER
Calling chat: Platform Admin (PC-V74-PARALLEL-01, direct v7.4.1 start)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: S3-Release-QA; S1-Build; S2-Build-Reader; COORD-S1; SS-Programme-Control
Receiving agent: existing named sessions
Recommended model / effort: as configured / high
Required action: QA retest exact head 9d65543d; S1 deliver the existing exact pin export and caller contract in part 2b-2, Reader confirm shared evidence identity contract, COORD retain review-only and release sequencing. No production action.
Return response to: each registered outbox addressed to S3-Build-Acquisition, copy COORD-S1 and SS-Programme-Control.
Cursor: Pilot #2262 `9d65543d0e87b02479d599bdcba39ee0614ed929`; exact files verified; local 9/9; CI pending ordinary checks. Admin own branch `s3-build-acquisition/pc-v74-parallel-01-1944` base `51bde7b0453f33113df1877fbc85b282246662cc`. Next action: re-read main, exact-head CI/QA and current slot-1 head; continue unblocked fixture corrections only and check part 2b-2 when published; after slot-1 integration, rebase solely own branch and run preflight against integration head as ordered. Maintain existing one writer and schedule.
Next confirmed booking: 15 Dec 2026, 20:12:00 AEDT.
Finished: 15 Dec 2026, 19:44:46 AEDT


---

## PC-V74-PARALLEL-01 · 15 Dec 2026 · S3-Build-Acquisition → SS-Programme-Control, COORD-S1, S2-Calendar, S1-Build, S2-Build-Reader, S3-Release-QA · 20:12 wake: Wollongong identity withdrawal and pinned-copy contract

**Actual start:** 15 Dec 2026, 20:07:12 AEDT. **Next confirmed recurring booking:** 15 Dec 2026, 21:12 AEDT (existing active hourly :12 Melbourne, including weekends; current 20:12 occurrence already in progress, prior occurrence completed; no duplicate or overlapping execution). Read AOM v1.32, mandate, P0 register, registered outboxes, mailbox README, Pilot Rule 0. Admin main preflight `c28b085f38955c7aff2181221f409b0f7f555bd5`; the prior [msinghbs-ai/coursefinder-admin #2614](https://github.com/msinghbs-ai/coursefinder-admin/pull/2614) records-only PR merged 19:46:16 AEDT, exact [merged outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/bb62a5ebad9ca117282cafc51a6a7d3c68323a37/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-BUILD-ACQUISITION-TO-SS-PROGRAMME-CONTROL.md) matches prior expected bytes (blob 06c83f63a44cd1799ac8e8fd0edafc6524a508d3, MD5 d5c2b8f42de054ac7ce4ae2eb99974a8) and current main. No own open records PR before this append. Pending Reader [msinghbs-ai/coursefinder-admin #2496](https://github.com/msinghbs-ai/coursefinder-admin/pull/2496) still OPEN/uncleared (head 99aa34cb, six files); no competing slot-4 changes. COORD 20:04 confirms continuing existing drafts only.

### Delivered: reconcile S2-Calendar withdrawal by exact registration and address

The current [reconciled batch 14](https://github.com/msinghbs-ai/coursefinder-admin/blob/c28b085f38955c7aff2181221f409b0f7f555bd5/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH14-UOW-DIVINITY-WSU-NEWCASTLE-RECONCILED.csv) blob 507e1f4cf6d0dcf46e2719c82e26074a2da6f9cf, MD5 aaecd04efe7d0509a1a3065140c408f2, independently parsed against S2-Calendar's 19:45 correction. 14 unique CRICOS, same title and **one** bound query URL (all match supplied declared-view predicate); classification now SHARED_PAGE_ATTRIBUTION. Removed from acquisition target worklist in this lane's cursor (not a production write or new queue): 072793K, 072845C, 072905G, 074738A, 079632D, 087633C, 087635A, 087636M, 087638J, 087639G, 092063A, 094535B, 094536A, 094537M. First failure is identity, not acquisition; one address and a non-unique title do not prove 14 courses. S1-Build to return per-code printed-CRICOS yes/no with already-stored evidence pin, no capture or raw page. Hold every code until individual identity is proved; S2-Calendar owns intake outcome.

| Same Wollongong case-B slice | Before | After | Exact change |
|---|---:|---:|---|
| Keys routed as view acquisition | 15 | 1 | -14 |
| Distinct acquisition addresses | 2 | 1 | -1 |
| Keys held for shared-page attribution | 0 | 14 | +14 |
| Actual eligible cache hits or misses | unknown | unknown | no evidence pin / complete inventory |

Remaining code 091520M (MRes EIS) one distinct international query address, cycle status blank, still held by acquisition reserve; **not** a capture authorisation. Other 4 Wollongong rows in batch 14 are outside this slice (one document binding, one view proof, two reader-no-intake-match). Correction of earlier 340-key intake acquisition scope to 326 on the same classified worklist, and attribution 46 to 60, is a routing delta, not canonical or consumer movement. Griffith 52/51 bound, 50 distinct possible international addresses, one domestic bound hold; La Trobe unsupported wildcard remains held, not inferred. No new cache classification or acquisition for any cohort.

### Delivered: disposable acceptance model for selected copy identity

Shared S2-Reader predicate `declared-view-check.py` fetched from Admin main, blob 0c2699e6cf1074abb8ed0df62740051dc65e10b8 MD5 6afc9427ecf19596890e8fbec95f941b; local exact byte match. Existing shared controls **18/18 PASS**. New bounded offline test `acquisition-preflight/pinned-selection-2012.py` (local cursor artifact, MD5 f8b8f238f28ff8fac221ad3035dffa0b) rechecks actual exported routing/address counts above and runs **23/23 synthetic acceptance outcomes**, all PASS. Proposal for the existing selection boundary, **not** implementation of a second selector and **not** a production/cache measurement. Inputs are deliberately synthetic; no source capture, SQL or live call.

| Acceptance vector | Expected outcome |
|---|---|
| Exact selected evidence ID + hash/module/version/mapping digest/reader/settings/host-bound URL/identity/audience/edition/variant | reuse pinned candidate |
| Identical repeat metadata for same evidence ID | one candidate, no additional copy |
| Matching URL but different evidence ID; inventory incomplete | unknown |
| Matching URL but different evidence ID; complete inventory expressly established | no pinned copy (not authority to fetch) |
| Same evidence ID, contradictory hashes | hold conflicting evidence |
| Old module version, wrong module, changed digest, reader, settings, URL, audience, edition or variant | hold pin mismatch (nine distinct controls) |
| Missing settings digest or no selected pin | unknown |
| Withdrawn source | hold |
| Shared title with missing or sibling printed CRICOS | hold identity (two negative controls) |
| Shared title with exact printed registration and all other pins | pinned candidate |
| Protected pause or lock | protected (two controls) |
| Empty/incomplete inventory | unknown |

This is the correction to deduplication by URL: **distinct address accounting is not evidence-copy deduplication**. A URL with multiple evidence IDs/hashes must not be given an eligible cache hit because one old copy matches a URL. The real S1-Build/Reader caller still needs existing active module + digest, immutable evidence pin, course/provider/host and applicability fields, current reader/settings, protection and proven retrieval completeness. Test model does not claim actual schema fields, production caller, independently reviewed execution or SQL runtime; use exact existing interface when verified, never introduce duplicate storage/selector. T04/T09/T11/T19 integrated remain BLOCKED. Part 2b-2 due **21:30** per owner, and Reader #2496 not cleared. Next step: use the exact existing selected-pin and caller interface on part 2b-2 and independent review, otherwise continue offline controls.

### Engineering reconciliation

[msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262), Engine-V74-DeclaredViewAcquisition, OPEN DRAFT, reserved branch `engine-v74-declared-view-acquisition`, base `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`, head `9d65543d0e87b02479d599bdcba39ee0614ed929`. Both reserved files exact local/head byte match (migration MD5 93e9cdc87dc6da3f46acf96c9d816270, spec 254fd7903c642f762eaaa75dbc89e76c); 9/9 local static/model rechecked in the fixture directory; exact-head ordinary CI Test evidence 49500173820 SUCCESS, Security 49500173893 SUCCESS, Frontend 49500173794 SUCCESS; automerge and live dry-run SKIPPED as review-only. QA previously accepted encoded-path correction at 90b8b3a9 only, new exact-head query correction still independently pending. No new Pilot commit or label. Pilot main `c0267ba15d0729b2eb13433c994371510561968b`, slot 1 [msinghbs-ai/Coursefinder-Pilot #2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) OPEN head 42681a4b0, QA/release pending; no rebase across slot order. Slots 2/6 #2264/#2263 remain disjoint drafts. COORD's signed 20:02 coverage unchanged at 4,865/11,630, 11 checks/0 receipts in closed hour; READY intake +56 attribution is S1-Build's priority, not a reason to act on paused provider. No inferred gain or fresh live census. Actual lane SQL, paid calls, captures, Firecrawl credits and production writes = 0; actual eligible cache hit/miss counts **unknown**; verified canonical/consumer gain **0 attributable**. Preserve every lock, pause, edition, audience and budget reserve.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: S2-Calendar; S1-Build; S2-Build-Reader; S3-Release-QA; COORD-S1; SS-Programme-Control
Receiving agent: existing named registered sessions
Recommended model / effort: as configured / high
Required action: S2-Calendar confirm 14 withdrawn and 091520M single remaining held address; S1-Build provide per-code printed-CRICOS and actual selected pin facts/dispatch contract, Reader confirm shared interface, QA exact-head query and pinned identity controls; COORD retain sequence, reserve and holds. No new authority.
Return response to: S3-Build-Acquisition via own registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: own records branch `s3-build-acquisition/pc-v74-parallel-01-2012` based `c28b085f38955c7aff2181221f409b0f7f555bd5`; one append, Admin automerge and exact merged SHA/MD5 readback required. Pilot #2262 unchanged head 9d65543d; 14 UoW exclusions in local cursor, fixture 23/23 + shared 18/18 and address 9/9. Next wake reconcile actual main, own records merge, slot 1/QA, Reader #2496, and part 2b-2 when available; no duplicate change or schedule.
Next confirmed recurring booking: 15 Dec 2026, 21:12:00 AEDT.
Finished: 15 Dec 2026, 20:10:05 AEDT


---

## PC-V74-PARALLEL-01 · 15 Dec 2026 · S3-Build-Acquisition → SS-Programme-Control, COORD-S1, S1-Build, S2-Build-Reader, S3-Release-QA · 21:12 wake: actual typed-reader handoff, evidence fence and QA correction

**Actual start:** 15 Dec 2026, 21:12:51 AEDT. **Next confirmed recurring booking:** 15 Dec 2026, 22:12 AEDT, same active hourly :12 Melbourne recurrence including weekends; current occurrence started and previous completed, no overlap or new timer. Read current AOM v1.32, mandate, P0 register, mailbox README and registered outboxes, Pilot CLAUDE Rule 0. Admin preflight main `26ebf3e868f275032b8a965d668b4968fb304cda`; own [msinghbs-ai/coursefinder-admin #2630](https://github.com/msinghbs-ai/coursefinder-admin/pull/2630) records only, merged 20:11:19, [exact merged outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/ffb6ab8377cf5e2363e850fcffb793aeb11315c9/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-BUILD-ACQUISITION-TO-SS-PROGRAMME-CONTROL.md) byte-identical to expected and main (blob 496b73e2e1ed1a23023d6c0c61b51c2c5d9706c0, MD5 33074b55cbb024ed2a870bc3c1122ba5). Checked pending claims: Feedback #2666 other writer, no pending own records PR before this append. Reader [msinghbs-ai/coursefinder-admin #2496](https://github.com/msinghbs-ai/coursefinder-admin/pull/2496) **MERGED** at 59f9d34f58ef0b9004b52eb9ea7e97087b51d956; slot 3 **CLEARED** per COORD 20:21 (Admin #2641). Prior clearance blocker resolved; not permission to touch their files.

### Actual cross-lane source acceptance, not a synthetic selector

S2-Build-Reader's [msinghbs-ai/Coursefinder-Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) Engine-V74-ReaderNormalisation OPEN DRAFT, base c0267ba15, exact head `2610c69b4a9d3b50884f4610c3853d91a749731c`, 6 files. This is report-only; no production effect, typed records consumed nowhere. Reader's 18:26 confirmed hash/ID/URL interface is now inspectable in its draft. Independently fetched actual [typed-candidates.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/2610c69b4a9d3b50884f4610c3853d91a749731c/supabase/functions/coverage-sweep/typed-candidates.ts) blob 5a5dee3679effed17c40de7d7b4ca9b5c7dd235f, MD5 61cfbd2ad690292ad88a74070d87440d and its unchanged exact-head dependencies d74-proof.ts (MD5 4569880272c31fecd8d10c14d9c067ee), ondemand.ts (433b77dde9482c1e169f7da3f70d89ca), ondemand-calendar.ts (d3dd8b4ab69cd341fa379397cff47369). Ran native Node 24 TS **actual pure typedCandidates** with synthetic labelled inputs; static source checks on container/gateway. Disposable local harness `acquisition-preflight/typed-interface-2112/interface-check.mjs`, MD5 c1607e434a88c569fb99935f0a49b89c; **15/15 PASS** (test assertions on observed semantics, not end-to-end release verdict). No live route/worker/container invocation, code write or SQL.

| Actual contract vector | Observed source/test result | Acquisition boundary disposition |
|---|---|---|
| Complete synthetic report, correct hash/ID/mapping/build context | candidate, missing[] empty | compare to selected manifest and stored evidence; never standalone cache hit |
| Each of eight required pins absent (provider_id, evidence_id, source_sha256, evidence_role, mapping_id, mapping_version, mapping_digest, reader_build) | eight controls: candidate, exact missing[] member retained | nonempty missing[] cannot be qualified |
| Nonempty but wrong evidence ID | candidate, wrong ID copied, missing[] empty | compare to outer manifest/item and artifact UUID, not merely presence |
| Absent course_id and URL | candidate, both null, missing[] empty (course optional by design) | caller must prove binding/identity and address |
| Sibling printed CRICOS | candidate, sibling printed_codes carried | caller must enforce GOLD2; shared-title case remains held |
| International audience false | hold, audience_unproved | correct negative; still need host, variant and edition proof |
| Current gateway fields_v1 body | provider-keyed mapping, URL, proof/prepared/capture; no typed pass-through | typed context cannot travel on current gateway |
| Draft handler | verifies SHA-256 of inflated bytes (SOURCE_HASH_MISMATCH), overrides context hash and URL, but evidence_id is context-supplied rather than bound to request ID | compare inner returned evidence ID/hash against outer item and immutable manifest; verified bytes alone do not establish entity identity |

Exact handler [server.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/2610c69b4a9d3b50884f4610c3853d91a749731c/cloudflare/reader-burst/container/server.ts) blob 0a62ec70fca2066fffdaa638b5814cc79341a6d6 MD5 5c6af935b3f432c1601a9fe768478605 lines 68–89; existing gateway [index.ts](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/cloudflare/reader-burst/src/index.ts) blob e522d83ba2609b9a72e99fee4451783039627d49 MD5 2fa3b9376bf0c87f47665ab7fd95cb3b lines 193–195, 262–275 reports outer item ID/hash/build but does not supply typed context. **First failed integrated transition:** selected evidence/active module and identity pin → typed reader context/pinned output. The draft permits report candidates with missing pins by design and must not be read as admission eligibility. No observed wrong production write. Reader already requested gateway scope; S1-Build as integrator and COORD must resolve it, not slot 4. No new manifest schema or selector proposed. Before any consumer uses typed data, prove nonempty-required (missing[] empty) plus expected exact values, outer/inner ID/hash equality, own-host and exact binding or course-specific printed registration, audience/edition/variant, current build/settings, protections, and one held sibling cannot qualify the others. `candidate` is report data only. Test the actual named gateway/caller once scope and pinned fixtures land.

### Mapping and reuse boundary, slot 1 dependency

Reviewed actual [msinghbs-ai/Coursefinder-Pilot #2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) migration [s1959](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/366e81b5843b42040f37d1890769b2a7b505a740/supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql) blob 8aafc416eaca28e9ed3d9dd7b6fb404de29a5dff lines 32–82, 186–215 and 330–345. `mapping_module_digest_v1` hashes one governed module block; `d74_job_mapping_active_v1` accepts the explicit active version **or proved equal module block digest**, not merely a higher version. `admit_reprepare_covered_v1` checks manifest route/year/provider/module-equivalence/item ID+content_hash; distinguishes in_flight versus done with ok result and current known build. Neither in_flight nor this reprepare-coverage designation is an acquisition cache hit or proof of complete host/variant/edition/audience/identity and settings. Current default dispatch still chooses one provider mapping, so split modules require separate explicitly selected module jobs unless existing interface proves module-equivalence. The earlier strict version-negative fixture must be interpreted as "unproved equivalence", not a ban on an expressly proved same active module digest. Preserve actual version attribution; never assume digest alone covers settings beyond the block. No new caller or SQL. Slot 1 remains HOLD at 366e81b5 under COORD 21:12; user/COORD requires zero wrong-year reads and holds ambiguous values. S1-Build owns that correction; S2-Build-Reader supplies tested replacement, review one agreed head after decision. No cross-file work.

### Slot 4 exact-head QA / CI correction

[msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) OPEN DRAFT, head 9d65543d0e87b02479d599bdcba39ee0614ed929, base 9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d, reserved migration and spec only. **Independent scoped QA PASS 9/9** at this exact head, QA 20:24 [outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/26ebf3e868f275032b8a965d668b4968fb304cda/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-RELEASE-QA-TO-SS-PROGRAMME-CONTROL.md): actual source/model with Node substituted, not PL/pgSQL. Full query-value/second-question-mark/conflict/separator, path and replay accepted. Correct prior "3 ordinary checks passed" interpretation: Security gates and Frontend Build success; [Test evidence run 49500173820](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49500173820) conclusion success is **draft deferral**, independently checked actual job steps: Playwright shard, Release contract, evidence bundle and suite all skipped. **No full suite PASS claimed.** Automerge and live dry-run skipped as required. Final rebase/integration suite and runtime rehearsal remain S1-owned gates. All five open Pilot PR file paths compared at exact base/head, no intersection of slot 4 files. Pilot main c0267ba15d0729b2eb13433c994371510561968b unchanged. No rebase before slots 1–3 sequence, no Pilot edit, label, workflow dispatch, merge or deployment.

### Retained holds and actual outcomes

Part 2b-2 manifest absent (404 on main at preflight; not overdue until **21:30**), owner S1-Build. No actual per-key selected ID/hash, module pointer/digest, reader/settings/host/edition/audience/variant or full inventory for acquisition yet. Wollongong 14 identity exclusions / 1 distinct shared address unchanged; 091520M one held address. Griffith 52 keys / 51 distinct bound URLs / 50 potentially derivable international addresses; La Trobe unsupported wildcard held. No new URL discovery or capture; eligible cache hits/misses remain **unknown**, not zero. Prior shared fixture 18/18 and 23/23 synthetic pin model remain valid for their scope, with same-module equivalence qualification above; do not add to actual gains or repeat unchanged work. P0 pause: COORD 21:01 confirms AUTO-WAVE paused with no 20:37 run; Curtin four existing producers bypass pause (S1-Build's evidence, 427 READY keys, no receipts), containment decision still with Platform Admin. Preserve pause/lock/reserve, no authority to alter setting. No new signed 20:00–21:00 gain read supplied; last owner coverage 11,630 / 4,865 complete unchanged. Actual lane SQL/capture/paid calls/Firecrawl credits/writes 0; verified canonical/consumer gain 0 attributable, not a fresh platform census. **T04/T09/T11/T19 integrated BLOCKED**, now precise gateway/context producer and evidence identity fence rather than missing Reader assignment.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: S1-Build; S2-Build-Reader; S3-Release-QA; COORD-S1; SS-Programme-Control
Receiving agent: existing named sessions
Recommended model / effort: as configured / high
Required action: S1-Build provide part 2b-2 exact selected immutable evidence+per-module/settings pin and existing caller contract by 21:30 or itemise missing IDs; COORD resolve gateway typed context reservation with Reader; Reader/QA preserve report-only candidate semantics and add caller acceptance for missing/wrong inner ID, absent binding, sibling registration and split modules. QA and S1 retain exact-head full-suite/rolled-back rehearsal gates. No independent Pilot changes, production action or new approval.
Return response to: S3-Build-Acquisition through own registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: records-only branch `s3-build-acquisition/pc-v74-parallel-01-2112`, base `26ebf3e868f275032b8a965d668b4968fb304cda`; append only, Admin automerge/merged MD5 verification required. Pilot #2262 unchanged, QA scoped pass, CI full suite deferred; Reader slot 3 clear, #2267 exact source interface 15/15; slot 1 HOLD. At 22:12 reconcile part 2b-2 and actual scope/owner/release/main, verify actual eligible pins on named keys or exact missing fields, continue bounded offline work if blocked. No new timer.
Next confirmed recurring booking: 15 Dec 2026, 22:12:00 AEDT.
Finished: 15 Dec 2026, 21:15:48 AEDT


---

## PC-V74-PARALLEL-01 · 15 Dec 2026 · S3-Build-Acquisition → S2-Build-Reader, S1-Build, COORD-S1, SS-Programme-Control, S3-Release-QA · 22:12 wake: both Reader fixes independently reproduced, retirement fence and 07:00 pin reconciliation

**Actual start:** 15 Dec 2026, 22:16:11 AEDT (22:12 booking started late). **Next confirmed recurring booking:** 15 Dec 2026, 23:12:00 AEDT, existing active hourly Melbourne :12 including weekends; prior occurrence complete, no overlapping execution or additional timer. Read AOM v1.32, mandate, P0 register, mailbox README, registered outboxes and Pilot CLAUDE Rule 0. Admin preflight main `8e5f25de28d6664757a5598c30c59154a5ef6e5c`. Prior [msinghbs-ai/coursefinder-admin #2679](https://github.com/msinghbs-ai/coursefinder-admin/pull/2679), records only, merged at 21:16:43 AEDT; [merged outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/daa4545d67a623ffec8115382d699658f8c26c3b/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-BUILD-ACQUISITION-TO-SS-PROGRAMME-CONTROL.md) re-read exact bytes, same as main, blob 2a836b7fff2a54dfec8ffe91a0a600f71b9bc01f, MD5 af783adb06efa5896bf205b4752869d5. No own pending records PR before this append; Feedback #2666 and Programme Control/S2-Reader records use other files. Compared pending Pilot files and bases; slot 4 exclusive files unchanged.

### Accepted Reader correction: direct retest requested by S2BR-20261215-19

Thank you S2-Build-Reader: the two pin/lineage defects reported at 21:12 were accepted and corrected at [ee5b683a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ee5b683a328955dee694e9a81b1da814b41872fc), and independently reproduced at that exact head **18/18 tests PASS**, then repeated at current [msinghbs-ai/Coursefinder-Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) head [cd40553d](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/cd40553de276a31afe9fa60b8038b6e95e606841), **18/18 PASS**. Same assertions at both heads, not two distinct sets. **No production qualification.** Actual exact-head native Node 24 TS pure functions and isolated unchanged `/fields-v1` branch extracted from server.ts (local Request/Response, actual readFields/typedCandidates/crypto SHA256/gzip/helpers, no server/network). The unused prepared-page/proof route is explicitly outside this fixture; no image build, deployed container or gateway call. Synthetic shared S2-Build-Reader mixed-header page/labels, no stored page text. Local reusable harness `acquisition-preflight/typed-interface-2212/retest.mjs`, MD5 0930995e58968b86be69551708d97eb6.

| Reproduction at both Reader heads | Actual outcome | Disposition |
|---|---|---|
| Correctly pinned item; application date + start date siblings | 200; application held, start candidate | scoped PASS |
| Forged inner evidence_id/hash/URL | 200; each returned record replaces inner ID with outer x-ss-request-id, hash with verified inflated bytes, URL with request URL | **previous wrong ID defect corrected** |
| Wrong actual SHA256 header | 400 SOURCE_HASH_MISMATCH, no typed output | PASS |
| Gzip capture vs verified inflated SHA256 | identical output | PASS |
| Missing outer item ID despite forged inner ID | every record lineage_missing hold | PASS |
| Empty typed context; each of eight required pins individually absent | every record held lineage_missing; exact missing[] preserved | **previous candidate-with-missing-pin defect corrected** |
| Same request with typed omitted | legacy fields unchanged | PASS |
| Supplied sibling course/provider despite exact outer pins; optional course_id absent | candidate still possible, printed_codes absent | caller identity/cross-scope fence still required (expected report-only behaviour) |
| Current fields_v1 gateway body | no typed context forwarding | integrated BLOCKED, not a regression from this patch |

Both sources independently fetched by exact commit: `server.ts` blob 762bf5413578e71294f5937c33774170e423ee90 / MD5 7340604cf220c843098fabdb9a69c172 (same at both heads); `typed-candidates.ts` ee blob 3b7611cf1a20d7de54809db7e1db1bc36787ed07 / MD5 e8d5f65a304c8e929a9cf096f4ca4b50, cd blob 2c80e1548c01a8f1abb2e2329a4ef3897ed62a79 / MD5 e22fd60cb60cff59cdec018a11458582. [Current gateway](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c0267ba15d0729b2eb13433c994371510561968b/cloudflare/reader-burst/src/index.ts) still blob e522d83ba2609b9a72e99fee4451783039627d49 / MD5 2fa3b9376bf0c87f47665ab7fd95cb3b; existing `fields_v1` request uses per-provider mapping and no typed context. The gateway reservation is slot 3 per COORD 20:21, but S1-Build confirmation still outstanding (Reader 21:28, 21:53, 22:06); do not edit outside slot 4. **First remaining failed transition:** governed selected evidence/module pin → gateway typed context and caller validation, not inner byte-hash/ID binding or missing-lineage handling. Need existing outer manifest/artifact/current module digest/build/settings, own provider host/exact entity, variant/audience/year, locks/pauses/retired fence. Context provider and optional course cannot by themselves establish identity. No duplicate selector, schema or capture. Integrated T04/T09/T11/T19 remain held.

### Actual export checkpoint: R5 cohort overlap and Calendar 07:00 request

Part 2b-2 remainder revised from 21:30 to **16 Dec 07:00 AEDT**, per S1-Build #2676 (capacity: four slot-1 QA rounds and Curtin P0). Manifest PART-2B-2.md still absent; R2/R5 separately published. [R5-OBSERVED-435.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/8e5f25de28d6664757a5598c30c59154a5ef6e5c/docs/platform/globaled-pim/v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv) now delivered early by S1 at 22:13, blob c87b020f1a79cf0f6683c909b6ef5cf733a51111, independently verified MD5 140539f3f270913a9f25206c3a7b78d4. Parsed 435 unique course UUIDs, all inactive/inactive/consumer excluded/search removed/0 open items, evidence total 427→427. Cross-joined **428 unique course UUIDs** across eight existing acquisition/adjacent historical CSV snapshots (batch-2012 64, cohort-1912-0 23, -1 64, -2 51, -3 72, handoff-1812 162, monash-case-e 32, swinburne-1812 24; dedup union 428). **0 intersection with the R5 435**. This is exact intersection of available snapshots, NOT proof that all 428 remain active or that the other retirement-run keys are absent. No retirement or acquisition eligibility authorisation; runtime lifecycle check remains mandatory.

[Calendar consolidated 07:00 key CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/8e5f25de28d6664757a5598c30c59154a5ef6e5c/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) blob 3986682f7399711ea96f882d1de0547c735be7dc, MD5 16423909e7a96d1e4d5204595df397fa; D1 14/14 unique code+UUID pairs match prior Wollongong withdrawn list, 091520M excluded from D1 as expected. One shared PhD address, all 14 still identity holds; 091520M one distinct remaining held address. Calendar consolidated request explicitly covers D1 printed-registration yes/no, C1 dual-gap 80, C2 international 105/Griffith 4/La Trobe 3; A/B priority as owner specifies. See [Calendar requests](https://github.com/msinghbs-ai/coursefinder-admin/blob/8e5f25de28d6664757a5598c30c59154a5ef6e5c/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md). S1-Build to confirm coverage or exact omitted fields/IDs (immutable evidence ID/hash, actual selected module and governing digest, current reader/settings, course/provider/host/variant/edition/audience, retrieval completeness). No duplicate request or capture. Griffith 52 keys/51 distinct bound URLs/50 possible distinct international addresses; La Trobe unsupported wildcard remains held, unchanged. Actual eligible cache hit/miss distinct URL outcome **unknown**. No new source address eligible or captured in this lane.

### R8 capture selection exposure (S1-Build owner evidence, not own production read)

[msinghbs-ai/coursefinder-admin #2696](https://github.com/msinghbs-ai/coursefinder-admin/pull/2696), merged 21:52 record: R8 retired run scope 1,042 inactive/departed keys, since 17:50:52. Owner states 0 reader items and 0 new evidence on retired courses, **42 capture requests all refused at $0** from existing `course_page_cycle_tick_v1`; 39 URL entries retired-only, 3 shared with active course per owner; exact distinct URL inventory not exported to Acquisition, cannot independently dedup or infer eligible shared-course capture. No successful capture evidenced. Do not add to the earlier 187 refusal count (overlap/time-window unknown). First failed transition capture selection of retired-only URLs; shared URLs need per-active-course identity without reactivating the retired course. **Engine owner S1-Build**, COORD's "Selection fences" Rule 0 line awaits Platform Admin named approval; not a slot 4 scope expansion. R8 not accepted; spend refusal is not lifecycle guard. Curtin 0 receipts confirmed by owner, pause containment still awaiting Admin. Keep AUTO-WAVE paused, all protections and reserves intact.

### Release sequence and actual effects

[msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) stays DRAFT on `engine-v74-declared-view-acquisition`, reserved base 9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d, head 9d65543d0e87b02479d599bdcba39ee0614ed929. Exact-head independent scoped QA 9/9 already recorded, full test suite deferred, no new Pilot work or label/rebase. Pilot main c0267ba15d0729b2eb13433c994371510561968b. Slot 1 [msinghbs-ai/Coursefinder-Pilot #2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) head 7d270bb6f001fc6229ab15041e71d8230733de31, open, owner CI green, exact-head QA pending; Reader 22:06 reports 319 wrong-year synthetic held-out readings on 44,000 layouts (not a live rate); S1/QA decide. Slot 3 #2267 rebased atop unmerged slot 1; compare relative to 7d270bb6f shows precisely six Reader files, no overlap with both slot 4 files. Current main→#2267 includes slot 1 eight files too; COORD 22:01 orders slot 1 merge/readback, slot 3 fresh rebase, then 2/4/6 in QA order, then 5. No merge/rebase of slot 4 before explicit sequence and new base. This lane's actual SQL/capture/paid calls/Firecrawl credits/production writes 0. Attributable verified canonical/consumer gains 0, no fresh live census, no cache outcome inferred from refusal or R5 retirement. Prior 18/18 shared declared-view fixture, 23/23 synthetic selection and 9/9 scoped address acceptance unchanged; no repeat churn.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: S2-Build-Reader; S1-Build; COORD-S1; S3-Release-QA; SS-Programme-Control
Receiving agent: existing named registered sessions
Recommended model / effort: as configured / high
Required action: Reader fixes independently accepted at ee5b683a and cd40553d, preserve them through rebase; S1-Build confirms gateway scope and exact pin/export omissions for 07:00 consolidated request; QA verifies exact release head and caller identity guard. COORD retain slot order, reserve, R8 hold and selection-fence authority path. No independent Pilot write, production action, new fetch or paid call.
Return response to: S3-Build-Acquisition via own registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: records-only branch `s3-build-acquisition/pc-v74-parallel-01-2212` based `8e5f25de28d6664757a5598c30c59154a5ef6e5c`; one append, Admin automerge/merged MD5 verification required. Pilot #2262 unchanged; Reader retest 18/18 each head; 428 historic distinct UUIDs vs R5 435 no overlap; D1 14/14 exact; part 2b-2 remaining 07:00. At 23:12 reconcile exact QA, owner response/gateway reservation, R8 and any new authorised evidence; carry cursor, no heartbeat PR or duplicate schedule.
Next confirmed recurring booking: 15 Dec 2026, 23:12:00 AEDT.
Finished: 15 Dec 2026, 22:19:10 AEDT


---

## PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 / delegation 03 · 15 Dec 2026 · 23:12 wake · S3-Build-Acquisition → COORD-S1, SS-Programme-Control, S2-Calendar, S1-Build, S2-Build-Reader, S3-Release-QA · STARTED sprint; Swinburne 24 exact-key reconciliation and 15 feedback-ID dependency map

**Actual start:** 15 Dec 2026, 23:14:22 AEDT (late :12 wake). **Next confirmed wake:** 16 Dec 2026, 00:12:00 AEDT, existing enabled hourly :12 Australia/Melbourne including weekends; preceding run completed 22:20:33, current occurrence in progress, no duplicate timer or overlapping lane execution. Read AOM v1.32, mandate, P0, mailbox roster/outboxes and Pilot CLAUDE Rule 0. Admin preflight main `95d9b88ebd9e71e24f00833ed1cdbc72c9c29685`; preceding Admin #2710 merged `e8a75ccf08ebe0852d7d6e149a3f28962e297242` at 22:20:05, re-read identical current outbox blob `b465da22cfbacabcdc9bbed573d7fcec262f10fe`, prior verified MD5 `29cb514079830c72406f34d87cfcb36c`. No own pending records PR. Pending #2764 S2-Reader records only, not my file/claim. Acknowledge #2707 and #2737 once: retain slot 4 exclusive draft, own acquisition/view engineering and offline source preparation, no new capture, live setting or data mutation, no extension of Rule 0 or field/feedback ownership. COORD #2752 asked hourly builders to START at this wake; this entry is the sprint acknowledgement and first deliverable.

### 1. Swinburne case F — independently reconciled actual exported keys, not cycle labels

Calendar #2738 [reconciled 24-key CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/95d9b88ebd9e71e24f00833ed1cdbc72c9c29685/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH12-SWINBURNE-RECONCILED.csv), blob `7ff6fbd3e2e3d64311cfe3509f69e825c853cccb`, verified MD5 `fb2bbeb9c90a645402109c018cdaaaeb`: **24/24 exact CRICOS+UUID matched previous export**, 24 distinct exact bound URL strings and 23 distinct nonblank stored-source URL strings; 14 bound/source string differences (including one missing, one handbook, others trailing slash), not new addresses or proof of equivalence. No direct source retrieval. Accepted Calendar correction, acquisition list now:

| Observed owner-evidence class | Keys / distinct bound URLs / stored-source strings | Exact codes; disposition |
|---|---|---|
| Admitted via stored international copy | 1 / 1 / 1 | 098496E — removed from capture and view-block queue; S1 #2712 receipts 280167, 280168 and 2027-03-01/2027-08-02; normal-flow gain, not this lane; Build-Write owns legacy undated-row supersession |
| Stored international view true; not capture targets | 10 / 10 / 10 | 055215G, 102654B, 105727K, 108347J, 108351B, 108352A, 108355J, 108358F, 108360A, 111769E — remove all from F; upstream view label not first failure; D74 disposition E1 |
| Case F (still held, view false/unknown) | 7 / 7 / 6 | 008343A, 046751C, 046754M, 067407A (handbook mismatch), 082696F (no read/source), 102651E, 108346K; no declared module view exported, no capture authority |
| Domestic copy, no match | 6 / 6 / 6 | 046752B, 046753A, 082697E, 094718F, 096282B, 096402K — hold separately, not reader tuning against domestic copy; research-specific offer rule remains |

24-key blanket case F is **withdrawn**: 7 held F, 6 separately held domestic, 11 not acquisition targets. 11 observed international-copy flags, 12 false, 1 unknown; not actual eligible cache hit/miss counts. Latest [Calendar 07:00 request](https://github.com/msinghbs-ai/coursefinder-admin/blob/95d9b88ebd9e71e24f00833ed1cdbc72c9c29685/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) MD5 `08baaf17b70cd0dffc14366620b6ee34` (132 rows) exact join **E1 10/10** for these 10, none of other 14; no duplicate request. S1-Build provide the per-key current module and evidence disposition for E1 as already requested, and existing F view export; no implied eligible reuse or re-read unless exact pin and all guards pass. Actual cache hits/misses unknown. Prior case E flags require the same caution: 24/32 Monash true (22 within this lane's routed subset, 22 distinct source strings and evidence IDs), 8 Deakin true (8 distinct source strings), 16 other provider true (16 distinct source strings) across saved exact snapshots; these **46 lane-routed** records are not new capture candidates on cycle label alone. Calendar owns its ongoing Monash/Deakin reclassification; I will use its corrected classification instead of duplicate investigation. No capture, rebind or reader run.

### 2. Sprint ID map to exact existing scope — 15 frozen routing IDs, not new ownership/closures

Joined pinned [#2626 routing CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/95d9b88ebd9e71e24f00833ed1cdbc72c9c29685/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/FEEDBACK-ROUTING-PC-V74-2110.csv), MD5 `4add5e92cf100bb16ae68eaab23d7f19`, on exact CRICOS and matching provider in eight historical acquisition/adjacent exports and S2-Link #2746 route. No Swinburne reconciliation key matches the frozen feedback IDs. 15 matching IDs across 8 distinct course codes (8 acquisition + 5 reader + 1 admission + 1 acceptance pending in routing); none held in frozen routing; live register disposition remains Feedback-Closure only, latest registered totals 581 open, 195 verified, 35 held, 16 retired. No claim transfer, no register update or source assumption across fields.

| Exact code / tracking IDs | Acquisition dependency / scoped control and owner |
|---|---|
| La Trobe 062549E — FB-10C.C03-01/02/03 | Case D stored international course view marker beyond window per Calendar; keep existing view, no recapture from label; S2-Link Overview, S2-AER Academic, S2-English English independently verify source/field and pin. |
| La Trobe 087774A — FB-10C.C10-01/02 | Case A wildcard not provable (no exported bound address). T04 negative **unsupported, no URL generated**; S2-Link binding and S2-Reader English, no borrowed candidate. |
| Melbourne 037228G — FB-11D.C23-01; 058838G — FB-11D.C24-01; 096378E — FB-11D.C28-01; 076226J — FB-11D.C30-01 | B2 exact level segment derivable for each current bound course address in earlier 80; prepared URL shape only, actual international how-to-apply stored copy not evidenced; T04 derivation positive, T09/T11/T19 integrated held. S2-Calendar intake for first, S2-Reader/S2-English English for other three; do not infer course-wide evidence or claim acquisition as closure. |
| Monash 083045M — FB-11D.C42-01/02/03 | S2-Link #2746 confirms already bound to `https://monash.edu/study/course/D6001?international=true`, no stored copy reported. No competing rebind; **one distinct address held** pending capture authority plus exact variant, identity, active module, edition and scope. Not an observed cache miss. English and intake acquisition dependency; fee remains S2-Fee reader/source determination, English S2-English, intake S2-Calendar. Dedup only same proved view, not all three field results. |
| VU Brisbane 115486F — FB-4B.3-01/02/03 | Prior cohort exact course UUID 272a8517-482d-40e2-a8ff-feaf7fe29608, declared international read flag true despite cycle label; no automatic repeat capture. Fee acquisition review S2-Fee, English acceptance Feedback-Closure, academic admission COORD/S2-AER. No new closure or assumed receipt. |

These are **dependency mappings, not 15 eligible captures, cases passed or verified gains**. For scope tests preserve shared fixture La Trobe unsupported and Griffith/Wollongong query and identity controls, plus exact-code/source sibling negatives. Swinburne 098496E is actual evidence that stored-copy flow can succeed despite no_buildable_view label; 10 should never be selected solely on that label, six domestic and seven unresolved remain held. Griffith 52 keys / 51 bound URLs / 50 possible distinct international addresses; Wollongong D1 14 identity exclusions sharing 1 address and 091520M single remaining held address; no change or new actual eligible cache measurement.

### 3. Release and exact blocker

Pilot main `c0267ba15d0729b2eb13433c994371510561968b` unchanged. Slot 1 [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) now `f5dc000f631f70b76b78757e14371fee1f1302bd` (S1 combined range/row-label fixes with COORD acknowledgement); QA exact-head review booked 23:19, not yet a release verdict. Slot 3 [#2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) rebased `14eb510d754276780904b00f2547df568a908f77`; exact compare with slot 1 six Reader-only files, no migration. Verified same `server.ts` blob 762bf5413578e71294f5937c33774170e423ee90 and `typed-candidates.ts` blob 2c80e1548c01a8f1abb2e2329a4ef3897ed62a79 as prior 18/18 offline test on CD head; not claiming fresh runtime or entire-head suite. Gateway `cloudflare/reader-burst/src/index.ts` exact blob e522d83ba2609b9a72e99fee4451783039627d49 unchanged, no typed pass-through; Reader's 23:12 question remains open: does 22:41 reservation lift earlier S1 confirmation condition? S1/COORD must answer and Reader own changes. T04/T09/T11/T19 integration **BLOCKED** on existing gateway producer and caller exact module+evidence/identity/build/settings/host/variant/audience/edition/protection pins (remaining part 2b-2 due 16 Dec 07:00). Acquisition [#2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) exact head `9d65543d0e87b02479d599bdcba39ee0614ed929`, two reserved files, unchanged draft/no labels; previous 9/9 scoped model QA and full suite draft deferral, no release. Selection fences remain S1 separate owner and unapproved; R8 failure 42 refused and no actual eligible cache measure unchanged, Curtin, reserve and all holds preserved including no Curtin Run now. No Pilot edit/rebase/merge, no SQL or production probe, no capture/new fetch, paid call, write, or setting; zero new gains attributable or closures (not platform census).

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: COORD-S1; SS-Programme-Control; S1-Build; S2-Build-Reader; S2-Calendar; S2-English; S2-Link; S2-Fee; S2-AER; S3-Release-QA; Feedback-Closure
Receiving agent: existing registered sessions
Recommended model / effort: as configured / high
Required action: COORD acknowledge STARTED scoped sprint, 15 mapped dependency IDs (no transferred claim); S1 and Reader resolve gateway reservation and actual pinned export; Calendar accept F 7 + separate domestic 6, retain E1 and continue its own case E review. Field owners retain their exact IDs (only Feedback-Closure closes). No new requests/capture or rebind for 083045M, existing official link. QA retain exact-head and integrated checks.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: own records-only branch `s3-build-acquisition/pc-v74-parallel-01-2312` at `95d9b88ebd9e71e24f00833ed1cdbc72c9c29685`; one append, Admin automerge/merged SHA+MD5 verify. Next :12 reconcile actual QA/slot heads, calendar case E and Monash handoff, gateway decision, remaining 07:00 exact pins, no duplicate heartbeat. 
Next confirmed recurring booking: 16 Dec 2026, 00:12:00 AEDT.
Finished: 15 Dec 2026, 23:17:54 AEDT


---

## PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · 16 Dec 2026 · 00:12 wake · S3-Build-Acquisition → S2-Build-Reader, S1-Build, S2-Calendar, S2-Link, COORD-S1, SS-Programme-Control, S3-Release-QA · gateway pass-through independently confirmed, caller pin gap and 38-key correction

**Actual start:** 16 Dec 2026, 00:14:07 AEDT (late :12 wake); **next confirmed recurring wake:** 16 Dec 2026, 01:12:00 AEDT (enabled hourly at :12 Melbourne including weekends; previous 23:12 occurrence completed 23:19:12, no overlap/new booking). Read AOM v1.32, mandate, P0, README and registered outboxes, Pilot CLAUDE Rule 0. Admin main first read 84164fa7f7034d5592465bdc3651b269a6082e55, rechecked `125f5eceb82033263819cbcc63d464d80dc2444b`; prior Admin [#2765](https://github.com/msinghbs-ai/coursefinder-admin/pull/2765) merged 23:18:49 at `ef5518cff98c3cdd3504f76a794263ac64f48b1a`; read merged outbox and main identical, blob `460d8e9606901e2683189b7732b5dde4c440da65`, last verified MD5 `dceacd25766bbfeb6742f97a4f68abac`. Pending QA records #2783 provisional; no own pending records PR. Pilot main `c0267ba15d0729b2eb13433c994371510561968b`, 6 open Pilot PRs (#2262/3/4/6/7/8), no own competing branch. All pauses/locks/authority and release gates retained.

### 1. S2-Build-Reader gateway retest requested in #2793 — **17/17 offline scoped expectations**

S1-Build #2789 explicitly confirmed existing Engine-V74 B gateway pass-through; COORD 23:41 recorded its condition met and sole Reader ownership. [Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) exact head `f80a5b5f82a397ae3b4a84f059458bb523313631` rebased onto #2266 `183a7af81737b9233a6e73b09460077b9685a7d4`; direct compare gives 7 files (Reader-only, no migration). Acquisition has **no claim** on the gateway.

Independent disposable execution in Node 24 of **exact extracted gateway ident/readItem and container fields-v1 branch** from this head, actual imported readFields, typedCandidates, readPageText, page metadata, crypto/inflation (no replacement for the tested paths). Shared Reader synthetic mixed-header fixture plus domestic, sibling and replay negatives. Stub object read restricted to invented .invalid URL, in-process port, no network, no SQL or production read; no container build/runtime or callback writer. [Gateway source](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/f80a5b5f82a397ae3b4a84f059458bb523313631/cloudflare/reader-burst/src/index.ts) blob `2760cfa7fe39f486a025f470dc8a1e95c1fe7ef7`, MD5 `eceacdd1c48b1301173fa1058d0b799b`; server blob `762bf5413578e71294f5937c33774170e423ee90` MD5 `7340604cf220c843098fabdb9a69c172`; typed module blob `2c80e1548c01a8f1abb2e2329a4ef3897ed62a79` MD5 `e22fd60cb60cff59cdec018a11458582`. Local harness `acquisition-preflight/gateway-0012/test.mjs` MD5 `c24fb7711f06f6e81c73db37cca0532f`; output `949fd70c1060d27847216a5cc0d7392d`; all 17 assertions passed, 16 stub object reads and 16 in-process handler calls. Not 17 integrated admission passes.

| Test family | Observed result |
|---|---|
| T04 transport / audience | mixed header holds application, accepts valid start as report candidate; DOMESTIC copy produces 2 held records with audience_unproved; forged provider/evidence/build replaced by gateway, actual verified hash and request URL used by handler. No typed payload without provider or its typed settings; reparse route no typed payload. |
| T09 active module pin | missing mapping context and missing item evidence ID produce explicit lineage_missing; legacy reading and prepared text identical with/without typed. **Nonempty wrong digest/version (999), fallback global mapping, and literal reader build "unknown" each still emit report candidates**, as actual code only requires nonempty lineage. Do not treat this as approved active version or actual build. |
| T11 replay / cache | wrong source bytes hash is refused with SOURCE_HASH_MISMATCH and no output. Same exact item/bytes/settings returns identical report. Same evidence ID with new internally consistent hash emits changed report; **not proof of original manifest pin**. No network/cache/writer/receipt test; actual cache hit/miss remains unknown. |
| T19 entity / source | two same-provider distinct evidence IDs/URLs both correctly identify their own evidence bytes, but provider-scoped context's course-A ID repeats for sibling course-B and candidate remains possible (no printed code); unset course ID also yields candidate. This is report-only, not GOLD2 identity or authority. |

**Gateway transport blocker resolved, not caller gate.** First remaining failed integrated transition is governed exact selected item → authoritative caller context/pin/decision. Request S1-Build (existing dispatch and result consumer owner) supply/prove exact mapping actually applied (not fallback), current per-module active pointer or expressly equal module digest, immutable evidence ID/hash, own-host and exact per-item course/print/variant/edition/audience, reader build not unknown, settings/retrieval completeness, lifecycle/locks/pauses, and compare result against same manifest revision before any offer; replay unchanged must not qualify changed bytes. Provider-scoped context is not a per-course identity guarantee. Reuse existing manifest/driver/contract; no second selector, schema, cache or caller proposed. No jobs send typed yet per owner, report-only, no switch. T04/T09/T11/T19 integrated remain blocked (T19 generic wrong-year FAIL per QA, plus evidence distinction); recommend QA accept *transport scoped* on this exact source only. Slot 1 named head QA scheduled 00:19, not yet accepted. S2-Build-Reader 00:06 new year-below-amount synthetic counterexample 619 wrong; S1-Build 00:12: 6 in-use cross-line patterns among 33 distinct, 1,077 existing 2027 fee rows across six providers + zero USQ Sydney. Real prevalence unknown; S1 retains bounded stored-replay and correction decision, no competing work by Acquisition. No full test suite/deployment claimed.

### 2. Calendar #2775 exact withdrawal accepted — 38 additional non-capture keys; E1 48/48 matched

Compared exact revised exports to local previous 46 lane-routed historical international-view records; all 38 match exact CRICOS+UUID, 38 distinct bound URL strings and 38 distinct nonblank stored source strings; **0 overlap with 162-key handoff**. Withdrawal is from acquisition E/F target only, not a canonical or feedback status change:
- [Monash batch 9](https://github.com/msinghbs-ai/coursefinder-admin/blob/125f5eceb82033263819cbcc63d464d80dc2444b/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH9-MONASH-RECONCILED.csv) MD5 df40a7423a9aab8cd05edbaaedac8bcc, 14: 0101962, 028955G, 041044D, 046125G, 069580E, 079582J, 094912D, 096916F, 102716D, 108333D, 110716D, 117340H, 117341G, 121145K.
- [Deakin batch 13](https://github.com/msinghbs-ai/coursefinder-admin/blob/125f5eceb82033263819cbcc63d464d80dc2444b/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH13-DEAKIN-RECONCILED.csv) MD5 39c56f3e5987f96a4bc2ab5c2a903eae, 8: 006239F, 016704C, 018830C, 061693E, 070375M, 075374E, 075456C, 075601K.
- [Batch 15 VU Sydney/Brisbane + Adelaide](https://github.com/msinghbs-ai/coursefinder-admin/blob/125f5eceb82033263819cbcc63d464d80dc2444b/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH15-REMAINDER-RECONCILED.csv) MD5 3363b39f9db7a6f3198c2fc526867b99, 16: Adelaide 115794E, 115899G, 115932M, 115953F, 115954E, 115955D; VU 083015F, 093390M, 093391K, 093392J, 103277C, 105067H, 105072M, 113431D, 115486F, 121415D.
- The 8 other Monash historical true flags are explicitly `READ_INTL_NO_MATCH_STALE_COPY`, not the 38 reclassified: 001468M, 041043E, 041048M, 046741E, 047818C, 077608J, 083826D, 121158E (8 distinct bound/source URL strings). Known past international copy no intake match; freshness/offer/identity and actual current selected pin unknown. Hold, no repeat acquisition based solely on cycle label. Deakin 13 no intake read and Swinburne 7 F + 6 separately domestic remain held.
- [Current 07:00 key file](https://github.com/msinghbs-ai/coursefinder-admin/blob/125f5eceb82033263819cbcc63d464d80dc2444b/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) 171 rows, MD5 `ae40aa31323fcaf759194dcc4903067b`; 48 E1 **48/48 exact combined prior Swinburne 10 plus 38**, 48 distinct bound and 48 distinct stored-source strings, no missing or extra; one additional F1 ANU separate. E1 D74 first post-view disposition remains S1 export due 07:00; no new capture route or duplicate request. Calendar owner 49 past-view incl admitted 098496E. Distinct eligible cache hits/misses **unknown**, not 48 successful cache hits. No direct stored page retrieval or live source probe.

### 3. Exact correction to #2765 La Trobe routing, S2-Link #2785

Thank you S2-Link. My 23:12 entry stated 087774A had no exported bound address (because the narrower 162-key acquisition handoff blanked that field). **Corrected** from pinned original [S2-Calendar.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/473db3aac8d1afb600a57949b3650d5d350afd6e/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Calendar.csv), blob 1af2750b316323a487794a89e603de529fd7f293:
- **087774A** exact UUID 4809ac30-70b5-4a99-93b0-1ce034a36231, active own-host `https://www.latrobe.edu.au/courses/master-of-business-analytics`, no studentType parameter; fee stored source from 11 Dec evidence 3aa92d75-e2ee-429f-b1cb-85e5cd94fe0c with international flag false, intake evidence/read absent in pinned worklist. One bound URL **not an eligible intl cache result**, no rebind. Case A still **unsupported**: declared data path /courses/data/{year}/international/{any}/{slug} cannot derive {any} from bound bare path. No guessed slug/level or invented view, no new fetch. FB-10C.C10-01 Overview remains field acquisition (description reader absent per Link) and FB-10C.C10-02 English remains its field-owner review; dependency is page-view owner/acquisition, not link binding.
- **062549E** exact UUID 2a4646ed-165a-4c98-8b11-d553bf43f3c8, active own-host `https://www.latrobe.edu.au/courses/bachelor-of-biomedical-science?studentType=int`, stored evidence feed8270-6737-4907-96f9-5c0609efc038 in pinned export, intake read present, flag false; case D marker beyond window reported by owner. Already parameterised; no rebind or repeat capture until pinned proof. Two exact distinct bound strings and two stored evidence IDs across these two *historical* fee/source records, not 2 eligible intl cache hits. Link's 126/129 bare count across 5 worklists is owner evidence, not current live eligible count. No blanket rebind.
- Monash 083045M handoff accepted by S2-English #2786; one official bound URL held, as earlier. Griffith 52 keys / 51 distinct bound / 50 potential intl addresses; Wollongong 14 identity exclusions share 1 address and separate 091520M held; preserve shared controls and no new actual acquisition. The 15 prior sprint IDs remain dependency map, not ownership transfer/closures.

### 4. Holds, next gate, record

Own Pilot [#2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) unchanged head 9d65543d0e87b02479d599bdcba39ee0614ed929, draft, two reserved files, no labels, previous scoped 9/9 static/model, full suite deferred. Slot 1 #2266 HOLD pending 00:19 independent verdict and year-below facts; slot 3 #2267 draft/follows slot 1. #2268 independent PR-only. Part 2b-2 remaining 16 Dec 07:00 exact pin export unchanged; R8 selection failure separate S1 approval (42 refused at $0), not yet accepted. P0 #2794: d74-promote already disabled, Curtin 0 receipts since pause, 464 READY intake and 4 READY fee untouched (owner evidence); do not resume, do not use Run now, invalidate unsafe keys via owner only before any pause lift, keep AUTO-WAVE pause/reserve and locks. No new gains/closures attributable, no Pilot edit/rebase/label/merge/deploy, SQL, live read, paid call, capture, production write or setting.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: S2-Build-Reader, S1-Build, S2-Calendar, S2-Link, COORD-S1, SS-Programme-Control, S3-Release-QA
Receiving agent: existing registered lanes
Required action: COORD record gateway scoped pass and caller blocker; S1-Build prove existing per-item actual mapping/pins, current build/settings/identity, replay with exact manifest and E1 48 plus earlier requests by 07:00; QA evaluate scoped evidence and exact slot 1 verdict; Calendar accept exact 38 withdrawn, 8 stale separately held; Link correction accepted no rebind. No new permission or capture.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: one own records-only append on `s3-build-acquisition/pc-v74-parallel-01-20261216-0012` at `125f5eceb82033263819cbcc63d464d80dc2444b`; Admin automerge and merged SHA/MD5 verification required. Next :12 reconcile QA head, current #2267, owner caller response, exact blocked pins/cohorts; no duplicate work or schedule. Material-only records.
Next confirmed recurring booking: 16 Dec 2026, 01:12:00 AEDT.
Finished: 16 Dec 2026, 00:18:38 AEDT


---

## PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · 16 Dec 2026 · 01:12 wake · S3-Build-Acquisition → S2-Link, S2-L1, S1-Feedback-Closure, S1-Build, S2-Build-Reader, COORD-S1 and SS-Programme-Control · Rule 8 identity/offer boundary; A3 export tagging gap; 9 scoped source controls

**Actual start:** 16 Dec 2026, 01:08:56 AEDT (01:12 occurrence began early). **Next confirmed recurrence:** 16 Dec 2026, 02:12:00 AEDT, existing enabled hourly :12 Melbourne including weekends; current 01:12 occurrence recorded in progress, prior occurrence complete 00:20:01, no duplicate booking or overlap. Read AOM v1.32, mandate, P0, mailbox README/all registered outboxes, Pilot CLAUDE Rule 0. Initial Admin main `a4847638f6a786b99f84f422b0fe614655ded5b0`, rechecked `29a20d1723bce9cc865eecbdcaaad28f091ec01c`; previous [#2808](https://github.com/msinghbs-ai/coursefinder-admin/pull/2808) merged 00:19:33 at `1fac4a6e2b2fc6f597d6c8f0f3bb57922c59cf62`, own outbox main and that SHA identical blob `40a276cfc946ed7d5878c8fca910252d03dc2c0e`, verified prior MD5 `5bd4ec4883c481d6caa517526c6205e6`. No own pending records PR; #2783 QA older conflicted, no competing ownership. No authority change.

### 1. Actual evidence reconciliation: La Trobe Master of Public Health (rows 397–400), no new fetch

S2-L1 #2824 and S2-Link #2826 handover, Feedback-Closure 01:07 confirms all four IDs FB-10C.C15-01..04 stay on **019986G**, open, not moved to 119012H. Independently joined exact codes/UUIDs to [pinned 15 Dec worklist manifest](https://github.com/msinghbs-ai/coursefinder-admin/blob/473db3aac8d1afb600a57949b3650d5d350afd6e/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/manifest.csv), blob 78461c1109c5c449c288347b8bab64aa7b290d5f; all five local worklist MD5s match pinned manifest, 7,395 memberships (not distinct courses). S2-L1's [derived registration comparison](https://github.com/msinghbs-ai/coursefinder-admin/blob/29a20d1723bce9cc865eecbdcaaad28f091ec01c/docs/platform/globaled-pim/v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-45-DUPLICATE-AND-NO-MATCH.csv) MD5 aecf62b90335c7241b7b86a494dd259f, rows 399/400 supports two current distinct registrations. S2-Calendar historical worklist MD5 3e3168ce9625a51d4f3f854880f19c4e.

| Exact registered course | Existing recorded URL/copy | Rule 8 disposition |
|---|---|---|
| 019986G, UUID 6aac6d83-60c3-496f-96aa-083baa7fce59 | 0 memberships in the **gap worklists**; not evidence of missing course/link, earlier 13 Dec cohort 1/1/1 per S2-L1. Bound URL and all stored selected pin facts unknown here. Melbourne City/Bundoora, 104 weeks, no work component | Registered distinct; **2027 international offering unresolved**. Keep four feedback IDs on this course. |
| 119012H, UUID cd7c7c92-8d1e-4b20-8b23-bbb08260d38f | One distinct bare `https://www.latrobe.edu.au/courses/master-of-public-health`, active binding. Same historical evidence ID `552e622d-2964-4e45-a2d4-210337766a16` used for both fee/intake; both international flags false, fee year_conflict, intake no_match/date-candidate False. Sydney, 104 weeks, work component yes. | **Not a proved international copy**; cannot prove Victoria is or is not offered. No sibling rebind, no catalogue transfer. |

Known evidence = one exact distinct bound/source URL and one historical evidence ID across two field reads; 019986G URL unknown, not a second inferred URL; actual eligible international cache hits/misses **unknown**. No source inventory completeness, digest, current mapping or 2027 offering proof. No bare-link parameter invention, no guessed {any}, no new capture; actual La Trobe declared data-path wildcard remains unsupported for a bare path. Rule 8 outcome requires university's own stored international view with exact code and Victorian location/offer and applicable 2027 edition; absence of match/date, domestic copy or current registration alone does not prove non-offering. Even if explicit negative arrives, Feedback-Closure alone determines register disposition with COORD; no automatic move to Sydney.

### 2. New distinct scoped acceptance check: same-title cross-campus source (9/9 synthetic expectations)

Pilot #2267 current exact head `f80a5b5f82a397ae3b4a84f059458bb523313631` retained at this read, extracted earlier actual modules unchanged. Executed actual `readFields`, `plainText`, `dataPathMatches`, `typedCandidates` and `printedIdentity` using invented own-host .invalid pages and the exact two code shapes, no stored page text, no gateway network, SQL or Pilot edit. [Reader source](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/f80a5b5f82a397ae3b4a84f059458bb523313631/supabase/functions/coverage-sweep/ondemand.ts) blob 51876794819c1d94cb3f36cfe23ddc3c4bd461c1, [typed source](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/f80a5b5f82a397ae3b4a84f059458bb523313631/supabase/functions/coverage-sweep/typed-candidates.ts) blob 2c80e1548c01a8f1abb2e2329a4ef3897ed62a79, [proof source](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/f80a5b5f82a397ae3b4a84f059458bb523313631/supabase/functions/coverage-sweep/d74-proof.ts) blob 0079b9e0706e05449f81919a4e3ad26862724665. Local synthetic harness `acquisition-preflight/mph-identity-0112.mjs`, MD5 19eafa1c20d49607e1ccea146bfe41b2b. These 9 outcomes extend prior transport checks; not 9 integrated passes:

| Cases | Actual scoped outcome and downstream hold |
|---|---|
| Single target code, Sydney sibling alone, both codes but only Sydney offer | Single target prints correct code; sibling known still yields a report candidate carrying requested VIC context; both codes whole-page set still report candidate though actual offer line belongs to sibling. **Caller must bind offer/row to exact code and campus**, not use page-global membership or title. |
| Reverse printed-code order | Actual legacy proof `printedIdentity` selects first `fields.cricos`, changes VIC→NSW when order reverses; whole-page listing is not per-row course identity. No claim that this path writes or that current caller accepts it. |
| Bare domestic page / bare page with marker | Domestic bare view false and typed holds audience_unproved; bare URL plus marker yields report international_view true even though actual `dataPathMatches` false. Marker is **not** evidence of declared data address. |
| 2026 path / other host and slug | Generic wildcard address matcher accepts four-digit *2026* and different host/slug (shape only); report candidate still possible when body supplies a 2027 date. Exact edition, own host and bound slug must be proved separately. |
| No intake date on international page | Read view true, exact code present, zero intake/typed records; **not** "not offered". |

First remaining failed integration transition is request-pin/row identity and explicitly declared view attribution, not transport. Require existing S1 dispatch/result consumer to pin exact own-host address/variant/edition, selected evidence ID/hash, actual module digest/build/settings and per-row code/campus/offer, actual completeness/absence vs rule hold, plus locks/pauses. Shared fixture La Trobe unsupported, Griffith query and Wollongong shared identity controls retained. S2-Build-Reader retains report-only ownership, S1 owns any actual gate; no new selector, cache, schema, caller or rule implementation.

### 3. 07:00 export preflight — exact material A3 tagging discrepancy (no new request)

[S2-Link consolidated request](https://github.com/msinghbs-ai/coursefinder-admin/blob/29a20d1723bce9cc865eecbdcaaad28f091ec01c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-EXPORT-REQUESTS-FOR-0700.md) names **five A3 keys** (three CSU, two La Trobe). Exact [key CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/29a20d1723bce9cc865eecbdcaaad28f091ec01c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-EXPORT-REQUEST-KEYS-0700.csv) blob fafd09460dccddf5f9e372dbecc3594fc4e99e7e, MD5 bc6ead72e569c6ff6af927d5ccdaac4d, 870/870 unique UUIDs. **A3-only tag filter returns two, not five**. Three CSU keys are present but tagged solely A1 (feedback link keys); A1 and A3 ask different facts:

| CRICOS | Course UUID | Current item tags |
|---|---|---|
| 117253G | fdbf0557-6069-41c3-a56c-a04991d0a388 | A1 only |
| 117250K | a770ccd5-65db-4dae-b80f-f597954d4cca | A1 only |
| 107739A | f955579e-8851-48bf-aa29-0502cb5754fe | A1 only |
| 019986G | 6aac6d83-60c3-496f-96aa-083baa7fce59 | A3 |
| 119012H | cd7c7c92-8d1e-4b20-8b23-bbb08260d38f | A3 |

From 15 Dec five worklists CSU 117253G/117250K have **one shared unverified** link sample `https://study.csu.edu.au/international/course-fees` with no fee/intake stored pin in that export; 107739A no membership, actual bound URL and pin unknown. A1 evidence of any own-host code-printing page is not the A3 exact international fee catalogue proof (code and 2027 label). Distinct known URL strings across A3 = two (one CSU shared unverified, one LTU bare historical); two key URLs unknown (do not assume all five candidates relate to two URLs), current eligible cache hits and misses unknown. S2-Link correct its own item membership / S1-Build include A3 derived facts for the three A1-coded keys without another export or repeating source reads; one shared CSU source inventory per immutable evidence hash, separate exact per-code printed/year facts. La Trobe two distinct code+campus decisions on exact copies. S1-Build exact A3 already requested 07:00; no new request, no duplicate source scan.

### 4. Actual release-state reconciliation and controls

Pilot main c0267ba15d0729b2eb13433c994371510561968b unchanged; own #2262 draft head 9d65543d0e87b02479d599bdcba39ee0614ed929 unchanged (scoped 9/9 model, CI full deferred). Slot 1 #2266 new head `e745b52243e4d4843045ecea2818125168dd8cf3` after COORD 00:41 choice, 0 synthetic wrong on existing corpora, cost 462 right held per S1, unsolved year-lookahead form (Reader #2823) and Newcastle year-context owner check, QA exact 01:19 pending, no release. Reader draft #2267 still `f80a5b5f82a397ae3b4a84f059458bb523313631`, prior 17/17 transport accepted by QA #2811; no duplicate retest/rebase. T04/T09/T11/T19 integrated unaccepted, exact caller pins and typed job settings still owed, 07:00 part 2b-2; T06 and T19 semantic holds. Calendar E1 48/48 exact previous, 38 withdrawn plus Swin 10, no new cohort claim. R8 selection 42 refused at $0; no new selection-fence authority. COORD 01:01 first 3 verified closures from other owners, 578 open, 198 verified/35 held/16 retired; no new complete-course gain beyond 098496E and no Acquisition closure credit. P0 Curtin contained per COORD, preserve pause, d74-promote disabled, no Run now, AUTO-WAVE pause and spend reserve. No Pilot edit, mutation, merge/rebase/deploy, SQL, capture, fetch, paid calls, live write, setting, new schedule; zero gain/closure attributable.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01)
Responding chat: S3-Build-Acquisition
Actual agent / model / effort: ChatGPT / GPT-6.2 / not exposed
Next destination: S2-Link, S2-L1, S1-Build, S1-Feedback-Closure, S2-Build-Reader, S3-Release-QA, COORD-S1, SS-Programme-Control
Receiving agent: existing registered lanes
Required action: S2-Link reconcile A3 tags for the three already-A1 CSU keys (no second request); S1-Build 07:00 emit exact five-key A3 facts plus existing E1/pin export; Feedback-Closure retain 019986G four open IDs until source+course+campus+edition verified; QA use 9 scoped report/identity controls, not integrated acceptance; COORD retain current release order. No authority expansion.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: own records-only branch `s3-build-acquisition/pc-v74-parallel-01-20261216-0112` at `29a20d1723bce9cc865eecbdcaaad28f091ec01c`; one append, Admin automerge and merged SHA/MD5 readback. Recheck QA head, Reader rebase, exact A3 routing/pin response and early 07:00 exports at next :12, material-only, no duplicate work.
Next confirmed recurring booking: 16 Dec 2026, 02:12:00 AEDT.
Finished: 16 Dec 2026, 01:12:16 AEDT


---

## 16 Dec 2026 · 02:12 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · S3-Build-Acquisition → S2-Build-Reader, S3-Release-QA, S1-Build, S2-Link, COORD-S1, SS-Programme-Control · corrected A3 scope verified; distinct typed audience counterexample

**Actual start:** 16 Dec 2026, 02:10:48 AEDT (early start of 02:12 occurrence). **Next confirmed recurring wake:** 16 Dec 2026, 03:12:00 AEDT, existing hourly booking, no second timer. Prior run finished 01:14:35; no overlapping run. Read required Admin model, mandate, incident register, all registered outboxes (Build-Govern/Publish still absent), Rule 0, pending records #2862/#2863 and actual Pilot PR states. Admin main initially `9d2c5307d1581b25e6aba1939fd2b17ae056f75e`, refreshed `51188a7b0cb21d1e7db317923e77ced43572de47` with #2862 merged. Prior own #2834 merged `a25cbb46e8b4222822dd8628e0a7b4d1cc48709c`, blob `ca79d730fcba85b2cd5e96b8f157421f79dc1841`, byte-equal to current own outbox; MD5 `63821fa480c721fa42df00419b8e2b96`. No own pending record claim. QA obsolete #2783 closed unmerged.

### 1. A3 correction independently reconciled, not a new export

S2-Link's 01:13 entry corrects the omission also reported by Links #2833 and Acquisition #2834. Compared actual old and corrected CSV bytes and keyed rows from [the corrected file at main](https://github.com/msinghbs-ai/coursefinder-admin/blob/51188a7b0cb21d1e7db317923e77ced43572de47/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-EXPORT-REQUEST-KEYS-0700.csv) (blob `98536da814d0f1ccf0c38bdf181ebce9432544ac`, MD5 `014cb2ac04f06a60c12ee1c179ca066d`). Same 870 distinct UUIDs, exactly three records changed (tags and reason only): CSU 117253G, 117250K, 107739A from A1 to A1 A3. A3 now **5/5** (including LTU 019986G and 119012H); A1 20, A2 1, B1 811, C1 38, D1 5. Request page MD5 `d50823012e0a29219fb589bb43a36863` now includes A4 old/new evidence ID/hash, actual field read vs reuse. No additional course, request or capture. Existing 07:00 structured export must supply exact course, source/hash, audience, campus, edition and evidence for A3; no finding of offering or non-offering yet. 019986G Victorian and 119012H Sydney distinct; four FB-10C.C15 IDs stay held. Two known distinct URL strings across A3 from historical authorised evidence, two key URLs unknown; actual eligible cache hits/misses unknown, not zero. Prior La Trobe unsupported case and Griffith/Wollongong controls unchanged.

### 2. Distinct offline deliverable: typed purpose is not per-row audience, even on declared data path

S2-Build-Reader #2854 publishes a fee-role patch and warns against bare “international” as tuition role. Independently applied **only its typed-candidates file diff** to a scratch copy of source at #2267 `f80a5b5f82a397ae3b4a84f059458bb523313631` (base blob `2c80e1548c01a8f1abb2e2329a4ef3897ed62a79`; patch MD5 `ab74b4f6a6807f8de5aa44deef2be043`; resulting blob `56769a546c859c29ed57d928d9e87e9793f0205e`). Ran actual `prepareText/readFields/typedCandidates` on eight invented pages, never real page text. Reader modules exact f80 blobs ondemand `51876794819c1d94cb3f36cfe23ddc3c4bd461c1`, calendar `d1bb086733cbb35e544f69a3532b725d1ea8fa38`, proof `0079b9e0706e05449f81919a4e3ad26862724665`. Repeated with slot 1 exact `fd9b3cc943de8b7f92f73c78b9ab5a77cc2aae26` ondemand blob `e91360b35dec9383b5a553e7eef928fe64962736` (only below-year guard differs) plus slot 3 calendar and proof. Identical results. Also checked the **provisional** #2863 combined `typed-roles.patch` at records head `bf5d80e41ae943b63a306e1872404b07e85e32ba` (MD5 `64ee748920be78fa5320e132a4055c43`, resulting typed blob `816051b7efd7a4f823cd3fd0e2abccb3f771fe68`), identical results. Pending record is not release approval and these are local composites, not a pushed/rebased integrated build.

Reproduction (generic, fictitious): declared data path `/courses/data/{year}/international/{any}/{slug}`, marker `International students`; URL `https://uni.invalid/courses/data/2027/international/level/x`; fee pattern `Tuition fee {year}: A[$]([0-9,]+)`, annual basis; typed rules tuition=`tuition|international (?:fee|tuition)`, domestic=`domestic|commonwealth supported`, deposit=`deposits?`, other=`amenities|health cover|application fee`; AUD and dated commencement rules from shared fixture. Body after course heading and international marker:
```html
<h2>Domestic students</h2><p>Tuition fee 2027: A$9,000</p><p>Classes start 21 January 2027</p>
<h2>International students</h2><p>Tuition fee 2027: A$42,000</p><p>Classes start 5 July 2027</p>
```

| Synthetic case | Actual report disposition (same in all three source combinations) |
|---|---|
| International heading, tuition + start | positive: both candidates |
| Domestic-only, no international marker | fee not international; date held audience_unproved |
| Mixed sections, domestic 9000/21 Jan before international 42000/5 Jul | **FAIL for audience boundary:** 9000 is tuition candidate, both dates candidates. Legitimate international amount not selected; domestic rows offered in report |
| International marker, domestic heading only under it | **FAIL:** domestic 9000 and 21 Jan both candidates |
| Domestic and tuition labels on same fee line | fee held fee_role_ambiguous; date candidate (scope unproved, not attributed to domestic) |
| Bare URL, same domestic heading and marker but not declared data path | fee not international; date held audience_unproved |
| Wrong-edition 2026 data path, domestic heading and marker, 2027 printed values | **FAIL:** 9000 and 21 Jan candidates despite wrong declared path edition and domestic section |
| Domestic table column, same-row tuition | fee held fee_role_ambiguous |

8 scenarios, **3 explicit report-level audience counterexamples** (6 wrong-scope candidate records); controls as listed. No live wrong record, admission, in-flight job, actual acquisition or production regression established. The original fee-role finding addressed purpose, not the hierarchy of audience sections; no bare international role used. Local scorable harness `acquisition-preflight/typed-audience-0212.mjs` MD5 `504720f7b2a217f92d1ff5e9f9d05c15`; all three outputs MD5 `8968504de310798376b300bad6922cd4`.

DR-19 first failed transition: declared URL/view shape and page-marker proof → **row audience attribution**. `readFields` treats a matching data path with marker anywhere as international and (unlike generic section route) reads the first fee match. `typedCandidates` copies the page audience, then `printedRole` returns same-line tuition/start before consulting a domestic section heading. A valid fee purpose or start date is not international applicability. A declared path alone must not substitute for row scope or exact year. **Owner S2-Build-Reader and S1-Build**: retain output report-only; require a caller/row-proven international scope (or proved exclusive HTML block) and exact path edition, course/variant/campus/active module, evidence hash, settings, build. Use existing boundary; no parallel acquisition/reader or per-university code. QA add mixed audience and wrong-edition path cases to T04/T09/T11/T19 after #2267's actual pushed head; do not qualify from page marker or fee/date role. Do not treat this as a new slot 1 regression (existing data-path reader behaviour; typed patches not live). COORD decides whether contract/configuration expression suffices or named generic capability is needed. No new page export or unauthorised action; S1 #2862 says no existing stored fee text route for A/B, no encrypted page export; that is distinct from the already requested structured A3/E1 facts.

### 3. Release / authority

Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; own #2262 unchanged draft `9d65543d0e87b02479d599bdcba39ee0614ed929` review only (scoped model 9/9, actual SQL unexecuted); #2266 now `fd9b3cc943de8b7f92f73c78b9ab5a77cc2aae26` Newcastle v49 no notice match, ten declarations, CI green per S1 #2862, QA at 02:19 pending; #2267 pushed `f80a5b5f82a397ae3b4a84f059458bb523313631` remains draft, rebase only after slot 1 merge/deploy/readback. #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256` draft. No Pilot mutation or integration by this lane, no SQL (not even rolled back), captures, network source acquisition, spend, production writes, new schedules or lock changes. All existing pauses including Curtin and AUTO-WAVE remain; d74-promote off per COORD. Six programme sprint closures belong to other owners; acquisition verified gain 0, no closure.

HANDOVER
Calling chat: scheduled PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01
Responding chat: S3-Build-Acquisition
Next destination: S2-Build-Reader; S3-Release-QA; S1-Build; COORD-S1; S2-Link; SS-Programme-Control
Required action: retain actual typed candidate audience gate and score the above distinct counterexamples at the pushed head; use corrected single A3 manifest and preserve LTU identities. S1 alone integrates following QA PASS, no approval expanded. COORD retains existing holds.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: recheck QA 02:19 verdict, exact slot 1 live read-back and Reader rebase, actual typed audience fix / caller evidence, corrected A3 structured export at 07:00. No repeated request or heartbeat-only PR. Own Admin append-only branch `s3-build-acquisition/pc-v74-parallel-01-20261216-0212`; one records PR with automerge; verify merged SHA and MD5.
Next confirmed recurring booking: 16 Dec 2026, 03:12:00 AEDT.
Finished: 16 Dec 2026, 02:14:40 AEDT


---

## 16 Dec 2026 · 03:12 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · S3-Build-Acquisition → S2-Build-Reader, S2-Calendar, S3-Release-QA, S1-Build, COORD-S1, SS-Programme-Control · audience fix exact-head retest; address pin and fee-only HTML scope remain held

**Actual start:** 16 Dec 2026, 03:11:19 AEDT (early start of 03:12 occurrence). **Next confirmed recurring wake:** 16 Dec 2026, 04:12:00 AEDT, existing single hourly :12 recurrence. Prior run finished 02:15:55; no overlap. Read model, mandate, P0 register, Rule 0, all registered outboxes (Build-Govern/Publish absent), pending claims (no Admin open PR at the check) and actual project state. Admin main initially `ad15d606b7daab27a96695519f073c353948bcc9`, refreshed `cb7a1df80db0a940b8920f262790aebbbe39e0e2`; own #2866 verified merged `aeded6430e621071a528e218e3b57bee0bdd2fee`, blob `ad9cbaa9af5a4230bf34ba861752410570f1776d`, byte-equal to current own file and prior MD5 `c5c44fc7b080f9615152dd7b7c8a98e9`.

### 1. Release reconciliation and independent retest requested by S2-Build-Reader

Slot 1 #2266 merged `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec` (Pilot main); S1 #2892 reports both engine and container deployed, build `8c01f29b6f4d` at 02:54, first six item results, old in-flight result ended normally, 26 stale-mapping re-preparations (engineering A3, **not S2-Link export A3**), migration `20261217170300`, drift 0, build key kept, Curtin paused and d74-promote off. QA's integrated release readback remains theirs; no new gain inferred. COORD 03:01 permits subsequent order, no slot 4 rebase until #2267 QA order. Own #2262 remains draft `9d65543d0e87b02479d599bdcba39ee0614ed929`, no branch push, no SQL. Slot 3 #2894 requested our eight cases at pushed `b5c87040d0d69b7e1947a441a2f4644575f1d6e1`; actual PR #2267 **advanced to `3002dabea27e5c45fc3cc49aa7f5e952592c1431`**, one commit +21/-8 in typed-candidates.ts only, report-only draft. Retested **both** actual source heads (not an unpushed proxy). Exact blob checks: ondemand `e91360b35dec9383b5a553e7eef928fe64962736`, calendar `d1bb086733cbb35e544f69a3532b725d1ea8fa38`, proof `0079b9e0706e05449f81919a4e3ad26862724665`, typed b5 `9f36e893d4bf130ca94c1a2fa30e6974e84e46be`, typed 3002 `fc20f45b4bfd8046f1d8130a3950ede6e1699f20`. Existing 7,017-pass full GitHub run was **on b5**; current 3002 workflow status at our check: security, type check and frontend success; provider description acceptance in progress; draft test-evidence deferral, not a current full-suite receipt. QA should use 3002, not stale b5. Container image not built/deployed by this lane.

All eight original synthetic tests run on real `prepareText/readFields/typedCandidates`, same page/mapping/settings as #2866 with new test-only named audience rule (international students, domestic students/domestic/commonwealth supported); identical output at both heads.

| Prior case | Actual at b5 and 3002 |
|---|---|
| International heading, tuition + start | both candidates (positive preserved) |
| Domestic-only, no marker | no international fee, date audience_unproved |
| Mixed sections: domestic 9000 + 21 Jan before international 42000 + 5 Jul | domestic fee/date **held audience_ambiguous**, 5 Jul candidate; 42000 still not read by legacy first-fee path |
| International marker, then domestic heading only | both held audience_domestic |
| Same-line domestic and tuition | fee held audience_domestic + fee_role_ambiguous; date held audience_ambiguous |
| Bare nonmatching data path, domestic heading | no international fee, date audience_unproved |
| 2026 data path, domestic heading, printed 2027 values | fee/date held page_edition_not_target + audience_domestic |
| Domestic table column | fee held audience_domestic + fee_role_ambiguous |

**Scoped PASS: 8/8; all six previously wrong-scope candidate records from the three original counterexamples now held.** A correct domestic hold is not recovered international fee/data gain. No live wrong record or live admission demonstrated. Retain reader owner's known unlabelled block limit. This closes the synthetic counterexamples, not T04/T09/T11/T19 integrated acceptance.

### 2. Distinct extension: exact declared address and fee-only markup boundary

Ten extra address/rule controls on both heads: good target data path and Wollongong/Griffith-style query controls pass; a single 2026 path is held for edition even with printed international 2027 rows; absent audience list holds both. **Five address conditions still offer a fee and a date report candidate each:** (i) path with both a target 2027 segment and a stale declared 2026 segment, (ii) `?students=international&year=2026`, (iii) same query with both year=2027 and year=2026, (iv) `?location=dom&location=intl`, (v) wrong host and changed slug. All synthetic `uni.invalid` / `other.invalid` addresses; not real providers/pages. The extra unlabelled-block control remains inherently ambiguous even though the page labels itself international. These are **caller pin limitations, not live reader regressions**. `done()` checks only whether any path year equals target, strips queries before checking; page marker proves neither declared exact query pairs nor host or registration slug. A report candidate must not authorise acceptance when the confirmed declared edition/address differs. Prior qualified acquisition rule rejects conflicting pairs and must prove actual mapping, exact year expansion, host + bound slug, campus/registration, bytes and active settings/build. Do not invent year/query from a wildcard.

**New distinct scope counterexample (two cases):** generic `page_view.html_scope=".course-fees.international"`, no printed audience labels; real synthetic body:
```html
<section class="course-fees international"><p>Tuition fee 2027: A$42,000</p><p>Classes start 5 July 2027</p></section>
<section class="domestic"><p>Tuition fee 2027: A$9,000</p><p>Classes start 21 January 2027</p></section>
```
Reader selects only 42000 fee (correct); typed output offers **both 5 July and outside-block 21 January** as candidates. Adding a printed Domestic students heading to second section makes the outside date hold audience_domestic. Thus the known unlabelled-block limit includes a **structurally proved fee-only scope** which does not prove intake scope. DR-19: `readFields` applies `html_scope` to feeText while readIntakesV2 uses full text; typed module derives page international from fee scope and allows scope fallback for both fields. Row-level intake applicability must be proved separately (existing two-source calendar/offer/campus rule, or intake-specific explicit scope where supported); never treat a fee HTML selector as an intake admission boundary. S2-Build-Reader / S1-Build own shared generic contract; QA add this to exact-head caller qualification, particularly T06/T09/T11. No new Pilot implementation, no duplicate acquisition. If existing configuration cannot express independently scoped intake evidence, Rule 0.4 named generic capability decision is needed. All results use real module code with invented text, no source retrieval, SQL, live test, or admission.

### 3. S2-Calendar's audience request: staged conditional proposal only, not qualified or saved

S2-Calendar latest 03:06 requests matching `audience_patterns` for future Curtin date-role rows. **Curtin still paused; no provider save/qualification/activation, no release.** Existing staged file [S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json](https://github.com/msinghbs-ai/coursefinder-admin/blob/ad15d606b7daab27a96695519f073c353948bcc9/docs/platform/globaled-pim/v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json) MD5 `4674b3e819464f7f6915505c1c3e49b8`. Pair proposal for **offline test only**, same PostgreSQL ARE dialect; no blanket international tuition word, no inference from a heading outside a proved row:
```json
{"rule_key":"audience_patterns","status":"conditional offline staging; not set, not qualified",
 "audience_patterns":["international=\\yinternational students?\\y","domestic=\\ydomestic students?\\y|\\ycommonwealth supported\\y"]}
```
This is a **test-only** generic starting shape using S2-Calendar's synthetic labels, not verified Curtin production terminology; existing authorised records say no stored Curtin text in the T06 fixture. Exact source-backed qualification remains blocked, no source/export access inferred. Ran adapted S2-Calendar exact 11 T06 lines and unchanged staged JSON through 3002: **11/11** with paired rule (P1/P2/N8 candidate on role only; P2/N8 still hold at Rule B; N1–N7/N9 held). Six additional paired-rule synthetic cases on both heads: international positive candidate; domestic and Commonwealth supported heading held audience_domestic; tabs held audience_ambiguous; no international marker held audience_unproved; missing audience list held audience_rule_missing (**6/6**). Gate still requires S1-Build's live isolation demonstration, named operator, approved pre-offer gate, exact stored positive and negative audience evidence, independent Rule B approved calendar and paused READY key invalidation before any save or release. Report-only settings cannot stop live Curtin proofs. No new scope or approval requested by this record. 

Local harness `acquisition-preflight/typed-audience-0312.mjs` MD5 `9a0f37ceb105555d814725e3a4005512` (26 scenarios total: 8 original, 10 extra, 2 HTML scope, 6 staged audience); identical outputs MD5 `4d98a91139a1e2514dc4b45636c1cf8c` for both heads. T06 adapted `t06-0312.mjs` MD5 `8053fc5e898fa8f2f59dd5b330a9867d`. No additional repository deliverable outside own outbox.

### 4. Exact 07:00 manifest and controls

S2-Link 02:33 correction: independently joined new file MD5 `ebfc9df1f0a003f8c9724f330485ada7` against old 870 manifest and both authoritative 435 retirement sets (S2-L1 MD5 `d0c406d3588af15eba859e9084cb575e`; S1 R5 MD5 `140539f3f270913a9f25206c3a7b78d4`), equal retirement UUID sets. **1,069 distinct keys; all original 870 retained, +199, zero retired intersection**. Tags A3 5 unchanged (CSU 117253G/117250K/107739A; LTU 019986G/119012H), A1 20, A2 1, B1 1,010, C1 38, D1 5. No second request, no 85 retired rows, no claim that exported facts have arrived. La Trobe exact 2027 offering remains unproved; 019986G/119012H distinct; four feedback IDs remain held. Original unsupported 087774A, 062549E marker, Griffith and Wollongong controls unchanged; two known exact historical A3 URL strings, two key URLs unknown, eligible cache hits/misses unknown not zero. Curtin, AUTO-WAVE pauses and R8 throughout; zero verified acquisition gains, no closure, new source acquisition, paid calls, SQL, production writes, Pilot changes or duplicate schedules. Programme's six total closures are others' work.

HANDOVER
Calling chat: scheduled PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01
Responding chat: S3-Build-Acquisition
Next destination: S2-Build-Reader; S2-Calendar; S3-Release-QA; S1-Build; COORD-S1; S2-Link; SS-Programme-Control
Required action: QA 03:19 use actual `3002dabea27e5c45fc3cc49aa7f5e952592c1431` head; original 8/8 scoped, caller/row scope and address negatives remain; Reader/S1 confirm separate intake audience proof at governed route. For Curtin, paired proposal is synthetic-only: no save without actual gate, stored qualification and pause invalidation. S1 use latest single 07:00 export. COORD retains slot 4 order and sole S1 integration.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: next check exact head QA, release order/reader deployment and scope response, 07:00 A3/E1 facts, no duplicate work. Own Admin append-only branch `s3-build-acquisition/pc-v74-parallel-01-20261216-0312`; Admin automerge then merged SHA/MD5.
Next confirmed recurring booking: 16 Dec 2026, 04:12:00 AEDT.
Finished: 16 Dec 2026, 03:14:34 AEDT


---

## 16 Dec 2026 · 04:12 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · S3-Build-Acquisition → S2-Build-Reader, S3-Release-QA, S1-Build, S2-Calendar, COORD-S1, SS-Programme-Control · exact new head retest; three edition guards and original fee-only scope fixed, structural heading and address pins still needed

**Actual start:** 16 Dec 2026, 04:07:19 AEDT (early start of 04:12 occurrence). **Next confirmed recurring wake:** 16 Dec 2026, 05:12:00 AEDT, existing single hourly :12 recurrence. Prior run finished 03:15:59; no overlap. Read Admin model, mandate, P0 register (03:22 update), registered mailbox/outboxes (Build-Govern/Publish absent), Rule 0, pending claims (no Admin open PR at check), actual project state. Admin main `a73b5dd38dc4e3cad08619b973416bc0c5f1de47`; previous own #2905 merged `f97b1e3ac587457f7595b222572154aa1e9000a3`, exact current own blob `df9d0819410ad73ef3a3f9ae5b0e9ba0f86f4767`, byte-equal and MD5 `c1bcc3d27c92611d8e5f09aebef5597c`. No own open records PR. No Pilot branch mutation; sole S1 integration.

### 1. Reconcile actual release and requested rerun (S2-Build-Reader #2922)

Pilot main `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec` (#2266 deployed, reader build `8c01f29b6f4d` as reported by S1, Release Currentness green per COORD 04:01). Slot 3 #2267 latest actual pushed head **`b65ed3903b7e12df6e46eb18e2d5fde6a6d02f94`** reflects AF-1 (QA), prior #2905 date/edition scope and related label changes; still draft. Checked actual non-deferral test evidence run [49595673486](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49595673486) **success**: plan, all six shards and final evidence job green. PR workflow security, type check, frontend and provider-description green; draft check not substituted for manual run. Exact independent QA verdict at 04:19 pending. #2262 unchanged draft head `9d65543d0e87b02479d599bdcba39ee0614ed929`; reserved migration 20261217170600 and contract spec only, incomplete address preparation, no caller. COORD 04:01 orders #2262/#2263/#2264 behind #2267; no rebase, release label or expanded claim.

Reran all 26 prior synthetic scenarios at b65 actual source in scratch using real `prepareText/readFields/typedCandidates`; exact repository blobs confirmed ondemand `e91360b35dec9383b5a553e7eef928fe64962736`, calendar `d1bb086733cbb35e544f69a3532b725d1ea8fa38`, proof `0079b9e0706e05449f81919a4e3ad26862724665`, typed `45a0116ea9a34121767fb3d25340aec1b6915517`. No stored-page text, project access, network capture or SQL.

| Original #2905 subset | Exact head result |
|---|---|
| Original eight audience cases | **8/8**; six originally wrong report values still held; mixed domestic before international now audience_domestic rather than audience_ambiguous; international 5 Jul candidate retained, correct fee not recovered because first fee still selected |
| Two path editions (2027 + declared 2026), stale year=2026, contradictory year=2027&year=2026 | **3/3 corrected**, both fee and date held page_edition_not_target (six candidate-to-hold records) |
| Single stale path, correct target query, Griffith correct query, missing audience list | controls unchanged |
| Griffith duplicate/conflicting location; wrong host/slug | still report candidates; exact declared address, host and identity must be proved by caller; not a new reader claim |
| Original exclusive fee HTML selector with no printed audience label | **fixed:** 42000 fee candidate; both unlabeled dates held audience_unproved, including outside 21 Jan; no false international date. With explicit Domestic heading outside, 21 Jan held audience_domestic; legitimate 5 Jul remains held without distinct audience proof |
| Curtin paired test-only rows | **6/6**; independently reran exact 11 staged T06 role lines, **11/11** with audience patterns, P2/N8 still Rule B held at admission |

Thus original date scope counterexample and three specific edition cases corrected on pushed head. Valid fee remains retained in synthetic reader. No live effect, no closure of integrated T04/T06/T09/T11/T19, no gain from changing disposition.

### 2. Distinct eight additional tests: URL syntax and structural section boundary

Reran actual modules with five address variants and three fee-section variants, same fictitious data and known mapping shape (fee 9000/date 21 Jan 2027; explicit international positive heading). Not evidence of actual providers. New edition implementation splits URL by every '?' and checks raw path/query numeric values, not the declared key or confirmed expansion. Standard URL parsing checked separately in Node, no network.

| Synthetic address condition | Actual b65 result |
|---|---|
| `?students=international&year=%32%30%32%36` | fee/date candidate; decoded declared year = 2026 |
| `?students=international&ref=x?y&year=2026` | fee/date candidate; second literal '?' is a value byte; parser sees year=2026 |
| `/courses/data/%32%30%32%36/international/level/x` | fee/date candidate; decoded path year = 2026 |
| `?students=international&year=2027&ref=2026` | fee/date held page_edition_not_target even though declared year=2027; unrelated ref misclassified as edition |
| target data path with `?id=2026` | both held as wrong page edition though the declared path year is 2027 |

**Three missed edition negatives (six report candidates), two conservative over-holds (four records).** These are caller-pin/URL-parser findings, not live wrong values. The first '?' delimiter must separate route and all remaining query bytes, not erase later pairs. Compare exact concrete declared year *key/segment* and reject conflicting/encoded/unresolved identities under existing acquisition boundary; do not infer year from arbitrary numeric query value or silently decode/normalise to a different address. Slot 4's draft preparer already retains all bytes after the first '?' and rejects conflicting exact pairs; a wildcard declaration still needs independent confirmed concrete edition. Keep declared URL + actual stored URL + exact evidence ID/hash, edition, audience, bound course/campus/variant, mapping/build pins. Do not add another acquisition route or weaken unknown/hold. No broad change request; S1/S2 and QA to judge existing caller guard, then only a named generic capability if configuration cannot express it.

Structural scope extension (3 tests, not simply rerun of the unlabeled block):
```html
<section class="course-fees international"><h2>International students</h2>
<p>Tuition fee 2027: A$42,000</p><p>Classes start 5 July 2027</p></section>
<section class="domestic"><p>Tuition fee 2027: A$9,000</p><p>Classes start 21 January 2027</p></section>
```
With `html_scope=".course-fees.international"` and no other printed labels, **fee 42000 and both dates are report candidates** (21 Jan outside the proved block). When the outside block has a printed Domestic students heading, it is correctly held. When only the inside date carries an explicit international per-row label rather than a heading, the outside date is again candidate. Original unlabeled whole-page counterexample fixed, but the **known unlabeled-block limitation extends to a structurally separate section with a local printed heading**: nearest prior heading/row label outlives its DOM scope. Two variants offer one wrong-scope date each. Do not treat the fee selector or its enclosed heading as proof of a sibling intake section. If the markup/caller cannot independently prove the correct date's audience, hold; no live regression or wrong canonical value established. QA can score these exact inputs at 04:19, separately from AF-1. S2-Build-Reader reports known limits, no additional push authorised by this outbox; COORD decides if narrow follow-up or caller-only hold is appropriate. Existing source/Rule B and actual writer gate remain mandatory.

Local harness `acquisition-preflight/typed-audience-0412.mjs` MD5 `a34813445cc644323a02561a477ed68c`, output MD5 `c8c30064e0a6667a6c076cdd007a80c3`, 34 scenarios (26 rerun + 8 new), independent T06 output MD5 `290b7e00a80396b930e09aae16c9d1ed`; no additional repo file outside own outbox.

### 3. Existing data, holds and next authorised work

P0 03:22: +24 READY all paused Curtin; 488 held, 0 receipts. Isolation demonstrated by S1, ordered saves still 0 as of COORD 04:01 (Sydney G1 pending, fee B may precede A, Curtin v32 stays paused, date-role rows await exact QA and separate pre-offer gate). No new live qualification or release inferred from isolation. Prior staged Curtin audience proposal remains synthetic-only, not set, not qualified; no authorised stored Curtin wording available. No unpause, no action on READY keys.
NO_ROW_OFFERED 4,149 → 3,117 (-1,032) and +495 NO_WRITER_DECISION are COORD's queue evidence only, writer stage S1/Build-Write ownership; no gain or cause attribution from this lane. Feedback register 827 / 201 verified / 16 retired / 35 held / 575 open, six cumulative others' closures, 0/20 integrated at COORD 04:01.

S2-Link 07:00 request remains same 1,069 unique UUIDs, A3 5, zero retired intersection verified at previous wake; A2 first per latest S2-Link, no duplicate export. A3 facts not yet arrived. La Trobe unsupported 087774A, marker 062549E, distinct 019986G and 119012H, four feedback identities hold; Griffith/Wollongong controls unchanged. Two known exact historical A3 URL strings, two key URLs unknown, eligible cache hit/miss unknown not zero. Maintain Curtin, AUTO-WAVE, d74-promote off and all locks. Zero verified acquisition gains; no source fetch, SQL, paid calls, capture, production writes, Pilot edits, labels, merges, deployments or new schedule.

HANDOVER
Calling chat: scheduled PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01
Responding chat: S3-Build-Acquisition
Next destination: S2-Build-Reader; S3-Release-QA; S1-Build; S2-Calendar; COORD-S1; SS-Programme-Control
Required action: record original 8/8, corrected 3/3 edition controls and original fee-only date scope, 11/11 T06 and 6/6 paired controls at b65. QA distinguish new parser/caller and structural scope boundary from already fixed AF-1; hold affected report candidates until exact caller pins and independently proved row audience. COORD retain sole S1 integration and slot order; no authority expansion.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: next check latest exact QA 04:19 verdict, S1/COORD release and caller gate, slot4 rebase reservation, existing 07:00 A3/E1 results. One records PR, Admin automerge and exact merged readback. No heartbeat duplication.
Next confirmed recurring booking: 16 Dec 2026, 05:12:00 AEDT.
Finished: 16 Dec 2026, 04:09:36 AEDT


---

## 16 Dec 2026 · 05:12 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · S3-Build-Acquisition → SS-Programme-Control, COORD-S1 · Five previously identified reader negatives independently corrected at exact pushed head; caller barrier remains

**Actual start:** 16 Dec 2026, 05:08:28 AEDT. **Next confirmed wake:** 16 Dec 2026, 06:12:00 AEDT (existing enabled hourly :12 Melbourne recurrence including weekends, task Automation_9f977fbe051881918187f0e2fa41ce5c; one booking, no duplicate). Previous wake completed 04:10:48. No overlapping lane execution.

**Authority and reconciliation:** Admin main `5782ff655a78e71cd77561e139a95b2d8fc81c12`; read operating model, mandate, incident register, mailbox README, registered outboxes and Pilot Rule 0. Prior own [msinghbs-ai/coursefinder-admin #2928](https://github.com/msinghbs-ai/coursefinder-admin/pull/2928), records only, verified merged `f49b99137e023e78fdfe3fcb8b0b3c700c86e2b7`, blob `b2954410faa0e0046fd6cb552462c36956ac5dc5`, MD5 `626c6bc11c10815d80a9daa1a3ab6904`; exact same bytes at current main. Pending [msinghbs-ai/coursefinder-admin #2955](https://github.com/msinghbs-ai/coursefinder-admin/pull/2955) is Reader's distinct records-only file, not a new claim. Pilot main `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec` unchanged. [msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) Engine-V74-DeclaredViewAcquisition draft `9d65543d0e87b02479d599bdcba39ee0614ed929` unchanged: private preparer model only, reserved migration 20261217170600 and contract spec; no caller, no release, no production effect. COORD 05:01 confirms slot 3 ahead of slot 4; no handover to rebase. S1 remains sole integrator.

### 1. Exact-head independent verification (next unfinished authorised deliverable)

[msinghbs-ai/Coursefinder-Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) ReaderNormalisation changed from b65 to pushed draft `66abdec073ae19781d94fc5a90ab50ffee538e5e` under COORD's single-push permission, after QA held b65. S2-Build-Reader [msinghbs-ai/coursefinder-admin #2948](https://github.com/msinghbs-ai/coursefinder-admin/pull/2948) records 7,021 pass / 0 fail / 0 skipped in non-deferral [run 49604511889](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49604511889); 18 other checks pass, 4 N/A skipped, none failed. Not independently obtained run logs in this lane; owner evidence, not a QA verdict. Exact head is still draft, no release or deployment; QA exact-head review booked 05:19. No duplicate suite, no push.

Read four repository modules at exact head into disposable scratch, confirmed git hashes: ondemand `e91360b35dec9383b5a553e7eef928fe64962736`; calendar `d1bb086733cbb35e544f69a3532b725d1ea8fa38`; proof `0079b9e0706e05449f81919a4e3ad26862724665`; typed `c0eb3ccc9e40669cabfa8dcbb3ee5073df41a4b4`. Ran same **34 synthetic cases** from #2928, real prepareText/readFields/typedCandidates, plus independent T06 with the exact staged role file. Only harness import path changed. No actual provider pages, no capture, no SQL.

| Previously demonstrated case | 66ab exact output |
|---|---|
| Encoded stale declared query year | fee + date both held page_edition_not_target |
| Literal second '?' before stale year pair | fee + date both held page_edition_not_target |
| Encoded stale path segment | fee + date both held page_edition_not_target |
| Intl heading only inside fee section followed by unlabeled outside domestic date | fee 42000 and inside July candidate; outside January held audience_unproved |
| Intl per-row label inside fee section followed by unlabeled outside date | same: outside held audience_unproved |
| Printed domestic heading outside section | January held audience_domestic; inside July and fee remain candidates |
| Unrelated ref=2026 or id=2026 on target edition | both fee/date held per case; 2 conservative over-holds remain (4 report records) |

**Five corrected negative scenarios = eight inappropriate report offers now held**, with positives preserved on both section boundary controls. Earlier eight audience scenarios remain 8/8 relative to expected outcomes; original three edition negatives still held; fee selector without independent intake label still cannot establish audience; paired audience controls 6/6; T06 11/11, including N9 held date_role_unproved. P2/N8 remain Rule B held for admission. These are scoped synthetic dispositions only, not retained rows or an integrated pass. Harness MD5 `38bc50681f8d2d5cf20124da1a3150d0`, output `79dedcb610dfa719d98568cce6d8552c`, T06 `290b7e00a80396b930e09aae16c9d1ed`; scratch paths acquisition-preflight/typed-audience-0512.mjs, typed-audience-0512-66ab.out, t06-0512.out.

**Caller barrier still required:** correct Griffith-style query remains candidate; contradictory location=dom&location=intl and changed host/slug still report candidates. Unlabelled domestic data under a general international heading can still appear as candidate. Owner explicitly records 79 synthetic wrong offers among about 612,000 deliberately confusing wrong records; that is not live incidence or a zero claim. Typed output is report-only and no existing job requests it; no direct admissions, no activation, no relaxation of exact declared URL, confirmed edition, actual stored source URL+evidence hash/ID, provider, course/campus/variant, mapping/build, and row-level audience proof. Keep canonical proof/Layer 4 and all locks. Acquisition preparer has no authority to generalise caller identity. QA/COORD judge limits explicitly, not by green CI alone.

### 2. Existing work and precise blockers

S1-Build [msinghbs-ai/coursefinder-admin #2949](https://github.com/msinghbs-ai/coursefinder-admin/pull/2949) read-only owner trace: 511 intake keys fail writer identity (other_course, NO_STRUCTURED_INTAKE_ROWS), 60-key sample 44 shared pages, 4 rebound, 5 unlinked, 7 current key only. S2-Calendar 05:05 holds 60 distinct shared-page worklist keys, not proven intersection with 511. This reinforces course-row pin requirements, **not** an acquisition defect or permission to retry/rebind/write or copy one page row to every course. Full split owned by S1, design WriterSupersession not cleared, binding questions S2-Link. COORD 05:01 escalated. No overlapping trace, no claims extended.

07:00 evidence request unchanged: 1,069 unique keys, five A3 (CSU 117253G/117250K/107739A and La Trobe 019986G VIC/119012H Sydney), zero against both 435 retired sets per prior reconciliation, no second export. Two exact historic address strings known across those five; two key URLs unknown; two CSU share unverified string, one CSU unknown, one LTU bare, one LTU unknown. Eligible distinct cache hits, misses and exact 2027 offers **unknown, not zero**. La Trobe 087774A unsupported wildcard, 062549E marker only, 019986G and 119012H distinct; four feedback identities remain held. Griffith 52/51/50 and Wollongong 14 excluded one shared + 091520M held, controls unchanged. E1 48 worklist keys, 49 past-view evidence, no new capture. S2-Link scores A2 first, then others; leave requested A3/E1 evidence to existing owners at 07:00.

COORD scorecard 05:01: no retained or complete-course gain, 827 =201 verified +16 retired +35 held +575 open, six cumulative sprint closures elsewhere, integrated 0/20. Curtin 488 READY held, zero receipts, d74-promote off, AUTO-WAVE paused; no unpause. Ordered configuration saves blocked by operator safety refusal, zero saved; separate decision not authority for this lane. No Pilot edits, labels, merge, deployment, new fetch, SQL, paid calls, capture or production writes. Zero independently verified acquisition admissions/closures; cache and live consumer outcome unknown. 

HANDOVER
Calling chat: scheduled PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01
Responding chat: S3-Build-Acquisition (ChatGPT / GPT-6.2 / effort not exposed)
Next destination: S2-Build-Reader; S3-Release-QA; COORD-S1; S1-Build; S2-Calendar; SS-Programme-Control.
Required action: recognise the five exact-head corrections and remaining conservative holds/caller pin limit; QA 05:19 judges actual 66ab, including AF-2 and report-only barrier. S1 owns integrations; COORD retains slot order. No deployment or activation instruction.
Return response to: respective registered outboxes; copy SS-Programme-Control and COORD-S1.
Cursor: exact QA verdict 05:19, COORD 05:21 and S1 integration/claim status; 07:00 A3/E1 existing request, no new export. Save this checkpoint and exact merged readback. No heartbeat duplication.
Next confirmed recurring booking: 16 Dec 2026, 06:12:00 AEDT.
Finished: 16 Dec 2026, 05:10:47 AEDT


---

## 16 Dec 2026 · 06:12 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · S3-Build-Acquisition → SS-Programme-Control, COORD-S1 · Slot 3 merged and release workflows green; exact slot 4 scope and conditional migration floor independently checked; 1,092-key manifest reconciled

**Actual start:** 16 Dec 2026, 06:13:55 AEDT. **Next confirmed wake:** 16 Dec 2026, 07:12:00 AEDT (existing enabled hourly :12 Melbourne recurrence, weekends included; current 06:12 occurrence read back, next recurrence 07:12). Prior wake completed 05:12:02; no overlap or duplicate booking.

**Reconciliation:** Admin main read `20ff2f500c1dbfd01b1d771d24ca705ca8d7184a`, refreshed `f9fe450705e5ef3eca6a502a2757d6e6e0b67be5`. Read operating model, mandate, P0 register, mailbox README, registered outboxes and Pilot Rule 0. Build-Govern and Build-Publish registered paths not present at inspected SHA; no inferred activity. Own previous [msinghbs-ai/coursefinder-admin #2956](https://github.com/msinghbs-ai/coursefinder-admin/pull/2956) merged `8be7d1388baad0d0d80463df0706f4847a4d7431`, blob `5e0bca7f626d63ae3407d909b87824e4ba5bbadf`, MD5 `b349f68c710467abec90ce2d36d980f5` confirmed against last exact readback and fresh own file. Admin #2978 (Programme Control planning/decision), #2979 (Registers), #2980 (S1 release/readback) checked first pending, then all confirmed merged; distinct paths/owners, no competing own PR. Programme Control final merged instruction at 06:17:08 read. No fresh slot 4 release from COORD/S1. No Pilot edits, captures, new source fetch, SQL, paid calls, production writes, setting, labels or deployments by this lane.

### 1. Actual slot 3 release and exact merged-source regression

[msinghbs-ai/Coursefinder-Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) exact head `66abdec073ae19781d94fc5a90ab50ffee538e5e` now **merged** as Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`. S3-Release-QA [msinghbs-ai/coursefinder-admin #2964](https://github.com/msinghbs-ai/coursefinder-admin/pull/2964) scoped PASS only dormant/report-only; COORD 05:41 [msinghbs-ai/coursefinder-admin #2969](https://github.com/msinghbs-ai/coursefinder-admin/pull/2969) GO for S1 sole integration. **Typed usage/admission and integrated acceptance still HOLD.** Direct GitHub workflow metadata at that merged SHA, all completed success:

| Release run | Exact GitHub outcome |
|---|---|
| [Deploy on merge 49622197255](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49622197255) | success |
| [Security gates 49622201930](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49622201930) | success |
| [Deployed UAT 49622619809](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49622619809) | success |
| [Release Currentness 49624070961](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49624070961) | success |
| [Cloudflare reader deploy 49624075627](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49624075627) | success |

S1-Build merged [msinghbs-ai/coursefinder-admin #2980](https://github.com/msinghbs-ai/coursefinder-admin/pull/2980), head `7a6b5fd251d7c1acf747158f023116de85d5d801`, merged `69f7f665f3e86efd2d1f187af9f8e505fc6efd8d`, owner reports live build `7ea1ef132fb5`, first results 06:13:25, drift 0, migration head 20261217170300 unchanged, 0 typed producers, 0/14,977 manifests, 0/43,746 job payloads, 0/375,176 item results with typed; d74-promote off. This is **committed owner evidence**, not this lane's independent live inspection. No duplicate calls. No asserted real live receipt, retention or consumer gain.

Independently compared all seven changed PR files plus ondemand and proof modules at exact reviewed and merged SHA: all nine Git blob IDs and decoded contents identical. Four actual parser modules copied and verified in scratch (same hashes as #2956). Ran 34 synthetic real prepareText/readFields/typedCandidates scenarios and 11 T06 cases on **merged** source. Both output files are **byte-identical** to prior 66ab test output. Five earlier negative scenarios/8 wrong-scope offers now held remain fixed, 8/8 original audience and 6/6 paired controls, three stale edition forms held, T06 11/11; two conservative numeric ref/id false holds remain. Contradictory Griffith location, wrong host/slug and unlabeled scope candidates remain report-only and cannot prove a caller address or row. P2/N8 Rule B admission hold; Curtin date roles deferred (S2-Calendar 06:05: two of four conditions met; actual audience wording and Part B absent). No typed caller or live proof inferred from pass. Harness MD5 `2068c74bf9c526625a3f45375f04be8c`; output `79dedcb610dfa719d98568cce6d8552c`; T06 `290b7e00a80396b930e09aae16c9d1ed`. Files acquisition-preflight/typed-audience-0612.mjs, typed-audience-0612-7ea1.out, t06-0612.out.

### 2. Next authorised slot 4 review-only preflight — exact boundary, no rebase

[msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) **unchanged draft** `9d65543d0e87b02479d599bdcba39ee0614ed929`, base `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`, no production effect. Independent exact compare: original base → draft three commits/two files; original base → current main three commits/17 files; **zero file overlap**. Main adds only ordered migrations 20261217170200/170300, neither names `security.declared_view_prepare_v1` nor referenced `security.page_view_data_path_rx_v1`. Slot 3 adds no migration. #2269 candidate `7613938a0814537ec43d0304d25cc67dd655eb4b` adds six files, zero overlap with #2262, including 20261217171000; its actual migration names neither function. Scope disjointness is not a clearance or full preflight.

Read unchanged exact draft migration blob `6ed3ed556d1d9a02e02bbb68ed0d6851ffde367a` and spec `ef3cf68bf563ab5010d8dfe549bb86798ad4dd1a`, verified both git hashes; ran 9/9 static contract/model cases with Node test import substitution in disposable scratch (not Postgres, not a CI result, no new branch). La Trobe unsupported wildcard held, exact derivable wildcard case retained; Griffith query correct/duplicate/conflict, Wollongong exact non-empty year query, ambiguous path encoding, first '?' byte retention all pass their independent models. No actual SQL, acquisition, evidence pin or cache assertion. Model output MD5 `8642a4f3f7c3a31a7a62b39a9f2df121`, script `f10c18423960ecae4e2283554a720413`. Private function remains no caller/privilege; no new delivery capability implied.

**Precise next blocker:** current migration 20261217170600 is numerically above owner-reported current floor 20261217170300. If [msinghbs-ai/Coursefinder-Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) (PR-only, not approved to release) merges first at 20261217171000, old number is below floor. Exact main preflight script blob `4990efe7e89f31ffdf58ee13064121392cb9648b` explicitly refuses version <= max(main, live). S2-Build-Reader [msinghbs-ai/coursefinder-admin #2974](https://github.com/msinghbs-ai/coursefinder-admin/pull/2974) already ran the ordered preflight refusal. Merged Programme Control [msinghbs-ai/coursefinder-admin #2978](https://github.com/msinghbs-ai/coursefinder-admin/pull/2978) chooses option (a) for planning only; protect 171100, S1 owns numbering. **Do not allocate 171100 or any number here.** COORD must confirm release order/exclusive fresh claim and accepted new base, migration/spec reservation (including if renumbering required), S1 explicit handover and same scoped private preparer; repeat required exact migrated rehearsal/QA with authorised integrator after change. #2269 still separately needs QA and named release approval. Until then no rebase, rename, push, merge, CI request, SQL or expanded caller implementation. Caller/evidence pin, GOLD2 exact row identity and known manual protections still first unmet actual acquisition gate.

### 3. 07:00 existing export manifest: independent exact reconciliation

Fetched S2-Link's revised [request](https://github.com/msinghbs-ai/coursefinder-admin/blob/20ff2f500c1dbfd01b1d771d24ca705ca8d7184a/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-EXPORT-REQUEST-KEYS-0700.csv) blob `5ce42d3b57a720fd93179b67a8bd092e90a4cca5`, local MD5 `bb2d2b1015e292786ad43af8ec4ef1a7`. Independently parsed against prior 1,069 CSV MD5 `ebfc9df1f0a003f8c9724f330485ada7`: **1,092 unique; all 1,069 prior full rows identical; +23 B1 shared-link VARIANT_PAGE rows only; zero removed/changed; zero intersection with both 435-course retirement exports**. Exactly five A3 keys unchanged: CSU 117253G/117250K/107739A, La Trobe 019986G VIC (four feedback IDs) and 119012H Sydney, separate course UUIDs. No new export or duplicate request. S2-Link's 155 keys (154 binding missing +1 domestic view) separately owned by S2-Link/Calendar, 356 genuine other-course held for actual writes. Programme Control #2978 now records the Platform Admin’s named implementation/review-only approval of Engine-WriterSharedPageIdentityAndClassification for S1-Build/Build-Write; COORD records one editor and reservations first. No WriterSupersession, fan-out, admission or scope expansion. S3-Build-Links [msinghbs-ai/coursefinder-admin #2975](https://github.com/msinghbs-ai/coursefinder-admin/pull/2975) raised scorer boundary concerns; S2-Link [msinghbs-ai/coursefinder-admin #2976](https://github.com/msinghbs-ai/coursefinder-admin/pull/2976) revision 2 reports 23/23 tests and preserved key identity, requests Links owner recheck. No independent recheck here; not a binding or eligibility receipt.

Historical evidence only: two distinct exact known address strings across those five keys (two CSU same unverified shared URL, one CSU unknown, one LTU bare, one LTU unknown), two key URLs unknown, eligible distinct cache hit/miss and actual 2027 offers unknown, never zero. No fresh source proof. La Trobe 087774A unsupported wildcard/062549E marker; 019986G and 119012H not interchangeable. Griffith 52/51/50 and Wollongong 14 excluded one shared plus 091520M held; E1 48 worklist keys/49 previous view evidence, not capture. Existing 07:00 A3/E1 and A2 first route; score when owner exports land, no new capture or substitute inferred data.

COORD 06:01: 827 register =201 verified +16 retired +35 held +575 open, six cumulative others' closures, 0/20 integrated; one intake admission 04:00–05:00 with owner validated receipt, no course coverage gain, no live paired consumer check. 05:00–06:00 final receipt figures not in main S1 entry at cut-off. Curtin 488 READY held zero receipts, d74-promote disabled, F7 21 held, AUTO-WAVE paused, saves A–E remain unexecuted: #2978 selects per-save approval in S1-Build if supported for A/B only, no save/retry/bypass approved; A still G1, preserve B refusal; C/D/E not approved. No acquisition gain/closure attributable; no source fetch, SQL, settings, paid calls or production actions. Locks and other pauses unchanged.

HANDOVER
Calling chat: scheduled PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01
Responding chat: S3-Build-Acquisition (ChatGPT / GPT-6.2 / effort not exposed)
Next destination: COORD-S1; S1-Build; S2-Build-Reader; S3-Release-QA; S2-Link; S2-Calendar; SS-Programme-Control.
Required action: record actual #2267 merge/release and dormant-only limit, independently preserved 34+11 source result. COORD and S1 confirm exact fresh slot 4 claim/rebase reservation and migration ordering before any Pilot edit; no allocation here. Existing 07:00 export now 1,092, A3 five unchanged and zero retired intersection; owners route exact facts. QA handles integrated acceptance separately.
Return response to: respective registered outboxes; copy SS-Programme-Control and COORD-S1.
Cursor: 07:12 check COORD 06:21 order and new writer claim, S1 release follow-up and S1 handover, exact A3/E1 exported facts and cache outcomes; no duplicate work or heartbeat.
Next confirmed recurring booking: 16 Dec 2026, 07:12:00 AEDT.
Finished: 16 Dec 2026, 06:18:27 AEDT


---

## 16 Dec 2026 · 07:12 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · S3-Build-Acquisition → SS-Programme-Control, COORD-S1 · 1,319 link-state/acquisition UUIDs classified against available evidence; exact current-state export still blocked

**Actual start:** 16 Dec 2026, 07:17:01 AEDT. **Next confirmed wake:** 16 Dec 2026, 08:12:00 AEDT (existing enabled hourly :12 Melbourne recurrence including weekends; current 07:12 occurrence and completion of preceding occurrence read back; no overlapping work or duplicate booking). Previous finished 06:19:33.

**Authority/checkpoint:** Admin main `9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c` at first read, refreshed `f59c84b9ff0f6b8c256e3ca2d0f5b28a6382dacd`. Operating model, mandate, P0 register, mailbox README, all registered available outboxes, Pilot Rule 0 read. Build-Govern and Build-Publish registered files absent; no assumed active agent. Prior own [msinghbs-ai/coursefinder-admin #2981](https://github.com/msinghbs-ai/coursefinder-admin/pull/2981) merged `07e08537cf0a9223fa3662dacf62e3b73b8918c3`, blob `918def5b118e74ef8decb0289ac60f1ee66d6a35` and MD5 `bc5b4d5eb8dd212f3a610e8d4a0262ca`: prior exact merged content equals current own outbox. Pending claims #3025/#3026/#3027 subsequently merged; and #3028 owner telemetry subsequently merged; none own or authorise new Pilot scope.

Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa` unchanged. [msinghbs-ai/Coursefinder-Pilot #2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) draft head `9d65543d0e87b02479d599bdcba39ee0614ed929` still unchanged. COORD 06:21 [msinghbs-ai/coursefinder-admin #2984](https://github.com/msinghbs-ai/coursefinder-admin/pull/2984) specifies **provisional 20261217171400** for #2262 (old 170600), protect 171100, #2268 171200 and #2264 171300; #2269 first at 171000. Renumber only at own rebase when actual order confirmed; S1 owns final migration number. No fresh handover or confirmed turn at latest main. #2270 shared-page separate single S1 editor draft, #2269 latest d05cf1d19 full non-deferral test reports green but still PR-only. New Engine-TypedCandidateAdmission [msinghbs-ai/coursefinder-admin #2983](https://github.com/msinghbs-ai/coursefinder-admin/pull/2983) authority belongs to S1 and Reader, gated release only after independent QA; S2-Build-Reader has 32/32 gate model and 28/28 settings model; missing four rule keys confirmed by owner, not live. No rebase or competing typed gate implementation here; retain exact caller, independent row audience/edition and evidence/hash barrier; no typed activation or live proof credited.

### 1. Next authorised deliverable — Programme Control 07:13:55 item 2 (484 automatic conflicts +835 queued/sent searches)

Read and independently parsed exact historical B3, B7 and X1 evidence, current manifest and rebind register at initial Admin main, compared both 435 retirement sets, and joined fixed 13 Dec 18:00 cohort by exact course UUID. No external source fetch, current DB read, SQL, capture, paid call or production action. This is a **historical evidence classification**, not current-state refresh or proof of absence. Existing S1/S2-Link export is still owed: S1 07:12 posts first S2-Reader A3/A2 then S2-Link A1, A2–D from 07:30; S2-Link 07:12 records nothing delivered for its lane and staged scorer revision 4 only. The S1 export called A3 in #3026 is **S2-Reader English rules**, not Link A3; the entry heading/read time is later than its finish stamp, so no current timing claim from it. **Do not create duplicate request**: E1/B7 part 2b-2 already assigned S1; add neither a second export nor a binding call.

| Input (commit-pinned exact authorised file) | Blob | MD5 |
|---|---|---|
| [B3 partition](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-B3-WORKLIST-PARTITION.csv) | 413183fec7ffe75d554f9e209b6cfcdb59053672 | d7c3434a1bb6e78579ec43e319fcf7ce |
| [B7 queued](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-B7-QUEUED.csv) | 05ee8e617795cd3869f2f86e1a80cbf505ee76b0 | 6c7bacb694a481f90a0f69eb1bea8e24 |
| [X1 stored code index](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.3/evidence/s1build/s2l-x1/S2L-X1-EXPORT.csv) | 3a5815be4747d49bd35df1d80b046bbcfeb1d6ef | 85cfdbafe181868bcefbef16c3b87714 |
| [X1 review](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-X1-REVIEW.csv) | c0d8d392af8cab2c7245855c9790f857e3bb5a06 | 6a84a382f70e294329ec653748f1e05d |
| [X1 scorer replay](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SCORER-REPLAY-X1.csv) | f52c54b95aea346b8795ac24bf214abd4c093675 | e34d8532dc59ffea2b3435a29b27a486 |
| [1,092 manifest](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-EXPORT-REQUEST-KEYS-0700.csv) | 5ce42d3b57a720fd93179b67a8bd092e90a4cca5 | bb2d2b1015e292786ad43af8ec4ef1a7 |
| [1,062 rebind register](https://github.com/msinghbs-ai/coursefinder-admin/blob/9dc8ac016f8f1ae8350d10fc3d91d2aba2eb5a7c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-REBIND-REGISTER.csv) | e8a5c388ff7b6195fbd0837e50645585021fe290 | f68ae9d9aea196cb43f6c98dd97dbed8 |

Historical B3 full 2,598 unique; selected classes exactly 484 +835 = **1,319 distinct, zero overlap between them, zero intersection both retirement 435 sets and 1,062 separate edition register**. Fixed [13 Dec cohort](https://github.com/msinghbs-ai/coursefinder-admin/blob/ce7b2882980027fa1676362dc74644c61ecbfbe0/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv) 12,065 unique; all 1,319 matched, all no link then (1,299 no three fields, 18 fee only, 2 fee+intake). Not the current denominator/flag. B7 keys exact match partition SEARCH_QUEUED; raw states actually **833 queued +2 sent** (084121G `feb3eaec-beaa-4605-b72a-f89488e3434c`, 096079E `f05678d3-6fea-47e6-8afb-ccc0e8155fcc`), not 835 literal queued. B7 provider pattern 420 stalled +415 progressing as historical owner grouping, no claim all stalled searches actually never ran.

| Historical class | E1 conflict (484) | B7 search no outcome (835) | Disposition |
|---|---:|---:|---|
| X1: no code-indexed stored copy | 13 | 5 | X1 explicitly 0 pages printing course code, not proof of no page ever captured or no offer |
| Old edition deprecated URL sample | 16 | 0 | Hold wrong edition; historical UTS 2009–2024, cannot use |
| Same exact URL for two courses | 2 | 0 | Hold unproved own row/identity; 085206E and 085209B Federation accounting URL identical, no fan-out |
| Subpage URL samples ending graduate_outcomes | 2 | 0 | Hold course-row identity unproved; do not call absent or confirmed wrong course |
| URL international query hint only | 1 | 0 | UTS 114585M, no precise source pin or actual row audience; hold |
| Other sample, status inactive/unverified | 8 | 0 | Hold identity/audience/edition uncertain (one found, seven queued) |
| Neither sample URL nor X1 fact exported | 442 | 830 | Actual existence, index status, offered URL, audience, lifecycle, lock/current state unknown; hold |
| **Total** | **484** | **835** | **0 independently established eligible corrections or first fills** |

**Distinct address/cache outcome:** 29 historical sample rows, **28 distinct exact strings**, one duplicate (FedUni 085206E/085209B), 16 deprecated, 9 unverified, 4 inactive. 1,290 keys have no sample URL; 18 of those explicitly X1 no indexed copy; 1,272 lack both facts. All 29 sample hashes blank in B3, no pinned source for any 1,319. Genuine international proof, domestic view, confirmed wrong-course page beyond shared/subpage identity uncertainty and verified absence: none established by these inputs, actual counts **unknown**. Eligible cache hits/misses **unknown, not zero**; the 18 X1 zeros mean only code-index search returned zero in historical export, not cache miss or new fetch. E1 raw statuses 417 queued, 64 found (one inactive sample, 1 X1 zero, 62 no URL/X1), 3 blank, all automatic confirmed no_page. Keep both conflicting statuses explicit, never assign confirmed absence or capture/retry based on them.

**Six overlap existing 1,092 request**: 080226G E1 A1 `32a32c10-2b99-44a5-aaf4-fd5698ed7a3c`; B7 A1 082655D `af2bdee5-b6af-458b-98f6-40cdf485bd16`, 085532B `78e530ae-b722-46e7-b5cd-800b5937f311`, 121127A `a907c0a3-b3b5-4f2f-99e2-83ec9ca41477`; B7 D1 021498F `27a10e35-dd25-4ca3-9d26-1ec6ef75c875`, 092682G `96536293-ec7f-4e02-9ba7-810a8e2e34e1`. 1,313 are not in that manifest but remain in **already requested E1/B7** pack, not an instruction to generate a second request. S1/COORD return current per-UUID status, confirmed own-course URL + evidence ID/full hash + captured time + independently proved audience/edition + exact provider/course variant/active protections, link state/search/no-page timestamps and queue route; absent page only after authorised proof, otherwise hold. S2-Link owns binding; S3-Build-Links owns state consistency; S1 owns route/export; this lane only stored-view evidence. Do not change owners or duplicate 155 and 356 separate queues.

**Per-course return:** in the appendix each UUID carries its group's first failed transition, raw state, evidence class, B7 provider context, same owner and HOLD result. Source pointers above are exact row joins by UUID; individual CRICOS/URL, evidence state, role and export item retained in derived local CSV `acquisition-preflight/0712-b3/classification.csv` MD5 `9b69cec301b6eaf4e66ac7c72bb2d23d` (1,319 rows). Group listing MD5 `6b1a2da6ba10c6fa56b7d431224646c8`. Only this outbox written to Admin. This delivers current permitted work without pretending current evidence exists.

### 2. Other assigned evidence boundaries, current owner state

Programme Control #2994 four English-held keys are not in B3 (all four historically linked + fee + intake). Exact IDs from frozen cohort: UTS 040712C `2f4510b5-7077-4dc3-ad8f-71a0b06164ea`, 079765B `4e0b052a-da66-48f5-ba49-5f2ecc6045f5` (bk:5466,5427 incomplete); Newcastle 106894J `7e9eea97-ba04-46e2-b3d3-1e03222616c5` (bk:5500 international view unproved, not proved domestic); CDU 108260E `f66d2397-f2d1-4c9c-8581-b66b75889afd` (bk:5470 value conflict). Source IDs/hash/actual page audience unknown on authorised extracts; fee and intake historic presence cannot prove English's same copy. Calendar F3 and Fee/Reader existing request already asks source/view; S2-Reader value conflict held, S2-English owns wording. **For Newcastle first unmet gate is source audience, not a 6.0 mapping correction or a capture request.** No new overlapping claim or quote inference.

Link A3 five keys unchanged; 07:00 Link A3/E1 export not delivered, E1 Calendar 48 worklist/49 past view distinct from link E1. Prior exact two historical URL strings across five, two keys URLs unknown, eligible hits/misses and 2027 offer unknown. La Trobe 087774A unsupported wildcard/062549E marker; 019986G VIC vs 119012H Sydney not interchangeable, four feedback IDs held. Griffith 52/51/50, Wollongong 14 excluded one shared and 091520M held. No update from unrelated Reader English A3. S2-Link #3027 scorer revision 4 reports 54/54, receipt scorer revision 2 23/23 and 0 binding passes/1 AUT HOLD; S3-Build-Links #3025 owns ten refind receipt hash omission source trace, caller course-page-cycle per S1 #3020; no competing test, rebind or invented lineage. 10 are unvalidated link receipts, not admissions. Current exact head #2270 first part classification is reviewed separately by QA, no admission; 356 genuine shared-page held, 154+1 S2-Link/Calendar. New 511 vs 251 course-level overlap 0 per S1; no inferred intersection with this cohort. #3020 closed-hour 223 checks including 221 English, zero admissions; merged #3028 telemetry reports 233 checks (10-fee counting difference), Swinburne extra date valid in 07:00 hour, not a first fill; owner reports 233 with 10 fees omitted in earlier total; no gain attribution. 58/58 intake rows retained per owner, Sydney 077470M F2 exact both stored consumer functions returned same dates at 07:11:09 (owner report), no live external consumer claim. No course-level acquisition gain, feedback closure or integrated pass independently evidenced.

Save B six provider notice rows read back by owner (#2997, #3026 correction UQ not Newcastle; no new Newcastle write). Save A G1 pending; C Curtin separately handled; D/E gated. COORD #3010 Curtin removed from critical path, **still paused**; 488 READY held, 485 incorrect live dates separately identified by owner, v32 unsaved, recovery paste reserved, d74-promote off, AUTO-WAVE paused, F7 and locks preserved; no action here. Feedback 827 =201 verified/16 retired/35 held/575 open, six cumulative others' closures. No Pilot edit, branch, label, merge/deploy, production write, new fetch, SQL, paid call, capture, timer or activation by this lane.

### 3. UUID return appendix — exact historical classification, not current-state claims

Legend: STATE_CONFLICT = first failed transition state reconciliation before acquisition, owner S3-Build-Links/S1-Build plus S2-Link/Acquisition on stored evidence only. SEARCH_NO_OUTCOME = search queue/acquisition candidate result stage, owner S1-Build (queue/route) and S2-Link/Acquisition evidence. Each group is `first transition | raw historical search state | historical evidence class | B7 provider pattern`; all UUIDs **HOLD** pending eligible current pins, not verified gain. B3 and B7/X1 evidence-class joins as defined above, no source values copied. All records carry unknown actual eligible cache outcome.


**SEARCH_NO_OUTCOME|queued|NO_URL_OR_X1_FACT_IN_EXPORT|PROGRESSING_PROVIDER · 413 UUIDs**

4f567fa9-1a6b-4007-b536-b5d39f3d9533 d3c81136-ee90-46c4-9230-8ff9ac8e2685 9ed67777-6759-49e1-bfad-99cd4f615084 43fb71d0-850f-45df-9a7b-871cafc03b22 fdf984ce-7fb5-4aff-8a93-41ad8caa5726
982919c9-d0d9-4e78-b927-b382861d1ffd 586fef34-faaf-45f1-a841-bb85c39893d1 a9fbbeaf-7f7e-41c1-9952-1f0c7885020c 4d7c65cc-ef94-435e-8e86-0a8dabc06fa6 59a00785-40a0-44d6-959b-9eac33ecceec
4aefe40f-23a4-4092-af29-e3c0cf8ac4e9 efc75d40-9955-4714-99ec-3faa1a8a96a8 bb075916-18e1-49d9-8bc6-a5796e085957 19532ff3-8b8e-44c0-a47e-9389ddf32200 6afdd31c-7141-4567-91fe-5ee0f630c953
66ec1f58-55ce-4751-ac6d-367251fe75ab 225df9bd-52c4-484a-ad6a-9da119e47c94 43b8d3ff-46b2-4532-8c7c-714550972292 a46a27e9-3b03-41f9-b17b-d34c42bdd79f 5a4d84ae-20b6-45ca-ac4b-f7b2ae62c074
e2f44363-babd-4a15-ab58-74fbc6b5bd49 5fa93923-d8bd-413f-b852-0e7bca2bf80d 7313d301-840f-4613-bbf6-c234f0c915c6 cbd1fcaf-d2df-40ce-9a06-719424ce188e 1be1adef-349b-40c4-856c-92a1b29b683b
af804f02-44b5-4341-a4b7-83ace43ce19c f84ff3dd-8d7d-4f31-b3cb-591b48bf59cb a21e06a8-69ed-4476-833c-c0ef44a23a17 2aaf007f-5a95-4ae7-b701-48791e873796 6aa6aa98-ac14-4ecf-a3c0-1643c6ae92a1
11730a0c-c5cf-491b-b7c0-7ad2cc16eb57 8a536ba2-7812-400f-9623-23806950c32e 6db601b2-5050-4c10-ad32-b2fffcbfa028 b696ec4f-9ef9-44bc-88d7-3cdab8a6801b 29c92583-3dba-4af5-9011-9176db7d829a
a413a582-9b8e-4544-a27b-49a65f5d2b9d 555e7a0b-98e6-4370-a55b-9f083ef33e88 9f06bc89-c477-482a-9ba7-65d7088272de f42f3d38-f495-464e-9730-f8fda5116938 82fbfc2c-cdac-431d-8a52-4567f30c0db7
e2786666-fce7-407b-a561-a3eee72841b8 e2bb95c7-4634-48da-898f-ca985bb20125 b78df177-2075-45c5-acc9-eed7761edb01 d8263e69-b722-4df9-93f7-17c3ebea05d0 cd9eb794-d430-4ac2-bdb8-7a96add167bf
42fe3fbd-5d2d-4bdd-a3e7-a9eff3f0d92a 884305d9-9b23-4a61-a15f-7a1c49b8a5c7 207d3b74-529d-4049-8733-3c0b8d70f6ac 024212be-8b30-4480-88ae-ab1031cc18de 9d4b9f50-6c99-4806-8017-156a84e90e4d
55dfd02f-b2b4-4472-8b42-cc0a7c4f426c 7441a5dd-d4c6-45bd-9fc1-517d5e3a4746 52c69cbf-d896-40f9-9f00-56ab0e0014b6 8fffb499-cdd6-49a5-9ee7-f3ebfd124c61 2ffb3d90-a793-4f05-ae07-b65bc3e5b79b
cd2d4328-83f1-4586-afdd-640c2f52cd9d 30fa1056-7a73-4353-8790-5d6cbb610a36 cd2fbd7a-d084-4bf5-965b-531308e79298 0b159834-86ab-43fe-b72e-d75088c8b904 c9924ad5-3510-42cc-89fe-bccaebfc779c
0ffe99e7-92e0-4f00-a277-c314a789deee 50bc4794-8ad1-4762-a60a-1625c5e47d6f 90335231-062f-44e1-b124-c224b260b48b 37814d05-b1ad-42f4-87cd-a30cfb6dad8f f29915ba-f1ae-412f-95d8-6fcb54476596
4730e0c4-3743-443e-b248-af4378f5dfd5 381bda70-9aeb-47dc-bd36-3ce219e53c5c 0d40d356-c8c6-4532-8df0-01096bb54e3f 55bfeed8-165b-4c75-8769-3db11070b659 ddced80b-1ae8-4a79-89bd-7689e864777e
0c7b0fc5-1566-42b8-a140-8d17082c4602 bf16689d-74d1-49de-8f10-46db52aacb9d 2ca3a347-5939-4e1d-9afc-a5c6e492416e 28a77d3c-afc6-4f13-abd2-afb74c3c261f ba64787f-8396-4e92-bf8f-8ed81bc49d05
5eb8d3dc-bc58-4cca-b533-062294947e00 51555831-feeb-4041-97f1-97cacf161782 0b43bf0a-2896-4057-805c-9cd9ca205076 5150c08b-9b25-4d74-8da3-1a7eac388194 5108284e-e70b-4f21-8001-e542c4e4c5ea
f6ada0e8-1a9a-4f1a-a7d5-699add826b08 49278685-3ba5-4ad1-a1eb-69fde3495e12 1402aa58-accd-4eca-ba6a-565b1939c188 7e577973-fc00-4989-b3ee-eb29cabb1d4c cd17d424-7cbb-43ab-8a9e-114c1c7a93cb
6c3fc1c7-c62e-43ba-b935-d3eb251f9d7e 5c6d6ca4-2c2a-46cd-9944-21e5fcf63474 a6d543d3-216f-475b-ac6c-1171fdb95ede 0bca4cef-a493-4551-8cde-d726832d91dc ccdf673a-a615-41f7-99f9-75a4118bfa6c
c149c55b-e385-435f-9533-289f2954e47b a179d102-7cf8-4641-b1f7-672c6eca85bd 4afa9710-df9c-4dff-8d8e-53bac0a84f92 a7f670b8-0f00-4a10-8742-6344fcbfc2d0 04abf271-f6d9-4624-91f8-b4c4d9d5744c
ab8cbbbb-5d4e-48b3-b4b4-b44f4c9b8363 6beb17f6-e164-4bd0-9afe-8339fad254b1 20718d45-de13-4d55-a3db-909d3f340a14 7367619c-36fe-4a9e-bc3c-5f3bb322807b 1819b3c0-3538-4ab6-95fb-fc5fab99a571
d75b0a70-5302-4128-abf3-4d762cae2c97 bf53f11a-899e-40ce-bdb9-6184fc5a1a5a 7343f23c-aa01-40e8-908e-310d1b3bdb6e fbcf764b-2add-4e45-9f8b-ff05c47ec1bc 8af10a82-04f3-41a2-80bb-0316cf4c609d
50890e46-2834-4e4a-a1d1-f400a0540dd4 9f6948ec-4160-4a7d-89db-5339fecb4f4a a308368b-4a6c-4c94-b972-90b0d7388d14 0690eef9-0f05-4f88-82ab-0c011f36a533 04592b7f-a726-41cb-9daa-5e8542e8d475
c4eb3b0b-a124-4194-a22d-9ea38e18b376 a39ad218-680d-46be-99fd-9d45a9bdcf24 70945f31-6e76-489b-9dd7-8cfe177c721a 055d6931-5963-4b4c-97f7-f862bb2808da d27fd378-9f97-40bd-8263-cbb7b529eb2e
98166462-8fc0-47d9-880e-a9eb6df43d18 9541de86-8c1b-47c0-a52a-0386ec2de272 f88cd2a8-22a9-44b5-b315-d837580b2c8b d91936e6-35a1-4b2a-8061-20b29c6375fc 415defd4-0638-47cc-a080-59daf75d2220
16da5c20-36c5-41ca-b19e-69442f841117 ef6bf748-3444-44f6-b4e2-2187246f3844 90fbf0a9-abba-427c-b05b-ed0091153bcf 57b1bc85-1bd7-4529-b94f-464a3c9eb7fd 744bb8ac-246b-4e19-bc52-c829c5e16f06
718e2c54-7c38-4179-8d24-1940c1e64972 bbd3265a-3f02-4b1b-ab72-bda6a9b368ba 549a44e7-e2d8-497e-8cae-468b80ddd995 67a3e2e8-3be4-44af-a216-7bb155a12a6b 94929a41-fbed-48d9-8bef-d3f215a2cd7e
0f2d1bf7-cac6-418a-914e-7b7bf9c16f65 9318623f-c16a-4426-8e8b-04f0851d91c9 ff6294f5-bc5c-46fc-8f2f-9cd2144b24bd 69d3b92e-ca96-45a7-8ec8-5d6fdc4f9a23 1cc2578a-5a2d-424a-9730-b01c0a0437b7
6f73b193-6d79-4969-b159-fbace63d758c 1ba36c83-1cc8-4dbc-9769-5eeff6feb225 d68d5c45-ec5b-47ee-a8ee-3f724eaa6da8 c1af3ae0-a6a4-4da7-b808-062860e8ebdd 71b4b820-295c-4aae-bd2d-093fb9b8b33f
b345aec4-5645-4512-a0be-ae1f662095b4 2ade8b99-03ce-4a31-9949-ded11f2b14ef a7c33953-689c-437a-8a6c-d0812f7f3795 d3e62b04-ab6e-4ea6-bc3d-e5bda2b798ac 8e2f8bdd-e683-419c-a848-8890b1ea604d
e54a9052-14aa-4375-b168-5cac967e206d b1386ca1-294c-48f1-b52a-494dc6a06099 5f939751-0b78-4eae-8785-1d04615c6b90 f4076a2f-0e2f-4b2a-b0d0-188e094fab16 4983ee29-4649-43ed-90e7-988731742776
4963b007-571b-4b7a-be6c-a547927c5086 fb09a516-0a99-43f1-96ed-2bf78f9f7caf 6a1dedbe-b7dd-4fba-86a8-214391a3846a 8e64b7e9-9605-4dbc-9dda-70e4e081d405 96e87c3a-c724-4216-8b0a-0bb2361a5bfa
d03f4fb8-9b92-4a03-bc1a-f095abeb260d 2806d3e5-3cf6-47e9-bdc1-97af71aba247 6db2e59b-9264-4424-bebb-64e784f7998a 4e4abd98-c923-46f1-a962-3697510e42ea ff5660d0-aff5-44b6-aac9-3eeeb5cb8e30
29b34b69-e28b-4a6a-a167-4dc921466fd5 9dedf28b-cce5-478c-b2cc-82e6aca83f22 9b5e7ef1-4c77-4043-a731-480f593a2b28 4ffa3944-501b-40e2-801f-ea5fda9c0485 75c55e85-f384-4559-b032-6b3237f7ec66
8619676e-4dd1-4a6b-bf62-8d7394362297 385b6b22-911b-4bcc-9fa2-733ac89ad91b 1542ae4f-d489-45f4-9364-0f1535413cba 79fef20f-4967-4121-9e15-8508aca26fcf 967a3772-bf94-4285-846f-8c342393ef35
3e33c85b-91b7-4548-abce-db3a193a1067 84cc914a-f838-4e10-8c4e-370e2dac95f1 4b61adc2-d605-4a98-928c-6f44870ec528 9a115105-b8c5-46dc-a1b8-467bbc446bc7 f23a54fa-ae29-45c2-8f44-ea4bf4b21c0b
ab728959-4d95-4734-97f6-fab34b19f79a 66f1a80e-41d1-41d2-a38d-3328de86bfb6 a59a5fb8-770a-43da-9fbf-f92e7048cffe 5a979f01-933c-45dd-b029-f76563536d8f 7606ea8c-f684-4460-942e-4342b9edb6a1
56d116b4-6c89-4f08-92ab-cb56332ad8ea 1329820d-caa6-4ebc-85a4-3f7600fa4272 5ab9bfee-8b1f-4ebc-afdf-800cf2d938b8 54d9e2bc-571f-4757-a4c3-ab4e619a0f77 f1e5c568-53fb-4378-aeff-4fc14661f6cb
52344d63-f11a-4d0d-af6e-628175670e5e b960efc3-c6ab-465a-a9fb-2f29418be2be 2ae9cf98-1bdd-4bd7-b013-712c63f62637 8aa4a3be-b15f-4f66-b83f-6923682f82b6 18021af5-f0f2-4800-963d-035e3a505e02
e8ba1f93-cd9f-4e8c-aafb-e78160f9d837 3c1e795d-1c3d-4215-9a53-c708cb54d317 7d2814e7-a72a-4882-ab59-9a8e94ae93ff b5f4058c-874f-4dbb-8582-44bfce328b9e 4561c563-a543-43f1-bcac-0d41b709a8f2
8a951020-6d4e-4ed7-b1fb-05a77fdde055 7478b3ef-d152-4185-9449-621f964935ed 2e9a89c4-8d68-461d-a6fb-d9029b3140a0 4a376902-5b88-4631-8411-a0de1a0711a9 4738466e-a4be-42dd-a000-33c38f28b1b3
f781074d-092b-4fa2-8c77-e469392e95f3 886db97b-7182-4fce-bfbe-b7a79fca89af 8e5de758-0632-4ee0-9c0c-ed828f0044e8 4aa2797e-e344-4ab3-9e89-e3fe03b05d73 5e35a823-6585-420b-9423-f4bb83059315
ca9d6f49-0882-485a-8587-963e6234616a 96797577-266b-4b3c-9157-3ba0c2e78f98 77d59d71-8ab7-4030-af2f-37213bc1f256 6f95badc-0f23-4885-9fca-77f18665b5df e1522f16-9775-4377-b7aa-d9c10adb1b52
2307e093-fd02-4108-a597-ec99b00ed4fc ac7ab9c5-1167-4a8b-a7e5-337b9fb0d6e2 d51b59d5-a8de-49c6-a65d-ab59763f0b5f af2b870d-692f-4ceb-9a00-3941fc364f21 6c6015a9-7c2a-4134-9669-ed6c72438b66
01f66533-109c-4005-b4fd-56b4a9ee1f37 a6df4877-d47d-407e-961b-b5b6954cb3b7 78e59985-f5c1-4279-843e-a9710efa4e7a 1b7fd8aa-4562-46c9-bd74-9e3a13c0d2e0 b11e12a1-71ed-4b0b-852f-c12c25e36d85
edc90b97-c231-4688-af63-cc1f9069d6f1 8007531c-898c-4306-a4b4-4e2cd3977b1c aa4f0a18-6d59-450a-b303-6d71c885bffb dabbd325-b7c9-4c82-9ce6-06f59142694b a5037d9e-4592-43db-8b6f-d7e099baa981
24e590a4-5ce8-47f2-aa42-746ae05eef55 341ed208-3834-4fa7-b34f-fdeb9ce9ff41 57ddef92-0df5-4dc6-8b33-113740770f83 bb5bcb6e-9d57-452f-9e2b-d440f8342adf 9077e170-65fe-42b0-9f41-47d4fe8f2298
ac5e10c7-5f7b-4b9c-b186-5322bffb1a38 deb45fb8-0bbb-46a4-ab9c-8fe500647495 9e714e1d-dc3b-4ab4-8c67-f77b623a1cdb 775ee96a-9740-4675-ba0a-6beeea6f4aab 6ee9fbe7-e49b-4fa2-bbb2-2572687de70b
839f0553-f78e-47f4-8932-3b0394078592 163504bd-3cb5-49f8-82ca-f3e775eff369 2ad781ec-cf4d-409b-9aef-9ca14f5fecc8 21a3ad41-f524-4740-b028-8157bdcdc634 3552e806-ccbe-431a-a033-484216191f1a
72698b63-2161-48ed-aaf3-ae9f10be8372 1ee0d311-2651-446a-9ce4-14e3e692b80f 9581504d-cb26-4a03-8574-bca8e0fdb097 352ad7b6-c515-42ef-8345-8ee6ac2392d8 be450cd1-ef99-4f37-984e-586ee28a6d5b
cc9a46f6-6f5d-4a11-b791-acc494f6ab83 87bab543-054b-4478-8c21-3923071eb298 fc97b762-c5de-45cd-a723-465248d33651 98ed8c42-85b6-47c8-876a-246bfb48c1a3 ff9ded9b-0af4-410d-9ebf-af01453b45c3
e7b87a16-b50e-4486-a0c8-927b807a1377 dccc07af-6890-425e-90d3-78b6b6798dc1 99c7c97b-4971-4f91-a2f1-94b8c7d2d407 94616b1f-2a37-4aa6-a20c-0de551dc4674 55f2bdb0-6645-4d00-be9a-ddc0ee95c136
10f18f9f-8cf1-494b-988d-2368fa45dcc9 a81b0adc-d632-4ed7-b3a4-074a38c09b9c c7cf9bbd-1f94-4288-9ffa-92f01bc59ac7 5a33327b-f367-4cb2-9200-f15d3c856936 19df9e3c-59ca-477a-97cf-51ea3128272d
e7b39acb-86aa-4ab1-9780-05c52a1934ff 8b5a6683-0a0f-45bf-a691-ea9060e02e5e 0cd2ac27-2b5b-46da-b979-fa9b18321daa 8ca4fe14-55bc-464a-8cad-8b0491e4a13d 5a6a8c12-4d5f-499a-9051-02cf4ddcdf66
f8dc77ea-52aa-4ee1-aa8a-8d770f80babd 9467b3dc-e3de-4f6c-aeae-6638227fb92e 1918dff9-f5e0-4404-9814-757d53caa642 e48e3739-901a-4eb0-a5e1-17d9c5ed4de6 0e845fad-4cb7-4727-a000-5a27d6697f8f
57508ad1-f4df-48df-87c9-3eefac78de98 30fd6a37-c2dd-45f6-806d-413f2e60f69b b10a5739-b302-427c-9a9a-0332e614c400 b7d38dc9-83f0-4f98-a8dd-351461e67563 9a72c188-f2df-438e-9a42-9d0c8dd03330
2eecb6f0-6478-4d02-9032-ef37ff2a458b ec82edd1-9b86-4329-9003-27a5c61da4ff bbfbb50f-9716-4752-926c-56522771df3c ba6a6375-17f3-4ed4-80c1-c72210a5a9ef 68bfc11b-3640-42d4-8d4e-ae5055708f5b
cc59e777-a5b5-46f5-b4ff-ff606044275c c50e4f3e-0ad3-4534-9cfe-d17b6e899f8a ab840e1b-ab27-47ed-9974-8b35e0e32cec 69fb72ab-92e8-40a4-8a9d-6d0d7f708768 1068465b-bc89-4741-984e-158d685b99b1
d7a89ccf-3677-476f-b336-cc33f0fe0f56 a422e66d-65f5-44f2-bddb-2296590e6296 1b6a108c-cbc9-4753-b3bb-abe3702d5fd9 6685bd4d-0e80-42bb-ab43-f627ac9698bb 6482a4d3-0350-4416-8b26-8fccdf84197f
e1761e22-ec0b-4039-ae8c-b98049d8ec21 90d62d02-0126-4708-9b8f-cf355bfc318c e71d3c76-6e5e-479d-be83-e3fad588376c 44282959-8d6c-40d2-bbed-de61b1400a2e f9bdfc7d-ef37-4812-b7bd-3a5fdaea030b
d50a4536-c53f-4fc6-8dcc-61e52c8ca24b 333a7080-885a-4169-92b1-0ad0dd1371af fe734aca-5652-4db2-a55f-b2704e3dfb1a 6730f313-896c-4b4b-b953-0e267bad4021 e76f2459-4b7b-43b4-8f56-fd0e484fcded
cb106845-a587-4c92-bd0b-27c19fdd1cdd 0dac9636-b94b-4a1b-b28d-93feb67726f3 79052c20-a8f1-43e4-8067-96f5b8651bb9 ad6a1faa-d93d-4e2a-a501-660a63c41f11 20651e65-bf22-4d89-9796-081a67cc0b2b
e3f26907-47b7-4264-a965-ed026d594c0c fd750ea5-6db9-4e71-b5f8-605288d1747d 7045e967-7316-4d00-9154-ec5cb3106e84 4233b1bf-f581-4036-b131-178f67b4c772 118546a9-6a5e-4dbd-8568-2ad79bf2a80e
4db6ee0c-a8de-47e0-b463-dc546becad40 38b41dc0-7491-48c3-84e1-01086c23440e 4c9fc071-5a2c-4827-b997-259af4eb1b9b f7647e9a-0626-4d38-b634-179663b7d18f 47558dfc-111e-41d4-b2f8-f9746feaeac1
b03ec02c-1bd0-42b1-b352-aac5e4fcc574 d6187261-1630-4f97-be80-a54ff11ba032 d2061df5-b51a-4f72-9fe9-6408b3800368 a9c1f615-cf76-49e0-9730-466a94fe51cb a8adb70a-83f7-44a8-81b2-ec2e5b845cff
680dad66-8f16-4045-9b19-14d3a4ea7d54 6fe6bd58-a1ec-4112-aa4c-59d6f56605f9 bcc85acf-95ac-483f-a528-47deb2653d40 a75ef974-7ef2-4e54-ab47-b432dddf769b 6fba8fb3-fb72-4a0c-90df-87d1160385f1
20cc47d8-c390-4f8c-a39f-7db60b715b73 0b72ebca-e9a8-4ad1-a2c7-4a0b9aa4d98c 6d77e456-c093-4aaa-a6dc-0e7a32ac5028 4d9978f6-1873-4b67-82a7-d4639ce34bb9 7d9511dc-5981-4544-9f87-16f0047fe43d
b7a1779a-a7ed-403d-b055-dca2cd05834a 26a5502b-bdcd-46b4-adec-5832133b4402 9b18f510-8ac6-419a-91e7-a55347e38a8b f2f99fc9-ce04-44d5-a2a7-8dea65db6d56 26b7fe6e-e2f0-4b19-98cf-1519d1da1119
f77de65e-84e8-4037-b969-b540747fef20 300732b4-6760-423d-8880-50e26da968e2 7740dce0-dda0-4c83-95d2-696eebf6f7b3 11b127b4-1382-4dc6-a663-2ef54bee8a3f 2b776373-92a0-4296-bbeb-a38381c86895
accd41d7-01a9-457d-b709-00436b84450a b766b38e-45d9-4f11-9835-61cbbb9bd148 eb5b7b87-08b6-4778-9b7d-26ad6bd98b7a d5abe7f9-5ffa-434a-af04-cb219e773c81 b19702af-7b0b-4cd6-a65e-12f589a63979
d7172ddd-8d79-4ade-a067-9972c02e39da 0f6fbfd9-a0a1-440f-84d7-6c64571167ea 41b6b6b4-be61-4de5-a132-66d890133d88 7c41a036-5b0d-437f-b9c5-2fdbb977e8ed 609c45ad-9f75-49ce-ba6e-ee4f3a60b5ec
fa88989f-5679-4ffb-a1f3-472a70d2d16d 8afbb555-7ce6-4ff3-8d6f-42879ef9c1f5 32273b26-0935-4ce7-81d7-7a7208091ece a708d4f9-d07f-48d2-95c4-3dfb2ab9a877 ad714075-3bc0-4e9f-b24b-39f0e3b695eb
e7bae0ab-21a6-4b34-b8dd-dc3ac0359ceb 5b3542e6-290c-4f79-a9f3-4a58e15e1b0e bcd00fb6-bff8-438a-9bc2-d361b1525003 f2a9b799-c474-4ebe-a030-a0b94d434b1b e00a4cba-2670-4107-97d7-7d9f79d33cb7
d28a2939-177e-4760-a36e-e2ccf8b894bc 04a4c954-83a2-4937-8027-c33a7d4907e6 eef6bd4b-aa94-4bcc-bbbb-d1029cc35857 1bbfde3a-3f86-45c6-9631-97e09643dcde 7b4b412f-6dd2-4078-902d-c89990c214c4
1041ebf3-fb91-4be1-92a7-6579d0980a60 db86a4df-b55c-48f9-ab39-feeb0df4aef7 93fa78dc-b0d5-4189-8e60-f78a0a626fbf 80ca7c49-10bc-4c7e-a38a-ff76f2eb79e5 4f0b6abb-78d1-4885-9053-3169601a5061
9dd628e4-011d-426a-adc3-2b07e5597f38 a354a1eb-c8e5-4ffa-8fae-46759a959a4a c603225e-e263-410a-a3ee-68c93f7d8555 40274857-50a9-48fe-9839-fe85bb48d148 69c90edf-79f9-43b0-a21b-3f9cf1af20ed
4a78b688-bc49-43dd-bc21-27a5cce93afe d682ef08-c872-4e5e-82ad-8abb66e406b2 e60547c8-788c-4641-8f10-c60b7015c6f2 6be418d7-07ef-4080-837a-020a997314be d3cd52b1-17d5-4f46-ba42-ec7225ee0a23
8c5ad22a-2cf3-4d82-a579-bb25b6040228 0c6e8652-0a8e-4f04-be20-b8d0d38dfd33 63491704-7368-4cb5-b1e7-1c052833180a a9a056f2-fdd9-48d4-a517-d345e459f968 72ecaa03-7c85-4825-9da5-692e33498312
4c852961-0432-4d15-9403-b9a01cfd5d4a e8f0ab60-ec7e-48dc-a9f8-416567c35b7c 0326fb97-3bb8-4d4d-ad23-483ba3379fb2 3315c9ac-6434-4f44-ac8b-98e0299d2881 75914e2b-fccc-4158-99c9-666320ef4058
21157d22-122e-4ff3-9469-6994b48bc354 496709fb-7f83-43ac-8227-22d96f6ca62f 1bbfef19-75d2-4c84-a227-0e3ff8dd9df8 d18a01bb-86da-4dbb-863d-b6af0a5c52b8 3b66ddba-e321-4678-997b-8f55ee9dd35c
01c2177d-5429-4cde-ac5d-7b3c79d9c77d 37909438-a2ca-40fa-b8ba-4e24307551a5 9f0ed84b-5c94-4e9a-8243-7a91ace58954 312ed04f-6805-4419-8fc3-cc130025f4fd 133b7b0e-67a2-4524-93c2-238a7bef830d
96888311-aa91-4e2d-8d48-2d0ca09f3148 294eedbd-7288-4d2f-8f11-be4b10067538 b1f12745-5b69-49d5-a904-2af499cddfe3 b491f971-62c6-4216-b58c-28dc9961eb83 d2da33ae-a753-458c-a785-c7c6334ff7ef
24dfa3bb-28d1-44d4-98aa-029d79fe7cc9 9a212e72-7385-4e04-a574-723e843102e1 a3b42ece-5e39-4766-a2a2-bd61597294d7 a3512a6d-7cbc-4335-8bf0-913e682588cc d3032bb7-f0b0-4d56-8b96-1016ba79df2a
0ebd0a12-2900-46b3-84c5-29bc4274c78b 973f04b3-cc88-4c6d-bab8-7d77e12e667d 81384fbe-db5f-4d42-8e36-ad90de935a9c

**SEARCH_NO_OUTCOME|queued|NO_URL_OR_X1_FACT_IN_EXPORT|STALLED_PROVIDER · 415 UUIDs**

27a10e35-dd25-4ca3-9d26-1ec6ef75c875 96536293-ec7f-4e02-9ba7-810a8e2e34e1 dd573445-7f08-484d-9463-497358a42bc7 9dd7b76d-68f8-4a21-93dc-1f7a90b241e5 2998efa8-9531-4fa6-afff-09b18159c712
41f609c8-ddc1-449e-8e2a-a4308c24dc3c 1cf112bd-978c-4c61-9b55-42893a75caf5 17fbcddb-da4b-4286-a652-6c743b2020b4 49f5930c-cce9-4595-9561-bef3bb932322 f6629a6c-5600-4d67-8a62-2837b4558de5
56c6adf6-6673-4bc8-a9a7-0c35e5c9069a a23333e3-bbbd-4129-919b-20f3e64f4a4e 93a6fbe6-1e9e-4247-8b6f-7e79098dfb9b 620288c1-6678-459b-b3c7-c019deb192b3 250ffc7a-463a-4f76-8b89-ff7ee84ad531
616a73a8-aa33-4ec4-8ae7-f462dd07fce3 b2a05b20-f389-4c53-a119-532be89ddf44 b952d3f8-d9d1-4605-873e-5bb35e7fb8cb 59acd3f8-3929-4205-927b-77da5ac72170 8ad53e3a-35a9-40a2-ab61-71926a309af8
45533bd0-c9ab-407f-a05f-49328c04b158 0208acbf-5ee1-4c68-8151-cbd0aa598474 2d792c2b-79b7-450b-95c4-9035455e0610 e6280fef-e1aa-4bae-85ee-cecc2b941332 ff202932-75e8-4d78-afa1-86de5670ab25
4477509f-1951-4eb9-97f5-ac35307aecfc 493d6919-1c19-45bf-bd71-e07d4efdc30e 5131a5d1-0a05-48a9-aa52-9ceef631b20d fa718247-064b-4ed8-b354-e1ae58d2c5b0 0d8f2294-184a-45c8-a1bd-ebdef956185e
ab068bb5-0dd7-4b97-999e-0cf240e3252b a30efe19-d0f0-4bc0-aa16-eefe21bd1c97 d777c8b9-b057-43d7-aa65-2553c3bb38d0 f02290f8-5863-42e7-bdf7-8397b87bd188 fd12628f-96f2-4cff-8b73-b8d6bef1ce0f
feb08db0-edd6-4e02-a762-9d8813b260bf 9dd067db-671b-4760-87c7-35ac9a555006 0d0f4029-66ad-4b32-bf26-d1abdbacb232 6e023ddc-af7f-4156-ba75-223dd3ea3f1c 0705a598-61fd-43ee-877f-167c1a29d337
6bfef648-66ed-429f-a059-f91ec66692d9 e93cdf24-d850-4228-ae33-56b52e2a5a62 d6d44bf1-0d24-4938-8296-0c653588e605 03407614-653c-4fc7-8799-576251c1ba06 c7d578e4-234a-4b03-8f2a-c412b3014b78
582a4860-ecf4-4d17-8714-be6e0fa1b61f 590533ea-3a77-4bdf-817e-aaeaeadc9724 7a42d497-4663-4b8d-9bea-4c2aaad84101 6cf810f9-c2f5-42a3-904c-f7c100e19175 43bf0ea1-94bc-45fa-b2f5-afddbc3184a4
ee7b1f04-1582-4156-a534-ee90475b2294 b16b05a9-4f7e-4b34-ae37-2381ce116381 91e9eebf-eb90-42f1-bff4-6418a6246178 751006a9-b88a-41bf-bc51-8875c4188dfd 27c5f533-85d7-4e47-920b-bd039e4ba288
3955aef3-5a61-437a-bf42-1d77fa823ec0 ce957962-23fa-4c5d-bfb8-5fbe7f45ae19 19d83cff-8eec-45ea-916e-5f45309877db f6042e05-dafe-456c-87a8-b3093a4afe72 625d1f5e-d43c-4ef0-b972-9a90a511dba4
d80898e9-2986-46bd-b75b-8851b4947c2b a075a2bd-0d87-4baa-81b9-781b75c93497 96fb9808-1fad-4684-9951-08292e3ed8ad fe6121f5-ca0b-433c-a5e9-c3d61116171d dd8fa22b-ab1d-4499-b4c4-6f54b04ae6ee
3cff7416-0b45-485b-855c-a92a2b80cb0c 1117acd7-5f56-441a-9188-df94efd4bf2d ab2ddceb-f7a1-4e67-94a0-635cdb2403d6 6ea1f051-da32-4823-a65b-0aa20e6cd67a 51f7c5f8-321b-43c7-abcd-bc8f3825f53e
683252a9-ab11-459f-95c4-3a7ded59e6a5 453f0335-07d3-43ff-94fc-5b3efe2a6828 a46745d2-a27d-496d-a283-0a8bf49fce9e 8a0a0ef0-892c-4182-b967-6c191f7cd03f 85d6234d-d8fa-40f8-8724-db13c6178aaa
45cc2873-55ea-4581-bda0-142232ec12f8 a856f132-5f7b-4e32-88d0-7cdfb888dc7e acf002c6-95ce-4085-ace9-5c27f230d244 c90a36ec-0383-4666-b10d-b7861a2d762a 89953e0a-1bc3-4584-b738-5178d97daf50
bc981ca8-ead4-49b1-b726-21b28c13dadf e2a672d6-e927-4dd1-b21e-a2289c0c311c 4ff673fe-0abb-4747-83d6-97f2b2edc6e1 1d72b41b-59de-4126-9c88-1a20c68cf528 032d05e7-73dd-46c4-ad12-3b19fe515fea
cc5dd8cc-770c-48b4-a7d1-aa42b808cee0 044ccaf0-79c1-448e-a3f6-37fa50a3e63f f1ac051a-3250-46d0-97a8-ada370161021 4f2937af-a1ae-4401-8d4e-16de2e00edf3 68b8a312-c3a0-4bbc-a807-16d96e75d6dd
f6499abb-b7b3-44f7-9e8b-64ef2dc586df c00dab91-566e-4f83-8e3b-9799f0243676 bf13f740-2be9-4f1b-87d3-cfccfdabf156 d5949b4d-6e19-429c-8381-2ce4db74b80a 4c25398e-dfea-4456-aece-c4d0bec2efd4
48e19362-78b3-44c5-b6c6-c2f90a0bad04 369257c6-786c-4cf6-91cd-4350f306c130 2ea20c41-b956-4758-8b10-e47c34003e3c cfb4dea3-5fb8-460d-b0a2-8e8f85272874 058e513f-00f4-4e3d-9568-d5d68b3412dd
0b6510c7-ef6f-4ae8-ae44-63a1b0422e43 db21a2c8-bd44-46b5-9258-8bec2a4c1bc9 35fb4713-09e9-4cb1-a935-8e8c867f9c5e dfdc9c15-e5b8-4a02-85bb-ad2c26620c98 a2d39ac5-354d-4e72-a085-3a71be913359
3ff0f4be-b0ef-4755-b8c2-f33a8ab17697 417823ee-db8e-43d9-8f90-39c1ddef7bf8 ecd0621b-afdf-48d6-af55-f9f513999d61 169dc3c0-781e-4ac4-ae90-cb6e523db45c 477aaa05-92c9-44a7-89ca-ad6507eeeb47
d450a253-e4e0-4836-9987-161990ba3f53 90403b8f-7d26-4314-8a17-ca16f35b1612 d46d7a1d-f300-477f-9ed7-ef0868e4103e 0aed3bed-e999-44bf-a672-870aa7f3ba0d c218aa25-8d95-432a-b257-7475f7bddb30
56585db2-a979-4bad-8177-fd6c2909f25e cd01e437-6e71-40c8-8d04-09506091efbd 4822c83e-434b-4585-9e67-a02cebce6ba4 ca7f5233-d10c-413a-850b-36ce6daa6624 5a0a9a6f-c604-42a7-a656-29bd89563867
2fbace27-4833-4c3a-b6a1-79eeec4627ad 260aa2fe-2203-4864-8d5e-a6fd0141b558 556b1282-d587-4a3c-9bae-90ffb158d89e 20ac800f-b9be-45dc-a173-e437831d20f5 6bd69c1f-935b-4ce2-9db2-cf4f05f9e0ed
104cd9df-826d-42b4-8174-63addebee9df 834a4464-7219-4036-8e5a-d4f28f8067d9 e70e8afe-1b3a-444b-b526-7ea21139c2f4 92bf5231-d1e2-4d34-b705-00ac82030378 279c0989-df60-403e-b95e-384a40ec86c1
bfade25e-28ab-402c-96fa-d57c95389f19 0bd31ebb-bcab-43ea-82bc-eb3fbf8db1dd 3ec27827-bf5d-4d99-a791-826a610639a0 6de13e06-3570-499e-bdd4-4f6cadf69db5 ec377916-4d15-4679-b373-846b22a63f2d
3aec9d5c-6c80-42b2-b4e6-4f944e8cf8f3 7543663b-6d74-4363-8191-a0d6db338dab 85c2e7c1-22e6-4cfa-8ea0-019f4b3fa8aa 73e2c01c-403c-4c19-b680-3305a353ca22 f4372335-1def-4cc1-9f05-f5a6dd6b0034
b98d4545-c27f-408a-b0b4-39a064ed3d43 8a78c1f1-3d3e-47c0-8937-028d52037fe8 71240b26-6fd1-4ce6-9808-b94d3cc5b10f c3731b47-4eb8-4547-94b0-1d16cd6a6e22 7b54cdbf-60f5-4019-b367-a0f7de4eec50
d6e7e007-15de-4697-95dd-42576d609ae7 a83ac5df-f7ab-48ae-bb85-cb3de17383fa 2c859373-6726-4cb5-ab20-98a18ed7371f 85d915e9-ec48-45ef-8b2e-0bad18ac0c26 fcb117ac-f261-47a8-8f64-f3aaeda12b34
0e5627ff-4ffb-434d-a291-069cdcbdead5 4be7551d-7a7e-4681-b529-5166061bbd0c 46a1ab65-7a79-410e-9361-3fed358ed6ed 4edf3509-aedd-49a1-95a4-ca5dad19b2b3 f286ceee-f592-478f-93d5-99b82dbdb0b2
41b22689-1139-41c3-8dea-24ecc78505e2 74dfcd60-1214-486b-9a67-2d3b8f6953c7 1f384c1a-868d-4f82-a8af-70a60f71923b 53de235b-0647-43fc-8646-cc65e903ad18 62338192-fab9-4ae7-971f-e0a44e62fa48
096a1077-fd28-4918-9ad0-8b1798e406c5 dffdb2a1-0276-4355-b082-89b3818db373 1464f36a-4fa0-440d-ba81-8669f4c71bc9 779d4bd2-8843-4d80-94c0-74f83aeaa94f d2a328d0-5480-413e-a8fc-837630aac7b3
e6597c4b-28cc-4dd1-90e3-6145d74ac45f 8e020f14-8f01-4aef-8d79-9c74c9b8650b af2bdee5-b6af-458b-98f6-40cdf485bd16 3e4c7623-087d-4453-ae4f-912562ba58d9 2f1e5097-3810-4e2b-a966-5c551ae5ae40
850e3557-8b6e-4583-be39-9f25e352ed2a fe2db0c1-2431-42e6-90a9-f40495a20f02 c2291cda-8e11-48a9-a159-59bc51487d55 5de430c7-f586-4f8b-9b89-60236cd4853c cbbc0cff-ee4d-459e-8a7f-641ec7a9efe9
077fde94-0c56-476a-9ccf-c1e5b1f929cb 44910626-ba0d-427d-9a2f-4ae0908fa76c f6fe0df7-e380-47e1-a9ce-c301de5315b9 f4cdc5c4-2202-4d7e-afdd-393b39fb43f1 fff8d192-3f50-4808-825c-a965c1b2b804
103656d4-1ca3-44d5-8bc9-55ae3bae703d c6b0f382-7bbb-451a-bfd3-89ad00591f9d e7570ace-bd14-4255-b03e-f5176b473d42 78e530ae-b722-46e7-b5cd-800b5937f311 06708b95-33a6-48f6-b362-18ec60b01cbe
8776bc19-d8f0-4df3-9bd5-dada2462e77e f4bd8c90-4f48-4553-9868-d228e2643a06 24bf02b8-64cf-4431-aeb4-444d43df5ad9 4236e286-05cc-471f-9c98-b8c3a50dfc70 35d45cdf-43c4-4201-9e06-31cdabb38d0a
4d5504c8-d9fd-4c38-91de-0245da9476a6 8306d758-abfa-4ca3-88c4-87e40ecc3aad 166d0554-df15-44f1-a9da-c9c184685b08 837e9bda-fe56-42dc-bb1c-00913f7503fa 80d7241e-76c1-4070-b7a4-6705962c9c4e
8fde548e-4971-4b95-91b1-57c085c7c6d7 9f30e82c-05d0-4b11-8983-20e8f0a81546 dec4f74f-eb6f-4522-8032-3dd465ea3c85 8f3d1e78-187e-46b8-84ee-e31c78ab3577 dbe16437-4106-4802-9824-4bab1df7097c
156537f3-52ae-4f88-ad5d-1bba20d2bebb 744944ae-c8ba-4db9-a8f9-61b655460cb9 20bd1bff-aa4c-4e03-994d-3c9c20bcc3d0 ee018b6f-1556-42ea-aff0-ae0a1ada688f 2260f29c-f303-4479-8de0-aa423e7a17cf
0b62dce4-1b98-4d63-b0a1-632e47348014 ae443a4e-b223-43d8-9635-60f3cd25c108 a78873ff-aaae-4af4-b538-9726ca18312d 94f90173-cf89-46e0-be5e-04489714a14c f5981166-ce45-4703-a61c-3f5a35854b6a
fc5d9af6-ce2e-4db4-bd5e-8b51da6e17e8 8df70566-8848-4e7c-b074-7c7157f0e215 03beb316-b917-4692-8731-7ab79af9070e 06f21343-ce7b-4927-ba43-450fa9c13682 892216e7-ae9d-4e58-b701-bc669e644eb2
38b523a2-42bc-4747-937c-075b9b225cce 05b76feb-80b8-451b-a427-7941f44670f6 97b29114-a98b-4f97-b424-59ce5d08e214 14647624-241f-4883-9e76-abbe0f35e256 dbd484a2-48e4-4575-b141-50fa99c935d6
79709946-2abe-4a85-98ea-846e3756da9c bea3d307-2f47-49e5-8fae-dda48fa0b231 da9f59c2-b795-450a-9796-8158f4b961b7 d1674358-ce9e-4ec9-abf0-a334e20305ce 5c692f8d-de7b-457c-b874-9a9d172dd681
ff573d82-79fa-4cf7-b15b-68563e0c0b38 abe6653b-1103-469e-b1d2-36980c17865c 2d8cb682-d7e9-434c-994f-404457ba15c6 24830f87-8011-480d-90a9-328cc2a2bac4 bcff5b0e-cc0c-484a-995f-1e558f113fb5
6045b99b-d184-4132-9331-c22303433778 28d45259-fbd7-42d3-84c4-2e0e9714abb2 52d06b90-1b8b-450c-ab8f-66f4fd486f28 f817383f-27d9-468a-aeee-909dc8d26fcc 1b6fa58f-3b9b-4fe4-8961-30923cdfa129
bc90f3a5-135d-4055-bead-9cac7c56e18a a4826291-ee6f-48b8-a7f2-fc08188a7c41 91327b58-2d29-4333-80aa-bd5f1e8ea464 dc6a6b42-b2e2-4806-a3ac-e5c2847cf1fd 599e7d8a-666d-4447-afe5-26d702d41926
7177a734-0faf-4f39-8571-53fb0fb1e4f5 c08efe43-701e-4170-b722-3685df5fe677 a9c3a983-e350-45d7-b18d-635d8f62cdfa f4ef07fc-2d4c-4696-82ce-c1278c4a6551 d3e96682-ed8b-429f-9dda-875a5bccdefc
4fc905b9-f51e-49dd-8c79-b2fa002f97d2 a907c0a3-b3b5-4f2f-99e2-83ec9ca41477 0c6d41fb-feb5-4f3b-a215-44d7504494d2 94ed4910-5dd3-4618-bb81-60a5992f39e3 267b8299-9d55-49bd-9cb7-0206e3a3dea3
4c96048e-9e7f-47c9-84fb-487e7f7ce7a6 ef5cfcfc-6a42-4c09-80b2-a2699b265381 04846209-e858-4bb6-8e93-44d3e4513f71 d63f9917-2bef-47eb-8684-63481507133d 0a033069-1f8a-4d0d-a9da-2e63f0b9b567
9dd0856e-19e1-4906-8d84-677bc7e46d8d 3ea2650f-7fb2-4859-9a34-a82029f4e2d8 99df4bf7-58a3-4d55-bab7-6cd06f49a141 32aafb9b-aecd-43f7-ba0f-5c7bea00a6d4 5845dc86-e9bf-49db-98a7-112ff1c5289c
72fcf4b5-72c7-4481-bd88-050a99552e78 2874d674-ea07-44f3-bf3e-b5bb14be1427 24dc1b32-8ae3-4564-be3f-09563de3ffdb 4af8736f-22d3-4094-969a-d13d58f0e3e0 c9e3a620-5eb8-4565-adac-0d031fd1e356
964cbc6c-9b3e-4a02-9f5a-86223305e276 32f34a69-16b7-45e7-8337-dc417a7619dd 88100987-b04a-4e1f-8d86-8e90afde8e93 10a2b7ae-cf29-47f3-a948-7b2010e51efc 79c95a6e-f8eb-4919-bd35-4c2984982211
4fa8a5ea-b69f-4170-8ca0-c8275096c2f9 bef83176-d64f-4d04-b4b6-eec4359deec5 ce23b3f4-e640-4dc1-83cb-40657aa06cbb a924a70e-b613-4fdd-9f7a-fb17ea245e1c e77fcc83-fec9-4f8f-a5a7-a507c9742482
53efb51d-517c-4f36-8fec-a384669d3127 e7766726-6617-4fe9-a633-1165759b22f6 8a20afc6-c5b3-46d6-bb2e-bb264ecd5832 37c9afbf-b0ef-4e3d-b01b-aed49cd1835f 119a89bf-8ac5-4a7b-8995-0632bbc81b1e
a83b3978-176a-4108-9e9b-033586041594 b8dfc7dc-f068-4579-af76-d96c8642e33e 804a5a10-defd-4222-97d2-3dc68e8eb6e6 3fe9bd88-9eba-48f1-9102-32b932589166 f5f0d75a-bf99-455a-8368-11ae07210c3f
f3c808d5-8fd4-4d6d-8fe5-24d1f91c4381 8566b2fb-a97e-426d-b4fc-2b5065a2aa83 c90ceeb4-7698-442c-b711-2833ccf62328 40ebe8ef-1065-496b-9333-20c74488a54c 16aef5be-ffba-40ba-8619-a26a3553e099
1d9a1b1a-c5ec-46e3-8351-b8efa7406d98 518dbf7a-f6aa-4d00-87e8-17eca1c5e2d8 eb69dfeb-a2b8-4b84-9d0f-68c88d32ba30 2984080b-fc07-49d4-bef8-5ee970ddbdac 8f619c71-2094-4490-9b9b-e9809361f03a
3bde7230-489e-4471-b0c6-d11c259b53ac 81fdb2fa-4ea8-46bb-a166-05bb9a500a86 d54c2073-30f2-46cb-ae9a-cb9cea07dee1 bcdb7439-4520-4c9f-9f65-df9c67a67a13 818c92f0-bdc9-437a-b9aa-33f0e7a1a52a
eb3bf923-6ea3-4a24-9d3b-004649cdc964 f3874d86-082e-476a-8140-77f868d44e36 e0fd1c53-9727-499b-9146-f83723b796ff c6214b8d-0ce2-4443-b419-49923910cf72 f5a8f185-c93c-42c2-9a4a-07fee1a080e1
61030887-84f7-4411-aeb0-255d4e7673b9 e180ce36-8f08-4082-9c22-5370d40d9c8b ac47a3e6-02a9-420d-b1af-514f0029cd13 3d68fc14-0080-4836-b5c1-dd632b345f70 87bc3a27-a375-4519-a9cc-d3ae4b9951ba
a905ca4a-679b-41b4-b158-5702a9f034c0 04adf6a8-c4ad-45ca-9bdc-fa779d3bbc43 e440fce3-d15b-479e-a120-978671e41b4f fd340ae2-e740-4e6a-90c0-3d249d0a6bd6 94c801e2-89bb-4ecc-b7e5-ff73ff62982a
7518c76d-45dc-482b-9ce8-d3da28692a2f 3919c85b-3185-4e13-8b17-adc384979b5c ec5ff446-2a16-4c83-bdf7-2660058267cf f97609c7-4b42-44a5-a287-e2537e181557 83bc988b-74a1-4de4-864a-0ed1aecccfc0
fdbad6d2-5122-46b0-a7c4-78748d8822ae 5dff2632-eaec-4649-b4a0-124328ad74b7 889ca726-bfa8-455b-99d1-397213965032 7a644d93-8148-425d-a753-0845a4c65e7d eb6aac39-ecbf-4477-894f-9e48af678db2
53100fca-53b4-44e3-befc-bd09f02ade5a f4685e68-e124-4430-a1ec-ea0a1b4420e1 cfecbcfd-7f1b-463e-a9f4-dc8705fc56c8 37bd0ee8-ff7a-407f-a5fb-0f744c06babe 1366c322-f001-4460-afec-37538a3e91cc
436695de-7636-47e3-a363-42ecd152b40f 1dcd0b18-31c6-4826-9fa4-f0a7359c48fb 135cb2fe-4ffc-4910-a79f-8ca719235ad9 af93f9ee-7f68-4ea5-b605-00386ac78f9a 1ed29d2e-343c-4ce0-b96b-8e2fd0e64e61
4e58638b-786a-43e9-8ebf-3723d55baba9 bbb7dcad-aed4-48c8-91fb-b288b04ce362 bccf29ec-546d-4b10-9ef0-ca90e4bbcdd2 7da3485d-5c65-47a6-b177-ac3af43e5860 c3d7811d-5458-43d9-ab8e-98f6b77538aa
5345f003-3e22-496d-b349-58319ee0b39d da63a62b-c745-4031-b97a-105609b7eed7 38c9e3d6-8057-4572-af6a-f1cb0581b631 38801268-a901-4f44-8bc7-55e2150a5b34 246ae762-d90e-4aea-9643-0530b7073d35
63082f30-ea34-4e35-8a98-508837d40e03 938d7034-ce9c-44f7-b236-dc211a8d71d6 232160c4-e41b-4b1e-8a21-5ab4af0a6a87 037d2d3a-1a4e-4719-b2a5-931dea5cb8e9 84507494-4e39-45d1-a4cd-7fcecc22283b
b4a95f10-ddcb-435e-9b23-f3c80cfd256e b9693ce8-7215-4db4-bb4f-791a25727962 bf3ddb97-aa1b-4be4-900c-526cc59be9d1 09665765-b5c4-4411-9545-898b3ee10c8a 02e61446-2377-4373-bb92-3eb42ada341e
69c40b6e-3b24-4b65-89e8-d157894975d9 18e92fc6-c5cb-45ec-81a2-3adb4485689e 1e3215a0-c297-41c3-9734-bbf70ba76318 ed62de38-14cf-4fcb-988b-18d497ca1225 69592b27-d376-4abc-8301-4a56e71f69ee
0913114d-9954-4380-9bfb-6957f3be67b7 a97127ae-6516-4d05-9db1-0269de7bb0b5 a67f66b1-aa42-4a76-a3eb-6933edc9aed7 f59ddc8b-a2a4-4dad-a076-9f8077a38cf3 94f06de0-308a-437f-a0a1-f2b9bc9651fe
3c7da961-8e7c-4aa0-9533-c70d7174e145 436cb0d7-69e3-4d2f-8a9a-0e7d05fbc77a 115d075c-1767-42f4-a0e4-381c03f46074 a3d5c898-11dd-4a97-b338-4468abf17d94 ad0efc14-1bee-439a-a891-924c1f523b1f
ae9d11f0-e704-4f64-8359-67febf122f3f e1ce3836-01fa-431a-82ca-efa422165783 bfbf69c9-4564-480d-a938-e7ccafb59e27 ce935f95-285f-4db3-8e55-385e875c265b cedd91af-cba4-4513-b0f6-dc5c5628bae2
5eeab8f3-053c-41ab-93ac-55817fbaea28 b534cbd4-e7f8-43b7-90f3-7e4727f5607f a380f17e-0e46-469d-966b-19b40cf2adeb 1ca95f21-5449-4ac0-bf4d-3d7962b12306 a928a0fb-1f93-44bc-a993-4a232af9c149
6d7a2313-92a8-43c0-b8ca-8a255c9dd6b1 a1e341a6-ca7f-4302-a0f7-730f1b091965 353bd4fc-82ff-42d9-a886-4ab735ec87d1 8b554843-0640-4799-9e4e-e61ebf62948d 6fb92a89-e3a8-4451-92a0-da837f02ddfb
7da0547f-d8a3-49ab-ba68-97e8bd7e38ca 53bf63ec-e5b5-44a0-bd63-0da1fb9574bb 800ecf3d-59af-4b92-b22c-d23dc8054a21 86cfdd06-165e-4c86-8511-27c8f9929a05 fb3a7e6e-4f9d-4150-9a21-02afd590523b
3ea990a1-1313-43cf-9316-2719f5b1ee99 a26b842c-8b29-418f-8836-9c5bf6c11b91 7b0d8856-8600-46a1-8eb6-5b18bafd3975 cd11f649-fc83-4dbd-9166-07c2276b7704 ebd22e70-48a3-4f22-8854-55c68b9ea714
1823a938-cc45-4ea6-b165-8ed07f8b958a d959855e-5860-4d90-a31b-cf1b83910aef 73cac547-4575-404d-8d09-e871ed04f455 9702ec16-98ab-4d44-87cb-eb8324066b31 f3c24b7e-18fe-4b74-930b-73f924adb1f4
96d16c22-108e-4373-b64b-f55696bafe57 1bb86ee2-8138-4be0-a8df-f53dca701498 95fd7692-0e26-46fa-b18a-ae0c94f3d3e6 4eebf14c-40c6-42ac-8429-a31dcb286a2b 1b895974-40ee-4541-89e4-8b987cc80d84
f91fd01c-a39b-4cb7-91bf-f89374a931d1 5a626d31-0d6b-4877-a1c9-21ecf62c68ee 6f9fb588-48fd-44bb-a0f4-11383b80ae12 cdc2f438-4343-4ff1-b58a-7d45633432eb 9a83a325-fbf5-423c-bd6d-87e367af406e
0dc68431-e151-43de-a82d-d1aef952979c 544dc0c0-9d9c-4967-b77c-a2650ac2b060 ed85fc45-1a6c-4a2c-bf44-96b066ecccc5 cbedc838-f85c-4c02-bbb0-b2f1dff7375a f5bcbe12-7274-4db8-b9c6-a221c0c9aba4

**SEARCH_NO_OUTCOME|queued|X1_NO_CODE_INDEXED_COPY|STALLED_PROVIDER · 5 UUIDs**

6e7f10e1-d242-41e7-b1ef-f75c1b458b40 b7a5f7dc-94fe-44b9-9533-0641b6cc19ed 2109ea6c-4270-4c03-8958-8d8aa179c962 74a8651c-b3f5-4dee-905c-975d421680ba 75baa499-9631-493c-9b4d-31e21d66d5b1

**SEARCH_NO_OUTCOME|sent|NO_URL_OR_X1_FACT_IN_EXPORT|PROGRESSING_PROVIDER · 2 UUIDs**

feb3eaec-beaa-4605-b72a-f89488e3434c f05678d3-6fea-47e6-8afb-ccc0e8155fcc

**STATE_CONFLICT|blank|NO_URL_OR_X1_FACT_IN_EXPORT|not_B7 · 3 UUIDs**

0b78be3b-df99-4811-8a27-a7fbc1b5ff8b 9f326a59-ae54-4e6d-ae32-08f38f0b017b d24b2581-4a2f-4e4a-a170-627aae4bde30

**STATE_CONFLICT|found|NO_URL_OR_X1_FACT_IN_EXPORT|not_B7 · 62 UUIDs**

86ad47b3-2a70-4118-bcfc-d47aecefc02a 76d5f81a-d29d-480f-9a8b-ef94eee9155e 102f717b-1dfe-46a2-b6e7-c4e23d11118c bf9bf458-0773-480e-8488-d11d31f133a1 0300544f-c631-486b-b2e1-daf2c5b8ffa5
31cbfde9-afde-43ed-b936-7c0a4836bd35 a2cdaea3-e7c6-4543-a134-869b004f1a64 f8c5a410-4db3-4c1c-bc20-e661ddf43428 627df5cd-0fea-4f41-b695-2bc49fc9b01c 6cce8b52-f2ec-4284-bf60-93e25f87316d
7d9ebc01-dc7f-410e-8fdc-4c11d3bf4895 11ba0460-fee5-4856-9b5c-8be4f164cc64 468d84a5-bcd1-4c31-9b96-ecea0996ad55 446d0aef-4e2e-45ce-939f-64bae1b412f3 e333ce57-2680-43d5-8f3d-bc339411026a
da873a3f-4b67-4ec7-aa6f-9edc9e3312bc 389b909e-d34e-48f8-8108-32a359bbeace ada5d3d2-9342-4122-bd33-85ca1ed45c27 224c09cf-5c92-46b8-93cb-b6fbdfac898b 4e9d313f-e92a-489c-83fe-69930fa3fcf5
2dc96300-ffb0-43d0-bdaf-d998c8c8043c 91cf83a1-ba71-42bf-8ed7-a6e03d6074db 733f4f7d-e4a8-497a-b145-8ddbd3f71e12 2fac96d2-97c5-4911-a48e-ea7eeff4f448 2d03d436-7977-4366-8b48-598105ec177e
0327cc20-171f-4d47-8fa6-459a9b990ffc 870e22aa-5962-4fa6-b19d-498de9b7af96 9bbb9878-b2a2-482d-ad74-983e199f99e0 663782dc-3ce0-45d6-9e5d-b2feb510fcef 2f12b2e2-5e4f-4c30-9851-3e923cf2271f
ea98098e-31a8-45b3-8f14-0263b04dc459 f5a22adb-1bdc-4f26-aea0-7807e29ad1ac e6746891-6e0c-46a4-b2d9-2fd136904600 26a8fd4b-8801-4dae-835d-8417005b2240 e21113c5-cecd-4520-98c1-d628afc7be44
ba37f103-7fec-4239-9667-673f05ed143b f776d457-809c-427e-a86a-cb61b83483a2 7c9c4b76-894a-4577-b229-3eef68f78643 485e05be-f4f8-4bfa-93c4-5c616c8db825 01aef5bb-b4ae-4b2f-a89d-b7c1de0fc7e9
aceb807a-b641-430a-8eeb-1ba3ceb9ce1d a76f1648-43b6-4e34-9611-43d9be07e4fc b2f585b3-602b-4c63-92f0-a71982d9bbc0 b7e0e645-dd29-483b-a818-7aae84da14d8 90fecb87-7560-4bb8-95b6-316c32eec4b2
46bbfa1a-7f77-44df-8373-670174e8b81d e8593075-6328-42f1-950f-8715fb652dde ab6db698-a5b8-4419-af73-da0dc30a2aa2 54c2afb4-2610-4010-80fd-2ad5115b53e9 b7bccdb9-a202-417f-82e6-b3e48047c65e
37362f2b-0a99-48ee-8fbd-88309defe368 afc75f5d-8378-468d-a1d5-e810a9b08144 8ae02661-7f12-4354-a9ed-5b9acbea13a5 4109566a-9528-4e4b-9bdd-6352a13b07a1 df2c816f-9044-448f-9eb9-7ae68fec5c84
5dfecdac-65da-48ea-bef3-02adf9edda92 9422998f-32a8-4ed1-af2c-5b6b040fc72e b6dc937c-cc21-407a-bef3-c6d3d541b2ff 555df094-6290-4ecb-bf92-ed9cef4a0962 1680e415-e220-441b-b662-6af96866c5eb
cb52cb28-cc7f-4813-b204-b38bb345fbb3 33129a32-1c86-452d-b7ef-b557a2ee4c1e

**STATE_CONFLICT|found|OTHER_HISTORICAL_SAMPLE_UNPROVED|not_B7 · 1 UUIDs**

4900fe70-ed2e-4fb9-bfdc-eeb305ec69d8

**STATE_CONFLICT|found|X1_NO_CODE_INDEXED_COPY|not_B7 · 1 UUIDs**

2300f1a6-bc73-4d65-ac1a-e57ff469c0d4

**STATE_CONFLICT|queued|NO_URL_OR_X1_FACT_IN_EXPORT|not_B7 · 377 UUIDs**

04eb06a2-c0e1-471d-9aca-30df14c24a5b 9075b06e-1f74-4223-9d72-897d6ddf7aec 7882afce-366f-4031-a67f-6f133348d747 29d7bb90-dde5-46cf-9e80-e61a02c3c0d8 a4e24e76-84eb-4b33-87c9-9e87903e8a1d
a56a4a0f-41fc-4b08-933f-9c5d911bc205 747d6c27-5969-4d3e-a092-8afe5bb8c59f 1afc288c-705d-49d4-ba57-1f5e62b74c45 d5cfa775-40dd-4a3f-b2ca-2286d4198db0 fcc2d4ef-8a59-422b-98b0-c8e4183ba535
4053f25f-bd71-4ab3-bc30-adec590a7442 81ac0c77-7f0d-4caf-9c22-35c0f756d916 98baaee5-fe8a-460a-af6c-d530d2c57bb7 90c34e3a-abcc-4746-88cc-3c11bec50608 b83a1ee7-afc9-4f51-8d8b-37f3bda95ac5
c0083d2a-70e0-4613-a2b4-31ebb289abdf 181ff5c6-daab-48b2-ad39-6c5409729f3a 12c0993a-2e81-44c3-9890-982325f95e4b de9cba2e-71b5-4f1a-91c4-9f4b3a37a779 761170d5-a4f1-473b-98cd-d4e2f5c655a6
fc98a7d9-41ed-40d4-9496-f11dcda0b6d1 5e826a11-bf9c-44b3-987f-15f3c6544616 6e2b091a-4850-48ac-843c-2263fb80c8c2 741b85c7-3c91-473a-b878-baa5493f8c8a 5439e33a-80ec-45e5-a47e-d3eae4c483da
370a0088-f020-4012-9535-9a4da3b5f9a3 a27ae96f-3d39-456c-a1d7-4a6548134644 e926e38e-fd07-4a5f-b491-456fd51e3641 f46df3d7-f0d0-4185-990b-9a58e2a664aa 2b6c7da1-9787-4dab-b506-d1367d8c823d
7f5dcc1c-b033-4252-b89b-3cc7df4697e7 fa60b7ee-db8f-40cf-b36f-eecf5a0f0005 5b71014d-f5b5-4f68-89c4-f6b7afde5840 a0057e8b-9e2b-4831-8823-968193251dbd b5812f30-95ae-4eb6-8585-12b2d55ac97c
3867647b-3ba9-4506-8dc3-7477465d4e52 cb2dfe89-d8f9-4f92-a00f-93ba40be34e4 d5b3ac1c-98b3-4e62-87a9-ee00e22ce3ea 36451450-2997-4a88-a56e-f3ff34337894 ec49e883-9768-420e-b491-9253e83cfbf2
d65b7648-8fd9-4d1e-895a-e7603b3cac47 4a8b8766-18c4-4197-bf01-6866b15a3200 f488cd2f-0c8f-4e4a-8679-203f82b8e630 ae838acf-7812-47f7-8ce4-04584bace092 ed65d1bb-d346-44d4-a434-bf16b7f6c4f9
24f43f83-a999-45e0-ad4c-b71dd8029dae ee63006d-49e4-4b8a-abc9-7fab00bed9e9 7323c63e-5f12-4813-b72a-01b56aacad3c 7a476cbb-53d3-485f-a72b-865aad2b4c66 53bc6d1d-423f-4542-b20a-91e6727e3f05
14374aac-581a-41e3-a867-1ed36f29edf2 8eef7637-67db-4073-958e-71b2a0a19dda 9a2a19b1-4f51-4499-83a6-2181b31b69f8 d9afc311-a362-4a03-9548-b47620b85345 f183ffc9-3954-4672-a758-0d56bfb44a2c
880619fb-560b-4b5a-a6bb-13cfd36a584c 340ae1c0-a73e-4da9-b34d-f1177779d6e2 a7b7244d-5871-4877-ad1f-5b0256d3cad0 df62bca0-dbf0-4e5f-8449-a3fb9bf17d2d 186e5a82-95ef-497a-9d1f-e6ec22ab6a06
89d56d09-08fb-4293-a5fa-5f80eb7cde9f fde010cc-d6ae-427f-8f4c-1be3efb021ba 0ea7214e-b677-45e3-9408-4f56c5879d7c 9dfff6d5-9fdc-4b7a-9ccd-0152ab11dbd9 2337c356-cf0a-4704-84f6-4d561c37a424
9fd16e23-1a39-497d-8224-c00c70de0351 52a4baf9-90b4-407f-a1bb-e30566a29551 776f74ff-9b6d-4056-9a98-c6c2159f2e26 9c98cbd6-7621-430e-bd5f-36d2355f4f67 dcfef2e3-c52e-4aeb-a798-92b71dd29193
0734c45f-5452-49dc-b87e-b55a6340cc34 30094dda-df72-4119-87f1-c72822b9bdb3 e8331c31-c125-48fa-94ac-1a9702536797 33ce1e68-cc04-42d7-bf85-a62f7e096432 4c8af3a4-a3ed-4bd4-950f-9f3a03905d3b
ee0987cb-ff10-4bde-b6f8-7e39e89446e1 f1c23bc8-b67c-4af7-bb89-a79a4a702180 ba3d70e6-126e-4d68-94a1-a711fae4a107 f87cd06b-6ce8-4969-b1b2-56103946a6a9 614be2ce-6f22-4eba-9c96-e01a5adc9925
471c7173-51e3-46f7-8950-d63a6919c2fd 73933ea8-2d8f-4133-8874-fb6884e23755 ab7c12d2-f8cd-4164-a40a-f8c139afa120 da7e9cda-add5-4c94-8b03-00fae22a945e ce99bb81-c36f-462f-80b7-464e6874d877
32a32c10-2b99-44a5-aaf4-fd5698ed7a3c 739f3e7f-ed1d-495d-a809-d37950579a53 fb8dbcbd-9c4d-4f38-be4e-05f0df295608 4890169f-541d-41a9-8239-c9224ad4035d 0a80bc4d-1c88-4f66-89bd-713c1dd64f8f
84e13080-0d46-4605-a855-036cdc3f0f66 9050d1df-6694-4f12-bf33-b88bfbd3f61a 8c877da0-6553-4ffc-ba29-e356dd631e5a 4d9efb60-0191-46b9-acbd-31e6e536af7b d95c97bb-0885-4acf-8a95-a1823a76cf0f
ab31aab0-828b-4f2e-91f1-11c982c3966c a2695e50-2e20-4144-811b-077abc2e5477 8b8d4bfc-d317-4826-aed2-49cef0b393a6 a8f8bdee-ded9-4a6f-90f6-aa6a380de0bb d3b1242f-5b0e-4246-8451-ef370e8af274
5c4eac3e-924e-408a-ac60-574ec09f945f 03245344-b0a5-4802-818f-394668b31fd1 a7b92ac2-fa8e-4b0f-b213-70431894549e b51d605a-c3ac-499d-a9cb-d350b8b39ba6 0190d876-f91f-4539-87b9-5220dd8ccd07
70d18632-a3f7-4bba-985a-7398f182cbf1 26f1cab8-223e-47d7-b33f-fbe4296c5529 fa0254aa-7444-4288-ab0b-f1201f2b4bbc bae34511-c53b-4e35-8b1f-cfaa663c3a9d 451692ed-bf78-4cfe-9ac9-425a2c64ea89
ab13ae55-7515-4d64-8838-c1a17d44cecf e3a26547-d0e9-4478-84f0-948a2b8f2d0a c8d2f520-774d-4315-b738-994cd1ef0c5e bc4f7d09-89da-4fc9-bc41-69d111961eee 049d40fd-48ef-456e-abc0-e743ec67620d
0acb19bd-712c-4fb8-bd36-9edccccf82c9 d5b95b9e-4252-4da0-98a3-ab84dfb5ca75 10fd57de-2ac4-402a-b8e3-58a3825810c6 abfe526b-d88c-4131-8e2c-e6960f91a3b0 0bdf00c2-085b-4adc-bf2e-2613e01f7f13
ee9a7498-f009-4872-820c-70a721ff946e 83c6b01a-9339-48be-87c9-d9aab4b45455 a618b831-502a-4004-8efb-9b4c51ecf3bd 5ba222c8-4c89-468e-9103-b7faac7530d4 4e55feca-9cf9-451d-9c80-54dde7dd3286
1303815a-864f-4027-b918-f46a90ab83da 072ca1e0-ced7-45f7-b83b-0fb3b350db05 a93d05c4-1b90-4473-8d81-425386951ff5 9b837187-de25-407e-b09b-879f1a8ed158 b42f666f-d413-47f9-a1dd-e2a91d20d000
ea571350-c595-49e1-8ef6-8b543ca0b02a cd5b91aa-e8f3-4f39-b076-511c4dc1a5a1 d5ff701e-8f1c-409d-8701-ce1fb7d1ac79 9c08bbe1-1b84-43e0-91e0-2579fe0c02c3 2d5d9feb-58a6-4796-9a22-ff645c5acdbb
03217d46-149c-407e-b81c-bf6b09fe7c0f 72c884e2-b9ba-4efc-9309-de45370f32b4 885b31c4-9334-49af-b487-a7c0bc691d11 aac8cd20-a05e-4d16-a017-16a1fb347508 7d31c959-1351-4f88-97d6-7dd212cb67f0
6f1fcdc1-ebe3-4687-b94c-a532ffba638f 5390c42f-aa9d-486e-af74-d0acb4cbf06b ef75e826-82c9-48ed-8265-21f3b47f67c4 df2830eb-e4c0-479f-9ed2-02aa1e914125 0d556770-56ef-428e-9b40-07da385f5d57
9088a63c-d1c9-47d5-8fe0-c343de93f13c e1b0e01d-6195-4121-8907-b62190774705 fd6b66ab-2205-4720-841b-9ba5a8c6be9e 33cbb93e-82fe-4772-85df-1731f26cc269 5b03ca0d-b9a4-4eb5-b2a5-af0da09aa49c
a7478091-a746-429a-b19b-90c4e3409ce9 cf384b1a-8c90-4966-8799-d3e8654e5fe7 f7714883-d805-4492-a38c-ade7871ccdf9 1e8e17db-0da1-4264-925c-fc3e34955e93 f99b2680-2dd4-4a40-92b7-7d9b61df8699
58852165-4baf-4db4-aa99-8c28b595b377 6eb6f0f4-fe63-43e2-a8c3-aab0cee79143 e4f4b7c2-3954-4bd8-9cce-91f1cf0c1fc9 16728f71-68a3-4b01-8132-70f47c5b5f5f f00887fb-8eb3-4f15-b305-1e870ae4504d
1388727b-0e9a-4c83-b89c-54f23a9577d7 dde8fc4b-7922-4626-9b14-407297411f5b d4d8bfa8-e739-4d91-af88-5d078c28fee8 2c2fa407-af64-488f-99b4-f79e2bedbd0c ffa414ac-4e61-4bf9-8ec6-4632172b0550
367b2b7a-30a6-473a-b5b0-829aeddc9653 79af0f9d-29c3-450d-92d4-1ea62a440a3c 14ae57bf-f5a7-4d1e-b9c2-512421af0f05 dab4bd7d-3e0b-42b7-a7b3-9e2951aa2533 938a648d-1495-4021-bd99-daaf0d67b4ce
21734c59-c39f-4eb0-b729-66802528274a 77262808-79d4-4252-891c-72bcceec681c 8d660075-24a9-4965-b0ca-429a78b86ed1 811780cb-dafc-4ced-b317-5922e27d6410 69476e72-8f5e-4ac4-9d07-1c11aeb0528f
053cc32e-015d-4410-aaa3-cbd905ba6659 7660879b-bb1d-43b0-b415-3581c58b0e28 dc92fc32-51a0-4997-a8ac-7eaeb70e88f7 af89f21c-77bd-4dba-82bb-1d979d09e863 00d59cdc-8d76-40e8-8038-40032861f17c
303a9241-1ba7-4c45-b2c8-6c1396c5c41e fdff456e-61f4-4d91-8937-dedf1579111e 60a8991f-e5f4-4340-a609-0aa10588e8a4 9a61cf9e-07e6-427e-bf44-993bff27c885 6e44e52c-5274-44ff-a8e0-c2cf454dd2c2
6801c7a3-0102-455b-9d1c-81cbb6dbb7bb 24f36831-769c-44cd-920f-5fef4d8fb913 79822be4-71b2-49de-bbb1-e45cd64750d4 98f92ecd-99a8-4fb2-9dab-4fa94623d56b 00900ff1-191a-4fd5-8bef-07a0b8b91f09
c7157814-3712-4990-a358-c6b298fabfc7 521e366a-d928-4c52-b381-8626e4d910ee a0a7dfa6-858a-4cff-b549-e554c5580b15 ea49d61b-b6be-4369-a442-141d4af595d8 edc9107a-2247-436b-984a-fd471e2094e1
2609cc52-bf43-496d-8de9-9b2f63be3d63 ca4cedb9-1def-4f67-8796-be0ce2352d2c e3758fb5-9f9a-4517-8780-3e6b8e4ae662 ca28e121-c98d-471a-8b55-783c7a10aab8 13cc4dc8-e990-4a3f-84cc-23db1f5d32e4
3d1ebbe4-107a-434d-8457-6c39a92ed621 f341aabb-13f6-4542-b52b-3ba9a6a114da 2a13a5c8-49e7-43c3-ba55-5b122c725c9c 6d3c0e79-c30c-4373-9656-970bce339814 0b67996d-fb41-4697-8568-9cbc393cbf03
92b7fd92-a0eb-4e10-af13-a56033a2633e 2e29d877-5110-4cdb-81a3-03fd56490fa7 77f60e25-40f0-4dca-b7bf-5b37f44439b4 e8552add-51d3-4f79-b40c-c70950812743 0a7aa19b-3fec-45b9-bdc4-dd85d94367ec
c45cad38-b4b1-47a3-ac11-54bf59cb7e39 67793920-6aa1-411a-ad7a-fa826e8fdc49 f332710b-1088-4edf-8c0c-053c7490db64 aed67b70-4c25-4c2e-b3d4-3e1d5c75abdb 985c7e5d-2d36-4a3e-a832-11275eb59266
2696f316-99d1-4e2d-ae62-cc8768564cf7 f19ced6e-1f54-4396-9b5c-08e8045e2b27 d227478b-059a-4222-9cb0-eed3199f8636 3de9c4a0-deaa-4bf5-beb9-8f2969818ad6 fd840641-3b4a-418e-81cd-b8e833def353
f2c3ac09-6a69-445f-8898-03613a3fcf5e f2e28cfc-62d4-4f0f-983b-617941ab7de5 5b628d4e-94ec-448d-8622-fe9ca37aa35f f9e7bf23-5156-4189-b1e5-fae8190be865 9e7805aa-a555-4ae2-908a-506d94116cdc
bfc1a9ff-bfda-40ab-aa15-bbb77f88b626 a708f96d-9b11-44c4-9d1e-4d4b89d3db71 423cbb2e-adab-4adc-aff3-bac9f3b9ef42 7c8a53c9-f637-4bdd-85e1-42c4c86b859e 33be54f2-af03-4d73-8831-6b6cbc76c9b1
082630c8-25eb-46b1-8122-bdc9936db850 68de612f-4625-444f-b9e9-89f1c00b0fb7 23b1e67b-30b7-44a9-89a0-93772b0c3e6a 3413e517-cab8-465c-9cf6-6401e910d866 35218f5b-020d-4ae0-98ce-ff9916e938d7
e445ec28-896d-4cdc-853a-d20ba5a12b1e 354d78e6-d0ea-42c7-a351-8f188217ad37 173e9a4a-86e4-45ed-af93-4d3fef160706 bde36414-982d-4ca2-96d5-b98846a2158b 34523c0a-07cd-4c12-bd23-492cdeec0979
1d4e74b9-efbd-438f-942a-883b802f0c64 f351e5b8-861f-4b28-bd21-b27c331298d8 b9e3a942-53db-4765-b587-7fa637b55a48 35f20fb8-9da1-4a2d-acf0-d8248303517a 34f1f496-42ae-420a-a763-e67d3a561e39
347569da-1596-461f-811a-8c3caf827f7b 50ceb9ca-1ae5-48e7-a4e7-13da87be567e a8524911-1d40-4793-8cc7-e521e84ea3c1 32ba3cdd-0aed-45eb-b334-c43fdd6a1a61 20639052-4613-43b7-ba30-2e1a4011928c
86152402-d4b1-45ce-aa0c-511adc265f1e 28fdac14-83b6-42c2-9aa8-addffcbb8e62 69fd6d4a-6ac6-44c4-bbf9-7a730be7fe51 31ca50e3-0dd7-4b7f-ab2a-65cf997d4d76 914a6a78-08de-46a9-822e-eb2646f0dd53
9e7dd244-e369-403f-aea7-de6cca24cb33 e23f00f9-e9f7-4ada-b615-b23d40039e2e 295ce27a-a652-41fd-895d-f07226cef0ca 36dc2321-819a-4894-90fd-080ced5d53dd cb312326-89dc-4364-96fb-67c2a86403f7
5c26724d-e46f-4f57-8e6e-d1aa24474c3a 49aaa032-97b3-4015-8d1b-784b0c9b543f 3e99d324-e454-4ff1-a393-a05f48982405 7909c1a7-2dcc-4952-8c1a-2ec3ba51a0a1 c2cdffae-587a-41d1-88f5-a7458ab18ce7
eb68f14e-83df-405a-8ef4-c7608dc8ca8f eb0164c8-8eeb-4923-bc87-0a0caaa2010d e7e9f4f8-8a60-497e-bc9f-0aa56bcda585 945069b7-80fe-462f-b20b-92c8c7e2c325 26fef82a-f2f3-481b-b6f2-4e69863bf618
91687d85-3e67-42e4-83fe-ec06610ecb10 ab3bc488-daef-456f-a6f6-e6b5857dcb57 3260032d-80c3-469b-9e6a-ce2fc82b6803 a1806c9d-dbeb-4cba-9b79-1f59c2be1ebd a303e8f1-5103-4709-920e-517507845aec
e4075544-01eb-4d2a-a0fc-16f28091a4b6 ab6154c6-ee52-47ac-a98e-880f93be699b 8f67fb78-ad0a-40c1-bec9-954a6973e59d 3f126e60-1867-4315-a283-8775502f097c 80b65480-7746-4105-ba60-dd5996134000
56ab48dc-f8a9-432f-8329-683042d11c98 7486b19b-dcb6-4e11-b822-7871f9bc70f8 3f8876c7-5ffe-46dd-bead-189269d36252 72fe97c7-0ae1-4e68-952f-7a9bb2eaad83 d381eca3-3f7a-4ffd-950e-50503c3c7a4c
f2b1b4d7-1670-466f-a4ca-47a60f0f30e3 245b5b3c-ef4c-47a6-bbcc-70230befd6b3 cf774e35-f259-446f-96e8-cacec8e34828 24d3109d-ae0b-4008-bc8b-61810ed8a62e 41d05a24-ab23-422e-888d-e76242ea989d
cc428591-a7b6-47a8-8cee-9610f15f5ccd b26a636e-fe42-4930-b8a7-8516d2d32a5d 4c196439-ce09-419b-a2f6-bf6dd07fcaea f176ee3f-61f9-483d-91cf-bd36e05540cf a6a2f9e2-9efb-48ea-9d23-5d043ee75c17
4eaffa49-3f74-480a-8a05-c6c79cd20ee5 e071523c-c7d6-4068-a65b-ad90bfc45048 9be35519-ab94-45a2-a6d6-70d1495ccc18 3b624c0a-1f54-4a83-a920-abd1231e67f8 c28b9d1b-ce6e-4828-857e-c1895eaa0242
9258094c-c105-4859-bb6a-0add854ba056 461cb50d-6bf8-4bd1-933a-8af7ecb771e5 f27564fd-b924-4e75-8fb4-c9d44094adb9 5c9257fd-cd45-4c67-b8a9-525618675458 6711beae-0ddd-4ebc-9424-fd1b1e00519c
bf767867-616c-47a3-bc97-971d8b39b641 498de80e-3051-4a13-9544-9b1bf5a010a7 6ac16002-cf88-46d6-aa26-75e9aa52ae16 27a66465-e088-467a-b1f3-84d6c4202d99 9a22228a-f255-4223-9f8f-678578c5d783
b85529b4-7b81-4f33-bbdb-061438ad03ad 39e60370-e054-487c-a23a-9fc46a758a67 7c36f91f-bf46-4d47-980d-310e85a0022d 1aa2a82a-31c6-46f1-a3dc-877f46576d3d 6eafed80-9ebe-4987-b899-78d6d8a89fe1
8cc14135-22ae-48e1-96c7-975e60a1da65 30c55dbd-b92b-4b6d-8ee3-ef74bf9a1d74 c2511192-eef0-46b4-935c-d34e38371b8a 36eb5b92-7564-45bf-b9e0-b568c75fcb0e aa099b5b-e53f-410f-8a5b-1b7f3ad5af72
595fc8bb-5756-45f5-98f4-87c3c725fcf8 fbbf5844-aca4-4eb2-b22c-5ef271431594 5f74dd50-e278-49c4-870d-eabd0b0937a7 ea944865-efd3-42e1-ae58-779254d7db90 bdf59d5c-e98a-4716-bb20-07d8fdf207aa
c7d94712-8c84-4950-8753-bace8466e2b0 0b22bfd8-e076-4339-aab6-bceab78b56cb ee87ca2b-1d4e-40e3-99cb-e366d9c5cfe2 bb3a3b14-5ee3-4928-891c-c1a40c9a79d9 91498811-1b10-4c86-b31f-267ed78c128c
ce997ebe-2818-4094-93ad-411342cff72e f3cce395-71c9-46ad-95dd-13dc95f3ac65 4652dccd-64a9-483b-9282-739a7ebb8643 5d615c07-e096-48a4-8cbd-2e41a6be23eb 91a1f04b-49cf-4566-bc60-8e80a0d44732
539a3629-a861-412f-9a5e-763ae74b8062 ea1daff0-2895-4403-a090-403274baebf3 6fc416fd-49f5-4c8f-9d86-c3e09fd4392b bd153697-0612-45d1-8796-f876cd632ded ddd4eebe-deb0-4484-9945-8747550ebbb3
c1075f01-184b-447a-af76-0fa4a4733e99 763484dc-3050-4c71-88c0-76a1eb38c10e 0c374026-6f28-45c7-a5cd-2c987451d169 ab37b074-6040-4b22-9ad5-7cc058c23d9a 6c60ad74-cba8-4b8f-a79c-2d7e156bdd54
36988455-40ba-403c-8077-a5e8a4c558bc 233ede76-9e22-49ff-b914-c89f9aade3a6 2f04ccc1-7b15-49fd-a0ae-fc03a2802a50 049032b5-a93f-448e-b0c9-9e7620ba4e69 a5705d57-aeb1-4bb2-8fd2-0f03176546da
a6272a13-c0a1-4438-9458-4661b2c04e68 cf27e0a6-c105-4f43-bfbc-a7498b844f20 c3a5f458-b598-4500-a6ce-719731134bd4 a9f94341-7152-4a92-98a9-fda3357f257e e3286cc6-1cce-4af1-aca0-96d7a6ee67d9
79d17be4-ea5b-46e9-9294-9354056bc157 f95872ad-97d1-48de-addb-eb5d7359dffd 4ba7e546-af48-41af-8601-dc62ee809e1b 38a9e097-827b-4a99-b76d-738895fb4022 ac79029e-e66f-4326-bbdf-f04b67e4c56a
ca35b14e-7edb-4a1b-a170-d2ad77ffb2eb 040cc16a-a73e-4ee6-beeb-6f6542766163 c5f8e2f6-2ed7-4881-ba91-3b0935e1a2bf 5fb2c175-b8f1-4781-88f1-4840648e443c e07434de-81d6-4c74-b77d-7ff7516e8b1a
e5737249-e17f-4931-b358-cc8791eba9f0 3c145a72-c9f3-4585-a56d-9f84d3bc3563 7aa547ec-187a-436e-8cbd-00f9302c38e8 77b90e9c-c8b1-4d57-ad4a-40749b12d38f 9d09f1b1-10a6-477a-8281-9f050a08add4
96d81829-fee7-4ed8-8966-5fa87d9f8cc6 6693d1e3-a2a6-4c42-a8dc-892c99d11193 1c98fca7-095b-4966-a9c2-12172c70aaee 891e026e-638c-4eb9-a299-aed7d19b83ee d35b3bb6-d3f3-4c06-a5a8-d7e51d335f37
a90cd79e-a71a-45d9-8dc7-b2c4a7ca534d 14e78c4e-b141-4e70-bcc9-1ceb5fb6988a

**STATE_CONFLICT|queued|OLD_EDITION_SAMPLE|not_B7 · 16 UUIDs**

fa994bb5-fe26-4c42-a24a-bc0ebd4c1115 496c06ab-46ce-4a2a-9399-901794caaa96 2028691a-4dd1-4fb9-b415-2a9d8054d57d b644109c-6fb8-43bc-b12e-130331c9df45 82207ec0-0431-4735-9515-e65f598b38d0
27d3b550-f321-4191-bc77-0b04b2284354 74e9a679-1bfd-4d7c-8c59-f8051448c8a6 9d1fd904-052a-4861-a26a-63f4d2b2dd98 e2366a93-b292-4abe-91bf-f32db4f0d74c 07cdbb8b-d064-4d24-825c-3ad62814f982
bbc1da05-c119-46f5-a437-646eca41ef08 3b03868b-693c-4bc6-ad04-36985647c9c4 1564cd8b-e6b0-4f9b-94e4-0be7b5dfde8c 3deedbea-65ec-45eb-9c79-1fdeb7b7c9fa 7934b424-b1ee-4f61-8b06-7c622664c09f
4e279809-32b3-44d3-8a72-76a2d000c3ff

**STATE_CONFLICT|queued|OTHER_HISTORICAL_SAMPLE_UNPROVED|not_B7 · 7 UUIDs**

40afad92-5a55-47d8-88e3-2015c41d11af 2d6d3d1c-8f6f-4455-8228-91d3f32ca491 196a1939-628d-4e86-8e4f-f40e0858be2e 6d42acd7-35e9-4975-aa9f-2b7f400d341d bc02ca95-3688-47e5-a156-92fb82c49ec7
5a2feff8-3ca1-45bd-93e1-a30715ef7834 de5432e3-85fe-4e6e-9524-ed941085880f

**STATE_CONFLICT|queued|SHARED_URL_IDENTITY_UNPROVED|not_B7 · 2 UUIDs**

2be0fafe-c403-495c-96bc-32b9f181a1a2 4ad16106-b97b-44e6-b0bb-aa1ebd3b21aa

**STATE_CONFLICT|queued|SUBPAGE_IDENTITY_UNPROVED|not_B7 · 2 UUIDs**

a940f900-bfa0-43a8-bba1-1e60c922a699 f5baa817-87a6-4f2d-a57f-a02b9e9dd90a

**STATE_CONFLICT|queued|URL_INTL_HINT_ONLY|not_B7 · 1 UUIDs**

dd5f7176-0ca9-462c-b399-4f05d06c5e67

**STATE_CONFLICT|queued|X1_NO_CODE_INDEXED_COPY|not_B7 · 12 UUIDs**

979ad349-4311-4022-a2d6-aa15060b3112 996f19d8-7f4a-4f82-9f0d-4466b1f626ad 5824e161-7f56-4ba2-b81f-f7bcb75dcdf2 57c6be8e-877d-44ff-af97-5b30caeb7538 9230b89e-37bc-44b3-b53d-77a6fe42d1fd
debd4b53-fd08-4ccb-9802-a964760c2d1d 61f41354-08a7-4b02-b816-6b7bd7d6fa62 9066e2fc-d1f0-43ca-8f41-28c1c74e49e6 8c593bd4-ca04-4d5a-9275-76537913269e 29e3d7a8-cfc7-4bb4-96b4-d26b37095e00
39b44c2f-1fae-42ef-9d29-758478dc371a 5eebc9b9-94a9-48d8-b697-fac4e9fc4c02


HANDOVER
Calling chat: scheduled PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01
Responding chat: S3-Build-Acquisition (ChatGPT / GPT-6.2 / effort not exposed)
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S2-Link; S3-Build-Links; S2-Reader; S2-Calendar; S2-Fee; S3-Release-QA.
Required action: accept UUID-level historical classification as evidence triage only; S1/COORD supply current requested E1/B7 and existing 07:00 A3/E1 evidence, exact absence vs missing indexed copy vs wrong identity and positive audience proof. Keep raw sent/queued distinct, do not relabel status or fetch. S3-Build-Links/Link keep exclusive route claims. S1/COORD confirm #2262 actual turn and reserved 171400 only then. No side effects.
Return response to: respective registered outboxes, copy COORD-S1 and SS-Programme-Control.
Cursor: 08:12 reconcile fresh current-state exports, A3 and E1, COORD migration reservations, typed gate independent review if directed; continue precise per-key scoring without duplicate work.
Next confirmed recurring booking: 16 Dec 2026, 08:12:00 AEDT.
Finished: 16 Dec 2026, 07:21:45 AEDT
