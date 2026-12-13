Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: RM0 · PC-AER-20261214-01 · Show which international entry requirements are usable and explain missing results.

# Can a student find the academic entry rule for this course?

**Australia · International · 2027 · 14 December 2026, Sydney time (AEDT)**

[Check all 53 providers](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a6323c381525066269d5eb8f8afe45eed288a41/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-COVERAGE-PC.csv) · [Inspect the test inputs](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a6323c381525066269d5eb8f8afe45eed288a41/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-ROUTE-CASES-PC.json) · [Existing Coverage screen](https://coursefinder-pilot.techm.workers.dev/#coverage) · [Provider entry matrix](https://coursefinder-pilot.techm.workers.dev/#entry-requirements)

**Start with the 809 courses where academic entry is the only missing field.** The export shows a provider outcome for 646. A provider outcome can be unrelated to the student's qualification. The other 163 have no reported provider signal. Neither group is a count of admissions ready to write. An applicant needs a rule that applies to the exact course, qualification and intake context. A country flag answers a different question.

## 07:01:47 provider report

| AU International 2027 | Courses | Active course entry | Missing course entry | Only entry missing | Of those, with signal | Without signal | All seven filled |
|---|---:|---:|---:|---:|---:|---:|---:|
| 45 universities | 11,785 | 5,397 | 6,388 | 808 | 646 | 162 | 2,712 |
| 8 university colleges | 280 | 141 | 139 | 1 | 0 | 1 | 12 |
| **Total** | **12,065** | **5,538** | **6,527** | **809** | **646** | **163** | **2,724** |

Of 6,527 missing course entries, 5,143 have a provider signal and 1,384 do not. In the [CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a6323c381525066269d5eb8f8afe45eed288a41/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-COVERAGE-PC.csv), filter **only_AER_with_signal** to check applicability first at Macquarie (100), Wollongong (80) and Griffith (67). Filter **only_AER_no_signal** to check stored source coverage and binding first at Newcastle (71), Murdoch (26) and UniSQ (22). A zero in either *only* column can mask courses with several gaps. CQU has 52 missing course entries, CSU 63. All 115 have a provider signal. Neither provider has any all-seven completions. Include both in the first loss and qualification review.

The export does not give course × country × qualification counts. **Current Nursing, Diploma, Accounting, India, Nepal and global results are unknown.** They cannot be recovered by distributing totals across titles. An entry that is usable via an applicable central rule can still lack a course-level row. Keep the current [seven-field definition](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/src/ui-v1/StudySearchCoverage/panels.jsx) and [export columns](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/src/ui-v1/StudySearchCoverage/coverage.js) intact.

**Reconciliation.** I checked all 53 IDs, scopes, denominators and matching fields against the [normalised close](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-CLOSE-PC.csv). COORD-S1 supplied the [closing report](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-OVERNIGHT-CLOSE.csv) with SHA-256 `6c83b276d39c028f974ded3f1d9cb19a468b4cab2932171d95fb971055b514f2`. The signed-in Coverage refresh was incomplete. These are independently reconciled reported counts, with no fresh live recount. Checks per provider included the seven missing-field totals, sums of last gaps and the signal subsets. Missing course entry equals courses less course entry. Missing without signal subtracts only signals within that same missing set.

Since the [21:59:41 opening](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) the course-entry count was unchanged. Seven-field completions rose 2,721 → 2,724. Priority links, tuition and dated starts changed by 0, +5 and 0. All five tuition gains were at Canberra. Seven-field fees reached 6,231 versus 6,230 priority tuition. No country recovery can be inferred from these changes. Individual losses cannot be ruled out by flat totals.

## Why entries appear to be missing

| Observation | What it establishes | Next test |
|---|---|---|
| CQU in the supplied image has both country flags but 56 of 106 courses without entry | A provider flag cannot certify all its courses. | Display the exact qualification, level, override and state on each course. |
| CQU, Nepal in the signed-in matrix | Two active undergraduate rows include a Higher Secondary Education Board / National Examinations Board route and a three-year proficiency certificate route. A Diploma row is withdrawn. | Keep the Diploma route closed. Verify each course against its own award level and any exception. |
| Charles Sturt, Nepal | Three visible undergraduate rows await Layer 4, including the Higher Secondary Education Certificate route. Six visible rows were superseded. | Distinguish review from extraction failure. Verify the decision chain before treating anything as restored. |
| Adelaide University, India | Active certificate rows had no displayed level. Undergraduate Class 12 proposals were waiting in Layer 4. | Require a supported level and board. Keep CBSE, CISCE and individual State Boards distinct. |
| [ACAP Professional Accounting](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/globaled-pim/v7.2/telemetry/ac672bf2-086b-4d9f-8aa6-6f3057f58a51.json) | On 9 Dec the Graduate Certificate, Graduate Diploma and Master had no proven page in a recorded matching test. | First check exact course binding and compare the central rule independently. Treat current status as unknown. |
| [Avondale Bachelor of Nursing](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/globaled-pim/v7.2/telemetry/fd815678-46ec-49f1-bcc4-ac9b5880d76c.json) | The 9 Dec record identified a stored page with no fee printed. It makes no course-specific academic entry finding. | Give each field a separate result. Verify nursing prerequisites and English separately. |
| [Federation and VU evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-READER-HANDOVER.md) | Federation 085622M has an Alternative pathways heading and unresolved EQ4 / DEQ4 identity. VU's bound Sydney copy names 113431D instead of 0101340. | Hold both. Check the exact course, campus, audience and applicable clause before counting a central or course result. |

**Independent screen check, 07:20–07:21 AEDT.** Signed-in Admin, Provider entry matrix, all destinations and statuses. Only the first displayed page of 50 per selection was inspected. Totals shown were 308 Nepal and 1,828 India **records** across destinations and states. They cannot serve as the AU course denominator. Original Nepal selection restored. This was a read of visible rows only. Viewport, exact identity of all lost rows, original cut-off and consumer visibility remain unverified. No student or account data retained.

### Screenshot baseline

The supplied image has no measurement time. These 13 fully visible rows total 1,070 courses, 528 with entry and 542 without. The partly obscured row is excluded. The image combines course and central sources. Its banner reports **87 missing country entries across 15 universities**, including 17 shown at CSU. The 87 are country entries. The image gives no affected course count and no list of specific lost countries.

| Provider | Courses | With entry | No entry | Countries | India | Nepal | Lost |
|---|---:|---:|---:|---:|---|---|---:|
| University of the Sunshine Coast | 148 | 79 | 69 | 0 | No | No | 0 |
| The University of Notre Dame Australia | 131 | 68 | 63 | 22 | No | No | 0 |
| University of New England | 130 | 84 | 46 | 0 | No | No | 0 |
| James Cook University | 128 | 74 | 54 | 0 | No | No | 0 |
| Central Queensland University | 106 | 50 | 56 | 47 | Yes | Yes | 0 |
| Alphacrucis College | 87 | 56 | 31 | 0 | No | No | 0 |
| Charles Sturt University | 67 | 4 | 63 | 2 | No | No | 17 |
| University of Southern Queensland | 65 | 26 | 39 | 0 | No | No | 0 |
| SAE University College | 57 | 31 | 26 | 0 | No | No | 0 |
| Excelsia University College | 49 | 30 | 19 | 0 | No | No | 0 |
| Australian University College of Divinity | 41 | 0 | 41 | 0 | No | No | 0 |
| Victoria University (Sydney and Brisbane) | 32 | 20 | 12 | 0 | No | No | 0 |
| Australian University of Theology | 29 | 6 | 23 | 0 | No | No | 0 |

**First recovery check.** [Pilot #2090](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2090) describes 177 older proposals returned to review. That unit and scope cannot clear the 87, and CSU is absent from its provider list. The [existing re-read safeguard](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/tests/uat/cf-247-s1776-reread-keeps-missing-countries-contract.spec.mjs) covers missing countries. Test the harder case of losing one Diploma or board while an undergraduate row for the same country survives. It is an open regression test, with no conclusion about the current engine.

COORD-S1 should reconcile the banner from existing histories by provider, source, education country, qualification, award level, campus, course or programme scope and edition. Compare old and current evidence hashes, status, timestamps, decision and replacement ID. Return distinct providers, provider-country pairs, requirement rows and affected registrations separately. Split valid replacement, intentional withdrawal, pending review, unexplained disappearance and history unavailable. If the captured cohort cannot be reconstructed, state that limitation and establish a dated baseline from the next authorised report. Never convert the difference between unrelated totals into lost rows.

## Dashboard requested from Claude COORD-S1

Extend **Coverage & completeness** with an **Entry by qualification** drill-down. Reuse the existing entry matrix, course evidence, global qualification display and review links. Avoid a second set of counters maintained separately. All work is under [F-AER.03, .05, .06, .08 and F-OPS.07](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/STUDYSEARCH-FEATURE-ACCEPTANCE.md). This records a proposed change only.

1. **Pick a student scenario.** Default to AU International 2027. Include all 53 providers, with the ability to separate the two provider types. Select one or more providers, subject, award, campus, course or registration. Offer India, Nepal and every other education system plus global routes. Keep education country distinct from nationality and destination. Start with Nursing, Diploma and Accounting as an inclusive union. Keep all other courses searchable. Show the scope, time, source and exclusions on every export.
2. **Show the actual denominator.** Use unique active international registrations in the selected scope, with campus and offering options below. A Diploma of Nursing appears in both tabs and once in the union. Show Diploma, Advanced Diploma and Graduate Diploma separately. Include Accounting, Accountancy and Professional Accounting. Use catalogue classifications where proved, expose title-only matches and flag ambiguous classifications. Keep the [original F1–F3 set](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/TEST-CASES.md) reproducible. On 9 Dec at 17:50 it covered 134 courses at five providers, 66 India, 56 Nepal and 28 passing all five checks. Accounting was outside that title selector. Show the expanded cohort separately.
3. **Answer the question for each course.** Display provider, registration, award, campus, official link, dated starts, tuition, description, academic, English and scholarship flag. Show seven-field completion, priority three and selected-route readiness independently. A scholarship flag does not establish an award. Provide side-by-side India, Nepal and global coverage with applicable, pending, unavailable, unresolved and unknown counts. Show separate totals for any supported route and every required route, with missing variants listed. A positive route describes documented requirements, never an offer of admission.
4. **Open a cell to see why.** Show both course and central evidence with source link, stored evidence ID/hash, page/table location, short redacted quote, edition, audience, exact matching keys, minimum, scale, subjects, exception, status, last checked time, first failed stage, owner, next action and review or receipt link. Keep a visible distinction between source found, read, bound, applicable, proposed, accepted, retained and visible to students. Explicit course restrictions control where evidenced. Hold unresolved conflicts. Never discard additional nursing prerequisites when applying a general academic minimum.
5. **Filter the gaps.** Include only AER missing, more than one field missing, stored evidence unused, unresolved identity, lost since previous snapshot, awaiting Layer 4, unavailable pathway, unassigned, oldest eligible and consumer mismatch. Show no published minimum separately. For incomplete, stale or restricted reads, label the missing scope unknown and retain the last good timestamp. In this view, cards, filtered table and downloadable rows must reconcile at a fixed cut-off, including pagination ties and duplicate rows.
6. **Show movement.** For the same keys, show gains, losses, corrections, unchanged and cohort changes. A central resolution can improve student coverage without adding a course row. Display those changes separately. For each release show old and new build, evidence, attempts, writer receipt and both consumer outcomes. Do not mix checks in a closed hour with net retained fields.

### Cases that must pass before credit

| Scenario | Expected result | Negative control |
|---|---|---|
| Nursing in India | Use the applicable board and published scale, include subject prerequisites, English and professional restrictions separately. | A CBSE mark must not satisfy an ISC or State Board requirement. No generic threshold from an indicative rank. |
| Diploma of Nursing in Nepal | Match the published Diploma route for the correct NEB or older certificate, year and scale. | A bachelor's rule, superseded row, unrelated certificate or withdrawn Diploma cannot fill the cell. |
| Accounting in India or Nepal | Keep undergraduate, Graduate Certificate, Graduate Diploma and Master routes distinct. Show required prior study. | An undergraduate entry table cannot supply postgraduate admission. A related course mentioning a code is insufficient. |
| Graduate Diploma with an explicit worldwide course requirement | A documented bachelor degree or equivalent for all countries counts in both F1 country checks, once per course, labelled common requirement. | No invented national board rows. Introductory text, work experience alone, English alone and fee listings do not qualify. |
| Global education | Show IB, Cambridge, Pearson and AP where recorded. Show applicable, listed, unconfirmed and excluded, with reasons and any subject minima. Preserve [global display rules](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/src/GlobalQualifications.jsx) and [recorded scope](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/tests/uat/cf-247-s1803-global-qualifications-contract.spec.mjs). | Never equate an Indian IB student with a national-board student or infer Nepal from an India-only statement. An unknown or proposed route remains visible without credit. |
| Published exception | An explicit [pathway exclusion](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/tests/uat/cf-247-s1847-entry-pathway-not-offered-contract.spec.mjs) closes that route only. Keep the 19 older not-offered reviews and CSU 107934J distinct until a decision. | CSU 117253G, 117250K and 107739A have evidence of offering from the fee list. It cannot establish an entry rule. No silent denominator reduction. |
| Failed or partial re-read | Preserve the last valid decision and its provenance. A missing proposal stays reviewable. Track intentional withdrawals separately. Show a lost qualification even where country count and net totals stay flat. | No blanket reactivation, loss of a sibling route, duplicate on retry, lock override or automatic Layer 4 approval. |
| Matching and publication | Link exact retained values to the course and applicable route. Test [board columns 13 and 14](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-COUNTRY-CONTROLS-PC.json) and the [two held identities](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-READER-INTEGRATION.json). | A column heading alone supplies no grade. No credit to a sibling, failed write, another receipt, stale build, rollback or unverified consumer. |

## Ownership and acceptance

- **COORD-S1** owns the first reconciliation for the CSU 17 and CQU Diploma, then the cohort comparison and the dated F1–F3 refresh. Return a redacted row for each failure class, the first failed stage, the applicable source or missing evidence, confirmed owner, next authorised action and remaining unknowns. Cross-reference PC-AER-20261214-01 in the [COORD-S1 outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). Record unclaimed work explicitly.
- **UniFinder via COORD-S1** owns university-specific binding, heading and matrix configuration suggestions. Verify ownership first. Use the existing [country controls](https://github.com/msinghbs-ai/coursefinder-admin/blob/800fdea041d10a1e77c5ea42fece2818893005d4/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-COUNTRY-CONTROLS-PC.json) and [board split tests](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/tests/uat/cf-247-s1836-aer-split-skip-contract.spec.mjs). Route pending evidence to the existing Layer 4 decision owner. Do not resubmit withdrawn, rejected or protected entries.
- **S1-Build via COORD-S1** owns generic data loss, matching or presentation defects. First reproduce a same-country qualification loss in isolation with the controls below. Keep the display change separate from any actual reader or persistence fault. Proposed UI name `UI-EntryCoverageByQualification` requires written named approval in S1-Build under [Rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/CLAUDE.md) before any Pilot branch. No approval or deployment is recorded here.
- **Programme Control** verifies the same registration and route keys before and after, exact receipt, retained value, decision and authenticated Website and Zoho results or explicit unknown. Recheck all known failures. For engine work apply [F-OPS.07](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/STUDYSEARCH-FEATURE-ACCEPTANCE.md) and [release evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/6397369709f8bd2c5919444602776e267ae8d70c/docs/platform/nz-enrichment-brief/2026-12-13-engine-admission-observability.md) on equal eligible keys and resources. Require gain or faster delivery of the same correct keys, throughput, matched n and proof-to-commit p50/p95, backlog age, no-ops, retries, timeouts, stalled claims, build and two consecutive productive unattended cycles. Entry recovery and live dashboard acceptance remain **pending**. Current eligible count, gains, losses and spend attributable to this work are unknown.

### Reproducible offline checks

**57 of 57 passed** against the proposed display and counting logic. There were 41 route cases, nine cohort cases, one union check and six transition checks. They test the definitions only. The signed-in service and production data were not exercised by these tests. Load the [fixture](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a6323c381525066269d5eb8f8afe45eed288a41/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-ROUTE-CASES-PC.json) as `data` and run `check(data)`. Synthetic cases assume validated source facts. An applicable global scope is expanded only where explicit evidence allows it. For the loss test, compare already validated, complete snapshots and test changes to a value separately from key presence. A missing snapshot yields unknown.

```js
function classify(base, change) {
  const x = { ...base, ...change }
  if (x.available !== true) return 'unknown'
  if (x.offering === 'excluded') return 'out_of_scope'
  if (x.offering === 'pending') return 'retain_for_review'
  if (x.identity !== 'exact' || x.version !== 'current') return 'identity_hold'
  if (x.state !== 'active') return x.state === 'proposed' ? 'review' : 'no_active_proof'
  if (x.conflict !== false) return 'resolve_conflict'
  if (x.audience !== 'international' || x.edition !== 2027 ||
      x.target !== x.level || x.campus !== true) return 'scope_hold'
  if (x.requirement === 'pathway_unavailable') return 'route_unavailable'
  if (x.requirement === 'no_published_minimum') return 'documented_only'
  if (!['grade','qualification'].includes(x.requirement) ||
      x.completeProof !== true) return 'insufficient_evidence'
  if (x.kind === 'common') return x.allCountries === true &&
    x.source === 'course' && x.level === 'graduate_diploma' &&
    x.requirement === 'qualification' ? 'common_rule' : 'common_unproved'
  if (x.country !== x.selected || x.qualification !== x.requested) return 'other_route'
  if (x.applies !== 'yes') return 'applicability_unproved'
  return x.kind === 'global' ? 'global_route' :
    x.kind === 'national' ? 'national_route' : 'unknown'
}

function tags(title, award = '') {
  return [ /\bnurs/i.test(title) && 'Nursing',
    /\bdiploma\b/i.test(title + ' ' + award) && 'Diploma',
    /\b(accounting|accountancy)\b/i.test(title) && 'Accounting' ].filter(Boolean)
}

function compare(previous, current) {
  const key = row => JSON.stringify(row.slice(0, -1))
  const covered = rows => new Set(rows.filter(r => r.at(-1) === 'active').map(key))
  if (!Array.isArray(previous) || !Array.isArray(current)) return null
  const a = covered(previous), b = covered(current)
  const lost = [...a].filter(k => !b.has(k))
  const gained = [...b].filter(k => !a.has(k))
  return [lost.length, gained.length, b.size - a.size]
}

function check(data) {
  let passed = 0
  function same(name, got, want) {
    if (JSON.stringify(got) !== JSON.stringify(want)) throw Error(name)
    passed++
  }
  for (const t of data.tests) same(t.name, classify(data.base, t.change), t.expected)
  const unique = new Set()
  for (const [title, level, expected] of data.cohorts) {
    const groups = tags(title, level)
    same(title, groups, expected)
    if (groups.length) unique.add(title)
  }
  same('synthetic cohort union', unique.size, 7)
  for (const [label, before, after, expected] of data.transitions)
    same(label, compare(before, after), expected)
  return passed
}
```

[Master Plan §3b](https://github.com/msinghbs-ai/coursefinder-admin/blob/4c44374f753e898f06dfa96710a5c4fa4f20143f/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026) applies to downstream work. RM0 human direction ENG-PC-20261214-0716-AER-QUALIFICATIONS-RM0 is logged once by Programme Control. No SQL, database query, manual RPC, new capture, page re-read, production, Pilot or settings action, timer, spend or approval follows from this record.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Follow Master Plan §3b. Reconcile the country losses, extend the existing F1–F3 review and identify the first failed stage for each student scenario under PC-AER-20261214-01.  
Return response to: SS-Programme-Control through COORD-S1's GitHub outbox  
Finished: 14 Dec 2026, 07:30 AEDT
