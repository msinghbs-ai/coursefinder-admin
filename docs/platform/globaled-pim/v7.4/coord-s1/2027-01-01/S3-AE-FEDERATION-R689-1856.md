# Federation academic entry · R689 rehearsal 2 · 01 Jan 2027, 18:57:46 AEDT

Claim 16, academic_entry only. Started 18:51:45 AEDT, commit c0a9ded8. Mandates, lanes, latest shared mail, prior register, 1137 entry-tab rows, 423 course-tab rows and configuration row 19 reread. R689 §1 no switch before rehearsal ends, §2 19:30 freeze/19:45 preview/20:00 start belongs to S2-UniAdmit; no duplicate reader or owner task.

## Actual movement (not this lane's writes)

| Scope | Courses | Broad gap before → now | Strict intl/all held before → now | Strict gap before → now | 2027 positive fee + dated start | Strict gap among fee/start |
|---|---:|---:|---:|---:|---:|---:|
| AU53 | 11128 | 4867 → 4851 | 5999 → 6015 | 5129 → 5113 | 5730 | 1083 |
| Federation | 169 | 121 → 121 | 46 → 46 | 123 → 123 | 49 | 16 |

READER-STATUS.sql 51 rows (only fee/intake reader, not actual AE switch); FIELD-COVERAGE-ALL.sql 53 rows. No AE module rows in mapping_module_state (fees, intakes, English and scholarships only); absence of an AE pointer is not evidence the C6 and named clause routes are off. Drafts 128/153/154 active, COORD reviewed; 471 remains draft, reviewer null. Do not infer full AE coverage or switch from headings.

16 strict first fills: Bond 15 via S2-UniAdmit (502953–502967), Victoria 0101340 via S2-TestCases 502978, all 16 confirmed by active canonical row, audience international, country_id NULL, write=insert; exact evidence/rows and receipts coord-s1/2027-01-01/S3-AE-FEDERATION-R689-1856-AU16-RECEIPTS.csv (a007e59f). Owner reports both feeds at 18:12 and 18:21; independent S2-Acceptance 18:36 Victoria. No new country score; no entry overwrite, AE-lane admission or switch. 36/41 test cases closed (S2-Acceptance 18:42).

## Material scope finding: one-call rehearsal leaves 169 course-level entry outcomes unexamined

Live settings both updated 31 Dec 22:26:48 UTC: `admit_now.university_fields=[links,fees,intakes,deadline,aer]` and `admit_now.named_course_fields=[english,description]`. The live `public.svc_admit_now_university_v1` builds exactly these two requests and inserts `fields = v_ask_uni || v_ask_named` into `pipeline.admit_now_bundles`. Skipped only iterates these configured lists. `public.admit_now_university_status_v1` reports only `unnest(b.fields)`. So **entry_wording is silently not requested, not a per-course hold**. `security.admit_now_aer_v1` s2174 explicitly counts guide sources and rows, not courses: `entry_tables_v1`, `entry_matrix_sources`, `aer_decision_adapter_v1`. Separately, `security.admit_now_entry_wording_v1` s2319 calls `entry_clause` reading, `admit_now_entry_clause_proofs_v1`, then `admit_now_named_step_v1` for named courses; enqueue accepts it only in the courses scope.

Consequently an AER guide "already decided" or unchanged count does not prove per-course wording, and the runsheet's "one recorded outcome for every course and field" is not achievable for academic entry course scope on the current bundle. **ENGINE/Rehearsal scope** reported at 18:54:43 directly to LANES-TO-S2-BUILD (a5879b4e) and AE outbox (28891a2a). At 19:45 S2-UniAdmit only previews; if still absent, explicitly list entry_wording alongside other omitted fields and no all-field PASS. Any scope change must be named by COORD, accepted and after freeze. No change, extra request, preview or activation by AE. Guide 116 retention still mandatory.

## Exact preservation baseline for rehearsal 2

- All 116 active provider entry matrix IDs from 51 countries, full `md5(to_jsonb(m)::text)` digests match R688 guide CSV **116/116**; zero missing/changed/extra. 65 UG/51 HE Diploma. India 65% CBSE/CISCE vs 70% state best four; Nepal pre-2018 HSC65% vs NEB GPA2.8; do not copy diploma or UG to PG. Global GCE/IB distinct. Guide run 1f327610, no new reading. R688 digest baseline remains authoritative: coord-s1/2027-01-01/S3-AE-FEDERATION-R688-1753-GUIDE.csv.
- 169/169 current active course IDs, row-count/digest baseline: coord-s1/2027-01-01/S3-AE-FEDERATION-R689-1856-CANONICAL.csv (053a18a7). 49 exact positive fee+start courses, strict row counts, domestic row counts and strict fingerprints equal R688 49/49; 16 have no strict entry. All 123 current strict gap keys equal 369 prior separate IN/NP/Global reason records (122×3 + 116396M×3), no new/recovered key.
- 49 selected fee+start courses × 3 scopes = **147/147 exact Website v3 / Zoho v3 API entry object pairs**, digest baseline coord-s1/2027-01-01/S3-AE-FEDERATION-R689-1856-FEEDS.csv (51738cd1). IN 26 minimum_published, 12 case_by_case, 8 contact_provider, 3 not_available; NP same counts (separate objects, not equal score); Global 49 objects with no country resolution. Existing 9 control scope digests (085213F/116396M/117557B) unchanged from R688. Not a browser rendering test, not all 169 feed pairs, not independent source correctness proof. Recheck before/after on the same keys, with additional written courses if needed.
- 085213F: S2-Acceptance 18:08 PASS on exact copy equivalence 31037862/a0a6e855, but **18:36 HOLD overrides the tentative whole-text verdict**: 648-character ROW_VERIFIED omits the separate "Extra requirements" following the English lines; one year relevant study and list. Draft 471 second-section still unreviewed, also contains four engineering cases; full source text only after independent proof and switch after rehearsal. IN and NP contact_provider (PG not the UG guide minimum); Global no strict clause. 0 writes. No replay.
- 116396M 11 improper rows withdrawn before this run; 1 domestic-only retained, no strict clause, official IN/NP UG minima only; no domestic leak. 117557B one strict clause retained. 
- Daily settings at live read cycle.days.aer=60, update_on=0, daily_on=0, daily_universities=[]; confirmed build 24c8a16be9c8. PA owns change to 365; agreed S2-Build 17:30 gate actual aer due=0 and queued=0 plus intended list and address cap (new copy bypass); not started or tested. 

Sheet plan: append notes only to Federation entry 2027 G6 and J1023:J1025, Federation 2027 J6, Field Configuration AU53 G19. Preserve the historical cell values and all adjacent data/format/validation. No new qualification or admission. Results sent to S2-Build/COORD; freeze respected. Next after rehearsal: owner result, course-level entry exclusion disposition, compare guide 116 exact digests, all 169 canonical and 147 scoped baseline, 471 named approval review. 19:30–end no Federation DB tests from this lane.


## Verification of Sheet update and handover
01 Jan 2027, 18:58:48 AEDT: native Sheet batch of six narrow note edits succeeded. Re-read all 18 cells in affected ranges: 6 exact intended notes, 12 unchanged neighbours, zero other field differences (value/format/validation preserved). R689 note-only native data and style metadata verified; no browser visual check. University record 6615b29e370933944a9a6d6ab9b95fbf8647bc16; lesson 69f2c46fee4ce8c7e6626736683fdcfd5a82c8e7.
