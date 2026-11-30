# Native GDAM: L1 regulatory admission and L4 governed decisions (DW-06.N1, DW-03.N1)

**Owner:** S2-RM-Design (RM2), end to end.
**Programme control:** PC-20261130-NATIVE-GDAM (Platform Admin 30 Nov 2026 11:01 and 11:40 AEDT) and PC-20261130-S2-RM-END-TO-END (12:11 AEDT).
**Shared contract:** S1-Build DW-19.N1. s1398 is the native identity boundary; S1 accepted the RM2 claim on admin #1293, comment 7265916633.
**Code:** Pilot #1799, holding s1425, s1426, s1427 and s1428 with migrations `20261202050000`, `20261202051000`, `20261202052000` and `20261202053000`. These sit in the RM2 band and follow the S1 merge order: s1398, s1403, s1410, then s1425 to s1427.
**Status:** **live** (s1425 to s1428 from 30 Nov 14:23 AEDT; s1429 from 18:50). Pilot #1799 was merged by S1 as `55c246ec`; Deploy on merge, Security gates and Deployed UAT all succeeded. S1-Build holds labels, merge, deployment, production writes and the generated test register.

## 1. What it does

GDAM is the logical admission governance in front of the existing writers. It is not a new layer, queue or worker. Each authority keeps its own proof:

- **L1, a regulator register:** proof is the register edition and the row lineage (source, evidence, snapshot, and scheme:code).
- **L4, a governed decision:** proof is the decision row and its audit, with the acting module and actor.

### 1.1 L1 regulatory admission (s1425)

`security.layer1_regulatory_admit_v1` is now the register facts writer for course facts and registered fees. The service entrypoint `public.svc_layer1_apply_course_regulatory_facts` keeps its signature, grants and service-role check, and hands the call over. The only caller today is the AU worker `layer1-au-cricos-facts`, which is unchanged.

| Defect found in qualification | Resolution |
|---|---|
| A registered fee was written in AUD for any country | The currency comes from `security.fee_currency_resolve_v1`: the record's `fee_currency`, else the provider country's currency. An unresolved currency is counted and not written. |
| CA providers (`ircc_dli`) were looked up in the course scheme (`mtcu`), so no CA course matched | A record may give `provider_scheme`. Without it, the course scheme is used as before. The course must still belong to that provider. |
| An L1 admission did not reach the website or Zoho until another refresh ran | The courses whose current facts or registered fees changed are queued for the existing scoped search refresh (`search.course_refresh_request_v1`, job `search-course-refresh`). |
| Replaying an older edition superseded the newer one | Only strictly older rows and fees are superseded. An older edition is kept as history (`superseded`, `valid_to` = the next edition) and its fees are not rewritten. |
| An unchanged replay rewrote the stored hash | A row is unchanged when its stored values are the same, and its stored hash is kept. |
| ASCED field codes were read from any scheme | They are read for CRICOS only. Other schemes are counted as unmapped. |

**Destination gate (G2):** the new list `layer1.regulatory_admission_countries` is `["AU"]`. An applied run for another country is refused with `HELD:DESTINATION_NOT_RELEASED`. A dry run is open to every country. NZ and CA are qualified but not activated.

### 1.2 L4 governed decisions (s1426 and s1427)

- `security.gdam_l4_decision_admit_v1` is the adapter (s1426).
  - **Identity:** it refuses any API call. The function that called it, read from the server call stack, must be the registered caller of an enabled native module of layer `l4` with domain `l4_decision` in `pipeline.native_intake_modules` (s1398). That caller must be a SECURITY DEFINER function in `security` that no client role can execute.
  - **Protection:** it refuses to approve:
    - over a manual lock on the official URL, English, intakes or tuition (`HELD:MANUAL_LOCK`; the lock is kept);
    - an item that a newer pending item replaces (`HELD:NEWER_ITEM`);
    - an item that is already decided (`HELD:DECIDED_FINAL`).
  - **Writer:** it then calls `security.layer4_review_decide_impl` (md5 `55353f19…`, unchanged), whose curator and Platform Admin authority, domain dispatch and `pipeline.layer4_decisions` audit apply. It records the module, caller, rule, evidence, actor and result in `pipeline.admin_control_events` (area `gdam`).
- `security.native_l4_decision_admit_v1` is the native module `native-l4-decision` (s1427), registered in s1398's module register.
  - It never runs through the API, and it requires a rule name and a reason.
  - It decides only fields released in the new G2 list `layer4.native_decision_fields`, which is empty, so nothing is decided until a field is released.
  - It acts as the system automation account (`security.system_actor_id`, Decision 263) for one call, then restores the session actor.
  - AER items stay the Platform Admin's: the writer refuses any lower actor.
