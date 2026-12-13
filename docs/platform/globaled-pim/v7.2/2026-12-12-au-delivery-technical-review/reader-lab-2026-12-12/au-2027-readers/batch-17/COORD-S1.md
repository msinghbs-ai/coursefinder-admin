# COORD-S1 handover · Batch 17

## Hold SAE fee; requalify before any integration

SAE University College job `8d075ee9-1979-427c-92c1-801b9f73d471` on reader `8932310b5ecc` and qualified mapping v12 (`fa56cd28...c21db`) has one fee `ROW_SUPERSEDES` proof: CRICOS `105478M`, A$27,960 active to A$29,640 candidate for 2027. Fourteen other SAE fee rows are `FIELD_ALREADY_FILLED` controls. Identity, evidence hash, registration and target edition are bounded.

Do **not** invoke `security.d74_fee_batch_v1` from this handover. SAE has no active fee mapping, its fee writer is `none`, and there is no `pipeline.mapping_module_qualifications` row for fees v12. The provider qualification is bound to superseded build `45a0b7eabcb9`; the job embedded rules SHA `0e4409cd...f489` also differs from current rules SHA `50768b09...a183`.

The authorised integration lane must:

1. requalify the SAE fee module on intended build `8932310b5ecc` and current active rules;
2. activate fees v12 only if the real activation service accepts all module gates;
3. rerun the exact fee proof, registration, evidence-hash, protection and same-job receipt checks; and
4. use the governed fee writer only if the row remains `ROW_SUPERSEDES`.

No provider rule, mapping patch or inferred default is proposed. Earlier editions and the separate undated registered-total rows remain untouched.

## Next cursor

Continue with a distinct unreviewed provider-field pair in AER, scholarships or course links, or a fee/intake pair only after a recorded evidence, mapping, rule, registration, edition, review or receipt dependency changes. Do not repeat the unchanged older tuition and CSU/Deakin intake holds.

New admissions in this batch: **0**.
