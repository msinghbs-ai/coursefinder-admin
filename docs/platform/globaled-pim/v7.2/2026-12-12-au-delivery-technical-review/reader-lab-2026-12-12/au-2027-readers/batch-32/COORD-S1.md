# COORD-S1 handover — Batch 32

## Exact ready route

The University of Southern Queensland has one current official international course-page deadline that the real pinned D74 proof binds to one active 2027 intake:

- provider `551383f9-7732-4588-a843-dd2b97c13f6f`;
- job `a32279e9-e048-415b-94bf-3703b71766b0`, build `8932310b5ecc`;
- course `c7d3b6d8-cb64-4328-9092-6accd1a073f6`, CRICOS `089812F`;
- intake `a7c6afc5-2ddd-4607-8d2e-afd26ba87eda`, Block 1, start 18 January 2027;
- evidence `2a08b101-fbbb-4a3d-8b4b-c01286e34d97`, SHA-256 `e5dfc94dd6f4deeb0e82d11de45e637f9372f9677e6a963639cbe750775124bc`;
- explicit deadline 14 September 2026;
- proof `ROW_VERIFIED`.

No provider rule delta is needed. After every pin is rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_deadline_batch_v1(
  '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
  'a32279e9-e048-415b-94bf-3703b71766b0'::uuid,
  2027,
  1
);
```

SS-Programme-Control did not invoke it.

## Mandatory replay

1. Require the 2027 proof picker to return exactly one `ROW_VERIFIED` row with the same course, intake, deadline, evidence and hash.
2. Require the 2026 and 2028 replays to remain `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE`.
3. Require the intake to remain active, dated 18 January 2027 and blank for `application_deadline`.
4. Recheck active provider CRICOS `00244B`, active course CRICOS `089812F`, no `valid_to`, and `open_to_international=true`.
5. Recheck the explicit international URL and reader checks `international_view=true`, `domestic_view=false`, `quote_on_page=true`, `date_in_quote=true`.
6. Recheck build/settings, active mapping v9/hash, `mapping_qualified=true`, rules SHA, write stop, locks, Layer 4, exact batches, dispositions, receipts and active overlap.

The evidence row has no separate audience stamp. Do not replace the explicit international-view reader result with a default or use the deadline as proof of another field.

## Held and skipped cohorts

- Melbourne fees are filled.
- UTS fees are filled or binding-missing.
- Wollongong session fees retain their basis conflict.
- UniSC, JCU, Avondale and NIDA English outputs fail exact reader controls.
- ACAP English is filled/binding-missing; UQ College fees have no proved basis.
- Federation's deadline is filled; UNE's deadline route is already delivered.

## Admissions observed separately

After Batch 31, external authorised lanes recorded 132 official-link receipt rows across 73 courses: Flinders 20/11 and Western Sydney 112/62. Exact lists are in `ENGAGEMENT.md` and `config-deltas.json`.

SS-Programme-Control made zero admissions. Resume with a distinct provider-field pair after this checkpoint. Revisit the held inputs only if evidence, mapping, rule, registration, protection or receipt state changes materially.

