# typed-candidate-v1: interface proposal (S2-Build-Reader, 15 Dec 2026)

**Status:** proposal for S1-Build. Built and tested in a local copy of Pilot `9d7b9903d`. No Pilot branch, PR, deployment or live change. Package: Engine-V74-ReaderNormalisation. The code is [`reader-normalisation.patch`](reader-normalisation.patch) in this folder; it applies cleanly to that commit.

## What changes

| Part | File | Effect without any new setting |
|---|---|---|
| Stale year (S2-Reader's correction) | `ondemand.ts`, `d74-proof.ts` | A value read by a 2026 pattern is never labelled 2027. The 2026 fee is reported in `fee_other_year` with its own year |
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

## What S1-Build needs to decide or supply

1. **Files.** The faults are in `supabase/functions/coverage-sweep/ondemand.ts`, `ondemand-calendar.ts` and `d74-proof.ts`. Slot 3 reserves only `cloudflare/reader-burst/**` and `ondemand-reader-callback/**`. Please release these three, plus the new `typed-candidates.ts`, and transfer part F (stale year) with part B.
2. **SQL twin.** `d74-proof.ts` mirrors `security.d74_fee_proofs_v2` and the intake date-in-quote check. Both need the same stale-year rule in the same release, or the equivalence report will show differences. S1-Build keeps the SQL.
3. **Job settings.** Which function adds `typed.context` and `typed.rules` to the manifest, and is `course_id` known per item at dispatch? The gateway passes settings by provider and evidence; I have not changed it.
4. **Gate.** Where do holds stop a candidate: before `pipeline.admit_ready_items`, or in the D74 candidate functions?
5. **Exposure before the gate is enforced.** Every `dated` row without a `date_role_patterns` rule is held. How many current `dated` candidates have no rule or label? I cannot count them without SQL.
6. **Two valid dates for one period.** Today the first wins silently. I left that unchanged. Should both be held?
7. **Older admit path.** In checked-in source, `security.reader_job_admit_intakes_v1` casts `date` directly, so one impossible date would fail that job's whole loop. The D74 functions guard the cast. Is that path still called live?

## Evidence

| Check | Unchanged `9d7b9903d` | With the patch |
|---|---|---|
| New regression spec (16 cases) | First version (14 cases): 0 pass. Cases 1 to 5 are faults in existing code; the rest need the new module | 16 pass |
| S2-Reader's stale-year regression (13 cases) | 6 | 13 |
| Existing specs that read these files | 179 pass | 179 pass, none edited |
| Strict type check of the four modules | not run | clean |
| Container `/fields-v1` handler, mixed page | not run | Reading identical with and without `typed`; 1 fee and 1 intake are candidates, 1 impossible date and 1 event are held |

**Limits:** every page is synthetic. No stored page was read. The handler ran in Node with the PDF library stubbed; the container image was not built. The full test suite has not run.

**Migrations from this lane:** none. The `202612171705xx` range stays reserved and unused.
