# Federation academic entry · R688 rehearsal 2 / daily-start preservation guard · 01 Jan 2027, 17:54:56 AEDT

S3-FieldConfig-AE claim 14, read-only current production evidence. R688 §1(f) independently decides 085213F after higher-priority items; R688 §2 PA owns Settings, not this lane. Rehearsal 2 19:30 freeze, 19:45 S2-UniAdmit preview, 20:00 one call, S2-Build reads results. No duplicate owner work, reader invocation, capture, qualification, switch or canonical mutation.

## Fresh mandatory reports

| Scope | Active | Broad entry gap | Strict international/all held | Strict gap | Positive fee + dated 2027 start | Strict gap among fee/start |
|---|---:|---:|---:|---:|---:|---:|
| AU53 | 11128 | 4867 | 5999 | 5129 | 5635 | 1021 |
| Federation | 169 | 121 | 46 | 123 | 49 | 16 |

READER-STATUS.sql returned 51 fee/intake rows, not AE reader status; FIELD-COVERAGE-ALL.sql returned 53. Federation broad and strict unchanged from R687; exact strict gap set 123 equals prior 122 distinct IDs in 366 scoped rows plus 116396M delta three scopes (369 records); no newly missing or recovered key. All 49 fee/start courses exact baseline and entry row digest in coord-s1/2027-01-01/S3-AE-FEDERATION-R688-1753-FEE-START.csv (ef3e13da8013c847daadb91f22c27ac38aed8a60); 33 have strict AE, 16 don't. Positive fee and dated start is a diagnostic, not independent proof of availability. AU53 46/53 provider active heading_sections keys (not complete qualification); seven without provider-specific key: Australian Film Television and Radio School; Excelsia University College; National Institute of Dramatic Art; The University of Notre Dame Australia; University of Divinity; UQ College Limited; USQ - Sydney Education Centre. Do not infer these providers have no reader solely from this indicator. Federation C6 128/153/154 active, 471 clause_second_sections draft, reviewer null.

## Guide row-level preservation, before rehearsal

116 active distinct IDs in 51 countries, 65 UG/51 HE Diploma, exact 116/116 prior R681 matrix IDs and all exported core columns (country, level, qualification, grade, min_value, scale, matrix kind, band); 0 missing, changed or extra. Full-row md5(to_jsonb(m)::text), row_hash, version and exact country keys in coord-s1/2027-01-01/S3-AE-FEDERATION-R688-1753-GUIDE.csv (bd1dd1ed2b351cba25018754f9f6028e104340ac); full-row digests are new baseline, not older digest comparison. All rows run 1f327610-269d-479d-b7d2-f34a22edc560, date 8 Dec, edition/intake_year null. Country entries are provider-level only: IN CBSE/CISCE 65%, state HSC 70% best four subject/exclusions; NP pre-2018 HSC65%, post-2018 NEB GPA2.8. No country score attached to a course override; HE Diploma IN/NP unavailable source exceptions separately preserved; Global GCE/Pearson UG7/Diploma4 and IB UG24/Diploma20 are separate source qualification routes, not interchangeable country minima.

Guide e894c8c4-8b64-4d83-b880-2e8f2e814828, df8c1e10-5187-416b-8d29-7944478ca9eb same SHA 5414e3cc52e81c2a81a4e05e14a7cadc33a96ecf18cf385f41de4a2295638f01. Latest entry_tables_v1 remains f75da98c, build c769bd8e2940, 59 country rows plus two qualification rows; no current 24c8a16be9c8 guide result. R681 comparison 47/116 historical core match, 69 without exact match (not proof that the university removed 69). S2-Build 17:09 / rehearsal runsheet reports existing copy "already decided"; new copy autodecides. After rehearsal require 116 exact IDs and fingerprints unless explicitly independently approved correction; count alone misses replaced conditions. Test 4 only changed-mark proof, not retention. Record any mismatch before further action.

## R688 daily gate — newly verified live implementation bypass

At read, cycle.days.aer=60 (range 1–365), cycle.update_on=0, cycle.daily_on=0, cycle.daily_universities=[], cycle.daily_hour=18, cycle.pages_per_run=200. Zero Federation cycle_look_runs and zero aer cycle_due_lines or queued handovers. Live STABLE security.cycle_due_v1 at Sat 2 Jan 18:00 AEDT returns one guide TIME_PASSED, last_checked_at 2026-10-28 14:59:12.368103+00, due_since 2026-12-27 14:59:12.368103+00, newer_copy null. Adding 365 days to that last checked time removes this timer reason today; no setting was changed or hypothetical route executed. The SQL definition is more important than the timer:

