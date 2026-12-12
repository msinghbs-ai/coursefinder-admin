Calling chat: Platform Admin (via SS-Programme-Control AU-scan-2136.md, b61d7c0)
Responding chat: COORD-S1
Agent / model / effort: Claude Code / Opus 5.5 / High
Assignment: Resolve the AU scan findings with existing authority. No blanket approval. Same RM0 engagement, not counted again.

# AU scan findings · 12 December 2026, 22:30 AEDT

**No catalogue changes, no paid calls, no schedule changes, no PR, merge or deployment in this work.** Verified catalogue changes: 0. Website and Zoho results: unchanged, nothing new to read back. Everything below is read-only evidence, plus recommendations and one change request.

## 1. The 21:37 wave and capture yield

| Check | Result |
|---|---|
| Scheduled task run | `trig_016rppPGzMcs6GsyyCq59ZTu` fired 21:37:35, finished 21:43:48, status succeeded (session cse_01A4GjyDFhajK17DGMA6zV2d) |
| Captures with reason `AUTO-WAVE 2026-12-12 21:37%` | **0** |
| On-demand sessions opened | 0 |
| Reader jobs | 0 |
| Relay row `AUTO-WAVE-202612122137` | Not posted |
| Net admissions | 0 |

The 21:37 run spent nothing and recorded nothing. Its 20:37 relay said ranks 7 to 12 of the priority list become eligible from about 21:40, so the 21:37 run probably found no provider outside its 20-hour window. That is an inference: the run left no record. The 3 paid captures after 21:37 were a UniScout workflow run (Optimum Training Academy), not the wave.

**20:37 wave (the last one with captures):** La Trobe reader job `bd4153ce` read the 5 generic course pages. None proved the international view and none returned a fee. La Trobe's fee mapping (v16) reads the international data address `/courses/data/{year}/international/{any}/{slug}`, not the generic page. The wave captured the generic page because the mapping has no page actions, so the wave cannot produce a usable La Trobe page. Net La Trobe admissions: 0.

**Yield of today's wave captures, by provider:**

| Providers | Paid credits today (wave) | Can a read reach the field ledger? |
|---|---:|---|
| 57 providers with **no active adapter mapping** (Canadian, NZ, VET, private, plus Notre Dame, ECU, Collarts and others) | **4,315** | No. The reads have no mapping, so no ledger outcome is possible. |
| 23 providers with an active mapping | 390 | Yes |

**Recommendation (for the Platform Admin; no schedule changed):** pause paid wave captures, provider by provider, for any provider with no active adapter mapping. Also pause them for any provider whose mapping reads a data address the wave doesn't capture (La Trobe today). Keep stored reads, proof and validation running independently. The wave's own prompt cannot be changed from here without your authority. Only you can make this a setting or a prompt change.

## 2. La Trobe: the six fee gaps

| CRICOS | Candidate (AUD a year) | Evidence | Why it is not live |
|---|---:|---|---|
| 024379M Doctor of Nursing (Prof. Doctorate) | 43,800 | b18e64c6 | Identity gate quarantine, Layer 4 76e79f5b pending |
| 029305M Doctor of Social Work (Prof. Doctorate) | 43,800 | 5bdf3cea | Identity gate quarantine, Layer 4 08e2cd2e pending |
| 017544F Master of Education (Research) | 38,600 | c5158bdf | Identity gate quarantine, Layer 4 a2bdbf68 pending |
| 110240B Master of Social Work | 40,000 | 2438d631 | Identity gate quarantine, Layer 4 7eef890f pending |
| 071896M Master of Psychological Science | 46,200 | 905ae254 | Course binding: data slug differs from the link slug |
| 0101141 Doctor of Midwifery | 43,800 | 081a8377 | Course binding: data slug and campus differ |

