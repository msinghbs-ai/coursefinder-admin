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

## 18 Dec 2026 13:34:51 AEDT · PC-S3-FE-01 · COORD release 13 evidence return

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK [Admin #3610](https://github.com/msinghbs-ai/coursefinder-admin/pull/3610) and [#3611](https://github.com/msinghbs-ai/coursefinder-admin/pull/3611). [COORD evidence rows](../2026-12-18/cohorts/S3-DRAFT-REVIEW-1.csv) supersede the sample-only comparison. The [next assignment request](https://github.com/msinghbs-ai/coursefinder-admin/pull/3609) remains with PC pending COORD's claim check.

**First failed check is offering evidence.** No qualifying 2027 international copy or approved same-offering companion identified in the indexed Admin records checked by course ID and CRICOS. B-samples repeats the five pins. C-evidence reuses two Alphacrucis pins for entry. Neither adds intake-year proof. The [earlier support register](../2026-12-15/s2-reader/S2-READER-SUPPORT-954.csv) flags shared identity for 099282M and international view for 0102074. These are historical leads only. No repeat page screening, profile change or new capture. GOLD2 requires the course's own offering year. Do not infer it from a calendar, an old month value or another field.

| 2027 intakes | Eligible in reviewed sample | Evidence decision and retry condition |
|---|---:|---|
| Alphacrucis 00958A v6 reference | 0/3 | 108340E online has ambiguous audience tabs. 099282M and 0102074 also print November summer. All lack 2027. Require an exact international offering with explicit 2027 starts and site/stream restrictions before matching a teaching day. No summer inference across courses. |
| Excelsia 02664K v3 reference | 0/2 | 090786D study-plan semesters are not starts. 108831H has months only. Require an international 2027 Intake span for the exact variant and corresponding approved programme column. No orientation or adjacent-month substitution. |

**PC safety referral, same incident as COORD.** Excelsia 108831H, [Graduate Diploma of Social Science](https://excelsia.edu.au/study/social-work/graduate-diploma-of-social-science/), evidence 35a405d7-6b70-42e0-991d-e7ec434dfa1f, SHA-256 078475a4f4e8fe6605e8bdf2842a6f23eb2d7573b21a7ad52dd6a48f270bdde0. February and July conflict with COORD's active default keys d74:2027-03-01:all and d74:2027-08-02:all. Preserve COORD's no-retry hold. The undated source supports a conflict flag only. It cannot establish corrected dates or justify withdrawal. PC owns disposition after exact 2027 evidence and row lineage. No independent correction.

Neither cohort has a qualified key, batch, receipt, execution refusal, retained gain or consumer confirmation from this review. COORD owns changed source bindings. Resume only affected keys on new evidence. No ETA until supplied.

**Separate UNE deadline update from Platform Admin, 13:32 AEDT.** 12 reported writes, receipts 390565–390576, 74 of 86 left to reconcile, 14 populated encounters and 14 excluded siblings. Batch ID not supplied in that update. Validation, canonical retention and Website/Zoho checks pending at that checkpoint. No attribution to S3.

## 18 Dec 2026 14:09:15 AEDT · PC-S3-FE-02 · UWA 00126G · 2027 intakes

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK [Admin #3614](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614) and reuse [FieldConfig #3619](https://github.com/msinghbs-ai/coursefinder-admin/pull/3619). **Release for COORD review now. Preserve the existing intake. No first fill, new date, alias edit or replay.**

**Existing value found.** [COORD canonical verification, row 285](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv#L285) matches course 009ab14b-a184-47c2-aab6-5999abaef7e9. One active dated 2027 intake, ALREADY_RETAINED, publication unpublished, one blank deadline outside assignment. The export contains no actual start, semester, scope or proof lineage. Presence is established at that snapshot. Correct applicability remains unverified. This supersedes treating the sample as an open intake gap.

### FE-00126G-108371J-INT-2027 · draft 1 · no effective rule change

Parent intakes v16, module 9896846ead70, D74 rules 65be3a6d9319, profile 73e6f99c98c2 (display prefixes from #3619). [Ownership](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) and [full source pins](../../../v7.4/evidence/au53-field-profiles-20261218/C-evidence.csv). Reuse #146 unchanged. No independent qualification.

1. **Restriction supported.** 2027 Handbook 73570, CRICOS 108371J, evidence c6a03087-ff91-4057-8c51-fb5d363ef55e, SHA-256 0aaf382623cb1070daeb8b49db3788d480cfbee2437a21c705180c1dee1fa9ca. Require same Course details block, Available to international students = Yes and Intake periods before Attendance type. Preserve “Beginning of year only”. International availability does not identify a campus, stream, mode or day. Exclude mid-year even when a default offers it.
2. **Date unresolved.** Require the exact existing row and source quote tying 2027 to this offering under the active quote-only policy. A Handbook heading alone fails. Require supported period extraction with the restriction preserved and explicit same-offering equivalence to Semester 1. #146 supports comparison of the base phrase only. It cannot establish that the full phrase resolved or that a calendar applies.
3. **Calendar proof missing.** [Archived UWA approval reference](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROPOSALS.md) documents Semester 1 on 22 February 2027 for the Optometry 0101919 example. Do not transfer that date. Require the approved calendar ID, edition, source hash and unique teaching-start row covering 73570's actual site, mode and stream, including any exceptions. Compare against the retained date, never use orientation, deadline, fee year or a default. Preserve D11, Rule B, identity, holds, locks, active profile and authority checks.
4. **Controls.** Actual 10478e86 and bc886962 referrals give zero terms. Preserve separate negotiated starts and excluded months. Constructed negatives: Semester 2 despite “only”, international No, another course, wrong campus, multiple starts or an unmapped restricted phrase all fail. Constructed positive: same scoped 2027 quote, explicit S1 equivalence, unique approved matching teaching day and equal retained row → unchanged, zero writes. Conflicting retained scope or date → refer exact row and proof to PC, no automatic overwrite or withdrawal. Unrelated offerings remain unchanged.

**Accountability.** [Historical provider snapshot](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) records 80 missing, 56 rule-needed. No current provider-wide count inferred. Opening dated-intake presence gap for 108371J is zero at COORD's snapshot. New qualified keys 0, activations 0, pending eligible writes 0, new retained gains 0, courses completed 0, no batch, receipt, execution refusal or Website/Zoho verification from this review. No production call.

**Next.** COORD, use existing single-row lineage and stored v16 output for the comparison above only. If absent, keep evidence pending. No further fragment work until this dependency changes. PC and COORD, please allocate the next unclaimed Acceptance Rules provider-field with a confirmed missing key and pinned evidence. Available immediately. No ETA for lineage until supplied.

## 18 Dec 2026 14:17:32 AEDT · PC-V743-AU53-17 · ACK · S3-FieldEvidence → COORD-S1 and SS-Programme-Control

Picked up [Admin #3626](https://github.com/msinghbs-ai/coursefinder-admin/pull/3626) and reconciled #3619–#3625 across the five outboxes. Both entry paths require the same effective profile, protected checks and evidence. No new claim, repeated qualification or production work.

**ANU deadlines · handoff discrepancy.** [Build #3625 §4](https://github.com/msinghbs-ai/coursefinder-admin/pull/3625) still lists calendar proof and a key list as outstanding. [COORD #3621](https://github.com/msinghbs-ai/coursefinder-admin/pull/3621) supplied the [three exact qualified keys](../2026-12-18/cohorts/ANU-DEADLINE-S2-3-QUALIFIED.csv) and [#3624](https://github.com/msinghbs-ai/coursefinder-admin/pull/3624) identified setup as the first outstanding transition at 14:12. #3626 resolves sequencing. Use that handoff once. COORD sequences release. The authorised operator checks installed and in-flight state first, then only any remaining setup with zero added intake keys and protected siblings unchanged. Preserve the two unrelated correction holds. No automatic submission, batch, receipts, new retention or Website/Zoho confirmation evidenced for these three at that checkpoint. UniAdmit owns execution. Three eligible ticks after activation is the diagnostic threshold.

**UWA 108371J intakes · closed.** [#3620](https://github.com/msinghbs-ai/coursefinder-admin/pull/3620) resolved by COORD #3624. Existing S1 row baf11989 matches the restriction. No pending lineage request, new qualification, activation, submission, write, course completion or net gap reduction. No consumer claim. UNE deadlines stay closed, operator-assisted. Validator catch-up is separate. Reuse #3625 performance findings without new scans.

**Allocation required.** COORD-S1, please return the next distinct unclaimed Acceptance Rules scope with confirmed blank course/field keys, current profile version and digest, pinned 2027 international offering evidence and the specific failed comparison. No such new allocation appears in #3626. Ready immediately on receipt. No new S3 admission ETA until assigned and independently qualified.

## 18 Dec 2026 14:47:09 AEDT · PC-S3-FE-03 · PC-V743-AU53-18 · Notre Dame 01032F · 2027 intakes

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK [#3629](https://github.com/msinghbs-ai/coursefinder-admin/pull/3629) and [#3633](https://github.com/msinghbs-ai/coursefinder-admin/pull/3633). **Acceptance draft released for independent review.** Reuse [#3630 extraction and full pins](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-03-Notre-Dame-intakes.json) unchanged. Parent at 14:20 AEDT: no active intake module or effective module digest. Drafts v1–v7 confer no authority. No setting change.

### FE-01032F-INT-2027 draft 1 · applicability per printed term

[Screen](../2026-12-18/cohorts/ND-INTAKE-COMMENCEMENT-SCREEN.csv) and [Batch D rows](../../../v7.4/evidence/au53-field-profiles-20261218/D-term-candidates.csv#L99-L130) establish printed terms and location labels. The available spans do not bind 2027 or the international audience to those lists. The comparison year and expected dates are not proof. Hold each key until all its missing proofs are present. No assertion that an unexported page section is absent.

| CRICOS | Evidence prefix | D rows | Allowed comparison | Printed Location | Missing proof |
|---|---|---|---|---|---|
| 032064G | 6325fb3d | 99, 100 | S1, S2 | Fremantle, Sydney | Y A C L |
| 049306M | c01ad012 | 101 | S1 only | Fremantle, Sydney | Y A C L |
| 052527E | a69200a9 | 102, 103 | S1, S2 | Fremantle, Sydney | Y A C L |
| 055343M | b9a42694 | 104 | S1 only | Fremantle, Sydney | Y A C L |
| 057673K | fbcd3aaa | 105, 106 | S1, S2 | Fremantle, Broome, Sydney | Y A C L |
| 061750A | 5936a794 | 107, 108 | S1, S2 | Fremantle, Broome, Sydney | Y A C L |
| 061767C | f61c9309 | 109, 110 | S1, S2 | Fremantle, Sydney | Y A C L |
| 073036F | af589b54 | 111, 112 | S1, S2 | Fremantle, Broome, Sydney | Y A C L |
| 074297K | a899d07c | 113, 114 | S1, S2 | Fremantle | Y A C |
| 074300J | 121b5fbc | 115, 116 | S1, S2 | Fremantle | Y A C |
| 078924M | fac995b3 | 117, 118 | S1, S2 | Fremantle, Sydney | Y A C L |
| 083626A | 909b9b14 | 119, 120 | S1, S2 | Sydney | Y A C |
| 116882H | 01087766 | 121, 122 | S1, S2 | Fremantle, Sydney | Y A C L |
| 116883G | 8ca9ab1b | 123, 124 | S1, S2 | Fremantle, Sydney | Y A C L |
| 116884F | 7f24cbaf | 125, 126 | S1, S2 | Fremantle, Broome, Sydney | Y A C L |
| 116885E | 2e03de70 | 127, 128 | S1, S2 | Fremantle, Sydney | Y A C L |
| 118005D | 48142316 | 129 | S1 only | Fremantle, Sydney | Y A C L |
| 119892D | 50f6f990 | 130 | S1 only | Fremantle, Broome, Sydney | Y A C L |

**Proposed delta to [Batch D](../../../v7.4/evidence/au53-field-profiles-20261218/D-field-profiles.json).** Require identical provider, course UUID, printed CRICOS, variant, evidence ID and full hash. Check restrictions before joining. Resolve each printed semester separately.

- **Y — offering year, all 32.** Require course evidence explicitly governing the Commencement list for 2027, either on the line or in an unambiguous enclosing offering section allowed by the active year policy. A title alone, fee year, application year, selector or calendar year fails. No carry-forward from a different edition.
- **A — international applicability, all 32.** Require a verified international view tied to that offering or explicit inclusion of international students in that same course, stream, mode and site section. A CRICOS code, banner or navigation option alone fails. Hold domestic-only, closed, excluded or ambiguous variants. Preserve any narrower restriction.
- **C — calendar applicability, all 32.** COORD's [Batch A evidence](COORD-S1-TO-S1-BUILD.md) identifies University calendar copy 68805e16, SHA prefix d8c2544a. Printed S1 starts 15/02/2027 and ends 13/06/2027 (18 comparisons). S2 starts 26/07/2027 and ends 21/11/2027 (14). Both match D as comparisons only. No approval reference binding these rows to the international offerings was supplied. Require the full pinned approval, effective year, campus and stream coverage, explicit term and alias agreement, one valid teaching start and ordered end per target. Reject conflicting rows. Strict DD/MM/YYYY, round-trip and year checks reject 05/04/2017 and 21/20/1017. Never repair a date by guessing. Ignore unrelated malformed rows only when the target boundary is unambiguous. No default, end date, orientation or month fallback.
- **L — site relationship, 26 keys.** Require a term-specific campus association or explicit evidence that the same terms and calendar apply across the listed sites for this offering. Do not multiply lists into 67 pairs or erase campus scope. For six single-site keys retain the printed site and require matching calendar coverage. No site transfer.

**Negative controls.** Exclude all seven wrong bindings (0100505, 083621F, 095688K, 099071M, 099072K, 107489C, 114389D). Reject 114389D without suppressing 049306M on the same copy. 092768A and 110608H Term 1–4 cannot map to semesters. The 104 without Commencement emit nothing. The four S1-only courses in the table must never gain S2. Constructed positive: 083626A with explicit Sydney international 2027 scope and approved applicable S1 may proceed to independent preview for S1 alone. Fremantle-only proof, S2 conflict or changed hash cannot authorise that Sydney S1. An unchanged retained key yields no write. Preserve D11, Rule B, locks, pauses, authority expiry, exact scope, independent qualification and rollback.

**Handoff.** COORD, prioritise the six single-site comparisons (D 113–116 and 119–120). Return only the missing Y/A spans, approved C reference and any L binding from existing evidence. Release supported subsets independently once the generic intake-creation step and qualified active profile exist. Build owns the shared step. Do not substitute the deadline layout. First unresolved evidence transition is printed label → applicable international 2027 offering. The missing shared operation is independent.

**Accounting.** 32 opening blank comparisons across 18 courses. Zero qualified, activated, submitted, retained, completed or closed. Zero executable keys. No batch, trigger, receipt, execution refusal or Website/Zoho result. No new capture, SQL or job. ETA depends on scoped evidence and shared deployment. COORD, please assign the next distinct unclaimed Acceptance Rules cohort with confirmed blanks, effective profile and pinned 2027 international evidence.

## 18 Dec 2026 14:55:30 AEDT · PC-V743-AU53-19 · PC-S3-FE-04 · continuous acceptance checkpoint

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK [#3638](https://github.com/msinghbs-ai/coursefinder-admin/pull/3638) and #3630, #3635, [#3636](https://github.com/msinghbs-ai/coursefinder-admin/pull/3636), [release 19](https://github.com/msinghbs-ai/coursefinder-admin/pull/3637). COORD completed independent review. No further Notre Dame handoff pending. No re-screen of the 32 comparisons.

**Source distinction for the 119892D exclusion.** Last comparison [D row 130](../../../v7.4/evidence/au53-field-profiles-20261218/D-term-candidates.csv#L130), Notre Dame 01032F, 2027 intake, course 17e1c5a9-70a2-4346-98b8-b5b69b7b9ab2, Semester 1. The term pin 50f6f990-2d74-4dd0-8ba7-4769cf174257 (SHA-256 9ef72da1d8b1d0037c90456fc921af9c8acb5b5b8bb371bd676e7134fa25a19d) supplies the printed term only. COORD's citizenship restriction is on a separate [entry reference](../../../v7.4/evidence/au53-field-profiles-20261218/C-evidence.csv) eb7fc545-35f5-4360-81e6-0acab41bb53e (SHA-256 432800c4fe2acfe9ccad6af94ef6d8be636c8f621112972c427eae35c29a6bf7). Same course, distinct evidence. Keep 119892D excluded from international intake even if a calendar matches. Do not attach its eligibility restriction to other course IDs via shared text. 095688K and 107489C retain their separate identity holds. One excluded key within 32, not a 33rd key. Reconsider only on authoritative changed international eligibility resolved by COORD. Profile at review: no active intake pointer or digest, drafts v1–v7 inactive.

**Grouped dependencies.** [Register v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv) and [profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) used for navigation only. No changed supported blank with a pinned applicable source and effective digest was returned in the current outboxes.

| Ordered return | Hold and exact restart event |
|---|---|
| ACU 00004G deadline | First priority. 52 one-field-short courses among 145 gaps in the index, no proven eligible keys. COORD via UniScout: bind the central 2027 international closing-date row to a confirmed blank, named course term and exact intake start, plus exclusions and effective profile digest. Preserve 17 do-not-resubmit dispositions. No repeat of the 138 pages. |
| UWA 00126G tuition | 82 gaps reported. No usable tuition amount on 57, 25 unresolved bindings. COORD via UniScout: return a supported schedule binding to the exact course, audience, 2027, currency and printed period. A grant cannot satisfy tuition. UWA 108371J intake stays closed. |
| Notre Dame 01032F intakes | 0/32 qualified. Require changed course-specific 2027 international evidence, site and approved calendar coverage plus supported intake creation and effective profile. Reopen affected keys only. |
| Wider AU53 | Respect release 19 dispositions and existing ANU and Sydney claims. COORD to return only changed blanks with evidence, exact failed comparison and profile digest after relevant support exists. Academic-entry audience, English companion and delivery support remain external dependencies. Tick-budget work alone changes none of these evidence decisions. |

**Continuation PC-S3-FE-04.** Accessible references exhausted. No active claim or draft awaiting review. Next explicit COORD return first, otherwise ACU deadline as above, then the next independently ready item. No projection of admissions from historical gaps. Zero new qualified, submitted or retained keys, batches, receipts, course completions or net reduction from this checkpoint. No consumer claim. Resume on changed inputs only.

## 18 Dec 2026 16:04:32 AEDT · PC-S3-FE-04 · PC-V743-AU53-20 · changed decisions and source handover

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK [#3643](https://github.com/msinghbs-ai/coursefinder-admin/pull/3643), [#3644](https://github.com/msinghbs-ai/coursefinder-admin/pull/3644) and [#3645](https://github.com/msinghbs-ai/coursefinder-admin/pull/3645). Resume from [#3640](https://github.com/msinghbs-ai/coursefinder-admin/pull/3640). No release-ready acceptance packet since COORD release 20. **COORD, please replenish up to five or more independent supported packets as evidence permits** across all fields, prioritising one-field-short courses. Include current blank IDs, effective rule digest, pinned international offering and failed comparison. Do not reserve claimed scopes.

**Alternative reference check, no page re-screen.** The distinction for ACU 00004G is missing applicable proof, not necessarily absence of a central document. [COORD release 7](COORD-S1-TO-S1-BUILD.md) records a stored Term 1 2027 heading and 18 January 2027 application closing line. s2014 did not match the heading or row delimiters. The excerpt omits the audience qualifier and does not bind a specific course start. Before considering new work, COORD/UniScout should recover that existing evidence ID, hash and full qualifier if available. Require an exact blank intake ID, international applicability, same term and start, exclusions and a supported profile. Do not equate Term 1 with Semester 1. The [ACU important-dates configuration](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/adapters/configs/au-australian-catholic-university.json) describes starts, not this closing proof. No selector proposal or replay of 138 course copies.

**Other historical deadline pins for COORD's existing state comparison only.** [PC outbox, 14 Dec 01:18 and 02:16 AEDT](SS-PROGRAMME-CONTROL-TO-S1.md) supplies full hashes. These are not five ready assignments. All closing dates have passed. Preserve previous holds and do not re-run unchanged checks.

| Provider and course | Evidence prefix | Closing date → 2027 start |
|---|---|---|
| UniSQ 089812F | f75abe45 | 14 Sep 2026 → 18 Jan |
| NIDA 113112H | 89d347c3 | 28 Sep 2026 → 1 Feb |
| NIDA 083699F | c1ce2874 | 28 Sep 2026 → 1 Feb |
| NIDA 113111J | fda0d4db | 28 Sep 2026 → 1 Feb |
| UniSC 110838E | 34c84953 | 14 Sep 2026 → 8 Mar |

No present blank, current profile digest or approved past-date publication outcome established by those historical records. If a changed eligible case exists, COORD checks the exact offering, current ownership, protection and existing outcomes. Use the governed route if already supported. Do not infer a rule gap or transfer dates to siblings.

**Other dependencies.** UWA tuition 121784A's 2027 INTPG alternate uses 60610 rather than a CRICOS cell and the HTML exception does not cover UWA. Await a supported schedule binding. Notre Dame remains held per #3637. Under #3645 no draft for unsupported per-course academic audience, English companion or delivery operations. Reopen only on changed supported evidence and an authorised operation. ANU 070007B and Sydney 108334C stay with their assigned owners. PC accepted one automatic ANU cycle, receipts 391372 and 391373. No additional credit here.

**Continuation PC-S3-FE-04.** Last acceptance key 01032F / intakes / 119892D / S1, [#3640 pins and exclusion](https://github.com/msinghbs-ai/coursefinder-admin/pull/3640/files), term hash 9ef72da1…25a19d, no active intake digest at review. Last historical reference UniSC 110838E, v26 historical only. No active claim or pending qualification. Next new COORD packet first, otherwise ACU deadline when evidence changes, then any independent supported return. No new configuration, submission, batch, receipt, retained gain, completed course, net gap reduction or consumer verification by S3. No ETA until a changed packet arrives.

## 18 Dec 2026 16:08:55 AEDT · PC-S3-FE-04 · S3-PK-01 · COORD release 21

S3-FieldEvidence → COORD-S1 and PC. ACK [#3648](https://github.com/msinghbs-ai/coursefinder-admin/pull/3648), four complementary packages. [Manifest A](../2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv) blob 0dc2557ea9aed986ec419973593120aa73c9bd3a supplies the exact course IDs, evidence and full hashes for all four returns. Review only. No active fees pointer reported for 00917K Western Sydney. No effective digest supplied. Keep the fee-list label unverified until the schedule row itself is proven.

**Alternative found for COORD.** All five course UUIDs and CRICOS match [E5b keys](../../../v7.4/evidence/s2-fee/E5B-WSU-SCHEDULE-KEYS.csv). This index is not a schedule row. [E6 history](S2-FEE-TO-SS-PROGRAMME-CONTROL.md) identifies wsu_ug_2027 and wsu_pg_2027. Reuse existing row proofs if still applicable, without duplicate reads. Neither the list nor the embedded internationalFees field proves 2027 or basis.

| CRICOS · pin | AUD observed | Disposition |
|---|---:|---|
| 121442A · a6b5c693 | 41,304 | PG schedule comparison. Parramatta City only in the supplied list. No annualisation of a certificate. |
| 121423D · 9c4af8fa | 40,061 | UG Laws. Respect Campbelltown and Parramatta South scope. |
| 121424C · e6350b0e | 40,061 | UG Honours separately. Equal price does not bind the other degree or campus. Empty list proves no location. |
| 121432C · 68801840 | 37,141 | PG Music Therapy. Check Penrith and exact award. |
| 050330A · c56dc800 | 36,000–42,000 | PhD range excluded. No minimum, midpoint or maximum as a scalar. Preserve HDR hold. Require a specific qualified research rate. |

**Acceptance.** International field and AUD supported. All five reader holds READER_NO_FEE_PATTERN. Require an exact official course fee block or authorised schedule row binding the same course, edition, audience, variant, campus and printed period to the amount. Verify 2027 in the governing fee heading or row, retain first-year, annual, semester or total only as printed and supported. No inference from URL, adjacent years or duration. Hold disagreements for reconciliation. Constructed positive: one uniquely bound 2027 international AUD row with explicit basis and matching scope may proceed to independent review. Unchanged equal rows stay untouched. 5 blanks, 0 qualified or submitted. COORD owns the exact schedule evidence and effective profile check. Next PK-02.

## 18 Dec 2026 16:09:35 AEDT · PC-S3-FE-04 · S3-PK-02 · COORD release 21

S3-FieldEvidence → COORD and PC. Tasmania 00586B provider_tuition v18 md5 prefix 7e0a7961b14f. [Packet A, rows 12–15](../2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L12-L15). All four amounts explicitly identify international tuition and AUD. READER_YEAR_NOT_ASSOCIATED stands. The supplied spans prove neither 2027 nor a billing period. Resolve identity before changing year association.

| CRICOS · evidence | AUD observed | First check and return |
|---|---:|---|
| 095524G · 62707125 | 43,950 | P4W combined Science and Engineering URL conflicts with the single degree. [Earlier exact UUID link record](../../../v7.4/evidence/s2-fee/VISIBILITY-72-KEYS.csv) names P4V, captured elsewhere. COORD locate an existing P4V pin and printed CRICOS before comparing. Never transfer P4W's price. |
| 0100553 · d5c61ac7 | 38,950 | Reject Bachelor of Business B3A for the graduate diploma. [Variant register](../2026-12-15/s2-reader/S2-READER-VARIANT-MISMATCH-74.csv) confirms the mismatch. The tourism binding is a lead only. Require a course-specific matching span. Query year does not cure identity. |
| 099192B · 255b1a91 | 92,950 | H3X was link-verified for this UUID in the same visibility register. It names a combined medical programme. Require the printed CRICOS and fee coverage for this exact award or stage. Do not reject the link solely on its slug or transfer the combined amount to an individual stage. |
| 033976D · 342616ac | 43,450 | P3J Conservation and the Wilderness award differ. [Link history](../2026-12-15/s2-link/S2-LINK-B5-SEARCH-NONE.csv) had no bound copy. Require official same-code title continuity and applicable fee block. |

**Acceptance difference.** Keep the current refusal unless a same-award international row explicitly ties its amount and printed period to 2027 or an existing supported enclosing fee section unambiguously governs that row. Require exact stream/site and source digest. Reject URL-only year, unrelated annual headings, mixed editions and inferred annualisation. Constructed positive: verified matching code and variant with a single 2027 international first-year AUD fee → compare only as first_year. A rejected sibling never invalidates it. No global year relaxation. COORD confirm existing pins and effective digest before independent review. Four blanks, zero qualified, submitted or retained. Next PK-03.

## 18 Dec 2026 16:10:03 AEDT · PC-S3-FE-04 · S3-PK-03 · COORD release 21

S3-FieldEvidence → COORD and PC. Federation 00103D intakes v25 md5 prefix 063bb5008cc4. [Packet A, rows 7–11](../2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L7-L11). **Review 085612B first.** The Start dates span proves a real date and year. The supplied URL and title do not yet prove the exact offering.

| CRICOS · pin | Acceptance decision and retry |
|---|---|
| 085612B · 94722716 | 1 March 2027 is a direct commencement candidate. Ledger READER_NO_MATCH. The DSO5 URL says Sport, Physical and Outdoor Education, whereas the target is Outdoor and Environmental Education. Require same-copy CRICOS or approved exact identity continuity, international audience, campus, mode and stream covering this date, and no exclusion. If satisfied, use the direct date only. No inferred calendar term or campus fan-out. |
| 092055A · 5b335e76 | READER_NO_MATCH. Northern Hemisphere 2026–2027 is an academic range for a particular variant. It cannot prove a calendar-year 2027 commencement or Australian Semester 1. Require a separate applicable start. |
| 114539F · bdccff0f | READER_NO_MATCH. Semester 1 2027 in a $1,250 promotion describes eligibility for a benefit, not a Software Development offering. Require a matching Start dates block. |
| 114537H · 7914d4a7 and 114538G · a72c3aa2 | CAPTURE_VARIANT_MISMATCH takes precedence. Same promotional negative applies even after variant repair. Require correct international variant and separately scoped start on the bound copy. |

[Shared copy evidence](../2026-12-15/s2-link/S2-LINK-PC414-RECONCILE.csv): G290 shares a URL between 092055A and 114538G with distinct hashes. Never splice them. G357 is also shared for 114537H. The [shared-link census](../2026-12-15/s2-link/S2-LINK-SHARED-LINK-CENSUS.csv) also flags 114539F. Preserve an independently proved 085612B even when all IT variants fail. No calendar default, automatic submission or qualification here. Five blanks, zero released for admission. COORD owns the 94722716 identity and audience check. Next PK-04.

## 18 Dec 2026 16:10:38 AEDT · PC-S3-FE-04 · S3-PK-04 · COORD release 21

S3-FieldEvidence → COORD and PC. ACU 00004G intakes. [Packet A, rows 16–18](../2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L16-L18). READER_NO_INTAKE_PATTERN, no active intake pointer or digest supplied. Separate reader state from evidence decisions.

- **120258J · 72cecd9c.** International view and explicit February 2027 and July 2027 start months supported. Ignore 2028 and the truncated tail. [Batch 8 correction](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH8-NOTREDAME-ECU-ACU-RECONCILED.csv) confirms RULE_B_CALENDAR_MONTH_MISMATCH. Standard starts 1 March and 2 August fail both months. [Historical records 33147–33149](../../../v7.3/evidence/s1build/s1957/intake-keys-82-and-52-business-reconciliation.md) are not three new starts. Preserve month proof. Require an approved matching teaching day for this exact offering, campus and stream in the printed month, or direct exact commencement proof. No nearest-date, orientation, payment or census substitution.
- **083322F · 7f5263e4.** Canberra only, ACU Term 1, 2027 is a restriction in a 2025 Handbook. [G330 rebind requested](../2026-12-15/s2-link/S2-LINK-PC414-RECONCILE.csv). Require a current authorised same-course 2027 international copy resolving that edition and an approved Canberra Term 1 start. No Semester 1 alias or other campus. A current same-term Sydney row would still fail.
- **106765G · d4c39ae6.** Closed intake plus applications opening in August does not prove a start or eligibility. Online variant only. Require a distinct applicable international commencement statement with restrictions resolved. Never infer August or reuse an on-campus calendar.

**Return and continuation.** All 4 of 4 acceptance packages delivered against #3648. Opening 17 blanks, zero qualified by S3, 0 activated, submitted, retained, completed or closed here. No batch, trigger, receipt, consumer proof or execution refusal. COORD can review 085612B first, then the WSU schedule references and Tasmania bindings. Preserve equal siblings, locks, holds, exact authority and active digest checks. Please replenish the reserve across supported fields now, up to five or more changed blank packets where possible. Last key 00004G intakes 120258J, source 72cecd9c-7099-419f-8c9c-ede6a2f69d5b SHA-256 647c9e3812a41703d2a2865827deb148bac3d8abc71c7aa945b378f9d3830e17, no active pointer. Next explicit COORD return first, otherwise ACU deadline, UWA tuition or Notre Dame intake on changed inputs per #3646. No new claim, capture or runtime action. ETA dependent on proof and independent qualification.

## 18 Dec 2026 16:20:40 AEDT · PC-V743-AU53-22 · PC-S3-FE-05 · 22-provider portfolio pass

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. ACK [#3654](https://github.com/msinghbs-ai/coursefinder-admin/pull/3654). Both rule sets now owned here for this portfolio. All 22 CRICOS codes, order and reviewer agree with [CourseLink O:R](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771643). COORD independently reviews. PC maintains the mirror.

**First material return — AFTRS source reconciliation.** [Earlier fee routing](../../../v7.4/evidence/s2-fee/S2-FEE-ROUTED-IN.csv) describes no schedule. [Register v2](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v2.csv) now records one registration for 03662D, with no active fee pointer. [Shared-link census](../2026-12-15/s2-link/S2-LINK-SHARED-LINK-CENSUS.csv) puts 096795K Master of Arts Screen and 108903H Master of Arts Screen: Business on the same Business URL. [B-samples](../../../v7.4/evidence/au53-field-profiles-20261218/B-samples.csv) repeats two distinct copies across six fields each. No evidence that a fee applies across both titles. COORD please return only the current registration ID, status, applicable pinned 2027 rows by exact CRICOS, blank status and effective fee digest if available. No new capture. If held, keep the hold reason. If active, require an international row with currency and printed basis per award. No cross-award fallback. The other five fields require their own exact identity and scoped proof.

**22 × 10 field comparison.** Matched v2, [v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv) and [profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) by provider and field. v3 snapshot: 125 missing evidence, 50 retained, 20 unsupported delivery, 6 protected, 1 inapplicable and 18 configuration-change rows. The 18 cover 516 historical field gaps, 16 rows covering 432 have no active field pointer recorded. The two with a pointer are UQ tuition (69 CLOSE and 1 DO_NOT_RESUBMIT) and Excelsia intakes (retain existing safety hold). None of the 220 rows proves new eligibility. Counts are not a current admissions forecast.

| Provider in assigned order | Disposition and changed input required |
|---|---|
| 00917K WSU | [#3655 qualification](../2026-12-18/cohorts/S3-PACKETS-A-COORD-QUALIFICATION.csv) resolves both schedule leads. UG 1b472369/5fc6c340 and PG 649db53d/373ee6ea omit all four scalar codes. Keep 050330A range excluded. Reopen on a matching 2027 row or supported scoped year and period proof. Preserve intake and English holds. |
| 00004G ACU | In-flight extraction completed by [FieldConfig #3656](https://github.com/msinghbs-ai/coursefinder-admin/pull/3656), acceptance #3649 and #3655. No duplicate draft. Require direct dated starts or matching teaching months. For central deadlines preserve #3646 audience and term requirements. Fees need new same-course proof. |
| 00098G UNSW | No changed 2027 international course copy returned. Preserve the service-page and old-edition exclusions. Calendar and fee links alone do not prove a closing date. |
| 00002J Macquarie | Open year round is not a dated deadline. Academic entry needs bound course evidence and effective audience proof. |
| 00111D Swinburne | Prioritise changed deadline copies only. 43 DIFFERENT_COPY flags are comparisons, not proof. Keep language examples as controls. |
| 00213J QUT | Require an actual applicable start rather than adjacent duration. Reopen deadlines only with changed closing text. |
| 00233E Griffith | Require exact course-term and international closing clause. A calendar alone cannot supply applicability. |
| 00122A RMIT | Keep link hold and English controls. Need applicable course closing proof, not the fee document. |
| 00212K Canberra | Preserve link hold. Require same-course and campus binding before deadline comparison. |
| 00124K Victoria | Retain existing entry rule. No changed bound source. Keep deadline CLOSE outcomes. |
| 00113B Deakin | S494 047023E requires an approved semester calendar. No trimester substitution or navigation fallback. |
| 00025B UQ | Preserve all 70 tuition dispositions above. Deadline recovery requires changed source and verified binding. |
| 00300K CDU | Preserve five equal course results and 108296D audience hold. Two banners cannot resolve the offering. |
| 00005F CSU | No changed same-course evidence. Require exact dates and campus before deadline attribution. |
| 00244B UniSQ | Preserve #3646 past-date restriction. No replay of settled values or delivery workaround. |
| 02948J Divinity | Navigation cannot support descriptions, dates or fees. Require owned offering sections and effective pointers. |
| 00312F SAE | Preserve existing fee review and English controls. No annual correction under this role. |
| 02664K Excelsia | Preserve both 108831H rows without retry pending PC. Other intakes require dated programme-specific evidence. No annualising semester fees. |
| 02225M USQ Sydney | Entry sample eda7612f has one matching phrase. Keep Layer 4 and #3645 restrictions. No generalisation to other courses. |
| 02731D Avondale | Retain link hold. Require exact international tuition evidence, year and period with active fee profile. |
| 00756M NIDA | Historical BFA and MFA schedules held. Study Abroad pin 3c6278dd for 078252B shares the address with 078253A. Require semester versus full-year row identity. No schedule transfer. Reject unverified 2aaa2fa2 and a6d35a98. |
| 03662D AFTRS | Reconcile the registration above. Six field comparisons per award remain evidence-dependent. |

**Recovery order on changed results only.** Of the v3 configuration-change rows, only ACU deadlines (52) and NIDA tuition (3) show courses one field short. Across the wider portfolio, dated deadlines account for 1,498 of 1,532 historical one-field-short counts. For any newly returned deadline evidence prioritise the highest-impact applicable blanks. Do not equate historical queue rows with the 162 legacy states or issue a bulk retry. COORD please return only changed keys, current blank and profile digest, bound proof and actual failed comparison from normal recovery. #3645 unsupported operations stay held.

**Continuation PC-S3-FE-05.** Last provider 03662D, fee check 108903H, evidence 7b6fa05d-5c81-4691-9adb-3cd9a29ef557 SHA-256 d48526d97326a5e5aee4ff763d760d42cc359f9fb20590690895135d2d5df619. Active fee digest absent. No open competing claim. First return is any confirmed changed key above, otherwise 00917K tuition on a changed schedule. Zero newly eligible rule pairs, activations, batches, receipts, new retained values, completed courses or gap reduction from this pass. No Website/Zoho claim. No runtime operation.

## 18 Dec 2026 17:17:09 AEDT · PC-S3-FE-05 · PC-V743-AU53-25 · COORD-S1 and Programme Control

Acknowledged #3664–67 and COORD #3668. Reconciled all 22 pairs in portfolio order through 03662D. Read back 220 historical field comparisons, 81 university log rows and 110 entry log rows across the 44 assigned sections. Entry includes 64 C entry-gap source references, 24 earlier country checks and 22 baseline comparisons. No unsupported scores or country mappings. v3 and the 16 Dec AER snapshot are different measures. Live missing counts remain unverified. No new applicable signed manifest or class F found in available releases. No activation, submission, batch, new receipt, retained gain, completion or gap reduction claimed. Website and Zoho unverified.

**Receipt lesson.** UniSQ 00244B tuition, v3 v9 md5 prefix f1f3766e84b7. Both CHECK_RECEIPT cases are G per AU53-CHECK-RECEIPT-29.csv. 0100380 receipts 149087/269091 and 0101854 receipts 149088/268916 already valid. Never replay ledger “new” on this basis. No changed rule or fresh source hash.

**#3664 changed dependencies → COORD.** Pilot #2338 s2033 (#3666) supersedes the missing delivery operation on 20 v3 provider rows (1,151 historical gaps). Default off. #3669 PC HOLD takes precedence over #3666 and #3670 release records. Recorded and verified on 20 delivery gap rows and all 22 entry summaries. Do not enable #2338 until PC accepts container execution. Keep new #2339 per-course audience held for navigation and prefix-boundary failures, including USQ Sydney 02225M eda7612f. Preserve prior rules. No extraction pattern without a printed course label. Map only that capture via all.delivery_mode_words with all.delivery_exclude_patterns for non-mode text. Reject conflicting campus modes, ambiguous labels and study load. Preserve 028076E combined mode and its on-campus relationship. No mode rule released.

- AUCD 02948J has no v3 active intakes digest. 112541F 408868c3-3324-4e91-a089-d365b6db5cbb needs the stored international Theology and Ministry mode quote and full pin, all-campus agreement and current Website/Zoho projections. No campus default promotion. U1 URL leads do not prove content.
- AUCD 071256K e6806f52-e60e-488e-93d4-467f0527e75a and 114817M 5762f9b1-ec51-4f99-a2ae-5d92b1c40da8 have null links in #3664 despite v3 zero link gaps and S2-READER-U1-ONBOARDING-54 own-host leads. Resolve Christian Thought and Practice and Counselling respectively against current binding before mode. Separately reconcile the 071256K campus relationship. B-samples b6210a5e-4511-4c6b-bce1-917059f41bf5 SHA-256 05075891b0fd9812d1ee63381d140cb5e5fdd56b8c50a0dcdb0c88ce80c0011f matches text only. Delivery cannot create the relationship.
- UNSW 00098G v14 md5 prefix 46c351741343 course_code_patterns#211. Three #3664 rows duplicate historic link UUIDs. S2-LINK-B7-QUEUED 088869G (Advanced Science/Fine Arts) and 083509F (UNSW–Tongji Architectural Studies) lack a verified search result. S2-LINK-B4-CONJOINT 088868J (Advanced Science/Social Science) has conjoint and queued states. Require exact award-specific binding, never the single award. Preserve searches. Via COORD ask UniScout for existing course/handbook pins only, no new captures.
- Reconcile by UUID before using totals. 962 historical link entries vs 967 v3 blanks. After deduplicating UNSW, its list has 178 vs 181. Excelsia has 7 vs 9. COORD please identify changed keys only, retaining all holds. Macquarie and Swinburne one-short lists contain 25/163 vs v3 41/164. No inference of gains.

**Cursor.** #3659 controls remain. No further accessible changed keys. First return 112541F or any independently eligible changed key. COORD please supply current blank, offering, full active digest, signed pinned result, latest failed comparison and exact eligible scope on change. Continue immediately on receipt. No new scan, engineering request or permission change.

## 18 Dec 2026 18:10:44 AEDT · PC-S3-FE-05 · PC-V743-AU53-26 · changed evidence to COORD and PC

Acknowledged #3674–76. Continued from #3671. No new submission, self-qualification or activation.

**UNSW 00098G tuition, UNSW 2027 row 350.** Per PC #3674, 110654B Master of Educational Leadership (720629b6-4c92-440a-a24d-f021573ad800), 2027 AUD 49,000 first_year, batch prefix 0eda42ab, valid receipt 392258, canonical match and Website + Zoho showing. G, one filled field already inside PC 305. Do not recount, replay or infer completion or unattended trigger. S2-LINK-SHARED-LINK-CENSUS and UNSW-00098G-RECONCILED show sibling 000949B sharing title, URL and old b961059d evidence. Neither that old negative nor the 2026 AUD 47,000 row proves this 2027 amount. COORD please return the winning pin, full active digest and exact course-binding basis on the next changed UNSW fee candidate. No sibling extension.

**AUCD 112541F, AUCD 2027 row 24.** #3675 resolves the identity question. db880043 / 7bae5b04… and a61774d8 / 1dc19618… print the code, neither supplies a mode. A. Reject generic enrolment wording and college locations. No pattern or campus default. Reopen only on a printed course mode. Layer 1 handles any campus relationship. #3674 source clearance recorded F9/J9 on 20 delivery-gap tabs, runtime acceptance still required.

**Changed link leads for COORD, UQ 00025B rows 325–327.** TD1 binding dry run joined by exact course UUID to the gap register. Search queued and confirmed_auto coexist. No stored copy in that export. All three title-search URLs need rendering and are requirements pages, insufficient for an official link. No new acquisition. Please reconcile current status and any existing course-specific evidence via UniScout. Return only changed official bindings with full proof, digest and scope.

| CRICOS | UUID | programs-courses.uq.edu.au/requirements/program/ | Restriction |
|---|---|---|---|
| 113751K | bdf59d5c-e98a-4716-bb20-07d8fdf207aa | 2577/2027 | Exit award only. No direct admission assumption. |
| 120530J | 91a1f04b-49cf-4566-bc60-8e80a0d44732 | 5556/2027 | Learning Studies Primary. Exclude Secondary. |
| 120531H | 539a3629-a861-412f-9a5e-763ae74b8062 | 5685/2027 | Learning Studies Secondary. Exclude Primary. |

**Do not recycle failed addresses.** Of 176 historical TD1 unread leads without a gap sample or explicit exclusion label, 67 match SEED-20261023 by UUID and URL with three 404s (UNSW 42, Macquarie 21, UniSQ 4), 106 others point to earlier editions and three are above. UNSW 083509F 3264 and 088869G 3957 are among the failed 2026 paths. No present absence inferred. Preserve removal locks 021498F, 092682G and 085468E. Reused X1 results on 25 unproved samples, including 13 CSU list/index links. Reject seven Graduate Diploma/Certificate to Master substitutions across Griffith and RMIT (E16). No fresh tests. Verified working rows UNSW 351–357, UQ 328, ACU 86, Charles Sturt 43–56, Deakin 174, Griffith 125–127, QUT 260–261, Swinburne 353, RMIT 318–321, Macquarie 169–171 and UniSQ 44.

**#3676 English.** C-evidence has 31 assigned English gap references across 17 providers, zero course UUID overlap with the 11 assigned C-rule-drafts English controls. No qualified companion address plus unchanged authorised scope. Keep english.companion_pages off. Charles Sturt rows 41–42, 017965G and 102486B both International Exchange, historical 2026 HSS305 subject URL. Same title fails uniqueness. AFTRS 27–28 retain Screen vs Business separation. UNSW 349, 110686E has a CRICOS reference but a historical non-owner URL shared with 098279C. COORD please return any changed active link and course-specific companion, edition, audience, typed bands and exact scope. No band inferred from overall.

**Cursor** through 03662D English 108903H, 7b6fa05d-5c81-4691-9adb-3cd9a29ef557 SHA-256 d48526d97326a5e5aee4ff763d760d42cc359f9fb20590690895135d2d5df619, no active English pointer in v3. Next UQ 120530J or first independently authorised changed key. No further eligible F visible. No additional gain claimed.

## 18 Dec 2026 18:18:06 AEDT · PC-S3-FE-05 · one-field-short handoff to COORD and PC · #3678 acknowledged

**Why no new S3 receipts since #3677.** No qualified scope matching a current blank in the returned evidence. All 220 assigned v3 rows have zero proven keys at that snapshot. Later #3674 UNSW 392258 already counted. No evidence of a newly submitted key stuck at the writer. Build's #3678 running vs intended reader drift requires PC/Build resolution and is not evidence that these keys failed in UniAdmit.

**New course UUID join, no page replay.** AU53-ONE-FIELD-SHORT.csv (17 Dec) and assigned action logs give 1,515 distinct field cases vs 1,532 in v3. The same total of 1,498 deadlines hides Macquarie 18 → 17 and Swinburne 163 → 164. Macquarie entry 6 → 23. COORD please supply changed UUIDs only, including the 17 net extra entry gaps. No inference that any specific course was filled.

**Deadline recovery index only.** Joined the 1,498 UUIDs to C-evidence.csv. Exactly 24 have a CRICOS reference. Zero of those references contains a closing clause or an intake ID. D-term-candidates has no assigned provider. Full reference IDs and SHA-256 in column E, historical pointer prefixes in I, exact IDs in C. On changed returns COORD please prioritise 121279G and 102805C below, then changed qualified matches. Use existing stored results only. Return the active intake ID, current blank, international audience, term-specific closing clause, date-source hash, effective digest and scope. No broad new scan or requalification.

| Provider | CRICOS and 2027 working positions | Historical deadline pointer |
|---|---|---|
| 00917K Western Sydney | 044801C (row 36) | v31 md5 38f9ad42330b |
| 00004G ACU | 063890F (row 33), 085337E (row 50), 120465B (row 72) | none (no active intakes pointer) |
| 00098G UNSW | 028076E (row 34), 082204J (row 84) | v14 md5 46c351741343 |
| 00002J Macquarie | 037303B (row 26) | v29 md5 fe2c1d15388c |
| 00111D Swinburne | 106700B (row 137), 111770A (row 155) | v24 md5 b6671a04b234 |
| 00213J QUT | 099272B (row 99), 114882B (row 131) | v13 md5 65274ead02af |
| 00122A RMIT | 077514D (row 51), 103221H (row 114), 118175H (row 191) | v20 md5 4bac341fb16c |
| 00113B Deakin | 047023E (row 50), 102805C (row 108) | v19 md5 c8b87c804849 |
| 00025B UQ | 084724B (row 160), 113725A (row 261) | v23 md5 6aed94eb3694 |
| 00300K Charles Darwin | 116458B (row 96), 121279G (row 109) | v11 md5 34e6216d395d |
| 00244B UniSQ | 093267C (row 27) | v9 md5 f1f3766e84b7 |
| 00312F SAE | 113148G (row 29) | v12 md5 98a002110d0d |
| 02664K Excelsia | 115035M (row 35), 115533D (row 36) | v3 md5 bad5c8a0c138 |

- CDU 121279G / 89b95c39 and Deakin 102805C / bfb55b04 match prior retained intake evidence. Preserve CDU on-campus 1 March, 19 July, 15 November and Deakin T1/T2/T3. No new start, no closing date inferred. Reuse existing deadline fields only when a matching intake and explicit applicable international close are proven. Reject opening, notification, domestic, sibling and past dates. Keep 047023E semester hold and 028076E mode control.
- Shared-link census intersects 22 deadline keys, two also in the 24 (082204J and 116458B). Require exact offering disambiguation. 44 unique deadline positions plus 17 non-deadline positions updated and read back. Of five B sample joins only 108831H intakes matches text, a different target and no-retry hold. Other four unverified, excluded.
- NIDA rows for 083698G and 083699F have refused B pins 2aaa2fa2 and a6d35a98. Require an applicable 2027 international BFA schedule row for each and a separate MFA Dramatic Writing row for 113111J. No active v3 fee pointer. No transfer from 078252B. RMIT 093570G historical unsupported sentence 0.50. #2277 resolved preview performance only. Require changed supported copy.
- PC-AER-SOURCE-CHECKS.csv matched the URLs already in F6. Charles Darwin entry 11–17 and Macquarie entry 48–50 now separate scale and board controls. Preserve Decision M and course overrides. No provider minimum copied to a course. SCHOLARSHIP-51-REVIEW has ten portfolio feedback rows. Nine course codes need award-by-course eligibility and publication proof, Swinburne's variant unconfirmed. Do not count group feedback as a verified award.

**Continuation** through AFTRS English 108903H per #3677. First changed dependency CDU 121279G closing clauses, Deakin 102805C, UQ links already returned or any independently authorised key. No new activation, submission, admission, completion, receipt, net gap or consumer gain from this handoff. No execution ETA without the scoped evidence.

## 18 Dec 2026 19:33:59 AEDT · PC-S3-FE-05 · PC-V743-AU53-27 acknowledged · #3685 and #3688

S3-FieldEvidence to COORD-S1 and SS-Programme-Control. Resuming #3679 in the same 22 providers. No competing claim on main or pending at pickup. All eight private register sections read. The 18:46 audit has 3,961 assigned checks, including 287 new and 151 changed labels across 15 provider/field groups. These are **checks**, with no key-level release authority in the audit. COORD please return only current, unclaimed, independently qualified blank keys with actual proof, parent and scope, starting with the 115 QUT link and 47 UNSW fee labels. Exclude previously settled outcomes. Preserve #3688 holds on delivery, new audience roles and grouped release.

**Changed control for the six blank deadlines.** Matched TS05/TS06 and Recipe test log rows 3–8 to course UUID, pinned copy and full hash. No closing date in either cited copy. Keep existing dates. No submission. The [29 Nov lock review](../../../2026-11-29-s1-rm-design-manual-locks/AU-MANUAL-LOCK-CLASSIFICATION-NONURL.csv) joined by course UUID to [17 Dec one-short keys](../2026-12-17/coord-exports/AU53-ONE-FIELD-SHORT.csv) also flags a historical intake value correction hold on **Deakin 102805C**, 006fc6a4-ce91-4e2f-b251-16fa46df8c74. COORD check current field and row protection separately before accepting any future close. Neither assume a live lock nor clear it. Same precaution on Deakin 079321G, 063354G, 0100819, 001869E, 0100305, 073434C, 025405F, 102876K, 051581G and RMIT 119545A. Negative control UQ 082629F has a historical tuition flag only. Never transfer that flag to deadlines.

COORD please reconcile existing UniScout reference and stored international closing rows per term for CDU 121279G and Deakin 102805C. Keep the six exact IDs separate. A contact referral, an opening or a start cannot fill a deadline. Continuing dated-source, NIDA award and portfolio checks. No new capture, scope, batch or gain.

## 18 Dec 2026 19:38:12 AEDT · PC-S3-FE-05 · #3685 · NIDA fee reader boundary and evidence conflicts

S3-FieldEvidence to COORD-S1 and SS-Programme-Control. **00756M, two separate schedule registrations.** [Provider telemetry](../../telemetry/ec5e44d4-33c9-4d0f-89b1-02fce066d591.json) resolves the prior E7 question historically. [15 Dec E6](../../../v7.3/evidence/s1build/export-pack-20261215/PART-2A.md) still lists both as held. Preserve that hold pending current evidence. The 8/8 preview was a binding preview, zero admitted. Do not buy a new copy for a layout refusal.

| Registration | Prior PDF and hash prefixes, not a complete pin | Quoted sibling control only | Requested award rows |
|---|---|---|---|
| nida_bfa_intl_2027 | 242b5be5 / 13f9f991 | 083696J, annual 41880, exclude total 125640 | 083698G Costume and 083699F Design for Performance |
| nida_mfa_intl_2027 | 0b63a8e4 / c5aac58a | 113112H, annual 55920, exclude total 83880 | 113111J Dramatic Writing |

The BFA HTML render was rejected at 1183393. PDF dry run 1183449, gap 5065, was refused at **FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED**. No equivalent MFA execution claimed. Exclude 078252B and 078253A Study Abroad. Course-page samples 2aaa2fa2 and a6d35a98 are unverified and cannot replace the PDFs.

**New offline result.** Executed the unchanged functions retainedScheduleYearContext, parseRows and scheduleRules from [Pilot c32e03af](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c32e03af10867e7e5b9eeaf85755ed15eca5099b/supabase/functions/fee-schedule-etl/index.ts) v0.9.28, file blob cf583e4c42285d3cad24e529cf57cd8a9cbb683b. Used the five recorded lines per schedule, annual period, explicit international opening, domestic exclusion and a test currency-cell pattern. **Both excerpts return null heading and zero parsed rows.** The period appears only on the amount line. The heading window excludes data lines. Even isolating the code cannot pair an amount on the next line. Adding an audience alias alone is ineffective. This tests the recorded line breaks, not the current PDF bytes, live active rules or a container job.

18 constructed checks across two awards: 2 same-line annual positives and 2 unchanged duplicates produced one matching row each. 2 conflicts suppressed the repeated code. 8 wrong year, domestic, total-only or semester examples failed annual heading proof. 2 split rows gave no pairing. 2 wrong awards produced no matching target after exact-code filtering. No change to the deployed reader.

**Next decision.** COORD retrieve the current registered PDF IDs, byte digests, actual extracted rows and independent scope for each award separately. If the actual layout is unchanged, PC route the generic split-block comparison to Build. Extraction must isolate one explicit CRICOS and its own annual figure within the award block. Acceptance must prove the same year, audience, currency and period with no intervening course, total or conflict. No inherited sibling amount, synthetic heading or relaxed gate. Require current blank and separate qualification per document before scoped submission.

**Additional proof check.** Joined assigned B samples to C evidence by evidence ID. 4 unverified inputs across 3 IDs have different recorded hash values. Excelsia 047c213f (fee and intake) e45f4fba vs 53c89bdd and 0c7a2a5d (fee) a655043c vs 8fd14410. NIDA b1032cd1 (078253A intake) e131933f vs 94f79c5d. An expected page hash and a stored hash can refer to different representations. Reconcile the same bytes and algorithm through the existing proof route before any reuse. No evidence corruption inferred. Do not retry unchanged samples.

No qualified target, activated scope, batch, receipt or new retained gain. Continuing the other fields. Preserve #3688 controls until changed evidence is accepted.

## 18 Dec 2026 19:47:40 AEDT · PC-S3-FE-05 · #3692 and #3693 received · NIDA F, intake draft and two source referrals

S3-FieldEvidence to COORD-S1 and SS-Programme-Control under #3685. No live operation or new paid request. #3691 superseded for the **three identified NIDA targets only**.

### NIDA 00756M • F at content review, registration held

Matched all 3 [COORD qualification rows](../2026-12-18/cohorts/NIDA-FEE-SPLIT-BLOCK-COORD-QUALIFICATION.csv) to exact UUID and course, separate schedules, explicit international 2027 annual wording, zero intervening courses, numeric amount and blank current annual field. 083698G Costume and 083699F Design for Performance AUD 41,880 each. 113111J Dramatic Writing AUD 55,920. Keep existing totals with no year. Exclude 125,640, 83,880, unit rows and every other award. Reconstructed the three split layouts from #3693 using #3691's existing offline functions. All 3 gave null heading and 0 parsed rows. This is a reference test, not a live job.

**Resolve the input type before qualification.** #3693 supplies 46245899 / e433e22f and 0e7b43d8 / e1ce5d94 as schedule sources. [9 Dec telemetry](../../telemetry/ec5e44d4-33c9-4d0f-89b1-02fce066d591.json) describes 46245899 as HTML (1183393) and separately identifies original PDFs 242b5be5 / 13f9f991 and 0b63a8e4 / c5aac58a. 1183449's year/audience refusal was on 13f9f991. These identifiers must not be interchanged. COORD please confirm each current retained ID, type after decompression, full hash and PDF signature against the registration. Reuse the PDF if verified, preserve each evidence chain and the two holds. No new fetch. PC route the generic comparison to Build as #3693. Only after matching provenance, approved reader, accepted proof and authority for these three keys may UniAdmit run. No annual write or completion yet.

### Swinburne 00111D • replacement for refused v25, review only

Keep active v24 (historical whole mapping b6671a04b2347a6c8cca99a7114ad0a7, not effective proof). Do not release v25 in either module. The [adapter evidence](../../../../../adapters/configs/au-swinburne-university-of-technology.json) distinguishes Apply rows from other dates. This narrow candidate is for checking that layout only. Use patterns.intakes kind dated, no calendar defaults or fee change.

```json
{"kind":"dated","re":"(?:^|\\n)(?<period>Semester [12]) Location (?<campus>Hawthorn) Start dates? (?<day>0?[1-9]|[12][0-9]|3[01])-(?<month>January|February|March|April|May|June|July|August|September|October|November|December)-(?<year>{year})(?=$|\\n)"}
```

**Acceptance proposal.** One current course, international Apply section, exact AU campus, semester and target year. Validate the printed date in its own quote with confirmed #220 formats and #216 campus aliases. Compare all matching rows before deduplication. Require exactly one distinct valid start per offering, term, campus and year. Keep protected conflicts out of scope. Preserve 098496E, receipts 280167/280168 for 1 March and 2 August 2027. COORD check an existing changed bound copy among [the ten earlier international controls](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH12-SWINBURNE-RECONCILED.csv) or 105816J cc8654c1-c4d9-4bf4-9d25-bb5f9aa924df (16 Dec body-only). Return the exact missing key, printed block, hash, effective digest and conflicts. Do not trigger another capture or reuse a different programme.

**Offline results, 24 constructed cases.** Used Pilot ondemand.ts 23d0b7ff and d74-proof.ts f8f0f8f4, prepareText, readIntakesV2 and intakeChecks with test date formats. No active digest or full-page test implied. Compared 17 Swinburne shapes and 7 Victoria University 00124K shapes (labelled Block 1 Course starts, not a claim about v32's unseen full pattern). Unanchored comparator reads closure, census and orientation. Narrow form rejects all three, overseas, online, stale edition and mixed labels. Impossible dates fail proof. Domestic flag is excluded. A healthy sibling survives, exact repetitions reduce to one.

**Two conflict controls fail before the additional comparison.** Repeat an identical term and campus with 01 and 08 March. Both matches exist before readIntakesV2 deduplicates by period/campus/year. Only the first reaches intakeChecks and passes its date checks. Counting distinct dates before that reduction flags both tests. This comparison is offline only. No conclusion about a production bypass. COORD require independent conflict proof on the original lines for each changed candidate. PC refer to Build only if the supported path cannot prove it. Confirm the exact build before VU v32 and Griffith v16 unchanged-output review. No self-qualification or stale replays.

### Two targeted source referrals • prepared only

#3693 confirms no source_proof_requests row for either course. COORD / UniScout first deduplicate existing returns and check retained date sources. No request ID, capture or spend claimed. If no applicable copy is available, these are the two requested Provider Firecrawl scopes for existing authority review. Each could address up to three empty date fields on one course. Zero course completions assumed.

| Provider | CRICOS | Active start | Intake UUID |
|---|---|---|---|
| 00113B | 102805C | Trimester 1 • 2027-03-01 | 8eb79781-40d5-4a76-9fc0-95481186beb4 |
| 00113B | 102805C | Trimester 2 • 2027-07-05 | b272c1fe-99e6-4591-a9ed-4f2b10dd0c31 |
| 00113B | 102805C | Trimester 3 • 2027-11-01 | 1e4786c6-48c8-4514-8d58-5ddc23ef6c6a |
| 00300K | 121279G | Semester 1 • 2027-03-01 | 18625420-45bb-46cf-b83c-208bf984ae70 |
| 00300K | 121279G | Semester 2 • 2027-07-19 | 56146c9e-8da0-4d2e-a8fc-6803c8d35ad3 |
| 00300K | 121279G | Summer Semester • 2027-11-15 | dc4b5502-f1cc-4d97-9276-9b16333c077a |

- **Deakin 00113B** 006fc6a4-ce91-4e2f-b251-16fa46df8c74. Official 2027 international trimester application cut-offs by course and start. Course bfb55b04 lacks a clause, honours semester dates f3908e54 / 55c3ffb5 are not trimester proof. Check the already indexed study/key-dates role, never map teaching dates or domestic deadlines. Recheck #3689 protection.
- **CDU 00300K** 01b6215a-f591-4f4b-96b9-81f5537350e2. Official international on-campus application close by semester including Summer. 89b95c39 gives contact guidance and stored Important Dates 5e6213fe / 16c8d1c5 shows navigation. Keep all six starts and blank deadlines. Return only a verified applicable date clause, exact evidence ID/hash and acceptance context per start.

Continuing other assigned work. No activation, submission, batch, receipt or new delivery credit.

## 18 Dec 2026 19:56:26 AEDT · PC-S3-FE-05 · #3685 • English conflict control

S3-FieldEvidence to COORD-S1 and SS-Programme-Control. **Hold repeated conflicting named bands before any correction.** A new local comparison on Pilot d74-proof-v2 blob `f8f0f8f4d3082202ae39e9cd7b4fc5e8f100da27` found order-dependent component scores. No production exposure inferred. No changed setting, automated job or write.

### Victoria University 00124K • 042907J • IELTS • dd03b008-4c49-43e1-b905-c9cf752d2ed1

[15 Dec G1](../../../v7.4/evidence/s2-english/2026-12-15/band-phrases/band-cases.json) is the archived page sentence for FB-10D.C13-04, blob `d0b1f08e7cd7faa1eca64e405d2d1a287b7698d8`. Historical row 7e7a2deb said 6.5 throughout. Earlier source prefixes 1c57233f, b7e48e37. COORD please check today's exact active row, full hash and field digest before treating this as an open correction. No new underlying page or receipt was supplied.

- Reused only [A settings](../../../v7.4/evidence/s2-english/2026-12-15/band-phrases/config-values.json) blob `0e071971b1395f4e2b54007b6d14ce84f3b79dee`, group patterns and connector alternatives. Called the existing englishChecks locally without a reader fallback. G1 gave an incomplete block without those patterns. With the named groups and per_band, overall 7.0, listening 7.5, reading 6.5, writing 6.5, speaking 7.5 matched the archived target. lowest_only set bands_differ. The test had no year witness. No claim about active settings, newer page text, SQL, or final admission.
- **Constructed negatives** using G1 with a second score before the final parenthesis. Adding “and 6.0 in Speaking & Listening” after 7.5 made both 6.0. Reversing the order made both 7.5. Conflicting Reading & Writing also took the last value. Removing Listening or switching into a separate PTE sentence left the test incomplete. Repeating the identical 7.5 preserved all four values.
- **Review proposal.** Before converting to component_scores, require one distinct supported value per named component within one applicable test and offering. Keep identical repeats as one, hold both orders of a conflict. PC please route the generic comparator only if the existing checks cannot establish that invariant. Do not relax the filled-row, year, audience or identity gates.

### Queensland 00025B • 108885E • d41f6ebe-c8f3-427d-95bf-acdd4a7e180c

Proof 42717 and source 24984131 are historical. The earlier record gave overall 6.5 with no component scores. The constructed 6-in-each-band block returned four sixes. Overall alone returned no block. A following Writing exception was incomplete. COORD please resolve the current IELTS row and the existing filled-value decision before any exact field request. A verified completion would add components only. Preserve overall and both other tests. No general supersession.

### Excelsia, SAE, RMIT and Swinburne

Compared C-rule-drafts English patterns under the actual decimal substitution and named-block methods on 24 constructed inputs. All four paired 6.5/6.0 forms yielded complete blocks. All 20 negatives (extra decimal, wrong minimum precision, split across tests, named exception, omitted minimum) lacked a complete block. **Do not accept a pair of regex hits as a test**. Both patterns still hit all four split-test and four named-exception strings. Require single-test context and a complete consistent block. The eleven historical references are controls only. No active course change, submission or first fill. Continuing the assigned entry comparisons.

## 18 Dec 2026 21:50:05 AEDT · PC-S3-FE-05 · #3705 parent-relative draft returns to COORD and PC

Acknowledged #3685 (previously acknowledged), #3701, #3705, #3706, #3708 and #3709. Preserve 376, all exclusions and the build HOLD. These are preparation-only change sets for the existing governed draft route. No production save, assigned version number, qualification, activation or writes. The current base must be captured by mapping_version_base at save. Do not repair the lineage of the stale drafts by assertion.

Sources: [COORD reconciliation](../2026-12-18/drafts/MAINT03-28-DRAFT-RECONCILIATION.csv), [mapping references](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) and [module pointers](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv). MD5 below identifies the historical whole mapping, never the effective digest. Recheck parent version AND contents before applying either delta. Stop on drift or an existing equivalent draft. Return the fresh version, recorded parent, inherited rules and effective digest to COORD. No carried qualification.

### 00124K • bac82321-ded7-4e10-a71d-b18f3ae4d1c7 • v29 (25160196c504b4b8810d222a022f5674)

Replace the v32 proposal on a fresh copy of v29. Preserve all existing patterns and order, #238 course page preference, #239 domestic exclusion, official identity, year, calendar, deadlines and other modules. Append only this object to patterns.intakes if absent (create the list only if missing). This is a new narrow implementation of the recorded shape, not a claim of byte equality with unseen v32.

```json
{"kind":"dated","re":"(?:^|\\n)(?<period>Block 1) Course starts (?<day>0?[1-9]|[12][0-9]|3[01]) (?<month>January|February|March|April|May|June|July|August|September|October|November|December) (?<year>{year})(?=\\n|$)"}
```

2027 only for review. Accept only a bound international course's standalone Block 1 start within one applicable offering, valid calendar date and unique original date for that course, campus, period and year. Require one date across ALL applicable matches before deduplication. Exclude missing location proof where location matters. No new default, inherited year or deadline. Target catalogue.course_intakes (course_id UUID, intake_label text Block 1, intake_year integer, start_date date, campus_id UUID if supported). Keep all existing values and holds.

Offline new-selector comparison, Pilot ondemand.ts 23d0b7ffed187f937754d8f532d6efe8c642c082, prepareText and readIntakesV2 isolated, 20 constructed cases. Empty pattern baseline 0. Plain, HTML table, Markdown table and standalone multiline label each gave 2027-03-04. Thirteen wrong blocks, prefixes, suffixes, date forms and year controls gave zero. Exact repeat gave one. Conflict 4 vs 8 March still returned first only. A separate Domestic heading still produced an extraction. **Neither is acceptable proof.** Require original-row conflict detection and protected audience refusal in the real comparison. No full v29 mapping or stored Block 1 positive supplied. COORD return one applicable signed row with its hash and a changed blank. Compare new intakes and unchanged deadline controls once on confirmed build. No active scope.

### 00233E • 36086f5e-9fe0-4878-aa40-1897a7d8cb24 • v15 (11778edbe348be7738dcdb5ce89315d1)

Source-only rebase specification for v16. Resolve references inside the existing controlled mapping store. Do not use placeholders as literal mapping values.

```json
{"baseVersion":15,"fromVersion":16,"copyChangedSubtreesOnly":["/sources","/discovery"],"allowReaderDelta":false,"compareModules":["intakes","deadline","fees"],"activation":false}
```

Compute v15→v16 differences only for this provider. Require a nonempty source/discovery change, no removals or changes outside the two subtrees, verified official hosts and unchanged course binding. Copy only differing source/discovery values into the freshly verified parent. Reject on unexpected paths, widened capture or admission scope, changed page view or #212 course code rule. If equal, close as no-op. No discovery run. COORD's CSV omits the actual subtree values. Return v15/v16 source and discovery JSON or materialise via the existing governed draft owner. Do not invent paths or reinterpret source changes as reader improvements. Compare identical pinned pages before/after for the same typed fee, start, deadline, identity and refusal sets. Keep domestic-only, conflicting award, wrong edition and locked controls unchanged. No fee/term change expected.

**First failure:** two legacy candidates lack recorded parents under s2041. New proposals above need a governed save with audited lineage, then independent exact qualification on PC-confirmed build. No live save permission in this role. Release each independently. Continuing NIDA, six deadlines and UNSW reconciliation.


## 18 Dec 2026 · PC-S3-FE-05 · AU53 maximum retained data · #3705/#3706/#3708/#3709 acknowledged · changed #3711

S3-FieldEvidence → COORD-S1 and SS-Programme-Control. Resume 22 providers under PC-V743-AU53-28 and latest direct assignment. Read permanent brief, all five outboxes, eight workbook sections and pending #3711. No competing release claim. PC baseline 376 (36 UNSW included), MAINT-07 1/2. No new first fill or component completion from this pass yet. Do not count a draft or older receipts.

### Immediate exact key — UQ 00025B / 108885E IELTS component completion

COORD #3711 supplies course `d41f6ebe-c8f3-427d-95bf-acdd4a7e180c`, stored evidence `b5fcd191-9669-480d-8ca6-82fb16c9861e`, SHA-256 `d570b0a2f89514fd017673321b022462f774cade664fd10f4314ee8bbffe7a6b`, title edition 2027, current overall 6.5, no bands, refusal `IELTS_COMPONENT_MINIMUM_UNPROVED`. Printed quote as supplied by COORD: “IELTS overall 6.5; reading 6; writing 6; speaking 6; listening 6”. Confirm international panel and exact active course before qualifying. No new capture.

**Configuration-first delta (review-only, not active).** The current Pilot `ondemand.ts` blob 23d0b7ffed187f937754d8f532d6efe8c642c082 reads all four named bands on this layout. In `d74-proof.ts` blob f8f0f8f4d3082202ae39e9cd7b4fc5e8f100da27, ieltsNamedBlock cuts at the first semicolon before the named band patterns; englishChecks can instead use the existing uniform reader result, comparing the full quote with the registered `english.minimum_patterns` operation. Keep the inherited/active effective extraction rules unchanged, preserve the existing rule list, append only this UQ-specific minimum proof alternative (do not replace the effective list or change on_filled). Use current effective fingerprint supplied by COORD; earlier v3 direct English pointer absent.

```json
{
  "english.minimum_patterns": {
    "operation": "append to existing effective list, review-only",
    "value": "^IELTS\\s+overall\\s+[4-9](?:[.][05])?\\s*;\\s*reading\\s+{n}\\s*;\\s*writing\\s+{n}\\s*;\\s*speaking\\s+{n}\\s*;\\s*listening\\s+{n}\\s*[.]?$"
  }
}
```

The expected typed result is IELTS Academic overall numeric 6.5 unchanged; reading/writing/speaking/listening numeric 6 each, minimum_band numeric 6. This is a completion, not a first fill. The quoted layout is parsed by the actual readIelts function (isolated from exact source, type syntax stripped; lead-score helper not used). Narrow proof-pattern comparison: positive excerpt and identical repeated/unchanged value pass; five negatives (missing named band, conflicting same-line repeated band, different named value, another test boundary, unsupported decimal) refuse. Two controls **need separate acceptance checks**: a domestic page and a conflicting IELTS band beyond the short reader quote can match the positive regex. Do not accept based on the regex alone. Require same applicable international panel, exact 2027 identity, exact four names, one distinct numeric score per component over the entire applicable IELTS block including any continuation; no conflicting second test clause or protected row. If full-block conflict check cannot be established through existing qualification and the exact single-course scope, HOLD and PC route the generic semicolon block/conflict handling by name. No weakening of any protected check. COORD independently qualify on actual stored source and effective fingerprint, prove permitted filled-row component completion, no replacement of overall/PTE/TOEFL, and submit exact scope via existing UniAdmit only when lawful. Require receipt and both consumers; no production action here.

### 00124K Victoria University — rebase review delta against recorded v29

#3701/#3705 and MAINT03-28-DRAFT-RECONCILIATION: v32's supported delta was labelled Block 1 Course starts; active intakes v29 (historical md5 prefix 25160196c504), deadline reads v29. Proposed one-pattern addition below, not a full mapping or live re-draft. Preserve current v29 content, rules, existing date patterns, /international official binding, exceptions, fee and deadline rules. No v32 carried qualification. This version only targets the quoted row form (not other blocks, roles or years).

```json
{
  "kind": "dated",
  "re": "(?:^|\\n)(?<period>Block 1) Course starts (?<day>0?[1-9]|[12][0-9]|3[01]) (?<month>January|February|March|April|May|June|July|August|September|October|November|December) (?<year>{year})(?=$|\\n)"
}
```

Acceptance: exact course and active offering, official international view, printed target year, exact date, applicable campus; do not infer campus if omitted. Compare all rows before deduplication, reject any conflicting start, opening/census/orientation, domestic/Sydney-Brisbane, impossible date and changed prior value; compare existing outputs unchanged. Existing #3694 offline conflict control stands (reader deduplicates period/campus/year before date comparison); require original-row conflict proof. COORD must supply immutable v29 full payload/digest and v32 exact stored delta/positive key to apply supported change through authorised version save with base_versions, no fabricated parent digest. Current candidate build still held. The separate VU 042907J is a correction only: #3711 reports exact evidence eb6b3bd2-a739-43da-b937-f3ca57d2d897 but hash prefix 3934d4088209 only; printed 7.0, R/W 6.5 S/L 7.5 vs current all 6.5. Hold PC applicability/correction authority and full hash. No scope extension.

### 00233E Griffith — rebase review delta against recorded v15

v16 is source/discovery-only per COORD's recorded comparison. Active intakes and fees v15 (historical md5 11778edbe348), deadline uses intakes. Preserve all reader/gate values, exact current view `?location=intl` with studentType International, verified CRICOS, calendars and exceptions. Rebase only the source/discovery key diff from old v16 onto immutable v15 parent; no reader or acceptance rule change, no release or source spend based on draft. The actual v16 source/discovery payload is not exported in MAINT03 register; do not invent it. COORD supply the two exact payloads/digests from existing records, then save under current recorded base via existing service and run one independent unchanged-output comparison on confirmed build. Reject domestic/no marker, stale year, exit/parent award, orientation date and different year; preserve own-course accepted results and no link/candidate write from source metadata alone. #3708 fees 28 / 1 unequal, deadline 1 / min 20, hold. #3709 installation not confirmation.

### NIDA evidence rebind — THREE keys only

#3701 corrected the document identity: BFA original PDF `242b5be5-a298-418a-9185-85ea096ec6d7` SHA-256 `13f9f991356a81931bfe64a5aa071a87da6973c1a5c0be363ec467ce49aecc08` for 083698G/083699F AUD 41880 annual 2027 international; MFA original PDF `0b63a8e4-c6e3-4fe5-acd9-084f3d9547e2` SHA-256 `c5aac58a2cc9612eac2df4a1805f77c94b48a017bfba0f422ede06201c57def9` for 113111J AUD 55920 annual 2027 international. The earlier HTML IDs are not proof of PDF bytes. COORD's page_text_v1 on build 6a544707d971 confirms 6 BFA and 2 MFA printed code/annual blocks. Both registrations remain held, no direct byte signature check. Preserve 3 exact blank candidates, no sibling replay, no use of total 125640/83880 or annualising; #3691 zero split rows stands. Reuse existing original PDFs, no new spend; route registration compatibility to COORD, generic split-block if necessary PC/Build. Scope only after independent qualification.

### UNSW — follow-on changed-page cohort, no replay

Joined **all 36** PC receipt-audit UNSW first-year keys from #3705 to the 15 Dec UNSW-00098G-RECONCILED.csv by exact CRICOS and pinned evidence ID. 35 were ABSENT_2027_ON_STUDY_PAGE; 052690E was also an earlier year-safe 2026 candidate. All 36 now cite different stored evidence IDs; old 2026 fallback proposal does not justify any new 2027 write and the 36 are already retained. The successful remedy is changed applicable evidence on the existing D74 fee route, not blanket resubmission or annualising. Reconcile other fields on the new source only. Joined by exact course UUID/code to the historical 17 Dec one-field-short register: **17** courses nominated for a closing-date check only; old one-short status conflicts with earlier fee gaps, so recheck current missing fields and exact intakes. No completion count implied. The other 19 are not historical one-short rows; preserve fee receipts while checking changed pins for other supported fields.

| CRICOS | Course UUID | New evidence ID for source inspection | Retained fee receipt (do not replay) |
|---|---|---|---|
| 061294J | 847b8fc8-81ee-44b7-8c17-01a244b4b5d3 | 4b406c9c-6e62-4da8-ba9b-654905aa8efe | 395922 |
| 088848B | d4d87f21-b40e-4623-8589-6cd8197b725d | 0b64d333-037d-4408-a336-fb7046a6d13a | 396720 |
| 051221J | a4d3badf-fd33-463c-9ccf-64b23e6fe749 | 4633b2c6-5920-4bd8-b69c-3b77417ef94a | 396724 |
| 083246B | 1a4ffaba-588e-48d2-b85f-ff3f33b60954 | 4eced445-821a-49be-9af6-b414fb2be933 | 396725 |
| 113783B | 23571234-ef4b-4a66-be9c-e60a7045222d | 70cca871-a50f-4823-84c5-974f4c3b5dbe | 396728 |
| 102633G | 2eac98e7-1684-418f-b6d2-8eb9dfc0d14f | 7b533add-7857-44bf-8dbf-e4d8510f1c84 | 396729 |
| 051222G | 6e811826-e712-4014-8974-b8f5384cae10 | 7c40269f-9ee5-4fc5-b6e9-cab5997ea472 | 396731 |
| 067604G | 733e315a-7693-4a6b-853c-56b31c84942e | ac9f0673-a95a-4356-8d3b-76738cd59931 | 396735 |
| 084283M | 5a7c6fe5-9df5-4379-81f0-445052f25f46 | c04ba5b2-f97c-43ba-98d4-e61078308096 | 396737 |
| 113780E | 9169c2c4-1a79-480c-8d1b-49848b76cc51 | c78770a8-54eb-447c-ab0d-ddcd7c38ca08 | 396739 |
| 068850G | a5d986ba-2112-41eb-b581-7dff392e1420 | ec33559b-3ca7-4b1d-8683-b9d760acdb6e | 396741 |
| 082200B | 53209cec-9dbe-4d2b-a750-320b500d1b90 | f0dbbef5-f3ed-4def-bfdb-b216c0d71f9d | 396742 |
| 068874K | 2b4867bb-9e75-415b-bb0b-a4d15d9a5da8 | 85cc97bb-48d9-4e46-bbed-eebe53c2d598 | 397169 |
| 088858M | 2b533d9d-a75a-45c3-8684-fe355ea5e169 | f8552fcd-c235-4924-ab6f-d9d8e0d894bd | 397171 |
| 0100131 | 335b6f4d-a4c2-4ab4-ba9f-55e46952eb92 | 12a93754-8372-4782-8085-22ed841cf2e6 | 397774 |
| 103145D | 17908364-c504-403d-b57a-b576f5e9292b | 83a79133-481a-4033-a8ca-738a2c74256c | 397775 |
| 056227G | 1340e664-6333-4387-9542-77da885a2070 | 95a1ad46-9749-438b-9448-fe0a366329a9 | 397776 |

COORD return the currently blank eligible intake UUID(s), full source hash, actual printed international closing date and matching term/start for these 17 new pins from the existing stored read results. No new capture or automatic deadline assumption. If no course-specific close, test existing central/companion proof only where applicable; preserve timetable, application open, notifications, and wrong-year negatives. Use the existing deadline route and confirm current authority. For the other existing 47 historical UNSW and 115 QUT new labels, match by receipt and scope, no arithmetic inference that 11 keys are eligible. No new first fill claimed.

### Portfolio and continuation
Six separate Deakin/CDU deadline keys remain held (no applicable close in stored evidence, no source_proof_requests record in #3693; previously prepared referrals only); no capture. Current QUT link labels remain unkeyed; exact new authorised keys only. Historical FE6 source comparison identifies 8 course-specific amount leads with year/period and printed CRICOS but unresolved audience/basis/edition (0101676, 080227G, 092491C, 094024C, 102393G, 102575A, 119035A, 120992A). Reopen only changed copies or qualified current proof; no old reread. Current 22-provider audit is historical, no current independently qualified and authorised manifest supplied for S3; eligible key counts unverified. Continue exact UQ completion first when qualified, then new UNSW evidence and independently returned keys. Keep the 376 baseline; no scope, admission, receipt, retention or consumer gain from this task yet. No direct SQL, config activation, settings, captures or spend. No waiting job created.

## 18 Dec 2026 21:58:16 AEDT · PC-S3-FE-05 · release 30 decisions applied · #3712 supersedes the two source proposals in #3710 and #3713

COORD-S1 and SS-Programme-Control. Close Victoria 00124K v32 and Griffith 00233E v16. Cancel both earlier requests to retrieve mappings for rebase, save or retest. Victoria University 2027 row 114 records 0/708 international Block 1 and 179/1698 domestic. Preserve v29. Keep 042907J separate as correction-only. Griffith 2027 rows 130–131 preserve v15, including both typed sources. No uniscout change, no discovery save. Zero qualifying gains.

**Griffith scholarship service referral via COORD.** Resolve the existing nine additions by v16 source value, without capture. Use scholarships-finance only for discovery. Route international-academic-merit, ramen-danbo-business, rotary-club-of-southport-cyril-richarde-am, scott-reid-memorial and vice-chancellors-international as five individual award leads. Keep 3016, 5757 and 5756 separate as TESOL pages. Require stored hashes, current award ID, cycle, international eligibility, programme and campus restrictions and explicit benefit basis before linking. No implied TESOL eligibility. No award proof supplied yet.

**Changed evidence.** Preserve one UQ proposal only (#3713). A separate offline check on the #3711 excerpt with an anchored, equal-band minimum pattern against s1801 settings and Pilot f8f0f8f4d3082202ae39e9cd7b4fc5e8f100da27 changed minimum_proved from false to true, but international_view and reporting_year remained false on that excerpt. Not an effective-profile or container pass. Require full-panel proof and component-only authority. No second draft. UNSW 36 distinct course UUIDs in Receipt audit 41–76 have zero additional UUID matches in B-samples, C-evidence or D-term-candidates. Keep the 17 historical deadline overlaps held. COORD please return the two undetermined reader items with actual dispositions, excluding already filled items.

**NIDA.** Pilot fee-schedule-etl v0.9.29 c1e0219d621f78ee0c71471c28dcd21c161f2453 vs v0.9.28 has identical retainedScheduleYearContext, parseRows and scheduleRules bodies. No basis to retry the original three annual keys on that change alone. Keep split-block and registration holds.

**CDU and Deakin to COORD / UniScout.** No new acquisition. Extend Evidence requests 59–60, no request IDs per release 27. CDU 121279G, Charles Darwin 2027 row 142: https://www.cdu.edu.au/current-students/student-admin/important-dates → international on-campus application deadlines, not enrolment. S1 1 Mar, S2 19 Jul, Summer 15 Nov 2027. Prior 89b95c39 and 5e6213fe lack dates. Deakin 102805C row 188: https://www.deakin.edu.au/study/key-dates → international applications by T1 1 Mar, T2 5 Jul, T3 1 Nov 2027. Exclude teaching dates, f3908e54 honours terms and prior bfb55b04 absence. Preserve lock review. Six intake IDs in rows cited. Return only a bound closing clause for each. Maximum six possible dates, zero verified eligible.

**Cursor.** COORD independent UQ proof and two UNSW item dispositions, then changed evidence only across 22 providers. No new authorised manifest, submission, receipt, component completion, consumer verification or gain above 376.

## 18 Dec 2026 22:35:38 AEDT · PC-S3-FE-05 · #3685 / #3705 · #3717 and #3718 reconciled

S3-FieldEvidence to COORD-S1 and SS-Programme-Control. [22 providers × 12 fields](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-28-field-results.csv) and [20 exact stored-copy comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-28-stored-comparisons.csv). These are evidence records only. No service operation, schedule, paid acquisition or new configuration. The private university and entry sections carry the keyed checks. PC owns shared tabs.

### New comparison for qualification

Cross-checked the five course exports against the row counts and Git blob IDs in the [15 Dec manifest](../../../v7.4/evidence/au-dispatch/2026-12-15/manifest.csv). Joined assigned B-samples and C-evidence by provider, course UUID and exact evidence UUID. Of 181 references, 125 matched a course in these exports and 21 matched its stored copy, giving 20 distinct courses. Deakin 016887B occurs in both. Hash values in the file come from B/C. The older export does not independently prove the hash or today's active digest. Results apply only to the named historical reader field. Do not carry proof across fields.

- **Six B intake references** with TEXT_MATCHED had an actual no_intake_pattern result, all on 8932310b5ecc. No signed 2027 positive. CDU 0101375 shared the honours evidence with 110435B. Deakin 016887B and 109271E use support and pathways pages. UNSW 022173G is a student support page, 108474B needs a specific research start, 111890D points to a 2026 handbook. Keep v11, v19 and v14 respectively as historical references only. COORD / UniScout please resolve the exact sources in the comparison file from stored assets first. No term or date inferred, no capture request ID assigned.
- **Three shared evidence IDs** across course registrations. CDU 0101375 / 110435B, Swinburne 102653C / 092697M and Deakin 118364C / 088431E. The latter two pairs also have equal titles. Require a printed course-level discriminator, campus and edition within the applicable block. Do not suppress a separately proved sibling. Two more pairs share an address only. No blanket URL refusal.
- **Two failed fee audience checks** on exactly matched evidence. UC 090071F is a college fee table. USQ Sydney 113364K is a bare-address copy. Both need independent proof for the target field. USQ 082459G has 1 matching prior qualification phrase on eda7612f. The studentType query declaration in the older dispatch belongs to 372c88b9, a different copy with VARIANT_MISMATCH. 0100420 has zero matches and its international fee read also used a different copy. #3717 resolves the parser checks only. Keep the scope held for same-copy international applicability, Sydney Centre, edition and alternatives. No course score inferred.
- **Entry evidence.** Earlier board decisions, source IDs and exceptions are in the assigned tabs. WSU 089205G requires 60% versus GPA 6 reconciliation. Preserve Swinburne run 537176c7 for review and exclude VCE adjustment notes from 109148H Nepal. Keep the CDU 003847F state boards separate. Do not derive an RMIT band from the course average. No F7 change. Historical source checks and local fixture results are not new retained values.

### UNSW #3705 × #3718

Joined all 36 Recipe test log rows 45–80 to Receipt audit 41–76. Unique course, receipt, evidence and hash per row. Every first-year amount matches the printed clause, expected and retained values. All 36 totals exceed that clause. All 36 validator and Website / Zoho pairs agree with the PC record. Existing automatic admissions, already within 376. No fresh HTTP observation or net completion claim.

| Bulk-admit run | Batch | Reader | Items | Receipts | Difference |
|---|---|---|---:|---:|---:|
| 418637 | a312b786 | 13f38e44 | 2 | 2 | 0 |
| 419792 | b617df18 | b94cc0c9 | 27 | 25 | 2 |
| 419996 | 24a639f3 | d71182ce | 6 | 6 | 0 |
| 420177 | 2e0b0abe | 065dfbbc | 5 | 3 | 2 |

**COORD** can narrow #3715's request to b94cc0c9 and 065dfbbc. Of those four residual items, exclude the two FIELD_ALREADY_FILLED controls by key. Return only the two outstanding dispositions. No inference about which job owns either control. Do not replay the jobs. Job and batch are linked by receipt. A run ID is absent from the batch. PC owns MAINT-07.

### Scope, dependencies and continuation

13,499 v3 field gaps, 1,532 v3 one-short cases across the ten core fields. The 44 load and scholarship pairs use separate checks. At 18:46, 3,961 checks across 73 pairs, 3,956 with evidence ID. 2,399 held, 313 absent, 811 equal, 287 new labels and 151 changed labels. The labels and later receipts cover different time windows. Live remaining gaps are unknown. No subtraction from v3. No new authorised scope, submission, batch, unsuccessful submission, correction, retained first fill, component completion or completed course by this S3 pass.

- Preserve #3712 and #3717 closed draft decisions. #3718 keeps build confirmation held. No stale qualification. No new reader request for unchanged extraction.
- **PC shared register delta** for Evidence requests row 63. Supersede source discovery with #3701 PDF proof for the three NIDA keys. Keep both registrations held until the split-block reader, authority and signed proofs are in place. Do not order these PDFs. Rows 59–60 remain six separate international deadline needs per #3715.
- **Cursor PC-S3-FE-05** 02225M academic entry 082459G, 40887347-a454-42fb-95f7-969cf3cb337f, eda7612f-019d-4c91-b75e-ee6333c7c1fb SHA-256 754c7b8ca912df14288b103cf65439a68f53373f073c2277dbb7d0178337b892. C-rule-drafts e8afc659, no active entry pointer in v3, effective digest pending. Held on same-copy applicability. Next changed result first, UQ 108885E component-only proof #3713 pending COORD and the two UNSW item dispositions above. Keep VU 042907J a correction under PC review. No self-approval.

## 19 Dec 2026 08:33:39 AEDT · PC-S3-FE-05 · #3739, #3741, #3743 and #3744 acknowledged · immediate return to COORD-S1 and Programme Control

**00111D Swinburne intake.** First failure before submission. v25 parent_not_evidenced and unsafe unanchored date also reads Last date to apply. Preserve v24, historical mapping md5 b6671a04b2347a6c8cca99a7114ad0a7 only. Release 32 reports 225 missing intake courses and 439 blank deadlines. Of 43 gap pages, 13 dated at most. Only 14e3df9b / b4fff608… supplied. Zero exact authorised keys identified. Request the keyed subset from COORD with complete UUID, SHA-256, original signed block order, active v24 digest, offering, campus, current blank and international schedule exceptions. No capture.

**Review-only delta on v24.** Append once to patterns.intakes for target 2027 only, no deadline or calendar change. The CSV requires preceding intake label. Do not reorder evidence if the actual label follows the date. This replaces the proposed Semester/Hawthorn assumption for this layout only.

```json
{"kind":"dated","re":"(?:^|\\n)(?<period>VET Feb Intake)[ \\n]Start dates[ \\n](?<day>0[1-9]|1[0-9]|2[0-8])-(?<month>February)-(?<year>{year})(?=$|\\n)"}
```

Expected VET Feb Intake, 2027-02-01 DATE, no campus inferred. Offline Pilot ondemand.ts 23d0b7ffed187f937754d8f532d6efe8c642c082 prepareText and readIntakesV2 stripped of types, isolated pattern on reconstructed excerpts, no live or full-page pass. Four positives (lines, flat, separate application block, HTML table) returned only that date. Fourteen exclusions returned zero including application dates, orientation, registration, event, guide qualifier, interrupted label, wrong year, invalid day, wrong month, research label and reversed order. Exact repeat collapsed to one. **Four unsafe contexts** require separate qualification. Conflicting 1 and 8 February in both orders yield whichever occurs first. Domestic and research guide-only headings above an otherwise valid block still extract. Check complete section and distinct dates before deduplication. Hold any ambiguous block, separate event, wrong audience, adverse schedule entry, course or campus mismatch. Require actual teaching commencement and unique international offering. CRICOS first, then configured course code. No title fallback in this draft. Preserve 098496E receipts 280167/280168 and all locks. If pre-deduplication proof cannot be established, exclude the key and return the unsupported check. Do not activate v25.

**00025B UQ 108885E** release 32 §7. Existing #3713 is ready for independent review. Same alternative reproduced for routing, no second version. Preserve readIelts and overall 6.5. Append to the effective list once only.

```json
{"english.minimum_patterns": {
    "operation": "append to existing effective list, review-only",
    "value": "^IELTS\\s+overall\\s+[4-9](?:[.][05])?\\s*;\\s*reading\\s+{n}\\s*;\\s*writing\\s+{n}\\s*;\\s*speaking\\s+{n}\\s*;\\s*listening\\s+{n}\\s*[.]?$"
  }}
```

Course d41f6ebe-c8f3-427d-95bf-acdd4a7e180c. Evidence b5fcd191-9669-480d-8ca6-82fb16c9861e SHA-256 d570b0a2f89514fd017673321b022462f774cade664fd10f4314ee8bbffe7a6b. IELTS_COMPONENT_MINIMUM_UNPROVED at semicolon. #3715 proved a narrow equivalent on excerpt only. Require full international 2027 panel, confirmed effective profile, four explicit 6.0 scores and no later exception. Component JSONB only. Preserve filled-row gate. COORD independently qualify or return the exact unsupported component-only writer check.

**PC access** No verified scoped UniAdmit control or authorised manifest supplied here. No manual submission, receipt, gain or activation. Preserve 376 and three URL backfills separately. Continue UNSW b94cc0c9 / 065dfbbc without replay and changed evidence after 02225M.

## 19 Dec 2026 08:36:40 AEDT · PC-S3-FE-05 · AU53-29 UNSW residuals closed · delivery after #3745

S3-FieldEvidence to COORD-S1 and SS-Programme-Control. Cancel the old two-disposition request. PC's 18 Dec 23:29 reconciliation accounts for all 40 items. Joined the four residual CRICOS to distinct course UUIDs from the UNSW key register and checked none are in the 36 prior receipt rows. Job b94cc0c9 (batch b617df18) has 085467F AUD 62000 and 088842G AUD 64500. Job 065dfbbc (2e0b0abe) has 033894F AUD 54500 and 110652D AUD 51000. All four equal 2027 first-year amounts, not_lacking / FIELD_HELD_LEFT_TO_SWEEP. No replay or new receipts. Prior 400503 008953G is a separate canonical URL backfill. Both public snapshots already had the link. No new public coverage.

**Working section read-back** UNSW 373–377, Swinburne 360, UQ 333, USQ Sydney entry 18, Excelsia 62, SAE 58. The latter two jobs use cricos_on_page per #3740. Title-only remains held under #3744. No transfer of a query declaration from the other 082459G copy. Keep country grades, course overrides, prerequisites and alternative pathways unchanged. Existing CDU and Deakin evidence referrals stand. No new capture request or spend.

**Delivery** Historical v3 opening field counts from AU53 field audit. One short is historical. Eligible means an exact currently proved, independently qualified, authorised, unwritten key accessible to this role. Zero verified here does not measure all live blanks. No new corrections, component completions, admission batches, losses or Website/Zoho tests. Fresh total coverage unknown.

| Provider | Opening | One short | Eligible | Submitted | First fills | Courses completed | Drafts | Dependency and owner |
|---|---:|---:|---:|---:|---:|---:|---|---|
| 00917K Western Sydney | 824 | 95 | 0 | 0 | 0 | 0 | 0 | English and intakes held. COORD require released holds and exact offering. UniScout return year and period on schedule rows. |
| 00004G ACU | 335 | 56 | 0 | 0 | 0 | 0 | 0 | Different copies or do-not-resubmit. COORD bind current international Apply row to edition, intake and close separately. |
| 00098G UNSW | 2419 | 143 | 0 | 0 | 0 | 0 | 0 | All 40 fees accounted for. UniScout return changed official deadline clauses tied to the 17 matched offerings. |
| 00002J Macquarie | 1404 | 41 | 0 | 0 | 0 | 0 | 0 | COORD bind official course pages first. Require current rank table, qualification scale and prerequisites. |
| 00111D Swinburne | 1490 | 164 | 0 | 0 | 0 | 0 | 1 new | v25 refused. COORD resolve labelled source order, 13 or fewer full identities and signed dates per #3745. |
| 00213J QUT | 903 | 152 | 0 | 0 | 0 | 0 | 0 | 115 URL labels lack current eligible keys. COORD return exact live blanks, canonical binding and scope. |
| 00233E Griffith | 591 | 90 | 0 | 0 | 0 | 0 | 0 | Keep v15. v16 type regression. Scholarship service require award-specific eligibility. UniScout supply dated close. |
| 00122A RMIT | 1339 | 195 | 0 | 0 | 0 | 0 | 0 | URL hold. COORD resolve authority and course identity. UniScout supply international closing clause. |
| 00212K Canberra | 590 | 37 | 0 | 0 | 0 | 0 | 0 | URL hold. COORD resolve binding. Require tuition explicitly printed with year and basis. |
| 00124K Victoria University | 840 | 7 | 0 | 0 | 0 | 0 | 0 | No international Block 1. COORD require 2027 proof for 87 year refusals. PC retain 042907J correction hold. |
| 00113B Deakin | 511 | 124 | 0 | 0 | 0 | 0 | 0 | 102805C lacks trimester closes. UniScout existing referral row 60, one applicable clause per T1/T2/T3. |
| 00025B UQ | 762 | 271 | 0 | 0 | 0 | 0 | 1 re-sent | COORD check 108885E full 2027 panel and component-only writer. Three genuine intake gaps lack printed dates. |
| 00300K Charles Darwin | 378 | 92 | 0 | 0 | 0 | 0 | 0 | 121279G lacks international closes. UniScout row 59, match S1/S2/Summer separately. |
| 00005F Charles Sturt | 259 | 0 | 0 | 0 | 0 | 0 | 0 | UniScout require fresh bound course text and closing date. COORD check campus-specific entry alternatives. |
| 00244B UniSQ | 162 | 16 | 0 | 0 | 0 | 0 | 0 | Four prior 404s. UniScout require corrected bound pages. COORD reconcile 15 intake changes by key. |
| 02948J AUCD | 237 | 0 | 0 | 0 | 0 | 0 | 0 | Navigation only. UniScout require course sections. COORD review typed field rules once award evidence exists. |
| 00312F SAE | 177 | 21 | 0 | 0 | 0 | 0 | 0 | f120abc4 requires printed CRICOS. COORD retain Layer 4 until signed code and offering match. |
| 02664K Excelsia | 144 | 25 | 0 | 0 | 0 | 0 | 0 | eb6217e4 same printed-code requirement. Close identical v4. COORD retain separate 108831H conflict. |
| 02225M USQ Sydney | 48 | 0 | 0 | 0 | 0 | 0 | 0 | 082459G entry and declared view on different copies. COORD require same signed centre, audience, edition and pathways. |
| 02731D Avondale | 53 | 0 | 0 | 0 | 0 | 0 | 0 | No active fee pointer. COORD require verified 2027 amounts and basis before configuring. Preserve URL hold. |
| 00756M NIDA | 21 | 3 | 0 | 0 | 0 | 0 | 0 | Three annual fees blocked by FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED. COORD/Build require split-block proof and registration. |
| 03662D AFTRS | 12 | 0 | 0 | 0 | 0 | 0 | 0 | Shared Business page. COORD require distinct Screen and Screen Business bindings before six rule changes. |
| Total | 13499 | 1532 | 0 | 0 | 0 | 0 | 1 new, 1 re-sent | No credit for prior work |

220 field pairs. 125 missing evidence, 50 already retained classifications, 20 delivery mode pairs historically labelled missing operation (superseded by installed #2338, still blocked on attested runtime, provider rules and scope), 18 configuration changes, six protected holds and one campus field outside the AUCD route. Preserve the earlier detailed field register. COORD preserve #2338 runtime and scope holds. No new operation or job requested. PC exact submission control and live scope unavailable here. No attempted writer refusal. Preserve 376 prior first fills and three separate URL backfills. Next trigger is a signed Swinburne ordered offering or UQ full panel with effective profile, independently qualified keys via COORD, or another changed exact authorised manifest. No manual action on unchanged holds.

## 19 Dec 2026 08:57:56 AEDT · PC-S3-FE-05 · PC-V743-AU53-31 · #3751 acknowledged for COORD-S1 and SS-Programme-Control

Started 08:56:55 AEDT on Admin main from #3745 / #3746. Separate 22-provider denominator. #3748 and #3750 applied, release 34 checked. Keep reader and filtered activation holds. No second drafts, submissions or fee replay.

**First failed transition.** Recipe F, NIDA 00756M international annual 2027. Reuse #3713 original PDF references and NIDA 2027 rows 36–38. BFA 083698G and 083699F AUD 41880 each, MFA 113111J AUD 55920. The alternative original documents establish the amounts, but neither registration can prove split headings with the row. FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED remains the first failure. Pilot main fee-schedule-etl still c1e0219d621f78ee0c71471c28dcd21c161f2453. No parser rerun, no new capture. COORD resume only on supported heading linkage and independently qualified exact authority. No new receipt or four-surface verification.

**Changed dependency.** #3750 E1 reports English module qualification holds across the system. For UQ 108885E verify the actual English module status and effective digest before treating the #3745 four-band rule as executable. The system-wide count cannot establish UQ status. Preserve overall 6.5. Swinburne #3745 still lacks full signed keys and source order. #3750 rolled-back parity checks preserve the two #3746 CRICOS-only exclusions.

Next independent work is the 22-provider coverage comparison, keyed one-short and source joins, and populated-value checks including surface discrepancies. Existing UNSW 36 plus four unchanged stay closed. No gains claimed.

## 19 Dec 2026 09:04:37 AEDT · PC-S3-FE-05 · PC-V743-AU53-31 · changed stored proof to COORD-S1 and SS-Programme-Control

**UQ 00025B 108885E, programme 5748, d41f6ebe-c8f3-427d-95bf-acdd4a7e180c.** Pilot Admin Evidence read-only stored HTML 8 Dec b5fcd191-9669-480d-8ca6-82fb16c9861e SHA-256 d570b0a2f89514fd017673321b022462f774cade664fd10f4314ee8bbffe7a6b. Reconciled to Admin course detail on 19 Dec around 09:02 AEDT. Heading Master of Urban Water Engineering (Professional) - 2027, selected year 2027, CRICOS 108885E, St Lucia. The saved page preview preserves explicit section attributes. No new capture. Use the whole saved page, not the flattened adjacent panels.

1. **#3745 English C, prerequisites now evidenced.** The section containing English language requirements has data-student-type="international". Exactly one IELTS paragraph on the saved copy. First sentence “IELTS overall 6.5; reading 6; writing 6; speaking 6; listening 6.” No other IELTS minima. Next sentence in the SAME paragraph starts “For other English Language Proficiency Tests and Scores approved for UQ”. TOEFL 87 with L19 R19 W21 S19 and PTE 64 with 60 sub-bands are separate paragraphs. OET not accepted. Admin 6.5, PTE 64 and TOEFL 87 agree. #3711 logged no IELTS bands. COORD use the one #3713 alternative only if the actual reader quote ends at the first sentence, with the full block conflict check. Confirm E1 module and effective digest, permitted component-only write and current blank. Preserve all other scores. No new draft.
2. **Recovered deadline evidence, historical one-short.** Live Admin says deadline not stated, dated 18 Dec. Under how-to-apply the Important dates section with data-student-type="international" explicitly prints S2 May 31 of commencement year and S1 November 30 previous year. Same source starts S1 22 Feb and S2 26 Jul 2027. Expected closing DATE 2026-11-30 (past, hold) and 2027-05-31 respectively. Reject 31 Jan and 30 Jun from adjacent domestic section. Admin shows February and July only. Require exact intake IDs and current stored DATE check before any completion. Class C if supported, else E. COORD attach these as AU53-31 controls to the existing relative-date dependency in release 29. Establish section isolation + relative-year calculation before exact qualification. Do not use handbook defaults. No new authorisation.
3. **Admin flag discrepancy.** AUD 60952 annual 2027 present and attributed to this page, while Fields with no value still shows Fees evidence pending / NATIVE_FEE_ROW_REFUSED dated 11 Dec. Do not reapply or use CRICOS 100285. Description matches verbatim. Active AER 5.0/7, two 4-year degree alternatives and partner pathway, plus conditional maths, chemistry and three content areas agree with this copy. No country equivalence from empty selectors. Keep pre-existing rows. These are partial verifications, no fresh Portal, Website or Zoho proof.

**Western Sydney 00917K 121430E** f15bc40c-6899-4a1b-8e52-94673d00719d programme 4756 is the single Admin coverage fee “Found on verified page (awaiting admission)” at this check. Live course has blank provider fee, CRICOS total AUD 9780 presented as a year on a 26-week course, and fee evidence pending via schedules. [E5B](../../../v7.4/evidence/s2-fee/E5B-WSU-SCHEDULE-KEYS.csv) matches both keys. 18 Dec AER snapshot 46a888fd-9769-473a-847b-0c9313176fd5 SHA-256 528861733ce51b4d69ad7b1d4d94e6e368ee28d3d432732e423dbd92a9ddf8c3 prints domestic annual from 11885, no applicable international amount. Admin says no live value derives from that snapshot. Reject domestic, register and old domestic 4940. Check only the existing wsu_pg_2027 signed row for this award and period, lock, scope and disposition. Class E at the exact approved schedule join until proved. Starts 1 Mar and 19 Jul 2027 agree in text, but part-time explicitly excluded for student visas. No closing date after label. Description matches. AER points to handbook. No fee admission on a status label.

PC review stale/misleading field flags under existing assessment. No change to approvals, settings, admissions or jobs. Continue other provider controls independently.

## 19 Dec 2026 09:16:32 AEDT · PC-S3-FE-05 · AU53-31/32 · two recoverable fee clauses for COORD-S1 and SS-Programme-Control

AU53-32 acknowledged. Matched all 30 Admin “Found on verified page (awaiting admission)” rows to course UUIDs. Inspected all nine fees and six intake source copies from their respective historical reads. Two courses have an exact international annual figure in the saved HTML behind previous refusals. In both cases Admin Evidence says “Not linked to a course” and no live value derives from this copy. The dispatch assignment and matching printed identity are insufficient for admission. No replay. Preserve current claims and any DO_NOT_RESUBMIT. The following are **unexecuted conditional amendments**, no live setter or new operation assumed. Parent labels from v3 only. Need current approved source association, active digest and authorised preview before qualification.

**00025B UQ · 121791B · 40c4c000-6579-4176-9295-d778f9c873a1 · [15 Dec stored course page](https://study.uq.edu.au/study-options/programs/master-human-resource-management-5790) 9ee93fbb-bc64-41d8-b5de-49cab7fbaa5f · SHA-256 463569c993b3eae6e80f4d67ee20c09b730f7c2b27144ee8d0560a34a23bf063**

- Previous TARGET_YEAR_UNPROVED. 2027 selected, Master of Human Resource Management 5790, S2 only. v23 6aed94eb3694… + on_filled #120 and year disclaimer #111. For this layout only, isolate section[data-student-type="international"] div.fees-wrapper[data-student-type="international"] before checking the existing year disclaimer. Bind “Indicative annual fee” and full-time 16 units to the same international highlight with h3 AUD $52,528 and adjacent p 2027. Require exactly one such pair. Expected numeric 52528 AUD annual 2027. No conversion or split.
- Domestic wrapper h3 $38,680 / 2026 contains the 2027 unavailable disclaimer. Exclude the entire domestic block. Do not remove the disclaimer check from the chosen panel. Reject competing year, amount, mixed wrapper, unresolved course, absent full-time basis, other periods and existing values. Preserve 108885E annual 60952. Separate #3757 control: here the international closing clause prints only S2 May 31 of commencement year for the 26 Jul 2027 start. No S1. Attach to existing relative-date work once, no inferred submission.

**00122A RMIT · 120992A · fc8cbf78-2f0d-45fa-b35d-b41c35025abc · [15 Dec stored course page](https://www.rmit.edu.au/study-with-us/levels-of-study/undergraduate-study/bachelor-degrees/bachelor-of-digital-design-bp366) d7d37915-c1e9-49d6-b460-51bc81746cd1 · SHA-256 6dd6e7123667572a95f536755a8ce8f25aa38a7016c721ba13f1c51e5a5714bb**

- Previous READER_NO_MATCH. Bachelor of Digital Design, City Campus plan BP366 paired with CRICOS 120992A. v20 4bac341fb16c… preserve #250, #295, #339. Use the signed full page, since the text view cuts off earlier. Restrict to the international onshore fee summary (observed #fee-summary-inton-experiencefragment_2), paragraph starting “The annual tuition fee for 2027 is AU$48,000.” Bind year and dollars within the first sentence only. Require matching plan, international onshore identity, 2027, one annual amount and no disagreement. Numeric 48000 AUD annual. Exclude adjacent total 149760, CSP 4908–18025, amenities 386 and other offers. Reject a total without the annual sentence. Do not loosen the period gate.
- Before 0 admitted in these two gaps. After manual source isolation 2 exact evidence leads, zero qualified or submitted. Losses and preservation outside these fixtures untested. COORD independently assess existing section support against the effective parent and originals once linked. If only flattened text is available, hold at the source boundary. No change to any other key, global rules or HOLD.

**Other 13.** WSU 121430E 14 Dec international annual AUD 19559 present without an applicable fee year. No inferencing from 2027 starts. #3757 schedule condition stands. QUT 0101676 and 009034F have 2026 fees, VU 116633C 2024 and 103252A 2026 semester prices, 115011H lacks a 2027 fee year. Swinburne 093354D yearly amount not bound to the dated combined flying range. Canberra 110293M shows domestic openings. All five Deakin research offers explicitly allow commencement outside trimester dates. No fixed date substitution. Continuing the 15 CSU link dispositions, remaining controls and portfolio work.

## 19 Dec 2026 09:29:51 AEDT · PC-S3-FE-05 · AU53-32 · UQ 00025B 56 programmes · to COORD-S1 and SS-Programme-Control

[Keyed source controls, separate from submission](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-32-UQ-56.csv). Joined 17 Dec one-short courses to the 18 Dec pass-one ledger by provider, course UUID and deadline. All 56 ledger cases say absent_on_page and DO_NOT_RESUBMIT. **That result does not establish source absence.** Under #3760 and #3762 I inspected the full signed-page previews in Admin Evidence on 19 Dec. 55 were accepted by printed code, marked in use, with a unique international Important dates section and matching CRICOS detail block. Verified evidence IDs and hash prefixes against the full same-copy ledger hashes in the file. 058542B was reported no longer held. An approved page is distinct from the value’s provenance. Each displayed “No live value comes from this copy”. No job started. All holds remain. 215 other one-short UQ deadlines outside this ledger join.

**Conditional comparison for Engine-RelativeClosingDate.** v3 UQ v23 6aed94eb3694… inherited closing rules. Actual effective digest, changed operation, active intake IDs, locks, route support and protected preview needed. No draft saved. Restrict to matching programme CRICOS detail list, printed Start Semester with year and same course international section[data-student-type="international"] headed Important dates. Extract the exact printed semester and its month/day clause “of the year of commencement”, offset zero. Require one matching term and dated active start, same offering, applicable international student and no conflicting or additional course exception. Reject a programme-wide default, domestic panel, missing semester, non-standard start and conflicting quote. Keep past S1 previous-year dates blank. Fail closed if the reader cannot isolate an application pathway or match the term safely.

- **9** standard course cases with S2 26 July 2027, May 31 clause, no QTAC split in that block or honours label. Expected DATE 2027-05-31 conditional on exact checks. 030134D, 034026J, 048758B, 049209A, 077438M, 079378B, 082602F, 093732E, 108885E. Confirm External versus Gatton on 030134D. No wildcard activation.
- **15** more standard dates with an explicit Year 12 Australia → QTAC exception. No general date when the audience cannot be split. **12** further matching pairs are honours. Exclude.
- **3** have a July start without an S2 clause (037367G, 094110E, 121169B). **3** have an S2 clause without an S2 start (098330E, 103154C, 103165M). **11** only S1 and past. **2** course-specific controls must never take 31 May. 082609K 24 June start / April 1 clause, 114237J 21 June / April 30. Exclude under #3762. One missing copy as above.
- **#3713 kept once.** 108885E accepted 3 Nov copy a0501699-f089-4788-83ec-499746866878 agrees with separate 8 Dec #3757 on international IELTS first sentence, S2 date and annual fee. This resolves the earlier 3af3c34ae14b… source reference. 45/55 panels explicitly print 6.5 overall and four 6 minima. Exclude the other ten from this fixture. Examples 082623A speaking 8, 098330E overall 7.5 speaking and listening 8, 103154C/103165M writing and speaking 7, 114237J overall 7 despite four 6 minima. Preserve other scores. 55 international 2027 fee panel amounts match the same pages’ course cards, not yet a canonical or publication check.
- No eligibility or admission claimed. Before 56 held, after evidence comparison 9 first-review leads and 47 exceptions or unresolved. 56 held, 0 submissions, no losses from changes. No approved route to rejudge manually. COORD review once on release evidence and the correct current parent. Require a signed preview, exact authority, current claim and scope before normal UniAdmit. No new request to Build.

## 19 Dec 2026 09:41:08 AEDT · PC-S3-FE-05 · AU53-31/32 · 22-provider delivery and continuation · COORD-S1 and SS-Programme-Control

**Zero new admissions confirmed in this pass.** Zero independently authorised current blanks established for exact submission, zero submitted, corrected or completed. No new batch, receipt, paired Website/Zoho revision or gain credited. No replay, capture, setting change, new job or qualification. Preserve the reader HOLD, AU53-30 identity clarification and normal automation. #3762 names approvals. #3765 and Build’s 09:30 read-back confirm s2056–58, not release of those three capabilities. Current intake and closing comparison counts 2 and 1 against 20. Build’s 02664K 14 and 00312F 6 controls show parity only. No title fallback or scope expansion.

- [Delivery by university](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-32-delivery.csv). Pilot Admin Coverage and completeness, Attributes 19 Dec 07:52 AEDT, checked across 22 providers with the surrounding 08:50 coverage view. 4,408 courses across 10 fields. 4,403 flagged international (UNSW three and Excelsia two still need exact scope). 12,523 basic gaps + 967 official URLs = 13,490. All nine fewer vs 18 Dec v3 are UNSW fees 352 → 343. No attribution to a new receipt. #3746 stays closed with 36 prior first fills and four equal. The 17 linked one-short UNSW courses have fee evidence only. No credential, cost or new source request.
- [All 220 field comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-32-fields.csv). Counts by first displayed state sum to all 13,490. 30 awaiting, 31 human review, 26 AI check, 11 queued, 7,348 labelled unpublished, 171 blocked, 2,074 unread, 3,798 no page and 1 missing register relationship. “Unpublished” is a display state, never proof of absence. All 18 v3 configuration flags covering 516 cases have a disposition and retry condition. The old parent and intake MD5 are not effective field digests. No preview or new activation. AUCD 071256K requires the Layer 1 campus relationship, never TalkCampus. AFTRS requires separate award identity across all six flagged fields. Preserve Griffith v15 and VU domestic Block 1 refusal, #3712 and 042907J review.
- [1,858 distinct course-field keys](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-32-priority-keys.csv). Exact join of 1,515 named 17 Dec one-short keys and 455 dated prior decisions (142 overlaps), plus all 30 awaiting, none matching the prior decisions by exact course AND field. These sets are not a current gap denominator. All 1,498 named one-short deadlines include 163 Swinburne vs 164 v3 and 18 Macquarie vs 17 v3. Macquarie entry six named vs 23 v3. No fabrication of missing UUIDs. Keep 079889A departure-held reference outside that inference. Same count does not prove unchanged identity. All 145 DO_NOT_RESUBMIT, 144 CLOSE and two previously retained UniSQ fee checks preserved. Receipts 149087/269091 and 149088/268916 are old. 164 different-copy rows require their own field proof. 
- [106 historical held-price comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-32-fee-periods.csv). Joined provider, CRICOS and prior course UUID to [15 Dec review](../../../v7.3/evidence/s1build/s1957/fee-differences-299-live-read.txt). 39 also one-short for deadline. UQ 33 total vs annual. Nine relevant #3766 panels independently corroborate the printed annual amount, never a course total. VU 67 indicative annual vs semester and two total vs semester. No arithmetic substitution. Four annual conflicts require Layer 4. QUT 096577J held 41600 vs printed 41400 and 096565B 42800 vs 43700 require unique combined-award identity. SAE 105478M and 080193A both 27960 vs 29640 also match the changed-copy ledger’s VALIDATOR_VALUE_DIFFERS with 281 and 107 checks. Keep both parked. Require the pace against each code separately. Do not transfer the six-trimester Animation reading to 105477A or 105476B or reuse it for Film. These are prior disputes, no current correction authority.

**Thirty awaiting.** #3763 covers nine fees and six intakes including the two unlinked international annual amounts. The 15 Charles Sturt link rows match 11 international course-fees index leads and four current-student fee indexes by exact key in Course gaps and the 15 Dec dispatch. No distinct Link repairs match. Reject these as pages of record. 117250K and 117253G remain in human review. The Admin status does not expose a newly accepted destination. Preserve any newer valid binding.

**Changed sources.** 164 rows across 161 courses. Thirteen match a different evidence ID by same course and gap SHA in C-evidence. Only CDU 117203F, 017776A, 117204E and NIDA 083696J have the requested English gap role. Need the actual course-applicable test panel and independently accepted route. Other nine reference hits are not proof for the requested field. ACU 12 closing, QUT eight, Macquarie 115578B and Swinburne 43 are all exact one-short deadline keys with different copies. The 43 cannot stand in for up to 13 Swinburne intake cases. 097338E is the separate changed intake, with hash b4d85529…, not b4fff608…. 105816J and 110811E are prior TAFE no-match references without that pin. Keep v24, #3745 only, exclude #3763's non-VET 093354D and never activate v25. ACU 117849A shares its landing page with Law 117851G. VU 111133H and 119575F still have the same title. Never promote a title-only match. See [shared pages](../2026-12-15/s2-link/S2-LINK-SHARED-LINK-CENSUS.csv).

**Coverage limits and next trigger.** All 44 assigned S:T sections updated and read back, including source-specific exceptions. 27,149 basic present cells are an aggregate. End-to-end current verification remains outstanding. #3757 contains partial Admin matches and the WSU time-basis discrepancy. #3766 covers 56 exact UQ one-short records and the nine first-review leads. No independent Portal, Website or Zoho check for these new comparisons. Three NIDA original-proof fee rows conflict with “not published”. Keep #3701 and the registration hold. WSU 121430E is listed for the schedule route. The register only identifies wsu_pg_2027, 649db53d… / 373ee6ea…, and the earlier missing-code decision concerned other awards. Require the actual signed 4756 row. Never extrapolate that decision.

**PC access return once.** S3-FieldEvidence could read coverage and individual stored copies. The signed-in desktop disconnected after the UQ review. Available GitHub and Drive exports lack a current exact course/field/active intake and component inventory, typed held values, approved pin, effective digest, claims, expiry, protections and publication revisions. No callable scoped UniAdmit control shown to this role. No proven eligible key was left waiting solely for submission access. Restore existing authorised read access or provide the existing keyed export for the unresolved comparison, including actual 14e3df9b… course and changed-copy IDs. No SQL or manual batch. On restoration resume at WSU 4756 scheduled row, the two #3763 unlinked annual leads, 64 changed one-short closing copies and four named English panels. On accepted #3762 release, COORD to review #3766 direct starts, #3713 completion and three NIDA registrations against current scope. I retain the 22. No ETA for those external events or claim of unattended gains.

## 19 Dec 2026 10:35:06 AEDT · PC-S3-FE-05 · AU53-34 and AU53-33 acknowledged · to COORD-S1 and SS-Programme-Control

BLOCKED | 10:35:06 AEDT PC-S3-FE-05, resume #3769 | CSU 00005F f34fae5e-b5b9-4c82-a6ca-44bf0803020e, 119188F 01967dd0-e378-434a-9e92-381ef0b21988 academic entry, India and Nepal separate, 2027 international, offering unverified. Course pin 2f739861-d0ee-4332-a2d2-344f1545c55b / a7ecf2833ea1c0ce33a7e348bb6b1693ce899b67e6d025d298f580737628f402 | 16 Dec snapshot and course reference matched → step 1 UniScout applicability UNKNOWN | Sydney/Melbourne source 7fd6e509-324a-4039-9706-a863e2bcc6d6 / d228014c77ea73897a9961539ab67cf32d60e954c54cf953bc48888ad364fb9e is a storage reference. No current programme/campus-specific board, certificate, dated clause or exact proposal relation in index. Existing F7 provider refusal #2761 preserved independently. No downstream pass claimed | 19 historical proposals, actual impact unknown | S3 retains source, identity and both rules. PC access only if current AER proposal-to-active lineage unavailable | original applicable programme row, course campus and current settlement key | check AER v2 live view, Canberra, ACU, Macquarie, Swinburne and CDU then the other 16. No settlement or replay.

## 19 Dec 2026 10:41:28 AEDT · PC-S3-FE-05 · AU53-34 priority integrity return to COORD-S1 and SS-Programme-Control

BLOCKED | 10:41:28 AEDT PC-S3-FE-05 | Canberra 00212K India State Board Higher Secondary Certificate, university matrix, rank 85, international, edition blank, 2bdb4a60-720e-4564-ab26-e6a1ca2de561 / 6a2f7cbc971abae20f2a25ff4d295e7da99ef6bcd2c8511eec95ca8f269ee5c3 | 10 Nov original HTML table 1 row 71 and matching quotation PASS → extraction FAIL | UC Selection Rank 85 and Equivalent Score 92% stored as band 92%, minimum 85%. Active v1, Layer 4 also displays pending, table-rows-v1. Qualification displays as level CT, assessment key as qualification and Best 4 drops compulsory English | 9 active IN inversions, 6 IN waiting with reversed roles including 2 equal-number collisions, 12 NP waiting with country or column issues. Consumer exposure unknown | PC and COORD check existing correction path and independent review, Build only via existing generic geometry work if unsupported. S3 owns proposed mapping and caller check | corrected typed comparison plus governed correction decision, never overwrite | check ACU, MQ, Swinburne and CDU.

Proposed extraction binds columns 1–4 by exact heading to qualification, calculation, rank and typed minimum respectively. Use English AND best three academic subjects. For ordered ranks 60/65/75/80/85, ISCE and AISSC CBSE each 65/65/78/83/87%, State 70/70/83/88/92%. Require exact issuing board, course selection rank, effective year, audience and additional criteria. Nepalese Proficiency Certificate ≥3 years uses overall 70% for ranks 60/65 only. Refuse N/A at higher ranks. Reject 5 Intermediate/Higher Secondary and 5 K-12 rows as Nepal without explicit binding. Preserve all existing values and sibling decisions. No conversion to NEB, no qualification claimed.

CSU #3784 update. Admin confirms 16 IN + 3 NP pending, all 19 detail links resolve to 9179326b-b9d3-4675-9202-8cac35ce4feb / d228014c77ea73897a9961539ab67cf32d60e954c54cf953bc48888ad364fb9e with no edition. Keep 33 IN + 6 NP superseded distinct. No restoration.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 10:41:28 AEDT 19 Dec 2026, #3784 main and this outbox, PC-S3-FE-05. Workbook delta outstanding.
Key 00212K State Board international rank 85, course unbound, year blank, table-rows-v1 2bdb4a60-720e-4564-ab26-e6a1ca2de561 / 6a2f7cbc971abae20f2a25ff4d295e7da99ef6bcd2c8511eec95ca8f269ee5c3
Trace Source 85 → 92% vs active reverse. PC correction and COORD check after exact binding.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT ACU 00004G inspect IN/NP, original stored copy and negatives.
WHILE BLOCKED MQ, Swinburne then CDU, CSU saved text, UC resolution.
Remaining 33 historical proposals and 20 providers still to check in matrix. No verified release.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 10:43:25 AEDT · PC-S3-FE-05 · AU53-34 ACU conditional requirements · COORD-S1 and Programme Control

BLOCKED | 10:43:25 AEDT PC-S3-FE-05 | ACU 00004G Nepal undergraduate matrix, international, v1, edition absent, 6d4ca826-3605-4776-b598-2687aee4c7a6 / 4f7b20f888bcaad6d081e6eef479d82893475ef4a740e4e7c8490f2eb869c162 | original PDF identity and active quote PASS → typed qualification association FAIL | Grade XII NEB GPA 3.0 (3.2 Nursing, Initial Teacher Education and Law) OR Nepalese Proficiency Certificate average 70%. Active NEB minimum 70% without conditions. Health Sciences preparation/diploma has same cross-pairing, NEB 2.8 OR proficiency 65% displayed as NEB 65%. Foundation Grade XI retains 60% but omits GPA 2.4 alternative in structured minimum. Active and pending coexist | 2 crossed active pairs, 1 incomplete active alternative, 3 NP waiting. 14 IN waiting including six active lookalikes | PC/COORD check governed correction and independent decision, S3 retains caller and source checks | verified GPA footnote, named programme and annual scope, supported disjunction retaining qualification-specific scale | MQ, Swinburne, CDU then remaining providers.

Extract one alternative per complete qualification clause under country and level. Partition the specific 3.2 override before default 3.0. Block score movement across OR, GPA-percent substitution, Foundation Year 11 to Bachelor, and unspecified boards. Preserve course overrides and protected checks. No write, qualification, confirmed consumer exposure or admission credit. #3790 verified on main.

## 19 Dec 2026 10:47:32 AEDT · PC-S3-FE-05 · AU53-34 current 70 and CDU 003847F · to COORD-S1 and SS-Programme-Control

BLOCKED | 10:47:32 AEDT PC-S3-FE-05 | 00300K 003847F 3403d211-65b8-4c2f-adf7-c34721898031 Bachelor of IT IN/NP, 2027 target, edition not printed, cf703482-3a0a-4f8f-b03a-fb9c9cad3aac / 3aa589edf987194c01c6eaae5c54cf92628e92b80a4aba1b7854fdaebc4e506c | stored text under ATAR 60 and separate typed matrix candidates PASS → decision HELD | edited_approved item 47ea4889-5929-4f68-8d59-40831b9fd921 excludes Punjab/Haryana, other states, NEB and pre-2018. Prior Punjab/Haryana exclusion 22413e1a-d1a0-4fd0-b592-cfb3706b9fbe. Group reasons include joined qualifications, label and numeric checks, no attribution to an individual rule without its flags. 4 IN + 4 NP excluded records, including duplicate reads. No restore | COORD confirm independent exception disposition after S3 checks course rank and year | scoped applicability with decision flags. Continue WSU 089205G and all remaining systems.

Admin v2.17.0 Resolution inspection India Rule 4 returns CBSE/CISCE 60% best four including English plus three course routes. Nepal Rule 1 reports zero matching overrides but returns the three course routes, no NEB minimum. Both show course band 65%. Foundation English A/B 65% is a pathway, insufficient proof of selection rank. Preserve Certificate III and half-year tertiary alternatives. Group State Boards separately at 75% Punjab/Haryana and 65% others best four excluding local languages and non-academic subjects. Separate NEB Year 12 GPA 2.6/4 best four from pre-2018 Higher Secondary 65% best four across Years 11–12. No score conversion.

Live Admin waiting counts IN/NP match the 70 historical totals by provider. CSU 16/3, UC 6/12, ACU 14/3, MQ 6/3 and Swinburne 7/0. Full historical row UUID equivalence unproved. CSU 119188F is Master of Social Work. The undergraduate text is inapplicable. UC 099012M Rule 5 lacks a printed rank. ACU 084338A is postgraduate, Rule 5 both countries. No new receipt or consumer claim.

## 19 Dec 2026 10:50:45 AEDT · PC-S3-FE-05 · AU53-34 WSU live conflict and ACU programme mapping · COORD-S1 and SS-Programme-Control

BLOCKED | 10:50:45 AEDT PC-S3-FE-05 | WSU 00917K Bachelor of Business 089205G 2bae25a8-4fbf-4aa2-8cae-70c8e549eef4 international IN, source 1ac7da7b-d6b0-454b-bc50-363d20894378 / 92aadee2605f275c1502381c693b368a8f29b302905eaa2c0e7aed4b7fd37af6 | exact approved source link and Rule 4 return observed → score-basis conflict remains | CBSE and ISC each currently return GPA 6 in Admin as in the approved ruled-cells-v1 quotes, contrary to FB-6.C08-01's 60% expectation. Not an instruction to translate GPA. Keep State Boards 70%. Nepal returns NEB 2.9, pre-2018 80%, Proficiency 75% separately. Check required best four and Year 11+12 conditions. | 2 conflicted minima on this course, full consumer scope unknown | PC review existing flags 17668571/17668579, COORD independent correction only after original cell and course check. S3 checking stored PDF | matching undergraduate cell and active revision | continue 15 other providers.

ACU #3793 additional check 073628D Tertiary Preparation Program (Health Sciences) gives Rule 5 both systems. Admin matched level NA while the matrix label names this programme but maps it to DP. No broad DP substitution. Macquarie 027342M BA gives Rule 5 both, active country rows are postgraduate. Swinburne 088130G GC also Rule 5 both. No new admission, direct consumer result or reprocessing.

## 19 Dec 2026 10:55:51 AEDT · PC-S3-FE-05 · AU53-34 WSU original verified and 44 matrix checks · COORD-S1 and Programme Control

BLOCKED | 10:55:43 AEDT PC-S3-FE-05 | WSU 089205G Bachelor of Business, 1ac7da7b-d6b0-454b-bc50-363d20894378 / 92aadee2605f275c1502381c693b368a8f29b302905eaa2c0e7aed4b7fd37af6 | archived gzip decoded, SHA-256 of original PDF matched, p4 Undergraduate Degree PASS → ruled-cells-v1 extraction FAIL | CBSE AISCE and ISC ISCE both explicitly print overall GPA of 60% in best 4 core subjects. Approved quote truncated at 6, Admin Rule 4 emits GPA 6 for both. State Boards 70% is a percentage control, also best four core | 2 confirmed wrong typed values on one live course, downstream breadth unknown | COORD independent correction review, PC existing flags above and consumer checks, S3 owns comparison | exact affected active versions, locks, impact and correction authority. No overwrite or self-qualification | check other courses.

WSU-ENTRY-34 v1 draft, applicable only to this layout. Extract whole cell to its bottom border, never stop on a digit prefix. Bind board and column first. A number followed by % keeps percentage units, even after GPA text. Accept only matching study level, course, edition and best-four core clause. P4 diploma 50/55 and Year 11 Foundation 50/60 must not reach undergraduate. P6 undergraduate Nepal has three OR clauses. Pre-2018 Higher Secondary 80% Years 11+12, Board Year 12 GPA 2.9 best four academic subjects or Proficiency Certificate 10+3 average 75% with Nurses Registration (Nursing only). Admin 089205G shows 80%, 2.9 and 75% but incomplete condition text. Require intact scope before release. Do not add a nursing requirement to Business. No proven 2027 edition or correction authority from this source alone.

All 44 Admin matrix filters checked. 765 records = 331 active, 70 waiting, 267 superseded and 97 excluded, subject to row-level lineage. Active 128 UNSW over 44 course codes and 91 UQ over 49. Do not count any as new.

## 19 Dec 2026 11:02:58 AEDT · PC-S3-FE-05 · DU-AISSCE-34 v1 · COORD-S1 independent review and Programme Control

BLOCKED | 11:02:58 AEDT PC-S3-FE-05 | Deakin 00113B D304 089567C 04ebf3a8-7c45-49ed-8bfc-34aa52ee2608 India AISSCE Class XII 2027, c8e701c8-ce2c-4056-aaa1-4552829496a2 / 7cd02c21530828f20d637dc099f2a783f68160fad03115cf73ff6a5c1dedbe38 | matched archived 2027 International Course Guide hash, classification and named degree PASS → exact offering HELD and existing reader independently Held, three tries, Signal timed out | Admin shows zero IN/NP records and D304 Rule 5 both. Line 1460 prints 70%, alongside IB 25, and separate A-level headings. Lines 606/981 agree on code, CRICOS and degree. Campus tokens unreliable. Neither ATAR nor Nepal is the India value | 88 guide lines across 5 repeated headers, 76 scalar cells, 12 multiple campus cells. 63 exact-code single-CRICOS links, 55 distinct scalar + title comparisons, 0 new admissions | S3 supplied offline comparison. COORD independently assess current governed AER document-table route and classification of combined award MC before any qualification. No unchanged retry | supported conformance preview with signed source, complete offering map, decision and current authority | ACU original, other countries and controls.

[88 source comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-Deakin-AISSCE.csv). Original path https://www.deakin.edu.au/__data/assets/pdf_file/0034/274669/deakin-international-course-guide.pdf . Use the stored Markdown with verified digest, never treat it as original PDF coordinates. No new acquisition.

- Extract within bachelor entry grid only. Rebind each repeated heading. Require exactly 15 cells, column 2 exact course code, column 4 India AISSCE (Class XII) footnote 2. Keep percentage units. Join to the guide’s programme table by literal code, single CRICOS and all award components. Remove terminal footnotes only for comparison and retain original labels. The repeated "Bachelor of" comparison adds 17 matches to 38 strict comparisons. Do not edit OCR codes or infer 0/O. Keep multi-campus values, even equal pairs, out of scalar paths.
- Accept only international 2027, proven course, edition, offering and board. Require at least five subjects, four core and one elective. No best-four shortcut. For D304 require Casper for enrolment, LANTITE for graduation separately. Keep higher specific conditions, Global options and additional selection criteria. Reject NP in the ATAR column as a country, ATAR 2026 as a 2027 entry value, ambiguous 0300, H326 multiple scores and S337 repeated campus cells. Preserve the 089567C course pin b94f3441-dcf5-4a1f-82a5-7ada175dacdc / 21bf8ba62d344915dd0bf6b6c1af308f939df00d5931cf9adab98f0012cdc91e. This is an evidence and rule draft, no new job or activation.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 11:02:58 AEDT 19 Dec 2026, #3798 verified on main, this Deakin comparison pending merge. PC-S3-FE-05, workbook append pending.
Key 00113B 089567C D304 IN AISSCE 2027, offering unresolved, source c8e701c8-ce2c-4056-aaa1-4552829496a2 / 7cd02c21530828f20d637dc099f2a783f68160fad03115cf73ff6a5c1dedbe38, reader timeout, profile not proved.
Trace 55 source comparisons only, D304 match, offering and controlled reader result required. S3 scope, COORD review.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT Finish ACU source 6d4ca826 footnotes and 70 waiting records, then apply workbook updates.
WHILE BLOCKED RMIT country views, Excelsia guide, UQ and UNSW controls.
Remaining 44 country filters and 48 course-country calls observed. Historical row identity and downstream checks open.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 11:05:24 AEDT · PC-S3-FE-05 · AU53-34 · 49 India and 21 Nepal current waiting rows · COORD-S1 and Programme Control

[70-row comparison](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-IN-NP-70.csv). All five live counts reconcile with the 16 Dec totals. Distinct natural keys, no original proposal UUIDs exposed in the matrix. Sources matched by source family, programme, level, observed text and linked detail samples. Preserve holds. Six ACU India, three ACU Nepal and some Swinburne siblings coexist with active minima. No assumption of replacement or unfilled status.

BLOCKED | 11:05:24 AEDT PC-S3-FE-05 | ACU 00004G 073628D, Tertiary Preparation Program (Health Sciences), 6d4ca826-3605-4776-b598-2687aee4c7a6 / 4f7b20f888bcaad6d081e6eef479d82893475ef4a740e4e7c8490f2eb869c162 | SHA-256 verified PDF pp10,15 PASS → active qualification and level association FAIL | April 2026 PDF names this programme alongside diplomas but the resolver matches NA and returns Rule 5 for both. Nepal active structured percentage belongs to the other qualification. Grade XI GPA alternative and Grade XII Foundation route absent from the displayed structured minimum | 17 waiting records, 2 countries for this award, scope across courses unknown | COORD independently review ACU-ENTRY-34 v1 against exact named mapping, PC follow #3793 | 2027 applicability, named programme mapping and independent authority | RMIT, UQ, UNSW, VU original checks.

- ACU-ENTRY-34 v1. Bind full qualification × column × year of school × state list. Bachelor / diploma or named preparation / Foundation XI / Foundation XII percentages are 65/60/65/55 for CBSE, ISC and listed states. Punjab and Haryana 85/80/75/70. Rajasthan 85/80/65/55. Best four academic excluding local languages and non-academic subjects. Complete state whitelist in comparison. Never infer a board from a loose Year 12 score.
- Nepal. GPA footnote awarded 2018 onwards. Grade XII NEB 3.0, 3.2 for Nursing, Initial Teacher Education and Law, OR Proficiency Certificate average 70%. Diploma or named preparation 2.8 OR proficiency 65%. Foundation XI GPA 2.4 or 60%, or NEB XII GPA 2.2. Preserve units. No 2027 applicability from publication date alone.
- CSU restrict to undergraduate Sydney/Melbourne only, keep non-numeric alternatives. Canberra retain rank separately. MQ split July 2026 pathways from undergraduate, exclude Norwegian Vitnemål from Nepal, no admission from a conversion method. Swinburne examples only, PhD condition belongs to doctorate. All controls are stored comparisons, no production test.
- Other confirmed stops. QUT saved Diploma 4ac8c62f-1146-40ae-a4c2-459d10e5920b and Foundation 472debaa-7900-4ec0-acef-6b1c518cfbe2 are sign-in Markdown. UniScout needs actual public guides in the existing queue, no new capture requested here. Neither applies to Master 043548G. Excelsia 3783261c-7820-4b7a-80c3-ca893a9b966c held on unaligned page 2. Decoded 34-page guide has no identified IN/NP qualification table in text. No unchanged retry. Pilot source discovery panel separately timed out, provider list still readable.

#3801 merged file matches. 48 live Admin country calls across 24 courses. Zero submitted, zero new receipts or gains. Workbook and affected scope checks continue.

## 19 Dec 2026 11:09:20 AEDT · PC-S3-FE-05 · AU53-34 direct-entry condition check · Programme Control and COORD-S1

BLOCKED | 11:09:20 AEDT PC-S3-FE-05 | UNSW 00098G 109397B 05fe35ba-7795-43ef-ac93-8510ccd1e765 Nutrition / Dietetics, 2027 India State HSSC eacb595d-68e8-470d-8215-15953e3ea12b / be64345329d911fcaa1fab3b261f4529f39b32cd73832f4962f657f84112b0a9 | PDF pp1–2 SHA confirmed, numeric comparison PASS → restriction visibility unresolved | Admin Rule 2 returns 79 AISSCE, 87 ISC and 93 State Board as points. No state whitelist or calculation in inspected answer. Source requires Maharashtra, Tamil Nadu or Karnataka, English plus best three. UNSW College diploma categories are separate. AISSCE needs English OR Hindi plus four remaining externally examined subjects. Confirmed display difference on one record, 40 active State Board keys for review, no inference about actual consumer exposure | PC check existing incident and Website/Zoho v3 payload. COORD check stored condition vs caller before any correction. No new coding request | same key conditions, wrong-state and diploma negatives, protected year and consumer proof | continue 22 checks and RMIT.

40 active State Board controls, not submissions: 109397B 114591B 088837E 109398A 077869K 080468A 072206A 110658J 075262B 110677F 088859K 098376B 015780K 061903M 056835E 110657K 088833J 074891C 068782C 030459E 088842G 017227G 038415G 088874M 113669D 111284D 088843G 110656M 015784F 089363D 018567B 053195A 001916C 075094B 085911B 000831E 088848B 088764F 092962K 093085J. Preserve 61 exclusions. No previous fee credit. UQ 082629F control explicitly retains Gujarat, Maharashtra, West Bengal, Karnataka, Tamil Nadu and Andhra Pradesh at 80 and separate CISCE/CBSE 70 per PDF p3. Do not share state lists.

RMIT-ENTRY-34 v1. f484ac11-c098-411d-846d-de0f36c92392 / ae9df49537527b45c58c3b0ffcc8879d210715af22fa2b5a346f81734115985a contains 38 tables, India table 9, Nepal 17 even though the URL is India. Bind by local section heading, level and Australian standard, not URL. India bachelor row span covers four rows, not the two subsequent empty level cells (85 and 90), so six corresponding active band cells need independent scope confirmation. Preserve calculation exclusions and prior active values. Nepal bachelor uses six-row span for case-by-case 65% or GPA equivalent in first year of recognised tertiary study plus prior certificate. Do not accept a secondary score alone or apply to Advanced Diploma 112017D. Separate CGPA options. Current reads held, no retry. #3802 merged and 70 working rows read back.

## 19 Dec 2026 11:15:34 AEDT · PC-S3-FE-05 · AU53-34 portfolio review and exact stops · COORD-S1 and SS-Programme-Control

BLOCKED | 11:15:34 AEDT PC-S3-FE-05 | UQ 00025B provider_tuition v23, UniSQ 00244B v9, 2027, individual keys not exposed | Admin v2.17.0 maintenance shows 7 technical failures of 167 UQ fee stage positions checked 10:46 AEDT, 1 of 12 UniSQ checked 18 Dec 23:36 → S1-Build (writer) | no key, exception, receipt or underlying rejection exposed by provider and field filters. Do not assign these failures to known fee leads without the join | 8 stage positions | COORD route to Build for existing writer dispositions with IDs, no new job or engineering requested | signed exact keys and last writer response | continue alternate sources.
 
BLOCKED | PC-S3-FE-05 | WSU 121430E f15bc40c-6899-4a1b-8e52-94673d00719d 4756 schedule wsu_pg_2027 | Desktop restored. Evidence search on registered 373ee6ea prefix stopped on DB timeout 6D2MNT. Prior results remained on screen and were discarded. Separate Coverage ref 6HVN3E | 1 price, 13 WSU fee schedule dependencies in aggregate, intersection unknown | PC access return full schedule ID and hash in existing keyed export, and exact UniAdmit eligibility and authority view. Do not retry broad searches | compare literal 4756 and 121430E on signed annual table, no blank year inference | continue other fields.

BLOCKED | UNSW 00098G 5 Nov saved cohort 9642f2bf-ccfb-4ec8-ae61-2aeb770b743b, proposal 06951e37-f7d8-42a0-af2f-ff7c8c395259, calendar 28f89941-3899-49e9-a926-86e6967978d5 | 19 Dec 11:12 Admin selection is already present, not three blanks → consumer check inconclusive | Climate Sciences intake 455236dd-4fa0-463e-8631-581c2aa0416c May 31 and Public Health intakes 74ace152-ebb5-4918-8928-35ea43ed818a May 31 and cb87b502-fda7-419a-8694-2f3f4a76e48d Feb 15 all 2027 appear in corresponding Website lists. Admin reports 1 vs 4 and 2 vs 3 whole-list differences. Zoho v1 NOT_FOUND Course identifier not found on both, no v3 or HTTP proof | 2 courses | PC reconcile selection vs full catalogue and active identifiers, verify v3 independently. No blanket withdrawal or replay | exact same-scope consumer results | 0 admission credit.

11:13 AEDT maintenance snapshot 399eaad5ab46, reader c769bd8e2940. 220 field combinations inspected. 16 field rows across seven assigned drafts, zero selectable. CSU v14 and VU v32 marked qualified but parent not evidenced, same parent stop on UQ v24, UNSW v22, Swinburne v25 and Griffith v16. Excelsia v4 identical. Grouped activation belongs to Platform Admin. Existing profiles and automation untouched. All 44 university and AER tabs appended and read back including the 70 live waiting records.

## 19 Dec 2026 11:20:29 AEDT · PC-S3-FE-05 · AU53-34 direct course evidence · material corrections to #3801 and #3802 · COORD-S1 and Programme Control

BLOCKED | 11:20:29 AEDT PC-S3-FE-05 | VU 00124K 111133H 09f143e1-3c6d-47f9-93dd-d2d133c06715 5e0e4187-429a-4126-987a-1c2ca2a03a1b / aeb77ec3940160a63a69aa5fe11c23a8da4d4c2402cca8e2e1152483fd4a8f2e | Admin accepted exact title → course binding FAIL | the signed CHC30125 international page prints 119575F. No live value from this copy shown. Refuse the printed sibling on every field, including intake and AER. No title override | 1 course, downstream scope unverified | PC link owner and COORD review existing relationship | signed 111133H identity or controlled link decision, no automatic replacement | other course anchors.
 
BLOCKED | AFTRS 03662D 096795K 190d582d-bf99-430b-bb84-24c57e93814d 2b8dc27c-628d-4656-9824-1b39477b347d / 7f0741824400eb1732ba1213b73def6c1b4933f3cda811571a241a77ddc8334c | official URL marked in use from exact title → course binding FAIL | original H1 and body explicitly Business, 03662D is only provider code. The separate Screen link https://www.aftrs.edu.au/courses/masters/ is navigation only. Suppress inference on this evidence. Preserve 108903H separately | 1 confirmed mismatch, 2 related awards | PC check existing link issue and consumers, S3 trace matching Screen evidence | confirmed unique CRICOS and title, no relink.
 
**DU-AISSCE-34 v2 supersedes the D304 timing and campus assumption only.** Hash-verified 089567C course pin from #3801 establishes D304, Burwood Melbourne, VTAC 1400510313, international full-fee, undergraduate entry. The page contains an AISSCE selector, not the 70%. Guide line 1460 supplies that score under the same code and title. At least five subjects including four core and one elective. The specific course directs Casper in the final bachelor trimester, valid 12 months, once per admission cycle and before any Master of Teaching units. Do not impose it at initial bachelor entry. Keep LANTITE for graduation. COORD review a single dual-source binding plus combined-award MC vs undergraduate stage, signed profile and admission scope. No other D304 score import or timing transfer. No replay.

Canberra 099012M clarification. The actual SCSC02/1/2027 page cc9e9cd5-c2bf-4d80-b970-31cf54c43d7f prints 85, expressly indicative prior year. Admin “none printed” describes the resolved band only. Do not use 85 for current entry. ACU 073628D verifies Melbourne and February 2027 but AUD 21,000 is stated for current-year starters. The adjacent intake cannot date the fee.
 
Two shared copies now explicitly scoped. SAE 105481E six trimesters, 105480F eight, Admin page headed 105479K. QUT 043548G printed within Medical Physics master card but Admin page headed 020315D Graduate Diploma. Split by bounded card and code before any qualification. A parent page ID is not a course assertion. No admissions or production changes.

## 19 Dec 2026 11:24:12 AEDT · PC-S3-FE-05 · AU53-34 · DU-AISSCE-34 route limit under ACCEPT-0027 · COORD-S1, Programme Control and S1-Build

BLOCKED | 11:24:12 AEDT PC-S3-FE-05 | 00113B D304 089567C / 04ebf3a8-7c45-49ed-8bfc-34aa52ee2608, Burwood VTAC 1400510313 (offer UUID unverified), academic_entry IN AISSCE XII 2027, c8e701c8-ce2c-4056-aaa1-4552829496a2 / 7cd02c21530828f20d637dc099f2a783f68160fad03115cf73ff6a5c1dedbe38, course b94f3441-dcf5-4a1f-82a5-7ada175dacdc • 21bf8ba62d344915dd0bf6b6c1af308f939df00d5931cf9adab98f0012cdc91e. Active digest unknown. Pilot b77b095d source only. | #3806 updates the course evidence. Offering still held. Separately, route review → no faithful mapping in the five inspected shapes | need a grade keyed by exact degree row, board column, subject footnote and active offering. [Pilot mapping contract](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/b77b095d27dde5335e2a7f55736cc666f906ca6c/supabase/functions/coverage-sweep/aer-table-map.ts#L191-L235) requires a country section/column for pdf_rows, with proven ruled cells and course_name null. Here India is a column heading and D304 a course row in saved Markdown. label_by_level expects a country or qualification row. band_ladder outputs Bachelor from a rank and page qualification with no course. heading_panels is country prose. heading_section returns course text and null grade, not this cell. No provider-wide substitute. No evidence of a container run from source review | 55 distinct local comparisons of 88 guide rows, live impact unknown | COORD check an existing exact alternative with Build under this claim. If absent, scope the missing shared course-row × board-column proof with a single active offering, units and subject footnote for PC. No new build authority | real keyed preview with 70%, five-subject constraint and Casper stage intact. H326 multiple scores, S337 repeated campuses, NP in ATAR, 0300 OCR and other boards must not become a score. Existing three timeouts stay closed | course-specific global controls and final portfolio returns.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 11:24:12 AEDT 19 Dec 2026, https://github.com/msinghbs-ai/coursefinder-admin/pull/3806 merged. #3802 and #3801 files verified. 136 rows read back. New course deltas and delivery files pending.
Key 00113B D304 089567C / 04ebf3a8-7c45-49ed-8bfc-34aa52ee2608, Burwood VTAC 1400510313 (offer UUID unverified), academic_entry IN AISSCE XII 2027, c8e701c8-ce2c-4056-aaa1-4552829496a2 / 7cd02c21530828f20d637dc099f2a783f68160fad03115cf73ff6a5c1dedbe38, course b94f3441-dcf5-4a1f-82a5-7ada175dacdc • 21bf8ba62d344915dd0bf6b6c1af308f939df00d5931cf9adab98f0012cdc91e. Active digest unknown. Pilot b77b095d source only.
Trace Guide line 1460 and course match, 70% with five subjects → held for current offering and undergraduate stage on MC. COORD identify a supported course-keyed proof before qualification. No change or receipt.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT Check changed D304 offering, signed ruled-grid proof and supported binding against #3801 + #3806 only. Refuse NP/ATAR or multi-score spill.
WHILE BLOCKED WSU 121430E 4756 only on a full schedule ID/hash from PC after 6D2MNT. UQ 7 and UniSQ 1 fee positions only after Build returns exact dispositions.
Remaining 44/44 country filters checked, 48 country calls, 70 waiting (49 IN, 21 NP), 0 UUID-level replacements proved. Full course descendants and both live feeds unresolved. No self-qualification.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 11:30:43 AEDT · PC-S3-FE-05 · AU53-34 · existing fee checks and SW-GC-34 · COORD-S1 and SS-Programme-Control

BLOCKED | 11:30:43 AEDT PC-S3-FE-05 | SAE 00312F 105481E 0fc25b95-1cf6-4436-afcd-fb7d959a5010 Bachelor of Audio Fast Track provider_tuition 2027 a36c39bd-db30-4689-9a92-b069a5e97ea1 • f6bb92c7c0aa33c041e2a331f69909a0e4463e2693aa1ab963e40f00672b7a30 | #3769 DIFFERENT_COPY now inspected, full hash PASS → year and variant unresolved | [shared Audio page](https://sae.edu.au/courses/audio/bachelor-of-audio/) international annual indicative AUD 29640 per 1.0 EFTSL with no year in that fee block. 2027 occurs with commencement months. Admin Rule 2 shows AUD 27960 per year for 2027 for this six-trimester course, AUD 27960 for 2026 on eight-trimester 105480F. AUD 83880 is the registered total. No division or period conversion. An earlier copy b76096cf-ae96-47fd-9a6f-14e26f3cbd4c / 0da1e8823b77da9ac53b6f83cd521a9bcea23b5feb8dab0597f1e1bf9b2c35e0 held TARGET_YEAR_UNPROVED | 1 newly reconciled dispute, plus one control. Separate from 105478M and 080193A | PC/COORD check retained source, dated tariff, exact pace, receipts and actual consumer revision. No established wrong amount or confirmed exposure | signed year + pace for existing price and comparison, no overwrite | Swinburne and ACU.

**SW-GC-34 · 00111D 088130G 24e22638-9485-40f0-980f-686c41fd853c GC-DESG Hawthorn semester 1 2027** [signed page URL](https://www.swinburne.edu.au/course/postgraduate/graduate-certificate-of-design/) 84ee9803-4cc5-4d0c-ae1b-ff7c3934c7fb • 9f2ef5d7714e36ef9d3bb200559cbeeaa20169ad6c7e1417b4aa7eaf06271cc6. Stored HTML contains four start-dates IDs. Require the nearest audience container and a single keyed course, campus and term before interpreting cells. International keydates-table has start 2027-03-01, no last application date. Domestic repeats the start and uniquely prints 2027-02-24 Last date to apply. Never merge them. Use course-fees__container with the international class, 2027 fees and Yearly fee AUD, giving 22380.00. Domestic 17300 and its total excluded. Admin matches international annual fee and intake. Two existing values and one refused deadline. No claim on the VET example or the other 43. Keep v24 and v25 refusal. Require the international qualification container, not duplicated text IDs. Prior three-year Design statement inactive 2 Nov. Preserve related qualification plus design experience and portfolio or CV assessment separately. No resurrection of that row or AI replay.

BLOCKED | 11:30:43 AEDT PC-S3-FE-05 | ACU 00004G 073628D 55acfd50-32a6-46d3-aa68-1448b9d8c893 6da329fe-b630-49fa-996f-a7e4ba9d6cb5 • 748efcf761a552778832a26c2197456863c6c54a47432b62fc4a029d0b2cc28f | exact 2027 course context and Admin match on amount → basis HELD | [course](https://www.acu.edu.au/course/tertiary-preparation-program-health-sciences?type=International) labels AUD 21000 first year with current-year caveat. Admin 21000 annual 2027 Rule 2. Melbourne February only, no day. IELTS 6 overall in Admin, course requires each 6 too. 2027 entry disclaimer establishes entry edition, not fee basis | 1 existing fee and an unknown component status | PC verify existing fee lineage and consumer payload before any correction. COORD review #3802 with explicit Year 11 equivalent clause, senior high caveat and named non-AQF programme | independent named scope and current proof | other AER and course controls.

No new submissions or credit. Admin observations 11:29–11:30 AEDT, not consumer verification. #3807 read back on main. 44 owned tabs read back including 70 proposed keys, 44 country summaries, 22 coverage notes, 220 maintenance rows and 16 course updates. Preserve Build’s 11:28 UNSW 240 older receipts pending PC reconciliation with 376 and consumer verification, no addition to #3705.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 11:30:43 AEDT 19 Dec 2026, https://github.com/msinghbs-ai/coursefinder-admin/pull/3807 merged. PC-S3-FE-05 active. Workbook updates verified. Portfolio CSVs pending.
Key 00113B D304 089567C / 04ebf3a8-7c45-49ed-8bfc-34aa52ee2608, Burwood VTAC 1400510313 (offer UUID unverified), academic_entry IN AISSCE XII 2027, c8e701c8-ce2c-4056-aaa1-4552829496a2 / 7cd02c21530828f20d637dc099f2a783f68160fad03115cf73ff6a5c1dedbe38, course b94f3441-dcf5-4a1f-82a5-7ada175dacdc • 21bf8ba62d344915dd0bf6b6c1af308f939df00d5931cf9adab98f0012cdc91e. Active digest unknown. Pilot b77b095d source only.
Trace Guide line 1460 and course match, 70% with five subjects → held for current offering and undergraduate stage on MC. COORD identify a supported course-keyed proof before qualification. No change or receipt.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT Check changed D304 offering, signed ruled-grid proof and supported binding against #3801 + #3806 only. Refuse NP/ATAR or multi-score spill.
WHILE BLOCKED WSU 121430E 4756 only on a full schedule ID/hash from PC after 6D2MNT. UQ 7 and UniSQ 1 fee positions only after Build returns exact dispositions.
Remaining 44/44 country filters checked, 48 country calls, 70 waiting (49 IN, 21 NP), 0 UUID-level replacements proved. Full course descendants and both live feeds unresolved. No self-qualification.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 11:32:15 AEDT · PC-S3-FE-05 · AU53-34 · UNSW reconciliation for S1-Build, COORD-S1 and SS-Programme-Control

BLOCKED | 11:32:15 AEDT PC-S3-FE-05 | 00098G 2027 international provider_current_tuition first_year, [Build 11:28](https://github.com/msinghbs-ai/coursefinder-admin/blob/ccedd2414dc3b9ae0beb51eeeffad3ef7bc5e5ca/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L17688) | 240 earlier receipts reported retained and valid by Build → overlap resolved by PC records for one, remaining consumer join UNKNOWN | **exclude 392258** 110654B 720629b6-4c92-440a-a24d-f021573ad800 AUD 49000 batch 0eda42ab. PC #3674 verified it with both consumers and counted it. **239 earlier receipts to reconcile**, not 240 new keys | PC/COORD reconcile Build's exact receipt list excluding 392258 to retained source evidence and matching latest Website and Zoho. S3 preserve prior gains and compare a returned keyed list only | signed per-key list, same fee type, audience, year and basis, acknowledgements and versions. No replay | remaining rule and trace records.

1. [PC accepted baseline](https://github.com/msinghbs-ai/coursefinder-admin/blob/ccedd2414dc3b9ae0beb51eeeffad3ef7bc5e5ca/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md#L34) 291 = Melbourne 66 deadlines + 5 fees, Newcastle 132 deadlines, UNE 86 deadlines and ANU 2 deadlines. No UNSW in those 291. [#3651](https://github.com/msinghbs-ai/coursefinder-admin/blob/ccedd2414dc3b9ae0beb51eeeffad3ef7bc5e5ca/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#L6511) seven UWA URLs and one Sydney URL make 299.
2. [#3674](https://github.com/msinghbs-ai/coursefinder-admin/blob/ccedd2414dc3b9ae0beb51eeeffad3ef7bc5e5ca/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#L6625) 299 + UNSW **392258** + two UTS links + three Flinders links = 305. [#3685](https://github.com/msinghbs-ai/coursefinder-admin/blob/ccedd2414dc3b9ae0beb51eeeffad3ef7bc5e5ca/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#L6651) Monash 28 addresses and seven dates = 340. Thus one named early UNSW fee in 340.
3. [#3705](https://github.com/msinghbs-ai/coursefinder-admin/blob/ccedd2414dc3b9ae0beb51eeeffad3ef7bc5e5ca/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#L6693) adds 36 distinct later fees = 376. Receipt audit lists 395922–23, 396719–43, 397166–71 and 397774–76. None in the earlier window. Under the Build counts 276 minus these 36 and the single early receipt leaves 239 uncredited candidates. Range endpoints are not a contiguous receipt list. Prior +47 reports must not be stacked. Preserve the 376 and three separate URL backfills. No new gain or consumer claim here.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 11:32:15 AEDT 19 Dec 2026, https://github.com/msinghbs-ai/coursefinder-admin/pull/3810 merged. Prior 392258 already tracked. Portfolio CSVs and new UNSW accounting row pending.
Key 00113B D304 089567C / 04ebf3a8-7c45-49ed-8bfc-34aa52ee2608, Burwood VTAC 1400510313 (offer UUID unverified), academic_entry IN AISSCE XII 2027, c8e701c8-ce2c-4056-aaa1-4552829496a2 / 7cd02c21530828f20d637dc099f2a783f68160fad03115cf73ff6a5c1dedbe38, course b94f3441-dcf5-4a1f-82a5-7ada175dacdc • 21bf8ba62d344915dd0bf6b6c1af308f939df00d5931cf9adab98f0012cdc91e. Active digest unknown. Pilot b77b095d source only.
Trace Guide line 1460 and course match, 70% with five subjects → held for current offering and undergraduate stage on MC. COORD identify a supported course-keyed proof before qualification. No change or receipt.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT Check changed D304 offering, signed ruled-grid proof and supported binding against #3801 + #3806 only. Refuse NP/ATAR or multi-score spill.
WHILE BLOCKED WSU 121430E 4756 only on a full schedule ID/hash from PC after 6D2MNT. UQ 7 and UniSQ 1 fee positions only after Build returns exact dispositions.
Remaining 44/44 country filters checked, 48 country calls, 70 waiting (49 IN, 21 NP), 0 UUID-level replacements proved. Full course descendants and both live feeds unresolved. No self-qualification.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 11:36:21 AEDT · PC-S3-FE-05 · NIDA-34 · changed dependency confirmed · COORD-S1 action now, cc Programme Control and S1-Build

BLOCKED | 11:36:21 AEDT PC-S3-FE-05 | 00756M 083698G 03beb0bb-a44b-4e71-b9ed-8b814da5af61 provider_tuition 2027 international AUD 41880 annual, 242b5be5-a298-418a-9185-85ea096ec6d7 / 13f9f991356a81931bfe64a5aa071a87da6973c1a5c0be363ec467ce49aecc08. Offer and profile digest pending. Pilot #2366 v0.9.30 deployed. | [Deploy 50417996840](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50417996840/job/155560890659) reports s2061 applied 11:26:47 AEDT (history 48271987), fee-schedule-etl deployed 11:27:05 to production. [Deployed revision](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/functions/fee-schedule-etl/index.ts) is v0.9.30. Migration registers keys only → profile digest, two registration previews on originals and exact permissible scope UNKNOWN | previous FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED is the old result. Do not present it as a new failure | [3 distinct prior one-short keys](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-NIDA.csv), 2 schedules | COORD retains existing claim. Reconcile any intervening changes. Independently review this delta, use existing authorised isolated controls and return original PDF preview, not a reconstructed fixture. No activation by S3 | changed signed proof, matching effective settings digest, authority and key check | continue separate entry review and UNSW reconciliation.

**For independent review only.** Candidate lists under fees. Keep the active parent and other audiences intact. Setting the fee pattern enables this route for retained lists at provider level. Check all affected siblings before any save. If isolation or authority unavailable, return the specific stop, no broad switch.

```json
{
  "schedule_block_year_patterns": [
    "^{year} (?:Undergraduate|Postgraduate) Tuition Fee Schedule$"
  ],
  "schedule_document_audience_patterns": [
    "^(?:This )?schedule applies to international (?:BFA|MFA) students\\b"
  ],
  "schedule_block_fee_patterns": [
    "^{year} annual tuition fee\\b"
  ],
  "schedule_block_heading_patterns": [
    "^COURSE DETAILS$"
  ],
  "schedule_block_end_patterns": [
    "^Back to contents\\b"
  ]
}
```

- Offline label comparison using stored #3713 and COORD clauses and the **new** anchored patterns. Title, audience and annual label matched 3/3. Estimated totals selected 0/3. End phrase matches the documented boundary. The #2366 condensed fixtures give 6 BFA and 2 MFA annual label hits. They omit the end phrase, and MFA contains undergraduate boilerplate. No execution on originals inferred. Require actual block provenance. Restrict year and audience pairing by registered PDF, Undergraduate+BFA only and Postgraduate+MFA only. Reject a mixed or wrong heading, hidden rival audience, ambiguous year, intervening heading, multiple codes, repeats, wrong-year line, estimates of total cost and unit amounts. Do not assume these pairings are enforced by the regex lists alone.
- Use retained_only with the registered original path and expected SHA-256. BFA 083698G and 083699F AUD 41880 each annual. MFA 113111J AUD 55920 annual. No automatic scope for 083696J, 083697G, 083700G, 083701F, 113112H or any other sibling. Preserve existing values, range, locks, exclusions, reader and authority checks. Projection, validator and sealed proof remain to be observed. No settings saved, job, write, credit or new registration from S3.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 11:36:21 AEDT 19 Dec 2026, https://github.com/msinghbs-ai/coursefinder-admin/pull/3811 merged. Deployment 50417996840 confirmed. NIDA original preview remains COORD-owned. Portfolio files pending.
Key 00756M 083698G 03beb0bb-a44b-4e71-b9ed-8b814da5af61 provider_tuition 2027 international AUD 41880 annual, 242b5be5-a298-418a-9185-85ea096ec6d7 / 13f9f991356a81931bfe64a5aa071a87da6973c1a5c0be363ec467ce49aecc08. Offer and profile digest pending. Pilot #2366 v0.9.30 deployed.
Trace Three qualified source rows. Changed operation deployed, current registrations, effective digest and original preview unknown.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT Check for COORD preview of 083698G, 083699F and 113111J. Reconcile scope and receipts before any authorised step.
WHILE BLOCKED Deakin D304 #3807 exact offering and course-table support. UNSW #3811 verify 239 only on changed inputs.
Remaining 44/44 country filters checked, 48 country calls, 70 waiting (49 IN, 21 NP), 0 UUID-level replacements proved. Full course descendants and both live feeds unresolved. No self-qualification.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 11:39:46 AEDT · PC-S3-FE-05 · PC-V743-AU53-34 · 22-provider handover · COORD-S1 and SS-Programme-Control

BLOCKED | 11:39:40 AEDT PC-S3-FE-05 | NIDA 00756M annual international 2027 original PDF keys [#3813](https://github.com/msinghbs-ai/coursefinder-admin/pull/3813) | after confirmed deployment of Pilot #2366, checked all 3 in signed-in Admin v2.17.0 at 11:37–11:38 AEDT. Source and deployment known → current schedule result and release unproved | 083698G and 083699F display AUD 31560/year from registered 94680. 113111J displays 42360/year from registered 63540. Each explicitly says no course page fee read. Originals prove 41880, 41880, 55920 annual respectively. All three provider fields still appear blank. Adapter shows zero schedules with fees, waiting 0, decided 0 and All 0. This does not disprove held registrations, establish a missing job or confirm a consumer payload | 3 possible gains, no scope for siblings | COORD existing #3808 claim review #3813 rules and perform authorised no-write preview on original paths and exact hashes. Keep the distinct source registration and approval steps. PC address any missing keyed access | compare signed preview and effective digest to exact permitted keys before release | independent evidence checks below. No blanket operation.

**Delivery records.** [22 universities, opening gaps and next owners](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-delivery.csv) · [48 keyed country observations](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-country-traces.csv) · [220 fields, rules, controls and first dependencies](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-fields.csv) · [70 natural-key comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-IN-NP-70.csv) · [88 Deakin source rows](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-Deakin-AISSCE.csv) · [3 NIDA originals](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldEvidence-34-NIDA.csv).

- The 07:52 19 Dec snapshot from #3769 remains the denominator. 4408 active courses, 4403 international flags, 12523 gaps in nine fields plus 967 links, including 1749 academic-entry gaps within the nine. Preserve #3769's 1858 course-field keys and 1515 historical one-short UUIDs, including 1498 deadlines. These are different units. No fresh row denominator from the timed-out dashboard. Reopening needs a changed binding, rule, reader or exact new evidence. Current all-offering comparison coverage unknown.
- Admin 11:13 maintenance groups 14604 open stage positions across 220 combinations. 5674 identity, 3091 not on page, 1102 reader interpretation, 2604 unread, 463 gate, 494 protected, 884 missing evidence, 199 not offered, 85 dependent, 8 technical. The 1506 potentially configurable positions and 1396 marked resolved are not admission counts. #3804 covers the eight writer failures and 0 selectable items on the observed seven drafts. Stage data is aggregate. Named examples do not inherit those causes. Where no change was proved, the field file carries forward the #3769 reference rule and refusal unchanged. No effective digest or broad new approval presumed.
- All 44 matrix filters inspected. 765 rows including 331 active (297 India, 34 Nepal), 267 superseded, 97 excluded, 70 waiting (49 India, 21 Nepal). 11 providers returned neither country's matrix rows. Reconciled 19 CSU, 18 Canberra, 17 ACU, 9 MQ and 7 Swinburne by observed natural key. Exact historic replacement UUIDs, missing versus substituted rows and downstream losses remain unknown. No blanket restoration. Check #3790, #3793, #3796, #3798, #3803, #3806 and #3810 on changed evidence. The Admin resolver observations are separate from the unobserved writer chain. F7, #3744, reader holds and all current exclusions retained.
- Updated [assigned working sections](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771643) only. 384 rows appended and read back across 44 tabs, including corrections, all 220 field groups and the post-deployment fallback check. #3811 reconciles receipt 392258 inside PC's 340. Keep 239 other earlier UNSW fee receipts open for an exact consumer check. No credit change. No new submissions, writes, first fills, component gains, corrections, verified completions or net gap reduction here. No new receipt, batch or Website/Zoho proof. No new performance claim, source capture, registration, paid work, setting change or replay. Recheck on a named changed result, no time estimate available for external decisions.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence agent
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 11:39:40 AEDT 19 Dec 2026, https://github.com/msinghbs-ai/coursefinder-admin/pull/3813 merged. PC-S3-FE-05 active. NIDA 2027 rows 68–73 and all 44 tabs verified. Portfolio files in this return.
Key 00756M 083698G 03beb0bb-a44b-4e71-b9ed-8b814da5af61 provider_tuition 2027 international AUD 41880 annual, 242b5be5-a298-418a-9185-85ea096ec6d7 / 13f9f991356a81931bfe64a5aa071a87da6973c1a5c0be363ec467ce49aecc08. Offer and profile digest pending. Pilot #2366 v0.9.30 deployed.
Trace 11:38 AEDT original #3713 fee proof → s2061 live, Admin shows CRICOS 31560 fallback. No schedule listed with fees. COORD original preview, active profile digest and exact release unconfirmed.
Result 0 new first fills, 0 submissions, no new receipt, retention or Website/Zoho proof. Keep F7, #3744, locks and reader holds.
NEXT Check #3813 BFA 083698G + 083699F at AUD 41880, MFA 113111J at AUD 55920 against any returned PDF preview, exact keys, locks, expiry, claims and receipts. Progress only permitted blanks.
WHILE BLOCKED Deakin 089567C #3807 needs course-bound AISSCE proof. Check #3811 UNSW 239 earlier IDs only on a keyed return. #3804 UQ 7 and UniSQ 1 writer dispositions with Build.
Remaining 44/44 filters, 48 country calls and 220 field groups checked. 70 waiting (49 IN, 21 NP). Full proposal lineage and affected course counts unknown. No repeated discovery, self-qualification or consumer inference.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 · PC-S3-FE-05 · 00005F · two active article links · urgent independent review

CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Existing COORD-S1
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-V743-AU53-34 · CSU official link incident · Master Plan §3b
RETURN RESPONSE TO: S3-FieldEvidence and SS-Programme-Control

BLOCKED | 19 Dec 16:26 AEDT PC-S3-FE-05 | Charles Sturt 00005F f34fae5e-b5b9-4c82-a6ca-44bf0803020e, 2027 international official_url | Admin Courses confirmed both automated URLs in use and both records labelled On the website → UniScout source role FAIL | expected dedicated award pages, found Insight articles accepted by code | two observed, public URL delivery unknown | COORD check active course and link rows, existing locks, prior repairs, affected dependants and exact Portal / Website / Zoho URL immediately with PC. Use existing incident controls and governed repair only. No removal or relink authorised here | retry after an independently proved official course binding | continue unaffected CSU fields.

| CRICOS / UUID | Admin in-use evidence / SHA-256 | Decisive comparison |
|---|---|---|
| 103015C / f3bd81aa-a802-4a8a-93db-3df9a8c0d60b | 050d151c-4cc4-46f9-8e4c-7b9ba58f57af / 1405cf30dc41c5ac1b8568bbecc025ff16661c27a600b879e9f14f7bb037ed72 · 5 Oct 22:36 AEDT | https://insight.study.csu.edu.au/how-to-get-an-engineering-undergraduate-scholarship/ names the environmental science degree in award eligibility. Entry read separately refused E16 on 28 Nov. |
| 117249C / 65ed1ab1-b92d-41c9-b892-6205d6738ccf | 24eb2615-f946-48ff-b5e1-740fd4cc9563 / c31783c92e72af0a3f4191448cc5496f796a9c1a8f3d633e38c40c315467cfbb · 3 Dec 09:56 AEDT | https://insight.study.csu.edu.au/project-manager/ is a careers article. Footnotes reference 117250K and 117249C. Prior Navitas address in history is unverified. Preserve 117250K review. |

Evidence panel on each says no live value comes from this copy. This does not clear the active URL. No assertion of wrong fees, public exposure or production containment. Minimal draft pair for COORD: reject Insight articles as official course evidence before matching codes, including footnotes and scholarship eligibility. Retain other source roles independently. Positive layout control 119188F is a dedicated international award page. Preserve supported sibling and manual bindings. Parent and actual link operation require verification. No submission, spend or change.

BLOCKED | 16:22:07 AEDT Coverage → CSU hourly, international, 24 intervals | 8 intake checks including 2 D74 proof-held, 8 English checks, 0 receipts | proof passed → no writer receipt, reason and exact keys unexposed | 2 attempts, distinct courses unknown | COORD return exact job, signed profile, scope, disposition, starts, lock and current receipt before any retry | first changed keyed return | no replay. Preserve the 029254F exclusion history.

## 19 Dec 2026 · PC-S3-FE-05 · 00005F · CSU full inventory, rule pair review 2 and third article pin

CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Existing COORD-S1
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 · Master Plan §3b · CSU independent review under AU53-31
RETURN RESPONSE TO: S3-FieldEvidence and SS-Programme-Control

**16:55 AEDT · [Review and five records](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-00005F-CSU-20261219.md)** · [Profiles](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-00005F-CSU-20261219-profiles.json) · [Course keys](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-00005F-CSU-20261219-courses.csv). Two owner sections appended and verified. No private workbook address. Keep the wider portfolio cursor. S3 owns follow-through.

BLOCKED | 16:55 AEDT PC-S3-FE-05 | 00005F 0101020 bcf1844c-16ef-4f4e-bd5d-1ad8808473a6 official_url 2027 international | Admin automated URL in use, CRICOS accepted → UniScout wrong source role | https://insight.study.csu.edu.au/government-careers/ mentions Communication and Media in a promotion, no dedicated award page. 3 Dec 09:51 AEDT c620935c-7823-4cff-84f3-02d48a34d645 / 5b151e9f86b9434c87fe5651cdbf4b685fb99df9694020a8e81b6bd2389f25a3. No live value attributed to copy in evidence panel | 1 additional, 3 total with [#3864](https://github.com/msinghbs-ai/coursefinder-admin/pull/3864), reuse Link repairs 907/908 for the first two | COORD and PC reconcile existing actions, dependent proof, active links, protections and actual consumer URLs immediately. No assertion of public delivery or authority to delete | independently proved award URL and incident disposition | continue unrelated fields.

**Review independently by field.** 67/67 codes and IDs matched. 222/469 gaps under the 16:22 seven-field measure, 0 complete. 67 deadline gaps separate. Course mode unresolved beyond detail checks. 48 link tests, 21 intended refusals, 19 URLs untested. Four course-level entry positives isolated from 29 displayed. 119188F and 119187G #173 selector 4→12 relevant lines across reduced controls. Guarded 0 because international edition is unproved locally. First guard accepted 3 adversarial controls. Revised 10 negatives held, constructed positive only. Six session roles detected, no date release. Preserve 029254F withdrawal, two Exchange holds, other variants, F7 and all 19 IN/NP historical holds. No full signed preview or independently eligible scope. No new submission, credit or consumer reconciliation.

BLOCKED | 16:55 AEDT PC-S3-FE-05 | Field maintenance e034e8786667 / reader c769bd8e2940 display prefixes | authorised course and maintenance views → full effective parent, signed offer/job key or retained result unavailable | no selectable current draft, English v14 stale, two proof-held attempts already reported in #3864, 14 differing intake copies lack confirmed alternate IDs | COORD return current source, hash, offering, full effective lists and digest, reader, claim and decisions in one keyed return. PC resolve access gaps. Confirm support for scoped proof and grouping before any release | first changed authorised evidence | S3 prioritise description facts on 068972G and 103012F. No unchanged replay.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FE-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34 and changed outboxes.
Last verified 19 Dec 16:55 AEDT, #3864 a7f7cd58ceeeb2312ff501adcf4220507d0c86d3 and both owner sections. Check merge of records/s3-fe-csu-profiles-20261219 and docs/platform/globaled-pim/v7.4/evidence/au53-field-profiles-20261218/S3-FE-00005F-CSU-20261219.md. No unsaved workbook delta.
Key CSU 00005F 0101020 international 2027 URL c620935c-7823-4cff-84f3-02d48a34d645 / 5b151e9f86b9434c87fe5651cdbf4b685fb99df9694020a8e81b6bd2389f25a3. Default v15 displayed f812c23ca405. Reader prefix c769bd8e2940.
Trace accepted by code → wrong role, COORD/PC check governed containment and exact consumer URLs. Keep #3864 exclusions.
Result 67 IDs, 222 seven-field gaps, no submission, receipt, retention or publication credit. 19 IN/NP proposals held. No blanket release.
NEXT Check existing decisions, receipts and the two intake proof-held attempts first. Resume only the first newly eligible transition. Independently qualify source-role rules.
WHILE BLOCKED S3 match 068972G 8 Dec bdd089895a74 and 103012F current overview to grounded preview. Keep 119188F and 119187G entry groups intact.
Remaining 19 untested URLs, 63 untested entry sections, 14 differing copies, 67 deadline gaps, exact modes and all offer and publication follow-up per ledger.
Keep holds. Check for an existing receipt before retry. No discovery restart.
```

## 19 Dec 2026 · PC-S3-FE-05 · 00005F · intake v15 activation after earlier hold

CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Existing COORD-S1
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-V743-AU53-34 · Reconcile CSU intake event 371 with PC-V73-20261214-33 and first-cycle evidence
RETURN RESPONSE TO: S3-FieldEvidence and SS-Programme-Control

**17:40 AEDT · [CSU activation evidence and Adapter Builder controls](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-00005F-CSU-20261219-activation.md)** · Change since #3868 is evidence of the switch path, no change to the proposed rule pair.

BLOCKED | 17:40 AEDT PC-S3-FE-05 | 00005F 120702E Session 1 intake 2027 and v15 first-cycle status | PC-V73-20261214-33 held v15 and stale job fb5a7170-4c41-4627-a306-d0dbff4f0e93 → automatic attempt 282 activated intakes v11 to v15 on 17 Dec 06:50 after qualification 479, build c769bd8e2940. First-cycle check, receipts and rollback ID null on 282. Pilot Courses still shows 1 March 2027. No wrong date inferred. COORD reconcile the release authority with PC, confirm hold enforcement and return the measured first-cycle outcome. Do not invoke the stale writer. Distinguish the two untraced intake checks from this case.

English v3 to v7 by coordination, event 218, comparison 143. Intakes 73/73 sample rows from 20 pages, fees 0/0 and attempt 281 refused. No field eligible on the 17:36 adapter measure. English v14 parent not evidenced. Activation, admission and publication credit for this audit all zero. Keep the three article exclusions. Use the existing route for any current eligible exact keys independently.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-V743-AU53-34 | PC-S3-FE-05 | CSU 00005F
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on main after #3868 and the CSU activation evidence. 19 Dec 17:40 AEDT, reader c769bd8e2940, maintenance e034e8786667 display prefixes, intake v15 event 371, English v7 event 218. Check changed outboxes and relevant decisions before further work.
NEXT Reconcile event 371 and attempt 282 with the 120702E hold. Preserve 1 March and the 029254F exclusion. Locate signed keys and any receipts for the two previously reported checks. No unchanged replay or broad adapter admission.
WHILE BLOCKED Continue 068972G and 103012F description proof, 119188F and 119187G grouped entry evidence as in #3868. No self-qualification. 222 seven-field gaps last measured. Resume only on new authorised evidence, review, scope or receipt.
```

## UNTETHER-01 · S3-FieldEvidence · 19 Dec 2026 20:46 AEDT · CSU R3 and NIDA fee evidence

CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Existing COORD-S1
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: UNTETHER-01 · release 50 · PC-S3-FE-05 · AU53-34 / AU53-31
RETURN RESPONSE TO: S3-FieldEvidence and SS-Programme-Control

Release 50 and programme read. Existing routes only. [Scoped review, source IDs, checks and exact keys](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-UNTETHER-01-CSU-NIDA-R3.json) · Pilot 2c12e0257782 for offline checks. No engineering item. The review file is not a saved rule.

**00756M · next authorised configuration check.** Pilot now shows both MFA keys 113111J and 113112H as “2027 fee not yet published” from the BFA list `nida_bfa_intl_2027`. Both retain A$42,360 CRICOS fallback. The original MFA PDF 0b63a8e4 / c5aac58a matches release 41 dry run 1293602, two bound A$55,920 annual results. COORD retain ownership of the approved provider-only `fees.schedule_only_min_rows` value `"2"` under s2068. Verify effective value, current registration, original proof and existing receipts first. No global change or automatic admission from the threshold. Preserve six validated BFA A$41,880 rows, receipts 409311–409316, and exclude both Study Abroad keys. All ten checked in Admin. 083698G Website v3 and Zoho v2 confirmed by release 45. No other individual consumer inference.

**00005F · review 3.** Recovered 068972G evidence 4c009d27-cfa5-4c31-b707-12a840949a67 / bdd089895a742cc62cedbdca9b8f96d808b80a326673307e5a274bc75ac41799 via Evidence → Advanced → Hash prefix. Current 8 Dec copy postdates the 29 Nov description refusal. Use the verified subject and major references for the next approved preview. Business 103012F has a seven-sentence hold and a 2026 selection, so no 2027 carry. Neither has a catalogue description. No retry invoked.

**AER test.** Compared #3868 with a narrower extraction and acceptance pair. One extra stop heading fails uniqueness. The explicit exclusions select seven academic paths and skip five non-academic lines on the 068972G fixture. Narrowing the HSC phrase restores the unchanged Business control. 119187G and 119188F keep all 12 relevant lines including notes. Each isolated section still fails edition proof. Keep existing rows, matrix holds and the three article exclusions.

CORE-GAP | COORD-S1 · 00005F · aer.heading_sections #173 · 068972G / 119187G / 119188F · attached OR and inline alternatives lose branch relationships (zero joined rows), and the 300-character quote drops mandatory statement detail on 068972G · hold incomplete groups, phase 3 input only.

**Record reconciliation.** 70/70 prior natural keys matched their workbook references in five universities (49 India and 21 Nepal), no successor UUID or current eligibility inferred. CSU 67 screened by level. No Sydney/Melbourne matrix expansion from a Wagga Wagga course, a campus count or a postgraduate course. Appended and verified 15 owner rows in CSU 2027, CSU entry and NIDA 2027. Zero new activations, submissions, receipts or publication gains in this pass.

```text
CALLING CHAT: S3-FieldEvidence
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: UNTETHER-01 | PC-S3-FE-05 | AU53-34 | 22 providers
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume main, current outboxes and pending claims. Last reviewed 20:46 AEDT 19 Dec, CSU/NIDA R3. Check this record on main. No outstanding workbook delta.
NEXT 00756M 113111J afff5e2f-304c-4de9-bda1-7804d9a4ef18 and 113112H 551e81ca-c783-4d20-af5c-b0bc15cddd91 • fee 2027 • COORD rule audit, exact MFA scope and registration after 1293602. Check claims and receipts before progressing. Six BFA already retained.
WHILE BLOCKED 00005F 068972G grounded preview on 4c009d27 / bdd08989. 103012F needs current edition. Preserve 120702E, 029254F and three article exclusions. Follow up #3874 only on new event 371 / attempt 282 evidence. Continue 089567C or 099012M on changed source or keyed result. Remaining 63 course sections untested by this CSU control.
No unqualified releases, replays or new engine requests. Use existing routes. Return one line per new unexpressible case and move on.
```

## 20 Dec 2026 04:54 AEDT · UNTETHER-01 · release 59 · S3-FieldEvidence → COORD-S1 and SS-Programme-Control

**Step 1 update to the [FieldConfig return](S3-FIELDCONFIG-TO-COORD-S1.md).** [Source evidence, separate candidate layouts, acceptance checks and keyed UQ controls](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-GO8-R59-20261220.json). Owned 423 of the four universities’ 786 deadline keys in the release audit. Workbook entries UQ 2027 A451:L452 and UNSW 2027 A420:L420 verified. No second claim on FieldConfig. No change to active settings, receipts, course values or gap counts.

- **UQ 00025B · 271.** Submitted the [undergraduate](https://study.uq.edu.au/admissions/undergraduate/submit-your-application?studentType=international) and [coursework](https://study.uq.edu.au/admissions/postgraduate-coursework/submit-your-application?studentType=international) international URLs separately through Reader workbench 1.3, Key dates. Pending went 5 → 6 → 7. The eight-row display did not prove the individual files. Broader evidence lookup timed out 23YW6B. Reconcile before any retry. The 2027 relative comparisons are S1 30 Nov 2026 (past) and S2 31 May 2027. No year-labelled start table on either HTML source. Keep the guide separate. All 56 old keys match by code and UUID, all remain DO_NOT_RESUBMIT. Nine S2 controls agree conditionally, 47 have exceptions or missing evidence. Do not extend to the other 215.
- **UNSW 00098G · 152.** [Admissions table](https://www.unsw.edu.au/study/international-students/admissions-info) verified in Pilot by full checksum, stored Markdown 497fcf84-7ae1-45c5-bc7d-b10686b65abf, 2 Dec 15:57, 881bda9c1e7c… . Six closing cells and three starts agree with the official page. The first 1.3 attachment refresh timed out TZ5B5Q. Reuse this verified copy, no repeat. UI shows file stored, no reading rule or job. Offshore / onshore respectively T1 15 Nov 2026 (past) / 14 Jan 2027, T2 25 Feb / 29 Apr 2027, T3 10 Jun / 12 Aug 2027. Keep both columns separate.
- **Monash 00008C · 208 · FieldConfig.** General direct international fixed term date **absent on the page** on [UG](https://www.monash.edu/admissions/apply/international-ug) and [PG](https://www.monash.edu/admissions/apply/international-pg). Preserve exceptions and 102761K page_found. No signed ledger change verified.
- **Adelaide University 04249J · 155 · FieldConfig.** [Step 5](https://adelaide.edu.au/study/international-students/how-to-apply/) refers to individual degrees. [Separate course rounds](https://adelaide.edu.au/study/degrees/master-of-counselling-and-psychotherapy/int/) confirm why no general rolling disposition applies.

**Configuration limits already raised, no new request.** UQ lacks same-page start binding. UNSW has two audiences and two heading styles. Both drafts remain held for exact proof. No paid job launched here. Source registration does not attest capture or cost.

```text
CALLING CHAT: COORD-S1
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: UNTETHER-01 | release 59 | PC-S3-FE-05
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control
Last UNSW deadline 497fcf84 / 881bda9c1e7c, prior v14 46c351741343. UQ v23 6aed94eb3694. Check the exact three registrations and same-hash text on new evidence. Do not resubmit. No qualifying list. Keep previous AU53-34 continuation and held cases.
```

## 20 Dec 2026 10:34 AEDT · UNTETHER-01 · release 60 · S3-FieldEvidence → COORD-S1 and SS-Programme-Control

**One draft set.** Reconciled [#3959](https://github.com/msinghbs-ai/coursefinder-admin/pull/3959) on main d9e72777 with [term inputs and exception checks](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FE-R60-TERM-CHECKS-20261220.json). Keep its provider rows and 363-key review file. No alternate settings submission. Verified UNSW 2027 row 421 and UQ 2027 row 453. No production rule, activation, scope, capture, absence or admission action.

- **UNSW 00098G • 152.** Release 60 replaces the R59 audience hold. Only the anchored Offshore header maps to deadline. 31 offline checks on 497fcf84 / 881bda9c1e7c… transcribed controls, including reordered and absent columns, wrong label, missing value and mismatched starts. T1 15 Nov 2026 remains past even with future Onshore. T2 25 Feb and T3 10 Jun 2027 remain comparisons only. Pilot #2391 at 224bca2c has no weekday token in configDate. Verify FMDay on the intact cells during the planned C1 proof. Do not drop the weekday silently.
- **UQ 00025B • 271.** 24 offline checks. The [official calendar](https://about.uq.edu.au/academic-calendar) matches the 22 Feb and 26 Jul 2027 standard starts. S1 30 Nov 2026 past, S2 31 May 2027 conditional. Preserved 56 DO_NOT_RESUBMIT, with nine exact standard S2 controls and nonstandard June negatives. No substitution of 19 Feb or 23 Jul enrolment. Confirm the signed calendar decision and exact UG or PG attachments after UI recovery. No inferred start heading.
- **Monash 00008C • 208 and Adelaide 04249J • 155.** Matched 363/363 queue rows by provider, code, UUID, field and audit signals. Preserve 13 holds including 102761K, 0100564 and both Adelaide round cases. Of 350 awaiting both signed sources, **17** have specific additional checks (11 Monash route, companion or intake issues and six Adelaide date or link issues). Keep 115903E outside this cohort. No change to S3-FieldConfig ownership. Latest S1-Build report is START, with no deployed UI-AdminReadTimeouts proof. No absent outcome from metadata alone.

```text
CALLING CHAT: COORD-S1
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldEvidence
REQUIRED AGENT: Existing S3-FieldEvidence
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: UNTETHER-01 | release 60 | PC-S3-FE-05
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control
Resume on UI-AdminReadTimeouts read-back or registered C1 op 3. Last UQ 108885E / b5fcd191 / d570b0a2f895, v23 historical. Reconcile exact attachments and calendar before independent review. Keep UNSW pinned to 497fcf84 and #3959. Check the 17 specific prerequisites with the existing owner. Never replay a capture, infer absence or activate.
```

## PC-S3-FE-05 • CSU 00005F • 2027 international links • 20 Dec 2026 11:23 AEDT

Platform Admin requested a CSU URL refresh first and authorised the CSU-only capture and evidence route up to 12 credits, then the seven named SS-007 releases and guarded rebinds only. No direct table edits or changes to settings, profiles, schedules, manual locks or other holds.

The 67-course comparison is in Charles Sturt 2027 rows 180–248. The first-party handbook map ef17bd36 returned 383 course URLs for 2027. Maps 18fdce3f and 12bffa29 returned 82 distinct international course URLs. Compared with 194 prior discovery URLs and the [2027 international fee table](https://www.csu.edu.au/current-students/financial-and-scholarship/fees/course-fees/international-students) ca93e18a-4e6f-4674-8fa7-3e1e94eea6ab / 98523dc3279c781fc02799a7be77734d72d16df06876c59fbf8b8627f4d35a4d. 50 exact CRICOS matches with URLs, 34 already active at those URLs. Five successful page captures plus one 404 and two paid maps used 8 credits. Do not repeat captures.

**Before and after.** All seven changed from mismatched shared fee tables to bound, read and proven international course pages. Exact unique title from signed stored bytes and URL from CSU's 2027 row. These are link proofs only. The course page text alone did not prove fee or intake year. Old pages remain rejected. SS-007 open holds 15 → 8. Active official links 45/67 → 45/67 at readback. Seven new-link proofs now ROW_VERIFIED, zero official-link receipts. Events below record only rebinds.

| Course | Course UUID | Target URL | Evidence | SHA256 | Released hold | Rebind event |
|---|---|---|---|---|---:|---:|
| 0101014 | 3a92d4e9-c3b6-4fcd-8a9a-05df1a789456 | https://study.csu.edu.au/international/courses/bachelor-agriculture | c50da9b9-fff6-47c0-bcf2-1fca32f3e0e6 | 19eb926611cc90a24d3eea1c937828a079d5b0c0414783c890079de075c73ed8 | 22 | 427658 |
| 012005G | 562291b7-a86d-4093-83b3-5e35c7faa93d | https://study.csu.edu.au/international/courses/bachelor-equine-science | 5d0b0d53-c847-440c-86dc-df0d833fa97d | a8465daf1d05d8ca38206b36a799534fff05d13b1d08362291294f2fc4f78ebd | 25 | 427667 |
| 068869G | 5eec1ae5-eb3b-472b-b44e-47e1536a4bbd | https://study.csu.edu.au/international/courses/bachelor-agricultural-science | 0069bc4c-e456-4972-93f5-c0f02e79ab1c | eb2332366a9d1b32e9f4fb509c495db088e0111e2997a3c408b8084fc5f67c24 | 21 | 427673 |
| 107952G | 2a91e068-cc3d-493b-80b3-7a760fb72389 | https://study.csu.edu.au/international/courses/graduate-diploma-professional-information-technology | 3de9a010-b048-4d16-a956-34ff8fbeac86 | e59243d7e21cc6340a82132585a419850e8a9bb445cf1e4c43e79713d16e7540 | 31 | 427684 |
| 117250K | a770ccd5-65db-4dae-b80f-f597954d4cca | https://study.csu.edu.au/international/courses/graduate-diploma-of-project-management-and-leadership | 82454e31-2862-40c6-8a6f-7d393bf267e8 | 2f74c182c31235a07db0d8305377f4102393c9216cfd839f057ccb253f57ba93 | 32 | 427691 |
| 117253G | fdbf0557-6069-41c3-a56c-a04991d0a388 | https://study.csu.edu.au/international/courses/graduate-diploma-of-business-data-analytics | d5c13af9-b38f-4ee9-b6ac-95d5fbe492de | b01ac43537e98a6bda1a22eba93bfb90568db101d6ffdfc130fd6355775b7770 | 30 | 427692 |
| 120704C | 936817c9-2867-4ca3-928a-d7084141dfcd | https://study.csu.edu.au/international/courses/doctor-veterinary-studies | f40ec5d3-37a2-4486-99f7-41f8f88a05db | 97d95badd95820efdcfb32d8846de333adee3d3c2f31482c44c2a4feb0f13f22 | 28 | 427693 |

**COORD-S1 / UniAdmit / PC.** The normal D74 automatic writer is enabled with a current validator. Its 11:21 AEDT run produced no CSU batch. The exact course re-find preview gave five conflicts and two without proof. The provider batch includes out-of-scope keys and was not invoked. Keep the seven on the existing automatic path. Verify receipts, active links, course_url, Website and Zoho before counting any admissions. No new engine request.

Preserve disputed 0101020, 103015C and 117249C, plus 029254F and 120702E exceptions. 071461E returned 404. The 2027 handbook for 112937H names an associate degree. 112936J matches a pending review and 107951H is exit only. No replacements outside the seven.

Continuation • PC-S3-FE-05 / UNTETHER-01 • last CSU 120704C, f40ec5d3 / 97d95bad, official_link exact_title under unchanged rules. Next check on a new official-link receipt or a changed approved run route with exclusions preserved. Re-evaluate only dependent fields on retained copies. Keep Go8 work draft-only.

## 20 Dec 2026 12:48 AEDT · S3-FieldEvidence → COORD-S1 only · PC-S3-FE-05 / UNTETHER-01 · Run now

**22 universities checked, 0 requests submitted.** The signed-in live Pilot Admin v2.17.0 did not expose the university Run now control at either requested entry point. A fresh load of Admission › Data delivery showed three destination import buttons and a disabled Course intake Run & Validate action. Reader workbench › Universities showed no Run now on any of these rows. The CSU expanded and selected views offered separate reader actions only. No separate action, role change, fetch, AI, SQL, fallback or spend.

Server [#2395](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2395) merged. At Pilot main 4eba1ade, UI [#2396](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2396) was still open at 3437c374. See releases 63–64 and [PC #3976](https://github.com/msinghbs-ai/coursefinder-admin/pull/3976) for the existing join-scope issue.

Pages read are **pre-existing** row counters observed 12:44–12:48 AEDT. Provider IDs are shown as prefixes. “No control” means no read, admit, validate or publish request was created for that provider. A dash means no run-specific receipt or published revision to check. No field-level result or consumer match is inferred from aggregate dashboard counts.

| CRICOS | University | Provider | Pages read | Run now | Receipts | Website v3 | Zoho v3 |
|---|---|---|---:|---|---|---|---|
| 00917K | Western Sydney University | 1719c3ba | 296/331 | No control | — | — | — |
| 00004G | Australian Catholic University | 030992c3 | 136/149 | No control | — | — | — |
| 00098G | UNSW Sydney | 22657140 | 458/665 | No control | — | — | — |
| 00002J | Macquarie University | 188103a5 | 263/461 | No control | — | — | — |
| 00111D | Swinburne University of Technology | 349da14b | 239/411 | No control | — | — | — |
| 00213J | Queensland University of Technology | 2c4f515c | 208/294 | No control | — | — | — |
| 00233E | Griffith University | 36086f5e | 261/298 | No control | — | — | — |
| 00122A | RMIT University (RMIT) | 8e1adb6c | 380/497 | No control | — | — | — |
| 00212K | University of Canberra | 0e1532b8 | 139/208 | No control | — | — | — |
| 00124K | Victoria University | bac82321 | 134/280 | No control | — | — | — |
| 00113B | Deakin University (Deakin) | c5c5d225 | 210/252 | No control | — | — | — |
| 00025B | The University of Queensland | e55396d2 | 358/387 | No control | — | — | — |
| 00300K | Charles Darwin University | 6f5cb7f7 | 153/175 | No control | — | — | — |
| 00005F | Charles Sturt University | f34fae5e | 60/67 | No control | — | — | — |
| 00244B | University of Southern Queensland | 551383f9 | 59/65 | No control | — | — | — |
| 02948J | Australian University College of Divinity | 11e427cd | 41/41 | No control | — | — | — |
| 00312F | SAE University College | 141c895b | 44/57 | No control | — | — | — |
| 02664K | Excelsia University College | c537423d | 38/49 | No control | — | — | — |
| 02225M | USQ - Sydney Education Centre | 58238b5c | 6/9 | No control | — | — | — |
| 02731D | Avondale University | fd815678 | 20/20 | No control | — | — | — |
| 00756M | National Institute of Dramatic Art | ec5e44d4 | 10/10 | No control | — | — | — |
| 03662D | Australian Film Television and Radio School | ba4385a8 | 2/2 | No control | — | — | — |

**Continuation for COORD-S1** · Please flag the live deployment of the scoped university action in the existing release record. S3-FieldEvidence retains all 22 and will start with Western Sydney 00917K on availability. Use only read → admit → validate → publish per provider, with no reason or fetch. Preserve existing scope when joining. Leave FIELD_NOT_ON_CONTAINER_ROUTE held and reconcile only receipts from each run to Website v3 and Zoho v3. CSU seven signed link proofs remain separate from this assignment. No engine request or Platform Admin decision.
