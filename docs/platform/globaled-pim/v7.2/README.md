# globalED v7.2 — implementation record

**Current design · [v7.4.3 AU53 reader and gate maintenance](../v7.4/README.md)** · PC-V743-AU53-01 · 17 Dec 2026. Engine-ReaderGateMaintenance and UI-ReaderGateMaintenance are approved by name for S1-Build through gated deployment. Production acceptance is pending. No new cron, spend or activation authority.

**Status:** Historical implementation record. Kept up to date by COORD at each checkpoint (start of day, 12:00, 15:00, 18:00 AEDT) and whenever a control, rule or test-case result changes.
**Last updated:** 9 Dec 2026 17:55 AEDT
**Live system:** Supabase project `fxcwkweaxjtknorudmwp`. Every figure here was read from the live database at the time shown; the database is the source, these files are the record.

**Universities on automated admission: 46 of 53.**

## What v7.2 is

The engine is built once (D61). Everything about a country, a university, a course or a field is configuration in the database: adapters (university settings), reader rules, calendars, policies, fee schedules and schedules-as-rows. The engine holds only how to read (readers, adapters and plugins as general routes) and how it works with the other layers. Every value comes from the university's own stored document (GOLD2), and every case, exception or not, goes through one admittance flow with one recorded outcome.

## Files in this folder

| File | What it holds |
|---|---|
| [ADMITTANCE-FLOW.md](ADMITTANCE-FLOW.md) | The one admittance flow, its five outcomes, the rules that govern it (Rule 0, GOLD1, GOLD2) and the known missing flow steps |
| [ALIGNMENT-MATRIX.md](ALIGNMENT-MATRIX.md) | Every planned v7.2 mechanism and control: live, partial or missing, with live evidence and the next step |
| [FIELD-MECHANISM-REGISTER.md](FIELD-MECHANISM-REGISTER.md) | For each data field: what must be captured and which mechanism (adapter, reader, plugin or AI) reads it |
| [TEST-CASES.md](TEST-CASES.md) | The acceptance test set (nursing and diploma courses at CQU, CSU, Federation, VU and VU Sydney/Brisbane), results per check, and what closes each gap |
| [PR-PLAN.md](PR-PLAN.md) | The four pull requests that finish v7.2, one per wave (PR-A to PR-D, approved by name 9 Dec 17:45), and PR-E after Website v3 go-live |
| [IMPACT-LEDGER.md](IMPACT-LEDGER.md) | Every change tonight with the records it has admitted since (live counts) and what still blocks it |
| [DECISIONS.md](DECISIONS.md) | Every v7.2 decision and standing rule (D0 to D82, GOLD1, GOLD2, Rule 0 and its items 7 and 8, 9 Dec decisions), rulings C1 to C91, and what is open today |
| [GOLD1-FIX-ENGINE.md](GOLD1-FIX-ENGINE.md) | The one approved gold1-fix engine pull request (Pilot #2167): D74 pick speed and judge-once, own-site pages, stuck brain items surfaced, page re-find, stale refusals, calendar recorder, held stage class, entry minimum patterns as reader rules; and the alert-delivery finding |
| [PLATFORM-WIDE-ITEMS.md](PLATFORM-WIDE-ITEMS.md) | Findings that affect every university, with their decision status (engine work needs the Platform Admin's approval by name) |
| [READER-FIX-SPACE-AMOUNTS-DATA-PATH.md](READER-FIX-SPACE-AMOUNTS-DATA-PATH.md) | Reader fix approved by name 10 Dec 06:00: space-separated fee amounts (and `amount_unparsed`), and a university's own course data address (`page_view` `data_path`) |
| [V72-CLOSE-READER-GAPS.md](V72-CLOSE-READER-GAPS.md) | v7.2 close (approved by name 10 Dec 07:52): eight generic reader and self-recovery items (calendar date forms, declared-view re-capture, bare fee amounts, JSON direct reads, country reader rules, fee basis from the period quote, the right stored copy, declared clicks) and the configuration each needs |
| [V72-UNIFINDER-WRITERS-AMENDMENT.md](V72-UNIFINDER-WRITERS-AMENDMENT.md) | v7.2 UniFinder writers (approved by name 11 Dec 07:15): review of links, entry, descriptions and the rest (exists or missing, flow stage); part 1, the D74 official link writer |
- [UNIFINDER-RUN-ENGINE.md](UNIFINDER-RUN-ENGINE.md): the university run engine (declared-view capture, pacing, refusal reasons, run captures in qualification).
| [CHANGE-LOG.md](CHANGE-LOG.md) | Dated record of changes to controls, rules and test-case results |
| [sql/test-set-measure.sql](sql/test-set-measure.sql) | The read-only query that measures the test set (run it to re-check any figure in TEST-CASES.md) |

## Related records

- Design: [2026-12-06-globaled-engine-d61-d62.md](../../2026-12-06-globaled-engine-d61-d62.md), [2026-12-07-studysearch-simple-flow.md](../../2026-12-07-studysearch-simple-flow.md), [2026-12-07-ondemand-flow.md](../../2026-12-07-ondemand-flow.md)
- Rules: `CLAUDE.md` Rule 0 items 1 to 8 (in this repository and in Pilot)
- Flow page: [STUDYSEARCH-V7.2-FLOW.html](STUDYSEARCH-V7.2-FLOW.html), the GitHub copy of artifact "StudySearch v7.2 flow" (artifact version `1797159124-edea`, content as at 13 Dec 2026 22:00 AEDT; sha256 `c0670495…`). First committed 13 Dec 21:55 at the Platform Admin's request; updated 22:00 with the 13 Dec band. **Every later revision of the artifact is committed here in the same turn**, so GitHub always holds the current page. Download and open it in a browser to view (GitHub shows the source).
- Drive mirrors (read-only copies): v7.2 folder — flow v4.2 and "StudySearch v7.2 alignment matrix and implementation plan (9 Dec 2026)"; Entry Exceptions Register; Fix & Acceptance Register (feedback register)
