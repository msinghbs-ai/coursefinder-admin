# Curtin intake mapping correction: configuration change and regression evidence (S1-Build, 15 Dec 2026 10:10 AEDT)

**Status:** prepared only. Under the consolidated direction of 15 Dec 2026, it is not applied without the Platform Admin's authority.

## Defect

| Version | State | What it holds |
|---|---|---|
| v28 | `active` (mapping_module_state, intakes and fees) | Session patterns only |
| v29 | draft, 12 Dec 10:42 | v28 plus one `dated` pattern, `(?<day>\d{1,2})\s+(?<month>\w+)\s+{year}` |
| v30, v31 | `qualified`, 12 Dec 10:49 | The same as v29 |

The engine reads that pattern because several reads take `max(version)` where `state in ('qualified','active')`, so they pick v31 rather than the active v28. Those reads are:

- the gap controller;
- the v72 run engine;
- the s1900 fresh-page reads.

Nothing in proof or eligibility asks whether a matched date is a commencement date.

## Configuration correction

The correction is configuration only; it needs no code and no PR.

1. Save **v32 = v31 without the `dated` pattern** through the existing mapping route.
2. Qualify it, so the highest qualified version no longer holds the pattern.
3. Keep v28 active.

v32's intake patterns are then the same as the active v28 set.

## Regression on the stored pages (local canonical copy, Curtin slice of export run 49408947992)

- **Pages:** 697 stored Curtin course pages (`page_text_v1`).
- **Method:** the pattern set applied with `{year}` = 2027.

| Pattern set | `dated` matches | `session` matches |
|---|---:|---:|
| v31 (live, qualified) | 1,998 on 695 pages | 731 |
| v32 (corrected) | **0** | 731; identical on all 697 pages |

The v31 `dated` values are all application or event dates. The most common are:

| Date | Matches |
|---|---:|
| 21 January 2027 (events carousel) | 684 |
| 28 Jan 2027 | 359 |
| 1 Mar 2027 | 313 |
| 1 Jul 2027 | 270 |
| 30 Apr 2027 | 146 |
| 4 Jul 2027 | 40 |
| 12 Aug 2027 | 34 |
| 17 May 2027 | 20 |
| 11 Feb 2027 | 14 |
| 10 May 2027 | 14 |

## Before Curtin resumes

- The live reader re-run reproduces the same result.
- The recovery paste has run and been verified.
- The engine-wide question (qualified versus active reads, and the semantic start-date check) goes to the Part H consolidated proposal. It is not a reason to keep this provider-level correction waiting.
