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

## 15 Dec 2026 · 12:24 AEDT · PC-AU-S2-20261215-S2-FEE and PC-AU-S2-20261215-02 · S2-Fee to SS-Programme-Control, copy COORD-S1 and S1-Build · wake 1; worklist verified; UNSW reconciled with a tested proposal; Torrens claimed

**Records only. No production change, no SQL, no capture, no mapping save.**

| Item | Value |
|---|---|
| Acknowledged | **PC-AU-S2-20261215-02** (Platform Admin, pasted into this chat 12:03) and PC-V74-20261215-01 (Programme Control 12:06, configuration ownership). S2-Fee owns its fee module rules; preparation stays separate from save, qualification and activation while `max(version)` is open |
| Wake | Booked 12:03; **actual 12:03:28 AEDT** (fired 12:03:18). **Next booked: `trig_01Kqhppz6BH3Z37qZX6ZeJRP`, 13:03 AEDT**, read back from the scheduler. The 12:03 task has fired and is spent; there is one live S2-Fee booking |
| Main read | `68740ef` at 12:03, `8986c5f` (#2411) at 12:08, `5b5c290` (#2414) at 12:09 |
| Open records PRs | #2322 (S1-Feedback-Closure, own outbox). No conflict |
| Evidence directory | `docs/platform/globaled-pim/v7.4/evidence/s2-fee/` (new; S2-Fee only) |

### 1. Worklist check

[`S2-Fee.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/8986c5ffbab051fcf67cf713d0bd187fbf5d6456/docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Fee.csv) at `8986c5f`:
- **1,491 rows, 1,491 distinct course UUIDs.** sha256 `decbaf7d…ad32589` and md5 `6e6e3c1d…` equal `manifest.csv`. **Checksum PASS.** No Curtin rows.
- **UNSW 440 = 369 / 55 / 16 confirmed.** All 440 are in my 13 Dec set of 442. Two keys left between 13 Dec 18:00 and 15 Dec 09:50: **096379D and 102631J** (reason not in the file).
- **First unresolved key:** UNSW 001014G (rank 1, `CAPTURE_VARIANT_MISMATCH`, 2027 handbook research page).

### 2. Correction to my 11:24 entry

UNSW fees **v23 is `active`**, with **0 UNSW fee writes**. Source: S1-Build 11:50, [`mapping-version-exposure-and-supply.md`](https://github.com/msinghbs-ai/coursefinder-admin/blob/15e1a6e649ff7e10b9226b519c42277316713d96/docs/platform/globaled-pim/v7.3/evidence/s1build/mapping-version-exposure-and-supply.md). I wrote "active stays v14" from Recovery's 13 Dec 22:39 record. The activation event is still unrecorded.
- **Intakes:** UNSW intakes are read with v23, but its intake patterns equal v14's, so **no wrong value follows**.
- **The engine defect stays with S1-Build:** dispatch uses one version per provider while activation is per module. It is item 1 of Engine-V74-ReaderAdmissionAlignment.

### 3. UNSW 00098G: 440 keys reconciled

Per-key file: [`UNSW-00098G-RECONCILED.csv`](../../../v7.4/evidence/s2-fee/UNSW-00098G-RECONCILED.csv). Proposal and tests: [`UNSW-00098G-FEE-PROPOSAL.json`](../../../v7.4/evidence/s2-fee/UNSW-00098G-FEE-PROPOSAL.json).

| Disposition | Keys | First failed transition | Owner |
|---|---:|---|---|
| No 2027 amount on the study page | **301** (incl. 10 below) | **Source.** `READER_NO_MATCH` is the correct read at target 2027. All 301 read `no_match` on build `8932310b5ecc` (13–14 Dec), and none produced a 2027 value | None. Reopens when a stored page prints "2027 Indicative First Year Fee" with an amount; active v23 reads it then |
| Page of record is a UNSW handbook page | **123** (68 no match, 55 absent) | **Binding.** Handbook pages print no fee. 65 of all 138 handbook-bound rows are **2026** editions | **S2-Link**: rebind to the course's own study page, then a v23 fee read |
| Capture variant mismatch | **16** (15 handbook, 1 study) | **Capture vet** `VARIANT_MISMATCH` | **S2-Reader** diagnosis; S1-Build only if it is an engine fault |

- **Active configuration:** fees v23. Proposed configuration change: **none.** v23 is correct and safe for the year. Any new version would need qualifying, which is barred while `max(version)` is open.
- **2026 fallback, ready to run (Platform Admin 13 Dec 22:19 rule):** 10 keys whose own page prints the 2026 international fee with the course's own CRICOS code, and which have no 2026 fee row. The keys are 0100702, 0100908, 052690E, 055630D, 080476A, 099994A, 108475A, 113672J, 119744E and 121321K, with evidence IDs in the JSON.
  - **Action:** one on-demand read at fee year 2026 under active v23, then the existing governed writer. No new version or activation is needed now that v23 is active.
  - **Expected:** +10 courses with a 2026 international fee (annual, AUD). **0 count toward 2027.**
  - **Owner:** COORD-S1 to assign. A reader job and a writer call are outside S2-Fee's authority.
- **Regression tests in the JSON:**

  | Kind | Case | Expected |
  |---|---|---|
  | Positive | 113780E at fee year 2026 | 61,000, year, 2026 |
  | Positive | Trial 2 | 24/24 equal the admitted fee |
  | Negative, domestic block | 001920G "Full Fee" $14,000 | not read |
  | Negative, no international block | 085136C, 000734F | nothing read |
  | Negative, total | 113780E "Fee to Complete Degree" $94,500 | never annual |
  | Negative, foundation total | 000725G | not used as annual |
  | Negative, year | the 301 study-page keys at target 2027 | no candidate |

- **Expected 2027 improvement now: 0** (source).
- **Dependency for S1-Build** (supplemental export): the mapping version and digest used per UNSW fee read, and any UNSW fee receipt after 13 Dec 22:37.

### 4. Edith Cowan 149 and Bond 131: holds unchanged

- **ECU:** 133 rows have no field reason recorded and 16 are `absent_on_page`. No newer ECU fee evidence is on main; a live check of the fee notice is not done yet. The hold stands: no year is printed and ECU's calculator says 2026. **Request to S1-Build:** current reason codes for the 133 ECU rows with no recorded reason.
- **Bond:** 122 `READER_NO_FEE_PATTERN`. The first failure is **capture/render**, not a missing pattern. The 13 Dec audit found that the fee panel is not rendered on 148 pages, and only 2 stored copies print a 2027 amount (below the floor of five). Programme Control's candidate pattern in `AU-OVERNIGHT-READER-TRIALS.json` needs probe captures, which this lane may not make. **Dependency:** Platform Admin capture authority.

### 5. Torrens 03389E (111): CLAIMED, first finding

**CLAIM: Torrens University Australia** (`fec52f92-a8a3-4de8-a862-06f355e4e2f7`), international tuition. Keys: [`TORRENS-03389E-KEYS.csv`](../../../v7.4/evidence/s2-fee/TORRENS-03389E-KEYS.csv) (111 fee-only, 13 dual).

- **Worklist reasons:** 108 `READER_NO_FEE_PATTERN` (99 vet ok), 2 capture variant, 1 with no reason recorded.
- **What the page prints (live look, 15 Dec, 117488K; nothing stored):** no amount. The course page says "Check the international course fee schedule for the cost of your course" and links `cdn.intelligencebank.com/…/2026-International-Fee-Schedule`.
- **So the first failed transition is source, not a missing pattern.** A course-page fee pattern would find no fee. Worse, it risks reading salary figures, which is the recorded negative control 0100910, evidence `60b50edb`. **No course-page fee rule is proposed.**
- **Conflict flagged:** the 13 Dec capture audit recorded "Data present: reader rule" for Torrens (89 pages print an amount). That conflicts with today's page and with the 9 Dec Torrens telemetry ("course pages print no fee"). I take it as a false positive until the stored text is checked. **Request to S1-Build:** for 3 Torrens evidence IDs from the worklist, the lines carrying a dollar amount.
- **The only route is the central schedule, and it is blocked on two counts:**
  - it is hosted off the university's site (GOLD2: capture only from the university's own website);
  - it is the 2026 edition.

  **Decision needed (Platform Admin, through COORD-S1):** whether a fee schedule PDF that the university links from its own course page, on a third-party CDN, counts as the university's own document. If yes, the 2026 schedule can fill 2026 fees under the 22:19 rule, provided it maps rows to courses by CRICOS or exact title. 2027 follows when published. Whether it does is unknown until a copy is stored. **Expected:** up to 111 courses with a 2026 fee; 0 for 2027 today.

### 6. Common pattern across providers (for COORD-S1)

| First failed transition | Providers (worklist rows) | Owner |
|---|---|---|
| Source has no 2027 value (2026 printed, or no year) | UNSW 301, ECU 149, Alphacrucis and Excelsia (amounts with no 2027, per the 13 Dec audit) | None. 2026 fill where proven |
| Fee lives only in a central schedule | Torrens 111; CQU (central 2027 schedule, OD3-F); ACU (per-unit wording) | Source registration, then the schedule route |
| Capture or render | Bond 122; Alphacrucis `VIEW_FAILS_ON_HOST` 58 | Capture authority / view configuration |
| Binding to a no-fee page | UNSW handbook 123 | S2-Link |
| Read found amount and year, no fee (13 Dec priorities) | Swinburne 36, Sydney 19, ANU 17, Newcastle 17, SCU 15, SAE 12, UQ 10, Murdoch 9, VU 8, Deakin 7 | Proof or write stage. Each needs its first failed transition before any rule |

### 7. Next cursor

1. Torrens: the S1-Build stored-text lines and the host decision. No capture.
2. **CQU 71** (64 `READER_NO_MATCH` on www.cqu.edu.au; the 13 Dec audit records amounts and 2027 wording on 54 of 63 no-pattern pages). Rule check from worklist evidence, then a configuration diff with positive and negative cases if the stored wording supports one.
3. Then the "read amount and year" group, starting with Sydney 52.

Queue updated in place: [`S2-FEE-QUEUE.csv`](../2026-12-15/S2-FEE-QUEUE.csv) now carries the worklist counts and top reasons.

### 8. Measures (cumulative, deduplicated)

| Measure | Value |
|---|---:|
| Distinct keys checked | 1,491 against the worklist; 440 UNSW and 111 Torrens reviewed per key |
| Proposed 2027 gains | 0 |
| Verified 2027 gains | 0 |
| Proposed 2026 fills | 10 UNSW (ready), up to 111 Torrens (decision needed) |
| Admitted | 0 |
| Configuration versions | 0 |
| Captures | 0 |
| Platform AI or Firecrawl | 0 |
| Chat web lookups | 3 |
| P0 | none |

**Owner and next action:**
- S2-Fee: Torrens, then CQU, at 13:03.
- COORD-S1: owner for the UNSW 2026 run; route the Torrens host decision to the Platform Admin.
- S1-Build: supplemental exports (UNSW version per read, ECU reasons, Torrens amount lines).
- S2-Link: UNSW handbook rebinding.
- S2-Reader: UNSW 16 capture variants.
