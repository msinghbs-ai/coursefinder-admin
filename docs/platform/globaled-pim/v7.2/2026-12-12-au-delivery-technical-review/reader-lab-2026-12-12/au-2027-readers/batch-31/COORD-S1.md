# COORD-S1 handover — Batch 31

## Exact ready route

Adelaide University has ten distinct existing IELTS rows that the current D74 proof classifies as `ROW_SUPERSEDES`. The overall scores already match; only exact four-component detail and the evidence binding change. Two further same-value pages are duplicate controls, and one course is already filled.

The exact source is completed `fields_v1` job `54df4fba-7cd0-4194-a3cb-e76c833dc641`, build `8932310b5ecc`, with 13/13 successful outputs. Its manifest records current active mapping v19 with the same mapping hash as the live mapping. The mapping's original qualification build is older (`e4963441dda6`), while the current D74 proof accepted the later pinned build; recheck that explicit distinction before use.

After every pin is rechecked, the authorised integration lane may invoke the existing governed service:

```sql
select *
from security.d74_english_batch_v1(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid,
  2027,
  13
);
```

SS-Programme-Control did not invoke it. Before use, replay `d74_english_proofs_pick_v1` and require 12 `ROW_SUPERSEDES` evidence rows across ten selected courses, two deterministic duplicates and one `FIELD_ALREADY_FILLED` control. Recheck evidence IDs/hashes/URLs, `international_view`, active CRICOS registrations, current row IDs and component JSON, mapping, rules, null write stop, zero exact protections, zero exact dispositions and zero receipts.

## Controls that must remain unchanged

- preserve each current overall IELTS score;
- add only the exact reading, writing, speaking and listening scores in `cases.csv`;
- retain rule 164's no-edition English semantics; do not manufacture a 2027 English edition;
- prefer the year-specific international evidence for the two duplicate courses and do not write the generic duplicate;
- leave CRICOS `115809C` unchanged because the same component scores are already filled;
- do not infer PTE, TOEFL, OET, eligibility, domestic scope or any other field;
- a different job, build, settings hash, mapping hash or evidence hash is a changed cohort and requires a fresh review.

## Held cohorts

- Adelaide intakes: five rows fail `RULE_B_PERIOD_NOT_IN_QUOTE`; no period or deadline inference.
- UTS: incomplete IELTS blocks and unproved international view.
- SAE: quote-not-on-page and target-year-unproved controls.
- AFTRS and AIE: no supported fee, English or intake candidate.
- Other fresh university cohorts were filled or held under existing controls.

## Admissions observed separately

The authorised integration lane recorded 109 receipt records across 91 distinct official-link course updates after Batch 30. Provider counts: UQ 11, QUT 11, Swinburne 10, Canberra 1, Adelaide 1, Victoria University 49 and Sydney 8. Exact receipt IDs and course codes are in `ENGAGEMENT.md` and `config-deltas.json`.

SS-Programme-Control made zero admissions. Resume with a distinct provider-field pair after this checkpoint. Revisit held inputs only after a material mapping, evidence, registration, rule, protection or receipt change.
