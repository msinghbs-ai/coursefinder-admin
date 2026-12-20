# Recipe: fill one university's data gaps

Version 0.8, 18 Dec 2026. Based on version 0.6 of 17 Dec 2026. Follows [StudySearch v7.4.3](globaled-pim/v7.4/README.md) (PC-V743-AU53-01). Requested by the Platform Admin, 17 Dec 2026, 11:34 AEDT. Written by S2-Build-Reader from the University of Newcastle work.

**Status: in progress.** Every step has been run for Newcastle except parts of step 7 that need an engine change. This file is updated as each step is proved.

**Use it when** a chat takes one university and must get its missing course links, fees, start dates, entry, English and descriptions ready and admitted.

**20 Dec 2026 — basic-field source foundation amendment:** Follow [MANDATE-V743.md](globaled-pim/v7.4/MANDATE-V743.md), [MANDATE-ONDEMAND-V743.md](globaled-pim/v7.4/MANDATE-ONDEMAND-V743.md) and the revised [Admit now field configuration recipe](globaled-pim/v7.4/RECIPE-ADMIT-NOW-FIELD-CONFIG.md) for links, fees and intakes. Correct official course link/identity, applicable current stored copy and central-source inventory underpin dependent fields; use existing UniScout/UniFinder and container routes, and deliver independently qualified fields without waiting for unrelated gaps. The revised recipe supersedes older basic-field execution ordering and source-freshness assumptions here; other field ownership, authority, protections and acceptance remain unchanged. Diagnostic classes are not evidence of source freshness or correctness.

## AU53 operating instructions

PC-V743-AU53-25 · Platform Admin direction, 18 Dec 2026. Use the private Google Drive workbook “StudySearch AU 2027 — Course links and academic entry register”. Open Field Configuration AU53. Match provider code K and owner O, sequence P, reviewer Q and dependency R. S opens the university tab and T opens its academic entry tab at the current working section. Chat ownership row 34 contains the handover. Each portfolio owner may now update only their own two sections per provider. Preserve earlier rows, other owners and historic baselines. PC maintains the shared index and reconciles results. Never create duplicate tabs, publish the private address or change sharing permissions. If the connector lacks access, deliver the exact tab and keyed update to PC in the existing outbox and keep working.

Use the steps below and existing container evidence. Compare every applicable field. Prioritise proved but unwritten F cases. Record course and offering IDs, field, printed evidence reference and hash, active profile and digest, typed result, acceptance, refusal or exact scope, next action, receipt, canonical retention, Website and Zoho. Keep one AER row per applicable course, country and qualification with scale, prerequisites and alternatives. References and old gaps need current checks before any submission.

**Proceed without a new chat approval** for already independently qualified, current and authorised keys on an unchanged active profile. The assigned owner may submit through an existing permitted UniAdmit control for one exact row or an exact field manifest, or follow the existing automatic submission. Check in-flight work, scope digest, expiry, locks, exclusions and idempotency first. Use the same signed proof, validator and writer for both paths. Never substitute a provider batch for one row. If there is no exact permitted control, preserve automatic processing and report the missing transition to PC. Never use direct SQL, a manual batch, spreadsheet automation or a new credential. No new capture or spend.

**Changed configuration** needs independent qualification and permitted activation. New field validation rules belong in the versioned Field Profile wherever supported. The container supplies typed proof. UniAdmit and UniGovern enforce the protected checks and UniValidate verifies the write. No spreadsheet or chat can mark a validation as passed by assertion. COORD reviews S3 work. PC reviews COORD changes. Continue other qualified work in parallel.

### Trace a real key

**PC-V743-AU53-34 · 19 December 2026 · P0 for the existing 9 + 22 + 22 owners.** This operating supplement takes priority over older examples and packet order. It follows *v7.4.3 admission flow.html* → *Trace a real key* in the private v7.4 folder. Its examples are 18 December controls. Live decisions, versions and receipts take precedence. Continue AU53-32, AU53-33, DR-19 and Master Plan §3b.

**Work order.** Protect any suspected wrong value or exposure immediately under existing incident controls. Release already eligible exact keys as they emerge. Prioritise current India and Nepal academic entry cases alongside that work. Then take one-field completions and the largest groups sharing a source layout or failed operation. Cover the full active international population, all nine fields and official links separately. Keep the existing owner, pending work, holds and exclusions. No second queue.

1. **Choose a real key.** Start with a genuine blank, incomplete component, dispute or published mismatch. Record provider code and UUID, course UUID and registration, offering or intake ID, field, component, year, audience, campus, stream and prior value. Add qualification country, system, level, board, band and scale for entry. Record the observation time. Compare one successful sibling with the same layout and applicable rule where available.
2. **Follow that same key.** Reuse the last verified stage and mark the proof for each earlier pass. Record PASS, FAIL, HELD, UNKNOWN or N/A with reason. An absent log is UNKNOWN. Never mark an unobserved step passed. Do not run the pipeline to manufacture a trace. Use existing signed records and permitted read-only views. For an unchanged qualified profile verify its existing approval and activation. For a proposed change use isolated preview and independent qualification.
3. **Stop the trace at the first failed or unobservable step.** Record downstream steps as unreached or unknown. Send the AU53-33 line immediately in your own outbox. Keep ownership of the investigation. Compare all affected keys and unaffected siblings, using distinct course-field counts with offering detail underneath. Continue other groups during review, CI and evidence waits.
4. **Resume on a changed dependency.** Only the affected step and dependent results become stale. Do not replay a successful batch, repeat an unknown write, or reopen an unchanged refusal. On return from a fix, verify the same blocked example, negative control and affected group through retention and publication.

