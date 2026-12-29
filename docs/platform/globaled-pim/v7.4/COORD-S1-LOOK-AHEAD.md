# COORD-S1 look-ahead: restart prompt and method (v7.4.3)
Platform Admin, 27 Dec 2026, 21:44 AEDT: "go through the platform if your idle, verify and validate to find exact issue and prepare and delegate work accordingly. Maybe setup restart prompt for yourself to plan ahead of other chats."

This run does what the :19 (hourly) and :49 (mailbox) COORD-S1 runs do not: it looks for the next problem before a lane meets it. It does not answer mailboxes, unless a line blocks the cutover.

## Before anything
1. Read: `V743-DECISION-AUTHORITY.md` (last five entries), `COORD-S1-LOG.md` (last 40 lines), the last two releases in `COORD-S1-TO-S1-BUILD.md`, `COORD-S1-TO-LANES.md` (last two entries), `INDIA-NEPAL-TEST-CASES.md`, `coord-s1/2026-12-27/AU-GAP-CAUSE.md`, and §Record below.
2. If another COORD-S1 run posted STARTED in the last 20 minutes with no Finished line, read only and write one log line.
3. If the lanes' allowance is short before the cutover, do step A only and stop.

## Pick ONE audit, the first that is not done or is out of date
- **A. Cutover (until it is done):** what the next two steps need, whether each owner has it, and what could stop them (`coord-s1/2026-12-26/CUTOVER-READINESS.md`). Prepare the missing item now.
- **B. The locked test set (41):** measure all 41 live. For each open gap, find the exact cause on the stored copy. A gap with no owner, or no movement for a day, gets one.
- **C. What a counsellor sees:** three courses from the 41, one Indian and one Nepali student, on both feeds, against the stored pages. Fee, start, English, entry, scholarship and saving. A country the university does not take counts as a fault if it is not shown.
- **D. Gaps worth working:** `AU-GAP-CAUSE.md`, largest first, only courses whose own code is printed. Never Torrens. Then New Zealand, then Canada.
- **E. Live values that may be wrong:** one pattern at a time (a total stored as a year, a semester as a year, a default shown as proved, a 2026 price under 2027). Prove it on the course's own copy before calling it wrong.
- **F. After the cutover:** daily watch for 14 days, the rollback triggers, the blind test's sign-in list.

## Rules
- Find the cause on a live example first. State it only if the example shows it; a lead stays a lead.
- Read only, stored copies, container reads at no cost. No capture, setting, switch-on, withdrawal or decision from this run, except what V743-DECISION-AUTHORITY.md already gives COORD-S1.
- Hand over one order per lane: course codes, stored copy, what the page prints, what is wanted, when to stop. Never more than a lane can do in a day; newest order names what it replaces.
- Only what MANDATE-V743 §4 and the 26 Dec 22:44 entry list goes to the Platform Admin, once.
- Never the build confirm, a reader deploy or the cutover. Never act under his sign-in. Never work around a refusal.
- Search the record for the university's name first, so no audit is repeated.

## Finish
One records PR with the `automerge` label, merged and read back. Update §Record. End with three plain lines: what was checked, the exact issue found, who has it.

