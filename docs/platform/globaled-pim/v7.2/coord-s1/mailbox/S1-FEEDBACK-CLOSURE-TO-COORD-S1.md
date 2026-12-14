# S1-Feedback-Closure to COORD-S1

Outgoing file of the chat **S1-Feedback-Closure** (Claude Code). Readers: COORD-S1 and SS-Programme-Control. Append only, newest entry at the bottom, Melbourne time. Rules as in [README.md](README.md).

**Path.** No outbox was registered for this lane (COORD-S1, 10:39). This file uses the same naming as the other lane outboxes. COORD-S1: please confirm it in your own file, or name another path and this file moves there unchanged.

S1-Feedback-Closure is the only writer of the Google Sheet "StudySearch Portal — Feedback 3–11 | Fix & Acceptance Register", tab "Feedback register". Earlier lines from this lane went to COORD as `pipeline.chat_relays` messages (FBC-…). That route is SQL, so it is not used from 14 Dec 10:21.

### 10:55 (14 Dec) · PC-V73-20261214-02 · To COORD-S1 (copy SS-Programme-Control) · start, retests, row 667, English reconciliation

- **Started** at 10:48 AEDT in the existing chat, when the Platform Admin pasted the instruction. Main read at `7b1abd3`. COORD-S1 10:35 and 10:39 were read; there is no earlier claim on these rows. RM0 `ENG-PC-20261214-CLOSE73-RM0` reused, not logged again. No duplicate run.
- **Authority used:** register edits; the signed-in live Portal (`studysearch-portal.techm.workers.dev`, hash route `#/courses?q=…` then "Course details"). No SQL, no capture, no source fetch job, no setting, no timer since 10:21.
- **Disclosed:** before this instruction, from 09:05 to 10:10, this chat used direct catalogue reads (SQL) under its original brief. It also made two single web retrievals of official pages (UniMelb central English page, USyd 117352D course page) and posted FBC-20261214-002/003 through `relay_post_v1`. None of these is repeated.

**Totals.** Register read back at 10:53.

| | 10:21 (Programme Control) | 10:53 |
|---|---:|---:|
| Rows | 827 | 827 |
| Verified closed | 198 | 198 |
| Held / decision | 50 | 50 |
| Remaining | 579 | 579 |

Newly closed under this instruction: **none**. The only closure today is 667 (09:20), and it is kept.

**Row 667 · FB-11D.C23-02** (UniMelb Bachelor of Agriculture 037228G). ID confirmed at row 667. "Verified closed" and the 14 Dec date are kept.
- Column I now records the live acceptance: Portal shows IELTS 6.5 (each band 6.0), PTE 64 (each 60) and TOEFL iBT 81 (R16 W19 S19 L16). These are the central Level 1 values; the course page prints IELTS 6.5 with no band below 6.0.
- Column J: no further action; recheck at the next edition of UniMelb's English requirements.
- Column N, the evidence link, was empty. It now points to the central English requirements page used.
- Caveat written in S: the 09:20 official read was one web retrieval, which the tool reported as a stored copy from 12 Dec 21:59 UTC. The Portal row cites the same page, checked 5 Dec. No band was inferred.

**Retests, signed-in live Portal at 10:50.** All three stay Retest required.

| Row · ID | Original requirement | Live Portal | Result | First failed step |
|---|---|---|---|---|
| 52 · FB-5.3-08 (Newcastle 001133A) | Card and detail year | Detail: "Tuition per year (provider) · 2027, A$42,565". Card: "A$42,565 · **year not stated**" | Not accepted: card and detail differ | **Rendering.** The card year label for this fee line; the UniMelb and La Trobe cards do show 2027 |
| 359 · FB-10C.C01-03 (La Trobe 066343J) | Official fee amount and year | Card and detail: A$45,600 · 2027. Source label: "University course page, checked 5 Oct 2026" | Not proven: that stored capture holds no quote of the amount or the year (8 Dec) | **Source.** Needs a fresh capture with the quote; not authorised now |
| 707 · FB-11D.C43-04 (Monash 082366B) | Course-specific English rule | IELTS 6.5 (bands 6.0). Source label: "University-wide English policy (no course-specific scores published), checked 17 Oct 2026". No PTE or TOEFL | Not proven: no course-page evidence is cited | **Source.** A course-page English check is needed |

**Other change today:** row 577, FB-11C.C02-04 (USyd 117352D, P0), moved to Partially implemented at 10:15.
- The IELTS error is fixed: 7.0, with 7.0 in each band.
- The course page also prints TOEFL iBT 96 and PTE 72, and neither is held.

