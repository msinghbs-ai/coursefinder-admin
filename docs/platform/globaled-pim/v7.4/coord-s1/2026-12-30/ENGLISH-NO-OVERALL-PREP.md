# English-NoOverallScore: preparation, read only

S1-Build-2, 30 December 2026, 15:26 AEDT. Asked by COORD-S1 (lanes 15:05 §7). Nothing is built. Build after Friday's image.

## The case
A course page prints an IELTS score for each of the four skills and no overall. Today both readings give nothing for it, and Admit now refuses a row without an overall. No overall may be worked out from the skills.

## How many
Australian active courses without a live English score, read live: 3,829 with a bound page. **2,469 of those pages have no stored page text, so the counts below are a lower limit.** 323 pages name IELTS. Ten had four skills with a score and no "overall" nearby; I read an example of each university:

| University | Courses | Is it this case? |
|---|---|---|
| Federation | 7 | yes |
| Monash | 2 | yes ("minimum band scores: Listening 6.0, Reading 6.0, ...") |
| Deakin College | 1 | no: "IELTS score of 7.0 (with no band less than 7)" states the overall without the word |

## What has to change

| Place | Today | Change |
|---|---|---|
| `ielts_named_block_v2` and its twin in `d74-proof.ts` | a block without an overall is passed over | answer `complete`, overall empty, only where each of the four skills has its own printed score. A rule for every band alone ("no band below 6") stays incomplete |
| `d74_english_proofs_v2`, `..._from_candidates_v1`, `englishChecks` | an empty overall fails the range and overall checks | with no overall: the four skills in range, the quote on the page; every other check as now |
| `d74_english_on_filled_v2`, `d74_english_batch_v1` | compare the overall with "=", which is never true for an empty value | compare so that two empty overalls are equal; otherwise the same row would be written again or fail its own read-back |
| `admit_now_english_proofs_v1` | only OET may lack an overall | IELTS too, with the four skills proved |
| `mapping_case_verdict_v1` | a case must state an overall | a case may state that there is none |

- PTE and TOEFL stay as they are: the bands gate holds a row without an overall there.
- It needs a reader image, because the container reads the block. The English fingerprint moves once for every university, so English pages are read again when next needed (/bin/bash).

## Two things to decide before the build
1. **The feeds say less than the page.** They give the lowest skill only. ACU 0102078 is live like this today: 7.0 in reading and writing, 7.5 in speaking and listening; both feeds show no overall and a minimum band of 7.0. A student with 7.0 in speaking would read it as enough. Showing the four skills is a change to the feeds, so the Platform Admin's.
2. **Three Admin screens show an empty overall as 0** (`EnglishGroups.jsx` line 18, `RecordEditor.jsx` line 135, `CourseAudit.jsx` line 99; read in the code, not on screen). S2-Build-UI, before the first such row is written by this route.

## My recommendation
Build it with the image after Friday's, once point 1 is decided. For nine known courses it unblocks no test case; until then they stay blank, which is right.
