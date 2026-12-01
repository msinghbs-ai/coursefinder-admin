# StudySearch Portal: Mockup v3, counsellor UX and search design (Phase 1)

**Instructions:**
- PC-20261130-PORTAL-FEEDBACK-PLAN (SS-Programme-Control, 30 Nov 2026; [canonical](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7272912144)).
- PC-20261130-PORTAL-FEEDBACK-AUTHORISED (Platform Admin approval and lane rename, [canonical](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7273226163)).
**Lane:** S1-Portal-UX-Search (Claude). It was proposed as SS-Portal-UX-Search and renamed on approval. The lane owns the independent counsellor-facing Portal UI/UX and search **design**. It is separate from the S1/S2/S3 data channels.
**Prepared:** 30 Nov 2026, 19:39 to 20:02 AEDT, for the Platform Admin.
**Phase:** Phase 1 only: design and acceptance preparation.
- No Pilot code, migration, setting, data or production change has been made.
- No frozen API (G3) is touched.
- No new backend pipeline is proposed.
- No shared function changes owner.
- Phase 2 starts only when the Platform Admin authorises it.

**Mockup v3 canvas:** the same Design canvas as v1 and v2 ([link](https://claude.ai/artifact/FatN2jCVan4kqGWbsMsZfq)). The canvas has two pages:
- **v3 (this design):** opens by default.
- **v2 (kept unchanged):** for comparison.

**Annotated screenshots:** `screenshots/` beside this file (index in section 11).
**Regression fixtures:** `fixtures/feedback-8a-8b-regression.json`, version 3 (sections 9 and 18). It replaces versions 2 and 1.

---

## 0. Programme map

| Item | State at 30 Nov 2026 19:45 AEDT |
|---|---|
| Approved outcome | The Portal answers a counsellor's search honestly. Every hard constraint they typed is applied or shown as unmet. Alternatives are never presented as matches. Issues can be reported from where they are seen. Proposals carry the counsellor's branch branding and local time. |
| Live Portal (Pilot `portal/`, `studysearch-portal` Worker) | Release 1 and 2 screens live. Search is `catalogue.portal_course_search_v1`: s1153, hardened by s1181, latency s1211/s1212, cards s1222/s1271/s1275/s1279. Proposals are s1210. Reported issues: R1 backend s1281 and R3 Layer 4 view s1285 are live; R2 reporter UI is not built. |
| Design state | Mockup v2 (17 boards, 30 Nov 16:33) was reviewed by the Platform Admin. **v3** (this document) adds Feedback 8A/8B, branch, timezone, report an issue and the profile strip. |
| Gaps this design closes (Phase 2) | 8A.01, 8A.02, 8A.04, 8A.07; 8B PB, PC, PD-01, PE, PF-01 (filter part), PG-01 (filter part), PI, PJ-01. The FB-4A.6-02 reporter UI is extended to search, proposals and UI defects. |
| Not this lane | Data values (8A.03, 8A.05, 8A.06; 8B PD-02, PH-01, PH-02, PJ-02 and the data half of PF/PG) stay with their existing owners (section 8). Admin-side branch and branding configuration is SS-Portal-Admin-Config's design. Register status is SS-Feedback-Closure and S1-Data-Gaps. |
| Owners of shared objects (unchanged) | **S2-Build** (S2-Data-Gaps for s1275/s1279): search function, `portal_search` settings, cards function. **S1-Build:** R1 reported-issue RPCs, integration and release. **S1-API-Frontend-Delivery** (S2-Build as Portal single writer, per s1278): Portal screens. **SS-Portal-Admin-Config:** Admin branch settings. |
| Dependencies and decisions | Section 10, D-PUX-1 to D-PUX-8. |
| Release gates (Phase 2) | Pre-flight, rolled-back live rehearsal and `live-dry-run` for each migration. G3 75/48 unchanged. Locks and cron unchanged. Fixtures in section 9 pass against live data. Authenticated live UAT at measured 1440 px and 412 px (AOM "Autonomous production UAT"). Platform Admin acceptance of v3. |

---

## 1. Short answer for the Platform Admin

1. **Search will stop "nearly" matching.** Today the Portal reads the place, level, country and budget from the words. Everything else becomes a "topic", which only ranks results or is ignored:
   - "July" and "Sep" are not read as intakes.
   - "2027" is not read as a fee year.
   - "1.5 years" is not read as a duration.
   - "University" is silently dropped.
   - "Sydne" (a typo) is not read as a city.

   The topic is also matched by meaning at 0.35 similarity, so a "Master of Data Science" search in Hobart can return other Hobart IT programmes as if they matched.

   In v3:
   - each of these becomes an explicit, removable **hard constraint**;
   - semantic (pgvector) search stays, but only to **rank** and to find **labelled alternatives**;
   - a course is an **exact match** only when it meets every constraint, checked against the value the card shows;
   - every alternative says exactly what it misses ("No July intake: Mar 2027, Nov 2027"; "2027 fee A$44,800, A$4,800 over budget"; "Not in Hobart").
2. **Honest empty states.** When nothing matches, the Portal says so in one sentence naming the constraints ("No Master of Data Science in Hobart under A$60,000 a year."). Alternatives sit in a separate, collapsed group the counsellor opens on purpose.
3. **Spelling and aliases help find the words, never loosen the filter.**
   - "Sydne" becomes Sydney, shown as "Sydney (you typed Sydne)" with Undo.
   - "uni" becomes university; "Sep" becomes September; "JCU" becomes James Cook University.
   - An unclear word is asked about ("Did you mean Sydney or Sydenham?"). It is never guessed silently.
4. **Report an issue** is on every result card, the results header, each course detail value, each proposal course and the proposal itself.
   - It asks what kind of problem it is: data, search result, screen or layout, proposal or PDF.
   - A screen problem can carry a screenshot.
   - **My reports** shows the status of each report.
   - Data reports go through the existing R1 route into Layer 4; nothing new is built for them.
5. **Branch, local time and country quick-select.** The header shows the counsellor's active branch (for example Kathmandu, Nepal). It sets:
   - the local time and timezone label;
   - the student-country quick-select order (branch country first, then the configured priority countries, then Show all);
   - the proposal's branch header and footer.

   Intakes always list in date order (Mar 2027, Jul 2027, Nov 2027).
6. **The student profile is now a compact strip, not a side bar.** It opens in a drawer on desktop and a bottom sheet on phone. Everything else from v2 is preserved:
   - Study Square branding;
   - optional profile;
   - General and Personalised proposals;
   - both PDF templates.

---

## 2. Sources read (30 Nov 2026)

| Source | What it gave |
|---|---|
| Programme Control instruction PC-20261130-PORTAL-FEEDBACK-PLAN | Lane scope, boundaries, sibling lanes |
| `docs/platform/AGENT-OPERATING-MODEL.md` v1.28 | Handover convention, autonomous production UAT, measured viewport rule |
| M3 `00 — Chats operating protocol` | One permanent M3 doc per chat; Drive is a mirror; repo is design authority (PC-20261129-REPO-DESIGN-AUTHORITY) |
| Feedback register "StudySearch Portal — Feedback 3–6 \| Fix & Acceptance Register" (review date 30 Nov 2026) | 8A (7 rows), 8B (12 rows), FB-4A.6-02 and FB-8A.01 stable IDs, owners, priorities |
| Feedback 8A and 8B source documents (Drive `Feedback`) | Exact prompts A to J and reporter comments |
| Mockup v2 design document and canvas version `1796016796-2c93` | What must be preserved |
| Pilot `portal/src` at `b485877` (30 Nov 2026 08:03 UTC) | Live screens: `Courses.jsx`, `Shell.jsx`, `Dashboard.jsx`, `lib/format.js`, `lib/markets.js`, `lib/proposals.js`, `lib/roles.js` |
| Pilot migrations s1153, s1181, s1211, s1212, s1222, s1275, s1279, s1210, s1281 | The search, card, fee, proposal and reported-issue contracts as built |
| `docs/platform/STUDYSEARCH-PORTAL-BUILD-DOCUMENT.md`, `2026-11-25-studysearch-portal-design-decisions-and-plan.md`, `2026-11-26-reported-issues-r1-backend-contract.md`, `2026-11-26-reported-data-issues-ui-mockups.md` | Ownership, decisions, R1/R2/R3 |

Live production was **not** queried in this lane. Phase 1 holds no read-only SQL approval, and the Platform Admin's 19 Nov rule routes every read through the non-interactive live-dry-run workflow. The fixture oracles in section 9 are written so the owner can run them there in Phase 2.

---

## 3. Root causes found in the live code

Each row is the **reason** a reported prompt behaves as it does. Every row is traced to the s1181 body as amended by s1211 and s1212; its filter logic is unchanged since s1181.

| # | Behaviour | Where | Effect on feedback |
|---|---|---|---|
| RC-1 | Only country, state, campus city, study level and budget are parsed as filters. Everything else left in the text becomes the **topic**. | `catalogue.portal_course_search_v1`, stage 1 | Intake month, fee year, duration and institution type are never filters (PB, PD, PF, PG, PJ) |
| RC-2 | `university`, `universities`, `uni`, `college`, `online`, `campus` and similar are **stop words** removed from the topic | topic clean-up regexp | "in University" is silently discarded (PB) |
| RC-3 | The topic matches when at least half its words appear in the course text, **or** the meaning similarity is at least `portal_search.topic_min_similarity` (0.35) | `portal_search_topic` | "Master of Data Science Hobart" counts related IT and analytics courses as exact (PE); "Data Science 2027 years" needs only 2 of 4 words (PD) |
| RC-4 | Near misses and relaxations are produced **only when fewer than `relax_min_matches` (3)** courses match, and only for budget and city | relaxation block | Courses over budget are listed under the zero-result message (PC). Other unmet constraints are never explained. Above 3 matches nothing is said about what was not applied. |
| RC-5 | The budget is checked against `search.course_documents.provider_annual_tuition_amount`. The card shows `portal.primary_fee_v1` (current year first). | budget filter vs `portal_course_cards_v1` | The fee year checked can differ from the fee year shown, so an "exact" card can show a fee over the budget, or the reverse. No fee year can be requested (PD). |
| RC-6 | A city word must equal a live campus city after folding; no edit distance | city loop | "Sydne" is not a city and becomes a topic word (8A.07) |
| RC-7 | The default order is meaning plus word fusion, then title | `portal_search_rank` | Social Work: Master before Bachelor, fees unordered (PI) |
| RC-8 | The card shows only `next_intake` (one row). The detail lists intakes as stored, with no month order applied on the screen. | `portal_course_cards_v1`, `CourseDetails.jsx` | Intakes are not in ascending order (8A.04); a requested month is not shown (PG) |
| RC-9 | Every time on the Portal is formatted in `Australia/Melbourne` | `lib/format.js`, `lib/roles.js`, `lib/proposals.js`, `Dashboard.jsx` | A Nepal counsellor sees Australian time with no label (8A.01) |
| RC-10 | The student-country list order is the `portal.priority_source_countries` setting (`["IN","NP"]`). No quick-select row follows the counsellor's own branch. | `lib/markets.js`, `MarketOptions` | Nepal is missing from the quick-select row (8A.02) |
| RC-11 | The reporter UI (R2) is not built. R1 accepts a course and field only: no search, proposal or UI context and no attachment. | s1281 | No in-Portal reporting (FB-4A.6-02) |

---

## 4. Search design: constraint-first, meaning-ranked

### 4.1 Principles

1. **pgvector stays.** Meaning vectors (`openai/text-embedding-3-small`, profile `portal-default`) are used to:
   - rank exact matches;
   - find related programmes as **labelled alternatives**.

   Meaning similarity alone never makes a course an exact match.
2. **Every recognised constraint is hard.**
   - An exact match satisfies all of them, each checked against the value the card displays.
   - The counsellor removes a constraint with its chip's ×. The search never loosens a constraint by itself.
3. **Unknown is not a match.** A course with no recorded fee, intake, duration or institution type can never be an exact match for a constraint on that field. It may appear as an alternative with "Fee not recorded" (or similar). "Not recorded" and "Not published" stay distinct, as decided on 25 Nov.
4. **Spelling and aliases resolve words to constraints; they never widen a constraint.** A correction is shown and can be undone. An ambiguous word is asked about and not applied.
5. **No course is implied to match when it does not.**
   - Alternatives live in a separate group with its own heading.
   - Each alternative carries one red "Does not meet" line per unmet constraint.
   - No exact-match styling is used on alternatives.
   - An alternative cannot be added to a proposal without the unmet line travelling with it.

### 4.2 Constraint vocabulary

Each constraint has a key, a label, the words it came from, a normalised value and a test. Vocabularies come from the live database (s930 dynamic-lookups rule); nothing is written into code.

| Key | Recognised from (examples) | Normalised value | Exact-match test | Source (live) |
|---|---|---|---|---|
| `programme` | "Master of Data Science", "Bachelor of Nursing", "Social Work", "Biotechnology" | discipline phrase (after level words are removed), with its recognised aliases | The course title (display or canonical) contains the phrase, or an alias of it, as whole words, after folding. Meaning similarity does **not** satisfy it. | course titles; programme alias list (G2, section 4.4) |
| `level` | bachelor, master, MBA, grad dip, diploma … (as s1181) | study level codes | `study_level_code` in the set | `search.course_documents` |
| `country` / `state` / `city` | as s1181, plus spelling tolerance | ISO codes / subdivision codes / folded city names plus ABS postcodes | as s1181 (campus city, provider city for campus-less courses, ABS urban-area postcodes) | `ref.countries`, `ref.subdivisions`, `catalogue.campuses`, `destination.abs_postcode_sua_shares` |
| `institution_type` | university, universities, uni, TAFE, college, institute, private provider | `ref.provider_types.code` set | the provider's `provider_type_id` is in the set. Unknown type: unmet ("Institution type not recorded"). | `ref.provider_types`, `catalogue.providers.provider_type_id` |
| `provider` | "UNSW", "JCU", "Notre Dame", "Monash" | provider ids | the course's provider is in the set | `catalogue.provider_aliases`, provider names |
| `budget` | under / below / max / up to / within … amount, k, currency symbol (as s1181) | amount, currency, basis `annual` | The **same** fee option the card shows has `basis = annual`, the same currency and amount ≤ budget. No currency conversion. No fee: unmet "Fee not recorded". Other currency: unmet "Fee in NZD". | `provider_tuition_options` via `portal.primary_fee_v1`, extended with a fee-year argument (section 4.3) |
| `fee_year` | a 4-digit year between the current Melbourne year − 1 and + `lookups.intake_years_ahead`, beside a budget word or the words fee, fees, tuition | year | The fee option used for `budget` is that year's. No fee for that year: unmet "No 2027 fee published". Without a budget, the card shows that year's fee and courses without it are unmet. | `provider_tuition_options[].fee_year` |
| `duration` | "1.5 years", "18 months", "78 weeks", "2 years", "one year"; with "only" or "exactly" it is equality, with "under" or "less than" it is ≤, with "at least" it is ≥ | months (weeks × 12/52 and semesters × 6, rounded to the nearest month) | Equality: the course's months equal the value. Range: within it. No duration: unmet "Duration not recorded". | `catalogue.courses.duration_value`, `duration_unit` |
| `intake_month` | January to December, Jan to Dec, Sep, Sept, plus aliases (G2) | months 1 to 12, optional year | The course has an active intake in that month (and year, if given) whose start date is today or later. With a city, the intake's campus (when recorded) must be in that city. None: unmet "No July intake (Mar 2027, Nov 2027)". No intakes recorded: unmet "Intake not recorded". | `catalogue.course_intakes` (`start_date`, `intake_year`, `intake_label`, `campus_id`, `status`) |
| `topic` | words left over after the constraints above (for example "affordable", "research") | words | **Ranking only, shown as a grey chip "Ranks by: …".** Not a filter. | — |

A word sequence becomes a `programme` when the query has a level word followed by "of" or "in" and a phrase ("Master of Data Science"), or a known discipline phrase ("Social Work", "Nursing", "Early Childhood Education", "Construction Management"). Anything not recognised stays a ranking `topic`. This keeps today's tolerance for loose wording while making a named programme binding.

**Decision D-PUX-1 (Platform Admin):** confirm that a named programme ("Master of Data Science") is a hard constraint matched on the course title and its aliases, not by meaning. Recommended: yes. This is what Feedback 8B PD and PE ask for, and meaning stays for ranking and alternatives.

### 4.3 Fee year and the value shown

`portal.primary_fee_v1` is the one-fee rule (current Melbourne year, else the nearest later year, else the latest). v3 extends it rather than duplicating it:
- an optional requested fee year: that year's annual fee, or nothing;
- the search tests the budget against the option the card displays;
- the card and the PDF label the fee year ("A$38,500 a year (2027 fee)").

S2-Build owns `portal.primary_fee_v1`. Section 7 has the change request.

### 4.4 Spelling tolerance and aliases (without weakening filters)

| Rule | Detail |
|---|---|
| Vocabulary | Only the live vocabularies above: campus and provider cities, subdivision names, country names, provider names and aliases (`catalogue.provider_aliases`), study-level words, month words, institution-type words, programme phrases and aliases. A typed word is never corrected towards a general English dictionary. |
| Distance | Damerau–Levenshtein distance ≤ 1 for words of 4 to 6 letters and ≤ 2 for 7 or more letters. Words of 3 letters or fewer are matched exactly or through the alias list only. Both limits are settings `portal_search.typo_max_distance_short` and `_long` (G2). |
| Uniqueness | A correction applies only when exactly one candidate sits at the best distance and the next-best is at least 1 further away. Otherwise the word becomes an **unresolved constraint**: the chip reads "Sydnee? Choose: Sydney · Sydenham · Remove". Exact results stay empty until it is resolved. Nothing is guessed. |
| Protected words | A word already in course titles (for example "nursing") is never corrected to a place. |
| Display | A corrected chip reads "Sydney (you typed Sydne)" with Undo. Undo returns the word to the topic, where it only ranks. |
| Aliases | Programme aliases ("IT" ↔ "information technology", "ECE" ↔ "early childhood education"), month aliases ("Sept" ↔ September), institution aliases ("uni" ↔ university) and provider aliases (`catalogue.provider_aliases`, for example "JCU"). Place names use only the official names and short codes already in `ref` and the campus table; no informal place nicknames are added. They live in one G2 alias list per kind, edited by the Platform Admin with a reason. Each alias maps to exactly one value; an alias never adds a second value to a constraint. |
| Implementation choice (S2-Build / S1-Build) | Either enable the Postgres `fuzzystrmatch` extension (`levenshtein_less_equal`, inexpensive and bounded) or compute bounded edit distance in PL/pgSQL over the small vocabulary (a few thousand names). `pg_trgm` is **not** installed (baseline schema). Enabling an extension is S1-Build's integration decision. |

### 4.5 Results: exact matches, alternatives and unmet constraints

**Reply shape.** The proposal below is additive. Keys already read by `Courses.jsx` keep their meaning, except that `exact` becomes stricter.

```jsonc
{
  "understood": [
    {"key":"programme","label":"Bachelor of Nursing","kind":"constraint","removable":true},
    {"key":"city","label":"Sydney","from":"Sydne","corrected":true,"kind":"constraint","removable":true},
    {"key":"budget","label":"Under A$40,000 a year","kind":"constraint","removable":true},
    {"key":"intake_month","label":"July intake","kind":"constraint","removable":true},
    {"key":"topic","label":"Ranks by: practical","kind":"ranking","removable":true}
  ],
  "unresolved": [ {"word":"sydnee","candidates":[{"key":"city","value":"sydney"},{"key":"city","value":"sydenham"}]} ],
  "exact": [ /* cards; each card gains "met": ["programme","city","budget","intake_month"] */ ],
  "exact_total": 7,
  "alternatives": [
    {"course": { /* card */ }, "unmet": [ {"key":"intake_month","text":"No July intake (Mar 2027, Nov 2027)"} ], "group":"intake_month"}
  ],
  "alternatives_total": 12,
  "alternative_groups": [ {"key":"intake_month","label":"Misses the July intake","count":9}, {"key":"budget","label":"Over budget","count":3} ],
  "statement": "7 Bachelor of Nursing courses in Sydney under A$40,000 a year with a July intake.",
  "sort": "level_fee", "sorts": ["best","level_fee","fee_asc","fee_desc","next_intake"],
  "ranking": "meaning"
}
```

**Rules**

1. **Alternatives are computed whatever the exact count.** An alternative is a course that misses at most `portal_search.alternative_max_unmet` constraints (G2, default 1). The `programme` constraint can be missed only by a programme that is close in meaning, in which case the unmet line reads "Related programme (not Master of Data Science)". The level and country constraints are never missed by an alternative.
2. **Groups.** Alternatives are grouped by what they miss, ordered by fewest unmet, then closeness: fee distance, nearest intake month, distance to the city (same state first).
3. **Display.**
   - Exact matches first, under a count sentence that names the constraints.
   - Alternatives in a separate section, **collapsed by default**: "Not exact matches: 12 courses miss one of your filters. Show". The `portal_search.alternatives_default` setting controls this (collapsed or expanded).
   - Each alternative card carries a red "Does not meet" line per unmet constraint. A green "Meets" line is not shown on alternatives.
   - A person may turn on **Exact matches only**, a per-person preference kept with the theme, which hides the alternatives section.
4. **Empty exact state.** One sentence names what was asked and that nothing meets all of it ("No Master of Data Science in Hobart under A$60,000 a year."). The removal choices follow, each with what it would show. This keeps s1153's relaxations, now for every constraint. Nothing changes until the counsellor chooses.
5. **No silent truncation.** "Showing 20 of 46 exact matches" with Show more (server paged), as today.
6. **Sorting.** The **Sort** control offers:
   - Best match;
   - Study level, then fee (lowest first);
   - Fee, lowest first;
   - Fee, highest first;
   - Next intake.

   **Decision D-PUX-2:** the default sort. Recommended: "Study level, then fee (lowest first)" when the query names no level (Feedback 8B PI), and "Best match" otherwise. Stored as `portal_search.default_sort` (G2).
7. **Intakes.** Every intake list (card, detail, comparison, proposal, PDF) is in date order with the year: "Mar 2027, Jul 2027, Nov 2027". A month-only intake with no year sorts at its next occurrence after today, in the viewer's timezone.

### 4.6 Proposal handling of alternatives

- An exact match is added to a proposal as today.
- An alternative is added with its unmet lines recorded in the course snapshot (for example "Above the stated budget (2027 fee A$44,800)"). The proposal editor and both PDF templates show the line under the course, in plain words.
- In a General proposal the budget line reads "Above the A$40,000 budget used for this search". In a Personalised proposal it reads "Above the student's budget".

---

## 5. Counsellor context: branch, local time and country quick-select

**Admin side (owner SS-Portal-Admin-Config):** branches, their country, city and IANA timezone, authorised counsellor memberships, and versioned proposal branding defaults are designed by that lane in the existing Admin UI. This lane needs only the read below. The Admin design and data model are theirs.

**Portal read requested** (proposed name `public.portal_context_v2`, or additive keys on the existing context read; naming is the owner's):

```jsonc
{
  "branches": [ {"id":"…","name":"Study Square Kathmandu","country_code":"NP","city":"Kathmandu","timezone":"Asia/Kathmandu","is_default":true} ],
  "active_branch_id": "…",
  "quick_select_countries": ["NP","IN","BD","LK"],   // branch country first, then portal.priority_source_countries, de-duplicated
  "branding": {"version":"KTM-2026-11-30-1","header_office_line":"…","footer_lines":["…"],"contact_fields":["name","email","phone"]}
}
```

| Element | Behaviour |
|---|---|
| Active branch | A header chip: "Branch: Kathmandu, Nepal ▾".<br>- A counsellor in one branch sees a fixed chip.<br>- A counsellor in several branches can switch; the choice is kept per person.<br>- A new proposal records its branch. |
| Local time | Every timestamp (greeting, "saved 5 minutes ago", proposal "Prepared", My reports) is shown in the active branch's IANA timezone with its label, for example "Mon 30 Nov 2026, 2:39 pm NPT (Kathmandu)".<br>- With no branch, the browser's timezone is used and labelled.<br>- **Dates without a time are never shifted** (intake start dates, deadlines given as a date): they show as stored.<br>- A provider deadline with a time is shown in the provider's own time, then the branch time. |
| Country quick-select | The student-country row of the profile strip, Entry Requirements and Course details shows chips in the order of `quick_select_countries` (setting-driven: branch country, then `portal.priority_source_countries`), then **Show all**. No country is written into code. This fixes 8A.02 and keeps the s1222 setting. |
| Branding in proposals | The editor shows a live **header and footer preview** for the active branch: office line, counsellor contact, page numbers and disclaimer. The brand bars (red #CC2034, charcoal #484445) are fixed. Branding is saved as a **snapshot** on each proposal version, so an old PDF prints as it was. |

**Decision D-PUX-3:** contact fields printed in the footer. Recommended: counsellor name and email always; phone from the branch (not the counsellor's mobile) unless the counsellor opts in. This closes the v2 open point "Counsellor contact".

---

## 6. Screens (Mockup v3)

All boards use the Study Square theme and logo (v2), sample data marked "Sample data", the optional profile and both proposal modes.

| Board | Screen | What v3 shows |
|---|---|---|
| V3-1 | Courses, desktop, Prompt F with a typo ("Bachelor of Nursing Sydne under 40k July") | Branch chip and local time; compact profile strip (no profile); constraint chips including the corrected city; count sentence; Sort; exact cards with intakes in order and "Meets" lines; collapsed alternatives with unmet lines; Report on each card and on the results header |
| V3-2 | Courses, desktop, zero exact (Prompt E: Master of Data Science Hobart under 60,000) | Honest empty statement; removal choices with counts; alternatives expanded and grouped ("Same programme, outside Hobart" / "Related programme in Hobart") |
| V3-3 | Courses, desktop, personalised, Prompt D (fee year and duration) with an unresolved word | Profile strip with student chips; fee-year and duration chips; unresolved-word chooser; an alternative with "No 2027 fee published" |
| V3-4 | Courses at 412 px, Prompt F | Same content stacked; chips scroll; profile strip as a single row; alternatives collapsed |
| V3-5 | Student profile sheet at 412 px | Bottom sheet with the country quick-select (Nepal first for the Kathmandu branch), optional fields, Remove profile |
| V3-6 | Course details drawer, desktop | Intakes in date order with year; fee with year; "Report a problem with this value" beside each value |
| V3-7 | Report an issue, desktop | Structured choice (data, search result, screen or layout, proposal or PDF); context captured automatically; field, shown value and expected value; screenshot for screen problems; privacy note |
| V3-8 | Report an issue at 412 px | Same as a bottom sheet, with screenshot attached |
| V3-9 | My reports, desktop | Status tabs and stages (Received, Investigating, Needs your input, Awaiting check, Fixed, Not changed); unread marker; acknowledge |
| V3-10 | Edit proposal, General | Branch header and footer preview; branding version; template thumbnails; an alternative with its unmet line |
| V3-11 | Edit proposal, Personalised | Profile strip attached; the same preview; disclaimer variant |
| V3-12 | Edit proposal at 412 px | Stacked editor; Preview PDF |
| V3-13 to V3-16 | Template A (landscape) and Template B (portrait), page 1, General and Personalised | Branch office line in the header; branch-time "Prepared"; fee year; intakes in order; unmet line on an alternative; standard disclaimer; counsellor and branch footer with page numbers |

The v2 boards stay on the canvas's **v2** page unchanged.

---

## 7. Report an issue (extends FB-4A.6-02; reuses R1)

### 7.1 Entry points

| Where | Control | Context captured automatically |
|---|---|---|
| Search result card | "⚑ Report" (in the card actions) | query text, understood constraints, sort, result position, exact or alternative, course id, card values shown |
| Results header | "Results don't look right? Report" | query, constraints, counts, first 20 course ids |
| Course details | "Report a problem with this value" beside each value (fee, intakes, English, academic entry, campus, link) | course id, field code, displayed value, audience, year |
| Proposal (each course row, and the whole proposal) | "Report" | proposal id and version, course id, snapshot values, template |
| Anywhere (help menu) | "Report a screen problem" | route, measured viewport width and height, device pixel ratio, browser, Portal version |

### 7.2 The form

1. **What kind of problem?** (required, one choice):
   - Data is wrong or missing;
   - Search result is wrong;
   - Screen or layout problem;
   - Proposal or PDF problem.
2. **Data:** field (pre-filled when opened from a value), "What the Portal shows" (pre-filled), "What it should be" (optional), official page link (optional).
3. **Search result:** "What did you expect?" (for example "Only July intakes").
4. **Screen problem:**
   - a **screenshot** (paste or choose a PNG or JPEG; size limit from a setting);
   - "What went wrong?".
5. **Proposal or PDF:** "What went wrong?" and an optional screenshot.
6. **Privacy line:** "Do not include student names, passport or contact details. Screenshots are kept only for investigating this report."
7. **Submit** returns "Report sent. You can follow it in My reports" with the reference.

### 7.3 My reports

- **Tabs:** Active, Needs your input, Resolved, History.
- **Stages:** Received → Investigating → (Needs your input) → Awaiting check → Fixed / Not changed. These are R1's stages: `received`, `investigating`, `awaiting_input`, `awaiting_verification`, `fixed`, `not_changed`.
- **Unread** marker; Acknowledge and Archive on resolved reports (R1 `report_ack_v1`).
- A **Fixed** data report shows the value now served (R1 `served_value`). A screen problem shows the Portal version that fixed it.

### 7.4 Backend: what is reused, what is requested

| Need | Reuse | Request (owner) |
|---|---|---|
| Data issue submit, inbox, detail, acknowledge, Layer 4 triage, verification | R1 `counsellor_feedback_submit_v1` (`origin: "portal"`, `field_code`, `displayed_value`, `audience`, `year`, `idempotency_key`), `report_summary_v1`, `report_inbox_v1`, `report_detail_v1`, `report_ack_v1`; R3 Layer 4 view | none |
| Kinds beyond data (search, screen, proposal) | `issue_categories[]` exists | **S1-Build:** confirm category codes `search_result`, `ui_defect`, `proposal_pdf`; route `ui_defect` and `search_result` to an engineering triage view rather than the Layer 4 data inbox; Fixed for these closes on an operator note plus a Portal version, not on the consumer read-back |
| Context snapshot (query, constraints, proposal, viewport) | `displayed_snapshot` (jsonb) exists | **S1-Build:** confirm `displayed_snapshot` holds the context object in section 7.1, size-capped by a setting |
| Screenshot attachment | none | **S1-Build:** a private Storage bucket (for example `report-attachments`), an upload RPC returning a reference stored on the report, file type and size limits as settings, retention matching proposals (12 months) or shorter, and access for the reporter, Curator and above only. No public URL. |
| Portal access | R1 already allows Counsellor (rank 2) and above | Viewer (rank 1) reporting is **Decision D-PUX-4**. Recommended: allow Viewers to report screen problems only. |

This aligns with SS-Portal-Admin-Config's "safe structured data-gap reporting using the existing Reported data issues route": the same R1 route, one store and no second register.

---

## 8. Ownership and coordination (no duplicate writers)

| Shared object | Owner | This lane's ask |
|---|---|---|
| `catalogue.portal_course_search_v1`, `public.portal_course_search_v1`, `portal_search` settings | S2-Build | Change request CR-S1 to CR-S6 below. Recommended as a new `public.portal_course_search_v2` with the v1 entry kept for rollback (**D-PUX-5**). |
| `catalogue.portal_course_cards_v1` (intakes, fee, place), `portal.primary_fee_v1` | S2-Build (s1279 last amended by S2-Data-Gaps) | CR-C1: an `intakes[]` array in date order with year and campus city, keeping `next_intake`. CR-C2: a fee-year argument and the fee year on the card. |
| R1 reported-issue RPCs, Storage | S1-Build; backend design by S1-Portal-Admin-Config (their S8, S9) | None from this lane (CR-R1 to CR-R3 withdrawn; section 17) |
| R2 reporter UI in the Portal | S1-API-Frontend-Delivery, with S2-Build as Portal single writer (s1278) | Build to sections 6 and 7 |
| Branch, membership, timezone, branding versions (Admin) | SS-Portal-Admin-Config (design), S1-Build (integration) | The read in section 5 |
| Feedback register rows and status | SS-Feedback-Closure / S1-Data-Gaps | Mapping in section 9.3; this lane does not write the register |
| Data values behind 8A.03, 8A.05, 8A.06, 8B PD-02, PF/PG data, PH-01, PH-02, PJ-02 | S1-Data-Gaps, S1-RM-Design, S1-ELR, S2-AER / S1-AER-Claude, intake owners | None. The fixtures record expected states so their fixes show in the Portal with no screen change. |
| Portal screens (`portal/src`) | S1-API-Frontend-Delivery / S2-Build | Phase 2 work packages WP-UI-1 to WP-UI-5 |

**Change requests to S2-Build (search):**
- **CR-S1:** parse `institution_type`, `fee_year`, `duration`, `intake_month` (with year) and `provider` aliases as constraints; remove `university`, `uni` and `college` from the topic stop words once `institution_type` reads them.
- **CR-S2:** `programme` as a hard constraint matched on title and aliases; meaning only ranks and finds related alternatives.
- **CR-S3:** test the budget against the displayed fee option (with fee year), same currency, no conversion.
- **CR-S4:** compute alternatives at every exact count, with `unmet[]` per course and groups.
- **CR-S5:** bounded spelling tolerance and `unresolved[]` (section 4.4).
- **CR-S6:** server-side sorts and the `default_sort` setting.

All are new settings (G2) and additive reply keys. There is no new job (G1), no consumer API change (G3), no AI call beyond today's query embedding, and spend stays at US$0.

---

## 9. Regression fixtures for Feedback 8B

### 9.1 What the fixture file holds

`fixtures/feedback-8a-8b-regression.json` (version 2) holds one case per 8B prompt (A to J) and two 8A spelling cases. Each case has:
- the **exact prompt text** as the reporter typed it;
- the expected **understood constraints** (exact keys and normalised values; deterministic, needing no data);
- the **invariants** every reply must satisfy, whatever the data. Every exact card meets every constraint; no alternative is in `exact`; each alternative has at least one `unmet` line; the statement names the constraints; intakes are in date order; and so on;
- the **expected statement** for the empty and non-empty states;
- an **oracle**: a read-only SQL query that returns the exact set of course ids that must be the exact matches today. The owner runs it in the live-dry-run workflow beside the search in the same rolled-back transaction, and the two sets must be equal. This keeps the fixture exact as data admits, without baking today's course ids into a test that would go stale;
- the register rows it closes.

### 9.2 How the owner uses them (Phase 2)

1. Copy the file byte for byte to Pilot `tests/fixtures/portal/feedback-8a-8b-regression.json`, with a new spec (number from the central claim register) that:
   - checks every `expect.understood` deterministically against the parser (no data);
   - runs each case and its oracle in the live rehearsal and compares the sets;
   - checks the invariants on each reply.
2. The fixture's md5 is recorded in the spec and here (section 9.4), so a change is deliberate.

### 9.3 Register mapping

| Prompt | Register rows | Delivery surface | Closed by |
|---|---|---|---|
| A | none (reported OK) | Pilot UI/UX | Positive control: must stay correct |
| B | FB-8B.PB-01 | Both | CR-S1 (`institution_type`) |
| C | FB-8B.PC-01 | Pilot UI/UX | CR-S4 (alternatives separated, collapsed, labelled) |
| D | FB-8B.PD-01 (UI), FB-8B.PD-02 (data) | Pilot UI/UX; data | CR-S1, CR-S3; the data owner supplies 2027 fees |
| E | FB-8B.PE-01 | Both | CR-S2, CR-S4 |
| F | FB-8B.PF-01 | Both | CR-S1 (`intake_month` at campus level); intake owner for data |
| G | FB-8B.PG-01 | Both | CR-S1; intake owner for data |
| H | FB-8B.PH-01, FB-8B.PH-02 | Data | Data owners. The fixture asserts the Portal shows "Intake not recorded" or "Fee not recorded" and never a guess. |
| I | FB-8B.PI-01 | Pilot UI/UX | CR-S6 |
| J | FB-8B.PJ-01 (UI), FB-8B.PJ-02 (data) | Pilot UI/UX; data | CR-S1, CR-S4 statement; intake owner for UNDA and JCU |
| 8A spelling | FB-8A.07 | Pilot UI/UX | CR-S5 |

### 9.4 Fixture checksum

`fixtures/feedback-8a-8b-regression.json` version 5: md5 `96c4a6cef0946db026e1d287de3f52f6` (also in `fixtures/MD5SUMS`). v5 corrects U-8A01/U-8A01b: their `date` now reads "30 Nov 2026" with a separate `weekday_line` "Monday 30 November 2026", the formats the Portal uses (S1-Feedback-Closure reported the mismatch at 05:53, 1 Dec). Version 4 (md5 `aff34d945ac5b086bfba4a928e851a34`) is superseded. It adds the S6c and S7c units and the A1–A16 / N55–N66 acceptance map (section 19). Version 3 (md5 `719a5fc8e878d7eb2913d5fb10183a91`, Admin #1453) is superseded. Version 1 (md5 `fed89dbdd40c5556e643ffaa2475f0aa`, Admin #1444) is superseded and stays in Git history. Every oracle SQL parses with the Postgres parser (pglast, 30 Nov 2026). They have not been run against live data in Phase 1.

---

## 10. Decisions (recorded 30 Nov 2026, PC-20261130-PORTAL-PHASE2A-AUTHORISED)

The Platform Admin decided all eight on 30 Nov 2026 ([canonical](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7274365923)). They are not asked again.

| ID | Decision | What it means for the build |
|---|---|---|
| D-PUX-1 | **Approved.** A named programme is a hard constraint, matched on the course title and its recognised aliases. | Meaning similarity alone never makes an exact match; it ranks and finds labelled alternatives (CR-S2). |
| D-PUX-2 | **Approved.** With no level typed, the default sort is study level, then annual tuition from lowest. When a level is typed, the default is Best match. | `reply.sort` is `level_fee` or `best`; the Sort control offers every order (CR-S6). |
| D-PUX-3 | **Confirmed by the Platform Admin, 1 Dec 2026 22:13 AEDT (via Gemini Coordination): counsellor name and email always, plus the branch phone.** Earlier: covered by S1-Portal-Admin-Config D9. | The PDF footer shows the counsellor's name and email, and the branch phone. No mobile. D9's title, work phone and office are not in the footer unless the Platform Admin adds them back. |
| D-PUX-4 | **Approved as design policy only.** Viewers may send every report kind. | Not active until reporting (S8) is released on its own. No extra record, branch, proposal, student or Admin access. Context is least-privilege; a Viewer sees only their own reports. Permission and negative tests N-V1 to N-V8 are in the fixture file. R1 is not activated and no permission is widened now. |
| D-PUX-5 | **Approved.** A versioned `public.portal_course_search_v2`, with v1 kept for rollback. | The v1 body is untouched. A setting chooses which version the Portal calls (section 18.4). |
| D-PUX-6 | **Approved.** Alternatives are always separately labelled and collapsed, and are never exact. | They are computed whatever the exact count (CR-S4). |
| D-PUX-7 | **Delegated to engineering** (S2-Build with S1-Build). | No unapproved extension, permission or spend. Bounded edit distance in PL/pgSQL needs no extension; `fuzzystrmatch` only if S1-Build approves it within existing authority. |
| D-PUX-8 | **Partial Phase 2 approved.** S1-Build runs the S0 read-only preflight first. Then S2-Build, the existing Portal single writer, builds S6a, S7a and the Feedback 8A/8B search corrections only. | Everything else stays held: branch S1, S2a, S2b and S3; branding S4 and S5; branch localisation S6b and S7b; reporting S8, S9 and S10; profile strip; proposal changes. |

## 11. Annotated screenshots

Captured locally with headless Chrome from the v3 boards, sample data only:
- **Desktop:** window 1440 × 900 CSS px, full-page capture.
- **Phone:** window 412 × 915 CSS px, device pixel ratio 2, full-page capture.

The width, height and device pixel ratio were **measured on the page** after each resize (`window.innerWidth`, `document.documentElement.clientWidth`, `devicePixelRatio`) and recorded in `screenshots/MEASUREMENTS.json`. Numbered boxes mark the points in the legend of each image (`screenshots/LEGEND.md`).

These are **mockup** screenshots. Production acceptance remains authenticated live UAT on the deployed Portal (AOM v1.28).

| File | Board | Measured width × DPR | Horizontal overflow |
|---|---|---|---|
| `V3-01-CoursesExact.png` | Courses, Prompt F with a typo | 1440 × 1 | none |
| `V3-02-CoursesNoExact.png` | Courses, Prompt E, no exact match | 1440 × 1 | none |
| `V3-03-CoursesPersonalised.png` | Courses, personalised, Prompt D | 1440 × 1 | none |
| `V3-03b-CoursesUnresolved.png` | Unclear place asked about | 1440 × 1 | none |
| `V3-03c-ProfileDrawer.png` | Student profile drawer | 1440 × 1 | none |
| `V3-04-CoursesMobile.png` | Courses at 412 px | 412 × 2 | none |
| `V3-05-ProfileSheetMobile.png` | Profile sheet at 412 px | 412 × 2 | none |
| `V3-06-CourseDetails.png` | Course details drawer | 1440 × 1 | none |
| `V3-07-ReportIssue.png` | Report an issue | 1440 × 1 | none |
| `V3-08-ReportIssueMobile.png` | Report a screen problem at 412 px | 412 × 2 | none |
| `V3-09-MyReports.png` | My reports | 1440 × 1 | none |
| `V3-10-EditProposalGeneral.png` | Edit proposal, General | 1440 × 1 | none |
| `V3-11-EditProposalPersonalised.png` | Edit proposal, Personalised | 1440 × 1 | none |
| `V3-12-EditProposalMobile.png` | Edit proposal at 412 px | 412 × 2 | none |
| `V3-13-PdfA-General.png` | Template A page 1, General | A4 landscape | none |
| `V3-14-PdfA-Personalised.png` | Template A page 1, Personalised | A4 landscape | none |
| `V3-15-PdfB-General.png` | Template B page 1, General | A4 portrait | none |
| `V3-16-PdfB-Personalised.png` | Template B page 1, Personalised | A4 portrait | none |
| `V3-17-DashboardLocalTime.png` | Dashboard greeting, date and time in branch time (8A.01) | 1440 × 1 | none |

**Canvas:** version `1796042121-64bb`, published 30 Nov 2026 23:35 AEDT (search helper line on P2A-1 to P2A-6, P2A-9 and P2A-10; new board P2A-13; 49 boards). The earlier version `1796031710-4991` was published 30 Nov 2026 20:42 AEDT (P2A-7 to P2A-9 aligned with S1-Portal-Admin-Config v1.2; first published as `1796031595-0c41` at 20:40), with a new page "Phase 2a build" holding boards P2A-1 to P2A-12 (screenshots in `screenshots/phase2a/`, legend in `screenshots/phase2a/LEGEND.md`). Earlier versions were `1796029982-83e9` (20:13) and Its predecessor was `1796029108-090f`, published at 19:58. It has 48 boards: 12 Phase 2a boards, 19 v3 boards on page v3 and the 17 v2 boards unchanged on page v2. Each v3 board file was read back by sha256 and matched the committed copy in `mockup-v3/`. The board sources, the canvas index and the scripts that generate the boards, fixtures and screenshots are in `mockup-v3/` and `mockup-v3/tools/`.

**Interactivity:** v3 boards are static markup with native controls (collapsible alternatives, selects, inputs). The scripted v2 interactions (role preview, theme switch, profile toggles) stay on the v2 page. Phase 2 is the working build.

---

## 12. Acceptance criteria (Phase 2)

1. Every fixture case passes: understood constraints exact; oracle sets equal; invariants hold.
2. Prompt A still returns its current exact results (positive control).
3. No exact card fails a constraint. Checked on 200 random live searches from the Dashboard examples and the 8B prompts, with exact cards cross-checked against their displayed values.
4. Every alternative shows at least one "Does not meet" line. No alternative is styled or counted as a match. Alternatives are collapsed by default.
5. Corrected words show "(you typed …)" with Undo. Ambiguous words block exact results until resolved.
6. Intakes are in date order with years on the card, detail, comparison, proposal and both PDFs.
7. Times are in the active branch timezone with its label; date-only values are unshifted.
8. The quick-select country order follows the branch then the setting; Show all lists every live country.
9. Report an issue works from all five entry points:
   - data reports appear in Layer 4 (R3);
   - screen reports carry the screenshot;
   - My reports shows the stages.
10. Live authenticated UAT at **measured** 1440 px and 412 px, Counsellor and Viewer, no sideways scroll.
11. G3 75/48 unchanged; locks and active cron unchanged; US$0 spend beyond existing query embedding.

---

## 13. Phase 2 work packages

Status at 30 Nov 2026 20:38 AEDT (D-PUX-8): **WP-S approved** (the search part of Phase 2a; section 18). WP-UI-1 is approved for the search screens only, and WP-UI-3 for the S6a personal time zone only. WP-UI-2 is approved for the S7a quick-select only; the profile strip is held. WP-R, WP-B, WP-UI-4 and WP-UI-5 are **held**.

| WP | Owner | Content | Depends on |
|---|---|---|---|
| WP-S | S2-Build | CR-S1 to CR-S6, CR-C1, CR-C2; the fixture spec | D-PUX-1, 2, 5, 6, 7 |
| WP-R | S1-Portal-Admin-Config design; S2-Build builds their slices S8 and S9 | Report kinds, context, attachments (replaces CR-R1 to CR-R3) | D-PUX-4; their D6 |
| WP-B | SS-Portal-Admin-Config, then S1-Build | Branch, membership, timezone, branding versions; context read | Their sign-off |
| WP-UI-1 | S1-API-Frontend-Delivery / S2-Build | Courses: chips, statement, Sort, exact and alternatives, unresolved chooser | WP-S |
| WP-UI-2 | same | Profile strip, drawer and sheet; country quick-select | WP-B (read) |
| WP-UI-3 | same | Branch chip, local time everywhere | WP-B |
| WP-UI-4 | same | Report an issue (five entry points), My reports | WP-R |
| WP-UI-5 | same | Proposal editor branding preview, snapshot, PDF header and footer, unmet lines | WP-B, WP-S |

---

## 14. Handover

- **State:** Phase 1 deliverables complete and committed (this folder). Mockup v3 published on the existing canvas.
- **Next executable action:** the Platform Admin reviews v3 and answers D-PUX-1 to D-PUX-8. On D-PUX-8 approval, the owners in section 13 claim their work packages through the central spec register.
- **Return to:** S1-Portal-UX-Search for design changes; SS-Programme-Control for coordination.
- **Not done here, on purpose:** no live query, no register write, no Pilot change, no Admin settings design (SS-Portal-Admin-Config), no data fix.

## 16. Feedback 8A: the reported screens, confirmed from the reporter's screenshots

The 8A document holds nine screenshots. They were read on 30 Nov 2026 and replace inference with evidence. The fixture file carries the same findings under `feedback_8a_evidence`.

| Row | What the screenshots show | Portal design response | Owner of any data fix |
|---|---|---|---|
| FB-8A.01 | The Dashboard greeting reads "Good afternoon, Saroj · Counsellor · Sunday 29 November 2026" while it was 9:44 am in Nepal. `roles.js` and `Dashboard.jsx` use Melbourne time. | The greeting, date and every instant follow the display time zone, labelled "Kathmandu time, UTC+05:45" (board V3-17, unit U-8A01d) | none |
| FB-8A.02 | The open "Student's country of education" select in Course details runs Namibia, Nauru, Netherlands, with no Nepal. The s1222 order moves priority countries to the top and removes them from the A to Z list. "Show all 44 country rows" then shows a Nepal row: this is the reporter's "Show all category". | Quick-select chips from the resolved list, then the full A to Z list. **Priority countries also keep their A to Z place** (board V3-6, unit U-8A02) | none |
| FB-8A.03 | Whitireia and WelTec (New Zealand), Nepal row. The Portal shows "Higher Secondary Education Certificate with 1st division pass; or Proficiency Certificate with a grade average of 65%" (Pre-degree programmes). The reporter's official-page screenshot shows a Proficiency Certificate at 80%, or one year of tertiary study. | No screen change. The report's fields are now identified. | S2-AER / S1-AER-Claude, via S1-Feedback-Closure |
| FB-8A.04 | Course details for Charles Sturt University Bachelor of Accounting (CRICOS 074611E) lists intakes July, March, November, each "start date not recorded". | Date order with year; month-only intakes are placed at their next occurrence (unit U-8A04b) | none |
| FB-8A.05 | Entry Requirements with Nepal and Bachelor selected: some Adelaide University cards show IELTS overall only. | Shows "Component bands not recorded" rather than nothing (unit U-8A05) | S1-ELR (bands) |
| FB-8A.06 | With Nepal chosen, the cards present Australian Year 12 / ATAR and SACE rows as the academic entry. | The chosen country's rows come first. Other countries' qualification rows sit under "Other qualifications (not for Nepal)". "Not accepted" is shown only where the source says so (board V3-6, unit U-8A06). | S2-AER / S1-AER-Claude (Nepal rows) |
| FB-8A.07 | Reporter text: "Sydney" is understood, "Sydne" is not | Section 4.4; cases 8A-07a and 8A-07b | none |

## 17. Reconciliation with S1-Portal-Admin-Config design v1.0 (Admin #1443)

S1-Portal-Admin-Config owns the Admin settings, branch register, membership, branding versions, snapshots and the structured-report backend. This lane owns the Portal screens and the PDF templates that read those values. Where the two designs overlapped, this design now defers to theirs.

| Topic | Before (this design, v1) | Now | Their reference |
|---|---|---|---|
| Context read | proposed `public.portal_context_v2` | `public.portal_context_v1()`: `display.timezone` and `timezone_source`, `quick_select`, `memberships`, `active_branch` | 16.1 |
| Display time zone | branch zone, then browser | personal choice, then branch, office, organisation, then `portal.default_timezone`. The label is "Kathmandu time, UTC+05:45". Calendar dates are never converted. | 9.2, 9.3; D8 |
| "Passed" dates | not specified | Passed only when earlier than today in the destination's westernmost zone (unit U-DATE-PASSED) | 9.5 |
| Quick-select | branch country first, then the setting | The resolved list (branch override, else office, else `portal.priority_source_countries`), then Show all. The A to Z place is kept (this design). | 10 |
| Report backend | CR-R1 to CR-R3 to S1-Build | **Withdrawn.** Their S8 (report kinds, context, routing, dedupe) and S9 (`portal-files`, redaction, retention) replace them. This lane keeps the screens: the five entry points, the form, the screenshot step (with their redaction editor) and My reports. | 11 to 13; S8, S9 |
| Report kinds | data, search result, screen, proposal or PDF | their `report_kind`: `data`, `screen`, `search`, `proposal`, `access`, `performance`, `other`. The form shows the first four and folds the others under "Something else". | 11.1 |
| Footer contact | D-PUX-3 | their D9 (name, title, email, work phone, office; no mobile). The boards were updated. | 7.2; D9 |
| Branding version and snapshot | "Branding: Kathmandu v2026.11-1" on the editor | Their `presentation` snapshot, with the outdated notice and the keep or use-current choice on save. The editor preview reads it. | 8.4 |
| Viewer reporting | D-PUX-4 (a) | still a Platform Admin decision; their default keeps Viewers out | 11.2 |
| Their asks of this lane | confirm the FB-8A.01 screen and the FB-8A.02 row | **Done** (section 16) | 21 |

Slices S6a (time zone) and S7a (quick-select) are their quick wins. The screen parts here are V3-17 and V3-6.

## 18. Phase 2a build specification (S2-Build; scope of D-PUX-8)

This is the exact target for the approved partial Phase 2. Anything not listed here is out of scope.

**Contracts owned elsewhere:** S1-Portal-Admin-Config design v1.2 sections 24.3 to 24.6 are authoritative for:
- the S0 preflight items;
- the S6a contract (time zone);
- the S7a contract (quick-select order: personal pins, then `portal.priority_source_countries`);
- Phase 2A acceptance A1 to A10.

This section adds the search corrections and the screens for all three. Where wording differs, theirs governs S0, S6a and S7a.

### 18.1 Order and owners

1. **S0 read-only preflight** (S1-Build). Through the existing live-dry-run workflow, no spend:
   - live md5 of `catalogue.portal_course_search_v1`, `catalogue.portal_course_cards_v1`, `portal.primary_fee_v1` and `public.portal_course_search_v1`, compared with Pilot main;
   - the Feedback 8B prompts A to J and the 8A spelling cases run once through v1 (words only; see the note below), and the replies recorded as the **before** baseline;
   - every fixture oracle run, with its counts recorded;
   - the S1-Portal-Admin-Config section 23 checks.

   **Embedding spend:** a phrase not yet embedded asks for a meaning vector in the background. The baseline must not do this (PC-20261130-2028-PORTAL-RECONCILE). S1-Build either runs it in a rolled-back transaction (the background request rolls back with it; s1181 confirms that a failed or rolled-back search also rolls back its embed request) or calls with `removed: ["topic"]`. Either way, it records which.
2. **Build** (S2-Build, Portal single writer), in one or more PRs as S1-Build allocates the spec and migration bands:
   - **S6a** (time zone): FB-8A.01, boards P2A-9 to P2A-11;
   - **S7a** (quick-select): FB-8A.02, boards P2A-7, P2A-8, P2A-12;
   - **Search** (CR-S1 to CR-S6, CR-C1, CR-C2): Feedback 8A/8B, boards P2A-1 to P2A-6.
3. **Integration and release:** S1-Build only. Rehearsals, exact-head QA and CI, G3 75/48, locks, budgets.
4. **Independent authenticated acceptance:** S1-Feedback-Closure, against the fixture file and the boards at measured 1440 px and 412 px.

### 18.2 Screens (canvas page "Phase 2a build", version `1796042121-64bb`)

| Board | Screen | Slice and change | Fixture |
|---|---|---|---|
| P2A-1 | Courses: Prompt F with a typo | Must-match chips with correction and Undo, count sentence, Sort, exact cards with "Meets" lines, intakes in date order, collapsed alternatives with "Does not meet" lines | 8B-F, 8A-07a, INV-1 to INV-9 |
| P2A-2 | Courses: Prompt E, no exact match | Plain statement, removal choices with counts, grouped alternatives, "Related programme" line | 8B-E, 8B-C |
| P2A-3 | Courses: Prompt D | Fee-year and length chips; "No 2027 fee published"; length unmet | 8B-D |
| P2A-4 | Courses: unclear place | Chooser; nothing listed as exact until resolved | P-1 |
| P2A-5 | Courses: Prompt I | Default sort study level, then fee | 8B-I (INV-I1, INV-I3) |
| P2A-6 | Courses at 412 px | Scrolling chips, collapsed alternatives, no sideways scroll | 8B-F |
| P2A-7 | Course details | Quick-select row; intakes in date order; fee year | U-8A02, U-8A04, U-8A04b |
| P2A-8 | Show all countries | "Shown first" group (personal pins, then the Admin list), every country also in its A to Z place, Pin and Unpin, up to `portal.quick_select_max` | U-8A02, U-8A02b, U-S7A-CAP |
| P2A-9 | Dashboard | Greeting, date and time in the display zone; "Times shown in … · Change" | U-8A01, U-8A01d, U-S6A-DEFAULT |
| P2A-10, P2A-11 | Time zone choice, desktop and 412 px | List from `portal_timezones_v1` with offset and current time; Portal default | U-S6A-PICKER, U-8A01c |
| P2A-12 | Entry Requirements | The same quick-select row on every student-country list | U-S7A-EVERY-LIST |

**Not in Phase 2a:** the branch chip, Study Square theme and logo, profile strip, Report buttons, My reports, proposal editor changes and PDF templates. Those are on the v3 page for the held slices. The Phase 2a boards approximate the live Portal's own styles; only the numbered elements are in scope.

### 18.3 Search contract: `public.portal_course_search_v2(p_args jsonb)`

The roles and grants are the same as v1: Viewer and above, `security definer`, `search_path = ''`. The request keys are the v1 keys (`q`, `countries`, `provider_id`, `removed`, `relax`) plus `sort` (optional: `best`, `level_fee`, `fee_asc`, `fee_desc` or `next_intake`; when absent the D-PUX-2 rule applies).

The reply is the section 4.5 shape:
- `understood[]`: `key`, `label`, `kind` (`constraint` or `ranking`), `removable`, and optional `from` and `corrected`;
- `unresolved[]`;
- `exact[]`: cards with `met[]` and an `intakes[]` array;
- `exact_total`;
- `alternatives[]`: `course`, `unmet[]` (`key`, `text`) and `group`;
- `alternatives_total`;
- `alternative_groups[]`;
- `statement`;
- `sort` and `sorts[]`;
- `ranking`.

The v1 keys `exact`, `near_misses`, `relaxations` and `total` stay in the reply for one release so that a Portal rollback still renders.

**Cards (CR-C1, CR-C2).** These are additive keys on `catalogue.portal_course_cards_v1` (v1 output unchanged) or a `_v2` cards function, at S2-Build's choice with S1-Build:
- `intakes[]` in date order with year and campus city, keeping `next_intake`;
- the `fee` object carries `year`;
- the budget test uses `portal.primary_fee_v1` with an optional fee-year argument (a new overload; the existing signature is untouched).

### 18.4 Settings (G2)

All are new rows in toolset `portal_search` unless noted. Each has a label, help, range, unit, `used_by` and a reason.

| Key | Default | Range | Purpose |
|---|---|---|---|
| `portal.search_function_version` (toolset `portal`) | `v2` after acceptance (`v1` until then) | `v1`, `v2` | Which search the Portal calls: rollback without a deploy (D-PUX-5) |
| `alternative_max_unmet` | 1 | 1–3 | Most constraints an alternative may miss |
| `alternatives_default` | `collapsed` | `collapsed`, `expanded` | D-PUX-6 |
| `default_sort_with_level` / `default_sort_without_level` | `best` / `level_fee` | the sort codes | D-PUX-2 |
| `typo_max_distance_short` / `typo_max_distance_long` | 1 / 2 | 0–2 | Spelling tolerance (section 4.4) |
| `alias_institution_type`, `alias_month`, `alias_programme` | lists below | — | Alias lists edited by the Platform Admin with a reason |

- **Alias seeds** (data, not code; confirmed against the live `ref.provider_types` codes in S0):
  - university, universities, uni → the university type code or codes;
  - Sep, Sept → 9;
  - IT ↔ information technology;
  - ECE ↔ early childhood education.
- **S6a and S7a settings** are S1-Portal-Admin-Config's: `portal.default_timezone` and `portal.quick_select_max`.

### 18.5 Acceptance (S1-Feedback-Closure, independent and authenticated)

1. Every case, parser unit and display unit tagged `2a` passes:
   - understood constraints exactly as expected;
   - each oracle set equals the exact set, run in the rolled-back live-dry-run transaction;
   - every invariant holds.
2. Prompt A (the positive control) keeps its exact set, compared with the S0 baseline.
3. Live and signed in at **measured** 1440 px and 412 px, Counsellor and Viewer: boards P2A-1 to P2A-12 match, with no sideways scroll.
4. Rollback proven: switching `portal.search_function_version` to `v1` restores the S0 baseline replies.
5. G3 75/48 unchanged; locks and active cron unchanged; no new spend beyond existing query embedding within its existing caps.
6. The register rows close only on this evidence: FB-8A.01, FB-8A.02, FB-8A.04, FB-8A.07, FB-8B.PB-01, PC-01, PD-01, PE-01, PF-01 (filter), PG-01 (filter), PI-01 and PJ-01. Data rows stay with their owners.

### 18.6 Rollback

- **Search:** set `portal.search_function_version = v1` (a Platform Admin setting, with a reason). v1 is never altered.
- **S6a and S7a:** these are additive. Clearing a personal time zone or pins returns to the defaults.

## 19. Phase 2A delivery by the single Portal lane (PC-20261130-WEEKEND-24X7-DELIVERY)

From 30 Nov 2026 this lane is the single Portal delivery lane. S1-Build's split (22:20) and S2-Build's transfer (22:55) were acknowledged on Admin #1293 (comment 7277916920, 23:04).

| Owner | Scope |
|---|---|
| This lane | `portal/src/**`; the Portal Worker and config (`portal/index.html`, `package.json`, `vite.config.js`, `wrangler.jsonc`, `public/_headers`); the Portal screen specs; `tests/fixtures/portal/**` except `feedback-ready-cases.json`; specs s1472–s1480 |
| S2-Build | Every migration, shared RPC, `security.*` object and setting, and s1481–s1490 |
| S1-Build | Sole integration and release; the s1409 harness |

This lane writes no migration.

### 19.1 Reconciliation with S1-Portal-Admin-Config v1.4 to v1.6 (PC-20261130-2058-OUTCOME)

| Admin-Config item | This design's screen and fixture | State |
|---|---|---|
| §24.7 S6c helper line (§25.3 item 2) | All search boards; fixture unit U-S6C-HELP | Built in Pilot #1822 (s1472); waiting for S1-Build's release |
| §24.7 S6c notice ("We left out something that looked like personal details.") | P2A-13 (2); U-S6C-NOTICE | Screen waits for `removed_kinds` on the v2 reply (S2-Build) |
| §24.7 course words kept (A13, N61) | U-S6C-COURSE-WORD | Server (S2-Build) |
| §24.8 S7c Clear history with a confirm step | P2A-13 (3 to 5); U-S7C-CLEAR | Screen waits for `public.portal_activity_clear_v1` (S2-Build) |
| §24.8 trimming at 200 per person (A14, A16) | U-S7C-LIMIT | Server (S2-Build) |
| §24.10 `default_invalid` label | Dashboard time zone line | Built in Pilot #1822 (s1472) |
| §25.4 privacy notice and collection notice | none yet | Held: draft pending legal review (P1). Real student data stays gated |

Every new unit uses **synthetic data only** (P1). The fixture `acceptance_map` maps A1–A16 and N55–N66 to units or to their server owner.

### 19.2 Delivery status

| Slice | Pilot | State (1 Dec 2026 04:36 AEDT) |
|---|---|---|
| S6a, S7a | #1818 (s1471, S2-Build) | Live 30 Nov 22:35. Production acceptance A3–A8 is with S1-Feedback-Closure |
| S6c helper line, FB-8A.04 intake order, `default_invalid` label | #1822 (s1472) | Live 1 Dec 00:33 |
| S7c Clear history; v2 alternative groups | #1824 (s1475) | Live 1 Dec 01:39. Deployed UAT 46441812756: desktop 10/10, 412 px 11/11 |
| Helper-line contrast (1.97:1 → at least 4.5:1); one search after the settings load; one miss line | #1827 (s1476, mocked-browser spec) | Live 1 Dec 03:05. Deployed UAT 46460912562 (run by hand at `993ed6b9`): desktop 10/10, 412 px 11/11 |
| Search v2 screen; v2 Show more and unclear-word choices | #1822 (s1474); #1829 (s1477) | **Live** 1 Dec 04:07 (`c316c732`). Deployed UAT 46470204493: desktop 10/10, including the live helper-line contrast check; 412 px 11/11. Dormant until `portal.search_function_version` = `v2` |
| S6c scrub; S7c functions | #1825 (s1482), #1820 (s1481), S2-Build | Live. The scrub reaches the embedding only through v2 |
| Search v2 function | #1828 (s1483, S2-Build; migration `20261209041000`) | **Live** 1 Dec 04:12 (`478aa392`); rehearsal 46457053745 matched all 12 fixture oracles. The setting is still `v1`; the switch is a Platform Admin setting change with a reason (D-PUX-5), then S1-Feedback-Closure acceptance (§18.5) |
| FB-8A.05 and FB-8A.06 display rules | not claimed | Outside the authorised Phase 2A list; needs the Platform Admin's go-ahead |

## 15. Change log

- 30 Nov 2026, 20:02 AEDT, SS-Portal-UX-Search: v3 design, fixtures, screenshots and canvas created (Phase 1).
- 30 Nov 2026, 20:17 AEDT, S1-Portal-UX-Search (PC-20261130-PORTAL-FEEDBACK-AUTHORISED):
  - lane renamed;
  - sections 16 and 17 added (Feedback 8A screens confirmed from the reporter's screenshots; reconciliation with S1-Portal-Admin-Config v1.0);
  - fixtures moved to version 2 (`feedback-8a-8b-regression.json`);
  - boards V3-06, V3-10 to V3-16 updated and V3-17 added;
  - canvas version `1796029982-83e9`.
- 30 Nov 2026, 20:38 AEDT, S1-Portal-UX-Search (PC-20261130-PORTAL-PHASE2A-AUTHORISED; PC-20261130-2028-PORTAL-RECONCILE):
  - decisions D-PUX-1 to D-PUX-8 recorded (section 10);
  - section 18 Phase 2a build specification added;
  - fixtures moved to version 3 (Phase 2 slice tags, `portal_course_search_v2`, S6a and S7a units, Viewer reporting tests N-V1 to N-V8);
  - 12 Phase 2a build-target boards P2A-1 to P2A-12 added on a new canvas page.
- 30 Nov 2026, 23:35 AEDT, S1-Portal-UX-Search (PC-20261130-WEEKEND-24X7-DELIVERY; PC-20261130-2058-OUTCOME; PC-20261130-2158-OUTCOME; PC-20261130-2255-WEEKEND-OUTCOME):
  - the Portal handover was acknowledged and section 19 added;
  - reconciled with Admin-Config v1.4 to v1.6 (S6c, S7c, A11–A16, N59–N66);
  - fixtures moved to version 4 (S6c and S7c units, acceptance map, synthetic data only);
  - the helper line was added to the search boards, and board P2A-13 added (canvas `1796042121-64bb`);
  - first Portal build: Pilot #1822 (s1472, s1473).
- 1 Dec 2026, 00:55 AEDT, S1-Portal-UX-Search: #1822 live and accepted on desktop (Deployed UAT 46429871971); #1824 (S7c Clear history, v2 groups, s1473 at 412 px) opened; section 19.2 updated.
- 1 Dec 2026, 03:25 AEDT, S1-Portal-UX-Search: #1824 and #1827 live and accepted at 1440 px and 412 px; #1829 opened (v2 paging, unclear-word choices); section 19.2 updated.
- 1 Dec 2026, 04:36 AEDT, S1-Portal-UX-Search: #1829 live and accepted at 1440 px and 412 px; S2-Build's search v2 (#1828) live. Every Phase 2A Portal screen is now built and live. What remains is the Platform Admin's v2 switch and the independent acceptance.
- 1 Dec 2026, 06:12 AEDT, S1-Portal-UX-Search (SS-Programme-Control 06:08, complete Portal feedback delivery): fixtures v5 (U-8A01/U-8A01b date format); `PORTAL-FEEDBACK-DELIVERY-TRACKER.md` added, covering all 21 Pilot UI/UX and 101 Both register items with class, owner and evidence.
