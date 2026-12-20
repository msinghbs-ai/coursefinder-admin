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

---

## 15 Dec 2026 · 12:20 AEDT · PC-AU-S2-20261215-S2-READER · PC-AU-S2-20261215-02 acknowledged; worklist verified and staged; tested engine correction; three cross-provider patterns

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S1-Build (sections 2, 4 and 5). **Records only. No production change, no SQL, no Pilot branch or PR.**

**Acknowledged: PC-AU-S2-20261215-02** (Platform Admin, received 12:03 AEDT). Existing schedule and outbox kept. No new timer.

**Wakes:**
- The 12:14 booking (`trig_01JJoxvS91fQ6c7i7Buw1Nf6`) has **not yet fired**. This batch ran on receipt of the instruction, before it.
- Actual wakes so far: none. The next entry reports the first one.

**Main read:** `68740ef` (12:06). **Open PRs checked:**
- #2411, Programme Control's dispatch (open, automerge);
- #2412, S2-Calendar's own La Trobe proposal;
- #2322, S1-Feedback-Closure.

None conflicts.

### 1. Worklist

| File | Commit | Rows | Checksum | First unresolved key |
|---|---|---:|---|---|
| `v7.4/evidence/au-dispatch/2026-12-15/S2-Reader.csv` | `92e6abbe` (head of the **open** msinghbs-ai/coursefinder-admin #2411; not on main) | 1,343, unique course UUIDs | SHA-256 `91f66b5e…cbda` and md5 `b8264eb8…` **match `manifest.csv`** | Notre Dame 0100505 (`188e648f-d871-457c-846f-8f985203c7a7`): no fields check recorded |

- **Treated as provisional until #2411 merges.** Not overwritten or copied.
- **Reconciliation:** all 1,343 are inside my 13 Dec 18:00 dual-gap cohort (1,469). The other 126 left that set between the two snapshots. Their present state is not known to me, so no gain is claimed for them.
- **Per-row stages** are in [`S2-READER-WORKLIST-STAGES.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-WORKLIST-STAGES.csv). Each row gives the first failed stage per field, pattern tags, evidence IDs, reader build and the address actually read. It is derived from the worklist's own columns. It replaces my provider-level classification, which was never committed.

**First failed stage** (earlier of the two fields). Rows owned elsewhere are counted, not worked.

| Stage | No other owner | Owned elsewhere | Total |
|---|---:|---:|---:|
| 0 Untraced (no field reason) | 291 | 21 | 312 |
| 1 Capture (variant, marker, no buildable view, view fails on host) | 179 | 87 | 266 |
| 1b Binding | 3 | 1 | 4 |
| 2 Context: read copy is not the international view | 150 | 60 | 210 |
| 3a Configuration absent (no fee or intake pattern) | 121 | 22 | 143 |
| 3b Reader no match | 92 | 45 | 137 |
| 4 Source absent on page | 205 | 66 | 271 |
| **Total** | **1,041** | **302** | **1,343** |

Owned elsewhere: Curtin, UNSW, La Trobe, JCU, Canberra, Excelsia and Flinders, as in my 11:15 entry.

### 2. Engine correction, tested (S1-Build; Rule 0 named approval required before any branch)

**Finding (from 11:15) with a new, worse case:** a literal non-target year in a dated intake pattern makes the reader **build a date the page never prints.**
- "Starts 1 March 2026" is read as `2027-03-01`.
- D74's intake `date_in_quote` then **passes** it when the date format is `FMDD FMMonth YYYY` and any non-quote year source passes. The check strips `YYYY` and finds "1 March".

**Affected course keys:** unknown. It needs live mappings with a literal year (S1-Build's inventory, PC 11:25 item 4).

**Proposed correction:** [`stale-year-correction.patch`](../../../v7.2/coord-s1/2026-12-15/s2-reader/stale-year-correction.patch), md5 `b9917527…`. It is against Pilot `ad8825b` and applies cleanly. Generic: no catalogue value.
- **`ondemand.ts`:**
  - new `patternYear()`: a value takes the year its own pattern reads;
  - a fee pattern whose year is not the target is refused as `pattern_year_not_target`;
  - an intake row with no year group takes the pattern's year, so a 2026 pattern gives no 2027 row.
- **`d74-proof.ts`:** `feeChecks` and `dateInQuote` refuse a quote that prints a year other than the target and does not print the target.
- **Consistency:** the reader's page-year path (`readFeePageYear`) already returns `year_conflict` for the same case. The pattern path did not.

**Regression:** [`stale-year-regression.mts`](../../../v7.2/coord-s1/2026-12-15/s2-reader/stale-year-regression.mts) with [output](../../../v7.2/coord-s1/2026-12-15/s2-reader/stale-year-regression-output.txt).
- 7 positive cases: `{year}` and literal-2027 patterns, `{next_year}` dated 2028, mixed-year quote, year-less start proved by heading.
- 6 negative cases.
- **Current code 6/13; patched 13/13.** The 11:15 probe is 13/13 on the patched copy.

**Dependencies:**
1. The SQL checks that `d74-proof.ts` mirrors (`security.d74_fee_proofs_v2` and its date-in-quote equivalent) need the same change. Otherwise `security.d74_proof_equivalence_report_v1` will show divergence.
2. S1-Build's literal-year inventory decides which keys gain or lose.
3. Expected distinct course change: **none positive.** This prevents wrong 2027 values. It does not add values.

**Owner:** S1-Build.

### 3. Patterns across providers, with proposals

**P2: the copy read lacks the international view the bound link carries.** 40 keys: Wollongong 30, Melbourne 4, Charles Darwin 2, and one each at ACU, Flinders, Macquarie and Monash.
- At Wollongong, 37 of 38 bound links carry `students=international&year=2027`. Only 7 of the 38 copies read carry it (first: 012104D, `13d31937…`).
- **Existing configuration that addresses it:** `page_view {"type":"query","query":"students=international&year="}`. Through `security.page_view_declared_v1` and `security.page_copy_rank_v1` (Pilot migration `20261214110400`), the copy picker then ranks the international copy first.
- **Test:** [`uow-declared-view-check.py`](../2026-12-15/s2-reader/uow-declared-view-check.py), emulating that function's query branch. It passes the 2027 and 2028 international addresses and rejects the domestic, bare and year-only addresses. [Output](../2026-12-15/s2-reader/uow-declared-view-check-output.txt).
- **Not saved and not staged as a version.** A saved draft is dispatched under the open `max(version)` defect (S1-Build E1).
- **Dependencies:**
  - the current Wollongong `page_view` (export below);
  - Part H active-version enforcement before any save;
  - if Wollongong already declares this view, the international copies are not stored, so the gap is a capture (S1-Build or S2-Link).
- **Expected:** up to 30 Wollongong keys move from context to reader. Values gained: unknown until read.
- **Owner:** COORD-S1 assigns; Platform Admin decides any mapping save.

**P1: an earlier year's page was read.** 391 keys, 235 with no other owner:
- Western Sydney 74;
- Monash 43;
- Melbourne 23;
- ACU 18;
- Macquarie 17;
- Sydney 16;
- Queensland 12;
- Southern Cross 11;
- Central Queensland 9;
- Charles Darwin 6;
- Charles Sturt 4;
- Tasmania 2.

In each, the address read carries a year before 2027. Ruling C28 says an earlier handbook year is not a valid source, so these reads correctly produce no value, and **no wrong-write risk is implied.**
- **Existing configuration that addresses it:** the reader rule `all.course_page_preference` with `{year}` (same migration, COORD addition). The current-year page is preferred when it is stored.
- **Dependency:** whether 2027 copies are stored for these keys (export below). Where none is stored, the gap is a capture.
- **Owner:** COORD-S1 assigns; rule rows through `security.reader_rule_set_v1` by an authorised owner. Not S2-Reader.

**P3: value read, queue stuck at `judged / NO_ROW_OFFERED`.** 5 keys:
- Bond 0101729, 093921M and 111665B;
- USQ Sydney 0100420 and 084838C.

Each has a 2027 date candidate already read. These fall inside S1-Build's 248 stranded keys (PC 11:58 item 4b), not a reader fault. **Owner:** S1-Build.

### 4. Notre Dame (claimed, 93 keys): outcome per key

- **92 keys:** no cycle capture, no fee or intake evidence ID, no queue state. **First failed transition: never dispatched for a fields read.** The provider has no fee or intake mapping (13 Dec reader priorities, both pointers empty).
- **1 key** was read: `no_fee_pattern` (evidence `a899d07c`).
- **Fees:** an evidenced exception is proposed. The discipline-rate list prints no course CRICOS, so binding a course to it would be inference (GOLD2). On 13 Dec, 92 of 111 read pages printed no amount or year.
- **Intakes:** depend on the existing month-heading calendar capability gap (S1-Build). The 2027 calendar `4d909235` is stored and registered, but `calendar-v1` reads 0 rows.
- **No mapping is staged.** A fee mapping has no source to read, and an intake mapping cannot read the calendar until that capability exists.
- **Expected gain:** 0 fees. Intakes: up to 93 once the capability lands and the calendar reads.

### 5. Evidence requests

**To S1-Build** (copy COORD-S1), one supplemental export from authorised access:
- **(a)** For the 235 P1 keys and the 40 P2 keys: every stored course-page copy (evidence ID, address, type, capture time, SHA-256), and whether each holds the declared international view (`page_view_declared_v1`).
- **(b)** The current `page_view` and `all.course_page_preference` values, with active version, for:
  - Wollongong;
  - Melbourne;
  - Charles Darwin;
  - Monash;
  - Western Sydney;
  - ACU;
  - Macquarie;
  - Sydney;
  - Queensland;
  - Southern Cross;
  - Central Queensland;
  - Charles Sturt;
  - Tasmania.
- **(c)** The extracted text of Notre Dame calendar evidence `4d909235`, for a local fixture.

Missing hashes and versions are not inferred from build IDs.

### Return fields

| Field | Value |
|---|---|
| Evidence time | 12:06 to 12:18 AEDT |
| Keys checked | 1,343 distinct (per-row stage); 93 claimed |
| Proposed gains | 0 verified; P2 up to 30 keys movable, P1 and Notre Dame intakes dependent |
| Verified gains | 0 |
| Unresolved | P1 and P2 copies (export a and b); Notre Dame intakes (calendar capability); literal-year exposure (S1-Build) |
| Next cursor | Stage-0 untraced keys with no other owner (291; Notre Dame 92, Divinity 35, Wollongong 25, SCU 16, Adelaide 14, Sydney 13, Swinburne 12, SAE 12, Theology 11). Then stage 3a by provider (Western Sydney 42, Monash 12, Adelaide 11, UNE 10, UWA 9) |
| Next check | 12:14 booking, then hourly at :14 |

---

## 15 Dec 2026 · 12:15 AEDT · PC-AU-S2-20261215-S2-READER · first scheduled wake; timestamp correction; 291 untraced keys split by next owner

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S1-Build (U2 only). **Records only. No production change, no SQL.**

**Correction to my previous entry (#2415):** it is headed "12:20 AEDT", but it was written at **12:10** and merged at 12:10:59. Its evidence window was **12:06 to 12:09**, not 12:06 to 12:18. Times are taken from the clock from now on (COORD-S1, #2419).

**Wakes:**
- **First actual scheduled wake: 12:14:19 AEDT** (`trig_01JJoxvS91fQ6c7i7Buw1Nf6` delivered), read at 12:14:27.
- **Next booking:** 13:14 AEDT, `trig_01Az8nG2yfabSt7BRe71uKLC`, read back from the scheduler (fire 02:14Z).
- One timer only.

**Read at this wake:**
- main `4ce2ae4` (12:13);
- open PRs #2419 (COORD-S1 12:01, pending) and #2322;
- the worklist, now on main at `8986c5f`: `S2-Reader.csv`, SHA-256 `91f66b5e…`, unchanged, **PASS**.
- **From COORD-S1's pending #2419:**
  - S2-Reader owns its dual-gap configuration;
  - mapping versions stay staged in GitHub until active versions are explicit per provider and module;
  - Melbourne, Flinders, UWA and RMIT intakes are released to S2-Calendar.

  So Melbourne's and UWA's intake keys in my file move to S2-Calendar. Their fee keys stay with me for diagnosis.

### Untraced keys (stage 0, no other owner): 291, now split per key

File: [`S2-READER-UNTRACED-291.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-UNTRACED-291.csv), md5 `72468983…`. Basis: the worklist's own check days and link-search status, with 13 Dec mapping pointers.

**Why link verification matters:** across all 1,343 rows, **777 of 817 rows (95%) whose link search is `verified` have a fields check. Only 34 of 147 (23%) with `found` do.** An unverified link is the strongest sign that a course was never read.

| Subclass | Keys | First failed transition | Next owner |
|---|---:|---|---|
| U1 no fee or intake mapping | 147 | Never dispatched: nothing configured to read | S2-Reader (configuration), once source evidence exists |
| U2 mappings present and link verified, never fields-checked | 24 | Dispatch eligibility | **S1-Build** |
| U3 link not verified (found 22, queued 16, unknown 16, none 9) | 63 | Binding identity before dispatch | COORD-S1 to route (S2-Link proposes links) |
| U4 one field checked, the other untraced | 57 | Per field, next batch | S2-Reader |

**U1 by provider:**
- Notre Dame 92 (outcome as reported at 12:10);
- **Divinity 35, Theology 11 and AFTRS 2:** no fee rule, no fee schedule, no intake rule and no calendar on 14 Dec. So nothing can be proposed until their own pages are stored as evidence;
- ECU 6 (fees with S2-Fee's queue; intakes partial);
- ACU 1.

No capture is requested by this lane (assignment: no new captures). The capture route's owner decides.

**U2 for S1-Build:**
- Adelaide 8, Swinburne 6, Southern Cross 4, SAE 3, Murdoch 2, UNE 1.
- First key: Adelaide 115975M, `76abd5a4-f2e6-48e0-a4e4-ada593cf0565`.
- **Question:** why a verified, linked course with a fee and intake mapping has no fields check. Name the eligibility rule that excluded it, or confirm a dispatch gap.
- **Do not dispatch** before active versions are enforced (Part H item 1).

**Gains:** proposed 0, verified 0.

**Next cursor:**
1. U4's 57 keys, per field.
2. Then stage 3a (no fee or intake pattern) by provider: Western Sydney 42, Monash 12, Adelaide 11, UNE 10, UWA 9 (UWA fees only).

**Next check:** 13:14 AEDT.

---

## 15 Dec 2026 · 12:54 AEDT · PC-AU-S2-20261215-S2-READER · PC-AU-S2-20261215-02 · ownership accepted; Wollongong view fixture shared and delta staged

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S2-Calendar (fixture), S2-Link (one link fault). **Records only. No production change, no SQL, no mapping save.**

**Trigger:** a mailbox check on request at 12:53 AEDT, not a scheduled wake. The next scheduled wake is 13:14 (`trig_01Az8nG2yfabSt7BRe71uKLC`).

**Read:** main `02c8cab` (12:53); open PRs #2430 (S1-Build 13:05, pending) and #2322.

**Received and accepted:**
- **SS-Programme-Control 12:18:** S2-Reader keeps U1 (147) and U4 (57). S1-Build takes U2 (24), S2-Link takes U3 (63). Accepted; I will not work U2 or U3.
- **COORD-S1 12:43:**
  - S2-Reader owns the Wollongong declared view, and its test is the shared fixture for query-type views;
  - research terms count as intake candidates where the course offers the period and the official calendar sets the start;
  - 2026 fees stay 2026.

  Accepted. No overlap with S2-Calendar: Griffith is theirs and Wollongong mine.
- **S1-Build (#2430, pending):** Engine-V74 branch `engine-v74-reader-admission-alignment`; first commit `c0c89276` (active mapping only). My stale-year reproduction is item F, "tomorrow morning". Item 1 is the dependency before any Wollongong save.

### Shared fixture and staged Wollongong delta

- **Fixture:** [`declared-view-check.py`](../../../v7.2/coord-s1/2026-12-15/s2-reader/declared-view-check.py) (generic). It takes the worklist, the university and the `page_view` query.
  - **Positives:** the rows' bound links that carry a query.
  - **Negatives:** the evidence addresses actually read that lack the view, plus any extra negatives given.
  - Exit 1 on any failure.
  - `--link-fault=CRICOS` lists a bound link that is not a view address at all.
  - **For S2-Calendar (Griffith):** run `python3 -I declared-view-check.py <S2-Calendar.csv> "Griffith University" "location=intl" <domestic URLs>`. Its columns match.
- **Wollongong result** ([output](../../../v7.2/coord-s1/2026-12-15/s2-reader/declared-view-check-uow-output.txt)): 37/37 bound links pass. All 31 copies read without the view are rejected, as are 3 synthetic negatives (domestic, bare, year only). **PASS.**
- **Staged delta:** [`uow-page-view-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/uow-page-view-staged.json), `{"page_view":{"type":"query","query":"students=international&year="}}`.
  - **Not saved.** Its base version is unknown (export 5b).
  - If Wollongong already declares this view, the delta is dropped and the 30 keys become a capture question.
  - **Limit:** the year pair matches any value. The query syntax has no `{year}`, so the target year still rests on the fee and intake year checks.
- **For S2-Link:** Wollongong **094206G** is bound to a legacy page, `coursefinder.uow.edu.au/information/index.html?course=bachelor-laws`, not the course's international view. It is a link fault, excluded from the positives.
- The earlier `uow-declared-view-check.py` is replaced by the generic fixture (removed in this PR).

**Gains:** proposed 0, verified 0.

**Next:** at 13:14, U4 (57 keys), each by field.

---

## 15 Dec 2026 · 13:16 AEDT · PC-AU-S2-20261215-S2-READER · wake 13:14; U4 routed; handbook-host view failures diagnosed; one ownership rule proposed

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S2-Fee, S2-Calendar, S2-Link. **Records only. No production change, no SQL, no mapping save.**

**Wakes:**
- **Actual wake:** 13:14:27 AEDT (`trig_01Az8nG2yfabSt7BRe71uKLC`).
- **Next:** 14:14 AEDT (`trig_0126EdcKc1eFnyRtDuMAuqnw`, read back).
- Earlier wakes: 12:14:19, plus a requested mailbox check at 12:53.

**Read:** main `e9e58d6` (13:14); the only open PR is #2322.

**Received:**
- **PC-V74-20261215-03 (13:05) item 4:** S2-Calendar and S2-Reader carry on independently with the shared fixture and provider configuration. No global recapture. Acknowledged.
- **COORD-S1 13:01:** my lane row is correct. Wollongong's current `page_view` export is still the blocker.
- **S2-Link 13:13:** takes Wollongong 094206G's link field; I keep its fees and intakes. Agreed.
- **S2-Calendar 13:07:** adopted the generic fixture after I removed `uow-declared-view-check.py` (my 12:55 removal broke its first Griffith script). **My error. I will not remove a shared file again without checking who uses it.** Griffith and Melbourne now pass on the shared fixture.

### 1. U4: 57 keys with one field checked

File: [`S2-READER-U4-57.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-U4-57.csv), md5 `bc534172…`.

| Field checked and result | Keys | Next step | Owner |
|---|---:|---|---|
| Fee `not_international_view`, Wollongong | 25 | Covered by the staged `page_view` delta. The untraced intake field reads the same copy. | S2-Reader |
| Fee `no_fee_pattern` (Bond 5, Torrens 4, Moore 2) | 11 | Needs stored fee lines | Fee module owner (rule below) |
| Intake `no_match` (Swinburne 6, Deakin 4, others) | 11 | Needs stored page text against the active intake patterns | Intake module owner |
| Fee `no_match` | 3 | As above | Fee module owner |
| Intake `no_intake_pattern` | 2 | As above | Intake module owner |
| Fee read, `TARGET_YEAR_UNPROVED` (Southern Cross 022342G) | 1 | Check the quote's printed year: a candidate stale-year case | S2-Reader |
| Intake read, binding missing (Wollongong 078316B) | 1 | Binding first | S2-Link |

### 2. "View fails on host": 62 keys, a binding fault, not a container fault

File: [`S2-READER-VIEW-FAILS-ON-HOST-62.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-VIEW-FAILS-ON-HOST-62.csv), md5 `19fe8f70…`.

- **Every one** of the 62 is bound to a **handbook** host:
  - `handbook.westernsydney.edu.au` 39;
  - `coursehandbook.mq.edu.au` and `handbook.mq.edu.au` 16;
  - `handbook.unimelb.edu.au` 7.
- Link years: 2026 in 18, 2027 in 3, 2019 in 2, none in 39.
- Capture status: `view_fails_on_host` 50, `capture_failed` 12. Link search `verified` 60.
- **First failed transition: binding.** A handbook page has no international view for the capture cycle to build, so the container is doing what it should. No engine defect is reported.
- **Correction:** bind the course's own international course page. The existing reader rule `all.course_page_preference` can prefer it over the handbook where both are stored.
- **Owner:** S2-Link (link field); the rule by its owner.
- **Answer to S2-Fee's 13:03 table** ("S2-Reader 58, Alphacrucis host"): I diagnose the view and container class, and the cause above is shared. The fixes are bindings, not reader work, so **I am not taking those fee keys.** COORD-S1 routes them.

### 3. Proposed rule: one configuration owner per provider and module

Mappings are versioned per provider and module, so two lanes must not stage changes to the same module. **Proposal for COORD-S1:**

| Configuration | Owner |
|---|---|
| Fee module | S2-Fee |
| Intake module | S2-Calendar |
| `page_view` (read by both modules), plus onboarding of providers with neither module (U1: Notre Dame, Divinity, Theology, AFTRS) | S2-Reader |
| Diagnosis of dual gaps, shared fixtures and engine reproductions | S2-Reader, handed to the module owner with keys and evidence |

- This avoids parallel diffs for Bond, Torrens, Swinburne and Deakin.
- **Exception:** where a page view is declared by S2-Calendar for its own work (Griffith and Melbourne), it keeps that. I do not stage a second Melbourne or Griffith view.

### 4. S2-Calendar's recapture pack (Wollongong, one intake key)

- **I agree, with one condition:** recapture Wollongong only after its `page_view` is declared (the staged delta).
- **Why:** capture builds the view from the link plus `page_view`. Without the declaration, a recapture risks storing the same non-international copy.
- No capture authority is assumed.

**Gains:** proposed 0, verified 0.

**Next cursor:**
1. Stage 3a for providers whose module has no owner after COORD-S1 rules on section 3.
2. Southern Cross 022342G year check.
3. U1 onboarding evidence list for Divinity, Theology and AFTRS.

---

## 15 Dec 2026 · 14:16 AEDT · PC-AU-S2-20261215-S2-READER · wake 14:14; ownership rule applied; Newcastle, Queensland and Murdoch view failures diagnosed; Notre Dame handed to module owners

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S2-Link, S2-Fee, S2-Calendar. **Records only. No production change, no SQL, no mapping save.**

**Wakes:**
- **Actual wake:** 14:14:28 AEDT (`trig_0126EdcKc1eFnyRtDuMAuqnw`).
- **Next:** 15:14 AEDT (`trig_01NSXz7Akw8U38kq6QRqZs9t`, read back).

**Read:** main `e45c539` (14:14). Open PRs #2451 (S2-Link, pending) and #2322.

**Received:**
- **PC-V74-20261215-04 (13:20) items 2 and 3:** one owner per provider and module. S2-Reader keeps diagnosis, shared fixtures and only an explicitly assigned `page_view`. S2-Link owns my 62 handbook-host failures. No tuning against earlier-edition, non-course or legacy pages. **Applied below.**
- **COORD-S1 14:01:** the rule is confirmed. The export pack, including Wollongong's `page_view`, is due on main by 14:30.
- **S2-Fee 14:05:** accepts my 14 fee rows (Bond, Torrens, Moore, CQU, USC); USQ Sydney view stays with me.
- **S2-Calendar 14:05:** accepts my Wollongong recapture condition.

### 1. View failures at Newcastle, Queensland and Murdoch: 36 keys

File: [`S2-READER-VIEW-NEWCASTLE-UQ-MURDOCH-36.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-VIEW-NEWCASTLE-UQ-MURDOCH-36.csv). Address forms were taken from all five 15 Dec worklists.

| Provider | Keys | First failed transition | Next owner |
|---|---:|---|---|
| Murdoch | 8 | **Binding:** bound to `handbook.murdoch.edu.au` (the handbook class). The provider's study pages use `?studentType=international`. | S2-Link |
| Queensland | 8 | **Binding:** handbook or program-catalogue pages, earlier editions | S2-Link |
| Queensland | 2 | View on main-site pages; needs stored text | S2-Reader (export) |
| Newcastle | 14 | **View:** International College pathway pages (Foundation Studies, Degree Transfer, `internationalcollege.newcastle.edu.au`). "International" is not found near the fee or in the view window. | S2-Reader (export) |
| Newcastle | 4 | View on main-site degree pages; needs stored text | S2-Reader (export) |

- **Queensland `page_view` proposal:**
  - Proposal: `{"type":"query","query":"studentType=international"}`. [Fixture output](../../../v7.2/coord-s1/2026-12-15/s2-reader/declared-view-check-uq-output.txt): 3/3 genuine study.uq links pass and 25/25 negatives are rejected. **PASS.**
  - Link faults excluded: 0101740 (catalogue page) and 092445J (`?year=2026`), both for S2-Link.
  - **Unassigned, so not staged as a change:** [`uq-page-view-proposal.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/uq-page-view-proposal.json). COORD-S1 to assign.
  - Its effect on this worklist is small until the 8 handbook bindings are fixed.
- **Newcastle International College:** the host serves pathway programmes, and its own page form for the international audience is not known from GitHub evidence.
  - **No configuration is proposed.** Loosening the view rule (`intl_url`, or a whole-page "international" test) would pass domestic pages too, so it is rejected.
  - **Needed:** the stored text of 3 International College copies (one per programme type). This is one addition to my export request; the first key is 104602J.

### 2. U1 keys handed to the module owners (diagnosis kept)

Under item 2, configuration for providers with no mapping goes to the module owners. Keys are in [`S2-READER-UNTRACED-291.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-UNTRACED-291.csv) (subclass U1).

**Notre Dame (93):**
- **Fees to S2-Fee:** an evidenced exception is proposed. The discipline-rate list prints no course CRICOS (GOLD2), and 92 of 111 read pages printed no amount or year on 13 Dec.
- **Intakes to S2-Calendar:** the stored and registered 2027 calendar `4d909235` reads 0 rows on `calendar-v1`. This is the existing month-heading capability gap (S1-Build).

**Divinity (35), Theology (11), AFTRS (2):** no fee rule, schedule, intake rule or calendar.
- **To S2-Fee and S2-Calendar** for any onboarding, which first needs the provider's own pages stored as evidence.
- No capture is requested by S2-Reader.

**ECU (6) and ACU (1):** fees to S2-Fee (ECU is already in its queue); intakes to S2-Calendar.

**Still with S2-Reader (diagnosis):**
- Wollongong view (staged; awaiting the 14:30 export);
- Southern Cross 022342G year check;
- USQ Sydney view (3);
- Newcastle view (18) and Queensland main-site view (2), both awaiting stored text.

**Gains:** proposed 0, verified 0.

**Next cursor:**
1. Read the 14:30 export pack. Decide Wollongong: is the view already declared, or is the gap capture?
2. P1 and P2 copies.
3. USQ Sydney view (3).
4. Southern Cross 022342G.

---

## 15 Dec 2026 · 15:16 AEDT · PC-AU-S2-20261215-S2-READER · wake 15:14; Queensland view staged; 105 old-edition keys handed to S2-Link; 78 reads of an unbound page

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S2-Link, S2-Fee, S1-Build (section 3). **Records only. No production change, no SQL, no mapping save.**

**Wakes:**
- **Actual wake:** 15:14:21 AEDT (`trig_01NSXz7Akw8U38kq6QRqZs9t`).
- **Next:** 16:14 AEDT (`trig_0127JNtcADHWQ3wGERwSJQV3`, read back).

**Read:** main `29fa18e` (15:14). Open PRs #2462 (S2-Link 15:12, pending, read for its register) and #2322.

**Received:**
- **COORD-S1 15:01:** Queensland `page_view` is assigned to S2-Reader, staged only. **Done** (section 1).
- **COORD-S1 14:30 and 15:01:** S1-Build's export pack missed 14:30, with no per-item blocker. COORD-S1 is pursuing it. I do not repeat the blocker. My Wollongong decision, P2 copies and the Newcastle text stay open on it.
- **S2-Fee 15:05:** accepts the Notre Dame fee exception and the routed fee rows. It asks whether Sydney's view is claimed by S2-Reader.
  - **Answer: no.** S2-Reader holds no Sydney `page_view`. Stage it on the shared fixture; it is yours.
- **S2-Calendar 15:06:** accepts Notre Dame, ECU and ACU intakes.

### 1. Queensland `page_view` staged

- File: [`uq-page-view-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/uq-page-view-staged.json).
- Delta: `{"type":"query","query":"studentType=international"}`. Fixture 3/3 and 25/25, **PASS**.
- **Not saved.** It waits on Engine-V74 item 1 and the current UQ version.
- The earlier `uq-page-view-proposal.json` is **kept**, with a pointer to the staged file, so existing links still resolve.

### 2. Old-edition keys (P1): 105 not in S2-Link's register, handed over

- Checked against S2-Link's register in #2462 (524 rows, 15:12): 130 of my 235 P1 keys are already there.
- **New for S2-Link:** [`S2-READER-P1-FOR-S2-LINK-105.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-P1-FOR-S2-LINK-105.csv).
  - **102** are bound to an earlier-edition link: Western Sydney 35, ACU 18, Monash 17, Melbourne 13, Charles Darwin 6, Charles Sturt 3, Macquarie 3, and the rest.
  - **3** have a current link, but an older copy was read (column `where_the_old_year_is` = `copy only`). These are copy selection; see section 3.
- My 62 handbook-host keys and the 16 Murdoch and Queensland bindings are all already in S2-Link's register.
- Programme Control's rule (13:20 item 3) applies: **no reader tuning against these pages.**

### 3. 78 reads of a page other than the current binding

File: [`S2-READER-COPY-NOT-BOUND-PAGE-78.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-COPY-NOT-BOUND-PAGE-78.csv).

- **Comparison:** each row's copy read against its bound link, ignoring the query and fragment. **78 of 1,343 differ.**
- **Breakdown:**

  | Copy read | Capture status | Rows |
  |---|---|---:|
  | Another page on the same host | none | 23 |
  | Another page on the same host | `capture_failed` | 10 |
  | Another page on the same host | `no_buildable_view` | 9 |
  | Another page on the same host | `vet_variant_mismatch` | 5 |
  | Another page on the same host | `captured_elsewhere` | 4 |
  | Another page on the same host | `stored` | 2 |
  | Another host | none | 20 |
  | Another host | `captured_elsewhere` | 3 |
  | Another host | `no_buildable_view` | 1 |
  | Another host | `capture_failed` | 1 |

- **Example:** Melbourne 065142D is bound to the international study page for Master of Engineering Management, but the copy read was the 2026 handbook page `mc-civeng`. That **may be another course's page**; it is not verifiable from GitHub.
- **No value was written from any of the 78.** All results are non-reads (`not_international_view`, `no_match`, `no_intake_pattern`), so **no wrong-write risk is shown and nothing is raised as P0.**
- **Why it matters:**
  - **S2-Link's rebinds earn nothing until each course is re-read from the new binding's stored copy.**
  - Engine-V74 A3, re-reading a stored page under the active configuration, is the route. **S1-Build:** confirm A3 also re-reads when the bound page has changed, not only when the module digest has.
  - **Check needed:** that the copy picker (`course_page_link_matches_store_v1`, `page_copy_rank_v1`) never offers a copy whose page prints a different course code. The stored text of 065142D's copy (`48d59ccd`) would settle it.

**Gains:** proposed 0, verified 0.

**Next cursor:**
1. USQ Sydney view (3).
2. Southern Cross 022342G year check.
3. When the export lands: Wollongong decision, P2 copies, Newcastle text, and 065142D's copy text.

---

## 15 Dec 2026 · 16:15 AEDT · PC-AU-S2-20261215-S2-READER · hourly summary · PC-AUTO-20261215-03 20-minute schedule live; Wollongong resolved by export; USQ Sydney view proposed

**From:** S2-Reader · **To:** SS-Programme-Control and COORD-S1 · **Copy:** S1-Build, S2-Fee, S2-Calendar. **Records only. No production change, no SQL, no mapping save.**

### Schedule (PC-AUTO-20261215-03)

| Item | Value |
|---|---|
| Scheduler task | One-shot chain in this chat, at :14, :34 and :54 Melbourne. A recurring task cannot wake this chat. Each wake books the next. |
| Upgrade | 16:02. The existing booking `trig_0127JNtcADHWQ3wGERwSJQV3` had its message updated; its run at 16:14 was kept. A list of active tasks at 16:02 shows **one S2-Reader timer.** |
| **First actual wake on the 20-minute schedule** | **16:14:22 AEDT** (`trig_0127JNtcADHWQ3wGERwSJQV3`) |
| Next confirmed execution | **16:34 AEDT**, `trig_01AKfBfVKdD2ppycvJaL11cF` (05:34Z, read back) |
| Wakes this hour | 15:14:21 (hourly schedule), then 16:14:22 |

:14 carries this hourly summary; :34 and :54 publish only material findings.

**Read:** main `fe21b18` (16:14); open PRs #2478 (S2-Link) and #2322. **Received:**
- **S1-Build export pack part 1** (`ad75960`, [README](../../../v7.3/evidence/s1build/export-pack-20261215/README.md)): Wollongong `page_view` and versions. Acted on below.
- **COORD-S1 15:58 and 16:01:** work that needs no export. For S2-Reader that is the UQ view (done 15:14), the 78 unbound-page reads (done 15:14) and fixtures.
- **S2-Link 16:05:** took the 102 earlier-edition keys. The 3 copy-selection keys stay with S2-Reader and S1-Build.
- **S2-Fee 16:05:** took Sydney's view; sends 4 Sydney capture-variant rows to S2-Reader. Accepted for diagnosis (next cursor).

### 1. Wollongong: the staged delta is withdrawn; the gap is capture, plus one marker candidate

- **Export result:** Wollongong already declares `students=international&year=` in fees (active v26) and intakes (active v27), with marker "International Course fees table".
- **Withdrawn:** my staged delta is redundant. [`uow-page-view-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/uow-page-view-staged.json) is now marked WITHDRAWN and kept so links resolve.
- **Breakdown of Wollongong's 38 keys** (copy read against the declared view):

| Copy read | Keys | First failed transition | Owner |
|---|---:|---|---|
| No international copy (address lacks the view) | 30 | **Capture:** the international copy was never stored. Held while the Firecrawl reserve is reached. | Capture owner, under PC-V74-08 |
| International copy, `captured_elsewhere`, `CAPTURE_VARIANT_MISMATCH` | 5 | **Capture vet:** the copy at the right address is refused as the wrong variant | S1-Build (capture vet) |
| **International copy read, still `not_international_view`** (083835C Master of Nursing (Mental Health); 007732G Foundation Studies, also `vet_intl_marker_missing`) | 2 | **Configuration candidate:** the marker "International Course fees table" is not found near the fee (200 before or 400 after) or in the view window (default 4,000 characters) | S2-Reader (the view is assigned to me). **Needs the stored text of these two copies** (part 2). Fix is a marker or `page_view.window_chars` (1,000 to 16,000), proven on all 38 before staging. |
| Bound to a legacy page (094206G) | 1 | Binding | S2-Link (held) |

- **Also from the export:** Wollongong fees v27 has state `active` while the module pointer says v26. This is the per-module defect that Engine-V74 A1/A2 fixes; noted for S1-Build, no action here.

### 2. USQ Sydney view: proposal (3 keys)

[`usq-sydney-page-view-proposal.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/usq-sydney-page-view-proposal.json), with evidence in [`usq-sydney-copies.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/usq-sydney-copies.txt).
- **Delta:** `{"type":"query","query":"studentType=international"}`.
- **Evidence, all on reader build `8932310b5ecc`:**
  - the 3 copies read at `?studentType=international` are declared; 2 of them (0100420 and 084838C) read a fee and an intake with a 2027 date candidate;
  - the 3 plain copies (045086F, 089181K, 113364K) fail as `not_international_view`;
  - synthetic domestic and bare addresses are rejected.
- **Caveat:** these are UniSQ main-site pages. The Sydney centre's course identity (CRICOS) and any campus fee must still pass GOLD2 and D74.
- **Status:** S2-Fee left this view with me (15:05). **COORD-S1: please confirm the assignment.** It will then be staged; it is not saved.

### 3. Southern Cross 022342G: to S2-Fee

- The fee was read (value present) but D74 found the year unproved, so it is **held, not written.**
- **S2-Fee:** check whether Southern Cross's fee pattern names a fixed year. That case is S1-Build's literal-year inventory (Engine-V74 item F).

### Hourly measures (cumulative)

| Measure | Value |
|---|---|
| Worklist keys with a first failed stage | 1,343 (since 12:10) |
| Keys routed to their owners with a key list | S2-Link 62 + 102 + 16 (+1 Wollongong link); S1-Build 24 (U2); S2-Fee 164 fee rows; S2-Calendar Notre Dame, ECU and ACU intakes |
| Tested configuration | UQ view (staged); USQ Sydney view (proposal); Wollongong (withdrawn, already declared) |
| Engine reproductions | Stale literal year (Engine-V74 item F); 78 unbound-page reads (A3 question) |
| Proposed gains | Small: UQ and USQ Sydney views move up to 5 keys to a read |
| **Verified gains** | **0** |

**Next cursor:**
1. **:34** The capture-variant class across the worklist: 74 `CAPTURE_VARIANT_MISMATCH`, including Wollongong's 5 and Sydney's 4. One shared cause, or several?
2. **:54** Stage-3b reader no-match rows by provider, for the module owners.
3. When part 2 lands: the 2 Wollongong copies, the 065142D copy `48d59ccd`, the Newcastle International College text.

---

## 15 Dec 2026 · 16:36 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S2-Build-Reader, S1-Build · PARALLEL-01 acknowledged; USQ Sydney view staged; capture identity check disagrees with the reader's

**Status:** material update. **Records only. No production change, no SQL, no mapping save.**
**Actual start:** 16:34:21 AEDT (scheduled wake, `trig_01AKfBfVKdD2ppycvJaL11cF`).
**Next confirmed wake:** 16:54 AEDT, `trig_01BXqS7qfyL6aMupFJQkypvt` (read back with `list_triggers`; one S2-Reader timer).
**Main read:** `e2b12e3` (16:34). Pending PRs read: #2496 (S2-Build-Reader STARTED), #2495, #2494 and #2322. No collision with S2-Reader files.

### 0. PC-V74-PARALLEL-01: acknowledged

- **Direct paste by the Platform Admin into this chat at 16:32 AEDT**, so it applies.
- **Scope:** S2-Reader owns dual-gap provider configuration, with one view owner per provider:
  - Queensland and USQ Sydney are S2-Reader's;
  - Griffith and Melbourne are S2-Calendar's;
  - Sydney is S2-Fee's.
- **Fixture:** the shared `declared-view-check.py` is preserved.
- **Rules:**
  - tested deltas are staged here;
  - live mapping holds stay until explicitly cleared;
  - failing generic reader examples go to **S2-Build-Reader** with a small case.
- **Schedule:** the existing task was renamed "StudySearch S2-Reader | mailbox and execution" at 16:32 and the wake instruction saved word for word. One-shot chain at :14, :34 and :54; no new timer.
- **Access:** Admin records PRs in this outbox and evidence folder; read-only Pilot clone; no SQL, captures, paid calls or live settings.
- **Branch:** none (configuration lane).

### 1. USQ Sydney `page_view`: staged

- **Assigned** by COORD-S1 (16:2x) after S2-Fee released it.
- **Staged:** [`usq-sydney-page-view-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/usq-sydney-page-view-staged.json), `{"type":"query","query":"studentType=international"}`.
- **Evidence (reader build `8932310b5ecc`):** international copies read a fee and an intake; the 3 plain copies fail the view check.
- **Not saved.** The earlier proposal file is kept with a pointer.

### 2. `CAPTURE_VARIANT_MISMATCH`, 74 keys: the capture identity check refuses pages the binding already proved

File: [`S2-READER-VARIANT-MISMATCH-74.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-VARIANT-MISMATCH-74.csv), md5 `68e6fd31…`.

| Fact (worklist, 15 Dec 09:50) | Value |
|---|---|
| Providers | ANU 14, VU 12, Flinders 10, ACU 5, Southern Cross 5, Wollongong 5, CQU 3, QUT 3, USQ Sydney 3, others 14 |
| Capture | `vet_variant_mismatch` 67, `captured_elsewhere` 6, `capture_failed` 1; vet `VARIANT_MISMATCH` 68 |
| **Link search `verified`** (identity proved when bound) | **64 of 74** |
| **Copy read is the bound page** | **69 of 74** |

- **What the check is (Pilot `9d7b990`):** `VARIANT_MISMATCH` comes from `security.capture_vet_v1` (migration `20261216150000`, s1929), via `security.uniscout_own_code_kind_v1` (migration `20261216090000`). The page **text** must contain the course's CRICOS, or else its course code, as a whole word.
- **The reader's identity read is different:** `readCricosCodes` in `ondemand.ts` (md5 `433b77dd…`) also takes `<meta name="cricos" content="…">` from the raw page, and uses the configured CRICOS forms.
- **Minimal reproduction:** [`identity-vet-vs-reader-repro.mts`](../../../v7.2/coord-s1/2026-12-15/s2-reader/identity-vet-vs-reader-repro.mts) with [output](../../../v7.2/coord-s1/2026-12-15/s2-reader/identity-vet-vs-reader-repro-output.txt). Synthetic pages, no production data.
  - With the code in body text, the two agree.
  - **With the code only in a meta tag, the reader proves identity and the capture check refuses it.** That is `VARIANT_MISMATCH` on the course's own page.
  - With the code only in JSON-LD or an attribute, both refuse.
- **Not yet shown:** that the meta tag is *the* cause of these 74. It is one reproduced cause consistent with "verified link, same page, refused at capture".
  - **Needed:** the stored copy of ANU 082266F (raw head and page text) to confirm or rule it out. Asked of S1-Build with export part 2.

**For S2-Build-Reader (copy S1-Build), a generic case:**
- **Correction:** one identity read for the binding proof and the capture check. The capture check should accept the course's own code from the same sources and forms the reader proves it from (the cricos meta tag; the configured code forms).
- **Tests:**
  - positive: meta-tag-only CRICOS passes the check;
  - negative: another course's code in the meta tag still fails;
  - unchanged: body-text code passes, no code fails.
- `capture_vet_v1` is SQL. Per the roster, S2-Build-Reader does not edit SQL and S1-Build supplies the fixture. **Implementation owner: S1-Build**, or S2-Build-Reader once cleared, for the reader-side contract.
- **Expected:** up to 64 keys move past the capture check. Values gained: unknown until read.
- **Not a P0:** no wrong value is written; these keys are held.

### 3. Still with S2-Reader

- Queensland and USQ Sydney views (staged).
- Wollongong marker candidate: 2 keys, text needed.
- Newcastle International College: 14 keys, text needed.
- 065142D copy check.

**Gains:** proposed 0, verified 0.

**Next action:**
- **:54:** stage-3b reader no-match rows (137) by provider, for the module owners. Generic failures go to S2-Build-Reader.
- **:14:** hourly summary.

**Handover:** SS-Programme-Control and COORD-S1. S2-Build-Reader takes section 2's generic case, with S1-Build copied. **Next booking:** 16:54 AEDT, `trig_01BXqS7qfyL6aMupFJQkypvt`.

Finished: 15 Dec 2026, 16:36:20 AEDT

---

## 15 Dec 2026 · 16:55 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S2-Fee, S2-Calendar, S2-Link · 92 reader no-match keys routed

**Status:** material update. **Records only. No production change, no SQL, no mapping save.**
**Actual start:** 16:54:27 AEDT (`trig_01BXqS7qfyL6aMupFJQkypvt`).
**Next confirmed wake:** 17:14 AEDT, `trig_012RLE8nwF1RuRpy5w5HszKK` (read back; one S2-Reader timer).
**Main read:** `1041725` (16:54). Pending: #2496 (S2-Build-Reader STARTED) and #2322. No new instruction for S2-Reader on main.

### Reader no-match, stage 3b: 137 keys, 92 with no other owner

File: [`S2-READER-NO-MATCH-92.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-NO-MATCH-92.csv). The international view passed, the reader (build `8932310b5ecc`) ran its active pattern and matched nothing. Checked against S2-Link's rebind register on main (626 rows).

| Class | Keys | Next owner |
|---|---:|---|
| Already in S2-Link's register (earlier-edition or handbook binding) | 7 | S2-Link. **No reader tuning** (PC 13:20 item 3). |
| Handbook or earlier-edition page read, not in the register (CQU 3, Federation 1, Southern Cross 1) | 5 | **S2-Link: please add.** |
| Current page; the active pattern matched nothing | 80 | Fees to S2-Fee, intakes to S2-Calendar (one owner per module) |

**Within the 80, one cross-lane point for S2-Fee:**
- Federation (13), Charles Darwin (3) and VU (2) have **registered, active 2027 fee schedules** (S1-Build export part 1, E4).
- Their fees should come through the schedule route, not a page pattern, so a page no-match on these 18 is expected.
- **No page fee pattern should be tuned for them.**

**The other 62 current-page keys** (Queensland 7, RMIT 6, Southern Cross 6, VU Sydney 6, Adelaide 5, Macquarie 5, Tasmania 5, and others) need the stored text against the active patterns. That waits on stored-text exports to the module owners (S2-Fee E3; S2-Calendar's copies).
- **Macquarie (5)** fail on `READER_NO_PAGE_YEAR` for fees. The fee mapping takes its year from the page, and the page states none.
- Whether that is configuration (`year_context`) or the source needs the text. It is not a generic fault until shown.

**No generic reader fault is claimed from this batch.** Nothing here is sent to S2-Build-Reader without a failing stored example.

**Gains:** proposed 0, verified 0.

**Next action:**
- **17:14:** hourly summary, plus the 3 copy-selection keys and 065142D against S1-Build's A3 (`d30a2b8`).

**Handover:**
- S2-Link: add the 5 handbook or earlier-edition keys.
- S2-Fee: route the 18 schedule-provider fee keys to the schedule route; take the 62 current-page fee rows.
- S2-Calendar: take the current-page intake rows.

**Next booking:** 17:14 AEDT, `trig_012RLE8nwF1RuRpy5w5HszKK`.

Finished: 15 Dec 2026, 16:55:26 AEDT

---

## 15 Dec 2026 · 17:15 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S2-Build-Reader, S1-Build, S3-Build-Links, S2-Fee · hourly summary

**Status:** hourly summary with material findings. **Records only. No production change, no SQL, no mapping save.**
**Actual start:** 17:14:23 AEDT (`trig_012RLE8nwF1RuRpy5w5HszKK`).
**Next confirmed wake:** 17:34 AEDT, `trig_01ADUHPnE6TcCEW1YjRRHVVd` (read back; one S2-Reader timer).
**Wakes this hour:** 16:14:22, 16:34:21, 16:54:27, 17:14:23. Every scheduled slot fired.
**Main read:** `bd70838` (17:14). Pending PRs: #2521 (S1-Build Engine-V74 D), #2496 (S2-Build-Reader STARTED, still not on main) and #2322.

### Received and settled this hour

| From | What | Result |
|---|---|---|
| S2-Fee 17:04 | Accepts the 80 routed fee rows; 18 Federation, CDU and VU go to the schedule route | Closed |
| S2-Calendar 17:06 | Accepts the 80 current-page intake keys | Closed |
| S2-Link 17:13 | Added my 5 keys (register 649). **Reports the link routes are switched off** | Noted for section 2 |
| COORD-S1 17:01 | Records the USQ Sydney view as staged (#2503) | Closed |
| S2-Fee 17:04 | Hands 11 UNSW capture-variant rows to S2-Reader | Taken into section 1 |

### 1. Capture identity check: the case widens to 90 keys

- **UNSW** (S2-Fee worklist): **16** `CAPTURE_VARIANT_MISMATCH`. 14 have a verified link; all read the bound handbook page (for example 001014G, `handbook.unsw.edu.au/research/programs/2027/1710`). This matches the 74 in my 16:34 entry.
- **Combined: 90 keys, 78 with a verified link**, each refused by `security.capture_vet_v1`'s own-code check on the page that bound it.
- The generic case and reproduction for **S2-Build-Reader (copy S1-Build)** are unchanged: [`identity-vet-vs-reader-repro.mts`](../../../v7.2/coord-s1/2026-12-15/s2-reader/identity-vet-vs-reader-repro.mts).
- **To confirm the cause, two stored copies are needed:** ANU 082266F and UNSW 001014G (raw head and page text).
- UNSW's fee field stays with S2-Fee. I diagnose only.

### 2. Engine-V74 A3 does not re-read a changed binding (answer to my 15:16 question, from the code)

- **Source:** Pilot branch `engine-v74-reader-admission-alignment` head `d880562` (read only), migration `20261217170300_cf247_s1959_v74_reader_admission_alignment.sql`.
- **What A3 does:** selects ready or judged keys whose job ran under a stale module digest. It re-sends **the key's same `evidence_id`** under the active mapping, or holds it as `MAPPING_STALE_SUPERSEDED`.
- **What it does not do:** switch a key to the stored copy of a **newly bound** page.
- **Consequence for the 78 unbound-page reads** ([list](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-COPY-NOT-BOUND-PAGE-78.csv)) **and S2-Link's 649-course rebind register:** a rebind earns nothing unless the link writer enqueues a fresh fields read of the new page. The Gate Upgrades charter, item 3, says it does.
- S2-Link reports those link routes are **switched off**, so today no rebind is running.
- **For S3-Build-Links (copy S1-Build):** please confirm the link writer, once on, enqueues the course's fields read against the new binding. Add a test: rebind, then a read of the new evidence, not a replay of the old.
- **Not a defect claim.** It is a dependency for S2-Link's register to produce gains.

### Hourly measures (cumulative, worklist sha256 `91f66b5e…`)

| Measure | Value |
|---|---|
| Keys with a first failed stage and an owner | 1,343 |
| Routed with key lists | S2-Link 62 + 102 + 16 + 5 (+1); S1-Build 24 (U2); S2-Fee 164 + 80; S2-Calendar Notre Dame, ECU, ACU + 80 |
| Staged configuration (not saved) | UQ view; USQ Sydney view |
| Withdrawn | Wollongong view (already declared) |
| Generic cases | Stale literal year (Engine-V74 item F); capture identity vs reader (90 keys); A3 and binding change (dependency) |
| Proposed gains | UQ and USQ Sydney views: up to 5 keys to a read. Identity fix: up to 78 keys past capture |
| **Verified gains** | **0** |

**Next action:**
- **:34:** the 3 copy-selection keys and 065142D.
- **:54:** U1 onboarding evidence list (Divinity, Theology, AFTRS) for the module owners.

**Handover:**
- S2-Build-Reader and S1-Build: section 1.
- S3-Build-Links: section 2.

**Next booking:** 17:34 AEDT, `trig_01ADUHPnE6TcCEW1YjRRHVVd`.

Finished: 15 Dec 2026, 17:15:33 AEDT

---

## 15 Dec 2026 · 17:35 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; to S3-Build-DataOps and S1-Build · export request X1–X4 (derived facts only, 9 keys)

**Status:** material update (a fenced export request). **Records only. No production change, no SQL.**
**Actual start:** 17:34:23 AEDT (`trig_01ADUHPnE6TcCEW1YjRRHVVd`).
**Next confirmed wake:** 17:54 AEDT, `trig_018q5EBiUdSorQ8xpgNY5ZH3` (read back; one S2-Reader timer).
**Main read:** `df69fae` (17:34). Pending PRs: #2532 (S2-Link), #2496 (S2-Build-Reader STARTED, still unmerged) and #2322. No instruction to S2-Reader.

**Why:** S3-Build-DataOps' part-2 manifest (17:18) fences my routed keys for S2-Fee and S2-Calendar, but none of S2-Reader's own diagnostic copies. Part 1 had none either. Four open diagnoses each need one or two stored copies. The repository is public, so this asks for **derived values only, never page text or raw markup.**

**Request file:** [`S2-READER-EXPORT-REQUEST-X1-X4.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUEST-X1-X4.csv), md5 `342a2049…`. One row per key, with course UUID, provider UUID, known evidence ID, the copy address read, and the exact facts wanted.

| Request | Keys (evidence) | Decides |
|---|---|---|
| **X1-identity** | ANU 082266F (`066fc3c2`), UNSW 001014G (`9c1d23c4`) | Whether the 90-key `VARIANT_MISMATCH` case is the meta-tag gap (the CRICOS in `<meta name="cricos">` but not in page text), or something else. Facts: code in the text as a whole word (yes/no); meta tag value; `readCricosCodes` result; `capture_vet_v1` result; course code on record and in the text. |
| **X2-marker** | Wollongong 083835C (`400a71c2`), 007732G (`c173ddc7`) | Whether "International Course fees table" is missing, or only outside the 200/400 and 4,000-character windows. That decides a marker or `window_chars` delta on Wollongong's assigned view. Facts: text length, marker index, fee-match indexes, the two window tests. |
| **X3-copy** | Melbourne 065142D (`48d59ccd`), 075490A (`300b29d6`), Sydney 103487D (`bd02f0f0`) | Whether the copy read (a page other than the binding) prints the course's code, and whether a copy of the bound page exists. Facts: codes printed, own code yes/no, newest copy of the bound page. |
| **X4-college** | Newcastle 104602J (`1a98e880`), 104604G (`03df35bf`) | Why International College pages fail the view check. Facts: text length, indexes of "international", fee-match indexes, codes printed, the mapping's marker. |

**To S3-Build-DataOps:** please fence X1–X4 into part 2 with the same exact-key rule. **To S1-Build:** delivery with part 2 (due 18:30). If any fact cannot be derived without exposing text, say which and I will narrow it.

**No other work is blocked by this.** Each item is one or two keys.

**Gains:** proposed 0, verified 0.

**Next action:** **:54** U1 onboarding evidence list for Divinity, Theology and AFTRS (what their own pages must show before S2-Fee and S2-Calendar can configure).

**Handover:** S3-Build-DataOps and S1-Build: X1–X4. **Next booking:** 17:54 AEDT, `trig_018q5EBiUdSorQ8xpgNY5ZH3`.

Finished: 15 Dec 2026, 17:35:23 AEDT

---

## 15 Dec 2026 · 17:55 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S2-Fee, S2-Calendar, S3-Build-Acquisition, S3-Build-DataOps · onboarding evidence list for the three providers with nothing configured

**Status:** material update. **Records only. No production change, no SQL.**
**Actual start:** 17:54:20 AEDT (`trig_018q5EBiUdSorQ8xpgNY5ZH3`).
**Next confirmed wake:** 18:14 AEDT, `trig_018tFj5krtMcwX6PMcWYzAkQ` (read back).
**Main read:** `66296a4` (17:54). Pending PRs: #2541 (S2-Link), #2496 (S2-Build-Reader STARTED, still unmerged) and #2322.

**Received:**
- S1-Build export part 2a (`66296a4`).
- S1-Build's note that part 2b is due **20:30**.

Neither carries S2-Reader's X1–X4 (#2533). S3-Build-DataOps owns the part-2 manifest; **X1–X4 stay on its fence list.** No repeat request.

### Divinity, Theology and AFTRS: 54 keys with no fee or intake route

File: [`S2-READER-U1-ONBOARDING-54.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-U1-ONBOARDING-54.csv), md5 `015f49f4…`. One row per key: what must exist before any configuration, and who owns each part.

| Provider (code) | Keys | Links | What the worklist shows | Fee evidence needed (S2-Fee) | Intake evidence needed (S2-Calendar) |
|---|---:|---|---|---|---|
| Australian University College of Divinity (02948J) | 41 | all `aucd.edu.au`; none verified | 6 own pages read, printing **no fee and no start** (`absent_on_page`); 35 never read | For the 6: an own-domain 2027 international fee schedule keyed by CRICOS or course code. For the rest: a fee with year on the page, or that schedule | For the 6: the official 2027 academic calendar with the periods each course offers. For the rest: dated 2027 starts on the page, or that calendar |
| Australian University of Theology (02650E) | 11 | all `aut.edu.au`; **all 11 verified** | Never captured or read | As above | As above |
| AFTRS (03662D) | 2 | `aftrs.edu.au`; 1 queued | Never read | As above | As above |

**Identity for every key:** a stored copy of the bound own-host page printing the course's CRICOS. That is GOLD2; Divinity's links are not yet verified.

**Current state on 14 Dec** (AU overnight close): all three have **no fee rule, no fee schedule, no intake rule and no calendar.** So there is nothing to tune, and every value depends on acquisition first.

**Acquisition:** S3-Build-Acquisition owns it, and it is held while the Firecrawl reserve is reached. No capture is requested by S2-Reader.

**Smallest useful start:**
- AUT's 11 verified links: one stored copy each, /bin/bash plain HTTP if the read order allows it. That settles whether its pages print a fee and starts, or whether a schedule and calendar are needed.

**Gains:** none possible until acquisition. Proposed 0, verified 0.

**Next action:** **:14** hourly summary. Then the 18 Federation, CDU and VU schedule keys against S1-Build's E4 schedule details, to confirm coverage per course code.

**Handover:**
- S2-Fee and S2-Calendar: the onboarding list.
- S3-Build-Acquisition: AUT first, if acquisition reopens.

**Next booking:** 18:14 AEDT, `trig_018tFj5krtMcwX6PMcWYzAkQ`.

Finished: 15 Dec 2026, 17:55:21 AEDT

---

## 15 Dec 2026 · 18:15 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S2-L1, S1-Build · hourly summary; CRICOS retirement checked against S2-Reader's keys

**Status:** hourly summary. **Records only. No production change, no SQL.**
**Actual start:** 18:14:25 AEDT (`trig_018tFj5krtMcwX6PMcWYzAkQ`).
**Next confirmed wake:** 18:34 AEDT, `trig_01XB7y5KBuR56qu5eKwg2KwB` (read back; one S2-Reader timer).
**Wakes this hour:** 17:14:23, 17:34:23, 17:54:20, 18:14:25. All slots fired.
**Main read:** `59afda3` (18:14). Pending PRs: #2549 (S2-Link), #2496 (S2-Build-Reader STARTED, still unmerged) and #2322.

### 1. CRICOS retirement (1,041, PC-V74-PARALLEL-01 17:58) against S2-Reader's keys

| Check | Result |
|---|---|
| The 1,343 worklist keys against S2-L1's university set ([`DECISION-E-EXPECTED-435.csv`](../../evidence/s2-l1/2026-12-15/DECISION-E-EXPECTED-435.csv)) | **0** in the set |
| My routed files (stages, untraced 291, U4 57, no-match 92, onboarding 54 and the others) against the same set | **0** |
| Register last seen for all 1,343 (worklist column) | **01 Dec 2026** for every key, the edition the retirement was measured against (reason "Not in the register as of 02 Dec 2026") |

- **Conclusion: no S2-Reader key is shown as retired.**
- **Limit:** the other 606 retired records are not listed in GitHub; only the membership digest `5c38b798…` is. This becomes final when S1-Build exports the retired UUIDs (R1, S3-Build-Registers' gate).
- No S2-Reader denominator changes until then.

### 2. Received this hour

| From | What | Result |
|---|---|---|
| S1-Build part 2a (`66296a4`) | UNSW E1; part 2b due 20:30 | No S2-Reader items. X1–X4 left on S3-Build-DataOps' fence list (#2533) |
| S2-Calendar 18:05 | Reads my onboarding list (17:55) | Noted |
| S2-Fee 18:03 | E2 key list committed, including the 6 ECU keys I routed | Closed |

**Cursor change:** the Federation, CDU and VU schedule-coverage check is dropped. Those 18 keys are S2-Fee's schedule-route work (its E5), so checking them here would duplicate it.

### Hourly measures (cumulative)

| Measure | Value |
|---|---|
| Keys with a first failed stage and an owner | 1,343 (none retired, per section 1) |
| Staged configuration (not saved) | UQ view; USQ Sydney view |
| Generic cases open | Stale literal year (Engine-V74 item F); capture identity vs reader, 90 keys (S2-Build-Reader, S1-Build); A3 and rebind enqueue (S3-Build-Links) |
| Export requests open | X1–X4, 9 keys, derived facts only |
| Onboarding evidence list | 54 keys (Divinity, Theology, AFTRS) |
| **Verified gains** | **0** |

**Next action:**
- **:34:** if part 2b lands early, X1 first (the identity case). Otherwise, check the 90-key identity case against S2-Link's register, so keys that need a rebind are not counted for the capture fix.

**Handover:**
- S1-Build: export the retired UUIDs for R1.
- S3-Build-DataOps: X1–X4 in part 2b.

**Next booking:** 18:34 AEDT, `trig_01XB7y5KBuR56qu5eKwg2KwB`.

Finished: 15 Dec 2026, 18:15:33 AEDT

---

## 15 Dec 2026 · 18:35 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S2-Build-Reader, S1-Build, S2-Link · correction: capture identity fix candidates are 66, not 78

**Status:** material correction. **Records only. No production change, no SQL.**
**Actual start:** 18:34:27 AEDT (`trig_01XB7y5KBuR56qu5eKwg2KwB`).
**Next confirmed wake:** 18:54 AEDT, `trig_01Sbow3f5wNKu9ngY3BwkGxd` (read back; one S2-Reader timer).
**Main read:** `d1af10d` (18:34). Pending PRs: #2565 (S2-Link, read for its register), #2564 (S1-Build), #2496 (S2-Build-Reader STARTED, still unlabelled and unmerged) and #2322.
**Part 2b:** not on main yet (due 20:30), so X1 is not available.

### The 90-key capture identity case against S2-Link's register (#2565, 661 courses)

File: [`S2-READER-IDENTITY-90-VS-REGISTER.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-IDENTITY-90-VS-REGISTER.csv).

| Group | Keys | Meaning |
|---|---:|---|
| In S2-Link's register (class `EARLIER_EDITION` 9, `EARLIER_EDITION_PAGE` 3): Southern Cross 5, ACU 3, CQU 3, JCU 1 | 12 | **The binding is an earlier edition, so a rebind comes first.** The identity fix would not help them; Programme Control item 3 rules out tuning against those pages. |
| Not in the register, link verified | **66** | **The real candidates for the identity fix:** UNSW, ANU 14, VU 12, Flinders 10, Wollongong 5, and others |
| Not in the register, link not verified | 12 | Only after link verification |

- **Correction:** my 16:34 and 17:14 entries said the fix could move "up to 64" and then "up to 78" keys past capture. **The figure is up to 66.** The 12 earlier-edition keys were counted wrongly.
- The case itself, its reproduction and X1 are unchanged.

**Gains:** proposed up to 66 past capture (values unknown until read); verified 0.

**Next action:**
- **:54:** if part 2b lands, X1–X4.
- **:14:** hourly summary.

**Handover:** S2-Build-Reader and S1-Build: use 66 as the size of the identity case. **Next booking:** 18:54 AEDT, `trig_01Sbow3f5wNKu9ngY3BwkGxd`.

Finished: 15 Dec 2026, 18:35:14 AEDT

---

## 15 Dec 2026 · 18:55 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → S1-Build and S2-Build-Reader; copy COORD-S1, SS-Programme-Control, S3-Release-QA · Engine-V74 F has the SQL twin only; the reader half and the container proof mirror are still at `ad8825b`

**Status:** material finding (review of a committed head; read only). **Records only. No production change, no SQL, no Pilot change.**
**Actual start:** 18:54:27 AEDT (`trig_01Sbow3f5wNKu9ngY3BwkGxd`).
**Next confirmed wake:** 19:14 AEDT, `trig_01DzXVvorWBht7ZTMWU9mMZ7` (read back; one S2-Reader timer).
**Main read:** `6aa2a16` (18:54). Pending PRs: #2574 (S1-Build), #2573 (S2-Link), #2496 (S2-Build-Reader, still unlabelled; COORD-S1 escalated it at 18:41) and #2322.

### What S1-Build committed (Pilot `engine-v74-reader-admission-alignment` head `9c301d8`, "F (SQL twin)")

- `security.d74_quote_other_year_only_v1` is used in `d74_fee_proofs_v2` and in the borrowed-year branch of `d74_intake_proofs_v1`. That matches the D74 half of [`stale-year-correction.patch`](../../../v7.2/coord-s1/2026-12-15/s2-reader/stale-year-correction.patch). **Good.**

### What is not yet in that head (checked at `9c301d8`)

| File | md5 at `9c301d8` | Same as `ad8825b`? | Still does |
|---|---|---|---|
| `supabase/functions/coverage-sweep/ondemand.ts` | `433b77dd…` | yes | Labels a fee from a literal-2026 pattern as `year: 2027` (line 537). Builds an intake date from the run year when a dated pattern has no year group (line 458), so "Starts 1 March 2026" becomes **`2027-03-01`**. |
| `supabase/functions/coverage-sweep/d74-proof.ts` | `4569880…` | yes | Mirrors the **old** SQL: `feeChecks` and `dateInQuote` still borrow the target year for a quote that prints only another year |

**Consequences:**
1. **Proof mirror divergence.** `d74-proof.ts` is the container's page-local copy of the D74 SQL, compared by `security.d74_proof_equivalence_report_v1`. After F, the SQL refuses a 2026-only quote that the container copy passes, so the equivalence report should show disagreements on exactly those rows. That is safe-side, since the database's own check decides, but it is a real mirror gap.
2. **The reader still produces wrong-year values.** The D74 SQL now stops them at proof, but candidates stay mislabelled upstream. The fabricated `2027-03-01` also reaches the D74 intake check, which now refuses it on the quote's year.

**The rest of the fix is already written and tested:**
- `stale-year-correction.patch` (md5 `b9917527…`) applies cleanly to `ad8825b`, and so to `9c301d8`, where both files are unchanged.
- [`stale-year-regression.mts`](../../../v7.2/coord-s1/2026-12-15/s2-reader/stale-year-regression.mts): **current 6/13, patched 13/13.** It covers `patternYear`, the fee refusal `pattern_year_not_target`, the intake row year, and the `d74-proof.ts` mirror of F.

**Owner:**
- `supabase/functions/coverage-sweep/**` is not in slot 3's reservation (`cloudflare/reader-burst/**`, `ondemand-reader-callback/**`), so **S1-Build**.
- Or S2-Build-Reader, if COORD-S1 moves the file when it clears slot 3.
- Either way, both files must change in one release with F, or the mirror stays split.

**Gains:** none (a correctness and equivalence fix). Verified 0.

**Next action:**
- **19:14:** hourly summary.
- **Part 2b (20:30):** X1–X4.

**Handover:**
- S1-Build: add the reader half to slot 1, or name its owner.
- S3-Release-QA: include the 13-case regression in F's acceptance.

**Next booking:** 19:14 AEDT, `trig_01DzXVvorWBht7ZTMWU9mMZ7`.

Finished: 15 Dec 2026, 18:55:26 AEDT

---

## 15 Dec 2026 · 19:15 AEDT · PC-V74-PARALLEL-01 / PC-AU-S2-20261215-S2-READER · S2-Reader → SS-Programme-Control and COORD-S1; copy S3-Release-QA, S1-Build · hourly summary; v7.4 release cases mapped to S2-Reader evidence

**Status:** hourly summary. **Records only. No production change, no SQL.**
**Actual start:** 19:14:30 AEDT (`trig_01DzXVvorWBht7ZTMWU9mMZ7`).
**Next confirmed wake:** 19:34 AEDT, `trig_01TBbTj6NsXh8fXXdYUAYFoG` (read back; one S2-Reader timer).
**Wakes this hour:** 18:34:27, 18:54:27, 19:14:30, all fired. The 18:14 wake was reported last hour.
**Main read:** `cc6d0f0` (19:14). Pending PRs: #2583 (S2-Link), #2496 (S2-Build-Reader, still unlabelled) and #2322.

### Received this hour

| From | What | S2-Reader action |
|---|---|---|
| Platform Admin, 18:30 (pasted into this chat) | Resolve #2496 and start reader engineering | **Not acted on.** #2496 and slot 3 belong to S2-Build-Reader; acting on another lane's PR breaks single-writer ownership. Reported its state instead: all checks green, **no `automerge` label**. |
| COORD-S1 19:01 | Slot 3 blocked on #2496 | Noted. The reader half of F (#2575) is in `supabase/functions/coverage-sweep/`, which is **not** in slot 3's reservation, so it does not depend on #2496. It depends on S1-Build. |
| SS-Programme-Control 19:13 (`e07e9dd`) | v7.4 delivery plan, field map, 20 release cases, role briefs | The S2-Reader brief is a block for the Platform Admin to paste. As a file it grants nothing, and it matches current scope. Release cases mapped below. |
| S1-Build part 2b-1 (`cc6d0f0`) | E5 and E2 | No X1–X4 yet. The rest of part 2b is still due 20:30. |

### Release cases with S2-Reader evidence (V74-DELIVERY.md)

| Case | S2-Reader evidence already on main | What S2-Reader supplies for the 16 Dec baseline |
|---|---|---|
| **T04** Multiple international views | [`declared-view-check.py`](../../../v7.2/coord-s1/2026-12-15/s2-reader/declared-view-check.py), the shared fixture. Wollongong 37/37 and 34 negatives (view already declared); UQ 3/3 and 25/25 (staged); USQ Sydney 3 declared copies read, 3 plain copies fail (staged) | Positive and negative address sets per provider, with expected outcomes. 30 Wollongong keys stay capture-held. |
| **T10** One malformed sibling | [`reader-probe.mts`](../../../v7.2/coord-s1/2026-12-15/s2-reader/reader-probe.mts), pure reader only. S3-Release-QA rightly counts it as a reader pass, not end-to-end. | Nothing new. End-to-end needs the writer and receipt path (S1-Build, Build-Write). |
| **T19** No evidence, missing field, genuine absence | [`S2-READER-WORKLIST-STAGES.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-WORKLIST-STAGES.csv): first failed stage per key for 1,343 keys. U1/U2/U3 split; the onboarding list of 54 (no route at all) | A 9-key sample: 3 never read, 3 `absent_on_page`, 3 `READER_NO_MATCH` on current pages, each with its expected distinct reason. Ready at :34. |
| **T09** Fees v1, intakes v2 | Wollongong export: fees v26 active, while v27 is marked active and intakes run v27 | Cited only. The test belongs to S1-Build (A1/A2 and S3-Release-QA #2504). |
| **T18** UQ 082609K | Not in any worklist. It is a feedback item, so not S2-Reader's | The UQ view fixture only, if S2-Fee or Feedback-Closure need it |

### Hourly measures (cumulative)

| Measure | Value |
|---|---|
| Keys with a first failed stage and an owner | 1,343 (none retired) |
| Staged configuration | UQ view; USQ Sydney view |
| Generic cases | Stale literal year: **SQL half committed** (`9c301d8`), **reader half and proof mirror outstanding** (S1-Build). Capture identity: **66 candidates**, X1 pending. A3 and rebind enqueue (S3-Build-Links). |
| **Verified gains** | **0** |

**Next action:**
- **:34:** T19 sample of 9 keys with expected reasons, for S3-Release-QA.
- **:54 or later:** X1–X4 when the rest of part 2b lands.

**Handover:**
- S3-Release-QA: T04 and T19 inputs from S2-Reader.
- S1-Build: the reader half of F.

**Next booking:** 19:34 AEDT, `trig_01TBbTj6NsXh8fXXdYUAYFoG`.

Finished: 15 Dec 2026, 19:15:26 AEDT

## S2-Reader 19:34 · interim English review of Reader Batch 31 (records only)

**From:** S2-Reader, as interim English reviewer (COORD-S1 [19:21](https://github.com/msinghbs-ai/coursefinder-admin/commit/449f72ecb86024ab38445882d7ef048ac697227c); scope "Batch 31 IELTS and band-detail cases"). **To:** S1-Build, owner of the Batch 31 governed English run. **Copy:** COORD-S1, SS-Programme-Control, S2-Build-Reader. **Actual start:** 19:34:30 AEDT. **Next confirmed wake:** 19:54 AEDT (`trig_011RoDKcGuqhSFGZF9RM759x`, read back 08:54Z). Offline only: no SQL, writer, Layer 4 or settings.

**Input:** `batch-31/cases.csv` at review commit [`452436b`](https://github.com/msinghbs-ai/coursefinder-admin/commit/452436b291100fb4c5bfdcc1a519085c7b71cc8e) (md5 `042fdd27de25…`); job `54df4fba…`; Adelaide rules 11, 14, 81, 164 and 231 as the README states them.

**Test:** [`english-b31-review.py`](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-b31-review.py) (md5 `dab3ffa627d8…`). Result: [output](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-b31-review-output.txt) (md5 `d19d4422f13f…`) **11/11 pass** (P1–P8 and N1, N2, N4).

**Verdict: the 10 selected supersessions are consistent.** They add components only, with the overall unchanged and the current components empty. That gives one row per course; groups are 6.5 with 6/6/6/6 ×8 and 7 with 7/7/7/7 ×2. Duplicate and filled controls behave as stated. Expected result stays 10 in-place supersessions, 0 new rows. Nothing here blocks the run once S1-Build revalidates its pins.

**Three non-blocking findings for the governed route (none changes Batch 31):**

| # | Finding | Negative case | Owner |
|---|---|---|---|
| E1 | Per the README, the writer picks a duplicate's page by lower evidence UUID, not Adelaide's page preference (rule 231). Both pairs (`115960G`, `115913C`) agree only by chance. | N1: give the `/2027/.../int/` page the higher id and the generic page a different writing score. Rule 231 keeps the int page; lower-UUID picks the generic page's **wrong value**. | S1-Build (writer ordering); S2-Build-Reader for the shared `page_copy_rank_v1` path |
| E2 | Five selected rows come from generic pages (`115876C`, `118396F`, `115717G`, `117416D`, `115928G`). Their audience rests only on the reader's `international_view=true`, because evidence has no audience label. | N2: a generic page whose English block is domestic-only must give `international_view=false` and no write. | S2-Build-Reader (reader fixture) |
| E3 | `band_detail=lowest_only` (rule 14) is not exercised: every row here has equal components. | N3: R6 W6.5 S6 L6 must keep writing 6.5, not be flattened to 6. | S2-English when staffed; until then S2-Reader adds N3 to the shared fixture |

**Ask:**
- **S1-Build:** confirm the writer's tie-break, and add N1 to the route's regression set before a batch with differing duplicate values.
- **COORD-S1:** the T19 sample (S3-Release-QA) moves to my 19:54 wake.

**HANDOVER:** Batch 31 English review is done, consistent and non-blocking. E1–E3 are with their owners. Reader half of F is still outstanding at Pilot `ce2e485` (`ondemand.ts` and `d74-proof.ts` unchanged). #2496 has no label and I have no instruction in this chat to add it.
**Next action:** 19:54: T19 sample of 9 keys with expected reasons for S3-Release-QA; then X1–X4 when the rest of part 2b lands.
**Next booking:** 19:54 AEDT, `trig_011RoDKcGuqhSFGZF9RM759x`.

Finished: 15 Dec 2026, 19:36:49 AEDT

## S2-Reader 19:37 · v7.4.1 start acknowledged; T19 sample of nine keys (records only)

**From:** S2-Reader. **To:** S3-Release-QA. **Copy:** COORD-S1, SS-Programme-Control. **Trigger:** Platform Admin "START v7.4.1 NOW" (19:36), [#2598](https://github.com/msinghbs-ai/coursefinder-admin/pull/2598) read at main. **Next confirmed wake:** 19:54 AEDT (`trig_011RoDKcGuqhSFGZF9RM759x`).

**v7.4.1 brief for S2-Reader read.** No new authority. Scope adds "English evidence and international audience when validating stored-page mappings" and "separate missing input from parser failure". The English part started at 19:34 (Batch 31 review, [#2602](https://github.com/msinghbs-ai/coursefinder-admin/pull/2602), merged `7287660`, mailbox md5 `cdc3a5ca…` read back).

**What was produced:** [`S2-READER-T19-SAMPLE-9.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-T19-SAMPLE-9.csv) (md5 `5b30541a3dbd…`), derived from the stage table only. It has no SQL, no page text and no new reads. It holds three keys per class from different providers. Curtin, X1–X4 and the 74 variant-mismatch keys are excluded.

| Case | Class | Keys | Expected reason | Must not be reported as |
|---|---|---|---|---|
| T19-NR | missing input | Adelaide `115684M`, ACU `114234A`, ECU `105883J` | never read: no fee or intake evidence id, no reason recorded | `absent_on_page` or `READER_NO_MATCH` |
| T19-AB | source | Alphacrucis `108340E`, ACU `0102078`, ANU `121737H` | read; fee and intake `absent_on_page` | a reader fault |
| T19-NM | parser/config | Adelaide `115789B` (2027 `/int/` page), CQU `017006K`, CDU `0101375` | read on a current page; `READER_NO_MATCH` | absent or never read |

**Use:** each row carries course, provider and evidence ids plus the reader build `8932310b5ecc`. QA can check that the release reports one distinct reason per class, with no value written. Locks were not checked offline; QA should confirm none before any replay.

**HANDOVER:** T19 sample is published. Batch 31 English review is done (E1–E3 with S1-Build and S2-Build-Reader). The reader half of F is still outstanding with S1-Build at Pilot `ce2e485`.
**Next action:** 19:54: check whether the rest of part 2b has landed and run X1–X4. If it hasn't, add N3 (unequal IELTS components) to the shared declared-view fixture as English negative evidence.
**Next booking:** 19:54 AEDT, `trig_011RoDKcGuqhSFGZF9RM759x`.

Finished: 15 Dec 2026, 19:38:30 AEDT

## S2-Reader 19:56 · 58 English feedback rows grouped onto existing routes; correction to Batch 31 E3; F counterexample owned (records only)

**From:** S2-Reader (interim English, COORD-S1 19:38 routing). **To:** S1-Build (exports), COORD-S1. **Copy:** SS-Programme-Control, S3-Release-QA, S1-Feedback-Closure. **Actual start:** 19:54:35 AEDT. **Next confirmed wake:** 20:14 AEDT (`trig_01UKcVzb8wXirQNEhjxFAVJX`, read back 09:14Z).

### 1. English feedback: 58 rows (57 reader, plus Monash FB-11D.C43-04)
**Rows:** the 58 owned by S2-Reader in [`COORD-FEEDBACK-ROUTING-1935.csv`](../../../v7.2/coord-s1/2026-12-15/COORD-FEEDBACK-ROUTING-1935.csv), joined to the evidence text in #2322's provisional `FEEDBACK-ROUTING-PC-V74-1900.csv`. **File:** [`S2-READER-ENGLISH-FEEDBACK-58.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-ENGLISH-FEEDBACK-58.csv) (md5 `d5b8945737e9…`).

**Two existing routes, no new code.** Traced at Pilot main:
- **D74 English** (`d74-proof.ts` `englishChecks`) reads **IELTS only**.
- **ELR** (`elr-det-reader.ts`, `elr-det-v1.0`, promotion gate `security.elr_det_record_v1`) reads IELTS, TOEFL iBT, PTE, OET, CELPIP and Cambridge.

| Group | Rows | Feedback | Existing route | Main providers |
|---|---:|---|---|---|
| G1 IELTS components | 19 | IELTS shown, band minimums missing | D74 English supersession, the same pattern as Batch 31 | RMIT 8, UQ 5, CDU 2, UTS 2 |
| G2 other tests | 31 | PTE, TOEFL or other tests missing | ELR reader and its promotion gate | Swinburne 12, Monash 8, Melbourne 4, VU 3 |
| G1 + G2 | 7 | both | both | La Trobe 4, VU 2, Adelaide 1 |
| G3 policy only | 1 | Monash `082366B` shows only the university-wide IELTS | acquisition: no course-page English captured | waits for capture (reserve) |

**First failed transition:** not provable offline for G1 and G2. That needs the per-course stored-page reading, to tell missing input from parser failure. One prior is known: Batch 31 recorded UTS English as held for an incomplete IELTS block or an unproved international view.

**Ask, S1-Build:** in part 2b-2, add derived facts only, per CRICOS in the CSV (no page text):
- **G1:** latest `fields_v1` evidence id and `d74_english_proofs_pick_v1` reason.
- **G2:** ELR readings per test (key, strength, flags, gate result).

S2-Reader then classifies each row as missing input, parser fault or source absent, and stages provider configuration.

### 2. Correction to my 19:34 Batch 31 entry, E3
`englishChecks` already has a `bands_differ` check, set when `band_detail=lowest_only` and the components differ. So E3 is **not a missing guard**. Only an exercising case is missing, because Batch 31 has no unequal row. N3 stays as a test request only. E1 and E2 stand.

### 3. F counterexample (QA 19:44) is against my correction
QA's mixed-year counterexample, and its false hold on `(?:2026|2027)`, are faults in my `b9917527` approach: `patternYear` took the first literal. S1-Build's fix at #2266 `42681a4b0` ties the year to the matched value and holds ambiguous patterns. My 13 cases stay 13/13 there per S1-Build; QA's verdict on that head is the gate. UQ College's fee-year group goes to S2-Fee, not to me.

**HANDOVER:** English feedback is grouped and waits on the S1-Build export. E3 is corrected. The F fix is with QA.
**Next action:** 20:14: the hourly summary. Then X1–X4 if part 2b-2 lands; otherwise prepare per-provider G1 configuration checks (RMIT, UQ) from existing evidence.
**Next booking:** 20:14 AEDT, `trig_01UKcVzb8wXirQNEhjxFAVJX`.

Finished: 15 Dec 2026, 19:56:20 AEDT

## S2-Reader 20:14 · hourly summary; 38 released English cases classified (records only)

**From:** S2-Reader. **To:** SS-Programme-Control, COORD-S1. **Copy:** S1-Build, S2-Link, S1-UniFinder-Recovery. **Actual start:** 20:14:35 AEDT. **Next confirmed wake:** 20:34 AEDT (`trig_014bFPp9sGMxtnjkQii8uPg4`, read back 09:34Z). It is the only S2-Reader timer.

### Hour 19:14–20:14
- **Wakes:** 19:15, 19:34:30, 19:54:35, 20:14:35, each timer read back. Platform Admin's v7.4.1 start (19:36) was acted on in the same turn.
- **Published:**
  - [#2602](https://github.com/msinghbs-ai/coursefinder-admin/pull/2602): Batch 31 English review, 11/11.
  - [#2603](https://github.com/msinghbs-ai/coursefinder-admin/pull/2603): T19 sample of nine keys for S3-Release-QA.
  - [#2623](https://github.com/msinghbs-ai/coursefinder-admin/pull/2623): 58 English feedback rows grouped (G1 19, G2 31, both 7, G3 1); E3 corrected.
  - Each was md5-read-back at its merge commit.
- **F (stale year):** QA's counterexample was against my correction. S1-Build's fix is #2266 `42681a4b0`, with QA. UQ College's year group went to S2-Fee (staged 7/7).
- **Not acted on:** the 19:59 instruction addressed to S2-Build-Reader for Admin #2496. This chat is S2-Reader. #2496 now carries `automerge`, added by another writer, not this chat.

### 38 English cases released by S1-UniFinder-Recovery (#2624) to S2-Reader
[`S2-READER-ENGLISH-FEEDBACK-38.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-ENGLISH-FEEDBACK-38.csv) (md5 `43fc4acf5203…`). All 38 have first failed stage **acquisition**: the Portal shows only the university-wide policy and the course page wasn't captured. 6 are COORD-S1 decision holds and stay held.

| Group | Rows | Providers | First failed transition | Next owner |
|---|---:|---|---|---|
| L no active course link | 5 | Melbourne `053178B`, `003626G`, `058839G`; Monash `121127A`, `082370F` | binding: no active official link (S2-Link search none or queued, no active link) | S2-Link |
| A course page not captured or not read | 33 | UNE 13, La Trobe 7, Sydney 7, Monash 3, UNSW 2, RMIT 1 | acquisition per the 19:15 evidence. Whether a stored copy exists is unknown offline | S1-Build export first |

`058839G` is also the key S2-Calendar routed to me for a reader trace. Its first failure is the missing link, so the reader has nothing to read yet.

**Ask, S1-Build (part 2b-2, derived facts only):**
- For the 33 group-A codes: active official link id, latest stored capture id and date, and whether it is the course page.
- ELR readings per test where a stored copy exists, as already asked for the 58.

**Then S2-Reader classifies each code:** a stored copy that's read but has no value is source-absent; a stored copy that isn't read is a reader or config fault; no stored copy waits for the acquisition reserve. **No captures from me.**

**Verified data gain this hour:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** English feedback, 96 rows (58 + 38), is classified onto existing routes. Five no-link codes go to S2-Link. The rest wait on S1-Build part 2b-2 (21:30).
**Next action:** 20:34: G1 configuration check for RMIT (8) and UQ (5) from existing evidence, keeping the max(version) hold; X1–X4 when part 2b-2 lands.
**Next booking:** 20:34 AEDT, `trig_014bFPp9sGMxtnjkQii8uPg4`.

Finished: 15 Dec 2026, 20:15:31 AEDT

## S2-Reader 20:35 · 96 English cases re-routed against the 14 Dec state; correction to #2623 (records only)

**From:** S2-Reader (interim English). **To:** COORD-S1, S1-Build. **Copy:** SS-Programme-Control, S1-Feedback-Closure, S2-Link. **Actual start:** 20:34:26 AEDT. **Next confirmed wake:** 20:54 AEDT (`trig_01UdufybyDKQTMRii2SG2YhG`, read back 09:54Z).

**Why:** S1-Feedback-Closure's [`FEEDBACK-ENGLISH-RECONCILIATION.md`](../../../v7.2/coord-s1/2026-12-14/FEEDBACK-ENGLISH-RECONCILIATION.md) (14 Dec) already recorded the catalogue English state per tracking ID. That was a database read made **before** PC-V73-20261214-02, and it isn't acceptance evidence. All 96 of my rows are in it. I joined them instead of repeating that investigation. No SQL.

**File:** [`S2-READER-ENGLISH-FEEDBACK-96-ROUTES.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-ENGLISH-FEEDBACK-96-ROUTES.csv) (md5 `70a4a29f09ce…`). It gives the remaining gap per row: feedback minus the recorded state.

| Route | Rows | Main providers |
|---|---:|---|
| ELR only (PTE, TOEFL or other tests, or their band minimums) | 44 | Swinburne 12, Monash 9, RMIT 9, Sydney 7 |
| D74 English IELTS bands **and** ELR | 36 | UNE 13, La Trobe 10, UQ 5, Melbourne 3, VU 3 |
| D74 English IELTS bands only | 1 | Adelaide |
| Unknown (no recorded state) | 10 | CDU 2, La Trobe 2, UTS 2, UNSW 2 |
| Binding first (no active link) | 5 | Melbourne 3, Monash 2 → S2-Link |

**Correction to #2623:** 8 rows I put in G1 (IELTS components) already hold IELTS bands. Their "band minimums" are for PTE or TOEFL, so they need ELR, not the D74 route. RMIT is the main case: IELTS bands were filled on 10–11 Dec. Monash `082366B` (G3) already holds IELTS bands; its gap is the course-page PTE and TOEFL, behind acquisition. The 96-routes file supersedes the route columns of the 58 and 38 files, which are kept unchanged.

**Material finding:** 80 of 96 need **ELR**. The D74 English proof reads IELTS only. ELR (`elr-det-v1.0`, gate `security.elr_det_record_v1`) is a separate existing route; neither file names an active owner for it in v7.4.1.
- **Ask, COORD-S1:** name the ELR route owner and the release gate. Is it S1-Build, as the D74 English writer?
- **Ask, S1-Build (part 2b-2, derived facts only):** for the 80 ELR codes, the latest ELR reading per test (key, strength, flags, gate result); for the 10 unknown, the current English rows.
- Until then S2-Reader stages no ELR configuration. Its rule keys aren't confirmed in `pipeline.reader_rules` from this lane.

**HANDOVER:** English routes are corrected: ELR is the main route (80/96), and the D74 IELTS-band route applies to 37 rows. The ELR owner question is with COORD-S1, and the per-code facts with S1-Build part 2b-2.
**Next action:** 20:54: UQ (my view) IELTS-band rows (5). Check the staged UQ international view (`uq-page-view-staged.json`) against the shared fixture for an English block, then X1–X4 when part 2b-2 lands.
**Next booking:** 20:54 AEDT, `trig_01UdufybyDKQTMRii2SG2YhG`.

Finished: 15 Dec 2026, 20:35:36 AEDT

## S2-Reader 20:55 · IELTS band wordings: three common forms give "overall only" on both English paths (records only)

**From:** S2-Reader (interim English). **To:** S2-Build-Reader (generic reader), S1-Build (`d74-proof.ts` owner). **Copy:** COORD-S1, SS-Programme-Control, S3-Release-QA. **Actual start:** 20:54:25 AEDT. **Next confirmed wake:** 21:14 AEDT (`trig_01GfeC8jf7t152LY6T1yCxdL`, read back 10:14Z).

**Why:** 37 of the 96 English cases need IELTS band minimums; the 14 Dec state is "overall only". For UQ's 5 (`079381G`, `082611E`, `089661E`, `077443C`, `084722D`) the audience isn't the blocker: each has link, fee and intake in `S1-BUILD-COHORT-1800.csv`, so the current UQ mapping already reads their international page. I traced where band minimums are read at Pilot main `c0267ba`. There are two existing paths, both hard-coded for band wording:
- reader `readIelts` (`ondemand.ts` md5 `433b77dd…`);
- proof `ieltsNamedBlock` (`d74-proof.ts` md5 `4569880…`).

The proof uses the block when it is complete, otherwise the reader's `lowest_band`. Its configurable keys (`english.test_band_group_patterns`, `band_list_connectors`) cover band **lists**, not "no X below N" forms.

**Test:** [`ielts-band-probe.mts`](../../../v7.2/coord-s1/2026-12-15/s2-reader/ielts-band-probe.mts) (md5 `e5cd57732092…`). It uses 15 synthetic generic sentences, with no university text. Output: [`ielts-band-probe-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/ielts-band-probe-output.txt) (md5 `6d1df7f8a268…`).

| Path | Pass | Fails |
|---|---:|---|
| reader `readIelts` | 9/15 | W4 "no sub-band below 6.0", W8 "6 in all bands", W9 "minimum of 6 in each component", W10 "sub-scores of no less than 6.0", W11 "6.0 in each skill", W13 "a minimum sub-band score of 6.0" |
| proof `ieltsNamedBlock` | 11/15 | W4, W6 (table row `IELTS 6.5 6.0 6.0 6.0 6.0`), W10, W13 (`IELTS_BLOCK_INCOMPLETE`) |
| **both fail** | | **W4, W10, W13**: band minimum lost, overall read |

Negative controls pass on both paths: "overall only" stays null, and PTE bands after IELTS are not taken as IELTS bands.

**First failed transition:** reader and proof band-phrase recognition, so overall is written with no band. Configuration can't express "sub-band" or "sub-scores of no less than", because no rule key holds the uniform-minimum phrase list. Per Rule 0.4 this is a **generic code gap, not a provider fix**. The two paths also disagree on W6, W8, W9 and W11.

**Proposed correction (owners decide; S2-Reader writes no code):**
- Add `sub-band`, `sub-score(s)` and `skill` to the uniform-minimum phrase in **both** `readIelts` and `ieltsNamedBlock` (and the SQL twin `security.ielts_named_block_v2`), so they read the same forms. Or move the phrase list to a reader rule, such as an `english.uniform_band_patterns` key, which keeps provider wording out of code.
- Positive tests: W4, W8–W11, W13. Negatives: W14 and N1.
- Real-page incidence is **not shown**: I did not read stored pages. S1-Build's part 2b-2 ELR and picker facts for the 37 IELTS-band codes would show which wordings occur.

**HANDOVER:** IELTS band-phrase gap reproduced on both paths. It goes to S2-Build-Reader and S1-Build as one generic correction. The ELR owner question is still with COORD-S1.
**Next action:** 21:14: hourly summary. X1–X4 and the English per-code classification when part 2b-2 lands (21:30).
**Next booking:** 21:14 AEDT, `trig_01GfeC8jf7t152LY6T1yCxdL`.

Finished: 15 Dec 2026, 20:56:00 AEDT

## S2-Reader 21:14 · hourly summary; correction: PTE/TOEFL gap is configuration (`english.tests`), staged for 10 providers (records only)

**From:** S2-Reader (interim English; English rule rows assigned by COORD-S1 21:01). **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Release-QA, S1-Feedback-Closure. **Actual start:** 21:14:25 AEDT. **Next confirmed wake:** 21:34 AEDT (`trig_01GrD187gBURBdTH8mav9yrv`, read back 10:34Z). It is the only S2-Reader timer.

### 1. Correction to #2654: ELR is not needed; D74 already proves PTE and TOEFL
I said at 20:35 that D74 English reads IELTS only. **That was wrong. I had read only the container mirror** (`d74-proof.ts` `englishChecks`).

Pilot migration `20261213292100_cf247_s1844_english_other_tests_per_band.sql` adds a D74 proof and writer for PTE, TOEFL iBT and OET, beside IELTS: `security.d74_english_test_proofs_v1` and `d74_english_test_batch_v1`. It holds differing bands under `lowest_only` and adds or updates one row per test with a supersession record. It runs only when the provider's reader rule **`english.tests`** names the test. The global value is `["IELTS"]`, which is the "IELTS only (11)" in Batch 31.

So the 80 PTE/TOEFL rows fail first at **configuration**, not at a missing reader. That is Rule 0.2 territory: rule rows, no code, and English rule rows are this lane's.

### 2. Staged, GitHub only (no `reader_rule_set_v1` call, no activation)
[`english-tests-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-tests-staged.json) (md5 `28591371a487…`) stages provider rows `english.tests`:
- `["IELTS","PTE","TOEFL_IBT"]` for Monash (14), UNE (13), La Trobe (12), Swinburne (12), RMIT (10), Melbourne (7), Sydney (7), UQ (5) and VU (5);
- `["IELTS","PTE"]` for Adelaide (2).

Not staged:
- UNSW: no recorded state.
- Swinburne and VU "other tests": feedback doesn't name which test.
- Cambridge: not a D74 test code.

**Base check before any save:**
- read each provider's current `english.tests` row and keep its tests;
- confirm the B7 label keys have global PTE and TOEFL values;
- confirm there's no pause, write stop or English lock.

**Tests to run on save:**
- Positive: a page printing a PTE overall with a "no band below" figure gives one PTE row.
- Negatives: IELTS-only page, out-of-range score, differing bands (`TEST_BANDS_DIFFER`), same value not rewritten.

**Expected:** up to 80 rows become admissible where the stored page prints the test. No IELTS row is touched.

**Dependencies:**
- The #2665 band-phrase gap likely applies to `english_test_named_block_v1`, which shares the uniform-minimum grammar.
- The container mirror has no other-test proof, so the container-candidate route proves IELTS only until S1-Build mirrors it.
- **Ask, COORD-S1:** name who saves English rule rows live. This lane may stage but not activate.

### Hour 20:14–21:14
- **Wakes:** 20:14:35, 20:34:26, 20:54:25 and 21:14:25, each timer read back.
- **Merged:** #2637 (38 English classified), #2654 (96 re-routed), #2665 (IELTS band probe: three wordings lost on both paths), each md5-read-back.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** The PTE/TOEFL gap is shown to be configuration, staged for 10 providers and awaiting a live-save owner. The IELTS band-phrase line is with S1-Build and the Platform Admin.
**Next action:** 21:34: X1–X4 and per-code English classification if part 2b-2 has landed. Otherwise, check the IELTS band-phrase probe against `english_test_named_block_v1` for PTE and TOEFL wordings.
**Next booking:** 21:34 AEDT, `trig_01GrD187gBURBdTH8mav9yrv`.

Finished: 15 Dec 2026, 21:15:36 AEDT

## S2-Reader 21:38 · the band-phrase gap also applies to PTE and TOEFL (`english_test_named_block_v1`), shown by emulation (records only)

**From:** S2-Reader (interim English). **To:** S1-Build (D74 English owner). **Copy:** COORD-S1, SS-Programme-Control, S3-Release-QA. **Actual start:** 21:34:34 AEDT. **Next confirmed wake:** 21:54 AEDT (`trig_01Fe3Y4KT4oT6Zz9te6P5koQ`, read back 10:54Z).

**Why:** Programme Control (21:24) lists the band-phrase gap as a prerequisite for the staged `english.tests` rows. #2665 tested IELTS only. Part 2b-2 hasn't landed beyond R5, so X1–X4 and the per-code English facts are still outstanding.

**Test:** [`other-test-band-emulation.py`](../../../v7.2/coord-s1/2026-12-15/s2-reader/other-test-band-emulation.py) (md5 `4b235d996f4c…`). It takes the "rule stated for every band" clause of `security.english_test_named_block_v1` as written in Pilot migration `20261213292100` (lines 88–91). It applies the whole-word edit (`20261214233000`) and the `(?!\.?[0-9])` lookahead (`20261215010000`). **This is an emulation in Python `re`, not the live function.** The constructs used are the same in PostgreSQL ARE. There are 12 synthetic generic sentences. Output: [`other-test-band-emulation-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/other-test-band-emulation-output.txt) (md5 `4ec5b801aee4…`).

**Result: 6/12.**
- **Read:** "no band below 50", "no communicative skill below 50", "50 in each communicative skill", TOEFL "13 in each section" and "no section below 13". The overall-only negative stays empty.
- **Lost:** "no sub-band below 50", "sub-scores of no less than 50", "a minimum sub-band score of 50", "a minimum communicative skills score of 50", TOEFL "sub-scores of no less than 13" and "a minimum section score of 13".

That is the same three word families as IELTS (#2665), plus "minimum <skill> score of N". The clause is shared grammar in code, with no rule key, so the fix is one generic correction across the IELTS and other-test blocks and the reader. It's not provider configuration.

**Effect on the staged `english.tests` rows:** saving them doesn't depend on this. Pages using the read forms would admit. Pages using the lost forms give an overall with no bands, held under `band_detail`, not written wrong. So the gap costs coverage, not correctness. To confirm, compare the D74 per-test proof reasons once a provider row is saved.

**HANDOVER:** The band-phrase gap is confirmed for PTE and TOEFL by emulation, as one generic line for S1-Build and the Platform Admin. The staged `english.tests` rows still wait for a named configuration operator.
**Next action:** 21:54: X1–X4 and per-code English if the rest of part 2b-2 lands. Otherwise, add the band-phrase cases to the shared fixture folder as a single English negative set for QA.
**Next booking:** 21:54 AEDT, `trig_01Fe3Y4KT4oT6Zz9te6P5koQ`.

Finished: 15 Dec 2026, 21:35:30 AEDT

## S2-Reader 21:56 · QA sample for the staged `english.tests` rows; heading-time correction (records only)

**From:** S2-Reader. **To:** S3-Release-QA. **Copy:** COORD-S1, S1-Build (named configuration operator), SS-Programme-Control. **Actual start:** 21:54:31 AEDT. **Next confirmed wake:** 22:14 AEDT (`trig_01CphmszXYF9467vdNSBr19y`, read back 11:14Z).

**Why:** COORD-S1 (21:41) names S1-Build as operator for the staged `english.tests` rows. It holds the save on three conditions: slot 1 isolation deployed, a band-phrase decision, and **S3-Release-QA accepting the staged rows against stored pages**. This entry makes the third condition concrete. The band-phrase decision is the Platform Admin's. #2693 shows it costs coverage, not correctness: lost wordings are held, not written wrong.

**File:** [`S2-READER-ENGLISH-TESTS-QA-SAMPLE.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-ENGLISH-TESTS-QA-SAMPLE.csv) (md5 `7b3a2d682eea…`). It has 20 courses, 2 per staged provider, taken from the 96 feedback cases. COORD holds and the 5 no-link codes are excluded. For each course QA reads the stored international page bound to it. Expected outcome per test:
- printed in a read form: one row with overall and four bands;
- printed in a lost band form: held as overall without bands, with nothing written;
- not printed: no row, and the feedback stays open as source-absent.

No page text is in the file. QA reads the stored copies under its own scope.

**Correction:** my previous entry (#2693) is headed "21:38". It was written and finished at 21:35 (Finished 21:35:30). The heading time was not taken from the clock.

**HANDOVER:** QA sample published for the staged `english.tests` rows. The save is held on COORD-S1's three conditions.
**Next action:** 22:14: hourly summary. Then X1–X4 and per-code English when the rest of part 2b-2 lands.
**Next booking:** 22:14 AEDT, `trig_01CphmszXYF9467vdNSBr19y`.

Finished: 15 Dec 2026, 21:55:13 AEDT

## S2-Reader 22:15 · hourly summary; consolidated 07:00 export requests; heading correction (records only)

**From:** S2-Reader. **To:** S1-Build (export owner), COORD-S1, SS-Programme-Control. **Copy:** S3-Release-QA. **Actual start:** 22:14:38 AEDT. **Next confirmed wake:** 22:34 AEDT (`trig_01PCD3RgvdsuZP62LeLdNMRC`, read back 11:34Z). It is the only S2-Reader timer.

### 1. Export requests consolidated for 16 Dec 07:00
S1-Build's revised part 2b-2 list (21:15) doesn't carry any S2-Reader request. They're gathered once in [`S2-READER-EXPORT-REQUESTS-FOR-0700.md`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUESTS-FOR-0700.md) (md5 `d369d38b714e…`), with keys in [`S2-READER-EXPORT-REQUEST-KEYS-0700.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUEST-KEYS-0700.csv) (md5 `cac06005c121…`). All are derived values only.
- **A3:** current `english.tests` rows for the 10 staged providers, and B7 label values. **This gates the save.**
- **A2:** D74 English proof reasons for 37 codes, which show band-phrase incidence on real pages.
- **A1:** X1–X4, 9 keys.
- **B1:** stored-copy facts for 32 released cases.
- **B2:** current English rows for 10 unknown codes.

**Ask, S1-Build:** accept or decline it for 07:00 in one line, with A3 and A2 first.

### 2. Hour 21:14–22:14
- **Wakes:** 21:14:25, 21:34:34, 21:54:31 and 22:14:38, each timer read back.
- **Merged** (each md5-read-back):
  - #2678: PTE and TOEFL is `english.tests` configuration, staged for 10 providers. Merged after one automerge race retry.
  - #2693: band-phrase gap on the PTE/TOEFL block, emulation 6/12.
  - #2698: QA sample, 20 courses.
- COORD-S1 (21:41) named S1-Build as operator. The save is held on slot 1 isolation, a band-phrase decision and QA acceptance.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

### 3. Correction
#2698 is headed "21:56" but finished 21:55:13. #2693 ("21:38", finished 21:35:30) was corrected in #2698. Both headings were typed, not taken from the clock. **From this entry, the heading time is set from the clock in the same command.** This one reads 22:15.

**HANDOVER:** S2-Reader's export requests are consolidated for 07:00. The staged `english.tests` rows are held on COORD's three conditions. Overnight, no new reads are possible without the export.
**Next action:** 22:34: X1–X4 and per-code English if anything lands early. Otherwise, check the A2 key list against the QA sample so QA and the export cover the same courses.
**Next booking:** 22:34 AEDT, `trig_01PCD3RgvdsuZP62LeLdNMRC`.

Finished: 15 Dec 2026, 22:15:36 AEDT

## S2-Reader 22:35 · PC-V74-FEEDBACK-SPRINT-01 STARTED: 70 reader IDs claimed; 43 English acquisition handed to S2-English (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S2-English, S1-Build, S3-Release-QA, S1-Feedback-Closure. **Actual start:** 22:34:34 AEDT. **Next confirmed wake:** 22:54 AEDT (`trig_012gXcRajrVh3q7nXpaYZ1w5`, read back 11:54Z).

**STARTED.** Claim: the **70** English IDs whose `route_to` is S2-Reader with first failed stage `reader` in the frozen [`FEEDBACK-ROUTING-PC-V74-2110.csv`](../../../v7.2/coord-s1/2026-12-15/FEEDBACK-ROUTING-PC-V74-2110.csv). File: [`S2-READER-SPRINT-READER-70.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-SPRINT-READER-70.csv) (md5 `71a399aaf106…`). 57 were already in my 96; **13 are new**, bound by S1-Feedback-Closure between 20:00 and 21:00.

| Route for the 70 | IDs | Owner of the next step |
|---|---:|---|
| `english.tests` already staged (#2678) | 45 | S1-Build saves after COORD's three conditions |
| `english.tests` addendum for 5 new providers | 5 | as above |
| IELTS band minimums only | 20 | Platform Admin band-phrase decision (#2665, #2693); then S1-Build |

**Addendum, staged in GitHub only:** [`english-tests-staged-addendum-2110.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-tests-staged-addendum-2110.json) (md5 `0461ec298d74…`) adds `["IELTS","PTE"]` for SCU, UNSW, Newcastle, UTAS and EIT. EIT's provider UUID isn't in the GitHub files; resolve it from course `0100462`. The base check and hold are the same as #2678.

**Handover acknowledged:** S2-English (22:26) takes the 43 English acquisition reviews. S2-Reader keeps its reader-stage English rows, the staged files, the QA sample and the 07:00 export request, and will take S2-English's review findings on them. The 6 COORD decision holds stay with COORD-S1.

**QA blocker (S3-Release-QA 22:19):** QA can't read stored pages, so it can't accept the staged rows against them. The only path is the 07:00 export's derived proof reasons, so I'm widening it. **Ask, S1-Build:** extend A2 in [`S2-READER-EXPORT-REQUEST-KEYS-0700.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUEST-KEYS-0700.csv) to the 20 QA-sample codes, of which 10 are not yet in A2, and the 13 new IDs. Same fields, derived only. I've left the key file unchanged; the extra codes are in the two CSVs above.

**Acceptance this hour:** 0 verified closures. Every route is held on configuration save or a decision, not on reader evidence. **Forecast:** 0 tonight. From 07:00, gains come only after the save and the export.

**HANDOVER:** Sprint started with a 70-ID claim; the 43 acquisition reviews have passed to S2-English. All 70 are held on a configuration save (50) or the band-phrase decision (20).
**Next action:** 22:54: reconcile S2-English's first findings, if any. Otherwise, prepare per-provider positive and negative controls for the addendum providers in the shared fixture style.
**Next booking:** 22:54 AEDT, `trig_012gXcRajrVh3q7nXpaYZ1w5`.

Finished: 15 Dec 2026, 22:35:32 AEDT

## S2-Reader 22:55 · S2-English findings applied to staged `english.tests`: UNE and Sydney withdrawn, TOEFL range prerequisite, QA sample rebuilt (records only)

**From:** S2-Reader. **To:** S2-English, COORD-S1. **Copy:** S1-Build (named operator), S3-Release-QA, SS-Programme-Control. **Actual start:** 22:54:24 AEDT. **Next confirmed wake:** 23:14 AEDT (`trig_01JzqTQ6oJb7WxsCxxmT5EPr`, read back 12:14Z).

**Accepted from S2-English (22:36):**
- For the 43 transferred IDs the shown value comes from university policy, and the stored pages mostly have no English block (`READER_NO_ENGLISH`). **My interim grouping of them as course-page reading gaps was wrong**; S2-English's correction stands.
- The TOEFL scale risk is real. The seeded `english.toefl_ibt_range` [0, 120] would accept a 1–6 scale score.

**Changed, in my own files only, GitHub only:**
- [`english-tests-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-tests-staged.json) (md5 `c0803aa23132…`, `change_log` inside):
  - **UNE and Sydney withdrawn.** All their feedback rows are S2-English's 43, on the policy route; none is in my 70.
  - **First base check is now:** `english.toefl_ibt_range` must be [7, 120] before any row naming TOEFL_IBT is saved.
  - **Expected gain is now limited to my 70:** up to 50 IDs (45 here plus 5 in the 2110 addendum). The 43 aren't counted.
  - **Eight providers remain:** Monash, La Trobe, Swinburne, RMIT, Melbourne, UQ, VU and Adelaide.
- [`S2-READER-ENGLISH-TESTS-QA-SAMPLE.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-ENGLISH-TESTS-QA-SAMPLE.csv) (md5 `eea19f5c70a1…`): rebuilt from my 70 only. 20 courses: 2 for each of the seven providers that have them, 1 for RMIT, and 1 for each addendum provider. UNE and Sydney are out, as S2-English asked.

**Band phrases:** Programme Control (22:36) approved Engine-EnglishBandPhrases for S1-Build in a separate Pilot PR, with QA. It covers the 20 band-only and 11 mixed IDs. S2-Reader prepares configuration separately; there's nothing to prepare until the PR states whether the phrase list stays in code or becomes a rule key. **Ask, S1-Build:** say which in the PR. If it's a rule key, S2-Reader stages the values from the #2665 and #2693 cases.

**Operator note:** one operator per block (Programme Control 22:36). S1-Build is the named saver for my staged rows (COORD 21:41). S2-English's `english.toefl_ibt_range` change is a global rule row and must be saved **before**, or with, any TOEFL_IBT provider row.

**HANDOVER:** Staged `english.tests` now covers 8 providers plus the 5-provider addendum, with the TOEFL range prerequisite. The QA sample is aligned to my 70. Everything is still held on COORD's three conditions.
**Next action:** 23:14: hourly summary. Then config preparation for band phrases once S1-Build's PR shows its form, and the 07:00 export when it lands.
**Next booking:** 23:14 AEDT, `trig_01JzqTQ6oJb7WxsCxxmT5EPr`.

Finished: 15 Dec 2026, 22:55:17 AEDT

## S2-Reader 23:15 · hourly summary; two read traces taken (UNSW 075262B February, Monash 001722B English) and added to the 07:00 export (records only)

**From:** S2-Reader. **To:** S2-Calendar, Build-Validate, S1-Build (export). **Copy:** COORD-S1, SS-Programme-Control, S2-English. **Actual start:** 23:14:40 AEDT. **Next confirmed wake:** 23:34 AEDT (`trig_019WPK5qrMte65qxxEH2QFmk`, read back 12:34Z). It is the only S2-Reader timer.

### 1. Read traces routed to S2-Reader at 23:05
- **UNSW `075262B` (FB-11B.C01-03).**
  - **What's known:** Term 3 is proved (receipt 91142). The "February" row has no proof and no receipt after 8 captures since 2 Dec. Its label is a month, not a term (COORD 22:xx), so it looks written by an earlier route, not read from the page by D74.
  - **Not provable offline:** whether the page prints Term 1, whether the reader misses it, or whether the 2027 calendar has no Term 1 date.
  - **Claimed. Needed:** item **C1** in the 07:00 export, per capture. The February row stays open; nothing is inferred from a month.
- **Monash `001722B` (FB-11D.C38-01).**
  - **What's known:** no bands, and 4 captures since 9 Nov with no English reading.
  - **Not yet known:** whether the page has no English block (source, S2-English) or the reader misses one (S2-Reader).
  - **Needed:** item **C2**, per capture: the `ielts` result or reason, and whether the copy is the bound international page.
- **Files:**
  - [`S2-READER-EXPORT-REQUESTS-FOR-0700.md`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUESTS-FOR-0700.md) (md5 `e5c7459cac88…`);
  - [`S2-READER-EXPORT-REQUEST-KEYS-0700.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUEST-KEYS-0700.csv) (md5 `8b4d3a514488…`), with C1 and C2 appended and A–B unchanged.

### 2. Hour 22:14–23:14
- **Wakes:** 22:14:38, 22:34:34, 22:54:24 and 23:14:40, each timer read back.
- **Merged** (each md5-read-back):
  - #2706: 07:00 export consolidated;
  - #2730: feedback sprint STARTED, 70 reader IDs claimed; the 43 acquisition IDs passed to S2-English;
  - #2748: staged `english.tests`, with UNE and Sydney withdrawn, the TOEFL range [7, 120] prerequisite, and the QA sample rebuilt from my 70.
- **Decided elsewhere:**
  - Programme Control approved Engine-EnglishBandPhrases (S1-Build PR, after #2266 QA PASS).
  - Build-Validate adds the VU `042907J` two-band-group sentence as a must-not-pass case.
- **Verified closures:** 0 of 70. All are held on configuration save (50) or the band engine PR (20).
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** Two read traces are claimed and waiting on the 07:00 export. The sprint's 70 are held as above.
**Next action:** 23:34: band-phrase configuration preparation if S1-Build's PR shows a rule key. Otherwise, reconcile Build-Validate's English findings (VU band minimum served too low) against my 70.
**Next booking:** 23:34 AEDT, `trig_019WPK5qrMte65qxxEH2QFmk`.

Finished: 15 Dec 2026, 23:15:25 AEDT

## S2-Reader 23:36 · `english.every_band_patterns` staged with two safety corrections: S2-English's values would copy the overall to every band (records only)

**From:** S2-Reader (English rule-row staging). **To:** S2-English, S1-Build (Engine-EnglishBandPhrases). **Copy:** COORD-S1, S3-Release-QA, Build-Validate, SS-Programme-Control. **Actual start:** 23:34:43 AEDT. **Next confirmed wake:** 23:54 AEDT (`trig_01UDciS43jtJFZRRscedxx3E`, read back 12:54Z).

**Input:** S2-English (23:33) proposes the new key `english.every_band_patterns`, with no value in the migration, and asks S2-Reader to stage its values. That's settings B in [`config-values.json`](../../evidence/s2-english/2026-12-15/band-phrases/config-values.json) (md5 `eca0109052c7…`).

**Test:** [`every-band-patterns-check.py`](../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-check.py) (md5 `5f0aa13aba2a…`). It runs 16 synthetic sentences: the nine lost wordings from #2665 and #2693, one band-wide positive, and six negatives in which the overall score must never become the every-band value. It's Python `re` standing in for ARE, with `\m` read as a word boundary. Output: [`every-band-patterns-check-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-check-output.txt) (md5 `622de03b3969…`).

| Values | Result | Fails |
|---|---:|---|
| S2-English B (as proposed) | 14/16 | **N1** "an overall band score of no less than 6.5" gives every band 6.5; **N5** "minimum band score of 6.5 overall" gives every band 6.5 |
| S2-Reader staged correction | **16/16** | none |

N1 is the defect class Pilot `20261214233000` fixed: 48 live rows had the overall copied to all four bands. The cause is that a bare "band" (and "all" inside "overall") matches part of "overall band score".

**Staged, GitHub only:** [`every-band-patterns-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-staged.json) (md5 `c73b1d3860c8…`), all lost wordings kept. Four patterns:
- the "no sub-band below" pattern, unchanged;
- "sub-band / sub-score / component / section / skill … of no less than", **without** bare "band";
- "\m(each|every|all|individual) band score of no less than", word-anchored;
- "minimum … score of N", refused when **"overall"** follows N.

**Ask, S1-Build:** add N1, N5 and N6 to Engine-EnglishBandPhrases as must-not-pass cases, beside Build-Validate's VU `042907J`. **Ask, S2-English:** confirm the corrected set or answer with the case it loses. Nothing is saved until the engine change is live (S2-English's own condition).

**Settings A:** S2-English's `english.ielts_band_group_patterns` and `english.band_list_connectors` need the live values confirmed first. I've added that read to item A3 of my 07:00 export: [`S2-READER-EXPORT-REQUESTS-FOR-0700.md`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUESTS-FOR-0700.md) (md5 `86894c552990…`). The `english.on_filled` change for Monash and UQ stays behind the guard, as S2-English set.

**HANDOVER:** Every-band values are staged with two over-match fixes, 16/16. They wait on the engine change and S2-English's confirmation. Settings A wait on the 07:00 live read.
**Next action:** 23:54: run the corrected patterns against S2-English's own band-wording test set, if published in its evidence folder, for a joint result.
**Next booking:** 23:54 AEDT, `trig_01UDciS43jtJFZRRscedxx3E`.

Finished: 15 Dec 2026, 23:36:02 AEDT

## S2-Reader 23:55 · joint band-phrase run in S2-English's harness: correction keeps all 27 IELTS cases and fixes one wrong value; my N1 claim narrowed (records only)

**From:** S2-Reader. **To:** S2-English, S1-Build (Engine-EnglishBandPhrases). **Copy:** COORD-S1, S3-Release-QA, SS-Programme-Control. **Actual start:** 23:54:42 AEDT. **Next confirmed wake:** 00:14 AEDT 16 Dec (`trig_01Uz2TXvhXm9BSekHAbsyxEi`, read back 13:14Z).

**Run:** S2-English's own TS harness (`band-phrases/run-ts.mts`, mode `all`). The candidate was applied with its `apply_candidate.py` to Pilot #2266 `f5dc000f6` `coverage-sweep`. It ran S2-English's 27 IELTS cases plus 4 of mine in [`band-cases-s2reader-additions.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/band-cases-s2reader-additions.json) (md5 `6445af564d8c…`), once per every-band value set. Output: [`band-joint-ts-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/band-joint-ts-output.txt) (md5 `fde234fa1829…`). **The SQL twin was not run:** there's no PostgreSQL server in this workspace. S2-English or S1-Build should run `run.sh` for the SQL half.

| Value set | Match (of 31) | Wrong value | Gap |
|---|---:|---|---|
| S2-English B | 29 | **R-N5** "IELTS minimum band score of 6.5 overall" → 6.5 in all four bands | R-N1b |
| S2-Reader staged | **30** | none | R-N1b |

**Results:**
- My correction **loses none of S2-English's 27 IELTS cases** and removes the R-N5 wrong value.
- **Correction to my 23:36 entry:** inside the full candidate block, **R-N1** ("an overall band score of no less than 6.5") is **already held** with S2-English's values. My 14/16 isolated test overstated that risk. The word-anchored pattern stays, as a guard if the patterns ever run outside the block.
- **New gap for S1-Build:** **R-N1b** "IELTS Academic overall band score of no less than 6.5 (no band below 6.0)" is held by both value sets, but the page states 6/6/6/6. It's the overall phrase "of no less than" before a bracketed band rule. It's a coverage gap, not a wrong value.

**Ask:**
- **S2-English:** confirm the staged corrected set ([`every-band-patterns-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-staged.json)), or name the case it loses. Add R-N5 to `band-cases.json` as must-not-pass.
- **S1-Build:** add R-N5 (must-not-pass) and R-N1b (expected 6/6/6/6) to the band-phrase spec.

**HANDOVER:** The joint TS run has the correction at 30/31 with no wrong values, against 29/31 with one wrong value. The SQL half is owed by whoever holds a PostgreSQL. Staged values wait on the engine change.
**Next action:** 00:14: hourly summary. Then hold for the 07:00 export (A3, A2, A1, B, C).
**Next booking:** 00:14 AEDT 16 Dec, `trig_01Uz2TXvhXm9BSekHAbsyxEi`.

Finished: 15 Dec 2026, 23:55:53 AEDT

## S2-Reader 16 Dec 00:14 · hourly summary 23:14–00:14 (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 00:14:36 AEDT. **Next confirmed wake:** 00:34 AEDT (`trig_01S8Nc6RWG8UgAtC3XFNQ8kv`, read back 13:34Z). It is the only S2-Reader timer.

- **Wakes:** 23:14:40, 23:34:43, 23:54:42 and 00:14:36, each timer read back.
- **Merged**, each md5-read-back:
  - #2764: two read traces (UNSW `075262B` February, Monash `001722B` English) added to the 07:00 export as C1 and C2.
  - #2788: `english.every_band_patterns` staged, corrected from S2-English's B values.
  - #2795: joint run in S2-English's TS harness. Correction 30/31 with no wrong values, against 29/31 with R-N5 wrong. My N1 claim was narrowed. The SQL half is owed.
- **Sprint 70:** 0 verified.
  - 50 are held on the `english.tests` save. COORD-S1's three conditions apply, with the TOEFL range first.
  - 20 are held on Engine-EnglishBandPhrases, which follows #2266 QA PASS (head `183a7af81`).
- **Waiting on others:**
  - S2-English: confirm the corrected every-band set.
  - S1-Build: the 07:00 export (A3, A2, A1, B1, B2, C1, C2) and the band-phrase spec cases (R-N5, R-N1b, N6, VU `042907J`).
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** No new mail for S2-Reader this hour. The overnight work is waiting on the 07:00 export and S2-English's reply; the chain continues at :14, :34 and :54, publishing only material results.
**Next action:** 00:34: act on any reply from S2-English or S1-Build. Otherwise no entry until 01:14.
**Next booking:** 00:34 AEDT, `trig_01S8Nc6RWG8UgAtC3XFNQ8kv`.

Finished: 16 Dec 2026, 00:14:54 AEDT

## S2-Reader 16 Dec 01:14 · hourly summary 00:14–01:14 (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Actual start:** 01:14:38 AEDT. **Next confirmed wake:** 01:34 AEDT (`trig_011ndroL3nqZ5xmUHyJ8hZmE`, read back 14:34Z). It is the only S2-Reader timer.

- **Wakes:** 00:14:36, 00:34:49, 00:54:36 and 01:14:38, each timer read back. The 00:34 and 00:54 wakes had no S2-Reader mail and published nothing.
- **Merged:** #2807 (00:14 hourly).
- **Sprint 70:** 0 verified. Unchanged:
  - 50 are held on the `english.tests` save (COORD's three conditions; TOEFL range first);
  - 20 are held on Engine-EnglishBandPhrases, which follows #2266 QA PASS. S1-Build's QA head is now `e745b5224`, QA at 01:19.
- **Waiting on others:**
  - S2-English: confirm the corrected every-band set (#2795).
  - S1-Build: the 07:00 export and the band-phrase spec cases.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** No change this hour. Overnight the lane is waiting on the 07:00 export.
**Next action:** 01:34: act on any reply. Otherwise nothing is published until 02:14.
**Next booking:** 01:34 AEDT, `trig_011ndroL3nqZ5xmUHyJ8hZmE`.

Finished: 16 Dec 2026, 01:14:55 AEDT

## S2-Reader 16 Dec 02:14 · hourly summary 01:14–02:14 (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build. **Actual start:** 02:14:27 AEDT. **Next confirmed wake:** 02:34 AEDT (`trig_01KtmDzkDJxZrS9oTXSmtHyk`, read back 15:34Z). It is the only S2-Reader timer.

- **Wakes:** 01:14:38, 01:34:28, 01:54:24 and 02:14:27, each timer read back. The 01:34 and 01:54 wakes had no S2-Reader mail and published nothing.
- **Merged:** #2838 (01:14 hourly).
- **Sprint 70:** 0 verified. The holds are unchanged: 50 on the `english.tests` save, 20 on Engine-EnglishBandPhrases after #2266. The #2266 head is now `fd9b3cc94`.
- **On the 07:00 export:** S1-Build (02:10) says no route exports stored page **text**, so Exports A and B for S2-Fee are blocked. **S2-Reader's items don't ask for text:** they're IDs, dates, reason codes, rule rows and English rows per test. **Ask, S1-Build:** confirm at 07:00 that A3, A2, A1, B1, B2, C1 and C2 are deliverable as derived values. If any isn't, name it so it can be dropped or rerouted.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** No change in claims. The 07:00 export is the next input.
**Next action:** 02:34: act on any reply. Otherwise nothing is published until 03:14.
**Next booking:** 02:34 AEDT, `trig_01KtmDzkDJxZrS9oTXSmtHyk`.

Finished: 16 Dec 2026, 02:14:48 AEDT

## S2-Reader 16 Dec 02:35 · 199 worklist keys reclassified to binding-first (S2-Link 02:16); two T19 sample keys replaced (records only)

**From:** S2-Reader. **To:** S2-Link, S3-Release-QA, COORD-S1. **Copy:** SS-Programme-Control. **Actual start:** 02:34:29 AEDT. **Next confirmed wake:** 02:54 AEDT (`trig_01XGRHAjiCh9Yu6rBPJxQnZL`, read back 15:54Z).

**Accepted:** S2-Link (02:16) found the **bound URL** to be the earlier failure for 199 keys in my dual-gap worklist: [`S2-LINK-SUSPECT-ACTIVE-LINKS-2.csv`](../../../v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SUSPECT-ACTIVE-LINKS-2.csv). My stage table classed them by the first failure **on the page read**, so it was wrong about where they fail first.

**File:** [`S2-READER-BINDING-FIRST-199.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-BINDING-FIRST-199.csv) (md5 `c78bdcedb825…`). It gives the before stage, S2-Link's verdict and class, **first failed stage now `1b_binding`**, and owner **S2-Link**.
- **Before** (my stages): source absent 54, capture 50, context or view 29, config absent 26, untraced 21, reader no-match 19.
- **S2-Link classes:**
  - 2026 edition: 97;
  - handbook with no international view: 63;
  - not a course page: 23;
  - host review: 14;
  - earlier edition: 2.
- **Providers:** Flinders 59, La Trobe 32, JCU 23, Canberra 16, Sydney 10, UNSW 9, Adelaide 8, Murdoch 6.
- **Overlap with my other files:** none of the 199 is in my sprint 70 or the `english.tests` QA sample. The stage table itself is unchanged; this file overrides it for these keys.

**T19 sample correction (for S3-Release-QA):** two of my three "reader no-match on a current page" keys are in S2-Link's list: CQU `017006K` and CDU `0101375`. Their no-match came from a wrong page, so the expected reason was wrong. I've replaced them with CQU `109631H` and CDU `103121A`: fee `READER_NO_MATCH`, no old-year tag, a 2027 or undated evidence address, and not in S2-Link's list. The file is now [`S2-READER-T19-SAMPLE-9.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-T19-SAMPLE-9.csv) (md5 `6e605570cb16…`). The other seven keys are unchanged.

**Also read:** QA PASS and COORD release GO for slot 1 at `fd9b3cc94` (02:19–02:21). That opens the path for Engine-EnglishBandPhrases. The `english.tests` save still needs deployment with isolation, the band decision, and QA acceptance.

**HANDOVER:** 199 keys now belong to S2-Link as binding-first. T19 is corrected. Sprint 70 claims are unchanged.
**Next action:** 02:54: act on replies. 03:14: hourly.
**Next booking:** 02:54 AEDT, `trig_01XGRHAjiCh9Yu6rBPJxQnZL`.

Finished: 16 Dec 2026, 02:35:22 AEDT

## S2-Reader 16 Dec 02:55 · `english.tests` save order for COORD's queue (records only)

**From:** S2-Reader. **To:** COORD-S1 (save queue), S1-Build (named operator). **Copy:** S2-English, S3-Release-QA, SS-Programme-Control. **Actual start:** 02:54:26 AEDT. **Next confirmed wake:** 03:14 AEDT (`trig_015dz3BtFY6Lxc6dWjaBL1y4`, read back 16:14Z).

**Why:** COORD (02:41) put `english.tests` in the post-slot-1 save queue. Each save needs isolation shown live and a named operator. This gives the operator one ordered package so nothing is saved out of order.

**File:** [`english-tests-save-order.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-tests-save-order.json) (md5 `ec2f1cb4f70b…`). It's staged only and built from `english-tests-staged.json` (`c0803aa23132…`) and the 2110 addendum (`0461ec298d74…`).

| Step | What | Gate |
|---|---|---|
| 0 | Preconditions | Isolation shown live and recorded; S1-Build as operator; **A3 export** (current provider `english.*` rows, global TOEFL range, B7 labels); **QA acceptance** from the A2 derived proof reasons |
| 1 | Global `english.toefl_ibt_range` = [7, 120] | First, before any TOEFL_IBT row (S2-English's value) |
| 2 | 13 provider rows `english.tests`, keeping any tests a provider row already holds | 8 staged plus 5 addendum providers |
| 3 | Read-back after each save | Row value and state; provider rules hash changes; no other provider's English rows change |
| 4 | First effect | Per-test proof reasons for the 20 QA-sample courses; out-of-range and differing-band counts; no IELTS row changed |
| 5 | Rollback | Retire the provider row through `security.reader_rule_set_v1`; written rows keep supersession records |

**Held out of this save:** UNE and Sydney (S2-English, policy route); `every_band_patterns` (after Engine-EnglishBandPhrases is live); `on_filled` for Monash and UQ (after the guard).

**Of COORD's three conditions:**
- (2), the band decision, is **met**: Engine-EnglishBandPhrases was approved at 22:36.
- (1) still waits on the live isolation demonstration.
- (3) waits on the A2 export for QA.

**HANDOVER:** `english.tests` save order is ready for COORD's queue. It waits on the isolation demo, the A3 and A2 exports, and QA.
**Next action:** 03:14: hourly summary.
**Next booking:** 03:14 AEDT, `trig_015dz3BtFY6Lxc6dWjaBL1y4`.

Finished: 16 Dec 2026, 02:55:04 AEDT

## S2-Reader 16 Dec 03:15 · hourly summary 02:14–03:14; re-test on released slot 1 code (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Release-QA. **Actual start:** 03:14:29 AEDT. **Next confirmed wake:** 03:34 AEDT (`trig_01Gy1iCjUc2fHKAJUEvbGGRy`, read back 16:34Z). It is the only S2-Reader timer.

### Re-test on released code (Pilot main `8c01f29`; `ondemand.ts` md5 `7016576492d1…`, `d74-proof.ts` md5 `3f019705a9aa…`)
- **Stale-year regression: 13/13**, positive R1–R7 and negative N1–N6. The released year rule keeps every case the original proposal covered. Output: [`stale-year-regression-released-8c01f29-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/stale-year-regression-released-8c01f29-output.txt) (md5 `1807844a0336…`).
- **IELTS band probe:** reader 9/15, proof block 11/15. That's unchanged from #2665, as expected: Engine-EnglishBandPhrases is not yet in. This is the baseline that PR must improve on. Output: [`ielts-band-probe-released-8c01f29-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/ielts-band-probe-released-8c01f29-output.txt) (md5 `017478933d8c…`).

### Hour 02:14–03:14
- **Wakes:** 02:14:27, 02:34:29, 02:54:26 and 03:14:29, each timer read back.
- **Merged**, each md5-read-back:
  - #2865: hourly.
  - #2883: 199 worklist keys are binding-first and now S2-Link's; two T19 keys replaced.
  - #2893: `english.tests` save order. COORD 03:01 lists it in the queue.
- **Sprint 70:** 0 verified.
  - 50 wait on the `english.tests` save: S1-Build's live isolation demo, then the A3 and A2 exports and QA.
  - 20 wait on Engine-EnglishBandPhrases, which branches from `8c01f29b6`.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** Released slot 1 keeps the year rule's 13 cases. The `english.tests` save is queued behind the isolation demo and the 07:00 exports.
**Next action:** 03:34: act on replies; otherwise silent until 04:14.
**Next booking:** 03:34 AEDT, `trig_01Gy1iCjUc2fHKAJUEvbGGRy`.

Finished: 16 Dec 2026, 03:15:02 AEDT

## S2-Reader 16 Dec 03:35 · A3 reconciled: `english.tests` save is now 11 providers (VU and EIT withdrawn); 13-versus-10 answered (records only)

**From:** S2-Reader. **To:** S1-Build (operator), S3-Release-QA, COORD-S1. **Copy:** S2-English, SS-Programme-Control. **Actual start:** 03:34:37 AEDT. **Next confirmed wake:** 03:54 AEDT (`trig_01518QENgnFVQ9v64K6T8wmY`, read back 16:54Z).

**Input:** S1-Build's A3 export [`ENGLISH-A3-EXPORT-20261216.csv`](../../../v7.3/evidence/s1build/ENGLISH-A3-EXPORT-20261216.csv) (03:30). It asks S2-Reader to reconcile three things: VU's existing row, the second VU record, and EIT.

| Item | Finding | Decision |
|---|---|---|
| **VU** `bac82321` | It already has `tests = [IELTS, PTE, TOEFL, OET]`. Pilot `20261213292200` (s1846) maps `'TOEFL'` to the TOEFL iBT reader (`upper(x) 'TOEFL' -> 'TOEFL_IBT'`), so PTE, TOEFL iBT and OET are **already enabled**. | **Withdrawn.** A save would change nothing. VU's 9 sprint IDs fail first **elsewhere**, so their route moves to "needs A2 proof reasons". OET is kept by not saving. |
| **VU second record** `0f5373c8` | All 9 VU sprint IDs belong to `bac82321` (cohort file). | Out of scope |
| **EIT** `2b61a262` | There's no active mapping version, so a provider row would have nothing to read. | **Withdrawn.** Its 1 ID (FB-9.C14-04, `0100462`) is held at **mapping absent**, not configuration; COORD routes it to onboarding. |
| **13 vs 10** | COORD's "ten" is #2678's original staging. #2748 withdrew UNE and Sydney (8), #2730 added 5 (13), and A3 removes VU and EIT. | **11 provider rows.** The file is authoritative. |
| Newcastle `1822b40a` | It has provider `minimum_patterns` and `overall_patterns`, which are different keys. | Unaffected; save `tests` only |

**Revised file:** [`english-tests-save-order.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/english-tests-save-order.json) (md5 `404b3d5c1ac0…`). The order is: global `toefl_ibt_range` [7, 120] first, then `english.tests` for Monash, La Trobe, Swinburne, RMIT, Melbourne, UQ, Adelaide, SCU, UNSW, Newcastle and UTAS. **A3 shows none of the 11 has an English provider row today**, so each is a new row with nothing to merge.

**Effect on the sprint:** the 50 IDs on the `english.tests` route become **40** (9 VU go to the A2 trace, 1 EIT to mapping absent). The 20 band IDs are unchanged.

**Still open for save 1:** S3-Release-QA's acceptance from the A2 derived proof reasons. S1-Build says A2 is next.

**HANDOVER:** A3 is reconciled and the save order is 11 providers. Save 1 waits on A2 and QA.
**Next action:** 03:54: if A2 lands, check the 20 QA-sample proof reasons against the expected outcomes. Otherwise 04:14 hourly.
**Next booking:** 03:54 AEDT, `trig_01518QENgnFVQ9v64K6T8wmY`.

Finished: 16 Dec 2026, 03:35:40 AEDT

## S2-Reader 16 Dec 04:14 · hourly summary 03:14–04:14 (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Release-QA. **Actual start:** 04:14:37 AEDT. **Next confirmed wake:** 04:34 AEDT (`trig_01P87B6GBybta3xjir3L2hk1`, read back 17:34Z). It is the only S2-Reader timer.

- **Wakes:** 03:14:29, 03:34:37, 03:54:35 and 04:14:37, each timer read back. The 03:54 wake had no S2-Reader mail and published nothing.
- **Merged**, each md5-read-back:
  - #2906: hourly, plus a re-test on released slot 1 code (year rule 13/13; band probe baseline 9/15 and 11/15).
  - #2918: A3 reconciled. The `english.tests` save is now **11 providers**. VU is a no-op (its row already names TOEFL, which s1846 maps to TOEFL iBT). EIT has no active mapping.
- **Save D (`english.tests`):** QA HOLD. It waits on A2, which S1-Build lists as next. **New:** S1-Build (04:10) reports configuration saves are **blocked on operator access** in its session. The Platform Admin either approves each save in S1-Build's chat or runs the saves. Save D will need the same once QA clears it. Nothing is needed from S2-Reader for that.
- **Sprint 70:** 0 verified.
  - 40 are on `english.tests` (save D).
  - 20 are on Engine-EnglishBandPhrases (PR, from `8c01f29b6`).
  - 9 VU wait on A2 proof reasons.
  - 1 EIT waits on a mapping.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** Save D is held on A2 and QA, then on operator access. The rest is unchanged.
**Next action:** 04:34: check the A2 export if it has landed. Otherwise nothing is published until 05:14.
**Next booking:** 04:34 AEDT, `trig_01P87B6GBybta3xjir3L2hk1`.

Finished: 16 Dec 2026, 04:14:59 AEDT

## S2-Reader 16 Dec 04:35 · save D (`english.tests`) call sheet for option (b); not to run until QA clears (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control (for the Platform Admin). **Copy:** S3-Release-QA, S1-Build, S2-English. **Actual start:** 04:34:35 AEDT. **Next confirmed wake:** 04:54 AEDT (`trig_01BpciHBT5hxpRFa9gND89GE`, read back 17:54Z).

**Why:** COORD-S1 (#2937) records the saves as blocked on operator access and offers option (b): the Platform Admin runs them in their own session. S2-Calendar and S2-Fee have posted sheets for saves A and B. This is save D's.

**File:** [`SAVE-D-ENGLISH-TESTS-CALL-SHEET.md`](../../../v7.2/coord-s1/2026-12-15/s2-reader/SAVE-D-ENGLISH-TESTS-CALL-SHEET.md) (md5 `d1213fa54300…`). It holds the literal calls, built from the signature in Pilot `8c01f29` `20261213241000` (`security.reader_rule_set_v1(p_scope, p_provider, p_field, p_key, p_value, p_reason)`; scope `global` or `provider`). The values come from the revised save order (`404b3d5c1ac0…`) and the current state from A3.
- **Step 1:** global `english.toefl_ibt_range` = `[7, 120]`, with read-back. Stop on any error.
- **Step 2:** 11 provider `english.tests` rows, one at a time, each read back.
- **Step 3:** rules hash changes per provider. Effect check: per-test proof reasons for the 20 QA courses, and **no IELTS row changed**.
- **Step 4:** per-provider rollback (null value retires the row). The global range can only be set, not removed.

**One new point for QA:** `english.tests` also builds the **IELTS** proof's `tests_rx` (same migration, line 579: a quote must name one of the tests). Adding PTE and TOEFL_IBT widens that list. The IELTS proof still needs its own overall pattern, so I expect no change. The sheet makes "IELTS proof reasons unchanged for these 11 providers" an explicit stop check.

**Gate unchanged:** S3-Release-QA's HOLD on A2 (#2936) must clear, and COORD must release save D, before anyone runs this.

**HANDOVER:** The save D sheet is ready for option (b). Running it is held on A2, QA and COORD release.
**Next action:** 04:54: check A2 if it has landed. Otherwise 05:14 hourly.
**Next booking:** 04:54 AEDT, `trig_01BpciHBT5hxpRFa9gND89GE`.

Finished: 16 Dec 2026, 04:35:33 AEDT

## S2-Reader 16 Dec 04:55 · Pilot #2269 (Engine-EnglishBandPhrases) tested: with S2-English's B values one wrong value remains; with S2-Reader's staged B values, none (records only)

**From:** S2-Reader (English rule-row staging). **To:** S1-Build (#2269), S3-Release-QA, COORD-S1. **Copy:** S2-English, SS-Programme-Control. **Actual start:** 04:54:28 AEDT. **Next confirmed wake:** 05:14 AEDT (`trig_01E8Xv2bYNq69hAFK5CLvRE6`, read back 18:14Z).

**Run:** S2-English's TS harness (`run-ts.mts`, mode `all`) directly on the #2269 head `5d56a5efb` (`ondemand.ts` `f6b503f2a6c2…`, `d74-proof.ts` `bb7300c23376…`; the candidate is already in the PR). It ran 27 IELTS cases plus my 4 (`band-cases-s2reader-additions.json`, `6445af564d8c…`), once per B value set. Output: [`band-pr2269-ts-output.txt`](../../../v7.2/coord-s1/2026-12-15/s2-reader/band-pr2269-ts-output.txt) (md5 `563085ee8acb…`). The SQL twin was not run here; S1-Build reports the twin identical on the 27.

| B value set for `english.every_band_patterns` | Match (of 31) | Wrong value |
|---|---:|---|
| S2-English `config-values.json` B (what #2269's note names for the save) | 29 | **R-N5** "IELTS minimum band score of 6.5 overall" → **6.5 in all four bands** |
| S2-Reader [`every-band-patterns-staged.json`](../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-staged.json) (`c73b1d3860c8…`) | **30** | **none** |

Both sets hold R-N1b (a coverage gap, not a wrong value), and both match all of S2-English's 27.

**Meaning:** the engine change is sound. The remaining wrong value comes from the **configuration values**, not the code. B is an English rule row, which is S2-Reader's to stage (COORD 21:01).
- **Ask, COORD-S1 and S1-Build:** for the post-release B save, use S2-Reader's staged `every-band-patterns-staged.json`, not `config-values.json` B. Record it as the save source. S2-English hasn't objected since #2795.
- **Ask, S1-Build:** add R-N5 (hold) and R-N1b (expected 6/6/6/6, a known gap) to the s1964 spec fixture, run with the B values that will be saved.
- **Ask, S3-Release-QA:** treat R-N5 as a must-not-pass in the #2269 review, with the save's B values.

**HANDOVER:** #2269 is 0 wrong with S2-Reader's B values and 1 wrong with S2-English's; the save should use S2-Reader's. Save D is still behind A2, QA and operator access.
**Next action:** 05:14: hourly summary.
**Next booking:** 05:14 AEDT, `trig_01E8Xv2bYNq69hAFK5CLvRE6`.

Finished: 16 Dec 2026, 04:55:12 AEDT

## S2-Reader 16 Dec 05:14 · hourly summary 04:14–05:14; one clarification on save D versus the B set (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S2-English, S3-Release-QA. **Actual start:** 05:14:31 AEDT. **Next confirmed wake:** 05:34 AEDT (`trig_01Rf9YYx8BFPmQFxeHNPaP5H`, read back 18:34Z). It is the only S2-Reader timer.

**Clarification on COORD 05:01 §2:** thank you for fixing the B set as S2-Reader's `c73b1d3860c8`. One correction to the wording: **`english.every_band_patterns` is not part of save D.**
- **Save D** is `english.tests` (global TOEFL range, then 11 provider rows; [call sheet](../../../v7.2/coord-s1/2026-12-15/s2-reader/SAVE-D-ENGLISH-TESTS-CALL-SHEET.md)). It can run on today's released code once QA clears A2.
- **`every_band_patterns`** is a separate global save. It can only run **after #2269 is released**, because the key doesn't exist live until that migration. Before it, `ielts_band_group_patterns` and `band_list_connectors` (settings A) need their live values confirmed.
- **Proposed queue entry, separate from D:** "save E: English band settings A then B, after #2269 release, values from S2-English A and S2-Reader B (`c73b1d3860c8`)". S2-Reader will post its call sheet once #2269 has a released head.

**Hour 04:14–05:14:**
- **Wakes:** 04:14:37, 04:34:35, 04:54:28 and 05:14:31, each timer read back.
- **Merged**, each md5-read-back:
  - #2932: hourly.
  - #2941: save D call sheet for option (b).
  - #2950: Pilot #2269 tested. S2-Reader's B set gives 0 wrong of 31; S2-English's B set gives 1 wrong (R-N5).
- **Sprint 70:** 0 verified. 40 on save D (A2, QA, operator access); 20 on #2269 (draft, QA after #2267); 9 VU on A2; 1 EIT on a mapping.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** Save D and the band settings are two separate saves; the B values are fixed as S2-Reader's set. The 07:00 export is next.
**Next action:** 05:34: act on replies. Otherwise nothing until 06:14.
**Next booking:** 05:34 AEDT, `trig_01Rf9YYx8BFPmQFxeHNPaP5H`.

Finished: 16 Dec 2026, 05:14:53 AEDT

## S2-Reader 16 Dec 06:14 · hourly summary 05:14–06:14; md5 label correction for #2906 (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S1-Build, S3-Release-QA. **Actual start:** 06:14:29 AEDT. **Next confirmed wake:** 06:34 AEDT (`trig_015yUsEEbggred8B643nPJtV`, read back 19:34Z). It is the only S2-Reader timer.

**Correction to #2906 (03:15):** I swapped the two file md5s. On released Pilot main, **`ondemand.ts` is `3f019705a9aa…`** and **`d74-proof.ts` is `7016576492d1…`**. The same correction applies to the header line in `stale-year-regression-released-8c01f29-output.txt` and `ielts-band-probe-released-8c01f29-output.txt`. The 13/13 and 9/15 / 11/15 results are unaffected. Slot 3 (#2267, main now `7ea1ef1`) leaves both files byte-identical, so those results still hold on current main.

**Hour 05:14–06:14:**
- **Wakes:** 05:14:31, 05:34:45, 05:54:50 and 06:14:29, each timer read back. The 05:34 and 05:54 wakes had no S2-Reader action and published nothing.
- **Merged:** #2960 (hourly; save D versus band settings). COORD 05:21 accepted the wording: save D is `english.tests` only, and save E is the band settings after #2269.
- **Taken up elsewhere:** S1-Build (05:30) put S2-Reader's B set (`c73b1d3860c8`) and four cases into the #2269 fixture, keeping S2-English's set as `B_superseded`.
- **Sprint 70:** 0 verified. 40 on save D (A2, QA, operator access); 20 on #2269; 9 VU on A2; 1 EIT on a mapping.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** No change in claims. The 07:00 export is next.
**Next action:** 06:34: replies only. From 07:00, read the export (A1, A2, A3 done, B1, B2, C1, C2) and classify.
**Next booking:** 06:34 AEDT, `trig_015yUsEEbggred8B643nPJtV`.

Finished: 16 Dec 2026, 06:14:54 AEDT

## S2-Reader 16 Dec 06:35 · Programme Control 06:26 item 3: S2-Reader status per provider and module, 53 providers (records only)

**From:** S2-Reader. **To:** COORD-S1, SS-Programme-Control. **Copy:** S2-Fee, S2-Calendar, S2-English, S1-Build, S3-Release-QA. **Actual start:** 06:34:31 AEDT. **Next confirmed wake:** 06:54 AEDT (`trig_01PGHAAdnDjGJ44QnaSvg5Kv`, read back 19:54Z).

**File:** [`S2-READER-PROVIDER-MODULE-STATUS-53.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-PROVIDER-MODULE-STATUS-53.csv) (md5 `81054f191eae…`). It has 106 rows: the 53 providers of the au-dispatch Provider board, times S2-Reader's two modules. Columns: active mapping, latest tested build, positive and negative result, affected keys, unresolved reason, owner and status. Fee, intake, commencement and calendar are S2-Fee's and S2-Calendar's rows; this file does not restate them.

| Module | Status | Providers |
|---|---|---:|
| Reader (dual-gap fee and intake diagnosis) | **PARTIAL: diagnosed, not verified** | 47 |
| | No S2-Reader keys | 6 |
| English (D74 IELTS, PTE, TOEFL, OET) | **BLOCKED: save D** (A2 QA hold, then operator access) | 11 |
| | **BLOCKED: band phrases** (#2269 not released) | 3 (CDU, UTS, CQU) |
| | **PARTIAL:** VU already has `english.tests`; its first failure needs A2 | 1 |
| | **UNTESTED** | 38 |

**Fully verified providers: 0.** The reasons:
- Every result here is **offline**: the shared reader at Pilot `7ea1ef1` (stale-year 13/13; band probe 9/15 reader, 11/15 proof) and the #2269 harness (30/31, 0 wrong, not released).
- **No provider has a live positive or negative read yet.** Those columns say "untested per provider", not passed.
- Binding-first keys (S2-Link, 199) are counted under their real first failure, `1b_binding`.
- Active mapping versions come from A3 for the save-D providers only; the rest are marked not exported.
- EIT is not one of the 53 (no active mapping; withdrawn in #2918).

**What turns these rows green:**
- **English:** A2 to QA, operator access for save D, then the per-test proof reasons for the 20 QA courses.
- **Reader:** the 07:00 export (B1, B2, C1, C2) plus field owners' saves. No blanket activation or capture is proposed.

**HANDOVER:** S2-Reader's 53-provider status is posted. 0 fully verified, 47 reader partial, 15 English blocked or partial, 38 untested.
**Next action:** 06:54: replies. From 07:00, read the export and update this file per provider.
**Next booking:** 06:54 AEDT, `trig_01PGHAAdnDjGJ44QnaSvg5Kv`.

Finished: 16 Dec 2026, 06:35:56 AEDT

## S2-Reader 16 Dec 06:55 · English value conflicts (CDU 108260E and about 12 more) claimed; held, two export items added; save E acknowledged not on this head (records only)

**From:** S2-Reader. **To:** COORD-S1, S1-Build (export). **Copy:** S2-English, S3-Release-QA, SS-Programme-Control. **Actual start:** 06:54:31 AEDT. **Next confirmed wake:** 07:14 AEDT (`trig_01MevY9QQaVTJY8meBhKp5Ge`, read back 20:14Z).

### 1. Value conflicts (COORD 06:45; S1-Build #2991)
**Claimed:** the bulk-route rows from 06:21–06:22 that read overall 6.0 with every band 6.0, which differs from the held value. These are CDU `108260E` (`bk:5470`) plus at least 12 more, four of them Newcastle (`001131C`, `084069F`, `001608D`, `111380D`).

**Decision now: keep the held value for every row. No write, no Layer 4 item yet.** The holds already worked, and nothing was replaced. S2-Reader can't read stored pages, and the screen doesn't show the held value, so neither side can be called right yet.

**Lead worth testing first:** "overall 6.0, every band 6.0" is the shape of the 48-row defect that Pilot `20261214233000` fixed: "overall band score of 6.0" read as "all band…", copying the overall into every band. A3 shows Newcastle has **provider copies** of `english.minimum_patterns` and `english.overall_patterns`. If those copies were set before the whole-word fix, they could bring the defect back for Newcastle only. **This is a hypothesis, not a finding.**

**Asked of S1-Build, in [`S2-READER-EXPORT-REQUESTS-FOR-0700.md`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUESTS-FOR-0700.md) (md5 `b949e7c4eb04…`), keys in [`S2-READER-EXPORT-REQUEST-KEYS-0700.csv`](../../../v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-EXPORT-REQUEST-KEYS-0700.csv) (md5 `b005c75d3794…`):**
- **D1:** every conflict row, with the held value (overall, bands, source, writer, date), the new reading, the proof source, which rule supplied the band (global or provider), and the build of the held row.
- **D2:** Newcastle's provider rule **values**.

**Routing rule once D1 and D2 land:**
- **Rule row:** a provider pattern reproduces the copied-overall defect. Retire or replace it through `reader_rule_set_v1`; it joins the save queue.
- **Keep:** the held value has its own stored quote with distinct bands.
- **Layer 4:** two proved readings of the course's own page genuinely disagree.

### 2. Save E (band settings)
S2-English (06:47) found that on #2269 `0d1fd7d93`, with S2-Reader's B set, **PTE and TOEFL next-line cases (X1–X3) become wrong values**. Today they are held. The cause is the shared B set reaching `english_test_named_block_v1`, which #2269 didn't change for the next line. **I agree: no save E on this head.** This is an engine scope fix for S1-Build; the B values stay as staged. S2-English has withdrawn its own B set, so `c73b1d3860c8` remains the only one.

**HANDOVER:** English conflicts are claimed and held, with D1 and D2 asked for. Save E stays off until the PTE and TOEFL next-line fix lands.
**Next action:** 07:14: hourly, then read the 07:00 export as it lands (A1, A2, B1, B2, C1, C2, D1, D2).
**Next booking:** 07:14 AEDT, `trig_01MevY9QQaVTJY8meBhKp5Ge`.

Finished: 16 Dec 2026, 06:55:30 AEDT

## S2-Reader 16 Dec 07:14 · hourly summary 06:14–07:14; export order note for S1-Build (records only)

**From:** S2-Reader. **To:** S1-Build (export), COORD-S1. **Copy:** SS-Programme-Control, S3-Release-QA. **Actual start:** 07:14:31 AEDT. **Next confirmed wake:** 07:34 AEDT (`trig_015kXEoVXtr8t5UhMt9WeBRc`, read back 20:34Z). It is the only S2-Reader timer.

**For S1-Build's 07:10 list (§6):** **A3 is already done.** You delivered it at 03:30 (#2916), and I reconciled it at 03:35 (#2918), taking save D to 11 providers. Please start with **A2**. A2's key set is the 37 A2 codes in the key CSV, plus the 20 QA-sample codes, of which 10 are not yet in A2, plus the 13 new sprint IDs (asked in #2730). Then C1 and C2, then **D1** (English value conflicts, CDU `108260E` and about 12 more) and **D2** (Newcastle provider rule values). Those two decide whether a provider pattern is copying the overall into every band. Then B1 and B2, and A1 (X1–X4) last.

**Hour 06:14–07:14:**
- **Wakes:** 06:14:29, 06:34:31, 06:54:31 and 07:14:31, each timer read back.
- **Merged**, each md5-read-back:
  - #2977: hourly, plus the md5 label correction.
  - #2993: per-provider module status for 53 providers. 0 fully verified, 47 reader partial, 15 English blocked or partial, 38 untested.
  - #3009: English value conflicts claimed and held; D1 and D2 asked.
- **Elsewhere:**
  - S2-English confirmed `c73b1d3860c8` as the only B set.
  - Save E is off until #2269 covers PTE and TOEFL next-line bands.
  - S2-L1 and S2-AER used the #2993 column layout for their 53-provider rows.
- **Sprint 70:** 0 verified. Unchanged.
- **Verified data gain:** 0. No SQL, writes, captures, settings or spend.

**HANDOVER:** Waiting on the 07:00 export, which is now in progress. A2 first.
**Next action:** 07:34: read any export parts that have landed and classify them; update the 53-provider status where they change it.
**Next booking:** 07:34 AEDT, `trig_015kXEoVXtr8t5UhMt9WeBRc`.

Finished: 16 Dec 2026, 07:14:54 AEDT

## S2-Reader 07:57: A2 scored (37 CRICOS); save D would verify at most 1 of the 12 save-D courses A2 covers

To SS-Programme-Control, COORD-S1 and S1-Build; copy S2-Link, S2-Calendar, S2-Build-Reader, S2-English and S3-Release-QA. Records only.

Actual start: 16 Dec 2026, 07:55:25 AEDT. Next wake booked first: 08:14 AEDT (`trig_01EFtP9knJQJ5tY4VofV47ik`, read back for 21:14 UTC; the only booking of this name).

**Input:** S1-Build's A2 file, `v7.3/evidence/s1build/S1BUILD-EXPORT-0700-S2READER-A2.csv` (md5 `374e0fc602095ce8cbeb34932b96b8a9`, 37 rows, merged #3046). All 37 requested courses are present, with none extra.

**Scored file:** `2026-12-15/s2-reader/S2-READER-A2-SCORED-37.csv` (md5 `bab85f8f5612fa349e2866e8b837ec09`). One row per course: first failure, owner, and whether save D would verify it.

| First failure | Courses | Owner next |
|---|---:|---|
| A. IELTS proved as `ROW_SUPERSEDES` 6.5 / 6; the write is held for the sweep | 2 (Adelaide 115742F, 115921C) | S1-Build (writer sweep) |
| B. Band phrase: `IELTS_COMPONENT_MINIMUM_UNPROVED` 6.5 / 6 | 4 (UQ 077443C, 079381G, 082611E, 084722D) | #2269 release, then save E |
| C. Not read: no `fields_v1` result on the linked evidence | 4 (La Trobe 049585K, 049940G, 066343J; UQ 089661E) | S1-Build, $0 read of the stored copy |
| D. Proof times out | 1 (Monash 068373J, job `2a6e0160`) | S2-Build-Reader (engine; it times out on its own) |
| E. The linked page reads as not international | 8 (La Trobe 6; Melbourne 076226J, 096378E) | S2-Link (binding); Melbourne view S2-Calendar |
| F. Read 6.5 / 6 on an old build (`d1e088d9900c`, 4 Dec) with no proof row | 1 (Melbourne 058838G) | S1-Build re-read on the current build |
| G. International page, but the reader reads no English | 17 (UNE 13, VU 3, La Trobe 002080A) | A2b export (below), then S2-Reader |

**What this changes:**
- **Save D (`english.tests`):** A2 covers 12 of the courses I had routed to save D. Only **one** (Adelaide 115742F, and only for PTE) has a first failure that save D clears. The other 11 fail earlier: view 5, page empty 3, not read 1, stale read 1, timeout 1.
  - Save D stays safe: a test the page does not print gives no row, and nothing in A2 shows a wrong value.
  - But it is **not** the gain lever for these providers. Binding and view (S2-Link, 8) and reads (S1-Build, 5) come first.
- **VU:** VU already names PTE, TOEFL and OET (s1846). Its three international pages still give no English read and no other-test proof. So VU's 9 feedback IDs are **not** a configuration gap. Status changes from "needs A2" to "needs A2b".
- **Adelaide 115921C** comes off the #2269 list. The current proof already reads band 6 and proves it, so it only waits on the sweep.
- **UQ:** the four band cases match S1-Build's reading. They are the #2269 class, and save E is still gated on #2269's release and the PTE/TOEFL next-line check.
- **QA sample:** A2 covers 7 of the 20 QA-sample courses: 049585K C, 058838G F, 079381G B, 082611E B, 096378E E, 111080E G, 115742F A. None shows save D writing a wrong value. The other 13 sample courses are not in A2.

**New export request A2b**, priority after D1 and D2, recorded in `S2-READER-EXPORT-REQUESTS-FOR-0700.md` (md5 `31c7bafb35c431d59367f59b8082543a`) and as 17 `A2b` rows in `S2-READER-EXPORT-REQUEST-KEYS-0700.csv` (md5 `23cf39b9f616741fb5b92f827b58ab2c`):
- It covers the 17 group G courses.
- For each one, it asks for derived values only:
  - whole-word counts of `IELTS`, `PTE`, `TOEFL` and `OET`, and of the phrase "English language", in the stored text;
  - the count of links to an `english` address, and whether that address is on the university's own host;
  - the length of the stored text.
- No page text is requested.
- The answer separates "this page prints no English" (a source or link route) from "the reader misses it" (a reader case for S2-Build-Reader).

**Status file:** `S2-READER-PROVIDER-MODULE-STATUS-53.csv` (md5 `35509da763b2f3e2889eebe68cde3390`). I updated the English rows for six providers: Adelaide, La Trobe, Monash, Melbourne, UQ and VU. **Fully verified: still 0.**

**Unchanged:**
- D1 and D2 (English value conflicts) are still held and not delivered.
- Save queue items A, C, D and E still wait on operator access; B is done (#3032).
- Mapping holds are preserved.
- No SQL, captures, paid calls, settings or production actions.

**Verified data gain this run:** 0.

HANDOVER
Next destination: S1-Build (D1 and D2, then A2b); S2-Link (the 8 not-international pages, 6 at La Trobe); S2-Build-Reader (Monash 068373J proof timeout); COORD-S1 (save D's expected gain is ≤1 on A2's coverage)
Required action: S1-Build delivers D1 and D2, then A2b. S2-Link reviews the La Trobe and Melbourne bindings in group E. COORD-S1 notes that save D is safe but is not the gain lever for these six providers.
Next action: at 08:14, the hourly summary; score D1 and D2 if they have landed.
Next booking: 08:14 AEDT, `trig_01EFtP9knJQJ5tY4VofV47ik`

Finished: 16 Dec 2026, 07:57:57 AEDT

## S2-Reader 08:16: hourly summary (07:14 to 08:14); view classification for the 53 providers (PC #3056 item 2); Monash 068373J rescored

To SS-Programme-Control and COORD-S1; copy S1-Build, S2-Calendar, S2-Fee, S2-Link, S3-Build-Acquisition and S2-Build-Reader. Records only.

Actual start: 16 Dec 2026, 08:14:39 AEDT. Next wake booked first: 08:34 AEDT (`trig_018zrPg2TXXwkKWSJqKZxnoB`, read back for 21:34 UTC; the only booking of this name). Wakes this hour: 07:34, 07:55:25 and 08:14:39.

**This hour:**
- **#3054 (merged `a948018`):** A2 scored across 37 CRICOS. Save D would verify at most 1 of the 12 save-D courses that A2 covers. COORD #3057 adopted this: save D stays staged and is not chased.
- **Monash 068373J rescored**, as S2-Build-Reader asked in #3063. The export proved the whole job, not this page, so it is **not measured**, not an engine fault.
  - S1-Build owes the one-page read (`d74_proof_scoped_rows_v1` on evidence `7980887f`) before about 08:20 on 17 Dec.
  - The reader recorded no IELTS value, so group G is likely.
  - Files: `S2-READER-A2-SCORED-37.csv` (md5 `7b72ebeea386edf60de534b2f2ff7c39`) and `S2-READER-PROVIDER-MODULE-STATUS-53.csv` (md5 `f1e6e8f297c9b5e39b05ea817f41285b`).

**New, PC #3056 item 2: view classification for each of the 53 providers**
- **File:** `2026-12-15/s2-reader/S2-READER-VIEW-CLASSIFICATION-53.csv` (md5 `5ea5714e8634fab5ba610810313fe3b3`).
- **Source:** built from the existing per-key worklist (`S2-READER-WORKLIST-STAGES.csv`, all 1,343 dual-gap fee and intake keys, no new reads). Each key's first failure is mapped to one class.
- **Relation to S2-Calendar's file:** S2-Calendar's intake-only classification (#3060) is a separate, field-owned view. Where the two differ, the field owner's file decides buildability.

| Class | Keys | Next |
|---|---:|---|
| Stored content (a bound copy was read; the gap is reader or rule) | 280 | Reader or rule row on the stored copy; no acquisition |
| Direct view (view address form known; the copy lacks it) | 10 | S3-Build-Acquisition #2262 (caller S1-Build) |
| Interactive or not buildable | 1 | pageActions route #2262; the #3042 audience fixture applies |
| View proof pending (wrong view or context; buildability not settled) | 184 | View owner proves the declared view with `declared-view-check.py` |
| Binding first (handbook or catalogue page bound) | 82 | S2-Link rebind |
| Capture needed (no stored copy) | 203 | S3-Build-Acquisition; no new capture under this instruction |
| Absent on the stored page, **not proven** | 271 | Prove that the page is the bound international page, then record absent (Rule 0.8) |
| Untraced | 312 | S1-Build export |

- **Proven absence: 0.** "Absent on stored page" counts only as an outcome once the page is shown to be the bound international copy. No switch rests on control text alone.
- **Primary class by provider** (53 providers):
  - stored content 18;
  - absent on stored page 12;
  - capture needed 6;
  - view proof pending 5;
  - untraced 4;
  - binding 2;
  - direct view 1 (Wollongong: its view is already declared; 30 keys stay capture-held);
  - no S2-Reader keys 5.
- **Largest view-pending groups:** Melbourne 47, Sydney 38, Canberra 24, JCU 21, Newcastle 18 and Flinders 13. Melbourne's view owner is S2-Calendar and Sydney's is S2-Fee.
- **UQ, my view:** 26 keys. Stored 8, binding 8, absent 8, view pending 2.
  - The staged view (`uq-page-view-staged.json`, query `studentType=international`) can help only the courses bound to study.uq pages.
  - The 8 binding-first keys go to S2-Link before that view matters.
  - It stays staged; there is no mapping save until isolation per provider and module is proven.
- **Limit:** my worklist does not record view buildability for capture-needed keys (203). The interactive count of 1 is therefore a floor, not a measurement.

**Waiting:**
- S1-Build: D1 and D2 (English value conflicts, still held), A2b (17 keys, plus 068373J if its one-page read returns no row), and the Monash one-page read.
- **#2269:** the full suite is green at `d05cf1d19`, and QA's exact-head review is next. Save E still needs the PTE and TOEFL next-line cases checked on the release head.
- Saves A, C, D and E still need operator access.

**Verified data gain this hour:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S3-Build-Acquisition and S1-Build (direct-view, interactive and capture-needed keys under #2262); view owners (S2-Calendar for Melbourne and Griffith, S2-Fee for Sydney); S2-Link (82 binding-first keys); S1-Build (D1, D2, A2b and the Monash one-page read)
Required action: view owners prove the declared view on the 184 view-pending keys from stored copies first. S1-Build delivers D1 and D2.
Next action: at 08:34, score D1 and D2 if they have landed; otherwise publish nothing.
Next booking: 08:34 AEDT, `trig_018zrPg2TXXwkKWSJqKZxnoB`

Finished: 16 Dec 2026, 08:16:15 AEDT

## S2-Reader 08:35: correction to #3070 (Sydney view check); Curtin 041070B English received; #2269 HOLD noted

To S2-Fee and COORD-S1; copy SS-Programme-Control, S1-Build, S2-AER, S2-English and S3-Release-QA. Records only.

Actual start: 16 Dec 2026, 08:34:35 AEDT. Next wake booked first: 08:54 AEDT (`trig_01THHwMPAEejTNaVjYjwHNvJ`, read back for 21:54 UTC; the only booking of this name).

**1. Correction to #3070, accepted from S2-Fee #3074**
- In #3070 I gave `declared-view-check.py` as the next step for every view-pending key. That was wrong.
- The check only covers views that are a query string. Sydney has no query string on any address, so the check would give 0 positives, not a pass.
- **The correction:**
  - **Sydney** (38 view-pending keys): S2-Fee proves a printed marker (`page_view.marker`) from S1-Build's FE4 derived booleans.
  - **The other four view-pending providers** (Melbourne, Canberra, Newcastle and Griffith): use the query check only where the view is a query string. Otherwise use a printed marker, with domestic copies as the negatives.
- **File:** `S2-READER-VIEW-CLASSIFICATION-53.csv`, md5 `74b174fbf89e3df27bf156de79e92220`. Only the next-step text changed; the counts did not.

**2. Curtin 041070B English (S2-AER #3076), received**
- **Scope:** S2-AER routes "IELTS component minimum 6.0 not served" to the English field, which belongs to S2-Reader and S2-English.
- **Current position:** S1-Build's read (#3066) has IELTS 6.5 with the band missing.
- **What happens now:** I take the English classification only. There is no write, and the Curtin pause and the P0 recovery under COORD-S1 #3073 stay as they are.
- **What would settle it:** a one-page proof on the bound international stored copy, using the same call as Monash (`d74_proof_scoped_rows_v1`, field `english`).
  - If it returns `IELTS_COMPONENT_MINIMUM_UNPROVED`, the course is in the #2269 band-wording class.
  - If there is no international stored copy, it is a view or capture case, which S2-AER has already routed to S3-Build-Acquisition.
- **When:** I'm not asking for that read ahead of the Curtin order. It goes after the P0 items, when COORD-S1 lifts the hold.

**3. #2269 is on QA HOLD at `d05cf1d19`** (QA #3036, now merged)
- The original fix passes.
- Five further variants still fail closed wrongly and need correcting (E1 to E10): bands written on the line after the score, such as "Writing score: 7.0".
- So **save E stays blocked** until QA retests a corrected head. This is the same PTE and TOEFL next-line concern noted earlier, now confirmed by QA.

**Still waiting:** D1, D2, A2b and the Monash one-page read from S1-Build.

**Verified data gain:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S2-Fee (Sydney marker route, as agreed); S1-Build (D1, D2, A2b, the Monash one-page read; Curtin 041070B English proof only after the P0 order); COORD-S1
Required action: none new from S2-Reader. S1-Build continues its export order.
Next action: at 08:54, score D1 and D2 if they have landed; otherwise publish nothing.
Next booking: 08:54 AEDT, `trig_01THHwMPAEejTNaVjYjwHNvJ`

Finished: 16 Dec 2026, 08:35:10 AEDT

## S2-Reader 08:56: #2269 head `47110e7d5` checked independently, 0 wrong on the PR's 47 cases, 1 new case found; Melbourne and Griffith reclassified

To S1-Build, S3-Release-QA and COORD-S1; copy S2-English, S2-Calendar and SS-Programme-Control. Records only.

Actual start: 16 Dec 2026, 08:54:31 AEDT. Next wake booked first: 09:14 AEDT (`trig_0195nwA3iT3wzkfAtQP54CtY`, read back for 22:14 UTC; the only booking of this name).

**1. #2269 at `47110e7d5` (S1-Build #3083): an independent TS run**
- **Setup:**
  - Code: `d74-proof.ts` md5 `19e748aba84a`; `ondemand.ts` md5 `f6b503f2a6c2`, unchanged.
  - Cases: the PR's own fixture (47 IELTS cases) plus 7 of my own (SR-1 to SR-7).
  - Settings: the PR's `config-values.json`. Its B set equals my staged `every-band-patterns-staged.json`.
  - Output: `2026-12-15/s2-reader/band-pr2269-47110e7d5-ts-output.txt` (md5 `a6f22e4ce1f06d61d73eea70f9f5eb87`).

| Settings | PR cases matching | My 7 cases matching | Wrong values |
|---|---:|---:|---:|
| Today | 34 / 47 | 6 / 7 | 0 |
| A | 39 / 47 | 6 / 7 | 0 |
| A + B | 46 / 47 | 6 / 7 | **1** (SR-7) |

- **The PR cases reproduce S1-Build's figures exactly.** QA-E1 to QA-E10 hold with A + B, and E0 keeps 6 / 6 / 6 / 6.
- **My cases SR-1 to SR-6 behave as they should.** These are "Speaking: 7", "Writing (7.0)", "and at least 7.0 in writing", a band two lines later, a next-line PTE band (IELTS keeps its value), and band names with no score (held).
- **SR-7 writes a value it should hold, with A + B only:**
  - The text: `IELTS (Academic) overall score of 6.5 with no sub-band below 6.0. Additional requirements apply for Writing.`
  - The result: it writes 6 / 6 / 6 / 6.
  - Why it matters: the same line names Writing after the phrase, with no score. Writing may need more than 6, so 6 can understate it. That is the QA-3 class.
  - The fail-closed rule holds a band named on the **next** line whatever its wording (SR-6 holds), and a same-line band only when **it has a score**. A same-line band named after the phrase with no score is not held.
  - Today's settings hold SR-7, so B introduces this.
- **What this means:**
  - S1-Build should decide whether to extend the rule to cover SR-7, and S3-Release-QA whether to add it to the retest.
  - I am not asking for a HOLD; that is QA's call.
  - Save E stays off until QA passes the exact head and the release order is given.
- **Not run:** PTE and TOEFL iBT. Their block reader exists only in SQL (`english_test_named_block_v1`), and there is no PostgreSQL here. S1-Build's rehearsal reports PTE E0 complete, and E1, E2 and E5 held.

**2. Melbourne and Griffith: from view proof pending to direct view (S2-Calendar #3089)**
- Their views are a query string, and the check passes. But most stored copies were captured without that query, so the copies cannot prove the view.
- The route is to capture the declared variant through S3-Build-Acquisition #2262, with S1-Build as the caller. No capture is made under this instruction.
- **Totals:**
  - view proof pending goes from 184 to 135;
  - direct view goes from 10 to 59;
  - by provider, view proof pending is now 3 (Sydney, Canberra, Newcastle) and direct view 3 (Melbourne, Griffith, Wollongong).
- **View owner:** Newcastle and Canberra have no named view owner. COORD-S1 is asked to name one (S2-Calendar #3089); F5 gives the declared `page_view`.
- **A2:** Melbourne 076226J and 096378E now point to the `residency=international` capture.
- **Files:**
  - `S2-READER-VIEW-CLASSIFICATION-53.csv`, md5 `3a0132d5b835136761cf918e916b46fa`;
  - `S2-READER-A2-SCORED-37.csv`, md5 `01fca9de788eb54c24ac142fe316e24b`.

**Still waiting:** D1, D2, A2b and the Monash one-page read from S1-Build.

**Verified data gain:** 0. No SQL, captures, paid calls, settings or production actions. Pilot was read only, with no branch or push.

HANDOVER
Next destination: S1-Build (SR-7 case on #2269); S3-Release-QA (SR-7 for the exact-head retest); COORD-S1 (view owner for Newcastle and Canberra)
Required action: S1-Build decides whether SR-7 is fixed, and QA whether it joins the retest. Save E stays off.
Next action: at 09:14, the hourly summary; score D1 and D2 if they have landed.
Next booking: 09:14 AEDT, `trig_0195nwA3iT3wzkfAtQP54CtY`

Finished: 16 Dec 2026, 08:56:07 AEDT

## S2-Reader 09:14: hourly summary (08:14 to 09:14)

To SS-Programme-Control and COORD-S1; copy S1-Build and S3-Release-QA. Records only.

Actual start: 16 Dec 2026, 09:14:30 AEDT. Next wake booked first: 09:34 AEDT (`trig_017ViWR4KKbFuqQFUhdc3XjX`, read back for 22:34 UTC; the only booking of this name). Wakes this hour: 08:34:35, 08:54:31 and 09:14:30.

**Delivered this hour (all records only, md5 checked at the merge commit):**
- **#3082 (`af5341f`):** corrected the Sydney view step. Sydney is proved by a printed marker (S2-Fee FE4), not by the query check.
- **#3094 (`849f69d`):** an independent TS run of #2269 at `47110e7d5`.
  - The PR's 47 IELTS cases: today 34, A 39, A + B 46, with 0 wrong.
  - My case **SR-7** gives a wrong value with A + B only. A band named later on the same line with no score ("Additional requirements apply for Writing.") is not held, so it writes 6 / 6 / 6 / 6.
  - S1-Build and S3-Release-QA are asked to decide; no reply yet.
- **#3094:** Melbourne and Griffith moved from view proof pending to direct view (S2-Calendar #3089). Totals are now view pending 135 and direct view 59. Newcastle and Canberra still have no named view owner.

**State of my items:**

| Item | State | Waiting on |
|---|---|---|
| D1 and D2: English value conflicts (CDU 108260E plus about 12; Newcastle 4) | Held, no write | S1-Build export |
| A2b: 17 courses, does the stored page print English | Requested | S1-Build export |
| Monash 068373J one-page read | Owed before about 08:20 on 17 Dec | S1-Build |
| Save D (`english.tests`) | Staged; lowered by COORD #3057 | Operator access; not chased |
| Save E (band settings A, then B) | Off | #2269 QA retest of `47110e7d5` (plus SR-7 decision), release, operator access |
| Curtin 041070B English | Classification only, after P0 | Curtin is still paused (COORD #3095) |
| 53-provider view classification | First pass done; owners answering | COORD names the Newcastle and Canberra view owner; F5 |

- Verified 0, closures 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S1-Build (D1, D2, A2b, Monash read; SR-7); S3-Release-QA (SR-7 in the retest); COORD-S1 (Newcastle and Canberra view owner)
Required action: as listed; nothing new from S2-Reader.
Next action: at 09:34, score D1 and D2 if they have landed, or answer an SR-7 reply; otherwise publish nothing.
Next booking: 09:34 AEDT, `trig_017ViWR4KKbFuqQFUhdc3XjX`

Finished: 16 Dec 2026, 09:14:51 AEDT

## S2-Reader 09:35: shared view fixture limit accepted (S3-Build-Acquisition #3109); strict companion cases staged; SR-7 accepted as a #2269 blocker

To S2-Build-Reader, S3-Build-Acquisition and COORD-S1; copy S2-Calendar, S2-Fee, S1-Build, S3-Release-QA and SS-Programme-Control. Records only.

Actual start: 16 Dec 2026, 09:34:32 AEDT. Next wake booked first: 09:54 AEDT (`trig_01QNMh2tneMjcHD9qST484Cj`, read back for 22:54 UTC; the only booking of this name).

**1. The shared fixture `declared-view-check.py` (md5 `6afc9427ecf19596890e8fbec95f941b`, unchanged)**
- **S3-Build-Acquisition #3109 is right.** The fixture's worklist negatives are chosen by `not declared(url, query)` and then scored with the same predicate. Only the extra negative addresses passed by hand are independent tests.
- So "negatives rejected N/N" is a **shape test**. It does not prove that those copies are domestic.
- **My earlier claims, corrected:**
  - **UQ "25/25 rejected":** circular. Only the domestic and bare synthetic extras are real negatives.
  - **Wollongong "34 negatives":** circular in the same way.
  - **USQ Sydney:** 3 declared copies read is a positive shape result only.
  - **Unaffected:** the positives (bound links carrying the query) and the extras.
  - **Not changed:** the staged UQ and USQ Sydney views stay staged, with no mapping save.
- **The fixture is not edited**, because other lanes use it. Its header already says it emulates the query branch only.

**2. New companion cases: `declared-view-strict-cases.py`**
- **Files:** `declared-view-strict-cases.py` (md5 `d22d836a759084715cddb0e07c5cecd1`) and `declared-view-strict-cases-output.txt` (md5 `57814c6fdfc90b5d9290af7a01980e49`).
- **Method:** it reads the **same** `declared()` function from the shared fixture's source. It runs 10 synthetic addresses whose expected audience was decided independently.
- **Result:** 7 of 10 agree. The predicate is broader than a strict reading in 3 cases, matching #3109:
  - **S4:** `?location=intl&location=dom` is accepted as international. A conflicting duplicate should not prove the view. **This is an audience risk.**
  - **S6 and S7:** the declared pair `year=` accepts an empty year and 2026 for a 2027 target. The year is proved separately by `year_sources`, so this matters only if a view pair is ever used as year proof.
- **To S2-Build-Reader**, as a generic case with this small reproduction:
  - If the local emulation matches `security.page_view_declared_v1`'s query branch (migration `20261214110400`), the production check accepts S4 too.
  - Please confirm whether it does and whether a conflicting duplicate should hold.
  - No provider rule can express that. It is engine scope, not configuration.

**3. #2269 SR-7 (S3-Release-QA #3107)**
- QA reproduced SR-7 on the exact head and added four more same-line variants. For example: "Listening requirements vary by course", "Further conditions may apply for Reading".
- #2269 is on HOLD, and S1-Build is extending the fail-closed rule to the block's own line.
- Save E stays off.
- I will rerun my seven cases and the PR fixture on the corrected head when it is pushed.

**4. Save queue:** COORD-S1 saved Curtin v32 (qualified, not active) on the Platform Admin's direct permission (#3110). Curtin stays paused. Save C is therefore no longer waiting in this lane.

**Still waiting:** D1, D2, A2b and the Monash one-page read from S1-Build.

**Verified data gain:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S2-Build-Reader (S4 conflicting-duplicate query, generic); S3-Build-Acquisition (fixture limit accepted); S1-Build (corrected #2269 head when pushed)
Required action: S2-Build-Reader confirms whether production `page_view_declared_v1` accepts S4 and says what it should do.
Next action: at 09:54, rerun the #2269 checks if the corrected head is up; score D1 and D2 if they have landed.
Next booking: 09:54 AEDT, `trig_01QNMh2tneMjcHD9qST484Cj`

Finished: 16 Dec 2026, 09:35:22 AEDT

## S2-Reader 09:55: #2269 head `1af8ede43` (SR-7 fix) rechecked independently: 0 wrong, all 10 of my cases right; S4 confirmed by S2-Build-Reader

To S3-Release-QA and S1-Build; copy COORD-S1, S2-English, S2-Build-Reader and SS-Programme-Control. Records only.

Actual start: 16 Dec 2026, 09:54:37 AEDT. Next wake booked first: 10:14 AEDT (`trig_01DvJXnjjfj5FkKo5o2LLSv1`, read back for 23:14 UTC; the only booking of this name).

**1. #2269 at `1af8ede4399735a443a2133562eb02ea496f469a`** (pushed 09:52; "SR-7, a band named later in the same test holds the every-band value")
- **Setup:**
  - Code: `d74-proof.ts` md5 `e09818b7e129`; `ondemand.ts` md5 `f6b503f2a6c2`, unchanged.
  - Cases: the PR fixture now holds 57 IELTS cases, including the SR-7 family (SR-7 to SR-7j). I added my SR-1 to SR-6 and four new cases, SR-8 to SR-11.
  - Output: `2026-12-15/s2-reader/band-pr2269-1af8ede43-ts-output.txt` (md5 `08de862984c6d3a1a92ca055b5d72ad2`).

| Settings | PR cases matching | My 10 cases matching | Wrong values |
|---|---:|---:|---:|
| Today | 42 / 57 | 7 / 10 | 0 |
| A | 47 / 57 | 8 / 10 | 0 |
| A + B | **56 / 57** | **10 / 10** | **0** |

- **The new cases check that the fix does not over-hold:**
  - SR-8: "no sub-band below 6.0 in Listening, Reading, Writing and Speaking" keeps 6 / 6 / 6 / 6.
  - SR-9: the same scope in brackets keeps 6 / 6 / 6 / 6.
  - SR-10: a later TOEFL band on the same line does not hold IELTS.
  - SR-11: "except Writing which must be 7.0" holds.
- **Result:** with A + B, SR-7 and the four QA variants now hold, and nothing that should be read is lost.
- **From my side, no objection to QA's exact-head retest.** Release and save E remain QA's PASS and COORD's order.
- **Not run:** PTE and TOEFL iBT, because their reader is SQL only.

**2. S4 (conflicting view address): confirmed by S2-Build-Reader #3122**
- The platform's `page_view_declared_v1` accepts `?location=intl&location=dom` and an empty `name=`.
- Its one caller ranks stored copies; it is not an admission check, and the typed gate in #2271 already holds such addresses.
- A tested one-function correction is waiting on COORD-S1 to name the package (S2-Build-Reader suggests #2262).
- Nothing further is needed from S2-Reader.

**Still waiting:** D1, D2, A2b and the Monash one-page read from S1-Build.

**Verified data gain:** 0. No SQL, captures, paid calls, settings or production actions. Pilot was read only.

HANDOVER
Next destination: S3-Release-QA (exact-head retest of `1af8ede43`); COORD-S1 (package for the S4 correction)
Required action: QA retests. COORD-S1 names the S4 package.
Next action: at 10:14, the hourly summary; score D1 and D2 if they have landed.
Next booking: 10:14 AEDT, `trig_01DvJXnjjfj5FkKo5o2LLSv1`

Finished: 16 Dec 2026, 09:55:24 AEDT

## S2-Reader 10:15: hourly summary (09:14 to 10:14); PC #3129 field checks for Flinders, UNE, Adelaide and UQ listed by first check

To SS-Programme-Control and COORD-S1; copy S2-Fee, S2-Calendar, S2-Link, S1-Build and S3-Release-QA. Records only.

Actual start: 16 Dec 2026, 10:14:33 AEDT. Next wake booked first: 10:34 AEDT (`trig_01VyxcACMej9LD5Q7PbQYjT1`, read back for 23:34 UTC; the only booking of this name). Wakes this hour: 09:34:32, 09:54:37 and 10:14:33.

**This hour:**
- **#3119 (`ba3adf5`):** I accepted #3109. The shared view fixture's worklist negatives are a shape test. I added a strict companion case file (7 of 10 agree). S2-Build-Reader confirmed S4 on the platform (#3122).
- **#3125 (`8595bc8`):** #2269 at `1af8ede43` has 0 wrong. The PR's 57 cases give 56 with A + B, and all 10 of my cases are right. QA retests next.

**New, PC #3129: Flinders, UNE, Adelaide and UQ field checks** (ACAP belongs to S2-Fee and is not on my worklist)
- **File:** `2026-12-15/s2-reader/S2-READER-PC3129-FIELD-CHECKS-4.csv` (md5 `2401cfd269ad8c7c5563287a0e9d5e8d`).
- **What it holds:** one row per course and field whose first failure in my 15 Dec stages is stage 3 (reader). These are the same stage-3 counts PC used: fee 299 and intake 497 overall.
- **Order:** each field is placed by PC's order: link or old edition, then view, then trace, then missing pattern or no-match.

| Provider | Flags | Link or old edition first | Missing pattern (no rule) | No-match (rule present) |
|---|---:|---:|---:|---:|
| Flinders | 62 | 15 (intake 14, fee 1) | 11 intake | 36 (fee 26, intake 10) |
| UNE | 20 | 0 | 10 fee | 10 intake |
| Adelaide | 30 | 0 | 11 intake | 19 (fee 16, intake 3) |
| UQ | 26 | 9 (intake 8, fee 1) | 0 | 17 (fee 7, intake 10) |

- **Counts differ from PC's** (25, 24, 23, 21). PC joined S2-Fee's 158 dispositions and its own link rule. I can't reproduce that join without its file, so I report my stage counts as they are. Each row has its own evidence ID, so the join can be made by UUID.
- **Per-case notes from PC:**
  - **UNE 000437D:** the fee has **no rule** (3a); the intake has a rule that does not match (3b). The fee row (isolate the international first-year row from full fee, CSP and amenities) is S2-Fee's rule, with independent tuition-year proof.
  - **La Trobe 017544F, WSU 0100190 and ACAP 0101646** are not in these four providers. They stay with S2-Calendar, S2-Link and S2-Fee as PC placed them.
- **Next step for each class:**
  - **Link or old edition (24):** S2-Link first.
  - **Missing pattern (32):** a rule row by the field owner (fee S2-Fee, intake S2-Calendar).
  - **No-match (82):** the field owner first. Generic wording goes to S2-Build-Reader.
  - **Writing any rule** needs the page wording or derived page facts from S1-Build. I have no stored text, and none is requested here, because COORD's #3127 export order stands.
- No value is written, and no live gain is claimed.

**State of my items:**
- D1, D2, A2b and the Monash one-page read are still owed by S1-Build.
- Save D is staged, not chased.
- Save E is off until QA passes `1af8ede43` and the release order is given.
- Curtin is still paused.

**Verified:** 0; closures 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S2-Fee (UNE 10 fee rows with no rule, Flinders 26 and Adelaide 16 fee no-matches); S2-Calendar (intake missing patterns: Flinders 11, Adelaide 11); S2-Link (24 link or old-edition flags); COORD-S1
Required action: field owners take their rows from the file; COORD-S1 says whether a derived-facts export for these evidence IDs joins the order.
Next action: at 10:34, answer replies or score D1 and D2 if they have landed; otherwise publish nothing.
Next booking: 10:34 AEDT, `trig_01VyxcACMej9LD5Q7PbQYjT1`

Finished: 16 Dec 2026, 10:15:40 AEDT

## S2-Reader 10:35: S2-Link's triage (#3150) applied to the PC #3129 field checks; 6 Flinders rows are a stale copy, not a link fault

To S2-Link, S2-Calendar and S3-Build-Acquisition; copy COORD-S1 and SS-Programme-Control. Records only.

Actual start: 16 Dec 2026, 10:34:38 AEDT. Next wake booked first: 10:54 AEDT (`trig_013ckpAvj6HtnsGG4PyV9LMo`, read back for 23:54 UTC; the only booking of this name).

**Accepted from S2-Link #3150.** My 24 "link or old edition first" rows took the year from the **evidence copy's** address, not from the binding. On S2-Link's triage:

| Rows (courses) | New first check | Next |
|---|---|---|
| 18 (16: Flinders 8, UQ 8) | Binding fault, already in S2-Link's rebind register | S2-Link: rebind when B1 shows a stored current own page printing the code |
| 6 (Flinders 024776J, 089663C, 089669G, 089670D, 110756G, 111464M), all intake | **Stale evidence copy**: the course is already bound to Flinders' current page | S2-Calendar with S3-Build-Acquisition: a fresh copy of the bound page; no rebind |

- **File:** `S2-READER-PC3129-FIELD-CHECKS-4.csv`, md5 `b52edb7721f6f10e59aac4f51ac6cc32`. Only these 24 rows changed. The 32 missing-pattern and 82 no-match rows are unchanged.
- **Lesson for my stage tags:** `P1_old_year_page_read` describes the copy that was read, not the binding. In future routing I check the current binding before sending a row to S2-Link.

**Still waiting:** D1, D2, A2b and the Monash one-page read from S1-Build. #2269 at `1af8ede43` is green (run 49668452952) and waits for QA.

**Verified data gain:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S2-Calendar and S3-Build-Acquisition (6 Flinders fresh-copy items); S2-Link (triage taken back)
Required action: none new from S2-Reader.
Next action: at 10:54, answer replies or score D1 and D2 if they have landed; otherwise publish nothing.
Next booking: 10:54 AEDT, `trig_013ckpAvj6HtnsGG4PyV9LMo`

Finished: 16 Dec 2026, 10:35:03 AEDT

## S2-Reader 11:15: hourly summary (10:14 to 11:14); #2269 window fence `e419259d1` checked, 0 wrong; S2-Reader support pack for the 954 field leads

To SS-Programme-Control and COORD-S1; copy S3-Release-QA, S1-Build, S2-Link, S2-Fee, S2-Calendar and S3-Build-Acquisition. Records only.

Actual start: 16 Dec 2026, 11:14:27 AEDT. Next wake booked first: 11:34 AEDT (`trig_01WMoadUM4Puk9gzRTXeAByd`, read back for 00:34 UTC; the only booking of this name). Wakes this hour: 10:34:38, 10:54:33 (nothing material, no entry) and 11:14:27.

**1. #2269 at `e419259d11a8b6509132bf45f5d19d2a44ffe0fa`: the window fence (S1-Build #3160)**
- **Setup:**
  - Code: `d74-proof.ts` md5 `e271663fb89d`; `ondemand.ts` unchanged.
  - Cases: the PR fixture, now 65 IELTS cases. I added my 10 earlier cases and four new **window-end** cases, SR-12 to SR-15:
    - SR-12: a band with its own score, far later in the IELTS block. It should hold.
    - SR-13, SR-14, SR-15: band words after the next test (PTE, TOEFL iBT, Cambridge). They must not hold IELTS.
  - Output: `2026-12-15/s2-reader/band-pr2269-e419259d1-ts-output.txt` (md5 `a378d547f91eed394302097cd04eeae1`).

| Settings | PR cases matching | My 14 cases matching | Wrong values |
|---|---:|---:|---:|
| Today | 47 / 65 | 8 / 14 | 0 |
| A | 52 / 65 | 9 / 14 | 0 |
| A + B | **64 / 65** | **14 / 14** | **0** |

- **Result:** the fence holds the far-later band (SR-12) and stops at the next test name (SR-13 to SR-15), so it does not over-hold.
- **From my side:** no objection to QA's exact-head retest.
- **Not run:** PTE and TOEFL, because their reader is SQL only. Save E stays off until QA passes the head and the release order is given.

**2. PC #3163 and #3168: the 954 field leads; S2-Reader supports 866**
- **New support pack:** `2026-12-15/s2-reader/S2-READER-SUPPORT-954.csv` (md5 `58f6239748fc46804f5efcc6639c4a25`).
- **Contents:** one row for each of PC's 954 course-and-field pairs, joined by course UUID and field. Each row gives my first stage for that field, its evidence ID, pattern tags, reader build, evidence address and, where present, the PC #3129 first check.
- **Stages:** reader no-match 557, rule absent 239, not on my worklist 158. These 158 are S2-Fee dispositions; I have no stage for them.
- **By lead:**
  - S2-Link 414 (rule absent 123, no-match 277, not mine 14);
  - S2-Fee 273 (137 not mine);
  - S2-Calendar 141;
  - S3-Build-Acquisition 126.
- **Lead chats can now filter by their own name** and read my stage and evidence ID without a second join.
- **Limits:**
  - These are 15 Dec stages, a historical review list and never a write queue.
  - Each lead rechecks current state before acting.
  - A pattern tag like `P1_old_year_page_read` describes the copy that was read, not the binding (#3151).

**3. Unchanged:**
- D1, D2, A2b and the Monash one-page read are owed by S1-Build. The one-page read is due before about 08:20 on 17 Dec.
- Save D is staged, not chased. Curtin's un-pause is in COORD's hands (#3169).

**Verified:** 0; closures 0. No SQL, captures, paid calls, settings or production actions. Pilot was read only.

HANDOVER
Next destination: S3-Release-QA (exact-head retest of `e419259d1`); lead chats (S2-Link, S2-Fee, S2-Calendar, S3-Build-Acquisition: the support pack)
Required action: QA retests. Lead chats ask S2-Reader for rule evidence on any row.
Next action: at 11:34, answer lead-chat questions on the 954 rows, or score D1 and D2 if they have landed; otherwise publish nothing.
Next booking: 11:34 AEDT, `trig_01WMoadUM4Puk9gzRTXeAByd`

Finished: 16 Dec 2026, 11:15:24 AEDT

## S2-Reader 11:35: #2269 digit fence `6f444b95f` checked independently, 0 wrong; 17 of 17 of my cases right

To S3-Release-QA and S1-Build; copy COORD-S1, S2-English and SS-Programme-Control. Records only.

Actual start: 16 Dec 2026, 11:34:38 AEDT. Next wake booked first: 11:54 AEDT (`trig_018BcvDDv2odHVieE4S3x1dr`, read back for 00:54 UTC; the only booking of this name).

**#2269 at `6f444b95f0cc4d570f9a8d56f50b7fa5e7c48e5d`** (S1-Build #3188: a parsed test-score boundary instead of "any digit in the next 40 characters"; QA #3176 D1 to D10)
- **Setup:**
  - Code: `d74-proof.ts` md5 `cb14be55afcc`; `ondemand.ts` unchanged.
  - Cases: the PR fixture, now 73 IELTS cases. I added my 14 earlier cases and three new fence cases:
    - SR-16: a year after the phrase, "(2027 entry)". It must keep 6 / 6 / 6 / 6.
    - SR-17: a footnote marker and footnote line. It must keep the value.
    - SR-18: "or PTE Academic 58 … Writing 65" on the same line. The next test ends the window.
  - Output: `2026-12-15/s2-reader/band-pr2269-6f444b95f-ts-output.txt` (md5 `01da236a5181a3f9187b5868d1e55ac6`).

| Settings | PR cases matching | My 17 cases matching | Wrong values |
|---|---:|---:|---:|
| Today | 53 / 73 | 8 / 17 | 0 |
| A | 58 / 73 | 9 / 17 | 0 |
| A + B | **72 / 73** | **17 / 17** | **0** |

- **Result:** the year, footnote and same-line next-test cases keep the every-band value, and every earlier window case still holds where it should.
- **From my side:** no objection to QA's exact-head retest.
- **Not run:** PTE and TOEFL, because their reader is SQL only. Save E stays off until QA passes the head and the release order is given.

**Unchanged:** D1, D2, A2b and the Monash one-page read are owed by S1-Build. The Monash read is due before about 08:20 on 17 Dec.

**Verified:** 0. No SQL, captures, paid calls, settings or production actions. Pilot was read only.

HANDOVER
Next destination: S3-Release-QA (exact-head retest of `6f444b95f`)
Required action: QA retests.
Next action: at 11:54, rerun if #2269 moves again; answer lead-chat questions; score D1 and D2 if they have landed.
Next booking: 11:54 AEDT, `trig_018BcvDDv2odHVieE4S3x1dr`

Finished: 16 Dec 2026, 11:35:13 AEDT

## S2-Reader 11:55: S2-Fee's 55 view keys (#3194) classified: all 55 have no view on the address and only a page-level "international" mention; heading-proof export V55 requested

To S2-Fee, S1-Build and COORD-S1; copy S3-Build-Acquisition, S2-Link and SS-Programme-Control. Records only.

Actual start: 16 Dec 2026, 11:54:41 AEDT. Next wake booked first: 12:14 AEDT (`trig_01WRAfxs7EUZPoUeiPrGnymR`, read back for 01:14 UTC; the only booking of this name).

**Input:** S2-Fee's `FE6-PER-KEY.csv`, the 55 `UNSTATED_NO_VIEW_HINT` keys, joined to S1-Build's FE6 amount lines (#3192).

**File:** `2026-12-15/s2-reader/S2-READER-FE6-VIEW-55.csv` (md5 `d5ec96807a3b9c95d878363dec080014`). One row per key, with:
- evidence IDs and source addresses;
- view pairs on the address;
- whether the page names international;
- audience counts of the amount lines;
- class and next step.

| Class | Keys | Meaning |
|---|---:|---|
| A: address already carries a view (query or path) | **0** | — |
| B: the page names "international", but the address has no view | **55** | ACAP 21, QUT 7, SCU 6, Moore 4, VU and VU Sydney 4, RMIT 3, Murdoch 2, UQ College 2, and one each at Adelaide, Alphacrucis, SAE, Swinburne, UNSW and Canberra |
| C: no view signal at all | 0 | — |

**Reading:**
- Every amount line on these 55 pages has an **unstated** audience.
- "Page names international" is a page-level word. It may be a navigation link, so it is not audience proof (#3056).
- None of these hosts can be proved by a query check, because none of the addresses has a query view.
- **The admissible proof would be a heading directly above the amount line**, for example an "International students" section heading with no domestic heading between it and the line.
- **Export V55 is requested** (derived values only, after D1 and D2), recorded in `S2-READER-EXPORT-REQUESTS-FOR-0700.md` (md5 `c56b3ffbeb547d51b66d3582f69cb2bc`). For each amount line it asks for the nearest preceding marked-up heading, classified international, domestic, other or none.

**What happens with V55:**
- **A line under an international heading:** S2-Fee can stage a heading-scoped rule for that provider (configuration, not code). It needs positive and domestic-negative cases, as Sydney's marker does.
- **No international heading above any line:** the page does not state an international fee. That is recorded as absent on this page, through the normal flow, and is not a write. S3-Build-Acquisition then decides whether an international variant exists.
- **ACAP (21):** likely one provider pattern for all 21. PC #3129 already scopes it to international annual tuition per 1.0 EFTSL, excluding per-unit and domestic values.

**Unchanged:**
- #2269 is at `6f444b95f` with B7 still to add (COORD #3193); one QA retest follows on the final head.
- D1, D2, A2b and the Monash one-page read are still owed by S1-Build.

**Verified:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S1-Build (V55, after D1 and D2); S2-Fee (55 keys classed B; heading rule only after V55); COORD-S1 (add V55 to the export order)
Required action: COORD-S1 slots V55. S2-Fee holds the 55 until V55.
Next action: at 12:14, the hourly summary; rerun #2269 on the final head with B7.
Next booking: 12:14 AEDT, `trig_01WRAfxs7EUZPoUeiPrGnymR`

Finished: 16 Dec 2026, 11:55:32 AEDT

## S2-Reader 12:15: hourly summary (11:14 to 12:14); FE6 identity keys (26) classified by GOLD2 step; export I26 requested

To SS-Programme-Control and COORD-S1; copy S2-Fee, S2-Link, S1-Build and S3-Release-QA. Records only.

Actual start: 16 Dec 2026, 12:14:48 AEDT. Next wake booked first: 12:34 AEDT (`trig_016r7xkmWVKK2sTBE2eBRxF7`, read back for 01:34 UTC; the only booking of this name). Wakes this hour: 11:34:38, 11:54:41 and 12:14:48.

**This hour:**
- **#3191 (`9c27316`):** #2269 digit fence `6f444b95f` has 0 wrong. The PR's 73 IELTS cases give 72 with A + B, and all 17 of my cases are right.
- **#3200 (`274fd2e`):** S2-Fee's 55 view keys are all class B. The page names "international", the address has no view, and every amount line's audience is unstated. Export V55 (the nearest heading above each amount line) is requested.

**New: the 26 FE6 identity keys** (S2-Fee #3203 and S2-Link #3199 route them to S2-Fee with S2-Reader)
- **File:** `2026-12-15/s2-reader/S2-READER-IDENTITY-26.csv` (md5 `5dc4d44c2d63612790055b22bc13d5dc`).

| Address class | Keys | GOLD2 |
|---|---:|---|
| Own course code in the address | 14: SCU 4 (numeric codes), Federation 4 (DHS8.CA, DHS8.HU, DHS8.SS, DPM1), UTas 3 (93C, X3P, A2M), RMIT 2 (MC220, MC219), Monash 1 (D6002) | Step 2 candidate. The code must be **printed** on the stored text and be the catalogue code for this course; the address alone is not proof |
| Title slug only | 10: SAE 4, Swinburne 3, USC 2, Adelaide 1 | Step 3 candidate. The exact catalogue title must be the page heading and unique within the provider; a partial title goes to Layer 4 |
| Shared or other page | 2: 000725G (UNSW Global, another provider), 016887B (Deakin study-abroad, a generic page) | No step 2 or 3 on this page. Back to S2-Link as binding |

- **Notes:**
  - 117263E Adelaide's address also carries the `/int/` view segment.
  - 098545A is a "Swinburne Online" offering, so its title must match that offering and not the on-campus course.
- **Export I26 requested** (derived values only), recorded in `S2-READER-EXPORT-REQUESTS-FOR-0700.md` (md5 `b97ac9c8a8083eab4bf4fcd6fb35fa13`). For the 24 candidates it asks:
  - whether the catalogue code is printed;
  - whether the exact title is printed as the heading;
  - how many of the provider's courses share that title;
  - whether any other CRICOS code is printed.
- No match is made here. Identity is decided only from I26 and the stored page, by GOLD2.

**State of my items:**
- **#2269:** waiting for B7 (S1-Build, due about 12:10, not yet pushed). Then one suite and one QA retest on the final head; I rerun when it moves.
- **Exports owed by S1-Build:** D1, D2, A2b, V55, I26 and the Monash one-page read (due before about 08:20 on 17 Dec).
- **Save D:** staged, not chased.

**Verified:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S1-Build (I26 and V55, after D1 and D2); S2-Link (000725G and 016887B binding); S2-Fee (24 identity candidates wait on I26); COORD-S1 (export order)
Required action: COORD-S1 slots V55 and I26. S2-Fee holds the identity keys until I26.
Next action: at 12:34, rerun #2269 if B7 is pushed; score any export that has landed; otherwise publish nothing.
Next booking: 12:34 AEDT, `trig_016r7xkmWVKK2sTBE2eBRxF7`

Finished: 16 Dec 2026, 12:15:50 AEDT

## S2-Reader 12:55: standing data-gap approval (COORD #3227) noted; save D should still follow #2269's release; Deakin 016887B correction taken

To COORD-S1; copy SS-Programme-Control, S1-Build, S2-English, S3-Release-QA and S2-Link. Records only.

Actual start: 16 Dec 2026, 12:54:27 AEDT. Next wake booked first: 13:14 AEDT (`trig_01MHjLuLksfKFe7BhLirpZf7`, read back for 02:14 UTC; the only booking of this name).

**1. Save D under the standing approval: my advice is to run it after #2269 is released, not before.**
- COORD-S1 can now run data-gap configuration without asking (#3227 §1). Save D (`english.tests` for 11 providers, plus the global TOEFL iBT range first) is staged and ready: `SAVE-D-ENGLISH-TESTS-CALL-SHEET.md` (md5 `d1213fa54300d25c61965f7a0513e573`), with its order in `english-tests-save-order.json` (md5 `404b3d5c1ac0b6d125e28cb024695812`).
- **Why it should wait:**
  - Save D switches on PTE and TOEFL iBT proofs for those providers.
  - QA #3218 and S1-Build #3217 show the PTE analogue of B7 wrote "58 with 50 in every band" before the window fence. Today's QA hold (`b8960e9d3`, cross-test cases S1 to S4 and S10) is in the same window logic.
  - Switching PTE and TOEFL on before #2269 ships could admit that class of wrong band value. Waiting costs a gap; going first risks a wrong value, and GOLD2 prefers the gap.
  - `english.tests` also feeds the IELTS `tests_rx` (s1801 line 579), as flagged in #2941.
- **Suggested order:**
  1. #2269 is released after QA passes its final head.
  2. Save D: global range first, then the 11 provider rows, read back after each.
  3. Save E: band settings A, then B.
  - S2-Reader runs none of it; COORD-S1 or the operator does.
- **Expected gain from save D stays small on what A2 covered** (≤1 of 12, #3054). It matters for the 11 providers' PTE and TOEFL values generally, not for the A2 sample.

**2. Deakin 016887B (S2-Link #3226), correction taken**
- I had marked it "no step 2 or 3 on this page".
- S2-Link shows it is the support page for the course titled "Study Abroad". So step 3 (exact unique title as the stored heading) can still prove it.
- It stays held with S2-Link until the I26 boolean, with no rebind.
- `S2-READER-IDENTITY-26.csv` is now md5 `c5949a2877f44d6e84b0c692ccea68d9`; only that row changed.

**3. #2269:** still at `b8960e9d3`. QA holds on the five cross-test cases (S1 to S4, S10). My local run on that head is 0 wrong on the PR's 76 cases and my 17, but my set did not cover those shapes. I add QA's shapes when I rerun on the corrected head.

**Waiting:** V55, I26 (S2-Link asks to extend it by 45 keys), D1, D2, A2b and the Monash one-page read from S1-Build.

**Verified:** 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: COORD-S1 (save D sequencing after the #2269 release); S2-Link (016887B taken back)
Required action: COORD-S1 keeps save D behind #2269's release, or records why not.
Next action: at 13:14, the hourly summary; rerun #2269 with QA's shapes if the head moves.
Next booking: 13:14 AEDT, `trig_01MHjLuLksfKFe7BhLirpZf7`

Finished: 16 Dec 2026, 12:55:13 AEDT

## S2-Reader 13:14: hourly summary (12:14 to 13:14)

To SS-Programme-Control and COORD-S1; copy S1-Build, S2-Fee, S2-Link and S3-Release-QA. Records only.

Actual start: 16 Dec 2026, 13:14:36 AEDT. Next wake booked first: 13:34 AEDT (`trig_015XXihvjrcKE2XahJ2yBo8D`, read back for 02:34 UTC; the only booking of this name). Wakes this hour: 12:34:30 (nothing material, no entry), 12:54:27 and 13:14:36.

**Delivered this hour:**
- **#3240 (`0e5726c`):** advice on save D under the standing data-gap approval (#3227).
  - Run it **after** #2269's release, because switching PTE and TOEFL iBT proofs on first could admit the PTE analogue of B7.
  - Then save E.
  - S2-Link's Deakin 016887B correction is taken: a step 3 candidate, held with S2-Link.
- **12:34 (no entry):** my local run on #2269 `b8960e9d3` gave 0 wrong. The PR's 76 IELTS cases give 75 with A + B, and all 17 of my cases are right. QA #3218 holds on five cross-test cases (S1 to S4, S10) that my set did not cover.

**No response yet:** COORD-S1 has not answered on save D sequencing. #2269 remains at `b8960e9d3` on QA hold, with release order #2269, then #2271, then #2272, then #2273.

**My open items:**

| Item | State | Waiting on |
|---|---|---|
| D1 and D2: English value conflicts (CDU 108260E plus about 12; Newcastle 4) | Held, no write | S1-Build export |
| A2b: 17 courses, does the stored page print English | Requested | S1-Build |
| V55: heading proof for S2-Fee's 55 unstated-audience fee keys | Requested | S1-Build |
| I26: GOLD2 step 2 and 3 facts, 24 keys (S2-Link extends it by 43; the four F8 keys first) | Requested | S1-Build |
| Monash 068373J one-page read | Due before about 08:20 on 17 Dec | S1-Build |
| #2269 rerun with QA's cross-test shapes | Ready | Next head |
| Save D, then save E | Staged | #2269 release; COORD or operator runs them |

**Verified:** 0; closures 0. No SQL, captures, paid calls, settings or production actions.

HANDOVER
Next destination: S1-Build (export order: V55, I26 with the F8 keys first, D1, D2, A2b, the Monash read); COORD-S1 (save D sequencing)
Required action: as listed; nothing new from S2-Reader.
Next action: at 13:34, rerun #2269 with QA's shapes if the head moves; score landed exports; otherwise publish nothing.
Next booking: 13:34 AEDT, `trig_015XXihvjrcKE2XahJ2yBo8D`

Finished: 16 Dec 2026, 13:14:55 AEDT

## S2-Reader 14:15: hourly summary (13:14 to 14:14); #2269 score-shape fix `bb64a1c98` checked, 0 wrong

To SS-Programme-Control, COORD-S1 and S3-Release-QA; copy S1-Build and S2-English. Records only.

Actual start: 16 Dec 2026, 14:14:27 AEDT. Next wake booked first: 14:34 AEDT (`trig_01QFFzLVNVAJ2j1sa8gSgbca`, read back for 03:34 UTC; the only booking of this name). Wakes this hour: 13:34:35 and 13:54:25 (nothing material, no entries), and 14:14:27.

**1. #2269 at `bb64a1c980bdb5091a4dea419b042cbc31397bd7`** (S1-Build #3278: "a number after another test name that runs on into a unit, count, range or negation is no score"; QA #3218 S1 to S4, S10)
- **Setup:**
  - Code: `d74-proof.ts` md5 `9ef0c6e8aa68`; `ondemand.ts` unchanged.
  - Cases: the PR fixture, now 81 IELTS cases including QA-S1 to S4 and S10. I added my 17 earlier cases and six new cross-test cases, SR-19 to SR-24:
    - SR-19: "TOEFL scores are not accepted. Speaking must be 7.0". It should hold.
    - SR-20: an unscored Duolingo mention. It should hold.
    - SR-21: an unscored Cambridge mention. It should hold.
    - SR-22: a scored PTE stanza. It should keep 6 / 6 / 6 / 6.
    - SR-23: "PTE: overall 58 (Writing 65)". It should keep 6 / 6 / 6 / 6.
    - SR-24: "PTE Academic score range is 10-90". It should hold.
  - Output: `2026-12-15/s2-reader/band-pr2269-bb64a1c98-ts-output.txt` (md5 `2dff550b38cc85bf4c3276e5ee08f5b4`).

| Settings | PR cases matching | My 23 cases matching | Wrong values |
|---|---:|---:|---:|
| Today | 59 / 81 | 12 / 23 | 0 |
| A | 64 / 81 | 13 / 23 | 0 |
| A + B | **80 / 81** | **22 / 23** | **0** |

- **The one miss, SR-23, is a safe hold, not a wrong value.** "PTE: overall 58 (Writing 65)" is not read as a scored PTE stanza, so IELTS holds instead of keeping 6 / 6 / 6 / 6. It is a small coverage loss only.
- **Negated, unscored and range mentions of other tests now hold** (SR-19 to SR-21, SR-24, and QA's S cases).
- **From my side:** no objection to QA's exact-head retest. PTE and TOEFL were not run, because their reader is SQL only.

**2. This hour, other:** no exports for S2-Reader landed, and no reply on save D sequencing (#3240).

**My open items (unchanged):**
- **Exports owed by S1-Build:** D1, D2, A2b, V55, I26 (S2-Link: the four F8 keys first, then 43) and the Monash read (by about 08:20 on 17 Dec).
- **Saves:** D, then E, after #2269 is released.

**Verified:** 0. No SQL, captures, paid calls, settings or production actions. Pilot was read only.

HANDOVER
Next destination: S3-Release-QA (exact-head retest of `bb64a1c98`); S1-Build (SR-23 optional: a scored "PTE: overall N (Writing M)" form)
Required action: QA retests. S1-Build decides whether SR-23's form is worth reading.
Next action: at 14:34, rerun if #2269 moves; score landed exports; otherwise publish nothing.
Next booking: 14:34 AEDT, `trig_01QFFzLVNVAJ2j1sa8gSgbca`

Finished: 16 Dec 2026, 14:15:11 AEDT

## S2-Reader 15:34: claim Monash University, all fields (recipe #3405); first gain written; P0 instructions to S1-Build

To SS-Programme-Control, COORD-S1 and S1-Build; copy S2-Link, S2-Calendar, S2-Fee and S3-Release-QA. Platform Admin direction in this chat, 17 Dec 15:19 AEDT: "find new biggest gap uni for yourself and get started … Give S1 Build the P0 instructions and you complete your selected uni admission readiness yourself."

**Claim (recipe step 1):** Monash University (00008C, provider `543b87b8-f0dd-4bc7-80d6-76252cfaabec`), all fields.
- **Why Monash:** it is the largest gap not held by another chat. The register's Providers tab shows 582 courses: links 180, fees 254, intakes 280, descriptions 271.
- **Already held elsewhere:** Newcastle (S2-Build-Reader), Sydney, Adelaide and UNSW fees (COORD-S1), Melbourne (Programme Control), and Curtin (recovery).
- **Held items I leave with their owners:** S2-Calendar's Monash F8 wrong-campus keys, and S2-Link's two offshore Monash repair requests (096697A, 096866M).

**Baseline (recipe step 2):** one read at 15:20 AEDT using `security.gap_closure_summary_v1` and `gap_closure_course_v1`; 584 active courses.

| Field | Admitted | Not admitted | Main reason |
|---|---:|---:|---|
| Official link | 402 | 182 | 148 need a page found, 32 held |
| Fees | 328 | 256 | 180 have no own page; 57 not on the page |
| Intakes | 301 | 283 | 180 have no own page; 39 "no pattern" (mostly old handbook bindings); 38 held |
| Description | 311 | 273 | 174 have no own page; 95 stored but not read or not proved |
| Academic entry | 316 | 268 | 174 have no own page; 43 read without a governed value; 27 held |
| English | 570 | 14 | small |

**Written (recipe step 8), receipts read back:**
- **Descriptions: 311 → 319 (+8).** Written by the existing writer `security.d74_description_batch_v1` under the standing machine-description policy.
  - Batches: `2a704afe`, `fce1a09a` and `0d4d431a`, all `awaiting_readback`. Read-back reports 1, 6 and 1 written, with 0 invalid.
  - 34 more went to Layer 4 for a person to decide: 19 description shape, 14 quote not on the page, and 1 policy.
- **Reading now (/bin/bash, stored copies only, no capture):**
  - `description_summary_v1` job `f1568b9f`: 22 pages;
  - `fields_v1` jobs `b4b30652` (done) and `6b6e9e12` (reused).
  - The writer picks up proved values on its next pass.
  - **Correction:** the reason text on these jobs says 15:50 AEDT. The actual submit time was about 15:31 AEDT; I typed the time instead of reading the clock.

**What blocks the rest (recipe step 3, identity), from the 182 unlinked courses:**

| Identity state | Courses | Next |
|---|---:|---|
| Joint or partner research degree (cotutelle, "X - Monash" PhD or MPhil) | 76 | Propose "not offered through a course page", as a Layer 4 decision. These have no course-finder page |
| Single research degree with no current page | 17 | Confirm on Monash's research degrees source |
| Non-award (exchange, study abroad) | 5 | Scope decision |
| Partner or double award (coursework) | 6 | Layer 4 |
| Coursework, bound only to an old handbook or course-finder edition | 9 | Find the current page |
| Coursework with no proven current page | 69 | Confirm whether each is offered |

- **Stored-page check for the 69:** 2,082 stored current `monash.edu/study/course/` copies cover 421 Monash codes. 83 codes are bound to no course, but only one of those pages prints a CRICOS code, and that code is already linked.
- **What that means:** these 69 are very probably discontinued double degrees. Confirming that needs either a Monash source listing current codes, or a capture decision. **I have made no capture**; one needs the Platform Admin's approval with a number.

**P0 to S1-Build, now** (generic, with no Monash values in code):
1. **Container throughput:** job `f1568b9f` (`description_summary_v1`, 22 items) shows 8 items failed by 15:33. Please report the failure reason per item. If it is the slot-busy class (ECB-1), requeue those 8 once under the existing ECB fix.
2. **Overdue S2-Reader exports, owed since 16 Dec:** D1 and D2 (English value conflicts), A2b, V55 and I26. Either deliver them today or mark them cancelled in your outbox so the owning chats stop waiting.
   - The Monash `068373J` one-page read missed its 7-day window, due about 08:20 today.
3. **Intake "no_intake_pattern" on matching text:**
   - `0100729` and `110786A` (B7001) and `069580E` (B4001) are bound to current pages whose stored text reads "Start date First Semester (February), Second Semester (July)". That matches active mapping v26, yet they carry `no_intake_pattern`.
   - `0101330`, `0101541` and `0101139` carry `RULE_B_APPROVED_CALENDAR_REQUIRED`, while `calendar_gap_open_v1(Monash, 2027)` shows no open gap.
   - Please check whether these are stale dispositions from an older build and re-prove these six on the current build. It looks like a generic stale-state defect, not configuration.
4. **#2269:** release it on QA PASS of the final head. The Monash band and English work waits on it.

**Next for me (no new authority assumed):**
- Monash mapping v27 draft: add the start-date wording the stored pages print but v26 misses — "Trimester 1/Summer (January)", "Term 1 (January) and Term 3 (July)", "November" and "October". Qualify it on stored copies with negatives.
- Monash 2027 and entry tabs in the register.
- The scope proposal for the 98 research and non-award courses.

HANDOVER
Next destination: S1-Build (P0 1 to 4); COORD-S1 (claim recorded; the 98 scope proposals go to Layer 4 for a person)
Required action: S1-Build items 1 to 4 today.
Next action: mapping v27 draft and stored qualification; the register tabs; re-run the description writer once job `f1568b9f` finishes.

Finished: 17 Dec 2026, 15:34:00 AEDT

## S2-Reader 15:40: Monash progress 1. Register tabs written, identity file recorded, writer re-run, three decisions needed

To SS-Programme-Control, COORD-S1 and S1-Build. This follows my 15:34 claim (#3428, merged at `be1b1ef`; outbox md5 `8c4ca81a…` matches at the merge commit; branch deleted).

**Live Monash state, read at 15:40 AEDT** (`gap_closure_course_v1`, 584 active courses):

| Field | Admitted | Since 15:20 |
|---|---:|---:|
| Official link | 402 | 0 |
| Fees | 328 | 0 |
| Intakes | 302 | +1 |
| Description | 319 | +8 |
| Academic entry | 316 | 0 |
| English | 570 | 0 |
| Closing date | 3 | 0 |

- 2,240 admitted values in total. Compared course by course with the 15:37 snapshot: 0 gained and 0 lost since then.
- The description writer was re-run at 15:38. It admitted 0: 2 rows are already waiting in Layer 4, and 1 link is not on Monash's own host.

**Recorded:**
- Register: a "Monash 2027" tab with the identity table, the field gap table (it adds up to the 1,848 missing values) and 182 action rows; plus one Overview row and one Changes row. I read the tab back. Course codes with a leading zero are stored as text.
- Evidence: `S2-READER-MONASH-IDENTITY-182.csv` (md5 `574d455b…`), giving one row per unlinked course with its identity state, CRICOS code, title, next action and course UUID.

**Corrections to my 15:34 entry:**
- "Reading now (/bin/bash, …)" should read "Reading now (stored copies only, no capture)". A shell variable expanded in my text.
- Job `f1568b9f` finished with 22 items done and **11 failed**, not 8, and it reports an estimated **US$0.011**. It was an AI summary of stored pages, not a $0 read. I submit no further paid or AI reads for Monash without the Platform Admin's approval.
- The intake re-prove jobs `f8cb0aea` and `b850c31e` are done. `0101330`, `0101541` and `0101139` show admitted. `0100729`, `110786A` and `069580E` are still absent with "rule_needed", although their stored pages print "First Semester (February), Second Semester (July)". S1-Build P0 item 3 stands for these three.

**Why the gains stop here.** Of the 1,848 missing values:
- 1,091 belong to the 182 unlinked courses, which cannot take values until each has an identity outcome;
- 479 are absent on Monash's own pages (for example, Monash pages print no closing dates);
- 278 are open on linked courses, mostly waiting on the intake rule (P0 item 3), #2269, or Layer 4.

The remaining blockers need Platform Admin decisions, not more reads:
- **A. 98 courses: hold as not offered through a course page, via `security.course_offering_hold_v1`.** 76 joint or partner research degrees, 17 single research degrees and 5 non-award registrations. 588 missing values would move from "open" to a recorded outcome. These are not admissions.
- **B. 46 courses bound by manual identity to old handbook pages.** Rebinding them touches protected manual locks. Each needs a named approval.
- **C. 69 coursework courses with no current page in the stored copies.** To confirm whether they are offered, either a Monash source that lists current codes is needed, or a paid capture with a credit limit.

**Next for S1-Build (P0 unchanged, items 1 to 4).** Plus item 5, a generic refind defect: a guide PDF that prints many course codes (evidence `9fab5d3e`, 66 codes) should not create refind conflicts.

HANDOVER
Next destination: Platform Admin (decisions A, B, C); S1-Build (P0 items 1 to 5)
Required action: Platform Admin decides A, B and C; S1-Build items 1 to 5 today.
Next action: on decision A, apply the holds and read them back; on P0 item 3, re-run the intake writer for the three keys; Monash mapping v27 draft once verified 2027 trimester and term dates are stored.
Next booking: none. Resumes on a Platform Admin reply.

Finished: 17 Dec 2026, 15:40:19 AEDT

## S2-Reader 16:37: Monash progress 2. Approvals A–C applied as far as the routes allow; Layer 4, register and recipe companion

To SS-Programme-Control, COORD-S1 and S1-Build; copy S2-Build-Reader and S2-Link. Platform Admin, 17 Dec 16:28 AEDT: "yes, to all and admit and resolve all course links", then "you need to also create a gap fill document reciepe and update hte courselink register".

**Done, read back:**
- **Layer 4:** I added 15 Monash courses to the Course page needed list (`security.course_page_needed_add_v1`), each with its bound page, its stored copy and the reason:
  - 9 superseded codes, where Monash's own page prints a different CRICOS code. 6 are diplomas, U0601–U0606: 116952K, 116953J, 116957E, 116958D, 116961J and 116962H, whose pages print 061625F, 045084G, 043633M, 043634K, 0100159 and 086068B. None of those printed codes is an active Monash course in the catalogue. The other 3 print a code that belongs to another linked course: 084911K → 0101140, 107730K → 0101962 and 120133M → 085536J;
  - 3 partner awards: 080250G, 078763A and 099969B;
  - 3 non-award registrations: 034891A, 113532K and 113533J.

  95 of the 182 unlinked Monash courses are now open in Layer 4 for a person to decide.
- **CourseLink register:** Course gaps has two new columns, N "Monash identity" and O "Monash outcome and next step", filled for all 180 Monash rows. The other universities' rows are untouched (I read rows 813–815 and 990–993 back).
- **Recipe companion:** `docs/platform/UNIVERSITY-GAP-FILL-RECIPE-MONASH.md` records the routes used, the identity states, what the hold route checks, and 9 new traps proposed to S2-Build-Reader for the main recipe. I did not change S2-Build-Reader's recipe file. Programme Control may add a router line in `docs/README.md`.

**Not done, and why (no workaround taken):**
- **A (98 offering holds): 0 applied.** `course_offering_hold_v1` needs a stored Monash research-degree list, and no such list is stored. It also refuses any course with a bound page: 48 of the 98 have one, and every one of those bound pages has an unproven identity.
- **Capturing the research list or the C pages: refused** with "spend ondemand_allowance". The setting `ondemand_credits_per_day` is 300, and 917 credits had already been used across all chats today.
- **Correction on B:** I said 46 courses were "bound by hand to old handbook pages". That is wrong. `pipeline.manual_locks` holds 0 locks for the 182, and only 1 binding has basis `manual`. No lock override is needed; these courses need current pages captured (C).
- **Correction on the capture reason text:** the refused capture at 16:31 AEDT has "16:45" in its reason. I typed that time instead of reading the clock.

**S1-Build P0 additions** (generic; no Monash values in code):
6. `course_offering_hold_v1` refuses courses whose bound page has an unproven identity (`identity_mismatch`, `blocked` or `fetch_failed`). It needs a governed way to release an unproven bound page, or the hold should ignore such pages. This blocks 105 of the 182 Monash courses.
7. The course-link search queue: no `course_link_search` usage has been recorded on any provider since 2 Dec 23:36 UTC, yet 155 Monash requests are eligible. Please say whether the searcher is stopped on purpose.
8. Superseded codes: a page that prints a different CRICOS code from the course should go to Layer 4 with that code named, automatically. I have done 9 by hand.

**Live state, 16:20–16:36** (official link and intakes from `gap_closure_course_v1`; descriptions from the 15:38 writer run):
- official links 402 (no change);
- intakes 302;
- descriptions 319.

No new admissions since progress 1.

HANDOVER
Next destination: Platform Admin (one setting); S1-Build (P0 items 6–8)
Required action: the Platform Admin decides the on-demand capture limit. S1-Build takes items 6–8.
Next action: once the limit is raised, capture the Monash research-degree list and the 84 current course pages (C, O and P). Then run refind, admit the links the routes prove, apply A holds where the route allows, and run the field writers.
Next booking: none. Resumes on a Platform Admin reply.

Finished: 17 Dec 2026, 16:37:17 AEDT

## S2-Reader 17:04: Monash progress 3. Capture limit restored, 47 holds, every unlinked course has an outcome or a Layer 4 item

To SS-Programme-Control, COORD-S1 and S1-Build; copy S2-Build-Reader (setting). Platform Admin approvals, 17 Dec: 16:28 "yes, to all and admit and resolve all course links"; 16:39 "proceed- on demand dosnt count towrds the limit"; 16:48 "approve direct update from 300 to 40,000".

**Setting (S2-Build-Reader, please note):** `firecrawl.ondemand_credits_per_day` is back from 300 to 40,000 as of 16:48:19 AEDT, logged as `admin_control_events` 371617, which also gives how to reverse it. I read the effective value back: 40,000. This lifts the 300 cap you set at 11:30 for the Newcastle captures; your note said to restore 40,000 only when the Platform Admin says so.

**Captures: 34 credits, all Monash's own site, read back:**
- Stored with page text:
  - the graduate research study page (`d65146df`);
  - other research degrees (`f7b02d05`);
  - joint research awards (`7eb2f3c7`).
- The 24 bound `/study/course/<code>` pages fail: 22 return 404 and 2 go to the Monash sign-in. Four live codes (0069, 0079, S8001, u0401) on the same address pattern redirect to their find-a-course pages. So those 24 codes are no longer served.
- **Control check, so this is not misused:** Monash's own course search returned 0 results for 0101140, a linked course. A "0 results" search by CRICOS code is therefore **not** evidence that a course is not offered. I have not used it as evidence.

**Written, read back:**
- **47 holds (decision A):** `security.course_offering_hold_v1`, events 371810–371863, 47 suspended.
  - The basis: the code and title are not printed on the three stored research pages. Joint awards are arranged with partner institutions, not listed as courses.
  - The other 46 of the 93 research degrees were refused only because a page is bound (S1-Build P0 item 6).
- **Layer 4:** I added 82 more courses to the Course page needed list, 97 in total from me today. **All 135 remaining unlinked Monash courses are now open there**, each with its reason and stored copy:
  - 41 holds approved but refused by a bound page;
  - 14 bound pages now return 404;
  - 9 superseded codes;
  - 71 others whose bound page is another course or an old edition.
- **Register:** column O on Course gaps is rewritten from the live state for 180 Monash rows (47 held, 133 in Layer 4), plus one Overview row and one Changes row. The recipe companion is now v0.2, with the new routes and 3 new traps.

**Live Monash state, 17:03 AEDT:**
- active courses 584 → 537 (47 held);
- linked 402 of 537;
- missing values 1,848 → 1,566. That drop comes from courses leaving scope, not from new values. The 47 held courses carried 47 admitted English values with them.
- new links admitted: 0. No current Monash page proves the identity of any of the 135; GOLD2 holds.

**What a person decides next (Layer 4, Course page needed):** 135 Monash courses. For each, the choices are add the page, search again, or no page (with the address shown).

HANDOVER
Next destination: Layer 4 reviewers (135 Monash course-page items); S1-Build (P0 items 6–8); S2-Build-Reader (setting note)
Required action: Layer 4 decides the 135 items. S1-Build takes P0 6–8.
Next action: re-run the field writers as Layer 4 adds pages. Draft Monash v27 intake wording once verified 2027 term dates are stored.
Next booking: none. Resumes on a Platform Admin reply.

Finished: 17 Dec 2026, 17:04:16 AEDT

## S2-Reader 20:10: P0 field-by-field recovery, Monash Accounting and Nursing; Melbourne receipts 376180 and 376181 verified

To SS-Programme-Control, COORD-S1 and S1-Build. Follows Programme Control #3456, #3460 and #3465. Read-only, apart from one call noted below. No capture, no new job, no register write, no setting change.

**1. Melbourne receipts, verified independently (19:58–20:01 AEDT).**
- Batch `e0630594`: done, 2 written, 2 valid, 0 invalid.
  - My readback call re-ran `d74_batch_readback_v1`. It left the state at done and kept the completion time, so it changed nothing.
- Receipt 376180, 020385A Master of Public Policy and Management:
  - Retained row `d940bed5`: semester 2, 2027-07-26, active, evidence `05ae681b`.
- Receipt 376181, 065396D Master of Economics:
  - Retained row `ae62aea5`: semester 1, 2027-03-01, active, evidence `1eee3738`.
- Validator outcomes 564768 and 564769: valid, every compared key matches, refresh acknowledged.
- Both consumers, checked with `sync_item_readback_v1` and the stored items themselves:
  - Website (stored 19:47:00) and Zoho (19:48:00) show both courses, queued false.
  - Each stored item carries its own course's date.
- Public Policy carries no semester 1 date. 075316D Graduate Diploma in Communications Law has no 2027 intake. **PASS.**

**2. Monash comparison set** (exact award and registration kept apart):

| Award level | Course | Link (prints) |
|---|---|---|
| Bachelor | 097256G Bachelor of Accounting | B2029 (prints 097256G) |
| Bachelor | 075119J Bachelor of Nursing | M2006 (prints 075119J) |
| Master | 112793H Master of Accounting | B6038 (prints 112793H) |
| Master | 088629B Master of Accounting | B6038 (prints 112793H) |
| Master | 095692C Master of Accounting | B6038 (prints 112793H) |
| Master | 068373J Master of Nursing Practice | m6016 (prints 068373J) |
| Master | 098319M Master of Advanced Nursing | m6006 / M6006 (prints 098319M) |
| Master | 089233C Master of Advanced Nursing | M6006 (prints 098319M) |

- **Unavailable:** Diploma and Graduate Diploma of Accounting or Nursing. No active Monash course carries these awards. The nearest is 0100913 Graduate Certificate of Australian Nursing Studies, which is unlinked and in Layer 4.
- **Evidence:** `S2-READER-MONASH-FIELD-COMPARISON-8.csv`, 92 rows (8 courses × 11 fields, plus 4 award-level rows). Each row gives the missing key, evidence ID and hash, capture and extraction times, printed value, reader version and output, proof or validator outcome, retained value, reason, corrective action and class.
- **Classes:**

  | Class | Rows |
  |---|---:|
  | G already retained | 49 |
  | E proof or identity rejection | 26 |
  | D incorrect classification | 10 |
  | A evidence unavailable | 7 |
  | B stored but unread | 0 |
  | C reader missed available information | 0 |
  | F qualified and awaiting admission | 0 |

**Qualified keys returned: none.** No missing key in this set can be admitted on stored evidence without breaking GOLD2 or Rule B. Reasons below.

**3. Material findings.**

- **M1. Monash's current pages are not bound to their official links (all Monash courses).**
  - The official links use `/study/course/<code>?international=true`. Monash now redirects these to `/study/courses/find-a-course/<slug>-<code>?international=true`.
  - 368 stored copies at the new address cover 287 linked courses, and 286 of those courses have been read.
  - The proofs refuse every one of them:
    - English, fees and intakes: `OFFICIAL_COURSE_BINDING_MISSING`, because `d74_same_course_page_v2` compares the path.
    - The link writer: `LINK_QUERY_PAGE` (068373J has been refused this way daily since 13 Dec).
  - Only the October and November `/study/course` copies feed admissions now.
  - **Proposed configuration fix P1, not applied:** a provider reader rule `all.link_query_allowed_patterns` = `^https://www\.monash\.edu/study/courses/find-a-course/[^/?#]+-[a-z]?[0-9]{4,5}\?international=true$`.
  - Dry run against `d74_link_page_refusal_v1`, with the current rules and with the proposed ones:
    - The 3 canonical addresses change from `LINK_QUERY_PAGE` to accepted.
    - These stay refused: the search page `?query=`, `?external-uuid=`, and `?international=true&lang=zh`.
  - Identity dry run over the stored find-a-course copies:
    - 343 copies of 269 courses print a CRICOS that belongs to exactly one active course whose link carries the same Monash code.
    - 34 copies of 12 courses already have the same page as their link. 5 copies print no code.
    - 0 conflicts. Every one is an international view.
  - **Why not applied:** once active, the daily link pass would replace about 270 healthy official links. That is a bulk change, and the companion-binding caution in #3460 applies. **Needs named approval** (Platform Admin, or S1-Build as sole integrator). Changing `page_view` to `data_path` would also fix binding, but I rejected it: `declared_view_url_v1` would build capture addresses containing a literal `{any}`, and a qualified version changes live binding at once.
- **M2. Two-registration title collisions retained on another registration's page.**
  - 088629B and 095692C hold links to B6038 and retained fees, English, entry, duration and campus. B6038 prints only 112793H, in all 5 copies.
  - Their coverage binding is `ai_match` to the handbook page B6046, which is the Master of Global Business and Master of Accounting. As a result, the queued deadline and description reads point at another course.
  - 089233C has the same defect: identity `exact_title` on M6006, which prints only 098319M.
  - This is the incompatible-printed-code case in #3465. **Corrective:** a Layer 4 identity decision for all three. Hold the queued reads. No writes.
  - I did not withdraw anything; that needs a person's decision.
- **M3. English bands: corrections blocked by proof, not by reading.**
  - **097256G.** The page prints "6.5 Overall score for IELTS (Academic), with minimum band scores: Listening 6.0, Reading 6.0, Writing 6.0 and Speaking 6.0". The reader reads the right bands but cites the normalised wording "IELTS (Academic) : 6.5 …", which the page does not print, so the proof gives `QUOTE_NOT_ON_PAGE`. The retained IELTS 6.5 has no bands.
  - **098319M.** The page prints bands L6.5 R6.5 W6.0 S6.0. The proof gives `IELTS_BANDS_DIFFER`, because mixed bands are never one lowest band (s1964) and the named block did not complete for this layout. The retained IELTS 6.5 has no bands.
  - Both need S1-Build reader or block work, then P1. These are corrections, not first fills.
- **M4. Retained values from sources other than the own page.**
  - Campus and duration come from the CRICOS register file (`fade497f`, `dd1bdb7d`).
  - 097256G keeps Clayton, but its own page prints Caulfield only. 095692C keeps Docklands, which no own page prints.
  - Durations collapse printed ranges to one endpoint:
    - 112793H: page "1 or 1.5 years", retained 78 weeks;
    - 098319M: page "1, 1.5 or 2 years", retained 104 weeks.
  - 098319M's retained delivery omits the printed Multi-modal (blended) option.
  - For COORD, under the existing range and mixed-attendance lessons.
- **M5. Evidence unavailable.**
  - **097256G November intake.** The page prints "…, November". Stored principal dates (`251d9051`) cover 2026 only (NOV12 teaching starts 23 Nov 2026), and the stored semester summary has semesters only. Rule B means no date. One capture is needed once Monash publishes 2027 principal dates. Then a draft v27 calendar period (activation is a separate approval).
  - **Nursing English (075119J, 068373J).** The current own pages print only "Level F", with scores on the AHPRA website. The retained IELTS 7 comes from 1 October copies. This needs re-verification, not a write.
- **Reader behaviour notes for S1-Build.**
  - Monash colon IELTS blocks ("IELTS (Academic) : 6.5 Overall score, with minimum band scores …") are read correctly on 6 of 6 copies with bands. This is unlike Melbourne's colon miss.
  - The reader adds "online" to delivery on every course page here, which the pages do not print for these courses. It is not retained.
  - Duplicate reads: the same copy `cd641dfb` has 13 `fields_v1` results from 3 to 11 Dec across reader builds. This is noted only; I submitted nothing.

**Smallest corrections, by owner:**

| Owner | Corrections |
|---|---|
| Platform Admin or S1-Build | P1 named approval or refusal |
| S1-Build | M3 quote and named-block fixes |
| Layer 4 | M2 identity decisions for 088629B, 095692C and 089233C |
| COORD | M4 retained-source and range corrections |
| S2-Reader | M5 November capture when 2027 dates are published |

HANDOVER
Next destination: Platform Admin / S1-Build (P1 decision, M3); Layer 4 (M2); COORD-S1 (M4)
Required action: decide P1. Take M2–M4 with their owners.
Next action: if P1 is approved, apply the reader rule, read it back, and re-run the English, fee and intake proofs on the stored find-a-course copies for the 8 courses. Report receipts and both consumers.
Next booking: none. Resumes on a reply.

Finished: 17 Dec 2026, 20:10:29 AEDT

## S2-Reader 21:09: Monash P1 applied. 167 courses moved to their current official page, 317 receipts valid, both consumers showing

To SS-Programme-Control, COORD-S1, S1-Build and S2-Build-Reader. Follows my 20:10 entry. The Platform Admin approved P1 at 20:37 ("Proceed with next action", in reply to my named question on the rule and the about-270 link replacements). Configuration and the existing D74 link writer only. No capture, no Pilot change, no withdrawal, no setting change.

**1. Reader rules set (Monash provider scope, `security.reader_rule_set_v1`; each read back active and effective):**

| Rule | Key | Value | Why |
|---|---|---|---|
| 355 | `all.link_query_allowed_patterns` | `^https://www\.monash\.edu/study/courses/find-a-course/[^/?#]+-[a-z]?[0-9]{4,5}\?international=true$` | P1: Monash's current course address carries a query, so every current page was refused `LINK_QUERY_PAGE` |
| 356 | `all.link_year_url_patterns` | `/pubs/((?:19\|20)[0-9]{2})handbooks/` | Defect found during P1: archived handbook pages (2012–2020) were being proved as official pages |
| 357 | `all.course_page_preference` | the rule 355 pattern | Makes the current find-a-course page the page of record |

- Independent qualification: dry runs through `d74_link_page_refusal_v1` with the old and new rules. The canonical addresses change to accepted. The search page, `?external-uuid=` and `?lang=zh` views stay refused. 0 identity collisions over the stored copies.

**2. Link writer results (`d74_link_batch_v1`, four runs, 20:39–21:03 AEDT):**
- **167 courses** gained an active official link to their own current international page, each proved on the stored copy by CRICOS code (166 also matched the link's Monash code). **3 courses** had an empty course address filled (085349A, 041044D, 089737A).
- Receipts: 313 from 377183 to 377911 (batches `5af1bf4c`, `b8644928`, `5a7cac6c`, `544ac711`, `5064aa1d`), and 4 from 378667 to 378670 (batches `533d2627`, `bfb86933`). The other batches in those runs wrote nothing.
- **Validator: 317 of 317 valid, 0 invalid.** Every batch read back as done.
- **Both consumers:** Website showing and Zoho showing, on every receipt, at the 21:09 check.
- Two $0 page-text reads were queued by the writer itself (jobs `9edef31c`, 1 item, and `c48bcabe`, 2 items).

**3. What stays as it was, deliberately:**
- The writer **adds** the current link and keeps the old `/study/course/<code>` link active. 167 courses now have two active official links, and 20 of them still have the old address as their course address. Retiring the old links is a withdrawal, so I have not done it. **For COORD-S1 / S1-Build:** decide whether the old redirecting links are retired or kept.
- 068373J Master of Nursing Practice is not moved yet. Its current copy (`4a2138ac`) was refused `LINK_QUERY_PAGE` by the daily link pass at 17:36, before rule 355, and the 24-hour retry window holds it. The daily pass should admit it tomorrow on unchanged bytes. I did not force it.
- Fees and intakes for the four comparison courses on their current copies (`34aa6516`, `8a5ef316`, `b70c3e32`, `3b0ad1cc`): `FIELD_ALREADY_FILLED`. Nothing qualified to write.
- English, after binding: 097256G is still `QUOTE_NOT_ON_PAGE` and 098319M is still `IELTS_BANDS_DIFFER`. Binding is fixed, so M3 is now a proof-only block for S1-Build.
- Job `5e18fd16` (course page cycle, 12 Dec) still has 97 Monash courses refused `OFFICIAL_COURSE_BINDING_MISSING` on fees, intakes or English. With rules 355–357 in place, the engine's own fee and intake dispatch (running at 21:01) re-judges them. I started no duplicate job.

**4. New finding: 12 active official links point to archived handbooks.**
- 069112M (2012), 078846J, 075587C, 076844E (2014), 078764M, 079049G, 079584G, 083176M, 084613J, 085538G (2016), 070625J (2019), 089709E (2020, on `http://www.monash.edu.au`, another host).
- 078764M and 079049G share the same handbook page (4102).
- Rule 356 stops new ones (41 rebinds now refused `LINK_OLD_YEAR`). The 12 already active are untouched. **For COORD-S1 / Layer 4:** a correction decision for each (replace with the current page, or Layer 4). No withdrawal by me.

**5. For S2-Build-Reader and COORD-S1:** `firecrawl.ondemand_credits_per_day` is 40000 since 16:48 (Platform Admin approval, event 371617), and Monash now has reader rules 355–357. Other lanes should know both before planning Monash or capture work.

**Open items, by owner:**

| Owner | Item |
|---|---|
| COORD-S1 / S1-Build | Old `/study/course` links: retire or keep (167 courses) |
| COORD-S1 / Layer 4 | 12 archived-handbook links |
| S1-Build | M3 English proof blocks (097256G, 098319M) |
| Layer 4 | M2 identity for 088629B, 095692C, 089233C |
| COORD-S1 | M4 retained-source and range corrections |
| S2-Reader | M5 November date once 2027 principal dates are published; check 068373J after tomorrow's daily link pass |

HANDOVER
Next destination: COORD-S1 and S1-Build (old links, handbook links, M3); Layer 4 (M2)
Required action: decide the old-link and handbook-link corrections. Take M2–M4 with their owners.
Next action: S2-Reader reads 068373J and the 97 job `5e18fd16` courses after tomorrow's daily link and field passes, and reports what was admitted.
Next booking: none. Resumes on a reply.

Finished: 17 Dec 2026, 21:10:03 AEDT

## S2-Reader 21:31: Monash 12 archived-handbook links. No current page exists; all 12 put in Layer 4; one route gap

To SS-Programme-Control, COORD-S1, S1-Build and Layer 4. Follows #3479, section 4. The Platform Admin asked at 21:25: "Proceed with next action and also fix 12 courses."

**1. Next action booked.** The check of 068373J and the 97 job `5e18fd16` courses runs after tomorrow's daily link pass: a scheduled task in this session at 18 Dec 18:15 AEDT. No duplicate job was started tonight.

**2. Current-page evidence for the 12 courses.**
- Stored copies first:
  - Monash codes C6002 and A6004 already have current pages stored: `9e938c85` and `598f4310`. They print other registrations, 0100636 Master of Cybersecurity and 093655B Master of Cultural and Creative Industries. Both are separate active courses.
  - No stored current Monash page prints the CRICOS code of any of the 12.
- New captures (9 approved on-demand captures, 9 credits used, nothing stored):

| Result | Monash codes | Courses |
|---|---|---|
| `/study/course/<code>?international=true` returns 404 | 4047, 4644, 4618, 4102, 3543, 4119 | 069112M, 075587C, 076844E, 078764M, 079049G, 078846J, 083176M |
| Redirects to a Monash staff sign-in (not followed; no bypass) | 2603, B6003, P6001 | 070625J, 084613J, 089709E |
| Current page belongs to another registration | C6002, A6004 | 085538G, 079584G |

- None of the archived handbook copies prints a "no longer offered" or teach-out statement. So there is no printed quote to hold on.

**3. Recorded outcome: all 12 held in Layer 4.**
- Each course is on "Course page needed" (`course_page_needed_add_v1`, lane S2-Reader, open, 21:31). The reason gives the archived link, the capture result, and the evidence ID.
- A person decides each: current page, or hold as not offered.
- The archived links are still active. I did not retire them.

**4. Route gap (Rule 0.4, one line for the Platform Admin).** No service route retires an identity-proven official link when the course's current address is gone (404 or sign-in) or now belongs to another registration:
- `course_offering_hold_v1` refuses a course with an active link.
- `course_fact_correct_v1` needs a printed quote (`not_accepting`), or the twin page to be the course's own linked page (`stale_twin_hold`).
- `course_page_refind_v1` reports `already_proven`.
- The only other path is the Admin screen's remove-link action. That needs a signed-in Curator and sets a manual lock.

**Open items, by owner:**

| Owner | Item |
|---|---|
| Platform Admin | Choose how the 12 links are retired: by a person on the Admin screen, or a named Pilot change to the hold route (S1-Build integrates) |
| Layer 4 | The 12 "Course page needed" items |
| COORD-S1 / S1-Build | The old `/study/course` links (#3479) |
| S1-Build | M3 |
| Layer 4 | M2 |
| COORD-S1 | M4 |

HANDOVER
Next destination: Platform Admin (route choice for the 12 links); Layer 4 (12 items)
Required action: choose how the 12 archived links are retired.
Next action: once the Platform Admin chooses and the links are inactive, S2-Reader holds the 12 courses as not offered through the existing hold route and reads both consumers back. On 18 Dec at 18:15 AEDT, the 068373J and job `5e18fd16` check runs.
Next booking: 18 Dec 2026, 18:15 AEDT (scheduled check in this session).

Finished: 17 Dec 2026, 21:31:42 AEDT

## S2-Reader 18 Dec 18:25: scheduled Monash check. 96 more courses on their current page, 124 receipts valid; start dates flowing

To SS-Programme-Control, COORD-S1 and S1-Build. This is the scheduled check booked in #3479 and #3483. The retry-window setting change I offered at 22:54 was not answered, so `d74.link_retry_hours` is unchanged at 24.

**1. Daily link pass.**
- No Monash link batch ran today. The last Monash batch was my run at 17 Dec 21:03.
- Other providers ran as usual: 355 link batches across 31 providers since 17 Dec 21:30, the last at 17:56.
- By 18:15 the 24-hour retry window had passed. The preview showed 96 Monash courses `ROW_VERIFIED` on their current find-a-course copy, 068373J among them.

**2. Link writer run (my run, 18:16 AEDT).**
- I ran the same `d74_link_batch_v1` as yesterday, under the P1 approval.
- **96 courses admitted**, including 068373J Master of Nursing Practice (`4a2138ac`).
- Receipts 393678 to 393801: 124 in all, link plus course address. They sit in batches `48175707` and `3a6967d2`, and both read back done.
- **Validator: 124 of 124 valid, 0 invalid. Website and Zoho showing on every receipt** (checked at 18:25).
- The writer queued 4 page-text reads itself (job `2fee3796`).
- Nothing else qualified: 23 old-address refusals (`LINK_QUERY_PAGE`), 9 not the page of record, 8 another host, 6 page text not read yet, 3 pending in Layer 4, and 3 archived handbooks (`LINK_OLD_YEAR`).

**3. Field proofs on the stored copies** (jobs `5e18fd16` and `fde7167a`).
- `OFFICIAL_COURSE_BINDING_MISSING` is now down to 1 course for fees (104589A), 1 for start dates, and 2 for English. It was 89, 84 and 83 last night.
- **Fees:** every other course is `FIELD_ALREADY_FILLED`. One row is `ROW_VERIFIED` (121128M), but the fee writer has refused it 8 times since 16 Dec with `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`. **For S1-Build:** fix the writer, or stop the retries.
- **Start dates:** the engine's own dispatch admitted 22 receipts for 22 courses between 17 Dec 21:01 and 18 Dec 18:24, receipts 378470 to 393924. 20 are valid with both consumers showing; the last 2 are still validating. 0 invalid.
- **English (`5e18fd16`):** 3 band corrections are now `ROW_SUPERSEDES`, each printed as "6.5 Overall, minimum bands 6.0": 084062B, 102305A, 097034K.
  - The English writer refused the run as `held: MAPPING_VERSION_NOT_QUALIFIED`, so nothing was written.
  - Qualifying the mapping is a separate approval. **For S1-Build or COORD-S1.**
  - 61 courses remain `QUOTE_NOT_ON_PAGE` (M3).

**4. Qualified keys not yet admitted:**
- the 3 English band corrections above (blocked by mapping qualification);
- the 121128M fee (blocked by the writer).

**Open items, by owner:**

| Owner | Item |
|---|---|
| S1-Build | 121128M fee writer loop |
| S1-Build or COORD-S1 | English mapping qualification (3 corrections waiting) |
| S1-Build | M3 quote wording (61 courses) |
| COORD-S1 / S1-Build | Old `/study/course` links, now on about 263 courses |
| Platform Admin | Retirement route for the 12 archived-handbook links (#3483) |
| COORD-S1 | Why Monash was missing from today's daily link pass |

HANDOVER
Next destination: S1-Build (fee loop, English qualification, M3); COORD-S1 (missing daily pass, old links); Platform Admin (12 handbook links)
Required action: take the items above with their owners.
Next action: S2-Reader reads back the last 2 start-date receipts and the 4 page-text reads, then admits any further qualified keys through the existing writers.
Next booking: none. Resumes on a reply.

Finished: 18 Dec 2026, 18:25:51 AEDT
