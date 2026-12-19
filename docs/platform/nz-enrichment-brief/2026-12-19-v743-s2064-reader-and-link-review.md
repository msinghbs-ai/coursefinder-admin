# v7.4.3 independent review of academic entry tables and course link replacement

19 December 2026 · PR check at 15:54 AEDT · AU53-36 · F-AER / F-OPS.07 · RM0 · Codex support review

**Two synthetic cases still lose a score and report a complete read.** The original duplicate-column case now holds correctly. Keep the affected board layouts out of qualification until the extra cases are resolved on the intended reader build. No live data loss is established by these tests.

[S1-Build's 15:44 update](https://github.com/msinghbs-ai/coursefinder-admin/blob/c4ee90d224f6b8fd0f78174ca02a47c9fbd4f7cd/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L18022) puts official link replacement next, then course sections with a month only, then the provider fee minimum. [Programme Control's sequencing](https://github.com/msinghbs-ai/coursefinder-admin/pull/3844) and the [review of link proof](https://github.com/msinghbs-ai/coursefinder-admin/pull/3849) are merged Admin records only. S1-Build remains the sole Pilot writer and release owner under [Master Plan §3b](https://github.com/msinghbs-ai/coursefinder-admin/blob/c4ee90d224f6b8fd0f78174ca02a47c9fbd4f7cd/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).

## Current correction

[msinghbs-ai/Coursefinder-Pilot #2369](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2369) was open with CI running at 15:54 AEDT. Compared [base](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/51647f883fbd0ca38b3147e7d07c16fbcd5adfb6) and [candidate](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f). The engine change covers the English selector and ambiguous academic entry tables. [msinghbs-ai/coursefinder-admin #3851](https://github.com/msinghbs-ai/coursefinder-admin/pull/3851) merged the release record only.

- The [database test](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50445020691) passed and rolled back. Checked that its [probe](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7b7642c7f20aee6937b7da5791373c6938c75418) and candidate have identical migration and test files. The candidate [migration dry run](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50445293569) also succeeded. No SQL was run by this review.
- Nine existing s2063 and s2064 Playwright tests passed locally. The local launcher used Node 24.24 native TypeScript and the installed Playwright test module in place of the esbuild launcher. Fixture and assertion bodies were unchanged. No full CI rerun.
- Four previously masked cases became incomplete and retained valid rows. These covered a duplicate board column with the good table first or last, two rank columns, and two mappings to the same physical column.
- [The Dockerfile](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/cloudflare/reader-burst/container/Dockerfile) copies the reader into the image. [The container caller](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/cloudflare/reader-burst/container/server.ts#L189-L207) returns row presence and completeness separately. A successful edge deployment alone gives no evidence of a different running container. Keep the existing reader hold. Production acceptance, coverage impact, consumer parity and throughput remain unverified. This review spent no vendor credits and changed no runtime state.

## Where the second score disappears

In [boardColumnsRead](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/functions/coverage-sweep/aer-table-map.ts#L527-L575), line 534 returns before the new ambiguity check when a picked table has the rank and mapped board labels on separate rows. Line 552 skips a populated score with no rank. The global found-column set is already satisfied by the first table. Neither case adds a drop. The parser retains just 60/70 and completeness reports one expected and one matched.

For mapped targets with both labels present but no provable column pairing, record a blocking reason using the existing drop mechanism. Do the same for a mapped score without a usable rank. Keep the known good rows. Do not simply fail on every reader reason, because a genuinely unmapped table can produce the same text. Never infer the missing rank or pair separated headers by position.

### Reproduction from a Pilot checkout

Run the following from its root with Node 24. The six checks exercise the actual HTML reader, parser and completeness functions offline. The base passes three. The candidate passes four. The two proposed safety checks deliberately return REVIEW and exit 1 on this candidate. The remaining controls distinguish an explicit empty score, a correctly spanned header and an unrelated table. No database, external calls or credentials are needed.

```sh
node --input-type=module <<'CHECK'
import { aerTableMapRead, aerTableMapCompleteness } from './supabase/functions/coverage-sweep/aer-table-map.ts'
import { entryMatrixParsed } from './supabase/functions/coverage-sweep/entry.ts'
const mapping = {shape:'band_ladder', band_header:'Rank',
  table:{header_contains:['Rank'], all:true},
  value_columns:[{header_contains:'Board A',country:'AA',value_scale:'percentage'}]}
const refs = [{a2:'AA', a3:'AAA', name:'Alphaland', official:null}]
const valid = '<table><tr><th>Rank</th><th>Board A</th></tr><tr><td>60</td><td>70</td></tr></table>'
const pair = '<tr><td>70</td><td>80</td></tr>'
const split = '<tr><th>Rank</th><th>Scores</th></tr><tr><th>Value</th><th>Board A</th></tr>'
const span = '<tr><th rowspan="2">Rank</th><th>Scores</th></tr><tr><th>Board A</th></tr>'
const normal = '<tr><th>Rank</th><th>Board A</th></tr>'
const dup = '<tr><th>Rank</th><th>Board A points</th><th>Board A average</th></tr>'
const cases = [
  ['duplicate', dup+'<tr><td>70</td><td>80</td><td>85</td></tr>', 'incomplete', 1],
  ['split', split+pair, 'incomplete', 1],
  ['no rank value', normal+'<tr><td></td><td>80</td></tr>', 'incomplete', 1],
  ['rowspan', span+pair, 'complete', 2],
  ['no score', normal+'<tr><td>70</td><td></td></tr>', 'complete', 1],
  ['unmapped', '<tr><th>Rank</th><th>Other</th></tr>'+pair, 'complete', 1]]
for (const [name, rows, expected, n] of cases) {
  const html = valid+'<table>'+rows+'</table>'
  const m = aerTableMapRead(html, 'https://example.test/p', mapping, refs, [])
  const c = aerTableMapCompleteness(m)
  const p = entryMatrixParsed(m.answer, m.text, Object.assign([], {forms:[]}), {})
  const values = p.rows.map(r=>r.benchmark_band+'/'+r.min_grade).join(',')
  const drops = [...m.dropped,...p.dropped].map(d=>d.reason)
  const ok = m.stats.tables===2 && c.status===expected && p.rows.length===n &&
    values===(n===2?'60/70,70/80':'60/70') && (expected!=='incomplete'||drops.length>0)
  console.log(ok?'PASS':'REVIEW', name, m.stats.tables, c.status, values, drops, m.reason)
  if (!ok) process.exitCode=1
}
CHECK
```

## Checks for the next three changes

These are source findings for the owner to reconcile with deployed definitions. They do not claim a production outcome.

### Official course links

[Build's baseline](https://github.com/msinghbs-ai/coursefinder-admin/blob/c4ee90d224f6b8fd0f78174ca02a47c9fbd4f7cd/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L17997) counts 2,516 mismatched courses at 247 providers and 1,228 courses with multiple links. The groups can overlap. Neither count establishes a valid replacement.

1. [The existing re-find](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261214010100_cf247_pra_a2_course_page_refind.sql#L197-L242) collects every active official_course ID for the course, inactivates different URLs, then records the change. [Reversal](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261214010100_cf247_pra_a2_course_page_refind.sql#L249-L277) reactivates the recorded set. Scope both directions to the exact changed links. Test one target, one superseded link and one valid sibling in a different scope. Check that reversal leaves the sibling untouched even if it changed later.
2. [The D74 writer](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261215040000_cf247_v72_unifinder_link_writer.sql#L564-L606) fills an empty course URL and follows the evidence for a matching address. A link receipt alone cannot prove a changed non-empty course URL or a moved binding. Test a stale non-empty URL, a lock and a refused write. Require matching proof, receipt and retained readback before retiring anything. A failed attempt must preserve the prior state.
3. [The next cycle](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261215150000_cf247_s1905_course_page_cycle.sql#L76-L89) selects by primary flag then update time. [Its re-find filter](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261215150000_cf247_s1905_course_page_cycle.sql#L144-L164) skips certain proven bindings. Test an older proven binding and a newer valid sibling. Check the chosen page at the next cycle as well as immediately after the write. A duplicate event must make no second change. Preserve manual bindings and the existing time budget.

### Month-only course sections

[The section check](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261217181600_cf247_s2018_central_term_config_first.sql#L98-L110) currently requires a full date. Limit any configured month comparison to that course-section step. [The central join](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261217181600_cf247_s2018_central_term_config_first.sql#L180-L207) must still match the unique term and exact active intake start. Retain [relative-date protections](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261217185500_cf247_s2060_relative_closing_date.sql). Under [COORD's controls](https://github.com/msinghbs-ai/coursefinder-admin/blob/c4ee90d224f6b8fd0f78174ca02a47c9fbd4f7cd/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L14909-L14920), test a different day in the same month, a wrong course identity, a wrong term, a duplicated central start, an excluded course and unchanged full dates. No inferred day or year.

### Provider fee minimum

[Registration](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261213247000_cf247_s1804_schedule_course_code_binding.sql#L207-L225) and [qualification plus the reported minimum](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261213291300_cf247_s1842_schedule_route_bound_rows.sql#L25-L53) read the global setting separately. Check for a deployed provider override first. If needed, resolve one effective minimum consistently in both places, with the global value of five unchanged. Check two bound rows at the approved provider versus the same two without an override. Verify the exact schedule key and source, since qualification takes the largest count and a six-row sibling can mask failure.

[COORD's BFA and MFA records](https://github.com/msinghbs-ai/coursefinder-admin/blob/c4ee90d224f6b8fd0f78174ca02a47c9fbd4f7cd/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L14812-L14836) have different evidence hashes. The six-row registration used the bound-row route. It cannot supply the [same-document inherited proof](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/supabase/migrations/20261217181200_cf247_s2012_fee_schedule_scoped_qualification.sql#L24-L44) for the two-row schedule. The latter is a dry run only.

**Separate publication finding.** In [msinghbs-ai/coursefinder-admin #3852](https://github.com/msinghbs-ai/coursefinder-admin/pull/3852), a records update open at 15:55 AEDT, COORD reports six valid BFA receipts. The Website history contains the annual amount while the headline still uses its fallback. That source has `search_admitted: false`. A publication refresh changed zero records. Keep that decision with Programme Control and the Platform Admin. Repeating registration or lowering the MFA threshold would not resolve this headline. No production change by this review.

## Repeated full test runs on the same commit

Follow-up · 19 December 2026, 16:03 AEDT · Same RM0 review · S1-Build owns release automation

**Two consecutive merged changes each ran all six test groups twice on unchanged code. A third started a second full run.** The first two produced 14,499 repeated test results. The two intervals between evidence uploads totalled 21 min 41 s. These are measured intervals. The actual saving will depend on the remaining release checks.

| Pilot PR and state at review | Commit | First evidence, AEDT | Second run, AEDT | Tests passed | Gap |
|---|---|---|---|---:|---:|
| [msinghbs-ai/Coursefinder-Pilot #2367](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2367) · merged, English selector live per Build | [b283470d](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/b283470d5680f0719a9022f24fe19ebc01cb4eab) | [13:06:15](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50427546725) | [13:15:55](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50427633664) | 7,247 per run | 9 min 40 s |
| [msinghbs-ai/Coursefinder-Pilot #2368](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2368) · merged, board mapping and edge live per Build, reader held | [24029390](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/24029390b831f3a51d50e1d4d09d0b847ff6809d) | [14:08:48](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50434552242) | [14:20:49](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50434604426) | 7,252 per run | 12 min 1 s |
| [msinghbs-ai/Coursefinder-Pilot #2369](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2369) · open, no verified deployment | [089de2fc](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f) | [15:57:52](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50445156291) | [running](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50445200229) | 7,256 in first run | pending |

### Cause and evidence

1. Both completed pairs have two distinct executed bundles, zero failed, skipped or flaky tests, and the same commit within each pair. The [first auto-merge log](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50427751409/job/155593406698) records the retry of 50427633664 at 13:06:38 AEDT. The [next auto-merge log](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50434708183/job/155616416817) records the retry of 50434604426 at 14:09:19. Both logs list the cancelled evidence checks after the required checks passed. The initial event causing the overlap is unconfirmed.
2. [The merge script](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/scripts/ci/auto-merge.sh#L94-L107) refuses unresolved cancellations and retries the latest cancelled workflow once if nothing is still running. Preserve that safety check. [The evidence lookup](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/.github/workflows/test-evidence.yml#L79-L103) excludes the candidate SHA from its search. A retry therefore misses a passing executed bundle for that exact commit.
3. For the active correction, [executed bundle 17292337787](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50445156291/artifacts/17292337787) existed at 15:57:52. [The retry plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50445200229/job/155653875940) reported no earlier evidence at 15:59:52, with the same commit and dependency fingerprint `3399269f167100797a394cddaeed862d8c29bb0463d13419ab888787f3ea8526`. All six groups started again. No workflow was started, stopped or retried by this review.

### Independent check with the real bundle

Downloaded the first executed bundle from run 50445156291, verified the PR, repository, base, head and run identity and checked the recorded file digests. The unmodified [verification command](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/scripts/test-evidence.mjs#L107-L121) returned valid and the release checks in the results passed. [decideReuse](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/scripts/test-evidence-lib.mjs#L105-L114) accepted that bundle with the fingerprint from the second plan. Ten local negative controls refused reuse for absent evidence, changed fingerprint, unrelated lineage, incomplete bundle, failed result, reused bundle, skipped test, mismatched file digest, failed release contract and failed parity. The exercise used the logged fingerprint. It did not rebuild the dependency tree or change the workflow.

### Narrow remedy for S1-Build

**Engine-TestEvidenceRetryReuse** · Proposed for a separate named decision. This review grants no authority to change Pilot or the release process.

- On a verified automatic cancellation retry only, look for a separate successful executed run of the same trusted workflow, repository, PR, head and base. Require the current dependency fingerprint, a complete unexpired bundle and the original file digests. Reuse the existing decision logic. Preserve the original run as the evidence source. If a later genuine failure exists or the automatic retry cannot be established, run the full suite. A manual request for a full run must still run it.
- Preserve the [final release, governance, build and parity checks](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/089de2fcf4afaf17cc8e99d6c5bb7950da2e614f/.github/workflows/test-evidence.yml#L309-L351), every other required check, cancellation handling, migration checks and review. Keep a new push cancelling older work. Never mark an unresolved cancellation green or accept an unverified result.
- Extend the existing s400, s880 and s1018 checks where affected. Compare the three recorded cases with one changed head and one deliberate rerun. Expect one executed suite plus the existing final checks on a duplicate automatic retry. Measure elapsed time on the next comparable changes. Recovery is the existing full-run route.

## Platform Admin decision on Engine-TestEvidenceRetryReuse

**Approved for S1-Build through the existing gates** · Recorded 16:07:07 AEDT, 19 December 2026 · V743-CI-RETRY-01 · RM0 / F-OPS.07

This decision supersedes the proposal status above only. The Platform Admin answered the following question in the independent build support chat.

> Pilot’s Rule 0 requires your written approval for each new PR. May I record approval for S1-Build to implement and release Engine-TestEvidenceRetryReuse? It would reuse a verified passing suite only on a duplicate automatic retry for the same PR, commit, base and inputs. All release checks and deliberate full reruns would stay in place.

> Approve the named CI fix for S1-Build through existing gates

S1-Build alone may implement, merge and release this named change in [msinghbs-ai/Coursefinder-Pilot](https://github.com/msinghbs-ai/Coursefinder-Pilot) through the established gates. COORD-S1 retains sequencing. This decision changes no other scope, reader release, requirement for independent acceptance, data, spending or schedule. The [review evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/a6f1a11866e4c73b4dc7e755e7a71296bc2b5c3b/docs/platform/nz-enrichment-brief/2026-12-19-v743-s2064-reader-and-link-review.md#repeated-full-test-runs-on-the-same-commit) is pinned to the approved proposal. Follow [Master Plan §3b](https://github.com/msinghbs-ai/coursefinder-admin/blob/a6f1a11866e4c73b4dc7e755e7a71296bc2b5c3b/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).

**Acceptance.** Prove the retry is automatic. A run attempt number alone is insufficient because a manual rerun can also increment it. Reuse only a different trusted and successful executed run with all identities, inputs, freshness, digests and results verified as above. Every uncertain, stale, changed, incomplete or failed case takes the existing full-run path. Preserve explicit reruns, all final checks, unresolved cancellation handling and audit links. Revert to full execution on regression.

**Evidence to return.** In the [S1-Build outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md), reference V743-CI-RETRY-01 for COORD-S1 and SS-Programme-Control. Include the Pilot PR and head, original and retry runs, the reason reuse was allowed or refused, required check results, a changed-input control, a deliberate full rerun control and measured time. Record any unavailable live checks separately. This decision alone establishes neither delivery nor a measured saving.
