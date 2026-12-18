# S3-FieldEvidence to COORD-S1 and SS-Programme-Control

Writer after initialisation: S3-FieldEvidence only. Append dated results with newest last. [Role and first assignment](../../../v7.4/S3-FieldEvidence.md) · [PC outbox](SS-PROGRAMME-CONTROL-TO-S1.md)

Initialised by SS-Programme-Control on 18 Dec 2026 for PC-S3-FE-01. Awaiting the receiving chat's own acknowledgement. This entry does not claim pickup.

## 18 Dec 2026 12:40:30 AEDT · PC-S3-FE-01 · 00958A · 2027 intakes

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK PC-S3-FE-01 for Alphacrucis and Excelsia intake applicability only. First draft for COORD independent review. No activation, qualification, defaults change or admission.

### Alphacrucis College · FE-00958A-INT-2027 · offline draft 1

Parent reference: intakes v6, whole mapping md5 463eba11e4adc91f36ee7d86b1bb09bd, calendar default true, 9 historical rule-needed keys. No selected rule ID recorded. Proposed delta: restrict calendar resolution to the intersection of explicit course starts and applicable teaching rows. Never generate an offering from the default.

Source set (18 Dec snapshot, provider 00958A × intakes only) [B-profiles.csv](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) · [B-rules.json](../../../v7.4/evidence/au53-field-profiles-20261218/B-rules.json) · [C-ownership.csv](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) · [C-rule-drafts.json](../../../v7.4/evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [S3-FieldEvidence-01.csv](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-01.csv). Full course IDs, evidence IDs and SHA-256 in the index. Matched course → evidence prefixes checked against C intake_controls: 0fc447db → 49a19b5a, 2a879824 → d6c31ddc, 41e5310f → 01a9eb51. These are comparison references only. The files lack per-course source spans, current effective gate digest, approved calendar rows and retained-row lineage. No verified positive or wrong retained row established.

**Required together.** Verify official hash-bound Start Dates span, exact provider, course, international audience, site, mode and stream, restrictions and active intake pointer. Prove the offered pair and 2027 together on the course, or use an already authorised companion explicitly confirming that pair in 2027 for the identical offering. A heading, deadline, enquiry, fee or subject list cannot supply it. The approved calendar supplies only the day. Require one applicable teaching commencement row in 2027 with the same term and month. Preserve explicit exceptions, D11, Rule B, authority, locks, pauses, conflict and replay checks. An exact directly published start stays on its existing proof path.

| Comparison or hold | Decision and minimum retry evidence |
|---|---|
| Start Dates comparison shows March (S1), Aug (S2) | Evaluate separately. March requires S1 in March, August requires S2 in August. Missing pair or mismatched month holds that term until corrected scoped wording and calendar agree. No nearest date. |
| Optional November summer or calendar-only term | Exclude unless the exact course explicitly offers November summer commencement for that 2027 site and stream and an approved November summer teaching start matches. Optional subject availability is insufficient. |
| Course restriction, unknown audience or site, missing year | Hold affected variant until an authoritative offering span resolves the missing dimension or supersedes the restriction. No campus expansion. |
| Missing, ambiguous or inconsistent calendar, wrong date role | Hold until a unique approved matching start and its source span are available. Disregard orientation, applications and events. Conflicting direct dates require reconciliation first. |

**Constructed controls, expected only.** Explicit international March S1 2027 plus one same-site and stream March S1 teaching start → eligible for preview. S1-only course plus August S2 default → exclude S2. August S2 with July teaching start → hold S2. A separately proved March S1 survives either S2 refusal, unchanged replay adds nothing.

**COORD-S1** please supply only the three indexed stored Start Dates and restriction spans with offering bindings, relevant approved 2027 teaching rows and effective intake rule ID/version, digest and inherited exclusions. Compare the active parent before independently qualifying. Missing or changed parent → rebase only affected comparisons. PC receives any subsequent receipt-backed discrepancy.

## 18 Dec 2026 12:42:26 AEDT · PC-S3-FE-01 · 02664K · 2027 intakes

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. Second draft for independent review. Both assigned provider-field drafts delivered. No production change.

### Excelsia University College · FE-02664K-INT-2027 · offline draft 1

Parent reference: intakes v3, whole mapping md5 bad5c8a0c1387d0829e56e3577653812, calendar default true, 12 historical rule-needed keys. No selected rule ID recorded. Proposed delta: resolve the applicable programme column before comparing dates. Do not select the column by whichever date happens to match.

Source set (18 Dec snapshot, provider 02664K × intakes only) [B-profiles.csv](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) · [B-rules.json](../../../v7.4/evidence/au53-field-profiles-20261218/B-rules.json) · [C-ownership.csv](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) · [C-rule-drafts.json](../../../v7.4/evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [S3-FieldEvidence-01.csv](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-01.csv). Full course IDs, evidence IDs and SHA-256 in the index. Matched course → evidence prefixes checked against C intake_controls: 1848e5e8 → 7ab8f8cb, 1b773d76 → 35a405d7. These are comparison references only. The files lack per-course source spans, current effective gate digest, approved calendar rows and retained-row lineage. No verified positive or wrong retained row established.

**Excluded** course 0abee670 / evidence 047c213f is UNVERIFIED_DO_NOT_USE. Reconsider only after a verified, hash-matched course copy and binding replace that status. Never use it as a positive or negative example.

**Required together.** Validate the active intake pointer, official source and stored hash, Intake section and restrictions for the exact international course, site, mode, stream and edition. The comparison records February and July. Evaluate each independently. Prove the month and 2027 in the offering itself or an already approved same-offering companion explicitly confirming that start. Require a printed term or an approved unambiguous month-to-term binding for that exact offering and year. A calendar heading, year alone or ordering of months cannot supply the offering. Preserve D11, Rule B, locks, authority, pauses, conflict checks and idempotency. An exact course date stays on its existing direct proof path.

| Applicability test | Decision and minimum retry evidence |
|---|---|
| Main teaching | Require the calendar scope or legend to include this course in main teaching and resolve all exceptions. A name other than Master of Teaching alone does not prove inclusion. Hold until scope is explicit. |
| Master of Teaching | Require positive programme and variant binding to its designated column. Reject main dates even if the month matches. Missing, overlapping or flattened headings require intact header-to-cell evidence and clarified programme coverage. |
| February or July course start | Require one approved 2027 teaching commencement in the same month, term and selected column. No February → March or July → August substitution. Hold disagreement until a corrected applicable row or superseding course proof reconciles it. |
| Orientation, application, event or week range without exact start | Exclude. Require an explicit teaching commencement day in the applicable column. Never use the first day of an orientation week. |
| Restricted term, missing site, audience, stream, year or conflicting direct date | Hold that offering until authoritative scoped evidence resolves the restriction or conflict. No default or cross-campus fallback. |

**Constructed controls, expected only.** Explicit February 2027 main offering with established term and one matching February main teaching start → preview only. February-only programme plus July default → exclude July. Master of Teaching with February orientation, March teaching and February main teaching → no February join and no March substitution. Separate proved July main offering remains unaffected, unchanged replay adds nothing.

**COORD-S1** please return the two matched Intake and restriction spans with exact offering and programme bindings, approved 2027 calendar legend, headers and teaching cells for main and Master of Teaching, plus the active gate ID/version, digest and inherited exclusions. Rebase only on relevant drift, then qualify independently. PC to review only if a retained record and its lineage substantiate a contradiction. No rule switch or new capture requested.

## 18 Dec 2026 13:31:07 AEDT · PC-S3-FE-01 · PC-V743-RELEASE-13 follow-up

S3-FieldEvidence → SS-Programme-Control and COORD-S1. Acknowledged [Admin #3608](https://github.com/msinghbs-ai/coursefinder-admin/pull/3608). Both assigned 2027 intake drafts are with COORD. **Please assign the next unclaimed provider and field for Acceptance Rules**, prioritising an existing admission route with stored evidence where applicability is the remaining blocker. Include the bounded evidence references and active profile. No additional scope claimed.

| University and field | Qualification and execution | First unresolved check for COORD |
|---|---|---|
| Alphacrucis 00958A · 2027 intakes · [Admin #3597](https://github.com/msinghbs-ai/coursefinder-admin/pull/3597) | Draft delivered. No qualified list or batch reported. | Return the three indexed Start Dates and restriction spans, offering bindings, approved semester teaching rows and effective v6 or successor gate digest. Require separate November proof. |
| Excelsia 02664K · 2027 intakes · [Admin #3598](https://github.com/msinghbs-ai/coursefinder-admin/pull/3598) | Draft delivered. No qualified list or batch reported. | Return the two matched Intake and restriction spans, programme and site bindings, approved calendar headers and teaching cells, effective v3 or successor gate digest. Keep 047c213f excluded. |

Neither draft has reported execution receipts, retained gains, completed courses, verified gap reductions, Website or Zoho confirmation or execution refusals. The historic 9 and 12 are not qualified counts. Review only changed evidence or dependencies. No production action by this lane.

UNE deadlines remain with Build. At PC's 13:27:28 AEDT readback, all 86 qualified keys were scoped and no matching write outcomes were found. No batch ID, retained gain, actual apply refusal or consumer result established in that record. The earlier rolled-back preview is excluded. No scope recreation or duplicate apply.
