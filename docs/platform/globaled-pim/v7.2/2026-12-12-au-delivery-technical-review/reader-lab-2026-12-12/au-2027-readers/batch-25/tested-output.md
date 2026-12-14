# Batch 25 tested output

## Exact bounded replay

```sql
select ord,kind,reason,course_id,url,basis,evidence_id,sha256,from_evidence,job_id
from security.d74_link_proofs_v1(
  'c537423d-028a-4b06-b135-003f2c6c393d'::uuid,
  2027,
  50
) with ordinality as p(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
order by ord;
```

Observed distribution:

| Kind | Reason | Positions | Rows |
|---|---|---|---:|
| `rebind` | `ROW_VERIFIED` | 1–9 | 9 |
| `rebind` | `IDENTITY_UNPROVED` | 10–13 | 4 |
| `no_link` | `IDENTITY_UNPROVED` | 14 | 1 |
| `no_link` | `PAGE_TEXT_NOT_READ` | 15 | 1 |
| `course_url` | `ROW_VERIFIED` | 16–24 | 9 |
| `course_url` | `IDENTITY_UNPROVED` | 25–27 | 3 |

Only the nine distinct courses represented at positions 1–9 and 16–24 are in `cases.csv`. No quote or page body is included.

## Positive cohort checks

| Check | Result |
|---|---|
| Exact ready operations | 9 rebinds and 9 course URL fills |
| Distinct courses | 9 |
| Identity basis | `cricos_code` for all 9 |
| Active CRICOS course registrations | 9 |
| Blank current `course_url` | 9 |
| Existing active official link at candidate URL | 9 |
| Link audience / locale | `international` / null for all 9 |
| Current link evidence differs from candidate evidence | 9 |
| Reader jobs | 2 |
| Reader build | `8932310b5ecc` only |
| Manifest settings | `bc43ffdc…bcb1f` only |
| Result settings | `063b7db6…657c` only |
| Manual locks / open updates / open link Layer 4 | 0 / 0 / 0 |
| Link-specific receipts / positive dispositions | 0 / 0 |
| Write stop | null |

The 20 prior positive dispositions on these course IDs belong to earlier intake and English batches, not official-link or course-URL work. They are excluded by the field-specific reconciliation.

## Mapping and provider pins

Excelsia has one active mapping, v3, qualified on older reader build `45a0b7eabcb9`. The exact link proof/writer path binds stored evidence, URL and active CRICOS identity and returns `ROW_VERIFIED`; it does not authorise a mapping activation or a provider-wide rule. The authorised lane must still recheck that the active mapping has not materially changed before writing.

The provider has active CRICOS registration `02664K`, evidence `2fb1aa42-171a-432b-b6aa-715083a2a5f2`, hash `110ecc9c…dc8f`. Active rules hash is `74ff774e…8136`.

## Before/after

- Excelsia nonblank course URLs: 30 before and 30 after this docs-only review; projected 39 after authorised-lane write and readback.
- Excelsia active official course links: 42 before, 42 after this review and projected 42 after rebind.
- Existing link evidence rebinds: zero live; nine projected.
- New link rows: zero.
- Live admissions: zero.

## Negative assertions

- Eight `IDENTITY_UNPROVED` operations remain held; title or URL similarity is not identity proof.
- The unread page remains `PAGE_TEXT_NOT_READ`; this review did not request capture or reader work.
- No domestic value, edition carry-forward, provider default, new link row or broad link rule is drafted.
