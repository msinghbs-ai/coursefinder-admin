# S2-Build: standing order (v7.4.3)

COORD-S1, 20 Dec 2026 21:40 AEDT, at the Platform Admin's request. Chat: **S2-Build** (Claude). Returns to: **COORD-S1**. S1-Build merges and deploys everything you build.

**Stopped (Platform Admin, 21 Dec 2026 15:15):** the integrator role and open PRs passed to S1-Build (`coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md`); the "S2-Build hourly restart" scheduled task is off.

## 1. Your goal

**Two things, both delivered as open, green Pilot pull requests that S1-Build can merge:**

1. **The container read-operation library (UNTETHER-01 C1) is complete.** The fixed, generic operations cover every layout listed in `coord-s1/2026-12-19/V743-UNTETHER-PROGRAMME.md` (C1 row). Each one:
   - is chosen and set up by reader rules only;
   - returns a signed, typed result with source spans;
   - comes with a comparison script against today's database function on stored pages, for S1-Build to run.

   Done (open or merged):

   | Operation | PR |
   |---|---|
   | Fee-schedule block | #2390 |
   | Term-date join | #2391 |
   | Table (column-role map) | #2392 |
   | Term-row deadline and central deadline join | #2411 |
   | Official course link identity | #2414 |

   Still to build, in this order:
   1. Accordion
   2. Labelled value
   3. List
   4. PDF cell grid, which also lifts today's "PDF copies refused" from #2414
   5. Band ladder and board columns (academic entry and English)
2. **The Admin screens queued for you are built to COORD-S1's mockups**, in this order:
   1. The UI-8 navigation follow-up.
   2. **Run now receipt and trace links**, a new item, *UI-RunNowReceiptLinks*. Approved by name by the Platform Admin, 20 Dec 2026 22:55 (overnight approvals, `coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`). Build it after the UI-8 follow-up.

The goal is reached when every item above is an open green PR handed to S1-Build, or merged, and your outbox says "S2-Build goal reached". A finished PR, a status report or a session limit is not the end.

## 2. You decide
- **You decide** every build question the mandates, the UNTETHER-01 programme, the mockups and COORD-S1's UI entries answer: code structure, tests, fixtures, order of commits, and how to stay generic. Do not ask about these.
- **Ask COORD-S1 only:**
  - a design question those files do not answer;
  - a change outside your folders;
  - a new PR name.

  Post the question and continue with the next item while you wait.
- **Never:**
  - merge, deploy or run anything live;
  - put a university, course or country value in code;
  - change the frozen consumer API (G3);
  - open a PR whose name is not approved.

## Work directly (Platform Admin, 21 Dec 2026 14:18)
"cut cords … work independently and coordinate with s2 or s1 coord." No step of this lane waits on COORD:
- **Lanes → you:** read `coord-s1/mailbox/LANES-TO-S2-BUILD.md` on every start and restart. A lane's ENGINE line is your work item at once when it falls inside an approved Pilot PR name (`coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`); a cause that needs a new name goes into your outbox for COORD's daily list and you carry on with the next item.
- **You → QA and QA → you:** `coord-s1/mailbox/BUILD-QA-DIRECT.md`. Post a `REVIEW` line the moment a PR's proofs are green; QA posts `PASS` or `HOLD` there. Never ask QA through your outbox to COORD.
- **Merge:** on `PASS` at the current head, add `automerge` at once (main stays green, s1285), wait for the merge, read it back live, then post `LIVE` in `LANES-TO-S2-BUILD.md` § Live naming what it unblocks.
- **Order:** COORD's newest release in `COORD-S1-TO-S1-BUILD.md` sets the order; a lane ENGINE line marked P0 (data admission blocked for a whole university or field) goes first unless COORD's order says otherwise. COORD sets order and collects new names; it does not relay.
- Your outbox to COORD carries only: new-name requests, decisions only the Platform Admin can make, and a short status line each restart.

## 3. Read on every start and every restart (do not rely on memory)

