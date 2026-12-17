# Maintenance hold review

S2-Build-Reader, 17 Dec 2026, for the Platform Admin. Read only: nothing was changed, resumed or run.

## Recommendation
**Keep the hold.** Do not use Resume Pipeline to start the entry reader. It would switch on 79 scheduled jobs at once. Move the entry reader out from under the hold on its own instead.

## What the hold is
- On since 3 December 2026, 10:41 AEDT. Reason recorded: recovery from incident 20261203-1014, pause all enrichment jobs, keep the consumer API, Admin and Portal running.
- The cause is recorded as fixed the same day (capped and staggered re-capture, database load gate; s1587). I found no record that closes the incident or decides the resume.
- An earlier S1-Build record says only the Platform Admin decides the resume.

## What it still stops

| Item | State |
|---|---|
| Jobs the pause switched off and has not restored | 135 |
| Would switch on at resume | 79 |
| Blocked from restore (D22) | 44 |
| Already on again | 12 |

The 79 include 18 that run every minute or every two minutes, lane dispatchers, Layer 4 drains and jobs that can spend on AI or captures (`boost-extract`, `boost-fields`, `central-ai`, `cricos-peo`, `nz-cop`, `firecrawl-runs`, `ai-eval`). Active scheduled jobs would go from 24 to 103, under the limit of 140.

The hold also stops these functions by itself:

| Function | Effect while on |
|---|---|
| `aer_section_sweep_v1` | Entry sentence reading, every university |
| `aer_det_sweep_v1`, `struct_det_sweep_v1` | Deterministic entry and structured readers |
| `flag_recheck_v1`, `flag_requeue_v1` | Flags are not rechecked; no job is switched on |
| `waste_idle_guard_v1` | No idle job is switched off |
| `admin_automation_control_v1` | A job can be paused, not started |

## What it costs
- 12 universities have entry sentence rules. 1,540 of their active courses have no academic entry row. The reader has never read a page.
- Its schedule reports success: 138 "succeeded" runs in the last 24 hours, all held. A held run should not count as a success.

## Options

| Option | Effect | View |
|---|---|---|
| Resume the pipeline | 79 jobs at once, including jobs that can spend | Not recommended |
| Keep the hold; move the entry reader to the container | Follows the approved container plan (ECB-4). Other jobs stay off | Recommended |
| Let one named target run under the hold | Needs an engine change; v7.4.2 says the engine enforces pauses | Only if ECB-4 is late |

After the incident is closed, restore jobs in small named groups, not together. The current resume has no way to do that.
