# typed-candidate-v1: interface proposal (S2-Build-Reader, 15 Dec 2026)

**Status:** proposal, tested in local copies only. No Pilot branch, PR, deployment or live change. Package: Engine-V74-ReaderNormalisation.

**Order of patches (from 19:27, 15 Dec 2026):**
1. `stale-year-correction.patch` (S2-Reader, md5 `b9917527…`): S1-Build, in Pilot #2266, by Programme Control's decision of 19:20.
2. [`reader-remainder.patch`](reader-remainder.patch): this lane, after #2266 merges. It does not change any line of patch 1.
3. [`gateway-pass-through.patch`](gateway-pass-through.patch): this lane, if the gateway file is added to slot 3.

Results in the Evidence table were measured with the earlier single patch, which held 1 and 2 together.

## What changes

| Part | File | Effect without any new setting |
|---|---|---|
| Stale year (patch 1, S1-Build) | `ondemand.ts`, `d74-proof.ts` | A value read by a 2026 pattern is never labelled 2027 |
| Other-year fee kept (patch 2) | `ondemand.ts` | The 2026 fee is reported in `fee_other_year` with its own year |
| Impossible dates | `ondemand.ts`, `ondemand-calendar.ts` | 31 February is never built. The row keeps `date: null`, and `intake_refusals` gives `not_a_calendar_date` |
| Valid sibling | `ondemand.ts` | An impossible date no longer takes the place of a valid date of the same period |
| Typed records | `typed-candidates.ts` (new), `server.ts`, `Dockerfile` | None. `/fields-v1` adds `typed_candidates` only when the job sends `typed`. Everything else in the answer is identical |

There is one implementation: the container image copies the same files the edge function uses.

## Request (added to the existing `/fields-v1` body)

```json
{"typed": {
  "context": {"provider_id": "", "course_id": "", "evidence_id": "", "evidence_role": "", "mapping_id": "", "mapping_version": 0, "mapping_digest": "", "reader_build": ""},
  "rules": {"date_role_patterns": ["commencement=<pattern>", "application=<pattern>", "event=<pattern>"], "currency_patterns": ["<ISO code>=<pattern>"]}}}
```

- Patterns are PostgreSQL regular expressions in the existing `name=pattern` form (as `fees.period_patterns`). They are configuration. The engine holds none.
- The source hash, target year and page address come from the verified request, never from `context`.
- A context value that is not sent is listed in the record's `missing`. It is not a hold, because the database can join it from the job.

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
| `audience_unproved` | The page was not read as the international view |
| `year_unproved`, `year_conflict`, `observed_year_not_target` | No year proof; the quote prints only another year; the value belongs to another year |
| `amount_malformed`, `basis_unproved` | Not an amount; no stated basis |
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
- **Gateway:** `cloudflare/reader-burst/src/index.ts` must pass `typed` through. It is outside the recorded claim, so the change is in its own file, [`gateway-pass-through.patch`](gateway-pass-through.patch), applied after the reader patch. Without it, typed records cannot be requested by a job.

## Evidence

| Check | Unchanged `9d7b9903d` | With the patch |
|---|---|---|
| New regression spec (17 cases; 18 with the gateway patch) | First version (14 cases): 0 pass. Cases 1 to 5 are faults in existing code; the rest need the new module | 17 and 18 pass |
| S2-Reader's stale-year regression (13 cases) | 6 | 13 |
| Existing specs that read these files or the gateway | 231 pass | 231 pass, none edited |
| Strict type check of the four modules | not run | clean |
| Container `/fields-v1` handler, mixed page | not run | Reading identical with and without `typed`; 1 fee and 1 intake are candidates, 1 impossible date and 1 event are held |

**Limits:** every page is synthetic. No stored page was read. The handler ran in Node with the PDF library stubbed; the container image was not built. The full local suite ran on both copies (deployed and live-acting tests left out): 6,119 pass on base, 6,137 with both patches, nothing newly failing. The same 723 tests fail on both because this workspace has no browser, so CI must run them.

**Migrations from this lane:** none. The `202612171705xx` range stays reserved and unused.