- No job calls the module, and no client role gets a new permission.

### 1.3 Onboarding: no duplicate provider (s1428, `20261202053000`)

Rolled-back rehearsal 46338335748 replayed existing register rows through the existing onboarding writers:

- **AU** `svc_layer1_apply_cricos_records`: idempotent; the locked `course_url` was kept.
- **NZ** `svc_layer1_apply_register_records`: the existing provider and course were found.
- **CA** scoped writer: refuses mtcu as a base identity. Correct.
- **CA** generic `svc_layer1_apply_register_records`: a row whose course scheme (mtcu) differs from its provider's scheme (ircc_dli) **created a duplicate provider and course**.

s1428 makes the generic writer check the country before it creates a provider: a provider registered under the same code in any scheme, or one with the same normalised name, is a **conflict**.

Rehearsal 46338644258 after the change:
- **CA:** `conflicts 1`, nothing created.
- **NZ:** a duplicate name is a conflict; a new provider is created; a replay is unchanged.
- **AU:** unchanged.

### 1.4 Governed admission lineage in the record trace (s1429, Pilot #1809, `20261204051000`, live 30 Nov 18:50 AEDT)

A new read-only function, `security.gdam_course_lineage_v1`, adds a `governed_admission` key to the record trace (`security.pim_record_trace_v1`). It shows the L1 register editions (with the stored-copy SHA-256), registered fees and currency, register row state, retirements and the destination gate. It also shows the L4 decisions, with the GDAM module and rule when a native module decided, plus locks and open refreshes.

Rehearsal 46351734798:
- **AU 106405J:** the 2 Nov and 30 Sep edition chain, with evidence SHA-256 `110ecc9c…`.
- **NZ 104040:** row `9241|104040`; destination not released.
- **Native decision made inside the transaction:** shown with the module, rule and caller.

### 1.5 Not changed

The following are not changed:

- the AU worker, departures (`security.layer1_plan_finish_v1` and its approval hold) and the 7,588 manual locks;
- `layer4_review_decide_impl`, existing decisions and historical editions;
- the consumer API (75/48), jobs (cron ≤ 140), spend and tables. The only additions are three functions, two settings and one module row.

## 2. Acceptance evidence

### 2.1 Rolled-back rehearsals

Every rehearsal ended in `CF-DRYRUN-ROLLED-BACK`, so nothing was kept.

| Run | Scope | Result |
|---|---|---|
| 46327437734, 46327788159 | The existing writers before any change: AU positive, negatives, protected departures, L4 lineage and negatives | Found the three NZ/CA and refresh defects above |
| 46331596743 | s1425 and s1426 (first version) | All checks passed |
| 46334565138 | s1425, s1426 and s1427 each on its own, then together with the fixture, on the live head `20261202030000` (s1398 live) | All four files passed and were rolled back (md5 00a17dd2, 6f2b49a3, 5cf710f1; probe 50edeb3d) |

### 2.2 Fixture cases

| Case | Expected | Observed |
|---|---|---|
| AU CRICOS 106405J (02880B, URLs locked): replay of the held 2 Nov edition | Unchanged; hash `e86b006b` kept; no refresh queued | `fact_unchanged 1`, `fee_unchanged 3`, refresh 0 |
| New 30 Nov edition (weeks 4→5, tuition 7000→7100) | Supersede 1 observation and 3 fees; create 1 + 3; queue 1 course | As expected; `search_refresh_courses 1` |
| Consumer readback | website_v2 shows the new registered fee after the production scoped refresh | 7000 before, **7100 `regulatory_registered`** after |
| Replay of the 2 Nov edition after 30 Nov | Kept as history; the current row and fees untouched | `fact_historical 1`, `kept 1`, `fee_historical 3`; current row 30 Nov; fees 7100 |
| Unheld 15 Nov edition | Stored as `superseded`, `valid_to` 30 Nov; current row unchanged | As expected (6 observations, 1 current) |
| NZ nzqa 104040 | Dry run matches; applied run refused; an in-transaction release writes NZD | `HELD:DESTINATION_NOT_RELEASED`; NZD 25,000; NZ field code unmapped |
| CA mtcu 20505 (provider ircc_dli) | No match without the scheme pair; a match with it; refused when applied; CAD; an unknown currency unresolved | As expected |
| Negatives | Wrong provider, evidence/source mismatch and no service role are refused; the admission function is not callable by API roles | All refused; privileges false |
| Protected departures (run 802d8928) | Held: 701 > 504 | Held/701 |
| L4 through the native module | A field not released, a direct adapter call, API claims, another session actor, a bad rule, a decided item, a manual lock and a newer item are all refused; the session actor is restored | All refused: `HELD:FIELD_NOT_RELEASED`, `NATIVE_REFUSED` (direct call from `inline_code_block`, API claims, another actor), `INVALID_INPUT` rule, `HELD:DECIDED_FINAL`, `HELD:MANUAL_LOCK`, `HELD:NEWER_ITEM`; session actor afterwards: none |
| L4 positive, rolled back (item d6850696, official course URL) | Approved by the system actor; the gdam audit row holds the module, rule and caller; canonical URL and refresh signal match; replay refused | Approved by actor `c0ffee00…150`, reason `[native-l4-decision rule l4-link-accept-v1] …`; 1 gdam audit row (module `native-l4-decision`, rule, caller); canonical URL equal, 1 search refresh signal; replay `HELD:DECIDED_FINAL`; module register row as specified |

