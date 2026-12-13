# End-to-end review: why captured data is not becoming admitted data

COORD-S1 · 13 Dec 2026 14:35 AEDT · read-only on `fxcwkweaxjtknorudmwp` · asked by the Platform Admin at 14:10.

**Scope:** the 53 Australian providers (45 universities and 8 university colleges); 12,065 active courses open to international students; fields: official link, 2027 international tuition and dated 2027 intake. Every figure was measured live today. Queries are summarised under each table.

## 1. The answer in short

The Platform Admin's view, as put at 14:10: every university is Firecrawled, the reader and container prepare the load, and the database writes it in bulk, so the database should be the only bottleneck.

**Measured, that view is right in one important way and wrong in two.**

**Right: the database write is not the bottleneck.** The write routes are fast and set-based (the bulk route, `svc_fee_schedule_apply_verified_v1`, D74 writes). What blocks is everything *before* the write: what the engine decides to judge, what the reader can extract, and which proofs it insists on. **The engine spends about three quarters of its judging time re-judging values that are already admitted.**

**Wrong 1: "every university is Firecrawled" does not hold for the missing values.**
- Of the 5,856 eligible courses missing a 2027 fee, **2,842 have no official link at all**, so nothing can be captured for them.
- A further **1,712 linked courses have no stored copy from the course page cycle.** About 725 of these were captured by another lane, and about 1,000 wait behind the UniScout gate.
- Intakes are similar: 2,960 unlinked and 1,889 linked with no cycle copy.
- Meanwhile today's captures go mostly to courses that are already complete. **57% of the 5,637 courses captured at the 53 today already had both a fee and an intake**, and 3,440 more captures went to providers outside the 53.

**Wrong 2: "the reader prepares the load" holds for only a small part.**
- Where a stored page has been read, it holds a readable 2027 value for only 71 fee courses and 90 intake courses.
- For **812 fee courses and 496 intake courses** the stored page prints 2027 but the reader extracts nothing (`READER_NO_MATCH`, `READER_NO_FEE_PATTERN`, `READER_NO_INTAKE_PATTERN`). That is missing **reader configuration per university**, not missing data. This agrees with the independent review's finding that the data is already captured for much of the gap.
- **Caution:** "prints 2027" is necessary, not sufficient. UNSW's 350 pages print up to nine different years (2016 to 2033), so 2027 on the page does not prove a 2027 fee; a person must check a sample before rules are written. Bond's 113 read `no_fee_pattern`: first check that the stored copy holds the fee panel at all (capture) before writing a rule.

**So the gap is three things, in order of size:**
1. no link, or no capture, for the courses that are missing values;
2. reader rules that do not extract data the pages do print;
3. an engine that spends its scheduled time re-checking completed work instead of the missing cases.

**AI has a place in item 2 only:** proposing reading rules that the reader then proves word for word on stored pages (this exists as Engine-SelfImprove, s1931). It is never a value source (GOLD1/GOLD2).

## 2. Where each missing value stops (the chain)

**Stages:** link → capture → read → prove (D74 or bulk) → admit → search projection → Website and Zoho.

### 2.1 Missing 2027 international fee (5,856 courses)

| Stage where it stops | Courses | Nature | Owner |
|---|---:|---|---|
| **No official link** | 2,842 | Link discovery (UniFinder) | S1-Build OD3-L, UniFinder |
| Linked, **no cycle copy** | 1,712 | Never attempted behind the UniScout gate (about 1,000 courses over both fields), captured by another lane (725), capture failed, no buildable view or view fails on host | Engine (UniScout gate, capture) |
| Copy stored, never read | 29 | Read queue | Engine |
| **Read: 2027 value present, not admitted** | 71 | Admission or proof | S1-Build (existing routes) |
| **Page prints 2027, reader extracts nothing** | 812 | Reader rules (configuration). UNSW 350 and Bond 113 need a sample check first | UniFinder configuration; Layer 3 proposals |
| Read, not the international view | 60 | View configuration | UniFinder |
| Page prints no 2027 fee (evidenced absence) | 330 | Source: a recorded outcome, not a gap to chase | none |

### 2.2 Missing dated 2027 intake (5,654 courses)

