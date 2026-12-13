- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 07

No service-compatible provider configuration delta is supported by this bounded batch. Six distinct provider-field pairs were advanced and each stopped at a specific evidence, identity or engine boundary rather than being broadened into an unsafe rule.

| Provider / field | Current evidence | Result |
|---|---:|---|
| Macquarie / English | 84 active international courses missing English; 22 have current-hash bound field results; three contain a partial IELTS result | **Held — engine plus identity.** The real pinned reader sees overall 6.5 and Reading 6 only, while the named-block proof returns null for the six-line table. The three course bindings also lack a proved page identity. |
| UWA / English | 68 missing; 59 current-hash bound field results | **Held — no value printed.** None of the 59 stored field outputs contains IELTS. No default is inferred. |
| UTS / English | 46 missing; one current-hash bound field result | **Held — input plus mapping state.** The only bound result has no IELTS, 45 have no current bound evidence, and mapping versions 28 and 29 are both active. |
| Macquarie / deadline | 30 stored closing-date results | **Held — edition/applicability.** Every value is dated 2026. The target has 302 active 2027 intake rows but no deadline rows, proofs, receipts or ledger decisions. A prior-year closing date is not automatically a 2027-intake deadline. |
| UWA / deadline | one stored 2027 closing date | **Held — identity.** Evidence `a257a662-cc09-414d-8701-4a8efdba2ea9` prints CRICOS 107726F but is bound to 058929E with no identity basis. The actual 107726F course is separately bound to handbook evidence which has no deadline. |
| UTS / deadline | 352 current-hash bound field results | **Held — no value printed.** Zero results contain a closing date. |

The current UWA official-link rule was also checked and skipped unchanged: all 235 existing handbook URL/code pairs are one-to-one, while none of the nine bound pages among 25 missing-link courses matches that rule. Widening it would not repair the missing inputs.

## Exact pins and why no delta exists

- Pilot reader commit `1b4c5c8510ded675b32105a357dc9633ee3821d8`; `ondemand.ts` blob `5db2733651b3e43a40af940c298adca11d0a4588`; `d74-proof.ts` blob `4127d3fb279b560d1857a48c54e11eda9e565ed3`.
- Macquarie mapping v29 SHA-256 `020e4e2fd14cce38d4cda977d41b3d0c638c9bd8a46ec33f69b498c0eddf5a1c`.
- UWA mapping v16 SHA-256 `9896846ead705b4e781b66c53cdf3c58bd685215e21758e87e8cdd5d87065043`; active `all.course_code_patterns` value MD5 `8f136fc59c876468e74dcdd841e67aec` and `all.course_page_preference` value MD5 `90290b9a8273d35fcf56aa7321939ae7`.
- UTS has two active mappings: v28 SHA-256 `980d3c318928ea05b204dc16c4cb8ca8ce8b222eb87fb1b1d278dfef4196f988` and v29 SHA-256 `529765895b85fb13d5e480e36779e537b8544d884af1b289cd039d53da061c2f`; v30 is qualified and repeats the v28 hash. The review does not choose or activate one.
- `readClosingDate(text, 2027)` deliberately reads a printed 2026 or 2027 date. `deadlineChecks` proves that the date and quote are present but does not prove which intake the deadline belongs to. Provider configuration cannot add that relationship.
- No provider English rule can make the generic IELTS parser consume Macquarie's heading followed by five score lines. That is a Rule 0 engine capability gap, not a university fact row.

## Counts

| Measure | Before | After review |
|---|---:|---:|
| Active English rows | unchanged | unchanged |
| Active 2027 deadline rows across the tested providers | 0 | 0 |
| New canonical admissions | 0 | 0 |
| New Layer 4 items | 0 | 0 |
| Saved provider rules or mappings | 0 | 0 |
| Review-only configuration drafts | 0 | 0 |
| Material holds newly documented | 0 | 4 classes |

The complete Macquarie deadline IDs and hashes are in [macquarie-deadline-cases.csv](macquarie-deadline-cases.csv). The English and UWA identity controls are in [cases.csv](cases.csv). No page body or secret is included.

## Cohort cursor

Earlier tuition work and the CSU/Deakin older-only intake cases remain delivered or held with no changed dependency. Batch 06 AER proposals remain Claude's separate integration responsibility and were not repeated. The next distinct cursor is UWA and UTS scholarships, then explicit application deadlines at other providers where the stored page proves both the target course and the intake/edition relationship; official links follow only where an existing stored page supplies an exact provider-owned identifier.

[Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [configuration result](config-deltas.json) · [engagement record](ENGAGEMENT.md).

No deployment, service write, capture, paid call, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Previous and later editions are preserved. Review-branch baseline `783c380b641748d744de8b074106fd2b22baea9c`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Integrate this as a held review checkpoint only. Do not activate a provider rule. Route the multiline IELTS and deadline-to-intake relationship gaps to the authorised engine lane only if separately approved; reconcile UWA and UTS identity/mapping state before any replay.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 12:08 AEDT
