# COORD-S1 handover — Batch 33

## Exact ready route

QUT has nine exact official course pages in the real bounded link proof cohort. The existing governed writer would add nine missing `official_course` rows and fill one blank `course_url` without replacing eight populated URLs.

- provider `2c4f515c-c146-4e90-ba8a-294130aa1f40`, CRICOS `00213J`;
- source job `fbe4af55-5e30-4ba6-9dfa-e701906537eb`, build `ac3969b4bb6c`, 300/300;
- proof arguments: year 2027, exact limit 30;
- positive positions 1–9; exact rows in `cases.csv`;
- active mapping v13, SHA-256 `7bed727877c12b0a60e68fa79df789df3745029ab0f64576b6881f62f4987648`;
- rules SHA-256 `b932ca5736c59ecfa622caaf7a4fec10890509e7d847fb9fc49ab0857fb626fb`;
- `job_mapping_qualified=true`; write stop null.

No provider rule delta is needed. After every pin is rechecked, the authorised integration lane may invoke:

```sql
select *
from security.d74_link_batch_v1(
  '2c4f515c-c146-4e90-ba8a-294130aa1f40'::uuid,
  2027,
  30
);
```

SS-Programme-Control did not invoke it.

## Mandatory replay

1. Require exactly 30 rows: 9 `ROW_VERIFIED`, 14 `FIELD_ALREADY_FILLED`, 5 `IDENTITY_UNPROVED`, 1 `LINK_HELD`, 1 `LINK_NOT_COURSE_PAGE`.
2. Require positive positions 1–9 to match every course, URL, evidence ID and SHA-256 in `cases.csv`.
3. Require 9/9 active international-open courses and current active CRICOS registrations, with the same exact code on each page.
4. Require zero exact active links and exact dispositions; prior receipts on eight courses must remain attributable to different URLs.
5. Require only CRICOS `080481D` to have a blank `course_url`; the other eight current URLs must remain unchanged.
6. Recheck source job/build/settings, source mapping v6/hash, active mapping v13/hash, qualification, rules SHA, write stop, locks, Layer 4 and active overlap.

The proof limit is selective. Do not substitute another limit or treat the 2027 run scope as edition proof for another field.

## Held and skipped cohorts

- Newcastle tuition remains non-international-view and unproved.
- Curtin remains held on qualified-versus-active mapping mismatch.
- UQ, Bond and UOW intake outputs remain quote, target-year or binding held.
- Swinburne intake rows are already filled.
- Earlier priority tuition/intake inputs remain delivered or held with no material dependency change.

## Admissions observed separately

One external intake receipt newly observed since Batch 32: Flinders `085908G`, receipt `277568`, Semester 2 start 26 July 2027. SS-Programme-Control made zero admissions.

Resume with a distinct provider-field pair after this checkpoint. Revisit held inputs only after evidence, mapping, rule, registration, protection or receipt state changes materially.
