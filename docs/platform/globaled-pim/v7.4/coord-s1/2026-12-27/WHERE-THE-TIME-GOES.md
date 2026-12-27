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

## Part 2: is it settings, UniFinder or a later module? (28 Dec 2026, 02:55 AEDT; the Platform Admin's question of 02:47)
**Australian universities, active courses open to international students: 4,261 have no live 2027 university fee.**

| Where it stops | Courses | Module |
|---|---:|---|
| No page linked at all | 1,489 | UniScout (finding the page) |
| Page linked | 2,772 | |
| – no dollar amount on that page | 1,418 | UniScout, or the university prints fees elsewhere |
| – amounts, but no 2027 beside one | 717 | Edition not out, or another page |
| – 2027 printed near an amount and not read | up to 206 | Settings. **But all 18 I read, at nine universities, were domestic, first-year domestic, a scholarship or another year,** bar two that need a look (Western Sydney Laws, RMIT C5402). Refusing them is right |
| – **read, 2027, and not live** | **172** | Identity: 112 pages print another course's code, 44 print none, **16 print the course's own code** |

The rest of the 2,772 were never read or have no stored text. Courses can sit on a list the page test does not see.
- **By code: see the correction below. The first figures here (604, 227, 3,430) were wrong.**
- **Starts, same test:** 2,888 missing with a page linked; 293 read and not live; a dated 2027 day printed and not read on 120. 67 of those are Curtin's, and the seven I read were an open-day banner (21 January), not a start. 518 print a month only, which needs an approved calendar (Melbourne 107, UWA 63, Flinders 48, James Cook 32).
- **UniFinder:** 12 runs in all, on 26 December, at three universities (ACU, Sydney, Melbourne). 7 failed, 1 proposed nothing, 4 saved a draft, none is live. It never ran where a gap was measured.

**So the settings are not the main loss. The page is.**

### Correction (28 Dec 2026, 03:00 AEDT, COORD-S1)
My first code test used a narrower reading of the page. Re-tested on the full page text, 4,049 courses with a CRICOS code and no 2027 fee:

| Linked page | Courses |
|---|---:|
| No stored copy | 1,277 |
| Prints the course's own code | 1,338 |
| Prints only other codes | 291 |
| Prints no code | 980 |
| No text held | 163 |

- **The 227 are mostly not wrong links.** 119 are another copy of the same address (all 49 of Notre Dame's), 42 are lists or guides, 26 are old years or archives. **24 are a different page and 16 have no link now: 40 to check.** File: OWN-CODE-COPIES-227-CORRECTED.csv, column `kind`.
- **Read, 2027 and not live: 229, not 172.** 120 print only another course's code, 69 print none, **37 print the course's own code**, 3 have no text.
- What stands: the page is the main loss (no copy, or no amount on the page), and UniFinder has barely run. "Wrong link" is a small part of it.

## Part 3: why we check far more than we fill
- 72 runs in 72 h: 32,889 fee checks on 3,843 courses, **8.6 checks a course**; 24,916 (76%) already had the 2027 fee.
- **Cause: a request for one course runs the whole university.** Asked for 1 Flinders course on 27 Dec 18:52, planned 429. Asked for 1 Western Sydney course on 28 Dec 00:11, planned 272. The write is limited to the course asked for; the plan, the read and the evaluation are not.
Signed: COORD-S1
