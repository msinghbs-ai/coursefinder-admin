# Charles Darwin University | 2027 IELTS evidence review

13 December 2026 AEDT. Offline rehearsal only. No paid calls, writes, jobs, approvals or admissions. The reviewed data were read through the authorised database connector. All inputs remain held.

## Outcome

Of 175 active international courses, 150 lacked a live IELTS row. The approved central proposal e550567d-321e-448a-b7ad-6ad8c1d0ba2b gave zero writes in security.provider_english_plan_v1. Of the 175, 114 had other_value because other tests already existed, 44 were held, 16 agreed and one differed. security.provider_english_apply_v1 processes only approved write outcomes. A new default proposal would not resolve this.

The targeted reader found 33 missing IELTS rows with a bound official course URL, single matching CRICOS, exact title, 2027 page, international section, hash-matched prepared text and no prior IELTS row, English review history or manual lock. Of these, 26 agree with the approved policy (18 at 6.5 with minimum 6.0, eight at 6.0 with minimum 6.0). Seven higher course exceptions stay separate (four at 7.0 with minimum 6.5 and three at 7.0 with minimum 7.0). No other test can be inferred from these scores.

## Source and failure

[CDU central page](https://www.cdu.edu.au/international/how-apply/entry-requirements). Approved evidence 67481fa9-6f56-4f97-89bb-d9671ca40e80, SHA-256 cd59e97eef524312e1986c4a71db0b5dcdc2c1bca6ab9c32382376d2ac4542b8. Separate stored capture cf703482-3a0a-4f8f-b03a-fb9c9cad3aac, SHA-256 3aa589edf987194c01c6eaae5c54cf92628e92b80a4aba1b7854fdaebc4e506c, page_text_v1 job 9911021b-a553-4ec8-a8f8-0b5fd422e5f8, lines 327 and 358–360 independently confirm caveats and defaults. The central policy has no verified 2027 edition. The year comes from each course page. The separate VET proposal 5b31ba1c-4683-4dfd-b405-3bb99bdc483b would propose five diploma writes but lacks verified vocational classification here. Do not approve as a batch.

Calling security.ielts_named_block_v2 on each full prepared text gave a different overall from the international row in 25 of 33 cases. On Graduate Certificate of Public Health 0101048, line 392 contains a two-column domestic row. Lines 402, 412 and 414 establish the correct 6.5/6.0 international requirement. The current native matcher selects 6.0 overall on the full text and treats the isolated international line as IELTS_BLOCK_INCOMPLETE because the label ends in a colon. This is a reading risk. No incorrect admission was demonstrated.

## Integration

Use review-inputs.json as QA fixtures, preserving evidence IDs, builds, jobs, hashes and original quotes. Never submit these records as verified proofs. Both candidate provider values in draft-rules.json use the argument names of security.reader_rule_set_v1. Both passed security.reader_rule_check_v1 and matched the isolated positive control. The existing patterns still recognise a minimum within the dual row. Do not activate these rules alone. The native complete block takes precedence over the fields_v1 result in security.d74_english_proofs_v2.

Engine gap for COORD and S1-Build — enforce the international section before the first complete block and accept the colon in labelled uniform minima while preserving verbatim text, row boundaries and all four bands. Reject mixed columns. Verify both database and container candidate routes, rerun existing D74 qualification, then compare security.d74_english_proofs_pick_v1 on a qualified fields job for the provider, field english and year 2027. Respect existing holds and preserve other tests. Require canonical and consumer readback for each authorised change. No broad default, writes to shared settings or new scheduler.

Run evidence.sql read-only. Export the resulting JSON array temporarily outside the repository, then run `node replay.mjs /path/to/input.json`. Compare against review-inputs.json. Run validate.sql read-only and `node --test test.mjs` (three passing tests). New captures, eligibility or decisions can change the counts. The classification is evidence triage, never permission to write.
