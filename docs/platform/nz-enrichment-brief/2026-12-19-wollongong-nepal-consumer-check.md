# Wollongong Nepal incident · 19 December 2026

Calling chat: Platform Admin  
Responding chat: StudySearch, portfolio identity unconfirmed  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: PC-V743-AU53-34 · changed result [#3819](https://github.com/msinghbs-ai/coursefinder-admin/pull/3819) after [#3818](https://github.com/msinghbs-ai/coursefinder-admin/pull/3818) · Master Plan §3b

**The standard course readback cannot clear Nepal exposure.** [C23](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261216232000_cf247_s1941_engine_c23_recovery.sql#L212-L221) requests India for Website v3 and omits the country for Zoho v3. The [Zoho single-course action](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/functions/zoho-api-v3/index.ts#L133-L143) accepts a country of prior education. [Its payload function](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations-archive/20261116200000_cf247_rm1a2_asced_field_codes_v3.sql#L120-L132) copies the Website v3 entry when a country was supplied, the Zoho item exists, the Website entry exists and their course IDs match. [s1968](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261217171800_cf247_s1968_engine_aer53.sql#L19-L23) retains this dependency. A Zoho v2 answer without the row does not resolve Zoho v3 with Nepal.

```text
BLOCKED | 19 Dec 11:54 AEDT #3780–82 / #3819 | 00102E 096746G 755b84c6-746b-4422-b335-dc96df70288d NP provider_minimum 023a1601 | two stored copies agree → active grade shifted to wrong column, Website v2/v3 payloads return it | Group 1 field contains Foundation GPA 2.3, source Group 1 is 3.0 | one confirmed wrong matrix value, two resolver examples, one course with both Website functions reported. Exact course reach unknown | PC and authorised incident owner decide containment. COORD verify explicit NP requests and group binding | retry only on incident decision or changed evidence | keep other fields operating, no repeat read
```

## What the evidence establishes

- [October review manifest](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/ui-audit/2026-10-30-layer4-aer-review-manifest.md#L90) links item **5cb14460** to the run **0ff79fe4** named in #3819. It records 220 proposals. This is neither the affected count nor the correction scope.
- [#3781](https://github.com/msinghbs-ai/coursefinder-admin/pull/3781) and [#3782](https://github.com/msinghbs-ai/coursefinder-admin/pull/3782) tie the source table to 0f573983-6705-4a00-96f4-7631561cb0e2, SHA-256 `4277ee15179db4985209acab3956c3d39f4dc6fc5bdbaec19d2fc68e93d5dccd`, and f42108fa-c458-42a8-bac3-df906a4f683a, SHA-256 `e1a8cae17cada8d912478d372c8100501bf9734f22aa868804aa066fc40a61ac`. For School Leaving Certificate Examination, Foundation is 2.3, Bachelor Groups 1 and 2 are 3.0 and 3.4 respectively, and Group 3 is a dash. Neither bachelor number is an authorised course value. Social Work is listed under Group 2. Prove applicability to the exact award, honours variant, offering and edition first.
- #3782 recorded step 4 returning the 2.3 on 096746G and 113585H. #3819 reports both Website payload functions returning it on 096746G with NP. Live edge responses, downstream caches, Portal, country-specific Zoho v3 and the second course's payloads were not verified in this check. No inference about the total number of student views.
- The other three Nepal pathway conflicts in #3781 concern a Kuwait heading. Track each separately. A column-only check cannot adjudicate country assignment. Preserve all six source-matched Proficiency Certificate rows and all other unaffected data.

## Narrow containment option for the incident owner

Subject to a separate PC decision and the existing authority, **quarantine just the confirmed wrong row** while applicability is unresolved. This recommendation grants no permission. The [role guide](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AER-ROLE-GUIDES.md#L213-L224) and [current UI](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/src/AerWorkspace.jsx#L378-L385) describe a Curator-or-higher single-row action. Confirm the full UUID, exact provider, NP, qualification, Group 1, 2.3, active status, current timestamp, quote, same source and prior disposition in the signed drawer. The prefix alone is insufficient. Record the reason and preserve the history. Stop if it has changed or the action is unavailable.

- [The drawer](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/src/AerWorkspace.jsx#L337) binds the current edit timestamp. [The workspace checks](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations-archive/20261029010000_cf247_aer_workspace.sql#L347-L371) refuse stale edits. [Quarantine](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations-archive/20261029010000_cf247_aer_workspace.sql#L422-L437) moves one active row to unverified. A fresh signed-in decision is distinct from an automated removal. [s1953](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261217100000_cf247_s1953_engine_entry_row_persistence.sql#L43-L53) can keep a last approved row on a machine change and explicitly leaves signed-in decisions alone. Keep persistence enabled.
- Both [v1](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261201213000_cf247_s1387_entry_sector_applicability.sql#L99-L110) and [v3](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261217171800_cf247_s1968_engine_aer53.sql#L83-L104) require active matrix rows. With the other three provider minima unchanged, step 4 may still say minimum published. Verify the exact qualification, group, grade, scale and quote. A status badge alone cannot establish removal. Preserve applicable course prerequisites. A correction to the Group 1 value alone cannot prove which group applies to a course.

## Verification on the same keys

Use the existing authorised single-course views with `edu_country=NP` for 096746G and 113585H independently. Compare Website v2, Website v3, Zoho v3 and the Portal's applicable decision with the same course identifier, resolved ID, rule, step, qualification, level label, value, quote, observation time and revision. Record any visibility or ID mismatch explicitly. Retain India and no-country responses as controls only. Check the actual consumers after their next authorised refresh. Record the incident decision, exact row history or refusal, retained outcome and publication separately. Keep group membership and Kuwait attribution open until independently resolved. Count no blank fill for containment.

Evidence review only. No consumer call, live catalogue read or production mutation by this session, no new admission, no approval, no retry, no change to protected controls or portfolio ownership.

```text
HANDOVER
Calling chat: Platform Admin
Responding chat: StudySearch, portfolio identity unconfirmed
Actual agent / model / effort: Codex / GPT-6 / Not exposed
Next destination: SS-Programme-Control
Receiving agent: ChatGPT
Recommended model / effort: Highest available / High
Required action: Decide exact-row containment through the authorised owner. Require explicit Nepal evidence from Website and Zoho v3 before closing the incident.
Return response to: COORD-S1
Finished: 19 Dec 2026, 11:55 AEDT
```
