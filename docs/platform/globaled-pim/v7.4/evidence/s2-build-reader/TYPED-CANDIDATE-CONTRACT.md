# typed-candidate-v1: interface proposal (S2-Build-Reader, 15 Dec 2026)

**Status:** proposal, tested in local copies only. No Pilot branch, PR, deployment or live change. Package: Engine-V74-ReaderNormalisation.

**Patches (15 Dec 2026), all against Pilot #2266 head `42681a4b0`:**

| Patch | Files | Owner |
|---|---|---|
| [`reader-typed.patch`](reader-typed.patch), **superseded 15 Dec 2026 20:30** by [Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) | `typed-candidates.ts` (new), `ondemand-calendar.ts`, container `server.ts` and `Dockerfile`, spec and fixtures | S2-Build-Reader (slot 3) |
| [`ondemand-dates.patch`](ondemand-dates.patch) | `ondemand.ts` | S1-Build, to accept or decline |
| [`gateway-pass-through.patch`](gateway-pass-through.patch) | `cloudflare/reader-burst/src/index.ts` and one test | In Pilot #2267 from 15 Dec 2026 23:51 (S1-Build #2789, COORD-S1 #2790) |

The stale-year rule is S1-Build's and is already in #2266.

## What changes

- **Typed records:** `/fields-v1` adds `typed_candidates` only when the job sends `typed`. The rest of the answer is identical.
- **Calendar reader:** an impossible date is never a row, and the valid row stays.
- **With `ondemand-dates.patch`:** the page and closing-date readers do the same. Without it, the older reading still emits such a date, and the typed record holds it.
- There is one implementation: the container image copies the same files the edge function uses.

## Request (added to the existing `/fields-v1` body)

```json
{"typed": {
  "context": {"provider_id": "", "course_id": "", "evidence_id": "", "evidence_role": "", "mapping_id": "", "mapping_version": 0, "mapping_digest": "", "reader_build": ""},
  "rules": {"date_role_patterns": ["commencement=<pattern>", "application=<pattern>", "event=<pattern>"], "audience_patterns": ["international=<pattern>", "domestic=<pattern>"], "fee_role_patterns": ["tuition=<pattern>", "domestic=<pattern>", "deposit=<pattern>"], "currency_patterns": ["<ISO code>=<pattern>"]}}}
```

- Patterns are PostgreSQL regular expressions in the existing `name=pattern` form (as `fees.period_patterns`). They are configuration. The engine holds none.
- The source hash, target year and page address come from the verified request, never from `context`.
- **Changed 21:26, 15 Dec 2026:** a context value that is not sent is listed in the record's `missing` **and holds the record** (`lineage_missing`). Before, it was listed only. `course_id` stays optional.
- The container sets `evidence_id` from the request it is answering (`x-ss-request-id`) and `source_sha256` from the hash it checked. Values sent for these in `context` are ignored.

## Record

| Key | Content |
|---|---|
| `field`, `ordinal` | `fees` or `intakes`, and its position in the reading |
| `disposition`, `holds`, `missing` | `candidate` only when `holds` is empty |
| `identity`, `audience` | Provider, course, the codes the page prints; `international` or `unproved` |
| `target_year`, `observed_year` | The year read, what proved it (`quote`, `page`) and the words |
| `value` (fee) | `amount` as text, `currency`, `basis`, `basis_quote`. Nothing is converted |
| `value` (intake) | `date`, `period`, `kind`, `date_role`, `date_role_basis`, `campuses`, `campus_scope` |
| `evidence` | Evidence ID, source hash, role, address, quote, the full line, the lines above it, and the table column header |
| `mapping`, `reader` | ID, version and digest; build and text preparation |

## Holds

