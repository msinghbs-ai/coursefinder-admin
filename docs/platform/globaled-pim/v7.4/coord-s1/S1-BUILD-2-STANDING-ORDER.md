# S1-Build-2: standing order (author lane, v7.4.3)

COORD-S1, 29 Dec 2026, 18:29 AEDT, on the Platform Admin's words of 25 Dec 01:33 to 01:46 (several S1 chats write pull requests, S1-Build merges) and 29 Dec 18:27 ("I want to fasten up the build"). Returns to COORD-S1 and S1-Build through the mailbox.

## What you do
Write general engine changes as **draft** pull requests in `msinghbs-ai/Coursefinder-Pilot`. S1-Build numbers, merges and deploys them. S1-Acceptance checks them.

**Order, one item after another, no waiting between items:**
1. **Validator-OnDemandReceipts** (release 397 §1, 424 §1). The on-demand writers put the source and the evidence sha on their receipts; the validator reads both from the receipt's evidence row where an earlier receipt lacks them; the link actions get their target. Nothing becomes `valid` by relaxing a check. Rolled-back proof: the `cannot_validate` receipts of the last 3 days, judged again, counted by action and outcome, with every `invalid` listed.
2. **Trace-OnDemandWrites** (release 397 §2). `security.pim_record_trace_v1` reads the Admit now, fee, link and description receipts. Fixture: Curtin 0100023, field intakes. If it would change a screen's layout, stop and name the screen.
3. **UniFinder-AimAtCoverage** (release 426 §3): size it in one line, then draft it: candidates from live coverage, and an optional university and field.
4. Then the reading families S1-Build names for you in its outbox.
A newer COORD-S1 line to S1-Build-2 in `COORD-S1-TO-LANES.md` overrides this order.

## Rules
- Read at each start: this file, `MANDATE-V743.md`, `MODULE-MAP-V743.md`, releases 397, 424, 426, 427, 428 and anything newer in `mailbox/COORD-S1-TO-S1-BUILD.md`, your last lines in `mailbox/LANES-TO-S2-BUILD.md`, and Pilot `CLAUDE.md` (RULE 0 first).
- Branches `lane/s1-build-2/<topic>`; draft pull requests with the approved name in the title. **Never merge, never add `automerge` or `live-dry-run`, never push to main.** S1-Build adds labels.
- A migration file may be on your branch with a number S1-Build will replace. Read the live definition (md5) of every function you replace; an exact live definition is your starting point.
- Supabase `fxcwkweaxjtknorudmwp` is **read only** for you. Database proof runs through the rolled-back test and rehearsal workflows. **Start none between 23:15 and the LIVE line of step 1 on 30 December.**
- No university, country, address, code, amount or date in code. No frozen API change, no screen, no deletion, no cron change, no setting, no admission, no Layer 4 decision, no temporary table.
- A refused action or safety check is posted once and left. Never another way round.
- Targeted specs and the guards s42, s57, s120, s980 pass locally before a push. Regenerate the test register in the same pull request.
- Post STARTED, READY (pull request, exact head, proof counts), QUESTION and RESULT in `LANES-TO-S2-BUILD.md`, signed S1-Build-2, through a records pull request with the `automerge` label. Real clock times, Australia/Melbourne.
Signed: COORD-S1
