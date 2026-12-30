# StudySearch v7.4.3 — AU53 reader and gate maintenance

PC-V743-AU53-01 · Platform Admin approval · 17 Dec 2026 AEDT · globalED PIM

**Approved design and implementation mandate.** Production acceptance remains open. This supersedes the v7.4.2 maintenance procedure and retains its proof requirements below. Keep the v7.4 paths, existing baseline, T01–T20, GATE-01–06 and release controls. Prior design decisions, snapshots and receipts retain their original dates and versions.

**Mandates (read first, every chat):** [Module map: handovers, tools, database, containers, timeline](MODULE-MAP-V743.md) · [General mandate](MANDATE-V743.md) · [On-demand job mandate](MANDATE-ONDEMAND-V743.md) · [Admit now configuration recipe](RECIPE-ADMIT-NOW-FIELD-CONFIG.md) · [AU readers for every field](AU-READERS-ALL-FIELDS-BRIEF.md) · [Runtime inventory](RUNTIME-INVENTORY-V743.md) · [Readers not switched on](READERS-NOT-SWITCHED-ON-BRIEF.md) · [COORD-S1 standing order](COORD-S1-standing-order.md) · [S1-Build standing order](S1-Build-standing-order.md) · [S2-Build standing order](S2-Build.md) · [S3-Build standing order](S3-Build.md) · [S3-UniAdmit standing order](S3-UniAdmit.md) · [S3-FieldConfig standing order](S3-FieldConfig.md) · [Field configuration lessons](LESSONS-FIELD-CONFIG.md) · [The three portals](portals/README.md)

[COORD-S1](COORD-S1.md) · [S1-Build](S1-Build.md) · [Delivery and tests](evidence/au-dispatch/2026-12-15/V74-DELIVERY.md) · [AU53 scope](evidence/au-dispatch/2026-12-15/Provider-board.csv) · [Programme Control handover and restart](SS-PROGRAMME-CONTROL-HANDOVER.md) · [Programme Control mailbox](coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md)

## Authority and ownership

The Platform Admin approved S1-Build to implement, merge and deploy **Engine-ReaderGateMaintenance** and **UI-ReaderGateMaintenance** through the existing gates in msinghbs-ai/Coursefinder-Pilot. Record this decision before opening those PRs. Restrict automated activation to independently qualified scopes with existing authority. No new cron, increased spend, blanket rule activation, provider onboarding, capture, lifting holds or direct data corrections. Production controls continue under their existing limits. This decision does not expand other engineering scopes.

| Owner | Responsibility |
|---|---|
| COORD-S1 | Own the AU53 register, evidence applicability, qualification and release sequencing. Return authored changes to independent review. |
| S1-Build | Sole integrator and deployer. Extend existing execution routes and screens. Return signed receipts. |
| SS-Programme-Control | Independently review COORD-authored drafts, exceptions, regression results and delivered gains. Record acceptance once per head. |
| Platform Admin | Decide protected changes and new authority once per bounded cohort. Review excluded scopes separately. |

See [Field configuration and ownership](FIELD-CONFIGURATION.md) for the ten field profiles. COORD-S1 owns Extraction rules and Acceptance rules through UniFinder. Protected checks remain mandatory. Drafting, independent qualification and activation are distinct responsibilities.

## One maintenance cycle

