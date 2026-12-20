# Adelaide University fees v21: switch-on evidence (21 Dec 2026, 08:24 AEDT)

COORD-S1, hourly run 08:20. Read-only queries on Supabase `fxcwkweaxjtknorudmwp`, then three governed calls. No catalogue value was written by COORD-S1. Provider `de2201a1-69ee-40ff-b6aa-0e54e535e6c0`.

## 1. Cases read before qualifying
S3-FieldConfig re-set the six positive cases at 07:52 with the printed typed basis (FC-10). All eight cases carry module digest `cba6bee0f3491a8f2c9270ef22faa20a`. Job `fddcd67b-4eb5-41f4-a4bf-f5a6940c1803`, build c769bd8e2940; every item `ok`.

| Evidence | Case | Expected | Signed fee row | Eight fee checks | Identity (CRICOS) | Raw / active bindings |
|---|---|---|---|---|---|---|
| 03640239 | positive | 57,100 year 2027 | 57,100 `year`, year from URL path `/2027/…/int/` | all as required | 115930B, 1 active course | 1 / 1, agrees |
| 0d1f8c15 | positive | 48,600 year 2027 | 48,600 `year` | all as required | 115932M, 1 | 0 / 0 (identity path) |
| 80c09c3c | positive | 52,500 year 2027 | 52,500 `year` | all as required | 115715J, 1 | 1 / 1, agrees |
| b66f1c2e | positive | 54,300 year 2027 | 54,300 `year` | all as required | 115953F, 1 | 0 / 0 (identity path) |
| dadee29f | unchanged sibling | 57,100 year 2027 | 57,100 `year` | all as required | 115899G, 1 | 0 / 0 (identity path) |
| db4915e7 | positive | 54,300 year 2027 | 54,300 `year` | all as required | 115954E, 1 | 0 / 0 (identity path) |
| 20bbb396 | must be empty | none | no fee row | n/a | 115789B, 1 | 1 / 1, agrees |
| b025b8ef | must be empty | none | no fee row | n/a | 115826B, 1 | 1 / 1, agrees |

"All as required": `international_view` true, `domestic_view` false, `year_disclaimer` false, and `aud_value`, `basis_proved`, `period_allowed`, `quote_on_page`, `target_year` true, each a JSON boolean. Each positive's quote reads "Indicative annual fees … on a full-time annual basis. $<amount>".

Strict scope (release 96 §2, 97 §6): no case has an inactive binding or more than one binding. Four positives have no binding and are tied by printed CRICOS to exactly one active course; `security.case_evidence_in_scope_v1` is true for all eight.

## 2. Calls
| Time (AEDT) | Call | Result |
|---|---|---|
| 08:23 | `security.uni_adapter_mapping_qualify_v2(provider, 20, fddcd67b…, <reason>, 'cases')` | passed; 8 cases, 8 matched (6 positive, 2 must be empty); successor **v21** saved `qualified`, check ok |
| 08:24 | `security.mapping_module_activate_service_v1(provider, 'fees', 21, <reason>, 'coordination')` | `activated: true`, `recheck_failed: null`, previous v19, qualification row 528, bound build c769bd8e2940 |
| 08:24 | `security.uni_adapter_mapping_retire_v1` for v1 to v18 | 18 `retired` |

Kept: v19 (intakes pointer and the `base_versions` of v20), v20 (tested version that owns the cases), v21 (active fees).

## 3. Read-back (08:25)
- Pointers: fees **v21**, intakes v19.
- Reader status: fees `current`; intakes `older build` (intakes are stopped everywhere until release 96 §1).
- Saved qualification: 8 results for 8 bound evidence ids, designations equal to the saved cases (the check release 97 §4 asks the switch-on to enforce).

Admission follows through S3-UniAdmit (UA-14).
