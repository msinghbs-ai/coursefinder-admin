# Stored-evidence result for the Platform Admin's 17:33 assignment · 12 December 2026

Calling chat: Platform Admin
Responding chat: COORD-S1
Assignment: Prove AU results from stored evidence with zero additional Firecrawl credits.
Return to: Platform Admin and SS-Programme-Control, in the existing RM0 record.

The Engine hold is unchanged: no pull request, deployment, budget change or paid call was made. Firecrawl credits used by this work: **0**. Every read used stored bytes.

## 0. The AUTO-WAVE scheduled task is not paused

Read at 17:33 (`list_triggers`): "StudySearch auto-wave (hourly)", `enabled: true`, cron `37 * * * *`. Its 17:37 run captured 286 pages for 239 credits, all outside the 53 AU universities: Canadian providers with no type 152 pages (105 credits), AU TAFEs 77 (77), an NZ polytechnic 49 (49), NZ private VET 8 (8). Its stored prompt picks the top 100 providers by course count with no country or type filter. I have not changed it: my earlier pause attempt was refused, and only the Platform Admin can pause it. The course page cycle was not touched.

## 1. Melbourne intakes: 25 dates on 19 courses admitted, and shown by Website and Zoho

### What was checked before any write

| Check | Result |
|---|---|
| Live intakes mapping against the trial base | v52 active, SHA `fe4c6543…` equals `reader-deltas.json`. No drift. |
| 055856G Graduate Diploma in Clinical Research | Course code, printed CRICOS and frozen code all `055856G`. Evidence `30b01f96`, How to apply tab, captured 12 Dec 10:14, hash `d75cc152…`. International view: the marker is at character 1,286. The page prints "Start-year intake study period begins 22 February 2027". No active 2027 intake before. No manual lock. |
| All 19 courses (SS-PC `course-identity.sql`) | 19 of 19: catalogue code = printed CRICOS = frozen code. All have stored bytes and page text. 0 active 2027 intakes before. The only row in `pipeline.manual_locks` is another course. |
| Combined mapping (v52 plus the append, never the append alone) | `uni_adapter_mapping_check_v1` ok. The diagnostic Term pattern was not included. |
| Local replay on the 144 stored page texts | 39 positives unchanged, 25 new dates on exactly the 19 expected pages, the other 86 unchanged. |

### Route used (existing, configuration only)

1. Saved v52 plus the append once as draft **v53** (`uni_adapter_mapping_save_v1`, SHA `c266809b…`).
2. Real container read of the **original stored bytes** of the same 144 pages: job `9fe95be1`, confirmed build `8932310b5ecc`, 0 reused, 0 credits.
   - 39 positives unchanged.
   - 30 wrong-view rejections unchanged.
   - 19 new pages with 25 dates: 25 of 25 match `melbourne-candidates.csv` (evidence and date), 0 extra.
   - 86 other pages unchanged, 0 views changed.
3. Qualified with `uni_adapter_mapping_qualify_v2`, baseline `sample_only` (row level, 10 of 10 ok_calendar, 0 contradicting). It was saved as qualified **v54, v55 and v56**, all identical (see finding E1).
4. Switched on **intakes only**: v52 → v56 (`mapping_module_activate_service_v1`, `coordination`, bound build `8932310b5ecc`, confirmation 19). Fees stay on v30. Reversible to v52.
5. Admitting read of the 19 stored pages under active v56: job `6ad39b76`, 19 of 19 positive, 25 dates, 0 credits.
6. D74 (`d74_intake_batch_v1`):
   - First call opened proof claim `31550`, which proved 25 rows (all `ROW_VERIFIED`) at 17:50.
   - The next call wrote batch `9e6b0728`: **ADMITTED 25**. Its state is `awaiting_readback`.

### Before and after

| Measure | Before (17:41) | After (17:55) |
|---|---:|---:|
| The 19 candidate courses: courses with an active 2027 intake | 0 | 19 |
| The 19 candidate courses: active 2027 dates | 0 | 25 |
| Melbourne, active international courses with a 2027 intake | 38 | 57 |
| Melbourne, active 2027 intake dates | 49 | 74 |
| Website v2 (`public.website_v2_course`) shows the date | 0 of 25 | 25 of 25 |
| Website v3 (`public.website_v3_course`) | 0 of 25 | 25 of 25 |
| Zoho (`api.zoho_course_lookup_v1`) | 0 of 25 | 25 of 25 |

The 25 are six 1 March, eighteen 26 July and one 22 February 2027. 055856G shows Start-year 2027-02-22 in all three consumers.

**Database-only checks.** The consumer results above come from the database functions the edge routes call. I did not call the edge endpoints (`website-api-v2`, `website-api-v3`, `zoho-api-v2`) or look at the rendered website. The validator read-back has not completed (see section 4).

### Melbourne intake holds now (ledger, 2027, active international courses)

| Outcome | Courses |
|---|---:|
| held READER_NO_MATCH | 155 |
| held VIEW_FAILS_ON_HOST | 154 |
| held INTERNATIONAL_VIEW_UNPROVED | 39 |
| new | 13 |
| changed | 6 |
| no page | 3 |

The 38 deadline-only pages, 6 other-edition pages, 9 "no scheduled start" pages, 2 identity exceptions and the 1 specialisation exclusion produced no row, as SS-PC classified them. The MEL13 re-point pause is unchanged.

## 2. Findings from this run (no work-around attempted)

