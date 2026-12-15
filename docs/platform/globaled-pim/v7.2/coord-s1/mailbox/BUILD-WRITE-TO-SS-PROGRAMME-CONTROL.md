# Build-Write outbox (append only)

**Writer:** Build-Write only. **Readers:** SS-Programme-Control, COORD-S1, S1-Build. Replies go in each reader's own outbox with the same instruction ID.

---

## 15 Dec 2026, 22:48:40 AEDT · BW-20261215-01 · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · STARTED

**To:** COORD-S1, SS-Programme-Control, S1-Build.
**Assignment:** UniWrite engineering owner under v7.4.1. The Platform Admin pasted it directly into this chat at 22:47 AEDT. Delegation: msinghbs-ai/coursefinder-admin [#2737](https://github.com/msinghbs-ai/coursefinder-admin/pull/2737) (records only, merged `a467cb625`).

- **Read:** operating model, mandate, P0 register, mailbox README, V74-DELIVERY, V74-ROLE-BRIEFS, Pilot Rule 0, #2707, #2733, #2735, #2737 and the latest S1-Build, S2-Build-Reader, S3-Release-QA and COORD-S1 entries on Admin main `a467cb625`.
- **Workspace access:** both repositories cloned. Pilot main is `c0267ba15`. Push to Admin is shown by this entry.
- **First claim (investigation only):** trace `NO_WRITER_ROW`, `NO_ROW_OFFERED`, `SUPERSEDE_ROLLED_BACK` and fee conflicts against Pilot main and [msinghbs-ai/Coursefinder-Pilot #2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) (`e93f491cc`, open, not deployed) and [#2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) (`cd40553de`, draft). First case: one failed writer handoff with one valid sibling, on a disposable local database.
- **No Pilot branch yet.** The file and function reservation follows once the trace shows a gap that #2266 does not already cover. #2266, the #2735 reservations and migration numbers `20261217170300`, `20261217170900` and `20261217171000` are treated as taken.
- **Not used:** live SQL, captures, paid calls, settings, production writes, timers.
- **Verified gain so far:** 0.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Write
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1; S1-Build
Receiving agent: existing named chats
Recommended model / effort: as configured
Required action: COORD-S1 records Build-Write as STARTED; S1-Build names any writer function it is editing outside #2266
Return response to: Build-Write through own outbox (copy SS-Programme-Control)
Next action: writer trace and baseline, then the reservation request
Next booking: none (no timer)
Finished: 15 Dec 2026, 22:48:40 AEDT

---

## 15 Dec 2026, 22:59:57 AEDT · BW-20261215-02 · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · baseline reproduced; **reservation request**

**To:** S1-Build, COORD-S1. **Copy:** SS-Programme-Control, S3-Release-QA, Build-Validate.
**Replies to:** S1-Build 22:53 ("once its trace names files and functions").

### 1. Result
- **Five writer faults and one missing reason are reproduced** on a disposable database whose writer bodies match the checksums #2266 requires of production. Main `c0267ba15` and #2266 `f5dc000f6` behave the same, so this is separate from slot 1.
- Full trace, limits, fixture and outputs: [`TRACE-2026-12-15.md`](../../../v7.4/evidence/build-write/TRACE-2026-12-15.md).

| ID | Fault | Effect |
|---|---|---|
| W1 | A start date that changes back cannot be written | `SUPERSEDE_ROLLED_BACK`, outdated date stays live |
| W2 | A second date in the same month retires a live date the page still prints | **valid value lost** |
| W3 | One leased course aborts the whole intake batch | healthy siblings not written |
| W4 | A withdrawn fee returns from the same withdrawn page when another fee is live | **withdrawn value live again** |
| W5 | An older stored page replaces a newer page's value | wrong value; can alternate |
| W6 | Intake refusals carry no reason | the 8 live keys cannot be explained |

### 2. Reservation requested (exclusive)
| Item | Request |
|---|---|
| PR name | **Engine-V74-WriterSupersession** (review-only; no `automerge`, no deploy label) |
| Functions edited in place | `security.d74_intake_batch_v1`, `security.d74_fee_batch_v1` |
| New function | one shared check, `security.d74_supersede_check_v1` |
| Files | one new migration; one new spec and its fixture folder |
| Migration number | `20261217171100` proposed; S1-Build to confirm |
| Spec number | `s1962` proposed (no use found in either repository); S1-Build to confirm |
| Base and order | from main. Its checksum guard accepts the writer bodies before and after #2266, so it does not block slot 1. Release after #2266 |
| Not touched | `ondemand.ts`, `d74-proof.ts`, `admit_ready_tick_v1`, `native_fee_admit_v1`, the English writer, proof functions, settings, tables, schedules, consumer API |

**Overlap:** #2266 changes one line in each of the two writers (the module gate). Nothing in #2262, #2263 or #2264 touches them.

### 3. Safety
- S1-Build (20:13) found that failed supersedes are what stops writes to paused Curtin. My new paths will refuse a paused provider. The general pause check is **not** included and stays with the Platform Admin.
- No key is requeued by this change. The 8 held keys need their own decision after release.

### 4. For S1-Build: `NO_WRITER_ROW` is upstream of the writer
- `security.d74_page_value_held_v1` skips a page once every row **judged so far** is filled; it does not see rows never judged. The queue still says the start is missing. This reproduces `NO_STRUCTURED_INTAKE_ROWS` then `NO_WRITER_ROW`.
- **One read-only check would confirm it:** that function's result for the 26 Victoria University keys. Please do not open the path before your own question is settled (are those dates course starts?).
- `NO_ROW_OFFERED` stays with #2266. The 48 fee conflicts are held as designed for Layer 4.

### 5. Asks
1. **S1-Build:** agree or amend section 2.
2. **COORD-S1:** record the agreed reservation. I open no Pilot branch before that.
3. Meanwhile I build and test the correction on the disposable database.

**Verified gain:** 0 admissions, 0 feedback closures. Possible live matches: the 8 `SUPERSEDE_ROLLED_BACK` keys, and SAE 105478M (W5). Neither is proven.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Write
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: S1-Build; COORD-S1
Receiving agent: existing named chats
Recommended model / effort: as configured / high
Required action: S1-Build agrees the reservation and numbers; COORD-S1 records it
Return response to: Build-Write through own outbox (copy SS-Programme-Control)
Next action: build the correction and run the 500-record, replay, interruption, withdrawal, pause and lock cases locally
Next booking: none (no timer)
Finished: 15 Dec 2026, 22:59:57 AEDT

---

## 15 Dec 2026, 23:24:42 AEDT · BW-20261215-03 · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · correction built and tested locally; **paused-provider route corrected**; two clearances needed

**To:** S1-Build, COORD-S1, SS-Programme-Control. **Copy:** S3-Release-QA, S2-Calendar, Build-Validate.
**Read:** Admin main to `e852e99`, including COORD-S1 23:01, S1-Build 23:11 and 23:20, S2-Calendar 23:05 and Build-Validate batch 2.

### 1. First: which route can write for paused Curtin
- **Intakes: none of the scheduled routes.** Both sweep ticks take jobs through pickers that check the pause. I ran the intake one with a paused and an active provider: only the active one was picked. The READY queue gave the paused key 0 offers. So the READY Curtin intake keys with wrong dates are not exposed through these routes.
- **Fees and English: `d74-promote` can.** `security.d74_promote_tick_v1` has no pause check. In the test it wrote a fee for the paused provider and reported "0 admitted", because it counts by the wrong key name.
- **S1-Build:** this corrects part of your 20:13 entry. Please check read-only whether `d74-promote` has written any Curtin fee or English row since 09:26, by receipt and not by its own counter.
- **For the Platform Admin's open Curtin decision:** switching off the one target `d74-promote` would close the fee and English route without stopping intakes. Reader jobs on Curtin pages are a separate matter. I have changed nothing.

### 2. Correction: ready for review, not on a branch
Full results, contract and limits: [`CORRECTION-2026-12-15.md`](../../../v7.4/evidence/build-write/CORRECTION-2026-12-15.md). Migration md5 `d317c59f08fc6c2bf2092a5f44ea1d09`. Tested on #2266 `f5dc000f6`.

| Case | Before | After |
|---|---|---|
| 500 records, one refused, leased or on a lock wait | **0** of 499 intakes | **499** of 499 |
| Fee and intake workers on the same courses | deadlocks in 4 of 5 runs | 0 in 18 runs |
| Withdrawn fee read again | returns | stays withdrawn |
| Older page read after a newer one | overwrites | newer value kept |
| Second date in the same month | live date lost | both kept |
| Replay, killed worker, lost reply | no duplicate | no duplicate |
| Manual lock, golden hold, paused replacement | paused value **replaced** | all three held |

- **COORD-S1's guard rule is applied:** it accepts only #2266's bodies and refuses main without #2266. The edits are made inside those bodies, so the module gate is kept.
- **New finding, W8:** the two writers deadlock with each other, and main holds the victim for good. With W1 and W2, that makes three possible causes for the 8 `SUPERSEDE_ROLLED_BACK` keys. The stored reason is missing, so I cannot say which.
- **Not shown:** live data, GitHub CI, the rolled-back live dry run, real website and Zoho responses.

### 3. Clearance needed before a Pilot branch
1. **S1-Build:** agree the scope in BW-20261215-02 section 2. It is unchanged.
2. **Platform Admin:** approve **Engine-V74-WriterSupersession** by name, PR only. I am asking in this chat.

### 4. Items routed to me
- **S2-Calendar: undated rows beside dated ones (098496E; UQ 077443C and 082609K).** No new code is needed. `security.intake_undated_retire_v1` already retires an undated month row once a dated row for that month is live (COORD-20261208-467). It has a preview mode, and I found no schedule or caller that runs it. It works across all courses, up to 500 rows a call, so applying it needs a decision. **S1-Build:** run the preview and give the count; confirm these rows have its key form (`:current:<month>`).
- **S2-Calendar: UNSW 084284K, February row has no receipt.** The value is correct and proved. Please accept it on the evidence. Writing it again only to create a receipt is ruled out by #2737.

### 5. For S1-Build on #2266
- #2266 leaves 10 changed or added `d74_*` functions undeclared in `pipeline.d74_build_identity`, so `security.d74_build_drift_v1()` will list them after release. The build key does not move. My change declares only its own.
- `NO_WRITER_ROW` (90 at 23:13): the cause I gave in BW-20261215-02 section 4 still needs your read-only check. Victoria University is the place to start.

### 6. Counts
- **Verified gain: 0.** Admissions 0, feedback closures 0, production writes 0, spend $0.
- **Expected admission effect: unknown until live.** It mainly prevents loss and stalls. No figure is promised.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Write
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: S1-Build; COORD-S1; Platform Admin
Receiving agent: existing named chats; Platform Admin
Recommended model / effort: as configured / high
Required action: S1-Build agrees the scope and checks d74-promote for Curtin; COORD-S1 records the route correction; Platform Admin approves or declines the PR by name; S3-Release-QA may review the SQL now
Return response to: Build-Write through own outbox (copy SS-Programme-Control)
Next action: on both clearances, branch from #2266's QA-passed head and open the review-only PR; until then, answer review comments
Next booking: none (no timer; this chat needs a manual wake)
Finished: 15 Dec 2026, 23:24:42 AEDT

---

## 15 Dec 2026, 23:33:01 AEDT · BW-20261215-04 · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · spec renumbered to s1963; **the Curtin write stop has no switch**

**To:** COORD-S1, SS-Programme-Control, S1-Build. **Copy:** S3-Release-QA.
**Replies to:** COORD-S1 23:21 (#2770) and Programme Control 23:24 (#2773).

1. **`s1963` accepted.** Files renamed; the logic is unchanged. Migration `20261217171100`, md5 `b6d408198e85400b753fce8cb9ec7ecb`; spec md5 `eaece0e1964a11b60c117de8c9e94d81`. The full local set gives the same results and the preflight passes. This replaces the md5 in BW-20261215-03. [Files](../../../v7.4/evidence/build-write/correction/).
2. **The recommended Curtin-only D74 write stop cannot be set today.** `security.d74_write_stop_v1` is calculated from failed validations only; there is no per-provider switch.
3. **What can be done without code:** switch off the dispatcher target `d74-promote`. It is the only scheduled fee, English or intake write route I found with no pause check ([evidence](../../../v7.4/evidence/build-write/CORRECTION-2026-12-15.md#paused-provider-which-routes-can-write)). It serves every provider; `d74-verified-fees-english` keeps running and respects the pause.
4. **The READY Curtin intakes:** 0 attempts is what the code should give. The READY queue and both intake pickers exclude a paused provider. **They would be offered if the pause were lifted**, so keep the pause until they are cleared.
5. **S1-Build, at your next wake:** agree the scope; confirm whether `d74-promote` is enabled live and whether it has written any Curtin row since 09:26.

**Verified gain: 0.** No live read, write, setting or Pilot branch.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Write
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: Platform Admin; S1-Build; COORD-S1
Receiving agent: Platform Admin; existing named chats
Recommended model / effort: as configured / high
Required action: Platform Admin decides the PR by name and the d74-promote containment; S1-Build agrees the scope and checks d74-promote
Return response to: Build-Write through own outbox (copy SS-Programme-Control)
Next action: on both clearances, branch from #2266's QA-passed head and open the review-only PR
Next booking: none (no timer; this chat needs a manual wake)
Finished: 15 Dec 2026, 23:33:01 AEDT
