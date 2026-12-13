# Firecrawl capture audit: the 53 AU universities

COORD-S1 · 13 Dec 2026 12:35 AEDT · read-only on `fxcwkweaxjtknorudmwp` · asked by the Platform Admin at 12:09.

**Scope:** 45 universities plus 8 university colleges. Counts are for the last 7 days unless stated otherwise.

## 1. Who captures pages, and why

There were about 30,000 page captures and about 26,000 credits, all through the `ondemand-crawl` edge function.

| Caller (`requested_via`) | Captures | Credits | Refused | What it is |
|---|---:|---:|---:|---|
| `course_cycle` | 8,550 | 6,862 | 1,230 | Engine course page cycle (s1905): every linked course page with no capture in 7 days. Rollup target `course-page-cycle`, every 3 min, lane B |
| `claude_session`: workflow fetch | 8,588 | 3,974 | 661 | University runs' fetch stage: plain, click-view and query-view fetches. Rollup target `workflow-dispatch`, every 2 min |
| `claude_session`: chat work | about 3,900 | about 4,000 | about 300 | COORD-S1 on-demand workarounds (97b583fb, f73aec12), sprint and lane recaptures (SPRINT-B/D, S2-Links, MEL12, gold1-fix La Trobe, S1 uni-closer) |
| `claude_session`: AUTO-WAVE | about 750 | about 730 | about 300 | COORD-S1's hourly scheduled task (account task, minute 37), not a database job |
| `declared_view` | 605 | 417 | **458 (76%)** | Gap controller recapture through a declared view (rollup `gap-controller`, every 10 min); mostly USyd v26 (382 refused) |
| Others (MAP1/3, SCH2, fi, mapping_build, s2-english, LINK) | about 330 | about 760 | small | Lane one-offs, 6 to 8 Dec |

**Refusals, top causes:**

| Cause | Captures |
|---|---:|
| `FIRECRAWL_NOT_ACCEPTED_500` | 1,302 |
| `NO_ANSWER` | 657 |
| Address already being captured (duplicate request) | 358 |
| `NOT_RECORDED` (declared view) | 268 |
| 404 | about 390 |
| `COOKIE_INVALID` (UTS, before s1916) | 97 |
| 403 | about 175 |

## 2. Who uses the stored copies, and why

| User | 7-day use | Purpose |
|---|---|---|
| Reader `fields_v1` | 155,810 results on 47,594 pages (about 3.3 reads a page) | Reads fee, intakes, IELTS, CRICOS, link; feeds D74, bulk admission and the field check ledger |
| Reader `page_text_v1` | 77,120 on 69,029 pages | The text D74 proves quotes against; qualification; capture vet |
| D74 proof and judgement | every fee, intake and English decision | GOLD1 quote on page, GOLD2 identity |
| Capture vet (s1929) | every cycle capture | Empty frame, own code, international marker, sections |
| Link re-find (`course_page_refind_v1`) | course page cycle | Proves a course's own page by the CRICOS printed on it |
| UniScout probe, mapping autobuilder, Layer 3 rule proposals | per university | Prove the view; mine fee and intake patterns; propose reader rules |
| D74 course monitor | every 10 min | Fingerprint change detection on course pages ($0 direct read) |
| Other readers | descriptions, scholarships, calendars, PDF tables, entry tables (about 8,800 results) | Other fields |

## 3. What Firecrawl is asked for today

**Every course page capture sends the same fixed request:**
- `formats ["rawHtml","markdown"]`, whole page (`onlyMainContent false`);
- location AU, `en-AU`, fresh (no cached copy);
- no wait after load; 45 s time allowed;
- page actions only where the university's mapping declares a click view.

**Not controllable from Settings:**
- **The Format profiles card does not reach these captures.** Settings › Models & services › Services & limits › Firecrawl › Format profiles lists only the older coverage-sweep lanes (`course_read`, `read_page` and others).
- s1930 lets a capture use a profile through lanes `capture_<caller>`, `course_cycle_retry` and `uniscout_probe`. But those lanes are **not in the screen's list** and **none is mapped** (`scrape_profile_lanes` has no `capture_*` entry; version 1, 15 Nov).
- So every capture by `course_cycle`, `claude_session`, `declared_view`, AUTO-WAVE and UniScout uses the fixed request above.
- `ondemand_crawls.page_format` is empty on every row, so the log does not say what was asked for.

**JSON:**
- The platform deliberately never sends `json` (or summary, question, highlights or onlyCleanContent).
- Firecrawl's `json` format is an AI extraction pass, with extra credits per page. Under GOLD1/GOLD2 it can never be a value source.
- It could only be offered as a finder for discovery lanes, and only on the Platform Admin's decision.

## 4. Is the stored HTML bringing the data we need?

**Freshness:** all 5,450 course-cycle copies at the 53 are from the last 7 days. 1,450 more courses use a copy captured by another lane (not measured here). 3,644 courses have no good cycle copy:

