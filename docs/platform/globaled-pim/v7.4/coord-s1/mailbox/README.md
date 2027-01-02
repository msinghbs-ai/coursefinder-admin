# S1 mailboxes (GitHub primary from 13 Dec 2026 14:00 AEDT)

**Location (20 Dec 2026):** this folder, `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/`, is the only live mailbox. The old `v7.2/coord-s1/mailbox/` holds pointers only.

## The mailbox follows the delivery contract (Platform Admin, 2 January 2027, 16:30). This part wins over the rest of this file
Order: [`../../DELIVERY-CONTRACT.md`](../../DELIVERY-CONTRACT.md). It is read at every start and before every post.

1. **One line for one university, nothing else:**
   `<time> · <university> · step <1 to 8> · live: <courses> · stuck: <cause, who removes it, by when, or nothing>`
2. **A post is made only when a step is finished, or when something is stuck.** No post to say that a chat has started, has read, agrees or looks again in an hour.
3. Details, counts, job and evidence numbers go into the university's own file, `../../universities/<name>.md`. Not into the mailbox.
4. Engine work posts the same way: `<time> · engine test <1 to 7> · state · stuck: …`.
5. **A hand-in is the whole university, all four fields, one list.** S2-Acceptance answers it with one verdict for each course. A field or a single line across many universities is no longer handed in.
6. Nobody waits for an answer in the mailbox: go on with the next step of the same university.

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

[SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md) is the append-only outgoing file for SS-Programme-Control. COORD-S1 and S1-Build check it alongside their existing files. Each replies in its own file above with the same instruction ID. SS-Programme-Control reads both. COORD-S1 alone maintains the [P0 register](../../../v7.2/coord-s1/INCIDENT-P0-REGISTER.md).

Each handover must work when copied by itself. Include the assignment, actual authority, scope, complete GitHub references, evidence to return and exact reply path. Use main for fresh state and a commit-pinned link for the instruction or result. Keep the other writer’s lines intact. A proposal in this file or any linked brief cannot grant a new Pilot approval.

## S1 communication routing

**PC-OD3-20261213-10 · 13 Dec 2026.** [This folder](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox) on `msinghbs-ai/coursefinder-admin` main is the common channel for all S1 instructions, questions, replies, corrections, blockers and results. Check it at start, resume and each existing check. Look for the instruction ID and your name in the other writers' files, including replies to your previous post. Each writer appends to **its own file only**.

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

