# Seven-field recovery and the existing bulk intake path

13 December 2026 · Melbourne · PC-OD3-20261213-02 · SS-Programme-Control · RM0

**S1-Build, correct item 3 of the [existing design](https://github.com/msinghbs-ai/coursefinder-admin/blob/75e897608611cc4978d5963c20b1daf5ffc6624d/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) before cutting the release.** The current reader already emits intake proofs. Use both proof stores. The engineering scope remains the single **Engine-AdmitWhatIsMissing** PR including Engine-C23-Accuracy, acknowledged in S1-Build’s own chat (ENG-S1-20261213-ADMITWHATISMISSING-RM0). This record changes no production data or permissions. It supersedes the candidate counts and the direction to start with 37 in the [previous brief](OD3-DELIVERY-BRIEF.md).

## 1. Evidence for the build

Run the numbered, read-only [identity and proof queries](OD3-CANDIDATES-AND-C23.sql) separately. Statements 5 and 6 independently check persistence and the container response. Project `fxcwkweaxjtknorudmwp`, rolling 24 hours, platform-wide at 16:17:51–16:18:03 AEDT.

- Build `8932310b5ecc`, `d74-proof-v2`. Raw reader output includes **5,442 intake blocks with rows**. The trigger `security.d74_candidate_capture_tg_v1` writes fees and English to `pipeline.d74_proved_candidates`. It writes intake facts to **`pipeline.d74_proved_rows`**. Checking the former alone led to the incorrect zero.
- **13,403 portable populated intake ordinals** on 5,284 evidence IDs across 294 jobs. 12,096 have a 2027 year label and non-empty date. Neither count establishes a valid date, course, audience, distinct missing value or admission. Count receipt-backed changes separately.
- The current bulk tick looks at the first store. For intakes reuse the candidate branch of `security.d74_intake_proofs_pick_v1`, including `security.d74_intake_proofs_from_candidates_v1` and `security.d74_candidate_rows_pages_v1`. Require the container proof for this route. Check source eligibility and run the existing validator. Do not silently substitute a database fallback or invent a new proof format.
- The raw 161 fee/intake hits are evidence overlaps. After checking course identity, 83 have matching dispositions and two single-code matches require independent review. These 85 signals span 81 courses, with 83 held, one same and one no-page outcome. Another 66 point elsewhere and ten lack usable identity. The former 37 final-field cases break down into 32 wrong courses and five unbound, **zero ready**. A matching disposition can be a rejection. Never submit an overlap as an admission. COORD-S1 owns [its cohort query](OD3-ONE-FIELD-COHORTS.sql).

## 2. What the university table measures

[Dashboard and checks](SEVEN-FIELD-DASHBOARD.sql) · [Frozen results by provider](SEVEN-FIELD-SNAPSHOT.csv) · [Original definition](DASHBOARD-FIELDS-QUERY.sql) · [Earlier OD3 review](END-TO-END-REVIEW.md)

The snapshot is from one statement at **16:16:49 AEDT**, reporting year **2027**. All 45 university rows matched the original query on fill and reader indicators. The scopes overlap. Never sum them or use one as the baseline for the other.

| Population | Courses | All seven | One short | Present / possible | Missing |
|---|---:|---:|---:|---:|---:|
| 45 active universities, all active courses | 11,794 | 2,708 | 2,565 | 54,147 / 82,558 | 28,411 |
| 53 universities and university colleges, active courses open to international students | 12,065 | 2,719 | 2,582 | 55,172 / 84,455 | 29,283 |

Presence means non-empty description, in-date active international or audience-neutral official URL, active fee for the year, active intake for the year with start date, active course entry row, active course English row and a scholarship flag in search. Reader symbols report configuration or activity separately. UWA has 252 of 334 courses with fees despite no current fee reader indication. A published minimum, proof for a specific international applicant and a scholarship award each need their own test. The 53-provider fee presence total of 6,210 is one above the earlier strict measure of 6,209. Freeze definition and timestamp before comparing.

| Field at 45 universities | Present | Missing | Only missing field | First action |
|---|---:|---:|---:|---|
| Academic entry | 5,398 | 6,396 | 795 | Resolve by qualification, country, course and level. Check provider fallback independently. |
| Description | 6,121 | 5,673 | 669 | Check 558 with no current machine decision, including 434 cycle copies. Validate exact course and text. |
| Fees | 6,183 | 5,611 | 604 | Check dated schedules and labelled tuition. 333 final gaps show a reader miss. |
| Intakes | 6,240 | 5,554 | 393 | Check existing proof rows first. 250 final gaps show a reader miss. |
| Official link | 8,848 | 2,946 | 0 | Confirm the course page identity. One link can enable several other fields. |
| English | 10,674 | 1,120 | 4 | Inspect the four missing reader results against official test requirements. |
| Scholarships | 10,683 | 1,111 | 100 | Check applicable awards and search projection without assuming every course qualifies. |

**Why all seven remain rare.** Of 28,411 missing indicators, 15,718 belong to courses with no qualifying link, including the link itself. Of the remainder, 7,441 have a link without a cycle copy, 72 have a copy without a fields result and 5,180 have a fields result. These are routing signals measured at 16:10:57, not causal attribution. A fee schedule, separate PDF or other provider evidence can exist outside the page cycle. A page containing “2027” does not locate a 2027 international fee.

**Course entry and effective entry are different measures.** 5,121 of the 6,396 course-level gaps have an admitted provider signal, including 633 of the 795 one-short cases. One code per eligible provider across 22 providers, tested for India and China, gave 44 paired Website and Zoho v3 database function results. Outcomes agreed on 44. Ten showed a sourced published minimum (eight provider, two course-country), 34 returned contact provider. This is a diagnostic sample, not a population estimate or an HTTP check. Do not add 633 or 5,121 to the completion count.

## 3. Delivery order and acceptance

1. **Select the missing course-field before the batch limit.** In the 53 providers, all audiences, 26,706 of 36,844 fee and intake judgements in the previous 24 hours at 16:13 were already filled (7,271 of 10,779 fees and 19,435 of 26,065 intakes). That measures judgements, not elapsed compute. The existing skip-filled rule is at combined page level. Prioritise bound, due, missing fields with usable proof, then stored-page re-reads, then genuinely missing evidence. Within each prioritise one-short courses and use oldest due work for fairness. Maintain due reviews, changed evidence, corrections and additional distinct terms. A bad binding goes to discovery. It must never authorise a sibling write.
2. **Use existing intake ordinals in bulk.** Keep separate source cursors or typed keys. Reconcile job, provider, evidence ID and hash, reader build, rules hash, proof version, ordinal and the actual course. Validate date, reporting year, international audience, campus and term. Rule B requires an approved applicable calendar. Preserve locks, GOLD1/GOLD2, G3/G4, receipts and per-consumer readback. Replay, parallel claims, hash changes and a second distinct term must work predictably. Do not resubmit an unchanged hold.
3. **Keep the remaining signed-off scope together.** C23 link refresh uses links. Supersession requires proven replacement lineage. Re-evaluate affected failed checks once in bounded batches including older failures. Bound both delivery ticks by remaining time and actual workload. Recover expired abandoned claims only after checking liveness. Preserve the D74 build key or stop and report the precise release dependency. Keep the existing tests, telemetry and release records in the same Pilot PR. No extra cron or second engineering owner.
4. **Qualify before release.** Rehearse a genuine intake ordinal through the existing validators, an additional distinct term, replay with zero duplicate receipts, the 37 negative bindings, wrong audience/year, calendar mismatch, stale proof, manual lock, live lease, abandoned lease and a slow batch. Compare a fixed before/after cohort. Confirm deployment hashes. On a legitimate positive case, read canonical data, Website and Zoho through their actual consumer routes. Record any HTTP or projection gap separately. Stop the affected route on a false admission, duplicate or lock violation and use the governed rollback. Keep `university-evidence-steps` paused pending a separately supported recovery decision.
5. **Measure outcomes.** Report distinct missing-to-present admitted course-fields per elapsed hour, newly complete course IDs less regressions, residual one-short courses, already-filled share, holds by reason, consumer mismatches and C23 first checks versus retries. Use the same IDs, as-of times and tests for both snapshots. Keep missing values visible even if held. Track sourced non-applicability separately from literal coverage. Review or blocked is unresolved. Do not count reader activity, raw facts, retries or reclassified cases as new admissions.

## 4. Configuration and container delivery

- **Ordinary provider changes go through the existing services without a Pilot PR.** Use versioned mappings, scoped official sources, approved calendars, campus aliases, fee schedule registrations and field-specific rules. Compare the latest mapping first, change one owned block, submit targeted stored evidence with the new configuration hash, qualify positive and negative fixtures in the confirmed container, then verify activation and the first-cycle receipts. Roll back the affected version if validation deteriorates. One owner per provider and field.
- **Automatically prepare a new configuration for the job.** [Reader settings](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/693866f3c75385a9bf460190443efef0c2e357dd/cloudflare/reader-burst/src/index.ts) are supplied per job. In the 24 hours checked, 1,976 completed jobs used 239 settings hashes on one build, with 18,443 items done and zero failed items in those jobs. A new mapping does not inherently require a new executable image. Prove consumption of the expected version and hash. Existing autoswitch must pass qualification. A new executable capability is a global code change. The [image workflow](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/693866f3c75385a9bf460190443efef0c2e357dd/.github/workflows/cloudflare-reader-deploy.yml) is manually dispatched. Do not claim automatic image deployment or lift the 11:35 hold. The [proof producer](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/693866f3c75385a9bf460190443efef0c2e357dd/supabase/functions/coverage-sweep/d74-proof.ts) already includes intake rows.
- The automatic mapping process recorded 76 attempts at 18 providers with no saved version. Fee diagnostics included 64 missing a year on the line, eight with too few pages and four missing a printed period. This is one generator, not every source of drafts. Inspect the year-bound fee panel and period before proposing rules. Reuse held evidence first. For UNSW and Bond sample the exact panels before mass reads. Test the missed configurations for Torrens, CQU, Flinders, UWA, RMIT and UTS. Keep official links, calendars, tuition source permissions, mapping limits and spending within current authority.
- Keep active data work moving separately. Confirm Sydney refind leads, Curtin/Monash conflicts and the ACU calendar mismatch. No inferred day for a month or an unrelated semester. Do not release the QUT hold without the required evidence. The [P0 register](../INCIDENT-P0-REGISTER.md), [mandate](../MANDATE.md) and each lane’s current outbox take precedence for ownership and live status.

## 5. Complete dispatches for the GitHub Admin channel

### S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-OD3-20261213-02 corrects PC-OD3-20261213-01. StudySearch v7.2, Australia, 2027, RM0, Master Plan §3b. Use only Supabase fxcwkweaxjtknorudmwp. Read current GitHub Admin main before action. Keep the evidence scheduler paused, protect existing settings, locks and proof gates. No new authority or spend.
Use the one Engine-AdmitWhatIsMissing Pilot PR already approved by name in your chat (including Engine-C23-Accuracy). Correct design item 3 now. The current image DOES emit intakes. Check statements 5 and 6 of OD3-CANDIDATES-AND-C23.sql. In 24h we measured 5,442 intake proof blocks, 13,403 persisted ordinals, 12,096 with 2027 label and non-empty date. Query pipeline.d74_proved_rows for intakes. Do not infer zero from pipeline.d74_proved_candidates. Reuse the existing intake proof picker and validator, preserve the exact job, course binding and independent source cursor. Prioritise genuinely missing fields before limiting work. Demonstrate a valid case through both consumers, a held case, a duplicate replay and all twelve release checks. No separate reader release merely to produce proofs. Keep ordinary provider changes in configuration. Do not submit the former 37. Return the consolidated PR, proof and release evidence, exact residual blockers and next action.
Admin operating model https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
Mandate https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
P0 register https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md
Plan, definitions and tests https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/SEVEN-FIELD-ENGINE-PLAN.md
Identity and proof SQL https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/OD3-CANDIDATES-AND-C23.sql
Dashboard SQL https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/SEVEN-FIELD-DASHBOARD.sql
Counts https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/SEVEN-FIELD-SNAPSHOT.csv
Prior brief https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/OD3-DELIVERY-BRIEF.md
Pilot code https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/693866f3c75385a9bf460190443efef0c2e357dd
Proof producer https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/693866f3c75385a9bf460190443efef0c2e357dd/supabase/functions/coverage-sweep/d74-proof.ts
Outboxes to read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
RETURN RESPONSE TO: SS-Programme-Control and COORD-S1 through your own GitHub Admin outbox https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md. Include PC-OD3-20261213-02, Melbourne time, receipt IDs, one commit-pinned link, outstanding items and owners. Do not ask the Platform Admin to relay.
```

### COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-OD3-20261213-02 corrects PC-OD3-20261213-01. StudySearch v7.2, Australia, 2027, RM0, Master Plan §3b. Use only Supabase fxcwkweaxjtknorudmwp. Read current GitHub Admin main before action. Keep the evidence scheduler paused, protect existing settings, locks and proof gates. No new authority or spend.
Verify S1-Build's intake input against both proof stores and correct the P0 register and OD3-ONE-FIELD-COHORTS.sql if still based on evidence overlap. None of the former 37 is ready. Separate 83 same-job dispositions and 2 code-only leads from 66 wrong-course and 10 unresolved signals. Keep the 45-university dashboard separate from the 53-provider international scope. Direct existing configuration owners to link and qualify only applicable missing fields, starting with evidence already held, without another Pilot PR. Keep provider entry scope separate from course coverage. Check the first-cycle outcomes through Website and Zoho, both numerator and denominator, held counts and reversions. Record the count of newly complete courses and admissions/hour. Reconcile once in the P0 register. Return evidence, owners and next action.
Admin operating model https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
Mandate https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
P0 register https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md
Plan, definitions and tests https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/SEVEN-FIELD-ENGINE-PLAN.md
Identity and proof SQL https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/OD3-CANDIDATES-AND-C23.sql
Dashboard SQL https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/SEVEN-FIELD-DASHBOARD.sql
Counts https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/SEVEN-FIELD-SNAPSHOT.csv
Prior brief https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/OD3-DELIVERY-BRIEF.md
Pilot code https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/693866f3c75385a9bf460190443efef0c2e357dd
Proof producer https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/693866f3c75385a9bf460190443efef0c2e357dd/supabase/functions/coverage-sweep/d74-proof.ts
Outboxes to read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
RETURN RESPONSE TO: SS-Programme-Control and S1-Build through your own GitHub Admin outbox https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md. Include PC-OD3-20261213-02, Melbourne time, receipt IDs, one commit-pinned link, outstanding items and owners. Do not ask the Platform Admin to relay.
```
