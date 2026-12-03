# GDAM field compatibility matrix (PC-20261129-GDAM-FULL-FIELD-EXPANSION)

S1-Build, 29 Nov 2026, under globalED PIM v7.0. First issue 23:25 AEDT. Revised 23:55 AEDT for the Platform Admin's 23:24 and 23:27 directions and Pilot s1388; 30 Nov 08:00 AEDT for the release of english, fee, intake and deadline and Pilot s1391 (course attributes). Read from the live database (`fxcwkweaxjtknorudmwp`).

## Purpose

GDAM (governed data admission) is the autonomous admission route for authorised producers. It is not an extra approval layer:

1. A producer submits candidates with quotes.
2. Each quote is proved on the platform's stored copy of the course page.
3. The field's existing writer admits the value when its own rules pass: identity, bound page, value in the quote, edition, applicability, manual locks and no overwrite.
4. Layer 4 receives only genuine exceptions and protected decisions.

This matrix covers every tracked field: the 24 fields in `pipeline.field_register` plus the 14 further fields in `pipeline.tracked_fields`, 38 in all. For each it names the existing writer and what GDAM may do with it.

## Route classes

| Class | Meaning |
|---|---|
| **A. Admitted through GDAM** | A proven candidate goes to the field's existing writer, which admits it or raises its own exception. |
| **A-held. Built, waiting for release** | The adapter is live and qualified in rehearsal. Candidates are received and kept until the Platform Admin releases the domain. Then they are admitted automatically. |
| **B. Adapter still to build** | An existing writer owns the field and can take GDAM input through a small typed adapter. |
| **C. Evidence only** | GDAM may supply a source page. The value stays with its existing owner (a pinned cascade or a binder). |
| **D. Protected** | A regulator-owned value or a protected decision (a person's approval). GDAM is refused. |
| **E. Derived** | Computed by the platform from other admitted values. There is nothing for a producer to submit. |

## Counts

| Set | A | A-held | B | C | D | E | Total |
|---|---|---|---|---|---|---|---|
| `field_register` | 1 | 4 | 8 | 8 | 3 | 0 | 24 |
| Further `tracked_fields` | 0 | 0 | 6 | 0 | 4 | 4 | 14 |
| **All tracked fields** | **1** | **4** | **14** | **8** | **7** | **4** | **38** |

The first issue gave wrong counts: 1 supported, 7 adapter, 6 evidence only and 3 protected. Those figures added to 17, not 24, because the course attribute and provider attribute rows each hold several fields.

## Matrix: field register (24)

| Field | Existing writer | Class | GDAM domain and state |
|---|---|---|---|
| `academic_entry` | Structured intake proposal, then the AER machine rules (`aer_machine_admit_v1`, partial rule s983) | A | `aer`, live. From s1388 a proven submission is the whole read unless the producer states `complete: false`. |
| `english` | `security.elr_det_record_v1` | A-held | `english`. Extractor `gdam-<producer>-<item>`. The writer's gates apply: bound read page, identity for English, value in the quote, minimum words, agreement, no overwrite, `english` locks, audit sample to Layer 4. |
| `provider_tuition` | `security.fid_det_record_v1` | A-held | `fee`: international provider tuition only. The amount and fee year must be printed in the quote. The writer applies country currency, annual basis, fee year, tuition identity, `tuition` lock and no overwrite. Other bases go to Layer 4. |
| `intakes` | `security.fid_det_record_v1` | A-held | `intake`: the months, and the year if stated, must be printed in the quote. The writer applies `intakes` lock, no overwrite, past-year refusal and identity. |
| `deadline` | `security.fid_det_record_v1` | A-held | `deadline`: full date or rolling. The writer checks that the date and closing words form one clause, that it is tied to one active intake and inside that intake's window, plus lock and no overwrite. |
| `duration`, `delivery`, `international` (3) | `enrich_apply_v1` through `field_enrich_items` (one finished `gdam_intake` task per candidate) | A-held (s1391) | `course_attribute`: the value printed in its quote; only into an empty field, never over a manual lock. Qualified in rehearsal 46308076515; open after `PASTE-S1391-GDAM-ATTRIBUTE-DOMAINS.sql` and its release. |
| `level`, `field_of_study`, `campus` (3) | `enrich_apply_v1` (study level, field of study, course campus link) | A-held (s1393) | `course_attribute` with `field` level (ref.study_levels by code or name), field_of_study (ref.fields_of_study) or campus (exactly one of the provider's own campuses, by name or city); its words printed in the quote. Qualified in rehearsal 46312188313. Opens with course_attribute. |
| `campus_city` (1) | Derived from the linked campus | E | Follows the campus link. |
| `p_scholarships` | `scholarship_admit_from_provider_page_v1`, `scholarship_readmit_v1`, `scholarship_admission_withdraw_v1` | B | `scholarship`: proved today and held as `HELD:SCHOLARSHIP`. Next: adapter to the scholarship page candidates. |
| `description` | Pinned cascade, `enrich_course_text_record_v1` | C | Source page only. |
| `p_description` | `provider_description_machine_admit_v1` (pinned tiers) | C | Source page only. |
| `official_url` | `coverage_bind_v2` and the binding tick (s1363) | C | Candidate page as evidence; the binder decides. |
| `p_website`, `p_address`, `p_campuses`, `p_contact`, `p_logo` (5) | Register (Australia), coverage sweep, Enrich fields | C | Evidence page for the existing reader. These move to B after the course attributes. |
| `registered_tuition` | CRICOS register | D | Refused |
| `p_type`, `p_international` | Register and institution type rules (CRICOS, NZQA, IRCC DLI) | D | Refused |

## Matrix: further tracked fields (14)

| Field | Existing writer | Class | Note |
|---|---|---|---|
| `p_entry_matrix` | Entry-matrix readers, `aer_matrix_machine_admit_v1` | B | A provider-level AER candidate (scope `provider_minimum`); its adapter comes after the course attributes. |
| `v3_study_load` | `course_study_load_stage1_v1` (lane disabled) | B | After its own lane is live. |
| `v3_accreditations` | `provider_accreditation_apply_v1` (lane disabled) | B | After its own lane is live. |
| `s_award_value`, `s_close_date`, `s_course_links` | Scholarship lifecycle writers | B | Built with the scholarship adapter. |
| `s_published` | Scholarship publication decision | D | Activation authority stays with the Platform Admin. |
| `d_editions_published`, `v3_destination` | `destination_import_v1`, edition approval | D | Editions are published with approved terms by a person. |
| `p_registrations` | Regulator registers | D | Refused |
| `v3_grade_normalised`, `g_scale_conversions` | `entry_grade_normalise_v1` | E | Derived from admitted entry rows. |
| `v3_empty_reason` | `course_empty_reason_apply_v1` | E | Derived |
| `v3_campus_primary` | `campus_primary_apply_v1` | E | Derived from the registered address |

## Rules every adapter keeps

- **One route.** Each domain uses one adapter in the existing record step (`security.structured_intake_field_admit_v1`). There is no new writer, queue, job, scheduler or table.
- **Proof first.** A candidate is proved on the course's bound stored page: the course is active, the scope is the exact course, the course code is printed, and the value quote is on the bound page.
- **Writer gates unchanged.** The domain writer then applies its own gates: edition, country, audience, campus, currency, fee basis, manual locks, Layer 4, G3 and D11 stay with it.
- **Producer attribution.** Each candidate carries its own extractor (`gdam-<producer>-<item>`). Admissions are attributed to the producer, and the qualified deterministic readers' records stay separate.
- **Release after qualification.** Each domain is qualified on its own (positive and negative fixtures, rolled back) before it is released.

## Producer access (s1388)

The token is never written to GitHub, M3, Drive or a log.

1. **Once:** the Platform Admin runs the schema step `docs/paste/PASTE-S1388-GDAM-DOMAINS.sql` in the SQL editor. It widens the domain and status lists and changes no data.
2. **Once per producer:** the Platform Admin issues one capability for the producer's allocated providers in the SQL editor, so the token appears only on their screen. A package prefix is required. The s1386 issue example in the first issue of this document passed `NULL` for the package and is refused (`INVALID_INPUT: country and package`).

   ```sql
   select public.admin_data_intake_capability_issue_v3(
     's3-aer-chatgpt', 'AU',
     array['<provider_id_1>', '<provider_id_2>']::uuid[],   -- the RM1 allocated cohort, one country
     array['aer', 'english', 'fee', 'intake', 'deadline'],
     's3-aer-chatgpt.au', 48, 'S3 allocated cohort, governed data admission');
   ```

3. The Platform Admin installs the token once in the producer's connector (the `dot-intake` MCP URL `?cap=` or the `x-intake-capability` header).
4. **From then on the producer works alone:**
   - Each package is named `s3-aer-chatgpt.au.<batch>` and each call names its `provider_id`.
   - The producer's assistant calls `rotate_access` within 12 hours of expiry. It gets a new token once, and the old token overlaps for 2 hours.
   - The chain lasts up to 90 days from the first issue.
   - Revoking any capability of the chain stops all of it.
   - Window, overlap, life and provider limit are settings on Settings › Pipeline settings (Services & limits).

### Producer transport check (30 Nov 2026, PC-20261130-GDAM-UNBLOCK) — blocked, decision needed

Step 3 above assumed the producer's client can keep the capability as a secret and replace it on each rotation. The intended first producer, S3-AER-ChatGPT, runs in ChatGPT, and ChatGPT cannot do that:

- ChatGPT connectors support only OAuth, no authentication, or a mix of the two. A connector cannot send a custom header, so `x-intake-capability` cannot be used.
- The only other way is a `?cap=` connector address. That puts the token into the connector address itself, which Supabase and proxy request logs can record. Every rotation (`rotate_access`, at most 48 hours a capability) would also need a person to edit the address by hand. This breaks "never in a log" and "without Platform Admin intervention for every batch".
- dot-intake v0.6.0 itself works: `initialize`, `tools/list` and `rotate_access` behave as designed. The gap is the producer's transport, not the server.
- No capability was issued, no token left the SQL editor, and nothing was received. There is no first producer receipt yet.

**Options for the Platform Admin** (no new permission, scheduler or pipeline is built until one is chosen):

| Option | What it takes | Effect |
|---|---|---|
| 1 (recommended) | The producer works from a client that can hold a rotating secret and send a header (Claude Code, or a script with a secret store) | Works with the existing v3 capability and `rotate_access` unchanged |
| 2 | An OAuth 2.1 front for `dot-intake` (authorisation code with PKCE) that maps a signed-in producer to its v3 capability scope | Engineering and security release with Platform Admin approval; ChatGPT then works natively |
| 3 (not recommended) | A `?cap=` address in the ChatGPT connector, re-issued by hand within each 48-hour window | Token in the address and logs; manual work every rotation |

## Qualification evidence (rolled back, 29 Nov 2026: probe runs to 46263856579, release rehearsal 46263964070)

| Case | Result |
|---|---|
| English, 117024J, "IELTS 6.0 or equivalent" (existing row removed inside the rehearsal) | Admitted by `elr_det_record_v1` under the GDAM extractor |
| English, 114033K, course already holds an English row | Held: no overwrite |
| English, scope `provider_wide` | Held: `HELD:SCOPE` |
| Fee, WK2374, "$9,561 per year", 2027 | Admitted by `fid_det_record_v1` |
| Fee, wrong amount | Held: `HELD:VALUE_NOT_IN_QUOTE` |
| Fee, domestic audience | Refused at submission |
| Intake, WK2374, Feb and Jul 2027 | Admitted (2 intakes) |
| Deadline, 030053E, 13 Nov 2026 | Held by the writer: a deadline is already held |
| Unknown domain | Refused |
| New domain before the schema step | Refused with the schema-step reason |
| Before release | Received and not leased (0) |
| Duplicate resubmission | 7 duplicates |
| Multi-provider gate | Opens with 2 providers; a provider outside the scope gets `HELD:PROVIDER_OUT_OF_SCOPE` |
| Rotation | Too early refused; inside the window rotated (new 68-character token, old token 2 h overlap); a second rotation refused; the new token opens the gate; revoking the root stops the new token; no token in the audit |
| Catalogue ledger | GDAM admissions listed (3) |
| Side effects | No new Layer 4 item; locks unchanged |

The verifier step (quote on the stored copy) was qualified in s1386 and was simulated here with each fixture's own bound-page evidence. A positive deadline fixture is still to qualify. The deadline domain should be released only after one passes.

## OnDemand additions (3 Dec 2026, design only; AU OnDemand pilot, lessons 35 to 42)

These rules apply to the `fee` and `intake` domains whatever the producer (OnDemand engine, structured intake or the existing lanes). They add no writer, queue, job or table to this matrix. The settings live on the university's adapter (`pipeline.uni_adapters`; `docs/platform/ondemand/ONDEMAND-ENGINE-DESIGN.md` §4).

| Field or rule | Existing writer | GDAM domain and what admission does | State |
|---|---|---|---|
| Fee period (`provider_tuition`) | `security.fid_det_record_v1` (fee schedules: `svc_fee_schedule_apply` through `fee-schedule-etl`) | `fee`: the mapping records the period the list states (per session or semester, per year, per course). Annual conversion uses the course length: 1 year or longer = 2 sessions; a half-year course's one session is the whole-course fee (basis total). A course with no recorded length is skipped and counted, never guessed. A first-year fee on a course under 1 year is a whole-course fee. | Design; needs the period on the adapter and a writer check |
| Fee-list identity (CRICOS row) | Same | `fee`: a row of an official fee list matched by the course's CRICOS code carries its own identity proof (DW-19.N1 proof by source authority). The gate accepts that proof for the fee, even when the bound page is recorded as `exact_title`. The page's identity record is not changed by admission; changing it stays a Platform Admin step. Title-only matches are held for review. | Design; needs the DW-19.N1 gate change (Platform Admin decision on identity correction) |
| VET rows in university fee lists | Same | `fee`: certificate and diploma rows (VET) in a university's list are skipped and counted; they belong to the VET lane. | Design |
| Calendar step (`intakes`) | `security.fid_det_record_v1`; calendar dates from the approved calendar (`intake_dates_plan_v3` / `intake_dates_apply_v1`) | `intake`: a month or session on the page ("February", "Autumn Session 2027", "Semester 1") picks the period; the university's approved calendar for that year gives the start date, with the calendar's quote. A day is never inferred from a month alone. | Existing for universities with an approved calendar; per-university calendar settings are design |
| Admission side effects | All writers | Releasing a value never closes a Layer 4 item it did not decide; an item closes only when its own value goes live or on a reviewer decision. | Rule |
| Consumer read-back | Website API / Zoho API | A NOT_FOUND for a course outside the published set is recorded as "not published", separate from "admitted but not showing". | Rule |

## Exact next actions

1. The Platform Admin runs `PASTE-S1388-GDAM-DOMAINS.sql`, then releases `english`, `fee` and `intake` on Settings (`structured_intake.released_domains`), with this qualification as the reason. `deadline` follows after its positive fixture.
2. The Platform Admin issues the S3 capability for the RM1 cohort (example above) and installs the token in S3's connector.
3. S1-Build verifies S3's first package end to end: preview, receipt, proof, admission, Data Delivery and consumer readback.
4. S1-Build builds the course attribute adapter next (`field_enrich_items`), then scholarships, then provider attributes and `p_entry_matrix`.