| Stage where it stops | Courses | Nature | Owner |
|---|---:|---|---|
| **No official link** | 2,960 | Link discovery | S1-Build OD3-L, UniFinder |
| Linked, **no cycle copy** | 1,889 | As above | Engine |
| Copy stored, never read | 12 | Read queue | Engine |
| **Read: dated 2027 intake present, not admitted** | 90 | Admission or proof (JCU 41, Flinders 20 lead) | S1-Build |
| **Page prints 2027, reader extracts nothing** | 496 | Reader rules; many print a month or session only, so they need an approved calendar under Rule B | UniFinder; calendar route (step 2) |
| Read, not the international view | 69 | View configuration | UniFinder |
| Page prints no 2027 intake | 138 | Evidenced absence | none |

### 2.3 Universities holding the most "page prints 2027, reader extracts nothing or not admitted"

Cycle copies only, latest reading.

| University | Fee, unread | Fee, read not admitted | Intake, unread | Intake, read not admitted | Note |
|---|---:|---:|---:|---:|---|
| UNSW Sydney | 350 | 0 | 3 | 0 | Pages print 2016 to 2033; sample check first (may be absent, not a rule gap) |
| Bond University | 113 | 0 | 3 | 5 | `no_fee_pattern`: check the copy holds the fee panel |
| The University of Western Australia | 4 | 0 | 112 | 1 | Intake rules or calendar |
| Torrens University Australia | 105 | 0 | 4 | 2 | `no_fee_pattern` with 2027 on page: fee rule |
| Flinders University | 23 | 0 | 62 | 20 | Intake rule; 20 ready |
| RMIT University | 4 | 0 | 82 | 4 | Intake rule or calendar |
| Central Queensland University | 64 | 0 | 9 | 0 | Fee rule; central 2027 schedule route (OD3-F) |
| James Cook University | 0 | 4 | 25 | 41 | 41 intakes ready |
| UTS | 1 | 0 | 47 | 0 | Cookie view; intake rule |
| The University of Sydney | 0 | 15 | 20 | 1 | 15 fees ready |
| Monash, Curtin, UQ, SCU, UNE | 7 to 15 each | 1 to 8 | 4 to 26 | 0 to 3 | Mixed |

## 3. What the engine does with its time

| Measure (last 24 h unless stated) | Value | What it means |
|---|---:|---|
| D74 fee rows judged | about 8,950 | |
| … of which `FIELD_ALREADY_FILLED` | 6,386 (71%) | Re-judging values already admitted |
| … admitted | 86 | |
| D74 intake rows judged | about 27,500 | |
| … of which `FIELD_ALREADY_FILLED` | 20,468 (74%) | Same |
| … admitted | 367 | Last intake write today at 07:56 |
| D74 English rows judged | about 6,300 | 33 admitted; 1,662 already filled |
| Bulk route (fees, 13 Dec) | 15 admitted · 1,531 same · 1,289 held · 17 refused | Mostly re-confirms; carries **no intakes** |
| Lane A scheduler since 12:12:39 | 66 runs, 12 failed (11 in C23) | The serial lane is full; C23 fails nearly every run |
| Course page captures, 53 providers, today | 5,637 courses | 3,188 (57%) already had fee and intake |
| Captures outside the 53, today | 3,440 | Not in the OD3 cohort |
| Firecrawl credits, today | 7,080 | |
| `fields_v1` readings a day (7 days) | 5,554 to 39,702 | Reading volume is not the limit |

**Pipeline activity against admissions, by day (53 providers, D74 writes):**

| Day | Captures (all) | Credits | Readings | Fee inserts | Intake inserts | Pilot merges |
|---|---:|---:|---:|---:|---:|---:|
| 8 Dec | 3,782 | 2,358 | 39,702 | 45 | 1,251 | 9 |
| 9 Dec | 852 | 330 | 17,472 | 0 | 359 | 8 |
| 10 Dec | 1,687 | 876 | 37,961 | 116 | 454 | 22 |
| 11 Dec | 6,063 | 4,307 | 13,278 | 152 | 230 | 43 |
| 12 Dec | 16,143 | 13,996 | 19,932 | 94 | 316 | 2 |
| 13 Dec (to 14:30) | 8,974 | 7,087 | 5,554 | 79 | 47 | 3 |

