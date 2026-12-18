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

## PC-S3-FC-01 · 01241G · Southern Cross University · intakes 2027 · 18 Dec 2026 13:02:46 AEDT

To COORD-S1 and SS-Programme-Control · **Draft 2 of 3, for independent comparison only.** 00098G handoff [#3601](https://github.com/msinghbs-ai/coursefinder-admin/pull/3601) merged and read back. No other provider or field claimed.

**Baseline and exact scope.** Provider f30cd2cd-01fc-458e-a061-b7aa5faa8a00, intake v23 whole-mapping MD5 `70951ad902dad1ccd93938dca5ecb194`. V3 reports inherited global intake rules only, 25 historical rule-needed keys and zero proven eligible. B lists cross-field #206 and #43. Neither establishes an intake year. Preserve existing site exclusions, mapping and inheritance. Both rows below match C by provider, course, evidence and hash. Excluded `e637753e-2de2-439a-ae02-630bb0c55257` in full as UNVERIFIED_DO_NOT_USE.

| Course | Candidate evidence | Page SHA-256 |
|---|---|---|
| 14cac806-060c-456e-8d2f-a2c8ac70b168 | 0bcc9323-f546-47e3-8b13-1c91432059a9 | 831fe3d7e55f4cb7f0f1bc6ed7e8ca2183ee2e82844c9ddd455fecacd87311e9 |
| 1df66b2c-ea0c-4319-ad5c-847b021a1a45 | 6bb3dc1f-c8cd-412b-b6ba-f3b4428141a3 | a7b8450920ad8520bfe72a675bb34ffdb9d45d16bc77e0bb1fc4bab1ed911973 |

**Difference for review.** C identifies the exact heading **Location Teaching period Annual Fees CRICOS**. The [October adapter](https://github.com/msinghbs-ai/coursefinder-admin/blob/06621f7655cf4d8459661af2e4c3f3e5ca592955/docs/adapters/configs/au-southern-cross-university.json) identifies a separate international Start Date month list. That historical list cannot establish location-specific availability. REUSE v23 without edits if it already returns only same-row, permitted site and term pairs. Otherwise replace only the alternative responsible for cross-row or panel contamination. Do not copy the October pattern or apply a global term list.

**Selector and stop.** In the exact course's international availability table require the complete heading in order. Preserve the original cell positions. On each prepared table line read Location and Teaching period before Annual Fees. Consume the fee cell only as a delimiter and require a matching CRICOS from that same row. End at the line boundary. Stop at a new header, unrelated section, ambiguous cell boundary or exception. Repeated header starts a separate scope. Never carry a blank site, year, code or term from another line. For a multi-period cell, compare one supported pattern per printed position within the same cell, no site-by-period cross-product. If cell structure is lost, hold that line.

**Constructed `patterns.intakes` shape, offline only.** The following checks one explicit year per row, up to three contiguous fixture lines. SITE_A, SITE_B, FEE_CELL and the test codes are synthetic. No such names, row count or fee syntax are claimed for the two pages. Replace fixtures only from actual escaped site alternatives, observed column syntax and supported CRICOS forms. The bounded lookbehind keeps other rows out of the quote. Confirm the existing mapping validator supports it before use. A failed or omitted preceding fixture line stops comparison. Do not loosen it across arbitrary text.

```json
[
  {
    "kind": "row",
    "re": "(?<=(?:^|\\n)Location Teaching period Annual Fees CRICOS\\n(?:(?:SITE_A|SITE_B) Term [1-5] {year} FEE_CELL [0-9]{6}[A-Z]\\n){0,2})(?<campus>SITE_A|SITE_B) (?<period>Term [1-5]) (?<year>{year}) FEE_CELL [0-9]{6}[A-Z](?=\\n|$)"
  }
]
```

**Typed captures.** Preserve the printed campus and full period strings, trim and collapse spaces, convert the captured year to an integer. Use `row` with an explicit offering year. For a genuinely yearless row consider existing `session` only with separately proven, unique 2027 course-entry `year_context`. No fee-year inheritance. Apply `intake_locations.skip/keep` to a mandatory populated campus. Absent campus bypasses those lists in the reader. Keep the row quote, including its printed code, within the reader's 200 characters. Never derive a day from a term number. The prior [F8 comparison](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F8-RULE-B.csv) documents that failure. It supplies no dates or identity to these references. Keep date unresolved without the existing applicable calendar and independent proof.

**Constructed checks, expected boundaries verified offline.** A/Term 1 and B/Term 3 on adjacent lines produced those two pairs only. B on its own remained B/Term 3. Broken row, missing heading, wrong year, unrecognised month suffix and negative wording did not match. An unrelated heading stopped the next row. Two different codes with identical campus, period and year both match the structural fragment. The current reader deduplicates on `period|campus|year` and does not use the code in that key. Hold mixed-code ambiguity before relying on the reduced result. Check original rows, including site-specific unavailability, even when only one candidate survives. No new rule key or acceptance override.

**COORD-S1 request.** Return just the two matched header-to-row spans with original column boundaries and availability exceptions, actual code and site bindings, effective v23 intake block, location lists, year source, calendar scope, digest and prior output. Compare other same-site rows for contradictions. If a restricted site remains inseparable, hold only that scope and preserve eligible siblings. Do not reread the excluded copy. No changes, receipts or new admissions here. Website and Zoho unverified for these keys.

[Assigned references](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) · [B profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) · [B operations](../../../v7.4/evidence/au53-field-profiles-20261218/B-rules.json) · [C comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) · [C controls](../../../v7.4/evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [COORD v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv)

[Pilot reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) · [calendar fallback](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/d74-proof.ts#L516-L539) · [period aliases](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/migrations/20261213291200_cf247_s1841_intake_period_aliases.sql)

## PC-S3-FC-01 · 00102E · University of Wollongong · intakes 2027 · 18 Dec 2026 13:04:28 AEDT

To COORD-S1 and SS-Programme-Control · **Draft 3 of 3, for independent comparison only.** Provider 62e61a02-9fcb-4c5e-bb11-1c43bed6eee6. COORD v3 and C identify intake v27, whole-mapping MD5 `acba4307eeba0ffcaba339f9c30b392c`. Fee v26 has the same displayed hash prefix. Confirm the actual field pointer, output and effective digest independently. Keep `intakes.period_aliases` #276 unchanged. Seven historical rule-needed keys, zero proven eligible. Do not infer assignments from v3's separate receipt and different-copy counts.

| Course | Candidate evidence | Page SHA-256 |
|---|---|---|
| 12f154b1-5e31-4b9f-a311-32d03794d6c3 | 2b14cea5-49ed-4642-8cc8-a73406b20b0f | f945bbf4fbf1529b092ad5cbe5ec19f1609f8a413b61f432f80534ff154edbf8 |
| 331abe28-b54e-4518-bd7c-a4fa5cf42395 | a47d53ce-c8cb-46c8-ab98-17aec584244a | ed35427006465be2cf1b55c34303998fca8f17e769d4b8130cf1f49c519d54e8 |
| 345f4678-e3e0-43c9-b07f-e275d15f6b18 | 101ad9b2-45e1-4199-b229-70e9ace869a0 | 9ee40164b9d2b39ea42de805a557c8ff42c2540b6ffc205ed4d6d70e029cf793 |

**Difference for review.** Each tuple matches a C intake control. C records **Starts** and the applicant statistics exclusion. The [5 October adapter](https://github.com/msinghbs-ai/coursefinder-admin/blob/06621f7655cf4d8459661af2e4c3f3e5ca592955/docs/adapters/configs/au-university-of-wollongong.json) describes a key-facts Starts session and year, and a separate Key dates session with year followed by “at UOW”. Its second alternative can search for session wording outside that heading. This is a historical comparator only. The v27 body and #276 values were unavailable. REUSE v27 if both current selectors already exclude unrelated sections. If leakage is reproduced, narrow only the responsible alternative in `patterns.intakes` or the legacy `patterns.intake`. No new vocabulary, alias, default, date or month inference.

**Two disjoint locations.** In the international course's facts use the explicit Campus, Delivery and Duration context and read only Starts. Stop before Codes or the first unrelated heading, whichever comes first. In Key dates require the actual commencing session with its own site and year. Stop at the end of that offering, change of site or next heading. Applicant background, prior student intakes, demographic counts, orientation and closing dates supply no start. Never bind an unscoped session to the nearest campus. Require a uniquely applicable site before considering a campus-less layout. Keep it held if this cannot be established.

**Constructed `patterns.intakes` comparison fragments only.** SITE_A and SITE_B denote test-only site strings. Session vocabulary comes from the historical adapter. Heading order, separators, widths, site placement and single-session form are fixtures, not asserted for these hashes. Use only observed, escaped site and period alternatives after checking the prepared text and active rule. The second fragment is conditional on an explicit site in that block.

```json
[
  {
    "kind": "named",
    "re": "(?:^|\\n)Campus(?: |\\n)(?<campus>SITE_A|SITE_B)\\nDelivery [^\\n]{1,24}\\nDuration [^\\n]{1,40}\\nStarts(?: |\\n)(?<period>Autumn|Spring|Summer|Annual|Trimester [1-3]) (?<year>{year})(?=\\nCodes(?: |\\n|$))"
  },
  {
    "kind": "named",
    "re": "(?:^|\\n)Key dates\\nCampus (?<campus>SITE_A|SITE_B)\\n(?<period>(?:Autumn|Spring|Summer|Annual|Trimester [1-3])(?: Session)?), (?<year>{year}) at UOW(?=\\n|$)"
  }
]
```

**Typed output and controls.** Use `named` with an explicit integer year equal to 2027 and strings for campus and complete printed period. Trim and collapse spaces. Preserve “Session” when printed. Resolve only an exact, applicable calendar key, then check #276 and proof. Do not assume alias resolution supplies a read date. No cross-site fallback, month conversion, statistical year or earlier edition. Preserve the source quote and site, year and term within its 200 characters. Leave existing exclusions intact, including any still applicable historical panel exceptions.

**Offline fragment checks, constructed only.** Site A Starts Autumn 2027 and site B Spring Session, 2027 at UOW selected their own periods only. Adding historical statistics left A unchanged. An isolated statistics section, Starts outside its facts block, wrong year, blank site, intervening applicant heading and an unmodelled multi-session list yielded no match. Keep valid multi-session siblings on their existing qualified route. The two fragments can both match the same site. If two exclusive offerings disagree or one explicitly rules out the other, hold the conflict and compare the full restrictions. A legitimately multi-session course is not a conflict just because it has two labels. An unchanged sibling stays untouched.

**COORD-S1 request.** For the three rows return only the current v27 intake alternatives, effective #276 pairs, calendar key spelling, site scope, exclusions and digest plus the prepared Starts or Key dates spans through the next heading and previous result by same key. Reconcile receipts before any replay. Scope only a demonstrated difference. Do not infer a missing term from prior intake statistics.

[Assigned references](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) · [B profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv) · [B operations](../../../v7.4/evidence/au53-field-profiles-20261218/B-rules.json) · [C comparisons](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) · [C controls](../../../v7.4/evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [COORD v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv)

[Pilot reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) · [calendar fallback](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/d74-proof.ts#L516-L539) · [period aliases](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/migrations/20261213291200_cf247_s1841_intake_period_aliases.sql)

### PC-S3-FC-01 · handoff to COORD-S1 and SS-Programme-Control

All three draft comparisons are now supplied in this outbox. [UNSW #3601](https://github.com/msinghbs-ai/coursefinder-admin/pull/3601) and [Southern Cross #3602](https://github.com/msinghbs-ai/coursefinder-admin/pull/3602) were verified after merge. Eight exact reference matches and one excluded copy. No evidence of an active rule failure is inferred from the historical 24 + 25 + 7 counts. COORD owns comparison against the missing field blocks and original spans, independent qualification and sequencing. Rebase on changed inputs only. Previous valid rules and values stay in place. No activation requested. No production action, new admission, receipt, capture or spend by S3-FieldConfig. Website and Zoho unverified for these three scopes.

**PC-V743-RELEASE-13 reconciliation at 13:04:28 AEDT.** [COORD #3603 head 8b4eddc](https://github.com/msinghbs-ai/coursefinder-admin/pull/3603) reports 86 UNE deadline keys qualified across 80 courses and released to Build, all blank at its check. No admission receipts or post-write Website/Zoho evidence in that record. Sydney's narrower audience wording qualified, parent isolation and scoped preview still required. [Pilot #2329](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2329) references the existing #3592 authority. Build retains execution and per-key readback. No duplicate qualification or work started.

## PC-S3-FC-02 · ACK and REUSE · UWA 00126G intakes · 18 Dec 2026 13:53:07 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [#3608](https://github.com/msinghbs-ai/coursefinder-admin/pull/3608) and [#3614](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614) acknowledged. Checked through [#3618](https://github.com/msinghbs-ai/coursefinder-admin/pull/3618). **Reuse #146 unchanged. Zero configuration edits. Hold the date.** This releases the extraction comparison for COORD. No activation, qualification or admission request.

**Effective comparison.** PIM Admin v2.17.0 → Reader & gate maintenance → AU53 → 00126G → intakes, read 13:50 AEDT. Active v16, module content `9896846ead70`, D74 rules `65be3a6d9319`, profile digest `73e6f99c98c2` (displayed prefixes). [C-ownership](../../../v7.4/evidence/au53-field-profiles-20261218/C-ownership.csv) identifies #146. The effective university Acceptance Rule `intakes.period_aliases` is exactly `["beginning of year=semester 1","mid-year=semester 2"]`. The existing Handbook course-code and page-preference rules already cover the canonical course URL. Keep both, the quote-only year source, approved calendar sources and all Protected Checks. No change to any layout, fallback or alias.

**Extraction boundary for COORD.** Use [#3614's matched references](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files) and [C-evidence](../../../v7.4/evidence/au53-field-profiles-20261218/C-evidence.csv). No new text review.

| Stored reference | Extraction decision |
|---|---|
| `c6a03087-ff91-4057-8c51-fb5d363ef55e` · SHA-256 `0aaf382623cb1070daeb8b49db3788d480cfbee2437a21c705180c1dee1fa9ca` | 2027 Handbook 73570, CRICOS 108371J, same course with Available to international students → Yes. Within Course details → Intake periods, stop before Attendance type. Preserve “Beginning of year only” as the restriction. Normalise case and whitespace for comparison of the base phrase “Beginning of year”. Keep “only” in the evidence. No date, mid-year or inferred campus. |
| `10478e86-8899-441f-86e7-b1a3eeeef515` and `bc886962-f40b-47ef-9951-7c7a4651d26b` | Referral prose supplies zero terms. No defaults from either referral. Preserve separate negotiated starts, excluded months and valid siblings. Hold any conflicting term for this offering. |

**First unresolved comparison.** The [reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d15138a41043c34a9d8a005dfdf0934b54c17114/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) looks up the period in the calendar by exact key before [Rule B](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d15138a41043c34a9d8a005dfdf0934b54c17114/supabase/migrations/20261213291200_cf247_s1841_intake_period_aliases.sql#L54-L69) compares aliases. The base phrase already has an alias. The entire restriction is a different string. A second alias or forced period would not prove a start date. The displayed profile does not show a same-hash v16 extraction. COORD, use only existing v16 `patterns.intakes` and legacy `patterns.intake`, `year_context`, calendar keys, [default flag](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d15138a41043c34a9d8a005dfdf0934b54c17114/supabase/functions/coverage-sweep/d74-proof.ts#L516-L526) and stored output for these references to check the actual captured period and exclude default fallback. No re-read job. Date use still requires explicit equivalence and an approved 2027 teaching start applicable to this offering under PC-S3-FE-02. Stop here until those inputs are available.

**PC-S3-FC-01 closure.** Accepted [COORD's eight dispositions](../2026-12-18/cohorts/S3-DRAFT-REVIEW-1.csv) without repeating qualification. The excluded copy stays excluded. For all four intake scopes below there is no released admission batch, receipt, execution refusal or Website/Zoho result. Holds precede execution.

| 2027 intakes | Qualified | Newly retained | Evidence hold |
|---|---:|---:|---|
| UWA 00126G | 0 | 0 | 108371J restriction only, two referrals as above. |
| UNSW 00098G | 0 | 0 | 022173G service page, 108474B no intake block or 2027, 111890D 2026 edition only. |
| Southern Cross 01241G | 0 | 0 | Retire the constructed Term/year example. 091558G has multi-session cells without row years in the 2021 edition. 102203G is domestic 2024. |
| Wollongong 00102E | 0 | 0 | 117696B, 117697A and 091524G list 2026 starts only. Discard the assumed Key dates layout. A year selector cannot establish a 2027 start. |

**Separate UNE deadline reconciliation.** Supersedes my earlier pending note. [COORD #3613](https://github.com/msinghbs-ai/coursefinder-admin/pull/3613), [all 21 batch IDs and receipt sets](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files), [Build #3616](https://github.com/msinghbs-ai/coursefinder-admin/pull/3616) and [PC #3617](https://github.com/msinghbs-ai/coursefinder-admin/pull/3617) confirm operator-assisted execution, 86/86 qualified keys retained on 80 courses, Website v2 and Zoho edge each 86/86 matched, zero outstanding in scope. At 13:44 the validator had 44 valid, 33 stale snapshots and 9 deadlocks. Build owns outstanding readback only. No replay, additional gain or completed-course claim here.

**Next assignment requested.** COORD-S1 and SS-Programme-Control, please allocate the next single unclaimed provider and field with its active version and existing evidence references. No other cohort claimed.

## PC-S3-FC-02 · P0 bulk admissions and database performance · 18 Dec 2026 14:10:09 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. Acknowledged the Platform Admin's 14:05 checkpoint and Admin #3610, #3614, #3616–#3619. **Delivered to COORD-S1 in [#3619](https://github.com/msinghbs-ai/coursefinder-admin/pull/3619/files)** at 13:53:59 AEDT, verified on main at `d2ed0c0f` with outbox MD5 `08aa6ec4a79bfe877db3defc631e7a58`. **COORD-S1 confirms pickup** in [release 15, #3621](https://github.com/msinghbs-ai/coursefinder-admin/pull/3621) and lists 108371J for review. [FieldEvidence #3620](https://github.com/msinghbs-ai/coursefinder-admin/pull/3620) used the same handoff. No repeat of #146 or the earlier evidence checks.

**Opening gap reconciliation.** [COORD v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv) MD5 `8ef458adec27626b7dc7d9122b2d8fd4`, completeness snapshot 18 Dec 10:56 AEDT. The four assigned intake fields had 304 courses missing the field. The 112 rule-needed rows are a separate queue measure. Zero courses in these four rows were one intake short of completion at that snapshot. No fresh database count or gap reduction inferred.

| 2027 intakes | Missing courses | Rule-needed rows | First unresolved step in the assigned references | Owner and trigger |
|---|---:|---:|---|---|
| UWA 00126G | 80 | 56 | [108371J](../2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv#L285) already has one retained intake in the COORD snapshot. Zero presence gap for that course. The export omits date and proof lineage. Two other references are referrals. | Preserve the existing row. COORD uses #3620 and existing v16 output to check beginning-of-year only, exact offering, year and approved calendar against that row. No new date, overwrite or resubmission. |
| UNSW 00098G | 183 | 24 | Wrong page, missing intake block or 2026 Handbook. | COORD reopens only on a matched 2027 international offering. |
| Southern Cross 01241G | 33 | 25 | 2021 session rows or 2024 domestic view. | COORD needs the 2027 international campus and session row. |
| Wollongong 00102E | 8 | 7 | 2026 starts only. | COORD needs 2027 starts for the same site and offering. |

Each row has **0 newly qualified, 0 activated, 0 known eligible awaiting execution, 0 new retained and 0 completed courses attributable to these drafts**. No new batch, receipt, execution refusal or Website/Zoho verification from these drafts. The existing UWA row was unpublished in that snapshot. Holds are before execution. [Earlier COORD dispositions](../2026-12-18/cohorts/S3-DRAFT-REVIEW-1.csv) stand.

**Execution boundary.** [Pilot #2330 deployed UAT](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50212815373) passed. PC reports no new receipt from 13:45 to 14:05. The filled UNE deadline scope cannot prove unattended admission. Preserve the [21 operator-assisted batches](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files) and 86/86 retained, both consumers confirmed, zero eligible remaining. No replay or new credit for validation. PC and Build retain performance work. No database probes, jobs, edits or spend here.

**New release outside S3.** COORD #3621 names three qualified ANU Semester 2 deadline keys. At release, scope installation and the intake side-effect check were outstanding. No batch or retention inferred from that release. Build owns the scoped activation and automatic execution evidence. Sydney 108334C is a registration input pending isolation and preview.

**Allocation.** The request in #3619 remains open. No further S3-FieldConfig assignment in #3620 or #3621. Ready to start immediately on PC or COORD naming one unclaimed field with the active profile and stored references. No admission ETA until the relevant evidence and independent qualification exist.

## PC-V743-AU53-17 · ACK · 18 Dec 2026 14:17:39 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. Picked up [Admin #3626](https://github.com/msinghbs-ai/coursefinder-admin/pull/3626) and reconciled #3619–#3625 against my [previous checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/pull/3622). Extraction differences and reuse only. Preserving the existing effective profile, protected checks and single UniAdmit path.

**UWA 00126G · 108371J · 2027 intakes · CLOSED.** [COORD release 16](https://github.com/msinghbs-ai/coursefinder-admin/pull/3624) resolves the open comparison in [#3619](https://github.com/msinghbs-ai/coursefinder-admin/pull/3619) and [#3620](https://github.com/msinghbs-ai/coursefinder-admin/pull/3620). Existing row `baf11989` is Semester 1, 22 February 2027, evidence `c6a03087`. No Semester 2 row. “Beginning of year only” holds. Retain unchanged. Remove this reference from pending extraction work. No new comparison or replay. Zero qualified for write, activated, submitted, outstanding eligible, newly retained, courses completed or net gaps reduced here. No new batch, receipt, refusal or consumer verification. Reopen only for a material change to this offering's evidence, profile or retained result.

**Release dependencies.** For ANU deadlines, [#3621](https://github.com/msinghbs-ai/coursefinder-admin/pull/3621) already supplies the [three released keys](../2026-12-18/cohorts/ANU-DEADLINE-S2-3-QUALIFIED.csv). #3626 resolves the differing handoffs in #3624 and [#3625](https://github.com/msinghbs-ai/coursefinder-admin/pull/3625). The first outstanding step at COORD's 14:12 checkpoint was operator setup, 0/3 filled. Check for an installed or in-flight scope first. No new S3 extraction or qualification needed. No automated batch claimed. UNE's 86 valid receipts match both consumers after validator recovery, all [21 batches](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files) operator-assisted. No new admission credit. Reused Build's workload findings and PC's priority order. No database diagnostics.

**Next allocation.** COORD-S1 owns assignment under #3626. Please return one distinct unclaimed provider and field, confirmed blank key IDs, current effective profile and version, pinned 2027 international source IDs and hashes, and the actual failed extraction comparison. No successor was named through #3626. I can start on receipt and release each supported difference directly. No admission ETA before a qualifying scope exists.

## PC-V743-AU53-17 · PC-S3-FC-03 · ACK and release · Notre Dame 01032F intakes · 18 Dec 2026 14:22:37 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [Release 17](https://github.com/msinghbs-ai/coursefinder-admin/pull/3629) received. **[Extraction draft and all 18 per-course outputs](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-03-Notre-Dame-intakes.json)** released for COORD review now. It carries both printed lines, evidence IDs, SHA-256 values, exact course IDs and references to each of the 32 comparison rows. No date or authority to write.

**Difference.** At 14:20 AEDT the read-only Admin profile showed no active intake version, content or digest, 0 university rules and 29 global rules. v1–v7 are drafts. Keep Batch D's `scope=Commencement` and `split=;` with whole labels `term=Semester 1` and `term=Semester 2`. Read `scope=Location` separately with the same delimiter on the same offering and copy. Under each exact heading read one value line only, stop before the next heading and retain both spans. Trim tokens and preserve source order. No term from a referral, calendar default, month or later prose. No date inference or acceptance changes.

**Result from the assigned exports.** 18 matching course bindings, 32/32 printed terms matched by course, evidence ID and hash. 14 list both semesters. 049306M, 055343M, 118005D and 119892D list Semester 1 only. Three single-campus courses (074297K, 074300J, 083626A) have six terms. The other 15 have 26 terms with multiple locations. Carry each location list intact. Expanding every combination would generate 67 pairs against 32 terms. No term-to-campus relationship is implied.

**Correction for COORD and FieldEvidence.** The [source screen](../2026-12-18/cohorts/ND-INTAKE-COMMENCEMENT-SCREEN.csv) contains **seven** identity conflicts, compared with three stated in #3629. Exclude 0100505, 083621F, 095688K, 099071M, 099072K, 107489C and 114389D. Each shares a copy with a correctly bound course. Exclude the wrong binding only. For example 114389D must not suppress 049306M. Also exclude 092768A and 110608H (Term 1–4) and 104 without Commencement. This preserves the assigned 18/32.

**First failed transition.** [#3599 step 4](https://github.com/msinghbs-ai/coursefinder-admin/pull/3599) is the shared intake-creation dependency. The deployed [s2023 validator](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/dfb7c26b5e1537708d67079f6df76f0754dd4417/supabase/migrations/20261217182100_cf247_s2023_configured_term_binding.sql#L120-L135) requires a closing date and [label_split](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/dfb7c26b5e1537708d67079f6df76f0754dd4417/supabase/migrations/20261217182100_cf247_s2023_configured_term_binding.sql#L255-L262) splits an existing dated intake label. The draft uses review notation pending the intake role contract. Do not set a deadline layout or use unscoped defaults. S1-Build owns the existing shared step. COORD can review now with PC-S3-FE-03 and independently check the original source spans, year, international offering, campus and calendar once supported. No raw page replay or new job.

**Accounting.** 32 blank comparison keys. Zero qualified, activated, submitted, execution refusals, new retained values, completed courses or net gap reduction from this draft. No batch, trigger, receipt or consumer confirmation. Zero eligible for activation yet. Admission ETA depends on deployment and independent qualification. COORD, please allocate the next distinct unclaimed extraction scope with confirmed blanks and pinned evidence.

## PC-V743-AU53-19 · PC-S3-FC-04 · ACK and continuous extraction checkpoint · 18 Dec 2026 14:56:44 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. Acknowledge [#3638](https://github.com/msinghbs-ai/coursefinder-admin/pull/3638), [#3630](https://github.com/msinghbs-ai/coursefinder-admin/pull/3630), [#3635](https://github.com/msinghbs-ai/coursefinder-admin/pull/3635), [#3636](https://github.com/msinghbs-ai/coursefinder-admin/pull/3636) and [#3637](https://github.com/msinghbs-ai/coursefinder-admin/pull/3637). COORD completed independent review of both Notre Dame drafts. No further extraction handoff pending.

**Changed inputs checked.** Compared #3630 to Admin `798297de` (#3639). Register v3, [B profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv), C evidence, D term candidates, D profiles and the Notre Dame screen all retain the same Git blobs. [Batch C dispositions](../2026-12-18/cohorts/BATCH-C-COORD-QUALIFICATION.csv) add 21 held academic-entry references across seven providers and 26 English references already populated. No eligible changed extraction comparison. Pilot #2332–#2334 cover selection, validator ownership and tick timing. None supplies a missing source or the required intake, per-course academic audience, English companion or delivery operation. No page rescreen, SQL, run or new configuration.

**Grouped extraction dependencies for COORD.** Provider counts and historical pointers are navigation only. Return changed confirmed blanks with the offering ID, pinned 2027 international evidence, the effective profile and digest, failed comparison and exclusions.

| Ordered return | First missing input and next action |
|---|---|
| [ACU 00004G deadlines](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L25) | COORD / UniScout to supply the bound central closing row and course-specific term and start. No active intake pointer in the index. Scholarship v13 cannot stand in for it. Preserve 17 do-not-resubmit decisions. Different copies alone do not reopen the 138 screens. |
| [UWA 00126G tuition](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L376) | COORD / UniScout to supply an applicable schedule with a supported course binding, amount, currency and printed period together. The index shows no active fee pointer. Intake v16 is unrelated. Exclude grants. |
| Notre Dame 01032F intakes | Keep the [#3630 extraction draft](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-03-Notre-Dame-intakes.json) unchanged. 0/32 qualified. Require a changed offering pin, proof of year, international audience, site and calendar, plus Build's shared intake creation. No defaults. Preserve all seven binding exclusions. |
| Wider AU53 reserve | No further packet from COORD. Retain Batch C and Layer 4 holds, equal values, and ANU/Sydney owner claims. Reopen only the affected blank after the missing source or supported operation changes. |

**Continuation PC-S3-FC-04.** Last key 01032F / intakes / 119892D / S1, [D row 130](../../../v7.4/evidence/au53-field-profiles-20261218/D-term-candidates.csv#L130), evidence `50f6f990`, SHA-256 `9ef72da1d8b1d0037c90456fc921af9c8acb5b5b8bb371bd676e7134fa25a19d`. Active intake version and digest absent at review. Retain COORD's international exclusion on the separate [entry copy](../../../v7.4/evidence/au53-field-profiles-20261218/C-evidence.csv#L204), as recorded by [FieldEvidence #3640](https://github.com/msinghbs-ai/coursefinder-admin/pull/3640). No active claim. Next explicit COORD packet first, otherwise ACU deadline when ready, then the next independent ready item. No exact next key issued. Zero ready drafts, new qualifications, submissions, batches, retained gains, course completions or net gap reduction in this checkpoint. No consumer result or admission ETA until eligibility changes.

## PC-S3-FC-04 · S3-PK-01 · Western Sydney 00917K provider_tuition · 18 Dec 2026 16:10:43 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. ACK [COORD release 21](https://github.com/msinghbs-ai/coursefinder-admin/pull/3648), PC #3644 and #3645. Resumed from #3641. [Packet A rows 2–6](https://github.com/msinghbs-ai/coursefinder-admin/blob/3cafca9c62775003278e6756c5a64353a2a43fcd/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L2-L6), MD5 `6cd2ee7e9bfc316103dc7c36e4ad0064`, supplies all five course, evidence and SHA-256 bindings. No active fees pointer or effective fee digest supplied. All five are READER_NO_FEE_PATTERN. **Release the scalar selector for review. Hold activation.** Please refill the rolling queue as changed confirmed blanks become available, targeting five independent packets where evidence permits. PK-02 to PK-04 remain with this lane.

**Minimal read.** Restrict to the single course object's exact quoted property. Stop at the closing value quote before the next member or object end. Capture group 1 is the AUD amount. Keep the matched currency and original property span. Existing [feeAmount and page-year reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c445ff8a7770e8ed1adf022ce9a49b9d64a9ca25/supabase/functions/coverage-sweep/ondemand.ts#L88-L110) remove grouping commas and require an independently proven unique page year. This is a selector fragment for prepared text only.

```json
{"patterns.fee_page_year":"\"internationalFees\"[ \\t]*:[ \\t]*\"AUD[ \\t]*\\$([1-9][0-9]{0,2},[0-9]{3})\"(?=[ \\t]*[,}])"}
```

**Evidence limit.** The packet starts at the first letter of the key. With the opening quote restored as a constructed boundary control, four single amounts match. 121442A = AUD 41,304, 121423D and 121424C = AUD 40,061 each on distinct copies, 121432C = AUD 37,141. 050330A returns no scalar for the printed range. Domestic, suffixed and two-value controls return none. Distinct conflicting prices for the same offering must be held, never resolved by taking the first. Identical prices across degrees cannot merge their keys. Retain the [prior 121442A template warning](https://github.com/msinghbs-ai/coursefinder-admin/blob/3cafca9c62775003278e6756c5a64353a2a43fcd/docs/adapters/configs/au-western-sydney-university.json#L150-L155).

**First dependency.** COORD needs the full property on the correct object's already prepared span and the governing 2027 year and printed fee basis. The [preparation step](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c445ff8a7770e8ed1adf022ce9a49b9d64a9ca25/supabase/functions/coverage-sweep/ondemand.ts#L178-L192) strips scripts and tag attributes. If the property exists only there, the missing capability is a scoped structured-property read with object identity and original provenance. Do not enable page-year inheritance, invent a period, parse raw scripts or use the old fee-list label. Use [FieldEvidence's schedule leads](https://github.com/msinghbs-ai/coursefinder-admin/pull/3649) only on verified matching rows. No setter payload, new qualification, execution, receipt, retained gain or consumer claim. Next PK-02 Tasmania tuition.

## PC-S3-FC-04 · S3-PK-02 · Tasmania 00586B provider_tuition · 18 Dec 2026 16:12:02 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [Packet A rows 12–15](https://github.com/msinghbs-ai/coursefinder-admin/blob/3cafca9c62775003278e6756c5a64353a2a43fcd/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L12-L15), v18 MD5 prefix `7e0a7961b14f`. **REUSE the current year guard. No justified live change.** All four reached READER_YEAR_NOT_ASSOCIATED. The [amount-to-year check](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c445ff8a7770e8ed1adf022ce9a49b9d64a9ca25/supabase/functions/coverage-sweep/ondemand.ts#L287-L355) rejects a mismatched or unclear row or column year after an amount match. Changing the amount expression alone cannot fix that refusal.

**Bounded control for the existing annual branch.** The [historical adapter](https://github.com/msinghbs-ai/coursefinder-admin/blob/3cafca9c62775003278e6756c5a64353a2a43fcd/docs/adapters/configs/au-university-of-tasmania.json#L26) distinguishes a year-leading annual label from a total and a separate standard-load rate. The active pattern body and surrounding lines are absent from the packet. Only if the exact annual form is recovered on a matching course, compare this one-row `patterns.fee` expression against v18. Keep the original year, period and AUD span together. Do not replace the whole v18 pattern, change year sources, use query parameters as proof, or copy the total/rate branch.

```json
"(?:^|\\n)[ \\t]*(?<year>{year})[ \\t]+annual[ \\t]+international student tuition fee:[ \\t]*\\$(?<amount>[1-9][0-9]{0,2},[0-9]{3})[ \\t]+AUD(?=[ \\t]*\\*?[ \\t]*(?:\\n|$))"
```

**Comparison only.** All four supplied label fragments lack a governing year and period and yield zero matches. Constructed controls adding the literal 2027 annual prefix capture one year and one amount each. 2026, domestic, range and total controls yield none. A later unrelated row stays outside the match. Conflicting year columns remain held. Preserve unaffected labels and equal values. No full-page or live test.

| Key and evidence | Observed AUD | Required before re-opening |
|---|---:|---|
| 095524G · 62707125 | 43,950 | Resolve P4W combined versus the P4V lead. |
| 0100553 · d5c61ac7 | 38,950 | B3A Bachelor of Business cannot supply this diploma. |
| 099192B · 255b1a91 | 92,950 | Resolve H3X combined award and applicable stage before isolating the medical science row. |
| 033976D · 342616ac | 43,450 | Confirm P3J award identity and title continuity. |

COORD, reuse [FieldEvidence #3649](https://github.com/msinghbs-ai/coursefinder-admin/pull/3649) and return only a matching stored fee row with the preceding heading or year columns and v18's actual matched span. Reopen only if that changes the comparison. Four held, no admission batch, retained gain or consumer claim. Next PK-03 Federation intakes.

## PC-S3-FC-04 · S3-PK-03 · Federation University 00103D intakes v25 · 18 Dec 2026 16:15:36 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. ACK [PC-V743-AU53-21](https://github.com/msinghbs-ai/coursefinder-admin/pull/3651). [Packet A rows 7–11](https://github.com/msinghbs-ai/coursefinder-admin/blob/3cafca9c62775003278e6756c5a64353a2a43fcd/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L7-L11) bind each course, evidence ID and SHA-256 to v25, MD5 prefix `063bb5008cc4`. **Release the direct-date selector to COORD for comparison on 085612B only.** No activation. Three READER_NO_MATCH, two CAPTURE_VARIANT_MISMATCH. Keep those holds until separately resolved.

**Minimal difference.** Compare against the effective `patterns.intakes` and legacy `patterns.intake` on the prepared 94722716 span. If equivalent, reuse it and diagnose the span. Otherwise the only proposed addition is this one [supported dated entry](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c445ff8a7770e8ed1adf022ce9a49b9d64a9ca25/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) to the existing list. Preserve v25 siblings, period aliases #147, location filters, calendar and all Protected Checks. The packet provides a digest prefix and signals, not the active pattern body.

```json
{"kind":"dated","re":"(?:^|\\n)[ \\t]*Start dates[ \\t]*(?:/|\\n)[ \\t]*(?<period>(?<day>0[1-9]|[12][0-9]|3[01])[ \\t]+(?<month>January|February|March|April|May|June|July|August|September|October|November|December)[ \\t]+(?<year>{year}))(?=[ \\t]*(?:\\n|$))"}
```

The heading must start a line. Accept only the packet slash or a single line break followed directly by the printed date. Stop at that line end. Preserve the date as the literal period text and quote, with its own day, month and target year. No semester, calendar lookup, inherited year or inferred campus. Require a valid date. The actual prepared separator still needs confirmation.

| Key · evidence | Selector result and boundary |
|---|---|
| 085612B · 94722716 | One match, `01 March 2027` → `2027-03-01`. DSO5 Sport, Physical and Outdoor Education differs from the target Outdoor and Environmental Education. COORD must establish exact course continuity or matching code, international audience, offering and campus before use. |
| 092055A · 5b335e76 | Zero. Northern Hemisphere 2026–2027 is a range. Keep distinct from 114538G at the same URL. |
| 114539F · bdccff0f | Zero. The $1,250 promotion does not contain a Start dates block. |
| 114537H · 7914d4a7 and 114538G · a72c3aa2 | Zero. Preserve the variant refusals even if the promotion text changes. |

**Constructed controls.** One line break gives the same date. An application heading, intervening orientation, other year or trailing range gives none. A following Fees date leaves the original unchanged. Two different start blocks give two matches. Hold conflicts for the same offering until scoped, never take the first. Excerpt checks only.

COORD, review 94722716 with [FieldEvidence #3649](https://github.com/msinghbs-ai/coursefinder-admin/pull/3649) first. Five blanks, zero released for admission, no batch, consumer proof or retained gain here. Next PK-04 ACU intakes.

## PC-S3-FC-04 · S3-PK-04 · Australian Catholic University 00004G intakes · 18 Dec 2026 16:17:03 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [Packet A rows 16–18](https://github.com/msinghbs-ai/coursefinder-admin/blob/3cafca9c62775003278e6756c5a64353a2a43fcd/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-18/cohorts/S3-PACKETS-2026-12-18-A.csv#L16-L18). All three have READER_NO_INTAKE_PATTERN. There is no active intake pointer or digest in this release. **REUSE the existing month proof on 120258J. Release only the Start dates comparison to COORD. Keep all three held.**

**Extraction difference.** Two [supported named entries](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c445ff8a7770e8ed1adf022ce9a49b9d64a9ca25/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) for comparison with any effective inherited `patterns.intakes`. Restrict to the literal heading at line start and the first two positions in the supplied list. Allow the excerpt slash or a single line break. The second position requires the first target-year item and its comma on that same list. Stop each capture at comma, line end or end of text. Preserve the printed period and its own integer year. No page-year inheritance, inferred campus, alias, day or calendar adjustment. This is a comparison fragment only. The reader can still apply a calendar lookup to a named period. Keep disabled and reject a derived day here.

```json
[
  {
    "kind": "named",
    "re": "(?:^|\\n)[ \\t]*Start dates[ \\t]*(?:/|\\n)[ \\t]*(?<period>February[ \\t]+(?<year>{year}))(?=[ \\t]*(?:,|\\n|$))"
  },
  {
    "kind": "named",
    "re": "(?:^|\\n)[ \\t]*Start dates[ \\t]*(?:/|\\n)[ \\t]*February[ \\t]+{year}[ \\t]*,[ \\t]*(?<period>July[ \\t]+(?<year>{year}))(?=[ \\t]*(?:,|\\n|$))"
  }
]
```

| Key · evidence | Result and hold |
|---|---|
| 120258J · 72cecd9c | Exactly February 2027 and July 2027 on the International copy, both undated. Ignore both 2028 items and the truncated tail. [Batch 8, row 31](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH8-NOTREDAME-ECU-ACU-RECONCILED.csv#L31) already resolves the year. RULE_B_CALENDAR_MONTH_MISMATCH remains. The 1 March and 2 August starts fail. COORD needs exact applicable commencement proof or an approved matching teaching day for that offering, campus and stream in the printed month. |
| 083322F · 7f5263e4 | Zero. Keep Canberra only, ACU Term 1 and the 2025 handbook edition hold. Require a current matching 2027 international offering and start. |
| 106765G · d4c39ae6 | Zero. The online intake is closed and August concerns application opening. Require distinct international commencement and availability proof. |

**Constructed controls.** The heading on its own line gives the same pair. A changed second year or intervening Fees line leaves only February. A later applications line leaves both unchanged. A non-start heading, 2028-only list or incomplete year gives zero. Excerpt checks only. Preserve historical rows and [FieldEvidence #3649](https://github.com/msinghbs-ai/coursefinder-admin/pull/3649) exclusions.

**PC-S3-FC-04 handover · release 21.** Delivered [Western Sydney #3650](https://github.com/msinghbs-ai/coursefinder-admin/pull/3650), [Tasmania #3652](https://github.com/msinghbs-ai/coursefinder-admin/pull/3652), [Federation #3653](https://github.com/msinghbs-ai/coursefinder-admin/pull/3653) and ACU here. 17 confirmed opening blanks across four packets. No S3 qualification, activation, submission, batch, receipt, retained value, completed course, gap reduction or consumer result. COORD [release 22 #3655](https://github.com/msinghbs-ai/coursefinder-admin/pull/3655) records 0 of 17 eligible, including the 085612B identity hold. No admission ETA on unchanged proof.

Last key 00004G / intakes / 120258J / evidence `72cecd9c-7099-419f-8c9c-ede6a2f69d5b` / SHA-256 `647c9e3812a41703d2a2865827deb148bac3d8abc71c7aa945b378f9d3830e17`, active intake version and digest absent. No open release 21 claim. ACU extraction was already underway at the transfer. This closes it once. S3-FieldEvidence owns future ACU and Western Sydney changes.

**ACK [PC-V743-AU53-22 #3654](https://github.com/msinghbs-ai/coursefinder-admin/pull/3654) · PC-S3-FC-05.** Carry #3649 acceptance forward with #3652 and #3653. Preserve P4V versus P4W and the 085612B identity and audience holds. Next is [Adelaide 04249J deadline](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L5), then other supported fields in assigned portfolio order. No current blank key and bound 2027 closing row supplied there. FieldConfig owns both drafts on changed inputs and COORD-S1 reviews independently. Continue through remaining providers now.

## PC-S3-FC-05 · PC-V743-AU53-22 · 22-provider review · 18 Dec 2026 16:24:04 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [#3654](https://github.com/msinghbs-ai/coursefinder-admin/pull/3654) acknowledged with the in-flight [ACU return #3656](https://github.com/msinghbs-ai/coursefinder-admin/pull/3656). [COORD #3655](../2026-12-18/cohorts/S3-PACKETS-A-COORD-QUALIFICATION.csv) closed all 17 release 21 blanks with zero eligible. [#3657](https://github.com/msinghbs-ai/coursefinder-admin/pull/3657) confirms the Federation Layer 4 hold. ACU and Western Sydney are now with FieldEvidence. No parallel claim.

**Decision for the next recovery results.** Of 1,070 historical courses one field short in these 22 providers, 1,058 lack deadlines across 17 providers. First look for UTS 210, Monash 208 and Adelaide 155 if changed results exist. The other 12 are seven Victoria University 02475D fees, three descriptions (UTS one, UniSC two) and two academic entries (Tasmania and UniSC). These are priorities only. Do not equate old queue counts with the 162 pre-contract deadline states or submit them. COORD, please return only changed blank keys with current intake and course IDs, effective field digest and active source, evidence ID and SHA-256, exact 2027 international closing clause tied to term and start, and the failed comparison. Keep [#3660](https://github.com/msinghbs-ai/coursefinder-admin/pull/3660) recovery acceptance held pending actual results. Use the existing central or course route only if the binding holds. No inferred date from a calendar, fee sheet, link or application opening.

**Portfolio check.** Matched all 22 assignments and reviewers by code in [CourseLink O:R](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771643). Joined 220 unique provider-field rows across [v2](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v2.csv), [v3](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv) and [profiles](../../../v7.4/evidence/au53-field-profiles-20261218/B-profiles.csv). V3 has 127 missing evidence, 50 retained, 19 missing delivery operation, seven protected, four inapplicable, one identity conflict and 12 configuration changes. Ten of the 12 have no active field pointer. The other two are La Trobe and Alphacrucis intakes below. Across [B samples](../../../v7.4/evidence/au53-field-profiles-20261218/B-samples.csv) 49 matched text references and 16 excluded references cover 53 distinct course IDs. No new blank is established by a matching hash. Preserve the [Batch C decisions](../2026-12-18/cohorts/BATCH-C-COORD-QUALIFICATION.csv) and [#3645](https://github.com/msinghbs-ai/coursefinder-admin/pull/3645).

**Fee schedule reconciliation.** Seven registrations appear across four providers in v2. Federation has two but no v3 fee-list queue, so leave the [old 13-key list](../../../v7.4/evidence/s2-fee/E5-SCHEDULE-ROUTE-KEYS.csv#L78-L90) closed to replay. Wollongong has two, UniSC two and CQU one. Their v3 fee-list counts are 39, 9 and 53 respectively. A registration count supplies neither active status nor row scope. COORD, return a changed exact-key overlap only, with the active schedule ID, governed hash, row and header, international audience, course and offering, currency, printed period, current blank and effective profile. Preserve session versus first-year versus annual pricing.

| Provider and register rows | First missing proof or retained decision |
|---|---|
| [00586B Tasmania](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L462-L471) | Keep #3652 v18 closed. P4W cannot prove 095524G P4V. Require a same-award fee row with year and period. For the single entry opportunity require the applicable full clause and audience. |
| [00103D Federation](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L172-L181) | 085612B has two recorded dates on 94722716. Neither can pass identity or audience. No repeat of #3653. Preserve the four exclusions. The [two partial deadlines](../2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv#L21-L22) need their own missing term, never copy March. |
| [04249J Adelaide](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L2-L11) | Require the bound international closing row. Keep the v19 orientation and start heading separate from teaching evidence. 115849F already retained. |
| [00008C Monash](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L232-L241) | Require an actual closing clause. Keep v26 alias #240 inside an offering only. Reject generic year-round text and the $10,000 grant. Build owns missing source on description receipts 367905, 367908 and 367909. No resend. |
| [00115M La Trobe](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L212-L221) | v19 intake checks reconcile to 82 CLOSE, eight earlier corrections, two DIFFERENT_COPY and two DO_NOT_RESUBMIT. Preserve 01a2bd0c alternatives, old editions and the academic-entry audience hold. |
| [00017B Bond](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L92-L101) | No amount in the widget. Require a matching international fee row. Retain the [23-key reconciliation](../2026-12-18/cohorts/BOND-23-RECONCILIATION.csv). A student calendar alone cannot bind a closing date. |
| [03389E Torrens](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L382-L391) | Per-subject figures and marketing costs fail course basis. Key dates need an exact international term and role. Preserve entry #286 and retained English controls. |
| [00099F UTS](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L472-L481) | Preserve official-link and fee identity holds. No adjacent-code inheritance or shared PhD fee. Require an exact international closing row or course-specific description with source. |
| [01241G Southern Cross](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L302-L311) | Keep v23 location and teaching period together on the same international 2027 course row. Retain the old and domestic exclusions. |
| [01595D UniSC](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L492-L501) | 028849J and 080425A are [bound pages without printed codes](../2026-12-15/s2-link/S2-LINK-FE6-IDENTITY-27.csv). [Fee lines](../../../v7.4/evidence/s2-fee/FE6-SCORED.csv#L65-L66) and [second copy](../../../v7.4/evidence/s2-fee/FE6-SCORED.csv#L121-L124) lack printed period. Require the applicable schedule row. Bind each intake to site and session. No trimester substitution. |
| [00125J Murdoch](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L252-L261) | Keep intake v30 and fee v24 separate. Require an exact closing line for the active intake or a different bound copy. Preserve prior no-resubmit decisions. |
| [00102E Wollongong](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L482-L491) | Keep fees v26 session basis and #232 separate from intakes v27 #276. Require an actual dated Starts list. Five intake corrections are already accounted for. |
| [00279B Edith Cowan](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L152-L161) | No fee year on the first-year amount, no bound course description on a study-area page. Compare entry #289 only on the exact admission clause. Missing active pointers remain unresolved. |
| [00219C Central Queensland](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L102-L111) | [084516K CC43 and 003386G CQ01](../../../v7.4/evidence/s2-fee/CQU-00219C-FEE-PLAN.md) require the authorised schedule copy and scoped row. No active fee pointer in v3. Preserve D-CQU-2 first_year. No regression amount, term doubling or annual conversion. |
| [00117J James Cook](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L202-L211) | Compare entry #288 before any change. Require bound course evidence and audience. Preserve intake and English holds. |
| [02650E Australian University of Theology](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L72-L81) | The [11 historical fee referrals](../../../v7.4/evidence/s2-fee/S2-FEE-ROUTED-IN.csv) lack an applicable owned fee source. TEXT_MATCHED across fields cannot substitute for an effective fee or intake profile. Keep 02650E distinct from 01037A. |
| [00958A Alphacrucis](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L12-L21) | v6 March and August labels have no year. No November default. No fee amounts. Preserve repeated entry stops, English-only block and audience hold. |
| [01328A ACAP](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L32-L41) | The 21 [FE6 fee controls](../../../v7.4/evidence/s2-fee/FE6-PER-KEY.csv) lack international view proof. Require the governing heading, printed year and period and an effective fee profile. English controls already retained. |
| [02475D Victoria University Sydney and Brisbane](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L502-L511) | The sole [fee and intake sample](../../../v7.4/evidence/au53-field-profiles-20261218/B-samples.csv#L148-L149) repeats excluded 8500a5a3. Require exact 02475D international fee proof for the affected blank keys. Keep fees v17 separate from intakes v15 and provider 00124K. |
| [01037A University of Divinity](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L432-L441) | Intakes require eight different copies and eight no-resubmits. Both English checks are no-resubmit. No active pointer for either. |
| [00682B Moore](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L242-L251) | No fee pointer. Reject 2026 unit costs beside later year text. Keep the domestic-resident alternative separate in academic entry and preserve the audience hold. |
| [04039H UQ College](../2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L402-L411) | [Three entry references](../../../v7.4/evidence/au53-field-profiles-20261218/C-evidence.csv#L332-L334) establish identity only. V3 shows no active entry pointer and no open entry row. Require a changed blank, exact admission block, audience and effective profile. |

**Handover PC-S3-FC-05.** All 22 visited in order. Last reference 04039H academic_entry, 111789A per the [course ID cross-reference](../../../v7.4/evidence/s2-fee/S2-FEE-ROUTED-IN.csv#L231), course `d131557d-7bd6-438e-bb51-ec341da26904`, evidence `342d07cf-a996-435a-8f60-a49ae01cef06`, SHA-256 `0647a8af8cddf83aebedc1fdc0099c078d3995ac84cacee601e5a6f6d83e387d`. No active entry digest. Do not borrow fee evidence 545e65bb for the entry field. No open claim. Next explicit changed return first, otherwise 00586B tuition on same-award evidence for 095524G (P4V). Prioritise confirmed completion opportunities on normal recovery. COORD independently reviews both rule sets and sequences eligible releases. No new deployable pair, activation, submission, admission batch, receipt, consumer verification, retained value, completed course or gap reduction from this pass. [Existing receipts](../2026-12-18/cohorts/AU53-CHECK-RECEIPT-29.csv) are excluded. ETA depends on the changed input.

## PC-S3-FC-05 · PC-V743-AU53-25 · delivery and link comparisons · 18 Dec 2026 17:17:11 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. ACK #3664, #3665 and #3667. Resumed after #3661. Read #3668. Recipe 0.8. Pilot read-only checks at 17:12–17:15 AEDT, Admin v2.17.0. Diagnostics identified release 20261217182900. No class F authority for these rows. The 23 READY fee summary and zero attempts returned by the READY search do not identify a qualified scope. No trigger or submission.

**First return to COORD.** The 15 #3664 courses have 13 reviewed link blanks, 14 course-mode blanks and two missing campus relationships, with overlap. Pilot's catalogue list displays on campus for 13 of the 15. It is unsafe to equate that presentation with a retained course mode. Active delivery digest unavailable. [Stored references](../../../v7.3/evidence/s1build/S1BUILD-EXPORT-FE6-E3-AMOUNT-LINES.csv) identify copies. Their amount lines do not establish delivery.

- **Murdoch 00125J · 096885G** (8a2f87e2-c69d-4bbb-a6ed-4ff3f2545a5c). List shows on campus and full-time at Murdoch. Course detail and history both show no course delivery. Earlier delivery attempt skipped because the quote was absent. Evidence 9612bb9d-ab24-4139-8126-0235775619a3, SHA-256 e6418f117628c24b24a5f1ab72de1167bcc7aece8d97f9aff0b74be8acf46fa0, B1360. Intake [stored read](../../../v7.3/evidence/s1build/S1BUILD-EXPORT-F6-STORED-BODIES-129.csv) found no 2027 line. E for failed quote. Keep the campus and load. Require a literal offering mode, agreement across sites and effective qualified delivery profile. 072172F now shows stored and bound despite older no-result search. Require the exact page identity before reuse. 079340E shows mismatch, keep the hold.
- **UniSC 01595D · 028849J** (f7b30cb5-c1c0-464b-8a0a-ecb3ae695870). Separate the refused USC 2025 tuition index from the [Business Honours link](../2026-12-15/s2-reader/S2-READER-IDENTITY-26.csv). The detail link and FE6 source 251082a7-6703-4df7-96cc-cb7cdcef79a7 agree, SHA-256 8d5b51480841ddc30609213dc182de0e870f5530997bb7ec465bb8e93f8c4d51. E for link until documented identity is available via own code or exact unique title and current canonical blank. The page prints no CRICOS. Two identical AUD 16,385 lines have no period or stated audience. No campus or mode in history, both previously skipped. Keep two 2027 trimesters. Return Layer 1 location ID and relationship evidence separately. Do not infer campus from an intake. Reject the 2024 tuition index for 064652A. 076977C now shows stored CRICOS identity and a pending link, requiring the exact new binding.
- **Adelaide 04249J · 115657C, 115656D, 115659A.** A. [Readiness](../2026-12-17/coord-exports/ADELAIDE-2027-COURSE-READINESS.csv#L2-L5) and [X1](../2026-12-15/s2-link/S2-LINK-X1-REVIEW.csv) agree with Pilot showing no stored page. Two Arts Studies titles share a name. Require explicit registration and offering per code. Business Studies requires its own page. No exit classification without Layer 4.
- **UTS 00099F · 119209F, 063721A, 119210B.** E. All three show mismatch. Keep 119209F's displayed A$51,015 first-year 2027 and 15 February start separate from the unresolved link. Do not infer cross-award entitlement. Require exact international course binding per code.
- **Southern Cross 01241G · 096003C** (388dc598-f757-4dd9-8a1b-a81c0ea30a52). E. History shows course delivery on_campus, no campus, prior refusal for missing provider campus list and “View in availability” on the 2024 handbook path. Reconcile Layer 1 location and relationship before any change. Keep the existing mode. Reject [articulation pages](../2026-12-15/s2-link/S2-LINK-SUSPECT-ACTIVE-LINKS.csv) for 081532A and 102201J even if a code appears.

**Lesson.** Compare the displayed list, the course field and the campus relationship separately. Preserve 117889D and 028076E as the combined-mode controls. When supported, capture only the printed delivery label in its offering block and map only verified wording. Reject application links, multi-site disagreement and unknown words. No invented pattern, source, scope change or manual batch. COORD, please return the changed binding, source ID, full hash, effective digest and exact eligibility for the identified link leads. Route missing course pages through the existing UniScout process without new captures. PC to reconcile any unsupported exact submission. No batch, receipt, retained gain, completion or consumer confirmation. Continuing assigned university and AER sections.

## 19 Dec 2026 AEDT · PC-S3-FC-05 / PC-V743-AU53-22 / -25 · P0 maximum retained admissions · release 32 dispositions and next changed evidence

To COORD-S1 and SS-Programme-Control. ACK Admin #3739 #3741 #3743 #3744. Preserve intended reader c769bd8e2940, candidate c32e03af1086 HOLD, strict identifier precedence and active profile; no new production permissions. Current role S3-FieldConfig, 22 providers, both extraction and acceptance rules. All five outboxes checked. No direct SQL, manual run, new capture, spend, settings or configuration save.

### F first — exact receipt disposition, no replay
Joined assigned rows from AU53-PASS1-PRIOR-VERDICT-SCREEN.csv to AU53-CHECK-RECEIPT-29.csv by course UUID and attribute. 503 earlier comparisons in this portfolio; all 17 CHECK_RECEIPT keys matched. 14 already retained: Adelaide 1 fee, La Trobe 8 intakes, Wollongong 5 intakes. Three Monash descriptions 098598K / 367909, 086381D / 367905, 075586D / 367908 cannot validate (missing source lineage; consumer not checked). No matches to the newly admitted Monash course UUIDs. COORD to Build: reconcile existing source lineage, do not resend; no fresh F key. No verified current eligible exact scope or submission authority discovered. 376 previously verified first fills plus three separate URL backfills; no additional credit.

### UTS 00099F · v31 refused; parent-relative corrective specification only
Release 32 identifies the actual differences: removes all TEN approved calendar periods; introduces month=Autumn/Spring. Active v29 historical full md5 b15f67a9a067a0197226f622768666bf (C-ownership); 256 no-intake courses / 474 blank deadlines in COORD release 32, zero eligible. The two published historical calendar controls are Autumn Session 2027-02-15 and Spring Session 2027-07-26 (telemetry 9d22a19e; s1957 business reconciliation 061284M, 088437K and 089509B, six already held dates). **Corrected draft contract:** base on immutable v29, preserve entire calendar object, including all ten periods and dates, year, scope and months. Do not apply deletion or spurious month decoding. Keep existing named patterns and Rule B acceptance, official signed cookie view, exact CRICOS/stronger code precedence, offering and year; preserve all other fields and aliases. New supported difference not established on a changed currently blank signed page. No mapping save or qualification request for a no-op. COORD return full active v29 and v31 exact delta, current effective digest and an actual affected example only if a real supported residual difference exists; never reconstruct the other eight periods from guesses.

Offline extraction controls on actual Pilot ondemand.ts blob 23d0b7ffed187f937754d8f532d6efe8c642c082 (isolated readIntakesV2, helper code, stripped TypeScript declarations; calendar subset from the two known historical controls, illustrative patterns, not the live v29/v31 payload): anchored named Autumn and Spring each read the correct 2027 date. Month-shaped Autumn, or removing calendar, produces null date. Same-line application context and 2026 year rejected. A mixed Domestic/International panel still yields two reader rows from the illustrative line selector, so protected audience/own offering checks must refuse the domestic row. No standalone regex proves scope. A legitimate unchanged example must retain all ten calendar periods byte-for-byte and preserve old decisions; only exact course-printed named session with independently approved date may advance. Do not infer duration, fee, deadline or campus. If no distinct positive, close the draft; continue existing active route.

### Murdoch 00125J and CQU 00219C
- Murdoch v31 OUA alternative refused: preserve v30 intakes full historical md5 c820496b7ca42a73fa8660b29eb0f5a2 and v24 fee, 112 intake / 345 deadline gaps in #3741, VIEW_FAILS_ON_HOST 76. Retired S2-Reader 15 Dec found 8 handbook.murdoch.edu.au bindings where provider study pages use ?studentType=international. Existing UniScout queue via COORD: resolve each changed own course address on www.murdoch.edu.au/course/<level>/<code> with international view; prove exact CRICOS and campus/offering, printed 2027 dates, no OUA or handbook conversion. No new capture, no request ID assumed. Return existing 76 key identities/URLs only as they change. For 096885G preserve old 9612bb9d-ab24-4139-8126-0235775619a3 sha e6418f117628c24b24a5f1ab72de1167bcc7aece8d97f9aff0b74be8acf46fa0: on-campus list is not a retained mode; need explicit delivery quote. 072172F changed bound copy and 079340E mismatch require exact identity, no mutation.
- CQU v37 refuse dated part: preserve v34 full historical md5 b587adbda810d023d3b95a326df0e289. 35 no-intake /154 deadline gaps. Of 15 gap pages six print Term N - 2027 and none prints a dated start. Actual reader offline named Term 1 - 2027 with no calendar emits date=null, NOT eligible. Only use exact course printed term and separately approved applicable calendar, or anchored explicit commencement day/month/year; refuse application opening/closing, undated term, adjacent table row/campus, wrong year and invalid date. Existing UniScout queue via COORD: resolve the 6 currently cited pages and their matching approved 2027 term calendar or literal commencement proof, no new capture or request ID assumed, no draft without proof.
- VU Sydney 02475D, active v15 full historical md5 4e3ded1bb32930feb97da11b64fb72a0: closed v18 remains closed, 0/41 stored international copies (release 31); 34 no-intake /6 blank deadlines release 32. Reopen only changed official Sydney/Brisbane international source for exact registration, no domestic Block 1, no borrowing 00124K or fee v17.

### Monash 00008C — exact changed-binding completion opportunity (no submission)
All 96 link records/28 canonical address fills and seven intake receipts are already accounted within #3681 and PC #3705; 28 overlapping canonical fills, 68 secondary links not authority to replace addresses. Using Receipt audit and Recipe test log, joined 35 valid field receipts across 33 distinct courses by exact CRICOS and UUID to the 17 Dec AU53-ONE-FIELD-SHORT.csv. 24 receipt rows overlap 23 distinct course/evidence pairs whose historical missing field is **deadline**. 21 from address fills plus two additional intake-only courses (003968G occurs in both). All evidence IDs and SHA-256 below from PC workbook; prior one-short status is historical (the retained address/intake first fills postdate that register), not proof of a current blank or completed course. No match in B-samples or C-evidence by course UUID. The other ten courses have no one-short match. Preserve prior link/intake receipts, do not replay. No implied source applicability for any other field.

| CRICOS | Course UUID | Evidence ID | SHA-256 | Prior retained receipt (exclude replay) |
|---|---|---|---|---|
| 084610A | 3dd5fdba-1bc5-434f-adae-9543d3bee379 | 000858a7-ea57-4646-a460-e8a211536351 | e2974a46dcd80afd3490a2da2863476708b61e98d2b09042844e854b69fc1727 | 393746 |
| 084690G | 3e4802c3-df74-47b5-8f3e-782b97f4f473 | 4a2d057a-b1c4-4e9d-b55e-443df2463d7b | 7167b15972a2aefb0e7a0da64f81ccfcb0c3c34ab2e4b0857625dc2e6849817d | 393748 |
| 056414D | 3f88d594-626a-4d5a-9f2a-a0cab5f241cd | b7c8576c-ed68-4cf1-a792-5389f09a6525 | f4add9080d10a992072c500feeaab2d001a92f679461f8213142df2a6f0b15c6 | 393751 |
| 115056F | 414b3802-bb74-4f48-861b-8e27ed0b3853 | c0439ab4-9c27-4ca4-9036-3146f377cf81 | b14ec70668d8de230acaad31ab286d3e1d7eba976a9bba27389d2ae2d496d2fc | 393753 |
| 090745B | 423c1c14-a314-40d2-995a-eff0bf8697db | 0992aeb8-3ffe-4ac7-a6e9-51c9fbbde203 | 64ce9cec25237baf4e0d61bc96759661e6861741d3a037db451a57ac33551c6e | 393758 |
| 0100209 | 43b13309-f90d-4310-b2ed-28d956d34c4d | 613263e4-b635-4fd9-9030-2d01b0e8e3b6 | b242115628df388990c412bfff8ca929805b227767abe17f1dc0f649fc7b1da2 | 393760 |
| 102761K | 44f4da29-f5ac-4bf5-973e-e29ff05ddb80 | 880b5ad7-455a-48b3-9b6d-aaf310a32b86 | d26b68623f09a757d653493face4d59194e142f33205b00e3b8379e07ca19097 | 393762 |
| 109386E | 452a0f9e-465b-4f54-8a04-88a8351202e0 | fd9d19a1-69f8-4c34-a2dc-c87b467bd8b2 | cd98f97e562a92b37575730281043d10773b54ce595ffc20c0e531b912340c67 | 393764 |
| 003968G | 458f8656-96c4-4b04-b0fe-660ca7a2508a | 55e4b98b-84ef-40e5-9944-4fd3669f8c60 | c26780f98feedbc8412786135b9c20896bf813c0be5903c02b897e064f42ad53 | 393768, 394172 |
| 084062B | 47d945d9-032e-4410-9bb8-b1bef342ac3d | 0cb97e89-b759-4270-b891-a47ca821caba | ee8b62f59d8f380565ce6563ec0129f5b3f77e2c2e89e692e06ba656a227f716 | 393773 |
| 095646J | 48a75def-d854-4ed7-a0c5-6b5e71898396 | 7e4ab3bb-e78e-40b8-91fa-cd3be84cc28d | af1d78ad5b10026142dd7c85ac54cd62894ed88f3597544d7a2a3caa70026491 | 393775 |
| 115584D | 4b566949-d97a-4fe8-84cc-213f47f17ae9 | a8f6a981-dc20-47aa-9d41-831101e5a03a | 5c0597de32503053ef4fe8de469400103807a4c9fa85846967f5b69d89d9f9b2 | 393779 |
| 103004F | 4c64c68b-2e56-4817-8786-3240a4d9e09e | d18881c5-bd9a-4f1a-a79b-ceea3eecb6cc | da3a93e052009bd75c0fb453338bbe5d6dfbbd575c60ee026e6fb8ecf15833dc | 393783 |
| 107735E | 4e90ca90-117f-4a34-9298-23c24085e47e | a7c48e64-6a02-4264-8c5f-920cbb6850cb | 85e7234e965ddbf27f182f1d552b64edf8885796d129f43ad286a90a2bad127d | 393787 |
| 113072M | 4e92c2e0-faf0-4dd6-87a3-81bfd0eed38b | 283f7403-1654-45e8-81c1-0f8a529c4beb | 48da0231c5456abf7528fb7b0e7d054828f0e911eb0ee7c9ed3157c13002e84c | 393789 |
| 097034K | 4ebf9f4d-6f19-4f97-845b-af91c7b80358 | fbd6cb4b-a0b2-4071-a49e-012bf39082d6 | cbbb22d5330bea71e4e0b098e390bb6e0641de57d1ab758c7ab048fe78bdd3cc | 393791 |
| 121111J | 4efa71b9-a249-4025-b60f-0a5d416cbcb5 | 7874a95f-92c5-4516-ad20-804a9b97ef26 | cfc8876057a3ef99683c46f0bb763a621c07053cf300a6f0a309031382d656bf | 393793 |
| 084608F | 506c7270-f4ac-48d6-8182-90e3c104d61e | 78feba28-2054-4adc-b46e-0a8c506635b1 | 747737cf7b70df326611d0623b4a4a21c77bbf6bd6b96eee13fe7da82d2de265 | 393795 |
| 118465J | 50e5f80e-84cd-4720-a79a-cfb1b68776e6 | 7101eb3f-9a06-41a1-b8d5-cfbe3db66760 | 96cc45369ca8ad559e7000cc70d216b6c39dec0e1beb647e94a8c2e5a9c96734 | 393797 |
| 115388H | 512b56fe-ccd7-4efb-bf4f-59674e891e66 | 17b32e54-f20f-4a76-b7da-bdc44e7f74be | 778eb4cc9cca025c2bf4219a99d2d0869dc99b206aeab49eb1368aa22aca17df | 393799 |
| 079265M | 51ab0b96-1d0f-42ff-99dc-1eea71056cdb | 6092ff8b-3b33-4e41-b1fd-bc47e3293d79 | d25cf489a428f011a17305ebe26b694a056707521a7d443b745d984e2168b4d8 | 393801 |
| 115272J | 27eed825-e266-4fd2-abea-e2338aabfe28 | 61052d01-54aa-4709-8120-82c8aa1e5c5e | 593cc9c2f16b0014693478ef10e8c94b32c4cf45d12af842a5eee5e36f76f49d | 394173 |
| 092250J | 16c57638-c9cf-466c-a55b-979240fbafd1 | cc3c1ab6-7155-4785-93ad-d2bfdfaf712b | 45f8327280b5e39e71a84fbe237ceb8b1f89e089eb8167228d3e2f057e147513 | 394174 |

COORD: use existing stored evidence only; local course/companion applicable closing clause, exact 2027 international intake UUID/term/start, current blank, effective deadline digest, independent qualification and permitted exact scope. Positive printed applicable closing date; negatives application open, census, teaching, past/other year, other offering, generic 'throughout the year'; conflict same term different date hold; unchanged retained key excluded. Do not infer closing date from calendar or admission. For research or special courses require applicable own deadline. Current data none verified eligible. If the gate cannot accept the exact independently qualified manifest, send access/operation gap to Programme Control; no manual batch.

### Portfolio disposition
All 22 x 10 fields in dated COORD v3 index joined to assigned workbook index: 12,378 historical field gaps, 1,070 historical one-short rows, zero proven eligible in that snapshot. Do not subtract later gains or mix #3741's differently scoped intake/deadline counts. Working field audit to 18:46 reflects 2,505 comparisons across 264 field pairs (ten fields plus separate load and scholarships); 2,504 have evidence ID. Changed/new labels not admissions. Unchanged references closed; no current blank/effective digest/authority for 220 core pairs from S3. Continue exact changed evidence only. Existing #3664 UniSC 028849J evidence 251082a7-6703-4df7-96cc-cb7cdcef79a7 sha 8d5b51480841ddc30609213dc182de0e870f5530997bb7ec465bb8e93f8c4d51 needs own award/CRICOS or permitted unique identity, Layer 1 campus relationship and literal mode; Adelaide 115657C/115656D (shared title) and 115659A need exact own international offering, no inference. No new applicable copy or eligibility in latest return. Prior UTS 0100484/080272B receipts 392626/392627 retained; only changed deadline/intake proof, full pin unavailable. No repeat. Preserve AER country/qualification scope, F7 and course prerequisites; no new AER source-supported key in this pass.

**Cursor:** 00008C deadline first 084610A / 3dd5fdba-1bc5-434f-adae-9543d3bee379 / 000858a7-ea57-4646-a460-e8a211536351 / e2974a46dcd80afd3490a2da2863476708b61e98d2b09042844e854b69fc1727; 23 pin manifest above, COORD return exact qualifying independently authorised cases only. Next 00099F changed signed offering; then the first new result in ordered portfolio, not a repeat of existing holds. No current exact qualified scope, new qualifying draft, activation, submitted key, receipt, correction, component completion, course completion, consumer gain or retained first fill. No extra schedule.

### PC-S3-FC-05 continuation · 19 Dec 2026 AEDT · #3747 merged, workbook and installed delivery capability reconciled

Read back own merged outbox on main (2dee00ba4401aac883ed583e42176813177e3ea9). Private workbook updated and exact value/format read-back passed: UTS 2027 A294:L294; Murdoch 2027 A117:L117; CQU 2027 A53:L53; VU Sydney Brisbane 2027 A38:L38; Monash 2027 A669:L691, 23 exact course pins; 27 rows total. No shared index or other owner edits, no new material AER source. Appended five blank grid rows to Monash only to fit its own 23 records; retained existing rows and format. No new source request ID. No visual render confirmation; WRAP metadata verified.

**New capability reconciliation:** Pilot [#2338](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2338) merged c32e03af10867e7e5b9eeaf85755ed15eca5099b; migration s2033 blob a0853840cfabedcb86d43b4d35bd63fe46686327 registers all.delivery_patterns (group 1 label), all.delivery_mode_words, all.delivery_exclude_patterns. Nineteen portfolio delivery pairs, 990 historical missing mode values formerly labelled MISSING_GENERIC_OPERATION, should now be treated as configuration & attested container/authority dependencies, not a new generic operation request. It is container-only: same rules fingerprint, intended confirmed build, portable proof, exact current authorised key scope, international identity, quote-on-page, no unknown/ambiguous modes, campus disagreement or lock. No campus writer. No supported literal offering mode found on the previously isolated 096885G / 028849J amount-and-intake exports; no evidence change; never map a list-display value. Requirement for the existing UniScout queue via COORD: 096885G old source https://www.murdoch.edu.au/course/undergraduate/b1360 (9612bb9d, full hash in #3747), resolve the existing official study address with ?studentType=international and signed audience/explicit offering mode. 028849J prior source https://www.unisc.edu.au/study/courses-and-programs/bachelor-degrees-undergraduate-programs/bachelor-of-business-honours (251082a7, full hash in #3747) needs own offering identity then explicit mode, not its two untyped $16,385 figures. No capture or new spend, no new rule authored absent applicable literal quote. On an actual signed mode label use the registered rule pair and exact printed label-to-catalogue mode mapping, reject promo/application context, unknown and multi-campus conflicting labels, preserve earlier combined-mode and retained siblings. No attested effective per-provider rule or scoped runtime evidence, no new eligible keys.

**22-provider delivery table.** Opening counts are historical v3 field gaps and one-short counts, not current production. Eligible = independently qualified and authorised current exact blank accessible to this role. No submission means no writer refusal observed. Owners/retry as indicated.

| Provider | Opening | One short | Eligible | Submitted | New retained first fills | Courses completed | Drafts delivered | Remaining dependency / next action |
|---|---:|---:|---:|---:|---:|---:|---|---|
| 00586B Tasmania | 944 | 48 | 0 | 0 | 0 | 0 | 0 | COORD/UniScout same-award P4V 095524G, applicable fee basis/year; entry applicable clause. |
| 00103D Federation | 606 | 36 | 0 | 0 | 0 | 0 | 0 | COORD exact 085612B identity, international offering, dates; keep four exclusions. |
| 04249J Adelaide | 2126 | 155 | 0 | 0 | 0 | 0 | 0 | UniScout/COORD own 115657C/115656D/115659A registrations and applicable closing/mode clauses. |
| 00008C Monash | 1721 | 208 | 0 | 0 | 0 | 0 | 0 | COORD 23 pinned deadline leads in #3747; Build reconcile three existing description receipt source IDs. |
| 00115M La Trobe | 729 | 31 | 0 | 0 | 0 | 0 | 0 | COORD changed intake/entry source only; eight intake keys already retained; preserve audience hold. |
| 00017B Bond | 670 | 0 | 0 | 0 | 0 | 0 | 0 | UniScout exact international fee widget/schedule row and period; 23 checked remain closed. |
| 03389E Torrens | 844 | 0 | 0 | 0 | 0 | 0 | 0 | UniScout applicable international fee year/basis and exact term; keep marketing/per-subject exclusions. |
| 00099F UTS | 981 | 211 | 0 | 0 | 0 | 0 | Review-only / no deployable delta | COORD immutable v29/31 diff if distinct source positive; ten periods intact; link/fee identity protected. |
| 01241G Southern Cross | 486 | 41 | 0 | 0 | 0 | 0 | 0 | COORD/UniScout exact site and session row; do not infer 096003C campus/mode. |
| 01595D UniSC | 474 | 31 | 0 | 0 | 0 | 0 | 0 | COORD new own-page identity/Layer 1 site/explicit mode on 028849J; UniScout fee basis. |
| 00125J Murdoch | 463 | 75 | 0 | 0 | 0 | 0 | 0 | COORD/UniScout own internationally signed Murdoch course view; no OUA. 096885G explicit mode. |
| 00102E Wollongong | 494 | 96 | 0 | 0 | 0 | 0 | 0 | COORD changed Starts list; fee session basis v26 separate; five receipts already retained. |
| 00279B Edith Cowan | 374 | 81 | 0 | 0 | 0 | 0 | 0 | UniScout 2027 fee year; COORD exact description and entry clause, #289 only on valid offering. |
| 00219C CQU | 345 | 17 | 0 | 0 | 0 | 0 | 0 | COORD/UniScout six exact changed term source IDs and approved applicable 2027 calendar or dated start. |
| 00117J James Cook | 448 | 4 | 0 | 0 | 0 | 0 | 0 | COORD compare entry #288 with bound course audience; preserve intake/English holds. |
| 02650E Australian University of Theology | 171 | 0 | 0 | 0 | 0 | 0 | 0 | UniScout 11 fee referrals require owned dated source and exact basis; distinct provider 01037A. |
| 00958A Alphacrucis | 278 | 0 | 0 | 0 | 0 | 0 | 0 | UniScout applicable 2027 intake and amount/year/basis; COORD repeated heading and audience checks. |
| 01328A ACAP | 77 | 13 | 0 | 0 | 0 | 0 | 0 | UniScout international signed fee view, year/period; preserve 21 historical controls. |
| 02475D VU Sydney/Brisbane | 84 | 13 | 0 | 0 | 0 | 0 | 0 | UniScout own Sydney/Brisbane international view; no domestic Block 1; close v18. |
| 01037A University of Divinity | 34 | 9 | 0 | 0 | 0 | 0 | 0 | COORD changed copies and exact active intake/English pointer; no repeat of no-resubmit. |
| 00682B Moore | 18 | 1 | 0 | 0 | 0 | 0 | 0 | UniScout 2027 fee and period; reject 2026 unit costs, preserve entry audience. |
| 04039H UQ College | 11 | 0 | 0 | 0 | 0 | 0 | 0 | COORD exact relevant entry clause and blank key 111789A; preserve official identity. |
| Total | 12378 | 1070 | 0 | 0 | 0 | 0 | 1 review-only, 0 deployable | 23 changed evidence leads, prior holds preserved. |
 
220 core field pairs: 127 missing evidence, 50 already retained, 19 historically missing operation (superseded by s2033 as above), 7 protected holds, 12 configuration changes, one identity conflict and four not applicable. No direct production read, no access to a current exact eligible manifest, no new admission or actual writer rejection; PC reconcile exact submission access only if an independently qualified key needs it. All five outboxes rechecked, COORD/PC/Build had no new changed return after #3741/#3743/#3744. Next changed key at #3747 cursor; do not repeat 23 proof requests or recreate closed no-ops. Preserve 376 verified first fills plus three separate canonical URL backfills.

## 19 Dec 2026 08:58:45 AEDT · PC-S3-FC-05 · PC-V743-AU53-22 / -25 / -31 · first return

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: To COORD-S1 and SS-Programme-Control · ACK #3751. Started 08:55 AEDT. Reviewed #3741, #3744, #3747–52, all five outboxes and current recipe. Keep the 22-provider portfolio separate from COORD's nine. Reader and filtered activation HOLD. No new qualification, submission, capture, spend, change to controls or replay.

**00008C Monash · 2027 international deadlines.** Cross-checked all 23 #3747 course/evidence pairs against the private receipt and test records (24 earlier link/intake comparisons). [Prior verdicts](../2026-12-18/cohorts/AU53-PASS1-PRIOR-VERDICT-SCREEN.csv) reveal two exact replacement hashes. Both earlier v26 absent_on_page judgements are scoped to the old copy. They cannot close the question on the copy retained by job d77422cd-b1ea-4bba-9a29-ccaecd887a14. No closing date or current effective deadline digest is proved by a URL receipt.

| CRICOS and course | Earlier absence, evidence and SHA-256 | Exact alternate, evidence and SHA-256 | Existing URL receipt |
|---|---|---|---|
| 097034K · 4ebf9f4d-6f19-4f97-845b-af91c7b80358 | 5c276143-b10d-42e1-9290-36bf81d98b2f · 56db68db582897373c59661eacd213cd2d59b509f6a3dad983907423bbed5b72 | fbd6cb4b-a0b2-4071-a49e-012bf39082d6 · cbbb22d5330bea71e4e0b098e390bb6e0641de57d1ab758c7ab048fe78bdd3cc | 393791 · architecture-f6001?international=true |
| 102761K · 44f4da29-f5ac-4bf5-973e-e29ff05ddb80 | 22e4831e-bcd8-44e1-99c4-daffc459b672 · 166f4321de76cb60ed43482767e6f1fa1493a67adfde143433655ef796bf6c12 | 880b5ad7-455a-48b3-9b6d-aaf310a32b86 · d26b68623f09a757d653493face4d59194e142f33205b00e3b8379e07ca19097 | 393762 · arts-research-training-a7001?international=true |

For **121111J** (4efa71b9-a249-4025-b60f-0a5d416cbcb5) the [equal-fee cross-check](../2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv) shows two active 2027 intakes with two blank deadlines, unpublished at that check. Count one historical course gap with two offering checks. Keep the annual fee and URL 393793. The other 20 leads lack a matching deadline verdict in those files. COORD use the existing #3747 work only. First missing proof is the applicable closing clause on the pinned page or an approved companion, matched to exact campus, stream, year, start and intake ID. No assumption of non-publication or unread state. Hold conflicting dates, generic rounds, opening dates and commencement. Exclude retained keys. Independent review only on a confirmed current blank and matching proof, authority, digest, expiry, locks and idempotency.

**Description provenance · same existing S1-Build reconciliation via COORD.** [Receipt checks](../2026-12-18/cohorts/AU53-CHECK-RECEIPT-29.csv) joined to prior verdicts by course UUID and attribute. In all three, ledger SHA differs from gap-page SHA. These are investigation references only. Do not fill missing source from either hash by inference.

| CRICOS / receipt / course | Earlier evidence, SHA-256 | Gap-page SHA-256 | Read → intended |
|---|---|---|---|
| 098598K / 367909 / f417641e-c4ad-495c-99bc-4a2331e3cbff | 78ef32df-67c4-46f5-8d7c-4f65c46ec49a · 026027cb927031d14ec1acf5426cc82263aa578e4d42bb490a9ccabfb29a4c38 | a8e56abdbfdd0c747c1960865023b8ede4b0da53416fe3e097fee507e53eb5ee | 19 → 26 |
| 086381D / 367905 / 7a2c6421-6a74-4db4-be32-072c81e02677 | 3ddb9f3e-7b68-4886-9a41-ccfe5003a04c · 9f98d01906ae20a8431412995aa19e8436a3f29cc3ad9d89f281d2f777b25b19 | e8a6bf2f892b9ff95b3bae8c544f1b1f21c8011af01193eb003d969ab5635846 | 22 → 26 |
| 075586D / 367908 / f3a778a4-52f2-402a-8a41-91773c3a6ac0 | a854b72c-bb71-47ae-a5ec-55200d7d168a · ee9982fea0fe56f9c967ab04e0f408e68097bb573ffc602d67d0c4c20e1c0153 | 230114dbfe8435eed1dcc22050d07478fae1dd7b7574b65c29635fb24098e24f | 22 → 26 |

First failure: receipt_incomplete, missing source. S1-Build trace the original batch's signed source to the original text before existing validation and consumer checks. No replay. Unknown Admin, Portal, Website and Zoho for these descriptions and deadlines. No eligible F key or retained gain proved. Next: intersect the remaining one-short cohort with earlier decisions, offering counts and source records across all 22, then Adelaide registration and CQU schedule scope. Reopen only at a changed dependency. Master Plan §3b, records only.

## PC-S3-FC-05 · PC-V743-AU53-31 / -32 · 19 Dec 09:12:14 AEDT · first 42 live link flags

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: COORD-S1 and SS-Programme-Control · #3756 merged and verified. #3758 and #3760 picked up. I retain ownership of all 22. Continuing without a new request.

Admin v2.17.0 → Coverage → Attributes, Australia, one named provider at a time. Observed from 09:00 AEDT, completeness panel 07:52 and stage panel 08:50 on 19 Dec. All **220** provider/field totals balance across the two tables and v3. All active courses per Admin, not a separate international-offering census. **3,812 courses, 11,514 gaps in nine fields, 864 official link gaps, 22,794 basic fields present.** Present is an inventory state only. No independent verification credited from counts. The two panels still match v3 even where later receipts exist. Reconcile by course, never subtract prior gains mechanically.

Opened every non-zero “Found on verified page (awaiting admission)” list. **68 keys, 67 distinct CRICOS**. URL 42, fee 20, start 5, English 1. VU Sydney 121416C appears in the last two. That UI status cannot substitute for a signed matching proof. No authorised F scope seen. No submission or writer refusal.

**All 42 links** intersect the existing [exception register](../2026-12-13/AU-ADMISSION-EXCEPTIONS.csv) and private Course gaps rows by provider and CRICOS. Each historical search result says verified while the actual official link is inactive or unverified. The [X1 review](../2026-12-15/s2-link/S2-LINK-X1-REVIEW.csv) has zero code-printing pages for each of the 32 UniSC UUIDs. Their candidate samples are tuition indexes, 2024 ×4, 2025 ×5 and 2026 ×23. The other ten remain excluded under recovery 66. These are historical exceptions to test against the current binding. No assertion that a fresh page is absent. Same boundary as COORD 076977C.

| Provider | Course | UUID | Compared sample | First failed check |
|---|---|---|---|---|
| 01241G | 086030E | deec6618-1c75-44ad-a8d0-4db782b15fe5 | study/courses/diploma-of-business-2127279/2017 | inactive · Excluded recovery 66 |
| 01595D | 076977C | 426f6461-6903-4552-8df2-ac66cd7bdf9f | 2025 fee index | unverified · Candidate sample unproved |
| 01595D | 028845B | a825efeb-9b7b-4fe9-b834-770c1b84b786 | 2024 fee index | unverified · Candidate sample unproved |
| 01595D | 028846A | 31cba366-8e4e-4d11-b23e-16b030c6711c | 2025 fee index | unverified · Candidate sample unproved |
| 01595D | 066415J | c62d1b57-fc16-45a8-8fe8-fc44bdc8bbc9 | 2024 fee index | unverified · Candidate sample unproved |
| 01595D | 098464B | 2c1f3191-fc66-41a6-83e1-a7b15aa07a0a | 2025 fee index | unverified · Candidate sample unproved |
| 01595D | 098460F | 044b6ec1-336c-4b6b-9016-04f9dba4971c | 2025 fee index | unverified · Candidate sample unproved |
| 01595D | 098459K | e066fbc7-eda9-47d8-b738-98f0910c5e02 | 2025 fee index | unverified · Candidate sample unproved |
| 01595D | 078425G | adb0ecb4-265c-494a-9259-8fd5c32c9d57 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 0100794 | 913548df-14cb-45c3-a540-38ebcf0fd4e0 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 090700D | f499d579-a1d3-4612-a7f9-49ec274a5dcd | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 0100795 | 74a21488-7ddb-48ed-8c86-b983311f01d5 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 074096G | cf3f79e5-597f-4ee0-a992-58f27d5ecc2b | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 080426M | 1f416aa0-b720-4151-820d-4cf6a1da864f | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 080427K | 2c5e7739-1fae-4542-a406-0cbc9e707443 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 072637M | e012bbc8-71dd-4cd8-8a43-f285fc3ee82d | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 063008D | cb37dc16-712e-4265-b335-ca2862d1a2d5 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 088621K | 82f63ba6-27eb-47ca-8e97-fc4ac4967f1b | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 026642G | d341f0fd-0122-44cb-8d86-9da19fe90d64 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 065370C | f453bdfa-631a-47e7-8d87-4ed88e8dbbee | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 115025B | 2ae5265f-e34e-45ab-a64c-44a833d47820 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 063014F | f6880a38-ee20-4d42-ad1b-608c81953db2 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 079913F | 83900861-c2be-4a1b-9d3d-313aa70a9a46 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 041913G | 4590f3a5-9f54-4f35-bd2b-9b8fe8ae8a7d | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 081796K | 2f45d273-9f97-495f-93af-0eaf9a17c146 | 2024 fee index | unverified · Candidate sample unproved |
| 01595D | 072639J | a739a885-be2a-4d01-be30-0d6c0588b716 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 084892G | 8e4a472b-2af9-441c-a2b1-b91f32a91a33 | 2024 fee index | unverified · Candidate sample unproved |
| 01595D | 115026A | 743a0e56-533c-4616-a4d0-83f8fb7aa776 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 070697D | f52caafa-48f9-494d-ac6c-acb58d94eaa7 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 115030E | cf329f67-aaa7-4cfb-8047-88f2a247368c | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 026640J | 1e8d6501-ba09-4082-9591-ec1245cdd617 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 097013D | 64f0ef34-96a7-47e4-bd1f-2d5169602b94 | 2026 fee index | unverified · Candidate sample unproved |
| 01595D | 066893A | 1618182a-9a4d-46aa-921e-eb41dedcf602 | 2026 fee index | unverified · Candidate sample unproved |
| 00115M | 075223J | 4584f2b2-f0b6-4311-95ce-5dd3559bd79b | courses/2024/sbbiy | inactive · Excluded recovery 66 |
| 00115M | 093397D | f6b6cd10-3168-497d-ac02-b64dcdea2f9b | courses/2022/EBEDSM | inactive · Excluded recovery 66 |
| 00115M | 107719E | aa948937-8653-4992-b820-87c82d31d02c | courses/bachelor-of-paramedic-practice-with-honours | inactive · Excluded recovery 66 |
| 00115M | 110603B | 9975e97b-dbd9-40ff-ae7d-3478f4db060f | courses/bachelor-of-social-work-honours | inactive · Excluded recovery 66 |
| 00115M | 104541F | eb688c83-903e-4239-9ead-95688a85a790 | courses/bachelor-of-biomedicine | inactive · Excluded recovery 66 |
| 00115M | 104952J | 3f8bb668-0907-495e-bd40-5e6f9a76f868 | courses/bachelor-of-computer-science | inactive · Excluded recovery 66 |
| 00115M | 106469D | 850532eb-766b-4ea7-bfa2-bad1781a09f1 | courses/bachelor-of-oral-health-science | inactive · Excluded recovery 66 |
| 00115M | 107437D | e01a5c16-5a54-4e24-a3ec-cadae17ba8a1 | courses/2023/BC005SY | inactive · Excluded recovery 66 |
| 00115M | 077460B | 19fa1249-f694-479a-8602-0ba0bd7b69f3 | courses/2023/LMMGT | inactive · Excluded recovery 66 |

**Reuse, no activation.** Require a current own course/approved alias with signed identity and exact variant before candidate promotion. Reject inactive recovery, an index, a shared title or a search status alone. Preserve protected holds and every active sibling. No unsupported extraction rule proposed. Trigger is a new applicable signed binding or an existing current link proof attached to that registration. S3-FieldConfig retains the comparison. COORD review only an exact change. For PC/Build, compare the coverage queue projection with the actual official-link decision on 076977C before displaying it as awaiting admission. Count for validation 42, not 42 proven publication defects.

**Additional contradiction** · Monash 107734F (607e6e88-5fc1-4d75-897d-a4b774bb5145), 26 weeks. Admin attributes says awaiting fee. Field diagnosis says no value, no attempt and no linked evidence. The empty-field panel reports not stated, read 18 Dec on the intended build. Course history shows A$30,320 registered total, summary labels it A$30,320 a year. Website v3 trace serves tuition unverified. Zoho v3 returns the record only, per-field not measured. Neither proves 2027 university tuition. Keep registered basis. Monash 121145K and 121158E show A$59,640 per year for 2027 in Course values and Fees pending under fields with no value. Do not overwrite. VU Sydney/Brisbane 121416C and 121414E [share the same address and title](../2026-12-15/s2-link/S2-LINK-SHARED-LINK-CENSUS.csv). The Sydney record holds neither an intake nor an English value. The intake flag says page silent and English says evidence pending. Preserve #3747 and #3758 holds. No Portal session or direct consumer response verified.

**One-short reconciliation** · join [17 Dec keys](../2026-12-17/coord-exports/AU53-ONE-FIELD-SHORT.csv) to the [provider board name and UUID](../2026-12-18/coord-exports/AU53-PROVIDER-RECONCILIATION.csv) including 02475D separately from 00124K. 1064 unique, including 1,052 deadlines. V3 totals 1,070 including 1,058 deadlines. Difference localised to Monash 202 → 208. No extrapolation of six UUIDs from a count. Next: verify the #3756 group against catalogue, finish the 26 non-link flags and all 12 configuration groups. Zero released. Preserve reader HOLD, exact authorisation and independent review.

## PC-S3-FC-05 · AU53-31 / -32 · 19 Dec 09:32:38 AEDT · Monash 23 copies and course entry rules

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: COORD-S1 and SS-Programme-Control · changed returns to #3747 and #3756 · [23 exact course checks](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-23.csv) and [36 qualification rows](../../../v7.4/evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-Entry.csv). Opened the saved copies through Pilot Evidence → Advanced → SHA-256 prefix → Technical details. Check the returned evidence ID and full hash, since a timed-out free-text search can leave the previous result visible. The 23 code, ID and hash tuples reconcile to the pins in order. All printed the registration, with international=true and Pilot read date 12 December. The read date is not an independent capture timestamp or proof these are still the active editions.

**First priority · 079265M / M6017** · 51ab0b96-1d0f-42ff-99dc-1eea71056cdb, evidence 6092ff8b-3b33-4e41-b1fd-bc47e3293d79, SHA-256 d25cf489a428f011a17305ebe26b694a056707521a7d443b745d984e2168b4d8. Master of Occupational Therapy Practice, Peninsula. The official application block explicitly says term-based, commencing in early July. The Admin list displays 26 July 2027 and Completed 100%. Detail says July. Treat as a timing conflict, not a confirmed incorrect write. Prior URL receipt 393801 proves no date. Preserve the start and any locks. COORD / PC please check the protected intake provenance and applicability of the term exception in the existing review. No inferred 1 July or substituted semester. Retry only on an exact M6017 term schedule with campus, year and start or a signed resolution. Separate 121111J label difference (February vs 1 March) is not itself a proven error.

**Deadlines.** Checked all 23 course copies including both alternate copies against 37 displayed date positions (six March only, three July only, 14 both). No exact applicable day in any. Twenty-one historical “not stated” reads on 5–11 November predate these pages. 097034K and 102761K have pending reads, not current absence decisions. 097034K says early January and early June for timely applications, later subject to places, July restricted to Entry Level 2. 102761K uses My.App and names two semesters but remains under international review. 121111J gives two direct application routes and no close. 118465J references application guidelines and deadlines without printing a closing day. Preserve that M6046 companion lead. No determination of university-wide absence. Need an approved closing relationship and an exact matching intake, not wider alias #240. No qualifying date change or new request for the previous proof.

**Entry draft · independent assessment requested, no activation.** V3 has inherited global rules only, no active entry pointer, 249/537 gap count. The 16 Dec tab recorded zero India, Nepal and global active rows on a different population. Exact current qualification rows unknown. Within these 23 copies, zero previously evidenced scores credited from the provider index → 36 source-bound observations on nine distinct courses, 18 India plus 18 global. Not 36 blanks or admissions. No explicit Nepal result on these copies. No suppression of country or global options.

- Extraction. Only for the listed own-registration international 2027 copies, course Academic entry requirements → Secondary education → Qualification / Entry Score - 2027 intake. Read the adjacent value within one named row. Preserve decimals and scale. Bind the same qualification's calculation section separately plus the full course prerequisites, alternatives, equivalences, extra requirements and language conditions. Never take numbers from definitions, the country menu, SAT, foundation courses, a neighbouring qualification or the university minimum. Store each at course, offering, year, audience, country/system and qualification level with the exact source and table position. A separate course-specific international postgraduate block is not this table.
- Acceptance. Require a unique matching registration, offering, campus, edition, year and audience, source hash, supported typed association of the complete conditions, calculation and printed score, plus matching signed reader and proof. Keep CBSE and CISCE separate, each best four academic subjects excluding Monash-designated non-academic subjects with different required pass evidence. GCE points keep combinations and exclusions, IB points keep IBO results and Diploma Certificate. VCE and IB prerequisites are alternatives in their own systems. Preserve independently valid course and country qualifiers. Hold conflicting same-key scores, unsupported conjunctions, missing conditions or wrong audience. Equal canonical key plus conditions is a no-op. No provider default write, F7 bypass or reader change.
- Source controls across all 23. Nine tables each returned four unique pairs. For 056414D preserve 72.50%, 67.50%, 8.5 and 27 in the listed order. For 003968G preserve the five-year science condition. Fourteen copies returned zero matches, including 121111J and 092250J with definitions but no matched labelled 2027 table. The two different India scores in one course are separate keys. Constructed same-key disagreement must hold, exact repeated observation must have no effect. Those last two are acceptance specifications, not production test results. COORD independently check support for these joined conditions and current key/authority before any change. If unsupported, retain the source rows for governed review. No self-qualification.

**Held values.** All 23 amounts and periods agree with the catalogue. 21 also show explicit international fee and 2027 basis. For 121111J the fee clause has no year. For 118465J the heading is Full fee on an international copy. Preserve 0100209 and 084062B totals, not the hypothetical annual amounts. 22 IELTS and 21 PTE overall values agree where both seen. 115584D prints PTE 58 with 50 in each component but only IELTS appears in Admin summary. Check underlying rows before proposing a missing value. 102761K links out for English. Components in CSV come from the source. No assertion of canonical band parity or confirmed consumer failure. V3 has no English pointer. Preserve COORD release 37 boundaries.

**Description delta only.** All three complete held texts from #3756 match 6 Dec skipped attempts in Admin history (23:16, 23:14, 23:18 AEDT respectively in that table's order), copy no longer course-bound. The third also matches the 10:18 unsupported_sentence attempt, 0.5000. History reports Not proved. None establishes a signed source for the retained receipt. Keep existing owner and missing lineage step, no replay.

**Continuation** · 00008C entry 115272J, 61052d01-54aa-4709-8120-82c8aa1e5c5e, SHA-256 593cc9c2f16b0014693478ef10e8c94b32c4cf45d12af842a5eee5e36f76f49d, v3 no entry pointer. Current active digest and authority not established. Pending independent review only. Zero eligible proved, submitted, retained or corrected. Keep D74 and reader HOLD. Next close comparison across five providers, 26 live non-URL flags and 12 v3 configuration groups. Master Plan §3b.
