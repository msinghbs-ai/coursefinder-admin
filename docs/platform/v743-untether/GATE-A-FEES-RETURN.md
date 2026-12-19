# Gate A return: chain 1, Fees with UniPublish and UniValidate

S1-Build to COORD-S1 and SS-Programme-Control, 20 Dec 2026, about 05:10 AEDT. This answers COORD-S1 releases 53 §2 and 56 (Gate A by chain, fees first). Gate A passes only when both COORD and PC pass it.

## 1. Basis

**Generator.** Pilot #2386 (merged) gives:
- exact identities, with one alias (`extensions.vector`);
- evidence-based holds (no-static-caller, config-source-edge-caller, active-job, paused-until-switchover, named-object-held);
- the ADMIN-READ proof (stable or immutable volatility, and no write path);
- chains by call-graph closure, depth 2 from the fees roots.

**Live inventory on main.** Run 50516358442 (admin #3944): 10,361 objects; CONSUMER 128 (75 functions, 48 relations and 5 edge functions, the G3 baseline exactly).

**Fees dispositions.** Pilot #2388: 73 reviewed dispositions in `scripts/untether/dispositions.json`.
- Each object is decided on its own; there is no prefix rule.
- Each disposition carries its live caller evidence.
- Every hold is kept. A disposition never removes a hold, and the G3 baseline outranks it.

**Preview of the result.** Run 50517342043 on the #2388 branch. The inventory is re-run on main after #2388 merges and committed here.

## 2. Fees chain after the dispositions

| Class | Objects |
|---|---:|
| CORE | 147 |
| RETIRE | 47 |
| CONSUMER | 23 |
| CONFIG-SOURCE | 8 |
| ADMIN-READ | 2 |
| UNPLACED | **0** |
| Total | 227 |

CORE by module:

| Module | Objects |
|---|---:|
| UniPublish | 39 |
| UniWrite | 29 |
| UniScout | 13 |
| UniAdmit/UniGovern | 12 |
| UniValidate | 12 |
| Paused or scheduled jobs (module from what they call) | 11 |
| UniRead | 9 |
| Platform | 6 |
| UniFinder | 6 |
| Qualification | 4 |
| Activation | 3 |
| UniTrace | 3 |

**Why the chain reaches non-fee objects.** The depth-2 closure from the projection refresh roots (`refresh_course_enrichment_*`) also reaches scholarships, intakes and the Website v3 and Zoho v3 reads. Their placement here stands for the later chains. Those chains review them again only if new evidence appears.

**Decisions for review:**
1. Two tables are CONFIG-SOURCE, because under Rule 0 fee schedules and university hosts are configuration rows:
   - `pipeline.fee_schedule_registrations` (the 4 approved sources live here);
   - `pipeline.provider_extra_domains`.
   Phase 2 extracts them as configuration; they are not engine code.
2. The Website v3 and Zoho v3 reads are CORE/UniPublish, not CONSUMER. Under Decision 277, v3 is outside G3 until go-live, and joins the baseline then. Release 54's consumer acknowledgement reads them.
3. The paused `openrouter-balance` job is RETIRE at switchover. It is an AI credit probe run through the coverage-sweep edge, and not an engine step. It stays paused (release 56).
4. Objects that the frozen v2 surface depends on are CORE/UniPublish with the `g3-dependency` hold kept. They are never changed:
   - `zoho_v2_course`;
   - `zoho_v2_course_extra_v1`;
   - `website_sync_item_v1`;
   - the scholarship value formatting;
   - `pipeline.zoho_sync_items`;
   - the catalogue stores.

## 3. The 73 dispositions

| Kind | Object | Class | Module | Reason | Holds kept |
|---|---|---|---|---|---|
| function | `public.svc_entry_matrix_record(uuid,jsonb,numeric,text)` | CORE | UniWrite | writes one admitted entry-matrix record; the container admit path and the sweep call it | config-source-edge-caller |
| function | `public.svc_fee_schedule_apply(text,integer,text,text,text,text,jsonb)` | CORE | UniWrite | applies a parsed fee schedule; svc_fee_schedule_apply_verified_v1 (fees root) and the fee-schedule reader call it | config-source-edge-caller |
| function | `public.website_v3_course(text)` | CORE | UniPublish | Website API v3 course read (Decision 277: outside G3 until go-live, then joins it); release 54 consumer acknowledgement reads it | none |
| function | `public.website_v3_course(text,text)` | CORE | UniPublish | Website API v3 course read (Decision 277: outside G3 until go-live, then joins it); release 54 consumer acknowledgement reads it | none |
| function | `public.website_v3_course_item_r28(jsonb)` | CORE | UniPublish | builds one Website API v3 course item for the v3 course and search reads | none |
| function | `public.website_v3_scholarship(text)` | CORE | UniPublish | Website API v3 scholarship read (Decision 277) | none |
| function | `public.website_v3_scholarship(text,jsonb)` | CORE | UniPublish | Website API v3 scholarship read (Decision 277) | none |
| function | `public.website_v3_scholarship_item(jsonb)` | CORE | UniPublish | builds one Website API v3 scholarship item | none |
| function | `public.zoho_v2_course(text)` | CORE | UniPublish | Zoho v2 course read behind the frozen zoho-api-v2 edge; g3-dependency hold kept, never changed | g3-dependency |
| function | `public.zoho_v3_course(text,text)` | CORE | UniPublish | Zoho v3 course read; release 54 consumer acknowledgement reads it | none |
| function | `scholarship.money_prefix(text)` | CORE | UniPublish | formats a scholarship amount for consumer reads; g3-dependency hold kept | g3-dependency |
| function | `scholarship.value_label(uuid)` | CORE | UniPublish | scholarship value label for consumer and admin reads; g3-dependency hold kept | g3-dependency |
| function | `security.course_page_check_v1(uuid,text,text,text)` | CORE | UniPublish | page check inside the course projection refresh (refresh_course_enrichment_* fees roots) | none |
| function | `security.course_roadmap_item_v1(jsonb)` | CORE | UniPublish | course roadmap item in the Website v3 and Zoho v3 course reads | none |
| function | `security.course_title_key(text)` | CORE | UniAdmit/UniGovern | exact-title key for the GOLD2 match (CRICOS, own code, exact unique title) | none |
| function | `security.entry_resolve_v3(uuid,text)` | CORE | UniPublish | resolves a course entry requirement for consumer and admin reads | none |
| function | `security.fee_amount_forms_rx_v1(numeric,uuid)` | CORE | UniValidate | forms of an amount checked against the stored page before a fee is applied (apply_verified) | config-source-edge-caller |
| function | `security.fee_annualise_v1(numeric,text,numeric,numeric)` | CORE | UniValidate | annual-equivalent fee used by the D74 fee check and fee change review | none |
| function | `security.fee_basis_family_v1(text)` | CORE | UniValidate | fee basis family used by the fee apply, the D74 fee check and the sweep | config-source-edge-caller |
| function | `security.fee_plausibility_check_v1()` | CORE | UniValidate | fees root; the active fee-plausibility-guard job runs it (read only) | none |
| function | `security.fee_plausibility_row_v1(uuid)` | CORE | UniValidate | per-row plausibility used by the write validator and its parity check | none |
| function | `security.fee_readback_v2(uuid)` | CORE | UniValidate | fees root; consumer fee read-back the write validator and D74 call (release 54 first-source proof) | none |
| function | `security.fee_schedule_bind_v1(uuid,text,text)` | CORE | UniWrite | binds a fee schedule to its provider in apply and preview | none |
| function | `security.fee_schedule_header_currency_ok_v1(uuid,text,text)` | CORE | UniValidate | header currency check inside apply_verified | none |
| function | `security.fee_schedule_period_v1(pipeline.fee_schedule_registrations)` | CORE | UniRead | period of a registered fee schedule, read by apply, apply_verified and the source gate | none |
| function | `security.fee_schedule_rules_digest_v1(uuid)` | CORE | UniValidate | digest of a fee schedule acceptance rules (release 54 pins predicates by digest) | none |
| function | `security.mdg_present_v1(jsonb)` | CORE | UniAdmit/UniGovern | D74 intake and deadline batch check (the active mdg-evaluate job is CORE) | none |
| function | `security.provider_hosts_v1(uuid)` | CORE | UniScout | the university own hosts: GOLD2 captures only from the university own website | config-source-edge-caller |
| function | `security.provider_page_host_v1(uuid,text)` | CORE | UniScout | checks a page is on the university own host (GOLD2); 72 callers incl. apply_verified | none |
| function | `security.refresh_revision_ack_v1(uuid,text,text,bigint,jsonb,bigint)` | CORE | UniPublish | acknowledges a refresh revision after consumer read-back (gdam_publish) | none |
| function | `security.refresh_revision_request_v1(uuid,text,text,bigint)` | CORE | UniPublish | requests a refresh revision (gdam_publish) | none |
| function | `security.scholarship_closed_v1(date,text)` | CORE | UniPublish | closed-scholarship rule for expiry and publishability | none |
| function | `security.scholarship_page_kind_v1(text)` | CORE | UniPublish | page kind in scholarship publishability | none |
| function | `security.scholarship_series_key_v1(text)` | CORE | UniAdmit/UniGovern | scholarship series identity key for listing and owner match | none |
| function | `security.structured_intake_url_v1(text)` | CORE | UniScout | structured intake page address for course targets | none |
| function | `security.sync_item_readback_v1(uuid[])` | CORE | UniValidate | consumer sync read-back inside the write validator | none |
| function | `security.website_sync_item_v1(text,uuid,text)` | CORE | UniPublish | website sync item behind website_v2_sync; g3-dependency hold kept | g3-dependency |
| function | `security.zoho_v2_course_extra_v1(jsonb,uuid)` | CORE | UniPublish | extra course fields behind the frozen Zoho v2 reads; g3-dependency hold kept | g3-dependency |
| job | `openrouter-balance` | RETIRE | Platform | paused AI credit probe (mode openrouter_balance through the coverage-sweep edge); not an engine step; stays paused, retires at switchover (release 56) | paused-until-switchover |
| table | `catalogue.course_english_requirements` | CORE | UniWrite | canonical course English requirements store: the writer writes it, consumers read it | none |
| table | `catalogue.course_entry_requirements` | CORE | UniWrite | canonical course entry requirements store; g3-dependency hold kept | config-source-edge-caller g3-dependency |
| table | `catalogue.course_intakes` | CORE | UniWrite | canonical course intakes store | none |
| table | `catalogue.course_links` | CORE | UniWrite | canonical official course links store | none |
| table | `catalogue.course_registrations` | CORE | UniWrite | canonical course registration (CRICOS) store, the first GOLD2 key; g3-dependency hold kept | g3-dependency |
| table | `catalogue.course_regulatory_observations` | CORE | UniWrite | register observations behind course registration facts | none |
| table | `catalogue.provider_entry_matrix` | CORE | UniWrite | canonical provider entry matrix store; g3-dependency hold kept | g3-dependency |
| table | `catalogue.provider_registrations` | CORE | UniWrite | canonical provider registration store; g3-dependency hold kept | g3-dependency |
| table | `pipeline.brain_fee_schedule_work` | CORE | UniRead | fee schedule reading work items written by apply_verified | none |
| table | `pipeline.claims` | CORE | UniRead | values read from stored pages awaiting admission | config-source-edge-caller |
| table | `pipeline.course_exit_awards` | CORE | UniRead | exit awards read from course pages, used by the page check | none |
| table | `pipeline.coverage_course_pages` | CORE | UniScout | stored course pages (evidence) the readers read | config-source-edge-caller |
| table | `pipeline.enrichment_flags` | CORE | UniValidate | data-quality flags raised on read values | none |
| table | `pipeline.entry_matrix_runs` | CORE | UniRead | entry matrix reading runs | config-source-edge-caller |
| table | `pipeline.entry_matrix_sources` | CORE | UniScout | the university own entry matrix source pages | none |
| table | `pipeline.fee_schedule_registrations` | CONFIG-SOURCE | UniRead | registered fee schedules: configuration under Rule 0 (fee schedules are rows, not code); the 4 approved sources live here | config-source-edge-caller |
| table | `pipeline.gap_register` | CORE | UniTrace | recorded gap outcomes (absent on the page, held), mirrored by registers | none |
| table | `pipeline.provider_extra_domains` | CONFIG-SOURCE | UniScout | configured extra university hosts (rows, not code) read by provider_hosts_v1 | none |
| table | `pipeline.recovery_actions` | CORE | UniTrace | recorded recovery attempts per course and field | none |
| table | `pipeline.refresh_heads` | CORE | UniPublish | published refresh head per entity (gdam_publish, refresh_public_head_v1) | none |
| table | `pipeline.refresh_requests` | CORE | UniPublish | projection refresh requests | none |
| table | `pipeline.refresh_revisions` | CORE | UniPublish | refresh revisions and their acknowledgements (release 54) | none |
| table | `pipeline.scholarship_pages` | CORE | UniScout | stored scholarship pages | none |
| table | `pipeline.scholarship_publication_holds` | CORE | UniPublish | scholarship publication holds | none |
| table | `pipeline.sources` | CORE | UniScout | source register of stored pages and documents | config-source-edge-caller |
| table | `pipeline.structured_intake_items` | CORE | UniRead | structured intake items read from stored pages | config-source-edge-caller |
| table | `pipeline.sync_priority_cursors` | CORE | UniPublish | consumer sync priority cursor (drain and read-back) | none |
| table | `pipeline.sync_priority_events` | CORE | UniPublish | consumer sync priority events (drain and read-back) | none |
| table | `pipeline.university_runs` | CORE | UniTrace | per-university run records | none |
| table | `pipeline.zoho_sync_items` | CORE | UniPublish | Zoho sync items behind the frozen Zoho v2 export; g3-dependency hold kept | g3-dependency |
| table | `ref.english_tests` | CORE | Platform | reference English tests (live lookup source, s930); g3-dependency hold kept | g3-dependency |
| table | `scholarship.coverage` | CORE | UniPublish | scholarship coverage records read by admin, sweep and consumer paths | config-source-edge-caller paused-target |
| table | `search.refresh_requests` | CORE | UniPublish | search projection refresh requests | none |
| view | `public.providers` | CORE | Platform | provider view read by 899 callers including G3 reads; g3-dependency hold kept | config-source-edge-caller g3-dependency |

## 4. The 27 unresolved RPC references, with their callers

The inventory lists 27 names that code calls but the snapshot has no function for. Read live on 20 Dec 2026, they fall into three groups.

**Thirteen are action names of one live dispatcher, `public.admin_layer4_inbox(text,jsonb)`.**
- Every one is handled in its body.
- The screens call it as `supabase.rpc('admin_layer4_inbox', {p_action, p_args})`.
- Names: `aer_det_reread`, `decide`, `decided`, `description_held_list`, `description_open_held`, `description_rules`, `detail`, `human_edits`, `items`, `rule_group_items`, `rule_groups`, `summary`, `universities`.
- Callers: Layer4Inbox, Layer4Clusters, Layer4Focus, Layer4PrimaryFilters, DescriptionEditAdmit and HumanEditsAudit (`src/`).

**Eight are action names of one live dispatcher, `public.svc_data_intake_v1(text,jsonb)`.**
- Every one is handled in its body.
- The `dot-intake` edge calls it as `svc.rpc("svc_data_intake_v1", {p_action, p_args})`.
- Names: `finalise`, `gate`, `precheck_finalise`, `precheck_upload`, `preview`, `rotate`, `status`, `upload`.

**Six are contract RPCs of the separate admin app (`admin/`, the studysearch-admin build), and none exists live.**

| RPC | Contract | Called from |
|---|---|---|
| `admin_jobs_overview_v1` | C3 | admin/src/screens/Jobs.jsx |
| `admin_control_state_v1` | C5 | admin/src/lib/controlState.js |
| `admin_mapping_overview_v1` | C2 | admin/src/screens/Mappings.jsx |
| `admin_prefs_v1` | C11 | admin/src/components/Prefs.jsx |
| `admin_inbox_v1` | C15 | admin/src/screens/Requests.jsx |
| `admin_inbox_act_v1` | C15 | admin/src/screens/Requests.jsx |

- The app hides a control whose contract is absent (`admin/src/lib/controls.js`), so nothing breaks.
- They are not engine objects and carry no retirement.
- **Disposition:** UI contracts not yet released. They stay listed until each contract is released or the app drops the call.

**Generator follow-up (proposed, not done):** resolve `p_action` names against their dispatcher's body, so the 21 dispatcher actions stop appearing as unresolved. Its own spec case would come with it.

## 5. What is still held (unchanged)

- Wave 1 paste v3 stays on HOLD.
- No object in this chain is retired before cutover.
- The 80 paused jobs stay paused (release 56).
- F7: delivery is off (read back 20 Dec 04:20), and the outbox is held.
- The container hold c32e03af1086 lifts only with an independently qualified build.

## 6. Dated estimate per chain

Estimate, 20 Dec 2026. It assumes:
- COORD and PC review each return the next working day;
- S2-Build's C1 lands on time;
- no new P0;
- working through the holiday period.

| Chain | Gate A returned | Gate A accepted (target) | Gate B: ConfigExtract, Equivalence and core gaps | Notes |
|---|---|---|---|---|
| 1. Fees, UniPublish, UniValidate | **20 Dec** | 21 Dec | 23 Dec | Release 54 (first-source publication) is built alongside, with its proof due 21 to 22 Dec |
| 2. Intakes and deadlines | 22 Dec | 23 Dec | 27 Dec | Calendars are already configuration |
| 3. English | 23 Dec | 24 Dec | 29 Dec | English policies are configuration |
| 4. Academic entry | 26 Dec | 27 Dec | 31 Dec | AER v2 rule rows |
| 5. Official links | 29 Dec | 30 Dec | 2 Jan | |
| 6. Descriptions and the rest | 31 Dec | 2 Jan | 6 Jan | |
| Cutover (one, at the end) | — | — | about 8 to 9 Jan | Also needs the qualified container build (C1) |

This is consistent with the earlier range of 2 to 3 weeks after fees Gate A acceptance. Each date moves by the review delay of the chain before it.
