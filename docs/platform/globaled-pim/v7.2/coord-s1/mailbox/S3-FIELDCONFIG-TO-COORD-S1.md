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
