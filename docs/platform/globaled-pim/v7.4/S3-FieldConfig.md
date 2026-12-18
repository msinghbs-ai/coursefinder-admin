# S3-FieldConfig · Extraction Rules · v7.4.3

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S3-FieldConfig
REQUIRED AGENT: Existing S3-FieldConfig chat
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: PC-S3-FC-01 | AU53 intake Extraction Rules | 00098G, 01241G, 00102E
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control
```

## Start now

Read [operating model](../../AGENT-OPERATING-MODEL.md), [v7.4.3](README.md), [field ownership](FIELD-CONFIGURATION.md), [mailbox index](../v7.2/coord-s1/mailbox/README.md) and current PC, COORD and Build outboxes on main. Check pending Admin records for competing claims. Your role is active as draft support only. Acknowledge PC-S3-FC-01 in [your outbox](../v7.2/coord-s1/mailbox/S3-FIELDCONFIG-TO-COORD-S1.md) and begin this assignment immediately. The common prompt resumes this brief. Do not start another chat.

## First assignment

Prepare draft Extraction Rules for 2027 intakes only. Start with UNSW Sydney 00098G (24 historical rule-needed keys), Southern Cross 01241G (25), then Wollongong 00102E (7). Compare current mapping and existing aliases before proposing a difference.

- UNSW: distinguish the Intake Period list from the subsequent academic calendar description. For a list containing only Term 1 and Term 2, a reference to three standard terms elsewhere must not emit Term 3. Inspect v14 and existing period aliases #249 before proposing a change.
- Southern Cross: bind location and teaching period to the same course row under the location, teaching period, annual fees and CRICOS headings. Preserve campus-specific availability. A neighbouring row cannot contribute a period. Check v23.
- Wollongong: isolate the actual Starts or session block from applicant background and historical intake statistics. Preserve year and site. Compare v27 and alias rule #276.

For each block supply a proposed selector, stop boundary, typed captures, normalisation and precise delta against existing supported operations. Include a source-backed example where available, an exclusion, a conflict and an unchanged sibling. Label constructed controls. Never invent a missing date, label, rule key or calendar relationship. Where existing configuration already covers the layout, return REUSE with the failed comparison or evidence gap. Do not write an admissions parser.

Use the [assigned sample index](evidence/au53-field-profiles-20261218/S3-FieldConfig-01.csv) (9 bounded references), [field profiles](evidence/au53-field-profiles-20261218/B-profiles.csv), [rules](evidence/au53-field-profiles-20261218/B-rules.json), [prior comparisons](evidence/au53-field-profiles-20261218/C-ownership.csv) and [intake controls](evidence/au53-field-profiles-20261218/C-rule-drafts.json). Match by provider AND field. Counts are historical, not admission targets. TEXT_MATCHED identifies comparable stored text, not proof of eligibility. Exclude UNVERIFIED_DO_NOT_USE. Hash references alone cannot prove wording. Use existing authorised evidence only. If the necessary source or active rule is unavailable, identify the exact missing evidence or version, complete the unaffected work and send COORD the narrow request. No repeat of previous screens.

## Deliver each usable result

Append an AEDT timestamp, assignment ID, provider, field, source references, prior rule/version, proposed delta, checks, held cases and next owner to your own outbox. Include structured drafts there or link to your own uniquely named evidence file in evidence/au53-field-profiles-20261218/. Use the normal records-only Admin PR with automerge. Read back the merged record. Do not wait for all providers before handing COORD a usable draft. If the connector cannot post, return the exact entry in chat and state the error. Never edit another outbox.

COORD-S1 independently qualifies drafts. PC handles escalations and the Google register. S1-Build owns Pilot integration and authorised execution. No self-approval, production edits, new SQL authority, configuration activation, Pilot code or PRs, runs, captures, schedules, spend or direct Sheet edits. Skip other claimed scopes. No expansion until a new explicit assignment. At a safe checkpoint and before handoff, read latest main and pending records. Never replay an unchanged assignment.