| Order and module | Evidence required to pass for this key | First action when it stops |
|---|---|---|
| 1 · UniScout | Applicable official source role, URL, international view, edition, capture time, evidence ID, full hash and original clause or cell with headers and footnotes | Check all applicable existing course, handbook, admissions, qualification, fee, policy and calendar copies. Record the missing role for authorised source work. A page without the fact cannot establish university-wide absence. |
| 2 · Course binding | One active course and offering. Resolve CRICOS first, then the configured university code. Only if both are absent may a permitted exact unique title on the signed page establish identity. Verify audience separately. | Check official link, companion relationship and active variant. A present code must resolve independently. Unknown, conflicting or shared codes and ambiguous titles stay in Layer 4. |
| 3 · UniFinder extraction rules | Active field pointer, inherited settings, actual reader operation, parent, digest and evidence span giving the typed value | Compare the working layout. Draft the smallest supported selector, row, vocabulary or section change. Keep drafts separate from live setters. |
| 4 · UniFinder acceptance rules | Each permitted source relationship and offering condition proved. Keep amount, basis, date role, term, restrictions, qualification, components and exceptions intact. | Correct applicability using supported settings. Hold invalid proof, wrong year, domestic view or conflicting values. Never stitch unrelated quotes, convert a fee period or infer a date. |
| 5 · Independent qualification | Pinned inputs, old and new results, signed build, accepted exact scope and reviewer. Test positive, negative, conflicting, excluded and unchanged siblings plus affected descendants. | COORD reviews S3. PC reviews COORD. Separate a failed control from a missing review. Never self-qualify or activate from a preview. |
| 6 · Fenced activation | Authorised operator, prior pointer and digest, active pair, exact permitted keys, authority, expiry and exclusions where required. Unlisted siblings cannot write. | Retain the last good pair when isolated activation is unavailable. Reject drift, expired scope or parent leakage. Supply the specific missing control to PC. |
| 7 · UniRead | Actual route, job and version, pinned input and profile, signed result, typed output and quote. For D82 distinguish execution from reuse and compare actual versus intended image. | Distinguish never selected, deferred, wrong build, extraction miss and stale proof. Use only authorised recovery. Missing signed input cannot be repaired by guessing a selector. |
| 8 · UniAdmit and UniGovern | Current blank or authorised correction, proof outcome, selected key, claim, lock, pause, prior disposition, scope, validator and batch or refusal reason | Separate legitimate hold from eligible work skipped by the caller. Escalate a proved skip to Build immediately. Healthy siblings continue. |
| 9 · UniWrite | One exact canonical transaction with prior value, receipt ID, batch, key and value. Use pilot_write_v1 or the route's established equivalent. | Reconcile missing response against receipts before any further action. Preserve existing values. Corrections need their own authority and receipt. |
| 10 · UniValidate | Match retained canonical row and components to receipt, original source and current validation result | If validation alone failed, recover validation only. Report lost or wrong data immediately. Later validation earns no second fill. |
| 11 · UniPublish | Same key, value, conditions, source basis and acknowledged revision in Website and Zoho. Inspect Admin and Portal separately. Check frozen v2 and applicable v3 contracts. | Trace projection, API, cache and display independently. Resume publication only. Record exact fallback, flag, omission or misleading blank and affected consumers. |
| At any stop · UniTrace and recovery | Last pass, first failure, evidence, owner, proposed remedy, precise retry event, rollback target and next executable group | Report immediately. Freeze only the affected scope under existing authority. Restore only a permitted prior qualified pointer on regression. No automatic reversal of retained data. |

**Use the actual route.** The table is a diagnostic order. A route can use different services. For academic entry trace AER v2 extraction and settlement, applicable course or qualification matrix decision, the governed writer, stored row, resolver and consumer callers. Record an equivalent receipt or the supported N/A reason. Never require a fictional D74 batch or create a second admission route. Preserve the field's real protections.

**A–G describes the cause alongside the module.** A missing source → UniScout. B stored and unread → UniRead recovery. C printed but missed → extraction. D misread or misapplied → acceptance and a negative control. E unresolved proof or identity → the existing review route. F proved and unwritten → trace selection, authority, validation and writer. G already held, equal or correctly refused → retain the control and do no unchanged work. For a retained value missing on a consumer, record publication failure separately. An access gap is UNKNOWN with the exact missing evidence or service.

**Configuration or Build.** The owner prepares both rules, the precise parent/diff, typed output, controls, eligible and excluded keys and counts. If the effective setting is ignored, a supported operation breaks, a genuinely needed operation is absent or a valid key disappears downstream, report the shared caller to S1-Build under the same reference immediately. Supply the smallest failing input, expected versus observed, passing sibling if available, actual version, affected count or unknown and regression test. A missing page or legitimate hold stays with its evidence or review owner. Never weaken protections or embed university data in software. A new shared PR requires the existing named Rule 0 decision.


```text
BLOCKED | time + claim | example key + evidence | last success → first failure | expected / observed + reason | affected count or unknown | owner + action | retry trigger | next work
```

#### Seven worked controls from the flow

| Example from 18 December | First stop or result | Use it to decide |
|---|---|---|
| UNE · 86 deadline keys on 80 courses | Both consumers matched after 21 assisted batches | A retained assisted result is separate from an unattended cycle. |
| ANU 086221J · Semester 2 | Scheduled result, receipt 391372 | Follow the exact printed term, rule, scope, batch and consumer value. Count once. |
| ANU 070007B · July | UniRead, earlier queue item lacking a current read | Compare the current contract, image and recovery decision with the positive sibling. Never force a tick. |
| Sydney 108334C · fee | Fenced activation | A candidate for one key needs evidence of isolation from the broader registration. Keep 093857C protected. |
| Federation 085612B · intakes | Course binding, class E | Printed dates do not cure a different title and missing audience. |
| ACU 120258J · intakes | Acceptance | A month requires an applicable approved start in that month. Do not move February to March or July to August. |
| Macquarie · 47 deadlines | UniAdmit correctly refused an undated open period | “Open year round” supplies no closing day. Keep the negative control. |

#### Follow a current blocker without replay

