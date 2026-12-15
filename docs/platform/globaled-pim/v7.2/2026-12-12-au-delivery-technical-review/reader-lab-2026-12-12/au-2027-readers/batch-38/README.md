# Batch 38 — bounded AU 2027 reader close-out

**Role:** SS-Programme-Control  
**Date:** 16 December 2026 (AEDT)  
**Review branch baseline:** `f120ba1c96a8e63e897b16bdde3405693dd06bcb`  
**Pilot baseline:** `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts and read-only stored-evidence checks only

## Outcome

No new service-compatible provider configuration delta remains in the current non-overlapping D74 candidate feeds. This is a close-out, not an empty repeat. SS-Programme-Control screened every distinct current fee, English, intake and explicit-deadline provider/job pair and stopped because the only link work is already claimed by S2-Link.

- Field feed: 20 pairs — 10 English pairs have no active qualified module mapping; 10 fee pairs include nine aligned jobs and one unaligned job. The aligned fee proofs contain 131 already-filled rows and 17 held rows; no writer-positive row.
- Intake feed: 10 pairs — 118 already-filled rows, 153 `RULE_B_APPROVED_CALENDAR_REQUIRED`, one `OFFICIAL_COURSE_BINDING_MISSING`, and one UQ College job returning zero proof rows; no writer-positive row.
- Explicit deadlines: 20 pairs — all fail the active qualified deadline-mapping gate.
- Course links: excluded because COORD-S1 records S2-Link as `STARTED` on 155 binding-missing keys. This batch does not overlap that claim.

There is therefore no `config-deltas.json` payload to integrate. The empty delta is explicit and machine-readable. The task should remain paused until a material dependency changes; do not run another unchanged scan.

## Precise held cohorts

| Provider | Field | Rows | Exact reason | Cohort SHA-256 | Revisit condition |
|---|---|---:|---|---|---|
| Griffith University | fees | 1 | `OFFICIAL_COURSE_BINDING_MISSING` | `490b532582bd0b9857b49e5f70c3afb0453169bb3ee3385b933501ad48add387` | S2-Link resolves the exact official-course binding and the active mapping remains qualified |
| University of Divinity | fees | 11 | `FEE_BASIS_UNPROVED` | `63a4138656a495cac218e00c07fc6ff1f3508f88f8cca294675a7bde497f991d` | Exact international annual fee-basis policy is registered; do not infer it |
| University of Wollongong | fees | 1 | `FEE_BASIS_CONFLICT` | `023ea2bcd005e862dc2b6613cb5e5efc90ccd96906c196e678e9f0dfadf28128` | The session basis is reconciled without annualising or overwriting the current value |
| UQ College Limited | fees | 4 | `FEE_BASIS_UNPROVED` | `7fe69c7981fa15d68fc0c7013dacc82682259360af54b5a7866387a3a84112a5` | Exact total-fee applicability and course basis are registered |
| SAE University College | intakes | 153 | `RULE_B_APPROVED_CALENDAR_REQUIRED` | `e542014a018abca48e50d79209b331e55185ab040fa53c0fb8bea7aa6afb9d29` | An approved provider calendar is registered; protected Rule B is not broadened |
| The University of Melbourne | intakes | 1 | `OFFICIAL_COURSE_BINDING_MISSING` | `5a7cfe654b28bf6985a324724709c51da3329ac1a452bfbcba5947a3d51af6e8` | S2-Link resolves exact course identity |
| UQ College Limited | intakes | 0 | no proof row offered | n/a | A current qualified reader produces a course-bound 2027 proof row |

Evidence IDs and hashes are in `tested-output.json`; no raw page text is included.

## Positive and negative tests

| Test | Result |
|---|---|
| Fee writer-positive proof | 0 rows |
| Intake writer-positive proof | 0 rows |
| English active-and-qualified candidate | 0 of 10 pairs |
| Deadline active-and-qualified candidate | 0 of 20 pairs |
| Already-filled controls | 131 fee rows and 118 intake rows preserved |
| Held controls | 17 fee rows and 154 intake rows preserved |
| Concurrent link claim | Detected; no link proof or writer work performed |
| Live mutation by SS-Programme-Control | 0 |

## Before and after

| Measure | Before | After this review |
|---|---:|---:|
| Ready non-link provider/job pairs | 0 | 0 |
| Current field candidate pairs | 20 | 20 |
| Current intake candidate pairs | 10 | 10 |
| Current explicit-deadline pairs | 20 | 20 |
| Live admissions by SS-Programme-Control | 0 | 0 |

## Pause boundary

Resume only when at least one material dependency changes: a new candidate key or evidence hash; an active qualified English/deadline mapping; a registered fee-basis policy; an approved provider calendar; a resolved exact course binding; a changed reader/proof contract; or a new official 2027 stored-evidence row. Preserve earlier and later editions and every filled or protected value.

The dormant, report-only ReaderNormalisation release ordered by COORD-S1 does not itself satisfy any of those conditions. Typed admission remains held and this batch proposes no activation.

## Admissions observed separately

One external authorised-lane intake receipt was observed after Batch 37: receipt `285216`, University of Newcastle course `032796E`, batch created 16 December 2026 at 04:47 AEDT. SS-Programme-Control made zero admissions.

## Claude handover

No integration action is requested from this batch. Keep the current holds fail closed, let S2-Link complete its separately claimed work, and resume only on one of the material changes above. Do not infer annual fees, approved calendars, course identity, English scope, deadlines, scholarship eligibility, domestic applicability or 2027 applicability from another field or capture date.
