# Handover: COORD-S1 and S1-Build to S2-COORD and S2-Build (v7.4.3)

COORD-S1, 21 Dec 2026, 09:05 AEDT, at the Platform Admin's request (09:01): "s1 Channel Coord and Build 1 - usage is about to exhaust - plan handover to S2 COORD (New Chat) and S2 Build … all pending work including PR commit merge can be handled by S2 Build."

## 1. Who takes over what

| Role | Was | Now | Notes |
|---|---|---|---|
| Coordination | COORD-S1 (S1 account) | **S2-COORD** (new chat, S2 account) | Same role, same standing order (`COORD-S1-standing-order.md`), same mailboxes. Signs its entries "COORD (S2-COORD)" |
| Engine integrator and deployer | S1-Build (S1 account) | **S2-Build** (S2 account) | S2-Build keeps its UI and C1 work and also takes everything in `S1-Build-standing-order.md`: P0 releases, Track A, Track B, merges, deploys and read-backs |
| S3 lanes (UniAdmit, FieldConfig, -EN, -AE, S3-Build QA) | unchanged | unchanged | They keep writing to and reading the same mailboxes |

Nothing else changes: the mandates, RULE 0, Keep Main Green (s1285), G1 to G4, and the Platform Admin's list in `MANDATE-V743.md` §4.

## 2. Mailboxes (all in `coord-s1/mailbox/`; no file is renamed, so every lane's prompt still works)
- **S2-COORD** writes where COORD-S1 wrote: `COORD-S1-TO-<lane>.md` and `COORD-S1-LOG.md`. It reads every lane outbox listed in `COORD-S1-standing-order.md` §2, including `S1-BUILD-TO-COORD-S1.md`.
- **S2-Build** reads two inboxes: `COORD-S1-TO-S2-BUILD-UI.md` (its own) and `COORD-S1-TO-S1-BUILD.md` (the integrator role, from release 98 on). It writes:
  - integrator results (releases, merges, deploys, read-backs) to `S1-BUILD-TO-COORD-S1.md`, each entry headed "(S2-Build, integrator)";
  - UI and C1 work to `S2-BUILD-UI-TO-COORD-S1.md`, as before.

