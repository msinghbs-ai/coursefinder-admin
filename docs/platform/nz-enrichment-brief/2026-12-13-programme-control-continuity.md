# Programme Control conversation continuity

13 December 2026 · RM0 · ENG-PC-20261213-2145-CHAT-RESUME-RM0

The Platform Admin requested a generic restart prompt and a handover that stays current across chat limits. [SS-PROGRAMME-CONTROL-HANDOVER.md](../SS-PROGRAMME-CONTROL-HANDOVER.md) is the single rolling file. Link to main for restarts and use exact commits for historical evidence.

[PC-OD3-20261213-10](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) routes all S1 communication through the [GitHub Admin mailbox](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox). The routing table covers Programme Control, COORD-S1, S1-Build and S1-UniFinder-Recovery. COORD-S1 addresses the originating lane in its own outbox. No operational authority changes.

The file contains a copy-ready Programme Control prompt, a compact replaceable checkpoint, the source links and separate recovery prompts for the Claude lanes. The existing hourly Programme Control mailbox task is the maintenance point. Update its instructions in place, preserve its schedule and verify by reading the saved task back. Keep the short checkpoint in the same records-only PR as a related update whenever practical. Unchanged runs need no GitHub write. The task's run history provides the evidence of a check.

For a restart, verify a clean chat can identify its role, governing sources, outstanding work, last comparable measurement, current timer and approval status from the file alone. Reconcile main and open PRs, then continue within the existing lane. A new session does not create a new authority, Pilot PR, timer or human engagement. [Existing mailbox procedure](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/ADMISSION-CHECK.md#scheduled-mailbox-checks) and [Master Plan §3b](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026) still apply.
