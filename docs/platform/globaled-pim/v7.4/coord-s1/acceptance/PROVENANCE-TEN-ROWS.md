# Ten rows checked against the university's current copy (VU 0101340, CQU 020827B, CQU 110159F)

S1-Acceptance · 27 Dec 2026, 11:28 AEDT · asked by COORD-S1 (COORD-S1-TO-LANES.md 11:30 (b)) · read-only

**Rule used (COORD-S1's):** withdraw a row when the course's own current copy does not print the value for that course and audience, or prints a stricter band than the row shows. Keep a row the copy proves whole.

**Verdict: withdraw all ten.** None is held by a manual lock. No value is to be typed back; it returns only through the reader.

| Row | What it shows | What the current copy prints | Verdict |
|---|---|---|---|
| VU 0101340 `faa6e9b7` | IELTS 7, no bands | 781cbab7: 7.0 with listening and speaking 7.5, reading and writing 6.5 | WITHDRAW, bands missing |
| VU 0101340 `8f235742` | PTE 65, no bands | 65-72 overall, L 73, R 58, W 58, S 73 | WITHDRAW, bands missing |
| VU 0101340 `e5a706ee` | TOEFL 94, no bands | 94, L 27, R 21, W 24, S 24 | WITHDRAW, bands missing |
| CQU 020827B `1b2c542b` | IELTS 7, every band 6.5 | f3e57c70: 7.0 in listening, reading, speaking; 6.5 only in writing | WITHDRAW, too low, and not this course |
| CQU 020827B `d27b19e2` | PTE 66 (66, 66, 66, writing 56) | same numbers, but for CL91 | WITHDRAW, not this course |
| CQU 020827B `34d77af2` | TOEFL 94, no bands | 94 with 24, 24, 24, speaking 23, for CL91 | WITHDRAW, bands missing, and not this course |
| CQU 020827B `5603f510` | Cambridge 185 in all four | writing is 176, for CL91 | WITHDRAW, wrong band, and not this course |
| CQU 110159F `fc82d036` | 18 before the first clinical placement | ae0a0e2e: 18 before **completion of the course** | WITHDRAW, no longer printed |
| CQU 110159F `0c5d1209` | literacy and numeracy assessment | literacy, numeracy **and digital literacy** | WITHDRAW, text changed |
| CQU 110159F `7aba6a2f` | six years in English, **or** enough years to total five | English as primary language and six years in a recognised country, otherwise an English test; the "total five years" choice is gone | WITHDRAW, would tell a student they qualify when they may not |

## Why "not this course" for 020827B

The wrong link alone is not the reason. The policy names **CL91**, and CL91's own page (491f0f68, 19 Dec) prints CRICOS **102338C**, which is a separate active course here. The code 020827B is not printed on any of the 1,207 CQU copies whose text has been read. Nothing on file ties the policy line to 020827B.

## Limits

- 2d991793 (VU Sydney), which the three VU rows cite, has no page text on file. I judged against the shared copy, which prints both codes.
- 110159F: both handbook copies print "Student Availability Domestic". I draw no conclusion about international students from that.

## Found beside these: six more CQU rows with the same fault

They cite ab646201 and show IELTS 7 with **no bands**. The newest policy copy (f3e57c70, 21 Dec) says no band below 7.0 for each, by the course code in its own link:

| Course | Row | Policy line |
|---|---|---|
| 069480J Exercise and Sport Sciences | `6971d131` | CG85 |
| 075753E Physiotherapy (Honours) | `d2238d22` | CB85 |
| 075754D Occupational Therapy (Honours) | `2b164cc1` | CB84 |
| 075757A Science (Chiropractic) | `347f3ad0` | CB77 |
| 094012G Oral Health | `d16d4d75` | CB29 |
| 102182G Social Work (Qualifying) | `bf103c43` | CL90 |

By the same rule these go too. COORD-S1 decides; a rule that reads "no individual band score of less than" would bring them back whole. I looked only at rows citing ab646201 with an IELTS of 7, or with a PTE, TOEFL or Cambridge score.

Signed: S1-Acceptance
