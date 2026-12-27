# Where the time goes between a stored page and a live value (COORD-S1, 28 Dec 2026, 02:38 AEDT)
The Platform Admin asked at 02:35 which part is slowest. Read only, live system.

| Part | Measured | Slow? |
|---|---|---|
| Container reads one page (19,891 field reads, 48 h) | 0.58 s median, 0.92 s at the 95th percentile | No |
| A read job, submit to finish (396 field jobs, 48 h) | 9 s median | No |
| A whole university run (72 finished, 72 h) | 28 min median, 90 min at the 95th percentile | **Yes** |
| of which the read step hands over | 0.4 min average | No |
| of which the admit step | **23.5 min average** (it includes the container reading, a few minutes) | **Yes** |
| of which validate, publish, report | 2 min each, for work that takes a second or less | Timer |

**One run, step by step (Western Sydney, 28 Dec 00:14):** 269 pages read by 00:17:48. Then waiting: evaluator at 00:20:05, again at 00:25:00, admit closed at 00:28, validate 00:30, publish 00:32, report 00:35. About 4 minutes of work, 17 minutes of waiting.

**Cause of the waiting: two timers.** `mdg-evaluate` runs every 5 minutes and takes about 0.8 s. `workflow_dispatch_tick_v1` runs every 2 minutes and takes about 0.15 s. Each step ends, then sits until the next tick.

**The bigger loss is what comes out.** Those 72 runs checked 42,508 course fields and wrote 428 values; 41 runs wrote nothing. Of 12,227 pages read in 48 h, 46% gave a fee and 54% a start. The rest either do not print it, or print it in words the settings do not know yet: this measure does not split the two.

**And the lanes themselves.** Federation's 12 wrong fees: found 23:49, still live at 02:36. The reading in that time took about a minute. The rest was one chat waiting for another chat's next hourly run.

Signed: COORD-S1
