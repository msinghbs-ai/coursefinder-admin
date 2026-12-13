# AU admission and reader handover · 13 December 2026

**PC-OD3-20261213-06 · SS-Programme-Control → COORD-S1 · P0 open**

This record supersedes the working assumptions in [the earlier delivery note](UNIFINDER-DELIVERY.md). Integrate the tested inputs with one confirmed UniFinder owner. No production changes or new authority. Preserve the maintenance hold, manual locks, caps, human approvals and consumer safeguards. Keep feedback cases open until independently accepted.

- [Integration JSON](AU-READER-INTEGRATION.json) has two isolated entry fixtures and one guarded calendar patch. Its trial lists must never replace the provider rules.
- [53-provider priorities](AU-READER-PRIORITIES.csv) ranks by courses missing just one field. Blank fee or intake module pointers mean no matching pointer in the queried state. Always resolve the effective configuration again before changing it.
- [708 registration codes to check](AU-ADMISSION-EXCEPTIONS.csv) covers overlapping sets of verified links, missing decisions, fee candidates and consumer gaps. Import CRICOS as text. Rows are investigative leads. The provider CSV covers the full cohort.
- [Recheck SQL](AU-READER-RECHECK.sql) contains SELECT statements and validation calls only. Run separately in fxcwkweaxjtknorudmwp. [Stored evidence checks](UNIFINDER-STORED-EVIDENCE.sql) include the original source tests.

## Fix order