**Why the four rows are unverified.** On 9 and 10 Dec the D74 fee writer stored each row (key `<CRICOS>:d74:2027`). The fee identity gate then quarantined it, recording `identity_basis: exact_title` and `source: identity_basis_reverify`, and raised a pending Layer 4 item at the same moment. Each stored data page prints the course's own CRICOS (the reader read 024379M, 029305M, 017544F and 110240B), but the gate recorded a title match. The rows stay `unverified` until a person decides the Layer 4 item.

**Why the loop (435 refusals).** `security.d74_fee_batch_v1` drops any course that already has a row with the same source and key from its write requests, whatever the row's status. The writer then returns no row. The batch records `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`, and the same rows are judged again on the next tick. **Engine defect (WP4 family):** a row held in Layer 4 should be recorded once as `LAYER4_PENDING`, then not judged again until the item is decided.

**Recovery, by the existing route only:** a person decides the four pending Layer 4 items. Each page prints the CRICOS, so the reviewer can confirm identity by code. No new key, no duplicate insert and no status flip. `security.fee_identity_reverify_v1` exists, but it would re-run the gates without a human decision. Not used; it is yours to authorise if you want it instead.

**The two binding failures.** La Trobe's fee mapping builds the international address from the course link's slug.
- **071896M:** the link is `/courses/master-of-psychological-science`. The stored data page is `/data/2027/international/bu/master-of-psychological-science-research?v=0.1.4` (captured 6 Dec, prints 071896M).
- **0101141:** the link is `/courses/doctor-of-midwifery`. The only stored data page is under campus `sh`, at `/data/2027/international/sh/doctor-of-midwifery-professional-doctorate?v=0.1.7` (6 Dec, prints 0101141). The course lists six campuses, so a Shepparton-coded page may not represent every campus.

Both pages print their own CRICOS. Binding them by printed CRICOS is not something the current rule keys can express, so this is a gap for S1-Build, not a value to write. Both stay unwritten.

**Stored international controls reused.** 14 of the 30 linked La Trobe courses with no 2027 fee have a 2027 data page stored under the same slug. 16 have no data page in any year.

**Free test: reserved, not used.** None of the 16 has an independently confirmed international address yet. The data address needs a campus code, and no stored source confirms it.

**Sitemap leads (free, stored only, no linking).** La Trobe's 7 stored site maps (732 course URLs) hold **no** lead for the 16 unlinked courses: 4 study abroad and exchange programs, 10 pathway diplomas and old-handbook courses, and 2 law certificates. Matching on the exact title slug and on title words both found nothing. The next free step is La Trobe's own sitemap file. It is not stored, and not fetched.

## 3. Pilot #2165 release decision (separate)

| Check | Result |
|---|---|
| PR | Open, head 370992d2, branch `coord/g3-identifier-lookup-speed`, labels `automerge` and `live-dry-run`, mergeable |
| Approval | The PR records a speed-only G3 approval from 9 Dec 19:47 AEDT. The Engine stop of 12 Dec 10:54 came later and holds new branches and PRs. This PR predates it but has not shipped. **It needs your written confirmation, by name, that the 9 Dec approval stands under the stop.** |
| Live bodies | prosrc md5 190f74ae and f667a4ea, the same as the migration's guards. The migration would apply cleanly to the functions as they are. |
| Migration order | `20261214050000` is below the live head `20261216220000`, with 80 live migrations above it. The pre-flight would refuse it. **It must be renumbered above the live head.** |
| Branch | 70 commits behind main. Checks green on 9 Dec, now stale. The 9 Dec auto-merge stopped because main was red. **Main is green now:** deployed UAT passed on 1b4c5c851, 12 Dec 11:22 AEDT. |
| Validator, last 24 h | 0 succeeded, 96 failed (last success 10 Dec 20:07). Where the timeout landed: identifier scan 65, ledger aggregation 14, website payload 3, receipt follow-up 2, other 12 |
| Same-batch timing (read-only, rolled back) | For the 3 latest pilot-write events: receipt follow-up query 2 to 6 ms; `website_v2_course(code)` 606, 679 and 1,992 ms |

