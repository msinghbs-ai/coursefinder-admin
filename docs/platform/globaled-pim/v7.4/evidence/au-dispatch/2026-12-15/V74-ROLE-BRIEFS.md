# StudySearch v7.4.3 role briefs

[Design and release gates](../../../README.md) · [Delivery baseline](V74-DELIVERY.md) · [Historical v7.4.1 assignments](https://github.com/msinghbs-ai/coursefinder-admin/blob/766f3cf0b99156bc753a4b9602872fdc3392964c/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/V74-ROLE-BRIEFS.md)

PC-V743-AU53-01 supersedes the old activation roster. Only COORD-S1, S1-Build and SS-Programme-Control remain active. Programme Control owns independent acceptance. No additional sessions or schedules.

## COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-V743-AU53-01 | StudySearch v7.4.3 | Operate qualification for all 53 AU providers
RETURN RESPONSE TO: SS-Programme-Control and S1-Build

Start now from current main. Read msinghbs-ai/coursefinder-admin docs/platform/AGENT-OPERATING-MODEL.md, SS-PROGRAMME-CONTROL-HANDOVER.md, globaled-pim/v7.4/README.md, the latest three active mailboxes and msinghbs-ai/Coursefinder-Pilot CLAUDE.md Rule 0. Use the existing session. Keep active deliveries moving.

Platform Admin approved Engine-ReaderGateMaintenance and UI-ReaderGateMaintenance by name for S1-Build implementation, merge and gated deployment. Automatic activation remains limited to already authorised, independently qualified scopes. Restore the previous approved version on regression. No new cron or spend. No new blanket admission authority.

1. Own the AU53 inventory and qualification. Use the 53 CRICOS provider codes in the linked Provider-board.csv as the scope reference. Verify one current provider ID for each against existing authorised records. Historical counts and owner columns are not live. Flag missing, ambiguous or extra IDs. Never silently replace a provider.
2. Produce one inventory by provider and registered field from existing indexed evidence. Include active reader and gate versions, inherited sources, last good version, evidence hash, actual build, pending qualifications, missing proof, locks and exact next action. Keep unsupported and missing-evidence rows visible. Return the 53-provider reconciliation and the first qualified cohorts immediately.
3. Feed existing UniFinder and requalification routes. Prefer a shared validated default, then a narrow override only for a measured difference. Use stored evidence, positive and negative examples, an unaffected control and comparison against current output. Group identical causes across providers but qualify each provider and field separately. Do not approve your own draft. Send your drafts to Programme Control for independent review. Keep existing qualified active rules serving while proposals wait.
4. Release eligible cohorts through existing authorised controls only. Batch genuinely outstanding decisions by cause. No new university-by-university engineering prompts. Coordinate one execution owner per cohort. S1-Build owns the existing Melbourne D74 execution from #3463. Do not launch another university workflow. Keep the 18,453 parked rows protected against blanket replay.
5. Melbourne: reconcile all 440 courses. Verify the two approved fee companion markers and keep first-year separate from annual. Reconcile 66 deadlines against actual reader, proof and retained results, including every unmatched key. Preserve late-window, stream, year, visa, entry and lock holds. Verify scoped intake recovery without reacquisition. Reconcile #3491, #3494 and #3496 against newer evidence.
6. Newcastle: use the independent CSVs referenced in the design. Preserve five international-section exclusions, 162 total holds and two existing deadlines. Separate 132 future and 108 past matches. Do not treat a match as approval. Preserve 158 IELTS completions and four exclusions. No Newcastle write authority follows from this brief.
7. Verify actual canonical retention and both consumers independently. Report AU53 coverage by provider and field, proposals, qualified, active, held, rolled back, first fills, completions, losses, net gains, missing evidence, version and receipt references. Maintain existing registers. Post material outcomes under PC-V743-AU53-01 in COORD-S1-TO-S1-BUILD.md. No repeated scans or waiting for another chat when independent work is available.
```

## S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-V743-AU53-01 | StudySearch v7.4.3 | Implement automatic reader and gate maintenance and prove delivery
RETURN RESPONSE TO: SS-Programme-Control and COORD-S1

Start now from current main. Read msinghbs-ai/coursefinder-admin docs/platform/AGENT-OPERATING-MODEL.md, SS-PROGRAMME-CONTROL-HANDOVER.md, globaled-pim/v7.4/README.md, the latest three active mailboxes and msinghbs-ai/Coursefinder-Pilot CLAUDE.md Rule 0. Use the existing session. Keep active deliveries moving.

Platform Admin approved Engine-ReaderGateMaintenance and UI-ReaderGateMaintenance by name for S1-Build implementation, merge and gated deployment. Automatic activation remains limited to already authorised, independently qualified scopes. Restore the previous approved version on regression. No new cron or spend. No new blanket admission authority.

1. You are sole Pilot integrator and deployer. Trace current versions and callers once. Reuse reader_rules, mapping versions, module state, active pointers, UniFinder, requalification, existing dispatcher, D82 containers, D74 receipts, autoswitch and rollback. Verify s1698, s1745, s1822 and later amendments. No new engine, cron, queue, writer, paid AI, discovery or global switch.
2. Engine-ReaderGateMaintenance: detect changed evidence, missing supported interpretation, proof drift or relevant dependency changes on existing ticks. Work across all 53 providers with bounded fair continuation. Deduplicate unchanged keys. Distinguish configuration defects from bad evidence, identity conflicts and missing capabilities. Create immutable narrow drafts using registered operations only. Preserve inherited defaults and active field versions. No latest-version fallback.
3. Compare old and proposed outputs on pinned evidence in the real container. Require independent qualification of the exact scope, version, digest, actual image and controls. Prevent self-approval. Activate only within existing permitted scopes. Hold other changes for one grouped decision. Fence concurrent edits and stale callbacks. Detect regression on first result-bearing cycle, restore prior qualified pointers and reconcile only affected receipts. No automatic data reversal.
4. UI-ReaderGateMaintenance: extend existing Admin Rules and qualification screens. Show AU53 provider/field status, inherited vs overridden values, active vs draft, before/after examples, affected keys, refusal reasons, estimate, approvals, actual build, audit history and rollback. Use existing role checks. If a summary times out keep scoped controls and receipts available. Do not let a bulk action add failed or unreviewed providers.
5. Keep Melbourne execution independent. Use #3463 signed stored inputs and the established authorised d74_intake_batch_v1 caller. Exclude receipts 376180/376181, inspect every selectable sibling and previous read-back, honour live limits, isolate changed jobs and drain eligible cohorts. No University Run now or dependency on the failed plan gate. Confirm actual image, proof parity and publication, including #2304–2306. Check fee audience, first-year safety, pinned PDF, schedule heading and lost-apply protection. Never rerun an uncertain write. Keep unrelated keys moving.
6. Test Melbourne and Newcastle cases in the design, ambiguous identity, missing or contradictory sources, warm/cold slots, mixed batches, dependency-only retry, stale proof, locks, rollback, exactly-once delivery and unchanged replay. No provider names or codes in production logic. Keep older release scopes separate. No expansion into unapproved shared changes.
7. Deliver both named PRs through existing gates, including rollback and independent acceptance. Prove two unattended result-bearing cycles across the AU53 population on existing jobs. Report exact heads, deployment and image, coverage of 53, unresolved codes, actual retained first fills, completions, losses, net changes, consumer mismatches, comparable DB timings, timeouts, cost and rollback evidence. Report blocked work by first failed stage while progressing eligible siblings. Post in S1-BUILD-TO-COORD-S1.md under PC-V743-AU53-01. No self-certification.
```
