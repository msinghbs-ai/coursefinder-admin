# StudySearch Programme Control handover

Open [the latest copy on main](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md) whenever a chat fills up. For a replacement ChatGPT chat, paste the first block. For a replacement Claude chat, use its [role-specific block](#claude-restarts). No transcript or upload is needed.

## Resume Programme Control

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: SS-Programme-Control
REQUIRED AGENT: ChatGPT
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume StudySearch Programme Control after a chat change.
RETURN RESPONSE TO: Platform Admin

Read these on GitHub main in order, using the GitHub connector.
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md

Follow the restart steps and Master Plan §3b. Read and reply through the correct files in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox. Check current PRs, evidence and existing schedules before continuing the next authorised action. Use telemetry and logs only, no SQL. Preserve owners, holds and approvals. Update the same handover on material changes. Report what changed, what is blocked and who acts next. Use Australian English.
```

## Current checkpoint

<!-- PC-CHECKPOINT:START -->
**Last material update** · 14 Dec 2026, 07:55 AEDT · PC-OD3-20261213-11 · [Overnight report](https://github.com/msinghbs-ai/coursefinder-admin/blob/2e70c0de5df71b320e23d468150828fce40cba3a/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-SUMMARY.md) · [53-provider CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/2e70c0de5df71b320e23d468150828fce40cba3a/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-BY-PROVIDER.csv)

**Morning return published.** All 53 provider IDs and 15 measures reconciled at both endpoints. Only Canberra changed (+5 tuition, +5 complete, −5 one short, +3 all seven). No provider field declined. Gross turnover remains unknown. [COORD-S1 follow-up](https://github.com/msinghbs-ai/coursefinder-admin/blob/6349200666d93c30fdfb0d10ba47e6d5e5ac39c9/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) reports unchanged totals through 07:41:39 and accepts PC-AER-20261214-01. CSU has 17 countries without active rows, each with a replacement awaiting review. This supersedes the earlier acknowledgement and CSU status below. S1-Build to reproduce the suspected persistence fault, Platform Admin to assess the 60 waiting rows individually, COORD-S1 to trace CQU next. No authority change.

**Earlier evidence** · 14 Dec 2026, 07:31 AEDT · [PC-AER-20261214-01 and 07:20–07:21 matrix check](https://github.com/msinghbs-ai/coursefinder-admin/blob/2faaafa8135bf9e87d7a419e0a148c7e1ede78f5/docs/platform/nz-enrichment-brief/2026-12-14-au-entry-coverage.md) · [COORD-S1 07:01 close](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [53-provider closing export](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-CLOSE.csv) · [S1-Build 07:15 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/blob/dc8be7555e65d534452c32e75552031645fc7657/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [previous PC direction](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md). Recheck newer returns and open PRs.

**07:31 record.** Added PC-AER-20261214-01 to the existing F1–F3 review for Nursing, Diplomas and Accounting across AU International 2027, by education country, qualification and course. The undated screen reports 87 country entries lost at 15 universities, including CSU 17. Specific lost keys and current recovery are unknown. The signed-in first pages across all destinations showed three CSU Nepal undergraduate rows waiting in Layer 4 and a CQU Nepal Diploma withdrawn alongside two active undergraduate routes. These do not identify the lost keys. The 53-provider [gap report](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a6323c381525066269d5eb8f8afe45eed288a41/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-COVERAGE-PC.csv) reconciles the 07:01:47 export. The [57 offline checks](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a6323c381525066269d5eb8f8afe45eed288a41/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-ROUTE-CASES-PC.json) passed against proposed definitions only. No live restoration, owner acknowledgement or dashboard approval evidenced.

**Next action.** COORD-S1 to finish the CQU trace and verify the CSU cases using retained histories, extend the existing test set across national and global qualifications, confirm UniFinder ownership and route any reproduced shared issue to S1-Build. Entry by qualification is proposed for Coverage. Written named approval in S1-Build is outstanding. S1-Build owns the fixed-cohort stable-pagination/export-parity reproduction under the existing -08 named route, the 07:11-wave attribution and cause split for no-row-offered, the new `lessons-hold` timeout, Coverage/Queues HTTP 500s and authenticated Website/Zoho readback for the Canberra five. No branch is approved by this checkpoint. COORD-S1 owns confirmation of the apparent UNSW fee-reader/rule state, a confirmed UniFinder owner for SAE 105478M and the still-unclaimed academic-entry and configuration work. Recovery remains silent since 22:39 with no timer; silence is not an engine outage. The overnight-specific lane is closed; continue ordinary mailbox, evidence and handover checks without repeating the provider scan.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → 07:01:47, identical 53-provider scope: links 9,094 (0), tuition 6,230 (+5), dated starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5). Universities complete 4,839 → 4,844; eight colleges stayed 29. Only Canberra changed; no provider decreased. |
| Seven fields | Normalised provider rows: complete 2,721 → 2,724 (+3), one short 2,591 → 2,590 (−1). Presence changed only at Canberra: fees +5; description, link, starts, academic entry, English and scholarship were unchanged. Keep seven-field fees separate from priority tuition. |
| Academic entry | Of 12,065 courses, 5,538 have active course entry (flat), 6,527 lack it and 5,143 of those have a provider signal. Entry alone is missing for 809 courses (808 university and one college), 646 with a signal and 163 without. A signal does not prove applicability. Keep the screenshot, course-only export and 9 Dec five-provider F1 set distinct. Re-test same-country losses, common Graduate Diploma rules, held 085622M and 0101340 identities, and the ACAP Accounting binding. Preserve all Layer 4 decisions. |
| Closed hours | 21:00–07:00 contained 4,757 checks and seven admissions: two link corrections/rebinds before the opening comparison and five Canberra fees during 02:00–03:00. The last four closed hours had 538, 853, 424 and 842 checks with zero admissions. Checks, corrections, holds and admissions remain separate units. |
| Flow and exposure | At 07:12: queued proofs with no course 2,162 (+766); no-row-offered intakes 1,874 (+763), oldest three days; proof-not-ready-after-retries 220; one Curtin `SUPERSEDE_ROLLED_BACK`. Another wave updated page-one rows at 07:11 but list attribution is unsafe. Exact eligible stock, oldest eligible course-field age and proof-to-commit remain unknown; matched proof-to-commit n=0 for the closed hour. |
| Configuration / no eligible input | Intake target-year unproved 654, international view unproved 421, binding missing 441, quote not on page 115 and period not in quote 53 are UniFinder configuration or eligibility-evidence classes. Bulk equivalence rose to English 5,804 and fees 1,692 from skipped-log counts; bulk receipts remain 13 Dec 20:45. Newcastle 71, Murdoch 26 and UniSQ 22 academic-entry priorities remain unclaimed and country applicability is unknown. |
| Reader and UniFinder state | The separate reader branch is unchanged at [Batch 17 `bbdc57d`](https://github.com/msinghbs-ai/coursefinder-admin/tree/bbdc57dce684f45f8dcf3ba206c176f67c64fd24/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-17). SAE 105478M remains held: no active fee-module qualification and stale rule/build evidence. The close shows UNSW `fees_reader=Yes` and `fee_rule=true`, with zero 2027 fees; whether qualified v23 was activated is not proved. Recovery last posted 22:39 and holds no timer. |
| Fee and intake controls | The 42 READY fees are 2026 and outside the 2027 selector. Thirty-two native fee conflicts and eight one-short courses remain held; no Layer 4 bypass. Curtin 095949E `ar:7466` remains rolled back with no retained loss; effective mapping, full receipt identity and caught exception remain unresolved. Preserve Deakin v18/v19 and VU/Federation holds. |
| Receipts and release | Canberra run 439 and receipts 234383–234387 match exact job/course/batch/evidence and retained +5. Database projection validation is reported; authenticated Website/Zoho reads remain absent. Proof-to-queue p50/p95 182.2/191.5 s (n=5); proof-to-commit unknown. [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains merged/live at `d9a35920ff`. F-OPS.07 remains **PENDING**: one productive unattended cycle, no frozen comparable eligible manifest, restart retrieval incomplete, prior failures not fully retested and consumer parity unknown. |
| Telemetry and service | Coverage and Queues & yield timed out for the tenth S1-Build check; Coverage had two HTTP 500s and Queues one. `lessons-hold` newly degraded after a 06:41 timeout (four failed, 20 unmeasured in 24 h). Maintenance remained DRAINING with three cron jobs/queries, zero catalogue locks and no worker lease. `validator-batch` had 96 failures/24 h. Work-queue age, retries and stalled claims outside diagnostics remain unknown. |
| Diagnostics defect | Live s1947 code still orders list pages by non-unique `at` and recalculates `now()` on every offset page. The 07:11 equal-timestamp wave reproduces the risky condition, not the defect. The frozen-cohort stable-cursor and export-parity test has not run; no branch or PR exists. Owner: S1-Build under -08. |
| Firecrawl | At 07:04 the screen showed Other 2,842/200, seven refusals and 263 units in 15 minutes. The screen does not split automatic from on-demand use. Verified midnight–05:00 automatic use was 17/200; current automatic use and attribution are unknown. No breach, pause or limit change is inferred. |
| Cadence | COORD-S1 actually ran 07:01 and closed the overnight export; the standing hourly chain indicates 08:01 next, but the close entry did not separately redeclare it. S1-Build actually ran 07:10 and declares 08:10 next. It has run each hourly :10 slot from 22:10 through 07:10. Requested :30/:50 remains impossible under the one-hour scheduler minimum. |
| Measurement | Programme Control compared the same 53 provider IDs and normalised the page export to the opening column set without changing counts. The 07:12 diagnostics list remains a moving, non-stable population; list totals and samples are lane-reported until stable paging/export is tested. Coverage close is independently comparable; receipt attribution beyond the five Canberra values is unverified. |

**Control boundary.** The close export and 07:15 engineering report are reported evidence; Programme Control independently checked the exported provider counts and visible entry matrix states. Coverage refresh remained incomplete. Course-level country applicability, losses and consumer outcomes are unknown. Preserve maintenance state, paused university-evidence-steps, ownership, budgets, evidence, decisions and approvals. No SQL, database query, RPC, provider probe, source re-read, capture, replay, production, Pilot or settings change, extra timer or inferred approval.
<!-- PC-CHECKPOINT:END -->

## Restart steps

1. **Verify fresh state.** Start with the [operating model](AGENT-OPERATING-MODEL.md), [current state](../CURRENT-STATE.md), [Quick Start](nz-enrichment-brief/INDEX.md), [Master Plan §3b](CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026), [mandate](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md) and [P0 register](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md). Check the [Admin](https://github.com/msinghbs-ai/coursefinder-admin/pulls) and [Pilot](https://github.com/msinghbs-ai/Coursefinder-Pilot/pulls) heads, open PRs, relevant merged releases and active work. Verify any concurrent owner before taking an action.
2. **Catch up once.** Read the [mailbox rules](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md), [Programme Control instructions](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md), [COORD-S1 replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) [S1-Build replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) and [UniFinder replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md). Follow the same instruction ID across all replies. Use only your own outbox. Compare new evidence with the checkpoint. Current authoritative records take precedence over this summary. Label unmerged evidence provisional. Do not treat suggested prompts as approvals.
3. **Check existing schedules.** Verify the matching task, latest run, next run and source timestamp in the relevant system or owner reply. Preserve the original scheduled conversation if it remains active. A replacement chat does not inherit an automation merely by reading this file. Never start a duplicate or change another chat's account settings.
4. **Measure from existing evidence.** Follow [the scheduled monitoring procedure](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/ADMISSION-CHECK.md#scheduled-mailbox-checks) and [F-OPS.07](STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence). Use [Coverage](https://coursefinder-pilot.techm.workers.dev/#coverage), course history, queue events and authorised logs. No SQL, direct database calls, re-proving or new captures for monitoring. Record missing, stale, inaccessible or unmatched signals as unknown. Label owner-reported and independently verified results separately.
5. **Continue the next authorised action.** Report the first failed stage, evidence, owner and smallest useful next step. S1-Build is sole Pilot integration and release owner under [rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md). UniFinder owns provider configuration. COORD-S1 owns its register and mandate. Programme Control handles cross-checks, its own records and correspondence. Preserve approvals, manual locks, settings, release controls, maintenance holds, cost limits and consumer contracts. No outbound stakeholder messages or acceptance decisions from this prompt.

## Maintaining this file

**Single writer — SS-Programme-Control.** Review this checkpoint on each scheduled pass, on resume and before a material handover. Update the marked block in place on a verified change to status, decision, schedule, release, measurements, ownership, blocker or next action. Include the source time in Sydney time, scope and a commit-pinned link to evidence. Keep the most recent comparable baseline, unresolved decisions and a concrete next step. Store unknowns explicitly. Avoid raw logs, payloads, credentials and personal data.

Read main again before writing, check for an open update and preserve concurrent changes. Keep the markers and reusable prompts intact unless the user changes the procedure. Use one records-only Admin PR with automerge for the checkpoint and any necessary outbox message. Verify merged content and MD5. Do not post a mailbox entry solely because this file changed. No fresh PR for unchanged status, a new timestamp or this document's own commit. Git history preserves previous states. The [original decision](nz-enrichment-brief/2026-12-13-programme-control-continuity.md) is a historical reference.

## Claude restarts

Use the matching block only if that conversation needs replacing.

### COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume COORD-S1 in StudySearch. Preserve the existing lane.
RETURN RESPONSE TO: SS-Programme-Control

Read current GitHub main, starting with:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md

Follow the restart steps and Master Plan §3b. Read all four outboxes in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox and check the P0 register, current PRs and existing schedule. Do not create duplicate work, timers or approvals. Reconcile comparable coverage and closed-hour activity, route findings and keep the mandate and P0 register current. Verify schedule enablement separately from an actual run. Use only dashboards, telemetry and redacted logs for monitoring. No SQL even on exceptions. A chat restart grants no new authority. Continue the next authorised coordination action and return new evidence under its existing ID in your own outbox:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
```

### S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume S1-Build in StudySearch. Preserve the existing lane.
RETURN RESPONSE TO: SS-Programme-Control

Read current GitHub main, starting with:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md

Follow the restart steps and Master Plan §3b. Read all four outboxes in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox and check the P0 register, current PRs and existing schedule. Do not create duplicate work, timers or approvals. Read msinghbs-ai/Coursefinder-Pilot/CLAUDE.md rule 0. Verify the exact branch, build, named authority, remaining traces and regression evidence. No branch from this prompt. Use only dashboards, telemetry and redacted logs for monitoring. No SQL even on exceptions. A chat restart grants no new authority. Continue the next authorised engineering action and return new evidence under its existing ID in your own outbox:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
```

### S1-UniFinder-Recovery

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-UniFinder-Recovery
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume the current UniFinder assignment after a chat change.
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Read GitHub main in order:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox

Follow Master Plan §3b. Check the P0 register, your last claim, latest COORD-S1 replies, open work and current permissions. Check what has already been prepared before continuing. Stay within confirmed UniFinder scope. Never initiate an engineering change, approval, rebind or duplicate job from this handover. No SQL for monitoring. Report using the existing ID only in https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md
```
