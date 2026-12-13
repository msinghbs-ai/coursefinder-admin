# Feedback register: English category reconciled by ID (PC-V73-20261214-02)

S1-Feedback-Closure · 14 Dec 2026 10:54 AEDT · register read back 10:53 AEDT (Google Sheet "StudySearch Portal — Feedback 3–11 | Fix & Acceptance Register", tab "Feedback register", 827 rows). No student personal data.

## What this reconciles

Programme Control (10:21) counted **187 English rows: 17 closed, 7 held, 163 others**, and asked for the 128-row check to be reconciled by ID. The table below lists all 187 by Tracking ID.

| Group | Rows | How it was checked before this instruction | Status now |
|---|---:|---|---|
| Wave 2 English, open at 08:00 (the "128") | 128 | 120 had an official URL and were matched to a catalogue course; 8 had no URL in column P and were not checked | 1 closed (667, FB-11D.C23-02); 127 open, including 707 (Retest required) |
| Other open English rows | 36 | 10 checked at 10:08 (VU 27; UNE 290, 299, 316; USyd 577, 596, 620, 627, 632, 651); 22 In progress and 4 Partially implemented not checked; 1 (CQU 112) has a fee-list URL, not a course page | 577 moved to Partially implemented (10:15); the rest unchanged |
| Closed earlier | 16 | Not re-swept | Closed |
| Held / decision | 7 | Not swept | Held |
| **Total** | **187** | 130 checked, 34 open rows not yet checked | **17 closed, 7 held, 163 open** |

**Method and limits.**
- The 09:05–10:10 checks read the live catalogue English rows (overall and band minimums per test). That was a direct database read under this chat's original brief and **before** PC-V73-20261214-02 (10:21). No SQL has been run since 10:21.
- The resulting **database state is not acceptance evidence.** A row closes only on the live Portal course details plus the official programme page: course, audience, period, every test the page prints, and the explicit minimums. No band is inferred.
- The database state shows where the gap is. In 119 of the 120 matched rows, **at least one test or band minimum the reporter named is still missing**. It is unchanged since late September or October for most providers. The exceptions are RMIT IELTS bands (10–11 Dec), Monash 713, 714 and 720 IELTS bands (11 Dec) and USyd IELTS (11–12 Dec).

## Gap pattern by provider (129 open rows checked)

| Provider | Rows | What the database holds | First failed step |
|---|---|---|---|
| La Trobe, Adelaide, Newcastle, SCU, VU (some), UniMelb (668, 674, 677, 678), Monash 719 | 31 | IELTS overall only | Mapping: bands and other tests not read |
| Swinburne, USyd (incl. 577, partial), UniSC, KBS, EIT, UTAS, RMIT (326, 349, 353, 354), VU (406, 419, 441, 27), Monash (696, 703, 707), Adelaide 739, UniMelb 676, La Trobe (384, 391) | 48 | IELTS with bands only | Mapping: PTE/TOEFL not read (where the page prints them) |
| UNE | 15 | IELTS overall; PTE with bands; no TOEFL | Mapping (IELTS bands, TOEFL); 316 also reports that PTE is not accepted for that course (source) |
| RMIT (320, 322, 324, 342–346, 355, 356), VU 412 | 10 | IELTS with bands; PTE and TOEFL overall only | Mapping: PTE/TOEFL band minimums |
| UQ (479–502), RMIT 337 | 7 | IELTS, PTE, TOEFL overall; no bands | Mapping: band minimums |
| Monash (683–692, 712), MIT (200, 249), SCU 229, Monash 713, 714, 720 | 13 | IELTS and PTE, no TOEFL | Mapping |
| UNSW 504, 511; UniMelb 669 | 3 | No active English row | Source/mapping |
| KBS 193, CSU 195 | 2 | No catalogue course matched the official URL | Binding |

These are owned by the provider English writers through COORD-S1. None is a demonstrated generic engine fault.

## All 187 English rows by ID

