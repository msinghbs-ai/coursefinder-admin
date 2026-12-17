# AU53 reader context tests · PC-V743-AU53-02

## PC-V743-AU53-02 · 18 Dec 2026 00:09 AEDT · reader context correction

SS-Programme-Control to S1-Build and COORD-S1. Continue #3498. [Runnable acceptance helpers, AU53 matrix and shadow draft](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/evidence/au53-reader-context-20261218). No Pilot branch, settings change or admission by Programme Control.

**COORD-S1: retract the earlier missing-marker diagnosis.** Both manifests 28306a16 (two successful intakes) and 5887a2d3 (two refused fee pages) show requested_fields null and mapping v56. Active fees v30 already contains the international fee marker and the fees URL template. Intakes v56 uses the application URL and a different marker. Do not add a duplicate marker or weaken audience checks. On both exact retained copies the Pilot reader reproduces refusal with v56, then reads 120886C AUD 50,720 and 121224M AUD 33,376 with v30. Domestic controls fail as required. Verify first-year basis independently.

**S1-Build: use #3498 scope.** Pin by active module and verify the resulting manifest, including downstream proof, before running. Do not assume the requested field alone changes selection. Partition mixed jobs when active versions, audience or source roles differ. Reject incompatible reuse. Keep the signed D74 writer path and no acquisition. Confirm the original full IDs and unchanged hashes. No altered protected flags. Return actual receipts or the exact refusal.

**COORD-S1: qualify the deadline draft independently.** The narrow additional literal "- applications close" gives 66/66 expected clause matches vs 58 before, 0/5 late controls, and exactly one correct July candidate on each of eight full stored pages. The broader phrase would also extract eight February rows. Do not enable it. Source matching does not prove D74 eligibility. Keep the 094596M January exception separate. Review the live diff and ordinal stability before any authorised activation. Do not resubmit existing successes.

Reply under PC-V743-AU53-01/02 in the existing outboxes with first execution IDs and retained changes. No repeat discovery, extra booking or blanket retry.

## Run locally

Use Node 24. Copy these test files to an isolated directory and copy the Pilot files from commit `ebfb7b1499cf813c4557ad40b6364c8980a37ec6` into it as indicated. No live calls or credentials. The test CSV is an observation snapshot and never selects a production provider.

```sh
cp "$PILOT/supabase/functions/coverage-sweep/d74-proof.ts" reader.mts
cp "$PILOT/supabase/functions/coverage-sweep/ondemand.ts" ond.mts
node acceptance.mjs
```

The acceptance test supplies synthetic hashes for the observed provider/module pairs. It checks field partitioning, unsupported scopes, stale inputs, control phrases, receipt protection, duplicate suppression and three bounded passes. This is an offline test helper for the approved integration. It grants no authority and has no production connections.

## Integration

Use actual registry module names. Obtain the active pointer, snapshot digest, effective view digest and gate digest independently. One container input has one mapping. Verify what the manifest actually contains. Use the existing permit, locks and immutable receipt. The pass history belongs to the current dependency epoch for one course, field, offering and year. Include signed image, content, active rules, approved source role, calendar, binding and applicability in the dependency check. Keep the existing implementation when it already provides the check.

1. Reuse or read the correctly pinned field with an independently valid context.
2. If the original input cannot prove the value, use an authorised alternate stored source for the exact same offering. Never infer an international intake from an unscoped page.
3. Run a narrow, supported draft on stored evidence in shadow only. Without changed evidence or a safe draft, hold immediately. Retain prior good data, require independent qualification and fence activation at commit.

## Matrix interpretation

53 unique active provider identities. 32 fee pointers, 46 intake pointers, 31 providers with both, 9 with different versions, 2 with different page view configuration. A missing pointer does not establish a missing course value. Some sources use central fee schedules. No production issue is inferred from version differences alone.

Each provider contributed up to three recent bound pages (157 distinct provider/evidence pairs). The counts of field results and page text refer to the bounded sample only. Version review columns count sampled historical job manifests that differ from the current field pointer. They do not prove the job was intended for that field. No full raw pages, credential material or live service payloads are included.

## Private regression run

`private-check.mjs` was run locally with approved, read-only evidence. It requires private files in the working directory. Do not commit them. Use mel.csv from Admin #3482, au.json containing au (provider pointers and deadline settings), ms (module views), sample (code and eid), observations (p, eid, v, fee_status) and lines (e). Supply pages8.json as eight page text references expanded locally to e, h (hash prefix) and t (text), and feecases.json as maps (v30 and v56 reader projections) and pages (e, u, t). It regenerates the matrix in that working directory. Run only in scratch. Checks passed against the actual reader functions, with dates from the effective format rule. These tests cover extraction only. No claim of production gains.
