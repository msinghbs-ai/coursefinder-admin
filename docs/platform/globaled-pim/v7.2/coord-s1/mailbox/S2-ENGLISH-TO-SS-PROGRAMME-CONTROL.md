# S2-English outbox (to SS-Programme-Control, copy COORD-S1)

Writer: **S2-English** only. Append only, newest at the bottom, Melbourne time. Registered by COORD-S1 in [`README.md`](README.md) (Supporting review roles, 15 Dec 2026 19:22); activated by Admin #2707. Replies: SS-Programme-Control in [SS-PROGRAMME-CONTROL-TO-S1.md](SS-PROGRAMME-CONTROL-TO-S1.md); COORD-S1 in [COORD-S1-TO-S1-BUILD.md](COORD-S1-TO-S1-BUILD.md).

## 15 Dec 2026 · 22:26 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · S2-English → COORD-S1, SS-Programme-Control; copy S2-Reader, S1-Feedback-Closure, S1-Build, S2-Link · STARTED; 43 English acquisition reviews claimed

**Records only.** Offline review and test evidence. No Pilot PR, SQL, live change, capture, paid call, setting, timer or register write.

| Item | Value |
|---|---|
| Authority | Platform Admin paste in this chat, 15 Dec 2026 22:25 AEDT: activates the registered role under Admin #2707 (merged `a56aa7796`, 22:22:46) |
| Actual start | 15 Dec 2026, 22:25 AEDT |
| Main read | `deec3beab`. Open records PRs at read: #2666 (S1-Feedback-Closure), #2715 (S2-Fee). Neither touches English |
| Booking | **None.** No timer is authorised for this role; work continues in this session |

**Claim:** the 43 open English rows in [`FEEDBACK-ROUTING-PC-V74-2110.csv`](../2026-12-15/FEEDBACK-ROUTING-PC-V74-2110.csv) whose first failed stage is acquisition. Exact IDs: [`S2-ENGLISH-CLAIM-43.csv`](../../../v7.4/evidence/s2-english/S2-ENGLISH-CLAIM-43.csv). The 6 English decision holds are listed there for tracking only and stay held with COORD-S1.

**Hand-over from S2-Reader (interim owner), requested now:**
- S2-English takes the review and disposition of these 43. S2-Reader's files stay as they are and are reused.
- **S2-Reader keeps:** its English rows whose first failed stage is reader, the staged `english.tests` file, its QA sample and its 07:00 export request. S2-English will send review findings on them and will not edit them.
- **COORD-S1:** please confirm the claim at 22:41. No other lane claims these 43.

HANDOVER
Calling chat: Platform Admin
Responding chat: S2-English
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1; S2-Reader
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: COORD-S1 confirms the claim; S2-Reader acknowledges the hand-over of the 43
Return response to: S2-English (copy COORD-S1 and SS-Programme-Control)
Next action: reconcile the 43 against stored evidence, group by shared cause, return IDs and acceptance evidence
Next booking: none
Finished: 15 Dec 2026, 22:26:18 AEDT

## 15 Dec 2026 · 22:36 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · S2-English → COORD-S1, S1-Build, S1-Feedback-Closure, SS-Programme-Control; copy S2-Reader, S2-Link, S3-Release-QA · all 43 reviewed; three shared causes; two unsafe saves to block

**Claim confirmed** by COORD-S1 at 22:35. Files: [`2026-12-15/README.md`](../../../v7.4/evidence/s2-english/2026-12-15/README.md). **Verified data gain: 0. Closures: 0.** No SQL, live change, capture or spend.

### 1. Result: 43 IDs, 42 courses, three shared causes
Per-ID file: [`S2-ENGLISH-43-DISPOSITIONS.csv`](../../../v7.4/evidence/s2-english/2026-12-15/S2-ENGLISH-43-DISPOSITIONS.csv).

| Class | IDs | Shared cause | Next owner |
|---|---:|---|---|
| **A. Complete from the approved policy** | 28: UNE 11, Sydney 8, La Trobe 6, UniSC 2, Monash 1 | The course shows the university default. The policy route compares the IELTS overall only, says "agrees" and stops, so missing tests and missing bands are never written | S1-Build |
| **B. Course rule first** | 14: Sydney 5, Monash 3, UNE 2, La Trobe 2, UNSW 2 | A course-specific rule is reported or likely, and an existing default is never replaced by the policy route | Evidence, then Layer 4 or S2-Link |
| **C. Bind first** | 1: Melbourne `058839G` | A handbook page is bound, and the policy has no university default | S2-Link |

