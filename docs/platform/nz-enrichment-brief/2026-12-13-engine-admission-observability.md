# Engine admission evidence and diagnostic logs

PC-OD3-20261213-08 · 13 Dec 2026 AEDT · SS-Programme-Control · RM0 ENG-PC-20261213-2126-ENGINE-OBSERVABILITY-RM0

**Decision in force.** Every engine release must show improved admission on comparable eligible work, explain outstanding cases and rerun the tests for prior failures. A signed-in operator must be able to find the relevant events and logs without composing SQL. Apply [F-OPS.07](../STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) within existing checks and [Master Plan §3b](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). [DR-19](../AGENT-OPERATING-MODEL.md#engine-release-evidence) governs ownership.

**Delivery is open.** This is a programme decision and a reference test. No new Pilot branch, automation, database, configuration, log sink or production verification is implied. S1-Build owns a single proposed generic change, **Engine-AdmissionObservability**, subject to the [S1 mandate](../globaled-pim/v7.2/coord-s1/MANDATE.md) and [Pilot rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md). COORD-S1 verifies it independently. Keep university-specific mappings, source qualification and container configuration in UniFinder. No provider branches, new schedule, budget changes or bypass of protected controls.

## What operators can use today

Open [Coverage & completeness → Courses](https://coursefinder-pilot.techm.workers.dev/#coverage) and follow the [shared check with source links](../globaled-pim/v7.2/coord-s1/2026-12-13/ADMISSION-CHECK.md). Compare two fresh snapshots of identical scope. Read the last closed hour in Processing bottlenecks → Details separately. Use Courses → Evidence and history, Queues & yield, scheduled jobs and operations for specific exceptions. Report the as-of time and missing signals. Do not re-read an unchanged page to answer a history question.

- [COORD-S1's signed-in check](https://github.com/msinghbs-ai/coursefinder-admin/blob/e33ef3bcd3505246881c415b23c968f586f8e5e8/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) at 21:31:55 AEDT recorded AU international 2027, 12,065 courses, 4,868 complete, change 0, 2,766 one short. The 20:00–21:00 activity panel recorded 1,748 checks and 80 course-field admissions, including corrections, across four fields. The windows and units differ. Neither reconciles the other.
- [Pilot #2243](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2243) already exposes coverage and hourly summaries. The current activity report omits unresolved course IDs and other write services. D74 batch start, proof age and a row's last update cannot establish commit time. Reader callbacks and Worker observability alone do not establish event retention or an admission. Treat unverified coverage, time and access as unknown.
- If a specific question is still unanswered, use one authorised, bounded trace of the key and time range. Record what the screen lacked and add it to the existing shared diagnostics. No routine SQL polling, per-university investigations, duplicate proofs or new dashboard.

## One trace from capture to consumer

Extend the existing `admin_course_delivery_v1` read path and course history. Inventory available events, job logs and receipts before adding missing fields. Provide one filtered exception list with a linked timeline and redacted JSON/CSV export. Allow lookup by release/build, job, trace, course, field, reason, stage, source, writer and time. It must also work when a course has not been resolved.

| Operator question | Evidence to show |
|---|---|
| What was captured, prepared and proved? | Original capture, reader result and proof times, evidence ID/hash, configuration digest and actual reader build, edition, audience, term, campus and position as applicable. Show reused proof separately from new work. |
| What was offered and how long did it wait? | Trace ID before a course is known, immutable queued identity, resolved identity, job, attempt, claim and offer times, eligibility, previous value state, queue age, last heartbeat and next action. Preserve the same trace across retries and changed evidence as a linked new revision. |
| What did the writer do? | Decision time, actual writer (main, bulk, audited or other), trigger path including fast path, exact outcome, reason, receipt and retained change. Keep proof, receipt time, verified commit time and readback time distinct. Match the full identity at write time. A transaction that rolls back has no committed gain. |
| Why is it still incomplete? | First confirmed blocked transition, stable reason, human explanation, count, oldest age, representative trace, responsible owner, retry condition and time if scheduled. Separate legitimate policy holds, unchanged values, identity conflict, missing offer, unfinished work, failures and telemetry gaps. |
| Who can see it? | Separate Website and Zoho projection, HTTP and rendered checks where applicable, timestamp and parity for the same value. Mark inaccessible or untested layers unknown. Route publication mismatches to their owner without rewriting the source. |

**Persistence and failure semantics.** Reuse durable records and stable correlation IDs across container exits and deployments. Collect terminal failure, timeout or rollback through the caller or existing independent run log so a rollback cannot erase the only evidence. Keep commit evidence coupled to the authoritative transaction. A missing callback is unknown until the existing job history confirms the outcome. Handle delayed, out-of-order and duplicate events idempotently. Keep separate attempt histories, one retained effect per change and one current field per business key. Report the collection watermark, event lag, expected versus observed counts, dropped events and oldest searchable time. Identify stale, partial, expired and permission-limited results explicitly.

**Cost, access and retention.** Keep normal writes independent of dashboard availability. Use bounded indexed lookups and pagination, reuse recorded outcomes and avoid full scans or a new copy of page bodies. On telemetry failure keep independent evidence of the gap and reconcile the affected interval once. Do not block admissions or retry the underlying write to generate logs. Use current role checks server-side for search, detail and export. Redact secrets, raw pages, personal data and request payloads. Verify and publish the actual retention period, retrieval after restart and expiry behaviour. Until verified report the period as unknown. Keep redacted regression evidence in the existing release record. No credentials or unrestricted operational logs in GitHub.

## Reproductions for S1-Build

| Input from the existing records | Required result |
|---|---|
| [UQ 079383E](https://github.com/msinghbs-ai/coursefinder-admin/blob/be2b73c68597977108cf0fb59f63fbfe01d8cc12/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md), 20:43:01 AEDT, bulk receipt 5272, unchanged row update time | Find the correct bulk receipt and retained fee. One newly filled fee and one newly complete course. Use the recorded receipt time as such. Never infer a commit timestamp from a batch or an unrelated update. |
| [27 link refreshes](https://github.com/msinghbs-ai/coursefinder-admin/pull/2053#issuecomment-7669948594) on already linked courses | Preserve paired history events. Zero net new links from these refreshes. |
| [Southern Cross 110587H items 333–335 and Torrens 113062B items 425–427](https://github.com/msinghbs-ai/coursefinder-admin/blob/6d2d4251f78ffe1bfd601d58061a60c8a9f8d446/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) | Show the queued and first-printed sibling IDs side by side, the selection stage, sibling decision and original `NO_ROW_OFFERED`. Never transfer the sibling's receipt. The lane identified 51 affected course-fields, 145 dates and 23 potential completions. These are candidates pending validation. No blanket credit by page. |
| Same record, SAE 113154J items 1218–1220 and separate award blocks | Preserve the genuine calendar hold. Ambiguous or wrong-block evidence cannot pass. Reader configuration goes to UniFinder. Shared identity selection goes to S1-Build for reproduction, with no admission-rule change authorised here. |
| [Pilot #2242](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2242) with mixed and reversed positions, fees and English alongside large intake jobs | Only the reached position gets its own outcome. Unreached positions are visible, no false settlement or starvation, no repeated proving of unchanged evidence. Include backoff, cut-off, changed evidence and replay. |
| Timeout, restart, rollback and late callback | Retrieve the same trace after restart with one outcome. No phantom receipt. Surface unresolved attempts, elapsed time and safe recovery. Verify an earlier build remains searchable within retention. |
| Unknown course, stale feed, unavailable log or denied user | Unknown identity remains countable. Identify incomplete coverage. An authorised user can see the gap. A lower role cannot retrieve details via a direct request or export. Do not convert a missing feed to zero. |
| Committed change, projection visible, HTTP not checked or a consumer differs | Preserve the canonical result. Unverified access is pending and a confirmed mismatch fails consumer verification. Do not claim end-to-end parity from a database function. |

## How to measure and decide

1. Before implementation freeze an independent manifest of originally missing eligible keys and held controls. Record baseline release, candidate SHA, rule/configuration/evidence digests, effective controls, resources, window and sample size. Hash the common workload and budget separately from the build under test. Include unresolved work independently of the writer's selections to detect dropped rows. Keep the eligibility definition fixed.
2. Count **distinct initially missing retained keys** at the fixed deadline, or time to retain the entire same set. Choose the measure before running the comparison. Count corrections, holds, no-ops, still waiting, unexplained items, withdrawals and gross newly complete, lost and net complete courses separately. A completion in this AU measure requires a link, qualifying 2027 tuition and a dated 2027 start. Multiple terms and attempts can fill one gap once. Reconcile opening stock + additions − losses against closing stock, disclosing scope changes.
3. Report admissions/hour using the stated elapsed interval, rechecks, repeat proofs, oldest eligible age, proof-to-commit median and p95 with matched n and unmatched n, by field and route. Use the same clock and exact work identity. Flag negative intervals. Separate fresh proofs from reuse. Missing or untrusted timestamps stay null. Test guard preservation with held controls, bounded overhead with logging enabled, no new duplicate processing and explicit reconciliation of incomplete traces.
4. Before merge use the existing Pilot suite and CI on the actual candidate. Demonstrate working and failing traces, repeat fixed faults, and authenticate operator and restricted-user views. After deployment get evidence from two consecutive unattended productive cycles and a comparable baseline, with release identity, report freshness, unchanged safeguards and independent consumer checks. Do not manufacture writes or hold unrelated work waiting for the sample.
5. For each unresolved class return count, first failed stage, reason, representative redacted trace, age, owner, next action and retry trigger. Include the simpler implementation or repeated work removed. Route one generic correction to engineering under the appropriate authority. Keep per-university work in configuration. Use the current generated test register process and the existing incident register. A previous failure that recurs reopens the same issue.

### Example of one exported event

Synthetic example for the report adapter. The logged event ID is stable on redelivery. A retry gets a new attempt. The trace connects structured events to safe diagnostic logs. The event alone cannot establish a new admission.

```json
{"at":"2026-12-13T10:00:04Z","trace":"sample-17","event":"sample-17.4","job":"sample-job","attempt":1,"release":"sample-build","reader":"sample-reader","rules":"rules-digest","evidence":"evidence-digest","scope":{"provider":"P","queued":"A","resolved":"B","field":"intake","year":2027,"position":2,"audience":"international","term":"T1","campus":"C"},"stage":"offer","outcome":"not_offered","reason":"NO_ROW_OFFERED","owner":"S1-Build","next":"Check where course A resolved to B","trigger":"Identity reconciled and eligibility rechecked","path":"fast","writer":null,"receipt":null,"committedAt":null,"logRef":"sample-job/attempt-1/4"}
```

### Reference check for the release report

This is an offline QA example in a record, not a running CI check. S1-Build should bind the existing tests and signed-in exports to these decisions. The adapter must validate the source evidence first. Derive each control from retained readback, actual tests or independent inspection. Never accept a self-declared flag as proof. For verified success use true, confirmed failure false and missing evidence null. `diagnostics` includes event completeness, correct access, persistence and log retrieval. `receipts` covers exact identity, transaction outcome and idempotency. `explained` covers all outstanding classes. `liveImprovement` is the separate, matched production comparison. Two productive cycles alone cannot establish it.

<details>
<summary>Reference calculation and repeatable synthetic test cases</summary>

The sample uses artificial field keys and a 120-second comparison window. This is not a runtime setting. An eligible manifest is independent of the keys the writer selected. Each case applies its patch to the original sample. Paste the single block into an isolated JavaScript test runner with no network or credentials.

```js
function admissionCheck(x) {
  // Cross-check the aggregate report. The pinned evidence and independent readback are still required.
  const fail = reason => ({status:'FAIL', reason})
  const wait = reason => ({status:'PENDING', reason})
  const n = v => Number.isSafeInteger(v) && v >= 0
  const id = v => typeof v === 'string' && v.trim().length > 0
  const list = a => Array.isArray(a) && a.every(id) && new Set(a).size === a.length
  const controls = ['diagnostics','receipts','safeguards','regressions','consumers','noLoss','explained']
  const broken = controls.find(k => x[k] === false)
  if (broken) return fail(broken)
  const unverified = controls.find(k => x[k] !== true)
  if (unverified) return wait(unverified)
  const {before:b, after:a} = x
  if (!b || !a || !id(b.workload) || b.workload !== a.workload ||
      !n(b.budgetMs) || !b.budgetMs || b.budgetMs !== a.budgetMs) return wait('comparison')
  if (!list(x.eligible) || !['count','time'].includes(x.objective)) return wait('manifest')
  const eligible = new Set(x.eligible)
  for (const run of [b,a]) {
    if (!Array.isArray(run.keys) || !n(run.elapsedMs) || !run.elapsedMs) return wait('timing or retained keys')
    if (!list(run.keys) || run.keys.some(k => !eligible.has(k))) return fail('invalid credit')
    if (run.elapsedMs > run.budgetMs) return fail('over budget')
  }
  if (!x.eligible.length) return wait('no eligible input')
  const retained = new Set(a.keys)
  if (b.keys.some(k => !retained.has(k))) return fail('lost key')
  if (x.objective === 'count') {
    if (a.elapsedMs !== a.budgetMs || b.elapsedMs !== b.budgetMs) return wait('unequal windows')
    if (a.keys.length <= b.keys.length) return fail('no gain')
  } else {
    if (b.keys.length !== eligible.size || a.keys.length !== eligible.size) return wait('incomplete timed set')
    if (a.elapsedMs >= b.elapsedMs) return fail('no speed gain')
  }
  if (x.liveImprovement === false) return fail('live comparison')
  if (x.liveImprovement !== true || !n(x.consecutiveCycles) || x.consecutiveCycles < 2)
    return wait('production evidence')
  return {status:'PASS', gained:a.keys.length-b.keys.length, savedMs:b.elapsedMs-a.elapsedMs}
}

const fixture = {
  "objective": "count",
  "eligible": [
    "A",
    "B"
  ],
  "before": {
    "workload": "same-fixture",
    "budgetMs": 120000,
    "elapsedMs": 120000,
    "keys": [
      "A"
    ]
  },
  "after": {
    "workload": "same-fixture",
    "budgetMs": 120000,
    "elapsedMs": 120000,
    "keys": [
      "A",
      "B"
    ]
  },
  "diagnostics": true,
  "receipts": true,
  "safeguards": true,
  "regressions": true,
  "consumers": true,
  "noLoss": true,
  "explained": true,
  "liveImprovement": true,
  "consecutiveCycles": 2
}
const cases = [
  ["Control",{},"PASS"],
  ["More receipts, same coverage",{"after":{"keys":["A"]}},"FAIL"],
  ["Different cohort",{"after":{"workload":"other"}},"PENDING"],
  ["No eligible input",{"eligible":[],"before":{"keys":[]},"after":{"keys":[]}},"PENDING"],
  ["Duplicate",{"after":{"keys":["A","A"]}},"FAIL"],
  ["Outside manifest",{"after":{"keys":["A","C"]}},"FAIL"],
  ["Missing the prior course",{"after":{"keys":["B"]}},"FAIL"],
  ["No decision and no reason",{"explained":false},"FAIL"],
  ["Wrong sibling receipt",{"receipts":false},"FAIL"],
  ["Held item admitted",{"safeguards":false},"FAIL"],
  ["Repeat of fixed fault",{"regressions":false},"FAIL"],
  ["Consumer differs",{"consumers":false},"FAIL"],
  ["Consumer unseen",{"consumers":null},"PENDING"],
  ["Missing log",{"diagnostics":false},"FAIL"],
  ["Log unauthorised for verifier",{"diagnostics":null},"PENDING"],
  ["One productive cycle",{"consecutiveCycles":1},"PENDING"],
  ["Only measured in CI",{"liveImprovement":null,"consecutiveCycles":0},"PENDING"],
  ["No live improvement",{"liveImprovement":false},"FAIL"],
  ["Confirmed loss",{"noLoss":false},"FAIL"],
  ["Unknown time",{"after":{"elapsedMs":null}},"PENDING"],
  ["Unequal count windows",{"after":{"elapsedMs":62000}},"PENDING"],
  ["Time improvement",{"objective":"time","before":{"keys":["A","B"]},"after":{"elapsedMs":85000}},"PASS"],
  ["Time incomplete baseline",{"objective":"time","after":{"elapsedMs":85000}},"PENDING"],
  ["No time improvement",{"objective":"time","before":{"keys":["A","B"]}},"FAIL"],
  ["Missing benchmark",{"before":{"workload":""}},"PENDING"],
  ["Over budget",{"after":{"elapsedMs":120001}},"FAIL"],
  ["Write without input",{"eligible":[],"before":{"keys":[]}},"FAIL"],
  ["Retained counts without receipts",{"receipts":null},"PENDING"]
]
const results = cases.map(([name,patch,expected]) => {
  const x = {...fixture,...patch,
    before:{...fixture.before,...patch.before},
    after:{...fixture.after,...patch.after}}
  const r = admissionCheck(x)
  if (r.status !== expected) throw Error(name + ' got ' + r.status + ' expected ' + expected)
  return {name,...r}
})
console.table(results)
```

</details>

**Independent QA.** The control and equal-work time improvement passed. Fifteen adverse examples failed as expected and eleven inconclusive examples remained pending. All 28 expected decisions matched in local JavaScript. These tests verify the comparison logic only. They do not certify a release, actual log retention or any live gain.

## Return route

Reply with PC-OD3-20261213-08 through the [S1-Build outbox](../globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) and [COORD-S1 outbox](../globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) respectively. Read the [Programme Control dispatch](../globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) on main. COORD-S1 alone updates the [incident register](../globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md). Reuse the existing monitoring cadence. Include the signed-in route, deployed build, CD and test evidence, retention limit, first failure, owner, previous fixes retested, unresolved cases and actual production outcome. Name any unverified element explicitly. No repeat human engagement entry for this transfer.
