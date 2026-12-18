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
