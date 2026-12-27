# Cutover readiness: what could stop it, and what we do first (COORD-S1, 26 Dec 2026, 15:02:12 AEDT)

Platform Admin, 26 Dec 14:58: "Progress update, i suspect at acceptance and cutover you gonna find roadblocks, better be prepared for it. How to do ondemand data gap filling."

## Where it stands
Gate C is ACCEPTED on run 8, with five conditions. (1), (4) and (5) are met, (3)'s baseline is equal, and (2), the reader test of build `ab625ae58695`, is open. There is no Untether-Cutover branch or pull request yet.

## Roadblocks, most likely first
| # | Roadblock | Evidence today | What we do | Owner |
|---|---|---|---|---|
| 1 | The reader deploy is refused by S1-Build's session safety check | Refused 25 Dec 15:30 and 26 Dec 13:44 | The Platform Admin approves it himself in the S1-Build chat, or starts the GitHub workflow. The rollback deploy and the cutover's own deploys are named in the same message, so a rollback is never stuck behind the same check | Platform Admin |
| 2 | The cutover change is not built | No branch; planned "after gate C" | Build it now as a draft, rehearse it rolled back, merge nothing | S1-Build |
| 3 | **The cutover would mark the on-demand tools as retiring** | The inventory's rule "unused" means no automatic caller. It classes `ondemand_api_v1`, `course_page_rebind_v2`, `unifinder_run_v1`, `gap_closure_summary_v1` and others RETIRE, and `ondemand-crawl` and `fee-schedule-etl` CONFIG-SOURCE. Sessions call them daily | Keep list below, reviewed into `scripts/untether/dispositions.json` before the re-run. A second check: no object named in the on-demand mandate, the pipeline guide or the lane mailboxes of the last 30 days may be RETIRE | S1-Build proposes; COORD-S1 reviews |
| 4 | **The guards stop every merge the moment they enforce** | The reviewed copy holds about 2,050 UNPLACED objects (1,464 functions); the allow-list fails on any | Enforce at the cutover against a recorded baseline: any new finding fails, and the count may only fall. Zero stays an exit criterion (UNTETHER-01 §8 item 4), so sign-off does not get easier | S1-Build; S1-Acceptance checks |
| 5 | The inventory re-run differs from the reviewed copy and stops the cutover | The 25 Dec re-run found 74 new objects and 37 class changes; more pull requests have merged since | Re-run now, review the difference today, and again just before the switch | S1-Build; COORD-S1 |
| 6 | Live data moves under the acceptance | The held list has already changed by one named row | No lane withdraws or replaces the 405 held fees before the switch. Any correction to them is named to S1-Acceptance first | All lanes |
| 7 | Rollback has never been tried | Only described | Rehearse switch and rollback on the rolled-back run. Roll back when any trigger below fires, without asking first | S1-Build |
| 8 | Migration numbers clash after the cutover | #2574 and #2578 already carry versions | The cutover takes its version last; both are renamed above it before they merge | S1-Build |
| 9 | S1 usage runs out in the middle | All lanes share the S1 allowance, reset Monday 28 Dec 15:00; it ran out on 21 Dec | Start the switch only with the whole sequence and a rollback in hand. If usage is short, admission lanes pause first and the switch waits for the reset | COORD-S1 |
| 10 | "Two unattended cycles" and the blind test have no set-up | Most scheduled jobs are off, so a cycle has no definition; the test needs a limited sign-in (56) | S1-Build proposes the cycle (which job, how many courses, what counts as a result) with the cutover draft; COORD-S1 sends the sign-in list the same day | S1-Build; COORD-S1; Platform Admin |

## Roll back at once if any of these is seen after the switch
1. The 405 held fees are not the same rows and amounts.
2. Any admitted 2027 fee, start, English score or link is lost without a receipt.
3. The Website or Zoho check fails, or `consumer-api-guard` raises a flag.
4. The first Admit now after the switch fails, or fills a value its page does not print.
5. Reader jobs stay open for more than 20 minutes.

Rollback is the switch back to the recorded earlier pointers and the previous reader build. Nothing is dropped for 14 days.

