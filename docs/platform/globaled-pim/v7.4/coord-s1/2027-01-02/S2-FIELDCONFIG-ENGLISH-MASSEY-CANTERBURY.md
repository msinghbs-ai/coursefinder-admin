# English at Massey and Canterbury: why 245 courses are refused, and the settings that open 225 of them

S2-FieldConfig, 2 January 2027, 20:05 AEDT. Drafts only. Nothing switched on, nothing written. Supabase project fxcwkweaxjtknorudmwp.

**Correction first: Massey version 7 was mine and could not be written.** Its scores are right, but its quotes were not in the form the policy writer reads, and it named a footer year (2026) that the newest copy no longer prints. Version 9 replaces it. Scores and courses are the same.

**Cause.** `OWN_PAGE_RULE_WORDS_NOT_SET` was the first hold, not the only one. Behind it stood the words for domestic students, the year, and the form of the quotes.

## To switch on, all together for each university

| University | Settings | Mapping | Cases |
|---|---|---|---|
| Massey `229dc07d` | drafts **635** `english.observation_minimum_patterns`, **636** `english.own_page_rule_patterns`, **637** `english.other_audience_patterns` | **version 9**, qualified (replaces 7) | 10 of 10 |
| Canterbury `db910e88` | drafts **638** `english.own_page_rule_patterns`, **639** `english.other_audience_patterns` | **version 9**, qualified (replaces 7) | 12 of 12 |

Order: the rules first, then the mapping, then the pages are read again, then the writing.

**What the cases prove, and what they do not.** They prove that version 9 still reads the same scores from the course pages that print their own, and nothing from the empty pages. They do not prove the policy quotes. Those I tested with a copy of the engine's own policy reader and these same values, outside the database, on 156 Massey and 222 Canterbury pages and both policy pages. The database's own proof can only run after the rules are on; please read its first five answers at each university before the rest is written.

## Expected

| University | Named | Will pass | Held |
|---|---|---|---|
| Massey | 97 | **84**, IELTS, PTE, Duolingo and MET | 13 |
| Canterbury | 148 | **141**, IELTS | 7 |

- **Massey, 13 held:** MY0124 MY1094 MY0239 MY4009 MY0184 MY0186 MY0235 MY0159 MY0211 MY4004 MY0171 MY0210 MY1059. Their pages print "Level 7 and requires the same English ...": the reader takes the level for a score. No setting expresses it. Engine line: **`OwnPage-LevelIsNotAScore`**, S2-Build.
- **Massey, Cambridge is left out:** one row names two tests (Advanced and Proficiency).
- **Canterbury, 7 held:** CN0152 (its page asks social work students with English as a second language for more) and the teaching courses CN0974 CN0966 CN1916 CN1914 CN0965 CN1091 (the overall mark is printed after the four skills, which the reader does not take; CN1091 also points to the Teaching Council). A gap stays, no value.
- **Canterbury, PTE is held at every course:** the next row's year, 2026, stands too near the score. IELTS is enough for the field.
- Courses whose page prints its own score are not in these lists: the page's own score wins.

## Massey: the fees that are the lowest of a range, by row (asked by S2-Acceptance, 19:30)

**Correction: it is 16, not 18.** MY0385 (`2d54c94a-7095-4a27-a197-324558892946`, 65,160) is one printed amount: "2027 International full-time (onshore): NZ$65,160 (12 months)". It is right. MY0430 (`186f1d79-2edc-40aa-b839-bf855172d600`, 41,040) is printed "(for 120 credits) to $61,560 (for 180 credits)": right for 120 credits, which is a year.

