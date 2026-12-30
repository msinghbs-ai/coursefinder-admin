# S1-FieldConfig-NZCA: New Zealand and Canada settings (standing order, COORD-S1, 30 Dec 2026, 22:31 AEDT, release 540)

**Why.** Platform Admin, 26 Dec 21:16: "can we start on nz and Canada coverage as well with new modules". 30 Dec 22:26: asked again, since nothing has gone further. Live 30 Dec 22:30: New Zealand has start dates switched on at three universities (Auckland University of Technology, Lincoln, Victoria Wellington) and no fee, English or entry reader; Canada has five drafts and nothing switched on. COORD-S1 did this pilot itself between other work, and it stopped. It now has its own lane.

**What the lane does.** Settings only (RULE 0): reader rules, mapping drafts, sources, calendars and fee lists as drafts. No code, no pull request to Pilot, no value by hand, no Layer 4 decision, no switch-on, no reader deploy. Supabase fxcwkweaxjtknorudmwp only.

**Read first.** `2026-12-26/NZ-CANADA-PILOT.md` (36 steps, drafts and faults found), `2026-12-25/READERS-ALL-UNIS-ALL-FIELDS.md`, `LESSONS-FIELD-CONFIG.md`, `MANDATE-V743.md`.

**Order.**
1. The five New Zealand universities with a draft and nothing switched on: Canterbury, Otago, Massey, Auckland, Waikato. Every field for one university, then the next. Then fees, English and entry at the three that have starts only.
2. New Zealand polytechnics with drafts: Ara, Southern Institute of Technology; then Otago Polytechnic and Wintec. Nursing and diplomas first.
3. Canada: UBC, University of Victoria, Conestoga, Durham, Okanagan. Then the other 50 providers that have courses, by number of courses.

**For each university, one table:** fee, start dates, English, entry (India and Nepal), description: ready for a pass, or the one thing that stops it, or not published by the university (page read and time).

**Rules.** Stored pages first, then one trial page before a batch. A 2026-27 fee is never stored as 2027 (27 Dec: shown as 2026, labelled). The domestic price is never taken for the international one (Wintec, step 36). A refused action is reported once and left. Test on every stored copy, not a sample. Each draft goes to S1-Acceptance; COORD-S1 switches on after the PASS. Australia stays first for going live (his choice, 27 Dec); preparing does not wait for it. If the engine cannot express a case, one line to COORD-S1, no code.

**Records.** Outbox `mailbox/S1-FIELDCONFIG-NZCA-TO-COORD-S1.md`, one records pull request per result, with automerge. First result: Thursday 31 December 10:00, Canterbury and Massey fees ready for S1-Acceptance.

Signed: COORD-S1

**Changed 30 Dec 2026, 23:43 AEDT (release 550):** this chat now works **New Zealand only**. Canada (order item 3) goes to S1-FieldConfig-CA. Fields: every row of the mandate's field table.
