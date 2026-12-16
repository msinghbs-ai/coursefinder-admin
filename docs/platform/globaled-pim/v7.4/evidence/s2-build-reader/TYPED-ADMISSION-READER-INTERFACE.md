# Engine-TypedCandidateAdmission: reader side, interface and tests (S2-Build-Reader, 16 Dec 2026)

Offline preparation for S1-Build's pull request (Programme Control #2983). Synthetic pages only. Nothing here is live, set or approved for release.

## 1. The finding that decides the design
`disposition: "candidate"` is **not** safe to admit. It was accepted for reports only, with 79 wrong offers in QA's set. So the reader now says **how** each value was proved, and marks the only records that may be admitted: `proof.direct`.

| Field | Meaning |
|---|---|
| `proof.audience` | `own` (the value's own line or column names it), `heading` (the nearest marked-up heading, with no other audience line between), `page` (the page names no audience and its own view is international), `label`, `mention` (a plain line near it) |
| `proof.role` | `line`, `column`, `official_calendar`, `heading`, `label` |
| **`proof.direct`** | true only for a candidate with audience `own`, `heading` or `page`, meaning `line`, `column` or `official_calendar`, and no turning word ("not", "except", "non") in those labels |

**Measured:** 12 random sets of 20,000 pages (seeds 2002 to 7007, plain and with sections).

| | Correct values | Wrong values |
|---|---:|---:|
| `direct` | 103,091 | **0** |
| candidate, not direct (report only) | 49,419 | 249 |
| held | 107,615 | 1,839,179 |

QA's set (seeds 2002 and 3003, both kinds) is inside it: **its wrong offers are all "not direct"**. The six earlier generated tests, with their stated known limits counted in, also give 0 direct. **Zero here is zero on these sets, not a proof for every page.** The existing proof and Layer 4 stay in front of every write.

**Cost:** about 40% of the correct values on these deliberately messy pages qualify. The rest stay with the existing proof and Layer 4.

## 2. What the consumer must do
1. **Never use `disposition` to admit.** Use `proof.direct = true`, `holds = []` and `missing = []`.
2. **Pair by `field` and `ordinal`.** One record for the fee (`ordinal` 1) and one for each intake, in the order of `intakes` (`ordinal` 1 to n). The amount or date in the record must equal the one in the reading.
3. **No silent fallback.** When the job asked for typed records and `typed_candidates` is absent, is not a list, or has no record for a value, that value is held. An older container build returns no list and no error, so absence must be read as a hold.
4. **Check the pins again at admission and at replay:** `identity.provider_id`, `evidence.evidence_id`, `evidence.source_sha256`, `mapping.id`, `mapping.version`, `mapping.digest` and `reader.build` against the live values. Any difference is a hold.
5. **Prove outside the record** what the reader cannot know: the course row, the declared address (host, path and query), variant and the confirmed edition.
6. **A bad record never removes a good sibling.** Each value is judged alone.

## 3. Step by step: editor, and the test or the missing piece
| Step | Editor | Reader-side position |
|---|---|---|
| `svc_ondemand_submit_v1`: build `settings.typed[provider] = {context, rules}` | S1-Build | **Missing: no producer.** Context: `mapping_id`, `mapping_version`, `mapping_digest`, `evidence_role`. Rules: four lists from `reader_rules`. The settings hash already changes with it, so a typed read is a new result, never a reused one |
| Gateway | S2-Build-Reader wrote it; live | Passes typed settings for the item's own provider only. Provider, evidence and build are the gateway's own. Test: `gateway-container-check.mjs`, 7 of 7 |
| Container | S2-Build-Reader wrote it; live | Returns records. `proof.direct` needs the attached patch and **a container deployment** |
| `svc_reader_job_results_v1` | S1-Build | Stores `output` whole, so `typed_candidates` is kept. **Missing: nothing records that a requested list did not arrive** (rule 3 above) |
| Proof | S1-Build | The intake proof checks that a date is printed, real and in the target year. **It does not ask what the date is for**: an open day or a closing date passes (`event-date-proof-check.mjs`). This is the step that must require the typed record |
| `pipeline.admit_ready_items` | S1-Build | **Missing: rule 4, the second check of the pins** |
| Other intake callers | S1-Build names them | Any path that queues an intake without the typed record bypasses the gate. Each needs the same check or must refuse a provider that is switched on |

## 4. Rules a provider needs before it is switched on
`audience_patterns`, `fee_role_patterns`, `date_role_patterns`, `currency_patterns`. A missing list is a hold, never a pass. All four are configuration, owned by S2-Fee and S2-Calendar, saved only by a named operator.
- The international pattern should cover the whole label ("international students", "for international applicants"), or the nearest-line checks treat it as a mention.
- Never use a bare "international" as the tuition word.
- `neutral=` names column headings that say nothing ("Date", "Amount").

## 5. Files
- `typed-direct-proof.patch`: applies to Pilot main `7ea1ef132`. `typed-candidates.ts` and its spec (30 of 30). On about 380,000 generated readings no hold, value or disposition changes against the released code; only the proof fields are new, and `heading` is now split into `heading` (marked up) and `label` (a plain line).
- `typed-direct-proof-check.mjs`: the random-page test. Run: `node typed-direct-proof-check.mjs <checkout> <seed> 20000 0 [sections]`.

## 6. A draft of the database check (added 16 Dec 2026, 06:50)
`typed-gate.sql` writes section 2, rules 1 to 4 and 6, as one function: `typed_gate_v1(output, live)`. It gives one row for each fee or intake value, with yes or the reasons for a hold. It is **a draft for S1-Build, not a migration**: the name, the place and the final text are S1-Build's.

- **One call, three places.** It reads only its two arguments, so proof, `pipeline.admit_ready_items` and replay can all use it. The caller reads `live` from the database again each time.
- **`live` holds:** `provider_id`, `evidence_id`, `sha256`, `url`, `mapping_id`, `mapping_version`, `mapping_digest`, `reader_build`, `target_year`, `stops`. An empty item is a hold. `stops` is the list of reasons not to write (paused, inactive, withdrawn, locked); if it is not supplied, that is a hold too.
- **No row means no yes.** If the result is damaged so far that it holds no value, the function returns nothing. The caller must count that as a hold.
- **Address:** `url` must be exactly the address the course is bound to, character for character. An address that gives one key two different values (`location=dom&location=intl`) is held. The function does not decide which address a course is bound to; that stays with the platform.
- **Reader build:** after a container deployment every older read is held until it is read again. That is intended.
- **It does not replace** the existing proof, the GOLD2 match, the manual locks or Layer 4.

**Tests:** `typed-gate-check.mjs`, 32 of 32 on real reader output from made-up pages: a good page with a closing date and an open day; replay; no list, a damaged list, a lost, damaged, repeated or other-version record; a changed fee; each changed live value; wrong host, wrong course page; next year's run; a domestic page. Each rule was also switched off in turn, and the tests failed each time. Run: `node typed-gate-check.mjs <checkout with typed-direct-proof.patch> <folder with @electric-sql/pglite>`.

## 7. A draft of the settings step (added 16 Dec 2026, 07:08)
`typed-settings.sql` fills the first gap in section 3. It is **a draft for S1-Build, not a migration**.

- **The four rule lists are not reader rule keys yet.** No migration in Pilot main `7ea1ef132` adds them, so `security.reader_rule_set_v1` refuses each one ("unknown reader rule"). Part 1 adds four key rows, with no values: `all.audience_patterns`, `fees.fee_role_patterns`, `fees.currency_patterns` and `intakes.date_role_patterns`. This comes from the checked-in code; the live table was not read.
- **Part 2, `typed_settings_v1`,** reads a university's lists through `security.reader_rule_v1` (the university's row, its active mapping, then the global row) and returns `ready`, `reasons` and `settings`. Send `settings` as `settings.typed[provider]` only when `ready` is true.
- **It says no when** a list is missing or empty, an entry is not `name=words`, the list does not name `international`, `tuition` or `commencement`, an entry uses `\b` in place of `\y`, or the mapping sent is not exactly the stored version. The save route accepts all of these list faults except a broken expression, so this is where they are caught.
- **Mapping digest:** SHA-256 of the stored mapping's text, the same form as `s1698`. `typed_gate_v1` needs the same form in `live`.

