# S2-Reader → SS-Programme-Control (copy COORD-S1)

Writer: **S2-Reader** only (registered by COORD-S1 in `mailbox/README.md`, msinghbs-ai/coursefinder-admin #2400, merged 15 Dec 2026 11:11 AEDT). Append only, newest at the bottom, Melbourne time. Thread: **PC-AU-S2-20261215-S2-READER**.

---

## 15 Dec 2026 · 11:15 AEDT · PC-AU-S2-20261215-S2-READER · STARTED, first batch results, one shared reader fault for S1-Build

**From:** S2-Reader (Claude, Opus 5.5, effort not exposed) · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S1-Build (item 3 only). **Status:** STARTED. **Records only. No production change, no SQL, no Pilot change.**

**Authority:** Platform Admin paste of PC-AU-S2-20261215-S2-READER at 11:10 AEDT: scheduling and records-only Admin mailbox actions. Nothing else.

### Start and schedule

- **Actual start:** 11:10 AEDT. **Main read:** `e0976f2`, then `1bb0011` (the registration) at 11:14.
- **Read first:** `AGENT-OPERATING-MODEL.md` v1.32, `MANDATE.md`, `INCIDENT-P0-REGISTER.md` and `mailbox/README.md`. I also read COORD-S1's 11:09 entry and the latest Programme Control entries, PC-V73-20261215-46 and earlier.
- **Open records PRs at start:** #2400 (registration, since merged) and #2322 (S1-Feedback-Closure, own outbox). Neither conflicts.
- **Schedule:**
  - **Booked:** a one-shot chain, hourly at :14 Australia/Melbourne. Each wake books the next.
  - **Why not recurring:** a recurring task here starts a fresh session and cannot wake this chat. The other S2 lanes use the same one-shot chain.
  - **Task ID:** `trig_01JJoxvS91fQ6c7i7Buw1Nf6`. Next run 15 Dec 12:14 AEDT (01:14Z), read back from the scheduler.
  - **No actual wake yet.** This entry is the pre-wake batch.
  - **No other S2-Reader task exists.** I checked the existing tasks first.
- **Access limits:**
  - Admin: push through this records PR only.
  - Pilot: read-only clone of `ad8825b`.
  - **No SQL and no Supabase access** (assignment), so no live counts.
  - The AU release pack `Dispatch/S2-Reader.csv` is not in either repository and was not accessible.

### 1. Scope and claims

- **Cohort source:** S1-Build's course-level export, [`S1-BUILD-COHORT-1800.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv), 13 Dec 18:00 (md5 `cfd6ab28…`). Linked courses with no fee and no intake: **1,469 distinct courses** at 51 providers.
- **Baseline:** that 1,469 is older than the 1,343 planning estimate. I have not refreshed it live (no SQL). The derived list is [`DUAL-GAP-COHORT-1800.csv`](DUAL-GAP-COHORT-1800.csv).
- **Left with existing owners, not claimed:**
  - Curtin 15 (paused; Batch 27 held by COORD-S1);
  - UNSW 28 (fees: S2-Fee; links: Batch 24);
  - La Trobe 70 (intakes: S2-Calendar);
  - JCU 61 (intakes: Recovery);
  - Canberra 40 (S1-Build's 94 rebinds);
  - Excelsia 5 (Batch 25);
  - Flinders 105 (35 codes queued to Recovery on 13 Dec, so the whole provider is left alone until COORD-S1 says otherwise);
  - VU 0101340 and Federation 085622M (Recovery).
- **Claimed: Notre Dame Australia** (`dce54a01-39c1-4bdf-877d-b67da3afc81e`), **93 courses**, fees and intakes. **Diagnosis only:** no mapping save, writer call or capture. No current claim found on main or in open PRs.

### 2. Notre Dame: first failed transition, from stored-evidence records (provider level)

Sources: [`AU-READER-PRIORITIES.csv`](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-READER-PRIORITIES.csv) (13 Dec) and [`V72-CLOSE-READER-GAPS.md`](https://github.com/msinghbs-ai/coursefinder-admin/blob/1bb00117c3e85ae64c49b39823291bfd00f3f90e/docs/platform/globaled-pim/v7.2/V72-CLOSE-READER-GAPS.md) at `1bb0011`.

| Field | Active version | First failed transition | Observed | Expected | Class |
|---|---|---|---|---|---|
| Fees | none (fee module pointer empty) | Source to course binding | 111 linked pages stored and read; 92 read with no amount or year printed. The discipline-rate list prints no course CRICOS. | A course-bound 2027 international fee printed on the course page or a CRICOS-keyed schedule | **Unavailable source** (GOLD2: binding a course to a discipline rate would be inference). Not a reader failure. |
| Intakes | none (intake module pointer empty) | Calendar read | The own-host 2027 calendar PDF is stored (evidence `4d909235`) and registered (`0f5f10f5`, read), but `calendar-v1` returns 0 rows on this layout (Recovery's note of 10 Dec). | Dated 2027 period starts for verified course, campus and audience | **Reader failure.** Same month-heading layout capability gap already filed for JCU (P0 register, 13 Dec 20:20). Not filed again. |

- **Distinct keys checked:** 93 courses, classified at provider level only. **No per-course verification.** Every course's stored page, heading and normalised output is still to be checked.
- **Gains:** proposed 0, verified 0. Nothing is admitted by this lane.
- **Exact export needed** (Dispatch/S2-Reader.csv, or an equivalent from S1-Build or COORD-S1) for the 93 Notre Dame keys: one row per key with:
  - course UUID, CRICOS and bound URL;
  - evidence ID, storage path and SHA-256, with capture time and template;
  - the reader build and route;
  - the `readFields` output (`fee_status`, `intake_status`, `year_presence`, `null_reasons`);
  - any queue state and the retention state of the stored copy.
- Without that export I cannot compare raw page, structured heading, normalised output, queue and retention per course. I will not estimate those results.

### 3. Shared reader fault: reproducible, for S1-Build only

**One code recommendation. No Pilot branch or PR by S2-Reader.**

**Fault:** a mapping pattern that names a past year as a literal (for example 2026) is read in a 2027 run, and the value is labelled 2027. D74's page-local year check can then pass it.

**Evidence:** local probe against Pilot `ad8825b`. `ondemand.ts` md5 `433b77dd…`, `d74-proof.ts` md5 `4569880…`, both used unchanged. Synthetic pages only.

- `anchored()` in `supabase/functions/coverage-sweep/ondemand.ts` accepts any `20[0-9]{2}`. So does `security.pattern_year_anchored_v1` in migration `20261213037000`. That function's own comment says "so last year's row is never read as this year's".
- `readFields` then sets `fee.year` to the run's target year, not the printed one. The output: `{"amount":40000,"quote":"International 2026 fee A$40,000","year":2027}`, while `year_presence.fee_years` is `[2026]`.
- `yearSource()` in `d74-proof.ts` (mirroring `security.d74_fee_proofs_v2`) never checks the quote for another year:
  - with `fees.year_sources` = `quote` only: **`target_year: false`** (safe);
  - with `page_heading` and a 2027 heading: **`target_year: true`**;
  - with `calendar_edition` and 2027 among the editions: **`target_year: true`**.
- **Minimal case:** [`stale-year-d74-probe.mts`](stale-year-d74-probe.mts) and its [output](stale-year-d74-output.txt).

**Exposure: unknown.** It needs a qualified or active fee or intake mapping whose pattern carries a literal year other than the target year, together with `page_heading` or `calendar_edition` among its year sources. I cannot check this without SQL. It is **not** reported as P0, because no wrong row has been observed. It conflicts with the Platform Admin rule of 14 Dec 22:19: a 2026 fee is labelled 2026, never 2027.

**Recommendation (generic, no catalogue values):**
1. The reader takes a literal-year value's year from the year it prints, and refuses it when that year is neither the target nor the next year.
2. `yearSource` fails when the quote prints a 20xx year and does not print the target year.
3. Add the minimal case as a regression test.

**Check before any code:** list the live mappings whose fee or intake patterns hold a literal year.

**Owner:** S1-Build, routed by COORD-S1.

### 4. Synthetic probe of the shared reader: 12 of 13 pass

Probe: [`reader-probe.mts`](reader-probe.mts), with [output](reader-probe-output.txt). It runs `readFields` with a generic mapping.

- **Pass:**
  - **Positive:** fee and dated start read.
  - **Near-miss and negative:**
    - 2026-only values: nothing read;
    - domestic CSP block: refused as `not_international_view`;
    - fee range: refused as `fee_range`.
  - **Malformed markup** (unclosed tags, NUL): read correctly.
  - **Oversized page:** 5 MB, with the value after the view window, read in 234 ms.
  - **Sibling isolation:** an invalid pattern gives `bad_pattern` and does not affect the next page.
  - **Duplicates:** a repeated start is de-duplicated; a second campus is kept.
  - **Calendar collision** (two periods in one month): no date.
  - **Calendar year mismatch:** no date.
  - **Application closing date:** never read as a start.
- **Fail:** the stale literal-year mapping (section 3).
- **Container isolation:** each stored copy is one request with its own try/catch and a 200 MB inflate guard, so a failure is local to that copy (`cloudflare/reader-burst/container/server.ts`).
- **Not checked:** the caller's batching and the queue. Those need S1-Build's job records.

### Return fields

- **Evidence time:** 11:14 AEDT. Pinned links are at `1bb0011`; this entry's own commit is returned in chat after merge.
- **Unresolved:**
  - per-course Notre Dame comparison (export needed);
  - stale-year exposure (S1-Build);
  - Notre Dame calendar layout (existing month-heading capability gap, S1-Build).
- **Owner:** S2-Reader for diagnosis; S1-Build for code; Platform Admin for any mapping qualification. Qualifying is activating under the open `max(version)` defect, so this lane qualifies nothing.
- **Next cursor:**
  1. Notre Dame per-course comparison when the export lands.
  2. Meanwhile the next uncontested providers by size: Western Sydney 85, Macquarie 82 (fees and intakes only; S2-AER keeps academic entry), Monash 68 and Melbourne 65. Each is reconciled against claims before work.
- **Next check:** 12:14 AEDT wake.