## Keep list (on-demand tools; CORE, never RETIRE)
Basis: Platform Admin 20 Dec 15:03, on-demand is a permanent tool kept apart from the engine (releases 77 and 80); 20 Dec 19:44, on demand, not schedules.

**API and admission:** `security.ondemand_api_v1`, `public.ondemand_api_v1`, `ondemand_api_key_issue_v1`, `public.svc_basic_admit_now_v1`, edge function `ondemand-run`.
**Capture and binding:** edge functions `ondemand-crawl` and `ondemand-reader-callback`, `declared_view_prepare_v1`, `declared_view_capture_v1`, `declared_view_capture_due_v1`, `declared_view_url_v1`, `first_party_sitemap_v1`, `course_page_bind_copy_v1`, `course_page_rebind_v1`, `course_page_rebind_v2`, `course_page_refind_v1`, `course_page_refind_report_v1`.
**Readers and UniFinder:** `unifinder_run_v1`, `unifinder_candidates_v1`, `unifinder_prompt_set_v1`, the settings `unifinder.calls_per_university`, `daily_cap_usd`, `retry_hours`, `sample_pages` and `universities_per_run`, `reader_rule_draft_save_v1`, `reader_rule_draft_review_v1`, `reader_rule_draft_activate_v1`, `admin_reader_rule_drafts_v1`, `aer_table_mapping_save_v1`, `uni_adapter_mapping_retire_v1`, `mapping_qualify_case_set_v1`, `mapping_case_verdict_v1`, `ai_route_v1`.
**Fees, calendars and entry:** `fee_schedule_register_v1`, edge function `fee-schedule-etl` until its replacement has filled a university, `pipeline.svc_pilot_submit_nonce`, `calendar_decision_record_v1`, `calendar_decision_record_evidence_v1`, `reader_job_admit_fees_governed_v1`, `reader_job_admit_intakes_governed_v1`, `aer_container_submit_v1`, `aer_decision_adapter_v1`, `aer_decision_adapter_run_v1`, `aer_decision_adapter_caller_v1`.
**Corrections and undo:** `value_withdraw_v1`, `value_restore_v1`, `intake_withdraw_by_read_v1`, `d74_receipt_withdraw_v1`, `intake_undated_retire_v1`, `course_previous_year_supersede_v1`, `course_fact_correct_v1`, `course_fact_correct_reverse_v1`, `course_offering_hold_v1`, `course_held_v1`, `course_archive_service_v1`, `course_restore_service_v1`, `aer_matrix_machine_withdraw_v1`, `golden_specimen_refresh_v1`, `golden_specimen_recheck_held_v1`.
**Measuring:** `gap_closure_summary_v1`, `course_coverage_build_v1`, `field_absence_classify_v1`, `read_needed_v1`, `read_due_v1`.

A function on this list that the engine truly replaces is retired only after the replacement has filled a university on demand.

## On-demand gap filling through the cutover
It keeps running. It pauses only (a) for the 20-minute reader test, (b) for a phase 4 pin if one is ever needed again, and (c) from one hour before the switch until the first Admit now after it passes.

Signed: COORD-S1