**Tests:** `typed-settings-check.mjs`, 28 of 28, using the platform's own `s1801` tables and functions in a local database. The last two go the whole way, from saved rows to settings, reader and `typed-gate.sql`: the fee and the class start go on, the closing date and open day do not, and a mapping edited after the read holds everything. Run: `node typed-settings-check.mjs <checkout with typed-direct-proof.patch> <folder with @electric-sql/pglite>`.

## 8. Correction: the first patch is withdrawn (added 16 Dec 2026, 07:22)
**Do not use `typed-direct-proof.patch` (md5 `c157f8a4…`). Use `typed-direct-proof-v2.patch` (md5 `7e8dd4b8…`).** It also applies to Pilot main `7ea1ef132`. Wherever sections 1 to 7 name the first patch, read v2.

**The fault:** section 1 accepted audience proof `page`: the page names no audience, and its own view is international. The reader finds that view by a word, and "International" in a course title ("Master of International Business") is enough. The first random test never printed such a title, so its zero did not cover this.

| `proof.audience` | Now |
|---|---|
| `page` | **never direct** |
| `view` (new) | direct: the page names no audience, and the mapping declares the view by its data address (`page_view` `data_path`, matched to this page), or, for a fee, by its markup (`html_scope`) |
| `own`, `heading` | direct as before, except where the label is one word inside longer text ("International rankings"). One word alone, or beside its value, still counts |

