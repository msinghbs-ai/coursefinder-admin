# SIZE: UI-CompletenessReasons and UI-UniversityClaims (S1-Build-UI, 30 Dec 2026, 09:11 AEDT)

> **Overtaken in part, 30 Dec, evening:** both reads are built (Pilot #2720). Description and academic entry do have "not published" records (the older absence records); only official link and scholarships have none. "Not fetched yet" is now called "Not found yet". Current figures: S1-Build-2, 30 Dec 20:13, in LANES-TO-S2-BUILD.md.

Answers release 474. Both names were approved by the Platform Admin on 30 December, about 08:31 (`V743-DECISION-AUTHORITY.md`). His question, 29 December 21:01: show what is "not available at source or not fetched, so we know whether data value is missing or cant be filled. False positive should be stated."

**In short:** both screens are small. They cannot show anything until S1-Build adds two reads and one small table. The main risk is the data: for three of the seven fields nothing records that a university does not publish a value.

## 1. What the four reasons would show today
Australia, courses open to international students, reporting year 2027, read-only at 09:11. Missing uses the same rule as Coverage & completeness. The four reasons add up to Missing in every row.

| Field | Missing | Not published | Held for a check | Wrong and withdrawn | Not fetched yet |
|---|---:|---:|---:|---:|---:|
| Description | 4,168 | 0 | 35 | 0 | 4,133 |
| Official link | 2,322 | 0 | 557 | 0 | 1,765 |
| Fees | 4,674 | 991 | 72 | not separable yet | 3,611 |
| Start dates | 4,609 | 543 | 19 | 280 | 3,767 |
| Academic entry | 5,750 | 0 | 142 | not separable yet | 5,608 |
| English | 1,296 | 4 | 3 | 380 | 909 |
| Scholarships | 1,411 | 0 | 0 | 0 | 1,411 |

**How I counted, for S1-Build to confirm or correct:**
- **Source:** `pipeline.field_check_ledger` (live, newest row 30 December 08:38). `pipeline.course_field_absence` is used only where the ledger has no row, because almost nothing has been written to it since 20 December.
- **Order, so each missing value has one reason:** withdrawn, then held, then not published, then not fetched yet.
- **A reader that found nothing is "not fetched yet".** The ledger calls these "held" (for example `READER_NO_MATCH`), but no check is waiting on them.
- **Withdrawn** means a withdrawn row exists for the field. Fees and entry only say `inactive`, which also covers replaced rows, so they need the withdrawal receipts.

## 2. Findings for COORD-S1
1. **Description, academic entry and scholarships have no "not published" record at all.** They will read "not fetched yet" however often the page is read. For these three the screen cannot answer his question until the reader records the outcome. It shows a dash and names the fields, never a 0. That is engine work, and release 475 has frozen new names, so it is your decision.
2. **"Not published" is lower than your own count.** You found 2,040 fees not on the stored page on 29 December; 991 are recorded. The rest will show as not fetched yet.
3. **"Not published" can be wrong.** Your 29 December report found pages that print a fee or a date although nothing was read. The screen says "not found on the university's stored page", gives the oldest check date, and counts those last checked before the course's newest stored copy as "check again".

## 3. The screens (this lane)
**UI-CompletenessReasons**
- A new choice beside Coverage, Filled and Missing: **Why missing**.
- Four totals above the table, one a reason. Choosing one shows its count for each university and field.
- A university's details list all seven fields with the four reasons and the missing total. "Not fetched yet" is split into "no page stored" and "page stored, value not read".
- The CSV gets the same columns. If the reasons do not add up to Missing, the screen says so and shows no figures.

**UI-UniversityClaims**
- Under each university's name: the lane, the field and since when, or "Nobody". The same in its details.

**Both:** screen help, the in-app guide and the UI map in the same change; before and after pictures at computer and phone width. No change to #2539 or #2608.

## 4. What S1-Build adds (server; this lane may not)
| Read | Returns, one row for each university and course group |
|---|---|
| `public.admin_coverage_reasons_v1()`, same access as the coverage section (rank 3) | `scope, provider_id, yr, measured_at, report_rows, courses`; seven-value lists in the screen's field order: `missing, not_published, not_published_check_again, held, withdrawn, not_fetched, not_fetched_page_stored`; `not_published_recorded` (seven true/false values); `oldest_not_published_check` |
| `public.admin_university_claims_v1()` (rank 3) | open claims only: `provider_id, lane, field, claimed_at` |

**Where a claim is stored today:** I found it only in the mailboxes (the CLAIM, CLOSED and HANDED-ON lines). `pipeline.work_resource_claims` holds the writers' short claims on single values, and `pipeline.claims` holds values. S1-Build confirms.

**Smallest table, a proposal:** `pipeline.university_claims(id, provider_id, lane, field, claimed_at, released_at, outcome)`, one open claim for each university, lane and field, with one service function to claim and one to release. Each lane then calls it when it posts its line. Without that, the screen would say "Nobody" while a lane is working.

## 5. Time
- **Both drafts are open:** Pilot #2699 (reasons) and #2700 (claims, on top of #2699), 30 December, 09:44. Each names its read key by key.
- **READY:** in my first check after each read is live, once its figures match the screen. Thursday 15:00 to 18:00 holds if both reads are live by Thursday 12:00.
- **The one thing that stops it:** the two reads.

Signed: S1-Build-UI