## Addendum, 26 Dec 2026, 15:45 AEDT (COORD-S1 hourly run): S1-Acceptance's 15:22 conditions adopted (release 244)
- **Keep list:** also written into UNTETHER-01 §4 as a dated amendment. CORE is not exempt from the literal guard: `fee-schedule-etl` and every CONFIG-SOURCE edge function kept stay open against exit item 4 until their literals are gone. Added: `fee_schedule_register_v2`, `reader_job_admit_fees_governed_v2`, `reader_job_admit_intakes_governed_v2`, `first_party_sitemap_v1`, `course_page_refind_report_v1`, `intake_dates_plan_v3`, `intake_dates_apply_governed_v1`, `on_demand_open_v1`, `on_demand_scope_v1`, `on_demand_close_v1`, `public.admit_now_status_v1`; S1-Build posts the class of the 17 routes S1-Acceptance named.
- **Guard baseline:** a list of names and literal findings (not counts), taken from the re-run just before the switch; a new name only with the Platform Admin's approval by name; written into UNTETHER-01 phase 7; item 4 signed only at zero.
- **More rollback triggers:** (6) switched-on configuration differs from the pinned set; (7) running reader build is not `ab625ae58695`; (8) a held or failed read withdraws or replaces a live value; (9) reader jobs fail or hold at a clearly higher rate than the previous 24 hours (number set with the draft); (10) a manual lock changes, the G3 surface is not 75/48, or an unnamed active job appears; (11) an allow-listed on-demand route errors on its first call. Trigger 1 is both md5 values of the 405-row baseline; trigger 2 compares with a count and fingerprint of admitted 2027 fees, starts, English scores and links taken just before the switch.
- **Rollback trigger (12)** (S1-Acceptance, 26 Dec 19:49; adopted in release 255 §6): the number of universities with a runnable fee module, or a runnable intake module, falls after the switch. Record both numbers just before the switch. The switch also waits until those numbers are back to their level before 17:01 on 26 Dec, or COORD-S1 names each university that is not.
- **Rollback:** list every write receipt between switch and rollback; check each against its page or reverse it. The watch runs until the first Admit now passes for three universities (one fee schedule PDF, one web fee table, one course page), then daily for 14 days.

Signed: COORD-S1

## Update 26 Dec 2026, 16:01:55 AEDT (COORD-S1)
- **Row 2 is done in part.** Draft Pilot #2579 holds the keep list, the guards, the switch and the rollback; both directions passed a rolled-back rehearsal (run 51898377680).
- **New row 11, the largest: no live route calls the new read operations.** The cutover needs a dispatcher from job to operation to the existing writers (release 245 §3). The 28 Dec target is withdrawn until S1-Build sizes it.
- **New row 12: the 14 global fee and date keys** run 8 used are `rolled_back` and cannot be activated; saved again with identical values, then reviewed (release 245 §4).
- **Row 3, tightened:** nothing is marked retiring until its replacement has read and written live.

## Update 27 Dec 2026, 22:58 AEDT (COORD-S1): what 30 December now delivers
- **The fee-list operation only, and only for lists proved in run 8: four** (ACU, Charles Sturt on-campus, NIDA, Newcastle undergraduate). Every other list and every other operation stays on today's reader until its own step (releases 320 and 321).
- **It proves the new route live; it is not the end of the untethering.** S1-Build sized all families together at about 9 to 10 work runs, against about 3 for the fee step.
- **Open before the switch:** release 319 §2; the dispatcher and pointer; a switch function that allows a second step (321 §5); condition (6) on the four lists; S1-Acceptance's review.
Signed: COORD-S1

## Named exception, 28 Dec 2026, 01:24 AEDT (COORD-S1): Federation and the 405 held fees
- Federation's 12 old-edition fees are being corrected under release 323's named exception. After S3-FieldConfig-2's PASS on Federation v26, the protected cohort is **394 unchanged + 9 replaced = 403**, with **116454F and 116470F named empty** until the fee reader stops taking the semester column (113565A was never in the 405).
- Rollback trigger 1 keeps reading the **old pinned 405 baseline** until S1-Acceptance has taken the new ID and ID/amount fingerprints and pinned the 403 + 2 baseline. The trigger itself does not change; no wrong price is restored to make 405.
Signed: COORD-S1

