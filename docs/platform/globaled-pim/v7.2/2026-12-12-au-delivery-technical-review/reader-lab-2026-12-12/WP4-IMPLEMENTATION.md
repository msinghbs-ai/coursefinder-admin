# WP4 implementation notes · 12 December 2026

RM0 · Independent QA for S1-Build. These are review examples for the existing [consolidated decision](../ENGINE-DECISION-CONSOLIDATED-2026-12-12.md). No approval, production function replacement or rollout is included. Production code remains with S1-Build under Pilot [RULE 0](https://github.com/msinghbs-ai/coursefinder-pilot/blob/main/CLAUDE.md). Apply [Master Plan §3b](../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).

## 1. Stop one university cancelling another

Run [proof-stall.sql](proof-stall.sql) statements 1–4 separately. Check live signatures, caller graph and indexes. The live function body MD5s were `bc7abc4bcd39910195b1b4ca1075acd4` for `security.d74_proof_claim_v1` and `58672f465e748487975b2da3e57b8813` for `security.proof_pending_rejudge_tick_v1`. Reconcile any drift. The following are fragments to substitute inside a forward migration after authorisation. Do not issue standalone UPDATEs or modify an applied migration.

The claim function's current supersession statement matches only job, field and year before comparing input keys. The key can differ for every provider on one shared job. Use the provider in every transition, including the lookup before creating the claim.

```sql
-- In security.d74_proof_claim_v1, under the scope lock and after recomputing v_key
update pipeline.d74_proof_claims as k
   set state = 'superseded', finished_at = now()
 where (k.provider_id,k.job_id,k.field,k.reporting_year)
     = (p_provider,p_job,p_field,p_year)
   and k.state = 'claimed'
   and k.inputs_key <> v_key;
```

Reject missing keys and null scope before this change. Recompute the key under the same lock used by claim creation. A late worker must never supersede a newer generation. Change park lookup, open-count, claimed-page exclusion, accounting, ready, prove, consumed, checkpoint and completion paths in the same release. Preserve resource limits across the whole job as well as the provider fairness limit. Include the provider in DISTINCT ON, ORDER BY and uniqueness where work is provider-specific. Keep job-only counters for genuinely job-wide capacity.

```sql
-- In security.proof_pending_rejudge_tick_v1, inside the priority EXISTS
where (k.provider_id,k.job_id,k.field,k.reporting_year)
    = (j.provider_id,j.job_id,j.field,j.reporting_year)
  and k.state = 'done'
  and k.finished_at > j.last_judged_at
  and k.inputs_key = security.d74_proof_field_key_v1(
                       j.provider_id,j.field,j.reporting_year)
```

Compute the current key once per bounded scope when doing this in volume. Check the selected key again when the worker starts. A completed claim is only a reason to retry judgement. A partial set of checkpoints cannot prove completeness.

### Page ownership is an independent defect

`security.d74_proof_pages_v1(p_job)` returns successful items for the job using the current artefact hash. A multi-provider manifest has no implicit Cartesian product. The snapshot examined has evidence IDs and hashes on items and multiple provider mappings. Restrict actual work **before** subtracting container coverage, counting or chunking. For a single-owner course page the minimum intersection is as follows.

```sql
-- Substitute in a provider-aware helper. pg is an existing page alias.
join pipeline.evidence_artifacts e
  on e.id = pg.evidence_id and e.content_hash = pg.sha
 and pipeline.evidence_provider_v1(e.entity_id,e.metadata,e.id) = p_provider
where exists (
  select 1 from pipeline.reader_job_item_results i
   where i.job_id = p_job and i.status = 'ok'
     and i.evidence_id = pg.evidence_id
     and i.evidence_sha256 = pg.sha
)
```

Also check the signed manifest item, selected route, evidence role, edition, official course binding and expected subject. Add an explicit provider and permitted subject scope per item on the next compatible manifest revision. Shared central documents require authorised links for each target. Unresolved or ambiguous ownership is held, never treated as universal. Log separate counters for unavailable evidence, out-of-scope evidence and stale hashes.

Existing `d74_proof_checkpoints` keys omit provider. Plan an additive change with scoped uniqueness, explicit generation and versioned compatibility. Review referencing indexes, conflict targets, legacy constraints and reads together. Link historical evidence only where ownership and signature are unambiguous. Preserve the original rows. A provider-only edit to the UPDATE **cannot** fix the job-wide document selection.

### Repeatable test

On an isolated fixture, submit A and B with distinct pages on the same job, field and year. Claim A1, B1, A1 again, B1 again, then a new revision A2. Expect A1 to be superseded only by A2, zero foreign references, B1 to complete, and the second unchanged claims to reuse existing work. Add an unbound page, an approved shared document, an evidence hash change and an old heartbeat. Refuse a delayed A1 ack and prove both scopes finish without someone starting another run.

The historical SELECT tested 49 ordered key pairs. The existing predicate would cancel across providers on 40 comparisons. The scoped version gives zero and retains two directional same-provider changes. This is a predicate test only. Require a concurrent two-session test of actual functions and one live multi-provider result after release.

## 2. Reuse prepared evidence without reusing permission to write

Keep the existing split between the container, D74 and the governed writer. `security.d74_proof_kind_pages_v1` already subtracts qualifying container coverage for appropriate proof kinds. Keep explicit DB-only checks, including the separate English-test path until equivalence is demonstrated. `d74_proof_source_v1` can reject changed rules or non-equivalence. A different historical decision cannot be reconstructed from its current return value.

1. **Container** reads immutable bytes once, computes a preparation digest, normalises once per actual preparation method, then runs just the unresolved field handlers required by this view. Produce field outcomes even when a section does not exist. Keep evidence ID/hash, exact quote span and text-preparation version, audience, course or award identity, timeframe, scope, typed value, rule digest, build identity and reasons. For dates include the course anchor, edition, applicable campus/mode, exact source or matching calendar evidence. Include item count and a complete disposition list for multi-row values.
2. **Existing callback and staging** accept bounded chunks on count, bytes or age. Flush at completion and before yielding. Durably record receipt before acknowledging. Reconcile chunks by job, generation, chunk ID and checksum. Keep accepted receipts if the process dies. Retry only unacknowledged items. Never rely on process memory or ephemeral disk across a restart. Do not add a second admission queue. Use the existing result ledger then `pipeline.d74_proved_candidates` for supported scalar values and `pipeline.d74_proved_rows` for supported multi-row values. Use the existing domain-specific admission routes for AER and awards.
3. **DB verification** independently checks current authority, generation, item membership, trusted raw hash and span, proof parity, scope and evidence coverage. Enforce current active rules, year, manual locks, hold, eligibility, deduplication, low-confidence routing and supersession. Missing equivalence or divergent proof goes to the scoped fallback only. Permit unrelated ready items to progress. Never relax the required collective checks for one logical subject or complete set of rows.
4. **Writer** uses bounded set-based joins and commit batches, with locks acquired in deterministic subject and field order. Persist per-item disposition, canonical IDs and publication linkage atomically with the write using existing ledgers. Retry lost receipts against the durable idempotency key. Keep a separate unique business key across jobs so a fresh job cannot write the same effective value twice. Publish and reconcile the exact downstream representation. Track newly admitted, unchanged, conflicting, held, withdrawn and consumer-matched separately.

### Invalidation

The active snapshot spans fee, intake, calendar, duration and English inputs. The proof key parts include provider-wide active and qualified mapping state, update times and calendar decisions. The job and receipt must stay auditable even when work can be reused. Split these three identities in the existing machinery.

| Identity | Inputs | Invalidation |
|---|---|---|
| Prepared view | Raw content SHA, rendering and audience, converter version, normalisation options | Different content or actual preparation semantics |
| Field proof | Prepared view, provider, subject, field and kind, edition, applicable rules and dependencies, scope, validated extractor compatibility | Relevant rule, identity, evidence, calendar or extractor change |
| Write permission | Candidate ID, current active proof, consent and controls, current fences, eligibility, locks and active row state | Recheck during every admission transaction |

Compare the narrower digest against the current gate in shadow first. Demonstrate that a fee-only edit preserves identical intake proof, while a shared year-anchor change invalidates all dependent fields. A code change requires explicit compatibility proof. Never use a version counter alone to waive a mismatch. For a no-op replay allow zero new provider versions, zero unnecessary network calls and zero duplicate canonical changes.

## 3. Unblock the actual write window

[Queue comparison](proof-stall.sql) statements 7–8 show two different measurements. The trial sorting reaches more fee candidates. It still performs an audit sort and is unsuitable as a permanent scheduler. The live gate distribution shows exactly where the unreachable candidates are.

- Extend the existing skipped rows with an indexed due time or dependency revision where missing. On a failed check store the reason, relevant digest and next wake condition. A changed rule, newly qualified build or completed proof can wake the matching records immediately. Do not cycle an unchanged rule mismatch ahead of every new eligible row.
- Select eligible scopes by field and provider with an age guarantee, then take bounded per-scope slices. Use a stable tie-breaker, persist the cursor and wrap. Bound per-tick scans as well as writes. Preserve a low-rate fallback for missed wake-ups. Check the current gate once per distinct scope. An eligibility demonstration is never a grant of admission.
- In the existing transactional worker, lock only selected rows in one deterministic order. Use `FOR UPDATE SKIP LOCKED` on queue claims, then recheck under the subject lock before the durable write. Use consistent lock order across proof, rejudge, intake and bulk workers. Never hold a transaction over a network call.
- `d74_proof_account_v1` updates attempts across claims and `d74_proof_prove_v1` ends by touching every claimed row's `seen_at`. Replace those broad writes with bounded attempted-ID/lease accounting and an explicit timeout path. Never count another worker's progress or an unattempted item as an attempt. A global pass heartbeat belongs on the run record.
- Capture the lock graph, statement IDs and involved rows for recurrence. The observed 12:09:12 proof and 12:43:24 intake deadlocks fell in overlapping proof/intake windows. Bulk admission had finished before the later overlap. No blocking graph was available to establish causation. Use bounded idempotent retries on deadlock or serialisation rollback.

### Acceptance evidence

Show the 109 fee leads or their exact surviving intersection receiving individual dispositions under unchanged English failure traffic. Show no starvation for another field. Stop a worker after a durable stage, lose an acknowledgement after commit, change a lock between preparation and write, invalidate one rule, and replay an unchanged chunk. Produce no duplicate writes or stale admissions. Compare DB time, locks, retries, oldest eligible age, candidate-to-commit latency and unchanged work per net consumer-verified gain. Require two unattended cycles with due work and independent Website and Zoho read-back under the consolidated decision.
