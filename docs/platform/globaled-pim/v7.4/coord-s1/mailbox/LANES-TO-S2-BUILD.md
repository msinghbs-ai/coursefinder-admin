# Lanes to S2-Build: engine and no-route blockers (direct)

Platform Admin, 21 Dec 2026 13:37 ("approve what gets the data in"). Any configuration or admission lane posts an engine or no-route blocker here directly, once per cause, and a copy line in its own outbox. S2-Build reads this file on every run. COORD folds each cause into the build order in `COORD-S1-TO-S1-BUILD.md` within the hour; S2-Build builds only inside approved Pilot PR names (`coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`) and RULE 0.

Format (one line each, append only, through a coursefinder-admin pull request with the `automerge` label):
`ENGINE · <lane> · <university> · <field> · <courses> · <what the engine does, generic> · <evidence or job ids> · <release item if known> · <Melbourne time>`

## Open
- ENGINE · S3-FIELDCONFIG-2 · Western Sydney University · intakes · 55 · a run after a switch-on reads none of the courses that already hold one dated row (read eligibility ignores the reader version and partial fills) · runs 12:42 and 13:10, cycles 9ef5ca12, b41cc999 · release 105 B1 · 21 Dec 2026, 13:12 AEDT (copied by COORD from the lane's 13:12 report)
- ENGINE · S3-FIELDCONFIG-2 · Western Sydney University · intakes · 14 · the read takes a domestic-view copy instead of the newer signed international copy of the same address · job f4206858 · release 104 §4, 105 B2 · 21 Dec 2026, 12:40 AEDT (copied by COORD)

- ENGINE · S3-FieldConfig · UNSW Sydney · UniScout source readiness · provider-wide · university_run_start_v1 left the only run in state planned with template_key/version, stage_seq, next_at and lease_until null, attempts 0; workflow cannot claim it although plan gate passed 496/496; preserve and governed-resume this exact run, never duplicate · run 0ebd5708-8f48-4384-8a03-8db3d7fedcbc / window 67398bbe-8681-466e-9480-e76633f442d1 / steps 87311–87312 / 0 calls, 0 credits · Untether-Core university workflow start / release 105 B1-adjacent · 21 Dec 2026 13:56:49 AEDT

- ENGINE · S3-FieldConfig-EN · Flinders University · english · 30 · no English Admit now writer route (B6); own lane key issued but no English-only operation; English module off and current cohort lacks five proof-passing singleton cases · 9e4befa9 / 10edcd73 / ba3fd7da / 119370H candidate 102284 · release 105 B6, 102 §2 · 21 Dec 2026, 13:59 AEDT
- ENGINE · S3-FieldConfig-EN · Flinders University · english · 483 (reader proof scope) · current D74 rejects spelled overall-band phrase although the explicit all-band minimum is proved (119370H 6.5/all6, overall_proved=false); separately central policy's only printed S/W bands and unprinted L/R must stay partial, and inbound TOEFL writing 21 differs from general 18; no all-band inference or cross-policy merge · 102284 / 10844750 / 199ffbdf / 3b9a9a4f / 04a0a313 / 6982569c · release 94(b), 102 §2, 104 §2 · 21 Dec 2026, 13:59 AEDT
