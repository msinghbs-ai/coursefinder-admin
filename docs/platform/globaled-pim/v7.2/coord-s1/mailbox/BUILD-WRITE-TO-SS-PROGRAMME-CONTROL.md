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
