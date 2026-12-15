# Mapping version exposure (part E) and upstream supply (part G): evidence for the consolidated engine package (S1-Build, 15 Dec 2026 11:00 AEDT)

All figures were read live, read-only, on 15 Dec 2026 between 10:45 and 11:00 AEDT. This is evidence for the Part H consolidated package, not a new design.

## E1. How a non-active mapping reaches production

| Step | Function | What it does | Defect |
|---|---|---|---|
| Dispatch | `public.svc_ondemand_submit_v1` (and every caller that passes `p_mapping`) | With no mapping given, takes per provider `order by (state in ('qualified','active')) desc, version desc` | Sends the **newest qualified** version, or the newest draft when nothing is qualified; never the explicitly active one |
| Manifest | `pipeline.reader_job_manifests.mappings[].mapping_version` | Records the version the job ran | — |
| Write gate | `security.d74_job_mapping_qualified_v1` | Accepts a proof when its job's version is `qualified` **or** active | Qualification alone makes a version writable |
| Gap read | `security.gap_read_mapping_sha_v1` | `order by (state in ('qualified','active')) desc, version desc limit 1` | The same newest-qualified rule |
| Requalify | `security.mapping_requalify_wanted_v1` | Takes `max(version)` among qualified and active | The same |
| Correct path | `security.d74_active_mapping_v1` | Reads `mapping_module_state.active_version` | This is the authoritative selector, but the dispatch does not use it |

**Curtin proof:**
- 48 reader jobs ran **v31** (qualified; active is v28), from 12 Dec 16:36 to **15 Dec 09:37**, which is after the 09:26 pause. Reading continues while writing is paused.
- 2 jobs ran **draft v29** (12 Dec 10:45). They proved 162 rows, which produced 0 queue items and 0 writes, so the write gate refuses drafts.

**Inventory (text scan):** 87 live database functions read `pipeline.uni_adapter_mapping_versions`.
- 40 also read `mapping_module_state` (the active version).
- 47 do not. Of those, 16 order by `version desc` or take `max(version)` **with no `state` filter in their text**, so a draft can be selected unless another filter (a version parameter, for example) prevents it. Examples:
  - `admin_mapping_config_v1`
  - `mapping_build_open_v1`
  - `mapping_autobuild_tick_v1`
  - `mapping_completeness_v1`
  - `mapping_qualify_pages_v2`
  - `provider_crawl_root_v1`
  - `small_provider_pages_v1`
  - `unifinder_run_v1`, `unifinder_record_v1` and `unifinder_settings_v1`
  - `website_accept_v1`
  - `workflow_park_refusal_v1`
  - `layer3_rule_proposal_tick_v1`
- Each of the 87 is to be read and classed individually in the package.
- The reader container and edge-function dispatch (TypeScript in Pilot `supabase/functions/`) are still to be added to the inventory. They are the next item.

**Consequence for Curtin v32 (part B):** isolation of a stored draft cannot be guaranteed, because drafts are dispatched and auto-build or requalification jobs run over them. v32 therefore stays **staged in the repository only**: `curtin-mapping-v32-staged.json`, which is live v31 without its `dated` pattern; its `jsonb` md5 `3c17486a197ed6c609304522fe60c973` equals live `md5((v31.mapping #- '{patterns,intakes,0}')::text)`. It is not written to the database until the single active-version selector is proven.

## E2. Writes made under a version newer than the active one (D74 receipts, intakes, fees, English; all time)

| Provider | Field | Receipts from a newer version | Version run → active | Intake patterns differ? | Status |
|---|---|---:|---|---|---|
| Curtin | intakes | **490** | v31 → v28 | Yes (`dated` added) | 485 wrong, in the recovery paste; 4 inactive; 1 valid (268997) |
| Newcastle | intakes | 121 | v51 → v31 | No (same patterns, `dated` in both) | Semantic review needed (part F) |
| Excelsia | intakes | 73 | v4 → v3 | No | Semantic review needed |
| Sydney | intakes 16, fees 6 | 22 | v40 → v36/37 | Intakes no; fees to check | Review |
| UTS | fees | 3 | v30 → v28 | — | Review |
| CSU | intakes | 1 | v15 → v11 | Yes (one more `dated` pattern) | **Wrong:** 029254F, see E3 |
| ANU | fees | 1 | v17 → v14 | — | Review |
| CQU, Murdoch | — | 0 | Their writes came from versions older than active | Yes | No exposure through a newer version |
| **Total** | | **711** | | | |

