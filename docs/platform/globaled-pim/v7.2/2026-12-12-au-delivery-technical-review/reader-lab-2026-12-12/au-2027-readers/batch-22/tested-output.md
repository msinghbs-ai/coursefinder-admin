# Batch 22 tested output

## Positive replay

Read-only call:

```sql
select * from security.d74_deadline_proofs_v1(
  '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,
  '93d768de-b5e8-415c-95da-818df6aa42f4'::uuid,
  2027
) order by reason,course_id;
```

Result: exactly three proof rows.

| CRICOS | Deadline | Reason |
|---|---|---|
| `116112F` | 13 November 2026 | `ROW_VERIFIED` |
| `118457J` | 13 November 2026 | `ROW_VERIFIED` |
| `118458H` | 5 July 2026 | `DEADLINE_TOO_FAR_BEFORE_START` |

The two positive rows each bind one official page hash to one active 2027 intake and one active CRICOS course. The negative row proves the route does not carry every printed 2026 close date into 2027.

## Pin checks

| Check | Result |
|---|---|
| Reader build | `8932310b5ecc` |
| Job state | `done`; 3/3 items; 0 failed |
| Mapping | active v29; manifest and current hash agree |
| Deadline proof function | `ea57537db8fe483d3a68ca81e06dc4b8` |
| Deadline batch function | `8473907cdcc65c032157f2702bdea986` |
| Active rules hash | `0c461d90a66afbdcd735d0ad2975bf2b7405fb90dbb98e33bf0f99a7abaf9670` |
| Locks / open updates / Layer 4 | 0 / 0 / 0 for each exact pair |
| Same-job or prior course deadline receipts | 0 / 0 |
| Existing canonical deadline | 0 for each exact intake |

## Before/after counts

- Macquarie active 2027 intakes: 302 before, 302 after.
- Macquarie active 2027 deadlines: 0 before, 0 after.
- Review-ready exact deadline pairs: 0 established by Batch 7, 2 after this replay.
- Live admissions: 0 before, 0 after.

## Negative and skip controls

- `118458H` remains excluded because `DEADLINE_TOO_FAR_BEFORE_START` is returned by the real pinned proof path.
- No provider-wide deadline default was drafted.
- UNE's fresh two `ROW_VERIFIED` outputs were not repeated because Batch 8 already handed over the same existing deadline route and no material dependency changed.
- Fresh Newcastle fee proofs remain `TARGET_YEAR_UNPROVED`; CQU binding misses remain held; ANU and UNSW rows in this window were already filled.
