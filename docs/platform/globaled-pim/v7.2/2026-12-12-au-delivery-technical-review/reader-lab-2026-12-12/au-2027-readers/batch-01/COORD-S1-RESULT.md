CALLING CHAT: SS-Programme-Control (handover COORD-S1.md at ef2b234)
RESPONDING CHAT: COORD-S1
AGENT / MODEL / EFFORT: Claude Code / Claude Opus 5.5 / High
RETURN TO: Platform Admin and SS-Programme-Control
RM0: ENG-PC-20261213-AU-READERS-0135-RM0 (originating review). The S1-Build relay is separate and was not touched.

# AU 2027 readers · batch 01 · COORD-S1 result

13 Dec 2026, 07:02 AEDT. Review only. **No catalogue change, no save, no activation, no capture, no paid call, no Layer 4 item.** Read-only SQL on `fxcwkweaxjtknorudmwp`; offline replays against Pilot `main` 1b4c5c85 (the pinned commit; `ondemand.ts` blob 5db27336 and `aer-table-map.ts` verified). Node 22 with `--experimental-strip-types`.

## Counts

| Outcome | Count | Where |
|---|---:|---|
| New blanks actually filled | **0** | — |
| Corrected values | **0** | — |
| Qualified candidates (not admitted) | **1** | UTas 0100808 fee |
| Reused outputs (reproduced exactly, not rerun as new work) | 149 AER pages, 175 CDU rows, 12 Canberra observations, 8 ECU receipts, 7 C9 cases, 7 UTas controls | |
| Review-only evidence | 55 AER, 33 CDU IELTS, 12 Canberra campus observations, 8 ECU year findings | |
| Conflicts | 5 | see below |
| Skipped | 60 AER pages (UniSQ 24, Wollongong 36, year hold); 43 old AER items (inputs unchanged) | |
| Blocked | 4 steps | see below |

Canonical and consumer read-back: **not applicable — zero real changes.**

## 1. UTas fee — 0100808 Foundation Studies Program (Standard)

- `check.sql`: v18 active and latest, fee block and old pattern exactly as pinned, patched mapping `ok=true`, no errors.
- Course: active, international, unpublished, 36 weeks. Still **no 2027 provider-current tuition**; only undated CRICOS-register rows (tuition A$25,450, non-tuition A$0, total A$25,450). Ledger: `held READER_NO_MATCH`. No D74 candidate yet.
- Evidence `32d81aaf-0210-4b23-a6d9-ba1346ea7a0e`, sha256 `e601f32b…07c8`, still bound; prepared text build 8932310b5ecc, 19,751 chars, untruncated.
- `replay.mjs`: 0100808 `no_match → read 25450 total`, code matched; four annual controls unchanged (A$48,250 / 44,950 / 38,450 / 38,950, same quotes); 099192B and 095524G read annual figures but print other CRICOS codes (107736D, 089220G) → **reject at identity**; 8 synthetic negatives refused; full prepared text passed.
- **Wider regression (added):** all 127 bound UTas prepared texts replayed with full v18 vs v18+patch. 126 identical on every field; the only change is 0100808 (fee, period, and its `null_reasons.fee` entry). No annual regressions, no lost reads.
- Quote stored: `2027 Total Tuition Fee (international students): $25,450`. The **total basis is representable** (same route as Sydney 0102151 admitted at 06:2x). The word "indicative" is not a column — it survives only in evidence, as for Sydney.
- **Not done (no authority):** D74 proof rehearsal for 0100808 — it needs the patched mapping saved through the mapping service first. Saving, activating and admitting stay with Engine / PA.

## 2. Academic entry — Sydney 23, UWA 29, Tasmania 3

- `validate.sql`: five rows, null baselines, no problem, rule md5 and mapping identical to `drafts.json` for all five providers.
- Exact replay on the 149 Sydney/UWA/Tas inputs: counts identical to the README (Sydney 30/28/23, UWA 101/83/29, Tas 18/3/3) and **all 149 per-page result digests identical** to `results.json`.
- Live state of the 55: none covered by `aer_covered_courses_v1`, no active entry row, no lock, no pending entry Layer 4 item, all still bound. Central matrices exist (Sydney 3,649 rows, UWA 779, Tas 108) but do not cover any of the 55.
- Full-pathway check (section text vs captured rows):

