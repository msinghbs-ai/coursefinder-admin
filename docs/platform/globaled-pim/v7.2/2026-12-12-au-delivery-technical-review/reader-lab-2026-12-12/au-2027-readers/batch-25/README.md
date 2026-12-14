# Batch 25 — Excelsia 2027 official-link evidence rebind and course URL recovery

**Role:** SS-Programme-Control  
**Review branch baseline:** `c2714d219574fe0e4299a0a726ef42f5c9ddd32e`  
**Pilot baseline:** `907fecdfba501c9c0b1deb8e695bea480858d938`  
**Pinned reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The real pinned D74 link proof path exposes nine distinct Excelsia University College courses as both `rebind / ROW_VERIFIED` and `course_url / ROW_VERIFIED` within `security.d74_link_proofs_v1(provider, 2027, 50)`. Each course has:

- exact active CRICOS identity;
- a blank current `catalogue.courses.course_url`;
- an existing active `official_course` link at the same official Excelsia URL, with `international` audience and no locale value;
- current stored official evidence whose hash differs from the evidence presently bound to the link;
- reader build `8932310b5ecc`, one manifest-settings hash and one result-settings hash; and
- zero link/url manual locks, open locked updates, open link Layer 4 items, link receipts and prior positive link dispositions.

This is an existing service route, not a provider default or a new link-pattern rule. The governed writer contract is `security.d74_link_batch_v1(uuid, integer, integer)`. SS-Programme-Control did not invoke it.

## Positive and negative tests

The exact `p_limit=50` replay returned 27 ordered proof operations:

| Positions | Proof result | Rows | Treatment |
|---|---|---:|---|
| 1–9 | `rebind / ROW_VERIFIED` | 9 | Review-ready evidence rebinds |
| 10–13 | `rebind / IDENTITY_UNPROVED` | 4 | Held; no identity inference |
| 14 | `no_link / IDENTITY_UNPROVED` | 1 | Held; no new link |
| 15 | `no_link / PAGE_TEXT_NOT_READ` | 1 | Negative control; no capture or read requested |
| 16–24 | `course_url / ROW_VERIFIED` | 9 | Review-ready URL fills for the same nine courses |
| 25–27 | `course_url / IDENTITY_UNPROVED` | 3 | Held; no URL fill |

The writer processes operation kinds in its governed order. Claude must replay the same proof with the exact limit and require the same positions, course IDs and hashes before any authorised-lane use. A different limit or order is a different cohort.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Excelsia courses with nonblank `course_url` | 30 | 30 | 39 |
| Excelsia active official course-link rows | 42 | 42 | 42 |
| Existing link evidence rebinds | 0 | 0 | 9 |
| Blank course URL fills | 0 | 0 | 9 |
| New link rows | 0 | 0 | 0 |
| Live admissions | 0 | 0 | 0 until authorised-lane receipts and readback pass |

## Pins and guardrails

- Provider: Excelsia University College, `c537423d-028a-4b06-b135-003f2c6c393d`; active CRICOS registration `02664K`.
- Provider-registration evidence: `2fb1aa42-171a-432b-b6aa-715083a2a5f2`; SHA-256 `110ecc9cfee5ae995156c617eb0956ab3dadba3a683181d08bf6cb4299e8dc8f`.
- Course-registration evidence for the nine rows: `637e2946-834b-4cda-9385-346e6fa6a41f`; SHA-256 `022074989379dd274c86ec396844c0220e603f15552e1f329f981ba2367bfe17`.
- Link proof definition MD5: `443faab51e20e681d7ac0e60a68a93d7`.
- Link writer definition MD5: `b64f0a81dc04d80c7f88c9618a8844ab`.
- Manifest settings: `bc43ffdcc430b3997563c4349af90bb224c90cd45dfc694c5e12f98edd5bcb1f`.
- Result settings: `063b7db6ab55992f1f2137d82fd824ce247d020ae5760e0464bf20bd1f64657c`.
- Active rules: `74ff774ea7da8d1a4ee0dfe8df53674056bc58a29b548d76cd1a108db3dc8136`.
- `d74_write_stop_v1(provider, 'official_link', 2027)` returned null during review.
- Active mapping v3 is SHA-256 `4d37db0e083909b58bc7c8eee9709d56f20ae122e4b43ed110d5bddfa3fb7953`, qualified on older build `45a0b7eabcb9`. The exact link proof/writer is evidence-, URL- and CRICOS-bound rather than an adapter-default proposal, but mapping state remains a mandatory pre-write recheck and is not activated or changed here.

## Wider bounded screen

Thirty-four AU university or university-college `fields_v1` jobs across 15 providers were screened after the Batch 24 watermark through `2026-12-14 18:55:52.893012+00`.

- No new admissible fee, intake, English or deadline delta was found.
- Three NIDA deadlines repeat Batch 15 with identical values but refreshed evidence hashes; they were not redelivered.
- A second SAE A$27,960 to A$29,640 2027 fee replacement was found, but the provider-level Batch 17 hold is unchanged: no active fee mapping, no fee-module qualification and stale v12 qualification. It was not republished as a ready delta.
- Bond, Flinders, Adelaide, Canberra, RMIT, UTS, JCU, Avondale, ACAP, SAE, NIDA, Moore, Federation and the remaining Excelsia field outputs were filled or retained their exact identity, audience, edition, calendar, quote or mapping holds.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Re-run the exact 50-limit proof, confirm positions 1–9 and 16–24 remain the same nine courses, then recheck the active mapping, rules, write stop, evidence hashes, protections and link-specific receipts. Use the governed writer only through the authorised integration lane. Do not admit positions 10–15 or 25–27, create a provider default, infer identity or count the projection as live admission.