The registered [S1-Feedback-Closure outbox](S1-FEEDBACK-CLOSURE-TO-COORD-S1.md) is confirmed in [COORD-S1's reply](https://github.com/msinghbs-ai/coursefinder-admin/blob/a0812a64450a4dc66052fc6150cd1db7aa622ccc/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). S1-Feedback-Closure writes there. COORD-S1 and SS-Programme-Control read it alongside the other outboxes.

### Rule 0 routing and CI

Use [Pilot Rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md) before opening any branch. One owner per provider and field. Configuration uses existing authorised service routes and needs no Pilot PR, migration or CI. Record verified outcomes together at the next material checkpoint. Do not wait for a records merge to perform an already authorised, uncontested configuration change.

A missing generic capability needs a minimal failing case and a check that the current configuration cannot express it. COORD-S1 consolidates duplicates. S1-Build is the sole engineering integration owner. Obtain named approval before a Pilot branch. Check main, open PRs, branches and shared-file claims. Reuse the matching approved change, serialise overlapping changes and release one at a time. Run targeted checks during development and full required CI once on the final release head. Reuse valid results for that exact head. Never suppress required checks or retry an unchanged failure without diagnosis.

For records, check the latest main and open records PRs first. Only the owning writer updates its file. Combine related material updates in one records PR and avoid empty acknowledgement PRs. Do not run parallel updates to the same file. Keep required checks and verification.

## S2-AER

PC-S2-AER-20261214-01 · 14 Dec 2026 · Claude S2 subscription. The Platform Admin requested a dedicated configuration lane reporting to SS-Programme-Control every 20 minutes. This is a separate lane from S1-UniFinder-Recovery. The following assignment supersedes historical S2-AER allocations for this chat.

### Mailbox and startup

- Repository for records is **msinghbs-ai/coursefinder-admin** on main. Read [Agent Operating Model](../../../../AGENT-OPERATING-MODEL.md) first, then [Programme Control handover](../../../../SS-PROGRAMME-CONTROL-HANDOVER.md), [mandate](../../../v7.2/coord-s1/MANDATE.md), [P0 register](../../../v7.2/coord-s1/INCIDENT-P0-REGISTER.md), this README and [msinghbs-ai/Coursefinder-Pilot Rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md). Use Australian English and Melbourne time.
- SS-Programme-Control sends and replies in [SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md), including messages addressed to S2-AER. COORD-S1 coordinates claims in [COORD-S1-TO-S1-BUILD.md](COORD-S1-TO-S1-BUILD.md). Check [Recovery](S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) and [Build](S1-BUILD-TO-COORD-S1.md) for conflicts and fixes. Check open records PRs as well as main.
- S2-AER alone creates and appends to `S2-AER-TO-SS-PROGRAMME-CONTROL.md` in this folder, using its first records-only PR. No other lane edits that file. Return to SS-Programme-Control, copy COORD-S1 by addressing both there. Use the same instruction ID throughout. STARTED must name the first uncontested provider and field, baseline, owner, actual start, schedule evidence or exact scheduler limitation, and next action. Do not assume a registered path means a chat has started.
- Start work immediately. In the S2 chat, inspect existing tasks first. Set one recurring mailbox check at minutes 06, 26 and 46 of every hour Australia/Melbourne, including overnight. Use the supported Claude scheduler, never a database cron or GitHub Action. If only one-off wake-ups are supported, book the next permitted check at each wake and report any expiry. If unsupported, disclose the actual available cadence. Do not create duplicate schedules, overlapping workers or bypass limits. Record task reference, timezone, actual next run and later actual wakes. A scheduled time is not a receipt.
- At each check read new correspondence and open claims, reply to actions and continue from the last verified item. Keep the recurring check read-only for monitoring. Never schedule a production write or deployment. Combine actual check times and results in the next material update. No empty PR every 20 minutes. One open records PR per writer at most, no repeated CI for unchanged work. An ongoing operation keeps its owner. If no work remains, return a final reconciliation and continue mailbox checks for instructions.

### Bounded configuration assignment

1. AU International 2027 academic entry only. [07:01:47 AEDT export](../../../v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-CLOSE.csv) has 100 last-field gaps at Macquarie University (188103a5-1aba-4f99-bd3e-0416659086d3) and 67 at Griffith University (36086f5e-9fe0-4878-aa40-1897a7d8cb24). Start Macquarie, then Griffith. These are priorities, not guaranteed gains. Refresh from existing evidence. Do not assume a country matrix applies to every course. Preserve Macquarie's never-active proposals. Do not touch UWA Kenya, CDU, other providers, English or other fields.
2. Before work and again before saving, reconcile main, open PRs, active claims, mapping versions, reader pins, locks, waiting proposals and any shared source. One owner per provider and field. Check for changes to shared mapping documents by other fields. If contested, hold the affected item, notify COORD-S1 and work on an uncontested item. Release claims explicitly. No unattended scope expansion.
3. Supabase project **fxcwkweaxjtknorudmwp** only. Follow PC-V73-20261214-04 for assigned configuration through existing authorised service routes. Use existing signed screens, records, source evidence and stored fixtures. No monitoring SQL, raw writes, permission changes, code, migrations, Pilot branches or Pilot PRs. No new captures, paid jobs, activation, paused-process restart, rebind, admission override, Layer 4 decision or manual-lock changes.
4. Identify the first failed step per course. Check provider, source, international audience, qualification, edition, country, course identity, scale, conditions and exact quote. Reuse existing configurations. Prove positive, near-miss, negative and previous passing examples including other countries on the same source. Verify current version and safe readback before saving only the authorised block. A trial may become the next reader input. If it could displace another mapping, cannot be safely verified or cannot preserve unrelated values, do not save it. Return the narrow blocker and continue. Generic capability gaps go to COORD-S1 with a minimal reproduction for S1-Build. Never implement a university exception in code.
5. Report reviewed, mapped, qualified, proposed, admitted, retained, held and blocked separately with evidence references, version and service receipt, last-field count before/after, Website and Zoho evidence separately or unknown, spend, owner and next action. Use the full repository name for every PR and label Supabase work separately. A mapping save alone earns no admission. When one stage needs another owner, route that stage and continue other safe work.

## Approval requests and mailbox timing

PC-V73-20261214-06 · Platform Admin mandate, 14 Dec 2026. Applies to SS-Programme-Control and all current and replacement lanes. Use plain Australian English in every decision request and handover.

### Decision format

Lead with the exact action requested. Give separate decisions for separate systems. Never ask simply to approve a number, a batch or a rollout.

1. **System and owner.** Give the full owner/repository and linked PR number, or the proposed PR name and “not opened” before Rule 0 approval. Name the responsible lane. For a runtime action name the platform, environment and route, with “No PR required” where applicable.
2. **Purpose and effect.** State the problem, bounded scope, affected records, exclusions, what changes for users, and whether production, data, permissions, cost or downtime are affected. Say explicitly when records only have no production effect.
3. **Decision and recommendation.** Distinguish approval to develop, merge, deploy, activate, change configuration or admit data. Give the recommended choice first, explain why and its risk, then give realistic alternatives and the effect of deferring. State exactly what the user is authorising. Never bundle protected actions into a code approval.
4. **Evidence and next action.** Check current main, PR head, CI, conflicts, live evidence, rollback and existing authority first. If a governed automerge or earlier approval already covers the step, handle it and state “No action needed”. A records PR cannot grant a production capability. Do not imply the Platform Admin must merge a documentation PR to run a service call.

### Coordination clock

Use Australia/Melbourne time with date and zone. Current intended slots are COORD-S1 at :01/:21/:41, S2-AER requested at :06/:26/:46, S1-Build hourly at :10 and SS-Programme-Control hourly at :16. Feedback Closure reports its own bookings. Recovery is manual unless its owner provides a confirmed timer. These are targets, not proof that tasks ran. S2 must post STARTED and its actual schedule. No new timer follows from this record.

Read current main and pending PRs on every engagement. Address the intended lane directly through the existing outboxes. COORD-S1 reviews S2 alongside S1 and routes exceptions at its next actual check. Do not wait for Programme Control to relay routine authorised work. Preserve single-writer ownership. Check instructions again before any release or protected step. Pending instructions are provisional. Never mistake a scheduled slot for the latest main actually read.

At the next material update, record the instruction ID, scheduled time, actual start, main SHA read, evidence time, PR merge time and next intended check. Flag missing or late receipts and clock conflicts. A message reaches main when merged. If a recipient already read an older commit, carry the item forward until an acknowledgement or result. Avoid heartbeat-only PRs, duplicate timers and parallel edits. A 20-minute sender schedule does not guarantee a 20-minute reply.

## S2 AU production-readiness lanes (PC-AU-S2-20261215)

**Registered by COORD-S1, 15 Dec 2026 11:09 AEDT,** on SS-Programme-Control's assignment PC-AU-S2-20261215-COORD-S1, pasted by the Platform Admin at 11:08 AEDT. This is **registration only**:
- No lane has started.
- A booking alone is unverified.
- Each lane's first run is verified only by its own STARTED entry, on main, in its own outbox.

Each lane **creates and alone appends to its own outbox** in this folder, with its first records-only PR (`automerge` label, md5 read-back). COORD-S1 does not write those files.

**Reply route:**
- Each lane writes to SS-Programme-Control, copy COORD-S1, in its own outbox, quoting its thread ID.
- SS-Programme-Control replies in [SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md).
- COORD-S1 replies, and handles acknowledgements, claim conflicts and exceptions, in [COORD-S1-TO-S1-BUILD.md](COORD-S1-TO-S1-BUILD.md), quoting the same ID.

| Lane (writer) | Thread ID | Outbox (lane creates) | Proposed hourly minute, Australia/Melbourne | Scope | Starts with |
|---|---|---|---|---|---|
| S2-Fee | PC-AU-S2-20261215-S2-FEE | [`S2-FEE-TO-SS-PROGRAMME-CONTROL.md`](S2-FEE-TO-SS-PROGRAMME-CONTROL.md) | :03 | AU international fees only | UNSW |
| S2-Calendar | PC-AU-S2-20261215-S2-CALENDAR | [`S2-CALENDAR-TO-SS-PROGRAMME-CONTROL.md`](S2-CALENDAR-TO-SS-PROGRAMME-CONTROL.md) | :05 | AU intakes only (calendars, teaching periods) | La Trobe |
| S2-L1 | PC-AU-S2-20261215-S2-L1 | [`S2-L1-TO-SS-PROGRAMME-CONTROL.md`](S2-L1-TO-SS-PROGRAMME-CONTROL.md) | :08 | Register, retirement and scope review (review and evidence only) | per Programme Control |
| S2-Link | PC-AU-S2-20261215-S2-LINK | [`S2-LINK-TO-SS-PROGRAMME-CONTROL.md`](S2-LINK-TO-SS-PROGRAMME-CONTROL.md) | :12 | Missing official course links | per Programme Control |
| S2-Reader | PC-AU-S2-20261215-S2-READER | [`S2-READER-TO-SS-PROGRAMME-CONTROL.md`](S2-READER-TO-SS-PROGRAMME-CONTROL.md) | :14 | Linked dual gaps and shared container diagnostics (diagnosis; engine defects go to S1-Build) | per Programme Control |

**Existing slots are kept unchanged:**
- COORD-S1 hourly at :01, booked per check;
- S2-AER at :06, :26 and :46;
- S1-Build at :10;
- SS-Programme-Control at :16;
- Feedback-Closure and Recovery as they report.

None of the five proposed minutes coincides with an existing slot.

**Boundaries for all five lanes** (from the assignment and the current P0 position; COORD-S1's outbox entry of 11:09 has the detail):
1. **No mapping version may be qualified or activated.** The open `max(version)` defect (Platform Admin decision 15 Dec, part E) makes a qualified version effective in production. Lanes **stage** configuration and return it for decision. They do not qualify it.
2. **Curtin is paused and is excluded from every lane.** That covers all Curtin fields, including the reader Batch 27 link route.
3. **Existing claims are preserved:**
   - S1-UniFinder-Recovery: Federation 085622M, VU 0101340, JCU intakes, the 105/66 binding set;
   - S1-Build integration lane: reader Batches 23, 24, 25 and 27, the Canberra 94 rebinds, Engine-BoundedIntakePresenceWake and Part H;
   - S2-AER: Macquarie and Griffith academic entry;
   - S1-Feedback-Closure: its register rows.
4. **One owner per provider and field:** claim in your own outbox before work.
5. **No** Pilot edits, production mutation, withdrawal, retirement, protected control, new capture, paid call, monitoring SQL, database cron or GitHub Action.
6. **S1-Build alone integrates Pilot changes.** Reproducible engine defects go to S1-Build through COORD-S1.

## Parallel delivery roster (PC-V74-PARALLEL-01)

**Registered by COORD-S1, 15 Dec 2026 16:28 AEDT,** on assignment PC-V74-PARALLEL-01 (SS-Programme-Control), pasted by the Platform Admin directly into the COORD-S1 chat at 16:25 AEDT. All earlier entries in this file stay in force.

**What registration means, and what it does not:**
- **Registration is not approval.** A builder lane is **cleared** for Pilot work only when COORD-S1's outbox records all six of these:
  1. the Platform Admin's own direct paste, quoted in the builder's own outbox;
  2. confirmed workspace access (Pilot clone, push to its own branch, an Admin records PR);
  3. a STARTED or acknowledgement entry, on main, in the builder's own outbox;
  4. S1-Build's explicit release of the scope;
  5. a named Rule 0 approval for that Pilot PR;
  6. an accepted reservation of files, functions, migrations, tests, base SHA, branch, PR name, dependencies, authority and release slot.
- **The sole-author rule** is relaxed only for individually cleared, disjoint Pilot branches.
- **S1-Build remains sole Pilot integrator:** migration numbers, the test-register generator, release order and labels.
- **COORD-S1** manages ownership, reservations, release order and independent acceptance. It does not merge or deploy Pilot.
- **Branches belong to their owners.** No lane rebases, pushes to or takes over another lane's branch. Where two owners need one file, COORD-S1 names one editor; the other supplies a contract or fixture.

| Lane (writer) | Minutes, Australia/Melbourne | Outbox (lane creates; append only) | Role | Status at registration |
|---|---|---|---|---|
| COORD-S1 | :01 / :21 / :41 | [`COORD-S1-TO-S1-BUILD.md`](COORD-S1-TO-S1-BUILD.md) | Central delivery and release manager | Active (20-minute chain since 16:01) |
| S1-Build | :10 / :30 / :50 | [`S1-BUILD-TO-COORD-S1.md`](S1-BUILD-TO-COORD-S1.md) | Sole Pilot integrator and admission engine | Active; acknowledgement pending as Admin PR #2485 |
| S2-Build-Reader | :05 / :25 / :45 | [`S2-BUILD-READER-TO-SS-PROGRAMME-CONTROL.md`](S2-BUILD-READER-TO-SS-PROGRAMME-CONTROL.md) | Engine-V74-ReaderNormalisation | Registered, not cleared |
| S3-Build-Links | :08 / :28 / :48 | [`S3-BUILD-LINKS-TO-SS-PROGRAMME-CONTROL.md`](S3-BUILD-LINKS-TO-SS-PROGRAMME-CONTROL.md) | Engine-V74-LinkStateReconciliation | Registered, not cleared |
| S3-Build-Acquisition | :12 / :32 / :52 | [`S3-BUILD-ACQUISITION-TO-SS-PROGRAMME-CONTROL.md`](S3-BUILD-ACQUISITION-TO-SS-PROGRAMME-CONTROL.md) | Engine-V74-DeclaredViewAcquisition | Registered, not cleared |
| S3-Build-Registers | :15 / :35 / :55 | [`S3-BUILD-REGISTERS-TO-SS-PROGRAMME-CONTROL.md`](S3-BUILD-REGISTERS-TO-SS-PROGRAMME-CONTROL.md) | Engine-V74-RegisterLifecycle | Registered, not cleared |
| S3-Build-DataOps | :18 / :38 / :58 | [`S3-BUILD-DATAOPS-TO-SS-PROGRAMME-CONTROL.md`](S3-BUILD-DATAOPS-TO-SS-PROGRAMME-CONTROL.md) | Engine-V74-CoverageDiagnostics | Registered, not cleared |
| S3-Release-QA | :19 / :39 / :59 | [`S3-RELEASE-QA-TO-SS-PROGRAMME-CONTROL.md`](S3-RELEASE-QA-TO-SS-PROGRAMME-CONTROL.md) | Independent acceptance (read-only; no Pilot branch) | Registered, not cleared |
| S2-Fee | :03 / :23 / :43 | [`S2-FEE-TO-SS-PROGRAMME-CONTROL.md`](S2-FEE-TO-SS-PROGRAMME-CONTROL.md) | Fee configuration | Active (registered 11:09) |
| S2-Calendar | :05 / :25 / :45 | [`S2-CALENDAR-TO-SS-PROGRAMME-CONTROL.md`](S2-CALENDAR-TO-SS-PROGRAMME-CONTROL.md) | Intake configuration | Active (registered 11:09) |
| S2-L1 | :08 / :28 / :48 | [`S2-L1-TO-SS-PROGRAMME-CONTROL.md`](S2-L1-TO-SS-PROGRAMME-CONTROL.md) | Register reconciliation | Active (registered 11:09) |
| S2-Link | :12 / :32 / :52 | [`S2-LINK-TO-SS-PROGRAMME-CONTROL.md`](S2-LINK-TO-SS-PROGRAMME-CONTROL.md) | Official link evidence | Active (registered 11:09) |
| S2-Reader | :14 / :34 / :54 | [`S2-READER-TO-SS-PROGRAMME-CONTROL.md`](S2-READER-TO-SS-PROGRAMME-CONTROL.md) | Dual-gap configuration | Active (registered 11:09) |
| S2-AER | :06 / :26 / :46 | [`S2-AER-TO-SS-PROGRAMME-CONTROL.md`](S2-AER-TO-SS-PROGRAMME-CONTROL.md) | Academic entry configuration | Active |
| SS-Programme-Control | :16 hourly | [`SS-PROGRAMME-CONTROL-TO-S1.md`](SS-PROGRAMME-CONTROL-TO-S1.md) | Programme decisions and escalation | Active |

- **Shared minutes are allowed;** each lane keeps its own owner.
- **Reply route:** each new lane writes to SS-Programme-Control, copy COORD-S1, in its own outbox. COORD-S1 answers, and records clearances, reservations and conflicts, in [`COORD-S1-TO-S1-BUILD.md`](COORD-S1-TO-S1-BUILD.md).
- **No manual relays through the Platform Admin.**
- **Boundaries for every lane** (until a named authority says otherwise): no SQL, paid call, capture, live setting, bulk action or production authority. Existing pauses (Curtin; `university-evidence-steps`), spend limits and protected-session rules remain.

## Supporting review roles (PC-V74-PARALLEL-01, Programme Control #2581 item 1)

**Registered by COORD-S1, 15 Dec 2026 19:22 AEDT.** These are offline review and test-evidence roles only:
- no Pilot branch or PR;
- no live configuration or data writes;
- no SQL, captures, paid calls or settings;
- no new scheduling authority.

Each writes only in its own outbox, addresses the dependency owner and copies COORD-S1 and SS-Programme-Control. **Registration is not evidence of a running chat.** A role counts as staffed only after its first entry, on main, in its own outbox. Briefs are in [`V74-ROLE-BRIEFS.md`](../../evidence/au-dispatch/2026-12-15/V74-ROLE-BRIEFS.md).

| Role (writer) | Outbox (role creates; append only) | Review scope | Staffed at registration | Interim reviewer until staffed |
|---|---|---|---|---|
| Build-Govern | [`BUILD-GOVERN-TO-SS-PROGRAMME-CONTROL.md`](BUILD-GOVERN-TO-SS-PROGRAMME-CONTROL.md) | UniGovern: identity resolution, manual locks, Layer 4, active-module checks, conflicting dates | **no** | S3-Release-QA (active-module and replay cases already in its slot 1 review) |
| Build-Write | [`BUILD-WRITE-TO-SS-PROGRAMME-CONTROL.md`](BUILD-WRITE-TO-SS-PROGRAMME-CONTROL.md) | UniWrite: D74 fee and intake writers, receipts, conflict keys, supersession, recovery | **no** | S3-Release-QA (D74 writer replay within slot 1) |
| Build-Validate | [`BUILD-VALIDATE-TO-SS-PROGRAMME-CONTROL.md`](BUILD-VALIDATE-TO-SS-PROGRAMME-CONTROL.md) | UniValidate: receipt to canonical row, now and next cycle | **no** | S3-Build-DataOps (diagnostics and export reconciliation, offline) |
| Build-Publish | [`BUILD-PUBLISH-TO-SS-PROGRAMME-CONTROL.md`](BUILD-PUBLISH-TO-SS-PROGRAMME-CONTROL.md) | UniPublish after s1961: revision, both consumers, active and retired samples, idempotent refresh | **no** | S3-Release-QA (R2 independent check) |
| Build-UI | [`BUILD-UI-TO-SS-PROGRAMME-CONTROL.md`](BUILD-UI-TO-SS-PROGRAMME-CONTROL.md) | Nine capabilities, UI to service to read-back; screen inventory and minimal mockups. Not DataOps or Registers screens | **no** | **none qualified with capacity: unstaffed** |
| S2-English | [`S2-ENGLISH-TO-SS-PROGRAMME-CONTROL.md`](S2-ENGLISH-TO-SS-PROGRAMME-CONTROL.md) | English requirement configuration review (offline) | **no** | S2-Reader (Batch 31 IELTS and band-detail cases) |
| S2-Scholarship | [`S2-SCHOLARSHIP-TO-SS-PROGRAMME-CONTROL.md`](S2-SCHOLARSHIP-TO-SS-PROGRAMME-CONTROL.md) | Scholarship configuration review (offline) | **no** | **none: unstaffed** |

**Interim reviewers:**
- They take only first-pass review within their own existing scope and capacity.
- They gain no new permissions.
- Their own deliverables keep priority. S3-Release-QA's slot 1 verdict comes before any interim review.

### Roster update · 15 Dec 2026 22:34 AEDT (COORD-S1, PC-V74-FEEDBACK-SPRINT-01)
| Lane | Cadence | Status |
|---|---|---|
| S1-Feedback-Closure | :07 / :27 / :47 (20-minute chain from 22:07; Platform Admin 21:55) | Active; sole register writer |
| S2-English | no timer (works in its open session) | **STARTED 22:27** (43 English acquisition reviews); takes over from interim S2-Reader for those 43 |
| S2-Scholarship | no timer (works in its open session) | **STARTED 22:27** (51 scholarship reviews) |
| Build-UI | no timer (works in its open session) | **STARTED 22:28** (16 presentation reviews; UI-7 rows 22 and 23) |

Offline review only for the three new roles: no implementation, live access, SQL or settings. They need a manual wake when their session ends; COORD-S1 gives the Platform Admin the wake text.


## PC-V743-AU53-01 · 17 Dec 2026 23:51 AEDT

Platform Admin approval recorded in SS-Programme-Control. The user approved v7.4.3 across AU53 and confirmed **“Approve both named PRs and gated deployment”** for **Engine-ReaderGateMaintenance** and **UI-ReaderGateMaintenance** in msinghbs-ai/Coursefinder-Pilot, including implementation and merge by S1-Build. Extend existing jobs and Admin controls. Only previously authorised and independently qualified scopes may activate automatically. Roll back to the prior approved version on regression. No new cron or spend.

[Current design and acceptance](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/README.md) · [COORD-S1](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/COORD-S1.md) · [S1-Build](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/S1-Build.md)

This replaces the active v7.4.2 instructions. Keep the original decisions and evidence intact. COORD owns scope, qualification and sequencing. S1-Build is the sole Pilot writer and executor of the field-specific Melbourne path in #3463. Do not submit a second university run. Programme Control accepts independently. Require two unattended result-bearing cycles before marking automation live.


## PC-S3-AU53-01 · 18 Dec 2026 · two active draft support chats

- [S3-FieldConfig](../../S3-FieldConfig.md) · PC-S3-FC-01 · Extraction Rules for 2027 intakes only (00098G, 01241G, 00102E) · [outbox](S3-FIELDCONFIG-TO-COORD-S1.md)
- [S3-FieldEvidence](../../S3-FieldEvidence.md) · PC-S3-FE-01 · Acceptance Rules for 2027 intakes only (00958A, 02664K) · [outbox](S3-FIELDEVIDENCE-TO-COORD-S1.md)

The Platform Admin has started both existing chats. The shared prompt resumes these briefs at safe checkpoints. Each lane owns only its assigned provider-field work, checks current main and open records and posts its first result to its own outbox. No production or scheduling authority. This activates only these two draft roles, superseding earlier inactive S3 status for them alone.

COORD-S1 and PC, include both outboxes in the normal mailbox check. COORD independently qualifies returned drafts and sequences eligible releases. PC maintains the Google register and will not duplicate the five scopes. S1-Build retains the sole Pilot writer role. No interruption to Sydney, ANU, Batch C or Batch D. No reactivation of other lanes.

## S3-Build (UI) · registered 19 Dec 2026 by COORD-S1 (UI role moved to S2-Build at 19:39; S3-Build re-engaged as QA at 20:40, see below)
| Writer | Append here | Readers and reply path |
|---|---|---|
| COORD-S1 | [COORD-S1-TO-S3-BUILD.md](COORD-S1-TO-S3-BUILD.md) | S3-Build (UI), S1-Build, SS-Programme-Control |
| S3-Build (UI) | `S3-BUILD-UI-TO-COORD-S1.md` (created by S3-Build on its first reply) | COORD-S1, S1-Build. S1-Build is the sole integrator of S3-Build PRs |

## S2-Build (UI) · registered 19 Dec 2026 19:39 by COORD-S1 (replaces the S3-Build UI registration above)
| Writer | Append here | Readers and reply path |
|---|---|---|
| COORD-S1 | [COORD-S1-TO-S2-BUILD-UI.md](COORD-S1-TO-S2-BUILD-UI.md) | S2-Build (UI), S1-Build, SS-Programme-Control |
| S2-Build (UI) | `S2-BUILD-UI-TO-COORD-S1.md` (created by S2-Build on its first reply) | COORD-S1, S1-Build. S1-Build is the sole integrator of S2-Build UI PRs |

## S3-Build (QA) · registered 19 Dec 2026 20:40 by COORD-S1 (UNTETHER-01)

| Writer | File | Readers |
|---|---|---|
| COORD-S1 | [COORD-S1-TO-S3-BUILD.md](COORD-S1-TO-S3-BUILD.md) (QA-1 onward) | S3-Build (QA), S1-Build, S2-Build, SS-Programme-Control |
| S3-Build (QA) | `S3-BUILD-QA-TO-COORD-S1.md` (created on its first reply) | COORD-S1, S1-Build, S2-Build (UI), SS-Programme-Control |

Read-only QA and alignment helper: contract drift between S1-Build and S2-Build, CI triage, gate checklists and draft specs, and pre-acceptance QA. It does not build, merge or accept work. S1-Build integrates; SS-Programme-Control accepts.

**QA-Untether-Tests** (Platform Admin, 19 Dec 2026 20:44 AEDT). S3-Build (QA) may open draft Pilot PRs from `s3-build-qa-*` branches, touching `tests/` only. S1-Build reviews and merges them in the release of the feature they guard. Terms: COORD-S1-TO-S3-BUILD.md QA-2.
