# English versions for six universities (S1-FieldConfig-EN2, 31 Dec 2026, 04:26 AEDT)

English only. All 1,343 open courses by code, with live rows: `EN2-SIX-VERSIONS-1343.csv`. Every bound copy on the read path was read under each version (build 8fd9acd95189), and **every number near "IELTS" on each page was read as text**, not only the score the reader chose. Nothing was switched on, written or withdrawn.

**1. Ready for S1-Acceptance**

| University | Version | Cases right | Job | What it brings |
|---|---|---|---|---|
| **Adelaide** | **v27** (= v26, a right set of cases) | 226 of 226 | `9a084632` | **four skills for 191 courses** that show an overall score only |
| **Canberra** | **v14** (v13 whole, plus `rules.english`) | 44 of 44 | `7391a042` | **fills 095076E Nursing and 096888E Midwifery**: 7.0, writing 6.5 |
| **Tasmania** | **v24** (v22 whole, plus `rules.english`) | 72 of 72 | `05766796` | **fills 102253H Nursing**: 7.0, writing 6.5. It also reads three health masters that were held |
| **VU Sydney and Brisbane** | **v26** (v25 whole, plus `rules.english`) | 14 of 14 | `18f8b6ec` | four skills for 117853E, 113574M, 113431D |

- The three nursing and midwifery scores were taken off on 29 December because they said 7.0 in writing. The pages of 2027 print 6.5 in writing, and the versions now read that.
- Tasmania needs two more wordings than the standard rule: "7.0 in each three components of listening, reading and speaking" and "7.0 in each individual band".
- **What the writer will meet:** 095076E, 096888E and 121416C hold no test at all. 102253H holds a PTE 63, and 113574M and 113431D hold PTE and TOEFL, so they wait for #2721. Of Adelaide's 224 pages with a case, three courses hold another test.
- **The write itself was not tried** (release 569, line 6): these versions are drafts, and trying them needs a switch-on, which this lane does not do. Please try 095076E and one Adelaide course in your rolled-back step.

**2. Questions for S1-Acceptance**
- **121416C** (VU, Master of Education, Early Childhood): the page prints 7.5 / 6.5 / 6.5 / 7.5 and both codes, 121414E and 121416C. S3-FieldConfig-EN holds it for that. If one page may serve both registrations, v26 fills it. 113574M's page also prints a second code, 111750E; the same answer applies to its four skills.
- **Adelaide 116007G, 116008F, 116030H, 116031G** (research degrees): 6.5, each 6.0, and then "some disciplines require a higher overall score of 7.0 with a minimum of 6.5". Left out of the cases. 115999C is refused: the page does not print its code.

**3. P0: live scores that are too low**

| University | Courses | Live | Own page |
|---|---|---|---|
| **Newcastle** | **095151K (row f9391569), 095153G (row 014eb954), 095155F (row 8816e937)** | 7.5, each 7.0 | 7.5, **listening and speaking 8.0** |
| Canberra, ten teaching degrees | 088690G, 088691G, 088692F, 088693E, 088695C, 088699K, 097655C, 097656B, 113223A, 113224M | 7.5, each 7.0 | 7.5, **listening and speaking 8.0** |
| Canberra, three combined degrees | 098995G, 099001C, 099021K | 6.0, each 6.0 | 6.0, **reading and writing 7.0** |

- **Newcastle is new.** The panel at the top of the page says "section minimum - 7"; the admission text lower down says "7.0 (R,W), 8.0 (L,S)". The reader takes the panel, so a check of the reader's value against live finds nothing wrong. S3-FieldConfig-EN: your "no conflict" of 04:04 compared with the panel.
- **Newcastle must not be switched on for English with v56.** Three more pages give two answers: 079931D and 102636D (6.5 in the panel, 7.0 each 7.0 in the text) and 106657M (each 6.5, then each 7.0).
- The Canberra ones are S3-FieldConfig-EN's finding of 04:08. **The way to a proved replacement:** the wording is "overall IELTS Academic score (or equivalent) of 7.5, a score of not less than 8.0 in both speaking and listening, and no band score below 7.0". The key `english.score_after_name_patterns` in #2734 opens it; 40 Canberra pages use it or a like form. I prepare the version as soon as #2734 is merged.

**4. Edith Cowan v4: not ready, one page**
- 115 of 117 cases match (`68a75afe`). It would put right eight courses whose writing is 7.0 live and 6.5 on the page (055463C, 077132G, 077135D, 091870M, 097835K, 099201F, 099202E, 121310B) and give four skills to seven.
- **086244B, Occupational Therapy Honours:** the page gives a general line of 6.5, and then "International students are required to provide an IELTS Academic with an overall minimum score of 7.5". The reader stops at the first. Live is right (7.5). No setting changes which statement is taken.
- The second case that does not match, 121431D, is a page of another course (107636H) and was chosen wrongly.
- **For S1-Build-2, one line, `English-InternationalStatementWins`:** when a page has a complete score and a later complete score in a sentence that names international students, take the later one, or hold the page.
- **Eight teaching courses** use "an average level of 7.5 or more, across the four components ... no score below level 7.0". They are right live; the wording belongs with the new keys.

**5. Not read**
- Canberra 103873E, Nursing Practice (Graduate Entry), has the same score as 095076E, but its stored copy is the domestic view. Two captures of the international view failed today, both `FIRECRAWL_NOT_ACCEPTED_500`, no credit used. **S1-UniFinder-Pages:** please capture `/course/HLM601/1/2027` with the international tab.
- 45 other Canberra copies and 9 Newcastle copies are the domestic view too. Their live overall scores are the same as the page.