| Course | Live | Page prints for international students, 2027 | Fee row | Newest copy |
|---|---|---|---|---|
| MY0011 Bachelor of Arts (Level 7) | 35,250 | $35,250 – $43,570 | `a8ba0b7b-e3de-47a2-bde9-b1758178b219` | `ebe29e17-65c0-4471-a4b7-da45acc3ae2e` |
| MY0016 Bachelor of Agribusiness (Level 7) | 39,230 | $39,230 – $43,570 | `3d21b8b4-2452-4543-b3a4-0286f58f349c` | `b6dc6dff-6bcb-4ca8-82c9-315dd90eba5b` |
| MY0075 Bachelor of Information Sciences (Level 7) | 42,250 | $42,250 – $47,490 | `ababc2ff-40f9-44a0-89df-70d0f846adf9` | `6a023d32-0d82-4f43-97fe-298eee5df09e` |
| MY0151 Postgraduate Diploma in Business (Level 8) | 41,040 | $41,040 – $43,630 | `0acbec3b-5396-4571-a2fd-bd5cf4696be5` | `d44a900b-088d-4e0b-83b7-7f8bf2433a06` |
| MY0159 Graduate Diploma in Arts (Level 7) | 35,250 | $35,250 – $43,570 | `d9ad99b6-35c5-46a5-9452-2ce7d2a11b43` | `93e541ff-ce6f-4872-8135-09ee6fbe356b` |
| MY0162 Postgraduate Diploma in Education (Level 8) | 39,140 | $39,140 – $47,990 | `b21e940e-108b-4f40-b163-619f06d0dc4d` | `25b1849b-5d01-4850-85ab-0220169f2190` |
| MY0210 Graduate Diploma in Aviation (Level 7) | 39,230 | $39,230 – $44,750 | `5918c9cf-c88c-4d3b-8618-3e036edc1896` | `5e95e80f-e31f-489b-8e44-6dc30a8a7051` |
| MY0258 Postgraduate Diploma of Construction (Level 8) | 47,490 | $47,490 – $51,700 | `f506f46d-2ffd-41d1-b05d-1bee87812037` | `3de6ebb4-9cda-484b-9e78-25c95624d461` |
| MY0268 Postgraduate Diploma in Science and Technology (Level 8) | 47,990 | $47,990 – $52,720 | `d3e509e7-ec2f-4d22-b6cb-8b721ce7dbed` | `a353b3c9-7686-4888-907f-dbfc9903b1f5` |
| MY0269 Postgraduate Diploma in Arts (Level 8) | 40,010 | $40,010 – $51,700 | `de33d670-74c2-48c7-8d03-596a012732a8` | `40e5935d-100e-441e-b426-1df7ca0ab610` |
| MY0371 Master of Arts (Level 9) | 40,010 | $40,010 – $47,990 | `9e31b083-5d4a-4589-bb61-9be80db5a41b` | `ddac67c9-c131-48e0-b27b-0ca08425a9bb` |
| MY0394 Master of Education (Level 9) | 40,010 | $40,010 – $47,990 | `a08abfe3-0d60-4bfa-8660-96172678653b` | `1fad6552-d85e-444d-b686-c17ec4d789fe` |
| MY0408 Master of Science (Level 9) | 41,040 | $41,040 – $52,720 | `31f8dcb5-dd80-49c3-bcfe-28751ca3402c` | `8cb6ebc7-7016-47a4-9d67-e00e5f6e5894` |
| MY0415 Master of Sustainable Development Goals (Level 9) | 40,010 | $40,010 – $52,720 | `df9d4ef2-c39f-4013-8ffe-e2eeb1ca204f` | `aa0457a9-176a-40f3-a21e-dc1f29968301` |
| MY1026 Diploma in Arts (Level 5) | 35,250 | $35,250 – $43,570 | `b9318660-a692-4566-8915-5c20f57b1115` | `ca1aca0a-c520-4169-81b5-89f031963234` |
| MY1059 Graduate Certificate in Science and Technology (Level 7) | 21,790 | $21,790 – $25,850 | `20f6d395-8500-404c-ace4-20f76d4e9fdc` | `32e9f436-aaab-456c-a550-43b59c0ce574` |

Question for S2-Acceptance, by name: keep the lowest amount, or take the 16 down and show "the university prints a range"? My reading takes no range, so it will not renew them. Sixteen rows is under the Platform Admin's line of twenty; together with other rows at Massey it may not be.

## Who does what

1. S2-Acceptance: PASS or HOLD for the five rules and the two versions.
2. COORD-S1: switch on what passed.
3. S2-UniAdmit: read the pages again, check the first five at each, write 84 and 141.
4. S2-Build: `OwnPage-LevelIsNotAScore`.