### 2.3 Final rehearsals

The latest is **46337524686**, run after the call-stack reader change on main `68dbd06`: each migration on its own, then the full L1/L4 fixture plus the call-stack cases. All four files ended in `CF-DRYRUN-ROLLED-BACK`.


Run 46334565138 on the live head `20261202030000`:

- **Totals:** locks 7,588 before and after; departures still held (701); consumer API 75/48 (post-checks).
- **API access:** none of the three functions can be executed by an API role.

### 2.4 Native call-stack semantics (measured; for the s1398 boundary)

Rolled-back rehearsals 46337213956 and 46337524686, on the live head `20261202031000`. The probe functions were in `security`, had no client grants, and were registered in-transaction only.

| Call style in the caller | Frame between the callee and the caller | Live s1398 | s1426 (`security.native_caller_frame_v1`) |
|---|---|---|---|
| `r := f(…)`, simple expression | none | passes | passes |
| `return f(…)` | none | passes | passes |
| `perform f(…)` | `SQL statement "SELECT f(…)"` (one line) | **refused** | passes |
| `select f(…) into r` | `SQL statement "select f(…)"` (one line) | **refused** | passes |
| a call spanning several lines | a multi-line statement frame | not measured | refused (fail closed) |
| an unregistered spoof with a forged frame line in a comment | — | — | refused |
| a direct call from a DO block | — | — | refused |

**How s1426 reads the caller.** It takes the direct frame, or the frame after one single-line statement frame, and compares it to the register by equality. A forged frame line needs its own line inside a multi-line statement, and that shape is refused, so modules write the boundary call on one line.

**Threat model.** The check proves which trusted internal function is calling. A role that can create SECURITY DEFINER functions in `security` can also edit the register, so it is outside what this check defends against.

**s1398 patch.** A minimal patch for S1's own release was posted on admin #1293 (comment 7266553231). It applies against the bases `48fb1f2c` and `463ecf2a`, and S1 sequences it with s1410.

## 3. After deployment: RM2 independent read-back

1. Read the live definitions: md5 of the three functions, the entrypoint body, the two settings (`["AU"]` and `[]`) and the `native-l4-decision` module row. Confirm locks are 7,588, departures run 802d8928 is held, and the consumer API is 75/48.
2. The first unattended L1 cycle is the natural CRICOS weekly run on 2 Dec 2026 at 04:36 AEDT (`pipeline.refresh_policies` 6fc9e47e); the second is on 9 Dec. Check each run for:
   - reconciliation counts, including `fact_historical`, `fee_currency_unresolved` and `search_refresh_courses`;
   - observation and fee lineage for sampled codes;
   - queued and drained `search.course_refresh_requests`;
   - website_v2 and Zoho values for the sampled courses.

   An unchanged register is a terminal no-evidence result.
3. L4: no native decision runs until the Platform Admin releases a field in `layer4.native_decision_fields`. Until then, the proof is the module register, the refusal of a direct call, and existing human decisions left unchanged.

## 3a. Production read-back (RM2, 30 Nov 2026 14:40 AEDT)

**Applied migrations:** `20261202050000`, `051000`, `052000` and `053000`, in order after s1398, s1399, s1400 (`032000`), s1403 (`040000`) and s1410 (`041000`).

**Live definitions (md5)**

