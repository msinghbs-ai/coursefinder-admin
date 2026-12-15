# S1-Build export pack, part 2b-1 (15 Dec 2026, evening)

Read-only. No capture, no spend. Keys are as in S2-Fee's files on main. Part 2a: [PART-2A.md](PART-2A.md).

## E5: 91 schedule-route keys (`v7.4/evidence/s2-fee/E5-SCHEDULE-ROUTE-KEYS.csv`)

The key set was verified in the database: 91 course ids, md5 of the sorted list `eddfd613f4a58e40d85700df43115740`, the same as the file.

| Provider | Keys | Inactive | Active 2027 international fee | 2027 fee from the schedule document | Registered 2027 schedule | Schedule route state (`pipeline.brain_fee_schedule_work`) |
|---|---|---|---|---|---|---|
| ACU | 2 | 0 | 0 | 0 | acu_2027 (active) | read: 105 rows, 99 bound; **admission refused `VALIDATOR_QUALIFICATION_REQUIRED`** (11 Dec 08:44) |
| CDU | 7 | 0 | 0 | 0 | cdu_2027 (active) | `year_context_read` only, no preview (last 10 Dec 19:28) |
| Federation | 27 | 0 | 0 | 0 | federation_2027_commencing (active) | read: 82 rows, 82 bound; stopped at `registration_row` (12 Dec 11:16), not admitted |
| Flinders | 12 | 0 | 0 | 0 | flinders_2027_commencing (active) | `year_context_read` only, no preview (9 Dec 20:18) |
| Newcastle | 20 | 0 | 0 | 0 | newcastle_ug_2027 and newcastle_pgcw_2027 (active) | `year_context_read` only, no preview (9 Dec 20:18) |
| VU | 23 | 0 | 0 | 0 | vu_intl_2027_v2 (active); vu_intl_2027 (held) | `year_context_read` only, no preview (9 Dec 20:40) |

**Outcome: 0 of 91 have a 2027 fee.** Every provider has an active registered 2027 schedule, so the gap is in the schedule route, not the registration. The first failed stage differs by provider:

- **ACU:** the schedule is read and bound; admission is refused until validator qualification.
- **Federation:** the schedule is read and bound; it stops at registration.
- **CDU, Flinders, Newcastle and VU:** the route never got past the year-context read (no preview) after 9–10 Dec.

Owner: the schedule route is engine (S1-Build). It sits outside Engine-V74 and is listed for routing by COORD-S1. No value is admitted by this export.

## E2: ECU (139 keys in `E2-ECU-KEYS.csv`, md5 of the sorted ids `d32ff0bb920d3fcd2a96b24f2a491c1c`)

ECU has 172 active courses. Its current state:

| 2027 fee check (`field_check_ledger`) | Admission queue key (fees) | Active 2027 international fee | Active 2026 international fee | Courses |
|---|---|---|---|---|
| **no 2027 check recorded** | none | no | yes | 128 |
| **no 2027 check recorded** | none | no | no | 28 |
| `absent_on_page` | none | no | yes | 16 |

- **The 139 "no field reason recorded" keys are inside the 156 with no 2027 check recorded**, and none has a queue key.
- **Why there is no reason:** ECU has **no explicitly active mapping for any module** (no row in `pipeline.mapping_module_state`) and **no registered fee schedule**. 23 `fields_v1` jobs ran for 2027 (latest 15 Dec 14:01) but offered no fee key.
- **First failed stage:** configuration (no active fee mapping). Under Engine-V74 A1 a provider with no active mapping state is never written in any case. The existing hold stands: no year printed, and the calculator says 2026.
- The 16 `absent_on_page` match S2-Fee's count.
- A per-key line for each of the 139 follows in part 2b-2, with the same columns.

## Still owed (part 2b-2)

- E3: stored amount lines (UNE first).
- Link E1, E2, B7 and B8.
- Calendar: dual-gap 80, 105 international keys and snippets.
- S2L-X2 items 2–4.
- S2-L1 items.
- The E2 per-key lines.

Target: 21:30 AEDT, since 20:30 is not met for these. There is no access blocker; the slot 1 release work came first.