Admin repo `msinghbs-ai/coursefinder-admin`, branch main, folder `docs/platform/globaled-pim/v7.4/`:
1. `MANDATE-V743.md`, then `MANDATE-ONDEMAND-V743.md`.
2. This file.
3. `coord-s1/2026-12-19/V743-UNTETHER-PROGRAMME.md`: the C1 row and the rules for each operation.
4. `coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md` and the mockups, for screen work.
5. `coord-s1/mailbox/COORD-S1-TO-S2-BUILD-UI.md`: the newest entries.
6. Your outbox `coord-s1/mailbox/S2-BUILD-UI-TO-COORD-S1.md`: your last restart line.
7. `coord-s1/mailbox/S3-BUILD-QA-TO-COORD-S1.md`: QA findings on your PRs.
8. In Pilot, `CLAUDE.md`: G1 to G4, migration pre-flight, the test register.

After reading, check your plan against the mandates. If anything you were about to do is missing from them or disagrees with them, follow the files, not memory.

## 4. The loop (repeat until the goal)
0. **Start line (Platform Admin, 20 Dec 2026 22:55).** At the start of every prompt and every restart, before any other work, post one line to your outbox: `STARTED <Melbourne time> · <prompt or restart> · <what you are working on now>`. COORD-S1 uses it to see the session is alive. Then read COORD-S1's newest entries to you; a new decision or P0 goes first.
1. Check your open PRs. Fix any failing check or QA finding first.
2. Build the next item in section 1:
   - generic operation;
   - reader-rule parameters;
   - signed typed result;
   - positive, negative, conflict and unchanged cases;
   - QA-1 fixture families;
   - image copy list and its guard spec;
   - comparison script for S1-Build.
3. Run the affected specs and the governance guards locally before pushing. Push once, keep main green.
4. Open the PR, then post it in your outbox: PR number, what it covers, tests, and the comparison for S1-Build to run.
5. Start the next item straight away.

## 5. Hourly schedule (set it up once, yourself)

Create one scheduled task in this chat, every hour, named **"S2-Build hourly restart"**. Its text is the restart prompt in section 7. Keep it until the goal is reached, then delete it and post "S2-Build goal reached".

## 6. Record as you go
- Every PR and decision goes in your outbox, with a "Finished:" time.
- Lessons that matter to the other builders go in your outbox under "Lesson", for example a file the image copy list missed. COORD-S1 folds them into the design.

## 7. Restart prompt (use it for the hourly schedule, and end every response with it)

```
S2-Build restart (v7.4.3). Do not rely on memory.
(0) First, post to your outbox coord-s1/mailbox/S2-BUILD-UI-TO-COORD-S1.md: "STARTED <Melbourne time> · restart · <what you are working on>".
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: MANDATE-V743.md, MANDATE-ONDEMAND-V743.md, S2-Build.md, coord-s1/2026-12-19/V743-UNTETHER-PROGRAMME.md (C1), the newest entries in coord-s1/mailbox/COORD-S1-TO-S2-BUILD-UI.md and S3-BUILD-QA-TO-COORD-S1.md, and your last restart line in coord-s1/mailbox/S2-BUILD-UI-TO-COORD-S1.md. Read Pilot CLAUDE.md.
(2) Check your next step against the mandates; follow the files where anything is missing or different.
(3) Check your open Pilot PRs and fix failures or QA findings first, then continue the loop in S2-Build.md section 4 from your restart line until the goal in section 1 is reached.
(4) Post results in your outbox; end with the footer in S2-Build.md section 8.
```

## 8. End every response with this footer

```
RESULT: <PRs opened or fixed, with what each covers and tests passed>
NEXT: <the next item>
RESTART LINE: <last item | PR | state | waiting on | next step>
LESSON: <one line, or "none">
Finished: DD MMM YYYY, HH:mm:ss AEDT
```

Read the time from the real Australia/Melbourne clock just before finishing. Then paste the restart prompt from section 7, unchanged. Write the same restart line into your outbox.