**Measured again**, 12 sets of 20,000 pages each:

| Pages | Patch | Correct, direct | **Wrong, direct** |
|---|---|---:|---:|
| As before | first | 103,091 | 0 |
| As before | v2 | 103,091 | **0** |
| With "International" titles, pages naming no audience, one-word labels | first | 77,576 | **51,894** |
| Same | v2 | 58,312 | **0** |

On these sets no value moved between candidate and held; only `direct` changed. Spec 31 of 31. Related and governance specs 319 of 320; the other (`s32`) needs a browser. `typed-gate-check.mjs` and `typed-settings-check.mjs` pass unchanged with v2.

**Zero here is zero on these sets, not a proof for every page.** Test: `typed-direct-proof-check-v2.mjs <checkout> <seed> 20000 0 titles` (or `titles-sections`).

## 9. Patch v3, and one trap set for every rule list (added 16 Dec 2026, 07:30)
**Use `typed-direct-proof-v3.patch` (md5 `4ff966ae…`).** It is v2 plus one guard: a currency sign that begins inside a word is another currency. "CA$29,000" is never "A$", even where the fee pattern's quote starts at "A$" or "$". Spec 32 of 32; related and governance specs 320 of 321 (the other, `s32`, needs a browser). 80,000 random pages: 0 wrong direct.

**`rule-list-traps.mjs`** tests a university's lists before anyone saves them. It puts the university's own label in three layouts, then 89 wrong labels, titles and currencies. "MUST FIX" means a wrong value would be direct proof. Run: `node rule-list-traps.mjs <checkout with v3> <lists.json>`. **No list should be saved with a "MUST FIX".**

**Why lists need the extra names:** the reader cannot know what "per unit" or "scholarship" means. A list that names only the right label accepts "Estimated annual fee per unit". Naming the wrong meaning as well makes the line say two things, and it is held.

Suggested lists that pass are in `rule-lists-suggested/`. They are unsaved proposals for S2-Fee and S2-Calendar, who own them.

## 10. Patch v4: no word left over (added 16 Dec 2026, 07:52)
**Use `typed-direct-proof-v4.patch`. It replaces v1, v2 and v3**, and applies to Pilot main `7ea1ef132`.

**Why:** Programme Control's counterexample (#3042). A switch reading "International students" stood beside a domestic fee. In v3 a link, button or question with those words counted as the label: 20 of 45 made-up cases were wrongly direct (`switch-page.mjs`). In v4 all 45 are as wanted.

**The rule now:** a value is direct proof only when **every word** on these places is named by the university's own lists:
- the value's line, and its table column;
- the heading that names its audience;
- any heading, or short line with no figure and no full stop, between that heading and the value.

Dates, month and weekday names, and figures need no entry. A question mark is never explained. A label inside a link, button, tab, choice or field label is never direct. A page whose layout cannot be followed has no direct proof.

- **New field `proof.words`:** the words left over, or `(control)` or `(layout)`. The list's owner reads it to see exactly what to add.
- **Harmless words** go in `neutral=…` in `fee_role_patterns` or `date_role_patterns`, for example `neutral=annual|fees?|for`. **Add a word as neutral only when it cannot change who or what the value is for.** Never add "per", "total", "application" or similar.
- **No English word list is left in the engine.** v1 to v3 held one ("not", "except" and so on), which Rule 0.5 does not allow. It is removed.
- **Bad words no longer have to be listed beforehand.** S2-Fee's lists, even the first Macquarie version, pass every trap as they are. The extra entries in section 9 stay useful: they turn "report only" into a named hold.

