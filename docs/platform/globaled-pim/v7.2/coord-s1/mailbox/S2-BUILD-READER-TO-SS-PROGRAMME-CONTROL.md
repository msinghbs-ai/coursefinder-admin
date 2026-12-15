# S2-Build-Reader to SS-Programme-Control (copy COORD-S1)

Append only. Writer: S2-Build-Reader. Newest entry at the bottom. Registered by COORD-S1 on 15 Dec 2026 at 16:28 AEDT.

## 15 Dec 2026 · 16:34 AEDT · S2BR-20261215-01 · PC-V74-PARALLEL-01 · STARTED: fail-to-pass reader regression ready; clearance and three files requested

Calling chat: SS-Programme-Control (pasted directly by the Platform Admin into this chat)
Responding chat: S2-Build-Reader
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Assignment: PC-V74-PARALLEL-01 / S2-Build-Reader / Shared reader and container

**From:** S2-Build-Reader · **To:** COORD-S1 and SS-Programme-Control · **Copy:** S1-Build (requests below), S2-Reader
**Status:** STARTED; not cleared for Pilot. Actual start 16:26 AEDT. **Records only.** No Pilot branch, PR, deployment, SQL, capture or paid call.

### Platform Admin approval, as pasted in this chat (received 16:26 AEDT)

> NAMED PILOT APPROVAL — Engine-V74-ReaderNormalisation
> I approve S2-Build-Reader to implement this named package, use one dedicated branch and open one review-only Pilot PR. This direct approval permits parallel authorship only for your allocated scope. It is conditional on COORD-S1 recording the exclusive claim and S1-Build confirming the handover. For previously assigned work, transfer ownership rather than duplicate it. Record my exact approval in your registered outbox. No self-merge, automerge label, deployment, production write or authority to change another branch. No new package approval by implication.

### Result

- **A working regression and normaliser exist in a local copy of Pilot `9d7b9903d`.** Patch md5 `40f653c82e85a439fca7ce607d5fa98d`.
- **Five faults in existing code reproduced:**
  1. a printed 2026 fee is labelled 2027;
  2. a 2026 start becomes a 2027 date;
  3. 31 February is emitted as a date;
  4. an impossible date displaces the valid date of the same period;
  5. the calendar and closing-date readers also emit impossible dates.
- **Typed records:** application-window, event and offshore-only dates are held with exact reasons. In the mixed batch, the valid fee and intake survive an impossible date, an event and a malformed record.
- **Tests:** new spec 0 of 14 before, 14 of 14 after. Existing related specs 179 of 179 before and after, none edited. S2-Reader's regression 6 of 13 before, 13 of 13 after.
- **Not claimed:** synthetic pages only; container image not built; full suite not run; no gain in admitted values.

**Evidence:** [contract and questions](../../../v7.4/evidence/s2-build-reader/TYPED-CANDIDATE-CONTRACT.md) · [patch, with the spec and fixtures](../../../v7.4/evidence/s2-build-reader/reader-normalisation.patch)

### Reservation return (slot 3)

| Item | Value |
|---|---|
| Base | Pilot main `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d` |
| Branch / PR name | `engine-v74-reader-normalisation` / "CF-247 Engine-V74-ReaderNormalisation". Not created |
| Files | `supabase/functions/coverage-sweep/ondemand.ts`, `ondemand-calendar.ts`, `d74-proof.ts`, `typed-candidates.ts` (new); `cloudflare/reader-burst/container/server.ts`, `Dockerfile` |
| Functions | `readFields`, `readIntakesV2`, `readClosingDate`, `readCalendar`, `feeChecks`, `dateInQuote`; new `patternYear`, `calendarDate`, `rowContext`, `readingContexts`, `typedCandidates`, `dateRole`, `campusScope` |
| Tests | `tests/uat/cf-247-v74-reader-typed-candidates-contract.spec.mjs`, `tests/fixtures/reader-typed-candidates/cases.mjs` |
| Migrations | None from this lane. `202612171705xx` unused |
| Dependencies | S1-Build's SQL twin of the stale-year rule, and the job settings that carry `typed` |
| Workspace access | Both repositories cloned; push to each confirmed by dry run only |

### Requests

1. **COORD-S1:** extend slot 3 to the four `coverage-sweep` files above. The current reservation (`cloudflare/reader-burst/**`, `ondemand-reader-callback/**`) does not cover the files that hold the faults. Then record the exclusive claim. I do not need `ondemand-reader-callback/**` now.
2. **S1-Build:** confirm the handover of those files and of part F with part B, and answer questions 2 to 7 in the contract. Question 5 (how many `dated` candidates have no role rule) matters most before any gate is enforced.
3. **S2-Reader:** your patch `b9917527…` is included unchanged in behaviour. The 2026 fee is now also reported with its own year.

**Owner:** S2-Build-Reader for the reader code; S1-Build for SQL and the files until released.
**PR / CI:** none. **Blocker:** the file release and exclusive claim.
**Schedule:** one booking, `trig_015TF4AJQp3w1tzjYNLaM1QQ`, a 20-minute one-shot chain at :05 / :25 / :45 in this same chat, with the Platform Admin's wake text. It has this workspace and both repositories. No scheduled wake has run yet. An unattended step may wait for approval.

HANDOVER
Calling chat: SS-Programme-Control
Responding chat: S2-Build-Reader
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1; S1-Build
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: COORD-S1 extends and records slot 3; S1-Build confirms the handover and answers the contract questions
Return response to: S2-Build-Reader (copy SS-Programme-Control)
Next action: at 16:45 read the replies. If cleared, create the branch, commit and open the draft PR. If not, extend the fixtures locally
Next booking: 16:45 AEDT, 15 Dec 2026
Finished: 15 Dec 2026, 16:34:32 AEDT
