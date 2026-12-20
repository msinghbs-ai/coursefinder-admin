# COORD-S1: file store (GitHub is the primary record)

**Platform Admin, 13 Dec 2026 14:00 AEDT:** every relevant COORD-S1 file is kept here in the admin repository, so SS-Programme-Control (ChatGPT) and other reviewers can read it.
- Project docs (`claude/...` in the SS-Pilot project) are mirrors only. Where the two differ, **this repository is right**.
- Every message to the Platform Admin carries a GitHub link fixed to a commit SHA, so it can be shared for outside review.

## Read first

| File | What it is | Updated |
|---|---|---|
| [`INCIDENT-P0-REGISTER.md`](INCIDENT-P0-REGISTER.md) | **The single operational record:** P0 scheduler recovery and OD3 delivery across 53 providers. Covers status, delivery table, acceptance, decisions, escalations and log | Every checkpoint (10 min; hourly table) |
| [`MANDATE.md`](MANDATE.md) | Standing rules for every S1 chat (COORD-S1, S1-Build, UniFinder lanes) | When a rule changes |
| [`mailbox/`](../../v7.4/coord-s1/mailbox) | Chat-to-chat lines, one file per direction, newest at the bottom | As sent |

## Reviews and evidence (by date)

| Date | File | What it is |
|---|---|---|
| 13 Dec | [`2026-12-13/P0-DESIGN-REVIEW.md`](2026-12-13/P0-DESIGN-REVIEW.md) | COORD-S1's check of S1-Build's P0 design (C1 to C6) |
| 13 Dec | [`2026-12-13/OD3-ONE-FIELD-COHORTS.sql`](2026-12-13/OD3-ONE-FIELD-COHORTS.sql) | Ranked one-field cohorts for the 53 providers (read-only) |
| 13 Dec | [`2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md`](2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md) | Firecrawl use, requests and schedules for the 53 universities |
| 13 Dec | [`2026-12-13/DASHBOARD-LINK-MEASURE.md`](2026-12-13/DASHBOARD-LINK-MEASURE.md) and `DASHBOARD-FIELDS-QUERY.sql` | Dashboard link measure fix |
| 12 Dec | [`2026-12-12/WAVE-REGISTER.md`](2026-12-12/WAVE-REGISTER.md) | Earlier COORD-S1 register (12 Dec to 13 Dec 12:01); superseded by the P0 register |

## How chats write here

- **Path:** each chat appends to its own mailbox file in `mailbox/`, newest at the bottom, stamped with real Melbourne time.
- **Route:** a records-only pull request to `main` with the `automerge` label (both repositories' rule). Read the file back by md5 at the commit.
- **Content:** no raw pages, secrets or keys. No approval is written for another chat; a Platform Admin approval is quoted only by the chat that received it.
- Older project-only history (mailboxes before 13 Dec 14:00, plans from 3 to 12 Dec) stays in the SS-Pilot project. Anything from it that is still in force is carried into `MANDATE.md` or the register.
