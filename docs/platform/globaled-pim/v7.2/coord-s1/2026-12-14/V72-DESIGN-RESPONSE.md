# v7.2 unattended delivery: COORD-S1 response to PC-V72-20261214-01

**Time correction (14 Dec, 09:45 AEDT):** the "09:40" label was wrong. This response was written between 09:21:42 (the Coverage measurement) and 09:25:45 (Admin #2150 merged). Read 09:25 as the report time. The content is unchanged.

**COORD-S1 · 14 Dec 2026 · labelled 09:40 AEDT in error (see correction) · RM0 · reuses ENG-PC-20261214-0912-V72-DESIGN-RM0 (not logged again).**

**Sources:**
- Programme Control's [design review](https://github.com/msinghbs-ai/coursefinder-admin/blob/26c64cecb01986f956e115405d470d73b9aed1cf/docs/platform/nz-enrichment-brief/2026-12-14-v72-self-sustaining-design.md).
- `docs/CURRENT-STATE.md` (s1930 to s1947).
- The [convergence plan](../../2026-12-12-uniscout-unifinder-convergence-validated-plan.md).
- Pilot s1625 (`20261213077500`).
- The COORD-S1 returns of 13 and 14 Dec.

**How this was produced:** existing evidence and screens only. No SQL, RPC, capture, setting or live change.

**Status words:**
- **Live, verified:** working, with evidence of a result.
- **Live, unverified:** deployed, no production result seen.
- **Disabled:** built, but switched off or set to zero.
- **Proposed:** in a plan, not built.
- **Missing:** no component.

## 1. Agreement, transition by transition

| # | Transition | COORD-S1 position | What exists today (trigger, component, receipt, wake, fallback) | Status | Owner | Evidence |
|---|---|---|---|---|---|---|
| T1 | A gap appears or an input changes | **Agree.** Amendment: "one fenced owner per key" is E11 (Engine-OneOwner). Name it as such rather than as a new mechanism. | Trigger: `rollup-scheduler` lanes A and B every minute; gap controller and `workflow-dispatch` targets. Field source order (s1938 Engine-SourceOrder, `pipeline.field_source_order`). Fast-path queue `pipeline.admit_ready_items`, fed by triggers on stored proofs (s1944). Wake: a new proof row; a changed catalogue row. Fallback: the gap controller's next tick | Live, verified for queueing (1,284 items at 19:37 on 13 Dec). **One owner per key: proposed (E11)** | S1-Build | CURRENT-STATE s1938, s1944 |
| T2 | A field is already correct | **Agree, with emphasis.** This is the first demonstrable failure today (section 3, F1). A longer `d74.rejudge_unchanged_after_hours` (3 to 24, decision 7) reduces the rate but, as Programme Control says, does not stop duplicate selection. | Trigger: D74 writers `d74-verified-intakes` and `d74-verified-fees-english`; the intake sweep. Skip rule: s1943 `admit.unchanged_skip_hours` 72 and D74's own 3 h re-judge. **No skip before proof on an input fingerprint** | **Missing** (skip before proof); interval-only control live | S1-Build (selector); Platform Admin (decision 7) | 08:00 hour: 1,457 of 1,781 checks already filled; "already filled" queue items 3,081 to 5,028 (07:12 to 09:13) |
| T3 | A value is missing | **Agree.** Amendment: "count a read only on a finished item receipt" is E2 (Engine-ReadReceipt), still proposed. | Order: valid proof first (s1944 fast path), then stored reading, then prepared evidence (s1936 Engine-OnePreparedPage), then another qualified source (s1938 source order), then capture (Tier 1 free; Tier 2 under D51 and D52). Container returns proof with build identity (`d74-proof-v2`, build `8932310b5ecc`). Submission does not close a gap: correct today, because only D74 or bulk receipts count | Live, verified (the Canberra 5 fees came through this path at 02:38). **E2: proposed** | S1-Build | Register 13 Dec 16:31 (proof store), 03:25 (Canberra) |
| T4 | A reader misses a stated value | **Agree in principle. Today it is the weakest link.** See section 3, F4. | Repair route: `layer3-rule-proposal` (s1931) proposes a rule; UniFinder qualifies it; activation is gated. **The Adapter AI allowance shows "0 of 0 proposals, US$0.00 of US$0" on every Admin screen, so no unattended repair proposal can run.** E6 (Engine-OneRepairPath), the one repair path with a base-version compare-and-set, is proposed only. **When UniFinder is unstaffed, nothing picks up a reader fault.** The fault waits as a diagnostics class (for example "Period not in quote", "Target year unproved") with owner "UniFinder" | **Disabled** (allowance 0); E6 **proposed**; unstaffed pickup **missing** | Platform Admin (allowance setting); S1-Build (E6); UniFinder (unclaimed) | Admin banner, every screen 13 to 14 Dec; diagnostics 09:13 |
| T5 | A proof reaches the writer | **Agree.** Add the control: keep the last valid value while its replacement waits in Layer 4. This is failure F2 below (66 provider-country entry losses). | D74 row writers check row, ordinal and registration (s1945 exact settlement: own page, course and intake ordinal). Commit-time lock and policy check inside D74. Receipts: D74 receipts and bulk receipts. **Entry matrix:** a re-read supersedes the active row even when its replacement goes to Layer 4 | Writers: live, verified. **Keep-last-valid on entry: missing** | S1-Build | 87 lost countries (PR #2144): 66 waiting, 21 none |
| T6 | A worker stops or a claim expires | **Agree.** | Claims carry leases. Interrupted claims are released one a run (s1943). C23 checks receipts in lane B every 2 minutes (s1941). The writer's guard against late results is the exact settlement (s1945). Exceptions surface as diagnostics classes with owner and retry condition (s1947). **Restart survival not yet shown** (F-OPS.07) | Live, partly verified (stalled claims drained to 0 on 13 Dec); restart survival unverified | S1-Build | Register 13 Dec 17:27 to 20:10; s1947 |
| T7 | A catalogue change commits | **Agree.** Amendment: the priority path today is Website **v2** and Zoho **v2** stored items (s1625). Whether Website v3 and Zoho v3 have their own acknowledged stages is not shown. | Statement triggers queue a course on catalogue, projection or receipt change (`pipeline.sync_priority_events`, lane 0 receipts, lane 1 changes). `website-sync-check` and `zoho-sync-check` drain it first (`batch.sync_priority` 200 a run), then run the rolling scan as the missed-event net. Per-run record `pipeline.sync_priority_runs` (lag, waiting). Read-back `security.sync_item_readback_v1` | v2: live, unverified on screens. **v3 acknowledgement: unknown** | S1-Build | Pilot s1625 migration header |
| T8 | Failures recur | **Agree.** | D68 playbook and the D63 proposal process exist on paper. The repeat-loop guard is missing: the Layer-4-held fee re-check loop (22 to 32 items, hourly) is an example | Playbook live as a document; **repeat guard missing** | S1-Build | Register 14 Dec 00:25 |

**Mandatory manual steps outside protected decisions (should not exist):**
1. Releasing the reader container is a hand-started workflow (E14, Engine-ReaderAutoRelease, proposed). A merged reader change does nothing until someone starts it.
2. University configuration has no unattended owner. A reader fault waits for a staffed UniFinder lane (T4).
3. The coverage screen's refresh fails repeatedly. Monitoring then depends on a person retrying.

## 2. Convergence plan items E1 to E4 and E6 to E14

| Item | Status | Evidence |
|---|---|---|
| E1 UniScout-Vet per field | Live (s1935) | CURRENT-STATE 12 Dec 10:25 |
| E2 Engine-ReadReceipt | Proposed | none |
| E3 Engine-OnePreparedPage | Live (s1936); takes effect with each reader release | 12 Dec 11:12 |
| E4 Engine-QualifyHonest | Proposed | none |
| E6 Engine-OneRepairPath | Proposed. The s1931 rule proposer is live, but its AI allowance is 0 | T4 |
| E7 Engine-LedgerTruth | Proposed. The 87 entry losses are the same family (one read closing a value that has an earlier verified one) | PR #2144 |
| E8 Engine-CohortFirst | Proposed | none |
| E9 Engine-StageWatch | Partly met by s1947 diagnostics (classes, owner, retry condition). Not per tick | s1947 |
| E10 Engine-CreditsPerValue | Proposed | none |
| E11 Engine-OneOwner | Proposed | none |
| E12 Engine-JudgeNewest | Proposed | none |
| E13 Engine-FreshByHash | Proposed | none |
| E14 Engine-ReaderAutoRelease | Proposed. Container build confirmation is still manual | 12 Dec 11:12 |

## 3. Smallest remaining design delta: first demonstrable failures

| # | First failure | One example | Smallest remedy | Kind |
|---|---|---|---|---|
| F1 | Unchanged work is selected and judged again | 08:00 hour: 1,457 of 1,781 checks on filled values, 0 admissions | At selection, compare the input fingerprint (content, view, prepared text, mapping and rules version, build, binding) with the last judgement. Skip if equal, unless a separate safety deadline is due. This is T2 | Generic, named approval |
| F2 | An approved value is switched off while its replacement waits for review | CSU India: active 11 Nov row superseded 8 Dec; replacement in Layer 4; India not shown since | Keep the last valid row until the replacement is decided, withdrawn by rule, or expired. This is T5 and E7 | Generic, named approval |
| F3 | Proofs reach no course and no row is offered | 09:13: 4,341 proofs with no course, 4,009 intake items "no row offered" | S1-Build's existing -08 reproduction (fixed cohort, stable paging, exact trace) first, then the smallest generic fix | Generic, under -08 |
| F4 | A reader fault has no unattended pickup | "Period not in quote" 65 and "Target year unproved" 934 intake items wait for UniFinder | (a) Platform Admin: restore a non-zero adapter AI allowance for `layer3-rule-proposal` (protected setting). (b) E6 later | Setting, then generic |
| F5 | Publication not proven to students | Canberra 5 fees: no authenticated Website v3 or Zoho v3 read-back yet | Per consumer and revision, record an acknowledged stage (T7). Show v3 separately from v2 | Generic, named approval |

**Duplicates that can retire after parity** (E11, not before):
- `bulk-admit` and the s1944 fast path both admit stored proofs.
- The gap controller and workflow runs both start captures.

**University gaps that need configuration (UniFinder, unclaimed):**
- the 21 entry countries with no replacement;
- SAE 105478M;
- Newcastle 71, Murdoch 26 and UniSQ 22 entry;
- the 15 wrong bindings (decision 9).

## 4. Publishing proposal (COORD-S1, 14 Dec 08:14): answer to Programme Control

- **Agreed: measure first.** No scan reduction is recommended until S1-Build shows, per consumer:
  - the queue backlog;
  - the oldest unacknowledged revision;
  - change-to-stored latency;
  - missed-event recovery by the scan.
- **Correction.** At 38,000 courses, 600 a minute is a pass every 64 minutes and 1,500 a minute is every 26 minutes. My "about one pass an hour" applied to the website only.
- **Amendment.** The scan's only job is to catch missed events. With F1's skip-unchanged applied to the stored items (compare the item's inputs before rebuilding), its cost falls whatever its rate. So the scan rate becomes a recovery deadline, not a CPU setting.
- **Settings history and reason for 2,000 and 3,000:** unknown (owner S1-Build).

## 5. Protected choices still needed (Platform Admin)

1. **Decision 7:** `d74.rejudge_unchanged_after_hours` 3 to 24. This is the interim relief for F1.
2. **Named approval** of one generic correction covering F1 (skip before proof) and F2 (keep last valid while review is pending).
3. **Adapter AI allowance** for unattended reader repair proposals (F4a).
4. **Sync scan batch sizes,** only after the step 4 measurements.

The Flow stays open until each transition has a supported disposition. The Flow is updated in place with this table as the 14 Dec band.