1. **Stop counting an untouched course as judged.** [Pilot #2242](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2242) corrected position settlement and selects all three fields. The remaining fast-path fallback sets judged / NO_ROW_OFFERED even if the exact prior decision does not exist. S1-Build to reproduce this shared behaviour before proposing any further global change. No new Pilot work is authorised here.
2. **Correct course association before reusing proofs.** UniFinder to compare the active link, registered course, campus, printed code and bound evidence. Start with the 105 courses whose queued identity conflicts with the reader. Check the 66 verified searches with a bound/read page separately. Use existing authorised routes for confirmed links. Reconcile the official link history before reactivation. Never promote a search status automatically.
3. **Restore publication separately.** Review source gates under the existing owner, then refresh only affected approved rows. Do not readmit an existing fee, intake or link. Check the 2 approved UNSW links for scope and currency before a scoped refresh. Prove exact values in the Website and Zoho functions and test HTTP separately.
4. **Use the three reader fixtures below.** Confirm the UniFinder claim in the lane mailbox before integration. If no owner is active, post unclaimed and name the missing capacity. Use the current assignment list. No university logic in Pilot.

## Measurement and timeline

Sydney times, 13 Dec. Cohort of 12,065 active international courses at 45 Australian universities and 8 university colleges. Counts reflect current official course links, active evidence-backed international provider tuition for 2027 in AUD with a basis, and an evidence-backed dated 2027 intake. The source checks were rolling reads. Provider digests matched at 20:13:47, 20:29:07 and 20:32:24.

| AEDT | Observed result |
|---|---|
| 19:33–19:57 | #2241 fast path recorded 3,413 attempts for 586 items. No fee or English items tried. No item receipts. |
| 20:13:47 | 9,094 links, 6,224 fees, 6,412 dated intakes, 4,867 complete and 2,767 one short. |
| 20:18:48 | #2242 merged. Migration verified in production subsequently. Merge time is a reference boundary. |
| 20:20:28–52 | Both consumer DB functions checked for 143 courses, including all 134 with missing projected fields. No HTTP claim. |
| 20:28 | Entry section sweep enabled but maintenance_hold_v1() true. No recorded sweep send or entry section reads on the two bound copies. Neither has an entry lock or pending first read. |
| 20:31:35–37 | 434 NO_ROW_OFFERED items, 409 assigned to 147 cohort courses and 25 without a joined course. See below. |
| 20:32:24–31 | 4,867 complete. Fast path since launch 58 runs, 7,069 attempts, 1,276 distinct items, 5,793 repeat attempts and 0 receipts. The difference in samples since 20:28:20 was 81 attempts, 73 more distinct items and 8 more repeat attempts. The cumulative repeat figure is dominated by the earlier behaviour. No inference of lost writes from a zero receipt count. |

### First failed stage

The page check uses the latest retained, unexpired copy on the coverage or course cycle route. Separate schedules and other pages may exist. Field reads and D74 decisions require the selected evidence and content hash. A dated page candidate can belong to another course or period. D74 groups below use the latest decision for that course, page, year and field, without inferring receipt ownership for individual positions.

- Of 2,971 without an active official link, 1,418 are queued, 1,021 returned none, 352 found, 160 verified, 4 sent and 16 have no search state. The 160 break down into 92 unverified official records, 67 inactive and 1 with no official history (UNSW 084279G). Of the same 160, 94 have mismatch status (93 with read, 1 refused), 66 bound/read.
- 10,210 have a retained copy on those routes, 1,236 of those lack an eligible link. Of 9,094 with a link, 8,771 are bound/read in coverage, 8,974 have a retained copy on either route and 8,570 have a successful fields_v1 result on that copy. These tests overlap.

| First observed obstacle on a missing field | Fee | Intake |
|---|---:|---:|
| No eligible link | 2,842 | 2,960 |
| Linked, no current copy in the two routes | 79 | 90 |
| Current copy without successful matching field read | 72 | 107 |
| No 2027 fee amount or no dated 2027 intake in latest read | 2,678 | 2,171 |
| Amount/year or dated candidate still missing from catalogue | 170 | 325 |
| **All missing** | **5,841** | **5,653** |

Of 170 fee candidates, 108 portable results do not identify the course in the chosen proof, 20 lack a portable proof and 42 have matching identity. Of those 42, 23 failed year proof, 9 conflict or lack a native key, 5 lie outside the band, 2 lack a band, and one each failed binding, domestic view or already-filled reconciliation. Check the last one against the cohort definition. Keep every guard.

Of 325 intake candidates, 41 require an approved calendar, 4 lack international evidence, 2 lack binding and 278 lack a same-copy course decision. Of the latter, 273 have a portable dated row somewhere on the page and 5 do not. The queue below covers other evidence too. Do not add the counts.

### Exact identity failure

At 20:31:35 the 409 resolved queue items all pointed to bound coverage evidence for courses without dated starts. Only 347 carried a date. The other 62 still need date proof. The query matches job, provider, evidence, hash, field, year and ordinal.

| Earlier decision at that position | Items | Required action |
|---|---:|---|
| Reader CRICOS and earlier decision agree with each other but disagree with the queue | 293 on 105 courses | Separate the two identities. Check the correct retained page or source. 195 earlier results were FIELD_ALREADY_FILLED for the other course. |
| Earlier course was null | 95 | Recover exact binding evidence first. |
| No earlier position in that job | 21 | Trace proof selection, qualification, cutoff, retry and unchanged-key tests. |
| Same queued course | 0 | Give no admission credit to the target. |

For example Bond 085653D is the combined Finance/MBA. Its coverage evidence points to the standalone MBA 108627A. The writer recorded 18 Jan and 13 Sep 2027 for 108627A. The combined course has a separate official URL. Curtin 003875B likewise points at 110731E evidence. Do not transfer a fee, date or receipt.

The queue infers the course from coverage in admit_ready_backfill_v1 / admit_ready_tick_v1. The writer first considers the printed CRICOS in d74_candidate_rows_pages_v1. A bound row alone can conflict with that code. Also inspect the prior-position check in d74_intake_batch_v1 and the page/position key in admit_row_take_v1. A past decision for the wrong course must never suppress an eligible different one. This suppression needs a controlled replay before attribution.

**Smallest shared correction to evaluate.** Reuse the existing writer identity resolution once per proof. Match provider, course, field, year, evidence hash, position and effective proof dependencies. Keep distinct outcomes for identity conflict, no binding, deferred work and a genuinely judged row. Reconsider a conflict only on changed identity or evidence. Resume a cutoff on a bounded cursor. Never repeat unchanged terminal work to fill idle slots. Test shared pages, changed bindings, reversed positions, missing decisions, retries, valid holds, duplicate input and exact receipt readback. No new queue, cron or parallel writer. S1-Build owns any approved global correction. Keep it separate from UI work.

## Reader integration

The [replayed reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9060c137e501181e0e453be52c3e4a86b4102fbf/supabase/functions/coverage-sweep/aer-table-map.ts) consumes aer.heading_sections via aer_section_sweep_v1. Editing the adapter entry regex alone would not fix this route. Local replays used retained page_text_v1 and the native heading function with its mapping validator. The production sweep may prepare text differently. Confirm the same text in the authorised container run. All four lists passed both configuration checks.

- **Federation 085622M, FB-12A.C22-01.** The active list returned three general alternatives. The isolated EQ4 fixture produced exactly one international passage in 128 page snapshots. All three negative mutations returned zero. It sits under Alternative pathways. Verify EQ4 / DEQ4 and applicability to the registration before a Layer 4 proposal. The active list served 35 pages. Never replace it with the isolated list.
- **Victoria University 0101340, FB-12A.C38-01.** Sydney evidence names 113431D only. The international EGEC page lists both. Active rules yielded five proposals on the latter, including marketing or credit wording and a block cutoff. The isolated fixture returned one academic qualification on the international copy and zero on Sydney. Prove campus and identity before any change. Audit the three existing English rows separately. If there is no supported course-scoped rule use the governed review route.
- **James Cook.** 128 missing starts, 69 missing only that field. The simulated change to v19 alters just calendar sources and a stale note. The validator passed. All five event lines still fail full date proof. The month/year is on a separate line. Look for an already supported complete printed date or an approved source with the same scope. Keep dates held otherwise. Record any shared layout limitation once. No recapture of identical calendars, made-up quotes or lowering proof standards.

No new version for a trial, unchanged effective configuration or a binding-only fix. Test old and proposed outcomes against retained evidence. If a valid change is supported, make one scoped configuration update through the existing service, allow the automatic rebuild when applicable and check the running digest. A configuration digest alone does not prove a successful read.

### Publication and acceptance

The 144 missing projected fields affect 134 courses, including 128 complete in the catalogue. Both DB functions lack all 126 dates (95 Western Sydney, 21 Victoria, 10 Federation), all 6 provider fees (3 Charles Sturt, 2 UQ College, 1 Sunshine Coast) and 12 links. A regulatory fee is visible for each missing provider fee. 142 have no matching source gate and 2 approved UNSW links remain absent. One additional projected fee lacks a qualifying canonical counterpart. Investigate that separately. Retain the three Charles Sturt human reviews.

Return the named owner, input and version decisions, per-case proof, precise hold reason, exact writer receipt, net fields and courses gained, any lost values, and both consumer checks. Measure proof-to-receipt and receipt-to-visible only on matched events. The queue, catalogue and display are different measurements. Escalate an unresolved global defect once through the engineering owner. Do not count a message, a run, a version or a projection refresh as an admission.
