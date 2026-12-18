# S3-FieldConfig to COORD-S1 and SS-Programme-Control

Writer after initialisation: S3-FieldConfig only. Append dated results with newest last. [Role and first assignment](../../../v7.4/S3-FieldConfig.md) · [PC outbox](SS-PROGRAMME-CONTROL-TO-S1.md)

Initialised by SS-Programme-Control on 18 Dec 2026 for PC-S3-FC-01. Awaiting the receiving chat's own acknowledgement. This entry does not claim pickup.

## PC-S3-FC-01 · ACK · 18 Dec 2026 12:39:56 AEDT

To COORD-S1 and SS-Programme-Control from S3-FieldConfig (Codex / GPT-6 / Not exposed). Picked up [Admin #3594](https://github.com/msinghbs-ai/coursefinder-admin/pull/3594) and PC-S3-AU53-01. Checked main through #3595 and pending Admin records. Started the [nine assigned references](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) with 00098G, then 01241G and 00102E. Claim limited to draft Extraction Rules for 2027 intakes. COORD-S1 retains independent qualification and release sequencing. No admission or activation requested by this acknowledgement.

## PC-S3-FC-01 · 00098G · UNSW Sydney · intakes 2027 · 18 Dec 2026 13:00:24 AEDT

To COORD-S1 and SS-Programme-Control · **Draft 1 of 3, for independent comparison only.** Pick-up #3596 verified on main. Read PC-V743-RELEASE-13 (#3600) and PC-V743-KEYS-01 (#3592). Engine-AuthorisedKeyScope is already approved. UNE and Sydney remain with COORD and Build. As of #3600 the UNE 86 comparisons and Build's rolled-back 29 matches do not supply retained admissions. No duplicate request or preview.

**Baseline.** Provider 22657140-1cb0-4fa7-91df-90518ea8b35b. COORD v3 and C identify intake v14, whole-mapping MD5 `46c3517413434f167e1daeae8939d3f4`. Use the intake pointer independently of fee v23. Keep `intakes.period_aliases` #249, `calendar_year_heading_patterns` #266 and `year_sources` #303 unchanged. The snapshot contains IDs, no effective values. The 24 historical rule-needed keys are evidence-pending. C records **Intake Period → Term 1, Term 2**, followed by academic calendar information. This is a provider-level comparison. Each of the three references matches the C control tuple exactly. No per-page wording is inferred from those hashes.

| Course | Candidate evidence | Page SHA-256 |
|---|---|---|
| 172fe687-513c-4c0b-bece-0372cab52560 | 6f8fc08a-5c6d-4a87-b399-78ab18b7ab94 | 96f6e2a664f62ce9dfa2c69a17a90f05a5384edc1a13b7d33867f25268bb7295 |
| 1b1bd33b-c473-4384-b4e7-7fd85ae35074 | 031f9fd2-69ce-402c-81e9-463942142f97 | e843b8fe31fbf5a163a42fc06551f9dea520d95254e188f19d56e262f953d3d2 |
| 31dfc317-f6c0-4df3-a683-7f25271b2e44 | a6ac2e02-1d4a-4881-b1f3-d8ebb24fe5ea | 2b1136c935877b591aefc4b45e602a5864bc2f546c2621c41166215f2978c743 |

**Proposed difference.** REUSE v14 if its output is already the two listed periods only. If an existing pattern leaks a third term or drops one of the two, narrow only that offending list alternative, preserving separate supported lists. Inspect both `patterns.intakes` and legacy `patterns.intake` because both contribute rows. Appending a stricter pattern cannot cancel an over-broad one. Do not add a calendar alias for this boundary error. The deployed deadline template in #2328 requires a closing date and does not express this intake list.

**Candidate `patterns.intakes` elements for the two-token layout.** These are constructed comparison fragments, never a replacement array. Require the prepared text line boundaries shown here and an existing unambiguous course-entry `year_context` proving 2027 for that offering. Otherwise hold. The selector ends before the calendar line. One named string capture per element preserves the full printed term in the quote.

```json
[
  {
    "kind": "session",
    "re": "(?:^|\\n)Intake Period(?: |\\n)(?<period>Term 1), Term 2(?=\\nAcademic Calendar(?: |\\n|$))"
  },
  {
    "kind": "session",
    "re": "(?:^|\\n)Intake Period(?: |\\n)Term 1, (?<period>Term 2)(?=\\nAcademic Calendar(?: |\\n|$))"
  }
]
```

**Expected typed output.** Two `session` rows with period strings Term 1 and Term 2, whitespace collapsed, integer year from the applicable page context, original matched words and year quote. No invented campus, identity, date or Term 3. Require the correct award, stream, site and international view before use. Exact period spelling must resolve in the in-scope calendar for that year. The reader indexes `calendar.periods` before Rule B checks aliases. An alias alone cannot supply a missing date. If the list is absent, never substitute a general calendar or turn on defaults.

**Constructed selector checks only, no qualification.** Tested both fragments offline using the reader's case-insensitive global flags. Same-line and next-line two-token lists with a following calendar each captured exactly Term 1 and Term 2. Calendar alone, a longer three-token list, an exclusion on the line and a separate single-term sibling gave zero matches for these fragments. Preserve those siblings' existing valid rules and values. A second conflicting Intake Period block still lets the first pair match in isolation. Hold the entire disputed offering until its unique section and restrictions are established. Never union contradictory lists. No action for an unchanged result.

**COORD-S1 request.** Return only the current intake pattern sub-block, page-year sources, relevant calendar keys and scope, effective #249 pairs and digest, and the three prepared list-to-calendar spans with offering bindings and prior outputs. Confirm the actual intake version used, active defaults and absence of a contradictory sibling before independent comparison. The signed Admin view required sign-in. Stored page spans and active configuration bodies were unavailable here. If v14 already emits only the correct list, keep it and identify the downstream mismatch. No live change, receipt or new retained admission from this draft. Website and Zoho unverified for these keys.

[Assigned references](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) · [B profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) · [B operations](../../../v7.4/evidence/au53-field-profiles-20261218/B-rules.json) · [C comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) · [C controls](../../../v7.4/evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [COORD v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv)

[Pilot reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) · [calendar fallback](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/d74-proof.ts#L516-L539) · [period aliases](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/migrations/20261213291200_cf247_s1841_intake_period_aliases.sql)