Captures and credits rose sharply on 11 to 13 Dec, while admissions fell. The extra capture effort went mostly to courses already complete, and to providers outside the cohort.

## 4. What the recent engineering did and did not change

Built 11 to 13 Dec: s1897 to s1940, about 45 Pilot releases. For example:
- proof keys and the proof backlog;
- the field check ledger;
- the bulk route;
- the second scheduler lane;
- the course page cycle;
- UniScout and its vet;
- the mapping autobuilder;
- Layer 3 rule proposals;
- the source order;
- stored-evidence progress (s1939);
- P0 class isolation (s1940);
- #2165.

**What these did well:**
- **Visibility:** the field check ledger and gap requests now say why each value is missing.
- **Safety:** GOLD1/GOLD2 proofs, the capture vet and confirmed builds.
- **Capture volume:** the course page cycle.

**What they did not do:**
- point the engine's scheduled effort at the **missing** cases;
- give the bulk route intakes;
- turn the ledger's 2,000-plus reader holds per field into reading rules at scale.

The serial D74 writers, the course page cycle and the bulk route each still pick mostly from work that is already done.

## 5. Roadblocks, ranked by values unlocked

| # | Roadblock | Values affected | Fix type | Owner | Evidence of recovery |
|---|---|---:|---|---|---|
| R1 | **Missing official links** | ~2,900 courses (no link means no capture) | Configuration and existing link routes (site maps, course-page re-find, Layer 4 for codes with no page) | S1-Build OD3-L; UniFinder | Official links above 9,094 each hour |
| R2 | **Reader extracts nothing from pages that print 2027** | 812 fees, 496 intakes (UNSW 350 and Bond 113 sample-checked first) | Reading rules per university (configuration, same hour). Layer 3 (s1931) proposes from stored pages; the reader proves each value word for word | UniFinder per university; S1-Build | `READER_NO_MATCH` / `NO_*_PATTERN` holds falling; admissions rising for Torrens, CQU, Flinders, UWA, RMIT, UTS |
| R3 | **Engine effort spent on completed work** | ~72% of D74 judging; 57% of today's captures | Engine: D74 writers, the bulk route and the course page cycle pick only course-fields still missing (or due for its proper re-check cadence) | S1-Build; **needs the Platform Admin's approval by name** | `FIELD_ALREADY_FILLED` share below 20%; captures land on incomplete courses |
| R4 | **UniScout gate holds ~1,000 linked courses** (ECU 155, Notre Dame 112, Flinders 65, UTS 55, Federation 54 …) | ~1,000 | Profiles stuck "probing" or "failed"; declare the view by configuration, or the Platform Admin's decision on the gate | UniFinder; Platform Admin | Courses past the gate captured |
| R5 | **Intakes need approved calendars** (Rule B) | 1,033 one-field intake courses; many of the 496 | Step 2 (`brain.calendar_missing.batch_size` 0 → 20), then the calendar approval route | Platform Admin; S1-Build | `RULE_B_APPROVED_CALENDAR_REQUIRED` falling; intakes above 6,411 |
| R6 | **Read values not admitted** | 71 fees, 90 intakes, plus 62 verification cases | Existing routes, now | S1-Build OD3 | Admitted receipts |
| R7 | **Bulk route has no intakes** | All container-proven intakes go through the serial lane | Engine (part of R3's change) | S1-Build; approval by name | Bulk intake receipts |
| R8 | **C23 readback and consumer verification** | 745 batches, 6,948 receipts; 0 consumer checks | Engine-C23-Recovery (approved, in build) | S1-Build | C23 checks recorded and passed |
| R9 | **Tuition not shown to consumers** for six (and possibly more) admitted fees | 6 examined | Source gates (configuration) | Platform Admin | Projection shows provider tuition |
| R10 | **Capture faults** (view fails on host; no buildable view; possibly Bond's fee panel) | ~400, plus Bond if confirmed | Engine-FirecrawlRequestControl (approved, after P0): per-university wait or action | S1-Build after P0 | Fewer capture holds |

## 6. The fastest route to the goal

Each step uses only what is approved, except step D.

- **A. Today, existing routes, no new approval (S1-Build OD3):**
  - admit the 71 fee and 90 intake readings that already hold the value: JCU 41 intakes, Flinders 20 intakes, Sydney 15 fees, UQ 8, Curtin 6, SCU 7 and others;
  - then the 62 verification cases.
  - Each goes through D74 or the bulk route with its own proof. No sibling fan-out.
- **B. Today, configuration (UniFinder or S1-Build), reader rules where the page prints the value:**
  - Torrens fees (105), CQU fees (64; the central 2027 schedule is also open), Flinders fees (23) and intakes (62), UWA intakes (112), RMIT intakes (82), UTS intakes (47), Monash intakes (26), JCU intakes (25), Curtin, UQ and UNE.
  - Use Layer 3 proposals from the stored pages; qualify on the confirmed build; the auto-switch turns them on.
  - Reading rules are configuration, changed the same hour.
- **C. Platform Admin settings (one line each):**
  - step 2 `brain.calendar_missing.batch_size` 0 → 20 (opens the calendar route for intakes);
  - `d74.c23_batches_per_run` 1,000 → 3 (C23 relief);
  - optionally, `course_cycle.uniscout_starts_per_tick` set to favour the 53 only. This is a setting, but it is not targeted by university today.
- **D. One engine change, for approval by name in S1-Build's chat:** "Engine-AdmitWhatIsMissing".
  1. The D74 writers, the bulk route and the course page cycle choose course-fields that are **missing** first. They re-check filled values only on their proper cadence.
  2. The bulk route takes intakes (container-proven, the same checks as D74).
  3. The cycle captures only courses with a missing field, the 53 first.

  No catalogue value is in code; the order and the share are settings. It should be released after Engine-C23-Recovery (one release at a time), or folded into it if the Platform Admin prefers one PR.
- **E. Links:** run OD3-L for the ~2,900 unlinked courses, from site maps and the course-page re-find, provider by provider (configuration). Courses with no own page go to Layer 4, on the Back Burner sheet.
- **F. Then:** Engine-FirecrawlRequestControl for the capture faults; source gates for consumer tuition; C23 for consumer verification.

**Measure of success:** values admitted per hour per field and courses newly complete, reported in the P0 register's delivery table. It is never captures, readings or green ticks.

## 7. What is not proposed

- No AI value extraction; Firecrawl JSON stays never-sent.
- No relaxation of GOLD1/GOLD2, the year proof or the international-view proof.
- No new cron, no new spend authority and no change to the paused `university-evidence-steps`.

## Correction, 13 Dec 16:28 AEDT (PC-OD3-20261213-01)

The "read: value present, not admitted" rows above (71 fees, 90 intakes; step A of section 6) **overstated what is ready.** They take the reading of the page the course page cycle stored for the course, without checking that the page is the course's own.

- **S1-Build, 16:10:** every one of the first 37 final-field opportunities (Flinders 20, Sydney 12, RMIT 4, UNE 1) is a reading of a page that D74 binds to a sibling or another course, or to none. Examples: Flinders award pages printing three CRICOS codes; an RMIT Honours page printing three; a Sydney "Qualifying" page standing in for the main course. Admitting them would copy one course's value to another (GOLD2).
- **COORD-S1 check, 16:25** (the 161 candidate fields against the CRICOS index of the same stored page):

| Where the page's CRICOS codes put the reading | Fields |
|---|---:|
| Page prints only the course's own code | 10 |
| Page prints the course's code with sibling codes | 23 |
| Page prints other courses' codes only | 11 |
| Not determinable from the index (no indexed reading for that copy, or no code printed) | 117 |

  All 10 own-page readings are already held with a real reason: Curtin 4 and Monash 1 `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`; Curtin 2 `VALIDATOR_VALUE_DIFFERS`; Sydney 2 `BULK_NOT_BOUND_OFFICIAL_PAGE`; UTas 1 `FEE_OUTSIDE_LEVEL_BAND`.

**What changes:**
- Step A of section 6 (admit the ready readings today) yields **close to nothing**. The candidate list is a worklist of pages, not of values.
- Roadblock R6 is folded into **course binding**: each course's own page, then judgement. The order of the remaining roadblocks stands; binding (R1 and the cycle's page choice) matters more than first stated.
- The worklist rule proposed by S1-Build is adopted for COORD-S1's counts from now on. A reading counts only when the page is bound to that course (a D74 disposition for that course) or prints exactly one CRICOS code equal to the course's own.
