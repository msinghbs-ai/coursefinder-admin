# University completion mandate (v7.4.3): claim one university, finish it, close it

S2-COORD, 21 Dec 2026 10:40 AEDT, at the Platform Admin's request (10:24): "why would agent jump from one uni to another without fully finishing it off and solidifying the config and submitting it? this is leaving gaps all over the place which is hard to pass whole DB every time … i can start multiple chats but they need to finish the work with reported blockers. i have cracks everywhere, plan this thoroughly with lesson learnt so far and share with chats as recorded mandate."

**Binding for every configuration chat (S3-FieldConfig, -EN, -AE and any new S3 chat the Platform Admin starts), S3-UniAdmit, S3-Build QA and COORD.** Read it on every start and restart, straight after `MANDATE-V743.md` and the recipe's "Field expectations" section. It wins over chat memory, older briefs and earlier mailbox entries. Where it and `S3-FieldConfig-Field-Lanes.md` §4.3 ("same university, same hour: take your next one") differ, this file wins: that rule is retired.

## 1. Why: the cracks, as measured on 21 Dec 2026
- **Hopping.** A single restart line screened six universities at once ("Curtin, Murdoch, Canberra, ACAP, UniSC and Swinburne … screen"); the main lane moved Monash → Flinders → ACU → Monash → Torrens in three hours. Every move left a half-proved draft, an open case set or an unbound page behind.
- **Work that cannot admit.** Of 4,833 courses without a 2027 fee, only 53 had an extracted value waiting. The rest were never extracted, or their page was never bound, while lanes repaired single test cases and saved drafts for fields with no Admit now route.
- **Loose versions.** 954 reader versions were neither switched on nor retired (788 retired at 10:13), and 12 universities read fees and intakes from different versions with different identity and page rules.
- **No durable record per university.** A new session re-scanned the whole database to find out where a university stood, because the only record was scattered across mailbox entries.
- **Silent stops.** A chat that ran out of session left no next step, so the next chat started somewhere else.

## 2. The unit of work: one university, one chat, until it is closed
1. **Claim.** Before any work, post in your outbox: `CLAIM <Melbourne time> · <university> · <provider id> · <fields of your lane> · <chat name>`. Take the first row on the board (§6) that is unclaimed for your lane and not closed. One university per chat at a time.
2. **Work every field of your lane at that university**, in the recipe's "Field expectations" section A order *inside the university*: foundation (official links and page bindings) → readers current on the current build → printed but missed → wrong page bound → central documents → single-course exceptions. Never leave a field "for later" without a blocker line (§4).
3. **Solidify.** Build **one cumulative version** for the university (recipe Step 3 item 7): every switched-on module copied byte for byte, your lane's modules changed, one set of shared keys. Prove every module you changed on the current build: 5 positive, 1 must-be-empty, 1 conflict, 1 unchanged control, each with the expected value in exactly the section B format.
4. **Submit.** One hand-over for the university (§5 format) with all modules you changed. Then keep working the university's remaining fields while COORD qualifies; do not claim another.
5. **Admit and measure.** When COORD posts "activated", S3-UniAdmit runs the whole university for every live field. Re-run `FIELD-PICTURE.sql` for the university and record the movement.
6. **Close.** Write the university record (§3), post `CLOSED <Melbourne time> · <university> · <fields> · gain <courses> · blockers <n>` in your outbox. Only then claim the next university.
7. **The only other exit is HANDED-ON.** If your session is about to end, update the university record with the exact next step (draft version, test job, case ids, what is left), post `HANDED-ON <time> · <university> · next: <one line>`, and release the claim. The next chat of the same lane takes that university first. Never leave a university without one of CLOSED or HANDED-ON.

**A university is closed for a field** when every course in the field is either admitted (with a receipt, visible on Website v3 and Zoho v3) or counted in one recorded reason: not published by the university; held in Layer 4; manually locked; blocked (with a §4 blocker line and owner). In addition: no open draft of yours remains, the university has one switched-on version, and no older version is left unretired. A draft, a test job, a qualification, a screenshot or a mailbox post is not closure.

## 3. The university record: the durable memory
- **Where:** `docs/platform/globaled-pim/v7.4/universities/<provider id first 8>-<short-name>.md` (for example `fec52f92-torrens.md`). One file per university; each lane writes only its own section. Create it from the template in `universities/README.md` when you claim.
- **What:** the live picture at claim and at close (`FIELD-PICTURE.sql` classes per field), the switched-on version and what it covers, sources used (evidence ids and roles: course page, international companion, fee list, calendar, English policy, entry table), each draft and test job, the hand-over and activation times, Admit now request ids and receipts, the gain in courses, every blocker (§4), and the next step.
- **Why:** the next chat reads this file first and resumes; nobody re-scans the database to find out where a university stands. COORD links each record from the board.

## 4. Blockers: report, then carry on inside the same university
One line, in your outbox and in the university record:

