# Batch 24 — UNSW 2027 official course-link evidence rebind and course URL recovery

**Role:** SS-Programme-Control  
**Review branch baseline:** `009f4ebb5134726d966d974f1389d4e24f46dacf`  
**Pilot baseline:** `907fecdfba501c9c0b1deb8e695bea480858d938`  
**Pinned reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The real pinned D74 link proof path exposes 19 distinct UNSW courses as `rebind / ROW_VERIFIED` within the bounded route `security.d74_link_proofs_v1(provider, 2027, 34)`. Every row has:

- exact active CRICOS course identity;
- a blank current `catalogue.courses.course_url`;
- an existing active `official_course` link at the same official UNSW URL, with `international` audience and no locale value;
- a current stored official evidence artefact whose hash differs from the evidence presently bound to the active link;
- reader build `8932310b5ecc`, one manifest-settings hash and one result-settings hash; and
- zero manual locks, open locked updates, open link Layer 4 items and prior positive D74 dispositions.

This is an existing service route, not a new reader or provider-default proposal. The governed writer contract is `security.d74_link_batch_v1(uuid, integer, integer)`. SS-Programme-Control did not invoke it.

## Positive and negative tests

The exact `p_limit=34` replay is intentionally bounded and ordered:

| Positions | Proof result | Rows | Treatment |
|---|---|---:|---|
| 1–3 | `read_page / LINK_NEEDS_PAGE_OF_RECORD` | 3 | Negative controls; no write |
| 4–22 | `rebind / ROW_VERIFIED` | 19 | Review-ready existing-writer route |
| 23–24, 26–27, 29–34 | `rebind / IDENTITY_UNPROVED` | 10 | Held; no identity inference |
| 25 | `rebind / LINK_OLD_YEAR` | 1 | Held; 2026 page does not prove 2027 |
| 28 | `rebind / PAGE_REJECTED` | 1 | Negative control; no write |

The writer processes `read_page`, then `rebind`, then `no_link`, then `course_url`, with verified rows first inside each kind. Claude must therefore replay the same proof ordering and exact limit before any authorised-lane use; a broader limit is a different cohort and is not authorised by this draft.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| UNSW courses with nonblank `course_url` | 259 | 259 | 278 |
| UNSW active official course-link rows | 470 | 470 | 470 |
| Exact active link evidence rebinds | 0 | 0 | 19 |
| New review-ready link/course-URL rows | 0 | 19 | 19 |
| Live admissions | 0 | 0 | 0 until the authorised lane writes and receipts pass |

No new course-link row is proposed. The existing 19 active links would retain their URLs and receive the newer exact evidence binding; the same writer path would fill the 19 blank course URLs.

## Pins and guardrails

- Provider: UNSW Sydney, `22657140-1cb0-4fa7-91df-90518ea8b35b`; active CRICOS registration `00098G`.
- Provider-registration evidence: `abd3b6da-c538-48e8-aeda-f5cec7b44a23`; hash `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.
- Native source: `839b803f-b7eb-4ded-9fab-752b0611471f`.
- Link proof definition MD5: `443faab51e20e681d7ac0e60a68a93d7`.
- Link writer definition MD5: `b64f0a81dc04d80c7f88c9618a8844ab`.
- Manifest settings: `6c4a6064f9007bc0272c89c94d3cebbf465d29af6dfbb7f867d70f24782886e7`.
- Result settings: `743ec1cbe79bbaaa7769da24002f38c8529ec592ce33552a8e31671eb47ef56f`.
- Active rules: `eb92b821ec55aaf1152689e5c8e6f74318c560d5a568bf14fd173d3dc436a636`.
- `d74_write_stop_v1(provider, 'official_link', 2027)` returned null during review.
- Two mapping rows are marked active: v14 (`e667d8a5…84c7b`) and v23 (`1bacbe60…b2ff`). The link proof/writer is based on exact stored page evidence, current hashes and CRICOS identity rather than adapter selection, but the dual-active state remains a mandatory pre-write recheck.

## Wider bounded screen

Thirty-six AU university or university-college `fields_v1` jobs across 19 providers were screened after the Batch 23 watermark through `2026-12-14 16:50:57.829917+00`.

- No new admissible fee, intake, English or deadline delta was found.
- A fresh UNE deadline `ROW_VERIFIED` result repeated the exact 25-route snapshot already delivered in Batch 8 and was skipped.
- Divinity, Curtin, Western Sydney, UTS, Canberra, JCU, ACU, UNE, Bond, Murdoch, Wollongong, QUT and Griffith retained their prior exact evidence, identity, audience, edition or completeness holds.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Re-run the exact 34-row proof, confirm positions 4–22 remain the same 19 `ROW_VERIFIED` rows, recheck both active mappings and every protection/receipt pin, then use the existing governed writer only through the authorised integration lane. Do not broaden the limit, admit the 15 controls/holds, create provider defaults or treat the projected count as a live admission.