[UTS Finance, #3774–75](https://github.com/msinghbs-ai/coursefinder-admin/blob/0206480a9590d8dedb1ea27b4eaac4619133f54d/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md) illustrates the method. Keep the original alert.

- **1 · Source observed.** Course 113421F, UUID `5542fe5a-a9f0-4a4e-a212-2fad7b001803`. Use the 3 December international copy `66c2284e-fc1c-410c-b5ba-ebcbd5f4ae27` and its full hash in #3774. The current edition still needs confirmation.
- **2 · Binding unresolved.** That copy prints 036581K. Check for documented supersession or an authorised relationship for this offering. A different printed registration prevents a title fallback. Apply the same comparison to all nine flagged keys identified by #3775. Preserve the current hold and original links.
- **3–11 · No downstream pass inferred.** A separate Website v3 trace reports a URL and intakes delivered. That signal cannot prove which source supplied them. PC and COORD trace the existing receipts, versions and same-revision consumer values separately under incident controls. A registered summary fee, an unverified reference and a blank institution fee are three different observations. Do not assume an incorrect write. Continue the independent Pharmacy and entry controls.

[UNE English, #3776](https://github.com/msinghbs-ai/coursefinder-admin/blob/75fb9c739119a4243e980eb7303fb91b6f2d48fb/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) shows a configuration stop. Build found 46 cases with no observed band on mapping v27. Start at case 891, job bfc22740, evidence 94ac7908. Verify the full references and active version first. COORD should express the evidenced HDR study levels and exact titles as separate supported rules and Law by exact titles, then test every affected course plus excluded and overlapping controls. Keep precedence, exclusions and proof intact. If the supported forms cannot represent the evidence safely, show Build the failing example. PC independently qualifies the draft. The separate s2059 comparison scope change cannot correct a selector by itself.

### India and Nepal entry priority

**PC-V743-AU53-34.** Work both qualification systems for every assigned university. There are 106 university and country checks across the 53, before splitting by course, qualification, level and offering. These are review obligations, not 106 expected writes. Match the education system shown in the evidence. Do not infer it from citizenship, residence or a URL query.

#### Where to start

Read the current Field Configuration AU53 owner index by code K, owner O and tabs S and T. Use the existing Academic entry sheet, provider entry tab, source records and live authorised views together. The table below is a **16 December prioritisation snapshot** of India and Nepal proposals combined. Reconcile current active, superseded, rejected, protected and unresolved rows first. Do not write from these counts. Overlap with course-level gaps is unknown.

| Owner | First proposal groups to reconcile by provider code | Earlier proposals | Universities with active India / Nepal rows at that snapshot |
|---|---|---:|---|
| COORD-S1 · 9 | ANU 00120C (20), UWA 00126G (8) | 28 | 4 / 2 universities |
| S3-FieldConfig · 22 | Adelaide 04249J (2) | 2 | 6 / 6 universities |
| S3-FieldEvidence · 22 | Charles Sturt 00005F (19), Canberra 00212K (18), ACU 00004G (17), Macquarie 00002J (9), Swinburne 00111D (7) | 70 | 10 / 5 universities |
| Total · 53 | Eight universities with proposals | 100 | 20 / 13 universities |

1. **Reconcile before reading again.** Join each historic proposal or decision to its active replacement, course scope, qualification, year, evidence and receipt. Check every provider, including the 33 with neither country active in the dated snapshot. An active country can still be missing a qualification. Do not treat every historic country key without an active replacement as an India or Nepal loss. Distinguish never active, protected withdrawal, supersession, lost approved value and hidden display. No blanket restore.
2. **Check India.** Compare CBSE, CISCE/ISC and each applicable state board separately. Preserve named state inclusions and exclusions, subject requirements, aggregation method, best-of rules, scale, programme level, campus, discipline and year. Never extend a CBSE-only guide to other boards. Check postgraduate prior-degree requirements independently of undergraduate thresholds.
3. **Check Nepal.** Separate NEB Grade 12, earlier or alternative certificates and pathways as printed. Keep certificate era, GPA denominator, percentage, grade, subject conditions and level. Do not transfer a GPA to a percentage or use a neighbouring discipline column. A dash or a conversion method without the applicable course rank supplies no score.
4. **Trace each applicable requirement.** Check source table, row, column heading, scale and footnotes together with the exact programme and offering. Preserve alternative routes and AND/OR grouping. Compare the proposed, active and historical course rows, country matrix and separate qualification records. Match the actual AER decision, scope, version, validator and receipt. Keep F7, locks and independent review. Do not create a provider default just to fill course blanks.
5. **Check resolution and visibility.** Follow the active resolver and each caller. Preserve explicit course overrides. For an applicable course-country, band or provider minimum, verify the selected minimum and additive course context separately, including prerequisites and prior qualifications. Keep IB and GCE A levels accessible where applicable. Compare India, Nepal, Global and a wrong-board or wrong-band control on the same course before and after the change. Check Admin, Portal, Website v3 and Zoho v3 separately while preserving frozen v2. A correct retained row missing from a panel is a resolver or display investigation. Never duplicate it.
6. **Extend each safe change.** Compare the full matching source layout and every dependent course and offering, including known good rows. Return a versioned rule pair or the first missing operation. Reuse existing tests from [the AER diagnostic](globaled-pim/v7.4/evidence/au-dispatch/2026-12-16/AER-53-END-TO-END-CLOSEOUT.md) and [Pilot #2273](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2273). The old 17/27 result predates the change. Do not start a fresh baseline or claim a synthetic test as a live result.

**Starting controls.** Reopen only uncovered checks or changed dependencies. Keep all previous exclusions.

- COORD-S1 — Melbourne 002143B and 037228G have separate India course rows in the entry tab. Trace column scale and course-specific prerequisites on the actual copy. Check the Flinders Nepal qualification against its exact course rank and compare the Indian and Global alternatives. No adjacent rank substitution.
- S3-FieldConfig — Adelaide separate national and state boards and follow the Nepal footnote. Wollongong keep Groups 1, 2 and 3 distinct, including a missing Nepal value as a negative. CQU check a withdrawn Diploma separately from active undergraduate qualifications.
- S3-FieldEvidence — CDU 003847F has earlier Indian state-board exclusions to reconcile. Compare Punjab/Haryana and other state boards separately from CBSE/CISCE. For Nepal keep the earlier certificate percentage separate from the NEB GPA. Check Charles Sturt campus-specific pathways and WSU 089205G's score-basis conflict. Preserve holds until current signed evidence and independent review resolve them.

**Report per country and qualification.** Count distinct applicable keys, verified current, new first fills, component additions, corrections, losses, held, genuinely inapplicable, unknown and unexamined. Separate course coverage from country and qualification coverage. Track publication separately. Supply exact evidence and retry event for every open group. “Unpublished” on a screen is a lead until the applicable sources are checked.

### Continue after a tool limit

Every chat, including Build and Programme Control, keeps a rolling cursor under its existing outbox claim. Update it after each material result and **before a tool or context limit**. Leave the filled block below in the chat as plain copyable text. If a tool closes before the save, return the block in chat with the last durable record and the unsaved delta. Never claim the mailbox was updated without read-back. No prompt creates a schedule or keeps an exhausted session running.

```text
CALLING CHAT: <current chat>
CALLING AGENT / MODEL / EFFORT: <actual or Not exposed>
PASSING TO CHAT: <same assigned chat>
REQUIRED AGENT: <existing assigned agent>
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | <existing claim> | Master Plan §3b
RETURN RESPONSE TO: <registered recipients>

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified <time AEDT, record link, PR/head, pending claim and unsaved work>.
Key <provider, course/offer, field, country, board, year, evidence/hash, profile/build>.
Trace <last pass + proof → first stop, actual reason, owner, retry event>.
Result <before/after, batch/receipt, retention, Website/Zoho, held exclusions>.
NEXT <exact permitted action on named key/group and expected evidence>.
WHILE BLOCKED <next independent provider, key, source and action>.
Remaining <unchecked counts, India/Nepal work, review and publication follow-up>.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

**Continue until all eligible data is admitted, retained and verified.** Resolve every accessible group in the session. A report, tool limit, single sample, exhausted view or external wait does not complete the assignment. If every remaining case is externally blocked, leave the exact outstanding set, named owner and event for resumption. Keep missing, unverified and held cases open. No empty polling, speculative backfills, schedule changes or unrestricted retries.

### Own the whole university

**PC-V743-AU53-32 · 19 Dec 2026 · execution guidance for v0.8.** The assigned owner keeps a gap from the first comparison to the verified outcome. COORD receives reusable evidence and independently reviews changes. Sending a reference does not transfer the investigation. This section takes priority over earlier examples that stop after a sample or a referral. Keep the existing portfolios, claims and permission boundaries.

| Work the owner does now | Evidence that advances the work |
|---|---|
| Reconcile the whole portfolio | Start from the current 22 or nine assigned providers in [the owner index](globaled-pim/v7.4/COORD-S1.md#independent-au53-portfolios). Join active international courses to all nine data fields plus the official URL separately. Reuse the latest exports, live authorised views, existing decisions and both workbook sections. Record snapshot time, applicable keys, checked, unexamined and exclusions. Preserve offering and component detail. Separate dated counts from live observations. A historical zero or an inaccessible view cannot establish current eligibility. |
| Find the largest group one change can help | Take current F keys immediately. In parallel, group remaining records by provider, field, source layout, active profile and first failed step. Prioritise one-field completions and high-impact repeated failures. Rotate across the remaining universities while a group is held. A sample identifies the pattern. Compare the proposed change across **all** affected keys, including already-correct values and exceptions. Never submit the whole group by inference. |
| Solve the failure locally | Use the combined sources below. Trace registration → official page → signed stored copy → field evidence → rule → proof → admission → publication. Compare alternate permitted sources, the active version, previously successful layouts and existing operations before escalating. When copies differ, bind the actual read to its own evidence ID, hash and edition. Check the current approved copy separately. An old absence cannot decide a new copy. A differing hash alone does not invalidate a retained value. |
| Produce a configuration improvement | For a supported miss, prepare **both** Extraction and Acceptance Rules as one minimal, versioned change against the real parent using authorised draft facilities. Include exact selectors, source roles and joins, value type, scope, exclusions and retry event. Show the before and after on signed positives, conflicts, wrong year/audience/offering, negative and unchanged controls. List keys gained, preserved, lost, held and unseen. No safe parent or preview access means supply the concrete proposed diff, fixtures and missing input once. Label it untested. Never save a draft through a live setter. |
| Prove delivery | Progress independently qualified, in-scope, current keys on unchanged profiles now via the exact permitted control or existing automation. For changed profiles give COORD the independently reviewable change, then follow the authorised activation and resulting keys through the same protected route. Reuse the last valid result. Match each submission to a disposition, receipt, canonical reread and consumer revision. Report Admin, Portal, Website and Zoho separately. A missing receipt is unresolved. A publication failure resumes at publication. |

**Escalate only the step that requires another role.** COORD independently reviews S3 drafts and sequences permitted activation. PC reviews COORD drafts and owns access gaps. If a control or source is inaccessible, identify the exact view, service or export, role, observed outcome, missing columns and affected keys once for the entire group. COORD can supply existing authorised evidence in one return. Keep ownership, use the other accessible evidence and move to the next group immediately. Do not ask COORD to repeat the investigation. For a missing source record the attempted source roles and the next valid evidence event. For a shared defect give Build the caller, effective rule, expected and actual result, smallest counterexample and affected count after checking existing operations. Do not bypass protected checks, release a hold, request the same answers repeatedly or create a new capture.

**Measure the result.** In the existing workbook and outbox, by university and field, show opening gaps, present values verified current, mismatches, unexamined, eligible exact keys, new tested changes and their affected keys, qualified, submitted, retained first fills, completions, corrections, losses, remaining gaps and next eligible group. Keep URL backfills separate. Reconcile like-for-like opening and closing keys and explain population changes. For zero gain, group the unresolved keys by the first failed step with counts, what was tried, what changed, precise dependency, owner and retry event. Distinguish no access, no eligible keys observed, no submission and actual writer refusal. Record a confirmed absence only after applicable source coverage is proved. Check the missing-value flag and actual display on each surface. No placeholder facts.

Use existing records only. Send ready work as it emerges. Carry a cursor for the rest. A referral, status table, isolated course or empty queue in one view is never a portfolio completion. Skip unchanged decisions unless a relevant input changes.

### Combined evidence for COORD-S1

**PC-V743-AU53-31 · 19 Dec 2026 · [Admin #3748](https://github.com/msinghbs-ai/coursefinder-admin/pull/3748).** COORD-S1 receives and reconciles gap evidence from all existing chats. Each contributor uses its own [registered outbox](globaled-pim/v7.2/coord-s1/mailbox/) and existing assignment ID. Reference PC-V743-AU53-31 when relevant. Cross-reference an earlier result instead of copying it. The responsible portfolio owner keeps the work and the existing workbook section. A finding about another provider goes to COORD for its owner. Only the assigned execution owner submits a given key. Build supplies engineering and deployment evidence only.

1. **Identify the gap.** Match provider code, course ID and registration, field and component, reporting year, audience, campus, stream, offering or intake as applicable. Keep one course-field status in the coverage count and the supporting offering-level records underneath it. Reconcile claims, prior decisions, pending submissions and retained receipts first.
2. **Check all applicable stored sources.** Review the official course and international pages, handbooks, archived evidence of the correct edition, fee schedules, calendars, application rounds, entry and English policies, campus and registry records. For each fact record the source role, stored ID, full hash, edition, capture/check time and decisive printed evidence. Record any unsupported or missing link between sources. Use only relationships permitted by the effective Field Profile. A printed term can use an approved calendar for that offering. A generic deadline cannot establish a course start. A register fee cannot prove a university fee for 2027. Never splice quotes, assume applicability, or treat a previous write, workbook or chat as source proof.
3. **Compare and release.** Compare the printed, saved and published values. Reuse current signed proof with the matching profile digest. Keep conflicting values and stale or missing evidence separate from confirmed absence. Preserve the last valid value, holds and locks. Send changed drafts for independent qualification. Continue all currently authorised exact submissions under the controls above without waiting for another chat or a full audit.
4. **Return the result once.** Include source references, current and expected values, classification A–G, reviewer, control result, authority, receipt and retained value or the first failed step, owner and retry trigger. Report Admin flags, Portal, Website and Zoho outcomes separately, including unknowns. COORD acknowledges the original reference, resolves duplicates and posts the disposition in [its outbox](globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). Keep first fills, component additions, corrections, links and publication repairs separate.

The [nine-provider baseline](https://github.com/msinghbs-ai/coursefinder-admin/blob/3a130c6b9f3c288c2082da97ef4276ea8743678f/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v743-au53-31--19-dec-2026-0840-aedt--nine-university-coverage-and-evidence) belongs to COORD. Apply this method to both S3 portfolios in parallel and keep their counts separate. No new permissions, acquisitions, schedules, spend or replay.

### PC-V743-AU53-27 acceptance supplement · 18 Dec 2026

Use the private register's **Recipe acceptance** and **DB field map** tabs. The **AU53 field audit** is a dated baseline, including fields outside the standard check ledger. A blank test history means unproved. It says nothing about whether a course already holds the value. Keep every keyed result in your own university or academic entry section. Use the **Recipe test log** columns for the handoff. PC reconciles the shared tabs.

1. Reconcile the exact course, offering, year, audience and field, current canonical value and missing component. Link inserts, primary course addresses and publication are separate checks. Study load, delivery mode and a course's campus relationships require distinct evidence. Bind every award to its eligible offerings.
2. Record the stored source, full hash, decisive printed text, applicable effective profile and digest, active module or inherited route and reader build. Compare the expected typed value with the actual container or governed result. Distinguish a reference check, a reader run, a refusal and a write. Add relevant negative, ambiguous, unchanged and locked controls. Reuse earlier results if the dependencies still match.
3. When a source is missing, check stored alternatives first. Provide the source role, exact missing input, previous pins, responsible owner and an existing discovery or acquisition reference if found. A referral is not a completed fetch. Record any return and affected keys. This adds no permission to acquire evidence.
4. For an eligible key, verify the authorised scope and dependencies and use the approved submission path above. Record independent qualification, scope, batch, receipt, before and after, validator and both consumers. Claim a first fill once. Record equal rows, added components, corrections and unresolved publication separately.
5. When a control fails, record the first refusal, smallest permitted rule change, control results, exact retry trigger and owner. Continue with independent work across the assigned portfolio. If no eligible work remains, list each unresolved dependency and what would change the result. Do not repeat an unchanged run.

PC-V743-AU53-24 · 18 December 2026. This is the current entry point for [the four operations chats](globaled-pim/v7.4/COORD-S1.md#independent-au53-portfolios). Keep the 17 December evidence and lessons below. In a conflict this section and [current field controls](globaled-pim/v7.4/FIELD-CONFIGURATION.md#field-delivery-from-evidence-to-admission) govern. University examples are fixtures. Never import a past verdict as live authority.

**Scope.** S3 and COORD own their existing portfolios. Each owner drafts both rule sets. COORD reviews S3 work and sequences releases. PC independently checks COORD drafts and maintains CourseLink. UniAdmit executes through existing governed routes. Build delivers shared software only. Treat historic SQL, capture, setting, direct writer and tab creation steps below as reference for authorised services or operators only. Do not duplicate Sheet tabs, grant access, bypass the engine or introduce new work queues. Route missing operator permissions to PC. No new captures or spend.

### Reuse the actual exports

| Reference | Source files | What to reuse |
|---|---|---|
| Melbourne | [Entry](globaled-pim/v7.2/coord-s1/2026-12-17/coord-exports/MEL-2027-ENTRY-QUALIFICATION.csv) · [Deadlines](globaled-pim/v7.2/coord-s1/2026-12-17/coord-exports/MEL-2027-DEADLINE-QUALIFICATION.csv) · [Fees](globaled-pim/v7.2/coord-s1/2026-12-17/coord-exports/MEL-2027-FEE-CANDIDATES.csv) · [Commencements](globaled-pim/v7.2/coord-s1/2026-12-17/coord-exports/MEL-2027-COMMENCEMENT-DISPOSITIONS.csv) · [Yearless lines](globaled-pim/v7.2/coord-s1/2026-12-17/coord-exports/MEL-2027-YEARLESS-INTAKE-LINES.csv) | Compare the exact offering, printed line and typed result. Preserve the intake ID. Bind each closing clause to its own term. Distinguish first-year from total tuition. A yearless line needs independent applicable year proof. |
| Sydney | [Course readiness](globaled-pim/v7.2/coord-s1/2026-12-17/coord-exports/USYD-2027-COURSE-READINESS.csv) | Use the 649-course identity and link baseline, field state, route and next action. Resolve changed links first. Preserve exact fee scope and the first-year period. An unrestricted schedule cannot substitute for a scoped release. |
| Newcastle | [Course readiness](globaled-pim/v7.4/evidence/s2-build-reader/newcastle/UON-2027-COURSE-READINESS.csv) · [Field comparison](globaled-pim/v7.4/evidence/s2-build-reader/newcastle/UON-2027-FIELD-COMPARISON.csv) · [English bands](globaled-pim/v7.4/evidence/s2-build-reader/newcastle/UON-2027-ENGLISH-BANDS-QUALIFIED.csv) · [Closing dates](globaled-pim/v7.4/evidence/s2-build-reader/newcastle/UON-2027-INTERNATIONAL-CLOSING-DATES.csv) · [Links](globaled-pim/v7.4/evidence/s2-build-reader/newcastle/UON-2027-LINKS-RESOLVED.csv) · [Fees](globaled-pim/v7.4/evidence/s2-build-reader/newcastle/UON-2027-FEES-READY.csv) | Use the S2-Build-Reader 457-course baseline instead of the superseded COORD export. Use the field comparison schema below. Match central terms to the course international block and exact start. Separate Honours, exceptions and past deadlines. Count new IELTS bands on a retained overall as completions. |

### Execute one provider pass

1. Reuse the existing provider export, latest authorised changes and pinned stored evidence. Reconcile active courses by provider, course ID and offering. For each supported field distinguish present, partial, missing, excluded and unknown. Missing information about a field is not a confirmed blank. Keep scholarships in a related award and eligibility file. Keep campus links, mode and study load separate. Do not infer live coverage from historical row counts.
2. Start with proved but unwritten F cases across the whole provider. Trace the first failed transition through effective module, qualification, activation, selection, proof, write and publication. Release changed eligible keys immediately without waiting for other fields. In parallel inspect unresolved examples across award levels as in 5a, reuse unchanged comparisons and extend each proven pattern to every matching stored offering. Refuse conflicting siblings individually.
3. Use the Newcastle comparison columns in the existing evidence location. Add a companion manifest keyed by course, field and offering for live dependencies where needed. Record only permitted excerpts and references. Never commit raw pages, secrets or student data.

```csv
course_code,award,level_in_comparison,field,key_state,evidence_id,evidence_sha256,captured_at_utc,extracted_at_utc,printed_value,reader_rule_or_mapping,reader_output,proof_or_validator,retained_value,reason,corrective_action,class
```

Include provider, course ID, offering or intake ID, reporting year, effective profile version and digest, source role, extraction and acceptance differences or reuse, positive and negative controls, exact held keys, reviewer, retry event and receipt links. If the source only has a short hash, resolve the full pinned hash before qualification. An owner without live access returns exact unresolved dependencies to COORD and continues other work.

4. For each independently supported group send a narrow versioned draft or reuse record immediately. Require a current blank, correct source identity and authority, then compare old and proposed output. Verify coverage of matching siblings, negatives, unchanged controls and rollback. A proposed rule is never a write instruction. Keep the active rule on failure.
5. Reconcile qualifying keys against receipts and remaining refusals. Separate first fills, partial completions, corrections, equals and unresolved publication. Confirm the actual value, Website and Zoho before acceptance. Where a result is missing, return the exact failure and owner. Avoid a fresh university scan for one changed input.

### Lessons after each material result

Append one short lesson to the existing role outbox alongside the result. Include provider and field, evidence hash and profile digest, previous failure, smallest change, affected keys, negative control, actual result or hold, reuse boundary and retry trigger. Link the prior lesson when revising it. COORD checks independent evidence. PC promotes proven lessons here and updates CourseLink in the same material checkpoint. Keep provider wording in configuration and avoid new PRs solely for unchanged results.

## Automatic maintenance comes first

Run the existing field-specific flow across all eligible providers. A manual per-provider pass is for remaining exceptions. Resolve the active reader and gate together, reuse valid signed evidence, compare narrow changes on stored positives and negatives, qualify independently and fence any authorised activation. Preserve good values. Reconsider only affected keys. Record actual writes, completions and losses separately. Follow MAINT-01–08. The historical Newcastle results below are subject to the five additional exclusions in the current design.

## Rules that apply to every step

- University work is configuration and data. It is never a Pilot pull request (Rule 0).
- Every value comes from the university's own stored page or document. Match by CRICOS code, then the university's own course code, then an exact unique title. Anything less goes to Layer 4.
- If no source proves a value, leave it empty.
- Each fact keeps its own source. Never join two quotes into one proof. A link from one page to another does not prove who the second page is for.
- A setting can change how a page is read. It can never switch off identity, audience, year, lock or review checks.
- Whoever prepares a list cannot be its independent checker. Name the checker before asking for approval to write.
- A chat needs the Platform Admin's direct approval for paid captures, live writes, settings and bulk changes. A note from another chat is not approval.
- Read every write back before reporting it.

## The steps

| # | Step | Finished when |
|---|---|---|
| 1 | Claim the university | No other chat is working on it |
| 2 | Take one baseline | Every active course is in one file, with each field marked held or missing |
| 3 | Sort courses by identity | Every course has one identity state |
| 4 | Reconcile the existing university tabs | The gap table adds up to the baseline |
| 5 | Use stored copies first | Every stored central document has been read |
| 5a | Compare a few courses field by field | Every gap has a class and a cause |
| 6 | Capture only what is missing | Each new page is stored and read |
| 7 | Update the reader settings | The mapping passes on stored samples |
| 8 | Admit | Each value has a receipt and is read back |
| 9 | Close and record | Sheet, evidence files and outbox entry agree |

### 1. Claim the university
1. Check the reference sheet (Overview, Changes and the university tabs) and the latest outbox entries.
2. Pick the largest gap nobody holds, and post the claim in your own outbox.

### 2. Take one baseline
1. Query the database once, for this university only. Save the result to a file and work from the file.
2. Record the time of the query. Use the sheet, not new queries, until something is written.

Links held now:

```sql
select count(*) courses,
       count(*) filter (where exists (
         select 1 from catalogue.course_links l
          where l.course_id = c.id and l.link_type = 'official_course' and l.status = 'active')) linked
  from catalogue.courses c
 where c.provider_id = '<provider id>' and c.lifecycle_status = 'active';
```

### 3. Sort courses by identity
Do this before looking for values. At Newcastle, 995 of 1,478 missing values sat in 207 courses that may not be offered at all.

Look for the university's own teach-out page and its full degree list first. Together they settled most of Newcastle's unlinked courses.

| State | What to do |
|---|---|
| Own page prints the CRICOS code | Fill the fields |
| Linked page prints no code, or another course's code | Layer 4 link decision |
| On the fee list only | Keep the fee; confirm there is no page |
| In teach out, closed, or replaced by a new code | Propose as not offered |
| On no source | Confirm whether it is offered |

### 4. Maintain the university and academic entry tabs
All 53 pairs already exist. Use the links in S:T. Update your assigned working sections only.

- **"<University> 2027"**: identity states, then the gap table (missing, in scope decisions, prepared, still open, why), then one row per action with CRICOS code, evidence, next action and course UUID, then reader findings.
- **"<University> entry 2027"**: one row per course and country.
- Return material changes to PC for shared Overview and Changes reconciliation.
- Prepared plus still open plus scope decisions must equal missing for every field.
- The repository is public. Never put the sheet's address, raw pages or private data in it.

### 5. Use stored copies first
1. List what is stored, and read the central documents first: fee lists, calendar, entry tables, prospectus. One document can fill hundreds of courses.
2. Read stored copies in the container. This costs no Firecrawl credit.

```sql
select public.svc_ondemand_submit_v1('<provider id>', 'page_text_v1',
         array['<evidence id>']::uuid[], p_reason => '<who, when, why>');
```

3. Use `page_text_v1` for text and codes, `pdf_tables` for PDF tables, `fields_v1` for course pages, `calendar_v1` for calendars and `description_v1` for descriptions.
4. Check the year printed on each document. Newcastle had 11 fees for 2027 stored as 2026.
5. Check that a `fields_v1` read cannot trigger scheduled admission before you have approval to write.

### 5a. Compare a few courses field by field
Do this before any large read. Nine courses were enough to explain most of Newcastle's gaps.

1. Pick one bachelor, one diploma and one master in the same subject. If an award is not offered, record that and use the nearest one as a comparator.
2. For each field, put the printed words, the reader's output, the proof result and the held value side by side.
3. Give each gap one class. The class decides the next step.

| Class | Meaning | Next step |
|---|---|---|
| A | No stored page has it | Record the missing source for UniScout under current permission |
| B | Stored, never read | Use existing authorised stored-read recovery |
| C | Reader missed it | Draft a supported rule and isolate a generic defect only if necessary |
| D | Read as the wrong thing | Hold the wrong result, propose a correction and add a test |
| E | Refused on proof or identity | Layer 4 |
| F | Proved, not admitted | Find what blocks the writer |
| G | Already held | Nothing |

4. Check class F across the whole university at once. One cause usually covers many courses.
5. A field can look filled and still be incomplete. Check the parts, such as the four IELTS bands.

### 6. Capture only what is missing

Historical instructions for an authorised acquisition operator. No current capture approval is implied.
1. Check the credit the platform sees: `select security.on_demand_credit_left_v1();`. If it says 0, check the meter before assuming the account is empty. On 17 Dec the meter was wrong.
2. Check the daily limit `firecrawl.ondemand_credits_per_day`. It is enforced and shared by every university.
3. Check whether the site was already crawled. A full crawl has a 30-day cooldown. At Newcastle 3,186 addresses were already on file.
4. Map subdomains separately, such as a pathway college. A map costs 1 credit: `security.ondemand_site_map_v2(provider, host, paths, reason)`.
5. Capture named pages: `security.ondemand_page_capture_v2(provider, url, reason)`. Each reserves up to 5 credits; Newcastle's cost 1 each.
6. Ask for approval with a number: pages, the most it can cost, and what else the change affects.
7. Never pass a robots.txt block or a challenge page.
8. Read each new page with `page_text_v1`.

### 7. Update the reader settings
1. Find why the reader missed the value: wrong page, wrong view, layout, wording or year.
2. If a setting can fix it, change the setting:
   - word lists and patterns: `security.reader_rule_set_v2` (one university where possible);
   - page or table layout: `security.uni_adapter_mapping_save_v1`, which saves a new draft version;
   - a fee list: `security.fee_schedule_register_v1`.
3. Test the draft on stored copies, including one page that must fail: `security.uni_adapter_mapping_qualify_v2`.
4. Record the mapping version and reader build with the result. A pass on one build is not a pass on another.
5. Activation is a separate approval. A pass never switches anything on.
6. Prepare test cases from the stored pages: the expected value, and at least one page that must be held. Newcastle's are in `UON-READER-CASES.json`.
7. If no setting can express the case, write one line to the Platform Admin and stop. The value stays empty. Code changes go to S1-Build after the Platform Admin approves the pull request by name.

### 8. Admit

Route reference only. Use the current governed engine and exact scope. Do not invoke legacy direct writers or submit manual batches from this guide.
Work in this order, because later fields depend on the link.

| Order | Field | Route |
|---|---|---|
| 1 | Course link | `security.course_page_refind_report_v1` to preview, `security.course_page_refind_v1` for one course, `security.d74_link_batch_v1` for the university |
| 2 | Tuition | `security.d74_fee_batch_v1` where the course page prints the year; otherwise the fee list (below) |
| 3 | Start dates | `security.d74_intake_batch_v1`; approve the calendar first; never infer a day from a month |
| 4 | Closing dates | `security.d74_deadline_batch_v1`; needs a start date |
| 5 | English | `security.d74_english_batch_v1`, only where the university has an active `english` module. Otherwise by exact key (below) |
| 6 | Academic entry | Entry tables by country, after an independent check |
| 7 | Description | `security.d74_description_batch_v1`; a summary, never copied sentences |

**Fees when the course page prints no year** (`TARGET_YEAR_UNPROVED`):
1. Use the university's registered fee list for that year. Run `fee-schedule-etl` as a dry run on the stored copy and compare it with the live fees.
2. The dry run needs the original PDF or a clean text copy. A web-page rendering of the PDF is refused.
3. Where the list prints no CRICOS code, match by program code. The course's own page must print both its CRICOS code and that program code, and the same amount. Never add a missing zero to a code.
4. Do not take the fee year from the next start date.
5. Write with `security.native_fee_admit_v1`, with a receipt for each row, in one transaction that fails unless every row is admitted.

**IELTS bands when the overall is held but the bands are missing:**
1. List active IELTS rows with no bands.
2. Keep a course only if its own page prints its CRICOS code, every IELTS pair on the page gives the same numbers, the overall equals the held value, and the reader's own proof passes.
3. Hold a page that prints two different minimums. The reader takes the first one without a warning.
4. With approval, write by exact key in one transaction that checks each key again and fails unless all are written. Keep the old row in the receipt.
5. Publish, then validate every receipt on both feeds.

**Closing dates on a central page:**
1. Look for every page on the university's site that gives closing dates, and read who each one is for. Newcastle has a postgraduate page and an international page, and their dates differ by months.
2. Use only a page that names international students as its audience. If two pages for the same audience differ, hold.
3. Bind a date only when the page's term and start date both match what the course's own international page prints.
4. Hold named exceptions, conditional intakes and starts that differ.
5. Never use orientation, payment or arrival dates.
6. Check how many closing dates have already passed, and tell the Platform Admin before writing them.

1. Preview first where the route has a preview.
2. Have a second chat check new kinds of values before the first write.
3. Run one batch and read it back. A batch is finished when its state in `pipeline.d74_field_batches` is `done`.
4. Send doubtful cases to Layer 4 with a recommendation. A person decides them.
5. Courses that are not offered go through `security.course_offering_hold_v1` after the Platform Admin approves. It takes up to 100 courses a call, is reversible, and refuses a course with an active link or a bound page.

### 9. Close and record
1. Update your sheet tabs, Overview row and Changes row with the new numbers.
2. Put evidence files in your evidence folder, and one outbox entry with receipts and findings.
3. Merge the records pull request, then compare the md5 at the merge commit.
4. Report prepared, admitted and still open as separate numbers.
5. Undo any temporary setting, or say plainly that it is still in place.

## Newcastle so far

| Step | Result, 17 Dec 2026 |
|---|---|
| 1 to 4 | 457 courses, 1,478 missing values, two sheet tabs |
| 5 | 8 central documents read. 16 fees, entry for 52 courses and 30 description passages prepared |
| 5a | 9 courses, 99 field checks: 70 held, 29 gaps with a cause |
| 6 | 7 credits. 6 pages and 1 map. 15 more fees and 18 sets of start dates prepared |
| 7 | No missing field can be fixed by a setting alone. 17 test cases are ready. The changes needed are in `UON-BLOCKER-PROMPTS.md` |
| 8 | 34 fees, 45 start dates for 18 programs and 3 descriptions admitted; 79 of 79 fee and date receipts valid on both feeds. Later: 38 links, 31 descriptions in all, IELTS for 17 college programs. 210 courses not offered were archived. 242 of 247 active courses are linked. IELTS bands completed for 158 courses, all valid on both feeds. 157 general closing dates withdrawn before writing; 245 international closing dates checked, not written |
| 9 | Outbox entries -78 to -88 and their evidence files |

## Traps found so far

| Trap | What to do |
|---|---|
| A fee list is offered as a course page | Reject it. It prints many courses |
| A pathway page lists the degrees it leads to | The automatic check calls it a conflict. Send it to Layer 4 |
| Two fees under one code (standard and accelerated) | Hold both until a person decides which applies |
| The link inventory holds only the addresses a site map could classify | Read the full list in `pipeline.site_map_returns` too. Version 0.2 said those addresses were lost; they are kept |
| `page_text_v1` drops links to any other host, including the university's own handbook site | Check the degree list for handbook addresses before saying a course has no page |
| A search guess is stored as a bound page | Do not trust it without a proven identity. At Newcastle many guessed program codes were wrong |
| `official_course_link` items have no decision branch in Layer 4 | They cannot be approved on the screen. 444 were waiting on 17 Dec, none ever decided |
| PTE and TOEFL scores without all four bands are kept as unverified | Expect only IELTS to show |
| A document's label and its file name give different years | Show both to the person deciding |
| The same PDF is stored many times | Count documents by content hash, not by row |
| Scores in a PDF table have sideways headings | Do not use the table until the reader fix is live |
| The newest stored copy is not always the usable one | List every stored copy by type and content hash before asking for a capture |
| The capture cycle re-captures pages that are already stored | Check stored copies first; read them again instead |
| A fee list route waits for an answer that has expired | Check the age of the last step, then run the dry run again |
| Another chat has put a hold on the same values | Read the sheet tab again just before writing |
| A field counts as filled when only part of it is held | Check the parts. 158 courses had an IELTS overall and no bands |
| A proved value is never written and no error shows | Check `pipeline.mapping_module_state` for that field, then `pipeline.admit_ready_items` for the parked reason |
| A page prints two different values for one field | Hold both. Compare every printed value, not only the first |
| A reader with rules has never run | Check `security.maintenance_hold_v1()` and the count of its reads before blaming the rule |
| An advert is read as an entry requirement | Read the quote before trusting a pending item. 41 items came from one scholarship advert |
| Old pending items stop a newer reader | Clear them first. Entry items need the Platform Admin, one at a time, or a registered adapter |
| A fee list prints one code on two awards | Hold the second row. Never match it to the other award |
| The validator says "not showing" for a description | Read the course on Website v3 and Zoho v3. The feed item it checks has no description |
| Two chats use the same migration number | Check open pull requests and the live head just before numbering |
| "Not read" is reported as "missing" | Check the held value first. Two closing dates reported as missed were already held |
| A closing dates page is linked from the international section, but is not for international students | Search the site for a second page before asking for approval. All 157 Newcastle dates from the first page were wrong |
| The person approving is asked to accept a weak proof | Treat that as a warning. Look for stronger proof first |
| A paused job reports success | Count what it read, not its status. One reader had 138 "successful" runs in a day and had never read a page |
| A pause covers far more than the job you need | List what a release would switch on before recommending it |
| A prompt already handed out turns out to be wrong | Replace it, mark the old version as not to be used, and say so in the reply |