`BLOCKER · <university> · <field> · <courses affected> · <class> · <evidence ids or request id> · <owner> · <retry when>`

Classes and owners:
| Class | Meaning | Owner |
|---|---|---|
| `engine` | the route refuses or mis-writes something configuration can't fix (for example a chosen-course scope escape, a request that never settles) | COORD → S2-Build release |
| `no-route` | the field has no Admit now route yet (today: English, academic entry, deadline, description, delivery mode, campus) | COORD; configuration is still finished and handed over |
| `source` | the value is not on any stored own-site page; a capture is needed | the lane, through the permitted capture route; COORD if blocked |
| `config-cannot-express` | no rule key can express the case (RULE 0 §4) | COORD → Platform Admin as one line |
| `layer4` | identity or applicability needs a person | Layer 4 queue |
| `lock` | a manual lock holds the value | Platform Admin |
| `not-published` | the university does not publish it | closed, recorded |

A blocker on one field never stops the other fields of the same university. Never work around a blocker (no hand edit, no replay, no bypass).

## 5. The hand-over (one per university)
Posted in your outbox, headed `HAND-OVER · <university> · v<version>`:
- provider id; the switched-on versions it replaces; the modules it changes; confirmation that all other modules' keys are byte-identical to the switched-on versions (cumulative);
- for each changed module: test job id, the positives with expected and actual value in the section B format, the must-be-empty, conflict and unchanged cases, every proof check true;
- the cohort it should admit (courses) and the cohort it leaves (with blocker lines);
- the older versions to retire.

COORD returns a hand-over that is not cumulative, not in this format, or has a failed proof check. COORD qualifies and switches on a correct one **within the hour** and posts "activated" to the lane and to S3-UniAdmit.

## 6. The board: who has which university
- **`coord-s1/AU53-UNIVERSITY-BOARD.md`**, refreshed by COORD every hour from the live database and the CLAIM, CLOSED and HANDED-ON lines. One row per university: courses, gap per field, reader state per module, versions in use, open drafts, the claim per lane, the record link and the state (open, claimed, handed-on, closed, closed with blockers).
- **Order:** the board lists universities largest first. Each lane takes the first row that is not closed for its fields and not claimed by another chat of the same lane. A university with a HANDED-ON line for your lane comes before any new one.
- **Two lanes on one university** (for example S3-FieldConfig on fees and S3-FieldConfig-EN on English) is allowed: each changes only its own modules. Before hand-over, each rebases on the versions switched on at that moment; COORD returns any draft built on an older switched-on version.
- **More chats:** the Platform Admin may start any number of chats per lane (§9). Each claims its own university; no two chats of the same lane on one university.

## 7. S3-UniAdmit under this mandate
- Admit **whole universities**, all live fields, in this order: (1) universities with "activated" posted; (2) universities whose links are proved but not admitted (UA-18); (3) the rest of the board, largest first.
- Post per university: request ids, per field filled / replaced / unchanged / held by reason / failed, receipts, both consumers. Append the result to the university record's admission section.
- Report a wrong write at once as a blocker of class `engine` or `config`; never withdraw or replay.

## 8. COORD under this mandate
Every hourly run:
1. Refresh the board (§6) from live data and the outboxes.
2. Qualify and switch on every correct hand-over within the hour; return the rest with the reason.
3. Retire versions no module uses after each switch-on.
4. Check claims: a chat that posts work on a second university while its claim is open is told to go back; a claim with no outbox line for 2 hours is released to HANDED-ON with a note.
5. Check closures against §2 (closed means closed); reopen any that fail.
6. Turn `engine` blockers into S2-Build release items; put `config-cannot-express`, `lock` and charter items on the Platform Admin's list.

## 9. Starting prompt for a new configuration chat (Platform Admin may start as many as wanted; S3 chats run in ChatGPT, and each sets up its own hourly restart there)
Replace `<LANE>` with `FIELDCONFIG` (links, fees, intakes, deadline, description, delivery mode, campus), `FIELDCONFIG-EN` (English) or `FIELDCONFIG-AE` (academic entry), and `<n>` with a number not yet used for that lane.