1. **Find changes.** Join the 53 fixed CRICOS identities to current active provider IDs. Flag non-unique or missing matches without substituting other providers. Derive fields from the existing module registry. Reconcile active, inactive, missing, inapplicable and unqualified fields. Use the provider board only for membership. Ignore historical counts and staffing. No provider-specific production branches.
2. **Classify the first failed step.** The existing dispatcher consumes scoped changes in evidence, relevant definitions, bindings, active rules, verified build, calendar, lifecycle or protection. Resume from the last valid result. A healthy scope requires no work. A missing source belongs to evidence management. Conflict, unsupported operator or protected exception goes to its owner. A publication failure resumes publication. Only a supported interpretation gap becomes a draft.
3. **Maintain configuration.** UniFinder derives the narrowest candidate from validated vocabulary, selectors and existing operations on stored evidence. Store the draft separately from active reader rules. Never call a live rule setter as a draft save. Compare old and proposed reader and proof outputs together in the existing container. Share typed interpretation while independently verifying the original evidence at admission. Reuse one read across compatible keys and prove each offering separately. With no AI allowance use deterministic operations only. If no safe candidate exists, persist the reason and precise retry trigger.
4. **Qualify once per effective scope.** Test positive, negative, conflicting, unsupported and unchanged examples. Record old/new results and all impacted consumers of an inherited rule. An automated check must be independent of the proposing process and use independently approved controls. A proposal cannot approve itself. Any missing independent evidence or authority holds that scope. Batch approval binds the exact eligible set, excluding all failed, stale or unreviewed keys. Do not activate a shared default if it would change unqualified descendants.
5. **Apply with a fence.** Reuse existing requalification, qualified module switching and first-cycle rollback where supported. Verify the current permitted module list and switches before use. Never infer gate authority from a mapping switch. Pin the effective reader and gate together. Use a compare-and-set against the exact prior pointer and dependency digest under the existing lease. Reject stale work. Where no atomic supported activation exists, retain the active pair and hold the proposal. No general switch-on.
6. **Admit separately.** Hand only changed eligible keys to the established signed reader, field-specific proof and canonical writer. Do not launch discovery, capture or a university planning run for a qualified stored key. Honour admission authority independently. Protect all siblings in the actual job selection. A limit is not an allow-list. Validate canonical retention, refresh publication and verify Website and Zoho against the acknowledged revision.
7. **Recover.** A failed first-cycle control, lost valid data, incorrect basis, audience, identity, unexpected scope or consumer regression freezes only the affected scope. Restore the prior approved pair through the existing rollback route when authorised and still current. If no prior version exists, keep the field inactive and held. Record affected receipts for governed correction. A delayed consumer gets bounded reconciliation before a regression decision. Never repeat a lost apply. Do not undo retained data on a pointer change.
8. **Continue unattended.** Use existing bounded dispatcher turns and provider rotation. Checkpoint each scope, prevent starvation and suppress unchanged failures until their dependency changes. A stale aggregate view must not remove scoped controls. No new schedules, competing queue, shadow writer or full rescan on each tick.

## Existing implementation to extend

Confirm current definitions and actual runtime state before integration. These are source references, not evidence of activation.

| Existing surface | Reuse |
|---|---|
| Reader rules s1801 and country-scope amendment | Existing provider, country and global rule resolution, validation and audited setters. Use narrower variants only where supported. |
| Mapping versions, module state and workflow requalification s1698 | Reuse pinned stored-input qualification and existing dispatcher registration. Verify active version, digest, scope and build. |
| s1745 and s1822 | Reuse supported fee/intake autoswitch attempts and first-cycle recovery. Keep all unsupported fields in review. |
| D82 and D74 | Check actual running image, signed results, typed proof, disposition and canonical read-back. Separate reader reuse from executed work. |
| Admin Rules and qualification results | Add provider/field drill-down, effective inheritance path, pending reason, version differences, approved cohort digest, reviewer, rollback target and current receipt. Enforce permissions server-side. |

## Acceptance for both packages

