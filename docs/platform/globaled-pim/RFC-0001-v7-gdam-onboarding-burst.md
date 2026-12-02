# RFC-0001 — globalED PIM v7.1 / GDAM onboarding burst and steady-state control

Version 1.0 — design package in preparation, 2 December 2026 AEDT.

**Policy decisions:** locked by the Platform Admin's architectural RFC prompt. **Implementation:** not deployed. **Spec claim:** `s1530`. **Migration claim:** `20261211003000`. **Owner:** S1-Build, sole integration/release controller. Existing spec claims `s1527–s1529` and PR #1857 migration claims through `20261211002000` are preserved.

This stable document will contain the full schema, state machine, lifecycle, failure controls, visual board references and implementation gate. No live schema/settings/job/container/monitor action is authorised merely by this reservation.

## Backend architectural audit and normative addendum — 2 December 2026

[Master Delta & Gap Controller engineering design](MASTER-DELTA-GAP-CONTROLLER-DESIGN.md) contains the complete backend schema, state machines, dispatcher/allocator handshake, five risk controls, incremental v7 refresh and 25 validation cases. It preserves this parent s1530 reservation and reserves s1533/20261211007000 for the detailed backend contract. Existing uncommitted RFC design work in the shared checkout is preserved and must integrate this addendum; no runtime implementation or accepted performance is implied.

The [v7.1 + GDAM integration design v1.1](V7.1-GDAM-INTEGRATION-DESIGN.md) and [architecture graphic](visuals/studysearch-v7.1-gdam-integration-v1.1.svg) show this contract inside the existing pipeline: admission-only Governor, separate Planner occupancy, existing native queues/dispatchers, fenced execution, GDAM/domain admission and per-revision publication. Human locks and uncertain paid reservations survive worker expiry.
