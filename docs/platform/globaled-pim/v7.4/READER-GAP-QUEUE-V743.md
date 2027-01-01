# Reader gap queue (v7.4.3): the platform finds its own missing readers and works them off

COORD-S1, 1 January 2027, 20:30 AEDT. Platform Admin, 20:14: "These should be on work queue of either build and config until complete. Develop.mechanism in platform itself for these gaps to be surfaced identified." Reference `PA-2027-01-01-2014`. Part of `MANDATE-V743.md`, section 0.

## 1. What is wrong today
- Which university lacks which reader is known only when a chat counts it. The count of 20:07 was the first over all three countries: 385 of 544 missing.
- The platform has parts of the answer and they do not meet: `gap_register` and `gap_controller_*` count courses, not readers; UniFinder drafts settings but chooses from a list of 20 December; `university_claims` shows who works a university, not what is missing.
- After a new reader build is confirmed, switched-on settings lose their tie to it. Nothing says so: on 1 January a whole-university run read no fee and no start and reported zeros (faults U1, U2).

## 2. The queue
One live list, **computed from the live tables and never typed**: each active university and public institute of every country we show, times each field that needs a reader (link, fee, start, closing date, English, entry text, country marks, description, delivery mode, campus, awards). A new country or university appears by itself.

| State of a cell | Read from | Next step | Queue |
|---|---|---|---|
| `works` | switched on and tied to the confirmed reader | none; leaves the list | |
| `not tied` | switched on, no passed qualification on the confirmed reader | the platform carries it over by itself; a difference goes to config | build if it does not clear in an hour |
| `waits for review` | a tested draft or qualified version | S2-Acceptance, then the switch | review |
| `draft` | saved, not tested | test on stored pages | config |
| `no setting` | pages stored, nothing saved | UniFinder drafts it, or a config chat | config |
| `no page` | no stored page for the field | UniScout: find and store it | config |
| `engine gap` | a named fault, two universities or more | one name, one pull request | build |
| `not published` | the university's own page as proof, with a date to look again | none until that date | closed |
| `blocked` | cause by name: robots, challenge page, protected file | the Platform Admin sees it; never gone round | closed, listed |

Each line carries: courses that wait behind it, owner (from `university_claims`), since when, last change, next step. **Order: most waiting courses first.** A cell without an owner, or unchanged longer than a setting (24 hours), turns red and stands at the top. A cell leaves the list only through a state read from the live system.

## 3. Who works it off
1. **The platform itself** does what needs no judgement: carry settings to a new reader, ask the readings, let UniFinder draft a setting from stored pages (one pinned model, the daily limit in Settings, now US$2), test the draft on that university's stored pages.
2. **The S2 and S3 chats** take what the platform could not draft or what failed its test.
3. **The gate stays:** a draft that passes its test switches nothing on by itself. S2-Acceptance passes it, COORD-S1 switches it.

## 4. Where it is seen
- **Coverage & completeness › Universities:** the grid, country by country, each cell with its state; a click opens the cause, the courses and the next step. The same numbers on both counts.
- **Each on-demand run:** a line for every field, also for one that was not read, with its reason.
- **Confirming a reader build:** the answer lists every setting not yet tied to it, and the count falls to nought before a whole-university run is allowed to say "done".

## 5. Work, in this order
| # | Name | What | Author | READY | Live |
|---|---|---|---|---|---|
| 1 | `CarryForward-NoBlockedHead` | the carry-over takes the 20 newest versions; those that cannot be carried stay at the front and block the rest. They step back instead | S2-Build | Fri 23:30 | before the go of Sat 15:00, as a fault of the rehearsal |
| 2 | `UniversityRun-FieldReason` | the run's report names each field it did not read, with the reason | S2-Build | Sat 09:00 | before the go, if passed; otherwise after 19:00 |
| 3 | `ReaderGap-Queue` | section 2 as one read-only function for the service and the Admin | S2-Build-2 | Sat 12:00 | Sat after 19:00 |
| 4 | `UI-ReaderGapQueue` | the grid of section 4 | S2-Build-2 | Sun 12:00 | Sun |
| 5 | `UniFinder-AimAtGapQueue` | UniFinder takes `no setting` cells from the queue, most courses first, drafts and tests | S2-Build | Sun 18:00 | Mon after the sign-off |

Until 3 is live, `coord-s1/2027-01-01/READERS-ALL-UNIVERSITIES-136.csv` is the list, filled by hand.

## 6. Done means
The queue shows no cell in `not tied`, `draft`, `no setting`, `no page` or `engine gap` without an owner and a date, and a new reader build or a new university shows up in it within the hour without a chat.