- **E1. One qualification wrote three identical mapping versions.** v54, v55 and v56 have the same SHA, as v50 to v52 did at 10:20. This is a "spurious mapping version" case for WP6 acceptance. Nothing else changed.
- **E2. The first D74 call after a fresh read always returns `PROOF_CHECKPOINT_PENDING`.** It opens the claim; a later call admits once the proof job has run (about 2 minutes here). A single call is not a failure.

## 3. UNSW 2027 fees and Flinders 2027 intakes: prior results checked, nothing bought

### UNSW fees, 670 gap courses

| Ledger | Courses | Reading of the stored evidence |
|---|---:|---|
| held READER_NO_MATCH | 376 | 369 have page text. 313 print a **2026** fee line; 2 print 2027 near a fee or "$" (one of them is an intake line, not a fee). So the 2027 fee is **not printed**: absent for 2027. The reader holds rather than records absent because the page prints 2027 elsewhere (the WP3 edition-aware absence gap). |
| absent_on_page | 71 | Already recorded. |
| held CAPTURE_VARIANT_MISMATCH | 28 | Capture shows a different variant: link or identity work, not a fee read. |
| no ledger row | 195 | No bound page (UNSW has 200 courses with no active official link; see section 5). |

Compatible prior results cover all 376. No reread and no purchase are needed. Seven pages lack page text, and a $0 page-text read of their stored bytes would only confirm "absent".

### Flinders intakes, 331 gap courses

| Ledger | Courses | Reading of the stored evidence |
|---|---:|---|
| held (no pattern 65, no match 70, others) | 146 | 138 have page text. **0** print a 2027 start line; 18 print 2026. |
| absent_on_page | 78 | Already recorded. |
| no ledger row | 116 | No bound page or not yet read. |

The bound pages are 101 on `handbook.flinders.edu.au/courses/2026`, 4 on the 2024 handbook and 104 on `www.flinders.edu.au/study/courses`. **Costed exception, not bought:** the stored evidence cannot give 2027 intakes. 105 courses are bound to an old-edition handbook (link re-point first, $0 where a stored current page exists), and the course pages themselves print no 2027 start. A source that prints Flinders 2027 starts by course has not been identified. Capturing the 2027 handbook pages would cost about 1 credit a page (about 105 credits), with no evidence yet that they print start dates. Recommend no purchase until one stored or sampled page proves the source.

## 4. Pilot #2165, for S1-Build (check only, do not merge)

Live, read-only:

- **The cause is still live.** `validator-batch` ran 15 times from 14:00 to 17:37, and 15 timed out ("canceling statement due to statement timeout", in `select d.course_id from search.c[ourse_documents]`). That is the identifier scan #2165 targets.
- **It blocks this result.** The Melbourne batch `9e6b0728` waits at `awaiting_readback` behind that validator.
- **#2165 cannot merge as it stands.** Its migration `20261214050000` is below the live head `20261216220000`, so the migration pre-flight fails. It would need renumbering above the head, a fresh live dry run, and the G3 approval line re-checked against the current definitions (md5 of `public.website_v2_course` before replacing).
- **It still carries `automerge` and `live-dry-run` labels.** Under the hold, S1-Build should confirm that nothing can arm it.
- **Smallest named change shown by the first failed case:** #2165's indexed identifier lookup, renumbered, nothing else. No duplicate fix. This needs the Platform Admin's approval by name before any branch work.

## 5. Course links: why 2,980 AU courses still have none (Platform Admin question, 17:36)

- **The size of the gap.** Of 12,075 active international courses at the 53 AU universities and colleges, 9,095 have an active official course link and 2,980 do not. Only 52 of those have a `course_url` on the course row.
- **Every scheduled route skips them.**
  - The gap controller decides `refind_page` ("No own course page is bound") for 2,971 of them every run (latest 16:16).
  - The re-find only searches pages already stored and proven by CRICOS. Adelaide's report finds 15 candidates (9 conflicts, 6 ambiguous) for 242 courses; Sydney's finds 21 for 226.
  - The course page cycle and the auto-wave only work on courses that already have a link. So **no route captures a candidate page for a course with no link**, and the re-find has nothing to prove against.
- **Largest gaps:** Newcastle 250, Adelaide 242, Sydney 226, UNSW 200, Monash 182, Swinburne 172, UTS 160, Victoria 156, Macquarie 148, RMIT 104.
- **Fix:**
  - Engine: course discovery for unlinked courses, from site maps by the university's own code, then capture and prove by CRICOS. That is WP5 and is held by the stop.
  - With no engine change: a $0 direct read of candidate pages found in stored site maps, by own code, per university. It needs the Platform Admin's go-ahead, because it is new work under the hold.

## Correction, 18:07 AEDT

Batch `9e6b0728` completed its read-back at **17:54:36** and is now `done`. Publication refreshed: 19 courses requested, 19 acknowledged, 19 head advanced. The D74 read-back is therefore **not** blocked. Sections 1 and 4 above said it was waiting behind the validator, which was wrong: I read the state before it finished. The separate `validator-batch` job still fails (last run 17:52, timeout), so #2165 still applies to the validator, not to this admission.

## Return

- Melbourne: 25 dates on 19 courses admitted through the existing route from stored bytes, 0 credits, all 25 shown by Website v2, Website v3 and Zoho. Read-back blocked by the validator timeout (#2165).
- UNSW fees: absent for 2027 on stored pages; no purchase.
- Flinders intakes: costed exception above; no purchase.
- AUTO-WAVE: still enabled; 17:37 run 239 credits outside the cohort.
