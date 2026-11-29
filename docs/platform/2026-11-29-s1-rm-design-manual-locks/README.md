# AU manual locks: classification, pilot qualification and dual-year fee evidence

**Chat:** S1-RM-Design (RM1, AU) · **Agent:** Claude Code, Opus 5.5, effort not exposed · **Recorded:** 29 Nov 2026, 14:55 AEDT
**Instructions:** `PC-20261129-MANUAL-LOCK-ASSESSMENT` (#1293 comment 7249706377), `PC-20261129-ML-DECISIONS` (ML-D1 to ML-D4, qualification only, 7249754404), `PC-20261129-1359-DELIVERY` (7249771083)
**Method:** read-only transactions on `fxcwkweaxjtknorudmwp` (approved for this lane on 29 Nov 2026), plus $0 public page fetches for live quotes. **Nothing was changed. No lock was set, released, modified or bypassed. US$0.**
**Live at 14:39 AEDT:** manual locks 7,588 · migration head `20261201180000` · active cron 134 (other lanes moved it from 137; this lane added none).

Files in this folder:

| File | Rows | What it holds |
|---|---|---|
| `AU-MANUAL-LOCK-CLASSIFICATION-URL.csv` | 1,481 | Every AU course with an `official_url`/`course_url` lock pair: course ID and code, provider, status, mode, lock date, last audit row ID and reason, intent category, triage tier, page binding basis, identity basis, HTTP status, bound and evidence flags |
| `AU-MANUAL-LOCK-CLASSIFICATION-NONURL.csv` | 579 | Every other AU lock (and the 2 scholarship locks counted in AU): entity, field, ID, date, last audit row, class |
| `AU-DUAL-YEAR-FEE-EVIDENCE.csv` | 553 | Each AU course holding both a 2026 and a 2027 international provider fee: both fee rows (ID, amount, basis, currency, evidence ID, source URL, hash prefix, capture date, notes), the search-card amount and the Portal detail selection, and flags |

## 1. AU lock inventory (reconciles to Programme Control)

AU total 3,541 locks = 2,962 URL-pair locks (1,481 courses) + 579 other. Every URL pair has matching modes (0 mismatches).

| Cohort | Courses | Locks |
|---|---|---|
| Active course, value pair | 1,110 | 2,220 |
| Active course, removed pair | 302 | 604 |
| Inactive course, removed pair | 42 | 84 |
| Inactive course, value pair | 27 | 54 |
| Other fields (non-URL) | 579 entities | 579 |

All URL locks are dated 5–6 Oct 2026 except the 51 Layer 4 decisions (30 Oct). All were set by one Platform Admin account during the 5 Oct night run and international-view work.

## 2. Classification by original audit intent (1,110 active value pairs)

The category comes from the course's latest `manual_edit_log` `set_official_url` row (its row ID is in the CSV).

| Category | Courses | What the audit says | Reading |
|---|---|---|---|
| C1 Binding correction | 808 | Rebound from a handbook, archived, domestic, listing or other course's page to the course's own (international) page | Correction made by hand at the time; the lock now mainly blocks the automated routes |
| C2 Page assignment | 41 | The course had no page; a page named by its code or title was bound | As C1 |
| W1 Re-read workaround | 116 | The same URL re-set so the page would be read again (for example, "adapter apply skips pages bound by hand") | **Workaround, not business intent.** The lock was a side effect of using `set_official_url` to force a read, and it now stops the adapter applying to these pages |
| B2 Protective revert | 94 | Reverted from a page that showed Sign In, Page not found or no international view (Monash 46, VU 22, ANU 14, QUT 10) | **Genuine override.** Retain |
| B1 Layer 4 human decision | 51 | `L4B-20261030-0816` held-fee items (William Angliss 19, ACU 6, Flinders 5 and others) | **Genuine override.** Retain |

Top providers: VU 125, Monash 88, Melbourne 78, La Trobe 70, QUT 62, WSU 42, Wollongong 33, Flinders 26, William Angliss 21, ACU 20.

## 3. Triage against stored evidence (proposed, not authorised)

Each tier excludes the ones above it.

| Tier | Courses | Rule |
|---|---|---|
| T4 Preserve | 344 (302 active, 42 inactive) | Removed pairs. 342 of 344 record a page that was gone (404 or not found); 2 record a wrong page |
| T2 Retain: genuine override | 145 | B1 and B2 |
| T2b Retain: no stored evidence | 85 | The bound page has no evidence ID, or the coverage page differs from `course_url` |
| T2c Retain: page not machine-proved | 302 | 230 identity `manual` with HTTP 200; 43 CRICOS-proved but last read 403; 24 with no identity; 5 with 503. The lock is the only proof of identity |
| T1b Review: title-only identity | 258 | Identity rests on an exact or adapter title, not a code |
| **T1 Release-candidate cohort** | **320** | Intent C1, C2 or W1; page bound with evidence; read 2xx; identity proved by CRICOS code. VU 93, Monash 35, WSU 24, Melbourne 12 |
| T3 Inactive value | 27 | Separate review (not in scope) |

Why T1 is the safe cohort: the binder (`security.coverage_bind_tick_v1`, md5 `c6957b47`, rule W31) never re-scores a page that the reader has proved by code (`cricos_code`) and read, unless the page was refused. So after a release, the binding is held by the platform's own proof, not by the lock. Release changes `coverage_course_pages.basis` from `manual` to `released`; it does not remove the proof.

**Independent successor already observed:** 7 La Trobe courses in the cohort were re-bound to the same URL by the automated AI matcher (`basis = ai_match`, 2–7 Nov) while still locked.

### 3.1 Other AU locks (579, all retained)

| Field | Count | Audit reason recorded | Reading |
|---|---|---|---|
| Course `lifecycle_status` | 160 | Yes: Layer 4 archive (111 "course code on none of the current pages", 49 "no 2026 handbook page") | Genuine business intent. Retain |
| Provider `website` | 336 | No (logged as `set_core` without a reason) | Unresolved. Retain; record the intent |
| Provider `course_finder` | 50 | No | Unresolved. Retain |
| Course `intakes` | 15 (Deakin 12, UNSW 2, RMIT 1) | No lock reason; linked in the docs to IQ-00313 (unsupported Deakin 2028 dates) and the UNSW unsupported-date review | Data-integrity hold. Retain |
| Course `english` | 12 (Torrens 6, Notre Dame 4, TAFE Qld 2) | No; set 17–18 Oct during the English policy decisions | Probable business intent (Decisions 264 and 265). Retain |
| Course `tuition` | 2: Murdoch 096011C (IQ-00111 fee correction); UQ 082629F (hand-entered 56,800, no evidence ID) | No | Murdoch: genuine. UQ: unresolved |
| Provider address and postcode | 2 | No | Unresolved |
| Scholarship `audience` (Kangan, 29 Nov) and `source_url` | 2 | Audience: yes (Platform Admin, PC-20261129-PARALLEL-RESET) | Genuine. Retain |

418 of the 579 have no audit reason. This is a governance gap, not a reason to release: none of them is a pilot candidate.

## 4. Pilot manifest: 5 qualified AU courses (qualification only; no release)

Common to all five:
- Lock pair: both `course_url` and `official_url`, mode `value`, set by `63ba56cb-48d4-4169-98c2-7c4d1f72925b` at the same second.
- Course is active, open to international students and unpublished (formal publication is inactive by design, 7 Nov). Consumers serve it anyway.
- No pending Layer 4 item, no open locked-field update, no page rejection, no page block.
- No year in the bound URL, so the year-rollover rule cannot touch it.

| # | Provider · course | Course ID · provider ID | Lock set (UTC) · audit row | Original intent | Canonical = bound URL | Evidence ID · content hash · text SHA · captured | Identity, audience and quote | Negative case (rejected page) |
|---|---|---|---|---|---|---|---|---|
| 1 | ANU · 086219C Bachelor of Political Science | `e823981f-1551-4036-9338-d4afecb8e26e` · `e47a940d-186f-4a17-bb22-2b794b73248c` | 2026-10-05 03:57:20.388 · log 834 | C1: was bound to an archived 2021 vertical-double page | `https://programsandcourses.anu.edu.au/program/BPLSC` (basis manual, HTTP 200, Firecrawl) | `6bd10e97-cbd6-4f0f-a32e-9fd73ca33c9a` · `18e78562…42b9` · `89d39d25…67a6` · 2 Nov 13:31 UTC | CRICOS-proved. Live page today: "CRICOS code 086219C"; "Annual indicative fee for international students" $54,540.00, matching stored and consumers | `…/2021/vertical-double/bplsc-mling` is inactive, not bound |
| 2 | Builders Academy Australia · 104878C Certificate III in Carpentry | `ee849209-fed7-4830-9919-54596dee6d3c` · `e4289c20-4843-4795-971c-5acaf6b33572` | 2026-10-05 11:19:40.279 · log 2482 | C2: page bound for a course with no prior active link | `https://www.buildersacademy.edu.au/course/cricos-cert-iii-carpentry` (manual, 200, direct) | `74692523-5546-4c0c-875e-c481a9204428` · `825abcb3…3551` · (none) · 5 Oct 11:37 UTC | Stored h1: "Certificate III in Carpentry \| CRICOS Code 104878C". Live: "Tuition Fee: $15,000", under the International Students section | No other official link held; the domestic/combined page named in the reason is not linked |
| 3 | Monash · 120433K Bachelor of Artificial Intelligence | `8e853485-195b-4cfa-9e94-f28fe5914097` · `543b87b8-f0dd-4bc7-80d6-76252cfaabec` | 2026-10-05 04:43:42.066 · logs 203, 2280 | W1 (log 2280): same URL re-set because "adapter apply skips pages bound by hand"; earlier C1 from handbook 2027 | `https://www.monash.edu/study/course/C2005?international=true` (manual, 200, Firecrawl) | `f5d58f3c-736b-4ac8-9d6e-b84500f9bc2f` · `bc499773…f3ab` · `aecb99dc…cf0b` · 2 Nov 09:49 UTC | CRICOS-proved. Stored title: "Artificial Intelligence - C2005 - Study at Monash"; fee 59,640 annual. The live page blocked the $0 fetch (client error); the quote is the reader's record from the stored capture | Not a Sign In or not-found page (the Monash B2 failure mode); `handbook.monash.edu/2027/courses/C2005` inactive |
| 4 | La Trobe · 113571C Bachelor of Nursing (Pathway) | `ab254bfa-a3fc-414e-b70b-b2dd98c58204` · `4f86e09a-557c-4544-a0a3-3eb5dc8468a9` | 2026-10-05 05:00:55.697 · logs 139, 196, 2293 | W1 (logs 196 and 2293): same page re-read twice; earlier C1 from handbook | `https://www.latrobe.edu.au/courses/bachelor-of-nursing-graduate-entry-pathway` (**basis `ai_match`**, re-bound 7 Nov, 200) | `4524fce6-d9d0-4fb5-bd33-97498cb33eb3` · `da1861c5…e7c` · `d1c9d803…eae1` · 7 Nov 07:57 UTC | CRICOS-proved; independent AI-match successor to the same URL. Stored h1: "Bachelor of Nursing (Graduate Entry Pathway)"; read in `studentType=int` view. Live fetch blocked | `handbook.latrobe.edu.au/courses/2027/HB004` inactive |
| 5 | La Trobe · 054041M Doctor of Clinical Science | `ec445eb3-cee4-48b7-984e-15710cde628c` · `4f86e09a-557c-4544-a0a3-3eb5dc8468a9` | 2026-10-05 03:22:59.301 · logs 124, 195 | W1 (log 195): same page re-read; earlier C1 from a 2021 handbook | `https://www.latrobe.edu.au/courses/doctor-of-clinical-science` (**`ai_match`**, 2 Nov, 200) | `20633120-d832-4d98-9213-1b1a77446e9f` · `d65d9f4a…8230` · `64a2359a…aeca` · 2 Nov 15:43 UTC | CRICOS-proved; AI-match successor. Stored h1: "Doctor of Clinical Science (Professional Doctorate)"; international view. Live fetch blocked | `handbook.latrobe.edu.au/courses/2021/hdcs` inactive |

### 4.1 Consumer baseline (read 14:20–14:39 AEDT)

All three consumers serve the bound URL for all five. Website v3 tuition equals Zoho v3 tuition for all five.

| Course | `official_url` (Website, Zoho, Portal) | Website v3 = Zoho v3 tuition | Portal primary fee | md5 Website v3 item · Zoho v3 item · Portal detail |
|---|---|---|---|---|
| 086219C | same | 2026 AUD 54,540 annual | 2026 54,540 | `a4ce4cf5…` · `6f9f3df8…` · `03a70613…` |
| 104878C | same | 2026 AUD 15,000 annual | 2026 15,000 | `47a3f6f2…` · `099a180b…` · `70a7c523…` |
| 120433K | same | 2026 AUD 59,640 annual | 2026 59,640 | `82276c3d…` · `7598c410…` · `a387f82e…` |
| 113571C | same | 2026 AUD 47,200 annual | 2026 47,200 | `6c4f8dd3…` · `0c5e948d…` · `42b27439…` |
| 054041M | same | 2026 AUD 46,200 annual | 2026 46,200 | `a7da75aa…` · `b785f561…` · `7aaed5e5…` |

Functions read: `public.website_v3_course(text)` `47b615d6`, `public.zoho_v3_course(text,text)` `a9288657`, `portal.course_detail_v1(uuid)` `f4d288b1`. The full md5s are in the M3 entry.

### 4.2 Release and rollback (current writer)

- **Release:**
  - Route: `public.admin_course_edit(course, 'release', {"field":"official_url","reason":…})`, md5 `41c45e09`. Requires the Curator role or above; this pilot is reserved for the Platform Admin.
  - Effect: deletes **both** locks of the pair; sets `coverage_course_pages.basis` `manual` → `released`; writes one `manual_edit_log` row; refreshes the search projection.
  - No page read and no spend.
- **Rollback (the supported route is not lock-only):**
  - Route: `admin_course_edit(course, 'set_official_url', {url: <same URL>, reason})`.
  - It re-creates both locks, with a new `set_at`; the original 5 Oct timestamp cannot be restored.
  - It also clears the page's evidence ID, identity and read state, and calls `admin_course_read_now`: one page read, the AI fee reader, and an AI fill for any missing fields.
  - `security.manual_lock_set` is executable by `postgres` only, so there is no UI path that restores just the lock row.
  - **Capture before release:** the lock rows, the `coverage_course_pages` row and the three consumer md5s above.
- **Writers that could move the URL after a release:**
  - `coverage-bind` (every 5 min): protected by W31 for these code-proved pages.
  - `course-relink` (every 10 min): acts only on gone pages; respects `course_page_blocks`.
  - `link-refresh` rollover (every 10 min): excluded, because there is no year in the URL.
  - `layer4-link-accept` (hourly at :41): only on pending Layer 4 link items; none are open.

### 4.3 Two-cycle plan and cost

- **Cycle A (unattended, $0, within about an hour of a release):**
  - At least 12 `coverage-bind`, 6 `course-relink`, 6 `link-refresh` and 1 `layer4-link-accept` runs.
  - Pass: the URL, binding and identity are unchanged; no relink or rollover outcome row; consumer md5s unchanged except the projection timestamp.
- **Cycle B (result-bearing reads):**
  - The next unattended page reads are not due until 3 Jan 2027 (Builders Academy), 31 Jan 2027 (ANU, Monash), 2 Feb 2027 (054041M) and 5 Feb 2027 (113571C).
  - Two result-bearing cycles inside the pilot window therefore need two governed `admin_course_read_now` runs per course, started by the Platform Admin.
  - Cost from the 14-day ledger, for 5 courses × 2 reads:
    - 10 Firecrawl page reads (about 10 credits);
    - fee reader about US$0.0014 per call and other fields about US$0.0003 per call, so under US$0.03 in all;
    - inside the US$5.00 daily cap.
  - Pass: identity stays CRICOS-proved on the same URL in both cycles; any fee, intake or English change is explained by the new capture; consumer parity holds.
- **This is a decision for the Platform Admin:**
  - accept Cycle A plus the natural January–February reads; or
  - authorise the 10 governed reads.

### 4.4 Held (not qualified)

| Course | Why held |
|---|---|
| Swinburne 098493G Grad Cert Cyber Security (C1, CRICOS-proved) | Live page today shows "2027 fees", "Yearly fee", $38,600 with no audience label; stored, and all consumers, serve 2026 AUD 46,990. Audience and applicability not independently confirmed |
| WSU 040992A Bachelor of Arts (C1) | Pre-existing consumer mismatch: Website and Zoho serve 2027 AUD 34,125, Portal detail serves 2026 AUD 32,500 (dual-year defect, section 5). It would confound parity |
| VU 107823E Master of Global Public Health (W1) | The page fee is AU$18,500 **per semester** (basis not admitted); consumers serve the regulator total 72,800 with a derived annual fee of 36,400; Portal shows no fee. Open VU fee-basis case |
| Gordon 109312A Cert III Early Childhood (C1) | Bound slug is truncated ("…educat"); the only read was 5 Oct (direct). Needs a current capture |
| AIM 118156M Bachelor of Music Business (C1) | The audit reason says "rebound from a course-structure page", but the audit row's `before` value equals the bound URL. Original intent is ambiguous |

Pilot acceptance criteria to approve with the manifest:
1. 0 URL changes on the five.
2. Consumer URL parity 3 of 3.
3. No new Layer 4, relink or rejection rows.
4. Lock count falls by exactly 10, and nothing else changes.
5. Rollback is rehearsed on one course only if a criterion fails.

## 5. Fee-year evidence: dual-year discrepancy (per course in the CSV)

- **553** active AU courses hold an active international provider fee for both 2026 and 2027.
  - A further 87 hold other year pairs (2025 and 2026: 83). For these the newest year and the current-year rule pick the same row, so the consumers agree.
- **Consumer disagreement today: 542, not 553.**
  - 542: the search card, Website v3 and Zoho v3 serve 2027; Portal detail serves 2026.
  - 11 agree: in 7 the card amount equals the 2026 row; in 4 the detail rule already returns 2027.
- **Evidence per year:**
  - Both rows carry an evidence ID in all 553.
  - 549 use distinct evidence for the two years; 4 use the same evidence for both.
  - 500 come from different source URLs (a course page for one year, a fee schedule for the other).
- **Is the year stated in the evidence?** Based on the source URL or fee notes.
  - 2027 is stated for 434 courses and unstated for 119.
  - 2026 is stated for 235 and **unstated for 318**. The largest source is "University adapter reading of the course page" (408 rows, Oct captures), where the reader recorded no fee year and 2026 was assigned.
  - Example: La Trobe 113571C and 054041M were read in the `year=2027` fee view (`final_url …#/fees?studentType=int&year=2027`) and are served as 2026.
- **Consequence for the default-year decision:**
  - Under rule A (current calendar year), consumers would serve a "2026" value whose year is not proved in up to 318 courses.
  - Under rule B (newest year), 434 of the 2027 values have the year stated in their evidence.
  - This is evidence for the decision, not a recommendation to change the rule unasked.
- **Suspect rows for the fee owners (flags in the CSV):**
  - **14 where 2027 is lower than 2026:** Melbourne 5 from `2027InternationalFeeTables.pdf` (107556H, 061212E, 061720G, 0100876, 0100877); EQI 082520G and 082521G (28,410 → 17,176 and 19,416, same page); WSU 069280F and 083030G; Swinburne 001742J and 102645C; CSU 103019K; CDU 108090G; AIM 118155A (2027 is `indicative_annual`).
  - 20 with a change over 15%; 20 with a different basis between the years; 59 where neither year's source is the bound page.
- **Top providers:** Melbourne 117, WSU 115, Swinburne 114, ACU 86, CSU 29, Murdoch 19, Federation 16, Flinders 13, Divinity 13.

## 6. Remaining uncertainty

- **Live quotes:** Monash and La Trobe block $0 fetches. Their quotes are the reader's records from the stored capture; the stored `.html.gz` bytes were not re-hashed this session (no storage read from SQL).
- **Intent categories:** these come from regular expressions on the audit reason. Edge cases are visible row by row in the CSV.
- **Non-URL locks:** 418 have no audit reason; their intent is unresolved and they are retained.
- **Fee years:** "year stated" is a text check on the source URL and notes, not a re-read of the evidence.

HANDOVER: calling SS-Programme-Control · responding S1-RM-Design · actual Claude Code, Opus 5.5, effort not exposed · next destination: Platform Admin via SS-Programme-Control (approve or amend the 5-course manifest and choose Cycle B reads; default fee-year rule A or B with the evidence in section 5) · S1-Build (rollback path is not lock-only; fee selector) · fee domain owners (14 lower-2027 rows, Swinburne 098493G audience) · return to S1-RM-Design · Finished: 29 Nov 2026, 14:55 AEDT

---

## 7. Addendum, 29 Nov 2026, 15:20 AEDT: pilot re-ordered to the VU nominations (`PC-20261129-ML-PILOT-PRECHECK`, #1293 comment 7250084652)

The Platform Admin's assignment (14:42) prioritises VU 111080E, 119224G and 117293K, and holds 095618B and 113245F (shared URL `…/advanced-diploma-of-hospitality-management-sit60322/international`) pending identity proof. Read-only, US$0 (3 more $0 public page fetches). Locks still 7,588.

### 7.1 Revised manifest: 5 qualified AU courses (qualification only; no release)

The three VU courses share these facts:
- Provider `bac82321-ded7-4e10-a71d-b18f3ae4d1c7`.
- Lock pair `course_url` and `official_url`, mode `value`, set 2026-10-05 03:51:28.779141 UTC by `63ba56cb-48d4-4169-98c2-7c4d1f72925b`.
- Original intent C1: "Bind the course to the international view of its own page (/international): international fee, start dates, delivery and IELTS".
- Basis `manual`; read 2 Nov 2026, HTTP 200, Firecrawl; identity proved by CRICOS code; evidence source URL equals the bound URL.
- No page rejection or page block; no other course shares the URL.
- One pending Layer 4 item each, field `course_entry_first_read` (an AER first read, created 20 Nov). No pilot writer acts on this item type.

| # | Course | Course ID | Audit row | Bound URL (= canonical, all 3 consumers) | Page evidence ID · content hash · text SHA | Live quote today ($0 fetch) | Negative case |
|---|---|---|---|---|---|---|---|
| 1 | VU 117293K Bachelor of Architectural Design | `4e251295-3345-4698-b78c-c207c2e06506` | 258 | `https://www.vu.edu.au/courses/bachelor-of-architectural-design-nbad/international` | `b875a532-f4d0-41b8-82a9-33577b702629` · `8edc05b3c84d0a23…d327d159` · `6a554ac3…09943` | "CRICOS:117293K"; "Fees for full-time international student (2027): AU$19,500 per semester" | Domestic page `…/bachelor-of-architectural-design-nbad` inactive |
| 2 | VU 111080E Bachelor of Accounting | `2e590dfa-9639-4c06-a8be-a6f00d778dc8` | 256 | `https://www.vu.edu.au/courses/bachelor-of-accounting-bbaq/international` | `1ad32e2e-9dd4-4612-bfa1-d7a200939c5e` · `5aa5b22f1946f355…a339a895355`… · `1452e6da…6fe04e` | "CRICOS:111080E"; "(2027): AU$19,500 per semester" | Domestic page inactive |
| 3 | VU 119224G Bachelor of Applied Music | `35f40d4b-c767-4054-b743-376d52a37861` | 257 | `https://www.vu.edu.au/courses/bachelor-of-applied-music-abam/international` | `d53474fd-083f-4b43-96f1-a8ed06e7d86e` · `a7dc32981fd28748…ddfd71f9` · `f5eb624b…82076` | "CRICOS:119224G"; "(2027): AU$16,200 per semester" | Domestic page inactive |
| 4 | ANU 086219C | as section 4 row 1 | | | | | |
| 5 | Builders Academy 104878C | as section 4 row 2 | | | | | |

On each VU page, the international audience is stated: "As an international student at Victoria University…".

**Consumer baseline (15:10 AEDT).** Website v3, Zoho v3 and Portal give the same URL for all three. Website v3 tuition equals Zoho v3 tuition.

| Course | Tuition served (Website and Zoho) | Portal | md5 Website · Zoho · Portal |
|---|---|---|---|
| 117293K | 2027 AUD 39,000 indicative_annual | 39,000, no year | `232ececc…` · `3f14fcb8…` · `e3c5302e…` |
| 111080E | 2027 AUD 35,000 indicative_annual (**wrong, see 7.2**) | 35,000, no year | `1801ec94…` · `9361ac16…` · `f5f289a6…` |
| 119224G | 2027 AUD 31,200 indicative_annual (**wrong, see 7.2**) | 31,200, no year | `a32d60e3…` · `5719ed55…` · `66e6fcfb…` |

**Release, rollback, writers and the two-cycle plan:** as sections 4.2 and 4.3. The next unattended page read is 31 Jan 2027 for all three VU courses.

**Reserves:** Monash 120433K, La Trobe 113571C and La Trobe 054041M. They are qualified on stored evidence, but their live pages blocked the $0 fetch.

**Held:**
- 095618B and 113245F: shared URL, as Programme Control directed.
- Swinburne 098493G, WSU 040992A, VU 107823E, Gordon 109312A and AIM 118156M: reasons in section 4.4.

**Condition for 111080E and 119224G:** correct their fee first (7.2), or exclude tuition from the pilot's parity measure. The URL lock does not cover tuition, and a release does not change the fee.

### 7.2 Wrong data: 10 VU courses serve the 2026 semester rate as their 2027 fee

- **What is wrong:** each course's only active international provider fee row is labelled 2027 `indicative_annual`, but its amount is 2 × the **2026** per-semester rate.
- **Evidence:**
  - The stored page evidence (2 Nov captures), read by the platform's own reader, holds both lines on every page, for example: "(2027): AU$19,500 per semester … (2026): AU$17,500 per semester".
  - The rows were written on 26 Oct by the AI fee reader from 5 Oct captures. Their notes say "yearly estimate from <2026 rate> per term x full-time load".
- **Scope:** across VU, 49 active courses carry a 2027 semester quote. 36 are correct and 10 are wrong. All 10 equal the 2026 rate exactly. None of the 10 has a tuition lock.
- **Consumers:** Website v3, Zoho v3 and Portal all serve the wrong amount.

| Course | Fee row | Held (2027) | Correct 2027 (2 × semester) | 2026 history (2 × semester) | Page evidence |
|---|---|---|---|---|---|
| 071997F Bachelor of Information Technology | `56b1f1fc-a80d-4bc8-b276-b293fa6cfea2` | 36,800 | 39,000 | 36,800 | `41f4cdb2-80f1-4ac3-90ad-7e2c5030819c` |
| 083306F Master of Project Management | `1e7fb728-25fd-4a41-bed3-eb934caeaa73` | 38,200 | 40,500 | 38,200 | `e3aecbe4-2557-42a8-b1bd-ca367582f72d` |
| 083310K Master of Education | `98b459a4-bba7-4aa2-9544-598211355de4` | 33,800 | 35,500 | 33,800 | `8bb1196b-6b29-4e9d-a970-5a38a1d32f97` |
| 096869G Bachelor of Early Childhood Education | `607a55a1-a989-4b8c-a334-13269274fcf2` | 33,800 | 35,500 | 33,800 | `c6af7114-4e11-4644-940c-f6462d32b154` |
| 103256H Master of Business Analytics | `a041dc81-870c-4cb2-8fca-73b4721e0d30` | 38,200 | 40,500 | 38,200 | `cdcb3999-fff9-429e-9877-96b4947bb322` |
| 103891C Bachelor of Cyber Security | `2615f906-0a20-4027-8816-06ff0a0f0e3e` | 36,800 | 39,000 | 36,800 | `54f90af6-76b2-434d-9f9f-ec90e8fe04b1` |
| 108667D Bachelor of Data Science | `14b28dfd-fc36-4c5a-9a34-4b084a202afa` | 36,800 | 39,000 | 36,800 | `6c9d2359-b0b1-47bf-89e8-d64484947052` |
| 111080E Bachelor of Accounting | `8ecfaa95-1643-48f4-b17b-1dc73169d9e8` | 35,000 | 39,000 | 35,000 | `1ad32e2e-9dd4-4612-bfa1-d7a200939c5e` |
| 116632D Master of Construction Management | `a7e590c7-cee2-4394-80cc-5f34de10e22d` | 38,200 | 40,500 | 38,200 | `b2a62fea-c6fe-4f45-bcce-c3359c904bd3` |
| 119224G Bachelor of Applied Music | `51de53b3-c48f-447d-bf50-369e2d542882` | 31,200 | 32,400 | 31,200 | `d53474fd-083f-4b43-96f1-a8ed06e7d86e` |

- **Not corrected:**
  - No authorised route exists in this lane. The Layer 4 tuition proposal path is S1-Build's and still `HELD:NO_UI_ROUTE` (no proposal function is live).
  - `set_tuition` is destructive and would add a tuition lock.
  - The VU semester-to-annual convention (2 semesters full-time) is the reader's existing rule, applied unchanged here.
- **Next executable action:**
  - S1-Build: correct the 10 rows through the proposal route once it is live. Alternatively, S2-Build: qualify the reader's year selection, because the AI fee reader picked the 2026 line.
  - Then RM1 reads back all three consumers.
  - The Platform Admin's default-year decision does not affect these rows: each course holds only one year.

### 7.3 Unchanged since 13:28 (blocked, no new evidence)

- CQU 084516K: still 2026 AUD 36,720.
- VU 115486F: no provider fee row; served on the regulator total.
- Chisholm: 4 amounts.
- All wait on S1-Build's proposal route (no proposal function live, 0 pending Layer 4 tuition items) and the default-year decision.
- Portal/API year discrepancy: section 5 (542 courses differ today).

---

## 8. DW-07 currency-neutral fee writers: acceptance check, 29 Nov 2026, 15:40 AEDT

Read-only, US$0 (2 more $0 page fetches). s1357 is live as migration `20261201150000` (`cf247_s1357_fee_writer_currency_country_neutral`).

### 8.1 Writers (live definitions)

**Resolver** `security.fee_currency_resolve_v1` (md5 `2fb2f9a0`), called live:

| Input | Result |
|---|---|
| AU provider | AUD |
| NZ provider | NZD |
| CA provider | CAD |
| AU provider with `gbp` | GBP |
| AU provider with `XYZ` | null |
| No provider, no code | null |

**Writers that use it.** In each, the only `'AUD'` literal is an explicit-currency hint, applied when the page text itself says AUD or A$.

| Writer | md5 |
|---|---|
| `provider_rule_admit_v1` | `08e8b061` |
| `fee_rule_run_v1` | `c174698d` |
| `provider_basis_rule_admit_v1` | `574578dc` |
| `svc_coursefacts_apply_record` | `6dc97d1f` |
| `adapter_overwrite_v1` | `c7504120` |
| `layer4_tuition_apply_impl` | `83e3c962` |

**Writers that hold an unknown currency without the resolver:**
- `layer3_tuition_admit_assumed_annual_v1` (`3320c041`) holds a null or inactive code.
- `layer3_tuition_admit_validated_v1` (`16667c6a`) holds an unseeded or disallowed code.
- `coverage_apply_course_v1` (`66dbfd07`) rejects a currency that differs from the country's.

**Residual fixed AUD, outside the s1357 writer set (for S1-Build, not this lane):**
- `svc_layer1_apply_course_regulatory_facts` (`eb7f2b9c`) writes `'AUD'` for CRICOS registered totals. That is correct for the AU register, but the writer is not country-neutral if it is reused.
- `admin_course_edit` `set_tuition` (`41c45e09`) still falls back to `'AUD'` after the provider-country currency. This is already in S1-Build's tuition and currency spec.
- The Layer 3 hold message still says "Australian or New Zealand dollars".

### 8.2 Stored data

- All 193,201 fee rows for AU, NZ and CA (any status) have **0 null currencies and 0 currencies other than the country default**.
- Active rows: AU 90,660, NZ 1,656, CA 752.
- No NZD or CAD row was overwritten.

### 8.3 Writes since the s1357 deploy (from 28 Nov 2026, 20:40 AEDT)

There are 3 active rows and 76 unverified rows. All are AUD and correct for AU.

| Course | Fee row | Writer | Stored | Source evidence | Source amount, currency, basis and year | Website v3 = Zoho v3 | Portal | Result |
|---|---|---|---|---|---|---|---|---|
| Sydney 016237C BSc/LLB | `616fe873-965f-476a-a1e3-8750a67c930d` | AI fee reader | 2027 AUD 59,100 annual | `954af3d5-a357-491e-81aa-77ae0214e692` (`17ecd1ad…`, 28 Nov) | "2027 tuition fees AUD$59,100 … indicative annual tuition fee (per calendar year)" | 2027 AUD 59,100 | 2027 59,100 (card 59,100) | **PASS** (the page says *indicative* annual; stored as `annual`, a DW-08 basis-label point) |
| Sydney 006441D BA/LLB | `583fca64-8a69-4eee-8fd8-a3b60a87949c` | AI fee reader | 2027 AUD 59,100 annual | `528173c7-5401-45fd-b10e-e89ed0a1eeef` (`fcdca35b…`, 28 Nov) | same wording, 2027, AUD | 2027 AUD 59,100 | 2027 59,100 (card 59,100) | **PASS on fee.** Separate gap: `catalogue.courses.course_url` is null while the coverage page is bound |
| WSU 0101782 Master of Laws | `052451c2-48c0-481a-ac32-1d198850ba34` | adapter overwrite | 2027 AUD 41,304 annual | `31476cda-5758-4598-abca-8a78d6a3badc` (`2f233f21…`, 28 Nov) | Stored context: "adapter pattern: 41,304" (no year). The live default view shows only the domestic fee | 2027 AUD 41,304 | **2026 39,337** | **Currency PASS.** Edition not proved (year assigned, not quoted); consumer parity **FAIL** (dual-year rule, DW-08, decision pending) |

The 76 unverified rows (UNE 75, TAFE Queensland 1) are held 2026 adapter readings. Consumers do not serve them, and every one is AUD.

### 8.4 Verdict

| DW-07 criterion | Result |
|---|---|
| No AUD default in the writers; currency is explicit or comes from the provider's country | **PASS** |
| Unknown currency is held | **PASS** at function level (resolver returns null; writers hold it). 0 live occurrences since deploy, so no production event to show |
| Cross-currency retained | **PASS** (0 rows outside the country currency; NZD and CAD intact) |
| AU writes after deploy: amount, currency and canonical storage | **PASS** (3 of 3 active writes; 76 held rows correct) |
| Source edition and basis | Sydney 2 of 2 **PASS**; WSU 0101782 **OPEN** (year not quoted) |
| Website, Zoho and Portal consistency | Sydney 2 of 2 **PASS**; WSU 0101782 **FAIL**, from the protected default-year rule (DW-08), not from currency |
| NZ and CA runtime writes | **OPEN.** No NZ or CA fee written since deploy. Passed to S2-RM-Design (query in 8.5) |

**DW-07 overall: PASS for AU currency-neutral writing.** Final DW-07 acceptance waits on one NZ or CA post-deploy write (S2-RM-Design). The WSU parity failure belongs to DW-08 and the Platform Admin's default-year decision.

### 8.5 Query for S2-RM-Design (NZ and CA)

Run it read-only and repeat the 8.3 checks per row:

```sql
select co.iso_alpha2, f.id, c.course_code, f.fee_year, f.amount, f.currency_code, f.basis, f.status, f.evidence_id, f.updated_at
from catalogue.course_fees f
join catalogue.courses c on c.id = f.course_id
join catalogue.providers p on p.id = c.provider_id
join ref.countries co on co.id = p.country_id
where co.iso_alpha2 in ('NZ','CA') and f.updated_at >= '2026-11-28 09:40:00+00';
```

At 15:40 AEDT it returns 0 rows.

---

## 9. DW-08 fee year, basis and load: VU, ACAP and TAFE NSW qualification, 29 Nov 2026, 16:30 AEDT

- **Scope:** read-only, US$0. No fee, lock or edition changed. Default-year policy not assumed.
- **Correction route:** none is usable today. There is no pending Layer 4 tuition item, and the S1-Build proposal function is not live. `set_tuition` is excluded (destructive, and it adds a lock).
- **Canonical gains this slice: 0.**
- **Not done:** two $0 ACAP page fetches needed an approval nobody answered, so the ACAP figures below are the DOT owner's (#1293 comment 7250963886).

### 9.1 VU: 10 courses with the wrong year (qualified; correction package ready)

What every one of the 10 shares:
- **Source:** the stored page evidence, 2 Nov captures (IDs in 7.2), quotes both lines. Format: "Fees for full-time international student (2027): AU$X per semester … (2026): AU$Y per semester".
- **Currency:** AUD.
- **Basis:** per semester.
- **Load:** full-time. Annual = 2 semesters, the reader's existing VU rule.
- **Total versus annual:** each course has one active row, `provider_current_tuition` with basis `indicative_annual`, labelled 2027. Its amount equals 2 × Y (the 2026 rate).
- **CRICOS registered totals:** kept as they are. Not used to annualise: for example, 119224G holds 71,240, which is not 6 × 16,200.
- **Locks, history, Layer 4:** no tuition lock, no historical row, no pending Layer 4 fee item.
- **Consumers:** Website v3, Zoho v3 and Portal serve 2 × Y as 2027.

| Course | Duration (page) | 2027 per semester | Correct 2027 annual | 2026 per semester (keep as 2026 edition) | Served now | CRICOS total row (preserve) |
|---|---|---|---|---|---|---|
| 071997F | 3 years | 19,500 | 39,000 | 18,400 → 36,800 | 36,800 | `00a7cf55-ba3a-4e66-afbf-4dac1e81ab67` 116,175 |
| 083306F | 2 years | 20,250 | 40,500 | 19,100 → 38,200 | 38,200 | `c46a6b6f-01e9-45b3-9978-2c72a6b1d051` 78,289 |
| 083310K | 2 years | 17,750 | 35,500 | 16,900 → 33,800 | 33,800 | `4ee84819-7422-4f7e-9aaa-9c7f096bbf14` 69,280 |
| 096869G | 3 years | 17,750 | 35,500 | 16,900 → 33,800 | 33,800 | `5a5c0385-ce2b-40da-addd-e08f583f2f62` 106,522 |
| 103256H | 2 years | 20,250 | 40,500 | 19,100 → 38,200 | 38,200 | `624dc373-3f40-4dc2-b28e-1518fad8a7af` 78,289 |
| 103891C | 3 years | 19,500 | 39,000 | 18,400 → 36,800 | 36,800 | `825e447e-d7a0-418c-9444-2677329d2847` 116,175 |
| 108667D | 3 years | 19,500 | 39,000 | 18,400 → 36,800 | 36,800 | `bb68bdb0-7619-4cc4-9eec-97311d2c4a25` 116,175 |
| 111080E | 3 years | 19,500 | 39,000 | 17,500 → 35,000 | 35,000 | `c9007e48-4fc3-49cf-a34f-176956ad9a15` 116,175 |
| 116632D | 2 years | 20,250 | 40,500 | 19,100 → 38,200 | 38,200 | `afebad9b-312f-4241-ba04-ab1bf842788e` 78,289 |
| 119224G | 3 years | 16,200 | 32,400 | 15,600 → 31,200 | 31,200 | `9c767ddb-d5ba-451d-a145-85bbd811f57c` 71,240 |

**Correction (for S1-Build's proposal route):** for each course, two changes.
1. Set the 2027 row (fee row IDs in 7.2) to 2 × X, basis `indicative_annual`, with the page evidence ID.
2. Keep 2 × Y as a separate 2026 row (`provider_current_tuition`, same evidence). Today it exists only as the mislabelled 2027 value, and it must not be lost.

Do not touch the CRICOS rows. This is independent of the default-year decision: once both years are held, the protected rule chooses which one to serve.

### 9.2 ACAP (01328A): 4 courses, held because the year is not proved

| Course | Held now (2026, page reading 29 Sep) | Owner evidence today (DOT AU35 archive `4d404b18…`) | Ratio | Status |
|---|---|---|---|---|
| 103524D Master of Psychology (Clinical) | `f57ce6c0-f894-4045-a803-62acadb41bf1` 56,849 annual | 59,690 indicative annual EFTSL, no year | ×1.050 | **Hold:** probably the next edition, but no year printed |
| 071878B Bachelor of Psychological Science | `39bbd794-3b67-490c-879f-ebdf5cc40109` 29,176 annual | 30,632 indicative annual EFTSL, no year | ×1.050 | **Hold:** same |
| 103525C Master of Professional Psychology (52 weeks) | `80c55d3d-0679-4b69-a012-00b6ee7b4666` 56,846 "annual" (equal to the CRICOS total) | 59,687 **indicative total** | ×1.050 | **Hold.** Basis: the page states a total, stored as annual. Same amount for a one-year course, but the label differs |
| 118229K Master of Business Administration (104 weeks) | `faef5222-1ccb-4fd3-b920-c109b86caced` 22,875 annual (= CRICOS 45,750 ÷ 2) | 30,500 indicative annual EFTSL | ×1.333 | **Basis/load conflict:** the held value matches the register total ÷ 2, not the page. One EFTSL may not equal the MBA's full-time year. Needs the unit load before any change |

- **Consumers:** Website = Zoho = Portal for all four, serving the held 2026 values. No mismatch between consumers.
- **Next action:** the platform needs a dated source for the new edition. The 2027 schedule link is a form landing page, so the amounts can't be dated from it. The fee owner (S1-Data-Gaps) obtains the dated schedule through the existing evidence route. Then one proposal per course adds the new edition and keeps the 2026 row and the CRICOS rows.

### 9.3 TAFE NSW: 3 courses, held because there is no platform evidence

The owner's proof (DOT, #1293 comment 7250719024) is the 2027 International Guide (printed p28) and the 2027 Finance Schedule (p12), both with the year stated. Neither PDF has been captured as platform evidence.

| Course | Held now | Consumers now | Owner 2027 evidence | Basis and load | Status |
|---|---|---|---|---|---|
| 075653J BECEC (`2fa40886-eba5-4742-892d-a58b54b0c333`) | No provider fee; CRICOS total `4e94005f-310d-43ec-b4df-677144c5fe8f` 62,080 (preserve) | Website/Zoho: course total 62,080, derived annual 15,520 (4 years); Portal: no fee | Standard HE20610 four-year route: indicative international total A$67,520 (320 CP) | Total course; ÷4 = 16,880 a year if annualised. The advanced routes (A$50,640, A$42,200 excluding the A$2,110 bridging subject) must not replace the standard route | **Hold:** platform evidence missing; `course_url` null |
| 118573E Diploma ECEC | CRICOS total 17,000 only | Total 17,000, no annual | A$18,070 | 49 weeks, so the whole course is about one year; basis still to confirm (total) | **Hold:** platform evidence missing |
| 119576E Cert III ECEC | 2026 "annual" 12,500 (`9e67a482-9b81-4ca2-a120-ff4e6524bdb0`, page reading); CRICOS 12,500 | 2026 12,500 on all three | A$13,750 (2027 guide) | 49 weeks, whole course: a 2027 **total** row | **Hold:** platform evidence missing. Add 2027; keep the 2026 row |

**Next action:**
1. S1-Data-Gaps (or the DOT receipt route) registers the two PDFs as platform evidence, with their hashes.
2. The same proposals then go through the S1-Build route; the standard-route fee is chosen by programme code, never by the lowest price per CRICOS code.
3. S2-Intakes keeps February and July only.

### 9.4 Summary for DW-08

| Item | Courses | Qualified | Blocker |
|---|---|---|---|
| VU year mislabel | 10 | **10 of 10 qualified** (source year, currency, basis, load and consumers proved from stored evidence) | Correction route (S1-Build proposal) |
| ACAP new edition | 4 | 0: year not printed; MBA load conflict | Dated schedule (S1-Data-Gaps) |
| TAFE NSW 2027 guide | 3 | 0: owner proof only | Platform evidence registration (S1-Data-Gaps or DOT) |