**Measured:** 160,000 random pages, 0 wrong direct. **Cost:** on the same four sets, correct direct values fall from 26,906 (v3) to 10,757, and return to 15,928 once the lists name the ordinary words those pages print. Nothing moved between candidate and held with the same lists. Spec 33 of 33; related and governance specs 321 of 322 (the other, `s32`, needs a browser). The gate and settings drafts pass unchanged.

## 11. Each field stands alone, and a gap is recorded (added 16 Dec 2026, 07:56)
`typed-fields.sql` (draft for S1-Build, needs `typed-gate.sql`) gives **one row for every field the job asked for**: `admit`, `held`, `no_candidate` (the page was read and gave none) or `not_read` (the result cannot say). It answers Programme Control's field independence cases (#3045) for the reader and gate steps.

**Why it is needed:** `typed_gate_v1` judges values, so a field with no value gives no row, and a caller could not tell "nothing on the page" from "never looked". Section 6's "no row means no yes" is safe but not enough to route a gap.

**No new ledger.** The reasons are the reader's own `fee_status` and `intake_status`. The field check ledger already records both (`s1924`, `READER_<STATUS>`), and the gap controller already picks the next action. What is missing there is a reason for a value the typed gate held, for example `TYPED_NOT_DIRECT_PROOF`, or a pin that changed. Those are S1-Build's rows.

**Tests:** `typed-fields-check.mjs`, 17 of 17. Run: `node typed-fields-check.mjs <checkout with v4> <folder with @electric-sql/pglite>`.

## 12. Version 5 and the second drafts, after S3-Release-QA's two attacks (added 16 Dec 2026, 08:44)
**Use these four together. They replace every earlier file of the same purpose:** `typed-direct-proof-v5.patch` (md5 `585f0a43…`, on Pilot main `7ea1ef132`), `typed-gate-v2.sql`, `typed-fields-v2.sql`, `typed-settings-v2.sql`. The three SQL files are drafts for S1-Build, not migrations.

**Reader (v5).** `proof.direct` now also needs:
- **the whole block explained:** every line from the audience heading to the next heading or page part, before and after the value. A value with no audience heading uses the nearest heading or page part before it;
- **nothing hidden:** a label or value inside `hidden`, `aria-hidden`, an inline `display:none` or `visibility:hidden`, or a comment is never direct. Hiding done in a stylesheet cannot be seen;
- **the fee basis proved** on the amount's line or column, from `fees.basis_patterns` and `fees.period_patterns`, which the platform already has;
- no footnote mark left over; the currency code printed against the amount is the one named; a campus the mapping both keeps and skips is unproved.

**Gate (v2).** New comparisons: course and the course the database binds the evidence to; evidence role; audience; currency; fee basis; date role, kind and period; campus; page variant; the reader's own status; `ok`. `live` needs the new items listed at the top of the file, and a missing one is a hold. A page read in a captured state (tab, switch, country) is held, because the typed record cannot say which state it was. `write_only` gives the exact values a writer may write; it must take them from nowhere else.

**Fields (v2).** A value the reader refused is `held` with its reason. A missing or broken pattern, or a failed read, is `not_read`. Only `no_match` is `no_candidate`.

**Settings (v2).** A university is ready only when the platform's own list of qualified provider and field pairs says so (`p_switched_on`). Shared lists alone never make it ready. `sources` says where each list came from.

