# Batch 23 tested output

## Exact positive replay

```sql
select course_id,overall,minimum_band,components,evidence_id,sha256,reason
from security.d74_english_proofs_v2(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '0798162e-3d94-4d96-bdef-169d4013fb23'::uuid,
  2027
);
```

Result: exactly one row for `115678J`, `ROW_SUPERSEDES`, overall 6.5 with Reading/Writing/Speaking/Listening 6.0. The current active row has overall 6.5 and an empty component object.

## Shared-job positive and negative controls

The real v2 proof replay for `e4f71125-55d6-4460-ac0a-83725cc63660` returned:

| Reason | Rows | Treatment |
|---|---:|---|
| `ROW_SUPERSEDES` | 24 | Three previously delivered; 20 new distinct courses after latest-evidence de-duplication; held pending an exact filtered job |
| `FIELD_ALREADY_FILLED` | 7 | Negative controls; no update |

One of the 24 superseding courses had two evidence rows; `cases.csv` retains only the latest evidence artefact for that course.

## Pin and guard checks

| Check | Result |
|---|---|
| Reader build | `8932310b5ecc` |
| Active mapping | v19; `1db588e5...e7a0a2` |
| Active rules | `313af6ae...3f866` |
| English proof v2 definition | `ecc24b969e5624a35db68ccb46c98c9c` |
| English batch definition | `0c0ea778d018b9e3215236dea845739f` |
| New distinct courses | 21 |
| Active CRICOS registrations | 21 |
| Empty current component objects | 21 |
| Locks / open updates / open Layer 4 | 0 / 0 / 0 |
| Prior course or same-job English receipts | 0 / 0 |

The one-item job has no stored result-settings value. This is explicitly exposed as `null` rather than inferred from another job. The authorised integration lane must recheck the service pins before invoking the writer.

## Before/after

- Active Adelaide IELTS rows: 475 before and after.
- Empty component objects: 207 before and after.
- Populated component objects: 268 before and after.
- New ready existing-reader routes: 0 to 1.
- Live admissions: 0 to 0.

## Exclusions

- `115710C`, `115909K` and `116010A` were delivered in Batches 16/20 and are excluded from the new list.
- The other 20 new courses are not authorised for a broad shared-job invocation until an exact filtered job is available.
- No provider-wide IELTS default, domestic value or other-course inference was drafted.
