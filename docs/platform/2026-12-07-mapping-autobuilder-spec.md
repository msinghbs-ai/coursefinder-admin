# Mapping auto-builder v1.0: one PR for now and for every future onboarding

COORD, 07 Dec 2026 00:15 AEDT. It replaces B-3 in the gap plan, and is for S3-BUILD. Live data was read at 00:08 to 00:12.

## 1. What a mapping is (from the live Adelaide v15 mapping)

A mapping is one JSON document per university version (`pipeline.uni_adapter_mapping_versions.mapping`). It tells the readers where the course pages are and how to read each field on them.

| Block | What it says | Needed for |
|---|---|---|
| `url_pattern` | Regex for a course page URL on the official site | Every module |
| `discovery` | How course pages are found (`map`, constructed URL, fallback) | Every module |
| `identity` | How a page is tied to a catalogue course (`cricos_on_page`, `cricos_or_title`, `cricos_schedule`) | Every module |
| `page_view` | How the international view is reached (`intl_url`, `query`, `toggle`, `none`) | Fees, intakes |
| `year_context` | Where the year comes from (URL or page text) | Fees, intakes |
| `patterns.cricos` | Regex that finds the CRICOS code on the page | Identity |
| `patterns.intakes` / `intake_block_re` / `schedule_intakes` | Regex for intake months or dates, or a schedule source | Intakes |
| `patterns.fee_page_year` + `fee` (label, period, year rule) / `fee_schedule` | Regex for the fee and its unit and year, or a fee schedule PDF or page | Fees |
| `calendar` | 2027 international teaching periods with an evidence id (Rule B) | Month-only intakes |
| `english` / `entry` | English and entry requirement readers | English, entry |
| `windows`, `sources`, `exceptions`, `author` | Re-read months, official sources, known exceptions, who wrote it | Housekeeping |

The shape is checked by `security.uni_adapter_mapping_check_v1(p jsonb)`. Drafts are saved by `security.uni_adapter_mapping_save_v1(provider, mapping, state, qualification, reason, source_ref)`.

## 2. What is actually missing for the 11 (live, 00:12)

Most of the 11 are not missing a mapping. 8 have draft mappings written today that pass the shape check, but every draft is missing modules, and few pages are stored.

| University | Latest draft | URL pattern | Intl view | Fees | Intakes | 2027 calendar | English | Entry | Site map: URLs / stored / planned |
|---|---|---|---|---|---|---|---|---|---|
| Melbourne | v9 | yes | none | yes | yes | **no** | **no** | yes | 829 / 35 / 229 |
| Western Sydney | v4 | **no** | not found | yes | yes | yes | **no** | yes | 5,000 (cap) / 21 / 115 |
| Canberra | v3 | yes | none | yes | yes | yes | **no** | **no** | 5,000 (cap) / 23 / 35 |
| Notre Dame | v3 | yes | none | yes | **no** | **no** | yes | **no** | 190 / 63 / 64 |
| JCU | v2 | yes | query | **no** | yes | **no** | yes | **no** | 138 / 8 / 28 |
| Bond | v3 | **no** | none | **no** | **no** | **no** | yes | yes | 5,000 (cap) / 101 / 369 |
| AUT | v1 | yes | none | **no** | **no** | **no** | **no** | **no** | 653 / 1 / 12 |
| Avondale | v1 | yes | none | **no** | **no** | **no** | **no** | **no** | 52 / 4 / 9 |
| **ECU** | **none** | | | | | | | | 222 / 132 / 134 |
| **La Trobe** | **none** | | | | | | | | 503 / 135 / 172 |
| **USQ Sydney** | **none** | | | | | | | | 37 / 1 / 1 |

Two root causes:
1. **Pages planned but never stored.** For example, Melbourne has 229 planned and 35 stored. Patterns can't be mined or proven without stored pages.
2. **No one finishes a draft.** Pilots wrote partial drafts. There is no step that finds the missing modules and fills them, so the 100% sample gate refused them.

ECU (132 pages) and La Trobe (135 pages) have enough stored pages to draft straight away.

## 3. The single PR: present and future

One PR, live on deploy. The same path serves tonight's 11, the 8 university colleges, New Zealand, and any university or country onboarded later.

### 3.1 Validator: `security.mapping_completeness_v1(provider uuid) returns jsonb`

