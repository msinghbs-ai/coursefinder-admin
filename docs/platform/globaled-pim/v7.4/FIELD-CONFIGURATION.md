# Field configuration and ownership · v7.4.3

PC-V743-FIELD-OWNERS · 18 December 2026 · [Approved contract](README.md#retained-gate-contract-from-pc-v742-gates-01)

Use **Field configuration** as the heading in design and Pilot Admin. A **Field profile** shows the effective settings for one provider, field and applicable offering. Under it, **Extraction rules** describe where and how to read a value. **Acceptance rules** describe the evidence needed to accept it. **Protected checks** show requirements a profile cannot change. “Reader” and “gate” remain valid technical terms in existing APIs, audit history and tests. No service, schema or permission changes follow from these names.

## Workbook and scoped submission

PC-V743-AU53-25 · Platform Admin direction, 18 Dec 2026. Use the private Google Drive workbook “StudySearch AU 2027 — Course links and academic entry register”. Open Field Configuration AU53. Match provider code K and owner O, sequence P, reviewer Q and dependency R. S opens the university tab and T opens its academic entry tab at the current working section. Chat ownership row 34 contains the handover. Each portfolio owner may now update only their own two sections per provider. Preserve earlier rows, other owners and historic baselines. PC maintains the shared index and reconciles results. Never create duplicate tabs, publish the private address or change sharing permissions. If the connector lacks access, deliver the exact tab and keyed update to PC in the existing outbox and keep working.

Use [recipe v0.8](../../UNIVERSITY-GAP-FILL-RECIPE.md) and existing container evidence. Compare every applicable field. Prioritise proved but unwritten F cases. Record course and offering IDs, field, printed evidence reference and hash, active profile and digest, typed result, acceptance, refusal or exact scope, next action, receipt, canonical retention, Website and Zoho. Keep one AER row per applicable course, country and qualification with scale, prerequisites and alternatives. References and old gaps need current checks before any submission.

**Proceed without a new chat approval** for already independently qualified, current and authorised keys on an unchanged active profile. The assigned owner may submit through an existing permitted UniAdmit control for one exact row or an exact field manifest, or follow the existing automatic submission. Check in-flight work, scope digest, expiry, locks, exclusions and idempotency first. Use the same signed proof, validator and writer for both paths. Never substitute a provider batch for one row. If there is no exact permitted control, preserve automatic processing and report the missing transition to PC. Never use direct SQL, a manual batch, spreadsheet automation or a new credential. No new capture or spend.

**Changed configuration** needs independent qualification and permitted activation. New field validation rules belong in the versioned Field Profile wherever supported. The container supplies typed proof. UniAdmit and UniGovern enforce the protected checks and UniValidate verifies the write. No spreadsheet or chat can mark a validation as passed by assertion. COORD reviews S3 work. PC reviews COORD changes. Continue other qualified work in parallel.

## Who owns a decision?

Under [PC-V743-AU53-22](COORD-S1.md#independent-au53-portfolios) one assigned owner prepares both rule sets for each provider cohort. S3 chat names indicate their original specialities. Neither requires a parallel draft from the other. COORD independently reviews S3 work. Programme Control independently reviews COORD work. Existing activation and admission controls continue.

| Display name | Existing module | Accountable action |
|---|---|---|
| Source evidence | UniScout with UniFinder | Identify the official view, source role, edition and stored copy. COORD-S1 owns unresolved source work. |
| Field configuration | UniFinder | COORD-S1 owns both rule sets across AU53. UniFinder drafts both. Programme Control can prepare draft pairs and tests from evidence. Where no separate author is active COORD-S1 drafts. |
| Qualification | Existing requalification route | COORD-S1 independently reviews UniFinder or Programme Control drafts. SS-Programme-Control independently reviews COORD-authored drafts. If authorship overlaps, require an independent authorised reviewer. No self-approval. |
| Activation | Existing authorised switch or operator | COORD-S1 sequences release. Verify authority for each rule set separately. Only supported, authorised activation may change the effective pair. Use existing authorised automation or operator permissions. Refer access gaps to PC. Build is engineering-only. |
| Extraction | UniRead | Read pinned evidence in the container with the effective profile and return typed candidates and source spans. |
| Admission and protection | UniAdmit and UniGovern | Check the signed candidate against original evidence and effective acceptance rules. Enforce identity, current scope, locks, authority and idempotency. A refusal identifies the specific comparison. |
| Commit and verification | UniWrite, UniValidate, UniPublish | Commit once, verify canonical retention and check Website and Zoho. Recover only the failed stage. |
| Shared software | S1-Build | Own reproducible execution defects, missing generic operations, integration and deployment under existing approvals. |
| Delivery acceptance | SS-Programme-Control | Verify independent outcomes and release evidence. Platform Admin retains protected decisions and new authority. |

Delivery acceptance is separate from a field's acceptance rules. No additional chat, queue or routine PC approval stage is required.

## Field delivery from evidence to admission

PC-V743-AU53-24. Begin with the [University gap-fill recipe v0.8](../../UNIVERSITY-GAP-FILL-RECIPE.md#au53-operating-instructions). Follow the Melbourne, Sydney and Newcastle evidence examples, classify A–G and release eligible F cases first. Include lessons in existing handoffs.

PC-V743-AU53-23 · 18 Dec 2026 · applies across [all portfolios](COORD-S1.md#independent-au53-portfolios). A queue of strict fee and date phrases covers only part of the work. Reconcile the actual offering, field, configuration and consumer path. Do not treat missing module support, a closed gap, a blank, or a historical count as proof of completion or eligibility.

### First bounded assignments

The 16:45 AEDT sample selected up to three active international courses per provider with missing course delivery mode or campus relationships. This is an exception list for review. L means course_url null, M means course delivery_mode null and C means no course_campuses row. The letters refer to different targets. Recheck scope, publication, existing claims, proof and locks before release. Use the exact CRICOS code including leading zeroes.

| Draft owner | Provider | Course and comparison |
|---|---|---|
| S3-FieldConfig | 04249J | 115657C LM, 115656D LM, 115659A LM |
| COORD-S1 | 00026A | 093857C LM, 099884G LM, 0100199 M |
| S3-FieldEvidence | 00098G | 088869G LM, 088868J LM, 083509F LM |
| COORD-S1 | 00114A | 093041K LM, 0100140 LM, 090298J LM |
| S3-FieldConfig | 00099F | 119209F LM, 063721A LM, 119210B LM |
| S3-FieldConfig | 01595D | 064652A LM, 028849J LMC, 076977C LM |
| S3-FieldConfig | 01241G | 096003C C, 081532A LM, 102201J LM |
| S3-FieldConfig | 00125J | 072172F LM, 079340E LM, 096885G M |
| S3-FieldEvidence | 02948J | 071256K LMC, 114817M LM, 112541F M |

1. COORD supply the existing source ID, hash, active digest, latest failed comparison and current eligibility for changed candidate keys through the existing outbox. Check previously qualified sources and the register before any new work. S3 starts from available records in parallel. Distinguish a missing official link from an absent usable source. For the former, resolve the official-link route first. Continue any independently bound fields without waiting.
2. Prioritise 0100199, 096885G and 112541F for a course versus campus delivery comparison. 24 sampled courses have a campus mode and a blank course mode. Establish whether the consumer already projects that value and whether all relevant offerings support it. Preserve more specific campus values. Never copy a campus default to a course. UNSW 028076E and Adelaide 117889D have a combined course mode and an on-campus relationship in the sample. Preserve both as controls.
3. Reconcile 028849J and 096003C where a closed campus state coexists with no campus relationship. Keep Southern Cross integrity holds and the 2024 page exclusion. Route 071256K missing campus mapping separately. Preserve Flinders intake protection, Sydney 093857C hold and all existing pauses. A held case is a control only.
4. For each provider in your portfolio continue beyond this sample across the fields below. Use current changes and stored material. Record a specific source or operation gap and trigger once if blocked. Where an official source is missing, send UniScout the exact provider, course, field, missing source type and failed existing pins via COORD. No new capture authority. Avoid repeating unchanged screens.

### Field-specific checks and release

- **Course links.** Try existing official course, handbook and approved aliases by course and provider. Confirm course, variant, audience, edition and unique binding. Exclude search, navigation, shared ambiguity and mismatched codes. Separate blank first links from repairs. Use the existing official-link writer and verify the resolved URL. Reopen only dependent fields on a changed binding.
- **Fees and starts.** Inspect the exact course block and independently approved schedule or calendar. Bind year, currency, amount, basis and audience to a single fee row. Preserve the printed period. For intakes bind only printed terms, actual commencement dates, campus and stream. Exclude fee ranges, marketing amounts, application opening, orientation and unsupported defaults. Keep the deadline tied to the specific active intake. Reuse the verified Melbourne, UNE and Newcastle patterns solely where evidence matches.
- **Delivery, study load and location.** Resolve course mode, campus-specific mode, full/part-time load and physical campus as separate properties. Match the explicit offering and approved campus ID against the existing registry and Layer 1 relationship. No inference from postal addresses, duration, online applications or a provider-wide campus list. Verify the actual supported writer and consumer fields. Keep unsupported relationship changes held. No new campus writer is approved here.
- **Academic entry and English.** Check course-level prerequisites and alternatives before any applicable provider minimum. Keep India, Nepal and global qualifications separate with scale, equivalence and audience. Test the resolved consumer result. Bind IELTS overall and each explicitly printed band to the same requirement group. Count band additions as completions separately.
- **Scholarships.** Reconcile the existing scholarship source, admission log and publication path separately from the ten course fields. Match award, cycle, audience, amount or benefit, closing status, eligible courses, explicit exclusions and existing award identity. Distinguish provider-wide eligibility from a named course. No invented links or course-field writer. Continue description and duration using the table below.
- **Release.** Return exact keys, current blank or correction status, pinned proof, effective version and digest, minimal supported pair or reuse, positive and negative tests and first refusal. COORD independently qualifies S3 drafts and PC reviews COORD drafts. Release each qualified authorised scope immediately through existing controls. UniAdmit handles supported admissions and the existing scholarship service handles awards. Never infer authority from a draft. Check trigger, batch, receipt, canonical value, validator and both consumers. If no receipt, identify selection, proof, writer or publication failure and owner. Resume only the failed transition. No routine Build batch, blanket replay or repeated status PR.

## Starter profiles for the AU53 register

Join by exact Field in the [COORD snapshot](../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v2.csv). All 530 rows map to one of these ten designs. They are review guidance, never executable defaults. A registered field does not imply an available module. Use only supported operations and independently qualified scopes.

| Field | Extraction rules to configure | Acceptance evidence | Negative control |
|---|---|---|---|
| official_url | Official host, course path, canonical and audience view | Resolve one active course and applicable variant under the identity contract | Search result or conflicting printed code |
| provider_tuition | Tuition section, amount column, currency, period and edition wording | Same course, fee row, edition, audience, currency and printed basis | Pro-rata row, adjacent amount or converting semester to annual |
| intakes | Commencement section, term aliases, date formats and calendar source | Explicit offering, year, term, campus, stream and applicable start | Application deadline or orientation used as start |
| deadline | Application section, closing phrases, date role and calendar relationship | Exact active intake, term and start with applicable course scope and permitted deadline | Duplicate dates, wrong pathway or unverified past-date display |
| english | Test name, overall score and named component labels | Exact course applicability and all claimed components in the same requirement group | Inferring each band from overall or overwriting conflicting retained values |
| academic_entry | Qualification and country headings, scales, prerequisites and alternatives | Preserve AER53 course overrides, grouping, country, scale and prerequisites | Applying a general minimum over a course override |
| description | Course overview boundaries and exclusions | Bound course, permitted content and existing preview controls | Navigation or unrelated marketing copy |
| duration | Study load, time units and range wording | Same course variant, study mode, duration and unit | Treating part-time duration as full-time |
| campus | Location headings and approved aliases | Explicit delivery location for the offering | Provider postal address |
| delivery | Mode labels and approved vocabulary | Mode applies to this offering and audience | Online application link treated as online delivery |

## Provider-specific draft examples

These are proposed interpretations and controls. Check the current registration, stored evidence and supported operations before relying on them. Course codes below identify tests only.

| Scope | Proposed extraction | Proposed acceptance and control |
|---|---|---|
| Melbourne 00116K · deadline | Map “applications due” and “- applications close” to a closing date within the named intake clause. | Match clause, intake, audience and year. Keep March and July separate. Use retained D1N receipts as controls without replay. |
| Melbourne 00116K · english | Read the IELTS overall and four explicitly labelled bands from the relevant entry tab. | Compare each component and preserve existing scores. Hold 029294J and 075490A while only shared provider-level identity is established. |
| Newcastle 00109J · deadline | Check existing rules 366–368. Resolve configured section, term heading, date role, label order and permitted separators. | Require agreement between international course section, active intake and central term by year, term and start. Hold 106657M pending applicability. Repeated conflicting labels stay held even at the third occurrence. Keep past dates separate until consumer handling is verified. |
| Sydney 00026A · provider_tuition | Treat a proven Year 1 tuition column as first_year within its registered table. Keep EFTSL as load context. | Confirm table-specific currency, audience, edition and row identity. Do not map to annual. If verified apply rejects first_year, retain the hold and identify that shared capability separately. |

## Applying a profile without duplicating work

1. Use the existing register and compare current effective versions with the snapshot. Record field, provider, offering scope, inherited source, evidence ID and hash, actual build, current comparison, owner and next action. An empty pointer is not permission to use a draft.
2. Reuse a validated inherited profile when it fits. Draft only the changed extraction or acceptance predicates, with parent digest and reason. Include expected outcomes for a positive example, a negative example, a conflict and an unchanged sibling. Never infer applicability from another university.
3. Compare old and proposed results on the same stored inputs. Verify the actual caller, dependency digest, independent reviewer and affected descendants. A mapping version alone cannot prove which acceptance rule executed. Show “unverified” where gate provenance is missing.
4. Use existing governed release and rollback controls. Where an atomic change is unsupported, retain the last valid pair. Keep unrelated eligible work moving. The ordinary configuration route needs no software release.
5. Record field, rule ID/version, expected and observed values, evidence, decision, recovery owner and trigger. Verify retained writes and both consumers separately. Report closures, tests and equal values outside gains.

The 18 December v2 snapshot lists 30 provider-field groups across 14 providers with PASS 3 as the next action. Of those, 27 report no active mapping or entry pointer in the course-page location column. Reconcile those against current module support and inherited rules before drafting selectors. These are historical routing observations, not a live backlog or an instruction to reprocess.
