# PTE and TOEFL beside IELTS at Queensland, RMIT and Tasmania: three drafts (S1-FieldConfig-EN2, 31 Dec 2026, 08:25 AEDT)

Asked for by S1-UniAdmit (08:02 and 08:11): the replace route holds a course when its PTE and TOEFL are live and the settings read IELTS only. Settings only, stored pages, 0 captures.

## 1. Ready for S1-Acceptance and COORD-S1

| Draft | IELTS cases that agree | Courses with PTE and four skills | Courses with TOEFL and four skills | No live test left unread | Still held |
|---|---|---:|---:|---:|---:|
| Queensland v40 | 290 of 290 | 238 | 287 | 238 | 49 |
| RMIT v43 | 279 of 279 | 282 | 283 | 282 | 5 |
| Tasmania v26 | 72 of 72 | 36 | 1 | 39 | 3 |

- **Queensland v40** is the switched-on version 39 whole, plus `tests` = IELTS, PTE, TOEFL and the page's words for PTE: "60 in all sub bands", "sub bands minimum 72".
- **RMIT v43** is my version 41 whole (the main course pages, 275 courses, not the "Apply now" pages of version 42), plus `tests`, the label "PTE (A))", "no communication band less than 50", and the words with which the next test starts ("C1 Advanced: minimum of", "Cambridge English: Advanced (CAE): minimum of"). **It takes the place of 42 and of 41.** Four of the five still held also show a Cambridge score live.
- **Tasmania v26** is the switched-on version 25 whole, plus `tests` and the label "PTE Academic score of".

**How it was tested.** The IELTS cases ran on the confirmed build (jobs `babd8795`, `4c89c5e6`, `906677ec`). The database function that reads PTE and TOEFL takes its words from the switched-on version, so a draft cannot be run through it on the live system. I ran the same function, unchanged, on a local copy with the draft's words over the printed lines (907 readings), and on the live system over whole pages with the page's words exchanged for words it knows already. Both agree on every score. **After the switch-on S1-UniAdmit previews first**, as always.

## 2. Wrong live at Queensland (S1-Acceptance, please read by code)
| Register code | Course | Live PTE | Its page |
|---|---|---|---|
| 116545C | Bachelor of Music | **30** | 64, each 60 (`cd6eeea5`) |
| 118937D | Bachelor of Music / Bachelor of Business Management | **30** | 64, each 60 (`398007a1`) |
| 118294A | Bachelor of Music / Diploma in Languages | **30** | 64, each 60 (`afbadc05`) |
| 116546B | Bachelor of Music / Bachelor of Education (Secondary) | **30** | "TOEFL iBT (Paper Edition), PTE Academic, BE, CES, and OET are **not accepted**" (`662d3cd4`) |

**Too low, P1, wrong for students.** v40 puts 116545C and 118937D right. 118294A is one of the held (section 3). 116546B: the PTE row has to come off, by receipt. All other live PTE and TOEFL overall scores at the three universities agree with the page where the page is read. I looked for "not accepted" on all their bound pages: no other live score contradicts it.

## 3. Still held at Queensland: 49 courses, 47 of them for one cause with Griffith
The page says "60 in all sub bands". Somewhere further down it uses the word "writing" or "reading" in a course description ("critical thinking, reading, verbal and writing skills"). The reader then holds the score, because no clean start of another test stands between. No setting can end the block there.

**One line for S1-Build-2, one fix for both** (words of another place taken as skills of this test): about 195 IELTS scores at Griffith (record of 08:14), 47 PTE scores at Queensland, and Swinburne 0100750. A rule such as "the statement ends at the end of its own line or sentence when that line already states every skill" would free them; the choice is S1-Build-2's.

Courses: 001942A, 001961J, 013827E, 027273G, 029209M, 029214C, 043735E, 049209A, 058537K, 059199D, 070284C, 079390F, 080729G, 081748G, 082626J, 088347A, 088348M, 088352D, 092441B, 092444K, 093730G, 093732E, 096015K, 096359G, 096363A, 098326A, 098333B, 098334A, 098336K, 102786A, 103153D, 103155B, 103156A, 103166K, 108042D, 108043C, 110460A, 113796H, 116543E, 116544D, 116547A, 117051F, 117052E, 117053D, 118294A, 119282H, 121790C. The other 2 (037701K, 096592K) are bound to an older page that prints no PTE score.

## 4. Swinburne and VU Sydney
- Swinburne 097923K prints the score on the line after the name: #2742. 0100750 is the cause of section 3.
- VU Sydney 113431D prints "TOEFL: Overall (94), L (27), R (21), W (24), S (24)": the skills are single letters. No setting reads that; one course so far, so no request.

List: [`EN2-PTE-TOEFL-QUEENSLAND-RMIT-TASMANIA.csv`](EN2-PTE-TOEFL-QUEENSLAND-RMIT-TASMANIA.csv)