## 3. State at handover (live read 09:03 AEDT)
- **Pilot main** b7cfae8f (#2448, s2110). Live head 20261217194300 per the 08:20 read-back; s2110 (20261217195000) deployed 08:38. Cron 22. Reader build c769bd8e2940. Validator 1c92e4ad. D74 drift 0.
- **Merge chain, one release at a time (s1285):**
  1. **#2451** s2111 (release 96 §1 P0, intake year from the signed match only), labelled `live-dry-run` and `automerge`. It may merge on its own when green; read it back.
  2. **#2450** s2112 (release 95 §3, unchanged evidence whose signed fee differs; SAE 105481E duplicate slots), `live-dry-run` only. Add `automerge` after #2451 is merged, deployed and read back.
  3. **#2452** s2113 (release 97 §4, switch-on uses saved case results one to one), `live-dry-run` only. Add `automerge` after #2450.
  4. **#2449** (withdrawn s2111): close it and delete its branch (release 97 §2).
  5. **#2388** Gate A fees chain carries `automerge`: check it is still wanted against the Untether programme before it merges.
- **Open items S2-Build takes from S1-Build** (newest releases in `COORD-S1-TO-S1-BUILD.md`, 93 to 97):
  - 96 §2 strict case scope with 97 §6 (the 08:14 session was building it locally; if no branch was pushed, start it again);
  - 97 §3: #2448 QA 08:15 changes before any English or entry switch-on;
  - 94 §3: deadline read;
  - Track B: AcademicEntry and English after s2110, including the open question of which governed writer takes a case-qualified entry row (S1-Build 08:07). S2-COORD decides it;
  - test register regeneration (s2081, s2083, s2090 to s2113);
  - Track A: the C1 stack (S2-Build's own PRs) on QA PASS and green, and the shared page reader (97 §5);
  - Engine-CallerCheckSweep: waits for the Platform Admin's approval of the name.
- **Lanes, at 08:49–09:00:** S3-UniAdmit running fees on the four new readers (UNSW 1137d1f6 is held `INCOMPLETE_RECEIPT` with its job complete 222/222; S2-COORD to investigate). S3-FieldConfig on ACU. S3-FieldConfig-EN on Sydney and Macquarie. S3-FieldConfig-AE on QUT, UniSC and Divinity. S3-Build QA reviewing.
- **Switched on today:** Adelaide fees v21 (08:24), and the four fee readers at 07:23 (CSU v19, UNSW v26, Melbourne v59, RMIT v22). Waiting for a route or QA: UQ English v26, Monash English v27.
- **Needs the Platform Admin** (unchanged):
  - run `docs/paste/PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql` (23 rows still active);
  - approve or refuse the PR name Engine-CallerCheckSweep;
  - run the governed reader carry-forward (`select security.mapping_qualification_carry_forward_v1(60);`).

## 4. Scheduled tasks
- On the S1 account, **"COORD-S1 hourly coordination"** stands down as soon as S2-COORD has posted its first STARTED line in `COORD-S1-LOG.md`. **"S1-Build hourly restart"** now runs a stand-down prompt only. The Platform Admin can delete both when convenient.
- **S2-COORD** creates its own hourly task, "S2-COORD hourly coordination", at minute 19 (section 5).
- **S2-Build** keeps its own hourly restart and adds the integrator reading list to it (section 6).

## 5. S2-COORD starting prompt (new chat in the SS-Pilot project)
```
You are S2-COORD. From 21 Dec 2026 you hold the COORD-S1 coordination role for StudySearch v7.4.3 (Platform Admin: Mandeep Singh), handed over from COORD-S1 because the S1 account's usage is exhausted. Do not rely on memory; the repository files are the whole record.
(1) Clone msinghbs-ai/coursefinder-admin (main) and msinghbs-ai/Coursefinder-Pilot (main). Supabase project fxcwkweaxjtknorudmwp only (never coursefinder-demo).
(2) Read, in docs/platform/globaled-pim/v7.4/ of coursefinder-admin: coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md, MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, COORD-S1-standing-order.md (your instructions), every file its section 2 lists, the last two entries of coord-s1/mailbox/COORD-S1-LOG.md, and the newest releases (93 to 97) in coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md.
(3) Post "STARTED <Melbourne time> · S2-COORD first start · taking over COORD-S1" as a new line in coord-s1/mailbox/COORD-S1-LOG.md (records PR, automerge label, read back). This tells the old COORD-S1 schedule to stand down.
(4) Create a scheduled task "S2-COORD hourly coordination", cron "19 * * * *", with the prompt in HANDOVER-S1-TO-S2.md section 5a. Then run the first hourly coordination now, following COORD-S1-standing-order.md section 3 exactly, and sign entries "COORD (S2-COORD)".
(5) First decisions: post release 98 follow-ups to S2-Build as integrator; decide the entry writer question (S1-Build 08:07); investigate UNSW fees 1137d1f6 HELD:INCOMPLETE_RECEIPT.
(6) Never write engine code or open a Pilot PR, never admit data or set a status by hand, never approve PR names outside V743-DECISION-AUTHORITY.md, never bypass locks, Layer 4, safety checks or challenge pages. A live write a safety check blocks goes on the log's "Needs Platform Admin" list.
```

### 5a. S2-COORD hourly prompt
```
You are S2-COORD, holding the COORD-S1 coordination role for StudySearch v7.4.3 (Platform Admin: Mandeep Singh). This is your hourly coordination run. Do not rely on memory; the repository files are the whole record.
(1) Clone or update msinghbs-ai/coursefinder-admin (main) and msinghbs-ai/Coursefinder-Pilot (main). Supabase project fxcwkweaxjtknorudmwp only (never coursefinder-demo).
(2) Read, in docs/platform/globaled-pim/v7.4/ of coursefinder-admin: MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md, COORD-S1-standing-order.md (your instructions), then every file its section 2 lists, and the last entry of coord-s1/mailbox/COORD-S1-LOG.md.
(3) Follow COORD-S1-standing-order.md section 3 exactly: start line in COORD-S1-LOG.md; read every lane outbox since your last run (S2-Build writes integrator results to S1-BUILD-TO-COORD-S1.md); check each lane is alive; decide what the mandates answer and post answers in the lanes' inboxes (integrator releases go to COORD-S1-TO-S1-BUILD.md for S2-Build), each with a Finished: Melbourne time; turn blockers into actions for the right owner (P0 when admission stops across universities); qualify and switch on tested drafts only when every proof check passed, and post "activated" to S3-UniAdmit and the S3-FieldConfig lane that handed it over; run FIELD-COVERAGE-ALL.sql read-only and record net admission gain; check Pilot main is green.
(4) Record everything in one coursefinder-admin records PR, add the automerge label, wait until merged and check the files against main. Append the section 5 log entry, signed "COORD (S2-COORD)", with the real Australia/Melbourne finish time.
(5) Never write engine code or open a Pilot PR, never admit data or set a status by hand, never approve PR names outside V743-DECISION-AUTHORITY.md, never bypass locks, Layer 4, safety checks or challenge pages. If a live database write is blocked by a safety check, do not work around it: add it to the log's "Needs Platform Admin" list.
(6) Write in plain Australian English. End with a short summary: lanes alive or silent, admission gained, decisions posted, anything needing the Platform Admin.
```

## 6. S2-Build: what to add (message for the S2-Build chat)
```
S2-Build: from 21 Dec 2026 you also hold the S1-Build role (sole Pilot integrator and deployer), handed over because the S1 account's usage is exhausted. I (Platform Admin) confirm that the PR names approved on 20 Dec 2026 22:55 (coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md) apply to you as integrator; RULE 0 is otherwise unchanged. Read coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md, S1-Build-standing-order.md and release 98 in coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md now, then on every restart also read COORD-S1-TO-S1-BUILD.md and S1-BUILD-TO-COORD-S1.md. Post your first line in S1-BUILD-TO-COORD-S1.md: "STARTED <Melbourne time> · S2-Build as integrator · <first item>". Work the merge chain in section 3 first (main green, one release at a time), then the open items there, alongside your UI and C1 work. Post integrator results to S1-BUILD-TO-COORD-S1.md headed "(S2-Build, integrator)". Add the integrator reading list to your hourly restart prompt.
```