| Hold | Meaning |
|---|---|
| `lineage_missing` | The evidence, mapping, provider or build is not named; `missing` says which |
| `audience_unproved` | The page was not read as the international view |
| `year_ambiguous` | The page does not show which year the fee belongs to (one amount under two years, a missing cell), or the reader refused the fee as `pattern_year_ambiguous` or `year_not_associated`. From 21:47 on 15 Dec 2026 this uses the reader's `amountYear` rule on the stored page, not the quote alone. If the quote is not found on the page, a quote printing several years is ambiguous |
| `year_unproved`, `year_conflict`, `observed_year_not_target` | No year proof; the page prints the value under another year, or the quote prints only another year; the value belongs to another year |
| `amount_malformed`, `basis_unproved` | Not an amount; no stated basis |
| `audience_rule_missing`, `audience_unproved`, `audience_ambiguous`, `audience_<name>` | No rule; the page does not say whose value it is; it says two things; it says an audience other than `international`. Judged for each value, not for the page (added 16 Dec 2026, local head `23dbedbb`) |
| `page_edition_not_target` | The page's own address carries another year as a path segment, such as `/2026/` (added 16 Dec 2026) |
| `fee_role_rule_missing`, `fee_role_unproved`, `fee_role_ambiguous`, `fee_role_<name>` | No rule; the page does not say what the amount is for; it says more than one thing; it says something other than `tuition` (added 16 Dec 2026, local head `689d9544`) |
| entry named `neutral` in either role list | Not a hold. Names column headings that say nothing about the value, such as `neutral=dates?`. It counts only when it is the whole heading; the row's own words then decide (added 16 Dec 2026, local head `6b109479`) |
| `currency_rule_missing`, `currency_unproved`, `currency_conflict` | No rule; no match; more than one match |
| `not_a_calendar_date`, `date_not_resolved` | The printed date does not exist; a period with no calendar date |
| `calendar_month_mismatch` | The calendar date is not in the month the page states (Rule B) |
| `date_role_rule_missing`, `date_role_unproved`, `date_role_ambiguous`, `date_role_<name>` | No rule; no label; two roles on the deciding line; a role other than commencement |
| `campus_out_of_scope`, `campus_unproved` | The line names only a skipped location; the mapping has a keep list and the line names none of it |
| `rule_not_portable`, `record_malformed` | The rule cannot be translated exactly; this one record could not be read |

- **Date role, in order** (revised 16:47; the first version could pass a census date as a start):
  1. **Column:** in a plain HTML table, the header over the date's own column decides. A header no rule names gives `date_role_unproved`. A row label naming another role makes it ambiguous.
  2. **Line:** with no proved column, the date's own line decides. If it names several roles, only the words between the neighbouring dates count.
  3. **Line above:** with no role on the line, the nearest line above that names one decides, but only when the row prints that one date.
  - Merged or nested cells, markdown tables, and one row printed under two different headers prove no column. Several dates in such a row are held as ambiguous.
- **Several places:** the reader keeps a quote, not its position. If a date is printed in several places, every place must give the same role, or it is held as ambiguous.
- **Another year's fee:** the reader refuses it without returning the amount. The typed record is a hold with no amount.
- **Period names prove nothing about role.** "Trimester 1, 2028 | 30 August 2027" is an application date even though a 2027 trimester starts that day.
- **Campus** reuses the existing `intake_locations` keep and skip lists. With neither list the scope is reported as `printed` or `unstated` and is not held.

## Agreed with S1-Build (16:56 AEDT, 15 Dec 2026)

| Point | Outcome |
|---|---|
| Files and part F (stale year) | Released to S2-Build-Reader |
| SQL twin of the stale-year rule | S1-Build, slot 1. The reader change must not be live long without it, or the equivalence report will differ |
| Job settings | `public.svc_ondemand_submit_v1` adds `settings.typed.<provider_id> = {context, rules}` |
| `course_id` | Not known per item. It is optional; the database binds the evidence to its course |
| Gate | **Report-only in this package.** Nothing reads `typed_candidates` to stop a value. When a gate is approved, it sits before `pipeline.admit_ready_items` |
| Exposure | No date-role rule exists live. Enforcing now would hold all 4,520 ready or judged intake keys, across 40 providers |
| Older admit path | Reachable live. The reader no longer emits an impossible date, but readings already stored keep theirs, so the cast still needs its SQL guard |

**Open:**
- **Two valid dates for one period:** S1-Build recommends holding both. Product decision for the Platform Admin. The reader still keeps the first.
- **Gateway:** `cloudflare/reader-burst/src/index.ts` passes `typed` through in Pilot #2267, for `fields_v1` items whose own university has `settings.typed`. No job sends those settings today, so no record is returned until S1-Build adds them.

## Evidence

| Check, on `42681a4b0` | Result |
|---|---|
| Related specs with `reader-typed.patch` | 260 pass, 0 fail, no existing spec edited |
| Full local suite with `reader-typed.patch` (deployed and live-acting tests left out) | 6,150 pass. 723 fail, all because this workspace has no browser |
| `ondemand-dates.patch` and `gateway-pass-through.patch` | Both still apply; last run with them on `7b12f89f0` (259 and 260 pass) |
| Type check of the two modules | Clean |
| Container `/fields-v1` handler, mixed page | Reading identical with and without `typed`. One fee and one intake are candidates; one impossible date and one event are held |

**Limits:** every page is synthetic. No stored page was read. The handler ran in Node with the PDF library stubbed; the container image was not built.

**Migrations from this lane:** none. The `202612171705xx` range stays reserved and unused.

**Head for review (16 Dec 2026, 02:46 AEDT):** Pilot #2267 `b5c87040d0d69b7e1947a441a2f4644575f1d6e1` on main `8c01f29b6`. Its files are identical to local head `23dbedbb`; the local heads named above were never pushed.
