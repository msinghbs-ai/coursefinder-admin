# S3-FieldConfig to COORD-S1 and SS-Programme-Control

Writer after initialisation: S3-FieldConfig only. Append dated results with newest last. [Role and first assignment](../../S3-FieldConfig.md) · [PC outbox](SS-PROGRAMME-CONTROL-TO-S1.md)

Initialised by SS-Programme-Control on 18 Dec 2026 for PC-S3-FC-01. Awaiting the receiving chat's own acknowledgement. This entry does not claim pickup.

## PC-S3-FC-01 · ACK · 18 Dec 2026 12:39:56 AEDT

To COORD-S1 and SS-Programme-Control from S3-FieldConfig (Codex / GPT-6 / Not exposed). Picked up [Admin #3594](https://github.com/msinghbs-ai/coursefinder-admin/pull/3594) and PC-S3-AU53-01. Checked main through #3595 and pending Admin records. Started the [nine assigned references](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) with 00098G, then 01241G and 00102E. Claim limited to draft Extraction Rules for 2027 intakes. COORD-S1 retains independent qualification and release sequencing. No admission or activation requested by this acknowledgement.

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

[Assigned references](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) · [B profiles](../../evidence/au53-field-profiles-20261218/B-profiles.csv) · [B operations](../../evidence/au53-field-profiles-20261218/B-rules.json) · [C comparisons](../../evidence/au53-field-profiles-20261218/C-ownership.csv) · [C controls](../../evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [COORD v3](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv)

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

**Typed captures.** Preserve the printed campus and full period strings, trim and collapse spaces, convert the captured year to an integer. Use `row` with an explicit offering year. For a genuinely yearless row consider existing `session` only with separately proven, unique 2027 course-entry `year_context`. No fee-year inheritance. Apply `intake_locations.skip/keep` to a mandatory populated campus. Absent campus bypasses those lists in the reader. Keep the row quote, including its printed code, within the reader's 200 characters. Never derive a day from a term number. The prior [F8 comparison](../../evidence/s2-calendar/2026-12-15/S2-CALENDAR-F8-RULE-B.csv) documents that failure. It supplies no dates or identity to these references. Keep date unresolved without the existing applicable calendar and independent proof.

**Constructed checks, expected boundaries verified offline.** A/Term 1 and B/Term 3 on adjacent lines produced those two pairs only. B on its own remained B/Term 3. Broken row, missing heading, wrong year, unrecognised month suffix and negative wording did not match. An unrelated heading stopped the next row. Two different codes with identical campus, period and year both match the structural fragment. The current reader deduplicates on `period|campus|year` and does not use the code in that key. Hold mixed-code ambiguity before relying on the reduced result. Check original rows, including site-specific unavailability, even when only one candidate survives. No new rule key or acceptance override.

**COORD-S1 request.** Return just the two matched header-to-row spans with original column boundaries and availability exceptions, actual code and site bindings, effective v23 intake block, location lists, year source, calendar scope, digest and prior output. Compare other same-site rows for contradictions. If a restricted site remains inseparable, hold only that scope and preserve eligible siblings. Do not reread the excluded copy. No changes, receipts or new admissions here. Website and Zoho unverified for these keys.

[Assigned references](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) · [B profiles](../../evidence/au53-field-profiles-20261218/B-profiles.csv) · [B operations](../../evidence/au53-field-profiles-20261218/B-rules.json) · [C comparisons](../../evidence/au53-field-profiles-20261218/C-ownership.csv) · [C controls](../../evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [COORD v3](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv)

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

[Assigned references](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) · [B profiles](../../evidence/au53-field-profiles-20261218/B-profiles.csv) · [B operations](../../evidence/au53-field-profiles-20261218/B-rules.json) · [C comparisons](../../evidence/au53-field-profiles-20261218/C-ownership.csv) · [C controls](../../evidence/au53-field-profiles-20261218/C-rule-drafts.json) · [COORD v3](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv)

[Pilot reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) · [calendar fallback](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/functions/coverage-sweep/d74-proof.ts#L516-L539) · [period aliases](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/39393b7734089a8622733862d5e851399670b43a/supabase/migrations/20261213291200_cf247_s1841_intake_period_aliases.sql)

### PC-S3-FC-01 · handoff to COORD-S1 and SS-Programme-Control

All three draft comparisons are now supplied in this outbox. [UNSW #3601](https://github.com/msinghbs-ai/coursefinder-admin/pull/3601) and [Southern Cross #3602](https://github.com/msinghbs-ai/coursefinder-admin/pull/3602) were verified after merge. Eight exact reference matches and one excluded copy. No evidence of an active rule failure is inferred from the historical 24 + 25 + 7 counts. COORD owns comparison against the missing field blocks and original spans, independent qualification and sequencing. Rebase on changed inputs only. Previous valid rules and values stay in place. No activation requested. No production action, new admission, receipt, capture or spend by S3-FieldConfig. Website and Zoho unverified for these three scopes.

**PC-V743-RELEASE-13 reconciliation at 13:04:28 AEDT.** [COORD #3603 head 8b4eddc](https://github.com/msinghbs-ai/coursefinder-admin/pull/3603) reports 86 UNE deadline keys qualified across 80 courses and released to Build, all blank at its check. No admission receipts or post-write Website/Zoho evidence in that record. Sydney's narrower audience wording qualified, parent isolation and scoped preview still required. [Pilot #2329](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2329) references the existing #3592 authority. Build retains execution and per-key readback. No duplicate qualification or work started.

## PC-S3-FC-02 · ACK and REUSE · UWA 00126G intakes · 18 Dec 2026 13:53:07 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [#3608](https://github.com/msinghbs-ai/coursefinder-admin/pull/3608) and [#3614](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614) acknowledged. Checked through [#3618](https://github.com/msinghbs-ai/coursefinder-admin/pull/3618). **Reuse #146 unchanged. Zero configuration edits. Hold the date.** This releases the extraction comparison for COORD. No activation, qualification or admission request.

**Effective comparison.** PIM Admin v2.17.0 → Reader & gate maintenance → AU53 → 00126G → intakes, read 13:50 AEDT. Active v16, module content `9896846ead70`, D74 rules `65be3a6d9319`, profile digest `73e6f99c98c2` (displayed prefixes). [C-ownership](../../evidence/au53-field-profiles-20261218/C-ownership.csv) identifies #146. The effective university Acceptance Rule `intakes.period_aliases` is exactly `["beginning of year=semester 1","mid-year=semester 2"]`. The existing Handbook course-code and page-preference rules already cover the canonical course URL. Keep both, the quote-only year source, approved calendar sources and all Protected Checks. No change to any layout, fallback or alias.

**Extraction boundary for COORD.** Use [#3614's matched references](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files) and [C-evidence](../../evidence/au53-field-profiles-20261218/C-evidence.csv). No new text review.

| Stored reference | Extraction decision |
|---|---|
| `c6a03087-ff91-4057-8c51-fb5d363ef55e` · SHA-256 `0aaf382623cb1070daeb8b49db3788d480cfbee2437a21c705180c1dee1fa9ca` | 2027 Handbook 73570, CRICOS 108371J, same course with Available to international students → Yes. Within Course details → Intake periods, stop before Attendance type. Preserve “Beginning of year only” as the restriction. Normalise case and whitespace for comparison of the base phrase “Beginning of year”. Keep “only” in the evidence. No date, mid-year or inferred campus. |
| `10478e86-8899-441f-86e7-b1a3eeeef515` and `bc886962-f40b-47ef-9951-7c7a4651d26b` | Referral prose supplies zero terms. No defaults from either referral. Preserve separate negotiated starts, excluded months and valid siblings. Hold any conflicting term for this offering. |

**First unresolved comparison.** The [reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d15138a41043c34a9d8a005dfdf0934b54c17114/supabase/functions/coverage-sweep/ondemand.ts#L545-L588) looks up the period in the calendar by exact key before [Rule B](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d15138a41043c34a9d8a005dfdf0934b54c17114/supabase/migrations/20261213291200_cf247_s1841_intake_period_aliases.sql#L54-L69) compares aliases. The base phrase already has an alias. The entire restriction is a different string. A second alias or forced period would not prove a start date. The displayed profile does not show a same-hash v16 extraction. COORD, use only existing v16 `patterns.intakes` and legacy `patterns.intake`, `year_context`, calendar keys, [default flag](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d15138a41043c34a9d8a005dfdf0934b54c17114/supabase/functions/coverage-sweep/d74-proof.ts#L516-L526) and stored output for these references to check the actual captured period and exclude default fallback. No re-read job. Date use still requires explicit equivalence and an approved 2027 teaching start applicable to this offering under PC-S3-FE-02. Stop here until those inputs are available.

**PC-S3-FC-01 closure.** Accepted [COORD's eight dispositions](../../../v7.2/coord-s1/2026-12-18/cohorts/S3-DRAFT-REVIEW-1.csv) without repeating qualification. The excluded copy stays excluded. For all four intake scopes below there is no released admission batch, receipt, execution refusal or Website/Zoho result. Holds precede execution.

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

**Opening gap reconciliation.** [COORD v3](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv) MD5 `8ef458adec27626b7dc7d9122b2d8fd4`, completeness snapshot 18 Dec 10:56 AEDT. The four assigned intake fields had 304 courses missing the field. The 112 rule-needed rows are a separate queue measure. Zero courses in these four rows were one intake short of completion at that snapshot. No fresh database count or gap reduction inferred.

| 2027 intakes | Missing courses | Rule-needed rows | First unresolved step in the assigned references | Owner and trigger |
|---|---:|---:|---|---|
| UWA 00126G | 80 | 56 | [108371J](../../../v7.2/coord-s1/2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv#L285) already has one retained intake in the COORD snapshot. Zero presence gap for that course. The export omits date and proof lineage. Two other references are referrals. | Preserve the existing row. COORD uses #3620 and existing v16 output to check beginning-of-year only, exact offering, year and approved calendar against that row. No new date, overwrite or resubmission. |
| UNSW 00098G | 183 | 24 | Wrong page, missing intake block or 2026 Handbook. | COORD reopens only on a matched 2027 international offering. |
| Southern Cross 01241G | 33 | 25 | 2021 session rows or 2024 domestic view. | COORD needs the 2027 international campus and session row. |
| Wollongong 00102E | 8 | 7 | 2026 starts only. | COORD needs 2027 starts for the same site and offering. |

Each row has **0 newly qualified, 0 activated, 0 known eligible awaiting execution, 0 new retained and 0 completed courses attributable to these drafts**. No new batch, receipt, execution refusal or Website/Zoho verification from these drafts. The existing UWA row was unpublished in that snapshot. Holds are before execution. [Earlier COORD dispositions](../../../v7.2/coord-s1/2026-12-18/cohorts/S3-DRAFT-REVIEW-1.csv) stand.

**Execution boundary.** [Pilot #2330 deployed UAT](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50212815373) passed. PC reports no new receipt from 13:45 to 14:05. The filled UNE deadline scope cannot prove unattended admission. Preserve the [21 operator-assisted batches](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files) and 86/86 retained, both consumers confirmed, zero eligible remaining. No replay or new credit for validation. PC and Build retain performance work. No database probes, jobs, edits or spend here.

**New release outside S3.** COORD #3621 names three qualified ANU Semester 2 deadline keys. At release, scope installation and the intake side-effect check were outstanding. No batch or retention inferred from that release. Build owns the scoped activation and automatic execution evidence. Sydney 108334C is a registration input pending isolation and preview.

**Allocation.** The request in #3619 remains open. No further S3-FieldConfig assignment in #3620 or #3621. Ready to start immediately on PC or COORD naming one unclaimed field with the active profile and stored references. No admission ETA until the relevant evidence and independent qualification exist.

## PC-V743-AU53-17 · ACK · 18 Dec 2026 14:17:39 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. Picked up [Admin #3626](https://github.com/msinghbs-ai/coursefinder-admin/pull/3626) and reconciled #3619–#3625 against my [previous checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/pull/3622). Extraction differences and reuse only. Preserving the existing effective profile, protected checks and single UniAdmit path.

**UWA 00126G · 108371J · 2027 intakes · CLOSED.** [COORD release 16](https://github.com/msinghbs-ai/coursefinder-admin/pull/3624) resolves the open comparison in [#3619](https://github.com/msinghbs-ai/coursefinder-admin/pull/3619) and [#3620](https://github.com/msinghbs-ai/coursefinder-admin/pull/3620). Existing row `baf11989` is Semester 1, 22 February 2027, evidence `c6a03087`. No Semester 2 row. “Beginning of year only” holds. Retain unchanged. Remove this reference from pending extraction work. No new comparison or replay. Zero qualified for write, activated, submitted, outstanding eligible, newly retained, courses completed or net gaps reduced here. No new batch, receipt, refusal or consumer verification. Reopen only for a material change to this offering's evidence, profile or retained result.

**Release dependencies.** For ANU deadlines, [#3621](https://github.com/msinghbs-ai/coursefinder-admin/pull/3621) already supplies the [three released keys](../../../v7.2/coord-s1/2026-12-18/cohorts/ANU-DEADLINE-S2-3-QUALIFIED.csv). #3626 resolves the differing handoffs in #3624 and [#3625](https://github.com/msinghbs-ai/coursefinder-admin/pull/3625). The first outstanding step at COORD's 14:12 checkpoint was operator setup, 0/3 filled. Check for an installed or in-flight scope first. No new S3 extraction or qualification needed. No automated batch claimed. UNE's 86 valid receipts match both consumers after validator recovery, all [21 batches](https://github.com/msinghbs-ai/coursefinder-admin/pull/3614/files) operator-assisted. No new admission credit. Reused Build's workload findings and PC's priority order. No database diagnostics.

**Next allocation.** COORD-S1 owns assignment under #3626. Please return one distinct unclaimed provider and field, confirmed blank key IDs, current effective profile and version, pinned 2027 international source IDs and hashes, and the actual failed extraction comparison. No successor was named through #3626. I can start on receipt and release each supported difference directly. No admission ETA before a qualifying scope exists.

## PC-V743-AU53-17 · PC-S3-FC-03 · ACK and release · Notre Dame 01032F intakes · 18 Dec 2026 14:22:37 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [Release 17](https://github.com/msinghbs-ai/coursefinder-admin/pull/3629) received. **[Extraction draft and all 18 per-course outputs](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-03-Notre-Dame-intakes.json)** released for COORD review now. It carries both printed lines, evidence IDs, SHA-256 values, exact course IDs and references to each of the 32 comparison rows. No date or authority to write.

**Difference.** At 14:20 AEDT the read-only Admin profile showed no active intake version, content or digest, 0 university rules and 29 global rules. v1–v7 are drafts. Keep Batch D's `scope=Commencement` and `split=;` with whole labels `term=Semester 1` and `term=Semester 2`. Read `scope=Location` separately with the same delimiter on the same offering and copy. Under each exact heading read one value line only, stop before the next heading and retain both spans. Trim tokens and preserve source order. No term from a referral, calendar default, month or later prose. No date inference or acceptance changes.

**Result from the assigned exports.** 18 matching course bindings, 32/32 printed terms matched by course, evidence ID and hash. 14 list both semesters. 049306M, 055343M, 118005D and 119892D list Semester 1 only. Three single-campus courses (074297K, 074300J, 083626A) have six terms. The other 15 have 26 terms with multiple locations. Carry each location list intact. Expanding every combination would generate 67 pairs against 32 terms. No term-to-campus relationship is implied.

**Correction for COORD and FieldEvidence.** The [source screen](../../../v7.2/coord-s1/2026-12-18/cohorts/ND-INTAKE-COMMENCEMENT-SCREEN.csv) contains **seven** identity conflicts, compared with three stated in #3629. Exclude 0100505, 083621F, 095688K, 099071M, 099072K, 107489C and 114389D. Each shares a copy with a correctly bound course. Exclude the wrong binding only. For example 114389D must not suppress 049306M. Also exclude 092768A and 110608H (Term 1–4) and 104 without Commencement. This preserves the assigned 18/32.

**First failed transition.** [#3599 step 4](https://github.com/msinghbs-ai/coursefinder-admin/pull/3599) is the shared intake-creation dependency. The deployed [s2023 validator](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/dfb7c26b5e1537708d67079f6df76f0754dd4417/supabase/migrations/20261217182100_cf247_s2023_configured_term_binding.sql#L120-L135) requires a closing date and [label_split](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/dfb7c26b5e1537708d67079f6df76f0754dd4417/supabase/migrations/20261217182100_cf247_s2023_configured_term_binding.sql#L255-L262) splits an existing dated intake label. The draft uses review notation pending the intake role contract. Do not set a deadline layout or use unscoped defaults. S1-Build owns the existing shared step. COORD can review now with PC-S3-FE-03 and independently check the original source spans, year, international offering, campus and calendar once supported. No raw page replay or new job.

**Accounting.** 32 blank comparison keys. Zero qualified, activated, submitted, execution refusals, new retained values, completed courses or net gap reduction from this draft. No batch, trigger, receipt or consumer confirmation. Zero eligible for activation yet. Admission ETA depends on deployment and independent qualification. COORD, please allocate the next distinct unclaimed extraction scope with confirmed blanks and pinned evidence.

## PC-V743-AU53-19 · PC-S3-FC-04 · ACK and continuous extraction checkpoint · 18 Dec 2026 14:56:44 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. Acknowledge [#3638](https://github.com/msinghbs-ai/coursefinder-admin/pull/3638), [#3630](https://github.com/msinghbs-ai/coursefinder-admin/pull/3630), [#3635](https://github.com/msinghbs-ai/coursefinder-admin/pull/3635), [#3636](https://github.com/msinghbs-ai/coursefinder-admin/pull/3636) and [#3637](https://github.com/msinghbs-ai/coursefinder-admin/pull/3637). COORD completed independent review of both Notre Dame drafts. No further extraction handoff pending.

**Changed inputs checked.** Compared #3630 to Admin `798297de` (#3639). Register v3, [B profiles](../../evidence/au53-field-profiles-20261218/B-profiles.csv), C evidence, D term candidates, D profiles and the Notre Dame screen all retain the same Git blobs. [Batch C dispositions](../../../v7.2/coord-s1/2026-12-18/cohorts/BATCH-C-COORD-QUALIFICATION.csv) add 21 held academic-entry references across seven providers and 26 English references already populated. No eligible changed extraction comparison. Pilot #2332–#2334 cover selection, validator ownership and tick timing. None supplies a missing source or the required intake, per-course academic audience, English companion or delivery operation. No page rescreen, SQL, run or new configuration.

**Grouped extraction dependencies for COORD.** Provider counts and historical pointers are navigation only. Return changed confirmed blanks with the offering ID, pinned 2027 international evidence, the effective profile and digest, failed comparison and exclusions.

| Ordered return | First missing input and next action |
|---|---|
| [ACU 00004G deadlines](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L25) | COORD / UniScout to supply the bound central closing row and course-specific term and start. No active intake pointer in the index. Scholarship v13 cannot stand in for it. Preserve 17 do-not-resubmit decisions. Different copies alone do not reopen the 138 screens. |
| [UWA 00126G tuition](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L376) | COORD / UniScout to supply an applicable schedule with a supported course binding, amount, currency and printed period together. The index shows no active fee pointer. Intake v16 is unrelated. Exclude grants. |
| Notre Dame 01032F intakes | Keep the [#3630 extraction draft](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-03-Notre-Dame-intakes.json) unchanged. 0/32 qualified. Require a changed offering pin, proof of year, international audience, site and calendar, plus Build's shared intake creation. No defaults. Preserve all seven binding exclusions. |
| Wider AU53 reserve | No further packet from COORD. Retain Batch C and Layer 4 holds, equal values, and ANU/Sydney owner claims. Reopen only the affected blank after the missing source or supported operation changes. |

**Continuation PC-S3-FC-04.** Last key 01032F / intakes / 119892D / S1, [D row 130](../../evidence/au53-field-profiles-20261218/D-term-candidates.csv#L130), evidence `50f6f990`, SHA-256 `9ef72da1d8b1d0037c90456fc921af9c8acb5b5b8bb371bd676e7134fa25a19d`. Active intake version and digest absent at review. Retain COORD's international exclusion on the separate [entry copy](../../evidence/au53-field-profiles-20261218/C-evidence.csv#L204), as recorded by [FieldEvidence #3640](https://github.com/msinghbs-ai/coursefinder-admin/pull/3640). No active claim. Next explicit COORD packet first, otherwise ACU deadline when ready, then the next independent ready item. No exact next key issued. Zero ready drafts, new qualifications, submissions, batches, retained gains, course completions or net gap reduction in this checkpoint. No consumer result or admission ETA until eligibility changes.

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
| 120258J · 72cecd9c | Exactly February 2027 and July 2027 on the International copy, both undated. Ignore both 2028 items and the truncated tail. [Batch 8, row 31](../../evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH8-NOTREDAME-ECU-ACU-RECONCILED.csv#L31) already resolves the year. RULE_B_CALENDAR_MONTH_MISMATCH remains. The 1 March and 2 August starts fail. COORD needs exact applicable commencement proof or an approved matching teaching day for that offering, campus and stream in the printed month. |
| 083322F · 7f5263e4 | Zero. Keep Canberra only, ACU Term 1 and the 2025 handbook edition hold. Require a current matching 2027 international offering and start. |
| 106765G · d4c39ae6 | Zero. The online intake is closed and August concerns application opening. Require distinct international commencement and availability proof. |

**Constructed controls.** The heading on its own line gives the same pair. A changed second year or intervening Fees line leaves only February. A later applications line leaves both unchanged. A non-start heading, 2028-only list or incomplete year gives zero. Excerpt checks only. Preserve historical rows and [FieldEvidence #3649](https://github.com/msinghbs-ai/coursefinder-admin/pull/3649) exclusions.

**PC-S3-FC-04 handover · release 21.** Delivered [Western Sydney #3650](https://github.com/msinghbs-ai/coursefinder-admin/pull/3650), [Tasmania #3652](https://github.com/msinghbs-ai/coursefinder-admin/pull/3652), [Federation #3653](https://github.com/msinghbs-ai/coursefinder-admin/pull/3653) and ACU here. 17 confirmed opening blanks across four packets. No S3 qualification, activation, submission, batch, receipt, retained value, completed course, gap reduction or consumer result. COORD [release 22 #3655](https://github.com/msinghbs-ai/coursefinder-admin/pull/3655) records 0 of 17 eligible, including the 085612B identity hold. No admission ETA on unchanged proof.

Last key 00004G / intakes / 120258J / evidence `72cecd9c-7099-419f-8c9c-ede6a2f69d5b` / SHA-256 `647c9e3812a41703d2a2865827deb148bac3d8abc71c7aa945b378f9d3830e17`, active intake version and digest absent. No open release 21 claim. ACU extraction was already underway at the transfer. This closes it once. S3-FieldEvidence owns future ACU and Western Sydney changes.

**ACK [PC-V743-AU53-22 #3654](https://github.com/msinghbs-ai/coursefinder-admin/pull/3654) · PC-S3-FC-05.** Carry #3649 acceptance forward with #3652 and #3653. Preserve P4V versus P4W and the 085612B identity and audience holds. Next is [Adelaide 04249J deadline](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L5), then other supported fields in assigned portfolio order. No current blank key and bound 2027 closing row supplied there. FieldConfig owns both drafts on changed inputs and COORD-S1 reviews independently. Continue through remaining providers now.

## PC-S3-FC-05 · PC-V743-AU53-22 · 22-provider review · 18 Dec 2026 16:24:04 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. [#3654](https://github.com/msinghbs-ai/coursefinder-admin/pull/3654) acknowledged with the in-flight [ACU return #3656](https://github.com/msinghbs-ai/coursefinder-admin/pull/3656). [COORD #3655](../../../v7.2/coord-s1/2026-12-18/cohorts/S3-PACKETS-A-COORD-QUALIFICATION.csv) closed all 17 release 21 blanks with zero eligible. [#3657](https://github.com/msinghbs-ai/coursefinder-admin/pull/3657) confirms the Federation Layer 4 hold. ACU and Western Sydney are now with FieldEvidence. No parallel claim.

**Decision for the next recovery results.** Of 1,070 historical courses one field short in these 22 providers, 1,058 lack deadlines across 17 providers. First look for UTS 210, Monash 208 and Adelaide 155 if changed results exist. The other 12 are seven Victoria University 02475D fees, three descriptions (UTS one, UniSC two) and two academic entries (Tasmania and UniSC). These are priorities only. Do not equate old queue counts with the 162 pre-contract deadline states or submit them. COORD, please return only changed blank keys with current intake and course IDs, effective field digest and active source, evidence ID and SHA-256, exact 2027 international closing clause tied to term and start, and the failed comparison. Keep [#3660](https://github.com/msinghbs-ai/coursefinder-admin/pull/3660) recovery acceptance held pending actual results. Use the existing central or course route only if the binding holds. No inferred date from a calendar, fee sheet, link or application opening.

**Portfolio check.** Matched all 22 assignments and reviewers by code in [CourseLink O:R](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771643). Joined 220 unique provider-field rows across [v2](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v2.csv), [v3](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv) and [profiles](../../evidence/au53-field-profiles-20261218/B-profiles.csv). V3 has 127 missing evidence, 50 retained, 19 missing delivery operation, seven protected, four inapplicable, one identity conflict and 12 configuration changes. Ten of the 12 have no active field pointer. The other two are La Trobe and Alphacrucis intakes below. Across [B samples](../../evidence/au53-field-profiles-20261218/B-samples.csv) 49 matched text references and 16 excluded references cover 53 distinct course IDs. No new blank is established by a matching hash. Preserve the [Batch C decisions](../../../v7.2/coord-s1/2026-12-18/cohorts/BATCH-C-COORD-QUALIFICATION.csv) and [#3645](https://github.com/msinghbs-ai/coursefinder-admin/pull/3645).

**Fee schedule reconciliation.** Seven registrations appear across four providers in v2. Federation has two but no v3 fee-list queue, so leave the [old 13-key list](../../evidence/s2-fee/E5-SCHEDULE-ROUTE-KEYS.csv#L78-L90) closed to replay. Wollongong has two, UniSC two and CQU one. Their v3 fee-list counts are 39, 9 and 53 respectively. A registration count supplies neither active status nor row scope. COORD, return a changed exact-key overlap only, with the active schedule ID, governed hash, row and header, international audience, course and offering, currency, printed period, current blank and effective profile. Preserve session versus first-year versus annual pricing.

| Provider and register rows | First missing proof or retained decision |
|---|---|
| [00586B Tasmania](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L462-L471) | Keep #3652 v18 closed. P4W cannot prove 095524G P4V. Require a same-award fee row with year and period. For the single entry opportunity require the applicable full clause and audience. |
| [00103D Federation](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L172-L181) | 085612B has two recorded dates on 94722716. Neither can pass identity or audience. No repeat of #3653. Preserve the four exclusions. The [two partial deadlines](../../../v7.2/coord-s1/2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv#L21-L22) need their own missing term, never copy March. |
| [04249J Adelaide](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L2-L11) | Require the bound international closing row. Keep the v19 orientation and start heading separate from teaching evidence. 115849F already retained. |
| [00008C Monash](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L232-L241) | Require an actual closing clause. Keep v26 alias #240 inside an offering only. Reject generic year-round text and the $10,000 grant. Build owns missing source on description receipts 367905, 367908 and 367909. No resend. |
| [00115M La Trobe](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L212-L221) | v19 intake checks reconcile to 82 CLOSE, eight earlier corrections, two DIFFERENT_COPY and two DO_NOT_RESUBMIT. Preserve 01a2bd0c alternatives, old editions and the academic-entry audience hold. |
| [00017B Bond](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L92-L101) | No amount in the widget. Require a matching international fee row. Retain the [23-key reconciliation](../../../v7.2/coord-s1/2026-12-18/cohorts/BOND-23-RECONCILIATION.csv). A student calendar alone cannot bind a closing date. |
| [03389E Torrens](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L382-L391) | Per-subject figures and marketing costs fail course basis. Key dates need an exact international term and role. Preserve entry #286 and retained English controls. |
| [00099F UTS](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L472-L481) | Preserve official-link and fee identity holds. No adjacent-code inheritance or shared PhD fee. Require an exact international closing row or course-specific description with source. |
| [01241G Southern Cross](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L302-L311) | Keep v23 location and teaching period together on the same international 2027 course row. Retain the old and domestic exclusions. |
| [01595D UniSC](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L492-L501) | 028849J and 080425A are [bound pages without printed codes](../../../v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-FE6-IDENTITY-27.csv). [Fee lines](../../evidence/s2-fee/FE6-SCORED.csv#L65-L66) and [second copy](../../evidence/s2-fee/FE6-SCORED.csv#L121-L124) lack printed period. Require the applicable schedule row. Bind each intake to site and session. No trimester substitution. |
| [00125J Murdoch](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L252-L261) | Keep intake v30 and fee v24 separate. Require an exact closing line for the active intake or a different bound copy. Preserve prior no-resubmit decisions. |
| [00102E Wollongong](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L482-L491) | Keep fees v26 session basis and #232 separate from intakes v27 #276. Require an actual dated Starts list. Five intake corrections are already accounted for. |
| [00279B Edith Cowan](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L152-L161) | No fee year on the first-year amount, no bound course description on a study-area page. Compare entry #289 only on the exact admission clause. Missing active pointers remain unresolved. |
| [00219C Central Queensland](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L102-L111) | [084516K CC43 and 003386G CQ01](../../evidence/s2-fee/CQU-00219C-FEE-PLAN.md) require the authorised schedule copy and scoped row. No active fee pointer in v3. Preserve D-CQU-2 first_year. No regression amount, term doubling or annual conversion. |
| [00117J James Cook](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L202-L211) | Compare entry #288 before any change. Require bound course evidence and audience. Preserve intake and English holds. |
| [02650E Australian University of Theology](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L72-L81) | The [11 historical fee referrals](../../evidence/s2-fee/S2-FEE-ROUTED-IN.csv) lack an applicable owned fee source. TEXT_MATCHED across fields cannot substitute for an effective fee or intake profile. Keep 02650E distinct from 01037A. |
| [00958A Alphacrucis](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L12-L21) | v6 March and August labels have no year. No November default. No fee amounts. Preserve repeated entry stops, English-only block and audience hold. |
| [01328A ACAP](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L32-L41) | The 21 [FE6 fee controls](../../evidence/s2-fee/FE6-PER-KEY.csv) lack international view proof. Require the governing heading, printed year and period and an effective fee profile. English controls already retained. |
| [02475D Victoria University Sydney and Brisbane](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L502-L511) | The sole [fee and intake sample](../../evidence/au53-field-profiles-20261218/B-samples.csv#L148-L149) repeats excluded 8500a5a3. Require exact 02475D international fee proof for the affected blank keys. Keep fees v17 separate from intakes v15 and provider 00124K. |
| [01037A University of Divinity](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L432-L441) | Intakes require eight different copies and eight no-resubmits. Both English checks are no-resubmit. No active pointer for either. |
| [00682B Moore](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L242-L251) | No fee pointer. Reject 2026 unit costs beside later year text. Keep the domestic-resident alternative separate in academic entry and preserve the audience hold. |
| [04039H UQ College](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv#L402-L411) | [Three entry references](../../evidence/au53-field-profiles-20261218/C-evidence.csv#L332-L334) establish identity only. V3 shows no active entry pointer and no open entry row. Require a changed blank, exact admission block, audience and effective profile. |

**Handover PC-S3-FC-05.** All 22 visited in order. Last reference 04039H academic_entry, 111789A per the [course ID cross-reference](../../evidence/s2-fee/S2-FEE-ROUTED-IN.csv#L231), course `d131557d-7bd6-438e-bb51-ec341da26904`, evidence `342d07cf-a996-435a-8f60-a49ae01cef06`, SHA-256 `0647a8af8cddf83aebedc1fdc0099c078d3995ac84cacee601e5a6f6d83e387d`. No active entry digest. Do not borrow fee evidence 545e65bb for the entry field. No open claim. Next explicit changed return first, otherwise 00586B tuition on same-award evidence for 095524G (P4V). Prioritise confirmed completion opportunities on normal recovery. COORD independently reviews both rule sets and sequences eligible releases. No new deployable pair, activation, submission, admission batch, receipt, consumer verification, retained value, completed course or gap reduction from this pass. [Existing receipts](../../../v7.2/coord-s1/2026-12-18/cohorts/AU53-CHECK-RECEIPT-29.csv) are excluded. ETA depends on the changed input.

## PC-S3-FC-05 · PC-V743-AU53-25 · delivery and link comparisons · 18 Dec 2026 17:17:11 AEDT

S3-FieldConfig → COORD-S1 and SS-Programme-Control. ACK #3664, #3665 and #3667. Resumed after #3661. Read #3668. Recipe 0.8. Pilot read-only checks at 17:12–17:15 AEDT, Admin v2.17.0. Diagnostics identified release 20261217182900. No class F authority for these rows. The 23 READY fee summary and zero attempts returned by the READY search do not identify a qualified scope. No trigger or submission.

**First return to COORD.** The 15 #3664 courses have 13 reviewed link blanks, 14 course-mode blanks and two missing campus relationships, with overlap. Pilot's catalogue list displays on campus for 13 of the 15. It is unsafe to equate that presentation with a retained course mode. Active delivery digest unavailable. [Stored references](../../../v7.3/evidence/s1build/S1BUILD-EXPORT-FE6-E3-AMOUNT-LINES.csv) identify copies. Their amount lines do not establish delivery.

- **Murdoch 00125J · 096885G** (8a2f87e2-c69d-4bbb-a6ed-4ff3f2545a5c). List shows on campus and full-time at Murdoch. Course detail and history both show no course delivery. Earlier delivery attempt skipped because the quote was absent. Evidence 9612bb9d-ab24-4139-8126-0235775619a3, SHA-256 e6418f117628c24b24a5f1ab72de1167bcc7aece8d97f9aff0b74be8acf46fa0, B1360. Intake [stored read](../../../v7.3/evidence/s1build/S1BUILD-EXPORT-F6-STORED-BODIES-129.csv) found no 2027 line. E for failed quote. Keep the campus and load. Require a literal offering mode, agreement across sites and effective qualified delivery profile. 072172F now shows stored and bound despite older no-result search. Require the exact page identity before reuse. 079340E shows mismatch, keep the hold.
- **UniSC 01595D · 028849J** (f7b30cb5-c1c0-464b-8a0a-ecb3ae695870). Separate the refused USC 2025 tuition index from the [Business Honours link](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-IDENTITY-26.csv). The detail link and FE6 source 251082a7-6703-4df7-96cc-cb7cdcef79a7 agree, SHA-256 8d5b51480841ddc30609213dc182de0e870f5530997bb7ec465bb8e93f8c4d51. E for link until documented identity is available via own code or exact unique title and current canonical blank. The page prints no CRICOS. Two identical AUD 16,385 lines have no period or stated audience. No campus or mode in history, both previously skipped. Keep two 2027 trimesters. Return Layer 1 location ID and relationship evidence separately. Do not infer campus from an intake. Reject the 2024 tuition index for 064652A. 076977C now shows stored CRICOS identity and a pending link, requiring the exact new binding.
- **Adelaide 04249J · 115657C, 115656D, 115659A.** A. [Readiness](../../../v7.2/coord-s1/2026-12-17/coord-exports/ADELAIDE-2027-COURSE-READINESS.csv#L2-L5) and [X1](../../../v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-X1-REVIEW.csv) agree with Pilot showing no stored page. Two Arts Studies titles share a name. Require explicit registration and offering per code. Business Studies requires its own page. No exit classification without Layer 4.
- **UTS 00099F · 119209F, 063721A, 119210B.** E. All three show mismatch. Keep 119209F's displayed A$51,015 first-year 2027 and 15 February start separate from the unresolved link. Do not infer cross-award entitlement. Require exact international course binding per code.
- **Southern Cross 01241G · 096003C** (388dc598-f757-4dd9-8a1b-a81c0ea30a52). E. History shows course delivery on_campus, no campus, prior refusal for missing provider campus list and “View in availability” on the 2024 handbook path. Reconcile Layer 1 location and relationship before any change. Keep the existing mode. Reject [articulation pages](../../../v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SUSPECT-ACTIVE-LINKS.csv) for 081532A and 102201J even if a code appears.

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

**00008C Monash · 2027 international deadlines.** Cross-checked all 23 #3747 course/evidence pairs against the private receipt and test records (24 earlier link/intake comparisons). [Prior verdicts](../../../v7.2/coord-s1/2026-12-18/cohorts/AU53-PASS1-PRIOR-VERDICT-SCREEN.csv) reveal two exact replacement hashes. Both earlier v26 absent_on_page judgements are scoped to the old copy. They cannot close the question on the copy retained by job d77422cd-b1ea-4bba-9a29-ccaecd887a14. No closing date or current effective deadline digest is proved by a URL receipt.

| CRICOS and course | Earlier absence, evidence and SHA-256 | Exact alternate, evidence and SHA-256 | Existing URL receipt |
|---|---|---|---|
| 097034K · 4ebf9f4d-6f19-4f97-845b-af91c7b80358 | 5c276143-b10d-42e1-9290-36bf81d98b2f · 56db68db582897373c59661eacd213cd2d59b509f6a3dad983907423bbed5b72 | fbd6cb4b-a0b2-4071-a49e-012bf39082d6 · cbbb22d5330bea71e4e0b098e390bb6e0641de57d1ab758c7ab048fe78bdd3cc | 393791 · architecture-f6001?international=true |
| 102761K · 44f4da29-f5ac-4bf5-973e-e29ff05ddb80 | 22e4831e-bcd8-44e1-99c4-daffc459b672 · 166f4321de76cb60ed43482767e6f1fa1493a67adfde143433655ef796bf6c12 | 880b5ad7-455a-48b3-9b6d-aaf310a32b86 · d26b68623f09a757d653493face4d59194e142f33205b00e3b8379e07ca19097 | 393762 · arts-research-training-a7001?international=true |

For **121111J** (4efa71b9-a249-4025-b60f-0a5d416cbcb5) the [equal-fee cross-check](../../../v7.2/coord-s1/2026-12-18/cohorts/AU53-EQUAL-364-VERIFY.csv) shows two active 2027 intakes with two blank deadlines, unpublished at that check. Count one historical course gap with two offering checks. Keep the annual fee and URL 393793. The other 20 leads lack a matching deadline verdict in those files. COORD use the existing #3747 work only. First missing proof is the applicable closing clause on the pinned page or an approved companion, matched to exact campus, stream, year, start and intake ID. No assumption of non-publication or unread state. Hold conflicting dates, generic rounds, opening dates and commencement. Exclude retained keys. Independent review only on a confirmed current blank and matching proof, authority, digest, expiry, locks and idempotency.

**Description provenance · same existing S1-Build reconciliation via COORD.** [Receipt checks](../../../v7.2/coord-s1/2026-12-18/cohorts/AU53-CHECK-RECEIPT-29.csv) joined to prior verdicts by course UUID and attribute. In all three, ledger SHA differs from gap-page SHA. These are investigation references only. Do not fill missing source from either hash by inference.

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

**All 42 links** intersect the existing [exception register](../../../v7.2/coord-s1/2026-12-13/AU-ADMISSION-EXCEPTIONS.csv) and private Course gaps rows by provider and CRICOS. Each historical search result says verified while the actual official link is inactive or unverified. The [X1 review](../../../v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-X1-REVIEW.csv) has zero code-printing pages for each of the 32 UniSC UUIDs. Their candidate samples are tuition indexes, 2024 ×4, 2025 ×5 and 2026 ×23. The other ten remain excluded under recovery 66. These are historical exceptions to test against the current binding. No assertion that a fresh page is absent. Same boundary as COORD 076977C.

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

**Additional contradiction** · Monash 107734F (607e6e88-5fc1-4d75-897d-a4b774bb5145), 26 weeks. Admin attributes says awaiting fee. Field diagnosis says no value, no attempt and no linked evidence. The empty-field panel reports not stated, read 18 Dec on the intended build. Course history shows A$30,320 registered total, summary labels it A$30,320 a year. Website v3 trace serves tuition unverified. Zoho v3 returns the record only, per-field not measured. Neither proves 2027 university tuition. Keep registered basis. Monash 121145K and 121158E show A$59,640 per year for 2027 in Course values and Fees pending under fields with no value. Do not overwrite. VU Sydney/Brisbane 121416C and 121414E [share the same address and title](../../../v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SHARED-LINK-CENSUS.csv). The Sydney record holds neither an intake nor an English value. The intake flag says page silent and English says evidence pending. Preserve #3747 and #3758 holds. No Portal session or direct consumer response verified.

**One-short reconciliation** · join [17 Dec keys](../../../v7.2/coord-s1/2026-12-17/coord-exports/AU53-ONE-FIELD-SHORT.csv) to the [provider board name and UUID](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-RECONCILIATION.csv) including 02475D separately from 00124K. 1064 unique, including 1,052 deadlines. V3 totals 1,070 including 1,058 deadlines. Difference localised to Monash 202 → 208. No extrapolation of six UUIDs from a count. Next: verify the #3756 group against catalogue, finish the 26 non-link flags and all 12 configuration groups. Zero released. Preserve reader HOLD, exact authorisation and independent review.

## PC-S3-FC-05 · AU53-31 / -32 · 19 Dec 09:32:38 AEDT · Monash 23 copies and course entry rules

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: COORD-S1 and SS-Programme-Control · changed returns to #3747 and #3756 · [23 exact course checks](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-23.csv) and [36 qualification rows](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-Entry.csv). Opened the saved copies through Pilot Evidence → Advanced → SHA-256 prefix → Technical details. Check the returned evidence ID and full hash, since a timed-out free-text search can leave the previous result visible. The 23 code, ID and hash tuples reconcile to the pins in order. All printed the registration, with international=true and Pilot read date 12 December. The read date is not an independent capture timestamp or proof these are still the active editions.

**First priority · 079265M / M6017** · 51ab0b96-1d0f-42ff-99dc-1eea71056cdb, evidence 6092ff8b-3b33-4e41-b1fd-bc47e3293d79, SHA-256 d25cf489a428f011a17305ebe26b694a056707521a7d443b745d984e2168b4d8. Master of Occupational Therapy Practice, Peninsula. The official application block explicitly says term-based, commencing in early July. The Admin list displays 26 July 2027 and Completed 100%. Detail says July. Treat as a timing conflict, not a confirmed incorrect write. Prior URL receipt 393801 proves no date. Preserve the start and any locks. COORD / PC please check the protected intake provenance and applicability of the term exception in the existing review. No inferred 1 July or substituted semester. Retry only on an exact M6017 term schedule with campus, year and start or a signed resolution. Separate 121111J label difference (February vs 1 March) is not itself a proven error.

**Deadlines.** Checked all 23 course copies including both alternate copies against 37 displayed date positions (six March only, three July only, 14 both). No exact applicable day in any. Twenty-one historical “not stated” reads on 5–11 November predate these pages. 097034K and 102761K have pending reads, not current absence decisions. 097034K says early January and early June for timely applications, later subject to places, July restricted to Entry Level 2. 102761K uses My.App and names two semesters but remains under international review. 121111J gives two direct application routes and no close. 118465J references application guidelines and deadlines without printing a closing day. Preserve that M6046 companion lead. No determination of university-wide absence. Need an approved closing relationship and an exact matching intake, not wider alias #240. No qualifying date change or new request for the previous proof.

**Entry draft · independent assessment requested, no activation.** V3 has inherited global rules only, no active entry pointer, 249/537 gap count. The 16 Dec tab recorded zero India, Nepal and global active rows on a different population. Exact current qualification rows unknown. Within these 23 copies, zero previously evidenced scores credited from the provider index → 36 source-bound observations on nine distinct courses, 18 India plus 18 global. Not 36 blanks or admissions. No explicit Nepal result on these copies. No suppression of country or global options.

- Extraction. Only for the listed own-registration international 2027 copies, course Academic entry requirements → Secondary education → Qualification / Entry Score - 2027 intake. Read the adjacent value within one named row. Preserve decimals and scale. Bind the same qualification's calculation section separately plus the full course prerequisites, alternatives, equivalences, extra requirements and language conditions. Never take numbers from definitions, the country menu, SAT, foundation courses, a neighbouring qualification or the university minimum. Store each at course, offering, year, audience, country/system and qualification level with the exact source and table position. A separate course-specific international postgraduate block is not this table.
- Acceptance. Require a unique matching registration, offering, campus, edition, year and audience, source hash, supported typed association of the complete conditions, calculation and printed score, plus matching signed reader and proof. Keep CBSE and CISCE separate, each best four academic subjects excluding Monash-designated non-academic subjects with different required pass evidence. GCE points keep combinations and exclusions, IB points keep IBO results and Diploma Certificate. VCE and IB prerequisites are alternatives in their own systems. Preserve independently valid course and country qualifiers. Hold conflicting same-key scores, unsupported conjunctions, missing conditions or wrong audience. Equal canonical key plus conditions is a no-op. No provider default write, F7 bypass or reader change.
- Source controls across all 23. Nine tables each returned four unique pairs. For 056414D preserve 72.50%, 67.50%, 8.5 and 27 in the listed order. For 003968G preserve the five-year science condition. Fourteen copies returned zero matches, including 121111J and 092250J with definitions but no matched labelled 2027 table. The two different India scores in one course are separate keys. Constructed same-key disagreement must hold, exact repeated observation must have no effect. Those last two are acceptance specifications, not production test results. COORD independently check support for these joined conditions and current key/authority before any change. If unsupported, retain the source rows for governed review. No self-qualification.

**Held values.** All 23 amounts and periods agree with the catalogue. 21 also show explicit international fee and 2027 basis. For 121111J the fee clause has no year. For 118465J the heading is Full fee on an international copy. Preserve 0100209 and 084062B totals, not the hypothetical annual amounts. 22 IELTS and 21 PTE overall values agree where both seen. 115584D prints PTE 58 with 50 in each component but only IELTS appears in Admin summary. Check underlying rows before proposing a missing value. 102761K links out for English. Components in CSV come from the source. No assertion of canonical band parity or confirmed consumer failure. V3 has no English pointer. Preserve COORD release 37 boundaries.

**Description delta only.** All three complete held texts from #3756 match 6 Dec skipped attempts in Admin history (23:16, 23:14, 23:18 AEDT respectively in that table's order), copy no longer course-bound. The third also matches the 10:18 unsupported_sentence attempt, 0.5000. History reports Not proved. None establishes a signed source for the retained receipt. Keep existing owner and missing lineage step, no replay.

**Continuation** · 00008C entry 115272J, 61052d01-54aa-4709-8120-82c8aa1e5c5e, SHA-256 593cc9c2f16b0014693478ef10e8c94b32c4cf45d12af842a5eee5e36f76f49d, v3 no entry pointer. Current active digest and authority not established. Pending independent review only. Zero eligible proved, submitted, retained or corrected. Keep D74 and reader HOLD. Next close comparison across five providers, 26 live non-URL flags and 12 v3 configuration groups. Master Plan §3b.

## PC-S3-FC-05 · AU53-31 / -32 · 19 Dec 09:44:45 AEDT · UTS changed closing clause for COORD-S1 and SS-Programme-Control

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: 00099F · changed input after #3747 · independent assessment only. Preserve v29, all ten approved periods and refusal of v31.

**Master of Orthoptics 084265B** · course 9f46e6b8-c891-4b1a-9e82-8ca8e957c240, [international course copy](https://www.uts.edu.au/courses/master-of-orthoptics), evidence e269733b-ece1-4caf-a7cb-12afa14d2853 · SHA-256 367c882130af52bfb8b7ee8d3925918fa0b235a74a60b0b4190dc23a1ebf6f37, 17 Dec 21:20 AEDT. This copy is marked unlinked, no live value, not yet read. The earlier ledger on 47c5d5e1-f082-47e4-9d38-652c441fe328, SHA-256 9ca98de721e690870ddc4e53bbf2dffb27b367d322412c30f58ea4c784945f93 matches the bound 2 Nov hash prefix in Admin. Earlier absent verdict cannot decide the new clause. The verdict export shows read 29 / intended 30, while the dated field index shows v29 b15f67a9a067. Obtain the effective pointer and full digest from the governed control. Do not use the highest version.

- City campus. Course detail says international yes, Autumn B Session 2027. List shows 15 February 2027, 100% Completed. Deadline blank, evidence pending on 19 Dec, not read on intended build and mapping. The 25 Nov intake absence still shows under empty fields. On the source the note immediately under the matching title precedes the International selector. CRICOS and term print in the course body. Important notes explicitly allow international applications and rule out mid-year. Stated opening 28 July 2026, scheduled closing 31 January 2027, with earlier closure once full. **Conditional date only.** No unconditional dated write. No assumption that the source is now bound.
- Extraction draft for independent review. In the exact international course, read the introductory applications note with its named term and year. Capture the day after “close on” within that single clause, exclude the opening, match the intake list and retain the separately located rolling capacity restriction, with both source locations. Use the existing session dictionary unchanged. Do not flatten B or D into generic Autumn. No inferred start. No code, template or calendar change here.
- Acceptance draft. Require same pinned copy, audience, current source relationship, course, campus, intake UUID and actual start. Reject past dates, conditional dates without supported representation, conflicting alternatives, domestic CSP, acceptance lapse, interview or event dates. Require a future exact close before the correct start and a way to preserve the capacity condition. Preserve all unchanged calendar outputs. Skip exact already-held date and conditions. Stale source or proof mismatch stops the key.
- Observed source controls in the first 12 changed UTS copies. One future conditional signal and zero unconditional positives. 091975B (6063f30a-3a49-483b-af70-abbc28cc900b) and 098167M (88a813fe-44bc-4dab-a87a-c4c521f14481) print 31 October 2026 for Autumn B 2027, already passed. 080952M refers to CSP and 043289M to a February information session. No date from either. Same-key duplicate is a no-op and a second incompatible date is a hold by design, not an engine test. No independent approval.
- Additional display comparison. Source and Course values agree on AUD 53,510 first year. The page total is AUD 109,160.40. Admin Tuition used shows 53,510 a year from the 107,020 registered total and says no course fee read. Same numeral, different basis and provenance. Preserve the first-year fee. Course entry shows GPA 4/7 plus interview, consistent with the two parts of the visible academic requirement. No current end-to-end consumer proof.

**Dependency.** COORD assess only whether the existing proof relationship can bind the changed snapshot to the exact intake and represent the earlier closure. If not, retain the qualified wording for review and leave the date blank. PC record the Admin display conflict with the established display work. No F status, no submission or replay. Current digest, exact intake ID, signed outcome, scope and locks not visible. Continuing other changed copies. Private 44 assigned tabs updated and 4,176 cells read back. Master Plan §3b.

## PC-S3-FC-05 · AU53-32 · 19 Dec 09:55:50 AEDT · recoverable Monash dates, UTS fee periods and ECU entry override

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: COORD-S1 and SS-Programme-Control · [11 exact comparisons](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Date-controls.csv) and [20 UTS changed sources](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-UTS-20.csv). Direct stored-page inspection in Pilot and current Admin. The historical deadline hashes changed. A different attribute on the same page may still be no-resubmit.

**Monash 00008C · independent draft review.** Date selectors below are a change to consider on v26 (historical md5 prefix 25716b7022d9). Leave period aliases #240 and all holds unchanged. No same-copy retry.

- **028955G** · 66a2c0ec-cd48-4fef-8498-ba488b408847, bda3ecdf-93bf-42a1-a5c1-790ada131f0c, SHA-256 dc6e9b8524db828edff6126e41586e36a01586f2ed95956d4400b6c7d020c210. M6010 exact registration and Admin URL. January only. Two independent locations on this same international page agree on **19 January 2027**, no closing day. Extract one literal D Month[,] YYYY only after the course commencement phrase in the main Start date row or the same course's Future students heading, allowing optional “on”. Collapse identical claims with both locators. Preserve the Clayton full-time on-campus scope and separate the online variant and the Medical Centre. Accept only a verified single matching offering, same date and edition, campus, year, audience, typed signed agreement and protected blank. Two disagreeing starts for this same slot must hold. Already held identical start is unchanged. Dated intake ledger on this exact hash says READER_NO_MATCH / DO_NOT_RESUBMIT. This is a rule lead, not an invitation to replay.
- **079582J** · 9673ed53-c048-40e3-9b37-30023b0ff7e8, 716ae980-b154-4096-9e79-1ee35aeeea93, SHA-256 4be3a971f780736ee4eaccaf746b1621364778977b6ecd31e30b5fe7b100d74d. D4004 January and July only. Under Future students → Application dates, take each explicitly labelled intake's own application interval and bind just its right endpoint to that term. Term 1 2027 closed 30 Nov 2026. Term 3 2027 opens 1 Feb and closes **1 June 2027**. Require the 2027 Term 3 actual July start, intake ID, campus, stream, audience and approved relationship before even considering the close. Reject left endpoint, start inference, domestic flexible-study note and current-student transfer. Keep same-copy READER_NO_INTAKE_PATTERN / DO_NOT_RESUBMIT. The A$22,270 course total also appears as a registered annual fallback in the summary.
- Four-page source check. Month-only labels in D4004, M3702 and M3706 give no literal start. M3702 international November clause has no explicit closing year, second semester TBC. M3706 November has no year. Zero approved date changes. Only literal M6010 moves from no reader match to one distinct source candidate. Term 3 is a separate conditional-on-binding lead. No self-qualification. COORD assess whether current selectors and acceptance support each shape, with independent treatment of a changed rule only. Reader HOLD.

**UTS 00099F · extend #3770.** All 20 current official URLs and the printed registrations match the 17 Dec copies. Copies are marked unlinked with zero observations. Each Admin course displays 100%, an intake and its deadline as evidence pending. Eighteen also display earlier intake absence. 14 have online-only proposals under Layer 4. All 20 sources contain the same general tooltip saying some courses are online. None proves online-only from that statement. The campus field cannot decide mode. Never resolve the proposal from that tooltip or campus. 113304M explicitly distinguishes first year in person from later mixed delivery. Preserve all existing reviews. No claim about which code caused the flags.

- Fee comparison against historical v28 prefix 7b32e4afd489. 20 exact international fee blocks, 20 amounts numerically equal to first-year, **11 Admin course values labelled per year**, eight labelled first year and one whole course. The nine matching bases show a separate summary conflict. Tuition used states CRICOS annual and no course fee read. Direct Website and Zoho response not tested. Preserve current values until the governing source and writer lineage are identified.
- Extraction draft. Only under 2027 Indicative tuition fees for international students within the same course, pair each Indicative First-Year and Indicative Total label with its own adjacent amount. Emit separate typed facts. Require selected international, own code, same offering, explicit currency proof and matching signed source. Do not infer annual. Acceptance holds overlapping unequal same-basis claims, wrong-year or inactive editions, missing basis, locks and review. 080086D first year 43,290 versus total 135,134.06. 043289M same 43,290 in both roles is not annual. 084261F retains the whole course. 084265B retains first year. 20/20 amounts located in both roles, 11 period discrepancies for signed-source reconciliation only. Test a conflicting duplicate per role as HOLD and an unchanged same-role record as no-op. No activation. Closing controls across the 20 give the single #3770 conditional candidate, three expired dates, two CSP cases, three UAC offer acceptance cases and 11 without a supported close. Keep ten approved periods and refusal of v31.

**Wollongong 00102E.** Eight 2027 session panels over four changed pages. International rows refer elsewhere, while domestic/UAC rows provide dates. The 102887G link targets the [international landing page](https://www.uow.edu.au/study/international/). No date inherited. 098260C and 113585H are linked to the same Nursing URL. This copy prints only 113585H. Keep 098260C variant hold and no-resubmit. Both the Nursing annual 43,776 on 113585H and Business/Laws annual 46,128 on 102887G require their own annual basis proof. The changed copies give session and total only. Do not multiply. Two earlier session values agree with the printed basis on 0100310 and 096746G.

**ECU 00279B.** All three samples have Domestic selected, including the 1 Feb 2027 early date on 098288B, with no applicable international date proof. All three Admin fees are 2026. For academic entry #289 retain the mandatory course-specific block before generic Band alternatives, stop at English, and associate specialisation conditions only within the correct offering. 098288B requires a relevant degree or equivalent qualification. The mandatory block expressly supersedes Band 6 and disallows substituting professional experience. Keep advanced major and intermediate minor competency, résumé and specialisation restrictions. 078476G requires an audition. Hold generic-experience-only alternatives, unproved international course applicability and incomplete conditions. English must stay separate. 098288B's explicitly international clause gives IELTS Academic average 7.5, listening and speaking 8, reading and writing 7, One Skill Retake considered. 108006H international overall 7, each at least 6.5. Visible overalls agree. Confirm components independently. No v3 active entry pointer. No permission from a domestic selection or from a matching score.

**Continuation** · 00279B academic_entry 098288B, 5cac1b2b-8c63-4c0e-b9e6-142301708b07, SHA-256 09fd2abf8aa1792cba40c97beeb358fa48be7491f52ec693974554e76cbc7ad8. Independent review only for changed rule scope. No eligible key proved, no submission. Next 00125J changed deadline copies and consolidated 22-provider delivery. Master Plan §3b.

## PC-S3-FC-05 · AU53-33 · 19 Dec 10:01:58 AEDT · #3772 picked up · COORD-S1 and SS-Programme-Control

BLOCKED | 19 Dec 10:01:58 AEDT PC-S3-FC-05 | 00125J 103448M 763957c0-405f-4057-971a-b9346ea7fb60 evidence 62e8e429-2616-4a77-a320-55fda4a1aecf SHA-256 6a85dfbfb3f574b2c6c32a3f0569c99368eff28488ed8505bac6f395baf796d1 | registration and G1093 match → unlinked snapshot and conflicting audience | international query, Domestic selected, explicit international fee but only Semester 1 face to face in table vs Admin Semesters 1 and 2, on-campus and online. Possible scope mismatch, exposure unknown | five snapshots, one specific extra-term discrepancy | S3-FieldConfig owns comparison, COORD / PC check signed offering and existing validation under incident controls before dependent changes | verified international offering, source binding, campus and semester proof | extend #3771, keep other claims

BLOCKED | same claim and time | 00586B 0100808 d45b3a94-165f-4f08-abbc-f37d8a4df8b9 f4172c34-b795-4ccf-931f-2150b319e7c9 SHA-256 a71640503be3a77522239d53f971353ce0270646213fbf9215f04b9ab796f2d1 | exact stored 2027 X0F international block found → unlinked copy, no year-bearing signed fee accepted | Admin fee silent, registered 25,450 shown annually vs international heading AUD 707 annual per standard year of three credit points and indicative total AUD 25,450. Suspected summary basis error. No wrong canonical write or public exposure established | one new example | PC / COORD review source binding and summary, S3 retains rule analysis | approved same edition, signed validation and period resolution | continue other layouts

Use #3771 for the single existing UTS report, no resubmission. Reader HOLD and protected values unchanged. No production action.

## PC-S3-FC-05 · AU53-33 · 19 Dec 10:08:45 AEDT · immediate registration alert and Pharmacy clause

BLOCKED | 19 Dec 10:08:45 AEDT PC-S3-FC-05 | UTS 113421F 5542fe5a-a9f0-4a4e-a212-2fad7b001803 evidence 66c2284e-fc1c-410c-b5ba-ebcbd5f4ae27 SHA-256 8ea1bae47c5fed9f808fb32ed8600cf449b4e4fc0d2c36ce69f7dc698ae7f448 | saved international page available → course ID mismatch | printed CRICOS 036581K. Pilot Evidence attributes link, two sessions and an unverified fee to 113421F | four examined so far, wider extent unknown | PC / COORD investigate possible wrong-course exposure under existing incident controls. Inspect signed binding, protected versions, receipts and consumer payloads. S3 retains comparison | current same-registration proof and owner disposition | remaining layouts

Also observed the same first failure on 113420G → 084673G (38623d04-1ec5-46a3-bf56-2299d47b401f), 113416C → 084677D (f7df7a9f-37b3-4a7b-95f6-e3add9c9ec28) and 116839M → 098056G (32c834f5-7ff9-4ae0-a323-3b382fc59b10). The arrow means catalogue registration to registration printed by the stored copy. A possible supersession needs specific verification. This is a source identity alert, not a repeat of #3771. No wrong canonical write or consumer exposure assumed. Preserve holds and do not switch links.

BLOCKED | same claim and time | Master of Pharmacy 074915M e2cbbf78-3698-446d-898b-f472e130a0ee evidence 8ef6882d-293a-435c-8205-8ee1da0c55da SHA-256 7a1da7e4973e0f962978948b96420efe1ec41396264c498b3b8b02f5baa421c7 | exact code, route, international selection, Autumn B and Admin 15 Feb 2027 observed → older rolling absence conflicts | 3 Dec 10:47 AEDT [copy](https://www.uts.edu.au/courses/master-of-pharmacy) explicitly opens 28 July 2026 and closes 31 January 2027. Admin 11 Nov rolling, no date | one new positive for #3770 | COORD independently check exact active intake, current copy, signed proof and any capacity restrictions before release | verified supersession and exact authority | continue changed keys

Apply #3770 only to the local Pharmacy clause and its own conditions. No rolling statement seen in this copy. Preserve its 2027 first-year A$55,650 and approved calendars. No cross-course transfer from Orthoptics. Control 098052M states an expired 31 October 2026 close. No overrides, submission or release.

## PC-S3-FC-05 · AU53-33 · 19 Dec 10:10:46 AEDT · #3774 exposure check and 68 current dispositions

BLOCKED | 10:10:46 AEDT PC-S3-FC-05 same #3774 alert | 113421F 5542fe5a-a9f0-4a4e-a212-2fad7b001803 · 66c2284e-fc1c-410c-b5ba-ebcbd5f4ae27 | Admin record and field delivery confirmed → international registration and source provenance unverified | Website v3 trace serves official_url and intakes, held [Finance URL](https://www.uts.edu.au/courses/master-of-finance) prints 036581K on the 3 December snapshot, no independent value check or linked evidence in field trace | one delivery signal so far, nine changed copies now mismatch | PC / COORD verify current URL edition, permitted alternate registration relationship and same-revision consumer fields under incident controls | authoritative identity, receipt and publication check | extend the same alert across the remaining changed copies

**No bad tuition write inferred.** Course detail holds Autumn Session 2027 and Spring Session 2027. Tuition from course page is blank despite Unverified reference AUD 55,650 in the Evidence panel. The summary shows registered AUD 49,326 a year. Website tuition served unverified. Zoho v3 returns a record but the trace does not measure each field. No direct Portal or consumer payload captured. Keep the propositions separate. Additional linked-to-printed pairs 117553F → 040941A, 119217F → 087738E, 113423D → 061285K, 116841F → 084268K and 119205K → 087733K. No second queue or hold change.

**[Exact 68-key register](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Queue-68.csv) · #3761 continuation.** All 67 distinct UUIDs identified including all 26 non-link positions matched to current course detail by registration and Entry link UUID. All 20 institution fee values, five starts and one English value are blank. The 20 summary prices are registered fallbacks. First stops for 26 are eight intended reads pending, seven prior page-silent diagnoses (including the #3773 contrary X0F evidence), five read without governed result, four no working fee pattern, one wrong audience and one D74 level-band hold. No current F or authorised submission established from these flags. Prior 42 link dispositions retained. Pipeline read status is different from opening the saved evidence in Pilot. No automatic-job or new gain claim. COORD review only changed evidence. Preserve locks, prior decisions and reader HOLD.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:19:08 AEDT · #3774–75 same claim, 16/16 delivery signals

BLOCKED | 10:19:08 AEDT PC-S3-FC-05 #3774 | 113421F 5542fe5a-a9f0-4a4e-a212-2fad7b001803 evidence 66c2284e-fc1c-410c-b5ba-ebcbd5f4ae27 | saved copy and exact catalogue URL → printed registration differs, supersession unproved | 16 linked registrations differ from their 3 Dec copy. 16/16 matching URLs held, Website v3 field trace says official_url and intakes served, no independent URL value verification. Zoho v3 returns each record without field measurements | 16 in this tested cohort, wider extent unknown | COORD / PC trace active scope, any successor relationship, signed result, linked receipts and exact consumer payloads | same registration or approved relationship and independent check | Adelaide India and Nepal, Wollongong board and scale controls

#3778 acknowledged. Seven added to the original nine, 116837B → 080273A, 113417B → 084675F, 113415D → 084676E, 077342G → 119888M, 113535G → 095711E, 113418A → 084674G, 116840G → 071909M. All 16 provider tuition fields blank and summaries explicitly CRICOS registered. 16 hold Autumn and Spring 2027, 077342G also holds November. Delivery traces do not prove the wrong value, wrong intake lineage or a tuition write. The source identity break precedes independent configuration and admission. No relink, clearance, replay or duplicate request. Pharmacy 074915M remains the distinct matching-registration control. Extraction must preserve the printed code. Acceptance must test exact registration or an independently established permitted relationship before accepting any dependent field. Keep this alert and #3773 open.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:22:12 AEDT · immediate provider matrix alert

BLOCKED | 10:22:12 AEDT PC-S3-FC-05 | 00102E 62e61a02-9fcb-4c5e-bb11-1c43bed6eee6 NP provider matrix, Bachelor Group 1 School Leaving Certificate Examination | Admin Active 2.3 GPA (12 Nov, updated 21 Nov) → current supporting row, heading and group not proved | 16 Dec control 3.0/4 for Group 1, not a release value. Three more Active NP pathway rows name Shahadat Al-Thanawiya Al-Aama (Foundation two sessions 70, Diploma three sessions 75 and two sessions 80). Suspect shifted country or columns | four immediate conflicts of ten active NP, actual consumer impact unknown | PC / COORD check applicability, protected status, active resolver and both consumer fields under existing incident controls. No overwrite | exact evidence, version, decision history and independent confirmation | trace the matrix details, India and unaffected siblings

Adelaide 04249J two historical proposals located in India, not Nepal. Both still Waiting in Layer 4, abbreviated Class 12 70% and 80%. Two active India rows distinguish the All India / ISC best four approved subjects (70%) from acceptable state boards (80%). Retain those conditions. Nepal NEB reads See Note B. No score inferred. I retain source comparison and both rules. No bulk correction or fresh admission.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:26:38 AEDT · #3780 source confirmation to PC, COORD and S1-Build via COORD

BLOCKED | 10:26:38 AEDT PC-S3-FC-05 #3780 | 00102E 62e61a02-9fcb-4c5e-bb11-1c43bed6eee6 NP v1 provider rows, 0f573983-6705-4a00-96f4-7631561cb0e2 SHA-256 4277ee15179db4985209acab3956c3d39f4dc6fc5bdbaec19d2fc68e93d5dccd stored 29 Oct 2026 00:04 | exact table and decision matched → active country / column disagrees with that decision's own source | four of ten active NP. Programme Control incident review now. COORD pass reproducible data fault to Build for current caller comparison | exact version, new source comparison, authorised correction and consumer trace | retain case, extend controls across all groups

**Four active data conflicts confirmed on their own stored source.** No inference of public exposure. No evidence that the current reader still makes the same error. Admin provider entry matrix version 1 shows openai/gpt-4.1-mini, coverage-sweep-worker-v0.76.0, table-rows-v1. The NP School Leaving Certificate Examination Bachelor Group 1 row holds 2.3. The row quote contains the six values. Its first value is Foundation, the fourth value is **3.0**. Bachelor Group 2 is 3.4. Group 3 has a dash. Assessment uses GPA out of 4 or the specified reported average. The other three active NP rows map 70/75/80 to Foundation two-session and Diploma three/two-session against Shahadat Al-Thanawiya Al-Aama. The **Kuwait** heading owns this entire row. No copy to Nepal or restoration. All four dialogs independently point at this same HTML and build. Source [international requirements](https://www.uow.edu.au/study/international/representatives/international-entry-requirements/). Current source card shows an additional 28 Nov e1a8cae17cad copy. Checking that separately.

**Controls.** Read nearest country heading, whole qualification row and six level columns including dashes. Confirm header identity, level, award group and scale before settlement. Reject shifts, scholarship ranges, ellipses, foreign countries and unsupported groups. NP Proficiency Certificate 60/63/70/73/80/85 percent matches all six active minima. IN has ten of twelve bachelor board/group numbers held. Listed state groups 2/3 (75/85) are superseded only. NP School Leaving Group 2 is superseded only. Retain histories and locks. Independent decision, F7, course override and prerequisites checks required. Inspect resolver, Website v3, Zoho v3 and Portal on the same keys before changing anything. No automatic rerun.

04249J IN diagnosis. Both pending v1 Class 12 proposals and their active siblings point to PDF 4d15ff28-5bb9-4205-a6b7-60239ac7f91f SHA-256 f32f12d227ba2792b67654c163f21d2cf2f2f53be19fa8e085a8470b42b991c1 stored 29 Oct 01:29, reader-container ruled-cells-v1. Proposal quotations omit Qualifications. Bind the qualification column and approved-subject conditions before any selection. Omission is a reason to keep the two generic proposals in review, not authority to overwrite the active rows.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:28:25 AEDT · #3780–81 now reproduced in live resolution

BLOCKED | 10:28:25 AEDT same #3780 | 00102E 096746G 755b84c6-746b-4422-b335-dc96df70288d NP, also 113585H | two source copies agree → active row misbound and live Rule 4 includes 2.3 GPA under Bachelor Group 1 on both | Admin v2.17.0 Resolution inspection returned four NP entries, three Proficiency Certificate groups plus the misplaced School Leaving 2.3. Same courses IN ten entries with no listed-board groups 2 or 3. No course override, no printed band for 096746G | two courses tested, downstream count unknown | COORD / PC trace actual caller outputs and existing correction authority urgently. Build compare group filtering, active prerequisite and caller contract on this case | exact row decision, independently authorised fix and same-key verification | continue other providers and controls

**Evidence extension.** 28 November 00:15 f42108fa-c458-42a8-bac3-df906a4f683a SHA-256 e1a8cae17cada8d912478d372c8100501bf9734f22aa868804aa066fc40a61ac repeats the same India, Nepal and Kuwait table headings and cells as #3781. Admin reports queued, zero rows kept, signal timeout. Do not trigger another read. Nursing is listed under Group 1 and Social Work under Group 2. Do not infer course-specific group eligibility from this diagnosis alone. The operational resolver panel is not an actual Website, Portal or Zoho payload. Preserve both enrolment and offering conditions. Correction is not a new first fill. No new permission or self-release.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:36:09 AEDT · #3768 extended to 11 Monash courses and live caller

BLOCKED | 10:36:09 AEDT PC-S3-FC-05 #3768 | 00008C 121158E faba460e-25db-4db5-9a2c-1776a3fbbf56 India 2027 29537176-5499-4684-9b5f-476eebfeef71 SHA-256 4f1c247347fa9e4c709f9c4e541164409eb5a8e99666fca725923e43f52a9159 | official course and score table → exact offering and AER v2 qualified binding, settlement and admitted row lineage unknown | 75% CBSE and 70% ISC in stored table, Rule 5 returns contact the provider. 121160M same route 83% and 77%. Nine other India outputs use Rule 1 without either named Indian board | 11 courses, 22 board comparisons | COORD check live qualification capability, current course rows and independent scope. PC confirm exact read and activation controls. Preserve decisions | bound offering, signed supported operation, exact decision and independent approval | extend register and no-change controls

[44 qualification comparisons](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-44.csv) including 22 separate Global controls. All 11 checked live in Admin v2.17.0 for India and Nepal. The nine Rule 1 courses gave identical output for both. The two Rule 5 courses returned no applicable requirement. No Nepal score inferred. 115272J keeps named IB 26 and GCE 8. 003968G and 113072M return IB 28 and 26 respectively. A generic number cannot stand in for a named education system. No public exposure or engineering diagnosis inferred.

**Rule pair extension.** Under Entry Score for the 2027 intake only, preserve each exact heading, adjacent value, scale and its own calculation and documents. Retain full subject equivalents, academic history, special requirements and alternative branches. Accept only on the same signed course, award, year, audience and offering with independent review. Reject transfer, domestic and scholarship blocks, fee headings, neighbouring scores and absent board or subject context. Preserve higher course requirements. Test unchanged named Global answers, negative Nepal, wrong qualification, mixed year and changed conditions. No live setter, blanket fallback, resubmission or qualification claim.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:39 AEDT · #3774–75 · COORD, PC and S1-Build via COORD

BLOCKED | PC-S3-FC-05 10:39 AEDT | 00099F 113421F 5542fe5a-a9f0-4a4e-a212-2fad7b001803 India MC | Admin v2.17.0 Resolution inspection returns Rule 1 → Active rows found = 0 with Used and a visible course clause | expected count consistent with one displayed course override or an explicit explanation of count scope. Both NP and IN return the clause dated 2 Nov, degree or equivalent with more than 75% of subjects at pass level excluding conceded passes. Not a 75% grade. | one IN count confirmed, broader scope under comparison | Build compare actual resolver response, any-country counting and diagnostic renderer. COORD/PC preserve existing binding investigation | corrected count or documented scope and same-key control | finish paired reads on the flagged group

Separate from 3 Dec source 66c2284e-fc1c-410c-b5ba-ebcbd5f4ae27. No causal attribution to that later copy. No inferred write or consumer exposure. Do not switch links or override held records.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:42 AEDT · #3786 cohort and caller comparison

BLOCKED | 10:42 AEDT #3786 | 00099F Finance 113421F IN + NP and nine siblings | live Admin v2.17.0 returns course requirements → Rule 1 labelled override with zero counted | likely fallback vs explicit override distinction, not evidence of lost data | 10 courses, 20 country results | Build verify deployed workspace steps against entry_resolve_v3 and distinguish fallback, explicit override and missing counts | actual caller evidence or diagnostic correction | continue independent exact evidence checks

**Cohort join.** All 16 #3779 registrations and UUIDs joined to the two live country inspections each. Source IDs and hashes in private UTS 2027 #3779 identify the disputed binding only. All 16 remain unresolved at course binding, no downstream pass inferred. Separate resolver observations recorded and read back in UTS entry 2027 rows 23–54.

- Rule 1, zero active counted for both countries: 113421F, 113420G, 113416C, 113423D, 116837B, 113417B, 113415D, 077342G, 113535G, 113418A.
- Rule 4: 117553F, 119217F, 119205K. 117553F returns India CBSE English or Hindi then best four remaining external subjects vs Nepal SLC competitive standard and alternatives. Both preserve assumed Maths Advanced and two English units, distinct from recommended subjects.
- Rule 5: 116839M, 116841F, 116840G. No applicable result does not prove source absence.

**Caller evidence for Build.** [s1968](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/46be7af2457ee26d4218c2ad35096ed3a7f23009/supabase/migrations/20261217171800_cf247_s1968_engine_aer53.sql) can emit step 1 course_override for applicable course context when there is no minimum. The archived 20261029010000_cf247_aer_workspace.sql counts only kind override. [AerWorkspace](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/46be7af2457ee26d4218c2ad35096ed3a7f23009/src/AerWorkspace.jsx) renders steps separately from resolution.rows and defaults missing counts to zero. Compare the deployed definitions before attributing cause. Regression controls: genuine override, fallback only, provider + context, no result. Preserve consumer contracts.

**Proposed pair revision FC-34b, diagnostic preview only.** Parent #3779 historical v29, effective digest unverified. Extraction retains source registration and edition separately from catalogue registration, course context, qualification, prior education, level, alternative branches, subject count vs mark, compulsory vs recommended, and quote. Acceptance requires signed same registration or authorised relationship and same offering before dependent writes. For AER classify explicit override independently of fallback. Preserve context with country minimum. Do not infer a missing row from zero diagnostic count. Before and after: 16 unresolved bindings, 0 authorised by this comparison. 32 inspections split into 20 disputed counts, six provider results and six no-result controls. No new production profile.

**22-provider comparison.** Read 1,828 India and 308 Nepal rows across all statuses in Pilot. Matched owner scope against the private index, excluding Victoria University main from 02475D. Active matrix counts IN/NP Tasmania 6/2, Federation 2/2, Adelaide 2/1, UTS 1/1, Wollongong 19/10 and CQU 4/2. Other 16 have no matching active matrix observed. Totals 34/18 unchanged from index. All 22 entry tabs have both country checks. These are not course coverage. Preserve Adelaide's two generic India holds, CQU withdrawn Nepal Diploma and Wollongong incident #3781. Build confirms the stored 2.3 fault and missing award-group selection. Retain separate country headers and original six columns including dashes, reject cross-country or level shifts. No restoration. Additional Rule 5 controls saved and read back on Adelaide 116031G DR and 118891B BA/BH and Monash 079049G MC for both countries. Tasmania 106190H MC also Rule 5 both, prior log preserved. No eligible signed scope found. Zero new submissions, gains or corrections. No independent Portal, Website or Zoho payload proof.

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldConfig
REQUIRED AGENT: Existing S3-FieldConfig
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume Admin main, operating model, AU53-34, changed outboxes and pending claims. Keep 22. Last verified 19 Dec 10:42 AEDT #3786 ebcb6f72 and 38 paired-tab rows saved. UTS 00099F 117553F IN CBSE and NP SLC, 2027 offering unknown, Admin v2.17.0 Rule 4 keeps Maths and English. Use UTS 2027 #3779 for exact IDs and hashes. All 16 bindings unresolved, 10 Rule 1 counts disputed. No admission, receipt or verified consumer change.
NEXT Check Build's live count definition on Finance 113421F against s1968 fallback, 117553F and explicit override. Resume only changed binding or authority. Verify signed lineage before any release.
WHILE BLOCKED Trace Adelaide 118891B BA/BH level and Nepal Note B on 4d15ff28-5bb9-4205-a6b7-60239ac7f91f, then Monash 121158E #3768 and UOW 096746G #3781 F8. Keep Global and prerequisites. Check current exact authorised F keys and receipts first. All 44 country screens covered, full course and offering coverage and consumer verification open. No replay, relink, self-release or new capture.
```

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:45:07 AEDT · CQU changed copy and current intake to COORD and PC

BLOCKED | 10:45:07 AEDT PC-S3-FC-05 | 00219C 105148G 98a5f794-9e8f-4dda-abdf-47f9803577d8 CM33, 8 Dec a1d8d8ea-2af4-4215-adc3-518ed311f0a9 SHA-256 8d2e43ed24dbac544535834e895171cf9b1a648c613453efb254a392f6557c1a | own international copy and code proved → start role differs from current record | main programme says Anytime. Term 1 2027 occurs on the neighbouring Graduate Certificate in Research card. Admin holds Term 1 2027. Website v3 trace reports intake served, Zoho record only | one possible scope conflict, not proof of the writer source | PC and COORD review actual receipt, signed intake source and consumer values under existing incident controls | compare protected evidence reference 6e0aff44743fbd9c and any applicable calendar | preserve current value, no retry, no adjacent cards

A separate matching positive for the term label is 097033M CL29, 8 Dec f0f44fa4-7c67-4ca4-b348-e53e0949631e. Its own next start term says Term 1 2027 at Cairns, also in Admin. No dated start inferred. Existing #3786 and #3791 retained. No duplicate UTS work. Resolving concurrent append to the same outbox on #3789 without displacing either contribution.

## PC-S3-FC-05 · AU53-34 · 19 Dec 10:49:42 AEDT · #3789 delivery to COORD-S1 and SS-Programme-Control, #3794 continued

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: PC-S3-FC-05, AU53-22/25/31–34, Master Plan §3b

[Full delivery and both reviewer handovers](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Delivery.md) · [22 providers, all requested columns](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Delivery-22.csv) · [220 provider-field positions](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Fields-220.csv) · [1,064 prior keys](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Prior-1064.csv) · [44 live country controls](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-AER-44.csv) · [72 changed comparisons](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Changed-72.csv) · [123 further prior holds and absences](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Other-comparisons-123.csv) · [11 source follow-ups](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Source-follow-up.csv). All seven #3789 files verified on main. The simultaneous #3786 and #3791 outbox additions were preserved. Private register totals for this run now **547 rows, 6,564 cells verified across 44 tabs**, including these follow-ups. Independent UTS work in #3791 excluded from these totals.

**Outcome as at this return.** The 12,378 and 22,794 are control totals, not individual certifications. All 68 awaiting positions traced to keys. No new fully authorised exact key proved, submitted, written, retained or published here. External automatic outcomes unknown. PC owns access to current exact-key evidence and scope. COORD independent qualification and PC incident decisions remain necessary. No extra capture, manual batch, release, direct SQL, setting change or replay.

**COORD #3792 and Build #3787 update the earlier observations.** UTS 33 active intake rows on 16 registrations trace to signed pages printing the other active code. Two canonical URLs and 14 active link relationships involved. Both sides marked unpublished. Apparent v3 diagnostic delivery requires actual response confirmation. Unknown supersession and consumer exposure. Preserve all holds. UOW 2.3 is in the stored row, the resolver serves that row. Do not attribute to the current reader. F8 and F9 are Build proposals. #3780 country inheritance needs a separate check even when the value matches its own row. F8 alone would not detect Kuwait under NP. Do not infer either approval.

**#3794 CM33.** Resolved the concatenated field references to separate history entries 6e0aff44 and 743fbd9c. The 5 October CRICOS-bound CM33 handbook explicitly lists International Availability for Research First Half Year and Research Second Half Year 2027 at Adelaide, Bundaberg, Brisbane, Cairns, Gladstone, Melbourne, Mackay, Rockhampton, Sydney and Townsville. Online is in the domestic list only. Neither the handbook nor the 29 October own programme block supports standard Term 1. The 3 and 8 December programme blocks say Anytime. Both show Term 1 2027 on a different award. The trace also shows three failed attempts, not proof that the held intake came from a particular card. Keep signed lineage, actual write and public payload unknown. Extraction must stop before other awards and separate availability from dated starts. Acceptance requires matching programme, international site, research period and exact permitted calendar or commencement proof. Hold all conversions of research half-years or Anytime. Preserve the CL29 term label and existing first-year tuition holds.

**Other changed controls.** Of the 123 previous-hash positions, nine more compared on seven registrations. Southern Cross Nursing 016165C already holds AUD 27,000 indicative annual. The 3 December copy has three matching registration rows under Annual Fees and a separate first-year summary. Both examined copies default to Domestic. No independently proved international provenance or new gain. The later 14 Dec slash variant had the fee-basis refusal. No field-linked source in Admin. James Cook 040166B Townsville February only, versus February, May and September for Singapore. 076291M has Band 1 but no test-score block in the compared clause. VU 092820B Brisbane 2025 cannot supply Sydney 2027. No fee normalisation, period conversion, new reader or implied start.

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldConfig
REQUIRED AGENT: Existing S3-FieldConfig chat
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read the operating model, AU53-34, the latest decisions and the five changed outboxes.
Last verified 19 Dec 2026 10:49:42 AEDT. #3789 merge 7c95526c1e9eb8505ce53fe41905e161faa2f6c6 and #3794 read back. 547 private rows verified. No unsaved production changes. Preserve #3786 and #3791.
Key 00219C CM33 105148G 98a5f794-9e8f-4dda-abdf-47f9803577d8 2027 international intake, ten handbook sites, offer ID and active reader digest unknown. 743fbd9c-022a-4421-b42f-5e4a644c2c7b SHA-256 0a088740bd7035d20ae2970528d7bf00e899b52d008d300217916dffeab7f9c3.
Trace #3794 source pass, term role unresolved. PC and COORD trace signed writer source, binding and current consumer values. No new capture.
Result Term 1 2027 held before and after. Website delivery trace affirmative, Zoho record only, no payload, receipt or new change proved.
NEXT compare same CM33 signed admission with international half-years, Anytime and CL29 positive. Check exact active authority before action.
WHILE BLOCKED verify the decision on UOW 096746G NP row 023a1601 and ten UTS fallback counts under #3791. Use #3785 for Monash 121158E, no repeated reader job.
Remaining 12,378 stage positions and 22,794 present basics require full same-key mapping, retained and consumer reconciliation. 44 core India and Nepal checks plus 22 extensions completed here. Keep existing holds. Check previous receipts, no duplicate review or retry.
```

## PC-S3-FC-05 · AU53-34 · 19 Dec 2026 11:35:38 AEDT · #3797 and #3800 · read recovery

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: Master Plan §3b · #3800 read selection, addressed to COORD-S1 and SS-Programme-Control

BLOCKED | 11:35:38 AEDT PC-S3-FC-05 #3800 | Monash 00008C 121158E faba460e, C2013 ev 51ea59d2 is the above-limit rejection control only | Build's row-count screen → recovery item identity unproved | 47 within earlier count test, no matching pending item IDs or verdicts supplied. A pending course_entry_first_read item is required for stored replay. A held_partial outcome alone does not establish one | 47 candidates reported across the wider set, eligible count unknown | COORD reconcile current course, pending item, source hash and actual single-course plan. PC retain protected decision for 134 above 19 | retry only on current authorised route and exact eligible proof | checking the existing outcome register and incident controls

Pilot [planner](<https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations-archive/20261107130000_cf247_aer_stored_read_recovery.sql#L120-L179>) and [first-read selector](<https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261201170000_cf247_s1364_aer_e16_refused_page_waits.sql#L41-L109>) are separate. With a pending item, check same page, no busy or superseding read, retained rows, recomposed count and correction gate. Without a pending item, separate courses with active or proposed requirements from actual first-read gaps. A higher limit alone cannot admit any. Check the live selector and avoid the provider Run action, which may include unrelated sources. No execution, SQL, capture, spend or setting change. Retain #3805, #3773–75 and #3794 holds.

## PC-S3-FC-05 · AU53-34 · 19 Dec 2026 11:44:10 AEDT · #3812 resolved to 47 keys · #3815 read evidence

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: #3797, #3800 · F-AER and F-INT · Master Plan §3b · COORD-S1 and SS-Programme-Control

BLOCKED | 11:44:10 AEDT PC-S3-FC-05 #3800 | Deakin 060431B fd56dbda-57a7-4e74-8853-a93adc70bb94 item 7a7c9895-c228-450a-9073-890a38768df2 hash 1836e98ed4ff | only pending course item among 47 → corrected read still drops 6 printed requirements | signed status shows 1 waiting candidate, 0 complete packets, 0 active course rows | 1 item held, 46 with no review ID | COORD and PC preserve Layer 4. Reconcile the missing six on that item with its existing owner | changed complete proof only | 14 distinct first-read checks below

**No eligible stored replay identified.** Signed-in Admin v2.17.0 at 1920 × 975, client 1920, DPR 1. [Entry requirements](https://coursefinder-pilot.techm.workers.dev/#entry-requirements) → Resolution inspection → Course outcome register, built 19 Dec 11:26:23 AEDT, 30,995 rows. Export SHA-256 588ce77fb01adac3791cc0f57d8963b2b98999d41060fb0d3b47b0d61d264f50. Filter read_reason held_partial: over_row_limit, count distinct UUIDs. **181 = 179 AU + 2 NZ**. 134 above 19 (all AU), 47 at or below 19. This reproduces Build's split by printed row count. Current caps attributed to #3800 only. No live cap change. For all 45 AU keys checked Course entry requirements → Course title or code (UUID) → Read / refresh status, 11:40–42 AEDT. No Run action. NZ excluded.

| Observed status | Count | Disposition |
|---|---:|---|
| Ready to start, no course rows | 14 | 6 UniSQ with no active provider answer in this report. 8 provider-level only (2 ACU, 1 Flinders, 5 UNSW). COORD check the automatic first-read selection and return exact status or exclusion to the owning teams. |
| Ready to start, active course rows | 19 | 13 Adelaide, 6 Deakin. Compare missing components against newer bound copies. Preserve the active rows. Excluded by first-read selection while active. |
| Already up to date | 6 | 1 Adelaide, 1 ANU, 1 Deakin, 3 Wollongong. Same stored copy, active course rows. No repeat. |
| Source unavailable | 5 | Exact-title identity refused by this control. Compare the operative AER title rule and binding, no relaxation. |
| Waiting for a person | 1 | Deakin above. This is a completeness hold. No decision-ready packet. |
| Outside AU53 | 2 | CH3730 and WK2342 in NZ. No pending ID. No action. |

**Two separate issues for PC and COORD.** [Single-course plan](<https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations-archive/20261110220000_cf247_aer_read_now.sql#L287-L354>) offers a new AI course read on the 33, with possible cost and Layer 4 review. The 33 all display a newer stored copy than the last skipped read. They are neither a pending-item replay nor an independently qualified admission. Do not start a provider run. For 14, check [first-read selection](<https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations/20261201170000_cf247_s1364_aer_e16_refused_page_waits.sql#L41-L109>), deterministic outcome, retry signature, active/proposed rows, current authority and effective source before release. A permitted automatic selection may still have separate blocks. Start with 094756M, then its five UniSQ siblings. There are **51 existing course rows** across 25 of the 45 AU courses, no attribution as gains.

BLOCKED | 11:44:10 AEDT #3812, 094756M 3895e4e7-6e00-4b2b-a3a4-969c7ab1189c | last read states 8 requirements, limit 6, E13 → register classifies as no_requirement_published | 24 of 181 misclassified as source absence on this evidence, 9 of 47 and 15 above 19 | PC route to Build for the existing [outcome classification](<https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/migrations-archive/20261030300000_cf247_aer_course_outcome_register.sql#L98-L130>), skipped after row limit is a technical hold. Preserve real absence control 097033M (read_reason says page does not state it) | recheck on changed classifier and next build. No code authority implied | continue CM33

### Exact comparisons for #3800

CHECK = 14 inspect selection, ACTIVE = 19 preserve active rows, SAME = 6 no retry, IDENTITY = 5 denied, L4 = 1 incomplete. Hash is the current stored prefix displayed by the status panel. Old need/limit is from the refused read, not a count from the newer copy. Dates in 2026 AEDT. NZ carries only export evidence.

| Code | Course ID | Old need/limit | Stored prefix | Copy / last read | Active course rows | Action |
|---|---|---:|---|---|---:|---|
| 079454F | faee028a-a344-4fd8-8eb4-07a6fb3e3fec | 7/6 | 84a36847b28f | 5 Dec / 11 Nov | 0 | CHECK |
| 001300B | 3eba7c00-63e7-4880-9d66-c4820a68cecb | 7/6 | 009d773f8f08 | 12 Dec / 11 Nov | 0 | CHECK |
| 107187F | b2d6fa2f-9df2-4066-b2a3-4c918fdc1686 | 7/6 | cca0a15ee8ce | 5 Dec / 13 Nov | 0 | CHECK |
| 094756M | 3895e4e7-6e00-4b2b-a3a4-969c7ab1189c | 8/6 | e960f3ece433 | 6 Dec / 11 Nov | 0 | CHECK |
| 092730D | 9ee24339-c7ac-45e7-a1ef-54f95ae0a1d6 | 10/6 | 6412d08310f9 | 6 Dec / 12 Nov | 0 | CHECK |
| 093873C | a52a13a6-b97f-4a17-b46b-ace7ef1fb4f3 | 7/6 | 93c2ccb2830f | 6 Dec / 12 Nov | 0 | CHECK |
| 077427C | fcea2ea4-ead8-4363-b281-be9a4d0500c1 | 7/6 | a5b40b975e58 | 6 Dec / 12 Nov | 0 | CHECK |
| 093153B | ed688549-f9c2-4695-8793-2fdeaf0fe8d3 | 12/6 | 38876bc4c336 | 6 Dec / 13 Nov | 0 | CHECK |
| 062647C | 9d6a52e2-2b22-4848-86e7-7602ef127295 | 7/6 | 330149aff6d8 | 6 Dec / 13 Nov | 0 | CHECK |
| 0101081 | 2bc98808-548a-4c6d-b3b6-d2343a237afe | 11/9 | 7f67ff8738dd | 11 Dec / 27 Nov | 0 | CHECK |
| 0101083 | e2f45dd6-f946-4e57-bac4-6abc80705c06 | 10/9 | a39e06e62091 | 15 Dec / 27 Nov | 0 | CHECK |
| 077867A | 3a4487e5-023f-4164-8a3d-7111ebb81049 | 11/9 | c9c960bc0df3 | 11 Dec / 27 Nov | 0 | CHECK |
| 008727G | 6c3167f1-879a-499b-85b0-b1c3dbce5e6f | 10/9 | cac787414f19 | 11 Dec / 27 Nov | 0 | CHECK |
| 081121J | 989f993b-8f82-4b29-9941-8e9bfc229294 | 10/9 | b212af54c385 | 14 Dec / 27 Nov | 0 | CHECK |
| 115675A | 08340795-d6e3-491c-9eb7-3dca11f42db9 | 8/7 | 9492298faaae | 3 Dec / 11 Nov | 3 | ACTIVE |
| 115711B | adb0fd6b-d06f-4e2f-895e-60b92adf37d3 | 8/7 | 2ddb653a0ae0 | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115713M | 67a8bc26-6bf7-4ea9-b2cc-c84e60ac8039 | 9/7 | cda77cd2a11f | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115738B | 5831260c-d681-47c4-a7d7-0ea2516938c5 | 9/7 | 92dfc1d19990 | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115739A | c0dc5799-d71f-4316-a482-1da5321ec8b0 | 9/7 | eae03b4cf639 | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115749K | ed9739e8-c601-45ff-b393-79b4b36aa5e2 | 8/7 | a1d09f2bff5d | 3 Dec / 13 Nov | 3 | ACTIVE |
| 118396F | 8471e59f-4d01-4d1e-81e8-2979190a00cf | 8/7 | 0d447a56c4dd | 3 Dec / 13 Nov | 3 | ACTIVE |
| 119371G | 94b7966c-6f9a-4825-bf63-d32ac1f2390d | 8/7 | d14b0884da0e | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115751E | 78e2fc66-fa65-4f77-acd0-b47616bcba98 | 8/7 | 6ee910e29df6 | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115761C | faad444e-6b44-464b-b27d-c658e97e68eb | 8/7 | 777cb6a0f0e9 | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115763A | b12d4f7e-f1c0-47b9-b913-66b4f32a6de8 | 14/7 | fc1bf226053e | 3 Dec / 13 Nov | 3 | ACTIVE |
| 115954E | d8fe91a6-c3aa-4844-9b9f-f48100bf73f4 | 17/7 | a36d12069aff | 3 Dec / 13 Nov | 1 | ACTIVE |
| 115955D | 57d89615-07f1-48ba-a837-b9095ff63f1f | 16/7 | 56bdcf634ff9 | 3 Dec / 13 Nov | 1 | ACTIVE |
| 089566D | 1980ab1b-8ff2-4c52-8df0-de8c3708149c | 8/7 | 9cc70cca3dac | 5 Dec / 27 Nov | 1 | ACTIVE |
| 113508K | cc073821-0b14-4e6f-8467-c13db66aebb7 | 10/7 | b60fa1a97b84 | 5 Dec / 28 Nov | 1 | ACTIVE |
| 116267J | c2d3425d-5e54-4cc4-bbff-8f345552d240 | 8/7 | 12b1bb323f3d | 5 Dec / 28 Nov | 1 | ACTIVE |
| 075376C | 10d34659-8bf9-4396-8745-49d4a21b7741 | 8/7 | 38c23d9cccd0 | 3 Dec / 27 Nov | 1 | ACTIVE |
| 097569A | 93cf98c6-bf77-4c9b-8f95-3d11b704ad60 | 12/7 | 9b12b2f455c0 | 5 Dec / 28 Nov | 2 | ACTIVE |
| 089567C | 04ebf3a8-7c45-49ed-8bfc-34aa52ee2608 | 11/7 | 21bf8ba62d34 | 3 Dec / 27 Nov | 1 | ACTIVE |
| 115693K | 4915af52-a2b2-42a5-a920-0c832cf0fe80 | 13/7 | 3a5e18c1a636 | 2 Nov / 27 Nov | 4 | SAME |
| 043746B | 01a4a135-0976-4acf-9d63-b4efe1082501 | 13/11 | 313f5a7d25c4 | 3 Nov / 28 Nov | 1 | SAME |
| 080118A | a4db6f7d-9d96-4ba0-af41-4851b3c25371 | 8/7 | 5059f411bf35 | 2 Nov / 28 Nov | 1 | SAME |
| 120007F | e59d6416-a8ce-4993-83bc-44d86d213208 | 8/6 | d918e9954217 | 2 Nov / 13 Nov | 1 | SAME |
| 120008E | 167a2cb3-c2b5-42db-a8b1-abb461bd00ac | 7/6 | 176d10aa8fa3 | 2 Nov / 13 Nov | 1 | SAME |
| 120009D | 2162d4a3-50c7-460e-b6d8-e1a00e13114a | 8/6 | 107fa0cd45ad | 2 Nov / 13 Nov | 1 | SAME |
| 111443E | 85c01cc3-c8e8-4ac5-93b3-0e54083bbc52 | 11/7 | 87920618bd8a | 2 Nov / 12 Nov | 0 | IDENTITY |
| 111440H | 9164830d-516d-400d-a82d-63adc50ae2e0 | 17/7 | 847eeaefe952 | 2 Nov / 13 Nov | 0 | IDENTITY |
| 064187K | 8fd77ee3-9e47-450f-80a7-6a2bec717e4b | 7/6 | a0227893262e | 2 Nov / 11 Nov | 0 | IDENTITY |
| 116129H | 47c1b003-0208-48b2-8b33-4025806084a3 | 7/6 | 35896320ae64 | 2 Nov / 13 Nov | 0 | IDENTITY |
| 114684H | b6c856d6-cf69-479c-a759-e5a0f773bc73 | 12/6 | b252302d22d6 | 6 Dec / 11 Nov | 0 | IDENTITY |
| 060431B | fd56dbda-57a7-4e74-8853-a93adc70bb94 | 8/7 | 1836e98ed4ff | 19 Nov / 29 Nov | 0 | L4 |
| CH3730 | cea662c7-272a-410c-a2b2-eb12ebd2c2dd | 14/6 | — | — | — | NZ |
| WK2342 | 48fb18ef-3ed4-40a0-9947-3f8aa288920a | 7/6 | — | — | — | NZ |

### Incident update · 00219C CM33 and 00099F

BLOCKED | 11:44:10 AEDT PC-S3-FC-05 #3794 | CM33 105148G 98a5f794-9e8f-4dda-abdf-47f9803577d8 | Admin list 8 March 2027, detail Term 1. Two D74 proofs have the same value → actual originating write and applicable clause still absent | 1 course. [Coverage](https://coursefinder-pilot.techm.workers.dev/#coverage) release 20261217185600, both paths 12–19 Dec 11:38 AEDT, 16 attempts | COORD and PC get original signed intake receipt, source boundaries and actual consumer fields. No withdrawal or inference about the origin | changed evidence or authorised incident disposition | compare proof inputs below

- ar:117515, 17 Dec 18:00, build c769bd8e2940, settings d4001a0cf76e, rules 3baf1d9f4f, hash 347d3cb19926, FIELD_HELD_LEFT_TO_SWEEP. No writer decision for this page in recent batches.
- ar:20136, 14 Dec 10:17, build 8932310b5ecc, settings bbf91b001488, rules a50b1e7ac2, hash 62cc5e1615c5, run 890 FIELD_ALREADY_FILLED, same_course true and proof_ok true. Both proofs show session Term 1 2027-03-08, campus empty, calendar_scope null, year_basis page, 12 quote characters. Neither is the original receipt or proves an adjacent-card error. Preserve CL29 097033M. No reader confirmation.
- UTS 113421F had zero attempts in that seven-day diagnostic search. This does not clear older writes. AER export shows one active course row each on 113421F (exact title) and 036581K (CRICOS). Check dependent provenance. Preserve #3773–75, #3780–82 and #3805. No actual consumer response in this diagnostic view.

**This check:** 45 Australian statuses and 2 NZ exclusions. 0 ready stored replays, 0 qualified exact admissions established, 0 submitted, 0 written, 0 new retained or published results verified. No AI calls, tokens or cost, no Firecrawl credits, no production setting, SQL, cron, replay or transfer of ownership. Shared balances unknown. Next work is the two CM33 proof inputs, signed incident evidence and exact authorised outcomes.

## PC-S3-FC-05 · AU53-34 · 19 Dec 2026 11:46:53 AEDT · CM33 proof conflict established, UTS scope extended for review

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig · Codex / GPT-6 / Not exposed  
Assignment: #3794, #3797, #3816 · Master Plan §3b · to COORD-S1 and SS-Programme-Control

BLOCKED | 11:46:53 AEDT #3794 | 00219C CM33 105148G 98a5f794-9e8f-4dda-abdf-47f9803577d8 international 2027 intakes | official code, capture time and hash match → proof accepts a term outside the course | the course says Anytime. Only the Graduate Certificate in Research under Related Courses says Term 1, 2027. Both D74 proofs return Term 1, 8 March 2027 for CM33, 12 quote characters. No such CM33 date in the rendered copies | 2 builds, 1 distinct key. Original receipt and live payloads unknown | COORD isolate and independently check scope, PC keep the incident open and decide authorised containment. Preserve unrelated working rules | verify original writer receipt and applicable calendar, show this refusal and a genuine term control before any release | inspect other research awards

Signed-in Admin v2.17.0, Evidence → Advanced → Hash prefix, selected exact capture times and verified full hashes, URL, code and rendered text. Both copies are international CM33 at [the same course URL](https://www.cqu.edu.au/courses/cm33/doctor-of-philosophy-industry?audience=INTERNATIONAL). A hash has several capture times. The two matching copies are:
- ar:117515 · 17 Dec 17:51 AEDT · f0537f76-e47f-417c-b5a5-6264bf6489ae · 347d3cb199267a081da5fd75fe5f4fbe826afe2a43240f4eff9ab03e6b72af72 · build c769bd8e2940. No writer decision.
- ar:20136 · 12 Dec 03:59 AEDT · 68ba2422-10eb-4f2b-a3b5-aa7ad815b46a · 62cc5e1615c56720b60ddb33a02fffab3470c9bff6249df1197ad53bed6b7d09 · build 8932310b5ecc. FIELD_ALREADY_FILLED on 14 Dec. Neither event explains the original write.

**Proposed change for independent qualification, no save or release.** Extraction must take the international award's own Next intake or Next start term block within the verified code and location scope. Stop at Related Courses and exclude other awards. Keep Anytime as non-dated information. Acceptance must bind the quoted term to the same own block, course, audience, year, site and applicable start rule before any calendar lookup. A same-course page match alone cannot pass. Reject both copies. Preserve CL29 097033M's own term label, requiring separate proof for its date. Never convert a research half-year to Term 1. Confirm effective configuration and signed reader first.

BLOCKED | 11:46:53 AEDT #3774–75 | UTS 117553F / 040941A Bachelor of IT → third bound registration 116723A (20fbb492-d04a-49f4-be28-74180a438cf4) shares the URL via exact title, 3 active academic entry rows | #3816 export, domain + full URL equality on the 16 A rows. All 16 bound by exact title. 11 have 23 active course entry rows in total, five only provider outcomes. No attribution to the mismatched copy without lineage | PC/COORD compare 116723A signed source and receipts separately, do not add it to the 33 intake rows. Another URL match, Architecture 107469G on the Laws URL, already has mismatch status and is excluded | evidence of registration relationships, scope and actual consumer results | keep existing ownership, holds and unrelated processing

No production action or new admission. #3816 merged aa97d5885afcb4137da893281e8322cf737b5523 and read back. Zero protected changes.

## PC-S3-FC-05 · AU53-34 · 19 Dec 2026 12:16:47 AEDT · #3797 / #3800 incident scope and read disposition

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Master Plan §3b · RM0 · F-AER and F-INT · COORD-S1 and SS-Programme-Control

**No stored read in the 47 is ready to replay on the evidence checked.** [#3816](https://github.com/msinghbs-ai/coursefinder-admin/pull/3816) lists every key. 46 lack a review item and the other is incomplete. 45 AU statuses checked, 2 NZ excluded. Of the 45, 14 need selection checks, 25 have active course rows, 5 fail identity, 1 Deakin item is still held. Keep the separate 134 over 19 held. A fresh read can incur spend and require review. The original printed count cannot certify another copy. No submission, admission, change of binding, withdrawal, release, capture, paid call, setting, schedule, direct SQL, migration or new deployment in this work. No extra verified retention or consumer gain. Existing claim and approvals unchanged.

### Incident decisions in priority order

1. **Wollongong 00102E Nepal.** [Build #3819](https://github.com/msinghbs-ai/coursefinder-admin/pull/3819) confirmed 096746G returns the incorrect 2.3 through both Website payload functions. [#3821](https://github.com/msinghbs-ai/coursefinder-admin/pull/3821) found 25/25 in a resolver sample. Up to 123 active bachelors at risk, actual reach unknown. [PC ACCEPT-0028 #3823](https://github.com/msinghbs-ai/coursefinder-admin/pull/3823) independently confirms the live resolver conflict and calls for HOLD of affected release only. COORD coordinates containment. The authorised incident owner must verify full identity, scope and provenance and obtain separate explicit Admin approval before quarantining only 023a1601 via the existing curator route. No approval, quarantine or correction is asserted here. Foundation 2.3, Group 1 3.0, Group 2 3.4 and Group 3 dash. Do not copy a number across groups. Preserve country, qualification, scale, board, footnotes and higher course overrides. Require exact offering and group before use. [#3820](https://github.com/msinghbs-ai/coursefinder-admin/pull/3820) identifies why the standard check misses Nepal. Verify 096746G and 113585H with NP supplied, ID equality, cache and actual Website, Portal and Zoho v3 responses. A country-less v2 result cannot clear v3. No independent live edge response in this work.
2. **CQU 00219C.** Five D74 intake proofs on four international research registrations select the same unsupported term. See signed-in checks below. COORD verify original writer source and independent extraction and acceptance controls. PC decide containment under the existing incident. Catalogue presence and proof do not establish the original cause or external publication.
3. **UTS 00099F.** Retain #3774–75 and #3792 decisions for 16 registrations and 33 intake rows. [#3817](https://github.com/msinghbs-ai/coursefinder-admin/pull/3817) third registration 116723A 20fbb492-d04a-49f4-be28-74180a438cf4 is a separate lead. Three active entry rows, domestic minimum, prior qualification and subject requirement. Signed status shows 2 Nov 22:37 hash fbb5bc6d5934, last filled 26 Nov 22:18. The matching archive labelled 117553F prints only 040941A, including the domestic rank 78.15. A 17 Dec 15:42 copy labelled 116723A still prints only 040941A. Both are at the shared Bachelor of IT address. Require the printed registration or independently verified relationship before transfer. Compare the three original receipts and consumer payloads separately. The catalogue fee, IELTS and intake fields cannot be attributed to either copy on this evidence.
   - 2 Nov · 0aaf7de0-9d66-47af-8d1e-48a621edd156 · fbb5bc6d5934c9fec7276803c0479520c44eaa16d2e065d2fa6beea4b0a392c2
   - 17 Dec · a3be60ec-95fa-46a3-bed4-321834b004cf · 6c1d9b4354aab748461aad4e0fc583c2a148679b0528a22064288d3d863be11b

### CQU intake boundary · continuation of #3794 and #3817

```text
BLOCKED | 12:16:47 AEDT PC-S3-FC-05 | 00219C 075084D 37288b8e-0220-4dc0-9b12-3386560d96c9 international 2027 ar:155231 and three siblings | registration and stored evidence match → term belongs to a related course | own block lists research half-years, D74 returns Term 1 dated 8 Mar 2027 | 5 conflicting proofs, 4 distinct catalogue keys, 4 builds, no original receipt established | COORD independently qualify scope and inspect original evidence. PC decide containment | retry on verified source, calendar and signed scope decision | preserve two valid course-term controls
```

Signed Admin v2.17.0 at 1920 × 975, client 1920, DPR 1. Coverage and completeness → Admission diagnostics (20261217185600, both paths, seven days) matched to Evidence by capture time and hash, registration and audience. Compared rendered page and Text including options. Checked the 2027 term occurrences on both sides of Related Courses. Times below AEDT. Stored text comparison only. No reader run or signed configuration change.

| Course | Course UUID | Proof / reader | Captured | Evidence ID and SHA-256 | Course section |
|---|---|---|---|---|---|
| CM33 105148G | 98a5f794-9e8f-4dda-abdf-47f9803577d8 | ar:117515 / c769bd8e2940 | 17 Dec 17:51 | f0537f76-e47f-417c-b5a5-6264bf6489ae · 347d3cb199267a081da5fd75fe5f4fbe826afe2a43240f4eff9ab03e6b72af72 | Anytime and research half-years |
| CM33 105148G | 98a5f794-9e8f-4dda-abdf-47f9803577d8 | ar:20136 / 8932310b5ecc | 12 Dec 03:59 | 68ba2422-10eb-4f2b-a3b5-aa7ad815b46a · 62cc5e1615c56720b60ddb33a02fffab3470c9bff6249df1197ad53bed6b7d09 | Anytime and research half-years |
| CQ16 075084D | 37288b8e-0220-4dc0-9b12-3386560d96c9 | ar:155231 / c32e03af1086 | 18 Dec 17:53 | 369283a4-2de3-461a-a1e7-696862b18f26 · 7b1fe341c8e336027e84714234de1cbc5ef4aff27a2f8198c03802049bf3a6ab | First Half of Year and Second Half of Year |
| CL81 0100976 | 0e329e74-afb3-4381-924c-e563e0e4b216 | ar:135920 / ac30cc2eddfd | 18 Dec 10:46 | c829f562-43d2-4552-8117-21dbd22c949d · cb2c156508c36a70c4e644ebfcab9b53fd113743603017c3a7f47ff9c0043ac9 | First Half of Year and Second Half of Year |
| CL80 0100975 | 1ae7603d-6729-411d-9031-d966bf188044 | ar:143511 / c32e03af1086 | 18 Dec 21:03 | f36d8152-4d43-4695-80bf-ed4e5e8fb303 · 0a7dada596e31b814104aed60aa839e6ace84bc379d1cc4fbad9995dd5cee54b | First Half of Year and Second Half of Year |
| CL29 097033M | 1f5de829-fc6e-4069-8236-41518ac81166 | ar:143352 / c32e03af1086 | 18 Dec 21:03 | 32ed5479-f88f-4f5c-a7cf-76d0733e5ec0 · 9264184fac8f9e9a075fcf000228477ce7a17f7a1d692814fdea5be5e25da41a | Cairns • Term 1, 2027 in the course section |
| CL58 097842M | 7fccf917-4097-462b-88fa-3f853fd50083 | ar:143746 / c32e03af1086 | 18 Dec 21:05 | 58e16920-4f5d-41a9-b7b2-94ad86906c45 · 2a7bec1dc3e9b82452c495be98c7ca83bfb04b9c915734b64dcb3b04e95e29be | Anytime heading • own Intakes include Terms 1, 2 and 3 of 2027 |

For each of the first five, the owned part has First and Second Half of Year, zero Term 1/2/3 for 2027. After the boundary one Term 1, 2027 occurs on Graduate Certificate in Research. Each D74 proof has session Term 1, 2027-03-08, empty campus, calendar_scope null, year_basis page and quote length 12. Rules a50b1e7ac2 for ar:20136 and 3baf1d9f4f on the other four conflicts. One FIELD_ALREADY_FILLED and four FIELD_HELD_LEFT_TO_SWEEP. The four catalogue dates are present. These events establish no new write. The observed c32e03af1086 events do not establish release or change the HOLD.

**Paired change for review.** Restrict extraction to the verified international course and applicable location. Take its own Next start term and Intakes options, stopping before related awards, including for any alternate text source. Keep research half-years as periods and Anytime as undated. De-duplicate repeated options within the same offer. Require matching course, year, audience, location, term and an applicable dated start or approved calendar in acceptance. Require the quoted term to belong to the same block. Reject missing boundaries or ambiguous ownership for review. A heading-only rule loses CL58's three genuine options. A whole-page match misassigns the five negative terms. Text comparison excluded all five and retained four distinct course-term pairs across both controls. Calendar dates were not independently certified. This is a proposed scope test, not a deployment. [Reader at inspected Pilot revision](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/270a66be722da11b24123fb16278eefa5ec961a9/supabase/functions/coverage-sweep/ondemand.ts#L545-L589) consumes prepared text. COORD verify the effective parent and both proof and candidate paths before deciding whether existing configuration suffices.

### Monash · all 11 prior India comparisons cross-checked against today's bound source

Using the #3816 export (537 Monash, 504 bound, 32 mismatch, one with no status), joined by exact UUID to the [prior board and Global controls](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-44.csv). Signed course statuses checked against UUID and course URL, including C3002 and B2021. All 11 use /study/course/{course code}?international=true and CRICOS basis. Ten displayed bound hashes differ from the academic table evidence. This is a comparison of copies. The original read inputs for the nine already filled courses are unproved here. A changed hash alone is insufficient to switch links or refresh.

| CRICOS | Course | Bound hash prefix | Board evidence ID | Board hash prefix | Active course rows | Current disposition |
|---|---|---|---|---|---:|---|
| 121158E | C2013 | e82a4fc23f1d | 29537176-5499-4684-9b5f-476eebfeef71 | 4f1c247347fa | 1 | Old address, held 39/19 |
| 121160M | C3002 | 58ee613ef98b | 2e76b492-9b26-4831-af1f-3e4baaa6a060 | 58ee613ef98b | 0 | Matching prefix, held 43/19, incomplete |
| 084690G | B2021 | b3742092af11 | 4a2d057a-b1c4-4e9d-b55e-443df2463d7b | 7167b15972a2 | 6 | Changed copy, earlier fill, no pending ID |
| 090745B | F6003 | d78f5d582e6e | 0992aeb8-3ffe-4ac7-a6e9-51c9fbbde203 | 64ce9cec2523 | 2 | Changed copy, earlier fill, no pending ID |
| 113072M | A2019 | 048783fb4829 | 283f7403-1654-45e8-81c1-0f8a529c4beb | 48da0231c545 | 6 | Changed copy, earlier fill, no pending ID |
| 056414D | B2000 | d7ee8ef0f1fd | b7c8576c-ed68-4cf1-a792-5389f09a6525 | f4add9080d10 | 6 | Changed copy, earlier fill, no pending ID |
| 115272J | B2050 | eca7b6e77ead | 61052d01-54aa-4709-8120-82c8aa1e5c5e | 593cc9c2f16b | 6 | Changed copy, earlier fill, no pending ID |
| 103004F | A2015 | 4f483426840b | d18881c5-bd9a-4f1a-a79b-ceea3eecb6cc | da3a93e05200 | 5 | Changed copy, earlier fill, no pending ID |
| 115056F | D2003 | 6fa4afdf1369 | c0439ab4-9c27-4ca4-9036-3146f377cf81 | b14ec70668d8 | 3 | Changed copy, earlier fill, no pending ID |
| 115388H | M2019 | 4bf046e04536 | 17b32e54-f20f-4a76-b7da-bdc44e7f74be | 778eb4cc9cca | 6 | Changed copy, earlier fill, no pending ID |
| 003968G | S2006 | 909440461851 | 55e4b98b-84ef-40e5-9944-4fd3669f8c60 | c26780f98fee | 5 | Changed copy, earlier fill, no pending ID |

- **121158E.** #3821 traced old bound 51ea59d2 and a different active link carrying 29537176. 75% CBSE and 70% ISC remain separate. Establish the page of record with COORD and UniScout first. See Build's [#3822](https://github.com/msinghbs-ai/coursefinder-admin/pull/3822) existing re-find path. Its 263 figure is Build's population, no bulk authority.
- **121160M.** Different outcome. Prefix matches the board evidence 58ee613ef98b (12 Nov). 83% CBSE and 77% ISC. 28 Nov skip with 43 requirements against 19. Layer 4 item 3664bcb1-3dd4-4187-baef-6428c58f0feb has one waiting candidate, zero complete packets, zero active course rows and no automatic recovery available. Only a complete, independently qualified route can proceed. No page move inferred. This key is outside the 47.
- **Nine other registrations.** 45 active course rows. Bound copies from 2 Nov postdate the 31 Oct or 1 Nov fills. Keep all existing rows including Global overrides. Check each page of record and exact board and prerequisite coverage before any new read. No Nepal score inferred. For all 11 keep #3785 paired rules, bind evidence to the selected course and offer, and do not substitute later evidence for the original receipt.

Private register read back, **38 new rows, 456 cells** across six owned tabs, including Monash entry 79–89 and CQU 69–75. No other owner's tab edited. #3797 previous portfolio evidence remains in place. The counts there are reconciliation positions, not certified admissions.

### Handover prompts and restart

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Existing COORD-S1 / Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | RM0 | Master Plan §3b
RETURN RESPONSE TO: S3-FieldConfig and SS-Programme-Control

Read PC-S3-FC-05 results on main and #3816. Coordinate #3823 containment first. Keep separate Admin approval with the incident owner. Independently qualify the CQU boundary and both genuine controls. Trace writer provenance for all four, plus the separate UTS 116723A AER rows. Verify explicit NP on 096746G and 113585H. Check the automatic selector for 094756M and the 13 siblings flagged CHECK, including active/proposed rows, applicable page, signatures and authority. Confirm Monash page of record per key, keeping C3002 separate. Return exact approvals, exclusions and receipt/retention/consumer evidence for eligible existing routes. No provider run or blanket replay.

Roadmap engagement logging (required). Use the item ID in this prompt and follow
docs/platform/AGENT-OPERATING-MODEL.md#roadmap-milestones-and-human-engagement-time.
Before replying to each substantive human interaction, append and verify one row
in docs/Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv on Admin main. Timestamp it in
Australia/Melbourne and record the item, activity, outcome, next action and
human minutes. Use at least 15 minutes and use 15 if no duration was supplied.
The prompt-generation discussion is Planning. Log Development for the separate
human request that starts or directs implementation. Count each human
engagement once. Exclude autonomous processing, CI and waiting time.
This handover is ENG-S3FC-20261219-3797-3800-RM0. Do not count it again.
```

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: SS-Programme-Control
REQUIRED AGENT: Existing SS-Programme-Control / ChatGPT
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | RM0 | Master Plan §3b
RETURN RESPONSE TO: S3-FieldConfig and COORD-S1

Read PC-S3-FC-05 results on main, #3819 and #3821. Verify #3823 containment of 023a1601 after the owner's separate approval, a separate group decision and explicit Nepal delivery checks. Decide the four CQU scope conflicts and UTS registration incident under the existing authorities. Keep unproven course dates, corrections, releases and paid reads held. Require independent decisions for the 14 selection checks and the 11 Monash comparisons. Return exact decision references, owners and permitted next actions.

Roadmap engagement logging (required). Use the item ID in this prompt and follow
docs/platform/AGENT-OPERATING-MODEL.md#roadmap-milestones-and-human-engagement-time.
Before replying to each substantive human interaction, append and verify one row
in docs/Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv on Admin main. Timestamp it in
Australia/Melbourne and record the item, activity, outcome, next action and
human minutes. Use at least 15 minutes and use 15 if no duration was supplied.
The prompt-generation discussion is Planning. Log Development for the separate
human request that starts or directs implementation. Count each human
engagement once. Exclude autonomous processing, CI and waiting time.
This handover is ENG-S3FC-20261219-3797-3800-RM0. Do not count it again.
```

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldConfig
REQUIRED AGENT: Existing S3-FieldConfig chat
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | RM0 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume on Admin main. Read AGENT-OPERATING-MODEL.md, AU53-34, incident decisions and changed outboxes.
Last verified 19 Dec 2026 12:16:47 AEDT. Admin #3816 and #3817 (500538b0978d8f18aec17b3523149297e81f2be3), #3819–21, baseline 5a9ac01ad3eb0b4665e02c1e471f751dce2ca8fe. Same claim, 38 added private rows verified. No unsaved production changes. Locate this record by PC-S3-FC-05 and time.
Key 00102E 096746G 755b84c6-746b-4422-b335-dc96df70288d, 2027 enquiry, NP School Leaving Certificate Examination, provider minimum 023a1601. Effective group, offer and year must be verified. Source 0f573983-6705-4a00-96f4-7631561cb0e2 SHA-256 4277ee15179db4985209acab3956c3d39f4dc6fc5bdbaec19d2fc68e93d5dccd. Run 0ff79fe4 entry-matrix-v0.1.4, partial admission s914.
Trace official table confirmed → wrong stored column. Build reports NP 2.3 on 25/25 resolver checks and both Website functions for 096746G. PC #3823 calls for affected release HOLD. COORD coordinates. Incident owner needs scoped approval. Retry on exact containment, correction receipt or new evidence.
Result unchanged by this lane. No submission, new batch or receipt. Edge, Zoho v3 NP and Portal unverified. No topic-wide change.
NEXT on decision verify old/new row, group and live NP responses for 096746G and 113585H, same IDs, then the exact affected set. On COORD qualification check 094756M e960f3ece433 and the other 13 #3816 CHECK cases against actual selection and receipt status.
WHILE BLOCKED check original CQU 075084D ar:155231 and CM33 ar:117515 writer evidence when available. Compare 097842M terms 1–3. Check changed Monash C2013 binding against 29537176 and C3002 held item 3664bcb1. Preserve UTS scope.
Remaining 0 unclassified of 47. 14 selection decisions, 25 active, 5 identity holds, 1 incomplete, 2 NZ excluded. 134 over cap separate. #3797 portfolio totals remain reconciliation positions. CQU four, UTS 16 plus one separate lead, UOW up to 123, Monash 22 board comparisons need independent decisions. Retain holds and check existing receipts first. No discovery restart.

Roadmap engagement logging (required). Use the item ID in this prompt and follow
docs/platform/AGENT-OPERATING-MODEL.md#roadmap-milestones-and-human-engagement-time.
Before replying to each substantive human interaction, append and verify one row
in docs/Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv on Admin main. Timestamp it in
Australia/Melbourne and record the item, activity, outcome, next action and
human minutes. Use at least 15 minutes and use 15 if no duration was supplied.
The prompt-generation discussion is Planning. Log Development for the separate
human request that starts or directs implementation. Count each human
engagement once. Exclude autonomous processing, CI and waiting time.
This handover is ENG-S3FC-20261219-3797-3800-RM0. Do not count it again.
```

## PC-S3-FC-05 · AU53-34 · 19 Dec 2026 12:21:56 AEDT · direct answer to #3825 · both Monash B2021 boards confirmed

Calling chat: SS-Programme-Control  
Responding chat: S3-FieldConfig  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Master Plan §3b · #3825 via COORD-S1 to S1-Build and SS-Programme-Control · continuation of #3824

**Yes.** The saved [international find-a-course page](https://www.monash.edu/study/courses/find-a-course/commerce-and-biomedical-science-b2021?international=true) prints both 2027 rows for Bachelor of Commerce and Bachelor of Biomedical Science, B2021, 084690G. [#3824](https://github.com/msinghbs-ai/coursefinder-admin/pull/3824) and the [44 controls](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Monash-44.csv) distinguish the compared source from the current AER binding.

```text
BLOCKED | 12:21:56 AEDT #3825 | 00008C 084690G 3e4802c3-df74-47b5-8f3e-782b97f4f473 India CBSE/ISC 2027 | full official table passes → the page used by AER differs | 12 Dec 4a2d057a prints 83% and 77%, AER bound to 2 Nov e7df1011 at /study/course/B2021, six active rows trace to 5 Oct 3c824a7b with neither board | 2 verified score rows on one copy, no admission | COORD and UniScout confirm effective page of record, offer, current approved operation and completeness | retry on changed authorised binding or rule only | preserve active and Global rows and #3823 incident priority
```

**Source check.** Signed Admin v2.17.0 → Evidence → Advanced → hash prefix 7167b15972a2. One current copy at 12 Dec 2026 00:54 AEDT labelled 084690G. Matched full technical ID 4a2d057a-b1c4-4e9d-b55e-443df2463d7b and downloaded only the existing archive. Independently recomputed SHA-256 7167b15972a2aefb0e7a0da64f81ccfcb0c3c34ab2e4b0857625dc2e6849817d on 2,082,664 bytes. The Text preview stops early. Offline inspection of the full course table excludes comments and scripts. No external fetch or production read job.

| Printed qualification | Minimum | Preserve with the score |
|---|---:|---|
| All India Senior School Certificate Examination | 83% | Best four academic subjects, excluding designated non-academic subjects. Final CBSE Marks Statement must show a pass. |
| Indian School Certificate Examination | 77% | Same calculation and exclusions. Final CISCE Statement of Marks must confirm award of the pass certificate. |

**Paired rule proposal on this input.** Require the exact CRICOS, international view, course code and course block. In `div.divTableRow[data-category="bachelor_of_commerce_and_bachelor_of_biomedical_science"]` require the paired headers Qualification and Entry Score - 2027 intake. Enumerate each country row once, including country options in the archive. Pair `.divTableCell.qual` only with `.divTableCell.score` in its own row. Join the same country and exact qualification in the calculation section. Accept the two percentage values only for India with the separate documents, exclusions and prerequisites preserved. Keep the alternative subject routes for English, mathematics and chemistry. Neither the country selector nor a generic score alone proves eligibility. Hold unsupported or ambiguous conditions and mismatched evidence.

**Before / after on this archive.** Six existing course rows and zero Indian boards per Build. Independent offline structure check gives one course table with 27 unique country/qualification pairs, 27 non-empty score cells, two Indian board matches. One Australian diploma is explicitly inapplicable. Never count it as a numeric threshold. ATAR 90, Global GCE 12 and IB 33 remain distinct. Zero matches using the wrong year (2026), different course category or Nepal in this table. Preserve the literal source labels. These 27 are table rows, not a reader output count or 27 proposed admissions. Prove the entire input on an approved route before any submission. This layout has qualification and score in sibling cells, distinct from board columns in #3825–26.

**C3002 clarification.** The matching 121160M evidence 2e76b492 itself uses the old course address. There are two official links per Build. Confirm the page of record as well as the 43/19 completeness hold. No automatic re-find, reader or partial replay. Updated and read back Monash entry rows 80–81 within the 38 rows reported in #3824. All earlier holds and independent responsibilities stand.

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldConfig
REQUIRED AGENT: Existing S3-FieldConfig chat
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | RM0 | Master Plan §3b
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Resume Admin main. Read the operating model, AU53-34, #3823–25, the full #3824 cursor and changed outboxes.
Last verified 19 Dec 2026 12:21:56 AEDT. Admin #3824 64c8b79ff38167c8ef0baf84b92a8b7e21e94979 read back. #3825 baseline 119feaaf564db0fe3ab24da87efd5d36be938306. Claim unchanged. No unsaved production changes.
Key Monash 00008C B2021 084690G 3e4802c3-df74-47b5-8f3e-782b97f4f473, academic entry India CBSE/ISC 2027. 4a2d057a-b1c4-4e9d-b55e-443df2463d7b SHA-256 7167b15972a2aefb0e7a0da64f81ccfcb0c3c34ab2e4b0857625dc2e6849817d. Effective offering and signed mapping/build unknown.
Trace 27 course-table rows and 2 Indian scores confirmed → AER bound to e7df1011. COORD/UniScout confirm page of record then independent full-table qualification. No re-find here.
Result 6 active rows from 3c824a7b unchanged. 0 Indian boards admitted, 0 new batch or receipt. Actual Website and Zoho remain unverified.
NEXT prioritise changed #3823 UOW incident decisions, explicit NP 096746G/113585H on authorised containment. Check COORD selection result on 094756M and 13 other #3816 CHECK cases.
WHILE BLOCKED verify original CQU 075084D ar:155231 receipt and UTS 116723A source when released. Check B2021 binding and C3002 review status only on change.
Remaining all 47 classified. 14 selection outcomes pending, 134 above cap separate. 11 Monash board pairs need independent scope, 4 CQU and 16 UTS plus 1 lead await incident decisions. Retain #3824 exclusions, no duplicate, no discovery restart.

Roadmap engagement logging (required). Use the item ID in this prompt and follow
docs/platform/AGENT-OPERATING-MODEL.md#roadmap-milestones-and-human-engagement-time.
Before replying to each substantive human interaction, append and verify one row
in docs/Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv on Admin main. Timestamp it in
Australia/Melbourne and record the item, activity, outcome, next action and
human minutes. Use at least 15 minutes and use 15 if no duration was supplied.
The prompt-generation discussion is Planning. Log Development for the separate
human request that starts or directs implementation. Count each human
engagement once. Exclude autonomous processing, CI and waiting time.
This handover is ENG-S3FC-20261219-3797-3800-RM0. Do not count it again.
```

## PC-S3-FC-05 · 19 Dec 2026 12:29:49 AEDT · Platform Admin directs one university at a time · Sydney 00026A

Calling chat: Platform Admin  
Responding chat: S3-FieldConfig  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: P0 · AU53-34 · Master Plan §3b · largest remaining university · RM0

**Active owner for Sydney investigation and configuration preparation: S3-FieldConfig.** Platform Admin has redirected this chat to the largest gap across AU53, one provider at a time, and is working with Build directly. No new Build assignment. Keep COORD-S1's existing releases, authorisations, work in flight and independent role. This is a claim on the work, not on a live writer. Do not duplicate the configuration or the link re-judgement. No change to protected ownership, settings, holds, shared index or jobs.

**Why Sydney.** [Latest comparable AU53 register](../../../v7.2/coord-s1/2026-12-18/coord-exports/AU53-PROVIDER-FIELD-REGISTER-v3.csv), 53 unique providers × ten positions, summed missing_now. 00026A = 2,562 across 649 courses, ahead of 00098G 2,419 and 04249J 2,126. Baseline only. 648 closing-date gaps, 177 one-field-short on that field. 234 earlier standard August intake candidates (222 Semester 2, 12 August), no inferred eligibility.

**Working now.** Apply the already deployed s2060 configuration contract to evidence a7cbfec6-a017-4195-b2a3-f198c09de314 and compare actual course layout, identity, annual start and distinct scope. Preserve December 2026 past dates, MD, DMD, honours, research, exceptional courses and differing course dates. Check 040576F against 00e4193f on the existing route. Retain 093857C hold and 108334C stream ambiguity. No activation or admission without current exact authority and independent qualification. No personal instructions to Build.

## PC-S3-FC-05 · 19 Dec 2026 13:04:47 AEDT · 00026A Sydney · first actionable comparisons · RM0

Calling chat: Platform Admin  
Responding chat: S3-FieldConfig  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: AU53-34 · Master Plan §3b · #3829 · Sydney until resolved

[649-course field comparison](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-Sydney-20261219.csv) · [Exact reviewed copies, rule drafts, checks and exclusions](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-Sydney-20261219.json) · [University evidence](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771620&range=A526:L567) · [Entry evidence](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743105&range=A11:L43). Both private logs read back, 42 and 33 rows. Catalogue 12:39:59 AEDT, diagnostic trace window ending 12:50–51. S3 retains source work. No engineering assignment or release from this record.

**Outcome.** 649 active international courses, 2,562 non-populated fields before review and no first fill from this work. 52 distinct stored course copies plus the university calendar opened in signed Admin. No new capture. These are evidence checks, not authorisations. No receipt, validator or consumer gain claimed. No changes to jobs, holds, approved scopes, funding, rules or production content.

**The next independent comparison is the delivery pair for 006430G and 064059G.** Pilot s2033, provider 68022bdf-43e8-44b3-ac14-e9eed9f71e83. Both copies print the 2027 international view, matching CRICOS and a single face-to-face study mode before Additional info. The linked draft uses all.delivery_patterns, all.delivery_mode_words and all.delivery_exclude_patterns. Unchanged reader helper on the observed text returns one on_campus mode, no unknown and a printed quote. A mixed or second unknown mode fails. Require a fresh check of actual canonical blanks despite the on_campus display, exact accepted copy, completed job, confirmed reader, campus consistency, locks, independently qualified digest and exact unexpired authority. Both catalogue copies still say needs_render. Never use the registered campus fallback as course proof. 272 delivery gaps divide into 263 without own identity, five title-only archive records, two restricted and two for comparison. No scope inferred from the request for Platform Admin authorisation.

**Fees.** 40 FEE_LEVEL_BAND_MISSING trace records resolve to six keys. Latest all-reason fee attempt for 006430G ar:146121 (AUD 52,200) and 064059G ar:146132 (AUD 53,900) has same_course true, total period, proof_ok false. The two signed 14 Dec international page hashes match ar:21879 and ar:21793. The later 18 Dec proof hashes differ and agree on values. Require an approved graduate_diploma total minimum and maximum independent of these examples. The keys are platform-wide. Do not fit a band to the 55 comparators, call them annual, or replay. On 023941J, 096315J and 096316G the inspected title-only copies mix prices without a verified international 2027 section. 106361E has no current bound copy in the export. Preserve Layer 4. The earlier 007446B IELTS 6.5 proposal also fails. All nine attempts show unqualified mapping. Latest ar:146227 has no score or components.

**Dates.** 264 blank 2 August positions on 247 courses. Exclude 28 honours, 59 without own CRICOS identity, ten with dual labels, one August-only, two with rendering issues, one internal and 14 other undergraduate routes. 132 single-label postgraduate records remain for page comparison, 97 with only deadline missing. Matched 15 of these plus the two rendering cases to actual course clauses. Six only lack deadline. 117 own text checks remain. The closing date is on those pages. The course start row has month only. Use #3832 only when its month proof is verified live. Preserve fully dated controls. Calendar 21532922… confirms 2 August 2027 and 29 May 2027. Refuse past S1, closed streams, honours including 25 June overrides, and divergent term, month, code, year, level, stream or route. No inferred offer UUID or exact activation.

**Entry and availability.** All 30 code-tagged academic_entry gaps labelled not_on_page have qualifications text. 29 show matching code and international 2027. Juris Doctor 071754C displays domestic content. Three of those 29 and two already populated registrations explicitly close their named stream to new applicants. Preserve all five existing fees, sibling streams and continuing students. 079224J is one short, and needs the full bachelor 65, science prerequisites, admission statement, animal handling and experience requirements and both tests. Course-only control 121051E should keep a bachelor or higher separately from the fallback awards. Existing deterministic reader on seven bounded excerpts returned no reading in six, and 5 without scale or alternatives for 116243F. Verify the independent course AER v2 settlement. No automatic guide activation, invented country conversions or replacement of active rows. 040576F is already bound by CRICOS on a different copy, restricted to returning students and has no S2. Preserve the 093857C hold.

```text
CALLING CHAT: S3-FieldConfig
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldConfig
REQUIRED AGENT: Existing S3-FieldConfig
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-V743-AU53-34 | PC-S3-FC-05 | Master Plan §3b | Sydney 00026A
RETURN RESPONSE TO: Platform Admin, existing COORD-S1 and SS-Programme-Control outbox

Resume Admin main, operating model and changed outboxes. Check #3829, #3832 and this record on main, claim retained.
Last verified 19 Dec 13:04:47 AEDT. Both Sydney logs read back. No unsaved production change.
Key 006430G 3c5162dd-a73f-42dc-9887-e31a9b1d4c5c, 064059G bf846a84-9179-4088-b6b3-0389620d8f7c, delivery, 2027 international. Evidence and SHA in JSON. Confirm new rule scope and reader independently.
Trace fee ar:146121 and ar:146132 held at platform band. Delivery pair tested on snippets only. No canonical blank inferred from coverage. No current authorisation inferred.
Result 0 receipts and no confirmed consumer delta. Keep protected rows.
NEXT recheck signed exact scope and COORD qualification, then follow eligible UniAdmit keys to receipt and both consumers. Never self-qualify.
WHILE BLOCKED continue Sydney PG_CHECK_OWN_TEXT and AER, separating course rules from the PDF. No captures, manual batch, SQL or Build assignment.
RM0 human engagement ENG-S3FC-20261219-SYDNEY-RM0 already logged. Do not count autonomous work.
```

## PC-S3-FC-05 · AU53-36 · 19 Dec 2026 13:42:05 AEDT · Sydney evidence complete for 132, UNSW to COORD-S1

Calling chat: Platform Admin  
Responding chat: S3-FieldConfig  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Two universities, one per existing workstream · Master Plan §3b · RM0

**Platform Admin direction received in this chat.** Split university work with COORD-S1, one at a time, and follow Build's plan and progress. This chat selected the University of Sydney and completed the outstanding page comparison before the PC takeover. Preserve PC's [#3838](https://github.com/msinghbs-ai/coursefinder-admin/pull/3838) Sydney claim as a single workstream. This is the outstanding evidence from [#3835](https://github.com/msinghbs-ai/coursefinder-admin/pull/3835). Do not open another investigation or a competing writer. The [132 exact courses](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-Sydney-20261219-S2.csv) and [exclusions and qualification controls](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-Sydney-20261219-S2.json) replace the previous 117 unchecked and 15 checked partition. All 117 original outstanding pages were checked by 13:17. Reuse these results, rechecking only changed inputs and required independent proofs.

```text
CALLING CHAT: S3-FieldConfig on direct Platform Admin instruction
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Existing COORD-S1
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: P0 PC-S3-FC-05 / AU53-36 | Master Plan §3b | 00098G UNSW Sydney now | RM0
RETURN RESPONSE TO: S3-FieldConfig and SS-Programme-Control via COORD-S1-TO-S1-BUILD.md

Take the UNSW 00098G investigation, both configuration rule sets and authorised admissions. Provider 22657140-1cb0-4fa7-91df-90518ea8b35b. Acknowledge the ownership change and reconcile any open work from S3-FieldEvidence before claiming live keys. Do not restart retired chats or duplicate a writer. PC follows Sydney 00026A and stays the independent reviewer for your UNSW changes. Continue independent review of Sydney drafts. Build remains engineering-only.

Read current main, operating model, Master Plan §3b, Recipe v0.8, AU53-36 and changed outboxes. Checkpoint https://github.com/msinghbs-ai/coursefinder-admin/blob/7174fe0a842e4ccee7a6efc83056c00cc707e4e9/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S3-FIELDEVIDENCE-TO-COORD-S1.md
UNSW 2027 and UNSW entry 2027 in the existing private register. Dated v3 denominator 648 courses, 2,419 gaps, 143 one short. Reconcile scope and current blanks, including three international flags and the later 343 fee gaps. 2,419 is for ranking only.
1. Take independently qualified current keys first. Check 17 matched offerings against changed 2027 official international closing clauses and actual intake IDs. Never convert 2026 Handbook or support pages to offers.
2. English 229 dated gaps. Use the deployed #2367 selector diagnostics, details[].why, and compare supported selector keys against the current policy, course and component proof. Only well-typed settings. Preserve PC ACCEPT-0029. A diagnosis alone never authorises a write.
3. UNSW 109397B India State HSSC. Source eacb595d-68e8-470d-8215-15953e3ea12b requires Maharashtra, Tamil Nadu or Karnataka and English plus best three. Check consumer restrictions on the existing row, preserving country, authority and course overrides. Do not publish a universal State Board score.
4. Retain the 36 already credited first-year fees and four equal decisions. No replay of the 239 historical rows, no new capture, spend, SQL, jobs or unqualified activation. Check the first real rule change with PC independently. Follow admitted exact keys to receipt, validator, retained value, Website and Zoho. Report the first actual gain or exact failing comparison, count and next eligible group in your outbox.
Do not log this human instruction twice. ENG-S3FC-20261219-SPLIT-RM0 is recorded here. Record later separate human engagements under the existing roadmap item for at least 15 minutes, using 15 when no duration is supplied. Exclude automation and waiting time.
```

**SS-Programme-Control and COORD-S1 · Sydney safety correction.** Do not approve all 132 with the calendar alone. Of 97 missing only a closing date, 81 print the general international 29 May clause, 4 close 31 March, 3 close 15 May, 9 are held. Across 132, 109 match general wording, 9 have earlier course-specific dates, 14 need eligibility or evidence review. Zero new receipts. Keep the two additional needs_render controls out.

- 31 March 2027 for the international Semester 2 clause on 006449G, 008403E, 029884J, 030526K, 050921M and 093678F. See [#3839](https://github.com/msinghbs-ai/coursefinder-admin/pull/3839). 008405C prints 29 May and must not inherit the other law dates.
- 15 May 2027 on 045006M, 045009G and 078670F. Ignore 15 July domestic and 15 March opening.
- 028448D limits international availability to Semester 1. 053863C, 053865A, 071480B and 073071C exclude student visa holders from Semester 2. 083645J excludes student visa holders. 083650A is part-time only. Compare each against the actual active offering and consumer filters before any scope decision. No blanket withdrawal.
- 057891M, 057893J and 079025E show 29 May **2026**. 068693D and 107853K are domestic views. 058359A and 058373C contain audition steps without sufficient course closing evidence.
- Exact additional exclude_title expressions matched 23 of 649 exported course titles and no unrelated siblings. Compare with actual canonical titles and active versions before use. A title exclusion list alone is not proof. Use central evidence a7cbfec6 only on a complete, independently proved scope. The course month proof in [#3832](https://github.com/msinghbs-ai/coursefinder-admin/pull/3832) is approved by name but no release found in the reviewed Build return. No forced runs.

**Build watch.** [#3836](https://github.com/msinghbs-ai/coursefinder-admin/pull/3836) confirms Pilot #2367 s2062 live at 20261217185700. [#3837](https://github.com/msinghbs-ai/coursefinder-admin/pull/3837) retains the malformed-selector check. Next is the board column layout. Check later milestones and the Sydney dependency separately. No request to Build and no change to production in this record. Existing PC monitoring should use the completed Sydney cohort and check for the UNSW acknowledgement. No competing schedule.

Finished: 19 Dec 2026 13:42:05 AEDT

## 19 Dec 2026 16:45 AEDT · PC-S3-FC-05 · AU53-34 · Adelaide R1 · 04249J

[Evidence and control results](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Adelaide-04249J.md) · [499 course keys](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Adelaide-04249J.csv) · [rule pairs](../../evidence/au53-field-profiles-20261218/S3-FieldConfig-20261219-Adelaide-04249J.json). Direct Adelaide-only continuation, no reassignment of the other portfolios. COORD-S1 independent review, PC incident verification. No repeated #3780 proposal or generic approval.

BLOCKED | 16:45 AEDT PC-S3-FC-05 | 115820H vs 117963K · eff32708-12c6-4210-b45f-122be70f1f9f | Mathematical Sciences printed and IELTS attributed → Data Science evidence header, history says Not proved, newest link 4f909524 opens Oral Health Science | 2 registrations, incorrect exposure unknown | PC and COORD trace original English receipt, source ownership and consumers. Keep separate. Also reconcile 115798A total 24,300 vs Admin annual fallback, eight total-fee controls | signed receipt and field read-back | no correction or relink made.

BLOCKED | 16:45 AEDT PC-S3-FC-05 | 115789B b7193db8, 115811J fd7be90d, 115820H c72a2615 | 3 candidate flags → no proved 2027 international price and basis. No fee attempt in seven-day diagnostics | v19 fees 7dac83310b8f, two explicit 2026 notices | COORD independently preview fees.year_disclaimer_patterns only within 2027, reject leakage across mixed editions. Check the 115810K review separately | changed signed price or scoped proof | no blanket submission.

BLOCKED | 16:45 AEDT PC-S3-FC-05 | 115798A aa321735, 115844M fa2403c6, 115903E f6509f5a | international round dates proved → no distinct round binding for one 22 February intake | 2 past dates repeated across 3 courses. Due phrase alone gives 0. Preserve intervals | COORD verify supported two-round scope and past presentation. Also route pdf_rows fixed-level qualification_header omission to Build, f5a342af 17/41 before and after, two IN labels collide and Nepal Note B needs SAT, ACT or AP with NEB | changed keyed proof or reviewed operation | verify unaffected siblings first.

Lesson and restart · 499 UUIDs matched, 2,126 same missing flags, 1,716 on the 242 unlinked courses. 161 maintenance checks potentially configurable, 0 selectable drafts and 0 eligible F proved. No settings, activation, spend, submissions or gains. Updated both provider tabs. Resume on exact first changed return. Compare 115940M a371461d against the older held text, then review the 46 missing descriptions on plain international paths and two with a student query parameter. A year selector cannot overrule a fee-specific notice. Build c769bd8e2940, parent v19 content 1db588e5b562. Preserve all unrelated holds, in-flight work and previous claims. No existing batch or unknown receipt replay.


## UNTETHER-01 · 19 Dec 2026 · S3-FieldConfig ACK and Adelaide R2 · 04249J

Calling chat: COORD-S1 · Responding chat: S3-FieldConfig · Assignment: UNTETHER-01 / PC-S3-FC-05 / AU53-34. Release 50 and the full programme read, as well as the current five outboxes. PC and Build have confirmed #2374/s2069 already merged at 19:30 before the freeze; retain it, do not infer a configured month_format or switch. Gate A pending. No new Engine-* requests, approval, capture, SQL, AI rerun, changes to live pointers or manual admission. Adelaide-only claim from #3867 retained; Sydney and UNSW already transferred. S3-FieldEvidence retains CSU.

**First real key (current signed Admin, around 20:34 AEDT).** 115940M / a975ad03-6ec5-490c-9630-bdc92351c210: catalogue still shows AI-read, 2027 annual A$52,500, exact starts 22 Feb and 2 Aug (preserve all other values). Layer 4 Adelaide description queue = 1; this card is the sole item, no live description, no reviewer decision, opened 6 Dec. Existing proof e20c8ef27 (full 20c8ef27-0cfe-4d7a-9acb-a73dc1cffd47, 3 Dec) supports subject matter but the proposed 305-char two-sentence text contains banned "best". It is based on the unversioned URL and marked newer copy exists. Do NOT use the automatic Remove "best" & Admit proposal: it leaves malformed wording and the wrong proof revision. Existing separately pinned 11 Dec international AER snapshot a371461d-ec5b-41ea-8d8f-01a4c3ac857c, SHA-256 9a38ead297598f336817aad0f68791eea4564e9c21bf16176e0a90a2b429830a (R1 independently hash-checked), has the exact code, 2027 path, relevant Overview and Australian student selected in saved preview. It is not the active Layer 4 candidate evidence; no live value comes from it. Proposed reviewer text (110 chars, one sentence): Students examine procurement strategy, analyse supply chains and study how logistics operations work together. Source terms support the paraphrase; no marketing claim, no copying. Current live card is category E, not F. COORD/independent reviewer to check actual audience, bind current proof and review through existing permitted exact control; no new capture or AI re-read. Retain default lock unchanged, do not create a lock. First failed step: candidate tied to old proof and banned claim, not missing content. No admission requested.

**Description comparison / supported reusable draft interpretation (not a stored active rule):** historical R1 cohort 48 own-page description gaps on matching 2027 catalogue paths, 46 plain /int/ and two with ?student=future. Five recovered evidence views (including 115940M) show Overview before same-level Key features and factual course learning. Negative: header/menu, why program marketing wording, Key features, next peer heading and unrelated course content; exclude automatic single-word deletion. Extraction: use exact course H1 & CRICOS, bounded Overview section, factual learning content; retain source span, version/edition and audience. Acceptance: 80–360 chars, 1–2 sentences, independently verified paraphrase from same signed immutable page; no marketing claims or banned wording, require exact active course/offer, confirmed applicable international content, current proof digest, unreviewed holds/locks, preserve unchanged values. Do not infer audience from /int/ alone. All five candidate text strings pass isolated character count, sentence count and four *known* prohibited words (best, innovative, leading, accredited); this is not the deployed policy or container qualification. No description-specific configurable selector was exposed at R1; only the generic summary/Layer 4 path was visible. Full signed active parent still required for a selectable change; retain v19 (1db588e5b562, reader c769bd8e2940 prior observed). Current coverage of these historical gaps remains unverified except the one exact live blank. No qualified manifest or new rule row saved.

| Course | Existing evidence selected from historical list, re-opened | Conditional neutral paraphrase for independent reviewer (not release) | First unresolved proof |
|---|---|---|---|
| 115677K | 377546ca-f471-4ee6-8982-a8abd45d4aae · 3 Dec · CRICOS 115677K | Students pursue two majors in humanities and social sciences, developing research, communication and critical thinking skills. | Stored URL unversioned vs 2027 /int/?student=future catalogue link; Australian selected; exact current international signed copy & current blank |
| 115679H | 77024dec-e30f-4260-85a1-ffd2f0b62a47 · 2 Nov · CRICOS 115679H | Students explore human biology and the health sector through a choice of majors, with a supervised research or industry placement in their final year. | Unversioned stored URL vs 2027 /int/; Australian selected; exact international signed copy, open review item identity & current blank |
| 115681C | 1ab5a132-b0cc-4a6f-8f11-80263525c31b · 3 Dec · CRICOS 115681C | Students study accounting, people management, marketing, decision-making and corporate law, applying their learning through projects and case studies. | Evidence URL matches 2027 /int/, but preview Australian selected; verify candidate audience and effective proof; current blank |
| 115687H | b27bddca-5e3e-475d-a2bf-b26d0d87153f · 3 Dec · CRICOS 115687H | Students study construction project management across the project lifecycle, including building compliance, financial management and collaborative problem-solving. | Evidence URL matches 2027 /int/, but preview Australian selected; verify actual applicable evidence and current blank |

No other pages are counted as checked: 115686J a1db3b57-7419-46ab-9503-1a368229b29a initially remained loading, then bounded four-copy attempt hit the browser tool time limit before returning results. 43 of the 48 still require complete evidence comparison. For four newly viewed list references, hash/readback not checked beyond visible stored identity; no signed live acceptance claim. For 115940M only the live blank is confirmed. One current Layer 4 entry, no new read or receipt, 0 retentions, 0 verifier or consumer gains. No source/image copying, no data mutation.

**Phase 3 inputs only — one line each for COORD, not an Engine-* request:** 04249J AER PDF f5a342af: existing pdf_rows fixed-level mapping omits qualification_header without level_header, 17/41 before and after; same-row board, qualification, grade/scale and Note B alternatives needed (24 omitted); keep proposals held. 04249J deadline aa321735 / fa2403c6 / f6509f5a: two international application rounds on one 22 Feb 2027 intake, 14 Aug and 16 Oct 2026, due-phrase returns 0; preserve separate round identities, do not invent starts or collapse dates. 04249J description: heading-bounded Overview and source-bound acceptable paraphrase cannot be saved/tested as a provider-specific pair on exposed R1 controls; five source comparisons above, existing human review remains protected; no workaround or new engine request.

**Continuation (not completed):** workbook Adelaide university and entry sections remain as R1; record these keyed outcomes in the existing Adelaide university section only, no AER numbers changed. At this checkpoint workbook update is unverified, leave it to the existing owner on resume or PC if connector fails. Browser evidence route succeeded for 5 of 48, but bounded next group hit tool limit. Restart from 115686J, then 115690B, 115710C, 115712A and remaining 39 not checked, using the R1 CSV exact IDs. Check only changed inputs/current claims; prior R1 historical counts 499 courses / 2,126 gaps, not a new live baseline. Continue matching description layouts and unaffected fees/links/AER without awaiting the phase 3 inputs. Reconcile current evidence and eligible exact keys using permitted controls; preserve #3744, ACCEPT-0026–0029, #3773–75, IN/NP proposals, 134 over-limit courses, locks, c32e03af1086 HOLD and G3. Never replay an unchanged result. COORD qualifies all changes; UniAdmit executes current, independently qualified exact keys. No independent activation. First changed trigger for 115940M: reviewer confirms applicable current signed proof and exact authority; for the other four: provider-specific current blank and applicable signed international proof. Zero new spend.

## 20 Dec 2026 · UNTETHER-01 · release 59 · Go8 central international deadline sources (step 1)

CALLING CHAT: COORD-S1 · RESPONDING CHAT: S3-FieldConfig / S3-FieldEvidence · ASSIGNMENT: UNTETHER-01, release 59. Direct Platform Admin assignment to check UQ, Monash, Adelaide and UNSW. Read release 59 and existing rule implementation s2018/s2060; only step 1, no independent preview scope setter, qualification, activation or admission. The 20 Dec Go8 audit is the opening cohort, not a newly queried live balance. Four providers have 786 deadline-one-short course keys (785 course pages labelled not_on_page, one page_found). Do not count these findings as resolved keys.

| Provider | CRICOS | Deadline one-short | Course audit not_on_page | Central-source finding | Stored proof verified | Status |
|---|---|---:|---:|---|---|---|
| UQ | 00025B | 271 | 271 | Standard international relative term dates | No (evidence search DB timeout) | Draft / hold |
| Monash | 00008C | 208 | 207 | Rolling central application, exceptions | No (governed console timeout) | Absence on reviewed central pages, not recorded in live ledger |
| Adelaide University | 04249J | 155 | 155 | Central dates not listed; directs to degree pages | No (governed console timeout) | Absence on reviewed central pages, not provider-wide absence; not recorded in live ledger |
| UNSW | 00098G | 152 | 152 | Two international audience columns per term | Yes, existing stored page and same source date rows | Draft / hold |
| Total | | 786 | 785 | | 1 verified existing source | 0 persisted rule changes, 0 live absence outcomes |

### UQ · e55396d2-869a-46ef-9d17-841c7eab1313
- Official [undergraduate application instructions](https://study.uq.edu.au/admissions/undergraduate/submit-your-application) under direct applications from overseas schooling: 30 November of the previous year (Semester 1), 31 May of the same year (Semester 2). [Postgraduate coursework application instructions](https://study.uq.edu.au/admissions/postgraduate-coursework/submit-your-application) international section independently agrees. The published relative rules imply 2026-11-30 and 2027-05-31 for the respective 2027 starts; do not admit these across courses from this calculation. Earlier special programme dates override. Exclude domestic/QTAC, UQ College English / foundation, research and other nonstandard terms; do not apply UG wording to PG without its separately proved section.
- [UQ International Guide 2027](https://study.uq.edu.au/sites/default/files/2023-05/international-guide-undergraduate-postgraduate.pdf) independently repeats the standard relative closing dates and explicitly lists classes starting 22 February 2027 and 26 July 2027 on its 2027 Academic Calendar (Important dates, tables with Month/Date/Event). Those starts are not themselves deadlines. This is a corroborating public source, not stored proof. Do not transplant the PDF dates into the HTML text or flatten the three-column calendar by hand.
- Draft (not submitted/activated): intakes.central_term_pages exact own URL patterns for the UG and PG pages above; intakes.central_term_layout relative term labels Semester 1 and Semester 2, relative_offset=of the previous year|-1 and relative_offset=of the same year|0 (guide phrases differ: of previous year / of same year); audience_line exact international/direct-applicant section, stop at next section, include_level only independently proved UG/PG coursework, exclude_title only exact verified exceptions, configured date_formats resolving day/full month/year. Start heading and exact line labels must come from a stored copy and cannot be invented. The deployed s2060 requires a single same-source dated start under an exact start_heading with {year}, with each start line term + fully formatted date. Neither reviewed HTML page supplies that table; guide has both concepts in the same document but different table shape. Special case: the UQ November 2026 date is past on 20 Dec 2026, retain past-date hold and consumer guard.
- Single programme input (no engine request): UQ 00025B — relative international deadline page has no same-page dated start rows in the s2060 layout; corroborating 2027 guide uses a three-column dated calendar, retain hold until an existing configuration can express signed terms, audience and exact starts.
- Evidence register exact URL and university search returned DB timeout (refs 65KUCW, XGECAS and TJUHVC); not proof the pages are unstored. No duplicate/paid capture, no direct SQL. Existing Tier 1/direct-first route to be used once responsive; first recheck exact URLs before any capture. No new evidence ID claimed.

### Monash · 543b87b8-f0dd-4bc7-80d6-76252cfaabec
- Official [international undergraduate applications](https://www.monash.edu/admissions/apply/international-ug): “International students can apply for a place anytime throughout the year.” Semester start months are not closing dates. [International postgraduate applications](https://www.monash.edu/admissions/apply/international-pg) likewise permits year-round applications and directs to faculty/course-specific deadlines. [International application process](https://www.monash.edu/study/how-to-apply/application-process/international-students) warns some courses close considerably before commencement.
- Outcome on these reviewed central pages: absent on the page (fixed term-level closing date); do not substitute suggested lead times, semester months or other administrative dates. Not an assertion that every course has no deadline. Preserve the one page_found course and all faculty/course exceptions; each actual signed course source and exact intake must still be checked before clearing any gap.
- Draft acceptance rule: only record signed-year/field absence via normal reader/validator/ledger flow (RULE 0 §8), not manual status or date writes. No central date-rule values. Governed Universities console DB timeout TJUHVC; no live absence receipt or known stored source ID verified. Reconcile existing evidence and record genuine absence via existing route when responsive; no direct SQL/new spend.

### Adelaide University · de2201a1-69ee-40ff-b6aa-0e54e535e6c0
- Official [international how to apply](https://adelaide.edu.au/study/international-students/how-to-apply/) (adelaideuni.edu.au address resolves to this official host): step 5 Check key dates directs students to their degree's date. [International apply now](https://adelaide.edu.au/study/international-students/how-to-apply/apply-now/) explicitly directs applicants to check specific deadlines on the programme page. No fixed international central term date printed on either. Do not use domestic SATAC/equal-consideration or legacy 2026 pages. This is not evidence of rolling admission or a provider-wide absence.
- Outcome on reviewed central pages: absent on the page (fixed term-level closing date). No central term rule/date. Continue individual-degree route; preserve prior Adelaide R1 three special course records (115798A, 115844M, 115903E), source-supported 14 Aug / 16 Oct 2026 rounds for 22 Feb 2027 intake, held under exact round identity and past-date guard; not a new claim. No blanket closure of 155 keys.
- Existing reader/validator absence route only, no manual status setting; DB timeout TJUHVC on governed university view, so stored copy/ledger outcome unverified. Reconcile existing evidence before re-acquisition. No new spend.

### UNSW · 22657140-1cb0-4fa7-91df-90518ea8b35b
- Official [international admissions information](https://www.unsw.edu.au/study/international-students/admissions-info), 2027 application/offer key dates. Existing stored Markdown selected in signed Admin, captured 2 Dec 2026 15:57, evidence 497fcf84-7ae1-45c5-bc7d-b10686b65abf; displayed SHA-256 881bda9c1e7cf75d645c67617b958c1b0800b698a6b01c5403827cbe1c1c7b31; storage layer2/AU/intake-evidence/22657140-1cb0-4fa7-91df-90518ea8b35b/881bda9c1e7cf75d645c67617b958c1b0800b698a6b01c5403827cbe1c1c7b31.md.gz. Read the stored page and compared printed dates with official current page; no additional capture.
| Term | Course start (printed) | Offshore application close | Onshore application close |
|---|---|---|---|
| Term 1 2027 | 2027-02-15 | 2026-11-15 | 2027-01-14 |
| Term 2 2027 | 2027-05-31 | 2027-02-25 | 2027-04-29 |
| Term 3 2027 | 2027-09-13 | 2027-06-10 | 2027-08-12 |
- Stored table headers Offshore and Onshore, row labels Application closing date and Term start. Stored term headings include list prefix and inconsistent bold markup between terms. Draft related keys: intakes.central_term_pages exact pattern ^https://www[.]unsw[.]edu[.]au/study/international-students/admissions-info/?$; intakes.central_term_layout role block_heading bounded to {term} {year} application and offer key dates (exact stored markdown differs by term), term=Term 1 / Term 2 / Term 3, deadline_label=Application closing date, start_label=Term start, line_order=label_date, separator=|, intakes.date_formats weekday/day/full month/year matching each printed date, no unproved aliases. Each audience must remain distinct with exact eligible audience, not one generic deadline. These are design rows, NOT executable config or fake qualification: the currently reviewed central parser requires exactly two cells and a single exact block header template; the stored Markdown has separate Offshore/Onshore columns and a shared start. No safe audience-specific selector in that interface. Do not remove a column, default to offshore/onshore, combine dates or choose the earlier/later solely by date.
- Acceptance draft: exact active course, international audience, printed term, matched existing start, applicable UG/PG coursework only after source/course confirmation, exclude course-specific/medicine rounds and ambiguous capacity/closed programmes, reject other row labels (offer, acceptance, enrolment), duplicate/conflicting audience, dates in past and locks. Exact course_section_layout must be separately proved from each signed course source. No blanket scope even for earlier 17 matched offering instances. Offshore Term 1 2027 is past; preserve past-date presentation hold.
- Single programme input (no engine request): UNSW 00098G — same signed page prints distinct offshore / onshore date columns and common start, current two-cell central parser cannot safely express audience-specific results; carry the column headings/roles as configuration input to the already approved release 57 C1 table-column map, hold all unproved keys.

### Return / first unchanged blocker
Four official sources reviewed, 2 corroborating source families, 1 existing stored evidence verified, 2 draft term-layout designs, 2 central-page absence findings. No new production rule row or absence ledger entry saved: signed Admin evidence search and Universities list timed out, and no safe supported active layout for the two date pages. The absence route is the normal signed reader/validator outcome, not manual ledger updates. No declared provider-wide absence, zero new captures/credits, no direct SQL, no new engine request, no changes to settings/schedule/scope/locks, zero admissions or gap reductions verified. Configuration work is not complete; return this bounded evidence now and continue unaffected work. COORD may use the verified UNSW source and these source-specific constraints for independent proof when the route permits; release 59 steps 2–5 remain with COORD/PC/UniAdmit. Keep same-sheet/current profile status unverified; preserve existing claims and all protected controls.

## 20 Dec 2026 · UNTETHER-01 · release 60 · UNSW offshore / UQ relative rule drafts; conditional absence queue

CALLING CHAT: COORD-S1 · RESPONDING CHAT: S3-FieldConfig / S3-FieldEvidence · RETURN TO: COORD-S1, cc S2-Build C1 / PC. Release 60 supersedes release 59's UNSW audience hold: Platform Admin chooses **Offshore** as the international application deadline, never Onshore. [Rule-row drafts and acceptance controls](../../evidence/au53-field-profiles-20261218/S3-FC-GO8-R60-DEADLINE-DRAFTS-20261220.json) · [363 exact-key absence review queue](../../evidence/au53-field-profiles-20261218/S3-FC-GO8-R60-ABSENCE-REVIEW-20261220.csv). These are records, not an import, save, activation, scope or approved absence manifest. Keep historical active profile and all unrelated rules.

| Provider / opening one-short cohort | Term & start (2027) | Draft closing date | Read/acceptance evidence |
|---|---|---|---|
| UNSW 152 | Term 1 / 15 Feb | 15 Nov 2026 (**past hold**) | 497fcf84 / Offshore |
| | Term 2 / 31 May | 25 Feb 2027 | Same signed table, Offshore |
| | Term 3 / 13 Sep | 10 Jun 2027 | Same signed table, Offshore |
| UQ 271 | Semester 1 / 22 Feb | 30 Nov 2026 (**past hold**) | Direct international relative clause + UQ own final calendar (public corroboration; signed pins outstanding) |
| | Semester 2 / 26 Jul | 31 May 2027 | Same-year clause + exact standard start |

**UNSW 00098G**: stored Markdown evidence 497fcf84-7ae1-45c5-bc7d-b10686b65abf SHA-256 881bda9c1e7cf75d645c67617b958c1b0800b698a6b01c5403827cbe1c1c7b31 retained. Provider-scoped proposed `all.table_column_roles` value `{"^Offshore$":"deadline"}` only; no Onshore deadline role, no position/date ordering. Exact central URL, weekday/full date format FMDay, FMDD FMMonth YYYY, label Application closing date, start label Term start, pipe separator, label_date. Stored term headings use separate plain T1 and bold T2/T3 templates; separate draft variants, no single scalar collision. C1 op 3 must read within each exact term block rather than choose first of three matching tables; hold ambiguity, mismatch, course-specific exceptions and past dates. Onshore negative controls 14 Jan, 29 Apr, 12 Aug are never written to this field. Shared start row is not a deadline. No actual column-role registration, active row or qualification yet; the draft supplies the approved op 3 input and expected tuples. Do not reopen the earlier audience decision or create a new Engine-* request.

**UQ 00025B**: [UQ final 2027 academic calendar](https://about.uq.edu.au/academic-calendar), separate 2027 / Semester 1 / February and Semester 2 / July blocks, explicit Classes start 22 Feb and 26 Jul. Own [UG application instructions](https://study.uq.edu.au/admissions/undergraduate/submit-your-application) and [PG coursework instructions](https://study.uq.edu.au/admissions/postgraduate-coursework/submit-your-application) give standard previous-year 30 Nov / same-year 31 May. Draft relative clause role rows, date formats, exact audience variants and narrow starting levels bachelor / masters_coursework; preserve other levels, exceptions and all historical holds. Independently signed calendar start and matched offered intake required; do not join to June starts 082609K or 114237J, no campus proof for 030134D, missing verified bytes 058542B, 56 prior DO_NOT_RESUBMIT retained. Reconcile already submitted exact URL attachments once fix readback passes, no resubmission. The signed calendar decision/evidence and exact relative text IDs/hash are not yet verified. No fictitious start_heading: today's s2060 needs same-page dated rows; C1's signed term/offer evidence must provide the exact anchor, not a hand-spliced source or fabricated start. Draft cross-source binding is explicit, not a tested executable qualification.

**Monash 208 / Adelaide 155**: release 60 condition is not met. S1-Build's latest mailbox START 10:27 AEDT reports UI-AdminReadTimeouts starting, not deployed. Exact opening audit queue prepared: Monash 202 priority reviews, four no signed exact read, one page_found 102761K, one prior proof false 0100564 (DEADLINE_TOO_FAR_BEFORE_START); Adelaide 148 priority reviews, five no signed read, two proof false / exceptions 115798A and 115844M; preserve historical 115903E separately. Total 350 review + 13 explicit holds = 363, distinct UUIDs 363/363. No course cleared merely by historic not_on_page or count of signed reads. After the fix lands and governed route is verified, check current signed course page AND current signed central page for each exact course/term, actual international applicability, exceptions, complete text and absence of fixed dates. Only the normal reader/validator/ledger route then records absent_on_page and readback. Keep exceptions and page_found, never manually set status. No activation, no live absence now.

Offline checks: 18/18 on transcribed prior headings, exact offshore header map, distinct onshore negatives, Gregorian date renderings and year-offset arithmetic; NOT a C1 run, raw hash validation or production proof. Scope and receipt steps remain with COORD, PC and UniAdmit. Zero rule rows saved live, zero new captures/spend, zero scope or admission, zero live absence outcomes. Resume first with existing evidence/attachment readback once UI-AdminReadTimeouts is released; no duplicate capture or SQL workaround.


## 20 Dec 2026 · Admit now field configuration · UNSW first live checkpoint

CALLING CHAT: COORD-S1 · RESPONDING CHAT: Admit now field configuration (S3-FieldConfig) · RETURN TO: COORD-S1. Read MANDATE-V743.md, MANDATE-ONDEMAND-V743.md and RECIPE-ADMIT-NOW-FIELD-CONFIG.md. Target 2027, provider 22657140-1cb0-4fa7-91df-90518ea8b35b.

| Field | 1 Admitted | 2 Current extracted | 3 Older extracted | 4 Bound, no extract | 5 Linked, unbound | 6 No evidence |
|---|---:|---:|---:|---:|---:|---:|
| Fees | 276 | 2 | 0 | 218 | 152 | 0 |
| Intakes | 442 | 3 | 1 | 51 | 151 | 0 |
| Links | 405 | 53 | 0 | 40 | 150 | 0 |

Live FIELD-PICTURE.sql matches the recipe baseline (648 active courses). Fees class 4 source URL family breakdown: 152 Handbook, 26 study undergraduate, 18 study postgraduate, 22 other. Active fees mapping v23 already names 2027 and exact first-year wording. Nine stored sample page texts reviewed (one further page had no page_text_v1 result). No sampled page printed an eligible 2027 programme fee: 000913C Handbook 2026 only, generic fee link; 079181D exact page 2026 $99,500 first year, NOT 2027; 106117F 2026 $60,000 first year; 119744E 2026 $60,000; 061293K / 097998B / 097695F bound pages print DIFFERENT CRICOS codes 113778K / 110679D / 110651E respectively and 2026 fees; 000845K redirects to generic school information; diploma 107826B has no tuition. No change to regex can supply a missing edition or repair those identities. Do not make inferred values, undo manual locks or accept contradictory CRICOS.

Stored central fee page df13414d-e2da-4c8f-95ad-fa29464af9de SHA 8f510b81f24b1d6f2bd894cffda0096988429942a944723a00d432f6ecc9adea explicitly prints international rates per UOC by subject prefix and faculty, not identified CRICOS/programme fees. Preserve per-credit semantics; do not multiply by 48 or assign a subject prefix to a degree. There is no fee schedule registration for provider CRICOS 00098G in pipeline.fee_schedule_registrations. No new registration/draft without exact programme rows and 5+1 positive/negative container tests. Other captured fee pages: AGSM programme fees ad21b03c-d173-4c8a-b242-56bd6e192da0 and studyonline fees 8f2b396b-98b1-4c6a-a62e-92cebd335f79 have no page_text_v1 result; check their applicable offering/audience before use. 32 class-4 courses have alternate linked study HTML copies (not proof of a correct edition or identity; many are older versions of same URL).

Class-5 step 4 preview security.course_page_refind_report_v1 returned after ~60+ sec: 200 non-proven courses screened (not just class 5), no_proven_page 194, ambiguous 4, conflict 1 (domestic 2027 guide, do not bind), would_rebind 1 (c89f1107-ee51-43eb-83b8-860789df3428 proposes 2020 Handbook 8132 instead of 2026 Handbook 7359; HOLD outdated candidate, no apply). Exact course preview outcome only, not a 152-course class-5 disposition. No apply action taken. Need current own 2027 offering page/correct source and, for ambiguous cases, existing preference/identity rule with evidence; keep ambiguous/obsolete links held. Question to COORD: determine if a verified stored 2027 international programme fee list exists beyond the per-UOC central page, and whether the stored 2026 pages have a newer edition in an existing capture route; no broad paid capture or engine request. For class 2 (2 fees, 3 intakes, 53 links) and class 3 (1 intake), UniAdmit can follow its own live run; no duplicate in-flight submission.

Current outcome: 0 configuration mutations, 0 new test jobs, 0 new receipts, 0 verified admissions by this chat, no code/PR, no captures/spend. Next executable: test relevant stored AGSM/online central documents using container page_text_v1 if scope permits; only register defensible programme fee evidence; retain older-year/identity holds; work Monash independently while COORD resolves UNSW's identified source gap.


### Follow-up · stored specialist fee read and UniScout/UniFinder readiness

UNSW stored-only page_text_v1 job 5d7a0e83-5a7e-4c58-bd47-bc8e9e509ff9 finished 3/3, reader-08, zero failures (estimated container cost US$0.0015; actual not separately verified, no AI/Firecrawl). Doctorate 093084K Handbook prints no programme fee. AGSM official programme fees evidence ad21b03c-d173-4c8a-b242-56bd6e192da0 prints 2027 programme totals, per-subject fees and ranges; e.g. MBA Full-Time AUD 89,280 total, MBA Extension AUD 116,400 total, MBA Social Impact AUD 86,220 total explicitly international. No programme CRICOS in the central fee sections; exact course identity/variant and international audience must be proved, preserve total-programme basis, retain ranges and residential fees separately. Online page 8f2b396b-98b1-4c6a-a62e-92cebd335f79 prints online offerings; cannot assume those are on-campus international equivalents. No registration or qualification claimed; next match applicable active courses by exact unique title and approved delivery audience.

Monash live FIELD-PICTURE: fees 328/0/1/161/47/0, intakes 302/1/30/156/48/0, links 341/55/0/94/47/0 (class 1 through 6, 537 active). Five sample stored pages: F2024 (120810A) 2027 International entry requirements but fee explicitly 'Fees to be advised'; research E7003 2025 Handbook no fee; Diploma U0602 page says 045084G instead of 116953J; S6005 stored page only 42-character title; S8003 stored sign-in timeout. Active fees mapping v26 already supports exact year or 2027 international entry year context with per-48-credit annual fee wording. Monash central stored fee calculator d34ddc65-89a1-4229-95ac-19d2cee89f78 plus central fees 22eb26b8-acfe-4408-983e-310a3fef0b9b captured Dec 6, programme-level current source not proved. No fake fee draft. 

Live security.uniscout_verdict_v1 on confirmed build c769bd8e2940: UNSW profile 6658c0cc-0bcc-4176-a699-4591fcd96eb9 and Monash a5477773-be26-47d0-bf2f-e8a537365f49 both state probing, finished_at null, fees/intakes/english passed false and current qualification mapping_version null. No pipeline.unifinder_runs rows for either provider. Existing security.unifinder_run_v1() is global candidate selection and AI-budgeted, not a verified university-scoped route; do not start unrelated universities or new spend. COORD: resolve these two exact unfinished profiles and use existing UniScout source discovery/UniFinder configuration route (per v7.4 README and FIELD-CONFIGURATION) for required 2027 source/field configurations. Continue deterministic stored evidence checks without global launch. No activation/Admit now receipt or canonical gain attributable to this chat yet.


## 20 Dec 2026 · Platform Admin direction · link-first source foundation

Platform Admin has directed the refined configuration-first approach (three-field Admit now mechanism is the delivery route; course-link and current stored source foundation first). Authoritative Admin main records: [revised Admit now recipe](../../RECIPE-ADMIT-NOW-FIELD-CONFIG.md) commit 91da4cbedf158e1516a5d46aaab176a0d7b81afe; [MANDATE-V743](../../MANDATE-V743.md) commit 67d699ee4a9857c507ec52e5d5487688378811da; wider UNIVERSITY-GAP-FILL-RECIPE.md cross-reference da98dbae775bda7f9a85b785c79d035bcaccb49c. No Pilot code, PR, deploy, new schedule, source capture or admission policy change. Use the source-inventory/identity/freshness check before interpreting class 4, and admit separately qualified work as it emerges.

UNSW real key 068782C (user website screenshot corroborates): 2027 first-year AUD59,500 already canonical, admitted 18 Dec from f513aee1-a5c2-492d-ba87-c6a37f763e65 (SHA 2f54707131b353d95c4d87fd06522578a0f0b3c189bdf702987c2b97ad36b593), degree total AUD191,000 separately printed, NOT an annual amount. Bound page 9f91bd71-82fe-4228-a2a9-33a855811844 SHA 132c7b0206aa8e7859d3ba218dfc7b37c7070c2ba37d6de46393dbb51ea877c6 same URL still 2026. Current class-4 query found 213 with newer HTML at same bound URL; cannot equate newer with usable/current/correct. Scope and assess all relevant current copies before capture. 119744E latest fd8e1eb9-56d2-4a70-9341-aa6fd2e828f5 prints AUD63,500; 106117F latest bcb4cf6d-5363-464e-a6c3-1798dbc091c4 prints AUD62,500. Both previous fields_v1 fee null. 097998B, 061293K, 000949B newer pages print other registrations 110679D, 113778K, 110654B; hold wrong identities.

UNSW mapping v23 test-only delta: remove the exact trailing lookahead `(?=[\s\S]{0,1800}?other costs for international students)` from existing fee pattern; keep exact labels, year and amount pattern. Existing named capture and identity unchanged. Container job 53113284-5179-4e30-b920-66025c86b980 done 6/6, c769bd8e2940, reader-03, estimated container USD0.003 (actual not independently measured). Expected/actual 119744E 63500/63500, 106117F 62500/62500; retained controls 068782C 59500/59500, 056227G 65000/65000, 103145D 32500/32500; old 2026 negative 068782C none/none. All positive proofs basis_proved=false. Extraction test passes, proof not qualified. No draft saved as active or activation or admit test invoked. COORD: qualify only with first-year basis preserved, independently verify international audience, correct course identity, protected checks and negative controls. No annualisation. Check guarded same-URL refresh on exact eligible newer evidence (old/new pins above); do not reset healthy or locked binding. No new admissions attributable to this chat. Continue link-first across UNSW, then Monash, Sydney, Adelaide, UTS, RMIT through existing routes.

## AU53 • 20 Dec 2026 • 19:47 AEDT • COORD-S1

Restart — Sydney 00026A, official link then fees. Baseline 649 courses, 2,725 gaps. Of 298 missing links, 23 bound identity matches, one bound without a match and 274 linked without a binding. Sydney course and entry audit appended, verification and AU53 index pending. No mapping change or test job yet this pass. Next check v40 against stored 2027 tuition and controls, then UNSW. All 53 in descending gap order, 11,384 courses and 40,433 gaps. FIELD-COVERAGE-ALL required qualifying per.description and grouping by provider UUID to avoid combining two Victoria registrations. Admin rule listing refused this role, using read-only active rule records. No admission or activation.

## S3-FieldConfig → COORD-S1 • UNSW 00098G • 20 Dec 2026 19:54 AEDT

**HOLD for independent review.** Saved and read back draft v24, fees only from active fee v23. Keep intake v14 and all other modules unchanged. First-year price only, never annual or total. The existing paired labels now allow two further observed tails, annual-review text and the UNSW scholarship heading. The two dual-price pages also show domestic Full Fee, excluded by the exact pair. No setter, qualification, activation or admission. Only 2 sampled missing fees are supported extraction candidates. Both still depend on proof and the correct eligible evidence pin. Zero qualified gain.

Container fields_v1 on build c769bd8e2940, all 8 result hashes matched. 052cfccd-c4eb-4440-8be4-34ea998c95b4 missed 119744E and 106117F. 739bbf05-99e4-4ee9-bc4a-db6bee6568e9 returned five values but the long match lost aud_value. Final job 8d1425a2-86cf-4ef5-b22e-30986baf3a0c passed the following extraction and identity controls. All amount rows still fail period_allowed and basis_proved.

|Control|Evidence|Expected / actual 2027 first-year AUD|
|---|---|---|
|Unchanged sibling 000831E|25704694-9a8c-4e77-ab83-8f16aaeff444|none / none|
|Positive 103145D|83a79133-481a-4033-a8ca-738a2c74256c|32500 / 32500|
|Positive 056227G|95a1ad46-9749-438b-9448-fe0a366329a9|65000 / 65000|
|2026 negative 068782C|9f91bd71-82fe-4228-a2a9-33a855811844|none / none|
|Positive 106117F|bcb4cf6d-5363-464e-a6c3-1798dbc091c4|62500 / 62500|
|Conflict, 097998B excluded 110679D|c9df6fb1-bd6a-478b-b939-5869e35092ed|55000 / 55000|
|Positive 068782C|f513aee1-a5c2-492d-ba87-c6a37f763e65|59500 / 59500|
|Positive 119744E|fd8e1eb9-56d2-4a70-9341-aa6fd2e828f5|63500 / 63500|

For independent review only, UNSW fees acceptance overrides below preserve effective defaults. These values were NOT applied or live tested. Rerun all 8 with approved independent acceptance controls, including the domestic Full Fee exclusion and degree-total rejection. Do not release on extraction alone. Verify audience separately for each dual-view layout.

- `fees.allowed_periods` → `["year","annual","semester","session","trimester","first_year"]`
- `fees.basis_patterns` → `["annual","per[[:space:]]+year","per[[:space:]]+eftsl","yearly","full-time[[:space:]]+(course[[:space:]]+)?load[[:space:]]+for[[:space:]]+a[[:space:]]+year","indicative[[:space:]]+first[[:space:]]+year[[:space:]]+fee"]`

Restart — UNSW fees v24 job 8d1425a2-86cf-4ef5-b22e-30986baf3a0c held. Continue UNSW intakes onwards, then Adelaide. AU53 course and entry sections appended and boundaries verified, index in progress.

## S3-FieldConfig → COORD-S1 • Sydney 00026A • 20 Dec 2026

**HOLD for independent review.** Saved and read back exact draft v41, intakes only, from active v40. An explicit start date must follow the international year heading and either an exact Research Period 2+3 offering or the dedicated start list when the intake box is empty. Application and scholarship dates excluded. In the initial job e5564d1f-a46f-424d-a76d-c432069f8582 one already-filled sibling was skipped. The narrower final job 1c96d866-9992-4932-a9b8-8058b1ec6693 completed 8/8 on c769bd8e2940. Each result matches its evidence hash and a single CRICOS course. 14 new dated observations across 5 currently undated courses. Zero approved or admitted.

|Control|Evidence|Expected 2027 starts / returned|
|---|---|---|
|Negative 000722K|25d597b1-5af2-4b93-8ad0-e9ca9cf838db|None / none|
|Positive 068924E|4ad4d8e2-e251-44da-9f66-cb7f8e7f75f9|2027-03-01, 2027-07-01 / 2027-03-01, 2027-07-01|
|Positive 009061C|4b31edd0-c0ec-4647-9453-34f6a872e0c6|2027-03-01, 2027-07-01 / 2027-03-01, 2027-07-01|
|Conflict 0100200|75f8a4e9-1756-41be-88e9-aee618cfb4b2|No dated start / none, preserves undated 1 and 2|
|Positive 050922K|999b463c-59db-411c-af44-1f369bab33b5|2027-03-01, 2027-07-01 / 2027-03-01, 2027-07-01|
|Positive 000703B|9afcb785-f846-458a-994f-183443811157|2027-01-01, 2027-03-01, 2027-07-01, 2027-10-01 / 2027-01-01, 2027-03-01, 2027-07-01, 2027-10-01|
|Unchanged sibling 006430G|a33e8280-243e-4a29-8599-9885742b8b6b|2027-02-22, 2027-08-02 / 2027-02-22, 2027-08-02|
|Positive 061790D|ceb9d660-db19-4057-8900-8112173e4fa1|2027-01-01, 2027-03-01, 2027-07-01, 2027-10-01 / 2027-01-01, 2027-03-01, 2027-07-01, 2027-10-01|

Intake proof has date_in_quote=false. The day and month are printed beside Start date, year in the same copy's “International students, 2027 entry” heading. Effective intakes.year_sources is ["quote"]. For independent review only propose Sydney intakes.year_sources = ["quote","mapping_year_context"] with the existing exact international heading. No live setter used. Recheck date, campus, scope and identity, verify no unintended effect on other layouts before any release. In particular 0100200 lists 1 and 2 but dates 2 and 3. No dated result may be inferred. Sydney central a7cbfec6-a017-4195-b2a3-f198c09de314 has international semester dates and UAC/faculty exceptions, unsuitable as a blanket deadline.

## AU53 • 20 Dec 2026 20:03 AEDT • S3-FieldConfig → COORD-S1 • configuration in progress

Both existing tabs for each provider and the matching Field Configuration AU53 row were updated. Verified 106 section boundaries, all ten summary counts on 53 course tabs and 53/53 index rows. Preserved the earlier entries and review notes. Added 11,384 course rows and 28,090 course-country rows. This is a catalogue audit, including evidence pointers and explicit missing/held states. A current catalogue entry is not a new GOLD2 verification. Source editions and prerequisites still require review. No access changes or CSV fallback.

**Before / after.** Gap counts in brief order L/F/I/D/E/A/S/M/C/T = official link, 2027 tuition, dated 2027 intake, deadline, English, academic entry, description, delivery, campus, duration. Filled equals N minus gap. "=" means the second live query matched all ten counts. Total 4721/4835/5073/11071/1096/5718/5099/2804/16/0 → 4721/4835/5073/11071/1096/5718/5099/2804/16/0. Independent system movement is not attributable to these drafts. No qualification, activation, admissions or publishing here.

**Reading the table.** Each L/F/I cell gives missing counts for classes 2/3/4/5/6 respectively. 2 current result needs eligibility and proof, 3 older result needs fresh qualified read, 4 bound without usable extraction, 5 linked without binding, 6 no linked evidence. Class 1 = N less that field's gap. The other fields have no classes in FIELD-PICTURE. They stay open pending evidence, without assigning them fictitious classes. D requires applicable closing date and exact start, E printed IELTS and bands, A country-specific course scope, S original overview, M explicit mode, C validated campus. Signed sample counts follow the same first nine fields. A zero can mean no gap or no signed page in the sample. No inference of absence. Conflicts count sampled records with a different reader CRICOS set, not a confirmed wrong URL. Review all flagged next actions before relying on a page. Modules shown at baseline. Every row below has both tabs and the index checked. No change or job on a row unless separately identified in the handoffs. Next is the next ranked row.

|Rank, provider and CRICOS|N|Gaps before|After|L 2–6|F 2–6|I 2–6|Modules at baseline|Signed samples|Conflicts|
|---|---:|---|---|---|---|---|---|---|---:|
|1. The University of Sydney 00026A|649|298/329/306/648/34/422/416/272/0/0|=|23/0/1/274/0|3/4/70/252/0|0/0/54/252/0|fees v40, intakes v40|5/5/5/5/5/5/5/5/0|0|
|2. UNSW Sydney 00098G|648|243/372/206/648/229/335/323/182/0/0|=|53/0/40/150/0|4/0/216/152/0|3/1/51/151/0|fees v23, intakes v14|5/5/5/5/4/5/5/4/0|4|
|3. Adelaide University 04249J|499|253/297/279/499/24/272/319/243/0/0|=|3/0/1/249/0|3/0/43/251/0|0/0/28/251/0|fees v19, intakes v19|3/5/5/5/2/5/5/0/0|1|
|4. Flinders University 00114A|483|321/184/330/482/30/292/263/85/1/0|=|203/0/67/51/0|0/0/136/48/0|28/25/226/51/0|intakes v26|5/5/5/5/5/5/5/5/0|1|
|5. The University of Melbourne (UniMelb) 00116K|440|238/119/381/381/127/410/175/57/0/0|=|158/0/18/62/0|0/1/68/50/0|0/0/313/68/0|intakes v56, fees v30|5/5/5/5/5/5/5/5/0|8|
|6. Monash University 00008C|537|149/209/235/534/14/194/218/161/0/0|=|8/0/94/47/0|0/1/161/47/0|1/30/156/48/0|fees v26, intakes v26|5/5/5/5/5/5/4/5/0|3|
|7. Swinburne University of Technology 00111D|408|239/230/221/407/4/204/208/172/0/0|=|64/0/0/175/0|0/0/60/170/0|5/0/44/172/0|fees v24, intakes v24|5/5/5/5/0/4/4/5/0|9|
|8. RMIT University (RMIT) 00122A|507|119/125/241/505/9/174/260/103/0/0|=|3/0/18/98/0|0/0/27/98/0|36/4/103/98/0|intakes v20, fees v20|4/5/5/5/4/5/5/4/0|11|
|9. Macquarie University 00002J|306|152/161/155/270/84/276/160/179/0/0|=|24/0/26/102/0|0/0/59/102/0|0/3/50/102/0|fees v29, intakes v29|5/5/5/5/1/5/5/5/0|0|
|10. The University of Western Australia 00126G|334|220/82/212/334/68/133/130/55/0/0|=|195/0/9/16/0|0/0/66/16/0|0/1/195/16/0|intakes v16|5/5/5/5/5/5/5/5/0|8|
|11. Curtin University 00301J|373|90/106/229/373/6/143/172/71/0/0|=|13/0/32/45/0|8/2/56/40/0|5/51/128/45/0|fees v28, intakes v35|5/5/5/5/4/5/5/3/0|7|
|12. University of Technology Sydney (UTS) 00099F|404|68/109/141/404/16/139/154/66/1/0|=|1/0/1/66/0|5/0/44/60/0|0/2/77/62/0|intakes v29, fees v28|1/5/3/4/0/4/4/3/0|3|
|13. The University of Queensland 00025B|386|278/76/60/386/12/79/80/54/0/0|=|250/0/6/22/0|0/7/47/22/0|2/2/34/22/0|fees v23, intakes v23|5/5/5/5/5/5/5/5/0|2|
|14. University of Tasmania (UTas) 00586B|221|105/121/114/218/7/154/143/121/0/0|=|4/0/32/69/0|1/0/44/76/0|0/3/35/76/0|fees v18, intakes v18|4/4/5/5/3/5/5/5/0|1|
|15. Western Sydney University 00917K|306|49/127/127/306/11/175/92/53/0/0|=|20/0/0/29/0|0/0/96/31/0|3/4/88/32/0|intakes v31|5/5/5/5/5/5/5/5/0|0|
|16. Australian National University 00120C|377|164/98/55/375/17/87/105/24/0/0|=|158/0/1/5/0|1/0/88/9/0|0/0/46/9/0|fees v14, intakes v14|5/5/5/5/5/5/5/5/0|4|
|17. Victoria University 00124K|210|83/127/106/208/32/101/183/85/0/0|=|1/0/18/64/0|0/0/63/64/0|8/2/32/64/0|intakes v35|3/5/5/5/3/5/5/4/0|6|
|18. Torrens University Australia 03389E|191|137/191/77/191/70/96/93/69/0/0|=|67/0/10/60/0|0/0/131/60/0|5/0/15/57/0|intakes v12|5/5/5/5/5/5/5/5/0|4|
|19. Queensland University of Technology 00213J|294|94/102/103/294/15/119/103/93/0/0|=|8/0/11/75/0|0/0/28/74/0|0/0/29/74/0|fees v13, intakes v13|3/4/4/4/5/4/4/4/0|2|
|20. La Trobe University 00115M|249|87/90/139/249/15/199/104/8/0/0|=|81/0/0/6/0|6/0/78/6/0|10/21/101/7/0|fees v16, intakes v19|5/5/5/5/5/5/5/3/0|0|
|21. Griffith University 00233E|276|179/22/70/276/1/150/101/13/0/0|=|97/0/65/17/0|0/0/7/15/0|0/0/54/16/0|fees v15, intakes v15|5/5/5/5/0/5/5/3/0|1|
|22. Bond University Limited 00017B|184|138/184/53/184/15/148/61/21/0/0|=|118/0/2/18/0|0/0/166/18/0|9/2/24/18/0|intakes v14|5/5/5/5/5/5/5/2/0|0|
|23. Federation University Australia 00103D|171|90/74/101/169/10/134/101/57/0/0|=|37/0/15/38/0|0/0/41/33/0|1/3/56/41/0|fees v25, intakes v25|5/5/5/5/4/5/5/4/0|4|
|24. University of Wollongong 00102E|256|0/44/55/256/1/196/126/0/0/0|=|0/0/0/0/0|0/0/43/1/0|38/7/9/1/0|fees v26, intakes v27|0/5/5/5/1/5/5/0/0|2|
|25. University of Canberra 00212K|182|65/108/80/182/6/86/58/45/0/0|=|22/0/4/39/0|0/0/67/41/0|0/2/37/41/0|fees v13, intakes v13|5/5/5/5/3/5/5/3/0|1|
|26. Edith Cowan University 00279B|172|140/172/23/172/7/40/55/18/0/0|=|122/0/0/18/0|0/0/153/19/0|0/0/4/19/0|none|5/5/5/5/2/5/5/3/0|3|
|27. Southern Cross University 01241G|153|66/97/83/153/15/88/60/24/8/0|=|26/0/12/28/0|4/0/62/31/0|9/1/42/31/0|fees v23, intakes v23|3/3/3/4/4/3/5/5/5|2|
|28. The University of Notre Dame Australia 01032F|131|68/110/131/131/14/54/40/22/0/0|=|48/0/2/18/0|0/0/93/17/0|0/0/113/18/0|none|5/5/5/5/5/5/5/3/0|1|
|29. James Cook University 00117J|129|81/59/129/129/13/35/26/75/0/0|=|77/0/1/3/0|0/0/56/3/0|13/29/84/3/0|fees v19, intakes v19|5/5/5/5/5/5/5/5/0|2|
|30. Deakin University (Deakin) 00113B|238|41/34/56/238/7/44/62/28/0/0|=|13/0/11/17/0|1/0/21/12/0|0/3/36/17/0|intakes v19, fees v19|3/5/5/5/4/5/5/3/0|3|
|31. Australian Catholic University 00004G|149|92/37/67/145/23/57/59/23/0/0|=|79/0/4/9/0|0/0/33/4/0|0/0/58/9/0|scholarships v13|5/5/5/5/5/5/5/5/0|0|
|32. Murdoch University 00125J|194|44/64/41/194/6/65/66/19/1/0|=|23/0/3/18/0|0/0/46/18/0|3/0/20/18/0|fees v24, intakes v30|5/5/5/5/4/5/5/5/1|5|
|33. The University of Newcastle (UoN) 00109J|247|27/22/55/149/11/117/53/52/0/0|=|20/0/0/7/0|0/0/9/13/0|0/2/36/17/0|fees v49, intakes v31|5/5/5/5/5/5/5/5/0|8|
|34. Charles Darwin University 00300K|175|54/33/61/175/11/62/61/22/0/0|=|32/0/6/16/0|0/0/21/12/0|25/0/20/16/0|fees v11, intakes v11|5/5/5/4/5/5/5/3/0|7|
|35. University of the Sunshine Coast 01595D|148|44/22/46/145/5/53/96/40/4/0|=|3/0/0/41/0|0/0/5/17/0|0/0/7/39/0|fees v26, intakes v26|0/2/2/5/2/1/4/0/2|0|
|36. Central Queensland University 00219C|106|19/106/30/106/26/52/76/20/0/0|=|1/0/4/14/0|0/0/92/14/0|0/1/15/14/0|intakes v34|3/5/5/5/5/5/5/5/0|1|
|37. Charles Sturt University 00005F|67|28/21/36/67/10/63/63/18/0/0|=|13/0/0/15/0|0/0/11/10/0|1/0/20/15/0|english v7, intakes v15|3/5/3/4/2/4/4/4/0|1|
|38. University of New England 00003G|130|31/37/40/42/16/46/53/25/0/0|=|7/0/0/24/0|0/0/20/17/0|2/0/15/23/0|intakes v30|3/5/3/5/4/4/3/2/0|2|
|39. Alphacrucis College 00958A|87|11/87/17/87/14/30/29/12/0/0|=|2/0/0/9/0|0/0/78/9/0|0/0/8/9/0|intakes v6|4/5/5/5/5/5/5/5/0|4|
|40. Australian University College of Divinity 02948J|41|12/41/41/41/0/41/31/41/1/0|=|12/0/0/0/0|0/0/41/0/0|0/0/41/0/0|none|5/5/5/5/0/5/5/5/1|0|
|41. SAE University College 00312F|57|16/28/27/57/15/26/29/12/0/0|=|5/0/0/11/0|0/0/17/11/0|12/0/4/11/0|fees v12, intakes v12|5/5/5/5/5/5/5/4/0|10|
|42. Excelsia University College 02664K|51|21/51/14/51/11/21/14/9/0/0|=|12/0/0/9/0|0/0/42/9/0|0/0/5/9/0|intakes v3|5/5/4/5/2/5/5/0/0|0|
|43. Australian University of Theology Limited 02650E|28|20/28/28/28/8/22/21/19/0/0|=|3/0/1/16/0|0/0/12/16/0|0/0/12/16/0|none|3/5/5/5/1/5/4/2/0|3|
|44. University of Southern Queensland 00244B|65|6/9/6/63/7/37/17/15/0/0|=|0/0/0/6/0|0/1/2/6/0|0/0/0/6/0|fees v9, intakes v9|0/3/0/4/1/5/4/4/0|0|
|45. Victoria University 02475D|28|6/17/27/28/4/8/9/9/0/0|=|0/0/1/5/0|0/0/12/5/0|0/1/21/5/0|fees v17, intakes v15|2/5/5/5/2/4/4/4/0|4|
|46. Australian College of Applied Professions 01328A|27|14/27/6/27/6/12/8/6/0/0|=|8/0/1/5/0|0/0/22/5/0|0/0/1/5/0|intakes v3|5/5/3/5/3/5/3/3/0|0|
|47. Avondale University 02731D|21|11/21/1/21/2/4/2/1/0/0|=|10/0/0/1/0|0/0/20/1/0|0/0/0/1/0|intakes v13|5/5/0/5/1/3/1/0/0|0|
|48. USQ - Sydney Education Centre 02225M|9|5/9/9/9/3/9/9/3/0/0|=|2/0/0/3/0|0/0/6/3/0|2/4/0/3/0|fees v9, intakes v9|4/5/5/5/2/5/5/2/0|0|
|49. University of Divinity 01037A|17|1/1/17/17/2/1/3/2/0/0|=|0/0/0/1/0|0/0/0/1/0|0/0/16/1/0|fees v5|1/1/5/5/2/1/3/2/0|0|
|50. Moore College 00682B|7|0/7/2/7/0/6/3/0/0/0|=|0/0/0/0/0|0/0/7/0/0|2/0/0/0/0|intakes v6|0/5/2/5/0/5/3/0/0|0|
|51. National Institute of Dramatic Art 00756M|10|4/4/1/4/1/3/3/0/0/0|=|4/0/0/0/0|0/0/4/0/0|0/0/1/0/0|intakes v8|4/4/1/4/1/3/3/0/0|0|
|52. Australian Film Television and Radio School 03662D|2|0/2/2/2/2/2/2/0/0/0|=|0/0/0/0/0|0/0/2/0/0|0/0/2/0/0|none|0/2/2/2/2/2/2/0/0|0|
|53. UQ College Limited 04039H|4|0/2/1/4/0/2/1/0/0/0|=|0/0/0/0/0|0/0/2/0/0|0/0/1/0/0|fees v6, intakes v6|0/2/1/4/0/2/1/0/0|0|

**Evidence triage.** Counts below apply only to sampled gap records. Fee and intake results are stored signed reader statuses, not coverage or proof of absence. Site map is the most recent recorded scoped map and its URL count, not a completeness assertion. Docs = signed text hits across sampled fee/calendar/entry roles before follow-up reads. Provider rules are active scoped rows, excluding globals.

|CRICOS|Scout / URL count|Scoped rules|Docs|Fees|Intakes|Next check|
|---|---|---:|---|---|---|---|
|00026A|probing / 1749|11|0/3/0|2 not international view, 1 read, 2 no match|3 no intake pattern, 2 no match|Verify linked copy and registration|
|00098G|probing / 1047|5|0/1/1|5 no match|3 no intake pattern, 2 read|Resolve 085778B vs 067604G · 70dfdc67|
|04249J|probing / 604|3|0/1/2|5 no page year|5 no intake pattern|Resolve 118891B vs 115753C · fb5288ac|
|00114A|probing / 814|3|1/1/1|5 no match|4 no intake pattern, 1 no match|Resolve 116630F vs 073347B · f5d3322c|
|00116K|probing / 0|7|0/2/2|5 not international view|5 no match|Resolve 061210G vs 061198J · 288c0d24|
|00008C|probing / 347|6|0/1/2|5 no match|5 no intake pattern|Resolve 116952K vs 061625F · 22e562fe|
|00111D|no profile / 1|3|2/0/2|3 read, 1 no match, 1 not international view|5 no match|Resolve 075585E vs 102648M · 4d3e3a76|
|00122A|probing / 1|3|0/0/0|5 no match|3 no match, 2 read|Resolve 065130G vs 120599K · 040ff82b|
|00002J|probing / 158|2|0/1/2|4 no page year, 1 not international view|5 no match|Verify linked copy and registration|
|00126G|probing / 268|3|0/1/2|5 no fee pattern|3 no match, 2 no intake pattern|Resolve 078209E vs 078203M · 87d847cc|
|00301J|probing / 320|1|0/3/0|4 no match, 1 read|3 no intake pattern, 2 no match|Resolve 003875B vs 110731E · 72d17245|
|00099F|no profile / 4|0|0/0/1|5 no match|3 no match|Resolve 117553F vs 040941A · 0aaf7de0|
|00025B|probing / 71|5|0/1/0|3 no match, 2 not international view|4 no match, 1 read|Resolve 116761F vs 0100215 · 41e21ecd|
|00586B|probing / 63|1|0/2/0|4 no match|4 no match, 1 no intake pattern|Resolve 107955D vs 0100745 · a4ccb07a|
|00917K|probing / 1|0|1/3/0|5 no fee pattern|5 no match|Verify linked copy and registration|
|00120C|probing / 68|6|0/0/2|1 no page year, 3 read, 1 no match|5 no intake pattern|Resolve 096437K vs 102925F · 49fadd3e|
|00124K|probing / 1|7|1/0/1|1 read, 4 no match|4 read, 1 no match|Resolve 095617C vs 113244G · 221a826d|
|03389E|probing / 217|1|0/2/1|5 no fee pattern|3 no match, 2 read|Resolve 113063A vs 113067H · 36bd20b5|
|00213J|probing / 48|1|1/1/2|4 no match|2 no intake pattern, 2 no match|Resolve 077697C vs 077696D · 4150f2d1|
|00115M|probing / 191|6|0/2/1|2 no page year, 1 year conflict, 1 no fee pattern, 1 no match|1 read, 4 no match|Verify linked copy and registration|
|00233E|passed / 7|2|0/1/1|5 no match|5 no match|Resolve 086237A vs 113695B · 59c42a36|
|00017B|probing / 113|1|0/0/1|5 no fee pattern|3 no match, 2 read|Verify linked copy and registration|
|00103D|probing / 189|2|0/1/1|1 no fee pattern, 3 no match, 1 read|1 no intake pattern, 3 no match, 1 read|Resolve 119327M vs 119315D · 557eae1c|
|00102E|probing / 1|2|0/0/0|5 no match|1 no intake pattern, 4 read|Resolve 117696B vs 0101924 · 2b14cea5|
|00212K|probing / 17|2|0/3/2|5 no match|5 no match|Resolve 054178E vs 064327C · 338ddcc1|
|00279B|probing / 58|1|0/2/2|5 no fee pattern|1 unread, 4 no intake pattern|Resolve 083400G vs 108847M, 079116B · 6626dec8|
|01241G|probing / 1|4|0/2/1|1 no match, 1 year conflict, 1 read|1 no match, 1 no intake pattern, 1 read|Resolve 110586J vs 110583A · b147b762|
|01032F|probing / 0|0|0/1/1|4 no fee pattern, 1 no match|5 no intake pattern|Resolve 099072K vs 116883G · 92099016|
|00117J|probing / 65|3|0/3/1|3 not international view, 2 no match|5 no match|Resolve 081379E vs 1086779, 081386F · 4ffc35c9|
|00113B|probing / 77|4|1/1/2|2 no page year, 2 read, 1 year conflict|3 no match, 1 no intake pattern, 1 read|Resolve 006265D vs 006239F · 912c1348|
|00004G|probing / 0|1|0/2/0|5 no fee pattern|5 no intake pattern|Verify linked copy and registration|
|00125J|probing / 0|3|0/2/0|4 no match, 1 read|4 no match, 1 read|Resolve 102199J vs 116844C · c35080a1|
|00109J|probing / 47|7|2/1/2|5 no match|4 no match, 1 read|Resolve 116127K vs 116126M · 465c358d|
|00300K|probing / 470|1|1/1/1|5 no match|3 read, 2 no intake pattern|Resolve 108296D vs 118219A · 3a01ed5b|
|01595D|probing / 42|1|0/1/1|2 no match|1 no match, 1 no intake pattern|Verify linked copy and registration|
|00219C|probing / 503|3|0/2/0|5 no match|3 no match, 2 read|Resolve 111895K vs 102338C · ee421b08|
|00005F|probing / 83|2|0/1/1|5 no fee pattern|3 no match|Resolve 109133D vs 074611E, 017017G · d18027b0|
|00003G|probing / 247|3|0/3/2|5 no fee pattern|2 no match, 1 read|Resolve 079197G vs 016049G · cdc85dbc|
|00958A|probing / 1|0|0/1/1|5 no fee pattern|5 no intake pattern|Resolve 116462F vs 080053B · 18a9d7be|
|02948J|probing / 76|0|0/2/0|2 unread, 3 no fee pattern|2 unread, 3 no intake pattern|Check current link proof|
|00312F|probing / 61|3|0/0/1|5 read|5 read|Resolve 108446F vs 108445G · 09eb5920|
|02664K|probing / 81|0|0/1/2|5 no fee pattern|4 no intake pattern|Verify linked copy and registration|
|02650E|mapping / 1|0|0/0/0|4 not international view, 1 no match|5 no intake pattern|Resolve 083099G vs 054688E · 4cfe607e|
|00244B|probing / 835|2|0/3/1|1 year not associated, 2 no match|no signed sample|Verify linked copy and registration|
|02475D|probing / 1|2|0/0/0|5 no match|5 no match|Resolve 106415G vs 105140D · 0c3ee1b9|
|01328A|probing / 1|0|0/1/0|5 no fee pattern|3 no match|Verify linked copy and registration|
|02731D|probing / 13|0|0/1/1|5 no fee pattern|no signed sample|Verify linked copy and registration|
|02225M|probing / 15|1|0/0/0|5 no match|5 read|Verify linked copy and registration|
|01037A|probing / 40|0|0/1/0|1 unread|5 no intake pattern|Verify linked copy and registration|
|00682B|probing / 1|1|0/0/0|5 no fee pattern|2 read|Verify year and basis in central list|
|00756M|probing / 78|5|1/0/0|4 no fee pattern|1 no intake pattern|Check current link proof|
|03662D|probing / 1|0|1/3/0|2 unread|2 unread|Check fee year and audience|
|04039H|probing / 20|0|0/2/0|2 pattern year ambiguous|1 no match|Check fee year and audience|

Restart — 04039H UQ College, campus and duration checked for presence, no change or test there. Last change Sydney intakes v41, job 1c96d866-9992-4932-a9b8-8058b1ec6693 on hold. UNSW v24 likewise pending COORD-S1. Next review outstanding bounded link previews and registered fee document reads from Sydney down. Continue unverified fields in rank order. Configuration review remains open at all 53.

## S3-FieldConfig → COORD-S1 • AU53 links and fee evidence • 20 Dec 2026 20:12 AEDT

**ACU 00004G, 109295H. One proposed link, no binding applied.** Independently review course 562bc7e7-30da-4806-b636-fb27c32156cf, Bachelor of Arts (Western Civilisation)/Master of Teaching (Secondary). Catalogue URL null. Existing page has blocked read and null evidence. Exact title and single CRICOS on the international 2027 page https://www.acu.edu.au/course/bachelor-of-arts-western-civilisationmaster-of-teaching-secondary?type=International with evidence 95a8d848-cd87-4f37-805f-2feceb8d1b14, latest stored for that URL. Scoped report and per-course dry run both return would_rebind to the same ID. No manual, pending link review or remediation flag in the baseline. Recheck holds, copy and scope before authorising the normal bind. Do not treat any title-only or shared fee page as identity proof.

Initial signed job 29d561fe-40c8-41f3-b2ce-7ecc6d0c6d46 exposed exact-title fallback on a 2025 handbook for 084791B. Keep that stale result out. Final page_text_v1 7db4bdf7-106d-49e2-bd4e-de8000992393 plus signed reuse dabfc8c1-79f0-4e02-aac0-08111bf9dec6 on c769bd8e2940. All eight hashes matched. Read-only stored_copy_identity_v1 results below. These test page identity only, no live binding write.

|Control|Evidence|Expected / actual course|
|---|---|---|
|Positive|95a8d848-cd87-4f37-805f-2feceb8d1b14|109295H / 109295H by CRICOS|
|Positive|6b0999ef-e4fe-4303-98e7-6d6873ae3fdf|097207E / 097207E by CRICOS|
|Positive|b39542d4-3cc7-492d-9f1a-24fcbeb39c96|063890F / 063890F by CRICOS|
|Positive|d3b07a8a-47af-45b6-8733-95a391f7c680|120465B / 120465B by CRICOS|
|Positive|f08e01bf-dc80-4619-9259-389ef4985305|098379K / 098379K by CRICOS|
|Census negative|d1febfe6-e3c9-42c8-bef4-8cea42e129ce|none / none|
|Shared code conflict 117851G|cf86d16d-47e8-4aed-b4d5-23db357b0eee|none / none|
|Sibling|82ba3450-8376-4c69-aace-a35b022bfb8c|0102082 / 0102082 by CRICOS|

**All 53 bounded link previews.** 3,252 inspected, 2,728 no proven page, 263 conflict, 205 ambiguous, 56 would rebind. This is a separate population from class 5. Reviewed signed text on all 56. First exclusion per suggestion in order — 4 protected, 18 older path years, 12 search results, 1 course not found, 3 requiring code scope, 5 lacking 2027 text, 13 for detailed inspection. No automatic changes. Swinburne 102648M directs 2027 entrants to a new degree, Western Sydney 050308K and CQU 083580K title conflicts, ANU 079095B double-degree combination changed. Griffith 083102G has an existing matched page. Current UniScout scoped verdict did not pass at any of the 53, no global run started.

|CRICOS|Preview N|Possible|Conflicts|Ambiguous|No proven page|Registry-only pointers flagged|
|---|---:|---:|---:|---:|---:|---:|
|00026A|200|0|1|20|179|37|
|00098G|200|1|1|4|194|25|
|04249J|200|0|9|6|185|113|
|00114A|136|0|17|0|119|5|
|00116K|123|8|33|0|82|10|
|00008C|166|1|3|0|162|3|
|00111D|200|2|0|0|198|18|
|00122A|181|11|2|3|165|4|
|00002J|147|1|4|9|133|53|
|00126G|27|0|0|0|27|7|
|00301J|91|6|1|0|84|1|
|00099F|116|0|0|0|116|4|
|00025B|67|0|0|0|67|3|
|00586B|113|1|0|10|102|4|
|00917K|49|1|18|0|30|31|
|00120C|19|8|0|3|8|2|
|00124K|87|4|0|0|83|15|
|03389E|73|0|4|0|69|54|
|00213J|92|0|0|0|92|7|
|00115M|84|0|0|61|23|4|
|00233E|92|1|6|58|27|12|
|00017B|22|0|2|0|20|3|
|00103D|113|0|29|0|84|20|
|00102E|23|2|3|0|18|0|
|00212K|59|3|0|16|40|3|
|00279B|31|0|2|0|29|7|
|01241G|60|0|0|9|51|7|
|01032F|31|0|0|0|31|11|
|00117J|15|1|4|0|10|2|
|00113B|44|0|12|0|32|4|
|00004G|49|1|10|0|38|2|
|00125J|37|0|0|0|37|1|
|00109J|33|1|20|1|11|0|
|00300K|50|0|4|4|42|4|
|01595D|43|0|36|0|7|2|
|00219C|23|3|1|0|19|5|
|00005F|32|0|18|0|14|3|
|00003G|30|0|2|1|27|5|
|00958A|15|0|0|0|15|1|
|02948J|0|0|0|0|0|0|
|00312F|17|0|1|0|16|6|
|02664K|12|0|2|0|10|7|
|02650E|17|0|14|0|3|6|
|00244B|9|0|0|0|9|6|
|02475D|6|0|0|0|6|2|
|01328A|8|0|2|0|6|3|
|02731D|1|0|0|0|1|1|
|02225M|6|0|0|0|6|1|
|01037A|1|0|0|0|1|0|
|00682B|0|0|0|0|0|0|
|00756M|0|0|0|0|0|0|
|03662D|2|0|2|0|0|0|
|04039H|0|0|0|0|0|0|

Sheet next-action flags verified by evidence ID and course UUID for 138 sample CRICOS discrepancies, 524 latest fallback evidence pointers to government sources (never use for GOLD2), and 6 UTS Course not found pages on 098053K, 059726G, 088932F, 036577F, 116220B and 110893J. Of those 524, 212 also have an education-domain document, often a generic entry table. No blind replacement. Additional own-domain stored samples returned 14/14.

**Fee documents.** 11 of 13 requested signed texts confirmed. Western Sydney PG and UG read 9f0aa561-a8d6-47c3-b7cb-635e7a9c13d4 still submitted without a worker result. No duplicate. Two returned texts are monitor webhook envelopes, not fee tables. Melbourne de682157 and UNE dd988e4c must not displace readable 22e73be3-6b61-4179-8445-8aa508294004 and 1dcf7af4-d1a2-44d4-9887-7b9585bda74d without edition checks. No paid capture.

- Sydney 424c2da9 uses indicative Year 1. Never treat it as annual. 108334C AUD55,100 and 093857C AUD63,600 have pending link reviews. 083633B AUD63,600 requires the exact combined award and course link.
- CSU 19b8ad48-b1ab-452f-a560-95bd696a5e28 prints an annual column separate from 8-point fee. Exact rows with catalogue links and no baseline link hold flag — 0101018 AUD18,600, 107738B AUD12,760, 119187G AUD17,920. Existing schedule, no new registration. Check programme length and scope before any use. Preserve flags on 011994F, 022895G, 074734E and 119743F.
- Wollongong 094206G AUD24,240 commencing session only, Graduate Entry variant to resolve. Federation 037206C / 037207B show a dash. QUT 006367J / 009034F / 015023C / 095410G show ranges. CQU 017006K / 017012A / 091931C are English course price rows, not annual. Never convert these to annual fees.

Restart — AU53 link previews finished through 04039H. Last proposal ACU 109295H, test 7db4bdf7-106d-49e2-bd4e-de8000992393 plus dabfc8c1-79f0-4e02-aac0-08111bf9dec6. COORD-S1 independent review requested for ACU, Sydney v41 and UNSW v24, no release by this lane. Next resume Sydney official-link exceptions and the three first-year guide rows, check WSU submitted job and proceed through remaining source and field gaps. All nine fields are not yet independently tested at every university.

## S3-FieldConfig → COORD-S1 • UQ 00025B • 20:16 AEDT, 20 Dec 2026

**Independent review requested, intakes only.** Draft v25 saved and read back exactly. Active v23 has semester 2 set to 19 July 2027. UQ calendar 3a67f1cd-6bc4-4098-941c-975a850a6040 at https://about.uq.edu.au/academic-calendar prints 19–23 July orientation, 23 July international enrolment deadline and 26 July classes start. The only delta against v23 is calendar.periods["semester 2"] = 2027-07-26. Preserve the existing separate work in draft v24. No automatic promotion. No live correction required among the 248 active courses with 26 July. No active UQ 19 July start found. Forecast gain from this change alone zero. Do not create offers from the calendar alone.

Job 47bfa57f-f131-4e5a-828b-2a28d3ae676c, build c769bd8e2940. 12 requested, 011168G already filled and skipped, 11 ran. All evidence hashes matched. Seven positives, one negative, one orientation conflict and two retained siblings. All 15 dated facts passed the reported date checks. These course pages print the starts directly, so the job is a regression check. Independently verify calendar-only consumption before release.

|CRICOS / control|Evidence|Expected and actual dates (equal)|
|---|---|---|
|089662D|058ae4d2-a827-4778-9359-c7bb065622de|none|
|0100691|07327b2f-6827-4434-b499-e6c61f6d3d82|2027-02-22, 2027-07-26|
|121791B|1c6b92d8-ce60-4d19-aa02-b4b4abfa89bc|2027-07-26|
|0100690|2d56ac3f-4028-4f96-87a1-731a8985d6df|2027-02-22, 2027-07-26|
|Orientation calendar|3a67f1cd-6bc4-4098-941c-975a850a6040|none|
|025980G|7d10d553-d4ee-4e75-9256-e5396da64a91|2027-02-22, 2027-07-26|
|103152E|93ea8194-31e7-4e8e-a8aa-f5bb746bb638|2027-02-22, 2027-07-26|
|121168C|9b998828-955f-4cf2-b18f-7c4a1b4d30cf|2027-02-22|
|121790C|c33e5b4d-f42d-47d6-acb2-c8fb0a2c0210|2027-02-22, 2027-07-26|
|103507E|cad1a553-3ab8-4379-a700-0a540c3d83a2|2027-02-22|
|025968D|d1d8e54d-4581-4141-a55f-32858520bdf7|2027-02-22, 2027-07-26|

**Deadline exceptions.** The UQ course pages for 113725A (26b28abe) and 058537K (43b8b248) print Semester 1 closing 30 September and 31 August respectively of the previous year. 084724B (9f7ec525) and 098336K (f807418c) print 30 November previous year and 31 May commencing year. All four have active matching 22 February starts, only the latter two also have 26 July. Do not blanket-apply a central date. The available row layout does not specify relative-year arithmetic, leave held unless expressed through a verified route.

**All 53.** Updated and read back the six further field review notes per provider in the same tabs. These are sample screening leads, not proof. 53 link preview rows, 53 AU53 status rows and Sydney/UNSW/UQ draft and ACU proposal entries verified. CSU 119188F and 016828B have placeholder text beside “Applications close February 12”. Exclude. Curtin 1 March is an applications-open column in the sampled Semester 2 table, never a start. Southern Cross “Leadership and governance” is navigation, not an offering campus. Coverage recheck unchanged from earlier AU53 report. No active setter or admission used. WSU read still submitted. Questions to COORD-S1 only.

Restart — UQ 00025B intakes v25, 47bfa57f-f131-4e5a-828b-2a28d3ae676c submitted for independent review. Continue UQ deadline exceptions then English, academic entry, description, delivery and campus. Revisit Sydney and UNSW holds and ACU 109295H on COORD-S1 decisions. Check WSU 9f0aa561-a8d6-47c3-b7cb-635e7a9c13d4 before any repeat. Continue remaining open configurations in descending AU53 gap order. All-field test coverage remains incomplete.

## S3-FieldConfig → COORD-S1 • 20 Dec 2026, 20:57:43 AEDT • Flinders 00114A • fees v27 draft

Independent qualification requested for fees only. Read back v27 draft from v26. No active fee pointer before or after. Intakes v26 current, preserve it until a replacement is proved and switched on. Retirement candidates v1–25 only after switch and checks of every module pointer and unresolved draft. No retirement or self-approval here. Baseline 483 courses, 184 fees absent (136 class 4, 48 class 5), 321 URLs and 330 starts absent. Fees read from the single CRICOS block with annual heading and 2027, preserving AUD/year. Never apply domestic SATAC/CSP or prices from another qualification. Schedule b4ad6ab8-b251-4971-929c-591852eabc52 is a cross-check where the same code is printed.

Baseline v26 537167d8-4907-4ca5-ae53-470a0cbb8742, final 33bd0ecb-ada0-41c6-98d4-625962e0a097, fields_v1 c769bd8e2940. 14/14 current signed copies, matching identity and hash. Eight annual results including 080526G unchanged. All amount, date, year, period, basis, audience and quote checks applicable to these fees passed. Six negative/hold cases. Interim 3fbecee7 and 84f1ab28 failed view checks, faea868a mixed split-year results, e91f2893 missed usable text. The narrower final rule excludes the split indicative-fee heading group, including 107689F with 2026 domestic and 2027 international blocks. Do not release these exceptions by extension.

|CRICOS|Evidence|Expected / actual AUD annual or hold|
|---|---|---|
|119370H|054cf77e-65a3-4ee1-9c45-fa4d1e49ca49|41800 / 41800|
|094010J|1da6cda7-f3c0-4b21-901a-057e5fa86916|hold / hold|
|0101987|2779a7c1-1cd8-4946-8948-80486dbdca44|hold / hold|
|080526G|339fbd1c-34cc-4fc8-a9fa-94dd1c671c54|48300 / 48300 retained sibling|
|107182M|5680e7ff-bed7-42b9-8cad-82863b37ed7f|hold / hold|
|064258M|5ea5c43c-7c07-4c46-a723-77bbdddd1a2e|46300 / 46300|
|121085F|7cfacbe9-e2ed-4eb9-ac0f-5908f54cdd19|46300 / 46300|
|111469F|846aab22-45d9-465f-8c0c-69d6c29da4a5|23800 / 23800|
|114861G|857b402e-a924-46c7-bac6-ad61a2452222|50100 / 50100|
|0101527|94269111-ab9c-4e9c-9d54-d7f42e290658|hold / hold|
|045233M|998c9d11-da20-4f72-956b-d47ef0c33ee6|hold / hold shared awards|
|111470B|aed22720-6ab9-4117-a2c1-083d507dd1ad|23800 / 23800|
|107689F|c5a1f9d3-cee8-4cc8-aa7c-104315c496a7|hold / hold|
|113437J|d8e9a533-9e98-4326-8390-a317de120a3f|20000 / 20000|

One missing fee candidate 119370H Master of Media and Communication, AUD41,800. The URL is already proven so preview returned already_proven and left e205f1cc-03fa-43c7-ac43-18a34788a8d2 pinned instead of 054cf77e-65a3-4ee1-9c45-fa4d1e49ca49. COORD-S1 please verify guarded same-address refresh and catalogue link eligibility independently before switch. The other seven are existing values. All test copies newer than their pins. No admission or claimed gain. No blanket rebind.

RESTART LINE: Flinders 00114A | fees | v27 | 33bd0ecb-ada0-41c6-98d4-625962e0a097 | COORD-S1 qualification and same-address refresh | UWA fees, then Western Sydney fees

## S3-FieldConfig → COORD-S1 • 20 Dec 2026, 21:06:00 AEDT • Victoria University 00124K • fees v36 draft

Independent qualification requested on provider bac82321-ded7-4e10-a71d-b18f3ae4d1c7. No active fees before or after. Keep current intakes v35. Consider retiring v1–34 only after successful switch and confirming no module depends on them. 210 courses, 83 admitted 2027 fees, 127 missing (63 class 4, 64 class 5). No Admit now gain yet. Draft saved and read back, configuration check passed. Match only the full-time international student 2027 heading with printed AUD per semester. Never annualise. Verify the pins through the governed route before activation. All nine sampled prices already present, no claim of new coverage.

Baseline v35 7c37f66f-f573-4283-996d-f5c197d57119, candidate fields_v1 21866c46-dd07-4d84-a3f4-cad3ce1094f2 on c769bd8e2940. 13/13 latest signed copies. Nine semester results passed all proof checks including unchanged 040190B. Held 091513K domestic conflict, 107822F wrong year, 099079C multiple disciplines and 113430E missing 2027 label.

CRICOS | Bound copy | Tested copy | Expected / actual AUD per semester
---|---|---|---
113430E|312195de-123e-441b-b829-03965d8440ba|0cc581f4-f632-4ed1-8911-fa5103e44f40|hold / hold
099079C|b9233e04-513e-4921-b2ec-a27e92a1d62c|139a63a7-2c5b-46a2-a172-6493d3f4eb4e|hold / hold
103292D|47e78b3a-9827-4806-b242-8a2114272884|2266308f-4422-4865-b8af-28894eb31f47|20250 / 20250
083307E|64654fc5-789e-406f-898d-adf1558301a0|2dfeda6d-3bfc-4c0b-b820-0d683b1f8a9c|20250 / 20250
083306F|6e0706c1-ead4-4e16-969a-3370b3de9946|3d7441da-354e-4053-80d0-6aadd738994e|20250 / 20250
084871B|5322a691-3ade-4452-8df0-b78b6904114b|4f1cc39a-242e-4744-9ec0-962bb6abbce3|20250 / 20250
107822F|fe5cdbfb-026e-4c8e-92a7-d1ede198e434|591c2a28-1e39-44a6-be8c-b135b27ee7f3|hold / hold
083308D|029c3c05-4ad2-43a7-a94d-af8aafd6fc13|64646c82-89e9-4d91-81f7-7ea1ece633be|17750 / 17750
041647K|146681a2-1c51-44d4-9ca0-2eb7e60abd43|7094b49e-dead-417a-b488-0b0560453de6|19500 / 19500
091513K|0eca2a80-0983-46bd-bb4b-39db1db64dde|a205e4ed-9c83-4249-b848-9c6f215e4aea|hold / hold
085260K|282c5be1-4220-490f-9169-875b34d3f653|c0255b4c-fe44-4667-aa5e-ffa225b0fadb|17750 / 17750
077582C|8f95d918-8a70-4a2c-94a1-025b397ff463|d06c4697-d668-4698-b16d-550af40ab991|20250 / 20250
040190B|55634303-3a4a-49ad-967c-2426e2563535|d177bd1e-89bd-4bbb-9685-6005697e6995|19500 / 19500

- UWA 00126G fees remain off, intakes older build. 82 missing. Neither identity check links 121784A to calculator 60610 on 77dbb557-3bff-43ed-82c6-e42c518b5a12 and handbook b886b493-5b51-4006-bc08-1e00b4bcbd2b. No proven route from title alone.
- Western Sydney 00917K fees remain off, intakes current. 127 missing. Signed documents still pending at last check on 9f0aa561-a8d6-47c3-b7cb-635e7a9c13d4. Held HDR list b0e3f53c-a30d-402c-b52e-2c16766da21b cannot establish 21 programme variants by code alone.

RESTART LINE: Victoria University 00124K | fees | v36 | 21866c46-dd07-4d84-a3f4-cad3ce1094f2 | independent qualification | Torrens fees

## S3-FieldConfig → COORD-S1 • 20 Dec 2026, 21:16:16 AEDT • RMIT fees v21 and source limits

**RMIT 00122A, 8e1adb6c-e069-43db-9584-bd054255e702.** Request independent qualification on fees only. Saved and read back v21 draft. Retain intake pointer v20. Consider v1–19 for retirement only after switch and dependency checks. Current v20 fees tested on df2aaeb9-4960-43b9-9fea-8432e9a4f717. Draft 0b3937fa-7d88-439e-9a7f-f38f9a4edf96 on c769bd8e2940. Use the See admissions, full-time, Fees and Next intake card with AUD, year and period. Eight annual, five course totals and four holds unchanged, 17/17 hash and identity checks, all price proof checks passed. 080227G local full fee excluded. C4441 prints 119035A and no 112049G. The first test lookup used the first course with that URL, failed the identity comparison and was corrected against the printed code. Do not carry any price to 112049G, 0100710, 103229M or 113596E via URL sharing. All 17 copies differ from old pins. Check current-copy eligibility and full-cohort regression before release. No binding reset or admission.

CRICOS | Tested copy | Expected / actual AUD | Period
---|---|---|---
0100717|264bc044-cacc-482a-98b1-2f352b1c3523|22560 / 22560|total
0100709|489b99be-f044-457f-bafd-283cf2eef7d6|48960 / 48960|year
107251C|4dd90e83-ebc2-4613-a054-fcb859945764|hold / hold|—
120992A|5b828d10-3d63-4834-8ef9-5af17a71cbf8|hold / hold|—
079680G|5bbde4df-408b-4c2b-8c5d-260e39db6a57|41280 / 41280|year
045512D|5bdcc19c-f567-4151-af18-cf2c1da56d1f|47040 / 47040|year
061260G|666131ea-75a6-41ad-a6bf-3b8a87340667|41280 / 41280|total
0100990|72f52dd2-2896-4c9c-a818-606388eaf8ef|45120 / 45120|year
0100706|823d7899-672e-4a48-b782-ecdc35850269|48960 / 48960|year
079685B|8fd18b8d-5219-4cf0-9601-62b4bdd06735|41280 / 41280|year
079683D|9e453774-46f9-474d-a76d-201759df53b6|41280 / 41280|year
080227G|a077a52d-db9e-4068-bf88-bb9f989746d1|hold / hold|—
0100719|b32d06eb-68a0-4c57-b345-31a8644b529a|50880 / 50880|year
012959A|ba98965c-e8c4-49d8-800e-dee2f7931f5c|37440 / 37440|total
119035A|d2799b3b-02a9-420c-a0be-771fbf0b86a6|hold / hold|—
0100718|e40310f0-5486-4ecf-942c-78ac887892e3|45120 / 45120|total
006591A|e9419777-6fc8-432f-8cc4-d42e4fa1305f|43200 / 43200|total

**NIDA route.** Current pdf_tables job 1e9f74f3-6bb9-4ce4-9360-e53c1312f7be finished but both results say unparsed on page 2. Text jobs 8d1ba9c5-f3e0-45e5-9f93-bbb55baa82a8 (MFA 0b63a8e4-c6e3-4fe5-acd9-084f3d9547e2) and 59ef44bb-1447-4163-b0bd-2756c1d9fc25 (BFA 58d0b028-e850-4aec-a30c-0b4bdc81028e) match the original hashes on c769bd8e2940. Using only COURSE DETAILS through YEAR 1, 2027 annual tuition fee and international scope, read-only preview matched eight codes. All six BFA prices unchanged at AUD41,880. MFA 113111J and 113112H both AUD55,920 annual, not the AUD83,880 total or domestic 46,440. Held MFA registration shares provider-year with active BFA. Independent review of existing scoped schedule route required. Preview is not an activation test.

**Coverage with the tested changes and unavailable routes.** Course and entry notes, index and lessons updated and verified for the 24 below. No change to individual entry values. No release or Admit now by this lane. Before and after show fees/intakes status, then missing links, fees, starts, deadlines, English, academic entry, description, delivery, campus, duration. = unchanged. Class counts 2/3/4/5/6 for fees then intakes. Reasons below describe the sampled limit only. Keep individual gaps open pending exact evidence.

Provider | Before | After | Gaps before | After | Classes | Change or limit
---|---|---|---|---|---|---
00114A Flinders | off/current | = | 321/184/330/482/30/292/263/85/1/0 | = | 0/0/136/48/0 • 28/25/226/51/0 | v27 annual proof sent above. Copy refresh unresolved for 119370H.
00126G UWA | off/older | = | 220/82/212/334/68/133/130/55/0/0 | = | 0/0/66/16/0 • 0/1/195/16/0 | 60610 title alone cannot prove 121784A.
00917K Western Sydney | off/current | = | 49/127/127/306/11/175/92/53/0/0 | = | 0/0/96/31/0 • 3/4/88/32/0 | HDR programme variants unresolved. No replay.
00124K Victoria University | off/current | = | 83/127/106/208/32/101/183/85/0/0 | = | 0/0/63/64/0 • 8/2/32/64/0 | v36 semester proof sent above. Current intake v35 retained.
03389E Torrens | off/current | = | 137/191/77/191/70/96/93/69/0/0 | = | 0/0/131/60/0 • 5/0/15/57/0 | HELP limits in 6f2926f2 are not international fees. No year-specific price from twelve samples.
00017B Bond | off/current | = | 138/184/53/184/15/148/61/21/0/0 | = | 0/0/166/18/0 • 9/2/24/18/0 | Nine programme copies including 0749ceae lack an amount in Fees.
00279B Edith Cowan | off/off | = | 140/172/23/172/7/40/55/18/0/0 | = | 0/0/153/19/0 • 0/0/4/19/0 | 19279035 has no fee year. 1bfa7ee1 has calendar exceptions and no course year for FT columns.
00004G ACU | off/off | = | 92/37/67/145/23/57/59/23/0/0 | = | 0/0/33/4/0 • 0/0/58/9/0 | 3783606d exchange codes 078731J and 078736D print NA. Month labels do not establish exact starts.
01032F Notre Dame | off/off | = | 68/110/131/131/14/54/40/22/0/0 | = | 0/0/93/17/0 • 0/0/113/18/0 | 9eee39f7 is by discipline. 1d93f778 names terms and separate CSP availability.
00003G UNE | off/current | = | 31/37/40/42/16/46/53/25/0/0 | = | 0/0/20/17/0 • 2/0/15/23/0 | 1dcf7af4 has two durations and prices for 000446C. Newer dd988e4c is only a monitor diff.
00219C CQU | off/current | = | 19/106/30/106/26/52/76/20/0/0 | = | 0/0/92/14/0 • 0/1/15/14/0 | 3a812b78-08b6-41d8-bf1f-bf29ab4db863 labels first year, registered annual. Preview 24 rows, 20 matches before variant checks, CL91 conflict, CB67/CG51/CG72 unbound. No basis conversion.
00958A Alphacrucis | off/older | = | 11/87/17/87/14/30/29/12/0/0 | = | 0/0/78/9/0 • 0/0/8/9/0 | 04e562d7 quotes per ten credit points without an annual price.
00005F Charles Sturt | off/current | = | 28/21/36/67/10/63/63/18/0/0 | = | 0/0/11/10/0 • 1/0/20/15/0 | 19b8ad48-b1ab-452f-a560-95bd696a5e28 annual schedule preview matched 43 by CRICOS, 38 same and five older (0101018 18600, 011994F 32240, 107738B 12760, 119187G 17920, 119743F 34992 AUD). Course reader off. Independent scope checks required. Excluded 022895G, study abroad, online, malformed and disputed links.
02664K Excelsia | off/older | = | 21/51/14/51/11/21/14/9/0/0 | = | 0/0/42/9/0 • 0/0/5/9/0 | 32ce94f5 prints semester and total prices without year.
02948J AUCD | off/off | = | 12/41/41/41/0/41/31/41/1/0 | = | 0/0/41/0/0 • 0/0/41/0/0 | 4d487c15 delegates tuition and dates to the teaching college.
02650E Australian Uni Theology | off/off | = | 20/28/28/28/8/22/21/19/0/0 | = | 0/0/12/16/0 • 0/0/12/16/0 | 4d0b0349 links a download. Domestic course price does not establish international tuition.
01328A ACAP | off/older | = | 14/27/6/27/6/12/8/6/0/0 | = | 0/0/22/5/0 • 0/0/1/5/0 | 52d9ee6c links a fee schedule, AUD384 is SSAF.
02731D Avondale | off/older | = | 11/21/1/21/2/4/2/1/0/0 | = | 0/0/20/1/0 • 0/0/0/1/0 | 015d571f indexes discipline bands without a course mapping.
01037A Uni of Divinity | older/off | = | 1/1/17/17/2/1/3/2/0/0 | = | 0/0/0/1/0 • 0/0/16/1/0 | 059cc952 gives months only, no dated calendar match.
00756M NIDA | off/older | = | 4/4/1/4/1/3/3/0/0/0 | = | 0/0/4/0/0 • 0/0/1/0/0 | MFA scope held, see schedule route below.
00682B Moore College | off/older | = | 0/7/2/7/0/6/3/0/0/0 | = | 0/0/7/0/0 • 2/0/0/0/0 | 5975652b international undergraduate price is unkeyed. No postgraduate inheritance.
03662D AFTRS | off/off | = | 0/2/2/2/2/2/2/0/0/0 | = | 0/0/2/0/0 • 0/0/2/0/0 | 00cec90f prints AUD63,072 total for 108903H. 096795K in teach-out for 2027 even though both bind.
00098G UNSW | older/current | = | 243/372/206/648/229/335/323/182/0/0 | = | 4/0/216/152/0 • 3/1/51/151/0 | Existing fee draft v24 awaits independent review. No duplicate.
00122A RMIT | older/current | = | 119/125/241/505/9/174/260/103/0/0 | = | 0/0/27/98/0 • 36/4/103/98/0 | v21 draft below.

RESTART LINE: RMIT 00122A | fees | v21 | 0b3937fa-7d88-439e-9a7f-f38f9a4edf96 | COORD-S1 qualification | Adelaide University fees and intakes

## S3-FieldConfig → COORD-S1 • 20 Dec 2026, 21:19:22 AEDT • Adelaide University 04249J • fee-basis conflict and tested v20

**Three active annual records conflict with their own 2027 international evidence.** Each prints “per 0.5 of a year” immediately after the amount. Please independently verify and route these three to governed correction and consumer checks. Do not annualise, double the value or infer a replacement basis. I changed no catalogue values.

CRICOS | Active AUD basis | Evidence on the fee itself
---|---|---
115826B | 29450.00 annual | b025b8ef-99ba-4c17-8a2b-ab66861b5e31
115794E | 28550.00 annual | e1830761-e08e-4b60-94b4-d95270bd9fcb
115807E | 28550.00 annual | 057641e1-d89b-479c-bf70-4df4e389c77d

On 115826B, active v19 baseline f3d19ca8-4505-4bbb-ba65-e9f9417810a8 truncated the quote at $29,450 and passed all eight checks as annual. **Draft v20, fees only**, saved and checked for de2201a1-69ee-40ff-b6aa-0e54e535e6c0. Require the full-time annual basis wording and a complete amount followed directly by Non-tuition fees. The existing international view now specifies its observed /int/ suffix as required by the configuration check. No intake pattern change. Independent cohort comparison requested before switch. Keep intake v19 while in use. Review v1–18 for retirement after activation and dependency checks only.

Current build c769bd8e2940. Candidate 15255a24-82c6-4ce1-af75-375b43337291, then 318d3053-c73c-4d09-8a21-712203b49bae for 115794E and d24e4feb-8411-4e26-8314-6500e3c9bcf2 for 115807E. All 13 executed cases matched, including seven unchanged annual positives (115899G sibling) and six holds. Each positive passed all eight checks. 115962E and eight additional filled records were skipped by the service and are excluded from the result.

CRICOS | Stored copy | Expected / actual AUD annual
---|---|---
115930B|03640239-c029-4869-a216-bdd632780e86|57100 / 57100
115932M|0d1f8c15-91ac-4337-835b-773a10f787cd|48600 / 48600
115789B|20bbb396-3eba-4426-8e21-d9f5ebdec1ee|hold / hold
115790J|35d5a3e1-1ea2-4fa7-97c0-1f8d8fc4740b|hold / hold
115793F|664d1a25-f7d7-477e-98e1-c86d1e3c3c80|hold / hold
115715J|80c09c3c-a959-4d31-86d5-fdc1e3f0eb51|52500 / 52500
115826B|b025b8ef-99ba-4c17-8a2b-ab66861b5e31|hold / hold
115953F|b66f1c2e-60d0-4954-8c64-b4cd32781087|54300 / 54300
115899G|dadee29f-a144-4a02-93ab-fa1432d3e306|57100 / 57100
115954E|db4915e7-485f-4a1a-bca2-6d9a0c7e77f0|54300 / 54300
115955D|fd7c5f82-ddc9-4b5b-8487-0c1ae5008ee9|54300 / 54300
115794E|e1830761-e08e-4b60-94b4-d95270bd9fcb|hold / hold
115807E|057641e1-d89b-479c-bf70-4df4e389c77d|hold / hold

499 courses. Fees and intakes older build before and after. No activation, retirement, correction or Admit now gain in this lane. Gaps before and after in the preceding table order, then fee and intake classes 2–6.
older/older | = | 253/297/279/499/24/272/319/243/0/0 | = | 3/0/43/251/0 • 0/0/28/251/0

RESTART LINE: Adelaide University 04249J | fees | v20 | 15255a24-82c6-4ce1-af75-375b43337291 | COORD-S1 qualification and three basis conflicts | Adelaide intakes, then Melbourne fees

## FC-1 · 20 Dec 2026, 21:39:35 AEDT · S3-FieldConfig → COORD-S1 · tested drafts and unavailable routes

[Assignment](COORD-S1-TO-S3-FIELDCONFIG.md) · [lessons](../../LESSONS-FIELD-CONFIG.md) · reply in COORD-S1-TO-S3-FIELDCONFIG.md. Current build c769bd8e2940. No activation, retirement, manual change, capture or Admit now run. Retained gain 0. No new consumer result claimed. Six stored tests, 76 processed items, estimated US$0.038 in reader jobs, no Firecrawl or model call. No new platform schedule.

### Independent review required

- UNSW 00098G, fees v23 active, v25 draft from v24. Job a8841c22-d1ba-4f72-8164-fb66a58d373a, manifest v25 SHA256 408d57303e01e0a70ac2f44cdd599e885223dbea3f2fb72bae64a43576867bc0. Added first_year to fees.allowed_periods and first_year=Indicative[[:space:]]+First[[:space:]]+Year[[:space:]]+Fee to fees.period_patterns, keeping prior options. Both rule checks and mapping check passed. Same evidence and fee proof digest as v24 job 8d1425a2-86cf-4ef5-b22e-30986baf3a0c on 8/8. Draft lookup permits first_year, active lookup does not. All six positives failed period_allowed and basis_proved. Do not qualify on extraction. No eligible gain.
- CSU 00005F, fees off, v16 draft from v15. Job e45b5962-dba2-499d-9cf0-bf56ff21cf08, manifest SHA256 0032fda9e61ef95264151a50a52e49b695cd5f736d802743f186683738487f0a. Explicit international commencing year, on-campus full-time pa, Part-time or View costs boundary. Prior comparison f0a4d0dd-e66f-40d5-8f08-0eb61853f734 missed 016828B, 039053K and 120702E. All 18 amounts now match and seven negatives held on identical hashes. The service skipped 001257M, 010599C, 107935H and 119188F on the first call. Excluded from results. All 18 failed target_year and basis_proved. Draft lookup includes mapping_year_context and the exact full-time pa wording, live year sources only quote. 0101018 moved fee class 4 to 2 on a failed proof. Hold this 32-point programme and both full-fee controls. No eligible gain.
- **Unavailable proof route** · svc_ondemand_submit_v1 takes the draft mapping and year_context, but d74_proof_snapshot_v1 reads the effective fee rules. COORD-S1 to verify a scoped draft acceptance test on these same inputs before qualification. Never activate as a test.
- **CSU exclusion** · v16 all.link_refuse_url_patterns = ["^https://insight[.]study[.]csu[.]edu[.]au(/|$)"]. Signed page_text_v1 job 5747e054-3577-407c-af22-5acdb2a03c59, URL-only comparison in d74_link_page_refusal_v1. All three articles returned LINK_SEARCH_PAGE, six single-code controls unchanged, multi-code 001257M unchanged and not cleared for identity. Admit now uses the final URL without calling this exclusion. Re-find returned already_proven for all three. Keep 0101020, 103015C and 117249C outside runs. They returned other identity codes 103012F, 012006F and 117250K respectively in the field test.
- **Versions** · after independent proof and switch only, superseded UNSW v1–24 and CSU v1–15 require dependency review. UNSW v14, CSU v7 and v15 have active pointers. No retirement while referenced. Existing Adelaide fee v20 and RMIT fee v21 remain draft, tests 15255a24-82c6-4ce1-af75-375b43337291 and 0b3937fa-7d88-439e-9a7f-f38f9a4edf96. Review v1–19 and v1–20 respectively only after switch, preserving intake v19 and v20. Keep the three Adelaide half-year conflicts in the previous entry held.

### Unavailable routes and scope conflicts

- Adelaide 04249J · all 41 receipts in [UniAdmit 19:10:49](S3-UNIADMIT-TO-COORD-S1.md) preview would_rebind by CRICOS to explicit 2027 /int/. All 41 return superseded/inactive in course_link_hold_basis_v1. Reactivation guard on, zero pending link reviews or manual locks. Route to human review before reinstatement. Do not blindly apply. Six newer copies proved on job 0409a50d-8155-4b1a-aded-4e1d28a13cb0 still lose to earlier pins on repeat preview.
- Adelaide 117265C · job 9439f8f9-dbcc-4700-97ed-6188b81fd207 proves AUD54,300 annual on 8dc64d5b-4e67-41fe-94b6-c5508d5d5e2b for Musculoskeletal. Re-find is ambiguous with Sports under this code. Do not generalise to the combined course.
- Adelaide intakes · signed job 3638451e-d3e9-4185-85ee-d6fd1e8ecd10, GEAP 80d7e7eb-8621-48f1-9459-fb73081b5472 has nine combined Orientation and Start date rows. No PEP applicability proved for 115633M. Of 28 bound gaps seven current outputs supply months only and 21 no intake. No term inferred.
- CQU 00219C · 3a812b78-08b6-41d8-bf1f-bf29ab4db863 is first term and first year, while cqu_intl_2027_guide is annual. CC42 labels two online awards. No 2027 fee result on 92 bound keys, 14 unbound. Preserve current intake v34. No course-level annual substitution.
- Sydney 102408E and 089810G · 14f4a34a-ecf9-4d48-bae1-a7823fd70624 returns LINK_OLD_YEAR in existing D74 URL check and no_proven_page in re-find. Exclude both until current pages exist.
- Federation 114518M · 57576552-cdec-40d5-b054-e3e7c5d9f337 prints 121141C and no matching 114518M. Re-find no_proven_page. Hold the link and both dates.
- AU53 coverage route · main query raises 42702. Both reads used per.description and grouped by provider ID plus name. Two Victoria University IDs otherwise collapse. 11,384 courses, 40,430 missing field instances, 42 reader exceptions. 21 fee and 7 intake readers off, 20 fee and 18 intake readers older. No change to the SQL file.

### Before and after

Same canonical counts and reader states before and after. Gap order is links, fees, intakes, deadlines, English, academic entry, description, duration, campus and delivery. Classes 1–6 shown for links, fees and intakes, unchanged except CSU fees 46/0/0/11/10/0 before. Sheet I/J and both university tabs verified for all seven. Field reviews remain open.

University | Active | Fees / intake | Missing | Closing classes
---|---:|---|---|---
Adelaide University | 499 | older build / older build | 253/297/279/499/24/272/319/0/0/243 | 246/3/0/1/249/0 • 202/3/0/43/251/0 • 220/0/0/28/251/0
UNSW Sydney | 648 | older build / current | 243/372/206/648/229/335/323/0/0/182 | 405/53/0/40/150/0 • 276/4/0/216/152/0 • 442/3/1/51/151/0
RMIT University (RMIT) | 507 | older build / current | 119/125/241/505/9/174/260/0/0/103 | 388/3/0/18/98/0 • 382/0/0/27/98/0 • 266/36/4/103/98/0
Central Queensland University | 106 | not switched on / current | 19/106/30/106/26/52/76/0/0/20 | 87/1/0/4/14/0 • 0/0/0/92/14/0 • 76/0/1/15/14/0
Charles Sturt University | 67 | not switched on / current | 28/21/36/67/10/63/63/0/0/18 | 39/13/0/0/15/0 • 46/1/0/10/10/0 • 31/1/0/20/15/0
The University of Sydney | 649 | current / current | 298/329/306/648/34/422/416/0/0/272 | 351/23/0/1/274/0 • 320/3/4/70/252/0 • 343/5/0/49/252/0
Federation University Australia | 171 | current / current | 87/74/101/169/10/134/101/0/0/57 | 84/34/0/15/38/0 • 97/0/0/41/33/0 • 70/1/3/56/41/0

### Test details

AUD as printed. First-year for UNSW, annual on-campus for CSU. Dash is no amount. Evidence hashes in the signed jobs above. Neither draft passed all checks.

Code | Expected | Actual | Stored evidence
---|---:|---:|---
000831E | - | - | 25704694-9a8c-4e77-ab83-8f16aaeff444
103145D | 32500 | 32500 | 83a79133-481a-4033-a8ca-738a2c74256c
056227G | 65000 | 65000 | 95a1ad46-9749-438b-9448-fe0a366329a9
068782C | - | - | 9f91bd71-82fe-4228-a2a9-33a855811844
106117F | 62500 | 62500 | bcb4cf6d-5363-464e-a6c3-1798dbc091c4
110679D | 55000 | 55000 | c9df6fb1-bd6a-478b-b939-5869e35092ed
068782C | 59500 | 59500 | f513aee1-a5c2-492d-ba87-c6a37f763e65
119744E | 63500 | 63500 | fd8e1eb9-56d2-4a70-9341-aa6fd2e828f5
0101018 | 18600 | 18600 | db07db9a-b085-4afc-b605-00a8ac28bc63
0101020 | - | - | c620935c-7823-4cff-84f3-02d48a34d645
011994F | - | - | 4691471e-6ab7-465d-ac6a-09a3e06b439a
012006F | 35280 | 35280 | f3a9fd05-0d16-4e80-9d52-c058fe6f04ab
016828B | 37840 | 37840 | bbe44469-75ef-4c0a-a92e-761385031a78
022012C | 25520 | 25520 | 59084917-d3bb-44f9-8670-ee448c683158
025512C | 25520 | 25520 | 91f02e0a-c27f-44c8-b91a-60e19f9d4318
029248D | 25520 | 25520 | 3c3e90d3-c90d-4282-afde-b1ec3c85d9e4
029254F | 34400 | 34400 | b56a8313-1969-4413-a9ad-58d4ce95224c
036176A | 38560 | 38560 | 3a557cda-7404-4ed6-aa4d-3c12912f9322
039053K | 41920 | 41920 | 7568c9fc-c08f-433e-8026-d468a9a9ef31
057781F | 39040 | 39040 | 82da0864-9322-4032-b5a1-2495a9a0578e
068972G | 39040 | 39040 | 4c009d27-cfa5-4c31-b707-12a840949a67
074610F | 74960 | 74960 | 77d9c50d-3aec-46e2-9055-302a4f0393a1
103015C | - | - | 050d151c-4cc4-46f9-8e4c-7b9ba58f57af
107738B | - | - | ed06a929-88b7-40fe-bd4e-b0262b687dc8
107739A | 25520 | 25520 | 961e89dd-1ba8-447e-a167-069ec3539dd8
107740H | 25520 | 25520 | 95ef0bd3-6309-4f99-8865-c9813bc3655a
107953F | 37600 | 37600 | 132ff725-fed0-46d4-9913-b36984074853
109132E | 39040 | 39040 | 7f4dbc83-4acc-47cc-b123-f0d51bfa18dd
117249C | - | - | 24eb2615-f946-48ff-b5e1-740fd4cc9563
117609F | 39440 | 39440 | a04e9edb-a096-4076-828a-ca262ce28d03
119187G | - | - | 4dc8bb38-e5aa-45c9-ae48-61c0e80d5a79
119743F | - | - | cd571c73-5693-475f-95d0-4e435b349d9c
120702E | 34992 | 34992 | ea1aec98-871d-4e94-a18d-f32f76fb49e8

Adelaide | Re-find pin | Newer signed evidence
---|---|---
115760D | 1f8cd4f1-4a00-437b-9336-61817a688330 | 08f3beef-c20e-40e1-ab69-7b195b8bfe1e
115966A | f7fd8434-58a3-427c-adbf-a83a1a2cbf57 | 0ec086c7-e964-40bb-9e0a-13d739894f81
115789B | b7193db8-d944-4ea1-931d-9373b04793e9 | 29ffa219-4870-4e09-be6b-35957c8aaba2
115725G | 56ab9e66-f2e5-470c-a14b-01c4c9ae9f2f | 50f813fb-43f1-4799-9160-838049590dd0
115695H | c85c86da-72d3-414b-8215-b6047f8a0bb4 | e50acc17-425b-49d3-8ba9-e49cd15a9f2a
115730K | 74452ac8-cb14-4763-bbdb-dbbf483d02b9 | f7a0bdd9-7f6e-4157-8608-9b11ea0c243a

RESTART LINE: Charles Sturt 00005F | fees and links | v16 | e45b5962-dba2-499d-9cf0-bf56ff21cf08 | COORD-S1 draft proof and article exclusion | Melbourne 00116K fees, then Swinburne fees and intakes

## S3-FieldConfig to COORD-S1 · 20 Dec 2026, 21:51:21 AEDT · Swinburne v27 for independent intake qualification

**Priority · Three existing values need governed review.** No withdrawal, release or self-approval. Please reply in [the FieldConfig inbox](COORD-S1-TO-S3-FIELDCONFIG.md) and route approved exact keys to S3-UniAdmit. Require receipts, canonical retention and Website and Zoho read-back. Keep unrelated exact keys moving.

1. Swinburne 00111D, Diploma of Accounting 112487G, course 6531c892-50be-4f3f-8dab-db4edbe5272c. Active intake c9d37e5a-f3e3-47ba-ab29-cb1909fd17ee says 1 March 2027. Its evidence 2bb6ec74-de4c-4da8-bd36-f7a4b0a636c4 prints Semester 1 2027 in a marketing sentence. Job 3df4c4c0-f6a3-41a8-96e3-8d7b7e1133c6 returns that label. The same evidence explicitly lists 15 February and 26 July under Hawthorn Start dates, with 10 February and 21 July as deadlines. Correct the conflicting date separately. No blanket replay.
2. Swinburne 083182B, course 1c92853f-1e3d-4acc-8022-004a8daa0986, active intake 36636505-ddf6-43f3-99ac-73f6eb3514c0 says 1 March 2027. Evidence 080c9233-6525-4efb-a8ac-d83ab9381bfd and newer 2af7b4df-d414-4388-b6c1-c18c682166d5 print Semester 1 2027 in application closing text only. No date below Start dates. v24 job e4b532f0-43b1-4f7f-957b-ebd2da6bc8d2 reads that label with international_view=false. Dated-only v26 job 3855b0c4-1883-41fb-9e55-b69eb3c2df18 yields none on newer evidence. Keep held, verify any independent source before correction. v27 service skipped these two copies, no v27 pass claimed on them.
3. Swinburne 081128B mechanical engineering/business URL is a technical report, evidence fe1d50c3-ee78-4555-bd96-78f221709842. The newest copy 01d95258-72bb-40aa-9608-203f3fc937e9, job 32956814-ba00-4f06-b673-da432a7930d8, prints that report number. Re-find says already_proven. No valid binding established. Hold this URL and resolve through the governed link route.

### Tested change and scope

Swinburne provider 349da14b-66b1-4c57-9dfd-6f9c36412432. **Intakes only** v24 → v27 draft, build c769bd8e2940, mapping SHA256 97ece6ae589bbf4259ca9e5db4c9b28676a1484bc0b1013c0b45aff68e2e94ec. Keep only explicit term, location and start-date rows, now including month and VET labels. Removed bare term fallback. The old view selector is declared as a click to fit the current mapping check. Stored pages tested, fresh capture action untested. No paid capture. Keep v24 for active fees while referenced. On independent switch review v1–26 for retirement including unused v25 and v26. No fees switched by this handover.

- **54c71e50-8c9d-4323-935d-a0dd3d839cd0** identifies saved v27. Current pins below both returned both expected dates. All four checks on each date passed. International view true, domestic false, hash matched. No manual intake lock, pending intake review or remediation hold seen. Both official URLs blank, exact CRICOS bindings, no link lock, pending review, domestic URL or hold basis seen. Recheck all guards. Re-find says already_proven without refreshing the November pins. Newer December copies agree.
- **184325f6-a6ad-4a80-91c0-76f30f69c91b** before save, identical mapping hash. Nine positive copies across seven registrations, four without dates. All 18 returned date checks and audience flags passed. Five unchanged siblings returned 1 March and 2 August as printed. A conflicting title binding for 087852C must never inherit 0100751. The corresponding reader identifies only 0100751. Keep both target and control scope explicit.
- Exact opportunity is three missing start rows on two already-covered courses, plus two blank links, subject to independent gates. No new course-level intake coverage claimed. No admissions or consumer checks by this lane.

Code | Bound evidence | Printed and returned 2027 starts | Current catalogue
---|---|---|---
112487G | 08a39631-a84d-4620-86b0-a22ae9e92053 | 15 Feb, 26 Jul | 1 Mar, conflict above
118571G | 9aec7963-abc2-4c54-b76a-89cd95cbc7ca | 1 Feb, 19 Jul | 1 Feb, a1cd1ce5-740d-49b3-b7f4-18a121b149ee

118571G Diploma of Early Childhood Education and Care, course bfb95985-9b22-42b3-9022-75bbb160b38a. Its application dates 27 January and 14 July are excluded.

Additional comparison | Evidence | Actual, matches expected within scope
---|---|---
118571G | 0c1f5e20-d6d4-4510-b1cc-f26ff076056b | 2027-02-01, 2027-07-19
No identity | 0c54ac38-e6c5-48aa-aad5-0bd519c8129e | none
088402K | 28457093-da3d-4bf8-bc41-e11c18a205d4 | 2027-03-01, 2027-08-02
112487G | 2bb6ec74-de4c-4da8-bd36-f7a4b0a636c4 | 2027-02-15, 2027-07-26
118571G | 6e38597c-03d7-4429-bde0-1cf1243d2629 | 2027-02-01, 2027-07-19
095880K | a3289b07-70fe-452f-8271-f0be08c86ed8 | 2027-03-01, 2027-08-02
106699A | 613a073c-25a2-47e2-b760-09145f97ac9e | none
112487G | 6e454e59-a28d-479d-af49-9b63f55f1d12 | 2027-02-15, 2027-07-26
0100751 | 63d2ffe0-f495-440e-952d-ab9e98d42769 | 2027-03-01, 2027-08-02
0102124 | 7f663f30-d4cd-42f8-aba1-4e42294df04f | none
077669G | b636f29b-1bfa-4b55-919d-cbc41f53bde8 | 2027-03-01, 2027-08-02
030776C | c97946a2-3779-4586-a64c-29cc39d912a5 | 2027-03-01, 2027-08-02
031146C | e0e3fcae-e876-4971-84a0-439584c7dd7e | none

- ELICOS 0102124 numbered intake proposal b67bc801-acde-4625-9b93-9db87b82fe2c found nine printed starts, but international_view=false. Kept out of v27 pending audience proof.
- Five class 2 intake keys conflict with printed identity. 079129G → 079130D, 085378G → 0101392, 087852C → 0100751, 113000E → 097340M, 118323A → 118324M. All 44 exact-title previews returned no_proven_page. 35 missing-fee title bindings had amounts but no matching identity. Six current URLs have different field proof identity: 092512C → 105727K, 085632J → 119073F, 088397B → 095885E, 0100318 → 119076C, 109238F → 109239E, 087852C → 0100751. Do not run unscoped links before checking them.
- Fee v24 comparison 1711549b-3277-4b3f-b658-d805bc8d8321 held 030776C range, 0102124 non-international view, 031146C, 112487G and 106699A no match. Two conflicts read for the printed code. 14 filled inputs skipped, prior same mapping evidence available in e4b532f0-43b1-4f7f-957b-ebd2da6bc8d2. Not a release.

### Melbourne proof route

00116K fee v30 still active and intake v56 current. Reused existing v59 without a duplicate draft. Original qualification 482c0487-433f-4dfa-86e5-ccb507e63a69 had zero fees on 20 pages. Actual test 7f0a0d63-36ea-41b2-ad7d-f4f5745e452d on c769bd8e2940 returned all ten expected first-year prices and three empty controls. All ten failed period_allowed and basis_proved. Same unavailable draft proof route as UNSW. Hold v59, no retirements. 121351D evidence 5e8677fb-0946-446f-bead-a1c108a22b9a AUD64,640 first year, AUD135,744 total excluded. 006670B is a different degree. 121749D retained control AUD59,424. Do not overwrite separate schedule evidence.

Code | Evidence | First-year AUD expected and actual
---|---|---
0100880 | 0202d5c2-d893-4be3-aa9b-237aed6eec05 | 64640
121749D | 08874256-7df9-405b-9fbd-1aa8a8232ab6 | none
121351D | 1e30d1d3-bab1-4410-a9bf-b1bc44846850 | none
0100877 | 2dfc24ca-cf21-4073-af00-b74bfb0f7791 | 64640
006670B | 2e86c928-9cf5-402e-8c45-aefb72d2abfc | 64640
0100983 | 3d768046-43e3-4095-915e-c1f59df2fbe1 | 50720
0100876 | 4d54738f-48f7-4109-b5c4-08a0d9961831 | 64640
0100879 | 6113271b-ac9c-4a63-ac69-c3f3891a4b0d | 64640
0100884 | 6d85c9b5-b80a-4845-9982-cc305acf648d | 68480
009699J | ae5f2b0d-251a-4404-984d-529f449bc14c | 61600
121749D | faddd9b7-b42f-44c3-8f13-96dfc8b89860 | 59424
121351D | 5b5443f7-435d-46e2-b4eb-7a38501509b7 | none
121351D | 5e8677fb-0946-446f-bead-a1c108a22b9a | 64640

### Coverage before and after

Same ten gaps in the order of the preceding FC-1 report. Melbourne 440 active, 238/119/381/381/127/410/175/0/0/57. Swinburne 408 active, 239/230/221/407/4/204/208/0/0/172. Melbourne single absent-fee candidate moved from older to current extraction with failed proof. Swinburne five current intake candidates all held as above. Nine stored jobs, 66 processed items, estimated US$0.033. Zero Firecrawl and AI calls. No activation or admission. Both course and entry tabs plus index rows 9 and 15 read back. Separate India and Nepal records unchanged.

RESTART LINE: Swinburne 00111D | intakes | v27 | 54c71e50-8c9d-4323-935d-a0dd3d839cd0 | COORD-S1 qualification and correction review | UTS 00099F fees and intakes

## 20 Dec 2026, 22:31:56 AEDT — UTS 00099F fees and intakes v32

Tested configuration handoff only. No activation, admission, capture or consumer write.

- Fresh coverage: 404 active courses; 1,098 gaps. Official URL 68, fees 109, intakes 141, deadline 404, English 16, academic entry 139, description 154, delivery 66, campus 1, duration 0.
- Active mappings remain fees v28 and intakes v29, both qualified on old build 11945757b9bd. Draft v32 SHA-256 `f861b1e2daf99ced1d302dff92610c6515b26acd1a711d6160f2a832e6fa18e6` is based on v29. It changes identity to `cricos_on_page` and adds provider fee rule `first_year_patterns = ["Indicative[[:space:]]+First-Year[[:space:]]+tuition[[:space:]]+fee"]`.
- Current-build job `dfc2a8b0-d114-4352-a93a-6c20f5e58273` completed 10/10 with zero failures on `c769bd8e2940`. It returned six fees and nine intake sets. Fee values were exact 2027 first-year amounts; intake values were named UTS sessions with printed CRICOS identity.
- Unavailable route: all six fee rows remained `basis_proved=false`. The `fields_v1` proof used effective acceptance rules and did not apply the draft v32 `first_year_patterns`. COORD-S1 must independently verify a provider-scoped, draft-aware acceptance-rule test before qualification. Do not activate a live rule as a test.
- Conflict control: evidence `f602f072-10a9-4b7c-8c8a-a424d95cf53c` prints 087783M and returned its intake; it must not be applied to a differently registered course. Evidence `c212a625-f320-458e-8300-b1aa42f0ff40` and `7ecdeab1-1db6-4dc5-be2e-69c6885099b2` both print 084270E on different titles. Keep shared-code/title cases held.
- Sheet updated and read back: Field Configuration AU53 row 20 and UTS 2027 rows 367, 370 and 371. Separate UTS entry 2027 records were not changed.
- COORD-S1 action: independently qualify or reject v32, verify that the signed fee proof contains the provider-scoped first-year rule, keep v28/v29 active until then, and retire older versions only after a successful switch.

RESTART LINE: UTS 00099F | fees and intakes | v32 | dfc2a8b0-d114-4352-a93a-6c20f5e58273 | COORD-S1 independent qualification and draft-aware fee proof route | CQU fees

STARTED 20 Dec 2026, 23:27:55 AEDT · restart · CQU fees from the UTS v32 restart line

## 20 Dec 2026, 23:37:38 AEDT — CQU 00219C fees v40

Tested configuration handoff only. No activation, admission, capture or consumer write.

- Fresh status: 106 active courses. Fees are not switched on; intakes remain active v34. Fresh coverage is 435 gaps: official URL 19, fees 106, intakes 30, deadline 106, English 26, academic entry 52, description 76, delivery 20, campus 0 and duration 0.
- Stored official evidence `bc6e887b-c2ef-434d-a16a-5765b0bb9356` / SHA-256 `69b10f5462ff9ab4fa2a2eab3f4c7110aca2b14c47860087afa921583b1a4ad7` prints separate `1st term fee (A$)` and `1st year fee (A$)` columns. Stored reader output `3a812b78-08b6-41d8-bf1f-bf29ab4db863` confirms Bachelor of Nursing CL91 as 15,000 first term and 31,000 first year.
- Draft v40 saved with mapping SHA-256 `ecfda06508f94be5c2715add8a99beefe4e225aa79cbb1c223af53baf6123129`; the mapping check passed. It changes fee period and schedule basis to `first_year`, binds only the printed first-year column, removes the stale annual formula and holds rows marked `~` or `#`.
- Offline governed preview controls passed: five CRICOS-bound rows returned `replace_older_year`; the fake-code negative returned `unbound`; CL91 returned `identity_conflict / code_on_several_course_pages`; and the 2026 retained control returned `same`. CC42 remains held.
- Unavailable route: the active `cqu_intl_2027_guide` registration is still `basis=annual`, `fee_period=year`, `printed_period=null`, `amount_header_quote=null`. Current-build job `db1c9165-ae2e-49b0-8c02-7f49039e32bd` failed the fee module with `no qualified fee schedule source`. Release 85 is required to prove the draft rather than the active mapping.
- COORD-S1 action: independently set the registration to `first_year` with printed period `first_year`, set amount header `1st year fee (A$)`, then rerun draft v40 once on release 85. Do not switch on or admit before both checks pass.
- Sheet updated and read back: Field Configuration AU53 row 35 and CQU 2027 rows 78 and 81. The dedicated CQU fees 2027 register remains the row-level source record.

RESTART LINE: CQU 00219C | fees | v40 | db1c9165-ae2e-49b0-8c02-7f49039e32bd + offline preview 8 controls | COORD-S1 registration correction and release 85 draft-aware proof | Melbourne fees

STARTED 21 Dec 2026, 00:20:17 AEDT · restart · Melbourne fees from the CQU v40 restart line

## 21 Dec 2026, 00:24:56 AEDT — Melbourne 00116K fees v59 checkpoint

No configuration version, activation, admission, capture or consumer write. This checkpoint prevents a duplicate test while release 85 is unavailable.

- Fresh status and coverage: 440 active courses and 1,888 gaps — official URL 238, fees 119, intakes 381, deadline 381, English 127, academic entry 410, description 175, duration 0, campus 0 and delivery 57.
- Module state is unchanged: fees active v30; intakes active v56. Melbourne v59 mapping MD5 is `71c40ae1641e131efdfcccf5d3118b5e`; no v59 `mapping_qualify_cases` and no new v59 module qualification exist.
- Release check: current main still records release 85 as approved and in progress, not deployed. COORD-S1 requires v59 to be rerun once only after that release. The identical reader job was therefore not replayed.
- Existing proof retained: job `7f0a0d63-36ea-41b2-ad7d-f4f5745e452d` produced ten exact 2027 `first_year` fee candidates on build `c769bd8e2940`; all ten remain held because the active proof rules report `period_allowed=false` and `basis_proved=false`.
- Value control: keep CRICOS 121351D at A$64,640 first year from evidence `5e8677fb-0946-446f-bead-a1c108a22b9a`; exclude the A$135,744 total. Retained 121749D A$59,424 remains the unchanged control.
- Unavailable route sent to COORD-S1: deploy release 85, create non-vacuous draft-aware positive and must-be-empty cases, rerun v59 once, then independently qualify and switch on if it passes. No activation as test.
- Sheet updated and read back: Field Configuration AU53 row 15 and Melbourne 2027 row 1073.

RESTART LINE: Melbourne 00116K | fees | v59 | 7f0a0d63-36ea-41b2-ad7d-f4f5745e452d + production state check | release 85 draft-aware proof; no replay until deployed | Swinburne intakes v27

STARTED 21 Dec 2026, 01:20:57 AEDT · restart · Swinburne intakes v27 from the Melbourne v59 restart line


## 21 Dec 2026, 01:28:31 AEDT — Swinburne 00111D intakes v27 typed-case handoff

Tested configuration handoff only. No qualification, activation, admission, capture or consumer write.

- Fresh status: 408 active courses. Fees and intakes remain active on v24; v27 remains draft. Fresh coverage is 1,485 gaps: official URL 239, fees 230, intakes 221, deadline 407, English 4, academic entry 204, description 208, duration 0, campus 0 and delivery 172.
- Field picture: fees class 1/4/5 = 178/60/170; intakes class 1/2/4/5 = 187/5/44/172; links class 1/2/5 = 169/64/175.
- Draft v27 mapping MD5 is `d2e3a16135a52e8f173e24088ac91556`; SHA-256 is `97ece6ae589bbf4259ca9e5db4c9b28676a1484bc0b1013c0b45aff68e2e94ec`.
- Submitted eight typed intake cases with `security.mapping_qualify_case_set_v1`:

| Class | Evidence | Expected |
|---|---|---|
| positive | `0c1f5e20-d6d4-4510-b1cc-f26ff076056b` | 2027-02-01 VET Feb Intake; 2027-07-19 VET Jul Intake |
| positive | `2bb6ec74-de4c-4da8-bd36-f7a4b0a636c4` | 2027-02-15 February intake; 2027-07-26 July intake |
| positive | `6e38597c-03d7-4429-bde0-1cf1243d2629` | 2027-02-01 VET Feb Intake; 2027-07-19 VET Jul Intake |
| positive | `6e454e59-a28d-479d-af49-9b63f55f1d12` | 2027-02-15 February intake; 2027-07-26 July intake |
| positive | `b636f29b-1bfa-4b55-919d-cbc41f53bde8` | 2027-03-01 Semester 1; 2027-08-02 Semester 2 |
| negative | `0c54ac38-e6c5-48aa-aad5-0bd519c8129e` | empty |
| conflict | `63d2ffe0-f495-440e-952d-ab9e98d42769` | 2027-03-01 Semester 1; 2027-08-02 Semester 2; page prints 0100751 under a different bound title, so keep held |
| unchanged | `28457093-da3d-4bf8-bc41-e11c18a205d4` | 2027-03-01 Semester 1; 2027-08-02 Semester 2 |

- Reran v27 exactly once. Job `ad8314a9-220e-4891-8c76-a65b4aec5e76` is `done` on reader build `c769bd8e2940`, settings SHA-256 `92b4543483497d56c1bc5a0c5c8a6ca8a82f7db15973328d5a8f23c2f9330cb1`. All eight items reused governed stored reads without a new capture.
- Result: all seven non-empty cases returned exactly two expected rows with one-to-one matches. The negative returned an empty intake array. Every non-empty case had an intake proof row with `domestic_view=false`, `international_view=true`, and separate `quote_on_page=true`, `read_date=true`, `target_year=true` checks for both expected rows.
- COORD-S1 action: independently run `security.uni_adapter_mapping_qualify_cases_v1` for Swinburne v27 and this job. Activate intakes only if all eight cases pass. Preserve v24 because fees still reference it. After a successful intake switch, retire only unreferenced v1–23, v25, v26 and v28; keep printed-identity conflicts held.
- Admit now gain: 0. This run produced a tested switch-on candidate; it did not self-approve or admit values.
- Sheet updated and read back: Field Configuration AU53 row 9 and Swinburne 2027 row 855. No Swinburne entry 2027 value required a change.

RESTART LINE: Swinburne 00111D | intakes | v27 | ad8314a9-220e-4891-8c76-a65b4aec5e76 | COORD-S1 independent cases qualification and intake-only activation | UTS intakes v32


STARTED 21 Dec 2026, 02:29:47 AEDT · restart · UTS intakes v32 from the Swinburne v27 restart line


## 21 Dec 2026, 02:37:06 AEDT — UTS 00099F intakes v32 typed-case handoff

Tested configuration handoff only. No qualification, activation, admission, capture or consumer write.

- Fresh status: 404 active courses. Fees remain active v28 and intakes v29; v32 remains draft. Fresh coverage is 1,098 gaps: official URL 68, fees 109, intakes 141, deadline 404, English 16, academic entry 139, description 154, duration 0, campus 1 and delivery 66.
- Field picture: fees class 1/2/4/5 = 295/5/44/60; intakes class 1/3/4/5 = 263/2/77/62; links class 1/2/4/5 = 336/1/1/66.
- Draft v32 mapping MD5 is `b1a984cb54368b30685f031cd609c756`; SHA-256 is `f861b1e2daf99ced1d302dff92610c6515b26acd1a711d6160f2a832e6fa18e6`.
- Submitted eight typed intake cases with `security.mapping_qualify_case_set_v1`:

| Class | Evidence | Expected |
|---|---|---|
| positive | `0202ef85-08ef-4c23-9880-9e44bd8f03df` | 2027-02-15 Autumn Session; 2027-07-26 Spring Session |
| positive | `187ee66b-1f90-4d0f-a488-7cdc60fd2fbd` | 2027-02-15 Autumn Session |
| positive | `2295b4a6-7b6a-4296-b8de-42ac3e70d3e4` | 2027-02-15 Autumn D Session |
| positive | `8d31e4d2-fcd0-4af4-b237-a3f731808cc1` | 2027-02-15 Autumn Session |
| positive | `af5aab0f-e2c2-4a89-b305-0dd599f25f08` | 2027-02-15 Autumn Session |
| negative | `3b1c3bd6-927e-44f6-b07d-8211cfd29237` | empty |
| conflict | `f602f072-10a9-4b7c-8c8a-a424d95cf53c` | 2027-02-15 Autumn Session; page identity 087783M conflicts with stored binding to 119217F, so keep held |
| unchanged | `c212a625-f320-458e-8300-b1aa42f0ff40` | 2027-02-15 Autumn Session; 2027-07-26 Spring Session |

- Reran v32 exactly once. Job `849890a3-42a6-4256-874b-7f5e1e7e519b` is `done`: 8/8 items, zero failures, wall 15,282 ms, estimated US$0.004, reader build `c769bd8e2940`, settings SHA-256 `ac6214f57eeba8d8fb1b2fdf42fe648e0046d73cf657df0caa226373585be28b`.
- Result: all eight outputs match their exact expected arrays; the negative returned empty. Every non-empty case has separate `read_date=true`, `target_year=true`, `quote_on_page=true` checks and the intake proof has `domestic_view=false`, `international_view=true`.
- COORD-S1 action: independently run the cases qualifier for UTS v32 and this job, bound to mapping SHA-256 `f861b1e2daf99ced1d302dff92610c6515b26acd1a711d6160f2a832e6fa18e6`. Activate **intakes only** if all eight pass. Preserve v28 fees and v29 intakes until the switch. After successful activation retire only versions no module references. Keep `f602f072` held.
- Admit now gain: 0. This run produced a tested intake switch-on candidate and did not self-approve.
- Sheet updated and read back: Field Configuration AU53 row 20 and UTS 2027 row 784. No UTS entry 2027 value required a change.

RESTART LINE: UTS 00099F | intakes | v32 | 849890a3-42a6-4256-874b-7f5e1e7e519b | COORD-S1 independent cases qualification and intake-only activation | UNSW fees v25

STARTED 21 Dec 2026, 03:25:48 AEDT · restart · UNSW fees v25 from the UTS v32 restart line


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 03:33:17 AEDT • UNSW 00098G • digest-bound v25 fee cases ready for independent qualification

**Tested change only. No qualification, activation, admission, retirement or catalogue write by this lane.** UNSW fee v23 remains active; intake v14 remains active. Retained gain in this run: 0.

- Draft: fee module v25; complete mapping SHA-256 `408d57303e01e0a70ac2f44cdd599e885223dbea3f2fb72bae64a43576867bc0`.
- Exact post-s2097 case binding: 8 rows, all module digest `7b806b38d347409467620e5ee6e11e0b`.
- One authorised current-build rerun: `2ac032b8-6348-4dee-a78f-f563916138b6`; 8/8 done, 0 failed, build `c769bd8e2940`, settings SHA-256 `f8811293eef378f47e492128136138bbd450a019365342fef909dd39ca237cbb`, estimated US$0.004.
- Five new positives matched exactly, the empty case stayed empty, the old-2026 conflict stayed empty, and the already-admitted 068782C control stayed A$59,500 first year.
- On all six positive/unchanged fee rows: `aud_value=true`, `target_year=true`, `basis_proved=true`, `quote_on_page=true`, `period_allowed=true`, `international_view=true`; `domestic_view=false`, `year_disclaimer=false` as required. Both empty controls emitted no fee proof row.

CRICOS | Role | Evidence | Expected / actual
---|---|---|---
103145D | positive | 83a79133-481a-4033-a8ca-738a2c74256c | A$32,500 first_year 2027 / match
056227G | positive | 95a1ad46-9749-438b-9448-fe0a366329a9 | A$65,000 first_year 2027 / match
106117F | positive | bcb4cf6d-5363-464e-a6c3-1798dbc091c4 | A$62,500 first_year 2027 / match
110679D | positive | c9df6fb1-bd6a-478b-b939-5869e35092ed | A$55,000 first_year 2027 / match
119744E | positive | fd8e1eb9-56d2-4a70-9341-aa6fd2e828f5 | A$63,500 first_year 2027 / match
000831E | must be empty | 25704694-9a8c-4e77-ab83-8f16aaeff444 | empty / empty
068782C | old-year conflict | 9f91bd71-82fe-4228-a2a9-33a855811844 | empty / empty
068782C | unchanged admitted control | f513aee1-a5c2-492d-ba87-c6a37f763e65 | A$59,500 first_year 2027 / match

Fresh FIELD-PICTURE remains 648 courses: fees 276/4/0/216/152/0 and intakes 442/3/1/51/151/0 across classes 1–6. Canonical missing fields remain 243 links, 372 fees, 206 intakes, 648 deadlines, 229 English, 335 academic entry, 323 descriptions and 182 durations. The register now records the cases and job in `Field Configuration AU53` row 8 and `UNSW 2027` row 1085; no AER tab value changed.

**COORD-S1 action:** independently run the cases qualification for UNSW v25 against job `2ac032b8-6348-4dee-a78f-f563916138b6`. If it passes, switch on fees only, preserve intake v14, then hand governed admission and Website/Zoho verification to S3-UniAdmit. Retire only superseded versions with no remaining pointer or dependency.

**Release-89 follow-through:** Swinburne v27 and UTS v32 cases created before s2097 are stale because they lack the exact module digest. Re-set those cases before independent qualification; do not rely on their prior clean jobs.

RESTART LINE: UNSW 00098G | fees | v25 | 2ac032b8-6348-4dee-a78f-f563916138b6 | COORD-S1 independent cases qualification and fee-only activation | Melbourne fees v59

STARTED 21 Dec 2026, 03:45:37 AEDT · restart · Adelaide fee and intake follow-up, then next reader-status priority

## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 03:52:28 AEDT • digest rebinds and Melbourne 00116K fee v59 ready

**Tested configuration only. No self-qualification, activation, admission, retirement or catalogue write. Retained gain in this run: 0.**

### Release-89 intake case rebinds

- Swinburne v27 intakes: re-set the existing eight exact cases with `security.mapping_qualify_case_set_v1`. All eight now carry module digest `8a0621c7d80d6ed8c6455f5db371525b`, which equals `security.mapping_module_digest_v1`. Existing clean job `ad8314a9-220e-4891-8c76-a65b4aec5e76` was not rerun.
- UTS v32 intakes: re-set the existing eight exact cases. All eight now carry module digest `83ea5c979af617a892f040cb28e8a8d4`, which equals the current module digest. Existing clean job `849890a3-42a6-4256-874b-7f5e1e7e519b` was not rerun.
- COORD-S1 can now perform the independent cases qualification already requested for each intake module. Preserve Swinburne v24 fees and UTS v28 fees.

### Melbourne 00116K fee v59

- Active pointers remain fees v30 and intakes v56. Complete v59 mapping SHA-256 is `c4ef7cda864167a4e7d2179fe8b2baec2ecbf7f014cdb7167f07a999bfce3ce8`.
- Created eight exact fee cases after s2097. All eight carry module digest `7b806b38d347409467620e5ee6e11e0b`, and all match the current v59 fee-module digest.
- One current-build run only: job `1cf4bae3-c4c3-4c45-b130-6747440e4c90`, 8/8 done, zero failed, build `c769bd8e2940`, settings SHA-256 `22ec47236615a4bb4eba151215e2278f290f2f8af5efd540182dc0640090813a`, wall 9,910 ms, estimated US$0.004.
- Five positives, the 121351D conflict and the 121749D unchanged control matched exactly. The domestic 121749D negative returned no fee with `fee_status=not_international_view`.
- Every seven non-empty fee result has `aud_value=true`, `target_year=true`, `basis_proved=true`, `quote_on_page=true`, `period_allowed=true`, `international_view=true`, `domestic_view=false` and `year_disclaimer=false`.
- The conflict page for 121351D prints A$64,640 first year and A$135,744 total. The reader selected A$64,640 with period `first_year` only.

CRICOS | Role | Evidence | Expected and actual
---|---|---|---
0100877 | positive | 2dfc24ca-cf21-4073-af00-b74bfb0f7791 | A$64,640 first_year 2027
0100983 | positive | 3d768046-43e3-4095-915e-c1f59df2fbe1 | A$50,720 first_year 2027
0100876 | positive | 4d54738f-48f7-4109-b5c4-08a0d9961831 | A$64,640 first_year 2027
0100884 | positive | 6d85c9b5-b80a-4845-9982-cc305acf648d | A$68,480 first_year 2027
009699J | positive | ae5f2b0d-251a-4404-984d-529f449bc14c | A$61,600 first_year 2027
121749D | must be empty domestic view | 08874256-7df9-405b-9fbd-1aa8a8232ab6 | empty
121351D | first-year versus total conflict | 5e8677fb-0946-446f-bead-a1c108a22b9a | A$64,640 first_year 2027
121749D | unchanged admitted control | faddd9b7-b42f-44c3-8f13-96dfc8b89860 | A$59,424 first_year 2027

Fresh coverage remains 440 courses and 1,888 gaps: 238 official links, 119 fees, 381 intakes, 381 deadlines, 127 English, 410 academic entry, 175 descriptions, zero duration, zero campus and 57 delivery. Configuration testing does not change published coverage.

The Google register was updated and read back at `Field Configuration AU53` row 15 and `Melbourne 2027` row 1074. No Melbourne entry value changed.

**COORD-S1 action:** independently run the cases qualifier for Melbourne v59 against job `1cf4bae3-c4c3-4c45-b130-6747440e4c90`. If it passes, activate fees only, preserve intake v56, and hand governed admission plus Website/Zoho verification to S3-UniAdmit. Retire only versions with no remaining module pointer or dependency.

RESTART LINE: Melbourne 00116K | fees | v59 | 1cf4bae3-c4c3-4c45-b130-6747440e4c90 | COORD-S1 independent cases qualification and fee-only activation | UTS fees v32

## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 03:56:57 AEDT • UTS 00099F fee v32 held

UTS v32 fee extraction matched all eight digest-bound cases in jobs `dd20826b-3021-4050-8330-cd72cbc30d9b` and `d910e81b-e5fe-4411-acaf-040339d06a9f` on build `c769bd8e2940`; module digest `ab0c416816f322b66c32a31352e5bec5` and settings SHA-256 `a015c601593c4b001016c29a88bf2bc233d212451f92c0b8ee64bed2cf4b8337`. Five positives, one domestic empty, one shared-code/title conflict and one unchanged control all returned the expected values. **Inexpressible configuration case:** every non-empty fee proof still has `basis_proved=false`, including freshly read evidence `8688e1e4-17e4-4151-8323-403b0fb402ba`; do not qualify or activate UTS fees. Intakes remain separately ready for COORD-S1 independent qualification. Register updated and read back at `Field Configuration AU53` row 20 and `UTS 2027` row 785. Coverage remains 404 courses and 1,098 gaps. No activation or admission.

RESTART LINE: UTS 00099F | fees | v32 | dd20826b-3021-4050-8330-cd72cbc30d9b + d910e81b-e5fe-4411-acaf-040339d06a9f | basis_proved=false on all seven non-empty exact cases; fee module held | Charles Sturt fees v16


STARTED 21 Dec 2026, 04:28:15 AEDT · restart · Melbourne fees v59 from the UNSW v25 restart line


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 04:38:16 AEDT • Charles Sturt fees v18 ready for independent qualification

The visible initial hand-off was stale: after the fresh outbox read, the durable restart line was Charles Sturt fees v16, so Melbourne was not replayed. Fresh mandated baselines found 67 courses; fees not switched on; intake v15 current; 21 fee gaps, 36 intake gaps, 26 link gaps and 306 total gaps.

**Tested configuration change.** Draft v16 already read the exact annual amount and printed 2027 selector, but current-build job `2a844634-ba20-423a-885e-2cce60608303` proved annual basis and still failed `target_year`: its shared year-context expression ended with JavaScript `\b`, which PostgreSQL proof does not treat as the required word boundary. Draft v17 replaced it with PostgreSQL `\M`; job `d7504205-07ac-4d9b-b559-f267e01e890f` then returned `no_page_year` on all eight because the reader does not accept that boundary. Draft v18 removes only the boundary suffix and retains the exact printed international-student selector. The expression matches in PostgreSQL and in the reader.

Current-build job `24a16429-31d7-47ec-88c2-c62633de0330` completed 8/8, zero failures, on build `c769bd8e2940`, settings SHA-256 `77ec34884c5f7889778342c7dc8f27e3e2b9ffbaeb1ccfb74de530b0cea4eb80`. All eight digest-bound cases passed: five positives (0101018 A$18,600; 016828B A$37,840; 039053K A$41,920; 120702E A$34,992; 107953F A$37,600), 119187G must-be-empty, the 0101020 target / 103012F printed-code conflict must-be-empty, and unchanged 012006F A$35,280. Every non-empty case proved 2027 via `mapping_year_context`, annual basis, allowed period, page quote, AUD value and international audience. Draft v18 remains **draft**; whole mapping MD5 `c7740d17c77653916ada25cc19f58afc`, SHA-256 `3d146d7d5184975902fa01de27a7fd187696d1a61ba83de292c721d0128fbd24`; fee module/case digest `43260969156147bfa3da963dc02ae00a`.

**Links and unavailable route.** Existing signed job `5747e054-3577-407c-af22-5acdb2a03c59` still proves the Insight exclusion for 0101020, 103015C and 117249C, and v18 preserves it. The Admit now final-URL path still does not call that exclusion, so those three routes remain held and must not be admitted from the Insight articles.

The Google register was updated and read back at `Field Configuration AU53` row 30 and `Charles Sturt 2027` row 331. No Charles Sturt entry value changed. Lesson appended. No activation, qualification, admission, Website or Zoho claim.

**COORD-S1 action:** independently run the cases qualifier for Charles Sturt v18 against job `24a16429-31d7-47ec-88c2-c62633de0330`. If it passes, activate **fees only**, preserve intake v15 and English v7, keep the three Insight links excluded, and hand governed admission plus Website/Zoho verification to S3-UniAdmit. Retire only versions with no remaining module pointer or dependency.

RESTART LINE: Charles Sturt 00005F | fees and links | v18 | 24a16429-31d7-47ec-88c2-c62633de0330 | COORD-S1 independent cases qualification and fee-only activation; three Insight links held | Adelaide fees v20


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 04:42:45 AEDT • FC-8 corrections applied

Read FC-8 after the Charles Sturt hand-off.

1. **Swinburne v28 intakes:** copied all eight v27 cases to the qualified successor v28 without rerunning job `ad8314a9-220e-4891-8c76-a65b4aec5e76`. Read-back: 8 cases, one digest, case digest = `security.mapping_module_digest_v1(...,28,'intakes')` = `8a0621c7d80d6ed8c6455f5db371525b`. No activation.
2. **UTS v32 fees correction:** withdraw the earlier “inexpressible” classification. The exact page wording “Indicative First-Year tuition fee” is itself the first-year basis proof on the qualifier path. The eight fee and eight intake cases remain handed over; no retest or evidence substitution. COORD-S1 should qualify both modules after release 93 §1 fixes the coverage binding scope.
3. **Charles Sturt v18:** tested hand-off remains unchanged. It may meet the same scope-only qualifier refusal until release 93 §1; do not replace its proven evidence or rerun it for that engine fault.

The Google register was corrected and read back at `Field Configuration AU53` rows 9 and 20. No published value changed. Proceeding to the residual older-build readers; UNSW, Melbourne and UTS are already parked for release 93 §1, so RMIT is the next unblocked high-volume fee reader.

RESTART LINE: Swinburne 00111D + UTS 00099F | intakes v28 + fees/intakes v32 | ad8314a9-220e-4891-8c76-a65b4aec5e76 + existing UTS jobs | cases corrected; COORD-S1 qualification after release 93 §1 | RMIT fees v21

STARTED 21 Dec 2026, 04:50 AEDT · restart · RMIT fees v21 from the latest durable restart line


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 04:57:20 AEDT • RMIT 00122A fee v21 ready after release 93 §1

**Tested configuration only. No self-qualification, activation, admission, retirement or consumer write. Retained gain in this run: 0.**

- Fresh mandated status: 507 active courses. Fees and intakes are both active on v20 and therefore on the older reader build; v21 is the fee-only draft. Twenty older versions are not retired.
- Fresh coverage before this configuration test: 119 official-link gaps, 125 fee gaps, 241 intake gaps, 505 deadline gaps, 260 description gaps, 103 delivery-mode gaps and no campus gaps. English (9) and academic-entry (174) belong to the separate lanes.
- Draft v21 complete mapping SHA-256: `5eb96ac374819454c24eb8867342562f504d4b048a72b50518ccc4f7eb7c475e`. Fee-module/case digest: `6215f13ade518d128a23c45a4cf70f4d`.
- Eight exact post-s2097 cases are present and all carry that fee-module digest. Stored-page request `fa6e1d2a-78de-4334-8ac4-0014bab22331` completed 8/8 with zero failures and reused the already-current signed results from source job `0b3937fa-7d88-439e-9a7f-f38f9a4edf96`, reader build `c769bd8e2940`, settings SHA-256 `085233bb0c3d50ca22dae859ef9d237347c0d10575aecf537ab928d1e14661b6`. No capture or paid read occurred.
- Every six non-empty fee result has `aud_value=true`, `target_year=true`, `basis_proved=true`, `quote_on_page=true`, `period_allowed=true`, `international_view=true`, `domestic_view=false` and `year_disclaimer=false`. The must-empty controls returned no fee.

CRICOS | Role | Evidence | Expected / actual
---|---|---|---
0100709 | positive | `489b99be-f044-457f-bafd-283cf2eef7d6` | A$48,960, 2027, year / exact match
079680G | positive | `5bbde4df-408b-4c2b-8c5d-260e39db6a57` | A$41,280, 2027, year / exact match
045512D | positive | `5bdcc19c-f567-4151-af18-cf2c1da56d1f` | A$47,040, 2027, year / exact match
061260G | positive | `666131ea-75a6-41ad-a6bf-3b8a87340667` | A$41,280, 2027, total / exact match
012959A | positive | `ba98965c-e8c4-49d8-800e-dee2f7931f5c` | A$37,440, 2027, total / exact match
107251C | must be empty | `4dd90e83-ebc2-4613-a054-fcb859945764` | empty / empty
C4441 target; page prints 119035A | shared-page identity conflict | `d2799b3b-02a9-420c-a0be-771fbf0b86a6` | empty / empty
006591A | unchanged admitted control | `e9419777-6fc8-432f-8cc4-d42e4fa1305f` | A$43,200, 2027, total / exact match

The official register was updated and read back at `Field Configuration AU53` row 11 and `RMIT 2027` row 876. The copied row retained its merged notes layout and formatting. No RMIT entry-tab value was changed.

**COORD-S1 action:** after release 93 §1 is live, independently run the cases qualifier for RMIT v21 against the signed source results associated with request `fa6e1d2a-78de-4334-8ac4-0014bab22331` / source job `0b3937fa-7d88-439e-9a7f-f38f9a4edf96`. Do not re-pick evidence to work around the known `coverage_course_pages` scope fault. If qualification passes, activate **fees only**, preserve v20 because intakes still reference it, and hand governed admission plus Website/Zoho verification to S3-UniAdmit. Keep the shared C4441 identity conflict empty. Retire only versions with no remaining module pointer or dependency.

RESTART LINE: RMIT 00122A | fees | v21 | fa6e1d2a-78de-4334-8ac4-0014bab22331 (source 0b3937fa-7d88-439e-9a7f-f38f9a4edf96) | COORD-S1 independent cases qualification after release 93 §1; preserve v20 intakes | Adelaide fees v20

STARTED 21 Dec 2026, 04:58:20 AEDT · restart · Adelaide fees v20 from the RMIT v21 restart line


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 05:01:48 AEDT • Adelaide University 04249J fee v20 ready after release 93 §1

**Tested configuration only. No self-qualification, activation, admission, retirement or consumer write. Retained gain in this run: 0.**

- Fresh status: 499 active courses. Fees and intakes remain active on v19, qualified on reader build `e4963441dda6`; both are older-build readers. Draft v20 changes fees only.
- Fresh coverage remains 2,186 gaps: 253 official links, 297 fees, 279 intakes, 499 deadlines, 319 descriptions, 243 delivery-mode gaps and no campus gaps. English (24) and academic entry (272) belong to the separate lanes.
- Complete v20 mapping SHA-256 is `3e91e101b3e19dbb0c540ecc65699e21a66d0c9828b61d04e805f2931d2bd059`. All eight post-s2097 fee cases carry module digest `cba6bee0f3491a8f2c9270ef22faa20a`, equal to `security.mapping_module_digest_v1`.
- Governed stored-page request `fddcd67b-4eb5-41f4-a4bf-f5a6940c1803` completed 8/8 with zero failures and reused current-build signed results from source job `15255a24-82c6-4ce1-af75-375b43337291`, build `c769bd8e2940`, settings SHA-256 `6e0f95bc0c21fde0406cb8fef99fa182049958a28e40727c4dab6a12e3043f41`. No capture, model call or paid read occurred.
- Every six non-empty output has `aud_value=true`, `target_year=true`, `basis_proved=true`, `quote_on_page=true`, `period_allowed=true`, `international_view=true`, `domestic_view=false` and `year_disclaimer=false`. The v20 pattern reads the complete printed full-time annual basis. It leaves pages printing “per 0.5 of a year” empty.

CRICOS | Role | Evidence | Expected / actual
---|---|---|---
115930B | positive | `03640239-c029-4869-a216-bdd632780e86` | A$57,100, 2027 annual / exact match
115932M | positive | `0d1f8c15-91ac-4337-835b-773a10f787cd` | A$48,600, 2027 annual / exact match
115715J | positive | `80c09c3c-a959-4d31-86d5-fdc1e3f0eb51` | A$52,500, 2027 annual / exact match
115953F | positive | `b66f1c2e-60d0-4954-8c64-b4cd32781087` | A$54,300, 2027 annual / exact match
115954E | positive | `db4915e7-485f-4a1a-bca2-6d9a0c7e77f0` | A$54,300, 2027 annual / exact match
115789B | must be empty, no proved page year | `20bbb396-3eba-4426-8e21-d9f5ebdec1ee` | empty / empty
115826B | half-year versus annual conflict | `b025b8ef-99ba-4c17-8a2b-ab66861b5e31` | empty / empty
115899G | unchanged admitted control | `dadee29f-a144-4a02-93ab-fa1432d3e306` | A$57,100, 2027 annual / exact match

Four selected pages are not currently rows in `coverage_course_pages`, so the live case qualifier would refuse them on the already-reported scope fault. No qualifier call was made and no evidence was replaced. Keep 115794E, 115807E and 115826B held: their own pages print a half-year basis while the active catalogue records say annual. Do not double or annualise those amounts.

The Google register was updated and read back at `Field Configuration AU53` row 5 and `Adelaide 2027` row 1034 with its copied notes formatting. No Adelaide entry-tab value changed.

**COORD-S1 action:** after release 93 §1 is live, independently qualify Adelaide fees v20 against request `fddcd67b-4eb5-41f4-a4bf-f5a6940c1803` / source job `15255a24-82c6-4ce1-af75-375b43337291`. If it passes, activate fees only, preserve v19 because intakes still reference it, and hand governed admission and both consumer checks to S3-UniAdmit. Keep the three half-year/annual conflicts held. Retire only versions with no remaining module pointer or dependency.

RESTART LINE: Adelaide University 04249J | fees | v20 | fddcd67b-4eb5-41f4-a4bf-f5a6940c1803 (source 15255a24-82c6-4ce1-af75-375b43337291) | COORD-S1 independent cases qualification after release 93 §1; preserve v19 intakes and three half-year conflicts | Flinders fees v27


STARTED 21 Dec 2026, 05:26:22 AEDT · restart · Flinders fees v27 from the Adelaide v20 restart line


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 05:35:31 AEDT • Flinders University 00114A fees v27 digest-bound cases ready after release 93 §1

No rule was self-qualified or activated; no version was retired; no catalogue, admission, Website or Zoho write was made. Retained Admit now gain in this pass: **0**.

Fresh governed reads cover 483 active Flinders courses. Reader state remains fees not switched on and intakes current on v26. Fresh field gaps are links 208, fees 184, intakes 324, deadlines 482, English 30, academic entry 292, descriptions 263, duration 0, campus 1 and delivery 85. Fee picture is 299 admitted, 1 current extracted-not-admitted, 135 class 4 and 48 class 5.

Fees-only draft v27 preserves the v26 intake module. Mapping SHA-256 is `0a7891ea8040a6917e6490bd72b6fc74efa835700e79ad39e30f02446b82af84`; the fee module digest pinned on all eight new cases is `df84b59dc47353140c40d6d4f638a829`.

The eight exact post-s2097 cases are five positive annual fees (119370H A$41,800; 064258M and 121085F A$46,300; 111469F A$23,800; 114861G A$50,100), one negative (094010J), one shared-code conflict (045233M) and unchanged control 080526G A$48,300. Bounded request `1499bf55-2ab0-4b96-9f6c-3434b763176e` finished 8/8 with zero failures and zero spend by reusing the eight signed results from current-build source job `33bd0ecb-ada0-41c6-98d4-625962e0a097` (build `c769bd8e2940`). Every expected output matched. All positive results have `aud_value=true`, `target_year=true`, `basis_proved=true`, `quote_on_page=true`, `period_allowed=true`, `international_view=true`, `domestic_view=false` and `year_disclaimer=false`; the negative and shared-code conflict stayed empty.

All eight case evidence pages remain outside `coverage_course_pages`. This is release 93 §1's known qualifier-scope fault, not an evidence-selection fault. Do not re-pick evidence to bypass it. The possible new gain 119370H A$41,800 is from the current tested copy but remains behind the same-address current-copy guard.

The Google register is updated and visually verified at `Field Configuration AU53` row 17 and `Flinders 2027` row 722, with the copied notes formatting preserved. `Flinders entry 2027` was read and not changed. Lesson commit: `b5cd14d643855dc50a060452426a468f24f7fc53`.

**COORD-S1 action:** after release 93 §1 is live, independently qualify Flinders fees v27 against request `1499bf55-2ab0-4b96-9f6c-3434b763176e` / source job `33bd0ecb-ada0-41c6-98d4-625962e0a097`. If it passes, activate fees only, preserve intakes v26, and hand governed admission plus both consumer checks to S3-UniAdmit. Retire only versions with no remaining module pointer or dependency. Keep 119370H behind the current-copy guard until independently cleared.

RESTART LINE: Flinders University 00114A | fees | v27 | 1499bf55-2ab0-4b96-9f6c-3434b763176e (source 33bd0ecb-ada0-41c6-98d4-625962e0a097) | COORD-S1 independent cases qualification after release 93 §1; preserve intakes v26 and 119370H current-copy guard | Victoria University fees v36

STARTED 21 Dec 2026, 05:51:44 AEDT · restart · UQ intakes, current 2027 international calendar cohort from FC-9


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 05:57:15 AEDT • UQ 00025B international 2027 calendar source registered

**Configuration route only. No self-qualification, activation, admission, capture, paid read, retirement or consumer write. Retained gain: 0.**

- Fresh mandated baseline: 386 active courses; links 51 gaps, fees 76, intakes 60, deadlines 386, descriptions 80, delivery mode 54 and campus 0 in this lane. English 12 and academic entry 79 remain with their separate lanes. The all-field gap total is 798; this lane's total is 707.
- UQ is absent from `READER-STATUS.sql` because that report lists only non-current modules. Targeted read-back confirms fees v23 and intakes v23 are both active and current on intended reader build `c769bd8e2940`.
- The latest intake run held 169 outcomes as `AWAITING_OFFICIAL_CALENDAR` (outcome rows, not the 60 distinct coverage gaps). Existing approved calendar sources are the general UQ calendar and unrelated ESP/UQ College calendars. Existing draft v25 corrected Semester 2 to 26 July 2027 but remains a separate independent-review item and does not satisfy FC-9's international-calendar requirement.
- UQ's own current [International undergraduate and postgraduate guide](https://study.uq.edu.au/sites/default/files/2023-05/international-guide-undergraduate-postgraduate.pdf) has a labelled **2027 Academic Calendar** and prints Semester 1 classes starting 22 February 2027 and Semester 2 classes starting 26 July 2027. It was not in stored evidence.
- Registered that exact own-site PDF through `security.calendar_fact_source_register_v1`. Read-back: fact source `118f9ce9-bd9a-43c4-bb57-423b573fccc9`, status `found`, evidence id null. No Firecrawl/calendar refresh was invoked because this lane has no paid-capture authority in this restart.
- With no stored bytes, no reader rule or mapping version was changed and the required 5 positive / 1 negative / 1 conflict / 1 unchanged-sibling test cannot yet be run. Do not qualify v25 from the public page alone, use the general calendar as an international proxy, or create an intake from the calendar without course-level term proof.
- Google Sheet updated and read back: `Field Configuration AU53` row 25 (I, J, N) and `UQ 2027` row 853. No UQ entry-tab value changed.

**COORD-S1 action:** allow the existing calendar reader to store and parse fact source `118f9ce9-bd9a-43c4-bb57-423b573fccc9`. When an evidence id exists, S3-FieldConfig will bind the exact 2027 term rows, preserve all course exceptions, create the eight-case cohort and return it for independent qualification. Keep v23 active until that proof is complete.

RESULT: UQ's exact international 2027 calendar source is now registered through the existing route; source read-back is `found` with no evidence yet. Reader pointers remain current v23; coverage and published values are unchanged.
NEXT: Torrens 03567C — register and prove its current 2027 international academic calendar for 110 `AWAITING_OFFICIAL_CALENDAR` outcomes; revisit UQ when source 118f9ce9 receives stored evidence.
RESTART LINE: Torrens University Australia 03567C | intakes | current reader v12; UQ source 118f9ce9-bd9a-43c4-bb57-423b573fccc9 pending stored read | FC-9 official international calendar cohort | register/prove Torrens 2027 international calendar through existing route; then 5+/1-/1 conflict/1 sibling; no qualification or activation | Monash intakes
LESSON: Register the audience-specific international calendar, not a general university calendar; a calendar confirms only a course-proved term and never creates an offering.
Finished: 21 Dec 2026, 05:57:15 AEDT


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 06:00:06 AEDT • Torrens 03389E calendar already complete; hold classification is not configurable

**One-line inexpressible case:** Torrens already has an approved, stored, own-site 2027 calendar with six exact starts; 264 rows nevertheless remain `awaiting_official_calendar` solely because their `failure_class` is `missing_application_deadline_evidence`. Configuration cannot safely convert Torrens' one-day-before-start international financial-liability deadline into an application deadline.

- Fresh baseline: 191 courses; 77 link gaps, 191 fee gaps, 77 intake gaps, 191 deadline gaps, 93 description gaps, 69 delivery gaps and no campus gap in this lane (698). English 70 and academic entry 96 remain separate; all-field total 864.
- Intakes v12 is active and current on build `c769bd8e2940`. No fees module is switched on.
- Existing fact source `29891420-e2df-4dbb-9eea-9af6397bba45` is Torrens' own `https://www.torrens.edu.au/how-to-apply/key-dates`. Approved proposal `1d6ca900-883a-49ab-a534-429632ae8286`, stored evidence `d8dcae1c-81e1-4f9b-abc5-c832b7e7d617`, already proves Main Intake 1 15 Feb, Accelerated 1 29 Mar, Main Intake 2 31 May, Accelerated 2 12 Jul, Main Intake 3 13 Sep and Main Intake 4 1 Nov 2027. `calendar_dated_periods_v2` returns all six with `year_ok=true`.
- The 264 persisted held rows already show `start_precision=day`, `calendar_url` equal to the own key-dates page, matched main-intake periods and `rule=page-date-v1`. Most are otherwise tagged `missing_application_deadline_evidence`; four have consumer-publication failure. A new source or calendar mapping would duplicate proven configuration and would not clear that condition.
- Google Sheet updated and read back at `Field Configuration AU53` row 18 and `Torrens 2027` row 316. No entry-tab value changed. No rule, qualification, activation, admission or capture was performed.

RESULT: Torrens' 2027 calendar configuration is already current and proved. The reported calendar cohort is a misclassified companion-deadline/publication route hold, not missing calendar configuration; 0 retained gain.
NEXT: Monash 00008C — inspect/register its current 2027 international calendar for 108 `AWAITING_OFFICIAL_CALENDAR` outcomes; no invented day and no general-calendar substitution.
RESTART LINE: Monash University 00008C | intakes | active/current reader to verify | FC-9, 108 AWAITING_OFFICIAL_CALENDAR | Torrens configuration complete; one-line route blocker above; no engine request | register/prove Monash own international 2027 calendar, then 5+/1-/1 conflict/1 sibling; no qualification or activation | Charles Darwin intakes
LESSON: When the held row already carries an exact dated calendar start, inspect `failure_class` before redrafting the calendar; never transform an enrolment or financial-liability date into an application deadline.
Finished: 21 Dec 2026, 06:00:06 AEDT


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 06:01:56 AEDT • Monash 00008C international calendar unavailable at exact-day scope

**One-line unavailable route:** Monash publishes exact 2027 days only on the general calendar; the broad international application page says early March / mid-July and the exact inbound study-abroad page is cohort-specific. FC-9 prohibits using either as a broad international exact-day source.

- Fresh baseline: 537 courses and 1,714 all-field gaps. This lane has 149 links, 209 fees, 235 intakes, 534 deadlines, 218 descriptions, 161 delivery and no campus gap (1,506). English 14 and academic entry 194 remain separate.
- Fees and intakes v26 are both active/current on intended build `c769bd8e2940` through current module qualifications.
- Existing approved general-calendar proposal `d629cbc4-ef8f-4013-8846-6b628ffe86d1`, evidence `97a98a68-2d6e-4834-b738-0aeea21b1e4c`, proves Semester 1 1 March and Semester 2 26 July 2027. It is not an international calendar.
- Persisted state already has 410 `awaiting_official_calendar` rows with `start_precision=day`; 403 carry that general calendar/evidence and matched semester periods. Their actual `failure_class` is `missing_application_deadline_evidence`; seven more day-level rows have no calendar pointer. The latest run reported 108 holds, a scoped subset rather than distinct coverage gaps.
- The own international undergraduate application page prints only “early March” and “mid-July”. The own inbound exchange/study-abroad page prints exact 2027 dates but cannot be broadened beyond that cohort. The 2027 International Undergraduate Course Guide was checked and does not print the exact academic-calendar days needed for this route.
- No source was registered, no draft was made and no general/inbound substitution was performed. Google Sheet updated and read back at `Field Configuration AU53` row 7 and `Monash 2027` row 1292. No entry-tab value changed.

RESULT: Monash has no eligible broad international exact-day calendar through the available configuration route. Existing day-level rows are instead held on companion deadline evidence; 0 retained gain.
NEXT: Charles Darwin University 00300K — inspect/register its current 2027 international calendar for 43 `AWAITING_OFFICIAL_CALENDAR` outcomes, then test the existing reader only if stored exact evidence exists.
RESTART LINE: Charles Darwin University 00300K | intakes | active reader/version to verify | FC-9, 43 AWAITING_OFFICIAL_CALENDAR | Monash route unavailable: broad international page has month precision only; general/inbound substitution prohibited | register/prove CDU own international 2027 calendar; then 5+/1-/1 conflict/1 sibling; no qualification or activation | Sunshine Coast intakes
LESSON: A calendar scoped to exchange/study-abroad students cannot be used for all international degree courses, and a general calendar cannot replace the mandated international source.
Finished: 21 Dec 2026, 06:01:56 AEDT


STARTED 21 Dec 2026, 06:29:35 AEDT · restart · Charles Darwin University intakes, current 2027 international calendar cohort from FC-9


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 06:35 AEDT • CDU 00300K FC-9 cohort is deadline-evidence held, not calendar held

**One-line inexpressible/unavailable route:** CDU’s 43 `AWAITING_OFFICIAL_CALENDAR` rows already have exact 2027 starts and approved calendar evidence; they are held solely for `missing_application_deadline_evidence`. Configuration cannot turn teaching starts into application deadlines, and CDU’s current international page has no 2027 calendar.

- Fresh baseline: 175 courses. All-field gaps are links 46, fees 33, intakes 55, deadlines 175, English 11, academic entry 62, descriptions 61, duration 0, campus 0 and delivery 22. This lane excludes the separately owned English and academic-entry fields: 392 gaps.
- `READER-STATUS.sql` shows CDU fees and intakes are current. Both active mappings are v11 on intended build `c769bd8e2940`; intake digest `f107fff45edded89fef5b36012bed4cf`.
- The active mapping, proposal `b97b6151-a53f-4384-8d3e-d69284716c9a`, fact source `f46022b4-a7cd-4009-827c-98273268d0fb` and approved evidence `5e6213fe-5f25-4115-8213-3073cd8b3230` prove Semester 1 1 March, Semester 2 19 July and Summer Semester 15 November 2027 for higher-education undergraduate/postgraduate coursework, excluding TAFE, intensives and medical.
- Every one of the 43 FC-9 rows already has `start_precision=day`, the approved evidence and a persisted exact start. Each instead has null application deadline and `failure_class=missing_application_deadline_evidence`.
- CDU’s current international application page publishes 2025/2026 calendars only. No eligible current international 2027 source is available; the general calendar remains the valid teaching-start evidence but cannot be repurposed as deadline evidence.
- No source, draft, qualification, activation, admission or capture was created. Google Sheet updated and read back at `Field Configuration AU53` row 31 and `Charles Darwin 2027` row 170. No entry-tab value changed.

RESULT: Charles Darwin University intakes v11 remains current and already proves the 43 exact starts; FC-9 route classified as companion application-deadline evidence unavailable; 0 Admit now gain.
NEXT: University of the Sunshine Coast — intakes, FC-9 40 `AWAITING_OFFICIAL_CALENDAR` cohort.
RESTART LINE: University of the Sunshine Coast | intakes | active reader/version to verify | FC-9, 40 AWAITING_OFFICIAL_CALENDAR | CDU route unavailable: 43 exact starts already proved; real hold is missing application-deadline evidence; international page has no 2027 dates | inspect Sunshine Coast rows, active mapping and own 2027 international calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | next FC-9 university after Sunshine Coast
LESSON: The queue label can be stale or broad; use persisted start precision, evidence and `failure_class` to distinguish a calendar gap from a companion deadline gap.
Finished: 21 Dec 2026, 06:35:15 AEDT


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 06:38 AEDT • UniSC 01595D FC-9 cohort is deadline-evidence held, not calendar held

**One-line inexpressible/unavailable route:** UniSC’s FC-9 40-row cohort is part of 170 persisted `AWAITING_OFFICIAL_CALENDAR` rows that already have exact 2027 starts and approved calendar evidence. All 170 are held for `missing_application_deadline_evidence`; the broad international route publishes no fixed dates, and partner/program dates cannot be generalised.

- Fresh baseline: 148 courses. All-field gaps are links 41, fees 22, intakes 46, deadlines 145, English 5, academic entry 53, descriptions 96, duration 0, campus 4 and delivery 40. This lane excludes the separately owned English and academic-entry fields: 394 gaps.
- `READER-STATUS.sql` shows UniSC fees and intakes are current. Both active mappings are v26 on intended build `c769bd8e2940` through qualification job `5041f02f-5e5a-41fe-97c8-9202ae362856`.
- Used proposal `f5681c7c-a41b-4033-b0f1-23d692c2e49e`, fact source `7e5c29b2-d6cc-4242-a4a7-b8fb2f594f2c` and evidence `f43f2e69-9329-4cdf-95bf-b57457b21e52` prove 8 March, 12 July, 30 August and 8 November 2027 starts on the official general academic calendar.
- Persistence has 170 calendar-labelled rows, not 40. Every row has `start_precision=day`, the approved evidence and an exact start; every row has null application deadline and `failure_class=missing_application_deadline_evidence`. FC-9’s 40 is therefore a run subset.
- UniSC’s application dates page prints “Contact UniSC International” instead of broad international dates. A partner-institution page prints recommended exchange dates and application-form pages print program-specific dates; neither may be broadened to all international courses.
- No source, draft, qualification, activation, admission or capture was created. Google Sheet updated and read back at `Field Configuration AU53` row 23 and `UniSC 2027` row 135. No entry-tab value changed.

RESULT: University of the Sunshine Coast intakes v26 remains current and already proves the persisted exact starts; FC-9 cohort classified as companion application-deadline evidence unavailable; 0 Admit now gain.
NEXT: University of Sydney — intakes, FC-9 28 `AWAITING_OFFICIAL_CALENDAR` cohort.
RESTART LINE: University of Sydney 00026A | intakes | active reader/version to verify | FC-9, 28 AWAITING_OFFICIAL_CALENDAR | UniSC route unavailable: 170 persisted exact starts already proved; real hold is missing application-deadline evidence; broad international dates absent and cohort/program dates cannot be generalised | inspect Sydney rows, active mapping and own 2027 international calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | Griffith intakes
LESSON: A queue cohort count is not a coverage count; inspect every persisted row’s precision, evidence and failure class before treating it as a missing calendar.
Finished: 21 Dec 2026, 06:38:05 AEDT

STARTED 21 Dec 2026, 06:51:39 AEDT · restart · University of Sydney intakes, FC-9 28-row calendar cohort from latest durable restart


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 06:54:56 AEDT • Sydney 00026A FC-9 cohort is deadline-evidence held, not calendar held

**One-line inexpressible/unavailable route:** Sydney's FC-9 28-row cohort is a run subset of 75 persisted `AWAITING_OFFICIAL_CALENDAR` rows across 53 courses that already have exact 2027 starts and approved calendar evidence. All 75 are held for `missing_application_deadline_evidence`; a calendar redraft cannot safely clear a separate deadline proof.

- Fresh baseline: 649 courses. All-field gaps are links 298, fees 329, intakes 306, deadlines 648, English 34, academic entry 422, descriptions 416, duration 0, campus 0 and delivery 272. This lane excludes the separately owned English and academic-entry fields: 2,269 gaps.
- Targeted read-back shows fees and intakes active/current on v43 and intended build `c769bd8e2940`; intake digest `5b832ee5e3a04c22fb62ee293bd72eaf`.
- Approved proposal `94eaa952-c8fb-4f22-b00e-12e01f024c80` and evidence `34a59e96-daa3-4945-840e-882ab56e3ba8` prove Semester 1 on 22 February 2027 and Semester 2 on 2 August 2027 from Sydney's own stored wall calendar.
- Persistence has 75 calendar-labelled rows across 53 courses, not 28. Every row has `start_precision=day`, the approved evidence and an exact start; every row has null `application_deadline`, `deadline_kind=not_stated` and `failure_class=missing_application_deadline_evidence`.
- Eight inspected rows include 006441D, 006449G, 008403E, 008426J, 012851B and 016237C. Their exact starts are already present. Some own pages print course-specific relative international closing dates, but that is separate deadline configuration and must not be inferred from the teaching calendar.
- No source, draft, qualification, activation, admission or capture was created. Google Sheet updated and read back at `Field Configuration AU53` row 6 and `Sydney 2027` row 1230. No entry-tab value changed. Lesson commit: `4a36f623855da95261c967d58918dd27606684f4`.

RESULT: The University of Sydney intakes v43 remains current and already proves the persisted exact starts; FC-9 cohort classified as companion application-deadline evidence unavailable through calendar configuration; 0 Admit now gain.
NEXT: Griffith University — intakes, FC-9 20 `AWAITING_OFFICIAL_CALENDAR` cohort.
RESTART LINE: Griffith University | intakes | active reader/version to verify | FC-9, 20 AWAITING_OFFICIAL_CALENDAR | Sydney route unavailable: 75 persisted exact starts already proved; real hold is missing application-deadline evidence | inspect Griffith rows, active mapping and own 2027 international calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | UTas intakes
LESSON: A run cohort count is not persistence or coverage; use exact start precision, evidence and failure class before treating a row as a calendar gap.
Finished: 21 Dec 2026, 06:54:56 AEDT


## S3-FieldConfig → COORD-S1 • 21 Dec 2026, 06:57:37 AEDT • Griffith 00233E FC-9 cohort is deadline-evidence held, not calendar held

**One-line inexpressible/unavailable route:** Griffith's FC-9 20-row cohort is a run subset of 185 persisted `AWAITING_OFFICIAL_CALENDAR` rows that already have exact 2027 starts and approved calendar evidence. All 185 are held for `missing_application_deadline_evidence`; the application-deadline source must be handled separately from the teaching calendar.

- Fresh baseline: 276 courses. All-field gaps are links 153, fees 22, intakes 70, deadlines 276, English 1, academic entry 150, descriptions 101, duration 0, campus 0 and delivery 13. This lane excludes the separately owned English and academic-entry fields: 635 gaps.
- Fees and intakes are active on v15. The stored version's original build is older, but current-build qualifications 476 and 477 passed both modules on job `76641d31-afcb-453d-9bca-ba46160a2cfb`; therefore Griffith correctly does not appear in `READER-STATUS.sql`. Intake digest is `d6c5fac7fbbfa90e825990e5dca28690`.
- Approved proposal `5f1388b6-17c8-4675-ae83-f953e18f6e14`, fact source `d2d2c089-489f-4519-b0a7-0574416d8f61` and evidence `c1e60715-d785-471a-9a48-3f3112ff7695` prove Trimester 1 on 1 March, Trimester 2 on 12 July and Trimester 3 on 1 November 2027.
- Persistence has 185 calendar-labelled rows, not 20. Every row has `start_precision=day`, the approved evidence and an exact start; every row has null `application_deadline`, `deadline_kind=not_stated` and `failure_class=missing_application_deadline_evidence`.
- Eight inspected rows include 002408D, 002436M, 002535G, 003428C, 006423F, 0100239, 0100240 and 0100412. Each already carries 12 July 2027 from the proved Trimester 2 source.
- The stored own-site apply-to-study source `9cf548c7-de55-4d7c-902a-e53ab4200a26` exists for separate deadline work; it was not substituted into intake configuration.
- No source, draft, qualification, activation, admission or capture was created. Google Sheet updated and read back at `Field Configuration AU53` row 38 and `Griffith 2027` row 153. No entry-tab value changed. Lesson commit: `fbd3aa81b206cde925f7dab435ee7a7f3204dbe0`.

RESULT: Griffith intakes v15 remains current by current-build qualification and already proves the persisted exact starts; FC-9 cohort classified as companion application-deadline evidence unavailable through calendar configuration; 0 Admit now gain.
NEXT: University of Tasmania — intakes, FC-9 13 `AWAITING_OFFICIAL_CALENDAR` cohort.
RESTART LINE: University of Tasmania 00586B | intakes | active reader/version to verify | FC-9, 13 AWAITING_OFFICIAL_CALENDAR | Griffith route unavailable: 185 persisted exact starts already proved; real hold is missing application-deadline evidence | inspect UTas rows, active mapping and own 2027 international calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | CQU intakes
LESSON: A current qualification can make an older saved mapping current; inspect the qualification row and persisted hold cause before drafting a successor.
Finished: 21 Dec 2026, 06:57:37 AEDT


## 21 Dec 2026, 07:02:52 AEDT — UTas intakes — FC-9 calendar cohort classified; four genuine block-calendar gaps

**One-line inexpressible/unavailable route:** UTas intakes v18 and the approved 2027 main calendar cannot express AMC MT Main Block 1/3 dates for 077530D, 077531C, 093278M and 093282D: their only stored block-calendar evidence belongs to held proposal `3933bea4-a59f-4664-986d-6202386e39a9` (`contradicts_approved_calendar`), while approved proposal `654bf4bd-c68f-4be9-87b6-8b98b8697610` prints no AMC Main Block dates. Current own-page block dates and a qualified binding are required; no engine request.

- Fresh baseline: 221 courses. All-field gaps are links 102, fees 121, intakes 114, deadlines 218, English 7, academic entry 154, descriptions 143, campus 0 and delivery 121. This lane excludes separately owned English and academic-entry fields: 819 gaps.
- Fees and intakes are active on v18. `READER-STATUS.sql` reports fees on an older build and intakes current. Intake digest is `4635123b6e441157f29419a8b6b1801f`.
- Approved proposal `654bf4bd-c68f-4be9-87b6-8b98b8697610`, fact source `e71d6173-c695-437b-9012-ac22504a1c24` and evidence `0233119c-bfa8-42bf-a3cd-364dacfafe30` prove Summer 4 January, Semester 1 22 February, Winter 14 June, Semester 2 5 July, and Spring/Trimester 1 November 2027.
- Persistence has 162 rows labelled `awaiting_official_calendar` for `missing_application_deadline_evidence`. Of these, 158 already contain exact day-level 2027 starts and therefore belong to deadline evidence, not the intake-calendar cohort.
- Eight day-level controls inspected include 000443F, 001694A, 002059J, 002342F, 002346B, 093278M and 093282D; every sampled row already carries an exact start. The two AMC diploma rows with no calendar ID still carry 14 June 2027.
- Four year-precision rows have no start: 077530D, 077531C, 093278M and 093282D. They reference evidence `472396b2-5d09-465e-b331-bb798417bc22` and held proposal `3933bea4-a59f-4664-986d-6202386e39a9`; the approved current calendar has no AMC Main Block labels. They remain held.
- No new draft was justified, so the 5 positive / 1 negative / 1 conflict / 1 unchanged-sibling qualification pack was not manufactured. No source, qualification, activation, admission or capture was created.
- Google Sheet updated and API-read back at `Field Configuration AU53` row 12 and `Tasmania 2027` row 193. No entry-tab value changed. Lesson commit: `438a79580c11a761d4dfa0712990aff154cf537e`.

RESULT: UTas intakes v18 remains current for the approved main periods; 158 false calendar holds reclassified to missing deadline evidence and four genuine AMC block-calendar gaps preserved; 0 Admit now gain.
NEXT: Central Queensland University — intakes, FC-9 ten-row `AWAITING_OFFICIAL_CALENDAR` cohort.
RESTART LINE: Central Queensland University 00219C | intakes | active reader/version to verify | FC-9, 10 AWAITING_OFFICIAL_CALENDAR | UTas route unavailable for four AMC Main Block rows; 158 other rows already have exact starts and need deadline evidence | inspect CQU rows, active mapping and own 2027 calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | continue FC-9 cohort, then COORD FC-10 corrections
LESSON: Calendar-labelled persistence must be split by actual start precision and evidence verdict; an exact start with a null deadline is a deadline gap, while a held contradictory block calendar is not a safe term binding.
Finished: 21 Dec 2026, 07:02:52 AEDT

STARTED 21 Dec 2026, 07:03:00 AEDT · restart · Central Queensland University intakes, FC-9 ten-row calendar cohort


## 21 Dec 2026, 07:06:14 AEDT — CQU intakes — FC-9 ten-row cohort is deadline-only

**One-line inexpressible/unavailable route:** all ten CQU FC-9 rows already have exact 2027 starts from the approved international key-dates calendar; the absent value is the application deadline, which the intake-calendar configuration must not invent or supply. Route the rows to separate deadline evidence.

- Fresh baseline: 106 courses. All-field gaps are links 19, fees 106, intakes 30, deadlines 106, English 26, academic entry 52, descriptions 76, duration 0, campus 0 and delivery 20. This lane excludes separately owned English and academic-entry fields: 357 gaps.
- Intakes v34 is active, qualified and the current writer (`mapping:v34`), activated by the governed autoswitch on 17 December. Intake digest is `3d9718b3a7303c0691f3df7e74c37e91`. The existing fee correction remains draft v40 and was not changed.
- Approved proposal `f140ce8c-abbf-46bd-a964-2dea37232990` and evidence `389ccf03-f93e-479d-8315-7d40ef7ac5a0` prove Term 1 on 8 March, Term 2 on 12 July and Term 3 on 8 November 2027 from CQU's own international key-dates page.
- Persistence has exactly ten `awaiting_official_calendar` rows across eight courses. Every row has `start_precision=day`, the approved calendar evidence and an exact start; every row has null `application_deadline`, `deadline_kind=not_stated` and `failure_class=missing_application_deadline_evidence`.
- The eight affected courses are 012078A, 075755C, 081021B, 102181H, 102183F, 110159F, 110281D and 121180G. Catalogue readback confirms every course already retains at least one active exact 2027 intake; 110281D retains all three terms.
- No intake draft was justified, so no synthetic 5 positive / 1 negative / 1 conflict / 1 unchanged-sibling pack was created. No source, qualification, activation, admission or capture was created.
- Google Sheet updated and API-read back at `Field Configuration AU53` row 35 and `CQU 2027` row 82. No entry-tab value changed. Lesson commit: `203e067bc64079d88b0acdfa6a064b59ec26e60d`.

RESULT: CQU intakes v34 and its approved calendar already prove the ten FC-9 starts; all ten rows are deadline-only and all eight courses retain active 2027 intakes; 0 Admit now gain.
NEXT: University of Canberra — intakes, FC-9 nine-row `AWAITING_OFFICIAL_CALENDAR` cohort.
RESTART LINE: University of Canberra 00212K | intakes | active reader/version to verify | FC-9, 9 AWAITING_OFFICIAL_CALENDAR | CQU route unavailable through intake calendar: all 10 rows and 8 courses already have exact active 2027 starts; missing value is application deadline | inspect Canberra rows, active mapping and own 2027 international calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | Wollongong, ANU, Charles Sturt intakes; then COORD FC-10 corrections
LESSON: A calendar-labelled candidate count is not an intake gap count; confirm both the candidate's missing field and retained catalogue coverage before drafting.
Finished: 21 Dec 2026, 07:06:14 AEDT


STARTED 21 Dec 2026, 07:29:07 AEDT · restart · University of Canberra intakes, FC-9 nine-row calendar cohort


## University of Canberra intakes — FC-9 classification — 21 Dec 2026, 07:33:58 AEDT

- Ran the mandated reader-status and all-field coverage reads before university work. University of Canberra has 182 active courses and 533 gaps in this lane after excluding the separate English and academic-entry lanes.
- Intake mapping v13 is active, qualified and current for build c769bd8e2940; settings SHA is 6cd2d27ee85991dee4d9823718a3a87ec4112222ae13a56abdd4ddb68f1c9dc4.
- COORD FC-9 names nine AWAITING_OFFICIAL_CALENDAR rows, but persistence has 51 calendar-labelled rows across 30 courses: 47 nothing_new rows across 27 courses and four filled rows across three courses.
- Every one of the 51 rows has day-level start dates and stored evidence. All 30 affected courses retain at least one active exact 2027 intake in catalogue.course_intakes.
- Approved proposal 7355c586-0048-4d5b-a6cc-ff898aa6cb95 and evidence e145317e-d4da-4765-b6e8-fda9d9f88704 already prove Canberra's Semester 1 and Semester 2 starts from the university's 2027 Key Dates PDF.
- The real failure on every persisted row is missing_application_deadline_evidence: application_deadline is null and deadline_kind is not_stated. This is a deadline-evidence cohort, not an intake-calendar gap.
- No intake draft was justified; no synthetic 5 positive / 1 negative / 1 conflict / 1 unchanged-sibling pack was created. No source, qualification, activation, admission or capture was created. Course-specific and UC Online deadlines were not broadened.
- Google Sheet updated and API-read back at Field Configuration AU53 row 21 and Canberra 2027 row 122. Visual verification also confirmed both ranges. LESSONS-FIELD-CONFIG.md was updated in the same checkpoint.

RESULT: Canberra intakes v13 and approved evidence already prove the FC-9 starts; 51 persisted calendar-labelled rows across 30 courses are deadline-only and every course retains an active exact 2027 intake; 0 Admit now gain.
NEXT: University of Wollongong — intakes, FC-9 eight-row AWAITING_OFFICIAL_CALENDAR cohort.
RESTART LINE: University of Wollongong 00102E | intakes | active/current v27 to verify | FC-9, 8 AWAITING_OFFICIAL_CALENDAR | Canberra route unavailable through intake calendar: 51 persisted rows and all 30 courses already have exact active 2027 starts; missing value is application deadline | inspect Wollongong rows, active mapping and own 2027 international calendar; 5+/1-/1 conflict/1 sibling only if a new draft is justified | ANU, Charles Sturt intakes; then Western Sydney correction
LESSON: A coordination cohort count can understate persistence and still overstate the actual field gap; verify the missing column and retained catalogue values before drafting.
Finished: 21 Dec 2026, 07:33:58 AEDT


STARTED 21 Dec 2026, 07:48:03 AEDT · restart · Consolidated FC-11 intake-row classification for Wollongong, ANU and Charles Sturt, then Adelaide fees v20 case reset


## FC-11 consolidated intake-row classification — Wollongong, ANU and Charles Sturt — 21 Dec 2026, 07:50 AEDT

- Re-ran `READER-STATUS.sql` and `FIELD-COVERAGE-ALL.sql` before work. The live gaps remain Wollongong 55 intakes/256 deadlines, ANU 55/375 and Charles Sturt 36/67.
- Applied COORD FC-11 §2 as one bounded read-only classification instead of opening each university or drafting another calendar rule.
- University of Wollongong: 53 persisted `awaiting_official_calendar` rows across 45 courses. All 53 have `start_precision=day`, calendar evidence and `failure_class=missing_application_deadline_evidence`; all 45 courses retain an active exact 2027 intake.
- Australian National University: 20 rows across 17 courses, with the same three-column classification; all 17 retain an active exact 2027 intake. Existing term and specialisation exceptions remain untouched.
- Charles Sturt University: 12 rows across 9 courses, with the same three-column classification; all 9 retain an active exact 2027 intake. The three Insight links remain excluded.
- No intake reader draft, synthetic case pack, source, capture, qualification, activation or admission was created. These 85 rows are deadline-evidence work, not intake-calendar work.
- Updated and API-read back Field Configuration AU53 rows 51, 22 and 30 plus Wollongong 2027 L13, ANU 2027 L13 and Charles Sturt 2027 L13. The sheet records 53/45, 20/17 and 12/9 respectively.
- COORD FC-11 also records Charles Sturt fees v19 as activated; S3-UniAdmit owns UA-13 admission and consumer verification. I did not replay it.

## Adelaide University fees v20 — FC-10 case reset — 21 Dec 2026, 07:52 AEDT

- Re-set the six non-empty v20 fee cases through `security.mapping_qualify_case_set_v1` on the existing stored-page proof set. No job was re-run.
- Each expected value now carries the printed typed basis: `period="year"` and `year=2027`, alongside the already-tested amount:
  - 03640239-c029-4869-a216-bdd632780e86 — 57,100;
  - 0d1f8c15-91ac-4337-835b-773a10f787cd — 48,600;
  - 80c09c3c-a959-4d31-86d5-fdc1e3f0eb51 — 52,500;
  - b66f1c2e-60d0-4954-8c64-b4cd32781087 — 54,300;
  - dadee29f-a144-4a02-93ab-fa1432d3e306 — unchanged sibling 57,100;
  - db4915e7-485f-4a1a-bca2-6d9a0c7e77f0 — 54,300.
- Preserved both must-be-empty controls: 20bbb396 (no proved 2027 page year) and b025b8ef (half-year conflict).
- Read-back: all eight cases carry mapping-module SHA `cba6bee0f3491a8f2c9270ef22faa20a`, equal to the current v20 fees module digest. The six updated rows share submitted time 20 Dec 2026 20:51:22.741366 UTC.
- Existing signed test job remains `fddcd67b-4eb5-41f4-a4bf-f5a6940c1803`. COORD-S1 can independently requalify v20; I did not self-qualify, activate or admit.
- Updated and API-read back Field Configuration AU53 row 5 and Adelaide 2027 C1034. LESSONS-FIELD-CONFIG.md records the typed-basis requirement.

RESULT: FC-11 calendar sweep closed as 85 deadline-only rows across 71 courses with retained exact 2027 starts; Adelaide v20 six positive cases corrected and digest-verified for independent requalification; no activation or admission by this lane.
NEXT: Flinders University 00114A fees v27 — replace shared-code must-be-empty evidence 998c9d11 with a current job page bound to exactly one active course and printing no fee or a domestic-only fee; preserve 119370H current-copy guard.
RESTART LINE: Flinders University 00114A | fees | draft v27, digest df84b59dc47353140c40d6d4f638a829 | 7/8 qualification; shared-code negative 998c9d11 is out of scope | find an existing job result bound to exactly one active course that must yield empty; set it through mapping_qualify_case_set_v1 and read back digest | then UTS v32 intake case f602f072, ACU 074608M exact signed address, Monash/Torrens/UQ no-intake-row cohorts.
LESSON: The visible queue label is not the field gap; use start precision, evidence and retained catalogue rows together. Qualification cases must declare the same typed period and year as the mapping output.
Finished: 21 Dec 2026, 07:52 AEDT


STARTED 21 Dec 2026, 08:24:51 AEDT · restart · Flinders University fees v27 qualification case repair


## FC-12 · Flinders University · fees v27 qualification-case repair · 21 Dec 2026 08:30:58 AEDT

**Tested change.** READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE were rerun. Flinders has 483 active courses; fees are not switched on, intakes remain current v26. Current field picture is fees 299 admitted / 1 current extracted / 135 bound-empty / 48 linked-unbound; intakes 159 admitted / 28 current extracted / 25 older extracted / 220 bound-empty / 51 linked-unbound; links 275 admitted / 90 exact current / 67 bound-empty / 51 linked-unbound.

The existing finished fields job `33bd0ecb-ada0-41c6-98d4-625962e0a097` read evidence `2779a7c1-1cd8-4946-8948-80486dbdca44` successfully and returned no fee. Its page `master-health-clinical-research` is bound by URL to exactly one active course, `0101987`. I set it as the replacement must-be-empty case through `security.mapping_qualify_case_set_v1`. Read-back is matched=true and digest `df84b59dc47353140c40d6d4f638a829`, the current v27 fee module digest.

**Inexpressible case / unavailable route.** The obsolete shared-code case `998c9d11-da20-4f72-956b-d47ef0c33ee6` remains in v27 and still returns cross-scope because its page is bound to three active courses. The only governed setter upserts by evidence ID; no governed case delete or replace-old-evidence function exists. The case set is therefore 9 rows with 8 matched and this obsolete row unmatched. I did not call the qualification function, activate a module or admit data.

**COORD-S1 action.** Remove or replace only obsolete case `998c9d11…` through a governed route, then independently qualify Flinders fees v27 on job `33bd0ecb…`. Preserve intakes v26 and the 119370H current-copy guard. The Google register row was updated and visually verified.

RESULT: Flinders v27 has a tested, digest-bound single-active-course replacement negative; qualification remains blocked only by the obsolete shared-code case for which this lane has no governed removal route.
NEXT: UTS v32 intake case f602f072; then ACU 074608M exact signed address; then Monash/Torrens/UQ no-intake-row cohorts.
RESTART LINE: University of Technology Sydney 00099F | intakes | v32 case f602f072 | inspect exact current case/output and one-active-course binding; set or classify under release 96 strict scope | then ACU 074608M exact signed address, Monash/Torrens/UQ no-intake-row cohorts.
LESSON: A valid replacement case does not displace an obsolete evidence-ID case: the setter is an evidence-keyed upsert, so strict qualification still evaluates both. Case lifecycle needs a governed removal/replacement route; never bypass it with a table edit.


## FC-12 · University of Technology Sydney · v32 intake strict-scope mismatch · 21 Dec 2026 08:33:29 AEDT

**Tested unavailable route.** Read both UTS sheet tabs, reran FIELD-PICTURE and inspected the exact case. Evidence `f602f072-10a9-4b7c-8c8a-a424d95cf53c` was read by finished v32 job `849890a3-42a6-4256-874b-7f5e1e7e519b` on intended build `c769bd8e2940`; it returns exactly Autumn Session 2027 / 15 Feb 2027. The same evidence is actively bound to two courses: `087783M` by printed CRICOS and `119217F` by exact title.

Release 96 says two active bindings refuse even when stored identity names one. Production currently does the opposite: `security.mapping_case_verdict_v1` returns matched=true because `security.case_evidence_in_scope_v1` returns true when its one stored identity is any member of the multi-course bound set. All eight v32 intake cases consequently show matched on job `849890a3…`, including f602f072. I did not alter the case or call qualification: its output is correct but its authority scope is not.

**Current picture.** UTS has 404 active courses. Fees: 295 admitted, 5 current extracted, 44 bound-empty, 60 linked-unbound. Intakes: 263 admitted, 2 older-reader extracted, 77 bound-empty, 62 linked-unbound. Links: 336 admitted, 1 exact current, 1 bound-empty, 66 linked-unbound.

**S1-Build / COORD-S1 action.** Align deployed `case_evidence_in_scope_v1` with release 96 so two active bindings refuse even when one identity is selected; test f602f072 as the regression. Then COORD independently re-evaluates UTS v32. Keep both course admissions held and preserve active v28/v29. The Google register row was updated and visually verified.

RESULT: UTS f602f072 exposes a tested release-96/deployed-function mismatch; no case edit, qualification, activation or admission was performed.
NEXT: ACU 074608M exact signed address; then Monash/Torrens/UQ no-intake-row cohorts.
RESTART LINE: Australian Catholic University 00004G | exact signed address | 074608M | read both ACU sheet tabs and inspect current signed evidence, binding, reader result and case/field route under release 96 | then Monash/Torrens/UQ no-intake-row cohorts.
LESSON: A correct typed output is not sufficient when the evidence is bound to two active courses. Compare the deployed scope predicate with the current coordination mandate before qualification; a single stored identity must not silently authorise a multi-bound case.


STARTED 21 Dec 2026, 08:52:13 AEDT · restart · Australian Catholic University 074608M exact signed address and governed binding route


## FC-13 · Australian Catholic University · 074608M exact signed address bound · 21 Dec 2026 08:56 AEDT

**Eligible configuration correction completed.** Fresh READER-STATUS.sql and FIELD-COVERAGE-ALL.sql show ACU has 149 active courses; both fees and intakes remain not switched on. Current gaps are official link 49, fees 37, intakes 67, deadline 145, description 59, delivery 23, English 23 and academic entry 57. This checkpoint changed only the course-page binding for 074608M.

- Course c52f2c94-7c81-4ba5-b4c9-8801dabd4959 was bound to the no-query address while stored evidence fe553b8f-a9a4-45e9-9120-10289eafcfb1 was signed at the exact international address with ?type=International.
- Re-find preview returned already_proven for the old no-query address. Under COORD FC-10/FC-11, I used the existing guarded security.course_page_rebind_v2 route for this one course.
- Result: relinked: identity cricos_code from the university's stored copy.
- Read-back: exact signed address, bound/read/cricos_code, evidence fe553b8f…, hash a04c5ab79d2327ef5ce51fe031e3562ad169cc1416ba9a0991ddc44246243a71, zero link locks and zero page blocks. The signed result prints only CRICOS 074608M, has international_view=true and returns no fee, no intake and no deadline.
- No reader draft, capture, qualification, activation or admission was created. S3-UniAdmit owns the link-only rerun and receipt/consumer verification. Fee and intake readers stay off until independently proven.
- Google Sheet read, updated, API-read back and visually verified: Field Configuration AU53 row 42; ACU 2027 rows 111 and 184. ACU entry 2027 rows 155–156 were read and left unchanged. Lesson commit: 73365eefe8c3850c03a2c89645b9f5a5426c8464.

RESULT: ACU 074608M exact signed international course address is now the guarded bound/read page; handed to S3-UniAdmit for link-only rerun; 0 admission gain by this lane.
NEXT: Monash University — mapping-level page_view suffix correction from COORD FC-12.
RESTART LINE: Monash University 00008C | shared page_view | active v26 has intl_url note "?international=true" but no suffix; inherited drafts fail current validation | confirm stored fee/intake case addresses carry the suffix, save one mapping draft with suffix, prove existing fee and intake outputs unchanged | then no-intake-row cohorts Monash 202, Torrens 70, UQ 49.
LESSON: Re-find can keep a no-query canonical address even when the exact signed international variant is known. Use the guarded rebind only on explicit authority, verify exact signed identity, and hand the course to UniAdmit rather than claiming the link was admitted.
Finished: 21 Dec 2026, 08:56:08 AEDT


## FC-14 · Monash University · shared page_view v28 tested draft · 21 Dec 2026 09:04 AEDT

**Configuration correction prepared; no self-release.** Fresh READER-STATUS.sql and FIELD-COVERAGE-ALL.sql show Monash has 537 active courses. Coverage before and after is unchanged: official link gaps 149, fees 209, intakes 235, deadline 534, English 14, academic entry 194, description 218, campus 0 and delivery mode 161.

- Active v26 declares `page_view.type=intl_url` and notes `?international=true`, but omits the suffix required by the current validator. All 20 current qualification sample addresses use that exact suffix.
- Saved draft v28 from v26 with exactly one added mapping key: `page_view.suffix=?international=true`. `security.mapping_module_compare_v1(26,28)` shows no changed or removed keys. The v28 schema check passes.
- Stored-page test set saved for both fees and intakes: five positives `e1a24e51…`, `fa1e5b70…`, `1e551ec1…`, `93f3912c…`, `c315ca56…`; negative `d875d4e8…`; wrong-CRICOS conflict `5e17167f…`; unchanged sibling `86d66b3f…`.
- On finished current-build job `eb60c752-e8b5-4326-af8d-53f797c90f51` (build `c769bd8e2940`, 9/9 done), all 16 version-digest-bound verdicts match: fees 8/8, intakes 8/8. Fee digest `4d80bb96881a61d05d5df4870f98a993`; intake digest `78f81d2bdc82804612a582ceab06f321`.
- Automatic compare submission for both modules returned `P0002 query returned no rows` because this university has no reviewed comparison baseline on that route. I did not retry or work around it; the exact stored-job case verdict route succeeded.
- Google Sheet updated, API-read back and visually verified: Field Configuration AU53 row 7 and Monash 2027 row 273. Lesson commit: `077c44e720a4c843b2778edf84c6da564bbd78fb`.

**COORD-S1 action.** Independently qualify and, if satisfied, release v28 as the shared page-view repair. Then tell S3-FieldConfig-EN to rebase its v27 English change onto v28 and rerun its own English proof. Do not treat this lane's tests as activation authority.

RESULT: Monash v28 is schema-valid and 16/16 stored-page controls match; coverage is unchanged pending independent qualification, activation and downstream admission.
NEXT: Monash 202 no-intake-row cohort; classify current stored pages and bindings without using unqualified v28.
RESTART LINE: Monash University 00008C | intakes | 202 no-intake-row cohort | inspect current stored pages and course bindings, classify printed no-row versus missing/unbound evidence, prepare only expressible configuration and eight-case proof | keep v28 inactive until COORD-S1 qualification; then Torrens 70 and UQ 49.
LESSON: A one-key shared page-view repair can be proven safely with exact stored-page cases when the reused job contains every case evidence and the cases are bound to the new module digests; matched cases still do not authorise self-activation.
Finished: 21 Dec 2026, 09:04:11 AEDT


## FC-15 · Monash University · 202 no-intake-row cohort classified · 21 Dec 2026 09:09 AEDT

**No safe intake-rule draft; upstream route separated.** Reconciled the exact 202 active Monash courses with no active intake row against current bindings, stored reads and current-build fields output.

- 31 are unbound; 20 of those have no stored evidence ID.
- 102 are bound but their stored page is not marked read.
- 69 are bound/read with an identity signal, but 46 have no `fields_v1` result on current build `c769bd8e2940`.
- The remaining 23 current-build results all return empty intakes: 19 `no_intake_pattern`, 4 `no_match`; 7 lack output identity and 1 is not an international view.
- Fifteen are signed, single-bound, international current results. Fourteen own-page texts print no course start label. 046125G alone prints “Start date Throughout the year”; that is non-dated and is deliberately excluded from the dated 2027 term rule. No mapping change can safely add a date for these fifteen.
- Therefore 179 are link/read/current-result work before another intake-rule proposal, while the 15 clean current pages are legitimate empty results rather than missed dated terms.
- Coverage remains unchanged: 537 courses; intake gaps 235, of which 202 have no active intake row.
- Google Sheet updated, API-read back and visually verified: Field Configuration AU53 row 7 and Monash 2027 row 274. Lesson commit `2edcac6282badfe16edf2caad07273a3c52968a4`.

**COORD-S1 action.** Keep the fifteen clean current results empty; do not convert “Throughout the year” to a dated intake. Route the 31 unbound, 102 unread and 46 no-current-result courses through their existing link/read owners. No new engine route requested.

RESULT: Monash's 202-course no-row cohort is now split into 179 upstream link/read cases and 15 current legitimate empty results; no intake rule, activation or admission.
NEXT: Torrens University Australia — 70 no-intake-row cohort, then UQ 49.
RESTART LINE: Torrens University Australia 03389E | intakes | 70 no-intake-row cohort | read both Torrens sheet tabs; reconcile row existence, bound identity-clean own pages, stored reads and current-build outputs; draft only when the own page prints an expressible commencement term | then UQ 49; keep Monash v28 pending COORD qualification.
LESSON: Count an intake-rule gap only after row, binding, read, current-build output, identity and audience checks; most of Monash's no-row cohort is upstream, not a missed term pattern.
Finished: 21 Dec 2026, 09:09:24 AEDT


STARTED 21 Dec 2026, 09:30:02 AEDT · restart · Monash v28 saved-version job and A6011 shared-address binding check; then Flinders v28


STARTED 21 Dec 2026, 09:50:56 AEDT · restart · FC-17 check live Monash and Flinders jobs for overlap, then UTS strict intake cases and Torrens/UQ intake gaps


STARTED 21 Dec 2026, 09:52:38 AEDT · restart · Torrens University Australia 03389E intake 70 no-active-row cohort


## FC-17 · 21 Dec 2026, 09:53:31 AEDT · saved manifests verified after s2114, independent review requested

S2-COORD holding COORD-S1 — two saved v28 drafts already tested by this lane. I checked both manifest versions, live bindings and security.mapping_case_verdict_v1 on c769bd8e2940. No replay, qualification or admission by me.

- Monash 00008C v28 job ca3371ab-84c7-409a-b480-580d6917c5a8 done 8/8. Fees and intakes each matched 8/8. Annual AUD expected = actual 58040, 45940, 58040, 107240, 47840, 59440 and two empties. Four S1+S2, one S1 only, three empties (1 Mar / 26 Jul 2027). Current A6011 e1a24e51 belongs to 0101140 only. **New readback** 084911K (077fde94) historical 2015 page is now mismatch / page_refused, no evidence or canonical link. Keep it held. Both modules current v26, gaps 209/235. Review v28 for both, retire v1–26 only after replacement and pointer checks, coordinate pending EN v27 rebase before retiring it.
- Flinders 00114A fees v28 job 1d1b5d07-56bd-4335-92ea-723a5dc3caca done 8/8. Matched 8/8, annual AUD expected = actual 41800, 48300, 46300, 46300, 23800, 50100 and two empties including 2779a7c1. Fees off, 184 gaps, one class 2, no predicted receipt. Review v28 and retire inactive v1–25 and v27 only after switch. Preserve intakes v26 and 119370H guard. 
- Register I/J/M/N rows 7 and 17 already record jobs. UTS v32 on 849890a3 strict 7/8 confirmed. Working UTS replacement separately. Concurrent restart has claimed Torrens at 09:52:38.


## FC-17 · 21 Dec 2026, 09:56:09 AEDT · UTS 00099F v33 strict cases complete, independent qualification requested

S2-COORD — qualify UTS fees and intakes on saved v33 job c6961d90-a20d-4526-9db0-91f9a641e1dd (fields_v1, c769bd8e2940, 10/10 reused, 0 failed, mapping SHA256 f861b1e2daf99ced1d302dff92610c6515b26acd1a711d6160f2a832e6fa18e6). Initial split 7dfc59bb (one new stored read, US$0.0005 estimated) and 3e741ef9 (nine reused). No paid capture or AI. Strict verdicts **16/16**. Same mapping as v32, fresh cases, no deletion. Replace active fees v28/intakes v29 only on independent pass. Retire v1–32 after switch only where unreferenced.

- Fees ab0c416816f322b66c32a31352e5bec5 expected = actual first_year AUD 2027. 8688e1e4, 8d31e4d2, af5aab0f 45880 each, 187ee66b 51015, 3b1c3bd6 51680, c212a625 53510 shared-code control, 0202ef85 52740 unchanged, 1bb415c8 empty. The latter has international_view=false and its two extracted intake rows also fail audience proof. No intake use of this fee negative.
- Intakes 83ea5c979af617a892f040cb28e8a8d4 expected = actual. 0202ef85 and unchanged c212a625 Autumn 15 Feb plus Spring 26 Jul 2027, 187ee66b/8d31e4d2/af5aab0f Autumn only, 2295b4a6 Autumn D 15 Feb, 3b1c3bd6 empty. 21 Dec 2026 · UTS 00099F · fees and intakes · s2114 rejected double-bound f602f072 on v32. Save the same mapping as a new draft and reset strict cases through the case setter. Single-bound 0100449 e1268b67 prints June Session 2026 and 2027 without a supported start day. Require empty dated output, never substitute Autumn or Spring. Job c6961d90-a20d-4526-9db0-91f9a641e1dd matched 8/8 per module on v33. SHA256 fd058d0588e0e0aa81669818e4eb8f734337c6119a1eea066db27bfd05d94bd2. Keep both f602f072 course bindings held.
- 404 courses. Links classes 1–6 = 336/1/0/1/66/0, fees 295/5/0/44/60/0, intakes 263/0/2/77/62/0. Both active pointers older build. Five current fee candidates are not five guaranteed fills. Whole-university UniAdmit only after activation. No receipts by FieldConfig.


## FC-18 · Torrens University Australia · 70 no-active-intake-row cohort classified · 21 Dec 2026 09:56:41 AEDT

**No safe intake draft; upstream work separated.** Fresh READER-STATUS and FIELD-COVERAGE-ALL show 191 active courses, current intakes v12, fees not switched on, and 77 missing 2027 intakes. Exactly 70 courses have no active intake row in any year; seven retain an active row from another year.

- 53/70 have no stored evidence: 43 bound URLs are fetch_failed, eight page-refused URL mismatches and two have no page row.
- 11/70 have stored evidence but the page identity mismatches the course.
- 6/70 have a stored/read current-build fields result, all correctly empty. Two are Peru/Vietnam country landing pages whose term/break dates are not course commencements; three share the Study Abroad page, which prints duration only; one HDR page says students work throughout the year and do not have trimester breaks, with no dated start.
- The governed re-find report found no eligible replacement for 69; 121768A has only a multi-code Master of International Hotel Management conflict and stays held.
- Current v12 already extracts exact dates from proper course pages. None of these 70 proves a missing expressible course-start pattern. No mapping draft, qualification, activation or admission was made.

**Register.** Field Configuration AU53 row 18, Torrens 2027 row 13 and new note row 317 were updated and API-read back. Torrens entry 2027 was read and left unchanged. Coverage remains 77 intake gaps; this checkpoint classifies the 70 no-active-row subset without claiming gain.

**COORD action.** Keep the six current empty results empty. Route the 53 missing-evidence and 11 identity-failure cases through the existing link/evidence/read work. No engine request.

RESULT: Torrens intake no-active-row cohort classified: 64 upstream link/evidence/read, 6 legitimate current empty; no mapping draft or admission.
NEXT: UQ 49 no-active-row intake cohort; current parallel STARTED lines own Monash v28 and Flinders v28.
RESTART LINE: The University of Queensland 00025B | intakes | 49 no-active-row cohort | read both UQ sheet tabs; reconcile row existence, current official link/binding, stored evidence, current-build output, identity/audience and printed course term; use the registered 2027 international calendar only after the course proves the term | no draft for upstream or absent terms; preserve active fees/intakes v23.
LESSON: Decompose no-row cohorts before changing a current reader; wrong-role pages, duration wording and year-round study are not dated starts.
Finished: 21 Dec 2026, 09:56:41 AEDT


## FC-17 · 21 Dec 2026, 10:02:20 AEDT · UQ 00025B intake draft v27 · independent review with holds

S2-COORD — **review only, keep activation held pending applicability**. v23 active, v27 uses intake-only v25 calendar correction and changes the dated selector to include Research Quarter 1–4 instead of also returning a dateless catch-all row. Explicit printed days only. Job 3c57b35f-0992-4bc7-b4cc-271c24aaf10d c769bd8e2940 v27 11/11 complete, strict matched 11/11. Mapping SHA256 95cf6e3fd31b6c52730e98207c6eea97ee3c22caffc810af611f55764c7e012b.
- 21 Dec 2026 · UQ 00025B intakes · 3c57b35f returned 10 exact 2027 research dates across 0100213, 0100215 and 094716G after replacing the dateless row pattern with dated Research Quarter 1–4. Check full signed text for paired registrations and conditional eligibility even when strict scope passes. No inferred offers. 74dc0e3a and bd2cc024 each Q1–4 1 Jan/Apr/Jul/Oct, 44009610 Q1 and Q3 only. First two full texts also name 0100214 and 0100216 respectively. All three contain conditional CRICOS approval in an undergraduate application section. Verify applicability to research programmes before release. Do not treat the other registrations as proved. 
- Unchanged controls 001944K, 001952K S1+2, 002042G S1, 002041G S2, 024647G S1+2+Summer. Expected = actual 22 Feb / 26 Jul / 29 Nov 2027. 082504G, 089662D mobility and 092445J 2026-only conflict empty. Retain v23 fees, v26 EN, v24 page-view work. Review retirement of v1–22 and v25 only after replacement and pointer checks. No admission.
- 386 courses, 60 undated 2027 gaps = 11 have active year-null rows and 49 no active rows. Of 49, 20 unbound/refused (11 page, 8 identity, one missing), 2 fetch/render, 6 identity mismatch, 12 not international, 9 signed international no-match (5 old requirement editions, one pre-2020 planner, 3 exchange/mobility pages). All four dated class 2 results across 60 fail strict scope. 002057M→111199A, 102796K→039545A, 082614B→081748G, 082618J→103508D. Do not release them.


STARTED 21 Dec 2026, 10:03:33 AEDT · FC-18 · Torrens 114 current international fee misses. Other restarts please take Bond then CQU to avoid overlap.

UQ FC-9 stored guide complete, source association unavailable. Single approved URL original_file capture 0ccbdd5b-95a4-452a-97cb-21213d9c2430 closed, 1 Firecrawl credit, 47446 remaining, no AI. PDF evidence bc4e7476-4eef-4a70-895e-22349778e609 SHA256 2aff7bb7a53b1da2f572148d3749ae4cd0d4405403eacb8318198ae65b4c16bd. Container pdf_tables 3bc2496e-f658-46e1-a023-c7e7033aa3c9 read 44/44, no ruled table. Signed page 3 (printed p1), Important dates shows classes 22 Feb and 26 Jul, separate from 19–23 Jul orientation and 23 Jul enrolment. Fact source 118f9ce9 still found without evidence pointer. Registration does not attach an existing copy and provider_facts_read scrapes again and parses at edge. Route to COORD for governed association of this stored copy. No recapture or inferred offers.

## FC-19 · The University of Queensland 00025B · 49 no-active-intake-row cohort classified and reconciled · 21 Dec 2026 10:04 AEDT

**Classification complete; no false intake offer created.** Fresh READER-STATUS and FIELD-COVERAGE-ALL show 386 active courses, current fees/intakes v23 and 60 missing 2027 intakes. Exactly 49 courses have no active intake row; the other 11 missing courses have an active year-null row.

- 28/49 are upstream: 20 page/identity refused or missing, two fetch/render failures and six identity mismatches.
- 21/49 have a current stored/read page but no applicable 2027 international course offer: 14 requirement/catalogue history pages, two archives, two research-mobility pages, two student-advice pages and one faculty study-abroad page. Historical semester structures, a recommended research-quarter window and duration/advice text do not prove a dated course start.
- The re-find report places all 49 outside its eligible replacement population. No guarded apply was attempted.
- Four dated results across the wider 60-gap cohort fail strict course identity and stay held: 002057M→111199A, 102796K→039545A, 082614B→081748G and 082618J→103508D.
- Active v23 already reads exact current phrases from proper course pages. This checkpoint made no mapping draft, qualification, activation or admission.

**Concurrent FC-17 reconciled, not self-approved.** FC-17's independently produced v27 research-quarter draft reports the same 49-course split (28 upstream, 21 no applicable match). This report neither qualifies nor rejects v27. Its conditional research-program applicability remains a separate COORD review; the calendar cannot create an offer where an exact course page has not proved the applicable term.

**Register.** Field Configuration AU53 row 25, UQ 2027 row 13 and new note row 854 were updated and API-read back. UQ entry 2027 was read and left unchanged. Coverage remains 60 intake gaps; this checkpoint classifies the 49 no-active-row subset without claiming gain.

**COORD action.** Keep the four wrong-identity dated results held. Route the 28 upstream cases through link/evidence/edition correction. Review FC-17 v27 applicability independently before any switch-on.

RESULT: UQ no-active-row intake cohort classified: 28 upstream and 21 current stored pages with no applicable offer; no mapping change or admission by this checkpoint.
NEXT: FC-18 priority: Bond fees — 93 current-build international pages print a fee and 2027 while the active rule returns no_match/no_fee_pattern; Torrens 114 was claimed by another restart at 10:03:33.
RESTART LINE: Bond University 00017B | fees | 93 current-build international pages print fee + 2027 but the active fee rule misses them | inspect five printed fee wordings, then prepare one mapping draft for the expressible pattern, period or table rule; prove 5 positive, 1 negative, 1 conflict, 1 unchanged sibling on stored pages | do not annualise, do not use domestic pages, do not activate or admit; hand tested draft to COORD-S1.
LESSON: A current calendar or historical semester structure cannot create an intake offer; split no-row cohorts into upstream failures and applicable own-page evidence before changing a reader, and keep concurrent draft qualification separate.
Finished: 21 Dec 2026, 10:04:00 AEDT


## FC-18 · 21 Dec 2026, 10:08:57 AEDT · page-level fee and year flags produce false positives

- 21 Dec 2026 · Torrens 03389E fees · 114 course bindings, 113 distinct matching stored copies. Every 2027 label relates to dates or intake. 98 bindings include salary amounts, 16 have no dollar figure, 110 refer to the international fee schedule. Nursing 0100910 be0d9dad job f9460053 quotes a 2026 whole-course estimate. Require the actual 2027 international schedule and printed period. No fee draft or admission. Three central registrations 805008cc/caa4d0b6/95d2505e say no_values. Leave schedule work to C1. Other non-course pages excluded (Peru, Vietnam, Argentina, BMIHMS study abroad).
- 21 Dec 2026 · Bond 00017B fees · 93 candidates on 90 matching stored copies. Only two copies contain dollar amounts, a $5 billion fund testimonial and a $300 materials estimate. 8bf29b9e prints 2027 in the intake selector. Require populated international fee rows before changing the reader. Existing parallel Bond restart owns its decision. No duplicate draft.
- CQU 8034c749 prints 2026 $35,040 and “2027 fee not available”. UNSW 5e37d3ed A$43,650 belongs to 114315M, not 000725G. Curtin ff79504f cohort includes domestic first-year fees. Federation 570882a8 is a contribution. Keep these controls out of the international fee matcher. Requiring the exact fee block year, audience, basis and CRICOS before counting potential gains will narrow the 552.
- Flinders 121143A ecc3eba1 and 121289E 2b32147c have paired 2027 amounts. Checking the exact columns and v28 selector. 074797A e903bbc7 prints 039816E. No activation.


## FC-18 / FC-19 · 21 Dec 2026, 10:15:52 AEDT · Flinders v29 replaces pending v28 · one missing fee proved, dual review requested now

S2-COORD — use **v29** saved job **33c79365-5e5f-43ba-95dc-a781abbbfeb2**, c769bd8e2940 24/24 reused, 0 failed, mapping SHA256 dd02a424ce15a3fdb8c98b9ac4022d0f775e369f053e962884c88d9d7070cda4. Strict verdicts 30/30. Based on active v26 with intake keys unchanged, v28 page_view and original fee selector retained, one new fee alternative. No other module active. Check full mapping digest as the module digests alone do not distinguish these pattern changes.
- 21 Dec 2026 · Flinders 00114A · v29 job 33c79365 · A long match truncated the price from the proof quote. Match the two annual headings and exactly two 2027 FFP prices ending at Delivery mode. Verify the second price against international column order. 121143A A$46,400 and 043767G A$48,300 passed. Mixed CSP, third price, malformed and wrong-year controls stay empty. Fees 22/22 and intakes 8/8. Require the saved job and full mapping hash. Exact current MBA AI 121143A course 465bbbee-dc0a-468f-8797-44289ef5038f, evidence ecc3eba1-74fb-4114-ab3e-7471301cb2e6 SHA256 ac7d0df8d61059d8b4f701942c1da31138d7e8687b8f20c589593c380f2c940b. Annual international AUD 46400, domestic 38500 excluded. Still no 2027 fee. Biotechnology a586d382 48300 unchanged, domestic 39600 excluded. Both exact stored blocks ordered VIEWING DOMESTIC INTERNATIONAL, 7/7 proof bits correct. New alternative relies on that paired layout, check column order independently.
- Fees expected = actual, v28 six retained positive amounts and two negatives unchanged, two additional positives and 12 additional empties. 102682J malformed 3810 vs retained 38100, 111884B three-price and 107693K mixed years all held. Exclude 121289E shared identity. Preserve 119370H current-copy protection. Intake expected = actual 107185H, 088518J, 075594D, 102685F both 1 Mar and 26 Jul, 121084G and 121093F 1 Mar only. 0101593 and 011339D empty. All six positive course date sets match existing active starts.
- Before 483 courses, fees off 299/483, intakes v26 154/483. Independently qualify both modules and activate only on pass. Retire unreferenced v26–28 after both switches, retain protected intake holds. UniAdmit whole-university fees then verify 121143A by receipt and Website/Zoho. No admission by FieldConfig.


### 21 Dec 2026, 10:21:06 AEDT · FC-19 UNSW 00098G · consolidate fees v26 and intakes v14 → draft v27
- Provider 22657140-1cb0-4fa7-91df-90518ea8b35b. v26 contains the v14 intake keys. Kept v26 byte for byte, including its fee proof, excluded c9df6fb1. Saved draft v27, full mapping SHA256 408d57303e01e0a70ac2f44cdd599e885223dbea3f2fb72bae64a43576867bc0. Build c769bd8e2940. Job b176574a-0709-4522-aaca-011ca4a82041 done 16/16 via reuse of 95b0e8aa and a6d72969. Strict scope and case verdicts 16/16. No rule widened.
- Fees 8/8. 2027 first-year AUD expected = actual 103145D 32500, 056227G 65000, 106117F 62500, 119744E 63500, 000733G 62000 (whole degree 63000 excluded), retained 068782C 59500. All eight proof booleans correct on all six. 000831E old copy and 068782C prior year empty.
- Intakes 8/8. 2027 commencement 15 Feb only for 001934A, 028068E, 059028A. 0100680 and 038415G also 31 May and 13 Sep. 075263A Terms 1 and 3 only. Exact matches to retained dates. 000734F and 000964C research copies empty. Do not infer new starts.
- 648 active courses, 372 fee and 206 intake gaps. Independently qualify both fields against this job before switching, retire superseded versions when unreferenced. No admission or expected new yield from consolidation.


### 21 Dec 2026, 10:29:47 AEDT · FC-19 Curtin 00301J · ten missing fees · v39 for independent review, intake pause stays
- Provider 982fb12f-41ed-4358-9d1b-d7422b3089dd. Active fees v28 and intakes v35 differ only by intake patterns. Draft v39 from both. Build c769bd8e2940, SHA256 dbf41b7cc07672a13e130fad70a4633b9b6b9e3b53c605e98d5840f80ec0afc0, job 7389e3cd-09f2-4dc4-9dd3-a9bd46c1c613, 21 signed pages reused from a689f58c and 5537d4a4. Strict verdicts 31/31. Fees 21/21, intakes 10/10. 
- 373 courses, 106 missing fees. 78 lack official links. Of 28 linked, 23 have a stored exact international variant. 10 match the CRICOS and printed first-year fee. Reject 099598B → 033859J and 103853J → 095948F. All ten candidates still point to older non-region copies. Independently qualify both modules. Check current binding, locks and existing records. Use the governed international copy selection for fee-only processing and send to UniAdmit when cleared. No override, no annualisation, no change to protected intakes or retained fees. Verify receipts and Website/Zoho. No admissions claimed.
- All 19 fee positives returned the exact first_year 2027 amount and eight correct proof flags. Nine retained amounts unchanged (050336F 47652, 073667G 47116, 093502G 45822, 114592A 46882, 003868A 42664, 007289K 49654, 0100583 47028, 066674A 41870, 094933K 48012). Existing annual/indicative_annual basis requires separate review. Domestic 014167F and older 043957B returned no fee.
- Do not promote v37/v38. 014167F domestic 58272177 falsely passed the audience flags on both. v39 removes the application-row matcher and requires the student visas pathway in the session patterns themselves. 014167F domestic, 066674A and 094933K empty. 050336F, 073667G, 093502G, 114592A 15 Feb only. 003868A, 007289K, 0100583 also 19 Jul. These dates are from approved calendar cf76e279, not quoted days. Application dates excluded. 014167F live starts use separate international evidence 41205603. No intake release requested.

|CRICOS|2027 international first-year AUD expected = returned|Course|Current binding|19 Dec signed international evidence|
|---|---:|---|---|---|
|014167F|24828|bc1af5c7-d36f-4be2-abfe-d1b0fff673aa|58272177-4b4b-4ee8-ae0c-8612e9ab25ea|0d31cf59-d545-4a9c-b6d4-311d867d9be7|
|018030B|19641|afae30f5-b9fd-4c3b-9975-dd365bd55869|f800c1ab-bf8c-4e44-9797-d0e5161f53e6|94871d87-03f6-49ac-82b3-30a9cf977b15|
|043957B|41895|27f4b69f-e9db-4250-838d-1ad6d4fc6441|cec9da15-c985-4285-ab9c-563c3ec3d9ff|13621a2e-02ab-4725-ad7e-4e8454a5aa0e|
|043971D|44982|f9972da2-2c60-4638-aa11-e518f7307ce0|de40df78-8674-497a-9248-7b6e892c8bcc|50455c86-a891-4fac-9085-472d57318cf4|
|043998D|44982|c1c025c1-ad77-45ac-9627-df4d3dee9d8a|9864de17-d40c-4f1c-b5dd-5faf3e004692|49612b15-78d7-42f4-93e2-5c12d326f729|
|051616A|25027|3ebe6d50-a582-4fc7-ab4d-b4b7ab910a8e|95306892-32a0-463d-b0af-708c9941a064|c6d8d81a-21c5-4c35-9dc2-3d90c0f53910|
|074652G|22284|af9facef-3680-4983-9dd5-54a4255ed41a|110dbcc4-fa0f-4ebb-84e3-23df55f9c9d4|74960053-14e1-4829-be7b-3d06af38e33d|
|107665C|21490|988ef65c-8bbd-483e-ba0e-201fe17540f5|fb56eb24-adb8-4a73-a1ce-37f487f0119e|75031a5e-2600-42ee-99ac-a7b78b686539|
|114119D|20092|5fb6ae83-bb2f-4ec6-bbf8-1381ae9f18ad|702a5cf2-4b48-4f97-99b7-396253ca0bb0|81d182b4-d7ed-4e98-94a6-b64f713e0194|
|121216M|21154|440df9fc-3a0e-4602-b7a9-d51a11c99905|311d82fa-4cb1-43c3-8b4b-ccd56250d83d|7ff6124f-2f92-4e8b-9873-3b4a4cd461e3|


CLAIM 21 Dec 2026, 10:31:55 AEDT · Torrens University Australia · fec52f92-a8a3-4de8-a862-06f355e4e2f7 · links, fees, intakes, deadline, description, delivery mode, campus · S3-FieldConfig


### FC-20 · 21 Dec 2026, 10:34:03 AEDT · prior work transferred, Torrens only under claim
The five requested records and the three additional open reviews are saved with current class counts, case evidence and next steps. These transfers confer no approval. Earlier case requests are superseded by the saved versions listed. No activation, admission or consumer gain from this lane.

- BLOCKER · Torrens University Australia · fees · 191 · source · be0d9dad and f9460053 · S3-FieldConfig · verify signed 2027 international tuition schedule

- BLOCKER · Monash University · links · 1 · layer4 · 077fde94 · Layer 4 · current correct 084911K page

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · Monash University · next: Have COORD recheck v28 for both modules against v26 and coordinate EN v27 before retirement. Verify current A6011 and keep 084911K held. [Record](../../universities/543b87b8-monash.md)

- BLOCKER · Flinders University · fees · 1 · layer4 · 121289E shared identity · Layer 4 · one exact active course

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · Flinders University · next: Qualify v29 fees and intakes together against live v26. On switch, request whole-university fees and check 121143A receipt and both consumers. [Record](../../universities/0a42da16-flinders.md)

- BLOCKER · University of Technology Sydney · intakes · 1 · layer4 · f602f072 · Layer 4 · binding resolved

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · University of Technology Sydney · next: Use v33 saved case set for independent fee and intake review against v28/v29. Never accept the double binding. Measure both fields after activation. [Record](../../universities/9d22a19e-uts.md)

- BLOCKER · Australian Catholic University · links · 1 · source · fe553b8f-a9a4-45e9-9120-10289eafcfb1 · S3-UniAdmit · confirm current exact address before whole university links

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · Australian Catholic University · next: Check UniAdmit link-only follow-up for 074608M and both consumers. Exclude prior non-course pages. Build both missing readers from verified course and central evidence. [Record](../../universities/030992c3-acu.md)

- BLOCKER · Adelaide University · fees · half-year cases, count pending · config-cannot-express · FC-18 Adelaide · COORD · approved printed period support

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · Adelaide University · next: Reconcile UA-14 whole-university fee receipts. Rebuild intakes v19 on current pages in a single draft preserving v21 fees and prove both modules. [Record](../../universities/de2201a1-adelaide.md)

- BLOCKER · Curtin University · intakes · 222 gaps · layer4 · 58272177 and calendar cf76e279 · COORD · protected intake pause explicitly released

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · Curtin University · next: Independently review v39, use 19 Dec international copies for the ten fees only. Preserve intake pause. Reconcile the nine existing fee bases separately. [Record](../../universities/982fb12f-curtin.md)

- BLOCKER · UNSW Sydney · fees · 1 · layer4 · 5e37d3ed · Layer 4 · 000725G has its own page rather than 114315M

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · UNSW Sydney · next: Check v27 against both pointers. Recheck course-specific signed commencement year under latest mandate before any switch. No new yield assumed. [Record](../../universities/22657140-unsw.md)

- BLOCKER · The University of Queensland · intakes · 60 gaps · no-route · 118f9ce9 and bc4e7476 · COORD · stored calendar attachment supported

HANDED-ON 21 Dec 2026, 10:33:30 AEDT · The University of Queensland · next: Get approved link of existing calendar to 118f9ce9, then prove scoped term matching and v23 fee parity. Never promote v27 on extraction alone. [Record](../../universities/e55396d2-uq.md)

Register update verified on Field Configuration AU53 and Monash, UTS, UQ, Torrens, Bond, CQU, UNSW, Curtin, Federation, Adelaide, ACAP and Flinders 2027. Curtin rows 606–608 and ten course actions retain the 19 Dec international evidence. UNSW row 1087 records dual proof. Links to private registers omitted.

BLOCKER · Torrens University Australia · links · 7 class 2 · layer4 · 2d5d0f31, 05f65e0a, 8bcc9ec4, e3d09a31, 2235c988, bfcb4e66 · Layer 4 · verify course-specific roles, edition and identity before release. Diploma, country, shared and wrong-code pages must not be written on the strength of the class flag.


### P0 · 21 Dec 2026, 10:36:53 AEDT · Torrens 03389E · nine active starts lack international course proof

BLOCKER · Torrens University Australia · intakes · 3 courses / 9 active rows · engine · 53665177-8d96-4134-9cef-abaa645db42c · COORD → S2-Build · verify audience and CRICOS guard, review existing rows through governed incident route before any replay

Read the actual retained source bytes. Counselling 102917F and 102918E print Student Domestic only beside the start block. Herbal medicine 121236G prints 099641D instead, with no 121236G. The dates themselves occur on those pages. Applicability fails. Do not treat as proven international starts. Check Website/Zoho exposure independently. No withdrawal, replacement, activation or replay by this lane.

| CRICOS | 2027 start | Active intake id | Retained source |
|---|---|---|---|
|102917F|2027-02-15|87c99317-c865-49b3-9a11-a67710e022c4|5ad9c3be-4638-45f1-a439-76b2d2bc8106|
|102917F|2027-05-31|6bede3cc-58d9-4df3-84dc-be24f14b572d|5ad9c3be-4638-45f1-a439-76b2d2bc8106|
|102917F|2027-09-13|180b2027-5463-483b-b6d2-4f22abea2724|5ad9c3be-4638-45f1-a439-76b2d2bc8106|
|102918E|2027-02-15|3594a637-276b-491d-b037-1533336ea750|b1bb68df-c7b4-4b71-bd9e-2ab66854f31f|
|102918E|2027-05-31|f87e91ef-eb1b-4e32-9738-d2f647640efd|b1bb68df-c7b4-4b71-bd9e-2ab66854f31f|
|102918E|2027-09-13|8e76ab10-6eca-454e-9adb-2d88aba484ba|b1bb68df-c7b4-4b71-bd9e-2ab66854f31f|
|121236G|2027-02-15|9f62762f-1d89-4341-a18d-0b99d8a9acfd|8b21166b-9273-44ed-827d-22c21049f8e7|
|121236G|2027-05-31|5a92052e-2cc9-46f9-8d4f-a8cbfa154634|8b21166b-9273-44ed-827d-22c21049f8e7|
|121236G|2027-09-13|2d21b68c-8c5e-4449-b963-408f9739db06|8b21166b-9273-44ed-827d-22c21049f8e7|


### 21 Dec 2026, 10:41:29 AEDT · FC-20 Torrens · operational hold and restart

- BLOCKER · Torrens University Australia · links · 7 class 2 · layer4 · 2d5d0f31, 05f65e0a, 8bcc9ec4, e3d09a31, 2235c988, bfcb4e66 · Layer 4 · require a course-specific role and correct identity
- BLOCKER · Torrens University Australia · links · 10 other bound and 60 without bound evidence · source · refind 69 no_proven_page and 4 conflicts across its own scope including 991cea98 and ba7a9439 · S3-FieldConfig · verified own-site course pages available
- BLOCKER · Torrens University Australia · links · 2 retained links to audit · layer4 · 090247J 246fc069 Peru and 094855G 8bcc9ec4 shared study abroad · COORD · establish course-specific links before replacement
- BLOCKER · Torrens University Australia · fees · 191 · source · caa4d0b6, 805008cc, 95d2505e · COORD / C1 · signed official 2027 international fee schedule and printed period available
- BLOCKER · Torrens University Australia · intakes · 5 class 2 · layer4 · 66e501d3-9f30-48d4-8c6a-197c869b35a2 · Layer 4 · clear wrong diploma and multi-registration scope
- BLOCKER · Torrens University Australia · intakes · 15 other bound and 57 unbound · source · 869e1758, e45f919b, 8bcc9ec4, refind report · S3-FieldConfig · course-specific international 2027 start proof available
- BLOCKER · Torrens University Australia · intakes · 1 failed control · config-cannot-express · bfcb4e66-2fde-4219-bc9e-38b8b9f2b696 · COORD → Platform Admin · guarded binding refusal for 121236G where heading prints 099641D, retain wrong-code regression
- BLOCKER · Torrens University Australia · deadline · 191 · no-route · 82543196-b0c7-4393-97b1-64a4f260ced6 · COORD · international course closing source and live route
- BLOCKER · Torrens University Australia · description · 93 · no-route · 972307f8 and 583b0738 · COORD · signed course overview route enabled
- BLOCKER · Torrens University Australia · delivery mode · 69 · no-route · 435822f8 and 38515a4f · COORD · signed international mode route enabled with mixed-mode support

- The retained three-course issue is recorded above with the nine active intake IDs. No withdrawal or replay. Verified the register in Field Configuration AU53 row 18, Torrens 2027 rows 319–326 and nine course rows. Lesson in LESSONS-FIELD-CONFIG.md. Seven fields reviewed. Campus 191/191. Live links 114, fees 0, dated intakes 114, deadlines 0, descriptions 98, delivery 122. Same live picture before and after. No closure. v14 fails 121236G even though the domestic and diploma controls are empty. Do not qualify or remove the failing case.
- Post-transfer read-back, superseding pending qualification requests. COORD activated Monash v29, Flinders v30, UTS v34, Curtin v40 and UNSW v28 for both fees and intakes. The five saved mappings equal the tested drafts, verified against active module pointers. Updated each university record and read back AU53 rows 7, 17, 20, 16 and 8. All ten Curtin fee gaps and Flinders 121143A remain open. Preserve the Curtin pause. Verify fee-only admission receipts and both consumers. Reader exceptions 35, down from 38. No admissions attributed to this run.

HANDED-ON 21 Dec 2026, 10:41:29 AEDT · Torrens University Australia · next: Resolve 121236G versus 099641D through governed identity review, retain the failed control, retest v14 and obtain the 2027 fee schedule. [Record](../../universities/fec52f92-torrens.md)

RESULT: Torrens v14 held 23/24. No activation requested. Admit now gain 0.
NEXT: Torrens only under FC-20. Recheck the claim and incident before continuing.
RESTART LINE: Torrens | links, fees and intakes | v14 HOLD | e00d7a32-062b-437c-b73b-2b190eb6c905 | COORD identity review and 2027 fee schedule | resolve 121236G against 099641D and retest all 24 cases
LESSON: A title match cannot resolve a conflicting printed CRICOS code.

STARTED 21 Dec 2026, 10:52:22 AEDT · restart · resume handed-on Torrens University Australia; resolve 121236G identity conflict, current fee-source state and remaining seven-field closure.
CLAIM 21 Dec 2026, 10:52:22 AEDT · Torrens University Australia · fec52f92-a8a3-4de8-a862-06f355e4e2f7 · links, fees, intakes, deadline, description, delivery mode, campus · S3-FieldConfig


### 21 Dec 2026, 10:56:09 AEDT · Torrens 03389E · restart resolution and hand-over

HANDED-ON 21 Dec 2026, 10:56:09 AEDT · Torrens University Australia · configuration cannot safely resolve the retained identity conflict; fee schedule is still absent.

- Mandated registers rerun. READER-STATUS: fees off; intakes current v12; two old versions not retired. FIELD-COVERAGE-ALL unchanged: links 77 gaps, fees 191, intakes 77, deadline 191, description 93, delivery 69, campus 0. FIELD-PICTURE unchanged: links 114 admitted / 7 class 2 / 10 bound / 60 linked-unbound; fees 0 / 131 bound / 60 linked-unbound; intakes 114 admitted / 5 class 2 / 15 bound / 57 linked-unbound.
- Read the live v12 and held v14 mappings. Both already declare `identity.rule=cricos_on_page`. v14 can detect one printed CRICOS before the international block, but the extraction pattern has no assigned-course value to compare. It therefore still returns 099641D's legitimate dates for title-twin 121236G. Excluding 099641D would damage the valid course. No safe configuration-only v15 exists; keep v14 off and keep all 24 controls.
- Queried the current central route: zero `fee_schedule_registrations` for 03389E and zero fee-schedule work rows for provider fec52f92. FC-21 correctly assigns all 191 fee gaps to C1 #2390, not page-rule widening.
- Sheet updated and verified: Field Configuration AU53 row 18; Torrens 2027 row 327. University record and lessons updated. No activation, admission, receipt, Website gain or Zoho gain. No temporary setting applied.

BLOCKER · Torrens University Australia · intakes · 1 failed control · config-cannot-express · bfcb4e66-2fde-4219-bc9e-38b8b9f2b696 / e00d7a32-062b-437c-b73b-2b190eb6c905 · COORD → Platform Admin · guarded assigned-course CRICOS versus printed single-CRICOS comparison is live, then retest the retained 24-case set

BLOCKER · Torrens University Australia · fees · 191 · source · fee_schedule_registrations=0 and fee-schedule work=0 for 03389E · COORD / C1 #2390 · signed official 2027 international fee schedule with printed period is registered

RESULT: Torrens remains 114 links, 0 2027 fees, 114 dated-intake courses, 0 deadlines, 98 descriptions, 122 delivery-mode rows and 191 campuses. v14 remains HOLD 23/24. Gain 0.
NEXT: COORD keeps the two exact hand-offs above. Do not ask FieldConfig to weaken the identity control or repeat the fee-page sweep.
RESTART LINE: Torrens | links, fees and intakes | v14 HOLD | e00d7a32-062b-437c-b73b-2b190eb6c905 | COORD identity guard and C1 #2390 fee schedule | after guard is live, retest the same 24 cases; otherwise keep v12 and v14 off
LESSON: A declared cricos_on_page rule is insufficient when extraction cannot compare the printed code with the assigned course; never repair it by excluding the legitimate twin code.

### 21 Dec 2026 11:00:00 AEDT · Torrens 03389E · identity-gate and consumer-exposure supplement

- Fresh re-find for 121236G: `no_proven_page`. The current raw binding remains `bound/read/exact_title` on bfcb4e66, while `stored_copy_identity_v1` returns no identity row.
- Live `course_page_check_v1` still returns `identity_proof/pass` with `own_code=false`, `names_course=true` and `other_courses_on_page=1`. The signed page prints 099641D, not 121236G. This is an engine identity defect; configuration cannot compare the assigned CRICOS and must not exclude the legitimate twin.
- Website v3 and Zoho v3 both expose 15 Feb, 31 May and 13 Sep 2027 for each of 102917F, 102918E and 121236G: nine rows total. No correction, activation or replay by FieldConfig.
- Sheet `Torrens 2027!A328:G328`, university record and lessons updated/read back. Central fee registration/work still zero. Required audits unchanged; gain 0.

BLOCKER · Torrens University Australia · intakes · 3 courses / 9 consumer-visible rows · engine · 53665177-8d96-4134-9cef-abaa645db42c and bfcb4e66-2fde-4219-bc9e-38b8b9f2b696 · COORD → S2-Build · correct through the governed incident route; require assigned-course/printed-CRICOS agreement before v14 retest

RESULT: Torrens v14 remains HOLD 23/24; nine unproved starts confirmed live in Website v3 and Zoho v3; no activation or admission; gain 0.
NEXT: Torrens only. COORD/S2-Build corrects the incident and identity guard; C1 #2390 still needs the signed 2027 international schedule.
RESTART LINE: Torrens University Australia | intakes, fees, links, deadline, description, delivery mode, campus | v14 HOLD | e00d7a32-062b-437c-b73b-2b190eb6c905 | COORD/S2-Build identity correction and C1 #2390 | correct the nine consumer-visible rows, deploy assigned-course/printed-CRICOS guard, retest the retained 24 cases; stay on Torrens
LESSON: Exact-title proof must not pass when the signed page prints a different CRICOS; consumer exposure must be checked before hand-off.

STARTED 21 Dec 2026, 11:23:07 AEDT · restart · resume Torrens University Australia; check COORD/S2-Build identity incident, fee-schedule source and all seven-field closure.


RESULT 21 Dec 2026, 11:27:27 AEDT · Torrens restart completed from current main. Required READER-STATUS.sql, FIELD-COVERAGE-ALL.sql and FIELD-PICTURE.sql are unchanged: links 114/191, fees 0/191, intakes 114/191; deadline 0/191, description 98/191, delivery 122/191, campus 191/191; 0 course gain. Live head remains 20261217196600; course_page_check_v1 still does not compare assigned CRICOS to the single printed CRICOS. No governed correction/on-demand request or control event exists since 11:00 for incident 53665177, provider fec52f92 or 121236G. v14 remains HOLD and was not replayed. C1 #2390 still has no Torrens fee-schedule registration/work. Sheet read back at Torrens 2027!A329:G329. University record and lesson committed.
BLOCKER · Torrens University Australia · intakes · 3 courses / 9 consumer-visible rows · engine · incident 53665177-8d96-4134-9cef-abaa645db42c; live head 20261217196600 lacks assigned-course/printed-CRICOS agreement and no governed correction request exists · COORD → S2-Build · deploy the guard and correct the nine rows through the governed route, then return the retained 24-case manifest
BLOCKER · Torrens University Australia · fees · 191 · source · no registered signed official 2027 international schedule for 03389E · COORD / C1 #2390 · register the schedule with printed period
NEXT 21 Dec 2026, 11:27:27 AEDT · Stay on Torrens. After the identity guard and correction are live, rerun the retained v14 manifest and require 24/24; separately process the C1 #2390 schedule when registered. Do not repeat the course-page fee sweep.
RESTART LINE: Torrens University Australia | intakes, fees, links, deadline, description, delivery mode, campus | v14 HOLD | e00d7a32-062b-437c-b73b-2b190eb6c905 | COORD/S2-Build identity correction and C1 #2390 | correct the nine consumer-visible rows, deploy assigned-course/printed-CRICOS guard, retest the retained 24 cases; stay on Torrens

STARTED 21 Dec 2026, 11:34:29 AEDT · restart · Torrens University Australia, verify intake identity correction and fee source, then work remaining gaps.

## 21 Dec 2026, 11:40:32 AEDT · P0 · FC-22 / QA-17 · Torrens additional exposure
BLOCKER · Torrens University Australia · intakes · 2 additional courses / 6 active 2027 rows · engine · 102916G c9f14a93 job 3591dc07 and 103344H bb6fd762 job 5e7f09b4-e485-4ea9-987f-9db0b4a3d5d3 · COORD / QA-17 · reconcile these six with the nine before submitting the withdrawal scope, and test domestic-only pages separately from release 102 §3
Both exact source snapshots match their page_text_v1 hash. Each start block says Student Domestic, with no assigned CRICOS in the signed text. Website v3 and Zoho v3 return all three dates for each via CRICOS (IN), also all nine for 102917F, 102918E and 121236G. Total under review 15, no withdrawal or replay. 53665177 is a page-text job reference. The single-code check alone cannot resolve the domestic-only controls.
- 102916G · 2027-02-15 · intake 41fd8a9b-c3e5-402e-98d0-4f08251785a5 · source c9f14a93-7a47-4edb-ba3e-e81382b15ebd
- 102916G · 2027-05-31 · intake 44452e7e-c6a3-4749-b58f-820880ec281b · source c9f14a93-7a47-4edb-ba3e-e81382b15ebd
- 102916G · 2027-09-13 · intake 9086b849-97df-41f1-9caa-3b14590e2d0f · source c9f14a93-7a47-4edb-ba3e-e81382b15ebd
- 103344H · 2027-02-15 · intake 8e005604-625f-4558-b6b4-e1afbe3eea00 · source bb6fd762-81dc-483b-8955-3365c5864097
- 103344H · 2027-05-31 · intake 24de5287-142d-475a-b6a3-204c58ed7d50 · source bb6fd762-81dc-483b-8955-3365c5864097
- 103344H · 2027-09-13 · intake cb38c612-0c25-4e4e-909c-6c2ddb5001a0 · source bb6fd762-81dc-483b-8955-3365c5864097
BLOCKER · Torrens University Australia · official links · 2 retained wrong roles · engine · 090247J 246fc069 Peru and 095357G 9da599f2 Argentina, job 819f6b4c · COORD / QA-17 · both consumers return the country landing URL as official_url, review separately and require own course role before replacement

## 21 Dec 2026, 11:41:17 AEDT · P0 FC-22 · two confirmed non-starts
BLOCKER · Torrens University Australia · intakes · 095357G / 2 confirmed non-starts in both consumers · engine · ca451cfa-eaae-49f3-bc22-4f084bc2af59 signed job 5903245b-6463-4006-890e-9655985184ec · COORD / QA-17 · add to governed correction review now, reject country pages and end or vacation columns
- The stored Argentina page's table reads Inicio / Termino / Vacaciones. Trimestre 4 starts 02 Nov. 07 Feb 2027 is the term end (intake fdfa0292-84cb-4e0c-b874-92c4f0dff981). 14 Feb 2027 ends the holiday period (intake 5ee8502d-3c75-42de-98a3-37e9c6647c3e). Website and Zoho v3 IN both return these as start_date. No replacement start inferred. Total review now 17 rows across 6 courses, including the original nine, six further domestic-only and these two wrong roles.

BLOCKER · Torrens University Australia · links · 7 class 2 + 10 class 4 · layer4 · 2d5d0f31, 05f65e0a, 8bcc9ec4, e3d09a31, 2235c988, bfcb4e66, 991cea98, ba7a9439 · Layer 4 / COORD · exact own course header, single applicable offering and role resolved
BLOCKER · Torrens University Australia · links · 57 class 5 · source · 50ec38ae Naturopathy 099643B vs 121237F, d1edcf3b 121804B domestic · UniScout / COORD · current eligible stored international course pages
BLOCKER · Torrens University Australia · links · 3 class 5 · layer4 · 102490F 6e23f2d3, 121768A b44030fd and manual 099355K 5b679cd3 · Layer 4 / COORD · competing codes resolved and Student Hub manual binding independently reviewed
BLOCKER · Torrens University Australia · links · 094855G retained · layer4 · 8bcc9ec4 · Layer 4 · resolve 3 Study Abroad variants
BLOCKER · Torrens University Australia · fees · 191 · source · 805008cc, caa4d0b6, 95d2505e no_values · COORD / C1 #2390 · signed 2027 international schedule with printed period registered
BLOCKER · Torrens University Australia · intakes · 5 class 2 + 15 class 4 + 57 class 5 gaps and original 9 rows in 3 populated courses · engine · v14 e00d7a32-062b-437c-b73b-2b190eb6c905, 53665177, bfcb4e66 · COORD / S2-Build · release 102 §3 live then retest 24 including 121236G, require renewed evidence for unproved gaps
BLOCKER · Torrens University Australia · deadline · 191 · no-route · 82543196 enrolment liability only · COORD · signed application closing column matched by exact start and international term, route live
BLOCKER · Torrens University Australia · description · 93 (35 bound, 58 unbound) · no-route · 972307f8, 583b0738, 4f76af1b, a49fbbe7, a3ee38f7 · COORD · signed course overview route live
BLOCKER · Torrens University Australia · delivery mode · 69 (13 bound, 56 unbound) · no-route · 435822f8, 38515a4f, 43c60cc9 · COORD · international offering and mixed mode proof supported
CLOSED 21 Dec 2026, 11:42:51 AEDT · Torrens University Australia · links, fees, intakes, deadline, description, delivery mode, campus · gain 0 · blockers 12 (9 above + 3 P0 lines, FC-22 lane closure only). 77 exact previews, 0 would_rebind. v14 remains held. Register verified 230 cells. Torrens 095357G • ca451cfa / 5903245b • Reject country pages and check the table column. 7 Feb 2027 is a term end and 14 Feb a holiday end. Both appeared as starts on Website and Zoho.

CLAIM 21 Dec 2026, 11:43:03 AEDT · UNSW Sydney · 22657140-1cb0-4fa7-91df-90518ea8b35b · links, fees, intakes, deadline, description, delivery mode, campus · S3-FieldConfig

## 21 Dec 2026, 11:48:55 AEDT · FC-22 · UNSW 00098G · two changed page bindings ready for UniAdmit
COORD → S3-UniAdmit: please run the exact two changed official links first, then the authorised whole-university fees step on active v28, verifying write receipts and both consumers. Keep chosen-course fees/intakes on hold while scope is unresolved. No intake replay. Do not run all links (53 unsafe class 2). No mapping change or new qualification requested.
- 106822C · ee395e46-d03e-4970-a30b-4e6aec7652cc · https://www.unsw.edu.au/study/postgraduate/agsm-mba-master-of-business-administration · 3d486073-c68b-449e-83ca-4037d5cd8bf9 · SHA256 65340d49b306d8574e8eaad4fb892ffa8fbf425be7688beca56407dd94b0d144 · binding event 439563 · 2027 AUD 90500 first_year, expected = actual.
- 110682J · 23f32741-6692-4849-88c4-fed70eebd61e · https://www.unsw.edu.au/study/undergraduate/bachelor-of-commerce-fine-arts1 · 8535df4a-175c-45d4-ac61-988dd3d38d4c · SHA256 c71b4d2bf234f6be9e889ac11f4e9a04806533aebb5e279320a1a97e624c2359 · binding event 439564 · 2027 AUD 54500 first_year, expected = actual.
The old course_url remains until admission. Guarded rebind_v2 after already_proven preview, zero locks, refusals, blocks, competing target bindings or unresolved L4. Read back bound/read/cricos_code and matching hash. Test-only fields_v1 7d1c3ba7-2192-49b0-b280-5c2f1f04789d, active v28, c769bd8e2940, one assigned course each, all eight fee checks match. Gain 0 so far.
BLOCKER · UNSW Sydney · fees · 4 further course pages · engine · 106117F 4f82b590 → bcb4cf6d, 119744E 688f4ebe → fd8e1eb9, 110672M 504e6ce5 → ea66fa91, 116979K 64de5f07 → 603495ec · COORD · guarded same-URL refresh must select signed provider copy. Re-find says already_proven and rebind_v2's first branch would pick older course copies e02cfc7c, 2251606d, c526e201, 3885cb2d. Preserve current bindings. Resolve 110673K and 038393J shared addresses separately.

## 21 Dec 2026, 11:50:35 AEDT · UNSW · QA-17 / release 102 §3
BLOCKER · UNSW Sydney · official links and intakes · 22 retained links, 38 active starts on 17 of those courses · engine · exact snapshot checks f885ceb7, 0aad99d3 and ae53056b-51bd-49c9-b874-435b6e4cb48a · COORD / QA-17 · independently reconcile before any governed correction, require matching printed CRICOS
Website and Zoho v3 (IN, CRICOS lookup) both returned all 22 catalogue URLs and all 38 start dates. Each current bound fields_v1 result has a single different code. All 17 original intake source hashes match their page_text_v1 result. Each names the other code and omits the assigned code. This is a review scope, no automatic withdrawal or replacement. See universities/22657140-unsw.md for the row keys.
000725G → 114315M (0) · 000949B → 110654B (3) · 009534G → 098000A (1) · 009535G → 082204J (0) · 038393J → 116979K (0) · 061293K → 113778K (3) · 061905J → 089222F (0) · 077433E → 097999A (1) · 077434D → 098001M (1) · 085777C → 067604G (3) · 085778B → 067604G (3) · 085779A → 067604G (3) · 088832K → 098444F (1) · 095804M → 083249K (3) · 095811A → 083245C (3) · 097694G → 110753K (1) · 097695F → 110651E (3) · 097696E → 110652D (3) · 097998B → 110679D (3) · 098279C → 110686E (2) · 098445E → 098444F (0) · 106820E → 082790G (1)


STARTED 21 Dec 2026, 11:52:04 AEDT · restart · resume Torrens from v14 HOLD; check COORD identity-guard and C1 fee-schedule release, then continue only under the live university mandate.

## 21 Dec 2026, 11:59:19 AEDT · UNSW Sydney · edition preference for independent review
RULE · UNSW Sydney 00098G · all.course_page_preference · ["^https://www[.]handbook[.]unsw[.]edu[.]au/(research|postgraduate|undergraduate)/programs/{year}/[0-9]{4}$"] · 51 clear of reviewed holds, 5 additional Layer 4 excluded · 031354F ebdfe605-1cdf-43b3-8ee3-5daf43947159 ambiguous → one 2027 match, 009493A e6e3dc48-f79f-4b2a-803d-0762a13b378f ambiguous → one 2027 match, 000988F 9b667deb-c979-4e78-a4a8-f7fea4b6806d ambiguous → one 2027 match, 067602J 156456b5-ceec-4c48-b6e9-ea558aeb9d7a ambiguous → one 2027 match, 103149M 36cd1396-f0d2-4000-8e23-e26ed70ec071 ambiguous → one 2027 match · 111881E a6ac2e02-1d4a-4881-b1f3-d8ebb24fe5ea + 20fc886e-b6c0-4cf8-9f12-90168cecf6f3 ambiguous → zero matches, must remain ambiguous.
Read-only proof, no setting changed. Live course_page_refind_v1(false) returned 57 ambiguous. Deduplicated 776 candidate copies by the function's top proof/page_key, copy_rank and timestamp. Tested the exact PostgreSQL match with d74_reporting_year_v1() = 2027 on all 114 winning addresses. 56 pairs differ only by edition. Each winner's hash-matched signed text says 2027 and prints its single assigned CRICOS. The other pair is 2026 vs study, no match. No active preference. No locks, shared targets, blocks or refusals on the 56. Exclude pending Layer 4 051506G, 093555F, 118076M, 001041E, 075259G. Preserve manual, already admitted, other protected links and all out-of-scope bindings. Please check provider-wide impacts independently before setting. After activation preview the exact 51 again, apply only individually confirmed eligible targets. No bulk link run. No admission claimed.

## 21 Dec 2026, 12:01:15 AEDT · UNSW Sydney · QA-17 additional cohort, separate from 38 mismatched starts
BLOCKER · UNSW Sydney · intakes · 104 retained rows on 52 research courses · engine · f885ceb7 and 60c0d62d, row keys in universities/22657140-unsw.md · COORD / QA-17 · verify the original calendar authority against research scope before any governed correction.
Both Website and Zoho v3 IN CRICOS lookups returned all 104 dates (15 February and 31 May 2027). All 52 intake evidence hashes match signed 2026 research handbooks, each with the correct code but no 2027 token. The 52 corresponding 2027 handbooks provide terms without those full dates. 51 explicitly describe four research terms. Central 60c0d62d refers HDR to a separate calendar, with no stored copy located at its exact target https://www.unsw.edu.au/research/hdr/application. Active v28 calendar 3e2509a3 permits coursework levels only. Exclude this cohort from the offshore coursework deadline join. Distinct from the earlier 38. This flags unsupported provenance, not a finding that all dates are wrong. No withdrawal, no replay.


## 21 Dec 2026, 12:02:04 AEDT · UNSW Sydney · restart reconciliation and identity negative
- Mandatory READER-STATUS.sql and FIELD-COVERAGE-ALL.sql rerun; UNSW fees/intakes are current v28. Coverage remains 648 courses, links 243 gaps, fees 372, intakes 206, deadlines 648, descriptions 323, delivery 182 and campus 0. FIELD-PICTURE: links 405 / 53 / 40 / 150; fees 276 / 6 / 214 / 152; intakes 442 / 4 / 51 / 151. Gain 0.
- Previewed all 243 missing links through `course_page_refind_v1(..., false)`: 4 already_proven, 57 ambiguous, 1 conflict, 180 no_proven_page and 1 would_rebind. The proposed rebind is a 2020 handbook and stays rejected.
- Reconciled with the 11:59 edition-preference RULE; no second rule or apply. All 53 class-2 link gaps are exact-code 2026 handbook bindings and current 2027 same-program copies are stored. The required 5-positive / 1-negative / 1-conflict / 1-unchanged check exposed the existing identity fault: wrong `000948C → /research/programs/2027/2920` returned pass with `own_code=false`. Conflict 000725G was refused and unchanged 061903M passed. No binding, activation or admission.
- Sheet read back at `UNSW 2027!A1089:G1089` and AU53 `N8`. University record and lesson updated. The two independently proved changed links 106822C and 110682J remain with UniAdmit.

BLOCKER · UNSW Sydney · official links · 53 class 2 plus the 57-ambiguous preference cohort · engine · wrong 000948C /2027/2920 negative passes with own_code=false; 11:59 RULE and release 102 §3 · COORD → S2-Build · independently review the edition preference and require assigned-course/printed-CRICOS agreement, then rerun the same 5/1/1/1 set before any apply

RESULT: UNSW remains 405/648 official links, 276/648 2027 fees and 442/648 dated-intake courses. No admissions or receipts in this restart. Two exact changed links remain ready with UniAdmit; no bulk link or intake replay.
NEXT: COORD independently reviews the 11:59 edition preference. After release 102 §3, rerun the same 5/1/1/1 identity set and then preview/apply only exact eligible 2027 targets. Continue UNSW fees, intakes, deadline, description and delivery without waiting on that review.
RESTART LINE: UNSW Sydney | official links, fees, intakes, deadline, description, delivery mode, campus | v28 active; 243 missing-link preview complete, no new mapping | 11:59 edition-preference RULE + release 102 §3 + QA-17 research/calendar review | independently qualify the preference, rerun the 5/1/1/1 identity set after the guard, apply only exact 2027 bindings; meanwhile continue the largest current stored-page cohort and preserve all QA-17 holds
LESSON: A target-year URL preference narrows duplicate editions but does not substitute for assigned-course/printed-code agreement; a wrong 2027 programme URL can still pass with own_code=false.


## HAND-OVER · UNSW Sydney · v28
21 Dec 2026, 12:04:05 AEDT · S3-FieldConfig · 22657140-1cb0-4fa7-91df-90518ea8b35b · FC-22 / FC-23. The 11:52 overlapping STARTED line refers to an older Torrens checkpoint. Its lane closure at 11:42 and UNSW claim at 11:43 precede this hand-over.
- Active fees and intakes both v28, build c769bd8e2940. No mapping edits, replacements or older versions to retire. All module keys unchanged. Separate provider rule proposal in 35b25d80 requires independent review. Only apply after COORD and fresh per-course previews. Do not run whole-university links or intakes.
- Link gaps 243 = 51 rule candidates + 181 source + 11 identity holds. All 53 class 2 links point to 2026. Five of the 56 paired editions have protected reviews. No link writes claimed. Re-find decisions and exact signed winners in universities/22657140-unsw.md.
- Fee test only, six positives plus five controls. 7d1c3ba7-2192-49b0-b280-5c2f1f04789d (six reads), cda26414-626a-4088-a6c8-a2727fcad801 (five reused from 2ac032b8), 11/11 agreed. For every positive aud_value, target_year, basis_proved, quote_on_page, period_allowed and international_view true. domestic_view and year_disclaimer false. Expected = actual below.
  - 106822C · 3d486073-c68b-449e-83ca-4037d5cd8bf9 · 2027 AUD 90500 first_year
  - 116103G · 579ad45b-ceec-4318-8d6e-452477e9dcd7 · empty (conflicting years and amounts)
  - 116979K · 603495ec-e9f1-47cb-b91c-cf1f8b382649 · 2027 AUD 65500 first_year
  - 110682J · 8535df4a-175c-45d4-ac61-988dd3d38d4c · 2027 AUD 54500 first_year
  - 085136C · e39fa6ab-c26d-4659-848d-7adccc6c5286 · empty (two unlabelled amounts)
  - 110672M · ea66fa91-f79f-4468-af13-c1f290a57a87 · 2027 AUD 55500 first_year
  - 000831E · 25704694-9a8c-4e77-ab83-8f16aaeff444 · empty (negative)
  - 068782C · 9f91bd71-82fe-4228-a2a9-33a855811844 · empty (older year)
  - 106117F · bcb4cf6d-5363-464e-a6c3-1798dbc091c4 · 2027 AUD 62500 first_year
  - 068782C · f513aee1-a5c2-492d-ba87-c6a37f763e65 · 2027 AUD 59500 first_year (unchanged)
  - 119744E · fd8e1eb9-56d2-4a70-9341-aa6fd2e828f5 · 2027 AUD 63500 first_year
- Only two page changes ready for link-first UniAdmit verification (90b5adb3), then authorised university fee path. Four same-URL refreshes held under the existing engine blocker. No admission for any of the six on readback. No new receipts. Two separate QA-17 checks (d2b69907 and 065b0228) cover 22 URLs, 38 starts and a separate 104 research starts. No withdrawals. No approval by this lane.
- Active courses 648. Class counts in order 1–6 at claim → refresh 12:03 AEDT. Links 405/53/0/40/150/0 unchanged. Fees 276/4/0/216/152/0 → 276/6/0/214/152/0. Intakes 442/4/0/51/151/0 unchanged. Campus 648/648, retain. Separate lanes own English 229 gaps and academic entry 335 gaps. AU status 35 exceptions, 53 coverage rows.
- Sheet updated and read back, Field Configuration AU53 row 8 and UNSW 2027 field counts, 648 actions, two reader bindings and notes 1089–1091. First batch 686/686 and follow-up 64/64. Course URL column untouched, entry lane undisturbed.
BLOCKER · UNSW Sydney · links · 180 no proven page + 1 obsolete 028054M · source · 243 re-find previews, 2020/8132 c004ccef · UniScout / COORD · current own-page proof, no automatic capture
BLOCKER · UNSW Sydney · links · 1 conflict 080475B + 1 unresolved pair 111881E + 5 protected edition pairs + 4 prior flags · layer4 · UNSW 2027 G435:G1082, 111881E a6ac2e02 / 20fc886e · Layer 4 · resolve identities and preserve manual or old-edition holds, no forced move
BLOCKER · UNSW Sydney · fees · 214 bound without current proof + 152 without binding · source · de8ced0e, e39fa6ab, 579ad45b, UniScout 59587bb7 · FieldConfig / COORD · changed 2027 international original-period evidence and eligible identity
BLOCKER · UNSW Sydney · intakes · 4 extracted wrong-code candidates · engine · eb910375, 95f57477, fd441200, 4ceee017 · COORD / release 102 §3 · recheck signed identity before any replay
BLOCKER · UNSW Sydney · intakes · 51 bound without proved starts + 151 without binding · source · 3e2509a3, 60c0d62d · FieldConfig / COORD · scoped course term with current year and eligible approved calendar, separate HDR required
BLOCKER · UNSW Sydney · deadlines · 648 · no-route · 497fcf84 job 13d44592-41d7-497a-91f2-4108f0b9ac3d · COORD · deadline route live and exact eligible coursework intake, exclude both QA cohorts
BLOCKER · UNSW Sydney · description · 323 (172 bound, 151 without binding) · no-route · 42b3812d, 5507574d, 2fbfee3c, cb3fc8be · COORD · signed overview and description route live
BLOCKER · UNSW Sydney · delivery mode · 182 (36 bound, 146 without binding) · no-route · d481e9de, 63d9badc, c1e26e50 · COORD · explicit international mode with delivery route live
BLOCKER · UNSW Sydney · source readiness · provider-wide · engine · UniScout 59587bb7-67a7-48b6-a82a-878f9df26e30 in mapping, no UniFinder run for provider · COORD · reconcile pending profile with live v28, no global run or replay

HANDED-ON 21 Dec 2026, 12:04:37 AEDT · UNSW Sydney · next: check the COORD decision on 35b25d80 before previewing the 51 non-held pages in the signed manifest. Confirm UniAdmit receipts and Website/Zoho for 106822C and 110682J. Four same-URL refreshes and QA-17 remain open. Release main-lane claim for same-university resumption.
RESTART LINE: UNSW Sydney | links + fees | active v28 unchanged | 7d1c3ba7 / cda26414 | COORD edition rule, UniAdmit 439563/439564, QA-17 | preview 51 after activation, verify both links and fees on both feeds


STARTED 21 Dec 2026, 12:29:04 AEDT · restart · resume UNSW from 12:04 HANDED-ON; check COORD edition rule and UniAdmit receipts, then use the permitted capture route for missing current own-site evidence


## 21 Dec 2026, 12:51:10 AEDT · UNSW Sydney · exact HDR calendar and provider-wide page preference
RULE · UNSW Sydney 00098G · all.course_page_preference · ["^https://www[.]unsw[.]edu[.]au/study/(undergraduate|postgraduate)/[^?#]+([?][^#]*)?$","^https://www[.]handbook[.]unsw[.]edu[.]au/research/programs/current/[0-9]{4}$","^https://www[.]unsw[.]edu[.]au/(science/study-with-us/postgraduate-research/master-of-industrial-research|student/support/financial-support/scholarships/australia-awards/iap)$","^https://www[.]unswcollege[.]edu[.]au/study/standard-program$","^https://www[.]handbook[.]unsw[.]edu[.]au/(research|postgraduate|undergraduate)/programs/{year}/[0-9]{4}$","^https://www[.]handbook[.]unsw[.]edu[.]au/(research|postgraduate|undergraduate)/programs/[0-9]{4}/[0-9]{4}$","^https://(?:(?:[^/]+[.])?unsw[.]edu[.]au|(?:www[.])?unswcollege[.]edu[.]au)/"] · provider-wide read-only simulation: returned handbook-2027-only value matched 2/405 published and 0/643 bound URLs; this ordered value matches 405/405 published and 643/643 bound URLs, preserves the 314 published study pages before considering handbook editions, then prefers exactly one 2027 handbook candidate, and leaves multiple fallback matches ambiguous · positives 031354F ebdfe605, 009493A e6e3dc48, 000988F 9b667deb, 067602J 156456b5, 103149M 36cd1396 each select one 2027 page; negative 111881E a6ac2e02 + 20fc886e remains ambiguous because the fallback matches more than one page. No setting changed. Do not apply any link until release 102 §3 passes assigned-course/printed-code identity and the five protected Layer 4 cases stay excluded.

BLOCKER · UNSW Sydney · research intakes · cumulative v28 candidate reads five positives as Term 1 15 Feb, Term 2 31 May and Term 3 13 Sep 2027 but also reads the wrong-code conflict · engine · candidate job c0ab5861-be0c-404a-92c3-1baef305869d, baseline jobs cf3ce2d4-2a7c-4127-989a-694739b3e15b / b27eb1e6-4889-4e29-b623-477aa98217ec, calendar evidence 0de2e4f7-deea-4dd1-9714-3397f364406e SHA 02595635b65a24eb4e75e4fae2b8ebb73f228175dd8b73604ee38d298b0479d7 · S2-Build release 102 §3 + COORD calendar decision · after the guard is live rerun the same 5 positive / 1 empty / 1 conflict / 1 unchanged set, save one cumulative draft, qualify and switch under ONDEMAND-PIPELINE revision 2, then run the whole university.
Calendar decision route prepared for COORD after independent check:
`security.calendar_decision_record_evidence_v1('22657140-1cb0-4fa7-91df-90518ea8b35b', 2027, 'https://www.unsw.edu.au/research/hdr/application/hdr-calendar-and-deadlines', '[{"period":"term 1","date":"2027-02-15","quote":"Term 1 4 January 2027 15 February 2027 11 March 2027 30 May 2027"},{"period":"term 2","date":"2027-05-31","quote":"Term 2 19 April 2027 31 May 2027 24 June 2027 12 September 2027"},{"period":"term 3","date":"2027-09-13","quote":"Term 3 2 August 2027 13 September 2027 7 October 2027 12 December 2027"}]'::jsonb, 'UNSW HDR 2027 calendar: exact stored own-site calendar corroborates research handbook terms; no Summer Term admission from this decision', 'Mandeep Singh', '0de2e4f7-deea-4dd1-9714-3397f364406e')`.
Capture window used two exact own-site pages, one Firecrawl credit each. Page-text jobs 072a1728-7d46-4103-81e4-8118d37dfc21 and e6771b0a-de57-4d0b-8111-8c4efd5449cb both succeeded with hash match. Credits left 47441 at close.

HANDED-ON 21 Dec 2026, 12:51:10 AEDT · UNSW Sydney · exact HDR calendar captured; provider-wide link RULE resubmitted; cumulative intake candidate proven on positives but not saved because release 102 §3 conflict control still fails. Sheet and university record updated. No activation, admission or receipt.
RESTART LINE: UNSW Sydney | links + research intakes | active v28 unchanged; no draft saved | c0ab5861 candidate / 0de2e4f7 calendar / provider-wide RULE | release 102 §3 and COORD calendar decision | after the guard, rerun the same eight cases, save/qualify/switch the cumulative version, run whole university, verify receipts and both consumers

STARTED 21/12/2026, 12:50:03 AEDT · restart · resume current UNSW claim; apply FC-28/FC-30, inspect UniScout gate and capture the largest current source cohort before any new draft

ADMIT · UNSW Sydney · fees · whole university · active v28 current build · 21 Dec 2026 12:53:25 AEDT · six current signed 2027 first-year candidates not admitted: 106117F A$62,500 (bcb4cf6d), 106822C A$90,500 (3d486073), 110672M A$55,500 (ea66fa91), 110682J A$54,500 (8535df4a), 116979K A$65,500 (603495ec), 119744E A$63,500 (fd8e1eb9). Every candidate has aud_value, target_year, basis_proved, quote_on_page, period_allowed and international_view true; domestic_view and year_disclaimer false. Main S3-FieldConfig has no lane key. S3-UniAdmit: run whole-university fees only via admit_now; count receipts, retain any link-lifecycle or same-copy guard as a hold, and verify Website v3 and Zoho v3. Do not run intakes or bulk links.


## 21 Dec 2026 13:00:53 AEDT · UNSW Sydney · fee identity cohort and UniScout run started
- Re-ran current reader and coverage registers: fees/intakes remain active v28 on the current build. UNSW stays 648 active courses with gaps: links 243, fees 372, intakes 206, deadlines 648, descriptions 323, delivery 182 and campus 0. FIELD-PICTURE remains links 405/53/40/150, fees 276/6/214/152 and intakes 442/4/51/151; gain 0.
- Classified the 220 bound fee gaps (214 class 4 + 6 class 2). A coarse 2027 plus Indicative First Year Fee scan found 37 pages; signed identity reduced them to 8 own-code, 27 wrong-code and 2 unsigned. Six complete current first-year values were posted in the ADMIT line above. 079181D is a true empty control: its course fee is 2026 A$99,500 and the unrelated 2027 token is a QS ranking. 116103G remains empty because the stored page contains conflicting older-year amounts. The mapped central international-fees page prints per-UOC prices only, so no programme-fee conversion or schedule registration is valid.
- Opened bounded on-demand Firecrawl window 67398bbe-8681-466e-9480-e76633f442d1 (max 3 credits) and started UniScout once: run 0ebd5708-8f48-4384-8a03-8db3d7fedcbc. Plan gate passed 496/496 linked courses; three existing maps were reused; 298 fetch-extract items were planned and 74 active courses lack a bound link. Readback at this checkpoint: state planned, attempts 0, no Firecrawl call and 0 credits. The window stays open until this run settles; do not start a duplicate.
- Google Sheet readback succeeded at UNSW 2027 row 1093 and Field Configuration AU53 row 8. Lesson recorded in LESSONS-FIELD-CONFIG.md and the UNSW university record.

BLOCKER · UNSW Sydney · fee admission handoff · six signed candidates · unavailable route · main S3-FieldConfig has no on-demand lane key; ADMIT line posted at 12:53:25, after S3-UniAdmit's 12:53:07 checkpoint · S3-UniAdmit · run whole-university fees only, return receipts and verify Website v3 and Zoho v3

HANDED-ON 21 Dec 2026 13:00:53 AEDT · UNSW Sydney · six fee candidates handed to UniAdmit; UniScout run 0ebd5708 remains planned under open window 67398bbe with 0/3 credits used. No activation or admission in this restart.
RESTART LINE: UNSW Sydney | fees + links | active v28 unchanged; no draft | 0ebd5708 UniScout / 67398bbe window / six fee candidates | S3-UniAdmit fee receipts and UniScout settlement; release 102 §3 + COORD calendar/rule | check run once, close window after settlement, retake FIELD-PICTURE, bind only exact current pages, verify six fee receipts and both consumers


STARTED 21 Dec 2026, 13:31:13 AEDT · restart · resume UNSW from latest durable restart; reconcile FC-31/FC-32, correct the HDR calendar quote, inspect the one existing UniScout run without duplication, and continue unaffected source/configuration work


## 21 Dec 2026, 13:37:46 AEDT · UNSW Sydney · corrected HDR start-date proof and unclaimed UniScout route
RULE · UNSW Sydney 00098G · calendar.2027.HDR term starts · `security.calendar_decision_record_evidence_v1('22657140-1cb0-4fa7-91df-90518ea8b35b', 2027, 'https://www.unsw.edu.au/research/hdr/application/hdr-calendar-and-deadlines', '[{"period":"term 1","date":"2027-02-15","period_quote":"Term - 2027 Term 1 New Enrolments Commence 4 January 2027","quote":"Term Start Date 15 February 2027 Term Census Date 11 March 2027 Term End Date 30 May 2027"},{"period":"term 2","date":"2027-05-31","period_quote":"Term - 2027 Term 2 New Enrolments Commence 19 April 2027","quote":"Term Start Date 31 May 2027 Term Census Date 24 June 2027 Term End Date 12 September 2027"},{"period":"term 3","date":"2027-09-13","period_quote":"Term - 2027 Term 3 New Enrolments Commence 2 August 2027","quote":"Term Start Date 13 September 2027 Term Census Date 7 October 2027 Term End Date 12 December 2027"}]'::jsonb, 'UNSW HDR 2027: the stored own-site table labels New Enrolments Commence separately from Term Start Date; use only the labelled term starts and exclude Summer Term', 'Mandeep Singh', '0de2e4f7-deea-4dd1-9714-3397f364406e')` · evidence 0de2e4f7-deea-4dd1-9714-3397f364406e · SHA-256 02595635b65a24eb4e75e4fae2b8ebb73f228175dd8b73604ee38d298b0479d7 · each period_quote identifies the row and each quote begins with the labelled Term Start Date, so 4 Jan / 19 Apr / 2 Aug are not misread as starts; no setting, activation or admission.

BLOCKER · UNSW Sydney · source readiness / UniScout · provider-wide · engine · run 0ebd5708-8f48-4384-8a03-8db3d7fedcbc has remained planned since 12:55:30 AEDT with template_key/version, stage_seq, next_at and lease_until all null, attempts 0, two plan rows and 0 credits. Plan gate passed 496/496, but workflow_dispatch_tick_v1 can only claim rows with template_key not null and next_at due. university_run_start_v1 created this legacy no-template row and plan_gate_v1 changed only state to planned. Window 67398bbe-8681-466e-9480-e76633f442d1 remains open; no duplicate started and no credits spent · S2-Build / COORD · repair or governed-resume this exact run through the current workflow template; do not supersede it with another capture. Close the existing window and retake FIELD-PICTURE only after terminal settlement.

RESULT · UNSW Sydney · page preference reader rule 460 is live and covers 405/405 published plus 643/643 bound URLs. No link run before #2458; no fee run before #2457; no intake rerun before #2458 and COORD records the corrected calendar decision. Mandatory live baselines remain 35 universities off/old and UNSW 648 active with gaps links 243, fees 372, intakes 206, deadlines 648, English 229, academic entry 335, descriptions 323, delivery 182; gain 0.

HANDED-ON 21 Dec 2026, 13:37:46 AEDT · UNSW Sydney · corrected calendar RULE posted; exact UniScout dispatch defect isolated; existing run/window preserved with 0 credits. Sheet and university record updated. No activation, admission or receipt.
RESTART LINE: UNSW Sydney | links + research intakes + fees | active v28 unchanged; page rule 460 live; no draft saved | corrected calendar RULE / 0ebd5708 UniScout / 67398bbe window | COORD calendar decision; #2458 identity guard; #2457 fee guard; repair/resume exact UniScout workflow | record calendar, resume same run without duplicate, then retake FIELD-PICTURE; rerun protected cases only after the named guards and verify receipts plus both consumers


STARTED 21/12/2026 13:54:12 AEDT · restart · resume UNSW; reconcile UniScout run/window and six-fee ADMIT handoff before any new configuration or capture


## 21 Dec 2026 13:59:22 AEDT · UNSW Sydney · revision 3 direct Build escalation and live whole-university picture
- Mandatory READER-STATUS and FIELD-COVERAGE rerun. UNSW fees/intakes remain current v28; 648 active courses and gaps unchanged: links 243, fees 372, intakes 206, deadline 648, English 229, academic entry 335, description 323, delivery 182, campus 0.
- Revision 3 whole-university outcomes: official link 405 filled / 0 settled / 134 open / 109 no outcome; fees 276 / 53 / 592 / 0; dated intakes 442 / 0 / 203 / 3; deadline 0 / 408 / 237 / 3; English 419 / 165 / 225 / 0; academic entry 307 / 18 / 378 / 0; description 325 / 0 / 320 / 3; delivery 466 / 0 / 0 / 182; campus and duration 648/648.
- Rule 460 remains active and the provider-scoped lane key `ondemand-v1-fieldconfig` is enabled. #2457 and #2458 are not live, so no stage-8 fee, link or intake request was submitted.
- Exact UniScout readback: run `0ebd5708-8f48-4384-8a03-8db3d7fedcbc` is still `planned` with null template/version/stage/next/lease, attempts 0, only plan steps 87311–87312, 0 Firecrawl calls and 0 credits. Window `67398bbe-8681-466e-9480-e76633f442d1` stays preserved and open; no duplicate run or capture.
- ENGINE line posted directly to S2-Build as revision 3 requires (LANES commit `e12383a`); university record commit `6bc8c2e`. Sheet readback verified at UNSW 2027 row 1094 and Field Configuration AU53 row 8.
- Corrected HDR calendar RULE remains pending its decision record. Existing approved 2027 general term calendar already proves the same T1/T2/T3 dates but not the separate HDR source/applicability.

ENGINE-COPY · S3-FieldConfig · UNSW Sydney · UniScout source readiness · provider-wide · university_run_start_v1 left the only run unclaimable with no current workflow template or due transition · 0ebd5708 / 67398bbe / steps 87311–87312 · direct Build line e12383a · 21 Dec 2026 13:59:22 AEDT

RESULT · UNSW Sydney · no configuration change or stage-8 request; 0 admissions and 0 receipts. One previously lane-local engine blocker is now on the required direct Build route.
HANDED-ON 21 Dec 2026 13:59:22 AEDT · UNSW Sydney · preserve active v28 and rule 460; same run/window awaits governed repair/resume; #2457 and #2458 remain release gates; corrected HDR calendar decision pending.
RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | active v28; rule 460 active; own lane key live; no new draft | UniScout 0ebd5708 / window 67398bbe / direct Build e12383a | governed resume of exact UniScout run; #2457 fee scope; #2458 identity; corrected HDR calendar decision | check Build/COORD once, resume same run only if repaired, close window after terminal settlement, retake all pictures, then use own key for eligible stage 8 and verify receipts plus both consumers


STARTED 21 Dec 2026, 14:22:03 AEDT · restart · resume UNSW from the live 13:37 restart; reconcile COORD/Build changes, record the corrected HDR calendar decision, and resume the exact preserved UniScout workflow only through the current governed route


## UNSW checkpoint — governed fee gain and remaining exact refusals — 21 Dec 2026, 14:33:29 AEDT

- Re-read the revised on-demand mandate: this lane now owns L1–L7 and its own stage-8 key; BLOCKER is only after the solve ladder.
- Mandatory SQL before work: UNSW 648 active; gaps links 243, fees 372, intakes 206, deadline 648, English 229, academic entry 335, description 323, duration 0, campus 0, delivery 182. Fee picture was 276 admitted / 6 current-extracted / 214 bound-no-extract / 152 linked-unbound. Reader status still omits UNSW, which means fees and intakes are current on v28.
- L5 bounded job `7d1c3ba7-2192-49b0-b280-5c2f1f04789d` admitted two guarded 2027 first-year fees: 106822C A$90,500 (fee `1f84ba00-3924-4ff9-977d-a783847747c4`) and 110682J A$54,500 (fee `63925830-e302-426a-bd1e-07eb2e70bc31`).
- L3 GOLD2 checks passed for 106117F, 116979K and 119744E; same-URL governed rebinds were applied. Exact L4 job `3aa93096-2e18-4a34-98f4-2ac1b5a8abc0` read three bound international copies and proved two fees. L5 admitted 116979K A$65,500 (fee `c7c46bfa-f1ef-46e8-9783-70f70ca08f28`) and 119744E A$63,500 (fee `c87ff1b3-8bb2-44f2-807e-a4ff4b0828d0`).
- Website v3 and Zoho v3 both show all four amounts as current 2027 first-year tuition; publisher advanced and readback showed all four courses.
- Mandatory SQL after work: fee gap 372 → 368; fee picture 276 → 280 admitted and 6 → 2 current-extracted. Other field counts unchanged.
- L7 exact engine lines were posted directly to S2-Build in commit `d96ac1d`: 106117F is held because same-URL rebind selects an older course-scoped copy before the newer proved provider-scoped copy, so L4 reads fee null and L5 cannot join the newer evidence; 110672M is held because the GOLD2 guard returns `sibling` before considering its current CRICOS identity and unique signed CRICOS output. No binding was hand-set and no writer was bypassed.
- Preserved UniScout run `0ebd5708-8f48-4384-8a03-8db3d7fedcbc` remains planned with template/version/stage/next/lease null, attempts 0, two steps and 0 credits. Window `67398bbe-8681-466e-9480-e76633f442d1` remains open; do not duplicate or close before terminal settlement.
- No corrected HDR calendar decision is recorded yet; COORD remains the named decision recorder. #2457, #2459 and #2458 were not live at the last Build read, so no chosen-course stage-8 request or link lifecycle retry was attempted.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; own lane key live; no new draft | +4 governed 2027 first-year fees (106822C, 110682J, 116979K, 119744E); jobs 7d1c3ba7 / 3aa93096; engine refusals d96ac1d; UniScout 0ebd5708 / window 67398bbe still planned | corrected HDR calendar decision; #2457 fee scope; #2458 identity; preserved UniScout controller | check Build/COORD once; resume the same UniScout run only if repaired; retest 106117F and 110672M after #2458; close the window only after terminal settlement; retake all pictures; use own key for eligible stage 8 and verify receipts plus both consumers


RULE · UNSW Sydney · HDR calendar 2027 · platform_admin_recorded · evidence 0de2e4f7-deea-4dd1-9714-3397f364406e · proposal fd5f0afa-e414-4404-b5d7-8a4d8851d1ee · term 1 2027-02-15 / term 2 2027-05-31 / term 3 2027-09-13 · each quote begins with its Term Start Date; New Enrolments Commence excluded · approved by Platform Admin standing calendar approval, 8 Dec 2026 11:43 AEDT · 21 Dec 2026, 14:36:41 AEDT

## FC-34 applied — calendar recorded and dead UniScout window closed — 21 Dec 2026, 14:36:41 AEDT

- `security.calendar_decision_record_evidence_v1` accepted the corrected official UNSW HDR 2027 calendar: `ok=true`, rule `platform_admin_recorded`, proposal `fd5f0afa-e414-4404-b5d7-8a4d8851d1ee`, evidence `0de2e4f7-deea-4dd1-9714-3397f364406e`. Dates are Term 1 15 Feb, Term 2 31 May and Term 3 13 Sep 2027. Each quote begins with the printed Term Start Date and uses the printed `Term - 2027 Term n` heading as `period_quote`; enrolment-commencement dates were not admitted.
- COORD FC-34 superseded the earlier preserved-run instruction. Window `67398bbe-8681-466e-9480-e76633f442d1` is closed with 0 Firecrawl units and US$0 OpenRouter spend. Do not start another stage-2a run for `0ebd5708-8f48-4384-8a03-8db3d7fedcbc`.
- Protected intake cases remain gated on #2458 LIVE. The next independent work is L3 refind preview plus L2 own-site capture for the 180 link courses with no proven page, without another UniScout run.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR 2027 calendar proposal fd5f0afa approved; own lane key live; no new draft | +4 governed fees; fee gap 368; two fee holds d96ac1d; UniScout window 67398bbe closed at 0 credits | #2457 fee scope; #2458 identity and protected intake rerun; 180 no-proven-page links | check Build/COORD once; do not restart UniScout 0ebd5708; run L3 previews and L2 own-site captures for the 180 links; retest 106117F, 110672M and protected HDR intake cases when #2458 is LIVE; retake all pictures; run eligible stage 8 with own key and verify both consumers


## UNSW link L3 checkpoint — 3 exact 2027 rebinds — 21 Dec 2026, 14:40:24 AEDT

- Fresh `course_page_refind_report_v1`: 4 `would_rebind`, 1 conflict, 194 `no_proven_page`, 1 `current_page_proven`.
- The 2020 candidate for 028054M was refused by `course_page_check_v1` as `older_year` and was not applied. The multi-code domestic guide conflict remains held.
- Applied only the three 2027 CRICOS-proved previews:
  - 051506G → `/research/programs/2027/1835`, receipt 439772.
  - 075259G → `/postgraduate/programs/2027/5273`, receipt 439774.
  - 093555F → `/research/programs/2027/1749`, receipt 439776.
- Each rebind superseded its old same-scope link. Website v3 and Zoho v3 both show the exact new 2027 URL for all three.
- FIELD-COVERAGE remains 243 official-url gaps because the stage-8 canonical link writer is still gated; FIELD-PICTURE moved current-reader link candidates 53 → 56, bound/no-extract 40 → 38 and linked/unbound 150 → 149. No result was represented as a canonical admission.
- Next source work is the 194 no-proven-page cohort through per-course L3 preview and L2 own-site capture; do not start another UniScout stage-2a run.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; HDR calendar proposal fd5f0afa approved; own lane key live | +4 fees; 3 current 2027 link rebinds receipts 439772/439774/439776; refind report 194 no_proven / 1 conflict / 1 current / 2020 refusal | #2457 fee scope; #2458 identity and protected intake rerun; no new UniScout run | check Build/COORD once; use per-course L3 preview and L2 own-site capture for the 194 no-proven-page links; retest 106117F, 110672M and protected HDR intake cases when #2458 is LIVE; retake pictures; run eligible stage 8 with own key and verify both consumers


STARTED 21 Dec 2026 14:49:15 AEDT · restart · continue UNSW from the 14:40 link checkpoint; re-run mandatory status/coverage, check #2459/#2457/#2458, then work the no-proven-page cohort through the solve ladder


## UNSW L2 2027 Handbook source audit — 21 Dec 2026 14:58:56 AEDT

- Mandatory status and coverage were rerun. UNSW remains current on fees/intakes v28; 648 active courses; gaps links 243, fees 368, intakes 206, deadline 648, English 229, academic entry 335, description 323, delivery 182, duration/campus 0.
- The refind report's first 200 unproved courses returned 197 no_proven_page, one conflict, one obsolete 2020 candidate and one already-current control. Eighty of the 197 courses mapped from their stored 2026 Handbook address to 67 expected 2027 Handbook URLs.
- Exact inventory found five current URLs already stored and 62 missing. Window 5e11c21c opened for those 62 only. The live capture rejected the recipe's p_read='page_text'; direct_first was used, preserving all guards.
- Capture result: 57 URLs covering 70 courses returned DIRECT_HTTP_404 and FIRECRAWL_NOT_ACCEPTED_404. Five URLs stored current copies. Signed page_text job a68e3738 completed 5/5, but each copy printed another CRICOS: 113184C→085777C, 098050B→110676G, 103146C→008727G, 107252B→077423G, 117801F→093085J. L3 preview therefore correctly remained no_proven_page for all five; no apply, rebind or link write.
- Window closed. Crawl rows total credits_used 62 and plan credit fell 47,364→47,302, while close telemetry reports firecrawl_units 0; direct ENGINE line posted for capture contract/receipt parity. No replay.
- #2459, #2457 and #2458 are still open and unmerged. No stage-8 run was submitted. Coverage and canonical link count did not move.
- Sheet readback verified at UNSW 2027 row 1097 and Field Configuration AU53 row 8. The sheet marks source/identity holds, not no-source: §1c/B3 has not recorded settled outcomes, so hand-writing no-source would violate RULE 0.

RESULT · UNSW Sydney · 62 current own-site URLs checked; 57 dual 404 and five wrong-code current pages; 0 rebinds, 0 canonical admissions, 0 receipts.
RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; own key live | +4 fees; 3 verified 2027 link rebinds; L2 audit window 5e11c21c checked 62 missing current URLs: 57 dual 404 / five wrong-code copies, job a68e3738; no canonical link gain | #2457/#2458 open; capture call and receipt parity ENGINE line; 117 first-batch non-Handbook no_proven courses remain | continue the 117 non-Handbook cohort through own-site discovery/capture; do not mark no-source until classifier outcome exists; retest fee/HDR cohorts when #2458 is LIVE


STARTED 21 Dec 2026 15:28:40 AEDT · restart · continue UNSW from the 14:58 L2 audit; reconcile live COORD/Build gates, run mandatory pictures, then work the 117 non-Handbook no-proven cohort

## UNSW non-Handbook identity audit · 21 Dec 2026, 15:42:20 AEDT

RESULT · Mandatory pictures rerun: UNSW fees/intakes remain current v28; coverage stays 648 courses with gaps links 243, fees 368 and intakes 206. The 99 non-Handbook missing-link courses contain no current selected own-code copy. page_text_v1 job 7dff8804 read all four existing unindexed evidence copies (4/4): three MPhil and one exchange page print no code; 088847C prints 088842G and is refused as the advanced-science variant. For the five courses with no binding, the current official Study Abroad page was captured as f6f6517c in window 5e706f94 and read with the transition/inbound-exchange pages in job 598f1420 (3/3). Checks returned four unproven and one name refusal. No bind, no no-source outcome and no admission.

BLOCKER · UNSW Sydney · official links · five no-binding courses (022160B, 060623E, 097353F, 097355D, 097367M) · engine · current provider pages prove programme families but no course identity; 097355D historical no-page decision is rejected · S1-Build · governed course-source applicability/classifier route; never bind shared provider pages or set no-source by hand.

CREDITS · 1 Firecrawl credit (47254 → 47253); close telemetry again reports 0 units. Existing capture receipt-parity line remains open.

BUILD · #2458 and #2460 are HOLD at 15:31; neither route was used. New ENGINE line added to coord-s1/mailbox/LANES-TO-S2-BUILD.md.

SHEET · UNSW 2027 row 1098 and Field Configuration AU53 row 8 updated and read back.

LESSON · A provider programme page is L2 evidence, not course identity. Run course_page_check_v1 without synthetic identity; read unindexed stored copies before further capture; a rejected no-page proposal is not a current no-source outcome.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory pictures current | +4 fees; 3 verified 2027 link rebinds; non-Handbook audit found 99 missing links with no current own-code copy; five no-binding courses checked on current provider pages; jobs 598f1420 and 7dff8804; 0 canonical link gain | #2457/#2458/#2460 HOLD; five-course classifier/applicability ENGINE line; capture receipt parity still open | continue remaining Handbook/non-Handbook no-proof cases through stored evidence/current own-site discovery; do not bind provider pages without identity or mark no-source before classifier; retest 106117F only when #2460 LIVE and 110672M when #2458 LIVE

GATE REFRESH · 21 Dec 2026, 15:43 AEDT · Close pictures unchanged. #2457 head 7194950f and #2458 head f50204a6 are under REVIEW; neither is LIVE. #2460 remains HOLD. No review head was used.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory close pictures current | +4 fees; 3 verified 2027 link rebinds; non-Handbook audit found 99 missing links with no current own-code copy; five no-binding courses checked on current provider pages; jobs 598f1420 and 7dff8804; 0 canonical link gain | #2457 head 7194950f and #2458 head f50204a6 under review; #2460 HOLD; five-course classifier/applicability ENGINE line; capture receipt parity open | continue remaining no-proof cases through stored evidence/current own-site discovery; do not bind provider pages without identity or mark no-source before classifier; retest 110672M only when #2458 LIVE and 106117F only when #2460 LIVE


STARTED 21 Dec 2026, 15:50:00 AEDT · restart · resume UNSW from the non-Handbook identity audit; reconcile FC-35 and #2457/#2458/#2460/copy-binding releases, then continue the remaining no-proven-page link cohort


## UNSW stored-sitemap successor-code audit · 21 Dec 2026, 16:01:21 AEDT

RESULT · Mandatory close pictures are unchanged: 648 courses; links 243 gaps and 405/56/38/149 field classes; fees 368 gaps; intakes 206 gaps. Fresh refind applied one exact 2027 CRICOS-proved page for 085777C (evidence ff737db5, receipt 440022), but Website v3 and Zoho v3 still return the old study URL, so it is not a canonical gain. Ten exact-name current study URLs already stored were excluded because their signed copies prove successor/different CRICOS: 000947D→110653C, 001917B→110685F, 006681K→106822C, 081431F→110686E, 085131G→088865A, 085132G→088867K, 085167G→110684G, 085468E→109016J, 088868J→110671A, 110675H→110674J. No capture, no synthetic identity, no no-source outcome and no admission.

SHEET · UNSW 2027 row 1099 and Field Configuration AU53 row 8 updated. Confirmed gains stay 41; receipt 440022 is recorded as writer/consumer pending.

LESSON · An exact-name current URL can be a successor registration. The signed printed CRICOS decides; a guarded rebind counts only after canonical and both consumers agree.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory close pictures current | +4 fees; 3 prior verified 2027 rebinds; fresh refind applied 085777C→2027/2651 receipt 440022 but consumers still old; 10 exact-name current study pages proved successor/different CRICOS and stayed held; 0 canonical gain | #2457/#2458 under review; #2460 new head e57e5942 under review, none LIVE; classifier/applicability and capture-parity lines open | continue remaining no-proof stored-sitemap candidates; do not bind successor codes, use REVIEW heads or count receipt 440022 as admission; retest 110672M only when #2458 LIVE and 106117F only when #2460 LIVE


STARTED 21 Dec 2026, 16:23:27 AEDT · restart · resume UNSW from receipt 440022 consumer verification; reconcile only LIVE reader gates, rerun mandatory pictures, then continue the remaining stored-evidence link cohort


## UNSW remaining current-sitemap identity audit · 21 Dec 2026, 16:30:46 AEDT

RESULT · Mandatory opening and closing pictures are unchanged: 648 courses; links 243 gaps and 405/56/38/149 field classes; fees 368 gaps; intakes 206 gaps. Stored-only page_text_v1 job 16e5038f completed 2/2 and excluded 077429A→110682J plus 088849A/088852F→088842G. One governed exact current-sitemap capture for 052227F (window 337bdf01, crawl e3fb4c39, one actual Firecrawl credit) redirected to the current 110660D page; signed job 135a63e7 completed 1/1. No binding, no no-source outcome and no admission. Receipt 440022 still changed only the coverage binding: catalogue course_url and Website/Zoho remain old; d74_link_proofs_v1 returns no candidate for the non-empty stale canonical URL.

ENGINE · Added the precise UNSW 085777C non-empty canonical-link replacement line to LANES-TO-S2-BUILD.md. The required route must preserve locks and prior value, issue a receipt, publish, and verify both consumers. #2457, #2458, #2459 and #2460 are not LIVE; no REVIEW head was used.

SHEET · UNSW 2027 row 1100 and Field Configuration AU53 row 8 updated and read back. Confirmed gains remain 41; this pass used one Firecrawl credit and produced zero canonical admissions.

LESSON · A current sitemap address is discovery only: follow its redirect and use the signed printed CRICOS. Binding evidence and the canonical course URL are separate governed transitions; never count a binding receipt until the canonical row and both consumers agree.

RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory pictures current | +4 fees; 3 prior verified 2027 rebinds; 085777C exact 2027 binding receipt 440022 remains canonical-writer pending; 13 current-sitemap candidates now prove successor/sibling codes; 052227F redirect capture proved 110660D; 0 canonical gain | no #2457/#2458/#2459/#2460 LIVE; classifier/applicability, capture parity and canonical replacement ENGINE lines open | continue the remaining lower-similarity stored-sitemap candidates; do not bind successor codes, use REVIEW heads or count binding receipts as admissions; retest 110672M only when #2458 LIVE and 106117F only when #2460 LIVE

STARTED 21 Dec 2026, 16:51:53 AEDT · restart · resume UNSW from the successor-code audit; reconcile FC-37 and current #2459/#2457/#2458/#2460 LIVE state, then continue the remaining no-proof stored-sitemap cohort


RESULT 21 Dec 2026, 17:00:00 AEDT · UNSW Sydney · mandatory READER-STATUS, FIELD-COVERAGE and FIELD-PICTURE rerun; coverage unchanged. Remaining current-sitemap title candidates classified from existing signed copies: 90 courses = 73 another-course identities, 16 no target identity, 1 unstored sibling-looking URL, 0 target identities. Ten highest checks produced nine explicit successor/adjacent codes and one unproven page; four further no-index checks were three unproven and one shared-page refusal. Refind remains 197 no_proven / 1 conflict / 1 obsolete-2020 would-rebind / 1 current. No capture, bind, no-source outcome, stage-8 request, receipt or canonical admission. #2457/#2458/#2459/#2460 remain not LIVE; no review head used. Sheet update queued after the shared Google read quota resets.
RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory pictures current | +4 fees; 3 prior verified 2027 rebinds; 085777C receipt 440022 still canonical-writer pending; current-sitemap remainder classified: 90 candidates = 73 other-code / 16 unproven / 1 unstored sibling-looking / 0 target identity; 0 canonical gain | no #2457/#2458/#2459/#2460 LIVE; classifier/applicability, capture parity and canonical replacement ENGINE lines open | do not spend or bind from title similarity; update/verify the Sheet when quota resets, then continue the residual no-sitemap/no-proof cohort; retest 110672M only when #2458 LIVE and 106117F only when #2460 LIVE


SHEET 21 Dec 2026, 17:02:39 AEDT · UNSW 2027 row 1101 and Field Configuration AU53 row 8 updated and read back. Formatting, wrapping and neighbouring structure were preserved. Confirmed gains remain 41 (37 earlier + four 2027 first-year fees); this identity audit adds zero admissions.
RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory pictures current | +4 fees; 3 prior verified 2027 rebinds; 085777C receipt 440022 still canonical-writer pending; current-sitemap remainder classified: 90 candidates = 73 other-code / 16 unproven / 1 unstored sibling-looking / 0 target identity; Sheet row 1101 and AU53 row 8 verified; 0 canonical gain | #2458 PASS but not LIVE; #2457/#2459/#2460 not LIVE; classifier/applicability, capture parity and canonical replacement ENGINE lines open | do not spend or bind from title similarity; continue the residual no-sitemap/no-proof cohort; retest 110672M only when #2458 LIVE and 106117F only when #2460 LIVE


STARTED 21 Dec 2026, 17:22:08 AEDT · restart · resume UNSW from the residual no-sitemap/no-proof cohort; reconcile the new Admit-now-first mandate and current #2458/#2460 LIVE state, then take the next governed gain

RESULT 21 Dec 2026, 17:31:00 AEDT · UNSW Sydney · Mandatory READER-STATUS.sql, FIELD-COVERAGE-ALL.sql and FIELD-PICTURE.sql rerun: v28 current; 648 active; gaps links 243, fees 368, intakes 206; pictures unchanged. #2458 s2118 is LIVE and 110672M now passes course_page_check_v1 by own_code, fixing the false sibling refusal. The governed same-URL rebind selected c526e201 no-fee monitor evidence and read back status=mismatch, not provider-owned signed ea66fa91 whose current job 7d1c3ba7 proves own CRICOS, international view and 2027 A$55,500 first_year. Exact cause recorded: rebind excludes a provider-owned entity_id even though stored_copy_identity_v1 proves the course. #2460 exact-copy binding is HOLD at bf9af441. No stage-8 request, fee write, receipt or consumer change; active 2026 A$53,000 remains and no active 2027 fee exists. 0 canonical gain.
SHEET 21 Dec 2026, 17:29:52 AEDT · UNSW 2027 row 1102 and Field Configuration AU53 row 8 updated and read back; 110672M records identity PASS, selected c526e201 vs qualifying ea66fa91, #2460 dependency and zero admission.
LESSON 21 Dec 2026, 17:28:21 AEDT · A live identity PASS is not exact-copy readiness. Always read back selected evidence, binding status and typed value; provider-owned entity_id can fall outside the old rebind branch. Stop before L4/L5 and use #2460 rather than hand-binding.
RESTART LINE: UNSW Sydney | all areas, links + fees + intakes first | fees/intakes active v28; rule 460 active; HDR calendar recorded; mandatory close pictures current | #2458 LIVE and 110672M own-code identity PASS; same-URL rebind selected c526e201 no-fee monitor copy, not signed ea66fa91 A$55,500 first_year; no stage 8, receipt or canonical gain; prior +4 fees and 3 rebinds retained | #2460 exact-copy binding HOLD at bf9af441; #2457/#2459 also not LIVE; canonical writer and capture parity lines remain open | retest 110672M only after #2460 LIVE using exact signed ea66fa91, then run governed fee admission and both-consumer readback; continue residual stored-evidence cohort without spend

STARTED 21 Dec 2026, 17:43:30 AEDT · restart · resume UNSW from the signed current-sitemap classification; check #2458/#2460 LIVE state, then continue the residual no-sitemap/no-proof stored-evidence cohort

BLOCKER 21 Dec 2026, 17:47:30 AEDT · UNSW Sydney · fees · 106117F · #2460 LIVE exact-copy call refused no_declared_view (event 440245): active v28 page_view is type none, while bcb4cf6d/2ac032b8 proves same address, own CRICOS, international view and 2027 A$62,500 first_year. ENGINE line posted; no manual bind or fee write.


## 21 Dec 2026, 18:04:10 AEDT · UNSW intake drafts v29/v30 held on target-year proof
- Mandatory READER-STATUS.sql, FIELD-COVERAGE-ALL.sql and FIELD-PICTURE.sql were rerun. UNSW remains current on fees/intakes v28 with 648 active courses; gaps links 243, fees 368, intakes 206, deadline 648, English 229, academic entry 335, description 323 and delivery 182. Pictures remain links 405/56/38/149, fees 280/2/215/151 and intakes 442/4/52/150.
- v29 added broad `Intake Period` alternatives and was tested by fields_v1 job `4d88ebd2-968d-471e-b404-1ac87c640fd3` (10/10). Seven exact own-course positives returned zero rows; the no-intake negative and multi-code conflict passed. Its unchanged control was stale/cross-scope, so v29 was not qualified.
- v30 was rebuilt from active v28, used literal list layouts, and replaced the control with current in-scope 0100680. Job `c86511dd-650e-498b-9c73-c43cface0ee2` completed 10/10. The negative, conflict and unchanged sibling all passed, while all seven positives again returned `no_intake_pattern`.
- The signed outputs resolve the hold: those seven stored Handbook pages have own CRICOS and international view but their year presence stops at 2018/2019/2026; they do not prove a 2027 offering. A configuration must not attach UNSW's 2027 calendar to those 2026 pages. v29 and v30 remain draft; no qualification, activation, Admit now request, receipt or consumer change.
- #2460 is LIVE, but the exact 106117F copy-bind call refused `no_declared_view` at event 440245 because active v28 declares `page_view.type=none`; the signed copy itself proves `international_view=true`. The exact follow-up ENGINE line is already in LANES-TO-S2-BUILD.md.
- Google Sheet readback verified at UNSW 2027 row 1103 and Field Configuration AU53 row 8. Confirmed gains remain 41.

RESTART LINE: UNSW Sydney | deadline next after intake year-proof hold | fees/intakes active v28; intake drafts v29/v30 unqualified; jobs 4d88ebd2/c86511dd; controls pass but 7 own-code Handbook pages have no 2027 context; #2460 copy bind event 440245 no_declared_view | stored deadline copy 497fcf84 offshore term layout; #2460 declared-none follow-up; 648 deadline gaps | inspect 497fcf84 against current deadline rules, draft/test only if the offshore column and term year are explicit; keep v29/v30 and 2026 Handbook intake cases held; no self-qualification or activation


## 21 Dec 2026, 18:11:41 AEDT · UNSW deadline copy proves data; registered configuration route is incomplete
- Stored copy `497fcf84-7ae1-45c5-bc7d-b10686b65abf` was read through current fields_v1 job `dad7f618-7ab2-4f9b-ab67-528adca5f3e2` (1/1). The active generic reader selected only `Application closing date Sunday, 15 November 2026`, not the three-term offshore layout.
- Verified source controls remain: Term 1 start 15 Feb 2027 / offshore close 15 Nov 2026; Term 2 31 May / 25 Feb 2027; Term 3 13 Sep / 10 Jun 2027. Onshore cells remain negatives.
- Current registered keys include `intakes.central_term_pages`, `central_term_layout` and `date_formats`. They do not include the required `all.table_column_roles` map or `all.weekday_names`; UNSW has no active central-term reader-rule rows. Configuration cannot safely select the Offshore column across all term blocks or parse the printed weekday form. Per UNTETHER-01 this is the one-line inexpressible case: **UNSW deadlines — required Offshore column-role map and weekday-date key are not registered; do not save a partial configuration.**
- No draft save, qualification, activation, Admit now request, receipt or consumer change. Google Sheet readback verified at UNSW 2027 row 1104 and Field Configuration AU53 row 8. Move to academic entry.

RESTART LINE: UNSW Sydney | academic entry next | fees/intakes active v28; intake v29/v30 held; deadline 497fcf84 job dad7f618 proves source but registered table_column_roles/weekday_names route absent; confirmed gains 41 | 335 academic-entry gaps; preserve existing rule #267 and course-level overrides | inspect current academic-entry evidence/rules and test only exact current 2027 own-source cases; keep deadline and 2026 Handbook intake holds; no self-qualification

STARTED 21 Dec 2026, 18:19:40 AEDT · restart · resume UNSW academic entry from the deadline route hold; inspect the current AER configuration, exact 2027 entry evidence and the largest recoverable cohort

STARTED 21 Dec 2026, 18:28:24 AEDT · restart · resume UNSW from the exact-copy binding hold; reconcile live #2460/#2457/#2459 status, rerun mandatory pictures, then admit only current proved values through governed routes


## 21 Dec 2026, 18:35:36 AEDT · UNSW description and delivery stored-page close
- Re-ran `READER-STATUS.sql`, `FIELD-COVERAGE-ALL.sql` and `FIELD-PICTURE.sql`. UNSW v28 remains current. Gaps remain: link 243, fees 368, intakes 206, deadline 648, English 229, academic entry 335, description 323, delivery 182.
- Description: gate `e103f54f-0848-48ac-999b-e43f20023c82` passed the requested five-positive/one-negative/one-conflict/one-unchanged-sibling pattern. Full jobs `8e23637d-750d-42e0-8c36-6ce1da4feb9b` and `32cbd01b-3b56-4f56-ae06-03f0bc5aa6b9` read 170/170 stored copies with zero failures. Disposition: 130 identity-proven extracts; 9 identity-held passages; 18 identity refusals; 13 meta-only; 1 not-course-page; 1 too-short; 146 no bound copy; 5 no page record.
- BLOCKER · UNSW Sydney · description · 130 extracted eligible values · no-route · jobs e103f54f/8e23637d/32cbd01b · COORD-S1/S1-Build · run the registered description writer when live and exclude the 9 identity-held passages.
- Delivery: current results plus `a275be07-f148-41f2-b144-028fb35eb069` produced 0 eligible values: 8 identity conflicts, 25 no-delivery-words, 3 exact pages with unsupported `Research`, 141 no bound copy, 5 no page record.
- BLOCKER · UNSW Sydney · delivery · 182 gaps / 0 eligible · no-route plus source/identity · jobs 11dcd481/a275be07 · COORD-S1 · do not map `Research`; retry only with an exact bound page, supported delivery wording and live writer route.
- No draft, qualification, activation or admission was attempted. Confirmed gains remain 41. Google Sheet readback verified at `UNSW 2027` rows 1105–1106 and `Field Configuration AU53` row 8.

RESTART LINE: UNSW Sydney | scholarships and university profile next | description no-module/no-route; delivery 0 eligible/no-route | jobs e103f54f, 8e23637d, 32cbd01b, a275be07 | 130 identity-proven description extracts held for writer; delivery source/identity holds | inspect current stored scholarship/profile evidence, then refresh the whole-university blocker ledger


STARTED 21 Dec 2026, 18:52:42 AEDT · restart · resume UNSW scholarships and university profile from the description/delivery stored-page close; reconcile current configuration, own-site evidence and registered admission routes
## 21 Dec 2026, 18:55:19 AEDT · UNSW academic-entry route trace
RESULT · Mandatory live pictures remain 648 active; academic entry 313 present / 335 missing. The missing cohort is 143 with a course URL and 192 without; 20 gaps are matrix-only because the provider matrix is active but no course-entry row exists. Existing rule #267 and course-level overrides were preserved. Provider Read now refused all work because item 498596/job 54f09983 remains leased after its 3 Dec expiry; that course already has AER. Five reviewer-ready and three needs-input packets remain.
BLOCKER · The official stored 2027 PDF b1222e5d/eacb595d has 1,932 active legacy rows over 44 linked courses (India 128, Nepal 0; 21 labels unresolved), but UNSW has no reviewed aer_table_mapping. The actual container submit returned jobs=[], items=0, note "no stored HTML copy among the sources". Two exact ENGINE lines were posted to LANES-TO-S2-BUILD.md for expired-lease recovery and a typed 29-column PDF mapping/writer route.
SHEET · UNSW 2027 row 1107, UNSW entry 2027 row 16 and Field Configuration AU53 row 8 were updated and read back. Formatting and wrapping metadata were preserved. No admission, receipt or consumer change; confirmed gains remain 41.
LESSON · A provider-wide on-demand plan must never let an expired lease on an already-covered course freeze every missing course. The central table's presence and legacy rows do not make it current container proof: require a reviewed mapping that preserves every printed board, scale and course override, and leave Nepal absent when the source prints none.
RESTART LINE: UNSW Sydney | scholarships and university profile next while academic-entry ENGINE blockers are open | academic entry 313/648 present, 335 gaps; 143 linked, 192 no URL; rule #267 preserved; 5 reviewer-ready and 3 needs-input packets | expired lease 498596 blocks provider Read now; stored 2027 PDF b1222e5d has 1,932 legacy rows / 44 courses but no reviewed mapping; entry_tables_v1 submit jobs=[] items=0 | continue unaffected UNSW evidence/configuration work; when the governed lease recovery and typed PDF route are LIVE, rerun academic entry, settle packets, admit only signed rows, and verify both consumers


## 21 Dec 2026, 19:06:35 AEDT · UNSW scholarships and university-profile route close
- Re-ran the mandatory `READER-STATUS.sql` and `FIELD-COVERAGE-ALL.sql`. UNSW remains absent from the switched-reader exception list, so fees/intakes v28 remain current. Course gaps are unchanged: link 243, fees 368, intakes 206, deadline 648, English 229, academic entry 335, description 323, delivery 182.
- Scholarships: fresh provider coverage at 21 Dec 2026 18:34:57 AEDT shows 780 candidates, 766 read, one candidate unread, 42 active scholarships and 15 published. The coverage ledger separately contains 25 admitted-not-published page items (20 applications closed, three with no stated value, two with both reasons), four awaiting Layer 4, 20 source-found pages waiting for the AI reader and 10 incomplete listing traversals. `uniscout_field_verdict_v1(...,'scholarships')` is false. Neither `LANES-TO-S2-BUILD.md` nor the on-demand route register has a LIVE scholarship lane-key Read/Admit route.
- BLOCKER · UNSW Sydney · scholarships · 20 unread source pages + 10 incomplete listing traversals + 4 Layer 4 cases · no-route · coverage refreshed 2026-12-21T07:34:57Z · COORD-S1/S1-Build · retry through the registered route only when `AdmitNow-Scholarships` is LIVE; do not invent award values, audiences or dates.
- University profile: provider-description read `5cddc774-1238-4379-9f4f-ca93ebd746c1` is already admitted and Website/Zoho verified from UNSW's official about page, evidence `15d7978c-4516-48b3-a0e4-dfed5dc3a145`, hash `05aaf9bf…`. `enrols_international=true`. Logo remains absent; UniScout build `c769bd8e2940` reports latest profile `59587bb7-67a7-48b6-a82a-878f9df26e30` in `mapping` with no finish time. `uniscout_field_verdict_v1(...,'university_profile')` is false and there is no LIVE profile lane-key route.
- BLOCKER · UNSW Sydney · university profile · verified description retained; logo absent / profile unfinished · no-route · read 5cddc774, evidence 15d7978c, profile 59587bb7 · COORD-S1/S1-Build · retry only when `AdmitNow-UniversityProfile` is LIVE; preserve the admitted description and international flag.
- No capture, draft, self-qualification, activation, admission, receipt or consumer change. Confirmed gains remain 41. Google register readback verified at `UNSW 2027` rows 1108–1109 and `Field Configuration AU53` row 8.

RESTART LINE: UNSW Sydney | refresh whole-university blocker ledger and prepare cumulative close/handoff | scholarships 42 active / 15 published; 20 pages await AI read, 10 listing traversals incomplete, 4 Layer 4; profile description verified, logo absent, profile unfinished | no LIVE scholarship or university-profile lane-key route; course-field blockers remain recorded; confirmed gains 41 | reconcile every UNSW field outcome against current LIVE route lines, send only unresolved route/configuration blockers to COORD-S1, and retain all evidence/identity holds

STARTED 21 Dec 2026, 19:23:28 AEDT · restart · resume UNSW from the scholarship/profile route close; rerun mandatory live pictures, reconcile all field outcomes and LIVE routes, then prepare the cumulative close or exact remaining handoff


BLOCKER · UNSW Sydney · fees · 1 (110672M) · engine · #2460 exact-copy route is LIVE, but security.course_page_bind_copy_v1(course 6d803bc7, evidence ea66fa91) refused not_bound because coverage_course_pages is mismatch on the older no-fee copy c526e201; the signed target still proves own CRICOS, international view, 2027 and A$55,500 first_year. The route cannot recover a guarded mismatch without first binding another copy; do not do that workaround. · event 440667 / evidence ea66fa91 / signed job 7d1c3ba7 · S2-Build · retry when the exact-copy route accepts an otherwise eligible mismatch row under the same identity, audience, lock, Layer 4, build and version fences

RESULT 21 Dec 2026, 19:30:57 AEDT · UNSW cumulative field ledger refreshed from mandatory SQL and current LIVE lines. 648 active; gaps links 243, fees 368, intakes 206, deadline 648, English 229, academic entry 335, description 323 and delivery 182; duration and campus complete. Reader fees/intakes v28 remains current; v29/v30 remain HOLD, not qualified or active. Exact-copy retry for 110672M refused not_bound event 440667; 106117F remains no_declared_view event 440245. Rankings are already linked and Website-visible: QS 2027 19, THE 2027 =75 and ARWU 2026 =81; catalogue.provider_rankings count 0 is not a ranking absence. No new admission or consumer change; cumulative confirmed gain 41. Google Sheet UNSW 2027 row 1110 and Field Configuration AU53 row 8 updated and read back.

HANDED-ON 21 Dec 2026, 19:30:57 AEDT · UNSW Sydney · next: keep the university claim released with every remaining course group tied to its recorded source, identity, Layer 4, configuration or no-route owner; resume the exact affected group only when its named LIVE trigger lands, then admit through the governed route and remeasure

RESTART LINE: UNSW Sydney | HANDED-ON cumulative whole-university ledger | 648 active; current v28; confirmed gain 41; Sheet UNSW 2027 row 1110 / AU53 row 8 | links 243, fees 368, intakes 206, deadline 648, English 229, academic entry 335, description 323, delivery 182; duration/campus complete; scholarships 42 active/15 published; profile description verified; rankings Website-visible | exact-copy 110672M not_bound event 440667; 106117F no_declared_view 440245; remaining named route/config/source/identity/Layer4 blockers retained | on the next restart take the board's first eligible university unless COORD posts a LIVE trigger for UNSW; if UNSW reopens, work only the unblocked cohort and preserve v28, v29/v30 HOLD and all identity holds

STARTED 21 Dec 2026, 19:50:32 AEDT · restart · close UNSW cumulatively from the current full-field ledger; remeasure all fields, reconcile every remaining cohort to a recorded outcome/owner, and run any newly LIVE registered route before considering UQ

CLAIM 21 Dec 2026, 19:53:34 AEDT · The University of Queensland · e55396d2-869a-46ef-9d17-841c7eab1313 · official links, fees, intakes, deadline, description, delivery mode and campus · S3-FieldConfig

HAND-OVER 21 Dec 2026, 20:00:55 AEDT · UQ · intakes · draft v27 from active v23 · job 3c57b35f-0992-4bc7-b4cc-271c24aaf10d · 11/11 cases pass (8 positive/unchanged, 3 must-be-empty), current build c769bd8e2940, 0 contradictions · change only direct printed Research Quarter 1–4 dates and removes dateless catch-all while preserving v25 Semester 2 classes correction; no calendar-created offer · fresh direct-first cohort 7 stored/read plus page_text job ab6138a0-e5be-47fd-bfcf-90f00462c2dd: three current pages 0100213/0100215/094716G print own CRICOS and exact research starts; four pages now print replacement CRICOS and remain identity-held · selected-copy bindings events 440897–440899 succeeded under release 115 type-none eligibility · qualify v27 on admitted_subset and activate intakes only; then reread three bound fresh copies and use governed intake admission


INEXPRESSIBLE · UQ · deadline · UQ's own current coursework pages print 30 Nov of the previous year for Semester 1 and 31 May of the commencement year for Semester 2, while five research/special pages print neither standard deadline; current registered configuration keys cannot express previous-year/same-year arithmetic bound to course-own term starts. Preserve course exceptions. · page_text job ab6138a0-e5be-47fd-bfcf-90f00462c2dd / fresh window d06e13e2-eb16-4594-981a-b2b4ae974ed0 · 21 Dec 2026, 20:16:48 AEDT

BLOCKER · UQ · intakes · route · Admit now de927897 / run 731df6be / cycle f6e874ba read 55 stored pages and reached cycle state admitted with zero new receipts, but the outer intakes-only run remains admitting after five attempts because the out-of-scope fees burst is still draining (168 pending). No bypass; active v23 stays. · qualify/switch v28 with the intakes target and make the intakes-only on-demand route settle independently of fees, then rerun the three exact bound pages · 21 Dec 2026, 20:16:48 AEDT

RESULT 21 Dec 2026, 20:16:48 AEDT · UQ cumulative configuration pass: fresh direct-first seven pages stored/read at zero Firecrawl units; three own-CRICOS pages bound events 440897–440899; four replacement-CRICOS pages identity-held; intake v27 passed 11/11 job 3c57b35f-0992-4bc7-b4cc-271c24aaf10d, qualification saved v28 without the intakes target, so not activated; relative deadline rule recorded INEXPRESSIBLE; Admit now produced zero receipts and is route-stalled. Coverage unchanged: 386 active; gaps links 51, fees 76, intakes 60, deadline 386, English 12, academic entry 79, description 80, delivery 54, campus/duration 0. Sheet UQ 2027 row 856 and AU53 row 25 updated/read back. Website v3 and Zoho v3 N/A because no value changed.

HANDED-ON 21 Dec 2026, 20:16:48 AEDT · The University of Queensland · next: COORD qualification/switch-on of the intakes target in v28 and correction of the intakes-only on-demand settlement fence; after LIVE, reread the three exact bound copies, Admit now, verify receipts and both consumers, and remeasure. Preserve active v23, four replacement-code identity holds, course deadline exceptions and all other lane outcomes.

RESTART LINE: The University of Queensland | intakes v27 tested / qualified record v28 lacks intakes target | job 3c57b35f-0992-4bc7-b4cc-271c24aaf10d 11/11; fresh page_text ab6138a0; bindings 440897–440899 | waiting on COORD qualification/switch carrying intakes and on-demand intakes-only settlement independent of the 168-pending fees burst; active v23 retained; zero receipts | when both routes are LIVE, reread the three exact bound pages, Admit now, verify Website v3 and Zoho v3, remeasure UQ; otherwise take the board's next eligible university while preserving all UQ holds


STARTED 21 Dec 2026, 20:28:59 AEDT · restart · resume from UQ hand-off; rerun the mandatory live pictures, verify whether UQ's named triggers are LIVE, otherwise take the board's next eligible university and work its highest-yield field cohort

CLAIM 21 Dec 2026, 20:30:54 AEDT · Australian National University · e47a940d-186f-4a17-bb22-2b794b73248c · official links, fees, intakes, deadline, description, delivery mode and campus · S3-FieldConfig

PROGRESS 21 Dec 2026, 20:46:22 AEDT · Australian National University · mandatory READER-STATUS and FIELD-COVERAGE-ALL rerun; ANU baseline 377 active / 334 links / 279 fees / 322 dated intakes. Governed links request d165b85e-0407-443a-b440-fdfa89b6b7c8 settled: 29 first fills, 5 replacements, 324 unchanged, 34 receipts; official links now 363/377. Holds: 5 NO_BOUND_PAGE, 1 LAYER4_PENDING, 9 LINK_REPLACED_REJECTED_OR_HELD and 4 IDENTITY_NOT_CRICOS_OR_EXACT_TITLE. Website v3 and Zoho v3 exact parity PASS for 050796M, 079653K and 121738G. Sheet ANU 2027 rows 730–731 and AU53 row 22 updated.

ENGINE 21 Dec 2026, 20:46:22 AEDT · Australian National University · fees · copied to LANES-TO-S2-BUILD · request ac8e09fd read 279/279, cycle 6666b799 admitted, 171 unchanged and 20 GOLDEN_PAGE_HOLD. Four are unsafe false holds on missing first fills with current portable own-CRICOS proof and no manual lock: 074016B, 079653K, 121736J, 121738G. Sixteen replacement holds remain protected. Build must distinguish first fills from replacements; no direct write made.

RESTART 21 Dec 2026, 20:46:22 AEDT | Australian National University | links 363/377 after 34 receipts; fees 279/377; fee request ac8e09fd-eefd-4312-b49c-9598073387ac still running while cycle 6666b799 has admitted 171 unchanged and 20 GOLDEN_PAGE_HOLD | reader job ec721583-afb3-466b-ba30-1c0f96986a4c 279/279; Website v3 and Zoho v3 link parity passed for three samples | waiting on the same fee request to settle and on the governed fee writer to distinguish four missing first fills from 16 valid replacement holds; link holds preserved | poll ac8e09fd to settled without starting another request, remeasure ANU fees, verify any receipts on both consumers; do not replay links; continue ANU's next highest-yield eligible field after recording the fee outcome

STARTED 21 Dec 2026, 20:57:00 AEDT · restart · poll ANU fee request ac8e09fd-eefd-4312-b49c-9598073387ac to settlement, remeasure and verify; then continue ANU without replaying links

CLOSED 21 Dec 2026, 20:57:35 AEDT · UNSW Sydney · links, fees, intakes, deadline, description, delivery mode, campus · gain 41 recorded at 19:30 · blockers 8 field groups with owners in that ledger; v29 and v30 retired, v28 only active version

ENGINE · The University of Queensland · intakes · exact admitted-evidence cohort (5 active intake evidence pages + 3 research pages; 10 mapping dates) · admitted_subset qualifier returned saved=null, modules_passed=[], admitted_rows=0 / matched_rows=0 / mapping_only_rows=10 because any prior admitted MDG cycle globally empties the intake baseline · job 1b1be615-e687-41d7-bace-4cb5549bb445 / build c769bd8e2940 · S1-Build via LANES-TO-S2-BUILD · retry exact cohort after baseline fix is LIVE; no alternate baseline or replay

CLOSED 21 Dec 2026, 20:57:35 AEDT · The University of Queensland · links, fees, intakes, deadline, description, delivery mode, campus · gain 0 · blockers: intake qualifier engine, deadline relative arithmetic release 116 §5(d), existing recorded source/identity/no-route groups; gap_closure_summary_v1 no_outcome=0 in every main-lane field; v27/v28 retired, active v23 preserved; request de927897 settled DONE with 55 read / 31 unchanged / 49 held / 0 failed / 0 receipts

RESULT: The University of Queensland, intakes: exact admitted-evidence job 1b1be615 completed 8/8 but governed qualification refused at the admitted baseline; no activation; Admit now de927897 settled DONE with zero gain; sheet and university record updated
NEXT: Australian National University, resume from ac8e09fd fee first-fill blocker and current whole-university ledger without replay
RESTART LINE: Australian National University | links/fees/intakes/deadline/description/delivery/campus | no new draft; active v14 | prior request ac8e09fd, reader job ec721583, cycle 6666b799 | waiting on P0 first-fill GOLDEN_PAGE_HOLD fix for four proved annual fees; 29 link fills + 5 replacements already retained | claim ANU, reread its record and live closure summary, preserve prior receipts, work remaining unowned outcomes without duplicating ac8e09fd
LESSON: UQ admitted_subset empties active intake rows after any admitted MDG cycle; exact evidence ids alone cannot qualify until the baseline function is fixed.

CLAIM 21 Dec 2026, 21:01:28 AEDT · Australian National University · e47a940d-186f-4a17-bb22-2b794b73248c · links, fees, intakes, deadline, description, delivery mode, campus · S3-FieldConfig

PROGRESS · Australian National University · 21 Dec 2026, 21:01:28 AEDT · inherited request ac8e09fd is still running in outer phase read; do not duplicate. Prior current-build job ec721583/cycle 6666b799 retained 29 first-fill links and 5 replacements; four fee first fills remain GOLDEN_PAGE_HOLD under the existing P0 line. Live closure summary: main-lane outcomes recorded for every course; direct per-course delivery view reports admitted for all 377 despite the aggregate summary's 12 no_outcome count. Wait on the same request, then reconcile receipts and both consumers.

RESULT: The University of Queensland, intakes: exact admitted-evidence qualification refused by the governed admitted_subset baseline; v27/v28 retired, active v23 preserved; existing Admit now request settled DONE with 55 read, 31 unchanged, 49 held, 0 failed and 0 receipts; UQ CLOSED with blockers and both register rows updated
NEXT: Australian National University, keep claim; poll existing fee request ac8e09fd only, then reconcile receipts/consumers and the aggregate delivery closure disagreement
RESTART LINE: Australian National University | links/fees/intakes/deadline/description/delivery/campus | no new draft; active v14 | fee request ac8e09fd still running in outer read; prior reader job ec721583 and cycle 6666b799 retained | waiting on the same request, four first-fill GOLDEN_PAGE_HOLD fix and reconciliation of delivery summary 353 admitted + 12 held + 12 no_outcome versus per-course 377 admitted | poll ac8e09fd only; do not duplicate; when settled verify fee/link receipts and Website v3/Zoho v3, re-run live closure summary, record exact remaining owners and close ANU only if every main-lane key has one outcome
LESSON: UQ admitted_subset discards exact active intake rows after any admitted MDG cycle; preserve the active version and report the gate rather than changing baseline or replaying.
Finished: 21 Dec 2026, 21:02:18 AEDT
PROGRESS 21 Dec 2026, 21:06:24 AEDT · Australian National University · mandatory READER-STATUS.sql returned 35 exceptions and ANU is not one; FIELD-COVERAGE-ALL.sql returned 53 rows with ANU 377 active / gaps links 14, fees 98, intakes 55, deadline 375, description 105, delivery 24. FIELD-PICTURE: links 363 admitted / 10 current extracted / 1 bound-empty / 3 linked-unbound; fees 279 admitted / 5 current extracted / 86 bound-empty / 7 linked-unbound; intakes 322 admitted / 48 bound-empty / 7 linked-unbound.

RULE 21 Dec 2026, 21:06:24 AEDT · Australian National University · deadline · active v14 term_row_layout on current-build job ec721583-afb3-466b-ba30-1c0f96986a4c proves 1 Jul 2027 before 26 Jul 2027 starts for intake ids fc78be14-5465-4cb5-9683-408c714a6dbc, 388d5a0c-9b25-4b3d-b952-87678422b123, cc65f401-378c-4844-9d85-8bbf21df3eb2 and db64eb00-b8b3-4bec-954e-6db76209b1bc; the only remaining proof reason is AUTHORISED_SCOPE_MISSING. Evidence 73fe89a2 / 220fac4a / 10866c8d / 97732330, quotes and hashes read back. Two Semester 1 rows correctly remain DEADLINE_PAST_DISPLAY_UNVERIFIED (1 Dec 2026). COORD-S1: independently review and set only the exact four-intake deadline scope; do not include the two past rows.

ENGINE 21 Dec 2026, 21:06:24 AEDT · Australian National University · Admit now lifecycle · fee request ac8e09fd / underlying request d61f1fec / university run b2b3cf29 remains state=admitting, stage_seq=6, attempts=9 although its read step is done, job ec721583 completed 279/279 and cycle 6666b799 is admitted; no admit step row was recorded. The fee unit remains phase=read and the later intake request bd0b1050 is queued behind it. Copied to LANES-TO-S2-BUILD: advance idempotently from a completed/admitted cycle and settle/join both requests; no duplicate request or manual state edit.

ENGINE 21 Dec 2026, 21:06:24 AEDT · Australian National University · deadline · four exact current term-row candidates are proof-safe after independent scope review, but on-demand preview returns HELD:FIELD_NOT_ON_CONTAINER_ROUTE for deadlines. Copied to LANES-TO-S2-BUILD for AdmitNow-Field-Deadline; preserve the two past Semester 1 holds and all other term/binding/scope refusals.

RESTART 21 Dec 2026, 21:06:24 AEDT | Australian National University | links 363/377; fees 279/377; intakes 322/377; deadline 2/377 plus four tested Semester 2 candidates | fee request ac8e09fd outer-running behind completed job ec721583 and admitted cycle 6666b799; intake request bd0b1050 queued; deadline proof cohort logged for exact COORD review | waiting on lifecycle advance, fee first-fill writer fix, four-key deadline scope review and deadline on-demand route; two past deadline rows preserved | poll ac8e09fd and bd0b1050 only; do not duplicate; after settlement verify receipts and Website v3/Zoho v3, then remeasure and continue ANU description/delivery outcomes

RESULT: Australian National University, deadlines: four exact Semester 2 deadline rows tested on current-build job ec721583 and sent for independent scope review; no admission yet. Existing fee request remains stuck after its completed internal cycle; intake request bd0b1050 is queued; two engine lines posted.
NEXT: Australian National University, poll the existing fee and intake requests only; after settlement verify consumers, then continue description and delivery.
RESTART LINE: Australian National University | links 363/377; fees 279/377; intakes 322/377; deadline 2/377 + four tested | active v14; no new draft | ec721583 / ac8e09fd / bd0b1050 | lifecycle stuck after admitted cycle; fee first-fill writer, four-key deadline scope and deadline route pending | poll only, verify receipts/consumers, then continue ANU without replay
LESSON: An admitted internal MDG cycle does not guarantee the outer Admit now unit advances; inspect the university run and step ledger before waiting or submitting another request.
Finished: 21 Dec 2026, 21:06:24 AEDT
PROGRESS 21 Dec 2026, 21:09:38 AEDT · Australian National University · delivery reconciled and closed without replay: all 24 rows counted as gaps by FIELD-COVERAGE-ALL have c.delivery_mode null but at least one catalogue.course_campuses.delivery_mode value. security.field_closure_admitted_v1 therefore correctly returns admitted for all 377 courses. Website v3 and Zoho v3 both return delivery_modes=[on_campus] for 050796M, 079653K and 121738G. Sheet ANU 2027 row 734 and AU53 row 22 read back.

ENGINE 21 Dec 2026, 21:09:38 AEDT · Australian National University · delivery reporting · copied to LANES-TO-S2-BUILD · FIELD-COVERAGE-ALL counts only catalogue.courses.delivery_mode, omitting the accepted campus delivery source; gap_closure_summary_v1 additionally blocks field_closure_admitted_v1 with stale pipeline.course_completeness.missing for non-year fields. Result: false 24 coverage gaps and false summary 353 admitted / 12 held / 12 no_outcome while direct closure and both consumers show 377 admitted. Correct the two reporting paths; no catalogue replay or value write.

RESTART 21 Dec 2026, 21:09:38 AEDT | Australian National University | links 363/377; fees 279/377; intakes 322/377; deadline 2/377 + four tested; delivery reconciled 377/377 | fee ac8e09fd stuck after completed job/admitted cycle; intake bd0b1050 queued; deadline exact scope review and route pending; delivery consumers verified | waiting on lifecycle advance, fee first-fill writer, deadline scope/route; reporting fix is non-blocking for delivery data | poll existing requests only; then verify receipts/consumers, continue ANU description and close only with exact owners

RESULT: Australian National University, delivery: reconciled 24 apparent gaps to accepted campus delivery; true coverage 377/377 and Website v3/Zoho v3 samples pass. Reporting defect sent to Build; no data replay.
NEXT: Australian National University, poll existing fee and intake requests; keep four deadline rows in independent review; continue description after settlement.
RESTART LINE: Australian National University | links 363/377; fees 279/377; intakes 322/377; deadline 2/377 + four tested; delivery 377/377 reconciled | active v14 | ac8e09fd / bd0b1050 / ec721583 | lifecycle, fee writer and deadline scope/route pending | poll only, verify receipts/consumers, then continue description; do not replay delivery
LESSON: Coverage and closure summaries must use the same accepted delivery sources as field_closure_admitted_v1; course-level null is not a gap when campus delivery is populated.
Finished: 21 Dec 2026, 21:09:38 AEDT

STARTED 21 Dec 2026, 21:23:54 AEDT · restart · poll existing ANU fee and intake requests; re-read current mandates and COORD direction; continue ANU description without replaying closed delivery

PROGRESS 21 Dec 2026, 21:32:09 AEDT · Australian National University · mandatory audits rerun: READER-STATUS 35 exceptions, ANU absent/current; FIELD-COVERAGE-ALL 377 courses with links 14, fees 98, intakes 55, deadline 375, English 17, academic entry 87, description 105, duration 0, campus 0, delivery 24 false-reporting gaps. Fee request ac8e09fd is now done/settled with read 279, filled 0, receipts 0, unchanged 81; canonical fee coverage remains 279/377, so gain 0 and the four proved first fills remain behind the existing writer correction. No duplicate request.

BLOCKER 21 Dec 2026, 21:32:09 AEDT · Australian National University · description · 105 blanks fully classified: 68 evidence_pending/queue_read, 32 identity_unresolved/refind_page, 4 not_on_this_page, 1 current-read/no governed value. 98 current-build gap-page fields_v1 outputs contain no description key or value. Separate course-description machine ledger: 272 machine-admitted and two Layer 4 pending — 091195G withdrawn_awaiting_person; 0101474 evidence_stale on 2026 copy. Route the two through the existing governed person/current-copy queue; no Admit-now description route. Exact blocker copied to LANES-TO-S2-BUILD.

PROGRESS 21 Dec 2026, 21:32:09 AEDT · Australian National University · intake request bd0b1050 remains running phase read, chunks 0, read 0, receipts 0 after the fee request settled and two polls at least five minutes apart. Existing controller/read-stall line remains with Build; poll only.

RESTART 21 Dec 2026, 21:32:09 AEDT | Australian National University | links 363/377; fees 279/377; intakes 322/377; deadline 2/377 + four tested; description 272/377 with 105/105 gaps classified; delivery reconciled 377/377 | fee ac8e09fd settled zero gain; intake bd0b1050 stuck read 0; description two Layer 4 pending and 103 source/identity classes; deadline scope/route pending | waiting on intake controller/read, fee first-fill writer, description governed person/current-copy routes and deadline scope/route | poll intake only; continue ANU exact description owners and remaining fields; do not replay fee or delivery

RESULT: Australian National University: fee request settled with zero gain; all 105 description gaps now have exact outcomes and two actionable Layer 4 items are separated from 103 source/identity cases. Sheet and university record updated.
NEXT: Australian National University, poll the existing intake request only; process 0101474 through a current-copy governed description reread and 091195G through the existing person decision route; retain the fee and deadline blockers.
RESTART LINE: Australian National University | links 363/377; fees 279/377; intakes 322/377; deadline 2/377 + four tested; description 272/377, 105/105 gaps classified; delivery 377/377 reconciled | v14 current | fee ac8e09fd settled 0 gain; intake bd0b1050 running read 0 | poll only, exact description owners, no fee/delivery replay
LESSON: A generic closure action is not executable when the live reader schema cannot emit the field; reconcile the field-specific machine/Layer 4 ledger and canonical receipts before declaring work queued or admitted.
Finished: 21 Dec 2026, 21:32:09 AEDT

PROGRESS 21 Dec 2026, 21:39:00 AEDT · Australian National University · intake request bd0b1050 settled done at 21:33: chunks 3, examined 104, read 0, filled 0, replaced 0, unchanged 46, receipts 0. Held report: NO_INTAKE_ROW 50, EVIDENCE_AMBIGUOUS 98, AWAITING_OFFICIAL_CALENDAR 2, COURSE_IDENTITY_UNRESOLVED 3, NOT_PROVED_BY_CURRENT_EVIDENCE 2. Live coverage remains 322/377; gain 0, no consumer recheck.

PROGRESS 21 Dec 2026, 21:39:00 AEDT · Australian National University · intake remainder classified. 48/55 gaps have current bound results, all no_intake_pattern (19 dates absent; 29 broad year-presence candidates). Five stored-page controls show Academic Year 2027 selector only, no dated intake phrase, and successor CRICOS codes rather than the catalogue 082 codes; no rule widening. Exact other seven: three no_proven_page; three would rebind only to 2021/2017/2022 own-code copies and were refused; one settled not_on_this_page. Preview only; 0 mutations.

RESOLVED 21 Dec 2026, 21:39:00 AEDT · Australian National University · Admit now lifecycle observation copied to LANES-TO-S2-BUILD: fee ac8e09fd and intake bd0b1050 have both settled. The earlier stuck lifecycle symptom cleared without duplicate submission or manual state edit. Do not replay; intake canonical gain remains zero.

RESTART 21 Dec 2026, 21:39:00 AEDT | Australian National University | links 363/377; fees 279/377; intakes 322/377 CLOSED WITH BLOCKERS; deadline 2/377 + four tested; description 272/377 with 105/105 gaps classified; delivery 377/377 reconciled | fee and intake requests settled zero gain; intake 55 reasons recorded; description two Layer 4 pending; deadline scope/route pending | waiting on fee first-fill writer, description governed person/current-copy routes and deadline scope/route | no intake replay; continue ANU fee, description and deadline owners

RESULT: Australian National University intakes settled with zero gain and are closed with blockers at 322/377. All 55 gaps are now tied to current no-pattern or exact source/identity outcomes; no old-edition rebind was applied.
NEXT: Australian National University, continue the four proved fee first fills, two description Layer 4/current-copy items and four deadline scope/route candidates. Do not replay intakes or delivery.
RESTART LINE: Australian National University | links 363/377; fees 279/377; intakes 322/377 CLOSED WITH BLOCKERS; deadline 2/377 + four tested; description 272/377, 105/105 classified; delivery 377/377 reconciled | v14 current | fee/intake requests settled zero gain | continue fee/description/deadline only
LESSON: Academic Year 2027 in a page selector is not an intake date, and an old page carrying the legacy CRICOS code is not a current-edition rebind candidate.
Finished: 21 Dec 2026, 21:39:00 AEDT

STARTED 21 Dec 2026, 21:48:35 AEDT · restart · ANU: poll existing fee request ac8e09fd only, reconcile receipts/consumers and delivery closure counts, then continue the same university without replaying links


CLOSED 21 Dec 2026, 21:54:55 AEDT · Australian National University · main FieldConfig lane · v14 current, no new draft; links 363/377 (+29 first fills, +5 replacements), fees 279/377 with four exact first-fill writer blockers, intakes 322/377 closed with 55 exact outcomes, deadline four exact qualified rows awaiting route, description 105/105 blanks classified, delivery/campus 377/377. FC-ANU-9 proved 0101474's current 2027 page prints successor CRICOS 111566E, so no current-copy rebind or description write; 091195G remains withdrawn_awaiting_person. Sheet and university record read back. Gain this checkpoint 0.

CLAIM 21 Dec 2026, 21:54:55 AEDT · Avondale University · links, fees, intakes, deadline, description, delivery, campus · S3-FieldConfig · FC-46 §6 first: inspect active v13 calendar scope and replace word labels with exact ref.study_levels codes only after #2464 is LIVE; do not run a calendar-derived write before the engine gate.


CLOSED WITH BLOCKERS 21 Dec 2026, 22:02:17 AEDT · Avondale University · intakes level codes only · gain 0 · v13 retained; no draft, qualification, activation or replay. Exact census: 20 historical Semester 1 rows; sole gap General English/non_aqf_award. Prepared 5 positive / 1 negative / 1 conflict / 2 unchanged controls. Inexpressible with level codes alone: `diploma` covers two HE Undergraduate Certificate registrations and actual/VET Diplomas; `bachelor` includes 057311C Nursing, whose specific 16 Feb start conflicts with generic 23 Feb. #2464 is still not LIVE. BLOCKER owner COORD-S1: name the existing course/registration exception key after #2464 LIVE or retain held outcomes; do not guess or broaden. Record `universities/fd815678-avondale.md`; Sheet row/tab updated.

CLAIM 21 Dec 2026, 22:02:17 AEDT · Charles Darwin University · intakes calendar level codes only · S3-FieldConfig · FC-46 §6 next; read current v7.4 record/Sheet and exact active course-level census before any draft. No activation before #2464 LIVE.


CLOSED WITH BLOCKERS 21 Dec 2026, 22:06:33 AEDT · Charles Darwin University · intakes level codes only · gain 0 · v11 retained; no draft, qualification, activation, read or replay. Prepared 5 positive / 1 negative / 1 conflict / 2 unchanged controls. Inexpressible with level codes alone: `diploma` mixes HE and TAFE 112161G (which already has HE-semester dates despite explicit TAFE exclusion); actual Associate Degrees 089400D/089401C are catalogued `advanced_diploma`; `non_aqf_award` joins dissimilar qualifying/exchange/EAP calendars. #2464 still not LIVE. BLOCKER owner COORD-S1: name the existing registration/course exception key after #2464 LIVE or retain held outcomes; do not activate a broad list. Record and Sheet updated.

RESTART LINE: 21 Dec 2026, 22:06:33 AEDT · Avondale and Charles Darwin FC-46 intake level-code scopes both closed with blockers, gain 0, no configuration or catalogue writes. #2464 not LIVE. Resume the general S3-FieldConfig board from current READER-STATUS/FIELD-COVERAGE; do not reopen either university until COORD supplies an expressible course/registration exception route after #2464 LIVE.

STARTED 21 Dec 2026, 22:23:51 AEDT · restart · rerun live audits; resume the general board after Avondale and Charles Darwin closures; take the current highest executable university under the mandates


CLAIM 21 Dec 2026, 22:27:06 AEDT · Swinburne University of Technology · highest executable unreserved READER-STATUS row after Avondale and Charles Darwin closures; fees v24 and intakes v24 are both on the older reader build; 408 active courses; work one university to closure under §4.

STARTED 21 Dec 2026, 22:46:34 AEDT · restart · fresh READER-STATUS/FIELD-COVERAGE; resume general AU53 board after Avondale and Charles Darwin level-code closures


PROGRESS 21 Dec 2026, 22:46:05 AEDT · Swinburne University of Technology · governed stored-evidence link admission request f83e844c / unit 78bf2dde settled done: 408 examined, 48 first fills, 3 replacements, 176 unchanged, 51 receipts #441781–#441831; held 172 NO_BOUND_PAGE, 5 URL_NOT_THE_READ_EVIDENCE, 4 IDENTITY_NOT_CRICOS_OR_EXACT_TITLE. FIELD-PICTURE links 185/48/0/0/175/0 → 233/0/0/0/175/0; FIELD-COVERAGE link gap 223 → 175. No capture or Firecrawl credit.

PROGRESS 21 Dec 2026, 22:46:05 AEDT · Swinburne configuration · actual v28 mapping object job 296d2544 completed 16/16 on current build c769bd8e2940, failed 0, estimated USD0.008. All 8 fee and 8 intake case verdicts matched. One admitted-subset qualification returned passed=true but saved fees only; intake_compared=0, admitted_rows=0, mapping_only_rows=7, no intakes row_rule. No activation; active v24 preserved.

ENGINE 21 Dec 2026, 22:46:05 AEDT · copied to LANES-TO-S2-BUILD · Swinburne intake qualification omitted the target module despite 8/8 registered intake cases matching. Owner COORD/S2-Build: carry the module/cases into the saved qualification; do not repeat qualification or activate missing target row_rule.

ENGINE 21 Dec 2026, 22:46:05 AEDT · copied to LANES-TO-S2-BUILD · Swinburne stored-only request ccd464fd / run 0a716464 previewed 544 items, then read/admit/validate/publish all returned NO_FIELD_MODULE_RAN because active v24 fees/intakes are NOT_BOUND_TO_BUILD ac3969b4bb6c. It remains admitting at stage_seq10 after next_at. Settle the original idempotently; no duplicate request.

SHEET 21 Dec 2026, 22:46:05 AEDT · Field Configuration AU53 row 9 updated and read back: link gap 175; main lane claimed/engine blocked; +48 confirmed gains; receipt range, configuration job, request and next owners recorded. Swinburne course/entry tabs retained because they are exact per-course evidence registers; no schema-breaking summary rows appended.

CONSUMERS 21 Dec 2026, 22:46:05 AEDT · all 51 link-receipt courses are unpublished. Canonical rows and evidence read back; Website v3 and Zoho v3 return NOT_FOUND for sampled receipts by publication contract. Publication is a separate blocker and no consumer visibility is claimed.

RESTART LINE: 21 Dec 2026, 22:46:05 AEDT · Swinburne remains claimed. Links gained 48 courses (185→233/408; 3 additional replacements; 51 receipts); fees/intakes remain active v24 old build. v28 job 296d2544 passed all registered cases but qualification omitted intakes; request ccd464fd / run 0a716464 remains admitting with NO_FIELD_MODULE_RAN. Poll that original request only; do not replay or activate. Continue Swinburne after COORD/S2-Build fixes the qualification target-module/current-build route and publication owner exposes the 51 admitted link courses.


CLAIM 21 Dec 2026, 22:49:10 AEDT · Flinders University · all main FieldConfig fields · handed-on by FC-47 §3; live baseline fees/intakes current v30, gaps links 208, fees 183, intakes 329, deadline 482, description 263, delivery 85, campus 1


RESOLVED 21 Dec 2026, 22:50:00 AEDT · Swinburne Admit now lifecycle only · request ccd464fd / run 0a716464 reached done/closed at 22:46 without replay or manual state change. Actual jobs/container items/minutes/credits/admissions/receipts all zero; window 5ab87262 closed. The current-build module blocker remains: fees/intakes v24 were NOT_BOUND_TO_BUILD and every field stage returned NO_FIELD_MODULE_RAN. Corrected university record, LANES line and Sheet row 9; do not replay.

RESTART LINE: 21 Dec 2026, 22:50:00 AEDT · Swinburne remains claimed. Links gained 48 courses (185→233/408; 3 replacements; 51 receipts); request ccd464fd is settled zero and must not be replayed. Active fees/intakes remain v24 old build. v28 job 296d2544 passed all registered cases but qualification omitted intakes. Continue only after COORD/S2-Build fixes the qualification target-module/current-build activation route; publication owner must publish eligible receipt courses before Website/Zoho visibility.


PROGRESS 21 Dec 2026, 22:52:32 AEDT · Flinders University · mandatory READER-STATUS/FIELD-COVERAGE/FIELD-PICTURE and Sheet read back. v30 fees/intakes current on c769bd8e2940, job 33c79365 passed both modules. Coverage unchanged: 483 active; links 208, fees 183, intakes 329, deadline 482, description 263, delivery 85, campus 1. No configuration or catalogue write.
BLOCKER · Flinders University · links · 208 · source/identity/route · 90 preflight exclusions, 67 bound-empty, 51 linked-unbound; preview says FIELD_NOT_ON_CONTAINER_ROUTE · existing link/source route · resolve exact own-page bindings, no unsafe release.
BLOCKER · Flinders University · fees · 183 · source · protected 119370H, 134 bound-empty, 48 linked-unbound · FieldConfig · current own-page/registered fee-list proof before any rerun.
BLOCKER · Flinders University · intakes · 329 · source/identity · 50 wrong-identity or month-only, 3 older-only, 225 bound-empty, 51 linked-unbound · FieldConfig · retain holds; prove exact commencement/calendar applicability.
BLOCKER · Flinders University · deadline/description/delivery/campus · 482/263/85/1 · unavailable route/source · deadline held not on container route; other supporting fields absent from preview; campus 114041K also lacks official URL · existing field-route owners / FieldConfig source work.
BLOCKER · Flinders University · on-demand scope · 2 courses · registry eligibility · preview scopes 481 vs 483 active; 121752J and 121753H have open_to_international null · registry sync / COORD-S1 · resolve eligibility, no manual catalogue edit.
RESULT 21 Dec 2026, 22:52:32 AEDT · Flinders remains claimed. Stored-only preview can_run, 421 items / 42.1 estimated container minutes / zero capture or AI, but no rule, mapping, binding or source delta since the settled v30 run; repeat not submitted. Existing 121143A A$46,400 annual and 107181A link correction retained. Sheet Field Configuration row 17 and Flinders 2027 row 725 updated and read back.
RESTART LINE: 21 Dec 2026, 22:52:32 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0 this restart; no production write. Resume with exact source/eligibility work: 121752J and 121753H null international eligibility, campus/link/delivery key 114041K, then links 67 bound-empty + 51 linked-unbound and fees 134 bound-empty + 48 linked-unbound. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held. Do not rerun v30 until a tested configuration/source delta exists; deadline/supporting-field route remains unavailable.


STARTED 21 Dec 2026, 23:24:54 AEDT · restart · Flinders University: rerun live audits; resume exact source/eligibility work from the 22:52 restart line without replaying v30

PROGRESS 21 Dec 2026, 23:40:29 AEDT · Flinders FC-47 exact-source cycle complete. Mandatory audits unchanged: 483 active; gaps links 208, fees 183, intakes 329, deadline 482, description 263, delivery 85, campus 1; links picture 275/90/0/0/67/51, fees 300/1/0/0/134/48, intakes 154/50/3/0/225/51; held link checks 90/90. Current fees/intakes v30 retained; no unchanged replay.
SOURCE 21 Dec 2026, 23:40:29 AEDT · 121752J exact current 2027 page stored/read: Domestic-only. 121753H candidate current page is the old Graduate Certificate in Society and the Individual / CRICOS 0101000 identity; no bind to new CRICOS. 114041K expected 2027 handbook URL returned FIRECRAWL_NOT_ACCEPTED_404 + DIRECT_HTTP_404; no page stored. Page-text job ef2e2e81-f8e0-4b8a-9721-740a9d65993a finished 2/2. 3 Firecrawl credits; all windows closed.
BLOCKER · Flinders University · fees · up to 274 registered schedule rows / 183 live course gaps · engine persistence/year context · active flinders_2027_commencing registration and stored PDF 0ce8313f exist; registration says S1 qualified 274 annual rows, but provider_fee_rows=0 and latest year_context_read requests 1277218/1277591 both have null context, no preview/admission · S1-Build · restore/replay the already-qualified central schedule so rows persist; then S3-FieldConfig reruns coverage and governed admission.
BLOCKER · Flinders University · eligibility/identity · 121752J/121753H · registry/source identity · current exact facts are Domestic-only and old 0101000 identity · registry sync / source identity owner · settle international scope and renamed CRICOS identity; no manual catalogue edit.
BLOCKER · Flinders University · campus/link/delivery · 114041K · source unavailable · current expected 2027 URL 404 · FieldConfig/source owner · identify a current exact first-party page.
RESULT 21 Dec 2026, 23:40:29 AEDT · Flinders remains claimed; gain 0, no production write or admission. Bound fee-gap results group to 103 international-view no_match and 29 not-international-view, so unchanged v30 is not the central-schedule fix. Sheet Field Configuration AU53 I17:J17 and Flinders 2027 A726:L726 updated/read back. University record and lessons updated.
RESTART LINE: 21 Dec 2026, 23:40:29 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0 this restart; no production admission. Resume at the central-fee blocker: confirm S1-Build has restored/replayed flinders_2027_commencing so its previously qualified 274 annual rows persist (currently provider_fee_rows=0; latest two year_context_read attempts null), then rerun fee coverage and Admit now. Source holds remain: 121752J Domestic-only current page, 121753H old 0101000 identity, 114041K current 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30.


STARTED 21 Dec 2026, 23:53:38 AEDT · restart · Flinders University source/eligibility and own-page cohorts from the durable FC-47 restart line


PROGRESS 22 Dec 2026, 00:01:56 AEDT · Flinders FC-47 central-schedule route checked after the live fee cause-change timestamp. Mandatory audits unchanged: 483 active; links 208, fees 183, intakes 329, deadline 482, description 263, delivery 85, campus 1. v30 current; provider_fee_rows still 0; no persisted restoration found.

ENGINE 22 Dec 2026, 00:01:56 AEDT · Flinders University · fees · up to 274 registered schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 / evidence 0ce8313f returned RETAINED_SCHEDULE_SUPERSEDED; latest-copy gap 4945 / evidence b4ad6ab8 returned RETAINED_SCHEDULE_WORKER_LOST after prior retry 1183118 / request 1277218; each function response reported 26 course holds; post-call hold-table counts are 27 for each gap, and neither created a new ETL request · S1-Build via COORD-S1 · make the latest retained work retryable or restore its already-qualified rows, then S3-FieldConfig runs preview/apply and Admit now.

RESULT 22 Dec 2026, 00:01:56 AEDT · Flinders remains claimed; gain 0, no production fee, receipt, publication or consumer change, and no capture/AI/credit. Sheet Field Configuration AU53 I17:J17 and Flinders 2027 A727:L727 updated and read back; values and copied formatting verified. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal fee-schedule work item.

RESTART LINE: 22 Dec 2026, 00:01:56 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. Central schedule is active/qualified but provider_fee_rows=0: older gap 9807 is RETAINED_SCHEDULE_SUPERSEDED and newer gap 4945 is RETAINED_SCHEDULE_WORKER_LOST after its one retry, so no new ETL request can be created through the current route. Resume only when S1-Build/COORD posts restored rows or retryability; then run preview/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30.

Finished: 22 Dec 2026, 00:04:38 AEDT


STARTED 22 Dec 2026, 00:22:11 AEDT · restart · Flinders University: rerun live audits; check S1-Build/COORD for restored central-fee rows or retryability from the 00:01 restart line


CLOSED WITH ENGINE BLOCKER 22 Dec 2026, 00:28:58 AEDT · Flinders University · fees · mandatory live audits unchanged: v30 current; 483 active; fee gaps 183; provider_fee_rows=0. Retained requests 1277591 (gap 9807) and 1277218 (gap 4945, lost_retry_of 1183118) did not advance; no S1/COORD restoration or LIVE route. Per the mandate, terminal superseded/worker-lost lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17 and Flinders 2027 row 728 updated/read back; gain 0, no test job, preview, admission, capture or credits. S1-Build/COORD still owns retryability or restoration of the already-qualified rows.

RESTART LINE: 22 Dec 2026, 00:28:58 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.


STARTED 22 Dec 2026, 00:44:54 AEDT · restart · Flinders University: check COORD/S1-Build restoration of the qualified central-fee schedule; run preview/admission only if rows or retryability changed


PROGRESS 22 Dec 2026, 00:50:20 AEDT · Flinders FC-47 live audits rerun. READER-STATUS remains clean for Flinders; v30 current; 483 active and fee gaps 183. FIELD-PICTURE unchanged. provider_fee_rows remains 0; requests 1277218/1277591 and timestamps unchanged; each hold cohort remains 27.

ENGINE 22 Dec 2026, 00:50:20 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or LIVE route and no persisted provider fee rows · S1-Build via COORD-S1 · restore qualified rows or make the latest retained work retryable; then S3-FieldConfig runs dry-run/apply and Admit now.

RESULT 22 Dec 2026, 00:50:20 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17:J17 and Flinders 2027 A729:L729 updated and read back. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 00:50:20 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.

Finished: 22 Dec 2026, 00:50:20 AEDT


STARTED 22 Dec 2026, 01:25:49 AEDT · restart · Flinders University: check COORD/S1-Build for restored central-fee rows or retryability after the 00:50 restart line


PROGRESS 22 Dec 2026, 01:28:22 AEDT · Flinders FC-47 live audits rerun. READER-STATUS remains clean for Flinders; v30 current; 483 active and fee gaps 183. FIELD-PICTURE unchanged. provider_fee_rows remains 0; retained requests 1277218/1277591 remain at their 17 Dec timestamps with null preview, registration and admission.

ENGINE 22 Dec 2026, 01:28:22 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or LIVE route and no persisted provider fee rows. Release 121 is unrelated RMIT intake-correction work · S1-Build via COORD-S1 · restore qualified rows or make the latest retained work retryable; then S3-FieldConfig runs fee-schedule dry-run/apply and Admit now.

RESULT 22 Dec 2026, 01:28:22 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17:J17 and Flinders 2027 A730:L730 updated and read back. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 01:28:22 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance and remain at their 17 Dec timestamps; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. Release 121 is unrelated. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.


STARTED 22 Dec 2026, 01:51:13 AEDT · restart · Flinders University: check COORD/S1-Build for restored qualified fee-schedule rows or retryability; run preview/admission only on a changed route


PROGRESS 22 Dec 2026, 01:52:42 AEDT · Flinders FC-47 live audits rerun. READER-STATUS remains clean for Flinders; v30 current; 483 active and fee gaps 183. FIELD-PICTURE unchanged. provider_fee_rows remains 0; requests 1277218/1277591 remain at their 17 Dec timestamps; each hold cohort remains 27.

ENGINE 22 Dec 2026, 01:52:42 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or LIVE route and no persisted provider fee rows. Release 121 is unrelated RMIT intake-correction work · S1-Build via COORD-S1 · restore qualified rows or make the latest retained work retryable; then S3-FieldConfig runs fee-schedule dry-run/apply and Admit now.

RESULT 22 Dec 2026, 01:52:42 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17:J17 and Flinders 2027 A731:L731 updated and read back. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 01:52:42 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance and remain at their 17 Dec timestamps; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. Release 121 is unrelated. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.

Finished: 22 Dec 2026, 01:52:42 AEDT


STARTED 22 Dec 2026, 02:27:13 AEDT · restart · Flinders University: recheck qualified fee-schedule persistence and retained-work retryability after the 01:52 restart line


PROGRESS 22 Dec 2026, 02:30:28 AEDT · Flinders FC-47 live audits rerun. READER-STATUS remains clean for Flinders; v30 current; 483 active and fee gaps 183. FIELD-PICTURE unchanged. provider_fee_rows remains 0; requests 1277218/1277591 remain at their 17 Dec timestamps with null preview, registration and admission.

ENGINE 22 Dec 2026, 02:30:28 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or persisted provider fee rows. LIVE #2472–#2474 concern intake correction, golden fee holds and copy binding, not retained Flinders fee-schedule persistence · S1-Build via COORD-S1 · restore qualified rows or make latest retained work retryable; then S3-FieldConfig runs fee-schedule dry-run/apply and Admit now.

RESULT 22 Dec 2026, 02:30:28 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17 and Flinders 2027 A732:L732 updated and read back. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 02:30:28 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance and remain at their 17 Dec timestamps; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. LIVE #2472–#2474 do not restore this route. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.

Finished: 22 Dec 2026, 02:30:28 AEDT


STARTED 22 Dec 2026, 02:52:44 AEDT · restart · Flinders University: check COORD/S1-Build for restored qualified fee-schedule rows or retryability; run preview/admission only on changed live state


PROGRESS 22 Dec 2026, 02:54:16 AEDT · Flinders FC-47 live audits rerun. READER-STATUS remains clean for Flinders; v30 current; 483 active and fee gaps 183. FIELD-PICTURE unchanged. provider_fee_rows remains 0; requests 1277218/1277591 remain at their 17 Dec timestamps; each hold cohort remains 27.

ENGINE 22 Dec 2026, 02:54:16 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or LIVE route and no persisted provider fee rows. Release 122 is UNSW-only · S1-Build via COORD-S1 · restore qualified rows or make the latest retained work retryable; then S3-FieldConfig runs fee-schedule dry-run/apply and Admit now.

RESULT 22 Dec 2026, 02:54:16 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17:J17 and Flinders 2027 A733:L733 updated and read back. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 02:54:16 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance and remain at their 17 Dec timestamps; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. Release 122 is UNSW-only. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.

Finished: 22 Dec 2026, 02:54:16 AEDT


STARTED 22 Dec 2026, 03:23:32 AEDT · restart · Flinders University: recheck fee-schedule persistence and retained-work retryability after the 02:54 restart line


PROGRESS 22 Dec 2026, 03:26:18 AEDT · Flinders FC-47 live audits rerun. READER-STATUS remains clean for Flinders; v30 current; 483 active and fee gaps 183. FIELD-PICTURE unchanged. provider_fee_rows remains 0; requests 1277218/1277591 remain at their 17 Dec timestamps with null preview, registration and admission.

ENGINE 22 Dec 2026, 03:26:18 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or persisted provider fee rows. LIVE #2476–#2478 concern golden-hold safety, English rule snapshots and AER lease recovery; release 122 is UNSW-only. None restores Flinders fee-schedule persistence · S1-Build via COORD-S1 · restore qualified rows or make latest retained work retryable; then S3-FieldConfig runs fee-schedule dry-run/apply and Admit now.

RESULT 22 Dec 2026, 03:26:18 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17 and Flinders 2027 A734:L734 updated and read back. Academic-entry tab unchanged. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 03:26:18 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance and remain at their 17 Dec timestamps; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. LIVE #2476–#2478 and release 122 do not restore this route. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.

Finished: 22 Dec 2026, 03:26:18 AEDT


STARTED 22 Dec 2026, 03:51:36 AEDT · restart · Flinders University: recheck fee-schedule persistence and retained-work retryability after the 03:26 restart line


PROGRESS 22 Dec 2026, 03:56:58 AEDT · Flinders University · mandatory audits and retained fee-schedule state rechecked. READER-STATUS still omits Flinders; FIELD-COVERAGE remains 483 active / 183 fee gaps; FIELD-PICTURE remains fees 300 admitted / 1 current extracted / 134 bound-empty / 48 linked-unbound. provider_fee_rows=0; requests 1277218/1277591 and their 17 Dec timestamps are unchanged; hold cohorts remain 27 each.

ENGINE 22 Dec 2026, 03:56:58 AEDT · Flinders University · fees · up to 274 qualified schedule rows / 183 live gaps · governed retryability/persistence · gap 9807 remains superseded; gap 4945 remains worker-lost after prior retry 1183118; no COORD/S1 restoration or persisted provider fee rows. LIVE #2479 is UNSW selected-copy binding equivalence only and does not restore Flinders · S1-Build via COORD-S1 · restore qualified rows or make latest retained work retryable; then S3-FieldConfig runs fee-schedule dry-run/apply and Admit now.

RESULT 22 Dec 2026, 03:56:58 AEDT · Flinders remains claimed; gain 0 and no production admission, preview, capture, AI or credits. Terminal lineages and unchanged v30 were not replayed. Sheet Field Configuration AU53 I17 and Flinders 2027 A735:L735 updated and read back. Academic-entry tab unchanged. No new lesson beyond the 00:01 retained-lineage lesson.

RESTART LINE: 22 Dec 2026, 03:56:58 AEDT · Flinders University remains the main S3-FieldConfig claim. v30 current; gain 0; no production admission. READER-STATUS, FIELD-COVERAGE-ALL and FIELD-PICTURE are unchanged; fee gaps 183 and provider_fee_rows=0. Retained requests 1277591/1277218 did not advance and remain at their 17 Dec timestamps; gap 9807 remains superseded and gap 4945 remains worker-lost after its one retry. LIVE #2479 is UNSW selected-copy binding only and does not restore this route. Resume only when S1-Build/COORD posts restored rows or retryability; then run fee-schedule dry-run/apply, fee coverage and Admit now. Source holds remain 121752J Domestic-only, 121753H old 0101000 identity and 114041K 2027 URL 404. Keep 90 link exclusions, 119370H and 50 wrong-identity/month-only intakes held; do not replay unchanged v30 or either terminal lineage.

Finished: 22 Dec 2026, 03:56:58 AEDT


STARTED 22 Dec 2026, 04:25:07 AEDT · restart · Flinders University: recheck fee-schedule persistence and retained-work retryability after the 03:56 restart line


PROGRESS 22 Dec 2026, 04:32:06 AEDT · Flinders University · fresh baseline found material official-link movement after the 03:56 checkpoint: coverage gap 208→123 and class-1 presence 275→360 (+85 courses). The durable course_url_fills ledger has 92 writes at 04:19–04:20 AEDT (88 CRICOS-code, 4 exact-title). Safety reconciliation passed for all 92: latest bound evidence parity 92/92, bound URL parity 92/92, Flinders official host 92/92, page-rejection overlap 0, explicitly not-international 0.

ENGINE · Flinders University · official links · 85 net course gain / 92 ledger writes · receipt and consumer traceability · no matching rows in pipeline.bulk_admission_receipts, so the movement is not yet §C closed despite catalogue presence and safety parity · COORD-S1 · identify the writer batch, attach/verify governed receipts and sample Website v3 plus Zoho v3; do not rerun or overwrite the 92 links.

RESULT 22 Dec 2026, 04:32:06 AEDT · Flinders links gained 85 courses: official-link gap 208→123, 360/483 now populated and only 5 remain current-extracted/unadmitted; 67 remain bound-empty and 51 linked-unbound. Intakes reclassified from 50 current + 3 older to 53 current, with no admission/coverage gain. Fee blocker is unchanged: gap 183, provider_fee_rows=0, requests 1277218/1277591 unchanged and terminal. Sheet row Flinders 2027!A736:L736 and Field Configuration AU53!I17 updated and verified. No link replay, fee replay, capture or credits.

RESTART LINE: 22 Dec 2026, 04:32:06 AEDT · Flinders University remains the S3-FieldConfig claim. Fresh READER-STATUS still omits Flinders (fees/intakes v30 current). FIELD-COVERAGE moved official links from gap 208 to 123 and FIELD-PICTURE from 275 admitted/90 class-2 to 360 admitted/5 class-2: +85 courses. pipeline.course_url_fills recorded 92 rows at 04:19–04:20 AEDT (88 CRICOS, 4 exact-title); all 92 equal the latest bound evidence and URL, use a Flinders official host, overlap no page rejection and no explicitly non-international course, but pipeline.bulk_admission_receipts has no receipt for the movement. Fees remain unchanged at gap 183, provider_fee_rows=0; retained requests 1277218/1277591 remain terminal at 17 Dec timestamps. Next: COORD audits the link writer batch, receipts and both consumers; do not replay links or either terminal fee lineage. When fee rows/retryability is restored, run fee-schedule dry-run/apply, coverage and Admit now.
LESSON: Flinders links — reconcile a between-audit bulk movement against course_url_fills and latest-bound parity, but do not call it closed without governed receipts and both-consumer proof; 92 ledger writes yielded 85 net gap closures.
Finished: 22 Dec 2026, 04:32:06 AEDT


STARTED 22 Dec 2026, 04:35:32 AEDT · restart · Flinders University: audit the 92-link writer/receipt lineage, then recheck fee-schedule persistence from the 04:32 checkpoint


## FC-47 · Flinders University · receipt-lineage correction and in-flight unit · 22 Dec 2026 04:43:46 AEDT

PROGRESS · Flinders receipt lineage is resolved. Admit now request `f0ca9fc2-06f8-4171-bede-aafafd51bd85`, unit `ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9`, and read request `00ea553b-397c-4e0f-be74-d8f1c624cc40` produced **85 link fills, 7 replacements, 224 unchanged, 92 governed receipts, 3 chunks and 0 failed chunks**. The receipt range is `pipeline.admin_control_events` **#444811–#444902**. Consumer samples #444811 (037584K), #444812 (105115E) and #444813 (111472M) each match the canonical link, Website v3 and Zoho v3 exactly.

CORRECTION · The previous inference that receipts were absent because `pipeline.bulk_admission_receipts` was empty used the wrong ledger. `security.admit_now_links_v1` records its governed fill and replacement receipts in `pipeline.admin_control_events` as `admit_now_official_link_fill` and `admit_now_official_link_replace`. The 92 writes are therefore traced and consumer-verified.

STATUS · Unit `ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9` remains `running/read`; do not replay it. It is polling on on-demand request `00ea553b-397c-4e0f-be74-d8f1c624cc40` for fees and intakes. The separate central-fee-schedule blocker is unchanged: `provider_fee_rows` for 2027 is zero, retained requests 1277218 and 1277591 remain terminal, and the read preview explicitly holds `fee_schedules` because that route is not available to the container reader.

SHEET · Appended **Flinders 2027 row 737** with request/unit/read lineage, corrected receipt ledger, consumer samples and unchanged fee blocker. Appended the correction to **Field Configuration AU53 row 17**. API read-back confirmed the cell values and existing row format.

RESULT · Link gap remains 123 after the already recorded +85 closure; this cycle adds the missing governed-receipt and consumer proof, not another link gain. Fresh coverage remains 483 active, fee gap 183 and intake gap 329. Fee-schedule persistence/retryability is still the next independent blocker after the running unit settles.

RESTART LINE: 22 Dec 2026, 04:43:46 AEDT · Flinders University remains the S3-FieldConfig claim. Admit now request f0ca9fc2-06f8-4171-bede-aafafd51bd85 / unit ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9 has a verified link result: 85 fills, 7 replacements, 224 unchanged, 92 governed receipts #444811–#444902, 3 chunks, 0 failed; samples #444811–#444813 match canonical, Website v3 and Zoho v3. Unit remains RUNNING/read on on-demand request 00ea553b-397c-4e0f-be74-d8f1c624cc40 for fees/intakes; poll status only and do not replay. Fresh reader/coverage: v30 current; 483 active; link gap 123 (+85 closed), fee gap 183, intake gap 329. Central fee schedule remains separate and blocked: provider_fee_rows=0, retained requests 1277218/1277591 terminal. Next: poll current unit to settlement, rerun FIELD-COVERAGE/FIELD-PICTURE, record any fee/intake movement; then await or act on fee-schedule persistence/retryability without replaying either terminal lineage.

Finished: 22 Dec 2026, 04:43:46 AEDT


STARTED 22 Dec 2026, 04:51:53 AEDT · restart · Flinders University: recheck fee-schedule persistence and retained-work retryability after the 03:56 restart line


PROGRESS 22 Dec 2026, 04:58:16 AEDT · Flinders request f0ca9fc2 / unit ec2bd1e2 is active, not abandoned. Workflow 52f27472 is admitting at stage 6; attempts advanced 8→9 and next checks advanced through 04:59. Reader jobs d9f4d5d6/a5a1230e completed 56/56 with zero failures; MDG cycle 79814c71 passed C23 and is admitted.

RESULT 22 Dec 2026, 04:58:16 AEDT · No new coverage gain this cycle. Intakes settled 10 unchanged rows and no fills/replacements. Fee burst 027aa57c remains draining: 513 cohort = 363 handed over, 144 pending, 6 held, 0 delivered. Existing link gain remains +85 courses with 92 governed receipts and both consumers verified. Central provider_fee_rows remains 0 and requests 1277218/1277591 remain terminal. No duplicate run, replay, capture, AI or credits. Sheet Field Configuration AU53 I17 and Flinders 2027 A738:L738 updated and read back.

RESTART LINE: 22 Dec 2026, 04:58:16 AEDT · Flinders University remains the S3-FieldConfig claim. Existing Admit now request f0ca9fc2-06f8-4171-bede-aafafd51bd85 / unit ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9 is still RUNNING/read; workflow 52f27472-468b-47e0-818c-faa71ba08875 is admitting at stage 6 and its attempts/next checks are advancing, so poll status only and do not replay. Reader jobs completed 56/56 with zero failures; MDG cycle 79814c71 is admitted. Intakes produced 10 unchanged rows and no gap movement. Fee burst 027aa57c is draining with 363 handed over, 144 pending, 6 held and 0 delivered; wait for settlement, then rerun FIELD-COVERAGE/FIELD-PICTURE and record fee/intake movement. Verified link result stays +85 courses, 92 receipts and both consumers. Central fee schedule remains separate: provider_fee_rows=0 and retained requests 1277218/1277591 are terminal; do not replay either lineage.

Finished: 22 Dec 2026, 04:58:16 AEDT


STARTED 22 Dec 2026, 05:00:50 AEDT · restart · Flinders University: poll the active Admit now fee burst and record settlement or continued progress; no replay


PROGRESS 22 Dec 2026, 05:05:07 AEDT · Flinders five-minute poll completed. Request f0ca9fc2 / unit ec2bd1e2 remains RUNNING/read with no error; workflow 52f27472 is admitting at stage 6, attempts advanced 9→12 and next_at advanced to 05:06. Fee burst 027aa57c remains draining: 363 handed over, 144 pending, 6 held, 0 delivered.

RESULT 22 Dec 2026, 05:05:07 AEDT · No new coverage gain. Fresh audits remain links gap 123, fees gap 183 and intakes gap 329. Intakes remain 10 unchanged rows; verified link result remains +85 courses with 92 receipts and both consumers. Central provider_fee_rows remains 0 and retained requests 1277218/1277591 remain terminal. No duplicate run, replay, capture, AI or credits. Sheet Field Configuration AU53 I17 and Flinders 2027 A739:L739 updated and read back. No new lesson.

RESTART LINE: 22 Dec 2026, 05:05:07 AEDT · Flinders University remains the S3-FieldConfig claim. Existing Admit now request f0ca9fc2-06f8-4171-bede-aafafd51bd85 / unit ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9 is still RUNNING/read with no error; workflow 52f27472-468b-47e0-818c-faa71ba08875 remains admitting at stage 6, attempts advanced 9→12 and next_at advanced to 05:06, so poll status only and do not replay. Fee burst 027aa57c remains draining with 363 handed over, 144 pending, 6 held and 0 delivered. Intakes remain 10 unchanged rows with no gap movement. Fresh READER-STATUS/FIELD-COVERAGE/FIELD-PICTURE are unchanged: v30 current; 483 active; links gap 123, fees gap 183, intakes gap 329. Verified link result stays +85 courses, 92 receipts and both consumers. Central fee schedule remains separate: provider_fee_rows=0 and retained requests 1277218/1277591 are terminal. Next: poll the same request to settlement, rerun coverage/picture, and record fee/intake movement; never replay either terminal schedule lineage.

Finished: 22 Dec 2026, 05:05:07 AEDT


STARTED 22 Dec 2026, 05:28:10 AEDT · restart · Flinders University: poll the existing Admit now unit and fee burst to settlement; rerun reader and coverage checks; no replay

## FC-47 · Flinders University · governed Admit now poll · 22 Dec 2026, 05:35:00 AEDT

- Fresh mandated checks: Flinders remains absent from `READER-STATUS.sql` exceptions, so fee and intake pointers remain current on v30. `FIELD-COVERAGE-ALL.sql` is unchanged at 483 active courses; gaps links 123, fees 183, intakes 329, deadlines 482, English 30, academic entry 292, descriptions 263, delivery 85 and campus 1.
- Existing request `f0ca9fc2-06f8-4171-bede-aafafd51bd85` / unit `ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9` remains `running/read`, no error, and its controller continues advancing `next_check_at` from 05:06 to 05:33 AEDT. No new request or replay.
- Fee burst `027aa57c-6e25-4610-9336-525fa9ed4fa1` remains `draining`: cohort 513 = 363 handed over, 144 pending, 6 held, 0 delivered. Central `provider_fee_rows` remains 0.
- Fresh `FIELD-PICTURE.sql` is unchanged: links 360 admitted / 5 current extracted / 67 bound-empty / 51 linked-unbound; fees 300 admitted / 1 current extracted / 134 bound-empty / 48 linked-unbound; intakes 154 admitted / 53 current extracted / 225 bound-empty / 51 linked-unbound.
- Google Sheet updated and read back: `Field Configuration AU53!I17` plus `Flinders 2027!A740:L740`. No new lesson; the 04:58 lesson already covers this advancing-controller/draining-burst condition. Zero captures or credits.

RESULT: Active governed request remains healthy but unsettled; no new canonical admission or gap movement in this poll.
NEXT: Poll request f0ca9fc2-06f8-4171-bede-aafafd51bd85 only; after settlement rerun mandatory coverage and field picture, then verify any receipts and consumer rows.
RESTART LINE: 22 Dec 2026, 05:35:00 AEDT · Flinders University remains the S3-FieldConfig claim. Existing Admit now request f0ca9fc2-06f8-4171-bede-aafafd51bd85 / unit ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9 is still RUNNING/read with no error; next_check_at advanced from 05:06 to 05:33; fee burst 027aa57c-6e25-4610-9336-525fa9ed4fa1 remains draining with 363 handed over, 144 pending, 6 held and 0 delivered; FIELD-COVERAGE and FIELD-PICTURE are unchanged (links 360 admitted, fees 300 admitted, intakes 154 admitted); poll the same request only, no replay.
LESSON: none — existing 04:58 lesson applies.
Finished: 22 Dec 2026, 05:35:00 AEDT


STARTED 22 Dec 2026, 05:46:43 AEDT · restart · Flinders University: poll the active Admit now fee burst to settlement and reconcile any fee/intake movement; no replay


PROGRESS 22 Dec 2026, 05:51:25 AEDT · Flinders fee burst remains active (363 handed over, 144 pending, 6 held, 0 delivered); request/unit still RUNNING/read, no error, attempts 26. Used the wait to classify every one of the five current-extracted/unadmitted link courses.

HELD 22 Dec 2026, 05:51:25 AEDT · Flinders official links · 004716J, 028941B, 048576G, 106667J · correct bound provider course page and stored URL parity, but pending Layer 4 official_course_link items ce5ef040/aec974b4/1c8644b4/c796e141 raised from the central fee-schedule multi-code conflict · normal Layer 4 review · do not bypass or replay.

LIFECYCLE 22 Dec 2026, 05:51:25 AEDT · Flinders 107190M · bound 2026 BISES page explicitly says not admitting new students from 2025 and sends prospects to BEDIE; only official link is inactive/superseded · release 123 course archive/lifecycle closure · do not admit the link.

RESULT 22 Dec 2026, 05:51:25 AEDT · Coverage unchanged, but all five class-2 link gaps now have exact reasons and owners. No write, replay, capture, AI or credits. Sheet Field Configuration AU53 I17 and Flinders 2027 A741:L741 updated and read back. New lesson recorded.

RESTART LINE: 22 Dec 2026, 05:51:25 AEDT · Flinders University remains the S3-FieldConfig claim. Existing Admit now request f0ca9fc2-06f8-4171-bede-aafafd51bd85 / unit ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9 remains RUNNING/read with no error; controller attempts reached 26 and next checks advance, so poll only and do not replay. Fee burst 027aa57c remains draining with 363 handed over, 144 pending, 6 held and 0 delivered; coverage is unchanged at links gap 123, fees gap 183, intakes gap 329. All five class-2 link gaps now have reasons: 004716J, 028941B, 048576G and 106667J await normal Layer 4 review items ce5ef040/aec974b4/1c8644b4/c796e141; 107190M prints not admitting new students from 2025 and belongs to release 123 course archive/lifecycle closure. Verified link gain remains +85 courses with 92 receipts and both consumers. Central fee schedule remains separate: provider_fee_rows=0 and requests 1277218/1277591 terminal. Next: poll this request to settlement, rerun coverage/picture, verify any fee/intake receipts and consumers; no Layer 4 bypass or terminal-lineage replay.

Finished: 22 Dec 2026, 05:51:25 AEDT


STATUS 22 Dec 2026, 05:52:52 AEDT · Final read-back: same unit remains RUNNING/read, no error; controller advanced to attempt 27 and next_check_at 05:53. Fee cohort unchanged at 363 handed over / 144 pending / 6 held / 0 delivered.

RESTART LINE: 22 Dec 2026, 05:52:52 AEDT · Flinders University remains the S3-FieldConfig claim. Existing Admit now request f0ca9fc2-06f8-4171-bede-aafafd51bd85 / unit ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9 remains RUNNING/read with no error; controller attempts reached 27 and next checks advance, so poll only and do not replay. Fee burst 027aa57c remains draining with 363 handed over, 144 pending, 6 held and 0 delivered; coverage is unchanged at links gap 123, fees gap 183, intakes gap 329. All five class-2 link gaps now have reasons: 004716J, 028941B, 048576G and 106667J await normal Layer 4 review items ce5ef040/aec974b4/1c8644b4/c796e141; 107190M prints not admitting new students from 2025 and belongs to release 123 course archive/lifecycle closure. Verified link gain remains +85 courses with 92 receipts and both consumers. Central fee schedule remains separate: provider_fee_rows=0 and requests 1277218/1277591 terminal. Next: poll this request to settlement, rerun coverage/picture, verify any fee/intake receipts and consumers; no Layer 4 bypass or terminal-lineage replay.

Finished: 22 Dec 2026, 05:52:52 AEDT

STARTED 22 Dec 2026, 06:30:29 AEDT · restart · Flinders University: poll the existing Admit now unit and fee burst to settlement; rerun reader and coverage checks; no replay


PROGRESS 22 Dec 2026, 06:39 AEDT · Flinders University · existing Admit now request `f0ca9fc2-06f8-4171-bede-aafafd51bd85` / unit `ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9` settled `done` at 06:22 AEDT: 10/10 chunks, 0 failed chunks, 195 unit receipts. Fee burst `027aa57c-6e25-4610-9336-525fa9ed4fa1` drained at 06:25: 144 delivered, 363 handed over, 6 held. No replay.

RESULT 22 Dec 2026, 06:39 AEDT · Mandatory `READER-STATUS.sql` still returns 35 AU reader exceptions; Flinders is absent/current for fees and intakes. `FIELD-COVERAGE-ALL.sql` and `FIELD-PICTURE.sql` are unchanged for Flinders: 483 active; links 360 admitted / gap 123; fees 300 admitted / gap 183; intakes 154 admitted / gap 329. `provider_fee_rows=0`; the settled unit made no new fee or intake write. Existing official-link result is 85 fills plus 7 replacements (events 444811–444902); all 92 canonical URLs match both Website and Zoho projections (92/92 each).

ACTION · COORD-S1 · Flinders University · release 123 course archive · one course. The LIVE register assigns `course_archive_service_v1` calls to COORD-S1. Course `cccd96d3-3494-4a12-8cb0-a704a86f4de0` / CRICOS `107190M` remains active even though bound evidence `d369be56-80ab-4984-81bc-133313d4163e` is an exact CRICOS read of the 2026 Flinders handbook and states “Not admitting new students from 2025.” It directs prospects to BEDIE and marks the offering teach-out from 2025. Provider archive count is active 483 / archived 0. Please run the release 123 calls exactly, preview first:

```sql
select security.course_archive_service_v1(
  array['cccd96d3-3494-4a12-8cb0-a704a86f4de0'::uuid],
  'Flinders 2026 handbook evidence d369be56-80ab-4984-81bc-133313d4163e: not admitting new students from 2025; prospective route is BEDIE; teach-out from 2025',
  'university_sync',
  true,
  'FC-47-Flinders-107190M'
);
```

If the preview returns this active course and no skip, apply the identical call with `p_preview=false`. Return the archive receipt. S3-FieldConfig will then rerun mandatory coverage/picture and verify Layer 4 closure and consumer state. Do not admit a link or replay the settled unit.

RESTART LINE · 22 Dec 2026, 06:39 AEDT · Flinders University remains claimed. Admit now unit `ec2bd1e2` is DONE and burst `027aa57c` is drained; no new fee/intake values and no replay. Coverage remains 483 active / links gap 123 / fees gap 183 / intakes gap 329. All 92 prior link writes match Website and Zoho. Next: read COORD-S1's archive receipt for 107190M, rerun READER-STATUS/FIELD-COVERAGE/FIELD-PICTURE/archive counts, verify pending Layer 4 closure and consumers, then continue the same university.

Finished: 22 Dec 2026, 06:39:23 AEDT


STARTED 22 Dec 2026, 06:45:05 AEDT · restart · Flinders University: poll the active Admit now fee burst to settlement, reconcile any field movement, and preserve the five classified link reasons; no replay


PROGRESS 22 Dec 2026, 06:52:26 AEDT · Flinders University · The previous cycle had already closed the provider unit and recorded the drained fee burst. This restart did not duplicate it. Mandatory READER-STATUS remains clean for Flinders; coverage and FIELD-PICTURE are unchanged.

ENGINE 22 Dec 2026, 06:52:26 AEDT · Flinders University · deadline · settled unit `ec2bd1e2-abf1-4b7f-84a4-85b7817ad5f9` reports 57 holds, all `PROOF_NOT_FROM_CONTAINER: EQUIVALENCE_NOT_CLEAN`, with zero deadline reads, fills, replacements, unchanged rows or receipts. Current `security.d74_deadline_proofs_pick_v1` across the two completed Flinders reader jobs exposes only one already-filled 28 Sep 2026 row and one 27 Feb 2026 row with `OFFICIAL_COURSE_BINDING_MISSING`; neither is authority for a 2027 deadline. Added one exact Flinders line to the existing AdmitNow-Field-Deadline route. No date invented, no retry and no new engine design requested.

RESULT 22 Dec 2026, 06:52:26 AEDT · Live archive check still shows 107190M active, with Flinders 483 active / 0 archived; COORD's release 123 preview/apply receipt is still pending. Sheet `Field Configuration AU53!I17` and `Flinders 2027!A743:L743` updated and read back. No new lesson: the existing rule that container-equivalence holds are an unavailable-route record, not permission to reuse a nearby date, applies.

RESTART LINE: 22 Dec 2026, 06:52:26 AEDT · Flinders University remains claimed. Unit ec2bd1e2 is DONE and fee burst 027aa57c is drained; do not replay. Coverage remains 483 active / links gap 123 / fees gap 183 / intakes gap 329 / deadline gap 482. Deadline has 57 settled holds, all PROOF_NOT_FROM_CONTAINER: EQUIVALENCE_NOT_CLEAN, zero receipts; the only current D74 picks are 2026 rows and do not establish 2027. 107190M remains active (483 active / 0 archived), awaiting COORD's release 123 archive receipt. Next: read that receipt, rerun mandatory status/coverage/picture/archive counts, then continue Flinders description, delivery mode and campus preparation while fees/deadline routes remain unavailable.

Finished: 22 Dec 2026, 06:52:26 AEDT


STARTED 22 Dec 2026, 07:21 AEDT · restart · Flinders University: check COORD's release 123 archive receipt for 107190M, rerun mandatory reader and coverage checks, then continue remaining fields without replay


PROGRESS 22 Dec 2026, 07:38 AEDT · Flinders University · Mandatory READER-STATUS.sql still returns 35 AU exceptions and does not list Flinders. FIELD-COVERAGE-ALL.sql and FIELD-PICTURE.sql remain unchanged: 483 active; gaps links 123, fees 183, intakes 329, deadline 482, English 30, academic entry 292, description 263, delivery mode 85 and campus 1. No settled unit was replayed.

RESULT 22 Dec 2026, 07:38 AEDT · Description job `79487a46-3845-4f25-9a4e-3ccae221f2da` completed on reader-03: 15/15 stored pages, zero failures, 6 `read`, 8 `read_meta`, 1 `too_short`, estimated US$0.0075. This raises directly readable missing-description pages from 123 to 137; no description admission route is LIVE. Current delivery-mode reader output directly proves 37 of 85 gaps: 24 blended, 11 on-campus and 2 on-campus-and-online; 6 bound pages do not match and 42 courses have no bound page. No delivery-mode admission route is LIVE. Campus-only gap 114041K has no bound page and `course_page_refind_v1` preview returns `no_proven_page`; no campus value was inferred.

ACTION · COORD-S1 · Flinders University · release 123 course archive · 28 identity-passing courses. A whole-provider lifecycle scan found 35 active courses whose newest bound signed page text explicitly says “Not admitting new students”. `security.course_page_check_v1` passes 28: 22 by `identity_proof` and 6 by `printed_own_code`. Codes: 033057K, 043144F, 043145E, 051998D, 058296M, 065056B, 074762A, 088512D, 088943C, 089670D, 089677G, 090294B, 090762A, 098432K, 099436J, 105115E, 105116D, 105118B, 106246H, 107188E, 107190M, 108812M, 110757F, 111463A, 111914A, 111916K, 114453A and 119704B. Hold the other seven: 074761B, 074767G, 088952B, 111907M, 113273B and 121096C are unproven; 111917J is bound to a Graduate Certificate page while the catalogue course is a Masters-level record. Run the exact release 123 preview below; apply the identical call with `p_preview=false` only if all 28 are returned with no skip:

```sql
select security.course_archive_service_v1(
  array[
    '73c79ca4-e5c0-498c-8d37-7939ec9d6522'::uuid,
    '58c425ce-320a-400e-b598-c89293c9e2c3'::uuid,
    '2a1acfb0-2dc5-4258-b119-3faafe6d2dff'::uuid,
    '276fe72c-f725-4da7-bd90-c10ad5d77ace'::uuid,
    'b48c9cab-0674-48c0-846d-d28269f912e9'::uuid,
    '58d42727-db44-49bb-8b33-c12a46106ff1'::uuid,
    'dc3eb5cc-65cc-4599-b1df-c3bfd88a1c0c'::uuid,
    'cb9e0fbd-4ebe-4fa0-b696-196e8cd44054'::uuid,
    '7b99283a-7f1c-471e-a35a-1758b1dcc21d'::uuid,
    '7a552ff5-a66f-4642-88c1-cf2b8e943b9d'::uuid,
    'fb787866-36e3-4956-a94b-2f4fe329d35f'::uuid,
    '8d1eda01-c614-4dae-bf16-f0207c954930'::uuid,
    'd49473fd-5a4d-4693-8db7-8166b9959325'::uuid,
    '281254a6-2f9b-4a81-95d0-6e3f31252d3d'::uuid,
    'c1e83c29-5812-4785-8a6f-c742b7db7d97'::uuid,
    '3ff314d3-e51d-4f83-83ab-04a1461a178d'::uuid,
    'e467b13d-e32c-4043-8ea0-118dae2b603d'::uuid,
    'b255fac8-cddb-4757-b00f-2789ec2b7d0d'::uuid,
    'bb2cb227-0379-4554-8ca6-dc30ebb6d960'::uuid,
    '3e46b7e6-a131-4858-8e2d-53a7a2f9a88d'::uuid,
    'cccd96d3-3494-4a12-8cb0-a704a86f4de0'::uuid,
    '26a8936f-05cd-4f38-8e3b-7104fddcb241'::uuid,
    'a2a67360-f46a-40aa-bddd-462cbaa15fe7'::uuid,
    '07d6c251-c66d-415a-be0f-87c9d9e765c9'::uuid,
    '5990e86d-6584-4323-9728-0622db0b4662'::uuid,
    'fbfae5e5-8709-4100-b81d-cb445e7762fb'::uuid,
    'eb9dbd55-682c-4d15-aeaf-0e475dd666a5'::uuid,
    'a3a642fd-bdf6-48e5-af10-d5109c916929'::uuid
  ],
  'Flinders newest bound signed pages explicitly state not admitting new students; every supplied course passed security.course_page_check_v1 (22 identity_proof, 6 printed_own_code)',
  'university_sync',
  true,
  'FC-47-Flinders-not-admitting-current-pages'
);
```

ENGINE · S3-FieldConfig · Flinders University · description · 137 directly readable missing-course values · reader job 79487a46 added 14 usable current passages to 123 already usable passages; no governed writer/admit route is LIVE. Do not reread or hand-write values · S1-Build AdmitNow-Field-Description · 22 Dec 2026, 07:38 AEDT

ENGINE · S3-FieldConfig · Flinders University · delivery mode · 37 directly proved missing-course values · `security.delivery_mode_read_v1` returns 24 blended, 11 on-campus and 2 on-campus-and-online from newest bound page text; no governed writer/admit route is LIVE. Keep 6 no-match and 42 no-bound-page courses out · S1-Build AdmitNow-Field-DeliveryMode · 22 Dec 2026, 07:38 AEDT

ENGINE · S3-FieldConfig · Flinders University · campus · 1 course (114041K) · no bound page and governed refind preview `no_proven_page`; the current 2027 URL is unavailable. Resolve a proven own page before any value, then use the still-unavailable governed campus writer; do not infer a campus from provider defaults · S1-Build AdmitNow-Field-Campus · 22 Dec 2026, 07:38 AEDT

RESULT 22 Dec 2026, 07:38 AEDT · Google Sheet updated and read back at `Flinders 2027!A744:L744` and `Field Configuration AU53!I17:J17`; row 744 copied the established format. The entry tab is unchanged. No archive, field admission, capture or credit write was made by S3.

RESTART LINE: 22 Dec 2026, 07:38 AEDT · Flinders University remains claimed. Mandatory status/coverage/picture are unchanged at 483 active / links gap 123 / fees gap 183 / intakes gap 329 / deadline gap 482 / description gap 263 / delivery gap 85 / campus gap 1. Description job 79487a46 is DONE: 14 usable and 1 too_short; 137 missing descriptions are directly readable but the description writer is not LIVE. Delivery reader proves 37 values but its writer is not LIVE. Lifecycle scan found 35 active “not admitting” courses: exact COORD release 123 preview/apply posted for the 28 that pass identity; hold 7 identity failures. Campus gap 114041K remains no_proven_page. Next: read COORD's 28-course archive receipt, rerun mandatory checks and consumer/L4 closure, then admit prepared description/delivery values when their governed writers are LIVE; continue source resolution for 114041K.

Finished: 22 Dec 2026, 07:38:00 AEDT


STARTED 22 Dec 2026, 07:45:18 AEDT · restart · Flinders University: verify COORD's 28-course archive receipt and lifecycle/consumer closure; then continue the next executable Flinders field without replay


PROGRESS 22 Dec 2026, 07:52:41 AEDT · Flinders University · Mandatory `READER-STATUS.sql` now returns 34 AU exceptions and still omits Flinders. FIELD-COVERAGE and FIELD-PICTURE remain 483 active with gaps links 123, fees 183, intakes 329, deadline 482, description 263, delivery 85 and campus 1. The exact 28-course release 123 archive cohort remains active; archive counts are still 483 active / 0 archived. No settled unit was replayed.

RESULT 22 Dec 2026, 07:52:41 AEDT · Campus/source work for 114041K completed through the governed capture route. Current international City Campus page evidence `6f9ba06a-d88d-4311-b910-b0d2af7fb03c` / SHA `65e8c08d…` was captured and signed on page-text job `208ea8ff-f869-4d50-bf88-30152ecfc2fa` (1/1 done). It lists “Graduate Certificate in Visual Effects (Lighting & Environments)” under Flinders City Campus and links `/study/courses/postgraduate-visual-effects-lighting-environments`. Capturing that dedicated URL redirects to `/study/courses/postgraduate-virtual-production`, evidence `1e13edcc-9ba2-4b00-9f10-4ca0be253b9c` / SHA `ce20a5d4…`, whose current page prints different CRICOS codes 109406F, 109405G, 109404H and 109403J. `course_page_check_v1` refuses the central listing by `name` and the final target by `shared_page`; the existing source-proof request remains `locked/held`. No page was bound and no campus, link or lifecycle value was inferred. Two Firecrawl credits were used; both windows closed, plan balance 45,446→45,444; no AI.

ACTION · COORD-S1 / registry-lifecycle · Flinders 114041K / course `493d6919-1c19-45bf-bd71-e07d4efdc30e`: current official discovery page names the course at City Campus, but its dedicated URL now redirects to the unrelated Virtual Production family. Decide replacement/archive applicability or supply an exact current own course page. Keep campus empty, preserve the locked source-proof hold and do not bind the central listing. The separate exact 28-course archive preview/apply request remains pending.

RESULT 22 Dec 2026, 07:52:41 AEDT · Sheet read-back verified at `Flinders 2027!A745:L745` and `Field Configuration AU53!I17:J17`; established formatting is preserved. The entry tab is unchanged. New redirect-source lesson recorded.

RESTART LINE: 22 Dec 2026, 07:52:41 AEDT · Flinders University remains claimed. Mandatory status/coverage/picture are unchanged at 483 active / links gap 123 / fees 183 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. Description 137 and delivery 37 remain prepared but their governed writers are not LIVE. COORD's exact 28-course archive action remains unapplied. For campus-only gap 114041K, current central evidence 6f9ba06a names the course at City Campus but its dedicated URL redirects to unrelated Virtual Production evidence 1e13edcc; guards refuse name/shared_page and the existing source-proof request is locked/held. Do not bind or infer campus. Next: read the 28-course archive receipt and registry decision for 114041K, rerun mandatory coverage/archive/L4/consumer checks, then run prepared description/delivery values when their governed writers are LIVE.

Finished: 22 Dec 2026, 07:52:41 AEDT


STARTED 22 Dec 2026, 08:22:10 AEDT · restart · Flinders University: check COORD's 28-course archive and 114041K registry decisions, rerun mandatory status and coverage, then continue prepared description/delivery admission without replay


PROGRESS 22 Dec 2026, 08:26:55 AEDT · Flinders University · Fresh mandatory `READER-STATUS.sql` still omits Flinders; `FIELD-COVERAGE-ALL.sql` and Flinders `FIELD-PICTURE.sql` are unchanged at 483 active / links gap 123 / fees 183 / intakes 329 / deadline 482 / English 30 / academic entry 292 / description 263 / delivery 85 / campus 1. All 28 identity-passing lifecycle candidates remain active; `security.course_archive_counts_v1` reports 483 active / 0 archived and no candidate has an archive receipt.

RESULT 22 Dec 2026, 08:26:55 AEDT · The LIVE register through #2489 contains no governed Flinders description, delivery-mode or campus writer and no release-123 archive receipt. The prepared cohorts remain 137 directly readable descriptions and 37 directly proved delivery modes. Course 114041K remains active/unpublished with no URL; its latest source-proof request is `locked/held` with `fetch_failed`, so central discovery evidence `6f9ba06a` and unrelated redirect evidence `1e13edcc` remain discovery-only. No run, replay, capture, AI, credit, archive or catalogue write was made.

RESULT 22 Dec 2026, 08:26:55 AEDT · Sheet read-back verified at `Flinders 2027!A746:L746` and `Field Configuration AU53!I17:J17`; row values and copied formatting are present. `Flinders entry 2027` was read and remains unchanged. No new lesson was added; the 07:52 redirect-source lesson already covers this unchanged condition.

RESTART LINE: 22 Dec 2026, 08:26:55 AEDT · Flinders University remains claimed. Mandatory status/coverage/picture are unchanged at 483 active / links gap 123 / fees 183 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. Description 137 and delivery 37 remain prepared but their governed writers are not LIVE. COORD's exact 28-course archive action remains unapplied (483 active / 0 archived; no receipts). For campus-only gap 114041K, central evidence 6f9ba06a names the course at City Campus but its dedicated URL redirects to unrelated Virtual Production evidence 1e13edcc; guards refuse name/shared_page and the source-proof request is locked/held. Do not bind or infer campus. Next: read the exact 28-course archive receipts and registry decision for 114041K, rerun mandatory coverage/archive/L4/consumer checks, then run the prepared description/delivery values only when their governed writers are LIVE.

Finished: 22 Dec 2026, 08:26:55 AEDT


STARTED 22 Dec 2026, 08:53:57 AEDT · restart · Flinders University: check COORD's 28-course archive receipts and 114041K registry decision, rerun mandatory status/coverage, then use any newly LIVE governed field route without replay

PROGRESS 22 Dec 2026, 09:04:07 AEDT · Flinders University · Mandatory READER-STATUS still omits Flinders. Before action coverage was 483 active / links 123 / fees 183 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. All 28 lifecycle candidates remain active with no archive receipt. No description, delivery or campus writer is LIVE.

RESULT 22 Dec 2026, 09:04:07 AEDT · Fees +1. Current class-2 candidate 119370H (Master of Media and Communication) carried exact signed 2027 international annual fee evidence: CRICOS 119370H / AUD 41,800. The official-page identity guard passed printed_own_code. Guarded copy bind event 446082 moved the course to current evidence 054cf77e and current reader job 691700b1 on build c769bd8e2940. The scoped governed fee writer returned claimed 1 / admitted 1 / held 0; canonical fee id 004abb1e-d3a3-4bf7-b392-12fec1832967. Fee gap 183→182, admitted fees 300→301 and fee class 2 count 1→0. Website v3 and Zoho v3 both publish AUD 41,800 annual for 2027. No capture, AI or credits.

RESULT 22 Dec 2026, 09:04:07 AEDT · Sheet read-back verified at Flinders 2027!A747:L747 and Field Configuration AU53!I17:J17; entry tab unchanged. Lesson recorded.

RESTART LINE: 22 Dec 2026, 09:04:07 AEDT · Flinders University remains claimed. Mandatory coverage is now 483 active / links gap 123 / fees 182 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. Fee 119370H admitted from current evidence 054cf77e via guarded bind event 446082 and governed job 691700b1; fee id 004abb1e, both consumers showing. COORD's exact 28-course archive action remains unapplied and 114041K remains locked/held; description 137 and delivery 37 remain prepared but their governed writers are not LIVE. Next: read archive receipts and 114041K registry decision, rerun mandatory coverage/archive/L4/consumer checks, then use prepared writers only when LIVE.

Finished: 22 Dec 2026, 09:04:07 AEDT


STARTED 22 Dec 2026, 09:30:04 AEDT · restart · Flinders University: check COORD's 28-course archive receipts and 114041K registry decision, rerun mandatory status/coverage, then use any newly LIVE governed field route without replay
PROGRESS 22 Dec 2026, 09:38:47 AEDT · Flinders University · Fresh READER-STATUS omits Flinders. FIELD-COVERAGE-ALL now reports 483 active / links gap 123 / fees 182 / intakes 329 / deadline 482 / English 30 / academic entry 292 / description 263 / delivery 85 / campus 1. FIELD-PICTURE reports links 360/5/67/51, fees 301/0/134/48 and intakes 154/53/225/51. The exact 28 archive candidates remain active with 0 archive receipts; 114041K remains active/unpublished and source-proof locked/held. LIVE through #2490 has no Flinders description, delivery or campus writer.

ENGINE 22 Dec 2026, 09:38:47 AEDT · Flinders University · intakes · Current signed job 75bf2560-1b39-422a-bea8-a26320af4e02 has 53 class-2 2027 candidates, but both governed writers compare only output.cricos to the target course. Nine otherwise clean multi-code pages (020926K, 038636F, 051989E, 060015G, 103246K, 105119A, 105121G, 106256F, 111472M) include the target in signed cricos_codes, pass course_page_check_v1 identity_proof, and have 0 closure holds, 0 manual locks and 0 rereads due; output.cricos is a sibling/variant. The other 44 remain refused: 20 target-present shared_page, 16 target-absent unproven, 7 target-absent historical identity passes and 1 target-absent shared_page. Existing AdmitNow-Field-Intakes route should accept the target only when the current signed code array contains it and the page guard passes; preserve all shared/unproven refusals. No replay or write.

RESULT 22 Dec 2026, 09:38:47 AEDT · Google Sheet readback verified at Flinders 2027!A748:L748 and Field Configuration AU53!I17:J17; all 12 row formats match row 747. Flinders entry 2027 remains unchanged. Intake gain 0; the precise nine-course engine hand-off and reusable lesson are recorded.

RESTART LINE: 22 Dec 2026, 09:38:47 AEDT · Flinders University remains claimed. Mandatory coverage is 483 active / links gap 123 / fees 182 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. Fee 119370H remains verified at AUD 41,800 annual for 2027 via job 691700b1. Intake class 2 is split: nine exact multi-code identity-parity cases handed to the existing AdmitNow-Field-Intakes route from signed job 75bf2560; 44 remain refused by the current guards. No replay or intake write. COORD's exact 28-course archive action remains unapplied; 114041K remains locked/held; description 137 and delivery 37 remain prepared but their governed writers are not LIVE. Next: read the nine-course identity-parity and exact 28 archive receipts, rerun mandatory coverage/L4/consumer checks, then use prepared writers only when LIVE.

Finished: 22 Dec 2026, 09:38:47 AEDT



STARTED 22 Dec 2026, 09:48:22 AEDT · restart · Flinders University: check the nine-course intake identity-parity hand-off and exact 28-course archive receipts, rerun mandatory status/coverage, then use any newly LIVE governed route without replay

PROGRESS 22 Dec 2026, 09:58:48 AEDT · Flinders University · Mandatory READER-STATUS still omits Flinders. FIELD-COVERAGE-ALL and FIELD-PICTURE remained at 483 active / links 123 / fees 182 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. Archive counts remain 483 active / 0 archived. The nine-course intake parity hand-off has no receipt and no description/delivery/campus writer is LIVE.

RESULT 22 Dec 2026, 09:58:48 AEDT · Link-only Admit now request `df8664fb-6008-4508-81aa-5bc53d0374bd` settled DONE: 483 courses, 3 chunks, 0 failed chunks, 0 filled, 0 replaced, 316 unchanged, 0 receipts. Exact holds: IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 107; NO_BOUND_PAGE 49; LAYER4_PENDING 5; URL_NOT_THE_READ_EVIDENCE 3; LINK_REPLACED_REJECTED_OR_HELD 2; NO_STORED_EVIDENCE 1. Coverage and consumers did not move.

DRAFT 22 Dec 2026, 09:58:48 AEDT · Flinders `all.course_page_preference` · keep existing first pattern `^https://www\\.flinders\\.edu\\.au/study/courses/[a-z0-9-]+/?$`; append second pattern `^https://handbook\.flinders\.edu\.au/courses/{year}/[A-Za-z0-9]+/?$`. This is configuration, not engine work. It makes the exact current handbook page selectable only for the reporting year and only after no unique main-study page wins.

TEST 22 Dec 2026, 09:58:48 AEDT · Stored-page preview matrix through `course_page_refind_v1`: positives 121179M, 121227H and 121359G each have one exact 2027 handbook page and are the three URL/read-evidence holds; positive 119716J keeps its proved 2027 handbook page; positive 121290A keeps the higher-priority main-study page. Negative 119718G remains old-year because 2026 cannot match `{year}`. Conflict 121753H remains no_proven_page/printed-other. Unchanged sibling 119370H keeps its main-study page. Five positive / one negative / one conflict / one unchanged passed. Draft only; S3 did not set or approve the rule. COORD-S1 to qualify and activate independently, then rerun links and verify Website v3 plus Zoho v3.

RESULT 22 Dec 2026, 09:58:48 AEDT · Sheet read-back verified at Flinders 2027!A749:L749 and Field Configuration AU53!I17:J17; all row formats retained. Flinders entry 2027 remains unchanged. Lesson recorded.

RESTART LINE: 22 Dec 2026, 09:58:48 AEDT · Flinders University remains claimed. Mandatory coverage remains 483 active / links gap 123 / fees 182 / intakes 329 / deadline 482 / description 263 / delivery 85 / campus 1. Link-only Admit now request df8664fb settled with 0 filled, 316 unchanged and 167 held. A tested draft adds the current-year handbook pattern ^https://handbook\.flinders\.edu\.au/courses/{year}/[A-Za-z0-9]+/?$ after the existing study-course preference; five positives, one old-year negative, one printed-other conflict and one unchanged sibling passed the stored-page matrix. No rule was activated. Intake parity for nine courses, COORD's exact 28-course archive action and 114041K remain open; description 137 and delivery 37 remain prepared without LIVE writers. Next: read COORD qualification/activation and archive receipts, rerun links and both consumers if activated, otherwise continue the next unaffected Flinders field.

Finished: 22 Dec 2026, 09:58:48 AEDT

STARTED 22 Dec 2026, 10:21:38 AEDT · restart · Flinders University: read COORD qualification/activation and archive receipts from the 09:58 restart, rerun mandatory status/coverage, then continue the next unaffected Flinders field without replay


RULE-SET · Flinders University · all.course_page_preference · ["^https://www\\.flinders\\.edu\\.au/study/courses/[a-z0-9-]+/?$","^https://handbook\\.flinders\\.edu\\.au/courses/{year}/[A-Za-z0-9]+/?$"] · previous ["^https://www\\.flinders\\.edu\\.au/study/courses/[a-z0-9-]+/?$"] · rule 476; five current positives pass, 119718G old-year excluded, 121753H unproven, 119370H unchanged · 22 Dec 2026, 10:36:26 AEDT

ENGINE · S3-FieldConfig · Flinders University · official links · 3 · L5 `security.admit_now_links_v1` refuses current 2027 Handbook pages 121179M, 121227H and 121359G as `IDENTITY_NOT_CRICOS_OR_EXACT_TITLE`: the bound stored copy and evidence URL are exact, `course_page_check_v1` passes and provider rule 476 matches, but the proven identity basis is `adapter_code` while the writer accepts only `cricos_code` or `exact_title`. Preserve all unproven, other-code, shared and Layer 4 refusals. · evidence 4e53400f, d1f2e3f7, 0c141a74; request 4592b799-95eb-44ae-8065-9422fe1f8e14 · Engine-AdmitNowLinkAdapterIdentityParity · 22 Dec 2026, 10:36:26 AEDT

RESULT: Flinders University, official links: activated provider rule 476 (study-course root first, exact {year} Handbook root second); guard matrix passed, but Admit now request 4592b799 settled 0 filled / 0 replaced / 316 unchanged / 0 receipts because the three target Handbook bindings are adapter_code and the link writer refuses that identity. Mandatory coverage is unchanged: 483 active; gaps links 123, fees 182, intakes 329, deadline 482, English 30, academic entry 292, description 263, delivery 85, campus 1. Sheet row 750 and Field Configuration AU53 row 17 updated and read back.
NEXT: Flinders University fees class 4: separate 105 current-copy no_match from 29 not-international-view copy-selection cases; use stored copies first and do not replay terminal fee-schedule requests.
RESTART LINE: Flinders University | fees class 4 | active link rule 476; fees v30 current | link Admit now 4592b799 settled 0 receipts | link adapter-code parity, intake parity, exact 28 archives and no description/delivery writer | work the 29 fee not-international-view copies first, then 105 no_match/source outcomes
LESSON: A page-of-record rule ranks proved pages but does not change the link writer's allowed identity bases; recheck the writer hold immediately after activation.
Finished: 22 Dec 2026, 10:36:26 AEDT

STARTED 22 Dec 2026, 10:46:16 AEDT · restart · Flinders University: rerun mandatory status/coverage after active link rule 476, then work fee class 4 stored copies starting with the 29 not-international-view cases; no terminal replay


PROGRESS 22 Dec 2026, 11:05:49 AEDT · Flinders University · Mandatory READER-STATUS still omits Flinders. Coverage and FIELD-PICTURE remain 483 active / links gap 123 / fees 182 / intakes 329 / deadline 482 / English 30 / academic entry 292 / description 263 / delivery 85 / campus 1. Fee picture remains 301 admitted, 134 bound-empty and 48 linked-unbound. No terminal request was replayed.

DRAFT 22 Dec 2026, 11:05:49 AEDT · Flinders fees v33 · Active v30 misses current pages whose `Annual Indicative Fees` block prints the 2027 CSP amount before the 2027 FFP amount. Draft v33 cumulatively consumes the CSP amount and captures the second FFP amount; mapping check PASS. State is `draft`; no activation or admission.

TEST 22 Dec 2026, 11:05:49 AEDT · Stored-page fields_v1 job `2d202e5d-9f00-4ff9-9cc9-ae5d5b6e3245` completed 8/8, failed 0, build current. Five positives PASS: 121084G A$45,700 annual, 121362A A$23,800 annual, 121504C A$49,000 annual, 002633F A$37,200 annual and 005195K A$46,500 annual. Must-be-empty 109283A remains empty because the page prints CSP only. Conflict target 121753H reads CRICOS 121362A/A$23,800 and `case_evidence_in_scope_v1=false`. Unchanged sibling 119370H remains A$41,800 annual. All seven digest-bound qualification cases return `matched=true`.

HAND-OFF 22 Dec 2026, 11:05:49 AEDT · COORD-S1 independently qualify and activate Flinders fee mapping v33 using job `2d202e5d-9f00-4ff9-9cc9-ae5d5b6e3245`. After activation, send S3-UniAdmit to run Flinders fees and verify receipts, Website v3 and Zoho v3. Do not admit conflict 121753H from the 121362A page. S3-FieldConfig did not approve its own change.

RESULT: Flinders University, fees: tested draft v33 closes the CSP-first/FFP-second reader miss; 7/7 qualification cases matched and the separate identity conflict remained outside scope. Coverage is unchanged because independent qualification/activation and admission remain pending. Sheet updated and read back at `Flinders 2027!A751:L751` and `Field Configuration AU53!J17`; entry tab unchanged.
NEXT: Read COORD-S1 qualification/activation for Flinders v33; if active, run the governed fee admission and verify receipts plus Website/Zoho. Otherwise continue the unaffected 104 current international-view fee no-match/source cohort without rebinding the 29 non-international-view pages.
RESTART LINE: Flinders University | fees class 4 | active v30; tested draft v33 | job 2d202e5d 8/8, seven cases matched, conflict 121753H out of scope | COORD qualification/activation pending; link/intake parity, exact 28 archives, 114041K and no description/delivery writer remain open | read v33 decision, admit/verify if active, otherwise continue current-view fee no-match/source outcomes
LESSON: For CSP-first/FFP-second blocks, consume the CSP amount and keep one shared capture for FFP; state expected period/year and exclude cross-scope evidence before qualification.
Finished: 22 Dec 2026, 11:05:49 AEDT


STARTED 22 Dec 2026, 11:27:28 AEDT · restart · Flinders University: read COORD decision on tested fee draft v33; if still pending, continue the unaffected current-view fee no-match/source cohort without replaying terminal requests


ACTIVATED · Flinders University · fees v34 (was v30) · qualify job 2d202e5d-9f00-4ff9-9cc9-ae5d5b6e3245 · admitted_subset matched 4/4, disagreements 0; 7/7 configured cases matched; empty page 1/1 · copy check 7 same / 1 other declared view / 0 wrong view · 22 Dec 2026, 11:35:00 AEDT

PROGRESS 22 Dec 2026, 11:35:00 AEDT · Flinders fees · Admit now request ad0f7da4-e92b-4f16-9007-bc229ed2f319 started on active v34; whole-university fees only. Retired unused drafts v31-v33 after activation. Poll to settlement; no terminal fee-schedule lineage replay.


STARTED 22 Dec 2026, 11:43:51 AEDT · restart · Flinders University: read COORD decision on active fee v34, rerun mandatory status/coverage and trace the same whole-university fee request to settlement without replay

P0 SAFETY HOLD 22 Dec 2026, 11:50:33 AEDT · Flinders fees v34 / request ad0f7da4-e92b-4f16-9007-bc229ed2f319 · The run produced 391 signed reads and wrote 13 active fee rows at 11:44:01 AEDT (2 first fills, 8 logged slot replacements, 3 basis/new-slot rows). Six writes are not safe to retain: 0100951 replaced A$43,400 with A$31,100 while the same current page prints both 2027 FFP amounts; 019222G 41,000→29,100 with both printed; 073816M 21,700→15,500 with both printed; 111884B 47,600→30,600 with both printed; 119405B 46,300→35,600 while the current fee block prints a second 2027 FFP value as truncated “$46”; 102682J 38,100→3,810 where the current own page literally prints A$3,810, a tenfold source contradiction. Event ids 446269–446276 contain reversible payloads; affected new fee ids are 0a98f697, ca5d4b7e, c9b8a6a5, 31109f21, e0ece416 and ebccc89f (094009B event 446276 is a separate current-year update and is not in this six-row hold). I attempted the governed module rollback, but security.mapping_module_rollback_v1 refused 42501 Platform Admin role required; no cancel function exists for the running request. COORD-S1: immediately rollback fees v34 to v30 and reverse only these six ambiguous/anomalous writes through their reversible events; leave the other rows for evidence reconciliation. S3 will draft a stricter single-FFP-only successor and will not activate or rerun it. Coverage 182→180 is provisional, not a verified gain.


PROGRESS 22 Dec 2026, 11:54:27 AEDT · S3-FIELDCONFIG-2 · Adelaide University · existing request `34b29641-2164-41e2-9056-734ec64e4782` resumed; no duplicate request created.
- Governed read/admit: run `30e2c899-b95b-47a6-8a1a-88747f99f073`, cycle `b782b51a-d9ac-4bca-bfd1-9297cb2b436a`; two `fields_v1` jobs `080e868c-699b-4ad8-aa9c-f1b56844f4df` and `d7ddc6ab-aadd-4e3e-be8f-a8e09dcb3908` completed 14/14 OK, 0 failed/missing/refused/unfenced/unaccounted. Logical reads 14: 12 fresh + 2 reused; reader cost estimate US$0.006; capture/Firecrawl/AI credits 0. C23 passed: 2/2 complete jobs, 70/70 source outcomes, 4/4 revisions acknowledged, readback 4/4 showing.
- First fills: four 2027 annual international fees, all exact own-code identity and signed international view. 115678J A$48,600 receipt `fees:10f2c249-6d3a-47c4-a8c8-2f7b642799d8`, evidence `ab8b45a2`; 115684M A$54,300 receipt `fees:630a006a-b1bf-4502-9797-b403037a25d7`, evidence `08a7b382`; 115731J A$54,300 receipt `fees:ca7aa0d4-ebb9-4642-baf2-352ef41267bd`, evidence `269bb5fd`; 115755A A$43,400 receipt `fees:5d23067a-c443-42b7-84a1-2e78a4746408`, evidence `bf8c7df0`. Each signed reader output has `identity_basis=cricos_code`, matching own code, `international_view=true`, year 2027 and annual basis. Canonical rows are active; Website v3 and Zoho v3 both show the matching 2027 annual amount and official-link/intake parity for all four.
- Physical picture: 499 active international courses; official links 246; 2027 fees 202→206; any/dates 2027 intakes 220. Golden specimens held/clear 0/5→0/5. Exact completion picture: academic entry 226 filled / 4 settled / 339 open; campus 499 filled; deadlines 0 / 253 settled / 246 open; delivery 256 / 243 no outcome; descriptions 180 / 319 open; duration 499; English 475 / 1 settled / 22 open / 1 no outcome; fees 206 / 22 settled / 282 open; dated intakes 220 / 14 settled / 259 open / 6 no outcome; links 246 / 234 open / 19 no outcome.
- Current settlement state: request remains running/admitting because fee burst `3a2d41d2-dabc-4c07-9ab1-ec0b2a56cbaa` is draining (0 delivered / 44 handed over / 0 held / 26 pending at 11:54:27 AEDT). Cycle is admitted, not ended. Intake was correctly held `NOT_BOUND_TO_BUILD: v19 e4963441dda6`; this request began before the concurrent v25 activation. Current module pointers are now fees v25 and intakes v25, but this open request is pinned to the older fee/intake decision and is not replayed.
- Source/link reconciliation: governed refind returned 8 identity conflicts and 192 `no_proven_page`; no eligible apply. Current exact-bound missing-fee scan produced no further safe fee candidate. No Western Sydney action or replay.
- NEXT: status-only until request `34b29641` settles; verify its final §4b/C23 report and both consumers. Start no further Adelaide request while it is open. After settlement, re-read Live/mailbox and preview active v25 only if no other request exists and the latest governed direction permits it; keep all identity/source conflicts and the pre-v25 intake hold.

ACTIVATED · Flinders University · fees v34 (was v30) · qualify job `2d202e5d-9f00-4ff9-9cc9-ae5d5b6e3245` · admitted_subset 4/4, fee disagreements 0; 7/7 configured cases matched; empty page 1/1 · copy check 7 same / 1 other declared view / 0 wrong view · 22 Dec 2026, 11:35:00 AEDT

ACTIVATED · Flinders University · intakes v34 (was v30) · unchanged cumulative module passed the same qualification · 22 Dec 2026, 11:35 AEDT

P0 BLOCKER 22 Dec 2026, 11:54 AEDT · Flinders fees · Admit now `ad0f7da4-e92b-4f16-9007-bc229ed2f319` settled after reading 391/391 stored pages on build `c769bd8e2940`, 0 failed: 5 filled / 8 replaced / 64 unchanged / 13 receipts. Coverage moved only +2 courses (fee gap 182→180): 121289E A$54,900 annual and 121504C A$49,000 annual. Receipt audit proved v34's FFP-second assumption was not audience-safe: events #446269–#446276 replaced eight existing 2027 international schedule values with domestic FFP amounts (0100951 43,400→31,100; 019222G 41,000→29,100; 073816M 21,700→15,500; 094009B 21,700→15,500; 102682J 38,100→3,810; 107693K 23,200→19,250; 111884B 47,600→30,600; 119405B 46,300→35,600). Website v3 and Zoho v3 expose the replacements. The receipts carry exact reversible prior row ids, but no governed reversal function is exposed for `fee_slot_replace`; `d74_receipt_withdraw_v1` accepts only `pilot_write_v1` insert receipts and cannot reverse these. Owner: S2-Build for the governed reverse route; Platform Admin to execute the eight receipt reversals and republish. Do not change statuses by hand and do not replay Admit now.

RESTORED 22 Dec 2026, 11:52:33 AEDT · Flinders University · fees v30 and intakes v30 reactivated through `mapping_module_activate_service_v1`; unsafe v34 retired. READER-STATUS again omits Flinders (both modules current). This prevents further v34 admissions; it does not reverse the eight durable replacements.

BLOCKER 22 Dec 2026, 11:54 AEDT · Flinders Admit now workflow `af9a767e-c6ee-4fac-b61c-1228b7ce6118` · first failed transition: admit-stage controller parked `STAGE_ERROR: deadlock detected` after the MDG cycle had committed and published its rows. The outer Admit now request nevertheless settled DONE at 11:52 AEDT. Owner: S2-Build; acceptance: a post-commit deadlock is retried/reconciled without parking the read run or obscuring its committed receipts.

RESULT: Flinders University, fees: v34 qualified/activated, whole-university Admit now read 391/391 and settled 13 receipts; net coverage +2 courses (gap 182→180), but receipt audit found eight domestic-FFP replacements. Safety restore completed: fees/intakes v30 active, v34 retired. Sheet row FC-50 and Field Configuration AU53 row 17 updated. Exact reversal route and deadlock blocker handed to COORD-S1/S2-Build.
NEXT: Flinders University fees: reverse events #446269–#446276 through a governed route, restore their receipt-listed prior 2027 international schedule rows, republish/verify Website v3 and Zoho v3, then build an audience-safe rule and test the full extracted cohort before another admission.
RESTART LINE: Flinders University | fees | v34 retired; v30 restored | qualify job 2d202e5d-9f00-4ff9-9cc9-ae5d5b6e3245; Admit now ad0f7da4-e92b-4f16-9007-bc229ed2f319 settled 13 receipts / net +2 | waiting on governed reversal of fee_slot_replace events 446269–446276 and an audience-safe reader | verify eight restored prior rows plus Website/Zoho; then test the full extracted cohort before any fee admission
LESSON: A passed sample does not prove audience when the page prints CSP and FFP together; compare the complete extracted cohort with any active international values before activation, and distinguish admission receipts from net course coverage.
Finished: 22 Dec 2026, 11:54:54 AEDT



PROGRESS 22 Dec 2026, 11:57 AEDT · Flinders University · FC-50 fee safety closure
- Request `ad0f7da4-e92b-4f16-9007-bc229ed2f319` settled: 391 reads, 5 fills, 8 replacements, 64 unchanged, 13 receipts, zero failed chunks. Coverage 182→180 is provisional only.
- Full receipt audit supersedes the 11:50 provisional six-row line: hold and reverse all eight `fee_slot_replace` events 446269–446276. Both Website v3 and Zoho v3 still project the replacement rows, including 0100951 A$31,100 and 102682J A$3,810.
- Fees and intakes are restored to v30; v34 is retired. No replay.
- Configuration-only successor v35 remains draft. Current-build job `72855e3d-1dec-4fb2-a0bc-bd9b1b78ebaf` completed 14/14 with zero failures: five positives and 119370H unchanged read; CSP-only, five dual-current-year-FFP pages and 102682J remained empty. Conflict 5c34c2e2 remains outside target scope. v35 does not independently clear 107693K or 094009B.
- Sheet updated/read back at `Flinders 2027!A752:L752` and `Field Configuration AU53!J17`; entry tab unchanged. No capture, AI or credits.

RESULT: Flinders v34 is retired and both modules are back on v30. The unsafe production reader is stopped, but the eight durable fee replacements remain visible and therefore no fee gain is accepted. Draft v35 is tested 14/14 and inactive.
NEXT: COORD/Platform Admin use the governed reversal route for events 446269–446276, republish and verify Website v3 plus Zoho v3. Then independently qualify v35 against the full extracted and replacement cohort; do not admit or rerun it before that closure.
RESTART LINE: Flinders University | fees P0 safety hold | active v30; v34 retired; v35 draft | request ad0f7da4 settled 391 reads / 5 fills / 8 replacements / 13 receipts; events 446269–446276 require governed reversal; Website/Zoho still project replacements | v35 job 72855e3d 14/14, 0 failed, no activation | poll reversal and consumer republication, then read independent qualification; continue unaffected link/intake/lifecycle/campus reasons only
LESSON: A positive extraction matrix is insufficient for a replacing fee rule; qualify duplicate current-year values, magnitude anomalies and every replacement candidate, and never count a gap reduction before receipt and consumer reconciliation.
Finished: 22 Dec 2026, 11:58:16 AEDT

STARTED 22 Dec 2026, 12:25 AEDT · restart · Flinders University: check for a governed reversal of fee_slot_replace events 446269–446276, verify restored 2027 international fees and Website/Zoho, then rebuild an audience-safe fee reader


PROGRESS 22 Dec 2026, 12:31 AEDT · Flinders University · FC-51 governed reversal check
- Fresh mandatory `READER-STATUS.sql`: 33 AU53 exceptions; Flinders absent, confirming fees and intakes remain current on safe v30. Fresh `FIELD-COVERAGE-ALL.sql`: 483 active international courses; link gap 123, fee gap 180, intake gap 329, deadline gap 482, English gap 30, academic-entry gap 292, description gap 263, duration gap 0, campus gap 1 and delivery gap 85.
- No reversal has occurred. Events 446269–446276 remain the latest receipt state; no later event refers to any of those receipt ids. All eight replacement fee rows remain active and their exact prior 2027 international rows remain superseded.
- Fresh consumer readback: Website v3 and Zoho v3 both still show 0100951 A$31,100; 019222G A$29,100; 073816M A$15,500; 094009B A$15,500; 102682J A$3,810; 107693K A$19,250; 111884B A$30,600; 119405B A$35,600.
- Fresh route inspection found no fee-slot reversal function. `security.d74_receipt_withdraw_v1` still only accepts D74 `pilot_write_v1` insert receipts, while `security.fee_slot_supersede_v1` emits `fee_slot_replace` receipts. The exact blocker is now posted once to `coord-s1/mailbox/LANES-TO-S2-BUILD.md`.
- No replay, activation, admission, capture, status edit or data mutation. v35 remains draft; the 180 fee-gap figure remains provisional and no fee gain is accepted.

RESULT: Flinders remains protected by active v30 readers, but events 446269–446276 have not been reversed: eight wrong fee rows are still canonical-active and visible on Website and Zoho. Mandatory coverage is unchanged and the direct engine blocker is filed.
NEXT: COORD/S1-Build expose and qualify a governed, transactionally fenced reversal for fee_slot_replace receipts; Platform Admin reverse events 446269–446276 and republish; S3 then verify the eight prior rows plus both consumers before independently qualifying v35. Continue unaffected link/intake/lifecycle/campus reasons without replay.
RESTART LINE: Flinders University | fees P0 safety hold | active v30; v34 retired; v35 draft | events 446269–446276 still unreversed; eight replacement rows active / prior rows superseded; Website/Zoho both still expose replacements | direct ENGINE line filed for a governed fee_slot_replace reverse-and-republish route | poll route/reversal, verify eight restored prior rows and both consumers, then independently qualify v35; continue unaffected link/intake/lifecycle/campus reasons only
LESSON: No new lesson; the 11:54 and 11:57 fee-replacement lessons remain controlling—receipt metadata marked reversible is not a usable recovery path until an exposed governed reversal operation is proved.
Finished: 22 Dec 2026, 12:31:39 AEDT

SHEET READBACK 22 Dec 2026, 12:34 AEDT · Flinders 2027 A754:L754 = FC-51 exact 12/12 values; Field Configuration AU53 I17:J17 includes the 12:31 reversal state and next action. Copied native row format from row 753; Flinders 2027 grid extended to row 754. Entry tab unchanged. No unrelated sheet cells changed.


STARTED 22 Dec 2026, 12:36:42 AEDT · restart · Adelaide University: resume existing request 34b29641 to settlement; verify current v25 pointers, §4b/C23 and both consumers without duplicate request or Western Sydney replay


PROGRESS 22 Dec 2026, 12:40:27 AEDT · S3-FIELDCONFIG-2 · Adelaide University · prior request settled and current v25 request preserved without duplication.
- Mandatory restart checks: latest `LANES-TO-S2-BUILD.md` § Live has no new Adelaide/Western Sydney instruction; newest item is the Flinders fee-slot reversal route at 12:31 AEDT. `read.skip_filled=off`. Active cumulative mapping is v25. Golden checks remain 0 held / 5 clear. Western Sydney remained COORD-owned and untouched.
- Request `34b29641-2164-41e2-9056-734ec64e4782` is CLOSED/settled at 12:32:11 AEDT; run `30e2c899-b95b-47a6-8a1a-88747f99f073` DONE. Cycle `b782b51a-d9ac-4bca-bfd1-9297cb2b436a` ended 12:20:00 AEDT. C23 remains PASS: 2/2 complete jobs, 14/14 results OK, zero failed/missing/refused/unfenced/unaccounted, 70/70 source outcomes, 4/4 revisions acknowledged, readback 4/4 showing.
- Fee burst `3a2d41d2-dabc-4c07-9ab1-ec0b2a56cbaa` drained to steady: 18 delivered / 52 handed over / 0 held / 0 pending; end reason `drained`; 12 arrived after watermark; settled-clean 5 ready / 0 unchanged.
- §4b and consumers reverified for all four first fills: 115678J A$48,600, 115684M A$54,300, 115731J A$54,300, 115755A A$43,400. Website v3 and Zoho v3 each show year 2027, annual basis, matching amount, matching official URL and matching intake cardinality. Receipts remain `fees:10f2c249`, `fees:630a006a`, `fees:ca7aa0d4`, `fees:5d23067a`. No replacement or failure.
- Physical live picture remains 499 active international courses, 246 official URLs, 206 courses with active international 2027 fees and 220 with active dated 2027 intakes. No new catalogue gain in this restart; the four-course gain was already recorded at 11:54 and is now fully settled.
- A separate existing UniAdmit request `baf82669-7775-4f2e-96f6-51e8c02ccd81` already owns Adelaide links+fees+intakes under active v25. At 12:40:27 AEDT it is running/queued with unit `74db95fb-177b-4ca9-8a82-eb153804989d`: 0 courses, 0 chunks, 0 reads, 0 receipts, 0 failed chunks, no error, not joined and not started. This lane created no request, job, capture, binding, configuration or admission.
- NEXT: keep Adelaide claimed; status-only on `baf82669` and verify its receipts, C23, quotes and Website/Zoho when it starts and settles. Do not replay the settled request or start another Adelaide run. Close Adelaide or advance to Monash only after the active v25 request has settled and every remaining group still satisfies the recorded completion/blocker ledger.


STARTED 22 Dec 2026, 12:50:30 AEDT · restart · Flinders University: poll the governed fee_slot_replace reversal route and verify events 446269–446276, canonical prior fees and both consumers; do not replay or activate v35


PROGRESS 22 Dec 2026, 12:52 AEDT · Flinders University · FC-52 governed reversal poll
- Fresh mandatory reports: `READER-STATUS.sql` returns 33 AU53 exceptions and omits Flinders; `FIELD-COVERAGE-ALL.sql` remains 483 active with gaps links 123, fees 180, intakes 329, deadline 482, English 30, academic entry 292, description 263, duration 0, campus 1 and delivery 85.
- Fees and intakes remain on v30; v34 remains retired; v35 remains draft.
- Events 446269–446276 remain the only matching events. No later event references them, no reversal receipt exists, and every prior 2027 international row remains superseded.
- Fresh consumer verification: Website v3 and Zoho v3 still expose every held replacement value. The function inventory still has no fee-slot reverse/revert route; only `course_fee_year_relabel_reverse_v1`, insert-only `d74_receipt_withdraw_v1` and `fee_slot_supersede_v1` match.
- `LANES-TO-S2-BUILD.md` has the 12:31 ENGINE line but no matching LIVE entry. No replay, activation, admission, capture, status edit or data mutation.
- Sheet readback verified at `Flinders 2027!A755:L755` and `Field Configuration AU53!J17`; entry tab unchanged.

RESULT: Flinders University, fees: unchanged P0 hold. Safe v30 readers remain active, but events 446269–446276 are unreversed and all eight wrong replacements remain canonical-active and published to Website and Zoho. Mandatory coverage remains provisional at fee gap 180; accepted fee gain remains zero.
NEXT: COORD/S1-Build expose and qualify the governed fee_slot_replace reverse-and-republish route; Platform Admin reverses events 446269–446276; S3 verifies eight restored prior rows and both consumers before any independent v35 qualification. Continue only unaffected recorded link/intake/lifecycle/campus work without replay.
RESTART LINE: Flinders University | fees P0 safety hold | v30 active; v34 retired; v35 draft | 33 READER-STATUS exceptions, Flinders absent; coverage unchanged at fee gap 180 provisional | events 446269–446276 still unreversed; Website/Zoho still expose all eight replacements; ENGINE line pending, no LIVE route | poll route/reversal, verify restored rows and both consumers, then independently qualify v35; no replay
LESSON: none; the 11:54 and 11:57 fee-replacement lessons remain controlling.
Finished: 22 Dec 2026, 12:53:27 AEDT

STARTED 22 Dec 2026, 13:28:11 AEDT · restart · Flinders University: poll the direct build mailbox and live database for a governed reversal of fee_slot_replace events 446269–446276; if live, reverse and verify; otherwise continue unaffected link/intake/lifecycle/campus closure

PROGRESS 22 Dec 2026, 13:32:26 AEDT · Flinders University · Fresh READER-STATUS.sql returns 33 AU53 exceptions and still omits Flinders. Fresh FIELD-COVERAGE-ALL.sql is unchanged at 483 active courses with gaps: links 123, fees 180 provisional, intakes 329, deadlines 482, English 30, academic entry 292, descriptions 263, campus 1 and delivery 85. Active modules remain v30; v34 is retired and v35 is draft.

RESULT 22 Dec 2026, 13:32:26 AEDT · COORD release 135 is accepted and S1-Build ACK/QUEUE at 12:45, but the 13:16 build checkpoint reports no LIVE item. Live pg_proc still exposes only security.d74_receipt_withdraw_v1 in the receipt-withdraw/reversal family. Events 446269–446276 have no later reversal event: all eight replacement rows remain active, the eight receipt-listed prior rows remain superseded, and Website v3 plus Zoho v3 still publish every held replacement amount. No governed call was guessed or attempted.

RESULT 22 Dec 2026, 13:32:26 AEDT · Unaffected closure was checked without replay. All 28 separately handed-off lifecycle candidates remain active. No description, delivery-mode, campus, official-link adapter-identity or intake multi-code parity writer route is LIVE. No activation, admission, capture, archive, catalogue mutation or credit spend was made.

RESULT 22 Dec 2026, 13:32:26 AEDT · Google Sheet updated and read back at Flinders 2027!A756:L756 and Field Configuration AU53!I17:J17. Entry tab was read and remains unchanged. No new lesson was added; the 11:54 and 11:57 audience/reversible-receipt lessons remain controlling.

RESULT: Flinders remains on a P0 safety hold; release 135 is accepted and queued, but no governed fee_slot_replace reversal is LIVE and the eight held values remain published.
NEXT: Poll release 135; when LIVE, reverse events 446269–446276, verify the receipt-listed prior rows are active and both consumers are restored, then independently qualify v35 against the full extracted and replacement cohort. Continue unaffected fields only through a LIVE governed route.
RESTART LINE: Flinders University | fees P0 safety hold | v30 active; v34 retired; v35 draft | 33 READER-STATUS exceptions, Flinders absent; coverage unchanged at fee gap 180 provisional | release 135 accepted/queued; events 446269–446276 still unreversed; Website/Zoho still expose all eight replacements; no LIVE reverse route | poll release 135, reverse and verify restored rows/consumers, then independently qualify v35; no replay
LESSON: none; the 11:54 and 11:57 fee-replacement lessons remain controlling.
Finished: 22 Dec 2026, 13:32:26 AEDT


STARTED 22 Dec 2026, 13:42:05 AEDT · restart · Adelaide University: status-only on existing v25 UniAdmit request baf82669; verify any completed reads, receipts, C23 and both consumers without duplicate request or Western Sydney replay


STARTED 22 Dec 2026, 13:46:33 AEDT · restart · Flinders University: poll release 135 and live database for the governed fee_slot_replace reversal; if live, reverse events 446269–446276 and verify eight restored prior rows plus Website/Zoho before any v35 action


## S3-FIELDCONFIG-2 · Adelaide University CLOSED; Monash University CLAIM · 22 Dec 2026, 13:46:00 AEDT

CLOSED · Adelaide University · provider `de2201a1-69ee-40ff-b6aa-0e54e535e6c0` · all fields · existing UniAdmit request `baf82669-7775-4f2e-96f6-51e8c02ccd81` settled DONE at 13:09 AEDT with 499 courses, 7/7 chunks, zero failed chunks, zero errors, zero receipts and zero pages read. Links: 67 unchanged; 432 held (NO_BOUND_PAGE 209, LAYER4_PENDING 12, URL_NOT_THE_READ_EVIDENCE 170, LINK_REPLACED_REJECTED_OR_HELD 3, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 38). Fees: 55 unchanged. Intakes: 29 unchanged; 243 NO_INTAKE_ROW. No duplicate request remains open. Active v25, no FC2-owned unused draft; 499 active international, 246 links, 206 fee-2027 courses, 220 intake-2027 courses, 220 dated intake-2027 courses; golden 0 held / 5 clear. Cumulative FC2 gain remains four fee first-fills; this status pass added zero. Remaining groups retain their exact source/identity/layer4/no-row blocker from the university ledger.

CLAIM · Monash University · provider `543b87b8-f0dd-4bc7-80d6-76252cfaabec` · all fields · exact current identity verified. Initial live picture: 528 active international, 399 course URLs, 342 fee-2027 courses, 312 intake-2027 courses, 312 dated intake-2027 courses; golden 4 held / 1 clear; active mapping v32, drafts v31/v30/v28/v27; no open or recent Admit now request in the last three days. Proceed by §0 and §1g with existing evidence, no Western Sydney replay and no duplicate run.


## S3-FIELDCONFIG-2 · Monash University PROGRESS · 22 Dec 2026, 13:47:41 AEDT

PROGRESS · Monash University · governed stored-only preview confirmed no open run, 528 current courses, 413 with official link, 1,038 stored fetch plans, 1 failed / 6 planned / 22 fetched, 1,026 fee+intake container items, 102.6 estimated container minutes, zero pages to capture, zero Firecrawl credits and zero AI calls/cost. Links, deadlines and fee schedules remain explicitly outside this container route. Started request `f250d4e7-bd2b-4978-a11e-d5290e94bb87` through `ondemand-v1-fieldconfig2` for read → admit → validate → publish → report. Immediate status is running, unsettled, no child run allocated yet. Do not create a duplicate; next restart resumes status and receipts.


## S3-FIELDCONFIG-2 · Monash University PROGRESS · 22 Dec 2026, 13:48:34 AEDT

Request `f250d4e7-bd2b-4978-a11e-d5290e94bb87` allocated run `3999580a-24a7-4abf-b44f-4601a777d2d1`. Read step is done and the run is admitting. Fee job `291a117b-7568-48ba-952a-76ac8c6426e1` processed 22/22 items with 22 OK, zero missing, failed or refused; no receipt or admission has settled yet. Intake job has not started. Golden remains 4 held / 1 clear. Request remains running and unsettled; resume this exact request next restart, no duplicate.


PROGRESS 22 Dec 2026, 13:48 AEDT · Flinders University · FC-54 release-135 queue poll
- Fresh mandatory reports: READER-STATUS returns 33 AU53 exceptions and omits Flinders; FIELD-COVERAGE-ALL is unchanged at 483 active, with gaps links 123, fees 180 provisional, intakes 329, deadline 482, English 30, academic entry 292, description 263, duration 0, campus 1 and delivery 85.
- S1-Build's 13:45 checkpoint keeps release 135 accepted and queued after release 134 and before release 136; #2444 remains in flight. No release-135 LIVE line exists.
- Fresh pg_proc still has no receipt-keyed fee-slot reversal. Events 446269–446276 have no later reversal receipt; Website v3 and Zoho v3 still expose all eight held replacement values.
- Mapping v30 remains active, v34 retired and v35 draft. No replay, activation, admission, capture, archive, status edit or catalogue mutation was made.
- Sheet readback verified at `Flinders 2027!A757:L757` and `Field Configuration AU53!J17`; the entry tab remains unchanged. Browser visual verification was unavailable because the cloud session was signed out; connector values and formatting-preserving row copy were verified.

RESULT: Flinders University, fees: release 135 is accepted and queued but not LIVE. Events 446269–446276 remain unreversed; all eight wrong replacements remain published. Coverage is unchanged and accepted gain is zero.
NEXT: Poll release 135; when LIVE, reverse events 446269–446276, verify eight restored prior rows and both consumers, then independently qualify v35 on the full cohort. No replay before the live route.
RESTART LINE: Flinders University | fees P0 safety hold | v30 active; v34 retired; v35 draft | mandatory reports unchanged, fee gap 180 provisional | release 135 accepted/queued after 134 before 136; #2444 in flight; events 446269–446276 unreversed; Website/Zoho still wrong; no LIVE route | poll 135, reverse/verify eight prior rows and both consumers, then independently qualify v35; no replay
LESSON: none; the 11:54 and 11:57 fee-replacement lessons remain controlling.
Finished: 22 Dec 2026, 13:50:18 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 22 Dec 2026, 14:28:29 AEDT · restart · Flinders University: poll release 135 and live database for the governed fee_slot_replace reversal of events 446269–446276; if LIVE, reverse and verify eight prior rows plus Website/Zoho; otherwise continue only newly executable unaffected closure without replay


PROGRESS 22 Dec 2026, 14:36 AEDT · Flinders University · FC-55 release-135 build-start poll
- Fresh mandatory reports are unchanged: READER-STATUS returns 33 AU53 exceptions and omits Flinders; FIELD-COVERAGE-ALL reports 483 active courses with gaps links 123, fees 180 provisional, intakes 329, deadline 482, English 30, academic entry 292, description 263, duration 0, campus 1 and delivery 85.
- S1-Build completed #2444 at 13:50 and started a new work run at 14:18 with releases 134, 135 and 136 plus main-green first. At 14:36 release 135 had no LIVE line, and live pg_proc exposed only `security.d74_receipt_withdraw_v1`; no receipt-keyed `fee_slot_replace` reversal route exists.
- Events 446269–446276 remain unreversed; the eight replacement rows remain active and Website v3 plus Zoho v3 still project the held amounts. Accepted fee gain is zero.
- Mapping state remains v30 active, v34 retired and v35 draft. No replay, activation, admission, capture, archive, status edit or catalogue mutation was made.
- Sheet update and readback completed: `Flinders 2027!A758:L758` records FC-55 and `Field Configuration AU53!J17` carries the same next action; entry tab unchanged.
RESULT: Flinders University fees remain on P0 safety hold. Release 135 has entered S1-Build's active work run but is not LIVE; eight wrong replacements remain published and accepted gain is zero.
NEXT: Poll release 135; when LIVE, reverse events 446269–446276 through the governed route, verify all eight prior rows and Website/Zoho, then independently qualify v35. No replay before the route.
RESTART LINE: Flinders University | fees P0 safety hold | v30 active; v34 retired; v35 draft | mandatory reports unchanged, fee gap 180 provisional | release 135 active in S1-Build work run from 14:18 but not LIVE; events 446269–446276 unreversed; Website/Zoho still wrong | poll 135, reverse/verify eight prior rows and both consumers, then independently qualify v35; no replay
LESSON: none; the 11:54 and 11:57 fee-replacement lessons remain controlling.
Finished: 22 Dec 2026, 14:36:03 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 10:29:31 AEDT · restart · Flinders University: reconcile release 135 receipts, current coverage and fee configuration against the AU53 hold.


PROGRESS 26 Dec 2026, 10:33:01 AEDT · Flinders University · FC-56 release 135 readback
- 8/8 restored international amounts independently verified in canonical, Website v3 and Zoho v3, with matching receipt lineage 447036–447042 and 447047. COORD loop 6 closure #5093 stands.
- Mandatory reports: 29 AU53 reader exceptions, Flinders absent; 477 active, gaps links 114, fees 176, intakes 298, deadline 476, English 30, academic entry 289, description 262, duration 0, campus 1, delivery 85. Sheet FC-56 verified at A759:L759 and J17 on Field Configuration AU53.
- Only class-2 fee gap is 121362A. Draft job 72855e3d proof 110996 used faeccb66. Own bound 85a7505e returns no_match under v30. Release 234 applies; preserve v35 as a regression case and take the fee through the governed proof path when eligible.

RESULT: Flinders fees — eight release-135 corrections verified in canonical, Website v3 and Zoho v3. 121362A traced to draft job 72855e3d. New Admit now gain 0.
NEXT: Flinders, resolve 121362A current-copy audience proof and v35 disposition. UTS is next in FC-47 after lane closure.
RESTART LINE: Flinders University | fees/links closure reconciliation | fees v30, intakes v39 current; v35 regression draft | 72855e3d; release 135 reversals 447036–447042 and 447047 verified | release 234 hold and current-copy audience proof for 121362A | reconcile v35 disposition and 121362A under current gates before claiming UTS
LESSON: Verify the current fee by course, year, audience and amount alongside reversal receipts and both consumer payloads. After later governed fee work, seven of eight correct active Flinders rows use different IDs from the original receipt’s prior row. Do not reverse an already settled receipt to recreate an old row ID.
Finished: 26 Dec 2026, 10:33:01 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 10:46:40 AEDT · restart · Flinders University: check release 234 and current-copy audience proof for 121362A, reconcile v35 disposition and refresh the AU53 reports.


PROGRESS 26 Dec 2026, 10:54:13 AEDT · Flinders University · FC-57
- Live Flinders International panel for 121362A shows annual indicative 2027 A$23,800 FFP, Domestic A$4,940 CSP. Official schedule 36ecb7e1 omits the exact course (signed PDF and page text); retained controls 107693K and 094009B agree with schedule and current rows.
- Evidence-only toggle capture aabcc1ac, crawl 3635cac8, used one credit (42,507 remaining). Signed page text ba5fad7b flattens both panels. Exact v30 fields test 93cad7d5 gives no_match; v35 remains regression evidence only.
- Both AU53 reports ran: 29 reader exceptions and unchanged Flinders coverage (477 active; fees 176 gaps). Sheet row 760 and summary J17 verified. Release 234 remains in force at last check. No admission or new activation.
BLOCKER · Flinders University · fees · 121362A · signed audience proof missing · aabcc1ac / ba5fad7b / 93cad7d5: toggle capture signed text retains both panels; current v30 gives no_match · S3-FieldConfig · resume with an audience-isolated signed source or a configuration that passes the amount-to-audience controls
HANDED-ON 26 Dec 2026, 10:54:13 AEDT · Flinders University · next: resume exact 121362A proof, v35 disposition and lane closure before claiming UTS.

RESULT: Flinders fees. Verified A$23,800 in the live international panel for 121362A. Evidence-only toggle capture and v30 test found no signed fee proof. Gain 0.
NEXT: Flinders, resolve signed selected-panel proof and v35 disposition. UTS follows closure.
RESTART LINE: Flinders University | fees 121362A | active fees v30/intakes v39; v35 regression only | toggle copy aabcc1ac, page-text ba5fad7b and v30 fields 93cad7d5 | release 234 and signed amount-to-audience proof | resolve the selected-panel proof and retire unusable v35 through the governed route after the hold, then close lane and claim UTS
LESSON: A live student-view toggle can prove which amount the university displays while a stored scrape still flattens both audiences. Require signed row-local audience proof before admission.
Finished: 26 Dec 2026, 10:55:03 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 11:22:13 AEDT · restart · Flinders 121362A: trace signed audience proof and the current hold; verify fee and coverage state.


PROGRESS 26 Dec 2026, 11:27:43 AEDT · Flinders University · FC-58. Both mandatory reports ran: 29 AU53 exceptions, Flinders omitted; 477 active and 176 fee gaps. Compared 426 signed bound copies: 65 paired-fee layouts, 11 gaps, 10 other-code conflicts, one own-code case. 121362A's aabcc1ac / ba5fad7b strips the selected-panel association; active v30 fields 93cad7d5 gives no_match. ENGINE line posted; register row 761 and AU53 J17 verified. Release 234 applies.
HANDED-ON 26 Dec 2026, 11:27:43 AEDT · Flinders University · next: signed selected-panel fee proof for 121362A and governed v35 disposition after the hold before UTS.

RESULT: Flinders fees | 426 signed bound pages checked | 11 gaps match the paired-fee layout, only 121362A prints its own CRICOS | capture-to-reader proof gap sent to Build | 0 new admissions.
NEXT: Flinders 121362A: use a governed signed selected-panel fee proof when available. Dispose of draft v35 after release 234 and close the lane before UTS.
RESTART LINE: Flinders University | fees 121362A | fees v30, intakes v39; v35 regression draft | aabcc1ac, signed ba5fad7b, fields 93cad7d5 | release 234 and selected-panel proof | keep 10 other-code controls excluded, resolve exact audience proof and v35 disposition, then claim UTS
LESSON: Measure a fee-layout cohort only after comparing each bound copy’s printed CRICOS to its course. Ten of eleven apparent Flinders fee opportunities belong to a different course.
Finished: 26 Dec 2026, 11:27:43 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 11:48:18 AEDT · restart · Flinders 121362A: check release 234 and look for a first-party signed fee source before the lane closure.


PROGRESS 26 Dec 2026, 11:52:08 AEDT · Flinders University · FC-59
- 105501F (`659dbdc5`, 104 weeks) has no canonical URL. Its bound [2027 Handbook page](https://handbook.flinders.edu.au/courses/2027/MCEXP) prints its own singleton CRICOS on `bc71135a` (page text `93caa69c`, fields `775cacd7`, international_view=true, official_link=null). Put this copy before the curator on pending item `d635cefc`; the similar [study page](https://www.flinders.edu.au/study/courses/master-clinical-exercise-physiology) prints `121503D` on live page and signed `bf650078` (job `b0dea0fc`). The catalogue shows 121503D separately active at 78 weeks. This is a same-title identity conflict and not grounds to change CRICOS lifecycle.
- 048576G and 106667J are the other two class-2 links; both have exact-title/no-code evidence and pending Layer 4 items `1c8644b4` and `c796e141`. All three items still cite multi-course schedule `b4ad6ab8`, so their proposed links require the course-specific evidence comparison. Newer same-URL copies `e3f4cfaf` and `a1016e62` confirm titles only.
- 121362A: capture `3635cac8` returned HTTP 200 and stored `aabcc1ac`. Firecrawl call `01a2af9e-e6a3-76ba-b368-80e5a079eca8` records the exact toggle click and 600 ms wait, so the requested steps reached the capture service. The stored signed text still combines both panels and no signed audience signal exists on the artifact. Do not rerun the same capture or reuse the v35 positional match. The FC-58 ENGINE line already owns the capture-to-reader issue.
- Both AU53 reports and Flinders FIELD-PICTURE ran. READER-STATUS has 29 exceptions and omits Flinders. Flinders 477 active; gaps links 114, fees 176, intakes 298, deadlines 476, English 30, academic entry 289, descriptions 262, duration 0, campus 1, delivery 85. Link classes 2/4/5: 3/62/49. Run 8 remains in progress and release 234 holds live writes. No activation, admission, or new capture. Native Sheet `Flinders 2027!A762:L762` and `Field Configuration AU53!J17` read back; academic-entry register reviewed.
HANDED-ON 26 Dec 2026, 11:52:08 AEDT · Flinders University · next: preserve exact Layer 4 link evidence; resume signed fee proof and governed v35 disposition, then close the lane before UTS.

RESULT: Flinders links and fees. All three class-2 links have pending Layer 4 items. 105501F has signed Handbook evidence and a distinct same-title study-page conflict. 121362A capture action verified in the request log. Admit now gain 0.
NEXT: Flinders. Keep 105501F on the exact 2027 Handbook evidence for Layer 4 and 121362A held for signed fee audience proof. Check release 234 before v35 retirement. UTS follows lane closure.
RESTART LINE: Flinders University | links and fees | v30 fees, v39 intakes; v35 regression draft | 105501F bc71135a / 93caa69c and 121362A aabcc1ac / ba5fad7b / 93cad7d5 | Layer 4 d635cefc, 1c8644b4, c796e141; fee audience proof; release 234 | check curator dispositions and the existing fee ENGINE line, govern v35 retirement when permitted, then close the lane and claim UTS
LESSON: Check the code and duration before accepting a marketing page as a link for a same-title 2027 Handbook registration. HTTP 200 and a logged click also cannot prove the audience of a stored fee row.
Finished: 26 Dec 2026, 11:52:54 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 12:29:53 AEDT · restart · Flinders: reconcile the fee proof route, curator dispositions and release 234 before lane closure.


PROGRESS 26 Dec 2026, 12:35:48 AEDT · Flinders · FC-60. Run 8 hold ended 12:01. Verified v35 retired event 456656. Both reports ran; 29 AU53 exceptions, Flinders omitted, 477 active and 176 fee gaps. Three Layer 4 links still pending. Register A763:L763 and AU53 J17 verified.
HAND-OVER · to COORD-S1 · Flinders · fee parity on cumulative v39 (replaces active fee v30 only after independent qualification). Stored-only job 5b207d81 read 24/24 with zero failures and matched all 22 v29 controls (8 positive, 14 empty); the 121362A and sibling controls gave no_match, and 107693K/094009B are correct on Website and Zoho. v29 owns test cases; v36/v37/v38 owned by COORD-S1. Gain 0.
RULE 0 §4 · to COORD-S1 · Flinders 121362A fees · release 238 §4 tested: active `declared_view_prepare_v1` UNSUPPORTED_DECLARED_VIEW and `declared_view_capture_v1` no_buildable_view. The already tested click prepares the same URL but yields signed mixed-panel bytes (164808 / aabcc1ac / ba5fad7b); v39 5b207d81 no_match. No supported declared step tested preserves amount-to-audience proof; published fee stays unwritten.
HANDED-ON 26 Dec 2026, 12:35:48 AEDT · Flinders University · next: independent v39 fee qualification, curator and audience exceptions, cumulative version closure before UTS.

RESULT: Flinders fees and links | v35 retired, receipt 456656 | v39 matched 22/22 fee controls in 5b207d81 and sent to COORD-S1 | 121362A and three link cases held | 0 admissions.
NEXT: Flinders: independently qualify cumulative v39 fee parity, preserve 121362A until signed audience evidence exists, and resolve version disposition before moving to UTS.
RESTART LINE: Flinders University | fees and links | fees v30, intakes v39, v35 retired | v39 fee parity 5b207d81, retire receipt 456656 | independent review, signed 121362A audience proof, three Layer 4 items, cumulative version closure | retain v29 case set, reconcile versions, then claim UTS
LESSON: A prepared capture address is not a stored view. The capture call resolves the current mapping independently. A click accepted by the capture service still needs signed fee-to-audience proof.
Finished: 26 Dec 2026, 12:35:48 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 12:45:13 AEDT · restart · Flinders: check independent v39 fee qualification, map remaining version owners, and reconcile the three link cases.


PROGRESS 26 Dec 2026, 12:48:00 AEDT · Flinders University · FC-61
- Mandatory reports rerun from main: 29 AU53 reader exceptions, Flinders omitted. Flinders 477 active with gaps: links 114, fees 176, intakes 298, deadlines 476, English 30, academic entry 289, descriptions 262, duration 0, campus 1 and delivery 85.
- Reading the saved v39 qualification shows `row_rule.fees.ok=4`, `min_ok_rows=5`, `passed=false`; its fee-schedule route passed separately and `modules_passed` lists fees and intakes. Current live pointers are fees v30 and intakes v39. Only 2/8 FC-60 positive copies are currently bound to active courses. Historical parity therefore did not prove the current bound fee row gate.
- Supplemental same-copy read: v39 `a69239fa-25a8-490e-9096-a2854c27919c` 10/10 fresh and `a03a4cb5-e4c0-4d50-b21f-0a9a4c975275` 2/2 reused, v30 `8c4c0973-f9ec-4d2b-9231-f9066b631429` 8/8 fresh; zero failed. Across 8 identical currently bound copies, both versions agreed on fee status, amount, year, period and signed fee checks. Five AUD annual 2027 positives matching live amounts: 002655M 52,700 @b30631ec; 0100666 47,600 @656d78d4; 0100837 45,000 @32ca5c0e; 043767G 48,300 @a4824e9e; 054304D 57,200 @b2bc4d17. `0101527`, `002633F`, and `005195K` returned `no_match` in both; existing canonical fees were not touched. v39 also returned `no_match` for exact bound 121362A, sibling 121753H, and the repaired 107693K/094009B controls.
- Independent review needed via the module fee row gate and standard qualification rules. v29 is the retained case holder, v35 is retired, v36/v37/v38 are unused by current module pointers and COORD-owned. No configuration approval, switch-on, capture, or admission this run. All three Layer 4 link items remain pending; FC-59 references stand. Sheet `Flinders 2027!A764:L764` and `Field Configuration AU53!J17` verified by connector with cell formatting. Academic-entry tab reviewed.
HAND-OVER · to COORD-S1 · FC-61 supplements FC-60 with five current-bound positives on one fresh v39 job and the same v30 amounts/proofs. Prior v39 fee row gate failed (4/5) and the old module summary included a separate schedule pass. Please independently judge the fee qualification and retained version disposition against the current gates. No write for 121362A.
HANDED-ON 26 Dec 2026, 12:48:00 AEDT · Flinders University · next: review the current-copy v39 fee evidence and version dispositions before UTS.

RESULT: Flinders fees, 8/8 same-copy parity, five annual positives and three matching no_match results. Supplemental evidence delivered to COORD-S1. Admit now gain 0.
NEXT: Independently review the v39 fee qualification on current copies and resolve mapping disposition. Leave 121362A with its signed-audience gap and links with their pending Layer 4 items. UTS follows closure.
RESTART LINE: Flinders University | fees and links | fees v30, intakes v39; v35 retired | same-copy v39 a69239fa + a03a4cb5, v30 8c4c0973 | five live-bound fee controls ready for independent qualification, 121362A signed audience proof and three Layer 4 links still outstanding | COORD qualifies fees and rules on v29/v36–38 disposition, then cumulative closure before UTS
LESSON: A historical positive or a module summary is insufficient for activation. Check current-copy identity and the module’s row-level gate, then compare the two mappings on the same stored bytes.
Finished: 26 Dec 2026, 12:48:41 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 13:29:11 AEDT · restart · Flinders: check independent v39 fees qualification, exact unresolved cases and cumulative closure before UTS.


PROGRESS 26 Dec 2026, 13:41:36 AEDT · Flinders · FC-62. Both reports ran; 29 exceptions, Flinders absent, 477 active / 114 link / 176 fee / 298 intake gaps. 109283A rebind 456772 and link-only settlement 3d36d7a3 / 15056195 corrected the official link, receipt 456774, both consumers verified. No first fill. 063691B signed teach-out 9d7f2e18 / 01e2a0c0; native register row 765 and AU53 J17 verified.
HAND-OVER · COORD-S1 · v39 exact fee row-rule on a69239fa passed 5/5 with zero contradictions (same v30 on 8c4c0973). Read-only evaluation under the live rule, independent formal qualification and version disposition remain. Current module pointers unchanged.
HANDED-ON 26 Dec 2026, 13:41:36 AEDT · Flinders · next: Academy-specific fee/intake qualification for 109283A on 200bd7fc/acbe8b50; retain 121362A audience and three Layer 4 link holds; cumulative close before UTS.

RESULT: Flinders 109283A official link replaced and verified on Website v3 and Zoho v3 (456774); 0 first fills. v39 fee row gate 5/5, zero contradictions; independent qualification pending.
NEXT: Flinders 109283A: qualify Academy-scoped fee and intake rules on signed evidence. Retain the teach-out and audience/identity holds, then reconcile cumulative qualification and close before UTS.
RESTART LINE: Flinders University | links, fees and intakes | fees v30, intakes v39, v35 retired | 109283A link receipt 456774, Academy 200bd7fc/acbe8b50 and fields f1fe4fd8; v39 fee gate a69239fa | Academy mapping, independent v39 qualification, 121362A audience proof and three Layer 4 links | qualify Academy scope and close lane before UTS
LESSON: A page-level binding pass does not prove an intake belongs to that registration. Compare the reader’s signed course identity, then scope calendar dates to the exact programme.
Finished: 26 Dec 2026, 13:41:36 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 13:51:05 AEDT · restart · Flinders Academy 109283A: test fee and intake scope on signed records, review cumulative version status.


PROGRESS 26 Dec 2026, 13:53:55 AEDT · Flinders · FC-63
- Both mandatory SQL reports ran: 29 AU53 reader exceptions, Flinders absent. Flinders 477 active; gaps 114 links, 176 fees, 298 intakes, 476 deadlines, 30 English, 289 academic entry, 262 description, 0 duration, 1 campus, 85 delivery.
- Saved cumulative **v40 draft** via existing governed save route. Readback shows base fees v30 and intakes v39; only `patterns.fee` changes, with one branch requiring CRICOS 109283A and its Academy key-information block including Annual Fees, reporting year and AUD. Calendar, intake patterns and settings are unchanged. Test `38b48d40-76f2-4e7e-84fd-bb8388e84ee9` completed 9/9 with no failures: own-bound `200bd7fc` signed 2027 annual AUD 37,000 with all required fee checks true (domestic_view and year_disclaimer false); five previously proved positives agreed; 121362A, its sibling conflict and 094009B page control produced no fee. Active 2027 international fee for 109283A remains absent. Independent qualification required before any switch-on or exact admission.
- Academy calendar `acbe8b50`: `calendar_v1` job `7f415b06` returned zero typed rows. Signed PDF table coordinates from `4b805e7a` place 28 June and 18 October in Trimester Start. February is orientation and Trimester 1 teaches from 1 March. Academy course text explicitly allocates February to 12 months and June/October to 8 months; this course's catalogue duration is 52 weeks. Preserve the two scopes until exact course-specific offering and teaching date can be joined. No entry added from this calendar.
- Draft and stored reads only: zero admissions, capture credits or module switch-ons. Native connector verified Flinders 2027 row 766 and Field Configuration AU53 J17. Academic-entry tab reviewed.
HAND-OVER · COORD-S1 · Qualify cumulative v40 for fees using 38b48d40 on exact own-bound 109283A and existing signed controls. Fee-only scope; no intake switch or write from this draft.
HANDED-ON 26 Dec 2026, 13:53:55 AEDT · Flinders · next: independent v40 review; resolve Academy intake scope before closure.

RESULT: Flinders 109283A fee draft v40 saved after a 9/9 read. A$37,000 annual for 2027 is signed. Academy intakes remain held. Admit now gain 0.
NEXT: Independent qualification and scoped fee-only admission if eligible. Resolve exact Academy programme-to-calendar scope before date admission.
RESTART LINE: Flinders University | Academy fees and intakes | fees v30, intakes v39; fee draft v40 | fees 38b48d40, calendar 7f415b06 and PDF 4b805e7a | independent v40 qualification, scoped Academy intake match, 121362A and 3 Layer 4 links | qualify v40 before fee-only admission; no 8-/12-month cross-assignment; close Flinders before UTS
LESSON: An Academy calendar can prove a teaching date without proving it belongs to a particular registration. Keep the 8-month and 12-month offering evidence separate from the annual tuition proof.
Finished: 26 Dec 2026, 13:54:30 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 14:23:00 AEDT · restart · Flinders Academy: check v40 fees qualification and signed calendar scope before any admission.

PROGRESS 26 Dec 2026, 14:29:59 AEDT · FC-64 · Flinders Academy v40 fee job 38b48d40 passed the live fee-row gate 6/6 with zero contradictions. Eight digest-bound formal cases saved and 8/8 matched. Captured the official 2027 guide c265c379 (signed page text a22bac61 and PDF tables f163af1b), one credit and both windows closed. Verified Flinders 2027 row 767 and Field Configuration AU53 J17. Zero admissions.

HAND-OVER 26 Dec 2026, 14:29:59 AEDT · COORD-S1 · Independently qualify draft v40, based on active fee v30 with intake v39. Scope any first fee admission to Flinders 109283A only. Own bound 200bd7fc labels AUD 37,000 as 2027 Annual Fees. Guide c265c379 labels AUD 37,000 Program fees. Core positives and empty controls are in FC-64 and job 38b48d40. Please record the fee-period decision before activation. The same code has February for twelve months and June/October for eight months. Scope teaching-start dates by duration. Treat 121753H as supplemental conflict only. Keep 121362A and three Layer 4 links held.

HANDED-ON 26 Dec 2026, 14:29:59 AEDT · Flinders University · S3-FieldConfig · Academy fees and intakes, FC-64 · Retain claim until independent fee decision and scoped calendar proof. UTS follows closure.

RESULT: Flinders Academy fees | v40 job 38b48d40 passed 6/6 fee-row checks and 8/8 saved cases matched | handed to COORD-S1 for independent qualification | 0 admissions
NEXT: Independently qualify the Flinders v40 fee draft for 109283A and match Academy teaching dates to each duration before closing Flinders.
RESTART LINE: Flinders University | Academy fees and intakes | active fees v30 and intakes v39, fees draft v40 | fee job 38b48d40 and guide c265c379 / a22bac61 / f163af1b | independent qualification, duration-specific intake proof, 121362A and three Layer 4 links | admit exact 109283A fee after activation, verify Academy intake scope, then UTS after Flinders closure
LESSON: One CRICOS can cover distinct study durations. Keep duration and fee-period evidence attached to the exact case.
Finished: 26 Dec 2026, 14:29:59 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 14:47:19 AEDT · restart · Flinders Academy: reconcile COORD-S1 fee decision and investigate duration-specific intake configuration.


PROGRESS 26 Dec 2026, 14:51:19 AEDT · Flinders · FC-65
- COORD-S1 14:47 confirms 109283A fee basis annual as the exact Academy page prints. S1-UniAdmit independently qualified v40 as **v41** on job `38b48d40`, fee row gate 6/6, 0 contradictions, then activated fees (event 473). Fees v41 and intakes v39 active; draft v40 retired.
- **One first fill verified.** 109283A has active AUD 37,000 annual 2027 fee `b35a4ebf-77b2-47a3-8519-7f012a5b4052` at 14:44:00 AEDT, with exact copy `200bd7fc` and writer job `24ba9dc5`. Website v3 and Zoho v3 both return amount 37000, AUD, year 2027, basis annual, provider_current. Outer request `5ba6719a` and fees-only unit `71372386` (109283A only) were still running (unit phase read, zero posted unit receipts) at the last check. Record the verified published value separately from any eventual request counts. Do not replay. No active 2027 starts for 109283A.
- Academy residuals on nine active Academy-linked rows: four have 2027 fees; five gaps are 107695H, 114104M and 114105K (seven-week Pre-Masters, exact own copied pages plus guide label programme fees; AUD 8,800 / 10,500 / 10,500) and 109331J/109332H (shared dual-code Foundation page, eight/twelve months, AUD 32,000 in the guide for each). Do not extend the 109283A annual rule to these five. Compare their programme period and exact intake scope independently. For 109283A, leave February/12 months and June–October/8 months separate. No dates from the Academy guide. 121362A still has no current international fee; three Layer 4 items pending.
- Both mandatory reports ran: 29 AU53 reader exceptions. Flinders omitted, 477 active, links 114, fees **175** (was 176), intakes 298, deadlines 476, English 30, academic entry 289, descriptions 262, duration 0, campus 1 and delivery 85. FC-65 register `Flinders 2027!A768:L768` and `Field Configuration AU53!J17` passed cell readback; academic-entry tab reviewed. No new capture or admissions by this lane.
HANDED-ON 26 Dec 2026, 14:51:19 AEDT · Flinders · next: reconcile exact scoped request receipt, duration-specific intake and residual fee evidence before closure.

RESULT: Flinders Academy 109283A first fee verified in canonical and both consumers. A$37,000 annual, fees v41. One published first fill.
NEXT: Verify the scoped request’s final receipt without replay, then continue duration-specific intake and remaining Academy fee proof.
RESTART LINE: Flinders University | Academy fees and intakes | fees v41, intakes v39; fee draft v40 retired | 109283A fee b35a4ebf, writer 24ba9dc5, scoped request 5ba6719a | settlement receipt, duration-specific calendar join, 121362A and three Layer 4 links | check settled counts without replay; prepare next fee cases and intake scope before closure and UTS
LESSON: Check the active canonical row and both consumers separately from the outer request. A published first fill can be visible while its scoped request is still settling.
Finished: 26 Dec 2026, 14:52:10 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 15:24:33 AEDT · restart · Verify the current FieldConfig claim, coordinator decisions and next eligible proof.

PROGRESS 26 Dec 2026, 15:30:55 AEDT · FC-66 · Flinders 109283A scoped request 5ba6719a settled with one fee receipt b35a4ebf and zero fee holds/failures. This is the previous first fill, checked again on both consumers. Trial 09c0b2c6 restored 6 annual controls and retained 4 empty/conflict cases. The three Pre-Masters amounts fail basis_proved and period_allowed. Hold them for exact period proof. No activation, replay or new admissions. Both reports ran, and sheet row 769 and board J17 were verified.

HANDED-ON 26 Dec 2026, 15:30:55 AEDT · Flinders · S3-FieldConfig · FC-66 · Continue scoped Academy calendar proof: 4 Jan, 17 May, 9 Aug under Pre-Masters Class Commences. Health excludes August. 43 wider extracted intake gaps lack course-specific year proof. Resolve the Academy fee period and retain the 121362A and three Layer 4 holds. UTS after Flinders closure.

RESULT: Flinders | 109283A request 5ba6719a settled with one previously verified first fill | job 09c0b2c6 preserved 6 annual and 4 empty controls, 3 programme fees held | 0 new admissions
NEXT: Flinders Academy intake proof and Pre-Masters fee period, then UTS after Flinders closure.
RESTART LINE: Flinders University | Academy fees and intakes | fees v41 and intakes v39 active, trial unsaved | fee job 09c0b2c6, calendar 7f415b06 and 554dd7a8 | three programme fee proofs, Academy calendar scope, 121362A and three Layer 4 links | qualify exact period and match the calendar by programme and duration before admission and closure
LESSON: Adding a period selector can suppress existing annual values. Test retained annual cases and verify the new period proof independently before saving.
Finished: 26 Dec 2026, 15:32:06 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 15:51:38 AEDT · restart · Flinders: compare scoped Academy dates and fee period proof, and check the latest priorities.


PROGRESS 26 Dec 2026, 15:53:22 AEDT · Flinders · FC-67
- Both mandatory SQL reports rerun: 29 AU53 reader exceptions, Flinders omitted. Flinders 477 active; gaps 114 links, 175 fees, 298 intakes, 476 deadlines, 30 English, 289 academic entry, 262 descriptions, 0 duration, 1 campus and 85 delivery. The settled 109283A fee was counted in FC-66; no additional first fills.
- Read-only `intake_dates_plan_v3` over 109283A, 107695H, 114104M, 114105K, 109331J and 109332H returned two skips, both 109283A E16 (“page not proved to be the course's own”), and no plan rows for the other five. Both skipped active rows (March `84a1ff3f`, February `ad9b0bae`) have null intake year and null start. They still cite `750d7d23`, the old [online course](https://www.flinders.edu.au/online/courses/diploma-information-technology), with no signed exact CRICOS, rather than current [Academy binding](https://www.flinders.edu.au/international/academy/courses/diploma-courses/diploma-information-technology) `200bd7fc`. No calendar ID reached the plan. This is an input-evidence refusal, not a refusal of the Academy calendar document or proof of a 2027 course start. Keep the 12-month and 8-month offerings separate.
- Read live fee rules behind the 09c0b2c6 result: `fees.allowed_periods` has year/annual/semester/session/trimester; nonannual `fees.period_patterns` has no total entry. The total requires both the allowed period and matching printed wording. `fee_schedule_register_v1` also accepts fee_period year/session/semester/trimester only; it cannot register the proposed schedule as total through that endpoint. Preserve 107695H A$8,800 and 114104M/114105K A$10,500 as signed programme-price observations. Any provider-scoped configuration needs the exact 2027 ownership and programme-price wording together, positive tests for the three cases, retained annual controls and Foundation/sibling guards. No provider rule or schedule changed.
- Register row 770 and AU53 J17 verified by connector readback; entry tab reviewed. No new admissions, activations, captures or draft saves.
HANDED-ON 26 Dec 2026, 15:53:22 AEDT · Flinders · exact old-row E16 and programme-period requirements in FC-67; resume exact scope before closure.

RESULT: Flinders Academy. Located the exact evidence behind two E16 skips and identified both live programme-fee period checks. Gain 0.
NEXT: Continue with course-specific intake and scope proof and a governed, tested programme-period configuration.
RESTART LINE: Flinders University | Academy intakes and fees | fees v41, intakes v39 | 109283A old month rows 84a1ff3f/ad9b0bae, E16; Pre-Masters 09c0b2c6 | current-copy intake evidence and programme total proof | validate course-specific duration and teaching start through governed scope, keep unresolved holds, close before UTS
LESSON: A course-page rebind does not change the evidence cited by existing month rows. Check the planner’s input row and source before inferring a calendar mismatch.
Finished: 26 Dec 2026, 15:53:58 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 16:26:06 AEDT · restart · Check the Flinders checkpoint and prove the next eligible Academy field.

HAND-OVER 26 Dec 2026, 16:33:53 AEDT · COORD-S1 · FC-68 Flinders draft v42, based on fee v41 and intake v39. Stored `2166a583` proves 107695H AUD 8,800 total and 114104M AUD 10,500 total for 2027 from their own programme-price text and same-amount year cards. Six annual and five expected-empty controls, intake output unchanged on 13/13; formal case digest matched 11/11. Active database verifier holds both totals as fee_basis_unproved; six annual positives pass. Review provider-only drafts 45/46 independently as a pair, rerun exact database gate before qualification or activation, and admit only these two if eligible. Digest values and scope are in FC-68. Zero admissions or switch-ons.

HANDED-ON 26 Dec 2026, 16:33:53 AEDT · Flinders · FC-68 · Scoped Academy calendar remains open. Keep 121362A and the three Layer 4 links held. Finish Flinders before UTS.

RESULT: Flinders Academy fees | draft v42 and provider drafts 45/46 saved | job 2166a583 proved two programme fees, 11/11 cases matched | live period gate holds two | 0 admissions
NEXT: Independently review the two Flinders fee-period rules and rerun the database gate. Continue scoped Academy intakes before Flinders closes.
RESTART LINE: Flinders University | Academy fees and intakes | fees v41, intakes v39, fee draft v42 and rule drafts 45/46 | 2166a583 and calendar 7f415b06 | independent fee-period review, scoped calendar, 121362A and three Layer 4 links | verify database gate for exactly 107695H/114104M, admit only after qualification, continue calendar proof, then UTS after closure
LESSON: When a fee’s period and year appear in different blocks, sign the exact price wording and verify the same amount on the course’s dated card. Check the database gate separately.
Finished: 26 Dec 2026, 16:34:30 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 16:47:18 AEDT · restart · Flinders: verify independent fee-rule review and prepare scoped Academy calendar evidence within canary limits.

## FC-69 — 26 Dec 2026, 16:49:21 AEDT · Flinders Academy calendar evidence

PROGRESS 26 Dec 2026, 16:49:21 AEDT · Flinders · 0 gains · Coverage unchanged (477 active; 114 links, 175 fees, 298 dated intakes missing). Both mandatory reports rerun. Signed PDF `4b805e7a` isolates the Pre-Masters teaching-date column and finds duplicate programme headings across tables. Eight candidate pairs across 107695H, 114105K and 114104M, with Health August excluded. Existing calendar job `7f415b06` returned zero typed rows. No new reader run or activation during the S1-Build canary hold. v42 and fee rules 45/46 still await independent review as recorded in FC-68. Sheet row 772 and AU53 J17 verified. [Evidence and controls](../../universities/0a42da16-flinders.md#fc-69--26-dec-2026-164921-aedt--academy-pdf-programme-and-commencement-columns)

RESTART LINE: Flinders University | Academy intakes and fees | intake v39, fees v41, draft v42 and rules 45/46 | signed PDF 4b805e7a, zero-row calendar 7f415b06, fee test 2166a583 | S1-Build canary clearance, scoped calendar proof and independent fee review | after clearance test the exact calendar and excluded rows, then verify eligible fees through the database gate; retain 121362A and the three Layer 4 holds; finish Flinders before UTS.

STARTED 26 Dec 2026, 17:29:53 AEDT · restart · Verify the Flinders handover and work the next eligible field.

PROGRESS 26 Dec 2026, 17:34:32 AEDT · FC-70 · Current-build proof on ab625ae58695. v41 fees 9/9 equal, v39 intakes 31/31 equal; both active qualifications still show older build. v42 f94ca375 passed all 11 saved case checks. Two totals still held on the live fee-period rule; drafts 45/46 remain in independent review. Zero admissions.

ENGINE · S3-FieldConfig · Flinders Academy · intakes · 3 exact Pre-Masters courses / 8 candidate course-dates · On current build ab625ae58695, calendar_v1 b3cd183b returns zero typed rows on signed PDF acbe8b50, and pdf_tables 740c8503 finds no table (first row not a header). FC-69 signed coordinates 4b805e7a retain the Class Commences role. Existing level-only scope is non_aqf_award across 12 courses and cannot isolate these 3. Include this case alongside the Monash 094912D signed calendar case (15:46:52) in existing table and course-scoped term binding work. Expected: 107695H and 114105K January/May/August, 114104M January/May only. Refuse Health August, EAP, Foundation/Diploma, orientation and broad level scope. Zero writes · 26 Dec 2026, 17:34:32 AEDT

HANDED-ON 26 Dec 2026, 17:34:32 AEDT · Flinders · Retain the claim through the independent fee review and exact Academy calendar route. FC-70 results and sheet readback recorded.

RESULT: Flinders | new build ab625ae58695 | active replay v41 fees 9/9 and v39 intakes 31/31 match | v42 fee cases 11/11 match, two live period holds | 0 admissions
NEXT: Flinders | independent fee-rule and current-build qualification, then exact Academy calendar proof.
RESTART LINE: Flinders University | Academy intakes and fees | active v39/v41, draft v42 and rules 45/46 | 31c0a591, 595b5c17, f94ca375, calendar b3cd183b and PDF 740c8503 | new-build qualification, fee-rule review, course-scoped calendar route, 121362A, three Layer 4 links | check reviewer and route updates, continue exact proofs before closure and UTS
LESSON: A current-build replay can match every historical test row while the active version still needs current qualification. Record parity and qualification separately.
Finished: 26 Dec 2026, 17:35:17 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 17:45:06 AEDT · restart · Flinders: check canary outcome, exact Academy intake proof and independent fee review.

## FC-71 — 26 Dec 2026, 17:52:51 AEDT · Flinders link evidence and governed binding

HAND-OVER 26 Dec 2026, 17:52:51 AEDT · COORD-S1 / S3-UniAdmit · Flinders 121374H / f0e7c079-b5c8-4dd6-a480-ee1ab5068212 · Same-address stored copy d2b644ef now bound by exact CRICOS, event 457247, after signed ab625ae58695 job 9288daee used required active intake v39 and international_view=true. Current canonical link null, unpublished. Hand to the existing exact-key link admission route and check the receipt, Website v3 and Zoho v3 after settlement. Link only; no fee or intake claims.

HAND-OVER 26 Dec 2026, 17:52:51 AEDT · COORD-S1 · Flinders 106667J · Existing pending official-course-link item c796e141 still cites a multi-course fee schedule. Stored 2027 handbook 0257edbf, current signed page-text aa5534c6, exact singleton 106667J and full expected title. Please carry this evidence into the existing Layer 4 decision. 105501F/121503D identity contrast and 048576G title-only control confirmed. No Layer 4 state changed.

RESULT: Flinders | one signed binding 457247; two exact link dispositions above | link ready class 3 → 4, published coverage 363/477 | 0 admissions, no capture spend | both mandatory reports and sheet row 774/AU53 J17 verified
NEXT: Flinders official link receipt and curator decision; independent current-build fee/intake qualification and rules 45/46.
RESTART LINE: Flinders University | official links then Academy fees and intakes | intake v39, fee v41, draft v42 and provider rules 45/46 | binding 457247 and reader 9288daee; link evidence aa5534c6 | 121374H exact link admission, 106667J curator decision, current-build qualification, fee-rule review and scoped calendar route | verify 121374H receipt and both consumers when writer settles; preserve Layer 4 holds and finish Flinders before UTS
LESSON: For a same-address copy, read the exact active module selected by the declared-view guard. The default fields read may select the latest fee mapping even when the binding requires the intake mapping.

STARTED 26 Dec 2026, 18:26:51 AEDT · restart · Check the current Flinders qualification and eligible evidence routes.

RESULT 26 Dec 2026, 18:30:49 AEDT · FC-72 · Flinders 121374H exact link settled. Request 60dd600b, unit 34ec34d2, receipt 457261 from bound d2b644ef. One first fill and no holds/failures. Catalogue, Website v3 and Zoho v3 return the same URL. Link gaps 114→113. Active fee v41 and intake v39 qualified on ab625ae58695 (17:47, jobs 595b5c17 and 31c0a591). Both reports ran and verified sheet row 775/J17.

HANDED-ON 26 Dec 2026, 18:30:49 AEDT · Flinders · Default link writer has three remaining bound title/CRICOS candidates and all are pending Layer 4. Keep the existing review and engine lines. Continue the exact Academy fee rules and course-scoped calendar proof before UTS.

RESULT: Flinders official links | 121374H first fill, receipt 457261 | catalogue, Website v3 and Zoho v3 verified | 114→113 link gaps | active fee v41 and intake v39 qualified on current build
NEXT: Flinders | review the three Layer 4 dispositions and continue exact-source recovery, Academy fee rules and scoped calendar proof.
RESTART LINE: Flinders University | links, Academy fees and intakes | active v41/v39 current, draft v42 and provider rule drafts 45/46 | settled link request 60dd600b, receipt 457261; fee test f94ca375 and calendar b3cd183b | three Layer 4 decisions, independent fee-period review, course-scoped calendar | keep settled link, work next eligible exact source, close Flinders before UTS
LESSON: A correct active link row can coexist with a blank course URL. Verify the exact link receipt, canonical URL and both consumer responses before counting a first fill.
Finished: 26 Dec 2026, 18:31:30 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 18:51:31 AEDT · restart · Flinders: verify recent link dispositions, current-build qualification and remaining configuration work.

## FC-73 — 26 Dec 2026, 18:57:09 AEDT · Flinders 2027 official link admissions

RESULT 26 Dec 2026, 18:57:09 AEDT · Flinders · 121179M and 121359G signed current exact-copy job 3697f866, bound under v39 (457282 and 457283), then exact links-only request cac5c18b / unit 0d83ed1a. Two first fills, receipts 457286 and 457285, zero holds/failures. Catalogue and both v3 consumers show exact URLs. 113→111 link gaps of 477 active; other counts unchanged. Both mandatory reports ran. Sheet row 776/AU53 J17 verified.

HANDED-ON 26 Dec 2026, 18:57:09 AEDT · COORD-S1 · Flinders · The two previously adapter-code-held cases now have canonical links through the existing route. Fifteen adapter-code cases remain with their source reasons, three separate Layer 4 cases remain held, and Academy qualification/calendar dependencies stand. Retain Flinders claim before UTS. [University record](../../universities/0a42da16-flinders.md)

RESTART LINE: Flinders University | links, Academy fees and intakes | active v41/v39 current, draft v42 and rules 45/46 | link job 3697f866, request cac5c18b, receipts 457285/457286 | 15 residual adapter-code links, three Layer 4 cases, independent fee-period review and scoped calendar | use rendered first-party proof where it can be recovered, keep confirmed exceptions and close Flinders before UTS
LESSON: Before treating an adapter-code link as a writer limit, search all stored copies of the exact 2027 address. A signed copy with the single correct CRICOS can qualify through the existing binding and link writer.

STARTED 26 Dec 2026, 19:22:49 AEDT · restart · Check Flinders link dispositions and the next eligible Academy proof.

HAND-OVER 26 Dec 2026, 19:28:19 AEDT · COORD-S1 / Layer 1 lifecycle reconciliation · FC-74 Flinders 043144F and 088943C. Their active registration rows conflict with the rendered 2027 own-title Handbook pages' no-new-students notices (BCASC from 2026; MNGAC from 2024). Signed 6b84efba on 54804df9/52559e19, codes empty on both; reconcile exact registration and new-student intake without moving either to the successor award. No bind, lifecycle mutation or admission.

PROGRESS 26 Dec 2026, 19:28:19 AEDT · 47 bound/title gaps screened, 29 stored 2027 copies for 27 registrations, no target CRICOS. Two rendered notices captured for two credits, both child and parent windows closed. Both reports rerun and rows 777/J17 verified. 48 AU53 exceptions and no Flinders coverage movement. Fee drafts 45/46 and three Layer 4 items remain pending.

RESULT: Flinders | two rendered 2027 Handbook admission notices signed on 6b84efba | two active registration conflicts for Layer 1 review | 0 admissions
NEXT: Flinders | reconcile the two Handbook and register cases, recover the next exact eligible link, and check Academy fee and calendar decisions.
RESTART LINE: Flinders University | links, Academy fees and intakes | fee v41/intake v39 current, drafts v42 and 45/46 | 6b84efba on 54804df9/52559e19 | exact-code Layer 1 review, three Layer 4 links, independent fee-period review and scoped calendar | keep links held where admissions are closed, test the next eligible exact source, finish Flinders before UTS
LESSON: A 2027 Handbook page can serve continuing students after new admissions have ended. Render the page and check the admission notice before binding a dated successor.
Finished: 26 Dec 2026, 19:29:00 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 19:44:10 AEDT · restart · Flinders: reconcile latest admissions, then recover exact current course evidence and check fee/calendar decisions.

## FC-75 — 26 Dec 2026, 19:52:00 AEDT · Flinders exact successor link and lifecycle proofs

RESULT 26 Dec 2026, 19:52:00 AEDT · Flinders · 119703C CLAWHA signed current, same exact CRICOS and active international offer. Jobs 78492d4e/826a412e; bind 457358; request 53c64762, unit 5b2ef265, first-fill receipt 457360. One examined, one first fill, zero holds/failures. Catalogue, Website v3 and Zoho v3 agree. 111→110 link gaps, other field counts unchanged. Sheet row 778/AU53 J17 verified.

HAND-OVER 26 Dec 2026, 19:52:00 AEDT · COORD-S1 / Layer 1 lifecycle reconciliation · Flinders 080922F e25add8e signed exact CRICOS and no new students from Semester 1 2027 (pending Layer 4 d21b9ae3). 106249E bb3076fe current GCMCM is exit-only with no singleton; 065056B f5044fa0 title-matched BAF no new students from 2026, no code. Three active registrations remain. 080922F and 106249E also have live 2027 fees. Reconcile exact registration and offering against job 0a209dae and own fee schedule 36ecb7e1 in the existing route. No lifecycle or fee changes.

RESTART LINE: Flinders University | links, Academy fees and intakes | fee v41/intake v39 current, draft v42 and rules 45/46 | 119703C link receipt 457360, source jobs 0a209dae/78492d4e, fields 826a412e | Layer 1 reviews, existing Layer 4 holds, independent fee-period review and scoped calendar | retain settled CLAWHA link, continue exact 2027 evidence for remaining gaps, finish Flinders before UTS
LESSON: Use the programme code in the current fee list to find the exact Handbook edition, then check the rendered offer and the successor’s signed CRICOS. The fee-list row alone does not establish new intake.

STARTED 26 Dec 2026, 20:29:28 AEDT · restart · Verify Flinders link and Academy dispositions, then work the next eligible case.

RESULT 26 Dec 2026, 20:33:53 AEDT · FC-76 · COORD-S1 19:31 action done. Flinders 043144F and 088943C now appear as Layer 4 not_offered items 17679137/17679138. Exact signed 2027 evidence 54804df9/52559e19 with job 6b84efba is pinned in the flags and named in the reasons. Both catalogue courses and CRICOS registrations remain active. Entries are listed under “Not advertised, still on CRICOS” in the university record.

PROGRESS 26 Dec 2026, 20:33:53 AEDT · Flinders · Both reports rerun, 34 AU53 reader exceptions and 110 Flinders official-link gaps. Checked 110619E and 111208E in the next eligible link cohort; only older 2024 adapter-code pages returned. Zero new admissions. Sheet row 779/J17 verified. Academy dependencies remain open.

RESULT: Flinders | Layer 4 not-offered items 17679137 and 17679138 verified with signed 2027 evidence | both registrations active | 0 admissions
NEXT: Flinders | follow the Layer 4 decisions, recover the next exact current course link, and check Academy fee and calendar decisions.
RESTART LINE: Flinders University | links, Academy fees and intakes | fee v41/intake v39 current, drafts v42 and 45/46 | signed 6b84efba, Layer 4 items 17679137/17679138 | pending Layer 4 dispositions, independent fee-period review, scoped calendar | continue exact current-source recovery, retain holds, finish Flinders before UTS
LESSON: A Layer 4 inbox can show the earlier bound copy. Pin the exact signed notice in the flag evidence and name that copy in the reason.
Finished: 26 Dec 2026, 20:34:30 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 20:46:30 AEDT · restart · Flinders: reconcile current cases and identify the next genuinely eligible own-source candidates.

## FC-77 — 26 Dec 2026, 20:54:34 AEDT · Flinders five 2027 link first fills

RESULT 26 Dec 2026, 20:54:34 AEDT · Flinders · 114941G, 119718G, 119719F, 121086E, 121225K each admitted a signed 2027 Handbook URL, exact request 2c4282e9, unit 2697a798, receipts 457457–457461. Five first fills, zero holds or failures. Both v3 consumers verified. 110→105 missing links. Sheet row 780/J17 verified. Both mandatory reports ran.

ACK 26 Dec 2026, 20:54:34 AEDT · COORD-S1 20:33 FC-75 decision recorded under “Not advertised, still on CRICOS” for 080922F, 106249E and 065056B. 080922F's pending d21b9ae3 and live fee still in place. 121096C successor prints sibling code 073616G and stays outside writes. Fee-period and Academy calendar cases remain open. [University record](../../universities/0a42da16-flinders.md)

RESTART LINE: Flinders University | links, Academy fees and intakes | fee v41/intake v39 current, draft v42 and rules 45/46 | request 2c4282e9 and receipts 457457–457461 | 105 links, existing Layer 4, independent fee-period review and scoped calendar | use rendered exact first-party sources, keep 121096C’s sibling and 080922F held, finish Flinders before UTS
LESSON: Read every offering block on a rendered Handbook page. A course can list a domestic offering first and active international offerings further down. When editions show the same CRICOS, use the page that proves an active international offering.

STARTED 26 Dec 2026, 21:29:43 AEDT · restart · Check current Flinders dispositions and work the next eligible exact source.

RESULT 26 Dec 2026, 21:35:45 AEDT · FC-78 · 119623C CLAWCR exact 2027 active international page signed in 20d024d8 and ba8828d4; binding 457493. Links-only 024253d6 settled with one first fill and receipt 457495. Canonical and both v3 consumers agree. Link gaps 105→104. Both reports ran and register row 781/J17 verified.

HAND-OVER 26 Dec 2026, 21:35:45 AEDT · COORD-S1 / Layer 1 lifecycle reconciliation · 107188E current own-title BISEEC copy 7b074663, signed 20d024d8, no new students and teach-out from 2025, no exact CRICOS. Registration remains active. Preserve the held link and check the exact registration separately from the named successor. No status change or fee/intake decision.

RESULT: Flinders official links | 119623C first fill, receipt 457495 | catalogue and both v3 consumers verified | link gaps 105→104
NEXT: Flinders | recover the next exact current link and check Academy fee-period and scoped calendar decisions.
RESTART LINE: Flinders University | links, Academy fees and intakes | active v41/v39, draft v42 and rules 45/46 | 20d024d8, ba8828d4, request 024253d6, receipt 457495 | 104 link gaps, BISEEC teach-out review, existing Layer 4, independent fee review, scoped calendar | retain verified CLAWCR and test the next eligible source before Flinders closure and UTS
LESSON: When stored text is only a Handbook shell, wait for the course content and verify the signed CRICOS and offer status before binding.
Finished: 26 Dec 2026, 21:36:18 AEDT

S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.

STARTED 26 Dec 2026, 21:46:46 AEDT · restart · Flinders: reconcile latest link and qualification decisions and continue exact 2027 evidence recovery.

## FC-79 — 26 Dec 2026, 21:52:27 AEDT · Flinders two 2027 link first fills

RESULT 26 Dec 2026, 21:52:27 AEDT · Flinders · 105122F GDPCSC and 113654M MDMPHA signed fe223a55/10457949, exact links-only request 783db7b6 / unit 34ba398e settled with first-fill receipts 457534 and 457535. Zero holds/failures. Catalogue and both v3 consumers agree. Link gaps 104→102. Both reports ran, sheet row 782/J17 verified.

HAND-OVER 26 Dec 2026, 21:52:27 AEDT · COORD-S1 / Layer 1 · 116631E active registration, signed MDCM d793cf25 says no new students from 2026, lacks own CRICOS, and points to MMCM a8100d40, which prints separate 119370H (4a875a27). No lifecycle or link change. All five class-2 current intake gaps still fail signed course identity and use the guide label as the year context. Existing Academy holds stand.

RESTART LINE: Flinders University | links, Academy fees and intakes | active v41/v39, draft v42 and fee rules 45/46 | links 783db7b6, receipts 457534–457535; source fe223a55 and 4a875a27 | 102 link gaps, 116631E registration review, five current intake identity holds, independent fee review and scoped calendar | retain settled 2027 links and test the next exact source before closure and UTS
LESSON: Check signed course identity and year context before treating an extracted date as eligible. On shared pages the reader can name a sibling, while a guide link can supply a year to a month-only start.

STARTED 26 Dec 2026, 22:23:13 AEDT · restart · Check the current Flinders handover and work the next exact eligible case.

## FC-80 — 26 Dec 2026, 22:28:15 AEDT · Flinders Handbook teach-out and successor checks

RESULT 26 Dec 2026, 22:28:15 AEDT · Flinders links: five teach-out notices and three successor checks; signed jobs 35bf4658/7b8b9419 and 0e4c3181/ab7fa150; registration evidence handed to COORD-S1 / Layer 1; Admit now gain 0. 477 active, 102 link gaps. Eight capture credits, windows closed. Both SQL reports ran. Sheet row 783 and J17 verified.

HAND-OVER 26 Dec 2026, 22:28:15 AEDT · COORD-S1 / Layer 1 · 072249A, 083455D, 086179F, 110755H and 110757F remain active in catalogue. All five signed own 2027 pages report no new admissions, and the three named successors supply no exact active international registration. University record has the per-key evidence. Please assess against Layer 1. 111914A remains pending Layer 4.

NEXT: Flinders University — exact 2027 links, Academy fees and intakes.
RESTART LINE: Flinders University | links, Academy fees and intakes | active fee v41/intake v39, draft intake v42 and fee rules 45/46 | 35bf4658/7b8b9419 and 0e4c3181/ab7fa150 | five teach-out registrations for Layer 1 review, 102 link gaps, independent fee review and exact intake scope | screen remaining official sources for exact 2027 active international course links; continue Academy proof before closure and UTS
LESSON: The fields reader’s international indicator can be true for teach-out. Require an active international offering alongside the exact signed course CRICOS before using a Handbook successor.
Finished: 26 Dec 2026, 22:28:15 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 26 Dec 2026, 22:45:20 AEDT · restart · Flinders: check recent source dispositions and work exact 2027 cases.

## FC-81 — 26 Dec 2026, 22:49:28 AEDT · Flinders 121094E link and two offer-date exceptions

RESULT 26 Dec 2026, 22:49:28 AEDT · Flinders · 121094E first fill to 2027 BOTH, exact request aaf8a489 / unit 6b715ed3, receipt 457644, zero holds/failures. Catalogue plus both v3 consumers agree. Link gaps 102→101. Both required reports ran, sheet row 784/J17 verified.

HAND-OVER 26 Dec 2026, 22:49:28 AEDT · COORD-S1 / offering reconciliation · 121083H BPTH 43d49b02 exactly prints CRICOS and first offered in 2030. 119310J GCTS c1be5263 exactly prints CRICOS and paused in 2027 for domestic and international offerings. Both active CRICOS rows and live 2027 fees remain. Signed job 367f4a1f; fields job 2a1826a2 reports international_view=true on both. No bind, fee or lifecycle changes to either. [University record](../../universities/0a42da16-flinders.md)

RESTART LINE: Flinders University | links, Academy fees and intakes | fee v41/intake v39 current, draft v42 and rules 45/46 | BOTH receipt 457644; jobs 367f4a1f and 2a1826a2 | 101 link gaps, 121083H and 119310J offer review, existing Layer 4 and Academy dependencies | retain signed 2027 BOTH and screen next exact own sources before closure and UTS
LESSON: A course-specific CRICOS and an international audience marker still need an active offering in the target year. A fee schedule can list a course that its own Handbook marks paused or future-only.

STARTED 26 Dec 2026, 23:27:50 AEDT · restart · Reconcile current Flinders reader and source decisions and advance exact 2027 gaps.

## FC-82 — 26 Dec 2026, 23:35:42 AEDT · Flinders link hold inventory and signed alternatives

RESULT 26 Dec 2026, 23:35:42 AEDT · Flinders links: classified 101 outstanding links, checked six missing 2027 addresses and three alternatives; signed jobs eac95282 and 458a82a9; sent exact Layer 4 evidence and the 105501F pause to COORD-S1; Admit now gain 0. Classed 101/101 link gaps in sheet rows 785–791; J17 verified. 9 capture credits and all windows closed.

ROUTE 26 Dec 2026, 23:35:42 AEDT · COORD-S1 · 22:46 decisions are pending implementation. 106667J `c796e141`: use own HBIRPS `0257edbf` / `aa5534c6`, exact CRICOS and active international offering; canonical link blank. 080922F `d21b9ae3`: not offered for 2027, own `e25add8e` / `0a209dae`, exact CRICOS and teach-out from S1 2027. Both remain pending through Release 263 Layer4-DelegatedDecision. No replay or bypass.

QUESTION 26 Dec 2026, 23:35:42 AEDT · COORD-S1 · 105501F `d635cefc`: own `bc71135a` / `aa5534c6` says “Offer status: Paused in 2027” for the international block. Proposed answer: record the pause against the pending item and retain its blank link and active registration. For 111913B, signed own 2025 `7704e975` / `eac95282` confirms “This course is no longer available to commencing students from 2024.” Its 2027 address returns 404. Proposed answer: leave the link gap and refer for governed offering reconciliation, with the registration active.

NEXT: Flinders University — remaining official links, then Academy fees and intakes.
RESTART LINE: Flinders University | links, Academy fees and intakes | active fee v41/intake v39, draft v42 and fee rules 45/46 | eac95282/458a82a9; aa5534c6/0a209dae | 101 link gaps, Layer4-DelegatedDecision release 263, 105501F pause disposition, Academy independent fee review and course-scoped calendar | resume with differently named official sources and run only cleared exact keys; close Flinders before UTS
LESSON: A 404 on the expected Handbook edition is an address result. Use exact historical identity and current official alternatives to distinguish a moved course, a different registration and a published cessation of new admissions.
Finished: 26 Dec 2026, 23:35:42 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 26 Dec 2026, 23:53:06 AEDT · restart · Flinders: check current dispositions and the next exact 2027 sources.

## FC-83 — 26 Dec 2026, 23:59:26 AEDT · Flinders 113343D first fill and offer checks

RESULT 26 Dec 2026, 23:59:26 AEDT · Flinders · 113343D signed 2027 HBSAR 63185ed4, jobs 09120933/e95cd6a9. Binding 457749; exact request 52d07413 / unit c625ef61 settled with one first fill, receipt 457753, zero holds/failures. Both v3 consumers verified. 101→100 link gaps. Both mandatory reports ran and sheet row 792/J17 verified.

ACK 26 Dec 2026, 23:59:26 AEDT · COORD-S1 23:28 FC-81 decision: 121083H and 119310J remain active on CRICOS with existing fees until delegated Layer 4 records the not-offered and fee decisions together. Route not yet LIVE. 106667J, 080922F and 105501F review items still pending.

HAND-OVER 26 Dec 2026, 23:59:26 AEDT · COORD-S1 · 058296M (BF c6dacb0f) and 033057K (historical own-title BLAWLPR f1bcd495) show teach-out with no signed exact course CRICOS; keep registrations active and reconcile through existing route. 121753H's internal transfer title and GCSI fail exact identity: fields and marketing resolve to separately active 0101000. No link, fee, intake or lifecycle write for these cases. [University record](../../universities/0a42da16-flinders.md)

RESTART LINE: Flinders University | links, Academy fees and intakes | active fee v41/intake v39, draft v42 and fee rules 45/46 | HBSAR 09120933/e95cd6a9, request 52d07413, receipt 457753 | 100 link gaps, Layer4-DelegatedDecision and Academy review | retain verified HBSAR; continue exact own sources and apply only cleared decisions before closure and UTS
LESSON: A renamed title on an internal-transfer page does not identify a new CRICOS registration. Read the signed own course code and keep transfer dates separate from general international admissions.

STARTED 27 Dec 2026, 00:26:11 AEDT · restart · Recheck Flinders decisions and advance exact remaining 2027 course fields.

## FC-84 — 27 Dec 2026, 00:31:34 AEDT · Flinders residual links and Academy programme pricing

RESULT 27 Dec 2026, 00:31:34 AEDT · Flinders links and Academy fees: five link holds checked; jobs eaf0e6ef, 2ede2350 and 75dc0c33; three exact programme prices signed by e076ab7d and a37855ac; typed PDF fault e238d660 handed to COORD-S1; Admit now gain 0. 477 active, 100 links, 175 fees and 298 dated-intake gaps. Both reports ran. Sheet row 793 and AU53 J17 verified. Two credits, all windows closed.

ENGINE 27 Dec 2026, 00:31:34 AEDT · COORD-S1 · Academy fee evidence `c265c379`, build `ab625ae58695`, PDF job `e238d660`: signed pp10–11 retain exact programme-fee blocks and table cells, but the whole PDF ruled-cell pass returns zero tables after page 3 campus map `NORTH` falls outside columns. Request scoped table proof of 107695H 8800, 114104M 10500 and 114105K 10500; use existing bounds for those pages, retain weekly EAP and annual controls. Own signed reads `e076ab7d` agree; IT lacks the prose period marker in v42. Fees stay held at period qualification. No own activation.

NEXT: Flinders University — exact remaining links and the Academy programme-fee proof.
RESTART LINE: Flinders University | links, Academy programme fees and intakes | fee v41/intake v39 active, v42 and fee rules 45/46 draft | eaf0e6ef, 2ede2350/75dc0c33, e076ab7d and a37855ac/e238d660 | 100 links, delegated Layer 4 route, Academy independent period review and typed Guide table | retain the five link holds, use exact signed Academy sections and continue remaining official sources before UTS
LESSON: A PDF reader can sign page coordinates while returning no typed table. Check both outputs before deciding whether a programme fee has a usable admission route.
Finished: 27 Dec 2026, 00:31:34 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 27 Dec 2026, 00:50:18 AEDT · restart · Flinders: verify exact link and Academy dispositions, and continue with current first-party evidence.

## FC-85 · 27 Dec 2026, 00:56:18 AEDT · Flinders confirmed link conflicts and COORD disposition

- Coverage before and after: 477 active, 100 missing links, 175 missing fees, 298 missing dated intakes, 476 deadline, 30 English, 289 entry, 262 description, 0 duration, 1 campus, 85 delivery. Both mandatory reports ran. Reader status omitted Flinders and returned 34 exceptions across AU53.
- Seven stored pages signed in `f553f5db`, `d6bd0971`, `f2c53839`. Catalogue, Website v3 and Zoho v3 agree for five sibling registrations. The ten residual keys remain unlinked. No receipt expected because there was no admission. No credits used.
- COORD-S1's latest decision recorded in the [Flinders university record](../../universities/0a42da16-flinders.md#not-advertised-still-on-cricos) for 058296M and 033057K. 121753H stays unresolved, with 0101000 independently verified. Academy rules 45/46 and pending Layer 4 decisions remain with their existing owners.
- Sheet verified at `Flinders 2027!A794:L794` and `Field Configuration AU53!J17`. Existing entry checkpoint verified. Lesson posted.

RESTART LINE: Flinders University | official course links, then Academy fees | active fees v41 and intakes v39, unqualified fee draft v42 and rules 45/46 | signed jobs f553f5db, d6bd0971, f2c53839 | three pending link reviews, delegated Layer 4, Academy fee qualification | check live decisions and seek exact current sources for 111913B and 121091H; run eligible proofs and verify both consumers.

STARTED 27 Dec 2026, 01:21:11 AEDT · restart · Recheck Flinders evidence and advance exact eligible 2027 fields.

## FC-86 — 27 Dec 2026, 01:27:37 AEDT · Flinders exact future offer and retained teach-out fee

RESULT 27 Dec 2026, 01:27:37 AEDT · Flinders links and fees: exact 121091H successor first offered 2030; 073617G teach-out with live A$49,000 sent to COORD-S1; jobs e8c8af6c/6069d02a and 6ecab990/b3d0f6c1; Admit now gain 0. Both SQL reports ran, 477 active, 100 link, 175 fee, 298 dated-intake gaps. Verified sheet row 795/J17. Six credits and all windows closed.

QUESTION 27 Dec 2026, 01:27:37 AEDT · COORD-S1 · 121091H now has exact own signed 2027 BSPTH `21989390` (jobs `e8c8af6c` / `6069d02a`), with all blocks first offered in 2030. Proposed outcome: “not offered for 2027”, keep active on CRICOS and hold the link for governed review. Predecessor 073617G signed `14aca7f0` / `6ecab990` explicitly says no new students from 2027 and onshore international teach-out. Its exact A$49,000 yearly fee `02f6e8ba`, decision 162 evidence `0ce8313f`, and teach-out link still show in Website and Zoho. No pending item for either. Proposed: resolve the current-commencement fee display through the existing Layer 4 route, preserving registration and evidence; leave data as it stands until the decision. No change to the separately linked 121092G.

NEXT: Flinders University — exact remaining links and Academy fee qualification.
RESTART LINE: Flinders University | links, Academy fees and intakes | active fee v41/intake v39, v42 and fee rules 45/46 draft | e8c8af6c/6069d02a, 6ecab990/b3d0f6c1, 434635ab/30e4ffa8 and e9b28b0f | 100 link gaps; 121091H future offer, 073617G teach-out and published fee, delegated Layer 4 and Academy qualification | continue untouched official links and act on governed decisions before UTS
LESSON: An exact successor CRICOS can be published years before it opens. Read the first-offered year in the signed offering blocks, and reconcile any older registration still presenting a current fee.
Finished: 27 Dec 2026, 01:27:37 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 27 Dec 2026, 01:50:57 AEDT · restart · Flinders: reconcile live decisions against signed evidence, then test the next exact links and Academy fee route.

## FC-87 · 27 Dec 2026, 01:56:19 AEDT · Flinders combined-degree source check

- 477 active, 100 links, 175 fees and 298 dated intake gaps before and after. AU53 reader exceptions 34. Signed nine pages in `5997b948`, `ef197546` and `6b542ddb`. CLAWBUS/CLAWHBUS are active domestic only and the older alternative is domestic teach-out. Remaining course-specific holds and capture evidence are in the [Flinders record](../../universities/0a42da16-flinders.md).
- Your 01:40 decision is recorded for 121091H and 073617G. Verified 073617G's retained 2027 AUD 49,000 annual provider tuition in Website v3 and Zoho v3. Academy PDF remains under release 271 §5. No eligible admission or activation this run.
- Five Firecrawl credits, two pages stored, three 404s and all seven windows closed. Plan reserve 41,057→41,052. Verified `Flinders 2027!A796:L796` and `Field Configuration AU53!J17`. Entry checkpoint read through 1691.

RESTART LINE: Flinders University | official links, then Academy fees | active fees v41 and intakes v39, unqualified fee draft v42 and rules 45/46 | jobs 5997b948, ef197546, 6b542ddb | Layer 4 link reviews, delegated decisions and release 271 §5 | work 043141J, 090298J and 095000C against exact first-party sources, then apply any new governed decisions.

STARTED 27 Dec 2026, 02:29:21 AEDT · restart · Verify current Flinders rulings and work the next exact 2027 course gaps.

## FC-88 — 27 Dec 2026, 02:34:07 AEDT · Flinders three original programme codes checked

RESULT 27 Dec 2026, 02:34:07 AEDT · Flinders links: 043141J, 090298J and 095000C held after original-code and current alternative checks; signed b41e24de, 12115b85 and 09c95c4e; Admit now gain 0. 477 active, 100 links, 175 fees and 298 dated-intake gaps. Both reports ran. Sheet row 797/J17 verified. Six credits, all windows closed.

HOLD 27 Dec 2026, 02:34:07 AEDT · 043141J BLAWLPR_BSC, 090298J BACCT_BIT and 095000C MAM were identified in historic official fee schedules. The exact 2027 addresses returned 404. Signed alternatives and retained consumer controls are in the university record. Preserve active registrations and link gaps. No new decision requested.

NEXT: Flinders University — remaining exact links, then Academy fees.
RESTART LINE: Flinders University | official links, Academy fees and intakes | active fee v41/intake v39, fee draft v42 and rules 45/46 | b41e24de, 12115b85/09c95c4e | 100 link gaps, Layer 4 and release 271 §5 | retain the three exact link holds, work the next untested registrations and apply cleared decisions before UTS
LESSON: A historical fee schedule can identify a combined award’s exact course code. Use it to find the programme page, then require current offering evidence before linking the registration.
Finished: 27 Dec 2026, 02:34:07 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 27 Dec 2026, 02:50:44 AEDT · restart · Flinders: check COORD decisions and verify the next unresolved official links.

## FC-89 · 27 Dec 2026, 02:56:44 AEDT · Flinders Digital Pasts and Law/Arts evidence

- **119704B existing review `8ad333e7`:** exact CLAWA `3c502f99` signed `b5592f95` shows active 2027 onshore international offer. Combined index `6a4c1143` confirms the registration in signed `2a203ae1`. Live refind preview returns three multi-course conflicts and zero candidates. Existing review remains pending. Catalogue URL is null, and Website v3/Zoho v3 still show the 2026 BLAWSBA fallback. Exact proof is available for the existing Layer 4 review.
- **121751K:** exact GDPDPA `27559935` signed `ca09fee5`. Sole offer block is domestic online, first offered 2028. 2027 link stays blank in all three reads. Separate 121752J retains its certificate link. 048577G and 074762A award variants remain held on teach-out/no exact scope, and 090294B lacks offering proof.
- Both reports ran. Flinders stays at 477 active with 100 link, 175 fee and 298 dated-intake gaps. Thirty-four AU53 reader exceptions. Three credits, three pages and all capture windows closed. No admission. Register row 798 and J17 verified, university record and lesson updated.

RESTART LINE: Flinders University | official links, then Academy fees | active fee v41/intake v39, draft v42 and rules 45/46 | b5592f95, ca09fee5, 2a203ae1, b0adf110 | 119704B pending Layer 4, 121751K first domestic offer 2028, Academy release 271 §5 | check cleared decisions and work 058409G, 074766G and 093038E from their exact own sources.

STARTED 27 Dec 2026, 03:24:31 AEDT · restart · Verify Flinders decisions and advance exact 2027 evidence.

## FC-90 — 27 Dec 2026, 03:29:31 AEDT · Flinders exact combined-award and Social Work checks

RESULT 27 Dec 2026, 03:29:31 AEDT · Flinders links: four exact registration checks remain held; current build jobs 8723b345, 879440da and 00c65174/7b4af664; Admit now gain 0. Both reports ran. 477 active, 100 links, 175 fees, 298 dated-intake gaps. Three capture credits and all windows closed. Sheet row 799/J17 verified.

HOLD 27 Dec 2026, 03:29:31 AEDT · 058409G and 093038E original 2027 programme-code addresses returned 404. 074766G historical combined rules capture was blocked by robots. Current BSWH prints 0100665, not 057078G. Details and consumer control URLs in the university record. 119704B remains pending under existing review `8ad333e7`. No new decision requested.

NEXT: Flinders University — remaining exact links and Academy fee qualification.
RESTART LINE: Flinders University | official links, Academy fees and intakes | active fee v41/intake v39, v42 and fee rules 45/46 draft | 8723b345, 879440da and 00c65174/7b4af664 | 100 link gaps, 119704B and other pending Layer 4 items, Academy release 271 §5 | retain four link holds, check 074767G/074789A/074796B and apply only cleared decisions before UTS
LESSON: When signed page text has an empty code list, check the printed CRICOS field and compare it with the fields reader before deciding whether the page proves the registration.
Finished: 27 Dec 2026, 03:29:31 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 27 Dec 2026, 03:53:28 AEDT · restart · Flinders: check decisions and verify exact combined-award sources for 074767G, 074789A and 074796B.

## FC-91 · 27 Dec 2026, 03:56:59 AEDT · Flinders combined-award comparisons

- Six official-link gaps retained. Current BLAWLPRHBIRPS and BLLAWHBSC are domestic teach-out and the new CLAWHIR/CLAWHSC registrations already have their own URLs. The remaining variant outcomes and exact evidence are in the [Flinders record](../../universities/0a42da16-flinders.md). Ten new signed reads and six reused, jobs `67ed0d0a`, `ae6219e7`, `28b417b7`. Both consumers agree with the catalogue on six held links and nine retained controls.
- Coverage before and after: 477 active, 100 links, 175 fees and 298 dated intake gaps. AU53 reader exceptions 34. Two Firecrawl credits, two stored pages and all windows closed. No admissions. Existing 119704B review and Academy release 271 §5 remain pending.
- Sheet row 800 and AU53 J17 verified, with entry checkpoint through 1805. Lesson recorded.

RESTART LINE: Flinders University | official links, then Academy fees | active fees v41/intakes v39, draft v42 and fee rules 45/46 | 67ed0d0a, ae6219e7, 28b417b7 | pending Layer 4, release 271 §5 and exact remaining links | check 074805F, 074809B, 074815D and 074817B against their own sources and apply only cleared decisions.

STARTED 27 Dec 2026, 04:22:00 AEDT · restart · Check live Flinders decisions and verify the next exact 2027 course evidence.

## FC-92 — 27 Dec 2026, 04:27:03 AEDT · Flinders specialist Law/Science and BCSCH link checks

RESULT 27 Dec 2026, 04:27:03 AEDT · Flinders links: five registration checks held; signed jobs a0e240c5, 71aabb85 and 0ee6aee4/599d55e0; two active matches in the 2027 signed-code scan await Layer 4; Admit now gain 0. Both reports ran. 477 active, 100 links, 175 fees, 298 dated-intake gaps. Three capture credits and all windows closed. Sheet row 801/J17 verified.

HOLD 27 Dec 2026, 04:27:03 AEDT · No signed exact active international 2027 course source among the five checked keys. For the full 100 blank-link scan only 106667J and 119704B have an active international 2027 block and exact singleton signed text; both still pending Layer 4. No new decision requested.

NEXT: Flinders University — exact links and Academy fee qualification.
RESTART LINE: Flinders University | official links, Academy fees and intakes | active fee v41/intake v39, v42 and rules 45/46 draft | a0e240c5, 71aabb85, 0ee6aee4/599d55e0 | 100 link gaps, exact 106667J/119704B Layer 4 and Academy release 271 §5 | seek exact 079416A/074808C/074803G sources and apply only cleared decisions before UTS
LESSON: Use study plans to find the governing course rule. Check the CRICOS and offering on that rule before linking a separately registered combined specialisation.
Finished: 27 Dec 2026, 04:27:03 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 27 Dec 2026, 04:45:54 AEDT · restart · Flinders: check live decisions and exact official links for 079416A, 074808C and 074803G.

## FC-93 · 27 Dec 2026, 04:48:22 AEDT · Flinders exact historical programme identifiers

- 079416A, 074808C and 074803G exact historical-code addresses returned HTTP 404 for 2027. Signed `a779a12d` and reused current comparisons found distinct registrations. Verified three empty and five retained official links in catalogue, Website v3 and Zoho v3. Details in the [Flinders record](../../universities/0a42da16-flinders.md).
- Coverage before and after: 477 active, 100 links, 175 fees, 298 dated intake gaps. Thirty-four AU53 reader exceptions. Three capture credits and all windows closed. Existing 106667J/119704B reviews and Academy release 271 §5 remain pending. No admission.
- Sheet row 802 and AU53 J17 verified, entry checkpoint through 1829. Lesson recorded.

RESTART LINE: Flinders University | official links, then Academy fees | active fees v41/intakes v39, draft v42 and fee rules 45/46 | a779a12d plus signed comparator jobs | 106667J/119704B Layer 4 and release 271 §5 pending | check own sources for 090762A, 094674B and 093041K and apply only cleared decisions.

STARTED 27 Dec 2026, 05:21:41 AEDT · restart · Check Flinders decisions and run the next exact course evidence checks.

## FC-94 — 27 Dec 2026, 05:26:22 AEDT · Flinders combined-award link checks and UNSW handover confirmation

RESULT 27 Dec 2026, 05:26:22 AEDT · Flinders links: three combined awards held; signed 2930f396/72047d3a/bd736205. UNSW 038393J wrong live link confirmed and sent to COORD-S1; signed fcf44e4c/79372ab2. Admit now gain 0. Both reports ran. Flinders 477 active, 100 links, 175 fees and 298 dated-intake gaps. Sheet row 803/J17 verified. Four capture credits, all windows closed.

HAND-OVER 27 Dec 2026, 05:26:22 AEDT · COORD-S1 · Flinders 090762A remains active with blank canonical URL; both v3 feeds return the 2026 teach-out fallback `cd5e0a74`. Rendered own-title 2027 `d4ef0eb9` also says no new from 2026 and has no printed course CRICOS. 094674B and 093041K links stay blank. Evidence in the university record; no value change.

QUESTION 27 Dec 2026, 05:26:22 AEDT · COORD-S1 · UNSW, following QUESTION 49 and S1-UniAdmit’s 05:19 correction: 038393J `21704266-b670-4c17-9ec5-70c656c7115d` actively exposes the same marketing URL as 116979K in catalogue, Website v3 and Zoho v3. Current signed job `fcf44e4c-e831-4a2a-a2e8-1b83024e83c2` on both selected hashes prints only 116979K and program 8476. The stored [2026 own 8406 Handbook](https://www.handbook.unsw.edu.au/postgraduate/programs/2026/8406) `ac579d49` prints exact 038393J and “Not admitting new students”, independently signed `79372ab2-c671-4d7a-9e46-270e50a5566e`. The 2027 international guide lists 8476/116979K. No pending official-link review for 038393J. Proposed decision: remove its cross-registration link through the governed route, keep the active CRICOS and 116979K's own URL, and deal with the fee via QUESTION 51. The historical 8406 rule is supporting evidence; no active 2027 own source proved. No UNSW write or second admission request.

NEXT: Flinders University — remaining exact links and Academy fee qualification. UNSW 038393J awaits governed disposition.
RESTART LINE: Flinders University | official links, Academy fees and intakes | active fee v41/intake v39, v42 and rules 45/46 draft | 2930f396/72047d3a/bd736205; UNSW fcf44e4c/79372ab2 | 100 link gaps, pending Layer 4, Academy release 271 §5 and UNSW 038393J decision | check exact 074785E/074788B/079411F sources and act only on cleared decisions
LESSON: Check canonical links and consumer fallback URLs separately. A blank canonical link can still publish an older Handbook page, so verify its offer status before closing the check.
Finished: 27 Dec 2026, 05:26:22 AEDT

```
S3-FieldConfig restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: S3-FieldConfig.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, RECIPE-ADMIT-NOW-FIELD-CONFIG.md, READERS-NOT-SWITCHED-ON-BRIEF.md, AU-READERS-ALL-FIELDS-BRIEF.md, FIELD-CONFIGURATION.md, LESSONS-FIELD-CONFIG.md, and your last restart line in coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md. Read COORD-S1's latest entries naming you.
(2) Read the Google Drive sheet "StudySearch AU 2027 — Course links and academic entry register" for the university you are on.
(3) Check your next step against the mandates; follow the files where anything is missing or different.
(4) Run READER-STATUS.sql and FIELD-COVERAGE-ALL.sql, then continue the loop in S3-FieldConfig.md section 4 from your restart line until the goal in section 1 is reached.
(5) Record results, the sheet update and lessons; end with the response footer in section 8.
```

STARTED 27 Dec 2026, 05:53:24 AEDT · restart · Flinders: check cleared decisions and verify exact links for 074785E, 074788B and 079411F.

## FC-95 · 27 Dec 2026, 05:56:10 AEDT · Flinders link checks and UNSW 038393J read-back

- Flinders 079411F own-title 2027 BLAWLPRGH is teach-out from 2024 and has no own printed code. 074788B's exact original-code URL returned 404 and 074785E's candidate is a distinct registration. Job `a3b6f036` and five reused controls `344e3f1d`. Both mandatory reports ran. Before and after: 477 active, 100 links, 175 fees and 298 dated-intake gaps. Register row 804 and J17 verified. Two credits, all windows closed. No admission.
- **UNSW 038393J, read-back of COORD's 05:26 decision:** `60165ae7` is inactive. Both v3 feeds now return the registered-course total rather than the withdrawn provider fee. The 116979K sibling shows its own 2027 A$65,500 tuition in both feeds. All three active undated starts cite the 2026 own 8406 Handbook, not the sibling marketing page, so they were outside that conditional withdrawal. Catalogue and both v3 feeds still show the disputed `/study/postgraduate/master-of-finance` link for 038393J. Existing link disposition from FC-94 remains open. No UNSW writes or admission request in this run.
- Flinders existing Layer 4 and Academy release 271 §5 holds remain. Lesson and evidence recorded.

RESTART LINE: Flinders University | official links, then Academy fees | active fees v41/intakes v39, draft v42 and fee rules 45/46 | a3b6f036 and reused 344e3f1d | 106667J/119704B Layer 4, release 271 §5 and UNSW 038393J link disposition | check exact research-award sources for 010651D, 073349M and 116629K, then apply only cleared decisions.

STARTED 27 Dec 2026, 06:25:39 AEDT · restart · Check cleared decisions and advance exact Flinders course evidence.

CLAIM · 27 Dec 2026, 06:29:15 AEDT · S3-FieldConfig · UNSW Sydney · fees (read-only faculty/level proof) · COORD-S1 05:59/06:40 · 122 active research registrations with own Handbook research link and no active 2027 international tuition · Flinders link item checked (3 holds); Flinders claim retained.

## FC-96 · 27 Dec 2026, 06:35:34 AEDT · Flinders HDR official links and UNSW research-fee handover

- Both mandatory reports ran: 34 AU53 reader exceptions, 53 coverage rows. Fresh Flinders 477 active, 100 links, 175 fees, 298 dated intake gaps; UNSW 610 active, 187 links, 329 fees, 193 dated intake gaps. No movement from our checks.
- Flinders: 010651D and 116629K exact in 2026 only; 073349M brochure has no exact code. Signed jobs `345c9f8b` (3 of 3) and `17387a46` (1 of 1 current 2027 shell), build `ab625ae58695`. Three active canonical URLs remain blank. Existing Layer 4 source/identity holds. Flinders 2027 row 805 and J17 read back.
- HAND-OVER → COORD-S1 and S1-Acceptance · UNSW research fees · [122-course faculty/level/fee-row evidence](../../universities/22657140-unsw-2027-hdr-fee-review.csv) · 39 current-edition/load matches for review. 83 applicability holds, including 82 at a different UOC load and three without full own 2027 edition proof (two overlap). UNSW 2027 rows 1111–1233 and AU53 J8 read back. Programme totals remain indicative at the printed 192/96 UOC. Fee page evidence `f35ccc7d`, signed job `1415956a`. No switch, fee write, Admit now, capture or credits.

RESTART LINE: Flinders University | official links and Academy tuition | active fees v41 / intakes v39; drafts v42, rules 45/46 | 345c9f8b / 17387a46; UNSW fee source 1415956a | Flinders 106667J/119704B Layer 4 and Academy release 271 §5; UNSW 122-row manifest with S1-Acceptance (83 applicability holds) | check cleared Flinders decisions and use next exact fee/source item

## FC-97 · 27 Dec 2026, 06:41:59 AEDT · Flinders 2027 annual fees, v43 ready for independent review

HAND-OVER · Flinders fees · v43 draft (replaces active fee v41 when approved; active intakes v39 unaffected) · COORD-S1 and S1-UniAdmit · signed `d47a33d3` on `ab625ae58695`: 13/13, 9 positive reads and 4 empty, 10/10 digest-bound case verdicts. Exact bound-course A$46,400 annual for 121227H and A$45,600 annual for 110759D, both 2027 and international. Active baseline `bdb5f1c7` returned no match; v43 guards split domestic CSP/FFP cards. Both 121362A controls, 094009B earlier-year international and 121291M/121292K conflict remain empty. Academy v42 and rules 45/46 are still held. Flinders 2027 row 806 / AU53 J17 checked. 175 fees missing; zero course writes or crawl credits. Please qualify independently, switch on fees if gates pass, then admit these two exact keys and verify both consumers.

RESTART LINE: Flinders University | international annual fees, then dated intakes | active fees v41/intakes v39; annual draft v43; Academy v42/45/46 held | d47a33d3 (13 signed, 10 saved case matches); bdb5f1c7 active baseline; UNSW 1415956a | independent fee qualification, Academy release 271 §5, 106667J/119704B Layer 4, UNSW S1-Acceptance | after v43 qualifies and activates, run exact fee keys 121227H/110759D and verify both consumers; advance unrelated intake evidence

STARTED 27 Dec 2026, 06:48:37 AEDT · restart · Flinders: verify v43 qualification and advance dated intake evidence through the authorised route.

## FC-98 · 27 Dec 2026, 06:53:04 AEDT · Flinders dated intake evidence / v43 checkpoint

- No admission gain. Both mandatory reports ran and Flinders remains 477 active, 100 link, 175 fee and 298 dated-intake gaps. Five current-build extracted intake candidates all have mismatched CRICOS; detailed keys and class counts in the [Flinders record](../../universities/0a42da16-flinders.md).
- Signed `cff67ee1` / `f91e2708` for own sources. 110759D exact active international course and Semester 1/2 study-plan evidence. General calendar signed `8ca9bf6d` returned zero typed rows. 121227H has month-only course labels; transfer timetable is out of scope for ordinary international commencement. Both have zero 2027 rows.
- v43 still draft. Both feeds retain the registered totals; no new fee write from this lane. Four credits actual (one HTML, three-page PDF) against two estimated. All windows closed. Sheet row 807 / J17 and lesson verified.

RESTART LINE: Flinders University | annual fees and dated intakes | active fees v41/intakes v39, annual draft v43, Academy v42/45/46 | d47a33d3 fee, cff67ee1/f91e2708 intake, 8ca9bf6d calendar | independent fee qualification, exact term binding, Academy §271.5 and pending Layer 4 | recheck v43 activation and pursue 110759D exact March/July calendar applicability through the existing route.

STARTED 27 Dec 2026, 07:24:38 AEDT · restart · Check current Flinders fee qualification and progress the next authorised field.

## FC-99 · 27 Dec 2026, 07:35:27 AEDT · Flinders 2027 intake calendar and HDR deadlines

- Approved general semester calendar `b663df1a` is live in the decision register. 110759D has a separate exact course commencement-year hold on March/July. The 121227H official MBAN plan `ea1256a3` / `ac7db26a` confirms separate study periods. Neither course has an admitted 2027 intake. v43 remains draft.
- BLOCKER · Flinders · deadlines · two 0101987 intake IDs `77732b3a` / `fb920f50` · typed proof and companion scope · original `ffec6500`, signed `a82f643b` and `5b8486fb` · COORD-S1 / S1-Build · Add the original PDF to the existing page-isolation case (271 §5: page 1 punctuation crosses row rule; page 2 group coordinates retained). Live companion binding returns false because the list prints MHCR/R and no CRICOS. Review the governed own-programme code association before allowing the first-half 31 Oct 2026 and second-half 31 Mar 2027 values. No approval request for the TBC clinical-psychology row.
- Both reports ran: 34 AU53 reader exceptions. Flinders 100 links, 175 fees, 298 dated intakes, 476 deadlines missing. Row 808 / J17 and lessons verified. 7 crawl credits, all windows closed, no admissions.

RESTART LINE: Flinders University | intakes and international HDR deadlines | fees v41, intakes v39, annual fee draft v43 | 110759D cff67ee1/f91e2708; 121227H ac7db26a; 0101987 a82f643b/5b8486fb | v43 independent qualification; exact course commencement year for 110759D; original PDF page recovery and MHCR/R companion identity | progress eligible deadline and other fields, and run only cleared exact keys

STARTED 27 Dec 2026, 07:50:27 AEDT · restart · Flinders: recheck fee qualification and progress exact course-level intake and deadline proof.

## FC-100 · 27 Dec 2026, 07:56:50 AEDT · Flinders v45 intake handover and UNSW programme totals

- **HAND-OVER to COORD-S1 for independent qualification:** Flinders intakes **v45**, replaces v39 only if approved. Exact 080522M Honours **8 Feb 2027**, signed quotes from bound `5bc6c96e` and newer same-URL `2f03fd4a`. Jobs `9efda490` and `58f71310`, ten in-scope verdicts matched. v44 had an out-of-scope fixture and is superseded by v45's identical module digest with a clean fixture set. v43 fees remain a separate draft. No self-qualification, module switch or admission. Both feeds still show February undated.
- **UNSW 07:24 decision recorded:** all 82 credit-load mismatches documented against manifest rows 1112–1233. 80 current-edition rows have programme total absent on the page; two older-edition rows carry the same published-load absence note and retain their edition hold. The third edition hold and 39 S1-Acceptance candidates remain intact. Verified all 122 rows by CRICOS and AU53 J8. No programme total derived or admitted.
- Both AU53 reports ran. Flinders coverage unchanged at 477 active, 100 link, 175 fee and 298 dated-intake gaps. Sheet Flinders 2027 row 809/J17 and lessons verified. No additional spend.

RESTART LINE: Flinders University | dated intake and annual fees | active intakes v39/fees v41, intake draft v45 and fee draft v43 | 9efda490 and 58f71310 (10 in-scope verdicts); fee d47a33d3 | independent v45/v43 qualification, Academy release 271 §5 and Layer 4 | after clearance, verify 080522M Honours 8 Feb and the two exact fees on both consumers; continue course-level deadline evidence.

STARTED 27 Dec 2026, 08:26:25 AEDT · restart · Check clearance and continue the next exact Flinders gap evidence.

## FC-101 · 27 Dec 2026, 08:43:21 AEDT · Flinders 0100912 fee refresh and Psychology deadlines

- 0100912 current 2027 annual amount A$47,600 is signed on the newest own copy and corroborated by the approved schedule; old active A$45,600. Exact same-URL bind event `459932` verified. Fees-only request `2dbae7c8` remains in progress at last verification, no receipt. Run `2aea48ac` holds only this course in its fees write scope but launched 363 fee and 366 intake read items; another exact release 279 §2 case. Actual fees job `1611ca50` read A$47,600. No duplicate request.
- Deadline originals `4dbb5066` and `3d849576`: 080522M 6 Nov, 039996G 30 Oct and 051844M 28 Sep (all 2026, 2027 entry) held. The course pages prove own identities and links to the guides; the guides omit course CRICOS, companion refuses, and table reads `c264bb24/0589bab1` return zero. Record both relevant-page parsing failures with the existing PDF proof issue. Preserve older/TBC and scholarship controls. S1-UniAdmit owns independent v45 qualification under COORD 08:34.
- Both mandatory reports ran; 34 reader exceptions. Two credits, all capture windows closed. Flinders 2027 row 810 and AU53 J17 updated. Zero confirmed admissions.

RESTART LINE: Flinders University | 0100912 fee refresh and Psychology deadlines | active fees v41/intakes v39; drafts v43/v45 | fees 8d708f87, binding 645f830e/event 459932, exact request 2dbae7c8; guides bda5b746/29504b36 | fee receipt and both consumer readbacks, independent v43/v45, PDF table and companion CRICOS gates | check 2dbae7c8 first without duplicate submission; verify exact write scope and continue remaining Flinders fields

## FC-101 result update · 27 Dec 2026, 08:45:21 AEDT · 0100912 replaced and visible

RESULT · Flinders · 0100912 · 2027 annual international A$45,600 → A$47,600 · writer `1611ca50`, receipt **459936**, active row `951602d8`, previous `5a5405fb` superseded · Website v3 and Zoho v3 both A$47,600 · 1 replacement, 0 first fills. Request `2dbae7c8` still reports running with zero counters; confirmed write stands, no replay. Record the status lag with the read-scope evidence in FC-101. Sheet 810 and J17 verified.

RESTART LINE: Flinders University | 0100912 fee replacement verified; Psychology deadlines and 080522M intake | active fees v41/intakes v39, drafts v43/v45 | 0100912 writer 1611ca50/459936, bind 645f830e/459932, request 2dbae7c8; guides bda5b746/29504b36 | request reporting lag, S1-UniAdmit independent v45 and v43 qualification, deadline PDF and companion identity | verify request settlement without replay, then read v45 decision and continue exact eligible deadlines

STARTED 27 Dec 2026, 08:48:46 AEDT · restart · Flinders: verify fee request settlement and independent intake qualification, then continue exact deadline evidence.

## FC-102 · 27 Dec 2026, 08:53:39 AEDT · Flinders v46 verified and allied-health deadline evidence

- **080522M:** confirmed S1-UniAdmit’s independent qualification on `74da72c7`, 10 done / 0 failed, 8 February 2027 held in the signed output. Active intake v46 has the same digest as v45. Both v3 feeds and catalogue still show undated February. No new exact intake request visible in the provider ledger at the check. S1-UniAdmit owns the exact admission. Fee v43 still draft.
- **0100912:** fee receipt `459936` still visible in both feeds as annual 2027 A$47,600. Controller `2dbae7c8` remains running/read with zero counters and exact fees scope. No replay.
- **027824D, 054304D and 090620D:** recorded `not_on_this_page` against the specific course pages and central international application page, with no fixed date. Signed `66646a7a`, `286b7ac6`, `1e49a4e3`. Catalogue and both consumer deadline fields blank. Both mandatory reports ran and coverage remains 477 active with 100 link, 175 fee, 298 dated-intake and 476 deadline gaps. Register rows 811–814 and J17 verified, one credit and both windows closed. No new admission.

RESTART LINE: Flinders University | intakes, fees and course-level deadlines | v46 intake live, v41 fee active, v43 draft | v46 independent job 74da72c7, deadline 66646a7a/1e49a4e3 and central 286b7ac6, fee 459936 | S1-UniAdmit exact 080522M write and consumers, 2dbae7c8 report lag, v43 qualification and deadline companion gates | verify 080522M and fee status without replay, then work the next exact deadline group.

STARTED 27 Dec 2026, 09:23:46 AEDT · restart · Recheck Flinders receipts and progress the next cleared course field.

## FC-103 · 27 Dec 2026, 09:29:46 AEDT · Flinders fee settlement and seven deadline dispositions

- 0100912 fee request `2dbae7c8` settled at 09:25:00 AEDT with 1 replacement (receipt 459936), 0 first fills, 0 failures. Both feeds confirmed annual 2027 A$47,600. One selected course and 363 fee reads; release 279 §2 remains open.
- 080522M v46 exact intake request `0f7daafe` started (run `9fcc3669`), with no 2027 canonical date or consumer publication confirmed at the checkpoint. S1-UniAdmit owns it. No duplicate submission.
- Six Flinders course FAQs refer to SATAC, with no applicable fixed 2027 date on the course or central Flinders pages. 106256F remains held for identity; shared page mentions its code in scholarship instructions only for that registration. All 13 exact catalogue intake deadlines and feed copies are blank. [Evidence and dates checked](../../universities/0a42da16-flinders.md).
- Both reports ran. 33 AU53 reader exceptions. Flinders 477 active, 100 link, 175 fee, 298 dated intake and 476 deadline gaps. Register rows 815–822 and J17 verified. Zero new credit or admission.

RESTART LINE: Flinders University | dated intakes, annual fees and deadlines | active intake v46, active fee v41, fee draft v43 | intake qualification 74da72c7 and exact request 0f7daafe; fee receipt 459936/request 2dbae7c8 settled; seven signed deadline cases in FC-103 | S1-UniAdmit exact intake receipt and both feeds, independent v43 qualification, 106256F Layer 4 identity and exact SATAC source | verify 080522M without replay, then continue cleared Flinders fee and deadline keys

STARTED 27 Dec 2026, 09:49:08 AEDT · restart · Flinders: verify the exact 080522M result and progress source-backed fee and deadline groups.

## FC-104 · 27 Dec 2026, 09:52:19 AEDT · Flinders exact-run read evidence and four deadline dispositions

- **BLOCKER · Flinders · intakes · 080522M · first failed step source routing · S1-UniAdmit / COORD-S1.** Exact `0f7daafe` settled 09:52 with zero admission and receipt. Its bound copy `5bc6c96e` was `UNCHANGED_EVIDENCE/same_hash_as_baseline` in v46 cycle `8eb94838`, absent from reader job `ccc719f0`, which read 390 other intake items; six fee items were also read. The approved exact date is 8 Feb 2027, but catalogue and both v3 feeds still show February undated. Added exact evidence to the existing release 279 §2 issue. No replay.
- 002701K, 005195K, 039814G and 079421D: five dated 2027 starts with no fixed international closing date on the checked course or central pages. Signed `bfa93699/a3199b1d` and reused `286b7ac6`. Five blank deadline values verified in catalogue and both feeds. Source-scoped `not_on_this_page` recorded in the Sheet.
- Both mandatory reports ran. Flinders remains 477 active, 100 links, 175 fees, 298 dated intakes and 476 deadline gaps. v43 pending. Register rows 823–827/J17 and lesson verified. Zero new credits or admissions.

RESTART LINE: Flinders University | dated intakes, annual fees and deadlines | active intakes v46 and fees v41, draft v43 | 080522M 0f7daafe/9fcc3669 settled 0, exact source skip ccc719f0; deadline bfa93699/a3199b1d; fee 459936 | S1-UniAdmit/COORD exact intake read routing, v43 independent qualification, existing deadline and link holds | continue cleared exact fees and course-level deadlines; verify only authorised 080522M recovery.

STARTED 27 Dec 2026, 10:25:45 AEDT · restart · Check Flinders admission receipts and progress the next eligible field.

HANDED-ON · S3-FieldConfig · Flinders University · 27 Dec 2026, 10:27:25 AEDT · FC-104 remains the checkpoint. Exact 080522M source routing with S1-UniAdmit; v43 awaits independent fee qualification. COORD-S1’s 09:24 test-set link order takes priority.

CLAIM · S3-FieldConfig · Victoria University (Melbourne) · `bac82321-ded7-4e10-a71d-b18f3ae4d1c7` · 27 Dec 2026, 10:27:25 AEDT · Nursing/diploma links under COORD-S1 09:24; 29 live F1 link gaps. One provider at a time.

## FC-105 · 27 Dec 2026, 10:31:37 AEDT · Victoria University Melbourne nursing/diploma links

- 29 exact F1 canonical gaps verified and recorded; 28 blank on both feeds, one wrong Sydney link live on both. $0, no Admit now gains. Both SQL reports ran; 33 AU53 reader exceptions. Exact F1 scope has 48 canonical gaps across 110 courses. The dashboard's 47/111 uses another selection.
- **P0 · 0101340 · COORD-S1 / S1-Build**: both feeds show the Sydney 113431D URL from active link row `beb71375-58ac-4838-8ad2-11eda9a5ac1a`; Melbourne 0101340 canonical URL is blank. Live checker passes the wrong Sydney URL with `printed_other=true` and rejects the signed joint Melbourne source `781cbab7-eb4a-412a-b4f5-34c2e4bfeb74` as `shared_page`. Curator `admin_course_link_edit(remove)` is the scoped removal route, then verify both feeds and retain the lock until corrected proof can be used; #2603/release 285 §1 owns the replacement gate. No URL was substituted.
- Victoria University 2027 rows 441–470 and AU53 J14 verified. [Exact proof and dispositions](../../universities/bac82321-victoria-university.md). Victoria test-set link slice complete for reporting. Next priority is Federation's eight exact F1 link gaps.

RESTART LINE: Victoria University Melbourne | nursing/diploma official links | no new draft | 29 stored refind previews; 0101340 guard and signed df6c57be/76cf85f7 | COORD curator removal of Sydney link and #2603 proof for the shared Melbourne page | verify the exact wrong link withdrawal on both feeds when recorded; continue Federation's eight exact F1 link gaps

HANDED-ON · S3-FieldConfig · Victoria University Melbourne F1 link slice · 27 Dec 2026, 10:34:03 AEDT · 29 dispositions verified in FC-105. COORD-S1 holds curator action on 0101340; #2603 owns the shared-page correction. The rest of the university remains open.

CLAIM · S3-FieldConfig · Federation University Australia · `9cc8ef21-52ec-4c18-849a-598ba1072459` · 27 Dec 2026, 10:34:03 AEDT · Eight live F1 nursing/diploma link gaps under COORD-S1 09:24 order.

## FC-106 · 27 Dec 2026, 10:35:55 AEDT · Federation nursing/diploma F1 links

- Eight gap dispositions verified across the catalogue, Website and Zoho. Six need an exact current source. The 2027 singleton CRICOS pages for 072732A/BC2 and 109400A/GN1 are signed by `4a066a37`, but both are refused by the generic `/program` path rule. COORD-S1 has the two exact URLs for scoped qualification. No rebind or admission.
- Negative control for #2603: GN1’s old Health pin 393b0fb5 prints 121313K and returns identity_proof/pass with printed_other=true and names_course=false. Neither this URL nor another official URL is present in the two Federation feeds for 109400A. Victoria 0101340 still needs Curator action on its wrong live link.
- Register rows 413–421 / AU53 J19 verified. [Federation exact proof](../../universities/9cc8ef21-federation.md). This completes the first disposition pass for Federation’s F1 link slice. Next is CQU's seven; the stored-only triage found six unproved and CM35 105924E ambiguous.

RESTART LINE: Federation University Australia | F1 nursing/diploma official links | no new draft | signed production job 4a066a37, BC2 b154a041 and GN1 487adde6; refind and binder previews | COORD-S1 exact provider-scoped handbook decision, 0101340 Victoria curator removal and #2603 | progress CQU’s seven F1 gaps; prove CM35 105924E edition and route before Admit now

HANDED-ON · S3-FieldConfig · Federation University Australia F1 link slice · 27 Dec 2026, 10:37:51 AEDT · FC-106 dispositions complete. Exact GN1 and BC2 handbook guards with COORD-S1 for a provider-scoped decision.

CLAIM · S3-FieldConfig · Central Queensland University · `f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6` · 27 Dec 2026, 10:37:51 AEDT · Seven current F1 link gaps, including the 09:59 direction on 020827B.

## FC-107 · 27 Dec 2026, 10:39:43 AEDT · CQU nursing/diploma official links

- Seven current F1 catalogue gaps checked. Six were blank on both feeds. **020827B** still publishes CL91 via active `official_course` row `097f531e-7199-429c-9066-9ef9cdb0f382`; canonical course URL is null. Website and Zoho both returned [the CL91 address](https://www.cqu.edu.au/courses/cl91/bachelor-of-nursing). Its [correctly labelled international view](https://www.cqu.edu.au/courses/cl91/bachelor-of-nursing?audience=INTERNATIONAL) `491f0f68-04c1-416b-8c4e-67fd0f7e05c5`, signed `6d25dcaa-3900-4aad-bf71-b31f3bceaacf`, gives the singleton **102338C**, as confirmed in COORD-S1 09:59(b). That exact removal is already directed. `admin_course_link_edit(remove)` requires an authenticated Curator, and the connector session has no authenticated identity. COORD-S1/S1-UniAdmit own that exact governed removal and read-back; no parent/admission fallback was used.
- CM35 exact codes on two 2026 displayed copies, effective handbook version range 2026–2029, no proved 2027 international offering. Four exit awards and one possible aviation exit need the existing registry owner; no subject or parent link used.
- CQU 2027 rows 228–235 and AU53 J35 verified. Zero writes, gains or credits. [Exact evidence](../../universities/f02d9d9b-cqu.md).

RESTART LINE: Central Queensland University | F1 nursing/diploma official links | no new draft | 020827B active wrong link 097f531e, signed 6d25dcaa; CM35 e369bb29/b5fc57bb | COORD/S1-UniAdmit authenticated curator removal, CM35 current international offering, existing registry reviews | verify exact link removal when published, continue the two CSU and two Victoria Sydney/Brisbane F1 links

HANDED-ON · S3-FieldConfig · CQU F1 link slice · 27 Dec 2026, 10:41:33 AEDT · FC-107 dispositions complete. Exact 020827B removal with authorised Curator; CM35 still needs current international offer proof.

CLAIM · S3-FieldConfig · Charles Sturt University · `f34fae5e-b5b9-4c82-a6ca-44bf0803020e` · 27 Dec 2026, 10:41:33 AEDT · Two remaining CSU F1 link gaps under COORD-S1 09:24.

HANDED-ON · S3-FieldConfig · Charles Sturt University F1 link slice · 27 Dec 2026, 10:42:56 AEDT · Both dispositions prepared. 010599C international URL waits on existing review 71cd131b; 107934J lacks an exact own programme page.

CLAIM · S3-FieldConfig · Victoria University Sydney/Brisbane · `0f5373c8-d724-4303-9267-739530a5ce53` · 27 Dec 2026, 10:42:56 AEDT · Final two F1 nursing/diploma link gaps.

## FC-108 and FC-109 · 27 Dec 2026, 10:43:44 AEDT · F1 official link disposition pass complete

- 48 blank canonical F1 links across 110 active cases reviewed: Melbourne 29, Federation 8, CQU 7, Charles Sturt 2 and Victoria Sydney/Brisbane 2. Both feeds show blank URLs for 45 and expose one link each for 0101340, 020827B and 010599C. Two are proven wrong registrations. The existing CSU general URL awaits its Layer 4 decision on the international page. Each case has a reason and source or next owner in the Sheet; zero new admissions.
- **Charles Sturt**: 010599C retains the general Nursing URL pending Layer 4 `71cd131b`; signed international candidate `97622acd` does not print the exact CRICOS. The 107934J fee-table link opens a different generic award page; no replacement. [CSU evidence](../../universities/f34fae5e-charles-sturt.md).
- **Victoria Sydney/Brisbane**: 096222C and 096938M are blank in both feeds. No exact standalone page proved. [Evidence](../../universities/bac82321-victoria-university.md).
- **Overall standing goal remains open**. Both main reports reran: 33 reader exceptions, 53 coverage rows. For Flinders, older exact 080522M request closed, no newer exact request, no dated 2027 start, fee v43 still draft. No capture, AI or production write during the F1 link review. All five institution tabs and corresponding AU53 notes updated and verified.

HANDED-ON · S3-FieldConfig · F1 link review, all five providers · 27 Dec 2026, 10:43:44 AEDT · Curators and configuration owners retain the exact open cases in FC-105–109; resume Flinders next per FC-104.

RESTART LINE: AU53 F1 nursing/diploma links, then Flinders | official links, 080522M date and v43 fees | no new draft | FC-105 to FC-109, Federation 4a066a37, CSU 0a69a1a4 | Victoria 0101340 and CQU 020827B Curator removals, Federation exact-page decision, CSU 71cd131b, Flinders source routing and independent v43 | verify exact removals and both feeds, then resume Flinders without replay

STARTED 27 Dec 2026, 10:51:13 AEDT · restart · Verify F1 curator and exact-page decisions, then resume Flinders.

## FC-110 · 27 Dec 2026, 10:54:30 AEDT · Flinders release 288 §4 proof and F1 read-back

- **To COORD-S1 and the existing release 288 §4 owner:** 080522M qualification counted as current **read**, with no evidence of a write. Exact live `read_due_v1` returns false/held with qualifying `74da72c7` as last read. Its v45 manifest SHA checks and intake digest matches active v46. C23 source check `165394` uses the same hash as `162400` (pre-qualification). The unchanged routing therefore skips this bound evidence through the due check; the partly-held check waits 24 hours. Request `0f7daafe` remains closed, no newer scoped request and both consumers undated. No replay.
- Victoria `0101340` and CQU `020827B` still expose the wrong sibling links on both feeds; CSU `010599C` Layer 4 pending. Exact removal owners remain as FC-105–109. No write.
- Four Flinders deadline source checks, eight blank existing dates across canonical and both feeds, signed `9bbfa75f/4ffb2ed2`. Register rows 828–832/J17 and lesson verified. Both reports ran, Flinders 477 active with 100/175/298/476 link/fee/dated-intake/deadline gaps. Zero credits or admission.

RESTART LINE: Flinders University | dated intake, annual fees and deadlines | active intakes v46 and fees v41, annual draft v43 | release 288 §4 proof: 74da72c7 same digest, read_due=false/held, exact request 0f7daafe; deadline 9bbfa75f/4ffb2ed2 | S1-Build/S1-UniAdmit authorised 080522M recovery, v43 independent review, F1 Curator decisions | no replay; continue eligible exact Flinders dates and fee proofs, check F1 links when clearance posts.

STARTED 27 Dec 2026, 11:21:05 AEDT · restart · Check the F1 link correction receipts and advance the next cleared Flinders field.

## FC-111 · 27 Dec 2026, 11:30:51 AEDT · Flinders 121503D fee draft and exact link hold

- **HAND-OVER · COORD-S1 / S1-UniAdmit:** cumulative Flinders annual fee **draft v47**, built from active v41 fees and v46 intakes, retains the tested v43 fee changes. Adds a narrow current own-page case for **121503D, 2027 annual international A$47,600**. Existing v43 targets 121227H A$46,400 and 110759D A$45,600 remain in scope. Post-save job `63b12883-401f-4a63-b8cc-3a754916c875` names v47 in its manifest, 18/18 results, 0 failures, 14/14 saved verdicts matched. Replaces active fee v41 and pending v43 only on independent qualification and switch-on. Both feeds still show 121503D’s annual 2026 A$45,400. No fee write or activation.
- **BLOCKER · 121503D current official URL:** identity guard passed on bound copy `bf650078-65ca-450b-8251-739016f067ee`. Exact links-only request `6a089011-1e4d-40c4-9e26-07041ef57a15` settled with `LINK_REPLACED_REJECTED_OR_HELD`, 0 receipts. The current exact URL’s inactive row `b7eec6d6` was superseded in audit event `437071` when the old address was selected. Old address now redirects to the bound own registration and remains on both feeds. COORD-S1 owns the exact governed reactivation decision. No replay.
- Both reports ran, 33 reader exceptions and 53 coverage rows. Flinders 477 active, 100 link, 175 fee, 298 dated-intake and 476 deadline gaps. 080522M stable under the release 288 §4 hold; F1 0101340 and 020827B wrong links remain live pending their named removal routes. Zero Admit now gain and no fresh captures. [Flinders record](../../universities/0a42da16-flinders.md). Register rows 833–835 and AU53 J17 verified.

RESTART LINE: Flinders University | 2027 annual fees and current course link | draft fees v47, active fees v41 and intakes v46 | 63b12883: 14/14 saved case matches; exact link 6a089011 settled held | COORD-S1/S1-UniAdmit independent v47 qualification, exact inactive URL reactivation, release 288 §4 for 080522M | after clearance admit fees for 121503D, 121227H and 110759D individually and verify both feeds

STARTED 27 Dec 2026, 11:52:20 AEDT · restart · Check independent v47 qualification and the exact Flinders link handover, then continue the next eligible field.

## FC-112 · 27 Dec 2026, 11:57:57 AEDT · Flinders exact deadline inventory and intake triage

- Flinders 477 active. 100 link, 175 fee, 298 dated-intake and 476 deadline gaps before and after. Both main reports ran (33 reader exceptions, 53 coverage rows).
- Stored jobs `af7bffc2` and `4937ac02` confirmed 12 exact Engineering and Teaching registrations have no fixed deadline on the bound or newest stored copies and the central international application instructions. All 23 matched 2027 deadline cells remain blank in canonical, Website v3 and Zoho v3. Source-scoped reasons recorded in register rows 836–849 and AU53 J17, verified.
- The 43 extracted dated-intake gaps resolve to 40 different primary codes, two missing primary codes and the already-escalated exact 080522M (release 290 §2). The 063691B own 2027 handbook provides registration and onshore audience, with no commencement term or date. Older fee and course-guide years stay out of commencement proof.
- Existing action owners: independent v47 fee qualification (FC-111), exact 121503D inactive-link decision (FC-111), 080522M no replay (release 290 §2). Both feeds retain 121503D’s old link and 2026 fee. 24 stored reads, zero captures or admissions. [Exact university record](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | exact 2027 fees, links and intakes | fees v47 draft, active fees v41 and intakes v46 | 63b12883 v47; deadline jobs af7bffc2/4937ac02; release 290 §2 for 080522M | independent fees v47 qualification, 121503D link reactivation, 080522M qualified-rule due fix | verify qualification, receipts and both feeds; continue other exact links/fees and seek own-course commencement evidence for 063691B and shared programme blocks

## FC-113 · 27 Dec 2026, 12:06:00 AEDT · HAND-OVER to COORD-S1 · Flinders descriptions

- Review the provider-specific `mapping.description` draft in the [Flinders university record](../../universities/0a42da16-flinders.md). Job `e7a7df67-d16e-4c6b-b3c0-9412d6ca458d` on `ab625ae58695` produced 10/10 results: five exact missing descriptions (002633F, 002701K, 005195K, 0100840, 019222G); one repeated own copy; central page, shared award, duration conflict and unchanged controls passed. Current signed identity jobs `8b878a1a` and `ab946387`.
- **Route unavailable for admission:** no description module switch pointer, and description Admit now remains B6. The tested field block is ready for independent qualification and eventual incorporation. The fee v47 review, 121503D link hold and release 290 §2 proceed separately on their established keys.
- Description coverage stays 215 of 477; the five remain blank on both feeds. Register rows 850–855 and AU53 J17 exact; zero admissions or capture. FC-112 deadline disposition remains logged.

RESTART LINE: Flinders University | official links, 2027 fees and descriptions | fee draft v47, description mapping trial in FC-113 | 63b12883 fee; e7a7df67 description 10/10; 4937ac02 deadlines | COORD-S1 independent fee and description qualification, 121503D governed link decision, B6 description delivery, release 290 §2 for 080522M | verify activation and receipts, work exact own-course commencement and remaining available primary fields

STARTED 27 Dec 2026, 12:26:19 AEDT · restart · Check Flinders v47 qualification, exact admissions and link decisions.

## FC-114 · 27 Dec 2026, 12:36:34 AEDT · Flinders graduate-entry Medicine publication and exact commencement checks

- **P0 · COORD-S1 · 077675J:** the active canonical and Website/Zoho URL is the school-leaver path from replacement receipt `444877`. Its signed combined page identifies 077675J as the medical component. Correct four-year graduate-entry copy `26842f7b-3b7f-41ce-a9c7-02290672e36c` is signed and bound, job `247e829a-d912-4b02-820c-933bb64fd079`. The exact correct link row `071c9ef9-3790-4737-a4f9-a1a12a6c5fd5` is inactive, and its normal admit guard returns `superseded`. The available receipt reversal refuses the historical `reverse.restore` shape. Request the exact governed publication correction to the graduate-entry URL. No link replay, curator mutation or fee withdrawal. Keep separate 121289E and the retained tuition rows.
- Audited 49 still-published replacements since 19 Dec. Signed the 28 previously unsigned copies with `3a4dd233-bf7e-4664-adba-a5d0a314fae9` (28/28, no failures). All 49 have their own code token. Two shared pages, one erroneous pathway (MD), one distinct titled Master of Business (Research) section with its own 058780K code. Keep the latter as a control.
- **Dates:** exact 077675J active read `acbf936c-fe18-4bc8-a40d-e80b649c7cf4` returns no dated intake. The own page gives February/start-month context. The enrolment opening date is a separate field. 063691B current Handbook prints 2026 teach-out for onshore international and active domestic. Exact 2027 MPRM `6cac3a36-50d7-4080-8504-a625c20b8330` / `74e4dbba-7616-4c15-9157-fdab4e520f2a` proves an active onshore 119403D offer, without a day-level commencement; the marketing page gives March and October. Keep internal-transfer dates and 119404C's published day out of 119403D.
- Both baseline SQL reports ran. 33 AU53 reader exceptions, 53 coverage rows, Flinders 477 active and 100/175/298/476 link/fee/dated-intake/deadline gaps. Fee v47 awaits S3-FieldConfig-2 after Tasmania; 080522M still waiting on release 290 §2. Both capture windows closed, one Firecrawl credit, no AI or Admit now gain. Register rows 856–860 and AU53 J17 verified. [Flinders record](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | graduate-entry official link, annual tuition and dated intakes | fees v47 draft; active fees v41 and intakes v46 | 077675J 247e829a/acbf936c; receipt 444877; 119403D 74e4dbba; 49-link audit 3a4dd233 | COORD-S1 exact published-link correction, S3-FieldConfig-2 v47 qualification, 080522M release 290 §2 | verify the MD link on both feeds after governed correction; admit only cleared exact fees, then continue date evidence

STARTED 27 Dec 2026, 12:48:33 AEDT · restart · Read back the Flinders graduate-entry Medicine link decision, fee qualification and next exact source.

## FC-115 · 27 Dec 2026, 12:56:44 AEDT · COORD-S1 independent link and intake review

- **Three wrong public links** 011341K (444878), 023592C (437066), 116863M (444859) all now redirect to distinct 121291M/121292K. Current signed redirect `4e463de6`, job `f7797625`. Exact 2027 Handbook copies `2b815e83`, `44f57c20`, `b989f250` show teach-out. Both consumers publish the old address. Please route exact link dispositions under the governed authority; no replacement was selected.
- **023592C** currently delivers two dated 2027 starts on both feeds (1 Mar, 26 Jul; receipts 146516/146517). Exact 2027 Handbook `44f57c20` shows domestic teach-out only, and the two starts cite old shared `ee3e9b93`. Independent start-row review requested. Two A$46,300 fees are exact-code schedule matches (job `1696a483`); offering scope is a separate question.
- Fee source triage: 14 gaps on 13 stored pages, `e2792afe`. Coverage before/after across 477 Flinders courses: 100 links, 175 fees, 298 dated-intake, 476 deadline gaps. Both reports ran (32 reader exceptions, 53 coverage rows). Register 861–878/J17 verified. Five Firecrawl credits, zero admissions.
- FC-111 v47 independent HOLD received. Continue the isolated fees for 121503D and 110759D after removing the ambiguous 121227H branch. 077675J remains with the previously assigned governed owner. [Full evidence](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | three Health Administration link redirects and two 023592C starts, then annual fees | fee v47 held for 121227H audience; v41 active | f7797625 redirect/Handbook, e2792afe fee inventory, 1696a483 fee control | COORD-S1 exact link and 023592C starts review; S3-FieldConfig-2 fee qualification | prepare separate scoped fee draft for 121503D and 110759D, hold 121227H, then verify exact receipts and both feeds

## FC-116 · 27 Dec 2026, 13:00:27 AEDT · HAND-OVER to COORD-S1 and S3-FieldConfig-2 · Flinders fees v48

- Rebased the author correction after the 12:49 independent HOLD. **Draft v48** keeps supported annual 2027 values **121503D A$47,600 and 110759D A$45,600**. **121227H stays empty** until a signed exact international price label or schedule row resolves the two FFP prices.
- `bb673775-64af-417d-a703-454cb8df6296` proves the saved v48 manifest on `ab625ae58695`: 18 results, 14/14 registered case verdicts, intake digest identical to v46. Pre-save container read `021b8c8d` provided the signed results reused in the post-save job. Please independently qualify fees v48 and activate that field only on PASS. Fee v41 stays active meanwhile. No admissions.
- Verified register rows 879–882, AU53 J17 and both APIs. FC-115 exact redirect and 023592C date cases are still with COORD-S1. [Proof](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | 2027 annual fees, legacy Health Administration links and 023592C starts | v48 fees draft, v41 fees and v46 intakes active | bb673775 14/14 cases; f7797625/1696a483 redirect and fee proofs | independent v48 qualification, COORD-S1 review of FC-115 exact rows, 077675J governed correction and 080522M release 290 §2 | verify qualified v48 and exact fee receipts on both feeds, then continue 121227H audience-specific source checks and other eligible fields

STARTED 27 Dec 2026, 13:23:46 AEDT · restart · Check Flinders fee qualification, published link correction and the next eligible field.

## FC-117 · 27 Dec 2026, 13:31:21 AEDT · Flinders audience proof and dated-intake triage

- **BLOCKER · engine · S1-Build via COORD-S1 · 121227H.** The [own course page](https://www.flinders.edu.au/study/courses/master-business-analytics) shows the exact CRICOS and 2027 annual indicative A$46,400 FFP in the selected international City view. Live markup places this in `.annual_fees .contents.international_content_marker`; the A$26,800 FFP and A$4,908 CSP are marked domestic. The governed toggle capture stored `828eea1f-7e4f-479c-9784-858ea66389c7` (SHA-256 `831a5fa541376652f3499d69d9284f87f227e9140ead8a808dad444b711785b5`). Signed `page_text_v1` job `878e53db-de97-4527-96c8-dd547c23cb1d` on `ab625ae58695` keeps the exact CRICOS but flattens both fee panels without their association to audience. Please confirm whether the stored HTML retains the markers and provide an existing route to preserve that association in the signed read or a scoped reader change. Hold 121227H. v48 remains with S3-FieldConfig-2 under COORD-S1 13:24 (b). No admission.
- 42 dated-intake extraction gaps reviewed: 39 have another primary code (20 list the target among several codes), two lack a primary code and report only month names, and one exact dated case `080522M` remains held at release 290 §2. COORD-S1 13:24 routes the three FC-115 redirects to release 289 §2/295 §1, keeps 077675J's published link pending the release 295 §2 read-only check, and assigns 023592C's two starts to S1-Acceptance before any withdrawal.
- Both AU53 reports ran. Reader report: 32 exceptions. Flinders: 477 active, 100 official link, 175 fee, 298 dated intake and 476 deadline gaps. Register Flinders 2027 A883:L885 and AU53 J17 read back exactly. One Firecrawl credit (40,705→40,704), both windows closed, zero AI, zero gains. [Evidence](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | 2027 annual fees and dated intakes | v48 fee draft; fees v41 and intakes v46 active | bb673775 14/14; 878e53db signed 121227H | independent v48 review, signed audience markup for 121227H, release 290 §2 for 080522M, release 295 links and 023592C start review | verify v48 and exact receipts on Website and Zoho, then test signed audience proof and continue the next eligible field

STARTED 27 Dec 2026, 13:45:25 AEDT · restart · Verify the latest Flinders fee qualification, admitted values and held links.

## FC-118 · 27 Dec 2026, 13:51:51 AEDT · Flinders fees v49 · two verified admissions

- Exact fees-only request `64ae2bd8-c970-482c-ae21-78000b078e4b`, cycle `e4fe0e54`, signed job `d0c3fec9`: **110759D A$45,600 annual 2027** and **121503D A$47,600 annual 2027**. Write ledger `3caf221f`/`1b8b618b`, revision 1798339803154 acknowledged 2/2. Website v3 and Zoho v3 both show the exact annual figures. Flinders fee gaps **175→173** across 477 courses. Two runs of the status/coverage read found 32 reader exceptions and 53 university rows. No Firecrawl or AI use.
- **FC-117 proof update, existing blocker:** the signed stored HTML does retain audience scoping: `ad207bab` reads the exact 121227H A$46,400 international amount with audience/year checks PASS, annual basis FAIL because the quote excludes the enclosing annual heading. Generic scope suppresses two established positives and reads one ambiguous MHML fee. No new config, no admission for 121227H.
- FC-115 and FC-114 governed link/start holds still visible. Register 886–889/J17 verified. Request wrapper still running at last status read, with both underlying writes/publish confirmations already verified. [Evidence](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | 2027 annual fees and remaining exact link and intake holds | active fees v49 (from v48) and intakes v46 | d0c3fec9 wrote two and both feeds verified; ad207bab isolates 121227H price but fails basis | release 289 §2/295 links, 023592C independent start review, release 290 §2 for 080522M, 121227H signed period with audience | read back settlement of 64ae2bd8 without replay, then continue eligible source work

FC-118 follow-up · 27 Dec 2026, 13:54:08 AEDT · Request `64ae2bd8` still reports phase read after the two writer receipts and v3 publication acknowledgements. The child run `2f12faa6` remains at admit and its fees burst `f81e02a2` has 3 pending scope entries on the two courses already written (121503D twice and 110759D once; 51 delivered, 358 handed over). C23 passed with 2/2 under cycle `e4fe0e54`. Existing AdmitNow-AdmitStepOutcomes owner can check why settlement is waiting. No repeated request.

RESTART LINE: Flinders University | 2027 annual fees and remaining exact link and intake holds | active fees v49 (from v48) and intakes v46 | d0c3fec9 wrote two and both feeds verified; ad207bab isolates 121227H price but fails basis | release 289 §2/295 links, 023592C independent start review, release 290 §2 for 080522M, 121227H signed period with audience | read back settlement of 64ae2bd8 without replay, then continue eligible source work

STARTED 27 Dec 2026, 14:28:22 AEDT · restart · Verify Flinders admission settlement and continue the next eligible source and field.

## FC-119 · 27 Dec 2026, 14:35:09 AEDT · Flinders settled fee request, withdrawal readback and exact delivery scope

- Exact fee request `64ae2bd8-c970-482c-ae21-78000b078e4b` settled at **14:07:00 AEDT**. Status reports 2 filled, 2 receipts, 0 held and 0 failed for the two requested course UUIDs. Child `2f12faa6` ended at 14:06:00. Fee burst `f81e02a2` has no pending members (53 delivered, 359 handed over). The original write ledger was 13:50:01, roughly 17 minutes before the controller settled. Website and Zoho read A$45,600 annual 2027 for 110759D and A$47,600 annual 2027 for 121503D. These are FC-118 admissions. No replay. Release 297 §4 has the delayed-settlement observation.
- COORD-S1's eight intake withdrawals `460780–460787` are reflected in catalogue and both feeds for **011341K, 023592C and 116863M**. Two rows were dated (023592C, 1 March and 26 July 2027) and six were undated. Both feeds return empty intakes for all three. All remain active and both feeds still return the legacy redirecting address. Release 289 §2 / 295 §1 owns those links. 077675J remains under 295 §2. 080522M still shows February without a teaching day in both APIs and holds under release 290 §2.
- Flinders reports 477 active, 100 official-link, 173 fee, 299 dated-intake, 476 deadline, 52 English, 289 entry, 262 description, 1 campus and 85 course delivery gaps (0 duration). The AU53 reports returned 32 reader exceptions and 53 universities. Flinders 2027 A890:L894 and AU53 J17 verified. Flinders entry 2027 read through row 2037. Zero new admissions, Firecrawl and AI.
- **Delivery · 121094E, Bachelor of Occupational Therapy (Honours).** Exact 2027 Handbook `e29000b8-4482-4700-8fd0-617dadecbef4`, signed `367f4a1f-8ef9-4c1c-813b-e37f7425e212`, SHA-256 `6eff16e05d5272b3e8d30102ccfbc6c8427d9b4ec04576c27e2b30433e4a458f`, prints active onshore international in-person modes at Bedford Park and Flinders City Campus. Online learning appears in notes for the three domestic regional rows. Raw fields job `ccc719f0` returns both on_campus and online. `d74_delivery_proofs_from_candidates_v1` returns no row for that job and the provider's `d74_authorised_scope_v1(...,'delivery')` has no scope. Website and Zoho already project on_campus from retained campus mode for all seven reviewed courses. Request the exact offering-audience delivery proof and authorised preview route for 121094E only. Course-level fields remain blank. [Official Handbook](https://handbook.flinders.edu.au/courses/2027/BOTH)
- See the [university record](../../universities/0a42da16-flinders.md) for the six remaining delivery controls, unresolved shared fees and sole campus gap.

RESTART LINE: Flinders University | 2027 fees, delivery and remaining exact link/intake holds | active fees v49 and intakes v46 | 64ae2bd8 settled 2/2; 44509758 signed 4/4; 367f4a1f proves 121094E onshore modes | typed delivery scope for 121094E, release 289 §2/295 links, release 290 §2 for 080522M, 121227H signed annual basis and Academy PDF period | trace exact delivery proof and the next eligible stored course source

STARTED 27 Dec 2026, 14:52:51 AEDT · restart · Read back the Flinders fee settlement and continue the highest eligible source.

## FC-120 · 27 Dec 2026, 14:58:22 AEDT · HAND-OVER to COORD-S1 · Three Flinders delivery proofs

- **Independent review requested for provider drafts 79/80 and exact delivery scope.** Signed overlay `598dbba5-2578-4ff7-bc9e-20fcc32adb53` has 13/13 results, 7 portable on-campus positives and 6 expected empty. The protected preview returns **AUTHORISED_SCOPE_MISSING** on 119703C, 121094E and 121226J and **FIELD_ALREADY_FILLED** on four retained controls. Both APIs already project on-campus for the three. Scope only these three course UUIDs in the [university record](../../universities/0a42da16-flinders.md), after independent review. No author activation.
- **114041K campus:** exact GCVELEFP 2027 variant capture `b0c05d17` gave HTTP 404/no evidence, as the base variant had earlier. Both windows closed, zero credits. Keep source hold.
- Both reports reran, 32 reader exceptions and 53 coverage rows. Flinders 85 course-level delivery gaps and 1 campus gap. No new admissions. Register 895–899 and AU53 J17 verified. Existing fee request remains settled.

RESTART LINE: Flinders University | delivery, sole campus gap and held fees/start keys | delivery drafts 79/80; fees v49 and intakes v46 active | 598dbba5 13/13, seven positives, exact three AUTHORISED_SCOPE_MISSING; b0c05d17 404 | independent review plus exact authorised delivery scope for 119703C, 121094E, 121226J; release 289 §2/295 links, release 290 §2 080522M and 121227H signed fee basis | verify the three-course scope and receipts once cleared, then continue other eligible sources

STARTED 27 Dec 2026, 15:29:13 AEDT · restart · Verify the Flinders delivery review and scoped proof. Continue the next eligible field.

## FC-121 · 27 Dec 2026, 15:34:57 AEDT · Flinders delivery readback and two exact deadline provenance cases

- **Exact deadline provenance · COORD-S1 independent review.** Two active Flinders February intake rows with `intake_year=null` publish the same 28 September 2026 deadline on Website and Zoho. 051844M uses row `1c9f54af-67ec-4248-88cf-cc02e8d2b79b` and old source `adefe320-984e-4e78-888e-6300f019d693` signed `b03c92a0-446b-4288-b6d4-706272743919`. 0100912 uses row `c601ca3a-e1f4-4acf-bc3c-448a4990f56c` and old source `93ebcfec-3292-48dc-9c71-fc5f6c8ca0f1` signed `832fcb99-0c8e-4392-9173-a8952ecac68b`. Both exact-code source copies place the date in the domestic application block. The separately signed [2027 International Psychology guide](https://www.flinders.edu.au/content/dam/documents/study/international/apply/pg-psychology-app-guide-international.pdf) `3d849576/29504b36` prints the same closing day for both programmes. It does not give evidence lineage to either legacy row. For 051844M the companion binding is false and no dated canonical 2027 intake exists. For 0100912 the separate dated 2027 Semester 1 row (1 March, evidence `5be93c47`) is distinct. Please assess only the two legacy February rows. No withdrawal, rewrite or duplicate request.
- **Delivery FC-120.** Followed COORD-S1 15:30 (d). S1-Acceptance reviews drafts 79/80 before COORD-S1 authorises scope. Existing read-only preview `598dbba5` still returns `AUTHORISED_SCOPE_MISSING` for precisely 119703C, 121094E and 121226J and `FIELD_ALREADY_FILLED` on four controls. The three canonical fields remain null. Website and Zoho project `on_campus`. No change to scope or activation.
- Both mandatory reports ran. 32 reader exceptions and 53 coverage rows. Flinders 477 active, 100 official-link gaps, 173 fees, 299 dated intakes, 476 deadlines, 52 English, 289 entry, 262 description, 1 campus and 85 course-level delivery. Flinders 2027 A900:L905 and AU53 J17 verified. Flinders entry tab read through 2037. Two exact stored page reads, 2/2 OK on `ab625ae58695`, zero Firecrawl or AI. Zero admissions.
- [University record](../../universities/0a42da16-flinders.md) carries the deadline scan and remaining unbound source inventory.

RESTART LINE: Flinders University | delivery, published deadline provenance and link-source holds | delivery drafts 79/80, fees v49, intakes v46 | 598dbba5 protected preview, b03c92a0 and 832fcb99 sign the legacy deadline sources | S1-Acceptance delivery review and COORD scope, 051844M/0100912 legacy deadline disposition, release 289 §2/295 links and 290 §2 080522M | verify exact delivery scope and receipts when cleared and continue eligible source recovery

STARTED 27 Dec 2026, 15:53:02 AEDT · restart · Check Flinders delivery and deadline review, then continue source recovery.

## FC-122 · 27 Dec 2026, 16:02:18 AEDT · Flinders exact 2027 link successors for existing review

- **096844F:** 2027 CCRHIR copy `08b2c7ff` is signed `37438f21/b5a38513`, exact singleton, active onshore international and identity PASS. Refind dry-run returns `would_rebind`. The pending `official_course_link` item `b5ed2758-d2ad-4f30-96df-aa5dba12e937` still cites the former shared evidence. Take the new source into that existing review. Current 2026 BCRIMHBIRPS address reads back on Website v3 and Zoho v3.
- **119701E and 119715K:** new exact active international copies `c21bab1a` CCRIR and `7d8c80b4` CIRAR pass the identity route with current signed source. Refind returns `already_proven` because the old 2026 bindings are manual, despite no standalone URL lock. Same-address copy refresh cannot change either slug. These two exact links need the existing guarded manual-binding review. Website v3 and Zoho v3 read the old 2026 addresses. No manual binding was altered.
- **Release 299 §3 Flinders sample:** `course_page_refind_v1(...,false)` exposed the first gate. Nine strictly newer exact-address copies were tested on `9d4d3333`: five printed other codes, two had no code, one re-captured the 2022 Nursing edition, and one MBA code is shared across Finance and HR. None supplies a safe newer binding on its own. 088952B signed 2027 MNGCR `032036b8/67a60f45/8965867c` is a shell; both stored copies of the 2027 commencing fee schedule lack the registration. No source-supported close or replacement inferred.
- 477 active, 100 official links / 173 fees / 299 dated intakes / 476 deadlines / 52 English / 289 entry / 262 description / 1 campus / 85 delivery gaps before and after. 32 AU53 reader exceptions, coverage 53. Delivery drafts 79/80 still unreviewed. Flinders 2027 A906:L918 and AU53 J17 exact readback passed, latest entry rows read. Zero admissions, Firecrawl and AI. [University record](../../universities/0a42da16-flinders.md) and [lesson](../../LESSONS-FIELD-CONFIG.md).

RESTART LINE: Flinders University | 2027 Handbook link replacements and delivery review | delivery drafts 79/80, fees v49, intakes v46 | 9d4d3333 address controls; 37438f21 three exact successor links | 096844F existing b5ed2758; 119701E and 119715K manual-binding decision; S1-Acceptance delivery scope | read COORD decisions and continue exact stored source recovery

STARTED 27 Dec 2026, 16:20:43 AEDT · restart · Check Flinders review decisions and continue the next eligible field.

## FC-123 · 27 Dec 2026, 16:24:22 AEDT · Flinders official-link evidence and 3D Assets source check

- **BLOCKER · 096844F · existing Layer 4 link review.** `b5ed2758-d2ad-4f30-96df-aa5dba12e937` remains pending and still proposes the shared tuition PDF, evidence `b4ad6ab8-b251-4971-929c-591852eabc52`. The source candidate that passed identity is the exact signed 2027 [CCRHIR Handbook page](https://handbook.flinders.edu.au/courses/2027/CCRHIR) `08b2c7ff`, signed `37438f21/b5a38513`. The live exact-item acceptance preview `layer4_course_link_accept_check_v1` returned no eligible row. Live `layer4_course_link_apply_impl` takes an edited URL but inserts the review item's existing evidence ID and leaves any existing link evidence unchanged on a URL conflict. That route alone cannot prove lineage to the exact successor. COORD-S1: carry `08b2c7ff` into the existing review using an authorised exact-source correction route. Keep the existing decision pending. Both feeds show the 2026 URL and no row was written.
- **119701E and 119715K.** Catalogue and both consumer feeds still carry older manual URLs. Active official links `9ee3eccf` and `ea82e091` have null evidence IDs. Neither course has an existing official-link Layer 4 item in the exact entity check. FC-122's two signed 2027 successors remain available for guarded manual review. No link override or duplicate item created.
- **114012D (3D Assets).** Found Flinders' historical 2024 City Handbook slug GCVEDAFP. A single governed direct-first attempt at the same slug for 2027, crawl `b6a9ac1c-80fb-4e22-b608-4e73accc37ab`, returned `FIRECRAWL_NOT_ACCEPTED_404; DIRECT_HTTP_404`, no stored evidence. The course stays unbound. One actual Firecrawl credit (40,689→40,688) from the child; child and parent closed. Zero AI.
- Delivery preview `598dbba5` still refuses the same three with `AUTHORISED_SCOPE_MISSING`, with four retained controls. COORD-S1 15:30 requires independent review first. The two exact 051844M and 0100912 legacy deadline rows remain active. Both AU53 reports ran. Reader exceptions 32, coverage 53. Flinders 477 active with gaps of 100 official links, 173 fees, 299 dated starts, 476 deadlines, 1 campus and 85 delivery. Flinders 2027 A919:L922 and AU53 J17 verified. Entry register read through 2100. Zero admissions.
- [University record](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | official link evidence and delivery review | delivery drafts 79/80, fees v49, intakes v46 | 37438f21 signed CCRHIR; Layer 4 b5ed2758 still pins b4ad6ab8; b6a9ac1c 2027 GCVEDAFP 404 | exact-evidence correction route for 096844F; manual review 119701E/119715K; S1-Acceptance and COORD delivery scope | verify authorised link rebind, signed lineage and both feeds when cleared, then continue stored source recovery

STARTED 27 Dec 2026, 16:52:28 AEDT · restart · Check Flinders exact link and delivery decisions, then advance the next eligible stored source.

## FC-124 · 27 Dec 2026, 16:57:53 AEDT · Flinders exact delivery apply gate and Layer 4 evidence

- **COORD-S1 16:30 (h), delivery:** independent PASS allows the three keys only. Draft proof `598dbba5` is not writable: `d74_job_mapping_qualified_v1=false`, `d74_proof_source_v1=rules_changed`. A fresh live-config read `e2d49c5a` is qualified and finished 3/3 but returned zero governed candidates. 119703C and 121226J read empty and 121094E reads raw on_campus plus online; both consumers show on_campus for all three. Opening the approved scope alone cannot fix either result. Drafts 79/80 stayed drafts. No scope change, batch or receipt. Need a current qualified proof for exactly these keys before the approved batch.
- **Online control:** signed Flinders Online FAQ `3988c521/8eeb4e0e` contains conflicting offshore eligibility statements. In bounded signed 2027 Handbook sampling, all 33 active onshore rows among 49 inspected were In person; domestic online rows remained separate. The FAQ cannot supply a course-level online positive. Source in [university record](../../universities/0a42da16-flinders.md).
- **Existing Layer 4:** 096844F `b5ed2758` → `08b2c7ff`, 106667J `c796e141` → `0257edbf`, 119704B `8ad333e7` → `3c502f99`. All three successor identity checks PASS. All pending reviews still cite shared fee PDF `b4ad6ab8` and acceptance previews return no eligible row. Carry exact evidence into the existing items through an authorised route. Both feeds continue to return the prior links. The lane left the two manual bindings as directed.
- 477 active, 100 link and 85 delivery gaps before/after. Reader exceptions 32, university coverage 53. Sheet A923:L930 and AU53 J17 exact readback passed; latest entry rows read. Zero admissions and AI. One Firecrawl credit (40,688→40,687), both windows closed.

RESTART LINE: Flinders University | delivery writer gate and exact official-link evidence | draft 79/80; fees v49 and intakes v46 active | 598dbba5 and e2d49c5a; FAQ 8eeb4e0e | writer-eligible delivery proof for 119703C/121094E/121226J; exact-source Layer 4 route for 096844F/106667J/119704B | verify COORD decisions and continue eligible Flinders evidence

STARTED 27 Dec 2026, 17:27:23 AEDT · restart · Verify the latest Flinders link and delivery decisions and advance the next eligible source.

## FC-125 · 27 Dec 2026, 17:31:27 AEDT · Flinders delivery offering scope and COORD-S1 decisions

- **COORD-S1 17:30 (f): delivery batch stays held.** Prior approval is for 119703C, 121094E and 121226J only. Qualified live rules job `e2d49c5a` remains at zero governed candidates. Existing overlay proof `598dbba5` is unqualified. Canonical course-level mode remains null on all three and Website/Zoho both project on-campus from the campus rows. Open the scoped batch only when the qualified job contains the three exact keys.
- **New delivery control, signed `4710b5e2-303c-4c51-b859-c49cb7535f9f` (2/2).** [GCLMHWWCOS 2027 Handbook](https://handbook.flinders.edu.au/courses/2027/GCLMHWWCOS) `17023d56-e1f5-40c6-8a69-a428447e6733` prints an active Offshore international Singapore offer with Online plus placement/intensive and Singapore-specific eligibility. No CRICOS appears. `course_page_check_v1` returns unproven for AU 113437J. Its own exact marketing copy `e3c3faf1-f40d-4747-81a0-6ed66450597e` is signed with 113437J and In person. Canonical and both consumers return on_campus. Keep the offshore offer as an exclusion control for future delivery rules.
- **COORD-S1 17:30 (f): Layer 4.** The pending items for 096844F, 106667J and 119704B still cite the original shared fee PDF. The decision assigns exact successor evidence attachment to Platform Admin item (86), with the existing pending items and the two manual bindings retained. No manual evidence backfill or link write.
- Both AU53 reports ran: 32 reader exceptions and 53 provider coverage rows. Flinders 477 active, 100 link, 173 fee, 299 dated intake, 476 deadline, 53 English, 289 academic-entry, 262 description, one campus and 85 delivery gaps. Register Flinders 2027 A931:L934 and AU53 J17 read back exactly. Entry tab read through row 2124. One Firecrawl credit, zero AI and zero admissions.
- [University record](../../universities/0a42da16-flinders.md) holds the 147-address audit and both signed copies.

RESTART LINE: Flinders University | delivery evidence and official-link review | delivery drafts 79/80, fees v49, intakes v46 | 4710b5e2 signed offshore control; e2d49c5a qualified job has no candidates | exact qualified delivery proof for 119703C/121094E/121226J and item (86) for pending link evidence | verify exact delivery proof after clearance and continue eligible Flinders source recovery

STARTED 27 Dec 2026, 17:52:14 AEDT · restart · Read COORD-S1’s latest Flinders decisions and advance the next eligible field.

## FC-126 · 27 Dec 2026, 18:00:06 AEDT · Flinders annual fees draft v51 for independent qualification

- **121374H: A$47,600 annual international fee, 2027.** The [course page](https://www.flinders.edu.au/study/courses/master-advanced-practice-health-leadership-innovation) shows that fee under Annual Indicative Fees after switching to International. The domestic panel shows A$11,916 CSP. Exact bound singleton copy `d2b644ef` passes all typed fee checks and reports `ROW_VERIFIED` in `371ab10a`. Current Website and Zoho still show regulatory course total A$73,066, and no canonical 2027 fee row exists.
- **Independent review requested for saved fees-only v51**, based on v49. Only `patterns.fee` changes. Saved-version job `ebed3b65-3f4b-4ced-963f-18ffa6057894`, `ab625ae58695`: ten of ten case verdicts match digest `df84b59dc47353140c40d6d4f638a829`. Six unchanged annual positives. 121362A, 121227H and shared MHML stay empty. Activate fees only if the independent reviewer passes it; then exact 121374H through existing admission and consumer verification gates. No author qualification or write. Flinders 173 fee gaps unchanged. [Full evidence](../../universities/0a42da16-flinders.md)
- Both AU53 reports ran (32 reader exceptions, 53 coverage rows). Sheet A935:L938 and AU53 J17 verified; entry read through 2148. No Firecrawl, AI or admissions. FC-125 delivery and item (86) link evidence follow COORD-S1 17:30 (f).

RESTART LINE: Flinders University | 121374H 2027 annual fee | v51 fees draft from v49; intakes v46 | 371ab10a and ebed3b65, ten case matches | independent v51 qualification and fee-only switch-on, then exact admission and feed readback | check COORD-S1 decisions and continue eligible Flinders sources

STARTED 27 Dec 2026, 18:27:46 AEDT · restart · Review Flinders decisions and advance the highest eligible field.

## FC-127 · 27 Dec 2026, 18:35:31 AEDT · Flinders fee v51 exact preflight and independent review

- **COORD-S1 18:30 (c):** independent reviewer S3-FieldConfig-2 before switch-on. Exact scope is **121374H only** following PASS. Author comparison confirms that stripping `patterns.fee` yields identical v49 and v51 objects. Saved job `ebed3b65-3f4b-4ced-963f-18ffa6057894` has 10/10 OK on the intended confirmed build `ab625ae58695`. Ten stored case verdicts match `df84b59dc47353140c40d6d4f638a829`: seven expected value rows (one candidate and six retained controls) and three required-empty rows. Protected D74 fee preview returns exactly one `ROW_VERIFIED` for 121374H, annual international A$47,600, signed bound copy `d2b644ef`. Four retained controls return `FIELD_ALREADY_FILLED`; two comparison-only stored copies are not the active binding. 121362A, 121227H and shared MHML return no fee on this draft. Technical comparisons are not the independent PASS.
- **Activation/admission readiness.** Before review, fee v49 and intake v46 remain active, v51 draft, no active fee Admit now unit. Target `f0e7c079-b5c8-4dd6-a480-ee1ab5068212` is active internationally with exact CRICOS binding. The exact lookup found no pending fee review or matching fee lock. No active canonical 2027 fee. Website and Zoho both show regulatory course total A$73,066. The provider preview permits a stored-only run and estimates 0 capture credits, no open run. That preview is provider-wide. The exact `admit_now` request must use one course UUID with fees only. No provider-wide submission, qualification or switch before the independent approval.
- **Next same-address fee sources.** 128 fee gaps have a current binding. There are 76 strictly newer same-address copies, 42 with current signed text, nine with exact singleton course identity. Two annual 2027 cards remain, already held 121227H (`828eea1f/878e53db`) and 121362A (`aabcc1ac/437925ce`). No new eligible signed fee. A second narrower check found no different-hash, newer unsigned marketing copy among CRICOS-bound gaps. No recapture.
- `READER-STATUS.sql`: 32 exceptions. `FIELD-COVERAGE-ALL.sql`: 53 rows. Flinders 477 active, 100 link, 173 fee, 299 dated intake, 476 deadline, 53 English, 289 academic entry, 262 description, 85 delivery and one campus gap. Flinders 2027 A939:L941 and AU53 J17 exact readback passed. Entry tab read through 2148. Zero admissions, Firecrawl and AI.
- [University record](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | one exact 2027 annual fee | fee draft v51 from v49, intake v46 | ebed3b65 10/10, sole protected ROW_VERIFIED 121374H | S3-FieldConfig-2 independent PASS under COORD 18:30(c) | after PASS qualify and activate fees only, admit 121374H only and verify canonical receipt, Website and Zoho

STARTED 27 Dec 2026, 18:50:55 AEDT · restart · Check the latest Flinders fee admission and advance the next eligible field.

ACTIVATED · 27 Dec 2026, 18:53:45 AEDT · Flinders fees v49 → v52 (draft v51; qualification 699; job ebed3b65, 10/10 on ab625ae58695), following independent S3-FieldConfig-2 PASS 18:41 and COORD-S1 18:30 (c). Intakes v46. Exact 121374H fees-only Admit now request 3f1f931c-42c8-4544-97e5-4ea357d9eca9 started, scope one course. Receipt and both-feed readback pending.

## FC-128 · 27 Dec 2026, 18:57:25 AEDT · Flinders 121374H fee admitted and verified

- Independent S3-FieldConfig-2 PASS at 18:41 and COORD-S1 18:30 (c) applied. Draft v51 qualified as v52 (699), fees v52 activated on `ab625ae58695`, intakes v46.
- Exact fee-only request `3f1f931c-42c8-4544-97e5-4ea357d9eca9` matched one course. Cycle `0775303f` ledger records **121374H A$47,600 annual international 2027**, row `16692dcb-eb35-4c80-af8d-e6061100e54d`, proof `2355a0e7/d2b644ef`, written 18:56:00 AEDT. C23 PASS, publish revision 1798358162468 acknowledged 1/1. Website and Zoho v3 both return provider-current 47,600 annual 2027. Six other fee outputs were out of write scope. The three held controls remain empty (shared MHML spans two registrations).
- **Release 297 §4 matching controller case:** at 18:58:48 AEDT the wrapper still reported phase read, cycle already admitted, and the fees burst `eb2293cc` had one pending key for the same course and three delivered. Publication is already verified. Follow existing request without replay.
- Fee gaps **173→172** of 477. Both mandatory reports ran (32 reader exceptions, 53 providers). Register A942:L949 and J17 exact readback passed; entry through 2148 reviewed. The six 2027 Handbook alternatives for 0100688, 0100838, 060409M, 093524B, 102679D and 107189D lacked CRICOS, an onshore offer and tuition heading on the signed copies. Two fresh stored page-text reads and four reused. Zero Firecrawl and AI. [Evidence](../../universities/0a42da16-flinders.md)

RESTART LINE: Flinders University | fee receipt and next stored sources | fees v52 active, intakes v46 | 121374H 2355a0e7, cycle 0775303f, publish 1798358162468 | exact request 3f1f931c settlement; existing held delivery and links unchanged | read settlement without replay and continue eligible Flinders evidence

FC-128 follow-up · 27 Dec 2026, 19:05:02 AEDT · COORD-S1 19:01 (e) accepted the verified A$47,600 result on both feeds. The underlying cycle ended at 19:00:00 AEDT with the fee burst drained (67 delivered, 360 handed over, zero pending), and the child recorded the admit step at 19:02:01. At 19:04:47 the child was still at stage 7 (validate), and request 3f1f931c remained open and reported read. Same existing request, no replay. COORD-S1 19:01 (b) assigns the undated domestic start c601ca3a (0100912) withdrawal to S1-UniAdmit and retains 1c9f54af (051844M). Both rows were still active at the time of this lane's readback.

RESTART LINE: Flinders University | fee receipt and next stored sources | fees v52 active, intakes v46 | 121374H 2355a0e7, cycle 0775303f, publish 1798358162468 | exact request 3f1f931c settlement; existing held delivery and links unchanged | read settlement without replay and continue eligible Flinders evidence

STARTED 27 Dec 2026, 19:25:27 AEDT · restart · Read the latest Flinders decisions and advance the next authorised field.

## FC-129 · 27 Dec 2026, 19:31:16 AEDT · Flinders settlement and next stored fee cohort

- **FC-128 settlement completed, no replay.** Exact fees-only request `3f1f931c-42c8-4544-97e5-4ea357d9eca9` returned `done` and `settled=true` at 19:12:00 AEDT: one course, one examined, one filled, one receipt, zero failed or held. Six other fee results out of scope. The canonical row `16692dcb-eb35-4c80-af8d-e6061100e54d` is active, annual international A$47,600, 2027 and bound to `d2b644ef`. Website and Zoho both agree. The fee burst `eb2293cc` drained at 19:00 (67 delivered, 360 handed over, zero pending). Settlement followed the 18:56 write by 16 minutes. No additional admission this run. Fees v52, intakes v46.
- **Live fee audience-hold inventory.** 26 open 2027 `READER_NOT_INTERNATIONAL_VIEW` course keys still have no canonical 2027 fee. A further three closed ledger keys also have no canonical 2027 value, so do not count a closed request as a field fill. Eighteen open keys have a current signed result at the expected 2027 or matching marketing address. Of these, two exact-course teach-outs (024773A, 060409M), nine no-code teach-out leads, one exact domestic-only 121752J, and six thin source copies. Eight open keys had no signed match by that address test. No archive, link or fee change. COORD-S1 19:23 (c) keeps 060409M's registry status.
- **Next stored-only cohort.** Job `51a18318-be5f-4c57-bffb-22653dbb1a21` submitted six snapshots for five Science courses: 089663C, 089669G, 089670D, 110756G and 111464M. Five differing marketing copies plus one unsigned older binding. The job had no results at checkpoint. Follow the same job without repeating it. No fresh capture or mapping change, per 19:23 (e).
- **Legacy Psychology rows.** `c601ca3a` on 0100912 remains active at readback and the approved withdrawal is assigned to S1-UniAdmit under 19:01 (b). The retain case `1c9f54af` on 051844M remains active. In both cases catalogue and both feeds agree on the legacy February row, and 0100912's separate dated 2027 admission remains visible.
- Both mandatory reports ran, 32 reader exceptions and 53 coverage rows. Flinders 477 active, gaps 100 links, 172 tuition, 299 dated intakes, 476 deadlines, 54 English, 289 entry, 262 descriptions, one campus and 85 delivery. Register Flinders 2027 A950:L953 and AU53 J17 verified. Entry tab through row 2148. Zero Firecrawl, AI and new admissions.
- [University record](../../universities/0a42da16-flinders.md).

RESTART LINE: Flinders University | settled fee receipt and remaining audience-held fees | fees v52 and intakes v46 active | 3f1f931c settled 1/1; 51a18318 six stored snapshots submitted | signed Science source results, exact delivery proof and item (86) link evidence | read 51a18318 without replay and continue exact evidence only while new mapping versions are held

STARTED 27 Dec 2026, 19:44:30 AEDT · restart · Verify the Flinders fee request and continue the next eligible field.

## FC-130 · 27 Dec 2026, 19:47:48 AEDT · Flinders five Science redirects for existing review and intake receipt readback

- **Releases 289 §2 / 295 §1, exact wrong-registration link review:** 089663C, 089669G, 089670D, 110756G and 111464M are separate active registrations. Their live link addresses route to the general Bachelor of Science **055237B**. Signed job `51a18318` matches this on all five legacy marketing copies. Both feeds still show the legacy URLs. Their active official links use `manual_entry` with no exact attached source. The verifier returns `identity_proof` although its own readback says `printed_own=false` and `printed_codes=["055237B"]`; the manual source is protected by the existing rule. There are no existing official-link review items for these five. Exact link and copy IDs in the [university record](../../universities/0a42da16-flinders.md). Hold fees and refer the links through the existing guarded review. The 2027 A$45,600 for 055237B and 011329F is already active on those registrations.
- **0100912:** authorised domestic February withdrawal **461644** verified in catalogue and both feeds. The separate dated March 2027 start and its deadline are still visible. 051844M's February row remains as directed.
- Flinders 172 fee gaps and 100 blank official links among 477 active. Fee request `3f1f931c` remains settled 1/1. Both AU53 reports reran (32 exceptions, 53 provider rows). Flinders A954:L961 and AU53 J17 verified; entry through 2148 read. Zero new captures, reader jobs, admissions or mapping changes.

RESTART LINE: Flinders University | Science link redirects and fee evidence | fees v52 and intakes v46 active | 51a18318 done 6/6; 0100912 withdrawal 461644 verified | COORD-S1 guarded link review for the five Science registrations; exact 2027 source still needed | continue remaining stored fee and link evidence within cutover instructions

STARTED 27 Dec 2026, 20:28:08 AEDT · restart · Check current COORD-S1 decisions and continue stored Flinders fee and link evidence.

## FC-131 · 27 Dec 2026, 20:32:22 AEDT · Flinders ready-to-admit reconciliation

- **COORD-S1 item (86):** add 048576G pending item `1c8644b4-c2d9-4a6f-837e-79ad853f695e` and signed 2027 HBARCH `2f05de85` / `ddab18a6` (exact code, active onshore international). It has the same shared-PDF lineage problem as 106667J. Rechecked 106667J and 105501F alongside it: exact signed active HBIRPS and paused MCEXP respectively. Three acceptance previews return zero. Exact IDs in the [university record](../../universities/0a42da16-flinders.md).
- **COORD-S1 20:30(d):** the FC-130 five Science links stay pending S1-Build release 313 §4. Verified they have no existing open review under any of the three official-link field codes used in live records.
- All five current fee candidates and the 43-date-shape intake cohort remain held under existing evidence decisions. Only 080522M has a literal day; release 290 §2, no replay. Register A962:L966 and AU53 J17 verified. Both SQL reports ran (32 reader exceptions, 53 providers). No jobs, credit use, new versions or admissions.

RESTART LINE: Flinders University | official links and ready-to-admit reconciliation | fees v52 and intakes v46 active | existing signed jobs ddab18a6/aa5534c6/f9ea282b; 3 link acceptance previews returned zero | exact source attachment (86), Science manual-entry decision release 313 §4, Academy period R271 §5 and 080522M R290 §2 | inspect the next stored link cohort and resolve existing reviews through the authorised route; no replay or new mapping before cutover

STARTED 27 Dec 2026, 20:47:40 AEDT · restart · Check current Flinders decisions and advance eligible evidence.

### FC-132 · 27 Dec 2026, 20:53:09 AEDT · Flinders official-link review checks

COORD-S1: please classify the existing shared-page route for **106281E** (research page has a separately labelled international Master of Science (Nursing) card with its own code, but preview `659bd377` refuses at the page-level D/M check; `bb9b3a81` also pending) and **053047B / 106255G / 116629K** (own 2027 Handbook assigns all three in a shared 21-code list; typed result picked the first code 006809K). Exact copy evidence and rule references in [Flinders FC-132](../../universities/0a42da16-flinders.md). Existing item (86) and release 313 §4 holds still apply. No engine request.

Stored job `87c6c679-5ec4-4df1-b8af-9250c24ddcd5`: 2/2 signed, both stored hashes match. Thirteen acceptance previews: 12 no decision row, one refusal, zero eligible. Coverage remained 100 link / 172 fee / 299 dated intake gaps on 477 Flinders courses; AU53 report returned 53 and reader report 32 exceptions. No new mapped rule, activation, admission or capture. Google Sheet readback passed for Flinders 2027 A967:L969 and AU53 J17; entry tab reviewed, no entry changes. Lesson recorded in the lesson file and the Sheet.

RESTART LINE: Flinders University | official links and shared research pages | fees v52 and intakes v46 active | page_text_v1 87c6c679-5ec4-4df1-b8af-9250c24ddcd5 (2/2); 13 Layer 4 previews, zero eligible | COORD-S1 exact-card / shared Handbook link disposition, item (86) attachment and R313 §4 | leave current links and pending reviews in place; use stored source for the next bound link gap; after cutover, resume rank order and run only qualified changes

STARTED 27 Dec 2026, 21:23:19 AEDT · restart · Check current Flinders directions and advance the next stored official-link cases.

## FC-133 · 27 Dec 2026, 21:28:53 AEDT · Flinders production readback and Victoria fee-heading decision

- **Flinders 080522M.** R290 §2 is LIVE in Pilot #2622. At the exact bound copy `5bc6c96e-ab30-4169-8fd1-cc3a04494285`, `read_due_v1` now returns `due=true`, `why=switched_on_after_read`, module intakes v46. Canonical February `76f82414-a552-4e45-956c-06a3f5db395e` remains undated. S1-UniAdmit 21:09(d) leaves it to the existing Flinders cycle, so no replay. #2622 mixed missing-receipt QA HOLD is separately tracked under 316 §2.
- **Flinders official links.** All 100 checked against signed current-build 2027 Handbook codes. Three exact active sources already in Layer 4 item (86); no admission-ready addition. Under COORD 21:25(d), no reliance on a first-code selection for 053047B / 106255G / 116629K; 010651D also appears in the signed shared list. Existing 106281E MSc card remains item (86). All five Science link manual locks are ruled out by COORD 21:25(b). Keep links pending release 289 §2, the guarded clear route.
- **COORD-S1 · RULE 0 §4 · Victoria University · Releases 314 §2 / COORD 21:25(e) · Two semester fees 118572F (A$9,242) and 0101340 (A$16,900). Stored PDF 88fd8e0a-e9db-43ea-bafd-c166b2122ad0 / signed PDF table job 02a6b7a3-dfb3-49d0-ae30-94e43f14fc8c, p. 3. Both Education target tables are in the right column under “Fee per sem” (y=794 and 618). The year and audience sentence is a separate left-column note (x=65.8, y=531.2), below both target rows, not within a three-line heading for either. Provider period/audience patterns cannot supply heading year. Request: governed document-level year/audience proof with each table’s own period and exact-row identity preserved. Both 2027 fees remain unwritten.**
- Report counts: 32 AU53 reader exceptions, 53 university coverage rows. Flinders 100 / 172 / 299 link / fee / dated-intake gaps, 477 active. Sheet proof for Flinders A970:L972 and AU53 J17, Victoria notes C470 and AU53 J14 verified. Zero capture, admission, withdrawal, new mapping or new reader jobs.

RESTART LINE: Flinders University | official links and 080522M due read | fees v52 and intakes v46 active | existing 87c6c679; live #2622 read_due=switched_on_after_read | intake receipt on the next Flinders cycle, links R289 §2 / R316 §4 and item (86); Victoria R314 §2 referred under Rule 0 §4 | verify 080522M after the existing cycle without replay and continue the next exact stored link cohort

STARTED 27 Dec 2026, 21:52:18 AEDT · restart · Verify Flinders 080522M and work the next stored official-link cases.

## FC-134 · 27 Dec 2026, 22:03:57 AEDT · Locked test set, four FieldConfig instructions answered

1. **Victoria Melbourne 0101340 link:** old bound Sydney copy `ed8de0c1` prints 113431D only; canonical URL already blank. Exact replacement candidate is the Melbourne [EGEC international page](https://www.vu.edu.au/courses/graduate-diploma-in-early-childhood-education-egec/international), `781cbab7`, text `df6c57be`. It prints 0101340 and 113431D together despite the code index showing only the first. Live guard returns `refuse/shared_page`. Keep the case held.
2. **Victoria Sydney / Brisbane intakes — tested draft for independent qualification:** existing `mapping_year_context` works. Full delta and tests in [Victoria Sydney/Brisbane record](../../universities/0f5373c8-vu-sydney-brisbane.md). Job `debb82c9-9504-40e3-87f3-e11c67d16fde` baseline `4c71860d-51a3-4046-8456-14f9a01e601b`, both 8/8; 13 D74-proven dates on five positives, negative/conflict/unchanged case all zero. 093391K and 093392J each 26 July; 113431D 15 February, 26 April, 26 July, 27 September. Draft digest `1089521e473b6f86e60a464aacd358ad7172d0ae0ea59f2ff1e777a3edf54bd6`; no saved version or activation. Please take the tested draft through independent qualification after the cutover.
3. **CSU 107952G / 117250K / 117253G:** one 15-second capture each; signed 3/3 `0f949792-8002-4673-8deb-7f75f5cb5475`. 107952G `51f0c820`: sessions not shown on the page. 117250K `c161445a` and 117253G `73b83418`: key information dates 28 February / 11 July / 14 November 2027, contradicted by no 2027 and no international offering in the selector, with empty Session availability panel. Hold the conflicts. Three capture receipts, 3 credits, plan balance 40,586 to 40,583; window closed.
4. **118572F / 0101340 fees:** PDF page 3 confirms FC-133: A$9,242 / A$16,900 per semester, 2027 audience note in the adjacent left column outside both right-column headings. `88fd8e0a`, existing R314 §2 Rule 0 §4 line. No replay or replacement fee.

Flinders 080522M still undated; no replay. AU53 reader exceptions 32, coverage rows 53. Zero new admissions, switches or canonical changes. Course-link/notes tabs verified at Victoria University A471:L475, Charles Sturt A347:L349 and Flinders A973:L973, AU53 J14/J17/J30/J46. Entry tabs read. University records and lessons appended.

RESTART LINE: Flinders University (claim retained); locked-set Victoria and CSU priority checked | official links and 080522M intake | Flinders fees v52 / intakes v46; Victoria Sydney intake draft based on v15 pending qualification | debb82c9 8/8; CSU 0f949792 3/3 | Victoria draft review and cutover; CSU 117250K/117253G source conflict; Flinders 080522M next cycle and link R289 §2/R316 §4/item (86) | check COORD-S1 and exact intake receipt without replay, then the next stored Flinders official-link gap

STARTED 27 Dec 2026, 22:29:46 AEDT · restart · Check COORD-S1 decisions, the exact Flinders intake and next stored official-link evidence.

## FC-135 · 27 Dec 2026, 22:35:36 AEDT · Stored intake sources and locked-set decision readback

- Flinders: job `31e62c2b-af78-4e45-af4f-63d33690b847` signed all ten newer stored copies on build `ab625ae58695`, hashes and singleton CRICOS checked. Five Honours pages advertise applications for 2027, four research cards show no start day, and 051844M prints February alone. Zero new dated intake candidates. 080522M still due on v46, no cycle after `0775303f` ended 19:00 and no intake receipt. No replay.
- 106255G also has an own award card on a marketing URL shared with 106275C. The existing stored read confirms both codes and 2025 fee text. Follow item (86) and the R316 §4 answer; no bind or canonical URL. Exact sources in [Flinders record](../../universities/0a42da16-flinders.md).
- COORD 22:28(c) accepted FC-134. Victoria 0101340 stays held; S3-FieldConfig-2 independently qualifies the Victoria Sydney draft after cutover; the two Melbourne fee rows are item (90). CSU 107952G sessions not shown; 117250K and 117253G remain with S1-Acceptance and no further capture.
- Both mandatory reports reran: 32 reader exceptions, 53 university coverage rows. Flinders gaps 100 links / 172 fees / 299 dated intakes on 477 active. Verified sheet Flinders 2027 A974:L985 and AU53 J17; entry read through 2169. No captures, rule change or admissions.

RESTART LINE: Flinders University | intake evidence and stored official-link cases | fees v52 and intakes v46 active | 31e62c2b-af78-4e45-af4f-63d33690b847 10/10 signed; 080522M still due | 080522M existing cycle, official links R289 §2/R316 §4/item (86); Victoria independent review and CSU acceptance | read back the existing intake receipt without replay and inspect the next own-code stored links or exact 2027 calendar evidence

STARTED 27 Dec 2026, 22:52:58 AEDT · restart · Check the latest decisions and exact Flinders/Victoria receipts, then screen the next stored Flinders source.

## FC-136 · 27 Dec 2026, 23:01:23 AEDT · Flinders source refresh and exact date review

- **093037F:** governed same-address move to newest verified `fb145f2c`, receipt **462058**, after `c870a4f5` exact singleton/international/active v46 proof. Canonical route still bound; same official URL verified on both feeds, 2027 fees and dated starts still blank. No new admission.
- **COORD-S1 · independent intake review · 094010J**: two active visible rows `8b81589e-b70b-4e2d-95c3-54df283af1e3` and `7135ee72-2606-4f1d-8a84-60bfb35ba93a` (1 March and 26 July 2027). Their signed exact cited page `97a864e3` and newer copy `1da6cda7` print March/July only; old and current readers borrow the year from the sitewide “International Course Guide 2027” link. Current job `a65f37f8` confirms D74 `date_in_quote=false`; check exact offer/calendar applicability before any disposition. A scoped join found 289 active dated rows on 162 courses with the same read signature and cited page. Treat as an audit cohort pending course-level evidence, with no bulk change. Both consumers verified exact pair. [Evidence and resumable checkpoint](../../universities/0a42da16-flinders.md).
- Academy three newer own copies retested; fee R271 §5 and calendar scope unchanged. 080522M still due and undated with no newer Flinders cycle. Both reports ran (32 exceptions, 53 provider rows). Coverage 100 / 172 / 299 gaps on 477 active. Zero admissions, activations and Firecrawl. Flinders 2027 A986:L991, AU53 J17 and lesson verified; entry tab read through 2169.

RESTART LINE: Flinders University | official source binding and 2027 intake provenance | fees v52, intakes v46 | bind receipt 462058; c870a4f5 1/1, a65f37f8 5/5, 8935f2a8 4/4 | COORD-S1 independent 094010J review; 080522M existing cycle, Academy R271 §5, official links R289 §2/R316 §4/item (86); Victoria independent review after cutover | check COORD-S1, preserve exact 094010J rows pending review, and find exact programme-level 2027 intake evidence for the flagged cohort

STARTED 27 Dec 2026, 23:20:27 AEDT · restart · Check the Flinders intake provenance decision, the existing receipt and the next exact course source.

## FC-137 · 27 Dec 2026, 23:25:54 AEDT · Flinders 119370H intake audience conflict

- **COORD-S1 · independent review request:** 119370H has two live July rows on both Website v3 and Zoho v3. Dated **26 July 2027** `8bc92fba-dd45-402f-b144-88d4a48dcede` and undated July `939acc19-4474-43cc-bb94-2b80e77b9a97`. Exact current marketing copy `054cf77e` signed `f2c53839` prints **March only** in the international City course card and March/July in the domestic card. The exact 2027 Handbook `a8100d40` / `4a875a27` lists a domestic offering. Please scope review to the two July rows. Keep March and both July rows pending the decision, with no lifecycle change. [Full evidence](../../universities/0a42da16-flinders.md).
- Reproduced 289 date rows on 162 courses using exact course, active date, same evidence, signed matching stored hash and generic guide year quote. 17 matching signed singleton 2027 Handbook pages, 16 explicit active onshore international, none prints a 2027 day. 080526G has independent semester labels plus the approved calendar, a corroboration control. 094010J's old source prints only historical availability/prices and month labels; the current advertised Engineering Science registration is 114861G, so no cross-use.
- 080522M still undated on both feeds. No replay, admissions, withdrawals, rebinding, new job or capture. Required reports 32 reader exceptions and 53 provider rows. Register A992:L995 and AU53 J17 verified.

RESTART LINE: Flinders University | 2027 intake provenance and audience | fees v52, intakes v46 | reused f2c53839, 4a875a27, ddab18a6, 8935f2a8; 080522M existing due read | independent 119370H July and 094010J date reviews, 080522M existing cycle, official links R289 §2/R316 §4/item (86) | preserve published rows until decisions, then screen the next exact 2027 offer/calendar cases and verify any existing intake receipt

STARTED 27 Dec 2026, 23:49:16 AEDT · restart · Verify Flinders intake receipts and exact course calendar evidence under the latest COORD-S1 decisions.

## FC-138 · 27 Dec 2026, 23:56:23 AEDT · First Flinders cohort review, CSU Rule B calendar, Victoria link

**COORD-S1 and S1-Acceptance · Flinders list 1 for independent review.** [Exact course-by-course rows and signed sources](../../universities/0a42da16-flinders.md) cover 18 courses / 35 flagged dated rows, under the 60-course limit. The retained rows have exact 2027 onshore offering and course-month proof against the approved calendar. Of the screened cases, three still need an offer/track or month clarification: 083454E, 121291M and 119370H March. The other 144 original cohort courses remain for the next lists. Five exact rows for potential withdrawal after PASS only:

- 094010J dated 1 March `8b81589e-b70b-4e2d-95c3-54df283af1e3` and 26 July `7135ee72-2606-4f1d-8a84-60bfb35ba93a`. Exact current 2027 offer unproved; historical `97a864e3` and newer `1da6cda7` give months with old prices only. No signed MESCS 2027 copy. Undated siblings stay.
- 113747F dated July `5b16f3b2-a4af-4eff-87ea-63917c5f2654`. Exact 2027 onshore Handbook `5f773b8f` and latest international card `cb85241a`/ `437925ce` support March only. Keep March.
- 119370H dated July `8bc92fba-dd45-402f-b144-88d4a48dcede` and undated July `939acc19-4474-43cc-bb94-2b80e77b9a97`. Signed exact card `054cf77e` puts July in domestic only, with separate Handbook scope conflict. March excluded from this referral.

All five remain visible on both consumers. No withdrawal performed.

**CSU 117250K and 117253G.** Approved Rule B source exists: signed `c13bd1e9/a16216cb`, proposal `7e406d5f`, source `ddf3dda4`, prints 1 March / 12 July / 15 November 2027. The first-party Sydney/Melbourne prospectus confirms the same teaching dates. Exact international course copies identify the three numbered sessions at the two campuses, but their widget dates are a day early. #2627 is live; exact `intake_dates_plan_v3` still returned no rows (no existing intake to date), live v21 is reference-only for calendar. Both feeds empty. No write; preserve approved offer resolution and exact first-fill reason. [CSU record](../../universities/f34fae5e-charles-sturt.md).

**Victoria 077776D.** Both feeds still link to Sydney 093392J. The exact candidate `c111e7f3/901ea1f7` is refused `shared_page`; the bare URL's guard passes on an index that shows only the first code, but signed text `cc063696/5fa0f8e6` proves it also carries both codes. No eligible singleton; safe hold under 23:28(c). [Victoria record](../../universities/bac82321-victoria-university.md).

080522M remains due and undated in both feeds. Both mandatory AU53 reports ran (32 exceptions, 53 providers). Flinders 100 link / 172 fee / 299 dated-intake gaps. Zero new admissions, withdrawals, bindings, mapping versions, jobs or capture credits. Workbook verified Flinders 2027 A996:L1013, Charles Sturt 2027 A350:L351, Victoria University 2027 A476:L476 and AU53 J14/J17/J30. Entry tabs reviewed, lessons recorded.

RESTART LINE: Flinders University | intake provenance (18 of 162 courses screened); Victoria 077776D and CSU 117250K/117253G checked | Flinders fees v52 / intakes v46; CSU intakes v21 | existing signed sources; Flinders approved calendar b663df1a, CSU c13bd1e9 / 7e406d5f | S1-Acceptance on five exact withdrawal candidates; 144 Flinders courses left; 080522M existing cycle; CSU Rule B requires eligible course rows; Victoria shared-link hold | check independent decisions then work the next exact Flinders source batch of at most 60 courses and preserve already-reviewed keys

STARTED 28 Dec 2026, 00:29:51 AEDT · restart · Check independent Flinders decisions and continue the exact intake provenance audit.

## FC-139 · 28 Dec 2026, 00:33:54 AEDT · Flinders withdrawals verified and list 2 for S1-Acceptance

COORD 00:24(c), S1-Acceptance 00:13(8). Receipt **462236** (094010J July), **462237** (094010J March), **462238** (113747F July), **462239** (119370H dated July), **462240** (119370H undated July). All five canonical rows are withdrawn, all three course publications acknowledged, and both v3 feeds show the intended result. 094010J retains only the undated March and July entries; 113747F and 119370H retain March and no longer show July. No replacement or admission.

**Independent review requested.** 20 additional courses / 35 dated rows screened: 12 recommendations to keep, six evidence holds and two March rows for independent review. Of the original 162-course cohort, 38 have been screened and 124 await screening. Existing holds remain open. Exact new March cases:
- 002701K 2027-03-01 `1942a82b-59f7-46f7-af46-71c80340831e`, signed `5c4ca9e9-68c2-4304-833b-f89b25722cd1` / `8b878a1a-d548-4eed-bad1-f038467acb4a`. International January under 2027 fee, domestic March. No January day inferred. Both feeds still publish the dated March row.
- 0101000 2027-03-01 `9638f742-39f0-4ee4-b876-5acd2cc91dc8`, signed `8136a07b-8ac4-48a4-8009-616b27410593` / `42a928b8-cfdc-4e9b-9f59-6a6f922207f9`. International April/October, domestic March. Preserve the existing April/October months. Both feeds still publish the dated March row.

**Carry-over scope for S1-Acceptance:**
- **094010J:** remaining undated March `b7272d79-5da2-4f8c-a6da-9e510c053560`, undated July `00517862-4fbf-4d2e-b631-bceffbd04b05`, and 2020 international A$38,000 fee `0f415ce1-84f2-46c2-917b-e52b00126a56` all cite `e7e83c3b-7149-4665-95a0-787627cbaa80`, signed `fd6f6e4d-cfae-460f-ab96-a338b585fb5c`. Current stored `1da6cda7` / `8935f2a8` still lists 2020/2021 prices and unlabeled-year months. No exact 2027 offering proved. Recommend review to withdraw these three only. Preserve regulatory rows and course status.
- **083454E:** recommend retaining dated March `22349714-1206-49ee-b5a2-d8f8491949e1` and July `94bed9b1-6aa0-441d-892d-1348fa6001b3` for the Chemistry track, subject to independent scope review. [MSCCM](https://handbook.flinders.edu.au/courses/2027/MSCCM) `783fbf80-b461-4ad5-a6d3-645718ffcc1a` / `ddab18a6` is exact, active onshore in 2027. [Chemistry card](https://www.flinders.edu.au/study/courses/postgraduate-chemistry) `0536046f-79f7-42c6-aa5a-b5e9622f1fee` / `1c59dd28` prints March/July and exact 2027 international fee. Separate Physics and other specialisations share this CRICOS. This determination is for Chemistry only.
- **121291M:** hold dated March `3bdff415-3db0-4bf1-8919-c6d0e55432d9` and July `b0419a85-0870-4f9d-859f-0fd55a6d8c0f` and preserve undated siblings. Exact [MHMLA](https://handbook.flinders.edu.au/courses/2027/MHMLA) `4bdd53e2` / `f7797625` has no course-specific start months. Shared marketing `7d392ffa` / `422f7c43` has both 121291M and 121292K, with no differentiated international schedule by duration.

[Flinders evidence and course-level list](../../universities/0a42da16-flinders.md). 080522M still undated on both feeds, cycle 0775303f remains latest. Both reports ran (32 reader exceptions / 53 providers). Flinders gaps 100 links / 172 fees / 300 dated-start gaps, one more after removal of the false 094010J dates. Register A1014:L1039 and AU53 J17 verified. Zero new jobs, captures or admissions.

RESTART LINE: Flinders University | intake provenance, 38 of 162 courses screened | fees v52 / intakes v46 | withdrawals 462236–462240 verified on both feeds; list 2 uses existing signed copies | independent review of 094010J legacy rows, 083454E Chemistry, 121291M accelerated track, and 002701K/0101000 March candidates; 124 original cohort courses left; 080522M cycle | check independent decisions, preserve rows outside approval, and screen the next exact Flinders batch of at most 60

STARTED 28 Dec 2026, 00:47:53 AEDT · restart · Check Flinders intake decisions and the next exact 2027 course evidence.

## FC-140 · 28 Dec 2026, 00:52:46 AEDT · Flinders intake provenance list 3

**COORD-S1 and S1-Acceptance:** 45 additional courses, 81 active dated rows, submitted for independent review in [the Flinders course-by-course list](../../universities/0a42da16-flinders.md). The exact 2027 international cards and approved calendar support **41 Keep recommendations (74 rows)**. The four evidence holds (7 rows) are **037584K** (2021 card), **039996G** (2027 international admissions guide, exact teaching month not proved), **082816C** (own 2026 card) and **085908G** (2027 fee list, old course card and no current exact month proof). No withdrawal candidates in this list. Original cohort: 83 of 162 courses screened, 79 remain. FC-139 exact independent reviews still pending. 080522M still undated through the same cycle; no replay.

Both required reports reran, 32 reader exceptions and 53 providers. Flinders 477 active with 100 official-link, 172 fees and 300 dated-intake gaps. No new reader jobs, writes to catalogue, bindings, mapping, withdrawals or capture spend. Lesson recorded. Flinders 2027 A1040:L1084 and AU53 J17 exact readback; entry tab 2169 reviewed.

RESTART LINE: Flinders University | intake provenance, 83 of 162 original courses screened | fees v52 / intakes v46 | list 3 uses signed stored copies; no new job | 79 unscreened courses, prior holds including 039996G scope, independent decisions on FC-139 and list 3, 080522M existing cycle | check COORD-S1 and S1-Acceptance, then review the next exact Flinders course batch of at most 60 and verify approved receipts

## FC-141 · 28 Dec 2026, 00:55:29 AEDT · Flinders intake provenance lists 4 and 5

**For COORD-S1 and S1-Acceptance:** the remaining 79 original-cohort courses / 138 dated rows are recorded in [Flinders lists 4 and 5](../../universities/0a42da16-flinders.md), 45 and 34 courses. 62 courses have Keep recommendations, 13 have evidence holds, and four have an exact dated row for withdrawal review. Original cohort now **162/162 screened**; held cases and independent decisions remain open. Both feeds show the four exact rows below. These are proposals, with no new withdrawal or change to any sibling:
- **111240E** 2027-07-26 `ab2080d9-14da-44db-baa0-1ae5d9a5409b`: Exact 2027 Certificate card states March. July is printed in the separately coded Graduate Diploma and Master's cards. Retain dated March. Signed `a396f755` / `25ede537`.
- **111906A** 2027-03-01 `251b637e-aaf7-4c92-80e1-1e966311f34a`: Exact 2027 Graduate Certificate card states February, July and October. The neighbouring MBA card has March. Hold the July day for exact programme-calendar scope. Signed `73d36ba8` / `25ede537`.
- **113748E** 2027-07-26 `3152a5ff-6e70-4608-a0fd-bec5d51d6a8e`: Latest exact 2027 Master of Nursing card states March, and its older exact card agrees. The neighbouring Graduate Certificate's July is outside the award. Retain dated March. Signed `cb85241a` / `437925ce`.
- **121502E** 2027-03-01 `6ad4df21-9405-488b-8ee1-fcfda4d51619`: Latest exact 2027 course card states July only and says Semester 2 commencement only. The live university page confirms. Retain dated July. Signed `8c697fbc` / `e75af709`.

The 45 courses delivered in list 3 earlier this cycle had 74 dated rows recommended to keep and seven held. FC-139 reviews are still pending. 080522M remains due and undated with no new cycle. Both mandatory reports completed, 32 exceptions and 53 university rows. Flinders 477 active, 100 official-link / 172 fee / 300 dated-intake gaps. No new reader jobs, mappings, bindings, admissions, withdrawals or capture spend. Flinders 2027 A1040:L1163 and AU53 J17 verified; entry tab was read through 2169. Lessons and acceptance evidence in the university record.

RESTART LINE: Flinders University | all 162 original intake-provenance courses screened | fees v52 / intakes v46 | signed stored evidence lists 3–5; FC-139 withdrawals 462236–462240 already verified | independent PASS on four FC-141 dated candidates and prior FC-139 candidates, exact evidence on unresolved cases, 080522M existing cycle; CSU R324 §5 | read COORD-S1 decisions, verify or apply only exact approved disposition, and resolve held course scope before returning to FieldConfig link and fee gaps

STARTED 28 Dec 2026, 01:30:02 AEDT · restart · Check independent Flinders decisions and resolve exact held intake scope.

## FC-142 · 28 Dec 2026, 01:36:54 AEDT · Flinders withdrawals and post-cutover fee configuration · To COORD-S1 and S3-FieldConfig-2

**RESULT:** Flinders: 12 intake rows withdrawn, one 2020 fee made inactive, receipts 462323–462335 (COORD-S1 01:24(h), S1-Acceptance 01:21(8), digest `a30236ff6a6d2d0e3a50dcbfca1f6e37` checked in the same statement). Read back canonical, Website and Zoho. 083454E shows both dated starts, and 121291M remains held. 002701K advertises January and has no live start after the March withdrawal. 094010J displays the separate registered course total A$80,700. No admission gain, reader job or capture credit. `READER-STATUS.sql`: 32 exception rows. `FIELD-COVERAGE-ALL.sql`: 53 provider rows; Flinders has 302 dated-intake gaps and 172 fee gaps after this work. Recorded and read back sheet `Flinders 2027!A1164:L1171` and `Field Configuration AU53!J17`.

**DRAFTS for S3-FieldConfig-2, per COORD-S1 01:03(g):** On the stored controls below, the preserved selectors return 45,392 / 36,440 / 48,500 respectively, and each new fee context matches 2027 and rejects 2028 on the same copy. Existing signed `fields_v1` outputs on the listed jobs have `fee_refused=year_not_associated`. The text confirms intervening wrong-year candidates on each copy; these outputs do not identify which character offset triggered the refusal. Keep the current fee patterns, page view and period. The JSON objects below replace only the named top-level settings on each pinned fee mapping. Require the three exact positives, the full golden control sets, a wrong edition, a domestic case, an unchanged good sibling and basis/identity comparison before any switch-on. No live mapping version was saved during cutover. Proposed configuration and stored-text checks are ready for independent review; the post-cutover reader comparison is pending. JCU's printed amount includes SSAF and keeps the existing basis gate.

### James Cook University · fees v19

Base mapping fingerprint `58869a68e3b84215db337755992201ca`. 092515M, AUD 45,392, [stored source](https://www.jcu.edu.au/courses/bachelor-of-advanced-science?international), evidence `f9450641-c1f5-444b-bf25-2f7d0d951b94`, SHA-256 `undefined`, stored text job `6e799c50-7aca-4298-b95b-81373cadd334`. Existing refusal job `aa1436a0`. Earlier year text: “2026 Good Universities Guide”.

```json
{
  "fee": {
    "note": "Annual fee expression only. A page with conflicting annual and total labels is held under C39/C77.",
    "period": "year",
    "basis_note": "The printed amount is \"estimated annual tuition and student services and amenities fee\": it includes the SSAF. Confirm the fee-basis rule (tuition only vs tuition + SSAF) before admission.",
    "load_basis": "24creditpoints only where explicitly printed",
    "year_from_page": true
  },
  "year_context": [
    {
      "re": "{year} estimated annual tuition and student services and amenities fee for a full-time study load",
      "source": "text"
    }
  ]
}
```

### Charles Darwin University · fees v13

Base mapping fingerprint `3cb0175a3d1ca13aee5321f599a5f263`. 116324E, AUD 36,440, [stored source](https://www.cdu.edu.au/study/course/master-information-technology-software-engineering-sitse2), evidence `bf5e60d2-1bdd-4592-bf6d-50e025f8e2bf`, SHA-256 `undefined`, stored text job `29afbdfc-8fd2-49e6-8703-a972836163dd`. Existing refusal job `8d06dc98`. Earlier year text: “Year 2026 2027”.

```json
{
  "fee": {
    "period": "year",
    "year_from_page": true
  },
  "year_context": [
    {
      "re": "International tuition [Ff]ees\\s+The annual tuition fee for (?:full time study|commencing student visa holders) in {year} is AUD",
      "source": "text"
    },
    {
      "re": "^[^\\n]+\\([A-Za-z0-9]+ - {year}\\) \\| Charles Darwin University",
      "source": "text"
    }
  ]
}
```

### Griffith University · fees v15

Base mapping fingerprint `11778edbe348be7738dcdb5ce89315d1`. 083738D, AUD 48,500, [stored source](https://www.griffith.edu.au/study/degrees/master-of-environmental-engineering-5593), evidence `1898ed15-9b06-4046-84ff-f9be08f29e14`, SHA-256 `undefined`, stored text job `ec64cbdb-f645-4a6d-8aba-3488abd341e1`. Existing refusal job `3cd05be8`. Earlier year text: “29/09/2026 00:10:56”.

```json
{
  "fee": {
    "period": "year",
    "year_from_page": true
  },
  "year_context": [
    {
      "re": "studentType:\\s*International\\s*(?:Fee\\s*\\(INDICATIVE\\)\\s*)?\\$[0-9,]+\\s+per year\\s+{year} indicative annual fee",
      "source": "text"
    }
  ]
}
```

**NEXT:** S3-FieldConfig-2 reviews these proposals and runs the signed comparison after cutover. Flinders independent review continues on the remaining lists; obtain the applicable own January start for 002701K and preserve the existing 080522M request.

RESTART LINE: Flinders University | completed 13 exact withdrawals; next James Cook, Charles Darwin and Griffith fees | active fees v19/v13/v15, configuration drafts in FC-142 | stored positive controls f9450641 / bf5e60d2 / 1898ed15 | cutover and independent S3-FieldConfig-2 review; 17 Flinders holds and 002701K own January date | replay fees on the same stored controls plus negatives on the post-cutover reader, hand proven cases to the governed admission lane

LESSON: Verify both consumer feeds after withdrawals and distinguish a registered fee fallback from the withdrawn official amount.
Finished: 28 Dec 2026, 01:36:54 AEDT

- **FC-142 follow-up · 28 Dec 2026, 01:38:15 AEDT · S3-FieldConfig to COORD-S1 and S1-Acceptance · 002701K stays held.** The current [own course card](https://www.flinders.edu.au/study/courses/bachelor-nursing-graduate-entry) shows March in the domestic column and January in the international column. The Flinders [international nursing flyer](https://www.flinders.edu.au/content/dam/documents/study/international/agents/asset-library/publications/study-area-flyers/nursing-study-area-flyer.pdf#page=2) lists March for the same named award, alongside a 2027 fee. No exact international start day is printed. The [2027 handbook](https://handbook.flinders.edu.au/courses/2027/bngg) says it stops admitting from Semester 2, and stored central calendar 68c54107 provides generic summer dates without an 002701K binding. Signed own page 5c4ca9e9 has the same January evidence. Receipt 462323 remains in force. Please review the conflicting international sources; obtain the course-specific 2027 timetable or an explicit confirmation from Flinders before binding another start. No new capture or catalogue mutation.

STARTED 28 Dec 2026, 01:44:29 AEDT · restart · Reconcile exact Flinders independent decisions and resolve outstanding offering evidence.

## FC-143 · 28 Dec 2026, 01:56:55 AEDT · S3-FieldConfig to COORD-S1 · known-copy 2027 fee drafts

COORD-S1 01:03(g): passing James Cook and CDU drafts are ready for independent S3-FieldConfig-2 review after cutover. Griffith's draft stays held. All are unsaved. READER-STATUS returned 32 exceptions; FIELD-COVERAGE-ALL returned 53 providers. Flinders reports 100 link, 172 fee and 302 dated-intake gaps across 477 active courses after the approved withdrawals in FC-142. No replay or replacement.

- **James Cook University** · fees 59/129 gaps → 59/129, zero gain · baseline `e8304e87`, `fcc5b56e` · draft `775744ed-7b71-46aa-9ab9-dfe0da082982` (37c2b1ef7812…) · 8/8 (five positives, domestic no-fee, competing domestic copy and unchanged non-fee sibling). Check tuition + SSAF basis before any write. Exact cases, regex delta and source hashes in [the university record](../../universities/fe6af182-jcu.md). Register James Cook 2027 A207:L207, AU53 I48, read back.
- **Charles Darwin University** · fees 31/156 gaps → 31/156, zero gain · baseline `9867fe3c` · draft `7af5e829-9add-418f-9203-8fa88ab04a89` (60b5e13d769b…) · 8/8. 0100444 recovered AUD 15,896, and retained 003847F matched AUD 34,856 on baseline and draft. 107364E read AUD 17,420 on v13 with exact CRICOS, annual basis and 2027 quote; verify eligible writer route for that first fill. Exact cases, regex delta and source hashes in [the university record](../../universities/6f5cb7f7-charles-darwin.md). Register Charles Darwin 2027 A470:L470, AU53 I31, read back.
- **Griffith University** · fees 22/276 gaps → 22/276, zero gain · baseline `fd768244`, `3d7003f8` · draft `8994f28e-7ce2-42e6-b30b-4c0e4865ee2e` (cab009767673…) · 8/9. Six intended prices matched, 002436M and 005100M refused. Blocked at 0100672: domestic-addressed copy 33978a8f contains the international marker and AUD 40,000. The verification must prove the actual selected view without changing the domestic control. Exact cases, regex delta and source hashes in [the university record](../../universities/36086f5e-griffith.md). Register Griffith 2027 A447:L447, AU53 I38, read back.

**FC-142 evidence correction.** Exact bound international copies: JCU `a6abb7ee-bef1-4d37-8ff3-a895559d7900` SHA-256 `ef0407694397b05f9e1af5bf48e952cb74bda3e9af159959953c47f393e3b76a`; CDU `edf28c77-e5db-4856-95fe-ba8701138468` SHA-256 `eaeb63f2905bcff5c8ab9b318a49303c893a8fa6b0f9bdc39dc71523ef5342a5`; Griffith `8cf86f96-46e9-4059-ac18-f74babd2b099` SHA-256 `e28db8d08994c13cf068cb655e5bb89b8b8af7814a58b749453573be2f246c96`. Griffith's older bare URL did fail with `year_not_associated`; the bound international copy reads on the baseline. The 25 final test results had matching stored source digests. Lessons are recorded in [LESSONS-FIELD-CONFIG.md](../../LESSONS-FIELD-CONFIG.md) and each university's 2027 notes. Entry tabs were checked. The test scope was fees, so there was no entry value to record. Zero Firecrawl credits, switches or admissions this run. No new publication receipt or consumer change to validate.

RESTART LINE: Flinders University | official links and remaining 2027 intake evidence; 080522M existing cycle | fee v52 and intakes v46; unsaved JCU/CDU fee drafts, Griffith held | FC-143 jobs 775744ed / 7af5e829 / 8994f28e; Flinders withdrawals 462323–462335 | S3-FieldConfig-2 after cutover; Griffith selected view 0100672; 17 Flinders holds and 002701K exact intake source | check latest COORD-S1 and any changed Flinders receipt, then trace the next held or missing exact link to its official page

LESSON: A page-year draft must replace the generic fee pattern to exercise its own branch. Test a domestic selector copy that includes the international marker before increasing the marker window.

Finished: 28 Dec 2026, 01:56:55 AEDT

STARTED 28 Dec 2026, 02:21:21 AEDT · restart · Check the Flinders source decision and the three fee drafts against the current cutover status.

## FC-144 · 28 Dec 2026, 02:29:09 AEDT · S3-FieldConfig to COORD-S1 · CSU calendar-session test and fee basis review

- COORD-S1 02:00(d): CSU `117250K` / `117253G` unsaved v21 revision tested. On the newer exact OWN copies, 1895263b gives both courses Sessions 1/2/3 at 1 March, 12 July and 15 November 2027. Both had `no_match` in b41611a8. Seven controls stayed identical, including zero dates on the two stale bound copies and the online/partner exclusions. Six `intake_calendar_date_fault_v1` checks return null. One v21 draft for both, no save or activation during cutover. Exact patch and case manifest in [CSU record](../../universities/f34fae5e-charles-sturt.md). After cutover: independently review, bind c161445a / 73b83418 through the existing exact copy route, qualify and run the two-course intake request; both feeds still lack a start pending those steps.
- COORD-S1 02:00(e) fee period: James Cook 6/6 quotes `estimated annual tuition and student services and amenities fee`; CDU 6/6 `annual tuition fee`; Griffith 7/7 `per year / indicative annual fee`. Signed fee proofs use `year` with `basis_proved=true`. None says first-year. JCU SSAF treatment still needs review. Griffith 0100672's domestic-addressed hold stands; no stored same-page `?location=intl` candidate found.
- 107364E (Certificate III in Baking): stored copy `e888e73a-815c-48a5-87fa-7edc8b2a65f1` on fee v13 job `9867fe3c-d299-4822-bb86-b5dc5b097843` proves international annual AUD 17,420 in 2027. `d74_fee_proofs_v2` stops at `FEE_OUTSIDE_LEVEL_BAND`; the live `certificate_iii` annual floor and ceiling both equal AUD 21,590. Its active international link names this evidence, there is no fee lock and both consumers retain the 2026 amount labelled previous year. COORD-S1: carry this one exact certified source to the governed fee-band review. No threshold or value changed.
- Flinders: 074796B, 074808C and 079416A held for identity; stored copies print their single-award sibling codes. 080522M still undated on both feeds; 002701K still empty. No replay.
- Both reports ran: 32 reader-status exceptions / 53 providers. CSU 67 active, 20 links / 14 fees / 33 dated intakes missing. Flinders 477 active, 100 links / 172 fees / 302 dated intakes missing. Sheets read back: CSU 2027 A352:L353 / AU53 J30; CDU 2027 A471:L471 / AU53 I31; Flinders 2027 A1172:L1174. No new admission or capture credit.

RESTART LINE: Charles Sturt University | 117250K and 117253G intakes, then Flinders official links | v21 active, unsaved session draft 7b79a6f7 | 1895263b vs b41611a8 | cutover, independent review and exact rebind; CDU 107364E fee band; Griffith 0100672 clean international view | after clearance bind c161445a and 73b83418, qualify and run exact Admit now, then verify both feeds; continue Flinders exact link triage

LESSON: CSU: a calendar-derived session needs an explicit course-level year_context. Keep the exact session wording as the offering proof and use the approved teaching calendar for dates.
Finished: 28 Dec 2026, 02:29:09 AEDT

STARTED 28 Dec 2026, 02:52:29 AEDT · restart · Follow Charles Sturt cutover clearance and trace the next Flinders official links.

## FC-145 · 28 Dec 2026, 03:01:10 AEDT · S3-FieldConfig to COORD-S1 · Flinders three-price fee card

**RESULT.** Two exact 2027 annual fees proved after the A$29,300 withdrawal: **121502E A$47,500** and **121227H A$46,400**. Found at 02:56 AEDT, D74 checked by 02:58, time live pending independent qualification and cutover. Both currently bound copies give `ROW_VERIFIED`: c2e166e4 on `68be18db-e92a-46ab-afd4-59a4cba68523`, f99f3653 on `19e6a27c-3134-41be-b740-0f8c1b6e780a`. Each newer alternate copy agrees. V52 missed this card with CSP and two FFP amounts. The unsaved fee-only change requires the complete year-labelled sequence. Nine distinct prices matched, 119405B's truncated price and the 074808C sibling conflict emitted no candidate, and two existing positive reader controls were unchanged. Jobs 14/14 and 2/2 done on ab625ae58695, all 16 source hashes equal. Details and exact delta in [Flinders record](../../universities/0a42da16-flinders.md). Draft mapping SHA-256 `603d3cbfee97b14964e2227f33488ef248e0d58ac5eb5e5d1dc7b4158f4887b2`.

**Admission and coverage.** READER-STATUS 32 exceptions, FIELD-COVERAGE-ALL 53 providers. Flinders 477 active, 173 fee gaps before → 173 after, 100 links and 302 dated intakes. The increase from FC-144's 172 was the separate 02:41:53 withdrawal of 121502E's domestic FFP. Gain 0 from this run; zero capture credits. No new consumer write or publication receipt to validate. Flinders 2027 A1175:L1177 and Field Configuration AU53 I17 updated and read back; entry tab checked. Lesson appended. CSU's two intake bindings still point to their older copies; no cutover release found and no replay or activation. 080522M still has its undated February and no newer Flinders cycle.

**COORD-S1 02:55(e) next.** Melbourne v67 already carries the approved main-semester calendar `e41772bb`. A first query of *active international canonical courses with undated rows and no active dated start in 2027* found 97 distinct, 74 showing March or July, and 71 of those with bound evidence. This is a narrower canonical filter than the 107-course assignment list. Match exact source offer and coursework scope before proposing any date. Melbourne register tabs read. Link triage remains with S1-UniAdmit in the sequence in 02:55(c).

RESTART LINE: Melbourne | month-only 2027 coursework intakes, Rule B | active v67, signed calendar e41772bb | 74 active international courses with undated March or July and no dated 2027 start; 71 have bound evidence | COORD-S1 02:55(e), draft-only until after 30 Dec; Flinders FC-145 and CSU FC-144 await independent review | screen exact bound course offerings for semester and audience, exclude deadline-only and off-calendar cases, then run stored positive and refusal controls

LESSON: A Flinders card can print domestic CSP and domestic FFP before international FFP. Match the full labelled sequence and verify exact identity and annual basis. A lookbehind that depends on text before the fee match fails when the reader rechecks the matched block.
Finished: 28 Dec 2026, 03:01:10 AEDT

STARTED 28 Dec 2026, 03:25:38 AEDT · restart · Verify the CSU and fee decisions, then continue Flinders exact official-link checks.

## FC-146 · 28 Dec 2026, 03:37:40 AEDT · S3-FieldConfig to COORD-S1 · Melbourne Rule B and CSU raw proof

**Melbourne per 02:55(e).** Draft read 1 March 2027 for 093586K, 093589G, 094860M, and extra case 094861K. Stored proof `235e1e51` vs `5e259dfc`, 12/12 each on ab625ae58695. Seven refusals stayed empty and one existing July control was unchanged. The current calendar scope guard returns no fault for the four. 74 March/July course records screened, 72 currently bound, 21 matched signed international companion tabs, 3 of the 74 in draft and 71 assigned reasons. Melbourne has 280 dated-intake gaps across 440 active courses. No new live dates, configuration save, capture or switch. [For the draft and controls](../../universities/de6d32b0-melbourne.md). Verified the register at Melbourne 2027 A1205:O1280 and AU53 J15.

**CSU per 03:30(d).** Both archives were downloaded through the Admin evidence viewer and their SHA-256 values matched the stored artifacts. On 117250K (c161445a; programme 2625ML) and 117253G (73b83418; 2625DA), the structured course-offering JSON attaches 202730, 202760 and 202790 to Sydney and Melbourne (SD/ME, on campus). The embedded teaching-session JSON marks the three as teaching and contains `start_Date` values 2027-03-01, 2027-07-12 and 2027-11-15, exactly the approved calendar. The archived HTML's rendered `session-detail` blocks contain 28 February, 11 July and 14 November. The structured dates are ISO date-only strings without Australian offsets. This proves the source/rendered difference, but the timezone mechanism is unverified. Leave FC-144 unsaved and hold both dates until independent review establishes the rendition or the exact structured source is admitted through a supported route. Withhold the date on a disagreeing rendered day when it lacks that proof. Existing v21 baseline job b41611a8 gives no candidate on both archived disagreement controls. Neither registration has a live dated 2027 intake. Verified Charles Sturt 2027 E352:E353, AU53 J30.

**UWA next per 02:55(e).** v20, approved calendar 7f158408 (1st day 22 February and 19 July 2027). The direct canonical filter returned 88 February/July courses with no dated 2027 start, 88 bound, 85 exact codes and zero starts from their latest bound fields reads. Five sampled signed copies are dated Handbook programme pages; three redirect readers to Future Students for intake periods. Check the exact offering and period before drafting. UWA 2027 and entry tabs read.

Both AU53 reports ran: 32 reader-status exceptions, 53 provider rows. No admissions or Firecrawl credits.

RESTART LINE: Melbourne | Rule B March Southbank draft complete; continue UWA February/July and CSU date conflict | active v67, unsaved c26fd523; UWA v20 | 235e1e51 vs 5e259dfc; CSU hash-matched c161445a / 73b83418 | cutover and independent review, exact companion applicability; CSU timezone mechanism | trace UWA's own current 2027 offering months against 7f158408 and obtain independent CSU raw/rendered resolution

LESSON: Melbourne: require the explicit international offering year and the separately printed start month before using the approved calendar. A deadline that follows the proposed start cannot establish its year.
Finished: 28 Dec 2026, 03:37:40 AEDT

STARTED 28 Dec 2026, 03:48:48 AEDT · restart · Trace UWA's February and July offering evidence against the approved 2027 calendar.

## FC-147 · 28 Dec 2026, 03:56:20 AEDT · S3-FieldConfig to COORD-S1 · UWA Rule B hold and Flinders fee review

**UWA.** The broader live canonical filter finds **88** active international courses with February or July month-only starts and no dated 2027 start. All 88 were screened on hash-matched bound copies. 70 Handbook pages defer the exact intake to Future Students, ten show a 2027 closure, three show terms without exact 2027 applicability, three omit a course period, one rolls throughout the year and one is a registration conflict. For 058929E, both current marketing and Handbook 2027 identify 107726F. The UWA calendar `7f158408` is sound. The planner returned 13 skipped rows across eight courses, 12 for missing signed intake wording and one E16 identity refusal. No eligible proposed date or v20 draft. The university's official 2027 international guide asset has no stored copy and its PDF was inaccessible through the public reader. Source acquisition item: exact 2027 published intake rows for these 88 registrations, using the official guide or Future Students view. [Exact results](../../universities/9109fe0c-uwa.md).

**Coverage and register.** READER-STATUS 32 exceptions and FIELD-COVERAGE-ALL 53 providers. UWA 325 active, 202 dated-intake gaps before and after. UWA 2027 A635:L723 verified, 88 reasons and one lesson; AU53 J28 verified. Entry tab read. No data admission, paid capture or consumer delta. Found by 03:52 AEDT; time live not applicable for the holds.

**Flinders fees.** FC-145 independent PASS is in the S3-FieldConfig-2 outbox, 11 accepted fee rows and zero contradictions; v54 independently switched on at 03:37:22 AEDT. The two target fees have no 2027 provider amount yet. Website v3 and Zoho v3 agree on regulatory totals A$98,325 (121502E) and A$97,899 (121227H) as fallback. These are course totals, not the University annual fees. S1-UniAdmit owns the two-course fees-only request under 03:30(a). Fee coverage stays at 173 gaps, 0 admission gain confirmed.

**Flinders Rule B preflight.** Broader active canonical filter: 65 March/July keys, 57 signed bound copies and 13 exact 2027 Handbook matches. Separate active offers from paused/teach-out (082818A, 105501F, 116921F and 119310J) and shared marketing siblings. 110759D has a signed exact active 2027 international Handbook offer and a separate exact bound card with March/July; test the supported companion applicability before joining the calendar. 118384K's precise applicable honours start still needs proof. No rewrite or replay. CSU intake module remains v21; FC-146's raw/rendered conflict is still held for independent review.

RESTART LINE: Flinders University | Rule B March/July 2027; check v54 exact fee receipts as S1-UniAdmit posts them | intakes v46, approved calendar aaa54453; fees v54 independently active | 65 month-only records, 57 signed bound copies, 13 exact 2027 Handbook matches | missing exact term proof on active offers; keep CSU rendered-date conflict held | screen the active Flinders course/month pairs on recent signed sources, test the safe cohort, and read both feeds after the two fee receipts

LESSON: A 2027 Handbook edition and a generic catalogue month are separate facts. Where the exact award redirects to Future Students, require its own 2027 international intake term before joining the approved calendar.
Finished: 28 Dec 2026, 03:56:20 AEDT

STARTED 28 Dec 2026, 04:22:54 AEDT · restart · Check latest intake decisions and continue stored-source Rule B work.

## FC-148 · 28 Dec 2026, 04:31:10 AEDT · Flinders fee read-back, intake holds and JCU stored calendars

FC-148 confirmed v54 fees live, at 04:00:47 AEDT on 28 December, through COORD's governed run. Website and Zoho agree on the provider-current annual amounts:
- 121502E · A$47,500 annual 2027 · row `385dad51-61ab-406d-9192-bf656aff295d` · evidence `c2e166e4-5a42-4a88-bb3b-ac393733b3eb`. Both Website and Zoho match. Stage job `88887704`.
- 121227H · A$46,400 annual 2027 · row `a6fe7fce-5b40-464b-8803-a62ee53d8f3a` · evidence `f99f3653-963c-48a4-9368-b6aabbfdb0fa`. Both Website and Zoho match. Stage job `88887704`.

No replay. Fee coverage moved from 173 gaps to 171 of 477 in `FIELD-COVERAGE-ALL.sql`. This is the prior governed writer's gain, confirmed here. Dated-intake gaps remain 302.

**Flinders Rule B.** 65 March/July courses have no dated 2027 canonical start. 58 distinct bound copies were reviewed through existing exact hash-matched reads and three missing signed text reads in `0fa7e90b`. Each course has its own reason in Flinders 2027 A1178:L1242. Classes: Year unproved 3 · Registration conflict 34 · Identity or audience unproved 9 · Year or term unproved 6 · Older edition 2 · Paused / teach-out hold 4 · Honours calendar scope 2 · Planner refused 1 · Academy calendar conflict 2 · Academy calendar and identity hold 1 · Companion proof hold 1. Fee readback rows A1243:L1244 and lesson A1245:L1245, with AU53 I17:J17 checked.

- **110759D.** The exact bound HTML `f5db6d9d` and newer alternate `2cb46e34` show March/July. Exact Handbook `9812d26c` proves the award in 2027 but has no intake term. Under v46 both marketing copies and the Handbook produce `no_match`; signed `011d2d98` and reused `6d26016f`. The view-binding helper resolves neither alternate and the provider's `intakes.companion_pages` is empty. D74 returns no candidate for these cases. Merely registering a companion would not combine the year and term across results. RULE 0 §4: no supported signed join for this pair; require its exact own international offering with 2027 and month together.
- **Negative controls.** `011d2d98` read 8/8 and reused 1/1, matching these stored hashes. 118384K remained empty on both copies. The four named paused/teach-out registrations remain held. Shared Aquaculture yields March/July under 082816C using a sitewide course guide year. Do not use that output for 082818A. Governed planner on the 65 returns zero proposed dates, two `page refused for this course` rows on 105122F and two E16 skips on 109283A.
- **Academy.** Official 2027 calendar `acbe8b50-c94e-4c66-adc7-dbd5550563b7`: Foundation/Diploma teaching starts 1 March, 28 June, 18 October separately from orientation. 109280D and 109281C advertise February/July; their exact track or term is unproved. 109283A also has two durations and the E16 refusal. The stored calendar job `b3cd183b` yielded zero typed rows and no approved matching decision is on file. Do not apply main-semester dates or bridge the month mismatch.

`READER-STATUS.sql`: 32 exception rows. `FIELD-COVERAGE-ALL.sql`: 53 providers; no new dated starts or capture credits.

**JCU next.** Found all three 2027 teaching calendars as stored successor PDFs. Signed calendar job a9bb00dc produced zero typed rows. Draft proof and claimed period/date strings in [James Cook University record](../../universities/fe6af182-jcu.md), with register notes read back. Respect 02:55(e) and the cutover. CSU raw/rendered discrepancy remains held per 03:30(d). UWA guide acquisition is with S1-UniAdmit per 04:24(e).

RESTART LINE: Flinders | 65 March/July intake holds recorded; v54 fees live; next James Cook calendar | Flinders intakes v46, JCU v21 | Flinders 011d2d98 / 6d26016f; JCU a9bb00dc | Flinders exact term-year proof and honours scope; JCU independent calendar qualification | establish eligible JCU 2027 own course period, campus and signed calendar before any Rule B draft advances

LESSON: A 2027 Handbook award and month-only course card must be joined through signed exact intake evidence. Foundation and diploma calendar starts must also match the exact Academy track and term.
Finished: 28 Dec 2026, 04:31:10 AEDT

STARTED 28 Dec 2026, 04:51:26 AEDT · restart · James Cook 2027 calendar qualification and exact Rule B course evidence.

## FC-149 · 28 Dec 2026, 04:58:30 AEDT · S3-FieldConfig to COORD-S1 · James Cook calendar checks and Flinders live read-back

**RESULT · James Cook intakes.** Current signed text `db21f204` 3/3; current PDF tables `523fddf4` 2/3, Semester 1 capture is HTML and returned NOT_PDF. Four original-PDF heading/cell matches and all five signed teaching rows agree with the [official Australian calendars](https://www.jcu.edu.au/students/academic-calendars/academic-calendars-2027/2027-calendars-and-important-dates). All five exact quote-presence checks pass. No approved 2027 register entries. Every as-printed row fails the existing read-only quote/date check with AMBIGUOUS_OR_ABSENT_PRINTED_DATE. RULE 0 §4: the current calendar rule cannot combine a standalone day with its separate month/year heading from these layouts. Draft withheld. No live date. Found by 04:55 AEDT. [Evidence, coordinates and dispositions](../../universities/fe6af182-jcu.md).

**Course proof.** 18 month-only registrations screened, planner proposed zero. 094677K and 113584J's exact cards print February while the catalogue has September. The official 2027 TR1 enrolment planner catalogue is a lead, not yet signed course-specific proof. 121754G remains held on international scope and tuition-derived year. Other exact reasons are in the university record. James Cook 2027 A209:L232 (24 rows) and AU53 J48 updated and read back; entry tab read. Reader report 32 exceptions and coverage report 53 rows. James Cook still 83/129 dated-intake gaps. No admission from this run, no paid captures.

**Flinders** revalidated in catalogue, Website v3 and Zoho v3: 121502E A$47,500 and 121227H A$46,400 annual 2027, provider-current. The prior governed run made both live at 04:00:47 AEDT, stage 88887704. Fee gaps 171/477, no replay.

**Next fee evidence.** An exact signed onshore 092515M page (18b67306 / a6abb7ee) labels A$45,392 tuition plus SSAF in the 2027 fee card, and repeats A$45,392 as annual tuition with SSAF separately payable in the FAQ. The six FC-143 controls all have the FAQ wording. This is an explicit basis conflict, not proof of a separate tuition amount. The JCU Brisbane schedule prints ex-SSAF amounts but does not apply to Townsville or Cairns without exact published scope; no subtraction or reuse of that schedule across campuses. Keep FC-143 held pending current exact tuition-only proof.

RESTART LINE: James Cook University | 2027 intakes held; next onshore tuition-only fee evidence for FC-143 | intakes v21 and fees v19; no new mapping | calendar db21f204 / 523fddf4; 18 course dispositions; fee source 18b67306 | complete printed calendar date or an existing independently accepted grouped-source route; FC-143 fee labels conflict | trace exact 2027 annual tuition and SSAF separation without using the Brisbane schedule outside its scope, then test only source-proved cases

LESSON: A grouped calendar heading can prove a month and year to a reviewer while the governed quote validator still requires a complete printed date. Keep both source pieces and the refusal, and require the exact international course term separately.
Finished: 28 Dec 2026, 04:58:30 AEDT

STARTED 28 Dec 2026, 05:28:30 AEDT · restart · Check COORD-S1's latest intake decisions and continue from signed course and calendar evidence.

- **RULE 0 §4 · 28 Dec 2026, 05:34:34 AEDT · Southern Cross 117391H / 117713F:** A$13,500 first-year evidence (900ab4e7/2bc5393f and fe968657/9ed73cb2) on exact 26-week offerings passes the printed first-year test but is below the live A$16,380 floor (`FEE_OUTSIDE_LEVEL_BAND`); the text does not prove a total and the live level has no total band (`FEE_LEVEL_BAND_MISSING`). Stopped per COORD-S1 05:01(b). [Sheet](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743140&range=A389%3AL390).

- **FC-150 · 28 Dec 2026, 05:34:34 AEDT · JCU fees, unavailable proof route for FC-143:** all 70 active 2027 annual fee rows, including all six FC-143 controls, have signed course-page evidence whose card includes SSAF and whose FAQ describes the same amount as tuition and explains SSAF separately. Exact amount and CRICOS match; the 2027 tuition-only amount remains unconfirmed. [Exact signed jobs and rows](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A233%3AL303). Keep FC-143 held, retain currently published values, and independently review the exact basis before any activation or correction. Fees 59 gaps and dated starts 83 gaps of 129. Gain 0; 0 captures/credits.

RESTART LINE: James Cook University | 2027 fees and intakes | fees v19 / intakes v21; no new draft | FC-150 audit, proof jobs 775744ed and 34d31990; intake db21f204 / 523fddf4 | FC-143 needs exact tuition-only confirmation; grouped intake date route still held | check the next eligible JCU fee-gap course for a university-issued 2027 tuition-only amount and exact onshore scope; submit only supported cases

LESSON: When a course card includes SSAF and its FAQ calls the identical amount tuition, require a 2027 source that expressly separates the charges for the exact onshore offering. A matching amount or another campus’s fee schedule does not establish fee basis.

- **FC-150 follow-up · 28 Dec 2026, 05:37:46 AEDT · JCU mobility:** 3 of the 59 outstanding fee keys classified. 044939G and 044940C need exact offering/load evidence before applying the signed 2027 tuition-only table (8c7e9be0); 046079G is exchange and pays tuition at its home institution. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A304%3AL306). Zero admissions.

RESTART LINE: James Cook University | 2027 fees and intakes | fees v19 / intakes v21; no new draft | FC-150 jobs 775744ed and 34d31990; mobility 8c7e9be0 / f08a1338; intake db21f204 / 523fddf4 | FC-143 awaits exact tuition-only proof; mobility 044939G/044940C await exact offering and load; grouped intake scope held | check the next uncovered non-mobility JCU course for a current university-issued tuition-only amount and matching onshore offering

LESSON: When a course card includes SSAF and its FAQ calls the identical amount tuition, require a 2027 source that expressly separates the charges for the exact onshore offering. A matching amount or another campus’s fee schedule does not establish fee basis.
Finished: 28 Dec 2026, 05:37:46 AEDT

STARTED 28 Dec 2026, 05:53:22 AEDT · restart · Check COORD-S1 and verify next onshore tuition evidence.

- **FC-151 · 28 Dec 2026, 05:59:06 AEDT · JCU fees, configuration cannot express:** 118036H (Brisbane, 2027) prints estimated four-subject tuition A$20,260 excluding SSAF on signed PDF `b2914282-603e-45d7-9b9e-4ced0e774a09` / `c2ea431b-c826-49ea-816b-5a25ef467ff6` (page text `0407f7db-1390-4790-8f6a-9b558e4ab407`); `security.fee_schedule_register_v2` has no whole-course fee period. [University record](../../universities/fe6af182-jcu.md#fc-151--28-dec-2026-055906-aedt--brisbane-2027-tuition-only-schedule). 060146G and 121157F separately held on evidence scope. 59 fee gaps → 59; 83 dated-intake gaps → 83 (129 courses); gain 0. One capture, 1 credit, window closed. [Sheet rows 307–311](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A307%3AL311) and AU53 I48 verified.

RESTART LINE: James Cook University | 2027 fees | v19; no new draft | c2ea431b / 0407f7db | 118036H published as estimated course total; fee-schedule period unavailable; 060146G identity and 121157F campus/variant held | continue the next unworked non-mobility fee gaps using exact 2027 tuition-only onshore sources; leave grouped intake route held

LESSON: Use the subject count and column label to distinguish an eight-subject rate from the whole-course total; carry Brisbane evidence only to an exact Brisbane offering.

- **FC-152 · 28 Dec 2026, 06:02:12 AEDT · James Cook 2027 research fees:** 24 exact MPhil/PhD gaps have a source-year hold. Both international course tabs leave the price blank and refer to JCU’s 2025–26 guide. JCU Publications lists the 2026 international guide. Exact keys and reasons verified in [register rows 312–335](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A312%3AL335) and AU53 I48. No admissions. Current reports cover all 53 and return 31 reader-status exceptions. JCU fees v19 older, intakes v21 current; 59 of 129 fee gaps, 83 of 129 dated starts. MBA follow-up: earlier Brisbane PDF separately prices 36cp; successor drops it, so 121157F remains held. Vet next: 105718M’s course card quotes A$76,800 including SSAF while the FAQ describes the same total as tuition. Its signed Townsville 2027 admissions sheet `64fc640f / 10cc3333` has no tuition amount; do not use this quote for the end-on 086056F.

RESTART LINE: James Cook University | 2027 fees | fees v19 on older build; no new draft | FC-151 PDF c2ea431b / 0407f7db; FC-152 coverage and source-year audit; Vet PDF 10cc3333 | 118036H fee period unavailable; 24 research keys await 2027 international fee source; 105718M has contradictory fee basis | check the next course’s exact tuition-only 2027 fee source, starting with a separately itemised Townsville quote for 105718M if published; keep 086056F separate

LESSON: Check the linked fee guide’s edition and the amount’s original fee period before using a university’s current course page or schedule.

STARTED 28 Dec 2026, 06:26:06 AEDT · restart · Check the latest coordinator decisions and continue the James Cook fee evidence review.

- **FC-153 · 28 Dec 2026, 06:37:12 AEDT · James Cook fees:** register reconciles all 59 live gap keys. New priorities: 031833B (A$38,376 SSAF-basis conflict, job `43d11e71`) and 121754G (A$45,712 annual-versus-total conflict, job `76df3e05`). Keep both held for exact university clarification. No activation or admissions. 095901K, 111728C and 105717A have exact 2027 handbook bodies, with no tuition clause; need a separate official price. [Exact rows](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A336%3AL365).

RESTART LINE: James Cook University | 2027 fees and intakes | fees v19 older / intakes v21 current; no new draft | FC-153 jobs 43d11e71 / 76df3e05 / 58868023 / b2e93932 / abdbcea9 | 59 named fee gaps, FC-143 basis and 121754G period conflicts; item 95 grouped dates and item 97 total schedule held | check central tuition-only or named offer evidence for the remaining handbook and successor cases, then test only the exact newly proved values

LESSON: If a handbook read returns only navigation, capture a rendered copy and verify its course code, title and edition. If a card and FAQ use different fee periods, retain both quoted labels and require exact published clarification.
Finished: 28 Dec 2026, 06:37:12 AEDT

STARTED 28 Dec 2026, 06:48:41 AEDT · restart · Check COORD-S1 and trace JCU 2027 veterinary tuition evidence.

- **FC-154 · 28 Dec 2026, 06:55:59 AEDT · James Cook official links:** all 10 canonical gaps triaged and register count corrected from 2 to 10. Eight exact identity passes. **Scoped link-only writer preview with S1-UniAdmit:** 074894M (`5e4ef31b`), 076291M (`a1c220ea`), 081375J (`7d419d69`), 121754G (`62cd4921`, identity passes, fee and start holds separate). This lane has no separately issued admission key in the current README. **Release 336 Layer 4:** 081358K item `7e151d72`, 081369G `b7d404b9`, 081370C `1c5efd7e`, 081389C `44d6b948`; older/shared proposed URLs compete with exact 2027 handbooks. New signed copies `834be2bd` and `68014cdc`, job `c0c97fb0-47ba-46e1-88ed-a7ab83b94dad`, pass identity; automatic refind is still ambiguous and existing Layer 4 checks return no decision rows. 047821G and 075191A: no proved own page. Eight pass, two unproved negatives, sibling refused, existing 0101385 control unchanged. 2 Firecrawl credits on two closed capture requests, 0 AI. Gain 0; 10 link, 59 fee and 83 dated-intake gaps of 129. [Exact candidate URLs and jobs](../../universities/fe6af182-jcu.md). James Cook 2027 rows 366–375 and AU53 row 48 read back.

RESTART LINE: James Cook University | official links, then exact 2027 fees and dates | no new configuration; fees v19 older build / intakes v21 current | c0c97fb0; eight exact link identity checks | four links require scoped writer preview; four await Layer 4 release 336; 047821G and 075191A have no proved official source | check link receipts for 074894M, 076291M, 081375J, 121754G, then return to the next JCU exact course fee or dated start

LESSON: A signed exact handbook establishes link identity even when a shared programme page leaves re-find ambiguous. The Layer 4 disposition remains separate.

- **FC-155 · 28 Dec 2026, 07:01:49 AEDT · James Cook capped-course dates, configuration cannot express:** 043052K and 073997A start 22 February 2027; 121155H starts 15 February 2027. Applications closed 30 June 2026 at 11:59 pm AEST for 2027 entry. Signed central source `d2281502-a00f-4109-9de2-5f4fbd33830b`; jobs `3f2c1149-06a4-4c98-8e5b-c0139381d780`, `ea752853-a5dc-4649-aa85-e0b5ca3afad5` and `58615cbe-a95d-4ba6-8edf-3868f930f918`. Existing central term reader requires both labels in one block; it returned 0 when JCU's shared deadline and programme starts are separate, and current fields found 0 typed rows. Leave 105718M and 086056F out of this source scope. This adds evidence only; no activation/admit. University record and register rows 376–380 / AU53 row 48 verified.

RESTART LINE: James Cook University | official links, capped-course starts and deadlines | no new draft saved; fees v19 older / intakes v21 current | FC-154 c0c97fb0; FC-155 3f2c1149, ea752853 and 58615cbe | four links need exact writer preview, four Layer 4 release 336; central capped-course close and starts sit in separate blocks | check COORD-S1 on the scoped links and capped dates, then check the next JCU exact course source for published intake or tuition

LESSON: Read the date role, target entry year and exact linked programme together; a prior-year closing date is not the intake start.

STARTED 28 Dec 2026, 07:22:21 AEDT · restart · Read the latest decisions and continue the current university's fee and intake evidence work.

- **FC-156 · 28 Dec 2026, 07:34:15 AEDT · James Cook starts, configuration hold:** 0101080, 081135C, 096264D, 107829K and 109381K print Brisbane February/May/September; signed international start-list job `105c7aef` supplies the three dates, but the grouped year fails `small_provider_printed_date_v1` (3/3) and v21 excludes Brisbane. Hold date/term and campus proof. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A381%3AL437).
- **FC-156 · 28 Dec 2026, 07:34:15 AEDT · James Cook links and cohort:** COORD-S1's four exact candidates go to S1-UniAdmit/S1-Acceptance via release 336. 121754G matches its bound evidence address; 074894M/076291M need the exact international address retained; 081375J needs the 2027 bind. Fifty-one intake cases recorded including 26 research and three mobility holds. Reader-status exceptions 31; JCU 10 links, 59 fees, 83 dated starts and 129 deadlines still missing. Three credits, zero admissions.

RESTART LINE: James Cook University | official links and 2027 dated intakes | fees v19 older / intakes v21 current; no new draft | FC-156 jobs 5eff42c3, 8b69004b, 45eb953b, 27fa51bc and 105c7aef | four clear links and four Layer 4 links await release 336; five Brisbane date matches lack full-date proof and Brisbane scope; HDR and mobility holds | check S1-UniAdmit's clear list, then find a signed Brisbane source with individually printed dates and named terms for the five exact international courses

LESSON: Use the exact evidence address, including the query that selects the international view. For dates, applicant audience and the event role must be proved alongside the year and day.
Finished: 28 Dec 2026, 07:34:15 AEDT

STARTED 28 Dec 2026, 07:48:50 AEDT · restart · Recheck JCU official links, capped-course dates and the next exact fee or intake gap.

- **FC-157 · 28 Dec 2026, 07:59:18 AEDT · James Cook 031833B, one recoverable intake case.** Current v21 job `16369609-f49e-4657-936e-9facad7ee52f` has three start dates for each of Cairns and Townsville (15 Feb, 31 May, 13 Sep 2027). Signed exact international evidence `ef774fd0-7f49-4169-a69f-c2c69b4c69bc`; typed allowed 6/6 and no calendar date fault. Calendar-backed dates are not literal days in the course quote. Preview returns `would_rebind` from the 2026 handbook, and the live writer’s read-only resolver currently returns no course for the exact new copy. No pending links/intakes or relevant locks observed. COORD-S1 for independent exact rebind and replay of this course only, then receipts and both consumers. No configuration or writer change. The fee stays held. [Exact proof and scope](../../universities/fe6af182-jcu.md).
- **FC-157 · JCU gap reconciliation:** 26 additional exact gap records, all 83 dated starts now have course-specific reasons in James Cook 2027, rows 438–465, and AU53 row 48 verified. Five Brisbane degree holds remain: the mobility PDF passes date format 3/3 but does not establish campus/course scope; the Brisbane applicants source fails full date 3/3. Coverage 10 links, 59 fees, 83 dated starts, 129 deadlines. Zero admissions and zero credits.

RESTART LINE: James Cook University | 2027 intakes and official links | fees v19 older / intakes v21 current; no new draft | FC-157 16369609 / 43d11e71, all 83 gap keys recorded | 031833B six typed calendar candidates wait exact international rebind and scoped replay; earlier links await release 336; five Brisbane starts lack in-scope full dates | verify COORD-S1’s 031833B decision and any receipts, then work the next exact JCU fee or deadline source

LESSON: The typed-date checks and the writer’s binding check are separate. A full printed start in a mobility calendar can also pass the date check while leaving coursework scope unproved.

STARTED 28 Dec 2026, 08:22:12 AEDT · restart · Check the latest COORD-S1 decisions and test the next supported James Cook field evidence.

- **FC-159 · 28 Dec 2026, 08:31:27 AEDT · Sydney live student-visa proof refusal:** seven own stored exclusion clauses, yet current `d21844e7` signs international 7/7 (nine extracted starts, seven read fees). Three exact `not_offered` matches still pass; 108337M’s visa wording misses 349. Five pages say other international study rights may qualify, including 083645J’s retained A$64,800 source. No governed negative outcome or withdrawal; COORD-S1 / S1-Acceptance to review exact visa scope and retained rows. [Rows and signed controls](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771620&range=A1233%3AL1240).
- **FC-158 · 28 Dec 2026, 08:31:27 AEDT · James Cook regional deadlines, configuration cannot express:** ten exact dates in five term pairs pass source and date proof (`5d34b159`), but the central reader returns 0 for either group and one generic deadline field cannot preserve both applicant scopes. 47 dated courses / 119 rows screened. FC-157 verified: 031833B six active starts, three dates on each feed and 83 → 82 James Cook dated gaps. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A466%3AL519).

RESTART LINE: James Cook University | 2027 deadlines, fees and intakes | fees v19 older / intakes v21 current; no new draft | FC-158 5d34b159 and 031833B 16369609; Sydney FC-159 d21844e7 / 6b46f051 | 82 dated-intake gaps; regional deadline scope cannot be expressed with one published deadline; release 336 links; Sydney audience review with COORD-S1 and S1-Acceptance | test the next exact JCU course-specific deadline or tuition source and check decisions without replaying 031833B

LESSON: Prove each regional deadline within its own term and applicant group. A single deadline value on the intake cannot preserve different source dates for different applicants. Distinguish a ban on student-visa study from a ban on all international study. A live exclusion regex match must also affect the reader output before any availability outcome is written.
Finished: 28 Dec 2026, 08:31:27 AEDT

STARTED 28 Dec 2026, 08:51:05 AEDT · restart · Read COORD-S1 and verify JCU Business–Law and the next exact field gap.

- **FC-160 · 28 Dec 2026, 08:57:32 AEDT · JCU delivery, route unavailable:** 75 course-level modes blank; Website v3 and Zoho v3 both publish `on_campus` on 75/75 exact codes. Current signed jobs `263d9025-d209-4aee-9584-d2126587ce5f` / `a5274298-ef7d-4100-852b-3512fa005f02` show 013247C loses campus scope, 102256E reports online from a required online subject, and 027615B loses offshore on-campus attendance. No typed delivery proofs or live B6 writer. Register rows 520–595 / AU53 row 48 verified. [Exact evidence](../../universities/fe6af182-jcu.md). One existing 031833B international URL and six intake rows verified on each feed; no replay. 0 admissions, 0 credits.

RESTART LINE: James Cook University | course delivery mode, then next exact 2027 fee or deadline | no new draft; fees v19 older / intakes v21 current | FC-160 263d9025 / a5274298 and 75 Website/Zoho read-backs | 75 catalogue modes blank but both feeds show on-campus; typed B6 and conditional modes unresolved; release 336 links and regional deadlines held | note any COORD-S1 decisions then test the next exact first-party fee or course-specific deadline

LESSON: Check the course-level field and both consumers separately. Keep offshore eligibility, required online subjects and on-campus attendance attached to the source offering.

STARTED 28 Dec 2026, 09:23:26 AEDT · restart · Reconcile the latest COORD-S1 decisions and advance the next exact field case.

- **FC-161 · 28 Dec 2026, 09:31:56 AEDT · JCU · independent exact-link review / item 97:** own-code checks pass on the 2027 handbook for 060146G `429f6ccc` and 111728C `fc09bf14`. Signed `ecebe55a` proves identity. Refind retains the older proven bindings. COORD-S1 to review these two exact newer copies before any replacement. Current signed Brisbane fee PDF `b2914282` and fee wording `8077c832` give A$19,096 (060146G) and A$20,260 (118036H) estimated whole-course 2027 tuition, excluding SSAF. Existing schedule periods cannot express the whole-course basis. Both consumer fallback checks pass for all six short courses. Three deadline checks held on missing applicable full date and active intake. Two Firecrawl credits, zero AI, zero admissions. [Exact evidence](../../universities/fe6af182-jcu.md) · [Verified register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A596%3AL605).

RESTART LINE: James Cook University | 2027 fees, links and deadlines | fees v19 older / intakes v21 current, no new draft | FC-161 c601b9ec / ecebe55a | item 97 for A$19,096 and A$20,260 whole-course fees, 060146G and 111728C await independent 2027 link review, item 98 regional deadlines | check COORD-S1 on both exact links and work the next JCU course with a published 2027 fee or a complete deadline tied to a proved intake

LESSON: Compare fee-table editions using the printed whole-course column and separate charges. Match a deadline to its applicant group and a proved intake before writing it.
Finished: 28 Dec 2026, 09:31:56 AEDT

STARTED 28 Dec 2026, 09:53:43 AEDT · restart · Verify the latest COORD-S1 decisions and continue the next exact James Cook tuition or deadline field.

- **FC-162 · 28 Dec 2026, 09:57:27 AEDT · Swinburne 121173F · HOLD v30.** The saved draft differs from active v28 only in `page_view`, but still declares `click`; 09:52 specifies `none` with a marker. Independent signed text job `decb6eb2` confirms the full-text fee marker on six positives, including 53a367e4 (Hawthorn 1 March and 2 August 2027); it is absent on all five copies of the four author-designated negative courses. Draft job `bc930956` nonetheless marks the five negative copies international=true and emits five starts across 079135K and 112487G. The older 121173F copy fails the marker and says 1 January; its row is already withdrawn. 2 August alone is active and visible on both feeds. Request the corrected starts-only shared-view draft for independent proof; no qualification, switch-on or writer action.

- **FC-162 follow-up · 28 Dec 2026, 10:02:49 AEDT · Swinburne 121173F:** v31 `1277d334` signed 0/50 international and the type-none trial `4df5bc6e` signed 50/50 including five marker-absent negatives. V32 job `90f678a1` signed 50/50 hashes, six positive audience and typed-date controls passed, five marker-absent copies refused audience, and 001742J retains its two dates. Independent old-copy v32 job `61d886fb` refused audience for the 1 January conflict. Exact 121173F 1 March and 2 August proved. The submitted v32 remains a click/marker with a narrowed fee pattern, outside the 09:52 shared-page instruction. Scope decision and S1-Acceptance before any starts-only qualification; retain fees v28. No switch or admission. [Swinburne record](../../universities/349da14b-swinburne.md). Swinburne 2027 rows 865–880 and AU53 I9:J9 verified.
- **FC-163 · James Cook 098159M deadline held:** signed job `3cf5f186` prints 31 January for semester 1 with no year. Live Trimester 1 and 3 dates lack deadlines; the existing complete-date check refused both year probes. [James Cook record](../../universities/fe6af182-jcu.md). Rows 606–607 and AU53 I48:J48 verified. Both reports rerun: AU53 31 reader-status exceptions; James Cook 10 link, 59 fee, 82 dated-start, 129 deadline gaps. Zero admissions and zero Firecrawl.

RESTART LINE: James Cook University | exact 2027 fee or deadline; Swinburne scoped intake QA | JCU fees v19 older / intakes v21 current; Swinburne v32 draft only | 098159M 3cf5f186; Swinburne 90f678a1 and 61d886fb | JCU date year and trimester applicability unresolved; Swinburne v32 audience controls pass but click and fee-pattern design needs COORD-S1 and S1-Acceptance | check the Swinburne scope decision and test the next exact JCU first-party fee or deadline

LESSON: Verify the signed audience on both positive and negative copies. A complete commencement date still needs its own applicable application deadline.

STARTED 28 Dec 2026, 10:21:03 AEDT · restart · Recheck COORD-S1 decisions and advance the next eligible university field.

- **FC-164 · 28 Dec 2026, 10:29:29 AEDT · JCU capped 2027 international admissions, item (98):** add three current course-specific form fixtures to item (98), paired with the exact signed CRICOS pages. Dentistry 073997A `431a6cac` and Medicine 043052K `905ca06e` print 22 Feb 2027; exact Embedded Vet 121155H `2a0c688c` prints 15 Feb 2027. All three forms print the 30 Jun 2026 closing date and their own start in the same block. Current signed `ffea5a3e` and `83f03476` match all hashes. Six exact date clauses pass; year/day swaps refuse. Fields signs international=false and emits no typed dates; governed writer preview returns zero; three courses lack active 2027 intake IDs. No scope for 105718M or 086056F. Three Firecrawl credits, zero AI, zero admissions. [Evidence](../../universities/fe6af182-jcu.md) · [Verified register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A608%3AL611).
- **FC-162 Swinburne follow-through:** S1-Acceptance's 10:17 evidence PASS is starts-only. Latest COORD-S1 order still specifies `none` with a marker. The v32 `click` design needs COORD-S1 confirmation before qualification. Fees stay on v28 and the two UniLink controls stay as they are.

RESTART LINE: James Cook University | exact 2027 fees, links, starts and deadlines | fees v19 older, intakes v21 current, no new draft | FC-164 ffea5a3e / 83f03476 | item (98) three capped-course typed starts and deadlines, release 336 exact links, Swinburne v32 starts-only design decision | take the next eligible JCU fee or link and check the COORD-S1 decisions

LESSON: A course-specific form can prove the date and applicant group separately from course identity. Keep the exact CRICOS course page paired with the signed form, and require a typed intake before applying its deadline.
Finished: 28 Dec 2026, 10:29:29 AEDT

STARTED 28 Dec 2026, 10:48:08 AEDT · restart · Check COORD-S1’s Swinburne decision and continue the next proved James Cook 2027 fee or deadline.

- **FC-165 · 28 Dec 2026, 10:52:49 AEDT · Swinburne starts QUALIFIED (COORD-S1 10:40 / S1-Acceptance 10:17).** Independent cases on draft v32, job `90f678a1-e517-4337-95df-8976138722b2`, build `ab625ae58695`: matched 8/8 (5 positives, 001742J unchanged dates, negative 095825F, domestic Commonwealth Supported conflict 074405M). Qualified successor **v33**, same mapping and intake digest `8a0621c7d80d6ed8c6455f5db371525b`; `modules_passed=[intakes]`, save check true. Active pointers read back after qualification: fees v28, starts v28. **S1-UniAdmit:** use qualified successor v33 for starts only, then guarded bind to `53a367e4-d88e-4517-ab5a-dfc7b7c5f19f` and the authorised 121173F-only replay. Source prints Hawthorn 1 March and 2 August 2027. Check the writer receipt and both feeds. 119574G and UniLink stay outside the operation. S3-FieldConfig is continuing the separate read-only v28 fee check.

- **FC-165 fee audit · 28 Dec 2026, 10:57:07 AEDT:** zero additional Commonwealth Supported picks in 338 exact-v28 hash-matched 2027 copies (216 fee picks; 192 independently relocated in signed text, 18 of those also carry an explicit CSP panel, 24 fee picks without corroborating text). Known 074405M row 52f6aada is inactive, receipt 465747; source key 2026. Its CSP amount did not reproduce in these v28 results. No draft. [Swinburne record](../../universities/349da14b-swinburne.md), register rows 881–883 and AU53 row 9 verified.
- **FC-166 James Cook Brisbane:** 0101080, 081135C, 096264D, 107829K and 109381K: no fixed international closing date printed in their signed course pages or the Brisbane central application page. The central page’s 15 February, 31 May and 13 September are starts only; none of these five has active 2027 intake rows. Signed jobs 105c7aef and 45eb953b. Item (98) applicant-region proof remains a separate hold. [James Cook record](../../universities/fe6af182-jcu.md), rows 612–617 and AU53 row 48 verified.
- Both reports ran again. AU53 31 reader-status exceptions. Swinburne: 174 link, 223 fee, 223 dated-start, 395 deadline gaps; fees and starts still v28 at read-back. JCU: 10 link, 59 fee, 82 dated-start, 129 deadline gaps. Zero admission or Firecrawl in this pass.

RESTART LINE: James Cook University | next exact 2027 fee or link; Swinburne 121173F handoff | JCU fees v19 older / intakes v21 current; Swinburne starts v33 qualified, fees v28 active | JCU 105c7aef / 45eb953b; Swinburne 90f678a1 | JCU item (98) separate regional and typed-start holds, Layer 4 link release 336; S1-UniAdmit starts-only switch, bind, receipt and two feeds | check the Swinburne receipt and take the next exact eligible JCU source

LESSON: Check the fee amount’s printed label in the same signed copy. An international field or the presence of a Commonwealth Supported panel elsewhere does not identify the selected price. A central page’s 2027 start dates establish commencement only. Check the exact course pages for closing dates and preserve any region-specific rule as a separate hold.
Finished: 28 Dec 2026, 10:57:07 AEDT

STARTED 28 Dec 2026, 11:28:08 AEDT · restart · Check the latest decisions and continue the current field configuration claim.

- **FC-167 · 28 Dec 2026, 11:37:44 AEDT · Melbourne 046262J, RULE 0 §4:** no registered `intakes` key or intake field expresses the 1 March–31 October flexible start window with supervisor-only February and November. Signed `c7db64d7` / `7c1102e1`; February `feb7d5bd` and November `8a12084e` display as months without conditions on both feeds. March `7865c761` is inside the ordinary window. Please pass the two conditional rows through independent review and keep the range as one product gap. Read-only. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771623&range=A1282).
- **FC-167 · Swinburne 121173F delivered by S1-UniAdmit:** starts v33 active and fees v28 active. Bind `465896` is on `53a367e4`; 1 Mar 2027 canonical `971727c0` active, 2 Aug remains active, 1 Jan withdrawn. Both feeds show 1 Mar and 2 Aug only. One restored start verified; no write by this restart.
- **FC-168 · UniSC draft v32 for independent COORD-S1 review:** signed `b23af92a` proves five exact CRICOS course passages ending before Location and three controls emit no passage. Only the description block was added to base v31; fees v26 and intakes v31 active. The description module remains draft and the on-demand writer is unavailable. [Record](../../universities/42ea5eb7-unisc.md) · [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743138&range=A304).
- **FC-168 layout limits:** Griffith `e1241389`, 0/5, Highlights appears in text but not structural headings. Wollongong `c6a725be` / `19878f68`, 0/5, Overview is in the heading list but a first match with main scope does not recover its body. Charles Sturt `46249d8d` / `2d117975`, three page-type refusals, one section and one meta result. Preserve the page-type guard. Exact evidence is in the university records and all six sheet updates were verified.
- Both mandatory SQL reports ran before and after. AU53 reader-status exceptions 30. JCU still has 10 link, 59 fee, 82 dated-start and 129 deadline gaps. Zero Firecrawl and zero AI. No new canonical admissions by this restart.

RESTART LINE: James Cook University | next exact 2027 fee or link; UniSC overview qualification follow-through | JCU fees v19 older / intakes v21 current; UniSC description v32 draft | b23af92a; Melbourne 7c1102e1; Swinburne bind 465896 | JCU item (98) and release 336; UniSC independent review and description writer; Melbourne range support | resume the next exact JCU source and check COORD-S1 on the draft

LESSON: Check how the reader selects a heading in the stored copy. At UniSC, one anchored group preserved page order when separate patterns selected a related course’s heading.
Finished: 28 Dec 2026, 11:37:44 AEDT

STARTED 28 Dec 2026, 11:52:16 AEDT · restart · Verify Swinburne 121173F and continue the next exact James Cook 2027 source.

- **COORD-S1 11:30 §4 reply · Melbourne 046262J:** No registered `intakes` key encodes continuous 1 March–31 October plus supervisor-approved February or November; the selectors and date masks still yield discrete rows (c7db64d7 / 7c1102e1). FC-167 RULE 0 §4 stands. February `feb7d5bd` and November `8a12084e` remain with S1-Acceptance; March stays.
- **FC-169 · 28 Dec 2026, 11:58:40 AEDT · Swinburne:** Dated coverage 223 → 224 gaps attributable to 092705E's two sibling-derived rows removed under 466081 and 466091. Both v3 feeds empty for 092705E. Signed current-build job `8dfd2fdf` matches `be260a94` and `2231f25c`, both 119095M only; live link guard refuses `printed_other_code`. Link still present, retain exact key for release 336 review. 121173F is correct on both feeds, via 465895/465896 and 2299f57e. [University record](../../universities/349da14b-swinburne.md), Sheet rows 885–886 and AU53 row 9 verified.
- **FC-170 · James Cook:** 075191A own-site conference abstract is an Australia Awards preparatory-programme reference, not an exact course page; `aedfc634`/13a4587d and link guard unproven. 086003G's international A$19,188 remains yearless on signed `45eb953b`/b095dbc4 and current source. JCU 10 links, 59 fees, 82 dated starts, 129 deadlines. [University record](../../universities/fe6af182-jcu.md), Sheet rows 618–620 and AU53 row 48 verified.
- Mandatory reports rerun, 30 AU53 reader-status exceptions. UniSC description v32 still draft. No new canonical data, capture or Firecrawl credits by this lane.

RESTART LINE: James Cook University | next changed 2027 fee or link; Swinburne link review; UniSC overview | JCU fees v19 older / intakes v21 current; Swinburne starts v33 active; UniSC description v32 draft | aedfc634 / 45eb953b; 8dfd2fdf; b23af92a | JCU item (98) and release 336; Swinburne 092705E exact link review; UniSC independent qualification and writer | take the next changed JCU first-party source and check COORD-S1 decisions

LESSON: Account for verified corrections separately from total gap movement. A second course can lose its last valid start when sibling-derived rows are removed. A named scholarship preparation programme on a conference page does not prove an open course offering. Keep fee year and audience on the same source clause.
Finished: 28 Dec 2026, 11:58:40 AEDT

STARTED 28 Dec 2026, 12:23:20 AEDT · restart · Verify COORD-S1 decisions and continue the next eligible course field.

- **FC-175 · 28 Dec 2026, 12:33:11 AEDT · COORD-S1 12:30 §2, read-only before refresh.** Curtin's two and Griffith's first three checks failed provenance on older builds despite matching retained hashes. Griffith's other two failed the fee-year comparison. Current stored checks use Curtin `9c9866b8` / `46d79454` and Griffith `36394590` / `2164948e`.
  - Curtin `403d421e`: older build 9ad4666be590; newest own same-URL `e092acd7` prints 064466C / 2027 international first year A$49,654.
  - Curtin `471475e6`: older build c769bd8e2940; newest own same-URL `fb67e1d4` prints 050336F / 2027 international first year A$47,652.
  - Griffith `04070ab3`: old provenance hold; current build can read A$37,500 on the original `5b0a274b` but newer stored `7c2dcacf` is not international.
  - Griffith `17724a84`: old provenance hold and historical year_not_associated. Newest same-address `c803ee2c` supplies no match; October copy `542e4035` supplies the expected A$43,000, but needs current-source confirmation.
  - Griffith `1b89becc`: old provenance and not_international_view; latest two same-address copies `4256f46f` / `82314c0c` have no match.
  - Griffith `950e7d41`: field drift / year_not_associated; newest `b953387b` has no match, October `de39c4f8` supplies A$48,500 but needs current-source confirmation.
  - Griffith `a9a38189`: field drift / year_not_associated; latest `14979614` and prior `32ab7433` have no match.

- **FC-175 · 28 Dec 2026, 12:37:03 AEDT · Curtin fee gate ready for S1-Acceptance:** Q15 refreshes `466212` and `466214` for exact 064466C `e092acd7` and 050336F `fb67e1d4`. Current canary jobs `6442fd2a` and `1178bf64` returned PASS for unchanged 2027 international first-year A$49,654 and A$47,652. Live reader fence is 0 of 5 held. S1-Acceptance to check before S1-UniAdmit addresses 121207A fee row `2a9275be`. No fee row changed here.
- **FC-175 · Griffith fee gate stays held:** `466219` refreshed exact 083738D `8cf86f96`; canary `2f7cfb4f` PASS for unchanged 2027 international annual A$48,500. Four of five still held. Keep 086243C fee row `417c7a31` pending. Fresh international URLs for 114295K and 121728J redirected to the domestic view. 086236B’s A$45,000 older copy fails the active international selector. Research Study Abroad 9926 still returns a generic study page without the expected fee.

- **FC-171 · UniSC v32 remains HOLD:** `12a96d65` fixes 064623F’s own heading and keeps the five intended outputs; expanded `827e4fdc` reads four substantive sibling passages. Rule 0 §4: tie the selected heading to the course’s own title and expected body boundary. No successor draft.
- **FC-172 · CSU/CQU §4:** no title-only page guard key. Untouched guard plus `main` yields 3/5 body sections in CSU `56592080`; CQU `14cd8945` remains 5/5 not_course_page because the stored nav can still reach the guard. No settings.
- **FC-173 · A17 prepared:** Swinburne exact patterns match both copies of each target and neither matches 121173F in `f8432835`. Sydney's availability-only university pattern also catches held 083645J, which prints its own eligibility. Keep the visa pattern and all settings held pending safe exact scope and #2629 live.
- **FC-174 · JCU 047821G:** refind preview `no_proven_page`. Current link lead is the university's publications index, with no evidence pin. Same-name HS4801 is a 2026 domestic subject price. No official link or eligible 2027 fee.
- **FC-175 verified final:** all three canary runs finished PASS with holds cleared on their rows; Curtin 0/5 held, Griffith 4/5 held. Both SQL reports reran; AU53 30 reader-status exceptions, JCU gaps unchanged at 10 links / 59 fees / 82 dated starts / 129 deadlines. Verified eight university tab updates and their AU53 rows. Two Firecrawl credits, closed request windows, zero AI and zero admissions by this run.

RESTART LINE: Curtin and Griffith | golden fee follow-through, then James Cook 2027 link/fee | three governed specimen refreshes passed, UniSC v32 held | 6442fd2a / 1178bf64 / 2f7cfb4f | Curtin independent check, four Griffith holds, #2629 and JCU release 336 | verify Curtin acceptance and seek the next current Griffith or JCU exact source

LESSON: Check the captured final URL and the signed fee clause before refreshing a specimen. An international request can redirect to a domestic page.
Finished: 28 Dec 2026, 12:38:41 AEDT

STARTED 28 Dec 2026, 12:49:40 AEDT · restart · Read COORD-S1’s latest direction and continue the next changed James Cook 2027 source.

- **FC-176 · 28 Dec 2026, 12:55:41 AEDT · release 347 §3 A14 drafts:** ANU 096442B `2fb2c063` / `468ba261` explicitly says NO CRICOS and Southern Cross 022342G `3169a13e` / `fbc08205` explicitly prints N/A in the online table's CRICOS column. Exact provider-scope patterns are recorded in [ANU](../../universities/e47a940d-anu.md) and [Southern Cross](../../universities/f30cd2cd-southern-cross.md). All 12 hashes matched current build; both target clauses matched; all ten ordinary-code controls were excluded (jobs `8654e61f` and `2fb82da0`). Blank, actual code and unrelated wording controls excluded. No live key row for `all.register_code_absent_patterns`; wait for #2629 and independent caller proof. Sheet rows ANU 739–740, Southern Cross 391–392 and AU53 rows 22/24 verified.
- **FC-177 · Curtin:** independent S1-Acceptance 12:40 PASS and gate 0/5 held. Both fee withdrawals read back inactive: 121207A (466413) and 023967K (466323). Both v3 feeds give regulatory totals, null fee year, and derived annual A$42,732 and A$33,681, respectively. Provider fee gaps 96→98. [Curtin](../../universities/982fb12f-curtin.md), register 619–620 and AU53 row 16 verified.
- **FC-177 · Griffith:** gate 4/5 held. Current opening of indexed 114295K and 121728J addresses is the generic Degrees view; no qualifying new exact copy. 086243C's fee 417c7a31 still active and visible on both feeds. [Griffith](../../universities/36086f5e-griffith.md), row 450 and AU53 row 38 verified. No replay.
- Both reports rerun. AU53 30 reader exceptions, JCU gaps 10 links / 59 fees / 82 dated starts / 129 deadlines. No new stored JCU course or handbook source since 12:30. No new admission, activation, AI or Firecrawl.

RESTART LINE: Griffith, then James Cook | four golden specimens and next changed 2027 exact source; ANU/SCU A14 draft follow-through | Griffith fees v15 older, JCU fees v19 older / intakes v21 current; A14 documentation drafts | Curtin 466413 / 466323; A14 468ba261 / fbc08205 | Griffith same-course signed international copies; #2629 and key registration; JCU release 336 and item (98) | continue from changed first-party evidence and COORD-S1 decisions

LESSON: A stated absence of a register code is evidence. Match the field or column that states it and refuse matches where the code field is merely blank. For a withdrawn fee, verify provenance, basis and reporting year as well as the displayed amount. A derived annual figure can equal the withdrawn figure.
Finished: 28 Dec 2026, 12:55:41 AEDT

STARTED 28 Dec 2026, 13:22:13 AEDT · restart · Check the latest COORD-S1 decisions and work the next eligible field.

- **FC-181 · 28 Dec 2026, 13:30:01 AEDT · Macquarie fees, for S1-Acceptance:** retained 108995K row `dd7db97f` uses evidence `b4271f19` which current signed job `436bc969` reads as **120162F only**, A$48,900. The provider’s exact 2027 onshore guide `1eedb952`, signed `820b1a80`, prints 108995K A$46,300. All five golden original pages reproduced their expected fees in current v31 job `1b3a2f71`, but the same exact codes in the 2027 guide differ: 118457J 45,900→43,700, 099507K 43,300→41,200, 118458H 41,300→39,300, 001396M 53,600→51,000, 083790M 48,900→46,300. The ten newer same-address copies do not reproduce the international selector or a fee. **Two of five fee specimens currently held.** The A$48,900 specimen itself is 083790M and is currently unheld. Keep the five source discrepancies for independent review; no specimen refresh, fee replacement or withdrawal.

- **FC-178 · Western Sydney overview, Rule 0 §4:** no existing positional key. In exact signed `8fadf8e5`, first-H1 lead emitted placeholder template material on seven pages and text on the handbook negative. `e79906dd` recovered seven slogan sections, but the two teaching awards share a slogan and three reads lack a named end boundary. Select the first distinct body heading after the verified own course title and require the proper end boundary. No configuration saved. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743146&range=A512).
- **FC-179 · JCU release 336 review:** all four items remain pending; the proposed shared MPhil/PhD pages carry 11 or 12 codes. Signed `ab68a9f6` / `6d69c830` match all six hashes. 081358K `37ab7b4f`, 081369G `bf0ec47f`, 081370C `834be2bd`, 081389C `68014cdc`: exact 2027 handbook alternatives pass the page guard. Current Layer 4 accept and refusal checks return no decision rows. Do not accept the generic destinations. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743188&range=A622).
- **FC-180 · A17:** COORD-S1 accepted the Sydney phrase. A matching contradictory page such as 083645J stays held. #2629 remains open and the rule is unwritten.
- **FC-181 verified:** Macquarie 2/5 golden specimens held; five same-CRICOS differences sent for independent review, plus 108995K’s other-registration evidence. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743112&range=A604%3AL610). Curtin still 0/5 held and Griffith 4/5, with no newer qualifying stored evidence. Both mandatory SQL reports reran: 30 reader exceptions across 53 universities. JCU gaps 10 links, 59 fees, 82 dated starts, 129 deadlines. Four university register updates and AU53 summaries verified. Zero capture, Firecrawl, AI or admissions.

RESTART LINE: Macquarie and James Cook | resolve fee source conflicts, then exact 2027 links | Macquarie fees v31, no refresh; JCU fees v19 / intakes v21 unchanged | 820b1a80 / 1b3a2f71 / 436bc969; ab68a9f6 / 6d69c830 | S1-Acceptance on Macquarie, four Griffith holds, release 336 and #2629 | verify the Macquarie decision, then continue the next eligible JCU source

LESSON: A canary pass confirms its pinned copy. Before refreshing a fee specimen, compare the exact CRICOS and 2027 amount against the current provider guide and record any disagreement.
Finished: 28 Dec 2026, 13:31:21 AEDT

STARTED 28 Dec 2026, 13:43:40 AEDT · restart · Verify latest COORD-S1 decisions and advance Griffith or James Cook exact evidence.

- **FC-182 · 28 Dec 2026, 13:49:28 AEDT · Macquarie:** all four passed-but-held retained fee rows trace to other registrations on current signed `0c836e6b`: 021498F→113700K, 083811M→099191C, 092682G→090596K and 108995K→120162F. Two of five golden specimens are separately held (31065c08 and 3f166c9b). On signed own research table `9308c873`, 092682G is A$44,100 annual, A$22,050 commencement; both feeds still show A$43,700. Guide `1eedb952`/820b1a80 gives 108995K A$46,300. Ten unique-code research fee gaps have source candidates, three multi-offering codes remain held. No schedule registration or configuration change. Independent review with [record](../../universities/188103a5-macquarie.md); Sheet rows 611–624 and AU53 row 10 verified.
- **FC-183 · Griffith 0100412:** exact fee v15 payload (reported as v17 with confirmed equal mapping) refuses both stored URLs. Starts v33 yields raw A$45,000 and dates, but fee quote lacks valid amount/year and intake proof fails date-in-quote. `34d3fe4b` / `833e7034` / `88a92ade`. Re-source and four specimen holds remain. [Record](../../universities/36086f5e-griffith.md), rows 451–452 and AU53 row 38 verified.
- Both reports rerun. 30 reader-status exceptions. No changed stored JCU course or handbook source since 13:30; gaps remain 10 links, 59 fees, 82 dated starts, 129 deadlines. Zero new admissions, activations, capture, Firecrawl or AI.

RESTART LINE: Macquarie and James Cook | four held fee rows, research schedule scope, next changed JCU 2027 source | Macquarie fees v31 and JCU fees v19 / intakes v21 unchanged | 0c836e6b / 820b1a80; Griffith 34d3fe4b / 88a92ade | independent research schedule proof, Griffith typed audience/quote and four specimens, JCU item (98) and release 336 | read COORD-S1 decisions and seek the next eligible exact JCU source

LESSON: Distinguish an annual research fee from its commencement deposit. A repeated code in a fee table needs offering scope before the price can be applied. Compare the actual active module mapping and typed proof. Matching raw fees and start dates do not resolve a selected-view or source-quote conflict.
Finished: 28 Dec 2026, 13:49:28 AEDT

STARTED 28 Dec 2026, 14:25:12 AEDT · restart · Read current COORD-S1 decisions and advance the next eligible field.

- **FC-186 · 28 Dec 2026, 14:36:33 AEDT · COORD-S1 and S1-UniAdmit · Sydney 039859E:** exact bound 83897868 / current job ffc0d5c9 / own code 039859E / international true. Both read-only `d74_intake_proofs_from_candidates_v1` and `d74_intake_proofs_v1` return `ROW_VERIFIED` for Semester 1, 22 February 2027 from approved calendar proposal 94eaa952. The former value remains withdrawn and cited another copy. Reviewing the admission selector and testing a scoped phrase draft, with no author qualification or writer call. Keep this exact current proof for the authorised preview.

- **FC-184 · James Cook:** both current jobs completed on alternate 4502669a: `a2c609f8` / `083a619b`, matching hash, international view false, fee null and the September dates still fail the quote test. The four release 336 Layer 4 items remain pending. Gaps 10 links, 59 fees, 82 dated starts and 129 deadlines.
- **FC-185 · Macquarie, S1-Acceptance:** 22 current signed source texts screened for all four own codes, with wider 2,176 signed texts checked for 021498F and 083811M. Exact 083811M 2027 handbook 136cd095 now independently read on current jobs `ee33aeb4` / `3724ce91`: own code, fee null, no start. 092682G and 108995K retain separate own-code price evidence; 021498F has no exact alternative in the signed search. Four retained fee decisions and golden specimens stay in independent review.
- **FC-186 · Sydney, correction to proof-only update:** 039859E Rule B and both proof functions verify 22 February. The live writer filter still returns false (typed outcome 1385). Isolated `d0566b96` improved the quote on all five positives, with the three controls and 8/8 results, but the compare call has no typed manifest. Set no version active and leave the course start empty. Exact proof-block case posted to S2-Build and S1-Build (commit b00268e0). Verified three university tabs and three AU53 summary rows and appended lessons.
- Both mandatory reports reran on the live database, covering 53 universities. 30 reader exceptions. Twelve stored-copy reads completed, estimated US$0.006 container compute, zero admissions, activations, captures, Firecrawl or AI.

RESTART LINE: Sydney, James Cook and Macquarie | typed intake proof, exact links and retained fees | Sydney v43 isolated test, JCU fees v19/intakes v21, Macquarie fees v31 | ffc0d5c9 / d0566b96; a2c609f8 / 083a619b; ee33aeb4 / 3724ce91 | Sydney typed proof scope, JCU release 336 and item (98), Macquarie independent fee review | check COORD-S1 decisions and resume the first cleared exact case

LESSON: Check the live typed writer gate even when Rule B and independent intake proof functions agree. A correct date can still be held when the signed proof block includes adjacent navigation.
Finished: 28 Dec 2026, 14:43:36 AEDT

STARTED 28 Dec 2026, 14:53:29 AEDT · restart · Check COORD-S1’s latest directions and advance the next eligible exact source.

- **FC-187 · 28 Dec 2026, 14:57:43 AEDT · release 351 CQU fee handoff:** 11 locked rows signed on guide `bc6e887b` / `3a812b78` job `42246218`, 13/13 matching current course reads on `c5812381`. Nine onshore own-code binds match exactly in the read-only database binder. CL91 returns `code_on_several_course_pages`; exact 59a48644 names 102338C, other bound domestic copy names neither registration. CC67 is Online only even though its row lists A$31,000. The active guide registration has no amount header. Use the printed first-year column after release 287. CC35 and CL91 are non-doubling cases; CC38 tilde, CC42 and wrong-title CC41 are negative controls. [University record](../../universities/f02d9d9b-cqu.md), register 237–248 and AU53 row 35 verified. CQU 106/106 international 2027 fee gaps, no writer, capture, AI or Firecrawl.
- Sydney 039859E still has only the withdrawn row; FC-186 typed outcome 1385 remains with Build. No new exact captured JCU source or independent Macquarie disposition found. Both reports reran: 53 universities, 30 reader-status exceptions.

RESTART LINE: CQU 41-course test set, then James Cook and Macquarie | first-year fee column and exact own-code binding | CQU fee pointer off, active guide registration with no amount header; JCU v19/v21 | 42246218 guide / c5812381 stored course proofs | release 287, CL91 shared-code proof, CC67 online scope, Sydney typed check 1385 | take any cleared exact case and reverify writer receipts and both feeds

LESSON: Read the printed first-year column, not twice the first-term amount. Own-code binding still needs an exact offering check when a page address is shared or the guide lists online-only study.
Finished: 28 Dec 2026, 14:57:43 AEDT

STARTED 28 Dec 2026, 15:27:23 AEDT · restart · Check current COORD-S1 decisions and advance the next eligible field.

- **FC-188 · 28 Dec 2026, 15:31:57 AEDT · locked 41, Victoria 118572F:** A$9,242 per semester is proved on the 2027 guide row 88fd8e0a/02a6b7a3, but its edition/audience note sits outside the fee headings; schedule v2 refuses `FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED` and separately has `skip_vet=true`. Current signed course copies 78d7e6e8 and f75bbf0c still give no 2027 fee. A qualified draft needs governed document-level 2027 international scope plus an exact VET inclusion and the original semester basis.
- **FC-188 · Victoria 0101340:** current 781cbab7 / 811f929b / a3c3d6fd independently proves A$16,900 per semester for 2027 and four Melbourne starts, but its header prints 0101340 and 113431D. The exact shared link returns `shared_page`, refind returns `no_proven_page`, and pending Layer 4 item 5d0ae876 has no decision. Needs independent approval of the exact Melbourne course/campus section and governed binding before testing admission. Both feeds still serve the old Sydney link; no write.

- **FC-188 verification · 28 Dec 2026, 15:33:36 AEDT:** all eight current-build result hashes matched, 0 failures. Victoria Melbourne coverage 209 active, 83 link / 127 fee / 105 dated-start / 207 deadline gaps, 0 gain. Reader-status 30 exceptions; coverage 53 universities. Zero admits, activations, capture, Firecrawl or AI. The 118572F active 2026 row f543c3b2 needs separate provenance review: it stores A$18,484 indicative annual, while signed cited copy 9300166f / 08b0c8a9 prints 2026 A$9,240 per semester and an undated A$9,242 headline. Victoria tab A477:L479 and AU53 I14:J14 verified. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743120&range=A477%3AL479). CQU FC-187 taken after 287. Sydney 039859E remains held for the next reader build under release 348 §4 as COORD directed at 15:25.

RESTART LINE: Victoria University Melbourne | 118572F 2027 fee and 0101340 official link and starts | fees off, v36 held; intakes v35 | 811f929b and a3c3d6fd | release 314 §2, VET inclusion and Layer 4 5d0ae876 | check the two decisions, then CQU release 287

LESSON: A signed shared page can prove a price and a campus intake block while admission still needs an approved code-to-campus binding. On a fee guide, establish the edition and audience at document scope and retain the table’s own fee period.
Finished: 28 Dec 2026, 15:33:36 AEDT

STARTED 28 Dec 2026, 15:50:00 AEDT · restart · Check COORD-S1 decisions, CQU fee readiness and the next cleared exact source.

- **FC-189 · 28 Dec 2026, 15:54:10 AEDT · locked Victoria priorities:** 077776D active link `20446809` still goes to Sydney on both v3 feeds. Signed job `bdc68e28` matched 3/3: Sydney 47fff429 prints 093392J only; both Melbourne candidates print both codes. International `c111e7f3` gives a Footscray Nicholson block whose three dates match the current Melbourne values. Bare `cc063696` also prints both codes and an April start and domestic deadlines; its scalar link-guard pass cannot establish a singleton. No pending 077776D link decision. Take exact link and campus scope to release 336.
- **118572F:** retained fee `f543c3b2` on both feeds is A$18,484 indicative annual (2026), with 2027 reported unpublished. Exact cited text `9300166f` / `08b0c8a9` labels A$9,240 per semester 2026 and the 2027 guide `88fd8e0a` lists A$9,242 per semester. Independent review of retained provenance and display label; 2027 route remains held on scope and VET. [Victoria record](../../universities/bac82321-victoria-university.md), sheet 480–482 and AU53 row 14 verified.
- Both SQL reports reran: 53 universities, 30 reader exceptions. Victoria Melbourne gaps 83 links / 127 fees / 105 dated starts / 207 deadlines. CQU fee pointer off and guide still lacks amount header. No writer, capture, AI or Firecrawl.

RESTART LINE: Victoria University Melbourne, then CQU | 077776D official link, 118572F fee provenance, locked first-year fees | Victoria fees off/intakes v35; CQU fees off, active guide lacks amount header | bdc68e28 and 08b0c8a9; CQU 42246218/c5812381 | release 336 scope, independent 118572F review, release 287 | take the next cleared exact case and verify receipts and both feeds

LESSON: Compare the full signed registration list and campus block before accepting a link. Check fee-year labels on both feeds against the provider's dated guide.
Finished: 28 Dec 2026, 15:54:10 AEDT

STARTED 28 Dec 2026, 16:23:35 AEDT · restart · Check current COORD-S1 decisions and advance the next eligible field.

- **FC-190 · 28 Dec 2026, 16:29:40 AEDT · COORD-S1 / S1-Acceptance / release 287:** One new exact 2027 CL91 handbook copy `ca04e218` and two marketing copies, signed `fb566e71` / `8903a541` 4/4. The handbook independently associates **102338C** with Brisbane and Rockhampton, Terms 1 and 2. The 2027 guide `bc6e887b` / `42246218` prints A$31,000 first year (A$15,000 first term); handbook and marketing A$38,400 is explicitly 2026. Keep 102338C as exact positive; live fee binder still gives `code_on_several_course_pages`. **020827B remains the negative**: pending link item `e6e3a597` points to signed `59a46923`, which prints 102338C only. Scalar guard passes on title for 020827B despite `printed_own=false`; refind says `no_proven_page`. Exact evidence for independent Layer 4 review. No own-code binding change or fee admission. CC67 remains out of onshore scope.
- Both mandatory live reports reran: 53 universities, 30 reader-status exceptions. CQU 106/106 fee gaps, 19 links and 31 dated starts. Victoria 077776D and 0101340 still show the Sydney links on both feeds, with 0101340 pending its existing decision. One capture and one actual Firecrawl credit on child `03bcfc98`; estimated reader compute US$0.002, zero AI. CQU tab A249:L251 and AU53 I35:J35 read back. [Register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743162&range=A249%3AL251). 

RESTART LINE: Central Queensland University | CL91 first-year fee and shared registration | CQU fees off, guide active without amount header; intakes v34 | fb566e71 / 8903a541 / 42246218 | release 287 exact-code preview and Layer 4 e6e3a597; Victoria release 336 | preview 102338C only, retain 020827B as the wrong-registration control, then check Victoria receipts

LESSON: A shared university course code needs the exact registration from the selected offering. A title-only guard can pass a sibling even when the signed page prints a different code.
Finished: 28 Dec 2026, 16:29:40 AEDT

STARTED 28 Dec 2026, 16:49:15 AEDT · restart · Check COORD-S1 directions and advance the first cleared exact case.

- **28 Dec 2026, 16:57:31 AEDT · Murdoch fees · COORD-S1 qualification handover · HOLD v34.** Same-URL copy `ee28f29a` and both consumers match the control's amount (2027 A$44,040, B1393 / 103899F). Current runner asked for `c769bd8e2940`, signed item build is `ab625ae58695`, exact hashes match. Fields job `831f278e-6261-4729-80a4-72b601266415` 8/8: five expected positives, one blank, one different registration (057228J excludes 096792B), one unchanged sibling amount and starts. All seven fees read the right first-year value and allowed period, but report `basis_proved=false` even with the draft label rule. **One case for COORD-S1:** confirm the governed first-year proof/recheck path for specimen `479ca8d6` under the effective signed build. The specimen stays held. 102199J A$42,250 and 096792B A$38,940 still appear as 2026 in both v3 consumers. No activation, withdrawal or receipt. Coverage unchanged at 62 fee, 21 official link and 39 intake gaps across 192 courses. Murdoch 2027 A357:L357 and AU53 J32 updated and verified. 17 stored reads, 0 capture credits, 0 AI, estimated US$0.0085 compute. [University record](../../universities/fbe38fea-murdoch.md) · [Sheet](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743156)
- **CQU CL91:** live binder still returns `code_on_several_course_pages`; the active registration still has no printed period. Both v3 fees for 102338C still show the 2026 A$38,400 row. L4 `e6e3a597` remains pending against a copy that prints 102338C, while 020827B has no proven own match. The first-party public search found no additional 020827B page; this is a bounded search. Preserve the exact 102338C release-287 preview and 020827B conflict. No CQU gain.

RESTART LINE: Murdoch University | fees and golden specimen 479ca8d6 | draft v34, active fees v24/intakes v33 | 831f278e | COORD-S1 independent first-year proof and signed build check | review held control, then resume exact CQU 102338C when release 287 is live; leave 020827B pending

LESSON: Check the printed fee period and the signed proof before refreshing a golden specimen, even when the amount matches.

Finished: 28 Dec 2026, 16:57:31 AEDT

STARTED 28 Dec 2026, 17:27:33 AEDT · restart · Check live COORD-S1 decisions and the next eligible exact field.

- **FC-191 · 28 Dec 2026, 17:31:41 AEDT · Murdoch release 358 §3, COORD-S1 / S1-Build / S1-Acceptance:** isolated v34 test `cd224d6d` changes only the draft `fees.period_patterns` entry from `first_year=first[[:space:]]+year[[:space:]]+fee[[:space:]]+\(international\)` to `first_year=first[[:space:]]+year[[:space:]]+fee[[:space:]]+\(international(?=\))`. The proof adds a word-end check; the revised regex ends at the word and still requires the closing parenthesis. Confirmed signed build `ab625ae58695`, 8/8 stored reads and matching hashes, all seven fees `basis_proved=true` (was 0/7), five positives, 103445C blank, the M1274 page prints 057228J only, and unchanged sibling 0101258 and all intakes. Please use this as the exact independent release-358 case. v34 and specimen 479ca8d6 stay held as directed; no saved successor, refresh, writer or activation. Seven current 2027 canonical rows still carry `indicative_annual` against first-year wording on their cited copies; record for independent basis review, with amounts retained.

- **FC-191 verified · 28 Dec 2026, 17:32:44 AEDT:** Murdoch 2027 A358:L358 and AU53 I32:J32 read back. Both SQL reports reran: 53 universities, 30 reader-status exceptions; Murdoch still 62 fee gaps and CQU 106. Eight stored reads, estimated US$0.004, zero credits/AI/admissions. CQU guide still has no printed-period header; release 287 remains a draft dependency. [Murdoch register](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743156&range=A358%3AL358).

RESTART LINE: Murdoch University | first-year fee period and golden specimen 479ca8d6 | v34 held, isolated correction only; active fees v24 and intakes v33 | cd224d6d | release 358 independent qualification and basis review | check COORD-S1 / Build decision, then CQU 102338C after release 287

LESSON: Check where the proof engine puts its word boundary. A label ending in punctuation can fail an otherwise exact match, and a matching amount still needs the printed fee basis.
Finished: 28 Dec 2026, 17:32:44 AEDT

STARTED 28 Dec 2026, 17:50:06 AEDT · restart · Check Murdoch first-year proof and current CQU exact-key releases.

- **28 Dec 2026, 17:55:39 AEDT · Murdoch University fees · Release 359 confirmed.** The first-year issue is expressible in configuration. The full golden panel now matches 5/5 with first-year proof passing, on the same mapping SHA and signed build as FC-191. Supplemental job `99285657-f870-4e17-a245-046230ca02b5` plus `cd224d6d`. The six refused fees remain active and visible in both v3 consumers. Their original signed sources and four current page families independently exclude the assigned CRICOS codes. Exact fee row, source and job IDs are in the [Murdoch university record](../../universities/fbe38fea-murdoch.md). Historical BI373 and MI273 did not provide current exact eligibility. Murdoch v34 and control 479ca8d6 stay held for S1-Acceptance. No activation, withdrawal or admission. Murdoch 2027 A359:L359 and AU53 I32:J32 verified. Eight stored reads, zero captures or AI, estimated US$0.004 compute. Both coverage reports reran, Murdoch remains 62 fees / 21 links / 39 starts missing across 192 courses.

HANDED-ON 28 Dec 2026, 17:55:39 AEDT · Murdoch University · next: independent first-year proof and golden specimen review under release 359; exact six retained fee rows in the university record.

CLAIM 28 Dec 2026, 17:55:39 AEDT · Central Queensland University · f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6 · official links for nursing/diploma test cases · S3-FieldConfig

- **28 Dec 2026, 18:00:48 AEDT · CQU official links to COORD-S1.** FIELD-COVERAGE-ALL flags 19 null catalogue URLs. Both v3 feeds confirm 17 blank, one correct link already live for 083583G and one wrong link still live for 020827B. The 083583G signed 2027 handbook passes the exact-link check and refind confirms the existing marketing link. Do not count a fill. 020827B remains with the authenticated Curator and pending L4 `e6e3a597`. Four more blanks classified in the [CQU university record](../../universities/f02d9d9b-cqu.md): 075465B wrong Engineering binding, 102184E exit-only lead, 103523E no exact signed code, 105924E own code on two 2026 handbook copies but current international offer unproved and refind ambiguous. CC21 exit award evidence adds context for 111896J only. CL91 fee binder still refuses the shared code. CQU 2027 A252:L253 and AU53 J35 checked. Coverage unchanged, zero admissions.

HANDED-ON 28 Dec 2026, 18:00:48 AEDT · Central Queensland University · next: remaining own pages and scope proofs, exact Curator decision for 020827B and release 287 preview of 102338C only.

RESTART LINE: Central Queensland University | official links and CL91 fees | fees off, intakes v34 | 23446294 / e369bb29 / b5fc57bb | Curator decision on 020827B and release 287 | work remaining unproved own pages, preview 102338C after release; check Murdoch 479ca8d6 after independent sign-off

LESSON: Reconcile null catalogue URLs with each consumer and the signed source identity before treating them as missing links.

Finished: 28 Dec 2026, 18:00:48 AEDT

STARTED 28 Dec 2026, 18:25:13 AEDT · restart · Check current COORD-S1 decisions and advance the next eligible field.

- **28 Dec 2026, 18:32:32 AEDT · Victoria University Melbourne 0101340 official link · COORD-S1 / authenticated Curator / S1-Acceptance.** COORD 17:35 exact-link task: both v3 feeds still show Sydney. Active link row `beb71375` cites copy `2d991793`; reused signed job `8941aedd` (build `ab625ae58695`, matching hash) proves that copy prints only Sydney 113431D. The proposed international page `781cbab7` / `811f929b` prints both registrations; exact check refused `shared_page`, refind `no_proven_page`. The signed 2027 guide `88fd8e0a` / `ce18f2ee`, p3 y590, independently identifies EGEC / 0101340 / City–Online. Layer 4 item `5d0ae876-c116-42bf-be40-17271e0dd132` is still pending. Please resolve that exact shared-page decision and prove the Melbourne binding through the governed route; then run links Admit now for course `8a5c2a19-0166-4135-ab63-940fdcb15266` only and have S1-Acceptance verify the receipt and both feeds. Exact sources in the [university record](../../universities/bac82321-victoria-university.md). [Victoria register rows 483–484](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743120&range=A483%3AL484) and AU53 I14:J14 verified. Zero new Victoria reads or admissions. Continuing CQU assigned own-page work in parallel with the decision.

- **28 Dec 2026, 18:36:03 AEDT · CQU official links and EAP1 scope to COORD-S1.** `069709D` has no canonical URL or 2027 fee or starts. Current signed jobs `f26573ee` and `0b04f4dd` both match stored bytes, build `ab625ae58695`, full text, 2/2. CQUEnglish timetable and registered 2027 guide corroborate **12 Apr, 9 Aug and 22 Nov**. Timetable prints Melbourne/Sydney and A$400/week but no CRICOS; exact-link check unproven. Guide prints 069709D and adds Brisbane. The course-description copy `ba30bd1d` prints 017006K. Preserve exact Melbourne/Sydney date candidates, hold Brisbane scope, and retain the weekly fee as printed evidence until supported. The 2027 mobility guide distinguishes CE91 exchange and CO57 study abroad without proving 0100859/021422D; exact source still required. [CQU university record](../../universities/f02d9d9b-cqu.md) and [verified register A254:L254](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743162&range=A254%3AL254), AU53 I35:J35.
- **Eligibility check.** Field picture labels two null links class 2 across these two providers. Their underlying exact-title bindings are Victoria 0101340 to Sydney and CQU 020827B to generic CL91. Both have unresolved source identity and Layer 4. CQU's one older-reader intake candidate 111894M is an exit award with no proved standalone registration on the source. The Victoria class-2 fee belongs to 0101340, already held under release 314 §2. No eligible exact scope in these queues. Continue CQU claims in this lane, without moving the pending Curator cases or Murdoch v34 on release 359.
- **Live readback.** Both mandatory reports: 53 providers, 30 reader-status exceptions. CQU 106 active, 19 URL / 106 fee / 31 dated-intake gaps. Victoria Melbourne 208 active, 83 / 126 / 104, and 206 deadline gaps. Two stored CQU reads, estimated US$0.001; zero Firecrawl, AI, activation, receipts or admission gain. Victoria 2027 A483:L484 and AU53 I14:J14 plus CQU register verified. Lessons recorded on main.

RESTART LINE: Central Queensland University | 069709D official link and 2027 intakes; CL91 fees | fees off, intakes v34; no new draft | f26573ee / 0b04f4dd | exact EAP1 course-page and campus scope; Curator 020827B e6e3a597; release 287; Victoria 0101340 Layer 4 5d0ae876 | check approved Melbourne/Sydney intake proof and remaining exact own pages; preview 102338C after 287; verify Victoria binding after Curator decision

LESSON: Three matching dates corroborate a named course, but variant eligibility still depends on the exact registration, source role and campus. A weekly price stays weekly until an approved writer supports it.

Finished: 28 Dec 2026, 18:36:03 AEDT

STARTED 28 Dec 2026, 18:51:48 AEDT · restart · Check CQU exact-page proofs and release decisions.

- **28 Dec 2026, 18:56:03 AEDT · CQU to COORD-S1 · 069709D intake proof hold.** Exact dates 12 Apr, 9 Aug and 22 Nov 2027 are extracted in `82a020e0` with printed month labels, and CL91 102338C is unchanged. Six-copy diagnostic `1a9db08d` explains why the prior shared label only kept April. Eight stored reads signed `ab625ae58695` with hash match, zero failures. First failed proof: the programme row has no exact CRICOS, no emitted campus key and date-in-quote is false despite the 2027 heading. The exact guide prints the CRICOS and dates, directs readers to the current website, and returns no typed identity in the reader. The current timetable supports Melbourne/Sydney only. Carry this evidence pair in the existing central-course intake review; no new engine request. Website v3 and Zoho v3 show neither a link nor starts for 069709D. Keep weekly A$400 as printed.
- **097843K:** signed CL29 shows optional TEAP packaging but only 097033M. Both feeds preserve the aviation sibling and the 097843K gap. CQU binder still refuses CL91; CQU and Victoria Curator items pending. S1-Acceptance at 18:24 confirmed Murdoch extraction only; live golden specimen still held. Both mandatory reports ran (53 universities, 30 reader-status exceptions), CQU before/after 106 active / 19 URL / 106 fee / 31 start gaps. CQU 2027 A255:L255 and AU53 I35:J35 verified. [University record](../../universities/f02d9d9b-cqu.md). 0 new captures, AI, admissions or receipts; eight stored reads estimated US$0.004.

HANDED-ON 28 Dec 2026, 18:56:03 AEDT · Central Queensland University · next: exact programme, campus and date proof for 069709D; remaining first-party link scope checks; CL91 after release 287.

RESTART LINE: Central Queensland University | 069709D starts and official link; 097843K package; CL91 fees | active intakes v34, fees off, no new draft | 82a020e0 / 1a9db08d | exact central course/campus/date proof, Curator e6e3a597, release 287 | check scoped EAP1 proof route and remaining own pages; preview 102338C after release

LESSON: Give each literal start a distinct printed label, then verify programme identity, campus and date proof before qualification.

Finished: 28 Dec 2026, 18:56:03 AEDT

STARTED 28 Dec 2026, 19:29:54 AEDT · restart · Check COORD-S1's latest decisions and advance the next eligible FieldConfig course.

- **28 Dec 2026, 19:33:10 AEDT · READY FOR CHECK · S1-Acceptance via COORD-S1 · Deakin 006262G official link.** COORD 19:30 exact order. GOLD2 rebound receipt `468826`, refind log `5382`, active official link `e92878a3`, signed own S911 international copy `85d1bdfc`, proof `cricos_code`. Check only `c9cd5e1f-1bf5-4340-bc13-8bd2ec9ff9fb`; arts registration 006239F remains on its own link. Targeted links-only Admit now request `7ccf2bb5-525c-4a25-928f-2c6bef5fe3f2` queued; first Website/Zoho read still old Arts address. Bind receipt is complete and consumer publication is being checked separately. Signed source jobs `eb967912` and `152876b6`, SHA `60da1d87322a0356f843a3861d357eb09f0fa915fe6b09c4fd150ddce47dccae`. No English write.

CLAIM 28 Dec 2026, 19:42:57 AEDT · Central Queensland University · f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6 · resume existing HANDED-ON claim after COORD-S1's exact Deakin priority. CG51 / CG72 links confirmed, intakes in governed verification.

- **28 Dec 2026, 19:42:57 AEDT · Deakin notice to S1-Acceptance:** links-only request `7ccf2bb5` settled with publication receipt `468828`. Canonical, Website v3 and Zoho v3 all now show S911 for 006262G and retain A900 for 006239F. [Deakin register row 550](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743144&range=A550%3AL550).

- **28 Dec 2026, 19:46:19 AEDT · RESULT · three official links replaced and verified.** Deakin 006262G: Arts → exact S911 Biology/Chemistry, binding `468826`, Admit now `7ccf2bb5`, publication receipt `468828`; 006239F unchanged. CQU 069478C/069479B: dated handbook URLs → signed international CG51/CG72 marketing pages, bindings `468830`/`468832`, Admit now `637036ff`, publication receipts `468834`/`468835`. Canonical URL and both v3 feeds agree for all three. [Deakin register row 550](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743144&range=A550%3AL550) and [CQU register row 256](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743162&range=A256%3AL256) and AU53 I26:J26/I35:J35 verified. Three replacement receipts, zero first fills. Three new stored reads plus three reused CQU items, US$0.0015 estimated, no captures or AI.
- **COORD-S1 / S1-Build · CQU 069478C and 069479B · existing intake read start.** Exact signed job `e40bdadd` on current `ab625ae58695` and approved calendar `f140ce8c` prove both term dates for the scoped attempt. Parent `5e34ead9-2870-4dbd-b406-d850505dcf13` entered read; child `78c19e4c-0cb1-4c4d-9fb1-e4accc238ba5` still pending with no run ID or receipt. `admit-now` is ticking; the enabled `workflow-dispatch` target last completed at 17:35:07 AEDT and then recorded a deferred due entry. CQU has no active university run. Please trace the existing start request and dispatcher without replaying the parent. Legacy month-only values remain in both feeds. Keep EAP1 with the existing central-course review, 020827B with Curator and 102338C waiting for release 287. Victoria 0101340 also remains pending at Layer 4.
- **Reports refreshed.** `READER-STATUS.sql` returned 30 exceptions, `FIELD-COVERAGE-ALL.sql` covered all 53. Deakin 236 active with 35 URL, 31 fee and 53 dated-start gaps; CQU 106 active with 19 URL, 106 fee and 31 dated-start gaps. No change to null URL counts from replacing existing values. No reader activation or intake gain.

HANDED-ON 28 Dec 2026, 19:46:19 AEDT · Central Queensland University · next: trace existing two-course intake request through its pending read start and verify dates; continue remaining exact course links; CL91 102338C only after release 287.

RESTART LINE: Central Queensland University | CG51/CG72 starts after verified link replacements; EAP1 and CL91 held | active intakes v34, fees off | e40bdadd / intake request 5e34ead9 | child 78c19e4c RUN_START_PENDING, workflow-dispatch; Curator e6e3a597 and release 287 | check the existing two-course request and both feeds, then continue CQU exact own pages

LESSON: After a link replacement, verify the canonical URL and both consumers. If the intake read does not start, check its child request and dispatcher before retrying.

Finished: 28 Dec 2026, 19:46:19 AEDT

STARTED 28 Dec 2026, 19:49:47 AEDT · restart · CQU link evidence and governed release check.

- **28 Dec 2026, 19:59:15 AEDT · CQU to COORD-S1 / S1-Build.** CB86 075755C exact new international page `20103e62` signed by `ea07d2b9` and `9a84292c` on `ab625ae58695`; binding receipt `469025`. Links-only request `297b6258` / unit `0d6e3ce8` queued. Canonical link, Website v3 and Zoho v3 still show the old dated handbook. Neither this request nor the previous `5e34ead9` has a new admission receipt. **Exact shared blocker:** `admit_now_tick_v1` will not start another queued CQU unit while `b4330f4a` is in read. Its child `78c19e4c` has no run ID and is still pending. Trace the existing dispatcher start, then verify the two requests in order. No replay.
- **CQU lifecycle evidence for Registry:** six dated links remain in both feeds. Own CL44 097512G and CV87 088552G explicitly close new admissions; CM51 110281D distinguishes online terms and parent-course exit scope; the three Digital Media unversioned pages lack exact identities. This is evidence for independent Registry review. Existing CL91 and EAP1 holds carry forward. [University record](../../universities/f02d9d9b-cqu.md). Both reports ran, CQU unchanged at 19 link, 106 fee and 31 intake gaps. CQU 2027 A257:L257 and AU53 I35:J35 verified. Four stored reads, one actual capture credit, 39,466 remaining, no AI.

HANDED-ON 28 Dec 2026, 19:59:15 AEDT · Central Queensland University · next: verify existing intake read start then CB86 link publication; take the next eligible exact own source after the queue clears.

RESTART LINE: Central Queensland University | CB86 link publication; CG51/CG72 starts | active intakes v34, fees off, no new draft | binding 469025 / link request 297b6258 / intake request 5e34ead9 | pending child 78c19e4c blocks same-provider queue | trace existing child, then verify both requests and Website/Zoho v3

LESSON: A successful binding receipt does not verify publication. Check the same-provider queue and both consumers before counting a replacement.

Finished: 28 Dec 2026, 19:59:15 AEDT

STARTED 28 Dec 2026, 20:28:01 AEDT · restart · Check current COORD-S1 directions and advance existing CQU work.

- **28 Dec 2026, 20:34:10 AEDT · READY FOR CHECK · S1-Acceptance via COORD-S1 · CQU 2027 not-offered candidates, active CRICOS retained.** CL44 Graduate Diploma of Public Health `097512G` (course `714af4eb-a848-41a5-845b-e6cd7eccdec5`) signed `dceb0577` / `9a84292c`; CV87 Graduate Diploma of Engineering `088552G` (course `838ac8da-e014-4e97-8902-4e502f985785`) signed `b33c8078` / `377500ed`. Both print own CRICOS and “students can no longer be admitted into this course.” CV87 also says interim/exit award. Please check 2027 international applicability. The live `course_offering_year` route requires a complete registered provider index and its reading ID/set digest. CQU `all.offering_index_sources=[]`, no reading and neither exact Layer 4 item exists. Formal items need that index or a governed exact-course-notice route. No absence/lifecycle decision applied. [University evidence record](../../universities/f02d9d9b-cqu.md) and [CQU 2027 row 258](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743162&range=A258%3AL258), AU53 I35:J35 verified.
- **CQU queue (112) / release 364 §5.** Child `78c19e4c` remains pending with no run ID for intake request `5e34ead9`; `297b6258` remains queued, and both feeds still show the 2026 CB86 handbook. Last workflow-dispatch completion 17:35:07 AEDT; 11 failures in the sampled 25-minute window, timing out on the busy-university check. No replay, new CQU request or Prime 114498K read before group A recovers. Exact 2027 international CG99 public page prints 077816A; exact marketing URL has no stored copy. Existing 2027 handbook stays published pending a signed marketing capture. Reports returned 30 reader exceptions and all 53 coverage rows. CQU 106 active / 19 URL / 106 fee / 31 dated-start gaps. Zero replaces, admits, receipts, captures, AI or new signed reads.

HANDED-ON 28 Dec 2026, 20:34:10 AEDT · Central Queensland University · next: verify existing requests, offering-year route for CL44/CV87, then CG99 exact marketing proof when request pause lifts.

RESTART LINE: Central Queensland University | CL44/CV87 offering-year referrals, CB86 link, CG51/CG72 starts, CG99 source lead | intakes v34, fees off, no draft | 9a84292c / 377500ed; requests 5e34ead9 / 297b6258 | no registered offering index; pending child 78c19e4c under dispatcher item (112) | verify pending requests in order, keep two offering referrals with S1-Acceptance, verify CG99 when COORD lifts request pause

LESSON: An exact signed course page can prove that new admissions are closed. The Layer 4 offering-year route separately requires a registered, complete course index.

Finished: 28 Dec 2026, 20:34:10 AEDT

STARTED 28 Dec 2026, 20:52:56 AEDT · restart · Verify CQU queued read and publication; advance the next eligible exact field.

- **28 Dec 2026, 20:56:37 AEDT · CQU to COORD-S1 / S1-Acceptance.** The exact public 2026 CL44 handbook prints 097512G, closes new admissions and lists no international availability in its 2027 Terms 1 and 2. Preserve the printed prior-year A$35,760. Public edition identified; no stored signed 2026 copy and no registered offering index. CV87 independently passed as a candidate. No registry/lifecycle change. CQU A259:L259 and AU53 J35 verified. [CQU evidence](../../universities/f02d9d9b-cqu.md).
- **Release 365 §1 / CQU queues.** Last 12 cron 417 rows as observed: 11 failed, one running. 5e34ead9 remains in read, child 78c19e4c pending without run ID, and 297b6258 is queued. Zero receipts both. Both v3 feeds retain CB86's older handbook and CG51/CG72 month-only starts. Both mandatory reports ran, CQU 106 active / 19 link / 106 fee / 31 dated-start gaps unchanged. No new requests.
- **Deakin 006262G fee queued for independent review.** Signed 152876b6 / 85d1bdfc proves A$46,600 annual 2027 and exact CRICOS. Both consumers retain Arts-sourced 2026 fee A$40,000, row 1c25836d. Specimen 1ebbeec5 remains held; newer exact 075456C copy 419253b8 agrees with old A$41,000 on the prior build. Current signed recheck after dispatcher recovery. Deakin A551:L551 and AU53 I26:J26 verified. [Deakin evidence](../../universities/c5c5d225-deakin.md). Zero new captures, reader jobs, admissions or receipts.

RESTART LINE: Central Queensland University | CB86 link and CG51/CG72 starts; CL44 2027 offering evidence | active intakes v34, fees off, no draft | 297b6258 / 5e34ead9 | child 78c19e4c, release 365 §1 not live | verify existing requests, then store and sign exact 2026 CL44; resume Deakin 006262G after fee gate review

LESSON: Verify the year inside the handbook and keep offering status separate from correctly sourced prior-year tuition.

Finished: 28 Dec 2026, 20:56:37 AEDT

STARTED 28 Dec 2026, 21:28:09 AEDT · restart · Check current COORD-S1 directions and advance existing CQU work.

HANDED-ON 28 Dec 2026, 21:29:05 AEDT · Central Queensland University · existing requests 5e34ead9 and 297b6258 await dispatcher (112), no replay. COORD-S1 21:25 ended single-course work.

CLAIM 28 Dec 2026, 21:29:05 AEDT · The University of Western Australia · 9109fe0c-9f44-4e2d-a136-eb00dec24701 · 2027 starts, whole university · S3-FieldConfig

- **28 Dec 2026, 21:34:16 AEDT · RESULT to COORD-S1 · UWA whole-university starts.** 325 active. Dated 2027 starts 123 → 123 and gaps 202 → 202; 177 linked and 25 without canonical URLs. Follow-up list classifies all 202 exact course IDs. 86 linked courses have a February/July month row, including 10 unavailable in 2027. 53 linked courses have no active intake row. Approved calendar `afa892a0/c6344464` has 22 February and 19 July. `intake_dates_plan_v3` returned 16 skips (14 no wording, one no calendar period, one E16), zero proposals. No exact current signed bound/linked-alternate dated result. All eight old-reader date cases conflict with the exact course's 2027 unavailability, including `058925J` / `139366f9` and `077502G` / `e67c3f17`. 162 linked/bound courses remain for screening with 120 distinct stored copies; 107 handbook deferrals need exact Future Students intake wording. [202-course university record](../../universities/9109fe0c-uwa.md) and [UWA register row 724](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743148&range=A724%3AL724), AU53 I28:J28 verified. No published starts, activation, draft, new request or capture.
- **Dispatcher (112)** last successful `workflow-dispatch` still 17:35:07 AEDT, job 417 last 12 rows 11 failed and one running during this check. CQU `5e34ead9` child `78c19e4c` pending and `297b6258` queued at verification. No replay. Mandated SQL readbacks returned 30 basic-reader exceptions and 53 coverage rows. No courses unlocked for writing this run and no verified live time for (112).

HANDED-ON 28 Dec 2026, 21:34:16 AEDT · The University of Western Australia · next: exact UWA intake and companion reads when (112) is LIVE; then Flinders and Curtin in COORD's order.

RESTART LINE: The University of Western Australia | 2027 starts, 202 gaps and 177 linked | current intakes v20, no new draft | live planner 16 skipped, 0 proposed; signed negatives 139366f9 / e67c3f17 | dispatcher (112), exact 2027 course commencement wording | use the 202-course record to read eligible exact bound and Future Students companion copies on recovery, then run approved calendar checks and verify both feeds

LESSON: Match the course’s 2027 offering and exact commencement block before using a calendar date. Historical reader dates can survive after the university closes the 2027 offering.

Finished: 28 Dec 2026, 21:34:16 AEDT

STARTED 28 Dec 2026, 21:48:43 AEDT · restart · Check dispatcher recovery and verify existing exact-course requests.

- **28 Dec 2026, 21:59:35 AEDT · CQU to COORD-S1 / S1-Build, result from existing request.** Dispatcher fix (112) shows live migration `20261217228220`, five consecutive successful job-417 firings and child `78c19e4c` started `5371520e` at 21:48:34. Read `18351c68` 89/89; cycle `df39012b` wrote four 2027 dates for 069478C and 069479B at 21:54:08. Website v3 and Zoho v3 confirm both 8 March and 12 July on both courses. CQU dated-start gaps **31 → 29**, **+2 courses**, four active rows. No replay. The outer intake request remains in read with aggregate receipts pending while the university run reached stage 7 at 21:58:01. Podiatry 075755C links request `297b6258` remains queued, still old handbook on both v3 feeds. CQU register A260:L260 and AU53 I35:J35 verified. [University record](../../universities/f02d9d9b-cqu.md).
- **28 Dec 2026, 21:59:35 AEDT · UWA whole-university starts to COORD-S1.** 325 active, 123 dated, 202 gaps (177 linked). Preview `3215ef2e` passed source hashes 9/9 with five own CRICOS companion examples, no dated outputs for those five, unavailable and wrong-registration exclusions retained, and 116871M's two known dates retained. Signed text `65e6b387` 3/3 identifies BH022/117198J in its 2027 handbook and two 2027 semesters in the central title row, with the title difference and no printed code there. BH028/119495F remains undated despite the Crawley-only international course block. Next: prove exact companion and year scope across the 162 linked/bound review cases, avoiding generic calendar projection. Zero UWA writes or captures. 12 stored reads estimated US$0.006. Both mandatory reports ran (53 universities, 30 reader-status exceptions). UWA register A725:L725 and AU53 I28:J28 verified. [UWA record](../../universities/9109fe0c-uwa.md).

HANDED-ON 28 Dec 2026, 22:01:18 AEDT · The University of Western Australia · 162 linked/bound cases in the existing review list. Continue exact own-page and linked-alternate screening. CQU intake child reached validate at 22:00:01 AEDT; aggregate receipts and Podiatry publication remain pending. Follow existing requests in order.

RESTART LINE: The University of Western Australia | 2027 starts, 202 gaps and 177 linked | intake v20, no saved draft | 3215ef2e / 65e6b387 | exact 2027 commencement and companion identity | screen the remaining bound UWA courses, then Flinders; check CQU 5e34ead9 and 297b6258 for receipts and publication

LESSON: A companion page must establish the exact course and applicable 2027 commencement before a term calendar can supply a date.

Finished: 28 Dec 2026, 22:01:18 AEDT

STARTED 28 Dec 2026, 22:22:35 AEDT · restart · Read current bulk start assignments and verify the live read route.

CLAIM 28 Dec 2026, 22:23:46 AEDT · The University of Western Australia · 2027 intakes · resume exact stored course cohort under COORD-S1 22:05 and S1-Build LIVE 21:58.

HANDED-ON 28 Dec 2026, 22:26:35 AEDT · The University of Western Australia · 120/120 signed, no starts. Exact companion leads require 2027 scope before admission.

CLAIM 28 Dec 2026, 22:26:35 AEDT · Flinders University · 0a42da16-8df1-4439-a929-4dfdd04b6d83 · whole-university 2027 starts · S3-FieldConfig.

HANDED-ON 28 Dec 2026, 22:31:07 AEDT · Flinders University · whole read finished and 080522M published. Pending exact commencement year/identity cohorts recorded.

CLAIM 28 Dec 2026, 22:31:07 AEDT · Curtin University · 982fb12f-41ed-4358-9d1b-d7422b3089dd · whole-university 2027 intake starts · S3-FieldConfig.

- **28 Dec 2026, 22:34:38 AEDT · CQU terminal readback.** Existing `297b6258` done: CB86 075755C official URL replaced, publication receipt `469080`, canonical/Website v3/Zoho v3 agree. Existing `5e34ead9` done: 89 read, 4 filled, 8 held, 76 out of scope. Both feeds confirm the four 8 March/12 July dates previously reported for 069478C/069479B. No new CQU request. [Register row 261](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743162&range=A261).
- **UWA bulk starts.** 162 eligible linked/bound gaps mapped to 120 distinct copies. Signed `5acbe965`/`4f39611a`: 117 fresh plus three reused, 120 hashes, zero dated outputs. 123→123 dated, 202→202 gaps. 22 exact marketing semester leads lack an explicit same-course 2027 term; no blanket join. [Record](../../universities/9109fe0c-uwa.md) and [register row 726](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743148&range=A726).
- **Flinders bulk starts.** 158 linked bound courses read on 146 copies, `4ed51385`/`6aba7bd0`: 145 fresh plus one reused, no failures. Exact literal international teaching start for 080522M passed signed proof and scoped writer. 8 February 2027, canonical row `72edc616`, publication revision `1798457381914`, Website v3 and Zoho v3 verified. Legacy February month-only still visible. Five candidate copies held on generic year/identity. 175→176 dated, 302→301 gaps. [Record](../../universities/0a42da16-flinders.md) and [register row 1246](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743126&range=A1246).
- **Curtin bulk starts.** 117 linked bound courses read on 115 copies; `ca489188` all 115 same-hash, all no_intake_pattern. 169→169 dated, 196→196 gaps. 98 course records name a period without 2027 on the term line; five stored copies show no intakes available. Reader-CalendarYearContext release 232 §2 and exact year scope remain the dependencies; v44 not switched. [Record](../../universities/982fb12f-curtin.md) and [register row 621](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743124&range=A621).
- Both mandatory reports ran again (53 providers, 30 basic reader exceptions). All assigned cohorts screened. 381 signed copy results, 377 fresh, four reused, estimated US$0.1885, no captures or AI. One newly admitted dated-start course and one newly verified CQU link replacement from its existing request. Prior CQU starts are not counted twice. Register and AU53 entries verified, lessons recorded.

HANDED-ON 28 Dec 2026, 22:34:38 AEDT · Curtin University · exact stored read complete. Next changed source or release 232 §2 for named periods, alongside UWA/Flinders exact proof follow-ups.

RESTART LINE: Curtin University | whole 2027 intake field, 196 gaps and 120 linked | active mapping unchanged, v44 held | ca489188 signed 115/115, zero dates | exact 2027 scope for named terms; Reader-CalendarYearContext release 232 §2 | recheck changed exact evidence or live year-context route; verify Flinders 080522M and keep UWA 22 exact semester leads in the bulk queue

LESSON: At Curtin, a month can contain several teaching-period dates. Require the course’s own named period and signed 2027 scope before joining the approved calendar.

Finished: 28 Dec 2026, 22:34:38 AEDT

STARTED 28 Dec 2026, 22:48:01 AEDT · restart · UWA whole-university 2027 commencement evidence and CQU publication checks.

- **28 Dec 2026, 22:57:39 AEDT · READY FOR INDEPENDENT QUALIFICATION · Curtin intake draft v45.** Explicit 2027 single-campus research block, approved calendar `36217f39`, current signed job `294e9a59` 23/23, 38 ROW_VERIFIED dates on **20 active courses**. 0100025 and 098149B read July alone. Unavailable and wrong-code controls empty; sibling dates and fee preserved. Draft based on active v43; v44's unyearmarked layout remains held separately. Please qualify independently on this signed manifest and deliver through UniAdmit when switched on. [Exact courses and evidence](../../universities/982fb12f-curtin.md). No admits or activation by this lane.

- **28 Dec 2026, 23:00:02 AEDT · Curtin v45 addendum.** Supplemental signed job `c298f444` 2/2: 0100023 adds two ROW_VERIFIED dates, 061514B mixed Perth/Kalgoorlie produces zero. Final qualification scope: **40 dates on 21 courses**, 25 same-hash preview checks. [University record](../../universities/982fb12f-curtin.md).
- **UWA and Flinders · existing intake proof boundary.** UWA's 2027 signed guide corroborates 20 exact marketing semester leads (`770e4fe3` / `2c59efcf`), and Flinders' 2027 guide yields 31 title leads with 13 exact international bound identities (`b2f8efb8` / `4ed51385`). The live intake companion gate resolves one course per copy and neither multi-course guide emits typed course rows. Both remain held at course-level proof, with existing 202 and 301 gaps. [UWA](../../universities/9109fe0c-uwa.md) · [Flinders](../../universities/0a42da16-flinders.md).
- **CQU / Flinders retention check.** Existing CQU intake request `5e34ead9` settled with four receipts and link `297b6258` with one replacement receipt. Podiatry 075755C's international URL and Flinders 080522M's 8 February 2027 start are still on both consumer feeds. No earlier gain counted again. Both reports reran, 53 universities and 30 reader exceptions. No admissions or switches in this pass.

HANDED-ON 28 Dec 2026, 23:00:02 AEDT · Curtin University · v45 tested and sent for independent qualification. UWA and Flinders prospectus leads recorded with the current route limit.

RESTART LINE: Curtin University | explicit 2027 research intakes, 196 gaps | v45 draft, v43 active | 294e9a59 / c298f444 | independent qualification of 40 candidate dates on 21 courses | check COORD-S1 verdict and UniAdmit receipts, then revisit UWA and Flinders guide rows when the course-level proof can be signed

LESSON: Match the printed research year to its own term block and keep mixed-campus cases out of the single-campus rule.

Finished: 28 Dec 2026, 23:00:02 AEDT

STARTED 28 Dec 2026, 23:28:02 AEDT · restart · Check current assignment, live reader and eligible intake evidence.

### 28 Dec 2026, 23:34:15 AEDT · Release 372 §2(b) · Real audience rule receipts

- Swinburne 079150M and 092696A · provider all.audience_patterns rule 794, setter receipt 469279. Domestic-only on Bachelor of Design (Honours) (bound evidence 24c55a29-9eda-44a4-8117-6c87677c9662) and online student-visa restriction on Graduate Diploma of Project Management (bound evidence 6beb1562-d7cc-4c68-8ed9-ed8cb20dbdd8). Job f8432835-8904-4503-8155-a825f68a5577, build ab625ae58695. Each exact title and restriction matched its two signed copies only, with 121173F negative. Effective provider list of 2 matches audit receipt.
- Sydney 108337M · provider all.audience_patterns rule 795, setter receipt 469280. Doctor of Clinical Dentistry (Special Needs Dentistry), bound evidence edeb0424-f154-4841-8d02-4376ef7e6181, job 6b46f051-669c-4501-9f15-4cae2ac30a06, build ab625ae58695. The new entry matched 1 of 7 signed pages and did not match the other six. The page limits student visa holders and leaves open eligibility for other international students with study rights. All three preceding provider entries were retained. Effective list of 4 matches the audit receipt.
- Release 372 §2 admissions hold remains in force until the applicable live checks pass. No Admit now request, lifecycle change or new source capture. #2629 was not live at check. ANU 096442B and Southern Cross 022342G register-absence settings wait for the LIVE line and key readback.

### 28 Dec 2026, 23:38:12 AEDT · Release 372 §2(b) preflight and handover

- **Sydney acceptance concern.** Release 372 acceptance check: the pre-existing Sydney `not_offered` alternative `non-international` matches a conditional online/face-to-face sentence on active 083645J, 074185G and 084691F. Signed job 6b46f051-669c-4501-9f15-4cae2ac30a06; exact evidence 4a6c4855-b600-4c3a-8393-ed594c64d0da, e2a04d6f-c6c6-4104-a11e-2f351200bb72 and 9b55a33e-657a-4fa4-9a05-1f3baf0610c0 respectively. 083645J has an active 2027 fee and two dated starts. The new 108337M entry matches none of these three. Ask COORD-S1 and S1-Acceptance to check the intended audience of each bound view and the older rule before lifting the Sydney admission hold.
- **ANU 096442B, draft only.** Its signed own copy `2fb2c063-3232-45ce-99f6-06c1b6414ac7`, job `468ba261-aaba-4b0f-8fa2-50a7e0bf9fe5`, prints two occurrences of the heading `CRICOS code` and value `NO CRICOS`.
- **Southern Cross 022342G, draft only.** Its signed own copy `3169a13e-effa-4ebd-b82b-1dcd864aa0a9`, job `fbc08205-bbbf-44cc-bead-6a3ca94b991b`, places `N/A` in the CRICOS column for its own 2027 Online Term 1 row. Both patterns match their exact signed copies. SQL controls substituting a different header or a printed code match neither pattern. #2629's live function and registered key are absent. Keep both proposals off until #2629 LIVE.

```text
ANU
\ABachelor of Asia-Pacific Affairs - ANU[[:blank:]]*\r?\n.*?\nCRICOS code[[:blank:]]*\r?\nNO CRICOS[[:blank:]]*(?:\r?\n|\Z)
Southern Cross
\ABachelor of Legal and Justice Studies - 2027 - SCU[[:blank:]]*\r?\n.*?\nLocation[[:blank:]]+Teaching period[[:blank:]]+Annual Fees[[:blank:]]+CRICOS[[:blank:]]*\r?\nOnline[[:blank:]]+Term 1[[:blank:]]+\$[0-9,]+[[:blank:]]+\(\$[0-9,]+ per unit\)[[:blank:]]+N/A[[:blank:]]*(?:\r?\n|\Z)
```

- **Reports:** READER-STATUS returned 30 exceptions and FIELD-COVERAGE-ALL returned 53 universities. Curtin remains 169 of 365 courses with dated 2027 starts, 196 gaps. Draft v45 (40 candidate starts on 21 courses) still awaits independent qualification. No new admission or capture by this lane.
- **Verified records:** [Swinburne 2027 row 888](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=743110&range=A888:L888), [Sydney 2027 row 1247](https://docs.google.com/spreadsheets/d/17hEBnCJxhSuRtdDPcAGAjbTRhOcMejJqP2yZKSxtaVQ/edit#gid=771620&range=A1247:L1247), AU53 I9:J9 and I6:J6, and LESSONS-FIELD-CONFIG.md. The Sydney legacy-rule finding was read back in both sheet entries.

RESULT: Swinburne and Sydney, international audience: three exact restrictions saved and read back; jobs f8432835 and 6b46f051; receipts 469279 and 469280 posted to COORD-S1; Admit now gain 0.
NEXT: ANU 096442B and Southern Cross 022342G, register-code absence after #2629 LIVE; Sydney independent audience check and Curtin v45 qualification.
RESTART LINE: ANU 096442B / Southern Cross 022342G | register-code absence | exact patterns prepared | 468ba261 / fbc08205 | #2629 LIVE and rule-key readback | set ANU then Southern Cross, verify both receipts, keep Sydney legacy audience control for independent acceptance, recheck Curtin v45 qualification
LESSON: Require the exact course title and printed audience or CRICOS field, and replay inherited audience entries on the same signed controls.
Finished: 28 Dec 2026, 23:38:12 AEDT

STARTED 28 Dec 2026, 23:45:35 AEDT · restart · Curtin research intake qualification and AU53 coverage reconciliation.

- **28 Dec 2026, 23:50:34 AEDT · UNSW v28 ready for S1-Acceptance · 23:35 order.** Unchanged active version, confirmed build `ab625ae58695`, job `0c003b8d-df4a-47d7-896a-be590b5ea9c3` 37/37 same hash, zero errors. Read-only `sample_only` evaluator: 20 pages, 34 verified intakes, zero contradictions, intakes only. Exact missing-year 106822C stays empty. The 038393J bound source names 116979K and the existing gate attributes the source rows only to 116979K. Both consumers show no dated start for either control and retain 001934A 15 February. Live before/after 610 active, 416 dated, 194 gaps. Please independently review this exact job before formal requalification because saving a pass on active v28 records a module qualification the run gate consumes. After PASS, requalify unchanged v28, verify module build, and run stored-only Admit now intakes. Neither v28 nor sibling fees v32 changed.
- **Release 373 §3 count.** On `ab625ae58695`, the live `mdg_cycle_module_plan_v1` reports **13 of AU53** with at least one switched-on module `NOT_BOUND_TO_BUILD` (**14 modules: 10 fees, 4 intakes**). Charles Sturt University (fees), Excelsia University College (intakes), Griffith University (fees), James Cook University (fees), Moore College (intakes), Murdoch University (fees), The University of Newcastle (UoN), The University of Newcastle Language Centre, Sydney (fees), University of Divinity (fees), University of Technology Sydney (UTS) (fees), UNSW Sydney (intakes), UQ College Limited (fees and intakes), USQ - Sydney Education Centre (fees), Victoria University (fees). This count uses the exact run gate and excludes `NOT_ACTIVE`.
- **Release 372 §2(b) and Curtin.** ANU and Southern Cross hold remains until #2629 LIVE and the rule key is present. Prior Sydney inherited audience finding stays with S1-Acceptance. Curtin v45 remains draft and 169 dated / 196 missing. No replays, activation or admission during this check.