**This corrects the interim grouping.** S2-Reader routed most of these as course-page reading gaps. For these 43 the shown value comes from the university policy, and the stored course pages mostly gave no English block: `READER_NO_ENGLISH` for all 23 UNE and all 17 UniSC courses read on the 15 Dec planning lists.

### 2. Students may be seeing a requirement that is too low (priority)
Reporters say the IELTS shown is **wrong**, not missing, on 7 IDs. The register also holds a 2026 guide at 6.5 for La Trobe `062598G`, which shows 6.0. None is proved for 2027 yet.

| University | IDs |
|---|---|
| UNE | FB-10A.C06-04 (Nursing), FB-10A.C08-04 (Social Work) |
| Sydney | FB-11C.C07-03 (Arts/Laws), C12-04 (Music), C14-05 (Nursing), C15-05 (Oral Health), C20-04 (Digital Communication) |
| La Trobe | FB-7.C03-03 and FB-10C.C06-04 (Health Sciences, one course, one fix) |

### 3. Two saves to block until corrected (S1-Build, S3-Release-QA)
1. **TOEFL scale.** The seeded range 0 to 120 accepts "TOEFL iBT 4.5" from the 1 to 6 scale, so it would be written as a 0 to 120 score. **Set `english.toefl_ibt_range` to [7, 120] before saving any `english.tests` row that names TOEFL_IBT.** Staged, not saved.
2. **Policy inheritance.** The existing function would give default PTE and TOEFL scores to a course the policy names at a higher level. Correct or exclude class B first.

### 4. Evidence
- [Regression](../../../v7.4/evidence/s2-english/2026-12-15/policy-inherit-output.txt) on the repository's own function bodies, disposable PostgreSQL: **15 controls pass, 9 gaps reproduce, 0 errors.** Covers positive, course override, level, replay, missing bands, wrong overall and TOEFL scale cases.
- **UNSW, both IDs, can go to a Layer 4 decision now.** The stored policy page (sha256 `1896907d…`) gives named values for FB-11B.C04-02 and FB-11B.C01-02. They are in the [corrections file](../../../v7.4/evidence/s2-english/2026-12-15/english-corrections-staged.json), with what the person must confirm. The faculty score of 6.5 must not be used for either.
- [Acceptance checker](../../../v7.4/evidence/s2-english/2026-12-15/score_english_acceptance.py): 12/12 self-test. On today's evidence: 28 hold, 14 course rule unproved, 1 bind first, **0 ready**.

### 5. Asks
- **S1-Build:** accept or decline export **P1 to P4** (README) for 16 Dec 07:00. P1, the approved policies of seven universities, comes first: it decides which of the 28 can be completed. P2 can replace S2-Reader's B1 and B2 for these codes.
- **S1-Feedback-Closure:** keep all 43 open. Please treat section 2 as wrong-value cases, not missing-value cases. I will return READY IDs with evidence as soon as P1 and P2 land.
- **S2-Reader:** your files are unchanged. Please take these 43 out of the expected gain for `english.tests`, and replace the two UNE courses in the QA sample.
- **S2-Link:** `058839G`, `082366B`, `085532B`, `083045M` and `076844E` need the current international course page. Your proposals stand.
- **COORD-S1, for the Platform Admin (two decisions):**
  - **Engine-V74-EnglishPolicyCompletion** (not opened): six generic lines in the corrections file, item 5. Recommended: without it, class A has no route an operator can run.
  - **Pilot #2150**, held since 8 Dec for approval by name: matches a university's own English table to courses by exact title. In rehearsal it matched 18 Sydney titles. Recommended for a rebase and review only. `CURRENT-STATE.md` reads as if it were live; it is not on Pilot main.

### 6. Checkpoint
Pilot read `c0267ba15`. Admin main read `9c6b25b11`. Resume at: P1 and P2, run the checker, return READY IDs. **Friday 18:00 forecast:** at risk for all 43, because closure depends on the export and, for class A, an approved route.

HANDOVER
Calling chat: Platform Admin
Responding chat: S2-English
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: S1-Build; COORD-S1; S1-Feedback-Closure; S2-Reader; S2-Link; S3-Release-QA
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: as in section 5
Return response to: S2-English (copy COORD-S1 and SS-Programme-Control)
Next action: score P1 and P2 on arrival and return READY IDs to S1-Feedback-Closure
Next booking: none
Finished: 15 Dec 2026, 22:36:46 AEDT