## Step runbook line, 28 Dec 2026, 03:40 AEDT (S1-Build, COORD-S1 release 330 §2)
- **A second try after a rollback needs a fresh manifest.** The rollback returns every read pointer the step set to `old`, and the pointer rows stay. The switch compares each pointer with the state its manifest expects, so the first manifest (which expected no row) is refused as a whole. For a second try, make a new manifest whose pointers each expect the row the rollback left (`old`, read from the live pointer table after the rollback), and check it with S1-Acceptance as the first one was. (The step 2 manifest, with its pointers and their `expect`, is still being built on #2579.)
- **Register rows after a rollback:** a register row the switch added or changed is restored (or removed, if the switch added it) only when every column is still as the switch left it. Any later edit (purpose, layer, note, dates, replacement) keeps the row as it is, and the rollback receipt lists it under `skipped`. Work through that list by hand after the rollback.

## Step 1 runbook lines, 28 Dec 2026, 07:22 AEDT (S1-Build, COORD-S1 releases 334 §3 and §4, 338 §1)
- **Two pointers.** Step 1 points ACU (`acu_2027`) and NIDA (`nida_bfa_intl_2027`) `core`. Charles Sturt and Newcastle stay `old`; they are the next step, with provider drafts 37, 40 and 43. Manifest: `coord-s1/2026-12-28/STEP1-FEE-MANIFEST.json`, two pointers, md5 **837120b5** (08:28, release 339 §1: NIDA's proof copy 242b5be5; was 1571f30a, and 26e97ca3 with four).
- **Order in the switch window (COORD-S1's go in the same hour):** (1) activate drafts 61 to 71 with `security.reader_rule_draft_activate_v1`; (2) re-read each pointer's fee rules digest live; if it differs from the manifest's `fee_rules_digest_at_switch`, the switch refuses; (3) `security.untether_cutover_switch_v1` with the manifest.
- **If the switch refuses** (digest difference or pointer refusal): roll back drafts 61 to 71 with `security.reader_rule_draft_rollback_v1` in the same window, so no new active fee rule outlives a refused switch.
- **Rollback after a committed switch, in this order:** `security.untether_cutover_rollback_v1` (s2197), **then** `security.reader_rule_draft_rollback_v1` on 61 to 71. Afterwards check: fee rules digests back to before (ACU b316398e, NIDA 859afccb), no `core` pointer, no live switch, fee values and the active fee count back to before, and every write receipt between switch and rollback checked against its page or reversed.
- **Not back after a rollback, by design (338 §1 (i)):** the fee D74 judgement keys. `security.d74_judgement_key_v1` hashes every global `fees`/`all` reader-rule row as id:state:retired_at, and the rolled-back rows stay in the table. About 19,094 fee judgement rows at 34 providers (read 28 Dec 05:31) are re-judged; this writes no value. Do a rollback in a quiet window.
- **Not undone by either rollback:** the writer's evidence refresh. On ACU it moves about 97 to 98 fee rows' evidence to the cited copy, amounts unchanged (Newcastle about 24 when it is pointed). Today's route makes the same moves.
- **A second try after a rollback** needs drafts 61 to 71 saved and qualified again (an author and a reviewer), because a rolled-back draft is `rolled_back`, not `qualified`; and a fresh manifest whose pointers expect `old` (line of 03:40 above).
- **NIDA writes only when the request cites the copy its exact schedule qualification names** (242b5be5, which the manifest's NIDA proof names since 08:28, release 339 §1; same SHA-256 as the newer copy 58d0b028) **and names its codes** (6 rows, under the edge function's floor of 10 otherwise). Otherwise the apply refuses and writes nothing.
- **Proof (rolled back):** db-integration-test run 52165871395 on probe branch `s1-build/step1-blank-probe` (test md5 030e809f, with both #2579 migrations): two-pointer switch; ACU 084317F's 2027 fee (32,552) taken out of `active` in the block and refilled by the core route with the same amount and one receipt (read: route `core`, build ab625ae58695, rule digest 7f77bd89, copy 20acca4c), read back on the website and Zoho payloads, reversed by its own receipt; no other value written; digests, pointers, fee values and count back.

## Step 1 runbook lines, 28 Dec 2026, 08:28 AEDT (S1-Build, COORD-S1 release 339 §1 to §3)
- **Manifest (339 §1):** NIDA's `proof.evidence_id` is the copy its exact schedule qualification names, `242b5be5-a298-418a-9185-85ea096ec6d7` (same URL and SHA-256 13f9f991 as 58d0b028). Pointers and the four bound values unchanged; the proof is stored with the pointer and is not one of the values the route compares. md5 **837120b5**. The qualification and the edge function's floor are unchanged.
- **After any rollback of the switch, list every fee receipt written while the switch was on (339 §3).** The rollback records every receipt since the switch in its own row (`pipeline.untether_cutovers.prior -> receipts_since_switch`); this query turns that into receipt id, course, amount and route, and is what S1-Acceptance checks (a changed judgement key offers refused rows again). Put the switch's cutover id for `<cutover>`:

  ```sql
  select e.id receipt, c.course_code course, e.detail -> 'after' ->> 'amount' amount,
         coalesce(e.detail -> 'read' ->> 'route', 'old') route, e.action
    from pipeline.untether_cutovers u
    cross join lateral jsonb_array_elements(u.prior -> 'receipts_since_switch') x
    join pipeline.admin_control_events e on e.id = (x ->> 'id')::bigint
    join catalogue.course_fees f on f.id = (e.detail ->> 'row_id')::uuid
    join catalogue.courses c on c.id = f.course_id
   where u.direction = 'rollback' and u.of_cutover = <cutover> and e.detail -> 'after' ? 'amount'
   order by e.id;
  ```

  Evidence moves (`evidence_refresh_v1`) change no amount and are left out by the last condition; count them separately from the same list by `e.action`.
- **Proof (rolled back, 339 §2 and §3):** db-integration-test run **52173999398** on probe branch `s1-build/step1-values-probe` (test md5 c0b62fef, both #2579 migrations, manifest md5 837120b5). See "ACU 084317F proof" below.

### ACU 084317F proof (for S1-Acceptance's (f); release 339 §2)
Each projection is read with `security.c23_course_payloads_v1` (`website_v3_course(code, 'IN')`, `zoho_v3_course(code)`), which serve the published search document. Each field is compared as a value: `item.course_code`, `item.tuition.year`, `.currency`, `.basis`, `.amount` (and Zoho `item.cricos_course_code`). No substring.

| State | Website | Zoho |
|---|---|---|
| Before the blank | 084317F · 2027 · AUD · annual · 32552.00 | 084317F · 2027 · AUD · annual · 32552.00 · CRICOS 084317F |
| Blank (row 0041cba6 `inactive`, published by `security.gdam_publish_v1`, head advanced) | 084317F · no year · AUD · course_total · 32552.00 | same |
| After the core route's refill (the writer's own publication, head advanced) | 084317F · 2027 · AUD · annual · 32552.00 | 084317F · 2027 · AUD · annual · 32552.00 · CRICOS 084317F |
| After the reversal by its own receipt | 084317F · no year · AUD · course_total · 32552.00 | same |

- While the 2027 fee is blank, both projections fall back to an older undated row with **the same amount** (32,552, basis `course_total`, no year). An amount-only or substring check cannot tell blank from filled; the year and basis comparisons do.
- **The receipt as stored:** id 464790, area `fees`, action `pilot_write_v1`, target and row dbb53020-b0e4-495e-9971-f3eca3028e85 (a new row; the blanked row 0041cba6 stays `inactive` until it is put back), before null. `read`: operation `fee_schedule_block`, op_version 1, route `core`, build `ab625ae58695`, rule_digest `7f77bd89dcf272334ff5cb0e1eea0b09178fdb916f546fe0d314de33a44c0332`, sha256 `20acca4c33714a5bf370d82793e78eb918d8937ac1fc2824330fe7d34c63f0e2`, evidence_id `3783606d-abd7-46cd-ab7f-7dc9692c6ec3`, request_id `s1-build-step1-e2e:acu_2027`. `after`: course 627e0352, fee_year 2027, fee_type `provider_current_tuition`, audience `international`, currency_code AUD, basis annual, amount 32552, status active, evidence 3783606d. Each read value equals the ACU pointer's in the manifest.
- **The receipt list after the rollback (the query above, in the block):** 110 receipts listed (11 `set` for the activations, 1 `pilot_write_v1`, 97 `evidence_refresh_v1`, 1 `d74_receipt_withdraw`); fee writes: one, receipt 464790, 084317F, 32552.00, route `core`.
- Otherwise as run 52165871395: ACU applied 1 of 105 rows, 97 evidence moves; NIDA refused (`NO_BLANK_OR_OLDER_VERIFIED_FEE_ROWS`), wrote nothing; after s2197's rollback and the draft rollback 61 to 71, fee rules digests back (ACU b316398e, NIDA 859afccb), no `core` pointer, no live switch, fee amounts and the active fee count back. ACU 106765G is not used as proof.


## Step 1 runbook lines, 28 Dec 2026, 09:41 AEDT (S1-Build, COORD-S1 release 342 §1): what a real rollback leaves behind, and the check that expects exactly that
Runbook text only; #2579 stays at f2801d9a. This replaces the "Afterwards check" list of the 07:22 line above. Run 52173999398 showed two outcomes the test reported but did not assert: `fp.back` false and `fee.ev` false. Both are expected, and the check below names them exactly, so an expected difference does not start a second rollback and a real difference is not hidden.

**Left behind by a real rollback, by design:**
1. **Global reader rule rows.** Activating drafts 61 to 71 changes global `fees` rows of their eleven rule keys, and the draft rollback does not return those rows to their earlier `state` and `retired_at`. The fingerprint of global `fees`/`all` rows (id:state:retired_at) therefore stays different, and the fee D74 judgement keys with it (07:22 line: about 19,094 rows re-judged, no value written). The active rule of each key, and the fee rules digests, do come back.
2. **ACU fee evidence.** The switch's evidence refresh (`evidence_refresh_v1`, 97 rows in the rehearsal) moves active ACU fee rows to the cited copy 3783606d with the amount unchanged. Neither rollback moves them back.

**Just before the switch, save two lists with the step record:**

```sql
-- (A) global fees/all reader rules
select r.id, r.field, r.rule_key, r.state, r.retired_at, md5(r.value::text) v
  from pipeline.reader_rules r where r.scope = 'global' and r.provider_id is null and r.field in ('fees', 'all') order by r.id;
-- (B) active fees of the step's providers (ACU and NIDA), one row each
select f.id, c.provider_id, f.evidence_id, f.amount from catalogue.course_fees f join catalogue.courses c on c.id = f.course_id
 where c.provider_id in (<ACU provider id>, <NIDA provider id>) and f.status = 'active' order by f.id;
```

**After the rollback, the check (every count must be 0; put the saved lists in `before_rules` and `before_fees`):**

```sql
with keys as (select distinct field, rule_key from pipeline.reader_rule_drafts where id between 61 and 71),
now_rules as (select r.id, r.field, r.rule_key, r.state, r.retired_at, md5(r.value::text) v
                from pipeline.reader_rules r where r.scope = 'global' and r.provider_id is null and r.field in ('fees', 'all')),
changed as (select n.* from now_rules n left join before_rules b on b.id = n.id
             where b.id is null or b.state is distinct from n.state or b.retired_at is distinct from n.retired_at),
act as (select k.field, k.rule_key,
               (select array_agg(n.v order by n.v) from now_rules n where n.field = k.field and n.rule_key = k.rule_key and n.state = 'active' and n.retired_at is null) a_now,
               (select array_agg(b.v order by b.v) from before_rules b where b.field = k.field and b.rule_key = k.rule_key and b.state = 'active' and b.retired_at is null) a_before
          from keys k),
now_fees as (select f.id, c.provider_id, f.evidence_id, f.amount from catalogue.course_fees f join catalogue.courses c on c.id = f.course_id
              where c.provider_id in (select distinct provider_id from before_fees) and f.status = 'active')
select
  (select count(*) from changed c where (c.field, c.rule_key) not in (select field, rule_key from keys))        as rule_rows_changed_outside_drafts_61_71,
  (select count(*) from act where a_now is distinct from a_before)                                              as draft_keys_active_value_not_back,
  (select count(*) from before_fees b full join now_fees n on n.id = b.id where b.id is null or n.id is null)    as fee_rows_added_or_gone,
  (select count(*) from before_fees b join now_fees n on n.id = b.id where n.amount is distinct from b.amount)   as fee_amounts_changed,
  (select count(*) from before_fees b join now_fees n on n.id = b.id
    where n.evidence_id is distinct from b.evidence_id and n.evidence_id is distinct from '3783606d-abd7-46cd-ab7f-7dc9692c6ec3') as evidence_moved_elsewhere;
```

- **Expected, and not a trigger:** `changed` rows of the draft keys (the fingerprint differs); ACU rows whose evidence moved to 3783606d. Their number must equal the `evidence_refresh_v1` receipts in the receipt list (339 §3 query, counted by `e.action`; 97 in the rehearsal). Record both numbers.
- **A real difference:** any count above not 0, a NIDA row with moved evidence (NIDA writes nothing in step 1), or a moved-evidence count that differs from the receipt count. Do not roll back again: stop, keep the switch off, and send the result with both saved lists to COORD-S1 and S1-Acceptance.
- Also still checked as before: fee rules digests back (ACU b316398e, NIDA 859afccb), no `core` pointer, no live switch, and every write receipt between switch and rollback checked against its page or reversed.
- **A fee write kept after its page check** (a receipt S1-Acceptance passes rather than reverses) shows in `fee_rows_added_or_gone` and `fee_amounts_changed`. List those receipt rows by id beside the result; any other row counted there is a real difference. The check was run read-only at 09:41 with the live state as both lists: every count 0, 11 draft keys.

## Step 1 runbook lines, 28 Dec 2026, 10:48 AEDT (S1-Build, COORD-S1 release 344 §1): the after-rollback check both ways, and the evidence moves row by row
Runbook text only; #2579 stays at f2801d9a. This replaces the two saved lists and the "After the rollback" query of the 09:41 lines above; the 09:41 text on what a real rollback leaves behind, and what to do on a real difference, stands. SS-Programme-Control (10:16) found that the 09:41 `changed` set started from today's rows and compared only `state` and `retired_at`, so a rule row that was gone after the rollback, or a row outside drafts 61 to 71 whose value, field or key changed with the same state and timestamp, was not counted; and that the evidence check counted moves instead of matching them.

**Just before the switch, save two lists with the step record** (ACU `030992c3-72c6-452d-8a3b-10ceb0fd77f2`, NIDA `ec5e44d4-33c9-4d0f-89b1-02fce066d591`):

```sql
-- (A) global fees/all reader rules, every column the check compares
select r.id, r.field, r.rule_key, r.state, r.retired_at, md5(r.value::text) v
  from pipeline.reader_rules r where r.scope = 'global' and r.provider_id is null and r.field in ('fees', 'all') order by r.id;
-- (B) active fees of ACU and NIDA: evidence, amount and period (basis and fee year)
select f.id, c.provider_id, f.evidence_id, f.amount, f.basis, f.fee_year from catalogue.course_fees f join catalogue.courses c on c.id = f.course_id
 where c.provider_id in ('030992c3-72c6-452d-8a3b-10ceb0fd77f2', 'ec5e44d4-33c9-4d0f-89b1-02fce066d591') and f.status = 'active' order by f.id;
```

**After the rollback, the check.** Put the saved lists in `before_rules` and `before_fees`, and the rollback's cutover id for `<cutover>`. Every count must be 0.

```sql
with keys as (select distinct field, rule_key from pipeline.reader_rule_drafts where id between 61 and 71),
now_rules as (select r.id, r.field, r.rule_key, r.state, r.retired_at, md5(r.value::text) v
                from pipeline.reader_rules r where r.scope = 'global' and r.provider_id is null and r.field in ('fees', 'all')),
-- both ways: a row gone, a row added, or any of field, key, state, retired_at, value changed; left out only when every side present is a draft key
rules_diff as (select coalesce(n.id, b.id) id from before_rules b full join now_rules n on n.id = b.id
                where (b.id is null or n.id is null or b.field is distinct from n.field or b.rule_key is distinct from n.rule_key
                       or b.state is distinct from n.state or b.retired_at is distinct from n.retired_at or b.v is distinct from n.v)
                  and not ((n.id is null or exists (select 1 from keys k where k.field = n.field and k.rule_key = n.rule_key))
                       and (b.id is null or exists (select 1 from keys k where k.field = b.field and k.rule_key = b.rule_key)))),
act as (select k.field, k.rule_key,
               (select array_agg(n.v order by n.v) from now_rules n where n.field = k.field and n.rule_key = k.rule_key and n.state = 'active' and n.retired_at is null) a_now,
               (select array_agg(b.v order by b.v) from before_rules b where b.field = k.field and b.rule_key = k.rule_key and b.state = 'active' and b.retired_at is null) a_before
          from keys k),
now_fees as (select f.id, c.provider_id, f.evidence_id, f.amount, f.basis, f.fee_year from catalogue.course_fees f join catalogue.courses c on c.id = f.course_id
              where c.provider_id in (select distinct provider_id from before_fees) and f.status = 'active'),
moved as (select n.id, n.provider_id, b.evidence_id before_ev, n.evidence_id after_ev
            from before_fees b join now_fees n on n.id = b.id where n.evidence_id is distinct from b.evidence_id),
-- the evidence_refresh_v1 receipts written while the switch was on (the rollback's own list, 339 §3), row by row
refresh as (select (e.detail ->> 'row_id')::uuid row_id, (e.detail #>> '{before,evidence_id}')::uuid before_ev, (e.detail #>> '{after,evidence_id}')::uuid after_ev
              from pipeline.untether_cutovers u
              cross join lateral jsonb_array_elements(u.prior -> 'receipts_since_switch') x
              join pipeline.admin_control_events e on e.id = (x ->> 'id')::bigint
             where u.direction = 'rollback' and u.of_cutover = <cutover> and e.action = 'evidence_refresh_v1')
select
  (select count(*) from rules_diff)                                                                             as rule_rows_differing_outside_drafts_61_71,
  (select count(*) from act where a_now is distinct from a_before)                                              as draft_keys_active_value_not_back,
  (select count(*) from before_fees b full join now_fees n on n.id = b.id where b.id is null or n.id is null)    as fee_rows_added_or_gone,
  (select count(*) from before_fees b join now_fees n on n.id = b.id
    where n.amount is distinct from b.amount or n.basis is distinct from b.basis or n.fee_year is distinct from b.fee_year) as fee_amounts_or_periods_changed,
  (select count(*) from moved where after_ev is distinct from '3783606d-abd7-46cd-ab7f-7dc9692c6ec3')          as evidence_moved_elsewhere,
  (select count(*) from moved where provider_id = 'ec5e44d4-33c9-4d0f-89b1-02fce066d591')                       as nida_rows_moved,
  (select count(*) from moved m where not exists (select 1 from refresh r where r.row_id = m.id and r.before_ev = m.before_ev and r.after_ev = m.after_ev)) as moves_without_their_receipt,
  (select count(*) from refresh r where not exists (select 1 from moved m where m.id = r.row_id and m.before_ev = r.before_ev and m.after_ev = r.after_ev)) as receipts_without_their_move;
```

- **What the evidence counts mean:** the set of ACU rows whose evidence moved must be exactly the set the `evidence_refresh_v1` receipts name (same row, same evidence before, same after, 3783606d), with amount, basis and year unchanged and no NIDA row moved. A count is no longer enough: a move without its receipt, or a receipt without its move, is a real difference.
- **Expected, and not a trigger:** rule rows of the eleven draft keys that differ (the fingerprint), and ACU rows moved to 3783606d with their receipts. Record how many moved.
- **A real difference:** any count above 0. Do not roll back again: stop, keep the switch off, and send the result with both saved lists to COORD-S1 and S1-Acceptance. A fee write S1-Acceptance passes rather than reverses shows in `fee_rows_added_or_gone` (or `fee_amounts_or_periods_changed`); list those receipt ids beside the result, any other row there is a real difference.
- **Run read-only on live at 10:47, live state as both lists** (the `refresh` list empty, as `pipeline.untether_cutovers` arrives with #2579): every count **0**; 11 draft keys, 58 global fees/all rule rows, 597 active ACU and NIDA fee rows. **Negative read-only case** (CTEs only, nothing written): one rule row outside the draft keys with a different value and one rule row missing from `before_rules` gave `rule_rows_differing` 2; one ACU row with a different saved evidence and no receipt gave `moves_without_their_receipt` 1. For S1-Acceptance to verify (344 §1); no code change.
