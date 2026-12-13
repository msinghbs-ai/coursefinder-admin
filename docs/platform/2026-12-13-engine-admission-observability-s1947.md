# Engine-AdmissionObservability (s1947): gap map, design and release evidence

PC-OD3-20261213-08 and -09 · S1-Build · 13 Dec 2026 AEDT · RM0 ENG-PC-20261213-2126-ENGINE-OBSERVABILITY-RM0 (reused, not duplicated)

**Approval.** Platform Admin, 13 Dec 2026 21:45 AEDT, in the S1-Build chat: "I approve Engine-AdmissionObservability by name as ONE consolidated generic Pilot PR." Scope: persistent diagnostic events and searchable logs through existing monitoring screens; the capture-to-consumer timeline, failure reasons, ownership, admission latency and retained gains; F-OPS.07 and Master Plan §3b. No identity or admission rule change is authorised or made.

## 1. Gap map (read-only, 13 Dec 2026 21:55 AEDT)

| Signal | Where it is held | How long it survives | State before s1947 |
|---|---|---|---|
| Capture (page, time, content hash) | `pipeline.evidence_artifacts` | retention class of the evidence | available, no screen joined it to an admission |
| Reader result (build, settings hash, status, callbacks) | `pipeline.reader_job_item_results`, `reader_job_items` | no purge path | available, not correlated |
| Proof (reader build, rules, proof version, evidence hash, proving job) | `pipeline.d74_proved_rows`, `d74_proved_candidates` | no purge path | available; fresh or reused not shown |
| Page-proof claim | `pipeline.d74_proof_claims` | no purge path | available |
| Fast-path queue item | `pipeline.admit_ready_items` | no purge path | **latest state only**: earlier attempts, waits and holds overwritten |
| Writer decision per page row (resolved course, reason, receipt) | `pipeline.d74_row_dispositions` via `d74_field_batches` | no purge path | available; queued versus resolved course never shown side by side |
| Row judgement | `pipeline.d74_row_judgements` | latest only (upsert) | history overwritten |
| Receipt | `pipeline.admin_control_events` (fast path), `pipeline.bulk_admission_receipts` (bulk) | no purge path | available |
| Validation and consumer projection | `pipeline.pilot_write_outcomes` (state, latency, website and Zoho projection) | no purge path | available; bulk receipts have no own validation link |
| Scheduler run and error | `pipeline.rollup_runs` | `rollup.keep_days` (14) | a statement timeout is not caught by the dispatcher, so the row rolls back |
| Independent run log (timeouts) | `cron.job_run_details` | about 14 days observed (oldest 29 Nov) | only record of a timed-out tick |
| Commit time | none | — | **not recorded**: the receipt is written inside the writer's transaction |
| Authenticated HTTP or rendered consumer check | none in the database | — | **not recorded**: the validator records the database projection only |

## 2. Design (one generic change)

1. **Attempt history**: `pipeline.admission_trace_events`, append-only. Two statement-level triggers on `admit_ready_items` write one row per change of state, reason, attempt, run or receipt, using one insert per statement and no per-row subtransaction. A stable event key makes a replay or repeated update write nothing. A rolled-back statement leaves no event, so a failure leaves no committed gain, and the failure stays in `rollup_runs` or pg_cron's run log. The current state of every existing item is its first event; attempts before the release were not kept.
2. **Reason catalogue**: `pipeline.admission_reason_catalogue` gives every engine reason code a stage, a class, an owner, a plain explanation and a retry condition.
   - Classes: admitted, already held, policy hold, evidence or configuration, course identity, no row offered, unfinished, failure.
   - Owners: S1-Build for engine work; UniFinder for configuration and evidence; the Layer 4 reviewer for policy holds; none where the value is already held.
   - Unknown codes show as unclassified with S1-Build as owner. They are never dropped.