| Function | md5 |
|---|---|
| `security.layer1_regulatory_admit_v1` | `79499357` |
| `public.svc_layer1_apply_course_regulatory_facts` | `b721cb21` |
| `security.gdam_l4_decision_admit_v1` | `d74feb50` |
| `security.native_l4_decision_admit_v1` | `8e705c38` |
| `security.native_caller_frame_v1` | `02089f4f` |
| `public.svc_layer1_apply_register_records` | `61e7d7c4` |
| `security.layer4_review_decide_impl` (unchanged) | `55353f19` |

**Content checks:** currency resolution, scoped refresh, destination gate, entrypoint hand-off, the s1400 caller rule, the adapter's use of it, and the s1428 guard are all present.

**Settings and register:**
- `layer1.regulatory_admission_countries` = `["AU"]`
- `layer4.native_decision_fields` = `[]`
- module `native-l4-decision` / `l4` / enabled / `security.native_l4_decision_admit_v1(uuid,text,text,jsonb,text)`

**Privileges:** no API role can execute the admission function, the adapter or the module; `service_role` keeps the entrypoint.

**Protected state:** locks 7,588; active cron 137; AU departures run 802d8928 held (701); consumer API 75/48.

**Unattended activity so far:** gdam audit rows 0 and L1 refresh requests 0, as expected. No native field is released, and the AU register has not run since 17 Nov because the file hash has not changed. The first natural cycles are 2 Dec and 9 Dec at 04:36 AEDT.

## 3b. s1429 production read-back (RM2, 30 Nov 2026 18:47 AEDT)

S1 merged #1809 as `dc5a1ea`. Migration `20261204051000` is applied; the head is now `20261205030000`.

- **Definitions:** `security.gdam_course_lineage_v1` md5 `bd4898a2`, and no client role can execute it. `security.pim_record_trace_v1` md5 `7bf052ba` now carries `governed_admission`.
- **Live trace for AU 106405J:** destination AU released; 4 editions.
- **Unchanged:** `gdam_l1_lineage_check_v1` ok; locks 7,588; departures held at 701; consumer API 75/48.

## 3c. DW-05 binding recovery acceptance (complete, 30 Nov 2026 19:20 AEDT)

All results below were read from production, read only.

| Criterion | Evidence | Result |
|---|---|---|
| Persistent Holmesglen international bindings | **092390G:** bound to `…/bachelor-of-sport-business-int`, basis `manual`, identity `cricos_code`, read, bound 29 Nov 01:59 UTC, evidence `3492b66b`.<br>**120047J:** bound to `…/certificate-iii-in-pathology-pathology-collection-int`, basis `manual`, identity `cricos_code`, read, bound 29 Nov 01:59 UTC, evidence `a30ed353`.<br>Neither has changed since. | PASS |
| Three active regular-reader AER rows | 092390G: 1 active; 120047J: 2 active | PASS |
| Original structured receipt dispositions, no replay | DOT receipts `a3fb388a` (120047J) and `bbdfb97b` (092390G) are `compared`, set 29 Nov 06:07 UTC by the existing intake continuation (s1321). Neither was replayed. | PASS |
| 119494G held for its evidence hash discrepancy | DOT receipt `ab9aa844` is still `held`. 0 active AER rows, so nothing was admitted. The page binding (`title_match`, `exact_title`) is unchanged. | PASS (held) |
| Two unattended result-bearing cycles | The natural NZ focus cohort was remapped at 06:05 UTC. Job 47 then bound, unattended: 06:10 (28 of 153 rows), 06:15 (157 of 242), 06:20 (86 of 218), 06:25 (92 of 326). The five universities had 185 rows touched and 30 newly bound. | PASS |
| Identity negatives | Across every NZ tick since 06:00 UTC, 0 W31-protected rows were touched (`read` with `cricos_code`, `nzqa_code`, `adapter_code` or `manual` identity: AUT 182, Auckland 12 and Otago 4 held). 0 manual-basis rows were touched. Mismatch and ambiguous candidates were recorded, not bound. | PASS |
| Lock-neutral | Manual locks 7,588 before and after. No binding on a lock was written. | PASS |

**Not done, by design:** no forced re-read, no receipt replay and no lock bypass. Holmesglen's own remap is still due 28 Dec, and it was not forced.

**Note for the owner:** 092390G's canonical `course_url` is the domestic page, while its binding is the international (`-int`) page. This is outside DW-05, which covers the bindings. It is listed for S1-Data-Gaps, the official URL owner, and is not changed here.

### 3d. s1429 owner proof (trace, negative, cycle)

