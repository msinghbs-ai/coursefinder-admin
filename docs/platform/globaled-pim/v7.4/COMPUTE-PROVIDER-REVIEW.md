# StudySearch v7.4.3 · Choosing a host for reader compute

**20 December 2026 · SS-Programme-Control · UNTETHER-01 · Design review only**

**Recommendation** — Keep the existing on-demand workflow and run the same reader image on either Cloudflare Containers or an enrolled Linux VPS. Benchmark one Mumbai VPS with 4 shared vCPU and 8 GB RAM, starting at one job. Make the VPS the routine host only if the measured work fits and the total cost falls. Reserve Cloudflare overflow for a manually opened fee campaign. Leave Cloudflare as the default until the comparison passes.

The immediate action is to prove the savings from release 83, then measure billed reader use. Buying a host now risks paying for another idle service. This review grants no authority to procure, enrol, release, admit, change schedules, lift holds or spend. It preserves the [mandate](https://github.com/msinghbs-ai/coursefinder-admin/blob/27a40a2ed4b8fd5216554b8806d0680a815e85eb/docs/platform/globaled-pim/v7.4/MANDATE-V743.md) and [on-demand rules](https://github.com/msinghbs-ai/coursefinder-admin/blob/27a40a2ed4b8fd5216554b8806d0680a815e85eb/docs/platform/globaled-pim/v7.4/MANDATE-ONDEMAND-V743.md).

## 1. Where the time goes

The Pilot project reports `ap-south-1` (Mumbai). A VPS in the same city is a reasonable latency test. It still uses a cross-provider network. Check actual Storage routing, TLS latency, throughput and chargeable bytes.

[COORD's runtime inventory](https://github.com/msinghbs-ai/coursefinder-admin/blob/27a40a2ed4b8fd5216554b8806d0680a815e85eb/docs/platform/globaled-pim/v7.4/RUNTIME-INVENTORY-V743.md) and [release 83](https://github.com/msinghbs-ai/coursefinder-admin/blob/27a40a2ed4b8fd5216554b8806d0680a815e85eb/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) give a provisional one-day baseline. The inventory carries a 20:10 AEDT report time later than the snapshot at which it was first seen. Reconcile the exact measurement window with the post-change sample. A direction in the mailbox does not establish a live change.

| Database activity | Reported elapsed seconds/day | First response |
|---|---:|---|
| Reconciler | 21,104 | Narrow recovery rules and frequency. Preserve dead-worker handling. |
| Scheduled bulk admission | 17,640 | Retire per release 83. Only one admitted value in eight days on this route. |
| Validator and recheck | 12,595 | Check changed keys at write time. Investigate timeouts. |
| Automatic deadline and duration | 12,157 | Retire the automatic trigger. Preserve on-demand proof. |
| Data delivery snapshot | 11,362 | Refresh on open or change and cache the result. |
| Course page cycle | 10,618 | Avoid recurring discovery and capture. |
| Proof comparisons | 8,363 | Eliminate redundant work. Preserve release checks and required comparisons. |
| **All scheduled work including other routes** | **148,300** | About 70,900 targeted for retirement and 35,000 for tuning. |
| Consumer APIs / on-demand API | 860 / 110 | Preserve responsiveness, cache jobs and the existing contract. |

The projected reduction is about 71% of scheduled elapsed time. Jobs overlap and wait for locks, I/O and external work. These figures cannot establish CPU cores consumed, Cloudflare utilisation or cash savings. Recheck a full 24 hours after the change, then compare representative weeks. Correlate CPU, query time, I/O, waits, timeouts, result freshness and API p95. Keep database sizing unchanged until measured.

**Measure the business result.** Attribute each request to its first blocked stage. Separate invalid links, missing or stale pages, unsupported rules, mismatched builds, capacity waits, proof refusals, locks and publication delay. A faster host can shorten the capacity and execution stages. It cannot provide absent evidence or qualify a mapping. Report cost per 1,000 comparable pages and per distinct verified first fill, with replacements, unchanged keys, holds and consumer visibility separate. Show zero gains explicitly when the denominator is zero.

## 2. Where the retrofit belongs

The [Dockerfile](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/cloudflare/reader-burst/container/Dockerfile) and [reader server](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/cloudflare/reader-burst/container/server.ts) already provide a non-root Deno Linux image with a local health endpoint and handlers for PDFs, fields, text, metadata, calendars, descriptions and entry tables. Reuse the exact qualified amd64 image by digest, including its reader build identity. Keep port 8080 private.

The [dispatch queue](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/supabase/migrations/20261213085000_cf247_s1636_reader_dispatch_queue.sql#L58-L96) and [callback service](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/supabase/functions/ondemand-reader-callback/index.ts#L140-L219) open work and send signed requests to a [Cloudflare Worker and Durable Object](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/cloudflare/reader-burst/src/index.ts#L158-L187). Cloudflare-specific work includes instance start, input fetch, checkpointing, heartbeat and delivery of results. The [configuration](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/cloudflare/reader-burst/wrangler.jsonc) and [startup code](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/cloudflare/reader-burst/src/index.ts#L366-L420) point to standard-3 with a five-minute idle setting. Confirm deployed settings. Slot names in source are an upper bound. [Job estimates](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/supabase/migrations/20261213040000_cf247_s1574_reader_container_jobs.sql) are accounting estimates. Reconcile them to actual billing.

**Change the host selection at dispatch, once.** Keep Run now, [Admit now](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/supabase/migrations/20261217191500_cf247_throwaway_basic_admit_now.sql#L389-L398), the lane API and one authoritative queue. The existing Cloudflare adapter starts a container. A second adapter offers the same work to an authenticated, outbound-only VPS agent. Keep the existing Worker as a thin broker initially. Document the HTTPS contract so the broker can move to another trusted gateway without changing a field reader. This retains Cloudflare Workers and associated costs even when Containers are idle.

| Work | Host and controls |
|---|---|
| UniScout, discovery, captures and link evidence | Existing authorised acquisition route. Stored text and metadata checks can run on a qualified worker. Preserve the official binding proof. No new fetch or crawling permission. |
| UniFinder and field configuration | Execute supported deterministic previews against stored pages on the worker. Keep versioning, qualification, activation and review in the existing service. |
| UniRead, fees and schedules, intakes, calendars, deadlines, duration, English, descriptions, campus and delivery | Move only supported extraction and rule operations. Bound pages, bytes and time. Check each operation against the image capability list. No invented support for a missing handler. |
| Academic entry including India and Nepal, large PDFs and tables | Use the qualified table/PDF handler. Split only at safe boundaries, retain headers, course/award scope, row totals and source offsets. Hold incomplete groups. A larger VPS cannot remove a reader limit. |
| Scholarships, summaries and AI-assisted matching | Keep current model gateway, privacy, authorisation and budgets. [Some gateway routes](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/cloudflare/reader-burst/src/index.ts#L274-L313) bypass the reader. Exclude these costs from VPS savings. |
| D74, UniAdmit, writer, validator, publication and receipts | Return bounded candidate values and references. Keep independent protected proof, current identity, conflict and lock checks, transactional writes, audit and consumer read-back inside the established trust boundary. |
| Coverage, diagnostics, reconciliation, safety, Website, Zoho and Portal | Use indexed deltas, bounded snapshots and existing caches. Profile any remaining heavy transformation before moving it. Keep live APIs, authorisation and recovery independent of VPS uptime. |

## 3. Provider-neutral Admin control

Proposed location **Models & services → Services & limits → Compute routing**. Operators select an enrolled pool by ID and capability. Vendor names are billing labels. A different Linux host runs the same agent and image, passes the same checks and joins a pool. No vendor API dependency, provisioning credentials, free-form destination URLs or remote shell in Admin.

| Mode | New eligible work | Unavailable capacity |
|---|---|---|
| Cloudflare only | Existing verified Cloudflare route | Queue within current controls. |
| VPS only | Healthy, approved VPS pool | Queue and alert. No automatic paid fallback. |
| VPS + fee burst | VPS first. Only explicitly scoped fee work may overflow to Cloudflare while the VPS is full. | Queue when the window closes or a limit is reached. Host loss holds uncertain work. |

**Settings and actions**

1. **Pools** — display provider label, region, node identity, supported operations, verified image digest and build, last heartbeat, measured RAM/CPU, job limit, price, credential expiry and health. Test with a disposable signed fixture. Drain or revoke a node.
2. **Routing** — version the mode, pool ID, allowed operations, global and per-pool concurrency, per-operation resource limits and queue policy using the existing settings service. Show the effective minimum across all existing limits. Prevent concurrent edits with a revision check. Separate viewing, editing and activation permissions. Audit actor, prior value, new value and time.
3. **Annual fee window** — manually select an authorised fee request or campaign, start and expiry, maximum parallel jobs and incremental USD ceiling. Show local time and persist UTC. Preview eligible units and estimated spend. An open window grants capacity only. It never creates work, starts a recurring schedule, expands data scope or changes admission rights.
4. **Preview → test → canary → activate → drain / revert** — show a route and reason per operation, expected cost, remaining reservations and affected jobs. Make changes effective on new claims only. Preserve the original host and policy revision for in-flight work. Fail closed on invalid combinations. Keep the previous approved revision for rollback.
5. **Operations** — show queue age, attempts, actual running hosts, rejected results, reserved and reconciled cost, page throughput, held reasons, retained fills and publication lag by request. Never count a dispatch or a process exit as an admission.

Example only — a four-job global ceiling, one VPS job and up to two Cloudflare fee jobs for 48 hours with a US$15 incremental cap. Read the actual limits from production settings. The offline planner simulates these controls. It has no connection to production.

## 4. Secure, efficient interaction with Supabase

1. **Enrol outside the job path.** Provision a patched, minimal amd64 Linux host using a repeatable bootstrap. Use a short-lived, single-use enrolment challenge and a locally generated private key. Bind a rotating, revocable mTLS certificate to a node, pool and permitted operations. Verify the issuer, node identity, expiry and revocation at the broker. Reject direct-origin bypass. Test the gateway's mTLS and plan entitlement before committing. Keep host administration on a separate restricted management channel.
2. **Pull only assigned work.** The agent opens outbound HTTPS on port 443 to the broker, with bounded long polling, backoff and jitter. An idle agent must not generate continuous database reads. The trusted service uses the existing dispatch path to claim a bounded unit atomically. No inbound public VPS listener, database port, direct Postgres session, Supabase service key, operator lane key, shared gateway signing key or storage listing privilege on a VPS.
3. **Bind each claim.** Include request, item, operation, scope, evidence hash, configuration digest, proof version, image digest, reader build, node, attempt generation, deadline and nonce in an authenticated manifest. Sign short-lived read-only URLs for exact private objects **after claim** so queue delays cannot expire them. Restrict destinations and redirects. Verify hashes, size and content type before parsing. Treat each URL as a bearer secret until it expires. Require a current lease to renew it.
4. **Bound resources.** Fetch from Storage directly where measured safe. Batch work by shared evidence and profile, parse once within a request and reuse results only for eligible scopes. Limit byte count, decompression, pages, memory, CPU, PIDs, temporary storage and wall time. Isolate the non-root parser from the network, agent keys, host mounts and Docker socket. Use a read-only filesystem and disposable temporary space. Pin and verify image provenance, patch the host and test rebuilds. Restrict agent egress to approved broker and storage destinations, with separate controlled updates.
5. **Return compact, signed results.** Send a bounded batch with values, source references, locations, hashes, outcome reasons and measured resource use over the authenticated channel. Verify the node signature, body, expiry, nonce and live claim before the existing trusted callback can accept it. A signature identifies a sender. A compromised node can still submit bad values. Retain D74 checks, sample independent re-computation, quarantine discrepancies, revoke the key and identify affected receipts. Keep raw pages, signed URLs, credentials and personal data out of logs. Confirm permitted processing location, subcontractors, retention and incident obligations before live content.
6. **Preserve the admission rules.** Recheck current evidence, configuration, locks and build eligibility immediately before admission. Keep GOLD2 identity order, source audience, fee basis, intake date type, deadline and partial-date rules. Conflicts and partial matches go to Layer 4. Preserve previous values in same-scope replacement receipts. Require the normal validator, terminal counts and Website and Zoho checks. An all-failed write set fails. Unrelated qualified work can continue.

### Reliability and hard limits

Maintain one authoritative claim per logical unit in the existing queue. A stable idempotency key covers request, unit, field, scope, evidence, configuration, reader and proof versions. The host and retry number stay outside this key. Store an increasing attempt generation separately. Accept completion only for the current generation. Return the original receipt on a duplicate acknowledgement. Reject late, superseded, revoked or mismatched results. Reconcile partial batches by item. Aim for a single committed outcome even if execution must be retried.

Account for every active or uncertain claim across both adapters. Check for any surviving legacy allocator alongside reader jobs before enabling a pool. Count unknown running jobs until stopped or safely fenced and resource use reconciled. Do not release capacity on a lost heartbeat alone. Renew leases in bounded batches. Stop assigning work on overload, stale heartbeats, wrong builds, abnormal refusals or rising DB latency.

Reserve the worst-case bounded incremental cost before assigning overflow, including idle tails and in-flight reservations. Apply the strictest existing concurrency, spend and yield limits. A soft spend alert alone cannot enforce a hard ceiling. If the bound is unknown, hold overflow. Expiry and the kill switch stop new claims. Drain original jobs, reconcile reservations to provider usage and alert on overrun. A host failure queues routine work until recovery or an authorised switch. Keep the last known-good Cloudflare route operable and test it before fee season.

## 5. Economics in US dollars

Reference prices checked 20 December 2026. No itemised StudySearch Cloudflare invoice, actual instance-hours or VPS benchmark was available for this comparison. Reconfirm rates, stock, taxes, regional costs and acceptable sustained CPU use before purchase.

| Candidate | Published reference | Intended test |
|---|---:|---|
| Vultr Mumbai, vc2-2c-4gb | $20/month | Small fixtures only until peak memory is measured. |
| Vultr Mumbai, vc2-4c-8gb | $40/month | First comparison. Shared vCPU, 160 GB disk and 4,096 GB transfer listed. Leave room for the OS and agent. |
| Lightsail Linux public IPv4, 2 vCPU / 8 GB | $44/month | Alternative rate for portability. Confirm Mumbai bundle and transfer allowance. |
| Cloudflare standard-3 | Usage based | 2 vCPU, 8 GiB RAM and 16 GB disk per awake instance. CPU is charged on actual use. |

Let H be aggregate awake instance-hours in a billing month and V be actual vCPU-hours. Four instances awake for one hour contribute four H. With full monthly Workers Paid inclusions available, the estimated incremental container cost is

```text
C(H,V) = 0.009 × max(8H − 25, 0)
       + 0.000252 × max(16H − 200, 0)
       + 0.072 × max(V − 6.25, 0)
```

Apply allowances once across the billing account. For other workloads already using the allowance, calculate the change in the whole bill. Keep the common Workers subscription outside the comparison. Include only avoidable Worker, Durable Object, network and logging charges. Confirm separately billed transfer, Supabase egress over allowance, host management, monitoring, patching, downtime, redundancy and engineering effort. Supabase Storage traffic already generated on Cloudflare should count only at its incremental difference.

**Sensitivity example.** Assume 0.5 active vCPU per awake instance, the same monthly routine workload, one extra 80 instance-hours of fee work in one month at the same CPU rate, a single $40 VPS handling all routine work and no other extras. Cloudflare annual cost is 11 ordinary months plus one combined month. Hybrid cost is 12 VPS months plus $8.24 for the burst.

| Routine H/month | Routine Cloudflare/month | Cloudflare/year | Hybrid/year | Annual reduction with hybrid |
|---:|---:|---:|---:|---:|
| 100 | $10.48 | $134.70 | $488.24 | −$353.54 |
| 400 | $44.09 | $538.01 | $488.24 | $49.77 |
| 720 | $79.94 | $968.21 | $488.24 | $479.98 |

Routine break-even is about **364 instance-hours/month** at $40, or **453** with $10/month in additional running costs. At 400 hours the additional $10 makes hybrid **$70.23 more expensive per year** before implementation costs. A second full-time $40 host adds $480/year. Shared vCPU is variable and an 8 GB host has less usable RAM than an isolated 8 GiB allocation. Verify peak concurrency and throughput. Estimate payback as implementation cost divided by positive annual net savings. If there is no saving, keep the cheaper route unless a measured performance requirement warrants the premium.

**Try the cheap changes first.** Inspect billing by instance and idle time. After inclusions, each isolated five-minute idle tail costs about $0.00634 in RAM and disk, or $6.34 per 1,000 such tails. Compare shorter shutdown, smaller instances where peak memory allows, grouping shared pages and skipping unchanged work against cold-start delay. For example, at 400 hours and 200 vCPU-hours, standard-2 (1 vCPU, 6 GiB, 12 GB) would cost **$36.48/month** if the job duration and CPU consumption held steady. Test peak RAM, queueing and completion time because a smaller instance may extend runtime. Multiplying job count by the idle timeout would overstate overlapping tails.

## 6. Implementation sequence and decision

| Stage | Deliverable | Evidence to proceed |
|---|---|---|
| 0 · Establish demand | COORD and S1 reconcile release 83, actual configured limits, both allocation paths and existing reader and API telemetry. | One full day after retirement, then 7–14 representative days and an itemised billing period. Separate host cost, database load and source/configuration holds. |
| 1 · Test portability | S1 packages the same qualified image for a disposable Linux runner and defines the common claim, heartbeat, result and cancellation contract. S3 builds fixture comparisons. | Identical fixture bytes, profile and proof versions. Compare values, held reasons, evidence references and memory on HTML, large and malformed PDFs, fee blocks, calendars, ambiguous identities and entry tables. Use isolated fixtures and rolled-back checks. |
| 2 · Integrate one worker | S1 adds the outbound adapter and versioned leases to the existing path. S2 builds the Admin selector, pool controls, cost preview and status. | Test empty and oversized results, stale config, wrong build, duplicate callbacks, late replies, crash mid-batch, revocation, expired URLs, concurrent policy changes, global limits, exhausted budget, expiry, rollback and provider replacement. |
| 3 · Compare and decide | S3 verifies behaviour. PC independently reviews. COORD sequences any separately authorised canary, with operations remaining in their own lane. | Zero unexplained differences or unauthorised writes. No duplicate receipts or lost keys. Proposed performance test requires p95 completion and API latency at least as good as the tuned baseline, steady backlog recovery at measured peak and no memory exhaustion. Compare total annual cost at equal output, including operations and implementation. |
| 4 · Controlled changeover | Only after acceptance, enable one eligible operation, then widen by capability. Drain existing leases. Simulate the seasonal peak before the annual window. | Revert to the prior approved policy on proof drift, missing receipts, capacity or reliability failure. Confirm no stranded jobs, stale screens or consumer regression. No data replay as a rollback step. |

**Planning estimate** — allow roughly 2–4 engineer-weeks for a production-ready second host and Admin controls if the existing image, ledger and gateway can be reused. This judgement excludes observation time, procurement, replacing the gateway, automatic VM provisioning and any redesign of protected proof. Validate effort after the portability test. A small yearly saving alone is unlikely to pay for this change.

COORD-S1 owns sequencing and any unresolved product, location, budget or named Pilot scope decisions through the existing process. S1 remains the sole integrator and deployer. The offline simulator passed 12 policy examples at 375 px and 1,240 px. These are local preview tests only. Live cost, throughput, security, deployed releases and migration acceptance remain open.

## Reference material

- [Cloudflare Containers pricing and units](https://developers.cloudflare.com/containers/platform/pricing/) and [client certificate enforcement](https://developers.cloudflare.com/api-shield/security/mtls/configure/).
- [Vultr plan catalogue](https://api.vultr.com/v2/plans?type=vc2), [region identifiers](https://api.vultr.com/v2/regions), [regional pricing](https://docs.vultr.com/support/platform/billing/is-pricing-the-same-in-all-data-center-locations) and [AWS Lightsail bundles](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-bundles.html).
- Supabase [regions](https://supabase.com/docs/guides/platform/regions), [egress](https://supabase.com/docs/guides/platform/manage-your-usage/egress), [private downloads](https://supabase.com/docs/guides/storage/serving/downloads), [service key permissions](https://supabase.com/docs/guides/database/postgres/row-level-security) and [query statistics](https://supabase.com/docs/guides/database/extensions/pg_stat_statements).
- [OWASP Docker security guidance](https://cheatsheetseries.owasp.org/cheatsheets/Docker_Security_Cheat_Sheet.html).
