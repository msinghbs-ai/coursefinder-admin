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
