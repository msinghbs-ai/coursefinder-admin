# GDAM Stage 6: two unattended result-bearing cycles (plan only)

**Owner:** S1-Build. **Written:** 4 Dec 2026, overnight brief WP7. **Status:** plan only. Nothing here runs until the Platform Admin decides activation.
**Design:** `docs/platform/globaled-pim/MASTER-DELTA-GAP-CONTROLLER-DESIGN.md` §10 (acceptance needs two completed unattended result-bearing cycles).

## 1. What a cycle is

One cycle is the whole path for a fixed cohort, with no person stepping in:

source check → received (stored evidence, C1 manifest) → read (container job, C2 rows) → admitted (native writer inside a governed fence) → published (v7 refresh revision acknowledged) → consumer verified (Website v3 and Zoho v3 read-back).

Each stage records its own count. A stage that produces nothing is a legitimate terminal outcome only when it is typed (no evidence, held by lock, held by Layer 4, source blocked, changes unavailable, no URL). A green scheduler tick is not a result.

## 2. Scope

| Item | Cycle 1 | Cycle 2 |
|---|---|---|
| Country | Australia | Australia |
| Domains | Fees and intakes (the only domains with a Stage 2 fence) | Same |
| Universities | The qualified mappings only: Curtin v2, Sydney v5, ANU v3, Adelaide v4, Macquarie v5, Monash v2, Murdoch v1, UTS v5 | Same set, plus any mapping qualified since |
| Mapping modules | Activated by the Platform Admin per university and module (D19 RPC), each with the legacy admission of that field off | No new activation during the cycle |
| Cohort | Keys of those universities' courses that are ready or dirty at the watermark (`mdg_burst_start_v1`), capped by `mdg.burst_cohort_max` | Cohort closed at a new watermark 24 hours after cycle 1 ends |
| Container | At most 2 jobs of at most 500 items until 4 × 500 is measured | Same |
| Spend | Container estimate US$10 a day soft alert; Firecrawl $0 (stored evidence only; Tier 1 HTTP reads where a page has no stored copy) | Same |

Out of scope: AER, scholarships and descriptions (no fence key yet), new countries, any paid crawl, Stage 6 activation of anything not listed.

## 3. Order

1. Platform Admin decision: which universities and modules to activate (§2), recorded with a reason on each activation.
2. S1 releases the maintenance pause for the named lanes only (`resume_from_maintenance`; D22 rows stay blocked).
3. `mdg_burst_start_v1('fees', AU)` and `('intakes', AU)`: cohort and watermark recorded.
4. Source checks through `mdg_source_outcome_v1` (stored evidence first; routed and proven per key).
5. Container jobs through `svc_ondemand_submit_v1` (C1 manifests), results as C2 rows.
6. Admission: `reader_job_admit_fees_governed_v1` and `intake_dates_apply_governed_v1` (governed fence; locks and Layer 4 respected).
7. Publication: each changed course requests a refresh revision; the publisher acknowledges each revision with its manifest.
8. Consumer read-back: Website v3 and Zoho v3 for every admitted value (`fee_readback_v1` class for fees; the intake read-back for intakes).
9. `mdg_burst_step_v1` until the burst ends (drained or `mdg.burst_max_minutes`), checkpoint recorded.
10. Cycle report (§5), then a 24-hour gap, then cycle 2 from step 3.

### 3.1 How a cycle is run (s1601)

Steps 3 to 9 are three calls, so a cycle cannot skip the controller path:

1. `select security.mdg_cycle_start_v1(array[<university ids>], '<reason>', 'fields-v1@<build>')`: steps 3 to 5 (bursts, source outcomes, container jobs pinned to the build).
2. `select security.mdg_cycle_admit_v1('<cycle>')` once the jobs are done: steps 6 to 8 (governed admission, refresh revisions acknowledged by the publisher, Website v3 and Zoho v3 read-back) and a first burst step.
3. `select security.mdg_cycle_step_v1('<cycle>')` until both bursts are steady: step 9.

The cycle report is `pipeline.mdg_cycles.report`.

## 4. Stop rules