**Reconciled at 11:40 AEDT.** The comparison now covers every module (intakes, fees, English) against each module's own active version.

| Provider | Module | Version run → active | All time | Since 12 Dec AEDT |
|---|---|---|---:|---:|
| Curtin | intakes | v31 → v28 | 490 | 490 |
| Newcastle | intakes | v51 → v31 | 121 | 121 |
| Excelsia | intakes | v4 → v3 | 73 | 0 |
| Sydney | intakes | v40 → v36 | 16 | 6 |
| Melbourne | fees | v31 → v30 | 15 | 10 |
| Sydney | fees | v40 → v37 | 6 | 2 |
| UTS | fees | v30 → v28 | 3 | 3 |
| CQU | intakes | v26 → v20 | 2 | **2 (083579C Term 2 and Term 3, written 15 Dec 11:11)** |
| Murdoch | intakes | v30 → v24 | 1 | **1 (098366D Semester 1, written 15 Dec 11:07)** |
| CSU | intakes | v15 → v11 | 1 | 1 (029254F, withdrawn 11:20) |
| ANU | fees | v17 → v14 | 1 | 0 |
| **Total** | | | **729** | **636** |

**Programme Control's 633 (as at 09:56) + 3 written after it (CQU 2, Murdoch 1) = 636.** S1-Build's earlier 711 omitted Melbourne fees and preceded the 3 new writes: 711 + 15 + 3 = 729. **The exposure is still growing**, because dispatch still sends the newest qualified version.

**UNSW fees v23:**
- v23 is the *active* fees version (state `active`); intakes are active at v14. There are 0 UNSW D74 fee writes, and v23's intake patterns equal v14's.
- **No exposure, but it shows a design defect:** activation is per module (`mapping_module_state`), while dispatch records one version per provider. UNSW intakes are therefore read with v23, the fees module's active version, not the intake module's own active v14. The single active-version selector must be **per provider and module**.

## E3. CSU 029254F (Bachelor of Business Studies): investigation complete

| | |
|---|---|
| Row | `89f5087a-b46c-4da6-a770-01e7e468f072`, "August 30", 2027-08-30, `campus_id` null, active |
| Receipt | 270308, written 15 Dec 2026 09:18 AEDT by job `3de00884…`, which ran **mapping v15** (qualified; active is v11) |
| Evidence | `b56a8313` (CSU international course page, captured 5 Dec), which prints "Term 3 : August 30, 2027 **On Campus Jilin Uni - Finance & Economics**" |
| Other 2027 rows | Session 1, 1 Mar 2027 ("Online, On Campus Jilin Uni …, Tianjin …, Yangzhou …, Yunnan …"); Session 2, 12 Jul 2027 ("Online") |
| Finding | The date is a real commencement, but **only at an offshore partner campus in China**. Written with no campus, it reads as a general intake for international students; the campus identity is wrong. It is not Port Macquarie. The Session 1 and Session 2 rows carry the same offshore and online scope question |
| Proposed correction | Withdraw receipt 270308 through `security.d74_receipt_withdraw_v1` (one receipt). **Not done:** it needs the Platform Admin's word, because the consolidated direction grants no production mutation. The campus and audience rule is a part F regression case |

## G1. The 469 newly held keys: recoverability and responsible module

These are keys held or settled between 09:15 and 10:15 for the main reasons. A course "lacks the field" when it holds no active 2027 value for that field.

