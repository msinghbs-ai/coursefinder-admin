# Proof to admission after Pilot #2240

PC-OD3-20261213-03 · SS-Programme-Control · 13 Dec 2026, Melbourne · RM0 ENG-PC-20261213-PROOF-ADMISSION-RM0

## Current review · 13 Dec 2026 · PC-OD3-20261213-04

**One shared engine change. UniFinder owns provider configuration.** Follow the [S1 mandate](../MANDATE.md) and [DR-19](../../../../AGENT-OPERATING-MODEL.md#fault-ownership-and-simplification-at-every-review). This review refines [S1-Build’s existing Engine-ProofToAdmission work](https://github.com/msinghbs-ai/coursefinder-admin/blob/7950aca5cecf025883667b2ca6e63424ed8758ee/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md). Its rehearsal is separate from production. The four original JCU fee recoveries are [complete](https://github.com/msinghbs-ai/coursefinder-admin/blob/7172ec003ec6c8ff63a2cda1c057a3254fbdb8c0/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md). Do not repeat them.

### Where work stopped

Production read-only checks at 19:17–19:22 AEDT. Run [trace statements 21 and 22](PROOF-ADMISSION-TRACE.sql) separately. Window 18:00 inclusive to 19:15 exclusive AEDT on 13 Dec, reporting year 2027, all D74 fee, English and intake batches. Checks include repeated work and older proofs. Bulk, audited re-verification, new arrivals and net gains are separate measures.

| Outcome | Checks | Next action |
|---|---:|---|
| Already filled | 1,745 | Skip unchanged work early. Preserve real corrections and separate terms and campuses. |
| Proof failed | 944 | Trace the source, binding, reader and validator. The reason determines ownership. |
| Native fee conflict or missing key | 68 | 13 input positions on 12 courses. Compare the original row, contract, source and locks. |
| English evidence unbound at write | 41 | 13 positions on 13 courses across eight providers. Compare the binding checks below. |
| Earlier source quote missing | 8 | Keep the source-change hold pending new evidence. |
| **Total** | **2,806** | **Zero D74 receipts.** Investigate 109 write refusals. They do not establish 109 eligible gaps. |

All 13 English cases had matching retained hashes. The current D74 official link check passed 13, the native exact coverage-page check passed zero, and all already have active English data. Compare the exact test, score and components as possible corrections. Separately, statement 6 reproduced 11 earlier fee receipts where current bulk page matches were zero and D74 link matches were 11. Median proof storage to batch start was 399 seconds. Commit latency remains unmeasured.

### Release check for [Pilot #2241](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2241) · intake receipts

**Reproduced in a SELECT fixture, not observed in production.** [The `disp` join at 32f2591](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/32f2591a831e82f7405c54207497d8195d0b5a6f/supabase/migrations/20261217000000_cf247_s1944_engine_proof_to_admission.sql#L474-L502) matches a batch, page and optional course, then ranks any non-null receipt ahead of an ordinal match. [Trace 23](PROOF-ADMISSION-TRACE.sql) fixes the batch, page and course. Intake 1 has receipt 101, intake 2 is held and intake 3 is untouched. The ranking assigns 101 to all three. Summing the matched rows reports three written items for one receipt. This is a tracking error and can conceal outstanding work. It does not establish extra catalogue writes. At 19:27:59 AEDT the new queue was absent from production.

Trace 24 found multiple intake ordinals in **3,838 of 4,852** provider/job/page groups across 39 providers on 13 Dec before 19:15, with up to 16 ordinals per group. These are inputs exposed to the shape, not a count of errors.

**S1-Build.** Keep competing values together for conflict detection. Settle each proof only against its own unambiguous disposition within the claimed revision, provider, job, field, year, evidence and course. For `proved_row`, the candidate reader carries `ordinal` into D74 `row_number`. Require that match in the join and remove receipt-first ranking across positions. Use an explicit source key if another route renumbers. Never borrow an outcome when identity is unresolved. Preserve the fee and English paths without ordinals. Count exact receipt identities separately from net gains.

`d74_job_batches_v1` can stop at a batch limit or deadline. Test a partial job as well as a fully deferred job. Keep untouched work eligible for bounded continuation in the existing queue instead of finalising it as `NO_ROW_TAKEN`. Park legitimate unchanged holds. Run the writer in a rollback rehearsal with mixed outcomes in either order, no receipts, a cut-off and replay. Require one receipt for the written item only, the correct hold and eventual processing of the untouched item. If released, first audit existing item/receipt pairs and reconcile only confirmed attribution errors, without replaying catalogue writes.

### Simplify the existing shared path

1. **One binding decision.** Compare `d74_candidate_pages_v1`, `bulk_admit_v1` and native batch checks for identical inputs. Pass verified binding, scope and reason to the existing writer. Preserve stricter field-specific checks explicitly. A ranking miss must not discard eligible work. Never treat an alias alone as proof.
2. **One bounded item per input revision.** Deduplicate new, reused and backfilled work by source, course, field, year and typed proof position including intake ordinal. Prioritise eligible gaps before job expansion. Park an unchanged blocker until an input changes or the existing review is due. Reuse existing proof stores, fallback, validator, writer and receipt. No second writer, scheduler or retry loop.
3. **Factor repeated work.** The 18:00–19:00 subset had 2,379 dispositions across 34 provider/field pairs and 66 provider/field/job combinations. Profile `d74_row_unchanged_v1` and the disposition trigger. Both can call `d74_judgement_key_v1`, which calls `d74_write_block_fp_v1`. Compute invariant rule and settings inputs once per consistent statement. Keep job, course, evidence and revision inputs distinct. Recheck mutable locks, source, native row and fence at commit. Never reuse a pre-write fingerprint as post-write state. Show which lookup, scan or branch was removed and measure the savings.
4. **Prove the change.** Use the same bounded workload before and after in rollback. Include valid and conflicting identities, siblings, a wrong year, changed locks or source, replay, extra terms, late arrivals and interruption. Expect one retained change and matching receipt per valid new value, zero duplicate writes on replay and no weakened holds. Report eligible keys, work per key, proof-to-commit p50/p95, oldest eligible delay, net gains and losses per hour, OD3 and separate consumer checks. Retain P0 acceptance and two unattended result-bearing cycles.

### Configuration and release

In [feedback step 1](https://github.com/msinghbs-ai/coursefinder-admin/blob/97414d87215f68b3c260fb10fdcb410f438af553/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md), the two entry reader misses go to UniFinder. The three conflicting availability cases require human review. JCU needs calendar evidence and reader work. No provider-specific code.

At 19:18 the confirmed build was `8932310b5ecc`. The 35 fields jobs created since 17:05 through 19:17 had 28 settings digests on this build. Confirm loaded runtime rules by mapping version, rule digest and first result. For packaged changes, use authorised container deployment and verify the build and fixtures. The [Pilot workflow inspected](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7efce4808e757cb269d0c3c32683e7dc6af1f93d/.github/workflows/cloudflare-reader-deploy.yml) declares `workflow_dispatch` only. Automatic image release was not verified. Track any missing automation once under [E14](../../2026-12-12-uniscout-unifinder-convergence-validated-plan.md). No new approval or settings change follows from this record.

---

## Earlier diagnosis and dispatch · PC-OD3-20261213-03

The following is historical. The current review supersedes prior assignments and completed actions.

**Act on the four James Cook original fees first.** The 11 Macquarie fees give a positive example of an avoidable delay. The bulk route declined them within seconds and the standard D74 writer accepted the same evidence several minutes later. A second issue prevents a verified candidate reaching the native writer when an old unverified row owns its key. Raising throughput alone would repeat both outcomes.

[Read-only diagnostic statements](PROOF-ADMISSION-TRACE.sql) · [18:00 cohort](https://github.com/msinghbs-ai/coursefinder-admin/blob/ce7b2882980027fa1676362dc74644c61ecbfbe0/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv) · [s1943 implementation](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7efce4808e757cb269d0c3c32683e7dc6af1f93d/supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql) · [Live register](../INCIDENT-P0-REGISTER.md) · [Mandate](../MANDATE.md)

## Immediate work within existing authority

1. **S1-Build** owns the governed delivery work with the existing field owners. Use statements 12, 18 and 19 separately. Four James Cook 2027 international annual fee rows are unverified. Original evidence was retained and the current own-page identity check was true. Each amount and basis agreed across the listed evidence IDs in the last seven days, with no competing proven amount or basis in that test. None alone completes an OD3 course. The IDs can represent successive copies of one source.
2. Before acting, verify the original quote, date, hash, page ownership, audience, amount, period, source gate, manual locks, later changes, exclusions and current approval. Review the original fee, not just its newest matching candidate. If the only remaining issue is identity, use the existing audited `security.fee_identity_reverify_v1` route under its own permitted role and bound, with a logged reason. Start with a single qualified row and read back the audit event, canonical row, projection and both consumers. Continue eligible rows without a new acquisition. Preserve the exact hold when ineligible. This function can activate and republish the original row. Never use it for a disputed period, to overwrite evidence, or to reinstate a superseded value.
3. **COORD-S1** independently validates each outcome, distinguishes the 53-provider cohort from all-provider writer work and records the result in the one P0 register. Count newly filled fees separately from newly completed courses. No independent writer or new schedule.

| James Cook code | Annual fee, AUD | Agreeing evidence IDs | Original fee ID |
|---|---:|---:|---|
| 074894M | 45,712 | 5 | `91c9443f-1284-4ff7-b431-9e663c250edd` |
| 076291M | 47,952 | 5 | `d1ce446e-a209-4c28-9ec8-2a0228fbaba8` |
| 081132F | 40,520 | 4 | `e3d9568b-b409-4384-af68-33c69c438271` |
| 085458G | 44,600 | 5 | `03ace10d-aef2-4aa3-a371-604bf100677f` |

### What is being refused

At 18:19:16, **57** fee attempts since 17:05 across **11** courses showed `proof_ok`, the conflict reason and an unverified row owning the same course, source and 2027 key. **Six** of the 11 needed only this fee. The writer prefilter in `security.d74_fee_batch_v1` checks for an active international row **or any row on that key** before passing a request to `security.native_fee_admit_v1`. The latter's conflict handling cannot run on a request the former excludes.

| Status of latest conflict | Courses from the post-release selection | Direction |
|---|---|---|
| Same evidence and annual terms | La Trobe 017544F, 024379M, 029305M, 110240B | Identity signals did not pass. Verify identity first. These are separate from the three intake holds. |
| Evidence changed, same terms | James Cook 081132F, Murdoch 089239G | Only James Cook had a positive original own-page signal. Reconcile original source first. |
| Held total versus proposed annual | Curtin 014167F, 018030B, 074652G, UniSQ 067687K, ANU 118565E | Preserve holds for explicit evidence-based correction or Layer 4. Equal numbers do not establish equal periods. |

The seven-day check at **18:22:04** saw **1,250 attempts across 22 still-missing keys** including this post-release subset. Seven keys shared evidence and terms, six had changed evidence, eight had a period conflict and one previously superseded row required separate review. Twelve were one field short. Statement 18 gives a fresh worklist. Keep each case keyed by course, year, field, approved source and blocking state. Do not invent a new key to avoid a conflict.

**ANU 118565E** is a reproducible negative case. Candidate 32218 passed the current candidate proof check for A$27,270 annually. Bulk held the page binding. D74 reached the native conflict instead at 18:02. The existing unverified row has A$27,270 as a total. Keep it held. Restore neither value solely to improve the count.

## Timing evidence and diagnosis

All times are AEDT. Rolling observations below have distinct cutoffs. Statement 1 at 18:13:58 matched the 18:00:35 cohort CSV, MD5 `cfd6ab289d8d2b5e36eb7c298aa2e5be`. All 53 provider-level digests of sorted course IDs and link, fee and intake flags matched. 12,065 courses, 9,094 links, 6,220 fees, 6,412 intakes, 4,867 complete and 2,763 one short. The 250 link events in the release report are not 250 net new links. The earlier 15:54 baseline is not a 17:05 release snapshot.

### Macquarie trajectory

- Job `9f7a0a83-c55c-4e01-8945-c9f2850f996d`. The first matching stored proof was at 17:47:13 and the first bulk refusal at 17:47:18. All **11** matched on course, field, job and evidence. D74 batch timestamp 17:53:55, receipts 230028–230038. The median observed proof-to-batch interval was **399 seconds**. The transaction timestamps are not wall-clock commit or HTTP publication times.
- **Zero of the 11** matched the current ranking join on bound coverage evidence. **Zero** matched the bulk predicate on a read, bound coverage URL. **All 11** matched the D74 official course URL comparison. Those predicates cover different cases. Retain D74's actual identity, approved host, audience, year, conflict and write checks. A URL match alone is not sufficient.
- In the first observed window the bulk cursor was current. The 354 fee dispositions were 302 same, 50 held, two refused. Of the 50 held, 40 were for binding. Never report same rows as admissions. Flinders 107691A had two receipts for one course. Its D74 job completed on 8 Dec and the direct proof join did not resolve. Do not attribute that course to a new bulk intake path.
- The bulk function supports fees and English only. The live intake change weights jobs against `pipeline.d74_proved_rows` inside provider ordering. It still calls the normal D74 job, proof-readiness check and intake writer. It does not dispatch an individual intake ordinal on arrival.

### How much ready work is there?

For post-17:05 proof rows through the **18:16:26** replay, the stored-candidate checks returned 357 fee results and 853 intake results. These are historical facts checked against current catalogue state. Some are already admitted. This is not the whole seven-day backlog. A changed rule needs current requalification.

| Candidate check outcome | Fees | Intake ordinals |
|---|---:|---:|
| Field already present | 340 | 457 |
| Reporting year unproved | 6 | 326 |
| Official binding missing | 10 | 55 |
| International view unproved | 0 | 15 |
| Verified before checking native key | 1 | 0 |

For 183 intake rows the current source selector returned `rules_changed`. The candidate replay is a diagnostic only for those rows. A field without a course ID cannot be declared a gap on a specific course. Statement 11 found one remaining fee proof verified before the native-key conflict, ANU. **No unrestricted ready backlog was proved by this sample.** The other identifiable missing fields had unproven year. Check the official year in the stored evidence for RMIT 079592G, 103390B, 116687M and 120663G, Bond 078187F and Newcastle 117172H. Use the latest approved mapping, with a negative test. No invented year, day or calendar. Re-read Bond only once under the changed rules when qualified.

### Repetition and scheduler pressure

- Statement 13 at 18:15:12 saw 2,207 already-filled D74 dispositions for fees, English and intakes. 871 had a previous disposition for the same evidence ordinal between three and 24 hours earlier. 868 also matched on course, evidence hash and quote across different jobs. Another 606 had a previous judgement inside three hours and 730 had none within 24 hours. A 24-hour interval might suppress some of the 871. It cannot be assumed to remove all of them. Full judgement keys, explicit rechecks and state changes matter. The 72-hour no-write rest applies to a job and does not park busy proof jobs.
- At 18:22:32 the first 400 skipped candidates had 1,830–1,893 checks each. **Zero** had a current open source gate. The remaining 4,294 had one check each in the earlier scan. 141 fees beyond the head now passed their source gate, but none was a missing fee. In statement 20, prioritising the least checked instead exposed 83 with an open gate, all already covered. Prioritising missing English too surfaced seven gaps, all still gated, and 77 open sources. **Zero additional immediately eligible gaps in either trial.** This is evidence for fair scheduling, not a reason to reoffer the entire queue. The live English branch of `admit_course_lacks_v1` always returns false because it is scoped to OD3.
- The Bond and CQU intake jobs in statements 16–17 were selected 36 and 27 times respectively by 18:17. Their current judgements were pending checkpoints. At 18:18 Bond had 69 of 69 fresh database pages. CQU had zero of 20 with a matching checkpoint. Use current proof state rather than a stored busy label. A claim finishing can change this immediately. Do not steal leases.
- At about 18:14, fees and English ran eight times and were deferred 22 times by scheduler decisions. Completed runs averaged 68.73 s, with 18 of 160 considered jobs deferred for time in the earlier tick sample. Intakes ran 34 times averaging 41.21 s. Data delivery ran six times and was deferred 36 times. Snapshot freshness has its own delay. A scheduler deferral is different from an in-run job deferral. Do not sum them. Do not increase timeouts or unpause the scheduler on this evidence.

## One global change if a new build is required

S1-Build should reconcile [Pilot #2240](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2240) against the signed scope. That release is merged. A new branch requires the established named authorisation in S1-Build’s own chat. Use one consolidated proposal **Engine-ProofToAdmission**. This dispatch is not release approval.

1. Use the durable proof stores as the source of work. Prioritise exact missing, qualified course-fields across providers before the provider or job limit. Keep independent, typed positions for single-value candidates and intake ordinals, include reused job results and ensure late commits cannot be skipped. Wake the existing worker on completed evidence where supported. Reuse the current scheduler and avoid unbounded work in the reader transaction.
2. Let the existing D74 validator and writer accept a bounded set of page IDs and ordinals, with the current choice of source and qualification. Recheck every current scope and proof condition before writing. When the bulk coverage table cannot confirm a binding, route the case to authoritative D74 verification once. Never turn the weaker predicate into proof. Keep all competing fees for the same course visible together. Preserve additional legitimate intake terms and supersession decisions. Use the existing course-field fence, audit trail and idempotent receipt. No second catalogue writer.
3. Mark a field awaiting database proof as pending against its input key. Wake on checkpoint or changed state, with a bounded recovery interval. Keep unresolved holds out of the ready selection until their evidence, binding, source, policy, blocking key or due review changes. Include the actual native row status and key in the change detection. Rotate outstanding checks by last attempt with ageing. Keep a fair share for corrections, due refreshes and new terms. Do not retry the same closed gate every minute.
4. Instrument proof stored, first eligible, first selected, canonical commit, projection, Website and Zoho. Count eligible jobs waiting, oldest age, p50/p95 latencies, distinct admitted course-fields per elapsed hour, OD3 gains and losses and every exclusion reason. Measure the source of time rather than using scheduler success or reader volume as output.
5. Rehearse the exact cases above plus wrong-course, wrong-year, wrong-audience, different periods, duplicate ordinals, changed evidence, manual lock, two concurrent consumers and interrupted claims. Compare before and after on a fixed, production-shaped, rolled-back set. Proposed acceptance for eligible work is selection on the next available cycle and p95 canonical receipt within two minutes at the tested load, with zero duplicate or unsafe writes. Prove throughput on a backlog larger than a cycle. State the actual eligible denominator. A quiet period cannot establish peak throughput. Preserve the P0 criteria, controlled release, before/after hashes and rollback.

**No live mutation in this review.** No change to the three-hour setting, budget, source permissions, proof gates, calendar steps or paused job. Provider-specific rules remain configuration. The seven-field dashboard and the strict three-field cohort are distinct measures.

## Complete dispatches

### S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-OD3-20261213-03 · P0 · RM0 ENG-PC-20261213-PROOF-ADMISSION-RM0 · Master Plan §3b. StudySearch v7.2. AU 53 providers, active courses open to international students, reporting year 2027. Use Supabase fxcwkweaxjtknorudmwp only. This is the Platform Admin's request for urgent proof-to-admission diagnosis. Act now within existing authority. Keep all gates, locks, manual controls, paused jobs, budget and audit rules. This dispatch grants no new Pilot approval, settings change, override or spend.
Own engineering and authorised proven-data delivery. Run SELECTs 6, 11, 12, 18 and 19 from the trace below, separately. Recheck the original James Cook fees 074894M, 076291M, 081132F and 085458G. On exact original proof and all checks, use the existing audited fee identity re-verification and publication route if authorised. Never revive a conflicting total. Classify the blocked keys once. Route RMIT 079592G, 103390B, 116687M, 120663G, Bond 078187F and Newcastle 117172H to their existing field owners for stored-source year verification. No blanket re-read. Confirm case dispositions and keep acting on eligible gaps.
Reproduce the Macquarie bulk/D74 binding mismatch and 400-row retry starvation. Apply the read-only queue order trial. Review #2240 delivery against the approved scope. Where implementation needs named authority, raise ONE consolidated global decision in your own chat, Engine-ProofToAdmission. Reuse D74 for exact intake ordinals and canonical writes. Do not branch before named approval. No provider-specific code. Return measured latency, receipts, any holds and the scope decision immediately.
Admin msinghbs-ai/coursefinder-admin main
Operating model https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
Master plan https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md
Mandate https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
P0 register https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md
Working brief https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/PROOF-ADMISSION-RECOVERY.md
SQL https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/PROOF-ADMISSION-TRACE.sql
Frozen cohort https://github.com/msinghbs-ai/coursefinder-admin/blob/ce7b2882980027fa1676362dc74644c61ecbfbe0/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv
Release source https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7efce4808e757cb269d0c3c32683e7dc6af1f93d/supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql
Read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md
Read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
Read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
RETURN RESPONSE TO: SS-Programme-Control and COORD-S1 using your own GitHub Admin outbox https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md. Quote PC-OD3-20261213-03, time AEDT, receipt IDs, measured cohort changes, residual blockers and owner, next action and commit-pinned evidence. No routine relay by the Platform Admin.
```

### COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-OD3-20261213-03 · P0 · RM0 ENG-PC-20261213-PROOF-ADMISSION-RM0 · Master Plan §3b. StudySearch v7.2. AU 53 providers, active courses open to international students, reporting year 2027. Use Supabase fxcwkweaxjtknorudmwp only. This is the Platform Admin's request for urgent proof-to-admission diagnosis. Act now within existing authority. Keep all gates, locks, manual controls, paused jobs, budget and audit rules. This dispatch grants no new Pilot approval, settings change, override or spend.
Own independent monitoring and the one P0 register. Verify course IDs and all three flags against the 18:00 cohort. Reproduce the Macquarie early refusal and delayed D74 receipt, skipped-queue starvation, checkpoint repeats, 57 conflicts on 11 keys since release and 1,250 attempts on 22 still-unfilled keyed courses in seven days at 18:22. Separate held, same, unknown, qualified, admitted, published and regressed. Check both consumers for each legitimate positive. Reconcile activation authority separately. Never count changed retry policy, a scheduling success or a passed source gate as new OD3 coverage. Report throughput and first failures on the existing checks without waiting for the hour.
Admin msinghbs-ai/coursefinder-admin main
Operating model https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
Master plan https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md
Mandate https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
P0 register https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md
Working brief https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/PROOF-ADMISSION-RECOVERY.md
SQL https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/PROOF-ADMISSION-TRACE.sql
Frozen cohort https://github.com/msinghbs-ai/coursefinder-admin/blob/ce7b2882980027fa1676362dc74644c61ecbfbe0/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv
Release source https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7efce4808e757cb269d0c3c32683e7dc6af1f93d/supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql
Read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md
Read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
Read https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
RETURN RESPONSE TO: SS-Programme-Control and S1-Build using your own GitHub Admin outbox https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md. Quote PC-OD3-20261213-03, time AEDT, receipt IDs, measured cohort changes, residual blockers and owner, next action and commit-pinned evidence. No routine relay by the Platform Admin.
```
