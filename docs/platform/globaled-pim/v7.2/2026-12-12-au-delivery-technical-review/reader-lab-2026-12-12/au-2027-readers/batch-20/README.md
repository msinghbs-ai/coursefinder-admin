# AU 2027 readers · Batch 20

**Role:** SS-Programme-Control  
**Prepared:** 14 December 2026 17:50 AEDT  
**Review baseline:** `bb7ccd4c9ee363b2adbe5fb93e5ecf84b4e3f6cb`  
**Pilot pin:** `1203a10122a67f40cda832e5b6664b8f317fe1b9`; Rule 0 blob `651165885680c13c0042b337d9e115d9319139df`; fields reader `8932310b5ecc`

## Material result

Adelaide University's latest active-mapping read exposes **30 additional, distinct 2027 IELTS replacements** through the real D74 proof function. None of these course IDs overlaps the 27-course Adelaide route in Batch 16.

Every target has one active IELTS row with the correct overall score and no component scores. The candidate preserves that course's overall score and adds the exact four course-printed component minima. The course-specific exception is preserved: CRICOS `115794E` remains overall 7.0 with four 6.0 components, and CRICOS `115927H` remains overall 7.0 with four 6.5 components. No provider default is proposed.

| Check | Result |
|---|---:|
| `ROW_SUPERSEDES` positive cases | 30 |
| `FIELD_ALREADY_FILLED` negative controls | 2 |
| Exact active CRICOS registrations | 30/30 |
| Current active IELTS rows | 30/30 |
| Current empty component objects | 30/30 |
| Candidate overall scores preserved | 30/30 |
| Candidate four-component blocks | 30/30 |
| Candidate evidence hash matches | 30/30 |
| Official `adelaide.edu.au` course URLs | 30/30 |
| International-view proof | 30/30 |
| Batch 16 course-ID overlap | 0 |
| Same-job English receipts | 0 |
| Manual locks / open locked updates / open Layer 4 | 0 / 0 / 0 |
| New admissions | 0 |

No provider rule or mapping change is required. The only proposed integration path is the existing governed `security.d74_english_batch_v1` service with this exact job and a limit of 30. This review did not invoke it.

## Other fresh reads screened

- Newcastle fee candidates remain held because the current qualified mapping still does not prove the target fee year or basis.
- UTS English produced one `IELTS_BANDS_DIFFER` and other audience/binding failures; no row is safe for an automatic route.
- Sydney, UNSW, Western Sydney, Griffith, Alphacrucis, Canberra and Bond fresh active-mapping outputs were filled or refused by existing proof gates. No new delta was admitted.
- ECU's fresh English results used a draft mapping; no route is proposed.

## Files

- [config-deltas.json](config-deltas.json) — service-compatible existing-reader route and exact pins.
- [tested-output.md](tested-output.md) — positive/negative proof and before/after counts.
- [cases.csv](cases.csv) — 30 bounded replacements with evidence IDs, hashes and URLs.
- [checks.sql](checks.sql) — read-only reproducibility queries.
- [COORD-S1.md](COORD-S1.md) — concise Claude handover.
- [CHECKPOINT.csv](CHECKPOINT.csv) — tried, held and next cursors.
- [ENGAGEMENT.md](ENGAGEMENT.md) — scope and no-write record.

All live activation and canonical writes remain with the authorised integration lane.
