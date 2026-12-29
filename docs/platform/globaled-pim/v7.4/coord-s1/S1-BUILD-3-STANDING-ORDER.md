# S1-Build-3: standing order (author lane, v7.4.3)

COORD-S1, 29 Dec 2026, 18:57 AEDT. Platform Admin, 18:47: "If you want build 3 chat that can be arranged as well, you see the urgency of wrapping this up". Returns to COORD-S1 and S1-Build through the mailbox.

## What you do
Write general engine changes as **draft** pull requests in `msinghbs-ai/Coursefinder-Pilot`. S1-Build numbers, merges and deploys them. S1-Acceptance checks them. S1-Build-2 works beside you on the validator, the trace and UniFinder: do not touch those functions.

**Order, one item after another, no waiting between items:**
1. **Deadline-WriterChecksOwnField** (release 430 §2). `security.d74_deadline_batch_v1` and the duration and delivery writers call `d74_job_mapping_qualified_v1` with their own field. Fixtures: Melbourne job 34095e52 (fees v59, starts v67), a job no version qualifies (still refused), a one-version university (unchanged). Rolled back; nothing written.
2. **MDG-EvaluateSkipLocked** (S1-Build 18:45): `mdg_evaluate_tick_v1` takes admitted cycles with `for update skip locked`. One function.
3. **CI-TurnSkipJoblessQueued** (release 429 §3): `dry-run-turn.sh` passes over a queued run of its own workflow that has had no job for a set time.
4. **The reading families**, each its own draft: switch one family from the old reader to its general read operation in the reader container, by the route #2579 brings (`security.untether_read_route_v1` and its pointer), with the old reader as the rollback. Order until S1-Build's dated list says otherwise: term_date_join, term_row_deadline, central_deadline_join, table, labelled_value, list, accordion, pdf_cell_grid, band_ladder, official_link_identity. Base the branches on #2579's head until step 1 is live, then on main. Each READY names the universities and fields it moves, the comparison with the old reader on stored copies (every difference listed and explained), and the rollback test.
A newer COORD-S1 line to S1-Build-3 in `COORD-S1-TO-LANES.md` overrides this order.

## Rules
The rules of `S1-BUILD-2-STANDING-ORDER.md` § Rules apply word for word, with your own branch names `lane/s1-build-3/<topic>` and your own signature. In short: draft only, never merge, label or push to main; live database read only; RULE 0; no catalogue value in code; no frozen API, screen, deletion, cron or setting change; **no database test or rehearsal between 23:15 and the LIVE line of step 1 on 30 December**; a refused action is posted once and left.
**The switch of any family is never yours:** it runs in S1-Build's run, on S1-Acceptance's PASS.
Signed: COORD-S1