3. **One read**: `security.admission_diagnostics_v1(args)`, exposed as section `diagnostics` of the existing `admin_course_delivery_v1(section, args)`. The one-argument read is unchanged.
   - **Summary**: sources, freshness and retention; exception classes with count, oldest age, owner, retry condition and an example trace; unresolved identities; scheduler failures from the independent run log.
   - **List**: paged on the server. Filters are course code, field, reason, class, owner, state, writer path and time. Covers the fast path and bulk.
   - **Trace**: capture → read → proof (fresh or reused) → queue → every attempt → page-proof claim → each writer decision, with the resolved course beside the queued one → judgement → receipt (labelled receipt time) → validation (with the receipt it belongs to) → consumer projection (HTTP marked not checked). It ends with the list of missing signals.
4. **Access**: rank 6 is enforced in both server functions. A rank below 6, or no signed-in user, gets 42501. The screen shows the section only to that rank. Quotes, page text and request payloads are never returned. Proof values pass through a redactor that removes text-like keys, and hashes are shortened.
5. **Screen**: Coverage & completeness › Courses › Admission diagnostics, with search, exception classes, trace drill-down, and Export CSV, Export JSON and Export trace. Filter choices come from the live summary.
6. **Retention**: `diagnostics.events_keep_days` (90 days, range 7–730) and `diagnostics.trim_batch` (50,000). The trim runs inside the existing daily housekeeping trim (`rollup_runs_trim_v1`). No new job, cron entry or spend.

**Simpler and removed:** no per-university query loop and no new event store copying receipts, proofs or page bodies. Every stage except attempts is read from its existing record.

## 3. Rehearsal (live, rolled back, Pilot dry-run workflow on the probe branch, 13 Dec 21:57–22:17 AEDT, runs 49101047863 to 49102898289)

| Check | Result |
|---|---|
| Migration dry run | passed and rolled back; D74 build key `719137ef` unchanged |
| Rank 4 user on the section, rank 4 direct call, no user | 42501 on all three |
| Summary, list, trace times | 1.1 s, 0.19 s, 23–304 ms |
| Attempt capture: no-op update, real change, replay | events 1 → 1 → 2 → 2 (no-op and replay write nothing) |
| Southern Cross 110587H, item 333 | queued 110587H, decided for 111196D; owner S1-Build (no row offered); gap "queued and resolved identities differ" |
| Torrens 113062B, item 425 | queued 113062B, decided for 113069F |
| SAE 113154J, item 1218 (control) | queued 113154J, decided for 113153K, reason `RULE_B_APPROVED_CALENDAR_REQUIRED` (the genuine calendar hold is preserved) |
| UQ 079383E, bulk receipt 5272 | found by course code on the bulk path; receipt time shown as receipt time. The only validation of that fee row belongs to receipt 148789 (10 Dec, `value_differs`), so the trace says this bulk receipt is not validated yet instead of crediting the older outcome |
| Page text in output | none (quote leak check false) |
| Unknown trace, bad view | `found:false`; `22023 INVALID_INPUT` |

## 4. Outstanding diagnostic gaps (not closed by this release)

- Commit time is not recorded; the receipt time is shown and labelled. Owner: S1-Build (needs a writer change, not authorised here).
- Authenticated website and Zoho HTTP or rendered checks are not recorded; the database projection is shown. Owner: the publication and consumer owner.
- Bulk receipts are not validated through their own receipt; the trace says so. Owner: S1-Build (validator scope).
- Attempts before 13 Dec 2026 21:55 AEDT and earlier row judgements were not kept.

## 5. Admission improvement (F-OPS.07)

This is a diagnostics release. Admission improvement on comparable eligible work is **PENDING**: no admission or identity rule changed, so no improvement is claimed. Visibility is reported separately from improvement, as F-OPS.07 allows. The leading unresolved class is `NO_ROW_OFFERED` (738 items, oldest about 70 h). Its first failed stage is course identity at the writer: a page row printing several course codes is decided for the first printed code. It is routed to S1-Build for one minimal shared option under a separate named approval.