| Reason | Courses |
|---|---:|
| No buildable view | 1,144 |
| Not captured yet | 1,177 |
| Capture failed | 332 |
| Host held | 113 |
| Refused | 94 |
| Vet failed | 42 |

**Content, cycle-stored pages (4,742), latest `fields_v1` reading:** fee read 3,000, intakes read 3,357, IELTS read 2,199.

Where the reader found no fee pattern, the stored text was checked to see whether the data is there:

| University | No fee pattern | Text prints an amount | Fee wording near 2027 | Verdict |
|---|---:|---:|---:|---|
| UNSW | 401 | 283 | 22 | Data present as per-unit rates (179); 2026 fees only: **source absent**, not a capture fault |
| Flinders | 209 | 170 | 130 | **Data present**: reader rule (configuration) |
| Western Sydney | 175 | 173 | 147 | **Data present** (fees also on its fee lists): reader rule |
| **Bond** | 148 | **2** | 1 | **Capture fault:** all 148 pages contain "loading / enable JavaScript". The fee panel is not rendered when Firecrawl takes the page. **Needs a wait or action in the request** |
| Torrens | 108 | 89 | 102 | Data present: reader rule (central fee PDF also a lead) |
| UNE | 93 | 92 | 93 | Data present: reader rule |
| Alphacrucis, Excelsia | 70, 37 | 63, 34 | 0 | Amounts with no 2027: **source absent** for 2027 |
| CQU | 63 | 55 | 54 | Data present: reader rule; central schedule (OD3-F) |
| ACU | 52 | 3 | 45 | Per-unit wording only: check the fee list |
| UWA | 29 | 0 | 9 | Links go to handbooks, not international course pages: **link fault** |
| Avondale | 20 | 0 | 1 | Course page prints no fee: **source absent on page** |
| ANU | 15 | 0 | 0 | Short pages (about 5,000 characters), possibly incomplete loads: check |

**Conclusion:**
- For most universities the HTML load does carry the data. The gap is reading rules (configuration), not the Firecrawl payload.
- The clear payload fault is **Bond**: it needs a wait-after-load or a click in its request.
- ANU's short pages need a look.
- UWA is a link problem. UNSW, Alphacrucis, Excelsia and Avondale are source absence for 2027.

## 5. When Firecrawl fires

| Schedule (Melbourne time) | What | Lane | On |
|---|---|---|---|
| Every 3 min (minutes 2, 5, 8 …) | `course-page-cycle`: captures due course pages; retries failures after 6 h; UniScout starts | B | Yes |
| Every 2 min | `workflow-dispatch`: university runs' fetch and UniScout stages | A | Yes |
| Every 10 min (minutes 6, 16 …) | `gap-controller`: declared-view recapture (20 a university a day) | B | Yes |
| Every 15 min (minutes 11, 26 …) | `layer3-rule-proposal`: may ask for page text ($0) | B | Yes |
| Daily 07:33 | `mapping-build-daily`: mapping derivation (direct reads) | A | Yes |
| Weekly, Monday 03:17 (Sunday 16:17 UTC) | Firecrawl Monitor change watch on declared shared pages (`monitor_cron`, 2,000 credits a week) | external | Yes |
| Hourly at minute 37 | COORD-S1 AUTO-WAVE (Claude scheduled task) | outside the database | Yes |
| On demand | Chat lanes through `ondemand_page_capture_v3` | – | As used |

Day cap: `fetch.daily_firecrawl_credits_max` 16,000 (Sydney day). 6,669 used by 12:06.

## 6. Proposed change: Engine-FirecrawlRequestControl (UI and engine; needs approval by name in the S1-Build chat)

1. **Every capture path under the profiles.** Add the capture lanes to the Format profiles lane list and to the server check: course page cycle, cycle retry, workflow fetch, declared-view recapture, on-demand and chat captures, UniScout probe and AUTO-WAVE. Seed each with today's request (`page_html` plus location AU), so nothing changes until the Platform Admin edits it.
2. **Per-university overrides on those lanes**, for example Bond with a wait-after-load. The override mechanism already exists.
3. **Record what was asked.** Write the profile, version, formats and wait on every `ondemand_crawls` row (`page_format` is empty today). Show "asked for / got" per lane: stored, refused, empty frame, average text length.
4. **Schedule panel on the same card: "When Firecrawl fires".** Every target that can spend credits, in Melbourne time, with on/off, last and next run, captures and credits today. The AUTO-WAVE and the Monitor are shown as external schedules.
5. **JSON:** only if the Platform Admin decides. A "finder only" format for discovery lanes, never on course page or value lanes, with its credit cost shown. Otherwise it stays never-sent as today.

**Configuration available now (Platform Admin session):** none of the capture lanes can be mapped until item 1 ships, because the screen does not list them.

**Not in this change:**
- reader rules for Flinders, WSU, Torrens, UNE and CQU (OD3 and UniFinder configuration);
- link fixes for UWA;
- UNSW, Alphacrucis, Excelsia and Avondale, which are source absence.
