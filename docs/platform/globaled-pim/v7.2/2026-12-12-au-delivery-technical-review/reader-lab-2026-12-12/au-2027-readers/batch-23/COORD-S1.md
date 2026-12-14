# COORD-S1 handover — Batch 23

## Exact ready route

Adelaide University course `115678J`, Bachelor of Aviation, is isolated in job `0798162e-3d94-4d96-bdef-169d4013fb23`. The real pinned `d74_english_proofs_v2` path returns exactly one `ROW_SUPERSEDES` row:

- current active IELTS: overall 6.5, component object empty;
- official candidate: overall 6.5, Reading/Writing/Speaking/Listening 6.0;
- evidence `64843ded-1746-4c66-9219-4aa3197e5f96`, hash `9bc87d71438db90667557fd94a9a3e1208c948cce3651cf13a9c0d1d81fe4e89`;
- active mapping v19 and active rules hash are pinned in `config-deltas.json`;
- zero locks, open updates, open Layer 4 items and English receipts.

The authorised lane may recheck and invoke `security.d74_english_batch_v1(provider,job,2027,1)`. SS-Programme-Control did not invoke it. The ready job has no stored result-settings value; treat that as a mandatory recheck, not an inferred hash.

## Held shared job

Job `e4f71125-55d6-4460-ac0a-83725cc63660` contains 20 new exact courses after excluding `115710C`, `115909K` and `116010A`, which were already delivered in Batches 16/20. The batch function cannot select course IDs. Do not invoke the broad job until the authorised integration lane has an exact filtered job containing only the 20 registrations listed in `config-deltas.json` and `cases.csv`.

Seven `FIELD_ALREADY_FILLED` rows in that shared job are negative controls and must remain unchanged. Do not create a provider default or broaden component scores to courses outside the exact list.