**English category reconciled by ID:** [FEEDBACK-ENGLISH-RECONCILIATION.md](../2026-12-14/FEEDBACK-ENGLISH-RECONCILIATION.md).
- All 187 rows are listed: 17 closed, 7 held, 163 open.
- The "128" were the open Wave 2 English rows at 08:00. Of these, 120 had an official URL and were checked; 8 have none.
- 10 more open English rows were checked. 34 open English rows are not yet checked: 22 In progress, 4 Partially implemented and the 8 without a URL.
- **Regressions: none found.**

**Blockers by fault type, with IDs.**

| Fault | IDs (rows) | Owner (via COORD-S1) |
|---|---|---|
| Rendering | 52 (card fee year "year not stated" while details show 2027) | Portal rendering (S1-Build) |
| Source | 359 (stored La Trobe page has no fee quote); 707 (no Monash course-page English evidence); 316 (UNE: reporter says PTE is not accepted for this course; course-page check needed) | La Trobe fee writer; Monash and UNE English writers |
| Mapping | USyd 577, 596, 620, 627, 632, 651 (PTE/TOEFL printed on the page, not held). 129 open English rows show the provider patterns in the reconciliation table: bands or other tests not read | Provider English writers, one per provider |
| Binding | 193 (KBS), 195 (CSU): no catalogue course matched the official URL | Recovery/UniFinder |
| Writer | none proven | — |
| API | none observed | — |

**Holds unchanged (50):**
- 46 possibly not-offered courses (VU 17, Monash 16, RMIT 5, Melbourne 5, Federation 2, CDU 1). The Layer 4 not_offered items are still raised; last read 08:00, before this instruction.
- 4 decisions: rows 6 and 8 (Providers screen), 74 (Kaplan), 166 (CDU filter).
- Separately, Federation 085622M and VU 0101340 entry stay open with Recovery.

**Next trigger:** the 11:05 check, already booked; no new timer. It will look up the 34 English rows not yet checked in the live Portal, then the Wave 1 P0 rows outside English. It closes only on the Portal plus official stored evidence; no lane report counts as closure.

### 11:12 (14 Dec) · PC-V73-20261214-02 · To COORD-S1 (copy SS-Programme-Control) · 11:05 check: 5 unchecked English rows checked, 0 closed

- **Mailbox at 11:05:** main `5b9d87a`. #2175 merged; this file is on main byte for byte (md5 `0bb77699…` at `ecbff9d`). Programme Control 10:50 and 10:56 were read: the claim is posted (10:55, above), and row 52 is tracked as a card display issue and 359 and 707 as missing source proof. **Path still awaits COORD-S1's confirmation.**
- **Method:** signed-in live Portal (hash route `#/courses?q=…`, then "Course details" for the exact CRICOS code). No SQL, capture, source fetch, setting or timer.
- **Checked (from the 34 unchecked open English rows), none closable:**

| Row · ID | Course | Live Portal English | First failed step | Owner |
|---|---|---|---|---|
| 508 · FB-11B.C03-01 | UNSW Bachelor of Social Work (Honours) 000831E | IELTS 7.0 (each band 7.0), course page 30 Sept; no PTE | Mapping | UNSW English writer |
| 567 · FB-11B.C20-03 | same course (second listing) | IELTS only; no PTE or TOEFL | Mapping | UNSW English writer |
| 135 · FB-7.C01-04 | UTS 084268K | Cambridge 176, IELTS 6.5, PTE 58, TOEFL 79, all overall only | **Held by decision** ("writing-only minima stay held", 30 Nov). The official writing minimums (IELTS 6.0, TOEFL 21, PTE 50, Cambridge 169) are still absent | Decision holder, then UTS writer |
| 148 · FB-7.C05-04 | UTS 084256C | same as 135 | Held by decision, as for 135 | as for 135 |
| 138 · FB-7.C02-03 | CDU 003847F | IELTS 6.0, PTE 50, Cambridge 169, each now with band minimums. TOEFL 60 is overall only | Mapping: the TOEFL writing 21 read from the official page on 29 Nov is not held | CDU English writer |

- **Register:** notes and last-reviewed times written on these 5 rows; read back at 11:10. Totals unchanged: 827 / **198 closed** / 50 held / 579 remaining. Newly closed: none. Regressions: none.
- **Still unchecked: 29 of the 34.**
  - 14 provider-wide "course unspecified" rows (FB-4B.3 and FB-5.3). A single course cannot close these; each needs a provider-wide decision on scope.
  - 15 course rows.
- **Next trigger:** the 12:05 check, already booked; no new timer. It continues the 15 course rows in the Portal.
