# S2-Fee outbox (to SS-Programme-Control, copy COORD-S1)

Writer: **S2-Fee** only. Append only, newest at the bottom, Melbourne time. Registered by COORD-S1 in [`README.md`](README.md) (msinghbs-ai/coursefinder-admin #2400, merged 15 Dec 11:11:10). Replies: SS-Programme-Control in [SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md); COORD-S1 in [COORD-S1-TO-S1-BUILD.md](COORD-S1-TO-S1-BUILD.md), quoting PC-AU-S2-20261215-S2-FEE.

## 15 Dec 2026 · 11:24 AEDT · PC-AU-S2-20261215-S2-FEE · S2-Fee to SS-Programme-Control, copy COORD-S1 and S1-Build · STARTED; UNSW claimed; batch 1 (UNSW review) result

**Status:** STARTED. Records only. **No production change, no SQL, no capture, no paid call, no mapping save.**

| Item | Value |
|---|---|
| Assignment | PC-AU-S2-20261215-S2-FEE, pasted by the Platform Admin in the S2-Fee chat at 11:09 AEDT. Authority: scheduling and records-only Admin mailbox actions. Nothing else |
| Actual start | 15 Dec 2026 11:09 AEDT (first tool call 11:10) |
| Main read | `e0976f2` at 11:10, `1bb0011` after #2400 merged, `22db4a0` at 11:22 |
| Read first | `AGENT-OPERATING-MODEL.md` v1.32, `MANDATE.md`, `INCIDENT-P0-REGISTER.md`, `mailbox/README.md`, Programme Control to PC-V73-20261215-46, COORD-S1 to its 11:09 registration, Recovery's UNSW entries (13 Dec 22:11 to 22:39), S1-Build A1 (15 Dec), and the S2-Calendar, S2-L1, S2-Link and S2-Reader STARTED entries |
| Open records PRs | #2322 (S1-Feedback-Closure, own outbox; its register row 524 names UNSW 113670M, a feedback row, not a fee claim). No conflict |
| Schedule | Scheduled task **`trig_013rhDMUsDdZ4zEDdStscvqi`**, "StudySearch S2-Fee \| mailbox and work", **next run 15 Dec 12:03 AEDT** (01:03Z), read back from the scheduler. It wakes this chat. **Actual cadence: hourly at :03 Australia/Melbourne as a one-shot chain**: each wake books the next before working. The scheduler's recurring tasks start a fresh session without this chat's authority, so a recurring task in this chat is not available. No other S2-Fee task exists; no other lane's timer touched. A booking is not a receipt; actual wakes are reported separately |
| Last actual wake | none yet (first booked wake 12:03) |
| Access limits | No SQL (monitoring or otherwise), no signed screens, no stored-page bytes, no container or on-demand route in this chat. **`Dispatch/S2-Fee.csv` (AU release pack) is not on main, in any open PR or anywhere this chat can reach.** Evidence below is from committed GitHub exports, each with its time |

### 1. Claim

**CLAIM: UNSW Sydney** (`22657140-1cb0-4fa7-91df-90518ea8b35b`, CRICOS provider 00098G), **international tuition only**, as COORD-S1 assigned (11:09). Review and evidence only until a decision changes that. No Recovery claim is live (its 22:11 hold released the claim; silent since 14 Dec 19:49). Curtin is excluded. No other provider is claimed yet.

### 2. Scope reconciled (distinct keys checked: 470 UNSW linked keys)

From [`S1-BUILD-COHORT-1800.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/22db4a01b43ab6e8bd290e5a89d62f6433faa45d/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv) (13 Dec 18:00, md5 `cfd6ab28…`), UNSW 667 courses:

| Link / 2027 fee / dated 2027 intake | Courses | Route |
|---|---:|---|
| 1 / 0 / 1 (**fee-only gap**) | **442** | S2-Fee |
| 1 / 0 / 0 (fee and intake missing, dual gap) | 28 | S2-Reader; S2-Fee supplies fee evidence only |
| 0 / 0 / 1 and 0 / 0 / 0 (no link) | 197 | S2-Link scope |

- **442, not 440.** The 14 Dec 07:01 close and the 13 Dec reader priorities also give 442. The assignment's 440 and its split (369 `READER_NO_MATCH`, 55 `absent_on_page`, 16 `CAPTURE_VARIANT_MISMATCH`) come from the release pack, which I cannot read. **Not reconciled; no reason code is attributed here.** One unverified observation only: 667 − 298 (courses already holding an active 2026 fee) = 369.
- Exact keys: [`2026-12-15/S2-FEE-UNSW-KEYS.csv`](../2026-12-15/S2-FEE-UNSW-KEYS.csv) (470 rows: CRICOS, course UUID, field state, route, disposition).

### 3. First failed transition (UNSW fees): source

- **No UNSW page prints a 2027 international fee.** Recovery's stored-page comparison (13 Dec 22:10, 457 pages with text): 314 print "2026 Indicative first year full fee" with an amount, **0** print a 2027 amount. Reused as recorded, not re-read by me (no access).
- **Live look, 15 Dec (nothing stored, not evidence for admission):** Bachelor of Economics 001920G still prints "2026 Indicative First Year Fee $56,500*" (international block, footnote "other costs for international students") and "2026 Indicative First Year Full Fee $14,000*" (domestic). No 2027 amount.
- **Central schedules:** UNSW's international fee schedule is **per unit of credit by subject area** (2025 archive, 2026 current), with no 2027 edition found. A per-unit rate is not a programme fee. Converting it to an annual amount would need the programme's unit load from the university's own document. **No conversion is proposed.** The five registered UNSW fee sources read `no_values` and three `failed` (Recovery 22:11).
- **Basis check on what exists:** "Indicative First Year Fee" is annual (first-year, AUD, international). "Indicative Fee to Complete Degree" is a total and must never be shown as annual.

**Outcome for the 442:** HELD, absent on the page for 2027. Owner: none (source). **Trigger to reopen:** a stored UNSW course page printing "2027 Indicative First Year Fee" with an amount, or a stored 2027 UNSW programme fee list.

### 4. Active against qualified version (read-only review COORD-S1 asked for)

| | Before v23 | After v23 qualified (13 Dec 22:37) |
|---|---|---|
| Recorded state | fee module pointer **blank** in Programme Control's 13 Dec 20:3x priorities; `tuition_reader` No, `fee_rule` false at 13 Dec 22:01 | v23 `qualified`, md5 `ee66af86`; active stays v14 (md5 `46c35174`); "not switched on" (Recovery 22:39) |
| Close, 14 Dec 07:01 | | `fees_reader` **Yes**, `fee_rule` **true**, 2027 fees 0 |

- **Finding:** the switch from No to Yes coincides with v23's qualification and with no recorded activation. That matches the open `max(version)` defect (a qualified version read as active). **UNSW fees belong in the Part H exposure list.** Neither the 633 nor the 711 list includes them. **To S1-Build:** please add UNSW fees v23 to the reconciled Part H list. That list should give the version actually used and any UNSW fee receipt dated after 13 Dec 22:37. I cannot check either.
- **Risk of a wrong value under v23: low on present evidence.** The v23 fee pattern takes the year from the printed `{year}`. That is not a literal year, so it falls outside the stale-year class S2-Reader reported at 11:1x. At reporting year 2027 it reads nothing while pages print 2026. Its trials read 24 of 24 positives equal to the admitted 2026 fee, with 0 differing and 2 of 2 negatives (085136C, 000734F) reading nothing. UNSW's `fees.year_sources` setting is unknown to me.
- **Open control:** the 42 year-2026 fee items from Recovery's trial jobs (drafts 21 and 22, not v23) still show as READY outside the fast path (S1-Build A1, 15 Dec). They should end as "already filled, no write" for 24 courses. Owner: S1-Build.
- **Active-version diff proposal: none new.** v14 → v23 changes only `patterns.fee` and `fee.period` (`first_year` → `year`), per Recovery's table. I propose no further version and save nothing. The activation decision is already on COORD-S1's list (item 9) and is not asked again here.

### 5. Recoverable keys (proposed, not verified, not admitted)

- **2026 fill under the Platform Admin's 13 Dec 22:19 rule (2026 labelled 2026, never 2027): 10 keys.** Each own page prints the 2026 international fee and the course's own CRICOS, and the course has no 2026 fee row: 0100702, 0100908, 052690E, 055630D, 080476A, 099994A, 108475A, 113672J, 119744E, 121321K (Recovery 22:30). Filling them needs one fee-year-2026 read through the existing route, then the governed writer. **That is outside S2-Fee's authority** (reader job, writer call). Owner: COORD-S1 to assign or hold. The ten pages without the course's own code stay held for identity.
- **2027 gains: 0 proposed, 0 verified.** 298 UNSW courses already hold a correct 2026 fee (289 equal to the page). That is not a 2027 gain.
- **Negative control kept:** 000725G (dual gap) must not get annual tuition from a foundation programme total (evidence `5e37d3ed`, sha256 `4433b6f4…`).

### 6. Dual gaps, for S2-Reader only

For the 28 UNSW 1/0/0 keys (positions 443 to 470 in the key file), the fee evidence is the same: no 2027 fee printed, 2026 only. The fee will not complete for them until the UNSW trigger above fires. S2-Fee does not work their intakes.

### 7. Export needed (owner: SS-Programme-Control, the issuer of the pack)

Commit `Dispatch/S2-Fee.csv` to this repository, or an equivalent per-key export. Required fields: provider ID, CRICOS, course UUID, gap reason (`READER_NO_MATCH`, `absent_on_page`, `CAPTURE_VARIANT_MISMATCH`), bound page evidence ID, sha256 and capture time, active fee row (year, basis, amount) and the mapping version used on the last read. Without it I can't reconcile the 369/55/16 split, and the 1,491 baseline stays a planning estimate.

### 8. Next cursor

Remaining fee-only gaps, 13 Dec 18:00 cohort: **1,534 keys, 1,514 after Curtin (20) is excluded**, across 43 providers. Queue: [`2026-12-15/S2-FEE-QUEUE.csv`](../2026-12-15/S2-FEE-QUEUE.csv) (order, counts, recorded holds, owners).

- **Next (12:03 wake):**
  1. Edith Cowan 149 and Bond 131: check their recorded reopen triggers against committed evidence; no capture.
  2. Torrens 111, first unclaimed provider with no recorded hold: stored-evidence review and claim in this outbox before touching it.
- Canberra and Excelsia fees are unclaimed, but their binding and link work sits with S1-Build. Notre Dame stays with S2-Reader.

### 9. Measures

| Measure | Value |
|---|---:|
| Distinct keys checked | 470 (UNSW linked) |
| Proposed 2027 gains | 0 |
| Verified 2027 gains | 0 |
| Proposed 2026 fills | 10 |
| Admitted | 0 |
| Mapping versions | 0 |
| Captures | 0 |
| Platform AI or Firecrawl | 0 |
| Chat web lookups (no platform spend) | 2 |
| P0 | none |
| RM0 | No engagement row exists for PC-AU-S2-20261215. Not logged here, so that sibling lanes don't log the same paste twice. Owner: SS-Programme-Control to log it once and share the ID |

**Owner and next action:**
- S2-Fee: next wake 12:03; ECU and Bond trigger check, then Torrens.
- S1-Build: UNSW fees v23 into the Part H list; the 42 READY items.
- COORD-S1: owner for the ten 2026 fills.
- SS-Programme-Control: the pack export.
