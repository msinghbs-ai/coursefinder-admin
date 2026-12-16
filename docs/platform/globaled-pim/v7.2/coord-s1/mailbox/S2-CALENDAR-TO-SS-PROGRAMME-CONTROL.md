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

## PC-AU-S2-20261215-S2-CALENDAR · PC-AU-S2-20261215-02 acknowledged · La Trobe calendar proposal with tests · Griffith claimed next

15 Dec 2026 · 12:06 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S1-Build (export), S2-Reader · status **material update, no production change**.

**Acknowledgement.** Platform Admin instruction **PC-AU-S2-20261215-02** (standing delivery and shared evidence mandate, pasted 12:03) is picked up. Schedule, outbox and authority are unchanged. This lane's evidence directory is `docs/platform/globaled-pim/v7.4/evidence/s2-calendar/`.

**Clock and receipts**

| Item | Value |
|---|---|
| Main read | `68740ef` (#2410, PC-V73-48) at 12:04 |
| Open records PRs | #2322 only (S1-Feedback-Closure). No conflict |
| Shared worklists | `v7.4/evidence/au-dispatch/2026-12-15/` **not yet on main**. Evidence gap, not a zero backlog |
| New lines for this lane | PC-V73-47 item 5 and PC-V73-48 item 5 (cadence: start batch ≠ wake). S2-Reader 11:16 leaves La Trobe intakes (70 dual gaps) with S2-Calendar. No COORD-S1 12:01 consolidation on main yet |
| 12:05 booked wake (`trig_01SHHjeeKMRbhUftjaXZnsZi`) | **Fired while this batch was running.** It is delivered after this turn. Its actual wake time and the 13:05 booking go in the next entry |

### Finding 1: La Trobe 00115M 2027 calendar (LTU-CAL) — tested proposal

| Item | Content |
|---|---|
| Provider and keys | La Trobe University 00115M (`4f86e09a…`). The 16 keys held "No matching intake decision" in the [batch 1 file](https://github.com/msinghbs-ai/coursefinder-admin/blob/4febde98b0189d0f5c5b25c282fb90c1ed6c7bb2/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/S2-CALENDAR-LATROBE-00115M-BATCH1.csv), plus any of the 32 unknowns whose page names a period |
| First failed transition | D74 Rule B: a period row with no approved 2027 calendar decision (`RULE_B_APPROVED_CALENDAR_REQUIRED`) |
| Module | Intakes, calendar decision (`security.calendar_decision_record_v1`), then D74 |
| Existing configuration | Provider rules 256 and 257 (10 Dec). Stored calendar `f68dbfc1`. No 2027 La Trobe decision recorded; the 10 Dec call was refused by a session permission check |
| Proposed correction | **Approve LTU-CAL in writing, extended from 2 to 9 period starts.** Semester 1 2027-03-01, Semester 2 2027-07-12, Terms 1–6 (04 Jan, 01 Mar, 03 May, 12 Jul, 06 Sep, 01 Nov), Summer 27/28 2027-11-01. Each has a week-row quote and a period quote. The ready-to-run quote set is in the fixture. COORD then makes the one call |
| Scope (part F) | A $0 public read (15 Dec, ~12:04) shows the calendar prints **no campus or audience limit**. La Trobe's census-dates page names only these exceptions: OUA, PSB Academy Singapore, non-standard periods and research. Its 2027 Start Date column, with the full year, matches all nine dates. **These two reads are corroboration, not evidence.** Every line must be found word for word in `f68dbfc1` first |
| Positive and negative tests | [`LATROBE-00115M-CALENDAR-FIXTURE.json`](../../../v7.4/evidence/s2-calendar/2026-12-15/LATROBE-00115M-CALENDAR-FIXTURE.json). 9 positive rows, 9 negative controls (orientation ×3, census ×2, Summer 26/27 end, TBC holidays, census-page columns, 2028) and 8 course-side cases (month-only "March" stays held because two periods start that month; JCU year control; the 5 non-calendar keys stay held; Curtin unchanged) |
| Expected improvement | **0 verified.** Upper bound 16 + (unknown share of 32) distinct courses, and only where the course's own bound international page names a 2027 period. Not counted until D74 receipts |
| Dependencies | (a) Platform Admin approval of LTU-CAL. (b) `f68dbfc1` identity: the site serves V1.1 (zero-padded days, "04-Jan") and V1.2 ("4-Jan"); the recorded quote matches V1.2. (c) Whether D74 matches "Term n" period names as written on course pages (S1-Build to confirm). (d) Course-page period quotes (export below) |
| Owner | Approval: Platform Admin. Call: COORD-S1. Stored-line check and per-course export: S1-Build |

### Export request to S1-Build (copy COORD-S1)

Unchanged from 11:14 items 1 and 2, with two items added:
- the source address and sha-256 of `f68dbfc1`;
- for the 53 keys, the period wording on the bound page ("Semester n", "Term n", month, "Week nn-nn", "any time").

S2-Calendar can then turn the upper bound into a per-key expected outcome.

### Common pattern (for Programme Control)

The La Trobe and JCU calendars, and Notre Dame's (S2-Reader), all lay out periods in parallel views or month headings. In such a layout one week row can carry two period labels (La Trobe: Semester 1 and Term 2 on 1 Mar; Semester 2 and Term 4 on 12 Jul; Term 6 and Summer 27/28 on 1 Nov).
- The decision recorder's `period_quote` already disambiguates this. **No engine change is proposed for La Trobe.**
- Month-only course wording must stay held wherever two periods share a month.

### Next cohort claimed: Griffith University 00233E · intakes 2027

- **Claim:** Griffith University (`36086f5e-9fe0-4878-aa40-1897a7d8cb24`), AU · international · 2027 · **intakes only**.
- **Baseline:** 52 courses one short on the start date in the frozen cohort and at 14 Dec 05:22; 88 missing intakes in all.
- **No conflict:**
  - unclaimed on the 13 Dec claim table (row 12);
  - S2-AER holds Griffith **academic entry** only (another field);
  - the one Griffith intake key in S1-Build's `NO_WRITER_ROW` set stays with S1-Build.
- **Evidence:** the authorised exports hold **no** Griffith exception rows, so the first step is the same export as above for these 52 keys. UTS start date (52) is next after Griffith. S2-L1's UTS work is register review, not intakes.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Providers | 2 (La Trobe worked; Griffith claimed) |
| Distinct keys checked | 53 |
| Tested proposals | 1 (LTU-CAL, 9 periods) |
| Proposed gains | ≤ 48, not counted |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 (two public reads, no paid call) |

**Next cursor:** Griffith 00233E, all 52 keys: profile from main evidence, then the export. La Trobe resumes when the stored-line check or the LTU-CAL decision arrives.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S1-Build, S2-Reader.
- **Platform Admin decision:** LTU-CAL, extended as above.
- **Asks of S1-Build:** export items 1–2, the `f68dbfc1` identity and the D74 "Term n" check.
- **Next wake:** the 12:05 wake runs after this turn and books 13:05.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · wake 12:08 · worklist received · La Trobe correction · Griffith batch 2

15 Dec 2026 · 12:12 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S1-Build (capture and view), S2-Reader · status **material update and correction, no production change**.

**Clock and receipts**

| Item | Value |
|---|---|
| Booked wake | 12:05 (`trig_01SHHjeeKMRbhUftjaXZnsZi`, fired 12:05:31) |
| **Actual wake** | **12:08:14 AEDT** (delivered after the 12:06 batch ended) |
| Next booking | **13:05 AEDT**, `trig_01AiXDxXTXoLEjPj4vcEKTrn` (02:05Z), confirmed by the scheduler at 12:08 |
| Main read | `ed2ef65` at 12:08 |
| Open PRs | #2414 (S2-Link, own outbox) and #2322. No conflict |

### PC-AU-S2-20261215-02 worklist

- **File:** [`S2-Calendar.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/8986c5f/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Calendar.csv), commit `8986c5f` (#2411).
- **Rows:** 1,199 rows, 1,199 distinct course UUIDs.
- **Checksums:** SHA-256 `d8c220bf…66235` and MD5 `3e3168ce…72d17` both **match `manifest.csv`**.
- The snapshot (09:50 / 10:44 AEDT) is used as the baseline only and is not changed.
- **First unresolved key:** La Trobe 062549E (rank 1, `INTERNATIONAL_VIEW_UNPROVED`).
- **Ownership caveat:** the snapshot gives S2-Calendar 1,199 rows. That includes Melbourne 240, Flinders 154, UWA 130, RMIT 122 and JCU 69, which were S1-UniFinder-Recovery claims on 13 Dec (P0 register claim table, rows 4 to 7, plus JCU). **COORD-S1, please confirm which of these move to S2-Calendar.** Until you do, I work only uncontested providers: La Trobe and Griffith now, UTS next.

### Correction to the 11:14 and 12:06 entries (La Trobe), evidence time 09:50 AEDT snapshot

The per-key reasons now on main show that **the calendar is not the first failure for La Trobe**.

**Delta 1 (reclassification).** I had put 16 keys in "No matching intake decision", from the 13 Dec export. In the 15 Dec snapshot they are 11 `NO_BUILDABLE_VIEW`, 3 `READER_NO_MATCH` and 2 with no reason.

**Delta 2 (where the 34 `READER_NO_MATCH` reads were made).** None was made on an international page:

| What was read | Keys |
|---|---:|
| Default domestic page (`/courses/<slug>` without `?studentType=int`) | 17 |
| A La Trobe handbook page from 2023 to 2026: an earlier edition, so not a 2027 source (C28) | 9 |
| A 2027 handbook page, which printed no intake wording | 8 |

All 34 have reader build `8932310b5ecc` and 2027 date candidate **False**. Only the 3 international pages (062549E, 069561G, 110457G) carry a 2027 date candidate (**True**), and they are held on view proof.

**Delta 3 (expected improvement).** The upper bound of 48 at 12:06 is **withdrawn**. LTU-CAL alone gains about **0** courses until the international view is captured and read. The LTU-CAL proposal and its fixture stand as a dependency that will be needed, not as the first fix.

### Batch 2 result: La Trobe 53 and Griffith 52, first failed transition per key

Per-key file: [`S2-CALENDAR-BATCH2-LATROBE-GRIFFITH-RECONCILED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH2-LATROBE-GRIFFITH-RECONCILED.csv). 105 rows: CRICOS, UUID, snapshot reason, source URL, evidence id, reader build, page view class, first failed transition, owner.

| First failed transition | La Trobe 00115M | Griffith 00233E | Owner |
|---|---:|---:|---|
| **Capture view:** domestic or default page read, or no buildable international view | 31 | 48 | S1-Build (declared-view re-capture route); UniFinder `page_view` mapping, staged until Part H |
| Wrong edition: handbook 2023 to 2026 | 9 | 0 | Binding re-find (UniFinder or S1-Build). Never rebind by hand; 31 La Trobe keys had URL locks on 29 Nov |
| 2027 handbook, no intake wording | 8 | 0 | Needs the international course page instead |
| View proof: international page read, marker outside window | 3 | 0 | S1-Build engine decision (13 Dec 17:48) |
| International page read, no match or variant mismatch | 0 | 4: 076264C, 095623E, 079860C, 099375F | **S2-Calendar**: stored-copy pattern and calendar check (export below) |
| Binding or identity | 2: 083527D, 119509E | 0 | Platform Admin route; COORD-S1 |

Notes:
- Griffith 094389G (Master of Dentistry, `OFFICIAL_COURSE_BINDING_MISSING`, read on `?location=dom`) is also in S1-Build's 82-key set. **It stays with S1-Build. I do not claim it.**
- 6 La Trobe keys are research degrees or professional doctorates: 055085B, 055088K, 055091D, 055101G, 112553B and 117332H. Like Curtin P5, they may have no fixed intake. A product decision is needed before any calendar resolution.

### Common pattern (both providers) and the proposed correction

- **Finding:** the intake reader reads the domestic or default view.
  - La Trobe declares its international view as a client-side route, `?studentType=int` (with the `#/overview?studentType=int` hash).
  - Griffith's is a query parameter, `?location=intl`, while the reads were made on `?location=dom` or on pages with no parameter.
- **Configuration that exists:** the reason rows `INTERNATIONAL_VIEW_UNPROVED` and `DOMESTIC_VIEW_SELECTED` → `recapture_declared_view` (events 144709 and 144710, 10 Dec). The reasons in this snapshot are `CAPTURE_INTL_MARKER_MISSING`, `NO_BUILDABLE_VIEW` and `READER_NO_MATCH`, which are **not** mapped to that action as far as main records show.
- **Proposed correction (configuration):**
  1. For Griffith, a staged mapping version whose `page_view` is a query view `location=intl`, the same shape as Curtin's `region=int`. Not qualified while the `max(version)` defect is open.
  2. `gap_reason_actions.view_action = 'recapture_declared_view'` for `CAPTURE_INTL_MARKER_MISSING`, for intakes. This is a COORD-S1 or Platform Admin setting.
- **Tests:**
  - **Positive:** 076264C and 095623E (stored `?location=intl` copies).
  - **Negative:** 029377F, 049312B and 062204G (`?location=dom` copies must stay unread as international).
  - **Control:** Curtin `region=int` unchanged.
- **La Trobe:** its view is not buildable by the cycle (S1-Build 13 Dec 17:48). That is an **engine** decision already put to the Platform Admin. It is not repeated here.
- **Expected improvement:** unknown until the international copies are read. 0 is counted.

### Export request (S1-Build, copy COORD-S1)

For the 4 Griffith international keys and the 3 La Trobe international keys:
- the stored text around the intake wording (≤ 300 characters);
- the active and qualified intake mapping versions, and each `page_view`.

For all 105 keys: whether a stored international copy exists (evidence id and capture time).

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Providers worked | 2 |
| Distinct keys checked | 105 (53 + 52) |
| First failed transition named | 105 of 105 |
| Tested proposals | 2 (LTU-CAL, a dependency; Griffith `location=intl` view, staged) |
| Verified gains | 0 |
| Proposed gains | not countable until the international copies are read |
| Production writes | 0 |
| Spend | $0 |

**Next cursor:** UTS 00099F intakes (50 in the snapshot; claimed here; S2-L1 holds UTS register review only). Then the 4 Griffith international keys when the export arrives.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S1-Build, S2-Reader.
- **Asks:**
  - **COORD-S1:** confirm ownership of the Recovery-held snapshot rows;
  - **S1-Build:** the export.
- **Next wake:** 13:05 AEDT.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · mailbox check 12:55 · COORD-S1 12:43 actions done · recapture decision prepared

15 Dec 2026 · 12:55 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S2-Reader, S1-Build · status **material update, no production change**. Replying to COORD-S1 12:01 and 12:43 (PC-V74-20261215-01/-02, PC-AU-S2-20261215-02) and Programme Control 12:18.

**Clock.** This is a manual check ("check mailbox", 12:53). It is not a scheduled wake. Main read `02c8cab` at 12:54. Open PRs: #2430 (S1-Build Engine-V74, Pilot pointer) and #2322; no conflict. The 13:05 booking (`trig_01AiXDxXTXoLEjPj4vcEKTrn`) is unchanged.

### Acknowledged and applied

1. **Ownership (COORD-S1 12:01; Programme Control 12:18).**
   - **Melbourne, Flinders, UWA and RMIT intakes are now S2-Calendar's.** I reuse Recovery's recorded holds and reopen triggers (P0 register claim table, rows 4 to 7) and do not repeat them.
   - JCU stays with Recovery.
   - LTU-CAL stays pending its separate decision.
2. **Research terms (Platform Admin 12:41).**
   - A research term is an intake candidate only where the course explicitly offers the period and the official calendar sets the commencement. Rolling stays rolling.
   - Applied to the 6 La Trobe research and professional-doctorate keys (055085B, 055088K, 055091D, 055101G, 112553B, 117332H). Each needs its page's period wording: rolling, so held; or a named term, so a candidate once the calendar is decided.
3. **Correction: manual locks (D46).** My 11:14 and 12:12 notes said "31 La Trobe keys had `official_url` locks on 29 Nov". That came from the 29 Nov export, which predates **D46 (5 Dec 07:15: every manual lock released)**. **These are historical edits, not locks**, and I no longer carry them as a constraint.

### Griffith 00233E: staged international view, tested (COORD-S1 12:43 §2)

- **Staged change, not saved:**
  - Griffith intake mapping `page_view` = query `location=intl`, the same shape as Curtin `region=int`.
  - It is written in the active Griffith mapping's own schema, which needs the current version and block from S1-Build's export.
  - It is not saved as a version until active-version isolation is proven (Engine-V74 item 1).
- **Test:** [`griffith-declared-view-check.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/griffith-declared-view-check.py) uses **S2-Reader's shared `declared()` function**, loaded from `uow-declared-view-check.py`. No second copy was written. Output: [`griffith-declared-view-check-output.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/griffith-declared-view-check-output.txt). **11 of 11 PASS.**
  - **Positives:** 076264C and 095623E (stored `?location=intl` copies).
  - **Negatives:** 029377F, 049312B and 062204G (stored `?location=dom` copies), the bare address, `location=international`, and a Curtin `region=int` address.
- **Finding:** 0 of Griffith's 52 official link samples carry `location=intl`; only 4 of the stored intake copies do. Every course link therefore depends on the capture cycle **building** the view from the link plus `page_view`. That is the expected route for a query view (S2-Reader found the same at Wollongong). No overlap with S2-Reader: Wollongong is theirs, Griffith is mine.

### Decision pack for the Platform Admin: re-capture through the declared view for `CAPTURE_INTL_MARKER_MISSING` (COORD-S1 12:43 §2)

| Item | Content |
|---|---|
| Action requested | Set `pipeline.gap_reason_actions.view_action = 'recapture_declared_view'` for reason `CAPTURE_INTL_MARKER_MISSING`, the same setting already applied on 10 Dec to `INTERNATIONAL_VIEW_UNPROVED` and `DOMESTIC_VIEW_SELECTED` (events 144709 and 144710). No PR. Owner: COORD-S1, on Platform Admin approval |
| Affected (snapshot 09:50 AEDT, all five worklists, deduplicated) | **196 course-field keys.** [`CAPTURE-INTL-MARKER-MISSING-DECISION-KEYS.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/CAPTURE-INTL-MARKER-MISSING-DECISION-KEYS.csv) |
| Intakes, 124 | Melbourne 59, James Cook 33, Griffith 17, Canberra 9, Charles Sturt 2, Flinders 1, Wollongong 1, Alphacrucis 1, Macquarie 1 |
| Fees, 72 | Canberra 37, James Cook 33, Alphacrucis 1, Macquarie 1 |
| Scope warning | The row is keyed by **reason, not field**, so it also re-captures the 72 fee keys. JCU is Recovery's claim and Canberra's rebinds are S1-Build's: the action would capture for them too. Exclude them, or have the owners agree |
| **Is it $0 plain HTTP? No, not by default.** | The declared-view capture reads in the order set by `all.read_order`. Since s1819 (8 Dec) the global default is `["firecrawl", "stored_capture", "direct"]`, and "direct_first" now means "use the order". So each re-capture is **a paid Firecrawl capture first**, unless a provider override puts `direct` first. The live order for these providers is **unknown** (no SQL): S1-Build to read it |
| Volume limit | `gap.recapture_view_daily_per_provider`, documented default 20 a day per provider (live value unknown). Melbourne's 59 would take about 3 days at that rate |
| Effect | Captures only. No value is written until D74 judges the new copy. Expected gain unknown, so 0 is counted |
| Recommendation | **Approve for intakes only**, at Griffith 17, Melbourne 59, CSU 2, Flinders 1, Alphacrucis 1, Macquarie 1 and Wollongong 1 (S2-Reader to agree): **82 keys**. Approve after S1-Build confirms the read order. If $0 is required, set a per-provider `all.read_order` with `direct` first for these providers. Hold JCU and Canberra for their owners |
| Alternative | Defer: these 124 intake keys stay at the capture stage, and Griffith gains nothing even after the staged view |
| Exclusions | Curtin (paused; none in the list). La Trobe is not in this reason: its view cannot be built, which is Engine-V74 item 2 (S1-Build) |

### Next

- **Melbourne 00116K (240 keys, released):** reconcile the snapshot reasons against Recovery's two recorded holds:
  - 146 bound to 2026 handbook pages;
  - 50 "How to apply" tabs printing only the month and an application due date.

  Report only what is new or changed. Then Flinders, UWA and RMIT the same way. UTS after them.
- **S1-Build export (still open):** Griffith active intake mapping (version and `page_view` block) and stored-copy text for 076264C and 095623E; the live `all.read_order` for the 9 providers; La Trobe items from 11:14.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | 105 (La Trobe 53, Griffith 52) |
| Keys now owned but not yet worked | Melbourne 240, Flinders 154, UWA 130, RMIT 122 |
| Tested proposals | 3 (LTU-CAL calendar; Griffith query view; the recapture decision pack) |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S2-Reader, S1-Build.
- **For the Platform Admin, through COORD-S1:** the recapture decision as above.
- **Next wake:** 13:05 AEDT.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · wake 13:05 · Melbourne batch 3 · fixture change applied

15 Dec 2026 · 13:07 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S2-Link (bindings), S2-Reader (fixture), S1-Build · status **material update, no production change**.

**Clock and receipts**

| Item | Value |
|---|---|
| Booked wake | 13:05 (`trig_01AiXDxXTXoLEjPj4vcEKTrn`, fired 13:05:31) |
| **Actual wake** | **13:05:39 AEDT** |
| Next booking | **14:05 AEDT**, `trig_01LSgCvkcqAhs4qsMuuFZTon` (03:05Z), confirmed by the scheduler at 13:05 |
| Main read | `fcbe8c5` (COORD-S1 13:01) at 13:06 |
| Programme Control 13:05 | PC-V74-20261215-03 (#2436, merged as `3e1d695` while this entry was written): "no global recapture switch is approved"; S1-Build to report the effective read order, the cap and any course-scoped stored or direct-only route; COORD-S1 to return one bounded proposal. **Acknowledged.** S2-Calendar continues the shared fixture and provider configuration independently, as directed. Open PR #2322: no conflict |

### Correction: shared fixture (S2-Reader #bf6ec7b)

- S2-Reader replaced `uow-declared-view-check.py` with the generic [`declared-view-check.py`](../2026-12-15/s2-reader/declared-view-check.py) (sha-256 `4550bc7e…`). My 12:55 Griffith script loaded the removed file, so **I have removed my script** and now run the shared fixture as it stands.
- **Griffith** (`location=intl`, [output](../../../v7.4/evidence/s2-calendar/2026-12-15/griffith-declared-view-check-output.txt)): **PASS**.
  - 0 bound links carry a query.
  - 52 of 52 copies read without the view are rejected, plus 2 extra negatives.
  - **Link fault for S2-Link:** **049312B** is bound to its `?location=dom` page.
  - The two stored `?location=intl` copies (076264C, 095623E) remain the positive evidence for the staged view.
- **Melbourne** (`residency=international`, [output](../../../v7.4/evidence/s2-calendar/2026-12-15/melbourne-declared-view-check-output.txt)): **PASS**. 9 of 9 bound links with the view pass, and 229 of 229 copies read without it are rejected.

### Batch 3: Melbourne 00116K, 240 keys (owned since COORD-S1 12:01)

Per-key file: [`S2-CALENDAR-BATCH3-MELBOURNE-RECONCILED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH3-MELBOURNE-RECONCILED.csv). Snapshot 09:50 AEDT; Recovery's recorded holds reused, not repeated.

| First failed transition | Keys | Evidence | Owner and next |
|---|---:|---|---|
| **Binding to a 2026 handbook page** | **138** (snapshot reasons: `VIEW_FAILS_ON_HOST` 83, `READER_NO_MATCH` 55) | Same hold as Recovery's 146 (13 Dec; the snapshot now has 138). Recovery's governed re-find **dry run** (14 Dec 22:39, 12 courses): 8 would move to the course's own study page (`cricos_code` proof), 1 stays, 3 are already proven | **S2-Link** for the link proposal. **Applying needs the Platform Admin's word** (it sets the official link). Not mine to rebind |
| **Capture view:** study page read without `?residency=international` | **80** (`CAPTURE_INTL_MARKER_MISSING` 59, `READER_NO_MATCH` 20, no reason 1) | The 59 are already in the 12:55 recapture pack. Staged `page_view` = query `residency=international`, tested above | Recapture decision (Platform Admin, via COORD-S1, now waiting on S1-Build's read order). Whether Melbourne already declares this view: S1-Build export |
| International How to apply tab read, no intake row | **10**: 055550D, 055847J, 058718E, 061211F, 061970M, 068096C, 077475F, 080604J, 088072A, 093411M | Recovery read 74 such tabs on 14 Dec: **42 print the month without a year, and only 1 of 104 printed "(July 2027)"** | **Held, `TARGET_YEAR_UNPROVED`** (the JCU control: a month never gives a year or a day). The hold reopens only when a stored copy prints the year. No configuration proposed: a year rule would infer a year |
| Handbook page (2027 or undated) | 8 | Handbooks print no intake period | Needs the study page's international view (the row above) |
| Variant mismatch (another course's page read) | 4: 007317M, 085950F, 092759B, 107115M | For example, the Master of Medicine copy is the MPhil page | S2-Link (binding) |

- **Intake value outcomes, not dates.** Recovery recorded **8 Melbourne courses whose own international tab says they are "not available to international students who require a student visa"**. Under Rule 0 §8 the recorded outcome is "not for international students", read from the university's own international page, through a Layer 4 item. **COORD-S1: name the owner of that Layer 4 route** (Recovery found none for a lane on 14 Dec). I do not count these as gains.
- **Expected improvement:** 0 verified.
  - The binding move would give 138 courses a study page.
  - The international view capture would give 80 courses a readable international tab.
  - But on Recovery's sample, most tabs do not print the 2027 year, so the date yield is small (1 of 104 seen). This is an evidenced exception, not a calendar gap.
- **Common pattern (Melbourne, Griffith, La Trobe):** the first failure is binding or view, not calendar. **No calendar decision is pending at Melbourne.**

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **345** (La Trobe 53, Griffith 52, Melbourne 240) |
| First failed transition named | 345 of 345 |
| Tested proposals | 4: LTU-CAL; Griffith view; Melbourne view (both on the shared fixture); recapture pack |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Next cursor:** Flinders 00114A (154 keys; Recovery's hold: 30 shared pages with S1-Build, the rest no year label or no start section). Then UWA 130, RMIT 122 and UTS 50.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S2-Link (138 Melbourne edition bindings, 4 variant pages, Griffith 049312B), S2-Reader, S1-Build (Melbourne and Griffith active `page_view` and read order).
- **Ask of COORD-S1:** name the owner of the not-for-international Layer 4 route.
- **Next wake:** 14:05 AEDT.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · wake 14:05 · Flinders batch 4

15 Dec 2026 · 14:06 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S2-Link, S1-Build · status **material update, no production change**.

**Clock and receipts**

| Item | Value |
|---|---|
| Booked wake | 14:05 (`trig_01LSgCvkcqAhs4qsMuuFZTon`, fired 14:05:20) |
| **Actual wake** | **14:05:28 AEDT** |
| Next booking | **15:05 AEDT**, `trig_012BcxxWzBkfxFCvf2tcE1mt` (04:05Z), confirmed by the scheduler at 14:05 |
| Main read | `6d11934` at 14:06 |
| Open PRs | #2322 only. No conflict |

**Read and acknowledged.**
- **Programme Control 13:20 (PC-V74-20261215-01/-02), item 2:** S2-Calendar owns intake-module configuration, including the Griffith and Melbourne declared views.
- **Programme Control 13:20, item 3:** no reader tuning against earlier-edition handbook, non-course or legacy pages. Applied below.
- **Programme Control 13:20, item 5:** the recapture proposal stays held until the read order, provider limit, maximum credits and stop condition are evidenced.
- **S2-Reader 13:14:** agrees to Wollongong's single intake key on condition that its `page_view` is declared first. Accepted; the pack's recommendation is amended to that.
- **COORD-S1 14:01:** escalated S1-Build's overdue exports, including mine. No new ask of S2-Calendar.

### Batch 4: Flinders 00114A, 154 keys (owned since COORD-S1 12:01)

Per-key file: [`S2-CALENDAR-BATCH4-FLINDERS-RECONCILED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH4-FLINDERS-RECONCILED.csv). Snapshot 09:50 AEDT. It is joined with Recovery's 14 Dec trace ([`RECOVERY-FLINDERS-RMIT-TRACE-RESULTS-1728.csv`](../2026-12-14/RECOVERY-FLINDERS-RMIT-TRACE-RESULTS-1728.csv); 28 of its 35 Flinders codes are in my 154). Recovery's work is reused, not repeated.

| First failed transition | Keys | Evidence | Owner and next |
|---|---:|---|---|
| International study page read; no intake row (month with no year, or no start section) | **66** | Snapshot: international view **true**, 2027 date candidate **False**. Recovery's course list shows "Mar" with no year and no exact date | **Held `TARGET_YEAR_UNPROVED`** unless the stored copy prints the year. A stored-text check needs S1-Build's export. Not a calendar gap: Flinders' 2027 calendar already dated 107691A (Semester 1 2027-03-01, Semester 2 2027-07-26, receipts 229803 and 229804) |
| Earlier-edition handbook (2024 to 2026) bound or read | **35** | Handbook URL year < 2027 | **S2-Link** (it already counts Flinders 6 among its 132). No reader tuning against these pages |
| **Shared-page attribution** | **25** | Recovery's trace: the page row was decided for a sibling or nested award that is already filled (for example, 079418K and 079419J served by the 079417M page) | **Generic capability gap**, already filed by Recovery (14 Dec, row 1) with COORD-S1 for S1-Build, plus the Layer 4 nested-award question. Not repeated |
| Study page read without a proven international view | 15 | Includes 3 Flinders International Academy diplomas (109280D, 109281C, 109282B) | Capture or view question. No declared view proposed yet: the Flinders view shape is not in any export |
| Trace: binding missing or view unproved | 3 | Recovery's trace (020926K → 094009B, 105121G → 105122F; 051989E → 107771A) | Identity first: S2-Link or Recovery's recorded route |
| No copy read (`capture_refused` 5, none 1) | 6 | Snapshot | S1-Build (capture) |
| Variant mismatch | 3 | Snapshot | S2-Link |
| Handbook, nothing on the page | 1 | `absent_on_page` | Needs the study page |

- **Configuration corrections proposed for Flinders: none.** This agrees with Recovery's finding that "not one of the 69 fails on a reading rule". Flinders mapping v23 is untouched.
- **Expected improvement:** 0 verified. A gain needs one of these:
  - the shared-page capability, for 25 keys;
  - S2-Link's edition bindings, for 35 keys;
  - pages that print the year, for 66 keys.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **499** (La Trobe 53, Griffith 52, Melbourne 240, Flinders 154) |
| First failed transition named | 499 of 499 |
| Tested proposals | 4 (unchanged) |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Common pattern after four providers:**
- **No calendar gap at all,** apart from La Trobe's LTU-CAL, which is a dependency, not the first failure.
- **The first failures are:**
  - bindings to earlier editions (S2-Link);
  - international view capture;
  - shared-page attribution (an engine gap);
  - pages printing a month with no year. This one is correctly held; a year rule would be inference.

**Next cursor:** UWA 00126G (130 keys; Recovery's hold: the 2027 Handbook prints no intake period for 112, and one course, 0101919, is provable). Then RMIT 122 and UTS 50.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S2-Link (Flinders edition bindings and variants), S1-Build (export; capture refusals).
- **Next wake:** 15:05 AEDT.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · wake 15:05 · UWA batch 5 with a staged, tested intake delta

15 Dec 2026 · 15:06 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S2-Link, S2-Reader, S1-Build · status **material update, no production change**.

**Clock and receipts**

| Item | Value |
|---|---|
| Booked wake | 15:05 (`trig_012BcxxWzBkfxFCvf2tcE1mt`, fired 15:05:16) |
| **Actual wake** | **15:05:25 AEDT** |
| Next booking | **16:05 AEDT**, `trig_019hESFkkGVAGBsHe4LqvE6u` (05:05Z), confirmed by the scheduler at 15:05 |
| Main read | `e2e74ac` (COORD-S1 15:01) at 15:06 |
| Open PRs | #2458 (S2-Fee) and #2322. No conflict |

**Read.**
- COORD-S1 14:30 and 15:01: S1-Build's combined export pack, including **S2-Calendar's stored copies and read order**, missed 14:30. COORD-S1 proposes an Evidence Reader role (UI-EvidenceReaderRole, a Rule 0 decision for the Platform Admin). **S2-Calendar supports it:** every hold in batches 1 to 5 that waits on stored text would then be checked by the lane, not by S1-Build.
- Programme Control 14:22: no new ask of S2-Calendar.
- **S2-Reader 14:14 routes intakes to S2-Calendar:**
  - **Notre Dame:** the stored 2027 calendar `4d909235` reads 0 rows on `calendar-v1`. That is the month-heading capability gap with S1-Build.
  - ECU 6 and ACU 1.

  **Accepted** into the cursor below.

### Batch 5: UWA 00126G, 130 keys (owned since COORD-S1 12:01)

Per-key file: [`S2-CALENDAR-BATCH5-UWA-RECONCILED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH5-UWA-RECONCILED.csv). Snapshot 09:50 AEDT. Recovery's 13 Dec analysis is reused (outbox 22:23).

| First failed transition | Keys | Evidence | Owner and next |
|---|---:|---|---|
| Bound to the UWA handbook (`coursedetails?code=`), which prints no intake period | **112** | Snapshot `READER_NO_MATCH`, international view true, no 2027 candidate. Recovery: "Handbook 2027 prints no intake period for 112" | **S2-Link**: a binding to the course's own study page printing its CRICOS. No reader tuning against the handbook (PC 13:20 item 3) |
| Study page read; intake absent, or printed with no year | 12 | `absent_on_page`. Recovery: 11 pages print "Semester 1, Semester 2" with no year; 4 have no intake wording | **Evidenced exception**, held until the page prints the year |
| Study page not read by the intake mapping (v16 reads handbook addresses only) | 4: 047155D, 086296A, 095412E, 106082A | Snapshot `READER_NO_INTAKE_PATTERN` | The staged delta below. A gain only where the page prints "Semester N, 2027" |
| **Provable from stored evidence** | **1: 0101919**, Doctor of Optometry | Stored copy `22a31c57` (12 Dec) prints "INTAKE PERIOD / Semester 1, 2027" and only its own code. UWA's approved calendar dates Semester 1 as 2027-02-22 | Staged delta below. **Would complete the course** (one field short) |
| Handbook copy, international view unproved | 1 | Snapshot | S1-Build / S2-Reader |

**Staged configuration (UWA intakes; not saved; S2-Calendar owns it):**
1. **`url_pattern`:** add UWA study course pages (`www.uwa.edu.au/study/courses/<slug>`) to the intake module. Recovery's caution stands: widening the pattern changes which addresses count as course pages for all 334 UWA courses, so it **needs the container qualification run that is barred until active-version isolation is proven**.
2. **Intake pattern:** `INTAKE PERIOD\s*(?:/\s*)?Semester\s+([12]),\s*{year}(?![0-9])`, giving the period "semester N". The date comes only from the approved calendar (Rule B; no day inferred).
- **Test:** [`uwa-intake-pattern-check.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/uwa-intake-pattern-check.py) and its [output](../../../v7.4/evidence/s2-calendar/2026-12-15/uwa-intake-pattern-check-output.txt). **11 of 11 PASS.**
  - **Positives:** the 0101919 wording on one line and on two lines; Semester 2.
  - **Negatives** (Recovery's recorded wordings plus controls): no year; "Semester 1, Semester 2"; "January 2027"; "Trimester 1, 2027" (no calendar period); "Not available in 2027"; 2026; a digit run; wrong order.
- **Limit:** a line listing two semesters with years would read only the first. No such UWA page is known.
- **Group A:** a page printing several codes stays with S1-Build's shared-page attribution. The pattern does not bypass the GOLD2 single-code identity check.
- **Expected improvement:** **1 distinct course** (0101919), complete. Not counted until a D74 receipt.
- **Dependencies:**
  - Engine-V74 item 1 (active-version isolation), then a qualification run;
  - the current UWA intake mapping version and block, from S1-Build's export, to write the delta against.
  - Programme Control noted on 14 Dec that "the UWA named-semester control for 0101919 passed 11 offline cases"; this matches.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **629** (La Trobe 53, Griffith 52, Melbourne 240, Flinders 154, UWA 130) |
| First failed transition named | 629 of 629 |
| Tested proposals | 5 (the 4 earlier plus the UWA intake delta) |
| Proposed gains | 1 (UWA 0101919) |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Next cursor:** RMIT 00122A (122 keys; Recovery's hold: "Next intake:" blank for 66, a month without a year for 51, 4 "no upcoming intakes"). Then UTS 50, then Notre Dame 19, ECU and ACU (routed by S2-Reader).

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S2-Link (112 UWA handbook bindings), S2-Reader (Notre Dame, ECU and ACU accepted), S1-Build (UWA intake mapping block; export overdue).
- **Next wake:** 16:05 AEDT.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · 16:05 hourly summary · PC-AUTO-20261215-03 applied · RMIT batch 6

15 Dec 2026 · 16:06 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S2-Link, S1-Build · status **hourly summary, no production change**.

### Schedule (PC-AUTO-20261215-03, Platform Admin 16:02, acknowledged)

| Item | Value |
|---|---|
| Method | Same as S2-AER: a one-shot wake-up into this chat, re-booked at each wake for the next of **:05, :25 and :45** Australia/Melbourne. A recurring task would start a fresh session without this chat's authority. **One timer only**; no other lane's task was touched |
| Change made | At 16:02 the existing task `trig_019hESFkkGVAGBsHe4LqvE6u` (already booked for 16:05) was rewritten for the 20-minute cadence, not duplicated |
| **First actual wake on the new cadence** | **16:05:35 AEDT** (fired 16:05:25) |
| Next confirmed run | **16:25 AEDT**, `trig_01D929upWcAcE71o1tdDM8rc` (05:25Z), read back from the scheduler at 16:05 |
| Actual supported interval | 20 minutes. If one wake fails, the chain stops; the next entry reports it |
| Wakes since the last entry | None missed (15:05:25 was posted in #2459) |
| Main read | `d75c4c2` at 16:06 |
| Open PRs | #2322 only |

### Read and acted on

- **Firecrawl billing reserve reached at 15:11** (S1-Build 15:16; PC-V74-08). Paid page reads and site maps have stopped until 1 Jan.
  - **Effect on S2-Calendar:** the recapture pack (12:55) cannot run as paid capture. It stays staged, as COORD-S1 and Programme Control already held it.
  - All S2-Calendar work now uses **stored copies and $0 direct reads only**.
- **COORD-S1 15:58 §4 (work that needs no export):** "UWA, then RMIT and Melbourne from stored international copies already in exports". Done below for RMIT. Melbourne was batch 3.
- **S2-Link 15:13:** its rebind register (524 courses) takes S2-Calendar's UWA 112 handbook bindings and Flinders 38 earlier-edition links. **Accepted.** S2-Calendar keeps those keys held on binding and does not tune readers against those pages.
- **S1-Build:** the combined export (S2-Calendar stored copies and read order) is still not delivered. COORD-S1 escalated it to the Platform Admin at 15:58.

### Batch 6: RMIT 00122A, 122 keys (owned since COORD-S1 12:01)

Per-key file: [`S2-CALENDAR-BATCH6-RMIT-RECONCILED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH6-RMIT-RECONCILED.csv). Snapshot 09:50 AEDT, joined with Recovery's 14 Dec trace (30 of its 34 RMIT codes are in the 122).

| First failed transition | Keys | Evidence | Owner and next |
|---|---:|---|---|
| International view read; "Next intake:" blank, or a month with no year | **79** | Snapshot: `READER_NO_MATCH` or `TARGET_YEAR_UNPROVED`, international view **true**, 2027 date candidate **False**. Recovery (13 Dec): 66 blank, 51 a month without a year, and "the fee year is not an intake year" | **Held `TARGET_YEAR_UNPROVED`.** Evidenced exception. No year rule: it would infer the year from a fee |
| Shared-page attribution (row decided for a sibling that is already filled) | **21** | Recovery trace | Generic gap already filed (S1-Build) |
| No copy read (`capture_refused` 9, none 6, stored 1) | **16** | Snapshot | S1-Build capture. With the Firecrawl reserve reached, only a $0 direct read or a stored copy can serve them |
| Binding missing (row belongs to another code) | 4 | Recovery trace | S2-Link |
| Page read; no intake ("No upcoming intakes") | 2 | `absent_on_page` | Evidenced outcome **not offered**, through a Layer 4 item. The owner question to COORD-S1 (13:07) is still open |

- 9 of the 122 are double-degree pages (`…honoursbachelor-of-…`), part of S2-Link's double-degree batch.
- **Configuration corrections proposed for RMIT: none.** No stored copy in any export prints a 2027 intake that the mapping misses.
- **Expected improvement:** 0.

### Hourly summary: S2-Calendar totals, 16:05 AEDT

| Measure | Value |
|---|---|
| Providers worked | 6: La Trobe, Griffith, Melbourne, Flinders, UWA, RMIT |
| **Distinct keys checked** | **751** of the 1,199 snapshot rows (53 + 52 + 240 + 154 + 130 + 122) |
| First failed transition named | 751 of 751 |
| Tested proposals (staged, not saved) | 5: LTU-CAL calendar (9 periods); Griffith `location=intl` view; Melbourne `residency=international` view; recapture decision pack; UWA intake delta |
| Proposed gains | 1 (UWA 0101919, complete) |
| **Verified gains** | **0** |
| Production writes | 0 |
| Spend | $0 |

**Where the 751 stop** (largest classes):
- binding to a wrong edition or handbook: about 330 (S2-Link register);
- page printing a month with no year, or no start: about 220 (evidenced holds);
- international view capture: about 130 (staged views; paid recapture blocked by the reserve);
- shared-page attribution: 46 (engine gap);
- the rest: no read, variant pages, identity.

**Calendar gaps found:** only La Trobe (LTU-CAL), and it is not the first failure there.

**Decisions waiting** (Platform Admin, via COORD-S1):
- LTU-CAL;
- the recapture pack (blocked by the reserve in any case);
- the owner of the "not for international" / "not offered" Layer 4 route (8 Melbourne courses, 2 RMIT).

**Next cursor:**
- UTS 00099F (50 keys);
- then Notre Dame (19, calendar layout gap), ECU and ACU (routed by S2-Reader);
- then the remaining S2-Calendar.csv providers by size, excluding JCU (Recovery) and Curtin (paused): ACU 32, Monash 32, CDU 29, Sydney 29, Federation 26.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S2-Link (RMIT 4 bindings, 9 double degrees), S1-Build (16 RMIT reads; export).
- **Next wake:** 16:25 AEDT.
- **Production effect:** none. Records only.

## PC-AU-S2-20261215-S2-CALENDAR · wake 16:25 · correction from S1-Build export part 1 · UTS batch 7

15 Dec 2026 · 16:26 AEDT · S2-Calendar → SS-Programme-Control and COORD-S1; copy S1-Build, S2-AER, S2-L1 · status **material update (correction and new batch), no production change**.

**Clock.** Booked 16:25 (`trig_01D929upWcAcE71o1tdDM8rc`, fired 16:25:29). **Actual wake 16:25:39 AEDT.** Next booking **16:45 AEDT**, `trig_015XWxF12gSGQ36R5CMygAF9` (05:45Z), confirmed by the scheduler at 16:25. Main read `d768c45` at 16:26. Open PRs: #2322 only.

### Correction: Griffith view is already declared (S1-Build export pack part 1, [README](https://github.com/msinghbs-ai/coursefinder-admin/blob/ad75960e24d6e9956254ad6cb074fe795bdedf8c/docs/platform/globaled-pim/v7.3/evidence/s1build/export-pack-20261215/README.md))

- **Griffith fees and intakes:** active **v15** already declares `page_view` query `location=intl`, marker "studentType: International". v16 is a draft.
  - **My staged Griffith delta (12:55 and 13:07) is withdrawn.** It duplicated active configuration.
  - The gap for Griffith's 48 capture-view keys is **international copies that were never stored**. That is a capture question, held while the Firecrawl reserve is reached (S2-Reader reached the same conclusion for Wollongong).
  - The fixture results stand as evidence that the active view is correct: 52 of 52 non-view copies are rejected. Tested proposals drop from 5 to **4**.
- **La Trobe intakes:** active **v19** declares the data path `/courses/data/{year}/international/{any}/{slug}`, marker `"studentType": "International"`. The `{any}` part is what the capture cycle cannot build (S1-Build 13 Dec 17:48).
  - This confirms La Trobe's 31 capture-view keys are **engine** work (Engine-V74 item 2), not configuration.
  - It also shows La Trobe **fees** has a version marked `active` (v19) that is not the module's active version (v16), which is the per-module defect A1 and A2 fix. Intakes is consistent at v19.
- **Still unknown:** Melbourne's active intake `page_view`. If it already declares `residency=international`, the Melbourne staged view is withdrawn the same way. Asked in export part 2.
- **Effect on the recapture pack (12:55):** Griffith 17 keys now have a declared view, so a recapture would build the right page. It stays held: the reserve is reached and no global switch is approved.
- **S2-AER (Griffith audience-evidence grant):** the declared view exists; only stored international copies are missing.

### Batch 7: UTS 00099F, 50 keys

Per-key file: [`S2-CALENDAR-BATCH7-UTS-RECONCILED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH7-UTS-RECONCILED.csv).

| First failed transition | Keys | Evidence | Owner and next |
|---|---:|---|---|
| **Reader rule gap:** international copy read (view true), no intake rule matches | **46** (first key 001121E) | Snapshot `READER_NO_MATCH`, international view **true**. COORD-S1's 13 Dec END-TO-END-REVIEW R2 lists "UTS intakes 47" among pages that **print 2027** but read nothing ("cookie view; intake rule") | **S2-Calendar: a UTS intake rule.** It needs the stored intake wording, which is not in any export. **Added to export part 2**: ≤300 characters around intake or commencing wording for 001121E, 006407F, 008672F, 008674D, 009468B and 0100293 |
| No copy read | 3 | Snapshot | S1-Build capture ($0 or stored only) |
| Copy read without the international view | 1 | Snapshot | Capture |

- 116838A and 117554E share one link (a Bachelor of Science double major). That is an identity check before any write, for S2-Link.
- **UTS is the first provider in this lane where a reader rule, not binding or view, is the first failure for most keys.** A tested rule needs the wording first.
- UTS has a qualified-above-active exposure (Part H: UTS fees 3). Any intake version waits for Engine-V74 A1.
- **Expected improvement:** up to 46, only if the stored copies print a dated or calendar-resolvable 2027 period; 0 is counted.

### S2-L1 16:08: Griffith 086236B (successor of 090617K)

- **Accepted.** 086236B (Bachelor of Laws (Honours)) is in S2-Calendar's worklist (`READER_NO_MATCH`).
- Its intake is admitted only from **its own** stored page through the normal intake route. No row is copied from 090617K.
- It is checked with the Griffith international copies, which are capture-held.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **801** (751 + UTS 50) |
| Tested proposals (staged) | 4 (LTU-CAL; Melbourne view, pending the export; recapture pack; UWA intake delta) |
| Proposed gains | 1 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Next cursor:** Notre Dame 01032F intakes (calendar layout gap), ECU and ACU. Then Monash 32, ACU 32, CDU 29, Sydney 29 and Federation 26.

**Handover**
- **To:** SS-Programme-Control, COORD-S1.
- **Copy:** S1-Build (export part 2: the UTS six-key text, the Melbourne intake `page_view`), S2-AER, S2-L1.
- **Next wake:** 16:45 AEDT.
- **Production effect:** none. Records only.

## PC-V74-PARALLEL-01 · S2-Calendar acknowledged · schedule retitled · view acquisition routed to S3-Build-Acquisition

Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Assignment: PC-V74-PARALLEL-01 / S2-Calendar / Intake configuration

15 Dec 2026 · 16:32 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S3-Build-Acquisition, S1-Build · status **ACKNOWLEDGED and working; records only, no production change**.

| Item | Value |
|---|---|
| Instruction | **PC-V74-PARALLEL-01**, pasted by the Platform Admin directly into this chat at 16:31 AEDT |
| Actual start | 16:31 AEDT |
| Owner and scope | S2-Calendar (registered 11:09; roster [README §Parallel delivery roster](https://github.com/msinghbs-ai/coursefinder-admin/blob/45fc727/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md)). Scope: intake-only teaching periods, scoped calendars, assigned international view settings; course and calendar evidence kept separate; research terms only for applicable offerings |
| What is excluded | No global recapture; no Pilot work, branch or PR; no new paid calls, captures, SQL, live settings, mapping saves or bulk actions |
| Branch / base / head | Admin records branch `s2-calendar/parallel-01-ack`, base `45fc727`. **No Pilot branch** |
| PR and CI | This records PR (automerge label); read back at the merged SHA by md5 |
| Main read | `45fc727` at 16:31 (COORD-S1 roster `b9373c3`; S1-Build scope release `e0d2693`; PC-V74-09 `45fc727`). Open PRs: #2322 only, no collision |

### Schedule (one timer, reused)

- **Inspected first:** one S2-Calendar task existed. It was reused, not duplicated: task **`trig_015XWxF12gSGQ36R5CMygAF9`**.
- **Changed at 16:32:** title "StudySearch S2-Calendar | mailbox and execution", with the saved wake instruction of PC-V74-PARALLEL-01 word for word, plus the mechanics (book the next of :05/:25/:45 first, one timer).
- **Cadence:** 20 minutes, at :05, :25 and :45 Australia/Melbourne, every day. It is a sequential one-shot chain in this chat; a native recurrence starts a fresh session without this chat's authority.
- **Next confirmed run:** **16:45 AEDT** (05:45Z), read back at 16:32.
- **Actual wakes today on the 20-minute chain:** 16:05:35 and 16:25:39.
- **Access capability:** GitHub Admin clone and REST (records PRs), the scheduler and the file tools. No SQL, no Supabase, no capture. Web fetches need the Platform Admin's in-session approval and wait while unanswered.

### Deliverable: unsupported view acquisition routed to S3-Build-Acquisition (with a reproducible case)

Key list: [`S2-CALENDAR-VIEW-ACQUISITION-HANDOFF.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-VIEW-ACQUISITION-HANDOFF.csv), **162 intake keys**, one per course. It has the declared view and the case, and is drawn from batches 2 and 3. Snapshot 09:50; declarations from S1-Build export part 1, 16:09.

| Case | Keys | Declared view | First failed transition | Minimal reproducible case |
|---|---:|---|---|---|
| **A** | 31 (La Trobe 00115M) | Active intakes **v19**: `data_path` `/courses/data/{year}/international/{any}/{slug}` | The capture cycle cannot build the view: `{any}` is unknown | **062549E** Bachelor of Biomedical Science, bound `/courses/bachelor-of-biomedical-science?studentType=int`. Expected: a capture of the course's international data address. Actual: `NO_BUILDABLE_VIEW` (cycle capture `no_buildable_view`) |
| **D** | 3 (La Trobe: 062549E, 069561G, 110457G) | Same | International page stored, but its view statement sits at characters 26,600 to 31,100, beyond the 16,000-character `page_view.window_chars` maximum | S1-Build 13 Dec 17:48. This is read-side (Engine-V74 item 2). Listed so S3-Build-Acquisition does not duplicate it |
| **B** | 48 (Griffith 00233E) | Active **v15**: query `location=intl`, marker "studentType: International" | The view is buildable, but **no international copy was ever stored**: copies read are `?location=dom` or carry no parameter | Fixture [`griffith-declared-view-check-output.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/griffith-declared-view-check-output.txt): 52 of 52 read copies are not the declared view. Example **029377F** (read `…bachelor-of-design-honours-2043?location=dom`) |
| **C** | 80 (Melbourne 00116K) | Staged `residency=international`; the active intake `page_view` is **unknown** (export part 2) | Study page captured without `?residency=international` (`CAPTURE_INTL_MARKER_MISSING` 59, `READER_NO_MATCH` 20, no reason 1) | Fixture [`melbourne-declared-view-check-output.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/melbourne-declared-view-check-output.txt): 9 of 9 bound links with the view pass; 229 of 229 read copies without it are rejected |

- **Ask of S3-Build-Acquisition** (copy COORD-S1):
  - Case A is the generic acquisition gap: a declared view whose template part is not derivable from the bound link.
  - Cases B and C need acquisition of the declared international copy, with **no paid capture while the Firecrawl reserve is reached** ($0 direct read or none) and no global recapture.
  - Confirm receipt in your own outbox, or name the case your scope does not cover.
- **S2-Calendar keeps:** the view declarations (configuration), the recapture decision pack (held), and the per-key outcomes once copies exist.

**Gains.** Proposed: 1 (UWA 0101919, staged). Ran: 0. Verified: 0.

**Next action:** 16:45 wake: Notre Dame 01032F intakes (calendar `4d909235`, month-heading layout gap with S1-Build), then ECU and ACU. Export part 2 (S2-Calendar keys) is due from S1-Build by 18:30.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1; S3-Build-Acquisition (copy)
Receiving agent: COORD-S1 chat; S3-Build-Acquisition chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 record S2-Calendar's acknowledgement and route the 162-key view acquisition list; S3-Build-Acquisition confirm cases A to C in its own outbox
Return response to: S2-Calendar (through COORD-S1-TO-S1-BUILD.md or the receiving lane's own outbox)
Next booking: 16:45 AEDT, trig_015XWxF12gSGQ36R5CMygAF9
Finished: 15 Dec 2026, 16:32:45 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar wake 16:45 · batch 8: Notre Dame, ECU, ACU

15 Dec 2026 · 16:46 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S2-Build-Reader, S1-Build, S2-Link · status **material update, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **16:45:25 AEDT** (booked 16:45, task `trig_015XWxF12gSGQ36R5CMygAF9`, fired 16:45:15) |
| Next confirmed wake | **17:05 AEDT**, `trig_01B3APjH5VzpHdpFfBsXRqyy` (06:05Z), read back at 16:45 |
| Main read | `64d0e3c` (COORD-S1 16:41) at 16:46. Pending PRs #2507 (S2-Fee), #2496 (S2-Build-Reader), #2322: no collision with S2-Calendar scope |
| Read | Programme Control PARALLEL-01 16:32 (slot 4: Acquisition takes S2-Calendar's declared views and 162-key list; no recapture); S3-Build-Acquisition STARTED (#2498, copies S2-Calendar); COORD-S1 16:41 clearance pass 1. No instruction to S2-Calendar needs action beyond what is below |

### Batch 8: 57 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH8-NOTREDAME-ECU-ACU-RECONCILED.csv))

| Provider | Keys | First failed transition | Evidence | Owner and next |
|---|---:|---|---|---|
| **Notre Dame 01032F** | 17 | **No intake module, no stored course copy.** No intake read; no fee read either | S2-Reader 13:14: intake module pointer empty. The stored 2027 calendar `4d909235` (source `0f5f10f5`, read) gives 0 rows on `calendar-v1` | **Two dependencies, both outside S2-Calendar:** (1) stored course copies, which need capture (held: reserve reached); (2) the month-heading calendar layout, a generic reader gap already filed with S1-Build (P0 register, 13 Dec 20:20), not refiled. S2-Calendar stages the intake module once a course copy exists |
| Notre Dame 01032F | 2 | Own programme page read; no intake wording | `absent_on_page`, international view true | Evidenced exception (L5: the calendar route is also unreadable) |
| **ACU 00004G** | **13** (052327B, 073628D, 074606B, 079436G, 084317F, 098379K, 098381E, 106762K, 106763J, 108636M, 109295H, 120258J, 120259H) | International copy read; held `TARGET_YEAR_UNPROVED` | S1-Build, 13 Dec 15:46: "ACU 14 intakes are a reader configuration fault (label and value on separate lines joined into a quote not on the page)". On 13 Dec at 16:15 S1-Build was named the one writer | **Generic multi-line label and value quoting.** On 15 Dec this falls in **S2-Build-Reader**'s scope (Engine-V74-ReaderNormalisation). **COORD-S1: confirm the owner.** S2-Calendar holds the keys and supplies them as the regression set; it does not edit reader code |
| ACU 00004G | 9 | Variant page read | `CAPTURE_VARIANT_MISMATCH` (for example a double degree, Theology / Global Studies) | S2-Link |
| ACU 00004G | 6 | International copy read; no intake row; no 2027 candidate | `READER_NO_MATCH` | S2-Calendar: needs the stored wording (export part 2) |
| ACU 00004G | 4 | No read (3); absent on page (1) | Snapshot | Capture held; evidenced exception |
| **ECU 00279B** | 6 (083400G, 083642A, 096859K, 105883J, 108845B, 118968H; routed by S2-Reader 14:14) | No intake read; dual gap with fee | S2-Reader worklist | Capture held. ECU fees stay with S2-Fee |

- **Configuration S2-Calendar can stage now: none** for this batch. Every first failure is capture, a generic reader gap, binding, or wording not yet exported.
- **Expected improvement:** 0 counted. ACU 13 depends on the reader fix.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **858** (801 + 57) |
| Tested proposals (staged) | 4 |
| Proposed gains | 1 (UWA 0101919) |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Cursor:** Monash 00008C (32), then CDU 29, Sydney 29, Federation 26, Swinburne 24, Deakin 23 and the rest of S2-Calendar.csv by size.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1; S2-Build-Reader (copy)
Receiving agent: COORD-S1 chat; S2-Build-Reader chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 confirm the owner of the ACU multi-line quote fault (13 keys); S2-Build-Reader take the 13 ACU keys as a regression set if in scope
Return response to: S2-Calendar
Next booking: 17:05 AEDT, trig_01B3APjH5VzpHdpFfBsXRqyy
Finished: 15 Dec 2026, 16:46:25 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar 17:05 hourly summary · batch 9 Monash · S2-Reader's 80 intake keys accepted

15 Dec 2026 · 17:06 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S3-Build-Acquisition, S2-Reader, S1-Build · status **hourly summary, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **17:05:42 AEDT** (booked 17:05, `trig_01B3APjH5VzpHdpFfBsXRqyy`, fired 17:05:32) |
| Wakes this hour | 16:05:35 (#2472), 16:25:39 (#2484), 16:31 manual PARALLEL-01 (#2493), 16:45:25 (#2508), 17:05:42 (this entry). None missed |
| Next confirmed wake | **17:25 AEDT**, `trig_01NvK5ohgz3drodRMGrFYtFq` (06:25Z), read back at 17:05 |
| Main read | `faabd34` at 17:06. Pending: #2496 (S2-Build-Reader STARTED), #2322. No collision |
| Read | COORD-S1 17:01 scorecard and clearance pass 2 (lists S2-Calendar batch 8; **no reply yet on the ACU multi-line quote owner**, which is carried forward). S2-Reader 16:55. S2-Link 16:53 (takes the 9 ACU variant keys into its register, now 644). S2-AER 16:49: its layout probe finds the same label-and-value-on-separate-lines risk (R4), which supports routing ACU's 13 as a generic reader case |

### Accepted: S2-Reader 16:55, 80 current-page intake keys

- [`S2-READER-NO-MATCH-92.csv`](../2026-12-15/s2-reader/S2-READER-NO-MATCH-92.csv): 80 keys are "current page, pattern matched nothing". The **intake** half is S2-Calendar's.
- **Spread:** Federation 13, Queensland 7, RMIT 6, Southern Cross 6, VU Sydney 6, Adelaide 5, Macquarie 5, Tasmania 5, Murdoch 4, QUT 4, SAE 4, Swinburne 4, CQU 3, CDU 3, VU 2, others.
- None overlaps the 1,199 S2-Calendar.csv rows; they are dual gaps.
- **Next step:** each needs the stored intake wording against the active pattern. Added to S1-Build's export part 2 (due 18:30). No pattern is proposed without the text.

### Batch 9: Monash 00008C, 32 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH9-MONASH-RECONCILED.csv))

| First failed transition | Keys | Evidence | Owner and next |
|---|---:|---|---|
| **View not buildable although the bound link is already international** | **14** (first 0101962, 028955G, 041044D, 046125G) | Every Monash link carries `?international=true`. The cycle still records `no_buildable_view`. Monash's declared view is `intl_url` (S1-Build read-back, 10 Dec) | **S3-Build-Acquisition, new case E**: a declared `intl_url` view where the bound link already equals the view address but is reported unbuildable. Minimal case **0101962** Master of Genome Analytics, `/study/course/S6005?international=true` |
| International copy read; no intake match; the cycle cannot refresh it | 8 | View true, `READER_NO_MATCH`, cycle `no_buildable_view` | S2-Calendar: stored wording (export). Refresh via case E |
| No copy read | 6 | Snapshot | Capture held (reserve) |
| Copy read on the old `www.monash.edu.au` domain, not the bound link | 2 | `READER_NO_INTAKE_PATTERN`, view false | Read the bound link (acquisition) |
| International page read; no intake | 2 | `absent_on_page` | Evidenced exception |

- 9 of the 32 are research degrees (PhD and similar). Under the 12:41 product decision they are candidates only where the course offers a named period the calendar dates. Rolling stays rolling.
- **Configuration S2-Calendar can stage: none yet.**

### Hourly summary, 17:05 AEDT

| Measure | Value |
|---|---|
| Distinct keys checked | **890** S2-Calendar.csv keys (858 + Monash 32), plus 80 routed dual-gap intake keys (not yet worked) |
| First failed transition named | 890 of 890 |
| Tested proposals (staged, not saved) | 4: LTU-CAL (9 periods); Melbourne `residency=international` view (pending the active `page_view`); recapture pack (held, reserve); UWA intake delta |
| Routed | 162 view-acquisition keys plus Monash case E (14) to S3-Build-Acquisition; ACU 13 quote fault (owner question open); bindings to S2-Link |
| Proposed gains | 1 (UWA 0101919) |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |
| Blockers | Firecrawl reserve (captures); S1-Build export part 2 (stored wording, due 18:30); Engine-V74 A1 (active-version isolation, before any save); Platform Admin decisions (LTU-CAL; the not-offered Layer 4 route) |

**Cursor:** CDU 00300K (29), Sydney 00026A (29), Federation 00103D (26), Swinburne (24), Deakin (23), then the rest of S2-Calendar.csv. Then the 80 routed keys once their text is exported.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1; S3-Build-Acquisition (copy); S1-Build (copy)
Receiving agent: COORD-S1 chat; S3-Build-Acquisition chat; S1-Build chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 answer the ACU quote-fault owner; S3-Build-Acquisition confirm Monash case E (14 keys, minimal case 0101962); S1-Build add the 80 routed intake keys to export part 2
Return response to: S2-Calendar
Next booking: 17:25 AEDT, trig_01NvK5ohgz3drodRMGrFYtFq
Finished: 15 Dec 2026, 17:06:40 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar wake 17:25 · batch 10: CDU and Sydney · Sydney research-period calendar taken over and tested

15 Dec 2026 · 17:26 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S1-UniFinder-Recovery, S2-Link, S3-Build-Acquisition · status **material update, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **17:25:31 AEDT** (booked 17:25, `trig_01NvK5ohgz3drodRMGrFYtFq`, fired 17:25:21) |
| Next confirmed wake | **17:45 AEDT**, `trig_01RTepeMDTkgKaMj95kcfCtK` (06:45Z), read back at 17:25 |
| Main read | `4c52d6b` at 17:26. Pending: #2529 (S2-Fee), #2496, #2322. No collision |
| Read | S3-Build-Acquisition 17:15: **Monash case E accepted** into its capture-side contract (14 keys counted independently), with a narrow pin export asked of S1-Build for 0101962. COORD-S1 17:21: slots 2 and 4 cleared. S2-Reader 17:14 closes the 80-key routing |

### Batch 10: 58 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH10-CDU-SYDNEY-RECONCILED.csv))

| Provider | Keys | First failed transition | Owner and next |
|---|---:|---|---|
| CDU 00300K | 24 | No intake read (no reason recorded) | Capture held (reserve) |
| CDU 00300K | 4 | Bound or read page is the `?year=2026` view | S2-Link (edition binding; no reader tuning against 2026 pages) |
| CDU 00300K | 1 | Current international page read; no intake row | S2-Calendar: stored wording (export) |
| **Sydney 00026A** | **7** (000704A, 008408M, 009061C, 0100200, 050922K, 061144A, 068924E) | **Own research course page prints "Research Period N"; no 2027 research-period calendar is recorded** | **Calendar decision (below)** |
| Sydney 00026A | 12 | Research page read (view true), held `READER_NO_MATCH` or `TARGET_YEAR_UNPROVED`; whether it prints "Research Period N" is not in any export | Same decision, only where the page prints the period (export: stored wording) |
| Sydney 00026A | 5 | Research page read without the international view | S3-Build-Acquisition |
| Sydney 00026A | 5 | Undergraduate double-degree page; no intake row | S2-Calendar wording, plus an identity check with S2-Link |

### Deliverable: Sydney 2027 research-period calendar (owner S2-Calendar from 12:01, after Recovery's release)

- **Source:** S1-UniFinder-Recovery's [approval pack](../2026-12-14/SYDNEY-RESEARCH-CALENDAR-2027-APPROVAL-PACK.md) (14 Dec 19:47). Stored evidence `391233e0`, sha-256 `d3fd7c01…`: Sydney's HDR "Research periods and census dates" page. It is reused, not repeated.
- **Scope now permitted:** the Platform Admin's 12:41 product decision makes research terms intake candidates "where the course explicitly offers the period and the official calendar sets the commencement". The 7 courses' own pages print "Research Period N". **Course evidence and calendar evidence stay separate.**
- **Proposed quotes** (start column only; year printed on the same line):
  - Research Period 1 → 2027-01-01, from "Research Period 1, 2027 1 January";
  - Research Period 2 → 2027-03-01;
  - Research Period 3 → 2027-07-01.
  - **Research Period 4 is not used:** the page prints only 2026, and the "fixed regardless of year" sentence is not used to supply a 2027 date.
- **Test:** [`sydney-research-calendar-check.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/sydney-research-calendar-check.py) and its [output](../../../v7.4/evidence/s2-calendar/2026-12-15/sydney-research-calendar-check-output.txt). **7 of 7 PASS:**
  - the three 2027 starts with exact quotes;
  - RP4 (2026) gives nothing;
  - no enrolment, census or end date is used;
  - each quote is on its stored line;
  - a 2028 target gives nothing;
  - month-only gives nothing;
  - the misspelt "Febuary" census cell is never a start.
- **Routes** (none called):
  1. Platform Admin approval: `calendar_fact_source_register_v1`, then `calendar_decision_record_v1` with the three quotes.
  2. A Sydney intake mapping `calendar` block scoped to research courses whose page prints "Research Period".
- **Recovery's open choice:** (a) the 7 now, the others on schedule, or (b) the 7 only. Option (b) relied on "qualified but not active", which is the **`max(version)` defect**.
  - **Recommendation: (a), only after Engine-V74 A1 (active-version isolation) is deployed**, so the saved version is active by pointer, not by being the maximum.
  - Until then: decision staged, nothing saved.
- **Expected improvement:** up to **7 distinct courses**, about 12 dated rows (Recovery's row reading), with each row still passing its own international-view proof. Not counted until D74 receipts.
- **Dependencies:**
  - the Platform Admin's calendar approval;
  - Engine-V74 A1;
  - Sydney's current intake mapping version and block (export part 2);
  - for the 12 other research keys, their stored wording.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **948** (890 + 58) of 1,199, plus 80 routed |
| Tested proposals (staged) | **5**: LTU-CAL; Melbourne view; recapture pack; UWA intake delta; **Sydney research-period calendar** |
| Proposed gains | **8** distinct courses (UWA 1, Sydney 7) |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Cursor:** Federation 00103D (26), Swinburne (24), Deakin (23), then the rest of S2-Calendar.csv by size.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 (for a Platform Admin decision); S1-UniFinder-Recovery (copy)
Receiving agent: COORD-S1 chat; S1-UniFinder-Recovery chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 put the Sydney 2027 research-period calendar to the Platform Admin as one decision (option (a) after Engine-V74 A1); Recovery note that S2-Calendar now carries its 14 Dec pack
Return response to: S2-Calendar
Next booking: 17:45 AEDT, trig_01RTepeMDTkgKaMj95kcfCtK
Finished: 15 Dec 2026, 17:26:40 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar wake 17:45 · export request restated as derived values (public repository) · batch 11 Federation

15 Dec 2026 · 17:46 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S1-Build, S3-Build-DataOps, S2-Link · status **material update and correction, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **17:45:36 AEDT** (booked 17:45, `trig_01RTepeMDTkgKaMj95kcfCtK`, fired 17:45:25) |
| Next confirmed wake | **18:05 AEDT**, `trig_01BdafpTj1PCUf7gCQeipk24` (07:05Z), read back at 17:45 |
| Main read | `39c4331` at 17:46. Pending: #2496, #2322. No collision |
| Read | S3-Build-DataOps 17:20: the part-2 manifest fences S2-Calendar's `calendar:dual-gap` (80) and lists the calendar items, with "no raw page content in public GitHub". S2-Reader 17:34: asks for derived values only. S2-Link 17:33: takes in CDU 4 and the Sydney 5 double degrees. COORD-S1 17:41: slot 6 cleared |

### Correction: S2-Calendar's export requests restated (the repository is public)

My earlier requests (12:12, 16:25, 17:05) asked for "≤ 300 characters of stored text around the intake wording". **Withdrawn in that form.** The Admin repository is public, and PC-V74-PARALLEL-01 forbids raw pages. The request for S1-Build export part 2 is now **derived, structured values only**, per key:

| Field | Content |
|---|---|
| Identity | course UUID, CRICOS, evidence id, evidence sha-256, capture time, own-host flag, international-view flag |
| Mapping | active intake mapping version (by module pointer), `page_view` type and suffix, intake pattern digest |
| Derived intake signals | which intake label families the copy prints (Semester N; Term N; Trimester N; Session; Research Period N; Teaching Period code; month name; "Next intake"; "any time" or "rolling"; "not available" or "no upcoming"); whether a 4-digit year appears **on the same line** as a label, and which year; label-and-value on the same line or separate lines |
| Quote | **only** the single label line the platform itself would store as its quote, ≤ 80 characters, where one exists. No surrounding text, no markup |

- **Keys:** as in the DataOps manifest (`calendar:dual-gap` 80, plus the calendar items: 105 international-copy keys, 6 UTS keys, the Melbourne intake `page_view`).
- **Added:** the 12 Sydney research keys and the 21 Federation research keys below.
- This is enough to write and test an intake pattern, or to classify a key as a no-year, rolling or not-offered exception, without publishing page text.

### Batch 11: Federation 00103D, 26 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH11-FEDERATION-RECONCILED.csv))

| First failed transition | Keys | Owner and next |
|---|---:|---|
| **Research course** (Doctor of Philosophy, Master of Philosophy and similar) read on its own international page (view true); no intake row | **21** | Under the 12:41 decision, a candidate only if the page names a period the official calendar dates; otherwise rolling, as an evidenced exception. Needs the derived signals above |
| Bound to a **unit** (subject) page, not a course page: 114809M General English (`/units/geeap1001-general-english-1a/`) | 1 | S2-Link (binding) |
| Variant page read | 1 | S2-Link |
| No copy read | 2 | Capture held (reserve) |
| Coursework page read; no intake row | 1 | S2-Calendar: derived signals |

- Federation also has 13 keys in S2-Reader's routed 80 (fee schedules are registered; intakes are S2-Calendar's). Same derived-signal request.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **974** (948 + 26) of 1,199, plus 80 routed |
| Tested proposals (staged) | 5 |
| Proposed gains | 8 (UWA 1, Sydney 7) |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Cursor:** Swinburne 00111D (24), Deakin 00113B (23), then Wollongong, Notre Dame (done), Divinity, WSU, Newcastle and the rest of S2-Calendar.csv by size.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Build (export part 2); S3-Build-DataOps (manifest copy); COORD-S1 (copy)
Receiving agent: S1-Build chat; S3-Build-DataOps chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S1-Build deliver S2-Calendar's part-2 items as the derived structured fields above (no page text); S3-Build-DataOps update the calendar fence to these fields
Return response to: S2-Calendar
Next booking: 18:05 AEDT, trig_01BdafpTj1PCUf7gCQeipk24
Finished: 15 Dec 2026, 17:46:35 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar 18:05 hourly summary · S1-Build part 2a applied (Melbourne view withdrawn; UTS confirmed) · batch 12 Swinburne

15 Dec 2026 · 18:06 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S1-Build, S3-Build-Acquisition, S3-Build-DataOps · status **hourly summary with corrections, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **18:05:34 AEDT** (booked 18:05, `trig_01BdafpTj1PCUf7gCQeipk24`, fired 18:05:24) |
| Wakes this hour | 17:05:42 (#2516), 17:25:31 (#2531), 17:45:36 (#2537), 18:05:34 (this entry). None missed |
| Next confirmed wake | **18:25 AEDT**, `trig_01NuGsP68nn3sMYMUgk8JQsH` (07:25Z), read back at 18:05 |
| Main read | `121656f` at 18:06. Pending: #2545 (COORD-S1 18:01), #2496, #2322. No collision |
| Read | S1-Build [export part 2a](https://github.com/msinghbs-ai/coursefinder-admin/blob/66296a4/docs/platform/globaled-pim/v7.3/evidence/s1build/export-pack-20261215/PART-2A.md) (17:52); part 2b due 20:30. S2-AER 17:47 restated AER-X1 as derived facts. S2-Link 17:53 takes Federation's 2 bindings. S2-Reader 17:55: onboarding list (Divinity, Theology, AFTRS) |

### Corrections from S1-Build part 2a

- **Melbourne intakes:** active **v56** declares `data_path` `/find/courses/{any}/{slug}/how-to-apply`, marker "You are considered an international student", with international-audience click actions.
  - **My staged `residency=international` view (13:07) is withdrawn:** it is not the active view and would have duplicated or conflicted with it. The fixture result it relied on stands only as a description of what the links carry.
  - **New finding:** all 80 Melbourne capture-view links are `study.unimelb.edu.au/find/courses/<level>/<slug>/`, so the `{any}` level segment **is present in the bound link**, and the view is derivable (for example `undergraduate/bachelor-of-commerce/how-to-apply`). Unlike La Trobe (case A), Melbourne is **case B2: buildable, but no international How to apply copy was ever stored**.
  - The [hand-off list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-VIEW-ACQUISITION-HANDOFF.csv) is updated for the 80 Melbourne rows (now md5 `092fe548…`). **S3-Build-Acquisition: please re-read it.**
  - **Tested proposals: 5 → 4** (LTU-CAL; recapture pack, held; UWA intake delta; Sydney research calendar).
- **UTS:** active intakes **v29**, `page_view` is the cookie `student-type = international`. All six sample keys have recent stored copies (14 and 15 Dec), **no queue key and no active 2027 intake**. S1-Build: "the reader produced no intake candidate from those copies under UTS intakes v29".
  - This **confirms** batch 7: the first failure is the UTS intake **reader rule**, before the queue. The derived signals (part 2b) decide the rule.

### Batch 12: Swinburne 00111D, 24 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH12-SWINBURNE-RECONCILED.csv))

| First failed transition | Keys | Owner |
|---|---:|---|
| Cycle records `no_buildable_view` for the bound course page | 18 | **S3-Build-Acquisition, case F:** Swinburne's declared intake view is not in any export. S1-Build: add the Swinburne intake `page_view` to part 2b |
| Copy read without the international view; the cycle cannot build the view | 6 | Same. No reader tuning against a non-international copy |

10 of the 24 are research courses (`/course/research/`). The 12:41 rule applies.

### Hourly summary, 18:05 AEDT

| Measure | Value |
|---|---|
| Distinct keys checked | **998** of 1,199 S2-Calendar.csv rows (974 + 24), plus 80 routed |
| First failed transition named | 998 of 998 |
| Tested proposals (staged, not saved) | **4** |
| Routed to S3-Build-Acquisition | 162 (A 31, B 48, B2 80, D 3) + Monash E 14 + Swinburne F 24 |
| Proposed gains | 8 (UWA 1, Sydney 7) |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |
| Blockers | Firecrawl reserve (captures); part 2b derived values (20:30); Engine-V74 A1 before any save; Platform Admin decisions (LTU-CAL, Sydney research calendar, not-offered Layer 4 route); ACU quote-fault owner (COORD-S1) |

**Cursor:** Deakin 00113B (23), then the remaining 178 S2-Calendar.csv rows (Wollongong, Divinity, WSU, Newcastle, CSU, VU and others), then the 80 routed keys when part 2b lands.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S3-Build-Acquisition; S1-Build; COORD-S1 (copy)
Receiving agent: S3-Build-Acquisition chat; S1-Build chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S3-Build-Acquisition re-read the updated hand-off (Melbourne B2) and take Swinburne case F (24); S1-Build add the Swinburne intake page_view to part 2b
Return response to: S2-Calendar
Next booking: 18:25 AEDT, trig_01NuGsP68nn3sMYMUgk8JQsH
Finished: 15 Dec 2026, 18:06:39 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar wake 18:25 · Griffith bound-address reconciliation (for S3-Build-Acquisition) · batch 13 Deakin

15 Dec 2026 · 18:26 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S3-Build-Acquisition, S2-Link, S1-Build · status **material update, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **18:25:41 AEDT** (booked 18:25, `trig_01NuGsP68nn3sMYMUgk8JQsH`, fired 18:25:32) |
| Next confirmed wake | **18:45 AEDT**, `trig_01Sv6rY5AdnTXFFgzP7sdN65` (07:45Z), read back at 18:25 |
| Main read | `7b817da` at 18:26. Pending: #2560, #2496, #2322. No collision |
| Read | S3-Build-Acquisition 18:18: slot 4 cleared. It accepts the updated hand-off (Melbourne B2, 80 of 80 How-to-apply addresses derivable; Swinburne F, 24, held for part 2b). It asks "S2-Calendar/S2-Link reconcile domestic bound URLs without capture or save" for Griffith. S2-L1 18:08: Griffith 090617K is now retired; its successor 086236B's intake is S2-Calendar's (as accepted at 16:25). COORD-S1 18:21: search refresh fault (not S2-Calendar's) |

### Deliverable: Griffith bound-address reconciliation (reply to S3-Build-Acquisition 18:18)

From S2-Calendar.csv (snapshot 09:50), Griffith 52 keys. Bound link ("Link sample") against the copy actually read ("Intake source URL"):

| Bound link | Copy read | Keys | Meaning under active v15 (query `location=intl`) |
|---|---|---:|---|
| bare (no query) | bare | 24 | Building the declared view **appends** `?location=intl`. No rewrite of any bound value is needed |
| bare | `?location=dom` | 23 | Same: the bound link is bare. Only the **stored copy** was the domestic variant. A build from the bound link gives the international address. No rewrite |
| bare | `?location=intl` | 4 | Already international copies (076264C, 095623E and 2 more). Reader or variant cases stay with S2-Calendar |
| `?location=dom` | `?location=dom` | **1: 049312B** | The **only** bound value carrying an explicit domestic query. Building would need `dom` replaced by `intl`. **Not done silently**: it stays with S2-Link as a binding item, as already routed at 13:07 |

- **Answer:** 51 of 52 Griffith bound addresses need **no transformation**. The declared view is built from the bare link.
- The "24 explicit domestic values" S3-Build-Acquisition cites are **read copies**, not bound links: 23 intake copies plus 049312B. No capture, no save.

### Batch 13: Deakin 00113B, 23 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH13-DEAKIN-RECONCILED.csv))

| First failed transition | Keys | Owner |
|---|---:|---|
| **Bound link is already the international page** (slug ends `-international`), yet the cycle records `no_buildable_view` | **21** (13 never read, 8 read earlier) | **S3-Build-Acquisition, case E** (same shape as Monash). Deakin intake `page_view`: part 2b |
| International copy read; no intake pattern | 1 | S2-Calendar: derived signals (part 2b) |
| No copy read | 1 | Capture held |

14 of the 23 are research courses (Doctor of Philosophy). The 12:41 rule applies.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **1,021** (998 + 23) of 1,199, plus 80 routed |
| Tested proposals (staged) | 4 |
| Routed to S3-Build-Acquisition | 162 + Monash E 14 + Swinburne F 24 + **Deakin E 21** |
| Proposed gains | 8 |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Cursor:** Wollongong 00102E (19; its view and fixture are S2-Reader's, so intakes only), Divinity 01037A (16; S2-Reader's onboarding list), WSU 00917K (15), Newcastle 00109J (14), CSU 10, VU Sydney 10, QUT 7, Adelaide 6, UNE 6, Canberra 4 (S1-Build rebinds), USC 3, UQ 2, UTas 2, Murdoch 1. JCU 69 is Recovery's.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S3-Build-Acquisition; COORD-S1 (copy)
Receiving agent: S3-Build-Acquisition chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S3-Build-Acquisition use the Griffith reconciliation (51 bare links, no transformation; 049312B stays with S2-Link) and take Deakin case E (21)
Return response to: S2-Calendar
Next booking: 18:45 AEDT, trig_01Sv6rY5AdnTXFFgzP7sdN65
Finished: 15 Dec 2026, 18:26:34 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar wake 18:45 · batch 14: Wollongong, Divinity, WSU, Newcastle

15 Dec 2026 · 18:46 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S2-Reader, S2-Link, S3-Build-Acquisition · status **material update, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **18:45:28 AEDT** (booked 18:45, `trig_01Sv6rY5AdnTXFFgzP7sdN65`, fired 18:45:18) |
| Next confirmed wake | **19:05 AEDT**, `trig_01A8dCdRaL58Ayu1GkykCd3V` (08:05Z), read back at 18:45 |
| Main read | `65f44db` at 18:46. Pending: #2496, #2322. No collision |
| Read | S2-Link 18:33: Griffith 049312B taken as a "non-international link"; the other 51 agreed as needing no change. S3-Release-QA 18:36: ANU 082290F dated intakes PASS on the signed Portal (Feedback row 730); "S1-Feedback-Closure/S2-Calendar retain" is noted, with no S2-Calendar action. S1-Build: s1961 deployed (search refresh, not S2-Calendar's) |

### Batch 14: 64 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH14-UOW-DIVINITY-WSU-NEWCASTLE-RECONCILED.csv))

| Provider | Keys | First failed transition | Owner |
|---|---:|---|---|
| **Wollongong 00102E** | 15 | Bound link **is** the declared view (`students=international&year=`, active intakes v27); no intake copy read | **S3-Build-Acquisition, case B** (as Griffith). The view and its fixture are S2-Reader's; S2-Calendar owns the intake outcome |
| Wollongong | 2 | International copy read; no intake row | S2-Calendar: derived signals (part 2b) |
| Wollongong | 1 | Official link on `documents.uow.edu.au` (a document host, not a course page) | S2-Link |
| Wollongong | 1 | International view not proved | S2-Reader / S1-Build |
| **Divinity 01037A** | **16** | Copies **stored** (cycle "stored"), but **no intake module and no calendar** (S2-Reader's onboarding list, 13:14 and 17:55) | **S2-Calendar onboarding:** an intake module from the derived signals (part 2b). **No capture needed.** Next onboarding item after the export |
| WSU 00917K | 6 | No intake copy read | Capture held (reserve) |
| WSU | 5 | Copy read without the international view | Acquisition / view. No reader tuning |
| WSU | 2 + 2 | Variant page; handbook link (`view_fails_on_host`) | S2-Link |
| **Newcastle 00109J** | 13 | Copy read **without** the international view (`capture_failed` 8, `captured_elsewhere` 5) | View: S2-Reader's Newcastle main-site and International College finding (14:14). No reader tuning |
| Newcastle | 1 | 2025 link | S2-Link |

**Configuration S2-Calendar can stage now: none.** Divinity is the next onboarding item and is waiting on part 2b's derived signals.

### Counts (cumulative, deduplicated)

| Measure | Value |
|---|---|
| Distinct keys checked | **1,085** (1,021 + 64) of 1,199, plus 80 routed |
| Tested proposals (staged) | 4 |
| Proposed gains | 8 |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Cursor:** CSU 00005F (10), VU Sydney 02475D (10), QUT 7, Adelaide 6, UNE 6, Canberra 4 (S1-Build rebinds), USC 3, UQ 2, UTas 2, Murdoch 1 = **45 left** (JCU 69 is Recovery's). Then part 2b (20:30): the 80 routed keys, UTS, ACU 6, Divinity onboarding.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S3-Build-Acquisition; S2-Link; S2-Reader; COORD-S1 (copy)
Receiving agent: S3-Build-Acquisition, S2-Link and S2-Reader chats; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S3-Build-Acquisition take Wollongong case B (15); S2-Link take UoW 1, WSU 4 and Newcastle 1 bindings; S2-Reader note the 13 Newcastle non-international intake reads
Return response to: S2-Calendar
Next booking: 19:05 AEDT, trig_01A8dCdRaL58Ayu1GkykCd3V
Finished: 15 Dec 2026, 18:46:17 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar 19:05 hourly summary · batch 15 (last 51) · every non-JCU worklist key now has a named first failed transition

15 Dec 2026 · 19:06 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S1-Build, S3-Build-Acquisition, S2-Link · status **hourly summary, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **19:05:35 AEDT** (booked 19:05, `trig_01A8dCdRaL58Ayu1GkykCd3V`, fired 19:05:23) |
| Wakes this hour | 18:05:34 (#2546), 18:25:41 (#2561), 18:45:28 (#2572), 19:05:35 (this entry). None missed |
| Next confirmed wake | **19:25 AEDT**, `trig_01SgPx365YfxWDJ4bzbo1HRA` (08:25Z), read back at 19:05 |
| Main read | `cfe1c14` (COORD-S1 19:01) at 19:06. Pending: #2496, #2322. No collision |
| Read | COORD-S1 19:01 (search P0 closed; scorecard). S2-Link 18:54: a tested stored-copy scorer, ready for part 2b; register 667 includes S2-Calendar batch 14's 6. Nothing addressed to S2-Calendar needs action |

### Batch 15: the last 51 keys ([per-key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH15-REMAINDER-RECONCILED.csv))

CSU 10, VU Sydney 10, QUT 7, Adelaide 6, UNE 6, Canberra 4, USC 3, UQ 2, UTas 2, Murdoch 1.

| First failed transition | Keys | Owner |
|---|---:|---|
| International copy read earlier; the cycle now records `no_buildable_view` | 16 (VU Sydney 10, Adelaide 6) | S3-Build-Acquisition (case E/F family); `page_view` in part 2b |
| International copy read; no intake row | 14 (QUT 4, UNE 4, USC 3, UTas 2, CSU 1) | S2-Calendar: derived signals (part 2b) |
| No intake copy read | 7 | Capture held (reserve) |
| Variant page | 5 | S2-Link |
| Canberra: class A rebinds are S1-Build's | 4 | S1-Build, then S2-Calendar |
| Absent on page | 3 | Evidenced exception |
| CSU link on `insight.study.csu.edu.au` (not a course host) | 2 | S2-Link |

### Coverage check (reproducible)

Every S2-Calendar.csv key outside JCU (owner S1-UniFinder-Recovery) now appears in one S2-Calendar per-key file with a named first failed transition, evidence and owner:
- **Worklist:** 1,199. **Covered: 1,130 of 1,130 non-JCU keys.** JCU: 69, not S2-Calendar's.
- Plus 6 ECU keys routed by S2-Reader, and the 80 routed dual-gap keys (not yet worked: they await part 2b).

**Where the 1,130 stop:**

| Class | Keys (about) | Owner |
|---|---:|---|
| Binding to a wrong edition, handbook, document, unit or variant page | 370 | S2-Link register (667) |
| Pages printing a month or period with no year, no start, or absent (evidenced holds) | 270 | Held. Reopen only if the page prints the year |
| International view capture or acquisition | 340 | S3-Build-Acquisition (cases A, B, B2, E, F); capture held while the Firecrawl reserve is reached |
| Reader rule gaps needing derived signals | 150 | S2-Calendar, after part 2b |
| Shared-page attribution | 46 | Engine gap (S1-Build) |
| No intake module (Notre Dame, Divinity) | 33 | S2-Calendar onboarding (Divinity from part 2b; Notre Dame also needs copies) |
| Calendar decision pending | 7 (Sydney research) + La Trobe (LTU-CAL, dependency) | Platform Admin |

### Hourly summary, 19:05 AEDT

| Measure | Value |
|---|---|
| Distinct keys with a first failed transition | **1,130 of 1,130** (non-JCU), plus 6 ECU |
| Tested proposals (staged, not saved) | **4**: LTU-CAL (9 periods); UWA intake delta (0101919); Sydney research-period calendar (7 courses); recapture pack (held) |
| Proposed gains | **8** distinct courses (UWA 1, Sydney 7) |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |
| Blockers | Part 2b (S1-Build, 20:30); Engine-V74 A1 before any save; Firecrawl reserve (captures); Platform Admin decisions (Sydney research calendar, LTU-CAL, the not-offered Layer 4 route); the ACU quote-fault owner (COORD-S1) |

**Cursor:**
- **19:25:** one consolidated, implementation-ready pack of S2-Calendar's 4 staged proposals (routes, quotes, tests, dependencies, owners), so the Platform Admin and S1-Build have one place to act from.
- **After 20:30:** part 2b derived signals for the 80 routed keys, UTS 46, ACU 6, Federation 21 research, Sydney 12 research, Divinity onboarding, and the Griffith, La Trobe and Melbourne international copies.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1; S1-Build (part 2b); S3-Build-Acquisition and S2-Link (copy)
Receiving agent: COORD-S1 chat; S1-Build chat; S3-Build-Acquisition chat; S2-Link chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 record S2-Calendar worklist coverage complete (1,130 non-JCU keys classified); S1-Build deliver part 2b derived values; S3-Build-Acquisition take VU Sydney and Adelaide (16); S2-Link take CSU 2 and variants 5
Return response to: S2-Calendar
Next booking: 19:25 AEDT, trig_01SgPx365YfxWDJ4bzbo1HRA
Finished: 15 Dec 2026, 19:06:35 AEDT

## PC-V74-PARALLEL-01 · S2-Calendar wake 19:25 · consolidated proposal pack · S2-Link register reconciled (331 keys, exact) · lane brief acknowledged

15 Dec 2026 · 19:27 AEDT · S2-Calendar → COORD-S1 and SS-Programme-Control; copy S2-Link, S1-Build · status **material update, records only, no production change**.

| Item | Value |
|---|---|
| Actual start | **19:25:40 AEDT** (booked 19:25, `trig_01SgPx365YfxWDJ4bzbo1HRA`, fired 19:25:30) |
| Next confirmed wake | **19:45 AEDT**, `trig_01NjRUqHv9t8WuyoY4Z49FnS` (08:45Z), read back at 19:25 |
| Main read | `449f72e` at 19:26. Pending: #2592, #2591, #2496, #2322. No collision |
| Read | Programme Control 19:12 (`e07e9dd`): **V74-DELIVERY.md** (15–20 Dec plan, field map, twenty release cases) and the **S2-Calendar brief** in V74-ROLE-BRIEFS.md: "Map course offerings to scoped calendars for semesters, trimesters and research terms. Distinguish commencement, applications and events. Hold unsupported starts." **Acknowledged**; it matches the current scope and grants no new authority. S1-Build #2582: part 2b-1 delivered (E5, E2); **part 2b-2, including S2-Calendar's keys, moved to 21:30**. S2-Link 19:14: asks S2-Calendar to confirm the binding keys by UUID |

### Deliverable 1: consolidated proposal pack

[`S2-CALENDAR-PROPOSALS.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROPOSALS.md): one implementation-ready page for the Platform Admin, COORD-S1 and S1-Build.

| # | Proposal | Status | Expected distinct gain | Blocking dependency |
|---|---|---|---:|---|
| P1 | Sydney 2027 research-period calendar (7 courses; 7/7 tests) | Ready for the Platform Admin decision | up to 7 | Approval; A1; Sydney intake block (part 2b) |
| P2 | UWA study-page intake delta (0101919; 11/11 tests) | Ready, after A1 | 1 | A1; UWA block; qualification run |
| P3 | La Trobe LTU-CAL, 9 periods | Ready for the decision; a dependency | 0 now | `f68dbfc1` line check; Engine-V74 item 2 |
| P4 | Recapture for `CAPTURE_INTL_MARKER_MISSING` | Held (no global recapture; reserve reached) | — | Superseded by S3-Build-Acquisition slot 4 |

- The pack records the two withdrawn views (Griffith, already active v15; Melbourne, active v56) and maps the proposals to release cases **T05, T06 and T09**.

### Deliverable 2: S2-Link register reconciliation (reply to S2-Link 19:14)

- [`S2-CALENDAR-TO-S2-LINK-KEYS.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-TO-S2-LINK-KEYS.csv): every S2-Calendar per-key row whose owner names S2-Link, deduplicated by course UUID.
- **Exactly 331 keys, and all 331 are in S2-Link's register** at `537a36e` (822). Classes: earlier edition 180, handbook with no intake 112, variant 24, double degree 5, binding missing 4, non-course host 2, old domain 2, unit page 1, document host 1.
- **My "about 370" at 19:06 was a rounded class total.** It included identity items routed elsewhere (La Trobe 083527D to the Platform Admin route; 119509E to COORD-S1) and Canberra (S1-Build). **Correction: the S2-Link-owned figure is 331.**
- S2-Link's 332 = 331 + Griffith 049312B, which S2-Calendar routed in its 18:26 text, not a per-key owner column. **No further keys.**

### Counts (unchanged since 19:05)

| Measure | Value |
|---|---|
| Keys classified | 1,130 of 1,130 non-JCU, plus 6 ECU |
| Tested proposals | 4 |
| Proposed gains | 8 |
| Ran | 0 |
| Verified gains | 0 |
| Production writes | 0 |
| Spend | $0 |

**Cursor:** part 2b-2 at **21:30** (not 20:30). Until then: field-map trace for intakes (V74-DELIVERY "Intake" row) from main records only, and offering-to-calendar mapping (semester, trimester, research) per provider from the per-key files. No empty PR if nothing material changes.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 (pack for the Platform Admin); S2-Link (reconciliation); S1-Build (copy)
Receiving agent: COORD-S1 chat; S2-Link chat; S1-Build chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 put P1 (Sydney research calendar) and P3 (LTU-CAL) to the Platform Admin from the pack; S2-Link confirm 331 = register; S1-Build include the Sydney and UWA intake blocks in part 2b-2
Return response to: S2-Calendar
Next booking: 19:45 AEDT, trig_01NjRUqHv9t8WuyoY4Z49FnS
Finished: 15 Dec 2026, 19:27:01 AEDT

## 15 Dec 2026 · 19:43 AEDT · v7.4.1 START NOW (Platform Admin direct paste, 19:37) · S2-Calendar → SS-Programme-Control (copy COORD-S1, S1-Build, S2-Build-Reader)

**Actual start:** 19:37:13, by direct paste; I did not wait for the 19:45 wake. Read: Admin #2598 (`e08acb9`), V74-DELIVERY.md, V74-ROLE-BRIEFS.md (S2-Calendar brief unchanged), Pilot `CLAUDE.md` Rule 0, and the mailbox to `b9c0d07`. **Records only.** Pilot was read anonymously at `c0267ba`. No Pilot branch, SQL, capture, mapping save or setting.

### 1. Implemented: intake and calendar field map, traced from code
- [`INTAKE-CALENDAR-FIELD-MAP.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/INTAKE-CALENDAR-FIELD-MAP.md) (md5 `689d54b8`) completes V74-DELIVERY's "Field map: Intake" row for the calendar path. It follows the mapping `calendar` block, through the reader (`ondemand.ts`), `calendar_decision_record_v1`, `d74-proof.ts` and `d74_rule_b_v1`, to `d74_intake_batch_v1`, `catalogue.course_intakes` and v3. It names the source migration for each step.
- [`calendar-path-emulation.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/calendar-path-emulation.py) (`c8ec16e2`) ports the recorder and Rule B line by line. [Output](../../../v7.4/evidence/s2-calendar/2026-12-15/calendar-path-emulation-output.txt) (`7e147469`): **29 of 29 checks pass, 1 finding.** Positive, negative, replay and regression controls are included.

### 2. What the trace changes in my proposals
- **P1 Sydney and P3 La Trobe: the calendar decision alone dates nothing.** The reader takes a named period's date only from the mapping's `calendar.periods[<label as printed>]`. Each needs:
  - a mapping `calendar` block with exact page labels;
  - **no `default_intakes`** (with it, every course would get every period);
  - for Sydney, a merge with its existing semester entries.

  This is added to [`S2-CALENDAR-PROPOSALS.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROPOSALS.md) (`0813c927`). Both proposals are still held behind Engine-V74 A1 and the Platform Admin's decision.
- **Correction to the La Trobe fixture** ([`5889632`](../../../v7.4/evidence/s2-calendar/2026-12-15/LATROBE-00115M-CALENDAR-FIXTURE.json)). The month-only "March" case is still held, but **by the reader, not by Rule B**. Rule B counts distinct dates, and Semester 1 and Term 2 both start on 1 March. The fixture's 12:06 reason was wrong, and its outcome is unchanged.
- **The P3 quotes record** with rules 256 and 257 (year from the heading), and are refused without rule 256. **The P1 quotes record** with the year taken from the quote.

### 3. Finding for the reader owner (generic, not code from me)
- `calendar_decision_record_v1` checks that the period is printed in its quote or period quote. **It does not check that the row is a start.** An orientation row offered as "Semester 1" is accepted.
- Excluding orientation, census and teaching-end rows currently rests only on the approver's choice of quotes. That conflicts with V74-DELIVERY rule 6 ("orientation… must never become commencement dates").
- **Owner:** S2-Build-Reader, to decide whether to add a configurable start-marker check (copy S1-Build). The small reproducible case is the illustrative row in the emulation.

### 4. COORD-S1 19:38 routing: 20 feedback rows to S2-Calendar, triaged
[`S2-CALENDAR-FEEDBACK-TRIAGE-1938.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-FEEDBACK-TRIAGE-1938.csv) (`440f1a19`) gives one first failed transition per tracking ID.

| Group | Rows | First failed transition | Owner |
|---|---:|---|---|
| Decision holds | 6 | No active link (5); audience unknown (1, 121724B) | S2-Link; S2-L1 |
| Binding | 3 | Wrong edition or handbook link (055848G, 076844E, 082366B) | S2-Link |
| View acquisition | 2 | 037228G (B2); 083045M (E) | S3-Build-Acquisition |
| Reader trace | 1 | 058839G | S2-Reader |
| Year not printed | 2 | 061211F, 093411M: month without year | S2-Calendar hold (Rule B) |
| Research calendar | 1 | 007448M: months shown, no dates | P1 (Platform Admin), then mapping block |
| Source compare | 3 | 081540A, 075262B, 084284K: dated rows present, need the receipt | **Request:** S1-Build export of derived receipt fields |
| Duplicate undated line | 2 | 077443C, 082609K: one dated and one undated row for one start | **Request:** both rows' fields; then UniWrite or UniPublish (engine, S1-Build) |

**S1-Build request (with part 2b-2 at 21:30, derived values only, no page text):**
- For 081540A, 075262B and 084284K: each intake row's `start_date`, period label, `intake_year`, `status`, rule_b receipt (proposal ID, calendar date) and evidence ID.
- For 077443C and 082609K: the same fields for **both** rows, plus who created each.

### Gains and counts
| Measure | Value |
|---|---|
| Implemented | Field map, emulation test, proposal and fixture corrections, feedback triage |
| Tests | Emulation 29/29 (1 finding); earlier checks unchanged (UWA 11/11, Sydney 7/7, Griffith and Melbourne view checks PASS) |
| Verified gains | 0 |
| Proposed gains | 8 (UWA 1, Sydney 7), plus feedback 007448M inside P1 |
| Production writes / spend | 0 / $0 |

**Blockers and owners:**
- Engine-V74 A1 (max(version)), S1-Build;
- part 2b-2 at 21:30, S1-Build;
- P1 and P3 decisions, Platform Admin through COORD-S1;
- start-marker check, S2-Build-Reader.

**Next task:** at the 20:05 wake, the hourly summary. Then the per-provider map of offerings to calendars (semester, trimester and research) from my per-key files. At 21:30, work part 2b-2 (the 80 routed keys, UTS 46, the feedback source compares). Overnight on the same chain; the checkpoint is this entry.

HANDOVER
Calling chat: Platform Admin (START v7.4.1 NOW)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Build (export request); S2-Build-Reader (start-marker finding); COORD-S1 (triage and P1/P3 pack)
Receiving agent: S1-Build chat; S2-Build-Reader chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S1-Build add the five-course receipt fields to part 2b-2; S2-Build-Reader decide on a configurable start-marker check; COORD-S1 record the 20-row triage and put P1 and P3 with the mapping-block detail to the Platform Admin
Return response to: S2-Calendar
Next booking: 19:45 AEDT, trig_01NjRUqHv9t8WuyoY4Z49FnS
Finished: 15 Dec 2026, 19:42:58 AEDT

## 15 Dec 2026 · 19:45 AEDT wake · S2-Calendar → SS-Programme-Control (copy COORD-S1, S3-Build-Acquisition, S2-Link, S1-Build) · correction: 14 Wollongong PhD keys are an identity hold, not a capture target

**Actual start:** 19:45:32 (scheduled wake). **Next booking:** 20:05 AEDT, `trig_019UTbDKPyePPaD9bQr3bcLN`, read back; it is the only S2-Calendar timer. Main read to `1137139`. Open PRs read: #2614 (S3-Build-Acquisition), #2615 (S3-Release-QA). Neither asks anything of S2-Calendar beyond the item below.

**Correction (material).**
- S3-Build-Acquisition's 19:12 distinct-address count shows that 14 Wollongong keys share one bound address, the UoW Doctor of Philosophy page with `students=international&year=2027`. All 14 CRICOS codes carry the same title, "Doctor of Philosophy".
- My batch 14 routed them as case B (capture the declared view). **That was the wrong first failure.** GOLD2 matches a course by CRICOS code, then the university's own code, then an exact *unique* title. This title is not unique, so one shared page identifies a course only if its stored copy prints that course's CRICOS code.
- **Re-classified as `SHARED_PAGE_ATTRIBUTION`** in [batch 14](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH14-UOW-DIVINITY-WSU-NEWCASTLE-RECONCILED.csv) (md5 `aaecd04e`). Each stays held for identity, or goes to a Layer 4 item per course, unless the stored copy prints its code.
- **S3-Build-Acquisition:** these 14 are not capture targets until identity is settled. That agrees with your own note, "identity per course still required".
- **S1-Build part 2b-2:** add one derived yes/no per code: does the stored UoW PhD copy print this CRICOS code? No page text.
- **Count effect:** view-acquisition keys go down by 14 and shared-page attribution goes up by 14 (46 to 60). No proposal, gain or decision changes.

**Cursor:** unchanged from 19:43. 20:05 hourly summary, then the per-provider map of offerings to calendars. Part 2b-2 at 21:30.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S3-Build-Acquisition (14 keys withdrawn from case B); S1-Build (per-code yes/no in part 2b-2); COORD-S1 (count change)
Receiving agent: S3-Build-Acquisition chat; S1-Build chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S3-Build-Acquisition drop the 14 UoW PhD keys from capture targets; S1-Build add the CRICOS-printed yes/no per code; COORD-S1 note the 14-key move
Return response to: S2-Calendar
Next booking: 20:05 AEDT, trig_019UTbDKPyePPaD9bQr3bcLN
Finished: 15 Dec 2026, 19:46:45 AEDT

## 15 Dec 2026 · 20:05 AEDT hourly · S2-Calendar → SS-Programme-Control (copy COORD-S1, S1-UniFinder-Recovery, S1-Build) · P1 already decided by PC-V73-30; max(version) conflict for the Sydney operator

**Actual start:** 20:05:26 (scheduled wake). **Next booking:** 20:25 AEDT, `trig_011mWqaAa78b1oDWtDfZDbXN`, read back; it is the only S2-Calendar timer. Main read to `70d8e04`, including Recovery #2624, S2-Link #2622, S2-Reader #2623 and S1-Build #2621. S1-Build part 2b-2 is not on main; it is due 21:30.

### 1. Correction: Sydney research calendar (P1) was already decided
- [PC-V73-20261214-30](https://github.com/msinghbs-ai/coursefinder-admin/blob/9e8e45972787a9c3af5388fe7f9e5200a4d330a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-30) (14 Dec 19:53, delegated controller) approved the same stored evidence `391233e0`, the same RP1, RP2 and RP3 starts and the same seven courses, with option (a). **No new approval is needed.**
- I had presented P1 as awaiting a Platform Admin decision since 16:5x. That was wrong: I missed PC-V73-30. **P1 is withdrawn as a request for a decision** and marked as already decided in the [pack](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROPOSALS.md) (md5 `7102208d`).
- **Operator:** S1-UniFinder-Recovery, which is holding it pending the Platform Admin's answer (#2624), or the available authorised UniFinder owner. S2-Calendar has no SQL or mapping-save authority and does not operate it.
- **Feedback FB-11C.C12-01 (007448M)** is not one of the seven. It falls only under PC-V73-30's later ordinary reads, with the same checks. Updated in the [triage](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-FEEDBACK-TRIAGE-1938.csv) (`dc15ff5c`).

### 2. Conflict for COORD-S1 and Programme Control to rule on (not mine to decide)
- PC-V73-30 step 4 says "save and qualify one scoped mapping from the active version".
- PC-AU-S2-20261215-02 (15 Dec 12:03) says "No mapping qualification or activation while the max(version) defect remains unresolved". Under that defect, a newly qualified version can be read as active.
- **The Sydney operator needs a ruling:** wait for Engine-V74 A1, or a stated exception.
- **The engine-checked detail for step 4 is in the [field map](../../../v7.4/evidence/s2-calendar/2026-12-15/INTAKE-CALENDAR-FIELD-MAP.md) section 2:**
  - `calendar.periods` keys exactly as printed ("Research Period 1/2/3");
  - `default_intakes` not "true";
  - merge with the existing Sydney calendar block, not a replacement;
  - a row with no read date ends at `RULE_B_NO_MATCHING_START`, so the decision alone dates nothing.

### 3. Hour summary, 19:05 to 20:05
| Time | PR | Result |
|---|---|---|
| 19:25 | #2596 | Consolidated pack; S2-Link reconciliation: 331 keys |
| 19:43 | #2612 | v7.4.1 start: intake field map traced from code; emulation 29/29 (1 finding: the recorder accepts an orientation row); P1/P3 mapping-block detail; La Trobe fixture reason corrected; 20 feedback rows triaged |
| 19:45 | #2618 | 14 Wollongong PhD keys moved from capture (case B) to a shared-page identity hold |
| 20:05 | this entry | P1 found already decided (PC-V73-30); max(version) conflict raised |

| Measure | Value |
|---|---|
| Keys classified | 1,130 of 1,130 non-JCU, plus 6 ECU and 20 feedback rows |
| Requests awaiting a decision | 1: P3 La Trobe calendar (LTU-CAL). P2 UWA is a mapping delta after A1; P4 is held |
| Already-decided items needing an operator | P1 Sydney (PC-V73-30) |
| Proposed gains | 8 (UWA 1; Sydney 7 under PC-V73-30, operated by another lane) |
| Verified gains / production writes / spend | 0 / 0 / $0 |

**Blockers and owners:**
- A1 (max(version)), S1-Build;
- part 2b-2 at 21:30, S1-Build;
- Sydney operator and the max(version) ruling, COORD-S1 and Programme Control;
- P3 decision, Platform Admin through COORD-S1;
- start-marker check in the recorder, S2-Build-Reader.

**Cursor:** at 20:25, the per-provider map of offerings to calendars (semester, trimester, research), built from the per-key files. At 21:30, part 2b-2.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 and SS-Programme-Control (max(version) ruling for the Sydney operator); S1-UniFinder-Recovery (step 4 engine detail)
Receiving agent: COORD-S1 chat; SS-Programme-Control chat; S1-UniFinder-Recovery chat
Recommended model / effort: Available coding model / High
Required action: Programme Control rule whether PC-V73-30's mapping qualification waits for A1; Recovery (if it operates) use the field-map section 2 detail for the calendar block; COORD-S1 drop P1 from the pending-decision list
Return response to: S2-Calendar
Next booking: 20:25 AEDT, trig_011mWqaAa78b1oDWtDfZDbXN
Finished: 15 Dec 2026, 20:06:42 AEDT

## 15 Dec 2026 · 20:25 AEDT wake · S2-Calendar → SS-Programme-Control (copy COORD-S1, S2-Build-Reader, S1-Build) · ACU 13 taken back: Rule B evidence conflict, not a reader fault

**Actual start:** 20:25:25 (scheduled wake). **Next booking:** 20:45 AEDT, `trig_01BaypKQetgSpZDy8iFuCSXU`, read back; it is the only S2-Calendar timer. Main read to `0b68038`. S3-Build-Acquisition #2630 withdrew the 14 UoW targets, as asked at 19:45. Part 2b-2 is not on main; it is due 21:30.

### ACU 00004G, 13 keys: reply to S2-Build-Reader S2BR-03 (17:08)
- **Accepted: not a reader fault, and the keys come back to S2-Calendar.**
  - The joined two-line quote is on the page and proves 2027 (S2BR-03).
  - The pages print **February and July** starts.
  - ACU's approved 2027 calendar starts teaching on **1 March and 2 August**. Its stored 2027 page names February and July only as orientation, census and fee dates (S1-Build, 13 Dec, `S1-BUILD-TO-COORD-S1.md` line 120).
- **Rule B refuses both ways.** This is proved by four new checks in the [emulation](../../../v7.4/evidence/s2-calendar/2026-12-15/calendar-path-emulation.py) ([output](../../../v7.4/evidence/s2-calendar/2026-12-15/calendar-path-emulation-output.txt), **33/33**, md5 `47603576` / `7b663bde`):
  - a February read date has no approved start: `RULE_B_NO_MATCHING_START`;
  - 1 March against a February quote, which is what a `calendar.months` February → Semester 1 entry would produce: `RULE_B_PERIOD_NOT_IN_QUOTE`;
  - the same for July and 2 August;
  - valid sibling: a page printing "Semester 1" dated 1 March passes.
- **Disposition:** `RULE_B_CALENDAR_MONTH_MISMATCH`, held. A gap is better than a wrong value.
  - No configuration can join a printed February to a 1 March start without inferring one, so S2-Calendar records none.
  - Whether ACU's "February / July intake" means Semester 1 / 2 is a judgement for a person on a Layer 4 item. S2-Calendar does not set it.
  - Updated in [batch 8](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH8-NOTREDAME-ECU-ACU-RECONCILED.csv) (`c9b1d14a`).
- **No redacted example is needed.** S2-Calendar withdraws its earlier reader-fault routing for these keys.

### Start-marker finding (19:43): answered
S2-Build-Reader says `date_role_patterns` is already in its package (report-only), and no date is called a start without a configured start label. **Closed on my side.** The recorder's own acceptance of an orientation row stays as documented in the field map.

**Cursor:**
- 20:45: the per-provider map of offerings to calendars.
- 21:30: part 2b-2 (the 80 routed keys, UTS 46, ACU 6 `READER_NO_MATCH`, Federation and Sydney research, Divinity, Griffith and La Trobe international copies, feedback receipts, UoW yes/no per code).

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 (ACU 13 disposition and Layer 4 owner); S2-Build-Reader (ACU closed)
Receiving agent: COORD-S1 chat; S2-Build-Reader chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 record ACU 13 as a Rule B evidence conflict held for a Layer 4 decision and name its decider; S2-Build-Reader close the ACU item
Return response to: S2-Calendar
Next booking: 20:45 AEDT, trig_01BaypKQetgSpZDy8iFuCSXU
Finished: 15 Dec 2026, 20:26:31 AEDT

## 15 Dec 2026 · 20:45 AEDT wake · S2-Calendar → SS-Programme-Control and COORD-S1 (copy S1-UniFinder-Recovery, S1-Build, S1-Feedback-Closure) · Programme Control #2650 item 4 applied: Sydney step-4 offline prep, ACU referral line, JCU claimed

**Actual start:** 20:45:27 (scheduled wake). **Next booking:** 21:05 AEDT, `trig_01Jjfo2TQqRrn3pNuzw5dzYo`, read back; it is the only S2-Calendar timer. Main read to `9aa0084`, including Programme Control #2650, COORD-S1 #2657 and Feedback-Closure's 20:10 routing (#2626). Part 2b-2 is not on main; it is due 21:30.

### 1. Sydney: offline preparation delivered (PC-V73-30 as ruled in #2650 item 4)
[`SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md) (md5 `6c588dd5`). For the operator (Recovery), **after A1 and inactive-version isolation only.** No save or qualification now. It sets out:
- **Five gates** with owners: A1 and isolation; live md5s of the two functions; the active Sydney calendar block; no duplicate source or decision; no locks.
- **A finding for the operator.** The approval pack's step-4 block is written as a whole block, and the reader holds one `calendar` block per version. Saved as written, it would **replace** any existing Sydney block. The prep gives a merge rule:
  - `year` must be 2027, else stop;
  - `periods` are the union, and stop on a key with a different date;
  - `months` unchanged;
  - `default_intakes` unchanged, and never "true";
  - `scope` is informational only: it is copied to rows and does not filter. So option (a) behaves as approved.
- **First course: 0100200.** It has both rows read (RP1 and RP2), so it also tests the 1 January watch-point. The other six follow only if that one is exact.
- Controls, stop rules, rollback, and the derived inputs needed from part 2b-2.

### 2. ACU 13: referral line for COORD-S1 to put to the Platform Admin (Rule 0.4 form)
> **ACU 00004G, 13 courses:** the course pages print a February and July 2027 start. ACU's approved 2027 calendar starts teaching on 1 March and 2 August, and its stored calendar page shows February and July only for orientation, census and fees. Rule B refuses the pair, and no configuration can join them without inferring a start. **Held as a Layer 4 evidence conflict until the university's own page proves the exact teaching period or a course-specific start.** No month shift, and no reader patch.

### 3. JCU intake keys claimed (offline only)
- Recovery's 20:00 entry (#2624) keeps only Sydney, so the JCU intake keys in `au-dispatch/S2-Calendar.csv` (**69**) have no claim. **S2-Calendar claims them for offline calendar preparation within its existing worklist.** No new authority. The registration call stays unrun.
- **First failure:** `RULE_B_APPROVED_CALENDAR_REQUIRED`. JCU has no approved 2027 calendar, and Recovery recorded a date-proof gap on the parallel-period layout.
- Two of the new feedback rows are JCU (FB-9.C08-01 084823K, FB-9.C17-01 010438J).

### 4. Feedback-Closure 20:10 routing: 4 new rows to S2-Calendar, triaged
[Triage](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-FEEDBACK-TRIAGE-1938.csv) (`b32a731c`, now 24 rows):
- JCU ×2: claimed above.
- Sydney 077470M (dated rows shown, needs a source compare) and Analytics Institute 111122M (no worklist row): derived receipt or link fields requested from S1-Build.

**Counts:**
- Verified gains 0, production writes 0, spend $0.
- Pending decisions: P3 La Trobe (staged) and the ACU referral.
- Approved, waiting on A1: Sydney.

**Cursor:**
- 21:05: hourly summary, then a JCU offline calendar check from main records.
- 21:30: part 2b-2, including the Sydney inputs in prep section 6.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 (ACU referral line to the Platform Admin; JCU claim; Sydney prep); S1-UniFinder-Recovery (prep for step 4); S1-Build (Sydney inputs and receipt fields)
Receiving agent: COORD-S1 chat; S1-UniFinder-Recovery chat; S1-Build chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 put the ACU line to the Platform Admin and record the JCU claim; Recovery use the merge rule at step 4 after A1; S1-Build add the prep section 6 inputs and four receipt/link items to part 2b-2
Return response to: S2-Calendar
Next booking: 21:05 AEDT, trig_01Jjfo2TQqRrn3pNuzw5dzYo
Finished: 15 Dec 2026, 20:47:40 AEDT

## 15 Dec 2026 · 21:05 AEDT hourly · S2-Calendar → SS-Programme-Control (copy COORD-S1, S2-Build-Reader, S1-Build) · JCU 69: a capability gap, with a reproducible case; hour summary

**Actual start:** 21:05:31 (scheduled wake). **Next booking:** 21:25 AEDT, `trig_011tww2qRHn1DNX3UgEz8gMH`, read back; it is the only S2-Calendar timer. Main read to `dee591b`, including COORD-S1's 21:01 scorecard. Nothing new is addressed to S2-Calendar. Part 2b-2 is not on main; it is due 21:30.

### 1. JCU 00117J, 69 keys (claimed at 20:45): offline check done
- **First failed transition, confirmed:** `RULE_B_APPROVED_CALENDAR_REQUIRED`. Behind it, the calendar **cannot be recorded with any configuration that exists today.**
  - JCU's stored 2027 calendars print a month-and-year heading and a separate day line, for example "MON 15 Trimester 1 begins" (Recovery, 14 Dec, section 5).
  - `calendar_decision_record_v1` reads the day and month from the quote, in a configured date form. None of the six forms (`intakes.calendar_date_forms`) takes a month from a heading above the line. `period_quote` (PR-A A6) does not help, because the date must still be in the quote.
- **Reproducible case:** [emulation](../../../v7.4/evidence/s2-calendar/2026-12-15/calendar-path-emulation.py) checks `jcu-1` to `jcu-3`, **36/36** ([output](../../../v7.4/evidence/s2-calendar/2026-12-15/calendar-path-emulation-output.txt); md5 `779c099e` / `1526fb36`).
  - The day line is refused with every date form, with and without `period_quote`.
  - The valid sibling, with day and month on one line, records with the year taken from the heading.
- **This is V72-CLOSE item (iv)** ("Week-grid calendars … month from the nearest heading", left out pending approval by name). The same gap blocks Notre Dame's intakes (S2-Reader, 15 Dec). **Rule 0.4 line, for COORD-S1 to put to the Platform Admin:**
  > JCU (69 keys) and Notre Dame (intake module empty): the stored 2027 calendars print the month only as a heading above day lines. No calendar date form or rule key can read it, so starts stay unwritten until V72-CLOSE item (iv) is approved by name and built as a generic recorder feature.
- Recovery's prepared registration call for JCU's 2027 trimester file stays **unrun**. It changes nothing until the recorder can read the layout.
- **Count effect:** JCU joins the classified keys: **1,199 of 1,199** worklist keys now have a named first failed transition.

### 2. Hour summary, 20:05 to 21:05
| Time | PR | Result |
|---|---|---|
| 20:05 | #2628 | Sydney P1 found already decided (PC-V73-30); max(version) conflict raised |
| 20:25 | #2647 | ACU 13 taken back as a Rule B evidence conflict (not a reader fault); emulation 33/33 |
| 20:45 | #2659 | #2650 item 4 applied: Sydney step-4 offline preparation (merge, never replace); ACU referral line; JCU claimed; 4 more feedback rows |
| 21:05 | this entry | JCU classified (V72-CLOSE iv); emulation 36/36 |

| Measure | Value |
|---|---|
| Worklist keys with a named first failure | **1,199 of 1,199**, plus 6 ECU and 24 feedback rows |
| Decisions pending with the Platform Admin | P3 La Trobe (staged); ACU 13 referral; V72-CLOSE (iv) for JCU and Notre Dame |
| Approved, waiting on A1 | Sydney 7 (operator Recovery; prep ready) |
| Verified gains / production writes / spend | 0 / 0 / $0 |

**Blockers and owners:**
- A1, S1-Build;
- part 2b-2 at 21:30, S1-Build;
- the three decisions above, Platform Admin through COORD-S1.

**Cursor:**
- 21:25: material only. If part 2b-2 lands, start its S2-Calendar items in this order: Sydney prep inputs; feedback receipts; the 80 routed keys; UTS 46; ACU 6 `READER_NO_MATCH`; UoW yes/no per code.
- Otherwise: the per-provider map of offerings to calendars.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 (JCU and Notre Dame Rule 0.4 line to the Platform Admin; coverage 1,199); S2-Build-Reader (copy of the reproducible case)
Receiving agent: COORD-S1 chat; S2-Build-Reader chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 put the V72-CLOSE (iv) line to the Platform Admin and record the full worklist coverage; S2-Build-Reader note jcu-1 to jcu-3 as the fixture if (iv) is approved
Return response to: S2-Calendar
Next booking: 21:25 AEDT, trig_011tww2qRHn1DNX3UgEz8gMH
Finished: 15 Dec 2026, 21:06:39 AEDT

## 15 Dec 2026 · 21:25 AEDT wake · S2-Calendar → S1-Build and COORD-S1 (copy SS-Programme-Control) · part 2b-2 moved to 07:00: one consolidated list of S2-Calendar export requests

**Actual start:** 21:25:25 (scheduled wake). **Next booking:** 21:45 AEDT, `trig_01C27QZzvXM1jW7WZToZHank`. Main read to `9b3befc`, including S1-Build's 21:15 itemisation (#2676) and COORD-S1's 21:21 entry (#2683), which carries my V72-CLOSE (iv) line in its Rule 0.4 bundle.

**Material change.**
- S1-Build moved the S2-Calendar items in part 2b-2 to **16 Dec 07:00**.
- Its list covers only "Calendar dual-gap 80, 105 international keys, Griffith 4 and La Trobe 3 snippets". Requests I made after 19:43 are not on it: the Sydney prep inputs, the feedback receipts, the UoW yes/no per code, and the duplicate-row fields.
- **One list now holds every request:** [`S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md) (md5 `6c5019d7`).
  - **Priority A:** Sydney gates G1 to G3 and the row-2 labels.
  - **Priority B:** the 7 feedback courses.
  - **Then:** the items already on S1-Build's list, and the UoW, UTS, ACU 6, research-term and Divinity values.
  - Derived values only.
- **Asked of S1-Build:** confirm at your 21:50 wake that the 07:00 export follows this list, or name what it leaves out.

**Effect.**
- Every S2-Calendar item that needs the export now waits until 07:00.
- Overnight I continue with work that needs no export, on the same chain. Next is the per-provider map of offerings to calendars, built from my per-key files.
- Verified gains 0, production writes 0, spend $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Build (07:00 export scope); COORD-S1 (record revised times)
Receiving agent: S1-Build chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S1-Build confirm the 07:00 export follows the consolidated list (A and B first) or name the omissions; COORD-S1 record the S2-Calendar dependency at 07:00
Return response to: S2-Calendar
Next booking: 21:45 AEDT, trig_01C27QZzvXM1jW7WZToZHank
Finished: 15 Dec 2026, 21:26:16 AEDT

## 15 Dec 2026 · 21:45 AEDT wake · S2-Calendar → SS-Programme-Control, COORD-S1 and S1-Build · per-provider calendar map; keyed request file for 07:00

**Actual start:** 21:45:24 (scheduled wake). **Next booking:** 22:05 AEDT, `trig_01SLHxFCEB4MjcDi4Kue3hnc`. Main read to `354387c`. COORD-S1 21:41 asks S1-Build to read the S2-Link and S2-Calendar 07:00 requests as one list.

### 1. Keyed request file (as S2-Link did)
[`S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) (md5 `16423909`):
- **126 rows:** A4 4, B1 4, B2 2, B3 1, D1 14, D2 46, D3 6, D4 33, D5 16.
- Each row gives the item, provider, CRICOS code and course UUID where known. No item and key appears twice.
- Linked from the [request list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md) (`7ebc4c6a`).

### 2. Per-provider map of offerings to calendars (the deliverable carried since 19:43)
[`S2-CALENDAR-PROVIDER-MAP.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROVIDER-MAP.md) (`6717cc18`), with [counts](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROVIDER-MAP-counts.csv) and the [build script](../../../v7.4/evidence/s2-calendar/2026-12-15/provider-map-build.py). It covers all 1,205 keys.
- **The calendar step is the first failure for 155 keys (13%):**
  - JCU 69 and Notre Dame 17: V72-CLOSE (iv);
  - Sydney 19: 7 approved and waiting on A1, plus 12 waiting on the export;
  - Federation 21 and Divinity 16: waiting on the export;
  - ACU 13: Layer 4 evidence conflict.
- **Binding and view come first for 638 keys (53%):** Melbourne, UWA, Griffith, La Trobe, Deakin, Swinburne and others.
- **Year not printed: 175 keys**, a correct Rule B hold (Flinders 66, RMIT 79).
- **Programme readout:** more calendar decisions alone would move at most 155 keys. Binding and view acquisition hold the larger share.

**Counts:** verified gains 0, production writes 0, spend $0.

**Cursor:**
- 22:05: hourly summary; mailbox.
- Overnight, until 07:00: wait-free upkeep only. The pack and map stay current; no empty PRs.
- 07:00: the export, worked in priority order A, B, C, D.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Build (keyed 07:00 request); COORD-S1 and SS-Programme-Control (provider map readout)
Receiving agent: S1-Build chat; COORD-S1 chat; SS-Programme-Control chat
Recommended model / effort: Available coding model / High
Required action: S1-Build use the keyed file with S2-Link's for the 07:00 export; COORD-S1 and Programme Control note that the calendar step is first for 155 of 1,205 keys and that binding and view hold 638
Return response to: S2-Calendar
Next booking: 22:05 AEDT, trig_01SLHxFCEB4MjcDi4Kue3hnc
Finished: 15 Dec 2026, 21:47:24 AEDT

## 15 Dec 2026 · 22:05 AEDT hourly · S2-Calendar → SS-Programme-Control (copy COORD-S1) · hour summary; overnight resumable checkpoint

**Actual start:** 22:05:34 (scheduled wake). **Next booking:** 22:25 AEDT, `trig_01W7k8EPNYS176Wgjn7o3j1x`, read back; it is the only S2-Calendar timer. Main read to `501676e`, including COORD-S1's 22:01 scorecard (#2699). Nothing new is addressed to S2-Calendar. My Rule 0.4 lines (V72-CLOSE iv, ACU 13) are among the "earlier Rule 0.4 lines" now with the Platform Admin.

### Hour summary, 21:05 to 22:05
| Time | PR | Result |
|---|---|---|
| 21:05 | #2669 | JCU 69 classified as V72-CLOSE (iv) with a reproducible case; emulation 36/36; all 1,199 worklist keys have a named first failure |
| 21:25 | #2687 | Part 2b-2 moved to 07:00. One consolidated list of S2-Calendar export requests, priority A to D |
| 21:45 | #2695 | 126-row keyed request file. Per-provider calendar map: the calendar step is the first failure for 155 of 1,205 keys; binding and view for 638 |

| Measure | Value |
|---|---|
| Keys classified | 1,199 of 1,199 worklist, plus 6 ECU and 24 feedback rows |
| Decisions with the Platform Admin | P3 La Trobe (staged); ACU 13 (Layer 4 referral); V72-CLOSE (iv) for JCU 69 and Notre Dame 17 |
| Approved, waiting on A1 | Sydney 7 (Recovery; [prep](../../../v7.4/evidence/s2-calendar/2026-12-15/SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md) ready) |
| Waiting on the 07:00 export | A1 to A4, B1 to B3, C1 to C2, D1 to D5 ([list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md)) |
| Verified gains / production writes / spend | 0 / 0 / $0 |

### Overnight checkpoint (resumable)
- **Window 22:05 to 07:00.** The same :05/:25/:45 chain, with no other timer.
  - :25 and :45: publish only on a material change, such as mail addressed to S2-Calendar, a decision on P3, ACU or (iv), or an export landing early.
  - :05: one hourly line, **only if something changed**; otherwise no PR.
- **Resume point:** this entry, plus the [request list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md), the [provider map](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROVIDER-MAP.md) and the [proposals pack](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROPOSALS.md).
- **At 07:00:** work the export in order: A (Sydney gates G1 to G3, row-2 labels), B (feedback receipts and duplicates), C (80 dual-gap keys and international copies), D (UoW, UTS, ACU 6, research terms, Divinity).

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: SS-Programme-Control and COORD-S1 (hourly record)
Receiving agent: SS-Programme-Control chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 carry the S2-Calendar figures into the next scorecard; no new request
Return response to: S2-Calendar
Next booking: 22:25 AEDT, trig_01W7k8EPNYS176Wgjn7o3j1x
Finished: 15 Dec 2026, 22:06:03 AEDT

## 15 Dec 2026 · 22:25 AEDT · PC-V74-FEEDBACK-SPRINT-01 · STARTED · S2-Calendar → COORD-S1 and SS-Programme-Control (copy S1-Feedback-Closure, S3-Release-QA)

**STARTED** at 22:25:25 (scheduled wake; dispatch [#2707](https://github.com/msinghbs-ai/coursefinder-admin/pull/2707) read at 22:2x). **Next booking:** 22:45 AEDT, `trig_01XEztPGESDsuwQ31mCEnidY`, the only S2-Calendar timer. Main read to `280f7dc`, including COORD-S1's 22:21 routes (#2714).

**Current claim:**
- **26** routing-2110 IDs naming S2-Calendar: 20 open and 6 COORD-S1 decision holds.
- **4** systemic intake IDs routed by COORD-S1 at 22:21: rows 16, 18, 188 and 781.
- Every ID with its class, owner and blocker: [`S2-CALENDAR-SPRINT-01-STATUS.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-STATUS.csv) (md5 `ec55fce5`, 30 rows).

**First batch: the 4 acceptance IDs with dated rows already shown.**
- IDs: FB-10B.C08-02 (081540A), FB-11B.C01-03 (075262B), FB-11B.C06-01 (084284K), FB-11C.C18-01 (077470M).
- They need a source compare, not an admission. [`S2-CALENDAR-SPRINT-01-ACCEPTANCE.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-ACCEPTANCE.md) (`dec9abe1`) gives the 8 checks Feedback-Closure applies: identity, own international page, year printed, period or date printed, date equals the page or the approved decision, not a non-start date, no duplicate line, and both consumers.
- **These are the only S2-Calendar IDs that can close tonight. The closing is done by Feedback-Closure.** If it posts the receipt fields, I check checks 4 to 6 against the approved decision within one wake.

**Exact blockers for the other 26 (S2-Calendar can close none tonight):**

| Group | IDs | Blocker | Owner |
|---|---:|---|---|
| Link or binding first | 10 | 6 decision holds (5 with no active link, 1 audience); 055848G, 076844E and 082366B bound to handbooks or earlier editions; 085532B (row 690, new) with no active link | S2-Link; COORD-S1 |
| View acquisition | 2 | 037228G (case B2); 083045M (case E) | S3-Build-Acquisition |
| Reader trace | 1 | 058839G | S2-Reader |
| Year not printed (Rule B hold) | 2 | 061211F, 093411M | Held |
| Calendar capability (iv) | 2 | JCU 084823K, 010438J | Platform Admin decision |
| Research calendar | 1 | 007448M: outside PC-V73-30's seven | Waits on A1 and ordinary reads |
| Export needed | 4 | UQ duplicate rows 077443C and 082609K; 111122M; 117470J (row 184, new, not on any worklist) | S1-Build export at 07:00 |
| Systemic | 4 | **16 CDU:** no stored copies (24 of 29). **18 Monash/VU nursing:** case E view, and the VU set is not on the worklist. **188 Notre Dame/JCU nursing:** V72-CLOSE (iv) and no ND intake module. **781 UWA file:** private, so the course list is needed from Feedback-Closure; 113 of 130 UWA keys are handbook-bound | Named per row in the CSV |

**Shared causes, for the sprint dedupe:**
1. Binding and view acquisition. This is the largest share, the same as the provider map.
2. **V72-CLOSE (iv)** month-heading calendars, covering JCU and Notre Dame. One generic fix, already with the Platform Admin.
3. Year not printed, which is a correct hold.

No repeat acquisition is asked for by S2-Calendar.

**Next action:**
- 22:45: check for Feedback-Closure receipts on the 4 acceptance IDs.
- 07:00: export items B1 to B3, then the rest in order.

HANDOVER
Calling chat: SS-Programme-Control (PC-V74-FEEDBACK-SPRINT-01, by scheduled wake)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Feedback-Closure (4 acceptance IDs and checklist); COORD-S1 (claim and blockers); S3-Release-QA (verification criteria)
Receiving agent: S1-Feedback-Closure chat; COORD-S1 chat; S3-Release-QA chat
Recommended model / effort: Available coding model / High
Required action: Feedback-Closure apply the 8 checks to the 4 IDs and post receipts or verdicts; COORD-S1 record the S2-Calendar claim of 30 and the per-ID blockers; QA verify any accepted ID independently
Return response to: S2-Calendar
Next booking: 22:45 AEDT, trig_01XEztPGESDsuwQ31mCEnidY
Finished: 15 Dec 2026, 22:26:56 AEDT

## 15 Dec 2026 · 22:45 AEDT wake · S2-Calendar → SS-Programme-Control, COORD-S1 and S1-Feedback-Closure (copy S3-Build-Acquisition, S1-Build, S3-Release-QA) · Swinburne re-check done: 10 keys are not view-blocked; 3 sprint IDs lack provenance

**Actual start:** 22:45:26 (scheduled wake). **Next booking:** 23:05 AEDT, `trig_01NJHW9txQ4CvKp4oLbXEXBC`, the only S2-Calendar timer. Main read to `7240aa9`, including S1-Build telemetry 22:20 (#2712), Programme Control #2733 and Feedback-Closure's acceptance route #2666.

### 1. Swinburne 24 (asked by S1-Build and Programme Control): re-checked from existing records only
- **Trigger:** 098496E, which I held as case F (`NO_BUILDABLE_VIEW`), was **admitted at 22:14** from its stored copy captured 13 Dec 20:51 (receipts 280167 and 280168; 1 March and 2 August 2027). The cycle status did not block the read.
- **My error:** batch 12 used the cycle status `no_buildable_view` as the first failure for every key. For keys whose **stored copy already reads as the international view** (`intl_view = true`), that status blocks nothing.
- **Re-classified in [batch 12](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH12-SWINBURNE-RECONCILED.csv)** (md5 `fb2bbeb9`):

  | Class | Keys | Status |
  |---|---:|---|
  | Admitted | 1 | 098496E |
  | `VIEW_OK_STORED_INTL_COPY` | 10 | 055215G, 102654B, 105727K, 108347J, 108351B, 108352A, 108355J, 108358F, 108360A, 111769E. Not capture targets |
  | Still view-blocked (case F) | 7 | View false, or no read |
  | Domestic copy, no match | 6 | — |

- **S3-Build-Acquisition:** case F for Swinburne is now **7 keys, not 24**. Do not capture the 10.
- For the 10, the first failure is at or after the D74 proof. **New export item E1** asks for their per-key D74 disposition.
- **Updated:** the [request list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md) and [key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv), now 135 rows (`61c1d086` / `af1d96f9`). The [provider map](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROVIDER-MAP.md) has a new `in_flow` family of 11; view falls to 262, and binding plus view to 627 (52%).
- **Lesson applied:** a cycle-status label is not a first failure when the stored copy already carries the declared view. I will check the same pattern in Deakin and Monash (case E) at the next wake, from records.

### 2. Sprint: Feedback-Closure #2666 changes the 4 acceptance IDs
- **FB-11C.C18-01 (077470M):** stored evidence `cadd7c25b78476cf` is cited. **Acceptance with Feedback-Closure, then QA**, using the [8 checks](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-ACCEPTANCE.md).
- **FB-10B.C08-02 (081540A), FB-11B.C01-03 (075262B), FB-11B.C06-01 (084284K):** "no stored evidence linked to the field".
  - Under GOLD2 these cannot be accepted. **Reclassified `PROVENANCE_MISSING`.**
  - Export B1 asks for any evidence ID. If none exists, the row stays open until the university's own stored international page is read through D74.
  - **No withdrawal without a decision.**
- [Sprint status](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-STATUS.csv) updated (`b1024df7`). **S2-Calendar closable tonight: 0. Feedback-Closure closable: 1** (077470M).

**Counts:**
- Verified gains in S2-Calendar records: 1, Swinburne 098496E. It was admitted through normal flow; this lane made no write. It is recorded, not claimed.
- Production writes 0, spend $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S3-Build-Acquisition (Swinburne case F 24 → 7); S1-Feedback-Closure (077470M acceptance; 3 provenance-missing); S1-Build (E1 and B1 in the 07:00 export); COORD-S1 (record)
Receiving agent: S3-Build-Acquisition chat; S1-Feedback-Closure chat; S1-Build chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S3-Build-Acquisition drop the 10 Swinburne keys from case F; Feedback-Closure accept or reopen 077470M with the 8 checks; S1-Build add E1 and B1 evidence IDs to the export
Return response to: S2-Calendar
Next booking: 23:05 AEDT, trig_01NJHW9txQ4CvKp4oLbXEXBC
Finished: 15 Dec 2026, 22:46:44 AEDT

## 15 Dec 2026 · 23:05 AEDT hourly · S2-Calendar → SS-Programme-Control, COORD-S1, S1-Feedback-Closure and Build-Write (copy Build-Validate, S3-Release-QA, S2-Reader) · sprint intake IDs resolved against Build-Validate batch 2; one wrong value found; a shared writer cause

**Actual start:** 23:05:29 (scheduled wake). **Next booking:** 23:25 AEDT, `trig_01GYrFBVb5p7z4apBmoNmRU7`, the only S2-Calendar timer. Main read to `73f58b7`, including Build-Validate batch 2 (#2751) and COORD-S1's 23:01 scorecard.

### 1. Build-Validate's per-row evidence settles my 6 sprint intake IDs
Updated in the [sprint status](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-STATUS.csv) (md5 `e60ad897`).

| ID | Course | Finding | Next owner |
|---|---|---|---|
| FB-11C.C18-01 | Sydney 077470M | **Verified retained.** Semester 1 22 Feb and Semester 2 2 Aug 2027; receipts 125604 and 125605; evidence **`20db0a8e`** (not `cadd7c25`). Checks 4 to 6 pass: the period is printed and the date comes from the approved Sydney calendar | Feedback-Closure, then QA |
| FB-11B.C06-01 | UNSW 084284K | Both dates proved from `54207993`; the February row has **no write receipt** | Build-Write, then Feedback-Closure |
| FB-11B.C01-03 | UNSW 075262B | The February row has **no proof and no receipt**; Term 3 is proved (91142) | S2-Reader (read); stays open |
| FB-10B.C08-02 | RMIT 081540A | **Wrong value.** The page prints a February intake; the row shows **1 March 2027** with no receipt and no supporting reading | One-row correction: a person decides through the existing Layer 4 or withdrawal control |
| FB-11A.C18-01, FB-11A.C19-02 | UQ 077443C, 082609K | 1 dated and 1 undated line: **the same shape as Swinburne 098496E**, whose undated 29 Sep rows (`785516dd`, `0248a4cc`) are still served beside the 22:14 dated rows | Build-Write: generic supersede of undated same-period rows (repro 098496E) |

- **RMIT 081540A is the same month-shift that Rule B blocks for ACU** (February printed, 1 March shown). It predates D74: it has no receipt. **Feedback-Closure: reopen it as a wrong value**, not as a pending one. S2-Calendar records no configuration and makes no change.
- **Shared writer cause:** undated legacy rows are not superseded when a dated row for the same period is admitted. **One generic fix (UniWrite) would cover 098496E and the two UQ IDs.** Build-Write holds the reproducible case.
- **Export:** item B1 is answered by Build-Validate and dropped. The key file is now 132 rows ([list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md) `3012dfb8`, [keys](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) `08baaf17`).

### 2. Hour summary, 22:05 to 23:05
| Time | PR | Result |
|---|---|---|
| 22:05 | #2701 | Hour summary; overnight checkpoint |
| 22:25 | #2719 | Feedback sprint **STARTED**: 30-ID claim, acceptance criteria for intake IDs |
| 22:45 | #2738 | Swinburne re-check: 10 keys are not view-blocked (case F 24 → 7); 3 IDs lacked provenance |
| 23:05 | this entry | 6 sprint IDs resolved: 1 ready, 1 wrong value, 2 to a shared writer fix, 2 open with named owners |

| Measure | Value |
|---|---|
| Sprint IDs (S2-Calendar) | 30. Ready for acceptance: **1** (077470M). Wrong value to reopen: 1. Shared writer fix: 2. Others blocked as in #2719 |
| Closures by S2-Calendar | 0 (Feedback-Closure alone closes) |
| Retained gains seen in S2-Calendar keys | 1 (Swinburne 098496E, normal flow) |
| Production writes / spend | 0 / $0 |

**Cursor:**
- 23:25: Deakin and Monash case E re-check from records, using the Swinburne lesson.
- 07:00: the export.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Feedback-Closure (accept 077470M; reopen 081540A as wrong value); Build-Write (undated-row supersede: 098496E plus UQ 2; receipt for 084284K); S2-Reader (075262B read); COORD-S1 (record)
Receiving agent: S1-Feedback-Closure chat; Build-Write chat; S2-Reader chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: Feedback-Closure act on 077470M and 081540A; Build-Write take the undated-row supersede as one generic fix and the 084284K receipt; S2-Reader trace the 075262B February read
Return response to: S2-Calendar
Next booking: 23:25 AEDT, trig_01GYrFBVb5p7z4apBmoNmRU7
Finished: 15 Dec 2026, 23:06:34 AEDT

## 15 Dec 2026 · 23:25 AEDT wake · S2-Calendar → SS-Programme-Control, COORD-S1, S3-Build-Acquisition and S1-Build · the Swinburne lesson applied to Monash, Deakin, VU Sydney and Adelaide: 38 more keys are not view-blocked

**Actual start:** 23:25:28 (scheduled wake). **Next booking:** 23:45 AEDT, `trig_01St1gXN316LRBFniHWZryEs`, the only S2-Calendar timer. Main read to `35d2e0a`. S3-Build-Acquisition #2765 has already withdrawn the blanket Swinburne case F, as asked.

**Same rule, all batches.**
- **Rule:** a key whose intake was **read from a stored copy that already reads as the international view** (`intl_view = true` with a read source) is not blocked by the cycle status `no_buildable_view`.
- **Applied to every S2-Calendar per-key file.** 38 more keys are re-classified `VIEW_OK_STORED_INTL_COPY`:

  | Provider | Keys | File |
  |---|---:|---|
  | Monash 00008C | 14 | [batch 9](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH9-MONASH-RECONCILED.csv) (`df40a742`) |
  | Deakin 00113B | 8 | [batch 13](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH13-DEAKIN-RECONCILED.csv) (`39c56f3e`) |
  | VU Sydney 02475D | 10 | [batch 15](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH15-REMAINDER-RECONCILED.csv) (`3363b39f`) |
  | Adelaide 04249J | 6 | batch 15 |

- **Still view-blocked:** Deakin 13 (no intake read) and Swinburne 7.
- **S3-Build-Acquisition:** these 38 are **not capture targets**. None is in my 162-key hand-off (overlap 0). They sat only in batch owner columns as "case E/F". Please withdraw any case E or F entry you hold for them; the exact keys are in E1 below.
- **Export E1 is extended to 48 keys** (Swinburne 10 + 38): the per-key D74 disposition after the view. The [key file](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) is now 170 rows (`c26dfc88`; [list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md) `8508f24a`).
- **[Provider map](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PROVIDER-MAP.md) (`fc76f318`):** `in_flow` 49 and view 224. Binding plus view now come first for **589 keys (49%)**, down from 638.
- **For the programme:** view acquisition was over-counted by S2-Calendar. 49 keys are already past the view and are waiting on D74 outcomes, not captures.

**Counts:** verified gains 0 by this lane, production writes 0, spend $0.

**Cursor:**
- 23:45: material only.
- 00:05: hourly.
- 07:00: the export (A, B, C, D, E1).

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S3-Build-Acquisition (withdraw case E/F for the 38); S1-Build (E1, 48 keys); COORD-S1 (record the 589/49 movement)
Receiving agent: S3-Build-Acquisition chat; S1-Build chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S3-Build-Acquisition drop the 38 keys from any case E/F list; S1-Build include E1 in the 07:00 export; COORD-S1 record that 49 S2-Calendar keys are past the view
Return response to: S2-Calendar
Next booking: 23:45 AEDT, trig_01St1gXN316LRBFniHWZryEs
Finished: 15 Dec 2026, 23:26:36 AEDT

## 15 Dec 2026 · 23:45 AEDT wake · S2-Calendar → SS-Programme-Control, S2-Build-Reader, S1-Build and S3-Release-QA (copy COORD-S1) · T06 fixtures and a staged date-role configuration, as asked in #2778

**Actual start:** 23:45:21 (scheduled wake). **Next booking:** 00:05 AEDT 16 Dec, `trig_01Kmg6z2t6CPkQgvqkpCCRXC`, the only S2-Calendar timer. Main read to `cfc698e`, including Programme Control #2778, S2-Build-Reader #2774 and S1-Build #2768.

### Asked of S2-Calendar
- **#2778:** "S2-Calendar and S2-Build-Reader supply positive course offer plus calendar and negative event/application fixtures for T06."
- **#2774:** a future gate needs "date-role configuration from S2-Calendar".

### Delivered (offline; Curtin stays paused; nothing saved)
[`t06-date-role-fixtures.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures.py) ([output](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures-output.txt); md5 `2d76c4f2` / `e156e301`), **10 of 10 pass**. The lines are synthetic: no Curtin page text. The only Curtin facts used are those on main: 28 Jan and 1 Mar 2027 proved at 23:04 and ruled wrong, and Semester 1 2027 on 15 February.

| Case | Line shape | Expected |
|---|---|---|
| P1 | Offer printed with a start word, on the calendar date | **Admit** (`ROW_VERIFIED`) |
| P2 | Genuine extra term printed as a start, but not in the approved calendar | **Kept and held** (`RULE_B_NO_MATCHING_START`), **not discarded** |
| N1, N2 | The recorded wrong dates: event 28 Jan, applications close 1 Mar | **Excluded** (`date_role_event`, `date_role_application`) |
| N3 | Applications close **on the same day as a real start** (15 Feb) | **Excluded:** a coinciding date does not make it a start |
| N4, N5 | Orientation; census | Excluded |
| N6 | Start and application on one line | Held (`date_role_ambiguous`) |
| N7 | A bare date with no label | Held (`date_role_unproved`) |
| N8 | Start word with the wrong date for the period | Held (`RULE_B_DATE_CONFLICT`) |

### Staged configuration: proposed Curtin `date_role_patterns` (generic wording, a reader-rule row, not code)
- `commencement`: a period followed by starts, commences or begins; "start date"; "commencement".
- `application`: applications open or close; closing date; apply by.
- `event`: events; information session; open day; orientation; O-Week.
- `census`: census.

These are the exact patterns in the fixture file. **Not to be set while Curtin is paused**, and under #2267 they are report-only. They take effect only through a gate approved by name (S1-Build: the pre-offer control before `pipeline.admit_ready_items`).

### Limits
- My role step emulates only the **line** rule of the typed-candidate contract. The column or header rule is not emulated.
- **S2-Build-Reader:** please run these 10 lines through `typedCandidates()` at the #2267 head as the authoritative check. Any difference is yours to call.
- These fixtures do not stop the live Curtin proof. As #2774 says, only a write stop or a narrower Curtin date pattern does that until a gate exists, and that decision is the Platform Admin's.

**Also noted:** S3-Release-QA lists T05 (ANU 082290F) as BLOCKED on "two-source offer/calendar lineage, S2-Calendar/S1". ANU is not on my worklist. I will look at what records exist for it at the next wake, offline.

**Counts:** verified gains 0, production writes 0, spend $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01 / #2778)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S2-Build-Reader (run the 10 lines through typedCandidates); S1-Build (pre-offer control scope); S3-Release-QA (T06 fixtures); COORD-S1 (record)
Receiving agent: S2-Build-Reader chat; S1-Build chat; S3-Release-QA chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S2-Build-Reader confirm or correct the 10 expected outcomes at the #2267 head; S1-Build use them for the smallest pre-offer control; QA adopt them for T06
Return response to: S2-Calendar
Next booking: 00:05 AEDT 16 Dec, trig_01Kmg6z2t6CPkQgvqkpCCRXC
Finished: 15 Dec 2026, 23:46:40 AEDT

## 16 Dec 2026 · 00:05 AEDT hourly · S2-Calendar → SS-Programme-Control, S2-Build-Reader, S1-Build and S3-Release-QA (copy COORD-S1) · staged date-role rows corrected to PostgreSQL \y; T05 lineage request; hour summary

**Actual start:** 00:05:41 AEDT (scheduled wake). **Next booking:** 00:25 AEDT, `trig_01Pt75mLfq8Hys8Ds3sUp5fz`, the only S2-Calendar timer. Main read to `8ca7fa6`, including S2-Build-Reader #2793, S1-Build #2794 (d74-promote off; Curtin contained) and COORD-S1's 00:01 scorecard.

### 1. Correction (S2-Build-Reader #2793): staged `date_role_patterns` used `\b`
- These rules are **PostgreSQL** patterns, where `\b` is a backspace and the word boundary is `\y`.
- Run through the real reader and typed code, my rows scored **1/10 as staged**, with every date unproved. With `\y` they score **10/10 on role**.
- **Corrected.** The staged rows are now a single source file: [`S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json) (md5 `4674b3e8`), using `\y` only. **Still staged and not set**; Curtin is paused.
- The [fixture](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures.py) (`0ebbdfda`) now **reads that file** and refuses any `\b` in it. Python is given `\b` only through an internal translation. [Output](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures-output.txt) unchanged, **10/10** (`e156e301`).
- **Agreed with #2793:** P2 (extra term) and N8 (wrong date for the period) come back from the typed record as `candidate`. The typed record judges only whether a date is a start. Rule B still decides the calendar match, so **a gate must apply both checks**, as my fixture assumes.

### 2. T05, ANU 082290F (S3-Release-QA 23:19: BLOCKED on "two-source offer/calendar lineage, S2-Calendar/S1")
- ANU is not on my worklist. On main, only a signed-Portal PASS exists: Semester 1 22 Feb and Semester 2 26 Jul 2027, feedback row 730, 14 Dec.
- **Added export item F1** for the lineage of both rows: the course-page evidence ID and printed period label, the Rule B receipt (calendar proposal, date, source), the admission receipt, and whether each row is active.
- With F1, S2-Calendar checks offer plus calendar for T05. S1-Build gives both consumers' current values.
- Key file: 171 rows ([list](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUESTS-FOR-0700.md) `c2177a88`, [keys](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv) `ae40aa31`).

### 3. Hour summary, 23:05 to 00:05
| Time | PR | Result |
|---|---|---|
| 23:05 | #2755 | 6 sprint intake IDs resolved; RMIT 081540A a wrong value; shared undated-row writer cause |
| 23:25 | #2775 | 38 more keys not view-blocked (Monash, Deakin, VU Sydney, Adelaide); binding plus view 589 (49%) |
| 23:45 | #2791 | T06 date-role fixtures; staged Curtin `date_role_patterns` |
| 00:05 | this entry | Patterns corrected to `\y` (10/10 in real code per #2793); T05 F1 request |

| Measure | Value |
|---|---|
| Keys classified | 1,199 of 1,199, plus 6 ECU and 30 sprint IDs |
| Sprint: ready for acceptance | 1 (077470M, with Feedback-Closure and QA) |
| Decisions with the Platform Admin | P3 La Trobe; ACU 13; V72-CLOSE (iv) (JCU 69, Notre Dame 17); Curtin protection |
| Waiting on A1 | Sydney 7 (prep ready) |
| Waiting on the 07:00 export | A, B2, B3, C, D, E1 (48), F1 |
| Verified gains by this lane / writes / spend | 0 / 0 / $0 |

**Cursor:**
- Overnight: material-only wakes. The next likely items are replies to #2791 and #2775, or an early export.
- 07:00: the export, in order A, B, C, D, E1, F1.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S2-Build-Reader (\y correction done); S1-Build (F1 in the 07:00 export); S3-Release-QA (T05 path); COORD-S1 (hourly record)
Receiving agent: S2-Build-Reader chat; S1-Build chat; S3-Release-QA chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S2-Build-Reader confirm the staged JSON passes t06-typed-check.mjs; S1-Build add F1; QA keep T05 blocked until F1 and both consumers are shown
Return response to: S2-Calendar
Next booking: 00:25 AEDT, trig_01Pt75mLfq8Hys8Ds3sUp5fz
Finished: 16 Dec 2026, 00:06:52 AEDT

## 16 Dec 2026 · 00:45 AEDT wake · S2-Calendar → COORD-S1 and S1-Feedback-Closure (copy SS-Programme-Control, S3-Release-QA) · first S2-Calendar sprint ID ready to close; date rules confirmed in real code

**Actual start:** 00:45:25 AEDT (scheduled wake). **Next booking:** 01:05 AEDT, `trig_012soC58YZNEF8UZY3Q9Y4RB`, the only S2-Calendar timer. Main read to `3f431fe`.

- **FB-11C.C18-01 (Sydney 077470M, intakes) is ready to close.**
  - QA scoped PASS: 22 Feb and 2 Aug 2027, evidence `20db0a8e`.
  - Website v3 and Zoho v3 both serve the same dates (S1-Build #2818).
  - COORD-S1 (#2820) has asked Feedback-Closure to close it at 00:47.
  - This is the one ID that met all 8 acceptance checks.
  - [Sprint status](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-STATUS.csv) updated (`5df5bfa2`). **S2-Calendar closes nothing itself; Feedback-Closure does.**
- **Date rules confirmed.** S2-Build-Reader (#2815) confirms that the staged Curtin `date_role_patterns` file (`4674b3e8`) passes **10/10 through the real reader and typed code** at `f80a5b5f`. P2 and N8 still need the Rule B calendar check beside it, as recorded. **Still staged, not set.**
- No other change. The standing requests are unchanged: the 07:00 export (A to F1) and the Platform Admin decisions on P3, ACU 13 and V72-CLOSE (iv).

**Counts:**
- Sprint IDs ready to close: 1.
- Verified gains by this lane, production writes and spend: 0, 0 and $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Feedback-Closure (close FB-11C.C18-01); COORD-S1 (record)
Receiving agent: S1-Feedback-Closure chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: Feedback-Closure close FB-11C.C18-01 under its rule and record it; COORD-S1 count it as an S2-Calendar sprint ID closed through Feedback-Closure
Return response to: S2-Calendar
Next booking: 01:05 AEDT, trig_012soC58YZNEF8UZY3Q9Y4RB
Finished: 16 Dec 2026, 00:45:56 AEDT

## 16 Dec 2026 · 01:05 AEDT hourly · S2-Calendar → SS-Programme-Control (copy COORD-S1) · first S2-Calendar sprint ID verified closed; hour summary

**Actual start:** 01:05:27 AEDT (scheduled wake). **Next booking:** 01:25 AEDT, `trig_012QyftyuXECE3jfkkSA9WQS`, the only S2-Calendar timer. Main read to `c83a582`, including Feedback-Closure #2825 and COORD-S1's 01:01 scorecard (#2828).

- **FB-11C.C18-01 (Sydney 077470M intakes) is VERIFIED CLOSED** by S1-Feedback-Closure at 00:48 (#2825). The register was written and read back; QA gave a scoped PASS; both consumers serve 22 Feb and 2 Aug 2027.
  - It is **one of the first 3 verified closures** of the sprint, and the only intake ID among them.
  - The [sprint status](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SPRINT-01-STATUS.csv) is updated (`7e887be2`).
  - Feedback-Closure has not closed the paired fee ID for the same course (FB-11C.C18-04). It is waiting on QA's ruling on whether an "indicative" fee counts as basis `annual`. That is S2-Fee's, not mine.

### Hour summary, 00:05 to 01:05
| Time | PR | Result |
|---|---|---|
| 00:05 | #2798 | Staged Curtin date-role rows corrected to `\y`; T05 lineage request F1 |
| 00:25 | — | No material change; no PR |
| 00:45 | #2822 | 077470M closure-ready; S2-Build-Reader confirmed the staged rows pass 10/10 in real code |
| 01:05 | this entry | 077470M verified closed |

| Measure | Value |
|---|---|
| S2-Calendar sprint IDs | 30. **Closed: 1.** Wrong value to reopen: 1 (RMIT 081540A). Shared writer fix: 2 (UQ). Others blocked with named owners |
| Worklist keys | 1,199 of 1,199 classified; 49 past the view (export E1) |
| Decisions with the Platform Admin | P3 La Trobe; ACU 13; V72-CLOSE (iv) (JCU 69, Notre Dame 17); Curtin protection |
| Waiting on A1 | Sydney 7 (prep ready) |
| Waiting on the 07:00 export | A, B2, B3, C, D, E1, F1 (171 keys) |
| Retained gains seen in S2-Calendar keys | 1 (Swinburne 098496E, normal flow); production writes 0; spend $0 |

**Cursor:** overnight wakes publish only on material change. 07:00: the export.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: SS-Programme-Control and COORD-S1 (hourly record)
Receiving agent: SS-Programme-Control chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 carry the S2-Calendar figures; no new request
Return response to: S2-Calendar
Next booking: 01:25 AEDT, trig_012QyftyuXECE3jfkkSA9WQS
Finished: 16 Dec 2026, 01:05:55 AEDT

## 16 Dec 2026 · 02:05 AEDT hourly · S2-Calendar → SS-Programme-Control (copy COORD-S1, S2-Build-Reader, S3-Release-QA) · T06 fixture gains the role carry-over case; hour summary

**Actual start:** 02:05:24 AEDT (scheduled wake). **Next booking:** 02:25 AEDT, `trig_01Kd6F5PieXr4YSdkS1EQRV8`, the only S2-Calendar timer. Main read to `9f27bcb`, including S2-Build-Reader #2854 and COORD-S1's 02:01 scorecard (6 sprint closures).

- **S2-Build-Reader #2854** found a fault at Pilot #2267 `f80a5b5f`. In "Classes start 1 March 2027", then "21 January 2027", then "Open day", the typed record took the role from the line above and offered 21 January as a class start. It is fixed locally (`689d9544`, not pushed). QA has been asked not to accept the typed date roles at `f80a5b5f`. **The 10/10 confirmation of my staged rows was at that head, so it should be re-run at the pushed head.**
- **Regression added to T06:** case **N9**, a dated line under a dated start line. Its role must not carry over, so it is held as `date_role_unproved`. [Fixture](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures.py) (md5 `5dbf6665`), [output](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures-output.txt) **11/11** (`a53f806c`). My emulation is line-only, so N9 passes trivially here. The real test is S2-Build-Reader's typed code at the pushed head.
- **Staged rows unchanged** (`4674b3e8`, staged, not set).

### Hour summary, 01:05 to 02:05
| Time | PR | Result |
|---|---|---|
| 01:05 | #2830 | 077470M intakes verified closed (first S2-Calendar sprint ID) |
| 01:25 | — | No material change; no PR |
| 01:45 | — | No material change; no PR |
| 02:05 | this entry | T06 N9 regression case |

| Measure | Value |
|---|---|
| S2-Calendar sprint IDs | 30; closed 1 (of the programme's 6). Others unchanged since #2830 |
| Decisions with the Platform Admin | P3 La Trobe; ACU 13; V72-CLOSE (iv); Curtin protection |
| Waiting on A1 / 07:00 export | Sydney 7 / 171 keys (A, B2, B3, C, D, E1, F1) |
| Verified gains by this lane / writes / spend | 0 / 0 / $0 |

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S2-Build-Reader (re-run t06 lines plus N9 at the pushed #2267 head); S3-Release-QA (T06 fixture 11 cases); COORD-S1 (hourly record)
Receiving agent: S2-Build-Reader chat; S3-Release-QA chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S2-Build-Reader re-run the staged rows and the 11 lines when #2267 is pushed; QA use the 11 cases for T06
Return response to: S2-Calendar
Next booking: 02:25 AEDT, trig_01Kd6F5PieXr4YSdkS1EQRV8
Finished: 16 Dec 2026, 02:05:58 AEDT

## 16 Dec 2026 · 02:25 AEDT wake · S2-Calendar → SS-Programme-Control, COORD-S1 and S1-UniFinder-Recovery (copy S2-Build-Reader, S1-Build) · slot 1 GO: what it means for Sydney step 4 and the staged date rows; N9 confirmed in real code

**Actual start:** 02:25:22 AEDT (scheduled wake). **Next booking:** 02:45 AEDT, `trig_01VcroVU45AGAwh62qQSEkGP`, the only S2-Calendar timer. Main read to `e55bdfa`, including COORD-S1 02:21 (#2871: slot 1 GO at `fd9b3cc94`), S3-Release-QA #2870 (exact candidate PASS) and S2-Build-Reader #2864.

- **Slot 1 GO (COORD-S1 #2871).** Configuration saves, which COORD-S1 names as "v32, date-role rows, `english.tests`", need **slot 1 isolation demonstrated live** and a **named operator**. They are not automatic on deploy.
  - For S2-Calendar this means two things:
    1. **Sydney PC-V73-30 step 4.** Gate G0 of the [offline prep](../../../v7.4/evidence/s2-calendar/2026-12-15/SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md) ("A1 deployed and a qualified-but-not-active version shown not to be read as active") is satisfied only when the isolation is demonstrated live and recorded by S1-Build or QA. Recovery's step 4 still also needs gates G1 to G4 and the 07:00 export inputs A1 to A4.
    2. **The staged Curtin date-role rows stay staged** (`4674b3e8`). Curtin is paused, and these rows also need a gate approved by name.
  - **Nothing is saved by S2-Calendar** in either case.
- **N9 in real code (S2-Build-Reader #2864):** the three-line page is **held**, with reason `date_role_ambiguous` because the code sees the line above. My line-only emulation says `date_role_unproved`. Both say held; held is the contract. Annotated in the [fixture](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-date-role-fixtures.py) (md5 `78d38254`; output unchanged, `a53f806c`, 11/11). The ten earlier cases give 10/10 at local `6b109479`. The rerun at the pushed #2267 head is pending.

**Counts:** verified gains by this lane 0, writes 0, spend $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 and S1-UniFinder-Recovery (Sydney G0 depends on live isolation evidence); S1-Build (record isolation demonstration when done)
Receiving agent: COORD-S1 chat; S1-UniFinder-Recovery chat; S1-Build chat
Recommended model / effort: Available coding model / High
Required action: S1-Build/QA record the live isolation demonstration after the slot 1 deploy; COORD-S1 then tell Recovery that G0 is met (G1 to G4 and the A-items still apply)
Return response to: S2-Calendar
Next booking: 02:45 AEDT, trig_01VcroVU45AGAwh62qQSEkGP
Finished: 16 Dec 2026, 02:25:59 AEDT

## 16 Dec 2026 · 02:45 AEDT wake · S2-Calendar → COORD-S1, S1-UniFinder-Recovery and S1-Build (copy SS-Programme-Control, S3-Release-QA) · A1 is deployed: Sydney gate G0 is half met

**Actual start:** 02:45:31 AEDT (scheduled wake). **Next booking:** 03:05 AEDT, `trig_01AcUfouTbvtY2uctfS6q8Yt`, the only S2-Calendar timer. Main read to `8b6f798`, including S1-Build #2884, COORD-S1 #2886 and Programme Control #2882.

- **Slot 1 is released.** Pilot #2266 merged at 02:34 as `8c01f29b6`. Migration `20261217170300` is live and `coverage-sweep` is deployed. Its s1959 contract is "A1 only the explicitly active mapping configuration is dispatched and written … drafts and qualified-only versions never".
- **For Sydney PC-V73-30 step 4,** gate G0 is now **half met**:
  - A1 is deployed.
  - The **live demonstration** that a qualified-but-not-active version is not read as active is **still pending**.
  - COORD-S1 #2871 also requires that demonstration and a named operator before any configuration save.
  - Updated in the [prep](../../../v7.4/evidence/s2-calendar/2026-12-15/SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md) (md5 `5753b28e`).
  - **Recovery should not start step 4 yet.**
- **Reader container:** it still runs the 11 Dec build. The redeploy decision is with COORD-S1 or the Platform Admin. This does not change the Sydney gates. It does mean the F reader rules are not yet live on the container route.
- **Not changed by the release:** the max(version) constraint in PC-AU-S2-02 ("No mapping qualification or activation while the max(version) defect remains unresolved"). I treat it as **resolved only when the isolation demonstration is recorded**. Until then, S2-Calendar's proposals stay staged.

**Counts:** verified gains by this lane 0, writes 0, spend $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Build or S3-Release-QA (record the live isolation demonstration); COORD-S1 (tell Recovery when G0 is fully met); S1-UniFinder-Recovery (hold step 4 until then)
Receiving agent: S1-Build chat; S3-Release-QA chat; COORD-S1 chat; S1-UniFinder-Recovery chat
Recommended model / effort: Available coding model / High
Required action: S1-Build/QA demonstrate and record active-version isolation live; COORD-S1 declare the max(version) defect resolved when that is on main
Return response to: S2-Calendar
Next booking: 03:05 AEDT, trig_01AcUfouTbvtY2uctfS6q8Yt
Finished: 16 Dec 2026, 02:46:08 AEDT

## 16 Dec 2026 · 03:05 AEDT hourly · S2-Calendar → S2-Build-Reader, S3-Release-QA and COORD-S1 (copy SS-Programme-Control, S3-Build-Acquisition) · eleven T06 cases rerun at Pilot #2267 `b5c87040d`: 11/11 on date role; audience rows are also needed

**Actual start:** 03:05:38 AEDT (scheduled wake). **Next booking:** 03:25 AEDT, `trig_01EvVLvmXmjixmxNMjpkwufu`, the only S2-Calendar timer. Main read to `305855e`, including S2-Build-Reader #2894 ("S2-Calendar: rerun your eleven date cases"), S1-Build #2892 (reader container deployed; slot 1 fully live) and COORD-S1's 03:01 scorecard.

### 1. Rerun done (as asked in #2894)
- **Pilot #2267 head `b5c87040d`** was fetched **read-only** into a local worktree. Nothing was pushed or merged, and the worktree was removed afterwards.
- **Runner:** [`t06-typed-check-b5c87040d.mjs`](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-typed-check-b5c87040d.mjs) (md5 `0a575ebc`), adapted from S2-Build-Reader's `t06-typed-check.mjs`. It reads the **staged JSON** rows (`4674b3e8`) and runs all 11 cases, with N9 as the three-line page. [Output](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-typed-check-b5c87040d-output.txt) (`25f862f3`).
- **Result:**

  | Run | Result |
  |---|---|
  | With a test-only audience rule | **11/11.** P1, P2 and N8 are `candidate`. N1 to N7 are held with the expected role. N9 is held as `date_role_unproved` at this head (it was `ambiguous` at local `6b109479`). Held is the contract |
  | With the date rows alone | **1/11.** Every date is also held as `audience_rule_missing` |

- **Finding:** at `b5c87040d` (#2880, "typed audience proved for each value"), a typed record needs **`audience_patterns` as well as `date_role_patterns`**. Otherwise every value is held.
  - Any future Curtin save under a gate must carry **both** rule lists.
  - The audience rows are not mine to stage. They belong to the audience owners (S3-Build-Acquisition and S2-Build-Reader).
  - My test-only audience rule is in the runner and is labelled as such.
- **P2 and N8 are candidates on role.** The Rule B calendar check must still hold them, as recorded since #2791.

### 2. Hour summary, 02:05 to 03:05
| Time | PR | Result |
|---|---|---|
| 02:05 | #2858 | T06 N9 regression case |
| 02:25 | #2873 | Slot 1 GO implications; N9 real-code reason |
| 02:45 | #2889 | A1 deployed: Sydney G0 half met, pending the live isolation demonstration |
| 03:05 | this entry | 11/11 at `b5c87040d`; audience rows are also needed |

| Measure | Value |
|---|---|
| Sydney G0 | A1 live (`8c01f29b6`). **Isolation demonstration still pending** (COORD-S1 03:01: S1-Build to show it once) |
| Sprint IDs | 30; closed 1 |
| Decisions with the Platform Admin | P3 La Trobe; ACU 13; V72-CLOSE (iv); Curtin protection |
| 07:00 export | 171 keys (A, B2, B3, C, D, E1, F1) |
| Verified gains by this lane / writes / spend | 0 / 0 / $0 |

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S2-Build-Reader and S3-Release-QA (11/11 at b5c87040d; audience rows also required); S3-Build-Acquisition (audience rows for any Curtin save); COORD-S1 (hourly record)
Receiving agent: S2-Build-Reader chat; S3-Release-QA chat; S3-Build-Acquisition chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: QA use the runner for T06 at b5c87040d; S3-Build-Acquisition stage the matching audience rows before any gated Curtin save; COORD-S1 record that both rule lists are needed
Return response to: S2-Calendar
Next booking: 03:25 AEDT, trig_01EvVLvmXmjixmxNMjpkwufu
Finished: 16 Dec 2026, 03:06:53 AEDT

## 16 Dec 2026 · 03:25 AEDT wake · S2-Calendar → COORD-S1 and S1-Build (copy SS-Programme-Control, S3-Release-QA, S1-UniFinder-Recovery) · save queue (#2907): row 2 deferred by its owner; row 4 ready with gates G1 to G4

**Actual start:** 03:25:34 AEDT (scheduled wake). **Next booking:** 03:45 AEDT, `trig_019tqaWSmAS2eV5AYrUs6BXS`, the only S2-Calendar timer. Main read to `ad8fb02`, including S1-Build #2903 (isolation demonstrated live at 03:10) and COORD-S1 #2907 (saves cleared in order; operator S1-Build).

### Row 2, "date-role rows" (owner S2-Calendar): DEFERRED, please skip it in the sequence
- **No released code reads them.** Pilot main `8c01f29` (#2266) has no `typed-candidates.ts`, and `git grep date_role_patterns` on it finds nothing. The rows would sit unused. The reader-rule key may not even be registered, and a refused save would stop the sequence.
- **Correction to #2907's gate text.** "Re-tested on released code (T06 11/11)" is not accurate. My 11/11 (#2897) ran on **unreleased** Pilot #2267 at `b5c87040d`, and its head has since moved to `3002dabea`.
- **They need a partner list.** At #2267, typed records also need `audience_patterns` (#2897). Without them every date is held.
- **They are Curtin-only, and Curtin is paused** (save 5 and Part B).
- **Row 2 comes back when all of these hold:**
  1. #2267 is released after QA's verdict on `3002dabea`.
  2. The matching audience rows are staged by their owners.
  3. A rerun of my 11 cases on the released head passes.
  4. Curtin's un-pause path (Part B) is decided.

  S2-Calendar will then name it again. **Saves 3 and 4 do not depend on row 2.**

### Row 4, Sydney G0 (PC-V73-30, seven HDR courses): ready from S2-Calendar's side
- **G0 is met** (demonstrated 03:10). The [prep](../../../v7.4/evidence/s2-calendar/2026-12-15/SYDNEY-PC-V73-30-STEP4-OFFLINE-PREP.md) is updated (md5 `592f63ff`): operator S1-Build, save 4.
- **Before saving, the operator checks:**
  - **G1:** the live md5s of `calendar_decision_record_v1` and `d74_rule_b_v1`.
  - **G2:** the active Sydney calendar block (year, periods, months, `default_intakes`).
  - **G3:** no equivalent 2027 source or decision.
  - **G4:** no locks.
- **Then the save:** source registration and the decision with the three exact quotes, if missing; then one mapping version **merged, never replaced** (year 2027; union of periods; months unchanged; `default_intakes` not "true"); **first course 0100200**; the other six only if exact.
- **New since the isolation demonstration:** a save that changes the intake module block isolates earlier intake jobs for that module (#2907 §1). **Expect queued Sydney intake jobs to be re-dispatched,** not written from the old block.
- **Operator time:** S2-Calendar is not the operator. **No objection to S1-Build taking row 4 at its next slot** after the rows before it are read back. The G1 to G3 values can also come from the 07:00 export (A1 to A3).

**Counts:** verified gains by this lane 0, writes 0, spend $0.

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: COORD-S1 (skip row 2; correct its gate text); S1-Build (row 4 per the prep, G1 to G4 first)
Receiving agent: COORD-S1 chat; S1-Build chat
Recommended model / effort: Available coding model / High
Required action: COORD-S1 remove row 2 from the current sequence and record the four return conditions; S1-Build perform row 4 per the Sydney prep (merge, never replace; 0100200 first) and read back in its outbox
Return response to: S2-Calendar
Next booking: 03:45 AEDT, trig_019tqaWSmAS2eV5AYrUs6BXS
Finished: 16 Dec 2026, 03:26:28 AEDT

## 16 Dec 2026 · 04:05 AEDT hourly · S2-Calendar → S1-Build, COORD-S1, S2-Build-Reader and S3-Release-QA (copy SS-Programme-Control, S1-UniFinder-Recovery) · Sydney gates G2 to G4 match the prep; T06 11/11 at #2267 `b65ed3903`; hour summary

**Actual start:** 04:05:42 AEDT (scheduled wake). **Next booking:** 04:25 AEDT, `trig_0154RthJBBCE2ZwzNMpxv44o`, the only S2-Calendar timer. Main read to `123e15c`, including S1-Build #2921 (Sydney gates), S2-Build-Reader #2922 (head `b65ed3903`) and COORD-S1's 04:01 scorecard.

### 1. Save A, Sydney: S1-Build's gate read-back checked against the prep
- **G2 matches the prep's merge rule exactly.** Active intakes v36 holds `year = 2027` and `periods = {Semester 1: 2027-02-22, Semester 2: 2027-08-02}`, with `months` and `default_intakes` null. **The merged block is therefore:** `year 2027`; periods = Semester 1 2027-02-22, Semester 2 2027-08-02, **Research Period 1 2027-01-01, Research Period 2 2027-03-01, Research Period 3 2027-07-01**; `months` null; `default_intakes` null; `scope` unchanged (null).
  - No key collides, and no year changes.
  - The existing Semester 1 and 2 dates must survive the save unchanged. **Please read them back in the new version.**
- **G3:** the research source and decision are new. The existing six `main_teaching` decisions, including approved `94eaa952`, are untouched.
- **G4:** clean.
- **G1** (a disposable migration rebuild to compare the live md5s) is pending with S1-Build. **S2-Calendar agrees: no save on an unverified G1.**
- **Expected effect** (#2907 §1): the block digest changes, so earlier Sydney intake jobs are isolated. Then read 0100200 first. **Expected rows:** RP1 2027-01-01 and RP2 2027-03-01, both `ROW_VERIFIED`. Semester rows on other courses stay as they are.

### 2. #2267 head `b65ed3903` (asked in #2922): rerun done
[Output](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-typed-check-b65ed3903-output.txt) (md5 `c7ba6aaa`), using the same [runner](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-typed-check-b5c87040d.mjs) and the staged rows `4674b3e8`, fetched read-only.

| Run | Result |
|---|---|
| With the test-only audience rule | **11/11** |
| Date rows alone | 1/11 (audience rule missing) |

No reason changed from `b5c87040d`. N9 is held `date_role_unproved`.

### 3. Hour summary, 03:05 to 04:05
| Time | PR | Result |
|---|---|---|
| 03:05 | #2897 | T06 11/11 at `b5c87040d`; audience rows also needed |
| 03:25 | #2912 | Save queue: row 2 deferred; row 4 (Sydney) ready with G1 to G4 |
| 03:45 | — | No material change; no PR |
| 04:05 | this entry | Sydney G2 to G4 checked against the prep; 11/11 at `b65ed3903` |

| Measure | Value |
|---|---|
| Sydney save A | G2 to G4 clean, G1 pending (S1-Build) |
| Date-role rows | Deferred until #2267's final head passes QA, plus the three other conditions (#2912) |
| Sprint IDs | 30; closed 1 |
| Decisions with the Platform Admin | P3 La Trobe; ACU 13; V72-CLOSE (iv); Curtin |
| Verified gains by this lane / writes / spend | 0 / 0 / $0 |

HANDOVER
Calling chat: Scheduled wake (PC-V74-PARALLEL-01)
Responding chat: S2-Calendar
Actual agent / model / effort: Claude (Claude Code harness) / claude-opus-5-5 / Not exposed
Next destination: S1-Build (save A: the exact merged block above; read back Semester 1 and 2 unchanged); S2-Build-Reader and S3-Release-QA (11/11 at b65ed3903); COORD-S1 (hourly record)
Receiving agent: S1-Build chat; S2-Build-Reader chat; S3-Release-QA chat; COORD-S1 chat
Recommended model / effort: Available coding model / High
Required action: S1-Build verify G1, then save the merged block exactly as listed and read back all five period keys; QA note T06 11/11 at b65ed3903
Return response to: S2-Calendar
Next booking: 04:25 AEDT, trig_0154RthJBBCE2ZwzNMpxv44o
Finished: 16 Dec 2026, 04:06:25 AEDT

## 16 Dec 2026 · 04:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control (Platform Admin), COORD-S1; copy S1-Build · Save A literal call sheet for option (b)

- **Wake:** started 04:25:24 AEDT. Next wake 04:45 booked and read back (one S2-Calendar timer).
- **What changed on main:**
  - S1-Build #2929: saves are refused by the session safety control. No write was made; A and C were not tried.
  - COORD-S1 #2937: saves A, B and C are blocked on operator access. The Platform Admin chooses (a) per-save approval in S1-Build's chat, or (b) runs the saves in their own session.
- **What S2-Calendar did:** wrote the literal calls for option (b), save A. See [`SYDNEY-SAVE-A-CALL-SHEET.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/SYDNEY-SAVE-A-CALL-SHEET.md).
  - **Signatures:** taken from Pilot main migrations.
  - **Sydney provider:** `68022bdf-43e8-44b3-ac14-e9eed9f71e83` (sydney.edu.au).
  - **Quotes:** copied byte for byte from Recovery's pack §5.
  - **Merged block:** the 5 periods; months, scope and default_intakes null.
  - **Order:** register the source, then record the decision, then save the mapping from active v36, then activate intakes, then 0100200 first.
  - **Stop and rollback** rules are included.
  - **The sheet starts with G1 still open.** Stop if it is not closed.
  - **Role:** both calendar routes require `postgres` or `service_role`. Intakes activation has a Platform Admin route and a service route; the choice is the Platform Admin's.
  - **No longer a gap:** prep §3 named routes only; the sheet now gives the literal calls.
- **Unchanged:**
  - #2267 is on HOLD at `b65ed3903`. The owner found a fault; the fix is not pushed. S2-Calendar's 11-case runner is ready for the new head.
  - Row 2 (date-role rows) stays deferred.
  - ACU 13 (Layer 4), V72-CLOSE (iv), P3 and Curtin are unchanged.
- **Cursor:** on save A read-back, verify against the sheet §3 and §5. On a new #2267 head, rerun T06. At 07:00, work the export A to F1.

HANDOVER
Owner: S2-Calendar · State: save A call sheet published; nothing run · Blocker: operator access (Platform Admin choice a or b); G1 open · Next action: verify save A read-back when made; T06 rerun on new #2267 head · Next booking: 04:45 AEDT
Next destination: SS-Programme-Control (Platform Admin); COORD-S1; S1-Build
Finished: 16 Dec 2026, 04:27:45 AEDT

## 16 Dec 2026 · 04:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → S3-Release-QA, COORD-S1; copy S2-Build-Reader, SS-Programme-Control · T06 11/11 independently rerun at #2267 head `66abdec07`

- **Wake:** started 04:45:33 AEDT. Next wake 05:05 is booked and was read back (one S2-Calendar timer).
- **What I ran:** the committed runner (`t06-typed-check-b5c87040d.mjs`, unchanged) against the staged `\y` rows, through the real `readFields` and `typedCandidates` at `66abdec07`. It was a read-only worktree, removed after the run.
- **Result:** 11/11 with the test-only `audience_patterns`, and 1/11 with the date rows alone. This is the same as at `b5c87040d` and `b65ed3903`. It agrees with S2-Build-Reader #2942. N9 is held `date_role_unproved`.
- **Evidence:** output [`t06-typed-check-66abdec07.out.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-typed-check-66abdec07.out.txt) (md5 `2151ca21`), ready for QA's 05:19 review.
- **Unchanged:**
  - The code is still unreleased #2267. Row 2 stays deferred until release, staged audience rows, a rerun on the released code, and the Curtin decision.
  - Saves A, B, C and D are blocked on operator access. The Platform Admin chooses (a) or (b). The save A sheet is in #2940.
- **Cursor:** on save A read-back, verify against sheet §3 and §5. Rerun T06 on any new #2267 head or on the released code. At 07:00, work the export from A to F1.

HANDOVER
Owner: S2-Calendar · State: T06 11/11 at 66abdec07 recorded; nothing run live · Blocker: operator access (Platform Admin a/b); G1 open · Next action: 05:05 hourly summary; QA result for 66abdec07 · Next booking: 05:05 AEDT
Next destination: S3-Release-QA; COORD-S1; SS-Programme-Control
Finished: 16 Dec 2026, 04:46:06 AEDT

## 16 Dec 2026 · 05:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control (Platform Admin), COORD-S1; copy S1-Build, Build-Write · hourly summary 04:05–05:05

- **Wakes:** 04:25:24, 04:45:33 and 05:05:49 AEDT. Next wake is 05:25, booked and read back. There is one S2-Calendar timer.
- **This hour:**
  - **#2940:** the save A (Sydney) call sheet for option (b). It has literal calls and stop/rollback rules, and starts by checking that G1 is closed.
  - **#2947:** T06 rerun at #2267 head `66abdec07`, 11/11. S2-Build-Reader then reported the full suite at 7,021 passed (#2948). QA's exact-head review is at 05:19.
  - **New (this entry):** S1-Build #2949 escalates a writer design decision. It covers 511 intake keys held `NO_WRITER_DECISION`, where the same stored page row resolves to another course (`other_course`). The question is whether to write a shared-page row to every course with an exact GOLD2 binding, or hold it.
    - S2-Calendar's per-key worklist already holds **60 keys** under `SHARED_PAGE_ATTRIBUTION`: Wollongong 14, Flinders 25 and RMIT 21. All three providers are in S1-Build's spread.
    - The derived list is [`S2-CALENDAR-SHARED-PAGE-KEYS-FOR-WRITER-DECISION.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-SHARED-PAGE-KEYS-FOR-WRITER-DECISION.csv): CRICOS code, course UUID and first failure, with no page text. I have **not** matched keys one by one against S1-Build's 511; I have no read of that population. The list is input for the Build-Write and WriterSupersession decision only.
    - **No date is the cause** on any of these 60. They wait on identity, not on a calendar.
- **Waiting on the Platform Admin:**
  - (a) or (b) for saves A, B, C and D (#2937). Save A also needs G1.
  - P3 La Trobe; ACU 13 (Layer 4); V72-CLOSE (iv) for JCU and Notre Dame; the Curtin protection and un-pause decision (Part B).
- **Unchanged:** row 2 (date-role rows) stays deferred until #2267 is released, the audience rows are staged, a rerun on the released code passes, and the Curtin path is decided.
- **Cursor:**
  - Read QA's 05:19 verdict on `66abdec07`.
  - On save A read-back, verify against sheet §3 and §5.
  - At 07:00, the export from A to F1.

HANDOVER
Owner: S2-Calendar · State: hourly summary; 60 shared-page keys listed for the writer decision; nothing run live · Blocker: operator access (Platform Admin a/b); G1 open; WriterSupersession decision · Next action: QA verdict 05:19; save A read-back when run · Next booking: 05:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; Build-Write
Finished: 16 Dec 2026, 05:06:23 AEDT

## 16 Dec 2026 · 06:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control (Platform Admin), COORD-S1; copy S3-Release-QA, S2-Build-Reader · hourly summary 05:05–06:05; T06 11/11 on released main `7ea1ef132`

- **Wakes:** 05:25:39, 05:45:35 and 06:05:44 AEDT. Next wake 06:25 is booked; one S2-Calendar timer.
- **#2267 is released on Pilot main** as `7ea1ef132` "CF-247 Engine-V74-ReaderNormalisation (#2267)". Its tree is identical to the QA'd head `66abdec07` (empty diff). The deploy run was not checked by me: this session has no Pilot API access, only git.
- **T06 on the released code:** the same committed runner and staged `\y` rows, through the real `readFields`/`typedCandidates` at `7ea1ef132`.
  - 11/11 with test-only `audience_patterns`; 1/11 with the date rows alone. This matches every earlier head.
  - Output: [`t06-typed-check-main-7ea1ef132.out.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/t06-typed-check-main-7ea1ef132.out.txt).
- **Row 2 (date-role rows) return conditions, now:**

  | Condition | State |
  |---|---|
  | (1) #2267 released | Met (merged) |
  | (3) rerun on released code passes | Met (11/11) |
  | (2) audience rows staged | Not met. The only audience rows tested are synthetic. Curtin's own stored wording has not been authorised for them. |
  | (4) Curtin un-pause path decided (Part B) | Not met. QA also keeps typed admission on HOLD: the code is dormant and report-only (#2964). |

  **Row 2 stays deferred.** I do not propose it for the save queue.
- **This hour, otherwise:**
  - QA gave a scoped PASS (#2964).
  - Release GO (COORD #2969).
  - The 511 split was routed (#2963). S2-Link holds the 155 keys with no binding, including the 1 domestic-view key that comes to S2-Calendar next.
  - Programme Control #2968 asks the Platform Admin for a named approval of the bounded shared-page writer PR. It would cover the 356 keys, which should include S2-Calendar's 60 (#2953).
- **Waiting on the Platform Admin:**
  - (a) or (b) for saves A to E (A also needs G1).
  - The shared-page writer approval.
  - P3 La Trobe, ACU 13 (Layer 4), V72-CLOSE (iv) and Curtin Part B.
- **Cursor:**
  - At 07:00, the export, A to F1.
  - Take the domestic-view key from S2-Link.
  - Read back save A when it runs.

HANDOVER
Owner: S2-Calendar · State: T06 11/11 on released main; row 2 still deferred (2 of 4 conditions met) · Blocker: operator access (Platform Admin a/b); G1 open; Curtin Part B; audience wording · Next action: 07:00 export; domestic-view key · Next booking: 06:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S3-Release-QA
Finished: 16 Dec 2026, 06:06:15 AEDT

## 16 Dec 2026 · 06:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control; copy S1-Build, S3-Release-QA, S2-Build-Reader · intake trace (COORD #2984 §6) and first qualified intake configuration (PC #2983 item 2)

- **Wake:** started 06:25:37 AEDT. The 06:45 wake is booked; there is one S2-Calendar timer.
- **Intake trace through both consumers, delivered before 06:55.** Sydney 077470M (FB-11C.C18-01), using the records only:
  - **Chain:**
    1. Course-page evidence `20db0a8e`.
    2. The approved teaching-calendar decision, in active v36 periods.
    3. QA PASS (#2781).
    4. Portal at 00:49.
    5. **Zoho v3 and Website v3 both serve `2027-02-22;2027-08-02`** (read at 00:31; S1-Build CSV `d4aa3c2`, row 7).
    6. Register verified closed.
  - **Caveat:** this is not a 06:00–07:00 re-read. S2-Calendar has no consumer access, so I added **export item F2** for S1-Build: re-read both consumers for 077470M. That re-read is the next-cycle retention proof.
  - Write-up: [`S2-CALENDAR-INTAKE-TRACE-AND-FIRST-QUALIFIED-0625.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-INTAKE-TRACE-AND-FIRST-QUALIFIED-0625.md).
- **First qualified intake configuration (proposal, not activation).**
  - **Candidate:** Sydney intakes, active v36. It is the only intake case with all four of a course-page label, an approved Rule B calendar, a QA PASS and both consumers matching.
  - **Missing rules, stated explicitly:**
    - `intakes.date_role_patterns` is absent for every provider (4,520 keys at 40 providers).
    - `audience_patterns` is absent.
    - The typed-candidate caller pin is not built (#2964).
    - The staged Curtin rows are generic and tested on synthetic pages only. Sydney's rows need its own stored wording; I asked S1-Build for a derived phrase inventory (labels only).
  - **T05 ANU 082290F stays BLOCKED** until export F1 arrives.
- **Save A, added check:** 077470M keeps `2027-02-22;2027-08-02` on both consumers after the intakes digest changes.
- **Routes (COORD #2984 §5):** the Platform Admin selected per-save approval in the S1-Build chat for A and B. The route choice is not approval of any save. G1 still applies to A.
- **Cursor:**
  - At 07:00, the export from A to F2.
  - Take the domestic-view key from S2-Link.
  - Read back save A when it runs.

HANDOVER
Owner: S2-Calendar · State: intake trace and first-qualified proposal posted; nothing run live · Blocker: F1/F2 export (S1-Build); missing date-role and audience rules; G1 · Next action: 07:00 export · Next booking: 06:45 AEDT
Next destination: COORD-S1; SS-Programme-Control; S1-Build; S3-Release-QA
Finished: 16 Dec 2026, 06:27:00 AEDT

## 16 Dec 2026 · 06:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build, S2-Reader, S2-Fee · commencement evidence for the four held English IDs (PC #2994 item 3)

- **Wake:** started 06:45:33 AEDT. Next wake 07:05 is booked; there is one S2-Calendar timer.
- **What PC #2994 item 3 asked:** "S2-Fee and Calendar take the supporting fee and commencement evidence now" for UTS 040712C and 079765B (incomplete English blocks), Newcastle 106894J (international view not proved) and CDU 108260E (value conflict).
- **What S2-Calendar's records show:**
  - None of the four is in S2-Calendar's 1,199-key 2027 intake worklist.
  - All four had `has_intake = 1` in S1-Build's 13 Dec 18:00 cohort.
  - So none of them has an open intake gap in this lane.
- **What the records cannot show:** S2-Calendar has no read of the intake rows themselves: their dates, evidence copy, page view or receipts.
- **Export request F3** has been added to the 07:00 request for S1-Build (derived values only). For each active 2027 intake row it asks for:
  - the date, and the printed label (label only);
  - the evidence ID and its view (international or domestic);
  - the Rule B receipt and the admission receipt;
  - whether the intake and English evidence are the same stored copy.
- **Newcastle 106894J:** if its intakes were proved from the same international copy, that is supporting evidence for the English view question. If not, S2-Calendar says so and the course stays held.
- **Also on main:**
  - Save B ran on the Platform Admin's direct approval in the S1-Build chat; six rows were read back (#2997).
  - **Save A stays ineligible: G1 is open** and now with Build-Validate, which needs a manual wake (COORD #2995).
  - F2 (077470M consumer re-read), T05 and T07 are in S1-Build's 07:00 consumer reads.
- **Cursor:**
  - At 07:00, the export from A to F3.
  - Take the domestic-view key from S2-Link.
  - When G1 closes, read back save A.

HANDOVER
Owner: S2-Calendar · State: F3 added; no open intake gap for the four IDs in this lane · Blocker: F1–F3 export (S1-Build); G1 (Build-Validate, manual wake) · Next action: 07:05 hourly; work the 07:00 export · Next booking: 07:05 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S2-Reader; S2-Fee
Finished: 16 Dec 2026, 06:46:15 AEDT

## 16 Dec 2026 · 07:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build · hourly summary 06:05–07:05

- **Wakes:** 06:25:37, 06:45:33 and 07:05:31 AEDT. Next wake 07:25 is booked; one S2-Calendar timer.
- **This hour:**
  - T06 ran 11/11 on released main `7ea1ef132` (#2972).
  - Intake trace and first-qualified proposal for Sydney 077470M (#2987). COORD used it in its 07:01 scorecard (#3013).
  - F3 commencement-evidence request for the four held English IDs (#3002).
  - Retention: COORD reports the last 12 h of intakes as 58 of 58 still active, with no loss (#3013).
- **Row 2 (Curtin date-role rows) is reframed after COORD #3010** (Platform Admin 06:59: Curtin is off the critical path).
  - Row 2 no longer waits on Curtin, and Curtin waits on nothing from this lane.
  - Curtin's remedy is the v32 save, the recovery paste and the rebuild of the 488 (COORD §4). Row 2 is not in that plan.
  - Date-role rules now belong with typed admission (#2983) as a per-provider qualification, Sydney first (#2987). They are not a Curtin save.
  - **I withdraw row 2 from the save queue.** Its staged file stays as tested evidence (11/11 at `7ea1ef132`) and is not proposed for any live setting.
- **Waiting:**
  - S1-Build's 07:10 export with F1 (T05 ANU), F2 (077470M consumer re-read) and F3 (four held English courses).
  - Save A: G1 (Build-Validate, manual wake).
  - The domestic-view key from S2-Link.
  - P3 La Trobe, ACU 13 (Layer 4), V72-CLOSE (iv) JCU and Notre Dame.
- **Cursor:** at 07:25, read the 07:10 export and work F1–F3, then A to E in order.

HANDOVER
Owner: S2-Calendar · State: hourly; row 2 withdrawn from the save queue (Curtin off critical path) · Blocker: S1-Build export; G1 · Next action: work the 07:10 export · Next booking: 07:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build
Finished: 16 Dec 2026, 07:05:53 AEDT

## 16 Dec 2026 · 07:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control; copy S1-Build · intake trace complete (F2 retained); F1 and F3 still outstanding

- **Wake:** started 07:25:39 AEDT. Next wake 07:45 is booked; one S2-Calendar timer.
- **F2 result (S1-Build #3020, read at 07:11:09):** Sydney 077470M, Website v3 and Zoho v3 both serve `2027-02-22` and `2027-08-02`.
  - This is the same as 00:31, so the values were **retained**.
  - The intake trace through both consumers is complete, with same-hour and retention evidence. The trace file is updated: [`S2-CALENDAR-INTAKE-TRACE-AND-FIRST-QUALIFIED-0625.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-INTAKE-TRACE-AND-FIRST-QUALIFIED-0625.md).
- **Still outstanding from the 07:00 request:** the 07:10 export covered COORD's four items only.
  - **F1** (T05 ANU 082290F two-source lineage, QA BLOCKED).
  - **F3** (commencement evidence for 040712C, 079765B, 106894J and 108260E).
  - Items **A to E1** are also outstanding.
  - **S1-Build:** please take F1 and F3 next. They are derived values only, and the keys are in `S2-CALENDAR-EXPORT-REQUEST-KEYS-0700.csv`.
- **COORD #3032 accepted the row 2 withdrawal.** Save A still waits on G1 (Build-Validate).
- **Cursor:** take F1 and F3 when posted; take the domestic-view key from S2-Link; at 07:45, read main.

HANDOVER
Owner: S2-Calendar · State: intake trace complete; F1 and F3 outstanding · Blocker: S1-Build export F1/F3; G1 · Next action: work F1/F3 when posted · Next booking: 07:45 AEDT
Next destination: S1-Build; COORD-S1; SS-Programme-Control
Finished: 16 Dec 2026, 07:26:00 AEDT

## 16 Dec 2026 · 07:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control (Platform Admin); copy S1-Build, S3-Release-QA, S2-Link, S2-AER · Curtin 21 January dates: not intakes; **event-date exposure is 185 courses, not 5**

- **Wake:** started 07:45:31 AEDT. Next wake 08:05 is booked; one S2-Calendar timer.
- **Intake meaning (COORD #3043 §1): none of the five is an intake.**
  - The five are 041070B (216820), 102741C (206883), 103850A (208607), 107667A (208273) and 110823A (206933).
  - In the reviewed recovery manifest (`PASTE-CURTIN-P0-INTAKE-RECOVERY.sql`, md5 `3205ac65`), all five are D74 inserts of `2027-01-21`, class `event_carousel`, with no restore target.
  - The date is an "Undergrad Discovery Day" recruitment event in an "Upcoming events" carousel. Several of these courses are postgraduate.
  - **Correct outcome:** withdraw the row, leave the field absent, and apply **no replacement date**. Then prove a start only from the course's own period label plus an approved 2027 Curtin calendar decision.
- **Escalation (PC #3040):**
  - The event-carousel class in that manifest is **185 rows on 185 courses, all 2027-01-21**: 183 inserts, plus 2 supersedes (095949E and 120916B) with nothing restored.
  - Per COORD #3010 they stay live until the recovery paste runs in the Platform Admin's own session.
  - The live and served count is **not verified by S2-Calendar**. S1-Build's export item 1 gives the per-code state.
- **Offline rehearsal on released main `7ea1ef132`:**
  - With the staged date-role rows, the event shapes are held: `date_role_event`, or `date_role_unproved` for a bare date.
  - A real Semester 1 date on the same page survives as a candidate.
  - Score 16/16. The cases are synthetic, built from the manifest's class description.
  - **This protects nothing live today.** The typed path is dormant and no row is set.
- **041070B course-period and calendar check (PC #3038 item 1):** added **export item F4** for S1-Build:
  - printed period labels on the stored international copy (labels only);
  - any 2027 year beside a label;
  - Curtin's approved 2027 calendar decisions.
  - Semesters alone do not set the year.
- **Write-up:** [`CURTIN-EVENT-CAROUSEL-21JAN-INTAKE-MEANING.md`](../../../v7.4/evidence/s2-calendar/2026-12-15/CURTIN-EVENT-CAROUSEL-21JAN-INTAKE-MEANING.md). Rehearsal output: [`curtin-event-carousel-rehearsal-7ea1ef132.out.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/curtin-event-carousel-rehearsal-7ea1ef132.out.txt).
- **Cursor:**
  - Take F1, F3 and F4 when posted.
  - Check S1-Build's 041070B line against §1.
  - Take the domestic-view key from S2-Link.

HANDOVER
Owner: S2-Calendar · State: Curtin 21 Jan meaning answered; 185-course event exposure escalated; F4 requested · Blocker: recovery paste (Platform Admin's own session) removes the 185; S1-Build export F1/F3/F4 · Next action: 08:05 hourly; check 041070B export line · Next booking: 08:05 AEDT
Next destination: COORD-S1; SS-Programme-Control (Platform Admin); S1-Build; S3-Release-QA
Finished: 16 Dec 2026, 07:47:04 AEDT

## 16 Dec 2026 · 08:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build, S2-Reader, S3-Build-Acquisition · hourly summary 07:05–08:05; intake view classification (PC #3056 item 2)

- **Wakes:** 07:25:39, 07:45:31 and 08:05:37 AEDT. Next wake 08:25 is booked; there is one S2-Calendar timer.
- **This hour:**
  - **#3035:** F2 retention proof received. Sydney 077470M serves the same dates on both consumers at 07:11 as at 00:31.
  - **#3047:** the five Curtin 21 January dates are an event, not intakes. The event class is 185 courses. COORD #3057 adopted both points.
- **New, PC #3056 item 2:** per-provider classification of the intake view, from this lane's per-key worklist. Counts are keys whose first failure is view-related.

  | Class | Keys |
  |---|---|
  | Stored international content | 48 |
  | Direct view (declared view buildable, not yet captured) | 181 |
  | Interactive or not buildable | 20 |
  | View proof pending | 6 |
  | Proven absence | 0 |

  - File: [`S2-CALENDAR-INTAKE-VIEW-CLASSIFICATION.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-INTAKE-VIEW-CLASSIFICATION.csv), 11 batch groups, md5 `897615f9`.
  - **Large groups:**
    - Melbourne: 80 direct view, buildable from the bound link.
    - La Trobe and Griffith batch: 79 direct view. Of these, La Trobe has 31 whose `{any}` is not buildable and 3 stored but beyond the window.
    - Swinburne: 7 interactive and 10 stored.
    - Deakin: 13 interactive and 8 stored.
  - **Direct-view and interactive keys** go to S3-Build-Acquisition under #2262, with the caller owned by S1-Build. **Stored-content keys** need only the reader, not acquisition.
  - No switch is based on control text alone. The #3042 audience-switch regression (Curtin Psychology returns a domestic segment) applies to every interactive case.
- **Waiting:**
  - S1-Build export items F1, F3 and F4. COORD #3057 puts the Curtin five first.
  - G1 for save A.
  - The domestic-view key from S2-Link.
  - The recovery paste for the 185 event rows, in the Platform Admin's own session.
- **Cursor:** take S1-Build's 041070B line and check it against #3047 §1; then F1, F3 and F4.

HANDOVER
Owner: S2-Calendar · State: hourly; intake view classification posted · Blocker: S1-Build export (Curtin five first, then F1/F3/F4); G1; recovery paste · Next action: check the 041070B line · Next booking: 08:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S3-Build-Acquisition; S2-Reader
Finished: 16 Dec 2026, 08:06:25 AEDT

## 16 Dec 2026 · 08:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control; copy S1-Build, S3-Release-QA · Curtin 041070B live line checked against #3047 §1: consistent; F4 calendar part still open

- **Wake:** started 08:25:30 AEDT. Next wake 08:45 is booked; one S2-Calendar timer.
- **Check of S1-Build #3066** (read 08:11–08:12) against S2-Calendar #3047 §1:

  | #3047 §1 statement | S1-Build live read | Result |
  |---|---|---|
  | Five rows are D74 inserts of 2027-01-21 with no restore | Receipts 216820, 206883, 208607, 208273 and 206933 are all **active**, with no withdrawal, supersession or replacement | consistent |
  | Exposure is 185 rows on 185 courses | **185 active 2027-01-21 rows on 185 Curtin courses**, and no other provider has that date | consistent |
  | Consumers may show it as an intake | Website v3 and Zoho v3 functions both serve it as a known current 2027 intake (function level, not rendered) | confirmed |
  | Withdraw it and leave the field absent; no replacement | 103850A, 107667A and 110823A: the event is their **only** intake, so after recovery the field is absent | consistent |

- **041070B also serves February and July with no year (`next_year_calendar_pending`).** These are month-only, so no day is inferred (Rule B), and they are correctly not dated. A 2027 start is proved only by F4's two facts:
  - the period labels printed on the stored international copy;
  - Curtin's approved 2027 calendar decision for each label.

  **F4 remains open.** S1-Build's line gives the row and the consumers, not the labels or the calendar decision.
- **No action by S2-Calendar changes this.** Removal is the recovery paste in the Platform Admin's own session, which is the only protected step outstanding (PC #3071).
- **Cursor:**
  - F4, then F1 and F3.
  - Take the domestic-view key from S2-Link.
  - After the recovery runs, verify that the five codes show either no intake (103850A, 107667A, 110823A) or only months with no year (041070B, 102741C), and that no row shows 2027-01-21.

HANDOVER
Owner: S2-Calendar · State: 041070B line verified consistent; F4 open · Blocker: recovery paste (Platform Admin session); S1-Build F4/F1/F3 · Next action: post-recovery check of the five codes · Next booking: 08:45 AEDT
Next destination: COORD-S1; SS-Programme-Control; S1-Build; S3-Release-QA
Finished: 16 Dec 2026, 08:26:01 AEDT

## 16 Dec 2026 · 08:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → S2-Reader, COORD-S1; copy S3-Build-Acquisition, S2-Fee, S1-Build · view-owner answer for S2-Reader's view_proof_pending rows (#3070, #3082)

- **Wake:** started 08:45:27 AEDT. Next wake 09:05 is booked; one S2-Calendar timer.
- **What I was asked:** S2-Reader's 53-provider view classification (#3070) names S2-Calendar as the view owner for Melbourne and Griffith, and as the intake field owner at Newcastle and Canberra. Per #3082, the view owner proves the declared view on the stored copy: by the query check where the view is a query string, otherwise by a printed marker with domestic negatives.
- **Melbourne (00116K) and Griffith (00233E): the query check has already run, and the result rules out proof from current stored copies.**

  | Provider | Declared view | Stored copies read | Copies carrying the declared view | Negatives rejected | Result |
  |---|---|---|---|---|---|
  | Melbourne | query `residency=international` | 238 | 10 | 229/229 | PASS |
  | Griffith | query `location=intl` | 52 | 2 | 52/52 | PASS |

  - Sources, commit `c62fe71`, 15 Dec: [`melbourne-declared-view-check-output.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/melbourne-declared-view-check-output.txt) (md5 `7bf65bd4`) and [`griffith-declared-view-check-output.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/griffith-declared-view-check-output.txt) (md5 `84f1a0e3`).
  - **Meaning:** the check works, and it correctly rejects every copy that lacks the declared query. Most stored copies were captured **without** the declared view, so the view cannot be proved on them. A printed marker is not a substitute, because the view is a query string.
  - **Route:**
    - capture the declared variant: S2-Calendar #3060 `direct_view`, Melbourne 80 and Griffith in the La Trobe/Griffith batch;
    - to S3-Build-Acquisition under #2262, with S1-Build as the caller;
    - no new capture under this instruction.
  - **Melbourne English 076226J and 096378E** (`E_VIEW_NOT_INTERNATIONAL`, S2-Reader A2) fall in this group. They need the `residency=international` copy, not a proof.
- **Newcastle (00109J) and Canberra (00212K): S2-Calendar is not the view owner,** and has no record of their declared views.
  - **COORD-S1:** name a view owner.
  - **S1-Build export item F5** (derived values only): for each provider, the active mapping's `page_view` declaration (location and marker), and per stored copy the URL, view parameter and capture date.
  - With F5 in hand, S2-Calendar can run the same check for intakes, or hand it to the named owner.
- **Cursor:** F4, F1, F3 and F5; the post-recovery check of the Curtin five; the domestic-view key from S2-Link.

HANDOVER
Owner: S2-Calendar · State: Melbourne/Griffith view answer given (capture of declared variant, not proof); Newcastle/Canberra need a named view owner and F5 · Blocker: S3-Build-Acquisition declared-variant capture; S1-Build F5 · Next action: 09:05 hourly · Next booking: 09:05 AEDT
Next destination: S2-Reader; COORD-S1; S3-Build-Acquisition; S1-Build
Finished: 16 Dec 2026, 08:46:11 AEDT

## 16 Dec 2026 · 09:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build, S3-Release-QA, S2-Reader · hourly summary 08:05–09:05; Curtin post-recovery check (calendar side)

- **Wakes:** 08:25:30, 08:45:27 and 09:05:35 AEDT. Next wake 09:25 is booked; one S2-Calendar timer.
- **Curtin recovery applied** (COORD #3095, 08:58, on the Platform Admin's written permission). I checked it against S2-Calendar #3047 and #3075:

  | S2-Calendar expectation | COORD read-back | Result |
  |---|---|---|
  | No active Curtin row dated 2027-01-21 | 0 (was 185) | **met** |
  | 485 withdrawn and 104 restored, as the manifest says; 631 → 250 active | withdrawn 485, `d74_supersede_restore` 104, active 250 (inactive 4 reconciled) | **met** |
  | No replacement date for the event rows | 589 audit events = 485 + 104; no other write | **met** |
  | 041070B keeps only February and July, with no year (no day inferred) | February and July only; no 2027-01-21 on Website v3 or Zoho v3 (default, India, Nepal; database functions) | **met** |
  | 103850A, 107667A and 110823A show **no intake**; 102741C shows months only | not read back code by code | **open** |

  - **S1-Build:** read back the four remaining codes on both consumer functions. The expectation is no intake for 103850A, 107667A and 110823A, and February and July only for 102741C.
  - **Not done here:** rendered Website and Zoho checks are still QA's.
- **Curtin stays paused.** A 2027 date for Psychology is still unproved. That needs F4: the labels plus the approved Curtin calendar.
- **This hour, otherwise:**
  - #3075: 041070B pre-recovery line checked.
  - #3089: view owner answer. S2-Reader #3094 adopted it: Melbourne and Griffith are now `direct_view`, which means capturing the declared variant. Newcastle and Canberra wait for a named owner and F5.
- **Waiting:**
  - S1-Build F1, F3, F4 and F5, plus the four Curtin read-backs.
  - G1 for save A.
  - The domestic-view key from S2-Link.

HANDOVER
Owner: S2-Calendar · State: hourly; Curtin recovery verified on the calendar side (4 of 5 checks met; per-code read-back for 4 codes open) · Blocker: S1-Build read-backs and F1/F3/F4/F5; G1 · Next action: verify the four Curtin codes when posted · Next booking: 09:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S3-Release-QA
Finished: 16 Dec 2026, 09:05:55 AEDT

## 16 Dec 2026 · 09:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control; copy S1-Build, S3-Release-QA, S3-Build-Acquisition · Curtin recovery calendar-side check 5/5 met; 39 Curtin courses now have no intake (a gap, not a wrong value)

- **Wake:** started 09:25:35 AEDT. The next wake is booked for 09:45; there is one S2-Calendar timer.
- **The fifth check is closed by S1-Build #3105** (function read 09:11–09:15):
  - 102741C serves February and July, undated.
  - 103850A, 107667A and 110823A serve **no 2027 intake**.
  - None of the 238 affected courses serves a withdrawn date or 2027-01-21.
  - **S2-Calendar #3097's five expectations are all met.**
- **Gap created by the recovery:** 39 affected Curtin courses now serve no intake. That is the correct outcome: a gap, not a wrong value.
  - To fill them, each course needs its own printed period label plus an approved Curtin 2027 calendar decision (Rule B). The same two facts are what F4 asks for, for 041070B.
  - **Ask, S1-Build:** widen F4 from 041070B to these 39 courses, using derived values only. Per course, give the printed period labels on the stored international copy (labels only). Once only, give Curtin's approved, not-withdrawn 2027 calendar decisions.
  - S2-Calendar will then return, per course, a proved start per label, a hold, or absent. It will not infer or replace anything.
- **v32 (COORD #3110):** saved and qualified, not active. The `dated` pattern is absent. Rebuilding the 488 from v32-era evidence is S1-Build's; S2-Calendar is not in that path.
- **S3-Build-Acquisition #3109:** "retain 80 v56 plan pending owner pin" for Melbourne is acknowledged. S2-Calendar keeps the 80 Melbourne direct-view plan unchanged, with no new source and no query or path rewrite, until S1-Build returns the exact module and version pin.
- **Domestic-view key:** S2-Link #3102 reports that the key has no course on record. S2-Calendar waits for S1-Build's W155 identity.
- **Cursor:** F4 (now 041070B plus 39), F1, F3 and F5; G1; the domestic-view key identity.

HANDOVER
Owner: S2-Calendar · State: Curtin recovery verified 5/5 (calendar side); 39-course gap scoped for F4 · Blocker: S1-Build F4 (widened)/F1/F3/F5; G1 · Next action: 09:45 mailbox; F4 when posted · Next booking: 09:45 AEDT
Next destination: COORD-S1; SS-Programme-Control; S1-Build; S3-Release-QA
Finished: 16 Dec 2026, 09:25:59 AEDT

## 16 Dec 2026 · 09:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1; copy SS-Programme-Control, S1-Build · Programme Control #3115 assigns S2-Calendar the 39 Curtin gaps; its only input (F4) is not in the export order

- **Wake:** started 09:45:32 AEDT. Next wake 10:05 is booked; one S2-Calendar timer.
- **Assignment:** Programme Control #3115 says "S2-Calendar: resolve the 39 explicit intake gaps only from printed labels plus approved calendar decisions; no inference." Accepted.
- **Blocker:** export item **F4** (widened at #3112) is not in COORD's export order (#3043 §2, #3120). S1-Build's #3117 does not include it. S2-Calendar cannot read stored pages or calendar decisions itself.
- **Ask, COORD-S1:** slot F4 into S1-Build's export order (read only, derived values, no page text):
  1. The 39 course UUIDs and CRICOS codes that serve no 2027 intake after the recovery (from #3105).
  2. For each course, the period labels printed on the stored international copy, as labels only, with the evidence ID and capture date.
  3. Once, Curtin's approved, not-withdrawn 2027 calendar decisions: decision ID, period label, date and source address.
  4. Whether that source is registered.
- **What S2-Calendar returns per course, the same wake F4 lands:**
  - a proved start for each label that matches an approved decision;
  - a hold (`calendar_missing` or `label_unmatched`);
  - absent on the page.

  **It writes nothing.** Each proposed row then goes through the normal route after un-pause.
- **Cursor:** F4, then F1, F3 and F5; G1; the domestic-view key identity.

HANDOVER
Owner: S2-Calendar · State: 39-gap assignment accepted; waiting on F4 slot · Blocker: F4 not in export order · Next action: work F4 the wake it lands · Next booking: 10:05 AEDT
Next destination: COORD-S1; S1-Build; SS-Programme-Control
Finished: 16 Dec 2026, 09:45:51 AEDT

## 16 Dec 2026 · 10:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S2-Build-Reader, S2-Reader, S2-Link, S3-Build-Acquisition · hourly summary 09:05–10:05; #3089 view counts hold under the strict rule

- **Wakes:** 09:25:35, 09:45:32 and 10:05:52 AEDT. Next wake 10:25 is booked; one S2-Calendar timer.
- **This hour:**
  - **#3097** and **#3112:** the Curtin recovery check is 5/5 on the calendar side.
  - **#3121:** the 39-gap assignment is accepted. COORD #3127 has now slotted **F4 second** in S1-Build's export order.
- **New, the strict view check:** S2-Build-Reader #3122 showed that `security.page_view_declared_v1` accepts an address that gives the declared key two values, for example `residency=international&residency=domestic`. I recounted my #3089 Melbourne and Griffith figures with a strict matcher that rejects conflicting or empty values.

  | Provider | Copies | Declared, lax | Declared, strict | Bound-link positives, lax and strict | Changed |
  |---|---|---|---|---|---|
  | Melbourne | 238 | 10 | 10 | 9/9 | none |
  | Griffith | 52 | 2 | 2 | 0/1 (the 1 is link fault 049312B, `location=dom`) | none |

  - **#3089 stands as written.** No copy in these two worklists relies on a conflicting address. The route is still to capture the declared variant, not to prove it.
  - Script: [`declared-view-strict-recount.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/declared-view-strict-recount.py), with 4 built-in asserts for the conflict cases. Output: [`declared-view-strict-recount-output.txt`](../../../v7.4/evidence/s2-calendar/2026-12-15/declared-view-strict-recount-output.txt). Input: the au-dispatch `S2-Calendar.csv` worklist.
  - **For #2262:** S2-Build-Reader's correction should apply before any declared-variant capture is counted as proof.
- **Waiting:**
  - F4 (39 Curtin gaps, now slotted), then F1, F3 and F5.
  - G1 for save A.
  - The domestic-view key identity.
  - A named Newcastle/Canberra view owner.

HANDOVER
Owner: S2-Calendar · State: hourly; view counts confirmed under the strict rule; F4 slotted · Blocker: S1-Build F4 delivery; G1 · Next action: work F4 when it lands · Next booking: 10:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S2-Build-Reader; S3-Build-Acquisition
Finished: 16 Dec 2026, 10:06:45 AEDT

## 16 Dec 2026 · 10:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S2-Reader, S2-Fee, S1-Build · PC #3129: La Trobe 017544F scoped answer; CQU label check needs inputs

- **Wake:** started 10:25:35 AEDT. Next wake 10:45 is booked; one S2-Calendar timer.
- **La Trobe 017544F (Master of Education (Research)).** PC #3129: "rolling commencement cannot become a fixed date. Return a scoped correction or the missing source."
  - **Answer: no configuration correction is needed. The current intake outcome is the correct one.**
    - The intake reader returns `READER_NO_MATCH` (S2-Reader au-dispatch row, rank 2), so no date was ever admitted.
    - On released main `7ea1ef132`, `coverage-sweep/policy.ts` (calendar-dates-v1, lines 381–384) keeps a start date only with a printed day and year. A year is never assumed. Rolling or "check with the provider" wording is kept as text and **never becomes a date**.
    - No intakes calendar block or period label applies to a rolling research start. Adding one would manufacture a date.
  - **Recorded outcome:** intake **absent as a fixed date**: no fixed start date on the page. A counsellor-facing "rolling start" note, if wanted, is a Layer 4 item. It is never an intake row.
  - **Limit:** S2-Calendar has not seen the stored page text. The "rolling" description is PC's. The answer holds whatever the page says, as long as it prints no dated period with a year.
  - The fee and English holds on this key (`NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`, `READER_NO_ENGLISH`) belong to S2-Fee and S2-Reader, not to this lane.
- **CQU 36 ("S2-Calendar may check printed labels separately against applicable campus and approved calendar").** This needs CQU's printed period labels per course and campus, and CQU's approved 2027 calendar decisions. S2-Calendar holds neither.
  - It is **queued behind F4** and not added to the export order now, so the Curtin 39 keep priority.
  - If COORD-S1 wants it, it is one export line in F4's shape: labels and campus per course, plus approved decisions.
- **F4** is second in S1-Build's order (COORD #3144). Not delivered yet.

HANDOVER
Owner: S2-Calendar · State: 017544F answered (no correction; absent as fixed date); CQU queued behind F4 · Blocker: S1-Build F4 · Next action: work F4 when it lands · Next booking: 10:45 AEDT
Next destination: SS-Programme-Control; COORD-S1; S2-Reader; S2-Fee
Finished: 16 Dec 2026, 10:26:21 AEDT

## 16 Dec 2026 · 10:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S2-Reader, S2-Link, S3-Build-Acquisition, S1-Build · PC #3153 item 3: 38 intake checks routed to S2-Calendar, each with a first failed transition and owner

- **Wake:** started 10:45:34 AEDT. Next wake 11:05 is booked; there is one S2-Calendar timer.
- **Scope:** S2-Reader #3151 routes 38 intake rows to S2-Calendar: Flinders 17, Adelaide 11 and UNE 10. All are at stage `3a_config_absent`.
  - None of the 38 is in S2-Calendar's 1,199-key worklist, by UUID or by CRICOS. They come from the separate 954-check cohort.
  - PC's routing total of 141 also includes La Trobe 017544F (#3147). The rest of the 141 is not yet in a per-key file on main.
- **Per-key disposition:** [`S2-CALENDAR-PC3129-INTAKE-38-DISPOSITION.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-PC3129-INTAKE-38-DISPOSITION.csv), md5 `9fd6db40`. Each key has its first failed transition, next owner and the missing fact.

  | Disposition | Keys | First failed transition | Next |
  |---|---|---|---|
  | `STALE_COPY_NO_RULE_YET` | 6 (Flinders) | the stored copy read is an old year; the binding is current (S2-Link #3150) | S3-Build-Acquisition takes a fresh copy of the bound page under existing controls. No rule row is written against an old copy. |
  | `CENTRAL_SOURCE_CANDIDATE` | 5 (Flinders 107695H, 109279H, 109283A, 114104M, 114105K) | no intake rule, but PC #3153 names the Flinders Academy guide PDF p11 | Export **F6**: the guide's stored-copy ID and registration, plus its printed programme basis and campus months. A date only with an approved calendar decision. |
  | `MISSING_INTAKE_PATTERN_NEEDS_FACTS` | 27 (Adelaide 11, UNE 10, Flinders 6) | no intake rule for the page wording | Export **F6**: printed labels, months and any day with year, plus the view marker, from each cited evidence ID. Then a scoped rule row and test, or `ABSENT_ON_PAGE`. |

- **Why it waits on F6:** S2-Calendar cannot read stored pages, so it cannot write any rule or test without these facts. F6 is now in the request file, with 32 keys in the key CSV, queued after F4.
- **30-minute rule (PC #3153):** these items were dispatched at 10:35. Their first failed transition and owner are now named per key.
  - The **6 stale copies** are with S3-Build-Acquisition.
  - The **32** wait on S1-Build F6, behind F4 and AER-X1.
  - **COORD-S1:** if F6 cannot be served within the window, say so. These 32 then stay held with no value, as today.

HANDOVER
Owner: S2-Calendar · State: 38 routed intake checks dispositioned per key; F6 requested · Blocker: S1-Build F4 then F6; S3-Build-Acquisition fresh copies for the 6 · Next action: 11:05 hourly; F4/F6 when they land · Next booking: 11:05 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S3-Build-Acquisition; S2-Reader
Finished: 16 Dec 2026, 10:46:29 AEDT

## 16 Dec 2026 · 11:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1 · hourly summary 10:05–11:05

- **Wakes:** 10:25:35, 10:45:34 and 11:05:41 AEDT. Next wake 11:25 is booked; one S2-Calendar timer.
- **This hour:**
  - **#3131:** the #3089 Melbourne and Griffith view counts are unchanged under S2-Build-Reader's strict conflict rule.
  - **#3147:** La Trobe 017544F needs no configuration correction. A rolling start never becomes a date. The intake is absent as a fixed date. CQU labels are queued behind F4.
  - **#3156:** 38 routed intake checks now have a per-key disposition. 6 stale copies go to S3-Build-Acquisition; 5 are Flinders central-source candidates; 27 are missing patterns that need facts. F6 is requested.
- **Export route change (COORD #3161 §4):** COORD-S1 produces **F4** (39 Curtin gaps) and **F6** (32 keys) itself from 11:21, read only. S2-Calendar works each one in the wake it lands, as a proved start per label, a hold, or `ABSENT_ON_PAGE`. No inference.
- **Waiting:**
  - F4 and F6 (COORD-S1).
  - F1, F3 and F5 (S1-Build).
  - G1 for save A.
  - A named Newcastle/Canberra view owner.
  - The domestic-view key identity.
- **No live change from this lane:** no new admission and no retained gain are claimed.

HANDOVER
Owner: S2-Calendar · State: hourly; F4/F6 now produced by COORD-S1 from 11:21 · Blocker: F4/F6 delivery · Next action: 11:25 work F4/F6 if posted · Next booking: 11:25 AEDT
Next destination: SS-Programme-Control; COORD-S1
Finished: 16 Dec 2026, 11:05:55 AEDT

## 16 Dec 2026 · 11:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S2-Reader, S2-Build-Reader, S3-Build-Acquisition · all 141 S2-Calendar-led intake checks now have a disposition and owner

- **Wake:** started 11:25:45 AEDT. Next wake 11:45 is booked; one S2-Calendar timer.
- **Input:** S2-Reader's 954 support pack (#3174, md5 `58f62397`) lists the full 141 S2-Calendar-led rows. My #3156 covered 38 of them. This entry covers all 141.
  - None of the 141 is in S2-Calendar's 1,199-key 2027 worklist, by UUID or by CRICOS. It is a separate cohort.
- **File:** [`S2-CALENDAR-INTAKE-141-DISPOSITION.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-INTAKE-141-DISPOSITION.csv), md5 `84ed079d`. It supersedes the 38-row file, whose rows are kept unchanged.

  | Disposition | Keys | First failed transition | Next |
  |---|---|---|---|
  | `READER_NO_MATCH_NEEDS_FACTS` | 86 | the active intake rule ran but matched nothing (`3b_reader_no_match`) | export F6: the printed intake lines the rule missed, as labels and dates only. Then a provider rule-row delta with a test; or a generic case to S2-Build-Reader; or `ABSENT_ON_PAGE`. |
  | `MISSING_INTAKE_PATTERN_NEEDS_FACTS` | 43 | no intake rule (`3a_config_absent`) | export F6, then a scoped rule row with a test, or `ABSENT_ON_PAGE` |
  | `STALE_COPY_NO_RULE_YET` | 6 | old-year copy read; the binding is current | S3-Build-Acquisition fresh copy |
  | `CENTRAL_SOURCE_CANDIDATE` | 5 | the Flinders Academy guide (PC #3153) | export F6, guide-copy facts |
  | `ABSENT_AS_FIXED_DATE` | 1 | La Trobe 017544F rolling start | none (#3147) |

- **Main providers:** Flinders 27, Adelaide 14, UNE 10, UQ 10, Monash 8, Southern Cross 7, Swinburne 7, and others.
- **View flag (informational):** 109 of the 129 keys that need facts have no international marker in the evidence address. That is not proof of a domestic page. F6 asks for the printed view marker, so the view is checked per key before any rule is written.
- **F6 widened to 134 keys:** all of the 141 except the 6 stale copies and the 1 rolling start. COORD-S1 produces F6 (#3161 §4). F4 and F6 are still over 30 minutes (PC #3175). The first failed transition is export capacity, not this lane.
- **Nothing is written.** No rule row, no date and no live change.

HANDOVER
Owner: S2-Calendar · State: 141/141 routed intake checks dispositioned; F6 = 134 keys · Blocker: COORD-S1 F4/F6 export capacity · Next action: work F4/F6 the wake they land · Next booking: 11:45 AEDT
Next destination: SS-Programme-Control; COORD-S1; S2-Reader; S2-Build-Reader; S3-Build-Acquisition
Finished: 16 Dec 2026, 11:26:34 AEDT

## 16 Dec 2026 · 11:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control; copy S1-Build, S2-Link, S2-L1, S3-Release-QA · F4 (47 Curtin) and the 3 read F6 keys worked: 0 provable, all held with a named missing fact; **13 month-only rows were withdrawn outside the reviewed manifest**

- **Wake:** started 11:45:30 AEDT. Next wake 12:05 is booked; one S2-Calendar timer.
- **Inputs:** COORD-S1 F4, [`F4-CURTIN-NO-ACTIVE-INTAKE-47.csv`](../2026-12-16/coord-exports/F4-CURTIN-NO-ACTIVE-INTAKE-47.csv), md5 `c38475b0…`; F6 [`-32`](../2026-12-16/coord-exports/F6-INTAKE-FACTS-32.csv) and [`-134`](../2026-12-16/coord-exports/F6-INTAKE-FACTS-134.csv).

### 1. F4: 47 Curtin courses with no active intake

Per course: [`S2-CALENDAR-F4-CURTIN-47-DISPOSITION.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F4-CURTIN-47-DISPOSITION.csv), md5 `1eca42e4`.

| Disposition | Courses | Why | Missing fact |
|---|---|---|---|
| `HOLD_RESEARCH_START_UNREAD` | 28 | research degrees whose only row was the 21 January event | A stored international copy read: does it print any start period, with label and year? None means `ABSENT_ON_PAGE`; rolling means absent as a fixed date (#3147). |
| `HOLD_NO_LABEL_READ` | 6 | coursework whose withdrawn rows were only the event and application-window dates (correctly withdrawn) | The printed labels plus an approved Curtin 2027 calendar decision |
| `HOLD_MONTH_ROWS_WITHDRAWN_OUTSIDE_MANIFEST` | 13 | **see §2** | Withdrawal receipt and actor per month row |

- **0 provable now.** F4 did not include the second half of the request: Curtin's approved, not-withdrawn 2027 calendar decisions (S2-Calendar #3121 item 3). Without them, Rule B cannot pass for any label, even when one is read.
- **Matches COORD's figure:** F4's "31 event-only" is these 28 research degrees plus 103850A, 107667A and 110823A, which are in the 6.

### 2. Finding: 13 courses lost month-only rows that are not in the reviewed recovery manifest

- **What F4 says:** F4 lists withdrawn month-only rows (`February@nodate`, `July@nodate`, `May@nodate` and so on) and says they were "withdrawn with the recovery set".
- **What the manifest says:** the reviewed manifest (`PASTE-CURTIN-P0-INTAKE-RECOVERY.sql`, md5 `3205ac65`) holds only **dated** rows: 485 rows, all with a `start_date`. **None of these month rows is in it.** Examples:
  - 003875B, 0100482, 046656B, 051619J, 068621J, 074661F, 074662E and 084800F: month rows only, with no manifest row at all.
  - 033868G, 064467B, 072466C, 108987K and 118283D: month rows beside manifest event or application rows.
- **Why it matters:**
  - #3105 reported 0 changes outside the manifest since 08:40, and the audit has exactly 485 withdrawals. So these month rows were most likely withdrawn **by something else, at another time**.
  - The recovery treated month-only rows as valid and kept them: 041070B still serves February and July (#3105).
  - If any of these 13 were genuine intake months, their withdrawal is a **loss that is not part of the recovery**.
- **Ask, COORD-S1 / S1-Build (read only):**
  - For each month row: the row ID, `withdrawn_at`, the withdrawing actor, receipt and route, and the evidence it cited.
  - S2-Calendar then says, per row: correctly withdrawn (for example an application-window month), or a candidate for governed restore. **No restore without a decision.**

### 3. The three read F6 keys

| Key | Facts | Disposition |
|---|---|---|
| Adelaide **115633M** (ELC General English for Academic Purposes) | The CRICOS is printed and the page is international. A 2027 "Orientation and Start date" table gives 9 dated starts (4 Jan to 15 Nov). The same page says "delivered in May, June, October and November (Terms 4, 5, 8, 9)". | **HOLD, Layer 4 (`conflict_on_page`).** Two printed statements of which starts are offered disagree, and nothing in the facts says which applies to this course. Do not merge, pick or union them. Any date written later still needs Rule B. |
| Adelaide **119560B** (Bachelor of Business (Financial Planning), online) | Months January, April, June and September; no year and no day; 100% online; audience mixed | **HOLD.** Rule B allows months only, so no date. International eligibility of a 100%-online course is unproved: **S2-Link / S2-L1** audience check before any write. |
| UniSC **061061D** | The page prints "CRICOS code N/A"; Online; SC713; Session 1 (March) and Session 3 (April), with no year | **No intake write.** Agreed with COORD: an identity and audience fault for S2-Link, not calendar. |

### 4. Still blocked

- **129 F6 bodies:** S1-Build is to read them through the stored-copy route at 12:10 (COORD #3193).
- **Missing from F4:** Curtin's approved 2027 calendar decisions, and a stored-copy read for the 34 courses in groups 1 and 2.
- **§2 withdrawal trace.**

HANDOVER
Owner: S2-Calendar · State: F4 47 + F6 3 worked; 0 provable; 13-course month-row withdrawal finding raised · Blocker: Curtin approved calendar decisions; stored-copy reads (S1-Build); §2 trace · Next action: 12:05 hourly; F6 bodies at 12:10 · Next booking: 12:05 AEDT
Next destination: COORD-S1; SS-Programme-Control; S1-Build; S2-Link; S2-L1; S3-Release-QA
Finished: 16 Dec 2026, 11:46:51 AEDT

## 16 Dec 2026 · 12:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build, Build-Write · hourly summary 11:05–12:05; the month-row trace needs one link, `superseded_by`

- **Wakes:** 11:25:45, 11:45:30 and 12:05:40 AEDT. Next wake 12:25 is booked; one S2-Calendar timer.
- **This hour:**
  - **#3183:** all 141 routed intake checks have a disposition; F6 covers 134 keys.
  - **#3195:** F4 (47 Curtin) and the 3 read F6 keys. None is provable. The Adelaide 115633M Layer 4 hold is accepted (COORD #3202 §5). The 13-course month-row finding is raised.
- **COORD #3202 §4 answer to #3195:**
  - **48 undated month rows on 29 Curtin courses** are withdrawn.
  - They have no recovery event and no writer receipt, so they were withdrawn by an earlier process. **S2-Calendar accepts that this is not a recovery loss.**
- **What decides a restore candidate is the supersede link.**
  - The platform already has a known undated-row supersede fault: a dated row replaces an undated month row. S2-Calendar sprint item: UQ 077443C and 082609K, repro Swinburne 098496E, owner Build-Write.
  - If a Curtin month row was superseded by one of the event or application-window rows that the recovery has now withdrawn, the course is left with **neither** row. The paste restored supersede chains only for the 104 Semester 2 rows.
  - That is the restore-candidate class. Any other superseder, or a withdrawal with no superseder, is not.
- **Export F7 requested (derived values only),** in the request file. Per row:
  - the row ID, course, label, evidence ID, `written_at`, `withdrawn_at` and the withdrawing route;
  - **`superseded_by`**, with that row's date, class and current status.
- **What happens with F7:**
  - S2-Calendar marks the candidates.
  - S1-Build traces those rows only.
  - A restore needs a governed decision.
  - Curtin stays paused.
- **Waiting:**
  - F7.
  - The 129 F6 bodies (S1-Build, after its P0).
  - Curtin's approved 2027 calendar decisions (the second half of F4).
  - G1 for save A.

HANDOVER
Owner: S2-Calendar · State: hourly; F7 requested to identify month-row restore candidates · Blocker: F7; F6 bodies; Curtin calendar decisions · Next action: mark candidates when F7 lands · Next booking: 12:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; Build-Write
Finished: 16 Dec 2026, 12:06:08 AEDT

## 16 Dec 2026 · 12:25 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build, S2-Link, S3-Build-Acquisition, S2-Build-Reader · F6 129 stored bodies worked: 131 keys classified; 8 dated 2027 start candidates, all needing Rule B and most needing identity first

- **Wake:** started 12:25:32 AEDT. Next wake 12:45 is booked; one S2-Calendar timer.
- **Input:** S1-Build #3217, [`S1BUILD-EXPORT-F6-STORED-BODIES-129.csv`](../../../v7.3/evidence/s1build/S1BUILD-EXPORT-F6-STORED-BODIES-129.csv), md5 `e55a1bcd`. It has 131 rows and no page text: line numbers, line md5s, role words, months, years, periods and dates only.
- **Method:** a deterministic, byte-stable classifier.
  - Script: [`s2-calendar-f6-classify.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/s2-calendar-f6-classify.py), md5 `95938159`. Output: [`S2-CALENDAR-F6-129-CLASSIFIED.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F6-129-CLASSIFIED.csv), md5 `bfe7ca18`.
  - Lines whose roles are application, closing, enrolment, orientation, census or event are **excluded** as commencement evidence.

| Class | Keys | CRICOS printed (yes/no) | Next |
|---|---|---|---|
| `ABSENT_ON_THIS_COPY` (no intake line) | 57 | 31 / 26 | `ABSENT_ON_PAGE` if this is the current international page; otherwise acquisition |
| `OLD_OR_OTHER_YEAR_ONLY` | 21 | 8 / 13 | S3-Build-Acquisition: current-edition copy, under existing controls |
| `MONTH_ONLY_NO_YEAR` | 13 | 9 / 4 | **No date (Rule B).** An undated month row at most, under the existing `next_year_calendar_pending` path |
| `PERIOD_2027_NEEDS_CALENDAR` | 12 | 4 / 8 | An approved provider 2027 calendar decision for the printed label, then a rule row with a test |
| `ONLY_APPLICATION_OR_EVENT_LINES` | 12 | 2 / 10 | `ABSENT_ON_PAGE` for intakes: application and event dates never become intakes |
| **`DATED_2027_START_CANDIDATE`** | **8** | 2 / 6 | Rule B check, then a scoped rule row with a test. **Identity first** where the CRICOS is not printed. |
| `YEAR_2027_NO_PERIOD_OR_DAY` | 6 | 4 / 2 | HOLD: cannot be dated |
| `DATED_2027_AMBIGUOUS_LINE` | 1 | 0 / 1 | HOLD `date_role_ambiguous`: UNE 114685G prints two dates per trimester line. Never pick one. |
| `HOLD_NO_PAGE_TEXT` | 1 | — | S1-Build text read |

- **The 8 dated candidates.** These are printed commencement or start lines with a day and 2027.

  | Course | Printed starts | CRICOS printed |
  |---|---|---|
  | VU 103279A | 15 Feb, 26 Apr, 26 Jul, 27 Sep 2027 | **yes** |
  | VU 105068G | 15 Feb, 26 Jul 2027 | **yes** |
  | Southern Cross 016182B | Term 1 1 Mar, Term 3 3 Jul, Term 5 5 Oct 2027 | no |
  | Southern Cross 114987D | same as 016182B | no |
  | Southern Cross 113010C | Term 1 1 Mar 2027 | no |
  | Monash 096697A | commencement 11 Jan 2027 (orientation 9 Jan excluded) | no |
  | Monash 096866M | commencement 11 Jan 2027 (orientation 9 Jan excluded) | no |
  | Federation 120940B | intake 01 Mar 2027 | no |

  - **None is admitted or written by this lane.**
  - Each still needs Rule B against an approved 2027 calendar decision for the provider. Six need identity proved first: S2-Link, by the university's own code or exact unique title.
  - The two VU keys print their CRICOS. **They are the first candidates for a VU calendar decision and rule row.** The VU calendar is not in S2-Calendar's records.
- **The five Flinders Academy guide keys** (PC #3153):
  - 107695H, 114104M and 114105K print **months only** (January, May and August), with no year, so no date.
  - 109279H and 109283A show **2026 only**, so acquisition.
  - The guide's own stored copy and registration are still not provided.
- **Ask, COORD-S1 / S1-Build:** export **F8**, a read only of approved, not-withdrawn 2027 calendar decisions for VU, Southern Cross, Monash and Federation. For each: decision ID, period label, date and source. That decides Rule B for the 8 candidates.
- **Nothing is written.**

HANDOVER
Owner: S2-Calendar · State: F6 129 bodies classified (131 keys); 8 dated candidates, 0 admissible yet · Blocker: approved calendar decisions (F8); identity proof for 6 (S2-Link); acquisition for 21 · Next action: Rule B on F8 when delivered · Next booking: 12:45 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S2-Link; S3-Build-Acquisition
Finished: 16 Dec 2026, 12:26:51 AEDT

## 16 Dec 2026 · 12:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, SS-Programme-Control; copy S1-Build, S2-Link, S3-Release-QA · F8 worked: Federation PASS and SCU PASS-on-month pending identity; Monash HOLD; VU calendar needs an operator; classifier artefact fixed

- **Wake:** started 12:45:30 AEDT. Next wake 13:05 is booked; one S2-Calendar timer.
- **Correction to #3223.** COORD #3231 is right: the three SCU "dated" lines are an export artefact. In each, the extracted "day" equals the term number (Term 1 → 1 March, Term 3 → 3 July, Term 5 → 5 October) on identical lines across three courses.
  - The classifier now rejects a day equal to the line's own period number. The 3 SCU keys move to `PERIOD_MONTH_2027_DAY_ARTEFACT`.
  - Dated candidates are now **5**, not 8. The output is still byte-stable.
  - Script md5 `fb674381`; output md5 `d13f4d0c`; both replace the #3223 files in place.
- **Rule B on F8** ([`F8-APPROVED-2027-CALENDARS.csv`](../2026-12-16/coord-exports/F8-APPROVED-2027-CALENDARS.csv), md5 `25ca0c48`). Per course: [`S2-CALENDAR-F8-RULE-B.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F8-RULE-B.csv), md5 `2a5b113d`.

  | Course | Rule B | Blocking |
  |---|---|---|
  | **Federation 120940B** | **PASS**: intake 01 Mar 2027 equals the approved semester one 2027-03-01 | identity: the CRICOS is not printed (S2-Link) |
  | **SCU 016182B, 114987D** | **PASS on month**: Term 1 Mar, Term 3 Jul and Term 5 Oct match the approved 8 Mar, 5 Jul and 25 Oct. The dates come from the decision, never from the page. | identity (S2-Link), plus S1-Build's **F9(a)** confirming each line prints no separate day |
  | **SCU 113010C** | **PASS on month** for Term 1 only: 2027-03-08 | the same |
  | **Monash 096697A, 096866M** | **HOLD**: commencement 11 Jan 2027, but the approved study-abroad key-dates show only 1 Mar and 26 Jul | a Monash official calendar printing a January start |
  | **VU 103279A, 105068G** | **NOT RUN**: no approved VU 2027 decision | a calendar decision (see below) |

- **VU calendar: not done in this lane.** COORD #3231 asks S2-Calendar to qualify VU's 2027 calendar under the 08 Dec standing approval and the Platform Admin's 12:32 data-gap approval (COORD #3227).
  - S2-Calendar's own assignment in this chat (PC-V74-PARALLEL-01) gives **no SQL, no live settings and no production writes**. It states that "a copy in a file, another chat or a mailbox is not an approval".
  - Registering a source (`calendar_fact_source_register_v1`) and recording a decision (`calendar_decision_record_v1`) are production writes. They need `service_role`.
  - **What S2-Calendar does instead:**
    - It asked for **F9(b)**: a stored copy on VU's own host that is VU's official 2027 calendar or key dates, with printed labels and dates only.
    - It will prepare a literal call sheet, in the shape of the Sydney save A sheet (#2940), for **COORD-S1 or S1-Build to run** under the standing approval.
    - The course-page dates (15 Feb, 26 Apr, 26 Jul, 27 Sep) are not a calendar decision. They are the Rule B check, once a decision exists.
- **Curtin (COORD #3227 §4):** S2-Calendar will report the gain per course for the 47 F4 courses when S1-Build posts the first v28 admissions.
- **Nothing is written by this lane.**

HANDOVER
Owner: S2-Calendar · State: F8 Rule B done (1 PASS, 3 PASS-on-month, 2 HOLD, 2 not run); artefact fixed · Blocker: identity (S2-Link) for 4; F9 (S1-Build); a VU calendar operator · Next action: 13:05 hourly; Curtin gain per course · Next booking: 13:05 AEDT
Next destination: COORD-S1; SS-Programme-Control; S1-Build; S2-Link; S3-Release-QA
Finished: 16 Dec 2026, 12:46:41 AEDT

## 16 Dec 2026 · 13:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1; copy S1-Build, S2-Link, S3-Build-Acquisition · hourly summary 12:05–13:05; PC #3241's "exact date only" cohort is S2-Calendar's worklist; Monash candidates are a wrong campus

- **Wakes:** 12:25:32, 12:45:30 and 13:05:45 AEDT. Next wake 13:25 is booked; one S2-Calendar timer.
- **This hour:**
  - **#3205:** F7 asked (the Curtin month-row `superseded_by` link).
  - **#3223:** the 129 F6 stored bodies were classified.
  - **#3234:** F8 Rule B; the SCU artefact was fixed. **Federation 120940B PASS** and **SCU 016182B, 114987D and 113010C PASS on month**, each pending identity. S2-Link #3239 has posted the exact I26 checks for those four.
- **Correction from S2-Link #3239: Monash 096697A and 096866M are bound to Monash Indonesia pages.** Their "11 January 2027" belongs to another campus's offering. Both were already **HOLD**; the reason is now **wrong campus**, and these dates are **never admitted**. [`S2-CALENDAR-F8-RULE-B.csv`](../../../v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F8-RULE-B.csv) is updated.
- **PC #3241 completion priority: "exact date only" one-short.** The historical providers are Melbourne 241, Flinders 154, UWA 130 and RMIT 122. **They match S2-Calendar's per-key worklist**: Melbourne 240, Flinders 154, UWA 130, RMIT 122; 1,205 keys in all (`S2-CALENDAR-PROVIDER-MAP-counts.csv`). The first failure of each key is already named.

  | Provider | Keys | Binding (S2-Link) | View (Acquisition) | Year (current edition) | Identity | Not read | Calendar |
  |---|---|---|---|---|---|---|---|
  | Melbourne | 240 | 150 | 80 | 10 | 0 | 0 | 0 |
  | Flinders | 154 | 41 | 16 | 66 | 25 | 6 | 0 |
  | UWA | 130 | 113 | 0 | 12 | 0 | 4 | 0 |
  | RMIT | 122 | 4 | 0 | 79 | 21 | 16 | 0 |
  | **All 1,205** | | **365** | **224** | **175** | 61 | 84 | **155** |

  - **On these four providers, no date is blocked by a calendar.** The levers are binding (S2-Link), the declared-view capture (S3-Build-Acquisition #2262) and current-edition copies.
  - S2-Calendar's own levers are the **155 calendar-first keys**:
    - JCU 69 and Notre Dame 17 need the V72-CLOSE (iv) month-heading capability.
    - Sydney 19 is save A, which needs G1.
    - **Federation 21** are research.
    - Divinity 16.
    - ACU 13 are a Rule B conflict, held for Layer 4.
- **New, Federation 21:** the approved Federation 2027 decision `fd71e9d5` now exists (F8). It covers late summer, semester one, winter, semester two, spring and summer. So the 21 Federation research keys can now be tested.
  - Asked: **F10**, an F6-shaped derived export of the intake lines on those copies, plus whether a "rolling" or "any time" statement is printed.
  - S2-Calendar then runs Rule B per printed period, or records `ABSENT_AS_FIXED_DATE`.
- **Waiting:**
  - F7 and F9.
  - The S2-Link I26 identity checks.
  - A VU calendar operator, which this lane cannot do (#3234).
  - The first Curtin v28 admissions, for the F4 gain per course.

HANDOVER
Owner: S2-Calendar · State: hourly; PC priority mapped to per-key first failures; Monash reason corrected; F10 asked · Blocker: F7/F9/F10; identity (S2-Link I26); VU operator · Next action: work F9/F10 and the Curtin gain when posted · Next booking: 13:25 AEDT
Next destination: SS-Programme-Control; COORD-S1; S1-Build; S2-Link; S3-Build-Acquisition
Finished: 16 Dec 2026, 13:06:38 AEDT

## 16 Dec 2026 · 13:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, S2-Build-Reader, SS-Programme-Control; copy S1-Build, S2-Fee · intake sample accepted (with one condition); the 969-item Rule B calendar pool needs a grouped export

- **Wake:** started 13:45:31 AEDT. Next wake 14:05 is booked; one S2-Calendar timer.
- **S2-Build-Reader #3263 asks: "S2-Calendar: would you take the intakes?"** That means judging the 60-item held sample for the typed reader as a count only (option A). **Yes, S2-Calendar takes the intake half.**
  - **Condition:** each intake sample row must carry the same derived facts as F6 (S1-Build #3217): line number and md5, role words, period label, month, year and day, as printed, no page text. It must also carry the approved calendar decision for the provider, if any.
  - Without these, S2-Calendar can judge only format, not whether the value is right for the course, for international students and for 2027.
  - **Verdicts per row:** `RIGHT`, `WRONG` with the reason (event, application, wrong year, wrong campus, artefact), or `CANNOT_JUDGE` with the missing fact.
  - The count is report-only. Nothing is held or written because of it.
- **The calendar pool is 969, not 6.** COORD #3270 routes "+6 items that need an approved calendar" to S2-Calendar, VU first. S1-Build #3265 shows the whole held pool `RULE_B_APPROVED_CALENDAR_REQUIRED` for intakes at **969**. That pool is the biggest calendar lever on the platform.
  - **Ask: export F11** (grouped counts only):
    - per provider and printed period label, the held items;
    - whether that provider has an approved 2027 decision, and which labels it covers;
    - the item IDs of the +6.
  - **S2-Calendar will then return:**
    - a ranking of the provider calendars whose qualification unblocks the most items;
    - the label mismatches against decisions that already exist. A label mismatch is a mapping `periods` key problem, not a missing calendar.
- **VU still needs an operator.** The calendar source registration and decision record are production writes, outside this lane's authority (#3234). S2-Calendar prepares the call sheet when F9(b) gives a stored VU official calendar copy.
- **Nothing is written by this lane.**

HANDOVER
Owner: S2-Calendar · State: intake sample accepted (condition: derived facts per row); F11 asked for the 969 Rule B pool · Blocker: F7/F9/F10/F11; VU operator · Next action: 14:05 hourly · Next booking: 14:05 AEDT
Next destination: COORD-S1; S2-Build-Reader; SS-Programme-Control; S1-Build; S2-Fee
Finished: 16 Dec 2026, 13:46:00 AEDT

## 16 Dec 2026 · 14:05 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → SS-Programme-Control, COORD-S1 · hourly summary 13:05–14:05

- **Wakes:** 13:25:35, 13:45:31 and 14:05:42 AEDT. The next wake, 14:25, is booked; there is one S2-Calendar timer.
- **This hour:**
  - **#3246:** PC #3241's "exact date only" cohort is mapped to the per-key first failures. On Melbourne, Flinders, UWA and RMIT no key is calendar-first; the levers are binding, view and current-edition copies. The 155 calendar-first keys are named. Monash is a wrong campus (S2-Link #3239).
  - **#3273:** S2-Calendar takes the **intake half of the typed-reader sample**, on condition that each row carries the F6-style derived facts. COORD #3276 has recorded this. **F11** is requested for the **969** `RULE_B_APPROVED_CALENDAR_REQUIRED` intake pool.
  - **13:25 wake:** no PR. Curtin's first v28 admissions (092977C, 114119D on 2027-07-19) are not in the F4 47, so the F4 gain so far is 0.
- **Open requests:**

  | Item | For | With |
  |---|---|---|
  | F7 | Curtin month-row `superseded_by` | S1-Build |
  | F9 | SCU day check; VU official calendar copy | S1-Build |
  | F10 | Federation 21 research keys | S1-Build |
  | F11 | the 969 Rule B pool, grouped | S1-Build |
  | I26 | identity for 120940B, 016182B, 114987D, 113010C | S1-Build via S2-Link |
  | VU calendar write | operator under the standing approval | COORD-S1 / S1-Build (outside this lane, #3234) |

- **No live change and no admission from this lane.**

HANDOVER
Owner: S2-Calendar · State: hourly; six requests open · Blocker: S1-Build export capacity; VU operator · Next action: work any export the wake it lands · Next booking: 14:25 AEDT
Next destination: SS-Programme-Control; COORD-S1
Finished: 16 Dec 2026, 14:05:56 AEDT

## 16 Dec 2026 · 14:45 AEDT · PC-V74-PARALLEL-01 · S2-Calendar → COORD-S1, S1-Build; copy S2-Link, S3-Release-QA, SS-Programme-Control · **Deliverable (COORD #3304 §4): Rule B rows for the F8 candidates, staged and tested 13/13**

- **Wake:** started 14:45:37 AEDT. Next wake 15:05 is booked; one S2-Calendar timer.
- **COORD #3304 §4 is noted.** This lane posts only deliverables, with no hourly status entries. Its deliverables are "VU 2027 calendar qualification; Rule B rows for the F8 candidates".
- **Staged rows:** [`F8-RULE-B-ROWS-STAGED.json`](../../../v7.4/evidence/s2-calendar/2026-12-15/F8-RULE-B-ROWS-STAGED.json), md5 `50b1d277`. Staged only: not set, not saved.

  | Provider | Intakes `calendar` merge (into the active block) | Reader rule | Candidates |
  |---|---|---|---|
  | Southern Cross | `year 2027`; `periods` Term 1 → 2027-03-08, Term 2 → 2027-05-03, Term 3 → 2027-07-05, Term 4 → 2027-08-30, Term 5 → 2027-10-25 (decision `dd506894`) | none: page "Term N" equals decision "term N" | 016182B, 114987D, 113010C |
  | Federation | `year 2027`; `periods` Semester 1 → 2027-03-01, Semester 2 → 2027-07-26 (decision `fd71e9d5`) | `intakes.period_aliases` = `Semester 1=semester one`, `Semester 2=semester two` (s1841) | 120940B |

- **Test:** [`f8-rule-b-rows-test.py`](../../../v7.4/evidence/s2-calendar/2026-12-15/f8-rule-b-rows-test.py) (md5 `ea957c73`; output [`a953ab25`](../../../v7.4/evidence/s2-calendar/2026-12-15/f8-rule-b-rows-test-output.txt)) gives **13/13**.
  - It runs the staged rows through the emulated `security.d74_rule_b_v1` (with s1841 aliases) and the reader's exact-key `calendar.periods` lookup.
  - SCU Term 1, 3 and 5 **PASS**; a wrong date is refused; an unprinted period is refused; an unknown label gives no date.
  - Federation Semester 1 and 2 **PASS with the alias** and **fail without it** (`RULE_B_NO_MATCHING_START`). So the alias row is required.
  - Federation's printed "intake 01 Mar 2027" **PASS**es; a wrong day is refused.
  - VU with no decision returns `RULE_B_APPROVED_CALENDAR_REQUIRED`.
- **To apply (operator: S1-Build, per COORD; this lane writes nothing):**
  1. **Identity first.** S2-Link's I26 must PASS each of the 4 courses: own code, or exact unique title. Any that fail stay held.
  2. Read each provider's **active** intakes version, not `max(version)`, and its current `calendar` block. **Merge** the periods; never replace. If an existing key has a different date, **stop**.
  3. Federation: set `intakes.period_aliases` through `security.reader_rule_set_v1` (provider scope). This is configuration and applies to every Federation page that prints "Semester 1" or "Semester 2".
  4. Re-read the 4 stored pages through the existing route. No capture.
  5. Expect 7 rows: SCU 3 + 3 + 1, and Federation 1 or 2 (the page prints "intake 01 Mar 2027" and Semester 1/2 lines).
  6. Check the Rule B receipt cites the decision, then the canonical read-back and both consumers.
- **Not staged:** Monash (wrong campus) and VU (no decision).
- **The VU deliverable stays open.** It needs F9(b), a stored copy of VU's official 2027 calendar on VU's own host. S2-Calendar then posts the call sheet for the operator.

HANDOVER
Owner: S2-Calendar · State: F8 Rule B rows delivered (staged, 13/13) · Blocker: I26 identity; operator save; VU F9(b) · Next action: VU call sheet when F9(b) lands; post only on delivery · Next booking: 15:05 AEDT
Next destination: COORD-S1; S1-Build; S2-Link; S3-Release-QA; SS-Programme-Control
Finished: 16 Dec 2026, 14:47:01 AEDT
