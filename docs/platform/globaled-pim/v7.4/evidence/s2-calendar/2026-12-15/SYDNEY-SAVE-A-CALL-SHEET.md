# Save A, Sydney research calendar (PC-V73-30): call sheet for the Platform Admin's own session (option b)

**Why this exists.** S1-Build's operator session refused configuration saves before execution (Admin #2929). COORD-S1 (#2937) offered option (b): the Platform Admin runs the saves in their own session, using S2-Calendar's prep §3 and S1-Build's gate readings (#2921). Prep §3 names the routes but not literal calls. This sheet gives the literal calls for the parts S2-Calendar can verify from code and records. **S2-Calendar runs none of this.**

**Sources:**
- Signatures are from Pilot main `8c01f29` migrations: `20261213280400` (source register), `20261213246100` (recorder, later edited in place: v7.2 close and PR-A A6), `20261213038000` (mapping save) and `20261213061000` / `20261213165000` (module activation).
- Values are from Recovery's approval pack (evidence `391233e0`; quotes copied byte for byte from its §5), PC-V73-30 and S1-Build #2921.
- The pack's own proposed block carried a `scope` text. PC-V73-30's merge-never-replace rule (prep §2) keeps v36's `scope: null`; `scope` is informational only in the reader.

## 0. Before anything: gate G1 (still open, #2929 §3)
Compare the live `md5(pg_get_functiondef(...))` with an independent rebuild of the migration chain:

| Function | Live md5 (as recorded in #2921/#2929) |
|---|---|
| `security.calendar_decision_record_v1` | `b9c648bdcdc2f6bc563ec20a3cc36c77` |
| `security.d74_rule_b_v1` | `5021b4d590c46dd2864450e632f78167` |

**If G1 is not closed, stop.** S2-Calendar's offline emulation (29+ checks) was written against the migration text, not the live bodies.

## 1. Register the source (new: no research source exists, G3)
```sql
select security.calendar_fact_source_register_v1(
  '68022bdf-43e8-44b3-ac14-e9eed9f71e83',  -- The University of Sydney (sydney.edu.au)
  'https://www.sydney.edu.au/research/graduate-research/current-students.html',
  'PC-V73-30: Sydney 2027 HDR research-period calendar; stored evidence 391233e0 (sha256 d3fd7c01...); decided by SS-Programme-Control under Platform Admin delegation',
  '<operator name>');
```
- **Role:** `postgres` or `service_role`. The address must be on the provider's own host.
- **Read back:** one `pipeline.provider_fact_sources` row for Sydney with this URL.

## 2. Record the decision (new: G3)
```sql
select security.calendar_decision_record_v1(
  '68022bdf-43e8-44b3-ac14-e9eed9f71e83', 2027,
  'https://www.sydney.edu.au/research/graduate-research/current-students.html',
  '[{"period":"Research Period 1","date":"2027-01-01","quote":"Research Period 1, 2027 1 January"},
    {"period":"Research Period 2","date":"2027-03-01","quote":"Research Period 2, 2027 1 March"},
    {"period":"Research Period 3","date":"2027-07-01","quote":"Research Period 3, 2027 1 July"}]'::jsonb,
  'PC-V73-30 option (a): seven HDR courses; RP4 excluded (2026 only)',
  '<operator name> for SS-Programme-Control (delegated)');
```
- **Expected:** accepted, with each date read as the first day-month after its label and `year_basis = quote` (S2-Calendar emulation, checks "recorder P1 RP1–RP3").
- **On any refusal: stop and record the exact message.** Do not edit the quotes.
- **Read back:** one approved, not-withdrawn `pipeline.calendar_qualify_decisions` row for Sydney 2027 with these three quotes. The six `main_teaching` rows, including `94eaa952`, are unchanged.

## 3. Save one mapping version: active v36 with the merged calendar block (G2)
- **Route:** `security.uni_adapter_mapping_save_v1(p_provider uuid, p_mapping jsonb, p_state text /* 'draft' or 'qualified' */, p_qualification jsonb, p_reason text, p_source_ref text)`.
- **Start from the ACTIVE intakes version v36**, not `max(version)`. Copy its mapping unchanged except the intakes `calendar` block. Use the same JSON location where S1-Build read the v36 calendar block in #2921. That location is not in S2-Calendar's records, so the operator takes it from v36 itself.
- **Exact target block (`periods` key order does not matter):**
```json
{"year": 2027,
 "periods": {"Semester 1": "2027-02-22", "Semester 2": "2027-08-02",
             "Research Period 1": "2027-01-01", "Research Period 2": "2027-03-01", "Research Period 3": "2027-07-01"},
 "months": null, "scope": null, "default_intakes": null}
```
  (`months`, `scope` and `default_intakes` stay exactly as in v36: all null per #2921.)
- **Check before saving:** the saved mapping must differ from v36 **only** in the three added `periods` keys. No other module block may change, so the fees v37 module is untouched.
- **Read back:** the new version's calendar `periods` has exactly the 5 keys and values above.

## 4. Activate the intakes module at the new version
- **Existing routes:**
  - `security.mapping_module_activate_v1(p_provider, 'intakes', <new version>, p_reason)` requires the Platform Admin role (D19).
  - `security.mapping_module_activate_service_v1(p_provider, 'intakes', <new version>, p_reason)` is the service route.

  The choice of route is the Platform Admin's.
- **Expected effect** (#2907 §1): the intakes block digest changes, so earlier Sydney intake jobs are isolated. Fees are unaffected.
- **Read back:** module state shows intakes at the new version and fees still at v37.

## 5. First course only: 0100200
- Re-read its **stored** page through the existing on-demand route. No capture.
- **Expected:** two rows, 2027-01-01 (RP1) and 2027-03-01 (RP2), each `ROW_VERIFIED` with a Rule B receipt citing the new decision.
- Then confirm the receipt, the canonical read-back, and Website v3 and Zoho v3 (reported separately).
- **Only if exact:** 000704A, 068924E, 008408M, 009061C, 050922K and 061144A, as in prep §3.

## Stop and roll back
- **Stop on:** any refusal, a scope leak (a non-HDR or other-provider row dated), a changed Semester 1 or 2 value, or a fees module change.
- **Roll back with** the existing calendar withdrawal (`withdrawn_at`) and re-activation of intakes v36.
- Record every call and read-back in the operator's outbox.