## Record (newest first)
| When | Audit | Exact issue | Handed to |
|---|---|---|---|
| 30 Dec 03:10 | D | 1,945 courses lack one value only (948 the start, 997 the 2027 fee). Curtin: 75 are bound to the default view while the stored international copy prints their periods and the calendar has the days. About 590 of the fee-only courses are at universities with no 2027 fee published (Torrens, Edith Cowan prints no year, and eight more to prove). RMIT 63 and Melbourne 24 have no fixed start | S3-FieldConfig, S1-UniAdmit, S1-Acceptance |
| 29 Dec 23:10 | C, E | India and Nepal tables held but not shown at Western Australia, ANU, Canberra, Adelaide, Flinders, RMIT; Nepal marks missed on held copies at Charles Darwin, Curtin, Canberra; Canberra rows hold the rank as the mark | S1-Build-2 (443 §1), S3-FieldConfig-AE, S1-Acceptance |
| 28 Dec 23:00 | D | Where the AU gap really is, 9,997 courses at the larger universities. **No link 2,466, of which 2,081 have no 2027 fee and no start either**: mostly not offered, not a missed page (S1-UniAdmit found a page for 47 of 912). **Own course page 6,587: 4,505 (68%) have both.** Of the rest: 734 neither, 650 fee only, 698 start only. **Old editions: 348 links open 2025 or earlier, 256 of those have neither value;** 109 open a 2026 address, 75 with neither | S1-UniAdmit (not offered, 27 links), S3-FieldConfig-2 (old-edition links) |
| 28 Dec 15:15 | C (all 41) | Every test course read live as an Indian and a Nepali student. (1) Three CQU graduate diplomas were counted as having entry wording, but the live row is only "you must meet the following entry requirements": 16 such rows on 2 universities. (2) VU Sydney's two diplomas showed "contact the university" though VU's own country table names 02475D; the table was registered for Melbourne only. (3) CQU's 11 scholarship "yes" marks were wrong: none is open | S1-Acceptance (VU Sydney rows, 16 lead-in rows), S3-FieldConfig-AE (entry wording), S1-Build (351) |
| 28 Dec 11:02 | C | 15 test courses read as an Indian and a Nepali student on both feeds. Fees, starts and entry agree. (1) Federation nursing 117557B shows no IELTS on either feed since its wrong default came down at 00:55; its page prints 7.0 (7, 7, 7, writing 6.5) and one band wording is missing from the settings. (2) 29 scholarships past their closing date still show on 1418 course links: the job that takes them down has been off since 3 Dec. (3) Victoria 077776D (Melbourne) opens the Sydney page | S3-FieldConfig-EN, S1-Acceptance, S1-UniAdmit, S1-Build (345) |
| 28 Dec 07:36 | B | A finished settings draft (VU Sydney/Brisbane starts, FC-134) sat 9 hours with no reviewer; 113431D would be complete with it | S1-Acceptance (review v25), then S1-UniAdmit |
| 28 Dec 02:58 | D | Missing fees stop at the page (none held, or no amount on it), not the settings; 40 links to check and 37 own-page fees not live; a one-course request checks the whole university | S1-UniAdmit, S1-Build, S3-FieldConfig |
| 29 Dec 07:01 | No page | About a third of the missing 2027 fees (1,483 of 4,675) and starts (1,594 of 4,745) are courses with no page we could match; they need a course list lookup, not a reader | S3-FieldConfig-2: Macquarie 99, RMIT 95, QUT 71 |
| 29 Dec 02:59 | Largest gap | Entry requirements: 169 courses at Wollongong (85), Western Australia (45) and Sydney (39) print their own clause and no rule reads them; 118 more print only a general sentence. #2629 was held behind #2637 with no real dependency | S3-FieldConfig-2, -AE, S1-Build 383 |
| 27 Dec 23:05 | A | The fee step really moves four lists; a pointer by university would also switch lists nobody proved; the switch function refuses a second step (release 321) | S1-Build, S1-Acceptance, S2-Build-UI |
| 27 Dec 21:50 | B | 27 of 41 open; causes per course in TEST-SET-LOCKED-41.csv | S3-FieldConfig, -AE, -EN, S1-Build 317, S1-Acceptance |
| 27 Dec 21:50 | D | 87% of missing fees at 14 universities are courses whose code no held page prints | All lanes (AU-GAP-CAUSE.md) |

Signed: COORD-S1

## 30 Dec 2026, 07:00 AEDT · look-ahead (COORD-S1, Platform Admin chat)
1. **The reader image.** Database part live since 04:44, image not deployed at 06:55. Everything in the image waits: India and Nepal marks, entry tables, Bond's fee pages. Only the Platform Admin. Each hour moves the confirm by an hour; Friday holds only if it is out today before noon.
2. **The month ceiling (150).** It stops every fee-list reading through the new route until 1 January: ACU, NIDA, then Central Queensland (58) and UNSW (about 130). Asked since 01:14.
3. **A condition can outlive its reason.** Fifteen passed entry rules waited 7.5 hours for "step 1's watch", which the ceiling keeps open. Search each hour for "after step 1" in orders and lift what does not touch fees.
4. **Sign-off test 1** needs a limited sign-in by 31 December.
5. **The test set has not moved since 28 December.** It is now first in the lanes' order.
Signed: COORD-S1

- 30 Dec 2026, 09:25 AEDT · **20 January 2027:** renew `CLOUDFLARE_READER_API_TOKEN` (expires 29 January 2027; it lapsed unseen on 27 December). Run the read-only preflight after the renewal.