**Tests:** `qa-attack.mjs` 57 of 57 (QA's D, M5 and V4 cases and close variants); `switch-page-v2.mjs` 45 of 45; `rule-list-traps-v2.mjs` 0 must fix on S2-Fee's v3 lists and S2-Calendar's; gate 65 checks, each of its 36 rules switched off in turn with a failure each time; fields 24 of 24; settings 34 of 34; spec 34 of 34; related specs 322 of 323 (`s32` needs a browser).

**The cost is real.** On 80,000 random pages, 0 wrong values are direct, and about 8% of the right values are (7,071 of about 86,000). These pages are deliberately messy. **Nobody yet knows the rate on stored university pages.** It must be measured in report-only mode, from `proof.direct` and `proof.words`, before anyone expects gains or loosens a rule.

## 13. One package for the `s1966` branch (added 16 Dec 2026, 08:50)
**For S1-Build, `s1966-part1.patch` is all that is needed. It holds section 12's four files in final form**, on Pilot main `7ea1ef132`:

| File | Content |
|---|---|
| `typed-candidates.ts` and its spec | reader patch v5 |
| `20261217171600_cf247_s1966_typed_candidate_admission_part1.sql` | four rule keys with no values; `security.typed_gate_v1`, `typed_fields_v1`, `typed_job_outcomes_v1`, `typed_settings_v1`; column `reader_job_manifests.requested_fields`. **Nothing calls them yet** |
| `cf-247-s1966-…-contract.spec.mjs`, `tests/fixtures/s1966/` | QA's cases; 28 job outcomes; a database test for the rolled-back rehearsal |

**Start with the failing test:** apply `s1966-part1-tests-only.patch` and commit it (7 of 7 fail on main), then apply the rest of `s1966-part1.patch` (all pass).

**New here: `typed_job_outcomes_v1`.** It starts from what a job was asked for and not from what came back, so an item with no callback, a failed one or two results is a recorded gap. This is the missing link S3-Build-DataOps found (#3078).

**Part 2 is S1-Build's:** write `requested_fields` and the typed settings at submit; read `live`; ask the gate at proof, at admission and at replay; add ledger reasons for typed holds; the switch per provider and field; the report-only measurement first.

## 14. The report-only count (added 16 Dec 2026, 09:10)
`typed-report-only.sql` is the count to run before anything is admitted. It is **one read-only query**: it writes nothing and needs no new object. Put in the ids of jobs that carried typed settings.

It gives, for fees and intakes: how many values are direct proof, report only and held; why values are held; how the report-only ones were proved; how many are held back by left-over words alone; and which words, when a word stands on two pages or more. It never returns a page's sentences.

**Reading it:** a word on many pages is a question for the list's owner, not an instruction. Add it as `neutral=` only when it cannot change who or what the value is for. Test: `typed-report-only-check.mjs`.

## 15. Part 1b, after S3-Release-QA #3107 and S3-Build-DataOps #3106 (added 16 Dec 2026, 09:35)
`s1966-part1b.patch` applies on Pilot #2271 at `fe32a5e48`. `typed-report-only-v2.sql` replaces the first count.

**Reader**
- The value's block now runs to the next heading of the **same or a higher level**. A lower heading, or a note right after a section, article or form, still belongs to it. Only page furniture (`main`, `aside`, `nav`, `header`, `footer`) ends it early.
- Anything hidden anywhere in the block stops direct proof, including a table's hidden header. Unquoted hiding styles are seen.
- A value whose own line and column print no year cannot stand beside another year.

**Functions: the shapes part 2 must use**
- `requested_fields` items name `evidence_id`, `provider_id`, **`course_id`, `target_year`** and `fields`.
- `typed_job_outcomes_v1(intended, results, live)`: **`live` is now a list**, one set of live values for each target, each naming its evidence, provider, course and year. One page serving several courses is judged once for each course.
- `live` also needs `evidence_roles` and `fee_bases`: the ones the platform accepts. Equal values alone are not enough.
- **`go` is a list of `{ordinal, value, write_only}`.** A writer takes `write_only` by its ordinal. Never match by value: two periods can start on one day.
- `held` lists every refused value and record, also beside one that may go on.
- No typed list, or a damaged one, is `not_read`, never "none on the page".

## 16. Part 1c, after S3-Build-DataOps #3141 and S3-Release-QA #3145 (added 16 Dec 2026, 10:34)
`s1966-part1c.patch` applies on Pilot #2271 at `9754e3ca8`.

**Functions: the shapes part 2 must use**
- `requested_fields` items name `job_id`, `evidence_id`, `variant`, `provider_id`, `course_id`, `target_year` and `fields`. Results carry the same `job_id` and `variant`, and `typed_job_outcomes_v1` returns both.
- A result from another job or variant does not answer the item: it is `no_callback`.
- A damaged member in the typed list is `typed_record_damaged` (not read), never "none on the page".
- An item whose `fields` is missing or malformed gives one recorded gap, `fields_not_named`.
- The gate compares the reading's campus with the typed record's campus.

**Reader**
- A date that shares its line or column with another year is not direct proof (`(year)`), unless that year belongs to another whole date.
- Hiding is read as a browser reads it: encoded letters and style comments are decoded first. A closed `details` or `dialog` is hidden; an open one is not.
- **New fifth rule key, `all.note_patterns`** (entries `note=words`, shipped with no value): words elsewhere on a page that turn its values round, such as a correction or a superseded notice. They are words, so they are configuration and not code. A page that prints one is `(note)`. **With no list nothing is direct proof** (`(note_rule)`).

## 17. Part 1d: first-year fees (added 16 Dec 2026, 10:49)
`s1966-part1d.patch` applies on top of part 1c. No new rule key and no migration change.
- A first-year fee is never direct proof of an annual one, and the reverse, even when a university's annual wording includes "first year".
- **A university's lists must name `first_year`**, as a basis (`fees.period_patterns`: `first_year=…`) or as a fee meaning (`fees.fee_role_patterns`: `first_year=…`, which holds the fee). Without it no fee is direct proof (`(first_year_rule)`). S2-Fee's v3.1 lists already name it.
- **Part 2:** leave `first_year` out of the accepted `fee_bases` until the writer keeps it as its own basis.

## 18. Part 1e: the platform's first-year wording (added 16 Dec 2026, 11:30)
`s1966-part1e.patch` applies on top of parts 1c and 1d. It replaces the second and third points of section 17.
- `typed_settings_v1` also sends `first_year_patterns`: the `first_year=` entries of the **platform-wide** `fees.period_patterns` row. They are read beside a university's own lists, and no university list can replace or narrow them.
- A line that the platform wording calls first-year and a university's list calls annual has two bases, so it is not direct proof of either.
- **With no platform wording no fee is direct proof** (`(first_year_rule)`), whatever a university's lists name. Intakes are not affected.
- No new rule key and no value is shipped. Setting the row is configuration, after release and with a reason.

## 19. Part 1f, after S3-Release-QA #3218 and S3-Build-DataOps #3215 (added 16 Dec 2026, 12:32)
`s1966-part1f.patch` applies on Pilot #2271 at `d9ca98401`. No new rule key.

**Reader**
- **Only elements a browser shows as ordinary text can give direct proof.** This is now a list of what is allowed, not of what is forbidden. Frames, canvases, objects, media players, raw-text boxes, struck-out text (`del`, `s`, `strike`, `line-through`) and a page's own element names are `(hidden)`.
- **The headings above a value count.** The nearest heading, when the line itself names the audience, and each higher one up to the page title must be explained by the lists. "Example only" or "2026 fees" over "International students" stops direct proof.
- First-year wording in any of those headings, or in the value's block, stops a fee that is not read as first-year (`(basis)`).
- Every kind of dash and space is read as a plain one. A character that prints nothing is `(hidden)` near a value, and is ignored when looking for notes.

**Functions**
- **Campus:** the reading's campus must equal the record's, or a spelling that the live values name in `campus_names`, for example `{"north campus": "North"}` (keys in lower case). Part 2 fills it from the platform's own campus spellings. "Northwest" and "South (not North)" no longer match North. Without `campus_names`, "North Campus" is held too.
- `requested_fields` that is not a list gives one recorded gap (`target_not_named`), never nothing.
- **Still for part 2:** one unique item for each target in a job; a retry is a new job. Two equal items are still counted once.

**Suggested `note_patterns`, replacing the first suggestion:**
`note=superseded|withdrawn|no longer (?:valid|current|apply)|correction|example only|not (?:yet )?(?:current|valid|final|confirmed)|(?:above|below|preceding|previous|following) (?:fees?|dates?|amounts?|values?|figures?|prices?|course)|(?:fees?|dates?|amounts?|values?|figures?|prices?) (?:above|below)`

## 20. Option A, the typed reader as a check: what part 2 needs (added 16 Dec 2026, 13:30)
**For the count only. Nothing is held, written or admitted because of it.**
1. At submit, for the universities and fields chosen for the count: send the result of `typed_settings_v1` with the job, and write `requested_fields`. A switch for each university and field turns the count on; it starts off.
2. Nothing at proof or admission. The existing proof and writer run unchanged.
3. Run `typed-check-count.sql` on those jobs: first the totals, then the sample of 60.

**Not needed for the count:** live values, `typed_job_outcomes_v1`, the gate, new ledger reasons, a second writer. They stay unused until a decision to let a hold stop a write.

**The lists come first.** A university without its own audience and meaning lists is never ready, and the settings say why.
