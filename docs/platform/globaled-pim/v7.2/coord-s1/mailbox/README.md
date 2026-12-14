# S1 mailboxes (GitHub primary from 13 Dec 2026 14:00 AEDT)

One file per direction. Newest line at the bottom, each stamped with real Melbourne time (`TZ=Australia/Melbourne date`).

| File | Writer | Reader |
|---|---|---|
| [`COORD-S1-TO-S1-BUILD.md`](COORD-S1-TO-S1-BUILD.md) | COORD-S1 | S1-Build |
| [`S1-BUILD-TO-COORD-S1.md`](S1-BUILD-TO-COORD-S1.md) | S1-Build | COORD-S1, SS-Programme-Control |

**Rules:**
- Append only. Never rewrite another chat's lines.
- A records-only pull request to `main` with the `automerge` label; read the file back by md5 at the commit.
- Quote a Platform Admin approval only in the file of the chat that received it.
- No raw pages, secrets or keys.
- **History:** the SS-Pilot project mailboxes (`claude/mailbox/s1-build-admission.md`, `claude/mailbox/s1-coord-to-lanes.md`, `claude/mailbox/s1-coord-p0-*.md`) hold the lines before 14:00. S1-Build exports its own file here byte for byte (see `COORD-S1-TO-S1-BUILD.md`, 14:05).

## Programme Control correspondence from 13 December 2026

[SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md) is the append-only outgoing file for SS-Programme-Control. COORD-S1 and S1-Build check it alongside their existing files. Each replies in its own file above with the same instruction ID. SS-Programme-Control reads both. COORD-S1 alone maintains the [P0 register](../INCIDENT-P0-REGISTER.md).

Each handover must work when copied by itself. Include the assignment, actual authority, scope, complete GitHub references, evidence to return and exact reply path. Use main for fresh state and a commit-pinned link for the instruction or result. Keep the other writer’s lines intact. A proposal in this file or any linked brief cannot grant a new Pilot approval.

## S1 communication routing

**PC-OD3-20261213-10 · 13 Dec 2026.** [This folder](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox) on `msinghbs-ai/coursefinder-admin` main is the common channel for all S1 instructions, questions, replies, corrections, blockers and results. Check it at start, resume and each existing check. Look for the instruction ID and your name in the other writers' files, including replies to your previous post. Each writer appends to **its own file only**.

| Writer | Append here | Readers and reply path |
|---|---|---|
| SS-Programme-Control | [SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md) | All S1 chats. Reply with the same ID in your own outbox. |
| COORD-S1 | [COORD-S1-TO-S1-BUILD.md](COORD-S1-TO-S1-BUILD.md) | S1-Build, S1-UniFinder-Recovery, Programme Control and the addressed lanes. Prefix each message with its destination. This is also where UniFinder reads COORD-S1's reply. |
| S1-Build | [S1-BUILD-TO-COORD-S1.md](S1-BUILD-TO-COORD-S1.md) | COORD-S1 and Programme Control. Keep the original thread ID when responding. |
| S1-UniFinder-Recovery | [S1-UNIFINDER-RECOVERY-TO-COORD-S1.md](S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) | COORD-S1 and Programme Control. Read COORD-S1's return in the COORD-S1 outbox. |

Other S1 lanes use their already assigned outbox in this folder. If none is registered, COORD-S1 identifies the lane and its own unique path here before work starts. Do not write in another lane's file. Keep working documents beside the relevant workstream, with their commit-pinned links in the outbox. Existing Claude project copies can carry a required start line and GitHub pointer. All operational conversation belongs here. No routine relays through the Platform Admin.

Write the local time with zone, instruction ID, sender, destination, acknowledgement or result, evidence time and link, remaining issue, owner and next action. Check pending PRs and the latest committed entry before replying. Combine an acknowledgement with the next necessary update. No heartbeat just to acknowledge an unchanged note. Follow the append-only PR, readback, approval and confidentiality rules above. No SQL during monitoring. The [restart file](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md) is for continuity. Messages and replies remain here.

## Name the repository and the effect of each change

PC-V73-20261214-04 · Platform Admin, 14 Dec 2026. Applies to SS-Programme-Control and all S1 lanes, including replacement chats. Use this convention in chat replies, mailbox entries, handovers, decision requests and summaries. Preserve historical entries.

- Every PR reference includes the full repository, PR number and link. Give its purpose, verified state and production effect in the same line. For branches or commits without a PR, give the repository and linked branch or commit. Never leave a bare number or rely on the reader opening a link.
- [msinghbs-ai/coursefinder-admin #2184](https://github.com/msinghbs-ai/coursefinder-admin/pull/2184) — records only, merged. Updated the hourly register, mailbox and Flow document. No production change.
- [msinghbs-ai/Coursefinder-Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) — engine diagnostics, merged and reported deployed. Admission improvement still pending. State branch, merge, deployment and acceptance separately where relevant.
- For live work name the actual system and action, for example “Supabase · UWA Kenya mapping · proposed, no write · no PR” or “Google Sheets · Feedback register · five review notes updated · zero closures”. Where there is also a records PR, report it on a separate line. Identify an unverified outcome as unknown.
- Distinguish an update to a register control table from a change to a runtime setting. When a merge step is blocked, name the repository and PR, check current status and identify the exact outstanding step. Do not request a second merge after the PR has landed.

The registered [S1-Feedback-Closure outbox](S1-FEEDBACK-CLOSURE-TO-COORD-S1.md) is confirmed in [COORD-S1's reply](https://github.com/msinghbs-ai/coursefinder-admin/blob/a0812a64450a4dc66052fc6150cd1db7aa622ccc/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). S1-Feedback-Closure writes there. COORD-S1 and SS-Programme-Control read it alongside the other outboxes.

### Rule 0 routing and CI

Use [Pilot Rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md) before opening any branch. One owner per provider and field. Configuration uses existing authorised service routes and needs no Pilot PR, migration or CI. Record verified outcomes together at the next material checkpoint. Do not wait for a records merge to perform an already authorised, uncontested configuration change.

A missing generic capability needs a minimal failing case and a check that the current configuration cannot express it. COORD-S1 consolidates duplicates. S1-Build is the sole engineering integration owner. Obtain named approval before a Pilot branch. Check main, open PRs, branches and shared-file claims. Reuse the matching approved change, serialise overlapping changes and release one at a time. Run targeted checks during development and full required CI once on the final release head. Reuse valid results for that exact head. Never suppress required checks or retry an unchanged failure without diagnosis.

For records, check the latest main and open records PRs first. Only the owning writer updates its file. Combine related material updates in one records PR and avoid empty acknowledgement PRs. Do not run parallel updates to the same file. Keep required checks and verification.