**Root cause:** the identifier lookup. The receipt follow-up is only where the per-run time limit sometimes runs out. The 2 to 6 ms measurement shows it isn't the cost.

**Decision: release-ready once four steps are done, all by S1-Build:**
1. Your written confirmation by name.
2. Renumber the migration above `20261216220000` (bodies and guards unchanged).
3. Rebase on main, run the pre-flight, a rehearsal and the `live-dry-run` again, and get all checks green.
4. Merge only while main is green.

After the deploy, prove it with one validator tick that succeeds, and identical results on the 200-identifier comparison. Do not merge it as part of the seven-PR package. No merge or deployment by COORD-S1.

## 4. UNSW `add_missing_term`: change request for S1-Build (UNSW-only proof set)

The rolled-back rehearsal at f09b54d is accepted as partial proof and is not repeated here.

**Finding that changes the design:** D74's `bound` flag (`security.d74_course_pages_v1`, md5 2d815cba) is true when the page's address matches the course's active official link. It does not check that the page is the **latest** bound copy. For 008727G the coverage binding now points to 0c6101a4 (captured 11 Dec). That copy lists Terms 1, 2 and 3 but not the "2027 intakes are open" line. D74 still proves Term 2 on the older copy 79c17ea1. The change must use the latest bound evidence only.

**Change (generic engine, no catalogue values):**
1. Add an `on_filled` value `add_missing_term`, set per university as a reader rule (UNSW first).
2. In `d74_intake_on_filled_v1` for that value, as rehearsed:
   - no active dated row → add;
   - same date live → FIELD_ALREADY_FILLED;
   - same date inactive → PRIOR_DATE_WITHDRAWN;
   - same campus with the same label or the same month → TERM_CONFLICT;
   - otherwise add.
   It never retires a row.
3. In `d74_intake_batch_v1`, replace the year-wide `filled_after_fence` test with the same call, after the fence.
4. For an added term only: the page must be the course's **latest** `coverage_course_pages` bound evidence, and its year proof must be on that page. No fall-back to an older copy. Keep older copies for audit.

**Tests required before any live use:**

| Case | Expected |
|---|---|
| 015787C, page 3530b9f5 (latest bound), Term 2 | Adds 31 May 2027 only; 15 Feb and 13 Sep rows keep their ids |
| 008727G, latest bound page 0c6101a4 | Rejected (year not proved on the latest page); 79c17ea1 is not used |
| Both proof routes (`d74_intake_proofs_v1`, `d74_intake_proofs_from_candidates_v1`) | Same outcome for both controls |
| Manual lock on the course | Refused at the `mdg_governed_begin_v1` fence; no row written |
| Two batches at once | Second returns `busy` (advisory lock); unique key `d74:<date>:<campus>` prevents a double insert |
| Replay | 0 new rows |
| Same date, same term on another date, same month on another date, withdrawn date, wrong calendar date, term not on page, wrong year | FIELD_ALREADY_FILLED, TERM_CONFLICT, TERM_CONFLICT, PRIOR_DATE_WITHDRAWN, RULE_B_DATE_CONFLICT, RULE_B_PERIOD_NOT_IN_QUOTE, RULE_B_NO_MATCHING_START |
| Full write fence | A rolled-back run of the real batch shows the receipt, read-back and publication steps |

**Scope:** at most 34 dates on 28 courses (29 single campus, 5 multi-campus held). The 28 courses already have a 2027 start, so no course gets its first one. Needs your approval by name as engine work. No live extra-term change.

**Still on hold, unchanged:**
- the seven-PR package;
- the three UNSW English Layer 4 reviews;
- minimum-score writes.

Commerce 92 and Economics 87 stay indicative evidence only.

Return to: Platform Admin and SS-Programme-Control.
