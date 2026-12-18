# Field configuration and ownership · v7.4.3

PC-V743-FIELD-OWNERS · 18 December 2026 · [Approved contract](README.md#retained-gate-contract-from-pc-v742-gates-01)

Use **Field configuration** as the heading in design and Pilot Admin. A **Field profile** shows the effective settings for one provider, field and applicable offering. Under it, **Extraction rules** describe where and how to read a value. **Acceptance rules** describe the evidence needed to accept it. **Protected checks** show requirements a profile cannot change. “Reader” and “gate” remain valid technical terms in existing APIs, audit history and tests. No service, schema or permission changes follow from these names.

## Who owns a decision?

Under [PC-V743-AU53-22](COORD-S1.md#independent-au53-portfolios) one assigned owner prepares both rule sets for each provider cohort. S3 chat names indicate their original specialities. Neither requires a parallel draft from the other. COORD independently reviews S3 work. Programme Control independently reviews COORD work. Existing activation and admission controls continue.

| Display name | Existing module | Accountable action |
|---|---|---|
| Source evidence | UniScout with UniFinder | Identify the official view, source role, edition and stored copy. COORD-S1 owns unresolved source work. |
| Field configuration | UniFinder | COORD-S1 owns both rule sets across AU53. UniFinder drafts both. Programme Control can prepare draft pairs and tests from evidence. Where no separate author is active COORD-S1 drafts. |
| Qualification | Existing requalification route | COORD-S1 independently reviews UniFinder or Programme Control drafts. SS-Programme-Control independently reviews COORD-authored drafts. If authorship overlaps, require an independent authorised reviewer. No self-approval. |
| Activation | Existing authorised switch or operator | COORD-S1 sequences release. Verify authority for each rule set separately. Only supported, authorised activation may change the effective pair. S1-Build performs an operator step only where assigned. |
| Extraction | UniRead | Read pinned evidence in the container with the effective profile and return typed candidates and source spans. |
| Admission and protection | UniAdmit and UniGovern | Check the signed candidate against original evidence and effective acceptance rules. Enforce identity, current scope, locks, authority and idempotency. A refusal identifies the specific comparison. |
| Commit and verification | UniWrite, UniValidate, UniPublish | Commit once, verify canonical retention and check Website and Zoho. Recover only the failed stage. |
| Shared software | S1-Build | Own reproducible execution defects, missing generic operations, integration and deployment under existing approvals. |
| Delivery acceptance | SS-Programme-Control | Verify independent outcomes and release evidence. Platform Admin retains protected decisions and new authority. |

Delivery acceptance is separate from a field's acceptance rules. No additional chat, queue or routine PC approval stage is required.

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
