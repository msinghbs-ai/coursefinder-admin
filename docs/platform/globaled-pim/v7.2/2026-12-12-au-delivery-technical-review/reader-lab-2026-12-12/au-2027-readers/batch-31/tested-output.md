# Batch 31 tested output

All database checks were read-only against project `fxcwkweaxjtknorudmwp`. No writer, validator, capture, activation, Layer 4 action or other mutating service was invoked.

## Exact proof replay

`security.d74_english_proofs_pick_v1('de2201a1-69ee-40ff-b6aa-0e54e535e6c0', '54df4fba-7cd0-4194-a3cb-e76c833dc641', 2027)` returned:

| Reason | Evidence rows | Distinct courses |
|---|---:|---:|
| `ROW_SUPERSEDES` | 12 | 10 |
| `FIELD_ALREADY_FILLED` | 1 | 1 |

Two of the 12 supersession proofs are same-value duplicate pages for courses already represented by preferred `/2027/.../int/` evidence. The writer-ready outcome is therefore ten in-place course-row updates, two duplicate controls and one already-filled control. No raw quote or page body is included.

## Positive checks

| Check | Result |
|---|---|
| Provider | Adelaide University; active, published, enrols international students |
| Provider registration | CRICOS `04249J`; active; no `valid_to` |
| Course registrations | 11/11 active CRICOS; no `valid_to` |
| International scope | 11/11 `open_to_international=true`; 13/13 reader outputs `international_view=true` |
| Candidate current rows | 10 active IELTS rows; overall matches; component JSON empty |
| Proposed detail | eight rows 6.5/6/6/6/6; two rows 7/7/7/7/7 |
| Operation | update existing IELTS row in place; record prior row as superseded |
| New English rows | zero |
| Source reader | completed `fields_v1`, build `8932310b5ecc`, 13/13 successful |
| Mapping | manifest and current active mapping v19, same SHA-256 |
| English edition basis | active rule 164: reporting year not required |
| Locks / open Layer 4 / resolutions | 0 / 0 / 0 |
| Exact batches / dispositions / receipts | 0 / 0 / 0 |
| Write stop | null |

## Duplicate and filled controls

| CRICOS | Control | Expected treatment |
|---|---|---|
| `115960G` | Generic page repeats preferred 2027 international page | `DUPLICATE_VERIFIED_IELTS`; no second write |
| `115913C` | Generic page repeats preferred 2027 international page | `DUPLICATE_VERIFIED_IELTS`; no second write |
| `115809C` | Current IELTS row already has the same four components | `FIELD_ALREADY_FILLED`; no write |

## Before and projected after

- Active Adelaide IELTS rows: 475 before and projected 475.
- Rows with components: 268 before, 268 after this review, projected 278.
- Rows with empty components: 207 before, projected 197.
- Admissions by SS-Programme-Control: zero.

## Negative provider controls

| Provider or pair | Result | Decision |
|---|---|---|
| Adelaide intakes | Five rows `RULE_B_PERIOD_NOT_IN_QUOTE` | Hold; no date or period inference |
| Adelaide fees | Filled | Skip |
| UTS English/intakes | Incomplete IELTS blocks or international view unproved | Hold |
| SAE English/fees/intakes | Quote absent or target year unproved | Hold |
| UWA / Curtin / Federation / Victoria University | Fresh outputs filled or held | Skip/hold |
| AFTRS / AIE | No supported D74 fee, English or intake candidate | Move on |

## External admissions after Batch 30

The authorised integration lane recorded 109 receipt records across 91 distinct official-link course updates. Exact grouped receipt IDs and course codes are retained in `ENGAGEMENT.md` and `config-deltas.json`; none is attributed to this review batch.