For each module (identity, fees, intakes, calendar, English, entry), it reports `complete | missing:<block> | unproven:<block>` and the next action. Its checks:
- The required blocks for the module are present (table in section 1).
- Stored pages matching `url_pattern`, including the international view, are at least `mapping.min_stored_pages` (G2 setting).
- Each pattern hits on at least `mapping.pattern_min_hits` stored pages (G2), and every hit is a word-for-word quote.
- The calendar is 2027, with an evidence id, when intakes are month-only.

It is read by the brain, by the Onboarding screen, and by the daily sweep.

### 3.2 Brain class `mapping_incomplete`, with executors, all on

| Step | Executor | Tier |
|---|---|---|
| 1 `fetch_planned` | Fetch the site map's planned pages that are not yet stored (plain HTTP, robots respected, never bypass a challenge). Firecrawl only where HTTP fails, inside the cap | 1, then 2 |
| 2 `derive_url_pattern` | Cluster the site-map URLs by path shape. Keep the cluster whose pages carry a CRICOS code or a catalogue course title. Write the regex. Also handles the 5,000-URL cap by mapping again with `include_paths` scoped to the course cluster | 1 |
| 3 `derive_intl_view` | Test `/int/`, `?international`, the toggle markup and a separate international page on stored pages; record the one that shows international fees | 1 |
| 4 `mine_patterns` | Deterministic mining over the stored pages: the CRICOS regex; intake months and dates near start, intake or commence wording; the fee amount near international or annual wording, with its unit word; the year. Keep a pattern only when it hits at least `pattern_min_hits` pages and quotes word for word | 1 |
| 5 `calendar_lookup` | Find the official 2027 international academic calendar (shared with `calendar_missing`) | 1 |
| 6 `fee_schedule_lookup` | Where fees aren't on course pages, find the official international fee schedule (PDF or table) and use `fee_schedule` | 1 |
| 7 `save_draft` | New version = the previous draft plus only the missing blocks filled (never overwrite pilot-written blocks), `author: brain`, via `uni_adapter_mapping_save_v1` state `draft` | — |
| 8 `qualify_by_row` | D74 row-level qualification on the stored pages. Activation stays the separate logged step (D72 scheduled switch-on) | — |

If a step can't prove its block, the gap becomes an exception with the evidence attached. It never guesses.

### 3.3 Onboarding hook (future)

- When a provider is added or classified as a university, or a country is onboarded, `mapping_completeness_v1` runs and opens `mapping_incomplete` gaps for whatever is missing (after `missing_website` and site-map steps when there is no site or map).
- A daily sweep runs over every university-type provider, through the dispatcher (no new cron row, cron at or below 140).

### 3.4 Guards and records

- A spec `// Guards: mapping auto-builder (COORD-314)` with byte-for-byte fixtures: 3 stored pages each from ECU, La Trobe and Melbourne (fees, intakes, CRICOS).
- G2 settings: `mapping.min_stored_pages`, `mapping.pattern_min_hits`, `mapping.autobuild_batch`, each with a label, range, unit and `used_by`.
- G1 catalogue row for the sweep. Housekeeping `Replaces:` / `Retires:` lines. Test register regenerated. Admin record first (C90).

## 4. Order inside the PR's first run

1. ECU and La Trobe: pages stored, draft from scratch.
2. Melbourne and Western Sydney: fill the calendar and English, fix the WSU URL pattern, fetch the planned pages.
3. Bond and Canberra: re-map the 5,000-capped sites by course path, then fill fees, intakes and calendar.
4. Notre Dame and JCU: fill intakes and fees, plus calendar.
5. AUT, Avondale and USQ Sydney: fetch planned pages, then everything.

Relay per university: blocks filled, pages stored, rows qualified, and exceptions with their reason.

## Implementation record for s1718

Pilot #2036 registers the eight executors, the daily mapping-build-daily target and provider onboarding triggers. The signed Admin read is public.admin_mapping_completeness_v1(uuid). Operators can read the gap's provider, pinned page hashes, draft version and per-module native results through the internal records. A partial draft can carry a typed exception. An existing pilot key and existing activation remain under their original controls.

The first implementation reuses stored plans and narrows detected course directories. Its new captures use the first-party direct HTTP path. Newly billed path-scoped maps and paid fallback are awaiting a separate BUILD spend decision. Calendar and fee schedule discovery currently reuse approved calendar evidence and active schedule registrations. A missing source remains visible as an unresolved block.

On 7 December the pre-merge rehearsal matched three signed page-text fixtures each from ECU, La Trobe and Melbourne. ECU yielded a reusable mapping draft and one pinned qualification job across two attempts. These figures come from rollback run 47656425650. The live post-deploy per-university read-back is pending.