The cycle stops, keeps every receipt and reports `HELD:<reason>` when any of these happens:

| Stop | Trigger |
|---|---|
| Spend | Container day estimate above US$10, or any Firecrawl charge |
| Wrong write | Any admitted value that its consumer read-back shows differently, or any write to a locked field |
| Fence | Any `STALE_CLAIM` or `UNFENCED_GOVERNED_WRITE` |
| Cron ceiling | Active cron jobs above 140 |
| Container | A job past 30 minutes without a renewal, or a slot in `UNKNOWN_RUNNING` for more than one lease |
| Consumer | Any change to the frozen consumer API baseline (`consumer-api-guard`) |
| Withdrawal | Any live admitted record withdrawn without a replacement |

Roll-back: stop new claims for the scope, settle the running jobs, roll back each activated module (`mapping_module_rollback_v1`), keep the evidence, receipts and dirty revisions.

## 5. What pass means

A cycle passes when all of these hold, per university and domain:

| Measure | Pass |
|---|---|
| Lineage | Every admitted value traces source → evidence (sha256) → C1 job → C2 row → admission → refresh revision → consumer read-back |
| Gains | Admitted new or corrected values counted separately from typed no-evidence outcomes |
| Held | Every held key has a typed reason; none is called delivered |
| Consumer | Every admitted value is shown by Website v3 and Zoho v3 as admitted (or not served for a stated reason) |
| Burst | Ended drained or at its time limit, with a checkpoint |
| Cost | Container estimate and actual recorded per job; Firecrawl US$0 |

Two consecutive passing cycles complete Stage 6. Results go to the 08:00 `DAILY-EXECUTIVE-STATUS.md` and the S1-Monitor ticket for each cycle.

## 6. Readiness and evidence (s1623, 5 Dec 2026; COORD-20261204-121, PR-F)

- **Build pin.** A cycle reads with the build the Platform Admin confirmed: `select security.reader_build_confirm_v1('<12-hex build>', '<reason>')` (refused for a build no finished reader job ran). `security.reader_build_intended_v1()` returns it, or null with the reason (none confirmed; the setting changed without a confirmation). The latest job's build is never taken as the intended one.
- **Binding.** A qualification written after s1623 carries `reader_build`, `settings_sha256`, `bound_at` and `version_tested` from its tested job; `pipeline.mapping_qualification_binding_v1` shows each version's binding. Earlier qualifications are "not bound to a build" and are requalified on the confirmed build.
- **Readiness and the pack.** `security.mdg_mapping_readiness_v1('cycle-a')` lists, per proposed mapping, the active module versions, the binding and any blockers. `security.mdg_cycle_a_evidence_pack_v1(<cycle or null>, 'cycle-a', <save>)` adds the cycle guard and the C23 evidence for a cycle, with a sha256, and keeps a copy in `pipeline.mdg_evidence_packs` when saved. Bounded regression is listed as a recommendation, not a C23 criterion.
- **C23 evidence (read only).** Receipts `pipeline.mdg_cycle_c23_receipts_v1` (from s1618's `reader_job_receipts_v1`); source outcomes `mdg_cycle_c23_sources_v1`; refresh revisions `mdg_cycle_c23_refresh_v1`; read-back `security.mdg_cycle_c23_readback_v1` (Website v3 IN and Zoho v3, every admitted value up to `cycle.evidence_readback_max`). `security.mdg_cycle_c23_evidence_v1(cycle)` gives the four with counts, pass and failing rows. The cycle guard (`security.mdg_cycle_guard_evidence_v1`) is reported apart. Spec `cf-247-s1623-cycle-a-readiness-evidence-contract`.
- **Changing a proposal (s1639, C64).** `select security.mdg_cycle_proposal_set_v1('cycle-a', '<university id>', <version>, true, '<reason>')` (Platform Admin only; a qualified or active version; each change logged in `pipeline.mdg_cycle_proposal_changes`). Binding path for each university: draft copy of the active mapping, a fields_v1 job pinned to the intended build on its pilot evidence, qualify the draft, activate it, then set the proposal to the new version. Spec `cf-247-s1639-cycle-proposal-set-contract`.
