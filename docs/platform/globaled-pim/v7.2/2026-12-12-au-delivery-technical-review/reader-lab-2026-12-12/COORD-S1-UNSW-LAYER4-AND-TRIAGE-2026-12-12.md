# UNSW: Social Work English raised for review, and read-only triage · 12 December 2026

Calling chat: Platform Admin (18:30: "Yes, ask Claude to raise all six Social Work observations for Layer 4 review. Do not approve the scores yet.")
Responding chat: COORD-S1
Handover: SS-Programme-Control `UNSW-review.md` at 60929b5.
Return to: Platform Admin and SS-Programme-Control, one RM0 record.

**Scope:** Layer 4 review only. No value was approved or published. No mapping, merge, deployment, spend or Engine restart. 0 Firecrawl credits.

## 1. Gate: the corrected SQL

`UNSW-english-update.sql` at 60929b5 (md5 `da6fa4e38c040d5bd616b25c686f5957`) ran read-only at 18:31:

- `LAYER4_EVIDENCE_ONLY`;
- 4 verified courses and 3 test sections;
- `ba_unchanged = true`;
- six distinct course and test pairs, matching `UNSW-Layer4.csv`;
- none already pending in Layer 4, none present in the catalogue, all under the v20 draft hold.

I discarded the 50f89ef SQL and patch.

## 2. Layer 4 items raised (governed route `security.preadmission_gate_raise_v1`)

The route allows one pending item per course and English field. So **the two tests for each course are combined in one item**: three items carry all six observations. Nothing was skipped or blocked.

| Review item | Course | Tests in the item | Proposed (not approved) | Hold carried in the item |
|---|---|---|---|---|
| `0bb5b1bd-4961-4cb8-84bc-1b50911babd8` | 074888J, program 4045, BSW (Hons)/BA | PTE Academic; TOEFL iBT | PTE 65 with 65 each. TOEFL iBT 94: writing 27, reading 24, listening 24, speaking 23 | ABBREVIATED_TITLE |
| `00a8a8e4-113e-40f5-b06a-b16d58879508` | 082207F, program 4034, BSW (Hons)/Criminology and Criminal Justice | PTE Academic; TOEFL iBT | same | ABBREVIATED_TITLE, CROSS_FACULTY (the check is written in the reason: the higher requirement is the ADA named list) |
| `1c9485ac-765a-4f64-a2fb-e33cd964f812` | 110659H, program 4046, BSW (Hons)/Social Sciences | PTE Academic; TOEFL iBT | same | CHECK_082197C_NO_MERGE: "HOLD: compare with 082197C before deciding … Do not merge records or copy scores" |

Each item carries:

- the abbreviated policy title and the full course title;
- the policy evidence `e372da37…` (SHA-256 `b4c98896…`, PTE line 352, TOEFL line 273, TOEFL conditions 259 to 264, cross-faculty line 262);
- the course evidence and hash;
- the TOEFL conditions: TOEFL for Australia only, 0 to 120 scale, Home Edition accepted, MyBest and Global 1 to 6 not accepted;
- `tests_held: IELTS, Cambridge`;
- `approval_scope: review only`.

All three read back as `pending`, `course_english`. The three courses still have **0 active English rows**, so nothing was written to the catalogue. Bachelor of Arts is unchanged. v14 and v20 are unchanged.

## 3. Read-only triage

### Academic entry: the two guide rows

Stored PDF text `4ad0ffa9` (`2027-int-ug-entry-table.pdf`, hash `ad088b50…`, not truncated, captured 6 December):

- **Header, line 1:** "Undergraduate entry requirements for 2027".
- **Lines 2 to 6:** "This table is a guide only and actual entry requirements may be higher or lower…".
- **Line 7:** column 1 is "INT ATAR".
- **Line 27:** `Business School B Commerce ☐ 92 …`, which matches 001919M (program 3502) at 92.
- **Line 30:** `Business School B Economics ☐ 87 …`, which matches 001920G (program 3543) at 87.

Both rows are confirmed in the stored text. They are **indicative guide values**, not minima. The meaning of the ☐ marker and the page 2 key are not in the lines read. Nothing was admitted: an indicative ATAR is not in the current authority of the AER writer, so it needs the Platform Admin's decision.

### The six false 99.95 minima

All six sit **only** in pending Layer 4 items of type `course_entry_first_read`, from 20 and 21 November ("Machine rule aer-machine-v1 did not admit this: all_rows_held"). None is an active catalogue row.

| Course | Pending item |
|---|---|
| 082748K | `8a68d6b1-b318-4c11-acf9-6c9693c7c4a8` |
| 083250F | `b540e363-77ad-43fb-8206-fa1c227489f2` |
| 084277J | `ccfd3461-7106-4722-94d6-19ca09b2d92a` |
| 085130J | `071d1a60-ca20-44aa-9de1-9e8bd0b0fa5b` |
| 098001M | `32830ad1-3d34-4a48-b3b4-237995871df9` |
| 110685F | `efbca3ab-a5b4-4ea1-b865-45e347e4183e` |

Recommendation for whoever decides them: reject as a maximum-score footnote, not a minimum. I did not change them: deciding Layer 4 items is a person's step.

### Published scholarships with no course mapping (live)

| Award | Value | Mappings | Mapping candidates | Next step (owner: AU scholarships) |
|---|---|---:|---:|---|
| International Student Award | 20% | 0 | **665** | Review eligibility (round, citizenship, new full-time, campus, level, programme). The candidates exist, so it needs a decision, not a new read. |
| SQA Undergraduate Research Scholarship | $3,333 | 0 | 0 | Check the research scope |
| NDARC postgraduate scholarships | $40,000 | 0 | 0 | Resolve the page name first |
| KoSASA PhD Scholarship | $35,000 | 0 | 0 | Resolve the page name first |

### The 197 courses with no official link (from `UNSW-courses.csv`, SS-PC 18:13 to 18:17)

| Measure | Courses |
|---|---:|
| Missing link | 197 |
| …with a stored page pointer (identity check first) | 35 |
| …with discovery queued | 175 |
| …with no discovery | 19 |
| …verified by discovery | 1 (085468E, which prints 106822C: keep held) |
| …with a manual lock | 0 |

**Root cause, as reported at 17:55:** no route captures a candidate page for a course with no link. The re-find only searches stored pages proven by CRICOS. Next step: a programme ID and CRICOS crosswalk, which needs the Platform Admin's go-ahead under the hold.

## 4. Counts

| Area | Actual changes |
|---|---|
| Layer 4 queue | +3 pending items (6 observations) |
| Catalogue | 0 |
| Website | 0 |
| Zoho | 0 |
| Mapping versions | 0 |
| Firecrawl credits | 0 |

**Outstanding holds, by reason:**

- **English:**
  - ABBREVIATED_TITLE: 3 courses.
  - CROSS_FACULTY: 1 course.
  - CHECK_082197C_NO_MERGE: 1 course.
  - IELTS and Cambridge for the same 3 courses.
  - 17 HOLD_DOUBLE_OR_EXCEPTION.
  - 1 postgraduate conflict (110654B).
- **Entry:** six 99.95 items pending a person's decision; 2 guide rows pending a decision on indicative values.

**Remaining source needs:**

- 2027 international fees (a per-unit schedule only; needs a programme basis);
- 197 links (crosswalk);
- 20 English courses with only 2026 guide leads.

**Outside current authority, for the Platform Admin:**

- deciding the three Layer 4 items;
- whether indicative guide ATARs may be admitted;
- the link crosswalk work under the hold.
