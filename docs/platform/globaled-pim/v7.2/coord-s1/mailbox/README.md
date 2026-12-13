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