| Case | Required evidence |
|---|---|
| MAINT-01 | All 53 board codes accounted for once. Any unmapped ID is explicit. Every registered field has a state and owner. |
| MAINT-02 | A supported wording change produces one narrow draft. No write before independent qualification. Unsupported or ambiguous operations fail closed. |
| MAINT-03 | One failing descendant prevents an unsafe inherited switch. Qualified siblings on independent scopes proceed. Self-review, expired qualification and stale callbacks fail. |
| MAINT-04 | One scoped change triggers only the dependent keys. Fee-only changes leave intake fingerprints unchanged. Unchanged replay creates zero drafts, reads or writes. |
| MAINT-05 | A warm and a cold slot attest actual image identity. Wrong images and mismatched database proof fail. A failed first result restores only the affected prior pointer. |
| MAINT-06 | Existing mixed jobs, closed runs, lost apply, lease contention, slow summary and partial publication cannot duplicate operations or block unrelated work. |
| MAINT-07 | Two unattended result-bearing cycles with no chat intervention, run IDs, actual versions, timestamps, provider and field reconciliation, database durations, failures and cost. Show zero-action outcomes separately. |
| MAINT-08 | UI shows the same active/draft state as the service. Authorisation and tampered cohort tests pass. Group review cannot select failed keys. |

### Operational controls

Melbourne #3463 is the positive control for field-level stored reuse. Preserve the two original receipts. Use #3482, #3491, #3494 and #3496 for changed cases. Keep the launcher timeout separate. Reconcile the 66 independently qualified deadlines with actual D74 decisions and retention. Exclude unsafe first-year to annual conversions. Do not count a verified candidate as an admission.