- **Trace:** in production, `security.pim_record_trace_v1` returns `governed_admission` for AU 106405J: AU released, 4 editions, evidence SHA-256.
- **Negative:** `authenticated` and `anon` cannot execute `security.gdam_course_lineage_v1` (`has_function_privilege` false).
- **Cycle:** the read is read-only and computed on demand. Its L1 values change only when a natural register cycle writes new editions, which will be checked on 2 Dec and 9 Dec together with `gdam_l1_lineage_check_v1`. Its L4 values change only when a decision is made.

### 3e. Location and contact pages are never a course page (s1430, Pilot #1826; 1 Dec 2026 02:05 AEDT)

**What was wrong (DW05, Academy of Diving 3887 / 2235).** Title search bound the provider's location pages as course pages. The read refused each one, and the binder moved to the next search result, which was another location page. Each step is a paid render:
- 3887 went `location.php?id=1` -> `location.php?id=22`;
- 2235 went `location.php?id=26` -> `p-locat.php?id=18`;
- 2 credits in total, with no evidence, identity or link from either page.

Measured live (read only):
- 10 earlier location or contact bindings at 9 providers ended as `identity_mismatch` after a read;
- 5 such pages are bound now (Academy of Diving 2, Xceed 2, WCE 1), all `needs_render`, with no identity, no lock and no active official link.

Holding two URLs would not stop the next rebind (S1-Build, admin #1293 comment 7281816733). The rehearsed hold in 7277984422 is withdrawn in favour of this rule.

**Rule.** The rule is the existing setting `pages.not_course_patterns` ("Never a course page", Settings › Pipeline settings › Course pages). `security.not_course_page_v1` reads it, and the trigger `coverage_page_refused_host` applies it in every binding lane, so there is no binder code change. Three patterns are added:

| Pattern | Catches |
|---|---|
| `/(p-)?locat(e\|ion\|ions)?\.php(\?\|$)` | location page scripts |
| `/(our-\|find-\|campus-)?locations?/?(\?.*)?$` | a trailing locations page |
| `/(find-us\|contact(-us)?(-[a-z0-9-]+)?)/?(\?.*)?$` | a trailing contact page |

Two kinds of address are kept and covered by regression cases in `s1430`:
- a campus inside a course address (SIT `.../course/<title>/campus/Queenstown`);
- a contact path with more parts after it (Trinity `.../contact/enrolments/international-students`, read by CRICOS code).

Against every row of `pipeline.coverage_course_pages`: 0 matches on a page read with an identity, set by hand or locked.

**Existing pages.** The 5 bound pages that match are blocked for their course and marked `mismatch` / `not_course_page`, with the next read cleared, as on 21 Oct (20261021235000). None has an active official link, so nothing reaches the consumer and no search refresh is needed.

**Qualification.** Rolled-back rehearsal 46445764290 passed (md5 `23f1a2ec`):
- patterns went from 4 to 7;
- both Academy of Diving courses became `mismatch` / `not_course_page` with no next read;
- 5 blocks were added;
- pages read with an identity that match: 0;
- locks stayed at 7,588.

The one remaining bound match is pre-existing and was left alone on purpose: MacEwan, a `journals.` address with an `official_url` lock.

**Checks.**
- G1: no job.
- G2: an existing setting, with its reason and an audit event.
- G3: 75/48 unchanged.
- No spend: the change stops renders.
- S1-Build releases it. After the deploy, RM2 reads back the setting and the five pages.

## 4. Open and not claimed

- **L1 route (agreed with S1, admin #1293 comment 7269492079).** L1 stays on the existing service entrypoint (the AU edge worker, with its own source, evidence and snapshot lineage). `native-l1-cricos` is not registered: a database-side L1 caller would need a staging table or queue, and the lineage is already proved from the observation rows.
- **Completion test.** DW-06.N1 L1 is recorded complete after the natural CRICOS cycles on 2 Dec and 9 Dec. The test is `security.gdam_l1_lineage_check_v1()` (S1 s1406) returning `ok = true` after each cycle, with observation counts that move. At 16:20 AEDT it showed 27,230 current and 32,236 superseded, 0 faults.
- Full onboarding completion (provider and course creation across destinations) is not established by these adapters. The AU onboarding writer `svc_layer1_apply_cricos_records` is unchanged and remains AU-only.
- NZ and CA register facts stay dry run only until the Platform Admin decides otherwise. That decision is not requested now.
- s1430 is used (Pilot #1826, version `20261208051000`). s1431 to s1434 remain reserved for RM2; further RM2 versions go above the live head.
