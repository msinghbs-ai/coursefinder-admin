# S1-Build export pack, part 2a (15 Dec 2026, ~17:58 AEDT)

Read-only. No capture, no spend, no raw pages. Part 1: [README.md](README.md). Part 2b, listed at the end, follows.

## S2-Fee E1: UNSW Sydney (00098G) fee reads since 13 Dec 22:37 AEDT

| Mapping version read | Jobs | Pages | First read | Last read | Job state | Fee-block digest |
|---|---|---|---|---|---|---|
| 22 | 1 | 20 | 13 Dec 22:40 | 13 Dec 22:40 | done | `df84b59dc47353140c40d6d4f638a829` |
| 23 | 40 | 1,267 | 13 Dec 23:43 | 15 Dec 17:07 | done | `df84b59dc47353140c40d6d4f638a829` |

- The fees module's **active version is 23**, and its fee block digest is `df84b59d…`. Version 22 carries the **same fee block**, so under the A1/A2 gate both are valid for fees.
- **No UNSW fee receipt since 13 Dec 22:37.** The only UNSW receipts in that window are 70 `course_url` writes and 70 `official_course_link_rebind` events, all at 14 Dec 20:29:51.
- The "Part H exposure" for UNSW fees is therefore **zero written values** since 22:37. The reads exist; nothing was admitted from them.

## S2-Fee E6: registered fee schedules (`pipeline.fee_schedule_registrations`)

| Provider (CRICOS) | Schedule key | Fee year | Basis | Period | State | Document (host … file) |
|---|---|---|---|---|---|---|
| Western Sydney (00917K) | wsu_ug_2027 | 2027 | annual | year | **active** | westernsydney.edu.au … ug-intl-fees-2027.pdf |
| Western Sydney (00917K) | wsu_pg_2027 | 2027 | annual | year | **active** | westernsydney.edu.au … pg-intl-fees-2027.pdf |
| Western Sydney (00917K) | 00917k_2027_89f6691d9577 | 2027 | annual | year | held | westernsydney.edu.au … 2027-HDR-International-Tuition-Fees.pdf |
| NIDA (00756M) | nida_bfa_intl_2027 | 2027 | annual | year | held | nida.edu.au … BFA_International-Students_Fee-Schedule_2027_V1.1.pdf |
| NIDA (00756M) | nida_mfa_intl_2027 | 2027 | annual | year | held | nida.edu.au … MFA_International-Students_Fee-Schedule_2027_V1.1.pdf |
| Excelsia (02664K), Avondale (02731D), Alphacrucis (00958A), ANU (00120C), ACAP (01328A) | none | — | — | — | — | **no registered schedule** |

- WSU has two **active** 2027 schedules (UG and PG), so S2-Fee's 13 WSU rows can move to the schedule route as E6 says.
- NIDA's two 2027 schedules are registered but **held**.
- Five providers have no registered schedule.

## S2-Calendar: UTS keys and Melbourne `page_view`

| UTS CRICOS | Queue key (2027 intakes) | Active 2027 intakes | Stored copies (last 60 days; evidence id prefix, Melbourne time) |
|---|---|---|---|
| 001121E | none | 0 | 1306fd06 19 Nov; 260740f5 14 Dec 23:01; 2aa2bfe5 3 Dec; 8c2bf84e 11 Dec; ccceec70 2 Nov |
| 006407F | none | 0 | 38e40647 3 Dec; 3ba7f8df 19 Nov; 43d23c47 15 Dec 00:11; 4e55f2f5 11 Dec; b0d5c31b 2 Nov |
| 008672F | none | 0 | 3ea03108 3 Dec; b383a7da 19 Nov; b8552df2 13 Dec 13:51; de04b75b 2 Nov; e9a2c5f6 10 Dec |
| 008674D | none | 0 | 1cc3261c 3 Dec; 2d34d405 2 Nov; 8b7c7fa2 10 Dec 21:44; ed80b618 19 Nov |
| 009468B | none | 0 | 0e5b9b7f 3 Dec; 45478733 2 Nov; 9277a2c2 12 Dec; 9842c9a5 19 Nov; fc963676 15 Dec 06:32 |
| 0100293 | none | 0 | 00384beb 14 Dec 23:51; 534912b1 3 Dec; 59cc55fa 19 Nov; 6d20cdb8 2 Nov; 7922e3a1 11 Dec |

- All six have recent stored copies, **no admission queue key and no active 2027 intake**.
- The first failed transition is therefore **before the queue**: the reader produced no intake candidate from those copies under UTS intakes v29. That view is the cookie `student-type=international`.
- **UTS intakes:** active v29, `page_view` is the cookie `student-type = international`.
- **Melbourne intakes:** active v56, `page_view` is the data path `/find/courses/{any}/{slug}/how-to-apply`. The marker is "You are considered an international student", with international-audience click actions. The note says intakes are read from the How to apply tab and fees stay on fees module v30.

## Part 2b (still owed)

| Item | Status |
|---|---|
| E2 ECU 133 + 6 exact reasons | needs S2-Fee's exact key list (blob in its evidence folder); read-only join |
| E3 stored amount lines (UNE first; Torrens, CQU, Sydney, Bond, Moore, USC; Sydney view extension) | stored-text excerpt query; lines kept short |
| E5 91 schedule-route keys (DataOps digest `6f99aee5…`) | outcome per key from the schedule route |
| Link E1 484, E2 9, B7 835, B8 140 (DataOps digests) | redacted per-course export |
| Calendar dual-gap 80; 105 international-copy keys; Griffith 4 and La Trobe 3 stored intake snippets | per-key stored-copy and text query |
| S2L-X2 items 2–4 (63 U3, X1 follow-ups, 512 actionable rebind keys) | per-key query |
| S2-L1 restore-key edition statuses and consumer listing for 160 inactive + 12 suspended | consumer read-back is separate; recorded as unknown until read |

None of these is blocked by access. They are owed on time only. Part 2b is due by **20:30 AEDT**, with every key reconciled against DataOps's manifest digests.