Newcastle independent [intake review](https://github.com/msinghbs-ai/coursefinder-admin/blob/7aab49263455761e658e8df62a102b247baf0960/docs/platform/globaled-pim/v7.4/evidence/s2-build-reader/newcastle/PC-UON-INTAKES-20261217.csv) and [IELTS review](https://github.com/msinghbs-ai/coursefinder-admin/blob/7aab49263455761e658e8df62a102b247baf0960/docs/platform/globaled-pim/v7.4/evidence/s2-build-reader/newcastle/PC-UON-IELTS-20261217.csv) are pinned test evidence. Hold Semester 2 for 0100473, 0100474, 095151K, 095153G and 095155F. International-section evidence is required. Preserve the 158 completions and exclusions 106657M, 079931D, 102636D and 088062C. No write decision follows.

Report by provider, field and year. Distinguish course from offering counts. Compare the same cohort at both cut-offs. Net retained gain equals newly filled previously empty keys less previously valid keys lost. Report completions of partial rows, refreshes, corrections, holds, publication lag, previous admissions and already-complete keys separately. No green status from PRs, previews, absent receipts or zero work.

## Retained gate contract from PC-V742-GATES-01

| Gate | Configurable within approved scope | Engine must enforce |
|---|---|---|
| Course identity (four steps for every country: [Course identity in every country](#course-identity-in-every-country)) | Title and main-heading selectors, suffixes, configured identifiers and matching order | Resolve one active course and offering. Exact unique title can qualify without a printed code where permitted. A code shared by several courses at the university proves nothing by itself; the next step (own code, then the exact unique name) is tried if nothing contradicts. Another course's code, a stated absence of the register code, ambiguous titles and different majors are contradictions and cannot fall back to title. |
| Evidence and audience | Approved source roles, URL patterns, companion relationships, international markers and freshness limits | Enforce authorised hosts, provenance, retained hashes, scope, audience and visa exclusions. A URL parameter alone proves no audience. No implicit reuse across courses. |
| Intakes and deadlines | Intake labels, date roles, application-round phrases, calendar references and allowed proof combinations | Require explicit offering, year, period, campus and stream applicability. Apply D11 and Rule B. Deadlines, orientation, rankings and fee years never establish commencement. |
| Fees | Currency labels, schedule selectors, load, year and period vocabulary | Require identity, tuition role, currency, edition, amount and basis. Preserve first-year, annual, semester, whole-course and range semantics. No inferred conversion. |
| Entry and English | Section boundaries, qualification labels, alternatives, prerequisite and band wording | Preserve AER53, country, scale, AND/OR logic, course overrides and every component score. Hold contradictory requirements. Keep description preview and consumer contracts protected. |
| Recovery | Relevant dependency classes, freshness and bounded retry intervals within caps | Enforce expiry, leases, pauses, hard limits, idempotency, prior receipts and the prohibition on blanket replay. Settings cannot waive locks, human review, spend or access controls. |

### Resolution and lifecycle

1. Identify each gate by stable ID, field, schema version, scope, applicability, allowed source roles, typed inputs, bounded match predicates, required checks, alternative proof groups, refusal reason, recovery action, owner and approval class. Predicates use allowlisted operations, bounded regex evaluation and validated field types. Reject unknown operations, unsafe expressions, cycles and conflicting definitions.
2. Resolve only explicitly inherited defaults in global → country → provider → course/variant order within the field. A narrower rule can refine permitted interpretation. It cannot weaken mandatory protections or silently override an exclusion. Require a unique applicable rule and the active module pointer. A missing required pointer, ambiguous scope or invalid digest holds that key. Never select the highest version by number.
3. Save immutable drafts with author, reason, parent, diff, examples and digest. Preview stored evidence without writes. COORD independently qualifies the exact draft against positive and negative cases. Where COORD authored it, Programme Control reviews independently. Bind qualification to scope, hashes, dependencies and build. Only the authorised operator may activate through the audited route after required approvals. A draft or qualified version has no live effect.
4. Pin the effective version and digest per field at dispatch. Recheck at commit. Reject stale callbacks and retain the last valid value. Retire superseded versions without erasing history. Roll back by restoring the previous qualified pointer with an audit reason, then reconcile only affected keys. Any correction to committed data requires its own governed receipt and authority.
5. A new wording or selector using supported operations follows the configuration path without a Pilot build. New operators, source relationships outside approved limits, altered proof semantics or integrity changes require named Rule 0 clearance and gated release. Until migration, the established protected checks remain authoritative.

### Missing map and execution

Extend the indexed course_completeness and gap_controller_state records. Key each parent by provider, course, field and reporting year, and each child by applicable award, registration, audience, campus, stream and offering/period. Preserve country, state, scheme/code where present, course title, delivery, visa scope, expected type and precision. Unknown scope is never a wildcard. Keep distinct missing, unread, held, unavailable, rejected, retained and publication-pending outcomes.

- UniScout and UniFinder attach official and companion URLs, role, selected view, evidence ID, hash, capture and read times, quote location, identity basis and applicability. A newer discovery becomes eligible only after qualification for that scope.
- UniRead performs extraction, source joins and rule evaluation in the existing D82 container. Group compatible missing keys by content hash, effective reader context, field dependencies and build. Preserve per-course proof even when sharing a read. Emit signed typed candidates with source references for each fact. Never stitch unrelated quotes into one asserted source.
- UniAdmit and UniGovern use bounded indexed checks for current scope, proof digest, locks, prior dispositions and claims. UniWrite commits once through the existing transactional writer. UniValidate checks retention and UniPublish verifies Website and Zoho against the committed revision. Recover publication separately. One malformed or held child cannot stop healthy siblings.
- UniTrace records gate ID/version, expected and observed comparison, first failed stage, reason, applicable rule, input fingerprint, evidence references, next owner, retry trigger, attempts, receipt and both consumer revisions. Keep private excerpts in controlled evidence only. Distinguish a missing source from a present source that did not pass.
- Invalidate only dependent keys when evidence, active policy, binding, calendar, lifecycle or protection changes. A fee-list revision must not invalidate an intake. Reuse valid signed output when only the binding changed and the proof contract permits it. An absent response is an unknown outcome. Check lease, nonce, receipts and in-flight work before any authorised bounded retry. No global reset or replay of the 18,453 parked rows.

### Melbourne example and rollout

For an international July start, prove the exact course and offering first. The application page can explicitly name July 2027. A separately approved cross-source rule could instead use a stored companion explicitly confirming July 2027 for the same international stream and campus. Only then may the approved calendar resolve the day. A 2027 Handbook heading plus a July label and a May 2027 application deadline alone fails year proof. A stream-specific restriction remains attached to that stream. Keep the deadline as a separate candidate keyed to the exact intake.

Start with Melbourne stored evidence. Inventory each existing comparison and its owner, preserve current behaviour in shadow comparison, then qualify one field at a time. Do not delay already authorised independent fixes. Wider AU53 use requires provider-specific qualification and existing activation authority. Never infer a global switch from a Melbourne pass.

### Acceptance additions to T01–T20

| Case | Required result |
|---|---|
| GATE-01 · precedence | Active per-field pointer wins over newer drafts. Invalid or conflicting scope holds only that key. Protected checks cannot be disabled. |
| GATE-02 · identity | Unique title without a code passes where allowed. Shared title, conflicting registration and unmatched printed code fail. |
| GATE-03 · source join | Same-offering positive passes after approval. Edition-only, deadline-only, wrong stream, domestic and suspended controls fail with specific reasons. |
| GATE-04 · isolation | Malformed child, lock or stale callback leaves healthy siblings eligible. Active-rule change retries only affected keys. Unchanged replay writes zero. |
| GATE-05 · rollback | Prior qualified digest restored, receipts preserved, no automatic reversal of retained data. Lost response cannot cause a duplicate write. |
| GATE-06 · production | Independent QA verifies deployed revision, actual container execution vs reuse, comparable DB time and failures, first fills vs refreshes/corrections, net coverage and both consumers. Unknown evidence stays held. |


## Course identity in every country

Platform Admin, 28 Dec 2026, 06:09 and 06:48 AEDT. CRICOS is Australia's register only. A page is matched to a course in this order, in every country and for every field. The first step that proves one course ends the search.

| Step | Proof | Where it is configured | Who uses it |
|---|---|---|---|
| 1. Register code | The page prints the course's code from its country's register, and only one active course at that university has the code | `ref.registration_schemes`, rows with `kind = course_registration` and `status = active`: Australia CRICOS, New Zealand NZQA, Canada MTCU (Ontario only). A new country is a new row | The platform, by itself |
| 2. Own code | The university's own course code, printed on the page or in its address | The provider's code pattern and `ref.course_code_schemes` (`printed = true` only; a web page ID is never proof) | The platform, by itself |
| 3. Exact name | The page title, main heading or breadcrumb equals the course name. Capitals, punctuation, "&" and "and" are ignored. Only one active course at that university has the name | Title and heading selectors and suffixes | The platform, by itself |
| 4. Several attributes | The name is close, at least two other attributes agree, nothing contradicts, and only one course fits. Attributes: award and level, major or field, both halves of a double degree, length, campus, faculty, words in the address, the degree's short name | Recorded decision | COORD-S1 decides, under its own name, with the attributes written down and a reverse. Never a writer by itself |

- **A contradiction beats any agreement:** another course's code on the page, another award or level, another major, a page for domestic students only, a past year. The page is refused.
- **"No register code printed" is not a reason to refuse.** The next step is tried.
- **A page that says the course has no register code is a contradiction** (for example "CRICOS code NO CRICOS", or "N/A" in the code column for the only offering). Steps 3 and 4 stop and the page is refused for that course (COORD-S1, 28 Dec 2026, release 339; found by S1-Acceptance on ANU 096442B and Southern Cross 022342G). A code that is simply absent is still not a reason to refuse.
- **A code shared by several courses proves nothing by itself.** On 28 Dec 2026, 12 of 218 MTCU codes were on more than one active course at the same college; CRICOS and NZQA had none.
- **A list, guide or index of many courses is never a course's own page.** It can still be the source of a value read from the course's own row.
- **Identity proves which course a page is about, and nothing else.** Year, international audience, fee basis, amount and locks keep their own checks.
- **State on 28 Dec 2026:** linking pages already uses steps 1 to 3. The course-page fee writer (`security.reader_job_admit_fees_v1`) still takes CRICOS only, and the D74 page route (`security.d74_container_rows_pages_v1`) serves Australia only. **Identity-EveryCountry** (release 337) brings both to this table after step 1 of the cutover. Until it is live, those values stay unwritten.

**Acceptance:** a page with the exact title and no code fills its fee; a New Zealand page fills by NZQA number and a Canadian page by programme code or exact name, through the same function; a page printing another course's code, a page stating the course has no register code, a title shared by two courses, and a domestic page are refused; no country, scheme or university is named in the function.

## Architecture decisions

COORD-S1 takes the decisions this design needs and records them here (Platform Admin, 28 Dec 2026, 06:48 AEDT). The Platform Admin's exact words, and the evidence, are in [V743-DECISION-AUTHORITY.md](coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md). A decision that changes how the platform works is not finished until it is in this table. Newest at the bottom.

| No. | Date | Decision | Taken by | State |
|---|---|---|---|---|
| A1 | 26 Dec | Read the stored copy first; no second paid capture of a page with a good recent copy | Platform Admin, 01:14 | In force |
| A2 | 26 Dec | COORD-S1 decides Layer 4 and data questions by the platform's rules, under its own name, each with a receipt and a reverse | Platform Admin, 22:44 | In force. Scholarships live; course links approved 28 Dec, not built |
| A3 | 26 Dec | The provider types a country accepts come from its configuration row, not from a list in the function (D74-ProviderTypesPerCountry) | COORD-S1 | Approved by name |
| A4 | 27 Dec | A live value proved wrong comes down at once, even without a replacement | Platform Admin, about 06:00 | In force |
| A5 | 27 Dec | UNSW research degrees use the faculty fee, shown as a programme total | Platform Admin, about 06:00 | Decided |
| A6 | 27 Dec | A 2026–27 fee is shown as the 2026 fee, never as 2027 | Platform Admin, about 06:00 | Decided |
| A7 | 28 Dec | The cutover to the generic core runs in steps, each with its own proof, clearance and rollback. Data gap work does not wait for the Platform Admin | Platform Admin, 01:11 | Step 1 on or after 30 Dec |
| A8 | 28 Dec | Decide, check and fix as part of delivery; no new design round before step 1 is live | Platform Admin, 03:23 | In force |
| A9 | 28 Dec | Course identity uses four steps in every country, not CRICOS alone | Platform Admin, 06:09; order and limits by COORD-S1 | Rule in force; writers wait for Identity-EveryCountry |
| A10 | 28 Dec | An exact name must be unique **within the university**, not across the platform. The register code of a country is read from `ref.registration_schemes` | COORD-S1 | Sent as release 338 |
| A11 | 28 Dec | Step 1 of the cutover points ACU and NIDA only. Charles Sturt (on campus) and Newcastle (undergraduate) follow in the next step, with their own rule drafts | COORD-S1 | Sent as release 338 |
| A12 | 28 Dec | Three portals become two: the CourseFinder Admin merges into StudySearch Admin (stakeholders and platform admins); the StudySearch Portal serves counsellors and subagents. The merged Admin takes the v7.4.3 menu, and pages are carried over, not rewritten ([portals](portals/README.md)) | Platform Admin, 06:56; menu, order and method by COORD-S1 | Recorded. Work starts after step 1 of the cutover |
| A13 | 28 Dec | No Subagent or Partner Manager account is invited until subagents are limited to their own proposals in the database | COORD-S1, from the Platform Admin's decision of 30 Nov | In force |
| A14 | 28 Dec | A page that states the course has no register code ("NO CRICOS", "N/A") contradicts the course and stops steps 3 and 4; an absent code does not. A code shared by several courses is not proof alone but is no contradiction (gate row aligned, Programme Control 07:16) | COORD-S1, on S1-Acceptance's 06:55 finding | Sent as release 339 |
| A15 | 28 Dec | A course description is the course's own overview text, read from its own page (`description_v1`). AI-written summaries (prompt v4, and the v5 trial accepted on 5 Dec as PA-040 but never built) are closed. AdmitNow-Field-Description writes the read passage, so its check must not refuse a sentence for matching the page | COORD-S1, from the recipe's field table (21 Dec) | In force for reading. The writer (AdmitNow-Field-Description) no longer waits for step 1 (release 370, 28 Dec 22:05) |
| A16 | 28 Dec | A course of half a year or less never shows a yearly fee made by doubling. It shows the printed amount for the whole course, or none | COORD-S1, from the recipe's fee row (21 Dec: never convert a period) and the Platform Admin's 27 Dec rule on wrong live values | 1 withdrawn; 60 listed for S1-Acceptance |
| A17 | 28 Dec | In Australia, a page that says "not available to student visa holders" is treated as "not for international students": the course shows no start and no fee for them. The page must say it of that course, and nothing on the same page may say the opposite; if it does, the case is held | Platform Admin, 28 Dec 10:17: "Yes to both" | Seven Sydney courses go to S1-Acceptance first |
| A18 | 28 Dec | Outside a country whose reader already labels its register codes, a register code is read only where that country's own label comes before it. The label is a value of the generic rule key `all.register_code_label_patterns`, set per scheme as configuration, never code. A bare number with no label is never read as a code; until a value is proved, the page goes to identity steps 2 and 3 or stays a gap | COORD-S1, from RULE 0 §4, §5 and §7 and the Platform Admin's 06:09 identity order (S1-Build 09:41 QUESTION; release 343 §2) | Decided; built after step 1 as a stage of Identity-EveryCountry |
| A19 | 28 Dec | An official link by itself never proves a fee or a start. The page must also match the course by code or by name. Before names are compared, harmless parts named by configuration (our "(Level 7)", a short form such as "BAcc") are set aside, and exactly one course may be left. A fee or start is never written when the course's own page says it is not open to international students | COORD-S1, from the four identity steps (Platform Admin 28 Dec 06:09, 06:48) and A17 | In draft #2629 (releases 346 to 348), after step 1. The link route already used in Australia stays as it is until the rolled-back test shows what this would change there |
| A20 | 28 Dec | A course whose own page prints its minimum ATAR uses the same university's own ATAR table to answer an Indian or Nepali student. The rank is the printed one, never estimated, never taken from past offers, and never used with another university's table | COORD-S1, from the Platform Admin's standing yes on data gaps (28 Dec 17:18); narrows his 28 October rule "no ATAR-to-band mapping" for this case only | Approved name Entry-CourseOwnAtar (release 365 §6), after step 1 |
| A21 | 30 Dec | A reading a family needs is signed in the container (rule, quote, place) and only checked in the database, as own-code labels and code pairs are; a per-build switch entry is used only where its entry, dry run, reading and write all happen on one build. Every image confirm is followed in one sitting by re-reads, the settings carry-forward, the fee comparison and the renewal of fee-list entries | COORD-S1, hourly run 30 Dec 12:40 (release 494 §2 and §3) | Decided; the closing-dates item `Deadline-ReadInContainer` waits for the Platform Admin's name |

**Still the Platform Admin's:** a screen by name, the frozen website and Zoho API, an irreversible deletion, spend beyond the plans, a privacy or security change (including who may decide what), and anything only his own account can do.

## S3 draft support · PC-S3-AU53-01

[FieldConfig](S3-FieldConfig.md) prepares assigned Extraction Rules. [FieldEvidence](S3-FieldEvidence.md) prepares Acceptance Rules on separate scopes. Both report through the [mailbox index](coord-s1/mailbox/README.md). Existing qualification, activation, engineering and admission authorities are unchanged.
