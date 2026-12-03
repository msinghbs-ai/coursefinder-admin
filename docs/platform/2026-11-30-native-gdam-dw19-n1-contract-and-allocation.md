# Native GDAM: DW-19.N1 shared admission contract preflight and claim allocation

**Owner:** S1-Build (DW-19.N1; integration and release). **Direction:** PC-20261130-NATIVE-GDAM (Admin #1293 comment 7264762550; Platform Admin 30 Nov 2026 11:02 AEDT).
**Live at preflight (30 Nov 2026 11:15 AEDT):**

| Item | State |
|---|---|
| Migration head | `20261202005000` (s1396) |
| Active cron jobs | 136 of 140 |
| External capabilities | 0 |
| External packages | 0 |
| Consumer API (G3) | 75 functions / 48 relations |

## 1. What already exists (live writer contracts, read 30 Nov 2026)

| Function | Who may call it | What it does |
|---|---|---|
| `security.structured_intake_submit_v1(submitter, batch, items, by)` | Internal only. No client role may execute it. | Takes 1 to `structured_intake.max_items_per_submit` typed candidates: domain, provider, course with code, facts, and 1 to `structured_intake.max_proofs` proofs (https address, 8 to 300 character quote, SHA-256). It checks the domain, the provider and course identity, and the facts (`structured_intake_facts_check_v1`). It keeps only the fields it reads. **No capability or package is involved.** |
| `security.structured_intake_next_v1` / `record_v1` | Internal, through the coverage-sweep worker mode `intake_verify` | Every quote must be printed on the platform's own stored copy of the page. A page with no stored copy is read once directly ($0), and the database decides. |
| `security.structured_intake_field_admit_v1(item, proofs)` | Internal | One adapter per domain onto the existing writers:<br>• `elr_det_record_v1` (English)<br>• `fid_det_record_v1` (fee, intake, deadline)<br>• `field_enrich_items` + `enrich_apply_v1` (course attributes)<br>• the AER and scholarship writers.<br>Extractor name `gdam-<submitter>-<8hex>`. Manual locks, Layer 4 holds, edition and applicability are kept by each writer. |
| `public.svc_data_intake_v1` and the v3 capability | `service_role` (dot-intake edge function) | The **external** route only. Its scope (country, providers, domains, package prefix) is checked before it reaches the submit function above. |

**Conclusion for native jobs.** An onboarding, L1, L2, L3 or L4 job is already a trusted internal identity, because it runs as a security-definer function under the existing scheduler. It can call `structured_intake_submit_v1` directly with its own submitter name.

So no producer token, no capability and no package is needed. The external capability stays an optional adapter in front of the same function.

## 2. DW-19.N1 contract (S1-Build builds it; one owner of the shared objects)

| Part | Contract |
|---|---|
| Internal identity | A native submitter is named `native-<layer>-<module>` (for example `native-l2-fee-page`, `native-l1-cricos`). It is registered in the existing intake submitter list with its layer and module. It is never issued as a capability and never reachable through `svc_data_intake_v1` or `dot-intake`. `structured_intake_submit_v1` refuses a `native-` name when it is called through the external route. |
| Authorisation boundary | Only security-definer functions in the `security` schema call the submit function for a native identity. The caller is recorded as `by` (function and run). No client role, no edge function token and no generic Supabase access is involved. |
| Proof by source authority | L1: register edition and row lineage (register source, edition date, row key, fingerprint from `layer1_register_row_state`).<br>L2 and L3: source address, stored-copy SHA-256 and exact quote (as today).<br>L4: the approved Layer 4 decision ID and its audit event.<br>Each proof kind is checked by its own verifier. A proof of one kind never stands in for another. |
| Admission | Through the existing domain writer only (atomic: the admitted row and the intake item settle in one transaction). The writers' rules decide:<br>• conflicts;<br>• manual locks (7,588, untouched);<br>• supersession and older years kept in history;<br>• idempotency (the same candidate key and proof hash is a no-op);<br>• edition and applicability. |
| Provenance | The extractor is `gdam-native-<layer>-<module>-<8hex>`, kept separate from external producers. It is shown on Catalogue › course admissions and Data Delivery › Governed intake. |
| Read-back | Every admission reads back the canonical row. Where the course is published, it also reads back the Website v2 and Zoho item from the existing sync tables (G3 surface read, never written). |
| No new scheduler, queue or pipeline | Native modules run inside their existing jobs, or as rollup targets. The intake table is the only queue. Change gates (s1395) apply to any polling step. |

**DW-19.N1 build order (S1, one release each):**

1. Native identity registration and the external-route refusal.
2. The L1 lineage proof verifier.
3. The L4 decision proof verifier.
4. Read-back recorded on the intake item.

Each release is rehearsed rolled back with positive and negative fixtures (wrong sibling, wrong edition, wrong audience, lock, duplicate) before merge.

## 3. Allocation of development claims (unique against main, live and open claims at 11:15 AEDT)

**Taken before this allocation:**

| Claim | Owner | State | Migration |
|---|---|---|---|
| s1395 | S1 | live | `20261202000000` |
| s1396 | S1 | live | `20261202005000` |
| s1401 | S2-Build | ELR skill list, branch | no migration |
| s1402 | S2-Build | renewal; integration by S1 now | `20261202010000` |
| s1403 | S2-Build | matrix and scholarship adapters, branch | `20261202020000` |

**New allocation:**

| Lane | Child IDs | Spec numbers | Migration versions | Worker versions |
|---|---|---|---|---|
| S1-Build | DW-19.N1, DW-24.N1 (scheduler and change-gate part), resource optimisation phase 2, integration | s1397–s1400, s1404–s1409 | `20261202030000`–`20261202039999` (DW-19.N1 first: `20261202030000`) | assigned at integration |
| S2-Build | DW-04.N1 (native L2), DW-04.N2 (native L3), DW-19.N2 (s1403 completion and native writer integration), DW-24.N1 (rules, fixtures, telemetry) | s1410–s1424 | `20261202040000`–`20261202049999`:<br>• DW-04.N1 `040000`<br>• DW-04.N2 `041000`<br>• DW-19.N2 `042000`<br>• DW-24.N1 `043000` | coverage-sweep worker v1.0.72 onwards, numbered by S1 at integration |
| S2-RM-Design | DW-06.N1 (onboarding and L1 modules), DW-03.N1 (L4 decision adapter) | s1425–s1434 | `20261202050000`–`20261202059999`:<br>• DW-06.N1 `050000`<br>• DW-03.N1 `051000` | — |
| S3-AER, S3-Scholarship, Atlas | DW-32.N1 (independent native end-to-end QA) | s1435–s1439 (isolated test code only, on an S1 file claim) | none | — |

**Rules**

- S1 merges in version order. A migration that is ready while a lower band is still open is renumbered by S1 at integration, above the live head; the pre-flight decides.
- The spec number stays with its lane.
- A lane that needs more numbers asks S1, never takes the next free one.
- Shared objects stay with S1 (`structured_intake_*`, `data_intake_*`, the dispatch, record and schema). S2 modules are separate typed helpers with their own tests until S1 integrates them.

## 4. Integration order (S1)

1. s1402: daily AER validation renewal in the database (rollup targets, no new cron). Reviewed and rehearsed, released now.
2. s1401: ELR skill list, when S2-Build marks it ready.
3. s1403: matrix and scholarship helpers. S2-Build completes the qualification first (DW-19.N2).
4. DW-19.N1 release 1 (`20261202030000`).
5. S2 native L2 and L3 modules, in version order.

The s1395 24-hour check (1 Dec 2026, 10:05 AEDT) and resource optimisation phase 2 continue beside this order.

## 5. Release 1: identity boundary (s1398, migration `20261202030000`)

**Native entrypoint.** `security.native_intake_submit_v1(module, batch, items)` is the only way a native module submits. It accepts a call only when all four checks pass:

1. **No API call.** The request carries no API claims. PostgREST sets them for every anon, authenticated and service_role call.
2. **Registered caller.** The module is registered and enabled in `pipeline.native_intake_modules`. The function that called the entrypoint is exactly the module's registered function, read from the server's own call stack (`PG_CONTEXT`). A name or a stated "by" is never trusted.
3. **Locked-down caller.** That function is a SECURITY DEFINER function in schema `security` that no client role may execute.
4. **Registered domains.** Every item's domain is one the module is registered for.

The entrypoint then calls the existing `structured_intake_submit_v1`, with the module key as the submitter.

**External routes closed.**
- `structured_intake_submit_v1` refuses a `native-*` submitter unless its caller on the call stack is the native entrypoint.
- `admin_data_intake_capability_issue_v2` and `v3` never issue a capability to a `native-*` submitter.

**Rehearsal** (runs 46330967470 and 46331030846, rolled back, with a probe module):

| Case | Result |
|---|---|
| Positive submission | received 1 |
| Replay of the same submission | duplicate 1, received 0 (idempotent) |
| Direct call to the entrypoint | refused |
| External submit using the native name | refused |
| Spoofed service_role claims | refused |
| Unregistered module | refused |
| Unregistered domain | refused |
| Caller function executable by `authenticated` | refused |
| Capability issue to a native name | refused |
| Disabled module | refused |

**Registering a module.** A module registers in its own release, in its lane's band. It adds one row with:
- the module key `native-<layer>-<name>`;
- the layer;
- the exact caller function (regprocedure text);
- its domains, owner lane, reason and change reference.

A caller must be PL/pgSQL. A SQL function does not appear by name on the call stack, so it cannot be one.

## 6. Contract names confirmed for S2 (30 Nov 2026)

| Lane / ID | Module key | Caller function (in its own release) | Route |
|---|---|---|---|
| S2-Build DW-04.N1 (native L2) | `native-l2-<field-family>` (for example `native-l2-fee-page`) | `security.native_l2_<name>_v1(...)` | `native_intake_submit_v1`; structured intake domains (english, fee, intake, deadline, course_attribute, aer, scholarship) |
| S2-Build DW-04.N2 (native L3) | `native-l3-<reader>` (for example `native-l3-entry-pdf`) | `security.native_l3_<name>_v1(...)` | `native_intake_submit_v1`; the same domains |
| S2-RM-Design DW-06.N1 (L1) | `native-l1-cricos` (AU); `native-l1-nzqa` and `native-l1-ircc` as fixtures only | `security.native_l1_<register>_admit_v1(...)` | Its existing writers (`svc_layer1_apply_cricos_records`, `svc_layer1_apply_course_regulatory_facts`). The lineage proof and provenance record come in DW-19.N1 release 2, not structured intake. |
| S2-RM-Design DW-03.N1 (L4) | `native-l4-decision` | `security.native_l4_decision_admit_v1(...)` | Its existing decision writer (`layer4_review_decide_impl`). The decision and audit proof come in release 3. |

**S2-RM-Design integration points**, carried into releases 2 and 3:
- request the search refresh after an L1 admission;
- resolve the currency before any NZ or CA fee;
- pair the CA provider and course schemes;
- a first replay of an old edition refreshes the hash only.

Helpers and fixtures stay isolated in each lane's spec band until S1 integrates them.

## 7. End-to-end ownership and merge order (PC-20261130-S2-END-TO-END and S2-RM-END-TO-END, 30 Nov 2026)

**Ownership.** Every S2 lane owns its features end to end: S2-Build, S2-RM-Design, S2-AER, S2-Intakes and S2-Scholarship-Readers. That covers:
- implementation, including the minimal integration patch to an S1 shared function, under an explicit md5-guarded claim on Admin #1293;
- real-writer, regression and negative tests;
- documentation and evidence text;
- preflight and a rolled-back rehearsal on the exact final head;
- the release-ready pull request without `automerge`;
- independent production read-back.

S1 keeps shared architecture and security, the final rebase check, labels, merge and deploy, production writes and the generated register. S1 is not the implementation dependency for S2 features.

**Shared-function claims accepted (30 Nov 2026):**
- **S2-Build s1410:** `structured_intake_record_v1` (md5 `0fbc262b`), plus the AER provider_minimum and scholarship branches of `structured_intake_submit_v1`. It is guarded against the post-s1398 md5 `463ecf2aa87104dbf2b8759342e4e8e6` and keeps the s1398 lines.
- **S2-RM-Design s1425/s1426:** the L1 regulatory admission and the L4 decision adapter, called by RM2's own `native-l4-decision` module.

**Merge order:**

| Order | Change | Version |
|---|---|---|
| 1 | s1398 | `20261202030000` (live) |
| 2 | s1399 | `20261202031000` |
| 3 | s1403 | `20261202040000` |
| 4 | s1410 | `20261202041000` |
| 5 | s1425 | `20261202050000` |
| 6 | s1426 | `20261202051000` |

**Further bands:**

| Lane | Specs | Migrations |
|---|---|---|
| S2-AER | s1440–s1449 | `060000` |
| S2-Intakes | s1450–s1459 | `070000` |
| S2-Scholarship-Readers | s1460–s1469 | `080000` |

**Stored PDF evidence.** The existing positioned export is in Pilot `tests/fixtures/native-l3/` (s1397). New sources go through the existing Cloudflare reader route (`svc_cloudflare_reader_v1`): S2-Build prepares a read-only positions-export mode, and S1 runs it once per source and commits the fixture.

## 8. Release 1b: caller frame (s1400, migration `20261202032000`)

**The problem.** PL/pgSQL inserts a statement frame before the caller's function frame when the call sits in an assignment (`PL/pgSQL assignment "…"`) or in a PERFORM or EXECUTE (`SQL statement "…"`). The statement text may span several lines. RETURN adds no frame.

**The rule now.** The entrypoint takes the first function frame after its own and skips statement frames, including quoted text that runs over several lines. It refuses a SQL function frame found first, because a SQL wrapper is not a module.

**Rehearsal 46337056902:**

| Call | Result |
|---|---|
| Assignment | accepted |
| Multi-line assignment | accepted |
| PERFORM | accepted |
| RETURN | accepted |
| EXECUTE | accepted |
| SQL wrapper | refused |
| Forged frame in statement text (unregistered function) | refused |
| Direct call | refused |

**Residual risk.** Statement text in the call stack is not escaped by PostgreSQL. Code that can already create or replace an owner-owned SECURITY DEFINER function could forge a frame, but that needs owner privileges, which already allow registering a module. No client role can execute the entrypoint.

**Unchanged.** `structured_intake_submit_v1` keeps its line-2 check. Its only native caller is the entrypoint, by RETURN.

**Modules registered by owners** (for example RM2's `native-l4-decision`) may call the entrypoint by assignment, PERFORM, RETURN or EXECUTE.

## 9. Release gate and version order after #1799 (PC-20261130-1413-RELEASE-GATE, 30 Nov 2026 14:45 AEDT)

Released in version order, each with its own exact-head `dry-run` check against the live head of the moment: #1802 (`032000`), #1800 (`040000`, `041000`), #1799 (`050000` to `053000`), #1804 (`070000`), #1803 (`080000`). Live head `20261202080000`.

**Versions allocated from here.** Versions below the live head can no longer be applied.

| Pull request | Lane | Was | Now |
|---|---|---|---|
| #1805 (s1411) | S2-Build | `20261202041100` | `20261203041100` |
| #1806 (s1413) | S2-Build | `20261202041200` | `20261203041200` |

New claims use the next day prefix `20261203` with the lane's band suffix (S1 `03xxxx`, S2-Build `04xxxx`, S2-RM-Design `05xxxx`, S2-AER `06xxxx`, S2-Intakes `07xxxx`, S2-Scholarship-Readers `08xxxx`). Each version must be strictly above the live head when its pull request is released.

**Dry-run queue (s1404).** The shared concurrency group is removed. Runs take turns by run id, so neither a rehearsal nor a gate is ever cancelled by a newer run. Lanes may dispatch rehearsals without timing them around each other. Each run still holds the queue while it runs, so batch read-only probes into one run.

## 10. Release 2: lineage and admission read-back (s1406, migration `20261203030000`)

Three read-only `security` functions; no client role can run them.

| Function | What it proves |
|---|---|
| `gdam_l1_lineage_check_v1()` | Every Layer 1 register observation has a registered source, evidence from that source, a course still holding the code, a hash and a snapshot; at most one current observation per course, scheme and code |
| `gdam_admission_trace_v1(item)` | One receipt end to end: submitter and native module, writer and result, Layer 4 item, canonical rows (entry rows, matrix run, scholarship), course document, audit events; stage received, held, rejected, compared, proposed, admitted or published |
| `gdam_admission_readback_v1(since, native_only)` | Stage counts by submitter, domain and stage, and the newest traces |

**A native admission counts as proved when** `gdam_admission_readback_v1(null, true)` shows a receipt from a registered, enabled `native-*` module that has reached `admitted` (active canonical row) or `published`. A lane's report alone does not count.

**At release:** 0 native receipts. The L1 lineage check found 0 faults.

## Stage 3 build: fee admission with proof by source authority (s1567, 3 December 2026)

Platform Admin direction 3 Dec 2026 13:15 AEDT, Stage 3; decision: identity option (a). Migration `20261213037000`.

- **C28 proof by source authority** (`security.fee_source_identity_proof_v1`): a tuition row is proved when it comes from a source approved for `provider_current_tuition` in `search.enrichment_source_gates` and owned by the course's provider, it is keyed by a CRICOS code equal to the course's own code, and the course's bound official page prints that code (page basis `cricos_code_on_page`). The identity gate (`course_fee_identity_gate_tg`) admits such a row while the page stays recorded as `exact_title`. Identity records are never changed by admission; option (b), a Layer 4 re-bind with a reason, stays for genuine identity corrections. A page bound by title, search or a CRICOS search stays held.
- **C26** `security.fee_annualise_v1`: a per-period fee becomes an indicative annual fee only when the periods a year are known; a first-year or annual fee on a course shorter than one year is a whole-course fee.
- **C27** `security.fee_row_is_vet_v1`: a VET row in a university fee list is skipped.
- **C29** `security.l4_close_own_value_v1`: only the pending item whose own proposed value is now live closes.
- **C30** `security.fee_readback_v1`: showing; not published (the course is unpublished); admitted but not showing, with the reason (source not approved, no document, projection pending, dropped by the projection); or not admitted.
- **C31**: each row is written in its own savepoint; a refused write fails that row's step.
- **C32** `security.pattern_year_anchored_v1`: a reading pattern names its year.
- **Projection source**: the writer holds a row whose source has no approved projection gate before any write.
- **Writer**: `security.native_fee_admit_v1(rows, fence, owner)` for new or changed rows; `security.native_fee_readmit_v1(fee_ids)` for rows already held. Each commits the refresh intent (scoped projection refresh) with the values.
- **Wollongong check (rehearsal on live data)**: 89 rows re-admitted, 89 Layer 4 items closed by their own live value, the 29 bound by title or search still held, identity records unchanged. Read-back: 144 not published (the provider's courses are unpublished), 7 admitted but not showing (no course document), 29 not admitted.