| Reason | Main providers | Courses lacking the field | Recoverable by | Responsible module |
|---|---|---:|---|---|
| FIELD_HELD_LEFT_TO_SWEEP (not_lacking) | VU, UNE, USC, Newcastle, CQU, SCU, UniSQ, Curtin, UTas, Federation | intakes: 0 | Nothing to recover for gap closure: the course already holds the field. Only the sweep (additional dates) acts on these | Sweep, after the part F semantic review (Newcastle, UniSQ, Federation, Curtin carry `dated` proofs) |
| INTERNATIONAL_VIEW_UNPROVED | WSU 117, Canberra 3, CQU 2 | 2 (CQU) | A stored international view of the same page (WSU dated proofs read the domestic view) | Reader capture (international view) |
| TARGET_YEAR_UNPROVED | ACU 29, CQU 11, Newcastle fees 8, RMIT 4, Adelaide 1 | **39** (ACU 29, CQU 5, RMIT 4, Adelaide 1) | Year evidence on the page or an approved calendar | Reader normalisation (year basis); calendar |
| NO_WRITER_ROW | VU 26 (9 courses) | 0 dates held | See the deferred register. The writer's proof source has no structured row | Writer and proof-source alignment (Engine-BoundedIntakePresenceWake) |
| RULE_B_APPROVED_CALENDAR_REQUIRED | JCU 25 | **25** | An approved JCU calendar (Rule B; the JCU fee-wording year is correctly refused) | Calendar qualification (configuration) |
| OFFICIAL_COURSE_BINDING_MISSING | UTas 2, Wollongong 2, Griffith 1, Torrens 1 | 1 | Binding (official page) | Binding and UniFinder |
| NATIVE_FENCE_OR_DUPLICATE, SUPERSEDE_ROLLED_BACK, CAMPUS_UNPROVED, FEE_OUTSIDE_LEVEL_BAND | small | 0 | As each reason says | Writer, campus identity, fee band |

**Genuine gap-closure supply in the held set:** about **67 keys on courses with no 2027 intake**:
- JCU 25 (calendar);
- ACU 29 (year);
- CQU 7;
- RMIT 4;
- Adelaide 1;
- Griffith 1.

## G2. Why incomplete courses produce no eligible candidates (mutually exclusive; reconciled 11:40 AEDT)

**Population:** active, open to international students, Australian university or university college, provider active, **no active 2027 intake**: **5,649 courses** (Programme Control: 5,649 of 12,065). Each course is placed in the first category that applies.

| # | Category | Courses | Providers | Owner |
|---|---|---:|---:|---|
| 1 | No official course page bound | 2,960 | 47 | Binding and UniFinder (S2-Link) |
| 2 | Bound, but the provider has no intake mapping | 248 | 7 | Mapping build (S2-Reader, configuration) |
| 3 | Bound and mapped, but no candidate ever produced | 2,093 | 38 | Reader coverage (S2-Reader) |
| 4 | Candidate ready | 0 | 0 | — |
| 5 | Candidate held | 100 | 14 | As in G1 |
| 6 | **Candidate judged `NO_ROW_OFFERED`, not re-offered since 13–14 Dec** | **248** | 30 | **Engine (S1-Build): stranded keys** |
| **Total** | | **5,649** | | 0 unexplained |

**The missing 200:** the first breakdown omitted state `judged` (248 courses) and counted 48 of those courses under "held". 2,960 + 248 + 2,093 + 100 + 248 = 5,649.

**Category 6 is gap-closure supply stranded in the engine.** Each course has a proved candidate and no 2027 intake, but the writer offered no row, and nothing has re-offered the key since. The largest groups:

| Provider | Keys | Courses |
|---|---:|---:|
| Flinders | 68 | 35 |
| RMIT | 69 | 34 |
| La Trobe | 53 | 22 |
| Wollongong | 39 | 20 |
| ANU | 42 | 17 |
| Curtin | 61 | 15 |
| VU | 97 | 13 |
| SCU | 22 | 9 |
| Bond | 38 | 9 |
| Murdoch | 34 | 8 |

Re-offering them under the current checks belongs to engine priority 5 (productive admission).

**Top providers in the "bound and mapped, no candidate" group:**

| Provider | Courses | Active intake kinds |
|---|---:|---|
| Melbourne | 306 | dated, month |
| Flinders | 224 | month |
| UWA | 186 | session |
| La Trobe | 98 | named |
| RMIT | 97 | dated, month |
| UTS | 94 | named |
| Monash | 94 | session |
| WSU | 93 | dated |
| JCU | 83 | dated, month, session |
| Macquarie | 82 | dated |
| Sydney | 74 | session |
| Griffith | 53 | named |
| Swinburne | 48 | dated, row |
| Murdoch | 46 | row |

All of these providers prove intake rows on other pages, so the gap is in the coverage of these particular courses, not a missing reader.

**Conclusion:** the admission queue is drained, not supplied. Gap closure depends on binding (52%) and reader coverage of bound pages (37%), not on admission throughput. Six of the top providers also hold active `dated` patterns, so the part F semantic rule must land before their coverage is widened.
