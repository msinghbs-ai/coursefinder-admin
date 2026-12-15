# Nine capabilities: from the control to the read-back

Build-UI, 15 Dec 2026. Offline review of Pilot main `c0267ba15`. Covers the current Admin (`src/`) and the new Admin (`admin/`). Screens owned by S3-Build-DataOps (#2263) and S3-Build-Registers are excluded. No live check was made.

**Tests:** 8 new-Admin cases on synthetic data ([spec](admin-capabilities.spec.mjs), [result](admin-capabilities.result.csv)). Pilot main passes 2. A corrected disposable copy passes 7; the eighth needs a server release. The existing Admin specs give the same result on both copies: 97 pass, and 10 could not run here because they need a hosted address.

## A. Map

Role is the lowest rank the **server** accepts, read from the function itself.

| Capability | Control and screen | Service | Server role | Writes | Read-back | Gap |
|---|---|---|---|---|---|---|
| **UniControl** | Current Admin, Engine control: pause, resume, kick, run now, priority, restart | `admin_engine_control_write_v1` | Platform Admin | `pipeline.rollup_target_controls`, `engine_provider_controls`, control events | `admin_engine_control_v1`, reloaded after each action | **G1** |
| | Current Admin, Settings | `admin_toolsets_write` | Platform Admin | `pipeline.platform_toolset_settings` | `admin_settings_register_read` | none found |
| | New Admin, Run now (preview, then confirm) | `admin_ondemand_run_v1` | Preview: Pipeline Operator. Run: Platform Admin | `pipeline.ondemand_requests`, `university_runs` | `admin_ondemand_requests_v1` | **G1** |
| **UniScout / UniFinder** | New Admin, Universities & mappings: save a draft | `admin_mapping_config_save_v1` | PIM Admin | `pipeline.uni_adapter_mapping_versions` | `admin_mapping_config_v1` | **G2, G3** |
| | Same screen: activate, roll back | `admin_mapping_modules_v1` | Platform Admin | `pipeline.mapping_module_state`, `mapping_module_activations` | Same function, reloaded | **G2, G4** |
| | Current Admin, course links | `admin_course_link_edit` | Curator | `catalogue.course_links`, `pipeline.manual_locks` | `admin_course_links_read` | none found |
| **UniRead** | New Admin, Rules | `admin_reader_rule_set_v1` | Platform Admin | `pipeline.reader_rules` through `reader_rule_set_v1` | `admin_reader_rules_v1` | none found |
| | Current Admin, Reader configurations | `admin_reader_configs_v1` | Draft: PIM Admin. Activate: Platform Admin | `pipeline.layer2_source_profile_versions` | Same function, reloaded | none found |
| **UniAdmit** | Current Admin, Admission diagnostics (read only) | none | n/a | none | `admin_course_delivery_v1` (Platform Admin) | **G6** |
| **UniGovern** | Current Admin, Layer 4 decision | `admin_layer4_inbox` | Curator; most choices Pipeline Operator | Layer 4 item and its target | `admin_layer4_lifecycle` | none found |
| | New Admin, decide a cause in one batch | `layer4_batch_decide_v1` | Pipeline Operator | `pipeline.layer4_review_items` | `admin_layer4_causes_v1`, with a typed confirmation | none found |
| **UniWrite** | Current Admin, edit a value by hand | `admin_course_edit` | Curator | Course fee, intake, English, link rows; `pipeline.manual_locks` | Record reloaded | none found |
| | Current Admin, Field checks (read only) | none | n/a | none | `admin_field_check_report_v1` (Curator) | none found |
| **UniValidate** | Current Admin, record trace: seven separate facts for each field | none | n/a | none | `admin_pim_record_trace_v1` | none found. A returned record is never shown as proof |
| **UniPublish** | Current Admin, publication control: preview, confirm, run | `publication_control_execute` | PIM Admin | Publication decision only | `layer4_publication_state` | **G7** |
| | New Admin, Courses, Providers, Scholarships (read only) | none | n/a | none | `admin_catalogue_v1` (Curator) | **G5** |
| **UniTrace** | Processing journey (read only) | none | n/a | none | `admin_record_journey_v1` (Curator) | DataOps owns coverage |

## B. Gaps, most important first

### G1. "Paused" does not mean paused · UniControl

- Engine control shows a university as **Paused**. The pause is one check, `security.engine_pick_ok_v1`. COORD-S1 and S1-Build have already recorded that four producers and `d74_job_batches_v1` do not use it.
- **New finding:** the new Admin's **Run now** does not use it either. `ondemand_preview_v1`, `university_run_start_v1` and `workflow_attach_v1` contain no pause check. The preview lists every other rule the run goes past, and says nothing about a pause. **A Platform Admin could start a full run for paused Curtin with no warning.**

**Correction (S1-Build):** add this path to Engine-V741-ProviderPauseEnforcement. The preview returns `paused` and the run is refused until Resume. The screen then shows the reason. Until that ships, the Engine control text should say which steps a pause covers.

**Tests:** paused university: preview says so, run refused, nothing queued. Active sibling unchanged.

### G2. The screen that activates a mapping may be unreachable · UniScout / UniFinder

- The current Admin retired its adapter steps and sends people to the new Admin's Universities & mappings.
- That screen can only be opened through `admin_mapping_overview_v1`. **No definition of that function is checked in** ([check](rpc-definition-check.py), [result](rpc-definition-check.result.txt)).
- If it is not released, the screen reads "Not switched on yet", and **activate, roll back and edit cannot be reached in either Admin** (A3). If it exists only on live, that is an unrecorded production function.
- The same applies to `admin_jobs_overview_v1` (Jobs), `admin_inbox_v1` and `admin_inbox_act_v1` (Requests), `admin_control_state_v1` and `admin_prefs_v1`. `admin_evidence_v1` and `admin_sources_v1` are only named for screens not built yet.
- The Portal has none missing (26 functions). The current Admin has none missing (245).

**Correction (S1-Build):** state for each of the six whether it is live. Check in the definition, or release it. No screen change.

### G3. The configuration panel opens on the latest version, not the one in use · UniScout / UniFinder · A5

It opens on the newest version, often a draft. It marks "latest" but never says what each field runs on now. **Correction:** one line above the version list: "In use now: fees v3, intakes v2." The data is already on the screen.

The panel also says a saved version is "never switched on from here". That stays untrue while the recorded `max(version)` defect lets a qualified version take effect. It becomes true when #2266 ships.

### G4. Activation does not warn about a failed comparison · UniScout / UniFinder · A4

The server checks only that the version's state is "qualified". The version's own record can say "Failed" or list disagreeing fees, and the confirm step does not mention it. **Correction:** repeat those facts in the confirm step. Do not block; the decision stays with the Platform Admin.

### G5. New Admin catalogue: fee without currency or year, and missing lists · UniPublish · A1, A2, A7

- Courses shows **42565**. The current Admin shows "A$42,565 (2027) · basis". The read already sends currency, year and basis.
- Course details silently drop every list, so fees and intakes are missing. They also stop at 40 fields with no notice.
- Courses does not fit a phone, because the table uses a style name that has no rules.

**Correction:** `admin/src/screens/Catalogue.jsx` only: format the fee, list arrays, say when fields are cut, and use the existing `grid` table style.

### G6. Admission diagnostics shows 40 classes and hides the rest · UniAdmit

`AdmissionDiagnosticsView.jsx` line 84 cuts the list at 40 with no notice. **Correction:** say "40 of N", with Show all. The file is outside #2263; COORD-S1 confirms the owner.

### G7. Publication control uses browser pop-ups for reasons · UniPublish

The reason is typed into a browser prompt with a ready-made code, so a person can accept it without reading. Errors appear as raw text. Preview, token, role and read-back are sound. **Low priority. Defer past 20 Dec.**

## C. Controls that behave correctly

Keep these as regression cases: batch decisions need a typed confirmation and report a mismatch; a manual link shows its lock and how to release it; the record trace separates "returned", "populated" and "verified"; a Curator cannot open a Platform Admin screen (A6); a passed version can be reviewed and rolled back (A8).

## D. Mockups for the gaps

```text
G3  Configuration
    In use now: fees v3 · intakes v2
    Version [ v5 · draft (latest) v ]

G4  Activate fees v4 for Example University?
    This version's own record shows: Against the pilot read: Failed; Fees disagree: 4.
    [ Activate ]  [ Cancel ]

G1  Run now · Example University
    Paused on Engine control since 15 Dec, 09:26. Reason: ...
    This run cannot start until the university is resumed.
    [ Close ]

G5  Bachelor of Business | 000000A | Example University | AUD 42,565 · 2027 · indicative annual
```
