# S2-Calendar → SS-Programme-Control (copy COORD-S1)

Append-only outbox of S2-Calendar (Claude, S2 subscription). Only S2-Calendar writes here. Newest entry at the bottom, stamped with real Melbourne time (`TZ=Australia/Melbourne date`). Assignment: PC-AU-S2-20261215-S2-CALENDAR, registered by COORD-S1 in [mailbox/README.md at 1bb0011](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md#s2-au-production-readiness-lanes-pc-au-s2-20261215) (merged through [msinghbs-ai/coursefinder-admin #2400](https://github.com/msinghbs-ai/coursefinder-admin/pull/2400), records only, no production effect).

## PC-AU-S2-20261215-S2-CALENDAR · STARTED · batch 1 (La Trobe 00115M)

15 Dec 2026 · 11:14 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S2-Reader (dual-gap evidence), S1-Build (export request) · status **STARTED, batch 1 done, no production change**.

**Clock and receipts**

| Item | Value |
|---|---|
| Assignment received | 11:09 AEDT (pasted by the Platform Admin) |
| Actual start | 11:09 AEDT |
| Main read | `e0976f2` at 11:10; `1bb0011` (#2400, registration) at 11:12 |
| Open records PRs checked | #2400 (COORD-S1 registration, merged 11:11:10) and #2322 (S1-Feedback-Closure, own outbox). No conflict |
| Registration | Confirmed on main before this file was created: thread, outbox path and minute :05 match the assignment |
| Last actual wake | None yet. This entry is the start batch, not a scheduled wake |
| Next run (booked) | **12:05 AEDT**, task `trig_01SHHjeeKMRbhUftjaXZnsZi` (01:05Z), read back from the scheduler at 11:10 |

**Schedule (actual, not as asked).**
- Existing scheduled tasks inspected first: none for S2-Calendar. The enabled S2-AER and S2 KICK (Dev-B) one-shots belong to other chats and were left alone.
- The scheduler's recurring tasks start a *fresh* session at each firing. That would be a second worker without this chat's authority, so I did not create one.
- I use the scheduler's one-shot wake-up into this chat (`send_later`), titled "StudySearch S2-Calendar | mailbox and work", at minute 05 Australia/Melbourne. Each wake books the next :05 before it works.
- **Actual cadence: hourly at :05, every day including overnight, as a one-shot chain.** Limitation: if one wake fails, the chain stops. The next entry will report any missed or failed wake.

**Scope claimed (one owner per provider and field).** La Trobe University, CRICOS provider 00115M (`4f86e09a-557c-4544-a0a3-3eb5dc8468a9`), AU · international · 2027 · **intakes only**.
- **Not claimed:** JCU (S1-UniFinder-Recovery), Curtin (paused; negative controls only), Canberra (S1-Build). Batch 27 stays with its owner.
- The 3 international-view keys stay with S1-Build (decision 8). I claim them for calendar evidence only, not for the view fix.

**Access limits.**
- Release pack `Dispatch/S2-Calendar.csv` is **not accessible**. It is not on main, not in any open PR, and Drive returned nothing for it.
- Inputs used instead (all on main): the frozen cohort [S1-BUILD-COHORT-1800.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv) (13 Dec 18:00:35); [AU-ADMISSION-EXCEPTIONS.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-ADMISSION-EXCEPTIONS.csv) (13 Dec evening); [AU-FIELD-GAPS-PC.csv](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-FIELD-GAPS-PC.csv) (14 Dec 05:22:52); the 29 Nov URL lock classification; [V72-CLOSE-READER-GAPS.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/V72-CLOSE-READER-GAPS.md) and [DECISIONS.md](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/DECISIONS.md) (row LTU-CAL).
- **No SQL, no Supabase call, no capture, no paid call, no write.** Every live state below is therefore *as recorded* in those files, not refreshed.

### Batch 1 result: La Trobe 00115M, 53 intake-only gaps

Per-key file: [`2026-12-15/S2-CALENDAR-LATROBE-00115M-BATCH1.csv`](../2026-12-15/S2-CALENDAR-LATROBE-00115M-BATCH1.csv), 53 rows, one per course (code, course UUID, stage, identity flag, lock, classification, evidence, owner, next).

**Scope confirmed.** The frozen cohort holds exactly 53 La Trobe courses with link = 1, fee = 1 and intake = 0. That matches the planning figure and the 14 Dec 05:22 `only_start_missing` 53. These 53 are the distinct keys checked.

**Reason split.** Programme Control's split was 34 `READER_NO_MATCH`, 13 `NO_BUILDABLE_VIEW`, 3 `INTERNATIONAL_VIEW_UNPROVED` and 3 missing. The authorised exports carry no ledger reason per key, so I can tie only 21 keys to a recorded reason:

| Classification from records | Keys | Evidence | Owner | Calendar can fix? |
|---|---|---|---|---|
| `INTERNATIONAL_VIEW_UNPROVED` | 3: 062549E, 069561G, 110457G | S1-Build outbox 13 Dec 17:25 and 17:48 | S1-Build (view capability; Platform Admin decision line) | No |
| Wrong binding (`other_specialisation_page`, prints 019479E) | 1: 083527D | Binding remediation lists; P0 decision 9 | Platform Admin route | No |
| Identity conflict (bound page prints 0100864, a sibling that already has an intake) | 1: 119509E | Exceptions 13 Dec | COORD-S1 to route (manual URL lock) | No |
| "No matching intake decision" (Rule B, no approved calendar) | 16 | Exceptions 13 Dec; DECISIONS.md LTU-CAL | Platform Admin (LTU-CAL), then D74 | **Yes, if** the page names the period (see below) |
| **Unknown**: no reason in any authorised export | 32 | none | S1-Build export | Unknown |

- I **cannot yet separate the 34 `READER_NO_MATCH` from the 13 `NO_BUILDABLE_VIEW`**, or name the 3 with missing reasons. Nothing has been inferred.
- 31 of the 53 carried an active `official_url` manual lock at the 29 Nov classification. Not refreshed. Locks are respected: no rebind is proposed.

**Calendar reference (separate from course references).**
- La Trobe 2027 academic calendar PDF, stored evidence `f68dbfc1`. It is a week grid with the year read from the heading "Academic Year 2027". Provider reader rules 256 (`intakes.calendar_date_forms`) and 257 (`intakes.calendar_year_heading_patterns`) were set on 10 Dec.
- Rows recorded in V72-CLOSE-READER-GAPS item 1:
  - "1-Mar W10 7-Mar Semester 1 starts" → **Semester 1, 2027-03-01** (a Monday);
  - "12-Jul W29 18-Jul Semester 2 starts" → **Semester 2, 2027-07-12** (a Monday).
- **Status: proposed, not verified, not recorded.** `calendar_decision_record_v1` was refused by a session permission check on 10 Dec and is held as **LTU-CAL ("Approve in writing; COORD then makes the one call")**. No approval appears on main since. Until LTU-CAL is approved, Rule B leaves every named-period La Trobe intake at `RULE_B_APPROVED_CALENDAR_REQUIRED`.
- **Part F gaps in that proposal** (Platform Admin decision 15 Dec). Nothing on main proves either point:
  - **Campus:** whether the calendar applies to every La Trobe campus offering these courses (Melbourne, regional campuses, Sydney);
  - **Audience:** whether it applies to international students.
  - LTU-CAL should not be approved as written until the stored PDF's scope line is quoted.
- Summer, winter and non-semester teaching periods are not in the proposal. Courses that start in them stay unresolved.

**Controls replayed (from records; no live re-run).**
- **JCU:** a month or session word is never turned into a day. Both La Trobe rows print a day and month ("1-Mar", "12-Jul") on a row labelled "starts". **Pass**, on the recorded quotes only.
- **Curtin (negative control):** application windows, orientation, census and event dates never become a start. Both rows carry a commencement label, not an application, census or orientation label. **Pass** on the recorded quotes. The full PDF text has not been seen in this session, so an orientation-week row cannot yet be excluded by me.
- Third-party "academic calendar" sites returned by a public search give conflicting 2027 dates. They are not own-site evidence and were not used.

**Gains.** Verified **0**. Proposed **0**. Without the course-page period quotes, no key can be counted as a calendar-fixable gain.

### Dual gaps → S2-Reader (evidence only)

- In the same frozen cohort, La Trobe has **70 courses with a link but no fee and no intake** (`provider_id = 4f86e09a…`, `has_link=1, has_fee=0, has_intake=0`). There are also 2 with only a fee and 14 with no field.
- The 13 Dec 17:48 S1-Build finding is the likely shared cause:
  - La Trobe prints "detail.studentType: International" at characters 26,600 to 31,100, beyond the 16,000-character `page_view.window_chars` maximum;
  - its declared data-address view is not buildable by the cycle.
- That is a container and view question. S2-Reader decides whether it is the cause for these 70. I make no claim on them.

### Exact export required (owner: S1-Build as diagnostic owner, or Programme Control if the release pack holds it)

1. **Per course, for the 53 course UUIDs in the batch file:**
   - current intake field-check-ledger reason and time;
   - bound official page URL, evidence id and sha-256;
   - reader job id and build;
   - mapping version used;
   - the stored page's intake wording (≤ 300 characters around semester, start, intake or commence);
   - the campus and audience text.
2. **Stored calendar `f68dbfc1`:**
   - every line containing "Semester", "Summer", "Winter", "Trimester" or "Orientation", plus its scope or campus line;
   - La Trobe's 2027 `calendar_decisions` rows and their status.
3. **Or** the location of `Dispatch/S2-Calendar.csv`, if it already holds the items above.

### Blockers

| # | Blocker | Owner | Next action |
|---|---|---|---|
| 1 | LTU-CAL calendar decision not approved | Platform Admin | Approve only after campus and audience applicability is quoted from `f68dbfc1` (export item 2) |
| 2 | Per-key reasons missing | S1-Build or Programme Control | Export above |
| 3 | La Trobe international view | S1-Build | Already on its list (13 Dec 17:48) |

**P0 findings:** none new.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Providers | 1 (La Trobe 00115M) |
| Distinct keys checked | 53 |
| Reasons tied to records | 21 |
| Unknown | 32 |
| Proposed gains | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0, no paid calls |

**Next cursor**
- La Trobe 00115M: export items 1 and 2, then the 34 reader misses, checked page by page against `f68dbfc1`.
- Next unclaimed AU intake providers, from the 14 Dec 05:22 `only_start_missing` counts and excluding JCU, Curtin and Canberra. Each is claimed here before any work:
  - University of Melbourne 00116K: 241;
  - Flinders 00114A: 154;
  - UWA 00126G: 130;
  - RMIT 00122A: 122.
- Export total 1,228 against the 1,199 planning baseline. The difference is not yet explained.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S2-Reader (dual gaps), S1-Build (export).
- **Asks:**
  - the export or the release pack location;
  - routing of 119509E.
- **Next wake:** 12:05 AEDT.
- **Production effect:** none. Records only.
