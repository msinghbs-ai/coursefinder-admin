# Named-copy proof audit (structured intake), 30 November 2026

**Lane:** S2-Build. **Instruction:** PC-20261130-1621-ORDERED-OUTCOME. **Claim:** admin #1293 comment 7268608519 (s1414, Pilot #1810).
**Method:** read-only, against the live database at about 17:00 AEDT. For every proof in `pipeline.structured_intake_items`, the copy the proof names (`candidate.proof[i].sha256`) was compared with the content hash of the stored copy the verifier actually used (`verification.proofs[i].evidence_id` → `pipeline.evidence_artifacts.content_hash`).

## Result

| Submitter | Status | Domain | Proofs | Found | Found on the named copy | Found on another copy | Items affected | Affected with a Layer 4 item |
|---|---|---|---|---|---|---|---|---|
| dot | compared | aer | 14 | 14 | 6 | 8 | 3 | 0 |
| dot | held | aer | 10 | 10 | 2 | 8 | 2 | 0 |
| dot | held | scholarship | 18 | 17 | 7 | 10 | 3 | 0 |
| dot | proposed | aer | 26 | 26 | 0 | 26 | 9 | 9 |
| dot | rejected | aer | 7 | 2 | 0 | 2 | 1 | 0 |
| s2-aer | held | aer | 1 | 1 | 0 | 1 | 1 | 0 |
| s2-aer | proposed | aer | 16 | 16 | 14 | 2 | 1 | 1 |
| s3-aer | proposed | aer | 2 | 2 | 0 | 2 | 1 | 1 |

So **59 proofs** were proved on a copy other than the one they named. The earlier figure of 65 at the claim compared the named copy with the *newest* copy; this audit uses the copy actually used.

Only **11 items** carry a Layer 4 decision path. Held, compared and rejected items admitted nothing, so their outcome does not rest on the substituted proof.

## The 11 items with a Layer 4 item

| Item | Submitter | Proofs on another copy | Named copy | Copy used | Named copy held? | Layer 4 | Page |
|---|---|---|---|---|---|---|---|
| `50e0edde` | dot | 2 | `c08d7af0ef3a…` | `b7739f91172c…` (evidence `d60b8719`) | no | pending | ac.edu.au associate-degree-ministry |
| `5783b9d5` | dot | 2 | `06efdb8821c5…` | `5f9f8d2dd309…` (evidence `784128bf`) | no | pending | uts.edu.au master-of-data-science-and-innovation |
| `5ff15d3e` | dot | 2 | `7a2603a857a9…` | `3ace44e7af9a…` (evidence `2ef018ec`) | no | pending | unsw.edu.au master-of-information-technology |
| `72ac0f11` | dot | 2 | `508da0287463…` | `0093f44d12d2…` (evidence `92d4edcd`) | no | pending | avondale.edu.au bachelor-of-theology |
| `97645bc6` | dot | 2 | `dd54bf35ee99…` | `745088b1b7e6…` (evidence `0fdd5ba6`) | no | pending | anu 9064xclpsy |
| `ae97e0af` | dot | 3 | `96b38732c975…` | `01841aaa641f…` (evidence `3d9f825d`) | no | pending | chisholm early-childhood-education-and-care-traineeship (international) |
| `b8d7e218` | dot | 6 | `d0559f6a0f2a…` | `313e63757e2a…` (evidence `cebf6745`) | no | pending | uts.edu.au master-of-cybersecurity |
| `c2df793a` | dot | 5 | `20828f21a283…` | `997de6cb7b2e…` (evidence `8a491f6b`) | no | pending | chisholm diploma nursing (international) |
| `fd0d2336` | dot | 2 | `53896af8e4ea…` | `a7fea7ff5544…` (evidence `4d78d815`) | no | pending | uts.edu.au bachelor-of-design-honours |
| `2eb0f2b6` | s3-aer | 2 | `c2a5fb4d4540…` | `1b4a985bbed9…` (evidence `48e02b49`) | yes | pending | cordonbleu.edu adelaide certificat-de-chef-de-partie-patisserie |
| `21e6fb4e` | s2-aer | 2 | `085ea7bd4ae4…` | `3c396deaf187…` (evidence `efe9944c`) | yes | approved | thegordon.edu.au msl40122 certificate IV laboratory techniques |

Full 64-character hashes and every quote are in the query output recorded with this audit (reproduce with the query below).

## What this means, and what S2 recommends (existing gates only; no rollback)

- **9 DOT items (pending Layer 4).** The copy each one names is not held anywhere on the platform; the hash is DOT's own fetch. So the quotes were proved only on the platform's own newer copy.
  - Recommendation: hold these 9 Layer 4 items as unresolved until they are proved on a named copy the platform holds. A person should not approve them on the current proof.
  - Under s1414, DOT must submit the platform's stored-copy hash, or the page must be stored at DOT's hash first.
- **1 S3-AER item `2eb0f2b6` (pending).** The named copy is held, so it can be proved on exactly that copy.
  - Recommendation: once #1810 is live, re-verify it through the intake (the lease then gives only the named copy), with no new fetch.
- **1 S2-AER item `21e6fb4e` (approved by a person).** The historical decision is preserved, with no rollback. Its named copy is held and is checked again only if the course is re-read.
- **From #1810 on:** a proof that names a copy is proved on exactly that copy, or not at all, and the page is never read directly in its place.

## Query

```sql
with pr as (
  select i.id, i.submitter, i.status, i.review_item_id, q.o - 1 as n, q.p->>'sha256' named, q.p->>'final_url' url, q.p->>'quote' quote, v.value as ver
    from pipeline.structured_intake_items i
    cross join lateral jsonb_array_elements(coalesce(i.candidate->'proof','[]')) with ordinality q(p, o)
    left join lateral (select x.value from jsonb_array_elements(coalesce(i.verification->'proofs','[]')) x where (x.value->>'i')::int = q.o - 1 limit 1) v on true)
select pr.*, e.content_hash used, e.id evidence
  from pr join pipeline.evidence_artifacts e on e.id = nullif(ver->>'evidence_id','')::uuid
 where (ver->>'found')::boolean and e.content_hash is distinct from pr.named;
```

## S1-Build independent cross-check (30 Nov 2026 16:40 AEDT, read-only)

I ran a separate query of the same tables. It gives the same counts: 94 proofs; 29 proved on the named copy, 59 on another copy of the same address, 6 not proved.

It adds three facts that bear on the hold:
- **The entry rows of the 10 pending items are already active.** The live machine rule `aer-partial-admit` (every 15 minutes) admitted them while their Layer 4 items stayed pending.
- **No consumer exposure:** all 10 courses are unpublished, so the Website and Zoho do not return these rows.
- **The only existing hold is the Layer 4 queue.** Manual locks stay at 7,588 and are not used for this, and no blanket rollback is made.
  - The reviewer **rejects** the 9 DOT items through Layer 4 unless the quote is confirmed on a copy the platform holds. The existing writer then returns the row to the person's decision.
  - `2eb0f2b6` is checked again on its held named copy once #1810 is live.

Per-item read-back: `select security.gdam_admission_trace_v1('<item id>')` (s1406).