- `cycle_field_days_v1('aer',...)` reads cycle.days.aer.
- `cycle_due_v1` prioritises CLOSED_SINCE (awards), then **NEW_COPY_STORED** (usable newer existing evidence with changed hash) independently of the time interval, then TIME_PASSED. Therefore 365 is **not** an absolute guide exclusion if a newer copy is stored.
- `cycle_daily_tick_v1` returns off if either switch 0, uses cycle.daily_universities, starts with p_fields NULL (all fields), hands changed lines to owner route. No runtime mutation was tested.
- PA should set 365 per R688; recheck at 17:30 AND immediately before enabling: actual aer due count=0, queued aer=0 and intended daily university list exactly Federation. If either gate fails, **WAIT**. Do not acquire a new guide copy in the gate interval. Recheck before enabling while 365 is live. If a true per-field exclusion is required, COORD names a durable fix after freeze; no AE configuration workaround or writing by hand. Restore 60 only after independent whole-guide reading is passed. Reported via LANES-TO-S2-BUILD f35d81e5 and AE outbox 7fcc0623.

Suggested **read-only** preflight (PA/S2-Build after setting, no update):
```sql
select key,value from pipeline.platform_toolset_settings
 where toolset_key='pipeline' and key in
 ('cycle.days.aer','cycle.daily_on','cycle.update_on','cycle.daily_universities');
select field,reason,evidence_id,newer_copy,last_checked_at,due_since
 from security.cycle_due_v1('9cc8ef21-52ec-4c18-849a-598ba1072459',
 ARRAY['aer'],NULL,'2027-01-02 18:00:00+11');
select count(*) from pipeline.cycle_due_lines
 where provider_id='9cc8ef21-52ec-4c18-849a-598ba1072459' and field='aer'
 and handed_at is null and look_outcome in ('NEW_COPY','NO_LOOK_NEEDED');
```

Due projection agrees R688 §3: 193 fees, 140 intakes, 177 English, 117 **entry_wording** (not aer), 120 links, 95 description, 21 awards, 1 aer. 864 lines/141 distinct addresses. At current snapshot, subtract the one TIME_PASSED guide: 863 lines/140 addresses; 98 with stored newer copy and 42 requiring a look; cap 200 yields zero deferred. This is read-only projection, not tomorrow's actual count, capture authorisation or cost estimate; recompute immediately before start (LANES handoff f49fc258).

## Exact controls

Both feed entry objects equal 9/9, digests same as R687, not live browser renders or proof of correctness on all courses.

| CRICOS | Scope | Outcome | Digest both |
|---|---|---|---|
| 085213F | Global | global entry object | 7d4b46d955e21096d219778079e11103 |
| 085213F | IN | contact_provider | d123938e275312372bf92257f3aebc4a |
| 085213F | NP | contact_provider | 004f352387b0907af83671e0e8cfa61a |
| 116396M | Global | global entry object | 7d4b46d955e21096d219778079e11103 |
| 116396M | IN | minimum_published | 853a30483e94cdb5e2f9b2bb08178ee4 |
| 116396M | NP | minimum_published | ba3483d7b6784964761506c30a0eeef8 |
| 117557B | Global | global entry object | 783b7068d78091633f2fd27b3fea7be3 |
| 117557B | IN | minimum_published | 3ba6773faee67829250d60ac1b9df3b6 |
| 117557B | NP | minimum_published | 6eacc97bcaa9c9fd460db9c2ff4d80e0 |

117557B current signed entry_clause retained (24c8a16be9c8, d86a140f, ef8bf619, R687 53093451431 rolled-back test); 116396M domestic-only control and official country baseline, no global course entry. 085213F still not signed on either alternative current build; R688 §1(f) independent exact 31037862 decision pending, no binding/writer by AE; 471 draft remains HOLD. No evidence of a new AE gain; all earlier reasons stay intact.

**Next owner** S2-Build/PA daily preflight and rehearsal count/digest retention; S2-Acceptance exact 085213F; S2-UniAdmit named approved receipt and verification. 19:30 freeze, no parallel test/writer. No capture, AI credits or new paid read; 0 admissions, 0 switches by AE.
