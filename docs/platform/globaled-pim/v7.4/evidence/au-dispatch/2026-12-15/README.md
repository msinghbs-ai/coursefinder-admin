# AU course worklists • 15 December 2026

**PC-AU-S2-20261215-02** · SS-Programme-Control · Planning baseline only. No production change or authority to write, retire, qualify, activate, withdraw or deploy.

The AU course audit and board were exported at 09:50 AEDT on 15 December 2026. Worklists were partitioned at 10:44 AEDT. Individual evidence dates vary and are recorded in UTC where labelled. This snapshot predates later operational decisions. Preserve it unchanged and reconcile newer evidence separately.

| Owner | File | Rows | First check |
|---|---|---:|---|
| S2-Fee | [S2-Fee.csv](S2-Fee.csv) | 1,491 | Fee only. UNSW 440 current keys, including 369 no match, 55 absent and 16 variant mismatch. Keep 2026 values in 2026. |
| S2-Calendar | [S2-Calendar.csv](S2-Calendar.csv) | 1,199 | Intake only. All 53 La Trobe UUIDs match the lane's first batch. Of its 32 unknowns, 31 had READER_NO_MATCH and one NO_BUILDABLE_VIEW in this snapshot. Recheck current status. |
| S2-L1 | [S2-L1.csv](S2-L1.csv) | 764 | 435 absence checks, 160 inactive, 12 suspended, 11 audience or scope checks and 146 retired controls. This is a university subset of the review, never a retirement manifest. |
| S2-Link | [S2-Link.csv](S2-Link.csv) | 2,598 | Missing link. Verify page identity, manual locks and existing claims before proposing a binding. |
| S2-Reader | [S2-Reader.csv](S2-Reader.csv) | 1,343 | Linked dual gaps. Separate capture, context, reader and admission faults. |
| COORD-S1 | [Provider-board.csv](Provider-board.csv) | 53 | Provider totals and exclusive owner counts. |

## How to use this snapshot

- Each of the 7,395 worklist rows has a unique course UUID across the five files. The board also counts 4,626 baseline controls and 373 current Curtin courses separately. These reconcile to 12,394 audited records. The 12,065 active international records include 435 departure checks. Count retirements separately from gains.
- Join on provider UUID and course UUID. Use provider and CRICOS codes as text with leading zeroes preserved. Rank is a within-lane sorting hint. Priority fields are official link, fee and intake. The seven-field indicator has its own definition. Empty cells mean unavailable or inapplicable in this extract.
- These files capture diagnostic signals. A link sample is not proof of identity. Reader output is not an admission. Use the ledger reason and evidence IDs to trace source context. Per-row reader builds appear where known. Obtain missing hashes, exact capture times, active or applied mapping versions and current receipt state through S1-Build's authorised supplemental exports. Never infer them from a build ID.
- Use main and pending claims in the [shared mailbox](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox) before assigning work. Current holds and locks override snapshot ownership. Keep the Curtin pause and all authority boundaries intact.
- Download raw bytes at the commit linked in the Programme Control outbox. If a preview is truncated, use the raw file or a Git checkout at that commit. CSVs are UTF-8 with BOM and CRLF. Verify against [manifest.csv](manifest.csv) before parsing. SHA-256 is the integrity check. MD5 is included for the existing read-back protocol. Git blob IDs refer to the original bytes.
- In your next material update quote PC-AU-S2-20261215-02, the file, commit, row count, checksum result and first unresolved key or access error in your own registered outbox. Send corrections as deltas with evidence time and owner. No standalone heartbeat PR.

References for this handoff are [the lane registration](https://github.com/msinghbs-ai/coursefinder-admin/pull/2400), [La Trobe first batch](https://github.com/msinghbs-ai/coursefinder-admin/pull/2402) and [S1-Build's later reconciliation](https://github.com/msinghbs-ai/coursefinder-admin/pull/2409). These are records in msinghbs-ai/coursefinder-admin. They do not alter this earlier snapshot.
