# Batch 24 tested output

## Exact bounded replay

```sql
select ord,kind,reason,course_id,url,basis,evidence_id,sha256,from_evidence,job_id
from security.d74_link_proofs_v1(
  '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,
  2027,
  34
) with ordinality as p(kind,evidence_id,job_id,course_id,url,basis,quote,sha256,reason,from_evidence,ord)
order by ord;
```

Observed distribution:

| Kind | Reason | Positions | Rows |
|---|---|---|---:|
| `read_page` | `LINK_NEEDS_PAGE_OF_RECORD` | 1–3 | 3 |
| `rebind` | `ROW_VERIFIED` | 4–22 | 19 |
| `rebind` | `IDENTITY_UNPROVED` | 23–24, 26–27, 29–34 | 10 |
| `rebind` | `LINK_OLD_YEAR` | 25 | 1 |
| `rebind` | `PAGE_REJECTED` | 28 | 1 |

Only positions 4–22 are included in `cases.csv`. No raw page text or quotes are included.

## Positive cohort checks

| Check | Result |
|---|---|
| Exact ready rows | 19 `rebind / ROW_VERIFIED` |
| Identity basis | 19 `cricos_code` |
| Active CRICOS course registrations | 19 |
| Blank current `course_url` | 19 |
| Existing active link at candidate URL | 19 |
| Existing link type / audience / locale | `official_course` / `international` / null for all 19 |
| Current link evidence differs from candidate evidence | 19 |
| Reader jobs | 6 |
| Reader build | `8932310b5ecc` only |
| Manifest settings | `6c4a6064…886e7` only |
| Result settings | `743ec1cb…f56f` only |
| Manual locks / open updates / open link Layer 4 | 0 / 0 / 0 |
| Prior positive D74 dispositions | 0 |
| Write stop | null |

## Mapping and provider pins

The active mapping query returned two rows, v14 and v23. This is exposed rather than resolved by inference. The exact link proof/writer path does not consume adapter selection, but the authorised lane must ensure the dual-active state has not created a material collision before writing.

The provider has active CRICOS registration `00098G`, evidence `abd3b6da-c538-48e8-aeda-f5cec7b44a23`, hash `abf00680…948ef`. Active rules hash is `eb92b821…6a636`.

## Before/after

- UNSW nonblank course URLs: 259 before and 259 after this docs-only review; projected 278 after authorised-lane write and readback.
- UNSW active official course links: 470 before, 470 after this review and projected 470 after rebind.
- Exact active link evidence rebinds: zero live; 19 projected.
- Live admissions: zero.

## Negative assertions

- The three `LINK_NEEDS_PAGE_OF_RECORD` rows remain page-read work, not link writes.
- Ten `IDENTITY_UNPROVED` rows remain held; title or URL similarity is not identity proof.
- The 2026 handbook row remains `LINK_OLD_YEAR`; capture date does not establish 2027 applicability.
- The rejected page remains unchanged.
- No provider-wide link rule, domestic value, edition carry-forward or new link row is drafted.