| Tracking ID | Row | Wave | Provider | Course | Status 10:53 | Earlier check (database state) | Result under PC-V73-20261214-02 |
|---|---:|---|---|---|---|---|---|
| FB-4B.3-02 | 27 | W4 | Victoria University | Bachelor of Early Childhood Education and Leadership | Partially implemented | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-4B.3-07 | 32 | W4 | Adelaide University | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-4B.3-12 | 37 | W4 | University of Newcastle | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-4B.3-19 | 44 | W4 | University of Notre Dame Austral | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-03 | 47 | W4 | Adelaide University | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-10 | 54 | W4 | University of Newcastle | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-16 | 60 | W4 | University of Notre Dame Austral | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-19 | 63 | W4 | Victoria University | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-23 | 67 | W4 | La Trobe University | Unspecified course (first section) | In progress | not swept: outside the 128 subset |  |
| FB-5.3-28 | 72 | W4 | Kaplan Business School | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-32 | 76 | W4 | Melbourne Institute of Technolog | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-37 | 81 | W4 | Charles Sturt University | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-41 | 85 | W4 | La Trobe University | Unspecified course (Bundoora section) | In progress | not swept: outside the 128 subset |  |
| FB-5.3-46 | 90 | W4 | Charles Darwin University | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-5.3-51 | 95 | W4 | University of Tasmania | Course unspecified | In progress | not swept: outside the 128 subset |  |
| FB-6.C01-02 | 98 | W4 | RMIT University | Bachelor of Business | Verified closed | not swept (closed or held) |  |
| FB-6.C02-02 | 101 | W4 | Swinburne University | Bachelor of Business | In progress | not swept: outside the 128 subset |  |
| FB-6.C04-03 | 107 | W4 | Victoria University | Bachelor of Business | Partially implemented | not swept: outside the 128 subset |  |
| FB-6.C06-03 | 112 | W4 | CQUniversity | Bachelor of Psychological Science | In progress | not swept: outside the 128 subset |  |
| FB-6.C07-04 | 118 | W4 | Adelaide College | Diploma in Business Studies | In progress | not swept: outside the 128 subset |  |
| FB-6.C10-02 | 125 | W4 | RMIT University | Master of Marketing | Verified closed | not swept (closed or held) |  |
| FB-6.C13-03 | 131 | W4 | Deakin University | Master of Health Management | Verified closed | not swept (closed or held) |  |
| FB-7.C01-04 | 135 | W1 | UTS | Master of Data Science and Innovation — 084268K / 11684 | Partially implemented | not swept: outside the 128 subset |  |
| FB-7.C02-03 | 138 | W1 | Charles Darwin University | Bachelor of Information Technology — 003847F | In progress | not swept: outside the 128 subset |  |
| FB-7.C03-03 | 141 | W1 | La Trobe University | Bachelor of Health Sciences — 062598G | In progress | not swept: outside the 128 subset |  |
| FB-7.C05-04 | 148 | W1 | UTS | Master of Information Technology — 084256C | Partially implemented | not swept: outside the 128 subset |  |
| FB-7.C08-02 | 157 | W1 | SAIBT | Diploma of Health Science — 081518K | Partially implemented | not swept: outside the 128 subset |  |
| FB-7.C09-03 | 162 | W1 | La Trobe University | Master of Data Science — 092396B / 119511M | In progress | not swept: outside the 128 subset |  |
| FB-7.C11-03 | 169 | W1 | Charles Darwin University | Master of Environmental Management — 075071J | In progress | not swept: outside the 128 subset |  |
| FB-8A.05 | 174 | W1 | All | Some courses; Nepal market | In progress | not swept: outside the 128 subset |  |
| FB-9.C01-05 | 193 | W2 | Kaplan Business School | Master of Business Administration (Tourism and Hospital | In progress | DB read 09:08 or 10:08 (pre-instruction): no catalogue course matched by the official URL |  |
| FB-9.C02-01 | 195 | W2 | Charles Sturt University | Master of Information Technology | In progress | DB read 09:08 or 10:08 (pre-instruction): no catalogue course matched by the official URL |  |
| FB-9.C03-02 | 200 | W2 | Melbourne Institute of Technolog | Master of Business Research | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE overall only; no TOEFL |  |
| FB-9.C04-04 | 205 | W2 | Southern Cross University | Bachelor of Information Technology | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C05-03 | 209 | W2 | Victoria University | Bachelor of Information Technology (NBIT) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C06-03 | 212 | W2 | University of Newcastle | Master of Social Work (Qualifying) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C07-03 | 216 | W2 | Adelaide University | Master of Data Science (2027 entry) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C09-04 | 225 | W2 | University of the Sunshine Coast | Bachelor of Information and Communications Technology | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-9.C10-04 | 229 | W2 | Southern Cross University | Bachelor of Nursing | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-9.C11-03 | 232 | W2 | University of Newcastle | Master of Public Health (Health Management and Policy) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C12-03 | 236 | W2 | Kaplan Business School | Master of Business Analytics | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-9.C13-03 | 239 | W2 | Victoria University | Bachelor of Data Science (NBDS) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C14-04 | 243 | W2 | Engineering Institute of Technol | Master of Engineering (Electrical Systems), on campus | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-9.C15-02 | 245 | W2 | La Trobe University | Bachelor of Business Analytics (international, 2027) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C16-03 | 249 | W2 | Melbourne Institute of Technolog | Bachelor of Business (Business Analytics) | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE overall only; no TOEFL |  |
| FB-9.C18-03 | 257 | W2 | University of the Sunshine Coast | Master of Cyber Security and Forensics | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-9.C19-04 | 262 | W2 | Southern Cross University | Master of Business in Global Hotel Leadership | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-9.C20-04 | 267 | W2 | University of Tasmania | Bachelor of Information and Communication Technology (H | In progress | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10A.C01-03 | 270 | W2 | University of New England | Bachelor of Accounting — 061316G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C02-03 | 274 | W2 | University of New England | Bachelor of Arts — 000380E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C04-04 | 281 | W2 | University of New England | Bachelor of Computer Science — 005909C | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C05-05 | 286 | W2 | University of New England | Bachelor of Information Technology — 114669G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C06-04 | 290 | W1 | University of New England | Bachelor of Nursing — 008620G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C07-05 | 295 | W2 | University of New England | Bachelor of Science — 000468G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C08-04 | 299 | W1 | University of New England | Bachelor of Social Work — 064581M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C09-03 | 302 | W2 | University of New England | Master of Artificial Intelligence — 114671B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C10-04 | 306 | W2 | University of New England | Master of Business Administration (International) — 010 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C11-01 | 307 | W2 | University of New England | Master of Computer Science | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C12-04 | 311 | W2 | University of New England | Master of Cybersecurity and Computing — 113710H | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C13-01 | 312 | W2 | University of New England | Master of Professional Accounting — 084073K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C14-03 | 315 | W2 | University of New England | Master of Information Technology — 047297A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C15-01 | 316 | W1 | University of New England | Master of Teaching (Secondary) — 064592G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10A.C16-02 | 318 | W2 | University of New England | Master of Data Science — 096381K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall; PTE overall + bands; no TOEFL |  |
| FB-10B.C01-02 | 320 | W2 | RMIT University | Bachelor of Accounting — 110718B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C02-02 | 322 | W2 | RMIT University | Bachelor of Engineering (Biomedical Engineering) (Honou | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C03-02 | 324 | W2 | RMIT University | Bachelor of Cyber Security (Professional) — 114320C | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C04-02 | 326 | W2 | RMIT University | Bachelor of Applied Science (Aviation) | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10B.C05-03 | 329 | W2 | RMIT University | Bachelor of Fine Art | Not started | not swept: no official URL in register column P |  |
| FB-10B.C06-04 | 334 | W2 | RMIT University | Bachelor of Design (Digital Media) — 080226G | Held / decision | not swept (closed or held) |  |
| FB-10B.C07-02 | 337 | W2 | RMIT University | Bachelor of Nursing | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-10B.C08-04 | 342 | W2 | RMIT University | Master of Analytics — 081540A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C09-01 | 343 | W2 | RMIT University | Master of Biotechnology — 045512D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C10-01 | 344 | W2 | RMIT University | Master of Business (Accountancy) — 079731A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C11-02 | 346 | W2 | RMIT University | Master of Cyber Security | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C12-03 | 349 | W2 | RMIT University | Master of Finance — 077516B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10B.C13-04 | 353 | W2 | RMIT University | Master of Information Technology — 121298D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10B.C14-01 | 354 | W2 | RMIT University | Master of Fine Art | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10B.C15-01 | 355 | W2 | RMIT University | Master of Science (Applied Chemistry) — 079823G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10B.C16-01 | 356 | W2 | RMIT University | Master of Supply Chain and Logistics Management — 07751 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10C.C01-06 | 362 | W2 | La Trobe University | Bachelor of Accounting — 066343J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C02-04 | 366 | W2 | La Trobe University | Bachelor of Arts — 002080A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C03-03 | 369 | W2 | La Trobe University | Bachelor of Biomedical Science — 062549E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C04-03 | 372 | W2 | La Trobe University | Bachelor of Computer Science | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C05-03 | 375 | W2 | La Trobe University | Bachelor of Cybersecurity — 096351E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C06-04 | 379 | W2 | La Trobe University | Bachelor of Health Sciences — 062598G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C07-03 | 382 | W2 | La Trobe University | Bachelor of Information Technology — 049940G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C08-02 | 384 | W2 | La Trobe University | Bachelor of Nursing — 113570D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10C.C09-01 | 385 | W2 | La Trobe University | Master of Biotechnology and Bioinformatics — 049585K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C10-02 | 387 | W2 | La Trobe University | Master of Business Analytics — 087774A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C11-03 | 390 | W2 | La Trobe University | Master of Civil Engineering — 113899A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C12-01 | 391 | W2 | La Trobe University | Master of Cybersecurity — 104801B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10C.C13-03 | 394 | W2 | La Trobe University | Master of Information Technology | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C14-02 | 396 | W2 | La Trobe University | Master of Nursing — 107440J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10C.C15-04 | 400 | W2 | La Trobe University | Master of Public Health | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10D.C01-02 | 402 | W2 | Victoria University | Bachelor of Accounting — 111080E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10D.C02-03 | 406 | W2 | Victoria University | Bachelor of Architectural Design — 117293K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10D.C03-03 | 409 | W2 | Victoria University | Bachelor of Construction Management (Honours) — 096487M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10D.C04-03 | 412 | W2 | Victoria University | Bachelor of Cyber Security | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE and TOEFL overall only |  |
| FB-10D.C05-03 | 416 | W2 | Victoria University | Bachelor of Engineering (Honours) (Mechanical Engineeri | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-10D.C06-03 | 419 | W2 | Victoria University | Bachelor of Information Technology (Professional) — 096 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10D.C07-01 | 420 | W1 | Victoria University | Bachelor of Nursing — 080229E | Verified closed | not swept (closed or held) |  |
| FB-10D.C08-03 | 425 | W2 | Victoria University | Bachelor of Physiological Studies | Not started | not swept: no official URL in register column P |  |
| FB-10D.C13-04 | 441 | W2 | Victoria University | Master of Counselling — 042907J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C01-02 | 446 | W2 | Swinburne University of Technolo | Bachelor of Accounting — 088381K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C02-02 | 448 | W2 | Swinburne University of Technolo | Bachelor of Artificial Intelligence — 121174E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C03-02 | 450 | W2 | Swinburne University of Technolo | Bachelor of Artificial Intelligence (Professional) — 12 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C05-02 | 453 | W2 | Swinburne University of Technolo | Bachelor of Aviation Management (Professional) — 120881 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C06-03 | 456 | W2 | Swinburne University of Technolo | Bachelor of Cyber Security — 109148H | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C07-02 | 459 | W2 | Swinburne University of Technolo | Bachelor of Engineering (Honours) | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C08-01 | 461 | W2 | Swinburne University of Technolo | Master of Architecture — 098495F | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C09-01 | 462 | W2 | Swinburne University of Technolo | Master of Business Information Systems — 092700K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C10-01 | 463 | W2 | Swinburne University of Technolo | Master of Data Science — 099117B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C11-01 | 464 | W2 | Swinburne University of Technolo | Master of Engineering Science — 097335G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C12-02 | 466 | W2 | Swinburne University of Technolo | Master of Information Technology (Professional Computin | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C13-02 | 468 | W2 | Swinburne University of Technolo | Master of Occupational Therapy — 089748J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C14-02 | 470 | W2 | Swinburne University of Technolo | Master of Professional Engineering — 085866B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-10E.C15-02 | 472 | W2 | Swinburne University of Technolo | Master of Science (Biotechnology) | Not started | not swept: no official URL in register column P |  |
| FB-11A.C06-02 | 479 | W2 | The University of Queensland | Master of Urban Water Engineering (Professional) — 1088 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-11A.C12-02 | 488 | W2 | The University of Queensland | Master of Agricultural Science — 079381G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-11A.C13-02 | 490 | W2 | The University of Queensland | Master of Biotechnology — 082611E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-11A.C15-02 | 493 | W2 | The University of Queensland | Master of Communication — 089661E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-11A.C18-02 | 497 | W2 | The University of Queensland | Master of Conservation Biology — 077443C | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-11A.C20-02 | 502 | W2 | The University of Queensland | Master of Environmental Management — 084722D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall only (no bands) |  |
| FB-11B.C01-02 | 504 | W2 | UNSW Sydney | Bachelor of Arts / Bachelor of Education (Secondary) —  | Not started | DB read 09:08 or 10:08 (pre-instruction): no active English row |  |
| FB-11B.C03-01 | 508 | W2 | UNSW Sydney | Bachelor of Social Work | Not started | not swept: no official URL in register column P |  |
| FB-11B.C04-02 | 511 | W2 | UNSW Sydney | Bachelor of Social Work (Honours) / Bachelor of Social  | Not started | DB read 09:08 or 10:08 (pre-instruction): no active English row |  |
| FB-11B.C05-03 | 514 | W2 | UNSW Sydney | Master of Engineering — 067604G | Verified closed | not swept (closed or held) |  |
| FB-11B.C06-04 | 518 | W2 | UNSW Sydney | Master of Mining Engineering — 084284K | Verified closed | not swept (closed or held) |  |
| FB-11B.C07-03 | 522 | W2 | UNSW Sydney | Master of Information Technology — 061294J | Verified closed | not swept (closed or held) |  |
| FB-11B.C10-03 | 528 | W2 | UNSW Sydney | Master of Data Science and Decisions — 0101866 | Verified closed | not swept (closed or held) |  |
| FB-11B.C11-03 | 532 | W2 | UNSW Sydney | Master of Marine Science and Management — 085467F | Verified closed | not swept (closed or held) |  |
| FB-11B.C12-03 | 536 | W2 | UNSW Sydney | Master of Physical Oceanography — 106823B | Verified closed | not swept (closed or held) |  |
| FB-11B.C13-03 | 540 | W2 | UNSW Sydney | Master of Actuarial Studies (Extension) — 068778K | Verified closed | not swept (closed or held) |  |
| FB-11B.C14-03 | 544 | W2 | UNSW Sydney | Master of Architecture — 061906G | Verified closed | not swept (closed or held) |  |
| FB-11B.C15-03 | 548 | W2 | UNSW Sydney | Master of Science in Health Data Science | Not started | not swept: no official URL in register column P |  |
| FB-11B.C16-03 | 552 | W2 | UNSW Sydney | Master of Environmental Management — 080063M | Verified closed | not swept (closed or held) |  |
| FB-11B.C17-03 | 556 | W2 | UNSW Sydney | Bachelor of Data Science and Decisions — 093085J | Verified closed | not swept (closed or held) |  |
| FB-11B.C18-03 | 560 | W2 | UNSW Sydney | Bachelor of Information Systems — 068782C | Verified closed | not swept (closed or held) |  |
| FB-11B.C19-03 | 564 | W2 | UNSW Sydney | Bachelor of Commerce (Honours) — 080466C | Verified closed | not swept (closed or held) |  |
| FB-11B.C20-03 | 567 | W2 | UNSW Sydney | Bachelor of Social Work (second listing) | Not started | not swept: no official URL in register column P |  |
| FB-11C.C01-04 | 572 | W2 | The University of Sydney | Master of Education | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C02-04 | 577 | W1 | The University of Sydney | Bachelor of Biomedicine and Health — 117352D | Partially implemented | DB read 09:08 or 10:08 (pre-instruction): IELTS 7.0 + bands only (updated 11 Dec) | moved to Partially implemented 10:15 (IELTS fixed; PTE/TOEFL missing) |
| FB-11C.C04-05 | 587 | W2 | The University of Sydney | Bachelor of Psychology | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C05-05 | 592 | W2 | The University of Sydney | Master of Architecture — 060904G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C07-03 | 596 | W1 | The University of Sydney | Bachelor of Arts / Bachelor of Laws — 006441D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C08-05 | 601 | W2 | The University of Sydney | Master of Professional Engineering (Software Engineerin | Not started | not swept: no official URL in register column P |  |
| FB-11C.C09-05 | 606 | W2 | The University of Sydney | Master of Project Management | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C10-05 | 611 | W2 | The University of Sydney | Bachelor of Advanced Computing — 093855E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C11-05 | 616 | W2 | The University of Sydney | Bachelor of Agricultural Science — 111866D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C12-04 | 620 | W1 | The University of Sydney | Master of Music (Performance) — 007448M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C14-05 | 627 | W1 | The University of Sydney | Bachelor of Nursing (Advanced Studies) | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C15-05 | 632 | W1 | The University of Sydney | Bachelor of Oral Health — 072495J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C16-05 | 637 | W2 | The University of Sydney | Master of Data Science | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C17-04 | 641 | W2 | The University of Sydney | Master of Computer Science — 111671D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C18-05 | 646 | W2 | The University of Sydney | Master of Professional Engineering | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11C.C20-04 | 651 | W1 | The University of Sydney | Master of Digital Communication and Culture | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11D.C23-02 | 667 | W2 | The University of Melbourne | Bachelor of Agriculture — 037228G | Verified closed | DB read 09:08 or 10:08 (pre-instruction): IELTS, PTE and TOEFL overall + bands | closed 14 Dec 09:20 (Portal + official central page) |
| FB-11D.C24-01 | 668 | W2 | The University of Melbourne | Bachelor of Biomedicine — 058838G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-11D.C25-01 | 669 | W2 | The University of Melbourne | Bachelor of Environments — 058839G | Not started | DB read 09:08 or 10:08 (pre-instruction): no active English row |  |
| FB-11D.C26-01 | 671 | W2 | The University of Melbourne | Bachelor of Arts (Honours) Psychology — 053178B | Held / decision | not swept (closed or held) |  |
| FB-11D.C28-01 | 674 | W2 | The University of Melbourne | Master of Applied Psychology — 096378E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-11D.C29-02 | 676 | W2 | The University of Melbourne | Master of Teaching (Primary) — 093411M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11D.C30-01 | 677 | W2 | The University of Melbourne | Master of Music (Performance Teaching) — 076226J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-11D.C31-01 | 678 | W2 | The University of Melbourne | Master of Architecture | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-11D.C32-03 | 681 | W2 | The University of Melbourne | Bachelor of Engineering — 003626G | Held / decision | not swept (closed or held) |  |
| FB-11D.C33-02 | 683 | W2 | Monash University | Bachelor of Accounting — 097256G | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C34-02 | 685 | W2 | Monash University | Bachelor of Business and Bachelor of Accounting — 08637 | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C35-01 | 686 | W2 | Monash University | Bachelor of Business — 056414D | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C36-01 | 687 | W2 | Monash University | Bachelor of Information Technology — 085120M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C37-02 | 689 | W2 | Monash University | Bachelor of Education (Honours) and Bachelor of Informa | Not started | not swept: no official URL in register column P |  |
| FB-11D.C38-01 | 691 | W2 | Monash University | Bachelor of Engineering (Honours) — 001722B | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C39-01 | 692 | W2 | Monash University | Bachelor of Engineering (Honours) and Bachelor of Infor | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C40-03 | 696 | W2 | Monash University | Bachelor of Mining Engineering (Honours) — 076844E | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11D.C41-04 | 700 | W2 | Monash University | Master of Teaching in Early Childhood Education — 12112 | Held / decision | not swept (closed or held) |  |
| FB-11D.C42-03 | 703 | W2 | Monash University | Master of Teaching — 083045M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11D.C43-04 | 707 | W2 | Monash University | Bachelor of Education (Honours) and Bachelor of Science | Retest required | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only | retest 10:52: still Retest required (source) |
| FB-11D.C44-04 | 711 | W2 | Monash University | Bachelor of Pharmacy (Honours) — 082370F | Held / decision | not swept (closed or held) |  |
| FB-11D.C45-01 | 712 | W2 | Monash University | Bachelor of Occupational Therapy (Honours) — 082509C | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS and PTE overall only |  |
| FB-11D.C46-01 | 713 | W2 | Monash University | Master of Occupational Therapy Practice — 079265M | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE overall only |  |
| FB-11D.C47-01 | 714 | W2 | Monash University | Master of Social Work — 090746A | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE overall only |  |
| FB-11D.C48-04 | 718 | W2 | Monash University | Master of Advanced Midwifery — 121724B | Held / decision | not swept (closed or held) |  |
| FB-11D.C49-01 | 719 | W2 | Monash University | Master of Nursing Practice — 068373J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-11D.C50-01 | 720 | W2 | Monash University | Master of Clinical Psychology — 118465J | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands; PTE overall only |  |
| FB-11D.C51-04 | 724 | W2 | Monash University | Master of Environmental Management and Sustainability — | Held / decision | not swept (closed or held) |  |
| FB-11E.C09-01 | 734 | W2 | Adelaide University | Master of Information Technology (Computing and Innovat | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
| FB-11E.C13-02 | 739 | W2 | Adelaide University | Bachelor of International Relations — 115722K | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall + bands only |  |
| FB-11E.C18-02 | 746 | W2 | Adelaide University | Bachelor of Pharmaceutical Science — 115742F | Not started | DB read 09:08 or 10:08 (pre-instruction): IELTS overall only |  |
