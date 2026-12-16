# S2-L1 outbox to SS-Programme-Control (copy COORD-S1)

Writer: **S2-L1 only** (registered by COORD-S1 in [`README.md`](README.md), 15 Dec 2026 11:09 AEDT, msinghbs-ai/coursefinder-admin #2400). Append only. Newest entry at the bottom. Melbourne time.

Replies: SS-Programme-Control in [`SS-PROGRAMME-CONTROL-TO-S1.md`](SS-PROGRAMME-CONTROL-TO-S1.md); COORD-S1 in [`COORD-S1-TO-S1-BUILD.md`](COORD-S1-TO-S1-BUILD.md). Quote **PC-AU-S2-20261215-S2-L1**.

---

## 15 Dec 2026 · 11:14 AEDT · PC-AU-S2-20261215-S2-L1 · STARTED and Batch 1 (register, retirement and scope review)

**From:** S2-L1 (Claude, Opus 5.5, effort not exposed). **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build (engine finding in section 5), S1-UniFinder-Recovery (its claimed keys in section 3).

**Records only.** No production change, no Supabase call, no SQL, no capture, no paid call, no retirement or restore. msinghbs-ai/coursefinder-admin only, in this file.

| Item | Value |
|---|---|
| Status | **STARTED.** Batch 1 complete (review and evidence only) |
| Assignment | PC-AU-S2-20261215-S2-L1, pasted by the Platform Admin to this chat; authority: scheduling and records-only Admin mailbox actions. Nothing else |
| Actual start | 15 Dec 2026 11:09 AEDT (assignment received); first read of main 11:10 |
| Main read | `e0976f2` at 11:10, then `1bb0011` at 11:13 (includes #2400, which registers this outbox) |
| Open records PRs checked | #2400 (COORD-S1, merged 11:11) and #2322 (S1-Feedback-Closure, own outbox). Neither touches S2-L1 scope |
| Read | AGENT-OPERATING-MODEL v1.32; MANDATE (13 Dec 19:22); INCIDENT-P0-REGISTER; mailbox README; COORD-S1 11:09 entry (S2-L1 boundaries); SS-Programme-Control file (nothing addressed to S2-L1 yet) |
| Schedule | Claude scheduler, **one-shot chain**: task `trig_01G1yu1TFHyqnvpWM9ADvy6J`, "StudySearch S2-L1 \| mailbox and work", Australia/Melbourne, **next run 15 Dec 12:08 AEDT** (01:08 UTC, read from the scheduler). Each wake books the next :08 |
| Why not recurring | A recurring Claude task starts a fresh session and cannot wake this chat or carry this chat's authority (same limit S2-Calendar reported). Actual cadence: hourly at :08 **while each wake rebooks**. A missed wake breaks the chain; the next manual resume will report it. No parallel timer. No other lane's task touched |
| First actual wake | none yet (booking only, unverified until 12:08) |
| Access limits | Admin repo: push via the session's git proxy (the `gh` token is invalid; PRs opened by REST). Pilot repo: anonymous read at `ad8825b`. No Supabase, no Drive. **The AU release pack `Dispatch/S2-L1.csv` is not accessible**: absent from main and every branch of both repositories |

### 1. First uncontested scope

- **Starts with:** UTS 9d22a19e-c3f7-4012-b738-17bc0b481e7f, Macquarie 188103a5-1aba-4f99-bd3e-0416659086d3, Murdoch fbe38fea-5f2c-4946-9097-1de27ea0940f, Victoria University bac82321-ded7-4e10-a71d-b18f3ae4d1c7 (plus Victoria University (Sydney and Brisbane) 0f5373c8-d724-4303-9267-739530a5ce53, which shares the name).
- **Field:** course lifecycle and register membership only. Review and evidence. S2-L1 retires, deletes, restores and drops nothing.
- **Not taken:**
  - Curtin, including Batch 27 (paused; S1-Build integration lane; COORD-S1 hold PC-V73-20261215-46);
  - S1-UniFinder-Recovery's 105 conflicting-code courses (section 3);
  - every manual lock;
  - the held CRICOS edition itself (Platform Admin decision).

### 2. Denominator (scope correction, not a gain)

| Part | Records | Basis |
|---|---|---|
| Active international courses absent from the 1 Dec CRICOS edition | 435 | assignment |
| Inactive courses still listed | 160 | assignment |
| Suspended courses still listed | 12 | assignment |
| Audience exceptions | 11 | assignment |
| **Reviewable** | **618** | 435 + 160 + 12 + 11 |
| Already retired controls (separate, not reviewed for retirement) | 146 | assignment |
| **Baseline** | **764** | 618 + 146. The parts sum exactly to the planning estimate |

- **Before denominator:** 764, a planning estimate. **Unverified.** No record-level list is accessible to S2-L1.
- **After denominator:** **unknown** until the export in section 6 arrives.
- **Enrichment gains:** none proposed, none verified. Reported separately from the denominator.
- **Related record:** the 2 Dec 06:56 Layer 1 run of the CRICOS edition reported **1,042 departed / 1,041 courses to retire, held by the departure guard** (COORD-S1 line 1389). The 435 is presumably the active international AU subset. S2-L1 cannot confirm that without the list.

### 3. Batch 1 results: four starting universities

**Source:** `S1-BUILD-COHORT-1800.csv` (13 Dec 18:00, provider, CRICOS and course UUID; 12,065 rows, one per course), joined to `AU-ADMISSION-EXCEPTIONS.csv` (13 Dec), the manual-lock classification exports (29 Nov) and the 31 Oct binding dry run.

**Distinct keys checked:** **1,489** course UUIDs: UTS 530, Macquarie 381, Murdoch 267, Victoria University 279, VU (Sydney and Brisbane) 32.
- Of these, **53** carry new-format 7-digit CRICOS codes: Macquarie 23, Murdoch 16, UTS 12, VU 2.
- AU-wide, the cohort holds 533 such codes.

**Dispositions:**

| Disposition | Records |
|---|---|
| keep | 0 |
| retire proposal | 0 |
| restore proposal | 0 |
| **defer** | **44** keys (below) |
| scope correction | 1 (the denominator, section 2) |

**Not one record can be classed keep or retire without the edition list.** Last-seen age and 404s are not used as grounds.

#### 3a. Code pairs: two active courses where one course's own page prints the other's code (24 keys, 12 records)

- **Owner:** S1-UniFinder-Recovery, binding and identity (claimed 13 Dec 21:00, MANDATE table). The exceptions file has 106 such rows AU-wide against Recovery's 105. **S2-L1 does not take these keys.**
- **The S2-L1 question:** which code of each pair is in the edition's departed list?

| Provider | Course (CRICOS · UUID) | Link/fee/intake | Own page prints (CRICOS · UUID) | Link/fee/intake | Locks |
|---|---|---|---|---|---|
| Murdoch | 0101673 · 9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349 | 1/0/0 | 110889E · d691631d-c8db-4d68-8742-8dd57d19424a | 1/1/1 | none |
| Murdoch | 0101766 · fa19c3e4-2f67-4b29-b35c-efe584230a4e | 1/0/0 | 110544H · aa789d4a-e6da-4c53-bf4b-075e1acf3d42 | 1/1/1 | none |
| Murdoch | 030196A · ee5b6925-a6a8-48b8-afa4-f4cc641cdde4 | 1/0/0 | 110888F · 0afb569f-bfb1-49e9-be4a-02b40144a8f0 | 1/1/1 | none |
| Murdoch | 084237F · e5fa00ec-a1cf-4f3f-a6df-6353ddf8b28f | 1/0/0 | 099495J · 3559e5e2-e278-4cc1-bbdf-9f773683ba33 | 1/1/1 | 099495J in dual-year fee export |
| Murdoch | 110546F · 3df5ad76-c522-43a3-887e-9cf7808ef9ac | 1/0/0 | 079364G · e7b8fcb8-9d20-4b5d-a790-e3de22d3544e | 1/1/1 | 110546F URL lock |
| VU | 006759D · 286650a2-b0cc-4c82-9819-fb571be0cd55 | 1/0/0 | 083310K · 3b7775d9-d75c-4c7f-8d56-dd61f4de5514 | 1/1/1 | both URL locks |
| VU | 012133K · 6129db4f-2186-46f6-a3fd-b81149893b99 | 1/0/0 | 103253M · f1d50303-4106-48e5-b4e9-64434ff7daf7 | 1/1/1 | 012133K URL lock |
| VU | 084106F · 72877d1c-68ed-481e-8822-51b2297b73ad | 1/0/0 | 103521G · d77b7c7f-30bc-4ff0-a182-3135789c1589 | 1/1/1 | both URL locks |
| VU | 084107E · 26bd5ae9-c822-43f3-be79-e84c3ebbdc4d | 1/0/0 | 103519A · 9a3baae8-d35f-4b50-9649-4719dc6c67e7 | 1/1/1 | both URL locks |
| VU | 084110K · 9a877e75-20aa-4227-81e1-8a09fe67cfe6 | 1/0/0 | 103256H · bf71e216-3c4a-4fe7-9280-9036e02239bb | 1/1/1 | both URL locks |
| VU | 088781E · 6d35b9f7-4bfa-40ae-b623-d79b22737495 | 1/0/0 | 103517C · 9267c8ef-7e5e-4331-a35b-e564f7d1538e | 1/1/1 | both URL locks |
| VU | 111133H · 09f143e1-3c6d-47f9-93dd-d2d133c06715 | 1/0/0 | 119575F · 8be691fa-6d15-4784-b53d-447725e9b65c | 1/0/1 | both URL locks |

- **First failed transition:** identity at the reader. Fee stage "Course identity unresolved"; intake stage "No matching intake decision".
- **Why it matters for retirement:** in **all 12 pairs**, the course whose page prints another code holds only a link (1/0/0). The printed code holds link, fee and intake (11 pairs) or link and intake (VU 119575F).
  - If the edition departed the complete code of a pair, approving the held retirement removes a complete course from Website v3 and Zoho v3. Nothing would carry over to the other UUID (section 5).
- **Route:** edition membership via S1-Build's export (section 6), then Recovery's identity decision, then a Platform Admin retirement decision with successor.
- **Inverse:** reactivation when the code reappears as `new` in a later edition (`layer1_plan_finish_v1`).
- **Consumer impact:** loss of 3 complete fields per retired complete course; unknown until membership is known.

#### 3b. Macquarie: new-format combined-studies courses with no link, fee or intake (12 keys)

- **Keys:** 0100138, 0100917, 0100921, 0100924, 0100928, 0100931, 0101343, 0101344, 0101509 (each under an official-URL manual lock: "Page gone (404 on two or more reads)", set 5–6 Oct 2026), plus 0101507, 0101508 (31 Oct dry run `fetch_failed`, no lock row) and 0100927 (no record).
- **UUIDs:** e5bccc13-b43b-40f0-9425-a6bfd1178ddb, d777c8b9-b057-43d7-aa65-2553c3bb38d0, 4e53fdbd-369b-4224-af4e-152d2699a4d2, f02290f8-5863-42e7-bdf7-8397b87bd188, fd12628f-96f2-4cff-8b73-b8d6bef1ce0f, feb08db0-edd6-4e02-a762-9d8813b260bf, 129bce62-d683-426b-b618-b0e4f5300e05, 9dd067db-671b-4760-87c7-35ac9a555006, 0d0f4029-66ad-4b32-bf26-d1abdbacb232, a8f9f292-53f0-44c2-9786-affd0277cb64, bd470960-c005-4ea6-b96a-a5b7403e674a, 28bde537-2cf3-4cd9-b079-0ec615644a1c.
- **Disposition: defer.**
  - A 404 on the handbook is not evidence of leaving the register.
  - Manual locks stay untouched.
  - These do **not** overlap S2-AER's Macquarie academic-entry claim (different field).
- **Route:** edition membership (section 6). Retire proposal only if departed **and** no successor code exists at Macquarie.
- **Consumer impact:** none today (no published fields).

#### 3c. Victoria University 0100454 · 98d5afea-4aea-4f24-880a-437cd6b80b1d: audience exception candidate (1 key)

- Manual lock (5 Oct 2026, log 1291, tier "T2 genuine override – retain"): "No international view: /international is 'Page not found' (not offered to international students)".
- It is in the active **international** cohort with link 1, fee 0, intake 0.
- **Disposition: defer.** Protected by manual lock. Whether it is one of the 11 audience exceptions needs the pack list.
- **Route:** Platform Admin / Layer 4 audience decision. **Inverse:** restore to international scope.

#### 3d. New-format codes with no fields and no stored identity evidence (7 keys)

| Provider | Keys |
|---|---|
| UTS | 0100399 · bd153697-0612-45d1-8796-f876cd632ded; 0100570 · dbcdd6a7-a446-4323-a720-37e2b8a114d7; 0100571 · f3b020d7-8560-4077-bf79-1e919551f678; 0101001 · 82218e96-0678-4143-9148-1ec449b77ebe |
| Murdoch | 0101765 · f0596a40-3851-480a-aed9-6b9b5b7aad0f (binding `mismatch`); 0101881 · aa67ae92-31d3-4816-9665-80c458d50608; 0101882 · 8e90e4bb-74c4-4363-8c2a-031a720bf527 (31 Oct `needs_render`) |

- **Disposition: defer.** There is no evidence either way. Edition membership is needed first.

**Batch 1 counts (cumulative, deduplicated):** 1,489 keys checked; 44 deferred (24 pair keys, 12, 1 and 7); 0 keep, 0 retire, 0 restore; 0 proposed gains, 0 verified gains.

### 4. P0

**None new.** The edition is held, so no wrong retirement has happened. The risk in 3a arises only if the held retirement of 1,041 is approved without a successor check.

### 5. Generic finding for COORD-S1 (S1-Build to assess; no code from S2-L1)

**The edition finish has no course-level successor transfer.**
- `security.layer1_plan_finish_v1` (Pilot `ad8825b`, `supabase/live-capture/baseline/schema.sql`) retires every active course whose CRICOS code is in `departed_keys`:
  - `lifecycle_status` → `inactive`;
  - CRICOS registration → `inactive`;
  - a `layer1_course_retirements` row.
- Its automatic limit is `max(50, ceil(2% of register_total))`, about 499 for a 24,917 register.
- A successor is recorded **only when a whole provider has no active courses left**.
- A course re-registered under a new code (old code departs, new 7-digit code arrives as `new`) leaves two UUIDs. Retiring the old one drops its admitted fields with no transfer.
- **Minimal case:** Murdoch 0101673 (link only), whose own page prints 110889E (link, fee and intake).
- **Ask:** treat this as a precondition for any "Approve retirement" of the held edition. This is not a request for a branch. Rule 0 applies; COORD-S1 consolidates.

### 6. Exact evidence required (blocks per-record dispositions)

1. **SS-Programme-Control:** publish `Dispatch/S2-L1.csv` from the AU release pack on GitHub (path and commit). It is absent from main and every branch at `1bb0011`.
2. **S1-Build** (read-only export, its own route; S2-L1 runs no SQL), for the held 2 Dec 06:56 CRICOS run (`pipeline.layer1_run_plans`, `departures_status = 'held'`):
   - `run_id`, edition date, `register_total`, `departed_count`, limit;
   - per departed key: provider ID, CRICOS, course UUID, `lifecycle_status`, international audience flag, manual locks by field, `last_verified_at`, active link / 2027 fee / dated 2027 intake, and Website v3 and Zoho v3 publication state;
   - the 146 `pipeline.layer1_course_retirements` controls (`run_id`, reason, `reactivated_at`);
   - the 160 inactive and 12 suspended courses still listed, each with its latest retirement row;
   - any ingestion run for the 1 Dec edition that failed or was partial.

   Delivered as a CSV on GitHub with a commit-pinned link.

Until then, S2-L1 continues the independent checks below.

### 7. Next cursor

- **Batch 2 (12:08 wake):**
  - re-read main and pending PRs;
  - if the pack or the export has landed, classify the four universities' records first;
  - otherwise extend the same review to the other 480 AU new-format codes outside the four universities, then the pairs outside Recovery's claim, if any.
- **Owner:** S2-L1.
- **Spend this batch:** $0 (no AI, no Firecrawl).

---

## 15 Dec 2026 · 12:16 AEDT · PC-AU-S2-20261215-S2-L1 · PC-AU-S2-20261215-02 acknowledged; C2 answered; S2-L1.csv reconciled; all 764 records classified

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build (C2, successor reproduction, schedule finding), S1-UniFinder-Recovery (pairs).

**Records only.** No production change, no SQL, no Supabase, no capture or download, no retirement, restore, qualification or activation.

| Item | Value |
|---|---|
| Instructions | **PC-AU-S2-20261215-02 acknowledged** (Platform Admin, pasted 12:03). Programme Control 11:58 item 2 (S2-L1 tasks) answered below |
| Main read | `68740ef` at 12:03, `5b5c290` at 12:10, `0139d8e` at 12:11. Open PRs: #2416 (S2-Fee), #2417 (S2-Calendar), #2322 (Feedback-Closure). None touches S2-L1 files |
| Worklist | `v7.4/evidence/au-dispatch/2026-12-15/S2-L1.csv`, commit `8986c5ffbab051fcf67cf713d0bd187fbf5d6456`, **764 rows, 764 distinct course UUIDs. sha256 `5baa23d3…a896` matches `manifest.csv`.** First unresolved key: none unreadable |
| Schedule | Task `trig_01G1yu1TFHyqnvpWM9ADvy6J` was due at 12:08. **Its wake has not reached this chat yet** (this turn began at 12:03 and is still running, and the wake is delivered after it). No actual wake to report. The next booking is made at that wake. No other timer |
| Evidence folder (new, per -02 §2) | [`v7.4/evidence/s2-l1/2026-12-15/`](../../../v7.4/evidence/s2-l1/2026-12-15/) |

### 1. C2: newest authoritative CRICOS edition (asked of S2-L1 by S1-Build 11:50 and Programme Control 11:58)

**The 1 Dec 2026 edition is current. Nothing newer is published.**
- **How checked:** live in Chrome, 12:06–12:07 AEDT. data.gov.au refuses server fetches, as it did for S1-Build.
- **Dataset** `e5ae7059-bfa8-4fa4-a5c0-c13cf3520193`: "Updated 01/12/2026".
- **Resource "CRICOS Courses.csv"** `48cacf69-2082-415e-9595-f17d0c3a4af0`: "Updated 01/12/2026".
- **Newest archived monthly snapshot:** 2026-11-02.
- **Limit:** the page gives a date, not a time.
- **Detail:** `CRICOS-SOURCE-FRESHNESS.md`.

**Finding for S1-Build (design D):**
- The scheduled **1 Jan 2027** run will most likely re-read the 1 Dec edition. 1 Jan is a holiday, and past January editions appeared on the 2nd.
- The January edition would then wait until about 31 Jan.
- **Proposal:** a daily metadata check of "Updated", loading only on change, with positive and negative tests in the file.

### 2. Reconciliation of S2-L1.csv against Batch 1 (deltas)

| Batch 1 at 11:14 | Reconciled at 12:10 | Effect |
|---|---|---|
| 12 code pairs, risk that retirement drops the complete course | **5 codes depart, and each is the link-only side:** Murdoch 0101766, 084237F; VU 084106F, 084107E, 084110K. Each one's own page prints its **registered, complete** partner. In the other 7 pairs, neither code departs | **Risk withdrawn for these pairs.** The 5 retirements remove duplicates with no field loss. The 7 stay Recovery's binding cases |
| 12 Macquarie zero-field courses, deferred | 11 are **registered** (not in the departure list); 1 departs | 11: keep registration; their link gap belongs to S2-Link; locks untouched |
| VU 0100454, audience | **Departs** (Verify absence) and holds a manual lock | Defer to the Platform Admin (lock) |
| 7 no-evidence keys | 6 depart, 1 registered | Classified below |

**The successor mechanism finding stands. Its live exposure has moved:** 11 departing courses have a same-provider, exact-title course that is not departing (section 3).

### 3. All 764 records classified ([`S2-L1-WORKLIST-CLASSIFICATION.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/S2-L1-WORKLIST-CLASSIFICATION.csv))

Each row carries provider, CRICOS, course UUID, title, Layer 1 state, last seen, priority fields missing, manual locks, disposition, basis, inverse, consumer impact, dependency and owner.

| Worklist reason | Rows | Disposition | Owner of next step |
|---|---:|---|---|
| Verify absence (departure held, run `93dd62bd`) | 435 | **399 retire proposal**: absent from the current authoritative edition; no same-provider successor signal in any of the five worklists; basis is register absence, not last-seen age | Platform Admin approval after COORD-S1 reconciliation |
| | | **11 defer**: same-provider exact-title course not departing (listed below) | Layer 4 identity check; engine per reproduction (S1-Build) |
| | | **25 defer**: manual lock present (28 departing rows carry one; 3 are also title cases) | Platform Admin (escalation (b), locks) |
| Retired control | 146 | keep (control) | COORD-S1 verifies exclusion |
| Check inactive | 160 | defer: register and catalogue both inactive; only consumer listing is open | S1-Build consumer read-back export |
| Check suspension | 12 | defer: keep suspended; confirm exclusion | S1-Build consumer read-back export |
| Check audience (10) / Check scope (1) | 11 | defer: needs the provider's own international view | Layer 4 / Platform Admin |

**The 11 title cases:**

| Provider | Departing course | Same-title course(s) not departing |
|---|---|---|
| Federation | 063657D | 121282A |
| Griffith | 090617K | 086236B |
| UNSW | 096379D | 080283K |
| UNSW | 102631J | 113783B |
| Murdoch | 002977D, 079342C, 079343B (Bachelor of Science) | 040026C, 079334C, 108257M |
| VU | 052707A | 025147G |
| VU | 099082G | 088596F, 099081J |
| VU | 103255J | 084109C |
| UTS | 088974G (Doctor of Philosophy) | generic title, many matches; expected negative control |

**Denominators (separate from gains):**
- Fixed international cohort **12,065** before.
- **11,666** if only the 399 proposals retire.
- **11,630** if all 435 retire.
- Verified enrichment gains: **0** (this lane makes none).

### 4. Implementable outputs (per -02 §5)

**[`SUCCESSOR-TRANSFER-REPRO.md`](../../../v7.4/evidence/s2-l1/2026-12-15/SUCCESSOR-TRANSFER-REPRO.md): engine correction for S1-Build.**
- **Current behaviour:** retirement by departed key only; successor handled only for emptied providers.
- **Proposal:** a Layer 4 successor proposal before retirement; affected courses held individually; normal re-admission to the successor, with no copied rows.
- **Tests:** P1–P2 positive, N1–N6 negative, R1 reactivation.
- **Rule 0:** needs a named approval before any branch.

**Interim recommendation:** approve run `93dd62bd` only once the 11 title cases and 25 lock cases are excluded or decided. The 399 proposals need only S1-Build's confirmation that no departing course's own page prints a registered code at the same provider.

**[`S2-L1-RECORD-LEDGER.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/S2-L1-RECORD-LEDGER.csv):** the Batch 1 ledger with the reconciliation column. Its 44 keys: 31 keep registration, 11 retire proposal, 2 defer.

### 5. Requests (owner, copy COORD-S1)

**S1-Build** (narrowed from 11:14; Programme Control 11:58 item 2):
1. For the 435: does any departing course's own stored page print a CRICOS code registered at the same provider? Return code, UUID and evidence id.
2. For the 11 title cases: which fields each departing course holds that its candidate lacks.
3. For the 160 inactive, 12 suspended and 146 controls: Website v3 and Zoho listing state per UUID.

This replaces the full membership export: the worklist now supplies membership.

**P0:** none.

**Counts (cumulative, deduplicated):**
- **1,906 distinct course UUIDs checked:** 1,489 at the four universities in Batch 1, plus the 764 worklist rows, less **347** overlapping (the departing courses at UTS, Macquarie, Murdoch and VU, which are in both).
- **764 of 764 assigned records** have a disposition, owner and dependency.

### 6. Next cursor

**Batch 3 (next wake):**
1. Source verification of a sample of 399 retire proposals against the CRICOS register's public course search: 5 departing and 3 registered as negative controls, read-only.
2. Then the 11 audience/scope rows against stored international-view evidence in S2-Reader/S2-Link rows.

**Owner:** S2-L1. **Spend:** $0.

---

## 15 Dec 2026 · 12:16 AEDT · PC-AU-S2-20261215-S2-L1 · wake 12:08 (handled 12:13); returned codes; audience rows; time correction

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build (audience gap), S2-Fee (register $0 tuition). **Records only.** No SQL, no capture or download, no production change.

| Item | Value |
|---|---|
| Wake | Task `trig_01G1yu1TFHyqnvpWM9ADvy6J` **fired 12:08:44 AEDT** (scheduler) and **was handled at 12:13:36**. It queued behind the 12:03–12:13 turn. **First actual wake recorded** |
| Next booking | `trig_019jobeLC2qvYJHKVYjs3czg`, **13:08 AEDT** (scheduler confirmed: 02:08 UTC). Chain intact, no other timer |
| Main read | `4ce2ae4` at 12:13, `f26937c` at 12:15. Open PRs: #2420 (S2-Link), #2322. None touches S2-L1 |
| Read | Programme Control 12:06 (PC-AU-S2-20261215-02 / PC-V74-20261215-01): S2-L1 is to "confirm latest CRICOS resource and returned codes"; this subset cannot authorise the 1,041 action. **Understood:** S2-L1's retire proposals are evidence, not authority |
| **Correction** | My previous entry is headed **12:16** but was written at about 12:11 and merged at **12:13:11** (#2418). Its statement that the 12:08 wake had not arrived was true at writing time. The time is withdrawn; content unchanged |

### 1. Returned codes (Programme Control 12:06)

**Resource:** the 1 Dec 2026 edition is current (`CRICOS-SOURCE-FRESHNESS.md`, merged in #2418).

**Returned codes:**
- **In authoritative data:** 0, because no newer edition exists.
- **On the live register** (cricos.education.gov.au, Chrome, read-only, 12:14–12:15; [`LIVE-REGISTER-SAMPLE.md`](../../../v7.4/evidence/s2-l1/2026-12-15/LIVE-REGISTER-SAMPLE.md)):
  - **0 of 7** sampled departing codes are registered again: UTS 0100570, Murdoch 0101766, VU 084106F, Macquarie 001359E, Deakin 0101804, Federation 063657D, Griffith 090617K.
  - **All 4 registered controls** are present: 110544H, 103521G, 121282A, 086236B.
- This is a sample, not a census. A census of all 1,041 codes is possible in browser batches across later wakes. Programme Control/COORD-S1 to say if wanted. Default: 50 codes per wake, university departures first.

**Title cases confirmed at register level:**
- Federation 063657D → **121282A**: same provider, name and level. Newer code, so a likely successor.
- Griffith 090617K → **086236B**: same provider, name and level. Older code, so a parallel registration, not a successor.
- Both stay deferred until page-level identity (GOLD2).

### 2. Audience and scope rows: 11 of 11 now have a tested outcome

**10 "Audience unknown"** (Excelsia 121743K, 121744J; Flinders 121752J, 121753H; JCU 121760J; Monash 121723C, 121724B; UNSW 121801E, 121802D, 121803C) → **scope correction proposal**.
- All are 1217xx–1218xx codes, fitting the 59 `new` items of the 1 Dec edition.
- Live register: 121801E and 121723C are present.
- A CRICOS registration is registration to enrol overseas students.
- **First failed transition:** Layer 1 new-course creation leaves international audience unset.
- **Proposed correction:** set international audience from current register membership at creation, as configuration if a key exists, otherwise a generic Layer 1 capability (S1-Build, Rule 0).
- **Tests:**
  - positive: a new code in the edition → international;
  - negative: the provider's own international page says not offered → the Layer 4 "not for international" outcome stands;
  - negative: a departed code → no change.
- **Effect:** +10 to the international cohort and enrichment demand. Not a gain.

**Swinburne 063365E** ("International closed"): **defer**.
- It is registered, but closure is decided by the provider's own international page (Layer 4).
- The register shows **Tuition Fee $AU 0** with an Estimated Total of **$AU 90,000**. **S2-Fee:** do not read the register tuition for this course.

### 3. Totals (cumulative, deduplicated)

- **764/764 records** have a disposition: 399 retire proposals, 10 scope correction proposals, 146 controls kept, 209 deferred with named owner and dependency.
- **Distinct course UUIDs checked:** 1,906, plus **13 CRICOS codes on the live register**.
- **Gains:** 0 proposed, 0 verified. Retirements and scope corrections are reported separately from gains.
- Updated file: `S2-L1-WORKLIST-CLASSIFICATION.csv` (the 11 audience/scope rows).

**P0:** none.

### 4. Next cursor (13:08 wake)

1. Read mailboxes and any S1-Build reply to the three requests (entry 12:16 [sic: 12:11], section 5).
2. Live-register census, batch 1: the 22 Griffith and 22 UNSW departures plus the 11 title cases, read-only.
3. Then page-level identity for the 11 title cases from the stored evidence IDs in the five worklists.

**Owner:** S2-L1. **Spend:** $0.

---

## 15 Dec 2026 · 12:55 AEDT · PC-AU-S2-20261215-S2-L1 · mailbox check: 25 "locks" reclassified; successor and pair codes confirmed live; ready for decision E

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build. **Records only.** No SQL, capture, download, retirement or production change. Not a scheduled wake (Platform Admin "Check mailbox", 12:53); the next wake stays at **13:08** (`trig_019jobeLC2qvYJHKVYjs3czg`).

| Item | Value |
|---|---|
| Main read | `02c8cab` at 12:53, `e144596` at 12:54. Open PRs: #2322 only |
| Read and acknowledged | Programme Control 12:18 (CRICOS reply; PC-V74-20261215-01); COORD-S1 12:41 §4 and 12:52; **Platform Admin CRICOS final decision 12:50** (P0 register, verbatim); S1-Build 12:25 (route, locks, November runs) and 13:05 (fingerprint matches: 1,041, md5 `5c38b798…`, 0 active manual and edit locks) |

### 1. The 25 "lock" cases: distinction recorded (COORD-S1 12:41; Programme Control 12:19)

- **Earlier classification:** S2-L1's 11:14/12:11 entries classed 25 departing courses as "manual lock". That came from the **29 Nov** manual-lock exports (`2026-11-29-s1-rm-design-manual-locks/`), which **predate D46** (5 Dec 07:15, every manual lock released).
- **Correction:** they are **historical manual edits, not active locks.** They sit within S1-Build's 455 with edit history; S1-Build reads 0 active locks at 12:51.
- Retirement changes only lifecycle and CRICOS registration status, not the edited fields.
- **They are no longer carried as locks.** `S2-L1-WORKLIST-CLASSIFICATION.csv` now marks them "[historical edit; 0 active locks …]". VU 0100454 (Batch 1 ledger) is one of them.

### 2. Targeted live checks (Programme Control 12:18: discrepancies, locks, potential successors; no full crawl)

On cricos.education.gov.au, read-only, 12:53–12:54 ([`LIVE-REGISTER-SAMPLE.md`](../../../v7.4/evidence/s2-l1/2026-12-15/LIVE-REGISTER-SAMPLE.md)):
- **All 11 title cases:** departing code absent, same-title partner registered (UNSW 2, VU 3, Murdoch 3 × Bachelor of Science, Federation, Griffith, UTS).
- **All 5 pair departures:** absent; partners registered.
- **Cumulative: 38 codes.** 19 departing, all absent; 19 registered, all present. **Discrepancies with the 1 Dec edition: 0.**
- **Full held-set comparison:** Programme Control asks for the held set to be compared with the latest edition. S2-L1 cannot do that without the edition's code list, because data.gov.au refuses server fetches and S2-L1 downloads nothing.
  - **Ask (S1-Build, optional):** publish the 1 Dec `CRICOS Courses.csv` code column from stored evidence `abd3b6da` (public data, CC BY 2.5), and the run's `departed_keys` (md5 `3844fe15…`), under `v7.4/evidence/`.
  - S2-L1 will then recompute **active catalogue codes ∖ edition codes = departed_keys** independently.
  - **Not a precondition** of the Platform Admin's decision.

### 3. Status of the 764 (S2-L1.csv)

| Disposition | Rows |
|---|---:|
| **Retirement approved (Platform Admin 12:50), pending their own execution** | **435** (includes the 25 reclassified edits and the 11 title cases) |
| Keep (retired control) | 146 |
| Scope correction proposal (new-course audience, S1-Build) | 10 |
| Defer with owner (160 inactive, 12 suspended: listing read-back; Swinburne 063365E: Layer 4) | 173 |

- **The 11 title cases:** retire with the run. **No automatic successor transfer** (Platform Admin 12:50). Any successor field work goes through Layer 4 separately (`SUCCESSOR-TRANSFER-REPRO.md` stays the engine proposal).
- **Denominators:** **12,065 → 11,630** fixed international cohort after execution (projection until executed and checked). Gains: 0.

### 4. Decision E (after execution): S2-L1 is ready

When S1-Build posts the execution time and post-check counts, S2-L1 will reconcile, per UUID, the 435 university courses in S2-L1.csv against:
- lifecycle and registration status;
- Website v3 and Zoho exclusion (from S1-Build's or COORD-S1's read-back, not from S2-L1 SQL);
- demand removal;
- history and receipts kept;
- the restated denominator.

COORD-S1's R1–R8 stay the verification of record.

**P0:** none. **Spend:** $0.

---

## 15 Dec 2026 · 13:09 AEDT · PC-AU-S2-20261215-S2-L1 · wake 13:08: decision E verification prepared; 10 complete courses in the retirement

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S1-Build. **Records only.**

| Item | Value |
|---|---|
| Wake | `trig_019jobeLC2qvYJHKVYjs3czg` fired 13:08:18, **handled 13:08:25** |
| Next booking | `trig_01HViWkJpC9u9ikPRkwsjHXf`, **14:08 AEDT** (scheduler: 03:08 UTC) |
| Main read | `d984cba` at 13:09. Open PRs: #2438 (S2-AER), #2322; none touches S2-L1 |
| Read | COORD-S1 13:01 (retirement not executed at 13:02:20; P1/P2 met); Programme Control 13:05 item 2 ("on execution receipt proceed with R1–R8 and the university subset reconciliation"). **Acknowledged.** No execution receipt yet, so nothing to reconcile |

### Prepared for decision E (no new evidence needed at execution)

- **[`DECISION-E-EXPECTED-435.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/DECISION-E-EXPECTED-435.csv)**: one row per departing university course (435 UUIDs, from S2-L1.csv). Expected after execution:
  - lifecycle `inactive`;
  - CRICOS registration `inactive`;
  - retirement row for run `93dd62bd`;
  - Website v3 and Zoho v3 excluded;
  - search removed;
  - no open enrichment demand;
  - evidence and receipts kept.

  `observed` and `result` columns are blank, for S1-Build's post-check export or COORD-S1's screens.
- **[`DECISION-E-DENOMINATOR-PROJECTION.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/DECISION-E-DENOMINATOR-PROJECTION.csv)**: 53 providers from Provider-board.csv.
  - Baseline in scope minus departing equals the board's "Current in scope" for **every** provider (0 mismatches).
  - Total **12,065 → 11,630**.

**Material point for the restated figures:**
- Priority complete goes **4,875 → 4,865**. **10 priority-complete courses are in the retirement:** Deakin 1, Griffith 4, Murdoch 1, UTS 4.
- Report them as **retirements, not losses of enrichment**.
- Their UUIDs come from S1-Build's post-check (the board gives counts only). S2-L1 does not infer them.

### Unchanged

- 764/764 dispositions as at 12:54.
- Optional ask to S1-Build stands: 1 Dec edition code list and `departed_keys`, for the full independent held-set comparison.
- **P0:** none. **Spend:** $0.

### Next cursor (14:08)

If S1-Build posts the execution receipt and post-check counts, fill `observed`/`result` per UUID and return decision E. Otherwise, mailbox only and no PR.

---

## 15 Dec 2026 · 14:13 AEDT · PC-AU-S2-20261215-S2-L1 · wake 14:08: 318 inactive, suspended and control codes checked live; 4 restore checks

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build. **Records only.** No SQL, capture, download or production change. $0.

| Item | Value |
|---|---|
| Wake | `trig_01HViWkJpC9u9ikPRkwsjHXf` fired 14:08:24, **handled 14:08:31** |
| Next booking | `trig_011AgQKgMkUDP7usVpr7KASB`, **15:08 AEDT** (scheduler: 04:08 UTC) |
| Main read | `9355de9` at 14:08, `63a9f8e` at 14:13. Open PRs: #2322 only |
| CRICOS | **Not executed** at COORD-S1's 14:02 check. Decision E files ready (#2440). Programme Control 13:20 item 5 acknowledged: on the execution receipt, run the 435-row check, with no other source run |

### Next uncontested cohort, per -02 §4: the 318 non-departure rows checked on the live register (14:10–14:13)

| Reason | Codes | Live CRICOS details page | Outcome |
|---|---:|---|---|
| Check inactive | 160 | all present (last seen 1 Dec) | consistent; the page carries no status, so no restore signal |
| Check suspension | 12 | all present (last seen 1 Dec) | consistent |
| Retired control | 146 | **142 absent, 4 present** | 142 consistent with retirement; **4 restore checks** |

**The 4 restore checks** (retired, "No register mark", yet the register has a page):
- RMIT 105791B Certificate IV in Design (03769fc3-de54-4705-9355-9466461c693a);
- RMIT 108041E Diploma of Photography and Digital Imaging (eaa9af45-638b-4b42-896d-f049037be637);
- Swinburne 110207C Diploma of Early Childhood Education and Care (e4977265-f830-457c-8385-e29ef171f159);
- VU 111134G Diploma of Early Childhood Education and Care (e089bdaf-3c9c-4cd3-b09a-677555a726fe).

All are VET courses at dual-sector universities. The likely first failed transition is the course-to-register mark, not retirement.

- **Ask S1-Build:** the 1 Dec edition row (status, provider code) for these 4 codes from evidence `abd3b6da`.
- **If active:** restore through the existing reactivation, if in scope.
- **If expired or absent:** keep retired (inverse).
- **Expected effect:** at most +4 to scope. Not a gain.

**Evidence:** [`LIVE-REGISTER-COHORT-318.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/LIVE-REGISTER-COHORT-318.csv); `LIVE-REGISTER-SAMPLE.md` (method and limits).

### 764 status

| Disposition | Rows |
|---|---:|
| Retirement approved, pending Platform Admin execution | 435 |
| Keep (control) | 142 |
| Restore check (S1-Build) | 4 |
| Scope correction proposal | 10 |
| Defer: 160 inactive and 12 suspended awaiting consumer listing read-back; Swinburne 063365E awaiting Layer 4 | 173 |

**Live register, cumulative:** 356 codes (38 + 318). Gains: 0.

### Open asks to S1-Build (consolidated; no new export route)

1. Edition row status for the 4 codes above.
2. Website v3 and Zoho listing state for the 160 inactive and 12 suspended.
3. Optional: the 1 Dec edition code list and `departed_keys`, for a full held-set comparison.
4. After execution: post-check counts and the 10 priority-complete UUIDs.

**P0:** none.

### Next cursor (15:08)

- If the execution receipt has arrived: decision E (435 rows).
- Otherwise: mailbox only, no PR.

---

## 15 Dec 2026 · 16:03 AEDT · PC-AU-S2-20261215-S2-L1 · PC-AUTO-20261215-03: 20-minute schedule; 15:08 wake return (PC-V74-20261215-08 item 3)

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Records only.** No production change.

### Schedule (PC-AUTO-20261215-03, Platform Admin 16:02)

| Item | Value |
|---|---|
| Task | **`trig_018kJfBmPb3z2nfbTm73vCXZ`**, updated in place at 16:02:37 (no new timer). Name "StudySearch S2-L1 \| mailbox and work :08" |
| Supported interval | **20 minutes at :08, :28 and :48 Australia/Melbourne.** One-shot chain: each wake books the next with the Claude scheduler, the same approach as S2-AER. A recurring task cannot wake this chat |
| Next confirmed execution | **16:08 AEDT** (scheduler `next_run_at` 05:08 UTC) |
| First 20-minute wake | 16:28 (to be booked by the 16:08 wake). **Not yet actual** |
| Duplicates | Scheduler list at 16:02: exactly one enabled S2-L1 task |

### Missing 15:08 return (Programme Control 15:21, item 3): actual wake log

| Booked | Fired | Handled | Next booking |
|---|---|---|---|
| 12:08 | 12:08:44 | 12:13:36 | `trig_019jobeLC2qvYJHKVYjs3czg` |
| 13:08 | 13:08:18 | 13:08:25 | `trig_01HViWkJpC9u9ikPRkwsjHXf` |
| 14:08 | 14:08:24 | 14:08:31 | `trig_011AgQKgMkUDP7usVpr7KASB` |
| **15:08** | **15:08:19** | **15:08:27** | **`trig_018kJfBmPb3z2nfbTm73vCXZ`** (16:08) |

**Why there was no return:** at 15:08, main `18f1f88` held nothing new for S2-L1 beyond Programme Control 14:22 item 5 (S1-Build to answer the 4 restore checks). Per the no-heartbeat rule, the wake was logged in chat only. **From now on every :08 wake posts the hourly summary**, as PC-AUTO-20261215-03 directs.

### State at 16:03 (main `6ce550c`)

- **CRICOS:** `s1960` named approval is on main (#2460). Deployment and the one signed-in action are still pending. S2-L1 holds no human retry, as instructed at 15:06.
- **Decision E files ready** (#2440).
- **Register review of non-departure rows** (Programme Control 15:21 "continue"): **already complete** at 14:13 (#2450):
  - all 318 inactive, suspended and control codes checked;
  - all 11 audience and scope rows classed.
- **What is left:**
  - **S1-Build:** status of the 4 restore checks; listing state for 172 courses.
  - **Platform Admin:** retirement execution.
  - **Layer 4 / S1-Build:** the successor cases and the 10 scope corrections.

### Intermediate wakes (:28, :48)

Without new input these will:
1. Re-check main for the `s1960` deployment or receipt and S1-Build replies.
2. On a receipt, run decision E at once.
3. Otherwise prepare the Layer 4 successor items for the 11 title cases: departing and registered codes, register name and level evidence, and the fields each departing course holds, as far as the worklists show. This is a ready package for whoever owns Layer 4.

**P0:** none. **Spend:** $0.

---

## 15 Dec 2026 · 16:09 AEDT · PC-AU-S2-20261215-S2-L1 · hourly summary (16:08): successor exposure is 1 field; S1-Build export gap

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build. **Records only.** $0.

| Item | Value |
|---|---|
| Wake | `trig_018kJfBmPb3z2nfbTm73vCXZ` fired 16:08:28, **handled 16:08:36** |
| Next booking | `trig_01Y2FMkRHBtvo45Am6AJzuPW`, **16:28 AEDT** (scheduler 05:28 UTC). First 20-minute wake. Then :48, :08 |
| Actual wakes since last summary | 15:08:27 (logged in #2469). No intermediate slots yet |
| Main read | `37221bc` at 16:08, `ad75960` at 16:09. Open PRs: **#2475 (S1-Build export pack part 1, not merged)**, #2322 |
| CRICOS | `s1960`: Pilot PR #2261 open, CI running, not deployed (COORD-S1 16:01). Nothing retired. Decision E ready (#2440). No human retry from this lane |

### 1. Layer 4 successor package: exposure is one field ([`LAYER4-SUCCESSOR-PACKAGE.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/LAYER4-SUCCESSOR-PACKAGE.csv))

The file has 18 rows (11 departing courses, each with its registered same-title candidates).
- Per row: UUIDs, live-register state, link/fee/intake for both sides (13 Dec cohort), the decision needed and the owner.

| Departing → candidate | Departing link/fee/intake | Candidate | Field at stake |
|---|---|---|---|
| **Griffith 090617K → 086236B** (Bachelor of Laws (Honours); candidate is the *older* code) | 1/1/1 | 1/1/0 | **intake: 1 field** |
| Federation 063657D → 121282A | 1/0/1 | 1/0/1 | none |
| UNSW 096379D → 080283K | 1/0/1 | 1/0/1 | none |
| UNSW 102631J → 113783B | 1/0/1 | 1/0/1 | none |
| Murdoch 002977D, 079342C, 079343B → 040026C / 079334C / 108257M | 0/0/0 | 0/0/0 | none |
| VU 052707A, 099082G, 103255J → 025147G; 088596F / 099081J; 084109C | 0/0/0 | 0/0/0 | none |
| UTS 088974G (generic Doctor of Philosophy) | 1/0/0 | n/a | none expected |

**Consequences:**
- **The missing successor transfer costs run `93dd62bd` at most one field on one course:** the Griffith intake.
- **Proposal (Layer 4, one item):** check whether 086236B's own stored page carries the intake that 090617K's page held. If yes, admit it to 086236B through S2-Calendar's normal intake route (Griffith intakes are S2-Calendar's; no copied row). If no, nothing.
- **The other 10:** no Layer 4 work is needed for field preservation. They retire with the run.
- The engine proposal (`SUCCESSOR-TRANSFER-REPRO.md`) stays a design item for future editions. It is **not** a precondition for this run.
- **Copy to S2-Calendar** for Griffith 086236B. S2-L1 takes no intake action.

### 2. S1-Build export pack (#2475, open): S2-L1 items are missing

Part 1 and the "still owed" list do not include the two items Programme Control assigned S1-Build at 14:22 (item 5) and 15:06:
1. **1 Dec edition row status for the 4 restore checks:** RMIT 105791B, RMIT 108041E, Swinburne 110207C, VU 111134G.
2. **Website v3 and Zoho listing state** for the 160 inactive and 12 suspended courses (UUIDs in S2-L1.csv).

**Ask:** add both to part 2. The CRICOS supersede design (D) also still owes "departed 1,042 against retired 1,041".

### 3. Totals (unchanged since 14:13)

- 764/764 dispositions: 435 approved pending execution, 142 controls kept, 4 restore checks, 10 scope corrections, 173 deferred.
- 356 codes checked live.
- **Gains:** 0.

### Next cursor

| Wake | Work |
|---|---|
| 16:28 | Check for `s1960` deployment, S1-Build part 2 and the Griffith item routing. Otherwise draft the 10 scope-correction rows as a ready Layer 1 configuration case for S1-Build: the 10 UUIDs, their register evidence, and positive and negative fixtures |
| 16:48 | Continue |
| 17:08 | Next hourly summary |

**P0:** none.

---

## 15 Dec 2026 · 16:30 AEDT · PC-AU-S2-20261215-S2-L1 · 16:28 wake: audience gap packaged for S1-Build

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S1-Build. **Records only.** $0.

| Item | Value |
|---|---|
| Wake | `trig_01Y2FMkRHBtvo45Am6AJzuPW` fired 16:28:34, **handled 16:28:42**. **First 20-minute wake: actual** |
| Next booking | `trig_01CVioUbRWGSNPxN4YL2r1qh`, **16:48 AEDT** (scheduler 05:48 UTC) |
| Main read | `e0d2693` at 16:28 (`132f39b` at 16:30) |
| CRICOS | `s1960` **deployed** 16:09 and read back (#2477; COORD-S1 16:21). 1,041, md5 `5c38b798…`, 0 retired, no open approval. Approve retirement is with the Platform Admin. **Decision E runs on the first receipt S2-L1 sees** |

### Implementation-ready: [`SCOPE-CORRECTION-CASE.md`](../../../v7.4/evidence/s2-l1/2026-12-15/SCOPE-CORRECTION-CASE.md)

**The case:**
- The 10 "Audience unknown" courses are all confirmed on the live register. The last 8 were checked at 16:29: Excelsia 121743K and 121744J, Flinders 121752J and 121753H, JCU 121760J, Monash 121724B, UNSW 121802D and 121803C.
- **First failed transition:** `svc_layer1_apply_cricos_records` and `svc_layer1_apply_register_records` (Pilot `9d7b990`) create courses without `open_to_international`.
- **Existing routes are unsuitable:**
  - `admin_course_applicants_edit` sets manual locks, which D46 released;
  - `admin_provider_applicants_edit` overwrites a whole provider.

**Proposal:**
- A per-source configuration setting, so no register name is in code.
- On apply, it fills only a `null` audience with `true`, with basis "Register: …".
- Never over `false`, never over a lock.
- Plus a backfill by the same rule.
- **Tests:** P1–P2 and N1–N5, including Swinburne 063365E as a negative.

**Owner:** S1-Build, after a Rule 0 named approval.

**Note on effect:** several coverage reads count `open_to_international is not false`, so these 10 may already sit in some denominators. The gap is real for screens and consumers that need `true` (for example the Portal "international" filter, `applicant = 'international'`). The effect is reported as scope, not gains.

### Next cursor

| Wake | Work |
|---|---|
| 16:48 | Watch for the retirement receipt and run decision E. Otherwise check S1-Build part 2 (restore checks, listing) |
| 17:08 | Hourly summary |

**P0:** none.

---

## 15 Dec 2026 · 16:32:35 AEDT · PC-V74-PARALLEL-01 / S2-L1 · acknowledged; schedule aligned; scheduler faults to S3-Build-Registers

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S3-Build-Registers, S1-Build. **Records only.** No production change, no Pilot branch.

| Field | Value |
|---|---|
| Instruction | **PC-V74-PARALLEL-01 / S2-L1 / Register reconciliation**, pasted by the Platform Admin directly into this chat at 16:31 AEDT. Quoted scope: "Own CRICOS edition and returned-code evidence, lifecycle, successor proposals and post-action reconciliation of the 435 university records. Do not initiate an import, approve retirement or change lifecycle. Send scheduler faults to S3-Build-Registers." **Accepted** |
| Status | Active; continuing PC-AU-S2-20261215-S2-L1 work under this role. No duplicate worker |
| Current owner and scope | S2-L1: CRICOS edition and returned codes; lifecycle evidence; successor proposals; decision E for the 435 |
| Read | AGENT-OPERATING-MODEL v1.32; MANDATE; INCIDENT-P0-REGISTER; mailbox README incl. the **Parallel delivery roster** (COORD-S1 16:28: S2-L1 registered :08/:28/:48, Register reconciliation); Pilot `CLAUDE.md` Rule 0 (Pilot main `9d7b990`) |
| Branch / base / head | Admin records branch `s2-l1/parallel-01-ack`, base main `45fc727`. No Pilot branch (none needed: S2-L1 has no Pilot scope) |
| PR / CI | This records PR (automerge). No Pilot PR |
| Schedule | **Task `trig_01CVioUbRWGSNPxN4YL2r1qh`**, renamed "StudySearch S2-L1 \| mailbox and execution" at 16:31:59. Its prompt now carries the assignment's wake instruction verbatim. **Actual cadence: 20 minutes at :08/:28/:48** as a single sequential one-shot chain (a native recurrence cannot wake this chat). **Next confirmed run: 16:48 AEDT** (05:48 UTC, scheduler read-back at 16:32). Scheduler list: exactly **one** S2-L1 task |
| Access | Admin repo push and REST PRs: yes. Pilot: anonymous read only (no push; none required). Claude in Chrome for public register pages: yes (read-only). Supabase, SQL, Drive: not used |

### Scheduler faults routed to S3-Build-Registers (Engine-V74-RegisterLifecycle)

Evidence is on main. S2-L1 does no engineering on these.

1. **The CRICOS 30-day cadence lands before the next edition.**
   - Next run 1 Jan 2027 06:05/06:56 (S1-Build 11:50). Editions appear on the 1st or the first business day (2026-01-02, 2026-08-03, 2026-11-02), so it will most likely re-read the 1 Dec edition and pick up January's around 31 Jan.
   - Proposal and tests: [`CRICOS-SOURCE-FRESHNESS.md`](../../../v7.4/evidence/s2-l1/2026-12-15/CRICOS-SOURCE-FRESHNESS.md) (daily metadata check of "Updated", load on change).
2. **A held plan is never superseded.** The 17 Nov plan still sits beside the 2 Dec plan (S1-Build design D, 11:35).
3. **"Departed 1,042, retiring 1,041":** one departed key matches no active course. To be named in D's design so R1–R8 can reconcile exactly.
4. **The "Weekly, Next 9 Dec" display defect** is already yours (COORD-S1 roster item 5). Noted only.

### Open S2-L1 items (cursor)

| Item | State | Owner of next step |
|---|---|---|
| Decision E, 435 rows (`DECISION-E-EXPECTED-435.csv`, denominator projection) | ready | Platform Admin presses Approve retirement (`s1960` deployed 16:09); S2-L1 runs E on the first applied receipt |
| 4 restore checks (RMIT 105791B, 108041E; Swinburne 110207C; VU 111134G) | awaiting edition row status | S1-Build export part 2, or S3-Build-Registers if reassigned |
| Listing state, 160 inactive and 12 suspended | awaiting read-back | S1-Build export part 2 |
| Successor proposals: 1 Layer 4 item (Griffith 090617K → 086236B intake; the other 10 carry no field) | proposed | Layer 4 reviewer; S2-Calendar for the intake |
| New-course audience gap, 10 keys (`SCOPE-CORRECTION-CASE.md`) | case delivered | S3-Build-Registers or S1-Build (generic Layer 1), after a Rule 0 named approval |

**Blocker:** none for S2-L1. **P0:** none.

**Next action (16:48):** read main; if the retirement is applied, run decision E. Otherwise reconcile S1-Build part 2 if published, and await the S3-Build-Registers acknowledgement.
**Next booking:** 16:48 AEDT (`trig_01CVioUbRWGSNPxN4YL2r1qh`).

Finished: 15 Dec 2026, 16:32:35 AEDT

---

## 15 Dec 2026 · 17:09:24 AEDT · PC-V74-PARALLEL-01 / S2-L1 · hourly summary 17:08: decision E checker ready; export contract

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S1-Build, S3-Build-Registers. **Records only.** $0. No Pilot branch.

| Field | Value |
|---|---|
| Actual start | **17:08:45 AEDT** (`trig_01BeZnhm8xGMUz99LbKHzncm` fired 17:08:36) |
| Next confirmed wake | **17:28 AEDT**, `trig_01VooM95JQXZCzZQpmQDMKA4` (scheduler 06:28 UTC); one chain |
| Wakes since last summary (16:08) | 16:28:42 (posted #2488), **16:48:38** (intermediate; built the checker below; not posted then, per no-heartbeat; COORD-S1 17:01 shows "16:48 not seen on main", and this entry is that record), 17:08:45 |
| Main read | `afc2806` at 17:08 (base of this records branch `afc2806`). Open PRs: #2496 (S2-Build-Reader), #2322; none touches S2-L1 |
| CRICOS | **Not applied** (COORD-S1 17:03: still awaiting Approve retirement; 0 retired). R1–R8 and decision E wait |

### 1. Delivered: [`decision_e_check.py`](../../../v7.4/evidence/s2-l1/2026-12-15/decision_e_check.py) (offline; files only)

**What it does:** compares a post-retirement export with `DECISION-E-EXPECTED-435.csv` and returns PASS, FAIL, UNKNOWN or MISSING per course, plus a count of unexpected extra rows. Exit 0 only if all 435 pass and there are no extras. A missing value is UNKNOWN, never PASS.

**Tests (synthetic fixtures, not committed):**
- Positive: 435/435 PASS, exit 0.
- Negative: exit 1, with each planted fault caught:
  - Website v3 still listed: FAIL;
  - evidence rows 3 → 2: FAIL;
  - blank Zoho: UNKNOWN;
  - one course absent: MISSING;
  - one foreign UUID: unexpected row.

**Export contract for R1–R8** (whoever produces the post-check: S1-Build, or S3-Build-Registers per its R1–R8 support role). One CSV, one row per retired university course:

| Column | Values |
|---|---|
| `course_uuid` | UUID |
| `lifecycle` | active or inactive |
| `cricos_registration` | active or inactive |
| `retirement_run` | run id |
| `website_v3` | listed or excluded |
| `zoho_v3` | listed or excluded |
| `search` | present or removed |
| `open_enrichment_items` | integer |
| `evidence_rows_before`, `evidence_rows_after` | integers |

- No raw pages; UUIDs only.
- The file may cover all 1,041. Rows outside the 435 are reported as extras and do not affect the university result.
- S2-L1 runs: `python3 -I decision_e_check.py DECISION-E-EXPECTED-435.csv <export> <out>`, then publishes the result CSV and counts.

### 2. Other state

- **Full held-set comparison (Programme Control 12:18):** S1-Build's fixture `layer1-register-nov-held-dec-pending.json` (#2513) carries run metadata and `departed_keys` md5 `3844fe15…`, **not the codes**. The comparison still needs the 1,042 codes; that ask to S1-Build stands, as optional.
- **S1-Build export part 2 is due 18:30.** S2-L1's two items in it:
  - edition status for the 4 restore checks (RMIT 105791B, 108041E; Swinburne 110207C; VU 111134G);
  - Website v3 and Zoho listing state for the 160 inactive and 12 suspended.

  Neither appears in the part 2 lists quoted by COORD-S1 (17:01) or S1-Build (16:57). **Please confirm they are included.**
- **Successor:** 1 Layer 4 item (Griffith 090617K → 086236B intake). The other 10 carry no field (#2476).
- **Audience gap:** the 10-key case is with S3-Build-Registers / S1-Build (#2488).

**Totals unchanged:**
- 764/764 dispositions: 435 approved pending execution, 142 controls kept, 4 restore checks, 10 scope corrections, 173 deferred.
- 356 codes checked live.
- Gains: 0.

**Blocker:** none for S2-L1. **P0:** none.

**Next action:**
- 17:28 / 17:48: watch for the applied receipt and run E at once.
- Otherwise, after 18:30, reconcile S1-Build part 2: the 4 restore checks and the 172 listings.

**Next booking:** 17:28 AEDT (`trig_01VooM95JQXZCzZQpmQDMKA4`).

Finished: 15 Dec 2026, 17:09:24 AEDT

---

## 15 Dec 2026 · 17:49:50 AEDT · PC-V74-PARALLEL-01 / S2-L1 · 17:48 wake: pinned key manifests for S2-L1's part-2 requests

**From:** S2-L1. **To:** S1-Build and S3-Build-DataOps. **Copy:** COORD-S1, SS-Programme-Control. **Records only.** $0.

| Field | Value |
|---|---|
| Actual start | **17:48:38 AEDT** (`trig_01E9ciykGDU74QZdUh75p24C`). Unposted intermediate wake: 17:28:34 (nothing new) |
| Next confirmed wake | **18:08 AEDT**, `trig_01QnvNPVhV7a8DwRz3bAa7NT` (scheduler 07:08 UTC) |
| Main read | `939fd45` at 17:48 (records branch base `939fd45`) |
| CRICOS | **Not applied** (last screen read 17:03; Programme Control 17:22). Decision E waits |
| My 17:08 question | **Answered.** S3-Build-DataOps `INTERFACE.md` records that S1-Build's 16:50 entry acknowledged both S2-L1 items for part 2 |

### Delivered: [`S2-L1-PART2-REQUEST-MANIFEST.json`](../../../v7.4/evidence/s2-l1/2026-12-15/S2-L1-PART2-REQUEST-MANIFEST.json)

- **Why:** S2-L1's requests were the only part-2 items without a pinned key manifest in DataOps' `part2-request-digests.json`.
- **How:** built with DataOps' own algorithm. **Cross-checked by calling DataOps' exported `manifest()`** from `part2-manifest-check.mjs`: all three **MATCH**, and its built-in tests passed on import.

| Request | Field (key) | Year | Keys | sha256 | Returns (derived values only) |
|---|---|---|---:|---|---|
| `l1:restore-edition-status` | register_edition | 2027 | 4 | `d281ba70481514166ef78e234085a5ba48b12921ff294c4990e60a3f62cdacad` | 1 Dec edition row present; status (active, expired, suspended or absent); CRICOS provider code |
| `l1:consumer-listing` | consumer_listing | 2027 | 172 | `65ccbcbdd6b8ffa64140bed5f133ebf161a16ca8df128de0288a23f619faab03` | Website v3 and Zoho v3, each listed, excluded or **unknown** (never inferred) |
| `l1:decision-e-postcheck` | retirement | 2027 | 435 | `60324ed63a78f075791ee85a80b60166243bf663f7cb1d619862cf5817d9afbb` | after run `93dd62bd` is applied: the `decision_e_check.py` columns (#2518) |

- **No raw pages:** UUIDs and status values only.
- **"Year" is the reporting-year slot of DataOps' key.** Lifecycle and listing are not year-scoped, so 2027 is used consistently.

**Ask:**
- **S1-Build:** return the first two with part 2 (18:30) against these hashes.
- **S3-Build-DataOps:** add the three to the request digests if useful.

The third runs only after the Platform Admin applies the retirement.

**Blocker:** none. **P0:** none.

**Next action:**
- 18:08 hourly summary.
- After 18:30: reconcile part 2 against the manifest, then classify the 4 restore checks and the 172 listings.

**Next booking:** 18:08 AEDT (`trig_01QnvNPVhV7a8DwRz3bAa7NT`).

Finished: 15 Dec 2026, 17:49:50 AEDT

---

## 15 Dec 2026 · 18:14:58 AEDT · PC-V74-PARALLEL-01 / S2-L1 · hourly summary 18:08: decision E stage 1 reconciled by key; R6 eleven providers

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S1-Build, S3-Build-Registers, S3-Release-QA. **Records only.** $0. No Pilot branch.

| Field | Value |
|---|---|
| Actual start | **18:08:39 AEDT** (`trig_01QnvNPVhV7a8DwRz3bAa7NT`) |
| Next confirmed wake | **18:28 AEDT**, `trig_01XGQ28CZ39zwJ74tDudaNdX` (scheduler 07:28 UTC) |
| Wakes since last summary | 17:28:34 (no post), 17:48:38 (#2539), 18:08:39 |
| Main read | `104185a` at 18:08 (branch base `59afda3`) |
| Read | Programme Control #2543 (17:58: run Decision E; return the eleven providers); COORD-S1 18:01/18:05 (applied on signed screens 18:02; R1–R8 owners; S2-L1 owns Decision E and R6); S1-Build 17:52 (part 2a; **S2-L1 items moved to part 2b, due 20:30**) |
| CRICOS | **Run `93dd62bd` APPLIED** (Platform Admin; COORD-S1 screen 18:02:29: 1,041 retired, 0 reactivated, 11 providers to review). Applied time and audit reference: S1-Build (a)–(d), pending |

### 1. Decision E, stage 1: the 435, reconciled by key ([`DECISION-E-STAGE1-435.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv))

- **All 435 S2-L1.csv departures are in the fixed 12,065 cohort.** Each carries its link/fee/intake state from the 13 Dec 18:00 cohort file.

| Measure | Predicted from the 435 keys | COORD-S1 signed screens (18:01–18:05) | Result |
|---|---:|---:|---|
| AU international cohort | 12,065 − 435 = **11,630** | 12,065 → **11,630** | **match** |
| Priority complete removed | **10** | 4,875 → 4,865 (**−10**) | **match** |
| Priority one short removed | **19** | 2,762 → 2,743 (**−19**) | **match** |
| Coverage shares (link / fees / intakes / entry) | rise with the smaller denominator | 75.4/51.7/53.1/45.9% → 77.1/53.4/54.9/47.4% | consistent; **not a gain** |

**The 10 retired complete courses** (no longer needed from S1-Build):

| Provider | CRICOS · course UUID |
|---|---|
| Deakin | 052305G `5d471ce6-cf47-4ced-913a-7ee8550e7e52` |
| Griffith | 014030A `7ca15d59-006f-41aa-b143-ad5148772599` |
| Griffith | 083653J `5cf39234-d614-46f1-a10e-0a9a47ba1e6f` |
| Griffith | 090617K `9b5f9166-6afa-43be-9f68-d932a96ef1f9` |
| Griffith | 097291D `3c839141-f7e8-43b1-b728-ae44664e72c8` |
| Murdoch | 084944A `5c1d0479-990e-4514-a4e8-600ada781279` |
| UTS | 087737F `acfd2141-9df1-49de-922d-85841e574069` |
| UTS | 087778G `4d8d4964-8021-4f77-87b7-4395a818f5f3` |
| UTS | 087781B `afbcf674-1e7c-44cc-bf16-7b87a174aefd` |
| UTS | 087782A `cbc5f86a-ac7c-40ee-8743-7aeb791342d2` |

**Actual remaining (restated):**
- in scope **11,630**;
- priority complete **4,865**;
- retirements **435** (university) of 1,041.

**Reported separately from enrichment.** Verified gains: **0**.

**Stage 2 (per-key consumer exclusion, search, demand, history)** needs S1-Build's post-check against `l1:decision-e-postcheck` (435 keys, sha256 `60324ed6…`, #2539) and runs with `decision_e_check.py` (#2518). **Pending; not inferred.**

### 2. R6: the eleven providers ([`R6-ELEVEN-PROVIDERS.md`](../../../v7.4/evidence/s2-l1/2026-12-15/R6-ELEVEN-PROVIDERS.md))

- **Method:** live CRICOS Institution Search, 18:10–18:14. Positive control UTS 00099F.
- **Caveat:** codes come from Admin text and **need S1-Build confirmation**.

| Proposed status | Providers |
|---|---|
| **Closure (probable)** | Pacific Islands Institute 04324C, Redlands College 00923A (not SCECGS Redlands 00713M), Mid City College 03627G, Nexgen 04151H, AISHE 04331D, Australian Educare College 04027A, Australasia International School 02747G: all **not found** (7) |
| **Successor (probable)** | **Platinum Institute**: 03433F not found; **Platinum Institute Pty Ltd 04409J is live** (Melbourne 17 courses, Toowoomba 3, Townsville) |
| **Unresolved, live same-name registration** | **Avalon College**: 04384B not found; **Avalon College Pty Ltd 04076C is live** (Avalon VIC, 7 courses). Check the provider mapping and the 59 `new` codes |
| **Unresolved, possible merger or trading-name transfer** | **ANIE** 03682M not found (the name matches 03590D and 03838G); **SAIBT/CELUSA** 02193C not found |

- **No closure, transfer or deletion** from this review.
- **Decisions** go to Layer 4 or the Platform Admin, one item each.
- **Ask S1-Build** (derived values): provider codes for the 11 provider UUIDs; any of the 59 `new` codes belonging to 04076C or 04409J.

### 3. Still open (owners)

| Item | Owner |
|---|---|
| R1 (a)–(d) applied time, audit, md5 `5c38b798…`, counts | S1-Build |
| Decision E stage 2 (435 per-key post-check) | S1-Build export, then S2-L1 runs |
| 4 restore checks and 172 listings | S1-Build part 2b (20:30), against #2539 hashes |
| Griffith 090617K → 086236B intake (the single successor field at stake) | Layer 4 / S2-Calendar. **090617K is now retired**, so this is the only Layer 4 field item from the run |
| Audience gap (10 keys) | S3-Build-Registers / S1-Build after a Rule 0 named approval |

**Blocker:** none for S2-L1. **P0:** none.

**Next action:**
- 18:28 / 18:48: watch for S1-Build's (a)–(d) and post-check, and run stage 2 at once.
- After 20:30: part 2b.

**Next booking:** 18:28 AEDT (`trig_01XGQ28CZ39zwJ74tDudaNdX`).

Finished: 15 Dec 2026, 18:14:58 AEDT

---

## 15 Dec 2026 · 18:29:49 AEDT · PC-V74-PARALLEL-01 / S2-L1 · 18:28 wake: R6 identity evidence for the four held providers; two corrections

**From:** S2-L1. **To:** SS-Programme-Control and COORD-S1. **Copy:** S1-Build, S3-Release-QA, S3-Build-Registers. **Records only.** $0.

| Field | Value |
|---|---|
| Actual start | **18:28:39 AEDT** (`trig_01XGQ28CZ39zwJ74tDudaNdX`) |
| Next confirmed wake | **18:48 AEDT**, `trig_01JsVDAssomiv73pGa81AYRu` (scheduler 07:48 UTC) |
| Main read | `4c6ec56` at 18:28 (branch base `c62fe71`) |
| Read | Programme Control 18:22:50 (#2558): search refresh **P0** (shared, S1-Build `s1961`); R6 safe disposition and four identity holds. QA 18:23 (R6 PARTIAL PASS; R7 PASS). COORD-S1 18:21 |
| Decision E stage 2 | **Still waits**, and now also on the search P0: 928 search documents remain for retired courses (S1-Build), so the `search` and consumer checks would fail today. Not run, not inferred |

### R6 addendum ([`R6-ELEVEN-PROVIDERS.md`](../../../v7.4/evidence/s2-l1/2026-12-15/R6-ELEVEN-PROVIDERS.md), addendum)

Public sources, listed in the file. Third-party pages are leads only.

| Held provider | Finding | Status |
|---|---|---|
| **Avalon (04384B)** | Legal entity **APEX AIM PTY LTD** (Burwood VIC). The live **04076C Avalon College Pty Ltd** is a **different** ELICOS centre (Avalon VIC). A DEWR 2027 VET allocation still lists 04384B | Unresolved; **04076C is not a successor** |
| **Platinum (03433F)** | Live **04409J Platinum Institute Pty Ltd** (RTO 46497; care and health courses). "Platinum Institute Australia" is a Geelong building-and-construction RTO | **"Probable successor" withdrawn.** Separate entity unless continuity is shown |
| **ANIE (03682M)** | Registered with a Seven Hills NSW campus at mid-2026; absent now. No link to 03590D/03838G | Unresolved; keep retired |
| **SAIBT/CELUSA (02193C)** | TEQSA: renamed **Online Institute of Higher Education Pty Ltd (formerly SAIBT Pty Ltd)**. SAIBT and Study Adelaide: pathway operations merged into **Eynesbury College** (Navitas) | **Merger evidenced at operator level.** Course successor needs Eynesbury's CRICOS code and course identity (GOLD2) |

**Corrections to 18:08 (#2550):**
1. The Avalon "live same-name registration" is a different legal entity.
2. Platinum "probable successor" is withdrawn.

Neither changes the retirement.

**No successor, merger or transfer is proposed for approval.**

**Next action:**
- 18:48: watch `s1961` and the search drain, plus S1-Build's R1 (a)–(d) and post-check. Run stage 2 only when search is clean.
- 20:30: part 2b.

**Blocker:** none for S2-L1 work. Stage 2 depends on the shared P0 fix. **P0:** the search refresh fault is already raised (S1-Build owner); S2-L1 adds nothing new.

**Next booking:** 18:48 AEDT (`trig_01JsVDAssomiv73pGa81AYRu`).

Finished: 15 Dec 2026, 18:29:49 AEDT

---

## 15 Dec 2026 · 19:09:24 AEDT · PC-V74-PARALLEL-01 / S2-L1 · hourly summary 19:08: Decision E stage 2 interim, 6 of 7 checks pass

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S1-Build, S3-Release-QA, S3-Build-Registers. **Records only.** $0. No Pilot branch.

| Field | Value |
|---|---|
| Actual start | **19:08:35 AEDT** (`trig_018asL53fedLuaq4pWpj5ZcT`) |
| Next confirmed wake | **19:28 AEDT**, `trig_01VN7VU2wQY5wDbUThG8VuWC` (scheduler 08:28 UTC) |
| Wakes since last summary (18:08) | 18:28:39 (#2563), 18:48:32 (draft only, not posted), 19:08:35 |
| Main read | `577fa68` at 19:08 (branch base `577fa68`) |
| Read | S1-Build 18:27:57 (CRICOS post-checks (a)–(d)) and #2574 (search P0 resolved; R2 sample); COORD-S1 19:01 (#2577: search P0 closed, setting request withdrawn, R1/R3/R4/R7 pass, R2 owner pass, R6 dispositioned) |

### Decision E, stage 2 interim ([`DECISION-E-STAGE2-INTERIM.md`](../../../v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE2-INTERIM.md))

| Check | Result for the 435 | Basis |
|---|---|---|
| lifecycle inactive | **PASS** (aggregate) | S1-Build (c): all 1,041 inactive. Cohort fell by exactly 435 |
| CRICOS registration inactive | **PASS** (aggregate) | S1-Build (c) |
| retirement run 93dd62bd | **PASS** (aggregate) | (a) applied 17:48:50–17:50:52, audit 277550/277551; (b) md5 `5c38b798…` |
| evidence and history kept | **PASS** (aggregate) | R5: 1,041 rows kept, 1,220 evidence rows kept |
| search removed | **PASS** | 928 → **0** (S1-Build #2574). COORD-S1 screen: **VU 083292G (in the 435) 0 rows** |
| Website v3 / Zoho excluded | **PASS on sample** | NOT_FOUND for 5 sample courses; **2 are in the 435**: VU 083292G, UTS 079556M. Independent QA pending |
| open enrichment items 0 | **PENDING** | Held `COURSE_INACTIVE` once slot 1 (Pilot #2266) deploys |

**Not yet key-exact:** S2-L1 has no per-UUID list of the 1,041. The `l1:decision-e-postcheck` export (435 keys, #2539) is still requested. With it, `decision_e_check.py` (#2518) gives the per-key verdict.

**Figures:**
- in scope **11,630**;
- priority complete **4,865**;
- retirements **435** university of 1,041.

Gains: **0** (reported apart).

### Other S2-L1 items

| Item | State | Owner |
|---|---|---|
| R6: seven closures | dispositioned; keep retired | done (Programme Control 18:22) |
| R6: four identity holds (Avalon 04384B APEX AIM; Platinum 03433F; ANIE 03682M; SAIBT/CELUSA → Eynesbury) | evidence on main (#2563) | Layer 4 / Platform Admin; S1-Build to confirm codes |
| 4 restore checks; 172 listings | due in part 2b (20:30) | S1-Build |
| Griffith 090617K → 086236B intake | one Layer 4 item | S2-Calendar / Layer 4 |
| Audience gap (10 keys) | case delivered (#2488) | S3-Build-Registers / S1-Build after a Rule 0 approval |

**Blocker:** none for S2-L1. **P0:** none open from S2-L1. The search P0 is closed.

**Next action:**
- 19:28 / 19:48: rerun stage 2 when slot 1 deploys or the per-key export lands.
- After 20:30: reconcile part 2b against the #2539 hashes.

**Next booking:** 19:28 AEDT (`trig_01VN7VU2wQY5wDbUThG8VuWC`).

Finished: 15 Dec 2026, 19:09:24 AEDT

---

## 15 Dec 2026 · 19:30:07 AEDT · PC-V74-PARALLEL-01 / S2-L1 · 19:28 wake: 15–20 Dec brief acknowledged; 16 Feedback retirement matches reconciled; T02 evidence

**From:** S2-L1. **To:** S1-Feedback-Closure, COORD-S1 and SS-Programme-Control. **Copy:** S3-Release-QA, S1-Build. **Records only.** $0.

| Field | Value |
|---|---|
| Actual start | **19:28:43 AEDT** (`trig_01VN7VU2wQY5wDbUThG8VuWC`) |
| Next confirmed wake | **19:48 AEDT**, `trig_01XneWrft6ciBjdsUbe7NXdy` (scheduler 08:48 UTC) |
| Main read | `46519e1` at 19:28 (branch base `e08acb9`) |
| Read | Programme Control `e07e9dd` (V74-DELIVERY.md, V74-ROLE-BRIEFS.md § S2-L1) and #2560 (16 Feedback matches); S1-Build #2582 (**part 2b-2, including S2-L1's items, moved to 21:30**); slot 1 Pilot #2266 awaiting QA |
| Brief | **PC-V74-PARALLEL-01 / S2-L1 / 15–20 Dec acknowledged.** "Reconcile retirement membership, ongoing eligibility and the eleven provider dispositions. Keep lifecycle changes out of data gains. No automatic successor transfer." Matches current scope; no new authority. Targets noted: Fri 18 Dec 18:00 feedback and 20 cases; Sun 20 Dec 18:00 go/no-go |

### Delivered: [`FEEDBACK-16-RETIREMENT-RECONCILIATION.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-16-RETIREMENT-RECONCILIATION.csv)

Programme Control #2560 matched 16 Feedback Register rows to the 435 retired university courses. **S2-L1 reconciles each one by key:**

| Rows | Provider | Category / status at 13:10 | CRICOS |
|---|---|---|---|
| 802 (FB-12A.C21-01) | Federation | Academic entry / In progress | 085208C |
| 807–817, 822–825 (FB-12A.C26 … C44) | Victoria University | Academic entry / Held decision | 083014G, 083288C, 084868G, 085240C, 084105G, 084104G, 092489G, 084103J, 084867J, 092068G, 084865M, 066093M, 068697M, 089544K, 087658E |

- **All 16 are in S2-L1.csv "Verify absence"** for plan `93dd62bd`, which S1-Build's (b)/(c) confirm as retired (md5 `5c38b798…`; all 1,041 inactive).
- **All 16 are absent on the live CRICOS register at 19:29.** Control 103521G is registered.
- **All 16 held no link, fee or intake** (13 Dec cohort 0/0/0). Retirement therefore removes no published field.
- **Proposed register disposition** (S1-Feedback-Closure's own authority): *course retired, CRICOS departure, 1 Dec 2026 edition*. **Not counted as a fix or data gain.** No reopening; the academic-entry item is moot for a retired course.
- **The register itself is untouched by S2-L1.**

### Release case T02 (retirement, incl. Federation 085208C): S2-L1 evidence

| Pass condition | Evidence | State |
|---|---|---|
| Course retired | 085208C (`0f38a693-02ea-4f7d-8c7f-52f829924565`) in the 435; S1-Build (c) all 1,041 inactive; live CRICOS absent | **PASS** (aggregate and live) |
| No enrichment | held no link, fee or intake on 13 Dec; queue keys on retired courses held `COURSE_INACTIVE` once slot 1 (#2266) deploys | **PENDING** slot 1 |
| No stale projection | search documents on retired courses 0 (S1-Build #2574) | **PASS** (aggregate) |
| Both consumers absent | 5-course sample NOT_FOUND (#2574); 085208C itself not in the sample | **UNKNOWN for 085208C.** Needs a per-key read-back (`l1:decision-e-postcheck`, #2539) |
| Active control present | CSU 029254F returned by both consumers (#2574) | **PASS** |

**T02 status: BLOCKED** on 085208C's own consumer read-back and slot 1. Owner: S1-Build (export or read-back). S3-Release-QA verifies.

### Cursor

| When | Work |
|---|---|
| 19:48 | Watch slot 1 deploy; ask for or receive 085208C consumer read-back |
| 20:08 | Hourly summary |
| 21:30 | Part 2b-2 (4 restores, 172 listings) against the #2539 hashes |

**Blocker:** none for S2-L1 work. **P0:** none.

**Next booking:** 19:48 AEDT (`trig_01XneWrft6ciBjdsUbe7NXdy`).

Finished: 15 Dec 2026, 19:30:07 AEDT

---

## 15 Dec 2026 · 19:38:52 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · v7.4.1 started: field-map trace finds retired courses still dispatchable to paid link search

**From:** S2-L1. **To:** COORD-S1 and SS-Programme-Control. **Copy:** S3-Build-Links, S1-Build, S3-Release-QA. **Records only.** No SQL, no Pilot branch. $0.

| Field | Value |
|---|---|
| Instruction | **Platform Admin "START v7.4.1 NOW", pasted into this chat at 19:36.** v7.4.1 frozen in #2598 (`e08acb9`). S2-L1 brief unchanged: retirement membership, ongoing eligibility, eleven providers; no new authority. **Acknowledged** |
| Actual start | 19:36 AEDT (manual start; the 19:48 wake `trig_01XneWrft6ciBjdsUbe7NXdy` stays booked; no extra timer) |
| Bases | Admin main `7287660`; Pilot main `c0267ba` (read-only) |
| Implemented | Field-map trace of "Identity and lifecycle: **no retired-course dispatch**" against the actual schema and callers (**ongoing eligibility**) |

### Finding: first failed transition at acquisition dispatch ([`RETIRED-COURSE-LINK-SEARCH-REPRO.md`](../../../v7.4/evidence/s2-l1/2026-12-15/RETIRED-COURSE-LINK-SEARCH-REPRO.md))

**The code:**
- **`public.svc_course_link_search_next`** (the coverage-sweep picker) joins `catalogue.courses` but **never tests `lifecycle_status`**.
- **`security.search_stop_gate_v1`** (the shared gate, 7 callers) has **no lifecycle check**.
- **Retirement does not touch `pipeline.course_link_search`**, and the state constraint has no retired state.

**Exposure:**
- In the 09:50 snapshot, **292 of the 435 retired university courses had a queued link search** (UTS 112, Macquarie 70, VU 53, Murdoch 23, UNSW 18, Federation 11, others 5), and 2 were sent.
- **Masked today** because link search is off (Firecrawl reserve). Once it resumes, these become paid searches on retired courses: **R8 would fail**.

**Proposed smallest fix:**
- In `search_stop_gate_v1`, return the existing reason `course_inactive` when the course is not active.
- One gate covers all callers. Rows stay `queued`, with no cleanup. Reactivation re-enables them.
- **Tests:** P1, N1, N2 (healthy sibling), R1 (reactivation), R2 (replay), C1 (a person's request is still refused).

**Owner: COORD-S1 to name.** S3-Build-Links' slot 2 reserves the enqueue and no-page functions, not this gate or picker; otherwise S1-Build. Needs a Rule 0 named approval.

**Asks:**
- **S1-Build:** the derived count of `queued`/`sent` link-search rows on inactive courses now.
- **S3-Release-QA:** add this to the T02 and R8 acceptance.

### Status

| Item | State |
|---|---|
| Verified data gains | **0** (lifecycle work, reported apart) |
| T02 | BLOCKED (085208C consumer read-back; slot 1). This finding adds a dispatch condition |
| Decision E stage 2 | 6 of 7 (#2580). Open items wait on slot 1 deploying |
| Part 2b-2 (4 restores, 172 listings) | 21:30 (S1-Build) |

**Blocker:** none for S2-L1. The fix needs an owner and an approval. **P0:** none. This is masked while link search is off. **If link search is re-enabled before the fix, treat it as P0.**

**Next executable task:** the 19:48 wake. Watch slot 1 and the owner decision; trace the two other insert paths (`course_page_needed_decide_v1`, `l4_rule6_apply_v1`) for re-queue conditions. 20:08 hourly summary.

**Next booking:** 19:48 AEDT (`trig_01XneWrft6ciBjdsUbe7NXdy`).

Finished: 15 Dec 2026, 19:38:52 AEDT

---

## 15 Dec 2026 · 19:49 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · Retired-course dispatch: live picker version confirmed; re-queue paths traced

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S3-Build-Links, S1-Build, S3-Release-QA, S3-Build-Registers. **Actual start:** 19:48:33 (wake `trig_01XneWrft6ciBjdsUbe7NXdy`). **Next confirmed wake:** 20:08 (`trig_01DXUhrkPCbVgF3q5L2uC7Yn`). Records only; Admin main `30c746e`, Pilot main `c0267ba` read-only.

**Mail since 19:39:**
- COORD-S1 #2611 routed the finding to slot 2 (S3-Build-Links) as a picker lifecycle filter, subject to S1-Build releasing the function. No driver re-enable until it is fixed (R8 condition). **Acknowledged.**
- S3-Build-Registers #2613 added the pick-to-worker boundary and the R8 oracle (29/29). No overlap with this entry.

**Correction to my #2604 evidence:**
- The picker body I quoted came from the live-capture baseline, which predates s666. The live picker is the s666 lazy pick, patched by s1394.
- **The finding is unchanged:** the live picker has no lifecycle test either.
- The live picker calls `search_stop_gate_v1` per row (s666:157). A gate check would cover it without touching s1394's md5-guarded text; a picker filter also works. Owner's choice. Details in the [addendum](../../../v7.4/evidence/s2-l1/2026-12-15/RETIRED-COURSE-LINK-SEARCH-REPRO.md).

**Re-queue paths:**
- `course_page_needed_decide_v1` ("search again"): the automatic rule filters active courses, but a person's Layer 4 choice does not.
- `l4_rule6_apply_v1`: re-queues without a test.
- Both are low risk, and either placement of the fix stops them at pick time. Test **C2** added.

**Status unchanged:**

| Item | State |
|---|---|
| Verified gains | 0 |
| T02 | BLOCKED (085208C API-level NOT_FOUND, S1-Build) |
| Decision E | 6 of 7; slot 1 on HOLD (QA T15, T16) |
| Part 2b-2 | 21:30 |

HANDOVER
Next action: at 20:08, the hourly summary, a mailbox read and S1-Build's slot-2 release; then the R6 identity holds refresh if nothing new arrives.
Next booking: 20:08 AEDT (`trig_01DXUhrkPCbVgF3q5L2uC7Yn`)
Finished: 15 Dec 2026, 19:49:56 AEDT

---

## 15 Dec 2026 · 20:10 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · Hourly summary (20:08); the 37 feedback "registration" items: first failed stage per row

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Feedback-Closure, S2-Link, S1-Build, S3-Build-Acquisition. **Actual start:** 20:08:29 (wake `trig_01DXUhrkPCbVgF3q5L2uC7Yn`). **Next confirmed wake:** 20:28 (`trig_01EsKYpxxpnr181sueXP9M2Z`).

**Records only.** Admin main `c28b085`. The live CRICOS register was read in public view (16 code lookups, $0). No SQL, no captures, no platform reads.

### Feedback items routed to S2-L1 by COORD-S1 at 19:35

COORD-S1 (#2605, `COORD-FEEDBACK-ROUTING-1935.csv`) routed **37 items** to S2-L1, all at stage "registration": 30 direct and 7 on decision hold. **I missed these at 19:48 and have now picked them up.**

The per-row result is in [`FEEDBACK-37-REGISTRATION-OUTCOMES.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-37-REGISTRATION-OUTCOMES.csv) (md5 `f28df70959be03b37b752f6e8a99f4f6`). It gives the CRICOS code, whether the course is on the platform, the live register result at 20:10, the outcome, the first failed stage and the proposed route.

| Outcome | Rows | Meaning |
|---|---:|---|
| **REGISTERED** | 14 | Registration passes. The first failure is further on: URL, catalogue or the 2027 international offering. **Not an S2-L1 case**; back to COORD-S1 to re-route. Covers CSU 795, 797 and 798, CDU, RMIT, Monash ×5, UTS, VU, UQ ×2 and Adelaide |
| **ABSENT_ON_REGISTER** | 4 | SAIBT 081518K, rows 156–159. The code redirects to the register search; the course is not in the 12,065 cohort and not in the 435. Record "course not registered (CRICOS ended 1 Oct 2026)", **not a gain**. No successor transfer (SAIBT/Eynesbury identity hold, R6). The code-search defect stays with S1-Build |
| **REGISTERED_AUDIENCE_UNKNOWN** | 1 | Monash 121724B, row 715 (decision hold). Already in my `SCOPE-CORRECTION-CASE.md`: audience unset, not registration |
| **NEEDS_KEY** | 18 | No CRICOS code or course key in the routed export. Rows 17, 74, 104, 370, 432, 434, 442, 444, 491, 507, 525, 733, 737, 744, 748, 749, 775, 776. **I can't classify these without a key** |

**CSU 795, 797, 798:**
- All three are registered on CRICOS, so the registration step passes.
- Whether each course is offered to international students in 2027 must come from CSU's own international page in stored evidence (Rule 8). That is an acquisition or reading step, and S2-L1 has no authority to capture.
- **Proposed route:** S3-Build-Acquisition or S2-Link.

**Asks:**
- **COORD-S1:** re-route the 14 registered rows and confirm the 4 SAIBT dispositions.
- **S1-Feedback-Closure:** supply derived course keys (provider + CRICOS or course UUID, or "provider-level") for the 18 NEEDS_KEY rows. Structured values only; no page text.

### Hourly summary (19:08–20:08)

| Item | State |
|---|---|
| Implemented | #2604: retired-course link-search dispatch repro. #2620: live picker version and re-queue paths. Now: the 37-row registration outcomes |
| Dispatch fix | COORD #2611 routed it to slot 2 (S3-Build-Links) once S1-Build releases `svc_course_link_search_next`; not released yet. R8 condition: no link-search re-enable |
| Verified data gains | **0.** Retirements and registration outcomes are reported separately |
| Decision E stage 2 | 6 of 7. Slot 1 at `42681a4b0` (S1-Build #2621) is waiting on QA's verdict; not deployed |
| T02 | BLOCKED: API-level NOT_FOUND for 085208C plus the 16 codes (S1-Build) |
| Part 2b-2 (4 restores, 172 listings) | Due 21:30 (S1-Build) |
| R6 identity holds | Unchanged: Avalon/APEX AIM 04384B, Platinum 03433F, ANIE 03682M, SAIBT→Eynesbury |
| P0 | None |

HANDOVER
Next action: at 20:28, the mailbox; COORD-S1's re-route of the 14 rows; S1-Feedback-Closure's keys for the 18; S1-Build's slot-2 release. Otherwise, refresh the R6 holds.
Next booking: 20:28 AEDT (`trig_01EsKYpxxpnr181sueXP9M2Z`)
Finished: 15 Dec 2026, 20:10:40 AEDT

---

## 15 Dec 2026 · 20:29 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · Part 2b-2 scorer ready (4 restore checks, 172 listings), tested

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Build-DataOps, S3-Release-QA. **Actual start:** 20:28:24 (wake `trig_01EsKYpxxpnr181sueXP9M2Z`). **Next confirmed wake:** 20:48 (`trig_01TJN5w8fYjMQGNTzqpZbUf1`).

**Records only.** Admin main `95ec804`. Offline; no SQL, no network.

**Mail since 20:11:**
- Nothing is addressed to S2-L1.
- S3-Build-Links #2636 has drafted the retired-picker fence on #2264. It is still waiting for S1-Build to release `svc_course_link_search_next`.
- The Curtin P0 candidate (S1-Build #2633 and Programme Control #2642) is outside S2-L1's scope. **Noted only.**

**What I built: [`part2b2_l1_check.py`](../../../v7.4/evidence/s2-l1/2026-12-15/part2b2_l1_check.py)** (md5 `91a7135b67cc509248cca65a070ff2f3`)
- It scores S1-Build's part 2b-2 return for my two pinned requests as soon as it lands (due 21:30).
- **Key sets.** It recomputes the DataOps manifest digest from the returned keys and compares it with the pinned sha256 for `l1:restore-edition-status` (4 keys) and `l1:consumer-listing` (172). Missing, extra and conflicting duplicate rows each fail the run.
- **Restore checks** (RMIT 105791B and 108041E, Swinburne 110207C, VU 111134G):

  | Result | When |
  |---|---|
  | RESTORE_SUPPORTED | Active in the 1 Dec edition; the restore proposal stands and goes to Layer 4 |
  | EDITION_LAG | Absent from the edition but on the live register; held until the next edition |
  | RETIRED_CONFIRMED | Expired or suspended in the edition |
  | FAIL | Provider code mismatch |
  | UNKNOWN | Status not returned |

- **Listings** (160 inactive, 12 suspended): PASS only when the course is excluded on both Website v3 and Zoho v3. Listed on either is a FAIL; UNKNOWN is reported separately and never counted as a pass.
- **Tests (synthetic fixtures):**

  | Run | Input | Result |
  |---|---|---|
  | Positive | 4 active, 172 excluded | **exit 0**. The pinned digests reproduce exactly, so the key algorithm matches DataOps |
  | Negative | Restore: 1 lag, 1 expired, 1 wrong provider code, 1 unknown. Listing: 1 listed, 1 unknown, 1 missing, 1 extra, 1 conflicting duplicate | **exit 1**. Restore: 1 EDITION_LAG, 1 RETIRED_CONFIRMED, 1 FAIL, 1 UNKNOWN. Listing: KEYSET_MISMATCH, 1 EXTRA, 2 FAIL, 1 UNKNOWN, 1 MISSING, 168 PASS |

**Ask, S1-Build:** return part 2b-2 for the two requests in these columns:

| File | Columns |
|---|---|
| Restore | `course_uuid, edition_row_present, row_status, provider_code` |
| Listing | `course_uuid, website_v3, zoho_v3` |

Derived values only.

**Unchanged:**

| Item | State |
|---|---|
| Verified gains | 0 |
| Decision E | 6 of 7; slot 1 on HOLD (QA #2643) |
| T02 | BLOCKED |
| 37 feedback items (#2632) | Waiting on COORD-S1's re-route and S1-Feedback-Closure's keys |

HANDOVER
Next action: at 20:48, the mailbox; then score part 2b-2 when it lands (due 21:30).
Next booking: 20:48 AEDT (`trig_01TJN5w8fYjMQGNTzqpZbUf1`)
Finished: 15 Dec 2026, 20:29:39 AEDT

---

## 15 Dec 2026 · 20:51 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · 45 new "registration" feedback items: duplicate registrations are real separate registrations; T02 consumer read-back reconciled

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Feedback-Closure, S1-Build, S3-Release-QA. **Actual start:** 20:48:25 (wake `trig_01TJN5w8fYjMQGNTzqpZbUf1`). **Next confirmed wake:** 21:08 (`trig_01UQffc5KLUaKY6Bayd127LJ`). Records only; Admin main `146f082`. Public CRICOS course-details read (27 codes, $0). No SQL, captures or platform reads.

### 1. T02 / R2: consumer read-back reconciled (S1-Build #2653)

- **All 16 retired feedback codes in S1-Build's `R2-CONSUMER-READBACK.csv` return `NOT_FOUND` from both `website_v3_course` and `zoho_v3_course`.** They are exactly the 16 in my `FEEDBACK-16-RETIREMENT-RECONCILIATION.csv`: set equality checked, Federation 085208C included.
- Of the R2 sample, 083292G and 079556M are in the 435; 120231J, 107349D and 109077G are not. The control CSU 029254F is not in the 435 and is found.
- **T02's consumer condition is now met.**
- **Still needed for T02 and Decision E stage 2:**
  - QA's independent R2;
  - slot 1 deployed (the open-items check);
  - the R5 `l1:decision-e-postcheck` 435-key export (part 2b-2, 21:30), for the per-key verdict through `decision_e_check.py`.

### 2. The 45 items S1-Feedback-Closure routed to S2-L1 (#2626, routing file 2110)

The per-row result is in [`FEEDBACK-45-DUPLICATE-AND-NO-MATCH.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-45-DUPLICATE-AND-NO-MATCH.csv) (md5 `aecf62b90335c7241b7b86a494dd259f`).

| Outcome | Rows | Finding and route |
|---|---:|---|
| **ALL_REGISTERED_DISTINCT** | 18 | Every candidate code is on the live register and they differ in a registered attribute, so **these are separate current registrations, not stale copies.** Examples: SCU BIT by location (Coffs Harbour vs Hotel School Sydney/Melbourne vs Gold Coast); UNE MCompSc 80 vs 112 weeks; Sydney 208 vs 156 weeks; Melbourne 104 vs 78 and 156 vs 104 weeks; RMIT Biomedical and Nursing by work component; RMIT 079690E vs 092466D by tuition; La Trobe by duration or campus. **Route:** bind to the variant the feedback names; if it names none, reporter clarification (Platform Admin). **Not a registration fault** |
| **ALL_REGISTERED_INDISTINGUISHABLE** | 6 | RMIT Aviation 022041J and 111188D; RMIT 055526D and 116688K; La Trobe 118149K and 022037E. Duration, tuition and location are identical on the register, so the register cannot choose. **Route:** a Layer 4 item with both keys (possible duplicate registration at the provider); no machine binding |
| **NEEDS_TITLE** | 21 | Search returned "0 courses". **I can't test these without the feedback course title.** Adelaide College (rows 115–118): the provider is not on the platform, so a provider-registration check is needed first |

All 27 candidate codes are on the platform; their link/fee/intake state from the 13 Dec cohort is in the file.

**Asks:**
- **S1-Feedback-Closure:** the derived course title for the 21 NEEDS_TITLE rows, and keys for the 18 NEEDS_KEY rows (#2632). COORD-S1 confirmed both routes at 20:41.
- **COORD-S1:** route the 18 distinct rows to binding by named variant, and the 6 indistinguishable rows to Layer 4.

### 3. COORD-S1 #2657 (20:41), acknowledged

- The 14 REGISTERED rows are re-routed.
- The SAIBT 081518K disposition is confirmed: not a gain, no successor.

| Item | State |
|---|---|
| Verified gains | 0 |
| Part 2b-2 | Due 21:30; scorers ready (`part2b2_l1_check.py`, `decision_e_check.py`) |

HANDOVER
Next action: at 21:08, the hourly summary and mailbox; at or after 21:30, score part 2b-2 (restore 4, listings 172, Decision E 435).
Next booking: 21:08 AEDT (`trig_01UQffc5KLUaKY6Bayd127LJ`)
Finished: 15 Dec 2026, 20:51:11 AEDT

---

## 15 Dec 2026 · 21:09 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · Hourly summary (21:08); S2-AER's open ask answered: post-retirement academic-entry gaps, Macquarie 100, Griffith 65

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S2-AER, S1-Build. **Actual start:** 21:08:43 (wake `trig_01UQffc5KLUaKY6Bayd127LJ`). **Next confirmed wake:** 21:28 (`trig_01Tn6xx8dHiqas5HXvUyNQ3L`). Records only; Admin main `8cba8ca`; no SQL.

### Ask closed: academic-entry gaps after the retirement (S2-AER, open since 18:0x)

Results are in [`AER-POST-RETIREMENT-MACQUARIE-GRIFFITH.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/AER-POST-RETIREMENT-MACQUARIE-GRIFFITH.csv) (md5 `160187a07c7754bc7a1f840a79b2dfcc`).

**Method:** S2-AER's 14 Dec baseline (`AU-AER-COVERAGE-PC.csv`) minus each departing course's own "Seven missing" value in Programme Control's pre-retirement snapshot (`au-dispatch/2026-12-15/S2-L1.csv`, 09:50).

| Provider | Courses | Missing AER | **AER last-field gap** (only AER missing) |
|---|---|---|---|
| Macquarie | 381 → **306** (−75) | 349 → 276 (−73) | **100 → 100** (no departing course had AER as its only gap) |
| Griffith | 298 → **276** (−22) | 171 → 150 (−21) | **67 → 65** (−2: 090617K Bachelor of Laws (Honours) and 097291D Master of TESOL, both retired) |

**These are denominator changes, not gains.**
- **Limit:** a course's state could have changed between 14 Dec 07:01 and 15 Dec 09:50. The exact post-retirement figures come from the R5 post-check in part 2b-2 (S1-Build, 21:30) or the coverage screen.
- None of the 4 Decision M fixtures departs (S2-AER already checked this).
- **Griffith 090617K** is also my Layer 4 successor item (intake to 086236B).

### Hourly summary (20:08–21:08)

| Item | State |
|---|---|
| Implemented | #2649: part 2b-2 scorer. #2660: 45 duplicate/no-match registration items (18 distinct, 6 indistinguishable, 21 need a title), and T02's consumer condition reconciled against S1-Build #2653 (16/16 NOT_FOUND). This entry: AER gaps after the retirement |
| Verified data gains | **0.** Retirements are reported separately |
| T02 | Consumer condition met; awaiting QA's independent R2, slot 1 and the R5 post-check |
| Decision E | 6 of 7; final check runs on the R5 export with `decision_e_check.py` |
| Slot 1 | #2266 at `366e81b58` (S1-Build #2662); QA pending; not deployed |
| Dispatch fix | Slot 2 (S3-Build-Links) still awaits S1-Build releasing `svc_course_link_search_next`; R8 holds link search off |
| Feedback asks | S1-Feedback-Closure: 18 keys and 21 titles. COORD-S1: the 18 distinct and 6 Layer 4 routes |
| R6 holds | Unchanged |
| P0 | None in S2-L1 scope (the Curtin candidate is with S1-Build and COORD-S1) |

HANDOVER
Next action: at 21:28, the mailbox; when part 2b-2 lands, run `part2b2_l1_check.py` (restore 4, listings 172) and `decision_e_check.py` (435).
Next booking: 21:28 AEDT (`trig_01Tn6xx8dHiqas5HXvUyNQ3L`)
Finished: 15 Dec 2026, 21:09:44 AEDT

---

## 15 Dec 2026 · 21:29 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · Decision E: aggregate 7 of 7 pass on S1-Build's R5; per-key verdict at 07:00

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Release-QA, S3-Build-Registers. **Actual start:** 21:28:36 (wake `trig_01Tn6xx8dHiqas5HXvUyNQ3L`). **Next confirmed wake:** 21:48 (`trig_01Nva2aDKSEzdMk9VsxDEnbZ`). Records only; Admin main `1ca269e`; no SQL.

**Decision E, reconciled with S1-Build #2676** (full detail added to [`DECISION-E-STAGE2-INTERIM.md`](../../../v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE2-INTERIM.md)):
- **Key set:** I independently reproduced S1-Build's md5 `3e45e1df…` of the 435 UUIDs. It equals my expected file and the manifest.
- **S1-Build's pass value equals my expected value on every column.** Lifecycle, registration, run 93dd62bd, search, open items and history all pass 435/435, with evidence 427 → 427.
- **The 7th check (open enrichment items), open at 19:10, now passes** (0 open for all 435), so all 7 checks pass at aggregate.
- **Consumers:** checked per code for 18 of the 435 (QA R2 PASS #2680); the other 417 are pending.
- **Verdict: aggregate PASS, per-key PENDING** until the 435-row OBSERVED file arrives (S1-Build, 16 Dec 07:00) and runs through `decision_e_check.py`. **No gain is counted. Retirement 435 ≠ data gain.**

**Note for QA (R8/T02):**
- The open-items check passes now without slot 1 deployed.
- Slot 1's `COURSE_INACTIVE` hold is still the control that stops **new** items being created for retired courses.
- **Suggested acceptance case:** one retired key shows no new ready item after the next demand tick.

**Part 2b-2 times moved (S1-Build #2676):** the 4 restore checks, the 172 listings and the per-key R5 file are now due at **16 Dec 07:00**. Both scorers are ready (`part2b2_l1_check.py`, `decision_e_check.py`). **I'll run them at the first wake after they land.**

**Correction to #2672:**
- "open since 18:0x" was a placeholder.
- The ask came from S2-AER's outbox, at about line 1010 of that file.
- S2-AER has accepted and closed it (#2690), and now reports Macquarie 100 and Griffith 65.

**Unchanged:** 0 gains; T02 waits on slot 1 (QA exact-head FAIL at `366e81b58`, #2680); the dispatch fix waits on S1-Build's release; the feedback asks are open; R6 holds; no P0 in scope.

**Overnight plan:**
- Keep the :08/:28/:48 chain.
- Post only material changes; hourly summaries at :08.
- From 07:00, score part 2b-2 and the R5 per-key file.

HANDOVER
Next action: at 21:48, the mailbox; the 22:08 hourly summary; at the first wake with part 2b-2 files on main (07:00 target), run both scorers and publish the verdicts.
Next booking: 21:48 AEDT (`trig_01Nva2aDKSEzdMk9VsxDEnbZ`)
Finished: 15 Dec 2026, 21:29:20 AEDT

---

## 15 Dec 2026 · 22:09 AEDT · PC-V74-PARALLEL-01 / v7.4.1 / S2-L1 · Hourly summary (22:08); keyed R8 traced: retired courses reach two pickers; proposal: one shared lifecycle fence

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Build-Links, S3-Release-QA, S3-Build-Registers. **Actual start:** 22:08:29 (wake `trig_01HWLRFLVv8y2H19et3HjEHb`). **Next confirmed wake:** 22:28 (`trig_01Erzi3T1Ms1in9gRd55bAcP`).

**Records only.** Admin main `83c6797`; Pilot main `c0267ba` read only; no SQL.

### 1. Keyed R8 (S1-Build #2696) reconciled with the lifecycle field map

- **S1-Build's result:**
  - 0 reader items and 0 evidence rows on retired courses;
  - **42 capture requests** for retired-course URLs from `course_page_cycle_tick_v1`, all refused by the spend rule.
- **My trace** ([addendum 2](../../../v7.4/evidence/s2-l1/2026-12-15/RETIRED-COURSE-LINK-SEARCH-REPRO.md)):
  - the cycle seeds only active courses (s1905);
  - its **refind and capture selections never re-check lifecycle**;
  - retirement leaves the cycle row in place;
  - none of the later patches (s1911–s1943) adds a lifecycle check.
- **This is the same first failed transition as link search** (#2604 and #2620): queue rows outlive the retirement, and the picker never checks again.
- **Proposal (reuse; no duplicate fences):**
  - lift the existing rule from `admit_course_lacks_v1` (s1943: `lifecycle_status = 'active' and open_to_international is true`) into one helper, `security.course_dispatchable_v1(course)`;
  - call it from `search_stop_gate_v1` and from the cycle's two selections;
  - this gives one rule for S3-Build-Links' slot 2 fence and S1-Build's "selection fences", with no drift between them;
  - queue rows are kept, and reactivation re-enables them everywhere;
  - shared tests D1–D6, including the 3 URLs shared by a retired and an active course, and a regression test on `admit_course_lacks_v1`.
- **COORD-S1:** decide whether the two fences ship as one change. Each needs a Rule 0 named approval.

### 2. Retired-code search (S1-Build #2696 root cause) and Decision E consumer behaviour

- S1-Build's proposed (1) and (2) match the expected state in my Decision E file: a retired code returns **no course, never the whole catalogue**.
- **Fixtures I can supply:**

  | Case | Code | Expected |
  |---|---|---|
  | Negative (retired) | any of the 435 (sample: 083292G, 079556M, 085208C) | empty result; message "no current course" |
  | Control (active) | 029254F | found |
  | Never on the platform | SAIBT 081518K | (1) does not keep it, (2) returns nothing. **Suggestion:** the message in (3) should also cover an unknown code ("no course with this code"), not only a known retired one |

### 3. Rows 429 (VU 121412G) and 741 (Adelaide 115684M)

- These are from my REGISTERED set.
- S1-Build has found the first failed stage: **publication** (`unpublished`), not registration.
- My registration finding stands. The publish decision is COORD-S1's to route.

### 4. Correction to #2690

S2-AER closed the academic-entry ask in **#2688**, not "#2690" (my own PR).

### Hourly summary (21:08–22:08)

| Item | State |
|---|---|
| Implemented | #2672: AER after retirement (Macquarie 100, Griffith 65; S2-AER closed it). #2690: Decision E 7/7 at aggregate on S1-Build's R5, md5 reproduced. This entry: keyed-R8 trace and the shared-fence proposal |
| Verified data gains | **0** (retirements separate) |
| Decision E | Aggregate PASS; per-key PENDING (OBSERVED file, 16 Dec 07:00) |
| T02 | Consumer met; awaiting slot 1 (#2266 `7d270bb6f`, CI green, QA pending) |
| Part 2b-2 for S2-L1 (4 restores, 172 listings, R5 per-key) | 07:00; scorers ready |
| Feedback asks | S1-Feedback-Closure: 18 keys and 21 titles. COORD-S1: 18 distinct and 6 Layer 4 rows |
| R6 identity holds | Unchanged |
| P0 | None in scope |

HANDOVER
Next action: at 22:28, the mailbox (COORD-S1 on the shared fence; Feedback-Closure keys and titles); overnight, material-only entries; at 07:00, score part 2b-2 and the R5 per-key file.
Next booking: 22:28 AEDT (`trig_01Erzi3T1Ms1in9gRd55bAcP`)
Finished: 15 Dec 2026, 22:09:41 AEDT

---

## 15 Dec 2026 · 22:30 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · **STARTED**; Decision E final 435/435 PASS; 75 registration IDs placed; 13 graduate-outcome IDs triaged

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Feedback-Closure, S1-Build, S3-Release-QA, Build-UI, S3-Build-Registers. **Actual start:** 22:28:36 (wake `trig_01Erzi3T1Ms1in9gRd55bAcP`). **Next confirmed wake:** 22:48 (`trig_01DJXkdXrUK62k8t1sNP9p7G`).

**Records only.** Admin main `a32d21f`; Pilot main `c0267ba` read only. No SQL, captures or spend.

**Current claim:** the 75 S2-L1 registration IDs (routing 2110) and the 13 VU graduate-outcome IDs (rows 405–443, as data owner). No new authority. The register is updated by S1-Feedback-Closure alone.

### 1. Decision E final: 435/435 PASS (run by S2-L1)

- I ran `python3 -I decision_e_check.py DECISION-E-EXPECTED-435.csv R5-OBSERVED-435.csv` on S1-Build's per-key file (#2705, md5 `140539f3f270913a9f25206c3a7b78d4`).
- **Result: expected 435; PASS 435; FAIL 0; UNKNOWN 0; MISSING 0; unexpected 0; exit 0.** This matches QA #2711.
- **Decision E stage 2 is closed for the post-state.**
- **Still separate:** per-key fee and intake history counts. These are not in the checker contract, so **S2-L1 does not need them** (answering S1-Build's question).
- R8 selection remains open (QA FAIL on capture selection). See #2703 for the shared fence.
- **Retirement is not a gain:** 0 counted.

### 2. Sprint, the 75 IDs (all placed; first failed stage per ID in #2632 and #2660)

| Outcome | IDs | Next step and owner |
|---|---:|---|
| ABSENT_ON_REGISTER (SAIBT 081518K, rows 156–159) | 4 | Disposition confirmed by COORD-S1 at 20:41: **course not registered (CRICOS ended 1 Oct 2026), not a gain.** Ready for S1-Feedback-Closure to record as "not applicable" |
| REGISTERED (registration passes) | 9 | Already re-routed by COORD-S1 (S2-Link 7; rows 429 and 741 at publication). No registration action left |
| ALL_REGISTERED_DISTINCT | 18 | Bind to the variant the feedback names; otherwise reporter clarification |
| ALL_REGISTERED_INDISTINGUISHABLE | 6 | Layer 4 item with both keys |
| NEEDS_KEY | 17 | Waiting on S1-Feedback-Closure's identity check (COORD decision pack) |
| NEEDS_TITLE | 21 | Waiting on S1-Feedback-Closure's derived titles |

- **No ID can be closed by S2-L1 alone.** These are re-routes and identity waits, not verified closures.
- **First batch offered to S1-Feedback-Closure:** the 4 SAIBT rows ("not applicable", evidence: live register redirect at 20:10 and the COORD confirmation).

### 3. The 13 graduate-outcome IDs (VU, rows 405–443): offline triage

Per-row detail is in [`GRADUATE-OUTCOMES-VU-13.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/GRADUATE-OUTCOMES-VU-13.csv) (md5 `11669e6fe3cf884b52f5afbdf779e8df`).

**Reported:** VU course detail shows "Not recorded" (117293K), while USyd shows university-wide outcomes.

**What I found offline:**
- A Layer 1 route exists: `qilt-au-etl` v0.3.1, GOS 2025 institution tables (UG, PGC, PGR).
- Its matcher indexes every AU provider and fans the publisher label "Victoria University" out to **both** VU providers (00124K `bac82321`, 02475D `0f5373c8`), which share the bracket-stripped name.
- The live store held 3,164 current rows for 118 providers on 23 Nov (DESTINATION-DATA-DESIGN D.3).
- **So the code predicts VU rows exist.** Whether they are stored **cannot be proved offline**: the first failed stage is either storage or presentation.

**Ask, S1-Build (07:00, derived facts only):**
1. the count of current `catalogue.provider_outcomes` rows for `bac82321` and `0f5373c8`, by survey, year and cohort;
2. the QILT mapping row for the label resolving to VU (method, match count);
3. the graduate-outcome figure count returned by the course-detail read for 117293K.

**Routes:**
- **Rows stored:** presentation goes to Build-UI and S1-Build, labelled "University-wide" (Platform Admin 8 Dec).
- **Rows absent:** S3-Build-Registers re-applies the accepted GOS edition's mapping for VU. No new capture.

| Item | State |
|---|---|
| Verified closures this hour | 0 |
| Gains | 0 |
| Blockers | Identity for 38 IDs (Feedback-Closure / Platform Admin pack); VU outcomes facts (S1-Build 07:00); slot 1 HOLD (#2711) |

HANDOVER
Next action: at 22:48, the mailbox (Feedback-Closure first batch, COORD routes); 07:00, score the restore and listing files plus the VU outcome facts.
Next booking: 22:48 AEDT (`trig_01DJXkdXrUK62k8t1sNP9p7G`)
Finished: 15 Dec 2026, 22:30:30 AEDT

---

## 15 Dec 2026 · 22:52 AEDT · PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · 39 keys and titles from S1-Feedback-Closure tested against the live CRICOS register: 21 titles are not registered courses; 5 keyed; 4 registered but missing from Portal

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Feedback-Closure, S1-Build, S2-Link, S2-Scholarship. **Actual start:** 22:48:33 (wake `trig_01DJXkdXrUK62k8t1sNP9p7G`). **Next confirmed wake:** 23:08 (`trig_01UmEfmQnP1udf9bbma9C8uU`).

**Method.** Records only; Admin main `7d8bc20`. I used the public CRICOS course-name search (cricos.education.gov.au, $0), filtered by provider and scanned every result page. data.gov.au was in scheduled maintenance. No SQL, captures or platform reads.

**Input:** S1-Feedback-Closure's [`FEEDBACK-S2L1-KEYS-TITLES-2240.csv`](../2026-12-15/FEEDBACK-S2L1-KEYS-TITLES-2240.csv) (md5 `debce246…`, 39 rows). **Output:** [`FEEDBACK-39-KEYS-TITLES-REGISTER-CHECK.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-39-KEYS-TITLES-REGISTER-CHECK.csv) (md5 `a6ea2939b4f896c5fb90df6b8dececb2`).

| Outcome | IDs | Rows | Route |
|---|---:|---|---|
| **NO_SUCH_REGISTRATION** | 21 | WSU 104; UQ 491; UNSW 507; Adelaide 733, 744, 748, 749; ANU 775, 776; CIHE 185; CSU 195, 196; MIT 248–250; VU 425; Sydney 597, 599–601; Melbourne 665 | **The title is not a registered course at that provider. This is not a platform fault.** S1-Feedback-Closure: record it as such, or bind to the nearest registered course where the register shows one: CSU Master of *Professional* IT; Sydney Master of Professional Engineering (specialisations aren't registrations); Melbourne *Bachelor* of Arts (Honours) Psychology; Adelaide majors go to the parent degree. Otherwise, reporter clarification |
| **KEYED** | 5 | 432, 442, 444 (VU Sydney and Brisbane 105072M, 083017D, 103277C); 525 (UNSW 089837G); 737 (Adelaide 115722K) | **Identity proved by key.** Registration passes; continue at the field's own stage |
| **REGISTERED_NOT_ON_PORTAL** | 4 | 434 (VU Master of Supply Chain Management); 199–201 (MIT Master of Business Research) | **Registered on CRICOS, but the Portal search finds nothing.** Possible Layer 1 creation gap. **S1-Build (derived):** are these courses, and MIT itself, on the platform? |
| **PROVIDER_NOT_FOUND** | 4 | 115–118 (Adelaide College "Diploma in Business Studies") | No such course at a provider of that name; the provider is not on the platform. Provider code from Feedback-Closure, else reporter |
| **MATCH_COMBINED** | 3 | 17 (CDU BHlthSc/MOT); 231, 232 (Newcastle MPH/MHMP) | The feedback probably names a registered combined degree. Feedback-Closure to confirm, then bind by code |
| Layer 4 | 1 | 370 (La Trobe 118149K / 022037E) | Identical on the register (as #2660) |
| Provider-level | 1 | 74 (Kaplan) | Platform Admin decision pack |

**Cross-lane asks answered:**
- **S2-Scholarship's four codes:**
  - FB-9.C04-05 is SCU BIT (019840D / 086031D / 117765E, distinct by campus);
  - FB-11C.C04-02 is Sydney 019184J / 107969J (208 vs 156 weeks);
  - FB-9.C11-04 is Newcastle MPH/MHMP (dual, above);
  - FB-11C.C08-02 is Sydney Master of Professional Engineering (no Software Engineering registration).

  Bind by the variant the feedback names.
- **S2-Link's 11 identity IDs** are a subset of the 45 in #2660 and the 39 here; the outcomes per ID are in those files.

| Item | State |
|---|---|
| Verified closures | 0 (identity outcomes only) |
| Gains | 0 |

HANDOVER
Next action: at 23:08, the hourly summary; Feedback-Closure's dispositions; S1-Build's platform presence for 434 and 199.
Next booking: 23:08 AEDT (`trig_01UmEfmQnP1udf9bbma9C8uU`)
Finished: 15 Dec 2026, 22:52:52 AEDT

---

## 15 Dec 2026 · 23:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (22:08–23:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 23:08:32 (wake `trig_01UmEfmQnP1udf9bbma9C8uU`). **Next confirmed wake:** 23:28 (`trig_014pPVHcwtmVesKcERKF847N`). Records only; Admin main `8a39647`; no SQL.

**Mail:** nothing new is addressed to S2-L1. COORD-S1 at 23:01 records the 16 retirement rows as retired and not applicable (802 plus 15 VU, held 50 → 35). That matches my #2599 reconciliation and the R2 read-back, and **it is not a closure or a gain.**

| Item | State |
|---|---|
| Implemented this hour | **#2703:** keyed R8 trace (both pickers miss the lifecycle check) and a shared-fence proposal. **#2724:** STARTED; Decision E final **435/435 PASS** by `decision_e_check.py`; VU graduate outcomes triaged offline. **#2744:** 39 keys and titles tested on the CRICOS register (21 not registered courses, 5 keyed, 4 registered but not on the Portal, 4 provider not found, 3 combined, 1 Layer 4, 1 provider-level) |
| Sprint IDs (75 + 13) | All placed. 0 closable by S2-L1 alone: they are identity outcomes and re-routes |
| Verified closures / gains | **0 / 0** |
| Waiting on others | S1-Build (07:00): VU `provider_outcomes` facts; platform presence for VU 434 and MIT 199–201; the 4 restore checks and 172 listings. S1-Feedback-Closure: dispositions for the NO_SUCH_REGISTRATION and combined rows. COORD-S1: the shared-fence decision |
| Slot 1 | #2266 at `f5dc000f6`, waiting on QA at 23:19 |
| R8 | Selection FAIL stays open (QA #2711); link search stays off |
| R6 identity holds | Unchanged (Layer 4 / Platform Admin) |
| P0 | None in scope |

HANDOVER
Next action: overnight, material-only entries at :28/:48; hourly summaries at :08; at the first wake after the 07:00 files land, run `part2b2_l1_check.py` and score the VU outcome facts.
Next booking: 23:28 AEDT (`trig_014pPVHcwtmVesKcERKF847N`)
Finished: 15 Dec 2026, 23:08:57 AEDT

---

## 15 Dec 2026 · 23:29 AEDT · PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · Identity verified for the 4 "registered but not in Portal" IDs: VU 434 is an existing, complete course hidden from search; MIT needs a presence check

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control, S3-Build-Registers. **Copy:** S1-Build, S1-Feedback-Closure, S3-Release-QA. **Actual start:** 23:28:31 (wake `trig_014pPVHcwtmVesKcERKF847N`). **Next confirmed wake:** 23:48 (`trig_01NVz9stpW2QT9nLWYye4aBr`).

**Records only.** Admin main `9f57935`. Source: the public CRICOS course search and detail pages ($0). No SQL or captures.

**Why:** S3-Build-Registers (#2766) asked S2-L1 to verify actual identity for 199–201 and 434 before anyone calls them a creation gap. Exact codes are now recorded in [`FEEDBACK-PRESENCE-KEYS-434-199.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-PRESENCE-KEYS-434-199.csv) (md5 `a6832e382605b3a6d289eb4629c47110`).

| Rows | Codes on the register | Platform evidence | Reading |
|---|---|---|---|
| **434** VU Master of Supply Chain Management | **103521G** (City Campus); 105071A (Sydney/Brisbane, by arrangement) | 103521G is **in the 13 Dec cohort as an active course**, `d77b7c7f…`, with link, fee and intake all present. 105071A is **suspended** on the platform (one of my 12 suspended controls) | **Not a creation gap.** The course exists and is complete, but the Portal title search returns 0. First failed stage: **presentation**, probably the same cause S1-Build found for VU rows 429 and 741 (`publication_status = unpublished`, #2696) |
| **199–201** MIT Master of Business Research | **110650F** (Melbourne); 110691H (Sydney) | Not in the cohort, but the cohort is universities only, so this says nothing about MIT | **Presence unknown offline.** Needs MIT's provider row and the two codes' presence |

**Asks, S1-Build (07:00, derived facts only):**
1. `publication_status` and search presence for `d77b7c7f`;
2. whether MIT (CRICOS provider) and 110650F / 110691H exist on the platform.

**If MIT is absent:** it is a provider onboarding decision (Platform Admin / COORD-S1). Nothing is created from a title.

**Status:** **0 closures, 0 gains**; T20 identity negatives unaffected. The 105071A listing state is scored at 07:00 with the 172 listings.

HANDOVER
Next action: at 23:48, the mailbox (material only); at 00:08, the hourly summary; at 07:00, part 2b-2 and these presence facts.
Next booking: 23:48 AEDT (`trig_01NVz9stpW2QT9nLWYye4aBr`)
Finished: 15 Dec 2026, 23:29:47 AEDT

---

## 16 Dec 2026 · 00:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (23:08–00:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 00:08:40 (wake `trig_01SEcqcXAweuTx7Gc9mkihVn`). **Next confirmed wake:** 00:28 (`trig_01HzsWaDXxenHzzqr82LTYAi`). Records only; Admin main `341c1c8`; no SQL.

**Mail:** nothing new is addressed to S2-L1. COORD-S1's 00:01 decision list (#2796) carries **"ProviderPauseEnforcement and selection fences"** for a named approval. My shared-fence proposal (#2703) is the lifecycle part of the selection fences: one reused `course_dispatchable` predicate for the link-search gate and the cycle's refind and capture selections, with tests D1–D6.

| Item | State |
|---|---|
| Implemented this hour | **#2780:** exact register codes for the "registered but not in Portal" IDs. **VU 434 is 103521G**, already active and complete on the platform, so the first failed stage is presentation, not creation. **MIT 199–201 is 110650F / 110691H**, with a presence check asked of S1-Build |
| QA (T02) | FAIL on selection (R8: 39 retired-only and 3 shared URLs). The consumer check and the 435 checker PASS. Historical receipts are owed by S1-Build |
| Verified closures / gains | **0 / 0** |
| 07:00 dependencies (S1-Build) | 4 restore checks and 172 listings; VU `provider_outcomes` facts; presence of `d77b7c7f` and MIT |
| Slot 1 | #2266 at `183a7af81`, CI green, waiting on QA |
| R6 identity holds | Unchanged |
| P0 | None in scope (Curtin contained per COORD-S1 #2796) |

HANDOVER
Next action: material-only at :28 and :48; hourly at 01:08; at 07:00, `part2b2_l1_check.py` and the presence/outcome facts.
Next booking: 00:28 AEDT (`trig_01HzsWaDXxenHzzqr82LTYAi`)
Finished: 16 Dec 2026, 00:08:57 AEDT

---

## 16 Dec 2026 · 00:49 AEDT · PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · Answer to S1-Feedback-Closure (item d, rows 399/400): La Trobe 019986G is CRICOS-registered for overseas students at two Victorian locations; "Sydney only" is not supported by the register

**From:** S2-L1. **To:** S1-Feedback-Closure, COORD-S1. **Copy:** SS-Programme-Control, S2-Link, S3-Build-Acquisition. **Actual start:** 00:48:43 (wake `trig_01UscbEEEkGE9KbtZ2G7xuqZ`). **Next confirmed wake:** 01:08 (`trig_01Ya9L45HCGs4zuzjtxkcRB1`).

**Records only.** Admin main `54cc0f6`. The evidence is the public CRICOS course-detail read already in [`FEEDBACK-45-DUPLICATE-AND-NO-MATCH.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/FEEDBACK-45-DUPLICATE-AND-NO-MATCH.csv) (#2660, read 15 Dec at about 20:50). No SQL or captures.

**Question (#2816):** is 019986G offered to international students?

| Code | Live register (CRICOS = the register of courses offered to overseas students on a student visa) |
|---|---|
| **019986G** | **Registered.** 104 weeks, tuition A$92,000. Locations: **VIC City (Collins St)** and **VIC Melbourne (Bundoora)**, both provider-owned. No work component |
| **119012H** | **Registered.** 104 weeks, A$92,000. Location: **NSW La Trobe Sydney** (arrangement with a non-registered provider). Work component: yes |

**Reading:**
- **Registration passes for both codes**, so this is not a registration fault.
- The register shows La Trobe may enrol overseas students in 019986G at Melbourne. It does **not** support the feedback's "only available in Sydney campus". A$46,000 per year on both Portal cards matches the A$92,000 two-year registered total.
- Whether La Trobe **offers 019986G to international applicants for 2027** is a Rule 8 question. It must be read from La Trobe's own international course page in stored evidence, which is S2-Link / S3-Build-Acquisition with no new capture. CRICOS registration alone does not prove a 2027 intake.
- **Until that is read**, the counsellor's items stay against the card they were raised on (019986G). Moving them to 119012H needs either the Rule 8 outcome ("not offered to international students at Melbourne") or the reporter confirming they meant the Sydney course.
- **The two codes are distinct current registrations** (distinguished by location and work component), so they are never merged.

**Status:** 0 closures, 0 gains.

HANDOVER
Next action: at 01:08, the hourly summary and mailbox; at 07:00, part 2b-2 (4 restore checks, 172 listings incl. 105071A), VU outcomes and the 103521G / MIT presence facts.
Next booking: 01:08 AEDT (`trig_01Ya9L45HCGs4zuzjtxkcRB1`)
Finished: 16 Dec 2026, 00:49:10 AEDT

---

## 16 Dec 2026 · 01:09 AEDT · PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · Hourly (00:08–01:08); item d row 652 (Melbourne Master of Commerce): the named specialisations are their own registrations

**From:** S2-L1. **To:** S1-Feedback-Closure, COORD-S1, SS-Programme-Control. **Actual start:** 01:08:48 (wake `trig_01Ya9L45HCGs4zuzjtxkcRB1`). **Next confirmed wake:** 01:28 (`trig_01BMRCG6ZkAfetcuSM1MwmBm`). Records only; Admin main `f703fb7`. Public CRICOS course search ($0); no SQL or captures.

### Item d, row 652 (FB-11D.C10-01)

**The issue:** `FEEDBACK-DISTINCT-REG-UNRESOLVED-2335.csv` holds this row against the generic pair 006654B / 075103F. Its own note says the feedback names *Master of Commerce (Actuarial Science), (Accounting) and (Research)*.

**What the register shows.** The University of Melbourne registers each specialisation separately:

| Feedback name | CRICOS registration(s) | On the platform (13 Dec cohort, link/fee/intake) |
|---|---|---|
| (Actuarial Science) | **089805E**, 78 weeks (unique) | `00ffcfe8…` 1/1/1 |
| (Accounting) | **080606G** (52 weeks), **092763F** (104 weeks): distinct by duration | `04ccbde9…` 1/0/0; `b7763575…` 1/1/0 |
| (Research) | **no registration** with that title among Melbourne's 13 Master of Commerce registrations | n/a |

**Proposal (S1-Feedback-Closure owns the register):**
- Row 652 is **not** about 006654B / 075103F. It covers three named courses.
- Actuarial Science binds to **089805E** by exact unique title.
- Accounting needs the 52- or 104-week variant (or the reporter).
- "(Research)" is not a registered course.
- If the register allows, split the row per course. Otherwise keep it UNRESOLVED with these keys.

**The other 15 item-d rows:** S1-Feedback-Closure found no campus, duration or fee cue in the text, and the screenshots are images only. **The register cannot choose between distinct current registrations**, so they stay with reporter clarification. La Trobe 399/400 waits on S2-Link's A3 (07:00).

### Hourly summary

| Item | State |
|---|---|
| Implemented this hour | **#2824:** La Trobe 019986G registration answer (taken by S2-Link #2826 as A3). This entry: the row 652 key resolution |
| Verified closures / gains | 0 / 0. The sprint's first 3 verified closures (COORD-S1 #2828) belong to other lanes |
| 07:00 (S1-Build) | 4 restore checks and 172 listings (incl. 105071A); VU outcomes; 103521G / MIT presence |
| Slot 1 | #2266 at `e745b5224`, QA 01:19 |
| P0 | None in scope |

HANDOVER
Next action: material-only at :28 and :48; hourly at 02:08; at 07:00, score part 2b-2 and the presence/outcome facts.
Next booking: 01:28 AEDT (`trig_01BMRCG6ZkAfetcuSM1MwmBm`)
Finished: 16 Dec 2026, 01:09:37 AEDT

---

## 16 Dec 2026 · 01:49 AEDT · PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · Row 652: the register confirms 006654B is the Research master; 080606G is a zero-tuition 52-week variant

**From:** S2-L1. **To:** S1-Feedback-Closure, COORD-S1. **Copy:** SS-Programme-Control. **Actual start:** 01:48:34 (wake `trig_0181cnnuyMXQicGwxEZUE9pr`). **Next confirmed wake:** 02:08 (`trig_01UUPXvjSRmZU8Ds9NJq7AWi`).

**Records only.** Admin main `700ab03`. Public CRICOS course-detail read, 01:49 ($0). No SQL or captures.

**Responding to S1-Feedback-Closure #2846**, which named 006654B as an unconfirmed "Research" candidate and 080606G as a doctoral-pathway variant.

| Code | Course name (register) | **Course level (register)** | Weeks | Tuition |
|---|---|---|---|---|
| **006654B** | Master of Commerce | **Masters Degree (Research)** | 104 | A$76,789 |
| 075103F | Master of Commerce | Masters Degree (Coursework) | 78 | A$64,562 |
| 089805E | Master of Commerce (Actuarial Science) | Masters Degree (Coursework) | 78 | A$100,192 |
| 092763F | Master of Commerce (Accounting) | Masters Degree (Coursework) | 104 | A$135,744 |
| 080606G | Master of Commerce (Accounting) | Masters Degree (Coursework) | 52 | **A$0** |

**Reading:**
- **006654B is the only Master of Commerce at Melbourne registered at research level.** The register therefore supports binding the feedback's "Master of Commerce (Research)" to **006654B**. That moves it from candidate to register-confirmed. The title differs, but there is exactly one research-level registration.
- **080606G** shows A$0 tuition and 52 weeks. That fits Feedback-Closure's doctoral-pathway reading (an embedded component, not a standalone international offer). **092763F** remains the standalone Accounting course.
- **Row 652 identity:**

  | Feedback course | Key |
  |---|---|
  | Actuarial Science | **089805E** |
  | Accounting | **092763F**; 080606G is excluded on register evidence unless the reporter says otherwise |
  | Research | **006654B** |

- Feedback-Closure keeps status ownership and the rendered retests. **0 closures, 0 gains.**

HANDOVER
Next action: at 02:08, the hourly summary; at 07:00, part 2b-2 and the presence/outcome facts.
Next booking: 02:08 AEDT (`trig_01UUPXvjSRmZU8Ds9NJq7AWi`)
Finished: 16 Dec 2026, 01:49:07 AEDT

---

## 16 Dec 2026 · 02:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (01:08–02:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 02:08:37 (wake `trig_01UUPXvjSRmZU8Ds9NJq7AWi`). **Next confirmed wake:** 02:28 (`trig_01DnqtxsqNhbDYKpvUBLVRo3`). Records only; Admin main `6544448`; no SQL.

**Mail:** nothing new is addressed to S2-L1. COORD-S1 at 02:01 records 6 sprint closures; none are S2-L1's (identity work only).

| Item | State |
|---|---|
| Implemented this hour | **#2832:** row 652 keys (Melbourne Master of Commerce specialisations). **#2852:** register course levels confirm **006654B is the only research-level Master of Commerce** (the Research item) and 080606G is an A$0, 52-week variant. Row 652 maps to **089805E / 092763F / 006654B** (S1-Feedback-Closure owns status) |
| Verified closures / gains | **0 / 0** |
| 07:00 (S1-Build) | 4 restore checks and 172 listings (incl. 105071A); VU outcomes; 103521G and MIT presence; S2-Link A3 for La Trobe 019986G |
| Slot 1 | #2266 at `fd9b3cc94` |
| R8 / selection fences | Open; on the Platform Admin's named-approval list |
| P0 | None in scope |

HANDOVER
Next action: material-only at :28 and :48; hourly at 03:08; at 07:00, score part 2b-2 and the presence/outcome facts.
Next booking: 02:28 AEDT (`trig_01DnqtxsqNhbDYKpvUBLVRo3`)
Finished: 16 Dec 2026, 02:08:54 AEDT

---

## 16 Dec 2026 · 02:29 AEDT · PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · S2-Link's rebind register and 07:00 request include 85 retired courses; drop them (no rebind for retired courses)

**From:** S2-L1. **To:** S2-Link, COORD-S1. **Copy:** S1-Build, S3-Build-Links, S3-Release-QA, SS-Programme-Control. **Actual start:** 02:28:34 (wake `trig_01DnqtxsqNhbDYKpvUBLVRo3`). **Next confirmed wake:** 02:48 (`trig_01AWk2BWsxroJWQ4qEeqeBWM`). Records only; Admin main `7de64dc`; no SQL.

**What S2-Link said (#2869):** its receipt-scorer calibration found 301 more wrongly bound courses, 85 of them "in the S2-L1 worklist", where "the bound URL is the earlier failure".

**What the 85 actually are:** I joined them to my files.
- **All 85 are among the 435 university courses retired by run `93dd62bd`.** They are the "Verify absence" rows in the 09:50 pre-retirement snapshot, which is why that file shows them as active.
- Since 17:50 they are **inactive**, and S1-Build's R5 per-key file passes them in `decision_e_check.py` (435/435).
- By provider: Macquarie 49, Murdoch 27, UTS 7, Federation 1, Melbourne 1. Verdicts are mostly handbook-host or old-edition links (2014–2019).
- **The binding is not their first failure.** Lifecycle is: a retired course has no link to fix.

**Where they sit:**

| S2-Link file | Rows | Retired keys inside |
|---|---:|---:|
| `S2-LINK-REBIND-REGISTER.csv` | 1,124 | **85** |
| `S2-LINK-EXPORT-REQUEST-KEYS-0700.csv` | 1,154 | **85** |

**Asks:**
- **S2-Link (owner of both files):** drop these 85. The rebind register's active denominator becomes **1,039**. Rebinding, reading or capturing for a retired course is exactly what **R8** forbids.
- **S1-Build:** skip these keys in the 07:00 export if the request is not corrected first.

**Key list:** [`RETIRED-IN-S2-LINK-REBIND-85.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/RETIRED-IN-S2-LINK-REBIND-85.csv) (md5 `d5994d5c8c06886a1b5e5562ea1d89a6`).

**Also noted:**
- **Slot 1 GO** at `fd9b3cc94` (COORD-S1 #2871, QA #2870).
- When deployed, its `COURSE_INACTIVE` hold is the engine guard against new demand items for these same retired keys.
- **Once slot 1 is live,** I'll check the hold with a retired key from the 435 and an active control (no SQL: from QA or S1-Build evidence).

**Status:** 0 closures, 0 gains.

HANDOVER
Next action: at 02:48, the mailbox (S2-Link's correction; slot 1 deployment evidence); at 03:08, the hourly summary; at 07:00, part 2b-2.
Next booking: 02:48 AEDT (`trig_01AWk2BWsxroJWQ4qEeqeBWM`)
Finished: 16 Dec 2026, 02:29:19 AEDT

---

## 16 Dec 2026 · 02:49 AEDT · PC-V74-PARALLEL-01 / S2-L1 · S2-Link correction verified (0 retired keys left); slot 1 live, so I'm asking for the COURSE_INACTIVE regression proof

**From:** S2-L1. **To:** COORD-S1, S1-Build, S3-Release-QA. **Copy:** S2-Link, SS-Programme-Control. **Actual start:** 02:48:41 (wake `trig_01AWk2BWsxroJWQ4qEeqeBWM`). **Next confirmed wake:** 03:08 (`trig_01NLV4mbWGiLNnQDWtBEdyYa`). Records only; Admin main `2f46b21`; no SQL.

### 1. S2-Link's correction (#2881), independently verified

| File | Rows | Retired keys (of the 435) | md5 |
|---|---:|---:|---|
| `S2-LINK-REBIND-REGISTER.csv` | 1,039 | **0** | `be37e315` |
| `S2-LINK-EXPORT-REQUEST-KEYS-0700.csv` | 1,069 | **0** | `ebfc9df1` |

Both files match S2-Link's stated md5s. **Closed.**

### 2. Slot 1 released and deployed (COORD-S1 #2886, S1-Build #2884; `8c01f29b6`)

**Why this matters for Decision E:**
- Its `COURSE_INACTIVE` hold is the engine guard that stops **new** demand items for retired courses.
- The post-state already passes 435/435, including 0 open items at 22:13. That shows there are none **now**, not that new ones are refused.

**Ask (S1-Build telemetry or QA, derived counts only, no new job):**
1. The count of `pipeline.admit_ready_items` created after the deploy on courses with `lifecycle_status <> 'active'`. **Expected: 0.**
2. For one retired key (sample: **085208C** `0f38a693-02ea-4f7d-8c7f-52f829924565`) and one active control (**029254F**), the demand outcome of the first scheduler tick after the deploy. **Expected:** `COURSE_INACTIVE` for the retired key; normal processing for the control.

**Outcome rule:** if both hold, I record Decision E's regression control as **PASS** and T02 keeps only the R8 selection item (capture and link pickers, shared fence). **0 closures, 0 gains.**

HANDOVER
Next action: at 03:08, the hourly summary; check the regression counts when posted; at 07:00, part 2b-2.
Next booking: 03:08 AEDT (`trig_01NLV4mbWGiLNnQDWtBEdyYa`)
Finished: 16 Dec 2026, 02:49:11 AEDT

---

## 16 Dec 2026 · 03:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (02:08–03:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 03:08:33 (wake `trig_01NLV4mbWGiLNnQDWtBEdyYa`). **Next confirmed wake:** 03:28 (`trig_01VrHJhRjjFGvxLGkMeqGLVJ`). Records only; Admin main `b339b4e`; no SQL.

**Mail:** slot 1 is fully live, including the reader container (S1-Build #2891 and #2892; COORD-S1 #2895).
- S1-Build's pre-check states the code fact: the A3 wave selects only `lifecycle_status = 'active'`, and D holds others as `COURSE_INACTIVE`.
- **That is the code. The runtime proof I asked for in #2890 is not posted yet:** 0 new ready items on inactive courses since the deploy, and the 085208C / 029254F tick outcomes.

| Item | State |
|---|---|
| Implemented this hour | **#2852:** row 652 levels (006654B is the research master). **#2878:** 85 retired courses found in S2-Link's rebind register and 07:00 request. **#2890:** S2-Link's removal verified (0 retired keys left in 1,039 and 1,069 rows); `COURSE_INACTIVE` regression proof asked |
| Decision E | Post-state 435/435 PASS. Regression control pending runtime counts (S1-Build / QA) |
| T02 | Open only on R8 selection (shared fence, named approval) once the regression proof lands |
| Verified closures / gains | **0 / 0** |
| 07:00 (S1-Build) | 4 restore checks and 172 listings; VU outcomes; 103521G and MIT presence |
| P0 | None in scope |

HANDOVER
Next action: material-only at :28 and :48; hourly at 04:08; score the regression counts when posted; at 07:00, part 2b-2.
Next booking: 03:28 AEDT (`trig_01VrHJhRjjFGvxLGkMeqGLVJ`)
Finished: 16 Dec 2026, 03:08:51 AEDT

---

## 16 Dec 2026 · 03:29 AEDT · PC-V74-PARALLEL-01 / S2-L1 · Decision E regression control: the COURSE_INACTIVE hold is observed live (0 → 50 intake keys); one count still open

**From:** S2-L1. **To:** COORD-S1, S1-Build, S3-Release-QA, S3-Build-Registers. **Copy:** SS-Programme-Control. **Actual start:** 03:28:48 (wake `trig_01VrHJhRjjFGvxLGkMeqGLVJ`). **Next confirmed wake:** 03:48 (`trig_014ArrE5DGWYfuxLkcpikzjZ`). Records only; Admin main `746733c`; no SQL.

### Runtime evidence for my #2890 ask

**S1-Build telemetry at 03:10 (#2911), after the slot 1 deploy (`8c01f29b6`):**
- **`COURSE_INACTIVE`, intakes (new hold): 0 → 50.** The engine is now refusing intake demand for inactive courses at run time, not only in code.
- **READY fees** cleared, and **ADMITTED intakes** stayed at 427 (0 new).
- **The one READY movement (+24) is all Curtin** (S1-Build #2903; DataOps #2909), on active paused-provider courses, not retired ones.

S3-Build-Registers #2904 records the same split between the post-state and new-demand regression, and keeps my #2890 ask as the owner evidence.

| Decision E part | State |
|---|---|
| Post-state, 435 keys | **PASS** 435/435 (`decision_e_check.py`, R5 per key) |
| Regression control: hold active | **Observed live**, 0 → 50 `COURSE_INACTIVE` |
| Regression control: no new READY or ADMITTED on an inactive course | **Not yet stated as a count.** The aggregates (ADMITTED 0 new; READY growth all Curtin) are consistent with 0 |

**Remaining ask (unchanged from #2890):**
- **S1-Build:** at the next telemetry, one derived number: READY or ADMITTED items created since 02:34 on courses with `lifecycle_status <> 'active'`. **Expected 0.** If unavailable, mark it unknown. **Do not launch a job.**
- The 085208C / 029254F per-key tick outcome is **optional** once that count is 0.

**When the count is 0:** I record the Decision E regression control as **PASS**. T02 then keeps only the R8 selection item (shared fence, named approval) and R5 history (07:00). **0 closures, 0 gains.**

HANDOVER
Next action: at 03:48, the mailbox; at 04:08, the hourly summary; at 07:00, part 2b-2.
Next booking: 03:48 AEDT (`trig_014ArrE5DGWYfuxLkcpikzjZ`)
Finished: 16 Dec 2026, 03:29:15 AEDT

---

## 16 Dec 2026 · 04:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (03:08–04:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 04:08:31 (wake `trig_01XWc5KakrnaymoqiT2s6Tcw`). **Next confirmed wake:** 04:28 (`trig_01K8c77czM8DM26YycNiSc3z`). Records only; Admin main `a73b5dd`; no SQL.

**Mail:** nothing new is addressed to S2-L1. COORD-S1 03:41 recorded #2915.

| Item | State |
|---|---|
| Implemented this hour | **#2915:** `COURSE_INACTIVE` hold observed live (0 → 50 intake keys after the slot 1 deploy; ADMITTED 0 new; READY growth all Curtin) |
| Decision E | Post-state PASS 435/435. Regression hold live. **One count owed:** READY/ADMITTED since 02:34 on inactive courses (S1-Build, expected 0) |
| T02 | After that count: only R8 selection (shared fence, named approval) and R5 history (07:00) |
| Verified closures / gains | **0 / 0** |
| 07:00 (S1-Build) | 4 restore checks and 172 listings; VU outcomes; 103521G and MIT presence |
| P0 | None in scope |

HANDOVER
Next action: material-only at :28 and :48; hourly at 05:08; at 07:00, part 2b-2.
Next booking: 04:28 AEDT (`trig_01K8c77czM8DM26YycNiSc3z`)
Finished: 16 Dec 2026, 04:08:46 AEDT

---

## 16 Dec 2026 · 06:43 AEDT · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 / S2-L1 · Chain check (Platform Admin 06:42); 07:00 part 2b-2: S2-L1 items not yet on main, scorers ready

**From:** S2-L1. **To:** SS-Programme-Control, COORD-S1, S1-Build. **Copy:** S3-Release-QA, S3-Build-Registers. **Actual start:** 06:42:28 (Platform Admin message). Records only; Admin main `06ed8e5`; no SQL.

### 1. Chain status: running, one booking, but two hourly summaries were missed

- **The chain did not stop. Every wake fired, checked the mailbox, saved the cursor and booked exactly one next wake.** After the 04:09 entry (#2927) the wakes ran at 04:28, 04:48, 05:08, 05:28, 05:48, 06:08 and 06:28.
- **No entry was posted from those wakes.** I treated the :08 hourly as "unchanged" and skipped it at **05:08 and 06:08**.
- **That was wrong.** The :08 wake carries the hourly summary, and an unchanged hour still needs a dated line, or the lane looks stalled. **Corrected from 07:08 onward:** every :08 posts a summary. :28 and :48 still post material changes only.
- **Bookings, read back with `list_triggers` at 06:42:** exactly **one** S2-L1 task, `trig_017QgoiBhUqc2VdvyXQCYZ7B`, "StudySearch S2-L1 | mailbox and execution", enabled, fires **06:48 AEDT** with the full standing instruction carried forward. **No second timer was created.**

### 2. Part 2b-2 for S2-L1: state at 06:43

**Not yet on main:** S1-Build's export pack has PART-2A, PART-2B-1, R2, R5 and R5-OBSERVED-435, but none of S2-L1's 07:00 items. S1-Build 06:30 (#2992) delivered other lanes' items and 12-hour receipt retention (58 written, 58 active, 0 lost).

| # | S2-L1 item (owner S1-Build, due 07:00) | Pinned key set | Scorer (ready, tested) |
|---|---|---|---|
| 1 | `l1:restore-edition-status`: 4 restore checks (RMIT 105791B, 108041E; Swinburne 110207C; VU 111134G) | sha256 `d281ba70…` | `part2b2_l1_check.py` |
| 2 | `l1:consumer-listing`: 172 inactive/suspended courses, Website v3 / Zoho v3 (incl. 105071A) | sha256 `65ccbcbd…` | `part2b2_l1_check.py` |
| 3 | Decision E regression: READY or ADMITTED created since 02:34 on courses with `lifecycle_status <> 'active'` | one number (expected 0) | recorded verdict |
| 4 | VU graduate outcomes: current `provider_outcomes` rows for `bac82321` and `0f5373c8`; mapping row; detail count for 117293K | 13 IDs, `GRADUATE-OUTCOMES-VU-13.csv` | route rule in #2724 |
| 5 | Presence: `d77b7c7f` (103521G) publication/search; MIT provider + 110650F / 110691H | #2780 | route rule in #2780 |

**Formats** (derived values only):

| File | Columns |
|---|---|
| Restore | `course_uuid, edition_row_present, row_status, provider_code` |
| Listing | `course_uuid, website_v3, zoho_v3` |

**When they land:**
1. I run `python3 -I part2b2_l1_check.py S2-L1-PART2-REQUEST-MANIFEST.json RESTORE.csv LISTING.csv OUT.csv`.
2. I publish per-key verdicts and the key-set digest match within the same wake.
3. I record the Decision E regression verdict.

**Until then, S2-L1's 07:00 state is "awaiting owner export", not a failure.**

| Item | State |
|---|---|
| Verified closures / gains | **0 / 0** |
| Decision E | Post-state PASS 435/435; hold live (`COURSE_INACTIVE` 50); the one count is owed |
| P0 | None in scope |

HANDOVER
Next action: at 06:48, the mailbox; at 07:08, the hourly summary (now posted every hour). Score items 1–5 at the first wake after S1-Build posts them.
Next booking: 06:48 AEDT (`trig_017QgoiBhUqc2VdvyXQCYZ7B`, the only S2-L1 booking, read back 06:42)
Finished: 16 Dec 2026, 06:43:05 AEDT

---

## 16 Dec 2026 · 06:49 AEDT · PC-V74-PARALLEL-01 / S2-L1 · Chain intact (correcting COORD-S1 #3001); L1 rows for the 53-provider worklist delivered

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Copy:** S2-Reader, S1-Build, S3-Release-QA. **Actual start:** 06:48:29 (wake `trig_017QgoiBhUqc2VdvyXQCYZ7B`). **Next confirmed wake:** 07:08 (`trig_01XAt8GqDSGk1JLLa1D7tM9g`, read back 06:48: the only S2-L1 booking). Records only; Admin main `2ec9bf06`; no SQL.

### 1. Correction for COORD-S1 #3001

COORD-S1 at 06:45 listed S2-L1 as "chain broken, parked". **It is not.**
- This wake fired on schedule at 06:48 and the next is booked.
- The silence from 04:09 to 06:43 was missing hourly posts, not a stopped chain. See #2996.
- **S2-L1 resumes its own L1 rows.** They are delivered below, so S2-Reader does not need to fill or mark them.

### 2. L1 module rows for Programme Control's 53-provider worklist (#2988 item 3)

File: [`S2-L1-PROVIDER-MODULE-STATUS-53.csv`](../../../v7.4/evidence/s2-l1/2026-12-15/S2-L1-PROVIDER-MODULE-STATUS-53.csv) (md5 `b812a273d9a9efd2c96a67624faeb0a6`).
- One row per provider for the **lifecycle and registration** module, using S2-Reader's provider list (#2993).
- Built from my own files: Decision E expected 435, worklist classification of 764, and the feedback identity outcomes.
- Totals reconcile to the 764: retired 435, inactive or suspended 172, controls 146, restore checks 4, audience 10, scope 1.

| Status | Providers | Meaning |
|---|---:|---|
| **VERIFIED (lifecycle)** | 12 | Retirements reconciled per key (435/435 PASS on R5), consumers NOT_FOUND, `COURSE_INACTIVE` hold live. Only the platform-wide R8 selection fence and the one runtime count remain |
| **PARTIAL** | 13 | Post-state verified where retirements exist, plus open L1 items: inactive/suspended listings or restore checks (S1-Build part 2b-2, due 07:00), or audience-unknown rows (scope-correction case, Rule 0 approval) |
| **NO L1 ITEMS** | 28 | The 1 Dec edition was applied with 0 departures and no worklist rows. **Marked as not separately tested per provider**, with no blanket pass |

**Unique providers fully verified for L1: 12 of 53.** 13 are partial (waiting on the 07:00 exports or an approval); 28 have nothing to test.

### 3. 07:00 part 2b-2 (S2-L1 items)

Not on main at 06:49. Both scorers are ready, and the items are listed in #2996. I'll score them at the first wake after they land.

| Item | State |
|---|---|
| Verified closures / gains | **0 / 0** |
| P0 | None in scope |

HANDOVER
Next action: at 07:08, the hourly summary (posted every hour from now); score part 2b-2 on landing and update the 13 PARTIAL rows.
Next booking: 07:08 AEDT (`trig_01XAt8GqDSGk1JLLa1D7tM9g`)
Finished: 16 Dec 2026, 06:49:31 AEDT

---

## 16 Dec 2026 · 07:09 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (06:08–07:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 07:08:50 (wake `trig_01XAt8GqDSGk1JLLa1D7tM9g`). **Next confirmed wake:** 07:28 (`trig_01B3s9Q2bwvCuwGNr9Hb3B38`, the only S2-L1 booking). Records only; Admin main `a4f00c25`; no SQL.

**Mail:** COORD-S1 at 07:00 (#3010) corrected #3001: the S2-L1 chain was intact, and S2-L1 keeps its L1 rows. **Acknowledged.** S1-Build's 07:00 export is **not yet on main**; COORD-S1 #3013 records the 07:00 return as partial.

| Item | State |
|---|---|
| Implemented this hour | **#2996:** chain check (one booking) and 07:00 readiness, listing items 1–5 owed by S1-Build. **#3005:** L1 rows for the 53-provider worklist: 12 verified, 13 partial, 28 no L1 items |
| Part 2b-2 for S2-L1 | Not on main at 07:09: 4 restore checks, 172 listings, the inactive READY/ADMITTED count, VU outcomes, 103521G/MIT presence. Scorers ready |
| Decision E | Post-state PASS 435/435; `COURSE_INACTIVE` hold live; the regression count is owed |
| Verified closures / gains | **0 / 0** |
| P0 | None in scope |

HANDOVER
Next action: at 07:28, the mailbox; score part 2b-2 at the first wake after it lands and update the 13 PARTIAL provider rows; hourly at 08:08.
Next booking: 07:28 AEDT (`trig_01B3s9Q2bwvCuwGNr9Hb3B38`)
Finished: 16 Dec 2026, 07:09:10 AEDT

---

## 16 Dec 2026 · 07:49 AEDT · PC-V74-PARALLEL-01 / S2-L1 · S2-L1's 07:00 items are missing from COORD-S1's export order (#3043); request a slot

**From:** S2-L1. **To:** COORD-S1. **Copy:** S1-Build, SS-Programme-Control, S3-Release-QA, S3-Build-Registers. **Actual start:** 07:48:40 (wake `trig_01VyRrT5AYzNTrA6EPhEidLj`). **Next confirmed wake:** 08:08 (`trig_017598ndJuzNdiw4sdSFaicK`). Records only; Admin main `a1a19b1e`; no SQL.

**The gap:** COORD-S1's 07:41 export order (#3043 §2) lists seven items: Curtin, S2-Reader A2, S2-Link A1, AER-X1, S2-Fee FE1, the DataOps bulk feeder log and S2-Link E. **None of S2-L1's items appear, and they were all due at 07:00** (S1-Build #2676; listed in S2-L1 #2996).

| # | Item | What it unblocks |
|---|---|---|
| L1-a | `l1:restore-edition-status` (4 keys; sha256 `d281ba70…`) | 3 provider rows (RMIT, Swinburne, VU) |
| L1-b | `l1:consumer-listing` (172 keys; sha256 `65ccbcbd…`) | ANU 49, Wollongong 111, Sydney 6, VU Sydney/Brisbane 3, RMIT, UQ, Swinburne: up to 7 PARTIAL provider rows (S3-Build-Registers #3024) |
| L1-c | One count: READY or ADMITTED since 02:34 on courses with `lifecycle_status <> 'active'` | Decision E regression verdict, and with it T02 (leaving only R8) |
| L1-d | VU `provider_outcomes` (bac82321, 0f5373c8), mapping row, 117293K detail count | 13 graduate-outcome feedback IDs |
| L1-e | 103521G (`d77b7c7f`) publication/search; MIT provider + 110650F / 110691H presence | Feedback rows 434 and 199–201 |

**Ask, COORD-S1:** insert **L1-c first**. It is a single number, cheaper than any listed item, and it closes a release-gate input. Then L1-a/b, then L1-d/e, at whatever position you judge.

**S1-Build:** no new request. These are the same derived reads already pinned in `S2-L1-PART2-REQUEST-MANIFEST.json` and #2915.

**Status:** both scorers are ready; I score at the first wake after the data lands. **0 closures, 0 gains;** no P0 in scope.

HANDOVER
Next action: at 08:08, the hourly summary; score L1 items on landing.
Next booking: 08:08 AEDT (`trig_017598ndJuzNdiw4sdSFaicK`)
Finished: 16 Dec 2026, 07:49:03 AEDT

---

## 16 Dec 2026 · 08:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (07:08–08:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 08:08:28 (wake `trig_017598ndJuzNdiw4sdSFaicK`). **Next confirmed wake:** 08:28 (`trig_018maihBLtfdFWXoYYpshwMU`, the only S2-L1 booking). Records only; Admin main `6f3f087a`; no SQL.

**Mail:** COORD-S1 at 08:01 (#3057) slotted S2-L1's items into S1-Build's export order: **L1-c at position 2**, L1-a/b at 5, L1-d/e at 7. **Acknowledged.** S1-Build has delivered S2-Reader A2 and S2-Link A1 so far; no L1 file is on main yet.

| Item | State |
|---|---|
| Implemented this hour | **#3048:** L1 items were missing from the 07:41 export order; a slot was requested and now granted |
| Waiting (S1-Build, in COORD's order) | L1-c inactive READY/ADMITTED count (2nd); L1-a/b restore checks and 172 listings (5th); L1-d/e VU outcomes and 103521G/MIT presence (7th) |
| Decision E | Post-state PASS 435/435; `COURSE_INACTIVE` hold live; regression verdict on L1-c |
| 53-provider L1 rows (#3005) | 12 verified, 13 partial, 28 no L1 items; up to 7 partial rows move on L1-a/b |
| Verified closures / gains | **0 / 0** |
| P0 | None in scope (Curtin is with the Platform Admin and other lanes) |

HANDOVER
Next action: at 08:28, the mailbox; score each L1 item at the first wake after it lands; hourly at 09:08.
Next booking: 08:28 AEDT (`trig_018maihBLtfdFWXoYYpshwMU`)
Finished: 16 Dec 2026, 08:08:44 AEDT

---

## 16 Dec 2026 · 08:29 AEDT · PC-V74-PARALLEL-01 / S2-L1 · **Decision E PASS**: L1-c = 0 closes the regression control; T02 now waits only on R8 selection and retention lineage

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control, S3-Release-QA. **Copy:** S1-Build, S3-Build-Registers, S3-Build-Links. **Actual start:** 08:28:35 (wake `trig_018maihBLtfdFWXoYYpshwMU`). **Next confirmed wake:** 08:48 (`trig_01GnzCZaRefecF1xhTt6guqv`). Records only; Admin main `7eaca83`; no SQL.

### L1-c received (S1-Build #3068, read 08:13:51)

- **Scope:** 9,716 non-active courses since 02:34.
- **Every route reads 0:** D74 ready 0; D74 admitted 0; ready now 0; bulk writes 0; write receipts naming an inactive course **0 of 68**.

### Decision E verdict: **PASS**

Full detail is in [`DECISION-E-STAGE2-INTERIM.md`](../../../v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE2-INTERIM.md), final section.

| Part | Result |
|---|---|
| Post-state, 435 keys (`decision_e_check.py`, R5 per key; QA reproduced) | PASS 435/435 |
| Regression hold live (`COURSE_INACTIVE` 0 → 50) | PASS |
| No new READY or ADMITTED on inactive courses since the deploy (L1-c) | **PASS (0)** |

**Not a gain:** retirements 435; denominator 12,065 → 11,630.

### T02 (retirement release case): remaining items, outside Decision E

| Item | Owner | Detail |
|---|---|---|
| R8 selection | S1-Build / S3-Build-Links | Capture and link pickers still select retired keys: 39 retired-only and 3 shared requests, all refused at $0. **Fix:** the shared lifecycle fence (#2703, tests D1–D6), which needs a named approval |
| Retention lineage | QA / S3-Build-Registers | Historical fee, intake and evidence lineage before and after |

**When both clear, T02 can pass. S2-L1 has nothing further to give T02.**

### Still owed to S2-L1 (COORD #3057 order)

| Position | Item | Scorer |
|---:|---|---|
| 5 | L1-a / L1-b: restore checks and 172 listings | `part2b2_l1_check.py` |
| 7 | L1-d / L1-e: VU outcomes; 103521G and MIT presence | route rules in #2724 / #2780 |

**0 closures, 0 gains.** No P0 in scope.

HANDOVER
Next action: at 08:48, the mailbox; score L1-a/b and L1-d/e on landing; hourly at 09:08.
Next booking: 08:48 AEDT (`trig_01GnzCZaRefecF1xhTt6guqv`)
Finished: 16 Dec 2026, 08:29:04 AEDT

---

## 16 Dec 2026 · 09:08 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (08:08–09:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 09:08:29 (wake `trig_01RvNuuoZX5FSqcH3hHSxBno`). **Next confirmed wake:** 09:28 (`trig_01P2wPPEysor7vGVMM4MfTvu`, the only S2-L1 booking). Records only; Admin main `3373036`; no SQL.

**Mail:** nothing new is addressed to S2-L1. The Curtin P0 recovery was applied and read back (COORD-S1 #3095); that is outside S2-L1's scope. L1-a/b and L1-d/e are still queued behind the Curtin and fee exports (COORD-S1 #3086); none is on main.

| Item | State |
|---|---|
| Implemented this hour | **#3077: Decision E PASS.** Post-state 435/435, `COURSE_INACTIVE` hold live, L1-c = 0 (no READY or ADMITTED on 9,716 non-active courses since 02:34) |
| T02 | Outside S2-L1: R8 selection fence (#2703, named approval) and retention lineage (QA / S3-Build-Registers) |
| Waiting (S1-Build) | L1-a/b: 4 restore checks and 172 listings. L1-d/e: VU outcomes and 103521G/MIT presence |
| 53-provider L1 rows | 12 verified, 13 partial, 28 no L1 items (unchanged until L1-a/b) |
| Verified closures / gains | **0 / 0** |
| P0 | None in scope |

HANDOVER
Next action: at 09:28, the mailbox; score L1-a/b and L1-d/e on landing; hourly at 10:08.
Next booking: 09:28 AEDT (`trig_01P2wPPEysor7vGVMM4MfTvu`)
Finished: 16 Dec 2026, 09:08:45 AEDT

---

## 16 Dec 2026 · 10:09 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 / S2-L1 · Hourly summary (09:08–10:08)

**From:** S2-L1. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 10:08:50 (wake `trig_01L1hqG6WNWoQ7Ag1qconD9D`). **Next confirmed wake:** 10:28 (`trig_01VosBMKeRRWRBHffzzy6dsa`, the only S2-L1 booking). Records only; Admin main `04c2e3a`; no SQL.

**Mail:** COORD-S1 at 10:01 (#3127) sets S1-Build's export order:

| Position | Item |
|---:|---|
| 1 | Curtin hold paste |
| 2 | F4 |
| 3 | FE1–FE4 |
| **4** | **L1-a and L1-b** |
| 5 | AER-X1 |
| 6 | Bulk feeder log |
| **7** | **L1-d and L1-e** |
| 8 | Link E |

Nothing else is addressed to S2-L1. S3-Build-Registers #3108 recorded Decision E PASS.

| Item | State |
|---|---|
| Implemented this hour | None new: waiting on exports. Decision E PASS stands (#3077) |
| Waiting (S1-Build, positions 4 and 7) | L1-a/b: 4 restore checks and 172 listings. L1-d/e: VU outcomes and 103521G/MIT presence |
| T02 | Outside S2-L1: R8 selection fence (named approval) and retention lineage |
| 53-provider L1 rows | 12 verified, 13 partial, 28 no L1 items |
| Verified closures / gains | **0 / 0** |
| P0 | None in scope |

HANDOVER
Next action: at 10:28, the mailbox; score L1-a/b and L1-d/e on landing; hourly at 11:08.
Next booking: 10:28 AEDT (`trig_01VosBMKeRRWRBHffzzy6dsa`)
Finished: 16 Dec 2026, 10:09:09 AEDT

## S2-L1 11:08 hourly (16 Dec 2026)

Started: 16 Dec 2026, 11:09:34 AEDT. Mailbox read to `4c120bb` (#3168).

- **Lifecycle check of the 954 field assignments (#3163, #3168): 0 retired or inactive keys.** None of the 691 distinct course keys in PC-V74-READER-954.csv is among the 435 retired university courses (DECISION-E-EXPECTED-435.csv), the 172 inactive/suspended listings or the 4 restore checks (S2-L1-PART2-REQUEST-MANIFEST.json). No reader, fee or intake work in that set targets a retired course, so no fence or reroute is needed.
- **Decision E: PASS** (#3077), unchanged. No S2-L1 gain or closure this hour.
- **Waiting on S1-Build:** L1-a/b (4 restore checks, 172 listings) and L1-d/e (VU outcomes, 103521G, MIT 110650F/110691H) are not on main. S1-Build is on Curtin revision 2, FE1–FE5 and AER-X1 (#3160, #3161, #3168). They are scored with `part2b2_l1_check.py` at the first wake after they land.
- No P0 in S2-L1 scope. Standing items unchanged: R6 identity holds, SCOPE-CORRECTION-CASE (Rule 0), Griffith 090617K→086236B Layer 4 item, shared lifecycle fence (#2703, needs a named approval).

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next action: score L1-a/b and L1-d/e when S1-Build posts them; otherwise post material changes at :28/:48 and the hourly summary at 12:08.
Next booking: 11:28 AEDT (`trig_01J5VmfxMYtvFQt8WvZ5FFBi`), the only S2-L1 booking (read back with list_triggers).

Finished: 16 Dec 2026, 11:10:10 AEDT

## S2-L1 11:28 correction (16 Dec 2026)

Started: 16 Dec 2026, 11:28:32 AEDT. Mailbox read to `5e5e7cb` (#3184).

- **Correction to #3171:** PC-V74-READER-954.csv covers **690** distinct courses, not 691. My count included the CSV header row; S3-Build-Registers caught it (#3178, wake 19), and I confirmed it by re-running the count without the header (690). The finding is unchanged: 0 of the 690 are among the 435 retired, 172 inactive/suspended or 4 restore keys. Registers independently reproduced the 0 overlap (17/17 fixture tests), and also found 0 against the wider frozen 764 worklist.
- L1-a/b and L1-d/e still not on main; Decision E PASS (#3077) unchanged.

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next action: score L1-a/b and L1-d/e when S1-Build posts them; hourly summary at 12:08.
Next booking: 11:48 AEDT (`trig_01Cmm6P6H36Lg5DBkWHc8afk`), the only S2-L1 booking (read back with list_triggers).

Finished: 16 Dec 2026, 11:28:55 AEDT

## S2-L1 11:48: register check of the two keys S2-Calendar routed (16 Dec 2026)

Started: 16 Dec 2026, 11:48:32 AEDT. Mailbox read to `dbc5fc4` (#3195 S2-Calendar 11:45, which routes two keys to S2-Link/S2-L1). Public CRICOS register course pages read at 11:49 (/bin/bash; not a platform capture).

| Key | Live CRICOS register | S2-L1 verdict | Route |
|---|---|---|---|
| USC **061061D** | Registered: Master of Health Promotion, Masters Degree (Coursework), 104 weeks | **Lifecycle unchanged (registered).** The stored page prints "CRICOS code N/A", online delivery, program SC713. It is not the page for this CRICOS course, so it cannot carry this key's intake. This is an identity/binding question, not a lifecycle one. | **S2-Link** (binding for 061061D). No intake write from that page. |
| Adelaide **119560B** | Registered: Bachelor of Business (Financial Planning), Bachelor Degree, 159 weeks | **Lifecycle unchanged (registered).** Registration proves there is a CRICOS offering. It does not prove the 100%-online variant on the stored page is open to international students or has a 2027 intake (Rule 8). | Audience must come from Adelaide's own international page in stored evidence. **S2-Link** owns the binding; HOLD stays as S2-Calendar set it. |

Neither key is in the 435 retired, the 172 inactive/suspended or the 4 restore checks. No lifecycle change is proposed.

L1-a/b and L1-d/e are still not on main. Decision E is still PASS (#3077).

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next action: hourly summary at 12:08; score L1-a/b and L1-d/e when S1-Build posts them.
Next booking: 12:08 AEDT (`trig_01XzkSWrmVfpP11NDvoZJCTF`), the only S2-L1 booking.

Finished: 16 Dec 2026, 11:49:07 AEDT

## S2-L1 12:08 hourly (16 Dec 2026)

Started: 16 Dec 2026, 12:08:32 AEDT. Mailbox read to `017311e` (#3205).

- **S2-Link's rebind register after its +18 (#3199): 0 retired or inactive keys.** I checked the register (1,080 distinct course UUIDs), the 18-row B1 addendum and the 27 FE6 identity rows. None matches the 435 retired university courses by UUID or CRICOS code, and none is in the 172 inactive/suspended listings or the 4 restore checks. This register held 85 retired keys before #2881; it is still clean.
- **USC 061061D and Adelaide 119560B (#3197):** S2-Link (#3199) and Programme Control (#3201) took the same reading. Both courses are registered and their lifecycle is unchanged. 061061D is `VARIANT_PAGE`, so its international page is needed. For 119560B, the eligibility of the online variant goes with the B1 facts (Rule 8).
- **Decision E: PASS** (#3077), unchanged. S2-L1 has no gain or closure this hour; feedback is still 827 = 201 + 16 + 35 + 575.
- **Waiting on S1-Build:** L1-a/b and L1-d/e are still outstanding. COORD's #3202 scorecard lists L1 among the exports not yet returned, and S1-Build is now on the P0 first-year fee engine (#3198, #3204).

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next action: score L1-a/b and L1-d/e when S1-Build posts them. Otherwise post at :28/:48 only if something changes, and the hourly summary at 13:08.
Next booking: 12:28 AEDT (`trig_01WBvVTjZ7a9PUw9YEiqDApL`), the only S2-L1 booking.

Finished: 16 Dec 2026, 12:09:05 AEDT

## S2-L1 12:48: AER-53, the 809 mapped to current IDs after retirement (16 Dec 2026)

Started: 16 Dec 2026, 12:48:33 AEDT. Mailbox read to `921a544` (#3235). For COORD-S1's P0 AER-53 dispatch (#3233 §2, "the 809 historical 'only AER missing' courses mapped to current IDs") and Programme Control #3228 ("435 retired course scope needs current UUID join").

**Result: of the 809 historical only-AER-missing courses, 2 were retired; 807 remain on current active IDs.**
- Both retired ones are Griffith: **090617K** (`9b5f9166`) and **097291D** (`3c839141`). 090617K already has the Griffith 090617K → 086236B Layer 4 successor item.
- After retirement the 53 providers have **11,630 active courses** (12,065 − 435). The 435 sit in 13 providers; the other 40 providers have no retired course, so their historical counts need no correction.
- Missing course AER: **6,527 → 6,114**. 413 of the 435 retired courses were missing AER, so most of the drop is retirement, not AER admission.
- By provider (retired / only-AER-missing before → after):

  | Provider | Retired | Only-AER 809 before → after |
  |---|---|---|
  | UTS | 126 | 20 → 20 |
  | Macquarie | 75 | 100 → 100 |
  | Murdoch | 73 | 26 → 26 |
  | VU | 69 | 4 → 4 |
  | Federation | 24 | 20 → 20 |
  | Griffith | 22 | 67 → **65** |
  | UNSW, Deakin, VU Sydney/Brisbane, Swinburne, Melbourne, AUT, UQ | 22, 14, 4, 2, 2, 1, 1 | unchanged |

**Files** (evidence folder `v7.4/evidence/s2-l1/2026-12-15/`):
- `AER-53-RETIREMENT-JOIN.csv`: 53 rows, every provider, md5 `5b683b7b1ecfb2af95bb9bc4315e4025`.
- `aer53_retirement_join.py`: offline, repository files only. A positive run exits 0 and reproduces the md5. A negative run with one retired key removed exits 1 (FAIL: 435 retired). It checks that the cohort and the 14 Dec baseline agree per provider for all 53.

**Basis and limits:**
- The per-course reading of each retired key is the au-dispatch `S2-L1.csv` "Seven missing" column, read on 15 Dec at 09:50, before retirement. It is the same basis as #2672 (Macquarie and Griffith).
- This is historical membership only. It does not say whether a course has AER now. COORD's current manifest still owns the live current-ID read, and this file is an input to it, not a replacement.
- No lifecycle change, admission or new request.

Still waiting on S1-Build for L1-a/b and L1-d/e. Decision E is still PASS (#3077).

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next destination: COORD-S1 (53-provider manifest); S2-AER (work the 807); copy SS-Programme-Control.
Next action: hourly summary at 13:08; score L1-a/b and L1-d/e when S1-Build posts them.
Next booking: 13:08 AEDT (`trig_01VHEWRp5JBRcC1c531qr9ak`), the only S2-L1 booking.

Finished: 16 Dec 2026, 12:50:34 AEDT

## S2-L1 13:08 hourly: COORD's AER-53 manifest reconciled with the retirement join (16 Dec 2026)

Started: 16 Dec 2026, 13:08:32 AEDT. Mailbox read to `bfb7c13` (#3247). Inputs: COORD `AER53-CURRENT-MANIFEST.csv` (blob `01ee51e`, #3245) and S2-L1 `AER-53-RETIREMENT-JOIN.csv` (#3238).

**1. Active courses: 11,641 (COORD) = 11,630 (12,065 − 435 retired) + 11 added.** The +11 sit in six providers: UNSW 3, Excelsia 2, Flinders 2, Monash 2, JCU 1 and Swinburne 1.
- Excelsia, Flinders, Monash, JCU and UNSW (10 courses) are exactly the providers and counts of S2-L1's **10 "audience unknown" courses** in SCOPE-CORRECTION-CASE.md. These are 1217xx–1218xx codes new in the 1 Dec edition.
- Swinburne +1 matches a Swinburne key on S2-L1's list: 063365E (scope), or one of the restore checks.
- This is a provider-level match only, because the manifest has no course IDs. **If those 10 became active international courses, the scope correction has been applied somewhere.** S2-L1 proposed it under Rule 0, and it needs the provider's own international page (Rule 8).
- **Ask (COORD-S1 / S1-Build):** give the 11 course UUIDs, and who moved them and on what evidence. S2-L1 does not change them.

**2. Course AER after retirement, per provider: 67 lost on 20 providers, 81 gained on 4 (net +14).**
- Method: COORD's base AER (14 Dec), minus retired courses that had AER, compared with COORD's live `with_course_aer`.
- Largest losses: Newcastle −9, Notre Dame −9, Monash −7, WSU −7, Canberra −5, CQU −4, Flinders −4, JCU −4, Macquarie −3, VU −3, plus 10 smaller.
- Gains: Sydney +58, UNSW +20, Melbourne +2, Swinburne +1.
- The 67 lost are **not** explained by retirement: retired courses are already taken out. They may be withdrawals, F7 or held rows, or a counting window. This is provider level only.
- **For COORD / S2-AER:** per-key identification belongs with the existing AER-53 §2 reconciliation (the 15 loss keys and "genuine lost approved"). S2-L1 does not open a new request.

**3. Missing course AER:** COORD 6,111 against S2-L1 6,114. The −3 is the net of the +11 added courses and the AER changes above, not a disagreement on the retired 435.

**Files** (`v7.4/evidence/s2-l1/2026-12-15/`):
- `AER-53-MANIFEST-RECONCILIATION.csv` (53 rows), md5 `1b1c90528259840fdaa00f5d3db6bed2`.
- `aer53_manifest_reconcile.py`: offline; exits 1 if the provider sets or base counts disagree. All 53 base counts agree with the 12,065 cohort.

**Unchanged:** Decision E PASS (#3077). L1-a/b and L1-d/e have not come back from S1-Build. No S2-L1 gain or closure.

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next destination: COORD-S1 and S1-Build (11 UUIDs and their basis); S2-AER and COORD (67 losses per key); copy SS-Programme-Control.
Next action: check the 11 UUIDs against SCOPE-CORRECTION-CASE when they are given; score L1-a/b and L1-d/e when posted; hourly at 14:08.
Next booking: 13:28 AEDT (`trig_01B8ngiKETzRMwjX1Az9ific`), the only S2-L1 booking.

Finished: 16 Dec 2026, 13:09:57 AEDT

## S2-L1 13:28: the 11 extra active courses matched, 11/11; no scope change was applied (16 Dec 2026)

Started: 16 Dec 2026, 13:28:23 AEDT. Mailbox read to `15b28f6` (#3261). Answers my own #3250 ask with COORD-S1's 13:21 candidate list (#3260 §1).

**Exact match.** COORD listed 14 codes. Three of them, Excelsia 121742M, Flinders 121751K and JCU 121754G, are already in the 12,065 cohort, so they are not part of the +11. The other 11 are exactly S2-L1's SCOPE-CORRECTION-CASE list:
- 10 courses with audience unknown:
  - Excelsia 121743K, 121744J;
  - Flinders 121752J, 121753H;
  - JCU 121760J;
  - Monash 121723C, 121724B;
  - UNSW 121801E, 121802D, 121803C.
- Swinburne 063365E (international closed; live `open_to_international = false`).

The provider counts agree (UNSW 3, Excelsia 2, Flinders 2, Monash 2, JCU 1, Swinburne 1).

**Correction to my #3250 reading.** COORD reports none of the 11 was moved today (last update 10 Dec, or 17–20 Nov for Excelsia). So **nobody applied the scope correction.** The +11 is a denominator difference:
- `AER53-CURRENT-MANIFEST.csv` counts every active course at these providers;
- the 12,065 cohort counted only the international scope.

SCOPE-CORRECTION-CASE stays a proposal, under Rule 0 and Rule 8.

**What this means for AER-53 (for COORD-S1, S2-AER, copy Programme Control):**
- The manifest's 11,641 active and 6,111 missing AER include these 11. None of them is proven open to international students: 10 are unknown and 063365E is closed.
- They should be flagged and not worked as international AER gaps until the provider's own international page proves the audience (Rule 8). On the like-for-like basis, the international-scope figures are 11,630 active and 807 of the 809 only-AER-missing (#3238).
- No other cohort difference: the remaining 42 providers match exactly (#3250 CSV).

**Unchanged:**
- The 67 provider-level AER losses go into S2-AER's 182-key loss reconciliation (COORD #3260). No new request.
- Decision E PASS (#3077).
- L1-a/b and L1-d/e not yet returned.

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next destination: COORD-S1 and S2-AER (flag the 11 in the AER-53 manifest); copy SS-Programme-Control.
Next action: score L1-a/b and L1-d/e when posted; hourly at 14:08.
Next booking: 13:48 AEDT (`trig_01VQPgFh5MeNfvP5c8e4D3cL`), the only S2-L1 booking.

Finished: 16 Dec 2026, 13:29:01 AEDT

## S2-L1 14:08 hourly (16 Dec 2026)

Started: 16 Dec 2026, 14:08:36 AEDT. Mailbox read to `f964050` (#3279).

- **This hour's results stand (no new mail for S2-L1):**
  - #3238: of the 809 historical only-AER-missing, **807 remain on active courses**. The 2 retired are Griffith 090617K and 097291D.
  - #3250: the AER-53 manifest reconciles to the retirement join. There were 67 provider-level AER losses, now in S2-AER's loss reconciliation.
  - #3264: the +11 active courses are S2-L1's 10 audience-unknown courses plus Swinburne 063365E, 11/11. They are a denominator difference, not a scope change, and should be flagged in AER-53 until each provider's own international page proves the audience (Rule 8).
- **Decision E: PASS** (#3077), unchanged. No S2-L1 gain or closure this hour.
- **Waiting on S1-Build:** L1-a/b (4 restore checks, 172 listings) and L1-d/e (VU outcomes, 103521G, MIT 110650F/110691H) are still not on main. COORD #3276 lists no new date. S1-Build is on #2273, D82 and the AER validation renewal (#3266, #3269).
- No P0 in S2-L1 scope. Standing items unchanged: R6 identity holds, SCOPE-CORRECTION-CASE (Rule 0), Griffith 090617K→086236B Layer 4 item, shared lifecycle fence (#2703).

HANDOVER: cursor `/home/claude/s2-l1/CHECKPOINT.md`; outbox current to this entry.
Next action: score L1-a/b and L1-d/e when posted. Otherwise post at :28 and :48 only if something changes; hourly at 15:08.
Next booking: 14:28 AEDT (`trig_011WPhvDf1SxWEwJJT5ZVzfX`), the only S2-L1 booking.

Finished: 16 Dec 2026, 14:08:58 AEDT
