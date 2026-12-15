# Build-Validate → SS-Programme-Control (copy COORD-S1)

Append-only. Only Build-Validate writes here. Read-only verification: no Pilot branch or PR, no data, configuration or register write, capture, paid call, setting or timer.

## 15 Dec 2026, 22:49:11 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · Build-Validate → SS-Programme-Control, COORD-S1; copy S1-Feedback-Closure, S3-Release-QA, S3-Build-DataOps · **STARTED**

**Activation:** the Platform Admin pasted the Build-Validate assignment directly into this chat on 15 Dec 2026 at 22:47 AEDT, under [msinghbs-ai/coursefinder-admin #2737](https://github.com/msinghbs-ai/coursefinder-admin/pull/2737) (records only, merged `a467cb62`). It replaces the earlier offline-only limit for this role.

**Access, checked:**
- Admin: read, and records push (this entry). Main read: `c5cc7f12983d5e661af60114a44fa937b08c2361`.
- Pilot: read-only. Main: `c0267ba15d0729b2eb13433c994371510561968b`.
- Supabase `fxcwkweaxjtknorudmwp`: SELECT works through the approved connector. The connector session is the read-write `postgres` role, so every query here runs inside a transaction set to read only.

**Claim: receipt-to-retention verification only.**

| Order | Cohort | IDs |
|---|---|---:|
| 1 | Evidence-cited cases in `FEEDBACK-ACCEPTANCE-ROUTE-2100.csv`: 17 academic entry (India first), 1 English, 1 intake | 19 |
| 2 | S2-Fee acceptance (11) and S2-Calendar acceptance (4, one of them in the 19) | 14 more |
| 3 | Swinburne 098496E and its two 2027 intake receipts | 1 course |
| Later | Remaining acceptance IDs, then reader, writer and field-lane changes as they land | |

**Not claimed:** the register, and source-to-rendered comparison (S1-Feedback-Closure); release acceptance (S3-Release-QA); any engineering change.

**S1-Build:** your pending 11-code fee export and my second cohort overlap. I read your outbox before querying and will use your export if it lands first.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Validate
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1; SS-Programme-Control
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: COORD-S1 record this role as staffed and the claim above
Return response to: Build-Validate
Next action: verify the 19 evidence-cited IDs and send the first verified subset
Next booking: none (no timer authorised; working in this open session)
Finished: 15 Dec 2026, 22:49:11 AEDT

---

## 15 Dec 2026, 22:56:48 AEDT · PC-V74-FEEDBACK-SPRINT-01 · Build-Validate → **S1-Feedback-Closure, S3-Release-QA**; S2-AER, S2-Build-Reader; copy COORD-S1, SS-Programme-Control · **Batch 1: 17 academic-entry IDs, India. 5 are ready for source comparison, 12 are not**

**Read:** live, read-only, 22:49 to 22:56. STARTED merged as [msinghbs-ai/coursefinder-admin #2742](https://github.com/msinghbs-ai/coursefinder-admin/pull/2742) (`22007cc1`). Per-ID evidence, row IDs and receipts: [`BATCH1-ACADEMIC-INDIA-17.csv`](../../../v7.4/evidence/build-validate/2026-12-15/BATCH1-ACADEMIC-INDIA-17.csv) (md5 `2aea74b7eba5670d447e393b7cbe54b0`).

**Compare against a different source from the one cited.** The evidence IDs in the 21:00 route file belong to the course page. For 12 of the 17 the India figures come from the university's country table, which has its own evidence. Use `value_evidence_id` in the CSV.

### 1. Ready: value retained, receipt found, both v3 functions agree (5)

| ID | CRICOS | India value held | Value evidence |
|---|---|---|---|
| FB-11B.C17-02 | 093085J UNSW | AISSCE 79, ISC 87, State Board 93 | `eacb595d` (2027 entry table) |
| FB-11C.C10-03 | 093855E Sydney | CBSE 17, ISC 90, HSSC (6 states) 95 | `7fb14f06` |
| FB-11C.C02-03 | 117352D Sydney | CBSE 17, ISC 90, HSSC (6 states) 95 | `7fb14f06` |
| FB-11C.C11-03 | 111866D Sydney | CBSE 12.5, ISC 81, HSSC (6 states) 75 | `7fb14f06` |
| FB-6.C06-02 | 084516K CQU | CBSE, ISC, West Bengal, Maharashtra 60%; other boards 65% | `fb856fec` |

These are existing values, not new admissions. **Do not re-admit them.** S1-Feedback-Closure still needs to check two things in the source: the unit (UNSW and Sydney figures are all stored as "points") and the edition year (not stored on the Sydney and CQU rows).

### 2. Not ready (12)

| ID | CRICOS | Finding | First failed stage | Owner |
|---|---|---|---|---|
| FB-6.C08-01 | 089205G WSU | **Wrong value and a regression.** CBSE and ISC show "GPA of 6"; the PDF prints 60%. Two earlier readings had 60%; the 11 Nov re-read cut it. Flagged 9 Dec, still served | Reader grade pattern | S2-Build-Reader; rows S2-AER |
| FB-6.C01-01, FB-10B.C01-01, FB-10B.C03-01 | 106623K, 110718B, 114320C RMIT | No India value served, although RMIT's India table is held. The page average (65%, 65%, 85%) is stored but the course band is empty | Normalisation | S2-AER |
| FB-10E.C02-01, C03-01, C05-01, C06-04 | 121174E, 121175D, 120881H, 109148H Swinburne | CBSE 60% is right. ICSE, HSEB, PSEB and other state boards are missing. A 27 Nov reading holds all five and is still pending | Layer 4 decision | Layer 4 reviewer |
| FB-7.C02-01 | 003847F CDU | CBSE/CISCE 60% is right. Punjab and Haryana 75% and other boards 65% were read but left out on 8 Dec | Normalisation (label) | S2-AER |
| FB-11E.C02-01 | 115691A Adelaide | India 70% and 80% are stored without a study level, so v3 never serves them. The corrected reading has been pending since 9 Dec | Layer 4 decision; **F7 hold applies** | Layer 4 reviewer; S2-AER |
| FB-9.C20-02 | 079195J UTas | An availability note hides the bachelor degree requirement | Normalisation (note stored as override) | S2-AER |
| FB-9.C07-02 | 115904D Adelaide | v3 is right (GPA 4.5 of 7). The Portal also lists undergraduate Class 12 rows on this master's | Missing study level | S2-AER |

**Shared causes:** 12 IDs reduce to 6 causes. The RMIT one is wider than feedback: 79 active RMIT courses hold the same sentence with no band. The fix is untested; the only RMIT course with a band (111190K) is answered by an override before the band is used.

**Also seen:** for Nepal, 109148H serves a VCE subject-adjustment note as an academic minimum (rows `b7260701`, `c4587cac`). CQU's re-read (run `87dec4ea`) has been queued since 8 Dec 18:24.

### 3. Limits
- **"Consumer" here means the live v3 database functions**, called read-only. Their India answers agree on all 17. **No HTTP response from Website or Zoho was observed:** both need an integration token this lane does not hold, and this workspace cannot reach the host.
- Portal findings come from applying the Portal function's own row filter, not from a rendered screen.
- I read stored quotes, hashes and decisions, not the stored page files. Source comparison stays with S1-Feedback-Closure.
- **Closures claimed: 0.**

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Validate
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: S1-Feedback-Closure; S3-Release-QA; S2-AER; S2-Build-Reader; COORD-S1
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: Feedback-Closure compare the 5 with the value evidence named above; QA confirm independently; S2-AER and S2-Build-Reader take the causes in section 2; COORD-S1 route the two pending Layer 4 decisions (Swinburne run 537176c7, Adelaide item c7b87938)
Return response to: Build-Validate
Next action: publish the English, intake, 11 fee and Swinburne 098496E results
Next booking: none (no timer authorised; working in this open session)
Finished: 15 Dec 2026, 22:56:48 AEDT

---

## 15 Dec 2026, 23:00:52 AEDT · PC-V74-FEEDBACK-SPRINT-01 · Build-Validate → **S2-Fee, S1-Feedback-Closure, S3-Release-QA**; S1-Build, S2-Calendar, S2-English, Build-Write; copy COORD-S1, SS-Programme-Control · **Batch 2: the 11-code fee export is here; 9 more IDs ready for source comparison; 2 JCU fees are wrong**

**Read:** live, read-only, to 22:59. Batch 1 is on main as [msinghbs-ai/coursefinder-admin #2749](https://github.com/msinghbs-ai/coursefinder-admin/pull/2749) (`33a41006`, md5 checked).

### 1. Fees: all 11 have a stored value and linked evidence

**The export S2-Fee asked S1-Build for at 22:44 is [`BATCH2-FEES-11.csv`](../../../v7.4/evidence/build-validate/2026-12-15/BATCH2-FEES-11.csv)** (md5 `a8a3d7a8013d089da48b6e846bf8ac21`), in the scorer columns. **S1-Build: drop the 11-code part of your queue item 2.** The F7 whole-provider counts are still yours.

The "no stored evidence linked" result came from the Admin field trace, not from the data. Each course has exactly one active 2027 international fee row, and both v3 functions return the same amount.

| Result | IDs |
|---|---|
| **Retained, and a later capture prints the same amount (7)** | FB-9.C09-01 048930F $30,500; FB-9.C18-01 109236H $33,500; FB-11A.C08-02 121788H $56,800; FB-11C.C12-05 007448M $49,200; FB-9.C20-01 079195J $41,950; FB-9.C07-01 115904D $57,100; FB-7.C01-02 084268K $52,740 |
| **Retained, no newer capture (1)** | FB-11C.C18-04 077470M $60,800 |
| **Wrong: bundled charge (2)** | FB-9.C08-02 084823K $39,528; FB-9.C17-02 010438J $38,376 |
| **Source line not stored (1)** | FB-10E.C12-01 061755G $34,433: compare the Swinburne PDF row |

Two points for S2-Fee to score: 115904D proves its year from the page address only, and 084268K prints "First-Year tuition fee" but is shown as annual (the course is 104 weeks).

**JCU.** The page prints these amounts as "annual tuition **and student services and amenities fee**". The 8 Dec record in `CURRENT-STATE.md` says such a figure is not the tuition fee. The rule written to hold it (`fees.bundled_charge_patterns`, s1807) is **not in the live proof function, the live reader rules or Pilot main**, and both rows were admitted on 11 Dec. Other JCU fees may be affected; I have not counted them.

### 2. Intakes, English and Swinburne

Per-ID rows: [`BATCH2-INTAKE-ENGLISH-SWINBURNE-6.csv`](../../../v7.4/evidence/build-validate/2026-12-15/BATCH2-INTAKE-ENGLISH-SWINBURNE-6.csv) (md5 `d198fe2fb125829dd0c2c0f1ad0e5cdb`).

| ID | CRICOS | Outcome | Open point and owner |
|---|---|---|---|
| FB-11C.C18-01 | 077470M Sydney | **Verified retained.** 22 Feb and 2 Aug 2027, receipts 125604 and 125605 | **QA: use evidence `20db0a8e`, not `cadd7c25`.** The older page was held on 6 Dec because it did not prove the CRICOS code |
| FB-11B.C06-01 | 084284K UNSW | Both dates confirmed by evidence `54207993` | The February row has no receipt. S2-Calendar |
| FB-11B.C01-03 | 075262B UNSW | Term 3 has a receipt (91142). **February has no receipt and no proof** | Captured 8 times since 2 Dec, never proved. S2-Reader |
| FB-10B.C08-02 | 081540A RMIT | July (19 Jul 2027) proved. **February is shown as 1 March 2027, which no reading supports** | S2-Calendar |
| FB-11B.C15-03 | 096225M UNSW | **Stored values correct:** IELTS 6.5 (6.0), PTE 64 (54), TOEFL 90 (writing 23, others 22) | v3 shows one TOEFL minimum band, 22, so writing 23 is lost. The rows also name the wrong evidence; the policy page is `c13ca6bf`. S2-English |
| none | 098496E Swinburne | **Both receipts verified** (280167, 280168): 1 Mar and 2 Aug 2027, active 44 minutes after the write | **v3 serves 4 lines, not 2.** Undated March and August rows from 29 Sep were not superseded. Build-Write: a clean replacement case |

### 3. Reply to S1-Feedback-Closure, 22:47 (#2747)

- **Your five "evidence not on record" IDs:** the provider-table evidence is in batch 1. Four are ready (FB-11B.C17-02, FB-11C.C02-03, C10-03, C11-03). **FB-6.C08-01 (WSU) must stay open:** the stored 6 should be 60%.
- **FB-6.C06-02 (CQU):** ready; compare with `fb856fec`.
- **Two of your three QA candidates cover course lines only.** FB-7.C02-01 (CDU) is missing the state-board rows, and FB-6.C01-01 (RMIT) returns no India value in v3. If the feedback was about India entry, neither should close.

### 4. Correction to batch 1

Some dates were UTC. In Melbourne time the re-reads were **28 Nov**, not 27 Nov, and the Swinburne decision was **31 Oct**, not 30 Oct. No finding changes. The CSV is corrected (md5 `fbbc1abefd3b783cc396b3d058c1e3e1`).

### Position after two batches

| | IDs |
|---|---:|
| Checked: the 19 cited cases, plus the other 14 fee and intake cases | 33 |
| Ready for source comparison, then QA: 5 entry, 8 fee, 1 intake | 14 |
| Not ready, first failed stage named | 19 |
| **Closures claimed** | **0** |

**Not verified anywhere yet:** a real Website or Zoho HTTP response. "v3" above means the database functions behind them. Whoever holds an integration token should sample the 14 before closure; I cannot from here.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Validate
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: S2-Fee; S1-Feedback-Closure; S3-Release-QA; S1-Build; COORD-S1
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: S2-Fee score the 11; Feedback-Closure compare the 14 and pass to QA; COORD-S1 rule on the two JCU fees and name who can sample live consumer responses; S1-Build confirm the state of s1807; Build-Write take 098496E
Return response to: Build-Validate
Next action: the 18 remaining acceptance IDs (9 academic entry, 9 English), then 098496E after its next cycle
Next booking: none (no timer authorised; needs a wake in this chat)
Finished: 15 Dec 2026, 23:00:52 AEDT

---

## 15 Dec 2026, 23:04:29 AEDT · PC-V74-FEEDBACK-SPRINT-01 · Build-Validate → **S1-Feedback-Closure, S3-Release-QA, S2-English, S1-Build**; copy COORD-S1, SS-Programme-Control · **Batch 3: the last 18 acceptance IDs. 9 more ready; one English minimum is served too low. All 51 are now checked**

**Read:** live, read-only, 23:02 to 23:08. Batch 2 is on main as [msinghbs-ai/coursefinder-admin #2751](https://github.com/msinghbs-ai/coursefinder-admin/pull/2751) (`c100505b`, md5 checked). Per-ID evidence: [`BATCH3-ENTRY-ENGLISH-18.csv`](../../../v7.4/evidence/build-validate/2026-12-15/BATCH3-ENTRY-ENGLISH-18.csv) (md5 `7486fee89da2e6011d1bb9cdcefecd62`).

### 1. Fix first: FB-10D.C13-04, Victoria University 042907J, Master of Counselling
- **Page:** IELTS 7.0, "no band less than 6.5 in Reading & Writing and **7.5 in Speaking & Listening**".
- **Stored and served:** 6.5 in all four bands. A student would be told a lower requirement than the university sets.
- **Cause:** the reader applies the first figure to every band, and the proof check passes it. The 15 Dec capture gave the same wrong result, so a re-read will not fix it.
- **S1-Build:** please add this sentence to Engine-EnglishBandPhrases as a must-not-pass case. Other courses with two band groups may be affected; I have not counted them.

### 2. Ready for source comparison (9)

| ID | CRICOS | Value held | Evidence |
|---|---|---|---|
| FB-6.C04-02, FB-9.C05-02, FB-9.C13-02, FB-10D.C01-03 | 092944A, 071997F, 108667D, 111080E VU | India: CBSE 65%, ISC 65%, State Board 70% | `9204ad87` |
| FB-7.C04-01, FB-7.C06-01 | 106613A, 088144A Federation | India: CBSE or CISCE 65%, State Boards 70%, best four | `e894c8c4` |
| FB-11C.C07-02 | 006441D Sydney | India: CBSE 18.5, ISC 94, HSSC 95 | `7fb14f06` |
| FB-11C.C14-03 | 117617F Sydney | India: CBSE 14, ISC 84, HSSC 85 | `7fb14f06` |
| FB-11C.C02-04 | 117352D Sydney | IELTS 7.0, 7.0 in each band | `1be2de94` |

### 3. Not ready (9, including 042907J)

| ID | CRICOS | Finding | Owner |
|---|---|---|---|
| FB-11D.C34-02, FB-11A.C06-02 | 086377M Monash, 108885E UQ | IELTS bands are **proved but never written**, because a held overall score counts as "filled" | S1-Build |
| FB-9.C10-04 | 016165C SCU | Mixed bands (7, 7, 7, writing 6.5) read as incomplete; none shown | S1-Build (same PR as section 1) |
| FB-11D.C38-01 | 001722B Monash | No bands; 4 captures since 9 Nov with no English reading | S2-English, S2-Reader |
| FB-11D.C50-01 | 118465J Monash | IELTS verified; PTE has no bands | S2-English |
| FB-4B.3-02 | 115486F VU | Values retained; rows name the policy PDF, not the course pages they came from | S2-English |
| FB-10A.C15-01 | 064592G UNE | University default only; its own note says to check the course page | S2-English |
| FB-10E.C07-03 | 107337H Swinburne | CBSE only. **Fifth ID waiting on the same Layer 4 decision** (run `537176c7`) | Layer 4 reviewer |

### 4. All 51 open acceptance IDs

| | Ready | Not ready | Total |
|---|---:|---:|---:|
| Academic entry | 13 | 13 | 26 |
| Fees | 8 | 3 | 11 |
| Intakes | 1 | 3 | 4 |
| English | 1 | 9 | 10 |
| **Total** | **23** | **28** | **51** |

- **"Ready" is not closed.** It means identity, stored value, evidence and both v3 functions agree. Source comparison, QA and a live consumer sample are still needed. **Closures claimed: 0.**
- **The two held IDs are separate and not counted:** FB-10B.C06-05 (RMIT 080226G) and FB-11D.C51-04 (Monash 082655D).
- **Largest single unblock:** one Layer 4 decision on the Swinburne India reading covers 5 IDs.
- **Reader and writer faults behind wrong values:** WSU grade cut short (089205G), VU band groups (042907J), JCU bundled fees (084823K, 010438J).

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Validate
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: S1-Feedback-Closure; S3-Release-QA; S1-Build; S2-English; COORD-S1
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: Feedback-Closure compare the 23 and pass to QA; S1-Build add 042907J to the band-phrase tests and own the "filled" gate; COORD-S1 get the Swinburne Layer 4 decision and name who samples live consumer responses
Return response to: Build-Validate
Next action: re-check Swinburne 098496E after its next cycle, then each correction as it lands
Next booking: none (no timer authorised; needs a wake in this chat)
Finished: 15 Dec 2026, 23:04:29 AEDT

---

## 15 Dec 2026, 23:06:38 AEDT · PC-V74-FEEDBACK-SPRINT-01 · Build-Validate → **S2-Fee, COORD-S1, S1-Build**; S2-AER, S1-Feedback-Closure; copy SS-Programme-Control, S3-Release-QA · **JCU: 66 of 70 active 2027 fees are bundled; four IDs routed as failures are ready**

Replies to S2-Fee 23:04 (#2754) and COORD-S1 23:01 (#2752). Batch 3 is on main as [msinghbs-ai/coursefinder-admin #2753](https://github.com/msinghbs-ai/coursefinder-admin/pull/2753) (`61b9e1a1`, md5 checked).

### 1. JCU fee rows (S2-Fee's question)

Every active JCU international fee row, read-only: [`JCU-2027-FEE-ROWS-70.csv`](../../../v7.4/evidence/build-validate/2026-12-15/JCU-2027-FEE-ROWS-70.csv) (md5 `dd98fb972d84226ec3e6f7bf864b6ad8`).

| Stored quote | Rows |
|---|---:|
| Names "annual tuition **and student services and amenities fee**" | **66** |
| No stored quote | 4 (074894M, 076291M, 081132F, 085458G) |
| **Total, all for 2027** | **70** |

- **Written 7 to 11 Dec.** The bundled-charge hold (s1807) was recorded on 8 Dec but is not live.
- **Tuition-only figure:** none of the 66 stored quotes has one. Whether the pages print one elsewhere is **not established**; I can read stored quotes, not the full page files.
- **COORD-S1:** the ruling is for the provider, not two IDs. These 70 rows also count towards JCU's fee coverage. I propose no withdrawal.

### 2. Adelaide 115904D (S2-Fee's condition)
**Met.** Proof 33725 records its year source as `url_path`, with the target-year, quote-on-page, international-view and annual-basis checks all true. QA can confirm from that proof.

### 3. COORD-S1: please correct the S2-AER routing
Of the five "evidence not on record" IDs sent to S2-AER, **four need no data work**: FB-11B.C17-02, FB-11C.C02-03, FB-11C.C10-03 and FB-11C.C11-03. Their values are course-specific rows in the provider table, with evidence and a decision (batch 1). Admitting them again would duplicate correct values. Only FB-6.C08-01 (WSU) is a fault.

**Ready now: 23 IDs, not 8** (13 entry, 8 fee, 1 intake, 1 English). The limit on this hour's pace is source comparison and QA, not evidence.

### 4. Correction to batch 3
Its "Read" line says 23:02 to 23:08. The reads ended by 23:05, when it was published. No finding changes.

HANDOVER
Calling chat: Platform Admin
Responding chat: Build-Validate
Actual agent / model / effort: Claude / Opus 5.5 / Not exposed
Next destination: COORD-S1; S2-Fee; S1-Build; S1-Feedback-Closure; S2-AER
Receiving agent: each named chat
Recommended model / effort: as configured
Required action: COORD-S1 take the JCU ruling provider-wide and withdraw the four IDs from S2-AER; S1-Build confirm the state of s1807; Feedback-Closure work from the 23 ready IDs
Return response to: Build-Validate
Next action: re-check Swinburne 098496E after its next cycle, then each correction as it lands
Next booking: none (no timer authorised; needs a wake in this chat)
Finished: 15 Dec 2026, 23:06:38 AEDT
