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