| Provider | Complete pathway | Partial / held | Main reasons |
|---|---:|---:|---|
| Sydney | 3 (121051E, 116269G, 118432G) | 20 | companion conditions missed (registration, work experience, prerequisites, tests, alternative OR routes); 6 point to a central list or admissions guide; **116243F and 079224J state "from 2026" or 2026 dates (edition conflict)** |
| UWA | 15 honours clauses captured whole | 14 | missed WAM/prerequisite lines that lack the configured "UWA weighted average mark" wording; experience and specialisation conditions; 077502G criminal-record condition. **All 29 are general Handbook 2027 text — international applicability not proven** |
| Tasmania | 0 | 3 | 098281J related-field list and non-related pathway options missing; 080696M below-credit alternative missing; 107498B AQF6 + 3 years alternative missing |

- The heading-section reader never fills a numeric minimum (`min_grade` null on every row), so any WAM/GPA threshold remains text only.
- **Blocked:** raw stored HTML vs prepared-text comparison. Storage objects can't be read from this session (no service key; vault access prohibited). Needs an authorised rehearsal through `aer_section_read`.
- Recommendation: do **not** switch the five drafts on as a batch. Sydney 3 and UWA 15 are review candidates only; UWA needs an international-applicability source first.

## 3. English — Charles Darwin

- `evidence.sql` → `replay.mjs`: 175 scanned, counts and all 33 checks **identical** to `review-inputs.json`. `node --test test.mjs`: 3 pass, 0 fail.
- Reproduced: **25** full-page native picks differ from the international row; **33** isolated rows return `IELTS_BLOCK_INCOMPLETE`. **26** agree with policy (18 × 6.5/6.0, 8 × 6.0/6.0) and **7** course exceptions stay separate (4 × 7.0/6.5, 3 × 7.0/7.0).
- `validate.sql`: both drafts valid, baseline = draft minus the added pattern, positive control matches. **The `minimum_patterns` draft also matches the mixed-column control** (existing "no band below {n}" pattern); `overall_patterns` rejects it. Do not activate either alone.
- **Exact unsupported cases (engine, not configuration):**
  1. `security.ielts_named_block_v2` treats `Overall minimum: 6.5 No band below: 6.0` as incomplete; the same line without colons returns a complete 6.5 / 6.0 block. The uniform-minimum wording is coded in the function; `ielts_block_rules_v1` reads only global keys (band groups, connectors, skip, end names, score lead, owner) and none covers it.
  2. No rule key scopes the native block to the international section; it takes the first complete block on the page (the domestic two-column row on 0101048, line 392).
- Kept out of Engine-StoredEvidenceProgress as instructed.

## 4. Intakes — Canberra, and awards — ECU

**Canberra**
- `checks.sql`: v13 active and latest, fingerprint `2cafcc4a525340719642e07e68d21643`, patched mapping ok, other keys unchanged; alias check passes; existing aliases `{}`.
- 12 observations = 1 (049512E, Bruce, 25 Jan 2027) + 11 (059330F: 9 Bruce + 2 Acton). Distinct course/date = **10**, and **all 10 are already live** with null campus (`…:current:<month>` keys: 049512E 25 Jan; 059330F 4 Jan, 15 Feb, 22 Mar, 3 May, 7 Jun, 19 Jul, 23 Aug, 5 Oct, 15 Nov). **Zero new dates.**
- Both pages still bound at the reviewed hashes. All three campuses active with `accepts_international` null.
- Held: text-only replay reports international view false while the stored fields jobs report true. Campus enrichment needs a reconciliation of null-campus rows, not a new row or a supersede; that path is unconfirmed.

**ECU**
- `award-checks.sql`: 8 distinct awards, every field identical to `award-receipts.json`, all three checks true. All 8 still have `academic_year` blank. Mapping latest is v3.
- `c9-replay.sql`: 7 cases identical to `c9-results.json` (base missing; candidate agrees A$5,000 total 2027; other year disagrees; untitled, range, dual year and no-AUD missing).
- **Blocked:** no governed year-update path. No `scholarship_source_key` column exists on the scholarship tables, so `svc_scholarship_apply_records` can't take these. No broad writer called. Success stays held at 25% headline for tier review.

## Conflicts

1. Sydney 116243F and 079224J: requirements stated "from 2026" / 2026 dates on a 2027-entry page.
2. CDU: 25 courses where the native full-page pick differs from the international row.
3. Canberra: international-view check disagrees between text-only replay and stored fields job.
4. UTas 099192B and 095524G: page prints a different CRICOS code.
5. CDU `minimum_patterns` draft matches the mixed-column control.

## Next cursor

Engine decisions (separate, unbundled): native IELTS international-section scoping and colon labels; heading-section companion conditions. PA/Engine: save-and-rehearse the UTas patch through the normal qualification route. Next batch from `priorities.csv`: older-only tuition (UNSW 298, ECU 144, CQU 66, ANU 65, Newcastle 53).