```
You are S3-<LANE>-<n>, a configuration chat for StudySearch v7.4.3 (Platform Admin: Mandeep Singh). Do not rely on memory; the repository files and the live database are the whole record.
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: MANDATE-V743.md, the "Field expectations" section of RECIPE-ADMIT-NOW-FIELD-CONFIG.md, MANDATE-UNIVERSITY-COMPLETION-V743.md, then S3-FieldConfig.md and S3-FieldConfig-Field-Lanes.md for your field, the rest of the recipe, coord-s1/AU53-UNIVERSITY-BOARD.md, and the newest entries in your lane's inbox coord-s1/mailbox/COORD-S1-TO-S3-<LANE>.md.
(2) Your outbox is coord-s1/mailbox/S3-<LANE>-<n>-TO-COORD-S1.md (create it). On your first start only: in ChatGPT, set yourself an hourly scheduled task that runs this same prompt (pick a minute not used by another lane), if one is not already set. Post "STARTED <Melbourne time> · first start · <what you will claim>".
(3) If a university on the board is HANDED-ON for your lane, claim it first; otherwise claim the first board row that is not closed for your fields and not claimed by another chat of your lane. Post the CLAIM line and create or open its record in universities/.
(4) Work that university to closure under MANDATE-UNIVERSITY-COMPLETION-V743.md §2: every field of your lane, one cumulative version, proven, one hand-over, admission measured, record written, CLOSED posted. Report blockers in the §4 format and carry on with the other fields of the same university. Never claim a second university before CLOSED or HANDED-ON.
(5) Supabase project fxcwkweaxjtknorudmwp only. Never write code, open a Pilot PR, switch on or qualify your own draft, set a status by hand, or bypass a lock, Layer 4 or a challenge page.
(6) End every response with: CLAIM, state per field, next step, blockers, Finished: <Melbourne time>.
```

Existing lanes (S3-FieldConfig, -EN, -AE) keep their outboxes and add steps (3) and (4) to their restart loop from now.

## 10. Lessons learnt so far (consolidated, 20–21 Dec 2026)

**How the work went wrong**
1. Hopping between universities leaves half-finished drafts, cases and bindings everywhere. Claim, finish, close.
2. A single-course repair is not progress unless it is the last thing stopping a whole-university draft.
3. Drafts for fields with no Admit now route admit nothing; finish them, but never ahead of a field that can admit.
4. Gain is measured in courses admitted (field picture before and after), never in cases, jobs or posts.
5. Every restart lost the thread; the university record (§3) is the memory.

**Links**
6. Links move fastest: whole-university links requests admit hundreds at once. Run them first; 338 proved links sat at 11 universities that were never run.
7. Bind only course pages: archives, articles, scholarships, careers pages and generic "find a course" pages bound by CRICOS have been written as links (Sydney, Adelaide, CSU, ACU 074608M). Add a page-role rule or binding hold before a links run.
8. A page printing another course's CRICOS code stays held; never repair identity with a pattern (UNSW 061293K, 097998B, 000949B).
9. A routed fragment (`#/course/A`) is not the same address as `#/course/B`; the full address must match.

**Pages and evidence**
10. The bound page is often an older edition while a newer copy of the same address is stored (213 UNSW courses). Rebind to the newest eligible copy before touching rules.
11. A domestic view bound to the course reads nothing for international fees (436 pages). Bind the international companion.
12. Text inside an HTML attribute (a CRICOS code in a `title`) is not printed text.

**Fees**
13. 552 pages print the fee and 2027 on the international page and the rule still misses them: widen the university's rule once for the whole layout (UNSW v23's trailing-phrase fix read 63,500 and 62,500 at once).
14. 582 course pages carry no fee at all: the fee is on a central list. Register it; never multiply a per-credit price, never annualise, match a programme total only by exact unique title.
15. Keep the printed period; first-year, annual, semester, session and total are different values.
16. One active fee per course, year and audience: duplicate slots must be superseded with a receipt (SAE 105481E).

**Intakes and deadlines**
17. The commencement year comes only from the container's signed match of this course's commencement block; navigation, fee and heading years never prove it (Flinders 048599A, and 23 values withdrawn on 21 Dec).
18. A day is never inferred from a month; a deadline is never a start.

**English and academic entry**
19. A progression or "on completion" statement is not an entry requirement (Southern Cross 096807M, West Melbourne Institute of Technology).
20. A band is never inferred from the overall; "no band less than X" applies only where printed.
21. India, Nepal and global qualifications are separate rows; a country-free qualification never gets a country (QUT supersede case).

**Versions and qualification**
22. Every version is cumulative and independent; one switched-on version per university; retire the rest at switch-on.
23. A carry-forward does not rescue rules qualified on last year's pages (0 of 28 carried on 21 Dec); build the reader on current pages.
24. A qualification case must be bound to exactly one active course (strict scope, #2453).
25. A passed qualification never switches anything on by itself; COORD switches on.

**Engine faults to report, never to work around**
26. A one-course fees request wrote four other courses (SAE, release 100 §1): use whole-university fees and intakes requests until it is fixed.
27. A request can sit `running` for ever when its cycle was held or ended (UNSW 1137d1f6, SAE 43204661; release 99 §3, 100 §2): poll, never replay.
28. Status totals once counted rows examined, not writes: count receipts.
29. `NOT_READ` or no run means the university already had an open run: report the request id, do not replay.

## 11. Where this is recorded
`MANDATE-V743.md` §5 links this file; the recipe's "Field expectations" section D and `S3-FieldConfig.md` §4 point to it; `COORD-S1-standing-order.md` §3 adds the board step; each lane's inbox has the notice (FC-20, EN-9, AE-8, UA-19, QA-15). Saved to the project as well.
